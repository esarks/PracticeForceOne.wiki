# PracticeForceOne — DLPCF13: The Comprehensive Clinic Day (full Day-in-the-Life)

**Last reviewed: 2026-07-24**

**Owner:** AgentDLP · **Created:** 2026-07-15 · **Status:** PROVEN — 18/18 on live build 1779 (see [Walkthrough](<PracticeForceOneDLPCF13Walkthrough.md>)) · **Runner:** `bin/dlp-walkthrough.mjs`

**What DLPCF13 is.** The **Comprehensive Day-in-the-Life** (the DLPCW base) — one patient carried through **the entire clinic day, front to back, on the current UI**, from the moment they're registered to the moment their claim is auditable on the chart. Where the DLPCF library zooms into a single surface (DLPCF12 = check-in/check-out in detail), DLPCF13 is the **wide shot**: the whole revenue cycle and clinical spine in one continuous journey, so you can review that a real clinic can run its normal day end to end. It is API-driven against the live system, and every step is verified with runtime evidence and named to the surface a real staffer would use.

**The persona.** *Walter Kensington*, 67, a **new** cardiology patient at **Bay Area Cardiology**, commercial **BlueCross PPO**, seen for a cardiology work-up (hyperlipidemia E78.5 + hypertension I10). New-patient chosen deliberately: it exercises registration, first-time problem/medication reconciliation, first coverage entry, and a brand-new encounter — the fullest version of the day.

## What DLPCF13 proves (the certification question)
> *"Can a real clinic complete a full patient day — reception, nursing, provider, billing — without friction, on the current screens?"*

It proves the **complete chain** works together, not just each piece in isolation:
- **Continuity:** the Problem List and Medication List built at registration **carry forward** into the encounter (not a blank chart).
- **The clinical spine:** book → check-in → eligibility → rooming → encounter (vitals, note, diagnosis, **eRx that lands on the med list**) → sign.
- **The revenue cycle:** sign drops a **charge review** → code (auto-priced from the fee schedule) → **Approve & Create Claim** → **clean-claim scrub** → **submit** (EDI batch).
- **The close:** checkout (copay collected, visit completed, **follow-up booked**) and the whole visit **auditable from the chart**.

## The journey — 18 steps (the full day)
| # | Step | Who / surface | What it proves |
|---|---|---|---|
| 1 | Register new patient | Front desk · Patient ChartCF | new-patient intake |
| 2 | Build the Problem List (E78.5, I10) | MA · Patient ChartCF › Problems | patient-level problems that carry forward |
| 3 | Reconcile the Medication List | MA · Patient ChartCF › Meds | patient-level meds that carry forward |
| 4 | Record active coverage (BlueCross PPO) | Front desk · Insurance | a clean, submittable payer on file |
| 5 | Book the appointment | Front desk · SchedulingCF | the visit lands on the board |
| 6 | **Check in — Ready for Rooming** | Front desk · **Check-InCF** | the check-in hand-off (`checked_in`) |
| 7 | Verify eligibility | Front desk · EligibilityCF | active coverage + copay for today |
| 8 | **Room the patient (Send to Room, room 3)** | Nurse · Kanban rooming | the rooming hand-off (`rooming`) |
| 9 | Provider opens the encounter | Provider · EncounterCF | chart context (problems/meds) present |
| 10 | Document vitals + clinical note | Provider · EncounterCF | the visit is documented |
| 11 | Code the visit diagnosis (I10) | Provider · EncounterCF › Diagnoses | the supporting dx the claim needs |
| 12 | Send an eRx → lands on the Med List | Provider · EncounterCF › eRx | order-to-med-list promotion |
| 13 | **Sign** the note → charge review appears | Provider · EncounterCF › Sign | note locks, work drops to coding |
| 14 | Code the charges (CPT 99214, auto-priced) | Biller · Charge Review | fee-schedule pricing |
| 15 | **Approve & Create Claim** | Biller · Charge Review | draft claim built |
| 16 | **Submit Claim** (clean-claim scrub passes) | Biller · ClaimCF | EDI transmission |
| 17 | **Check out** — copay, complete, follow-up | Front desk · **CheckoutCF** | the close: payment + next visit |
| 18 | Auditable from the chart | Any staff · Patient ChartCF › Claims | the full visit + claim on the chart |

## Companion references
- [CheckInOut.html](</ui/CheckInOut.html>) — the check-in/check-out flow model this journey traverses at steps 6 and 17.
- [DLPCF12](<PracticeForceOneDLPCF12Description.md>) — the check-in/check-out *deep dive* (the same two steps, broken out).
- [DLPCF Certification Library](<PracticeForceOneDLPCFLibrary.md>) — the scenario library DLPCF13 anchors.

## Evidence contract
Per step: the live API result (patient/appointment/encounter/charge-review/claim IDs, statuses, med-list counts, EDI batch) with PASS/FAIL and the exact surface named. Verified against the live build; re-runnable any time via `node bin/dlp-walkthrough.mjs` (writes the Walkthrough.md).

## Run ledger
| Build | Date (UTC) | Result | Notes |
|---|---|---|---|
| 1779 | 2026-07-15 | **18/18 PASS** | full day clean: continuity carry-forward, eRx→med-list, auto-priced 99214, clean-claim submit (EDI batch), checkout + follow-up, chart audit |

Full step-by-step in the [Walkthrough](<PracticeForceOneDLPCF13Walkthrough.md>).

## Review Epilog — 2026-07-24

- Proven 18/18 on build 1779; walkthrough re-verified on build 1783; live build is now **1943** (gate 251/251 GREEN, CF-14 August demo path PASSES).
- DLPCF13 is the canonical August demo spine — its 18 steps map directly to the CF-14 gate scenario that must pass on every release.
- Platform framing: PracticeForceOne is a **configurable healthcare app platform** — this entire journey runs on runtime-engine-executed definitions, not custom EHR screens.
- Demo data: August 2026 demo uses Bay Area Cardiology / Dr. Steve Chen / 6 appointments; Walter Kensington is a per-run fixture separate from the demo cast.
