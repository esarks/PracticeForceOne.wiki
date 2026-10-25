# PracticeForceOne™ — Executive Security, Backup & Business Continuity Report (`10-2026`)
**Prepared For:** Clinic Ownership & Medical Leadership  
**Platform:** PracticeForceOne Cloud EHR, Practice Management & Patient Portal (`https://practiceforceone.net`)  
**Certification Date:** October 25, 2026  
**Audited By:** PracticeForceOne Cloud Resilience & Security Engineering (`SimianPulse™` 9-Unit Continuous Audit Fleet)

---

## 1. Executive Summary

PracticeForceOne operates on a **multi-zone, enterprise-grade Google Cloud Platform (GCP) architecture** engineered for **zero data loss (`0-second RPO` on hardware/system crashes)**, **automatic cross-zone failover (`< 60-second RTO`)**, **cryptographic protection of Patient Health Information (PHI) and credentials**, and **tamper-proof clinical record immutability**.

Every clinical encounter, vital sign, treatment line, consent signature, and patient payment is protected by **six independent layers of defense**:
1. **100% Synchronous ACID Write Durability** (`fsync=on`, `synchronous_commit=on`, `full_page_writes=on`).
2. **Regional High-Availability Database Clustering** (Live Primary in `us-central1-c` paired with a synchronous Hot Standby Replica in `us-central1-a`).
3. **Continuous Point-in-Time Recovery (PITR) & 14-Day Automated Backups** (`archive_mode=always`, streaming transaction logs to Google Cloud Storage so the database can be restored to any exact second across the past 7 days).
4. **Two-Arm Verified Pre-Release Snapshots** (Every software update takes a full backup and test-restores it in an isolated verification container before any release goes live).
5. **Mandatory Wire-Level TLS 1.3 Encryption (`sslMode = ENCRYPTED_ONLY`)** (All database connections enforce `TLSv1.3` with `TLS_AES_256_GCM_SHA384`; unencrypted connections are rejected at the PostgreSQL `pg_hba.conf` gate).
6. **Cryptographic & Clinical Record Immutability** (`PBKDF2-HMAC-SHA256` password hashing, fail-closed `AES-256-GCM` field-level PHI encryption, constant-time `HS256` JWT verification, and database-enforced locks on signed clinical encounters).

---

## 2. Database Backup, Disaster Recovery & Uptime Architecture

```mermaid
flowchart LR
    subgraph APP["Multi-Zone Cloud Run Tier (us-central1)"]
        CR1["Warm Production Instance\n(TLS 1.3 · HSTS · Strict RBAC)"]
    end

    subgraph HA["Google Cloud SQL Regional High Availability"]
        PRI["Primary PostgreSQL 15\nZone: us-central1-c\nfsync=on · synchronous_commit=on\nsslMode=ENCRYPTED_ONLY"]
        STB["Hot Synchronous Standby\nZone: us-central1-a\nAuto-Failover < 60s"]
        PRI <==>|"Synchronous Block Replication"| STB
    end

    subgraph BKP["3-Layer Backup & Recovery Vault (Google Cloud Storage)"]
        PITR["Continuous WAL Archiving (PITR)\narchive_mode = always\n7-Day Second-by-Second Rollback"]
        SNAP["14 Daily Automated Snapshots\n06:00 UTC Storage-Level Backups"]
        TWOARM["Two-Arm Pre-Release Backups\nVerified Test-Restore Before Every Update"]
    end

    CR1 ==>|"TLS 1.3 Encrypted Writes"| PRI
    PRI ==>|"Continuous Stream"| PITR
    PRI ==>|"Daily 06:00 UTC"| SNAP
    PRI ==>|"Pre-Deployment"| TWOARM
```

### Live Verified Database & Backup Settings (`claimsprocessing-db`)

