# PracticeForceOne — 4-Tier CI/CD Internals & `DEV ➔ INT ➔ PREPROD ➔ PROD` Planning & Implementation Guide

**Document Owner**: LeadArchitect & Founder Governance  
**Last Updated**: October 22, 2026  
**Status**: **APPROVED ARCHITECTURE & IMPLEMENTATION BLUEPRINT (PRE-EXECUTION)**  
**Canonical Scope**: Full 4-Tier Promotion Pipeline (`DEV ➔ INT ➔ PREPROD ➔ PROD`), Pull Request Governance (`scripts/pfo-pr.ps1`), Immutable Artifact Promotion, Cloud SQL Database Budgeting, and Zero-Downtime Cutover Mechanics.

---

## 1. Executive Summary: Why 4 Tiers (`DEV ➔ INT ➔ PREPROD ➔ PROD`)?

Historically, PracticeForceOne operated a 3-tier promotion model (`DEV :8080 ➔ INT :8090 ➔ PROD practiceforceone.net`), where promoting from local `INT` to `PROD` required uploading a 1.1 GiB source tarball to Google Cloud Build, compiling 623 `.script` files from scratch (~8 minutes), building a new Docker image (~2 minutes), deploying a `--no-traffic --tag cand` canary revision on the production Cloud Run service (`claimsprocessing-api`), running canary UAT against `claimsprocessing_canary`, and then cutting over 100% of live traffic.

That 3-tier architecture had four structural limitations:
1. **No Persistent Cloud Staging URL**: Prior to promoting to `PROD`, there was no persistent HTTPS environment in Google Cloud (`https://preprod.practiceforceone.net`) where the Founder, clinical leadership, or external API partners (MDToolbox-Rx, Stripe, Twilio, Stedi) could test webhooks, OAuth callbacks, and UI workflows over real Cloud Run networking and Google Secret Manager bindings.
2. **Rebuild-on-Promote Risk & Latency**: `PROD` deployments took **14–16 minutes** because Cloud Build recompiled and rebuilt the container during the production release window rather than promoting an already-built, already-certified container digest.
3. **Production Service Contention**: Running `--tag cand` canary verification directly inside the production `claimsprocessing-api` service shared Cloud Run revision quotas, logs, and Cloud SQL connection pools with live production clinicians.
4. **Idle Shadow Service Waste**: The existing `claimsprocessing-api-shadow` Cloud Run service in `us-central1` was sitting idle with `min-instances: 1` (`$14.45/mo`) and consuming Cloud SQL connections without serving a formal role in the release pipeline.

### The 4-Tier Solution (`DEV ➔ INT ➔ PREPROD ➔ PROD`)

We keep local **`INT` (`:8090`)** as our ultra-fast (95-second, `$0`) inner-loop automated gate, repurpose the existing Google Cloud shadow service into **`PREPROD`** (`claimsprocessing-api-preprod` / `https://preprod.practiceforceone.net` with `min-instances=0`), and transform **`PROD`** (`https://practiceforceone.net`) into a **~45-second immutable image digest promotion** (`:preprod-certified ➔ :blessed`).

```mermaid
flowchart LR
    subgraph Local["Local Workstation (Docker Desktop)"]
        DEV["Tier 1: DEV (:8080)<br/>Container: pfo-app<br/>DB: claimsprocessing"]
        INT["Tier 2: INT (:8090)<br/>Container: pfo-app-int<br/>DB: claimsprocessing_int"]
    end

    subgraph GCP["Google Cloud Platform (us-central1)"]
        AR[("Artifact Registry / GCR<br/>Immutable Image Digest<br/>:preprod-certified ➔ :blessed")]
        PREPROD["Tier 3: PREPROD (GCloud)<br/>Service: claimsprocessing-api-preprod<br/>URL: preprod.practiceforceone.net<br/>DB: claimsprocessing_preprod<br/>min-instances: 0 ($0 idle)"]
        PROD["Tier 4: PROD (GCloud)<br/>Service: claimsprocessing-api<br/>URL: practiceforceone.net<br/>DB: claimsprocessing<br/>min-instances: 1 (Always Warm)"]
    end

    DEV -->|"1. pfo-pr.ps1 merge +<br/>pfo-int.ps1 stage (95s)<br/>17 Ratchets + 258 UAT"| INT
    INT -->|"2. pfo-preprod.ps1 stage (11m)<br/>Cloud Build Hermetic Compile<br/>+ Cloud UAT + Chromium Gate"| AR
    AR -->|"Deploy & Certify<br/>Tag :preprod-certified"| PREPROD
    PREPROD -->|"3. cloud-promote-prod.ps1 (45s)<br/>Zero Rebuild! Same Digest!<br/>Incremental DB + Traffic Cutover"| PROD
```

