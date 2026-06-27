# PracticeForceOne — DLP4 Day-in-the-Life Walkthrough (Training Manual)

**What this is.** A complete, teachable walkthrough of one patient's entire journey through
PracticeForceOne — self-registration → chart → history → scheduling → visit → documentation →
coding → claim submission → the external clearinghouse/payer round-trip → **denial → appeal →
partial payment → A/R write-off** — with **every automation feature turned on and exercised.**
For **every step** it shows the teaching pieces *and the actual state of **both** surfaces at that
moment* — the **Kanban board** (the lane the card is in) and the **Dashboard** (the widget → chip,
with the live counter movement observed in the reference run):

1. **Setup / the stimulus** — what triggers the step.
2. **What the user does** — the concrete action.
3. **Kanban result** — the card and the lane it lands in (as read live from `/api/workflow/board`).
4. **Dashboard result** — the **widget → chip** that reflects it, plus the counter that moved.
5. **Under the hood** — the API call.

This is "DLP4" — the fourth scripted *Day in the Life of a Patient* journey, fully automated and
runnable on demand (see the **Appendix**). Every line below was captured by running the journey one
step at a time and reading **both** surfaces after **each** step.

> **Last verified end-to-end:** live build **1606**, **2026-06-27**. All **22 automation flags ON**
> and exercised; the claim went submitted → acknowledged → **denied (lack of documentation)** →
> **appealed** → **partial payment ($150 paid, $50 contractual adj, $50 residual)** → **A/R
> write-off** → balance **$0**, denial **written_off**. **Visibility verified at every step:** each
> step's card was live on the **Kanban board** and reflected on the **Dashboard** — **exactly one
> Robert card per step** (once he's booked, the registration card clears and the visit/claim card
> owns the workflow). At completion the claim rests in lane `patient_balance` (= **Dashboard → Payer /
> Denials / A/R → Patient balance**) and the Dashboard's RCM widgets moved **+1 claim, +1 paid, +1
> denial, +2 payments** vs the post-clean baseline.

---

## The two surfaces — how the Dashboard is actually laid out

PracticeForceOne projects all work into **one model**, rendered through **two lenses**:

- **The Kanban board** (`GET /api/workflow/board`) — one **card** per work-item that walks the
  **lanes**; each lane has a count (`laneCounts`). The Dashboard total equals the sum of these lane
  counts, so the board is the single source of truth for both surfaces.
- **The Dashboard** (`GET /api/dashboard` + `/api/dashboard/workflow-summary` + `/api/workflow/board`)
  — a grid of **widgets**, each holding **chips** (the small counters). Importantly, **a board lane is
  not its own tile — it is a *chip inside a board widget***. The board lanes are grouped on the
  Dashboard's unified **Kanban View** card and map to the three board queues:

  | Board queue | Lanes (each chip links to its Kanban lane) |
  |---|---|
  | **Front Desk** | Review Registration · Needs Appointment · Scheduled · Pre-Check-In · Arrived · Insurance Exception |
  | **Clinical** | Ready For Rooming · Rooming/Intake · Ready For Provider · Encounter In Progress · Clinical Follow-Up · Doc Incomplete · Ready To Sign |
  | **Billing** | Ready For Coding · Ready To Claim · Claim Needs Scrub · Ready To Submit |
  | **Payer / Denials / A/R** | Payer Response · Denial / Appeal · A/R Follow-Up · Patient Balance |

  Plus rollup + RCM widgets: **Visits in Progress**, **Practice KPIs** (Total Claims, Submitted
  Today, Revenue at Risk, Avg Days A/R), **Revenue Cycle** (Draft·Review·Ready·Submitted·Paid·Partial·
  Denied), **A/R** (aging buckets), **Denials** (Denied·Appeal·Won), **Top Denial Reasons** (CARC
  mix), **Risk Rails** (E2 Eligibility·E3 Auth·E4 Edits), **Denial Risk Tiers**
  (Critical/High/Medium/Low), **Autopilot**, **RCM Autopilot** (Denials·Payments·Balances),
  **Automation**, **Deadlines**, **Source Coverage**, and the **Event Feed**.

**So "visible in both" means:** the lane the card is in on the Kanban board is the **same chip** on
the Dashboard's Kanban View. Billing steps *also* move an RCM widget (Practice KPIs / Revenue Cycle /
A/R / Denials). Each step below names the widget → chip and the live counter that moved.

