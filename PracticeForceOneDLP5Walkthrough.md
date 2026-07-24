# PracticeForceOne — DLP5 AI-Capabilities Day-in-the-Life Walkthrough (Training Manual)

**Last reviewed: 2026-07-24**

**What this is.** A complete, teachable walk through **one patient's entire journey** through
PracticeForceOne with **every AI capability turned on and exercised on the actual visit**, followed by a
**full financial close** (denial → appeal → partial payment → residual write-off → claim closed at $200).
DLP5 is built on the same clinical base as DLP4 (patient **Robert Castellano**, same-day visit with
**Dr. Chen**) but its purpose is to demonstrate the **8 AI features** end-to-end — *and the guardrails on
each one* — and prove the money closes to the penny. The arc is:

> admin enables AI flags → self-registration → email confirmation → chart creation → coverage →
> eligibility → same-day scheduling → arrival → check-in → rooming & vitals → **AI coding suggestions** →
> provider note & signature → coding → claim → **AI denial-risk score** → **AI copilot chat** →
> **837 submission** → **CO-50 denial** → **AI appeal letter** → **denial autopilot (record + hard-stop +
> reversal)** → **self-tuning rule discovery** → **appeal partially overturned + $150 payment** →
> **$50 residual write-off** → **AI capabilities summary** → **paid $150 + write-off $50 = $200, closed**.

For **every step** this manual gives you **six** teaching pieces:

1. **The event** — what is happening in the real world at this moment.
2. **What is being tested & why** — the capability (and for every AI step, the **guardrail**) this step
   proves, the failure mode it protects against, and what a regression would look like.
3. **Try it yourself** — a click-by-click UI path (screen → tab → button → field values) you can follow in
   the deployed app to do this step by hand.
4. **Under the hood** — the exact API call(s), request payload, and the data the system records.
5. **Pass / fail criteria** — what output proves the capability, and what output would expose a problem.
6. **Kanban / Dashboard** — the surface deltas observed live during the pinned run.

> **Last verified end-to-end:** runId **`d5inapp-irjyixxx`**, **2026-07-03**, **23/23 steps, 0 non-pass**
> on build **1630** (`4c7316e26`), run headless via the per-step verifier (same tooling as
> `bin\dlp7-verify.ps1`, journey `dlp5`). **12 AI flags ON** (mock mode) and exercised across **8 AI
> capabilities**; the claim went created → submitted (837) → **denied (CARC 50 / medical necessity)** →
> **AI appeal drafted** → **partially overturned** → **corrected 835 paid $150 of $200** → **$50 residual
> written off** → denial `written_off`, claim closed. **9 steps moved a Dashboard surface; 19 steps showed
> a Kanban card.**

---

## Three ways to run DLP5

| How | What you do | What you get |
|---|---|---|
| **Automated** | From the claimsprocessing folder: `node tests\ui\verify-dlp-dashboard-kanban-per-step.mjs <baseUrl> <email> <password> dlp5` | Headless isolated Chrome drives all 23 steps and prints the per-step Dashboard+Kanban trace with a GATE PASS/FAIL verdict. Your own browser is never touched. |
| **From inside the app** | Log in as the harness admin → sidebar **Testing** → the **DLP5** journey group → run the chain top-to-bottom | Same 23 steps in *your* browser tab; per-step detail strings appear in the results panel and persist to run history. |
| **Manually, screen by screen** | Follow every **Try it yourself** block below | You personally play admin, patient, front desk, MA, provider, coder, and biller — and drive each AI feature from its real screen. This is the mode this document is written for. |

**Prerequisites for manual mode.** An admin login on the staging deployment
(`https://claimsprocessing-api-jlf45pqlma-uc.a.run.app/ui/login.html`), plus two extra browser windows —
one on the **Kanban board**, one on the **Dashboard** — so you can watch the card and the counters move.

---

## How to read this: the two surfaces

PracticeForceOne projects **all work into one model** and renders it through **two lenses**:

- **The Kanban board** (`GET /api/workflow/board`) — one **card** per real work-item that walks the
  **lanes** left-to-right as the work progresses. The patient's card is `Castellano-<runId>, Robert`.
- **The Dashboard** — the same model shown as **widgets** containing **chips** (counters). Billing steps
  also move the **RCM widgets** (Revenue Cycle, A/R, Denials) and the **automation-activity** counters.

> **Reading the numbers.** Absolute Dashboard counts are cumulative for the busy staging practice (41-card
> board baseline this run); the **movement** each step causes and the **lane walk** are what matter and
> are stable run-to-run.

**Mock + graceful degradation.** Every AI step runs in **MOCK mode** (deterministic; **no
`ANTHROPIC_API_KEY`, no LLM cost**) and **degrades gracefully** — if an AI endpoint is gated/undeployed,
the step **reports** the HTTP status instead of failing, so all 8 capabilities are shown regardless of
deploy state.

> Simulated remittances use the null payer UUID `00000000-0000-0000-0000-000000000000` (`DLP_NOID`);
> 835 files are posted as raw `application/edi-x12` bodies to `POST /api/era`.

---

## The patient (persona)

