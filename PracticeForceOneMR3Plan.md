# PracticeForceOne™ MR3 — Multi-Agent Coordination Plan

**Owner:** Agent4 (planning) · **Created:** 2026-06-05 · **Execution agents:** Agent1, Agent2, Agent3
**Source of scope:** [PracticeForceOneMR3.md](PracticeForceOneMR3.md) (full specs) · [PracticeForceOneMR3Table.md](PracticeForceOneMR3Table.md) (approval table)
**Operating rules:** `jac2024/app/com/claimsprocessing/CLAUDE.md` · comms log: `AGENTS.md`

> **Agents start here.** This is the single coordination document for building **all** of MR3. Do not start an MR3 item from the spec docs directly — find it in the **Master Assignment Ledger (§6)**, confirm you are the **Accountable owner**, confirm its **wave is open**, confirm its **dependencies are met**, then post a claim in `AGENTS.md` before editing. Nothing ships outside this plan's ownership and deploy rules.

> **HISTORICAL RECORD (as of 2026-06-23).** MR3 is **delivered / historical** — this page is now a retrospective record of how the MR3 multi-agent build program was run (Agent1/2/3/4 lanes, waves, and the build-1248-1285 era of slices). The current active backlog is **MR7** ([PracticeForceOneMR7Table.md](PracticeForceOneMR7Table.md)); MR2-MR6 are all delivered. The deploy-discipline language below (canonical `bin\ci-deploy.ps1`) reflects the pre-cutover process and is **no longer current**: since the 2026-06-14 cutover the canonical deploy is the **hermetic Cloud Build** pipeline (`app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml`), and `bin\ci-deploy.ps1` / `enqueue-deploy.ps1` is **BREAK-GLASS ONLY**. Build numbers below are historical; live prod is ~build 2048. Read this page for context, not for current ship state.

---

## 0. Current Completion Status (updated 2026-06-06)

**Current live baseline:** `3.1.448+build.1285.f638a4d1c` (health verified 2026-06-06).

| Area | Owner | Status | Evidence |
|---|---|---|---|
| F0.1 Source-record event bus | Agent2 | **Complete / live** | Build `1250`; `source_record_events`; `GET/POST /api/workflow-events`; workflow foundation validator PASS. |
| F0.2 Notification service | Agent2 | **Complete / live** | Build `1250`; `notification_deliveries`; notification read/read-all endpoints; workflow foundation validator PASS. |
| F0.3 Autopilot engine foundation | Agent1 | **Complete / live** | Build `1249`; `window.PracticeForceOneAutopilot`; `plan()`, `execute()`, `riskCheck()`; Autopilot static validator 13/13 PASS. |
| Founder Task 15 AI Denial Reasoner activation | Agent1 | **Complete / live in build 1274** | Denial detail exposes persisted `denial_reasonings`; Denials AI tab renders latest reasoning, supporting evidence, alternatives, telemetry, and reasoning history; `validate-mr3-denial-reasoner-full.ps1` PASS. Feature flags remain default-OFF until runtime proof. |
| A1 Quick Schedule | Agent1 | **Partial / confirmed-create live** | Build `1251` shipped preview; build `1253` shipped explicit `Apply Preview` form-fill only; build `1260` shipped explicit `Create Suggested Appointment`, requiring the applied PlanPreview, running `PracticeForceOneAutopilot.riskCheck`, preserving Calendar provider/resource/resource-block conflict checks, and delegating to `createAppointment(event)`. Quick Schedule static validator 14/14 PASS. |
| A2 Natural-language scheduling | Agent1 | **Live in build 1279** | Autopilot scheduling parser recognizes exact dates, slash dates, today/tomorrow, explicit times, duration, visit type, location, and resource hints. Quick Schedule consumes those fields for suggested slot/context form-fill while preserving explicit Apply/Create. Autopilot validator 19/19 PASS; Quick Schedule validator 19/19 PASS. Deployed in `3.1.448+build.1279.4bc7b5dd3`; Cloud Build `d1bae988-065b-4286-b19d-b293895cdb65` SUCCESS. |
| A3 Smart-slot ranking | Agent1 | **Live in build 1279** | Quick Schedule ranks already-loaded Calendar openings by provider, date, time, duration fit, location/resource match, conflict/resource-block risk, and provider day load. Preview shows smart-slot evidence; Apply/Create remain explicit. Quick Schedule validator 21/21 PASS. Deployed in `3.1.448+build.1279.4bc7b5dd3`; Cloud Build `d1bae988-065b-4286-b19d-b293895cdb65` SUCCESS. |
| D2 Command palette / D5 Smart Defaults | Agent1 | **Live in build 1282** | Calendar exposes a **Commands** button and Cmd/Ctrl+K palette that filters scheduling commands and delegates to existing Calendar handlers. Context-unsafe commands stay disabled until selected appointment, preview, applied-preview, form, or waitlist state exists. Smart Defaults derive visit type, duration, location, resource, and reason from already loaded patient/provider appointment rows and apply only after explicit user action. No endpoint and no separate appointment mutation path. Quick Schedule validator 30/30 PASS; provider calendar static PASS; JAC compliance 0 failures. Cloud Build `09858a49-0c30-4c08-9d28-c3f8108bed4b` SUCCESS; live proof confirms `clinical-1280`, `ClinicalCalendar.openCommandPalette()`, `smartDefaultsPanel`, `clinicalCommandPalette`, and `applySmartScheduleDefaults`. |
| D3 Inline appointment actions | Agent1 | **Live in build 1284** | Calendar selected-slot summary exposes inline Visit Type, Room, Reason, and Warnings actions. Each action focuses the existing Calendar form control through `focusInlineAppointmentField(...)`; no endpoint, API call, persistence, generated model/data change, or appointment mutation path. Quick Schedule validator 33/33 PASS; provider calendar static PASS; JAC compliance 0 failures. Cloud Build `c0ced094-2009-4ada-a7dd-b8753e3805e9` SUCCESS; live JS proof confirms `inline-appointment-actions` and `focusInlineAppointmentField`. |
| D6 Calendar form undo | Agent1 | **Live in build 1285** | Selected-slot summary exposes **Undo Form Change** backed by an unsaved `appointmentFormUndoStack`. It captures Quick Schedule Apply Preview, Smart Defaults, duration changes, visit-type presets, and slot selection, then restores patient, provider, start/end, visit type, location, resource, reason, selected date, and selected duration. No saved appointment revert, backend API call, router endpoint, or generated data/model change. Quick Schedule validator 37/37 PASS; provider calendar static PASS; JAC compliance 0 failures. Cloud Build `9b289dfe-c267-447c-aecf-0c4160a45957` SUCCESS; live JS proof confirms `appointmentFormUndoStack`, `Undo Form Change`, and `undoLastAppointmentFormChange`. |
| B1/B3 appointment status event + notification automation | Agent2 | **Partial / live first slice** | Build `1251`; appointment status updates emit `appointment.status_changed` and role-targeted notifications; Kanban automation validator PASS. Full B1/B2/B3/B4/B7/B11 remains open. |
| C1 eRx mock foundation | Agent2 | **Mock foundation live** | Build `1248`; mock NewRx/CancelRx/status evidence; eRx mock validator PASS. Production eRx/EPCS remains gated. |
| F0.4/F0.5 billing risk rails + denial scoring | Agent3 | **Live foundation + expanded F1 evidence / runtime credentials pending** | Agent3 published `rcm-risk-rails.js`, canonical risk-score alignment, validator 19/19 PASS, and `uat-mr3-denial-risk-scoring-runtime-001` for seeded Claim Review low/medium/high/critical reviewer-guidance buckets. `bin/validate-mr3-denial-risk-scoring-runtime.ps1` passes 12/12. Build `1276` deployed the deterministic medium-risk warning-only proof; credentialed runtime proof waits on `UAT_PASSWORD`. |
| Event Dashboard Pillar I | Agent3; support Agent1/Agent2 | **Replacement live / polling, RCM monitor, and source coverage live** | Founder directive added I1-I8. Agent3 volunteered and is accountable for Dashboard aggregation/navigation. Build `1256` deployed the MR3 Event Dashboard: configurable widgets, drag/drop layout, local per-user resettable counters, time/category/search filters, event feed, unread notifications, Autopilot preview, RCM risk rails, claim KPIs, revenue-cycle drilldowns, A/R, denials, automation activity, and action items. Later Agent3 builds added 30-second polling, an E10 no-lost-work monitor, E5 deadline-pressure surfaces, staging event coverage, G7 report launchers, and the G7/Core RCM Reports credentialed runtime proof contract. Current work adds the Source Coverage widget mapping existing event-feed data across Registration, Scheduling, Clinical, Coding, EDI, Payment, Denial, and Security source domains without creating duplicate workflow state. `bin/validate-mr3-dashboard-integration.ps1` passes 26/26. Next: credentialed Dashboard/G7 runtime evidence when credentials are available. |
| A/R in-place resolution + button sizing | Agent4 | **Live support slice** | Build `1252`; Kanban A/R resolution panel and app/portal button equal-width proximity fix live. Supportive to MR3 workflow UX, not a replacement for the ledger items above. |
| CI/CD deploy pipeline | Agent4 fix; Agent1 owns permanent strategy decision | **Operational with mitigation** | Build `1252`; `release-preflight.ps1` javac drain fix and `.gcloudignore` archive shrink. Permanent OneDrive/gcloud archive-race decision remains open. |

