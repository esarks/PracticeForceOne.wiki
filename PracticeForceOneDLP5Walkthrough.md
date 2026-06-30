# PracticeForceOne — DLP5 AI-Capabilities Walkthrough (Training Manual)

**What this is.** DLP5 is the *AI-capabilities* companion to DLP4, and it is now also the **most
complete financial journey** — it runs the full clinical visit for Robert Castellano (same-day with
Dr. Chen, Medicare + United American), exercises **every AI feature** end-to-end (flag enablement,
coding suggestions, denial-risk scoring, Copilot chat, appeal generation, denial autopilot, self-tuning
rule discovery, AI summary), **and then closes the money**: claim → submit → **denial (CO-50)** →
appeal → **partial payment** → **write-off** → claim closed.

So DLP5 covers the entire arc: **initial → AI → claim → denial → appeal → payment → write-off.** It is
the single journey that demonstrates both the AI layer *and* a complete financial close (a paid portion
**and** a written-off residual) on one claim.

**How to read each step.** Every step below is written as a **stimulus → response** pair, followed by
the **evidence actually captured** when the journey was executed step-by-step:

1. **Stimulus (event)** — the real-world event that triggers the step.
2. **Response (user / system)** — the concrete action taken in response.
3. **Kanban (live)** — the lane the patient's card was observed in after the step settled.
4. **Dashboard (live)** — the dashboard surfaces that moved, captured as raw deltas.
5. **API** — the endpoint(s) the step calls.

> **Last verified end-to-end:** live build **1605** (`3.1.448+build.1605.8def2a8a1`), 2026-06-30 —
> **23/23 steps passed, 0 non-pass** (run `bqgh8d9t4`), executed step-by-step with a Dashboard + Kanban
> read after every step. This is the **full extended journey including the new financial close** (Step 18
> payment, Step 19 write-off, Step 20 summary). All 12 AI flags enabled in MOCK mode; every AI capability
> executed; the corrected paying 835 posted, the secondary payer was auto-billed (COB), and the denial
> was written off. The **Kanban (live)** / **Dashboard (live)** lines are *raw deltas* — `a->b` means a
> surface count changed from `a` to `b`, captured live in run `bqgh8d9t4`. (Cumulative automation
> counters like `era.denials` drift run-to-run; the stable facts — claims rebucketing, lane progression,
> and the +1 deltas — are reproducible.) Steps 0–17 show minor step-6/7 settle-timing jitter (a card may
> read `patient_needs_schedule` vs `visit_in_progress` depending on when the board is sampled).
> Driver: `node tests/ui/verify-dlp-dashboard-kanban-per-step.mjs <baseUrl> ptm@esarks.com password dlp5`
>
> *Known flake (not a journey defect):* Step 6 booking can `409 PROVIDER_DOUBLE_BOOKED` when a leftover
> appointment from a prior run occupies Dr. Chen's computed slot (a re-run with a fresh `runId` clears
> it). The booking dedupe currently cancels only the *same patient's* prior appointments, not the slot.

> **One artifact to know about.** Activating the chart (Step 3) queues a **schedule-request card** that
> lands in `patient_needs_schedule`. That card **lingers there for the rest of the journey** even as the
> patient's clinical/billing card advances through later lanes — so from Step 7 on, the board shows the
> patient's name in **two** lanes (`patient_needs_schedule` + the real current lane). Teardown clears it.
> The **Kanban (live)** line names the *real* current lane; the lingering card is noted where relevant.

---

## The patient (persona)

Same persona as DLP4:

| Field | Value |
|---|---|
| **Name** | Robert Castellano |
| **Sex / Language** | Male / English |
| **Date of birth** | 03/15/1958 (Medicare-age, 68) |
| **Address** | 1605 Royal Palm Drive S Apt C, Gulfport, FL 33707 |
| **Phone** | (727) 804-0148 |
| **Spouse / emergency contact** | Anita Castellano — (727) 804-3130 |
| **Primary insurance** | **Medicare Part A & B** |
| **Secondary insurance** | **United American** (Medigap supplement) |
| **Visit reason** | Diabetes follow-up + prostate-cancer surveillance |
| **Provider / Clinic** | **Dr. Chen** |

**Medical history:** Type 2 diabetes (E11.9); prostate cancer (C61 / Z85.46, s/p radiation, in
surveillance); meds: **Tresiba (insulin degludec) 20u nightly, Ozempic (semaglutide) 1mg weekly,
Rosuvastatin 20mg daily**. Vitals captured this visit: BP 134/80, HR 76, temp 98.2°F, weight 198 lb,
height 70 in.

---

## The AI features (all 8 exercised in this journey)

