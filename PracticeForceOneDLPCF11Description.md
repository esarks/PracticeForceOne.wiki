# PracticeForceOne — DLPCF11: Claim-to-Cash — Two Visits, Both Paid, Onto the Chart

**Part of:** [DLPCF Certification Library](<PracticeForceOneDLPCFLibrary.md>) · **Owner:** AgentDLP · **Created:** 2026-07-15 · **Status:** DEFINED — runner next

**Why this scenario.** Every journey in the library so far ends at claim **submission** (DLPCF1/2) or at a **denial** (DLPCF5). None of them proves the money actually *comes back* — the payer **paying** a clean claim, the payment **posting**, and the paid claim showing up in the **patient's chart history**. DLPCF11 certifies the full **claim-to-cash** loop, and it does so across **two visits** — an initial visit *and* a scheduled **follow-up** — so it also proves that a second, independent revenue cycle runs cleanly for the same patient and that **both** paid claims are auditable from the chart. This is the "the revenue cycle actually closes" scenario, and it exercises the two features the founder just wired: in-workflow **Create Appointment** (follow-up thread) and the **Patient Chart → Claims** history tab.

**The patient.** *Dennis Halloway*, 58, an established patient managing hypertension, covered by a single **commercial BlueCross PPO** (chosen deliberately so both claims adjudicate and **pay** without denial noise). He is seen twice: an initial office visit, then a scheduled **3-month follow-up** — each a complete `encounter → sign → code → claim → submit → payer payment` cycle.

## What this uniquely proves
- The **payment / remittance posting** step — the payer *pays* a submitted claim and the balance zeroes. This is the half of the revenue cycle the library has never exercised.
- A **second, independent** revenue cycle for the same patient (the follow-up), created via the in-workflow **Create Appointment** — proving two claims **coexist as distinct threads** and both close.
- The **Patient Chart → Claims** tab surfaces **both** paid claims with correct paid amount and zero balance — the auditable end state.

## The five people this scenario stresses
- **Provider** — documents two encounters (initial + follow-up), signs both notes.
- **Coder / biller** — codes and approves two charge reviews, submits two clean claims, then **posts two payments**.
- **Front desk** — books the **follow-up** appointment from the chart / board (the new thread).
- **Patient** — sees both visits and **both paid claims** reflected in their chart.
- **Practice owner** — watches the money land: two claims **paid**, balances zeroed.

## The path — two revenue cycles end to end
| # | Step | Surface (CF) | What it proves |
|---|---|---|---|
| 1 | Confirm patient + active **commercial PPO** coverage | Patient ChartCF › Insurance | clean, paying payer for both cycles |
| 2 | **Visit 1:** book → check-in → eligibility → encounter (**dx + priced charge**) → **Sign** | Scheduling / Check-In / EncounterCF | first encounter ready to bill (clean-claim inputs present) |
| 3 | Code charges → **Approve & Create Claim** → **Submit Claim** (EDI) | Charge Review → ClaimCF | **claim 1** submitted clean (EDI batch) |
| 4 | **Payer pays claim 1** (remittance/payment posts) | ClaimCF / RCM | claim 1 → **paid**, balance → $0 |
| 5 | **Create follow-up appointment** (new thread, ~3 months out) | Patient ChartCF / Kanban → AppointmentsCF | second visit thread opens; both threads coexist |
| 6 | **Visit 2 (follow-up):** check-in → encounter (**dx + priced charge**) → **Sign** | Check-In / EncounterCF | second encounter ready to bill |
| 7 | Code → **Approve & Create Claim** → **Submit Claim** | Charge Review → ClaimCF | **claim 2** submitted clean |
| 8 | **Payer pays claim 2** | ClaimCF / RCM | claim 2 → **paid** |
| 9 | **Patient Chart → Claims** shows BOTH paid claims | Patient ChartCF › Claims | auditable close: two **paid** claims on the chart, both balances $0 |

## Open questions this run will answer (the honest unknowns)
- **Is there a payment-posting / "payer pays" path?** A remittance/ERA endpoint or a manual payment-post that moves a *submitted* claim to **paid** and zeroes the balance. If there isn't one, DLPCF11 surfaces that gap explicitly — it is the crux of this journey.
- Does the **Patient Chart → Claims** tab render **paid** status + paid amount + zero balance for each?
- Do the two claims stay **distinct** (no collapse/merge) all the way through payment, and do both threads show correctly on the board (the yellow/cyan multi-thread highlight)?
- Does the follow-up encounter reuse the carried-forward **Problem List / Medication List** (continuity), or start empty?

## Evidence contract
Per step: the live API result (appointment IDs, encounter IDs, charge-review IDs, **claim IDs + status + paid amount + balance**, EDI batch IDs) with PASS/FAIL and the exact friction observed. Verified against the live build. Screenshots added when the headless-Chrome harness is available in-environment (currently API-verified, each step still naming its exact CF surface).

## Run ledger
_(empty — runner next. Will record: build #, date, per-step PASS/FAIL, both paid claim IDs, and the final chart-history read showing two paid claims.)_
