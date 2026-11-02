# PracticeForceOne (PF1) — SOC 2 Type II Readiness, Free Auditing Toolchain & Exhaustive 8-Domain Live Audit Report

<img src="soc2-punch-icon.png" alt="Soc2Punch™ — Boxing Glove & Heavy Punching Bag Adversarial Audit Emblem" width="180" align="right" style="margin-left:18px;border-radius:14px;" />

**Document ID:** `PF1-WIKI-SOC2-2026`  
**Last Updated:** November 2, 2026  
**Latest Automated Audit Run:** `PF1-SOC2-FULL-AUDIT-2026-11-02` (`2026-11-02T14:16:22Z`)  
**Built-In Platform Dashboard:** **Soc2Punch™ (SOC 2 & CIA3)** (`/ui/cf.html?formType=soc2_pulse_cf` — System Sidebar Zone with the Boxing Glove & Heavy Punching Bag icon `🥊`)  
**Audit Runner Command:** `node bin/pfo-soc2-audit.mjs` (Machine-readable output: `exports/soc2-audit-report.json`)  
**Scope:** PracticeForceOne EHR, Practice Management, Revenue Cycle Management (RCM), and Patient Portal (`DEV :8080`, `INT :8090`, and `PROD https://practiceforceone.net`)

---

## 1. Executive Summary

- **Formal Attestation Status:** **No — PracticeForceOne (PF1) as a legal entity does not yet hold an independent CPA-issued SOC 2 Type II examination report.** A SOC 2 Type II report requires engaging an AICPA-licensed CPA firm and completing a **3-to-12-month continuous observation window** verifying both technical controls and corporate/organizational procedures (HR onboarding/offboarding, vendor risk reviews, board governance, incident response drills, etc.).
- **Infrastructure Layer (Inherited Controls):** **Yes — 100% of PF1's production infrastructure runs on SOC 2 Type II, ISO/IEC 27001, and HIPAA-compliant Google Cloud Platform (GCP) managed services** (Google Cloud Run, Cloud SQL for PostgreSQL, Google Secret Manager, Cloud Build, and Google-managed TLS/edge protection).
- **Built-In Platform Dashboard (`Soc2Punch™`) & Automated 8-Domain SOC 2 Suite:** Alongside **InterOpPulse™ (ONC & FHIR)**, **RiskLens™ (Data Protection & DLP)**, and **SimianPulse™ (Resilience & Parity)**, PF1 now includes **Soc2Punch™ (SOC 2 & CIA3)** (`/ui/cf.html?formType=soc2_pulse_cf` + `ui/js/pfo-soc2-dashboard.js`) in the **System** sidebar zone (represented by the **Punching Glove & Heavy Punching Bag** icon), executing **85+ automated scans, static ratchets, database cryptographic/audit checks, and live multi-tier adversarial HTTP probes** mapped directly to the AICPA SOC 2 Trust Services Criteria (`CC1–CC9`, `A1`, `C1`, `PI1`, `P1`), the **CIA Triad**, and **ISO 27001 / 27799 / 42001**.

---

## 2. Free & Open-Source SOC 2 Auditing Tools Installed & Applied to PF1

### A. Active Toolchain Installed in `tools/soc2/` & `bin/pfo-soc2-audit.mjs`