| # | AI capability | Step | When exercised | Flag(s) |
|---|---|---|---|---|
| 1 | **AI flag enablement** | 1 | Pre-journey admin setup | 12 flags (see below) |
| 2 | **AI coding suggestions** | 8 | During the visit note (before sign) | `CODING_ASSIST_ENABLED` + `_MOCK` |
| 3 | **Denial-risk scoring** | 11 | After claim creation, pre-submission | `RISK_SCORING_ENABLED` + `_MOCK` |
| 4 | **Copilot chat** | 12 | Biller queries the assistant about the claim | `COPILOT_ENABLED` + `_MOCK` |
| 5 | **AI appeal generation** | 15 | After the denial lands | `APPEAL_DRAFTER_ENABLED` + `_MOCK` |
| 6 | **Denial autopilot** | 16 | Record + hard-stop gate + reversal | `DENIAL_AUTOPILOT_ENABLED` |
| 7 | **Self-tuning rule discovery** | 17 | Post-denial payer-rule candidate scan | `SELF_TUNING_RULES_ENABLED` |
| 8 | **AI capabilities summary** | 20 | End of journey — recap (incl. financial close) | *(reads flag state)* |

**Flags enabled (12):** `COPILOT_ENABLED`, `COPILOT_MOCK_ENABLED`, `CODING_ASSIST_ENABLED`,
`CODING_ASSIST_MOCK_ENABLED`, `RISK_SCORING_ENABLED`, `RISK_SCORING_MOCK_ENABLED`,
`APPEAL_DRAFTER_ENABLED`, `APPEAL_DRAFTER_MOCK_ENABLED`, `LLM_REASONER_ENABLED`,
`LLM_REASONER_MOCK_ENABLED`, `SELF_TUNING_RULES_ENABLED`, `DENIAL_AUTOPILOT_ENABLED`.

All flags are set practice-scoped via the admin AI-Flags endpoint. `*_MOCK_ENABLED` flags mean the AI
feature executes against the mock/rule-based backend rather than the live LLM, so the journey runs
without real API cost.

**AI steps degrade gracefully.** If a target endpoint is not yet deployed (returns 4xx/5xx), the step
records the HTTP status and continues rather than failing the chain. In the verified 1601 run every AI
endpoint was live and returned 2xx.

---

## Step 0 — Pre-journey setup

**Stimulus (event).** A new journey run begins; the slate must be clean and the runtime anchors known.

**Response (system).** The harness runs `clear-dlp` to remove any prior Robert Castellano DLP data,
then resolves the three runtime anchors by name: **Dr. Chen** (provider), **Medicare** and **United
American** (payers). A random `runId` is generated so concurrent runs never collide.

**Kanban (live).** No card (clean slate) — `(no patient)`, 92 cards on the board.

**Dashboard (live).** `(no dashboard change)`.

**API.** `POST /api/staging/clear-dlp` (dryRun=false, confirm=true); `GET /api/providers`;
`GET /api/payers`.

---

## Step 1 — AI: admin enables AI features

**Stimulus (event).** Before the journey runs, the practice wants every AI capability available — but
in MOCK mode so they execute end-to-end without live-LLM cost.

**Response (user).** In **Admin → AI Feature Flags**, the administrator enables all **12** flags at
practice scope, then reads the flag-state back to confirm provenance
(`practice / global / env / default`). Verified run: **12/12 enabled**.

**Kanban (live).** No card — this is admin configuration, not a patient event. `(no patient)`.

**Dashboard (live).** `(no dashboard change)` — flag state is not a dashboard surface; the AI activity
it unlocks shows up later (Automation / Autopilot widgets) once the visit and claim exist.

**API.** `PUT /api/admin/ai-flags/{flag}?practiceId=…&scope=practice` (×12, `{ enabled: true }`);
`GET /api/admin/ai-flags?practiceId=…&scope=practice`.

---

## Step 2 — Robert self-registers

**Stimulus (event).** Robert, a 68-year-old with diabetes and a prostate-cancer history, decides to
establish care with Dr. Chen for a follow-up and surveillance visit.

**Response (user).** In the **patient portal** he completes **Register / New Patient**: demographics
(Gulfport FL, DOB 1958-03-15), emergency contact Anita, Medicare + "additional insurance: yes," visit
reason "Diabetes follow-up + cancer surveillance," preferred provider Dr. Chen, plus medical history
and medication list. He confirms his email with the verification code.

**Kanban (live).** New card **"Castellano-…, Robert"** appears in lane **`review_registration`**
(board grows 92 → 93).

**Dashboard (live).** `portal-users 0->1 (pending 0->1)` and the front-desk **`pending_review 0->1`** —
one new portal user, pending, awaiting registration review.