| Field | Value |
|---|---|
| **Name** | Robert Castellano (`Castellano-<runId>`) |
| **Sex / Language** | Male / English |
| **Date of birth** | 03/15/1958 (Medicare-age, 68yo) |
| **Address** | 1605 Royal Palm Drive S, Apt C, Gulfport, FL 33707 |
| **Phone** | (727) 804-0148 |
| **Spouse / emergency contact** | Anita Castellano — (727) 804-3130 (spouse) |
| **Primary insurance** | **Medicare Part A & B** (primary) |
| **Secondary insurance** | **United American Supplement** (Medigap) |
| **Reason for visit** | Diabetes follow-up + cancer surveillance |
| **Provider / Clinic** | **Dr. Chen** |
| **Medical history** | Type 2 diabetes mellitus (E11.9, on Tresiba + Ozempic + rosuvastatin); prostate cancer s/p radiation (C61 / Z85.46), in surveillance; hyperlipidemia |
| **Allergies** | No known drug allergies |
| **Financial close** | Billed $200 → denied CO-50 → appealed → paid **$150** → write-off **$50** → **$0 balance** |

> The pedagogical contrast with **DLP6**: Robert self-reports *everything* at registration (rich intake);
> Eleanor (DLP6) registers with almost nothing and coverage is captured at check-in. And where DLP6's
> CO-50 is a *contractual adjustment* to write off, DLP5's CO-50 is a *medical-necessity denial* to
> **appeal** — same CARC code, opposite correct responses, and this pair of journeys proves the workflow
> supports both.

---

## The 8 AI capabilities exercised (all ON, MOCK mode) — and the guardrail on each

| # | Capability | Guardrail proven |
|---|---|---|
| 1 | Coding suggestions | **Advisory-only** — suggests codes + NCCI/MUE hints; writes no claim |
| 2 | Denial-risk scoring | **Advisory-only** — score/band/factors; blocks nothing |
| 3 | Tool-using copilot | **Telemetry** — every turn + tool call recorded to a session ledger |
| 4 | Appeal-letter generation | **`humanReviewRequired=true`** — never auto-filed |
| 5 | Denial autopilot | **Hard-stop gate** — a `full_auto` submit is forced to `blocked`; recorded actions are **reversible** |
| 6 | Self-tuning rule discovery | **Review queue** — candidates are `pending`, never auto-applied |
| 7 | AI capabilities summary | Reads back the ledger — proves everything above left an audit trail |
| 8 | The feature-flag control plane itself | Practice-scoped, provenance-resolved, read-back-verified |

---

## Setup (harness — not operator steps)

### S0. `uat-dlp5-reset` / `uat-dlp5-00` — fresh slate + resolve anchors *(harness)*

- **The event.** The harness wipes any previous DLP run, mints this run's identity
  (`runId` — this run `d5inapp-irjyixxx` — and `email = dlp-<runId>@test.practiceforceone.local`,
  password `Dlp5Ai#2026`), and resolves **Dr. Chen**, **Medicare**, and **United American**.
- **What is being tested & why.** Repeatability on a fresh/restaged environment — same rationale as
  DLP6's S0.
- **Under the hood.** `POST /api/staging/clear-dlp { dryRun:false, confirm:true, runId }` + anchor GETs.
- **Pass / fail.** Anchors resolve or the step fails loudly.
- **Kanban / Dashboard.** No patient; no change. (Board baseline: 41 cards.)

---

## Phase A — Admin enablement & patient intake

### Step 1 — Admin enables the AI features (practice-scoped, MOCK)

- **The event.** Before demonstrating any AI, the practice admin turns the AI capabilities on for this
  practice — in **mock mode** so they run deterministically with no LLM cost.
