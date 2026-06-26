# PracticeForceOne UI Service - Nginx Implementation

Review date: 2026-06-23
Last updated: 2026-06-23

> STATUS (2026-06-23): PROPOSAL / NOT THE LIVE ARCHITECTURE. This is a forward-looking
> implementation plan for splitting the static UI into a dedicated nginx Cloud Run
> service fronted by a Kong gateway. It did NOT ship as described. Production today is
> the single JAC router image on Cloud Run (`claimsprocessing-api` primary, plus
> `-auth`/`-gateway`/`-server`/`-ui` all running the same image) backed by Cloud SQL +
> Secret Manager in us-central1 -- see [PracticeForceOneGCP.md](<PracticeForceOneGCP.md>).
> The canonical deploy path since the 2026-06-14 cutover is the hermetic Cloud Build
> pipeline (`app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml`: build in a Linux
> container, deploy a no-traffic candidate, run the uat-characterize gate, promote on
> green), NOT the per-service `gcloud run deploy` / `cloudbuild-ui.yaml` /
> `bin/deploy-ui.sh` fast-path shown below. The `app/com/claimsprocessing/ui/` nginx
> Dockerfile + nginx.conf + public/ assets exist in the repo, but the Kong `gateway/`
> routing and `bin/deploy-ui.sh` referenced here do not; the Kong config survives only
> under `app/com/claimsprocessing/docs/archive/jac-drift-2026-04-24/gateway/`. Treat the
> Kong YAML, deploy scripts, version pins (v1.0.x), and project ID
> `785269596530` below as illustrative of the proposal, not as live values. See the
> companion proposal [PracticeForceOneMicroservices.md](<PracticeForceOneMicroservices.md>).

## Overview

This document outlines a proposed implementation of a dedicated UI service for PracticeForceOne, separating static frontend files from the main JAC backend. The goal is to enable rapid UI deployments (~30 seconds) without rebuilding the entire backend container. (As of 2026-06-23 this split has not been adopted in production -- see the STATUS note above.)

