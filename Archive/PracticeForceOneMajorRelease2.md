# PracticeForceOne Major Release 2

Review date: 2026-06-05
Last updated: 2026-06-05

> HISTORICAL RECORD (as of 2026-06-23): MR2 is a DELIVERED, historical release. This page is
> a retrospective record of the MR2 standalone-ambulatory milestone as it stood at its
> 2026-06-05 delivery (build `3.1.448+build.1245.b035090b56`). The platform has since shipped
> MR3, MR4, MR5, and MR6 (DELIVERED 2026-06-22, live build ~1953); the active backlog is now MR7
> ([PracticeForceOneMR7Table.md](PracticeForceOneMR7Table.md)), and live prod build is ~2048.
> The original authoring dates and the build/deploy numbers below are preserved as-is because
> they are the historical record of MR2 -- treat "current" wording in the body as "current as of
> the MR2 milestone," not the present live state.

Status: Historical MR2 standalone ambulatory platform release-state summary for build `3.1.448+build.1245.b035090b56`, delivered 2026-06-05.

Canonical release inventory: [PracticeForceOneMRMR2CompleteReleaseContents.md](PracticeForceOneMRMR2CompleteReleaseContents.md)

Full feature catalog: [PracticeForceOneFullFeatures.md](PracticeForceOneFullFeatures.md)

## Release Thesis

Major Release 2 makes PracticeForceOne credible as the daily command center and operational source of truth for a small ambulatory practice.

MR2 is not an integration shell around another EHR. Historical systems may be used for import, archive, comparison, or migration planning, but the target workflow runs in PracticeForceOne.

MR2 proves that a clinic can manage:

1. Patient portal registration and portal check-in.
2. Staff review through Portal Users.
3. Chart creation or chart linking.
4. Medicare, primary insurance, secondary insurance, payer Other, Use Medicare, and card image evidence.
5. Medication intake, dynamic search, add/edit, and reconciliation.
6. Provider calendar, appointment creation, appointment modification, and Kanban return focus.
7. Kanban day-board work from scheduling through patient balance.
8. Encounter documentation, signature, undo-sign, correction/supersession, and coding handoff.
9. Charge Review, CPT/HCPCS search, ICD context, NCCI, MUE, charge optimization, and ready-to-claim.
10. Claims, payer response, payments/ERA, denials, appeals, A/R, and patient balance through mock payer infrastructure.
11. Clinical follow-up and care-plan-lite tasks.
12. Staging, import preview, reference-code population, demo reset, help, UAT evidence, audit, and admin operations.

## Current Release Outcome

The current MR2 scope is documented as a standalone patient-to-payment workflow. Non-credentialed static and evidence gates are complete for the current documented scope. Credentialed browser/API runtime UAT still requires `UAT_PASSWORD`.

Current deployed baseline includes:

- Portal registration and Review Registration workflow.
- Portal Users review, chart creation, and chart linking.
- Portal check-in with appointment/kiosk context.
- Portal-submitted insurance, Medicare, card image, medication, allergy, and form evidence.
- Patient Chart review surfaces and portal evidence display.
- Insurance Add/Edit save/close behavior.
- Payer dropdown Other.
- Use Medicare primary-insurance fill.
- Medication Add gating, dynamic search, multiple matches, and edit-after-entry.
- Calendar Create Appointment and Save Appointment Changes behavior.
- Kanban source-record lanes, duplicate-card suppression, Patient Arrived from Review Registration, unlinked Modify Appointment, Open Encounter from Ready To Sign Encounter, and remove this card wording.
- Encounter save/context protection, ready-to-sign, sign, undo-sign, correction/supersession, and coding handoff.
- Charge Review CPT/HCPCS dynamic search and staging-populated code expectations.
- Care-plan-lite clinical tasks.
- Mock payer/clearinghouse RCM proof.
- Multi-practice onboarding static contract.
- Help, training, release evidence, and runtime UAT wrapper coverage.

## Product Principles

- The board is the daily operating surface.
- The chart is the clinical record.
- The Calendar owns scheduling and provider availability.
- Portal-submitted data is evidence until reviewed.
- Scheduling does not imply arrival.
- Arrival does not imply rooming.
- Rooming does not imply provider documentation.
- Ready To Sign Encounter is not the same as signed.
- Signed documentation bridges to coding and Charge Review.
- Claim, denial, A/R, and patient-balance work must be visible as work, not only reports.
- Source records own workflow state.
- JAC architecture remains canonical.

## MR2 Domain Scope

