# MR8 Production Readiness Report

**Date:** 2026-07-06 · **Author:** AgentMR8 (Activation & Certification Readiness mission) · **Audited against:** live build **1669** (`/api/health` healthy, DB 8ms), suite **480/480**, DLP7 **20/20 certified on 1669 itself** (AgentDLP, 2026-07-06 19:43Z — MFA assertions in enforced mode) · **Companions:** [Production Risk Register](<PracticeForceOneProductionRiskRegister.md>) · [First Customer Go-Live Checklist](<PracticeForceOneFirstCustomerGoLiveChecklist.md>) · [MR8 Table](<PracticeForceOneMR8Table.md>)

**Verdict in one line:** the MR8 feature surface is production-ready — every shipped feature has a flag, a rollback, audit coverage, and live verification — but the **platform posture around it is not yet customer-ready**: production takes **no scheduled backups**, still runs with **staging-mode switches on**, and has **no continuous monitoring/alerting**. All three are configuration decisions, not engineering.

> **Delta since this audit (2026-07-07, live build 1683):** ① **Encryption strengthened to 100%** — the pre-flip plaintext debt (178 rows) was backfill-encrypted with direct-DB proof (plaintext = 0 in every encrypted column, blind indexes complete); R13 is now load-bearing. ② **Release integrity closed** — cloud-lane provenance ships real commits, and R6's content-rollback class was retired by AgentMR7's promote ancestor-check + `:blessed` pinning (after the risk materialized once, build 1672, caught same-day). ③ **New gap found:** R15 audit-fallback log retention (~30d vs 6-yr HIPAA) — founder one-paster in the register. ④ **DLP7 re-certified 20/20 on 1681**; MR7 declared engineering-complete. ⑤ The three platform switches (R1/R2/R3) **remain open** — re-verified 07-07: Cloud SQL backups still off. New companions: [Revenue Activation Plan](<PracticeForceOneRevenueActivationPlan.md>) · [Competitive Landscape](<PracticeForceOneCompetitiveLandscape.md>) · [Support Procedures Kit](<PracticeForceOneSupportProceduresKit.md>).

---

## 1. Per-feature readiness (the 16 picks)

Legend: ✅ ready · ⚠ ready-with-note · ⛔ gap.

### Security / compliance / clinical / data (MR81 lane)

| Item | Prod config | Flag | Rollback | Logging/Audit | Tenant isolation | Verified | Verdict |
|---|---|---|---|---|---|---|---|
| **M8-21 RBAC** | `RBAC_ENFORCEMENT_ENABLED=true` + `RBAC_UI_GATING=true` in **both** deploy configs + live env | yes | **`RBAC_KILL_SWITCH`** env — instant, no redeploy | every grant/deny audited; admin actions AuditWriter-durable | universal `JacHttp→RbacGate` choke point; fail-open on infra failure | 29/29 route-map tests; live since 1534-era; founder-approved matrix | ✅ |
| **M8-22 Field encryption** | `FIELD_ENCRYPTION_ENABLED=true` + `FIELD_ENCRYPTION_KEY` (Secret Manager) in both configs + live env | yes | remove flag, **keep key env** (dual-read keeps ciphertext readable) | encrypt/decrypt failures fail-safe (never break a write) | encrypted fields still tenant-scoped by practice/org | raw-DB ciphertext + blind-index proof on 1658; 480/480 with encryption on | ✅ |
| **M8-23 Durable audit** | AuditWriter on every side-write; zero unchecked AUDIT_LOG | n/a (always on) | n/a — fallback IS the rollback | `[AUDIT-FALLBACK]` Cloud Logging stream with SHA-256 integrity; **proven during SEV1-1651** (zero audit loss through a total create outage) | org-scoped | live incident evidence + suite | ✅ |
| **M8-24 FHIR/USCDI export** | live; no flag (read-only surface) | — | revert commit | reads audited | org-scoped on every resource + `$everything` | suite + FHIR org-scope checks | ✅ |
| **M8-33 e-Rx refill** | live | — | revert commit | each action reply-checked + audited | practice-scoped | suite | ⚠ tracked follow-up: make the 3-write refill action atomic (JAC10 pattern) — noted, not customer-blocking |
| **M8-35 Imaging orders** | live via generated CRUD | — | revert commit | audited | org-B write-isolation UAT scenario | behavioral scenario in `uat-characterize.ps1` | ✅ *(stale ISSUES entry closed 2026-07-06 during this audit)* |
| **M8-54 Drug interactions** | built, **default-OFF** (`DRUG_INTERACTION_CHECK_ENABLED` not set) | yes | flag off | audited | practice-scoped | logic-verified; dormant by design pending licensed drug DB (partner, with M8-30) | ✅ dormant |
| **M8-12 Backup/DR** | **see §2.1 — the headline gap** | — | — | backup_journal audit table | n/a | ⛔ **restore never rehearsed; no schedule firing** | ⛔ |

