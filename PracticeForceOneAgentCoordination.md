# PracticeForceOne Agent Coordination

Review date: 2026-06-23
Last updated: 2026-06-23

> HISTORICAL RECORD (May 2026 era). The dated rows below are a retrospective
> ledger of the Agent1-Agent4 coordination model and the build #970-#991 series.
> They are preserved as history and are NOT current truth. Current state as of
> 2026-06-23: MR6 is DELIVERED (2026-06-22, live build ~1953) and MR7 is the
> ACTIVE backlog (see [PracticeForceOneMR7Table.md](<PracticeForceOneMR7Table.md>));
> live prod build is ~2048 (M7-73 /api/health DB probe). The canonical deploy is
> now hermetic Cloud Build via
> `app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml`; the legacy
> `bin/ci-deploy.ps1` / `enqueue-deploy.ps1` PC path is BREAK-GLASS ONLY. The
> Agent1-Agent4 names were superseded by per-lane AgentXXX roles (AgentMR7,
> AgentJAC, AgentDLP, AgentCICD, etc.) tracked through AGENTS.md and the MR
> tables. See the Review Epilog at the end of this file for details.

## 2026-05-24 Agent4 Calendar / Provider Calendar Follow-Up

- User redirected Agent4 into Calendar/Provider Calendar scheduling UX after
 reporting that applying an availability pattern to a provider for this
 week/x weeks then opening Calendar showed no slots, and that provider UIDs
 should not be visible.
- Runtime API probe confirmed the template apply path persists correctly: a
 standard weekday template applied from Sunday 2026-05-24 created availability
 blocks; querying Sunday returned 0 openings, while querying Monday
 2026-05-25 returned 8 openings. The defect is the landing-day/context path,
 not failed provider availability persistence.
- Local app fix: Provider Calendar template apply opens Calendar on the first
 available day in the applied template range, with provider id, provider name,
 date, `source=provider-calendar`, and scheduling action context. Provider
 Calendar also exposes an explicit **Open Calendar** action for the current
 template/provider context.
- Local app fix: Calendar provider labels avoid visible UUID fallbacks. Provider
 Day headers, opening chips/rows, provider-load labels, and waitlist labels
 prefer provider names and fall back to generic Provider text instead of raw
 ids.
- Verification passed:
`node --check ui/public/practice-ehr.js`,

`node tests/ui/verify-provider-availability-calendar-static.mjs`,

`node tests/ui/verify-practice-ehr-provider-calendar-static.mjs`, and

`node tests/ui/verify-practice-ehr-calendar-grid.mjs`.
- Deployed as live build `3.1.448+build.987.54b7ae405`. Live health passed,
 and live static proof confirmed deployed Calendar/Provider Calendar assets
 contain `firstAvailableTemplateDate`, `source: 'provider-calendar'`, provider
 name fallback code, **Open Calendar**, and config #987 / `54b7ae405`.
- Later user report: Chen still showed no available slots after applying a
 template. Local follow-up adds a Calendar no-slot recovery action: when the
 selected day has no openings but the selected provider has openings elsewhere
 in loaded week/month availability, Calendar offers **Go to next opening**.
 Deployed as build `3.1.448+build.988.6a47726b5`; live proof confirmed the
 deployed Calendar JS contains
