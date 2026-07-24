# PracticeForceOne MR and MR2 Complete Release Contents

Review date: 2026-06-23
Last updated: 2026-06-23

Status: Retrospective release inventory for the MR / MR2 scope, both DELIVERED. The platform has since advanced through MR3-MR6 (all delivered) with MR7 the active backlog; the live prod build is now ~2048 (confirm via `GET /api/health`, which returns `version "<version>+build.<number>.<commit>"` plus a provenance block). The historical stamp `3.1.448+build.1245.b035090b56` (2026-06-05) was the build current when this page was first written and is no longer the live build.

This page is the canonical inventory for all PracticeForceOne functionality delivered up to and including MR2. MR is the integrated PracticeForceOne operating foundation. MR2 is the standalone ambulatory platform release layered on that foundation. If another wiki page lists current functionality, it should align with this page.

## Release Position

PracticeForceOne is the patient-to-payment operating system for an ambulatory clinic. External systems may be historical import/archive sources or normal RCM infrastructure, but the current operating workflow through MR2 runs in PracticeForceOne.

The release owns portal registration, portal check-in, portal user review, patient chart, insurance, medication reconciliation, scheduling, provider calendar, Kanban work management, encounter documentation, coding and charge review, claims, payer response, payments, denials, A/R follow-up, patient balance, staging, audit, help, UAT, and deployment evidence.

## Foundation MR Contents

- PracticeForceOne branding and navigation across portal, EHR, Kanban, billing, staging, testing, reporting, and admin surfaces.
- Authentication, JWT session handling, idle timeout, role-aware UI, organization scoping, practice scoping, and tenant isolation.
- Administrative maintenance for organizations, practices, users, settings, practice context, clearinghouse setup, payer setup, runtime logs, and staging controls.
- Patient roster and patient chart workspace for demographics, contact data, insurance, documents, portal forms, medications, allergies, problems, encounters, and clinical history.
- Master patient handling with create/edit/search flows, duplicate-aware review behavior, portal-created chart linking, and chart-open protections.
- Payer master and practice-payer configuration, payer lookup, payer creation when portal-submitted payer is not already in the master list, and payer "Other" support where staff must enter a payer not in the dropdown.
- Patient insurance support for primary, secondary, Medicare, subscriber relationship, subscriber name and DOB, member ID, group, plan name, plan type, status, priority, effective/termination dates, and canonical chart storage.
- Dynamic Forms configuration and submitted form storage for registration, check-in, clinical intake, medication/allergy capture, insurance capture, consent/contact confirmation, and staff review.
- Reference-code management for CPT/HCPCS, ICD, modifiers, NCCI, MUE, CARC/RARC, payer rules, timely filing, eligibility, authorizations, and staging seed/reference-code loading.
- Claims lifecycle from draft through claim review, scrub, ready, submitted, acknowledged, accepted/rejected, paid, denied, closed, and follow-up states.
- Claim line and service-line support for CPT/HCPCS, modifiers, units, charges, place of service, diagnosis pointers, rendering/supervising providers, and encounter-to-charge context.
- Claim scrub, compliance, and safety checks including NCCI, MUE, duplicate service warnings, authorization evidence, medical necessity hooks, timely filing, payer rules, modifier conflicts, and hard/soft-block behavior.
- Clearinghouse and payer infrastructure including mock connectors, EDI submission state, 837P/837I generation, 276/277, 270/271, 835 ERA parsing/posting, TA1/999 parsing, and mock full revenue-cycle UAT.
- Payments, remittance, patient payments, secondary billing, denials, appeals, A/R follow-up, patient balance, and patient statement readiness.
- Reporting and management visibility for charges, payments, denials, A/R, payer/provider views, productivity, claim status, scrub/rejection work, payment lag, denial recovery, eligibility exceptions, authorization utilization, and owner dashboard evidence.
- AI-assisted RCM surfaces where enabled, including coding assistance, charge optimization, denial reasoner, appeal generation, Biller Copilot-style workflow actions, deterministic mock mode, and PHI scrub controls.
- Staging and testing infrastructure for seeded practices, seeded patients, seeded appointments, mock payer data, staged RCM artifacts, import preview, promote selected data, clear/reset, runtime UAT, and release evidence export.
- HIPAA/security controls including 30-minute idle timer, 8-hour JWT, PHI audit logging coverage, PHI prompt scrub, audit/security policy documentation, tenant-safe endpoints, and protected runtime logs.
- Help and UAT infrastructure including page-level help, UAT scenario catalog, browser/API runtime scenario wrappers, static validators, release evidence packaging, and deploy proof capture.

