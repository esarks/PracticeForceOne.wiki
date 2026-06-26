# PracticeForceOne Kanban

Review date: 2026-06-23
Last updated: 2026-06-23

Status: Current Kanban operating-board guide. This is a reference description of the board model, lane set, actions, and state rules; it is not a build/ship tracker. The live build is whatever `GET /api/health` reports (most recent verified live prod build is ~2048); do not treat any build number stamped in this doc as authoritative. (Prior header stamped build `3.1.448+build.1245.b035090b56` from 2026-06-05, which is stale -- the board has shipped well past that, e.g. the Kanban happy-path spine was verified live on build 1978 per [PracticeForceOneKanbanJourneyVerification.md](PracticeForceOneKanbanJourneyVerification.md).)

Related documents:

- [PracticeForceOneFullFeatures.md](PracticeForceOneFullFeatures.md)
- [PracticeForceOneMR2DayBoardLaneContract.md](PracticeForceOneMR2DayBoardLaneContract.md)
- [PracticeForceOneWorkflowUserGuide.md](PracticeForceOneWorkflowUserGuide.md)

## Purpose

Kanban is the PracticeForceOne daily operating command center. It is not a generic task list and it is not a manually maintained sticky-note board.

A Kanban card is a view of source-record state. Staff move work by taking the real workflow action on the appointment, portal registration, check-in packet, patient chart, encounter, clinical task, claim, denial, A/R item, or patient-balance record.

## Source-Record Model

Cards may be derived from:

- Appointments.
- Portal registrations.
- Portal users.
- Portal check-in packets.
- Dynamic Forms.
- Patient Chart review state.
- Encounters.
- Clinical follow-up tasks.
- Charge review work.
- Claims.
- Payer response work.
- Denials and appeals.
- A/R follow-up.
- Patient balances.

Cards carry the source identity needed to return to the exact work:

- Source type.
- Source ID.
- Patient ID.
- Appointment ID where applicable.
- Encounter ID where applicable.
- Clinical task ID where applicable.
- Portal user ID where applicable.
- Form ID where applicable.
- Claim or billing context where applicable.
- Practice ID.
- Business date.
- Owner role.
- Blockers.
- Next action.

## Current Lane Set

| Lane | Primary Owner | Source Records | Primary Next Actions |
| --- | --- | --- | --- |
| Patient Needs Appointment | Front desk | Explicit scheduling requests, portal appointment requests, unscheduled follow-up work | Schedule or modify appointment |
| Patient Scheduled | Front desk | Scheduled appointments on the selected business date | Mark Patient Arrived, Modify Appointment, start check-in context |
| Needs Pre-Check-In | Front desk | Scheduled appointments missing check-in packet | Open check-in, review packet, modify appointment |
| Review Registration | Front desk | Portal registrations or establishment requests needing staff review | Review Registration, Open Portal Users, create/link chart |
| Patient Arrived | Front desk | Arrived appointments not yet fully checked in | Check in, verify insurance, undo arrival |
| Insurance Exception | Front desk/billing | Insurance, eligibility, payer, subscriber, or verification blockers | Verify insurance, edit insurance, resolve blocker |
| Ready For Rooming | Clinical | Checked-in patients ready for intake | Send to room, start intake |
| Rooming / Intake In Progress | Clinical | Intake in progress | Complete intake, open chart, undo intake |
| Ready For Provider | Provider | Intake complete and provider-ready | Open provider encounter |
| Provider Encounter In Progress | Provider | Encounter draft or active documentation | Continue encounter, mark ready to sign |
| Clinical Follow-Up | Clinical | Clinical tasks, order/result follow-up, procedure readiness, care-plan-lite work | Open chart, complete/cancel task |
| Provider Documentation Incomplete | Provider | Encounters needing more documentation | Open encounter, finish documentation |
| Ready To Sign Encounter | Provider | Encounters ready for signature | Open Encounter, sign |
| Ready For Coding | Coding | Signed documentation needing coding | Open Charge Review |
| Ready To Claim | Billing | Approved charges ready for claim creation | Create or review claim |
| Ready To Submit | Billing | Clean claims awaiting submission | Submit claim or open claim review |
| Payer Response | Billing | Submitted claims awaiting or holding payer response | Open claim/EDI context |
| Denial / Appeal Needed | Denial team | Denied claims and appealable payer issues | Open denial or appeal work |
| A/R Follow-Up | Billing | Outstanding balances needing follow-up | Open A/R context |
| Patient Balance Needed | Front desk/billing | Patient responsibility requiring statement/payment work | Open patient balance context |

