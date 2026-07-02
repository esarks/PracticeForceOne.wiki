# PracticeForceOne — DLP5 AI-Capabilities Day-in-the-Life Walkthrough (Training Manual)

**What this is.** A complete, teachable walk through **one patient's entire journey** through
PracticeForceOne with **every AI capability turned on and exercised on the actual visit**, followed by a
**full financial close** (denial → appeal → partial payment → residual write-off → claim closed at $200).
DLP5 is built on the same clinical base as DLP4 (patient **Robert Castellano**, same-day visit with
**Dr. Chen**) but its purpose is to demonstrate the **8 AI features** end-to-end and prove the money
closes to the penny. The arc is:

> admin enables AI flags → self-registration → email confirmation → chart creation → coverage →
> eligibility → same-day scheduling → arrival → check-in → rooming & vitals → **AI coding suggestions** →
> provider note & signature → coding → claim → **AI denial-risk score** → **AI copilot chat** →
> **837 submission** → **CO-50 denial** → **AI appeal letter** → **denial autopilot (record + hard-stop +
> reversal)** → **self-tuning rule discovery** → **appeal partially overturned + $150 payment** →
> **$50 residual write-off** → **AI capabilities summary** → **paid $150 + write-off $50 = $200, closed**.

For **every step** this manual gives you five teaching pieces **plus the live state of both surfaces**:

1. **The event** — what is happening in the real world at this moment.
2. **Who acts & what they do** — the concrete user action in the app (the exact screen + button), or a
   note that the step is a **payer/system/automated** event rather than a human click.
3. **Under the hood** — the exact API call(s), the request payload, the reported output, and the
   field-by-field data the system records.
4. **Kanban result** — the exact lane the patient's card is in (read live from the board).
5. **Dashboard result** — the widget → chip / counter that moved (read live).

Everything below was produced by **running the journey one step at a time against the live app and
reading both the Kanban board and the Dashboard after each step**, so the per-step state is real, not
illustrative.

> **Last verified end-to-end:** run **`bf7nrjbsj`** (runId `d5inapp-e158zrut`), **2026-07-02**, **23/23
> steps, 0 non-pass** on build **1618** (`d95465683`). **12 AI flags ON** (mock mode) and exercised across
> **8 AI capabilities**;
> claim went created → submitted (837) → **denied (CARC 50 / medical necessity)** → **AI appeal drafted**
> → **partially overturned** → **corrected 835 paid $150 of $200** → **$50 residual written off** →
> denial `written_off`, claim closed. 10 steps moved a Dashboard surface; 19 steps showed a Kanban card.
> Migration `028` (patient-intake fields) is applied and the "Insurance From Card" dialog fix (Medicare
> pre-fill + relationship code) is live.

---

## How to read this: the two surfaces

PracticeForceOne projects **all work into one model** and renders it through **two lenses**:

- **The Kanban board** (`GET /api/workflow/board`) — one **card** per real work-item that walks the
  **lanes** left-to-right as the work progresses. The patient's card is `Castellano-<runId>, Robert`.
- **The Dashboard** — the same model shown as **widgets** containing **chips** (counters). Billing steps
  also move the **RCM widgets** (Revenue Cycle, A/R, Denials) and the **automation-activity** counters.

> **Reading the numbers.** The journey runs in one pass, so each step's Kanban lane is the card's
> position **at that moment**. The board carries a stable **9-card baseline** for the staging practice;
> the **movement of Robert's card** and the **deltas** are what matter. Dashboard RCM counters are
> cumulative for the practice — the "moved" note is the delta this step caused.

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

---

## The 8 AI capabilities exercised (all ON, MOCK mode)

Before the clinical journey runs, **12 AI feature flags are enabled** for the practice (including the
`*_MOCK` variants so they execute deterministically): `COPILOT_ENABLED`, `COPILOT_MOCK_ENABLED`,
`CODING_ASSIST_ENABLED`, `CODING_ASSIST_MOCK_ENABLED`, `RISK_SCORING_ENABLED`, `RISK_SCORING_MOCK_ENABLED`,
`APPEAL_DRAFTER_ENABLED`, `APPEAL_DRAFTER_MOCK_ENABLED`, `LLM_REASONER_ENABLED`, `LLM_REASONER_MOCK_ENABLED`,
`SELF_TUNING_RULES_ENABLED`, `DENIAL_AUTOPILOT_ENABLED`.

