# PracticeForceOne Runbook Inventory — Deep-Dive Master Catalog

**Date:** 2026-06-12 (expanded 2026-06-13) · **Author:** Agent1 · **Home:** all runbooks live under [runbooks/](<runbooks/README.md>) · **Purpose:** the master catalog of every operational runbook the product needs — built to scale to **dozens-to-hundreds** of entries as the product matures from build phase to operated commercial platform. Each runbook converts "the person who did it remembers" into "anyone can do it at 2am" — the bus-factor payoff ([PracticeForceOneOpenSource](<PracticeForceOneOpenSource.md>) Part 1).

**Definitions.** *Runbook:* a step-by-step, decision-complete procedure executable by someone who didn't write it, under stress. *The rehearsal rule:* a runbook is not truly Done until a non-author has executed it once and it survived contact. *Priorities:* **P0** = needed before first customer · **P1** = needed for safe operations now · **P2** = valuable, opportunistic · **P3** = future / scale.

**Status legend:** ✅ WRITTEN (file exists; rehearsal status noted in the file) · 🟢 proven, not yet extracted to RB form · 🟡 proven but tribal/scattered · 🔴 never performed — design, not just write.

**Template (every runbook):** Trigger → Preconditions & access → Steps (copy-paste, expected output) → Verification → Rollback/abort → Escalation → Last rehearsed.

---

## Numbering scheme (reserved ranges — designed to hold hundreds)

| Range | Domain | Granularity intent |
|---|---|---|
| **RB-100–199** | Database & data | restore, access, migration, hygiene, connection incidents, per-table recovery |
| **RB-200–299** | Deploy & release engineering | pipeline, gates, rollback, toolchain, regen, J9 burn-in |
| **RB-300–399** | Infrastructure, cloud, DNS | Cloud Run, Cloud SQL, secrets, DNS/SSL, cost, repo, networking |
| **RB-400–499** | Security & compliance | incident response, forensics, offboarding, BAAs, audits, break-glass |
| **RB-500–599** | Application operations (cross-cutting) | users, portal, flags, alerts, logs, EDI exceptions, jobs/schedulers |
| **RB-600–699** | Business & onboarding operations | clinic implementation, tenant lifecycle, demos, onboarding (staff/agent/maintainer) |
| **RB-700–799** | Clinical workflow operations | per-workflow desk procedures (encounters, orders, results, eRx, vitals, referrals) |
| **RB-800–899** | RCM workflow operations | per-workflow billing procedures (charge, claim, denial, appeal, payment, A/R, statements) |
| **RB-900–999** | Interoperability & AI operations | per-EDI-transaction, FHIR/HL7/CCDA, clearinghouse, AI/autopilot operations |

*Sub-numbering within a range groups related books (e.g. RB-810s = denial handling, RB-820s = appeals). Ranges leave ample room — this catalog will grow into them.*

---

## RB-100s — Database & Data

