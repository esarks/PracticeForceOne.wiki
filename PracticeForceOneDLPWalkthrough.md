# PracticeForceOne — DLP4 Day-in-the-Life Walkthrough (Training Manual)

**What this is.** A complete, teachable walkthrough of one patient's entire journey through
PracticeForceOne — self-registration → chart → history → scheduling → visit → documentation →
coding → claim submission → the external clearinghouse/payer round-trip → **denial → appeal →
partial payment → A/R write-off** — with **every automation feature turned on and exercised.**
For **every step** it shows you the four teaching pieces *plus* a concrete result on **both** the
**Kanban board** and the **Dashboard**:

1. **Setup / the stimulus** — what triggers the step.
2. **What the user does** — the concrete action.
3. **Kanban result** — the card and the lane it lands in.
4. **Dashboard result** — the **widget → chip** that reflects it.
5. **Under the hood** — the API call.

This is "DLP4" — the fourth scripted *Day in the Life of a Patient* journey, fully automated and
runnable on demand (see the **Appendix**).

> **Last verified end-to-end:** live build **2192**, 2026-06-26. All **22 automation flags ON** and
> exercised; the claim went submitted → acknowledged → **denied (lack of documentation)** →
> **appealed** → **partial payment ($150 paid, $50 contractual adj, $50 residual)** → **A/R
> write-off** → balance **$0**, denial **written_off**. **Visibility verified:** the claim is live on
> the **Kanban board** in lane `patient_balance`, which is the **Dashboard → Billing Pipeline (Board)
> → Patient balance** chip; the Dashboard's RCM widgets moved **+1 claim, +1 paid, +1 denial,
> +2 payments**.

---

## The two surfaces — how the Dashboard is actually laid out

PracticeForceOne projects all work into **one model**, rendered through **two lenses**:

- **The Kanban board** (`GET /api/workflow/board`) — one **card** per work-item that walks the
  **lanes**; each lane has a count (`laneCounts`).
- **The Dashboard** (`GET /api/dashboard` + `/api/dashboard/workflow-summary` + `/api/workflow/board`)
  — a grid of **widgets**, each holding **chips** (the small counters). Importantly, **a board lane is
  not its own tile — it is a *chip inside a board widget***. The three board widgets are:

  | Dashboard widget | Chips (each links to its Kanban lane) |
  |---|---|
  | **Front Desk Queue** | Registration review · Needs appointment · Scheduled · Needs pre-check-in · Arrived · Insurance exception · Blocked/no-show |
  | **Clinical Queue (Board)** | Ready for intake · Ready to encounter · Ready for provider · Visit in progress · Documentation incomplete · Ready to sign · Clinical follow-up |
  | **Billing Pipeline (Board)** | Ready for coding · Ready to claim · Needs scrub · Ready to submit · Payer response · Denial / appeal · A/R follow-up · Patient balance |

  Plus rollup + RCM widgets: **Intake** (portal registrations), **Visits in Progress**,
  **Practice KPIs** (Total Claims, Submitted Today, Revenue at Risk, Avg Days A/R),
  **Revenue Cycle** (Draft·Review·Ready·Submitted·Paid·Partial·Denied), **A/R** (aging buckets),
  **Denials** (Denied·Appeal·Won), **Top Denial Reasons** (CARC mix), **Risk Rails**
  (E2 Eligibility·E3 Auth·E4 Edits), **Denial Risk Tiers** (Critical/High/Medium/Low),
  **Autopilot**, **RCM Autopilot** (Denials·Payments·Balances), **Automation**, **Deadlines**, and
  the **Event Feed**.

**So "visible in both" means:** the lane the card is in on the Kanban board is the **same chip**
inside one of the three board widgets on the Dashboard. Billing steps *also* move an RCM widget
(Practice KPIs / Revenue Cycle / A/R / Denials). Each step below names the widget → chip.