> **How to read the per-step state.** DLP4 runs the *entire* journey in one pass, so each step's
> Kanban lane is the card's position **at that moment**. The Dashboard RCM counters are *cumulative*
> for the practice — the "moved" note is the delta this step caused. (Absolute counts in the reference
> run reflect the staging practice's existing volume; the movement is what matters.)

---

## The patient (persona)

| Field | Value |
|---|---|
| **Name** | Robert Castellano |
| **Sex / Language** | Male / English |
| **Date of birth** | 03/15/1958 (Medicare-age) |
| **MRN** | DLP4-DEMO |
| **Address** | 1605 Royal Palm Drive S, Gulfport, FL 33707 |
| **Phone** | (555) 010-1234 |
| **Contact email** | robert.castellano@example.com *(recorded on the chart)* |
| **Spouse / emergency contact** | Anita Castellano — (555) 010-1235 |
| **Primary care physician** | **Donald Pearson MD** |
| **Primary insurance** | **Medicare Part A & B** |
| **Secondary insurance** | **United American** (Medicare supplement) |
| **Reason for visit** | Heart checkup (occasional palpitations) |
| **Provider / Clinic** | **Dr. Chen**, Bayside Cardiology |

**Medical history (reconciled onto the chart):** Type 2 diabetes (E11.9); prostate cancer (C61),
s/p radiation Dec 2025; meds **Tresiba, Ozempic, Rosuvastatin**; **no prior cardiac history**.

## Automation features (all ON for this journey)

Before the journey runs, **all 22 canonical AI flags are enabled** for the practice (incl. `*_MOCK`
so they execute in staging): risk scoring, coding assist, copilot, appeal drafter, LLM reasoner,
self-tuning rules, rule-builder versioning, backfill, outcome/risk tagging, risk-drift monitor, and
the clinical/scheduling validation gates. In the reference run **22/22 flags enabled**, then
**exercised** on Robert's claim: coding assist returned suggestions (mock), denial-risk scoring
banded the claim **low**, and an autopilot one-tap executed. *(RBAC/MFA/DB-pool are platform-security
env flags, not AI features, and are out of scope.)*

---

## Step 0 — Clean at the first step

**Setup / Stimulus.** A fresh run must start from a known-clean state and re-use the same predictable
patient identity.

**What happens.** ClearDLP sweeps any prior DLP4 patient/portal-user, then the run snapshots both
surfaces as the **baseline** so every later delta is provably this journey's contribution. *(There is
intentionally NO teardown at the end — the finished journey stays in the system for review.)*

**Kanban result.** No Robert card yet.