**API.** `POST /api/portal/auth/register`; `POST /api/portal/auth/confirm-email`.

---

## Step 3 — The clerk creates the chart

**Stimulus (event).** A front-desk clerk sees Robert's pending registration in the review queue.

**Response (user).** The clerk reviews it and clicks **Create Patient / Activate**. This creates the
clinical chart, links it to the portal user, and queues a schedule request. *(The harness retries this
call up to 8× and falls back to reading the chart off the portal-user record — the `create-patient`
endpoint occasionally drops its response under load even though the write lands.)*

**Kanban (live).** Card moves **`review_registration` → `patient_needs_schedule`**. *(This is the
schedule-request card that will linger in this lane for the rest of the journey.)*

**Dashboard (live).** `portal-users` pending **`1->0`**, active **`0->1`**; front-desk
**`pending_review 1->0`** — the user flips from pending-review to active.

**API.** `PUT /api/admin/portal-users/{id}/create-patient` (`{ status: "active" }`); fallback
`GET /api/admin/portal-users/{id}`.

---

## Step 4 — Coverage: Medicare A&B + United American supplement

**Stimulus (event).** The active chart has no coverage on file yet; billing can't proceed without it.

**Response (user).** Staff records **Medicare A & B** (primary, planType=Medicare, subscriberId
`1EG4TE5MK…`, group `MCRAB`) and **United American Supplement** (secondary, planType=Medigap, group
`UASUPP`).

**Kanban (live).** Card remains in **`patient_needs_schedule`**; the insurance summary now lists both
payers.

**Dashboard (live).** `(no dashboard change)` — coverage capture is a chart write, not a board-count
event.

**API.** `POST /api/patient-insurances` (×2: primary then secondary).

---

## Step 5 — Eligibility verification (Medicare ACTIVE)

**Stimulus (event).** Before scheduling, the practice needs to confirm Medicare is active for the date
of service.

**Response (user).** Staff runs an **eligibility check** against the Medicare primary coverage
(serviceType 30, copay $0.00). Result: **ACTIVE**.

**Kanban (live).** Card stays in **`patient_needs_schedule`** (now with eligibility evidence attached).

**Dashboard (live).** `(no dashboard change)` — the eligibility result is recorded on the patient's
risk rails, not a counted board surface.

**API.** `POST /api/eligibility/check` (`{ patientId, patientInsuranceId, serviceType: "30",
copay: "0.00", coverageActive: true }`).

---

## Step 6 — Same-day visit: book → arrive → check-in → encounter

**Stimulus (event).** Eligibility is confirmed; Robert is seen the same day.

**Response (user / system).** Front desk books a same-day **Office Visit** on Dr. Chen's schedule
(08:00–08:30; any prior same-day appt for this patient is cancelled first), marks Robert **arrived**,
then **checks him in**, which creates the **encounter** and links it back to the appointment. The card
walks `patient_scheduled → patient_arrived → ready_for_intake` internally within this step.

**Kanban (live).** Settled in **`patient_needs_schedule`** at the read point (the encounter exists; the
clinical card moves into the visit lanes in the next step). The lingering schedule-request card is what
the board read still shows here.

**Dashboard (live).** **`workflow-events`** newest three flip to `appointment.status_changed,
appointment.status_changed, staging.promote_completed` — the booking/arrive/check-in transitions land on
the live activity feed.

**API.** `GET /api/appointments` (dedupe); `POST /api/appointments`;
`PUT /api/appointments/{id}` (`arrived`); `PUT /api/appointments/{id}` (`checked_in`);
`POST /api/encounters`; `PUT /api/appointments/{id}` (`encounterId=…`).

---

## Step 7 — Rooming / vitals

**Stimulus (event).** Robert is roomed; the MA needs to capture vitals before the provider sees him.

**Response (user).** The MA walks the appointment `rooming_in_progress → intake_complete →
in_progress` and records vitals — **BP 134/80, HR 76, temp 98.2°F, weight 198 lb, height 70 in**.

**Kanban (live).** Card now visible in **`visit_in_progress`** (alongside the lingering
`patient_needs_schedule` card) — board shows the patient's name in two lanes from here on.

**Dashboard (live).** **`workflow-events`** newest three are `appointment.status_changed` ×3 — the three
rooming transitions.

**API.** `PUT /api/appointments/{id}` (`rooming_in_progress`); `POST /api/encounters/{id}/vitals`;
`PUT /api/appointments/{id}` (`intake_complete`); `PUT /api/appointments/{id}` (`in_progress`).

---

## Step 8 — AI: coding suggestions from the visit note

**Stimulus (event).** Dr. Chen finishes documenting. Before signing, the practice wants the AI coding
assistant to propose codes and flag compliance issues.

