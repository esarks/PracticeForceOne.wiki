# RB-555 — Author a New Characterization Scenario

**Covers:** adding a scenario to `bin/uat-characterize.ps1` correctly — the pattern every DLP phase scenario and every new-feature test follows.

## Trigger
- A new feature/endpoint needs a behavioral scenario; a validation hole needs pinning; a DLP phase row needs its scenarios.

## Preconditions & access
- Read an existing scenario in the same domain as a template (the established idioms live there).
- Claim your scenario region of `uat-characterize.ps1` in AGENTS.md (shared hot file — one owner at a time).

## Steps
1. **Use the harness primitives** (do not hand-roll HTTP): `Invoke-UatApi -Method -Path -Body -Token` (returns `@{ok,status,data,raw}`; never throws), `Unwrap` (peels the `{success,data:{...}}` envelope), `Get-Prop` (tolerant field read), `$script:NoSuchId` (bogus UUID for not-found probes).
2. **Return a result, not a boolean opinion:** `Result-Ok "<what persisted>"` / `Result-Fail "<which assertion failed + observed value>"`. The detail string IS the diagnostic — make it name the value, not just "failed."
3. **Assert by round-trip, not by response echo:** create → **re-read fresh** → assert the field persisted (this is what catches silent-no-op writes — the whole point of the suite). For deletes: verify gone. For status changes: re-read the status.
4. **Add an isolation probe** where PHI/tenant data is involved: an org-B token must get 404/403 on the org-A artifact. (Requires the second-org token; degrade to SKIP if absent, never to false-pass.)
5. **B7 compliance:** it must be a behavioral scenario in this harness — do NOT add a new `tests/ui/*-static.mjs` fingerprint file (the B7 ratchet blocks those).
6. **For DLP/journey scenarios:** consume inputs from `$script:DlpLedger`, write outputs back to it, set `NoRetry=$true`, and call `Write-DlpArtifact -Suffix -Caption -Data` (+ `-ScreenUrl` to queue a screenshot) so the run produces manual-grade artifacts.
7. **Run it focused** (RB-552), get it green, then run `all` (RB-551) to confirm no interaction with other scenarios.

## Verification
- The scenario is green focused AND in `all`; its FAIL path produces a useful detail string (test it by temporarily breaking the assertion); for DLP, its artifacts appear.

## Rollback / abort
- `git checkout -- bin/uat-characterize.ps1` before commit if the scenario isn't ready; never commit a red or a narrowed suite.

## Escalation
- Scenario flaky → distinguish warm-up (re-run after ~45s) from real (RB-202); if it depends on data another scenario seeds, make the dependency explicit (ledger) or self-seed.

## Last rehearsed
The pattern is the basis of all 141 existing scenarios; formalized 2026-06-13 for the DLP authors.
