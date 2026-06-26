# PracticeForceOne Clinical Build Plan

Review date: 2026-06-05
Last updated: 2026-06-05
Status as of 2026-06-23: HISTORICAL SNAPSHOT. This page captures the build plan as it stood at the MR2 boundary. Since then MR2, MR3, MR4, MR5 have all been delivered, MR6 was DELIVERED 2026-06-22, and MR7 is the active backlog (see [PracticeForceOneMR7Table](<PracticeForceOneMR7Table.md>)). Read the tables below as a retrospective record of the MR2 state, not as the current release frontier.

## Purpose

This page is the build plan for PracticeForceOne clinical and ambulatory operations as delivered up to and including MR2. It summarizes what was implemented at that boundary, what was validated by static evidence, and what remained outside the MR2 boundary. (Subsequent releases MR3-MR6 have shipped and MR7 is active; this page is retained as the MR2-era record.)

This page is not a competitor comparison and does not define the release by another product. Comparison and market-reference material belongs in the comparison documents.

## Current Build Position

PracticeForceOne now combines the original RCM platform with a working ambulatory clinical layer:

| Area | Current build state through MR2 |
| --- | --- |
| Patient access | Portal registration, portal user creation, check-in, Medicare capture, primary and secondary insurance intake, card image upload, medication intake, allergy intake, and staff review queues |
| Front desk | Calendar, appointment creation and modification, provider openings, resource context, waitlist/resource warnings in the calendar workstream, and Kanban handoffs |
| Kanban command center | State-driven day board spanning registration review, scheduled patients, arrival, rooming, provider encounter, ready-to-sign encounter, charge review, billing, blocked work, and clinical follow-up |
| Patient Chart | Patient summary, portal forms/evidence review, insurance editing, medications, allergies, clinical follow-up items, portal packet review, and return-to-Kanban context |
| Encounter | Appointment-linked encounter workspace, portal-form import into encounter note context, draft/save/sign behavior, signed-note handoff to charge review, and state-aware Kanban return |
| Medication reconciliation | Portal, chart, and check-in medication entry use dynamic search and staged review language; medication rows can be reviewed and reconciled as chart context |
| Insurance coordination | Medicare section can seed primary insurance, plan type and payer capture are supported, card evidence is stored and recalled for staff review, and portal evidence moves into the EHR workflow |
| Clinical follow-up | Care-plan-lite task creation, Kanban clinical follow-up cards, and task resolution are implemented through the `clinical_tasks` backend |
| Charge review | Signed encounter flows into charge review, CPT/HCPCS description search is supported, and charge approval continues into the existing claim lifecycle |
| RCM | Eligibility, claims, denials, payments, statements, ERA/payment workflows, mock payer, and dashboards remain the mature foundation underneath the new clinical layer |
| Admin and evidence | Multi-practice onboarding contract, help coverage, UAT catalog, MR2 static suite, release evidence export, and wiki/training materials are maintained as release evidence |

## Build Workstreams

| Workstream | Delivered through MR2 | Next validation or depth |
| --- | --- | --- |
| Portal registration and check-in | Portal packets create portal users and staff review work; images are expected to persist as EHR evidence; medication and insurance intake are staged for review | Credentialed browser/API UAT for full portal-to-Kanban-to-chart proof |
| Registration review | Review Registration cards and right-pane actions guide staff through converting portal intake into clinic workflow | Continue checking invalid duplicate-card states and appointment-link edge cases |
| Scheduling and arrival | Calendar creates/modifies appointments and links work into Kanban | Confirm arrival action moves the exact card to Patient Arrived and focuses the lane |
| Kanban workflow | Board cards are state-driven and right-pane actions reflect lane-specific work | Runtime UAT for every right-pane action from registration through billing |
| Patient Chart | Portal evidence, insurance, medication, allergy, and form-review surfaces are integrated | Continue hardening edit/save flows and duplicate evidence display rules |
| Encounter | Encounter can be opened from Kanban and returned to the board; signing creates billing work | Continue improving save-before-return guards and patient/appointment context preservation |
| Clinical follow-up | Staff can create and resolve care-plan-lite follow-up tasks | Runtime UAT for task creation, Kanban card display, and resolution |
| Charge review | CPT/HCPCS search by description and multi-result selection supports coding workflow | Seed CPT/HCPCS reference data in staging and prove dynamic multi-match search |
| RCM handoff | Existing claims, denials, payment, statements, ERA, and reporting workflows complete the chart-to-cash path | End-to-end credentialed UAT from encounter completion through billing |
| Help and training | Role-based training, MR2 use cases, and product feature docs are present | Keep user-facing docs synchronized with live workflow behavior |