**Response (system).** The full SOAP note is sent to the coding-assist endpoint. The note describes an
established patient, T2DM follow-up (E11.9, A1c 7.1%, controlled), prostate-cancer surveillance
(C61 / Z85.46, stable post-radiation), hyperlipidemia on rosuvastatin, moderate-complexity MDM, 30
minutes. **The AI returns CPT + ICD-10 candidates** (top CPT **99214** + E11.9 / C61 / Z85.46) with
NCCI/MUE compliance hints, a model version, and (in mock) no cost.

**Kanban (live).** No lane change — encounter is still `visit_in_progress` (+ lingering
`patient_needs_schedule`). The card now carries the AI-suggested code set.

**Dashboard (live).** `(no dashboard change)` at the board-count level — the coding-assist call is an
AI-activity event (Automation widget), not a counted lane surface.

**API.** `POST /api/coding/suggest` (`{ noteText, encounterId, patientId, practiceId }`).

---

## Step 9 — Provider signs the note → charge review

**Stimulus (event).** Documentation is complete; the visit can't bill until the note is signed.

**Response (user).** Dr. Chen finalizes the SOAP note (SUBJECTIVE: T2DM adherent; OBJECTIVE: BP
134/80, feet intact; ASSESSMENT: E11.9 controlled, C61/Z85.46 surveillance stable, hyperlipidemia;
PLAN: continue meds, recheck A1c + lipids, PSA surveillance, follow up 3 months), marks it
`ready_to_sign`, and **signs**. Signing automatically opens a **charge review**. *(The harness retries
the sign up to 6× — it occasionally 503s on a Cloud Run cold start, and the sign gates the entire
billing/AI arc that follows.)*

**Kanban (live).** Card moves into **`ready_for_coding`** (+ lingering `patient_needs_schedule`).

**Dashboard (live).** `(no dashboard change)` at the snapshot read — the charge-review creation surfaces
on the Billing Pipeline board, captured as the lane move above.

**API.** `PUT /api/encounters/{id}/note`; `PUT /api/encounters/{id}` (`ready_to_sign`);
`POST /api/encounters/{id}/sign`.

---

## Step 10 — Coding: charge approved into a billable claim

**Stimulus (event).** A signed charge review is waiting in the coder's queue.

**Response (user).** The coder approves the charge review, which generates a billable **claim for
$200** with a claim number.

**Kanban (live).** Card moves **`ready_for_coding` → `claim_needs_scrub`** (+ lingering
`patient_needs_schedule`).

**Dashboard (live).** **`claims 85->86`** total, with **`draft 59->60`** — one new draft claim. This is
the first hard revenue-cycle count the journey moves.

**API.** `GET /api/charge-review?practiceId=…` (poll until visible); `POST /api/charge-review/{id}/approve`.

---

## Step 11 — AI: pre-submission denial-risk scoring

**Stimulus (event).** Before submitting the 837, the biller wants to know whether this claim is likely
to be denied.

**Response (system).** The ML risk predictor is invoked on the new claim. The rule-based model
(`rule-based-v1`) returns a **denial-risk score (0–100)** with a band (low / medium / high / critical),
a list of risk factors, and an estimated payment.

**Kanban (live).** Claim card stays in **`claim_needs_scrub`** (+ lingering `patient_needs_schedule`),
now carrying a risk badge.

**Dashboard (live).** `(no dashboard change)` at the snapshot read — the score writes to the claim's
risk tier; the Denial-Risk-Tiers widget reflects it on the next dashboard refresh.

**API.** `GET /api/ml/status`; `POST /api/ml/predict` (`{ claimId }`).

---

## Step 12 — AI: biller asks the Copilot about the claim

**Stimulus (event).** The biller wants a second opinion from the AI assistant before submitting.

**Response (user / system).** The biller opens the **Copilot** and asks: *"What is the denial risk on
claim [number] and what should I check before I submit it?"* The tool-using assistant searches claims,
reads the risk score and open edits, and replies with the risk factors and recommended pre-submission
checks. A `search_claims` tool call and a session ID (and, in mock, no cost) are recorded.

**Kanban (live).** No lane change — the Copilot is a read-only advisor. Card stays in
**`claim_needs_scrub`**.

**Dashboard (live).** `(no dashboard change)` at the board level — the conversation is logged as
Copilot/Automation activity, not a counted lane.

**API.** `POST /api/copilot/chat` (`{ message, practiceId }`).

---

## Step 13 — Claim submission (837) to the clearinghouse

**Stimulus (event).** The biller is satisfied with the risk review and submits.