## Current State (plan's starting premise -- see STATUS note; not a live-architecture diagram)

 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " Current Architecture "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " "
 " Internet ' Kong Gateway ' claimsprocessing-server "
 " " "
 " " " " /api/* (JAC Backend) "
 " "" " " /ui/* (Static Files) "
 " "
 " Problem: Any UI change requires full backend rebuild "
 " Build time: ~3 minutes "
 "" " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "

### Current Services
| Service | Purpose | Deploy Time |
| --- | --- | --- |
| claimsprocessing-gateway | Kong API routing | ~1 min |
| claimsprocessing-auth | Authentication | ~2 min |
| claimsprocessing-server | Backend API + UI files | ~3 min |

## Target Architecture

 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " Target Architecture "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " "
 " Internet ' Kong Gateway " " ' claimsprocessing-server "
 " " "" " " /api/* (JAC Backend) "
 " " "
 " "" ' claimsprocessing-ui "
 " "" " " /ui/* (Nginx Static) "
 " "
 " Benefit: UI changes deploy in ~30 seconds "
 "" " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "

### Target Services
| Service | Purpose | Deploy Time |
| --- | --- | --- |
| claimsprocessing-gateway | Kong API routing | ~1 min |
| claimsprocessing-auth | Authentication | ~2 min |
| claimsprocessing-server | Backend API only | ~3 min |
| **claimsprocessing-ui** | **Nginx static files** | **~30 sec** |


## Implementation Plan

### Phase 1: Create UI Service Infrastructure

#### 1.1 Create Dockerfile for UI Service

**File**: `app/com/claimsprocessing/ui/Dockerfile`

```dockerfile
# PracticeForceOne UI - Lightweight nginx for static files
FROM nginx:alpine

ARG APP_VERSION=dev

LABEL maintainer="PracticeForceOne Team"
LABEL description="PracticeForceOne UI Static Files"
LABEL version="${APP_VERSION}"

# Copy nginx configuration
COPY app/com/claimsprocessing/ui/nginx.conf /etc/nginx/nginx.conf

# Copy static files
COPY app/com/claimsprocessing/ui/public/ /usr/share/nginx/html/ui/

# Cloud Run uses PORT environment variable (default 8080)
ENV PORT=8080

EXPOSE 8080

# Health check endpoint
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
 CMD wget --no-verbose --tries=1 --spider http://localhost:8080/ui/health || exit 1

CMD ["nginx", "-g", "daemon off;"]

#### 1.2 Create nginx Configuration

**File**: `app/com/claimsprocessing/ui/nginx.conf`

ginx
worker_processes auto;
error_log /dev/stderr warn;
pid /tmp/nginx.pid;

events {
 worker_connections 1024;
}

http {
 include /etc/nginx/mime.types;
 default_type application/octet-stream;

 # Logging to stdout/stderr for Cloud Run
 log_format main '$remote_addr - $remote_user [$time_local] "$request" '
 '$status $body_bytes_sent "$http_referer" '
 '"$http_user_agent" "$http_x_forwarded_for"';
 access_log /dev/stdout main;

 sendfile on;
 tcp_nopush on;
 tcp_nodelay on;
 keepalive_timeout 65;
 types_hash_max_size 2048;

 # Gzip compression
 gzip on;
 gzip_vary on;
 gzip_proxied any;
 gzip_comp_level 6;
 gzip_types text/plain text/css text/xml application/json application/javascript
 application/xml application/xml+rss text/javascript;

 server {
 listen 8080;
 server_name _;
 root /usr/share/nginx/html;

 # Security headers
 add_header X-Frame-Options "SAMEORIGIN" always;
 add_header X-Content-Type-Options "nosniff" always;
 add_header X-XSS-Protection "1; mode=block" always;

 # Health check endpoint
 location /ui/health {
 access_log off;
 return 200 '{"status":"healthy","service":"claimsprocessing-ui"}';
 add_header Content-Type application/json;
 }

 # Serve static files
 location /ui/ {
 alias /usr/share/nginx/html/ui/;
 try_files $uri $uri/ /ui/index.html;

 # Cache static assets
 location ~* \.(js|css|png|jpg|jpeg|gif|ico|svg|woff|woff2)$ {
 expires 1d;
 add_header Cache-Control "public, immutable";
 }

 # No cache for HTML files
 location ~* \.html$ {
 expires -1;
 add_header Cache-Control "no-store, no-cache, must-revalidate";
 }
 }

 # Redirect root to login
 location = / {
 return 302 /ui/login.html;
 }
 }
}

#### 1.3 Create Cloud Build Configuration

**File**: `cloudbuild-ui.yaml`

```yaml
# PracticeForceOne UI - Fast deployment for static files
# Usage: gcloud builds submit --config=cloudbuild-ui.yaml .

steps:
 - name: 'gcr.io/cloud-builders/docker'
 args: [
 'build',
 '--build-arg', 'APP_VERSION=${_VERSION}',
 '-t', 'us-central1-docker.pkg.dev/claimsprocessing/claimsprocessing/claimsprocessing-ui:${_VERSION}',
 '-t', 'us-central1-docker.pkg.dev/claimsprocessing/claimsprocessing/claimsprocessing-ui:latest',
 '-f', 'app/com/claimsprocessing/ui/Dockerfile',
 '.'
 ]

images:
 - 'us-central1-docker.pkg.dev/claimsprocessing/claimsprocessing/claimsprocessing-ui:${_VERSION}'
 - 'us-central1-docker.pkg.dev/claimsprocessing/claimsprocessing/claimsprocessing-ui:latest'

substitutions:
 _VERSION: 'v1.0.0'

timeout: '300s'

#### 1.4 Create Deployment Script

**File**: `bin/deploy-ui.sh`

```bash
#!/bin/bash
# Quick UI deployment script
# Usage: ./bin/deploy-ui.sh [version]

set -e

VERSION=${1:-"v$(date +%Y%m%d.%H%M%S)"}
PROJECT="claimsprocessing"
REGION="us-central1"
IMAGE="us-central1-docker.pkg.dev/$PROJECT/claimsprocessing/claimsprocessing-ui"

echo "=== PracticeForceOne UI Deployment ==="
echo "Version: $VERSION"
echo ""

# Build
echo "[1/3] Building UI image..."
cd "$(dirname "$0")/.."
gcloud builds submit \
 --config=cloudbuild-ui.yaml \
 --substitutions=_VERSION=$VERSION \
 --project=$PROJECT \
 .

# Deploy
echo "[2/3] Deploying to Cloud Run..."
gcloud run deploy claimsprocessing-ui \
 --image=$IMAGE:$VERSION \
 --region=$REGION \
 --project=$PROJECT \
 --platform=managed \
 --allow-unauthenticated \
 --memory=256Mi \
 --cpu=1 \
 --min-instances=1 \
 --max-instances=5 \
 --port=8080

# Verify
echo "[3/3] Verifying deployment..."
URL=$(gcloud run services describe claimsprocessing-ui \
 --region=$REGION \
 --project=$PROJECT \
 --format='value(status.url)')

curl -s "$URL/ui/health" | jq .

echo ""
echo "=== Deployment Complete ==="
echo "UI URL: $URL"
echo "Version: $VERSION"

### Phase 2: Update Kong Gateway Routing

#### 2.1 Modify Kong Configuration

**File**: `app/com/claimsprocessing/gateway/kong.yml`

Add new UI service and update routing:

```yaml
services:
 # ... existing services ...

 # UI Service (NEW - Nginx static files)
 - name: ui-service
 url: https://claimsprocessing-ui-785269596530.us-central1.run.app
 connect_timeout: 10000
 write_timeout: 10000
 read_timeout: 10000
 retries: 2
 routes:
 - name: ui-routes
 paths:
 - /ui
 strip_path: false
 preserve_host: false
 protocols:
 - https
 - http
 - name: root-redirect
 paths:
 - /
 strip_path: false
 preserve_host: false
 protocols:
 - https
 - http

 # Main PracticeForceOne Service - NOW API ONLY
 - name: claims-service
 url: https://claimsprocessing-server-785269596530.us-central1.run.app
 routes:
 # API routes only - remove static file routes
 - name: api-routes
 paths:
 - /api/practices
 - /api/patients
 - /api/providers
 - /api/payers
 - /api/claims
 - /api/claim-lines
 - /api/denials
 - /api/users
 - /api/organizations
 strip_path: false

### Phase 3: Initial Deployment

#### 3.1 Deploy New UI Service

```bash
# 1. Create the UI service (first time only)
gcloud run deploy claimsprocessing-ui \
 --image=us-central1-docker.pkg.dev/claimsprocessing/claimsprocessing/claimsprocessing-ui:v1.0.0 \
 --region=us-central1 \
 --project=claimsprocessing \
 --platform=managed \
 --allow-unauthenticated \
 --memory=256Mi \
 --cpu=1 \
 --min-instances=1 \
 --max-instances=5 \
 --port=8080

#### 3.2 Update Kong Gateway

```bash
# Rebuild gateway with new routing
gcloud builds submit \
 --config=cloudbuild-kong.yaml \
 --project=claimsprocessing \
 .

# Deploy updated gateway
gcloud run deploy claimsprocessing-gateway \
 --image=us-central1-docker.pkg.dev/claimsprocessing/claimsprocessing/claimsprocessing-gateway:v1.0.3 \
 --region=us-central1 \
 --project=claimsprocessing

#### 3.3 Verify Routing

```bash
# Test UI service directly
curl https://claimsprocessing-ui-xxx.run.app/ui/health

# Test through gateway
curl https://claimsprocessing-gateway-xxx.run.app/ui/login.html
curl https://claimsprocessing-gateway-xxx.run.app/api/practices


## Files to Create/Modify

### New Files
| File | Purpose |
| --- | --- |
| `ui/Dockerfile` | Nginx container for static files |
| `ui/nginx.conf` | Nginx configuration |
| `cloudbuild-ui.yaml` | UI-only build configuration |
| `bin/deploy-ui.sh` | Quick deployment script |

### Modified Files
| File | Change |
| --- | --- |
| `gateway/kong.yml` | Add ui-service, update routing |
| `cloudbuild-kong.yaml` | Bump version for gateway rebuild |


## Deployment Workflow (After Setup)

### UI Changes Only (Fast Path)
```bash
# Edit JS/CSS/HTML files
vim ui/public/providers.js

# Deploy in ~30 seconds
./bin/deploy-ui.sh v1.0.1

### Backend Changes (Normal Path)
```bash
# Edit Java/Script files
vim server/PracticeForceOneRouter.script

# Deploy in ~3 minutes
./bin/jac.sh
gcloud builds submit --config=cloudbuild-claimsprocessing.yaml .
gcloud run deploy claimsprocessing-server --image=...

### Gateway Changes (Rare)
```bash
# Edit Kong routing
vim gateway/kong.yml

# Deploy in ~1 minute
gcloud builds submit --config=cloudbuild-kong.yaml .
gcloud run deploy claimsprocessing-gateway --image=...


## Resource Requirements

### UI Service (Nginx)
| Setting | Value |
| --- | --- |
| Memory | 256Mi |
| CPU | 1 |
| Min Instances | 1 |
| Max Instances | 5 |
| Startup Time | ~2 seconds |
| Image Size | ~25MB |

### Monthly Cost Estimate
| Service | Cost |
| --- | --- |
| claimsprocessing-ui | ~$15-20/month |
| (Included in existing infrastructure budget) |


## Rollback Procedure

### UI Rollback
```bash
# List recent versions
gcloud run revisions list \
 --service=claimsprocessing-ui \
 --region=us-central1 \
 --project=claimsprocessing

# Rollback to previous version
gcloud run services update-traffic claimsprocessing-ui \
 --to-revisions=claimsprocessing-ui-00002=100 \
 --region=us-central1 \
 --project=claimsprocessing


## Success Criteria

- [ ] UI service deployed and responding
- [ ] Kong gateway routing `/ui/*` to UI service
- [ ] Kong gateway routing `/api/*` to backend service
- [ ] UI deployment completes in < 60 seconds
- [ ] All existing UI pages functional
- [ ] Health check endpoint responding
- [ ] No user-facing downtime during migration


## References

- [PracticeForceOneMicroservices.md](<PracticeForceOneMicroservices.md>) - Full microservices architecture (companion proposal)
- [PracticeForceOneGCP.md](<PracticeForceOneGCP.md>) - Canonical as-built Cloud Run / Cloud SQL platform
- [Nginx Documentation](https://nginx.org/en/docs/)
- [Cloud Run Documentation](https://cloud.google.com/run/docs)

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as a reference doc: a forward-looking implementation PLAN (dedicated nginx UI Cloud Run service behind a Kong gateway with a ~30s fast-deploy path), not an as-built record. Verified against current truth that this split did NOT ship as described -- production is the single JAC router image on Cloud Run (`claimsprocessing-api` primary, plus `-auth`/`-gateway`/`-server`/`-ui` running the same image) + Cloud SQL + Secret Manager, region us-central1, per [PracticeForceOneGCP.md](<PracticeForceOneGCP.md>); this matches the parallel finding in the companion [PracticeForceOneMicroservices.md](<PracticeForceOneMicroservices.md>) review.
- Added a prominent STATUS disclaimer at the top (proposal / not live), relabeled the "Current State" diagram as the plan's starting premise rather than live architecture, softened the Overview to "a proposed implementation", normalized the references to [Page](<Page.md>) link style, and refreshed the Review/Last-updated header to 2026-06-23. Left the design body (Dockerfile, nginx.conf, Kong YAML, deploy scripts, cost model, phase plan, success checkboxes) intact as the proposal it is.
- Verified in the repo: the nginx artifacts `app/com/claimsprocessing/ui/Dockerfile` + `nginx.conf` + `public/` DO exist; but the live deploy path is the hermetic Cloud Build `app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml` (NOT the `bin/deploy-ui.sh` shown here, which is absent), and the Kong `kong.yml` exists only under `app/com/claimsprocessing/docs/archive/jac-drift-2026-04-24/gateway/` (archived as drift, never live). `cloudbuild-ui.yaml`/`cloudbuild-kong.yaml` exist under `jac2024/` but are not the canonical deploy mechanism.
- FLAG for founder: this nginx-UI-split proposal appears dormant alongside the broader Microservices/Kong plan. It may warrant an explicit accept/reject/retire decision rather than remaining as an indefinite "implementation plan", especially since the partial nginx artifacts already sit in the tree.
