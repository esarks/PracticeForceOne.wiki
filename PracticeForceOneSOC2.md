# PracticeForceOne (PF1) — SOC 2 Type II Readiness & Compliance Wiki

**Document ID:** `PF1-WIKI-SOC2-2026`  
**Last Updated:** October 31, 2026  
**Scope:** PracticeForceOne EHR, Practice Management, Revenue Cycle Management (RCM), and Patient Portal (`practiceforceone.net`)

---

## 1. Executive Summary

- **Formal Attestation Status:** **No — PracticeForceOne (PF1) as a legal entity does not yet hold an independent CPA-issued SOC 2 Type II examination report.** A SOC 2 Type II report cannot be achieved by software code alone; it requires engaging an AICPA-licensed CPA audit firm and completing a **3-to-12-month continuous observation window** verifying both technical controls and corporate/organizational procedures (HR onboarding/offboarding, vendor risk reviews, board governance, incident response drills, etc.).
- **Infrastructure Layer (Inherited Controls):** **Yes — 100% of PF1's production infrastructure runs on SOC 2 Type II, ISO/IEC 27001, and HIPAA-compliant Google Cloud Platform (GCP) managed services** (Google Cloud Run, Cloud SQL for PostgreSQL, Google Secret Manager, Cloud Build, and Google-managed TLS/edge protection).
- **Application Technical Controls (SOC 2 Trust Services Criteria Readiness):** **Yes — PF1 implements the core technical controls required for SOC 2 Type II (Security, Availability, Processing Integrity, Confidentiality, and Privacy)** directly in application code, database architecture, static CI ratchets, and multi-tier deployment governance.

---

## 2. PF1 Technical Control Mapping to AICPA SOC 2 Trust Services Criteria (TSC)

| SOC 2 Criterion | Control Objective | PF1 Production Implementation & Evidence |
| :--- | :--- | :--- |
| **CC6.1 — Logical Access & Authentication** | Restrict logical access to authorized users with strong authentication and session controls. | - JWT bearer authentication enforced across all API routes via `RequestAuth.script`.<br>- Passwords hashed with bcrypt (`AuthLoginRoutes.script`, `PortalAuthLoginRoutes.script`).<br>- Brute-force rate limiting and account lockout enforced on both staff and patient portal sign-in.<br>- Multi-Factor / Out-of-Band verification via SMS OTP (`SinchService.script` with 10-second idempotency deduplication) and 15-minute encrypted one-time clerk PINs.<br>- Role-Based Access Control (`RoleGuard`) verified by automated static ratchet (`bin/check-authorization-parity.mjs` at `0` violations). |
| **CC6.3 / CC6.6 — Multi-Tenant Isolation & Boundary Protection** | Prevent unauthorized cross-tenant or cross-facility data access or mutation. | - Strict organization (`org_id`) and practice (`practice_id`) scoping enforced via `RequestContext.script` (with pooled worker thread cleanup) and `PracticeScope.script`.<br>- Automated static ratchet (`bin/check-body-practice-writes.mjs` at `0` violations) prevents client request bodies from overriding session-established `practice_id` on write paths.<br>- Automated adversarial negative security gates verify `401`/`403` refusal on unauthenticated and cross-organization PHI probes. |
| **CC6.7 — Encryption in Transit & at Rest** | Protect sensitive data and PHI during transmission and storage. | - **In Transit:** TLS 1.2 / TLS 1.3 enforced on `https://practiceforceone.net` via Google Cloud Run managed certificates.<br>- **At Rest:** AES-256 encryption at rest on Cloud SQL for PostgreSQL (`claimsprocessing`) and automated backups.<br>- **Secrets Management:** Production database credentials, JWT signing keys, SMTP passwords, and API keys stored in **Google Secret Manager**.<br>- **Application-Level Field Encryption:** Temporary portal access PINs and sensitive tokens encrypted at rest. |
| **CC7.2 — Immutable Audit Logging & System Monitoring** | Log security events, administrative actions, and PHI access in an immutable audit trail. | - Every API request, authentication attempt, PHI read/write (`accessed_phi`), break-glass chart access, and administrative action is recorded in `audit_log` via `AuditWriter.script` and `ApiLogger.script`.<br>- `AuditWriter.script` automatically stamps `practice_id` from `RequestContext.establishedPracticeId()`, enforced by `bin/check-audit-practice-id.mjs` (`0` violations).<br>- Health and database pool telemetry exposed via `/api/health`. |
| **CC8.1 — Change Management & CI/CD Segregation** | Authorize, test, review, approve, and track all system and configuration changes before production release. | - **4-Tier Promotion Pipeline:** `DEV (:8080)` $\rightarrow$ `INT (:8090)` $\rightarrow$ `PREPROD` $\rightarrow$ `PROD (Cloud Run)`.<br>- **Mandatory Pull Request Governance (`scripts/pfo-pr.ps1`):** Every code or configuration change requires a formal Git branch (`pr/PR-XXXX-*`), a review packet (`.prs/PR-XXXX.md`), and independent reviewer approval (`CR-01` through `CR-05` checklist) before merge.<br>- **Immutable Promotion Ledger:** All merges and tier promotions are cryptographically SHA-logged in `.deploy-ledger/promotions.jsonl`.<br>- **Startup-Only DDL Seal:** `SchemaLifecycle.sealStartupDdl()` blocks runtime schema mutation on request paths (`bin/check-request-path-ddl.mjs` at `0` violations).<br>- **Canary Isolation:** Cloud Build pipeline (`jac2024/pipeline/cloudbuild.yaml`) stages `--tag canary` against an isolated `claimsprocessing_canary` database (`UAT_CANARY_PRACTICE_ID`) and runs `bin/purge-canary-practice.mjs` teardown before traffic promotion. |
| **C1.1 / C1.2 — Confidentiality & Disposal** | Identify, protect, and securely dispose of confidential information and synthetic test records. | - Confidential Charts (`confidential_charts_cf`) and Privacy Playbooks (`privacy_playbooks`) restrict sensitive records.<br>- Break-glass access reason prompt (`accessPurposePrompt`) logs explicit clinical/billing justification before chart access.<br>- Synthetic test patient purge requires mandatory legal attestation and writes an immutable record to `test_patient_deletion_audit`. |
| **P1.0 / PCI-DSS Alignment — Privacy & Payment Card Safety** | Collect, use, retain, and disclose personal and financial information in accordance with privacy commitments. | - Granular HIPAA Notice of Privacy Practices, Consent to Treat, Financial Responsibility, and 4-tier Media/Photography Authorization (`CHART_ONLY`, `EDUCATION`, `MARKETING`, `SOCIAL`) tracked per patient.<br>- **PCI-DSS Guardrail:** Raw credit card numbers (PAN) and CVV codes are strictly rejected by backend routes (`PCI_VIOLATION` 400 refusal); only tokenized Square payment references (`payment_token_id`) are stored. |

