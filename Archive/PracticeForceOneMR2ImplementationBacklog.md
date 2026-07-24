# PracticeForceOne MR2 Implementation Backlog

> HISTORICAL RECORD (as of 2026-06-23): MR2 is a DELIVERED, historical release. This page is the
> retrospective implementation backlog as it stood at the MR2 standalone-ambulatory milestone
> (delivered 2026-06-05). The platform has since shipped MR3, MR4, MR5, and MR6 (DELIVERED
> 2026-06-22, live build ~1953); the active backlog is now MR7
> ([PracticeForceOneMR7Table.md](<PracticeForceOneMR7Table.md>)), and live prod build is ~2048.
> Build baselines such as `1200`, the `bin\ci-deploy.ps1` deploy step, and "now planned"/"still
> required" wording below are preserved as the MR2-era record -- treat them as "current as of the
> MR2 milestone," NOT the present live state. The current canonical deploy is the hermetic Cloud
> Build pipeline (app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml); `bin\ci-deploy.ps1`
> is now BREAK-GLASS ONLY.

Review date: 2026-06-05
Last updated: 2026-06-05

## Build Direction

PracticeForceOne MR2 is now planned as a complete standalone ambulatory practice platform.

External systems may be treated as historical data sources for migration or archive import, but they are not required runtime integrations and are not the target source of truth.

There may be no real clinic available during MR2. Implementation must therefore be completed and proven against seeded demo/staging practices, seeded patients, seeded providers, seeded appointments, and mock payer/clearinghouse/eligibility/payment/denial integrations.


## JAC Boundary

Every implementation ticket must remain inside the canonical JAC constraints:

- Server routes live in `server/ClaimsProcessingRouter.script`.
- No new service/repository/entity/gateway layers.
- Generated data/model rules remain intact.
- Tenant/practice scoping must be explicit.
- JDBC work follows existing explicit close/finally patterns.
- UI changes stay in existing `ui/public` surfaces unless a new page is explicitly required.
- Tests and how-to updates are part of the ticket, not optional follow-up.


## Ticket Backlog

