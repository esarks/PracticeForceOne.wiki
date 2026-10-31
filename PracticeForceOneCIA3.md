# PracticeForceOne (PF1) — Regulatory Security & CIA Triad Assessment (`CIA 3`)

**Document ID:** `PF1-WIKI-CIA3-2026`  
**Last Updated:** October 31, 2026  
**Scope:** PracticeForceOne EHR, Practice Management, Revenue Cycle Management (RCM), and Patient Portal (`practiceforceone.net`)  
**Regulatory Frameworks:** HIPAA Security Rule (45 CFR § 164.306(a)(1)), AICPA SOC 2 Trust Services Criteria, NIST SP 800-53 / CSF, ISO/IEC 27001

---

## 1. What Is the "CIA 3" (CIA Triad) in Regulatory Security?

In healthcare and enterprise regulatory security—specifically codified in the **HIPAA Security Rule (45 CFR § 164.306(a)(1): *"Ensure the confidentiality, integrity, and availability of all electronic protected health information the covered entity or business associate creates, receives, maintains, or transmits"*)**—the **CIA Triad ("CIA 3")** represents the three foundational pillars of information security:

1. **C — Confidentiality:** Ensuring that sensitive data (ePHI, PII, and financial data) is accessible **only** to authorized individuals, entities, or processes, and is never disclosed to unauthorized parties.
   - *HIPAA Mapping:* § 164.312(a)(1) Access Control & § 164.312(e)(1) Transmission Security.
   - *SOC 2 Mapping:* Common Criteria (CC6 Logical & Physical Access) + Confidentiality Criterion (C1).
2. **I — Integrity:** Ensuring that data is **accurate, complete, authentic, and has not been improperly altered, tampered with, or destroyed** in an unauthorized manner—both at rest and in transit.
   - *HIPAA Mapping:* § 164.312(c)(1) Integrity & § 164.312(b) Audit Controls.
   - *SOC 2 Mapping:* Processing Integrity Criterion (PI1) + Change Management (CC8).
3. **A — Availability:** Ensuring that authorized users (clinicians, staff, and patients) have **reliable, timely, and uninterrupted access** to clinical and operational systems whenever needed for patient care.
   - *HIPAA Mapping:* § 164.308(a)(7) Contingency Plan (Data Backup Plan, Disaster Recovery Plan, Emergency Mode Operation).
   - *SOC 2 Mapping:* Availability Criterion (A1).

---

## 2. Executive Scorecard: Where PF1 Stands Today

| CIA Pillar | Technical Posture | Regulatory / Operational Maturity | Summary Verdict |
| :--- | :---: | :---: | :--- |
| **1. Confidentiality** | **Strong (95%)** | **High** | Strict multi-tenant (`org_id` + `practice_id`) isolation, RBAC, TLS 1.2/1.3, AES-256 at rest, Google Secret Manager, and PCI card tokenization are enforced and ratchet-verified (`0` violations). |
| **2. Integrity** | **Strong (95%)** | **High** | Signed clinical encounter locking, immutable PHI audit trail (`audit_log`), sealed runtime DDL, and 4-tier PR change governance are active (`0` violations). |
| **3. Availability** | **Good (85%)** | **Moderate-High** | Cloud Run auto-scaling, Cloud SQL managed backups, health probes, and zero-downtime canary deploys are live; Regional HA failover drills and formal SLA/RTO/RPO runbooks are the main next step. |

---

## 3. Pillar-by-Pillar Assessment of PracticeForceOne

### Pillar 1: Confidentiality — Where PF1 Stands

#### Enforced in Production Today
- **Multi-Tenant & Cross-Practice Isolation (`0` Violations):**
  - Every API request resolves tenant scope through `RequestContext.script` (with pooled worker-thread `ThreadLocal` cleanup) and `PracticeScope.script`.
  - Static CI ratchet `bin/check-body-practice-writes.mjs` is at **`0` violations**, blocking any client request body from spoofing `practice_id` on write routes.
- **Authentication & Role-Based Access Control (`0` Violations):**
  - Staff and Portal authentication enforce bcrypt password hashing, brute-force account lockout, SMS OTP (`SinchService.script` with 10-second idempotency deduplication), and 15-minute encrypted one-time Portal PINs.
  - Static CI ratchet `bin/check-authorization-parity.mjs` is at **`0` violations**, verifying explicit role guards (`RoleGuard`) across privileged routes.