**Wave gate status:**

- **Wave 0:** complete for non-credentialed delivery. F0.1/F0.2/F0.3 are live, and F0.4/F0.5 have live build proof through build 1276. Credentialed runtime proof remains a release-evidence gate.
- **Wave 1:** open for bounded slices on live foundations. A1 preview/form-apply and B1/B3 first automation slice are live, but full Wave 1 is not complete.
- **Waves 2-4:** remain closed except for explicitly approved mock/foundation work or founder-directed planning.

### Agent3 Dashboard Integration Status

Agent3 has volunteered to own full MR3 Dashboard integration. Dashboard is an aggregation and navigation layer over source-of-truth endpoints, not a new source-of-truth domain.

Current Dashboard ownership rules:

- Agent1 owns Autopilot logic. Dashboard may display Autopilot readiness, preview, and blocked execution state only through Agent1's published Autopilot contract.
- Agent2 owns source events, notifications, Kanban automation, and workflow events. Dashboard may consume Agent2's event and notification outputs only.
- Agent3 owns Dashboard integration, RCM risk-rail/denial-scoring signals, reporting/release evidence, and Dashboard validation.

Agent3 Dashboard work remaining:

- Capture credentialed Dashboard/G7 runtime evidence when `UAT_PASSWORD` is available.
- Keep Dashboard, RCM report, staging-event, and denial-risk release evidence current as new MR3 slices land.

### Agent3 Current Completion Status - 2026-06-07

Completed by Agent3:

- Claimed F0.4/F0.5/F1 risk rails and denial scoring in `AGENTS.md`.
- Added `ui/public/rcm-risk-rails.js` with default-off `check(context)` and `score(claim)`.
- Aligned `ui/public/ai-features.html` to canonical claim-review and risk-score routes.
- Added `tests/ui/verify-mr3-agent3-risk-denial-foundation-static.mjs`.
- Added `bin/validate-mr3-agent3-risk-denial-foundation.ps1`.
- Passed Agent3 MR3 risk/denial static validation at 19/19.
- Volunteered for MR3 Dashboard integration and recorded ownership in `AGENTS.md`, `CurrentTasksPlan.md`, and `memory/2026-06-06.md`.
- Replaced `ui/public/dashboard.html` locally with the MR3 Event Dashboard and preserved `loadDashboardData`, `claimCount`, and `actionItems` UAT compatibility hooks.
- Passed `bin/validate-mr3-dashboard-integration.ps1` at 26/26 for the replacement page and source-coverage expansion.
- Deployed the MR3 Event Dashboard in build `3.1.448+build.1256.6aec391c4`; live proof confirms `Event Dashboard`, `widgetConfigPanel`, `pfo.eventDashboard.layout.v1`, and `eventFeedWidget`.
- Added `uat-mr3-denial-risk-scoring-runtime-001` and `bin/validate-mr3-denial-risk-scoring-runtime.ps1` for seeded Claim Review low/medium/high/critical denial-risk buckets; static validation passes 12/12 and UAT catalog passes 148/148.
- Deployed MR3 staging event coverage in build `1259`.
- Deployed G7 five key RCM report launchers in build `1264`.
- Deployed E10 no-lost-work Dashboard monitor in build `1267`.
- Deployed E5 deadline-pressure report surface in build `1270`.
- Deployed F1 medium-risk warning-only denial proof in build `1276`.
- Added the G7/Core RCM Reports credentialed runtime proof contract and deployed it in build `1281`; live `/ui/uat-tests.js` contains `uat-mr3-core-rcm-reports-runtime-001`, `runMr3CoreRcmReportsRuntimeScenario`, `PRACTICEFORCEONE_MR3_CORE_RCM_REPORTS`, and `Verify exportable report evidence`.
- Added `bin/validate-mr3-agent3-static-suite.ps1`; the Agent3 MR3 non-credentialed suite now passes 8/8 across risk/denial foundation, Dashboard integration, staging-event coverage, denial-risk contract, G7 reports, the MR3 Agent3 runtime-wrapper guard, UAT catalog, and JAC compliance.
- Added `bin/run-mr3-agent3-runtime-uat.ps1` plus report/wrapper validators for the credentialed Agent3 runtime subset; missing credentials now produce blocked evidence instead of an ambiguous non-run.
- Added the E3 missing-authorization hard-stop foundation in `ui/public/rcm-risk-rails.js`; `checkMissingAuthorization(context, options)` blocks required-but-missing authorization with an `open_authorization` fix action while passing not-required or approved authorization evidence. The helper remains default-off behind `MR3_RCM_RISK_RAILS_ENABLED`.
- Added the E4 pre-claim edit foundation in `ui/public/rcm-risk-rails.js`; `checkPreClaimEdits(context, options)` blocks unresolved NCCI conflicts, MUE limit excesses, and missing medical-necessity evidence with an `open_charge_review` fix action while passing clean or resolved edit evidence. The helper remains default-off behind `MR3_RCM_RISK_RAILS_ENABLED`.
- Added the F6 no-show/scheduling predictor foundation in `ui/public/rcm-risk-rails.js`; `predictNoShowRisk(context, options)` scores no-show risk from appointment and patient factors and blocks high/critical risk with an `open_patient_outreach` fix action. The predictor remains default-off behind `MR3_NO_SHOW_PREDICTOR_ENABLED`.
- Added the E2 eligibility gate foundation in `ui/public/rcm-risk-rails.js`; `checkEligibilityGate(context, options)` blocks missing, inactive/rejected, or stale eligibility with run/review/refresh fix actions while passing active current eligibility. The gate remains default-off behind `MR3_ELIGIBILITY_GATE_ENABLED` or the broader RCM risk-rail flag.
- Added the F2 AI appeal generator foundation in `ui/public/appeals.js`; `PRACTICEFORCEONE_MR3_APPEAL_GENERATOR` publishes the review-required draft contract, routes through `/api/denials/{denialId}/draft-appeal?preview=true`, preserves manual review, and forbids autonomous submission. Guarded by `bin/validate-mr3-agent3-appeal-generator.ps1` 9/9 and the Agent3 static suite 13/13.
- Added the F3 self-tuning payer-rule foundation in `ui/public/rcm-risk-rails.js`; `suggestPayerRuleLearning(context, options)` identifies repeated resolved denial patterns by payer, CARC/category, and procedure code, returns review-only payer-rule candidates, and explicitly forbids automatic rule mutation. Guarded by `bin/validate-mr3-agent3-self-tuning-payer-rules.ps1` 9/9 and the Agent3 static suite 14/14.
- Added the H10 post-visit autopilot foundation in `ui/public/rcm-risk-rails.js`; `preparePostVisitAutopilot(context, options)` gates on signed encounters, packages coding suggestions, claim preparation, pre-claim edits, claim scrub, and review queue placement, and explicitly forbids autonomous claim submission. Guarded by `bin/validate-mr3-agent3-post-visit-autopilot.ps1` 9/9 and the Agent3 static suite 15/15.
- Added the H11 RCM autopilot foundation in `ui/public/rcm-risk-rails.js`; `prepareRcmAutopilot(context, options)` classifies unresolved denials, payment/ERA posting candidates, and patient-balance statement candidates into one staff-review package while forbidding automatic posting, submission, or patient send. Guarded by `bin/validate-mr3-agent3-rcm-autopilot.ps1` 9/9 and the Agent3 static suite 16/16.
- Added the G5 statement/payment foundation in `ui/public/rcm-risk-rails.js`; `buildPatientPaymentFlow(context, options)` prepares statement/payment-link review evidence, blocks raw card data, gates hosted online payment links on compliant processor setup, and requires receipt/audit review before patient send. Guarded by `bin/validate-mr3-agent3-statement-payments.ps1` 9/9 and the Agent3 static suite 17/17.
- Added the E8 security audit controls foundation on the Audit Log page; `renderSecurityControlsSummary(...)` summarizes existing audit records for MFA/TOTP, break-glass/emergency access, PHI access, security failures, and exports without router, SQL, generated data, or new persistence scope. `PRACTICEFORCEONE_MR3_SECURITY_ENFORCEMENT` now exposes review gates for MFA, break-glass, PHI access, failed access, and exports. Guarded by `bin/validate-mr3-agent3-security-audit.ps1` 12/12 and the Agent3 static suite 17/17.
- Added the G8 data portability/export foundation on Reports; `PRACTICEFORCEONE_MR3_DATA_PORTABILITY_EXPORTS` launches existing Core RCM CSV, Audit CSV, FHIR Patient/Coverage/ClaimResponse read guidance, and the Full Practice Export Manifest without router, SQL, generated data, or new persistence scope. `PRACTICEFORCEONE_MR3_FULL_PRACTICE_EXPORT_MANIFEST` now covers Patients, Appointments, Encounters, Claims, Payments, Denials, Documents, and Audit Metadata. `PRACTICEFORCEONE_MR3_DOCUMENT_PACKAGE_REQUIREMENTS` adds binary reference, metadata manifest, checksum, PHI authorization, and audit evidence controls for document package export readiness. Guarded by `bin/validate-mr3-agent3-data-portability.ps1` 15/15 and the Agent3 static suite 17/17.
- Added the Pillar I Source Coverage widget on the Event Dashboard; `PRACTICEFORCEONE_MR3_DASHBOARD_SOURCE_COVERAGE` maps the existing event feed to Registration, Scheduling, Clinical, Coding, EDI, Payment, Denial, and Security domains with source-module drilldowns and explicit no-duplicate-state boundary text. Guarded by `bin/validate-mr3-dashboard-integration.ps1` 26/26.