## MR2 Standalone Ambulatory Contents

MR2 includes every foundation capability needed to run a small ambulatory clinic without another EHR as the operational source of truth.

### Portal Registration And Portal Users

- Patient portal registration with clinic selection, email capture, identity/contact fields, demographics, best-phone handling, and email confirmation workflow.
- Staff-visible Portal Users queue for pending registration, pending email confirmation, active portal users, establishment requests, submitted forms, uploaded insurance/card evidence, and chart linking.
- Review Registration workflow where a submitted registration creates staff work and does not activate a chart until staff creates or links the patient.
- Portal Users right-pane Review Registration action that opens the correct registration evidence.
- Create Patient / Chart and link-existing-chart flows from Portal Users.
- Duplicate portal user/card prevention so server-backed portal registration and check-in cards do not produce duplicate Kanban work.
- Clinic-name display during portal form review.
- Reviewed actions for registration/check-in portal forms, tolerant save handling for empty JSON responses, and exact return focus to the originating Kanban card.
- Historical portal repair contract for stale portal records without data loss.
- Portal registration card identity based on portal user/form/source record, not display name alone.

### Portal Check-In

- Appointment-specific portal or iPad/kiosk check-in.
- Kiosk code support for appointment check-in.
- Portal check-in packet capture for visit reason, symptoms, insurance, Medicare, medications, allergies, change-since-last-visit, consent/contact, and preferred phone.
- Submitted check-in creates review work when review is required, but does not duplicate an existing review card.
- Portal check-in review saves back to the source packet and can return to the exact Kanban card.
- Patient Chart and Kanban display submitted portal check-in details for staff review.
- Portal check-in images and submitted insurance card files are carried from portal to EHR review surfaces.

### Medicare And Insurance

- Medicare section with clear MBI copy: "Your 11-character MBI - printed on your card."
- Medicare card image upload/evidence capture.
- Primary and secondary insurance capture from portal registration and check-in.
- Portal insurance card evidence stores file name, card metadata, and image data when available so staff can preview it later.
- EHR/Patient Chart/Portal Users/Kanban surfaces show Portal Insurance Evidence without duplicating evidence panels for the same packet.
- Primary insurance Edit/Add dialog saves and closes correctly.
- Payer dropdown includes "Other" so staff can type a payer that is not in the list.
- Portal-submitted payer values can create a payer master record when needed instead of forcing loss of unknown payer data.
- Use Medicare action copies Medicare into Primary Insurance:
 - insurance company: Medicare
 - plan: Original Medicare
 - plan type: Medicare
 - member ID from the Medicare ID field
 - subscriber name and subscriber DOB from the patient
- Insurance verification remains a staff action that preserves patient-submitted evidence and canonical insurance rows.

### Medication Reconciliation

- Portal medication intake with searchable medication field, dosage, frequency, and Add medication behavior.
- Portal text: "Search for one medicine, enter dosage and frequency, then add it to your list by clicking Add medication. Add medication will not be enabled until you enter the Medication information."
- Add medication is disabled until medication information is entered.
- Entered medications can be modified after entry.
- Medication search rules apply anywhere medications are added:
 - search by code, name, synonym, or description where present
 - contains matching, not only starts-with matching
 - all-token matching for multi-word searches
 - multiple matches returned in a dropdown/list
 - no single first-match-only behavior
- Patient Chart medication reconciliation summary includes source and status counts.
- Medication rows track source and status boundaries such as portal-reported, legacy-imported, staff-entered, encounter-reviewed, needs review, reconciled, inactive, and discontinued.
- Patient Chart and Encounter flows support medication review/reconciliation and RxNorm-backed search behavior.

### Scheduling And Provider Calendar

- Calendar supports Create Appointment and Save Appointment Changes terminology.
- Provider calendar displays full-day 15-minute appointment slots.
- Provider openings pane uses the same slot source as the calendar grid.
- Appointment creation from selected slot carries patient, provider, location, room/resource, start time, duration, practice, and workflow context.
- Modify Appointment is available from Kanban for active appointment-related cards, including unlinked appointment/review states that need scheduling context.
- Calendar save from Kanban returns to the correct Kanban board date and lane.
- Calendar Save Appointment Changes preserves the current appointment workflow state unless the action is creating a new schedule.
- Scheduling does not imply arrival, check-in, rooming, provider-ready, or ready-to-sign state.
- Rescheduling an appointment does not bypass Patient Arrived.
- Appointment request cards can be scheduled, resolved, dismissed, and focused back on the Patient Scheduled lane.
- Board date changes automatically when needed to show the scheduled/rescheduled appointment in Patient Scheduled.

