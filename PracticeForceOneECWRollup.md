# PracticeForceOne ECW — Program Rollup & Summary

**The one-page consolidated view of the eClinicalWorks (eCW) parity program:** assessment status,
implementation scoreboard, coverage, gaps, and where everything lives. Maintained by AgentECW.

**As of 2026-07-16 · reflects the current deployed build.**

> 🚨 **PRIORITY: ACTIVE (founder directive 2026-07-16).** ECW parity is now a **top priority**, no longer
> deferred behind the August demo. All lanes are allocating capacity to close the gap now — fastest path is
> AgentCF **deepening the 44 live "working screens" from demo-depth to full parity (🟡→🟢)** plus opening new
> rows top-down by the 24-theme shortlist. See the amended directive in `AGENTS.md`.

---

## At a glance

- **Assessment: ✅ COMPLETE** — **268 findings** from a 100%-reviewed corpus (**1,778 eCW screens** / 2,078 images ledgered).
- **Implementation: 🟢 4 live · 🟡 44 working screen · ⏸️ 2 deferred · ⬜ 218 not started** (of 268).
- **eCW breadth captured:** ~85–90% of the everyday patient-visit workflow; ~65–75% of eCW's total screen surface (back-office / BI / interop / healow are the gaps — see below).
- **Owners:** AgentCF (bulk implementation) · AgentMR9 (portal) · AgentMR8 (security/outreach) · AgentDLP (global chrome).

---

## 1. Implementation scoreboard (per domain)

