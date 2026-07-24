# PracticeForceOne Clinical Codebase Map

Review date: 2026-06-23
Last updated: 2026-06-23

## Purpose

This page helps agents find the code paths that support PracticeForceOne clinical workflows (MR2-MR6 delivered; MR7 is the active backlog). It is a map for reading and changing the code; it is not a substitute for inspecting the current files before editing.

## Core App Location

Application checkout:

`C:\Users\ptm\OneDrive\Documents\GitHub\ArchitectsCompanion\jac2024\app\com\claimsprocessing`

Wiki (edited in-repo since 2026-06-12; pfo-wiki-sync is frozen/read-only legacy):

`C:\Users\ptm\OneDrive\Documents\GitHub\ArchitectsCompanion\ArchitectsCompanion.wiki`

## Clinical UI Surfaces

| Surface | Primary files |
| --- | --- |
| Calendar | `ui/public/practice-ehr-calendar.html`, `ui/public/practice-ehr.js`, `ui/public/practice-ehr.css` |
| Patient Chart | `ui/public/patient-chart.html`, `ui/public/patient-chart.js`, shared CSS/assets |
| Kanban | `ui/public/kanban.html`, `ui/public/kanban.js`, `ui/public/kanban.css` |
| Portal | Portal HTML/JS/CSS under `ui/public` plus portal registration/check-in modules |
| Portal Users | Portal user/admin UI modules under `ui/public` |
| Encounter | Encounter workspace logic in `practice-ehr.js` and related HTML fragments |
| Charge Review | Charge-review logic in `practice-ehr.js` and supporting APIs |
| Help/UAT | `ui/public/help/page-help-content.js`, `ui/public/uat-tests.js` |

## Router And API Areas

| Area | Expected code location |
| --- | --- |
| App router | `server/ClaimsProcessingRouter.script` |
| Appointments | `/api/appointments` handlers |
| Encounter | `/api/encounters` handlers |
| Charge review | `/api/charge-review` handlers |
| Patient chart bundle | Patient/chart bundle handlers |
| Patient insurance | `/api/patient-insurances` handlers |
| Portal registration/check-in | Portal endpoints and form/evidence handlers |
| Clinical tasks | `/api/clinical-tasks` canonical handler |
| CPT/HCPCS/medication search | Reference-code and medication lookup endpoints |

## Data And Seed Areas

| Area | Files/tables |
| --- | --- |
| Generated model definitions | `data/ClaimsProcessingDdl.xml` and generated artifacts where applicable |
| Schema migrations | `ddl/schema/*.sql` |
| Staging seeds | `stage/staging-seed-data.json`, `ui/public/stage/staging-seed-data.json`, staging seed builders |
| Clinical tasks | `clinical_tasks` |
| Appointment/encounter bridge | Appointment, encounter, note, diagnosis, charge-review, and encounter-charge tables |
| RCM tables | Patient, payer, insurance, claim, claim line, denial, payment, statement, authorization, eligibility, and reporting tables |

## Validators And Evidence

| Validator area | Files |
| --- | --- |
| MR2 static suite | `bin/validate-mr2-static-suite.ps1` |
| Release evidence | `bin/export-mr2-release-evidence.ps1`, `bin/validate-mr2-release-evidence*.ps1` |
| Kanban static proof | `tests/ui/verify-kanban-static.mjs` and focused Kanban validators |
| Calendar proof | Calendar/provider openings validators under `tests/ui` |
| Patient Chart/Encounter proof | Patient chart and encounter pilot validators |
| Care-plan-lite proof | Clinical task validators and UAT scenario |
| UAT catalog | `tests/uat/scenarios`, `tests/uat/run-uat.mjs`, `ui/public/uat-tests.js` |

## JAC-Safe Editing Rules

1. Read current files before editing; do not assume old wiki text is accurate.
2. Preserve tenant scoping and auth patterns.
3. Use prepared statements for router data access.
4. Add PHI audit coverage for clinical, portal, chart, and insurance endpoints.
5. Keep UI state derived from source records where workflow state matters.
6. Update validators and UAT catalog when behavior changes.
7. Avoid concurrent deploys and coordinate through `AGENTS.md`.

## Common Verification Commands

| Command | Use |
| --- | --- |
| `node --check ui/public/practice-ehr.js` | Calendar, encounter, or charge-review JS changes |
| `node --check ui/public/patient-chart.js` | Patient Chart JS changes |
| `node --check ui/public/kanban.js` | Kanban JS changes |
| `cmd /c bin/compile-router.bat` | Router/API changes |
| `powershell -File bin\validate-mr2-static-suite.ps1` | MR2 static regression |
| `powershell -File bin\check-jac-compliance.ps1` | JAC architecture guard |

## Related Documents

- [PracticeForceOnePracticeEHRBuildPlan](<PracticeForceOnePracticeEHRBuildPlan.md>)
- [PracticeForceOnePracticeEHRCapabilities](<PracticeForceOnePracticeEHRCapabilities.md>)
- [PracticeForceOneWorkflowUATCoverage](<PracticeForceOneWorkflowUATCoverage.md>)

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Verified the cited code paths still exist in the repo (server/ClaimsProcessingRouter.script, ui/public/kanban.js, data/ClaimsProcessingDdl.xml, bin/validate-mr2-static-suite.ps1) and the three Related Documents resolve to real wiki pages. The map remains an accurate reference for current code.
- Corrected drift: refreshed the Review/Last-updated stamps to 2026-06-23; updated the Purpose framing from "through MR2" to MR2-MR6 delivered / MR7 active; fixed the stale standalone wiki-checkout path (ArchitectsCompanion.wiki is now edited in-repo since 2026-06-12, pfo-wiki-sync frozen); converted the three Related Documents links from bare wiki-style to relative [Page](<Page.md>) form.
- Left the MR2-named validators/commands intact: they map to files that actually exist in the repo and are historically correct, not stale claims.