### Kanban Operating Board

- Kanban is the MR2 day board and owner dashboard, not a manual drag-and-drop board.
- Cards are source-record driven and carry source type, source id, entity id, practice id, business date, lane, owner role, blockers, next action, and focus identity.
- Visible lane set includes:
 - Patient Needs Appointment
 - Patient Scheduled
 - Needs Pre-Check-In
 - Review Registration
 - Patient Arrived
 - Insurance Exception
 - Ready For Rooming
 - Rooming / Intake In Progress
 - Ready For Provider
 - Provider Encounter In Progress
 - Clinical Follow-Up
 - Provider Documentation Incomplete
 - Ready To Sign Encounter
 - Ready For Coding
 - Ready To Claim
 - Ready To Submit
 - Payer Response
 - Denial / Appeal Needed
 - A/R Follow-Up
 - Patient Balance Needed
- Right pane actions include open chart, open portal users, review registration, modify appointment, patient arrived, verify insurance, check in, undo arrival/check-in/intake, send to room, open provider encounter, open encounter from Ready To Sign Encounter, return to in-progress, sign/ready-to-sign flow, coding/charge review, claim submission context, denial/A/R routes, complete/cancel clinical task, remove card, and source-aware delete/dismiss where permitted.
- Right pane wording says remove this card, not remove this board.
- Open Portal Users and Schedule/Modify Appointment actions are de-duplicated.
- Review Registration cards can show Patient Arrived in the right pane when linked to an appointment.
- If a Review Registration card is not linked to an appointment, the Patient Arrived action warns staff to schedule or link an appointment first.
- Patient Arrived from a Review Registration card moves/focuses to Patient Arrived after the linked appointment is updated.
- Portal-submitted check-in does not create a duplicate Kanban card.
- Linked portal registration/review work is suppressed once the linked appointment has moved to arrived or later where the active appointment card owns the work.
- Patient names use consistent clinical display where the board should show last-name-first context.
- Exact focus works by appointment id, encounter id, clinical task id, portal user id, form id, source id, lane, date, owner view, and blocked view.
- All Work, owner-role views, lane filtering, search, blocked summaries, assigned-to controls, My Work, Team Queue, Unassigned, and Assigned To flows are supported.
- Blocked owner summaries are derived from the same board cards and do not create a separate reporting truth.

### Encounter And Patient Chart

- Patient Chart opens from Portal Users, Kanban, Calendar, Encounter, and review-return paths with patient/practice context.
- Patient Chart shows registration/check-in packets, submitted insurance evidence, medication evidence, chart review status, and portal review shortcuts.
- Portal Forms Reviewed and Chart Reviewed actions are visible when applicable.
- Go to Kanban returns to the correct patient/card context.
- Encounter workspace opens from Kanban/Calendar with patient, appointment, practice, provider, and encounter context.
- Encounter save protects against missing patient context and keeps appointment/encounter links intact.
- Rooming/intake, provider-ready, provider encounter in progress, documentation incomplete, ready-to-sign, signed, undo-sign, corrected/superseded, ready-for-coding, and charge handoff states are distinct.
- Ready To Sign Encounter cards also expose Open Encounter.
- Portal-submitted form content can be imported into encounter notes only when reviewed/imported by staff/provider workflow.
- Signed documentation bridges to coding and charge review.

### Clinical Follow-Up And Care-Plan Lite

- `clinical_tasks` backend exists for PracticeForceOne-owned clinical follow-up tasks.
- Patient Chart can create care-plan/follow-up tasks with type, category, due date, assignee/provider context, patient, encounter, and practice.
- Kanban fetches clinical tasks and renders Clinical Follow-Up cards.
- Clinical Follow-Up covers care-plan tasks, order follow-up, result review, procedure readiness, and outpatient blockers.
- Task actions include complete/resolve and cancel where applicable.
- Completed clinical tasks are suppressed from active board work.
- MR2 explicitly does not claim full CPOE, e-prescribing, surgical scheduling, or enterprise result inbox parity.

### Coding And Charge Review

