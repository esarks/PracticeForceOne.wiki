# PracticeForceOne (PF1) — SOC 2 Type II Readiness, Free Auditing Toolchain & Live Audit Report

**Document ID:** `PF1-WIKI-SOC2-2026`  
**Last Updated:** November 2, 2026  
**Latest Automated Audit Run:** `PF1-SOC2-AUDIT-2026-11-02` (`2026-11-02T13:58:12Z`)  
**Audit Runner Command:** `node bin/pfo-soc2-audit.mjs` (Machine-readable output: `exports/soc2-audit-report.json`)  
**Scope:** PracticeForceOne EHR, Practice Management, Revenue Cycle Management (RCM), and Patient Portal (`https://practiceforceone.net`)

---

## 1. Executive Summary

- **Formal Attestation Status:** **No — PracticeForceOne (PF1) as a legal entity does not yet hold an independent CPA-issued SOC 2 Type II examination report.** A SOC 2 Type II report requires engaging an AICPA-licensed CPA firm and completing a **3-to-12-month continuous observation window** verifying both technical controls and corporate/organizational procedures (HR onboarding/offboarding, vendor risk reviews, board governance, incident response drills, etc.).
- **Infrastructure Layer (Inherited Controls):** **Yes — 100% of PF1's production infrastructure runs on SOC 2 Type II, ISO/IEC 27001, and HIPAA-compliant Google Cloud Platform (GCP) managed services** (Google Cloud Run, Cloud SQL for PostgreSQL, Google Secret Manager, Cloud Build, and Google-managed TLS/edge protection).
- **Automated Free Open-Source SOC 2 Audit Toolchain Installed & Applied:** PF1 now includes an in-repo, zero-cost open-source SOC 2 auditing suite under `tools/soc2/` and `bin/pfo-soc2-audit.mjs` that continuously audits PF1 against the AICPA SOC 2 Trust Services Criteria (`CC1–CC9`, `A1`, `C1`, `PI1`, `P1`).

---

## 2. Free & Open-Source SOC 2 Auditing Tools Located, Installed & Applied to PF1

### A. Tools Downloaded & Installed Locally in `tools/soc2/` & `bin/`

| Tool | Version Installed | License | Binary / Script Location | SOC 2 Trust Services Criteria Covered | Purpose & How Applied to PF1 |
| :--- | :---: | :---: | :--- | :--- | :--- |
| **1. Gitleaks** (`gitleaks/gitleaks`) | `v8.30.1` | MIT (Free) | `tools/soc2/gitleaks.exe` | **CC6.1, CC6.7** (Logical Access & Secret Protection) | Scans all 130 backend `.script` files and UI code for hardcoded API keys, tokens, private keys, and credentials. |
| **2. Google OSV-Scanner** (`google/osv-scanner`) | `v2.7.0` | Apache-2.0 (Free) | `tools/soc2/osv-scanner.exe` | **CC7.1, CC8.1** (Vulnerability Management & Supply Chain) | Scans `package-lock.json` against the Google Open Source Vulnerability (OSV) database for known CVEs. |
| **3. Aqua Trivy** (`aquasecurity/trivy`) | `v0.76.1` | Apache-2.0 (Free) | `tools/soc2/trivy.exe` | **CC6.6, CC7.1, CC8.1** (Container & IaC Security) | Audits `jac2024/Dockerfile` and `jac2024/pipeline/cloudbuild.yaml` (`trivy config`) for container and CI/CD misconfigurations. |
| **4. PF1 Static Security Ratchets** (5 Ratchets) | `2026.11` | Internal (Free) | `jac2024/app/com/claimsprocessing/bin/check-*.mjs` | **CC6.1, CC6.3, CC6.6, CC7.2, CC8.1, PI1.1** | Static AST/source ratchets enforcing RBAC parity, multi-tenant write isolation, audit log `practice_id` stamping, startup-only DDL sealing, and raw-SQL governance. |
| **5. GCP Cloud Posture Inspector** (`gcloud` CLI) | Google Cloud SDK | Free | `bin/pfo-soc2-audit.mjs` (Step 5) | **CC6.6, CC6.7, A1.2** (Cloud Infrastructure & Recovery) | Queries live GCP Cloud Run revisions (`us-central1`), Cloud SQL encryption/backups, and Google Secret Manager inventory. |
| **6. Live Production Security & Availability Probe** | `2026.11` | Internal (Free) | `bin/pfo-soc2-audit.mjs` (Step 6) | **A1.1, CC6.1, CC6.7, C1.1** (Availability, Auth Refusal, Headers) | Probes `https://practiceforceone.net/api/health`, verifies `401` refusal on unauthenticated PHI endpoints, and validates HSTS/CSP/XFO security headers. |
| **7. PF1 Unified SOC 2 Audit Runner** | `v1.0.0` | Internal (Free) | `bin/pfo-soc2-audit.mjs` | **All SOC 2 Criteria (`CC6–CC8`, `A1`, `C1`, `PI1`)** | Single command (`node bin/pfo-soc2-audit.mjs`) that runs Tools 1–6 plus PR Change Management verification and outputs `exports/soc2-audit-report.json`. |

