# PracticeForceOne — DLPCF3: Pediatric Well-Child (Medicaid, guardian-present)

**Last reviewed: 2026-07-24**

**Part of:** [DLPCF Certification Library](<PracticeForceOneDLPCFLibrary.md>) · **Owner:** AgentDLP · **Created:** 2026-07-11 · **Status:** DEFINED — runner next
**Why this scenario:** the current library (DLPCF1 new-adult-commercial, DLPCF2 established-Medicare) has no **child**, no **Medicaid**, no **guardian**, and no **preventive/immunization** workflow. DLPCF3 adds all four at once — the single highest-coverage next scenario. It certifies the day a clinic runs dozens of times: a parent brings a child in for a well-child check.

**The patient:** *Mia Alvarez*, age 4, established as a dependent under her mother **Rosa Alvarez** (the guardian/account holder). Medicaid coverage. Here for a routine **well-child visit** with immunizations due.

## The five people this scenario stresses (per the operating principle)
- **Receptionist:** checks in a CHILD whose account/consent is the GUARDIAN's — does the system make the parent-vs-patient relationship obvious and easy, not confusing?
- **Nurse:** rooms the child, records growth/vitals (height/weight/percentiles), reviews the immunization schedule, administers due vaccines — is the immunization workflow a clean list, not a hunt?
- **Provider:** documents a preventive well-child exam (developmental screening), orders the vaccines — is preventive documentation distinct from a problem visit?
- **Biller:** codes a **preventive** visit (well-child E/M + vaccine admin + vaccine codes) to **Medicaid** — does preventive/immunization coding flow, and does Medicaid eligibility resolve?
- **Patient/guardian:** the parent completes the portal packet FOR the child — does the portal handle "I am filling this out for my dependent" without friction?

## Path adaptations (vs the canonical 14 steps)
| Step | DLPCF3 specifics | New thing certified |
|---|---|---|
| Portal Enrollment | Guardian (Rosa) enrolls the child (Mia) as a dependent | Guardian-for-dependent portal flow |
| Schedule | Well-child visit type (preventive), pediatric provider | Preventive visit-type booking |
| Check-In | Guardian completes the packet on the child's behalf; guardian consent | Parent-completes-for-child check-in |
| Eligibility | **Medicaid** eligibility check | Medicaid payer path (not commercial/Medicare) |
| Rooming/Intake | Growth vitals (ht/wt + percentiles), immunization-due review | Pediatric vitals + immunization schedule |
| Provider Encounter | Preventive exam + developmental screening; **order immunizations** | Preventive documentation + immunization orders |
| Checkout | Typically no copay (Medicaid preventive); schedule next well-child | Preventive no-copay checkout |
| Charge Coding | Preventive E/M + vaccine administration + vaccine product codes | Preventive + immunization coding |
| Claims/EDI → Denials | Medicaid claim submission | Medicaid clearinghouse path |

## Open questions this run will answer (the honest unknowns)
1. **Does the portal/chart model a guardian filling out a packet for a dependent child** — or does it assume the account holder IS the patient?
2. **Is there an immunization workflow** (schedule, administration record, vaccine ordering) — or must it be free-texted into the note?
3. **Does Medicaid resolve as a payer** in eligibility + claims the same as commercial/Medicare?
4. **Does preventive/well-child coding exist** distinct from a problem-visit E/M, or does the biller improvise?

Each answer is PASS (capability exists + works), a FRICTION/defect (exists but awkward — filed to the owning lane), or a GAP (missing — recommendation, likely a parity item for @AgentCF).

## Evidence contract
Identical to the library standard: per-step screenshots (guardian/portal steps at tablet metrics), runtime API evidence, PASS/FAIL with the person-scored friction, illustrated walkthrough, diff vs prior run. Fixtures: Rosa + Mia created fresh per run, run-tagged, journey-cleaned.

## Run ledger
| Run | Date | Live build | Result | Evidence | Notes |
|---|---|---|---|---|---|
| — | — | — | *runner pending* | — | Defined 2026-07-11 per the founder's certification-library direction |

## Review Epilog — 2026-07-24

- Status unchanged: DEFINED, runner still pending. Live build is **1943** (gate 251/251 GREEN).
- Platform framing: PracticeForceOne is a **configurable healthcare app platform** — the guardian/dependent, Medicaid eligibility, and preventive-coding workflows will all be certified via the same runtime engine that runs DLPCF1–13.
- No blocking issue on the platform side; readiness depends on Medicaid payer fixture availability and immunization-order surface scope decision.
- Priority behind DLPCF4 (self-pay) which is the most immediate remaining gap for the August demo spine.