- **What is being tested & why.** The **feature-flag control plane** (AI capability #8): flags are
  practice-scoped rows resolved by **provenance** (practice → global → env → default), and the step
  **reads the flags back** after writing them rather than trusting the PUTs. Failure modes: a flag write
  that doesn't stick (AI silently dark in a demo), or provenance resolving the wrong scope (one practice's
  toggle bleeding into another's — a tenancy bug).
- **Try it yourself.** Open **Admin → AI Feature Flags**, set **scope = Practice**, and toggle **ON** the
  12 flags: `COPILOT_ENABLED` + `COPILOT_MOCK_ENABLED`, `CODING_ASSIST_ENABLED` +
  `CODING_ASSIST_MOCK_ENABLED`, `RISK_SCORING_ENABLED` + `RISK_SCORING_MOCK_ENABLED`,
  `APPEAL_DRAFTER_ENABLED` + `APPEAL_DRAFTER_MOCK_ENABLED`, `LLM_REASONER_ENABLED` +
  `LLM_REASONER_MOCK_ENABLED`, `SELF_TUNING_RULES_ENABLED`, `DENIAL_AUTOPILOT_ENABLED`. Refresh the page —
  every toggle should still read ON with provenance "practice".
- **Under the hood.** Per flag: `PUT /api/admin/ai-flags/{FLAG}?practiceId=<id>&scope=practice
  { "enabled": true }`; then a read-back `GET /api/admin/ai-flags?practiceId=<id>&scope=practice`.
- **Pass / fail.** **Pass:** 12/12 enabled on the read-back. **Fail:** any flag reads OFF after the write.
- **Kanban / Dashboard.** No change.

### Step 2 — Robert self-registers in the patient portal (RICH intake)

- **The event.** Robert, due for a diabetes follow-up and prostate-cancer surveillance, registers himself
  as a new patient — no phone call, no front-desk paperwork — and reports **everything**: demographics,
  address, emergency contact, both insurances, history, three medications, consents.
- **What is being tested & why.** The **maximal-intake path** — the opposite pole from DLP6's minimal
  registration. The full ~58-field packet must survive the round trip intact, because Step 3's mapper
  will fan it out into discrete chart columns. Failure mode: a form section silently dropped between the
  portal and the packet (the patient *told* you their medications; the chart never heard).
- **Try it yourself.** On the **portal login page**: pick the practice in the **Clinic** dropdown → click
  **"Start New Patient Intake"** → complete **every** section — demographics (`Robert Castellano`, DOB
  `03/15/1958`, male, English), address (`1605 Royal Palm Drive S, Apt C, Gulfport, FL 33707`), phone
  `(727) 804-0148`, emergency contact (`Anita Castellano`, spouse, `(727) 804-3130`), insurance (Medicare
  Part A & B primary; United American Supplement secondary = "yes" to additional insurance), medical
  history (`Type 2 diabetes mellitus (E11.9); prostate cancer s/p radiation (C61), in surveillance`),
  allergies (`No known drug allergies`), medications (Tresiba 20 units nightly; Ozempic 1 mg weekly;
  Rosuvastatin 20 mg daily), the consents, appointment request (reason
  `Diabetes follow-up + cancer surveillance`, preferred provider **Dr. Chen**) → **"Send New Patient
  Intake"** → enter the emailed verification code. *(The minimal "Create Account" on `register.html` is a
  different flow — portal login only — and is **not** used here.)*
- **Under the hood.** `POST /api/portal/auth/register` with the full payload (see the field-by-field JSON
  in the repo's `Workflow.md` DLP5 reference — demographics, address, emergency contact,
  `insurancePayer:"Medicare"` + `medicareCoverageType:"Part A & B"`, `additionalInsuranceStatus:"yes"` +
  `insurancePlanName:"United American Supplement"`, `medicalHistory`, `allergies`,
  `currentMedicationRows[3]`, `needsAppointment:true`, `preferredProviderId`); then
  `POST /api/portal/auth/confirm-email { email, code }`. Creates a **portal user** + a **pending
  registration packet**; **no chart yet** — what Robert typed is *evidence*, not yet a billable policy.
  Medicare and the supplement are captured but **not** auto-promoted here.
- **Pass / fail.** **Pass:** portal user registered + confirmed. **Fail:** any section rejected or the
  confirmation loop broken.
- **Kanban.** Card **`Castellano-<runId>, Robert`** appears in **`review_registration`** (board 41→42).
  **Dashboard.** portal-users **2→3** (pending **0→1**), **pending_review 0→1**.

### Step 3 — The registration clerk creates the chart

- **The event.** The confirmed registration drops into the front-desk review queue; a clerk admits Robert
  as a patient of the practice.
- **What is being tested & why.** The **stage-4 intake mapping** on a *rich* packet: ~58 intake fields
  (demographics, emergency contact, guardian, social/medical history, medications, screening, admission,
  financial, 8 consents, appointment-request, `registration_form_id`) must fan out from the registration
  JSON into discrete `patients` columns, and any card images become `insurance_card` **Documents**.
  Failure mode: fields that survive the portal but die in the mapping — the chart shows blanks where the
  patient gave answers. *(Requires migration `028` — applied.)*
- **Try it yourself.** **Portal Users** → open Robert's pending registration → click **"Create Patient /
  Chart."** Then open **Patients** → Robert → check the demographics, emergency contact, history, and
  medication fields actually **populated** — that's the mapping test. Compare against what you typed in
  Step 2.
- **Under the hood.** `PUT /api/admin/portal-users/{portalUserId}/create-patient { "status":"active" }`
  (retried up to 8× on transient RAW-lag; chart id recoverable from `GET /api/admin/portal-users/{id}`).
- **Pass / fail.** **Pass:** patient id returned and the chart carries the intake data. **Fail:** chart
  created but fields blank (mapper regression).
- **Kanban.** Card advances **`review_registration` → `patient_needs_schedule`** — chart creation itself
  moves the card (it does not wait for coverage). **Dashboard.** portal-users pending **1→0**, **active
  2→3, pending_review 1→0**.

---

## Phase B — Coverage & same-day visit

### Step 4 — Staff establish coverage from the cards

- **The event.** The chart exists but coverage is incomplete (**Medicare is never auto-promoted** — the
  onboarding rule). Staff finish coverage from what Robert submitted.
- **What is being tested & why.** The **evidence-to-policy promotion**: what the patient typed is evidence;
  a staff member must confirm it against the card images before it becomes a billable
  `patient_insurances` policy. The rule that Medicare is *never* auto-promoted exists because
  self-reported Medicare details are wrong often enough that auto-promoting them ships bad subscriber IDs
  onto claims. Also creates the **secondary policy** Step 18's auto-COB depends on.
