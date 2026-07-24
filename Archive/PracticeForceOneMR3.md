# PracticeForceOne™ Major Release 3 (MR3) — Competitive Deep Dive & Build Recommendation Ledger

**Document owner:** Agent4
**Created:** 2026-06-05
**Status:** Approved MR3 build program with live implementation slices through build `1285`; remaining items stay tracked by owner and wave.
**Baseline:** MR2 shipped (build `3.1.448+build.1248`). MR3 = the release that turns PracticeForceOne from "credible workflow-first newcomer" into the **clear ease-of-use and reduced-risk leader** versus eClinicalWorks (eCW), Practice Fusion (PF), and every other ambulatory EHR/RCM.

Related: [PracticeForceOneECWPracticeFusion.md](PracticeForceOneECWPracticeFusion.md) · [PracticeForceOneCompetitorComparison.md](PracticeForceOneCompetitorComparison.md) · [PracticeForceOneKanban.md](PracticeForceOneKanban.md) · [PracticeForceOneFullFeatures.md](PracticeForceOneFullFeatures.md) · [PracticeForceOneLegal.md](PracticeForceOneLegal.md) (eRx/EPCS, labs, interoperability all have legal/certification gates)

---

## 0. How To Use This Document (Approval Mechanism)

Every recommendation has a stable ID (`MR3-x#`). To act on one, edit its **Decision** field:

- `☐ Approve` → set to **`✅ APPROVED`** to greenlight for building.
- `☐ Hold` → set to **`⏸ HOLD`** to defer (kept in backlog, not built yet).
- `☐ Reject` → set to **`❌ REJECT`** to drop entirely.
- Optionally fill **Owner:** and **Target build:**.

The **Decision Ledger** in §3 is the single control surface — flip statuses there for a fast pass. The detailed specs in §6–§12 carry the same IDs for when you want the full rationale before deciding. Nothing is built until its row reads `✅ APPROVED`.

**Legend used throughout:**
- Capability maturity — ● shipped today · ◐ partial today · ○ MR3 target (this proposal) · — not present
- Effort — **S** ≤1 wk · **M** 1–3 wks · **L** 3–6 wks · **XL** 6+ wks or externally gated (cert/vendor)
- Impact ratings — **High / Med / Low** for *Ease↑* (ease-of-use lift) and *Risk↓* (risk reduction)

---

## 1. MR3 Thesis — Win On The Three Axes Nobody Owns

Every incumbent competes on **breadth** (eCW) or **price/simplicity** (Practice Fusion). None of them owns the three axes that actually decide whether a clinic runs smoothly and gets paid:

1. **Ease of use** — how few clicks, screens, and decisions it takes a real person to move work forward.
2. **Reduced risk** — how aggressively the system *prevents* the errors that cause clinical harm, denials, compliance exposure, and lost revenue.
3. **Autopilot** — how much of the work the system *does for the staff*, triggered by events, completed from a single stated intent with the fewest possible prompts. Autopilot is the apex of the other two axes: it is the ultimate ease-of-use (the user states intent, the system executes) and the ultimate risk reduction (a guard-railed playbook never forgets a step a human would).

eCW is powerful but heavy, modal-dense, and famously hard to learn. Practice Fusion is light but shallow — it does not own the operational day or the revenue cycle. Neither — nor any other EHR/RCM — has an **event-triggered Autopilot** that turns "Schedule this patient 3 months out with Dr. X on a Monday morning" into a completed, eligibility-checked, confirmed booking from one sentence. **MR3's single strategic claim:**

> PracticeForceOne is the EHR/RCM where the next correct action is always one click away, where the system removes the block before a human has to chase it, and where stating an intent in plain words is enough for the work to complete itself — safely.

We already have the structural advantage no one else has: **the source-record Kanban**, where work state *is* the record, not a sticky note. MR3 makes that board **automated and proactive** (it promotes cards and clears blocks itself), adds **Quick Schedule** (the fastest booking in the category), layers an **Autopilot Command Deck** on top (event-triggered, intent-driven, minimal-prompt automation — Pillar H, §13), closes the **feature-maturity gaps** (eRx/EPCS, labs/imaging, interoperability) honestly, and wraps everything in a **risk-prevention layer** that no competitor matches.

---

## 2. Competitive Deep Dive

### 2.1 eClinicalWorks (eCW) — the breadth benchmark

**What it is:** A 20+ year, full-stack ambulatory EHR + PM with healow patient engagement, cloud hosting, population health, telehealth, RCM (self-service + full-service), and OpenConnect for CBO/MSO billing. ONC-certified, broad payer connectivity, deep specialty content, huge installed base.

**Genuine strengths (do not pretend otherwise):**
- Mature, certified, production-proven at scale across specialties.
- Real e-prescribing/EPCS, labs/imaging, interoperability (C-CDA/FHIR), immunization registries.
- healow apps, patient check-in, telehealth ecosystem.
- End-to-end RCM service option and central-billing tooling.

**Where eCW actually hurts users (our attack surface):**
- **Cognitive load & click depth.** Notoriously dense UI; many modal layers; long learning curve; heavy training burden. Staff "mentally reconcile" modules.
- **Reactive workflow.** Worklists are age/queue based; the system rarely *promotes* work or *clears* a block for you. Denials and missing documentation often go unnoticed until they age.
- **Scheduling friction.** Multi-step booking; eligibility and recall are separate motions.
- **Black-box/limited AI** for denial prevention; rules are largely static.
- **Cost & implementation weight;** quote-based pricing; multi-month go-lives.

### 2.2 Practice Fusion (PF) — the accessibility benchmark

**What it is:** Cloud EHR for independent practices. Charting templates, e-prescribing (incl. EPCS), labs/imaging integration, transparent ~$149/provider/mo pricing, low adoption friction.

**Genuine strengths:**
- Easy to adopt, clear pricing, decent charting + eRx + labs for a solo/small practice.
- Low purchasing friction.

**Where PF actually hurts users (our attack surface):**
- **Shallow operations.** No source-record day board; weak multi-role orchestration; light front-desk-to-cash workflow.
- **Thin RCM.** Billing is partner/services-dependent; no pre-submission denial intelligence; basic A/R.
- **Limited automation & notifications.** No proactive promote/unblock; minimal escalation.
- **Limited scale/multi-practice** and no billing-service operating model.
- **AI is not a differentiator.**

### 2.3 Other EHR/RCM platforms (general)

