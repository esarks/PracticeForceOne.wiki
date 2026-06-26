# RB-553 — Run the DLP Journey Chain

**Covers:** executing the Day-in-the-Life-of-a-Patient chained scenarios with artifact capture. ⚠️ **The `journey` domain scenarios themselves are being built (MR5 S0/S1, AgentDLP1);** the *execution infrastructure* (S1a) is live now, so this runbook is usable for the infra today and complete once the scenarios land.

## Trigger
- Run the patient-journey chain; produce operations-manual artifacts; certify the spine.

## Preconditions & access
- UAT creds (RB-551). ClearDLP (S0) available for the fresh-start step (until then, RB-108/RB-116 restage is the fallback).
- Artifact mode requires nothing special — just the env flag.

## Steps
1. **Enable artifact capture + set a run-id** (the run-id tags artifacts and, later, the ClearDLP deletion key):
   ```powershell
   $env:DLP_ARTIFACTS = "1"
   $env:DLP_RUN_ID = "run-" + (Get-Date -Format "yyyyMMdd-HHmmss")  # or let it auto-generate
   ```
2. **Run the journey domain** (DLP-A00 runs ClearDLP + baseline manifest first, then the chain):
   ```powershell
   powershell -File bin\uat-characterize.ps1 journey
   ```
3. **Read chain semantics:** a journey failure HALTS the chain — downstream scenarios print `SKIPPED-UPSTREAM` and are excluded from the pass/fail math (so the count reflects only what ran). The FIRST `FAIL` is the real cause; fix it, then restart the whole chain (journey scenarios are never retried — re-running mid-chain would double-seed).
4. **Artifacts land in** `build/dlp-artifacts/<run-id>/`: per-scenario `<DLP-id>.json` (result + call transcript, auth redacted), `manifest.json` (run summary), `<DLP-id>-<suffix>.png/.caption.txt` (captioned artifacts/screens), `screens-manifest.txt` (queued for the screenshot pass).
5. **Generate the report:** RB-554 (`bin\generate-dlp-report.ps1`) → `report.md` + `report.html`.
6. **Restart clean** for another run: ClearDLP (S0) by run-id, or RB-116 full restage if the baseline is suspect.

## Verification
- Spine A00→G04 green twice consecutively without manual intervention (the S8 acceptance); the artifact folder is complete (one `<id>.json` per scenario + manifest + report).

## Rollback / abort
- The chain is designed to be torn down by ClearDLP (DLP-G04). A broken run leaves run-id-tagged artifacts in the DB — clear them with ClearDLP for that run-id (RB-115) before re-running.

## Escalation
- Chain halts at DLP-A00 → ClearDLP/baseline problem (RB-115/RB-116), not a scenario bug. Halts mid-chain → the first FAIL's detail names the seam that broke; that phase's owner per the (future) lane split.

## Last rehearsed
S1a infrastructure executed 2026-06-13 (fhir domain proof, 10/10 + artifacts). The `journey` scenarios are pending AgentDLP1 (S0/S1).
