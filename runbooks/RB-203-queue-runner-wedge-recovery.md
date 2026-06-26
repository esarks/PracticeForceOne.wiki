# RB-203 — Deploy Queue-Runner Wedge Recovery

**Covers:** the deploy lane stalled because the queue-runner lock is held by a dead, wedged, or runaway process. **Performed live:** 2026-06-12 (manual, ~06:05Z: PID 55704, 4 CPU-hours, busy-loop) and again same day (pid 41352, died hard) — after which Agent3 **automated recovery** (`74fb6ca36`). This book documents the automation first and the manual fallback second.

## Trigger
- Deploys enqueue but never start; `.deploy/ci-deploy.queue-runner.lock` exists and is old.
- An agent posts "lane blocked / runner stuck" in AGENTS.md.

## Preconditions & access
- Local shell on the build machine, claimsprocessing working dir.
- NEVER kill a process without the pid-match verification in step M2 — wrong-process kills are how you turn one incident into two.

## Steps — automated path (preferred, post-`74fb6ca36`)

1. Just start the runner: `powershell -File bin\run-deploy-queue.ps1` (visibly — keep the window).
2. It self-heals both stale modes:
   - **Dead pid** holding the lock → steals it and drains the queue.
   - **Live but wedged** (heartbeat >90 min stale; a healthy entry worst-cases ~40 min) → prints `[runner-lock] WEDGED RUNNER DETECTED`, kills (same machine + lock pid only), steals, drains.
   - Fresh-heartbeat holders are never touched.
3. Watch the first queue entry start a deploy; done.

## Steps — manual fallback (if the automation itself is suspect)

M1. Read the lock: `Get-Content .deploy\ci-deploy.queue-runner.lock` → note `pid` and `startedUtc` (and `heartbeatUtc` if present).
M2. **Verify the pid IS the runner:** `Get-Process -Id <pid>` → must be `powershell` whose `StartTime` (UTC) matches the lock's `startedUtc` to the second, cwd = claimsprocessing. If it doesn't match: do NOT kill; the lock is stale-by-reuse → just delete the lock file.
M3. **Safety checks before killing a live pid:** no active Cloud Builds (`gcloud builds list --ongoing`); no java/gcloud/docker child processes under the pid (a real build in flight has children — wait instead).
M4. Kill: `Stop-Process -Id <pid> -Force`, then re-verify dead, then delete `.deploy/ci-deploy.queue-runner.lock`.
M5. Check the queue file `.deploy/ci-deploy.queue.jsonl` for pending entries; start the runner visibly to drain (or leave the lane open if empty).
M6. Check for `.deploy/deploy-FAILED-*.json` markers — each contains the original entry for re-enqueue.

## Verification
- A test/next enqueue proceeds to `DEPLOY COMPLETE`; lock file shows the new runner's pid with a fresh heartbeat.

## Rollback / abort
- None needed — killing a wedged runner loses no queued work (entries persist in the jsonl; failed ones leave markers).

## Escalation
- Recurrent wedges (>1/day) = a new failure mode: capture the runner's stack (`jstack` if java involved / transcript log), post to AGENTS.md, and check whether a recent change to `run-deploy-queue.ps1`/`ci-deploy.ps1` correlates.
- If a Cloud Build was orphaned mid-deploy: verify its outcome (`gcloud builds list`), then RB-204 to confirm what's actually serving.

## Last rehearsed
2026-06-12 — manual path (Agent3, twice) and automated path dry-tested across all 4 acquisition cases (clean / dead-pid / live-fresh respected / live-stale recovered) the same day.