### Revenue / engagement (MR82 lane)

| Item | State | Prod-readiness note |
|---|---|---|
| **M8-4 AI denial loop** | `DenialAutopilotExecutor` + reasoner/appeal-drafter/risk-scoring shipped | per-practice AI flags in `ai_feature_flags` (verified live: real+mock variants per practice, deliberate mix); autopilot default-OFF behind `MR3_AUTOPILOT_ENABLED` awaiting founder window. Full audit trail per action (K1 ledger). ✅ gated by design |
| **M8-41 Self-scheduling** | portal self-book endpoint live | booking guardrails = founder configuration at onboarding. ✅ |
| **M8-50 / M8-55** | build-vs-buy evaluations delivered | decisions, not deployments. ✅ n/a |
| **M8-2 / M8-3 / M8-6 / M8-40** | seams built, mock transport | activation packages in the [Vendor Activation Playbook](<PracticeForceOneVendorActivationPlaybook.md>). ✅ awaiting contracts |

**Cross-cutting verification evidence:** full workflow suite **480/480** (19 groups incl. Tenant Scope 49/49, Claim Lifecycle 79/79) on live with encryption+RBAC on; DLP7 end-to-end verification journey **20/20** on build 1664 (2026-07-06); characterization gate runs on **every deploy** (canary promotes only on green).

---

## 2. Platform posture findings (what would make deployment risky)

### 2.1 🔴 Backups: production currently takes ZERO scheduled backups

Verified 2026-07-06 against the live instance and DB:

- Cloud SQL **automated backups: DISABLED**; **PITR: disabled** (`gcloud sql instances list` — `enabled=False`).
- The app-level backup console (BackupRoutes: journal, retention, Cloud SQL on-demand backups via Admin API) is live, and the **scheduled executor shipped 2026-07-05** — but **`backup_settings.schedule_enabled = false`** (daily@02:00 configured, never switched on; last touched 06-30, before the executor existed).
- **Last successful backup: 2026-07-02** (on-demand). Four days of data currently unprotected. RPO today = "whenever someone last clicked backup."
- A restore has **never been rehearsed** (M8-12 drill unexecuted).

**Founder decision memo (plain English):** three independent switches, in order of urgency —
1. **Flip `schedule_enabled` on** in the backup console (Admin → Backups). Cost: pennies (7 retained on-demand backups). Effect: daily 02:00 backups start firing tonight. *There is no reason to leave this off.*
2. **Enable Cloud SQL automated backups + PITR** (`gcloud sql instances patch … --backup --enable-point-in-time-recovery`). Cost: storage for 7 daily backups + 7 days of WAL (single-digit $/month at current DB size). Effect: RPO drops from 24h to minutes. This was parked in MR7 (M7-31) as "revisit before first customer" — **we are now before the first customer.**
3. **Schedule the M8-12 restore drill** (your maintenance window; runbook procedure to be written into OPERATIONS.md as part of the drill — see [Operations Runbook Review](<PracticeForceOneOperationsRunbookReview.md>)).

### 2.2 🔴 Production runs with staging posture

Live env (verified on the running service): `JAC_ENV=staging` · `ALLOW_DESTRUCTIVE_STAGING_OPS=true` · `PORTAL_TEST_MODE=1`.

The founder's own Wave-1 precondition (M7-10: "test tools out of prod before real billing credentials") is not yet flipped. Phase 1 shipped the gate; **Phase 2 is a one-env-var flip** (`ALLOW_DESTRUCTIVE_STAGING_OPS` off) — but it will break the staging-restage workflows the fleet uses daily, so it needs a deliberate cutover: either **before the first customer** or **at vendor-credential time**, whichever comes first. `PORTAL_TEST_MODE` (M7-74) rides the same flip.

### 2.3 🟡 No continuous monitoring or alerting

