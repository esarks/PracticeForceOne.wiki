# PracticeForceOne — DLPCF11 Walkthrough: Two Visits, Two Claims Submitted

**Last reviewed: 2026-07-24**

**What this is.** A detailed, teachable walk through **two revenue cycles for the same patient** — an initial visit and a scheduled 3-month follow-up — each run end to end from booking to **claim submission**, with both claims landing on the patient's chart. Persona: **Dennis Halloway**, 58, established, commercial **BlueCross PPO**, hypertension. See [DLPCF11 description](<PracticeForceOneDLPCF11Description.md>).

> **Verified:** live build **1774**, **2026-07-15 15:51 UTC**, against `https://claimsprocessing-api-jlf45pqlma-uc.a.run.app`. **26/26 steps PASS.** API round-trip verified; each step names its exact CF surface. Stops at claim submission (payer-payment out of scope by design).

## The arc
Register → coverage → Problem/Med list → **Visit 1** (book · check-in · eligibility · encounter · dx · sign · code · claim · **submit**) → **Follow-up booked** (new thread) → **Visit 2** (check-in · encounter · dx · sign · code · claim · **submit**) → **both claims on the chart**.

---

## Step 1 — Register the patient

**The event.** Dennis Halloway, 58, comes to Bay Area Cardiology to manage his blood pressure and is registered as an established patient.

**Who acts & where.** Front desk — **Patient ChartCF › Demographics**.

**Under the hood.** `POST /api/patients`

**Result.** ✅ PASS — HTTP 201, patient 836e23dd

---

## Step 2 — Record commercial coverage

**The event.** His BlueCross PPO card is entered so both of the visits ahead will bill and submit cleanly.

**Who acts & where.** Front desk — **Patient ChartCF › Insurance**.

**Under the hood.** `POST /api/patient-insurances`

**Result.** ✅ PASS — HTTP 201, active BlueCross PPO (payer attached)

---

## Step 3 — Build the chart Problem List + Med List (carry-forward)

**The event.** His hypertension and amlodipine are reconciled onto the chart. Because these are patient-level, they will pre-populate BOTH encounters — the follow-up starts with continuity, not a blank slate.

**Who acts & where.** Medical assistant — **Patient ChartCF · EncounterCF › Problems & Meds**.

**Under the hood.** `POST /api/patients/{id}/problems + /medications`

**Result.** ✅ PASS — problem HTTP 201, med HTTP 201

---

## Step 4 — Visit 1: book the appointment

**The event.** It is the day of the initial visit. A visit 1 office visit is booked with the provider for HTN management.

**Who acts & where.** Front desk — **SchedulingCF / AppointmentsCF**.

**Under the hood.** `POST /api/appointments`

**Result.** ✅ PASS — HTTP 201, appt 4f8386e5 on 2026-07-15 09:00

---

## Step 5 — Visit 1: check in (Ready for Rooming)

**The event.** Dennis arrives; the front desk reviews him and marks him Ready for Rooming.

**Who acts & where.** Front desk — **Check-InCF › Ready for Rooming**.

**Under the hood.** `PUT /api/appointments/{id} {status:checked_in}`

**Result.** ✅ PASS — HTTP 200, status→checked_in

---

## Step 6 — Visit 1: verify eligibility

**The event.** Coverage is verified active for today before service.

**Who acts & where.** Front desk — **EligibilityCF**.

**Under the hood.** `POST /api/eligibility/check`

**Result.** ✅ PASS — HTTP 201

---

## Step 7 — Visit 1: the provider opens the encounter

**The event.** the provider rooms Dennis and opens the encounter — the Problem List (HTN) and Med List (amlodipine) are already on the Problems & Meds page.

**Who acts & where.** Provider — **EncounterCF**.

**Under the hood.** `POST /api/encounters`

**Result.** ✅ PASS — HTTP 201, encounter 9782b541

---

## Step 8 — Visit 1: document vitals + note

**The event.** Vitals and the clinical note are documented (BP, assessment, plan).

**Who acts & where.** Provider — **EncounterCF › Intake/Vitals + Clinical Note**.

**Under the hood.** `PUT /api/encounters/{id}`

**Result.** ✅ PASS — HTTP 200

---

## Step 9 — Visit 1: code the visit diagnosis

