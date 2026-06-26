# PracticeForceOne — DLP4 Day-in-the-Life Walkthrough (Training Manual)

**What this is.** A complete, teachable walkthrough of one patient's entire journey through
PracticeForceOne — self-registration → chart → history → scheduling → visit → documentation →
coding → claim submission → the external clearinghouse/payer round-trip → **denial → appeal →
partial payment → A/R write-off** — with **every automation feature turned on and exercised.**
For **every step** it shows you the four teaching pieces *plus* a concrete, verifiable result on
**both** the **Kanban board** and the **Dashboard**:

1. **Setup / the stimulus** — what triggers the step.
2. **What the user does** — the concrete action.
3. **Kanban result** — the card and the lane it lands in.
4. **Dashboard result** — the tile/metric that reflects it.
5. **Under the hood** — the API call.

This is "DLP4" — the fourth scripted *Day in the Life of a Patient* journey, fully automated and
runnable on demand (see the **Appendix**).

> **Last verified end-to-end:** live build **2192**, 2026-06-26. All **22 automation flags ON** and
> exercised; the claim went submitted → acknowledged → **denied (lack of documentation)** →
> **appealed** → **partial payment ($150 paid, $50 contractual adj, $50 residual)** → **A/R
> write-off** → balance **$0**, denial **written_off**. **Visibility verified:** the claim is live
> on the **Kanban board** (lane `patient_balance`) and the **Dashboard** RCM tiles moved **+1 claim,
> +1 paid, +1 denial, +2 payments** for this run.

---

## The two surfaces — one model, two lenses

PracticeForceOne projects all work into **one model** and renders it through **two lenses**:

- **The Kanban board** (`GET /api/workflow/board`) — one **card** per work-item that **walks the
  lanes** left to right. Each lane has a count (`laneCounts`).
- **The Dashboard** (`GET /api/dashboard` + `GET /api/dashboard/workflow-summary`) — the **same
  projection** shown as **tiles**. The Dashboard's **board/workflow tiles equal the Kanban lane
  counts** (a deploy-gated invariant), and it adds **RCM tiles** that accumulate: **Claims, EDI
  Queue, Eligibility, Denials, Payments, A/R balance**.

**Why this matters for "visible in both":** wherever a card sits on the Kanban board, the
**same lane is a tile on the Dashboard** — so every step is visible on both surfaces. Billing steps
*also* move a cumulative RCM tile. Each step below names both.

> Note on a full run: because DLP4 runs the *entire* journey in one pass, each intermediate lane is
> the card's position **at that moment** (real-time). When the run finishes, the card has reached
> its terminal lane and the cumulative RCM tiles retain the contribution. The per-step results below
> are what you see **as each step happens**.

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
the clinical/scheduling validation gates. They are then **exercised** on Robert's claim (coding
assist, denial-risk scoring, autopilot one-tap). *(RBAC/MFA/DB-pool are platform-security env flags,
not AI features, and are out of scope.)*

---

## Step 1 — Robert self-registers

**Setup / Stimulus.** Robert has palpitations and decides to see **Dr. Chen at Bayside Cardiology**.

**What the user does.** In the **patient portal**, **Register / New Patient** with demographics,
emergency contact Anita, insurance (Medicare A&B + United American), reason "Heart checkup," and
history. He submits.

**Kanban result.** A new card **"Castellano, Robert"** appears in **`review_registration`** (lane
count +1).

**Dashboard result.** The **Review Registration** board-tile +1 (mirrors the lane); the **Portal
Users** tile's **pending-review** count +1.

**Under the hood.** `POST /api/portal/auth/register`.

---

## Step 2 — Robert confirms his email

**Setup / Stimulus.** A verification code was issued.

**What the user does.** Enters the code to **confirm his email**.

**Kanban result.** The card **stays in `review_registration`** (now email-confirmed, still awaiting
staff review).

**Dashboard result.** Still counted on the **Review Registration** board-tile; the **Portal Users**
tile shows it as confirmed-but-pending. *(Counts unchanged — the same pending item, visible on both
surfaces.)*

**Under the hood.** `POST /api/portal/auth/confirm-email`.

---

## Step 3 — The clerk creates the chart

**Setup / Stimulus.** An email-confirmed registration sits in the review queue.

**What the user does.** The clerk reviews it and **Create Patient / Activate**.

**Kanban result.** The card moves **`review_registration` → `patient_needs_schedule`**
(Review Registration −1, Patient Needs Appointment +1).

**Dashboard result.** The two board-tiles shift in lock-step (Review Registration −1, Patient Needs
Appointment +1); the **Portal Users** tile flips **pending → active**.

