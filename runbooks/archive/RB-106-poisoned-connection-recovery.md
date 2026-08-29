# RB-106 — Poisoned-Connection Recovery (25P02)

**Covers:** app-wide 500s caused by a shared JDBC connection left in `25P02 current transaction is aborted` after an un-rolled-back SQL error. Lived through 2026-06-10 (INCIDENT-2026-06-10-SHARED-CONN-ABORT); structurally fixed, but the manual recovery path is here for any residual recurrence.

## Trigger
- Progressive/app-wide HTTP 500s — login, encounter create, "practice schema ensure", etc. all failing on one instance.
- Logs show `current transaction is aborted, commands ignored until end of transaction block` (SQLSTATE 25P02).

## Preconditions & access
- gcloud (Cloud Run revision control), RB-103 DB access for diagnosis.

## Steps
1. **Confirm the signature:** the errors are 25P02, NOT auth (RB-102) or exhaustion (RB-107 — check `num_backends` to rule that out). 25P02 = one bad statement poisoned a connection that subsequent requests reuse.
2. **Identify the poisoning statement** (so it's actually fixed, not just cleared): Cloud Logging for the FIRST 5xx before the cascade — the originating SQL error (historically a bad cast like `""::date` without `NULLIF(?, '')::date`, or a sparse-JEO write).
3. **Clear the poisoned instance now** — recycle the serving revision so its connections are rebuilt:
   ```
   gcloud run services update claimsprocessing-api --region us-central1 --no-traffic ... # or redeploy current revision
   ```
   (Simplest reliable clear: re-deploy the current build, or `gcloud run services update --update-env-vars _POKE=$(date)` to force new instances.)
4. **Verify recovery:** `/api/health` 200 + a login + a write all succeed.
5. **Fix the root statement** so it can't re-poison: the structural fix is in `DbConnectionFactory.getConnection()` (probes `SELECT 1`; on 25P02 → rollback + `setAutoCommit(true)`) and, post-jac2026.1, J3.1 generator-level rollback-on-failure. If a NEW raw statement is poisoning, wrap it / use `NULLIF` casts / give it its own connection.

## Verification
- App-wide writes succeed; no 25P02 in fresh logs; the originating statement is fixed or guarded.

## Rollback / abort
- Recycling a revision is non-destructive; if the new instances also poison immediately, the originating statement is in the deployed code → RB-205 (pin a known-good prior revision) while you fix it.

## Escalation
- If recycling doesn't clear it, the poison is being re-created every request by deployed code → RB-205 + urgent fix; AGENTS.md 🚨.

## Last rehearsed
2026-06-10 (lived incident, fix shipped build 1495). *Status: 🟢 structurally fixed; manual path formalized 2026-06-13.*