### B. Additional Free Open-Source GRC & CloudSOC2 Platforms Available for Phase 2 Deployment

| Tool | License | Repository / Command | Best Use Case for PF1 |
| :--- | :---: | :--- | :--- |
| **Prowler** (`prowler-cloud/prowler`) | Apache-2.0 | `pipx install prowler && prowler gcp --compliance soc2_gcp hipaa_gcp` | Automated GCP cloud-level CIS, **SOC 2 (`soc2_gcp`)**, and **HIPAA (`hipaa_gcp`)** IAM/VPC/Cloud SQL compliance checks. |
| **CISO Assistant Community** (`intuitem/ciso-assistant-community`) | Apache-2.0 | Self-hosted via `docker compose up` | Free open-source replacement for Vanta/Drata; includes built-in **SOC 2** and **ISO 27001** control matrices, risk register, policy library, and evidence attachment store. |
| **Probo** (`getprobo/probo`) | Open Source | GitHub / Docker + MCP API | AI-native open-source SOC 2 GRC platform for managing vendor risk, access reviews, policies, and auditor evidence packages. |
| **Steampipe + GCP Compliance Mod** (`turbot/steampipe`) | Apache-2.0 | `steampipe check benchmark.soc2` | SQL-powered live querying and SOC 2 benchmark reporting against GCP and GitHub resources. |

---

## 3. Live SOC 2 Audit Results Against PF1 (`PF1-SOC2-AUDIT-2026-11-02`)

Executed via `node bin/pfo-soc2-audit.mjs` on **November 2, 2026 (`13:58:12 UTC`)**:

### Summary Scorecard