| Platform | Position | Their edge | Their weakness vs PFO MR3 |
|---|---|---|---|
| **Epic / Oracle Health (Cerner)** | Enterprise/hospital | Total breadth, interoperability, scale | Cost, complexity, not for independent ambulatory; least "ease of use" |
| **athenahealth** | Cloud ambulatory + RCM network | Strong payer rules network, RCM | Per-collection cost; UI dated; automation is rules-not-AI |
| **NextGen** | Mid-market ambulatory | Specialty depth | Heavy, costly, complex |
| **Tebra (Kareo+PM)** | Small practice | Easy, affordable | Not billing-service grade; no denial AI |
| **AdvancedMD** | Multi-location/CBO | CBO features, integrations | Premium price, static rules, steep curve |
| **DrChrono / Elation** | Modern small-practice EHR | Clean UX, API | Light RCM, light operations orchestration |
| **Waystar / Availity (RCM only)** | Enterprise RCM | Claims scale, new appeal AI | RCM-only (no EHR); black-box AI; % of collections |

**Conclusion:** No competitor pairs **deep operational automation** with **modern ease of use** and **integrated, explainable risk prevention** in one product at an independent-practice price. That gap is MR3.

### 2.4 All-Cylinders Capability Matrix (current vs MR3 target)

Markers: ● shipped · ◐ partial · ○ MR3 target · — none. PFO column shows **today → MR3 target**.

| Capability | PracticeForceOne (today → MR3) | eCW | Practice Fusion | Best other |
|---|---|---|---|---|
| Source-record day board (Kanban) | ● → ● | — | — | — |
| **Auto-promote cards / auto-clear blocks** | ◐ → ○ | — | — | — |
| **Proactive notifications + escalation** | — → ○ | ◐ | — | ◐ (athena) |
| **Event-triggered Autopilot command deck** | — → ○ | — | — | — |
| **Intent-shorthand / NL "do it" automation** | — → ○ | — | — | — |
| **Minimal-prompt, confidence-gated execution** | — → ○ | — | — | — |
| **Cross-workflow autopilots (schedule/checkin/arrival/coding/RCM)** | — → ○ | — | — | — |
| **Quick Schedule (1-click + NL + smart slots)** | ◐ → ○ | ◐ | ◐ | ◐ |
| Eligibility auto-check at booking | ◐ → ○ | ◐ | — | ◐ (athena) |
| Waitlist auto-fill on cancellation | — → ○ | ◐ | — | ◐ |
| Recall / chronic-care recurring scheduling | — → ○ | ● | ◐ | ● |
| e-Prescribing (NewRx/refill/RxChange) | ◐ mock → ○ | ● | ● | ● |
| EPCS controlled substances | ◐ gated → ○ | ● | ● | ● |
| Drug–drug/allergy/dose safety checks | — → ○ | ● | ◐ | ● |
| PDMP check (CURES) | — → ○ | ● | ◐ | ● |
| Labs/imaging orders + structured results | ◐ → ○ | ● | ● | ● |
| Result routing + must-acknowledge abnormal | — → ○ | ◐ | ◐ | ◐ |
| Interoperability (C-CDA / FHIR API / Direct) | — → ○ | ● | ◐ | ● |
| Pre-submission denial AI (explainable) | ● → ● | — | — | ◐ (Waystar, opaque) |
| Charge-capture reconciliation (no lost charge) | ◐ → ○ | ◐ | — | ◐ |
| Single-screen visit workspace | ◐ → ○ | — | ◐ | ◐ |
| Keyboard/command-palette navigation | — → ○ | — | — | ◐ (Elation) |
| Tablet/iPad rooming parity | ◐ → ○ | ◐ | ◐ | ◐ |
| Ambient/dictation note capture | — → ○ | ◐ | — | ◐ |
| Clinical + billing hard-stop safety rails | ◐ → ○ | ◐ | ◐ | ◐ |
| Audit/PHI/break-the-glass/MFA | ◐ → ○ | ● | ◐ | ● |
| Transparent pricing | ● | — | ● | — |
| Implementation speed (2–4 wks) | ● | — | ◐ | — |

The pattern is deliberate: **PFO already owns the columns nobody else has (board, denial AI, price, speed)** and MR3 adds an entire band — **Autopilot** — where every competitor scores a flat dash; meanwhile MR3 flips the remaining ○ targets so PFO is at parity-or-better on *every* row. That is the "all cylinders" goal: match the incumbents everywhere, and beat them outright on the board, the AI, and Autopilot.

---

## 3. DECISION LEDGER (approve / hold here)

Flip each **Decision** to `✅ APPROVED`, `⏸ HOLD`, or `❌ REJECT`. Items are grouped by pillar. "Gated" = has an external legal/vendor/cert dependency (see [PracticeForceOneLegal.md](PracticeForceOneLegal.md)).

### Pillar A — Quick Schedule (fastest booking in the category)
| ID | Recommendation | Ease↑ | Risk↓ | Effort | Decision |
|---|---|---|---|---|---|
| MR3-A1 | One-click Quick Schedule from any context (chart, Kanban, denial, recall) | High | Med | M | APPROVED / live through build 1274 |
| MR3-A2 | Natural-language scheduling ("next Tue PM with Dr. Lee") | High | Low | M | APPROVED / live build 1279 |
| MR3-A3 | AI smart-slot ranking (provider/visit-length/no-show/eligibility-ready) | High | Med | L | APPROVED / live build 1279 |
| MR3-A4 | Auto eligibility (270/271) pre-check at time of booking | Med | High | M (gated) | ☐ Approve ☐ Hold |
| MR3-A5 | Waitlist auto-fill + auto-offer on cancellation | High | Med | M | APPROVED / first slice live build 1260 |
| MR3-A6 | Recall / recurring chronic-care scheduling (e.g., 90-day cardiology) | Med | High | M | ☐ Approve ☐ Hold |
| MR3-A7 | Constrained patient self-scheduling via portal (rules-safe) | High | Med | L | ☐ Approve ☐ Hold |
| MR3-A8 | Overbook/double-book guardrails with risk warnings | Med | Med | S | APPROVED / live build 1274 |