| Protection Layer | Live Production Setting | What This Means for Your Clinic |
| :--- | :--- | :--- |
| **High-Availability Topology** | `REGIONAL` (`us-central1-c` Primary + `us-central1-a` Hot Standby) | If an entire Google Cloud data center zone experiences a power or network outage, PracticeForceOne automatically fails over to the secondary zone in **under 60 seconds** with **zero lost patient records**. |
| **Database Wire Encryption** | `sslMode = ENCRYPTED_ONLY` (`TLSv1.3` / `TLS_AES_256_GCM_SHA384`) | Every database connection from Cloud Run and administrative tools is encrypted in transit; unencrypted connections are rejected by PostgreSQL. |
| **Transaction Crash Safety** | `fsync = on` · `synchronous_commit = on` · `full_page_writes = on` | No chart save, intake form, or checkout payment is confirmed on screen until it is physically written to redundant solid-state storage in both zones. |
| **Point-in-Time Recovery (PITR)** | `ENABLED` (`archive_mode = always`, `7-Day` Continuous WAL Log Retention) | Continuous Write-Ahead Logs (WAL) are streamed to Google Cloud Storage. The clinic database can be restored to **any exact second** within the last 7 days (`~0–5 second` Recovery Point Objective). |
| **Automated Daily Backups** | `ENABLED` (`14` Retained Daily Snapshots at `06:00 UTC`) | Two full weeks of independent daily volume snapshots are retained automatically in multi-regional Google Cloud Storage. |
| **Pre-Release Verified Backups** | **Two-Arm Verification** (`Arm 1` Dump + `Arm 2` Live Restore Proof) | Before any software update is promoted, the system takes a fresh production backup and **proves it restores cleanly** into an isolated test database, verifying 100% match of patients, encounters, notes, and audit logs. |
| **Accidental Deletion Lock** | `deletionProtectionEnabled = true` | Hardware-level Google Cloud lock that blocks any operator or script from accidentally deleting the production database instance. |

---

## 3. Recovery Time (`RTO`) & Data Protection (`RPO`) Guarantees

| Failure Scenario | System Response | Data Lost (`RPO`) | Recovery Time (`RTO`) |
| :--- | :--- | :---: | :---: |
| **1. Application Server Crash or Traffic Spike** | Google Cloud Run automatically routes requests across healthy multi-zone containers (`min-instances=1`, auto-scaling up to `10` instances). | **`0 seconds` (Zero data lost)** | **`< 5 seconds`** *(Automatic)* |
| **2. Database Server Reboot or Hardware Fault** | Committed transactions are replayed automatically from synchronous persistent SSD Write-Ahead Logs (`fsync=on`). | **`0 seconds` (Zero data lost)** | **`< 60 seconds`** *(Automatic)* |
| **3. Entire Data Center Zone Outage (`us-central1-c`)** | Regional High Availability automatically promotes the synchronous hot standby in `us-central1-a`. | **`0 seconds` (Zero data lost)** | **`< 60 seconds`** *(Automatic)* |
| **4. Bad Software Update or Deployment Anomaly** | Zero-traffic canary gate tests 258 automated clinical/UAT checks before cutover; post-cutover monitor auto-rolls back to the prior warm revision if any health sample fails. | **`0 seconds` (Zero data lost)** | **`< 10 seconds`** *(Automatic)* |
| **5. Accidental Data Modification / Point-in-Time Restore** | Continuous WAL archiving (`archive_mode=always`) allows restoration to the exact second prior to an unwanted change. | **`~0 – 5 seconds`** | **`~5 – 10 minutes`** |

---

## 4. Encryption, Password Security & Clinical Record Immutability

### 4.1 Password & Authentication Security
- **Zero Plaintext Passwords**: Every staff (`users`) and patient portal (`portal_users`) password is hashed using **`PBKDF2WithHmacSHA256`** with **65,536 iterations**, a unique **128-bit cryptographic random salt**, and a **256-bit derived key**, verified using constant-time bitwise comparison to prevent timing attacks.
- **Cryptographic Session Tokens (`PR-1142`)**: Staff and patient sessions use signed **`HMAC-SHA256` (`HS256`)** JSON Web Tokens with constant-time signature validation (`MessageDigest.isEqual`), JSON claim escaping, and strict tenant scoping (`org_id` and `practice_id`).
- **Google Cloud Secret Manager (`8/8` Runtime Secrets)**: Database credentials, JWT signing keys, SMTP credentials, PHI encryption keys, payment webhook secrets, object storage secrets, and AI API keys are stored in hardware-backed **Google Cloud Secret Manager**—never exposed to browser clients or plaintext deployment manifests.