**The event.** The visit diagnosis I10 is coded on the encounter — the supporting diagnosis the claim needs.

**Who acts & where.** Provider — **EncounterCF › Clinical Note › Diagnoses (ICD-10)**.

**Under the hood.** `POST /api/encounters/{id}/diagnoses`

**Result.** ✅ PASS — HTTP 200, I10 primary

---

## Step 10 — Visit 1: sign the note → charge review appears

**The event.** The provider signs; the note locks and a charge review drops into Ready For Coding.

**Who acts & where.** Provider — **EncounterCF › Sign → Kanban › Ready For Coding**.

**Under the hood.** `POST /api/encounters/{id}/sign`

**Result.** ✅ PASS — sign HTTP 200; charge review 3528d49d

---

## Step 11 — Visit 1: code the charges

**The event.** The coder enters CPT 99214 (established, moderate) at $190, pointed to the I10 diagnosis.

**Who acts & where.** Coder / biller — **Charge Review › Code Charges**.

**Under the hood.** `PUT /api/charge-review/{id}`

**Result.** ✅ PASS — 99214 @ $190 → dx pointer 1

---

## Step 12 — Visit 1: Approve & Create Claim

**The event.** Approving the charges creates the draft claim and moves the work to Ready to Submit.

**Who acts & where.** Coder / biller — **Charge Review › Approve & Create Claim**.

**Under the hood.** `POST /api/charge-review/{id}/approve`

**Result.** ✅ PASS — HTTP 200, claim 1ab8ab4b (CR-1784130714057)

---

## Step 13 — Visit 1: Submit Claim (clearinghouse)

**The event.** The clean claim (dx + priced line) passes the first-pass scrub and transmits to the clearinghouse as an EDI batch.

**Who acts & where.** Biller — **ClaimCF › Submit Claim**.

**Under the hood.** `POST /api/claims/{id}/submit`

**Result.** ✅ PASS — HTTP 200, ediStatus submitted, batch b1f0283f

---

## Step 14 — Schedule the follow-up (new thread)

**The event.** Before Dennis leaves, a 3-month follow-up is booked from his chart. On the board this opens a SECOND, distinct thread that coexists with his billing thread (the color-coded multi-thread cards).

**Who acts & where.** Front desk — **Patient ChartCF / Kanban → AppointmentsCF (Create Appointment)**.

**Under the hood.** `POST /api/appointments`

**Result.** ✅ PASS — HTTP 201, follow-up 54c2c657 on 2026-10-13

---

## Step 15 — Visit 2 (follow-up): book the appointment

**The event.** Three months later, Dennis returns for his recheck. A visit 2 (follow-up) office visit is booked with the provider for HTN management.

**Who acts & where.** Front desk — **SchedulingCF / AppointmentsCF**.

**Under the hood.** `POST /api/appointments`

**Result.** ✅ PASS — HTTP 201, appt 05293161 on 2026-10-13 09:00

---

## Step 16 — Visit 2 (follow-up): check in (Ready for Rooming)

**The event.** Dennis arrives; the front desk reviews him and marks him Ready for Rooming.

**Who acts & where.** Front desk — **Check-InCF › Ready for Rooming**.

**Under the hood.** `PUT /api/appointments/{id} {status:checked_in}`

**Result.** ✅ PASS — HTTP 200, status→checked_in

---

## Step 17 — Visit 2 (follow-up): verify eligibility

**The event.** Coverage is verified active for today before service.

**Who acts & where.** Front desk — **EligibilityCF**.

**Under the hood.** `POST /api/eligibility/check`

**Result.** ✅ PASS — HTTP 201

---

## Step 18 — Visit 2 (follow-up): the provider opens the encounter

**The event.** the provider rooms Dennis and opens the encounter — the Problem List (HTN) and Med List (amlodipine) are already on the Problems & Meds page.

**Who acts & where.** Provider — **EncounterCF**.

**Under the hood.** `POST /api/encounters`

**Result.** ✅ PASS — HTTP 201, encounter 356ead6f

---

## Step 19 — Visit 2 (follow-up): document vitals + note

**The event.** Vitals and the clinical note are documented (BP, assessment, plan).

**Who acts & where.** Provider — **EncounterCF › Intake/Vitals + Clinical Note**.

