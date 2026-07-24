# PracticeForceOne Workflow User Guide

Review date: 2026-06-23
Last updated: 2026-06-23

Status: Current patient-to-payment workflow guide. The clinic workflow described here (intake -> scheduling -> kanban -> encounter -> coding -> claim -> payer response) is stable and reflects delivered behavior through MR6 (delivered 2026-06-22); MR7 is the active backlog ([PracticeForceOneMR7Table.md](PracticeForceOneMR7Table.md)). For the live build at any time, query `GET /api/health` (version `<version>+build.<number>.<commit>` plus provenance block) -- live prod is ~build 2048 as of 2026-06-23. The historical build-1245/2026-06-05 stamp this guide first shipped under is retained in the release inventory below.

Training hub: [PracticeForceOneTraining.md](PracticeForceOneTraining.md)

Full release inventory: [PracticeForceOneMRMR2CompleteReleaseContents.md](PracticeForceOneMRMR2CompleteReleaseContents.md)

## Workflow Summary

PracticeForceOne runs the ambulatory clinic workflow from first patient contact through final payment.

```text
Portal or staff intake
-> Portal Users review
-> Patient Chart creation or linking
-> Calendar scheduling
-> Kanban day-board tracking
-> arrival and check-in
-> rooming and intake
-> provider encounter
-> ready-to-sign and signature
-> Charge Review and coding
-> claim/mock clearinghouse
-> payer response
-> payment, denial, A/R, or patient balance follow-up
```

## Workflow Rules

- New patient portal registration creates staff-review work.
- Staff create or link the patient chart through Portal Users or Patient Chart review.
- Portal check-in captures Medicare, primary insurance, secondary insurance, card images, medications, allergies, and Dynamic Forms answers.
- Portal-submitted content remains patient-submitted evidence until reviewed.
- Calendar scheduling creates or modifies appointments only.
- Scheduling does not imply arrival.
- Arrival does not imply rooming.
- Rooming does not imply provider documentation.
- Ready To Sign Encounter does not mean signed.
- Signed documentation is the normal bridge to coding and Charge Review.
- Kanban reflects source-record state and should not be taught as a manual drag-and-drop board.
- Charge Review supports CPT/HCPCS lookup by code or description with multiple relevant matches.
- PracticeForceOne uses seeded data and mock payer/clearinghouse workflows until production integrations are approved (the model established in MR2 and still in force through MR6/MR7).

## End-To-End Clinic Walkthrough

1. Patient registers through the portal or staff starts the patient intake workflow.
2. Staff opens Portal Users.
3. Staff reviews identity, demographics, insurance, Medicare, card images, medications, allergies, Dynamic Forms, and establishment request details.
4. Staff creates a new Patient Chart or links the portal user to an existing Patient Chart.
5. Staff schedules or modifies the appointment in Calendar using provider availability and openings.
6. Kanban shows the patient in Patient Scheduled until staff explicitly marks the patient arrived.
7. Staff reviews or resolves registration, check-in, insurance, and card-evidence work.
8. Staff marks Patient Arrived when the patient is physically or operationally arrived.
9. Staff checks in the patient and moves the card to Ready For Rooming when appropriate.
10. Clinical staff rooms the patient, reviews intake, medications, allergies, and forms, then advances to Ready For Provider.
11. Provider opens the encounter, documents the visit, saves draft work, marks it ready to sign, signs it, or uses undo-sign/correction where appropriate.
12. Coding opens Charge Review, searches ICD and CPT/HCPCS by code or description, adds charge lines, and resolves coding blockers.
13. Billing creates or reviews the claim, scrubs it, and moves it to Ready To Submit.
14. Mock clearinghouse or payer workflow handles submitted, acknowledged, accepted, rejected, paid, denied, or pending response states for MR2 evidence.
15. Billing posts payment/ERA, works denials or appeals, follows A/R, and handles patient balance.
16. Managers use Kanban, owner views, blocked summaries, runtime logs, audit evidence, UAT evidence, and staging controls to monitor flow.

## Role Walkthroughs

### Front Desk

1. Open Portal Users and review pending registrations.
2. Create or link the Patient Chart.
3. Schedule or modify the appointment in Calendar.
4. Open Kanban and confirm the patient is in Patient Scheduled.
5. Mark Patient Arrived only when appropriate.
6. Resolve check-in and insurance/card evidence blockers.

### Clinical Staff

1. Open the Patient Chart or Kanban card.
2. Review submitted check-in packet, medications, allergies, and forms.
3. Send the patient to rooming.
4. Complete intake.
5. Move the patient to Ready For Provider.
6. Create or complete clinical follow-up tasks where needed.