- Charge Review finds CPT/HCPCS codes from description or code text using the same dynamic matching rules as medication search.
- CPT/HCPCS search supports contains matching, all-token matching, multiple results, and description-based search such as "office" matching office-visit descriptions even when the description does not start with "office".
- The result window is large enough to show "No matching codes" without forcing an immediate scroll.
- CPT/HCPCS reference data is populated through staging promote/seed so the table is not empty in staging.
- Charge Review supports NCCI, MUE, charge optimization, coding readiness, charge approval, ready-to-claim, and ready-to-submit workflow context.

### RCM And Billing

- Standalone mock RCM proof covers eligibility, clearinghouse, claim status, ERA/payment, denial, A/R, and patient-balance workflows without production payer connectivity.
- Ready To Claim, Ready To Submit, Payer Response, Denial / Appeal Needed, A/R Follow-Up, and Patient Balance Needed are visible work states.
- Denial/A/R cards route to PracticeForceOne Denials and A/R worklists with claim context.
- Mock payer full-cycle scenario delegates to the full revenue-cycle runtime path.
- RCM cutover/readiness checklist covers domain ownership, MR2 state, implementation/import path, reconciliation proof, rollback rules, cutover blockers, source identifiers, and owner/admin report requirements.
- Imported/open RCM follow-up contract covers claim, rejection, denial, payment/ERA, A/R, and patient-balance source identity, blockers, Kanban context, duplicate prevention, and runtime evidence requirements.

### Staging, Import, Demo Reset, And Multi-Practice

- Staging supports seeded standalone MR2 demo practice, mock payer stack, seeded providers, seeded patients, appointments, claims, denials, payments, A/R, reference codes, and UAT evidence.
- Import preview is preview-first, batch-id based, duplicate-aware, auditable, and rollback-aware.
- Preview row actions include create, update, link, archive, skip, and needs research.
- Production import is not assumed by MR2; import writes must be staged, reviewed, and explicitly promoted.
- Clear/reset has preservation controls for practice/provider master data, payer catalog, clearinghouse setup, runtime logs, audit logs, staff users, and import metadata.
- Demo reset procedure documents seeded data reset, preservation rules, UI path, scripted proof path, and evidence requirements.
- Multi-practice onboarding static contract covers practice creation, scoped user invitation, data isolation, staging seed isolation, selected promotion, and cross-practice access prevention.

### Help, Evidence, And Deploy

- Help coverage exists for portal, Portal Users, Patient Chart, Kanban, staging, dynamic forms, medication reconciliation, clinical follow-up, billing, charge review, denials, payments/ERA, admin practices/users/settings, and MR2 workflow boundaries.
- MR2 release evidence package covers ten scenarios, one readiness contract, and eleven validators.
- MR2 static suite covers eighteen non-credentialed static steps.
- Runtime UAT wrapper covers thirteen registered MR2 browser/API scenarios and writes blocked evidence when `UAT_PASSWORD` is absent.
- UAT catalog coverage has been kept current with MR2 scenario registration.
- Canonical deploy proof includes build number, Cloud Build success, live health, UI cache-key markers, static validator proof, deploy guard/lock status, and AGENTS.md handoff.

## MR2 Evidence Scenario Inventory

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
- Runtime wrapper coverage for all registered `uat-mr2-*` browser/API scenarios.

## Known Release Boundary

The non-credentialed MR2 gates are complete for the current scope. Credentialed runtime UAT still requires `UAT_PASSWORD` and must be run for final browser/API evidence. Real production payer connectivity, real-clinic import/cutover, full enterprise CPOE, eRx, lab/imaging interfaces, surgical scheduling parity, hospital workflow parity, and broad external EHR integration are outside the MR2 runtime dependency model unless explicitly approved later.

---

## Review Epilog - 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Verified this page as a retrospective MR / MR2 release inventory (reference doc). The feature inventory itself describes the MR / MR2 delivered scope and remains an accurate historical record; the Kanban lane set, portal/check-in/medication/scheduling/encounter/RCM contents, and the MR2 evidence scenario list match the system as built.
- Corrected the stale header: refreshed Review date / Last updated to 2026-06-23, demoted the `build.1245.b035090b56` (2026-06-05) stamp to a historical reference, and noted current truth - MR / MR2 are DELIVERED, MR3-MR6 also delivered, MR7 is the active backlog, and the live prod build is now ~2048 (per `GET /api/health`).
- No fabricated build numbers were introduced; ~2048 is the confirmed live ceiling. The deploy-proof line already cites Cloud Build success, which is consistent with the current hermetic Cloud Build deploy path. No [[wikilinks]] were present to convert.
