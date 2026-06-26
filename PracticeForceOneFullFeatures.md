# PracticeForceOne Full Feature Catalog

Review date: 2026-06-23
Last updated: 2026-06-23 (header / release-state truth-pass; the MR2-era feature body below was NOT re-verified line-by-line in this pass)

Status: This catalog was originally written as the full-feature catalog through **MR2** (build `3.1.448+build.1245.b035090b56`, deployed 2026-06-05). It is now a **historical MR2-baseline catalog**. Since then the platform has delivered **MR3, MR4, MR5, and MR6** (MR6 DELIVERED 2026-06-22, live prod build ~1953), and **MR7 is the active backlog** (live prod build ~2048 as of 2026-06-23). The module-by-module capability descriptions below remain broadly representative of what each surface owns, but the "MR2 is the current boundary" framing, the MR2 scenario inventory, and several "future scope" items are dated -- some have since shipped in MR3-MR6. For current release/ship state use the live MR tables: [PracticeForceOne MR7 Table](<PracticeForceOneMR7Table.md>) (active), [MR6 Table](<PracticeForceOneMR6Table.md>), [MR5 Table](<PracticeForceOneMR5Table.md>), [MR4 Table](<PracticeForceOneMR4Table.md>), [MR3 Table](<PracticeForceOneMR3Table.md>). Live build of record: GET /api/health.

Canonical release inventory: [PracticeForceOneMRMR2CompleteReleaseContents.md](PracticeForceOneMRMR2CompleteReleaseContents.md)

Training hub: [PracticeForceOneTraining.md](PracticeForceOneTraining.md)

## Purpose

This page is the full feature catalog for PracticeForceOne. It is written as the place to understand what the product currently contains, what each module owns, how the modules connect, and which release boundaries still matter.

PracticeForceOne is a standalone ambulatory clinic operating platform. It is not a billing-only application. The platform owns the clinic workflow from first patient contact through final payment. (This catalog snapshots the MR2 baseline; MR3-MR6 have since shipped and MR7 is active -- see the Status note above.)

## Product Scope

PracticeForceOne connects:

1. Patient portal registration and check-in.
2. Portal Users review and chart creation or chart linking.
3. Patient Chart for demographics, insurance, card evidence, medications, allergies, problems, forms, documents, encounters, and follow-up.
4. Medicare, primary insurance, secondary insurance, payer lookup, payer creation, and insurance verification workflow.
5. Medication intake and reconciliation using dynamic search rules.
6. Scheduling and provider calendar.
7. Kanban day board and owner work views.
8. Rooming, encounter documentation, signature, undo-sign, correction, and coding handoff.
9. Charge Review, CPT/HCPCS search, ICD context, NCCI, MUE, and charge optimization.
10. Claims, scrub, clearinghouse/mock payer flow, payer response, payments, ERA, denials, appeals, A/R, and patient balance.
11. Clinical follow-up and care-plan-lite tasks.
12. Staging, reference-data seed/promote, import preview, demo reset, UAT evidence, audit, help, and admin operations.

## Release Feature Map

| Domain | Current Feature Scope |
| --- | --- |
| Patient access | Portal registration, clinic selection, email confirmation, portal check-in, kiosk/iPad code flow, Dynamic Forms, patient-safe instructions |
| Portal Users | Registration review, portal user review, check-in review, submitted forms, insurance/card evidence, medication evidence, chart creation/linking |
| Patient Chart | Demographics, contacts, insurance, Medicare, card images, portal evidence, medications, allergies, problems, documents, forms, encounters, chart review |
| Insurance | Medicare, primary, secondary, payer lookup, Other payer entry, payer creation, Use Medicare, subscriber fields, verification workflow |
| Medication | RxNorm-backed search, code/name/synonym/description matching, contains/all-token matching, multiple matches, add/edit/reconcile |
| Calendar | Provider availability, full-day 15-minute slots, openings, create appointment, modify appointment, save appointment changes, Kanban return focus |
| Kanban | Source-record patient-to-payment board with front desk, clinical, provider, coding, billing, follow-up, blocked, and owner views |
| Encounter | Rooming, intake, provider documentation, save/draft, portal import, ready-to-sign, sign, undo-sign, corrected/superseded, coding handoff |
| Charge Review | ICD/CPT/HCPCS lookup, description search, multiple matches, NCCI, MUE, charge optimization, ready-to-claim |
| RCM | Claims, scrub, EDI/mock clearinghouse, payer response, payments/ERA, secondary billing, denials, appeals, A/R, patient balance |
| Clinical follow-up | Care-plan-lite tasks, order/result/procedure readiness, due dates, assignees, complete/cancel actions |
| Staging and UAT | Seeded demo practice, reference-code population, import preview, promote, reset, release evidence, runtime UAT wrapper |
| Admin and security | Organizations, practices, users, providers, payers, settings, logs, audit, idle timeout, JWT, PHI controls, tenant isolation |