**Under the hood.** `PUT /api/admin/portal-users/{id}/create-patient` + `PUT /api/patients/{id}`.

---

## Step 4 — The MA reconciles the medical history

**Setup / Stimulus.** Robert self-reported history; the MA structures it onto the chart.

**What the user does.** Records **problems** (diabetes E11.9; prostate cancer C61), **medications**
(Tresiba, Ozempic, Rosuvastatin), confirms **no prior cardiac history** + PCP.

**Kanban result.** The card sits in **`patient_needs_schedule`**; opening it shows the new problem
list + medication list.

**Dashboard result.** The **Patient Needs Appointment** board-tile holds the card; the chart's
problem/medication panels are populated (chart-level data — no separate RCM tile).

**Under the hood.** `POST /api/patients/{id}/problems` (×2), `POST /api/patients/{id}/medications` (×3).

---

## Step 5 — The clerk records coverage

**What the user does.** Adds **Medicare A&B** (primary) + **United American** (secondary).

**Kanban result.** Card remains in **`patient_needs_schedule`**; the card's insurance summary now
lists both payers.

**Dashboard result.** The **Patient Needs Appointment** board-tile holds the card; coverage is on
the chart, ready for the claim later.

**Under the hood.** `POST /api/patient-insurances` (×2; payers resolved by name).

---

## Step 6 — Front desk verifies eligibility

**What the user does.** Runs an **eligibility check** on Medicare.

**Kanban result.** Card in **`patient_needs_schedule`**; the card shows an **eligibility: ACTIVE**
badge.

**Dashboard result.** The **Eligibility** tile (`/api/dashboard/workflow-summary` → `eligibility`)
reflects the verification.

**Under the hood.** `POST /api/eligibility/check`.

---

## Step 7 — Schedule the same-day visit with Dr. Chen

**What the user does.** Books a **Cardiology Office Visit** today on Dr. Chen's schedule.

**Kanban result.** Card moves **`patient_needs_schedule` → `patient_scheduled`** (lane +1); shows
the appointment time + Dr. Chen.

**Dashboard result.** The **Patient Scheduled** board-tile +1; the appointment appears on the
calendar.

**Under the hood.** `POST /api/appointments`.

---

## Step 8 — Robert arrives and checks in

**What the user does.** Front desk **marks Robert arrived**.

**Kanban result.** Card moves **`patient_scheduled` → `patient_arrived`**.

**Dashboard result.** The **Patient Arrived** board-tile +1.

**Under the hood.** `PUT /api/appointments/{id}` (`arrived`).

---

## Step 9 — Check-in opens the visit

**What the user does.** Front desk **completes check-in**, creating the **encounter**.

**Kanban result.** Card moves **`patient_arrived` → `ready_for_intake`** (a clinical encounter now
exists).

**Dashboard result.** The **Ready for Intake** board-tile +1.

**Under the hood.** `POST /api/encounters` + `PUT /api/appointments/{id}` (`checked_in`).

---

## Step 10 — Rooming + vitals

**What the user does.** The MA records **vitals** — BP **128/78**, HR **72**.

**Kanban result.** Card walks **`ready_for_intake` → `ready_for_provider` → `visit_in_progress`**.

**Dashboard result.** The board-tiles for those lanes update in step (Ready for Provider, then Visit
in Progress).

**Under the hood.** `POST /api/encounters/{id}/vitals` + `PUT /api/appointments/{id}` (`in_progress`).

---

## Step 11 — Dr. Chen documents and signs

**What the user does.** Writes the note and **signs** the encounter.

**Kanban result.** Signing creates a **charge review**; card moves to **`ready_for_coding`**.

**Dashboard result.** The **Ready for Coding** board-tile +1; the **Claim Review** workflow tile
(`/api/dashboard/workflow-summary` → `claimReview`) picks it up.

**Under the hood.** `PUT /api/encounters/{id}/note` + `POST /api/encounters/{id}/sign`.

---

## Step 12 — Coding turns the visit into a claim

**What the user does.** The coder approves the **charge review** into a **claim**.

**Kanban result.** Card moves **`ready_for_coding` → `claim_needs_scrub`**.

**Dashboard result.** The **Claim Needs Scrub** board-tile +1; the **Claims** RCM tile **+1**
(`totalClaims`).

**Under the hood.** `POST /api/charge-review/{id}/approve`.

---

## Step 12a — Automation runs on the claim

**Setup / Stimulus.** The claim exists; all automation flags are ON.

**What the user does / system does.** **Coding assist** suggests codes, **denial-risk scoring** bands
the claim (e.g., **low**), and an **autopilot one-tap** execution is recorded.

**Kanban result.** The claim card shows a **risk badge** (B3 risk tier on the board).