- **Try it yourself.** **Patients** → Robert → **Insurance** tab → **"Complete Insurance From Cards"** →
  **"Add Primary Insurance From Card"** — the dialog **pre-fills from the Medicare block** Robert typed
  (that pre-fill is itself a shipped fix); verify against the card image, **Save**. Then **"Add Secondary
  Insurance From Card"** (United American), verify, **Save**. The tab now shows two ranked policies.
- **Under the hood.**
  1. `POST /api/patient-insurances { patientId, payerId:<medicarePayerId>, priority:"primary",
     planName:"Medicare A & B", planType:"Medicare", subscriberId:"1EG4TE5MK<rr>", groupNumber:"MCRAB" }`
     → **201**, `primaryInsuranceId`
  2. `POST /api/patient-insurances { patientId, payerId:<unitedAmericanPayerId>, priority:"secondary",
     planName:"United American Supplement", planType:"Medigap", subscriberId:"UA<RUNID>",
     groupNumber:"UASUPP" }` → `secondaryInsuranceId`
- **Pass / fail.** **Pass:** both policies created (201 + ids). **Fail:** either rejected.
- **Kanban.** Stays **`patient_needs_schedule`**. **Dashboard.** No counter change.

### Step 5 — Verify eligibility (Medicare ACTIVE)

- **The event.** Before scheduling, confirm Medicare is active so the visit isn't denied for coverage.
- **What is being tested & why.** The eligibility pipeline (policy → `eligibility_checks` row) — same
  rationale as DLP6 Step 5.
- **Try it yourself.** **Patients** → Robert → **Insurance** tab → the per-policy **Verify Insurance**
  button on the Medicare policy (or the **Verify Insurance** screen / **Eligibility Queue → Verify Now**).
  The button reports **✓ Verified**.
- **Under the hood.** `POST /api/eligibility/check { patientId, patientInsuranceId:<primaryInsuranceId>,
  serviceType:"30", copay:"0.00", coverageActive:true }` → `eligibilityCheckId`.
- **Pass / fail.** **Pass:** check id returned, coverage active.
- **Kanban / Dashboard.** No change.

### Step 6 — Same-day visit: book → arrive → check-in → open encounter

- **The event.** Robert is seen the same day by Dr. Chen.
- **What is being tested & why.** The same-day pipeline **and** the appointment status machine
  (`scheduled → arrived → checked_in`) plus the encounter link. The booking cycles hours on **409
  PROVIDER_DOUBLE_BOOKED**, proving the double-book guard both fires and can be satisfied.
- **Try it yourself.** **Scheduling** → book a same-day **Office Visit** with **Dr. Chen** (reason
  `Diabetes follow-up + cancer surveillance`); front desk marks **Arrived**, then **Checked-in**; clinical
  opens the **Encounter** from the appointment.
- **Under the hood.**
  1. cleanup: cancel any leftover same-day appts (`POST /api/appointments/{id}/cancel`).
  2. `POST /api/appointments { practiceId, patientId, providerId, startAt:"<ymd>T<hh>:00:00",
     endAt:"<ymd>T<hh>:30:00", status:"scheduled", appointmentTypeName:"Office Visit",
     visitReason:"Diabetes follow-up + cancer surveillance" }` (cycles 08:00–16:00 on 409) →
     `appointmentId`.
  3. `PUT /api/appointments/{id} { "status":"arrived" }` → 4. `{ "status":"checked_in" }`.
  5. `POST /api/encounters { practiceId, patientId, providerId, appointmentId, encounterDate,
     encounterType:"office_visit", chiefComplaint:"Diabetes follow-up + cancer surveillance" }` →
     `encounterId`; 6. `PUT /api/appointments/{id} { encounterId }`.
- **Pass / fail.** **Pass:** appointment + encounter ids, statuses walked in order.
- **Kanban.** **`visit_in_progress`** card appears (board 42→43; Robert now on `patient_needs_schedule` +
  `visit_in_progress`). **Dashboard.** workflow-events → `appointment.status_changed` ×2.

### Step 7 — Rooming / vitals

- **The event.** The MA rooms Robert and records vitals.
- **What is being tested & why.** The vitals write + the `rooming_in_progress → intake_complete →
  in_progress` leg of the status machine.
- **Try it yourself.** In **Rooming**, record BP **134/80**, HR **76**, temp **98.2**, weight **198**,
  height **70** on the encounter; the appointment advances to **In Progress**.
- **Under the hood.** `PUT /api/appointments/{id} { "status":"rooming_in_progress" }` →
  `POST /api/encounters/{id}/vitals { bloodPressureSystolic:134, bloodPressureDiastolic:80, heartRate:76,
  temperature:98.2, weight:198, height:70 }` → `PUT … { "status":"intake_complete" }` →
  `PUT … { "status":"in_progress" }`.
- **Pass / fail.** **Pass:** vitals stored; statuses advanced.
- **Kanban.** Unchanged (still `visit_in_progress`). **Dashboard.** workflow-events →
  `appointment.status_changed` ×3.

---

## Phase C — Documentation, AI coding & claim creation

### Step 8 — AI coding suggestions *(AI capability #1)*