| Ticket | Owner | Scope | Primary files | Verification | Depends on |
| --- | --- | --- | --- | --- | --- |
| MR2-A1-001 | Agent1 | Finalize standalone source-of-truth matrix with PracticeForceOne as target owner for clinical, scheduling, chart, portal, medication, billing, and reporting domains | Wiki worksheets | Wiki review, no unknown target owners unless deferred | User direction |
| MR2-A1-002 | Agent1 | Define seeded standalone demo practice/provider/location/date range and appointment types | Pilot scope worksheet, roadmap, staging seed docs | Updated worksheet, seeded data plan, and roadmap | MR2-A1-001 |
| MR2-A1-003 | Agent1 | Define import-preview tickets for historical patients, insurance, appointments, meds, allergies, problems, documents, claims, denials, A/R | Import preview spec, staging plan | Preview requirements by domain | MR2-A1-001 |
| MR2-A1-004 | Agent1 | Calendar pilot: availability template setup, full-day slots, selected-slot scheduling pane, exact Kanban handoff | Calendar UI/tests; router only if needed | Static and browser proof | MR2-A1-002 |
| MR2-A1-005 | Agent1 | Patient Chart / Encounter pilot templates and state rules | Patient Chart/Encounter UI/tests; router only if needed | Static and UAT proof | MR2-A1-002 |
| MR2-A1-006 | Agent1 | Medication reconciliation source/status workflow with RxNorm/sounds-like selection | Medication/Patient Chart/Encounter UI/tests | Static and UAT proof | MR2-A1-005 |
| MR2-A1-007 | Agent1 | Deploy and prove Patient Chart top portal review actions, Patient Chart **Go to Kanban**, portal **Use registration phone**, and tolerant empty-response review-save parsing | `ui/public/patient-chart.js`, `ui/public/patient-chart.html`, `ui/public/portal/portal.js`, portal/chart tests | Deployed in build `1200`; focused static proof passes; credentialed browser/API UAT remains for final MR2 runtime closure | Build 1200 baseline |
| MR2-A2-001 | Agent2 | Finalize standalone day-board visible lanes and source-record rules | Day-board contract, Kanban docs | Contract review | MR2-A1-001 |
| MR2-A2-002A | Agent2 | Kanban source-record contract hardening for day-one lanes: card identity, source markers, invalid-transition guards | `ui/public/kanban.js`, `ui/public/kanban.html`, `tests/ui/verify-kanban-static.mjs` | Static Kanban proof; browser UAT after integration | MR2-A2-001 |
| MR2-A2-002 | Agent2 | Implement first day-board lane group: scheduling, scheduled, review registration, insurance exception, arrived, rooming, provider-ready | Kanban UI/tests | Static and browser UAT | MR2-A2-001 |
| MR2-A2-003 | Agent2 | Implement documentation/coding/charge-review lane group | Kanban, Encounter, coding UI/tests | Static and browser UAT | MR2-A1-005 |
| MR2-A2-004 | Agent2 | Implement denial/A/R follow-up work cards as PracticeForceOne-owned workflow | Kanban, claims/billing UI/tests | Static and UAT proof | MR2-A3-003 |
| MR2-A2-005 | Agent2 | Implement lightweight orders/results/follow-up cards | Kanban, Patient Chart UI/tests | Static and UAT proof | MR2-A1-005 |
| MR2-A2-006 | Agent2 | Implement outpatient procedure readiness cards/views | Kanban, Patient Chart UI/tests | Static and UAT proof | MR2-A2-005 |
| MR2-A3-CLINICAL-001 | Agent3 | Static MR2 evidence contract for lightweight Clinical Follow-Up / Procedure Readiness work in Kanban and Patient Chart, including result review ownership, procedure blockers, completed-work suppression, and scope-boundary help | `tests/uat/scenarios/mr2-clinical-followup-procedure-readiness.json`, `tests/ui/verify-mr2-clinical-followup-procedure-readiness-static.mjs`, `bin/validate-mr2-clinical-followup-procedure-readiness.ps1`, `ui/public/uat-tests.js`, `tests/uat/run-uat.mjs` | Static guard and UAT catalog proof; runtime browser/API proof still required | MR2-A2-005, MR2-A2-006 |
| MR2-A3-DASHBOARD-001 | Agent3 | Static MR2 evidence contract for Kanban as owner dashboard: My Work, Team Queue, Unassigned, Assigned To, blocked owner summaries, and board-derived blocked metrics | `tests/uat/scenarios/mr2-owner-dashboard-blocked-work.json`, `tests/ui/verify-mr2-owner-dashboard-blocked-work-static.mjs`, `bin/validate-mr2-owner-dashboard-blocked-work.ps1`, `ui/public/uat-tests.js`, `tests/uat/run-uat.mjs` | Static guard and UAT catalog proof; runtime browser/API proof still required | MR2-A2-001 |
| MR2-A3-001 | Agent3 | Define staging import apply/rollback/clear rules for standalone historical migration | Staging plan, staging docs | Wiki and staging proof | MR2-A1-003 |
| MR2-A3-IMPORT-001 | Agent3 | Import-preview safety contract for preview-first row actions, blocking conditions, rollback evidence, clear/reset preservation, and historical portal repair | `tests/uat/scenarios/mr2-import-preview-safety.json`, `tests/ui/verify-mr2-import-preview-safety-static.mjs`, `bin/validate-mr2-import-preview-safety.ps1`, `ui/public/uat-tests.js`, `tests/uat/run-uat.mjs` | Static guard and UAT catalog proof; no runtime import write path | MR2-A3-001 |
| MR2-A3-002 | Agent3 | Runtime UAT for portal registration insurance promotion and duplicate Kanban prevention | UAT matrix, app tests | Browser/API/data proof | Current build baseline |
| MR2-A3-PORTAL-002A | Agent3 | Static contract for portal registration -> Portal Users review -> Create Patient / Chart -> insurance/card/medication visibility -> reviewed return -> duplicate-card prevention | `tests/uat/scenarios/mr2-portal-registration-chart-insurance.json`, `tests/ui/verify-mr2-portal-registration-chart-insurance-static.mjs`, `bin/validate-mr2-portal-registration-chart-insurance.ps1`, `ui/public/uat-tests.js`, `tests/uat/run-uat.mjs` | Static guard and UAT catalog proof; browser/API/data proof still required by MR2-A3-002 | MR2-A3-002 |
| MR2-A3-003 | Agent3 | Define and implement mock-backed standalone RCM ownership: claims, clearinghouse, payments, denials, A/R, statements, eligibility, authorizations | RCM docs, roadmap, staging/mock docs, app tests | Owner matrix and mock UAT with no external EHR runtime dependency | MR2-A1-001 |
| MR2-A3-RCM-001 | Agent3 | Mock RCM evidence inventory and static guard for existing mock payer/clearinghouse/eligibility/ERA/denial/A/R assets | `tests/ui/verify-mr2-mock-rcm-static.mjs`, `tests/uat/scenarios/mr2-standalone-mock-rcm.json`, `bin/validate-mr2-mock-rcm-evidence.ps1` | Static mock-RCM guard and evidence validator; build `1200` live baseline | MR2-A3-003 |
| MR2-A3-RCM-002 | Agent3 | Upgrade MR2 mock RCM UAT contract so it delegates to full revenue cycle runtime proof before passing | `ui/public/uat-tests.js`, `tests/uat/scenarios/mr2-standalone-mock-rcm.json`, `tests/ui/verify-mr2-mock-rcm-static.mjs`, `bin/validate-mr2-mock-rcm-evidence.ps1` | Static guard proves delegated full-cycle runtime requirement; browser/API execution remains required | MR2-A3-RCM-001 |
| MR2-A3-RCM-003 | Agent3 | RCM cutover/readiness checklist guard for domain ownership, MR2 state, implementation/import path, reconciliation proof, rollback rules, cutover blockers, source identifiers, and owner/admin report requirements | `tests/ui/verify-mr2-rcm-cutover-readiness-static.mjs`, `bin/validate-mr2-rcm-cutover-readiness.ps1`, `PracticeForceOneMR2StandaloneRCMChecklist.md`, `PracticeForceOneMajorRelease2.md`, `PracticeForceOneMR2UATEvidenceMatrix.md` | Static checklist guard passes; browser/API/data UAT still required for source ids and report rows | MR2-A3-RCM-002 |
| MR2-A3-RCM-004 | Agent3 | Imported/open RCM follow-up contract for claim, rejection, denial, payment/ERA, A/R, patient-balance source identity, blockers, Kanban context, duplicate prevention, and runtime evidence | `PracticeForceOneMR2ImportedOpenRcmFollowupContract.md`, `tests/ui/verify-mr2-imported-open-rcm-followup-static.mjs`, `bin/validate-mr2-imported-open-rcm-followup.ps1` | Static contract guard passes; UAT catalog registration deferred while shared UAT catalog files are dirty; browser/API/data UAT still required | MR2-A3-RCM-003 |
| MR2-A3-STAGE-003 | Agent3 | Strengthen staging seed browser scenario so credentialed execution records selected Promote scope and source-id evidence for practice, patient, appointment, claim, mock payer, ERA/payment, denial, A/R, and clear preview | `ui/public/uat-tests.js`, `tests/uat/scenarios/mr2-staging-seed-standalone-rcm.json`, `tests/ui/verify-mr2-staging-seed-static.mjs`, `bin/validate-mr2-staging-seed-evidence.ps1` | Static guard proves runtime-evidence source-id requirements; credentialed browser run still required | MR2-A3-001 |
| MR2-A3-HELP-001 | Agent3 | Static help/usability coverage guard for MR2-touched portal, Kanban, Patient Chart, staging, dynamic forms, medication, and lightweight clinical follow-up workflows | `tests/ui/verify-mr2-help-coverage-static.mjs`, `bin/validate-mr2-help-coverage.ps1`, existing help pages | Static guard passes; runtime usability walkthrough still required | MR2-A3-PORTAL-002A, MR2-A3-STAGE-003, MR2-A3-CLINICAL-001, MR2-A3-DASHBOARD-001 |
| MR2-A3-004 | Agent3 | Implement release evidence process for every MR2 slice | UAT matrix, AGENTS.md, docs | Evidence record per slice | All implementation tickets |
| MR2-A3-RELEASE-001 | Agent3 | Expand MR2 release evidence packaging to include the current contracts: mock RCM, staging seed, import-preview safety, portal registration/chart/insurance, clinical follow-up/procedure-readiness, owner dashboard/blocked-work, medication reconciliation, scheduling/provider calendar, Patient Chart/Encounter pilot, and RCM cutover readiness | `bin/export-mr2-release-evidence.ps1`, `bin/validate-mr2-release-evidence-package.ps1`, contract validators | Export and validation package passes with ten scenarios, one readiness contract, and eleven validators; browser/API UAT still required for runtime completion | MR2-A3-RCM-001, MR2-A3-STAGE-003, MR2-A3-IMPORT-001, MR2-A3-PORTAL-002A, MR2-A3-CLINICAL-001, MR2-A3-DASHBOARD-001, MR2-A1-006, MR2-A1-004, MR2-A1-005, MR2-A3-RCM-003 |
| MR2-A3-RELEASE-002 | Agent3 | Static completeness guard for MR2 release evidence packaging so the exporter cannot silently drop any of the ten current contract scenarios, RCM readiness contract, validators, source files, or runtime-UAT boundaries | `tests/ui/verify-mr2-release-evidence-static.mjs`, `bin/validate-mr2-release-evidence-static.ps1`, `bin/export-mr2-release-evidence.ps1` | Static guard passes and package export still validates with ten scenarios, one readiness contract, and eleven validators | MR2-A3-RELEASE-001 |
| MR2-A3-RELEASE-003 | Agent3 | Single MR2 static-suite gate for all current Agent3 static contracts, UAT catalog registration, and temporary release package export/validation | `bin/validate-mr2-static-suite.ps1` | Static suite passes; browser/API/runtime UAT still required for runtime completion | MR2-A3-RELEASE-002, MR2-A3-HELP-001 |
| MR2-A3-RUNTIME-001 | Agent1 | Credentialed MR2 runtime UAT wrapper for all 13 registered MR2 browser/API scenarios, report validation, evidence packaging, release evidence export, and handoff validation | `bin/run-mr2-runtime-uat.ps1`, `bin/validate-mr2-runtime-uat-report.ps1`, `tests/ui/verify-mr2-runtime-uat-wrapper-static.mjs`, `bin/validate-mr2-runtime-uat-wrapper.ps1` | Static wrapper guard passes with `runtimeScenarioCount=13`; blocked evidence is written when `UAT_PASSWORD` is absent; actual runtime proof requires credentialed execution | MR2-A3-RELEASE-003 |
| MR2-A3-STAGE-004 | Agent3 | MR2 demo reset procedure for seeded standalone practice reset, preservation rules, and post-reset runtime proof packaging | `PracticeForceOneMR2DemoResetProcedure.md`, `tests/ui/verify-mr2-demo-reset-procedure-static.mjs`, `bin/validate-mr2-demo-reset-procedure.ps1` | Static procedure guard passes; credentialed reset runtime proof remains | MR2-A3-STAGE-003, MR2-A3-RUNTIME-001 |
| MR2-A3-005 | Agent3 | Canonical deploy when user requests approved app slice deployment | App repo | `bin\ci-deploy.ps1`, health/static proof | Verified app slice |