---

## 3. Approved External Positioning (Security Questionnaires & Customer Inquiries)

When responding to customer security questionnaires, enterprise procurement reviews, or HIPAA Business Associate Agreement (BAA) inquiries today:

### What to State (Accurate & Verifiable)
> *"PracticeForceOne is hosted on **SOC 2 Type II, ISO/IEC 27001, and HIPAA-certified Google Cloud Platform infrastructure** (Cloud Run, Cloud SQL for PostgreSQL, and Google Secret Manager) and is **architected to SOC 2 Type II Trust Services Criteria and HIPAA Security Rule technical controls**—including strict multi-tenant organization and practice isolation, role-based access control (RBAC), TLS 1.2/1.3 encryption in transit, AES-256 encryption at rest, comprehensive PHI audit logging, and a 4-tier CI/CD change-management pipeline with mandatory independent pull-request review."*

### What Not to Claim Yet
- Do **not** represent that the PracticeForceOne corporate entity itself holds an issued *"SOC 2 Type II Certification / Attestation Report"* until an independent AICPA CPA firm has completed the observation period and signed the examination report.

---

## 4. Roadmap to Obtain an Official PF1 SOC 2 Type II Attestation Report

To convert PF1's existing technical controls into a CPA-signed **SOC 2 Type II Report**:

1. **Phase 1 — Compliance Automation & Evidence Collection (Weeks 1–2):**
   - Connect a continuous GRC / compliance automation platform (**Vanta**, **Drata**, or **Secureframe**) via read-only integrations to:
     - GitHub repository (`esarks/ArchitectsCompanion`) — automatically ingests `.prs/PR-XXXX.md` independent code reviews and `.deploy-ledger/promotions.jsonl`.
     - Google Cloud Platform (`GCP`) — automatically verifies Cloud SQL encryption, Secret Manager usage, IAM MFA, and Cloud Run revision logs.
     - Identity & HR system — tracks employee onboarding, background checks, and annual security/HIPAA training.
2. **Phase 2 — Formal Corporate Security Policies & Risk Assessment (Weeks 2–4):**
   - Adopt and sign formal administrative policy documents (Information Security Policy, Access Control Policy, Incident Response & Breach Notification Plan, Disaster Recovery / Business Continuity Plan, Vendor Risk & BAA Inventory, and Annual Risk Assessment).
3. **Phase 3 — SOC 2 Type I Audit (Optional Point-in-Time Milestone, Month 2):**
   - Engage an AICPA-licensed CPA firm to issue a **SOC 2 Type I Report** confirming that all PF1 controls are suitably designed and implemented as of the audit date.
4. **Phase 4 — SOC 2 Type II Observation Window (Months 3–6):**
   - Operate continuously under the monitored controls for 3 to 6 months while the compliance platform collects automated evidence (PR approvals, deployment logs, access reviews, vulnerability scans, backup restore verification), culminating in the CPA-issued **SOC 2 Type II Report**.