---

## 2. Complete 4-Tier Environment Topology Matrix

| Dimension | Tier 1: `DEV` (Local) | Tier 2: `INT` (Local Gate) | Tier 3: `PREPROD` (Google Cloud) | Tier 4: `PROD` (Live Cloud) |
| :--- | :--- | :--- | :--- | :--- |
| **Primary Purpose** | Active coding, form authoring, rapid iteration | Fast local hermetic gate before spending cloud build minutes | Full GCP cloud integration, webhook/OAuth testing, stakeholder preview, image certification | Live clinical & revenue production for ReCenter Oasis & ReCenter Medical |
| **Base URL** | `http://127.0.0.1:8080` | `http://127.0.0.1:8090` | `https://preprod.practiceforceone.net`<br/>*(Cloud Run URL + custom domain)* | `https://practiceforceone.net` |
| **Compute Runtime** | Docker `pfo-app` | Docker `pfo-app-int` | Cloud Run `claimsprocessing-api-preprod`<br/>*(migrated from `claimsprocessing-api-shadow`)* | Cloud Run `claimsprocessing-api` |
| **CPU / Memory** | Host Docker (shared) | Host Docker (shared) | `1 vCPU` / `2 GiB RAM` | `1 vCPU` / `2 GiB RAM` |
| **Scaling (`min` / `max`)** | `1` container | `1` container | `min-instances: 0`, `max-instances: 2`<br/>`cpu-throttling: true` (request-billed) | `min-instances: 1`, `max-instances: 10`<br/>`cpu-throttling: false` (instance-billed) |
| **PostgreSQL Host** | Local Docker `pfo-postgres` (`:5432`) | Local Docker `pfo-postgres` (`:5432`) | Cloud SQL `claimsprocessing-db`<br/>(`34.57.207.175:5432`) | Cloud SQL `claimsprocessing-db`<br/>(`34.57.207.175:5432`) |
| **Database Name** | `claimsprocessing` | `claimsprocessing_int` | `claimsprocessing_preprod` | `claimsprocessing` |
| **HikariCP Pool (`DB_POOL_MAX`)** | `10` | `10` | `4` (`minIdle=0`) | `8` (`minIdle=2`) |
| **Secrets Source** | Local `.env` / Docker env | Local `.env` / Docker env | GCP Secret Manager (`*-preprod` or test keys) | GCP Secret Manager (`db-password`, `jwt-secret`, `smtp-password`) |
| **Engine Config Stage** | `stage IN ('dev','preprod','prod')` | `stage = 'prod'` (mirrored from DEV) | `stage = 'preprod'` (with fallback to `'prod'`) | `stage = 'prod'` |
| **Gate Execution Time** | `< 10s` (incremental `javac`) | **`~95 seconds`** | **`~10–12 minutes`** (builds & certifies image) | **`~45 seconds`** (reuses certified image digest) |
| **Incremental Monthly Cost** | `$0.00` | `$0.00` | **`~$0.50–$1.50/mo`** (scales to zero when idle; saves `$14.45/mo` vs old shadow config) | Base production cost (`~$40–$93/mo`) |
| **Certification Receipt** | `.prs/PR-XXXX.md` (`MERGED`) | `.deploy/int-certification.json`<br/>`.deploy/local-uat-receipt.json` | `.deploy/preprod-certification.json`<br/>Image tag `:preprod-certified` | `.deploy/prod-certification.json`<br/>Image tag `:blessed` |

---

## 3. End-to-End Pull Request & Promotion Governance (`scripts/pfo-pr.ps1`)

Per [`PracticeForceOneCodeReview.md`](PracticeForceOneCodeReview.md) and `AGENTS.md` Standing Invariant #1, **no code or configuration change may enter any running tier without an approved PR**.

With the 4-tier architecture, `scripts/pfo-pr.ps1` tracks every PR across all four lifecycle stages:

```mermaid
stateDiagram-v2
    [*] --> OPEN: pfo-pr.ps1 create
    OPEN --> APPROVED: pfo-pr.ps1 approve (Independent Reviewer != Author)
    OPEN --> REJECTED: pfo-pr.ps1 reject
    APPROVED --> MERGED_DEV: pfo-pr.ps1 merge (Deploys to DEV :8080)
    MERGED_DEV --> PROMOTED_INT: pfo-pr.ps1 promote -Target int (Certifies INT :8090)
    PROMOTED_INT --> PROMOTED_PREPROD: pfo-pr.ps1 promote -Target preprod (Certifies GCloud PREPROD)
    PROMOTED_PREPROD --> PROMOTED_PROD: pfo-pr.ps1 promote -Target prod (Cutover GCloud PROD)
    MERGED_DEV --> ROLLED_BACK: pfo-pr.ps1 rollback
```