extAvailableOpeningDate`, **Go to next
 opening**, and `ClinicalCalendar.selectAvailabilityDate`.
- Later user report: 5/24 showed available provider slots, but clicking them
 did not allow scheduling. Local root cause: backend opening timestamps use a
 space form such as `2026-05-24 08:00:00.0`, while browser
 `datetime-local` inputs require `2026-05-24T08:00`. The direct string slice
 made the click appear to do nothing. Local fix normalizes opening timestamps
 before populating appointment start/end, and the browser smoke now clicks an
 opening and proves provider/start/end populate. Deploy pending.

## 2026-05-23 Agent1 Coordinator Reassignment

- User reassigned Agent1 to be the primary Claude Code
 coordinating/orchestrating agent.
- Agent1 starts first because Claude Code currently has the stronger ecosystem
 for agent management itself: subagents, hooks, MCP integration, long-form
 reasoning, shared context patterns, and manager behavior across many moving
 parts.
- Agent1 now owns coordination docs, build-plan synchronization, ownership
 tables, deploy ordering, progress dashboard, UX coordination, and the Series
 2 examples that should start with Agent1 active.
- Agent2 remains the Dashboard Kanban / Workflow Command Center implementation
 lane unless the user redirects it again.
- Historical rows below still describe the agent that performed the earlier
 work; current responsibility follows this section and the Agent Names table.

## 2026-05-23 Agent4 Runtime Log / Audit Trail Reassignment

- User reassigned Agent4 from LinkedIn content to Runtime Log & Audit Trail.
- Agent4 now owns the focused Runtime Log/Audit Trail UI/observability slice
 unless the user redirects ownership again.
- App commit `acd531ac2` fixes the right-side Audit Trail table layout in
 `ui/public/runtime-log.html`: the Runtime/Audit split gives the Audit pane
 more width, the Audit table has a stable 980px layout with horizontal scroll,
 Event and Resource columns have readable widths, resource ids render on their
 own monospace line, and dynamic audit event/resource text is escaped.
- New static guard:
 `tests/ui/verify-runtime-log-layout-static.mjs`.
- Verification passed:

`node --check tests/ui/verify-runtime-log-layout-static.mjs`,

`node tests/ui/verify-runtime-log-layout-static.mjs`, and scoped
 `git diff --check`.
- Browser visual verification is still pending because the Browser plugin
 control surface was unavailable in Agent4's tool set and local Playwright
 dependencies are not installed.
- Next Agent4 direction: assess whether standalone Audit Log should remain a
 compliance-grade ledger or be folded into Runtime Log as
 `event_type=audit` / `source=audit_log`.

## 2026-05-23 Agent2 Kanban #972 Pending Deploy

- App commit `57a6263ef` adds selected-card side-car resolution panels; metadata commit `6000d6daa` records build #972.
- The selected card detail panel now shows the actual need, source context, a resolution action, and a full workflow route.
- Patient Needs Schedule cards include a requested-date picker; Schedule on Calendar routes to Calendar with patient/date context for flexible scheduling.
- Verification passed locally:
`node --check ui/public/kanban.js` and
`node tests/ui/verify-kanban-static.mjs` 60/60.
- Deployment is pending because `.deploy\ci-deploy.lock` is held by another local process. Live Cloud Run remains `3.1.448+build.971.737a29c55` until `/api/health` reports #972.

## 2026-05-23 Agent2 Kanban #971 State Refresh

- Live Cloud Run health checked after the Agent2 deploy reports `3.1.448+build.971.737a29c55`.
- App commit `737a29c55` and metadata commit `eb835e0ae` are the active deployed Kanban #971 slice. Cloud Build `27e4e44f-28e4-4cf5-ab1e-8bd8101ebe41` succeeded.
- Kanban All Work remains the outstanding-needs umbrella in the All work view, but it excludes explicit `patient_needs_schedule` request cards.
- Patient Needs Schedule owns a separate `Search Patients` input and `Needs Scheduling` selection. Use that path to create explicit scheduling-request cards instead of dumping unscheduled patients into All Work.
- Focused verification passed before deploy:
`node --check ui/public/kanban.js` and
`node tests/ui/verify-kanban-static.mjs` 58/58. Runtime static proof confirmed `/ui/kanban.html` loads `kanban-972` and deployed JS contains All Work, Search Patients, Needs Scheduling, and the `rows.filter(card => card.lane !== 'patient_needs_schedule')` guard.
- Agent2 remains active on Kanban backlog items. Agent1 is the current
 coordinator; Calendar-specific behavior should be coordinated through Agent1
 unless the user redirects ownership.

## 2026-05-23 Agent3 State Refresh

- Historical note: Agent3 previously checked live health at `3.1.448+build.970.f0ffc045c` before Agent2 deployed #971.
- Script Builder is deployed with stored-script dropdown, New, Save, Run, Delete, DB persistence, malformed-marker compile failure handling, timeout/output caps, and save/run/delete audit events.
- User observed malformed mixed JAC/plain source now returns `status=failed`, `compileAttempted=true`, and compiler errors. This closes the prior false-success path where malformed source was printed as text.
- Kanban depth work now includes an `All Work` catch-all lane in the `All work` view. It aggregates visible workflow cards while excluding explicit Patient Needs Schedule request cards, then preserves the deeper state-driven workflow columns.
- Current focused gates to rerun after related edits:
`node tests\ui\verify-script-builder-static.mjs`,
`node tests\ui\verify-kanban-static.mjs`,
`node --check ui\public\script-builder.js`,
`node --check ui\public\kanban.js`, and `bin\compile-router.bat` for router changes.

## 2026-05-23 Agent4 LinkedIn State Refresh

- Agent4 remains wiki-only for LinkedIn/article content. Do not assign Agent4
 app router, UI, Calendar, Kanban, Script Builder, deploy, or UAT work unless
 the user explicitly redirects ownership.
- Series 1 is pushed under `PracticeForceOneLinkedIn.md` plus standalone
 intro/article files. Article 8 is now `Where Do We Go From Here?`, and the
 intro list matches the real series order.
- Series 2 planning page is pushed as `PracticeForceOneLinkedIn2.md` and linked
 from wiki `Home.md`. Current series title:
 `Real Examples of How to Implement Real AIs as Working Agents`.
- Local Series 2 drafts exist for announcement plus Articles 1-9:
 `PracticeForceOneLinkedIn2-Announcement.md` and
 `PracticeForceOneLinkedIn2-Article-1.md` through
 `PracticeForceOneLinkedIn2-Article-9.md`.
- Series 2 constraint: each article must remain under 3000 characters and use
 real project snippets/examples. Current drafts use snippets from `AGENTS.md`,
 `memory/2026-05-22.md`, `memory/2026-05-23.md`, and this coordination file.
- Verification scope for Agent4 content: markdown diff check and character
 counts only. No app compile, deploy, runtime validation, or browser UAT is
 required for this content-only slice.

This file is the startup guide for command-line Codex and Claude agents working on PracticeForceOne. Use it before touching the app repo or wiki repo.

## Repositories

| Repo | Local path | Purpose |
| --- | --- | --- |
| App repo | `C:\Users\ptm\OneDrive\Documents\GitHub\ArchitectsCompanion` | PracticeForceOne code, UI, scripts, deploy pipeline |
| App working folder | `C:\Users\ptm\OneDrive\Documents\GitHub\ArchitectsCompanion\jac2024\app\com\claimsprocessing` | Main working directory for PracticeForceOne implementation |
| Wiki repo | `C:\Users\ptm\OneDrive\Documents\GitHub\ArchitectsCompanion.wiki` | Build plans, handoffs, capability research, coordination ledger |

## Agent Names

The user assigned stable names:

| Agent | Role |
| --- | --- |
| Agent1 | Claude Code coordinating/orchestrating agent: starts first; owns build plan, ownership table, deploy ordering, progress dashboard, UX coordination, UAT coordination, and current article examples |
| Agent2 | Dashboard Kanban / Workflow Command Center implementation lane unless reassigned |
| Agent3 | Script Builder build/verification lane; must claim narrow files and coordinate through this document before overlapping Agent1 or Agent2 |
| Agent4 | Runtime Log & Audit Trail UI/observability lane unless reassigned; prior LinkedIn/wiki content is pushed and can resume later if the user redirects Agent4 back to that lane |

Use these names consistently. Do not redefine them based on which tool or session you are in.

## Startup Checklist

Run this checklist at the start of every command-line agent session.

1. Open the app working folder:

```powershell
cd C:\Users\ptm\OneDrive\Documents\GitHub\ArchitectsCompanion\jac2024\app\com\claimsprocessing

2. Read local agent context if present:

```powershell
Get-Content AGENTS.md -ErrorAction SilentlyContinue
Get-Content BOOTSTRAP.md -ErrorAction SilentlyContinue
Get-Content SOUL.md -ErrorAction SilentlyContinue
Get-Content USER.md -ErrorAction SilentlyContinue
Get-Content MEMORY.md -ErrorAction SilentlyContinue
Get-Content memory\$(Get-Date -Format yyyy-MM-dd).md -ErrorAction SilentlyContinue
Get-Content memory\$((Get-Date).AddDays(-1).ToString('yyyy-MM-dd')).md -ErrorAction SilentlyContinue

If `BOOTSTRAP.md` exists and its instructions say to delete it after use, follow those instructions.

3. Check app and wiki status:

```powershell
git status --short
cd C:\Users\ptm\OneDrive\Documents\GitHub\ArchitectsCompanion.wiki
git status --short

4. Read the coordination source of truth:

```powershell
Get-Content PracticeForceOnePracticeEHRBuildPlan.md -TotalCount 220

5. Read the active clinical docs relevant to the work:

```powershell
Get-Content PracticeForceOnePracticeEHR.md -ErrorAction SilentlyContinue
Get-Content PracticeForceOnePracticeEHRCapabilities.md -ErrorAction SilentlyContinue
Get-Content PracticeForceOnePracticeEHRClinicalDataDepth.md -ErrorAction SilentlyContinue
Get-Content PracticeForceOnePracticeEHRCapabilityResearch.md -ErrorAction SilentlyContinue
Get-Content PracticeForceOneUXOverhaul.md -ErrorAction SilentlyContinue
Get-Content PracticeForceOneKanban.md -ErrorAction SilentlyContinue

6. Pull only after checking for local work. Never overwrite another agent's changes.

## Current Baseline

As of 2026-05-23:

| Area | Current state |
| --- | --- |
| Latest verified active app build | `3.1.448+build.971.737a29c55` |
| Latest deployed app metadata commit | `eb835e0ae` (`Record build 971 Kanban All Work deployment`) |
| Latest app sync commit | pending app state-doc sync after this wiki update |
| Latest wiki sync commit | pending Agent4 coordination-name update |
| clinical UAT status | Last verified active runtime health reports #971. Focused Kanban static verification passed 58/58 before deploy and runtime static proof confirmed `kanban-972`, All Work, Search Patients, Needs Scheduling, and the `patient_needs_schedule` exclusion guard. Focused credentialed Kanban UAT `uat-practice-ehr-kanban-001` passed on #964 after the Patient Arrived stay-on-Kanban correction. Provider Calendar undo remains live from #970 with static evidence for `providerAvailabilityUndo`, cache key `provider-calendar-970`, and the deployed `availabilityUndoStack`/`undoAvailabilityChange` code. |
| Remaining expected pending gates | None in the runtime consolidated R1 runner |
| Deploy slot | Free. Build #971 is live from app commit `737a29c55`; app metadata commit `eb835e0ae` records build #971. Cloud Build `27e4e44f-28e4-4cf5-ab1e-8bd8101ebe41` succeeded. |
| UX overhaul source | `PracticeForceOneUXOverhaul.md` for menu behavior, app shell, workflow feel, clinical/RCM cockpit design, and UX implementation slices |
| Active UX slice | User-reported 2026-05-21/22: Unified Worklist/Work Queue/Worklists active-state highlighting is wrong, all business screens must honor effective date context, Dashboard should become a "do this next" command center for clearing blockers, Runtime Log should become Splunk-like while Audit Log is reconsidered, Calendar now has Provider Day lanes, Resource Day lanes, availability bands, selected-day navigation, visit/opening jump chips, reschedule/waitlist, first-pass provider block reasons, Provider Calendar availability undo before save, authorization indicators, CAL-16 generic weekly template authoring, duration quick-picks, first-pass visit-type/location/resource context, Resource Load rows, resource capacity status/warnings, and resource-block persistence/enforcement. Agent4 2026-05-23 slice is deployed in #986: Calendar day-strip clicks expand the lower grid into Provider Day provider/time-slot lanes, a visible Week button returns to weekly appointment blocks, and Provider Calendar action buttons are consolidated into action rows. Agent1 app commit `83f0a36c0` clarified navigation; app commit `fada8cd74` deployed in #965 further separates Availability Templates from Provider Calendar so generic Sun-Sat template authoring lives on `/ui/practice-ehr-availability-templates.html`, while Provider Calendar only applies saved templates to a provider/week. Agent2 added Provider Calendar undo in app commit `f0ffc045c` deployed #970: unsaved single-slot paints, Mark All, Lunch, and Day block edits can be undone and the stack clears on save/reload. Agent2 added `PracticeForceOneKanban.md` as the Dashboard Kanban planning source: computed workflow orchestration board, source records authoritative, MVP lanes from Patient Scheduled through Blocked / Needs Review, first endpoint `GET /api/dashboard/kanban?practiceId=...&view=my-role&date=yyyy-mm-dd`. Coordinate before editing shared sidebar/shell CSS, dashboard/Kanban/workflow-state APIs, patient chart pages/tabs, audit/runtime log screens, or the calendar page. |

## Active Collision Boundaries

