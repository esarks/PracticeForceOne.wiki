# PracticeForceOne UX Overhaul

Review date: 2026-06-05
Last updated: 2026-06-05
Truth-pass reviewed: 2026-06-23 (see Review Epilog; build snapshots below are historical)

## Purpose

PracticeForceOne is becoming more than a claims tool. It is now an integrated ambulatory EHR, RCM command center, AI-assisted workflow system, and PracticeForceOne clinical platform. The user experience needs to make that power feel inevitable: calm, fast, coherent, clinically trustworthy, financially precise, and easy to operate every day.

This document defines a UX overhaul plan for the current web app. It focuses on how the site should look, how menus should behave, how workflows should feel, and how to turn the current collection of capable pages into a world-class operational system.

## Current Baseline

Note (2026-06-23): the build references throughout this document (e.g. `3.1.448+build.889`..`#970`) are historical implementation-journal entries from the 2026-05-20..2026-05-22 UX-overhaul push and are retained as a retrospective record. Live prod has since advanced well past them (MR6 delivered at ~build 1953 on 2026-06-22; MR7 is the active backlog, with live build ~2048 as of 2026-06-23). Confirm the live build via `GET /api/health` rather than the snapshots below.

As of the UX-overhaul snapshot at build `3.1.448+build.897.cf68b66cd`, the app had strong functional breadth:

- Core RCM: claims, claim review, authorizations, eligibility, EDI, remittance, payments, secondary billing, A/R follow-up, denials, appeals, reports.
- PracticeForceOne clinical foundation: calendar, encounters, charge review, CPT/HCPCS and ICD-10 coding lookup, vitals, patient chart summary, problems, allergies, medications, note versions, amendments, visit-to-claim loop.
- AI surfaces: AI Features, billing-risk copilot, denial/coding/risk automation, AI configuration.
- Admin/support surfaces: organizations, users, clearinghouse, staging data, Testing Console, runtime log, audit log, settings.
- Shared zone-based sidebar, command palette, collapsible behavior, mobile drawer behavior, and explicit EHR workspace entry.

The current UI now has the first coherent shell and the first professional scheduling surface. The remaining overhaul goal is to make every high-value workflow feel like one product with one mental model, not just connected pages.

## Progress Snapshot

| Area | Status | Evidence | Remaining UX work |
| --- | --- | --- | --- |
| Shell IA / navigation | Deployed first pass | UX-01 shipped in app commits `217b81678` and `00e8bad4e`; sidebar persistence shipped in `b7ebfe1a5`; live through #892 | Continue route cleanup, topbar consolidation, screenshot evidence, and role-specific defaults |
| Command palette | Deployed first pass | UX-02 shipped in app commit `ff96bdecf`; live through #892 | Add encounter/MRN jump, richer keyboard affordances, and command audit/telemetry later |
| PracticeForceOne clinical readability | Deployed first pass; chart workspace built | WP-06 shipped in app commit `9fcae02f3`; encounter signed-state follow-up shipped in `b7ebfe1a5`; Patient Chart workspace built in `48ee28a68`; readability check 24/24 PASS | Deploy/browser-smoke Patient Chart page, Encounter Workspace redesign, Charge Review cockpit |
| Calendar grid | Deployed first pass plus provider openings/readiness/availability editing/templates/duration/resource context | UX-04 shipped in app commit `68be9b928`; duplicate visible date header removed in `92dd9fc1d`; provider openings shipped in `c948fe7b0`; provider lanes, availability bands, selected-day navigation, conflict/load signals live through #906; usage-date and readiness chips live through #907; Provider Calendar availability editor live through #908; weekly template save live through #909; abstract Sun-Sat template save/apply live through #910; workflow mock seed live through #911; CAL-16 generic weekly template row controls, UAT, week summary/bulk tools, Apply target context, and range painter live through #926; appointment duration quick-picks live through #927; visit-type/location/resource context and same-resource conflict warnings live through #932; Resource Load rows live through #941; resource capacity status/warnings live through #942 | Next: run template-grid UAT with credentials, then Seed All/browser-smoke, formal resource calendar UAT, drag/drop reschedule smoke, status quick actions, waitlist signals, and authorization indicators |
| R1 PracticeForceOne clinical runtime/UAT | Green baseline | Consolidated PF UAT remains 8 PASS / 0 pending / 0 FAIL; UAT catalog 123/123/123 green locally; #897 health healthy; deployed `/ui/uat-tests.js` includes 123 scenario ids and `uat-practice-ehr-provider-openings-001` | Browser UAT execution still needs `UAT_PASSWORD` |
| Audit Log / Runtime Log | Runtime/Audit support console in progress | Audit filters/export/detail fixed in app commit `9be2fd4b7`; Agent4 app commit `acd531ac2` fixes the Runtime Log right-pane Audit Trail table layout and adds `tests/ui/verify-runtime-log-layout-static.mjs` | Continue toward a Splunk-like Runtime Log and decide whether standalone Audit Log stays as compliance-grade ledger or folds into Runtime Log |
| Patient Chart | Modal deployed; full workspace built; appointment links local | EHR seed and modal Chart tab shipped in app commits `77a2fafd8` and `b0ccb0ac3`; full `/ui/patient-chart.html` workspace built in `48ee28a68`; Agent1 local slice adds reverse-date appointments plus Schedule Appointment/Open Calendar links from Patients and Patient Chart | Deploy/browser-smoke appointment links, then add edit/add clinical list flows, orders/results tabs, and claim/authorization timeline events |
| Testing Console / staging safety | Deployed correction; layout fix pushed | App commit `8dd03c6f6` restores `/ui/testing.html` as a dedicated Testing Console instead of redirecting to Staging Data Management; live in #895 with no meta refresh, no `location.replace`, and UAT runner controls present. App commit `ee142d42b` fixes the screenshot-reported UAT table collapse by giving the Tests table a 1360px fixed layout, readable Category/Expected/Result/Actions columns, and a horizontal scroll container; static guard `tests/ui/verify-uat-table-layout-static.mjs` passes. | Deploy `ee142d42b` after the active deploy lock clears, then browser smoke with credentials and clearer handoff from Testing Console to Staging Data seed workflows |
| CPT/ICD-10 coding search | Deployed first pass with clinical lookup | Agent2 added authenticated `/api/reference/coding-search`, CPT/HCPCS and ICD-10 tables, staging seed/import support, and a coding search workbench on Reference Codes; live in #897 with demo CPT/ICD rows. App commit `e31ca7c48` wires lookup into Encounter diagnoses and Charge Review CPT/HCPCS rows and is live through #902. | Seed full ICD-10 from CMS/CDC, import licensed CPT data, then wire coding lookup into patient problems and AI coding review |
| Partner/support UX foundation | Static skeleton started | App commit `5a2ad1dfd` adds partner event DDL/sample/static gate; static validator 51/51 PASS | Runtime bootstrap/API and partner event log support screen |

