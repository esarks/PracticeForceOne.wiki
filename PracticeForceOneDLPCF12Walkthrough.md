# PracticeForceOne — DLPCF12 Walkthrough: The Front Desk's Day (Check-In → Check-Out)

**Last reviewed: 2026-07-24**

**What this is.** One established patient — **Wanda Front**, 46, commercial **BlueCross PPO** — walked through a full clinic day with the **Check-In (Check-InCF)** and **Check-Out (CheckoutCF)** steps broken out in detail, so you can see exactly how those two UIs are used. See [DLPCF12 description](<PracticeForceOneDLPCF12Description.md>) and the flow reference [CheckInOut](</ui/CheckInOut.html>).

> **Verified:** live build **1779**, **2026-07-16 01:55 UTC**, against `https://claimsprocessing-api-jlf45pqlma-uc.a.run.app`. **16/16 steps PASS.** Each step names its exact CF surface; the Check-In and Check-Out steps are called out in CAPS.

## The arc
Book → **CHECK-IN (Check-InCF: arrive · verify eligibility · Ready for Rooming)** → Send to Room → Encounter (dx · sign) → Code → Claim → **CHECK-OUT (CheckoutCF: Complete Visit · Collect copay · Submit Claim · Schedule Follow-Up)** → visit closed.

---

## Step 1 — The patient

**The event.** Wanda Front, 46, an established patient with a commercial BlueCross PPO, comes in for a same-day visit.

**Who acts & where.** — — **Patient ChartCF**.

**Under the hood.** `POST /api/patients`

**Result.** ✅ PASS — patient 17b68ea7

---

## Step 2 — Coverage on file

**The event.** Her commercial PPO is on the chart, so eligibility will return a copay to collect at checkout.

**Who acts & where.** Front desk — **Patient ChartCF › Insurance**.

**Under the hood.** `POST /api/patient-insurances`

**Result.** ✅ PASS — HTTP 201, active PPO

---

## Step 3 — Book the appointment

**The event.** A same-day hypertension recheck is booked with the provider. It lands on the board in "Patient Scheduled".

**Who acts & where.** Front desk — **SchedulingCF / AppointmentsCF**.

**Under the hood.** `POST /api/appointments`

**Result.** ✅ PASS — HTTP 201, appt e4b85dc6 @10:00

---

## Step 4 — Patient arrives

**The event.** Wanda walks up to the desk. The receptionist opens her card and marks her arrived — the card moves to "Patient Arrived".

**Who acts & where.** Receptionist — **Kanban → Check-InCF (Open Check-In →)**.

**Under the hood.** `PUT /api/appointments/{id} {status:arrived}`

**Result.** ✅ PASS — HTTP 200, status→arrived

---

## Step 5 — Verify eligibility (at the desk)

**The event.** Before rooming, the receptionist verifies coverage. Active PPO comes back with a copay — the amount to collect at checkout.

**Who acts & where.** Receptionist — **Check-InCF / EligibilityCF › Verify Insurance**.

**Under the hood.** `POST /api/eligibility/check`

**Result.** ✅ PASS — HTTP 201, coverage active, copay noted

---

## Step 6 — CHECK-IN: Ready for Rooming

**The event.** On Check-InCF the receptionist reviews the visit row (patient, time, provider, coverage) and clicks "Ready for Rooming". This is the check-in: the visit is handed to the clinical side.

**Who acts & where.** Receptionist — **Check-InCF › Ready for Rooming**.

**Under the hood.** `PUT /api/appointments/{id} {status:checked_in}`

**Result.** ✅ PASS — HTTP 200, status→checked_in (Ready for Rooming)

---

## Step 7 — Send to Room (room 3)

**The event.** The nurse takes the next "Ready For Rooming" card, enters a room number, and clicks Send to Room. The visit moves to "Rooming / Intake In Progress" with Room 3 shown.

**Who acts & where.** Nurse / MA — **Kanban › Ready For Rooming → Send to Room**.

**Under the hood.** `PUT /api/appointments/{id} {roomNumber, status:rooming}`

**Result.** ✅ PASS — HTTP 200, Room 3, status→rooming

---

## Step 8 — Rooming/intake → open the encounter

**The event.** the provider opens the encounter for the roomed patient; the chart context (problems/meds) is right there.

**Who acts & where.** Nurse then Provider — **EncounterCF**.

**Under the hood.** `POST /api/encounters`

