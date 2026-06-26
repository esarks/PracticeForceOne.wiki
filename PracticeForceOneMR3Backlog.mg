# PracticeForceOne MR3 Backlog

**Owner:** Agent4  
**Created:** 2026-06-07  
**Purpose:** Hold follow-up ideas, edge cases, and cleanup items to revisit after the approved MR3 task table is complete.

This file is not the active MR3 build ledger. Active scope, approval, wave ownership, and validation remain in:

- [PracticeForceOneMR3.md](PracticeForceOneMR3.md)
- [PracticeForceOneMR3Table.md](PracticeForceOneMR3Table.md)
- [PracticeForceOneMR3Plan.md](PracticeForceOneMR3Plan.md)

Use this backlog for "remember to come back to this" items that should not derail the current MR3 task sequence.

---

## Kanban Rules And Invariants

- **No duplicate cards for the same source work.** After MR3 is complete, audit Kanban globally for duplicate patient, appointment, portal registration, denial, A/R, encounter, and scheduling-request cards. The board should compute one active card per actionable source state unless there is a clear separate source record.
- **Every card must have a real owner workflow.** A Kanban action should open the exact item that requires work, not a generic list. Continue auditing Review Registration, Work Denial, Work A/R, Clinical Follow-Up, Patient Needs Appointment, and Chart Review paths.
- **Movement rules need a full domain pass.** The no-drag/drop rule is correct, but every lane should still have a clear forward, backward/source-return, and remove path backed by the owning record.
- **Return-to-Kanban focus should be deterministic.** After work is completed in Calendar, Patient Chart, Portal Users, Denials, A/R, Claims, or Encounter, returning to Kanban should focus the exact resulting card or explain why no card remains.
- **Kanban state should be sticky per user.** When a user leaves Kanban and later returns, restore that user's prior board state, including practice, business date, role/view filter, assignment filter, horizon, lane search, card selection/detail panel, and scroll position where safe. Do not let one user's saved board state affect another user.
- **Ready For Provider save should return to Kanban cleanly.** After a user clicks Save & Ready for Provider from the encounter screen, the workflow should jump back to Kanban and show the card in `Ready For Provider`, not leave the user stranded on the encounter screen with the card still appearing as `Intake In Progress`.
- **Ready For Provider should not vanish into a stale hidden state.** If the card disappears immediately after clicking Ready for Provider and then reappears after a Kanban reload, Kanban is probably writing or honoring a stale hide/delete marker instead of persisting the lane transition correctly.
- **Coding should not create duplicate encounter cards.** When a user is coding an encounter and returns to Kanban, the encounter should remain represented by one active card only. If two cards appear after the coding handoff, the board is duplicating the same source work instead of preserving a single canonical encounter card.

## Portal And Intake Polish

- **New-patient intake should never imply an existing chart registration.** Copy and labels must stay prospective until staff activates or links the patient record.
- **Reuse already captured card photos.** If insurance or ID card photos are already on file, portal check-in should show and reuse them, asking for replacement only when the card changed or the image is unreadable.
- **Full Check-In should keep reducing duplicate typing.** Continue expanding known-data prefill for legal name, date of birth, phone, email, address, insurance, medications, allergies, emergency contacts, and responsible party where the source is trustworthy.
- **Insurance review should carry appointment context when available.** If the user came from a scheduled appointment or chart context, the insurance work surface should show the provider name and appointment time when that context can be accommodated instead of forcing the user back to a generic insurance view.
- **Portal review cards need exact review opening.** Review Registration from Kanban should open the submitted packet or portal user requiring review, not the full portal user list.

## Denial And A/R Workflow

- **Denial Management remains the full denial-resolution owner.** Kanban can quick-close or create a missing denial record, but appeals, action history, assignment, bulk work, and full resolution should stay in Denial Management.
- **A/R Follow-Up should land on exact claim work.** Kanban A/R actions should continue to open a focused claim work item with balance, payer, aging, recommended action, existing notes, status inquiry, note, and return-to-Kanban actions.
- **Denial and A/R completion should remove or reroute cards without stale leftovers.** After payment, write-off, denial resolution, appeal, or claim status change, Kanban should not keep stale denial/A/R cards alive.

## Charge Review And Coding

- **Encounter charge review needs diagnosis codes attached before review.** The charge review workflow should carry diagnosis codes from the encounter so the reviewer is not forced to re-enter them or guess at coding context.
- **Charge review approval needs idempotency.** If a reviewer clicks Approve twice, the encounter workflow should not create or expose duplicate Kanban cards. The approve action needs to be safe against double-submit and should leave only one canonical card in the correct lane.

## Dashboard And Event Evidence

- **No-lost-work monitor should become a hard audit.** After MR3, verify every actionable source record has a dashboard/Kanban representation or an explicit reason it does not.
- **Event Dashboard should distinguish operational events from demo seed events.** Seeded staging data should remain useful for demos but easy to purge and visually distinguish from real workflow evidence.
- **Counters need role-based validation.** Confirm resettable counters, baselines, and widget visibility behave correctly for front desk, clinical, provider, billing, denial, supervisor, and owner roles.

## Autopilot Follow-Up

- **Autopilot should never bypass a hard stop.** Re-audit scheduling, arrival, check-in, denial, A/R, and post-visit playbooks for missing authorization, resource block, eligibility, signed-note, and audit boundaries.
- **Undo/revert semantics need product-wide language.** Distinguish unsaved form undo, source-record revert, correction/addendum, and workflow source-return so users do not expect unsafe rollback.
- **Batch automation needs failure isolation.** When batch actions arrive, each item should preview, execute, log, fail, and retry independently.

## External And Gated Work

- **Production integrations need separate gated plans.** Surescripts/eRx, EPCS, PDMP, labs, Direct/fax, texting, payments, clearinghouse, payer eligibility, and certification work should each have dependency, credential, legal, and cost checklists before real clinic use.
- **Credentialed runtime UAT remains separate from static proof.** Keep documenting which MR3 items are statically validated versus credentialed-runtime validated.

## Documentation Cleanup

- **MR3 validation text should stay scenario-specific.** Avoid generic validation language. Each row should say what to seed, what screen to use, what action to perform, and what evidence proves success.
- **Keep the backlog out of the active task table.** Promote a backlog item back into [PracticeForceOneMR3Table.md](PracticeForceOneMR3Table.md) only when it becomes an approved MR3 task or post-MR3 release task.