They are then exercised on Robert's actual claim: **(1)** coding suggestions, **(2)** denial-risk scoring,
**(3)** tool-using copilot, **(4)** appeal-letter generation, **(5)** denial autopilot (record + hard-stop
gate + reversal), **(6)** self-tuning payer-rule discovery, **(7)** an AI capabilities summary — plus the
feature-flag control plane itself **(8)**.

---

## Setup — baseline (harness, not operator steps)

### Step 0a — Reset DLP data + ledger

**The event.** A fresh demo must begin from a known-clean state.

**Who acts.** *(Harness.)* Sweeps any prior DLP run and resets the in-app ledger.

**Under the hood.** `POST /api/staging/clear-dlp` `{ "dryRun": false, "confirm": true, "runId": "<prev>" }`.
**Reported output:** `DLP data cleared + ledger reset`.

**Kanban result.** No Robert card (9-card baseline). **Dashboard result.** No change.

### Step 0b — Chain start: fresh slate + resolve anchors

**The event.** Pin the identities the journey needs.

**Who acts.** *(Harness.)* Clears again, then resolves **Dr. Chen**, **Medicare**, and **United American**.

**Under the hood.** `POST /api/staging/clear-dlp { dryRun:false, confirm:true, runId }` (after a 404 probe),
then GETs to resolve anchors. Mints `runId` (e.g. `d5inapp-yzskv6dk`),
`email = dlp-<runId>@test.practiceforceone.local`, `password = Dlp5Ai#2026`, and pins `practiceId`,
`providerId`, `medicarePayerId`, `unitedAmericanPayerId` into the ledger.
**Reported output:** `fresh slate (runId=…); Dr. Chen=<id>; Medicare=<id>; United American=<id>`.

**Kanban result.** No card. **Dashboard result.** No change.

---

## Phase A — Admin enablement & patient intake

### Step 1 — Admin enables the AI features (practice-scoped, MOCK)

**The event.** Before demonstrating any AI, the practice admin turns the AI capabilities on for this
practice — in **mock mode** so they run deterministically with no LLM cost.

**Who acts & what they do.** In **Admin → AI Feature Flags**, the admin sets **scope = Practice** and
toggles the **12 flags** listed above to **ON**.

**Under the hood.** Per flag: `PUT /api/admin/ai-flags/{FLAG}?practiceId=<id>&scope=practice`
`{ "enabled": true }`; then a read-back `GET /api/admin/ai-flags?practiceId=<id>&scope=practice`. Writes 12
practice-scoped rows to `ai_feature_flags`; the read-back resolves each flag by **provenance**
(practice → global → env → default).
**Reported output:** `enabled 12/12 AI flags (mock mode); flag-state read OK (provenance: practice/global/env/default)`.

**Kanban result.** No change. **Dashboard result.** No change.

### Step 2 — Robert self-registers in the patient portal

**The event.** Robert, due for a diabetes follow-up and prostate-cancer surveillance, registers himself
as a new patient — no phone call, no front-desk paperwork.

**Who acts & what they do.** On the portal login page he selects the practice from the **Clinic**
dropdown, clicks **"Start New Patient Intake"**, completes the intake form (demographics, address,
emergency contact, insurance, medical history, medications, consents), clicks **"Send New Patient
Intake"**, and enters the emailed verification code. *(The minimal "Create Account" on `register.html` is
a different flow — portal login only — and is **not** used here.)*