## Core Product Principles

- Source records own workflow state. Kanban cards reflect source records and should not become a separate manual truth.
- Portal submissions are patient-submitted evidence until reviewed, imported, linked, or promoted by staff.
- Scheduling does not imply arrival. Arrival does not imply rooming. Rooming does not imply provider documentation. Unsigned documentation does not imply coding readiness.
- Insurance evidence, Medicare evidence, medication evidence, and portal forms must remain visible to staff until reviewed and acted on.
- Patient-to-payment work should be reachable from the right work surface: Portal Users for portal review, Patient Chart for clinical record review, Calendar for scheduling, Kanban for daily work, Encounter for documentation, Charge Review for coding, and Billing/RCM for claim and payment work.
- JAC architecture remains canonical. Router endpoints belong in `server/ClaimsProcessingRouter.script`; do not introduce forbidden service, repository, entity, or gateway layers.

## Patient Portal

### Registration

The portal supports new patient registration as a patient-facing intake workflow.

Current registration capabilities:

- Clinic selection before registration so the request belongs to the correct practice.
- Legal name, birth date, email, phone, address, demographics, contact fields, and responsible-party details.
- Email confirmation workflow.
- Reason for visit and appointment preference.
- Financial responsibility and consent/contact acknowledgements where applicable.
- Medicare section with MBI guidance.
- Primary and secondary insurance capture.
- Insurance card image capture.
- Medication and allergy capture.
- Dynamic Forms registration document creation.
- Portal User creation for staff review.
- Review Registration card creation for the clinic workflow.
- Duplicate-aware registration handling so a portal registration does not create uncontrolled duplicate work.

### Check-In

The portal supports appointment-specific check-in, including iPad/kiosk use.

Current check-in capabilities:

- Appointment-specific check-in code flow.
- Birth-date validation for kiosk/iPad check-in where configured.
- Visit reason and symptom/update capture.
- Contact/consent confirmation.
- Medicare, primary insurance, and secondary insurance review.
- Card image upload or recall during check-in.
- Medication and allergy update.
- Dynamic Forms check-in answers.
- Submitted packet routing to Patient Chart and Kanban review.
- Source-record duplicate prevention so a submitted check-in does not create two active Kanban cards for the same packet.

Patient-facing medication text must say:

> Search for one medicine, enter dosage and frequency, then add it to your list by clicking Add medication. Add medication will not be enabled until you enter the Medication information.

## Portal Users

Portal Users is the staff queue for patient portal work. It is not only an account list.

Current Portal Users capabilities:

- Review pending portal registrations.
- Review active portal users.
- Review submitted check-in packets.
- Review submitted Dynamic Forms.
- Review establishment requests.
- Display clinic/practice context.
- Show Medicare, primary insurance, secondary insurance, card evidence, medication rows, and form answers.
- Create a patient chart from a portal registration.
- Link a portal user or registration to an existing patient chart.
- Preserve submitted evidence until staff takes an explicit action.
- Save reviewed state and tolerate empty-success responses.
- Prevent duplicate action buttons such as duplicate Open Portal Users or duplicate Schedule actions.
- Show Review Registration as the right-pane action when the patient is in that state.
- Route reviewed registration/check-in evidence to Patient Chart.

Expected staff outcome:

1. Open Portal Users.
2. Select the new registration or submitted check-in.
3. Review patient identity, insurance, card images, medications, forms, and chart link status.
4. Create or link the chart.
5. Return to Kanban or Patient Chart with the correct source record in focus.

## Patient Chart

Patient Chart is the authoritative clinical and operational patient workspace.

Current chart capabilities:

- Demographics and contact information.
- Patient identity and chart review status.
- Medicare, primary insurance, secondary insurance, subscriber fields, and card image evidence.
- Portal Insurance Evidence display without repeating the same packet multiple times.
- Portal registration forms and portal check-in packets.
- Submitted forms review.
- Medication history, source/status counts, and medication reconciliation.
- Allergy and problem list context.
- Documents and image/file evidence.
- Encounter list and encounter navigation.
- Clinical follow-up task creation and review.
- Chart Reviewed and Portal Forms Reviewed visibility.
- Go to Kanban return flow with patient/card/lane focus.
- Context-safe opening from Portal Users, Kanban, Calendar, Encounter, and review-return flows.

Patient Chart must support medication and insurance edits after entry. Add/Edit Insurance Save should persist, close the dialog, and update the chart state. Medication rows should be editable after they are added.

## Medicare And Insurance

Insurance is shared across portal, Portal Users, Patient Chart, Kanban, and billing readiness.

### Medicare

Current Medicare capabilities:

- Medicare ID entry.
- Medicare card image evidence.
- Clear patient-facing MBI language: "Your 11-character MBI - printed on your card."
- Medicare evidence capture during portal registration.
- Medicare evidence capture during portal check-in.
- Medicare evidence display in staff review surfaces.

### Primary And Secondary Insurance

Current insurance capabilities:

- Primary insurance capture.
- Secondary insurance capture.
- Payer lookup.
- Payer dropdown option for Other.
- Manual payer entry when the payer is not in the list.
- Payer master creation when a portal-submitted payer needs to be promoted.
- Member ID, group number, plan name, plan type, subscriber relationship, subscriber name, subscriber DOB, priority, status, effective date, and termination date where available.
- Insurance verification workflow.
- Portal-submitted insurance evidence retained as evidence until staff promotes or edits canonical insurance rows.

### Use Medicare

Use Medicare fills Primary Insurance from the Medicare section.

Expected copied values:

| Primary Insurance field | Value copied from Medicare or patient record |
| --- | --- |
| Insurance company | Medicare |
| Plan | Original Medicare |
| Plan type | Medicare |
| Member ID | Medicare ID |
| Subscriber name | Patient name |
| Subscriber DOB | Patient date of birth |

## Medication Reconciliation

Medication behavior must be consistent everywhere medications are added or reviewed.

Current medication capabilities:

- Portal medication intake.
- Patient Chart medication add/edit/review.
- Encounter medication review.
- RxNorm-backed lookup where catalog data is available.
- Search by code, medication name, synonym, or description where present.
- Contains matching, not starts-with-only matching.
- All-token matching for multi-word searches.
- Multiple result display.
- No first-match-only behavior when multiple matches exist.
- Add Medication disabled until medication information is entered.
- Dosage and frequency capture.
- Edit medication after entry.
- Source/status boundaries:
  - portal-reported
  - legacy-imported
  - staff-entered
  - encounter-reviewed
  - needs review
  - reconciled
  - inactive
  - discontinued
- Duplicate-aware promotion from portal medication evidence into chart medication history.

## Scheduling And Provider Calendar

Calendar is the schedule and provider availability control plane.

Current scheduling capabilities:

- Create Appointment terminology for appointment creation.
- Save Appointment Changes terminology for appointment edits.
- Provider calendar with full-day 15-minute slots.
- Provider openings list using the same slot source as the calendar grid.
- Appointment creation from selected openings.
- Appointment modification from Calendar and Kanban context.
- Patient, provider, practice, date/time, duration, location, room/resource, visit type, and workflow context where available.
- Provider availability and provider-day visibility.
- Appointment request handling.
- Return-to-Kanban focus after scheduling or rescheduling.

Scheduling state rules:

- Creating or modifying an appointment should not mark the patient arrived.
- Creating or modifying an appointment should not move the patient directly to Ready For Rooming.
- Save Appointment Changes should preserve the current workflow state unless a staff action explicitly changes that state.
- A Review Registration card without an appointment relationship should guide staff to Modify Appointment or create/link the appointment context.
- Rescheduling from Kanban should return to the correct board date and lane.

## Kanban Operating Board

Kanban is the day-board command center and owner visibility surface. It is not a generic task list and it is not a free-form manual board.

Cards are derived from source records and carry:

- Source type.
- Source ID.
- Patient ID.
- Appointment ID where applicable.
- Encounter ID where applicable.
- Clinical task ID where applicable.
- Claim or billing context where applicable.
- Practice ID.
- Business date.
- Owner role.
- Blockers.
- Next action.
- Focus identity.

### Current Lane Set

| Lane | Purpose |
| --- | --- |
| Patient Needs Appointment | Patient/request needs appointment scheduling |
| Patient Scheduled | Appointment exists, patient has not arrived |
| Needs Pre-Check-In | Appointment needs portal/kiosk/check-in packet |
| Review Registration | Portal registration needs staff review |
| Patient Arrived | Patient is marked arrived and ready for front-desk/clinical handoff |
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

### Current Right-Pane Actions

Kanban right-pane actions include:

- Open Chart.
- Open Portal Users.
- Review Registration.
- Modify Appointment.
- Patient Arrived.
- Verify Insurance.
- Check In.
- Undo arrival, check-in, or intake where permitted.
- Send to room.
- Open provider encounter.
- Open Encounter from Ready To Sign Encounter.
- Return encounter to in-progress where permitted.
- Mark ready to sign.
- Sign or route signed documentation to coding.
- Open Charge Review.
- Open claim or billing context.
- Route denial, appeal, A/R, and patient-balance work.
- Complete clinical task.
- Cancel clinical task.
- Remove this card where permitted.

### Current Kanban State Rules

- Portal-submitted check-in does not create a duplicate card.
- Open Portal Users actions are de-duplicated.
- Schedule or Modify Appointment actions are de-duplicated.
- Right pane wording says remove this card.
- Review Registration cards can show Patient Arrived when linked to an appointment.
- Patient Arrived from Review Registration moves and focuses the card to Patient Arrived after the linked appointment is updated.
- A Review Registration card without an appointment link should guide staff to Modify Appointment or create/link the appointment relationship first.
- A card should not be active in mutually invalid states, such as Review Registration and Ready To Sign Encounter for the same source record.
- Ready To Sign Encounter includes Open Encounter.
- Patient names use consistent clinical display where last-name-first context is needed.
- Board focus works by source ID, appointment ID, encounter ID, clinical task ID, portal user ID, form ID, lane, date, owner view, and blocked view.

### Owner And Blocked Work

Current owner/management capabilities:

- All Work view.
- My Work view.
- Team Queue view.
- Unassigned view.
- Assigned To filtering.
- Owner-role filtering.
- Lane search.
- Blocked summaries.
- Work aging and stale-work visibility where available.
- Blocked owner summaries derived from the same board cards.

## Encounter Workflow

Encounter is the provider documentation workspace.

Current encounter capabilities:

- Open from Kanban.
- Open from Calendar.
- Open from Patient Chart.
- Preserve patient, practice, appointment, provider, and encounter context.
- Rooming/intake state.
- Ready For Provider state.
- Provider Encounter In Progress state.
- Provider Documentation Incomplete state.
- Ready To Sign Encounter state.
- Signed state.
- Undo-sign state.
- Corrected/superseded documentation boundaries.
- Save draft behavior.
- Save protection when patient context is missing.
- Portal form import into encounter documentation through staff/provider review.
- Signature handoff to coding and Charge Review.

Encounter state rules:

- Failed save states should surface clear errors and preserve context.
- Encounter save should not lose the patient or appointment link.
- Ready To Sign Encounter is not equivalent to signed.
- Signed documentation is the normal handoff to coding.

## Clinical Follow-Up And Care-Plan Lite

Clinical follow-up tasks are PracticeForceOne-owned records.

Current capabilities:

- `clinical_tasks` backend table and API.
- Task creation from Patient Chart.
- Task type selection.
- Category support.
- Due date.
- Assignee or provider context.
- Patient, practice, and encounter context.
- Kanban Clinical Follow-Up card rendering.
- Complete task action.
- Cancel task action.
- Suppression of completed work from active board work.

Clinical Follow-Up includes:

- Care-plan-lite tasks.
- Order follow-up.
- Result review.
- Procedure readiness.
- Outpatient blockers.

MR2 does not claim full CPOE, e-prescribing, surgical scheduling, enterprise result inbox, or hospital workflow parity.

## Coding And Charge Review