| Domain | MR2 Scope |
| --- | --- |
| Portal | Registration, clinic selection, email confirmation, check-in, Dynamic Forms, Medicare, insurance, card images, medications, allergies |
| Portal Users | Review Registration, check-in review, submitted forms, chart creation/linking, evidence display, reviewed-state saving |
| Patient Chart | Demographics, insurance, Medicare, card evidence, portal packets, medications, allergies, problems, documents, encounters, follow-up |
| Insurance | Primary, secondary, Medicare, payer Other, Use Medicare, verification, subscriber fields, portal evidence |
| Medication | Search by code/name/synonym/description, contains/all-token matching, multiple matches, add/edit/reconcile |
| Calendar | Provider availability, full-day slots, openings, create/modify appointment, return-to-Kanban focus |
| Kanban | Source-record day board, front desk/clinical/provider/coding/billing/follow-up lanes, owner views, blocked summaries |
| Encounter | Rooming, provider documentation, ready-to-sign, sign, undo-sign, corrected/superseded, coding handoff |
| Charge Review | ICD/CPT/HCPCS search, multiple matches, NCCI, MUE, charge optimization, ready-to-claim |
| RCM | Claims, scrub, mock payer, payer response, payments/ERA, denials, appeals, A/R, patient balance |
| Clinical Follow-Up | Care-plan-lite tasks, order/result/procedure readiness, complete/cancel actions |
| Staging/UAT | Seeded demo practice, reference codes, import preview, promote, reset, release evidence, runtime UAT wrapper |
| Admin/Security | Organizations, practices, users, providers, payers, settings, audit, runtime logs, tenant isolation, PHI controls |

## Kanban MR2 State Contract

Kanban is source-record driven. Cards are derived from appointments, portal registrations, check-in packets, encounters, clinical tasks, claims, denials, A/R items, and patient-balance work.

Current lane set:

| Lane | Purpose |
| --- | --- |
| Patient Needs Appointment | Patient/request needs appointment scheduling |
| Patient Scheduled | Appointment exists, patient has not arrived |
| Needs Pre-Check-In | Appointment needs portal/kiosk/check-in packet |
| Review Registration | Portal registration needs staff review |
| Patient Arrived | Patient is marked arrived |
| Insurance Exception | Insurance or verification issue blocks progress |
| Ready For Rooming | Patient is ready for rooming/intake |
| Rooming / Intake In Progress | Clinical intake is underway |
| Ready For Provider | Provider can start encounter |
| Provider Encounter In Progress | Provider documentation is in progress |
| Clinical Follow-Up | Follow-up task, order, result, or procedure readiness work is active |
| Provider Documentation Incomplete | Encounter documentation is incomplete |
| Ready To Sign Encounter | Encounter is ready for provider signature |
| Ready For Coding | Signed or ready documentation needs coding |
| Ready To Claim | Charge/coding work is ready for claim creation |
| Ready To Submit | Claim is ready to submit |
| Payer Response | Submitted claim is awaiting or has received payer response |
| Denial / Appeal Needed | Denial work or appeal action is required |
| A/R Follow-Up | Accounts receivable follow-up is needed |
| Patient Balance Needed | Patient balance or statement work is needed |

Invalid or guarded states:

- Portal check-in submission should not create duplicate active cards.
- Review Registration and Ready To Sign Encounter should not both be active for the same source record.
- Review Registration Patient Arrived requires an appointment link.
- Modify Appointment should be available when appointment context is missing or incorrect.
- Appointment modification should not bypass Patient Arrived.
- Ready To Sign Encounter must expose Open Encounter.

## Evidence And Validation

MR2 evidence coverage includes:

- Ten packaged release-evidence scenario contracts.
- One readiness contract.
- Eleven validators.
- Eighteen non-credentialed static suite steps.
- Runtime UAT wrapper for registered MR2 browser/API scenarios.
- Blocked evidence when `UAT_PASSWORD` is absent.
- UAT catalog registration.
- Help and training coverage.
- Deploy proof and agent handoff documentation.

RCM cutover readiness static scope:

- [x] Decide which RCM functions PracticeForceOne owns in MR2.
- [x] Add MR2 RCM cutover checklist.
- [x] Create a standalone RCM checklist covering billing engine ownership.
- [x] Add owner/admin report requirements for standalone RCM.
- [x] Add UAT for imported/open claim and denial follow-up.

Registered MR2 scenarios include:

- `uat-mr2-standalone-mock-rcm-001`
- `uat-mr2-staging-seed-standalone-rcm-001`
- `uat-mr2-import-preview-safety-001`
- `uat-mr2-portal-registration-chart-insurance-001`
- `uat-mr2-clinical-followup-procedure-readiness-001`
- `uat-mr2-owner-dashboard-blocked-work-001`
- `uat-mr2-medication-reconciliation-001`
- `uat-mr2-scheduling-provider-calendar-001`
- `uat-mr2-patient-chart-encounter-pilot-001`
- `uat-mr2-care-plan-lite-001`
- `uat-mr2-multi-practice-onboarding-001`
- `uat-mr2-help-coverage-runtime-001`
- Runtime wrapper coverage for registered `uat-mr2-*` browser/API scenarios.

## Supporting MR2 Documents

| Document | Purpose |
| --- | --- |
| [PracticeForceOneMR2SourceOfTruthWorksheet.md](PracticeForceOneMR2SourceOfTruthWorksheet.md) | Source-of-truth matrix for PracticeForceOne ownership, import/archive sources, and deferrals |
| [PracticeForceOneMR2DayBoardLaneContract.md](PracticeForceOneMR2DayBoardLaneContract.md) | Kanban lane/source/action/invalid-transition contract |
| [PracticeForceOneMR2ImportPreviewSpec.md](PracticeForceOneMR2ImportPreviewSpec.md) | Preview-first conversion import requirements |
| [PracticeForceOneMR2StagingImportSafetyPlan.md](PracticeForceOneMR2StagingImportSafetyPlan.md) | Staging, import, rollback, clear/reset, and promotion guardrails |
| [PracticeForceOneMR2StandaloneRCMChecklist.md](PracticeForceOneMR2StandaloneRCMChecklist.md) | Standalone RCM readiness checklist |
| [PracticeForceOneMR2PilotScopeWorksheet.md](PracticeForceOneMR2PilotScopeWorksheet.md) | Seeded pilot practice, provider, location, appointment, and data boundaries |
| [PracticeForceOneMR2UATEvidenceMatrix.md](PracticeForceOneMR2UATEvidenceMatrix.md) | Cross-agent evidence matrix |
| [PracticeForceOneMR2ImplementationBacklog.md](PracticeForceOneMR2ImplementationBacklog.md) | Implementation backlog and remaining runtime proof boundary |
| [PracticeForceOneMR2StandaloneSolutionPlan.md](PracticeForceOneMR2StandaloneSolutionPlan.md) | Standalone solution plan |
| [PracticeForceOneMR2LegacyArchiveChecklist.md](PracticeForceOneMR2LegacyArchiveChecklist.md) | Historical archive/import checklist |

## Current Release Boundary

MR2 proves the standalone ambulatory operating workflow with seeded data, mock payer infrastructure, static validators, runtime UAT wrapper support, help/training coverage, and release evidence.

Still outside the MR2 runtime dependency model unless explicitly approved:

- Credentialed browser/API runtime proof until `UAT_PASSWORD` is available.
- Real production payer connectivity.
- Real-clinic import and cutover.
- Full enterprise CPOE.
- E-prescribing.
- Lab and imaging interfaces.
- Surgical scheduling parity.
- Hospital workflow parity.
- Broad external EHR integration.

## Architecture Constraint

All implementation work must remain inside the canonical PracticeForceOne/JAC architecture. Server routes stay in `server/ClaimsProcessingRouter.script`; do not introduce separate service, repository, entity, or gateway layers. Preserve tenant and practice scoping. Verify through compile, static UI checks, runtime gates, and UAT scenarios before deploy.

---

## Review Epilog -- 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Verified this is a retrospective record of the DELIVERED MR2 milestone; MR3-MR6 have since shipped (MR6 delivered 2026-06-22, live ~1953) and MR7 is the active backlog ([PracticeForceOneMR7Table.md](PracticeForceOneMR7Table.md)), with live prod build now ~2048.
- Verified all supporting-document links resolve to real files in ArchitectsCompanion.wiki/ and use relative markdown link form (no [[wikilinks]] present); JAC single-router architecture constraint still matches current ground truth.
- Corrected the top-of-page framing from "Current MR2 ... roadmap" to a HISTORICAL RECORD banner clarifying MR2 is delivered and that in-body "current" wording means "as of the MR2 milestone." Preserved the original 2026-06-05 dates and the build `1245` / deploy figures intact as the historical record (did NOT restamp them to a present-day live build).
- Flag for founder: the body sections ("Current Release Outcome", domain scope, lane set, evidence counts) were left verbatim as the MR2-era snapshot; if you want this page to also reflect post-MR2 lane/feature evolution it would need a deliberate rewrite rather than a truth-pass edit.
