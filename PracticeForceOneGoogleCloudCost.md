# PracticeForceOne — Google Cloud Platform (GCP) Configuration & Monthly Cost Deep Dive

> **Scope**: Complete inventory of live Google Cloud Platform (`project: claimsprocessing`, `region: us-central1`) infrastructure, runtime configurations, database tiers, CI/CD build pipelines, storage, secrets, and line-item monthly cost projections for **PracticeForceOne** (`https://practiceforceone.net` and `https://practiceforceone.com/training/`).

---

## 1. Executive Summary: Monthly Cost Rollup

At the current live configuration (`24/7` zero-cold-start uptime with `min-instances = 1` on `claimsprocessing-api` and `db-f1-micro` Cloud SQL PostgreSQL), the expected monthly Google Cloud bill is **`~$93 – $108 / month`** (or **`~$45 – $55 / month`** with two non-disruptive flag optimizations detailed in Section 7).

| Cost Category | GCP Service | Active Configuration Summary | Current Est. Monthly Cost | Optimized Est. Monthly Cost |
| :--- | :--- | :--- | ---: | ---: |
| **1. Production App Compute** | Cloud Run (`claimsprocessing-api`) | `1 vCPU`, `2 GiB RAM`, `min-instances: 1`, `max-instances: 10`, `cpu-throttling: false` (24/7 CPU allocated) | **`$52.59 / mo`** | **`$15.10 / mo`** *(enable CPU throttling when idle)* |
| **2. Shadow App Compute** | Cloud Run (`claimsprocessing-api-shadow`) | `1 vCPU`, `2 GiB RAM`, `min-instances: 1`, `max-instances: 2`, `cpu-throttling: true` | **`$14.45 / mo`** | **`$0.00 / mo`** *(set `min-instances: 0`)* |
| **3. Legacy Cloud Run Services** | Cloud Run (`auth`, `gateway`, `server`, `ui`) | `min-instances: 0` (scaled to zero; 0 requests) | **`$0.00 / mo`** | **`$0.00 / mo`** |
| **4. PostgreSQL Database** | Cloud SQL (`34.57.207.175`) | `db-f1-micro` (`0.6 GB RAM`, Shared vCPU, Zonal), Public IPv4, ~20 GB SSD + Backups | **`$17.22 / mo`** | **`$17.22 / mo`** *(or `$35.50/mo` on `db-g1-small`)* |
| **5. CI/CD Build Pipeline** | Cloud Build (`cloudbuild-deploy.yaml`) | `E2_HIGHCPU_8` (`8 vCPU`), ~12.5 min/build × ~25–50 builds/mo (after 120 free min/day) | **`$5.00 – $12.00 / mo`** | **`$5.00 / mo`** |
| **6. Container & Object Storage** | Artifact Registry & Cloud Storage (`GCS`) | Docker images (`claimsprocessing-api`), `claimsprocessing_cloudbuild`, `claimsprocessing-clinical-media`, `deploy-lock` | **`$3.80 – $5.50 / mo`** | **`$2.50 / mo`** *(lifecycle cleanup)* |
| **7. Security, Secrets & Logs** | Secret Manager & Cloud Logging | 7 active secrets (`db-password`, `jwt-secret`, `smtp-password`, etc.) + < 50 GiB/mo logs | **`$0.45 / mo`** | **`$0.45 / mo`** |
| **8. Training Portal & CDN** | Firebase Hosting (`practiceforceone.com`) | Static HTML/JS + MP4 training videos within free/low-egress tier | **`$0.00 – $2.00 / mo`** | **`$0.00 – $2.00 / mo`** |
| **TOTAL MONTHLY GCP COST** | **All Live Cloud Resources** | **24/7 Production Availability** | **`~$93.51 – $104.21 / mo`** | **`~$40.27 – $42.27 / mo`** |

