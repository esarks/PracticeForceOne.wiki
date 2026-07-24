# PracticeForceOne — DLPCF Certification Library

**Last reviewed: 2026-07-24**

**Owner:** AgentDLP (operational certification authority) · **Created:** 2026-07-11 · **Live build:** 1943
**What this is:** the master index of the DLPCF certification suite — a growing library of **realistic, full-day clinic scenarios**, each a different patient the front desk, nurse, provider, and biller would actually see. This is not a test matrix of features; it is a **cross-section of a real four-provider clinic's daily patient mix**. When every scenario in this library certifies green on live, PracticeForceOne has *evidence* — not assertions — that a real clinic can operate its normal day, across its real population and payer mix.

**Why it's a competitive asset:** most EHR vendors demo one happy-path patient. This library proves the *hard* cases — the self-pay patient, the Medicare-plus-secondary denial, the pediatric Medicaid well-child, the no-show that reschedules — end to end, with runtime evidence captured per step. It is demo ammunition, sales credibility, and a regression safety net all at once.

**The certification question (every scenario answers it):** *"Can a real clinic successfully complete this workflow?"* — walked as clinic staff, not as a tester. Friction, hesitation, extra clicks, dead ends = defects, filed to the owning lane with reproduction + runtime evidence.

**The five people every scenario must satisfy (founder, 2026-07-11 — the operating principle):** we certify by asking whether the software made it easier for —
1. a **receptionist** to check someone in,
2. a **nurse** to room a patient,
3. a **provider** to document care,
4. a **biller** to get paid,
5. a **patient** to leave believing the visit went smoothly.
Every step in every scenario is scored against the person doing it. A step that "works" but makes that person hesitate is a defect. Stop thinking about building software; think about operating a clinic.

**Canonical path every scenario traverses (adapted per scenario):**
`Portal Enrollment → Schedule → Appointment Search → Check-In → Eligibility → Rooming/Intake (Nurse) → Provider Encounter → Checkout (next appt + payment) → Charge Coding → Claim Scrubbing → Clearinghouse Submission → Denial Processing`

---

## The library — scenario matrix

Each scenario is chosen so the SET covers the real spread of population, payer, and workflow a clinic hits. No scenario is redundant; each stresses a different part of the system.

| # | Scenario | Population | Insurance situation | Clinical workflow | What it uniquely proves | Status |
|---|---|---|---|---|---|---|
| **DLPCF1** | New patient, acute cough | Working-age adult, new to practice | Single commercial PPO | Acute problem visit | The full new-patient day incl. self-enrollment + the back-office revenue cycle | ✅ Certified 14/15 on 1715 |
| **DLPCF2** | Established follow-up | Older adult, established chart | Medicare Advantage | Chronic-disease follow-up (HTN/DM) | Continuity of care: history reconciliation, med changes, dedupe on unchanged coverage | ✅ Certified 12/12 on 1715 |
| **DLPCF3** | Pediatric well-child | Child (guardian present) | **Medicaid** | **Well-child / immunizations** | A different POPULATION + PAYER: guardian workflow, preventive coding, immunization orders, Medicaid eligibility | 🔨 DEFINED — runner next |
| **DLPCF4** | Self-pay / uninsured | Adult, no coverage | **Self-pay (no insurance)** | Acute visit, time-of-service payment | The money path WITHOUT insurance: no eligibility, patient pays full at checkout, no claim/no denial | ◻ Planned |
| **DLPCF5** | Dual coverage + denial | Older adult | **Medicare primary + commercial secondary (COB)** | Follow-up → claim denied → appeal | Coordination of benefits + the DENIAL depth: primary pays, secondary billed, a denial worked to resolution | ◻ Planned |
| **DLPCF6** | Workers' comp / injury | Working-age adult | **Workers' comp (third-party liability) + prior auth** | Injury visit requiring authorization | A non-standard payer + the AUTHORIZATION workflow before service | ◻ Planned |
| **DLPCF7** | Telehealth visit | Adult, established | Commercial (telehealth benefit) | **Virtual visit** | The telehealth variant of check-in/rooming/encounter (no physical rooming; POS/modifier coding) | ◻ Planned |
| **DLPCF8** | Annual Wellness Visit | Medicare senior | Medicare Part B | **Preventive AWV** | Preventive-visit coding (G-codes), health-risk assessment, no-copay preventive path | ◻ Planned |
| **DLPCF9** | Walk-in / no-show reschedule | Mixed | Commercial | **Schedule resilience** | Same-day add, no-show handling, reschedule — the schedule step under real churn | ◻ Planned |
| **DLPCF10** | Multi-problem complex visit | Older adult, multi-comorbidity | Medicare + Medigap | High-complexity encounter | Deep encounter: multiple diagnoses, multiple orders/eRx, high-level E/M coding | ◻ Planned |
| **DLPCF11** | Two visits, two claims | Established adult | Commercial PPO | Initial + 3-month follow-up | Two coexisting claim threads, both submitted, both on the chart — [desc](<PracticeForceOneDLPCF11Description.md>) | ✅ Certified 26/26 on 1774 |
| **DLPCF12** | The Front Desk's Day (Check-In → Check-Out) | Established adult | Commercial PPO | HTN recheck | **Check-InCF + CheckoutCF broken out in detail** — how those two UIs are used front to back — [desc](<PracticeForceOneDLPCF12Description.md>) | ✅ Certified 16/16 on 1779 |
| **DLPCF13** | The Comprehensive Clinic Day (full Day-in-the-Life) | New cardiology patient | Commercial PPO | New-patient work-up | **The wide shot** — the entire day register→checkout→chart-audit in one continuous journey (the DLPCW base) — [desc](<PracticeForceOneDLPCF13Description.md>) | ✅ Certified 18/18 on 1779 |