**Dashboard result.** The **Automation Activity** tile registers the autopilot execution; the claim
carries its risk band.

**Under the hood.** `POST /api/coding/suggest`, `POST /api/claims/{id}/risk-score`,
`POST /api/autopilot-executions`.

---

## Step 13 — Pre-submission scrub

**What the user does.** Runs the **claim scrub**.

**Kanban result.** Card stays in **`claim_needs_scrub`** with a clean scrub verdict.

**Dashboard result.** The **Claim Needs Scrub** board-tile / **Claim Review** workflow tile reflect
the scrub state.

**Under the hood.** `GET /api/claim-scrub-preview`.

---

## Step 14 — Submit the 837 to the clearinghouse

**What the user does.** **Submits** the claim; an **837 batch** is generated.

**Kanban result.** Card moves **`claim_needs_scrub` → `ready_to_submit` → `payer_response`**.

**Dashboard result.** The **EDI Queue** tile +1 (`/api/dashboard/workflow-summary` → `ediQueue`); the
board-tiles for those lanes update.

**Under the hood.** `POST /api/edi` with `{ claimIds: [...] }`.

---

## Necessary External Steps — the clearinghouse & payer (via EDI)

After the 837 goes out, the next responses come from **outside the practice**. In the automated run
the helper **simulates** these inbound X12 responses so the demo reaches a terminal state; in
production they arrive from the clearinghouse and payer.

| # | External response | Sender | Kanban result | Dashboard result | Ingest |
|---|---|---|---|---|---|
| E1 | **TA1** interchange ack | Clearinghouse | card stays `payer_response` (accepted) | EDI acks reflected | `POST /api/edi/ta1` |
| E2 | **999** functional ack | Clearinghouse | card stays `payer_response` (accepted) | EDI acks reflected | `POST /api/edi/999` |
| E3 | **277CA** claim ack | Payer | claim → **acknowledged** | Claims status advances | `POST /api/edi/277` (A1) |

---

## Step 15 — DENIAL: the payer denies for lack of documentation

**Setup / Stimulus.** The payer's first adjudication **denies** the claim — required documentation
not received (**CARC 16**, remarks M127/N706).

**What the user does.** Nothing yet — the denial lands in the **Denial Management** queue,
auto-categorized **documentation**.

**Kanban result.** The claim card moves to **`denial_appeal`** (denied).

**Dashboard result.** The **Denials** RCM tile **+1** (`totalDenials` / `openDenials`); the
**Denial / Appeal** board-tile +1.

**Under the hood.** `POST /api/denials` (CARC 16; auto-category, priority, appeal deadline).

---

## Step 16 — APPEAL: the biller drafts and submits an appeal

**Setup / Stimulus.** A documentation denial is appealable — the records exist.

**What the user does.** Uses the **appeal-drafter automation** to generate the letter, attaches the
records, and **submits** the appeal.

**Kanban result.** The card reads **`denial_appeal`** with an **appeal: submitted** state.

**Dashboard result.** The **Denial / Appeal** board-tile holds the item; the **Automation Activity**
tile registers the drafter.

**Under the hood.** `POST /api/appeals/generate/{denialId}` + `POST /api/appeals` (`submitted`).

---

## Step 17 — PARTIAL PAYMENT: the appeal partially succeeds

**Setup / Stimulus.** The payer reprocesses and **partially pays**.

**What the user does.** Posts the payment: on a $250 charge — **$150 paid**, **$50 contractual
adjustment**, **$50 residual**.

**Kanban result.** The claim moves to **`ar_follow_up` / `patient_balance`** (status **partial**,
balance **$50**).

**Dashboard result.** The **Payments** RCM tile **+1**; the **A/R balance** reflects the $50
residual; the **AR Follow-up** board-tile holds it.

**Under the hood.** `POST /api/manual-payments` (recomputes balance; status `partial`).

---

## Step 18 — A/R WRITE-OFF: clear the residual

**Setup / Stimulus.** A small **$50** residual remains in A/R.

**What the user does.** **Writes off** the residual and closes the denial.

**Kanban result.** The claim's balance → **$0**; the card settles in **`patient_balance`** (status
**paid**); the denial closes as **written_off**.

**Dashboard result.** The **Payments** RCM tile **+1** (the write-off adjustment); the **Denials**
open count **−1** (closed); the **A/R balance** drops by $50.

**Under the hood.** `POST /api/manual-payments` (write-off adj) + `POST /api/denials/{id}/write-off`.

---

## End-state visibility (verified each run)

When the run finishes, the helper queries both surfaces and prints the proof:

- **Kanban board** (`/api/workflow/board`): the claim is a **live work-item** — last verified in lane
  **`patient_balance`** (status `paid`).
