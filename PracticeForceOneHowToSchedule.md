# PracticeForceOne: How Scheduling Works

Review date: 2026-06-23
Last updated: 2026-06-23

## Current Functionality Review - 2026-06-23 - Scheduling Rules That Matter

Scheduling is a state-safe workflow. Creating or rescheduling an appointment does not mean the patient has arrived, checked in, been roomed, completed intake, or become provider-ready. Those state changes belong to the Calendar/Kanban/Encounter workflow after the appointment exists.

Current rules:

- **Calendar owns appointment placement.** It creates appointments, reschedules appointments, checks eligibility, shows provider openings, and helps select visit type/location/resource.
- **Provider Calendar owns concrete availability.** It edits one provider/date and applies saved templates to provider/week targets.
- **Availability Templates own reusable weekly patterns.** They are practice-level Sun-Sat patterns, not patient appointments.
- **Kanban owns work demand and next action.** Scheduling requests, Review Registration, Patient Scheduled, Patient Arrived, Ready For Rooming, Rooming / Intake In Progress, and Ready For Provider are workflow states, not manual drag targets.
- **Portal submissions are review evidence.** A new-patient registration or check-in packet can create or update staff review work, but it does not directly create provider-ready clinical state.
- **Patient Chart handoff shortcuts (shipped):** Patient Chart exposes **Go to Kanban**, **Chart Reviewed**, and **Portal Forms Reviewed** shortcuts that improve the scheduling/review handoff. (These were a local-pending item back at the build-988 era; they have since deployed.)



Last reviewed: 2026-06-23. The scheduling workflow described here is stable; the specific UI fixes called out in the Common Problems table below were first delivered around build 988-997 (late May 2026) and have shipped to live well past that. Confirm the running build with `GET /api/health` (provenance block) rather than trusting any number frozen on this page.

This page explains how to schedule a patient appointment in PracticeForceOne Clinical and how the related Calendar, Patient Chart, Kanban, Provider Calendar, and Availability Templates screens fit together.

## The Short Version

Scheduling has three parts:

1. **Patient**: the patient must exist in the current Practice.
2. **Provider availability**: the provider must have available slots on the target date.
3. **Appointment**: Calendar creates the appointment against the patient, provider, date/time, visit type, location, and optional room/resource.

The main workflow is:

```text
Availability Template -> Provider Calendar -> Calendar openings -> Appointment

You can start scheduling from several places, but they all end at the Calendar appointment form.

| Start here | Use when | What happens |
| --- | --- | --- |
| **Calendar** | Front desk is booking directly | Pick date/provider/opening, then create the appointment. |
| **Patient Chart** | You are already looking at a patient | Calendar opens with that patient context preloaded. |
| **Kanban - Patient Needs Schedule** | A scheduling request exists | Calendar opens from the request with patient/date context. |
| **Waitlist Match** | A cancellation or opening appears | Use a matching waitlist row to populate the appointment form, then create the appointment. |

## What Each Screen Owns

The screens are intentionally separated:

| Screen | Owns | Does not own |
| --- | --- | --- |
| **Availability Templates** | Generic reusable weekly patterns, such as Standard Clinic Week | A specific provider's actual dated schedule |
| **Provider Calendar** | Applying templates to a provider/week and editing one provider/date | Creating patient appointments |
| **Calendar** | Creating, rescheduling, checking in, and opening encounters for appointments | Authoring reusable availability templates |
| **Patient Chart** | Starting scheduling with the patient already known | Choosing provider openings itself |
| **Kanban** | Capturing explicit scheduling demand and routing it to Calendar | Manually moving appointment cards between workflow lanes |

That separation is the core model. Availability creates possible slots. Calendar turns one slot into an appointment. Kanban tracks workflow demand and state.

## Before You Schedule

Check these first:

- You are logged in.
- The correct **Practice** is selected in the top bar.
- The patient exists under that Practice.
- The target provider has availability for the date.

If the Calendar shows no **Provider Openings**, scheduling is not blocked by the patient. It usually means provider availability has not been applied yet. Go to [Set Up Provider Availability](#set-up-provider-availability).

## Path 1: Schedule Directly From Calendar

Use this as the default front-desk workflow.

1. Open **EHR -> Calendar**.
2. Choose the target week using **Previous**, **Today**, or **Next**.
3. Click the target day in the day strip. The lower calendar expands into provider/time-slot lanes for that day.
4. Click **Week** to return the lower calendar to the weekly appointment blocks.
5. Select a provider in the **Provider** dropdown.
6. In **Provider Openings**, click an available slot.
7. Confirm or edit:
 - Patient
 - Provider
 - Start / End
 - Duration
 - Visit Type
 - Location
 - Room / Resource
 - Reason
8. Review **Schedule Warnings** for provider conflicts or resource capacity.
9. Optional: click **Check Eligibility**.
10. Click **Create Appointment**.

The appointment appears on the Calendar in **Scheduled** status.

What changes after **Create Appointment**:

- A new appointment exists for the selected patient, provider, date, and time.
- The Calendar grid and agenda refresh.
- Kanban can now place the patient in the correct workflow lane based on appointment state.
- If this appointment satisfied a Patient Needs Schedule request, that request should no longer show as active.

## Path 2: Schedule From Patient Chart

Use this when you are already reviewing a patient.

1. Open **Patients**.
2. Open the patient chart.
3. In the appointment history area, click **Schedule Appointment** or **Open Calendar**.
4. Calendar opens with the patient already selected and a patient-context banner.
5. Pick the date, provider, opening, and appointment details.
6. Click **Create Appointment**.

Patient Chart also exposes **Go to Kanban** so staff can jump from the chart to the patient-focused board when scheduling or review work needs to continue there.

This avoids rebuilding patient context manually.

## Path 3: Schedule From Kanban

Use this when the work starts from the workflow board.

1. Open **EHR -> Kanban**.
2. Go to **Patient Needs Schedule**.
3. Use **Search Patients** to find the patient.
4. Click **Needs Scheduling** to create the request card.
5. Select the card and choose a requested date if needed.
6. Click the scheduling action.
7. Calendar opens with patient/request context.
8. Pick a visible **Open slot** block in the large calendar, a **Next Openings** chip, or one of the **Available slots** buttons in the Provider Day middle pane.
9. Calendar fills Provider, Start, and End and confirms the slot was selected.
10. Review the appointment details and click **Create Appointment**.

After the patient has an active future appointment, the request should no longer appear in **Patient Needs Schedule**.

Context should survive the normal detours in this flow. If you open **Provider Calendar** to check or edit availability, apply a template, and return to Calendar, the selected patient, provider, date, and schedule action should still be present instead of forcing a new patient search.

## Path 4: Fill an Opening From the Waitlist

Use this when an opening appears and a patient is already waiting.

1. Open **EHR -> Calendar**.
2. Select the date and provider.
3. Review **Waitlist Match** below the appointment form.
4. Click **Use Slot** next to the matching waitlist row.
5. Review the populated appointment form.
6. Click **Create Appointment**.

To add someone to the waitlist, fill in patient/provider/duration/reason, then click **Add** in the Waitlist Match area.

## Reschedule an Existing Appointment

1. Click the existing appointment card on the Calendar.
2. Pick a new opening or manually change **Start**.
3. Click **Save Reschedule**.

Use **Create Appointment** only for a new appointment. Use **Save Reschedule** to move an existing one.

## Check In and Start the Visit

1. On the Calendar, select the scheduled appointment.
2. Use the appropriate Calendar or Kanban arrival/check-in action.
3. The appointment moves into the checked-in workflow state.
4. Kanban should then show the visit in the correct next lane, usually **Ready For Rooming**.
5. Clinical staff starts rooming/intake from Kanban or Encounter.
6. Only after intake is complete should the visit become **Ready For Provider**.

Kanban reflects that state change automatically in the patient flow lanes.

Workflow state after check-in:

```text
Scheduled -> Arrived -> Checked In -> Ready For Rooming -> Rooming / Intake In Progress -> Ready For Provider -> Encounter -> Signed Note -> Charge Review -> Claim

The user does not manually drag the card through those lanes. The source records drive the lane placement.

## Set Up Provider Availability

Provider openings appear only after availability exists. There are two setup paths.

### Recommended: Weekly Availability Template

Use this for reusable schedules.

1. Open **EHR -> Availability Templates**.
2. Select an existing template or click **New Template**.
3. Build the Sun-Sat pattern using the 15-minute grid.
4. Save the template.
5. Open **EHR -> Provider Calendar**.
6. Select the provider and week.
7. Choose the template in **Apply Availability Template**.
8. Set **Start Sunday** and **Weeks**.
9. Click **Apply Template Range**.
10. Provider Calendar opens Calendar on the first available day in the applied pattern for that provider.

The Calendar should now show **Provider Openings**.

When this setup path was launched from an active scheduling workflow, Calendar should return with that same patient context still loaded.

Why this matters: a standard weekday template applied from a Sunday week start has no Sunday slots. Calendar must land on the first available weekday, not the Sunday range boundary, or it can correctly but confusingly say **No open slots**.

