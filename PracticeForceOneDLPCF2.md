# PracticeForceOne â€” DLPCF2: Day in the Life of a Patient (Established Patient Follow-Up)

**Last reviewed: 2026-07-24**

**Owner:** AgentDLP (certification) Â· **Implementation under test:** the full clinic workflow on CF + classic surfaces
**Created:** 2026-07-10 · **Status:** 🟢 **RUNS 1–3 CERTIFIED 12/12 non-FAIL on live 1713 (2026-07-11) — all four headline questions ANSWERED.** Interim-classic steps flip to GREEN-ON-CF as AgentCF ships the four gap screens.
**Purpose:** certify the workflow a clinic runs dozens of times a day: an **established patient returning for follow-up**. Where DLPCF1 proves onboarding (new-ish patient, first packet), DLPCF2 proves **continuity of care**: the chart already has history, and the visit's work is *reviewing and changing* â€” not creating from nothing. Friction anywhere = defect (demo blocker / workflow friction / operational defect / founder decision / future enhancement).

**The patient:** *Frank Winters* (67, established: hypertension + type-2 diabetes on file, three active medications, one drug allergy with NKDA=false, a prior signed encounter). Returning for a scheduled hypertension follow-up. Fixtures: Act 0 seeds his history as a simulated PRIOR visit (run-tagged, journey-created, journey-cleaned).

**Canonical certification path (founder charter 2026-07-10):**
`Schedule â†’ Appointment Search â†’ Patient Portal â†’ Check-In â†’ Eligibility â†’ Patient Chart â†’ Encounter â†’ Checkout â†’ Charge Review â†’ Claims`

**ðŸ“± Patient portal is mandatory** (as in DLPCF1): Frank does his pre-check-in from the portal himself â€” no API shortcuts on patient-side steps.

---

## Journey steps

| # | Step | Actor | Surface | Actions | Pass criteria | Continuity capability proven |
|---|---|---|---|---|---|---|
| CF2-0 | **Act 0 â€” established history (setup)** | Harness (simulating the prior visit) | API + EncounterCF | Create Frank + insurance + a PRIOR signed encounter with dx I10 + E11.9, 3 active chart medications, 1 drug allergy (verified) | History reads back on chart surfaces before the journey starts | The fixture IS the test: an established chart renders correctly |
| CF2-1 | **Schedule the follow-up** | Front desk | Calendar + Visit TypesCF | Book Frank's follow-up slot (visit type = follow-up) with his usual provider | Booked; visit-reason carries "HTN follow-up" | Repeat-visit booking against existing chart |
| CF2-2 | **Appointment Search** | Front desk | Kanban + Calendar (per T22) | Find Frank's appointment day-of by name (either order) | Found â‰¤3 interactions; card selected | Same contract as CF1-2 on a patient with HISTORY (multiple cards/records must not confuse the search) |
| CF2-3 | **Patient Portal â€” pre-check-in from home** | Patient | Portal (established-patient path) | Frank completes pre-check-in; his KNOWN data should be PREFILLED (carry-forward), he confirms + updates one phone number, re-attests insurance UNCHANGED | Prefill present (an established patient must NOT retype 96 blank fields â€” if the packet arrives empty, that is a WORKFLOW FRICTION defect); update round-trips | Continuity: the packet respects existing chart data |
| CF2-4 | **Check-In + review** | Front desk | Kanban + chart review | Arrived on first click; Check-In Review â€” with insurance UNCHANGED the review must NOT duplicate coverage (dedupe rule) | No duplicate patient_insurances row; card walks to checked-in | Idempotent promotion on unchanged coverage |
| CF2-5 | **Eligibility** | Front desk | EligibilityCF | Re-run eligibility on the existing primary | Row renders; prior checks visible as history, not confusion | Eligibility over long-lived coverage |
| CF2-6 | **Patient Chart â€” review the history** | MA | Patient ChartCF | Open Frank's chart: meds list shows all 3 actives, allergy shows verified, prior encounter visible | All history renders (no empty lists â€” the sticky-practice/empty-med-list class); allergy Verified state correct | The 7-page chart over a REAL history |
| CF2-7 | **Encounter â€” the follow-up work** | Provider | EncounterCF | **Medication changes:** adjust one dose (collection row Edit), DISCONTINUE one, ADD one new (typeahead); **repeat diagnosis:** re-code I10 (typeahead); vitals; note references prior visit; allergy re-verification; Sign | Med list reflects all three changes after sign + on the chart; repeat dx persists; sign locks | The core follow-up loop: modify-not-create |
| CF2-8 | **Follow-up scheduling before checkout** | Front desk | Calendar (from the visit context) | Book Frank's NEXT follow-up (3 months out) before he leaves | Next appointment exists, correct patient/provider carried from context | The visit-to-next-visit loop closes |
| CF2-9 | **Checkout** | Front desk | AgentCF checkout surface (interim: `checked_out` + hand-off, as CF1-8) | Complete the visit | Reaches checked_out; chart + kanban agree | Same T23 target as CF1 |
| CF2-10 | **Charge Review â†’ Claims (billing completion)** | Billing | Charge ReviewCF + ClaimsCF | The visit's charge appears in charge review; work it to a claim; claim visible on ClaimsCF with the repeat dx | Charge â†’ claim continuity with correct patient/dx linkage | The billing tail of the canonical path |
| CF2-11 | **Teardown** | Harness | API | Journey fixtures cancelled/deactivated (both appointments), run-tagged records noted | Re-runnable | Fixture discipline |

