# RB-304 — Cloud Run Service Recovery

**Covers:** the `claimsprocessing-api` service down, unhealthy, serving a bad revision, or mis-scaled.

## Trigger
- `/api/health` not 200; users report the app down; a deploy left a crashing revision serving.

## Preconditions & access
- gcloud with Cloud Run admin on `claimsprocessing` (us-central1).

## Steps
1. **Triage what's serving:**
   ```
   gcloud run services describe claimsprocessing-api --region us-central1 --format="value(status.url,status.traffic,status.conditions)"
   gcloud run revisions list --service claimsprocessing-api --region us-central1 --limit 5
   ```
2. **Read the failing revision's logs:**
   ```
   gcloud logging read 'resource.type="cloud_run_revision" AND resource.labels.revision_name="<rev>"' --limit 50 --project claimsprocessing
   ```
   Common causes: `FATAL: password authentication failed` (→ RB-303 db-password), `failed to start and listen on port 8080` (init crash — DB unreachable → RB-107, or a boot error), OOM (512Mi cap — heavy request), DB init failure (boot-resilient retry should now prevent a hard-down).
3. **Fastest recovery — pin a known-good revision** (this is RB-205): route 100% traffic to the last healthy revision:
   ```
   gcloud run services update-traffic claimsprocessing-api --region us-central1 --to-revisions <GOOD_REV>=100
   ```
4. **If all revisions are unhealthy** (e.g. DB-side cause): fix the dependency first (RB-106/107 for DB, RB-303 for secret), then redeploy.
5. **Scaling issues:** current caps are min 0 / max 2 × 512Mi. Cold-start 500s right after deploy are expected for ~45s (the documented warm-up flake) — re-check before declaring down. Genuine capacity pressure = MR5 L4 (founder-gated).

## Verification
- `/api/health` 200 with the expected build; traffic on a healthy revision; logins/reads work.

## Rollback / abort
- Traffic-pinning is instant and reversible (`update-traffic` back). It's the safest first move — recover service, then diagnose.

## Escalation
- Healthy revision also fails → the cause is external (DB, secret, dependency), not the app → the relevant DB/secret book + AGENTS.md 🚨.

## Last rehearsed
Revision/traffic mechanics used during MR4 deploys; warm-up-flake behavior well-known. *Status: 🟡 pieces proven, assembled 2026-06-13.*