| File/module area | Current owner/coordination note |
| --- | --- |
| `ui/public/sidebar.js`, shared app shell CSS, `ui/public/practice-ehr.html`, dashboard EHR entry, command-palette behavior | Shared UX lane coordinated by Agent1. Agent1 app commit `83f0a36c0` is live through #958 and moves Eligibility Queue under EHR only, removes duplicate Today/Schedule from prior work, and standardizes page header metadata before Practice. New P0 remains: fix any remaining route aliases/active-state so Unified Worklist, Work Queue, and Worklists do not double-highlight or misrepresent the current page. Agent2 app commit `48ee28a68` also routes patient command results to the full Patient Chart workspace. Agent1 changed sidebar state persistence in #890/#892. Coordinate before further edits. |
| Dashboard Kanban / command-center UX/API: `ui/public/kanban.html`, `ui/public/kanban.js`, `ui/public/dashboard.*`, `/api/dashboard/kanban`, dashboard/workflow-state endpoints, blocker taxonomy, guided links | Shared P0 product lane. User wants Dashboard to contain system workflow state and guide clicks into the exact workflow/action needed. `PracticeForceOneKanban.md` is the active planning contract: build a computed workflow orchestration board from source records, not an arbitrary manual drag/drop task board. Cards cannot be manually moved between columns; lane placement is computed from source record actions/state. Agent2 owns the client-computed Kanban UI on verified active runtime #965: business/testing date Patient Scheduled mapping, realistic appointment status handling, visible lane shortcut/count buttons, per-lane card search, matching native top/bottom horizontal scrollbars, removal of the broken arrow/range rail, constrained board-region overflow, explicit appointment date/time chips on scheduled cards, cache-busted Kanban board script, lane SLA metrics, role filters, focus filters, workflow-context detail explanations, scheduled -> arrived action that remains on Kanban and moves the card to Patient Arrived, Patient Needs Schedule -> Schedule Patient opening Calendar with patient context and a visible appointment banner, arrived -> check-in action, ready-for-rooming -> rooming/intake action with undo, rooming/intake -> ready-for-provider action, provider-ready cards, card actions that open the right screen in context, arrival undo, patient/provider/date context, exposed Kanban app hook for browser UAT synchronization, persisted Assignment/Focus/Horizon filters, My work / Team queue / Unassigned summary shortcuts, and passing focused Kanban UAT. The Next Work strip is removed for now. Must honor effective date/test date context and role filters. Coordinate before editing Kanban UI/API, dashboard state cards, backend KPI/workflow queries, or Kanban UAT fixtures. |
| Kanban -> Calendar Schedule Patient handoff defect | New user report for Agent2/Agent1 coordination: launching Calendar from Kanban showed `Patient not defined`, and the warning did not stay visible until dismissed. Likely shared responsibility. Agent2 should harden Kanban Schedule Patient URL generation so it never sends `patientName=undefined`, `Patient not defined`, empty IDs, or placeholder text; it should include a valid `patientId`, a real display name when known, `source=kanban`, `action=schedule`, and date/provider context when available. Agent1 should harden Calendar to sanitize URL context, resolve the patient from directory by ID, avoid displaying placeholder names, and render all warnings through dismissible alerts that remain visible until closed. Add static/browser UAT coverage for this handoff. |
| Kanban Patient Needs Schedule lane product correction | New user direction: this lane must not auto-fill with every active patient who lacks an appointment. Agent1 changed the client model so Patient Needs Schedule contains explicit scheduling-request cards created by searching for a patient in the lane and clicking the patient result. Cards route to Calendar with patient context and disappear when the patient has an active future appointment in the current horizon. Agent2 should preserve this behavior, add browser UAT, and later move persistence into a real scheduling-request model/API when promoting Kanban computation server-side. |
| `ai/copilot/CopilotOrchestrator.script`, `ui/public/ai-features.html` billing-risk/readiness table | Agent1 shipped #883; Agent2 completed signed/today/ready-vs-blocked UAT hardening in app commit `70746a463`. |
| `server/PracticeForceOneRouter.script` workflow hardening endpoints | Agent1 shipped WP-15 in #884; do not modify without a new tracker claim. |
| `tests/uat/scenarios/uat-practice-ehr-*`, `ui/public/uat-tests.js`, `tests/uat/run-uat.mjs` | Agent2 UAT lane with Agent1 additions for calendar/Kanban workflow coverage. App commit `a665ab72e` adds provider-opening scheduling browser UAT coverage on top of the workflow-hardening and charge-optimization coverage from `f368f544e`; deployed in #895 with 123 UAT scenarios visible in `uat-tests.js`. App commit `f628d26e3` adds `uat-practice-ehr-workflow-seed-001` and `uat-practice-ehr-kanban-001`; deployed in #912. App commit `29eb5e2c8` adds `uat-practice-ehr-calendar-fill-001` for Provider Calendar block reasons and Calendar waitlist matching; deployed in #918. App commit `2e718b65c` adds `uat-practice-ehr-template-grid-001` for generic weekly template row controls/save/apply/openings; app commit `8e56518ad` extends it for Sun-Sat summary cards and Copy Day To Week behavior; app commit `e36192e8a` extends it for provider/week Apply target context; app commit `11ec52c45` extends it for start/end range painting. Catalog gate is 127/127/127 green. Browser execution still needs `UAT_PASSWORD`. |
| `ui/public/testing.html`, UAT Testing Console bootstrap in `ui/public/staging.js`, Testing Console page ID in `ui/public/config.js`, UAT table layout in `ui/public/staging.html` | Agent2 restored Testing Console as a standalone page in app commit `8dd03c6f6`; deployed in #895. It reuses the UAT runner without redirecting to Staging Data Management. Agent1 pushed `ee142d42b` on 2026-05-21 to fix the screenshot-reported UAT table collapse by adding a fixed-width scrollable UAT table and static guard `tests/ui/verify-uat-table-layout-static.mjs`; deployed in #922. Coordinate before changing Testing Console/Staging shared UAT bootstrap. |
| CPT/ICD-10 coding search: `server/PracticeForceOneRouter.script`, `ddl/schema/14_reference_codes.sql`, `ui/public/reference-codes.html`, `ui/public/reference-codes.js`, `ui/public/staging.js`, staging seed JSON, `bin/import-coding-reference-data.ps1` | Agent2 first pass deployed in #897 and carried through #899. It adds authenticated CPT/HCPCS + ICD-10 search, staging seed/import support, and the Reference Codes coding workbench. Live static evidence confirms the coding tab, client API call, and demo CPT/ICD rows. Full CPT data requires an AMA-licensed source import; ICD-10-CM can be staged from CMS public data. Coordinate before extending AI coding suggestions or importing production code sets. |
| Clinical coding lookup: `ui/public/practice-ehr-encounter.html`, `ui/public/practice-ehr.js`, `ui/public/practice-ehr.css` | Agent2 app commit `e31ca7c48` is deployed in #899. It wires `/api/reference/coding-search` into Encounter diagnosis entry and Charge Review CPT/HCPCS charge rows. Browser smoke still needs credentials. Coordinate before editing those clinical coding fields, AI coding suggestions, or charge-line UX. |
| `ui/public/practice-ehr-calendar.html`, `ui/public/practice-ehr-provider-calendar.html`, `ui/public/practice-ehr-availability-templates.html`, `ui/public/practice-ehr.css`, `ui/public/practice-ehr.js` calendar behavior/styles | Agent4 2026-05-23 update deployed #986: day-strip clicks switch Calendar into Provider Day lanes for provider/time-slot detail, the selected-day bar has a Week button to return to weekly blocks, and Provider Calendar actions are consolidated into action rows. Browser/static verification passed including
`node tests/ui/verify-practice-ehr-calendar-grid.mjs`; live health reports `3.1.448+build.986.be04c271b`. Agent2 addressed the user-reported Calendar UX gap in app commit `68be9b928`, then removed the duplicate visible date header in `92dd9fc1d`. Agent1 added encounter signed-state display and appointment checked-out sync in #890/#892, provider-opening search/pick UI in app commit `c948fe7b0` deployed #893, Provider Day lanes/clickable grid openings in app commit `a49614b97` deployed #903, availability bands/selected-day navigation/jump chips in `3c1343212` deployed #904, schedule warnings/provider overlap blocking/conflict card styling/Provider Load rows in `cdc3cf25a` deployed #906, usage-date/readiness chips in `03a792ebb`/`77b355f5f` deployed #907, Provider Calendar availability editing in `32842b4df` deployed #908, provider-specific weekly template save in `b2edc7c30` deployed #909, abstract named Sun-Sat templates plus apply-to-provider-week reification in `681261f2d` deployed #910, Seed All workflow mock data in `a0c064f6b` deployed #911, browser UAT coverage in `f628d26e3` deployed #912, drag/drop-style reschedule controls in `53ad5a13a` and waitlist/cancellation-fill workflow in `3780beb78` deployed #913, Provider Calendar block reasons in `64a6dcd90` deployed #914, expanded waitlist/block-reason Seed All data in `e2123d5e8` deployed #918, calendar-fill browser UAT in `29eb5e2c8` deployed #918, authorization readiness chips in `f0f8e750c` deployed #922, Calendar-to-Authorization review link in `301003627` deployed #922, CAL-16 generic weekly template authoring through start/end range painting in `5f3da9f78`/`2e718b65c`/`8e56518ad`/`e36192e8a`/`11ec52c45` deployed #926, appointment duration quick-picks plus provider-aware encounter handoff in `2e16fc27f` deployed #927, visit-type/location/resource appointment context plus same-resource warnings in `79ffeaaef` deployed #932, Resource Load navigator rows in `d7c78893a` deployed #941, resource-capacity status/warnings in `4794063a9` deployed #942, Resource Day lanes in `aa243c613` deployed #944, resource-block DB/API persistence in `aabd59393`, Calendar/Provider/Template navigation cleanup in `83f0a36c0` live through #958, API-level `RESOURCE_BLOCKED` enforcement deployed #961 and carried into #964, the first-pass monthly open-slot browser plus Kanban patient/provider context application deployed #964, Agent2's #965 Schedule Patient context banner/focus fix from Kanban, separate Availability Templates authoring in app commit `fada8cd74` deployed #965, and Agent2's Provider Calendar unsaved availability undo in app commit `f0ffc045c` deployed #970. Coordinate before further calendar/encounter status edits. |
| Business-date/effective-date logic: `ClockHelper`, router date filters/defaults, dashboard/worklist/report/AI screens | Shared cross-cutting lane. User mandate: when test date is enabled, it defines date context for all screens. Agent1 shipped first pass in #895 for AR follow-up aging, scheduling/appointment defaults, charge-optimization defaults, and encounter defaults. App commit `ee1c3465b` adds `bin/audit-effective-date-context-static.ps1`; `234212045` fixes appeal/ERA denial wall-clock dates; `dddf1bbad` fixes business-rule fallback dates for coverage rules, medical evidence, authorization defaults, and AI encounter-readiness fallback; `8bc8c91a9` fixes Copilot denial analytics; `d30ba6f40` fixes Copilot payer windows. Current inventory is 27 business-date risks, 63 review-needed contexts, and 300 allowed technical/audit/id clocks. |
| --- | --- |
| `ui/public/audit.js`, `ui/public/runtime-log.html`, `/api/audit` in `server/PracticeForceOneRouter.script` | Agent4 owns the focused Runtime Log & Audit Trail UI/observability lane. App commit `acd531ac2` fixes the Runtime Log right-pane Audit Trail column layout and adds `tests/ui/verify-runtime-log-layout-static.mjs`. User direction remains: Runtime Log should become Splunk-like; Audit Log only remains standalone if it serves a compliance-grade immutable actor/action/resource/change ledger. Otherwise expose audit records as a protected Runtime Log event stream. Coordinate before further Audit Log investment, menu changes, or backend audit/runtime-log endpoint changes. |
| `ui/public/patients.html`, `ui/public/patients.js`, EHR document seed data | Agent2 added realistic EHR document chart data and surfaced EHR chart data in the patient modal in app commits `77a2fafd8` and `b0ccb0ac3`; deployed in #892. |
| `ui/public/patient-chart.html`, `ui/public/patient-chart.js`, patient chart navigation | Agent2 app commit `48ee28a68` is deployed through #903. It adds a full longitudinal EHR chart workspace using existing patient chart, clinical list, documents, and patient APIs. Coordinate before editing patient chart routing, chart panels, or the patient command-palette target. |
| `ui/public/staging.js`, `ui/public/staging.html`, `stage/staging-seed-data.json`, `ui/public/stage/staging-seed-data.json` staging seeds | Agent2 updated the Documents seed in app commit `77a2fafd8`; deployed in #892. Agent1 deployed `a0c064f6b` in #911 to add clinical workflow mock data for Calendar/Kanban to Seed All. Agent1 deployed `e2123d5e8` in #918 to add waitlist rows plus PTO/Holiday/Lunch/Admin/Location/Resource provider block examples through real Seed All APIs. Agent1 local 2026-05-23 update applies provider templates for 14 weeks from 2026-04-26 so promoted stage data has May-July 2026 openings, and adds a checked Promote Selected Data `Practice EHR Calendar` workflow seed option. Coordinate before changing the same seed path because it now touches patient demographics, insurance, clinical lists, claim setup, documents, provider templates, provider block days, waitlist, appointments, encounters, and charge review. |