> Note on a full run: DLP4 runs the *entire* journey in one pass, so each lane below is the card's
> position **at that moment**. When the run finishes, the card has reached its terminal lane and the
> cumulative RCM widgets retain the contribution.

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
the clinical/scheduling validation gates. They are then **exercised** on Robert's claim. *(RBAC/MFA/
DB-pool are platform-security env flags, not AI features, and are out of scope.)*

---

## Step 1 — Robert self-registers

**Setup / Stimulus.** Robert has palpitations and decides to see **Dr. Chen at Bayside Cardiology**.

**What the user does.** In the **patient portal**, **Register / New Patient** with demographics,
emergency contact Anita, insurance (Medicare A&B + United American), reason "Heart checkup," history.

**Kanban result.** A new card **"Castellano, Robert"** appears in lane **`review_registration`**.

**Dashboard result.** **Intake** widget → **Review** count +1; **Front Desk Queue** widget →
**Registration review** chip +1.

**Under the hood.** `POST /api/portal/auth/register`.

---

## Step 2 — Robert confirms his email

**What the user does.** Enters the verification code to **confirm his email**.

**Kanban result.** Card **stays in `review_registration`** (email-confirmed, awaiting staff review).

**Dashboard result.** Same **Front Desk Queue → Registration review** chip and **Intake → Review**
count still hold it (confirmed-but-pending). *(Counts unchanged — same pending item, visible on both.)*

**Under the hood.** `POST /api/portal/auth/confirm-email`.

---

## Step 3 — The clerk creates the chart

**What the user does.** The clerk reviews the registration and clicks **Create Patient / Activate**.

**Kanban result.** Card moves **`review_registration` → `patient_needs_schedule`**.

**Dashboard result.** **Front Desk Queue** widget → **Registration review** chip −1, **Needs
appointment** chip +1; **Intake** widget → **Needs Appt** +1.

**Under the hood.** `PUT /api/admin/portal-users/{id}/create-patient` + `PUT /api/patients/{id}`.

---

## Step 4 — The MA reconciles the medical history

**What the user does.** Records **problems** (diabetes E11.9; prostate cancer C61), **medications**
(Tresiba, Ozempic, Rosuvastatin), confirms **no prior cardiac history** + PCP.

**Kanban result.** Card sits in **`patient_needs_schedule`**; the card shows the new problem +
medication lists.