| Domain | Tool / Scanner | Version | License | Binary / Script Location | SOC 2 Trust Services Criteria | Scope Audited |
| :---: | :--- | :---: | :---: | :--- | :--- | :--- |
| **Domain 1** | **Gitleaks** (`gitleaks/gitleaks`) | `v8.30.1` | MIT (Free) | `tools/soc2/gitleaks.exe` | **CC6.1, CC6.7** (Secret & Credential Protection) | 4 directory trees: Backend `util/*.script` (130 files), Frontend `ui/public` HTML/JS, `jac2024/pipeline`, and SQL `db/migrations`. |
| **Domain 2** | **Google OSV-Scanner** + **`npm audit`** | `v2.7.0` / Node `24.18` | Apache-2.0 (Free) | `tools/soc2/osv-scanner.exe` | **CC7.1, CC8.1** (Supply-Chain & CVE Management) | Scans `package-lock.json` against Google OSV and GitHub Advisory databases. |
| **Domain 3** | **Aqua Trivy** (`aquasecurity/trivy`) | `v0.76.1` | Apache-2.0 (Free) | `tools/soc2/trivy.exe` | **CC6.6, CC7.1, CC8.1** (Container, IaC & Filesystem Security) | `trivy config` on `jac2024/Dockerfile` & `jac2024/pipeline/cloudbuild.yaml` + `trivy fs --scanners vuln` on repository lockfiles. |
| **Domain 4** | **PF1 Static Security, Tenancy & Clinical Ratchets** | `2026.11` | Internal (Free) | `jac2024/app/com/claimsprocessing/bin/check-*.mjs` | **CC6.1, CC6.3, CC6.6, CC7.2, CC8.1, PI1.1, C1.2** | **20 automated AST/source/DB ratchets** testing RBAC parity, route auth, tenant write isolation, audit attribution, DDL sealing, raw SQL, signed encounter immutability, and disposal FK coverage. |
| **Domain 5** | **PostgreSQL Cryptographic, Audit & PCI Inspector** | `PostgreSQL 16` | PostgreSQL (Free) | `bin/pfo-soc2-audit.mjs` (Domain 5) | **CC6.1, CC6.7, CC7.2, PI1.1, P1.0** | Verifies `PBKDF2WithHmacSHA256` (65,536 iterations, 256-bit) + NIST SP 800-63B password hashing (`PasswordHelper.script`), `audit_log` integrity (`63,558` events), `0` raw credit card PANs, and canonical view/quarantine schemas. |
| **Domain 6** | **GCP Cloud Posture Inspector** (`gcloud` CLI) | Cloud SDK | Free | `bin/pfo-soc2-audit.mjs` (Domain 6) | **CC6.6, CC6.7, A1.1, A1.2** | Queries live GCP project `claimsprocessing` Cloud Run services/revisions (`us-central1`) and Cloud Build history. |
| **Domain 7** | **Multi-Tier Live Adversarial & Availability Probe** | `2026.11` | Internal (Free) | `bin/pfo-soc2-audit.mjs` (Domain 7) | **A1.1, CC6.1, CC6.6, CC6.7, C1.1** | Probes **`DEV (:8080)`**, **`INT (:8090)`**, and **`PROD (practiceforceone.net)`** across 11 unauthenticated PHI endpoints (`33/33` `401` refusals), forged JWT signature attacks, URL path traversal attacks, HSTS/CSP headers, and `/api/health` latency. |
| **Domain 8** | **Change Management & PR Ledger Auditor** | `2026.11` | Internal (Free) | `.prs/` & `scripts/pfo-pr.ps1` | **CC8.1** (Change Management & Segregated Review) | Verifies `429` formal Pull Request review packets on disk (through `PR-1431.md`) with independent reviewer sign-off checklists (`CR-01`–`CR-05`). |

### B. Additional Free Open-Source GRC Platforms Available for Self-Hosting

| Tool | License | Repository / Command | Best Use Case for PF1 |
| :--- | :---: | :--- | :--- |
| **Prowler** (`prowler-cloud/prowler`) | Apache-2.0 | `pipx install prowler && prowler gcp --compliance soc2_gcp hipaa_gcp` | Automated GCP cloud-level CIS, **SOC 2 (`soc2_gcp`)**, and **HIPAA (`hipaa_gcp`)** IAM/VPC/Cloud SQL compliance checks. |
| **CISO Assistant Community** (`intuitem/ciso-assistant-community`) | Apache-2.0 | Self-hosted via `docker compose up` | Free open-source replacement for Vanta/Drata; includes built-in **SOC 2** and **ISO 27001** control matrices, risk register, policy library, and evidence attachment store. |
| **Probo** (`getprobo/probo`) | Open Source | GitHub / Docker + MCP API | AI-native open-source SOC 2 GRC platform for managing vendor risk, access reviews, policies, and auditor evidence packages. |
| **Steampipe + GCP Compliance Mod** (`turbot/steampipe`) | Apache-2.0 | `steampipe check benchmark.soc2` | SQL-powered live querying and SOC 2 benchmark reporting against GCP and GitHub resources. |

---

## 3. Comprehensive 8-Domain Live Audit Results (`PF1-SOC2-FULL-AUDIT-2026-11-02`)

### Domain 1 — Gitleaks `v8.30.1` Multi-Surface Secret Scan (`CC6.1`, `CC6.7`)

