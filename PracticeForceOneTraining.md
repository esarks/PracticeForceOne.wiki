# PracticeForceOne Training

Review date: 2026-06-23
Last updated: 2026-06-23

Status: Current training hub. Workflow content is evergreen across the MR2-MR7 line; this page covers the patient-to-payment flow as it ships today. The earlier MR2 build stamp (`3.1.448+build.1245.b035090b56`, 2026-06-05) is retired -- live prod is now ~build 2048 (confirm via GET /api/health). MR6 delivered 2026-06-22; MR7 is the active backlog.

Use this page as the starting point for staff training. It follows the complete patient-to-payment workflow and links back to the full release inventory in [PracticeForceOneMRMR2CompleteReleaseContents.md](PracticeForceOneMRMR2CompleteReleaseContents.md).

## Training Outcome

After training, a clinic team should be able to run a seeded or pilot day in PracticeForceOne:

1. Register or find a patient.
2. Review portal registration and check-in evidence.
3. Create or link the chart without duplicates.
4. Schedule or modify an appointment.
5. Work the Kanban board from scheduled through arrival, rooming, provider encounter, coding, claim, denial, A/R, and patient balance.
6. Review insurance, Medicare, card images, payer data, medications, allergies, forms, and clinical follow-up.
7. Complete an encounter, move it to coding/charge review, and follow the billing workflow.
8. Use staging, UAT, help, audit, and runtime tools to prove or troubleshoot the workflow.

## Role-Based Training Map

| Role | Must learn | Practice exercises |
| --- | --- | --- |
| Front desk | Portal Users, registration review, patient search, scheduling, arrival, check-in, insurance exceptions, Kanban right pane | Register a patient, create/link chart, schedule appointment, mark arrived, resolve missing appointment context |
| Clinical staff | Patient Chart, portal packet review, rooming/intake, medication/allergy review, clinical follow-up tasks | Review check-in packet, reconcile meds, room patient, create/complete care-plan task |
| Provider | Encounter, imported portal data, documentation states, ready-to-sign, sign/undo-sign, clinical follow-up | Open encounter, document, save, mark ready to sign, sign, return to Kanban |
| Coder/charge reviewer | Charge Review, CPT/HCPCS search, NCCI, MUE, charge optimization, ready-to-claim | Search by CPT description, choose multiple matches, resolve no-match, approve charges |
| Biller | Claims, scrub, ready-to-submit, payer response, payments/ERA, secondary billing, denials, A/R, patient balance | Create/scrub/submit claim, post payment, work denial, route A/R follow-up |
| Manager/owner | Kanban All Work, blocked summaries, owner views, reports, UAT evidence, staging reset | Review blocked work, assign cards, inspect RCM bottlenecks, run evidence checklist |
| Administrator | Organizations, practices, users, providers, payers, reference data, clearinghouse, settings, audit/runtime logs | Create practice, invite user, seed CPT/HCPCS, verify payer setup, inspect audit |

## Module 1: Orientation

Teach:

- PracticeForceOne is the operating platform from first patient contact to final payment.
- The Patient Chart is the record, Calendar is the schedule, Kanban is the daily command center, Encounter is provider documentation, and Billing/RCM is the payment workflow.
- Portal-submitted information is patient-submitted until staff or provider review makes it accepted workflow data.
- Scheduling does not mean arrival; arrival does not mean rooming; rooming does not mean provider documentation; unsigned documentation does not mean coding-ready.

Exercise:

1. Sign in.
2. Select the correct practice.
3. Open Dashboard, Portal Users, Patient Chart, Calendar, Kanban, Encounter, Charge Review, Claims, Denials, A/R, Staging, and Help.
4. Explain what each page owns.

## Module 2: Portal Registration

Teach:

- A new patient registration creates a Portal User and Review Registration work.
- Staff must create or link the patient chart.
- Portal Users shows forms, insurance, medication evidence, card files, and chart links.
- Duplicate portal and Kanban cards should be suppressed.

Exercise:

1. Submit a new portal registration.
2. Open Portal Users.
3. Review demographic, insurance, Medicare, medication, and card evidence.
4. Create or link the patient chart.
5. Confirm the Review Registration card reflects the source record and does not duplicate.

## Module 3: Portal Check-In

Teach:

- Check-in can be appointment-specific and can be launched from a kiosk/iPad flow.
- Patient-entered forms flow to Patient Chart and Kanban review.
- Images and file names must be visible to staff.
- Submitted check-in should not create duplicate Kanban cards.

Exercise:

1. Generate or use an appointment check-in code.
2. Submit visit reason, symptoms, insurance, Medicare, medications, allergies, and consent.
3. Open Patient Chart and Kanban.
4. Verify the submitted packet and images are visible.
5. Mark review complete and return to the exact card.

## Module 4: Insurance And Medicare

Teach:

- Use the Medicare section for MBI and Medicare card evidence.
- Use Medicare copies Medicare into Primary Insurance with Medicare, Original Medicare, Medicare plan type, member ID, and patient subscriber details.
- Payer Other lets staff type a payer missing from the dropdown.
- Save must persist and close Add/Edit Insurance dialogs.

Exercise:

1. Enter Medicare MBI from the card.
2. Use Medicare to fill primary insurance.
3. Add a payer through Other.
4. Save.
5. Confirm Patient Chart shows canonical insurance and portal evidence without duplicates.

## Module 5: Medications

Teach:

- Add medication stays disabled until medication information is entered.
- Search is dynamic and returns multiple matches using contains/all-token rules.
- Medication rows can be edited after entry.
- Source/status boundaries matter: portal-reported, staff-entered, encounter-reviewed, needs review, reconciled, inactive, discontinued.

Exercise:

1. Search for a medication.
2. Enter dosage and frequency.
3. Click Add medication.
4. Edit the medication.
5. Reconcile the medication in Patient Chart or Encounter.

## Module 6: Calendar And Scheduling

Teach:

- Create Appointment schedules a patient.
- Save Appointment Changes modifies the appointment without incorrectly advancing workflow state.
- Full-day provider openings and calendar grid should agree.
- Scheduling from Kanban returns to Patient Scheduled and focuses the correct appointment.

Exercise:

1. Open Calendar for a provider.
2. Select an opening.
3. Create Appointment.
4. Return to Kanban and verify Patient Scheduled.
5. Modify the appointment.
6. Verify it did not bypass Patient Arrived.

## Module 7: Kanban Day Board

Teach:

- Kanban is source-record driven.
- Cards should not be dragged manually between invalid states.
- Right pane actions drive the workflow.
- Review Registration can show Patient Arrived only when linked to an appointment; unlinked cards require scheduling/linking first.
- Modify Appointment is available when appointment context must be created or corrected.

Exercise:

1. Open All Work.
2. Search for a patient.
3. Review Patient Scheduled, Review Registration, Patient Arrived, Insurance Exception, Ready For Rooming, Ready For Provider, Ready To Sign Encounter, Ready For Coding, Ready To Claim, Denial/A/R, and Patient Balance cards.
4. Use Patient Arrived.
5. Confirm focus moves to Patient Arrived.
6. Open Ready To Sign Encounter and use Open Encounter.

## Module 8: Rooming, Encounter, And Sign-Off

Teach:

- Check-in moves to Ready For Rooming.
- Rooming/intake can require room number.
- Provider Encounter In Progress and Provider Documentation Incomplete are distinct.
- Ready To Sign Encounter is not complete until signed.
- Signed encounter creates coding/charge review readiness.

Exercise:

1. Check in a patient.
2. Send to room.
3. Open provider encounter.
4. Save draft.
5. Mark ready to sign.
6. Sign.
7. Return to Kanban and confirm coding handoff.

## Module 9: Clinical Follow-Up And Care-Plan Lite

Teach:

- Clinical Follow-Up includes care-plan tasks, order follow-up, result review, procedure readiness, and blockers.
- Tasks have source identity, due date, owner/provider context, and status.
- Completing or canceling a task removes it from active board work.

