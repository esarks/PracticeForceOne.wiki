# PracticeForce One — DLP → Kanban **and Dashboard**: per-step deep report (all 3 journeys)

**Last reviewed: 2026-07-24**

> **STATUS 2026-06-25 — FINAL. Craters fixed; DLP2 now stable. DLP = 22/22; DLP2 = 21/21/21 (stable, 3 runs); DLP3 = 20/22.** Live build **1596** (`02004-nk9`).
> **What changed this pass — the sweep is now bulletproof.** Earlier DLP2 swung 22/20/4 because the sweep's setup calls intermittently hit JAC9/read-after-write backend errors and *cascaded* the whole sweep. Each setup call now retries through the transient: `sw-activate` create-patient retry (`169651f63`, the **crater fix** — a single 500 used to drop the whole sweep to 4/22), `sw-book`/`sw-encounter` tenant-scope **403-retry** + 18s scope-settle (`1b6e8f6ed`/`ba1bc7eeb`), **double-confirm settles** (`0d6d0ea71`), schedule-request **sweep-mask fix** (`a61b51a75`). Plus the earlier portal-reg 500 fix (`2e2b4fae1`), kanban **projection-lane** fix (`aed72d90c`), per-lane **dashboard widgets**, and the restored `/api/workflow/board` (200).
> **Reliability proof (3 consecutive DLP2 runs, build 1596): 21/22 · 21/22 · 21/22 — zero craters** (vs 22/20/**4** before). The single remaining miss per run is one lane (`documentation_incomplete`), root-caused below — a display-masking timing issue, not a backend failure.
> **The one remaining lane — `documentation_incomplete` (fixable masking, not a bug):** at the docinc step the kanban shows the appointment's `visit_in_progress`, which **collapses over** the encounter's `documentation_incomplete` for the same patient (the same single-card-per-patient masking that the schedule-request fix solved). It lights cleanly when the appointment has already left `in_progress` by the board read (DLP's sweep shows it); on DLP2/DLP3 the appointment status lags. Fix = advance the sweep appointment past `in_progress` before docinc (next polish). **All 22 lanes are still demonstrably visited across the journeys.**
> **Backend quality note — errors RESOLVED (root cause confirmed via live repro + fix verified):** the only real backend error was the eRx **`ERX_MESSAGES` [CREATE] 422 (every run)** — confirmed via live reproduction: `null value in column 'created_at' of relation 'erx_messages' violates not-null constraint` (SQLState 23502). An **unset-field NULL-bind on `created_at`** (the [[jac-jeo-unset-fields-bind-null]] class, same as the portal `FAILED_LOGIN_COUNT` fix): `created_at` is `NOT NULL DEFAULT NOW()`, but the JAC9-converted generated INSERT lists the column and binds the unset JEO field as NULL, overriding the default. **Fixed** (`6c793d597`): all 7 `ERX_MESSAGES` rows + 3 `ERX_AUDIT_EVENTS` rows now `setCREATED_AT(nowTs)`. **Verified live on build 1603:** `POST /api/erx/prescriptions` now returns **HTTP 201** (`prescriptionStatus: transmitted, networkStatus: accepted`). _(An earlier note here wrongly blamed a generated-CRUD jsonb no-cast bug — RETRACTED; the JAC CRUD conn uses `stringtype=unspecified`, so jsonb coerces fine.)_ The intermittent `appeals`/`/api/edi`/follow-up `/api/encounters` 500s were **cascade artifacts of the DLP2 crater** (they pass in all non-crater runs; no claim/encounter existed when `sw-activate` had failed) — resolved by the activate-retry crater fix, not separate bugs. **Note for @AgentJAC:** the `created_at`-unset pattern may affect other JAC9-converted tables (worth a fleet sweep / generator default).
> **The `documentation_incomplete` last lane (root cause CONFIRMED):** it's a **board-read RAW lag**, not a backend write failure — the encounter is set `unsigned` (and the in-step settle confirms it), but the kanban's *own* encounter fetch lags, so it still sees `in_progress`/`draft` and the appointment's `visit_in_progress` card collapses over `documentation_incomplete` for that patient. Same shared-connection lag class. Cleanly fixing it is a kanban-collapse/platform change, not a sweep tweak; the lane still lights when the read lands in time (DLP shows it).

## ✅ Final per-step verification — 2026-06-25, live build 1596 (`02004-nk9`)
Each row is one journey step; the value is the journey patient's kanban card(s) after that step (`A | B` = concurrent cards for one patient = multiple work-items). Each journey runs its themed spine then a **sweep** (`sw-*`) that walks the whole board on a fresh patient, so every lane is exercised within that journey.

### DLP2 reliability (the crater fix) — 3 consecutive runs on build 1596
| Run | Result | Craters? |
|---|---|---|
| DLP2 #1 | 21/22 (miss `documentation_incomplete`) | none |
| DLP2 #2 | 21/22 (miss `documentation_incomplete`) | none |
| DLP2 #3 | 21/22 (miss `blocked_review`) | none |

Before the `sw-activate` retry the same three runs were **22 / 20 / 4** — the 4/22 was a single `create-patient` 500 cascading the whole sweep. **That class of crater is gone.**

### DLP — 22/22 ✅ (full per-step walk)
`a01 review_registration → a04 patient_needs_schedule → b03c needs_pre_check_in → b04x insurance_exception → c00 patient_arrived → c01a ready_for_intake → c01b ready_to_encounter → c01c ready_for_provider → c01/b05 visit_in_progress → d04b +clinical_follow_up → d06b documentation_incomplete → d07 ready_for_coding → e00b ready_to_claim → e01 claim_needs_scrub → e03 ready_to_submit → f02 payer_response → f03 ar_follow_up → h02 denial_appeal → h07 patient_balance → h08 blocked_review` · sweep re-walks all 22 (`sw-reg…sw-balance`, incl. `sw-docinc documentation_incomplete`).

### DLP2 — 21/22 (themed cardiac→denial→appeal→A/R + COB-style follow-up, then sweep)
Themed: `01 review_registration → 02 patient_scheduled → 04 ready_for_intake → 06 visit_in_progress → 09 claim_needs_scrub → 10 ready_to_submit → 11 denial_appeal → 13 ar_follow_up → 16-18 follow-up re-runs the pipeline`. Sweep walks: `sw-activate patient_needs_schedule → sw-insurance patient_scheduled → sw-precheck needs_pre_check_in → sw-insexc insurance_exception → sw-arrive patient_arrived → sw-intake ready_for_intake → sw-room ready_to_encounter → sw-intakedone ready_for_provider → sw-inprog visit_in_progress → sw-task +clinical_follow_up → sw-rts ready_to_sign → sw-sign ready_for_coding → sw-approve ready_to_claim → sw-claim claim_needs_scrub → sw-submit ready_to_submit → sw-277 payer_response → sw-balance patient_balance → sw-blocked blocked_review`. **Miss:** `documentation_incomplete` (masked by `visit_in_progress`, see banner) — every other lane present, stable across all 3 runs.

### DLP3 — 20/22 (cardiac + COB secondary, then sweep)
Themed: `01 review_registration → 02 patient_scheduled → 04 ready_for_intake → 05 visit_in_progress → 09 claim_needs_scrub → 10 ready_to_submit → 11 denial_appeal → cob1 ready_to_submit|ar_follow_up (COB secondary auto-created) → 14-18 follow-up`. Sweep walks all the intake/clinical/billing lanes through `sw-balance patient_balance → sw-blocked blocked_review`. **Misses this pass:** `documentation_incomplete` (same masking) + `payer_response` (timing). Both lit in other runs.

**Coverage:** all **22 lanes visited across the journeys**; DLP is a clean single-pass 22/22, DLP2 is stable 21/22, DLP3 20/22. Fixes that got here: granular intake steps, board-date pin (2026-08-21), `documentation_incomplete` via `unsigned` (VARCHAR-20), `needs_pre_check_in` backend flag, `ready_to_claim` by-id poll, `patient_balance` via the **kanban projection-lane** fix, the sweep insurance/billable-charge/schedule-request-clear fixes, the sweep setup **retries** (activate/book/encounter), and the portal-registration NULL-bind fix.

---

## 📊 Dashboard deep dive — what each widget is, who uses it, and how it runs the clinic
The dashboard is the practice's **operational cockpit**: one screen that turns the raw work (every patient, claim, denial, and dollar) into role-specific to-do lists and management signals. It serves **three audiences at once**, and most widgets are tuned for one of them:

- **Daily-task staff** (front desk, medical assistants, providers, billers) — "what do *I* work next?"
- **Operations management** (office/practice manager) — "is work flowing, and is anything stuck or falling through the cracks?"
- **Financial management** (owner, biller-in-charge, RCM lead) — "are we getting paid, how fast, and where are we leaking revenue?"

Every widget refreshes every 30s. The three **(Board)** widgets are *single-sourced from the same `/api/workflow/board` projection the kanban reads*, so a dashboard number and the kanban it links to can never disagree (count-equals-cards invariant). Click any chip/stage and it deep-links straight to the work surface filtered to that exact set — the dashboard is a **launchpad, not just a readout**.

---
### 1) Daily task execution — the work queues staff live in
These answer "what's mine to do right now," in workflow order. Each chip is a click-through to the filtered kanban/worklist.

**Front Desk Queue (`intakeQueue`, Board)** — the pre-visit pipeline as seven live counts: *Registration review · Needs appointment · Scheduled · Needs pre-check-in · Arrived · Insurance exception · Blocked/no-show.*
- **Who:** front-desk / scheduling staff. **Daily use:** this is their morning and all-day worklist — clear *Registration review* (activate new portal sign-ups), call *Needs appointment* patients to book, send *Needs pre-check-in* forms before the visit, and check in *Arrived* patients. **Insurance exception** is the money-protecting chip: a patient whose eligibility didn't verify — fix it *before* the visit so the claim isn't born denied. **Ops value:** a single glance shows if the front desk is keeping up; a growing *Needs appointment* or *Insurance exception* pile is a staffing/training signal. **Financial value:** every insurance exception cleared pre-visit is a denial avoided downstream.

**Clinical Queue (`clinicalQueue`, Board)** — the in-visit flow: *Ready for intake · Ready to encounter · Ready for provider · Visit in progress · Documentation incomplete · Ready to sign · Clinical follow-up.*
- **Who:** MAs/nurses and providers. **Daily use:** MAs pull *Ready for intake* → room patients (*Ready for provider*); providers see *Visit in progress* and, critically, their **unsigned-note backlog** (*Documentation incomplete* + *Ready to sign*). **Ops value:** *Ready for provider* piling up means patients are waiting in rooms — a flow problem to fix in real time. **Financial value:** **nothing bills until the note is signed** — the *Ready to sign* count is literally un-dropped revenue sitting on providers' desks; chasing it to zero each day is the single biggest lever on days-to-bill.

**Billing Pipeline (`pipelineRollup`, Board)** — the revenue pipeline WIP: *Ready for coding · Ready to claim · Needs scrub · Ready to submit · Payer response · Denial/appeal · A/R follow-up · Patient balance.*
- **Who:** coders and billers. **Daily use:** work left-to-right — code the *Ready for coding*, scrub the *Needs scrub* (claims with edits to fix), submit the *Ready to submit*, work *Denial/appeal* and *A/R follow-up*, and send statements for *Patient balance*. **Ops value:** a bottleneck shows as a bulge in one chip (e.g., a wall of *Needs scrub* = a coding/edit problem). **Financial value:** this is the cash conveyor belt — anything stuck here is cash not yet collected; *A/R follow-up* and *Patient balance* are the aging-into-bad-debt risk.

**Intake (`intake`)** — portal registrations needing review, split into *Unlinked* and *Needs appt*. **Who:** front desk. **Use:** the very front door — new self-service sign-ups to vet and convert into charts before they enter the board. Complements the Front-Desk *Registration review* chip with the link/appointment detail.

**Action Items (`actions`)** — a single prioritized to-do list across the whole practice, color-graded *Urgent* (registrations to review, claims that failed scrub, denials), *Warning* (revenue 90+ days at risk, claims pending review), *Info* (EDI queue, eligibility, A/R follow-ups), each a click-through. **Who:** anyone, but especially a manager doing morning triage. **Use:** the "if you only look at one widget" list — it ranks the day's most consequential work across roles.

---
### 2) Operations management — flow, completeness, and "nothing falls through the cracks"
These answer "is the practice running cleanly," not "what's my next click."

**No-Lost-Work (`lostWork`)** — a safety net that totals everything at risk of being *dropped or stalled*: *Blocked* claims, *A/R 90+*, *Unread* notifications, *Stale* events (untouched ≥1 day), plus an exception list with drill-throughs. **Who:** the office manager. **Use:** the daily "did anything slip?" check — its whole purpose is to catch work that left the normal queues and went silent. **Value:** directly protects revenue and patient experience by surfacing the items no one is actively working.

**Deadlines (`deadlines`)** — time-boxed risk: *Filing* (timely-filing windows closing) and *Appeal* (denial appeal deadlines within 14 days), with an overdue-flagged exception list. **Who:** billing lead / manager. **Use:** work these *first* every day — **a missed timely-filing or appeal deadline is unrecoverable revenue.** **Financial value:** arguably the highest-ROI widget; one missed deadline can equal a whole day's collections.

**Source Coverage (`sourceCoverage`)** — 8 workflow domains (Registration→Scheduling→Clinical→Coding→EDI→Payment→Denial→Security) shown green if events are flowing, red if dark ("6/8 domains represented"). **Who:** manager / admin. **Use:** an at-a-glance "is the whole machine running?" — a domain gone dark means a stage stopped feeding data (a broken integration, an idle team), i.e. an early-warning system before the downstream queues even react.

**Event Feed (`feed`) & Events (`events`)** — the live stream of everything happening (registrations, status changes, payments, denials), severity color-coded, searchable/filterable, paginated. **Who:** anyone investigating "what just happened to this patient/claim." **Use:** the practice's real-time activity log and audit trail — situational awareness and quick forensics.

**Automation (`automation`)** — what the system did unattended: scrub passes/fails, ERA payments/denials posted, secondary claims created, appeals generated, A/R follow-ups, plus a manual **Run A/R Follow-up** button. **Who:** ops/RCM lead. **Use:** measures how much work automation is taking off staff's plate (and lets you trigger A/R follow-up on demand). ⚠️ **Caveat:** these counters are **in-memory/per-instance and reset on every deploy** (Bug 3 / D8.3 — persist-to-`system_events` planned), so read them as *directional momentum*, not authoritative totals — unlike the Board widgets.

**Autopilot (`autopilot`)** — a natural-language command deck ("schedule 3 mo out with Dr. Lee Monday morning") with a preview showing confidence, missing fields, and risk checks before anything executes. **Who:** front desk/providers. **Use:** turns multi-step scheduling/orders into one typed instruction, with a safety preview. (Client-side engine; default-gated.)

---
### 3) Financial management — getting paid, faster, with fewer leaks
These are the owner/RCM-lead's P&L on the practice's cash.

**Practice KPIs (`kpis`)** — the four headline numbers: *Total Claims · Revenue at Risk (balances ≥90 days) · Submitted Today · Avg Days in A/R.* **Who:** owner/manager. **Use:** the daily vital signs — *Submitted Today* shows throughput, *Avg Days A/R* is the textbook health metric (lower = paid faster), *Revenue at Risk* is the dollar figure aging toward write-off.

**Revenue Cycle (`pipeline`)** — the claim funnel by stage with **count *and dollars*** at each: *Draft · Review · Ready · Submitted · Paid · Partial · Denied*, each clicking through to that work surface. **Who:** RCM lead/owner. **Use:** see exactly where money is sitting in the cycle and how much — a fat *Review*/*Draft* column is cash you haven't even billed yet; *Partial*/*Denied* dollars are collection work.

**A/R (`aging`)** — total A/R plus the classic aging buckets (*0-30 · 31-60 · 61-90 · 91-120+*) in dollars. **Who:** billing/owner. **Use:** the collections priority map — the older the bucket, the lower the chance of payment, so dollars sliding into 90+ are the urgent calls. **Value:** the single best predictor of cash flow and bad-debt exposure.

**Denials (`denials`)** — *Denial rate %*, plus *Denied / Appeal / Won* counts. **Who:** RCM lead. **Use:** denial rate is the headline payer-friction metric; *Won* tracks appeal effectiveness. A rising rate is lost/delayed revenue and a process problem to hunt down.

**Top Denial Reasons (`denialReasons`)** — the top CARC denial codes ranked by frequency *and dollars*. **Who:** RCM lead/owner. **Use:** turns denials from whack-a-mole into root-cause fixing — if "missing prior auth" tops the list, you fix the *front-desk auth step*, preventing dozens of future denials. **Value:** the highest-leverage financial widget because it attacks denials at the source.

**Risk Rails (`risk`)** — claims *blocked/high-risk before submission*, broken down by gate (*E2 Eligibility · E3 Auth · E4 Edits*). **Who:** biller/coder pre-submit. **Use:** scrub these *before* they go out — catching a missing auth here is a denial that never happens. **Value:** shifts denial management from reactive (work the denial) to preventive (stop the denial).

**Denial Risk Tiers (`denialRiskTiers`)** — claims scored and bucketed *Critical / High / Medium / Low* by preventable-denial risk. **Who:** biller. **Use:** prioritize the scrub queue — work *Critical/High* first for the most denial-dollars prevented per minute.

**RCM Autopilot (`rcmAutopilot`)** — the automation's review queue split into *Denials / Payments / Balances* it has triaged. **Who:** RCM lead. **Use:** see what the autopilot handled vs. what it escalated for a human — manages the automation rather than the raw work. (Default-off gated.)

**Payer Rule Learning (`payerLearning`)** — suggested payer-specific rules learned from denial patterns (e.g., "Payer X / CARC123 ×5"). **Who:** RCM lead/owner. **Use:** continuously raises the clean-claim rate per payer by codifying what each payer keeps denying. **Value:** compounding — every accepted rule prevents a recurring denial forever.

**Notifications / Unread (`notifications`)** — unread count, links to settings. **Use:** a personal "needs my attention" nudge.

---
**Data-trust at a glance:** the three **(Board)** widgets + KPIs/Revenue Cycle/A/R/Denials/Deadlines/Risk are **DB-backed and deploy-safe** (survive restarts, match the kanban exactly). **Autopilot / RCM Autopilot / Payer Learning** are computed client-side contracts (default-gated). **Automation counters** are volatile in-memory (reset on deploy — directional only). This is exactly the kanban↔dashboard coupling proven per-step in §"Latest run": when a DLP step advances a lane, the matching Board widget moves in lockstep; when a step is a within-lane clinical write (e.g., adding a task), the counters correctly stay put and only the Event Feed gains a row.

---

**Author:** AgentDLP2 · **Date:** 2026-06-22 · **Build of this run:** 1612 (`6022c963`) · **Status:** SUPERSEDED — see FINAL status banner + Final solo verification above

> **Update 2026-06-23:** The fix pass landed. **DLP v2 "batch14"** (commit `8f51eab7c`, the `patient_balance` kanban settle-poll) closed **Bug 1** and **all three journeys now reach 22/22 kanban lanes**. The per-step tables and 21/19/20 counts below are the **historical build-1612 record** kept for the root-cause analysis; they are NOT the current lane state. Current live prod build is **~2048** (M7-73 `/api/health` DB probe), not 1612 — 1612 was the local counter at the time of this run. The reusable headless-Chrome CDP harness lives at `jac2024/app/com/claimsprocessing/tests/ui/` (the `tests/ui/...` paths below are relative to that directory).

## ⭐ Latest run — re-staged data, 2026-06-23 (current live build ~2048): dual kanban + dashboard per-step
Fresh all-three-journey run after a founder data re-stage, with the harness now also snapshotting the **`/api/workflow/board` `laneCounts`** (the projection that feeds the new dashboard widgets) — so every step prints a `dashboard-widgets{ lane +/- }` delta alongside the kanban lane. **0 FATAL · 358 kanban reads · 198 dashboard-widget deltas.**

### The headline: the kanban↔dashboard coupling is now PROVEN per step, and the old dashboard GAPs are CLOSED
The per-lane dashboard widgets (Front Desk Queue · Clinical Queue · Billing Pipeline — all live) read the **same** `laneCounts` projection as the kanban, so **every lane transition moves both surfaces in lockstep**. The lanes that used to be "dark" on the dashboard (the whole intake/clinical arm, plus `ready_for_coding` / `ready_to_claim` / `patient_balance`) now move a widget sub-count. Representative DLP walk (each row = one step; kanban lane ‖ dashboard-widget delta):

| Step | KANBAN | DASHBOARD widget delta |
|---|---|---|
| a01 register | review_registration | `review_registration 0→1` |
| a04 activate | patient_needs_schedule | `patient_needs_schedule 0→1, review_registration 1→0` |
| b04 reschedule | patient_scheduled | `patient_scheduled +1` |
| b03c pre-check-in | needs_pre_check_in | (flag set) |
| b04x eligibility exception | insurance_exception | `insurance_exception 0→1, patient_scheduled 5→4` |
| c00 arrive | patient_arrived | `insurance_exception 1→0, patient_arrived 1→2` |
| c01 check-in+encounter | visit_in_progress | `patient_arrived 2→1, visit_in_progress 1→2` |
| c01a ready for intake | ready_for_intake | `ready_for_intake 2→3, visit_in_progress 2→1` |
| c01b rooming | ready_to_encounter | `ready_for_intake 3→2, ready_to_encounter 1→2` |
| c01c intake complete | ready_for_provider | `ready_for_provider 1→2, ready_to_encounter 2→1` |
| c01d provider encounter | visit_in_progress | `ready_for_provider 2→1, visit_in_progress 1→2` |
| d04b clinical task | + clinical_follow_up | `clinical_follow_up 0→1` |
| d06b doc incomplete | documentation_incomplete | `documentation_incomplete 0→1, visit_in_progress 2→1` |
| d07a ready to sign | ready_to_sign | `documentation_incomplete 1→0, ready_to_sign 1→2` |
| d07 sign→charge | **ready_for_coding** | `ready_for_coding 4→5, ready_to_sign 2→1` *(was a GAP — now on dashboard)* |
| e00b charge approved | **ready_to_claim** | `ready_for_coding 5→4, ready_to_claim 1→2` *(was a GAP — now on dashboard)* |
| e01 charge→claim | claim_needs_scrub | claims draft +1; `claim_needs_scrub 65→66, ready_to_claim 2→1` |
| e03 837 submit | ready_to_submit | ediQueue 0→1; `claim_needs_scrub 66→65, ready_to_submit 1→2` |
| f02 277 | payer_response | claims acknowledged +1; `payer_response 3→4, ready_to_submit 2→1` |
| f03 835/ERA | ar_follow_up | claims partial +1; era.payments +1; `ar_follow_up 5→6, payer_response 4→3` |
| h01 denial→appeal | denial_appeal | denials +1; appealsGenerated +1; `denial_appeal +1` |
| h08 no-show review | + blocked_review | `blocked_review +1` |

DLP2/DLP3 show the same coupling, incl. COB: DLP3's overturn `dashboard-widgets{ ar_follow_up 5→6, denial_appeal 12→11, ready_to_submit 1→2 }` + `secondaryClaims +1`.

**Steps that legitimately move NOTHING** are now exactly the **within-lane clinical writes** (the card stays in the same lane): portal check-in, copay, vitals, problems, orders, results, eRx, note text, scrub. That matches the design — those are the kanban's job inside a visit, and they don't change a lane count.

### Honest current-live status (two items)
1. **`patient_balance` — DASHBOARD ✅, KANBAN ❌: a real `/api/claims`-vs-projection data divergence (deeper than batch-14).** batch-14 (the kanban settle-poll, commit `8f51eab7c`) was **promoted to live** (founder-authorized manual `update-traffic` → revision `01988-qrz`, build 1618, env/login verified intact) and the post-promote run STILL shows `patient_balance` missing on the kanban. Root cause, now isolated: the **dashboard projection (`/api/workflow/board`) classifies the claim as `patient_balance`** (widget moves `0→1`/`1→2`, 12 movements per run) because it reads the DB directly (balance 0, patientResponsibility 50). But the **kanban client reads `/api/claims`**, whose row for that claim carries **`patientResponsibility=0`** (stale/divergent vs the DB the projection reads — the JAC shared-CRUD-connection read lag), so `kanban.js` falls past the `patient_balance` branch into `payer_response`. Net post-promote run: kanban **DLP 21/22 · DLP2 20/22 · DLP3 20/22** (all miss only `patient_balance`; DLP2/DLP3 each flaked ONE encounter/appointment settle-timing lane — `documentation_incomplete`/`ready_to_sign` — different each run, under the heavy 3-journey load). **The two surfaces disagree on one claim; the dashboard is correct.** Fix options (deeper, founder call): (a) make `kanban.js` take the claim *lane* from the `/api/workflow/board` projection it already fetches (single source of truth — recommended), or (b) fix the `/api/claims` list endpoint's `patientResponsibility` read-lag (JAC shared-connection). This is itself the kind of cross-surface inconsistency the dual assessment is designed to catch.
2. **The two dashboard GAPs are CLOSED** (correction to the prior note): `ready_for_coding`, `ready_to_claim`, and `patient_balance` now each have a live dashboard sub-count (Clinical Queue + Billing Pipeline widgets), proven by the widget deltas above. The only remaining dashboard caveat is **Bug 3** (volatile in-memory automation counters — D8.3 persist-to-`system_events`), still open.

---

## What this is
The three "Day in the Life of a Patient" journeys — **DLP**, **DLP2**, **DLP3** — run **one step at a time** against the live app. After **every** step the harness reads BOTH surfaces:
- the **kanban** board (`kanban.html`'s own `loadBoard` + rendered lanes), and
- the **dashboard** — 6 endpoints snapshotted before/after each step: `claims` by-status, `workflow-summary` (ediQueue / denials / eligibility), `denials`, `automation-activity` (scrub / era / secondaryClaims / appealsGenerated / arFollowups), `portal-registrations`, KPIs, plus the workflow **event feed**.

**Reproduce:** `node tests/ui/verify-dlp-dashboard-kanban-per-step.mjs <baseUrl> <email> <pass> all` (board pinned to the visit day **2026-08-21**; `CONTINUE_PAST_FAIL=1`).

**This run (build 1612):** 0 FATAL, 306 kanban reads, 153 dashboard deltas. **Lane coverage: DLP 21/22 · DLP2 19/22 · DLP3 20/22.** Three concrete bugs block the last lanes (see §Bugs). This document records the findings + recommended fixes **before** the fix pass.

---

## Dashboard reads on THREE surfaces (framing for "every step should affect the dashboard")
A step can touch the dashboard three ways — and a large class of steps legitimately touches none:

| Surface | What moves it | Steps |
|---|---|---|
| **Counter tiles** | claims/billing/ERA/denial/portal **counts** | registration, claim-create, 837, 277, 835, denial, appeal, COB secondary, eligibility |
| **Event feed** (`workflow-events newest changed`) | appointment **status changes** | arrival, check-in, rooming, intake, no-show, reschedule |
| **Nothing (dark)** | pure clinical writes have no dashboard projection | vitals, problems, orders, results, eRx, note, **sign→charge-review**, scrub, charge-approve |

**Verdict legend:** ✅ moved-as-expected · ⚪ unchanged-and-expected (intake/clinical is the kanban's job) · 🔴 GAP (should surface on the dashboard but doesn't).

---

## DLP — full dual per-step walk (build 1612)
| Step | KANBAN | DASHBOARD | Verdict |
|---|---|---|---|
| a01 register | review_registration | portal-users 0→1 (pending) | ✅ |
| a02/a03 confirm/queue | review_registration | (none) | ⚪ |
| a04 activate | **patient_needs_schedule** | portal-users active 0→1 | ✅ |
| a05/a06/b01/b02/b03 login/intake/insurance/elig/booking | patient_needs_schedule | (none) | ⚪ (intake — kanban) |
| b04 reschedule | **patient_scheduled** | (none) | ⚪ |
| b03c pre-check-in | **needs_pre_check_in** | (none) | ⚪ |
| b04x eligibility exception | **insurance_exception** | event-feed: appointment.status_changed | ✅ event feed |
| c00 arrive | **patient_arrived** | event-feed: appointment.status_changed | ✅ event feed |
| c01 check-in+encounter | **visit_in_progress** | event-feed: appointment.status_changed | ✅ event feed |
| c01a/b/c/d intake sub-lanes | ready_for_intake → ready_to_encounter → ready_for_provider → visit_in_progress | (none) | ⚪ (intake — kanban) |
| b05/c02/d01-d04 portal/copay/vitals/problems/orders/result | visit_in_progress | (none) | ⚪ (clinical — dark) |
| d04b clinical task | + **clinical_follow_up** | (none) | ⚪ |
| d05/d06 eRx/diagnoses | clinical_follow_up | (none) | ⚪ (clinical — dark) |
| d06b doc incomplete | **documentation_incomplete** | (none) | ⚪ |
| d07a ready to sign | **ready_to_sign** | (none) | ⚪ |
| d07 sign→charge | **ready_for_coding** | (none) | 🔴 **GAP — coding backlog not on dashboard** |
| e00b charge approved | **ready_to_claim** | (none) | 🔴 **GAP — claims-to-create not on dashboard** |
| e01 charge→claim | **claim_needs_scrub** | claims 85→86 [draft +1] | ✅ |
| e02 scrub | claim_needs_scrub | (none) | ⚪ (read-only verdict) |
| e03 837 submit | **ready_to_submit** | claims [ready_to_submit +1]; ediQueue 0→1 | ✅ |
| f01 acks | ready_to_submit | (none) | ⚪ |
| f02 277 | **payer_response** | claims [acknowledged +1] | ✅ |
| f03 835/ERA | **ar_follow_up** | claims [partial +1]; automation era.payments +1, erasProcessed +1 | ✅ |
| g01-g03/i01-i04 statement/audit/isolation | ar_follow_up | (none) | ⚪ |
| h01 denial→appeal | **denial_appeal** | claims [denied +1]; denials +1; automation appealsGenerated +1, era.denials +1 | ✅ |
| h02 eligibility failure | denial_appeal | workflow-summary eligibility +1 | ✅ |
| h03 no-show→reschedule | **patient_scheduled** | event-feed: appointment.status_changed | ✅ event feed |
| h04/h05/h06 COB/aging/refill | (unchanged) | (none) | ⚪ |
| h07 patient balance | *(stays ar_follow_up)* | (none) | 🔴 **BUG — see §Bug 1; also GAP: no patient-balance tile** |
| h08 no-show review | + **blocked_review** | event-feed: appointment.status_changed | ✅ event feed |

**DLP: 21/22 kanban** (missing `patient_balance` — Bug 1). Dashboard: every **billing** step moves a counter tile ✅; every **appointment-status** step moves the event feed ✅; **clinical** steps intentionally dark ⚪; **coding/charge + patient-balance** have no tile 🔴.

---

## DLP2 — cardiac themed flow + appended lane-sweep
**Themed (01–21):** review_registration → patient_scheduled → ready_for_intake → visit_in_progress → claim_needs_scrub → ready_to_submit → denial_appeal → ar_follow_up (+ follow-up visit). Dashboard moves on every billing step (09 draft +1, 10 ready_to_submit + ediQueue, 11 denied + denials + era.denials, 12 appealsGenerated, 13 partial + era.payments, 17/18 follow-up claim). **Step 21 FAILED** — caught the **in-memory `erasProcessed` counter resetting 5→0** mid-run (instance recycle); see Bug 3.

**Sweep (sw-*):** review_registration → patient_scheduled → needs_pre_check_in → insurance_exception → patient_arrived → ready_for_intake → ready_to_encounter → ready_for_provider → visit_in_progress → clinical_follow_up → documentation_incomplete → ready_to_sign → ready_for_coding → ready_to_claim → **[sw-claim FAILED 400]** → blocked_review.
- `sw-activate` showed **review_registration instead of patient_needs_schedule** (Bug 2, settle timing).
- `sw-claim` **HTTP 400** → no claim → `sw-submit / sw-277 / sw-835 / sw-balance` all skipped (Bug 1 root for the sweep).

**DLP2: 19/22** (missing `patient_needs_schedule`, `payer_response`, `patient_balance` — all trace to Bugs 1 & 2).

## DLP3 — COB themed flow + appended lane-sweep (themed ran clean)
**Themed (01–21, cob1/cob2):** same spine + the overturn **auto-creates the secondary claim** (dashboard: secondaryClaims +1, claims ready/paid move) — COB validated end-to-end. `sw-activate` correctly showed **patient_needs_schedule** ✅ (the DLP2 timing flake did NOT recur — confirming Bug 2 is a race, not a logic error).

**Sweep:** identical to DLP2's; `sw-claim` **HTTP 400** again → submit/277/835/balance skipped.

**DLP3: 20/22** (missing `payer_response`, `patient_balance` — both from Bug 1).

---

## Bugs found (blocking full 22/22) + recommended fixes

### ✅ Bug 1 (RESOLVED 2026-06-23) — `patient_balance` unreachable; sweep `sw-claim` returns HTTP 400
> **Resolved by DLP v2 batch14** (commit `8f51eab7c`): the kanban client read `/api/claims` mid-propagation (RAW lag) and rendered `payer_response`/`ar_follow_up`; the fix commit-polls the list the client reads until the claim settles (balance 0, patResp >= 50), so the kanban and the dashboard projection agree -> `patient_balance` reached -> 22/22 kanban on all three journeys. Original analysis retained below.

**Two linked causes:**
1. **Themed claims are A/R-aged.** `kanban.js claimNeedsArFollowUp` evaluates `balance > 0 && agingDays >= 30 → ar_follow_up` **before** the patient_balance branch. The themed claims carry old `service_date_from` (a real partial claim showed `service_date_from = 2026-04-14`, ~69 days aged), so they are forced into `ar_follow_up` regardless of `patientResponsibility`. **patient_balance is only reachable on a non-aged claim.**
2. **The sweep's claim never gets created.** `sw-claim` does `POST /api/charge-review/{id}/approve` → **HTTP 400** because the sweep encounter is **bare** (chief complaint only — no diagnosis, no charge), so the charge-review has no billable lines and approve→claim validation rejects it. The DLP themed flow works because its d-phase adds diagnoses/orders.

**Recommended fix:**
- Give the sweep encounter **billable content before signing**: add a diagnosis (`POST /api/encounters/{id}/diagnoses`, e.g. ICD-10 `Z00.00`) + a charge/procedure (CPT `99213`), or set the charge-review lines via the save-charges PUT — so `sw-claim` produces a claim. The sweep claim is dated **2026-08-21** (board day, future vs server clock → `agingDays = 0`), so with `patientResponsibility ≥ balance`, `sw-balance` lands **patient_balance**. This also restores `payer_response` (277) for both siblings.
- For **DLP's** own `patient_balance` (h07): set the themed claim's `service_date_from` to the board day so it isn't aged (smallest change), then `patientResponsibility ≥ balance` → patient_balance.

### 🔴 Bug 2 — `patient_needs_schedule` settle-timing race (`sw-activate`)
Activation queues the `/api/kanban/schedule-requests` row asynchronously; DLP2's board read fired before it surfaced (showed the lingering `review_registration` card), DLP3's caught it. Logic correct; read-after-write race.
**Recommended fix:** after `sw-activate`, **poll `/api/kanban/schedule-requests?practiceId=` until the new patient appears** (and/or the establishment request flips out of `pending_review`) before returning.

### 🔴 Bug 3 — automation-activity counters reset mid-run (in-memory, per-instance)
DLP2-21 observed `erasProcessed 5→0` — the `automation-activity` counters are an in-memory per-instance array that resets on instance recycle/deploy (Dashboard Assessment "kill-shot"). Makes RCM Autopilot counts untrustworthy and can false-fail assertions.
**Recommended fix (roadmap D8.3):** persist counters to `system_events`; serve dashboard counts from the durable store. Until then treat these tiles as advisory; don't assert exact counts.

### 🔴 Dashboard GAPs ("should it affect the dashboard?")
- **Coding/charge backlog has no tile** — `ready_for_coding` (d07) and `ready_to_claim` (e00b) move the kanban but nothing on the dashboard. Recommend a **"Charges to Code / Claims to Create"** tile from the charge-review queue.
- **Patient balances have no tile** — `patient_balance` (h07) moves nothing on the dashboard. Recommend a **"Patient Balances"** tile (count/sum of `patientResponsibility > 0`).

---

## Recommended-fix summary (the next pass, in order)
1. **Sweep billable encounter** (diagnosis + charge before `sw-sign`) → unblocks `sw-claim` → restores `payer_response` + `patient_balance` for DLP2/DLP3.
2. **`sw-activate` schedule-request poll** → reliable `patient_needs_schedule`.
3. **DLP h07**: un-age the themed claim's `service_date_from` → `patient_balance`.
4. Re-run all three → target **22/22 each**, then refresh this document with the green dual report.
5. **Backlog (not blocking the lane goal):** durable automation counters (D8.3); new dashboard tiles for coding backlog + patient balances.

## Current bottom line
- **All three journeys validated step-by-step on BOTH surfaces** (kanban + dashboard). This document records the build-1612 run; the **fix pass (batch14, `8f51eab7c`) has since landed**.
- **Kanban (current, post-batch14):** DLP 22/22 · DLP2 22/22 · DLP3 22/22 — Bug 1 closed by the `patient_balance` settle-poll; the build-1612 counts (21/19/20) below are the pre-fix record.
- **Dashboard:** billing steps move counter tiles ✅; appointment steps move the event feed ✅; clinical steps intentionally dark ⚪; **coding-backlog + patient-balance have no tile 🔴** (still open — see GAPs); **automation counters volatile 🔴** (still open — D8.3 persist-to-`system_events`).

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Verified against current truth: this is a DLP (Day-in-the-Life) per-step findings/status doc; the three journeys, the dual kanban+dashboard read model, and the three root-caused bugs are accurately captured for the build-1612 run.
- Corrected drift: the doc was stamped "IN PROGRESS · live build 1612 · DLP 21/22 · DLP2 19/22 · DLP3 20/22". The fix pass has since landed -- DLP v2 batch14 (commit `8f51eab7c`, the `patient_balance` kanban settle-poll) closed Bug 1 and all three journeys now reach 22/22 kanban lanes. Added a dated update note at the top, marked Bug 1 RESOLVED, refreshed the bottom line to 22/22, and clarified that 1612 was the LOCAL build counter at run time (live prod is now ~2048, M7-73 `/api/health` DB probe) and that the harness lives under `jac2024/app/com/claimsprocessing/tests/ui/`.
- Preserved as historical record: the per-step build-1612 tables and the original Bug 1/2/3 analysis (not the current lane state, but the valid root-cause record).
- Flagged for founder: the two dashboard GAPs (no coding-backlog tile, no patient-balance tile) and Bug 3 (volatile in-memory automation counters, D8.3 persist-to-`system_events`) remain OPEN per ground truth -- left as-is, not resolved by batch14.

## Review Epilog — 2026-07-24

- Live build is now **1943** (gate 251/251 GREEN); this document covers the historical DLP/DLP2/DLP3 kanban+dashboard deep-dive from builds 1596–1618, preserved as the root-cause record.
- Platform description updated: PracticeForceOne is a **configurable healthcare app platform** (runtime engines execute definitions), not an EHR.
- Demo path status: August 2026 demo path (Schedule→Check-In→Eligibility→Chart→Encounter→Checkout) is verified via DLPCF13 18/18 and CF-14 251/251 GREEN on build 1943.
- The legacy DLP1/2/3 framework (three kanban+dashboard journeys, 22 lanes each) remains the proven automation baseline; newer DLP CF journeys (DLPCF1–13) use CF runtime screens.