```mermaid
flowchart TB
    subgraph GCP["Google Cloud Project: claimsprocessing (us-central1)"]
        subgraph CR["1. Cloud Run Managed Compute (~$67.04/mo current | ~$15.10/mo optimized)"]
            PROD_CR["claimsprocessing-api (PROD)\n1 vCPU · 2 GiB RAM · min=1 · max=10\ncpu-throttling=false (~$52.59/mo)"]
            SHAD_CR["claimsprocessing-api-shadow\n1 vCPU · 2 GiB RAM · min=1 · max=2\ncpu-throttling=true (~$14.45/mo)"]
            LEG_CR["Legacy Services (auth, gateway, server, ui)\nmin=0 · Scaled to Zero ($0.00/mo)"]
        end

        subgraph SQL["2. Cloud SQL PostgreSQL (~$17.22/mo)"]
            PG["Instance: 34.57.207.175:5432\nTier: db-f1-micro (Shared vCPU, 0.6 GB RAM)\nDBs: claimsprocessing + claimsprocessing_canary\nPublic IPv4 + 20 GB SSD + Automated Backups"]
        end

        subgraph CICD["3. CI/CD, Registry, Storage & Secrets (~$9.25 - $17.95/mo)"]
            CB["Cloud Build\nMachine: E2_HIGHCPU_8 ($0.016/min)"]
            AR["Artifact Registry & GCS\nDocker Images · Build Tarballs · Clinical Media"]
            SM["Secret Manager\n7 Active Secrets ($0.06/secret/mo)"]
        end
    end

    PROD_CR -->|"DB_POOL_MAX=8"| PG
    SHAD_CR -->|"Idle Pool"| PG
    CB -->|"Deploys & Gates"| PROD_CR
    CB -->|"Seeds & Purges Canary"| PG
    PROD_CR --> SM
    PROD_CR --> AR
```

---

## 2. Detailed Breakdown: Cloud Run Compute (`us-central1`)

### 2.1 Live Service Inventory (Measured via `gcloud run services list`)
| Service Name | Role | CPU | Memory | `minScale` (`min-instances`) | `maxScale` (`max-instances`) | `cpu-throttling` | Monthly Cost |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | ---: |
| **`claimsprocessing-api`** | **Live Production (`practiceforceone.net`)** | `1 vCPU` | `2 GiB` | **`1`** (24/7 warm) | `10` | **`false`** (Always Allocated) | **`$52.59`** |
| **`claimsprocessing-api-shadow`** | Shadow test service | `1 vCPU` | `2 GiB` | **`1`** (24/7 warm) | `2` | `true` (Throttled when idle) | **`$14.45`** |
| `claimsprocessing-auth` | Legacy microservice (inactive) | `1 vCPU` | `512 MiB` | `0` | `2` | `true` | **`$0.00`** |
| `claimsprocessing-gateway` | Legacy microservice (inactive) | `1 vCPU` | `512 MiB` | `0` | `2` | `true` | **`$0.00`** |
| `claimsprocessing-server` | Legacy microservice (inactive) | `1 vCPU` | `1 GiB` | `0` | `2` | `true` | **`$0.00`** |
| `claimsprocessing-ui` | Legacy microservice (inactive) | `1 vCPU` | `256 MiB` | `0` | `2` | `true` | **`$0.00`** |

### 2.2 Exact Billing Math for `claimsprocessing-api`
In `us-central1` (Tier 1 pricing), there are `730 hours × 3,600 seconds = 2,628,000 seconds` per month.
Because `claimsprocessing-api` is configured with `min-instances: 1` and `run.googleapis.com/cpu-throttling: false` (Instance-based billing / CPU always allocated):
- **vCPU Rate (Always Allocated)**: `$0.00001800 / vCPU-second`
  - Gross vCPU seconds: `1 vCPU × 2,628,000 sec = 2,628,000 vCPU-seconds`
  - Less GCP Monthly Free Tier: `-240,000 vCPU-seconds`
  - Billable vCPU: `2,388,000 × $0.000018 = $42.98 / month`
- **Memory Rate (Always Allocated)**: `$0.00000200 / GiB-second`
  - Gross GiB seconds: `2 GiB × 2,628,000 sec = 5,256,000 GiB-seconds`
  - Less GCP Monthly Free Tier: `-450,000 GiB-seconds`
  - Billable Memory: `4,806,000 × $0.0000020 = $9.61 / month`
- **Subtotal (`claimsprocessing-api`)**: **`$42.98 + $9.61 = $52.59 / month`**.

### 2.3 Exact Billing Math for `claimsprocessing-api-shadow`
Because `claimsprocessing-api-shadow` has `min-instances: 1` with default `cpu-throttling: true` (Request-based billing with a kept-warm idle instance):
- GCP charges the **Idle Min-Instance Rate** (`~10%` of active vCPU rate + `$0.00000250 / GiB-second` idle memory rate) for `2,628,000 seconds/month`:
  - Idle vCPU + `2 GiB` Idle Memory (`5,256,000 GiB-sec`): **`~$14.45 / month`**.