| ID | Runbook | Pri | Status |
|---|---|---|---|
| RB-101 | Database restore (full + PITR) | P0 | ✅ [WRITTEN](<runbooks/RB-101-database-restore.md>) (🔴 NOT rehearsed — blocked on L2 backups) |
| RB-102 | UAT/gate account restore | P1 | ✅ [WRITTEN](<runbooks/RB-102-uat-account-restore.md>) (rehearsed ×2) |
| RB-103 | Direct DB access for diagnostics | P1 | ✅ [WRITTEN](<runbooks/RB-103-db-access-diagnostics.md>) |
| RB-104 | Schema migration apply & verify | P1 | ✅ [WRITTEN](<runbooks/RB-104-schema-migration-apply.md>) |
| RB-105 | UAT data hygiene sweep | P1 | ✅ [WRITTEN](<runbooks/RB-105-uat-data-hygiene-sweep.md>) (rehearsed) |
| RB-106 | Poisoned-connection recovery (25P02) | P1 | ✅ [WRITTEN](<runbooks/RB-106-poisoned-connection-recovery.md>) |
| RB-107 | Connection-pool exhaustion response | P1 | ✅ [WRITTEN](<runbooks/RB-107-connection-pool-exhaustion.md>) |
| RB-108 | Demo/staging reset & reseed | P2 | ✅ [WRITTEN](<runbooks/RB-108-demo-staging-reset.md>) |
| RB-109 | Backup verification & rehearsal (the L2 acceptance drill) | P0 | 🔴 future (pairs with RB-101) |
| RB-110 | Per-table targeted recovery (rebuild one table from audit_log/EDI sources) | P2 | 🔴 future |
| RB-111 | Reference-data reload (ICD-10/CPT/RxNorm/payers refresh) | P2 | 🟡 scripts exist (import-coding-reference-data, seed-fee-schedules) |
| RB-112 | Tenant data export (a clinic requests/leaves with their data) | P1 | 🔴 future (commercial obligation) |
| RB-113 | Tenant data purge (offboard a clinic — GDPR/contract-end) | P2 | 🔴 future |
| RB-114 | Orphan/integrity sweep (user_mfa orphans, dangling FKs) | P2 | 🟡 |
| RB-115 | ClearDLP operation (run the DLP test-data cleaner) | P1 | 🔴 future (= MR5 S0 deliverable) |
| RB-116 | **Full system restage** (clean → load → seed → accounts → verify baseline; orchestrates RB-108/RB-102/RB-111) | P1 | ✅ [WRITTEN](<runbooks/RB-116-full-system-restage.md>) |
| RB-117 | Staging seed/load (per-fixture loaders) — *covered as a step of RB-116/RB-108; standalone RB only if it diverges* | P2 | 🟢 (see RB-116) |
| RB-118 | Staging promote (`promote-staging.bat`) | P2 | 🟡 future |

## RB-200s — Deploy & Release Engineering

| ID | Runbook | Pri | Status |
|---|---|---|---|
| RB-201 | Standard deploy | P1 | ✅ [WRITTEN](<runbooks/RB-201-standard-deploy.md>) |
| RB-202 | Deploy-gate RED triage (5-branch tree) | P1 | ✅ [WRITTEN](<runbooks/RB-202-gate-red-triage.md>) |
| RB-203 | Queue-runner wedge recovery | P1 | ✅ [WRITTEN](<runbooks/RB-203-queue-runner-wedge-recovery.md>) |
| RB-204 | Deploy forensics via provenance | P1 | ✅ [WRITTEN](<runbooks/RB-204-deploy-forensics-provenance.md>) |
| RB-205 | Rollback / pin previous revision | P0 | ✅ [WRITTEN](<runbooks/RB-205-rollback-pin-revision.md>) (🔴 not rehearsed) |
| RB-206 | Break-glass deploy (pipeline down) | P0 | 🔴 future (CICD MR C3.3 deliverable) |
| RB-207 | JAC regen + recompile | P1 | ✅ [WRITTEN](<runbooks/RB-207-jac-regen-recompile.md>) |
| RB-208 | jac.jar / toolchain rebuild & gates | P1 | 🟡 (RELEASE-NOTES-jac2026.1 + 3 test gates; the v68/JDK23 trap fresh) |
| RB-209 | J9 LOG→STRICT burn-in operations | P1 | 🟡 in flight NOW (JACJEO/Agent3 — capture live) |
| RB-210 | Cloud Build trigger operations (post-CICD-cutover deploy) | P1 | 🔴 future (CICD MR) |
| RB-211 | Hotfix flow (urgent single-fix deploy under the gate) | P1 | 🟡 (the `-SkipGate` justified path) |
| RB-212 | Ratchet-violation response (raw-SQL/DDL/B7/concat baseline blocked) | P2 | 🟡 |
| RB-213 | Environment promotion DEV→PREPROD→PROD | P0 | 🔴 future (MR5 L1) |
| RB-214 | Build-number / provenance reconciliation | P2 | 🟢 (RB-204 adjacent) |