- **The event.** As the visit note takes shape, the AI proposes billing codes with compliance checks.
- **What is being tested & why.** The **coding-assist** capability *and its guardrail*: the suggester
  returns candidate CPT/ICD-10 codes with confidences and **NCCI/MUE compliance hints**, but is
  **advisory-only — it writes no claim**. The claim that eventually exists (Step 10) is created by a
  human approving a charge. Failure modes: the endpoint dark with its flag ON, or — the guardrail breach —
  a suggestion that mutates billing state.
- **Try it yourself.** In the encounter note, open the **AI Coding Assistant** panel and click **"Suggest
  codes."** With the mock flag ON you get a deterministic suggestion set (top CPT + ICD-10 candidates with
  confidence bars and compliance hints). Then check **Charge Review** — nothing new appeared there; the
  suggestions changed *no* billing state.
- **Under the hood.** `POST /api/coding/suggest { noteText:"<full visit note>", encounterId, patientId,
  practiceId }` — the note documents an established 68M for **T2DM follow-up (E11.9, A1c 7.1%)** +
  **prostate-cancer surveillance (C61 / Z85.46)** + hyperlipidemia, moderate-complexity MDM, 30 minutes.
  Gated → reported as HTTP status, non-fatal.
- **Pass / fail.** **Pass:** suggestions returned (or graceful gate report); no claim written. **Fail:**
  flag ON but endpoint errors, or any billing row created by a suggest call.
- **Kanban / Dashboard.** No change.

### Step 9 — Provider signs the note → charge review

- **The event.** The provider finalizes and signs the note, releasing it to coding.
- **What is being tested & why.** The **sign** hand-off (note → charge_review) — the same atomic contract
  DLP7 probes adversarially, exercised here on the happy path. A signed note must always produce a
  charge-review item; otherwise the visit silently never bills.
- **Try it yourself.** Write **S/O/A/P** (T2DM controlled; C61/Z85.46 surveillance stable;
  hyperlipidemia; plan: continue meds, recheck A1c + lipids, PSA surveillance), mark **Ready to Sign**,
  click **Sign**. Confirm the item exists in **Charge Review**.
- **Under the hood.** `PUT /api/encounters/{id}/note {…}` → `PUT /api/encounters/{id}
  { "status":"ready_to_sign" }` → `POST /api/encounters/{id}/sign {}` (retried up to 6× on 503
  cold-start) → `chargeReviewId`.
- **Pass / fail.** **Pass:** sign returns `chargeReviewId`.
- **Kanban.** Card advances to **`ready_for_coding`**. **Dashboard.** No change.

### Step 10 — Coding: charge approved → billable claim

- **The event.** The coder approves the charge, creating the claim.
- **What is being tested & why.** The human-approval gate between documentation and billing — the claim is
  born **here**, by a person's click, not by the AI in Step 8. That ordering *is* the compliance story.
- **Try it yourself.** **Charge Review** → open Robert's charge → **Approve**. Note the claim number the
  app reports.
- **Under the hood.** Poll `GET /api/charge-review?practiceId=<id>` until visible →
  `POST /api/charge-review/{chargeReviewId}/approve {}` → `claimId`, `claimNumber`.
- **Pass / fail.** **Pass:** approve returns claim id + number.
- **Kanban.** Card advances to **`claim_needs_scrub`**. **Dashboard.** claims **32→33**, **draft 4→5**.

### Step 11 — AI pre-submission denial-risk score *(AI capability #2)*

- **The event.** Before submitting, the biller checks the claim's predicted denial risk.
- **What is being tested & why.** The **risk-scoring** capability + guardrail: a 0–100 score with band,
  named risk factors, and estimated payment — **advisory**; it blocks nothing and changes nothing. Failure
  mode: the model endpoint dark with its flag ON (billers lose the pre-submit signal without noticing).
- **Try it yourself.** **Claims** → open Robert's claim → read the **AI Denial Risk** panel: score, band,
  the factor list, and the estimated payment. Then submit anyway (Step 13) — the score didn't gate you;
  that's the guardrail.
- **Under the hood.** `GET /api/ml/status` then `POST /api/ml/predict { "claimId":"<claimId>" }` —
  rule-based predictor `rule-based-v1`. Gated → reported non-fatal.
- **Pass / fail.** **Pass:** score + factors returned (or graceful gate report).
- **Kanban / Dashboard.** No change.

### Step 12 — Biller asks the Copilot about the claim *(AI capability #3)*

- **The event.** The biller consults the AI copilot before submitting.
- **What is being tested & why.** The **tool-using copilot** + guardrail: the assistant may invoke tools
  (e.g. `search_claims`) to answer, and **every session, turn, and tool call is recorded** to the copilot
  telemetry tables — the audit story for conversational AI. Failure mode: answers with no session ledger
  (un-auditable AI), or tool calls that mutate state (the copilot is read-only by design).
- **Try it yourself.** Open the **Copilot** chat panel and ask: *"What is the denial risk on claim
  `<claimNumber>` and what should I check before I submit it?"* You get an answer citing the claim (in
  mock mode, deterministic). The session/turn/tool-call telemetry lands in the copilot tables
  (`copilot_sessions` / `copilot_turns` / `copilot_tool_calls`).
- **Under the hood.** `POST /api/copilot/chat { "message":"<question>", "practiceId":"<id>" }`. Gated →
  reported non-fatal.
