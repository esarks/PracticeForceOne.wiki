# PracticeForceOne — DLPCF11: Two Visits, Two Claims — Submit, Follow-Up, Submit

**Last reviewed: 2026-07-24**

**Part of:** [DLPCF Certification Library](<PracticeForceOneDLPCFLibrary.md>) · **Owner:** AgentDLP · **Created:** 2026-07-15 · **Status:** PROVEN — 26/26 on live build 1774 (see [Walkthrough](<PracticeForceOneDLPCF11Walkthrough.md>))

**Why this scenario.** Every journey in the library runs **one** visit's revenue cycle and stops at claim submission (DLPCF1/2) or a denial (DLPCF5). DLPCF11 runs **two** revenue cycles for the **same patient** — an initial visit *and* a scheduled **follow-up** — each a complete `encounter → sign → code → claim → submit` cycle. It stops at **claim submission** (the clearinghouse hand-off); the paid/remittance half is deliberately out of scope (a later journey). What it uniquely proves is the part that is fully built today: the in-workflow **Create Appointment / follow-up thread**, two claims **coexisting as distinct threads** on the board (the yellow/cyan multi-thread highlight), and **both submitted claims** auditable from the **Patient Chart → Claims** history. Because it depends on **no unbuilt feature**, DLPCF11 is a clean, fully-runnable proof.

**The patient.** *Dennis Halloway*, 58, an established patient managing hypertension, covered by a single **commercial BlueCross PPO** (chosen so both claims scrub clean and submit without denial noise). He is seen twice: an initial office visit, then a scheduled **3-month follow-up**.

## What this uniquely proves
- A **second, independent** revenue cycle for the same patient (the follow-up), created via the in-workflow **Create Appointment** — proving two claims **coexist as distinct threads** and both reach submission.
- The **carried-forward** Problem List / Medication List makes the follow-up encounter start with continuity (not a blank chart).
- The **Patient Chart → Claims** tab surfaces **both** claims (submitted), giving one auditable place to see the patient's full billing footprint across visits.

## The five people this scenario stresses
- **Provider** — documents two encounters (initial + follow-up), signs both notes.
- **Coder / biller** — codes and approves two charge reviews, submits two clean claims.
- **Front desk** — books the **follow-up** appointment from the chart / board (the new thread).
- **Patient** — sees both visits and both claims reflected on the chart.
- **Practice owner** — sees two clean claims out the door, no rework.

## The path — two revenue cycles to submission
| # | Step | Surface (CF) | What it proves |
|---|---|---|---|
| 1 | Confirm patient + active **commercial PPO** coverage | Patient ChartCF › Insurance | clean, submittable payer for both cycles |
| 2 | **Visit 1:** book → check-in → eligibility → encounter (**dx + priced charge**) → **Sign** | Scheduling / Check-In / EncounterCF | first encounter ready to bill (clean-claim inputs present) |
| 3 | Code charges → **Approve & Create Claim** → **Submit Claim** (EDI) | Charge Review → ClaimCF | **claim 1** submitted clean (EDI batch) |
| 4 | **Create follow-up appointment** (new thread, ~3 months out) | Patient ChartCF / Kanban → AppointmentsCF | second visit thread opens; both threads coexist (color-coded) |
| 5 | **Visit 2 (follow-up):** check-in → encounter (**dx + priced charge**, continuity from the carried-forward Problem/Med list) → **Sign** | Check-In / EncounterCF | second encounter ready to bill |
| 6 | Code → **Approve & Create Claim** → **Submit Claim** | Charge Review → ClaimCF | **claim 2** submitted clean |
| 7 | **Patient Chart → Claims** shows BOTH submitted claims | Patient ChartCF › Claims | auditable close: two **submitted** claims on the chart, both distinct |

## Open questions this run will answer (the honest unknowns)
- Do the two claims stay **distinct** (no collapse/merge) all the way through submission, and do **both threads** render correctly on the board (the yellow/cyan multi-thread highlight)?
- Does the follow-up encounter **reuse the carried-forward Problem List / Medication List** (continuity), or start empty?
- Does the **Patient Chart → Claims** tab correctly list **both** claims with their submitted status and service dates?

## Evidence contract
Per step: the live API result (appointment IDs, encounter IDs, charge-review IDs, **claim IDs + submitted status + EDI batch IDs** for both cycles) with PASS/FAIL and the exact friction observed. Verified against the live build. Screenshots added when the headless-Chrome harness is available in-environment (currently API-verified, each step still naming its exact CF surface).

## Run ledger
| Build | Date (UTC) | Result | Both claims submitted | Chart shows both | Appointment retained |
|---|---|---|---|---|---|
| 1774 | 2026-07-15 15:51 | **26/26 PASS** | ✅ (EDI batches issued for both cycles) | ✅ 2/2 on Patient Chart › Claims | ✅ both claims carry `encounterId` (step 26) |

The 2026-07-15 run added **step 26** (retention proof): each submitted claim carries its
`encounterId` visit linkage, so on the Kanban the billing card threads with its visit and
keeps the appointment — a billing card is never an orphan. Runner: `bin/dlpcf11.mjs`
(re-runnable without a restage; patient is unique per run). Full detail in the
[Walkthrough](<PracticeForceOneDLPCF11Walkthrough.md>).

## Review Epilog — 2026-07-24

- Proven 26/26 on build 1774; live build is now **1943** (gate 251/251 GREEN). Two-visit/two-claim path and visit-linkage retention step (step 26) remain accurate.
- Platform framing updated: PracticeForceOne is a **configurable healthcare app platform**; multi-thread claim coexistence is a platform capability, not a screen-specific feature.
- Demo data: Bay Area Cardiology / Dr. Steve Chen / 6 appointments is the August demo dataset; Dennis Halloway is a per-run fixture unaffected by demo data.
- Re-runnable without a restage via `bin/dlpcf11.mjs`.
