# RB-201 — Standard Deploy

**Covers:** shipping a change through the canonical pipeline. The authoritative contract is [CICDSteps](<../CICDSteps.md>) (working-folder doc); this runbook is the operator quick-path with the failure branches that recur.

## Trigger
- A committed change is ready to deploy.

## Preconditions & access
- gcloud authed to project `claimsprocessing`.
- Working tree quiescent — no other agent editing `data/`, `util/`, `ai/`, `edi/`, `server/`, `tests/` (the clean step fails on a locked file).
- No concurrent `ci-deploy.ps1` running; deploy lane not wedged (RB-203 if it is).
- UAT gate creds available (`uat-harness` — RB-102 if the gate 401s).

## Steps

1. **Commit first** — the build should represent a known commit (`/api/health` provenance ties the running build to it):
   ```powershell
   git add -A; git commit -m "<change>"
   ```
2. **Enqueue (the multi-agent entry point — runs the pre-deploy gate, serializes via the queue):**
   ```powershell
   powershell -File bin\enqueue-deploy.ps1 -Agent <you> -Reason "<what>"
   ```
   - Pre-deploy gate runs `uat-characterize.ps1 all` against the CURRENT live build. RED = the baseline you're building on is broken → **RB-202** (do NOT `-SkipGate` unless you ARE the fix for that red, and say so in the reason).
   - If a deploy is already active, your entry queues; ensure the runner is up: `powershell -File bin\run-deploy-queue.ps1` (visibly).
3. **Watch for the truth signal** — the queue worker runs `ci-deploy.ps1`, whose output ends in either `DEPLOY COMPLETE` (+ Version/URL) or `CI/CD FAILED` (+ failing step). Exit code is the source of truth; `BUILD_NUMBER` advances only on success.
4. **Post-deploy gate** runs automatically against the newly-served build; on RED it writes `.deploy/post-deploy-gate-FAILED-<id>.json` (does not block — deploy is already live) → investigate via RB-202/RB-204.
5. **Verify live:** `curl -s .../api/health` shows the new `buildNumber` + your commit in `provenance.gitCommit`.

## Verification
- `DEPLOY COMPLETE`, health shows the new build, post-deploy gate green (no FAILED marker).

## Rollback / abort
- Bad build serving → **RB-205** (pin previous revision). The deploy itself isn't transactional; rollback is a traffic switch + code revert.

## Escalation (failure-step → action, condensed from CICDSteps)
- `release-preflight → Compile generated data layer`: schema XML out of sync → reconcile XML, retry.
- `release-preflight → Compile support scripts` (phase0): javac error in util/ai/edi → read the Phase 0 summary for file/line.
- `release-preflight → Compile JAC router`: missing symbol → read `router-compile.log` `*** Compile Errors ***`.
- `gcloud builds submit` + `password authentication failed` in container logs: Secret Manager `db-password` ≠ Cloud SQL password → **RB-303**.
- `The process cannot access the file ...`: another process holds a tree file → stop the holder, retry.

## Last rehearsed
Continuously through MR3/MR4 (≈29 builds/day cadence; 1587 live 2026-06-13).
