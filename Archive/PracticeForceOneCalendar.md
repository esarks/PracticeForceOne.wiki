# PracticeForceOne Calendar

Review date: 2026-06-23
Last updated: 2026-06-23

Status: Current Calendar and provider-availability guide for delivered PracticeForceOne functionality. MR2-MR6 are delivered (MR6 delivered 2026-06-22); MR7 is the active backlog. Calendar provider-field/UX work continues under MR7 (see [PracticeForceOneMR7Table.md](PracticeForceOneMR7Table.md), e.g. M7-5).

Related documents:

- [PracticeForceOneFullFeatures.md](PracticeForceOneFullFeatures.md)
- [PracticeForceOneKanban.md](PracticeForceOneKanban.md)
- [PracticeForceOneWorkflowUserGuide.md](PracticeForceOneWorkflowUserGuide.md)

## Purpose

Calendar is the appointment and provider-availability control plane for PracticeForceOne. It owns safe appointment placement, provider openings, appointment modification, and schedule context. It connects to Patient Chart, Portal Users, Kanban, Encounter, eligibility, authorization, and RCM readiness, but it does not own those workflow states.

## Core Calendar Capabilities

Current Calendar capabilities include:

- Provider availability.
- Full-day 15-minute slots.
- Provider openings.
- Appointment creation.
- Appointment modification.
- Save Appointment Changes.
- Appointment duration support.
- Provider/date context.
- Patient context from Patient Chart, Portal Users, and Kanban.
- Visit type, location, room/resource context where available.
- Conflict warnings.
- Resource/block awareness where configured.
- Calendar-to-Kanban return focus.
- Calendar-to-Encounter context where available.
- Provider Calendar day editor.
- Availability Templates for reusable weekly patterns.
- Practice-scoped availability and appointment data.

## Scheduling Rules

Scheduling is state-safe:

- Creating an appointment places the patient in Patient Scheduled.
- Creating an appointment does not mark the patient arrived.
- Creating an appointment does not check the patient in.
- Creating an appointment does not move the patient to Ready For Rooming.
- Creating an appointment does not make the provider encounter ready.
- Modifying an appointment preserves workflow state unless staff explicitly performs a workflow action.
- Rescheduling from Kanban returns to the correct board date and lane.
- If appointment context is missing, staff should use Modify Appointment or create/link appointment context before arrival workflow.

## Provider Availability

Provider availability supports day-specific and reusable schedule setup.

Current behavior:

- Provider Calendar edits concrete provider/date availability.
- Availability Templates define reusable weekly Sun-Sat patterns.
- Templates are practice-scoped.
- Templates can be applied to provider/week targets.
- Applied templates create concrete provider availability rows that can then be edited.
- Available slots should support full-day inspection, not only a narrow visible window.
- Provider openings shown in the appointment pane should use the same source as the calendar grid.

## Appointment Context

Appointments may carry:

- Patient.
- Provider.
- Practice.
- Date.
- Start time.
- Duration.
- Visit reason.
- Visit type.
- Location.
- Room/resource.
- Source page.
- Appointment ID.
- Workflow context.

Calendar handoffs should use exact appointment context whenever possible. Placeholder values such as undefined patient names or missing patient context are defects.

## Kanban Handoff

Kanban owns the daily operating view after scheduling.

Expected handoffs:

1. Staff creates or modifies an appointment.
2. Calendar saves the appointment.
3. Staff returns to Kanban with date, patient, practice, and appointment context.
4. Kanban focuses the correct card and lane.
5. The card remains in Patient Scheduled until staff marks Patient Arrived.

Calendar should not create duplicate Kanban cards for the same appointment. Kanban cards should derive from the appointment source record.

## Portal And Registration Context

Calendar interacts with portal work through staff review:

- Portal registration may create Review Registration work before an appointment exists.
- Staff can create or modify appointment context from a Review Registration card.
- A Review Registration card without appointment context should guide staff to scheduling or linking, not arrival.
- Portal check-in should be appointment-specific where possible.
- Kiosk/iPad check-in codes are tied to appointment context.

## Patient Chart Context

Patient Chart can link staff into Calendar with patient and practice context.

Expected behavior:

- Open Calendar from Patient Chart for the selected patient.
- Preserve patient name and patient ID.
- Preserve provider/date context when available.
- Return from scheduling to the correct Kanban or chart workflow when needed.

## Encounter Context

Calendar can hand context to the encounter workflow when the appointment and encounter relationship exists.

Rules:

- Opening an encounter from Calendar should preserve patient, appointment, provider, and practice context.
- Scheduling alone does not create a completed encounter.
- Provider documentation state is managed by Encounter and Kanban, not Calendar.

## Staff Training

Teach staff:

1. Calendar schedules the patient.
2. Kanban tells the team what to do next.
3. Patient Scheduled means the appointment exists but the patient has not arrived.
4. Save Appointment Changes edits the appointment without changing arrival/rooming/provider state.
5. Provider openings and the calendar grid should agree.
6. If a patient is in Review Registration and no appointment is linked, fix appointment context first.

## Common Defects To Watch

- Patient not defined in Calendar handoff.
- Appointment save moving the patient directly to Ready For Rooming.
- Reschedule bypassing Patient Arrived.
- Provider openings disagreeing with visible calendar slots.
- Calendar showing only a partial day when the full day should be available.
- Duplicate Schedule or Modify Appointment actions in Kanban.
- Calendar creating duplicate Kanban work for one source appointment.

## Evidence Boundary

Current non-credentialed evidence covers scheduling/provider-calendar behavior, provider openings, appointment terminology, Kanban handoff, and state-safe appointment modification. Credentialed browser/API UAT still requires `UAT_PASSWORD`.

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as a reference doc (Calendar feature + provider-availability guide). Body content (capabilities, state-safe scheduling rules, Kanban/Portal/Chart/Encounter handoffs, defect list) is evergreen and consistent with current Calendar behavior; cross-checked against PracticeForceOneMR7Table.md (M7-5 Provider field UX is still active MR7 work, confirming Calendar is a live, evolving surface).
- Corrected drift: refreshed the stale "delivered up to and including MR2" status line to reflect that MR2-MR6 are delivered (MR6 delivered 2026-06-22) and MR7 is the active backlog, with a pointer to MR7Table; bumped Review date / Last updated from 2026-06-05 to 2026-06-23.
- Doc already used relative markdown links (no [[wikilinks]]) and cites no build numbers, so no link/build corrections were needed. Nothing flagged for the founder.