### 3.1 PR State & Tier Promotion Matrix (`pfo-pr.ps1 matrix`)

Every `.prs/PR-XXXX.md` manifest will record four tier timestamps and receipts:

| Field in `.prs/PR-XXXX.md` | Populated By | Gate Enforced Before Transition |
| :--- | :--- | :--- |
| `Status: OPEN` | `pfo-pr.ps1 create` | Automated syntax check (`node --check`), static ratchets, unified diff against `pfo-app`, SHA-256 file hashes |
| `Status: APPROVED` | `pfo-pr.ps1 approve` | `Reviewer != Author`, `CR-01` through `CR-05` review checklist |
| `DevStatus: MERGED` | `pfo-pr.ps1 merge` | `Status == APPROVED`, SHA-256 match, `.review-backups/PR-XXXX/` snapshot created, deployed to `pfo-app` (`:8080`), `/api/health` 200 |
| `IntStatus: CERTIFIED` | `pfo-pr.ps1 promote -Target int` | `DevStatus == MERGED`, `pfo-int.ps1 stage`, `prove-boards-rendered.mjs http://127.0.0.1:8090`, `verify-local-uat.ps1` (258/258 green) |
| `PreprodStatus: CERTIFIED` | `pfo-pr.ps1 promote -Target preprod` | `IntStatus == CERTIFIED`, `cloudbuild-preprod.yaml` passes, image digest recorded (`PreprodImageDigest: sha256:...`), `preprod.practiceforceone.net` UAT + Chromium green |
| `ProdStatus: LIVE` | `pfo-pr.ps1 promote -Target prod` | `PreprodStatus == CERTIFIED`, `PreprodImageDigest` exists in GCR with `:preprod-certified` tag, `cloudbuild-promote-prod.yaml` passes, `practiceforceone.net` `/api/health` 8/8 samples green |

---

## 4. Deep Dive: Each Tier's Architecture & Gate Internals

### 4.1 Tier 1: `DEV` (`http://127.0.0.1:8080` — Local Inner Loop)

- **Runtime**: Docker container `pfo-app` connected to `pfo-postgres` database `claimsprocessing`.
- **Entry Mechanism**:
  1. Developer or Agent edits files on disk in the git workspace.
  2. Runs `powershell -ExecutionPolicy Bypass -File scripts/pfo-pr.ps1 create -Author <Agent> -Title "<Title>" -Description "<Desc>" -Files <paths>`.
  3. Independent reviewer inspects `pfo-pr.ps1 show -PrId PR-XXXX` and approves via `pfo-pr.ps1 approve`.
  4. `pfo-pr.ps1 merge -PrId PR-XXXX` snapshots the prior container files to `.review-backups/PR-XXXX/`, copies/compiles the changes into `pfo-app`, and verifies `http://127.0.0.1:8080/api/health`.
- **Pre-Promotion Gate (`bin/pfo-predeploy.ps1`)**:
  - Verifies **17 static architectural ratchets** in `< 8 seconds`:
    1. `check-request-path-ddl.mjs` (0 request-path DDL violations; all `ensureSchema()` sealed after startup via `SchemaLifecycle.sealStartupDdl()`).
    2. `check-write-reply.mjs` (0 unverified write replies).
    3. `check-body-practice-writes.mjs` (0 unvalidated `practiceId` body writes; enforced via `PracticeScope.resolveForWrite`).
    4. `check-authorization-parity.mjs` (0 unguarded route handlers).
    5. `check-audit-practice-id.mjs` (100% of `AuditWriter.write` calls stamp `PRACTICE_ID`).
    6. `check-raw-sql.mjs` (enforces `Query.script` / `Write.script` fluent builders per Ruling 123).
    7. `check-pmp-segregation.mjs` (enforces 63 OK Stat § 2-309D Oklahoma PMP storage segregation).
    8. `check-route-Shadow-parity.mjs`, `check-tenant-isolation.mjs`, `check-ui-invariants.mjs`, and JS syntax checks (`node --check`).

---

### 4.2 Tier 2: `INT` (`http://127.0.0.1:8090` — Fast Local Hermetic Gate)

**Why `INT` Remains Local**: Running 258 end-to-end UAT characterization tests and headless Chromium board proofs locally against `pfo-app-int` (`:8090`) and `claimsprocessing_int` takes **95 seconds** and costs **`$0.00`**. Catching any regression here prevents wasting 11 minutes of Google Cloud Build time.

