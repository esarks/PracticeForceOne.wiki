# PracticeForceOne — DLP6 Full-RCM Day-in-the-Life Walkthrough (Prior Auth + Procedure + eRx)

**Last reviewed: 2026-07-24**

**What this is.** A complete, teachable, step-by-step walk through **one patient's entire journey** through
PracticeForceOne for an **in-office procedure that requires a prior authorization** — from a deliberately
**minimal** portal registration, through scheduling, a **detailed check-in** where full coverage is
captured, insurance validation, a **prior authorization (created and approved)**, a comprehensive
encounter (diagnosis + procedure + coding), an **electronic prescription sent to the pharmacy**, and the
full financial cycle (**837 → payment → required contractual write-off → claim closed**). DLP6 is a
**distinct patient and clinical scenario from DLP5** (an AI-capabilities journey on a cardiology base) and
from DLP7 (the MR7/MR8 security journey).

The clinical-to-financial arc:

> minimal registration → email confirmation → chart creation → **schedule appointment** →
> **detailed check-in: Medicare A&B + Medigap supplement** → **eligibility validation** →
> **prior authorization: create → payer approval** → rooming & vitals → provider note & **diagnosis
> (M17.11)** → signature → **procedure coding (CPT 20610 + E/M 99213)** → claim → **eRx drafted + SENT** →
> **837 submission** → Medicare remittance (**payment $150**) → **required contractual write-off $50** →
> **closed at $200**.

For **every step** this manual gives you **six** teaching pieces:

1. **The event** — what is happening in the real world at this moment.
2. **What is being tested & why** — the business capability this step proves, the failure mode it protects
   against, and what a regression would look like in practice.
3. **Try it yourself** — a click-by-click UI path (screen → tab → button → field values) you can follow in
   the deployed app to do this step by hand.
4. **Under the hood** — the exact API call(s), request payload, and codes/dollar amounts.
5. **Pass / fail criteria** — what output proves the capability, and what output would expose a problem.
6. **Kanban / Dashboard** — the surface deltas observed live during the pinned run.