**Response (user).** The claim is submitted; an **837 batch** is generated and sent to the
clearinghouse (`submittedCount ≥ 1`).

**Kanban (live).** Card moves **`claim_needs_scrub` → `ready_to_submit`** (+ lingering
`patient_needs_schedule`).

**Dashboard (live).** Claims rebucket **`draft 60->59, ready_to_submit 0->1`**; **`workflow-summary →
ediQueue 0->1`** — the claim leaves draft, joins the submit/EDI queue.

**API.** `POST /api/edi` (`{ claimIds: [claimId] }`).

---

## Step 14 — DENIAL: the payer denies for non-covered charges (CARC 50)

**Stimulus (event).** The payer adjudicates and returns a **CO-50** denial — non-covered charges, full
**$200** denied.

**Response (system).** A simulated inbound 835 is posted; the auto-ERA pipeline ingests it, books the
denial, and drops it on the denial worklist auto-categorized as **CO-50**. The harness confirms the
denial is present for this claim.

**Kanban (live).** Card moves to **`denial_appeal`** (+ lingering `patient_needs_schedule`).

**Dashboard (live).** A burst of surfaces move: claims **`denied 11->12, ready_to_submit 1->0`**;
**`workflow-summary → denials 8->9, ediQueue 1->0`**; **`automation-activity → era.denials 81->82,
erasProcessed 0->1`**; **`workflow-events`** newest = `auto_era_denial`; denials total **`10->11`**.

**API.** `POST /api/era` (835 with `CAS*CO*50*200.00` — full charge non-covered);
`GET /api/denials` (confirm the denial landed).

---

## Step 15 — AI: generate an appeal letter for the denial

**Stimulus (event).** A CO-50 (non-covered) denial needs a medical-necessity and coverage argument to
appeal.

**Response (user / system).** The biller clicks **Generate Appeal** on the denial. The AI appeal
drafter produces a **review-required** letter (`humanReviewRequired: true`) arguing medical necessity
for the diabetic follow-up and cancer-surveillance visit. The biller must review before any filing —
the contract forbids autonomous submission. *(If `appeal-generation` is gated, the step falls back to
`POST /api/denials/{id}/draft-appeal`.)*

**Kanban (live).** Card now firmly in **`denial_appeal`** (+ lingering `patient_needs_schedule`);
appeal status shows drafting / review required.

**Dashboard (live).** `(no dashboard change)` at the snapshot — the draft is logged as appeal-drafter
activity; the Denials → Appeal chip reflects it on refresh.

**API.** `POST /api/appeal-generation` (`{ denialId, claimId }`); fallback
`POST /api/denials/{id}/draft-appeal`.

---

## Step 16 — AI: denial autopilot — record, hard-stop gate, and reversal

**Stimulus (event).** The team wants to demonstrate the autopilot's three safety properties in one
pass: that it can record triage work, that it **cannot** act autonomously past a hard stop, and that a
reversible action can be undone.

**Response (system) — three sub-actions:**

1. **Record a reversible "suggest" execution.** Playbook `denial_triage` (mode=`suggest`,
   confidence=82, riskPassed=true, reversible=true) records the triage plan (reason → appeal draft →
   risk score) against the denial. Status: `recorded`.
2. **Hard-stop enforcement.** Playbook `denial_autosubmit` (mode=`full_auto`, confidence=95,
   hardStop=true, "autonomous appeal submit requires human sign-off", reversible=false) is submitted.
   The server **forces `status=blocked` (`hardStopEnforced=true`)** — no AI files an appeal without a
   human, regardless of confidence.
3. **Reversal.** The reversible execution from (1) is reversed; the ledger confirms it.

**Kanban (live).** No lane change — autopilot records are advisory metadata, not source-lane mutations.
Card stays in **`denial_appeal`**.

**Dashboard (live).** `(no dashboard change)` at the board level — the three executions register on the
**Autopilot** widget / execution ledger (read back: ledger has the recorded + blocked + reversed
entries).

**API.** `POST /api/autopilot-executions` (record, reversible); `POST /api/autopilot-executions`
(hard-stop → server-enforced blocked); `POST /api/autopilot-executions/{id}/reverse`;
`GET /api/autopilot-executions?practiceId=…`.

---

## Step 17 — AI: self-tuning payer-rule discovery from denial history

**Stimulus (event).** The denial that just landed gives the self-tuning engine a fresh data point to
learn from.

**Response (system).** Rule-candidate discovery is invoked (lookback 180 days, minSupport 1, minLift
1.05). A decision-tree scan of the practice's denial history finds payer/CARC/code patterns above the
lift threshold and writes **pending rule candidates** to the review queue. Candidates are **never
auto-applied** — they wait for staff review and approval.

