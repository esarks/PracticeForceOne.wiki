# RB-303 — Secret Rotation

**Covers:** rotating a secret in GCP Secret Manager and getting the new value into the serving app without an outage. ⚠️ **Status: 🔴 never performed end-to-end** — the pieces are known (a secret went to v4 once) but the full rotate→restart→verify→retire loop hasn't been run.

## Trigger
- Credential suspected leaked; periodic hygiene; staff/agent offboarding (RB-403); DB password change.

## Preconditions & access
- gcloud with Secret Manager admin + Cloud Run deploy on `claimsprocessing`.
- Know the consumer: secrets in play are `db-password`, `jwt-secret`, `smtp-password`, `anthropic-api-key` (all Cloud Run runtime env via `--update-secrets`), plus the UAT gate creds.

## Steps (general — DB password is the dangerous one, called out)
1. **Add a new version** (does NOT affect running app — it pins `:latest` only on next deploy):
   ```
   echo -n "<NEW_VALUE>" | gcloud secrets versions add <secret> --data-file=- --project claimsprocessing
   ```
2. **For `db-password` specifically — order matters or you self-inflict an outage:** the Cloud SQL user's password and the secret must change TOGETHER. Either change the DB user password to the new value FIRST then add the secret version, or the new Cloud Run revision crashes at startup with `FATAL: password authentication failed` (the documented CICDSteps failure). Coordinate as one step.
3. **Roll the app onto the new version** — secrets are read at container start, so force new instances: redeploy current build (`RB-201`) or `gcloud run services update claimsprocessing-api --region us-central1 --update-secrets=...:latest`.
4. **Verify:** `/api/health` 200; for db-password, a login + a write (proves the DB cred works); for jwt-secret, note that rotating it invalidates all live tokens (everyone re-logs in — acceptable, but know it); for anthropic-api-key, an AI feature call succeeds.
5. **Disable the old version** once the new one is confirmed serving:
   ```
   gcloud secrets versions disable <OLD_VERSION> --secret <secret> --project claimsprocessing
   ```
   (Disable, don't destroy, until a full cycle confirms nothing else used it.)

## Verification
- App healthy on the new secret version; old version disabled; for db-password, writes succeed.

## Rollback / abort
- Re-enable the old version + redeploy (it's still `:latest`? no — re-add it as a new version or re-point). For db-password: revert BOTH the DB user password and the secret together.

## Escalation
- App crashes post-rotation with auth failure → almost always the db-password ordering (step 2); restore the old value on both sides, then redo as one coordinated change.

## Last rehearsed
**NEVER end-to-end.** P0 for the launch bar (a leaked credential with no rotation procedure is a first-page finding).