Outstanding for Agent3:

- Run the denial-risk runtime UAT with `UAT_PASSWORD` and capture evidence.
- Run G7/Core RCM Reports credentialed runtime proof with `UAT_PASSWORD` and capture evidence.
- Keep release evidence, status docs, memory, and `AGENTS.md` current.

---

## 1. Purpose & How To Use This Document

MR3 has **75 recommendations** across 8 pillars (A–H): A=8, B=11, C=8, D=10, E=10, F=6, G=8, H=14. This plan converts them into a **regulated, dependency-ordered build program** for three agents — **Agent1 owns 28, Agent2 owns 31, Agent3 owns 16** (plus shared foundations) — so that:

- every item has exactly **one Accountable owner** (no collisions),
- shared foundations are built **before** the features that depend on them,
- only **one deploy runs at a time** through the canonical pipeline,
- nothing is marked done without **fresh evidence**, and
- the headline differentiator (Autopilot + automated Kanban + Quick Schedule) ships **first**, un-gated.

**Per-agent start sequence each work session:**
1. Read this plan's §2 (rules), §3 (your charter), and the current **open wave** (§5).
2. Open the **Master Assignment Ledger (§6)**; pick your next item whose dependencies are met.
3. Post a **claim** in `AGENTS.md` (`AgentN -> All | claiming MR3-x#`), noting any hot files you'll touch (§8).
4. Build behind a default-OFF flag where applicable; satisfy the **Definition of Done (§9)**.
5. Coordinate deploy with Agent1 (release coordinator, §7); record evidence; update the four status docs + `AGENTS.md`.

---

## 2. Coordination Governance (the "well-regulated" rules)

1. **Single accountable owner per item.** Support agents may contribute via a declared handoff (§7), but the owner integrates, validates, and reports.
2. **Respect the wave gates.** Do not start a later-wave item while its foundation/earlier-wave dependency is unmet. Waves overlap only where §6 says a dependency is already satisfied.
3. **Architecture rules hold (CLAUDE.md §Architecture Rules).** Endpoints only in `server/ClaimsProcessingRouter.script`; generated JEO/CRUD from `data/` for table access; no new `api/services/repositories` layers; no hand-edits to generated `data/*.script`; tenant scope (`practice_id`/`org_id`) on every read/write.
4. **Feature flags default-OFF.** All Autopilot autonomy, AI, and any user-visible MR3 behavior ships behind `*_ENABLED` flags defaulting OFF until the owner has runtime proof and Agent1 approves enabling.
5. **One deploy at a time.** Before any deploy, check `.deploy\ci-deploy.lock` and active Cloud Builds; run only `bin\ci-deploy.ps1` (no flags, no alternate path). Agent1 sequences deploy order (§7).
6. **Hot-file serialization (§8).** Shared files (router, kanban.js, practice-ehr.js, portal.js, staging) have a primary owner per wave. Two agents must not edit the same hot file concurrently — request a handoff in `AGENTS.md`.
7. **Mock-first for gated items.** Anything marked **Gated** (needs a vendor/cert/contract per [PracticeForceOneLegal.md](PracticeForceOneLegal.md)) is built **behind a mock + flag first**; the real integration waits on the legal/vendor track. Do not block MR3 progress on a gate.
8. **Definition of Done is mandatory (§9).** Static validators + JAC compliance + fresh runtime evidence; update `CurrentTasksPlan.md`, `BUILD-STATUS.md`, `StatusPlan.md`, `AutoTesting.md`, memory, and `AGENTS.md`.
9. **Escalate scope/gated decisions to the founder.** Agents do not unilaterally start a gated external integration, change Cloud SQL/Artifact Registry/scale caps, or enable a flag in production without coordination/approval.
10. **Agent1 arbitrates conflicts.** Ownership disputes, dependency contention, and deploy ordering are resolved by Agent1; unresolved or scope-level issues escalate to the founder.