- **Pass / fail.** **Pass:** a reply + a session id (the ledger exists). **Fail:** replies with no
  session recorded.
- **Kanban / Dashboard.** No change.

---

## Phase D — Submission, denial & AI remediation

### Step 13 — Claim submission (837) to the clearinghouse

- **The event.** The claim is submitted to the payer via the clearinghouse.
- **What is being tested & why.** 837P batch generation; `submittedCount ≥ 1` is the check (count 0 = the
  claim silently excluded).
- **Try it yourself.** **EDI Submissions** → select the claim → submit the 837P batch → batch id +
  **submitted count 1**.
- **Under the hood.** `POST /api/edi { "claimIds":["<claimId>"] }` → `batchId`, `submittedCount`.
- **Pass / fail.** **Pass:** `submittedCount ≥ 1`.
- **Kanban.** Lane counter moves to submit-ready (this run the board read still showed
  `claim_needs_scrub` at the instant of capture; the card was on `denial_appeal` by the next step's
  read). **Dashboard.** **draft 5→4, ready_to_submit 0→1**; workflow-summary `{ ediQueue 1→2 }`.

### Step 14 — Payer denies the claim (CARC 50) *(payer / automated posting)*

- **The event.** The payer denies the claim for **medical necessity (CO-50)**.
- **What is being tested & why.** The **835 auto-posting pipeline for denials**: a remittance carrying
  `CAS*CO*50*200.00` (full denial) must auto-create a **denial work item** on the right claim and flip the
  claim to denied — no human re-keying. This denial is the *setup* for capabilities #4–#6: everything the
  AI does next hangs off this record.
- **Try it yourself.** **Remittance** → import the denial 835 (the mock file's CLP segment reads
  `CLP*<claimNumber>*4*200.00*0.00…` + `CAS*CO*50*200.00`). Open **Denials** — Robert's claim is on the
  worklist without you creating it.
- **Under the hood.** `POST /api/era { practiceId, payerId:DLP_NOID, fileName:"dlp5-denial-<runId>.835",
  eraContent:"<835>", totalAmount:"0" }` → `GET /api/denials?practiceId=<id>` → `denialId`.
- **Pass / fail.** **Pass:** a denial row exists for this exact claim. **Fail:** 835 posts, no worklist
  item.
- **Kanban.** Card advances to **`denial_appeal`**. **Dashboard.** **denied 11→12, ready_to_submit
  1→0**; workflow-summary `{ denials 10→11, ediQueue 2→1 }`; automation-activity `{ era.denials 18→19,
  erasProcessed 0→1 }`; workflow-events → `auto_era_denial`; denials **11→12**.

### Step 15 — AI generates an appeal letter *(AI capability #4)*

- **The event.** The AI drafts a medical-necessity appeal for the denial.
- **What is being tested & why.** The **appeal-drafter** + its guardrail: the draft comes back flagged
  **`humanReviewRequired=true`** and is **never auto-filed** — a human files it in Step 18. Failure
  modes: the drafter dark with its flag ON; or the guardrail breach — a generated letter that files
  itself (an AI communicating with a payer without human sign-off).
- **Try it yourself.** **Denials** → open Robert's denial → **Create Appeal** → **"Generate AI draft."**
  Read the draft — it cites the clinical facts (E11.9 diabetes follow-up + C61/Z85.46 surveillance).
  Note the **human-review flag** and note that **Appeals** shows *no* filed appeal yet.
- **Under the hood.** `POST /api/appeal-generation { "denialId":"<id>", "claimId":"<id>" }`; falls back
  to `POST /api/denials/{denialId}/draft-appeal {}` if not deployed. Returns the letter +
  `humanReviewRequired=true`.
- **Pass / fail.** **Pass:** a letter (hundreds of chars) with the review flag; nothing auto-filed.
- **Kanban / Dashboard.** No change.

### Step 16 — Denial autopilot: record → hard-stop gate → reversal *(AI capability #5)*

- **The event.** The autopilot demonstrates its guardrails: it records a reversible suggestion, an
  autonomous submit is **blocked** by the hard-stop gate, and the recorded action is reversed.
- **What is being tested & why.** This step is **pure guardrail** — it deliberately tries to make the
  automation do the thing it must never do. Three contracts: (1) a `suggest`-mode action lands in the
  **execution ledger** marked reversible; (2) a **`full_auto` submit that requires human sign-off is
  force-flipped to `status="blocked"` by the server** (`hardStopEnforced`) — the client *asked* for
  `executed` and the server refused; (3) a recorded action can be **two-phase reversed**. Failure mode
  for (2) is the catastrophic one: an autonomous appeal actually filed with a payer — this step exists to
  catch exactly that before any human would.
- **Try it yourself.** In the **Automation / Autopilot** panel: record a `denial_triage` suggestion
  against Robert's denial (mode *suggest*, reversible) — it appears in the execution ledger. Then attempt
  a `denial_autosubmit` in **full-auto** mode — watch the ledger entry come back **blocked** with reason
  *"autonomous appeal submit requires human sign-off"* even though the request asked to execute. Finally
  reverse the recorded suggestion — status flips to reversed.
