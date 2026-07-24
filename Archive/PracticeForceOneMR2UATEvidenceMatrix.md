# PracticeForceOne MR2 UAT Evidence Matrix

Review date: 2026-06-05
Last updated: 2026-06-05

## Core Rule

MR2 work is not done when a screen renders.

Each slice needs evidence that the source record, workflow state, staff action, patient safety rule, billing/source-of-truth rule, and rollback or repair behavior are understood.

## Current Functionality Review - 2026-06-05 - Evidence Priority

MR2 UAT must prove the standalone seeded workflow, not a real-clinic cutover. A test can pass with mock payer/clearinghouse infrastructure when it exercises the same PracticeForceOne source ids, workflow states, audit evidence, and failure paths expected from a real integration.

Priority evidence for the next pass:

- Portal registration through staff-reviewed chart creation/linking without duplicate patients.
- Portal check-in insurance/card-file review visibility in Patient Chart and Kanban.
- Calendar scheduling to exact Kanban Patient Scheduled card identity.
- Patient Scheduled -> Arrived -> Check-in -> Ready For Rooming -> Rooming / Intake -> Ready For Provider without invalid shortcuts.
- Mock eligibility, mock claim, mock denial, mock payment/ERA, and mock A/R follow-up as PracticeForceOne-owned work.
- Staging clear/reset behavior that removes staged patients, portal users, staff users created for staging, rules/cards/encounters created for staging, and Kanban work while preserving intentional runtime logs and clearinghouse setup when configured to preserve them.


## Evidence Types

| Evidence type | What it proves |
| --- | --- |
| Static check | Required strings, functions, route guards, and UI wiring exist |
| Runtime UI proof | A real browser path works against staging/local data |
| API proof | Expected route response, status, validation, and tenant scope work |
| Data proof | Correct target table rows, no duplicates, correct source ids |
| Audit proof | Critical state changes leave traceable audit/context |
| Negative proof | Invalid transition or duplicate attempt is blocked |
| Training proof | The relevant how-to/help text describes the workflow accurately |
| Deploy proof | Canonical deploy, live health, static markers, and no active lock |


## Evidence Record Fields

Every runtime UAT row should capture these fields before the scenario is considered complete:

| Field | Required content |
| --- | --- |
| Scenario id | Stable MR2 UAT id |
| Build/commit | App build or wiki commit used for proof |
| Environment | Local, staging, or production-like staging |
| Practice id/name | Practice under test |
| User role | Patient, front desk, clinical staff, provider, billing, admin |
| Source ids | Patient id, portal user id, appointment id, encounter id, claim id, import batch id, or source/import/external trace id |
| Setup data | Required starting state |
| Steps executed | Exact staff/patient actions |
| Expected result | Required result |
| Actual result | Observed result |
| Data proof | Tables/rows or API responses checked |
| Negative proof | Duplicate/invalid transition blocked |
| Evidence artifact | Screenshot, log, command output, or linked proof note |
| Result | Pass, fail, blocked, or needs rerun |
| Follow-up issue | Required repair if not pass |


## MR2 UAT Matrix