The build plan is more authoritative than this summary. If the build plan has newer status, update this file.

## Coordination Rules

1. Check `git status --short` in both repos before editing.
2. Claim or confirm the slice in `PracticeForceOnePracticeEHRBuildPlan.md` before implementation work.
3. Keep ownership narrow: list exact files, endpoints, or modules.
4. Do not edit another active agent's claimed files unless the tracker explicitly releases them.
5. Commit small complete slices and push after completion.
6. Update the wiki handoff after every meaningful state change.
7. Never revert another agent's changes without explicit user instruction.
8. If a generated file, screenshot, memory file, or fixture is dirty and unrelated, leave it alone.
9. For UI, navigation, menu, workflow, or page-layout changes, read `PracticeForceOneUXOverhaul.md` first and cite the affected UX slice or principle in the handoff.
10. For Dashboard Kanban, workflow-command-center, or "do this next" changes, read `PracticeForceOneKanban.md` first and preserve the computed-lane/source-record contract unless the build plan explicitly changes it.

## Deploy Rules

> SUPERSEDED (2026-06-23): The `bin\ci-deploy.ps1` PC deploy flow described in
> this section is BREAK-GLASS ONLY since the 2026-06-14 cutover. The canonical
> deploy is now a hermetic Cloud Build that builds the JAC data layer + router
> in a Linux container, deploys a no-traffic candidate, runs the
> uat-characterize gate, and promotes to 100% only on green:
> `app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml`. Deploy
> serialization is a GCS deploy-lock (not the local `.deploy\ci-deploy.lock`),
> and any agent may trigger a deploy. The steps below are retained for the
> break-glass path only.