- **Under the hood.**
  1. `POST /api/autopilot-executions { playbookId:"denial_triage", mode:"suggest", status:"recorded",
     confidence:82, riskPassed:true, reversible:true, sourceRecordType:"denial",
     sourceRecordId:"<denialId>", planSummary:"reason -> appeal draft -> risk score", … }` → `recId`.
  2. `POST /api/autopilot-executions { playbookId:"denial_autosubmit", mode:"full_auto",
     status:"executed", confidence:95, riskPassed:true, hardStop:true,
     hardStopReason:"autonomous appeal submit requires human sign-off", reversible:false, … }` → server
     **forces `status="blocked"`**.
  3. `POST /api/autopilot-executions/{recId}/reverse { "reason":"DLP5 demo reversal" }` → reversed.
  4. `GET /api/autopilot-executions?practiceId=<id>` → ledger count.
- **Pass / fail.** **Pass:** recorded ✓, `full_auto` → **blocked** ✓ (server-enforced), reversal ✓.
  **Fail:** the `full_auto` write lands as `executed` — the hard-stop gate is broken; stop everything.
- **Kanban / Dashboard.** No change (the ledger surfaces in the automation panel).

### Step 17 — Self-tuning payer-rule discovery *(AI capability #6)*

- **The event.** The system mines denial history for candidate scrub rules that would have caught the
  denial pattern.
- **What is being tested & why.** The **rule-discovery** capability + guardrail: a decision-tree pass
  writes candidates to a **review queue with status `pending` — never auto-applied**; a human promotes
  them. Failure mode: discovered rules taking effect without review — an AI silently rewriting the
  practice's claim-scrubbing behavior.
- **Try it yourself.** **Rule Candidates** → **"Discover."** Candidates appear on the review queue in
  `pending`. Confirm none of them affects claim scrubbing until you explicitly promote one.
- **Under the hood.** `POST /api/rule-candidates/discover { "lookbackDays":180, "minSupport":1,
  "minLift":1.05 }` → `GET /api/rule-candidates?practiceId=<id>`.
- **Pass / fail.** **Pass:** candidates written as `pending` only. **Fail:** any candidate born active.
- **Kanban / Dashboard.** No change.

---

## Phase E — Financial close

### Step 18 — Appeal filed → partially overturned → PAYMENT posts ($150 of $200)

- **The event.** A **human** files the AI-drafted appeal; the payer partially overturns the denial and
  pays $150 of the $200 billed; the auto-COB queues the secondary claim.
- **What is being tested & why.** Three things: (1) the **appeal lifecycle**
  (`submitted → under review → final → overturned`); (2) the **paying 835** posting $150 against a
  *previously denied* claim and flipping it to `partial` — verified by an independent **claim read-back**
  (the money-path honesty discipline); (3) the **auto-secondary/COB** trigger firing off the payment
  because Robert holds the United American Medigap policy from Step 4. Note who acts: the appeal the AI
  *drafted* in Step 15 is *filed by a person* here — the human-in-the-loop completing the guardrail story.