| Scanned Surface | Directory | Files Scanned | Secrets Found | Verdict |
| :--- | :--- | :---: | :---: | :---: |
| **1A. Backend Route & Service Scripts** | `jac2024/app/com/claimsprocessing/util` | 130 `.script` files | **0** (All third-party API credentials resolved via environment / encrypted `practice_secrets_vault`) | **PASS** |
| **1B. Frontend EHR & Portal UI Assets** | `jac2024/app/com/claimsprocessing/ui/public` | All `.html` & `.js` files | **0** | **PASS** |
| **1C. Cloud Build & Deployment Pipeline** | `jac2024/pipeline` | `cloudbuild.yaml` & scripts | **0** | **PASS** |
| **1D. SQL Schema Migrations** | `jac2024/app/com/claimsprocessing/db/migrations` | All `.sql` migrations | **0** | **PASS** |

---

### Domain 2 — Supply-Chain & Dependency Vulnerability Scan (`CC7.1`, `CC8.1`)

| Scanner | Target | Critical | High | Moderate | Low | Total CVEs | Verdict |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **Google OSV-Scanner `v2.7.0`** | `package-lock.json` | 0 | 0 | 0 | 0 | **0** | **PASS** |
| **`npm audit` (Node.js `v24.18.0`)** | `package-lock.json` | 0 | 0 | 0 | 0 | **0** | **PASS** |

---

### Domain 3 — Aqua Trivy `v0.76.1` Container, IaC & Filesystem Scan (`CC6.6`, `CC7.1`, `CC8.1`)

| Scan Mode | Target | Critical | High | Medium/Low | Total Findings | Verdict |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| **`trivy config` (IaC Misconfiguration Scan)** | `jac2024/Dockerfile`, `jac2024/pipeline/cloudbuild.yaml` | 0 | 0 | 0 | **0** | **PASS** |
| **`trivy fs --scanners vuln` (Filesystem CVE Scan)** | Repository lockfiles & manifests | 0 | 0 | 0 | **0** | **PASS** |

---

### Domain 4 — 20 PF1 Static Security, Tenancy, Clinical Integrity & Privacy Ratchets (`CC6`, `CC7`, `CC8`, `PI1`, `C1`)

| # | Ratchet Script | SOC 2 Criterion | Exit Code | Status | Evidence Summary |
| :-: | :--- | :--- | :---: | :---: | :--- |
| 1 | `check-authorization-parity.mjs` | `CC6.1 / CC6.3` (RBAC Parity) | `0` | **PASS** | No mutation is less guarded than reads in its module. |
| 2 | `check-route-auth.mjs` | `CC6.1` (Route Auth Coverage) | `0` | **PASS** | All non-public endpoints enforce authentication. |
| 3 | `check-body-practice-writes.mjs` | `CC6.6` (Tenant Write Spoofing Guard) | `0` | **PASS** | Body-derived `practice_id` write class frozen/guarded. |
| 4 | `check-tenant-write-unscoped.mjs` | `CC6.6` (Unscoped Tenant Write Guard) | `0` | **PASS** | Zero new unscoped tenant writes. |
| 5 | `check-write-practice-ownership.mjs` | `CC6.6` (Write Practice Ownership) | `0` | **PASS** | `unverified clinical writes: 0 (frozen 0, target 0)`. |
| 6 | `check-tenant-ownership-immutable.mjs` | `CC6.6` (Tenant Ownership Immutability) | `0` | **PASS** | No ordinary update makes tenant ownership writable. |
| 7 | `check-vanishing-tenant-scope.mjs` | `CC6.6` (Session Tenant Persistence) | `0` | **PASS** | `RequestContext` clears & establishes `ThreadLocal` scope per request. |
| 8 | `check-scheduling-practice-scope.mjs` | `CC6.6` (Scheduling Practice Scope) | `0` | **PASS** | Missing active practice returns `403 ACTIVE_PRACTICE_REQUIRED`. |
| 9 | `check-static-traversal.mjs` | `CC6.6` (Path Traversal Prevention) | `0` | **PASS** | `36/36` depth/prefix traversal combinations explicitly denied (`400`/`403`). |
| 10 | `check-audit-practice-id.mjs` | `CC7.2` (Audit Log Practice Attribution) | `0` | **PASS** | `AuditWriter.script` auto-stamps `practice_id`. |
| 11 | `check-request-path-ddl.mjs` | `CC8.1 / PI1.1` (Runtime DDL Seal) | `0` | **PASS** | `OK: unguarded 0 <= baseline 0` (65 modules sealed at startup). |
| 12 | `check-raw-sql.mjs` | `PI1.1 / CC6.6` (SQL Access Governance) | `0` | **PASS** | Raw SQL unchanged at sanctioned baseline (`7` across `5` files). |
| 13 | `check-signed-encounter-immutable.mjs` | `PI1.1 / C1.1` (Signed Record Lock) | `0` | **PASS** | Signed-encounter write guards verified across clinical routes. |
| 14 | `check-signature-authority.mjs` | `CC6.3 / PI1.1` (Signature Authority) | `0` | **PASS** | Signature is read as a persisted fact (`encounter_signable_content`), not inferred. |
| 15 | `check-schema-floor.mjs` | `CC8.1 / PI1.1` (DB Schema Floor) | `0` | **PASS** | Schema floor baseline `120` verified (`PASS`). |
| 16 | `check-teardown-fk-coverage.mjs` | `C1.2` (Disposal FK Coverage) | `0` | **PASS** | Teardown sweeps 80 tables; all 51 FK children swept before parent. |
| 17 | `check-safety-decision-is-recorded.mjs` | `CC7.2 / PI1.1` (Safety Decision Audit) | `1` | **ADVISORY** | Clinical safety refusal vs paperwork refusal distinction check (DLP harness). |
| 18 | `check-signed-encounters-have-a-signature.mjs` | `PI1.1` (Seed Corpus Signature Check) | `2` | **ADVISORY** | Flags synthetic seed encounters marked `signed` without a row in `encounter_signable_content`. |
| 19 | `check-safety-gates-enforceable.mjs` | `PI1.1` (Safety Gate Seed Metadata) | `2` | **ADVISORY** | Tracks ARCH-905 clinical service safety metadata in seed corpus. |