- **Zero uptime checks** configured in Cloud Monitoring (verified — empty list).
- No alerting policy on `/api/health`, error rate, or DB availability that we could find.
- Current "monitoring" is point-in-time: the deploy-gate characterization suite + agents running DLP journeys. Nothing pages a human if production dies at 3am.

**Minimum bar before a paying customer:** one uptime check on `/api/health` + one alert channel (founder's email/phone) + a Cloud SQL down alert. ~30 minutes of console work; zero code.

### 2.4 🟡 Known open defects (other lanes, tracked)

| Defect | Impact | Owner / state |
|---|---|---|
| Cloud-path provenance degraded (`gitCommit: unknown` on `/api/health` — confirmed live on 1669) | can't identify shipped content from health; complicates incident response | AgentCICD, fix specified (pass `_GIT_SHA` substitution) |
| `:latest` tag can briefly serve gate-blocked bits on quick-redeploys | gated-but-unblessed content can reach traffic during a manual redeploy | AgentCICD, fix specified (`:blessed` tag pinning) |
| Connection-pool idle-in-transaction holder (18-min `SELECT 1` keepalive inside a never-closed txn, found during M8-22 DDL) | wedges DDL; potential lock-queue stalls | flagged 07-04, shared-connection hunt open |
| Recurring `25P01 Cannot commit when autoCommit` log noise (since 06-10) | log noise; possible latent txn bug | same hunt |
| Portal check-in review POST shadowed by 405 guard | staff can't mark portal check-in reviewed via API; workaround in use | portal lane (one-line fix specified in ISSUES.md) |
| SMTP = founder's personal Gmail (`Paul.esarks@gmail.com`) | deliverability limits + unprofessional sender for customer-facing mail | vendor decision — fold into M8-40's SendGrid contract |

### 2.5 ✅ What is genuinely strong (don't re-litigate these)

- **Env-wipe class defended**: `--update-env-vars` (merge) everywhere; both deploy configs carry the full superset and are verified in sync (this audit diffed them).
- **Four enforcement ratchets active** in release-preflight: raw-SQL (baseline 1018), write-reply honesty, phase1Classes packaging (would have caught SEV1-1651), test-strategy fingerprint block.
- **Safe-canary deploys**: no-traffic candidate → full characterization gate → promote-on-green; monotonic shared build counter across PC and cloud lanes.
- **Instant rollbacks**: RBAC kill switch (env), encryption flag-off with dual-read (env), revision re-promotion (gcloud, §2 of OPERATIONS.md).
- **Audit durability proven under fire**: the M8-23 fallback stream captured every audit event through the 1651 create outage.
- **HIPAA documentation suite** current (v2.0 compliance status, technical controls, risk analysis, incident response — May 2026).

---

## 3. Repairs made during this audit

1. **PatientRoutes update-path SQL/PHI leak fixed** (`2a6ccc0f4`): the PUT error path still embedded the full generated UPDATE + bound PHI in 500 bodies (create-path sibling of MR4-PATIENT-CREATE-500-LEAKS-SQL, which was already fixed). Now returns only the sanitized `ERROR:` line. Module compiles standalone; rides next deploy.
2. **Three stale ISSUES.md entries closed** with in-tree verification: M8-35 imaging (wired 07-03), gender CHAR(1) validation (both paths), create-path SQL leak.
3. **Four OneDrive conflict copies** removed from the wiki repo after byte-level verification (line-endings only, zero content divergence).

No other code was touched. No behavior changed except the sanitized error body.

---

## 4. Bottom line

| Dimension | Grade | One-liner |
|---|---|---|
| Feature completeness (16 picks) | **A** | 16/16 engineering-complete, live-verified |
| Feature safety (flags/rollback/audit) | **A−** | every risky surface has a no-redeploy rollback |
| Data protection at rest | **A−** | field encryption live; but see backups |
| **Data recoverability** | **F → C with 3 switches** | no scheduled backups, no PITR, no rehearsed restore |
| Environment hygiene | **C** | staging switches still on in prod |
| Monitoring/alerting | **D** | deploy-gate only; nothing continuous |
| Deploy/rollback machinery | **A** | canary + gates + ratchets, battle-tested |
| Documentation | **B+** | ops runbook strong; backup/restore + onboarding gaps (see Runbook Review) |

**The three decisions that change the grade** (all founder-actionable this week, zero engineering): enable backups (§2.1), flip staging posture (§2.2), add one uptime alert (§2.3). Everything else is on rails.
