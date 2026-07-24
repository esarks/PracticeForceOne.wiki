# Workflow - A Day In The Life Of PracticeForceOne

Review date: 2026-06-23
Last updated: 2026-06-23

Status: Current day-in-the-life workflow narrative for PracticeForceOne. The flow described here is evergreen across releases. MR2-MR6 are delivered (MR6 delivered 2026-06-22); MR7 is the active backlog.

Related documents:

- [PracticeForceOneWorkflowUserGuide.md](PracticeForceOneWorkflowUserGuide.md)
- [PracticeForceOneTraining.md](PracticeForceOneTraining.md)
- [PracticeForceOneKanban.md](PracticeForceOneKanban.md)
- [PracticeForceOneFullFeatures.md](PracticeForceOneFullFeatures.md)

## The Operating Day

PracticeForceOne is designed so a clinic can start the day from one connected operating picture:

- Who is trying to register.
- Who is scheduled.
- Who has arrived.
- Who still needs check-in, insurance review, rooming, or provider documentation.
- Which encounters are ready to sign.
- Which charges are ready to code.
- Which claims, denials, payments, A/R items, patient balances, or clinical follow-ups need work.

Kanban is the daily command center. The Patient Chart is the record. Calendar is the schedule. Encounter is provider documentation. Charge Review and RCM own the payment path.

## Before The Visit

1. Patient registers through the portal or staff starts a walk-in/new-patient workflow.
2. Patient chooses the clinic and enters identity, demographics, contact details, Medicare, insurance, card images, medications, allergies, and registration forms.
3. PracticeForceOne creates staff review work in Portal Users and Kanban.
4. Staff reviews the registration packet.
5. Staff creates a new Patient Chart or links the portal user to an existing chart.
6. Staff schedules the appointment in Calendar.
7. Calendar places the patient in Patient Scheduled and returns staff to the correct Kanban context.

## Check-In And Arrival

1. Patient completes portal, iPad, or kiosk check-in for the appointment.
2. Check-in captures visit reason, symptoms, Medicare, primary insurance, secondary insurance, card evidence, medications, allergies, and Dynamic Forms answers.
3. Staff reviews submitted evidence from Portal Users, Patient Chart, or Kanban.
4. Staff marks Patient Arrived only when the patient is operationally arrived.
5. Staff verifies insurance or routes Insurance Exception work where needed.
6. Staff moves the patient to Ready For Rooming only after check-in/readiness work is complete.

## Clinical Flow

1. Clinical staff opens the Patient Chart or Kanban card.
2. Clinical staff reviews forms, medications, allergies, and check-in details.
3. Clinical staff starts rooming/intake.
4. Intake work moves to Ready For Provider when complete.
5. Provider opens the encounter.
6. Provider documents the visit, imports reviewed portal content where appropriate, saves draft work, marks ready to sign, and signs.
7. Ready To Sign Encounter cards include Open Encounter.
8. Signed documentation moves toward coding and Charge Review.

## Coding And Charge Review

1. Coder opens Ready For Coding or Charge Review.
2. Coder searches ICD and CPT/HCPCS by code or description.
3. Search returns multiple relevant matches when multiple codes match.
4. Search uses contains/all-token behavior, so terms like office can match office-visit descriptions even if the description does not start with office.
5. Coder resolves NCCI, MUE, modifiers, units, diagnosis pointers, payer-rule, and documentation blockers.
6. Approved charge work moves to Ready To Claim.

## Claims And RCM

1. Billing creates or reviews the claim.
2. Billing scrubs the claim and resolves errors/warnings.
3. Clean claims move to Ready To Submit.
4. The claims path uses mock clearinghouse and mock payer workflows until production payer connectivity is approved.
5. Payer response work appears as Payer Response, Denial / Appeal Needed, A/R Follow-Up, or Patient Balance Needed.
6. Payments and ERA workflows support posting, review, adjustments, patient responsibility, and secondary billing context.
7. Denials capture reason, CARC/RARC context, category, owner, age, amount, and next action.

## Management Review

Managers and owners use:

- Kanban All Work.
- My Work.
- Team Queue.
- Unassigned work.
- Assigned To filters.
- Blocked summaries.
- Runtime logs.
- Audit logs.
- UAT evidence.
- Staging/reset proof.
- Reports and RCM worklists.

The goal is to answer what is stuck today without opening another system.

## State Rules To Teach

- Portal registration does not automatically create an authoritative chart.
- Patient-submitted information remains evidence until reviewed.
- Scheduling does not imply arrival.
- Arrival does not imply rooming.
- Rooming does not imply provider documentation.
- Ready To Sign Encounter is not signed.
- Signed documentation is the coding handoff.
- Appointment modification should not bypass Patient Arrived.
- Portal check-in should not create duplicate Kanban cards.
- Review Registration and Ready To Sign Encounter should not both be active for the same source record.
- The right pane should say remove this card where removal is permitted.

## Evidence Boundary

The current workflow is proven with seeded data, mock payer infrastructure, static validators, runtime UAT wrapper support, help/training coverage, and release evidence. Credentialed browser/API runtime UAT still requires `UAT_PASSWORD`.

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Verified the day-in-the-life flow (operating day, before-the-visit, check-in/arrival, clinical flow, coding/charge review, claims/RCM, management review, state rules) as evergreen process narrative still consistent with the current Kanban/RCM model; the mock-clearinghouse/mock-payer "until production payer connectivity is approved" posture is still the current proof stance (widely referenced across MR docs incl. MR5).
- Corrected stale release-scope framing: header was pinned to "MR/MR2 release scope" dated 2026-06-05; updated to note the flow is evergreen and that MR2-MR6 are delivered (MR6 2026-06-22) with MR7 the active backlog. Reworded two "MR2 proof"/"MR2 workflow" lines to release-neutral phrasing. Refreshed Review date / Last updated to 2026-06-23.
- Nothing flagged for the founder; no build-number claims appear in this doc, so no live-build stamping was needed.