Charge Review connects signed documentation to coding and claim readiness.

Current Charge Review capabilities:

- CPT/HCPCS lookup by code.
- CPT/HCPCS lookup by description.
- Description contains matching.
- All-token matching.
- Multiple result display.
- No first-match-only behavior.
- Empty-result messaging that fits without immediate scrolling.
- Staging population of CPT/HCPCS reference data.
- ICD search and diagnosis pointer context.
- Modifiers.
- Units.
- Charges.
- Place of service.
- Rendering provider.
- Supervising provider.
- NCCI checks.
- MUE checks.
- Payer-rule checks.
- Duplicate charge checks.
- Charge optimization.
- Ready-to-claim readiness.

Expected search behavior:

- Searching "office" should find office-visit codes even when the description does not start with "office."
- Search should return multiple relevant matches when multiple codes match.
- Empty staging CPT/HCPCS tables are not acceptable for MR2 use; reference data should be populated through staging seed/promote.

## Claims, Payer Response, Payments, Denials, And A/R

PracticeForceOne owns the billing workflow after coding.

Current claim and RCM capabilities:

- Draft claim.
- Claim review.
- Claim scrub.
- Ready to submit.
- Submitted.
- Acknowledged.
- Accepted or rejected.
- Paid.
- Denied.
- Closed.
- Follow-up.
- Claim lines with CPT/HCPCS, modifiers, units, charges, diagnosis pointers, dates of service, place of service, and provider context.
- Mock clearinghouse support.
- Mock payer support.
- 837 concept support.
- 270/271 eligibility concept support.
- 276/277 status concept support.
- 835 ERA concept support.
- TA1/999 acknowledgement concept support.
- Payment posting.
- ERA/payment review.
- Adjustments.
- Patient responsibility.
- Secondary billing context.
- Denial reason, CARC/RARC context, denial category, status, appeal action, owner, age, amount, and routing.
- A/R follow-up.
- Patient balance and statement readiness.

Billing Kanban states include:

- Ready To Claim.
- Ready To Submit.
- Payer Response.
- Denial / Appeal Needed.
- A/R Follow-Up.
- Patient Balance Needed.

## AI-Assisted Workflow

AI behavior is assistive and human-controlled.

Current or planned-assist AI domains include:

- Coding assistance.
- Charge optimization.
- Denial reason explanation.
- Appeal drafting.
- Biller Copilot-style workflow guidance.
- Anomaly detection.
- Operational recommendations.

AI controls:

- Human review remains required for billing and clinical decisions.
- Outputs should cite factors or evidence where the workflow needs defensible reasoning.
- Deterministic mock behavior is used where needed for UAT.
- PHI scrub controls protect AI prompts.
- Audit logging and feature flags govern AI-assisted workflows.

## Staging, Import, Demo Reset, And Reference Data

Staging supports seeded and reviewable data promotion for MR2.

Current staging and import capabilities:

- Seeded standalone demo practice.
- Seeded users.
- Seeded providers.
- Seeded patients.
- Seeded appointments.
- Seeded claims.
- Seeded denials.
- Seeded payments.
- Seeded A/R.
- Mock payer data.
- Reference-code seed/promote.
- Import preview before write.
- Batch ID tracking.
- Duplicate-aware preview.
- Auditable preview and promote behavior.
- Rollback-aware import design.
- Preview row actions: create, update, link, archive, skip, and needs research.
- Clear/reset workflow.
- Preservation rules for practice/provider master data, payer catalog, clearinghouse setup, runtime logs, audit logs, staff users, and import metadata where configured.

Reference data includes:

- CPT/HCPCS.
- ICD.
- Modifiers.
- NCCI.
- MUE.
- CARC/RARC.
- Payer rules.
- Eligibility.
- Authorizations.
- Medication/RxNorm where applicable.

Production import and real cutover are not assumed by MR2. Import writes must be staged, reviewed, and explicitly promoted.

## Multi-Practice And Administration

Administrative capabilities include:

- Organizations.
- Practices.
- Practice context selection.
- Users.
- Providers.
- Payers.
- Practice payer setup.
- Settings.
- Clearinghouse setup.
- Reference data.
- Runtime logs.
- Audit logs.
- Staging controls.

Multi-practice controls include:

- Practice-scoped data access.
- Organization-scoped tenancy.
- Practice-specific users and providers.
- Staging seed isolation.
- Selected promotion.
- Cross-practice access prevention.

## Security, Audit, And Runtime Operations

Current security and operational controls include:

- Staff and patient authentication separation.
- JWT session handling.
- 8-hour JWT baseline.
- 30-minute idle timer.
- Role-aware UI.
- Organization and practice tenant isolation.
- PHI audit endpoint coverage.
- PHI prompt scrub for AI workflows.
- Audit/security policy documentation.
- Runtime logs for supportability.
- Deploy health proof.
- Release evidence capture.

## Help, Training, And UAT Evidence

Help coverage includes:

- Portal.
- Portal Users.
- Patient Chart.
- Kanban.
- Staging.
- Dynamic Forms.
- Medication reconciliation.
- Clinical follow-up.
- Billing.
- Charge Review.
- Denials.
- Payments/ERA.
- Admin practices, users, and settings.
- MR2 workflow boundaries.

UAT and evidence coverage includes:

- Ten packaged scenario contracts in the MR2 release evidence package.
- One readiness contract.
- Eleven validators.
- Eighteen non-credentialed static suite steps.
- Runtime UAT wrapper for registered MR2 browser/API scenarios.
- Blocked evidence output when `UAT_PASSWORD` is not available.
- UAT catalog registration.
- Deploy proof with build number, Cloud Build status, health check, static evidence, and AGENTS.md handoff.

## MR2 Registered Scenario Inventory

This inventory includes the packaged release-evidence scenarios and the additional registered runtime/browser scenarios that are part of the broader MR2 validation surface.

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

## Current Release Boundaries

Current platform boundaries through MR2:

- Credentialed browser/API runtime UAT still requires `UAT_PASSWORD`.
- Real production payer connectivity is outside the MR2 runtime dependency model unless explicitly approved.
- Real-clinic import and cutover are outside MR2 completion unless explicitly approved.
- Full enterprise CPOE is future scope.
- E-prescribing is future scope.
- Lab and imaging interfaces are future scope.
- Surgical scheduling parity is future scope.
- Hospital workflow parity is future scope.
- Broad external EHR integration is future scope.

MR2 proves the standalone ambulatory operating workflow with seeded data, mock payer infrastructure, static validators, browser/API runtime wrapper support, help/training coverage, and release evidence.

(Note: the "Current Release Boundaries" above are the MR2-baseline boundaries. As of 2026-06-23, MR3-MR6 have delivered and MR7 is active; the genuinely-still-future items -- full enterprise CPOE, e-prescribing, lab/imaging interfaces, surgical-scheduling parity, hospital-workflow parity, broad external-EHR integration -- remain out of scope, but other items here may have moved. Use the live MR tables for current boundary state.)

---

## Review Epilog -- 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as a reference document (module-by-module feature catalog). The capability descriptions per surface (Portal, Portal Users, Patient Chart, Insurance, Medication, Calendar, Kanban, Encounter, Charge Review, RCM, follow-up, staging, admin, security) read as broadly accurate and were left intact; the JAC-architecture principle (endpoints in `server/ClaimsProcessingRouter.script`) and the seeded-data / mock-payer / health-proof model are still correct.
- Corrected the stale release framing: the doc was frozen at MR2 (build 1245, 2026-06-05) and presented as the "current" full catalog. Refreshed the header/date to 2026-06-23, relabeled it a historical MR2-baseline catalog, and recorded that MR3/MR4/MR5/MR6 have delivered (MR6 closed 2026-06-22, prod build ~1953) and MR7 is the active backlog (live prod build ~2048). Added cross-links to the live MR3-MR7 tables, softened the "current platform through MR2 owns" line in Purpose, and annotated the "Current Release Boundaries" section as MR2-baseline.
- FLAGGED for founder: the MR2-specific bodies were NOT re-verified line-by-line in this pass -- the "MR2 Registered Scenario Inventory" (uat-mr2-* list), the "MR2 does not claim..." clinical-follow-up note, and the UAT-evidence counts (ten scenario contracts, eleven validators, eighteen static steps) are point-in-time MR2 numbers and may be superseded by MR3-MR7 coverage; consider either re-baselining this catalog to current state or retiring it in favor of the live MR tables + PracticeForceOneFullInventory.md.