- **Encryption & Secrets Management:**
  - **In Transit:** 100% HTTPS (TLS 1.2/1.3) enforced on `https://practiceforceone.net` via Google Cloud Run managed certificates.
  - **At Rest:** AES-256 encryption on Cloud SQL (`claimsprocessing`) plus application-level encryption for sensitive tokens/PINs, with all production credentials stored in **Google Secret Manager**.
- **Clinical Privacy & PCI Guardrails:**
  - Break-glass chart access reason prompts (`accessPurposePrompt`), Confidential Charts (`confidential_charts_cf`), Privacy Playbooks (`privacy_playbooks`), 4-tier Photography Consent (`CHART_ONLY`, `EDUCATION`, `MARKETING`, `SOCIAL`), and strict `PCI_VIOLATION` rejection of raw credit card/CVV numbers.

#### Remaining Confidentiality Gap to Close (5%)
- **Mandatory Staff MFA:** While the Patient Portal enforces SMS OTP / timed encrypted PINs, requiring TOTP or SMS 2FA for all **staff and administrator** logins (`AuthLoginRoutes.script`) will further harden staff accounts against credential stuffing.

---

### Pillar 2: Integrity — Where PF1 Stands

#### Enforced in Production Today
- **Clinical Record Immutability (Signed Encounters & Messages):**
  - Once a provider signs an encounter, `encounter_signable_content` and `lockWhenSigned` lock the clinical record against silent edits; post-signature changes require formal addenda.
  - Patient and clinical messages are stored as permanent chart records that cannot be deleted.
- **Immutable Audit Trail (`0` Violations):**
  - `AuditWriter.script` and `ApiLogger.script` log every PHI access, login, export, and mutation into `audit_log` with automatic `practice_id` stamping (verified by `bin/check-audit-practice-id.mjs` at **`0` violations**).
  - Deleting synthetic test patients requires mandatory legal attestation and writes an immutable entry to `test_patient_deletion_audit`.
- **Database & Schema Integrity (`0` Violations):**
  - `SchemaLifecycle.sealStartupDdl()` locks schema changes after server startup so no HTTP request can run `CREATE`/`ALTER`/`DROP` (`bin/check-request-path-ddl.mjs` at **`0` violations**).
  - Canonical UI forms are governed via versioned `blueprint_releases` (`OasisBaseline@1.0.0`, `@pfo/tree-medical-primary@1.0.0`) rather than ad-hoc container startup file overwrites.
- **Segregated Change Management:**
  - Every change goes through `scripts/pfo-pr.ps1` (`create` $\rightarrow$ independent `approve` $\rightarrow$ `merge` $\rightarrow$ `promote`) across `DEV (:8080)` $\rightarrow$ `INT (:8090)` $\rightarrow$ `PREPROD` $\rightarrow$ `PROD`, cryptographically logged in `.deploy-ledger/promotions.jsonl`.

#### Remaining Integrity Gap to Close (5%)
- **Off-Database Log Archival (WORM):** Streaming `audit_log` rows to an append-only Google Cloud Logging / Cloud Storage bucket with a retention lock (Write-Once-Read-Many) ensures audit logs remain tamper-proof even against a database superuser.

---

### Pillar 3: Availability — Where PF1 Stands

#### Enforced in Production Today
- **Stateless Auto-Scaling Compute (Cloud Run):**
  - Production runs on managed Google Cloud Run containers (`us-central1`) that automatically scale instances with traffic and self-heal on container failure.
- **Zero-Downtime Canary Deployments:**
  - `jac2024/pipeline/cloudbuild.yaml` deploys new revisions with `--no-traffic --tag canary` against an isolated `claimsprocessing_canary` database and runs automated UAT + `/api/health` checks before routing 100% live traffic.
- **Database Connection Pooling & High-Speed Polling:**
  - Managed connection pooling (`DbConnectionFactory.script`), sub-40ms Kanban board polling (`PR-1363`), and Cloud SQL automated daily backups.

#### Remaining Availability Gaps to Close (15%)
1. **Cloud SQL Regional High Availability (HA) & Documented Restore Drills:**
   - Enabling Cloud SQL Regional HA (automatic synchronous standby failover across zones in `us-central1`) and executing quarterly **Point-in-Time Recovery (PITR) restore drills** with documented RTO (Recovery Time Objective) and RPO (Recovery Point Objective) metrics.
2. **External Uptime & Latency Alerting:**
   - Configuring Google Cloud Monitoring uptime probes on `https://practiceforceone.net/api/health` to dispatch immediate SMS/email alerts if latency or HTTP 5xx rates cross defined thresholds.