**Dashboard result.** Baseline captured (practice's existing volume). Nothing attributable to Robert.

**Under the hood.** `POST /api/staging/clear-dlp` + baseline reads of `/api/dashboard` and
`/api/workflow/board`.

---

## Step 1 — Robert self-registers

**Setup / Stimulus.** Robert has palpitations and decides to see **Dr. Chen at Bayside Cardiology**.

**What the user does.** In the **patient portal**, **Register / New Patient** with demographics,
emergency contact Anita, insurance (Medicare A&B + United American), reason "Heart checkup," history.
The account is created **UNCONFIRMED** with an inline verification code.

**Kanban result.** A new card **"Castellano, Robert"** appears in lane **`review_registration`**
(a `portal_user` work-item). *Observed: `review_registration`.*

**Dashboard result.** **Kanban View → Front Desk → Review Registration** chip **+1**. (This is the
org-scoped registration count — a real establishment request tied to the practice, so it shows on
both surfaces.)

**Under the hood.** `POST /api/portal/auth/register`.

---

## Step 2 — Robert confirms his email

**What the user does.** Enters the verification code to **confirm his email** (HTTP 200, confirmed).

**Kanban result.** Card **stays in `review_registration`** (email-confirmed, still awaiting staff
review). *Observed: `review_registration`.*

**Dashboard result.** Same **Front Desk → Review Registration** chip still holds it (confirmed but
pending review — counts unchanged, the same pending item is visible on both).

**Under the hood.** `POST /api/portal/auth/confirm-email`.

---

## Step 3 — The clerk creates the chart

**What the user does.** The clerk reviews the registration and clicks **Create Patient / Activate**;
the patient chart is created and linked (MRN DLP4-DEMO), with full demographics written to the record.

**Kanban result.** Card moves **`review_registration` → `patient_needs_schedule`**.
*Observed: `patient_needs_schedule`.*

**Dashboard result.** **Front Desk → Review Registration** chip **−1**, **Needs Appointment** chip
**+1**.

**Under the hood.** `PUT /api/admin/portal-users/{id}/create-patient` + `PUT /api/patients/{id}`.

---

## Step 4 — The MA reconciles the medical history

**What the user does.** Records **problems** (diabetes E11.9; prostate cancer C61, s/p radiation),
**medications** (Tresiba, Ozempic, Rosuvastatin), confirms **no prior cardiac history** + PCP.
*Observed: problems +2/2, meds +3/3.*

**Kanban result.** Card sits in **`patient_needs_schedule`**; the chart now carries the problem +
medication lists. *Observed: `patient_needs_schedule`.*

**Dashboard result.** **Front Desk → Needs Appointment** chip holds the card (structured history is
chart-level data — no separate RCM chip).

**Under the hood.** `POST /api/patients/{id}/problems` (×2), `POST /api/patients/{id}/medications` (×3).

---

## Step 5 — The clerk records coverage

**What the user does.** Adds **Medicare A&B** (primary) + **United American** (secondary); payers are
resolved **by name** so a restage's new IDs don't break it.

**Kanban result.** Card remains in **`patient_needs_schedule`**; insurance summary lists both payers.
*Observed: `patient_needs_schedule`.*

**Dashboard result.** **Front Desk → Needs Appointment** chip holds the card; coverage is now on the
chart for the eventual claim.

**Under the hood.** `POST /api/patient-insurances` (×2).

---

## Step 6 — Front desk verifies eligibility

**What the user does.** Runs an **eligibility check** on Medicare → **ACTIVE**.

**Kanban result.** Card in **`patient_needs_schedule`** with an eligibility-ACTIVE result.
*Observed: `patient_needs_schedule`.*

**Dashboard result.** **Risk Rails → E2 Eligibility** reflects the verification.

**Under the hood.** `POST /api/eligibility/check`.

---

## Step 7 — Schedule the same-day visit with Dr. Chen

**What the user does.** Books a **Cardiology Office Visit** today (08:00) on Dr. Chen's schedule.

**Kanban result.** An **appointment** card appears in **`patient_scheduled`**, and Robert's earlier
**`patient_needs_schedule` registration card clears** — once he's booked, the appointment owns the
workflow, so from here on there is **exactly one Robert card** on the board (the visit/claim card that
walks the lanes). *Observed: `patient_scheduled` (appointment); registration card gone.*

**Dashboard result.** **Front Desk → Scheduled** chip **+1**; **Needs Appointment** chip **−1**.

**Under the hood.** `POST /api/appointments`. *(The board reconciles the portal registration card away
once the patient has a live appointment — matching the live Kanban.)*

---

## Step 8 — Robert arrives and checks in

**What the user does.** Front desk **marks Robert arrived**.

**Kanban result.** Appointment card moves **`patient_scheduled` → `patient_arrived`**.
*Observed: `patient_arrived` (appointment).*

**Dashboard result.** **Front Desk → Arrived** chip **+1**.

**Under the hood.** `PUT /api/appointments/{id}` (`arrived`).

---

## Step 9 — Check-in opens the visit

**What the user does.** Front desk **completes check-in**, creating the **encounter** and linking it
to the appointment.

**Kanban result.** The visit becomes an **encounter** work-item. On the live board the encounter card
reads **`visit_in_progress`** immediately on creation (the encounter's own state, collapsed onto the
visit). *Observed: `visit_in_progress` (encounter).*

**Dashboard result.** **Clinical → Encounter In Progress** chip **+1**; **Visits in Progress** widget
→ **In visit** picks it up.

**Under the hood.** `POST /api/encounters` + `PUT /api/appointments/{id}` (`checked_in`).

---

## Step 10 — Rooming + vitals

**What the user does.** The MA records **vitals** — BP **128/78**, HR **72** — and the appointment
advances rooming → intake-complete → in-progress.

**Kanban result.** Card stays on the **`visit_in_progress`** encounter (one card per visit).
*Observed: `visit_in_progress` (encounter).*

**Dashboard result.** **Clinical → Encounter In Progress**; **Visits in Progress → In visit**.

**Under the hood.** `POST /api/encounters/{id}/vitals` + `PUT /api/appointments/{id}` (`in_progress`).

---

## Step 11 — Dr. Chen documents and signs

**What the user does.** Writes the SOAP note and **signs** the encounter (clinical → billing seam).

**Kanban result.** Signing creates a **charge review**; the card moves to **`ready_for_coding`**.
*Observed: `ready_for_coding` (charge_review).*

**Dashboard result.** **Clinical → Ready To Sign** clears; **Billing → Ready For Coding** chip
**+1**; **Visits in Progress → Signed**.

**Under the hood.** `PUT /api/encounters/{id}/note` + `POST /api/encounters/{id}/sign`.

---

## Step 12 — Coding turns the visit into a claim

**What the user does.** The coder approves the **charge review** into a **claim** (then a real $250
charge + diagnoses I49.9/E11.9 are set so the money math downstream is meaningful).

**Kanban result.** Card moves **`ready_for_coding` → `claim_needs_scrub`**.
*Observed: `claim_needs_scrub` (claim).*

**Dashboard result.** **Billing → Claim Needs Scrub** chip **+1**; **Practice KPIs → Total Claims**
**+1** *(observed: total claims moved up by one)*; **Revenue Cycle → Review**.

**Under the hood.** `POST /api/charge-review/{id}/approve` + `PUT /api/claims/{id}`.

---

## Step 12a — Automation runs on the claim

**What the system does.** **Coding assist** returns code suggestions (mock), **denial-risk scoring**
bands the claim **low**, and an **autopilot one-tap** execution is recorded (`executed`).

**Kanban result.** The claim card stays in **`claim_needs_scrub`** with a **risk badge**.
*Observed: `claim_needs_scrub` (claim); risk band = low; autopilot executed.*

**Dashboard result.** **Denial Risk Tiers → Low** **+1**; **Autopilot** + **Automation** widgets
register the activity.

**Under the hood.** `POST /api/coding/suggest`, `POST /api/claims/{id}/risk-score`,
`POST /api/autopilot-executions`.

---

## Step 13 — Pre-submission scrub

**What the user does.** Runs the **claim scrub** → clean verdict returned.

**Kanban result.** Card stays in **`claim_needs_scrub`**. *Observed: `claim_needs_scrub` (claim).*

**Dashboard result.** **Billing → Claim Needs Scrub** chip; **Revenue Cycle → Review**.

**Under the hood.** `GET /api/claim-scrub-preview`.

---

## Step 14 — Submit the 837 to the clearinghouse

**What the user does.** **Submits** the claim; an **837 batch** is generated (submittedCount = 1).

**Kanban result.** Card moves **`claim_needs_scrub` → `ready_to_submit`**.
*Observed: `ready_to_submit` (claim).*

**Dashboard result.** **Billing → Ready To Submit** chip; **workflow EDI queue +1** *(observed:
ediQueue moved 0 → 1)*; **Revenue Cycle → Submitted**; **Practice KPIs → Submitted Today**.

**Under the hood.** `POST /api/edi` with `{ claimIds: [...] }`.

---

## Necessary External Steps — the clearinghouse & payer (via EDI)

After the 837 goes out, the next responses come from **outside the practice**. The helper
**simulates** these inbound X12 responses so the demo reaches a terminal state; in production they
arrive from the clearinghouse and payer.

| # | External response | Sender | Kanban result (observed) | Dashboard result | Ingest |
|---|---|---|---|---|---|
| E1 | **TA1** interchange ack (clean, ack A) | Clearinghouse | stays `ready_to_submit` | **Billing → Ready To Submit** | `POST /api/edi/ta1` |
| E2 | **999** functional ack (0 errors) | Clearinghouse | stays `ready_to_submit` | **Billing → Ready To Submit** | `POST /api/edi/999` |
| E3 | **277CA** claim ack (A1 — accepted) | Payer | claim → **`payer_response`** | **Payer / Denials / A/R → Payer Response** | `POST /api/edi/277` |

*Observed at E3: the card moved into **`payer_response`** (matched 1, status acknowledged).*

---

## Step 15 — DENIAL: the payer denies for lack of documentation

**Setup / Stimulus.** The payer's first adjudication **denies** the claim — documentation not
received (**CARC 16**, remarks M127/N706), denied amount **$250**, category **documentation**.

**What the user does.** The denial lands in **Denial Management**, auto-categorized.

**Kanban result.** The claim card moves to **`denial_appeal`**.
*Observed: `denial_appeal` (claim).*

**Dashboard result.** **Payer / Denials / A/R → Denial / Appeal** chip **+1**; **Denials → Denied**
**+1** *(observed: denied claims and total denials each moved up by one; the open-denials workflow
queue moved 8 → 9)*; **Revenue Cycle → Denied**; **Top Denial Reasons → CARC 16**; **Deadlines →
Appeal**.

**Under the hood.** `POST /api/denials` + `PUT /api/claims/{id}` (`denied`).

---

## Step 16 — APPEAL: the biller drafts and submits an appeal

**What the user does.** Uses the **appeal-drafter automation** to generate the letter, attaches the
missing records, and **submits** the appeal.

**Kanban result.** Card reads **`denial_appeal`** with an **appeal: submitted** state.
*Observed: `denial_appeal` (claim); appeal-drafter invoked, appeal submitted.*

**Dashboard result.** **Denials → Appeal** **+1**; the open-denials workflow queue moves back **9 →
8** (it is now an appeal-in-progress, not an unworked denial); **RCM Autopilot → Denials**;
**Automation** registers the drafter.

**Under the hood.** `POST /api/appeals/generate/{denialId}` + `POST /api/appeals` (`submitted`).

---

## Step 17 — PARTIAL PAYMENT: the appeal partially succeeds

**What the user does.** Posts the payment: on a **$250** charge — **$150 paid**, **$50 contractual
adjustment**, **$50 patient-responsibility residual**. Claim status → **partial**, balance **$50**.

**Kanban result.** The claim moves to **`patient_balance`** (status partial, $50 residual).
*Observed: `patient_balance` (claim).*

**Dashboard result.** **Payer / Denials / A/R → Patient Balance** chip; **Revenue Cycle → Partial**;
**A/R → 0-30** aging bucket reflects the $50; **total payments +1** *(observed: payments moved up as
the insurance payment posted)*; **RCM Autopilot → Payments**.

**Under the hood.** `POST /api/manual-payments` (recomputes balance; status `partial`).

---

## Step 18 — A/R WRITE-OFF: clear the residual

**What the user does.** **Writes off** the residual $50 and closes the denial.

**Kanban result.** Balance → **$0**; the claim settles in **`patient_balance`** (status **paid**); the
denial closes **written_off**. *Observed: `patient_balance` (claim, paid); denial written_off.*

**Dashboard result.** **Payer / Denials / A/R → Patient Balance** (now $0); **Revenue Cycle → Paid**;
**Practice KPIs / paid claims +1**; **A/R** total drops by $50; **total payments +1 again** (the
write-off adjustment) — net **+2 payments** for the journey.

**Under the hood.** `POST /api/manual-payments` (write-off adj) + `POST /api/denials/{id}/write-off`.

---

## End-state visibility (verified this run)

When the run finishes, the helper queries both surfaces and prints the proof, naming the Dashboard
widget+chip for each lane:

- **Kanban board** (`/api/workflow/board`): the claim is a live work-item in lane **`patient_balance`**
  (status paid, $0), which is **Dashboard → Payer / Denials / A/R → Patient Balance**.
- **Dashboard RCM widgets** (`/api/dashboard`): vs the post-clean baseline — **Total Claims +1**,
  **Paid +1**, **Total Denials +1**, **Payments +2** (the partial + the write-off).

(The *open*-work chips net back toward baseline because the journey fully resolves — paid,
written-off, closed — so there is no *open* billing work left. The cumulative RCM widgets retain the
contribution. There are no residual artifacts: the registration card cleared at scheduling, so the
board and the live Kanban agree card-for-card.)

---

## The journey at a glance

| # | Step | Kanban lane (observed) | Dashboard widget → chip / counter moved |
|---|---|---|---|
| 0 | Clean + baseline | — | (baseline snapshot) |
| 1 | Self-registration | `review_registration` | **Front Desk → Review Registration** +1 |
| 2 | Confirm email | `review_registration` | same (confirmed, pending) |
| 3 | Create chart | `patient_needs_schedule` | **Front Desk → Review Registration** −1, **Needs Appointment** +1 |
| 4 | History | `patient_needs_schedule` | **Front Desk → Needs Appointment** (chart problems/meds) |
| 5 | Coverage | `patient_needs_schedule` | **Front Desk → Needs Appointment** |
| 6 | Eligibility | `patient_needs_schedule` | **Risk Rails → E2 Eligibility** |
| 7 | Schedule | `patient_scheduled` (registration card clears) | **Front Desk → Scheduled** +1, **Needs Appointment** −1 |
| 8 | Arrive | `patient_arrived` | **Front Desk → Arrived** +1 |
| 9 | Check-in / encounter | `visit_in_progress` | **Clinical → Encounter In Progress** +1; Visits in Progress → In visit |
| 10 | Rooming + vitals | `visit_in_progress` | **Clinical → Encounter In Progress**; Visits in Progress → In visit |
| 11 | Sign | `ready_for_coding` | **Billing → Ready For Coding** +1; Visits in Progress → Signed |
| 12 | Coding → claim | `claim_needs_scrub` | **Billing → Claim Needs Scrub** +1; **Total Claims +1** |
| 12a | Automation | `claim_needs_scrub` (risk low) | **Denial Risk Tiers → Low** +1; Autopilot / Automation |
| 13 | Scrub | `claim_needs_scrub` | **Billing → Claim Needs Scrub**; Revenue Cycle → Review |
| 14 | Submit 837 | `ready_to_submit` | **Billing → Ready To Submit**; **EDI queue +1**; Submitted Today +1 |
| E1–E3 | TA1 / 999 / 277CA | `ready_to_submit` → `payer_response` | **Payer / Denials / A/R → Payer Response** |
| 15 | **Denial** | `denial_appeal` | **Denial / Appeal** +1; **Denied +1**; open denials 8→9 |
| 16 | **Appeal** | `denial_appeal` | **Denials → Appeal** +1; open denials 9→8 |
| 17 | **Partial payment** | `patient_balance` | **Patient Balance**; Revenue Cycle → Partial; A/R 0-30; **Payments +1** |
| 18 | **A/R write-off** | `patient_balance` (paid, $0) | **Patient Balance**; Revenue Cycle → Paid; **Paid +1**; **Payments +1** |

From Step 7 on there is **exactly one Robert card** on the board (the visit/claim card above) — the
registration card clears at scheduling, so the board and the live Kanban match card-for-card.

---

## Appendix — How to run, reset, and re-run DLP4

**Run it (primary path — the helper script).** From `jac2024/app/com/claimsprocessing`:

```
node tests/ui/build-dlp4-scenario.mjs <baseUrl> <staffEmail> <staffPassword>
```

It builds the whole journey end-to-end (automation on + exercised, external EDI acks, denial →
appeal → partial payment → write-off) and, **after every step**, reads both surfaces and prints
Robert's live **Kanban lane** plus the **Dashboard** RCM/workflow tiles — so the per-step state in
this manual is reproducible. It finishes with a visibility verification that maps the claim's terminal
lane to its Dashboard widget → chip and prints the RCM-widget deltas.

**Log in as the patient (portal).** Sign in as **`dlp-dlp4demo@test.practiceforceone.local`** with
the DLP4 portal password (printed in the helper run output — not published here).

**Email note.** The portal login + patient email stay the synthetic, ClearDLP-sweepable address
`dlp-dlp4demo@test.practiceforceone.local` (the **clean-at-first-step key**). A contact email of your
choice is recorded on the chart's NOTES.

**Cleans at the FIRST step, persists at the END.** ClearDLP runs as step 0; no teardown.

**It survives restages.** Dr. Chen, Medicare, and United American are resolved **by name** at run
time.

**The external EDI + adjudication steps are simulated, on purpose.** TA1/999/277CA, the denial, the
payment, and the write-off are posted to the real ingest/RCM endpoints so the demo reaches a terminal
state. In production these arrive from the clearinghouse and payer.

---

*Reference run — live build **1606**, **2026-06-27**: Robert Castellano (MRN DLP4-DEMO); Medicare A&B
+ United American; same-day 08:00 visit with Dr. Chen; vitals 128/78 · HR 72; **all 22 automation
flags ON** (coding assist mock, risk-score **low**, autopilot **executed**); claim ($250) submitted →
277CA **acknowledged** → **denied** (CARC 16 / M127) → **appealed** → **partial payment** ($150 paid,
$50 contractual adj, $50 residual) → **A/R write-off** ($50) → balance **$0**, denial **written_off**.
Per-step visibility captured on both surfaces; terminal lane `patient_balance` = **Dashboard → Payer /
Denials / A/R → Patient Balance**; RCM widgets +1 claim / +1 paid / +1 denial / +2 payments. Driver:
`tests/ui/build-dlp4-scenario.mjs` (now snapshots both surfaces after each step).*