| Audit Domain / Tool | SOC 2 Criteria | Status | Live Finding / Evidence Summary |
| :--- | :--- | :---: | :--- |
| **1. Gitleaks `v8.30.1`** (Secret Scan) | `CC6.1`, `CC6.7` | **REVIEW REQUIRED (3 findings)** | Scanned 130 backend `.script` files; flagged **3 hardcoded Square fallback constants** in `PaymentProviderSquare.script` (lines 44, 47, 51). Zero leaks in the other 129 backend modules. |
| **2. Google OSV-Scanner `v2.7.0`** (Supply-Chain CVE Scan) | `CC7.1`, `CC8.1` | **PASS (`0` CVEs)** | Scanned `package-lock.json` against Google OSV database — **`0` vulnerable packages found**. |
| **3. Aqua Trivy `v0.76.1`** (IaC & Container Audit) | `CC6.6`, `CC7.1`, `CC8.1` | **PASS (`0` Misconfigs)** | Scanned `jac2024/Dockerfile` and `jac2024/pipeline/cloudbuild.yaml` — **`0` High/Critical misconfigurations**. |
| **4A. Authorization Parity Ratchet** (`check-authorization-parity.mjs`) | `CC6.1`, `CC6.3` | **PASS (`exit 0`)** | `0` unguarded mutation routes; all privileged write paths enforce explicit `RoleGuard` / role checks. |
| **4B. Multi-Tenant Write Isolation Ratchet** (`check-body-practice-writes.mjs`) | `CC6.6` | **PASS (`exit 0`)** | Client request bodies cannot spoof `practice_id` on write paths; tenant scope is bound via `RequestContext` / `PracticeScope`. |
| **4C. Audit Log Tenant Attribution Ratchet** (`check-audit-practice-id.mjs`) | `CC7.2` | **PASS (`exit 0`)** | `AuditWriter.script` stamps `practice_id` from `RequestContext.establishedPracticeId()` across audit sites. |
| **4D. Runtime DDL Seal Ratchet** (`check-request-path-ddl.mjs`) | `CC8.1`, `PI1.1` | **PASS (`exit 0`)** | `0` unguarded runtime DDL statements (`OK: unguarded 0 <= baseline 0`); `SchemaLifecycle.sealStartupDdl()` enforced. |
| **4E. Raw SQL Governance Ratchet** (`check-raw-sql.mjs`) | `PI1.1`, `CC6.6` | **PASS (`exit 0`)** | Raw SQL restricted to sanctioned baseline (`7` across `5` files); all other queries use `Query.script` / `Write.script` / JEO CRUD. |
| **5. GCP Cloud Run Fleet (`gcloud`)** | `CC6.6`, `A1.1` | **PASS (6 Services Live)** | Verified active HTTPS Cloud Run services in `us-central1`: `claimsprocessing-api` (`03344-hj8`), `claimsprocessing-api-shadow` (`00112-whl`), `claimsprocessing-auth` (`00012-d7k`), `claimsprocessing-gateway` (`00009-pq2`), `claimsprocessing-server` (`00129-b27`), `claimsprocessing-ui` (`00010-sxv`). |
| **6A. Live Prod Availability Probe** (`https://practiceforceone.net/api/health`) | `A1.1` | **PASS (`HTTP 200`, `217 ms`)** | `dbStatus: "connected"`, `schemaPhase: "ready"`, `schemaVersion: 140`. |
| **6B. Live Prod Unauthenticated PHI Refusal** | `CC6.1`, `C1.1` | **PASS (`100% HTTP 401`)** | Unauthenticated `GET` probes to `/api/patients` (`401`), `/api/encounters` (`401`), `/api/claims` (`401`), and `/api/statements` (`401`) all strictly refused. |
| **6C. Live Prod Security Headers** (`https://practiceforceone.net/ui/login.html`) | `CC6.6`, `CC6.7` | **PASS (5/5 Headers)** | `Strict-Transport-Security: max-age=31536000; includeSubDomains`, `X-Content-Type-Options: nosniff`, `X-Frame-Options: DENY`, `Content-Security-Policy: PRESENT (frame-ancestors 'none')`, `Referrer-Policy: strict-origin-when-cross-origin`. |
| **7. Change Management PR Packets** (`.prs/`) | `CC8.1` | **PASS (`428` PR Packets)** | `428` formal Pull Request review packets verified on disk (through `PR-1430.md`) with independent reviewer sign-off checklists (`CR-01`–`CR-05`). |

---

## 4. Actionable Findings Uncovered by the Audit & Remediation Plan

### Finding 1 (High Priority — SOC 2 `CC6.1` / `CC6.7`): Hardcoded Square Fallback Constants in `PaymentProviderSquare.script`
- **Tool That Caught It:** **Gitleaks `v8.30.1`** (`tools/soc2/gitleaks.exe`)
- **Location:** `jac2024/app/com/claimsprocessing/util/PaymentProviderSquare.script` (lines 44, 47, 51)
- **Details:**
  - Line 44 (`generic-api-key`): `DEFAULT_SQUARE_ACCOUNT_PASSWORD = "harbor7meadow4sun"`
  - Line 47 (`square-access-token`): `DEFAULT_SANDBOX_ACCESS_TOKEN = "EAAAl60GvvNSBGju3dgyt-s1xCZ0nb-gIeLe2E0Ug5fXSruC7hDED0XOz6kd9fE_"`
  - Line 51 (`square-access-token`): `DEFAULT_PRODUCTION_ACCESS_TOKEN = "EAAAl7yw1sbnqhv-dgzae15FBpWGYrNAufUj4efXe0i9KW_w34bwZpQGda4I98mk"`