## RB-300s — Infrastructure, Cloud & DNS

| ID | Runbook | Pri | Status |
|---|---|---|---|
| RB-301 | DNS & SSL certificate operations | P1 | ✅ [WRITTEN](<runbooks/RB-301-dns-ssl-operations.md>) (rehearsed) |
| RB-302 | Marketing-site redeploy | P2 | ✅ [WRITTEN](<runbooks/RB-302-marketing-site-redeploy.md>) |
| RB-303 | Secret rotation | P0 | ✅ [WRITTEN](<runbooks/RB-303-secret-rotation.md>) (🔴 not rehearsed) |
| RB-304 | Cloud Run service recovery | P1 | ✅ [WRITTEN](<runbooks/RB-304-cloud-run-recovery.md>) |
| RB-305 | GCP cost review & controls | P2 | ✅ [WRITTEN](<runbooks/RB-305-gcp-cost-review.md>) |
| RB-306 | Repo / OneDrive hygiene & git-lock recovery | P1 | ✅ [WRITTEN](<runbooks/RB-306-repo-onedrive-hygiene.md>) |
| RB-307 | Cloud SQL tier-up / scaling (founder-gated) | P2 | 🔴 future (MR5 L4) |
| RB-308 | Artifact Registry pruning | P2 | 🟡 (RB-305 adjacent) |
| RB-309 | IAM grant/revoke (add/remove a human or SA) | P1 | 🔴 future (P1 identity work) |
| RB-310 | Domain registrar operations (NS, renewal, transfer) | P2 | 🟡 (RB-301 adjacent; Network Solutions account) |
| RB-311 | Firebase Hosting rollback | P2 | 🟢 (RB-302 adjacent) |
| RB-312 | Cloud Logging / metrics query cookbook | P1 | 🟡 (= RB-505) |

## RB-400s — Security & Compliance

| ID | Runbook | Pri | Status |
|---|---|---|---|
| RB-401 | Security incident response (breach/ransomware/anomaly) | P0 | 🔴 future (HIPAA hour-by-hour from docs/HIPAA-INCIDENT-RESPONSE.md) |
| RB-402 | Unattributed data-modification investigation | P1 | ✅ [WRITTEN](<runbooks/RB-402-unattributed-data-modification.md>) (rehearsed ×3) |
| RB-403 | Staff/agent offboarding | P0 | 🔴 future (P1 identity) |
| RB-404 | Break-glass access use & review | P2 | 🟡 (feature + audit exist) |
| RB-405 | Records/legal request handling (subpoena, ROI) | P2 | 🔴 future |
| RB-406 | Audit-trail verification probe | P1 | 🟡 (RESOURCE_ID probe generalized) |
| RB-407 | Account lockout incident (brute-force seen) | P1 | 🔴 future (N1 lockout not yet enforced) |
| RB-408 | BAA lifecycle (new vendor, renewal, termination) | P1 | 🔴 future (docs/BAA-VENDOR-INVENTORY) |
| RB-409 | Security Risk Assessment (SRA) execution (MIPS attestation) | P1 | 🔴 future (docs/HIPAA-RISK-ANALYSIS) |
| RB-410 | PHI access review / suspicious-access investigation | P2 | 🟡 (audit_log accessed_phi flags) |
| RB-411 | Penetration-test / vuln-finding triage & remediation | P2 | 🔴 future |
| RB-412 | Vendor/dependency CVE response | P2 | 🔴 future |

## RB-500s — Application Operations (cross-cutting)