## State Rules

The clinical build depends on strict state ownership:

1. A portal registration packet belongs in Review Registration until staff accepts or resolves it.
2. A patient should not have simultaneous cards in incompatible states for the same visit workflow.
3. Check-in submission should update the existing appointment or workflow card, not create duplicate Kanban cards.
4. Arrival must move the card to Patient Arrived and focus that lane.
5. Rooming, provider encounter, ready-to-sign, charge review, and billing lanes must derive from appointment, encounter, and charge state instead of manual labels.
6. Encounter save/sign actions must retain patient, appointment, encounter, provider, and practice context.
7. Portal evidence is staged for clinic review before it becomes trusted chart context.
8. Billing work starts from signed clinical or charge-review state, not from incomplete chart drafts.

## JAC Architecture Constraints

All implementation slices must preserve the JAC architecture:

1. Router changes stay in `ClaimsProcessingRouter.script` using established endpoint patterns.
2. Data access remains tenant-scoped by organization and practice.
3. SQL changes are explicit and minimal; generated model changes must use the JAC build path. (As of 2026-06-23 the standing JAC9 directive goes further: convert ALL expressible raw SQL to generated CRUD; only DDL / health / introspection survive as marked sanctioned exceptions. See [PracticeForceOneJACTable](<PracticeForceOneJACTable.md>).)
4. UI changes stay in the existing static UI modules unless a clear local pattern supports a new file.
5. API handlers use prepared statements and existing auth/JWT helpers.
6. PHI-bearing endpoints require audit coverage and must not leak PHI into logs.
7. Static validators, UAT contracts, and release evidence are updated with each behavior change.

## Remaining MR2 Closure Boundary

The non-credentialed static suite is the current automated baseline. The remaining closure work is credentialed runtime proof:

| Runtime proof | Why it remains |
| --- | --- |
| Portal registration through Review Registration | Requires authenticated portal and clinic browser/API run |
| Portal check-in through Kanban | Requires end-to-end runtime state inspection |
| Patient Chart insurance/evidence save flows | Requires browser save and backend persistence proof |
| Encounter completion and billing handoff | Requires real patient/appointment/encounter context |
| Charge Review CPT/HCPCS search | Requires seeded staging code data and browser proof |
| Clinical follow-up tasks | Requires runtime create/resolve proof |
| Multi-practice onboarding | Requires credentialed admin workflow |

## Evidence Links

- [PracticeForceOneFullFeatures](<PracticeForceOneFullFeatures.md>)
- [PracticeForceOneMRMR2CompleteReleaseContents](<PracticeForceOneMRMR2CompleteReleaseContents.md>)
- [PracticeForceOneMajorRelease2](<PracticeForceOneMajorRelease2.md>)
- [PracticeForceOneMR2UATEvidenceMatrix](<PracticeForceOneMR2UATEvidenceMatrix.md>)
- [PracticeForceOneTraining](<PracticeForceOneTraining.md>)
- [PracticeForceOneMR7Table](<PracticeForceOneMR7Table.md>) (current active backlog)

---

## Review Epilog -- 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Verified this is the MR2-boundary build plan; confirmed against ground truth that MR2-MR5 are historical, MR6 was DELIVERED 2026-06-22, and MR7 is the active backlog. Confirmed all five evidence-link targets plus PracticeForceOneMR7Table.md and PracticeForceOneJACTable.md exist in ArchitectsCompanion.wiki/.
- Reframed the header and Purpose to mark the page as a HISTORICAL MR2-era snapshot (it had stated it was "the current build plan ... up to and including MR2"); added a forward pointer to the MR7 backlog. Left the MR2 tables, State Rules, and closure-boundary content intact as a valid retrospective record.
- Annotated JAC Architecture Constraint #3 with the current JAC9 directive (convert ALL expressible raw SQL to generated CRUD; only DDL/health/introspection are sanctioned exceptions). Converted the Evidence Links from bare wikilinks to relative [Page](<Page.md>) links and added an MR7 backlog link.
- No build numbers are cited in this doc, so none required correction. The original Review/Last-updated dates (2026-06-05) were left as-is since the body is a historical snapshot, not re-verified content; a new dated status line was added at the top instead.