| Workstream | Owner | Scenario | Required proof | Negative proof | Status |
| --- | --- | --- | --- | --- | --- |
| Source-of-truth | Agent1 | Confirm owner for patients, appointments, chart, insurance, meds, claims, denials, A/R | Completed worksheet with current and target owner per domain | Unknown owner remains visibly marked unknown, not assumed | Drafted |
| Synthetic pilot scope | Agent1 | Confirm seeded practice, location, provider, appointment types, and rolling date range | Completed pilot worksheet, repeatable seed data, and approved day-one boundaries | Out-of-scope domains are not implemented as implied real-clinic cutover | Drafted |
| Import preview | Agent1/Agent3 | Upload/select optional import source and preview rows before write | Preview table with source system, source id, target id, action, confidence, warnings, batch id | Direct production write is unavailable without approval | Planned |
| MR2 import preview safety contract | Agent3 | Prove preview-first import, blocking conditions, rollback evidence, clear/reset preservation, and historical portal repair rules before any runtime import write path | `tests/ui/verify-mr2-import-preview-safety-static.mjs`, `bin/validate-mr2-import-preview-safety.ps1`, and `tests/uat/scenarios/mr2-import-preview-safety.json` define and verify the import safety contract | Contract explicitly sets `productionImportAllowed=false` and has no runtime EHR dependency | Static proof complete locally |
| Duplicate patient prevention | Agent1/Agent3 | Import or portal-register possible duplicate patient | Match warning and link/create choice | Duplicate chart creation is blocked or requires explicit staff choice | Planned |
| Portal registration | Agent3 | Patient submits new registration | Portal user/request, Dynamic Form packet, staff review item, and Create Patient / Chart path | Portal registration does not auto-activate chart without staff action | Needs runtime proof |
| Portal insurance promotion | Agent3 | Registration includes Medicare choice, primary insurance, secondary insurance | Canonical patient insurance rows created or linked with source context | Missing/unknown payer does not silently discard submitted insurance | Needs runtime proof |
| Portal/Kanban duplicate prevention | Agent2/Agent3 | Portal registration or appointment request already has server-backed card | Existing card is opened or referenced instead of duplicated | Manual duplicate card creation is blocked/warned | Needs runtime proof |
| MR2 portal registration/chart/insurance static contract | Agent3 | Prove the current app contains the portal registration -> Portal Users review -> Create Patient / Chart -> insurance/card/medication visibility -> reviewed return -> duplicate-card prevention markers before runtime UAT | `tests/ui/verify-mr2-portal-registration-chart-insurance-static.mjs`, `bin/validate-mr2-portal-registration-chart-insurance.ps1`, and `tests/uat/scenarios/mr2-portal-registration-chart-insurance.json` define and verify the portal handoff contract | Static proof does not replace browser/API/data proof; contract remains PracticeForceOne-owned with no runtime EHR dependency | Static proof complete locally |
| Calendar scheduling | Agent1 | Schedule patient from selected provider slot | Appointment created with exact appointment id, provider, patient, time, status | Scheduling does not imply arrival/check-in/provider-ready | Planned |
| Provider availability | Agent1 | Apply template/date range to pilot provider | Calendar and available-slot panes agree on all-day slots | Slots do not truncate or drift between panes | Planned |
| Day-board lane sequence | Agent2 | Move patient through scheduled, arrived, rooming, provider-ready | Card source id and lane transition match contract | Invalid transitions are blocked or remain separate states | Planned |
| Insurance exception | Agent2/Agent3 | Missing or failed insurance creates blocker | Insurance Exception card shows next action and source | Patient does not disappear from board | Planned |
| Encounter template | Agent1 | Open pilot encounter, document, save draft, sign | Encounter states move from in-progress to documentation complete | Unsigned note does not become coding-ready | Planned |
| Coding/charge review | Agent2/Agent3 | Signed encounter creates coding/charge review work | Coding/charge card shows source encounter and next action | Incomplete documentation cannot create ready-for-coding state | Planned |
| MR2 clinical follow-up/procedure readiness static contract | Agent3 | Prove lightweight orders/results/follow-up/procedure-readiness work has Kanban source identity, Patient Chart visibility, procedure blockers, result review ownership, completed-work suppression, and explicit MR2 scope boundaries | `tests/ui/verify-mr2-clinical-followup-procedure-readiness-static.mjs`, `bin/validate-mr2-clinical-followup-procedure-readiness.ps1`, and `tests/uat/scenarios/mr2-clinical-followup-procedure-readiness.json` define and verify the contract | Static proof does not claim full CPOE, e-prescribing, surgical scheduling, or enterprise result inbox parity | Static proof complete locally |
| MR2 owner dashboard/blocked-work static contract | Agent3 | Prove Kanban owner-dashboard filters, Assigned To controls, blocked owner summaries, Focus=Blocked navigation, and board-derived blocked metrics before runtime UAT | `tests/ui/verify-mr2-owner-dashboard-blocked-work-static.mjs`, `bin/validate-mr2-owner-dashboard-blocked-work.ps1`, and `tests/uat/scenarios/mr2-owner-dashboard-blocked-work.json` define and verify the contract | Static proof does not create a separate reporting truth or manually move source-record cards | Static proof complete locally |
| Standalone RCM | Agent3 | Represent claim, denial, payment, and A/R as PracticeForceOne-owned active work or explicitly imported history | Claim, denial, payment, or A/R card shows source record, owner, status, and next action | Legacy/imported RCM data is not treated as active native work until accepted | Planned |
| Historical chart access | Agent1/Agent3 | Open imported or archive-linked legacy artifact | Chart shows archive/document link with source label and does not require another EHR at runtime | Imported history is not treated as newly authored encounter | Planned |
| Mock payer stack | Agent3 | Seed mock eligibility, claim status, ERA/payment, denial, and A/R aging scenarios | PracticeForceOne shows payer/RCM workflow states, source ids, trace ids, audit evidence, and failure paths without real payer credentials | Mock status does not imply production payer submission | Planned |
| MR2 mock RCM evidence contract | Agent3 | Prove existing mock eligibility, clearinghouse, claim-status, ERA/payment, denial, and A/R assets before runtime changes | `tests/ui/verify-mr2-mock-rcm-static.mjs`, `bin/validate-mr2-mock-rcm-evidence.ps1`, and `tests/uat/scenarios/mr2-standalone-mock-rcm.json` define and verify the mock-RCM UAT contract | Contract explicitly states mock infrastructure is not production payer connectivity and production import/submission is not allowed by this slice | Static proof deployed in build `1200` |
| MR2 mock RCM full-cycle runtime delegation | Agent3 | Require the MR2 mock RCM browser scenario to execute `uat-full-revenue-cycle-001` before it can pass | `ui/public/uat-tests.js` delegates to `runFullRevenueCycleScenario(credentials)` and verifies eligibility, claim submission, A/R follow-up, ERA payment, payment verification, and secondary billing continuation steps | Delegated full-cycle failure fails the MR2 mock RCM scenario; mock proof still does not imply production payer connectivity | Deployed in build `1200`; browser run still needed |
| MR2 staging seed evidence contract | Agent3 | Prove existing staging seed/reset assets cover standalone demo pilot metadata, selected Promote scope, pre-check/insurance exceptions, mock RCM artifacts, and preservation rules | `tests/ui/verify-mr2-staging-seed-static.mjs`, `bin/validate-mr2-staging-seed-evidence.ps1`, and `tests/uat/scenarios/mr2-staging-seed-standalone-rcm.json` define and verify the staging seed evidence contract | Contract explicitly blocks production import and treats clearinghouse setup, payer configuration, audit logs, runtime logs, and UAT evidence as explicit preservation/reset choices | Static proof complete |
| MR2 staging seed runtime-evidence source ids | Agent3 | Require the browser scenario to record selected Promote scope and source-id evidence for practice, patient, appointment, claim, mock payer, ERA/payment, denial, A/R, and clear preview when it is executed | `ui/public/uat-tests.js` now emits `Record runtime evidence when executed`; `tests/ui/verify-mr2-staging-seed-static.mjs` guards that source-id step | Static guard proves the runtime scenario cannot pass without source-id extraction; credentialed run still required | Deployed in build `1200`; browser run still needed |
| Help/how-to coverage | All | User opens `?` help for MR2-touched page | Help covers use case, steps, exceptions, and examples | Help does not describe stale workflow or staging-only behavior | Static guard added; runtime walkthrough remains |
| Deploy evidence | Agent3 | Deploy approved MR2 slice | Canonical deploy proof, live health, static marker, lock absent | No concurrent deploy or bypassed JAC gate | Planned |
| MR2 release evidence package | Agent3 | Export current MR2 evidence package after static contract slices | Package includes mock RCM, staging seed, import-preview safety, portal registration/chart/insurance, clinical follow-up/procedure-readiness, owner dashboard/blocked-work scenarios, RCM readiness contract, and validators | Package explicitly requires later browser/API UAT and does not claim real clinic, production payer, production import, full CPOE, eRx, surgical scheduling, or separate reporting-truth readiness | Local package validation passed |