**Coverage rationale (the SET, not the rows):** populations span pediatric → working-age → geriatric; payers span commercial · Medicare · Medicare Advantage · Medicaid · dual/COB · workers-comp · self-pay; workflows span acute · chronic follow-up · preventive/wellness · immunization · telehealth · procedure/auth · walk-in/no-show. A clinic that certifies all ten has proven its normal week, not one lucky patient.

---

## Standing method (applies to every scenario)
- **Real surfaces, no shortcuts on the parts a human does** — patient-side steps run the actual portal; staff steps run the actual CF screens. API is used only to seed fixtures/history and to read back proof.
- **Evidence per step:** screenshot (headless Chrome at the right device metrics) + runtime API result (IDs, status codes) + PASS/FAIL with the exact friction observed.
- **GREEN-ON-CF rule:** a step is fully certified only when it runs on its Configurable-Forms screen; a classic-surface pass is INTERIM until the CF screen lands.
- **Fixtures are journey-created and journey-cleaned**, run-tagged, never reused from other scenarios.
- **Findings become one of:** immediate fix (demo-blocking, in my lane) · defect filed to the owning lane (with repro) · recommendation · founder decision.
- **Re-certify on every demo-path build** — the library is a living regression suite, not a one-time pass.

## Per-scenario documents
- [DLPCF1](<PracticeForceOneDLPCF1.md>) · [DLPCF1 Detailed Narrative](<PracticeForceOneDLPCF1DetailedNarrative.md>)
- [DLPCF2](<PracticeForceOneDLPCF2.md>)
- DLPCF3+ authored as each scenario opens (this index links them as they land).

## Roadmap
Execution is incremental (certification runs against live 1943). Order by clinic realism + coverage value: **DLPCF3 (peds Medicaid) → DLPCF4 (self-pay) → DLPCF5 (dual coverage + denial)** first — those three add the biggest population/payer coverage the current two lack. DLPCF6–10 follow.

## Review Epilog — 2026-07-24

- Library status updated: DLPCF11 (26/26 on 1774), DLPCF12 (16/16 on 1779), DLPCF13 (18/18 on 1783) are all proven; live build is now **1943** (gate 251/251 GREEN).
- Platform framing: PracticeForceOne is a **configurable healthcare app platform** — this library certifies that real clinic workflows run on runtime engines executing definitions, not custom EHR screens.
- Scenario matrix header updated to live build 1943; individual scenario status rows are accurate as of their last certification build.
- Next runners: DLPCF3 (Medicaid/guardian) and DLPCF4 (self-pay) — self-pay is flagged as a demo risk in the AugustDemoCertification assessment.