- **Dashboard** (`/api/dashboard`): RCM tiles moved **+1 claim, +1 paid, +1 denial, +2 payments**
  vs the post-clean baseline.

(The *open*-work tiles — eligibility/claimReview/ediQueue/openDenials/arFollowup — net back to their
baseline because the journey fully resolves: paid, written-off, closed. That's correct — there's no
*open* work left. The cumulative RCM tiles retain the contribution.)

---

## The journey at a glance

| # | Step | Kanban lane | Dashboard |
|---|---|---|---|
| 1 | Self-registration | `review_registration` | Review Registration tile +1; Portal Users pending +1 |
| 2 | Confirm email | `review_registration` (stays) | same tile (confirmed, pending) |
| 3 | Create chart | `patient_needs_schedule` | board-tiles shift; Portal Users active +1 |
| 4 | History | `patient_needs_schedule` | board-tile holds card; chart problems/meds |
| 5 | Coverage | `patient_needs_schedule` | board-tile holds card; coverage on chart |
| 6 | Eligibility | `patient_needs_schedule` | **Eligibility** tile |
| 7 | Schedule | `patient_scheduled` | Patient Scheduled tile +1; calendar |
| 8 | Arrive | `patient_arrived` | Patient Arrived tile +1 |
| 9 | Check-in | `ready_for_intake` | Ready for Intake tile +1 |
| 10 | Rooming + vitals | `ready_for_provider` → `visit_in_progress` | those board-tiles update |
| 11 | Sign | `ready_for_coding` | Ready for Coding tile +1; **Claim Review** |
| 12 | Coding → claim | `claim_needs_scrub` | **Claims** +1 |
| 12a | Automation | (risk badge on card) | **Automation Activity** tile |
| 13 | Scrub | `claim_needs_scrub` | Claim Review / scrub |
| 14 | Submit 837 | `ready_to_submit` → `payer_response` | **EDI Queue** +1 |
| E1–E3 | TA1 / 999 / 277CA | `payer_response` → **acknowledged** | EDI acks; claim status |
| 15 | **Denial** | `denial_appeal` | **Denials** +1 |
| 16 | **Appeal** | `denial_appeal` (submitted) | Denial/Appeal tile; **Automation** |
| 17 | **Partial payment** | `ar_follow_up` / `patient_balance` | **Payments** +1; **A/R balance** |
| 18 | **A/R write-off** | `patient_balance` (paid, $0) | **Payments** +1; Denials open −1 |

---

## Appendix — How to run, reset, and re-run DLP4

**Run it (primary path — the helper script).** From `jac2024/app/com/claimsprocessing`:

```
node tests/ui/build-dlp4-scenario.mjs <baseUrl> <staffEmail> <staffPassword>
```

It builds the whole journey end-to-end (automation on + exercised, external EDI acks, denial →
appeal → partial payment → write-off), then runs a **visibility verification** that confirms the
journey on both the Kanban board and the Dashboard, and prints a JSON summary.

**Log in as the patient (portal).** Sign in as **`dlp-dlp4demo@test.practiceforceone.local`** with
the DLP4 portal password (printed in the helper run output — not published here).

**Email note.** The portal login + patient email stay the synthetic, ClearDLP-sweepable address
`dlp-dlp4demo@test.practiceforceone.local` (the **clean-at-first-step key**). A contact email of your
choice is recorded on the chart's NOTES.

**Cleans at the FIRST step, persists at the END.** ClearDLP runs as step 0; no teardown, so the
finished journey is left intact for review.

**It survives restages.** Dr. Chen, Medicare, and United American are resolved **by name** at run
time.

**The external EDI + adjudication steps are simulated, on purpose.** TA1/999/277CA, the denial, the
payment, and the write-off are posted to the real ingest/RCM endpoints so the demo reaches a terminal
state. In production these arrive from the clearinghouse and payer and you work the denial/appeal/
write-off in the app.

---

*Reference run — live build **2192**, 2026-06-26: Robert Castellano (MRN DLP4-DEMO); Medicare A&B +
United American; same-day 08:00 visit with Dr. Chen; vitals 128/78 · HR 72; **all 22 automation flags
ON** (coding assist, risk-score **low**, autopilot exercised); claim ($250) submitted → 277CA
**acknowledged** → **denied** (CARC 16) → **appealed** → **partial payment** ($150 paid, $50
adj, balance $50) → **A/R write-off** ($50) → balance **$0**, denial **written_off**. Visibility:
claim live on the board (lane `patient_balance`); Dashboard +1 claim / +1 paid / +1 denial /
+2 payments. Driver: `tests/ui/build-dlp4-scenario.mjs`.*
