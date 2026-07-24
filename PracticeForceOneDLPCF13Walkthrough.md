# PracticeForceOne — DLPCF13 Walkthrough: The Comprehensive Clinic Day (Current-UI Day-in-the-Life)

**Last reviewed: 2026-07-24**

**What this is.** A complete, teachable walk through **one patient's entire journey** — from registration to a paid-ready claim — across the current Configurable-Forms UI. Every step names the **screen the user is on**, **what they click**, the **API under the hood**, and the **live result**. Persona: **Walter Kensington**, a new cardiology patient at **Bay Area Cardiology** seeing the provider.

> **Last verified end-to-end:** live build **1783**, **2026-07-16 14:56 UTC**, against `https://claimsprocessing-api-jlf45pqlma-uc.a.run.app`. **18/18 steps PASS.** Verified by API round-trip (headless UI capture is environment-blocked; each step still names its exact CF surface).

## The clinical-to-financial arc
Register → Problem/Med list → Coverage → Schedule → Check-In → Eligibility → Rooming → Encounter (vitals · note · diagnosis · Problem List · Meds · eRx) → **Sign** → Charge Coding → **Claim → Scrub → Submit (EDI)** → Checkout (payment + follow-up) → Chart claims history.

## Two surfaces, one product
- **Kanban** is the operational board — every patient thread is a card that advances lane to lane (a patient with parallel threads now shows **color-coded cards**, yellow/cyan, so staff can jump to the exact one).
- **The CF screens** (Check-In, Eligibility, Patient Chart, Encounter, Charge Review, Claim, Checkout) are where the work is done.

---

## Step 1 — Walter Kensington is registered as a new patient

**Who acts & where.** Front desk (or patient portal self-registration) — **Patient ChartCF · Demographics**.

**Under the hood.** `POST /api/patients`

**Result.** ✅ PASS — HTTP 201, patientId 4c0e043c

---

## Step 2 — The Problem List is built on the chart (and carries into every future encounter)

**Who acts & where.** Medical assistant / provider — **Patient ChartCF · Problems  +  EncounterCF · Problems & Meds › Problem List**.

**Under the hood.** `POST /api/patients/{id}/problems (×2)`

**Result.** ✅ PASS — 2/2 added; chart problem list now 2 active (E78.5, I10)

---

## Step 3 — The Medication List is reconciled onto the chart (also carries forward)

**Who acts & where.** Medical assistant / provider — **Patient ChartCF · Medications  +  EncounterCF · Problems & Meds › Current Medicines**.

**Under the hood.** `POST /api/patients/{id}/medications (×2)`

**Result.** ✅ PASS — 2/2 added; chart med list now 2

---

## Step 4 — Active insurance coverage is recorded (so the claim can go out clean)

**Who acts & where.** Front desk — **Patient ChartCF · Insurance**.

**Under the hood.** `POST /api/patient-insurances`

**Result.** ✅ PASS — HTTP 201, active BlueCross PPO w/ payer

---

## Step 5 — An appointment is booked with the provider

**Who acts & where.** Front desk — **SchedulingCF / AppointmentsCF (or Kanban › Patient Scheduled)**.

**Under the hood.** `POST /api/appointments`

**Result.** ✅ PASS — HTTP 201, appt 95dd3082, today 09:00

---

## Step 6 — The patient checks in — front desk marks Ready for Rooming

**Who acts & where.** Front desk — **Check-InCF › "Ready for Rooming"  (then returns to Kanban)**.

**Under the hood.** `PUT /api/appointments/{id} {status:checked_in}`

**Result.** ✅ PASS — HTTP 200, status→checked_in

---

## Step 7 — Insurance eligibility is verified for today’s visit

**Who acts & where.** Front desk — **EligibilityCF (Kanban "Insurance verified" chip when active)**.

**Under the hood.** `POST /api/eligibility/check`

**Result.** ✅ PASS — HTTP 201

---

## Step 8 — The nurse rooms the patient (Send to Room, room 3)

**Who acts & where.** Nurse / MA — **Kanban › Ready for Rooming › Send to Room**.

**Under the hood.** `PUT /api/appointments/{id} {status:rooming, roomNumber}`

**Result.** ✅ PASS — HTTP 200, in room 3

---

## Step 9 — the provider opens the encounter

**Who acts & where.** Provider — **EncounterCF**.

**Under the hood.** `POST /api/encounters`

**Result.** ✅ PASS — HTTP 201, encounter 2f6459a1

---

## Step 10 — Vitals + clinical note are documented

**Who acts & where.** Provider — **EncounterCF › Intake/Vitals + Clinical Note**.