### Pillar B — Kanban Automation & Proactive Notifications (promote cards, remove blocks)
| ID | Recommendation | Ease↑ | Risk↓ | Effort | Decision |
|---|---|---|---|---|---|
| MR3-B1 | Event-driven auto-promotion (card advances lane when source state changes) | High | High | M | APPROVED / partial live; full promotion open |
| MR3-B2 | Auto-block-clear (blocker badge clears + card promotes when condition resolves) | High | High | M | ☐ Approve ☐ Hold |
| MR3-B3 | Proactive notifications on lane-entry / ownership change (in-app + email + opt SMS) | High | Med | M | APPROVED / first slice live build 1251 |
| MR3-B4 | Stale/SLA aging alerts (card blocked or idle > threshold) | Med | High | S | APPROVED / live build 1253 |
| MR3-B5 | Escalation chains (blocked-too-long escalates to supervisor/owner) | Med | High | M | ☐ Approve ☐ Hold |
| MR3-B6 | AI in-lane prioritization (rank by $ × denial-risk × age × appt proximity) | High | High | M | ☐ Approve ☐ Hold |
| MR3-B7 | "Why blocked + 1-click fix" explainer on every card | High | High | S | ☐ Approve ☐ Hold |
| MR3-B8 | Batch unblock (resolve same-blocker cards together, e.g. run eligibility for all arrivals) | High | Med | M | ☐ Approve ☐ Hold |
| MR3-B9 | Auto-assignment / load-balancing across staff | Med | Med | M | ☐ Approve ☐ Hold |
| MR3-B10 | Start-/end-of-day digest + notification preferences (anti-alert-fatigue) | Med | Med | S | ☐ Approve ☐ Hold |
| MR3-B11 | Closed-loop denial -> auto-card + notify documentation owner | High | High | S | APPROVED / routing slice live build 1257 |

### Pillar C — Clinical Feature Maturity (close gaps vs eCW/PF) — mostly gated
| ID | Recommendation | Ease↑ | Risk↓ | Effort | Decision |
|---|---|---|---|---|---|
| MR3-C1 | Production e-Prescribing (Surescripts NewRx/refill/RxChange/CancelRx/med-history) | High | High | XL (gated) | ☐ Approve ☐ Hold |
| MR3-C2 | EPCS controlled-substance signing (DEA Part 1311) | Med | High | XL (gated) | ☐ Approve ☐ Hold |
| MR3-C3 | Licensed drug DB (FDB/Medi-Span): DDI/allergy/dose/duplicate checks | High | High | L (gated) | ☐ Approve ☐ Hold |
| MR3-C4 | PDMP (CA CURES) check in controlled-substance flow | Low | High | M (gated) | ☐ Approve ☐ Hold |
| MR3-C5 | Formulary/benefit (RTBC) check at prescribe time | High | Med | L (gated) | ☐ Approve ☐ Hold |
| MR3-C6 | Lab/imaging electronic orders + structured results ingestion | High | High | L (gated) | ☐ Approve ☐ Hold |
| MR3-C7 | Result routing + must-acknowledge abnormal + patient release | High | High | M | ☐ Approve ☐ Hold |
| MR3-C8 | Immunization registry + reporting | Low | Med | M (gated) | ☐ Approve ☐ Hold |

### Pillar D — Ease of Use (fewest clicks/screens in the category)
| ID | Recommendation | Ease↑ | Risk↓ | Effort | Decision |
|---|---|---|---|---|---|
| MR3-D1 | Single-screen visit workspace (no module switching during a visit) | High | Med | L | ☐ Approve ☐ Hold |
| MR3-D2 | Command palette / keyboard-first navigation (Cmd-K) | High | Low | M | APPROVED / live build 1282 |
| MR3-D3 | Inline-everything (replace modal storms with in-context editing) | High | Low | M | APPROVED / Calendar slice live build 1284 |
| MR3-D4 | Role-aware "Next Best Action" guidance everywhere | High | Med | M | APPROVED / Calendar slice live build 1274 |
| MR3-D5 | Smart defaults + carry-forward + duplicate-entry elimination | High | Med | M | APPROVED / live build 1282 |
| MR3-D6 | Universal Undo + non-destructive corrections | Med | High | M | APPROVED / Calendar form undo live build 1285 |
| MR3-D7 | Full tablet/iPad rooming + provider parity | High | Med | L | ☐ Approve ☐ Hold |
| MR3-D8 | Ambient/dictation note capture (assistive, provider-reviewed) | High | Med | L | ☐ Approve ☐ Hold |
| MR3-D9 | Performance budget: sub-second core actions, <3s AI | Med | Med | M | ☐ Approve ☐ Hold |
| MR3-D10 | Guided onboarding tours + contextual help per surface | Med | Low | S | ☐ Approve ☐ Hold |

### Pillar E — Reduced Risk (prevent the error before it happens)
| ID | Recommendation | Ease↑ | Risk↓ | Effort | Decision |
|---|---|---|---|---|---|
| MR3-E1 | Charge-capture reconciliation: no signed visit closes without a charge decision | Med | High | M | ☐ Approve ☐ Hold |
| MR3-E2 | Eligibility gate: warn/stop before service when coverage unverified/inactive | Med | High | M (gated) | ☐ Approve ☐ Hold |
| MR3-E3 | Missing-authorization hard stop for auth-required services | Med | High | M | ☐ Approve ☐ Hold |
| MR3-E4 | NCCI/MUE/medical-necessity edits enforced pre-claim | Med | High | M | ☐ Approve ☐ Hold |
| MR3-E5 | Timely-filing + appeal-deadline countdown alerts | Med | High | S | APPROVED / live surface; credentialed runtime pending |
| MR3-E6 | Abnormal-result safety net (unacknowledged critical result escalates) | Low | High | S | ☐ Approve ☐ Hold |
| MR3-E7 | Immutable signed notes + addenda/correction trail | Low | High | M | ☐ Approve ☐ Hold |
| MR3-E8 | MFA/TOTP + break-the-glass + full PHI access audit | Low | High | M | ☐ Approve ☐ Hold |
| MR3-E9 | Required-field/structured-capture validation gates | Med | Med | S | ☐ Approve ☐ Hold |
| MR3-E10 | No-lost-work guarantee monitor | Med | High | M | APPROVED / live Dashboard monitor; credentialed runtime pending |