### 4.2 Encryption in Transit & At Rest
- **In Transit (HTTPS + Database TLS 1.3)**: All patient portal and clinic EHR traffic is encrypted via **TLS 1.3** with **HTTP Strict Transport Security (`HSTS`, 1-year `max-age` with `includeSubDomains`)**, **Content-Security-Policy (`CSP`)**, and clickjacking protection (`X-Frame-Options: DENY`). All PostgreSQL connections enforce **`sslMode = ENCRYPTED_ONLY`** (`TLSv1.3` `TLS_AES_256_GCM_SHA384`).
- **At Rest (Storage Layer)**: All database volumes, standby replicas, automated backups, WAL archives, and clinical media buckets (`gs://claimsprocessing-clinical-media`) are encrypted at rest using **Google-managed AES-256 encryption**.
- **At Rest (Application Field Layer — `PR-1142`)**: Sensitive regulated PHI fields are additionally encrypted inside the application prior to database storage using **fail-closed `AES-256-GCM` (`enc:v1:`)** with 96-bit random initialization vectors, 128-bit authentication tags, and **`HMAC-SHA256` (`bx1:`)** blind indexes.

### 4.3 Medical-Legal Clinical Record Immutability (`Ruling 12D`)
- Once a provider signs a clinical encounter (`status = 'signed'`), **both the API layer and four PostgreSQL database triggers** permanently lock the encounter, vitals (`encounter_vitals`), and clinical notes (`encounter_notes`) against modification or deletion (`HTTP 409 SIGNED_ENCOUNTER_LOCKED`).
- Every PHI read and write across the platform is recorded in an **immutable, append-only `audit_log`** protected by database-level triggers that block `UPDATE` and `DELETE` operations even by administrative accounts.

---

## 5. Continuous 24/7 Verification (`SimianPulse™` Four-Tier Resilience Command Center)

PracticeForceOne includes a built-in **9-Unit Automated Resilience & Security Monitor (`SimianPulse™`)** accessible to system administrators across all four promotion tiers (`DEV :8080 ➔ INT :8090 ➔ PREPROD preprod.practiceforceone.net ➔ PROD practiceforceone.net`) that continuously audits:
1. **Conformity Monkey (`SIM-C01`)**: Verifies schema parity (`v160`), 7-page `portal_intake_cf` integrity, and navigation zones across all 4 promotion tiers.
2. **Security Monkey (`SIM-S01`)**: Continuously tests that signed encounters reject `PUT`/`POST`/`DELETE` mutations (`409 Locked`), verifies `PBKDF2-SHA256` + fail-closed `AES-256-GCM` + constant-time `HS256` JWT + `8/8` Secret Manager bindings, and confirms unauthenticated requests are rejected (`401 Unauthorized`).
3. **Doctor Monkey (`SIM-D01`)**: Monitors database connection health (`~5–12ms` ping), connection pool ceilings (`PROD` pool `8/100`, `PREPROD` `pfo_preprod_app CONNECTION LIMIT 6`), and clinical media storage health.
4. **10-18 Timezone Monkey (`SIM-L01`)**: Verifies clinic schedule timezone alignment.
5. **Janitor Monkey (`SIM-J01`)**: Ensures warm rollback revisions (`KEEP=4`) are maintained, `PREPROD` scales cleanly to zero when idle, and zero stale transactions exist.
6. **Latency Monkey (`SIM-E01`)**: Verifies sub-second API responsiveness with zero cold-start delays on `PROD`.
7. **Chaos Monkey (`SIM-M01`)**: Runs concurrent 8-way multi-request burst tests to certify zero `5xx` errors or database lock timeouts under load.
8. **Chaos Gorilla (`SIM-G01`)**: Certifies multi-zone Cloud Run failover, 45-second immutable digest promotion (`:preprod-certified ➔ :blessed`), and automatic deployment rollback readiness.
9. **Chaos Kong (`SIM-K01`)**: Certifies Cloud SQL Regional High Availability (`us-central1-c` ➔ `us-central1-a`), `sslMode=ENCRYPTED_ONLY`, `archive_mode=always` continuous PITR, and Two-Arm Verified Backups.