- **Staging Command**:
  ```powershell
  powershell -ExecutionPolicy Bypass -File jac2024/app/com/claimsprocessing/bin/pfo-int.ps1 stage -IncrementalBlueprint
  ```
- **What `pfo-int.ps1 stage` Executes**:
  1. **Code & Class Sync**: Syncs compiled `/app/classes` and `/app/ui/public` from `pfo-app` (`DEV`) into `pfo-app-int` (`INT`).
  2. **Database Sync (`claimsprocessing ➔ claimsprocessing_int`)**:
     - If `-IncrementalBlueprint` is passed and schema versions match (`142 == 142`), syncs `blueprint_releases`, `blueprint_release_items`, `practice_config_manifest`, and `engine_configs` plus any new numbered migrations (`db/migrations/*.sql`).
     - If `-CopyDb` is passed, clones the full `claimsprocessing` database into `claimsprocessing_int`.
  3. **Headless Chromium UI Proof**:
     - Runs `node bin/prove-boards-rendered.mjs http://127.0.0.1:8090` to prove Kanban lanes, Check-In CF, Patient Chart CF, and Encounter CF render with zero console errors or blank panes.
  4. **258-Test Local UAT Gate (`bin/verify-local-uat.ps1`)**:
     - Runs `run-uat-gate.mjs` against `http://127.0.0.1:8090` using an isolated canary practice (`UAT_CANARY_PRACTICE_ID = 00000000-0000-4000-8000-00000000ca9a`), followed by `node bin/purge-canary-practice.mjs --apply`.
  5. **Certification Artifacts Written**:
     - `.deploy/int-certification.json` (records `headSha`, `treeHash`, `schemaVersion`, `uatPassed: 258`, `certifiedAt`).
     - `.deploy/local-uat-receipt.json` (cryptographically binds the current git `HEAD` SHA to the green local UAT run; required by `pfo-preprod.ps1` before Cloud Build is allowed to start).

---

### 4.3 Tier 3: `PREPROD` (`https://preprod.practiceforceone.net` — Google Cloud Staging & Image Certification)

**Role of `PREPROD`**:
1. **Hermetic Cloud Build & Single Image Creation**: Compiles all `.script` sources inside Google Cloud Build (`E2_HIGHCPU_8`) and produces the **one immutable Docker image** (`gcr.io/claimsprocessing/claimsprocessing-api:<TAG>`) that will later be promoted to `PROD`.
2. **Cloud-Native Integration Verification**: Runs against real Cloud Run networking, Cloud SQL (`claimsprocessing_preprod` on `34.57.207.175`), and Google Secret Manager.
3. **Persistent Stakeholder & Partner Sandbox**: Remains reachable at `https://preprod.practiceforceone.net` (scaling to `0` instances when idle so it costs `$0` between tests, and waking in ~2 seconds when requested).

#### `cloudbuild-preprod.yaml` Step-by-Step Pipeline (22 Steps)

```mermaid
sequenceDiagram
    autonumber
    participant CLI as Developer / Agent (pfo-preprod.ps1)
    participant CB as Cloud Build (E2_HIGHCPU_8)
    participant GCS as GCS Cache & Lock Bucket
    participant GCR as Container Registry (gcr.io)
    participant SQL as Cloud SQL (claimsprocessing_preprod)
    participant CR as Cloud Run (claimsprocessing-api-preprod)

    CLI->>CLI: Verify .deploy/int-certification.json & 17 Local Ratchets
    CLI->>CB: gcloud builds submit --config=cloudbuild-preprod.yaml
    CB->>CB: Step 1: static-gates (17 architectural ratchets)
    CB->>GCS: Step 2: lock-acquire (gs://.../locks/preprod.lock)
    CB->>GCS: Step 3: generate-cache-probe (SHA-256 of *.script)
    CB->>CB: Steps 4-10: generate ➔ compile-data ➔ phase0 ➔ compile-router
    CB->>CB: Steps 11-13: cache-bust (?v=<TAG>) ➔ content-hash ➔ version.json
    CB->>GCR: Step 14: docker-build & push gcr.io/.../claimsprocessing-api:<TAG>
    CB->>SQL: Step 15: sync-preprod-db (Apply db/migrations/*.sql + --incremental-blueprint to claimsprocessing_preprod)
    CB->>CR: Step 16: deploy to claimsprocessing-api-preprod (100% traffic, DB_NAME=claimsprocessing_preprod, min=0, max=2, DB_POOL_MAX=4)
    CB->>CR: Step 17: fixture-ensure & readiness probe (/api/health == 200, schemaPhase == ready)
    CB->>CR: Step 18: gate (run-uat-gate.mjs against preprod URL with UAT_CANARY_PRACTICE_ID)
    CB->>CR: Step 19: gate-rendered (Playwright Chromium prove-boards-rendered.mjs against preprod URL)
    CB->>SQL: Step 20: purge-canary-practice (Clean UAT_CANARY_PRACTICE_ID rows from claimsprocessing_preprod)
    CB->>GCR: Step 21: certify-image (gcloud container images add-tag :<TAG> :preprod-certified)
    CB->>GCS: Step 22: lock-release & write preprod-certification.json
```