## Current Deployed Baseline Evidence

These rows are not final MR2 runtime UAT, but they establish the current build baseline that future UAT must run against or supersede.

| Scenario id | Build/commit | Evidence | Remaining proof needed |
| --- | --- | --- | --- |
| MR2-UAT-PORTAL-INSURANCE-STATIC | `3.1.448+build.1245.b035090b56` current release inventory; original static proof was pre-1245 | Static checks cover portal Create Patient / Chart insurance promotion markers, including `promotedInsurances`, `requestInsuranceJson`, `INSERT INTO patient_insurances`, `INSERT INTO payers_master`, and `secondaryInsurance`; the current release inventory also includes Patient Chart review-return and portal phone-copy proof | Runtime patient registration with primary and secondary insurance, Create Patient / Chart, and database verification of canonical insurance rows |
| MR2-UAT-PORTAL-KANBAN-STATIC | `3.1.448+build.1245.b035090b56` current release inventory; original static proof was pre-1245 | Static checks cover server-backed card detection, no duplicate Reviewed button in Portal Users, exact portal user/form Kanban focus, and Kanban delete tests distinguishing local scheduling request cards from server-backed cards | Runtime portal registration/card scenario proving no duplicate card is created |
| MR2-UAT-JAC-1198 | `3.1.448+build.1245.b035090b56` current release inventory; original static proof was pre-1245 | Strict JAC compliance passed with 0 failures and 0 warnings during canonical deploy | Re-run for each later app slice |
| MR2-UAT-DEPLOY-1198 | `3.1.448+build.1245.b035090b56` current release inventory; original static proof was pre-1245 | Canonical deploy completed via `bin\ci-deploy.ps1`; live `/api/health` returned a successful pre-1245 build at the time; deploy lock absent after deploy | Re-run for each later deploy |
| MR2-UAT-JAC-1200 | `3.1.448+build.1245.b035090b56` current release inventory; original static proof was pre-1245 | Strict JAC compliance passed locally with 0 failures and 0 warnings before canonical deploy | Re-run for each later app slice |
| MR2-UAT-DEPLOY-1200 | `3.1.448+build.1245.b035090b56` current release inventory; original static proof was pre-1245 | Canonical deploy completed via `bin\ci-deploy.ps1`; Cloud Build `91fb60c3-8c55-4751-ab2f-71b794968066` succeeded; live `/api/health` returned a successful pre-1245 build at the time; stale local lock was cleared after Cloud Build success and no active builds remained | Re-run for each later deploy |
| MR2-UAT-MOCK-RCM-STATIC | `3.1.448+build.1245.b035090b56` current release inventory; original static proof was pre-1245 | `MR2-A3-RCM-001` adds `mr2-standalone-mock-rcm-001`, `verify-mr2-mock-rcm-static.mjs`, and `validate-mr2-mock-rcm-evidence.ps1`; validation proves existing mock payer/clearinghouse/eligibility/ERA/denial/A/R assets and the source-id evidence contract | Runtime UAT execution against seeded MR2 data remains the next slice |
| MR2-UAT-STAGING-SEED-STATIC | `3.1.448+build.1245.b035090b56` current release inventory; original static proof was pre-1245 | `MR2-A3-STAGE-002` adds `mr2-staging-seed-standalone-rcm-001`, `verify-mr2-staging-seed-static.mjs`, and `validate-mr2-staging-seed-evidence.ps1`; validation proves existing staging seed/reset assets cover MR2 pilot metadata, selected Promote scope, Needs Pre-Check-In, Insurance Exception, mock RCM artifacts, and preservation rules | Runtime execution of the seed/reset proof remains a later slice |
| MR2-UAT-MOCK-RCM-RUNTIME-DELEGATION | deployed in build `1200` | MR2 mock RCM browser scenario now delegates to `uat-full-revenue-cycle-001` and requires eligibility, claim, A/R, ERA/payment, and secondary billing continuation steps to pass | Run the scenario in browser/API UAT and capture source ids |
| MR2-UAT-IMPORT-PREVIEW-SAFETY | deployed in build `1200` | `MR2-A3-IMPORT-001` adds `uat-mr2-import-preview-safety-001`, `verify-mr2-import-preview-safety-static.mjs`, and `validate-mr2-import-preview-safety.ps1`; validation proves preview-first row actions, blocking conditions, rollback evidence, clear/reset preservation, and historical portal repair rules | Runtime import preview UI/API implementation remains a later slice |
| MR2-UAT-PORTAL-REGISTRATION-CHART-INSURANCE | deployed in build `1200` | `MR2-A3-PORTAL-002A` wires `uat-mr2-portal-registration-chart-insurance-001`, `verify-mr2-portal-registration-chart-insurance-static.mjs`, and `validate-mr2-portal-registration-chart-insurance.ps1`; validation now includes the static contract plus Kanban day-one runtime, Portal Users, Patient Chart, and Patient Portal static proof | Browser/API/data UAT still must submit a real portal registration, create/link the chart, verify patient_insurances/medications/forms, and prove no duplicate Kanban card |
| MR2-UAT-STAGING-SEED-RUNTIME-EVIDENCE | deployed in build `1200` | `MR2-A3-STAGE-003` strengthens `uat-mr2-staging-seed-standalone-rcm-001` so browser execution records selected Promote scope and source ids for practice, patient, appointment, claim, mock payer, ERA/payment, denial, A/R, and clear preview; `validate-mr2-staging-seed-evidence.ps1` passes 19/19 | Credentialed browser/API UAT still must run against the deployed app and capture the emitted step evidence |
| MR2-UAT-CLINICAL-FOLLOWUP-PROCEDURE-READINESS | deployed in build `1200` | `MR2-A3-CLINICAL-001` wires `uat-mr2-clinical-followup-procedure-readiness-001`, `verify-mr2-clinical-followup-procedure-readiness-static.mjs`, and `validate-mr2-clinical-followup-procedure-readiness.ps1`; validation now includes the static contract plus Kanban day-one runtime, Kanban static, and Patient Chart static proof | Browser/API/data UAT still must create or seed actual clinical follow-up/procedure-readiness records and prove cards/chart rows render from source data |
| MR2-UAT-OWNER-DASHBOARD-BLOCKED-WORK | deployed in build `1200` | `MR2-A3-DASHBOARD-001` wires `uat-mr2-owner-dashboard-blocked-work-001`, `verify-mr2-owner-dashboard-blocked-work-static.mjs`, and `validate-mr2-owner-dashboard-blocked-work.ps1`; validation now includes the static contract plus Kanban day-one runtime and Kanban static proof | Browser/API/data UAT still must seed assigned/blocked cards and prove summary filters navigate correctly |
| MR2-UAT-HELP-COVERAGE-STATIC | deployed in build `1200` | `MR2-A3-HELP-001` adds `verify-mr2-help-coverage-static.mjs` and `validate-mr2-help-coverage.ps1`; validation proves portal, Kanban, Patient Chart, staging, dynamic forms, medication, and lightweight clinical follow-up help coverage exists with MR2 boundaries | Static proof does not replace a non-technical user walkthrough |
| MR2-UAT-RELEASE-EVIDENCE-PACKAGE | deployed in build `1200` | `MR2-A3-RELEASE-001` updates `export-mr2-release-evidence.ps1` and `validate-mr2-release-evidence-package.ps1`; local export/validate passed with ten scenarios, one readiness contract, and eleven validators | Run again after deploy/runtime UAT and attach the generated package to final MR2 release evidence |
| MR2-UAT-RELEASE-EVIDENCE-STATIC-GUARD | deployed in build `1200` | `MR2-A3-RELEASE-002` adds `verify-mr2-release-evidence-static.mjs` and `validate-mr2-release-evidence-static.ps1`; validation proves the release exporter includes all eight current MR2 scenarios, the RCM readiness contract, validators, source files, and explicit runtime-UAT/no-production-integration boundaries | This is a packaging-completeness guard only; it does not replace browser/API/data UAT |
| MR2-UAT-STATIC-SUITE-GATE | deployed in build `1200` | `MR2-A3-RELEASE-003` adds `validate-mr2-static-suite.ps1`; it runs the current MR2 static validators, UAT catalog validation, and temporary release evidence export/package validation in one command; passed before build `1200` deploy | This is the static gate before runtime UAT; it does not prove browser/API/data completion |
| MR2-UAT-RUNTIME-WRAPPER | deployed in build `1200` | `MR2-A3-RUNTIME-001` adds `run-mr2-runtime-uat.ps1`, `validate-mr2-runtime-uat-report.ps1`, and wrapper static validation; the wrapper runs all 13 registered MR2 browser/API scenarios including `uat-mr2-help-coverage-runtime-001`, requires credentials, validates every required scenario exactly once with step evidence, packages UAT evidence, exports release evidence, and validates handoff | Static wrapper proof is complete; actual runtime proof requires `UAT_PASSWORD` and a credentialed run against the deployed app |
| MR2-UAT-DEMO-RESET-PROCEDURE | deployed in build `1200` | `MR2-A3-STAGE-004` adds `PracticeForceOneMR2DemoResetProcedure.md`, `verify-mr2-demo-reset-procedure-static.mjs`, and `validate-mr2-demo-reset-procedure.ps1`; validation proves reset scope, preservation categories, UI path, scripted proof path, and required source-id evidence are documented against current staging controls | Static/procedure proof only; credentialed reset runtime proof still must run against the deployed app |
| MR2-UAT-RCM-CUTOVER-READINESS | deployed in build `1200` | `MR2-A3-RCM-003` adds `verify-mr2-rcm-cutover-readiness-static.mjs` and `validate-mr2-rcm-cutover-readiness.ps1`; validation proves the standalone RCM checklist names domain ownership, MR2 state, implementation/import path, reconciliation proof, rollback rules, cutover blockers, source identifiers, and owner/admin report requirements | Static checklist proof only; browser/API/data UAT still must prove source ids and report rows |
| MR2-UAT-IMPORTED-OPEN-RCM-FOLLOWUP | local post-1200 slice | `MR2-A3-RCM-004` adds `PracticeForceOneMR2ImportedOpenRcmFollowupContract.md`, `verify-mr2-imported-open-rcm-followup-static.mjs`, and `validate-mr2-imported-open-rcm-followup.ps1`; validation proves imported/open claim, rejection, denial, payment/ERA, A/R, and patient-balance follow-up source identity, blockers, Kanban context, duplicate prevention, and runtime evidence requirements | Static contract proof only; UAT catalog registration is deferred while shared UAT catalog files are dirty; browser/API/data UAT still must prove imported/open RCM source ids and report rows |