---

## 3. Agent Charters (ownership lanes)

These lanes follow each agent's established strengths so work lands where context already exists.

### Agent1 — Orchestrator + Experience & Autopilot front-end
- **Coordinates** the whole MR3 program: wave gating, deploy sequencing, conflict arbitration, status reconciliation in `CurrentTasksPlan.md`.
- **Owns:** Pillar **A Quick Schedule** (scheduling/calendar/portal surfaces), Pillar **D Ease of Use**, the **Autopilot engine + front-end** (H1–H7, H13, H14: Command Deck, intent parser, minimal-prompt resolver, autonomy/confidence framework, playbook engine, Scheduling Autopilot, audit/undo, voice), surface-level AI (F5 copilot), and patient engagement texting (G4).
- **Hot files:** `ui/public/practice-ehr*.js/.css`, `ui/public/portal/*`, calendar surfaces, new autopilot UI modules.

### Agent2 — Workflow engine: Kanban automation, events, clinical maturity
- **Owns:** Pillar **B Kanban Automation & Notifications** (B1–B11) plus the **source-record event bus** and **notification service** foundations; Pillar **C Clinical Maturity** (eRx/EPCS/labs, mock-first; C1–C8); clinical risk rails (E6, E7, E9) and charge-capture close (E1); coding-side AI (F4); clinical interop/specialty (G1, G2, G3, G6); and the workflow-side autopilots (H6 playbook-engine support, H8 Check-in, H9 Arrival, H12 Batch).
- **Hot files:** `ui/public/kanban.js`, encounter/chart surfaces, `data/*` (regenerate via XML, never hand-edit), eRx/clinical modules.

### Agent3 — Platform + Revenue Cycle + Release/Evidence
- **Owns:** RCM engine and **billing risk rails** (E2 eligibility gate, E3 missing-auth, E4 NCCI/MUE/MNE, E5 timely-filing), platform/security rails (E8 MFA/audit, E10 no-lost-work monitor), RCM/scheduling AI (F1 denial scoring, F2 appeal, F3 self-tuning rules, F6 no-show predictor), eligibility/clearinghouse mock (A4), **RCM Autopilots** (H10 Coding/Claim, H11 Denial+ERA posting), reporting (G7), statements/payment (G5), data export (G8), and the **staging/seed/reset + release-evidence + CI/CD deploy execution**.
- **Hot files:** `server/ClaimsProcessingRouter.script` (RCM endpoints), `stage/*`, `data/*` RCM CRUD, `bin/*` validators/deploy.

> **Shared-platform note:** the router (`ClaimsProcessingRouter.script`) is touched by all three. It is the #1 serialization point — see §8.

### 3.1 Per-Agent Complete Build List (your full backlog, by wave)

**Each agent: this is your authoritative assignment.** Build only items where you are listed as the owner below. Work top-to-bottom (Wave 0 → 4). Full specs per item are in [PracticeForceOneMR3.md](PracticeForceOneMR3.md).

#### 🟦 AGENT 1 — Orchestrator + Experience & Autopilot front-end  (28 items + release coordination)
> Also: release coordinator — opens/closes waves, sequences deploys, arbitrates conflicts, maintains the status board in `CurrentTasksPlan.md`.

| Wave | Your items |
|---|---|
| **0 — Foundation** | **F0.3 Autopilot engine:** H2 intent-shorthand parser · H3 minimal-prompt engine · H6 playbook engine — then publish the `plan()/execute()/riskCheck()` contract (§7.3) |
| **1** | A1 one-click Quick Schedule · A5 waitlist auto-fill · A8 overbook guardrails · D4 Next Best Action · **H1 Autopilot Command Deck** · **H7 Scheduling Autopilot (flagship)** |
| **2** | A2 NL scheduling · A3 smart-slot ranking · D1 single-screen workspace · D2 command palette · D3 inline-everything · D5 smart defaults/carry-forward · D6 universal undo · D9 performance budget · D10 onboarding tours · F5 biller copilot polish · H4 autonomy levels · H5 confidence-gate + risk interlock · H13 autopilot audit/undo/learning |
| **3** | A6 recall/recurring scheduling · D7 tablet/iPad parity · D8 ambient/dictation |
| **4** | A7 patient self-scheduling · G4 two-way patient texting · H14 voice entry |

#### 🟩 AGENT 2 — Workflow engine: Kanban automation, events, clinical maturity  (31 items)
| Wave | Your items |
|---|---|
| **0 — Foundation** | **F0.1 source-record event bus** · **F0.2 notification service** — then publish the event catalog + `notify()` contract (§7.1/7.2) |
| **1** | B1 auto-promotion · B2 auto-block-clear · B3 proactive notifications · B4 SLA/stale alerts · B7 why-blocked + 1-click fix · B11 closed-loop denial routing |
| **2** | B5 escalation chains · B6 AI in-lane prioritization · B8 batch unblock · B9 auto-assignment · B10 digests + prefs · **B12 review gates** · **B13 uniform advance/revert** · E1 charge-capture reconciliation · E6 abnormal-result safety net · E7 immutable signed notes · E9 structured-capture validation · F4 coding assistant · H8 Check-in Autopilot · H9 Arrival Autopilot · H12 Batch Autopilot |
| **3** | C1 e-Prescribing · C2 EPCS · C3 drug-DB safety checks · C4 PDMP · C5 formulary/RTBC · C6 labs/imaging orders+results · C7 result routing + must-ack · G3 cardiology content · G6 closed-loop referral tracking |
| **4** | C8 immunization registry · G1 FHIR API + C-CDA · G2 Direct messaging + eFax |

#### 🟧 AGENT 3 — Platform + Revenue Cycle + Release/Evidence  (16 items + staging & deploy execution)
> Also: owns staging/seed/reset, release evidence, and runs the canonical `bin\ci-deploy.ps1` deploys in the slot Agent1 sequences.

| Wave | Your items |
|---|---|
| **0 — Foundation** | **F0.4 risk-rail interlock** (billing side; coordinate clinical side with Agent2) · **F0.5 / F1 live denial scoring** — then publish the `check()` + `score()` contracts (§7.4/7.5) |
| **1** | E5 timely-filing/appeal countdowns · E10 no-lost-work monitor · G7 five key RCM reports · F1 denial scoring (ship live) |
| **2** | E3 missing-auth hard stop · E4 NCCI/MUE/MNE pre-claim edits · F6 no-show predictor |
| **3** | A4 auto eligibility at booking *(gated)* · E2 eligibility gate *(gated)* · E8 MFA + break-the-glass + PHI audit · H10 Coding/Claim Autopilot · H11 RCM Autopilots (Denial + ERA posting) · F2 AI appeal generator · F3 self-tuning payer rules · G5 statements + online payment *(gated)* |
| **4** | G8 data portability/export |

> Cross-checks: every item above appears once with a single owner in the **Master Assignment Ledger (§6)**; support roles and dependencies are listed there and in the handoff contracts (§7).

---

## 4. Prioritization Logic (why this order)

