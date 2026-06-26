# PracticeForceOne GCP Environment

Review date: 2026-06-23
Last updated: 2026-06-23

## Summary

PracticeForceOne runs on Google Cloud as **serverless Docker containers on Cloud
Run**, backed by **managed PostgreSQL on Cloud SQL**, with credentials in **Secret
Manager**. There is **no Kubernetes / GKE** anywhere in the stack. Region:
`us-central1`.

One line: serverless Docker containers (Cloud Run) + managed PostgreSQL (Cloud
SQL) + Secret Manager, region us-central1.

**Scalable?** Yes architecturally " Cloud Run autoscales horizontally " but it
is deliberately capped at max 2 instances for cost today; production scale-out
is a config change plus Cloud SQL capacity planning. **Stateless or stateful?**
The request APIs are effectively stateless (JWT auth, all durable state in Cloud
SQL), which is what makes autoscaling safe. See the two sections below for
detail.

## Compute " Cloud Run (Docker containers, not Kubernetes)

The application runs on **Google Cloud Run**, the serverless container platform.
Containers, not orchestrated Kubernetes pods. There is no GKE cluster.

Cloud Run services (region `us-central1`):

| Service | Role |
| --- | --- |
| `claimsprocessing-api` | Primary API surface (the JAC router) |
| `claimsprocessing-auth` | Authentication |
| `claimsprocessing-gateway` | Gateway |
| `claimsprocessing-server` | Server |
| `claimsprocessing-ui` | Static UI |

Cloud Run configuration:

- Min/default instances: **0** (scale to zero " cold starts are expected and
 occasionally show up as first-request latency in UAT/deploys).
- Max instances: **2** (a deliberate cost guardrail).
- CPU: **1**.
- Memory: **512Mi**, with `claimsprocessing-server` an accepted **1Gi** exception.
- Container concurrency: 80 (server).

## Build and deploy pipeline

- **Cloud Build** builds the Docker images (`gcloud builds ...`).
- **Artifact Registry** stores the images:
 `us-central1-docker.pkg.dev/claimsprocessing/claimsprocessing/<service>:<tag>`
 (for example `claimsprocessing-server:<sha>`).
- **The canonical deploy (since the 2026-06-14 cutover) runs entirely in Cloud
 Build** — `gcloud builds submit --config
 app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml --region=us-central1
 --substitutions=_RUN_SERVICE=claimsprocessing-api .` (from `jac2024`). It builds
 the JAC data layer + router hermetically from source in a Linux container,
 deploys a no-traffic candidate, runs the `uat-characterize all` gate against it,
 and promotes to 100% traffic only on green. See
 [RB-201](<runbooks/RB-201-standard-deploy.md>) and
 [PracticeForceOneCICDMRTable](<PracticeForceOneCICDMRTable.md>).
- The legacy `bin\ci-deploy.ps1` / `enqueue-deploy.ps1` PC path (local JAC
 generate/compile → Cloud Build for the docker/Cloud Run tail only) is now
 **break-glass only** — used if Cloud Build is down, with `-LegacyOverride`,
 announced in `AGENTS.md` first.
- Health is verified at `/api/health`, which reports the deployed version string
 (`<version>+build.<number>.<commit>`).

## Database " Cloud SQL for PostgreSQL

The database is **Google Cloud SQL for PostgreSQL**.

- Instance host: `34.57.207.175` (port `5432`).
- Database name: `claimsprocessing`.
- Driver: PostgreSQL JDBC `postgresql-42.7.4.jar`; runtime errors surface as
 `org.postgresql.util.PSQLException`.
- Runtime application DB user: `claimsprocessing` " limited privileges. It can
 `CREATE TABLE` (the app bootstraps some tables at runtime) but **lacks `ALTER`
 privileges**, so column-adding migrations must be run as the `postgres`
 superuser.
- DDL migrations are **not** applied by the deploy pipeline (neither the cloud
 build nor the legacy `bin\ci-deploy.ps1`). New
 `ddl/schema/*.sql` migrations are applied separately via `psql` (see
 `bin\apply-migration-24.ps1` for the pattern:
 `psql -h 34.57.207.175 -U postgres -d claimsprocessing -f <migration>.sql`).

## Secrets " Secret Manager

Credentials are stored in **Google Secret Manager** and bound into the Cloud Run
services as secret references (not plaintext env vars):