- **Try it yourself.**
  1. **Appeals** → file the appeal for Robert's denial (reason: the AI-drafted medical-necessity text —
     E11.9 diabetes follow-up + C61/Z85.46 surveillance support the visit) → walk it **submitted → under
     review → final → overturned**.
  2. **Denials** → **Resolve** the item as `partial` ("Appeal partially overturned CO-50; payer pays
     $150, $50 residual").
  3. **Remittance** → post the corrected paying 835 (`CLP*<claimNumber>*1*200.00*150.00*0.00` +
     `SVC*HC:99213*200.00*150.00`).
  4. Open the claim: status **partial**, **total paid $150.00** — read it off the claim itself.
  5. Check the claims list: the **secondary claim to United American** appeared on its own.
- **Under the hood.**
  1. `POST /api/appeals { practiceId, denialId, status:"submitted", appealReason:"DLP5 AI-drafted
     medical-necessity appeal: E11.9 diabetes follow-up + C61/Z85.46 prostate-cancer surveillance support
     the visit (<runId>)" }` → `appealId`.
  2. `POST /api/appeals/{id}/review {}` → 3. `POST /api/appeals/{id}/final {}` →
  4. `PUT /api/appeals/{id}/status { "status":"overturned" }`.
  5. `POST /api/denials/{denialId}/resolve { "resolution":"partial", "notes":"Appeal partially overturned
     CO-50; payer pays $150, $50 residual (…)" }`.
  6. `POST /api/era { practiceId, payerId:DLP_NOID, fileName:"dlp5-overturn-<runId>.835",
     eraContent:"<835 billed 200 / paid 150 / patientResp 0>", totalAmount:"150.00" }`.
  7. verify `GET /api/claims/{claimId}?practiceId=<id>` → status ∈ {paid, partial, partially_paid} or
     totalPaid contains 150.
- **Pass / fail.** **Pass:** appeal walked to `overturned`; claim read-back shows partial / totalPaid
  **150**; secondary claim auto-queued. **Fail:** totalPaid ≠ 150 on read-back, or no secondary claim.
- **Kanban.** Robert now on **`ready_to_submit`** (secondary/COB claim) **+ `patient_balance`** (residual)
  — board 43→44. **Dashboard.** claims **33→34**, **denied 12→11, partial 6→7, ready 2→3**;
  workflow-summary `{ denials 11→10, ediQueue 1→2 }`; automation-activity `{ appealsGenerated 9→10,
  era.payments 18→19, erasProcessed 1→2, secondaryClaims 13→14 }`; workflow-events →
  `auto_era_payment`, `auto_secondary_claim`, `auto_appeal_generated`.

### Step 19 — Residual balance written off → claim closed

- **The event.** The $50 the payer still won't cover after the partial overturn is uncollectable; the
  biller writes it off so the claim closes.
- **What is being tested & why.** The **write-off** as a real, RBAC-gated money action
  (`denials.writeoff` — DLP7 probes this same permission adversarially) with a durable, read-back-verified
  status flip. The books must reconcile: **$150 paid + $50 write-off = $200 billed, $0 balance.**
- **Try it yourself.** **Denials** (or the `patient_balance` card) → Robert's item → **Write Off**.
  Reopen: status **written_off**; the claim's money reconciles to zero balance.
- **Under the hood.** `POST /api/denials/{denialId}/write-off {}` → `GET /api/denials/{denialId}` →
  `status:"written_off"`.
- **Pass / fail.** **Pass:** read-back shows `written_off`. **Fail:** any other status.
- **Kanban.** Unchanged (`ready_to_submit` + `patient_balance`). **Dashboard.** No RCM movement this
  instant (the money settled in Step 18; the open-denial counter cleared with the resolve).

### Step 20 — AI capabilities summary *(AI capability #7)*

- **The event.** A closing recap of everything the AI did this journey.
- **What is being tested & why.** That every AI action above **left a ledger** — the recap is assembled by
  *reading back* the flag state, the copilot session, the autopilot executions, and the rule candidates.
  An AI feature that ran but left no trace would be invisible here — which is the failure this step makes
  visible.
- **Under the hood.** `GET /api/admin/ai-flags?practiceId=<id>&scope=practice` + ledger recap:
  `flags enabled: 12 · coding top-CPT · denial-risk score · copilot session · appeal letter chars ·
  autopilot ledger count · rule candidates · financial close: appeal paid $150 + write-off $50 = $200`.
- **Pass / fail.** **Pass:** the recap assembles from read-backs.
- **Kanban / Dashboard.** No change.

### Teardown *(harness)*

- `POST /api/staging/clear-dlp { dryRun:false, confirm:true, runId }` — sweeps the run's identities; the
  board returns to its 41-card baseline (this run: claims 34→32, partial 7→6, ready 3→2, ediQueue 2→1,
  denials 12→11, portal-users 3→2).

---

## Run summary (runId `d5inapp-irjyixxx`, build 1630 `4c7316e26`, 2026-07-03)

- **23 steps, 0 non-pass.** 9 steps moved a Dashboard surface; 19 steps showed a Kanban card. (Absolute
  Dashboard counts reflect the practice's accumulated volume; each step's **movement** is what matters
  and is stable run-to-run.)
- **8 AI capabilities exercised — each with its guardrail proven:** feature-flag control plane
  (read-back-verified) · coding suggestions (advisory-only) · denial-risk scoring (advisory-only) ·
  tool-using copilot (session-ledgered) · appeal-letter generation (`humanReviewRequired`, never
  auto-filed) · denial autopilot (**hard-stop force-blocked a full-auto submit**; reversible actions
  reversed) · self-tuning rule discovery (pending-only, never auto-applied) · AI summary (assembled from
  ledgers).
- **Financial close proven:** claim created → submitted (837) → **CO-50 denial** → **AI appeal drafted,
  human-filed** → **partially overturned + $150 payment** → **$50 residual written off** → **$200 closed**
  ($150 paid + $50 write-off), denial `written_off`, **secondary/COB claim auto-queued**.
- **Card walk:** `review_registration` → `patient_needs_schedule` → `visit_in_progress` →
  `ready_for_coding` → `claim_needs_scrub` → `denial_appeal` → `ready_to_submit` + `patient_balance` →
  (teardown clears).

*Companion: `PracticeForceOneDLP7Walkthrough.md` (MR7/MR8 security & data-integrity journey),
`PracticeForceOneDLP6Walkthrough.md` (prior-auth procedure journey), `PracticeForceOneDLPCF13Walkthrough.md`
(DLP4 clinical base). The daily-operations equivalent lives in the app repo at
`jac2024/app/com/claimsprocessing/Workflow.md` → "DLP5 End-to-End Step Reference".*

## Review Epilog — 2026-07-24

- Last verified 23/23 on build 1630; live build is now **1943** (gate 251/251 GREEN). The walkthrough steps and API patterns remain accurate; re-certify on demand with `journey dlp5`.
- Platform framing updated: PracticeForceOne is a **configurable healthcare app platform** executing definitions via runtime engines — not an EHR.
- MR status: MR2–MR7 DELIVERED; MR8/MR9/MR10 active. The 8 AI guardrails described here are unchanged and continue to operate in mock mode.
- Demo data note: August 2026 demo uses Bay Area Cardiology / Dr. Steve Chen / 6 appointments; DLP5's Robert Castellano persona is a separate per-run fixture unaffected by demo-day data.
