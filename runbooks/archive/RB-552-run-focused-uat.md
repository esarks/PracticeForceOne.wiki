# RB-552 — Run a Focused Domain / Single Scenario

**Covers:** fast iteration while building or debugging one area, without the full ~10–15 min all-domains run.

## Trigger
- Working on one domain; reproducing one failing scenario; building new scenarios.

## Preconditions & access
- Same as RB-551 (UAT creds in env).

## Steps
1. **One domain** (known: scheduling · clinical · rcm · platform · security · portal · fhir · admin · e2e · journey):
   ```powershell
   powershell -File bin\uat-characterize.ps1 clinical
   ```
2. **A single scenario:** the harness runs whole domains, so to isolate one scenario either (a) read its block in `bin/uat-characterize.ps1` and run its calls by hand with `Invoke-UatApi`, or (b) temporarily narrow the domain's scenario list while iterating (revert before commit — never commit a narrowed suite).
3. **Watch per-scenario lines:** `PASS [123ms] <name> -> <detail>` / `FAIL ... -> <detail>`. The detail string names the exact assertion that failed.
4. **Iterate:** fix → re-run the one domain (seconds-to-a-minute) → green → then run `all` once before deploying (RB-551).

## Verification
- The focused domain is green; the full `all` run is green before you ship.

## Rollback / abort
- If you narrowed the scenario list to iterate, `git checkout -- bin/uat-characterize.ps1` (or revert the narrowing) before committing.

## Escalation
- A scenario passes focused but fails in `all` → ordering/shared-state dependency (or data accumulation, RB-105); a journey scenario only makes sense in chain order (RB-553).

## Last rehearsed
Continuous during MR4 A5 conversion (run one domain per slice).