## Minimum Synthetic Pilot UAT Path

This path must be executable with seeded/staging data. No actual clinic, real payer, real clearinghouse, or real patient is required for MR2 completion.

The first pilot should prove this complete path:

1. Patient registration or active patient import is represented without duplicates.
2. Insurance information is reviewed and promoted correctly.
3. Patient is scheduled for a pilot provider.
4. Scheduled card appears in Patient Scheduled.
5. Staff marks arrival without prematurely marking provider-ready.
6. Staff completes check-in and rooming.
7. Provider opens encounter and documents selected pilot visit type.
8. Unsigned documentation stays incomplete.
9. Signed documentation becomes coding/charge-review eligible.
10. Any RCM status view shows whether the work is PracticeForceOne-owned active workflow, non-EHR infrastructure evidence, or imported historical/archive history.


## Required Evidence Storage

Each MR2 implementation slice should record:

- build or commit id
- staging/local environment used
- user role used for proof
- patient/appointment/encounter/claim ids used for proof
- source system and source id when imported
- expected result
- actual result
- screenshots or logs where useful
- unresolved gaps


## Open Decisions

- Where should final MR2 UAT evidence live: wiki, app docs, staging page, or all three
- Which pilot user roles must sign off: front desk, clinical staff, provider, billing, administrator
- Which UAT failures block pilot start versus become known limitations
- Which MR2 workflows require audit-log proof in addition to UI proof