**Kanban (live).** No board change — rule discovery is a background analysis. Card stays in
**`denial_appeal`**.

**Dashboard (live).** **`automation-activity → erasProcessed 1->0`** settles as the discovery run
consumes the just-processed ERA event; candidates land on the review queue (read back via
`GET /api/rule-candidates`).

**API.** `POST /api/rule-candidates/discover` (`{ lookbackDays: 180, minSupport: 1, minLift: 1.05 }`);
`GET /api/rule-candidates?practiceId=…`.

---

## Step 18 — Appeal filed → payer partially overturns → PAYMENT posts *(new)*

**Stimulus (event).** The AI drafted an appeal (Step 15) for the CO-50 denial. The biller reviews it
and files it; on appeal the payer agrees the visit was medically necessary and **recovers part of the
charge**.

**Response (user / system).** The appeal is formally submitted (`status: submitted`) carrying the
AI-drafted medical-necessity argument (E11.9 diabetes follow-up + C61/Z85.46 cancer surveillance), then
walked **review → final → overturned**, and the denial is resolved **partial**. The payer issues a
**corrected paying 835** that pays **$150 of the $200**. The claim re-adjudicates from denied to
**partial**, and — because Robert has a Medigap supplement — the system **automatically bills the
secondary payer (United American)** for the balance via coordination-of-benefits, and surfaces a
**patient-balance** card for any patient responsibility. *(The appeal-lifecycle sub-calls are
best-effort; the step asserts the payment posted via the claim's `totalPaid`.)*

**Kanban (live).** Two new cards appear alongside the lingering `patient_needs_schedule` card: the
**auto-generated secondary claim** in **`ready_to_submit`** and a **`patient_balance`** card. (The
primary's `denial_appeal` card clears as the denial flips to partial.)

**Dashboard (live).** A rich burst: **`claims 86->87 [denied 12->11, partial 5->6, ready 1->2]`** (denial
→ partial, plus the new secondary claim ready to submit); **`workflow-summary { denials 9->8, ediQueue
0->1 }`**; **`automation-activity { appealsGenerated +1, era.payments +1, erasProcessed 1->2,
secondaryClaims +1 }`**; **`workflow-events`** newest = `auto_era_payment, auto_secondary_claim,
auto_appeal_generated`.

**API.** `POST /api/appeals` (`{ denialId, status: "submitted", appealReason }`);
`POST /api/appeals/{id}/review`; `POST /api/appeals/{id}/final`; `PUT /api/appeals/{id}/status`
(`overturned`); `POST /api/denials/{denialId}/resolve` (`partial`);
`POST /api/era` (corrected 835, paid $150); `GET /api/claims/{id}` (confirm `totalPaid`).

---

## Step 19 — Residual balance written off → claim closed *(new)*

**Stimulus (event).** After the partial overturn, **$50** of the original $200 is still uncovered and
uncollectable. The practice decides not to pursue it.

**Response (user).** The biller **writes off** the residual denial record so nothing is left open on the
primary's CO-50. This closes the financial loop: **$150 recovered on appeal + the residual resolved
(secondary-billed / written off) = $200 accounted**. This is the production **Denials → Write Off**
action (`denials.writeoff` RBAC op), the same one the Denials worklist exposes.

**Kanban (live).** No lane change — the cards stay as Step 18 left them (`ready_to_submit` secondary
claim + `patient_balance` + lingering `patient_needs_schedule`); the denial record is marked
`written_off` without moving a board card.

**Dashboard (live).** `(no dashboard change)` at the snapshot read — the denial was already resolved to
partial in Step 18, so writing off its record is a status flip rather than a fresh board-count move.

**API.** `POST /api/denials/{denialId}/write-off` (no body); `GET /api/denials/{denialId}` (confirm
`status = written_off`).

---

## Step 20 — AI capabilities summary

**Stimulus (event).** The journey is complete — clinical visit, full AI layer, **and** a complete
financial close; the practice wants a recap.

**Response (system).** Reads the final AI-flag state and prints a one-line recap of every capability
exercised on Robert's visit, now including the financial close:

| Item | Evidence |
|---|---|
| Flags enabled | 12 / 12 (mock mode) |
| AI coding | Top CPT + confidence (99214 + E11.9/C61/Z85.46) |
| Denial-risk score | Score / 100 + band |
| Copilot | Session ID + cost (mock) |
| Appeal letter | Letter body returned (review-required) |
| Autopilot ledger | recorded / blocked / reversed |
| Rule candidates | pending candidate(s) on the review queue |
| **Financial close** | **appeal paid $150 + residual resolved (secondary-billed / written off) = $200** |

**Kanban (live).** No change — this step reads and reports. Cards stay as Step 18 left them.

**Dashboard (live).** `(no dashboard change)`.

**API.** `GET /api/admin/ai-flags?practiceId=…&scope=practice`.

---

## Teardown — ClearDLP removes this run

**Stimulus (event).** The demonstration is over; the synthetic patient must be removed so the next run
starts clean.

**Response (system).** `clear-dlp` removes Robert's chart, both claims (primary + secondary), the
denial, the patient-balance card, and the lingering schedule-request card.

**Kanban (live).** **`(no card)`** — board returns to 92 cards.

**Dashboard (live).** Everything the journey added unwinds: **`claims 87->85 [partial 6->5, ready
2->1]`**; **`workflow-summary → ediQueue 1->0`**; denials total **`11->10`**; **`portal-users 1->0`**
(active `1->0`).

---

## End-state (before teardown, verified build 1605 / run `bqgh8d9t4`)

When the **extended** journey finishes (pre-teardown) the claim is **fully resolved**: the primary paid
**$150** on appeal (denial flipped denied → **partial**), the Medigap secondary was **auto-billed** for
the balance (a new claim sits in `ready_to_submit`), a **`patient_balance`** card carries any patient
responsibility, and the original CO-50 denial record is **written off**. The autopilot ledger has the
recorded / blocked / reversed entries, and rule candidates are on the review queue.

Net movement vs. the post-clean baseline (raw deltas observed across the run):

- **Claims** end **+2** at peak (`85 → 87`): the primary visit claim (re-adjudicated denied → partial)
  **plus** the auto-generated secondary/COB claim (`ready_to_submit`).
- **Denials** opened on the CO-50 (`denials 10 → 11`), then **resolved**: flipped to partial on the
  appeal (`workflow-summary denials 9 → 8`) and the record written off.
- **Payment**: corrected paying 835 posts **$150** (`automation-activity era.payments +1`,
  `auto_era_payment`).
- **Coordination of benefits**: `secondaryClaims +1`, `auto_secondary_claim` — the supplement is billed
  automatically.
- **Appeal**: `appealsGenerated +1`, `auto_appeal_generated`.
- **workflow-events** feed shows the full arc: appointment status changes → `auto_era_denial` →
  `auto_era_payment` / `auto_secondary_claim` / `auto_appeal_generated`.
- AI activity recorded for coding-assist, Copilot, appeal-drafter, autopilot (3 executions), and rule
  discovery.

**Teardown** unwinds it cleanly: `claims 87 → 85 [partial 6 → 5, ready 2 → 1]`, `ediQueue 1 → 0`,
`denials 11 → 10`, `portal-users 1 → 0`; board returns to 92 cards.

---

## The journey at a glance

Live lanes/deltas are from the verified build-1601 step-by-step run. "lingering PNS" = the
`patient_needs_schedule` schedule-request card that persists from Step 3 until teardown.

| # | Step | Kanban (live) | Dashboard (live, raw delta) |
|---|---|---|---|
| 0 | Setup / clear DLP | (no patient) | — |
| **1** | **AI: enable 12 AI flags (mock)** | (no patient) | — |
| 2 | Self-registration + email confirm | `review_registration` | `portal-users 0->1 (pending 0->1)`; `pending_review 0->1` |
| 3 | Create patient chart | `patient_needs_schedule` | pending `1->0`, active `0->1`; `pending_review 1->0` |
| 4 | Coverage (Medicare + United American) | `patient_needs_schedule` | (none) |
| 5 | Eligibility (Medicare ACTIVE) | `patient_needs_schedule` | (none) |
| 6 | Book → arrive → check-in → encounter | `patient_needs_schedule` (encounter created) | `workflow-events`: appt.status_changed ×2 + staging.promote_completed |
| 7 | Rooming + vitals (BP 134/80, HR 76) | `visit_in_progress` (+ lingering PNS) | `workflow-events`: appt.status_changed ×3 |
| **8** | **AI: coding suggestions (CPT 99214 + E11.9/C61/Z85.46)** | `visit_in_progress` | (none at board level — Automation activity) |
| 9 | Provider signs note → charge review | `ready_for_coding` | (none at snapshot — lane move) |
| 10 | Charge approved → billable claim ($200) | `claim_needs_scrub` | `claims 85->86 [draft 59->60]` |
| **11** | **AI: denial-risk scoring (pre-submission)** | `claim_needs_scrub` | (none at snapshot — risk tier write) |
| **12** | **AI: Copilot chat (tool-using assistant)** | `claim_needs_scrub` | (none at board level — Copilot activity) |
| 13 | Submit 837 to clearinghouse | `ready_to_submit` | `draft 60->59, ready_to_submit 0->1`; `ediQueue 0->1` |
| 14 | **DENIAL: CO-50 non-covered** | `denial_appeal` | `denied 11->12, ready_to_submit 1->0`; `denials 8->9, ediQueue 1->0`; `era.denials 81->82, erasProcessed 0->1`; `auto_era_denial` |
| **15** | **AI: generate appeal letter (review-required)** | `denial_appeal` | (none at snapshot — appeal activity) |
| **16** | **AI: denial autopilot (record + hard-stop + reversal)** | `denial_appeal` | (none at board level — Autopilot ledger) |
| **17** | **AI: self-tuning rule discovery** | `denial_appeal` | `erasProcessed 1->0`; candidates queued |
| 18 | Appeal → partial overturn → **PAYMENT** ($150) + COB secondary bill *(new)* | `ready_to_submit` (secondary claim) + `patient_balance` | `claims 86->87 [denied 12->11, partial 5->6, ready 1->2]`; `denials 9->8, ediQueue 0->1`; `appealsGenerated +1, era.payments +1, erasProcessed 1->2, secondaryClaims +1`; `auto_era_payment, auto_secondary_claim, auto_appeal_generated` |
| 19 | Residual **WRITE-OFF** → denial closed *(new)* | (no lane change) | (none at snapshot — denial flips to `written_off`) |
| **20** | **AI capabilities summary** (incl. financial close) | (no lane change) | (none) |
| T | Teardown (ClearDLP) | (no card) | `claims 87->85 [partial 6->5, ready 2->1]`; `ediQueue 1->0`; `denials 11->10`; `portal-users 1->0` |

*AI steps are bolded. Steps 18–19 are the new financial close, verified live on build 1605 (run `bqgh8d9t4`).*

---

## Appendix — How to run, reset, and re-run DLP5

**Run it (per-step harness).** From `jac2024/app/com/claimsprocessing`:

```
node tests/ui/verify-dlp-dashboard-kanban-per-step.mjs \
  https://claimsprocessing-api-jlf45pqlma-uc.a.run.app \
  ptm@esarks.com \
  password \
  dlp5
```

This is the exact tool that produced the **Kanban (live)** / **Dashboard (live)** lines above: it runs
each scenario one at a time and reads the Kanban board (DOM) + the dashboard endpoints after every step,
emitting a per-step delta report.

**Run it (in-app catalog).** Open **Staging → UAT Tests**, filter by category `DLP5 Journey`, run
`DLP5-RESET` first, then `DLP5-00` through `DLP5-20` in order (steps 18–19 are the payment + write-off
close; 20 is the AI summary). Run `DLP5-teardown` to clean up.

**Harness access.** `window.UatTestRunner.runDlp5(scenarioId, credentials)`,
`window.UatTestRunner.resetDlp5()`, `window.UatTestRunner.dlp5ScenarioIds()`.

**Cleans at step 0.** `uat-dlp5-reset` runs `clear-dlp` fresh each time; `uat-dlp5-teardown` is the
explicit post-run cleanup.

**Patient email.** `dlp-{runId}@test.practiceforceone.local` (synthetic, ClearDLP-sweepable). The
`runId` is randomized each execution so concurrent runs don't collide.

**Anchors resolved at run time.** Dr. Chen, Medicare, and United American are resolved by name, so DLP5
survives restages.

**Transient resilience.** Two steps retry intermittent Cloud Run hiccups so the AI arc isn't cratered:
Step 3 `create-patient` (HTTP 0 → 8× retry + portal-user fallback) and Step 9 `sign` (503 → 6× retry).

**Denial.** Uses a simulated inbound 835 (`POST /api/era`) with `CAS*CO*50*200.00` — the full $200
charge is denied as non-covered. This demonstrates the **CARC 50** pathway (vs. DLP4's CARC 16).

---

*Reference build — live build **1605**, 2026-06-30: commit `8def2a8a1`. Robert Castellano
(runId=dlp-{hash}); Medicare A&B + United American; same-day office visit with Dr. Chen; vitals BP
134/80 · HR 76 · wt 198; AI coding suggest (CPT 99214 + E11.9/C61/Z85.46); claim ($200) submitted →
denied (CO-50) → AI appeal drafted (review-required) → autopilot exercised (recorded / hard-stop blocked
/ reversed) → rule discovery → appeal filed & partially overturned → corrected 835 payment ($150) →
Medigap secondary auto-billed (COB) → patient-balance card → residual denial written off → claim
resolved. **Full 23-step journey verified 23/23, 0 non-pass** via
`tests/ui/verify-dlp-dashboard-kanban-per-step.mjs dlp5` (clean run `bqgh8d9t4`).*