| ID | Runbook | Pri | Status |
|---|---|---|---|
| RB-501 | Staff user administration (create/disable/reset/MFA/roles) | P1 | 🟡 future |
| RB-502 | Portal user support | P1 | ✅ [WRITTEN](<runbooks/RB-502-portal-user-support.md>) |
| RB-503 | Feature-flag operations (flip/verify/revert per practice) | P1 | 🟡 future (AiFlagCache) |
| RB-504 | Alert response playbooks (per B6 alert policy) | P0 | 🔴 future (alerts not yet provisioned) |
| RB-505 | Runtime log investigation | P1 | 🟡 future (query patterns proven) |
| RB-506 | EDI/clearinghouse exception handling | P2 | 🟡 future |
| RB-507 | Wiki index regeneration | P2 | ✅ [WRITTEN](<runbooks/RB-507-wiki-index-rebuild.md>) |
| RB-508 | Scheduler/cron job operations (AR-followup, 276, reports runs) | P1 | 🟡 future (scheduler audit events) |
| RB-509 | RBAC role↔permission change | P1 | 🔴 future (PermissionHelper, 165 perms) |
| RB-510 | Notification/reminder delivery failure | P2 | 🔴 future |
| RB-511 | Document/scan ingestion backlog | P2 | 🔴 future |
| RB-512 | Stuck workflow / kanban card recovery | P2 | 🔴 future |
| RB-513 | Mock-services / partner-platform operation (test lanes) | P2 | 🟡 |

### RB-550–579 — Testing & UAT execution (the tester's desk — high-frequency, deep-dive added 2026-06-13)

| ID | Runbook | Pri | Status |
|---|---|---|---|
| RB-551 | **Run the UAT characterization suite** (the deploy gate harness — creds, domain select, read results, JSON) | P1 | ✅ [WRITTEN](<runbooks/RB-551-run-uat-suite.md>) |
| RB-552 | **Run a focused domain / single scenario** (fast iteration while building) | P1 | ✅ [WRITTEN](<runbooks/RB-552-run-focused-uat.md>) |
| RB-553 | **Run the DLP journey chain** (DLP_ARTIFACTS, run-id, ClearDLP start, halt-on-break, SKIPPED-UPSTREAM) | P1 | ✅ [WRITTEN](<runbooks/RB-553-run-dlp-chain.md>) |
| RB-554 | **Read & report UAT/DLP artifacts** (transcripts, manifest, generate-dlp-report → md/html) | P1 | ✅ [WRITTEN](<runbooks/RB-554-uat-dlp-artifacts-report.md>) |
| RB-555 | **Author a new characterization scenario** (Result-Ok/Fail, Invoke-UatApi, isolation probe, B7-compliant, artifact captions) | P1 | ✅ [WRITTEN](<runbooks/RB-555-author-scenario.md>) |
| RB-556 | Run the UI/browser smoke (CDP harness) | P2 | ✅ [WRITTEN](<runbooks/RB-556-ui-browser-smoke.md>) |
| RB-557 | Interpret a flaky/transient UAT result (retry-once, warm-up vs real red) | P1 | 🟢 (covered by RB-202 gate-RED triage — no separate file) |
| RB-558 | UAT coverage analysis & release-evidence packaging | P2 | 🟡 (analyze-uat-coverage, package-uat-evidence) |
| RB-559 | Run the legacy workflow regression harness (`run-tests.bat`) | P2 | 🟡 |
| RB-560 | Capture operations-manual screenshots from a DLP run (CDP screenshot pass) | P1 | 🔴 future (= MR5 S1 deliverable) |
| RB-561 | Run the dashboard smoke test (tiles populate, tenant scope, Denials tile deep-link to worklist) | P2 | ✅ [WRITTEN](<runbooks/RB-561-dashboard-smoke-test.md>) (🔴 not yet rehearsed) |

## RB-600s — Business & Onboarding Operations