- Database password
- JWT signing secret
- SMTP password
- Anthropic API key (`anthropic-api-key:latest`)

## Cost guardrails

- Cloud Run min instances `0`, max `2`, CPU `1` across all services.
- Cloud SQL is kept running (do not stop it without explicit approval).
- Artifact Registry image cleanup is approval-required (keep newest ~8 images).

## Is this a scalable environment

**Yes in principle, but it is currently configured for low-cost staging, not
production scale.**

- **The platform scales.** Cloud Run is a horizontally-autoscaling serverless
 platform: it adds and removes container instances automatically based on
 request load, with no infrastructure changes. This is the right foundation
 for a scalable service.
- **The current configuration deliberately caps it.** Max instances is set to
 **2** per service and min/default to **0** " a cost guardrail for the build
 phase. As configured, the environment is sized for development/staging traffic,
 not production load, and min-0 means cold starts on the first request after
 idle.
- **Scaling up is a configuration change, not a re-architecture** " raise the
 max-instances cap, set min instances to >= 1 to remove cold starts, and
 right-size CPU/memory. This works because the request path is stateless (see
 below).
- **The database is the real scaling ceiling.** A single Cloud SQL for
 PostgreSQL instance backs everything. Cloud SQL scales vertically (larger
 instance) and supports read replicas and connection pooling, but the single
 primary is the bottleneck for true horizontal scale and would need sizing /
 replica / pooling work before high production load.

Summary: scalable architecture, intentionally throttled for cost today;
production scale-out is mostly a matter of raising caps plus Cloud SQL capacity
planning.

## Are the APIs stateless or stateful

**The request-handling APIs are effectively stateless** " which is what makes
Cloud Run autoscaling safe.

- **Authentication is stateless.** Auth uses signed JWT bearer tokens
 (`JwtHelper`, HS256). The token carries the claims; there is no server-side
 session store and no sticky-session requirement. Any instance can serve any
 request.
- **Durable state lives in the database.** Application/business state is in
 Cloud SQL, not in the app instance. A request can land on any Cloud Run
 instance and behave identically.

**Caveats " per-instance in-memory state that is not request-affinity but
matters at scale:**

- **Read-through caches.** `AiFlagCache` (AI feature flags, ~60s TTL) and
 `ClockHelper` (testing-date override, ~30s TTL) keep small in-memory caches
 per instance, refreshed from the DB. These are benign: each instance
 converges within its TTL; no correctness issue across instances.
- **In-process background scheduler.** The router runs a background scheduler
 (gated by the `SCHEDULER_ENABLED` env var) for jobs such as autoresponse and
 A/R follow-up. Scheduler threads run without JWT/org context. If the scheduler
 were enabled on more than one running instance, scheduled jobs would run on
 every instance and duplicate work. This is the one item that is not cleanly
 horizontally scalable as-is: before scaling out, the scheduler should move to
 a single dedicated Cloud Run Job / Cloud Scheduler trigger, or be guarded by a
 DB lock / leader election. At the current max-2 / min-0 configuration this is
 not an active problem.

Summary: stateless request/response APIs (JWT auth, DB-backed state) " good for
autoscaling; the only scale-out cleanup needed is moving the in-process
scheduler to a single-runner model.

## What is NOT used

- No Kubernetes / GKE.
- No self-managed VMs for the app tier (Compute Engine instances).
- No container orchestration beyond Cloud Run's built-in revision/traffic model.

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: CURRENT.

- Verified the platform claims against current ground truth: Cloud Run serverless containers (claimsprocessing-api/-auth/-gateway/-server/-ui, min 0 / max 2 / CPU 1 / 512Mi with server 1Gi exception), Cloud SQL for PostgreSQL, Secret Manager, region us-central1, no GKE/VM app tier -- all still accurate.
- Verified the canonical deploy is the hermetic Cloud Build path via app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml (file confirmed present) with the legacy bin\ci-deploy.ps1 / enqueue-deploy.ps1 PC path correctly described as break-glass-only; runbook link RB-201 confirmed present; relative markdown links already in use (no [[wikilinks]]).
- Refreshed Review date / Last updated to 2026-06-23 after re-verification. No build numbers are stamped in this doc (it points to /api/health as the live source of truth), so none required correction.
- No drift requiring body edits; no items flagged for the founder.