#### Key `PREPROD` Engineering Specifications
- **Cloud Run Service Configuration (`claimsprocessing-api-preprod`)**:
  - **Region**: `us-central1`
  - **CPU / Memory**: `1 vCPU`, `2 GiB RAM`
  - **Scaling**: `--min-instances=0`, `--max-instances=2`, `--cpu-throttling` (CPU only allocated during active HTTP requests + startup/shutdown).
  - **Environment Variables**:
    - `PFO_ENV=preprod`
    - `PFO_STAGE_DEFAULT=preprod`
    - `DB_HOST=34.57.207.175`
    - `DB_PORT=5432`
    - `DB_NAME=claimsprocessing_preprod`
    - `DB_POOL_MAX=4`
    - `DB_POOL_MIN_IDLE=0` (releases all PostgreSQL connections when idle prior to scale-to-zero)
    - `UAT_CANARY_PRACTICE_ID=00000000-0000-4000-8000-00000000ca9a`
    - `PFO_EMAIL_SUPPRESS_NON_ALLOWLIST=true` (prevents `PREPROD` from ever emailing real patients; only allowlisted test addresses receive SMTP mail).
- **Database Synchronization (`claimsprocessing_preprod`)**:
  - `claimsprocessing_preprod` is initialized once on Cloud SQL (`34.57.207.175`) from the clean schema + ReCenter Oasis (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`) and ReCenter Medical (`abdfaad9-deb5-463d-a9f9-b9ac6e0e1078`) baseline datasets.
  - On each `PREPROD` deploy, Step 15 runs forward-only numbered migrations (`db/migrations/*.sql`) and `node bin/copy-db-local-to-cloud.mjs --target-db=claimsprocessing_preprod --incremental-blueprint` (syncing `blueprint_releases`, `blueprint_release_items`, `practice_config_manifest`, and `engine_configs`).
- **Image Certification Output**:
  - Only when both Step 18 (`gate` — full API UAT) and Step 19 (`gate-rendered` — headless Chromium UI verification) exit `0` does Step 21 tag the exact image digest (`sha256:...`) as `:preprod-certified` and write `.deploy/preprod-certification.json`.

---

### 4.4 Tier 4: `PROD` (`https://practiceforceone.net` — 45-Second Immutable Digest Promotion)

**Why `PREPROD ➔ PROD` Is ~45 Seconds Instead of 15 Minutes**:
Because the exact container image (`gcr.io/claimsprocessing/claimsprocessing-api@sha256:...`) was already compiled, built, and verified in `PREPROD`, **promoting to `PROD` does NOT upload a 1.1 GiB source tarball, does NOT run `javac`, and does NOT run `docker build`**.

Instead, `bin/cloud-promote-prod.ps1` submits a lightweight, 9-step promotion pipeline (`pipeline/cloudbuild-promote-prod.yaml`) that promotes the **exact `:preprod-certified` image digest** to `claimsprocessing-api`.

```mermaid
sequenceDiagram
    autonumber
    participant CLI as Operator (cloud-promote-prod.ps1)
    participant CB as Cloud Build (cloudbuild-promote-prod.yaml)
    participant GCR as Container Registry (gcr.io)
    participant SQL as Cloud SQL (claimsprocessing)
    participant PROD as Cloud Run (claimsprocessing-api)

    CLI->>CLI: Verify .deploy/preprod-certification.json matches HEAD SHA & Digest
    CLI->>CB: Trigger cloudbuild-promote-prod.yaml with _IMAGE_DIGEST & _TAG
    CB->>GCR: Step 1: verify-preprod-digest (Assert image has :preprod-certified tag & version.json monotonic)
    CB->>SQL: Step 2: pre-promote-backup-verify (Confirm latest Cloud SQL automated backup succeeded)
    CB->>SQL: Step 3: apply-forward-migrations (Apply numbered db/migrations/*.sql + --incremental-blueprint to claimsprocessing)
    CB->>PROD: Step 4: deploy-candidate (Deploy @sha256:... with --no-traffic --tag cand, DB_NAME=claimsprocessing, DB_POOL_MAX=8)
    CB->>PROD: Step 5: verify-candidate-ready (Probe https://cand---claimsprocessing-api.../api/health: schemaPhase==ready, commit==_TAG)
    CB->>PROD: Step 6: promote-traffic (gcloud run services update-traffic --to-revisions=cand=100; record .prior_revision)
    CB->>PROD: Step 7: verify-promotion (8-sample probe of https://practiceforceone.net/api/health; AUTO-ROLLBACK to .prior_revision on any failure!)
    CB->>GCR: Step 8: tag-blessed (gcloud container images add-tag @sha256:... :blessed)
    CB->>PROD: Step 9: prune-old-revisions (Keep 4 newest revisions; delete older retired revisions)
```

#### Built-In Safety Guards on `PREPROD ➔ PROD` Promotion
1. **Cryptographic Digest Pinning**: `cloud-promote-prod.ps1` resolves the exact `sha256:...` image digest from `.deploy/preprod-certification.json` and verifies via `gcloud container images describe` that the digest carries the `:preprod-certified` tag in `gcr.io/claimsprocessing/claimsprocessing-api`.
2. **Content Monotonicity Guard**: Before cutting over traffic, the pipeline fetches `/version.json` from the currently serving `PROD` revision (`servingCommit`) and verifies `git merge-base --is-ancestor <servingCommit> <candidateCommit>`. A promotion that would silently regress an earlier production commit is hard-blocked unless `-AllowRollback` is explicitly passed.
3. **Zero-Destructive Database Policy**: `PROD` promotion **never** runs `pg_restore --clean` or overwrites patient/clinical tables. It strictly applies forward-only idempotent SQL migrations (`db/migrations/*.sql`) and upserts `blueprint_releases`, `blueprint_release_items`, `practice_config_manifest`, and `engine_configs` (`--incremental-blueprint`).
4. **8-Sample Post-Cutover Verification & Instant Auto-Rollback**: Immediately after routing 100% traffic to the new revision, Step 7 polls `https://practiceforceone.net/api/health` and `/version.json` 8 times over 16 seconds. If any sample returns non-200, `schemaPhase != "ready"`, or a mismatched commit SHA, Step 7 immediately executes:
   ```bash
   gcloud run services update-traffic claimsprocessing-api --region=us-central1 --to-revisions="${PRIOR_REV}=100"
   ```
   restoring the prior production revision in `< 3 seconds`.

---

## 5. Cloud SQL Connection Budget & Database Protection Architecture

Because `PREPROD` and `PROD` share the Cloud SQL PostgreSQL instance (`claimsprocessing-db` at `34.57.207.175:5432`) as separate isolated databases (`claimsprocessing_preprod` and `claimsprocessing`), connection pool budgeting is strictly enforced so `PREPROD` can **never** starve `PROD` of database connections.

### 5.1 Connection Pool Allocation Matrix

| Consumer | Database | `DB_POOL_MAX` | `DB_POOL_MIN_IDLE` | Max Instances | Idle Connections | Peak Connections |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| **`PROD` (`claimsprocessing-api`)** | `claimsprocessing` | `8` | `2` | `2` *(capped during `db-f1-micro`; `10` on `db-g1-small`)* | `2` | `8–16` |
| **`PREPROD` (`claimsprocessing-api-preprod`)** | `claimsprocessing_preprod` | `4` | `0` | `2` (`min-instances=0`) | **`0`** *(scaled to zero)* | `4–8` *(only during active UAT/preview)* |
| **PostgreSQL Superuser / Autovacuum / Migrations** | Both | — | — | — | `3` | `4` |
| **Total Concurrent Connections** | Instance-wide | — | — | — | **`5` idle** | **`16–24` peak** |

> **PostgreSQL Role-Level Safety Cap**: To guarantee at the database engine level that `PREPROD` can never exhaust `PROD` connections even under a runaway load test, we create a dedicated database role `pfo_preprod_app` with a hard PostgreSQL connection limit:
> ```sql
> CREATE ROLE pfo_preprod_app WITH LOGIN PASSWORD '...' CONNECTION LIMIT 6;
> GRANT ALL PRIVILEGES ON DATABASE claimsprocessing_preprod TO pfo_preprod_app;
> ```
> Even if `PREPROD` scales to its maximum, PostgreSQL itself enforces `CONNECTION LIMIT 6` for `pfo_preprod_app`, leaving at least 19 connections exclusively available for `PROD` (`claimsprocessing`).

### 5.2 Pre-Promotion Backup & Point-in-Time Recovery (PITR) Verification
As documented in [`PracticeForceOneGoogleCloudCost.md`](PracticeForceOneGoogleCloudCost.md), the CI/CD pipeline integrates directly with our backup and disaster recovery controls:
- **Automated Daily Backup + PITR (`archive_mode=on`)**: Cloud SQL runs daily automated snapshots at `07:00 UTC` (7-day retention) plus continuous WAL archiving to Google Cloud Storage (`RPO < 1–5 minutes`).
- **Pre-Promotion Backup Gate**: Step 2 of `cloudbuild-promote-prod.yaml` checks `gcloud sql backups list --instance=claimsprocessing-db --limit=1` to confirm a `SUCCESSFUL` backup exists within the last 24 hours before applying any production schema migrations.
- **Automated Backup Restore Verification (`bin/backup-production-verify.mjs`)**: Runs weekly (and before major releases) to dump `claimsprocessing`, restore into a disposable verification database (`claimsprocessing_backup_verify`), verify schema version, table counts, compatibility views (`dynamic_forms_configuration`), and row checksums, and emit `.deploy/backup-verify-receipt.json`.

---

## 6. Step-by-Step Implementation Plan (Workstreams 1–5)

Before we execute the transition from the 3-tier pipeline to the 4-tier `DEV ➔ INT ➔ PREPROD ➔ PROD` pipeline, the implementation is organized into **5 atomic, reversible workstreams**.

### Workstream 1: Cloud SQL `claimsprocessing_preprod` Database & Role Provisioning
1. **Create `bin/provision-preprod-db.mjs`** (and idempotent SQL script):
   - Creates database `claimsprocessing_preprod` on Cloud SQL (`34.57.207.175:5432`) if it does not exist.
   - Creates role `pfo_preprod_app` with `CONNECTION LIMIT 6` and grants privileges on `claimsprocessing_preprod` (explicitly revoking access to `claimsprocessing` so `PREPROD` cannot cross-query `PROD` at the PostgreSQL role level).
   - Seeds `claimsprocessing_preprod` with the current schema (Migration `142`), `blueprint_releases`, `engine_configs`, and the clean ReCenter Oasis (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`) and ReCenter Medical (`abdfaad9-deb5-463d-a9f9-b9ac6e0e1078`) baseline datasets.
   - Drops the legacy `claimsprocessing_canary` database once `claimsprocessing_preprod` is active (saving Cloud SQL storage overhead).

### Workstream 2: Repurpose `claimsprocessing-api-shadow` into `PREPROD` (`cloudbuild-preprod.yaml` & `bin/pfo-preprod.ps1`)
1. **Create `jac2024/pipeline/cloudbuild-preprod.yaml`**:
   - Adapts Steps 1–21 from `cloudbuild-deploy.yaml` to target `PREPROD`:
     - Builds `gcr.io/claimsprocessing/claimsprocessing-api:${_TAG}` using the GCS `.script` compilation cache (`gs://claimsprocessing_cloudbuild/cache/generate-*.tar.gz`).
     - Runs forward migrations and `--incremental-blueprint` sync against `claimsprocessing_preprod`.
     - Deploys to Cloud Run service `claimsprocessing-api-shadow` (or `claimsprocessing-api-preprod`) with `--min-instances=0`, `--max-instances=2`, `--cpu-throttling`, `DB_NAME=claimsprocessing_preprod`, `DB_POOL_MAX=4`, `DB_POOL_MIN_IDLE=0`, `PFO_ENV=preprod`.
     - Runs `run-uat-gate.mjs` (`gate`) and `prove-boards-rendered.mjs` (`gate-rendered`) against the `PREPROD` HTTPS URL, followed by `purge-canary-practice.mjs --apply`.
     - Tags the verified image digest as `:preprod-certified` in GCR.
2. **Create `jac2024/app/com/claimsprocessing/bin/pfo-preprod.ps1`**:
   - Supports actions `stage`, `status`, `verify`, `logs`, and `url`.
   - Enforces the **`INT ➔ PREPROD` Gate**: refuses to submit to Cloud Build unless `.deploy/int-certification.json` and `.deploy/local-uat-receipt.json` match the current git `HEAD` SHA and are `< 120 minutes` old.
   - Upon completion, writes `.deploy/preprod-certification.json` containing `{ headSha, treeHash, imageDigest, preprodUrl, uatPassed, certifiedAt }`.

### Workstream 3: Fast Immutable Digest Promotion to `PROD` (`cloudbuild-promote-prod.yaml` & `bin/cloud-promote-prod.ps1`)
1. **Create `jac2024/pipeline/cloudbuild-promote-prod.yaml`**:
   - 9-step lightweight Cloud Build config (`~45 seconds` total runtime):
     - Takes `_IMAGE_DIGEST` (`sha256:...`) and `_TAG` (`<git-sha>`).
     - Verifies the image carries `:preprod-certified` in GCR and passes the git ancestry monotonicity check against `https://practiceforceone.net/version.json`.
     - Verifies the latest Cloud SQL automated backup status.
     - Applies forward-only numbered SQL migrations (`db/migrations/*.sql`) and `--incremental-blueprint` to `claimsprocessing`.
     - Deploys `gcr.io/claimsprocessing/claimsprocessing-api@${_IMAGE_DIGEST}` to `claimsprocessing-api` with `--no-traffic --tag cand`, `DB_NAME=claimsprocessing`, `DB_POOL_MAX=8`, `min-instances=1`.
     - Probes `https://cand---claimsprocessing-api.../api/health`, cuts over 100% traffic, runs the 8-sample post-promotion health check with instant auto-rollback to `.prior_revision` on failure, tags `:blessed`, and prunes old revisions (`KEEP=4`).
2. **Create `jac2024/app/com/claimsprocessing/bin/cloud-promote-prod.ps1`** (and update `cloud-deploy.ps1` to delegate to `pfo-preprod.ps1` + `cloud-promote-prod.ps1`):
   - Enforces the **`PREPROD ➔ PROD` Gate**: refuses to run unless `.deploy/preprod-certification.json` exists for the exact git `HEAD` SHA and `:preprod-certified` image digest.
   - Writes `.deploy/prod-certification.json` upon successful promotion.

### Workstream 4: Upgrade `scripts/pfo-pr.ps1` & Skill Documentation for 4-Tier Tracking
1. **Extend `scripts/pfo-pr.ps1`**:
   - Add `-Target <int|preprod|prod>` to `pfo-pr.ps1 promote -PrId PR-XXXX -Target <tier>` so every PR records its progression through `DEV ➔ INT ➔ PREPROD ➔ PROD`.
   - Update `pfo-pr.ps1 matrix` to display a 4-column tier status table (`DEV | INT | PREPROD | PROD`) with image digests and certification timestamps.
2. **Update `.agents/skills/three-tier-deploy/SKILL.md` and `AGENTS.md`**:
   - Document the 4-tier command sequence (`pfo-pr.ps1 merge` ➔ `pfo-int.ps1 stage` ➔ `pfo-preprod.ps1 stage` ➔ `cloud-promote-prod.ps1`).

### Workstream 5: End-to-End Dry Run & Verification Proof
1. Run a full verification pass across all 4 tiers:
   - Verify `DEV (:8080)` ➔ `INT (:8090)` certification receipt generation.
   - Run `pfo-preprod.ps1 stage` to build, deploy, and certify `PREPROD` in Google Cloud (`min-instances=0`, `DB_NAME=claimsprocessing_preprod`), proving scale-to-zero and `:preprod-certified` image tagging.
   - Run `cloud-promote-prod.ps1` to promote the certified image digest to `PROD` (`https://practiceforceone.net`) in `< 60 seconds` with zero rebuild.

---

## 7. Quick-Reference Operator Command Sheet (Target State)

| Stage Transition | Command | Duration | Output Receipt |
| :--- | :--- | :---: | :--- |
| **1. Open PR (`Disk`)** | `powershell -File scripts/pfo-pr.ps1 create -Author <Name> -Title "..." -Files <paths>` | `~5s` | `.prs/PR-XXXX.md` (`OPEN`) |
| **2. Approve PR** | `powershell -File scripts/pfo-pr.ps1 approve -PrId PR-XXXX -Reviewer <Reviewer> -Notes "..."` | `~2s` | `.prs/PR-XXXX.md` (`APPROVED`) |
| **3. Merge to `DEV (:8080)`** | `powershell -File scripts/pfo-pr.ps1 merge -PrId PR-XXXX` | `~8s` | `.prs/PR-XXXX.md` (`MERGED`) |
| **4. Promote `DEV ➔ INT (:8090)`** | `powershell -File jac2024/app/com/claimsprocessing/bin/pfo-int.ps1 stage -IncrementalBlueprint` | `~95s` | `.deploy/int-certification.json` |
| **5. Promote `INT ➔ PREPROD (GCloud)`** | `powershell -File jac2024/app/com/claimsprocessing/bin/pfo-preprod.ps1 stage` | `~11m` | `.deploy/preprod-certification.json` + `:preprod-certified` |
| **6. Promote `PREPROD ➔ PROD (GCloud)`** | `powershell -File jac2024/app/com/claimsprocessing/bin/cloud-promote-prod.ps1` | `~45s` | `.deploy/prod-certification.json` + `:blessed` |
| **7. Emergency `PROD` Rollback** | `powershell -File jac2024/app/com/claimsprocessing/bin/cloud-promote-prod.ps1 -Rollback` | `~5s` | Restores `.prior_revision` (`100%` traffic) |
