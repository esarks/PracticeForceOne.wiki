# PracticeForceOne Workflow Description

Review date: 2026-06-23
Last updated: 2026-06-23

## Purpose

This document describes the current PracticeForceOne workflow from patient portal registration through clinic review, scheduling, check-in, encounter completion, charge review, claim lifecycle, payment, denial handling, and billing closure. It reflects the workflow as delivered through MR6 (MR2-MR6 delivered; MR7 is the active backlog). The end-to-end clinical-to-billing flow described here is live in production.

## End-To-End Case

A new patient registers through the portal, submits Medicare and primary insurance evidence, adds medications and allergies, gets reviewed by clinic staff, is scheduled for an appointment, completes portal check-in, is worked through Kanban, completes an encounter, moves to charge review, and then flows through billing.

## Phase 1 - Portal Registration

Patient actions:

1. Register through the portal.
2. Enter demographics and contact information.
3. Enter Medicare information when applicable.
4. Enter primary and secondary insurance.
5. Upload insurance card images.
6. Search for each medication, enter dosage and frequency, then click Add medication.
7. Enter allergies and intake form responses.
8. Submit the registration packet.

System actions:

1. Creates or updates the portal user.
2. Stores submitted registration data as portal evidence.
3. Stores image evidence so the clinic can recall the card, not only see a file name.
4. Creates a Kanban card in Review Registration.
5. Avoids creating duplicate cards for the same active registration workflow.

Clinic evidence:

1. Review Registration card.
2. Portal Users record.
3. Portal packet in the patient/chart review surface.
4. Insurance evidence rows and image previews.

## Phase 2 - Clinic Review Registration

Clinic actions:

1. Open Kanban.
2. Select the Review Registration card.
3. Use the right pane Review Registration action.
4. Review patient identity, demographics, Medicare, primary insurance, secondary insurance, medications, allergies, and uploaded card evidence.
5. Correct or complete missing payer details, including Other payer when the payer is not in the list.
6. Link or modify the appointment if needed.
7. Mark the patient arrived when the patient is physically present or workflow policy allows arrival.

System actions:

1. Keeps Review Registration separate from Patient Arrived until the arrival action succeeds.
2. Updates the existing card state instead of creating a duplicate.
3. Moves the card to Patient Arrived and focuses that lane when Patient Arrived succeeds.
4. Preserves appointment, patient, practice, and portal packet context.

Invalid states:

1. A card should not sit in Review Registration and Ready to Sign Encounter for the same active workflow.
2. A portal check-in should not create a second card when an existing appointment/check-in card is available.
3. Appointment modification should not skip required Patient Arrived state unless the source state explicitly supports that transition.

## Phase 3 - Scheduling And Appointment Modification

Clinic actions:

1. Open Calendar from the application.
2. Select provider, date, time, visit type, location, and resource context.
3. Create or modify the appointment.
4. Return to Kanban to confirm the card appears in the expected lane.

System actions:

1. Uses provider openings and scheduling constraints.
2. Warns on conflicts or resource issues where available.
3. Links appointment context back to patient, portal packet, and Kanban card.
4. Keeps appointment modification from bypassing the correct workflow lane.

## Phase 4 - Portal Check-In

Patient actions:

1. Open portal check-in on tablet or browser.
2. Review demographics and insurance.
3. Confirm or update Medicare, primary, and secondary insurance.
4. Upload or review card images.
5. Add medications only after medication details are present.
6. Submit check-in.

System actions:

1. Adds check-in evidence to the existing patient/appointment workflow.
2. Updates the Kanban card so staff knows check-in is ready for review.
3. Sends image evidence to the EHR recall surface.
4. Avoids duplicate Kanban cards.

Clinic actions:

1. Review the check-in packet from Kanban or Patient Chart.
2. Open image previews and verify card evidence.
3. Confirm insurance and medication changes.
4. Move the patient into arrival/rooming workflow.

## Phase 5 - Kanban Clinic Flow

The Kanban board is the clinic command center. The board should use source system state, not manual labels, to place cards.

Expected lane progression:

1. Review Registration.
2. Patient Scheduled.
3. Patient Arrived.
4. Ready For Rooming.
5. Rooming / Intake In Progress.
6. Ready For Provider.
7. Provider Encounter In Progress.
8. Ready To Sign Encounter.
9. Charge Review.
10. Billing or claim work queues.
11. Complete/resolved state.

Right-pane expectations:

1. Review Registration cards show review actions and arrival/appointment actions when appropriate.
2. Ready to Sign Encounter cards include Open Encounter.
3. Removal language says Remove this card, not Remove this board.
4. Portal Users and Schedule actions appear once each.
5. Appointment not linked cards provide a way to modify or link appointment context.

## Phase 6 - Patient Chart

Clinic actions:

1. Open the Patient Chart from Kanban, Portal Users, Patients, or appointment context.
2. Review portal evidence, forms, insurance, medications, allergies, and card images.
3. Edit insurance as needed.
4. Use Other payer when the payer is not listed.
5. Save insurance and verify the dialog closes only after successful save.
6. Modify medications when needed.
7. Create clinical follow-up tasks.

System actions:

1. Persists insurance edits.
2. Prevents repeated duplicate Portal Insurance Evidence rows.
3. Shows card image previews from stored evidence.
4. Keeps portal evidence distinct from trusted chart data until reviewed.
5. Loads clinical follow-up tasks from the backend.

## Phase 7 - Encounter

Provider actions:

1. Open Encounter from the Kanban card.
2. Review imported portal packet context.
3. Document subjective, objective, assessment, and plan content as available.
4. Save the encounter.
5. Sign the encounter when complete.
6. Return to Kanban.

System actions:

1. Preserves patient, appointment, encounter, provider, and practice context.
2. Blocks save if required context is missing and explains the missing context.
3. Moves signed encounter work to Ready to Sign or Charge Review according to source state.
4. Keeps signed work traceable into billing.

## Phase 8 - Charge Review

Coder or biller actions:

1. Open Charge Review.
2. Search CPT/HCPCS by code or by any word in the description.
3. Select from multiple matching results.
4. Review diagnoses, modifiers, units, plan type, payer context, and notes.
5. Approve, return, or hold the charge.

System actions:

1. Requires populated CPT/HCPCS reference data in staging and production-like environments.
2. Shows multiple dynamic matches instead of a single first match.
3. Keeps coding suggestions advisory and human-controlled.
4. Routes approved charges into claim creation.

## Phase 9 - Claim Lifecycle

Biller actions:

1. Review claim header, lines, payer, insurance, diagnosis, CPT/HCPCS, modifiers, units, and provider.
2. Run scrub/validation.
3. Submit claim through EDI or mock payer route.
4. Monitor acknowledgments and claim status.
5. Work denials, appeals, payments, and statements.

System actions:

1. Uses existing eligibility, claim, denial, payment, statement, ERA, and reporting workflows.
2. Applies scrub checks and RCM rules.
3. Preserves audit and business-event history.
4. Keeps clinical-to-billing traceability.

## Phase 10 - Clinical Follow-Up

Clinic actions:

1. Create follow-up tasks from Patient Chart.
2. Review follow-up work on Kanban.
3. Complete or cancel tasks.

System actions:

1. Stores tasks in `clinical_tasks`.
2. Scopes tasks by organization/practice.
3. Shows follow-up cards on Kanban.
4. Updates chart and board when tasks resolve.

## Runtime Closure

The full clinical-to-billing flow is delivered and live in production. Each deploy is gated by credentialed browser/API UAT (the hermetic Cloud Build uat-characterize gate; promote-to-100% only on green) plus the DLP Day-in-the-Life journeys, which exercise:

1. Portal registration to Review Registration.
2. Portal check-in to existing Kanban card.
3. Insurance and card image save/recall.
4. Patient Arrived state transition and lane focus.
5. Encounter save/sign/return.
6. Charge Review CPT/HCPCS dynamic search with staging codes.
7. Encounter-to-billing completion.

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Verified the phase-by-phase clinical-to-billing workflow against current truth; the lane progression, portal/check-in/encounter/charge-review/claim phases, and the `clinical_tasks` table reference (jac2024/app/com/claimsprocessing/util/ClinicalTasksRoutes.script) are accurate and evergreen.
- Corrected stale release framing: "delivered up to and including MR2" -> through MR6 (MR2-MR6 delivered, MR7 active); refreshed Review/Last-updated headers to 2026-06-23; rewrote the "Runtime Closure" section, which described MR2 static evidence with UAT still pending, to reflect that the flow is live in production and gated per-deploy by the hermetic Cloud Build uat-characterize gate plus the DLP Day-in-the-Life journeys.
- No founder-attention items; this is a process/reference doc and the workflow content remains correct.