---

## 3. Detailed Breakdown: Cloud SQL for PostgreSQL (`34.57.207.175`)

### 3.1 Live Database Configuration
Configured in [`cloudbuild-deploy.yaml`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml#L303-L312) and verified via `/api/health`:
- **Host / IP**: `34.57.207.175:5432` (`us-central1`)
- **Database Engine**: PostgreSQL 15
- **Databases Hosted on Instance**:
  1. `claimsprocessing` (Live Production — Schema Version `148`/`149`)
  2. `claimsprocessing_canary` (Isolated Canary UAT Database refreshed during deployments)
- **Machine Tier**: **`db-f1-micro`** (`Shared vCPU`, `0.6 GB RAM`, max ~25 concurrent connections; `DB_POOL_MAX=8` per Cloud Run instance)
- **Availability Type**: **Zonal** (Single zone — no 2x Regional HA multiplier)

### 3.2 Exact Billing Math for Cloud SQL (`db-f1-micro`)
| Cloud SQL Component | Unit Rate (`us-central1`) | Monthly Usage | Est. Monthly Cost |
| :--- | :--- | :--- | ---: |
| **Compute (`db-f1-micro`)** | `$0.0105 – $0.0128 / hr` (with/without sustained use discount) | `730 hours` | **`$7.67 – $9.37`** |
| **Public IPv4 Address (`34.57.207.175`)** | `$0.005 / hr` (GCP public IPv4 charge) | `730 hours` | **`$3.65`** |
| **SSD Data Storage** | `$0.170 / GB / month` | `~20 GB` provisioned | **`$3.40`** |
| **Automated Backups & Point-in-Time Recovery** | `$0.080 / GB / month` | `~10 GB` beyond free tier | **`$0.80`** |
| **Total Cloud SQL Cost** | | | **`$15.52 – $17.22 / mo`** |

---

## 4. Detailed Breakdown: Cloud Build CI/CD Pipeline (`cloudbuild-deploy.yaml`)

### 4.1 Pipeline Configuration
Defined in [`jac2024/app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml#L627-L632):
- **Worker Machine Type**: **`E2_HIGHCPU_8`** (`8 vCPUs`, `8 GB RAM`)
- **Logging Mode**: `CLOUD_LOGGING_ONLY`
- **Average Build Duration**: **`~11 to 14 minutes`** per full gated deployment (includes JAC generation cache check, `phase0` 623-script compile, static ratchets, Docker build & push, canary deploy, 258-test Cloud UAT suite, headless Chromium board proof, and traffic promotion).
- **Source Tarball Upload**: `~1.1 GiB` uncompressed (`~180–250 MB` compressed `.tgz` uploaded to `gs://claimsprocessing_cloudbuild/source/`).

### 4.2 Exact Billing Math for Cloud Build
- **`E2_HIGHCPU_8` Rate**: **`$0.016 / build-minute`**
- **Cost per Deployment**: `12.5 minutes × $0.016 =` **`$0.20 per deployment`**
- **Monthly Scenarios**:
  - **Normal Maintenance Cadence (~25 deploys/month)**: `25 × $0.20 =` **`$5.00 / month`**
  - **Heavy Development Sprint (~75 deploys/month)**: `75 × $0.20 =` **`$15.00 / month`**

---

## 5. Detailed Breakdown: Storage, Artifact Registry, Secrets & Logging

### 5.1 Artifact Registry & Cloud Storage (`GCS`)
1. **Artifact Registry / Container Registry (`gcr.io/claimsprocessing/claimsprocessing-api`)**:
   - Stores built Docker images (`:blessed` + recent candidate tags).
   - Rate: `$0.10 / GB / month` (first `0.5 GB` free). For ~20–35 GB of retained container layers: **`~$2.50 – $3.50 / month`**.
2. **Cloud Storage Buckets**:
   - `gs://claimsprocessing_cloudbuild` (Cloud Build source tarballs & JAC generation cache `jac-gen-*.tar.gz`)
   - `gs://claimsprocessing-clinical-media` (Clinical photos / documents; `PFO_OBJECTS_BUCKET`)
   - `gs://claimsprocessing-deploy-lock` (Tiny lock files `< 1 KB`)
   - Rate: `$0.020 / GB / month` (Standard `us-central1`, first `5 GB` free). For ~40–60 GB of accumulated build tarballs + clinical media: **`~$1.00 – $1.50 / month`**.

### 5.2 Google Secret Manager
Configured in [`cloudbuild-deploy.yaml`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml#L313) (`--update-secrets`):
1. `db-password`
2. `jwt-secret`
3. `smtp-password`
4. `anthropic-api-key`
5. `field-encryption-key`
6. `payments-webhook-secret`
7. `pfo-objects-app-secret` (plus 4 UAT secrets: `uat-email`, `uat-password`, `uat-org2-email`, `uat-org2-password`)
- **Rate**: `$0.06 per active secret version / month` (first **6 versions free** every month) + `$0.03 per 10,000 access operations` (first **10,000 operations free**).
- **Monthly Cost**: `5 billable secrets × $0.06 =` **`~$0.30 – $0.45 / month`**.

### 5.3 Cloud Logging & Monitoring
- **Free Tier**: First **50 GiB / month** of log ingestion per project is **free** (`$0.00`), and retention for the default 30-day `_Default` bucket is **free**.
- **Current Usage**: Well under 50 GiB/month ➔ **`$0.00 / month`**.

---

## 6. External / Third-Party Runtime Services Currently Configured

| External Service | Configuration in PF1 | Current Monthly Cost |
| :--- | :--- | :--- |
| **Outbound Email (`SMTP`)** | `smtp.gmail.com` (`Paul.esarks@gmail.com`) via Google Workspace App Password | **`$0.00 / mo`** *(included in existing Google Workspace)* |
| **Training Portal (`practiceforceone.com/training/`)** | Firebase Hosting (`fb-deploy.py`) | **`$0.00 / mo`** *(within Firebase Hosting free tier)* |
| **Anthropic API (`ANTHROPIC_API_KEY`)** | Pay-per-token only when AI clinical/RCM copilot endpoints are invoked | Usage-based (`$0` fixed minimum) |

---

## 7. Actionable Cost & Reliability Optimization Recommendations

### Recommendation 1: Scale `claimsprocessing-api-shadow` to `min-instances = 0` (Saves `$14.45 / month` + Frees DB Connections)
- **Why**: `claimsprocessing-api-shadow` is currently keeping 1 warm 2 GiB instance running 24/7 even though all production traffic and canary gates run on `claimsprocessing-api`. Worse, that idle shadow instance holds open connection slots against your `db-f1-micro` PostgreSQL ceiling (~25 max connections).
- **Command**:
  ```powershell
  gcloud run services update claimsprocessing-api-shadow --region=us-central1 --min-instances=0
  ```

### Recommendation 2: Enable CPU Throttling When Idle on `claimsprocessing-api` (Saves `~$37.50 / month` With Zero Cold Starts)
- **Why**: Right now, `claimsprocessing-api` has `run.googleapis.com/cpu-throttling: false`, which bills 100% of 1 vCPU every second of the month (`$42.98/mo` in vCPU alone) even at 3:00 AM when 0 requests are running.
- By keeping `--min-instances 1` (so the JVM and DB pool stay 100% warm in RAM with **zero cold start**) and setting `--cpu-throttling` (CPU allocated during requests + startup), the Cloud Run cost drops from **`$52.59/mo` to `~$15.10/mo`**.

### Recommendation 3: Add a 14-Day Lifecycle Rule on `gs://claimsprocessing_cloudbuild/source/` (Saves `$1–$3 / month`)
- **Why**: Each `cloud-deploy.ps1` uploads a ~200 MB tarball to `gs://claimsprocessing_cloudbuild/source/`. Auto-deleting source tarballs older than 14 days prevents unbounded GCS storage growth.

### Recommendation 4: When Scaling Clinic Traffic, Upgrade Cloud SQL from `db-f1-micro` to `db-g1-small` (`+$18 / month`)
- **Why**: `db-f1-micro` (`0.6 GB RAM`, ~25 max connections) costs `~$17/mo` and has served the pilot well, but as noted in [`cloudbuild-deploy.yaml`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml#L303), its 25-connection ceiling requires aggressive revision pruning (`prune-old-revisions`). Upgrading one step to **`db-g1-small`** (`1.7 GB RAM`, ~100 max connections) increases the database cost from `~$17/mo` to `~$35/mo` — fully paid for by the `$52/mo` saved in Recommendations 1 & 2!

---

## 8. How Production (`https://practiceforceone.net`) Is Protected Today

### 8.1 Database Write Durability (Measured Live on `34.57.207.175:5432/claimsprocessing`)
Querying `pg_settings` on the live Cloud SQL PostgreSQL instance confirms full ACID write-ahead log (WAL) durability:
```text
archive_mode       = off
archive_timeout    = 0
fsync              = on
full_page_writes   = on
synchronous_commit = on
wal_level          = replica
```
- **`fsync = on` & `synchronous_commit = on`**: Every clinical, portal, or accounting write is synchronously flushed to Google Cloud Persistent SSD (which is block-replicated across multiple physical drives inside the `us-central1` zone) before PostgreSQL returns `COMMIT` and before the API responds `200`/`201`.
- **`full_page_writes = on`**: Protects against torn pages during an underlying VM or operating-system crash so WAL replay after a reboot is 100% corruption-free.

### 8.2 Zero-Downtime Canary Deployment & Automatic Rollback (`cloudbuild-deploy.yaml`)
1. **Zero-Traffic Candidate Staging (`deploy` step)**:
   - Every new build is deployed to Cloud Run with `--no-traffic --tag cand` (`https://cand---claimsprocessing-api-jlf45pqlma-uc.a.run.app`), keeping 100% of live user traffic on the proven serving revision while the candidate is tested.
2. **Pre-Promotion Full UAT & Headless Browser Gate (`gate` & `gate-rendered` steps)**:
   - Runs all **258 characterization UAT tests** plus real headless Chromium board rendering checks against the candidate revision before a single live request is routed to it.
3. **Content Monotonicity Guard (`promote` step)**:
   - Verifies that the currently serving `gitCommit` is an ancestor of the candidate commit (`.deploy-ancestors.txt`) to prevent accidental content rollbacks, and tags only gate-passed images as `:blessed`.
4. **Post-Promotion Live Readiness & Auto-Rollback (`verify-promotion` step)**:
   - Records `.prior_revision` before switching traffic, then samples `/api/health` 8 consecutive times (`schemaPhase == "ready"`) and probes `/api/admin/portal-users` on the live serving URL.
   - If any sample fails or returns `5xx`, the pipeline **automatically routes 100% of traffic back to `.prior_revision`** and halts before `prune-old-revisions` runs.
5. **Warm Rollback Headroom (`prune-old-revisions` step)**:
   - Retains the serving revision plus the **4 newest non-serving revisions** (`KEEP=4`) in Cloud Run for immediate 1-second rollback.

### 8.3 Application Security, Encryption & Tenant Isolation
- **Encryption in Transit & at Rest**:
  - TLS 1.3 enforced on `https://practiceforceone.net` and `https://practiceforceone.com`.
  - Google-managed AES-256 encryption at rest on Cloud SQL SSD disks, automated backups, and Cloud Storage (`gs://claimsprocessing-clinical-media`).
  - Application-layer `FieldCipher` (`enc:v1:`, `FIELD_ENCRYPTION_ENABLED=true`) encrypts restricted PHI columns (such as retained PMP reports in `pmp_report`) using `FIELD_ENCRYPTION_KEY` stored in Google Secret Manager.
- **Runtime Enforcement Flags**:
  - `JAC_ENV=production`, `JAC_ERROR_MODE=STRICT`, `RBAC_ENFORCEMENT_ENABLED=true`, `RBAC_UI_GATING=true`, `SECFILTER_ENFORCEMENT_ENABLED=true`, `SECFILTER_SHADOW_MODE=false`, `ALLOW_DESTRUCTIVE_STAGING_OPS=false`, `PORTAL_TEST_MODE=0`.
- **Multi-Tenant Organization & Practice Isolation**:
  - Pooled thread context is cleared on every request (`RequestContext.script`), write routes enforce `PracticeScope.resolveForWrite(...)` (`0` violations), and all PHI reads/writes are logged to `audit_log` with `org_id` and `practice_id` (`AuditWriter.script`).

---

## 9. Backups & Maximum Potential Data Loss (`RPO` & `RTO` Matrix)

### 9.1 Current Backup Mechanisms
1. **Cloud SQL Daily Automated Snapshots**:
   - Taken once every 24 hours at the storage volume level.
2. **Pre-Migration Verified Production Backups ([`backup-production-verify.mjs`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/bin/backup-production-verify.mjs))**:
   - Before any cloud schema sync, `node bin/backup-production-verify.mjs` executes a read-only `pg_dump` of production (`34.57.207.175`) to `exports/production-backup-<timestamp>.sql` and **proves the backup restores** into a disposable PostgreSQL container (`pfo-pg-prod-backup-verify`) using a two-arm verification check:
     - **Arm 1 (Positive Match)**: Verifies `schemaVersion`, `migrations`, `tables`, `patients`, `encounters`, `notes`, and `auditRows` in the restored container match live production 100%.
     - **Arm 2 (Negative Discrimination)**: Deliberately mutates the disposable copy and verifies the comparator detects the mismatch.

### 9.2 How Much Data Could Be Lost (`RPO`) & Recovery Time (`RTO`) by Scenario

| Failure Scenario | What Happens in Production | Max Data Lost (`RPO`) | Recovery Time (`RTO`) |
| :--- | :--- | :--- | :--- |
| **1. Cloud Run container crash, OOM, or bad code deploy** | Stateless compute; Cloud Run routes traffic to healthy instance or auto-rolls back to `.prior_revision` | **`0 seconds` (Zero data lost)** | **`< 10 seconds`** |
| **2. Cloud SQL PostgreSQL crash, restart, or host VM reboot** | `fsync=on`, `synchronous_commit=on`, and `full_page_writes=on` replay committed WAL from Google Persistent SSD | **`0 seconds` (Zero data lost)** | **`~1 – 3 minutes`** |
| **3. Failed database migration during a scheduled release** | Rollback to the pre-deploy verified dump created immediately beforehand by `backup-production-verify.mjs` | **`0 seconds`** *(taken immediately pre-migration)* | **`~3 – 5 minutes`** |
| **4. Accidental destructive SQL or mid-day corruption requiring restore from backup** | Because **`archive_mode = off`** on `34.57.207.175`, **continuous WAL archiving / Point-in-Time Recovery (PITR) is currently OFF**. Restoration falls back to the last daily Cloud SQL snapshot or manual dump. | **Up to `24 hours` of data** *(writes since the last daily backup)* | **`~5 – 10 minutes`** |
| **5. Full Google Cloud `us-central1` single-zone outage** | Cloud SQL instance is **Zonal** (single zone), not Regional High Availability (HA) | **`0 seconds` lost**, but DB is offline until Google restores the zone | **Duration of zone outage** |

---

## 10. Closing the 24-Hour Backup Gap: Enabling Point-in-Time Recovery (`PITR`) for `< $1 / Month`

> [!IMPORTANT]
> **Critical Finding**: Currently, Scenario 4 (needing to restore the database between daily backups) carries an **RPO of up to 24 hours** because `archive_mode = off` (Point-in-Time Recovery is not enabled on the Cloud SQL instance).

### 10.1 Enable Continuous WAL Archiving (`PITR`) (`< $1.00 / month`)
Enabling **Point-in-Time Recovery (PITR)** on Cloud SQL sets `archive_mode = on` and continuously streams PostgreSQL Write-Ahead Log (WAL) segments to Google Cloud Storage.
- **New RPO (Max Data Loss)**: Drops from **24 hours** down to **`~0 – 5 seconds`** (you can restore a clone of the database to any exact second in the last 7 days, e.g., 1 second before an accidental `DELETE`).
- **Monthly Cost**: `$0.080 / GB / month` for retained transaction logs (for PF1's write volume, **`~$0.40 – $0.90 / month`**).
- **Command to Enable**:
  ```powershell
  gcloud sql instances patch claimsprocessing `
    --enable-point-in-time-recovery `
    --retained-transaction-log-days=7 `
    --retained-backups-count=14
  ```

### 10.2 Optional: Regional High Availability (`HA`) for Zero-Downtime Zone Failover (`+$17 / month`)
If you also want automatic `< 60 second` failover if an entire Google Cloud data center zone in `us-central1` goes dark (Scenario 5):
- Upgrade `--availability-type=REGIONAL`, which maintains a synchronous standby replica in a second `us-central1` zone (`2x` the Cloud SQL compute + storage cost = **`+$17.22 / month`** on `db-f1-micro`).