### One-Day Manual Availability

Use this for exceptions or one-off setup.

1. Open **EHR -> Provider Calendar**.
2. Select provider and date.
3. Mark slots available or unavailable.
4. Use the single Provider Calendar action row for **Previous Day**, **Today**, **Next Day**, **Mark All Available**, **Mark All Unavailable**, **Block Lunch**, **Block Day**, **Undo**, **Save Availability**, **Save Weekly Template**, and **Manage Templates**.
5. Click **Save Availability**.
6. Use **Undo** before saving if you clicked the wrong slots.

## Common Problems

| Problem | Likely cause | Fix |
| --- | --- | --- |
| No provider openings | Availability was not applied for that provider/date | Apply a template or save manual availability in Provider Calendar. |
| Template applied but Calendar says no slots | Calendar may be sitting on a non-working day, commonly Sunday for a weekday template | Open Calendar from Provider Calendar after applying the template, choose the first weekday/open day in the availability month, or use **Go to next opening** when Calendar offers it. |
| Slots are visible but clicking seems to do nothing | Calendar must convert backend opening timestamps into browser appointment-form values | Use build #989 or later; clicking an opening should fill Provider, Start, and End before **Create Appointment**. |
| Right-side Calendar buttons appear to do nothing | Browser may be running stale clinical JavaScript from an older Calendar script URL | Use build #990 or later and hard-refresh if the page was already open; Calendar and related clinical pages now share `/ui/practice-ehr.js?v=clinical-990`. |
| Scheduling from Kanban hides today's openings | A prefilled provider context can hide other providers' open slots | Use build #991 or later; Kanban schedule context loads all provider openings unless the Calendar provider filter is explicitly set. |
| Provider Day openings are hard to see | Older builds rendered openings as pale availability bands | Use build #991 or later; week view and Provider Day now render stronger green **Open slot** blocks with click-to-schedule text. |
| Middle Provider Day pane does not feel selectable | Aggregated availability bands look like display-only calendar blocks | Use `clinical-997` or later; each provider lane now has an **Available slots** picker with individual time buttons. Click a time button to fill Provider, Start, and End. |
| Patient context disappears after opening Provider Calendar or Templates | Older builds only carried one-off URL parameters and did not persist the scheduling handoff across page hops | Use build `clinical-996` or later; Calendar, Provider Calendar, and Availability Templates now share a short-lived scheduling context and return with patient/provider/date intact. |
| Patient missing | Wrong Practice or patient not registered | Switch Practice or create the patient first. |
| Provider conflict warning | Provider already has an overlapping appointment | Choose a different slot. |
| Resource capacity warning | Room/resource is full at that time | Pick another resource or time. |
| Eligibility has no result | Patient may not have insurance on file | Add coverage in the patient record before checking eligibility. |
| Kanban request does not disappear | Patient may not have a future active appointment in the current horizon | Confirm the appointment date/status and refresh Kanban. |

## Related Pages

- [PracticeForceOneCalendar.md](PracticeForceOneCalendar.md)
- [PracticeForceOneKanban.md](PracticeForceOneKanban.md)
- [PracticeForceOnePracticeEHR.md](PracticeForceOnePracticeEHR.md)
- [PracticeForceOneEHR.md](PracticeForceOneEHR.md)

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as a reference how-to. Verified the core scheduling workflow (Calendar / Provider Calendar / Availability Templates / Kanban ownership model and the four scheduling paths) against the live UI source under jac2024/app/com/claimsprocessing/ui; it remains accurate and was left intact.
- Corrected stale "live build" framing: the page had frozen `3.1.448+build.988` (2026-06-05) as the live build. Live prod is now far ahead (~2048 per /api/health). Refreshed the header/review dates to 2026-06-23 and replaced the frozen build stamp with a "confirm via GET /api/health" instruction.
- Corrected the "post-1198 local pending" notes: the Patient Chart **Go to Kanban**, **Chart Reviewed**, and **Portal Forms Reviewed** shortcuts are no longer pending — they are present in patient-chart.js / practice-ehr.js and have shipped. Reworded the two "after deploy / after deployment of the post-1198 update" sentences to past-tense delivered.
- Left the Common Problems "Use build #989/990/991/clinical-996/997 or later" rows as-is: these are historical minimum-build remediation notes, not live-build claims, and remain valid as written. Note the manual `?v=clinical-NNNN` cache-buster scheme they reference has since been superseded by a hashed token (`practice-ehr.js?v=<hash>`); flagged here rather than rewriting the historical troubleshooting guidance.