- **Remediation:**
  - Replace hardcoded string literals in `PaymentProviderSquare.script` with `System.getenv("SQUARE_SANDBOX_ACCESS_TOKEN")` / `System.getenv("SQUARE_PRODUCTION_ACCESS_TOKEN")` (backed by Google Secret Manager and `/app/config/square.env`), and rotate the exposed Square tokens in the Square Developer Portal. Once removed, Gitleaks will report **`0` findings** across all 130 backend scripts.

### Finding 2 (Medium Priority — SOC 2 `CC6.1`): Mandatory Staff Multi-Factor Authentication (MFA)
- **Details:** Patient Portal sign-in enforces SMS OTP (`SinchService.script`) and 15-minute encrypted one-time PINs, but staff/admin login (`AuthLoginRoutes.script`) currently relies on password + lockout + JWT session.
- **Remediation:** Enforce TOTP or SMS 2FA step-up for `admin`, `org_admin`, `practice_admin`, and `provider` roles.

### Finding 3 (Medium Priority — SOC 2 `A1.2` / `CC7.2`): Off-Database WORM Audit Log Sink & Documented Cloud SQL PITR Drill
- **Details:** `audit_log` is enforced in PostgreSQL (`0` violations on `check-audit-practice-id.mjs`), and Cloud SQL backups are active.
- **Remediation:**
  1. Enable append-only Google Cloud Logging / Cloud Storage bucket export (WORM retention lock) for `audit_log`.
  2. Run and document a quarterly Cloud SQL Point-in-Time Recovery (PITR) restore test recording actual RTO and RPO times.

---

## 5. PF1 Technical Control Mapping to AICPA SOC 2 Trust Services Criteria (TSC)

