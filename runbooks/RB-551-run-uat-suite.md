# RB-551 — Run the UAT Characterization Suite

**Covers:** running `bin/uat-characterize.ps1` — the 141-scenario behavioral suite that is also the deploy gate — against the live target, and reading its result.

## Trigger
- Verify the live build's behavior; reproduce a gate result; before/after a change.

## Preconditions & access
- UAT creds in env (the harness defaults to `uat-harness@esarks.com` / `UatHarness#2026`; override with `UAT_EMAIL`/`UAT_PASSWORD`). If login 401s → RB-102.
- For cross-org isolation scenarios: a second org token (`UAT_TOKEN_ORG2`) or the org-B account (provisioned via RB-102/`provision-uat-org2.ps1`); without it, isolation scenarios skip.
- Target defaults to the live Cloud Run URL; override with `UAT_BASE_URL`.

## Steps
1. **Run all domains** (what the deploy gate runs):
   ```powershell
   powershell -File bin\uat-characterize.ps1 all
   ```
2. **Read the tail:** `==== characterization: <p>/<t> passed; <f> failed ====` then `GREEN`/`RED`. Exit code 0 = green, 1 = red.
3. **Machine-readable summary** (for CI / diffing): add `-Json` or `UAT_JSON=1` → `tests/uat/characterize-last.json` (domain, total, passed, failed, per-scenario detail).
4. **A RED result** → do NOT assume code regression → **RB-202** (the 5-branch triage: auth wipe / stale scenario / provenance / data artifact / real regression). Pull HEAD first.
5. **List scenarios without running:** `bin\uat-characterize.ps1 -List`.

## Verification
- The run completes with a pass/fail line and exit code; `characterize-last.json` matches the console if `-Json` was used.

## Rollback / abort
- Read-mostly against the live app (scenarios create disposable fixtures + clean up; some accumulate — RB-105). Ctrl-C is safe; no transaction left open by the harness itself.

## Escalation
- Login 401 (gate can't start) → RB-102. Many domains red at once → platform cause (RB-106/107) before scenario-level diagnosis.

## Last rehearsed
Continuous (every deploy); 10/10 fhir run with artifacts 2026-06-13.