1. **Foundations before features.** Autopilot and automated Kanban both depend on a **source-record event bus**, a **notification service**, the **Autopilot engine** (intent + minimal-prompt + autonomy + playbook), the **risk-rail interlock**, and **live denial scoring**. These are Wave 0 — nothing autonomous works without them.
2. **Un-gated, demo-able value first.** Wave 1 delivers the screen-recordable differentiator (board promotes/clears itself + Quick Schedule + the Scheduling Autopilot) with **no external gates**, validating MR3's thesis fast.
3. **Ease-of-use and risk rails next.** Wave 2 lowers click-load and installs the safety rails that later autopilots interlock with.
4. **Gated clinical maturity + RCM autopilots.** Wave 3 closes the eCW/PF feature gaps (mock-first, real integration on the legal track) and adds the RCM autopilots that ride the now-mature rails.
5. **Interoperability, engagement, voice last.** Wave 4 — mostly gated, longest external lead time.

---

## 5. Wave Plan (open/closed gates the agents follow)

Only items in an **OPEN** wave may be started. Agent1 opens/closes waves and records the state here and in `CurrentTasksPlan.md`.

### Wave 0 — Foundations  ·  status: **NON-CREDENTIALED COMPLETE / RUNTIME CREDENTIALS PENDING**
Shared infrastructure that unblocks everything autonomous. Build first.

| Foundation | Accountable | Supports | Unblocks | Completion status |
|---|---|---|---|---|
| F0.1 Source-record **event bus / subscription** | Agent2 | Agent1 | B1, B2, H1, H8, H9, H12 | **Complete / live in build 1250** |
| F0.2 **Notification service** (backend + delivery; UX shell) | Agent2 | Agent1 | B3, B4, B5, B10, A5 | **Complete / live in build 1250** |
| F0.3 **Autopilot engine** — intent parser (H2) + minimal-prompt resolver (H3) + autonomy/confidence scaffold (H4/H5) + playbook engine (H6) | Agent1 | Agent2 | H1, H7, H8, H9, H10, H11, H12 | **Complete / live in build 1249** |
| F0.4 **Risk-rail interlock interface** (rails publish a check API autopilots must call) | Agent3 (billing) + Agent2 (clinical) | Agent1 | H5, H7, H10, H11 | **Live foundation validated; credentialed runtime proof remains** |
| F0.5 **Live denial scoring service** (F1) | Agent3 | Agent1 | B6, H10, H11 | **Live foundation validated with low/medium/high/critical seeded proof; credentialed runtime proof remains** |

### Wave 1 — "Automate the board & the booking + first Autopilot" (un-gated)  ·  status: **OPEN / PARTIAL LIVE SLICES**
| Items | Owner | Completion status |
|---|---|---|
| B1, B2, B3, B4, B7, B11 | Agent2 | **Partial live:** first appointment status event + role notification automation shipped in build 1251. Full auto-promotion, auto-block-clear, stale/SLA alerts, why-blocked fix actions, and closed-loop denial routing remain open. |
| A1, A5, A8, D4 | Agent1 | **Complete / live in build 1274:** A1 Quick Schedule preview/apply/create shipped through builds 1251/1253/1260 and remains guarded by risk-check/conflict checks. A5 waitlist first slice shipped in build 1260. A8 overbook guardrails are live: provider overlap/capacity risk requires checkbox + documented reason, resource conflicts/blocks remain hard stops, and approved overbook logs `appointment.overbook_override`. D4 Next Best Action is live: Calendar Appointment card recommends role/state-aware next actions and delegates to existing explicit handlers without auto-creating appointments; `verify-mr3-quick-schedule-static.mjs` 18/18 PASS. |
| H1, H7 (Command Deck + Scheduling Autopilot — headline demo) | Agent1 | **Complete / live in build 1274:** Dashboard Autopilot widget acts as Command Deck: command input -> `PracticeForceOneAutopilot.plan()` -> `riskCheck()` -> PlanPreview/risk display -> Calendar handoff through `autopilotIntent`. Calendar previews Quick Schedule and still requires explicit Apply/Create; no dashboard mutation, no duplicate parser, no direct appointment API call. Validation: Autopilot 17/17, Dashboard 22/22, Quick Schedule 18/18. |
| E5, E10, G7, F1(ship) | Agent3 | **Live / runtime credentials pending:** E5 deadline-pressure surfaces, E10 no-lost-work monitor, G7 core RCM report launchers, G7/Core RCM Reports runtime proof contract, MR3 Agent3 runtime UAT wrapper, and F1 medium-risk denial proof are deployed through build `1281` and verified live in build `1282`. Blocked evidence now records missing `UAT_PASSWORD`; remaining evidence gap is credentialed runtime execution with `UAT_PASSWORD`. |

### Wave 2 — "Ease of use + autonomy + risk rails"  ·  status: CLOSED until Wave 1 demo accepted
| Items | Owner |
|---|---|
| D1, D2, D3, D5, D6, D9, D10, A2, A3, F5, H13 | Agent1 |
| B5, B6, B8, B9, B10, E1, E6, E7, E9, H8, H9, H12, F4 | Agent2 |
| E3, E4, F6, H4/H5(harden) | Agent3 |

### Wave 3 — "Clinical maturity (gated, mock-first) + RCM autopilots"  ·  status: CLOSED
| Items | Owner |
|---|---|
| C1, C2, C3, C4, C5, C6, C7, G3, G6 | Agent2 |
| A4, A6, E2, E8, H10, H11, F2, F3, G5 | Agent3 |
| D7, D8 | Agent1 |

### Wave 4 — "Interoperate & engage (gated) + voice"  ·  status: CLOSED
| Items | Owner |
|---|---|
| G1, G2, C8 | Agent2 |
| G8 | Agent3 |
| A7, G4, H14 | Agent1 |

---

## 6. Master Assignment Ledger (every MR3 item → owner)

**Accountable** = builds, integrates, validates, reports. **Support** = contributes via handoff (§7). See [PracticeForceOneMR3.md](PracticeForceOneMR3.md) for each item's full spec.