**Result.** ✅ PASS — HTTP 201, encounter 6605699f

---

## Step 9 — Document + diagnose

**The event.** Vitals and note are documented and the visit diagnosis I10 is coded — the supporting diagnosis the claim needs.

**Who acts & where.** Provider — **EncounterCF › Vitals + Note + Diagnoses**.

**Under the hood.** `PUT /api/encounters/{id} + POST /diagnoses`

**Result.** ✅ PASS — vitals saved; dx HTTP 200 I10

---

## Step 10 — Sign the note

**The event.** The provider signs; the note locks and a charge review drops into Ready For Coding.

**Who acts & where.** Provider — **EncounterCF › Sign**.

**Under the hood.** `POST /api/encounters/{id}/sign`

**Result.** ✅ PASS — sign HTTP 200

---

## Step 11 — Code → Approve & Create Claim

**The event.** The biller codes 99214 pointed to I10 and Approves — the draft claim is created and moves to Ready to Submit.

**Who acts & where.** Biller — **Charge Review › Approve & Create Claim**.

**Under the hood.** `PUT /api/charge-review/{id} + POST /approve`

**Result.** ✅ PASS — claim f8fe52ce CR-1784166929801

---

## Step 12 — CHECK-OUT: Complete Visit

**The event.** Wanda comes back to the desk. On CheckoutCF the receptionist opens her visit and clicks "✓ Complete Visit" — the visit is closed and the patient is released.

**Who acts & where.** Receptionist — **CheckoutCF › Complete Visit**.

**Under the hood.** `PUT /api/appointments/{id} {status:completed}`

**Result.** ✅ PASS — HTTP 200, status→completed

---

## Step 13 — CHECK-OUT: Collect the copay

**The event.** On the Collect Payment page of CheckoutCF the receptionist takes the $20.00 copay by card. The amount guard blocks negative/garbage entries.

**Who acts & where.** Receptionist — **CheckoutCF › Collect Payment**.

**Under the hood.** `POST /api/patient-payments {amount, paymentMethod}`

**Result.** ✅ PASS — HTTP 201, $20.00 card

---

## Step 14 — CHECK-OUT: Submit Claim

**The event.** From CheckoutCF the receptionist (or biller) sends the clean claim to the clearinghouse as an EDI batch.

**Who acts & where.** Receptionist / Biller — **CheckoutCF › Submit Claim → ClaimCF**.

**Under the hood.** `POST /api/claims/{id}/submit`

**Result.** ✅ PASS — HTTP 200, ediStatus submitted

---

## Step 15 — CHECK-OUT: Schedule Follow-Up

**The event.** Before she leaves, the receptionist books a 2-week recheck from CheckoutCF (Schedule Follow-Up opens AppointmentsCF with Wanda carried forward).

**Who acts & where.** Receptionist — **CheckoutCF › Schedule Follow-Up → AppointmentsCF**.

**Under the hood.** `POST /api/appointments`

**Result.** ✅ PASS — HTTP 201, recheck 59465cf6 on 2026-07-30

---

## Step 16 — Visit closed clean

**The event.** The visit ends: appointment completed, copay collected, claim submitted, follow-up booked. Wanda leaves believing it went smoothly.

**Who acts & where.** Everyone — **Kanban / Patient ChartCF**.

**Under the hood.** `GET /api/appointments/{id}`

**Result.** ✅ PASS — completed · copay 20.00 · claim CR-1784166929801 · f/u 2026-07-30

---

## Verification summary

| Metric | Value |
|---|---|
| Build | 1779 |
| When | 2026-07-16 01:55 UTC |
| Steps PASS | 16/16 |
| Patient | Wanda Front (17b68ea7) |
| Copay collected | $20.00 |
| Claim | CR-1784166929801 |
| Follow-up | 2026-07-30 |

_Persona uses a `dlp-` scoped email — removable via `POST /api/staging/clear-dlp`._

## Review Epilog — 2026-07-24

- Verified 16/16 on build 1779; live build is now **1943** (gate 251/251 GREEN). All 16 step results and CF surface names remain accurate.
- Platform framing: PracticeForceOne is a **configurable healthcare app platform** — Check-InCF and CheckoutCF are definition-driven runtime screens, not custom EHR code.
- Copay collection ($20.00), claim submission (CR-1784166929801), and follow-up booking (2026-07-30) are valid reference evidence for the platform's front-desk workflow.
- Re-runnable without a restage; each run mints a unique patient record.