> **Last verified end-to-end:** runId **`d6px-nney1ozc`**, **2026-07-04**, **19/19 steps, 0 non-pass** on
> build **1650** (`d5b3ccbd6`), run through a **screenshot-capturing headless-browser harness** — the
> illustrated companion **`PracticeForceOneDLP6Walkthrough.docx`** (in this wiki repo) carries 39 live
> screenshots of that run: the Kanban board (Eleanor's card outlined red) plus the functional screen
> after every step. Previously verified 19/19 on build **1630** (`4c7316e26`) via the per-step verifier
> (same tooling as `bin\dlp7-verify.ps1`, journey `dlp6`). The claim went created → 837 → Medicare remittance (**payment
> $150**, contractual balance flagged) → **required write-off $50** → **closed at $200**; the **prior
> authorization was created and approved (CPT 20610 / M17.11)** and the **eRx was drafted and transmitted
> to the pharmacy**. **10 steps moved a Dashboard surface; the card walked 6 Kanban lanes.** DLP6 has also
> been re-verified 19/19 on a **freshly restaged database** in a prior pass, proving durability.

**Durability.** DLP6 is **fully self-provisioning and idempotent** — every run mints a unique `runId`
(`d6px-…`) and a portal email `dlp-<runId>@test.practiceforceone.local`, creates its **own** patient,
coverage, authorization, encounter, claim, and prescription, **resolves-or-seeds** its anchors (provider,
payers, and the eRx **pharmacy**, which the pharmacies endpoint auto-seeds), and tears itself down
(`DLP6-RESET` / teardown sweep the run's `dlp-<runId>@…` identities). So it runs green on a **freshly
deployed and freshly restaged** environment with no manual seeding, and every step **degrades gracefully**
on a gated/undeployed endpoint (reports, never a hard fail).

---

## Three ways to run DLP6

| How | What you do | What you get |
|---|---|---|
| **Automated** | From the claimsprocessing folder: `node tests\ui\verify-dlp-dashboard-kanban-per-step.mjs <baseUrl> <email> <password> dlp6` | Headless isolated Chrome drives all 19 steps and prints the per-step Dashboard+Kanban trace with a GATE PASS/FAIL verdict. Your own browser is never touched. |
| **From inside the app** | Log in as the harness admin → sidebar **Testing** → the **DLP6** journey group in the scenario catalog → run the chain top-to-bottom | Same 19 steps in *your* browser tab; per-step detail strings appear in the results panel and persist to run history. |
| **Manually, screen by screen** | Follow every **Try it yourself** block below | You personally play front desk, MA, provider, coder, and biller for one complete procedure visit. This is the mode this document is written for. |

**Prerequisites for manual mode.** An admin login on the staging deployment
(`https://claimsprocessing-api-jlf45pqlma-uc.a.run.app/ui/login.html`), plus two extra browser windows —
one on the **Kanban board**, one on the **Dashboard** — so you can watch the card and the counters move
after each step.

---

## How to read this: the two surfaces

- **The Kanban board** (`GET /api/workflow/board`) — one **card** per work-item that walks the **lanes**
  left-to-right as work progresses. The patient's card is `Whitfield-<runId>, Eleanor`.
- **The Dashboard** — the same model as widgets/counters; billing steps also move the RCM widgets (Revenue
  Cycle, A/R, Denials) and the **automation-activity** counters.

> **Reading the numbers.** Absolute Dashboard counts reflect the practice's accumulated volume (this ran
> against a busy staging practice — the board carried a 41-card baseline). What matters is the **movement**
> each step causes and the **Kanban lane walk**; those are stable run-to-run.

---

## The patient (persona)

| Field | Value |
|---|---|
| **Name** | Eleanor Whitfield (`Whitfield-<runId>`) |
| **Sex / DOB** | Female / 08/22/1955 (Medicare-age) |
| **Phone** | (727) 555-0142 |
| **Portal account** | `dlp-<runId>@test.practiceforceone.local` / `Dlp6Rx#2026` |
| **Primary insurance** | **Medicare Part A & B**, subscriber `2EG4TE7QK<rr>`, group `MCRAB` (captured at check-in) |
| **Secondary insurance** | **AARP Medicare Supplement Plan G** (Medigap), subscriber `MSUP<RUNID>`, group `MEDIGAP` (captured at check-in) |
| **Reason for visit** | Right knee osteoarthritis — evaluation for injection |
| **Provider** | **Dr. Chen** |
| **Diagnosis** | Unilateral primary osteoarthritis, right knee — **M17.11** |
| **Procedure / E&M** | Knee injection **CPT 20610** ($200, mod **RT**) + office visit **CPT 99213** ($120, mod **25**) |
| **Prior authorization** | CPT 20610 / M17.11, 1 unit, approved as `PA6<RUNID>` |
| **Prescription** | **Meloxicam 15 mg** (RxNorm 858777) — 1 tab PO daily with food, #30, 2 refills — **transmitted** |
| **Financial close** | 835 billed **$200** → Medicare paid **$150** → contractual write-off **$50** → **$0 balance** |

> DLP6 deliberately captures **almost nothing** about coverage/history at registration — that detail is
> gathered at the **detailed check-in**, modeling a real front-desk flow. That is the pedagogical contrast
> with DLP5, whose patient self-reports everything up front.

---

## Setup (harness — not operator steps)

### S0. `uat-dlp6-reset` / `uat-dlp6-00` — fresh slate + resolve anchors *(harness)*

- **The event.** The harness wipes any previous DLP run, mints this run's identity, and pins the anchors
  the journey needs.
- **What is being tested & why.** Repeatability. Every identity this journey touches is minted fresh
  (`runId`, portal email) or resolved live (provider, payers) — so the journey can run on a **freshly
  restaged database** with zero manual seeding. A failure here means the environment lost one of its
  anchors (e.g. Dr. Chen or the Medicare payer master row), which would break real onboarding too.
- **Under the hood.** `POST /api/staging/clear-dlp { dryRun:false, confirm:true, runId }`; then resolve
  **Dr. Chen** via `GET /api/providers?practiceId=<id>` and the **Medicare** + **supplement** payers via
  `GET /api/payers-master`. Mints `runId` (this run: `d6px-008ehx5b`) and
  `email = dlp-<runId>@test.practiceforceone.local`.
- **Pass / fail.** Passes when all anchors resolve; fails loudly if the provider or a payer can't be found.
- **Kanban / Dashboard.** No patient; no change. (Board baseline this run: 41 cards.)

---

## Phase A — Minimal intake

### Step 1 — Patient self-registers (MINIMAL)

- **The event.** Eleanor, due for a knee evaluation, registers online in under a minute — just enough to
  create an account and request an appointment.
- **What is being tested & why.** The **minimal-intake path**: registration must succeed with only
  identity + contact (no insurance, no history, no meds). Failure mode: over-eager required-field
  validation quietly raising the bar for patients — every extra required field costs real registrations.
  This also re-proves the email-confirmation loop on every build.
- **Try it yourself.**
  1. Open the **patient portal** login page; in the **Clinic** dropdown pick the staging practice.
  2. Click **"Start New Patient Intake."**
  3. Fill *only*: First `Eleanor`, Last `Whitfield-test`, DOB `08/22/1955`, sex `Female`, phone
     `(727) 555-0142`, an email you control, a password. Check **"I need an appointment"**, reason
     `Right knee osteoarthritis — evaluation for injection`. Leave the insurance, history, and medication
     sections **empty** — that is the test.
  4. Click **"Send New Patient Intake"** and enter the emailed 6-digit code on the confirm screen.
- **Under the hood.**
  1. `POST /api/portal/auth/register`
     ```json
     { "email":"dlp-<runId>@test.practiceforceone.local", "password":"Dlp6Rx#2026",
       "firstName":"Eleanor", "lastName":"Whitfield-<runId>", "dateOfBirth":"1955-08-22",
       "gender":"female", "phone":"7275550142",
       "intakeType":"new_patient", "clinicIdentifier":"<practiceId>", "clinicId":"<practiceId>", "practiceId":"<practiceId>",
       "needsAppointment":true, "appointmentReason":"Right knee osteoarthritis — evaluation for injection" }
     ```
  2. `POST /api/portal/auth/confirm-email { "email":"<email>", "code":"<verificationCode>" }`

     Creates a **portal user** + minimal registration packet; **no chart yet**. No coverage/history is
     captured — deferred to check-in.
- **Pass / fail.** **Pass:** portal user id + verification code returned; confirm succeeds. **Fail:** any
  4xx on the minimal payload (a new required field crept in), or no verification code issued.
- **Kanban.** Card **`Whitfield-<runId>, Eleanor`** appears in **`review_registration`** (board 41→42).
  **Dashboard.** portal-users **2→3** (pending **0→1**), **pending_review 0→1**.

### Step 2 — Staff review → create the chart

- **The event.** Front desk admits Eleanor as a patient.
- **What is being tested & why.** The registration-to-chart handoff on a **sparse** packet. The stage-4
  intake mapper has to cope with a registration that contains almost nothing — a mapper regression that
  assumed the rich DLP5-style packet would throw here. Failure mode: minimal registrations stuck forever
  in the review queue.
- **Try it yourself.** Sidebar → **Portal Users**. Eleanor's registration shows **pending** with a notably
  thin packet. Open it and click **"Create Patient / Chart."** The row flips to **active** with a linked
  chart.
- **Under the hood.** `PUT /api/admin/portal-users/{portalUserId}/create-patient { "status":"active" }`
  (retried on transient read-after-write lag) → creates the `patients` row + links it to the portal user.
- **Pass / fail.** **Pass:** a `patientId` is returned/recoverable. **Fail:** no patient id after retries.
- **Kanban.** Card advances to **`patient_needs_schedule`**. **Dashboard.** portal-users pending **1→0**,
  **active 2→3, pending_review 1→0**.

---

## Phase B — Schedule, detailed check-in & validate

### Step 3 — Schedule the appointment

- **The event.** Front desk books Eleanor with Dr. Chen for the knee evaluation.
- **What is being tested & why.** Booking against a busy provider calendar. The step deliberately
  tolerates **409 PROVIDER_DOUBLE_BOOKED** by cycling hours — proving the double-book guard works *and*
  that a booking can still be found. Failure mode: the guard rejecting everything (unbookable calendar) or
  rejecting nothing (double-booked providers).
- **Try it yourself.** Open **Scheduling**, pick **Dr. Chen**, book an **Office Visit** slot (9:00–9:30 or
  the next free slot), reason `Right knee osteoarthritis — evaluation for injection`. If you pick an
  occupied slot the app refuses — pick the next hour; that refusal is the double-book guard doing its job.
- **Under the hood.** `POST /api/appointments { practiceId, patientId, providerId,
  startAt:"<ymd>T<hh>:00:00", endAt:"<ymd>T<hh>:30:00", status:"scheduled",
  appointmentTypeName:"Office Visit", visitReason:"Right knee osteoarthritis — evaluation for injection" }`
  (cycles hours 08:00–16:00 on a 409) → `appointmentId`.
- **Pass / fail.** **Pass:** an appointment id lands on some hour. **Fail:** every hour 409s.
- **Kanban.** Card stays **`patient_needs_schedule`** (held through check-in + authorization).
  **Dashboard.** No counter change.

### Step 4 — Detailed check-in: capture Medicare A&B + supplement

- **The event.** Eleanor arrives; the front desk collects the **full coverage** deferred at registration.
- **What is being tested & why.** **Point-of-care coverage capture** — the deferred-intake model only works
  if check-in can turn a coverage-less chart into a fully-insured one in two screens. Also proves
  **dual-coverage** (primary + Medigap secondary) storage, which Step 14's automatic **COB/secondary
  claim** depends on: if the secondary policy doesn't exist here, no secondary claim can auto-queue later.
- **Try it yourself.**
  1. On the schedule, set Eleanor's appointment **Arrived**, then **Checked-in**.
  2. **Patients** → Eleanor → **Insurance** tab → **Add Insurance**: payer **Medicare**, priority
     **Primary**, plan name `Medicare A & B`, plan type `Medicare`, subscriber ID `2EG4TE7QK-test`, group
     `MCRAB` → **Save**.
  3. **Add Insurance** again: payer the **supplement** payer, priority **Secondary**, plan name
     `AARP Medicare Supplement Plan G`, plan type `Medigap`, subscriber `MSUP-test`, group `MEDIGAP` →
     **Save**. Two policies now show on the tab, ranked primary/secondary.
- **Under the hood.**
  1. `PUT /api/appointments/{id} { "status":"arrived" }` → `{ "status":"checked_in" }`
  2. `POST /api/patient-insurances { patientId, payerId:<medicarePayerId>, priority:"primary",
     planName:"Medicare A & B", planType:"Medicare", subscriberId:"2EG4TE7QK<rr>", groupNumber:"MCRAB" }`
     → **201**, `primaryInsuranceId`
  3. `POST /api/patient-insurances { patientId, payerId:<supplementalPayerId>, priority:"secondary",
     planName:"AARP Medicare Supplement Plan G", planType:"Medigap", subscriberId:"MSUP<RUNID>",
     groupNumber:"MEDIGAP" }` → `secondaryInsuranceId`
- **Pass / fail.** **Pass:** both creates return **201** with ids. **Fail:** either policy rejected — the
  claim would later go out uninsured or the COB step would silently not fire.
- **Kanban.** Stays **`patient_needs_schedule`**. **Dashboard.** workflow-events →
  `appointment.status_changed` ×2.

### Step 5 — Validate insurance coverage (eligibility)

- **The event.** Confirm Medicare is active before the procedure.
- **What is being tested & why.** The eligibility pipeline (policy → `eligibility_checks` row). Skipping
  this in real life is how practices deliver a $200 procedure to inactive coverage; the step keeps the
  check wired so the workflow can rely on it.
- **Try it yourself.** **Patients** → Eleanor → **Insurance** tab → click the per-policy **Verify
  Insurance** button on the Medicare policy (or use the **Verify Insurance** screen). The button reports
  **✓ Verified**.
- **Under the hood.** `POST /api/eligibility/check { patientId, patientInsuranceId:<primaryInsuranceId>,
  serviceType:"30", copay:"0.00", coverageActive:true }` → `eligibilityCheckId` (Medicare ACTIVE).
- **Pass / fail.** **Pass:** a check id returns, coverage active.
- **Kanban / Dashboard.** No change.

---

## Phase C — Prior authorization

### Step 6 — Create the required prior authorization

- **The event.** The knee injection requires payer pre-approval; staff submit a prior authorization.
- **What is being tested & why.** The **authorizations domain** end-to-end: a procedure-class prior auth
  carrying real CPT/ICD codes, units, and a date window. Failure mode: a practice performs the procedure
  without an auth on file and eats a guaranteed denial — the software's job is to make the auth a
  first-class, trackable object *before* the visit.
- **Try it yourself.** Open **Authorizations** → **New**: patient Eleanor, payer **Medicare**, type
  **Prior Auth**, service type **procedure**, CPT `20610`, diagnosis `M17.11`, requested units `1`, start
  today, end +90 days, notes `Prior auth: right knee (M17.11) therapeutic injection, CPT 20610` →
  **Save**. It lists with status **pending**.
- **Under the hood.** `POST /api/authorizations?practiceId=<id>` *(reads snake_case)*:
  ```json
  { "patient_id":"<id>", "practice_id":"<id>", "payer_id":"<medicarePayerId>",
    "auth_type":"prior_auth", "service_type":"procedure", "requested_units":1, "status":"pending",
    "cpt_codes":["20610"], "diagnosis_codes":["M17.11"], "start_date":"<today>", "end_date":"<+90d>",
    "notes":"Prior auth: right knee (M17.11) therapeutic injection, CPT 20610 (…)" }
  ```
  → **201**, `authId` (status `pending`).
- **Pass / fail.** **Pass:** 201 with an auth id in `pending`. **Fail:** the write rejected or the codes
  not persisted.
- **Kanban / Dashboard.** No change.

### Step 7 — Payer approves the authorization

- **The event.** *(Payer response.)* The prior auth is approved with an authorization number.
- **What is being tested & why.** The auth **status lifecycle** (`pending → approved`) plus persistence of
  the payer's `authorization_number` — the number that must ride on the eventual claim. The step
  **reads the auth back** after the update rather than trusting the PUT's reply. Failure mode: an approval
  that doesn't stick, discovered months later as a "no auth on file" denial.
- **Try it yourself.** **Authorizations** → open Eleanor's pending auth → edit: status **Approved**,
  approved units `1`, authorization number `PA6-TEST` → **Save**. Reopen it and confirm the status reads
  **approved** with the number intact — the read-back is the test.
- **Under the hood.** `PUT /api/authorizations/{authId} { "status":"approved", "approved_units":1,
  "authorization_number":"PA6<RUNID>" }`; verify `GET /api/authorizations/{authId}` →
  `status:"approved"`.
- **Pass / fail.** **Pass:** the read-back shows `approved`. **Fail:** status still `pending` on read-back
  (swallowed update).
- **Kanban / Dashboard.** No change.

---

## Phase D — Comprehensive encounter & coding

### Step 8 — Rooming / vitals + open the encounter

- **The event.** The MA rooms Eleanor and opens the visit.
- **What is being tested & why.** The appointment→encounter plumbing plus the vitals write — the clinical
  spine that Steps 9–10 (sign → coding) build on.
- **Try it yourself.** Set the appointment to **Rooming**; open the **Encounter** for the visit; in the
  **Vitals** panel record BP **138/82**, HR **74**, temp **98.4**, weight **165**, height **64**; the
  appointment moves to **In Progress**.
- **Under the hood.**
  1. `PUT /api/appointments/{id} { "status":"rooming_in_progress" }`
  2. `POST /api/encounters { practiceId, patientId, providerId, appointmentId, encounterDate,
     encounterType:"office_visit", chiefComplaint:"Right knee pain — osteoarthritis, for injection" }`
     → `encounterId`
  3. `PUT /api/appointments/{id} { encounterId }`
  4. `POST /api/encounters/{id}/vitals { bloodPressureSystolic:138, bloodPressureDiastolic:82,
     heartRate:74, temperature:98.4, weight:165, height:64 }`
  5. `PUT /api/appointments/{id} { "status":"in_progress" }`
- **Pass / fail.** **Pass:** encounter id returned, vitals stored.
- **Kanban.** **`visit_in_progress`** card appears (board 42→43; Eleanor now on `patient_needs_schedule`
  + `visit_in_progress`). **Dashboard.** workflow-events → `appointment.status_changed` ×3.

### Step 9 — Comprehensive note + diagnosis + sign

- **The event.** Dr. Chen performs the injection, documents the visit, records the diagnosis, and signs.
- **What is being tested & why.** The full documentation path — note, **coded diagnosis (M17.11)**, and
  the **sign** action that atomically releases the visit to billing (the same all-or-nothing sign contract
  DLP7 probes adversarially; here it's exercised on the happy path). Failure mode: a signed note with no
  charge-review item = silent unbilled procedure.
- **Try it yourself.** In the encounter: write S `Right knee pain, worse with stairs`, O
  `Moderate effusion right knee; injection performed`, A `Unilateral primary OA, right knee (M17.11)`, P
  `Kenalog injection today; follow-up 6 weeks`. In **Diagnoses** add **M17.11** (primary). Mark **Ready to
  Sign**, then click **Sign**. Confirm a new item exists in **Charge Review** for this visit.
- **Under the hood.**
  1. `PUT /api/encounters/{id}/note { subjective, objective, assessment, plan, noteText }` (OA + injection
     performed).
  2. `POST /api/encounters/{id}/diagnoses { "code":"M17.11", "description":"Unilateral primary
     osteoarthritis, right knee", "primary":true }`
  3. `PUT /api/encounters/{id} { "status":"ready_to_sign" }` → `POST /api/encounters/{id}/sign {}`
     (retried on 503) → `chargeReviewId`.
- **Pass / fail.** **Pass:** sign returns a `chargeReviewId`. **Fail:** sign 2xx with no charge-review id.
- **Kanban.** Card advances to **`ready_for_coding`**. **Dashboard.** No change.

### Step 10 — Procedure coding → billable claim

- **The event.** The coder posts the **procedure** and the E/M onto the charge and approves it into a
  claim.
- **What is being tested & why.** **Multi-line procedure coding with modifiers** — the thing that makes
  DLP6 a *procedure* journey: CPT **20610** with laterality modifier **RT**, plus the same-day E/M
  **99213** with modifier **25** (significant, separately identifiable E/M on a procedure day — omit it
  and payers bundle-deny the visit). Both lines point at diagnosis #1 (M17.11). Failure mode: modifiers or
  diagnosis pointers dropped between charge review and the claim — a guaranteed downstream denial.
- **Try it yourself.** Open **Charge Review**; Eleanor's visit is waiting. Set two charge lines — line 1:
  CPT `20610`, units 1, `$200.00`, dx pointer `1`, modifier `RT`; line 2: CPT `99213`, units 1, `$120.00`,
  dx pointer `1`, modifier `25`. Click **Approve** — the app reports the new claim number. Open the claim
  and confirm both lines carry their modifiers.
- **Under the hood.**
  1. `PUT /api/charge-review/{chargeReviewId} { "charges":[
     {"procedureCode":"20610","units":1,"chargeAmount":"200.00","diagnosisPointers":"1","modifiers":["RT"]},
     {"procedureCode":"99213","units":1,"chargeAmount":"120.00","diagnosisPointers":"1","modifiers":["25"]} ] }`
  2. `POST /api/charge-review/{chargeReviewId}/approve {}` → `claimId`, `claimNumber`.
- **Pass / fail.** **Pass:** approve returns claim id + number with both CPT lines. **Fail:** approve
  rejected, or lines/modifiers missing on the claim.
- **Kanban.** Card advances to **`claim_needs_scrub`**. **Dashboard.** claims **32→33**, **draft 4→5**.

---

## Phase E — eRx, submission & financial close

### Step 11 — eRx: draft + SEND to the pharmacy

- **The event.** Dr. Chen prescribes an anti-inflammatory and transmits it electronically.
- **What is being tested & why.** The **electronic prescribing pipeline** end-to-end: pharmacy directory
  (which **auto-seeds** its mock entries if the environment is fresh — part of DLP6's durability), a
  structured draft with a real **RxNorm code**, and the **transmit** hop with a network acknowledgment.
  Failure mode: a prescription that looks sent in the UI but never reached the network — the patient
  arrives at the pharmacy and nothing is waiting. That's why the pass condition is the **post-transmit
  status pair** (`transmitted` + network `accepted`), not the button click.
- **Try it yourself.** In the encounter's **Order Medications (eRx)** panel: search `Meloxicam 15 mg
  tablet`, sig `Take 1 tablet by mouth once daily with food`, quantity `30`, refills `2`, days supply
  `30`; pick the mock pharmacy; click **"Add to Order"** then **"Send Order to Pharmacy."** The order's
  status chip flips to **transmitted / accepted**.
- **Under the hood.**
  1. `GET /api/erx/pharmacies?practiceId=<id>&q=mock` — resolves-or-**auto-seeds** the mock pharmacies →
     `pharmacyId`.
  2. `POST /api/erx/prescriptions { "draft":true, practiceId, patientId,
     "medicationName":"Meloxicam 15 mg tablet", "rxnormCode":"858777",
     "sigText":"Take 1 tablet by mouth once daily with food", "quantity":"30", "refills":2,
     "daysSupply":30, pharmacyId }` → `erxId` (status `draft`).
  3. `POST /api/erx/prescriptions/{erxId}/transmit { pharmacyId }` → status `transmitted`, network
     `accepted`.
- **Pass / fail.** **Pass:** post-transmit read shows `transmitted` + network `accepted`. **Fail:**
  transmit 2xx but status stuck in `draft` (the "phantom send").
- **Kanban.** Unchanged (`claim_needs_scrub`). **Dashboard.** No change.

### Step 12 — Claim submission (837)

- **The event.** The claim is submitted to Medicare via the clearinghouse.
- **What is being tested & why.** 837P batch generation from a multi-line procedure claim. The
  `submittedCount` in the reply is the check — a batch that comes back with count 0 means the claim was
  silently excluded (scrub failure, missing subscriber, etc.).
- **Try it yourself.** Open **EDI Submissions**, select Eleanor's claim, submit an 837P batch. Note the
  batch id and **submitted count = 1**.
- **Under the hood.** `POST /api/edi { "claimIds":["<claimId>"] }` → `batchId`, `submittedCount` (≥ 1).
- **Pass / fail.** **Pass:** `submittedCount ≥ 1`. **Fail:** 2xx with count 0.
- **Kanban.** Card advances to **`ready_to_submit`**. **Dashboard.** **draft 5→4, ready_to_submit 0→1**;
  workflow-summary `{ ediQueue 1→2 }`.

### Step 13 — Medicare adjudication: contractual balance flagged

- **The event.** *(Payer response.)* Medicare adjudicates; the billed amount above the Medicare-allowed
  rate is a **contractual balance** that must be written off — you cannot balance-bill the patient for it.
- **What is being tested & why.** The **835 auto-posting pipeline for adjustments**: a remittance carrying
  `CAS*CO*50` must automatically create a **denial/worklist item** attached to the right claim, with no
  human re-keying. This is the workload-critical automation — practices receive hundreds of these; if
  auto-posting misses one, the balance silently ages in A/R. Note the teaching distinction vs **DLP5**:
  there CO-50 was a *medical-necessity denial* to be **appealed**; here it is a *contractual adjustment*
  to be **written off** — same CARC code, opposite correct responses, and the workflow supports both.
- **Try it yourself.** In **Remittance**, import/post the adjustment 835 for Eleanor's claim (the mock
  file carries `CAS*CO*50`). Then open **Denials** — an item for her claim is now on the worklist without
  you creating it.
- **Under the hood.** `POST /api/era { practiceId, payerId:"00000000-0000-0000-0000-000000000000",
  fileName:"dlp6-adj-<runId>.835", eraContent:"<835 with CAS*CO*50>", totalAmount:"0" }`; then
  `GET /api/denials?practiceId=<id>` → match `claim_id` → `denialId`.
- **Pass / fail.** **Pass:** a denial row for this exact claim id appears after posting. **Fail:** the 835
  posts but no worklist item is created (auto-posting regression).
- **Kanban.** Card advances to **`denial_appeal`** (balance-resolution lane). **Dashboard.** **denied
  11→12, ready_to_submit 1→0**; workflow-summary `{ denials 10→11, ediQueue 2→1 }`; automation-activity
  `{ era.denials 17→18, erasProcessed 2→3 }`; workflow-events → `auto_era_denial`.

### Step 14 — Payment posts (Medicare pays the allowed amount)

- **The event.** Medicare pays the **allowed amount ($150)**; the $50 residual is the required contractual
  write-off. Because Eleanor has a Medigap policy on file, the system also auto-queues the
  **secondary/COB claim**.
- **What is being tested & why.** Two automations at once: (1) the **paying 835** must post the $150
  against the claim and flip it to `partial` — verified by an independent **read-back of the claim**, not
  the POST's reply (the same money-path honesty discipline DLP7 asserts); (2) the **auto-secondary**
  trigger — a payment on a claim whose patient holds a secondary policy must enqueue a COB claim with no
  human action. Failure mode for (2): every Medigap patient's secondary revenue silently never billed.
- **Try it yourself.**
  1. **Denials** → open Eleanor's item → **Resolve** as `partial` ("Medicare paid the allowed amount $150;
     $50 contractual balance to write off").
  2. **Remittance** → post the paying 835 (**billed $200 / paid $150 / patient responsibility $0**).
  3. Open the claim: status **partial**, **total paid $150.00** — read the number off the claim itself.
  4. Check the claims list: a **new secondary claim** to the Medigap payer appeared on its own
     (automation-activity's `secondaryClaims` counter ticked).
- **Under the hood.**
  1. `POST /api/denials/{denialId}/resolve { "resolution":"partial", "notes":"Medicare paid the allowed
     amount $150; $50 contractual balance to write off (…)" }`
  2. `POST /api/era { practiceId, payerId:"00000000-0000-0000-0000-000000000000",
     fileName:"dlp6-pay-<runId>.835", eraContent:"<835 billed 200 / paid 150 / patientResp 0>",
     totalAmount:"150.00" }`; verify `GET /api/claims/{claimId}` → status `partial`, totalPaid **150**.
- **Pass / fail.** **Pass:** claim read-back shows `partial` / totalPaid **150**; a secondary claim
  auto-queued. **Fail:** totalPaid ≠ 150 on read-back (swallowed money write) or no secondary claim.
- **Kanban.** Still **`denial_appeal`** at this instant (the balance item is open); the lane advances at
  Step 15. **Dashboard.** claims **33→34** (the auto-secondary), **denied 12→11, partial 6→7, ready
  2→3**; workflow-summary `{ denials 11→10, ediQueue 1→2 }`; automation-activity `{ era.payments 17→18,
  erasProcessed 3→4, secondaryClaims 12→13 }`; workflow-events → `auto_era_payment`,
  `auto_secondary_claim`.

### Step 15 — Required contractual write-off → claim closed

- **The event.** The un-collectable contractual balance (**$200 billed − $150 Medicare-allowed = $50**) is
  written off, closing the claim.
- **What is being tested & why.** The **write-off operation** as a real, RBAC-gated money action
  (`denials.writeoff` — the same permission DLP7's matrix covers) with a durable status flip. The step
  reads the denial back to confirm `written_off`. Failure mode: a write-off that doesn't persist leaves
  phantom A/R that ages forever; one that *anyone* can perform is a fraud vector — hence the permission
  gate.
- **Try it yourself.** **Denials** (or the `patient_balance` card) → Eleanor's item → **Write Off** on the
  $50 residual. Reopen the item: status **written_off**. The claim's money now reconciles: **$150 paid +
  $50 write-off = $200 billed, $0 balance.**
- **Under the hood.** `POST /api/denials/{denialId}/write-off {}`; verify `GET /api/denials/{denialId}` →
  `status:"written_off"`.
- **Pass / fail.** **Pass:** read-back shows `written_off`. **Fail:** any other status.
- **Kanban.** Eleanor now on **`ready_to_submit`** (the auto-secondary claim) **+ `patient_balance`**
  (board 43→44). **Dashboard.** automation-activity counter roll (`erasProcessed` window reset) — no RCM
  movement; the money settled in Step 14.

### Step 16 / teardown — summary + cleanup

- **16 summary** *(recap):* `DLP6 full RCM journey (prior auth + procedure + eRx) on Eleanor Whitfield —
  minimal registration → chart; coverage Medicare primary + supplement secondary; eligibility ACTIVE;
  prior auth approved; claim (CPT 20610 + 99213); eRx sent; financial close: paid $150 + write-off $50 =
  $200`.
- **teardown** *(harness):* `POST /api/staging/clear-dlp { dryRun:false, confirm:true, runId }` — sweeps
  the run's `dlp-<runId>@…` identities and cascades, returning the board to its 41-card baseline
  (this run: claims 34→32, partial 7→6, ready 3→2, ediQueue 2→1, denials 12→11, portal-users 3→2).

---

## Run summary (runId `d6px-008ehx5b`, build 1630 `4c7316e26`, 2026-07-03)

- **19 steps, 0 non-pass.** 10 steps moved a Dashboard surface; 16 steps showed a Kanban card; the patient
  walked **6 lanes**. Previously also re-verified 19/19 on a freshly restaged database (durability).
- **New capabilities exercised (vs DLP5):** minimal-then-deferred intake, **prior authorization create +
  approval**, an **in-office procedure (CPT 20610 + modifiers RT/25)** coded onto the claim, and an **eRx
  drafted + sent to the pharmacy** — plus the full financial close with a **required contractual
  write-off** (contrast: DLP5 fights its CO-50 with an appeal; DLP6's CO-50 is contractual and must be
  written off).
- **Card walk (6 lanes):** `review_registration` → `patient_needs_schedule` → `visit_in_progress` →
  `ready_for_coding` → `claim_needs_scrub` → `ready_to_submit` → (`denial_appeal` detour) →
  `ready_to_submit` + `patient_balance` → (teardown clears).
- **Financial close:** claim created (CPT 20610 $200 + 99213 $120) → submitted (837) → Medicare payment
  **$150** → **required write-off $50** → **closed at $200** — with the **secondary/COB claim to the
  Medigap auto-queued** by the payment.

*Companion: `PracticeForceOneDLP7Walkthrough.md` (MR7/MR8 security & data-integrity journey),
`PracticeForceOneDLP5Walkthrough.md` (AI-capabilities journey), `PracticeForceOneDLPCF13Walkthrough.md`
(DLP4 clinical base). The daily-operations reference lives in the app repo at
`jac2024/app/com/claimsprocessing/Workflow.md`.*

## Review Epilog — 2026-07-24

- Last verified 19/19 on build 1650; live build is now **1943** (gate 251/251 GREEN). All 19 steps and API patterns remain accurate; re-certify on demand with `journey dlp6`.
- Platform framing updated: PracticeForceOne is a **configurable healthcare app platform** (not an EHR) — runtime engines execute definitions.
- MR status: MR2–MR7 DELIVERED; MR8/MR9/MR10 active. Prior auth, procedure coding, and eRx patterns are unchanged.
- PATIENT-DAY e2e 4/4 PASS confirmed on build 1936+; the August demo path (Schedule→Check-In→Eligibility→Chart→Encounter→Checkout) is verified GREEN.
