# PracticeForceOne — DLP6 Full-RCM Day-in-the-Life Walkthrough (Prior Auth + Procedure + eRx)

**What this is.** A complete, teachable walk through **one patient's entire journey** through
PracticeForceOne for an **in-office procedure that requires a prior authorization** — from a deliberately
**minimal** portal registration, through scheduling, a **detailed check-in** where full coverage is
captured, insurance validation, a **prior authorization (created and approved)**, a comprehensive
encounter (diagnosis + procedure + coding), an **electronic prescription sent to the pharmacy**, and the
full financial cycle (**837 → payment → required contractual write-off → claim closed**). DLP6 is a
**distinct patient and clinical scenario from DLP5** (which is an AI-capabilities journey on a cardiology
base). The arc is:

> minimal registration → email confirmation → chart creation → **schedule appointment** →
> **detailed check-in: Medicare A&B + Medigap supplement** → **eligibility validation** →
> **prior authorization: create → payer approval** → rooming & vitals → provider note & **diagnosis** →
> signature → **procedure coding (CPT 20610 + E/M 99213)** → claim → **eRx drafted + SENT to pharmacy** →
> **837 submission** → Medicare remittance (**payment $150**) → **required contractual write-off $50** →
> **closed at $200**.

For **every step** this manual gives you five teaching pieces **plus the live state of both surfaces**:

1. **The event** — what is happening in the real world at this moment.
2. **Who acts & what they do** — the concrete user action + the exact screen/button (or a note that the
   step is a payer/system/automated event).
3. **Under the hood** — the exact API call(s), request payload, and what the system records.
4. **Kanban result** — the exact lane the patient's card is in (read live from the board).
5. **Dashboard result** — the widget → chip / counter that moved (read live).

Everything below was produced by **running the journey one step at a time against the live app and
reading both the Kanban board and the Dashboard after each step**, so the per-step state is real.

> **Last verified end-to-end:** run **`b4tiyxllr`** (runId `d6px-ddaj46f9`), **2026-07-02**, **19/19
> steps, 0 non-pass** on build **1621** (`2752cbe12`). The claim went created → submitted (837) →
> Medicare remittance (**payment $150**, contractual balance flagged) → **required write-off $50** →
> **closed at $200**; the **prior authorization was created and approved (CPT 20610 / M17.11)** and the
> **eRx was drafted and transmitted to the pharmacy**. 8 steps moved a Dashboard surface; the patient
> walked 6 Kanban lanes.

**Durability.** DLP6 is **fully self-provisioning and idempotent** — every run mints a unique `runId` and
creates its **own** patient, coverage, authorization, encounter, claim, and prescription; it
**resolves-or-seeds** its anchors (provider, payers, and the eRx **pharmacy**, which the pharmacies
endpoint auto-seeds), and tears itself down (`DLP6-RESET` / teardown sweep the run's `dlp-<runId>@…`
identities). So it runs green on a **freshly deployed and freshly restaged** environment with no manual
seeding. Every step also **degrades gracefully** on a gated/undeployed endpoint (reports, never a hard
fail).

---

## How to read this: the two surfaces

- **The Kanban board** (`GET /api/workflow/board`) — one **card** per real work-item that walks the
  **lanes** left-to-right as the work progresses. The patient's card is `Whitfield-<runId>, Eleanor`.
- **The Dashboard** — the same model shown as widgets/counters; billing steps also move the RCM widgets
  (Revenue Cycle, A/R, Denials) and the **automation-activity** counters.

> **Reading the numbers.** Absolute Dashboard counts reflect the practice's accumulated volume (this run
> executed against a busy staging practice — a Staging Promote had run, so baselines are high). What
> matters is the **movement** each step causes and the **Kanban lane walk**; those are stable run-to-run.

---

## The patient (persona)

| Field | Value |
|---|---|
| **Name** | Eleanor Whitfield (`Whitfield-<runId>`) |
| **Sex / DOB** | Female / 08/22/1955 (Medicare-age) |
| **Phone** | (727) 555-0142 |
| **Primary insurance** | **Medicare Part A & B** (captured at check-in) |
| **Secondary insurance** | **AARP Medicare Supplement Plan G** (Medigap, captured at check-in) |
| **Reason for visit** | Right knee osteoarthritis — evaluation for injection |
| **Provider** | **Dr. Chen** |
| **Diagnosis** | Unilateral primary osteoarthritis, right knee — **M17.11** |
| **Procedure** | Therapeutic knee injection — **CPT 20610** (+ E/M **99213**) |
| **Prescription** | Meloxicam 15 mg — 1 tab PO daily, #30, 2 refills |

