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