## UX North Star

PracticeForceOne should feel like an expert operations cockpit for a small medical practice:

- Providers should know what patient, visit, note state, and next clinical action they are in at all times.
- Billers should know what is blocking cash, what can be safely submitted, and what needs human review.
- Front desk should see the day as a flow: scheduled, arrived, roomed, provider, checkout, claim-ready.
- Administrators should see system health, automation evidence, configuration, and audit without needing developer help.
- AI should feel like an accountable assistant inside the workflow, not a separate chat novelty.

The product should be dense but not chaotic. It should prioritize scanning, repeated action, and rapid drill-down over decorative space.

## Design Principles

### 1. Workflow First, Page Second

Pages are implementation details. Users think in workflows:

- Schedule patient.
- Check patient in.
- Chart encounter.
- Sign note.
- Review charges.
- Create claim.
- Scrub and submit.
- Post payment.
- Work denial.
- Appeal or collect.

The UI should expose those chains directly with persistent workflow state, next actions, and cross-links.

### 2. One Patient, One Timeline

The patient chart should be the clinical and financial source of truth. Every major event should appear in a timeline:

- Appointments.
- Encounters.
- Notes and amendments.
- Vitals.
- Problems, allergies, medications.
- Eligibility checks.
- Authorizations.
- Charges.
- Claims.
- EDI acknowledgements.
- Payments.
- Denials and appeals.
- Patient statements.
- Portal actions later.

This is the primary differentiator over disconnected workflow tools: chart-to-cash traceability.

### 3. Calm Density

The app should support a high volume of operational data without feeling cramped. Use:

- Clear section hierarchy.
- Consistent spacing and table density.
- Sticky action bars where appropriate.
- Strong status chips.
- Small but readable typography.
- No oversized hero-style content inside operational tools.
- Minimal visual ornament.

### 4. Navigation By Role And Job

The current sidebar is comprehensive but long. A world-class system should offer role-based task entry, not a flat inventory. The sidebar should guide users toward their daily work and keep deeper tools available without crowding the first view.

### 5. AI With Evidence

AI recommendations must show:

- What it found.
- Why it matters.
- What record it came from.
- What action is safe.
- What requires human approval.

AI output should land as workflow-ready cards, tables, flags, or draft actions rather than long prose.

### 6. Every Screen Has A Primary Job

Each page should answer:

- What is the user here to decide or do
- What is the next most likely action
- What status blocks progress
- What evidence supports the action
- Where does the user go next

If a screen has no clear primary job, split it, refocus it, or make it a support/admin screen.

## Information Architecture

### Recommended Top-Level Navigation

Replace the current long sidebar categories with role/task zones:

1. Today
2. Clinical
3. Revenue
4. Worklists
5. Patients
6. Reports
7. Admin
8. System

#### Today

Purpose: one landing surface for daily operations.

Contains:

- Today Dashboard.
- Schedule.
- Check-in queue.
- Provider work queue.
- Charge review queue.
- Claims ready/blocked.
- Denials due.
- AI risk alerts.

#### Clinical

Purpose: EHR work.

Contains:

- Calendar.
- Encounters.
- Patient Chart.
- Clinical Lists.
- Charge Review.
- Documents.
- Future: orders/results, eRx, templates, portal intake.

#### Revenue

Purpose: chart-to-cash and traditional RCM.

Contains:

- Claims.
- Claim Review.
- Eligibility.
- Authorizations.
- EDI.
- Remittance.
- Payments.
- Statements.
- A/R Follow-up.
- Secondary Billing.

#### Worklists

Purpose: all tasks needing human action.

Contains:

- Unified Worklist.
- Denials.
- Appeals.
- Medical Evidence.
- Eligibility Queue.
- EDI Queue.
- Charge Optimization.
- AI Billing Risk.

#### Patients

Purpose: patient identity and longitudinal context.

Contains:

- Patient Search.
- Patient Chart.
- Insurance.
- Documents.
- Statements.
- Portal later.

#### Reports

Purpose: performance, compliance, evidence, and analytics.

Contains:

- Reports.
- Dashboard analytics.
- PA metrics.
- Audit reports.
- Future quality/eCQM reports.

#### Admin

Purpose: practice configuration.

Contains:

- Practices.
- Providers.
- Payers.
- Rules.
- Reference Codes.
- Users.
- Organizations.
- AI Settings.
- Theme Settings.

#### System

Purpose: implementation/support tools.

Contains:

- Staging Data.
- Runtime Log.
- Audit Log.
- Clearinghouse.
- Testing console.
- Settings.

## Menu Behavior

### Current State

The current sidebar is now a zone-based shell with Today, EHR, Revenue, Worklists, Reports, Admin, and System zones, plus an explicit EHR Home entry and command palette. Collapsed rail, mobile drawer, and scroll safety have been implemented and deployed through #889. The remaining work is not basic reachability; it is refinement: consistent topbar/header behavior, role-specific defaults, better screenshots, and ensuring every child workflow feels native inside the shell.

### Target Behavior

The menu should support three modes:

1. Expanded desktop sidebar.
2. Collapsed icon rail.
3. Mobile drawer with search and role-first sections.

### Expanded Desktop Sidebar

Requirements:

- Width should increase from 170px to about 220-240px so page names do not feel compressed.
- Use top-level zones with expandable submenus.
- Persist expanded/collapsed submenu state per user.
- Keep the active page and active workflow zone visible.
- Add a quick search command at the top.
- Place practice selector in the app header, not repeated as visual clutter in every page header.
- Keep system/admin items below a clear boundary.

Recommended structure:

```text
Today
 Dashboard
 Schedule
 Work Queue

Clinical
 Calendar
 Encounters
 Patient Chart
 Charge Review

Revenue
 Claims
 Claim Review
 Eligibility
 Authorizations
 EDI
 Remittance
 Payments
 Statements
 A/R Follow-up

Worklists
 Denials
 Appeals
 Medical Evidence
 Eligibility Queue
 EDI Queue
 Charge Optimization

Admin
 Practices
 Providers
 Payers
 Rules
 Users
 AI Settings

System
 Staging Data
 Runtime Log
 Audit Log
 Clearinghouse

### Collapsed Icon Rail

Requirements:

- Show only zone icons, not every child page.
- Hover or click opens a flyout menu.
- Tooltips must identify both zone and current active child.
- Active state should show both the current page and parent zone.
- Collapsed state should not hide critical navigation depth.

### Mobile Drawer

Requirements:

- Use a hamburger button in the top app bar.
- Drawer covers 85-92% width, not a tiny rail.
- Include search at the top.
- Use accordion sections.
- Close drawer after page selection.
- Keep bottom system/admin links reachable.

### Command Palette

Add `Ctrl+K` / `Cmd+K` command palette:

- Search pages.
- Search patients.
- Jump to claim by number.
- Jump to encounter by id/MRN.
- Run common actions: new patient, new claim, schedule appointment, open today's charge review, open denied claims.

This is a high leverage improvement because the app has many pages and expert users will want speed.

Implementation progress: UX-02 is live through #889. The palette searches pages/actions immediately and adds live patient/claim results when authenticated and scoped to a practice. Verified before deploy with `tests/ui/verify-command-palette.mjs`. Remaining work is encounter/MRN search, richer keyboard hints, and deeper workflow action coverage.

## Global App Shell

### Header

Every authenticated page should use one global header component:

- Page title.
- Current practice selector.
- Business date/effective date indicator.
- Environment/build badge.
- Global search.
- Notification/worklist count.
- User menu.

Avoid each page hand-building its own header. This is causing inconsistent buttons, spacing, and practice selector placement.

Progress: shell navigation has moved first; full topbar/header consolidation remains open. Future UI slices should avoid adding new one-off headers unless the slice explicitly includes a migration path.

### Page Layout Standards

Use these page templates:

1. Worklist page: filter rail + table + detail drawer.
2. Record page: summary header + tabs + timeline.
3. Workflow page: left queue + right work surface.
4. Dashboard page: KPI strip + prioritized action cards + drill-downs.
5. Admin page: list/detail editor with audit metadata.
6. Support page: event log + filters + payload/evidence drawer.

### Detail Drawers

Use right-side drawers for:

- Claim details.
- Patient quick view.
- Encounter summary.
- Denial details.
- Eligibility evidence.
- Audit/event details.

This keeps users in context and prevents modal stacking.

### Modal Rules

Use modals only for:

- Short create/edit flows.
- Confirmations.
- Focused small forms.

Do not use large modals for complex record editing. Patients and claims currently lean on large modal forms; those should become full record pages or drawers with progressive sections.

## Visual System

### Overall Look

The product should feel:

- Clinical and operational.
- Precise.
- Modern.
- Fast.
- Trusted.
- Less "generic admin template."

### Palette

The current gray/blue palette is serviceable. Improve it by assigning semantic colors:

- Blue: navigation, primary actions, information.
- Green: clean completion, paid, approved.
- Amber: needs review, aging risk, warning.
- Red: blocker, denial, validation failure.
- Purple or indigo only for AI, used sparingly.
- Neutral gray for surfaces, borders, and inactive states.

Avoid turning the whole product into a blue-gray application. Use color as meaning, not decoration.

### Typography

Recommended scale:

- Page title: 20-24px.
- Section title: 15-17px.
- Table body: 13-14px.
- Metadata: 12px.
- Status chips: 11-12px.

Operational pages should not use oversized text. Screen real estate matters.

### Cards

Cards are useful for repeated items and contained tools, but avoid nested card stacks. Current pages often place everything in cards. Move toward:

- Full-width page bands for headers and workflow step bars.
- Cards for record summaries, queue items, and dashboard widgets.
- Tables and drawers for dense operational data.

### Buttons

Standardize:

- Primary: one per main work surface.
- Secondary: safe supporting action.
- Tertiary/ghost: navigation or low-risk action.
- Danger: destructive or irreversible.
- Icon buttons for common small actions, with tooltips.

Button labels should use verbs:

- Create Appointment.
- Check In.
- Save Draft.
- Sign Note.
- Return to Provider.
- Approve Charges.
- Create Claim.
- Submit Claim.

Avoid generic labels like `Create`, `Load`, or `Refresh` when context is ambiguous.

### Status Chips

Create one shared status-chip component across clinical and RCM:

- Appointment: scheduled, confirmed, checked in, roomed, in progress, completed, cancelled, no-show.
- Encounter: open, draft note, signed, amended, charge ready, billed.
- Charge review: ready, in review, returned, approved.
- Claim: draft, review, ready, submitted, accepted, paid, partial, denied, appealed.
- AI: suggested, accepted, rejected, needs evidence.

Use text plus color. Do not rely on color alone.

## Workflow Experience

### Today Dashboard

The dashboard should become the daily command center, not just an RCM summary.

2026-05-21 product direction from user: the dashboard should contain the full system workflow state and help the user decide where to go next to clear blockers. It should behave like an easy "do this next" system. Clicking an area of interest should not just open a generic page; it should guide the user into the specific workflow, filtered queue, record, and next action required.

2026-05-21 Agent2 planning update: `PracticeForceOneKanban.md` recommends implementing the Dashboard as a computed workflow orchestration Kanban, not a manually dragged task board. Source records remain authoritative: appointments, encounters, charge review queue, claims, eligibility checks, authorizations, denials, appeals, documents, patient statements, runtime/worklist exceptions. Manual drag/drop should be reserved for safe owner/priority/snooze metadata after the computed MVP proves useful.

2026-05-21 Agent2 implementation update: app commit `ab5ce46dc` adds a dedicated `/ui/kanban.html` workflow board with sidebar/config registration, command-palette action, filters, summary strip, lanes, cards, detail drawer, and click-through actions. App commit `55f7e5fee` adds Patient Needs Schedule and Ready To Start Encounter intake lanes using future appointment and checked-in/no-encounter signals. App commit `8685d9c66` tightens MVP workflow views with role-specific lane filtering, blocked-only lane collapse, due/stale summary cards, appointment patient/encounter query context, and Start Encounter routing to the encounter workspace. This is a client-computed proof using existing endpoints; the planned `/api/dashboard/kanban` endpoint remains the server-side orchestration promotion path.

2026-05-22 Agent2 implementation update: app commit `82b33132e` hardens the Kanban role/assignment UX. Assignment, Focus, and Horizon filters now persist across refresh; the summary strip adds Team queue; and My work / Team queue / Unassigned counts are computed from the current view/focus/search before assignment filtering so users can switch queues without losing the operational context.

2026-05-22 Agent2 implementation update: app commit `def3b908a` stabilizes Kanban lane navigation by making the board rail the source of truth for shortcut and range-control synchronization, and adds explicit ISO date plus 24-hour time evidence to scheduled appointment cards. App commit `2c098e572` fixes the Kanban UAT detail-drawer harness assertion. Active runtime #963 is healthy and `uat-practice-ehr-kanban-001` passes with UAT credentials.

2026-05-22 Agent2 implementation update: app commit `b04dcc6e3` changes the Patient Scheduled -> Patient Arrived action to stay on Kanban after the status update. The card remains in the board for front-desk check-in rather than navigating to Calendar. Active runtime #964 is healthy and `uat-practice-ehr-kanban-001` passes with UAT credentials.

2026-05-22 Agent2 implementation update: app commit `eb39ee8fd` fixes the Patient Needs Schedule -> Schedule Patient handoff. Kanban now passes `patientId`, `patientName`, `action=schedule`, and `source=kanban`; Calendar selects/adds the patient option, shows a visible appointment context banner, and focuses the scheduling form. The same deploy removes the broken arrow/range rail and keeps the Kanban top/bottom horizontal scrollbars as matching native controls. Active runtime #965 is healthy.

2026-05-21 Agent1 implementation update: app commit `03a792ebb` makes the Calendar load `/api/settings/testing-date` before defaulting the selected week and appointment start/end fields. "Today" on the Calendar now means the active usage date: real system date when testing-date mode is off, or the configured test date when it is on. The same commit adds a sidebar Usage date chip so app pages that do not load the header version badge still show the active real/test date context.

2026-05-21 Agent1 implementation update: app commit `77b355f5f` adds appointment readiness cues to the Calendar. Appointment blocks and agenda rows now show Eligibility checked/needed, Encounter linked/needed, and Provider conflict chips. The selected appointment action bar now includes Check Eligibility, wired to the existing `/api/appointments/{id}/eligibility` endpoint, so front desk scheduling can clear eligibility readiness directly from the calendar.

2026-05-21 Agent1 implementation update: app commit `32842b4df` adds the Provider Calendar workflow requested by the user. The Calendar page now has a Provider button that opens `/ui/practice-ehr-provider-calendar.html` with the selected provider/day. The Provider Calendar renders all 24 hours in 15-minute increments, supports individual slot toggles plus Mark All Available/Unavailable, saves compressed available/unavailable blocks to `provider_availability`, and updates openings logic so explicitly documented day availability controls what appointment slots appear.

2026-05-21 Agent1 implementation update: app commit `b2edc7c30` adds Save Weekly Template to the Provider Calendar. The selected day's 96-slot pattern can now become the recurring template for that weekday, and recurring unavailable rows now block only matching weekday/time overlaps in the openings query.

2026-05-21 Agent1 implementation update: app commit `681261f2d` adds abstract Availability Templates to the Provider Calendar. Users can create named Sun-Sat templates without provider/date assignment, start from a Business Week pattern, edit quarter-hour slots by weekday, save the template, and apply it to a provider/week so the app reifies concrete dated `provider_availability` rows that remain editable.

2026-05-21 user refinement: the generic template authoring UI must be more explicit and easier to operate. It needs a template name for the entire week, Sun-Sat days with no dates or provider assignment, one row per hour, four quarter-hour cells per row (`:00`, `:15`, `:30`, `:45`), and Select All / Clear All controls for each hour row. This is now tracked as CAL-16 in `PracticeForceOneCalendar.md`.

2026-05-21 Agent1 implementation update: app commit `5f3da9f78` adds the CAL-16 row-control UX to Provider Calendar templates. The template editor now states that generic weekly templates have no provider/dates, adds Select Day / Clear Day actions, shows quarter-hour column headings, and adds Select All / Clear All per hour row. Deployment is pending.

2026-05-21 Agent1 UAT update: app commit `2e718b65c` adds `uat-practice-ehr-template-grid-001` so the generic template editor has browser UAT catalog coverage for row controls, save, apply-to-provider-week, and openings output. Catalog validation is green at 127/127/127; credentialed browser execution still needs `UAT_PASSWORD`.

2026-05-21 Agent1 implementation update: app commits `8e56518ad`, `e36192e8a`, and `11ec52c45` deepen CAL-16 generic template authoring. Provider Calendar templates now show Sun-Sat summary cards, week-level select/clear/copy controls, selected provider/week Apply target context, and a start/end range painter for selected day, weekdays, or full week. Catalog validation remains green at 127/127/127; deployed through #926.

2026-05-21 Agent1 implementation update: app commit `2e16fc27f` adds Calendar appointment duration quick-picks. The appointment form now has 15/30/45/60 minute buttons, recalculates end time from the selected duration, refreshes schedule warnings/openings/waitlist matches on duration changes, and carries provider context when opening the encounter from Calendar. Verification passed static calendar/provider checks and dynamic calendar grid smoke; deployed through #927.

2026-05-21 Agent1 implementation update: app commit `79ffeaaef` adds Calendar appointment visit-type/location/resource context. Appointment authoring now includes visit-type presets, location, and room/resource controls; agenda/cards show the context; the router persists those fields; and same-resource overlaps produce warnings before scheduling. Verification passed
`node --check ui/public/practice-ehr.js`,
`node tests/ui/verify-practice-ehr-provider-calendar-static.mjs`, `cmd /c bin\compile-router.bat`, scoped `git diff --check`, and dynamic Calendar grid smoke. Deployed in #932 and carried through build #941 (`3.1.448+build.941.c73a61c28`).

2026-05-22 Agent1 implementation update: app commit `d7c78893a` adds Calendar Resource Load rows. The schedule navigator now shows same-day booking count, occupied minutes, conflict state, location, and next booking for each room/resource, and clicking a row selects that resource context for the appointment form. Verification passed
`node --check ui/public/practice-ehr.js`,
`node tests/ui/verify-practice-ehr-provider-calendar-static.mjs`, dynamic Calendar grid smoke, scoped `git diff --check`, and `cmd /c bin\compile-router.bat`. Deployed through build #941.

2026-05-22 Agent1 implementation update: app commit `4794063a9` adds Calendar resource capacity status and warnings. Resource options now carry explicit capacity metadata; Resource Load rows show Open/Full/Conflict plus booking count versus capacity; and the appointment form warns when the selected room/resource is already at capacity for the selected time. Verification passed
`node --check ui/public/practice-ehr.js`,
`node tests/ui/verify-practice-ehr-provider-calendar-static.mjs`, dynamic Calendar grid smoke, scoped `git diff --check`, and release preflight inside `bin\ci-deploy.ps1`. Deployed through build #942.

2026-05-21 Agent1 implementation update: app commit `a0c064f6b` adds clinical workflow mock seed data to Seed All. The staging data now creates abstract provider templates, applies them to provider weeks, creates scheduled/check-in/cancel/no-show appointments, creates encounter states, and shapes charge-review rows so Calendar and Kanban open on a realistic active workflow day.

Recommended sections:

1. Today's schedule and patient flow.
2. Provider work: unsigned notes, amendments needed, results/refills later.
3. Billing work: charge reviews, claims blocked, EDI issues.
4. Revenue risk: denials, A/R aging, authorization gaps.
5. AI watchlist: billing risk, denial risk, missing docs.
6. System health: deploy/build, automation status, partner events.

Each section should show:

- Count.
- Severity.
- Top 3 actionable items.
- Why this is blocked or urgent.
- Next recommended action.
- One click to the filtered worklist, detail drawer, or guided action.

Guided workflow requirements:

- Dashboard cards must be computed from live workflow state, not static links.
- Cards should group blockers by clinical, scheduling, eligibility, billing, denial, A/R, system, and AI risk.
- Each card should expose the exact route/query/action context needed to resolve it.
- The page should support "do this next" ordering by urgency, financial exposure, patient-flow impact, and due date.
- The effective system/test date must drive all date-sensitive cards.
- First Kanban API should be `GET /api/dashboard/kanban?practiceId=...&view=my-role&date=yyyy-mm-dd`.
- Kanban MVP lanes are Patient Scheduled, Patient Arrived, Ready For Rooming, Rooming / Intake In Progress, Ready For Provider, Provider Encounter In Progress, Ready To Sign Encounter, Ready For Coding, Ready To Claim, Claim Needs Scrub, and Blocked / Needs Review.
- Card state should include entity type/id, patient/practice, lane, owner role, due/effective date, age, blockers, priority, and next action link.

### Calendar

Initial correction shipped 2026-05-20 in app commit `68be9b928` and deployed in build `3.1.448+build.889.5a7a6da3d`: the Calendar now has a seven-day strip, timed week grid, appointment blocks, status legend, selected-day agenda, and selection-to-edit behavior. Follow-up commit `92dd9fc1d` removed the duplicate visible date header by keeping the top strip as the single date row and removing the grid-internal day header. Agent1's follow-up app commit `a49614b97`, deployed in build `3.1.448+build.903.a49614b97`, adds a Week/Provider Day view toggle, provider lanes, provider-filter-aware availability, clickable opening blocks directly in the time grid, and dynamic smoke coverage that rendered 1 provider lane with 17 open slots. App commit `3c1343212`, deployed in build `3.1.448+build.904.3c1343212`, then compresses raw slots into availability bands, adds selected-day previous/next navigation, adds a selected-day summary, and adds visit/opening jump chips in the appointment rail. This moves the page from "list plus form" to a recognizable EHR scheduling surface with the first provider-calendar navigation slice live. It is not the final scheduling product.

Target design:

- Day view by provider as default.
- Week view with seven-day grid as the current baseline.
- Left rail: date picker, provider filters, location, appointment status.
- Main area: time grid with appointment blocks.
- Right drawer: selected appointment details.
- Appointment card should show patient, reason, insurance/eligibility state, status, balance/alerts, and next action.
- Check-in should change the appointment card state immediately.
- Signing an encounter should update the linked appointment status so Calendar and Encounter do not disagree.
- From appointment, user can open encounter, eligibility, patient chart, documents, and statement balance.

Key interactions:

- Click empty time to create appointment.
- Search provider openings before patient scheduling by provider, duration/type, date range, location/resource, recurring hours, blocks, and PTO/holidays.
- Drag to reschedule after workflow-hardening supports it.
- Quick action buttons: Confirm, Check In, No Show, Cancel, Open Encounter.
- No destructive status changes without confirmation and reason where appropriate.
- Future polish: drag/drop reschedule, month/agenda switcher, waitlist, conflict warnings, recurring schedule/PTO/location/resource management, and eligibility/authorization indicators directly on cards.

### Encounter Workspace

Current encounter page has creation controls and note fields on one screen. It needs to become a provider workspace.

Target design:

- Patient chart header pinned at top:
 - Name, DOB, age, sex, MRN.
 - Alerts: allergies, balance, eligibility/auth, risk.
 - Current appointment/encounter status.
- Left column:
 - Patient summary.
 - Problems.
 - Allergies.
 - Medications.
 - Recent vitals.
 - Recent claims/denials.
- Center:
 - SOAP note.
 - Templates/snippets later.
 - Vitals panel.
 - Diagnoses.
- Right column:
 - AI suggestions.
 - Billing readiness checklist.
 - Prior notes/documents.

Primary action bar:

- Save Draft.
- Add Diagnosis.
- Add Vitals.
- Sign Note.
- Add Amendment after signing.
- Send to Charge Review.

Signed note behavior:

- Read-only signed note view.
- Version history visible.
- Amendment action prominent but controlled.
- Clear explanation: signed note cannot be edited in place.

### Patient Chart

The patient chart should become a first-class page, not a hidden API concept.

Recommended tabs:

1. Summary.
2. Timeline.
3. Encounters.
4. Problems.
5. Allergies.
6. Medications.
7. Documents.
8. Insurance.
9. Claims.
10. Statements.

Summary tab:

- Patient banner.
- Active problems.
- Allergies.
- Medications.
- Recent vitals.
- Upcoming/past appointments.
- Open encounters.
- Open claims/denials.
- Balance and statement state.

Timeline tab:

- One chronological stream across clinical and billing.
- Filter by clinical, RCM, documents, portal, AI, audit.
- Each event links to its source record.

### Charge Review

Current charge review is a queue plus table. The target should feel like a billing cockpit.

Target design:

- Left queue filtered by status, provider, date, risk.
- Queue item should show:
 - Patient.
 - Provider.
 - DOS.
 - Diagnosis count.
 - Charge count.
 - Missing items.
 - AI confidence/risk.
- Right work surface:
 - Encounter summary.
 - Signed note excerpt.
 - Diagnoses.
 - Charges table.
 - Coding suggestions with evidence.
 - Claim preview.
 - Scrub blockers.

Primary actions:

- Save Charges.
- Suggest Codes.
- Return to Provider.
- Approve Charges.
- Create Draft Claim.

Return-to-provider must include:

- Reason.
- Required correction.
- Provider-facing message.
- Audit event.

### Claims

Claims page is powerful but dense. It should become a filtered worklist with progressive detail.

Target design:

- Default view: worklist buckets, not raw all-claims table.
- Buckets:
 - Needs review.
 - Ready to submit.
 - Scrub failed.
 - Submitted awaiting ack.
 - Denied.
 - A/R follow-up.
 - Patient balance.
- Table rows should expose only critical columns by default.
- Detail drawer shows full line items, timeline, AI evidence, scrub results, payer events, and document attachments.
- Bulk actions should appear only after selection.

### Denials And Appeals

This should feel like a case-management workflow:

- Denial queue.
- Root cause.
- Deadline.
- Appeal probability / AI summary.
- Required documents.
- Generated draft appeal.
- Human approval.
- Submission evidence.
- Status follow-up.

Add a denial timeline and checklist.

### AI Features

AI should be embedded into the workflows, with the AI Features page acting as a control center and test surface.

Target behavior:

- In-context AI panels on encounter, charge review, claims, denials, and worklists.
- AI cards with structured output:
 - Finding.
 - Evidence.
 - Suggested action.
 - Confidence.
 - Human action buttons.
- AI audit trail for accepted/rejected suggestions.
- AI Features page becomes:
 - Feature flag control.
 - Prompt/test console.
 - Recent AI actions.
 - Safety/evidence review.

## Component System

Create a shared UI component layer before heavy polish:

- `app-shell` or shared shell script.
- `sidebar` with zones and flyouts.
- `topbar`.
- `status-chip`.
- `workflow-stepper`.
- `record-header`.
- `action-bar`.
- `detail-drawer`.
- `data-table`.
- `empty-state`.
- `toast`.
- `confirm-dialog`.
- `audit-timeline`.
- `ai-evidence-card`.

The app currently has repeated inline styles in HTML files. A shared component vocabulary will reduce drift and make UX improvements faster.

## Accessibility And Safety

Minimum bar:

- Keyboard navigation for menus, drawers, modals, tabs, and tables.
- Visible focus states.
- `aria-expanded` on menus and accordions.
- `aria-current` for active nav links.
- `aria-live` for important async updates.
- Labels for icon buttons.
- Contrast checked for status colors.
- Do not use color alone for status.
- Confirm destructive actions.
- Require reason for clinical/legal changes: note amendments, cancellations, returned charges, voids/deletions.

Clinical safety requirements:

- Signed notes are visibly locked.
- Amendments are additive and timestamped.
- AI suggestions are advisory until accepted.
- eRx-like medication changes must not imply transmission before vendor integration exists.
- Patient portal-submitted changes later must stage for review.

## Responsive Behavior

Target devices:

- Desktop: biller/admin daily work.
- Laptop: provider/front desk mixed work.
- iPad/tablet: provider charting and calendar.
- Phone: quick lookup and urgent worklist review, not full heavy billing.

Responsive requirements:

- Sidebar becomes drawer under tablet widths.
- Tables convert to horizontal scroll or row cards based on workflow.
- Encounter workspace collapses into tabs: Summary, Note, Lists, Billing.
- Calendar switches from grid to agenda list on phone.
- Sticky action bar remains accessible.
- No text should overflow buttons or status chips.

## Page-Specific UX Backlog

### P0 - Navigation And Shell

Progress: first pass deployed through #889. UX-01 added zone-based shell navigation, collapsed rail/flyout behavior, mobile drawer behavior, explicit EHR Home, and a basic command entry point. UX-02 deepened the command palette with live patient/claim/action search.

2026-05-21 correction needed: sidebar active-state and route aliasing are confusing on the RCM worklist routes. User reports clicking Unified Worklist opens the Worklists page while both Unified Worklist and Work Queue are highlighted; clicking Work Queue also opens Worklists while Work Queue and Worklists highlight. Acceptance is one highlighted item, label/path alignment, and no duplicate active states for aliases.

1. Build global app shell.
2. Replace flat sidebar with zone-based menu.
3. Add command palette.
4. Move practice selector and environment/build indicator into the shell header.
5. Standardize active state, collapsed state, mobile drawer, and keyboard behavior.

Acceptance:

- User can reach any page in two clicks or fewer from a zone.
- Collapsed menu still exposes child pages via flyout.
- Mobile drawer can reach admin/system links.
- Active route is visible in expanded and collapsed modes.
- Work Queue, Worklists, and Unified Worklist have clear labels/routes and exactly one active menu state.

### P0 - Effective Date Context

Progress: first backend pass deployed in #895. `ClockHelper` already supports org-scoped testing date settings. Agent1 corrected AR follow-up aging, selected aging buckets, scheduling/appointment defaults, charge-optimization default dates, and encounter creation defaults to use the effective date.

Requirement from user: every business-facing screen must be driven by the current date context. If testing date is disabled, use real system date. If testing date is enabled, that configured date defines "today" for all screens.

Acceptance:

- Dashboard KPIs, worklists, claims aging, denials/appeals timers, reports, eligibility freshness, AI prompt responses, encounter defaults, appointment defaults, and staged test data all use the effective date.
- Audit log, runtime log, created/updated timestamps, security/session/JWT expiry, and external event receive timestamps stay on real wall-clock time.
- Static and runtime gates detect raw `CURRENT_DATE`, `CURRENT_TIMESTAMP`, or `System.currentTimeMillis()` in business calculations unless explicitly waived.

### P1 - PracticeForceOne Clinical UX

Progress: partially complete. Agent1's WP-06 readability pass made Calendar, Encounter, and Charge Review usable at desktop and narrow widths. Agent2's UX-04 calendar grid made Calendar recognizable as an EHR schedule. Patient Chart, Encounter Workspace, and Charge Review Cockpit are still open as deeper UX slices.

1. Build Patient Chart page.
2. Redesign Encounter Workspace around patient header, note, lists, vitals, diagnoses, and billing readiness.
3. Redesign Calendar into day/provider flow.
4. Redesign Charge Review as queue plus evidence work surface.
5. Add note version/amendment browser UAT scenarios.

Acceptance:

- Provider can move from calendar to encounter to signed note without manually copying ids.
- Biller can review signed encounter evidence and approve charges without opening separate unrelated pages.
- Patient chart shows clinical and RCM timeline.
- Calendar supports provider scheduling view, provider lanes/filtering, individual appointment navigation, and appointment detail/edit from the calendar card.

### P2 - RCM Worklist UX

1. Turn Claims into bucketed worklist plus detail drawer.
2. Create unified Worklists page with role filters.
3. Redesign denials/appeals as case workflow.
4. Standardize claim/denial/payment timeline components.

Acceptance:

- Biller can understand what blocks cash within 30 seconds.
- Every claim has a timeline and evidence drawer.
- Bulk actions are safe and contextual.

### P3 - AI UX Integration

1. Move AI suggestions into workflow pages.
2. Create AI evidence card component.
3. Add accept/reject/ignore reason handling.
4. Add AI activity log.
5. Keep AI Features as feature-control and test surface.

Acceptance:

- AI never appears as unexplained prose when it is recommending workflow action.
- Every AI recommendation has evidence and a human decision path.

### P4 - Admin And Support UX

Progress: started. App commit `5a2ad1dfd` added the partner event schema/static skeleton that will support the partner event log support screen. Audit Log cleanup shipped earlier, but the user does not see a clear standalone purpose for Audit Log and wants Runtime Log to become much more Splunk-like. Agent4 app commit `acd531ac2` starts the current Runtime Log/Audit Trail lane by fixing the right-pane Audit Trail table sizing so Event and Resource columns remain readable.

1. Build partner event log support screen.
2. Redesign Runtime Log as the main Splunk-like operations/search console.
3. Decide whether Audit Log remains a compliance-only ledger or is collapsed into Runtime Log as an audit event stream.
4. Improve staging/test console safety.
5. Create support console for tenant/practice diagnostics.

Acceptance:

- Support can diagnose partner/API/workflow failures without database access.
- Staging actions are clearly scoped and reversible where possible.
- Runtime Log supports search, time range, facets, severity/source filters, correlation id, structured payload drawer, saved filters, and export.
- Audit events are visible in the same investigation workflow when appropriate.
- A standalone Audit Log page remains only if it provides compliance-grade immutable actor/action/resource/change history, PHI access trail, retention controls, and compliance export.
- If standalone Audit Log cannot meet that bar, remove the duplicate menu item and expose audit records through Runtime Log with `event_type=audit` or `source=audit_log`.
- Compliance audit timestamps remain real wall-clock time and are not driven by the testing date.

## Implementation Slices

### UX-01 Shell IA Design

Owner: Agent1 for coordination/spec; Agent2 for current implementation.
Status: Deployed first pass. Initial implementation pushed on 2026-05-20 in app commit `217b81678`; product-facing EHR correction pushed in app commit `00e8bad4e`; live through build `3.1.448+build.889.5a7a6da3d`.
Note: UX-01 includes a basic page/workflow command palette entry point for shell navigation. `UX-02` added patient/claim/action search as a separate deployed slice.

Files likely touched:

- `ui/public/sidebar.js`
- `ui/public/styles.css`
- All HTML pages only as needed to move repeated header patterns into shared shell behavior.

Deliverables:

- Zone-based sidebar.
- Mobile drawer.
- Explicit EHR Home entry point.
- Header practice selector.
- Active route and parent zone state.

Verification:

- Browser checks for desktop expanded shell, collapsed icon rail/flyout, and mobile drawer.
- `node --check ui/public/sidebar.js`.
- Existing sidebar scroll test still passing against a local static proxy with the deployed API.
- Command palette opens, focuses search, and renders workflow results in a focused shell harness.

Remaining:

- Consolidate repeated page headers into a shared topbar/header.
- Capture post-#889 screenshots for expanded, collapsed, and mobile shell states.
- Decide role-specific default zones for provider, biller, front desk, admin, and support.

### UX-02 Command Palette

Owner: Agent1 for coordination; Agent2 for current implementation.
Status: Initial implementation pushed on 2026-05-20 in app commit `ff96bdecf`; deployed in build `3.1.448+build.889.5a7a6da3d`.

Files likely touched:

- `ui/public/sidebar.js` or new `ui/public/app-shell.js`
- `ui/public/styles.css`
- `ui/public/patients.js`
- `ui/public/claims.js`
- `tests/ui/verify-command-palette.mjs`

Deliverables:

- `Ctrl+K` / `Cmd+K` palette with page, workflow, and action results.
- Patient jump through live `/api/patients` search when authenticated and scoped to a practice.
- Claim jump through existing `/api/claims` list filtering when authenticated and scoped to a practice.
- Common action commands for New Patient, New Claim, Today's Schedule, Charge Review, and Eligibility Queue.
- URL-open behavior for patient record modals and new patient/new claim modal flows.

Verification:

- `node --check ui/public/sidebar.js`.
- `node --check ui/public/patients.js`.
- `node --check ui/public/claims.js`.
- `node --check tests/ui/verify-command-palette.mjs`.
- `node tests/ui/verify-command-palette.mjs` against a local UI proxy with live API: palette opens, New Patient ranks first, live patient search returns a patient, patient URL opens the edit modal, and `claims.html?action=new` opens the New Claim modal.

### UX-03 Patient Chart

Owner: Agent1 for coordination; Agent2 for implementation.
Status: Built in app commit `48ee28a68`; deploy and browser smoke pending.

Files likely touched:

- New `ui/public/patient-chart.html`
- New `ui/public/patient-chart.js`
- `ui/public/sidebar.js`
- `ui/public/config.js`
- `ui/public/patients.js`
- `ui/public/practice-ehr.html`
- `tests/ui/verify-patient-chart-workspace-static.mjs`

Deliverables:

- Patient summary.
- Timeline.
- Clinical lists.
- Encounters and claims cross-link.

First-pass implementation notes:

- Adds a dedicated longitudinal chart workspace separate from the Patients directory/edit modal.
- Renders patient search, demographic banner, chart KPIs, active problems, allergies, medications/Rx orders, recent encounters, vitals, documents, and a clinical timeline.
- Uses existing APIs: `/api/patients`, `/api/patients/{id}/chart`, `/api/patients/{id}/problems`, `/allergies`, `/medications`, and `/api/documents`.
- Routes Patients table names/actions and command-palette patient results into `/ui/patient-chart.html?patientId=...`.
- Verification passed:
`node --check ui/public/patient-chart.js`,
`node --check ui/public/patients.js`,
`node --check ui/public/sidebar.js`,
`node tests/ui/verify-patient-chart-workspace-static.mjs` 10/10, and
`node tests/ui/verify-practice-ehr-readability.mjs` 24/24.

Remaining:

- Deploy and browser-smoke with real credentials.
- Add clinical-list create/edit flows from inside the chart.
- Add orders/results/referrals/immunizations/care-plan tabs as runtime domains ship.
- Extend timeline to authorizations, claims, payments, denials, appeals, and statements for chart-to-cash traceability.

### UX-04 Calendar Grid

Owner: Agent1 for coordination; Agent2 for current correction.
Status: Initial implementation pushed on 2026-05-20 in app commit `68be9b928`; duplicate date header removed in app commit `92dd9fc1d`; Provider Day lane/opening slice added in app commit `a49614b97`; availability-band/navigation slice added in app commit `3c1343212`; deployed through build `3.1.448+build.904.3c1343212`.

Files touched:

- `ui/public/practice-ehr-calendar.html`
- `ui/public/practice-ehr.css`
- `ui/public/practice-ehr.js`
- `tests/ui/verify-practice-ehr-calendar-grid.mjs`

Deliverables:

- Seven-day calendar strip.
- Timed week grid with appointment blocks.
- Provider Day grid with provider lanes and clickable open-slot blocks.
- Availability bands that collapse many raw slots into readable ranges.
- Selected-day previous/next controls plus visit/opening jump chips.
- Status legend and color states.
- Selected-day agenda.
- Appointment selection populates the edit form.

Verification:

- `node --check ui/public/practice-ehr.js`.
- `node --check tests/ui/verify-practice-ehr-calendar-grid.mjs`.
- `node tests/ui/verify-practice-ehr-provider-calendar-static.mjs`.
- `node tests/ui/verify-practice-ehr-calendar-grid.mjs` against a local UI proxy with the live API. On the #904 slice, this passed with 7 day cards, 7 week columns, appointment selection-to-form, 1 provider lane, 17 raw openings collapsed into 2 availability bands, 7 jump chips, and selected-day summary.

Next calendar UX backlog:

- Formal browser UAT scenario for provider-day lanes/navigation.
- Drag/drop reschedule once workflow support is ready.
- Status quick actions from appointment cards.
- Waitlist, conflict warnings, and eligibility/authorization signals on cards.
- Recurring-hours CRUD plus PTO/holiday/location/resource UX.
- Month/agenda responsive mode.

Provider Calendar safety update:

- Deployed #970 adds an `Undo` control for unsaved provider availability edits. This closes the user-reported UX failure where clicking Available/Unavailable immediately changed the grid without a local recovery path.
- The control applies to single-slot paints, Mark All Available/Unavailable, Lunch block, and Day block operations. Save remains the commit boundary; loading another provider/date or saving clears the undo stack.
- Remaining polish: add keyboard shortcut/tooltips and a formal credentialed browser UAT path for Provider Calendar edit/undo/save.

### UX-05 Encounter Workspace

Owner: Unassigned.
Status: Not started beyond WP-06 readability improvements.

Files likely touched:

- `ui/public/practice-ehr-encounter.html`
- `ui/public/practice-ehr.js`
- `ui/public/practice-ehr.css`

Deliverables:

- Patient header.
- Note workspace.
- Vitals/lists panels.
- Signed note lock view.
- Amendment UI.
- Billing readiness checklist.

### UX-06 Charge Review Cockpit

Owner: Unassigned.
Status: Not started beyond WP-06 readability improvements and workflow-hardening return action.

Files likely touched:

- `ui/public/practice-ehr-charge-review.html`
- `ui/public/practice-ehr.js`
- `ui/public/practice-ehr.css`

Deliverables:

- Better queue cards.
- Encounter evidence panel.
- Charge table polish.
- Return-to-provider UX once endpoint ships.
- Claim preview.

### UX-07 Claims Worklist And Drawer

Owner: Unassigned.
Status: Not started.

Files likely touched:

- `ui/public/claims.html`
- `ui/public/claims.js`
- `ui/public/styles.css`

Deliverables:

- Bucketed default.
- Detail drawer.
- Timeline and evidence sections.
- Safer bulk action state.

## UX Definition Of Done

A UX slice is done only when:

1. It improves a named workflow, not only visual styling.
2. It uses shared components or advances the shared component system.
3. It works in expanded sidebar, collapsed sidebar, tablet, and mobile drawer contexts where relevant.
4. It has keyboard/focus behavior for new interactive controls.
5. It has at least one screenshot or browser verification note.
6. It does not break existing UAT catalog validation except for already-known unrelated gaps.
7. The build plan or UX doc is updated with status and remaining work.

## Open UX Decisions

| Decision | Recommendation |
| --- | --- |
| Should the product keep the PracticeForceOne name in the sidebar after becoming an EHR? | Keep PracticeForceOne for now, but the app must visibly expose EHR as a first-class workspace instead of hiding it behind generic clinical labels. |
| Should Practice EHR pages stay named `practice-ehr-*` in the UI? | Internally yes for now; user-facing labels should become neutral: Calendar, Encounters, Charge Review, Patient Chart. |
| Should Patient Chart be separate from Patients? | Yes. Patients is directory/search/admin; Patient Chart is the clinical/RCM record surface. |
| Should the dashboard default to RCM or daily practice operations? | Daily operations. RCM remains prominent but should not hide clinical flow. |
| Should AI live mainly on AI Features? | No. AI Features is admin/test/control; real AI value must be embedded in workflow pages. |

## Immediate Next Actions

1. Agent2: fix RCM worklist/sidebar active-state aliasing for Unified Worklist, Work Queue, and Worklists.
2. Agent1/Agent2: audit effective-date coverage across all business screens; build a static gate and endpoint-level runtime checks.
3. Agent2/Agent1: run Seed All, browser-smoke Kanban against the seeded active workflow day, reconcile KAN-01 rules, add KAN-05 UAT coverage, then decide when to promote to KAN-02 `/api/dashboard/kanban`.
4. Agent1/Agent2: continue provider scheduling calendar depth after #932 visit-type/location/resource deployment: richer formal resource calendars, PTO/holiday workflows, waitlist and reschedule browser smoke, authorization scheduling cues, Seed All/browser smoke, and formal credentialed browser UAT.
5. Agent2: run browser UAT with credentials when `UAT_PASSWORD` is available, including workflow-hardening, PracticeForceOne clinical scenarios, Testing Console, shell active-state, provider-calendar, and Kanban scenarios.
6. Agent1/deploy coordinator with Agent2 implementation support: deploy clinical coding lookup from app commit `e31ca7c48`; then seed ICD-10 from CMS/CDC public data, validate the licensed CPT/HCPCS import path when a source is available, and wire coding search into patient problems plus AI coding review.
7. UI lane: capture fresh screenshots for dashboard, calendar, encounter, charge review, Reference Codes coding search, claims, AI Features, expanded shell, collapsed rail, and mobile drawer after the #904 deployment.
8. Partner/support lane: follow deployed partner-event bootstrap/API with the first adapter and partner event log support screen.
9. All agents: coordinate before editing shared sidebar, command-palette, dashboard/Kanban, calendar, PracticeForceOne clinical pages, Reference Codes/coding search, or UAT files; deployed UX baseline is #911, latest deployed app sync is `c07c9a2eb`.

---

## Review Epilog - 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as a forward-looking UX design/plan document (reference-leaning) with an embedded implementation journal; product naming is already "PracticeForceOne" throughout, which matches current truth.
- Verified the build references in the body (`#889`..`#970`, version family `3.1.448`) are historical 2026-05-20..2026-05-22 journal entries, not current-live claims. Added a Current Baseline note clarifying this and stamping current truth: MR6 delivered at ~build 1953 (2026-06-22), MR7 active, live prod ~build 2048 as of 2026-06-23 (confirm via `GET /api/health`). Did NOT rewrite the dated journal entries.
- Added a "Truth-pass reviewed: 2026-06-23" header line; left the original authoring "Review date / Last updated: 2026-06-05" intact since those mark when the plan was written.
- No [[wikilink]] usage found; sibling references (`PracticeForceOneKanban.md`, `PracticeForceOneCalendar.md`) exist in the repo and are written as backtick code spans (stylistic, not broken links).
- Flag: one historical journal entry (2026-05-22, Calendar resource-capacity) cites "release preflight inside `bin\ci-deploy.ps1`"; that PC path is now BREAK-GLASS ONLY (canonical deploy is hermetic Cloud Build via cloudbuild-deploy.yaml). Left as a dated record since it accurately describes what was done then, but founder may want a forward note that the deploy path has since changed.