**Under the hood.**
1. `POST /api/portal/auth/register` with:
   ```json
   {
     "email": "dlp-<runId>@test.practiceforceone.local", "password": "Dlp5Ai#2026",
     "firstName": "Robert", "lastName": "Castellano-<runId>", "dateOfBirth": "1958-03-15",
     "gender": "male", "preferredLanguage": "English", "phone": "7278040148",
     "addressLine1": "1605 Royal Palm Drive S", "addressLine2": "Apt C",
     "city": "Gulfport", "state": "FL", "zipCode": "33707",
     "emergencyContactName": "Anita Castellano", "emergencyContactPhone": "7278043130",
     "emergencyContactRelationship": "spouse",
     "intakeType": "new_patient", "clinicIdentifier": "<practiceId>", "clinicId": "<practiceId>", "practiceId": "<practiceId>",
     "needsAppointment": true, "appointmentReason": "Diabetes follow-up + cancer surveillance",
     "preferredProviderId": "<Dr. Chen id>", "preferredProviderName": "Dr. Chen",
     "insurancePayer": "Medicare", "medicareCoverageType": "Part A & B", "medicarePlanName": "Medicare A & B",
     "additionalInsuranceStatus": "yes", "insurancePlanName": "United American Supplement",
     "medicalHistory": "Type 2 diabetes mellitus (E11.9); prostate cancer s/p radiation (C61), in surveillance",
     "allergies": "No known drug allergies",
     "currentMedicationRows": [
       { "medicationName": "Tresiba (insulin degludec)", "dose": "20 units", "frequency": "nightly" },
       { "medicationName": "Ozempic (semaglutide)", "dose": "1 mg", "frequency": "weekly" },
       { "medicationName": "Rosuvastatin", "dose": "20 mg", "frequency": "daily" }
     ]
   }
   ```
2. `POST /api/portal/auth/confirm-email` `{ "email": "<email>", "code": "<verificationCode>" }`

   Creates a **portal user** (`portalUserId`) + a **pending registration packet** (the full form as
   registration JSON) and issues a `verificationCode`; confirm-email flips the account to confirmed.
   **No chart exists yet** — what Robert typed is *evidence*, not yet a billable policy. Medicare and the
   supplement are captured but **not** auto-promoted here.
   **Reported output:** `portalUser <id> registered + confirmed`.

**Kanban result.** A new card **`Castellano-<runId>, Robert`** appears in lane **`review_registration`**
(board 9→10).
**Dashboard result.** portal-users **0→1** (pending **0→1**), **pending_review 0→1**.

### Step 3 — The registration clerk creates the chart

**The event.** The confirmed registration drops into the front-desk review queue; a clerk admits Robert
as a patient of the practice.

**Who acts & what they do.** In **Portal Users** (sidebar, admin) the clerk opens the pending
registration and clicks **"Create Patient / Chart"**.

**Under the hood.** `PUT /api/admin/portal-users/{portalUserId}/create-patient` `{ "status": "active" }`
(retried up to 8× on transient HTTP 0/500 RAW-lag; if the response drops, the chart id is recovered from
`GET /api/admin/portal-users/{id}`). Creates the `patients` row and links it to the portal user. The
**stage-4 mapping** normalizes the ~58 intake fields (demographics, emergency contact, guardian,
social/medical history, medications, screening, admission, financial, 8 consents, appointment-request,
`registration_form_id`) from the registration JSON into discrete `patients` columns; any **card images**
become `insurance_card` **Documents**. *(Requires migration `028` — applied.)*
**Reported output:** `chart <id> created + linked`.

**Kanban result.** Card advances **`review_registration` → `patient_needs_schedule`** — chart creation
itself moves the card to "needs appointment" (it does not wait for coverage).
**Dashboard result.** portal-users pending **1→0**, **active 0→1, pending_review 1→0**.

---

## Phase B — Coverage & same-day visit

### Step 4 — Staff establish coverage from the cards

**The event.** The chart exists but coverage is incomplete (**Medicare is never auto-promoted** — see the
onboarding rule). Staff finish coverage from what Robert submitted.

**Who acts & what they do.** In **Patients → Insurance tab**, staff click **"Complete Insurance From
Cards"** → **"Add Primary Insurance From Card"** (Medicare — now pre-fills from the Medicare block),
verify against the card image, **Save**; then **"Add Secondary Insurance From Card"** (United American),
verify, **Save**.

**Under the hood.**
1. `POST /api/patient-insurances` `{ "patientId":"<id>", "payerId":"<medicarePayerId>", "priority":"primary", "planName":"Medicare A & B", "planType":"Medicare", "subscriberId":"1EG4TE5MK<rr>", "groupNumber":"MCRAB" }` → **201**, `primaryInsuranceId`
2. `POST /api/patient-insurances` `{ "patientId":"<id>", "payerId":"<unitedAmericanPayerId>", "priority":"secondary", "planName":"United American Supplement", "planType":"Medigap", "subscriberId":"UA<RUNID>", "groupNumber":"UASUPP" }` → `secondaryInsuranceId`

   Two canonical `patient_insurances` policies now exist — real coverage, not just cards on file.
   **Reported output:** `Medicare <primaryInsuranceId>; United American <secondaryInsuranceId>`.