## Right-Pane Actions

The right pane shows source-aware actions. Available actions vary by lane and source record.

Current action set includes:

- Open Chart.
- Open Portal Users.
- Review Registration.
- Modify Appointment.
- Patient Arrived.
- Verify Insurance.
- Check In.
- Undo arrival.
- Undo check-in.
- Undo intake.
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

The right pane should say remove this card, not remove this board.

## State Rules

- Creating an appointment places the patient in Patient Scheduled; it does not imply arrival, check-in, rooming, provider readiness, or ready-to-sign state.
- Save Appointment Changes preserves workflow state unless a staff action explicitly changes that state.
- Rescheduling from Kanban returns to the correct board date and lane.
- Portal registration review remains active until staff creates or links the chart.
- Email verification alone does not finish registration review.
- Portal check-in review surfaces Medicare, primary insurance, secondary insurance, card images, medication evidence, allergy evidence, and submitted forms.
- Portal-submitted check-in does not create duplicate Kanban cards.
- Open Portal Users and Schedule/Modify Appointment actions are de-duplicated.
- Review Registration cards show Patient Arrived only when linked to an appointment.
- Review Registration cards without appointment context should guide staff to Modify Appointment or create/link appointment context first.
- Patient Arrived from Review Registration moves and focuses the card to Patient Arrived after the linked appointment is updated.
- Review Registration and Ready To Sign Encounter should not both be active for the same source record.
- Ready To Sign Encounter cards include Open Encounter.
- Clinical Follow-Up cards are suppressed after completion or cancellation.
- Denial, A/R, payer response, claim, and patient balance cards route to the relevant RCM worklist with source context.

## Views And Controls

Current Kanban controls include:

- All Work.
- My Work.
- Team Queue.
- Unassigned.
- Assigned To.
- Owner-role filtering.
- Lane filtering.
- Search.
- Board date.
- Blocked summaries.
- Exact focus by appointment ID.
- Exact focus by encounter ID.
- Exact focus by clinical task ID.
- Exact focus by portal user ID.
- Exact focus by form ID.
- Exact focus by source ID.
- Exact focus by lane and business date.

Blocked owner summaries are derived from the same board cards. They do not create a separate reporting truth.

## Training Notes

Teach staff to trust the lane as the current state of the source record, then use the right-pane action to do the next step.

Do not teach manual card dragging as the workflow. If the lane is wrong, fix the source record or the state transition rule.

Important training examples:

- A patient can be scheduled without being arrived.
- A Review Registration card can require chart creation/linking before the appointment workflow proceeds.
- A linked Review Registration card can show Patient Arrived.
- An unlinked Review Registration card should lead to Modify Appointment or appointment linking first.
- A check-in packet should not create a duplicate active card.
- A Ready To Sign Encounter card should open the encounter directly.
- A signed encounter should move toward coding and Charge Review.
- Billing work should remain visible through claim, payer response, denial, A/R, and patient-balance states.

## Evidence Boundary

Current non-credentialed static evidence covers the MR2 Kanban source-record contract, lane behavior, duplicate-card prevention, owner dashboard/blocked-work behavior, and release evidence packaging. Credentialed browser/API runtime proof still requires `UAT_PASSWORD`.

---

## Review Epilog -- 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as a reference doc (operating-board model, lane set, right-pane actions, state rules) -- largely evergreen; the source-record model, lane behavior, de-dup rules, and the `UAT_PASSWORD`-gated evidence boundary all still read true against current truth.
- Corrected the stale header: it stamped build `3.1.448+build.1245.b035090b56` deployed 2026-06-05 as "current." De-stamped that, pointed the live build at `GET /api/health` (most recent verified live prod ~2048), noted the spine was verified live on build 1978 per the Journey Verification doc, and refreshed Review/Last-updated to 2026-06-23.
- FLAG for founder: this guide's "Current Lane Set" table lists 20 lanes with operating-board names (e.g. "Patient Needs Appointment", "Provider Encounter In Progress"), while the canonical [PracticeForceOneKanbanJourneyVerification.md](PracticeForceOneKanbanJourneyVerification.md) and [PracticeForceOneMR2DayBoardLaneContract.md](PracticeForceOneMR2DayBoardLaneContract.md) describe 22 board lanes with slightly different state-id names (e.g. "Patient Needs Scheduling"). Left the lane table as-is (substantive content, not a fabrication-safe edit); the naming/granularity split should be reconciled by the founder/board owner.