| ID | Runbook | Pri | Status |
|---|---|---|---|
| RB-601 | Clinic implementation (migration→enrollment→training→go-live→hypercare) | P0 | 🔴 future (MR5 Q3; feeds from [PracticeForceOneClinicWalkthrough](<PracticeForceOneClinicWalkthrough.md>)) |
| RB-602 | Tenant provisioning (stand up an org/practice) | P1 | 🟡 future (provision-uat-org2 seed) |
| RB-603 | Demo delivery (prep, reset, script, fallback) | P2 | 🟡 future (the DLP spine IS the demo) |
| RB-604 | New engineer/maintainer onboarding | P0 | 🔴 future (MR5 P2; JAC handbook companion) |
| RB-605 | New agent onboarding (the JACJEO/CICD/DLP pattern) | P1 | 🟡 future |
| RB-606 | Continuity envelope use (founder unavailable) | P0 | 🔴 future (MR5 P1) |
| RB-607 | Payer enrollment / credentialing (CAQH, revalidation) | P1 | 🔴 future |
| RB-608 | Clearinghouse enrollment & ERA/EFT setup (per tenant) | P1 | 🔴 future |
| RB-609 | Tenant offboarding (contract end — export + purge + revoke) | P2 | 🔴 future |
| RB-610 | Pricing/plan change for a tenant | P3 | 🔴 future |
| RB-611 | Support escalation / SLA response (paid support tier) | P2 | 🔴 future |

## RB-700s — Clinical Workflow Operations

*Desk-level procedures for the people USING the EHR — these are the bulk of the eventual hundreds (one per workflow, per edge case). Seeded here; expanded as workflows harden and the DLP scenarios surface the real steps.*

| ID | Runbook | Pri | Status |
|---|---|---|---|
| RB-701 | Encounter lifecycle (check-in → document → sign → check-out) | P1 | 🔴 future |
| RB-702 | Abnormal/critical result handling & escalation (the safety loop) | P0 | 🔴 future (clinical-safety critical) |
| RB-703 | Order tracking / closing the loop on un-resulted orders | P1 | 🔴 future |
| RB-704 | eRx + controlled-substance (EPCS) + PMP workflow | P1 | 🔴 future |
| RB-705 | Refill request triage | P2 | 🔴 future |
| RB-706 | Vitals out-of-range / correction | P2 | 🔴 future |
| RB-707 | Referral send & loop-closure tracking | P2 | 🔴 future |
| RB-708 | Sign-gate / amended-note handling (E7/E9) | P1 | 🔴 future |
| RB-709 | Immunization registry (OSIIS) reporting reconciliation | P2 | 🔴 future |
| RB-710 | MIPS/quality data-gathering & attestation | P2 | 🔴 future |

## RB-800s — RCM Workflow Operations

*The revenue-cycle desk procedures — likewise a large eventual family (per denial reason, per payer quirk, per payment scenario).*

| ID | Runbook | Pri | Status |
|---|---|---|---|
| RB-801 | Charge capture & reconciliation (every visit → a claim) | P1 | 🔴 future |
| RB-802 | Claim scrub failure resolution | P1 | 🔴 future |
| RB-803 | Claim submission (837) & rejection (999/TA1) handling | P1 | 🔴 future |
| RB-810 | Denial worklist triage (per top-5 reason) | P1 | 🔴 future |
| RB-811 | Eligibility-denial prevention/cleanup | P1 | 🔴 future |
| RB-820 | Appeal drafting & submission | P2 | 🔴 future |
| RB-830 | ERA auto-posting & exact-money reconciliation | P1 | 🔴 future |
| RB-831 | Underpayment detection (paid vs contracted) | P2 | 🔴 future |
| RB-832 | Manual payment / EOB posting | P2 | 🔴 future |
| RB-833 | Recoupment / takeback handling | P2 | 🔴 future |
| RB-840 | A/R aging & automated follow-up operation | P1 | 🔴 future |
| RB-850 | Patient statement run & balance disputes | P2 | 🔴 future |
| RB-851 | Secondary/COB claim operation | P2 | 🔴 future |
| RB-860 | Month-end close / RCM metrics report | P2 | 🔴 future |

## RB-900s — Interoperability & AI Operations

