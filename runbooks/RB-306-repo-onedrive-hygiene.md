# RB-306 — Repo / OneDrive Hygiene & Git-Lock Recovery

**Covers:** keeping the canonical working tree healthy given the founder decision that it lives permanently in PC OneDrive, and recovering from the git-lock contention that multi-agent work produces.

## Trigger
- `fatal: Unable to create '.git/index.lock': File exists` (concurrent git ops — common with multiple agents).
- Suspected OneDrive sync corruption; "is my tree sane?"; pre-deploy sanity.

## Preconditions & access
- Local shell in the repo root.

## Steps — git-lock contention (the frequent one)
1. **Wait, don't force.** The lock usually clears in seconds (another agent mid-commit). Poll:
   ```powershell
   $n=0; while ($n -lt 8 -and (Test-Path .git\index.lock)) { Start-Sleep 5; $n++ }
   ```
2. **Only if it persists AND no git process is running** (check Task Manager for `git.exe`): the holder crashed → `Remove-Item .git\index.lock`. Never delete it while a git process is live.
3. Retry the operation.

## Steps — OneDrive hygiene (the standing risk the founder accepted)
1. **Pin the repo "Always keep on this device"** — File Explorer → repo folder → right-click → Always keep on this device. Prevents OneDrive dehydrating files into placeholders mid-build (a corruption/again-download hazard).
2. **Periodic integrity check:**
   ```powershell
   git fsck --full
   git status   # should be clean or intentional
   ```
3. **Confirm GitHub is the recovery copy:** `git fetch; git log origin/master..HEAD` (unpushed) and `git log HEAD..origin/master` (unpulled). Push-before-deploy is the discipline that keeps GitHub authoritative for the pipeline (the CICD MR makes this structural).
4. **OneDrive conflict files** (`<name>-<MACHINE>.md` etc.) appearing in the tree = sync collided with an edit → reconcile by hand, delete the conflict copy, commit the intended version.

## Verification
- `git fsck` clean; `git status` as expected; no `.git/index.lock`; no OneDrive conflict artifacts in the tree.

## Rollback / abort
- If the local tree is corrupted beyond `fsck` repair: re-clone from GitHub into a scratch path, verify it builds (RB: CICD C0.2 bootstrap), and treat GitHub as the source of truth (the whole point of push-discipline).

## Escalation
- Repeated corruption → the OneDrive risk is materializing; revisit with the founder (the move-out-of-OneDrive option was declined, so mitigation is the lever).

## Last rehearsed
git-lock waits used continuously this session (every commit guarded). *Status: 🟡 formalized 2026-06-13.*
