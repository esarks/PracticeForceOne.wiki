# RB-204 — Deploy Forensics via Provenance

**Covers:** answering "what is actually running right now, and does it contain commit X?" with proof — the method that resolved the build-1580 acceptance forensics and is the mandatory first step before declaring any "regression."

## Trigger
- A scenario fails and someone suspects "the fix didn't ship" / "a stale image is serving."
- After any deploy whose pipeline behaved oddly (queue recovery, retried build, cache suspicion).
- Before re-running a gate during an active fix (the `confirm HEAD before re-gating` lesson: stale scenarios mimic code regressions).

## Preconditions & access
- Nothing beyond curl/gcloud; the app exposes everything needed.

## Steps

1. **Read live provenance:**
   ```bash
   curl -s https://claimsprocessing-api-jlf45pqlma-uc.a.run.app/api/health
   ```
   The `provenance` block carries: `buildNumber`, `gitCommit`, `gitDirty`, `contentHash` (sha256 over router .class + UI at build time).
2. **Answer "does it contain commit X?":**
   ```bash
   git merge-base --is-ancestor <X> <provenance.gitCommit> && echo CONTAINED || echo NOT-CONTAINED
   ```
   `gitDirty: true` means the build machine's tree had uncommitted changes at build time — containment of X is then necessary but not sufficient; compare `contentHash` across builds if it matters.
3. **Map build → Cloud Build run:** `gcloud builds list --limit 10` → match by time; `gcloud builds describe <id>` for logs/status. Confirms whether the image serving is the build you think it is.
4. **Confirm which revision serves:** `gcloud run services describe claimsprocessing-api --region us-central1 --format "value(status.traffic)"` — catches "new build succeeded but traffic still on old revision."
5. **If a class-level question remains** ("is the fixed class IN the image?"): pull the image by digest from Artifact Registry and `javap -p` the class — the discriminator used in the PATIENT_MEDICATIONS forensics. (Heavy; rarely needed now that builds are moving hermetic under the CICD MR.)
6. **Then and only then** judge the failing scenario: if provenance proves the fix is serving, the suspect order is (a) stale scenario file — `git pull` and re-check the scenario's own HEAD, (b) data artifact → RB-105, (c) genuine regression.

## Verification
- You can state, with the three identifiers (buildNumber, gitCommit, contentHash), exactly what is serving — and your conclusion names which of (a)/(b)/(c) the failure is.

## Rollback / abort
- Read-only book; nothing to roll back.

## Escalation
- Provenance contradicts Cloud Build records (hash mismatch, commit not in history): treat as a supply-chain-grade anomaly — freeze deploys, AGENTS.md 🚨, capture both records verbatim.

## Last rehearsed
2026-06-12 — used in anger repeatedly (1580 acceptance, post-restore gate, wedge aftermath).