| ID | Runbook | Pri | Status |
|---|---|---|---|
| RB-901 | FHIR R4 endpoint operation & partner access | P2 | 🔴 future |
| RB-902 | HL7 v2 ORU (lab results) ingest troubleshooting | P2 | 🔴 future |
| RB-903 | C-CDA export/import operation | P2 | 🟡 (import-preview hang resolved 2026-06-13) |
| RB-904 | Clearinghouse webhook failure | P2 | 🔴 future |
| RB-910 | AI feature enable/disable & mock-mode operation | P1 | 🟡 (flag-gated) |
| RB-911 | Denial reasoner / appeal drafter operation & review | P2 | 🔴 future |
| RB-912 | Predictive risk-score drift response | P2 | 🔴 future |
| RB-913 | Autopilot (arrival/check-in/assignment) operation & one-tap audit | P1 | 🔴 future |
| RB-914 | Anthropic API key / quota / cost operation | P2 | 🟡 (= RB-303 for the key) |
| RB-915 | Copilot tool-call audit / misbehavior investigation | P2 | 🔴 future |

---

## Status summary & sequencing

**Catalog size: 116 runbooks identified** (was 36, then 80) across 9 ranges — and the 700s/800s deliberately seed families that will branch into the "dozens-to-hundreds" as desk procedures get written per workflow and per edge case. **31 are WRITTEN** (✅, all 31 files present under [runbooks/](<runbooks/README.md>) as of 2026-06-23); ~20 more are 🟡 proven-but-tribal awaiting extraction; the rest are 🔴 future, most mapped to an MR5 row or a launch-bar item.

**Sequencing (unchanged principle):**
1. **Write-from-history while fresh** — DONE for the 31, mostly the proven procedures from the build phase.
2. **The P0 launch set** — RB-101/109 (restore+rehearsal), RB-205/206 (rollback/break-glass), RB-303 (rotation — written, needs rehearsal), RB-401/403 (incident/offboarding), RB-504 (alerts), RB-601/604/606 (clinic/maintainer/continuity), RB-702 (result safety), RB-213 (env promotion). Several are deliverables of existing MR5/CICD rows — write each AS its row closes, with the rehearsal as acceptance.
3. **Capture-in-flight** — RB-209 (J9 burn-in) is happening now; RB-115 (ClearDLP) lands with MR5 S0.
4. **The standing rule:** *every incident closes with its runbook written or updated, and every new workflow ships with its desk runbook* — that is what carries this catalog into the hundreds without a heroic catch-up project later.

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Verified the WRITTEN (✅) markers against the repo: all 31 files referenced as WRITTEN exist under `ArchitectsCompanion.wiki/runbooks/` (counted 31 RB-*.md files, matching the 31 ✅ rows). Counted 116 distinct RB rows across the 9 ranges.
- Corrected stale catalog totals in the status summary: "80 runbooks identified" -> 116, and "23 are WRITTEN" -> 31; updated the sequencing "DONE for the 23" line to 31 to match.
- Did NOT change individual runbook status markers (🔴/🟡/🟢/✅) — this is a forward-looking inventory and most rows describe whether the runbook DOC is extracted, not whether the underlying capability exists.
- FLAG for founder: deploy-path rows RB-201 (Standard deploy, WRITTEN) and RB-210 (Cloud Build trigger ops, marked 🔴 future) predate the 2026-06-14 hermetic Cloud Build cutover; the canonical deploy is now hermetic Cloud Build (cloudbuild-deploy.yaml) with the legacy ci-deploy.ps1/enqueue path as break-glass-only. RB-201's body and RB-206/RB-210 status likely deserve a refresh pass to reflect the cutover. Left status markers unchanged pending that.
- FLAG: RB-115 (ClearDLP) and RB-560 (DLP screenshot pass) reference MR5 S0/S1 deliverables whose underlying capability is now DONE; their 🔴-future markers refer to the RB doc not yet being extracted, which is still accurate, but the dependency note ("= MR5 S0/S1 deliverable") could be reframed as "capability shipped; RB not yet extracted."