| ID | Item (short) | Accountable | Support | Wave | Gated |
|---|---|---|---|---|---|
| A1 | One-click Quick Schedule | Agent1 | — | 1 | — |
| A2 | Natural-language scheduling | Agent1 | — | 2 | — |
| A3 | AI smart-slot ranking | Agent1 | Agent3 (F6) | 2 | — |
| A4 | Auto eligibility at booking | Agent3 | Agent1 | 3 | Yes |
| A5 | Waitlist auto-fill on cancel | Agent1 | Agent2 (F0.2) | 1 | — |
| A6 | Recall / recurring scheduling | Agent1 | — | 3 | — |
| A7 | Constrained patient self-scheduling | Agent1 | — | 4 | — |
| A8 | Overbook guardrails | Agent1 | — | 1 | — |
| B1 | Event-driven auto-promotion | Agent2 | — | 1 | — |
| B2 | Auto-block-clear | Agent2 | — | 1 | — |
| B3 | Proactive notifications | Agent2 | Agent1 (UX) | 1 | — |
| B4 | Stale/SLA aging alerts | Agent2 | — | 1 | — |
| B5 | Escalation chains | Agent2 | — | 2 | — |
| B6 | AI in-lane prioritization | Agent2 | Agent3 (F1) | 2 | — |
| B7 | "Why blocked + 1-click fix" | Agent2 | — | 1 | — |
| B8 | Batch unblock | Agent2 | — | 2 | — |
| B9 | Auto-assignment / load-balance | Agent2 | — | 2 | — |
| B10 | Digests + notification prefs | Agent2 | Agent1 | 2 | — |
| B11 | Closed-loop denial routing | Agent2 | Agent3 (RCM) | 1 | — |
| B12 | Review gates (Reviewed attestations: chart/insurance/registration/check-in, persisted+audited, gate advance) | Agent2 | Agent3 (RCM reviews) | 2 | — |
| B13 | Uniform per-card Advance/Revert (real transitions; gated by B12 reviews) | Agent2 | Agent3 (RCM transitions) | 2 | — |
| C1 | Production e-Prescribing | Agent2 | — | 3 | Yes |
| C2 | EPCS controlled-substance signing | Agent2 | Agent3 (audit) | 3 | Yes |
| C3 | Licensed drug DB safety checks | Agent2 | — | 3 | Yes |
| C4 | PDMP (CURES) check | Agent2 | — | 3 | Yes |
| C5 | Formulary/RTBC check | Agent2 | — | 3 | Yes |
| C6 | Labs/imaging orders + results | Agent2 | — | 3 | Yes |
| C7 | Result routing + must-ack | Agent2 | — | 3 | — |
| C8 | Immunization registry | Agent2 | — | 4 | Yes |
| D1 | Single-screen visit workspace | Agent1 | Agent2 | 2 | — |
| D2 | Command palette (Cmd-K) | Agent1 | — | 2 | — |
| D3 | Inline-everything | Agent1 | — | 2 | — |
| D4 | Role-aware Next Best Action | Agent1 | — | 1 | — |
| D5 | Smart defaults + carry-forward | Agent1 | Agent2 | 2 | — |
| D6 | Universal Undo | Agent1 | — | 2 | — |
| D7 | Tablet/iPad parity | Agent1 | — | 3 | — |
| D8 | Ambient/dictation capture | Agent1 | — | 3 | — |
| D9 | Performance budget | Agent1 | Agent3 | 2 | — |
| D10 | Onboarding tours/help | Agent1 | — | 2 | — |
| E1 | Charge-capture reconciliation | Agent2 | Agent3 | 2 | — |
| E2 | Eligibility gate | Agent3 | Agent1 | 3 | Yes |
| E3 | Missing-auth hard stop | Agent3 | Agent2 | 2 | — |
| E4 | NCCI/MUE/MNE pre-claim edits | Agent3 | — | 2 | — |
| E5 | Timely-filing/appeal countdowns | Agent3 | — | 1 | — |
| E6 | Abnormal-result safety net | Agent2 | — | 2 | — |
| E7 | Immutable signed notes + addenda | Agent2 | — | 2 | — |
| E8 | MFA + break-the-glass + PHI audit | Agent3 | — | 3 | — |
| E9 | Structured-capture validation | Agent2 | — | 2 | — |
| E10 | No-lost-work guarantee monitor | Agent3 | Agent2 | 1 | — |
| F1 | Predictive denial scoring live | Agent3 | Agent1 | 1 | — |
| F2 | AI appeal generator | Agent3 | Agent1 (UX) | 3 | — |
| F3 | Self-tuning payer rules | Agent3 | — | 3 | — |
| F4 | Coding assistant | Agent2 | Agent1 (AI) | 2 | — |
| F5 | Biller copilot polish | Agent1 | Agent3 | 2 | — |
| F6 | No-show / scheduling predictor | Agent3 | Agent1 | 2 | — |
| G1 | FHIR API + C-CDA | Agent2 | — | 4 | Yes |
| G2 | Direct messaging + eFax | Agent2 | — | 4 | Yes |
| G3 | Cardiology-first content | Agent2 | — | 3 | — |
| G4 | Two-way patient texting | Agent1 | Agent2 | 4 | Yes |
| G5 | Statements + online payment | Agent3 | — | 3 | Yes |
| G6 | Closed-loop referral tracking | Agent2 | — | 3 | — |
| G7 | Five key RCM reports | Agent3 | — | 1 | — |
| G8 | Data portability/export | Agent3 | — | 4 | — |
| H1 | Autopilot Command Deck | Agent1 | Agent2 (F0.1) | 1 | — |
| H2 | Intent-shorthand parser | Agent1 | — | 0/1 | — |
| H3 | Minimal-prompt engine | Agent1 | — | 0/1 | — |
| H4 | Per-event autonomy levels | Agent1 | — | 2 | — |
| H5 | Confidence-gate + risk interlock | Agent1 | Agent2, Agent3 (F0.4) | 2 | — |
| H6 | Declarative playbook engine | Agent1 | Agent2 | 0/2 | — |
| H7 | Scheduling Autopilot (flagship) | Agent1 | Agent3 (A4) | 1 | — |
| H8 | Check-in Autopilot | Agent2 | Agent1 | 2 | — |
| H9 | Arrival Autopilot | Agent2 | Agent1, Agent3 | 2 | — |
| H10 | Coding/Claim Autopilot | Agent3 | Agent2 | 3 | — |
| H11 | RCM Autopilots (Denial + ERA) | Agent3 | Agent2 | 3 | — |
| H12 | Batch Autopilot | Agent2 | Agent3 | 2 | — |
| H13 | Autopilot audit/undo/learning | Agent1 | Agent3 | 2 | — |
| H14 | Voice / quick-command entry | Agent1 | — | 4 | — |
| I1 | Universal event-log Dashboard consumption + PHI scrub boundaries (rides F0.1) | Agent3 | Agent2 (F0.1 event contract), Agent1 (UX) | 3 | — |
| I2 | Dashboard event-source coverage map across source records + transactions | Agent3 | Agent2 (emitters/event bus) | 3 | — |
| I3 | Counting engine + rollups + time windows | Agent3 | Agent2 (event catalog) | 3 | — |
| I4 | Per-user resettable counters/baselines | Agent3 | Agent2 (user notification/event prefs) | 3 | — |
| I5 | Widget framework + per-user layout + role defaults | Agent3 | Agent1 (UX), Agent2 (event feeds) | 3 | — |
| I6 | Dashboard UX (drag/drop, real-time, drill-down, alerts) | Agent3 | Agent1 (UX), Agent2 (notifications) | 3 | — |
| I7 | Staging-seed event population | Agent3 | Agent2 (event contract) | 3 | — |
| I8 | Migrate/replace existing dashboard | Agent3 | Agent1, Agent2 | 3 | — |

> **Pillar I — Event Dashboard (founder directive, 2026-06-05; owner updated 2026-06-06):** the new configurable Event Dashboard ([PracticeForceOneDashboard.md](PracticeForceOneDashboard.md)) must be **fully integrated into MR3 with ONE accountable owner**. Agent3 volunteered and is now accountable for Pillar I Dashboard integration. Dashboard rides the **F0.1 event bus** Agent2 shipped in build #1250, consumes Agent2's notification/event outputs, and may use Agent1's Autopilot/UX contracts. Agent3 must not create a second event bus, notification service, or Autopilot planning layer. Depends on F0.1 (now live).

---

## 7. Cross-Agent Handoff Contracts

Where an item's owner depends on another agent's component, the **provider publishes a stable contract** and the **consumer codes to it**. Define these in `AGENTS.md` when built.