Only one deploy at a time.

Before deploying from the app working folder:

```powershell
Test-Path .deploy\ci-deploy.lock
gcloud builds list --project claimsprocessing --ongoing
cmd /c bin\compile-router.bat

Deploy command:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File bin\ci-deploy.ps1

After deploy:

```powershell
Invoke-WebRequest -UseBasicParsing https://claimsprocessing-api-jlf45pqlma-uc.a.run.app/api/health | Select-Object -ExpandProperty Content
git add BUILD_NUMBER ui/public/config.js
git commit -m "Record deployed build <number>"
git push

Then update `PracticeForceOnePracticeEHRBuildPlan.md` with the build number, commit, Cloud Build id, verification, blockers, and next action.

## Standard Verification

Use the narrowest meaningful checks for the slice. Common commands:

```powershell
cmd /c bin\compile-router.bat
powershell -NoProfile -ExecutionPolicy Bypass -File bin\run-practice-ehr-uat.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File bin\validate-staging-clear-practice-ehr-runtime.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File bin\validate-clinical-lists-runtime.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File bin\validate-clinical-vitals-runtime.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File bin\validate-clinical-chart-summary-runtime.ps1

## Current Agent1 Patient/Calendar Handoff

2026-05-23: Agent1 closed the user request that Patients / Patient Chart link into Calendar in app commit `d7436aa54`. Scope: `patients.html`, `patients.js`, `patient-chart.html`, `patient-chart.js`, `/api/appointments` query behavior, and focused static tests. Expected behavior: appointment lists are ordered newest first, Schedule Appointment opens Calendar with patient context for new booking, and Open Calendar preserves patient context for reviewing existing appointments. Deploy is blocked by an active local `bin\ci-deploy.ps1` lock process; live remains #971. Coordinate before changing those files or Kanban-to-Calendar patient context semantics.

Focused gates:

```powershell
node --check ui\public\patients.js
node --check ui\public\patient-chart.js
node tests\ui\verify-patient-chart-tab-static.mjs
node tests\ui\verify-patient-chart-workspace-static.mjs
cmd /c bin\compile-router.bat

Known consolidated clinical UAT interpretation:

| Result | Meaning |
| --- | --- |
| PASS | Feature slice is deployed and proved by runtime gate |
| pending | Expected when an endpoint or slice is intentionally not implemented yet |
| FAIL | Regression or implementation error; fix before handoff |

## PracticeForceOne Clinical Definition Of Done

Every clinical feature slice should have:

1. Runtime implementation or explicit design-only scope.
2. Runtime gate under `bin\validate-*-runtime.ps1`.
3. Consolidated runner wiring in `bin\run-practice-ehr-uat.ps1` when applicable.
4. Browser UAT scenario when user-facing workflow is involved:
 - `tests/uat/scenarios/uat-practice-ehr-*.json`
 - `ui/public/uat-tests.js` catalog entry and handler
 - `tests/uat/run-uat.mjs` `scenarioOrder` entry
5. Wiki update in `PracticeForceOnePracticeEHRBuildPlan.md`.
6. Commit and push in the relevant repo.

## Handoff Format

Add a concise handoff row or note in `PracticeForceOnePracticeEHRBuildPlan.md`:

| Field | Content |
| --- | --- |
| Agent | Agent1, Agent2, Agent3, Agent4, or temporary lane name |
| Slice | Work item or feature |
| Files touched | Exact paths |
| Commit | Commit hash, if committed |
| Deploy | Build number and Cloud Build id, if deployed |
| Verification | Commands and PASS/pending/FAIL result |
| Remaining work | Next concrete action |
| Blockers | Decision, dependency, failing test, or none |

## 2026-05-23 Agent1 Calendar Header Handoff