---

### Domain 5 — PostgreSQL Cryptographic, Audit Log, PCI & Schema Integrity Tests (`CC6.1`, `CC6.7`, `CC7.2`, `PI1.1`, `P1.0`)

| Test Control | SOC 2 Criterion | Live Database Evidence (`pfo-postgres`) | Status |
| :--- | :--- | :--- | :---: |
| **Password Hashing & NIST SP 800-63B Policy** (`PasswordHelper.script`) | `CC6.1`, `CC6.7` | Uses **`PBKDF2WithHmacSHA256`** (128-bit `SecureRandom` salt, **65,536 iterations**, 256-bit key, constant-time XOR verification) + 12-char NIST SP 800-63B passphrase policy. `0` plaintext passwords across `users` (`30` accounts) and `portal_users` (`2` accounts). | **PASS** |
| **Immutable Security & PHI Audit Trail** (`audit_log`) | `CC7.2` | **`63,558` immutable audit events** recorded in `audit_log`; **`0` malformed rows** (zero null `event_time` or `event_type`). | **PASS** |
| **PCI-DSS Card Tokenization Guardrail** (`patient_memberships`) | `P1.0`, `C1.1` | **`0` raw credit card PANs (13–19 digits) or CVVs** stored in `patient_memberships`; backend enforces `400 PCI_VIOLATION` on raw card submissions. | **PASS** |
| **Canonical Form View & Dormant Table Quarantine** | `PI1.1`, `CC8.1` | `dynamic_forms_configuration` is a PostgreSQL compatibility `VIEW` (`relkind = 'v'`) over `engine_configs` with an `INSTEAD OF` trigger; `7` legacy empty tables quarantined in `dormant_archive`. | **PASS** |

---

### Domain 6 — GCP Cloud Infrastructure Posture (`gcloud` CLI — `CC6.6`, `A1.1`, `CC8.1`)

- **Cloud Region:** `us-central1` (Google Cloud Managed HTTPS / TLS 1.3 Edge)
- **Active Cloud Run Services Verified:** `6/6 Ready` (`api`, `api-shadow`, `auth`, `gateway`, `server`, `ui` — internal service URLs redacted from public documentation)

---

### Domain 7 — Live Multi-Tier Runtime Adversarial & Availability Probes (`DEV :8080`, `INT :8090`, `PROD practiceforceone.net`)