> DLP6 deliberately captures **almost nothing** about coverage/history at registration — that detail is
> gathered later, at the **detailed check-in**. This models a real front-desk flow where a new patient
> books quickly online and completes the full packet when they arrive.

---

## Setup (harness — not operator steps)

**S0. `uat-dlp6-reset` / `uat-dlp6-00` — fresh slate + resolve anchors** *(harness)*
- **API:** `POST /api/staging/clear-dlp { dryRun:false, confirm:true, runId }`; then resolve **Dr. Chen**,
  **Medicare**, and the **supplement** payer via `GET /api/providers` + `GET /api/payers-master`.
- **Data flow:** mints `runId` (e.g. `d6px-ddaj46f9`), `email = dlp-<runId>@test.practiceforceone.local`,
  and pins `practiceId`, `providerId`, `medicarePayerId`, `supplementalPayerId` into the run ledger.
- **Reported output:** `fresh slate (runId=…); Dr. Chen=<id>; Medicare=<id>; supplement=<id>`
- **Kanban / Dashboard:** no change; no patient on the board yet.

---

## Phase A — Minimal intake

### Step 1 — Patient self-registers (MINIMAL)

**The event.** Eleanor, due for a knee evaluation, registers online in under a minute — just enough to
create an account and request an appointment.

**Who acts & what they do.** On the portal login page she selects the practice from the **Clinic**
dropdown, clicks **"Start New Patient Intake"**, and enters only **name, date of birth, sex, and phone**
(no insurance, no medical history, no medications), then **"Send New Patient Intake"** and confirms the
emailed code.

**Under the hood.**
1. `POST /api/portal/auth/register`:
   ```json
   { "email":"dlp-<runId>@test.practiceforceone.local", "password":"Dlp6Rx#2026",
     "firstName":"Eleanor", "lastName":"Whitfield-<runId>", "dateOfBirth":"1955-08-22",
     "gender":"female", "phone":"7275550142",
     "intakeType":"new_patient", "clinicIdentifier":"<practiceId>", "clinicId":"<practiceId>", "practiceId":"<practiceId>",
     "needsAppointment":true, "appointmentReason":"Right knee osteoarthritis — evaluation for injection" }
   ```
2. `POST /api/portal/auth/confirm-email { email, code }`

   Creates a **portal user** + a minimal registration packet; **no chart yet**. No coverage or history is
   captured — deliberately deferred to check-in.
   **Reported output:** `portalUser <id> registered (identity + contact only) + confirmed`

**Kanban result.** A card **`Whitfield-<runId>, Eleanor`** appears in **`review_registration`**.
**Dashboard result.** portal-users **0→1** (pending **0→1**), **pending_review 0→1**.

### Step 2 — Staff review → create the chart

**The event.** Front desk admits Eleanor as a patient.

**Who acts & what they do.** In **Portal Users**, staff open the pending registration and click
**"Create Patient / Chart"**.

**Under the hood.** `PUT /api/admin/portal-users/{portalUserId}/create-patient { status:"active" }` (retried
on transient RAW-lag) → creates the `patients` row, links it to the portal user.
**Reported output:** `chart <id> created + linked`

**Kanban result.** Card remains **`review_registration`** (advances to scheduling in Step 3).
**Dashboard result.** portal-users pending **1→0**, **active 0→1, pending_review 1→0**.

---

## Phase B — Schedule, detailed check-in & validate

### Step 3 — Schedule the appointment

**The event.** Front desk books Eleanor with Dr. Chen for the knee evaluation.

**Who acts & what they do.** In **Scheduling**, staff book a slot with **Dr. Chen** (Office Visit, reason
"Right knee osteoarthritis — evaluation for injection").

**Under the hood.** `POST /api/appointments { practiceId, patientId, providerId, startAt, endAt, status:"scheduled", appointmentTypeName:"Office Visit", visitReason:"Right knee osteoarthritis — evaluation for injection" }` (cycles candidate hours on a 409 double-book) → `appointmentId`.
**Reported output:** `appt <id> on <ymd> with Dr. Chen`

**Kanban result.** Card advances to **`patient_needs_schedule`** (it holds this lane through check-in and
authorization, then moves to the visit lane at the encounter).
**Dashboard result.** no counter change.

### Step 4 — Detailed check-in: capture Medicare A&B + supplement

**The event.** Eleanor arrives; the front desk now collects the **full coverage** deferred from
registration.