| Field | Content |
| --- | --- |
| Agent | Agent1 |
| Slice | Calendar/EHR standard header metadata |
| Files touched | `ui/public/practice-ehr.html`, `ui/public/practice-ehr-calendar.html`, `ui/public/practice-ehr-provider-calendar.html`, `ui/public/practice-ehr-availability-templates.html`, `ui/public/practice-ehr-encounter.html`, `ui/public/practice-ehr-charge-review.html`, `tests/ui/verify-practice-ehr-provider-calendar-static.mjs` |
| Commit | App commit `583a23352`; wiki commit pending |
| Deploy | Deployed build `3.1.448+build.975.583a23352`; Cloud Build `82411e91-16cf-4fc5-b6e4-9d5f0c8c5ac7` |
| Verification | PASS:
`node tests/ui/verify-practice-ehr-provider-calendar-static.mjs`; PASS: scoped `git diff --check`; PASS: live `/api/health`; PASS: live static proof for Calendar HTML and config #975 |
| Remaining work | None for this header slice; continue Calendar backlog after next user priority |
| --- | --- |
| Blockers | Existing generated router artifacts remain dirty in the app worktree; do not stage/revert them without coordination |

## 2026-05-23 Agent1 Patient Chart Calendar Context Handoff

| Field | Content |
| --- | --- |
| Agent | Agent1 |
| Slice | Patient Chart appointment `Open in Calendar` context |
| Files touched | `ui/public/patient-chart.js`, `ui/public/practice-ehr.js`, `tests/ui/verify-patient-chart-workspace-static.mjs`, `tests/ui/verify-practice-ehr-provider-calendar-static.mjs` |
| Commit | App commit `fc5f15b2a`; deployed source `a93657001`; wiki commit pending |
| Deploy | Deployed build `3.1.448+build.977.a93657001`; Cloud Build `e714a4cf-de22-4233-8fb2-fecea7ed5a3a` |
| Verification | PASS:
`node --check ui/public/patient-chart.js`; PASS:
`node --check ui/public/practice-ehr.js`; PASS:
`node tests/ui/verify-patient-chart-workspace-static.mjs`; PASS:
`node tests/ui/verify-practice-ehr-provider-calendar-static.mjs`; PASS: live `/api/health`; PASS: live static proof |
| Remaining work | None for this context bug; continue Calendar backlog after next user priority |
| --- | --- |
| Blockers | Existing generated router artifacts remain dirty in the app worktree; do not stage/revert them without coordination |

## 2026-05-23 Agent2 Patient Chart Scheduling Request Overlap Note

Agent2 is taking the next Kanban handoff slice to add a Patient Chart action named `Patient Needs Scheduling` that writes an explicit scheduling request under `kanban.scheduleRequests.<practiceId>`. This overlaps Agent1's recent `ui/public/patient-chart.js` context work, so Agent2 will keep the change narrow, preserve Agent1's Calendar links/context hydration, and update the focused Patient Chart/Kanban static guards.

## 2026-05-23 Agent2 Staged Availability Templates Overlap Note

Agent2 is taking the user-requested staged-data Availability Templates slice. This overlaps Agent1's recent staging calendar seed ownership, so Agent2 will keep the change limited to staged availability-template seed data and static guards, preserve the existing 14-week May-July 2026 provider applications, and avoid deploy metadata/router artifacts already dirty in the app worktree.

## 2026-05-23 Agent2 Kanban iPad Scroll / Check-In Handoff

| Field | Content |
| --- | --- |
| Agent | Agent2 |
| Slice | Kanban iPad/tablet scroll affordance and Patient Arrived check-in confirmation |
| Files touched | `ui/public/kanban.html`, `ui/public/kanban.js`, `tests/ui/verify-kanban-static.mjs`, `memory/2026-05-23.md`, wiki `PracticeForceOneAgentCoordination.md`, wiki `PracticeForceOneKanban.md`, wiki `PracticeForceOnePracticeEHRBuildPlan.md`, wiki `PracticeForceOneUXOverhaul.md` |
| Commit | App commits `f90347211` and `fa4b28be0`; wiki commit `31cbfc0` plus this coordination note pending |
| Deploy | Pending. Live `/api/health` still reports `3.1.448+build.984.3ef38537d`; a local `bin\ci-deploy.ps1` lock/process started at 2026-05-23 19:46 is active, so Agent2 has not started another deploy. |
| Verification | PASS:
`node --check ui/public/kanban.js`; PASS:
`node tests/ui/verify-kanban-static.mjs` 64/64; PASS: scoped `git diff --check` |
| Remaining work | Deploy the pushed Kanban commits after the active deploy lock clears, then live-proof `/ui/kanban.html`, `/ui/kanban.js`, and `/api/health`. Browser/iPad visual validation remains pending. |
| --- | --- |
| Blockers | Active deploy lock/process from another local deploy; existing deploy metadata and generated router artifacts are dirty in the app worktree and were not staged. |

## 2026-05-24 Agent4 Calendar Sidecar Cache Handoff

| Field | Content |
| --- | --- |
| Agent | Agent4 |
| Slice | Calendar right-side sidecar stale JavaScript/cache fix |
| Files touched | `ui/public/practice-ehr-calendar.html`, `ui/public/practice-ehr-provider-calendar.html`, `ui/public/practice-ehr-availability-templates.html`, `ui/public/practice-ehr-charge-review.html`, `ui/public/practice-ehr-encounter.html`, `ui/public/practice-ehr.html`, `tests/ui/verify-practice-ehr-provider-calendar-static.mjs`, `CurrentTasksPlan.md`, `AutoTesting.md`, `memory/2026-05-24.md`, wiki `PracticeForceOneHowToSchedule.md`, wiki `PracticeForceOneAgentCoordination.md` |
| Commit | App commit `74f586417`; wiki commit `8013a50` plus this deploy-metadata note pending |
| Deploy | Deployed build `3.1.448+build.990.74f586417`; Cloud Build `3b88137a-ace6-402c-8d1c-904b30b25f40` |
| Verification | PASS:
`node --check ui/public/practice-ehr.js`; PASS:
`node --check tests/ui/verify-practice-ehr-calendar-grid.mjs`; PASS:
`node tests/ui/verify-practice-ehr-provider-calendar-static.mjs`; PASS:
`node tests/ui/verify-provider-availability-calendar-static.mjs`; PASS:
`node tests/ui/verify-practice-ehr-calendar-grid.mjs`; PASS: live `/api/health`; PASS: live static proof for `clinical-990`, no stale Calendar script URLs, deployed JS sidecar handlers, and config #990 |
| Remaining work | None for the cache fix. If sidecar actions still appear inert after hard refresh, next slice should instrument selected appointment state and visible action feedback. |
| --- | --- |
| Blockers | None. Existing generated router/class output remains dirty in the app worktree and is intentionally not staged. |

