# RB-554 — Read & Report UAT/DLP Artifacts

**Covers:** turning a captured artifact run into a human-readable report (and the operations-manual raw material).

## Trigger
- A run finished with `DLP_ARTIFACTS=1`; you need to review results, build the manual, or attach evidence to a release.

## Preconditions & access
- A populated `build/dlp-artifacts/<run-id>/` folder (from RB-553 or any artifact-mode run). Python available (the HTML step uses python-markdown).

## Steps
1. **Generate the report** (defaults to the newest run folder):
   ```powershell
   powershell -File bin\generate-dlp-report.ps1
   # or a specific run:
   powershell -File bin\generate-dlp-report.ps1 -ArtifactDir build\dlp-artifacts\<run-id>
   ```
   → writes `report.md` + standalone `report.html` into that folder.
2. **What the report contains:** a summary line (passed/failed/skipped), a per-scenario result table, then a section per scenario with its detail, any captioned screenshots embedded (`<id>-<suffix>.png` + caption), and a call-transcript table (method, path, status, response first 600 chars; auth paths redacted).
3. **Read the raw artifacts directly** if needed: `manifest.json` (run summary, per-scenario id/ok/ms/detail), `<DLP-id>.json` (full transcript for one scenario).
4. **For the operations manual** (MR5 S12): the artifact set from ONE green spine run + the screenshots (RB-560 capture pass) is the source — assemble chapter-per-phase from the captions + screens. The report HTML is the draft skeleton.
5. **For release evidence:** `bin\package-uat-evidence.ps1` / `bin\export-uat-release-evidence.ps1` bundle results for a release handoff (RB-558).

## Verification
- `report.html` opens formatted with every scenario represented; screenshots embed where captured; transcript tables present.

## Rollback / abort
- Read-only; the report is regenerable anytime from the artifact folder. Safe to delete and regenerate.

## Escalation
- "No manifest.json" → the run wasn't made with `DLP_ARTIFACTS=1` (RB-553 step 1). Mojibake in HTML → the UTF-8 read bug pattern (rebuild reads the python output as UTF-8 explicitly — the generator already does this).

## Last rehearsed
2026-06-13 — generated from run-20260613-012334Z (10 scenarios, 20KB report.html, verified clean).