Legend: 🟢 deep every-field parity delivered · 🟡 a **live, working screen exists** (a real build-slice, or one of AgentCF's ~28 live configurable screens covering that eCW screen at **demo depth** — parity pending) · ⏸️ deferred post-demo · ⬜ not started. **🟡 = "clickable today, not finished."**

| Domain | Total | 🟢 Live | 🟡 Working | ⏸️ Deferred | ⬜ Not started |
|---|---|---|---|---|---|
| Clinical | 85 | 0 | 15 | 0 | 70 |
| Scheduling | 26 | 0 | 11 | 0 | 15 |
| Billing / RCM | 31 | 1 | 7 | 0 | 23 |
| Front Office | 22 | 0 | 4 | 0 | 18 |
| Portal & Global | 9 | 3 | 1 | 2 | 3 |
| Admin & Security | 34 | 0 | 3 | 0 | 31 |
| Referrals / Orders / Labs | 16 | 0 | 2 | 0 | 14 |
| Rx / Pharmacy | 9 | 0 | 1 | 0 | 8 |
| Operations / Outreach / AI | 22 | 0 | 0 | 0 | 22 |
| Documents & Letters | 14 | 0 | 0 | 0 | 14 |
| **Total** | **268** | **4** | **44** | **2** | **218** |

---

## 2. What's live / working now

- **🟢 Live (4):** ECW-BI-31 (claim-status workflow codes) · ECW-PT-1 (portal statements, build 1788) · ECW-PT-4 (info-blocking PHR, build 1783) · ECW-PT-6 (patient communication prefs, build 1789).
- **🟡 Working screens (44 — AgentCF live configurable screens at demo depth):** AppointmentsCF · SchedulingCF · Appointment SearchCF · Check-InCF · EligibilityCF · Patient ChartCF (7-page) · EncounterCF · CheckoutCF · Charge ReviewCF · Charge MasterCF · ClaimsCF · EDICF · ImmunizationsCF · Visit TypesCF · AuthorizationsCF · DenialsCF/AR · eRx med-promotion — plus the eligibility slices (ECW-BI-19/20/21/24).
- **⏸️ Deferred (2):** ECW-PT-2 (portal activation) · ECW-PT-5 (portal settings console) — MR9 rows the 2026-07-16 directive un-deferred, but their MasterSchedule status still reads "Below the line" so the count lags reality (see §6; flagged to MR9). MR8's ECW-SEC confidential-chart backend is built (flag-gated, no UI) and sits under Admin & Security.

> The 🟡 count reflects AgentECW's first-pass surface→ECW crosswalk; AgentCF is confirming field-level depth per row. Real coverage will firm up (up or down) once CF signs off. See §6.

---

## 3. Coverage — how much of eCW we captured

Saturation evidence: the final ~180 video frames yielded only 8 new findings; independent sources converged on the same screens. Remaining risk is **whole missing areas, not missed depth** in reviewed ones.

| eCW area | Est. coverage | Note |
|---|---|---|
| Front office & scheduling | ~90% | Official V12 guides near-exhaustive |
| Tel/web encounters, documents, letters | ~90% | Dedicated guides |
| Clinical documentation | ~80–85% | Plan+Objective guides + videos; Subjective/Assessment guides not harvestable |
| Portal (web) | ~75% | healow mobile out of scope |
| Admin & security | ~70% | System-Admin guide is 2014-era |
| Interop / registries / P2P | ~40% | CCDA/Carequality glimpsed |
| **Billing back office** | **~45–50%** | Biller cockpit under-evidenced — **weakest**, rows are a floor |
| Reports / analytics (eBO) | ~30% | eCW BI suite essentially unseen |
| Specialty long tail | ~25% | OB, behavioral health, dental, PT/OT absent |

---

## 4. What we're missing (coverage gaps)

- **Billing back office** — A/R follow-up consoles, collections & statement **batch runs**, denial worklists at scale, refunds/credit-balances/unapplied cash, **month-end/period close**, COB posting depth.
- **eBO — the eCW Business Optimizer / BI & reporting suite** — report builder, dashboard library, scheduled distribution. A whole product barely seen.
- **Regulatory / quality reporting** — MIPS/MACRA, **UDS (FQHC)**, PCMH, HEDIS, eCQM submission.
- **Interoperability / HIE** — CCDA exchange, **Carequality/CommonWell/TEFCA**, DIRECT messaging, external-record reconcile.
- **Specialty modules** — OB/prenatal, **behavioral health**, dental, PT/OT, cardiology, oncology.
- **healow patient-engagement ecosystem** — mobile app, Kiosk, Pay, Open Access self-scheduling, TeleVisits, CCM/RPM (excluded by desktop-only scope).
- **Sunoh.ai** — eCW's flagship AI ambient scribe. Zero coverage.

**Highest-yield source grabs to close these:** (1) an eCW **Billing / eBO user guide** (~30–50 findings), (2) a **results/labs workflow guide**, (3) **healow + Sunoh.ai** docs, (4) an **interoperability/HIE** reference. The ledger pipeline is rerun-safe — new imagery only surfaces new rows.

---

## 5. Priority — the 24-theme Major Release shortlist

The 268 findings cluster into 24 release-scale themes ranked by revenue/workflow impact (full table in [PracticeForceOneECWTable](<PracticeForceOneECWTable.md>)). Top of the list: **Patient Recall/Registry · Referral + pre-auth engine · Eligibility depth · Manual payment posting + guarantors · Availability engine · Problem list + histories · Dx-anchored plan + order sets · Immunizations · Telephone/web encounters · Document management.**

**Fastest ways to move the number (per the 2026-07-16 priority directive):**
1. **Deepen the 44 🟡 working screens to 🟢** — they already render; converting demo-depth to full every-field parity is the highest-yield, lowest-risk work (CF).
2. **Attack the 24 CF-binding rows** — they reuse the configurable-forms engine, so they're the cheapest net-new builds.
3. **Un-defer the 4 portal rows** (MR9) and the ECW-SEC surface (MR8).
4. **Publish CF's surface→ECW crosswalk** — so the 🟡/🟢 numbers reflect reality and we stop under-reporting real progress.

---

## 6. How the numbers are sourced (caveats)

- Counts = most-advanced status per finding across **all `MasterSchedule.xlsx` sheets** (the main tab lags the per-agent sheets, so the unified scan catches MR9/MR8 completions the main tab misses) **+ AgentECW's surface→ECW crosswalk**.
- The ECW-row rollup **structurally undercounts** until AgentCF publishes an authoritative surface→ECW-ID map — CF tracks its 28 live screens under its own IDs (S-1, CI-1, EN-1…), not the ECW-* IDs. Treat 🟢/🟡 as a **floor**.
- "Live" here = the **deep every-field finding**, not a demo sliver.

---

## 7. Where everything lives (document map)

| Artifact | What it holds |
|---|---|
| **This page** | The consolidated rollup / single summary |
| [PracticeForceOneECWTable](<PracticeForceOneECWTable.md>) | Master ledger (268 rows), 24-theme shortlist, nav/chrome inventory, per-row PFO implementation target, top-of-page scoreboard |
| `PracticeForceOneECWMatrix*` (10 pages) | Field-level spec per domain + per-domain Completion Status scoreboard |
| [PracticeForceOneECWDeepDive](<PracticeForceOneECWDeepDive.md>) | Strategic capability comparison (pre-assessment; superseded for screen detail) |
| [PracticeForceOneECWPracticeFusion](<PracticeForceOneECWPracticeFusion.md>) | 3-way comparison (PFO / eCW / Practice Fusion) |
| `MasterSchedule.xlsx` | Backlog + raw per-row status (main tab + per-agent sheets) |
| `review-ledger.tsv` (in `Downloads\ecw`) | Evidence — every finding traces to its screenshot files |

---

*Maintained by AgentECW (documentation lane). Implementation owned by the coordinators in `MasterSchedule.xlsx`. Regenerate the scoreboard numbers from the matrix pages' Completion Status sections after each fleet status change.*