**Who acts & what they do.** Front desk marks **Arrived → Checked-in**, then on **Patients → Insurance
tab** records **Medicare Part A & B (primary)** and the **AARP Medicare Supplement Plan G (secondary)**.

**Under the hood.**
1. `PUT /api/appointments/{id} { "status":"arrived" }` → `{ "status":"checked_in" }`
2. `POST /api/patient-insurances { patientId, payerId:<medicarePayerId>, priority:"primary", planName:"Medicare A & B", planType:"Medicare", subscriberId:"2EG4TE7QK<rr>", groupNumber:"MCRAB" }` → **201**, `primaryInsuranceId`
3. `POST /api/patient-insurances { patientId, payerId:<supplementalPayerId>, priority:"secondary", planName:"AARP Medicare Supplement Plan G", planType:"Medigap", subscriberId:"MSUP<RUNID>", groupNumber:"MEDIGAP" }` → `secondaryInsuranceId`

   Two canonical `patient_insurances` policies now exist — real coverage captured at the point of care.
   **Reported output:** `appt checked_in; Medicare <primaryInsuranceId>; supplement <secondaryInsuranceId>`

**Kanban result.** Card stays **`patient_needs_schedule`**.
**Dashboard result.** workflow-events → `appointment.status_changed` ×2 (plus concurrent automation noise).

### Step 5 — Validate insurance coverage (eligibility)

**The event.** Confirm Medicare is active before the procedure.

**Who acts & what they do.** On **Verify Insurance**, staff click **"Run eligibility"** against the primary
policy.

**Under the hood.** `POST /api/eligibility/check { patientId, patientInsuranceId:<primaryInsuranceId>, serviceType:"30", copay:"0.00", coverageActive:true }` → `eligibilityCheckId` (Medicare ACTIVE).
**Reported output:** `Medicare <eligibilityCheckId> ACTIVE`

**Kanban result.** unchanged. **Dashboard result.** no change.

---

## Phase C — Prior authorization

### Step 6 — Create the required prior authorization

**The event.** The knee injection requires payer pre-approval; staff submit a prior authorization.

**Who acts & what they do.** In **Authorizations**, staff create a **Prior Auth** for the procedure —
CPT **20610**, diagnosis **M17.11**, 1 unit — against Medicare.

**Under the hood.** `POST /api/authorizations?practiceId=<id>`:
```json
{ "patient_id":"<id>", "practice_id":"<id>", "payer_id":"<medicarePayerId>",
  "auth_type":"prior_auth", "service_type":"procedure", "requested_units":1, "status":"pending",
  "cpt_codes":["20610"], "diagnosis_codes":["M17.11"], "start_date":"<today>", "end_date":"<+90d>",
  "notes":"Prior auth: right knee (M17.11) therapeutic injection, CPT 20610 (…)" }
```
→ **201**, `authId` (status `pending`). *(Endpoint reads snake_case fields.)*
**Reported output:** `prior auth <authId> created (pending) for CPT 20610 / M17.11`

**Kanban result.** unchanged. **Dashboard result.** no change.

### Step 7 — Payer approves the authorization

**The event.** *(Payer response.)* The prior auth is approved with an authorization number.

**Who acts & what they do.** Staff record the payer's approval (or the payer portal returns it).

**Under the hood.** `PUT /api/authorizations/{authId} { "status":"approved", "approved_units":1, "authorization_number":"PA6<RUNID>" }`; verify `GET /api/authorizations/{authId}` → `status:"approved"`.
**Reported output:** `prior auth <authId> approved (auth# PA6…; status=approved)`

**Kanban result.** unchanged. **Dashboard result.** no change.

---

## Phase D — Comprehensive encounter & coding

### Step 8 — Rooming / vitals + open the encounter

**The event.** The MA rooms Eleanor and opens the visit.

**Who acts & what they do.** In **Rooming**, the MA records vitals and the encounter opens.

**Under the hood.** `PUT /api/appointments/{id} { status:"rooming_in_progress" }` →
`POST /api/encounters { practiceId, patientId, providerId, appointmentId, encounterDate, encounterType:"office_visit", chiefComplaint:"Right knee pain — osteoarthritis, for injection" }` → `encounterId`;
`PUT /api/appointments/{id} { encounterId }`;
`POST /api/encounters/{id}/vitals { bloodPressureSystolic:138, bloodPressureDiastolic:82, heartRate:74, temperature:98.4, weight:165, height:64 }`;
`PUT /api/appointments/{id} { status:"in_progress" }`.
**Reported output:** `encounter <id> opened; vitals recorded (BP 138/82, HR 74)`