**Kanban result.** Card stays **`patient_needs_schedule`** (coverage now backs the card; it moved there at
chart creation in Step 3).
**Dashboard result.** No counter change.

### Step 5 — Verify eligibility (Medicare ACTIVE)

**The event.** Before scheduling, confirm Medicare is active so the visit isn't denied for coverage.

**Who acts & what they do.** On the **Verify Insurance** screen, staff click **"Run eligibility"** (or use
the **Eligibility Queue → Verify Now**) against the primary policy.

**Under the hood.** `POST /api/eligibility/check` `{ "patientId":"<id>", "patientInsuranceId":"<primaryInsuranceId>", "serviceType":"30", "copay":"0.00", "coverageActive":true }`. Writes an eligibility
check (`eligibilityCheckId`) marking Medicare active for service type 30.
**Reported output:** `Medicare <eligibilityCheckId> ACTIVE`.

**Kanban result.** Card stays **`patient_needs_schedule`**. **Dashboard result.** No change.

### Step 6 — Same-day visit: book → arrive → check-in → open encounter

**The event.** Robert is seen the same day by Dr. Chen.

**Who acts & what they do.** In **Scheduling**, staff book a same-day slot with **Dr. Chen** ("Office
Visit", reason "Diabetes follow-up + cancer surveillance"), then the front desk marks **Arrived** and
**Checked-in**, and clinical opens the **Encounter**.

**Under the hood — sub-steps & transitions.**
1. cleanup: cancel any leftover same-day appts (`POST /api/appointments/{id}/cancel`).
2. `POST /api/appointments` `{ practiceId, patientId, providerId, startAt:"<ymd>T<hh>:00:00", endAt:"<ymd>T<hh>:30:00", status:"scheduled", appointmentTypeName:"Office Visit", visitReason:"Diabetes follow-up + cancer surveillance" }` — cycles hours 08:00–16:00 on **409 PROVIDER_DOUBLE_BOOKED** → `appointmentId` *(status: scheduled)*.
3. `PUT /api/appointments/{id}` `{ "status":"arrived" }` *(→ arrived)*.
4. `PUT /api/appointments/{id}` `{ "status":"checked_in" }` *(→ checked_in)*.
5. `POST /api/encounters` `{ practiceId, patientId, providerId, appointmentId, encounterDate:"<ymd>", encounterType:"office_visit", chiefComplaint:"Diabetes follow-up + cancer surveillance" }` → `encounterId`.
6. `PUT /api/appointments/{id}` `{ "encounterId":"<encounterId>" }` (links encounter to appointment).

   **Reported output:** `appt <id> + encounter <id> on <ymd> with Dr. Chen`.

**Kanban result.** **`visit_in_progress`** card appears (Robert now on **patient_needs_schedule** +
**visit_in_progress**; board 10→11).
**Dashboard result.** workflow-events newest → `appointment.status_changed`, `appointment.status_changed`
(plus a concurrent automation event, e.g. `auto_era_payment`/`auto_eligibility_flag` from background
processing — the two appointment events are this step's).

### Step 7 — Rooming / vitals

**The event.** The MA rooms Robert and records vitals.

**Who acts & what they do.** In **Rooming**, the MA records vitals on the encounter.

**Under the hood — sub-steps & transitions.**
1. `PUT /api/appointments/{id}` `{ "status":"rooming_in_progress" }`.
2. `POST /api/encounters/{id}/vitals` `{ "bloodPressureSystolic":134, "bloodPressureDiastolic":80, "heartRate":76, "temperature":98.2, "weight":198, "height":70 }`.
3. `PUT /api/appointments/{id}` `{ "status":"intake_complete" }`.
4. `PUT /api/appointments/{id}` `{ "status":"in_progress" }`.

   **Reported output:** `vitals recorded (BP 134/80, HR 76, wt 198); appt -> in_progress`.

**Kanban result.** Unchanged (still `visit_in_progress`).
**Dashboard result.** workflow-events → `appointment.status_changed` ×3.

---

## Phase C — Documentation, AI coding & claim creation

### Step 8 — AI coding suggestions *(AI capability #1)*

**The event.** As the visit note takes shape, the AI proposes billing codes with compliance checks.

**Who acts & what they do.** In the encounter note, the provider/coder opens the **AI Coding Assistant**
and clicks **"Suggest codes"**.

**Under the hood.** `POST /api/coding/suggest` `{ noteText:"<full visit note>", encounterId, patientId, practiceId }`. The note documents an established 68M for **T2DM follow-up (E11.9, A1c 7.1%)** + **prostate-
cancer surveillance (C61 / Z85.46)** + hyperlipidemia, moderate-complexity MDM, 30 minutes. Returns
candidate CPT/ICD-10 codes with confidences + **NCCI/MUE compliance hints** — advisory only, no claim
written here. Gated → reported as HTTP status, non-fatal.
**Reported output:** `AI suggested N CPT + N ICD-10 (top CPT <code>@<confidence>); model <ver>; $<cost or mock> — incl. NCCI/MUE compliance hints`.

**Kanban result.** No change. **Dashboard result.** No change.

### Step 9 — Provider signs the note → charge review

**The event.** The provider finalizes and signs the note, releasing it to coding.

**Who acts & what they do.** The provider writes **S/O/A/P** and clicks **Sign**.

**Under the hood — sub-steps & transitions.**
1. `PUT /api/encounters/{id}/note` `{ subjective, objective, assessment, plan, noteText }` (T2DM controlled; C61/Z85.46 surveillance stable; hyperlipidemia; plan: continue meds, recheck A1c + lipids, PSA surveillance).
2. `PUT /api/encounters/{id}` `{ "status":"ready_to_sign" }`.
3. `POST /api/encounters/{id}/sign` `{}` (retried up to 6× on 503 cold-start) → `chargeReviewId`.

   Signing produces a **charge_review** record queued for coding approval.
   **Reported output:** `note signed; charge_review <id>`.

**Kanban result.** Card advances to **`ready_for_coding`**. **Dashboard result.** No change.

### Step 10 — Coding: charge approved → billable claim

**The event.** The coder approves the charge, creating the claim.

**Who acts & what they do.** In **Charge Review**, the coder opens the charge and clicks **Approve**.

**Under the hood.** poll `GET /api/charge-review?practiceId=<id>` until visible →
`POST /api/charge-review/{chargeReviewId}/approve` `{}` → `claimId`, `claimNumber`.
**Reported output:** `claim <claimNumber> (<claimId>) created`.

**Kanban result.** Card advances to **`claim_needs_scrub`**.
**Dashboard result.** claims **9→10**, **draft 2→3**.

### Step 11 — AI pre-submission denial-risk score *(AI capability #2)*

**The event.** Before submitting, the biller checks the claim's predicted denial risk.

**Who acts & what they do.** On **Claims → open claim**, the biller reads the **AI Denial Risk** panel.

**Under the hood.** `GET /api/ml/status` then `POST /api/ml/predict` `{ "claimId":"<claimId>" }`. The
rule-based predictor returns a 0–100 score, band, risk factors, and estimated payment — advisory. Gated →
reported non-fatal.
**Reported output:** `claim <claimNumber> scored <Y>/100 (<level>); <N> risk factor(s); est. payment <amt>; model rule-based-v1`.

**Kanban result.** No change. **Dashboard result.** No change.

### Step 12 — Biller asks the Copilot about the claim *(AI capability #3)*

**The event.** The biller consults the AI copilot before submitting.

**Who acts & what they do.** The biller opens the **Copilot** chat panel and asks *"What is the denial
risk on claim `<claimNumber>` and what should I check before I submit it?"*

**Under the hood.** `POST /api/copilot/chat` `{ "message":"<question>", "practiceId":"<id>" }`. The
tool-using assistant answers and may invoke tools (e.g. `search_claims`); creates a `copilot_sessions`
session with turn + tool-call telemetry. Gated → reported non-fatal.
**Reported output:** `copilot replied (<reply excerpt>…); <N> tool-call(s) (e.g. search_claims); session <id>; $<cost or mock>`.

**Kanban result.** No change. **Dashboard result.** No change.

---

## Phase D — Submission, denial & AI remediation

### Step 13 — Claim submission (837) to the clearinghouse

**The event.** The claim is submitted to the payer via the clearinghouse.

**Who acts & what they do.** In **EDI Submissions**, the biller builds/submits an 837P batch containing
this claim.

**Under the hood.** `POST /api/edi` `{ "claimIds": ["<claimId>"] }` → `batchId`, `submittedCount` (≥ 1).
**Reported output:** `claim <claimNumber> -> 837 batch <batchId> (submittedCount=1)`.

**Kanban result.** Card advances to **`ready_to_submit`**.
**Dashboard result.** **draft 3→2, ready_to_submit 0→1**; workflow-summary `{ ediQueue 0→1 }`.

### Step 14 — Payer denies the claim (CARC 50) *(payer / automated posting)*

**The event.** The payer denies the claim for **medical necessity (CO-50)**.

**Who acts & what they do.** *(Payer response.)* Simulated by importing a denial 835 in **Remittance**;
the denial auto-posts to the worklist.

**Under the hood.** `POST /api/era` `{ practiceId, payerId:"00000000-0000-0000-0000-000000000000", fileName:"dlp5-denial-<runId>.835", eraContent:"<835>", totalAmount:"0" }` then `GET /api/denials?practiceId=<id>` to find the denial for this claim. The 835 carries `CLP*<claimNumber>*4*200.00*0.00*0.00…` +
**`CAS*CO*50*200.00`** (full contractual denial). Posting auto-creates a **denial** record and flips the
claim to denied.
**Reported output:** `claim <claimNumber> denied (CO-50) -> denial <denialId>`.

**Kanban result.** Card advances to **`denial_appeal`**.
**Dashboard result.** **denied 0→1, ready_to_submit 1→0**; workflow-summary `{ denials 0→1, ediQueue 1→0 }`;
automation-activity `{ era.denials 6→7, erasProcessed 0→1 }`; workflow-events → `auto_era_denial`;
denials **0→1**. *(automation-activity absolutes are cumulative for the practice; the +1 movement is this
step's.)*

### Step 15 — AI generates an appeal letter *(AI capability #4)*

**The event.** The AI drafts a medical-necessity appeal for the denial.

**Who acts & what they do.** In **Worklist / Denials**, the biller opens the denial, clicks **Create
Appeal**, then **"Generate AI draft"**.

**Under the hood.** `POST /api/appeal-generation` `{ "denialId":"<id>", "claimId":"<id>" }`; if not
deployed, falls back to `POST /api/denials/{denialId}/draft-appeal` `{}`. Returns a draft letter flagged
**humanReviewRequired=true** (never auto-filed).
**Reported output:** `appeal letter generated (<N> chars) for denial <id>; AI-drafted (humanReviewRequired=true)`.

**Kanban result.** No change. **Dashboard result.** No change.

### Step 16 — Denial autopilot: record → hard-stop gate → reversal *(AI capability #5)*

**The event.** The autopilot demonstrates its guardrails: it records a reversible suggestion, an
autonomous submit is **blocked** by the hard-stop gate, and the recorded action is reversed.

**Who acts & what they do.** In the **Automation / Autopilot** panel, the biller records a reversible
suggestion, observes the hard-stop gate block a `full_auto` submit, then reverses the recorded action.

**Under the hood — sub-steps & transitions.**
1. `POST /api/autopilot-executions` `{ playbookId:"denial_triage", mode:"suggest", status:"recorded", confidence:82, riskPassed:true, reversible:true, sourceRecordType:"denial", sourceRecordId:"<denialId>", planSummary:"reason -> appeal draft -> risk score", resultJson:"{\"steps\":[\"reason\",\"draft\",\"score\"]}" }` → `recId`.
2. `POST /api/autopilot-executions` `{ playbookId:"denial_autosubmit", mode:"full_auto", status:"executed", confidence:95, riskPassed:true, hardStop:true, hardStopReason:"autonomous appeal submit requires human sign-off", reversible:false, sourceRecordType:"denial", sourceRecordId:"<denialId>", planSummary:"auto-file appeal (BLOCKED by hard stop)" }` → server **forces `status="blocked"`** (`hardStopEnforced`).
3. `POST /api/autopilot-executions/{recId}/reverse` `{ "reason":"DLP5 demo reversal" }` → reversed.
4. `GET /api/autopilot-executions?practiceId=<id>` → ledger count.

   The hard-stop contract guarantees a `full_auto` action requiring sign-off can never execute (it lands
   `blocked`); reversible actions can be two-phase reversed. All writes go to the **autopilot execution
   ledger**.
   **Reported output:** `recorded <recId> (reversible); hard-stop execution -> status="blocked" (enforced); reversal=reversed; ledger has <N> execution(s)`.

**Kanban result.** No change. **Dashboard result.** No counter change (ledger surfaces in automation).

### Step 17 — Self-tuning payer-rule discovery *(AI capability #6)*

**The event.** The system mines denial history for candidate scrub rules that would have caught the
denial pattern — for human review, never auto-applied.

**Who acts & what they do.** In **Rule Candidates**, the biller clicks **"Discover"**.

**Under the hood.** `POST /api/rule-candidates/discover` `{ "lookbackDays":180, "minSupport":1, "minLift":1.05 }` then `GET /api/rule-candidates?practiceId=<id>`. A decision-tree pass writes **pending** rule
candidates to a review queue — **never auto-applied**; a human promotes them.
**Reported output:** `decision-tree v1 considered <N> denial group(s) -> wrote <M> pending candidate(s) (baseline rate <r>); <N> candidate(s) on the review queue (never auto-applied)`.

**Kanban result.** No change. **Dashboard result.** no counter change this run (rule candidates surface in
the Rule Candidates queue, not the RCM counters; automation-activity may roll depending on concurrent
background processing).

---

## Phase E — Financial close

### Step 18 — Appeal filed → partially overturned → PAYMENT posts ($150 of $200)

**The event.** The AI-drafted appeal is filed; the payer partially overturns the denial and pays $150 of
the $200 billed.

**Who acts & what they do.** In **Appeals**, the biller files the AI-drafted appeal; *(the payer
overturns in part)*; then in **Remittance** the biller imports the corrected paying 835.

**Under the hood — sub-steps & transitions.**
1. `POST /api/appeals` `{ practiceId, denialId, status:"submitted", appealReason:"DLP5 AI-drafted medical-necessity appeal: E11.9 diabetes follow-up + C61/Z85.46 prostate-cancer surveillance support the visit (<runId>)" }` → `appealId` *(→ submitted)*.
2. `POST /api/appeals/{id}/review` `{}` *(→ under review)*.
3. `POST /api/appeals/{id}/final` `{}` *(→ final decision)*.
4. `PUT /api/appeals/{id}/status` `{ "status":"overturned" }` *(→ overturned, partial)*.
5. `POST /api/denials/{denialId}/resolve` `{ "resolution":"partial", "notes":"Appeal partially overturned CO-50; payer pays $150, $50 residual (…)" }`.
6. `POST /api/era` `{ practiceId, payerId:"00000000-0000-0000-0000-000000000000", fileName:"dlp5-overturn-<runId>.835", eraContent:"<835 billed 200 / paid 150 / patientResp 0>", totalAmount:"150.00" }` — 835 carries `CLP*<claimNumber>*1*200.00*150.00*0.00…` + `SVC*HC:99213*200.00*150.00`.
7. verify `GET /api/claims/{claimId}?practiceId=<id>` → status ∈ {paid, partial, partially_paid} or totalPaid contains 150.

   The corrected 835 posts a **$150 payment**, flips the claim to **partial**, and (because a secondary
   policy exists) auto-queues a **secondary/COB claim**.
   **Reported output:** `appeal <appealId> overturned (partial); corrected 835 paid $150 of $200 -> claim <claimNumber> status=partial, totalPaid=150`.

**Kanban result.** Robert now on **`ready_to_submit`** (secondary) **+ `patient_balance`** (residual);
board 11→12.
**Dashboard result.** claims **10→11**, **denied 1→0, partial 0→1, ready 1→2**; workflow-summary
`{ ediQueue 0→1 }`; automation-activity `{ era.payments 6→7, erasProcessed 1→2, secondaryClaims 6→7 }`;
workflow-events → `auto_era_payment`, `auto_secondary_claim`, `auto_era_denial`. *(automation-activity
absolutes are cumulative; the +1 movements are this step's. The denials counter clears on Step 19's
resolve.)*

### Step 19 — Residual balance written off → claim closed

**The event.** The $50 the payer still won't cover after the partial overturn is uncollectable; the
biller writes it off so the claim closes.

**Who acts & what they do.** In **Denials** (or the `patient_balance` card), the biller clicks **Write
Off** on the $50 residual.

**Under the hood.** `POST /api/denials/{denialId}/write-off` `{}` (real `denials.writeoff` RBAC op) then
`GET /api/denials/{denialId}` to confirm. Closes the money — **$150 paid + $50 write-off = $200 billed**;
denial → `written_off`, claim closed.
**Reported output:** `denial <denialId> written off ($50 residual) -> status=written_off; claim <claimNumber> closed (paid $150 + write-off $50 = $200 billed)`.

**Kanban result.** No change. **Dashboard result.** workflow-summary `{ denials 1→0 }` (the resolved
denial clears from the open-denials counter).

### Step 20 — AI capabilities summary *(AI capability #7)*

**The event.** A closing recap of everything the AI did this journey.

**Who acts.** *(Recap.)* Reads back the flag state and assembles the ledger summary.

**Under the hood.** `GET /api/admin/ai-flags?practiceId=<id>&scope=practice` + ledger recap.
**Reported output:** `DLP5 exercised 8 AI capabilities + full financial close (payment + write-off) on Robert Castellano's visit — flags enabled: 12 · coding top-CPT: <..> · denial-risk: <Y>/100 · copilot: session <..> (mock) · appeal letter: <N> chars · autopilot ledger: <N> · rule candidates: <N> · financial close: appeal paid $150 + write-off $50 = $200; flag-state read OK`.

**Kanban result.** No change. **Dashboard result.** No change.

### Step 21 — Teardown (harness)

**The event.** The run is removed so the demo is repeatable.

**Under the hood.** `POST /api/staging/clear-dlp` `{ dryRun:false, confirm:true, runId:"<runId>" }`.
**Reported output:** `ClearDLP removed this DLP5 run`.

**Kanban result.** No card (back to the 9-card baseline).
**Dashboard result.** counters revert (claims 11→9, **partial 1→0, ready 2→1**; workflow-summary
`{ ediQueue 1→0 }`; denials 1→0; portal-users 1→0, **active 1→0**).

---

## Run summary (run `bf7nrjbsj`, runId `d5inapp-e158zrut`, build 1618, 2026-07-02)

- **23 steps, 0 non-pass.** 10 steps moved a Dashboard surface; 19 steps showed a Kanban card. (Absolute
  Dashboard counts reflect the practice's accumulated volume — a Staging Promote ran during this pass, so
  baselines are higher — but each step's **movement** is what matters and is stable run-to-run. Which
  appointment/eligibility events register a new Dashboard delta can vary; the Kanban lane walk and the
  RCM/claim deltas are stable.)
- **8 AI capabilities exercised:** feature-flag enablement · coding suggestions · denial-risk scoring ·
  tool-using copilot · appeal-letter generation · denial autopilot (record + hard-stop + reversal) ·
  self-tuning rule discovery · AI summary.
- **Financial close proven:** claim created → submitted (837) → **CO-50 denial** → **AI appeal** →
  **partially overturned + $150 payment** → **$50 residual written off** → **$200 closed** ($150 paid +
  $50 write-off), denial `written_off`.
- **Card walk:** `review_registration` → `patient_needs_schedule` → `visit_in_progress` →
  `ready_for_coding` → `claim_needs_scrub` → `ready_to_submit` → `denial_appeal` → `ready_to_submit` +
  `patient_balance` → (teardown clears).

*Companion docs: `PracticeForceOneDLPWalkthrough.md` (DLP4 clinical base), `PracticeForceOneDLP.md`,
`PracticeForceOneDLPStepByStep.md`. The daily-operations equivalent lives in the app repo at
`jac2024/app/com/claimsprocessing/Workflow.md` → "DLP5 End-to-End Step Reference".*