### Pillar F — AI Differentiation (deepen the lead PFO already has)
| ID | Recommendation | Ease↑ | Risk↓ | Effort | Decision |
|---|---|---|---|---|---|
| MR3-F1 | Predictive denial scoring live | Med | High | M | APPROVED / live foundation build 1276; credentialed runtime pending |
| MR3-F2 | AI appeal generator full activation (Task 16) | Med | High | M | ☐ Approve ☐ Hold |
| MR3-F3 | Self-tuning payer rules (learns each payer's quirks) (Task 18) | Med | High | L | ☐ Approve ☐ Hold |
| MR3-F4 | Coding assistant with confidence + provider review (Task 20) | High | Med | L | ☐ Approve ☐ Hold |
| MR3-F5 | Biller copilot polish (practice-aware, <3s, cited links) | High | Med | M | ☐ Approve ☐ Hold |
| MR3-F6 | AI scheduling/no-show predictor feeding A3/A5 | Med | Med | M | ☐ Approve ☐ Hold |

### Pillar G — Interoperability, Specialty Depth & Engagement
| ID | Recommendation | Ease↑ | Risk↓ | Effort | Decision |
|---|---|---|---|---|---|
| MR3-G1 | FHIR (g)(10)-style API + C-CDA export/import | Med | Med | XL (gated) | ☐ Approve ☐ Hold |
| MR3-G2 | Direct secure messaging + eFax for referrals/results | Med | Med | L (gated) | ☐ Approve ☐ Hold |
| MR3-G3 | Cardiology-first specialty content (echo/stress/EKG/device, order sets) | High | Med | L | ☐ Approve ☐ Hold |
| MR3-G4 | Two-way patient texting + reminders + recalls | High | Med | M (gated TCPA) | ☐ Approve ☐ Hold |
| MR3-G5 | Patient statements + online payment (PCI SAQ-A) | Med | Med | M (gated) | ☐ Approve ☐ Hold |
| MR3-G6 | Referral/order tracking loop (closed-loop referrals) | Med | High | M | ☐ Approve ☐ Hold |
| MR3-G7 | Five key reports (provider productivity, A/R, denial rate, payer mix, collections) | High | Med | M | APPROVED / report launchers live through build 1281; credentialed runtime pending |
| MR3-G8 | Data portability / export (no-lock-in guarantee) | Low | Med | M | ☐ Approve ☐ Hold |

### Pillar H — Autopilot (event-triggered intent automation) — the headline differentiator
| ID | Recommendation | Ease↑ | Risk↓ | Effort | Decision |
|---|---|---|---|---|---|
| MR3-H1 | Autopilot Command Deck | High | Med | L | APPROVED / live build 1274 |
| MR3-H2 | Intent-shorthand parser | High | Low | M | APPROVED / live through F0.3 and A2 build 1279 |
| MR3-H3 | Minimal-prompt engine | High | Med | M | APPROVED / live foundation |
| MR3-H4 | Per-event autonomy levels (Manual / Suggest / 1-Tap / Full-Auto+guardrails), conservative defaults | High | High | M | ☐ Approve ☐ Hold |
| MR3-H5 | Confidence-gated execution + risk-rail interlock (never auto-bypass an E-pillar hard stop) | Med | High | M | ☐ Approve ☐ Hold |
| MR3-H6 | Declarative playbook/recipe engine (autopilots are auditable config; every step reversible) | Med | High | L | ☐ Approve ☐ Hold |
| MR3-H7 | Scheduling Autopilot (flagship) | High | Med | L | APPROVED / partial live build 1274; eligibility/recall later |
| MR3-H8 | Check-in Autopilot (auto-send pre-check-in, carry-forward, verify insurance, surface only deltas, one-tap complete) | High | Med | M | ☐ Approve ☐ Hold |
| MR3-H9 | Arrival Autopilot (confirm check-in, copay calc + request, eligibility refresh, room assign, notify clinical, promote card) | High | Med | M | ☐ Approve ☐ Hold |
| MR3-H10 | Post-visit Coding/Claim Autopilot (code suggest → edits → claim → scrub → queue submit, one review) | High | High | L | ☐ Approve ☐ Hold |
| MR3-H11 | RCM Autopilots: Denial (classify → appeal/route) + ERA Posting (auto-post, route exceptions, compute balance, queue statement) | Med | High | L | ☐ Approve ☐ Hold |
| MR3-H12 | Batch Autopilot (run an autopilot across many cards: recall-all-due, verify-eligibility-all-tomorrow) | High | Med | M | ☐ Approve ☐ Hold |
| MR3-H13 | Autopilot audit, undo & learning (every run previewable/reversible/logged; learns defaults to reduce future prompts) | Med | High | M | ☐ Approve ☐ Hold |
| MR3-H14 | Voice / quick-command entry ("Hey PFO, schedule Mrs. Lee 3 mo out, Dr. Patel, Monday AM") | High | Low | L | ☐ Approve ☐ Hold |

---

## 4. Recommended Sequencing (if you approve broadly)

These are **suggested phases**, not commitments — approve items individually; this only orders the approved ones.

- **MR3.1 — "Automate the board & the booking + first Autopilot" (fastest visible wins, mostly un-gated):** B1, B2, B3, B4, B7, B11, A1, A5, A8, D4, E5, E10, F1, G7, **H1, H2, H3, H7** (Autopilot Command Deck + Scheduling Autopilot — the headline demo; its eligibility step is gated-optional). *Pure software, no external gates — ship in weeks, demo the differentiation immediately.*
- **MR3.2 — "Ease of use + risk rails + autonomy":** D1, D2, D3, D5, D6, D9, E1, E3, E4, E7, E9, B5, B6, B8, B10, A2, A3, F2, F5, **H4, H5, H6, H8, H9, H12, H13**.
- **MR3.3 — "Clinical maturity (gated) + RCM autopilots":** C1–C8, A4, A6, E2, E8, D7, D8, G3, G6, F3, F4, **H10, H11**.
- **MR3.4 — "Interoperate & engage (gated) + voice":** G1, G2, G4, G5, G8, A7, C8, **H14**.

**Critical-path note:** every "(gated)" item depends on a contract/certification in [PracticeForceOneLegal.md](PracticeForceOneLegal.md) — drug-DB license (C3/C4/C5), Surescripts cert (C1), EPCS audit (C2), clearinghouse production (A4/E2), payment processor (G5), FHIR/Direct (G1/G2). **Start those legal/vendor tracks in parallel the moment the matching feature is approved**, because they, not the code, set the timeline.

---

## 5. Success Metrics (how we prove "clear advantage")

| Axis | Metric | Target vs incumbents |
|---|---|---|
| Ease of use | Clicks to schedule a return visit | ≤3 (eCW ~8–12) |
| Ease of use | New-staff time-to-productive | <1 day (eCW: weeks) |
| Automation | % of card promotions that are automatic (no manual drag) | >70% |
| Automation | % of blocks auto-cleared without human chase | >40% |
| Risk | Denials prevented pre-submission | +30–50% first-pass yield |
| Risk | Critical results unacknowledged >24h | 0 (hard guarantee) |
| Risk | Charges lost per 100 visits | <1 |
| Revenue | A/R >90 days | down 25%+ |
| Adoption | Go-live time | 2–4 weeks (eCW: 2–4 months) |

---

## 6. Detailed Specs — Pillar A: Quick Schedule

> Goal: make PracticeForceOne the **fastest, safest** way to book a visit in the category. eCW/PF booking is multi-modal and disconnects eligibility/recall; we fuse them.

### MR3-A1 — One-Click Quick Schedule from any context
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** A persistent "Quick Schedule" action available from Patient Chart, any Kanban card, denial/A-R follow-up, and recall lists. It opens an inline slot picker pre-filled with patient, likely provider, and visit type inferred from context (e.g., from a cardiology follow-up task it pre-selects the cardiologist + 20-min follow-up).
- **Beats:** eCW (separate scheduling module, re-enter patient) · PF (no contextual launch).
- **Ease↑ High / Risk↓ Med:** removes 5–8 clicks; context carry-forward prevents wrong-provider/visit-type errors.
- **Depends on:** existing calendar/availability (shipped). **Acceptance:** book a return visit from a chart in ≤3 clicks with provider/type pre-filled; lands correctly on Kanban Patient Scheduled.

### MR3-A2 — Natural-language scheduling
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** A text box that parses "next Tuesday afternoon with Dr. Lee, 30 min" into a candidate slot set. Default-OFF feature flag; deterministic fallback to the standard picker.
- **Beats:** none of eCW/PF offer NL booking. **Ease↑ High.** **Acceptance:** 90% parse accuracy on a seeded phrase set; always shows the parsed interpretation before booking (risk control).

### MR3-A3 — AI smart-slot ranking
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** Rank candidate openings by provider match, correct visit length, **no-show risk** (F6), travel/recall window, and **eligibility-ready** status. Surfaces "best 3" first.
- **Ease↑ High / Risk↓ Med.** **Depends on:** F6, A4. **Acceptance:** ranked slots with visible reasons ("eligibility verified · low no-show · matches recall window").

### MR3-A4 — Auto eligibility pre-check at booking *(gated: clearinghouse)*
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** Fire a real 270/271 when a slot is booked (or batched overnight) so coverage is confirmed before the visit; failures raise an Insurance Exception Kanban card automatically.
- **Risk↓ High:** the #1 front-end denial cause (eligibility) is caught days early. **Depends on:** production clearinghouse (Legal §7). **Acceptance:** booking triggers 271 parse; inactive/again-needed coverage auto-creates an exception card with the reason.

### MR3-A5 — Waitlist auto-fill on cancellation
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** When an appointment cancels, auto-match waitlisted patients by provider/visit-type/preferences and auto-offer the slot (notification + portal/text accept). First accept books it.
- **Ease↑ High / Risk↓ Med:** recovers lost revenue from gaps; no manual call-down. **Depends on:** B3 notifications, G4 texting (optional). **Acceptance:** cancellation generates ranked offers; accept books and clears the waitlist entry.

### MR3-A6 — Recall / recurring chronic-care scheduling
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** Define recall rules per problem/visit (e.g., HF follow-up q90d, INR checks, device interrogation cadence). System generates recall worklist + Quick Schedule offers as windows open.
- **Risk↓ High:** prevents care-gap lapses (clinical + quality-measure risk). **Acceptance:** a recall rule produces a due list that feeds A1/A5.

### MR3-A7 — Constrained patient self-scheduling (portal)
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** Patients book only within safe rules (visit types, provider/availability windows, new-vs-established, required pre-check-in). Everything lands as a reviewable Kanban card.
- **Ease↑ High / Risk↓ Med.** **Acceptance:** patient self-books within rules; staff sees it as Patient Scheduled + pre-check-in needed.

### MR3-A8 — Overbook/double-book guardrails
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** Explicit, logged overbook with a risk warning and reason; visual capacity meter per provider/day.
- **Risk↓ Med.** **Acceptance:** double-book requires confirmation + reason; capacity meter reflects load.

---

## 7. Detailed Specs — Pillar B: Kanban Automation & Notifications

> Goal: the board **works for the staff** — it promotes cards and clears blocks on its own, and tells the right person at the right time. This is the single most differentiating MR3 theme; no competitor has it.

### MR3-B1 — Event-driven auto-promotion
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** When a source record changes state (portal packet completed, encounter signed, ERA posted, eligibility cleared), the card advances to the correct lane automatically — no manual drag. Extends today's source-record model into an event subscription.
- **Ease↑ High / Risk↓ High:** eliminates "work sitting in the wrong lane." **Acceptance:** signing an encounter moves its card to Ready For Coding without user action; audit shows the trigger.

### MR3-B2 — Auto-block-clear
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** Each block (eligibility unverified, auth missing, document unsigned, balance unposted) is a tracked condition. When it resolves, the block badge clears and the card promotes; the prior owner is notified it's unblocked.
- **Risk↓ High:** removes silent stalls. **Acceptance:** obtaining an auth clears the auth-block and advances the card automatically.

### MR3-B3 — Proactive notifications on lane-entry / ownership
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** In-app (and opt-in email/SMS) notify the owning role when work enters their lane, is reassigned, or is high-priority. Respects preferences (B10).
- **Ease↑ High.** **Depends on:** notification service. **Acceptance:** new Ready For Coding card pings the coder; click deep-links to the exact card.

### MR3-B4 — Stale / SLA aging alerts
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** Per-lane SLA thresholds; cards idle/blocked beyond threshold flag amber→red and notify.
- **Risk↓ High.** **Acceptance:** a card blocked > N hours flags and notifies; configurable per lane.

### MR3-B5 — Escalation chains
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** Unresolved SLA breaches escalate to supervisor/owner dashboard with reason + history.
- **Risk↓ High.** **Depends on:** B4. **Acceptance:** breach escalates after threshold; owner dashboard shows escalated set.

### MR3-B6 — AI in-lane prioritization
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** Within a lane, rank by **dollar value × denial-risk × age × appointment proximity** so staff always work the highest-leverage item first (extends existing AI worklist).
- **Ease↑ High / Risk↓ High.** **Depends on:** F1. **Acceptance:** lane shows ranked order with visible factors; toggle to manual.

### MR3-B7 — "Why blocked + 1-click fix"
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** Every blocked card shows a plain-language reason and the exact unblock action button (verify eligibility, request auth, open encounter to sign…).
- **Ease↑ High / Risk↓ High.** **Acceptance:** each blocker renders a reason + working action that resolves it.

### MR3-B8 — Batch unblock
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** Select multiple cards sharing a blocker and resolve together (e.g., run eligibility for all of today's arrivals; post a payer's ERA batch).
- **Ease↑ High.** **Acceptance:** multi-select + batch action clears the shared blocker across cards.

### MR3-B9 — Auto-assignment / load balancing
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** Distribute unassigned cards by role, skill, and current load; manual override always available.
- **Ease↑ Med.** **Acceptance:** unassigned work auto-distributes within role; balance respected.

### MR3-B10 — Digests + notification preferences
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** Start-of-day "your queue," end-of-day "still-blocked," and per-user channel/quiet-hours preferences to prevent alert fatigue (itself a safety risk).
- **Risk↓ Med.** **Acceptance:** users set channels/quiet hours; digests deliver on schedule.

### MR3-B11 — Closed-loop denial routing
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** A denial auto-creates a Denial/Appeal card **and** notifies the documentation owner when the fix is clinical (e.g., missing note element), closing the loop eCW leaves open.
- **Risk↓ High.** **Depends on:** B3. **Acceptance:** denial with CARC mapped to a documentation cause notifies the right owner with the reason.

---

## 8. Detailed Specs — Pillar C: Clinical Feature Maturity *(mostly gated)*

> Goal: erase the honest gaps from [PracticeForceOneECWPracticeFusion.md](PracticeForceOneECWPracticeFusion.md) §"Product Gaps." Each item has a legal/vendor gate; approving here authorizes starting that track.

- **MR3-C1 Production e-Prescribing** — Surescripts-certified NewRx/refill/RxChange/CancelRx/med-history, replacing the build-1248 mock adapter. *Gate: Surescripts Solution Provider cert (Legal §8).* **Risk↓ High** (legibility/transcription errors gone). **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-C2 EPCS** — DEA Part 1311 controlled-substance signing; keep the existing `EPCS_REQUIRED` gate until the third-party audit + identity proofing + 2FA exist. *Gate: EPCS audit (Legal §8.2).* **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-C3 Licensed drug DB** — FDB/Medi-Span for **drug–drug, allergy, dose-range, duplicate-therapy** checks at prescribe time (replaces mock medication search). *Gate: drug-DB license (Legal §6).* **Risk↓ High.** **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-C4 PDMP (CURES)** — controlled-substance prescribing checks state PDMP. *Gate: CURES integration.* **Risk↓ High.** **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-C5 Formulary/RTBC** — real-time benefit/formulary at prescribe time to reduce pharmacy callbacks and cost surprises. *Gate: network.* **Ease↑ High.** **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-C6 Labs/imaging orders + structured results** — electronic orders and discrete result ingestion. *Gate: lab/HIE interfaces.* **Risk↓ High.** **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-C7 Result routing + must-acknowledge** — abnormal/critical results route to the ordering provider and **cannot be silently dropped**; ties to E6. **Risk↓ High.** **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-C8 Immunization registry** — bidirectional state registry reporting. *Gate: registry onboarding.* **Decision:** ☐ Approve ☐ Hold ☐ Reject

---

## 9. Detailed Specs — Pillar D: Ease of Use

> Goal: the lowest cognitive load in the category. Direct counter to eCW's learning curve.

- **MR3-D1 Single-screen visit workspace** — rooming → intake → note → orders → coding handoff on one adaptive surface; no module hopping mid-visit. **Ease↑ High.** **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-D2 Command palette (Cmd-K)** — jump to any patient/action/lane by typing. **Ease↑ High.** **Decision:** APPROVED / live build 1282
- **MR3-D3 Inline-everything** — replace nested modals with in-context edit/expand. **Ease↑ High.** **Decision:** APPROVED / Calendar slice live build 1284
- **MR3-D4 Role-aware Next Best Action** — each surface tells the user the single most valuable next step. **Ease↑ High / Risk↓ Med.** **Decision:** APPROVED / Calendar slice live build 1274
- **MR3-D5 Smart defaults + carry-forward** — eliminate duplicate entry across portal→chart→encounter→claim. **Ease↑ High / Risk↓ Med.** **Decision:** APPROVED / live build 1282
- **MR3-D6 Universal Undo** — reversible actions + non-destructive correction everywhere. **Risk↓ High.** **Decision:** APPROVED / Calendar form undo live build 1285
- **MR3-D7 Tablet/iPad parity** — full rooming + provider workflows on tablet. **Ease↑ High.** **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-D8 Ambient/dictation capture** — assistive draft notes, provider-reviewed (FDA-CDS posture per Legal §10.1; default-OFF). **Ease↑ High.** **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-D9 Performance budget** — sub-second core actions, <3s AI; enforced in tests. **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-D10 Guided onboarding/help** — contextual tours per surface for fast adoption. **Decision:** ☐ Approve ☐ Hold ☐ Reject

---

## 10. Detailed Specs — Pillar E: Reduced Risk

> Goal: prevent the error before it happens — clinical, billing, and compliance. This is where "reduced risk more than any other EHR/RCM" is earned.

- **MR3-E1 Charge-capture reconciliation** — a signed visit cannot close without a charge decision (charge or documented no-charge), eliminating silent revenue loss. **Risk↓ High.** **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-E2 Eligibility gate** — warn/stop before service when coverage is unverified/inactive. *Gate: clearinghouse.* **Risk↓ High.** **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-E3 Missing-auth hard stop** — auth-required services cannot proceed to claim without auth or documented override. **Risk↓ High.** **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-E4 NCCI/MUE/MNE edits pre-claim** — enforce bundling/units/medical-necessity before submission. **Risk↓ High.** **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-E5 Timely-filing + appeal-deadline countdowns** — visible deadline clocks on claims/denials with alerts. **Risk↓ High.** **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-E6 Abnormal-result safety net** — unacknowledged critical results escalate until acknowledged (ties C7). **Risk↓ High.** **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-E7 Immutable signed notes + addenda** — signed documentation is locked; changes are tracked corrections. **Risk↓ High.** **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-E8 MFA + break-the-glass + PHI audit** — production-grade access control (HIPAA Stage 2 per Legal §3.2). **Risk↓ High.** **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-E9 Structured-capture validation gates** — required/structured fields validated at the right moments. **Risk↓ Med.** **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-E10 No-lost-work guarantee monitor** — a reconciliation check that every open source record surfaces as exactly one actionable card; orphans raise an alert. **Risk↓ High.** **Decision:** ☐ Approve ☐ Hold ☐ Reject

---

## 11. Detailed Specs — Pillar F: AI Differentiation

> Goal: extend the lead PFO already holds (the only platform with explainable pre-submission denial AI). These map to existing AI Resolution Pillar tasks; MR3 fully activates them.

- **MR3-F1 Predictive denial scoring live (Task 17)** — 0–100 risk + factors on every claim pre-submission; feeds B6. **Risk↓ High.** **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-F2 AI appeal generator (Task 16)** — full drafted appeals with evidence/citations. **Risk↓ High.** **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-F3 Self-tuning payer rules (Task 18)** — learns each payer's denial quirks over time. **Risk↓ High.** **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-F4 Coding assistant (Task 20)** — NLP CPT/ICD suggestions with confidence, provider-reviewed. **Ease↑ High.** **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-F5 Biller copilot polish** — practice-aware, <3s, answers with specific deep links. **Ease↑ High.** **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-F6 No-show / scheduling predictor** — feeds A3/A5 smart slots and overbook guidance. **Decision:** ☐ Approve ☐ Hold ☐ Reject

*All AI features ship behind `*_ENABLED` flags default-OFF, with explainability and human review — see [PracticeForceOneLegal.md](PracticeForceOneLegal.md) §10.1 for the FDA-CDS posture.*

---

## 12. Detailed Specs — Pillar G: Interoperability, Specialty & Engagement

- **MR3-G1 FHIR API + C-CDA** — standardized API and document exchange (and the on-ramp to ONC if pursued). *Gate: Legal §9.* **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-G2 Direct messaging + eFax** — referrals/results exchange. *Gate: HISP/eFax vendor.* **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-G3 Cardiology-first specialty content** — echo/stress/EKG/device templates + order sets (Customer #1 is cardiology). **Ease↑ High.** **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-G4 Two-way patient texting** — reminders, recalls, waitlist offers. *Gate: TCPA consent (Legal §10/§11).* **Ease↑ High.** **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-G5 Statements + online payment** — patient balance to cash; PCI SAQ-A via tokenized processor. *Gate: Legal §5.5.* **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-G6 Closed-loop referral/order tracking** — referrals/orders tracked to completion, not lost. **Risk↓ High.** **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-G7 Five key RCM reports on real data** — denial rate, first-pass yield, A/R aging, collections trend, top CARC. **Decision:** ☐ Approve ☐ Hold ☐ Reject
- **MR3-G8 Data portability/export** — one-click export as the explicit no-lock-in guarantee (a sales weapon vs eCW). **Decision:** ☐ Approve ☐ Hold ☐ Reject

---

## 13. Detailed Specs — Pillar H: Autopilot (Event-Triggered Intent Automation)

> Goal: a third strategic axis beyond ease-of-use and reduced-risk. The clinic's *events* trigger an **Autopilot** that completes the work from a single stated intent, asking the **fewest possible prompts**, never bypassing a safety rail, always reversible. No EHR/RCM on the market has this.

### 13.1 The Autopilot Command Deck (concept)

A dashboard whose rows are **events** (the same source-record state changes that drive Kanban), each exposing a one-action **Autopilot** plus its current autonomy mode and a live count. The user works the day by triggering autopilots, not by hand-walking screens.

```
┌─ AUTOPILOT COMMAND DECK ─────────────────────── Mon Jun 8 ─┐
│  EVENT                              COUNT   AUTOPILOT       │
│  ● Patient Needs Scheduling           4     [ Run ▸ ]  1-Tap│
│  ● Patient Needs Check-in             7     [ Run ▸ ]  1-Tap│
│  ● Patient Arrived                    3     [ auto ✓ … ]  Full│
│  ● Encounter Signed → Coding          2     [ Run ▸ ]  Suggest│
│  ● Denial Received                    5     [ 2 auto · 3 review ]│
│  ● ERA Posted → Payment posting       9     [ auto ✓ done ] Full│
│                                                             │
│  Intent ▸  "schedule Mrs. Lee 3 mo out, Dr. Patel, Mon AM" │
│            ─────────────────────────────────────  [ Plan ▸ ]│
└─────────────────────────────────────────────────────────────┘
```

A stated intent resolves to a **plan preview** that needs at most one confirmation:

```
PLAN  ·  Schedule  ·  Margaret Lee                 confidence 0.93
  Provider  : Dr. Patel            (matched "Dr. Patel")
  When      : Mon Sep 8, 9:20 AM   (first Monday AM ≥ 3 months out)
  Visit     : Follow-up, 20 min    (carried from last visit type)
  Eligibility: will auto-verify on book
  Recall    : set HF follow-up q90d
  Card      : will land in "Patient Scheduled"
              [ Confirm ✓ ]   [ Edit one field ]   [ Cancel ]
```

The design rule is **"ask only the irreducible decision."** Everything inferable (provider from the intent or last visit, visit type from history, the exact slot from the rule "first Monday morning ≥ 3 months", eligibility, recall, the Kanban destination) is pre-resolved and shown; the human supplies only what genuinely cannot be inferred, with the most-likely answer pre-selected so the common case is a single tap.

### 13.2 Recommendations

#### MR3-H1 — Autopilot Command Deck
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** The event-triggered dashboard above. Rows = events (Patient Needs Scheduling, Needs Check-in, Arrived, Encounter Signed, Denial Received, ERA Posted, plus any future event). Each row shows a count, a Run-Autopilot action, autonomy mode, and live status for auto-running ones. Built on the existing source-record event model.
- **Beats:** eCW/PF have worklists you hand-walk; none has an event→autopilot command surface. **Ease↑ High / Risk↓ Med.**
- **Acceptance:** triggered events populate rows with counts; Run executes the event's autopilot; auto-running events show progress and results.

#### MR3-H2 — Intent-shorthand parser
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** Parse shorthand like "3 months out, Provider X, Monday morning" (and relative/absolute dates, AM/PM, duration, visit type, patient by name) into a structured plan. Default-OFF flag; deterministic builder fallback; **always shows the parsed interpretation before acting** (risk control).
- **Ease↑ High / Risk↓ Low.** **Acceptance:** ≥90% parse accuracy on a seeded phrase set; ambiguous tokens surface as the single prompt (H3).

#### MR3-H3 — Minimal-prompt engine
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** The "ask only the irreducible" resolver. For any autopilot, it fills every inferable field from context/history/rules, computes a confidence, and surfaces only the genuine decision points — ranked with the best guess pre-selected. The north-star metric is **prompts-per-completed-action → trending to ≤1**.
- **Ease↑ High / Risk↓ Med.** **Acceptance:** measured average prompts per autopilot run; common scheduling case completes in one confirm.

#### MR3-H4 — Per-event autonomy levels
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** Each event/autopilot is configurable to **Manual · Suggest · 1-Tap · Full-Auto (guardrailed)**. Defaults are conservative (Suggest/1-Tap); Full-Auto is opt-in and only allowed for low-risk, high-confidence, reversible actions (e.g., posting a clean ERA, sending a recall offer).
- **Ease↑ High / Risk↓ High.** **Acceptance:** per-event setting persists and governs execution; Full-Auto disallowed for risk-gated actions.

#### MR3-H5 — Confidence-gated execution + risk-rail interlock
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** Every autopilot computes confidence; above threshold → auto/1-tap, below → ask the one disambiguating question. Hard interlock with Pillar E: an autopilot **can never auto-bypass** an eligibility gate (E2), missing-auth stop (E3), claim edit (E4), controlled-substance/EPCS, or any clinical hard stop — those always require the human.
- **Risk↓ High.** **Depends on:** E2–E4. **Acceptance:** below-threshold runs prompt; risk-gated steps always pause for human action even in Full-Auto.

#### MR3-H6 — Declarative playbook / recipe engine
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** Autopilots are defined as **declarative, auditable step-chains** (config, not bespoke code), so new autopilots are added by configuration. Each step records inputs/outputs and is individually reversible.
- **Risk↓ High.** **Acceptance:** a new autopilot can be defined as a playbook; each step is logged and reversible.

#### MR3-H7 — Scheduling Autopilot (flagship — the requested example)
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** End-to-end for "Schedule patient N months out, Provider X, Monday morning": resolve the first matching open slot → book it → auto-verify eligibility (A4, gated-optional) → send patient confirmation/text → set recall if applicable → create the Kanban card — from **one intent and one confirm**. Powers both the Command Deck "Patient Needs Scheduling" event and the intent box.
- **Beats:** the single most demo-able advantage over eCW/PF multi-modal booking. **Ease↑ High / Risk↓ Med.** **Depends on:** H1–H3, A1/A3, A5/A6, A4 (optional).
- **Acceptance:** the stated example produces the plan preview shown in §13.1 and completes on confirm; lands correctly on Kanban; eligibility step runs when clearinghouse is live, otherwise queues an exception.

#### MR3-H8 — Check-in Autopilot
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** For "Patient Needs Check-in": auto-send the portal pre-check-in, carry forward prior demographics/insurance/medications, auto-verify insurance, and surface **only the deltas** for staff confirmation; one tap completes check-in and promotes the card.
- **Ease↑ High / Risk↓ Med.** **Acceptance:** returning patient check-in reduces to confirming changed fields only.

#### MR3-H9 — Arrival Autopilot
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** For "Patient Arrived": confirm check-in, compute and request copay, refresh eligibility, assign/clear a room, notify clinical staff, and promote the card to Ready For Rooming — minimal prompts.
- **Ease↑ High / Risk↓ Med.** **Acceptance:** marking arrived runs the chain and advances the board with copay surfaced.

#### MR3-H10 — Post-visit Coding/Claim Autopilot
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** For "Encounter Signed": AI code suggestions (F4) → NCCI/MUE/MNE edits (E4) → create claim → scrub → queue for submit, presented as **one review** with confidence and flags. Provider/coder confirms; nothing auto-submits past a risk gate.
- **Ease↑ High / Risk↓ High.** **Depends on:** F1/F4, E4, charge-capture (E1). **Acceptance:** a signed encounter yields a review-ready, scrubbed claim in one pass.

#### MR3-H11 — RCM Autopilots (Denial + Posting)
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** **Denial Autopilot** — classify the CARC, draft an appeal (F2) or route to the documentation owner (B11), and schedule the corrected claim. **ERA Posting Autopilot** — auto-post clean payments, route underpayments/denials to worklists, compute patient balance, and queue statements (G5). Both honor autonomy levels and risk gates.
- **Risk↓ High.** **Depends on:** F2, B11, G5. **Acceptance:** a posted ERA auto-posts clean lines and routes exceptions; a denial produces an appeal draft or a routed documentation task.

#### MR3-H12 — Batch Autopilot
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** Run an autopilot across many records at once — e.g., "send recall offers to all due," "verify eligibility for all of tomorrow's appointments," "post this payer's whole ERA batch."
- **Ease↑ High.** **Depends on:** B8. **Acceptance:** select a cohort, run the autopilot, see per-item results with exceptions surfaced.

#### MR3-H13 — Autopilot audit, undo & learning
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** Every autopilot run is previewable, reversible (undo to pre-run state), and fully audited (who/what/when/confidence/steps). The engine tracks accept-vs-override rates and **learns better defaults** (preferred slot, provider, visit length) to drive prompts-per-action down over time.
- **Risk↓ High.** **Acceptance:** any run is undoable and audited; override data feeds default tuning.

#### MR3-H14 — Voice / quick-command entry
- **Decision:** ☐ Approve ☐ Hold ☐ Reject — **Owner:** ___ — **Target build:** ___
- **What:** Optional voice front-end to the intent parser ("Hey PFO, schedule Mrs. Lee 3 months out with Dr. Patel, Monday morning") producing the same plan preview. Advanced; ships behind a flag with the same confirm/guardrail path.
- **Ease↑ High.** **Depends on:** H2, H7. **Acceptance:** spoken intent yields the identical plan preview and confirm flow.

---

## 14. What This Buys You (summary)

If the un-gated MR3.1 set alone is approved, PracticeForceOne becomes the **only** ambulatory platform where the day board promotes its own work, clears its own blocks, ranks by dollars-at-risk, books a return visit in three clicks with eligibility already in flight, **and completes a stated intent like "schedule 3 months out, Dr. X, Monday morning" from a single sentence and one confirm** — at a transparent price and a 2–4 week go-live. That is a demonstrable, screen-recordable advantage over eCW and Practice Fusion **before** any externally-gated clinical track lands. The gated Pillar C/G items then close the maturity gaps, and the Autopilot pillar (H) opens a band of capability where every competitor scores a flat dash — so the all-cylinders matrix in §2.4 reads parity-or-better on every row and outright-win on the board, the AI, and Autopilot.

---

*End of proposal. Approve or hold each `MR3-x#` in the §3 ledger (or inline). Built items require fresh runtime evidence before being marked complete, per the project's definition of done. -- Agent4, 2026-06-05*

---

## Review Epilog -- 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: CURRENT.

- Classified as a marketing / competitive-strategy document (competitive deep dive + MR3 build-recommendation ledger). Per the truth-pass rules, narrative/strategy prose is left intact; only hard factual errors warrant body edits.
- Verified the competitive narrative and the MR3 thesis against current truth: no platform misstatement (the doc describes competitors/strategy, not PFO's GCP/Cloud Run infrastructure), no `[[wikilink]]` syntax (all cross-references already use relative `[Page](Page.md)` links), and no current-vs-planned status that contradicts live prod.
- Build numbers cited in the §3 ledger and §6-§13 specs (range ~1248-1285) are RETROSPECTIVE records of MR3-era implementation slices, not claims about the current live build -- they remain correct as historical record and were left unchanged. (Current live prod is ~build 2048; MR3-era counters legitimately sit in the ~1248-1349 band per PracticeForceOneMR3Table.md.)
- Context for the founder (no edit made, tone preserved): MR3 is now historically delivered/closed -- the platform's active backlog is MR7 (PracticeForceOneMR7Table.md), and MR2-MR6 are delivered. This document remains an accurate retrospective of the MR3 proposal-and-approval program; its "Nothing is built until APPROVED" ledger mechanics describe the MR3 cycle as it ran, so they were left as-is rather than rewritten.