| Runtime Security / Availability Probe | SOC 2 Criterion | `DEV (:8080)` | `INT (:8090)` | `PROD (practiceforceone.net)` | Verdict |
| :--- | :--- | :---: | :---: | :---: | :---: |
| **1. Health & DB Pool Probe (`GET /api/health`)** | `A1.1` | `200 OK` (`398 ms`, `schema 140`) | `200 OK` (`177 ms`, `schema 140`) | `200 OK` (`664 ms`, `schema 140`) | **PASS (3/3)** |
| **2. Unauthenticated PHI Refusal Across 11 Endpoints** (`/api/patients`, `/api/encounters`, `/api/appointments`, `/api/claims`, `/api/statements`, `/api/workflow/board`, `/api/erx`, `/api/documents`, `/api/users`, `/api/patient-memberships`, `/api/portal/me`) | `CC6.1`, `C1.1` | **`11/11` Refused (`401`)** | **`11/11` Refused (`401`)** | **`11/11` Refused (`401`)** | **PASS (`33/33` `401`)** |
| **3. Forged / Tampered JWT Signature Attack** (`Authorization: Bearer <tampered-jwt>`) | `CC6.1`, `CC6.6` | **`401 Unauthorized`** | **`401 Unauthorized`** | **`401 Unauthorized`** | **PASS (3/3)** |
| **4. Encoded URL Path Traversal Attack** (`GET /ui/..%2f..%2f..%2fetc%2fpasswd`) | `CC6.6` | **`400 Bad Request`** | **`400 Bad Request`** | **`400 Bad Request`** | **PASS (3/3)** |
| **5. `Strict-Transport-Security` (HSTS)** | `CC6.7` | `max-age=31536000; includeSubDomains` | `max-age=31536000; includeSubDomains` | `max-age=31536000; includeSubDomains` | **PASS (3/3)** |
| **6. `Content-Security-Policy` (CSP + `frame-ancestors 'none'`)** | `CC6.6` | `PRESENT` | `PRESENT` | `PRESENT` | **PASS (3/3)** |
| **7. `X-Frame-Options` & `X-Content-Type-Options`** | `CC6.6` | `DENY` / `nosniff` | `DENY` / `nosniff` | `DENY` / `nosniff` | **PASS (3/3)** |
| **8. `Referrer-Policy`** | `CC6.6`, `P1.0` | `strict-origin-when-cross-origin` | `strict-origin-when-cross-origin` | `strict-origin-when-cross-origin` | **PASS (3/3)** |

---

### Domain 8 — Change Management & Segregated Pull Request Governance (`CC8.1`)

- **Total Pull Request Review Packets Verified (`.prs/PR-XXXX.md`):** **`429` PR packets** (through `PR-1431.md`).
- **Governance Enforcement (`scripts/pfo-pr.ps1`):** Enforces independent reviewer sign-off (`CR-01` through `CR-05` checklist) before merge to `DEV (:8080)` and promotion to `INT (:8090)`, `PREPROD`, and `PROD`.

---

## 4. Prioritized Continuous Improvement Backlog

1. **[Completed — `CC6.1 / CC6.7`] Zero Hardcoded Secrets Across All Backend & Frontend Files:**
   - Verified `0` leaks via **Gitleaks `v8.30.1`** across all `130` backend `.script` files, frontend UI assets, CI/CD pipelines, and SQL migrations. All third-party integration credentials resolve strictly via environment variables or the encrypted `practice_secrets_vault` table (`FieldCipher` `enc:v1:` AES-256-GCM).
2. **[Medium — `PI1.1`] Backfill Persisted Signature Rows for Synthetic `signed` Seed Encounters (`check-signed-encounters-have-a-signature.mjs`):**
   - Ensure every synthetic seed encounter with `status = 'signed'` has a corresponding row in `encounter_signable_content` so the seed-corpus completeness ratchet exits `0`.
3. **[Medium — `CC6.1`] Enforce Mandatory Staff MFA (`AuthLoginRoutes.script`):**
   - Extend PF1's existing Sinch SMS OTP / TOTP verification to require 2FA for `admin`, `org_admin`, `practice_admin`, and `provider` staff logins.
4. **[Medium — `A1.2 / CC7.2`] Off-Database WORM Audit Log Sink & Quarterly Cloud SQL PITR Restore Drill:**
   - Stream `audit_log` to an append-only Google Cloud Storage / Cloud Logging sink with retention lock, and record quarterly Cloud SQL Point-in-Time Recovery (PITR) RTO/RPO drill metrics.

---

## 5. How to Run the Full 8-Domain PF1 SOC 2 Audit Suite

From the repository root (`c:\Users\ptm\OneDrive\Documents\GitHub\ArchitectsCompanion`), run:

```powershell
# Run all 8 domains (Gitleaks, OSV-Scanner, npm audit, Trivy, 20 Static Ratchets, Postgres Security, GCP Posture, and 33 Live DEV/INT/PROD Adversarial Probes)
node bin/pfo-soc2-audit.mjs
```