### Provider

1. Open the provider encounter from Kanban, Calendar, or Patient Chart.
2. Review imported portal/form context.
3. Document the visit.
4. Save draft work.
5. Mark ready to sign.
6. Sign or undo-sign/correct where appropriate.
7. Confirm coding handoff.

### Coder

1. Open Ready For Coding or Charge Review work.
2. Search ICD and CPT/HCPCS by code or description.
3. Select from multiple relevant matches.
4. Resolve NCCI, MUE, modifier, unit, diagnosis pointer, payer-rule, or documentation blockers.
5. Mark charges ready for claim creation.

### Biller

1. Open Ready To Claim or Ready To Submit work.
2. Create or review claim lines.
3. Scrub the claim.
4. Submit through mock clearinghouse/payer workflow for MR2 evidence.
5. Review payer response.
6. Post payment/ERA or work denial/appeal.
7. Route A/R or patient balance work.

### Manager Or Owner

1. Open Kanban All Work.
2. Review blocked summaries and owner views.
3. Filter by role, lane, assigned user, unassigned work, or patient.
4. Identify stale or invalid work.
5. Confirm registrations, appointments, encounters, coding, claims, denials, A/R, and patient balances have owners.
6. Review UAT evidence, runtime logs, audit logs, and staging state.

## Key State Checks

| State | What It Means | What Should Happen Next |
| --- | --- | --- |
| Review Registration | Portal registration needs staff review | Review registration, create/link chart, link appointment if needed |
| Patient Scheduled | Appointment exists and patient has not arrived | Wait for arrival, modify appointment if needed |
| Patient Arrived | Patient has been marked arrived | Check in, verify insurance, resolve front-desk blockers |
| Ready For Rooming | Patient is checked in and ready for clinical intake | Send to room or start intake |
| Ready For Provider | Intake is complete | Provider opens encounter |
| Ready To Sign Encounter | Provider documentation is ready for signature | Open encounter and sign |
| Ready For Coding | Signed documentation needs coding | Open Charge Review |
| Ready To Claim | Charge/coding work is claim-ready | Create or review claim |
| Ready To Submit | Claim is clean enough to submit | Submit through clearinghouse/mock payer |
| Denial / Appeal Needed | Payer denied or appeal work is needed | Open denial/appeal worklist |
| A/R Follow-Up | Balance needs owner follow-up | Work A/R |
| Patient Balance Needed | Patient responsibility needs statement/payment work | Open patient balance context |

## Common Errors To Avoid

- Do not treat portal registration as chart activation without staff review.
- Do not mark arrived from Review Registration unless the card is linked to an appointment.
- Do not let appointment modification move the patient directly to Ready For Rooming.
- Do not create duplicate Kanban cards for one portal check-in packet.
- Do not treat a filename as card image evidence unless the image can be previewed.
- Do not force staff to choose a payer from a closed list when Other is needed.
- Do not require Medicare ID entry twice when Use Medicare can fill Primary Insurance.
- Do not show only one medication or CPT/HCPCS match when multiple results match.
- Do not send unsigned encounter documentation to coding as complete work.

## Evidence Boundary

Non-credentialed MR2 static and release evidence gates are complete for the documented scope. Credentialed browser/API runtime UAT requires `UAT_PASSWORD`.

---

## Review Epilog -- 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Verified this is a reference how-to (workflow user guide); the patient-to-payment workflow, role walkthroughs, state checks, and mock-clearinghouse/seeded-data model are all still accurate. Both linked siblings ([PracticeForceOneTraining.md](PracticeForceOneTraining.md), [PracticeForceOneMRMR2CompleteReleaseContents.md](PracticeForceOneMRMR2CompleteReleaseContents.md)) exist in ArchitectsCompanion.wiki/.
- Corrected the stale header: refreshed Review/Last-updated to 2026-06-23, replaced the "current build 3.1.448+build.1245 deployed 2026-06-05" stamp (build 1245 was the original ship build, not current) with the delivered-through-MR6 / MR7-active framing and a pointer to GET /api/health for the live build (~2048 as of 2026-06-23). Re-cast the "MR2 uses seeded data" rule so it reads as the still-in-force model rather than implying MR2 is the current release.
- No code/path drift to fix here (this guide does not reference ci-deploy.ps1, pfo-wiki-sync, or deploy mechanics). Did not fabricate a live build number for the header; left the historical MR2 evidence-gate language (lines re: "MR2 evidence") intact as an accurate retrospective record. Live deploy gate is currently RED 196/197 due to portal self-registration test-data drift (not a code regression) -- noted for the founder, no doc change needed.