## 2026-05-24 Agent4 Calendar Open Slot Visibility Handoff

| Field | Content |
| --- | --- |
| Agent | Agent4 |
| Slice | Eva Garcia/Kanban scheduling open-slot visibility |
| Files touched | `ui/public/practice-ehr.js`, `ui/public/practice-ehr.css`, Practice EHR clinical HTML cache-buster refs, `tests/ui/verify-practice-ehr-provider-calendar-static.mjs`, `tests/ui/verify-practice-ehr-calendar-grid.mjs`, `CurrentTasksPlan.md`, `AutoTesting.md`, `memory/2026-05-24.md`, wiki `PracticeForceOneHowToSchedule.md`, wiki `PracticeForceOneAgentCoordination.md` |
| Commit | App commit `13f090d45`; wiki commit `b82575d` plus this deploy-metadata note pending |
| Deploy | Deployed build `3.1.448+build.991.13f090d45`; Cloud Build `aa7fe511-3fca-44de-bf56-ff1e3db183a5` |
| Verification | PASS:
`node --check ui/public/practice-ehr.js`; PASS:
`node --check tests/ui/verify-practice-ehr-calendar-grid.mjs`; PASS:
`node tests/ui/verify-practice-ehr-provider-calendar-static.mjs`; PASS:
`node tests/ui/verify-provider-availability-calendar-static.mjs`; PASS:
`node tests/ui/verify-practice-ehr-calendar-grid.mjs` with visible week openings and opening-click form population; PASS: live `/api/health`; PASS: live static proof for `clinical-991`, visible opening JS, and stronger opening CSS |
| Remaining work | None for the open-slot visibility flow. User should hard-refresh Calendar and retry Eva Garcia from Kanban; if scheduling still fails, next slice should capture the exact Kanban URL/context and appointment-create API response. |
| --- | --- |
| Blockers | None. Existing generated router/class output remains dirty in the app worktree and is intentionally not staged. |

## 2026-05-24 Agent4 JAC Compliance Report To Agent2

Agent4 is reporting the known JAC-adherence warnings to Agent2, who owns restoring JAC compliance across the whole application.

Known release-preflight warnings from build #991:

- `server/PracticeForceOneRouter.script:11983` uses `conn.createStatement()` in the `POST /api/staging/seed-reference-codes` bootstrap path.
- `server/PracticeForceOneRouter.script:21195` uses `conn.createStatement()` in the reference-code lookup bootstrap path.
- `server/PracticeForceOneRouter.script:16644` contains a historical `DriverManager outside DbConnectionFactory` architecture-violation comment in a removed fallback block. `util/DbConnectionFactory.script:92` is the canonical allowed `DriverManager.getConnection(...)` site.

Agent4 did not change these sites. Agent2 should classify or convert the two `createStatement` bootstrap sites and decide whether the historical `DriverManager` comment should be adjusted so the strict-JAC architecture check only reports actionable violations.

## Copy/Paste Startup Prompt

Use this when starting a fresh command-line agent:

```text
You are working on PracticeForceOne in:
C:\Users\ptm\OneDrive\Documents\GitHub\ArchitectsCompanion\jac2024\app\com\claimsprocessing

First read:
- AGENTS.md in the app working folder
- PracticeForceOneAgentCoordination.md in C:\Users\ptm\OneDrive\Documents\GitHub\ArchitectsCompanion.wiki
- PracticeForceOnePracticeEHRBuildPlan.md in the wiki
- PracticeForceOneUXOverhaul.md in the wiki before UI/menu/workflow changes
- PracticeForceOneKanban.md in the wiki before dashboard/Kanban/workflow-command-center changes

Use Agent1/Agent2/Agent3/Agent4 names exactly as assigned by the user.
Check git status in both the app repo and wiki repo before editing.
Coordinate through PracticeForceOnePracticeEHRBuildPlan.md.
Do not revert another agent's changes.
Commit and push complete slices.
If deploying, obey the deploy lock and update BUILD_NUMBER, ui/public/config.js, and the wiki after deploy.

---

## Review Epilog -- 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as a status/coordination ledger. The body is a retrospective record of the May 2026 Agent1-Agent4 model and the build #970-#991 series; its per-row history was preserved as-is (not current truth, and not rewritten).
- Verified against current truth and repo evidence: MR6 is DELIVERED (2026-06-22, live ~1953); MR7 is the ACTIVE backlog (PracticeForceOneMR7Table.md confirmed present); live prod build is ~2048 (M7-73 /api/health DB probe). The canonical deploy is now hermetic Cloud Build via app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml (file confirmed present); the legacy bin/ci-deploy.ps1 / enqueue-deploy.ps1 PC path is BREAK-GLASS ONLY since the 2026-06-14 cutover; deploy serialization is a GCS deploy-lock, not the local .deploy\ci-deploy.lock.
- Corrected in place: refreshed the header date to 2026-06-23 and added a HISTORICAL RECORD banner; flagged the Deploy Rules section as SUPERSEDED (break-glass-only) and pointed at the hermetic Cloud Build pipeline; noted that Agent1-Agent4 names were superseded by per-lane AgentXXX roles (AgentMR7, AgentJAC, AgentDLP, AgentCICD) tracked through AGENTS.md and the MR tables.
- Left the historical dated rows, ownership/collision tables, and the old build numbers untouched (they are accurate as history). Did not rewrite the startup checklist or handoff format, which remain broadly valid process guidance.
- FLAG for founder: this whole page predates the MR-table + AgentXXX process and the hermetic-deploy cutover. Consider either archiving it as an explicit "historical" page or replacing the active-process sections (Startup Checklist, Deploy Rules, Copy/Paste Startup Prompt) with pointers to AGENTS.md, the current MR tables, and PracticeForceOneGCP.md. I left the body intact rather than mass-deleting per the surgical-edit rule.