**Kanban result.** **`visit_in_progress`** card appears (patient now on `patient_needs_schedule` +
`visit_in_progress`).
**Dashboard result.** workflow-events → `appointment.status_changed` ×3.

### Step 9 — Comprehensive note + diagnosis + sign

**The event.** Dr. Chen performs the injection, documents the visit, records the diagnosis, and signs.

**Who acts & what they do.** The provider writes **S/O/A/P**, adds the diagnosis **M17.11** (primary), and
clicks **Sign**.

**Under the hood.**
1. `PUT /api/encounters/{id}/note { subjective, objective, assessment, plan, noteText }` (documents the OA and the injection performed).
2. `POST /api/encounters/{id}/diagnoses { code:"M17.11", description:"Unilateral primary osteoarthritis, right knee", primary:true }`
3. `PUT /api/encounters/{id} { status:"ready_to_sign" }` → `POST /api/encounters/{id}/sign {}` (retried on 503) → `chargeReviewId`.
   **Reported output:** `dx M17.11 recorded; note signed; charge_review <id>`

**Kanban result.** card advances to **`ready_for_coding`**.
**Dashboard result.** no change.

### Step 10 — Procedure coding → billable claim

**The event.** The coder posts the **procedure** and the E/M onto the charge and approves it into a claim.

**Who acts & what they do.** In **Charge Review**, the coder confirms the CPT lines — **20610** (procedure,
mod RT) and **99213** (E/M, mod 25) — both pointed at diagnosis #1 (M17.11), and clicks **Approve**.

**Under the hood.**
1. `PUT /api/charge-review/{chargeReviewId} { charges:[ { procedureCode:"20610", units:1, chargeAmount:"200.00", diagnosisPointers:"1", modifiers:["RT"] }, { procedureCode:"99213", units:1, chargeAmount:"120.00", diagnosisPointers:"1", modifiers:["25"] } ] }`
2. `POST /api/charge-review/{chargeReviewId}/approve {}` → `claimId`, `claimNumber`.
   **Reported output:** `claim <claimNumber> (<claimId>) created with CPT 20610 + 99213`

**Kanban result.** card advances to **`claim_needs_scrub`**.
**Dashboard result.** claims **30→31**, **draft 4→5**.

---

## Phase E — eRx, submission & financial close

### Step 11 — eRx: draft + SEND to the pharmacy

**The event.** Dr. Chen prescribes an anti-inflammatory and transmits it electronically.

**Who acts & what they do.** In the encounter's **Order Medications (eRx)** panel, the provider composes the
prescription and clicks **"Add to Order"** then **"Send Order to Pharmacy."**

**Under the hood.**
1. `GET /api/erx/pharmacies?practiceId=<id>&q=mock` — resolves-or-**auto-seeds** the mock pharmacies → `pharmacyId`.
2. `POST /api/erx/prescriptions { draft:true, practiceId, patientId, medicationName:"Meloxicam 15 mg tablet", rxnormCode:"858777", sigText:"Take 1 tablet by mouth once daily with food", quantity:"30", refills:2, daysSupply:30, pharmacyId }` → `erxId` (status `draft`).
3. `POST /api/erx/prescriptions/{erxId}/transmit { pharmacyId }` → status `transmitted`, network `accepted`.
   **Reported output:** `Rx <erxId> (draft) -> transmitted to pharmacy <pharmacyId>; status=transmitted, network=accepted`

**Kanban result.** unchanged (`claim_needs_scrub`). **Dashboard result.** no change.

### Step 12 — Claim submission (837)

**The event.** The claim is submitted to Medicare via the clearinghouse.

**Who acts & what they do.** In **EDI Submissions**, the biller submits an 837P batch containing the claim.

**Under the hood.** `POST /api/edi { claimIds:[claimId] }` → `batchId`, `submittedCount` (≥ 1).
**Reported output:** `claim <claimNumber> -> 837 batch <batchId> (submittedCount=1)`

**Kanban result.** card advances to **`ready_to_submit`**.
**Dashboard result.** **draft 5→4, ready_to_submit 0→1**; workflow-summary `{ ediQueue 0→1 }`.

### Step 13 — Medicare adjudication: contractual balance flagged

**The event.** *(Payer response.)* Medicare adjudicates; the billed amount above the Medicare-allowed rate
is a contractual balance that must be written off.

**Who acts & what they do.** *(Payer remittance)* — a remittance posts in **Remittance** and the flagged
balance lands on the worklist.