**Under the hood.** `PUT /api/encounters/{id}`

**Result.** ✅ PASS — HTTP 200

---

## Step 20 — Visit 2 (follow-up): code the visit diagnosis

**The event.** The visit diagnosis I10 is coded on the encounter — the supporting diagnosis the claim needs.

**Who acts & where.** Provider — **EncounterCF › Clinical Note › Diagnoses (ICD-10)**.

**Under the hood.** `POST /api/encounters/{id}/diagnoses`

**Result.** ✅ PASS — HTTP 200, I10 primary

---

## Step 21 — Visit 2 (follow-up): sign the note → charge review appears

**The event.** The provider signs; the note locks and a charge review drops into Ready For Coding.

**Who acts & where.** Provider — **EncounterCF › Sign → Kanban › Ready For Coding**.

**Under the hood.** `POST /api/encounters/{id}/sign`

**Result.** ✅ PASS — sign HTTP 200; charge review 6024efc5

---

## Step 22 — Visit 2 (follow-up): code the charges

**The event.** The coder enters CPT 99214 (established, moderate) at $190, pointed to the I10 diagnosis.

**Who acts & where.** Coder / biller — **Charge Review › Code Charges**.

**Under the hood.** `PUT /api/charge-review/{id}`

**Result.** ✅ PASS — 99214 @ $190 → dx pointer 1

---

## Step 23 — Visit 2 (follow-up): Approve & Create Claim

**The event.** Approving the charges creates the draft claim and moves the work to Ready to Submit.

**Who acts & where.** Coder / biller — **Charge Review › Approve & Create Claim**.

**Under the hood.** `POST /api/charge-review/{id}/approve`

**Result.** ✅ PASS — HTTP 200, claim dd3e6dad (CR-1784130715313)

---

## Step 24 — Visit 2 (follow-up): Submit Claim (clearinghouse)

**The event.** The clean claim (dx + priced line) passes the first-pass scrub and transmits to the clearinghouse as an EDI batch.

**Who acts & where.** Biller — **ClaimCF › Submit Claim**.

**Under the hood.** `POST /api/claims/{id}/submit`

**Result.** ✅ PASS — HTTP 200, ediStatus submitted, batch 1079e3a8

---

## Step 25 — Both claims are auditable on the chart

**The event.** From Dennis’s chart, the Claims tab shows BOTH submitted claims — the full billing footprint across his two visits, in one place.

**Who acts & where.** Any staff — **Patient ChartCF › Claims**.

**Under the hood.** `GET /api/claims?patientId={id}`

**Result.** ✅ PASS — 2/2 of this run’s claims present (chart lists 2): CR-1784130715313/submitted, CR-1784130714057/submitted

---

## Step 26 — Each claim retains its appointment (visit linkage)

**The event.** Each submitted claim still points back to the encounter it was coded from, so on the Kanban the billing card threads with its visit and keeps the appointment — a billing card is never an orphan.

**Who acts & where.** Biller / system — **Kanban billing card · claims API**.

**Under the hood.** `GET /api/claims → encounterId`

**Result.** ✅ PASS — 2/2 claims carry encounterId (visit link): CR-1784130715313→enc 356ead6f, CR-1784130714057→enc 9782b541

---

## Verification summary

| Metric | Value |
|---|---|
| Build | 1774 |
| When | 2026-07-15 15:51 UTC |
| Steps PASS | 26/26 |
| Patient | Dennis Halloway (836e23dd) |
| Claim 1 (Visit 1) | CR-1784130714057 |
| Claim 2 (Follow-up) | CR-1784130715313 |

_Persona uses a `dlp-` scoped email — removable via `POST /api/staging/clear-dlp`._

## Review Epilog — 2026-07-24

- Verified 26/26 on build 1774; live build is now **1943** (gate 251/251 GREEN). All step-by-step API results and CF surface names remain accurate.
- Platform framing: PracticeForceOne is a **configurable healthcare app platform** — SchedulingCF, EncounterCF, ClaimCF are definition-driven runtime screens.
- Both submitted claims (CR-1784130714057, CR-1784130715313) and the visit-linkage retention proof at step 26 are valid reference evidence.
- Re-runnable without a restage; each run mints a unique patient record.
