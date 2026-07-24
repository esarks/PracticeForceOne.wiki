# PracticeForceOne — DLPCF12: The Front Desk's Day (Check-In → Check-Out)

**Last reviewed: 2026-07-24**

**Part of:** [DLPCF Certification Library](<PracticeForceOneDLPCFLibrary.md>) · **Owner:** AgentDLP · **Created:** 2026-07-15 · **Status:** PROVEN — 16/16 on live build 1779 (see [Walkthrough](<PracticeForceOneDLPCF12Walkthrough.md>))

**Why this scenario.** Every other journey treats check-in and check-out as one-line steps on the way to the revenue cycle. DLPCF12 exists to make those two screens **the subject** — a receptionist's-eye walk that breaks out **exactly how Check-InCF and CheckoutCF are used**, front to back, so anyone can see what the front desk does at each end of the visit. It is the companion to the flow reference [CheckInOut.html](</ui/CheckInOut.html>): that doc explains the model; this journey *walks it* on the live system with per-step evidence.

**The patient.** *Wanda Front*, 46, an established patient with a commercial **BlueCross PPO** (chosen so eligibility returns a **copay** — giving the CheckoutCF *Collect Payment* step something real to collect). A routine same-day **hypertension recheck** (I10 / 99214 — a clean, common front-desk visit that scrubs and submits without denial noise).

## What this uniquely proves
- **Check-InCF end to end:** arrive → verify eligibility (copay surfaced) → **Ready for Rooming** — the exact receptionist actions and the status each one sets.
- **CheckoutCF end to end:** **Complete Visit** → **Collect Payment** (the copay, by card, with the amount guard) → **Submit Claim** → **Schedule Follow-Up** — all four checkout actions, in one place, on one visit.
- The **hand-offs** the two screens bracket: check-in moves the visit *into* the clinical flow (`checked_in`); checkout moves it *out* (`completed`) and starts the money.

## The five people this scenario stresses
- **Receptionist** — the star: checks the patient in, verifies coverage, and at day's end completes the visit, takes the copay, submits the claim, and books the follow-up.
- **Nurse / MA** — rooms the patient (Send to Room, room #).
- **Provider** — documents and signs the encounter.
- **Biller** — the claim the receptionist submits is clean because coding was done right.
- **Patient** — arrives, is roomed, is seen, pays a known copay, leaves with the next visit booked.

## The path — a full day, check-in and check-out in detail
| # | Step | Surface (CF) | What it proves |
|---|---|---|---|
| 1 | Confirm patient + commercial PPO | Patient ChartCF › Insurance | a copay-bearing payer for the checkout demo |
| 2 | Book the visit | SchedulingCF / AppointmentsCF | the visit lands in Patient Scheduled |
| 3 | **CHECK-IN:** patient arrives | Kanban → **Check-InCF** | mark arrived (`arrived`) |
| 4 | **CHECK-IN:** verify eligibility | **Check-InCF** / EligibilityCF | active PPO + **copay** to collect later |
| 5 | **CHECK-IN:** Ready for Rooming | **Check-InCF › Ready for Rooming** | the check-in action (`checked_in`), handed to clinical |
| 6 | Send to Room (room 3) | Kanban › Ready For Rooming | rooming hand-off (`rooming`, room attached) |
| 7 | Encounter: dx + note + **Sign** | EncounterCF | visit documented, charge review drops to coding |
| 8 | Code → **Approve & Create Claim** | Charge Review | clean draft claim built |
| 9 | **CHECK-OUT:** ✓ Complete Visit | **CheckoutCF › Complete Visit** | visit closed (`completed`), patient released |
| 10 | **CHECK-OUT:** Collect the copay | **CheckoutCF › Collect Payment** | copay taken by card (amount guard on) |
| 11 | **CHECK-OUT:** Submit Claim | **CheckoutCF › Submit Claim** | clean claim to the clearinghouse (EDI) |
| 12 | **CHECK-OUT:** Schedule Follow-Up | **CheckoutCF › AppointmentsCF** | next visit booked, patient carried forward |

## Open questions this run answers
- Do the Check-InCF actions set the right statuses and move the card to the right lane at each step?
- Does eligibility surface a copay that CheckoutCF then collects — and is the amount guard enforced?
- Do all four CheckoutCF actions (Complete / Collect / Submit / Follow-Up) work on the same visit in one sitting?

## Evidence contract
Per step: the live API result (appointment/encounter/charge-review/claim IDs, statuses, copay amount, EDI status) with PASS/FAIL and the exact CF surface named. The Check-In and Check-Out steps are called out in CAPS. Verified against the live build. Runner: `bin/dlpcf12.mjs`.

## Run ledger
| Build | Date (UTC) | Result | Check-In proven | Check-Out proven |
|---|---|---|---|---|
| 1779 | 2026-07-15 | **16/16 PASS** | ✅ arrive · eligibility+copay · Ready for Rooming | ✅ Complete Visit · Collect copay ($20) · Submit Claim · Schedule Follow-Up |

Full step-by-step in the [Walkthrough](<PracticeForceOneDLPCF12Walkthrough.md>).

## Review Epilog — 2026-07-24

- Proven 16/16 on build 1779; live build is now **1943** (gate 251/251 GREEN). Check-InCF and CheckoutCF paths remain accurate.
- Platform framing: PracticeForceOne is a **configurable healthcare app platform** — Check-InCF and CheckoutCF are definition-driven runtime screens.
- Four CheckoutCF actions (Complete Visit / Collect Payment / Submit Claim / Schedule Follow-Up) are all verified operational and part of the August demo path.
- Re-runnable without a restage via `bin/dlpcf12.mjs`.