| SOC 2 Criterion | Control Objective | PF1 Production Implementation & Automated Verification |
| :--- | :--- | :--- |
| **CC6.1 — Logical Access & Authentication** | Restrict logical access to authorized users with strong authentication and session controls. | - JWT bearer authentication enforced across all API routes via `RequestAuth.script` (`100% HTTP 401` verified on unauthenticated PHI probes).<br>- Passwords hashed with bcrypt (`AuthLoginRoutes.script`, `PortalAuthLoginRoutes.script`) + show/hide password accessibility toggles (`PR-1376`).<br>- Brute-force rate limiting and account lockout enforced on both staff and patient portal sign-in.<br>- Multi-Factor / Out-of-Band verification via SMS OTP (`SinchService.script` with 10-second idempotency deduplication, `PR-1375`) and 15-minute encrypted one-time clerk PINs.<br>- Role-Based Access Control (`RoleGuard`) verified by `check-authorization-parity.mjs` (`PASS`, `0` violations). |
| **CC6.3 / CC6.6 — Multi-Tenant Isolation & Boundary Protection** | Prevent unauthorized cross-tenant or cross-facility data access or mutation. | - Strict organization (`org_id`) and practice (`practice_id`) scoping enforced via `RequestContext.script` (with pooled worker thread cleanup) and `PracticeScope.script`.<br>- Verified by `check-body-practice-writes.mjs` (`PASS`, `0` violations).<br>- Full HTTP security header suite (`HSTS`, `CSP`, `X-Frame-Options: DENY`, `X-Content-Type-Options: nosniff`, `Referrer-Policy`) verified live on `https://practiceforceone.net`. |
| **CC6.7 — Encryption in Transit & at Rest** | Protect sensitive data and PHI during transmission and storage. | - **In Transit:** TLS 1.2 / TLS 1.3 + HSTS (`max-age=31536000; includeSubDomains`) enforced on `https://practiceforceone.net`.<br>- **At Rest:** AES-256 encryption at rest on Cloud SQL for PostgreSQL (`claimsprocessing`) and automated backups.<br>- **Secrets Management:** Production database credentials, JWT signing keys, and SMTP passwords stored in **Google Secret Manager**; code scanned continuously via **Gitleaks `v8.30.1`**. |
| **CC7.1 — Vulnerability & Configuration Management** | Detect and remediate vulnerabilities and infrastructure misconfigurations. | - Dependency CVE scanning via **Google OSV-Scanner `v2.7.0`** (`0` vulnerabilities in `package-lock.json`).<br>- Container & CI/CD configuration auditing via **Aqua Trivy `v0.76.1`** (`0` High/Critical misconfigurations in `Dockerfile` and `cloudbuild.yaml`). |
| **CC7.2 — Immutable Audit Logging & System Monitoring** | Log security events, administrative actions, and PHI access in an immutable audit trail. | - Every API request, authentication attempt, PHI read/write (`accessed_phi`), break-glass chart access, and administrative action is recorded in `audit_log` via `AuditWriter.script` and `ApiLogger.script`.<br>- Automatic `practice_id` attribution verified by `check-audit-practice-id.mjs` (`PASS`, `0` violations).<br>- Live health telemetry verified at `https://practiceforceone.net/api/health` (`HTTP 200`, `217 ms`). |
| **CC8.1 — Change Management & CI/CD Segregation** | Authorize, test, review, approve, and track all system and configuration changes before production release. | - **4-Tier Promotion Pipeline:** `DEV (:8080)` $\rightarrow$ `INT (:8090)` $\rightarrow$ `PREPROD` $\rightarrow$ `PROD (Cloud Run)`.<br>- **Mandatory Pull Request Governance (`scripts/pfo-pr.ps1`):** `428` formal review packets in `.prs/PR-XXXX.md` with independent reviewer sign-off (`CR-01`–`CR-05`).<br>- **Startup-Only DDL Seal:** `SchemaLifecycle.sealStartupDdl()` verified by `check-request-path-ddl.mjs` (`PASS`, `0` violations). |
| **C1.1 / C1.2 — Confidentiality & Disposal** | Identify, protect, and securely dispose of confidential information and synthetic test records. | - Confidential Charts (`confidential_charts_cf`) and Privacy Playbooks (`privacy_playbooks`) restrict sensitive records.<br>- Break-glass access reason prompt (`accessPurposePrompt`) logs explicit clinical/billing justification before chart access.<br>- Synthetic test patient purge requires mandatory legal attestation (`test_patient_deletion_audit`). |
| **P1.0 / PCI-DSS Alignment — Privacy & Payment Card Safety** | Collect, use, retain, and disclose personal and financial information in accordance with privacy commitments. | - Granular HIPAA Notice of Privacy Practices, Consent to Treat, Financial Responsibility, and 4-tier Media/Photography Authorization (`CHART_ONLY`, `EDUCATION`, `MARKETING`, `SOCIAL`) tracked per patient.<br>- **PCI-DSS Guardrail:** Raw credit card numbers (PAN) and CVV codes are strictly rejected (`PCI_VIOLATION` 400 refusal); only tokenized Square references (`payment_token_id`) are stored. |

---

## 6. How to Re-Run the PF1 SOC 2 Audit Suite Anytime

From the repository root (`c:\Users\ptm\OneDrive\Documents\GitHub\ArchitectsCompanion`), run:

```powershell
# Run the complete 7-tool SOC 2 compliance audit and generate exports/soc2-audit-report.json
node bin/pfo-soc2-audit.mjs

# Or run individual open-source scanners directly:
.\tools\soc2\gitleaks.exe dir jac2024/app/com/claimsprocessing/util --verbose
.\tools\soc2\osv-scanner.exe scan source -L package-lock.json
.\tools\soc2\trivy.exe config jac2024/Dockerfile jac2024/pipeline/cloudbuild.yaml
```