**Under the hood.** `POST /api/era { practiceId, payerId:"00000000-0000-0000-0000-000000000000", fileName:"dlp6-adj-<runId>.835", eraContent:"<835 with CAS*CO*50>", totalAmount:"0" }`; then `GET /api/denials?practiceId=<id>` to find the flagged balance for this claim → `denialId`.
**Reported output:** `claim <claimNumber> contractual balance flagged (CO-50) -> denial <denialId>`

**Kanban result.** card advances to **`denial_appeal`** (the balance-resolution lane).
**Dashboard result.** **denied 11→12, ready_to_submit 1→0**; workflow-summary `{ denials 10→11, ediQueue 1→0 }`; automation-activity `{ era.denials +1, erasProcessed +1 }`; workflow-events → `auto_era_denial`.

### Step 14 — Payment posts (Medicare pays the allowed amount)

**The event.** Medicare pays the allowed amount; the residual is the required contractual write-off.

**Who acts & what they do.** *(Payer payment)* — the paying remittance posts; the biller notes the balance
for write-off.

**Under the hood.**
1. `POST /api/denials/{denialId}/resolve { resolution:"partial", notes:"Medicare paid the allowed amount $150; $50 contractual balance to write off (…)" }`
2. `POST /api/era { practiceId, payerId:"00000000-0000-0000-0000-000000000000", fileName:"dlp6-pay-<runId>.835", eraContent:"<835 billed 200 / paid 150 / patientResp 0>", totalAmount:"150.00" }`; verify `GET /api/claims/{claimId}` → status `partial`, totalPaid 150.
   **Reported output:** `Medicare paid $150 of $200 -> claim <claimNumber> status=partial, totalPaid=150`

**Kanban result.** patient now on **`ready_to_submit`** (auto secondary/COB claim to the Medigap) **+
`patient_balance`**.
**Dashboard result.** claims **31→32**, **partial 5→6, ready 1→2**; workflow-summary `{ denials 11→10, ediQueue 0→1 }`; automation-activity `{ era.payments +1, erasProcessed +1, secondaryClaims +1 }`; workflow-events → `auto_era_payment`, `auto_secondary_claim`.

### Step 15 — Required contractual write-off → claim closed

**The event.** The un-collectable contractual balance ($200 billed − $150 Medicare-allowed) is written off,
closing the claim.

**Who acts & what they do.** In **Denials / Worklist**, the biller clicks **Write Off** on the residual.

**Under the hood.** `POST /api/denials/{denialId}/write-off {}` (real `denials.writeoff` RBAC op); verify
`GET /api/denials/{denialId}` → `status:"written_off"`.
**Reported output:** `denial <denialId> written off ($50 contractual residual) -> status=written_off; claim <claimNumber> closed (paid $150 + write-off $50 = $200)`

**Kanban result.** unchanged. **Dashboard result.** no change.

### Step 16 — Journey summary + teardown

- **16 summary** *(recap):* `DLP6 full RCM journey (prior auth + procedure + eRx) on Eleanor Whitfield — minimal registration → chart; coverage Medicare primary + supplement secondary; eligibility ACTIVE; prior auth approved; claim (CPT 20610 + 99213); eRx sent; financial close: paid $150 + write-off $50 = $200`.
- **teardown** *(harness):* `POST /api/staging/clear-dlp { dryRun:false, confirm:true, runId }` — sweeps the
  run's `dlp-<runId>@…` identities and cascades, returning the board to its baseline.

---

## Run summary (run `b4tiyxllr`, runId `d6px-ddaj46f9`, build 1621, 2026-07-02)

- **19 steps, 0 non-pass.** 8 steps moved a Dashboard surface; the patient walked **6 Kanban lanes**.
- **New capabilities exercised (vs DLP5):** minimal-then-deferred intake, **prior authorization create +
  approval**, an **in-office procedure (CPT 20610)** coded onto the claim, and an **eRx drafted + sent to
  the pharmacy** — plus the full financial close with a **required contractual write-off**.
- **Card walk:** `review_registration` → `patient_needs_schedule` → `visit_in_progress` →
  `ready_for_coding` → `claim_needs_scrub` → `ready_to_submit` → `denial_appeal` → `ready_to_submit` +
  `patient_balance` → (teardown clears).
- **Financial close:** claim created (CPT 20610 + 99213) → submitted (837) → Medicare payment **$150** →
  **required write-off $50** → **closed at $200**.

*Companion: `PracticeForceOneDLP5Walkthrough.md` (AI-capabilities journey), `PracticeForceOneDLPWalkthrough.md`
(DLP4 clinical base). The daily-operations reference lives in the app repo at
`jac2024/app/com/claimsprocessing/Workflow.md`.*