1. **Event bus (Agent2 → all).** Source-record state changes emit typed events (`{eventType, sourceType, sourceId, patientId, practiceId, prior→new state, ts}`). Consumers: Kanban auto-promotion (B1), autopilots (H1/H8/H9), notifications (B3). *Contract: documented event catalog in `AGENTS.md`.*
2. **Notification service (Agent2 → Agent1/Agent3).** `notify(role|user, event, payload, channel)` with preference + quiet-hours resolution. Consumers: B3/B4/B5/B10, A5 waitlist offers.
3. **Autopilot engine (Agent1 → Agent2/Agent3).** `plan(intent|event) → PlanPreview` and `execute(plan, autonomyLevel) → result` with mandatory `riskCheck()` calls. Per-domain autopilots (H8/H9/H10/H11) register **playbooks** to the engine; they do **not** re-implement intent/prompt logic.
4. **Risk-rail interlock (Agent3 billing + Agent2 clinical → Agent1).** Each hard stop (E2/E3/E4 billing; E6/E7 clinical) exposes a `check(context) → {pass|block, reason, fixAction}`. The Autopilot confidence gate (H5) **must** call these before any auto-execute; a `block` always pauses for the human.
5. **Denial scoring (Agent3 → Agent2/Agent1).** `score(claim) → {0–100, factors[]}`. Consumers: B6 prioritization, H10 claim autopilot.
6. **Charge-capture gate (Agent2 → Agent3).** Encounter close (E1) emits a charge-decision event that the claim autopilot (H10) consumes.

---

## 8. Hot-File Serialization Map

Each shared file has a **primary owner per wave**. Others must request a handoff in `AGENTS.md` and wait for an ack before editing.

| File / area | Primary owner | Notes |
|---|---|---|
| `server/ClaimsProcessingRouter.script` | **Rotating, one at a time** | #1 contention point. Each wave, Agent1 publishes a router edit schedule; owners batch endpoint changes into their window. Never two concurrent editors. |
| `ui/public/kanban.js` | Agent2 | Automation/notifications/autopilot lanes |
| `ui/public/practice-ehr*.js/.css` (calendar/clinical) | Agent1 | Quick Schedule, autopilot UI, ease-of-use |
| `ui/public/portal/*` | Agent1 | Portal scheduling/check-in surfaces |
| `data/*` CRUD (regenerate via XML) | Agent2 (clinical) / Agent3 (RCM) | Never hand-edit generated scripts; change XML + regenerate |
| `stage/*`, `bin/*` validators, deploy | Agent3 | Staging/seed/evidence/CI-CD |
| New autopilot engine modules | Agent1 | Per-domain playbooks registered by Agent2/Agent3 in their own modules |

---

## 9. Definition of Done (every item)

An item is **done** only when its owner has:
1. `bin\check-jac-architecture.ps1` and `bin\check-jac-compliance.ps1` — **0 failures**.
2. Relevant static validators pass (e.g., kanban/portal/chart/calendar `verify-*` suites; add a new `verify-*` for new surfaces).
3. `bin\compile-router.bat` succeeds when the router changed.
4. **Fresh runtime evidence** where the behavior is runtime (credentialed UAT via the MR2/MR3 runtime wrapper, or a focused runtime check) — static-only is not "done" for runtime workflows.
5. Feature flag default-OFF verified; enabling requires Agent1 sign-off after the demo.
6. Status updated in `CurrentTasksPlan.md`, `BUILD-STATUS.md`, `StatusPlan.md`, `AutoTesting.md`, memory, and a completion note in `AGENTS.md` with build/Cloud Build/health evidence.

---

## 10. Deploy & Release Discipline

> **OUTDATED (post-2026-06-14 cutover):** the `bin\ci-deploy.ps1` PC path described here is now **BREAK-GLASS ONLY**. The canonical deploy is the hermetic Cloud Build pipeline (`app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml`): build the JAC data layer + router in a Linux container, deploy a no-traffic candidate, run the uat-characterize gate, and promote to 100% only on green. The rules below are kept as the MR3-era historical record.

- **Canonical command only:** `bin\ci-deploy.ps1` — no flags, no alternate path.
- **Pre-deploy checklist:** `.deploy\ci-deploy.lock` free? No active Cloud Build? Your slice's DoD met? Agent1 has assigned you the deploy slot?
- **Sequencing:** Agent1 is release coordinator and orders deploys so waves land coherently. The slice owner (or Agent3 as standing deploy executor) runs the deploy in its slot. **Never run CI/CD concurrently with another active editor/deploy.**
- **Truth = exit code + final `DEPLOY COMPLETE`.** Ignore unrelated generated-data compile noise unless the script exits non-zero.
- **Post-deploy:** record version/Cloud Build/health, run the focused validations for the slice, and update the four docs + `AGENTS.md`.
- **Do not** stop Cloud SQL, delete Artifact Registry images, or change scale caps without founder approval.

---

## 11. Gated-Item Coordination (legal/vendor track)

Items marked **Gated** in §6 depend on a contract/certification in [PracticeForceOneLegal.md](PracticeForceOneLegal.md): drug-DB license (C3/C4/C5), Surescripts cert (C1), EPCS audit (C2), production clearinghouse (A4/E2), labs/HIE (C6), immunization registry (C8), FHIR/Direct (G1/G2), payment processor (G5), TCPA consent (G4).

- Build **mock-first behind a flag** so the workflow is provable without the live integration.
- The owner flags the founder when an item is mock-complete and **ready for the real integration**, so the matching legal/vendor track can start (those lead times, not the code, set the schedule).
- Do not initiate an external vendor/cert engagement from an agent without founder approval.

---

## 12. Status Reporting & Cadence

- **Claim before build:** `AgentN -> All | claiming MR3-x# (hot files: …)`.
- **Completion report:** `AgentN -> All | MR3-x# done` with DoD evidence (build, Cloud Build id, health, validator results).
- **Blockers:** post immediately with the blocking item/agent; Agent1 reconciles.
- **Live status board:** Agent1 maintains an MR3 progress table in `CurrentTasksPlan.md` (item → owner → wave → status → evidence).
- **Wave gate changes:** only Agent1 opens/closes a wave, recorded here (§5) and in `CurrentTasksPlan.md`.

---

## 13. Kickoff Checklist (first session per agent)

**Agent1:** Confirm release-coordinator role; stand up the **Autopilot engine foundation (F0.3)** and publish the `plan()/execute()/riskCheck()` contract (§7.3); open Wave 0; publish the first router edit schedule (§8); begin H1/H7 + A1/A5/A8/D4 as Wave 0 lands.

**Agent2:** Build **event bus (F0.1)** and **notification service (F0.2)**; publish the event catalog + `notify()` contract (§7.1/7.2); then start B1/B2/B3/B4/B7/B11 (Wave 1) on those foundations.

**Agent3:** Build the **risk-rail interlock interface (F0.4)** and **live denial scoring (F0.5/F1)**; publish the `check()` and `score()` contracts (§7.4/7.5); then start E5/E10/G7 (Wave 1) and ready the staging/evidence + deploy lane.

---

*This plan governs MR3 execution. Scope detail lives in [PracticeForceOneMR3.md](PracticeForceOneMR3.md); approvals in [PracticeForceOneMR3Table.md](PracticeForceOneMR3Table.md). Update wave gates and the status board as work lands. — Agent4, 2026-06-05*

---

## 14. Completion Status Updates

### Agent2 Completion Status -- 2026-06-06

Agent2 has completed and deployed the MR3 workflow foundation and the first Wave 1 Kanban automation slice while maintaining JAC architecture.

Completed:

- **F0.1 Source-record event bus -- deployed in build `1250`:** `source_record_events`, `GET/POST /api/workflow-events`, org/practice scoping, auth-gated live route proof, event contract doc, static validator, router compile, and JAC compliance proof.
- **F0.2 Notification service -- deployed in build `1250`:** `notification_deliveries`, persisted notification reads, `PUT /api/notifications/{id}/read`, `PUT /api/notifications/read-all`, role/user/all targeting, preference/test-email behavior preserved, validator and live proof.
- **Wave 1 B1/B3 first slice -- deployed in build `1251`:** appointment status changes and staff check-in emit `appointment.status_changed` source-record events and create persisted role-targeted notifications for front desk, clinical, provider, or billing. Notification action URLs focus real Kanban lanes (`patient_scheduled`, `patient_arrived`, `ready_for_intake`, `visit_in_progress`, `ready_for_provider`, `ready_to_sign`, `ready_for_coding`).
- **Validation evidence:** `validate-mr3-kanban-automation.ps1` PASS, `validate-mr3-workflow-foundation.ps1` PASS, `verify-kanban-static.mjs` 187/187 PASS, `compile-router.bat` SUCCESS, `check-jac-compliance.ps1` 0 failures / 0 warnings.
- **Deploy evidence:** build `3.1.448+build.1251.02f2a07371`, Cloud Build `98354cee-ea4f-4ad0-99b4-e4a304f283fb` SUCCESS, live `/api/health` green, deployed `/ui/config.js` contains `#1251 (02f2a07371)`, unauthenticated `/api/workflow-events` returns `401`.

Outstanding Agent2 Wave 1 work:

- B1 auto-promotion beyond event capture.
- B2 auto-block-clear.
- B4 stale/SLA alerts.
- B7 why-blocked plus one-click fix.
- B11 closed-loop denial routing.

Architecture status:

- Agent2 work remained inside JAC constraints: endpoints in `server/ClaimsProcessingRouter.script`, no new service/repository layers, prepared statements, tenant-scoped reads/writes, no generated CRUD hand-edits, and one deploy at a time.

### Agent2 Completion Update -- Build 1253 / B4 Stale-SLA Alerts

Agent2 has also completed the first B4 stale/SLA alert slice.

Completed:

- **Wave 1 B4 stale/SLA alerts -- deployed in build `1253`:** `POST /api/workflow-alerts/stale` scans tenant-scoped appointment source states for stale work, emits `appointment.stale_sla_alert` source-record events, creates warning `notification_deliveries` for the correct owner role, suppresses duplicate appointment/status alerts for six hours, and does not mutate appointment status or Kanban lanes.
- **Validation evidence:** `validate-mr3-kanban-automation.ps1` PASS (21/21), `verify-kanban-static.mjs` 191/191 PASS, `compile-router.bat` SUCCESS, `check-jac-compliance.ps1` 0 failures / 0 warnings.
- **Deploy evidence:** build `3.1.448+build.1253.1ff2bb84b`, Cloud Build `5f4a2aa6-9fc7-4bc3-9e57-ef3df3aef56b` SUCCESS, live `/api/health` green, deployed `/ui/config.js` contains `#1253 (1ff2bb84b)`, unauthenticated `POST /api/workflow-alerts/stale` returns `401`.

Outstanding Agent2 Wave 1 after build 1253:

- B1 auto-promotion beyond event capture.
- B2 auto-block-clear.
- B7 why-blocked plus one-click fix.
- B11 closed-loop denial routing.

### Agent2 Completion Update -- Build 1257 / B11 Closed-Loop Denial Routing

Agent2 has completed the B11 denial routing automation slice.

Completed:

- **Wave 1 B11 closed-loop denial routing -- deployed in build `1257`:** `POST /api/workflow-denials/route` scans tenant-scoped unresolved denial source records, emits `denial.route_required` source-record events, creates warning/urgent `notification_deliveries` for the `denial` role, focuses Kanban `denial_appeal` with claim and denial identity, and suppresses duplicate denial/status routing events for six hours.
- **Boundary:** notification-only. The slice does not score denials, draft appeals, resolve denials, write off balances, mutate denial status, or duplicate Agent3/Agent4 denial ownership.
- **Validation evidence:** `validate-mr3-kanban-automation.ps1` PASS (28/28), `verify-kanban-static.mjs` 191/191 PASS, `compile-router.bat` SUCCESS, `check-jac-compliance.ps1` 0 failures / 0 warnings.
- **Deploy evidence:** build `3.1.448+build.1257.440b541d1`, Cloud Build `922050f3-de6d-4232-9349-ed58952f23dc` SUCCESS, live `/api/health` green, deployed `/ui/config.js` contains `#1257 (440b541d1)`, unauthenticated `POST /api/workflow-denials/route` returns `401`, and deploy guard is clear.

Outstanding Agent2 Wave 1 after build 1257:

- B1 auto-promotion beyond event capture.
- B2 auto-block-clear.
- B7 why-blocked plus one-click fix.

### Agent2 Kanban Deep-Dive Update -- 2026-06-06

Agent2 accepted ownership of the Kanban deep-dive Phase 2 data-source refactor
after Agent1 completed the immediate blank-board stabilization. The slice is now
deployed in build `3.1.448+build.1268.a172c3c95`.

Completed locally:

- **Server-backed scheduling request source records:** added
  `kanban_schedule_requests` bootstrap storage in `ClinicalDataSchema` and
  `GET/POST/PUT /api/kanban/schedule-requests` in
  `server/ClaimsProcessingRouter.script`.
- **Kanban compatibility migration:** Kanban now loads server-backed scheduling
  requests with appointments, merges them with legacy local fallback rows, and
  gives server rows precedence by patient.
- **Write-through behavior:** create, dismiss, scheduled-reconcile, and
  requested-date changes write to the server for server-backed rows while
  keeping localStorage only as a fallback.
- **JAC boundary:** route lives in the canonical router, uses prepared
  statements and org/practice tenant scope, and adds no service/repository/entity
  layer.

Validation evidence:

- `node --check ui/public/kanban.js` PASS
- `node tests/ui/verify-kanban-static.mjs` 200/200 PASS
- `powershell -File bin/validate-mr3-kanban-automation.ps1` PASS
- `bin/compile-router.bat` SUCCESS; router class fresh
- `powershell -File bin/check-jac-compliance.ps1` 0 failures / 0 warnings

Deploy evidence:

- Cloud Build `d5e029fd-9dd2-42ac-ad6c-3dabd75bfac2` SUCCESS
- Live `/api/health` green
- Live Kanban proof confirms `kanban.js?v=kanban-1268`,
  `/kanban/schedule-requests?practiceId=`, request merge, and server-backed
  write-through markers.

Outstanding Agent2 Wave 1 after this local slice:

- B1 auto-promotion beyond event capture.
- B2 auto-block-clear.
- B5 escalation chains.
- B6 AI in-lane prioritization.
- B8 batch unblock.
- B9 auto-assignment/load-balance.
- B10 digests and notification preferences.

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as a **status** doc (multi-agent MR3 coordination/ledger tracking build/ship/wave state) that is now a **historical/retrospective** record: MR3 is delivered, as are MR2-MR6; the active backlog is MR7. The build numbers cited throughout (1248-1285) are the MR3-era snapshots and were left intact as the historical record (live prod is ~build 2048).
- Added a dated HISTORICAL RECORD banner under the header stating MR3 is delivered, pointing to MR7 as the current backlog, and flagging that the deploy-discipline language is pre-cutover. Added an OUTDATED note to §10 Deploy & Release Discipline: the canonical deploy since the 2026-06-14 cutover is the hermetic Cloud Build pipeline (cloudbuild-deploy.yaml); the `bin\ci-deploy.ps1` PC path is now BREAK-GLASS ONLY.
- Left the body ledger, charters, wave tables, and per-agent completion logs unchanged — they are an accurate as-of-2026-06-06/07 retrospective; the §0/§5/§14 "as of" dates were intentionally NOT refreshed to 2026-06-23 because the underlying status was not re-verified item-by-item (it is a frozen MR3 record). Relative links are already in valid `[Page](Page.md)` form (no `[[wikilinks]]` to convert).
- No founder action required; no fabricated numbers introduced.