**Dashboard result.** **Front Desk Queue → Needs appointment** chip holds the card (the structured
history is chart-level data — it doesn't have its own RCM widget).

**Under the hood.** `POST /api/patients/{id}/problems` (×2), `POST /api/patients/{id}/medications` (×3).

---

## Step 5 — The clerk records coverage

**What the user does.** Adds **Medicare A&B** (primary) + **United American** (secondary).

**Kanban result.** Card remains in **`patient_needs_schedule`**; insurance summary lists both payers.

**Dashboard result.** **Front Desk Queue → Needs appointment** chip holds the card; coverage is on
the chart for the eventual claim.

**Under the hood.** `POST /api/patient-insurances` (×2; payers resolved by name).

---

## Step 6 — Front desk verifies eligibility

**What the user does.** Runs an **eligibility check** on Medicare.

**Kanban result.** Card in **`patient_needs_schedule`** with an **eligibility: ACTIVE** badge.

**Dashboard result.** **Risk Rails** widget → **E2 Eligibility** chip reflects the verification.

**Under the hood.** `POST /api/eligibility/check`.

---

## Step 7 — Schedule the same-day visit with Dr. Chen

**What the user does.** Books a **Cardiology Office Visit** today on Dr. Chen's schedule.

**Kanban result.** Card moves **`patient_needs_schedule` → `patient_scheduled`**.

**Dashboard result.** **Front Desk Queue** widget → **Scheduled** chip +1.

**Under the hood.** `POST /api/appointments`.

---

## Step 8 — Robert arrives and checks in

**What the user does.** Front desk **marks Robert arrived**.

**Kanban result.** Card moves **`patient_scheduled` → `patient_arrived`**.

**Dashboard result.** **Front Desk Queue** widget → **Arrived** chip +1.

**Under the hood.** `PUT /api/appointments/{id}` (`arrived`).

---

## Step 9 — Check-in opens the visit

**What the user does.** Front desk **completes check-in**, creating the **encounter**.

**Kanban result.** Card moves **`patient_arrived` → `ready_for_intake`**.

**Dashboard result.** **Clinical Queue (Board)** widget → **Ready for intake** chip +1; **Visits in
Progress** widget → **In visit** count picks it up.

**Under the hood.** `POST /api/encounters` + `PUT /api/appointments/{id}` (`checked_in`).

---

## Step 10 — Rooming + vitals

**What the user does.** The MA records **vitals** — BP **128/78**, HR **72**.

**Kanban result.** Card walks **`ready_for_intake` → `ready_for_provider` → `visit_in_progress`**.

**Dashboard result.** **Clinical Queue (Board)** widget → **Ready for provider** then **Visit in
progress** chips; **Visits in Progress** widget → **In visit**.

**Under the hood.** `POST /api/encounters/{id}/vitals` + `PUT /api/appointments/{id}` (`in_progress`).

---

## Step 11 — Dr. Chen documents and signs

**What the user does.** Writes the note and **signs** the encounter.

**Kanban result.** Signing creates a **charge review**; card moves to **`ready_for_coding`**.

**Dashboard result.** **Clinical Queue (Board) → Ready to sign** clears; **Billing Pipeline (Board)**
widget → **Ready for coding** chip +1; **Visits in Progress** widget → **Signed**.

**Under the hood.** `PUT /api/encounters/{id}/note` + `POST /api/encounters/{id}/sign`.

---

## Step 12 — Coding turns the visit into a claim

**What the user does.** The coder approves the **charge review** into a **claim**.

**Kanban result.** Card moves **`ready_for_coding` → `claim_needs_scrub`**.

**Dashboard result.** **Billing Pipeline (Board)** widget → **Needs scrub** chip +1; **Practice KPIs**
widget → **Total Claims** +1; **Revenue Cycle** widget → **Review** stage.

**Under the hood.** `POST /api/charge-review/{id}/approve`.

---

## Step 12a — Automation runs on the claim

**What the system does.** **Coding assist** suggests codes, **denial-risk scoring** bands the claim
(e.g., **low**), and an **autopilot one-tap** execution is recorded.

**Kanban result.** The claim card shows a **risk badge** (board B3 risk tier).

**Dashboard result.** **Denial Risk Tiers** widget → **Low** chip +1; **Autopilot** + **Automation**
widgets register the activity; **Risk Rails** widget reflects claim-review readiness.

**Under the hood.** `POST /api/coding/suggest`, `POST /api/claims/{id}/risk-score`,
`POST /api/autopilot-executions`.

---

## Step 13 — Pre-submission scrub

**What the user does.** Runs the **claim scrub**.

**Kanban result.** Card stays in **`claim_needs_scrub`** with a clean verdict.

**Dashboard result.** **Billing Pipeline (Board) → Needs scrub** chip; **Revenue Cycle → Review**.

**Under the hood.** `GET /api/claim-scrub-preview`.

---

## Step 14 — Submit the 837 to the clearinghouse

**What the user does.** **Submits** the claim; an **837 batch** is generated.

**Kanban result.** Card moves **`claim_needs_scrub` → `ready_to_submit` → `payer_response`**.

**Dashboard result.** **Billing Pipeline (Board)** widget → **Ready to submit** then **Payer
response** chips; **Revenue Cycle** widget → **Submitted** stage; **Practice KPIs → Submitted Today**
+1.

**Under the hood.** `POST /api/edi` with `{ claimIds: [...] }`.

---

## Necessary External Steps — the clearinghouse & payer (via EDI)

After the 837 goes out, the next responses come from **outside the practice**. The helper
**simulates** these inbound X12 responses so the demo reaches a terminal state; in production they
arrive from the clearinghouse and payer.

| # | External response | Sender | Kanban result | Dashboard result | Ingest |
|---|---|---|---|---|---|
| E1 | **TA1** interchange ack | Clearinghouse | stays `payer_response` | **Billing Pipeline (Board) → Payer response** | `POST /api/edi/ta1` |
| E2 | **999** functional ack | Clearinghouse | stays `payer_response` | **Billing Pipeline (Board) → Payer response** | `POST /api/edi/999` |
| E3 | **277CA** claim ack | Payer | claim → **acknowledged** | **Billing Pipeline (Board) → Payer response** | `POST /api/edi/277` (A1) |

---

## Step 15 — DENIAL: the payer denies for lack of documentation

**Setup / Stimulus.** The payer's first adjudication **denies** the claim — documentation not
received (**CARC 16**, remarks M127/N706).

**What the user does.** The denial lands in **Denial Management**, auto-categorized **documentation**.

**Kanban result.** The claim card moves to **`denial_appeal`**.

**Dashboard result.** **Billing Pipeline (Board)** widget → **Denial / appeal** chip +1; **Denials**
widget → **Denied** chip +1; **Revenue Cycle** widget → **Denied** stage; **Top Denial Reasons**
widget shows **CARC 16**; **Deadlines** widget → **Appeal** chip.

**Under the hood.** `POST /api/denials` (CARC 16; auto-category, priority, appeal deadline).

---

## Step 16 — APPEAL: the biller drafts and submits an appeal

**What the user does.** Uses the **appeal-drafter automation** to generate the letter, attaches the
records, and **submits** the appeal.

**Kanban result.** Card reads **`denial_appeal`** with an **appeal: submitted** state.

**Dashboard result.** **Denials** widget → **Appeal** chip +1; **Billing Pipeline (Board) → Denial /
appeal** chip holds it; **RCM Autopilot** widget → **Denials** chip; **Automation** widget registers
the drafter.

**Under the hood.** `POST /api/appeals/generate/{denialId}` + `POST /api/appeals` (`submitted`).

---

## Step 17 — PARTIAL PAYMENT: the appeal partially succeeds

**What the user does.** Posts the payment: on a $250 charge — **$150 paid**, **$50 contractual
adjustment**, **$50 residual**.

**Kanban result.** The claim moves to **`ar_follow_up` / `patient_balance`** (status **partial**,
balance **$50**).

**Dashboard result.** **Billing Pipeline (Board)** widget → **A/R follow-up** / **Patient balance**
chips; **Revenue Cycle** widget → **Partial** stage; **A/R** widget → **0-30** aging bucket reflects
the $50; **RCM Autopilot** widget → **Payments** chip.

**Under the hood.** `POST /api/manual-payments` (recomputes balance; status `partial`).

---

## Step 18 — A/R WRITE-OFF: clear the residual

**What the user does.** **Writes off** the residual and closes the denial.

**Kanban result.** Balance → **$0**; card settles in **`patient_balance`** (status **paid**); the
denial closes **written_off**.

**Dashboard result.** **Billing Pipeline (Board) → Patient balance** chip (now $0); **Revenue Cycle**
widget → **Paid** stage; **A/R** widget total drops by $50; **Denials** widget open count −1.

**Under the hood.** `POST /api/manual-payments` (write-off adj) + `POST /api/denials/{id}/write-off`.

---

## End-state visibility (verified each run)

When the run finishes, the helper queries both surfaces and prints the proof, naming the Dashboard
widget+chip for each lane:

- **Kanban board** (`/api/workflow/board`): the claim is a live work-item — last verified in lane
  **`patient_balance`**, which is **Dashboard → Billing Pipeline (Board) → Patient balance**.
- **Dashboard RCM widgets** (`/api/dashboard`): **Practice KPIs → Total Claims +1**, **Revenue Cycle
  → Paid +1**, **Denials → Denied +1**, and **+2 payments** (the partial + the write-off) vs the
  post-clean baseline.

(The *open*-work chips net back to baseline because the journey fully resolves — paid, written-off,
closed — so there's no *open* work left. The cumulative RCM widgets retain the contribution.)

---

## The journey at a glance

| # | Step | Kanban lane | Dashboard widget → chip |
|---|---|---|---|
| 1 | Self-registration | `review_registration` | Intake → Review +1; **Front Desk Queue → Registration review** +1 |
| 2 | Confirm email | `review_registration` | same (confirmed, pending) |
| 3 | Create chart | `patient_needs_schedule` | **Front Desk Queue → Needs appointment** +1; Intake → Needs Appt +1 |
| 4 | History | `patient_needs_schedule` | **Front Desk Queue → Needs appointment** (chart problems/meds) |
| 5 | Coverage | `patient_needs_schedule` | **Front Desk Queue → Needs appointment** |
| 6 | Eligibility | `patient_needs_schedule` | **Risk Rails → E2 Eligibility** |
| 7 | Schedule | `patient_scheduled` | **Front Desk Queue → Scheduled** +1 |
| 8 | Arrive | `patient_arrived` | **Front Desk Queue → Arrived** +1 |
| 9 | Check-in | `ready_for_intake` | **Clinical Queue (Board) → Ready for intake** +1; Visits in Progress → In visit |
| 10 | Rooming + vitals | `ready_for_provider` → `visit_in_progress` | **Clinical Queue (Board) → Ready for provider / Visit in progress** |
| 11 | Sign | `ready_for_coding` | **Billing Pipeline (Board) → Ready for coding** +1; Visits in Progress → Signed |
| 12 | Coding → claim | `claim_needs_scrub` | **Billing Pipeline (Board) → Needs scrub** +1; Practice KPIs → Total Claims +1 |
| 12a | Automation | (risk badge on card) | **Denial Risk Tiers → Low** +1; Autopilot / Automation widgets |
| 13 | Scrub | `claim_needs_scrub` | **Billing Pipeline (Board) → Needs scrub**; Revenue Cycle → Review |
| 14 | Submit 837 | `ready_to_submit` → `payer_response` | **Billing Pipeline (Board) → Ready to submit / Payer response**; Practice KPIs → Submitted Today +1 |
| E1–E3 | TA1 / 999 / 277CA | `payer_response` → acknowledged | **Billing Pipeline (Board) → Payer response** |
| 15 | **Denial** | `denial_appeal` | **Billing Pipeline (Board) → Denial / appeal** +1; **Denials → Denied** +1 |
| 16 | **Appeal** | `denial_appeal` | **Denials → Appeal** +1; Billing Pipeline → Denial / appeal |
| 17 | **Partial payment** | `ar_follow_up` / `patient_balance` | **Billing Pipeline (Board) → A/R follow-up / Patient balance**; Revenue Cycle → Partial; A/R → 0-30 |
| 18 | **A/R write-off** | `patient_balance` (paid, $0) | **Billing Pipeline (Board) → Patient balance**; Revenue Cycle → Paid; Denials open −1 |

---

## Appendix — How to run, reset, and re-run DLP4

**Run it (primary path — the helper script).** From `jac2024/app/com/claimsprocessing`:

```
node tests/ui/build-dlp4-scenario.mjs <baseUrl> <staffEmail> <staffPassword>
```

It builds the whole journey end-to-end (automation on + exercised, external EDI acks, denial →
appeal → partial payment → write-off), then runs a **visibility verification** that prints, for the
claim's live board lane, the **Dashboard widget → chip** it maps to, plus the RCM-widget deltas.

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

*Reference run — live build **2192**, 2026-06-26: Robert Castellano (MRN DLP4-DEMO); Medicare A&B +
United American; same-day 08:00 visit with Dr. Chen; vitals 128/78 · HR 72; **all 22 automation flags
ON** (coding assist, risk-score **low**, autopilot exercised); claim ($250) submitted → 277CA
**acknowledged** → **denied** (CARC 16) → **appealed** → **partial payment** ($150 paid, $50 adj,
balance $50) → **A/R write-off** ($50) → balance **$0**, denial **written_off**. Visibility: claim
live on the board in lane `patient_balance` = **Dashboard → Billing Pipeline (Board) → Patient
balance**; RCM widgets +1 claim / +1 paid / +1 denial / +2 payments. Driver:
`tests/ui/build-dlp4-scenario.mjs`.*