**Under the hood.** `PUT /api/encounters/{id} (vitals, assessment, plan)`

**Result.** ✅ PASS — vitals HTTP 200, note HTTP 200

---

## Step 11 — A visit diagnosis is coded on the encounter (supports the claim line)

**Who acts & where.** Provider — **EncounterCF › Clinical Note › Diagnoses (ICD-10)**.

**Under the hood.** `POST /api/encounters/{id}/diagnoses`

**Result.** ✅ PASS — HTTP 200, I10 primary

---

## Step 12 — A new prescription is sent to Mock CVS Pharmacy #1001 and lands on the Medication List

**Who acts & where.** Provider — **EncounterCF › Order Medications (eRx) › Send Order to Pharmacy**.

**Under the hood.** `POST /api/erx/prescriptions (draft) → POST /api/erx/prescriptions/{id}/transmit`

**Result.** ✅ PASS — draft HTTP 201, transmit HTTP 200; med list now 3 incl eRx-sourced: metoprolol tartrate 25 MG Oral Tablet

---

## Step 13 — The provider signs the note — the encounter locks and a charge review appears

**Who acts & where.** Provider — **EncounterCF › Sign  →  Kanban › Ready For Coding**.

**Under the hood.** `POST /api/encounters/{id}/sign (signed note is immutable; amendments are addenda)`

**Result.** ✅ PASS — sign HTTP 200; charge review 783660ff in Ready For Coding

---

## Step 14 — The coder codes the visit (CPT 99214) — auto-priced from the fee schedule

**Who acts & where.** Coder / biller — **Charge Review › Code Charges**.

**Under the hood.** `PUT /api/charge-review/{id} (charge_master auto-prices when amount omitted)`

**Result.** ✅ PASS — HTTP 200, 99214 → dx pointer 1

---

## Step 15 — Approve & Create Claim — a draft claim is created and moves to Ready to Submit

**Who acts & where.** Coder / biller — **Charge Review › Approve & Create Claim (clear "Claim created" confirmation + re-approve guard)**.

**Under the hood.** `POST /api/charge-review/{id}/approve`

**Result.** ✅ PASS — HTTP 200, claim b79de3ca

---

## Step 16 — Submit Claim — clean-claim scrub passes (dx + priced line) and it transmits to the clearinghouse

**Who acts & where.** Biller — **ClaimCF › Submit Claim**.

**Under the hood.** `POST /api/claims/{id}/submit (first-pass scrub → EDI NewClaim)`

**Result.** ✅ PASS — HTTP 200, ediStatus submitted, batch bc3173ea

---

## Step 17 — The patient checks out — copay collected, visit completed, 3-month follow-up booked

**Who acts & where.** Front desk — **CheckoutCF › Complete Visit · Collect Payment · Submit Claim · Schedule Follow-Up**.

**Under the hood.** `PUT /api/appointments/{id} {completed} · POST /api/patient-payments · POST /api/appointments (follow-up)`

**Result.** ✅ PASS — complete HTTP 200, payment HTTP 201, follow-up HTTP 201

---

## Step 18 — The whole visit is auditable from the chart — every claim for this patient

**Who acts & where.** Any staff — **Patient ChartCF › Claims (new tab, patient-scoped history)**.

**Under the hood.** `GET /api/claims?patientId={id} (new server-side patient filter)`

**Result.** ✅ PASS — 1 claim(s) for Walter: CR-1784213816042/submitted

---

## Verification summary

| Metric | Value |
|---|---|
| Build | 1783 |
| When | 2026-07-16 14:56 UTC |
| Steps PASS | 18/18 |
| Persona | Walter Kensington (patient 4c0e043c) |
| Encounter | 2f6459a1 |
| Claim | b79de3ca |

_Cleanup: this run's persona uses a `dlp-` scoped email and is removable via `POST /api/staging/clear-dlp`._

## Review Epilog — 2026-07-24

- Verified 18/18 on build 1783; live build is now **1943** (gate 251/251 GREEN, CF-14 August demo path PASSES). All 18 step results and CF surface names remain accurate.
- This walkthrough IS the August demo spine — CF-14 runs this exact path (book→check-in→eligibility→chart→encounter→checkout+payment) on every deploy.
- Platform framing: PracticeForceOne is a **configurable healthcare app platform** — every screen here (SchedulingCF, Check-InCF, EligibilityCF, EncounterCF, CheckoutCF) is a definition executed by a runtime engine.
- Walter Kensington (patient 4c0e043c) is per-run fixture evidence; re-run `node bin/dlp-walkthrough.mjs` to generate fresh evidence against the current build.