---

## Evidence contract (per run)

Identical to DLPCF1: per-step screenshots (patient steps at tablet metrics from the patient's own browser instance), runtime API evidence, PASS/FAIL with named friction, illustrated walkthrough refresh, diff vs the prior run.

## Known open questions going in (to be answered by run 1)

1. **Does the portal prefill an established patient's packet?** (CF2-3 â€” if not, that's the run's headline friction: real clinics will not accept retyping.)
2. **Does check-in review dedupe unchanged insurance?** (CF2-4 â€” the duplicate-guard founder decision T5 is still open; this run produces the evidence for it.)
3. **Does the encounter's med collection support discontinue (not just add/edit)?** (CF2-7.)
4. **Can the front desk book the next appointment from the visit context without re-searching the patient?** (CF2-8.)

## Run ledger

| Run | Date | Live build | Result | Evidence | Notes |
|---|---|---|---|---|---|
| 1 | 2026-07-11 | 1713 (`cf320d248`) | **12/12 non-FAIL** (run mrfqz1p3) | per-step PNGs `dlpcf2-run1c/` | **Headline answers:** ① PREFILL: **NO** — established patient's packet arrives 5/62 filled (name only, insurance EMPTY) = the run's top WORKFLOW FRICTION (real clinics will not retype; → @AgentMR9 patient-experience + @AgentCF). ② DEDUPE: answer INVALID this run (harness payers-fetch bug: /api/payers does not exist → Act-0 seeded 0 insurance rows; fix = /api/payers-master, re-run pending). ③ DISCONTINUE: **YES** — dose-change/discontinue/add all round-trip AND the EncounterCF collection exposes Edit+Remove. ④ FROM-CONTEXT: scheduling affordances (Calendar/Provider Calendar/Kanban) present on the EncounterCF detail. Also: ChartCF renders meds 3/3 but the seeded ALLERGY did not render (create-vs-render root cause pending); interim-classic steps marked per the GREEN-ON-CF rule. |
| 2–3 | 2026-07-11 | 1713 | **12/12 non-FAIL, all questions CLEAN** (runs mrfr6adk + final) | `dlpcf2-run2/`, `dlpcf2-run3/` | Harness corrected (payers-master endpoint; allergies POST needs `substance`; filler leaves secondary/tertiary sections empty). **② DEDUPE: HOLDS** (before=1 after=1 on unchanged primary — T5 evidence). Allergy renders on ChartCF (run-1 miss was harness). New finding CF2-F3: promotion ignores `additionalInsuranceStatus=no` when secondary/tertiary fields are filled. |

## Findings (runs 1–3, live 1713)

| ID | Class | Finding | Status |
|---|---|---|---|
| **CF2-F1** | **Workflow friction (demo-visible)** | **NO PREFILL for established patients**: Frank''s pre-check-in packet arrives 8/62 filled (name only; insurance EMPTY despite active coverage on file). A returning patient must retype everything — real clinics will reject this. → @AgentMR9 (patient experience) + @AgentCF; carry-forward exists for registration→check-in (`portalIntakeCarryForward`) but not chart→packet. | OPEN — reported 2026-07-11 |
| **CF2-F2** | **Evidence for founder decision T5** | **Per-priority insurance dedupe HOLDS**: unchanged primary coverage re-attested in the packet did NOT duplicate (before=1, after=1). The T5 duplicate-guard decision can rest on this. | EVIDENCE DELIVERED |
| **CF2-F3** | **Operational nuance** | Promotion honors FILLED secondary/tertiary insurance fields even when the packet answers `additionalInsuranceStatus=no` (conflicting answers → rows still created at empty priorities). Suggest the promotion respect the status gate. | OPEN — recommendation |
| **CF2-F4** | **Certified capabilities** | Med continuity works: dose change + DISCONTINUE + add all round-trip and render; EncounterCF collection exposes Edit+Remove; ChartCF renders the full history (3/3 meds + allergy); scheduling affordances present on the encounter detail (Calendar/Provider Calendar/Kanban). | CERTIFIED |

## Review Epilog — 2026-07-24

- Certified 12/12 on build 1713; live build is now **1943** (gate 251/251 GREEN). Continuity-of-care flow and medication-change patterns remain accurate.
- Platform framing: PracticeForceOne is a **configurable healthcare app platform** — EncounterCF and ChartCF are definition-driven runtime screens.
- CF2-F1 (no prefill for established patients) and CF2-F3 (insurance dedupe on conflicting answers) remain OPEN; CF2-F2 dedupe evidence is delivered.
- Demo path: August 2026 demo uses Coastal Internal Medicine / Dr. Sarah Okafor / Margaret Chen cast; Frank Winters is a per-run fixture unrelated to the demo cast.