Exercise:

1. Open Patient Chart.
2. Create a care-plan follow-up task.
3. Open Kanban Clinical Follow-Up.
4. Complete the task.
5. Confirm it no longer appears as active work.

## Module 10: Charge Review And Coding

Teach:

- CPT/HCPCS search works like medication search: code, description, contains, all-token, and multiple matches.
- "Office" should find office-visit codes even when the description does not start with office.
- NCCI, MUE, and charge optimization help identify coding and billing risk.

Exercise:

1. Open Charge Review.
2. Search for an office-visit description.
3. Select from multiple CPT/HCPCS matches.
4. Review NCCI/MUE warnings.
5. Approve charge and move toward Ready To Claim.

## Module 11: Claims And RCM

Teach:

- Claim work moves from ready-to-claim to ready-to-submit, payer response, denial/appeal, A/R follow-up, and patient balance.
- Mock payer/clearinghouse data is valid for MR2 training and UAT.
- Denials, appeals, payments, ERA, secondary billing, and patient balances are PracticeForceOne-owned work states.

Exercise:

1. Create or open a claim.
2. Scrub the claim.
3. Resolve errors or warnings.
4. Submit through mock clearinghouse.
5. Post ERA/payment.
6. Work denial or A/R follow-up.

## Module 12: Staging, UAT, And Evidence

Teach:

- Staging seeds demo practice data, mock payer data, reference codes, and workflow evidence.
- Import preview is preview-first and rollback-aware.
- Clear/reset has preservation rules.
- Runtime UAT may be blocked until credentials are available, but static evidence remains useful.

Exercise:

1. Open Staging.
2. Promote selected data.
3. Seed CPT/HCPCS/reference codes.
4. Run static/UAT evidence scenario where credentials are available.
5. Review runtime log and audit log.

## Module 13: Admin And Operations

Teach:

- Admin pages govern practices, users, providers, payers, settings, clearinghouse, reference data, audit, and runtime operations.
- Practice scoping and tenant isolation are safety rules, not convenience filters.
- Changes to setup data can affect scheduling, insurance, claims, and reports.

Exercise:

1. Create or edit a practice.
2. Invite or edit a user.
3. Configure payer/practice payer settings.
4. Review audit and runtime logs.
5. Confirm data isolation by practice.

## Training Completion Checklist

- Patient can register through portal.
- Staff can review registration in Portal Users.
- Chart can be created or linked without duplicates.
- Insurance, Medicare, and card image evidence can be reviewed.
- Patient can check in through portal/iPad.
- Medication can be searched, added, edited, and reconciled.
- Appointment can be created and modified without invalid state jumps.
- Kanban shows and focuses the correct source-record card.
- Patient can move through arrived, rooming, provider, encounter, coding, claim, denial/A/R, and balance workflows.
- Clinical follow-up task can be created and completed.
- CPT/HCPCS search returns multiple description matches.
- Staging can seed/promote/reset evidence safely.
- Admin can manage practice, users, payers, reference data, audit, and runtime tools.

---

## Review Epilog -- 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as reference (a how-to training hub: role map, 13 workflow modules, completion checklist). The module/workflow content is evergreen and still matches the shipping patient-to-payment flow, so the body was left intact.
- Corrected the stale header: refreshed Review/Last updated dates to 2026-06-23 and retired the MR2-era build stamp (`3.1.448+build.1245.b035090b56`, deployed 2026-06-05). Noted live prod is now ~build 2048 (source of truth = GET /api/health), MR6 delivered 2026-06-22, and MR7 is the active backlog.
- Verified the relative link target [PracticeForceOneMRMR2CompleteReleaseContents.md](PracticeForceOneMRMR2CompleteReleaseContents.md) exists in ArchitectsCompanion.wiki/ (no [[wikilink]] cleanup needed). Module 11's "mock payer/clearinghouse data is valid for ... UAT" remains true today; left as-is.
- Flag: I did not independently re-confirm the exact live build number against a running /api/health; ~2048 is taken from ground truth as the current ceiling, not a fresh probe.