## Runtime Integration Rule

No MR2 ticket should require an external EHR to operate at runtime.

Allowed external dependencies and mock services:

- mock clearinghouse connections for claims until a real vendor is approved
- mock payer eligibility services until a real vendor is approved
- RxNorm/reference-code downloads
- patient communications providers
- document/archive imports
- mock payment/ERA sources where owned by PracticeForceOne workflow

External systems may provide data feeds, but PracticeForceOne must remain the operational source of truth for the MR2 target workflow once the data is accepted. For MR2 completion, mock payer/clearinghouse/ERA/denial services are sufficient when they exercise the same workflow states, audit evidence, and failure paths expected from real services.

Mock integration completion rule:

- Mock payer, clearinghouse, eligibility, payment, ERA, and denial behavior is sufficient for MR2 completion when it is deterministic, seeded, tenant-scoped, auditable, and covered by UAT.
- Real integration replacement must use the same PracticeForceOne workflow contracts and may not change Kanban, Patient Chart, Calendar, Encounter, or RCM ownership semantics.


## Completion Rule

A ticket is complete only when:

- source-of-truth owner is known
- UI/API behavior is implemented or explicitly documented as deferred
- static checks pass
- runtime or UAT proof exists where applicable
- how-to/help content is updated
- JAC constraints are satisfied
- deploy evidence exists if deployed

---

## Review Epilog -- 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Verified against current truth: MR2 is DELIVERED/historical (confirmed by the sibling [PracticeForceOneMajorRelease2.md](<PracticeForceOneMajorRelease2.md>) HISTORICAL RECORD banner; MR3-MR6 shipped, MR6 delivered 2026-06-22 live build ~1953, active backlog is now MR7, live prod build ~2048). No [[wikilinks]] were present in the body; the doc uses bare ticket names and file paths.
- Corrected: added a HISTORICAL RECORD banner at the top framing this as the MR2-milestone backlog so the embedded build baselines (`1200`), the `bin\ci-deploy.ps1` deploy step (now BREAK-GLASS ONLY, superseded by the hermetic Cloud Build pipeline), and the "now planned / still required" wording read as MR2-era state rather than present live state. The ticket table, owners, scopes, and per-ticket build references were preserved unchanged as the historical record.
- Flag: this backlog was authored against build `1200` and pre-cutover deploy tooling; if the founder wants it kept evergreen rather than archival, the per-ticket build/deploy references would need a separate refresh -- left as-is here to preserve the historical milestone record.