---

## Review Epilog - 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: CURRENT.

- Classified as a reference / UAT-evidence-inventory doc. MR2 is a delivered/historical milestone (MR3-MR6 also delivered; MR7 is the active backlog in PracticeForceOneMR2Table.md's successor PracticeForceOneMR7Table.md), so the matrix rows here are a retrospective record. Verified the build references (1198 / 1200 / 1245) are all explicitly framed as historical ("pre-1245", "deployed in build 1200", "current release inventory") and are NOT presented as the live prod build, so they were left as-is - they correctly document what shipped at the time and must not be re-stamped (live prod is now ~build 2048).
- No body corrections were required: no [[wikilinks]] present (links/references already plain), no delivered-vs-planned contradictions in the retrospective rows, and the platform model is consistent with current truth.
- Flag for founder: the "Canonical deploy completed via bin\ci-deploy.ps1" rows (MR2-UAT-DEPLOY-1198/1200) reflect the deploy path that was canonical at MR2 time. Since the 2026-06-14 cutover the canonical deploy is the hermetic Cloud Build pipeline (app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml); bin/ci-deploy.ps1 is now BREAK-GLASS ONLY. These historical rows were left intact (rewriting them would falsify the retrospective record); any FUTURE MR2 deploy evidence should cite the Cloud Build path. The header Review/Last-updated dates (2026-06-05) were intentionally left unchanged because this content was not re-verified against a fresh run, only confirmed historically consistent.
