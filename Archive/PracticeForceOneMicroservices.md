# PracticeForceOne Microservices Architecture Plan

Review date: 2026-06-23
Last updated: 2026-06-23

> STATUS (as of 2026-06-23): FORWARD-LOOKING PLAN, NOT AS-BUILT. This is a
> design/migration proposal for a domain-split microservices architecture
> (Kong/Apigee gateway + per-domain services). It has NOT been adopted. The
> production system today is the single JAC router image deployed across a small
> set of Cloud Run services (`claimsprocessing-api` is the primary router, plus
> `-auth`, `-gateway`, `-server`, `-ui` running the same image) on Google Cloud
> Run + Cloud SQL for PostgreSQL + Secret Manager, region us-central1. There is
> NO Kong gateway, NO Apigee, NO per-domain service decomposition, NO Pub/Sub
> event mesh, and NO Kubernetes/GKE in production. See
> [PracticeForceOneGCP.md](<PracticeForceOneGCP.md>) for the canonical as-built
> environment. The Kong gateway config referenced in this plan was archived as
> drift (`jac2024/app/com/claimsprocessing/docs/archive/jac-drift-2026-04-24/`)
> and is not live. Treat everything below as a candidate target architecture, not
> a record of what shipped.

## Overview

This document outlines a candidate migration strategy from the current
single-router PracticeForceOne application to a domain-split microservices
architecture on Google Cloud Platform. It is a proposal; none of the per-domain
services, the Kong/Apigee gateway, or the Pub/Sub event mesh below have been
built or deployed (see the STATUS note above).

## Current State Analysis

### Current (as-built) Architecture
- **Single Router**: the JAC router (generated/compiled from `app/com/claimsprocessing`) handling all `/api/*` routes
- **Single Docker Image**: one image, deployed across several Cloud Run services (`claimsprocessing-api` primary, plus `-auth`, `-gateway`, `-server`, `-ui`) - NOT domain-split services
- **Single Database**: PostgreSQL on Cloud SQL (`claimsprocessing`)
- **Deployment**: hermetic Cloud Build pipeline (`app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml`) - no-traffic candidate, UAT gate, promote on green

### Current Endpoints in Monolith
| Domain | Endpoints | Lines of Code |
| --- | --- | --- |
| Authentication | `/api/auth/*` | ~900 |
| Organizations | `/api/organizations/*` | ~200 |
| Practices | `/api/practices/*` | ~400 |
| Users | `/api/users/*` | ~600 |
| Patients | `/api/patients/*`, `/api/patient-insurances/*` | ~1,000 |
| Providers | `/api/providers/*`, `/api/referring-providers/*` | ~800 |
| Payers | `/api/payers-master/*`, `/api/practice-payers/*` | ~600 |
| Claims | `/api/claims/*`, `/api/claim-lines/*`, `/api/claim-diagnoses/*` | ~1,500 |
| Denials | `/api/denials/*`, `/api/appeals/*` | ~1,200 |
| Payments | `/api/remittance/*` | ~500 |
| UI | `/ui/*` static files | ~200 |


## Target Microservices Architecture

### Service Decomposition

 " " " " " " " " " " " " " " " " " " "
 " Cloud Load "
 " Balancer "
 "" " " " " " " " " " " " " " " " " " "
 "
 " " " " " " " " " - " " " " " " " " "
 " API Gateway "
 " (Cloud Run) "
 "" " " " " " " " " " " " " " " " " " "
 "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " " " "
 " " " " " " " " - " " " " " " " " " " " " " " " " " - " " " " " " " " " " " " " " - " " " " " " " " " " " " " - " " " " " " " " " " " " " " " " " " - " " " " " " " " " "
 " Auth Service " " Claims Service " " Patients " " Denials Service " " Payments Service "
 " (Cloud Run) " " (Cloud Run) " " Service " " (Cloud Run) " " (Cloud Run) "
 "" " " " " " " " " " " " " " " " " "" " " " " " " " " " " " " " " " " " " "" " " " " " " " " " " "" " " " " " " " " " " " " " " " " "" " " " " " " " " " " " " " " " " " " " "
 " " " " "
 " " " " " " " " " " - " " " " " " " " " " " "
 " " Providers Service " " " "
 " " (Cloud Run) " " " "
 " "" " " " " " " " " " " " " " " " " " " " " "
 " " " " "
 "" " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 "
 " " " " " " " " " - " " " " " " " " "
 " Cloud SQL "
 " (PostgreSQL) "
 "" " " " " " " " " " " " " " " " " " "

### Service Definitions


## API Gateway Service (Detailed)

### Gateway Platform Options

| Platform | Type | Monthly Cost | Recommendation |
| --- | --- | --- | --- |
| **Kong Gateway** | Open Source + Enterprise | $0-$300 | **Recommended** - Best balance |
| **Apigee X** | Google Managed | $500-$2,500 | Enterprise with budget |
| **MuleSoft Anypoint** | Salesforce iPaaS | $1,000-$3,000+ | Complex integrations |
| **Custom (Cloud Run)** | Self-built | ~$25 | Simple, full control |

### Recommended: Kong Gateway on Cloud Run

Kong provides enterprise-grade API management with an open-source core, making it cost-effective while providing MuleSoft-like capabilities.

 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " Google Cloud Platform "
 " "
 Internet " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " " Cloud Load Balancer " "
 " " " (HTTPS Termination) " "
 - " "" " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " " " " " " " " " " " " "
 " Users " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " & " " - "
 " Apps " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 "" " " " " " " " " " " " " Kong Gateway Service " "
 " " (Cloud Run) " "
 " " " "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " " Kong Plugins: " " "
 " " " JWT Auth " " "
 " " " Rate Limiting " " "
 " " " Request Transform " " "
 " " " Response Transform " " "
 " " " Logging (Stackdriver) " " "
 " " " CORS " " "
 " " " IP Restriction " " "
 " " " Request Validation " " "
 " " "" " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " "" " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " " " "
 " - - - "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " Auth " " Claims " " More " "
 " " Svc " " Svc " " Svcs " "
 " "" " " " " " " " "" " " " " " " " " " " " "" " " " " " " " "
 " " "
 " - "
 " " " " " " " " " " " " " " " " " " " " "
 " " Cloud SQL " "
 " " (PostgreSQL) " "
 " "" " " " " " " " " " " " " " " " " " " "
 "" " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "

### Kong Gateway Configuration

#### 1. Dockerfile for Kong on Cloud Run

```dockerfile
# services/gateway/Dockerfile
FROM kong:3.5-alpine

# Install plugins
USER root
RUN apk add --no-cache curl

# Copy declarative config
COPY kong.yml /kong/declarative/kong.yml

# Set environment for DB-less mode (declarative config)
ENV KONG_DATABASE=off
ENV KONG_DECLARATIVE_CONFIG=/kong/declarative/kong.yml
ENV KONG_PROXY_LISTEN=0.0.0.0:8080
ENV KONG_ADMIN_LISTEN=0.0.0.0:8001
ENV KONG_LOG_LEVEL=info

# Cloud Run uses port 8080
EXPOSE 8080

USER kong

#### 2. Kong Declarative Configuration

```yaml
# services/gateway/kong.yml
_format_version: "3.0"
_transform: true

# =============================================================================
# SERVICES - Backend microservices
# =============================================================================

services:
 # -------------------------------------------------------------------------
 # Auth Service
 # -------------------------------------------------------------------------
 - name: auth-service
 url: https://claimsprocessing-auth-xxxxx-uc.a.run.app
 routes:
 - name: auth-routes
 paths:
 - /api/auth
 strip_path: false
 - name: users-routes
 paths:
 - /api/users
 strip_path: false
 - name: organizations-routes
 paths:
 - /api/organizations
 strip_path: false

 # -------------------------------------------------------------------------
 # Claims Service
 # -------------------------------------------------------------------------
 - name: claims-service
 url: https://claimsprocessing-claims-xxxxx-uc.a.run.app
 routes:
 - name: claims-routes
 paths:
 - /api/claims
 strip_path: false
 - name: claim-lines-routes
 paths:
 - /api/claim-lines
 strip_path: false
 - name: claim-diagnoses-routes
 paths:
 - /api/claim-diagnoses
 strip_path: false

 # -------------------------------------------------------------------------
 # Patients Service
 # -------------------------------------------------------------------------
 - name: patients-service
 url: https://claimsprocessing-patients-xxxxx-uc.a.run.app
 routes:
 - name: patients-routes
 paths:
 - /api/patients
 strip_path: false
 - name: patient-insurances-routes
 paths:
 - /api/patient-insurances
 strip_path: false
 - name: eligibility-routes
 paths:
 - /api/eligibility
 strip_path: false

 # -------------------------------------------------------------------------
 # Providers Service
 # -------------------------------------------------------------------------
 - name: providers-service
 url: https://claimsprocessing-providers-xxxxx-uc.a.run.app
 routes:
 - name: providers-routes
 paths:
 - /api/providers
 strip_path: false
 - name: referring-providers-routes
 paths:
 - /api/referring-providers
 strip_path: false
 - name: payers-master-routes
 paths:
 - /api/payers-master
 strip_path: false
 - name: practice-payers-routes
 paths:
 - /api/practice-payers
 strip_path: false
 - name: practices-routes
 paths:
 - /api/practices
 strip_path: false

 # -------------------------------------------------------------------------
 # Denials Service
 # -------------------------------------------------------------------------
 - name: denials-service
 url: https://claimsprocessing-denials-xxxxx-uc.a.run.app
 routes:
 - name: denials-routes
 paths:
 - /api/denials
 strip_path: false
 - name: appeals-routes
 paths:
 - /api/appeals
 strip_path: false
 - name: appeal-templates-routes
 paths:
 - /api/appeal-templates
 strip_path: false

 # -------------------------------------------------------------------------
 # Payments Service
 # -------------------------------------------------------------------------
 - name: payments-service
 url: https://claimsprocessing-payments-xxxxx-uc.a.run.app
 routes:
 - name: remittance-routes
 paths:
 - /api/remittance
 strip_path: false
 - name: payments-routes
 paths:
 - /api/payments
 strip_path: false
 - name: patient-payments-routes
 paths:
 - /api/patient-payments
 strip_path: false

 # -------------------------------------------------------------------------
 # AI Service
 # -------------------------------------------------------------------------
 - name: ai-service
 url: https://claimsprocessing-ai-xxxxx-uc.a.run.app
 routes:
 - name: ai-routes
 paths:
 - /api/ai
 strip_path: false

 # -------------------------------------------------------------------------
 # EDI Service
 # -------------------------------------------------------------------------
 - name: edi-service
 url: https://claimsprocessing-edi-xxxxx-uc.a.run.app
 routes:
 - name: edi-routes
 paths:
 - /api/edi
 strip_path: false

 # -------------------------------------------------------------------------
 # UI Service (Static Files)
 # -------------------------------------------------------------------------
 - name: ui-service
 url: https://claimsprocessing-ui-xxxxx-uc.a.run.app
 routes:
 - name: ui-routes
 paths:
 - /ui
 strip_path: false
 - name: root-route
 paths:
 - /
 strip_path: false

 # -------------------------------------------------------------------------
 # Health Check (Gateway)
 # -------------------------------------------------------------------------
 - name: health-service
 url: http://localhost:8001/status
 routes:
 - name: health-route
 paths:
 - /health
 strip_path: true

# =============================================================================
# PLUGINS - Global and per-service
# =============================================================================

plugins:
 # -------------------------------------------------------------------------
 # Global: CORS
 # -------------------------------------------------------------------------
 - name: cors
 config:
 origins:
 - "*"
 methods:
 - GET
 - POST
 - PUT
 - DELETE
 - OPTIONS
 - PATCH
 headers:
 - Authorization
 - Content-Type
 - X-Request-ID
 - X-Correlation-ID
 exposed_headers:
 - X-Request-ID
 - X-Correlation-ID
 credentials: true
 max_age: 3600

 # -------------------------------------------------------------------------
 # Global: Request ID
 # -------------------------------------------------------------------------
 - name: correlation-id
 config:
 header_name: X-Correlation-ID
 generator: uuid
 echo_downstream: true

 # -------------------------------------------------------------------------
 # Global: Logging to Stackdriver
 # -------------------------------------------------------------------------
 - name: file-log
 config:
 path: /dev/stdout
 reopen: false

 # -------------------------------------------------------------------------
 # Global: Rate Limiting
 # -------------------------------------------------------------------------
 - name: rate-limiting
 config:
 minute: 100
 hour: 5000
 policy: local
 fault_tolerant: true
 hide_client_headers: false

 # -------------------------------------------------------------------------
 # JWT Authentication (Applied to protected routes)
 # -------------------------------------------------------------------------
 - name: jwt
 service: claims-service
 config:
 claims_to_verify:
 - exp
 key_claim_name: iss
 secret_is_base64: false
 run_on_preflight: true

 - name: jwt
 service: patients-service
 config:
 claims_to_verify:
 - exp

 - name: jwt
 service: providers-service
 config:
 claims_to_verify:
 - exp

 - name: jwt
 service: denials-service
 config:
 claims_to_verify:
 - exp

 - name: jwt
 service: payments-service
 config:
 claims_to_verify:
 - exp

 - name: jwt
 service: ai-service
 config:
 claims_to_verify:
 - exp

 - name: jwt
 service: edi-service
 config:
 claims_to_verify:
 - exp

 # -------------------------------------------------------------------------
 # Request Size Limiting
 # -------------------------------------------------------------------------
 - name: request-size-limiting
 config:
 allowed_payload_size: 10
 size_unit: megabytes

 # -------------------------------------------------------------------------
 # Response Transformer (Add security headers)
 # -------------------------------------------------------------------------
 - name: response-transformer
 config:
 add:
 headers:
 - "X-Content-Type-Options: nosniff"
 - "X-Frame-Options: DENY"
 - "X-XSS-Protection: 1; mode=block"
 - "Strict-Transport-Security: max-age=31536000; includeSubDomains"

# =============================================================================
# CONSUMERS - API Keys for external integrations
# =============================================================================

consumers:
 - username: clearinghouse-availity
 custom_id: availity-integration
 keyauth_credentials:
 - key: availity-api-key-here

 - username: clearinghouse-change
 custom_id: change-healthcare-integration
 keyauth_credentials:
 - key: change-api-key-here

 - username: internal-services
 custom_id: service-to-service
 keyauth_credentials:
 - key: internal-service-key

# =============================================================================
# UPSTREAMS - Load balancing configuration
# =============================================================================

upstreams:
 - name: claims-upstream
 targets:
 - target: claimsprocessing-claims-xxxxx-uc.a.run.app:443
 weight: 100
 healthchecks:
 active:
 healthy:
 interval: 30
 successes: 2
 unhealthy:
 interval: 10
 http_failures: 3

#### 3. Cloud Build for Gateway

```yaml
# services/gateway/cloudbuild.yaml
steps:
 # Build Kong Gateway image
 - name: 'gcr.io/cloud-builders/docker'
 args:
 - 'build'
 - '-t'
 - 'us-central1-docker.pkg.dev/$PROJECT_ID/claimsprocessing/gateway:$SHORT_SHA'
 - '-t'
 - 'us-central1-docker.pkg.dev/$PROJECT_ID/claimsprocessing/gateway:latest'
 - '.'
 dir: 'services/gateway'

 # Push images
 - name: 'gcr.io/cloud-builders/docker'
 args: ['push', '--all-tags', 'us-central1-docker.pkg.dev/$PROJECT_ID/claimsprocessing/gateway']

 # Deploy to Cloud Run
 - name: 'gcr.io/google.com/cloudsdktool/cloud-sdk'
 entrypoint: gcloud
 args:
 - 'run'
 - 'deploy'
 - 'claimsprocessing-gateway'
 - '--image=us-central1-docker.pkg.dev/$PROJECT_ID/claimsprocessing/gateway:$SHORT_SHA'
 - '--region=us-central1'
 - '--platform=managed'
 - '--allow-unauthenticated'
 - '--memory=1Gi'
 - '--cpu=2'
 - '--min-instances=1'
 - '--max-instances=10'
 - '--set-env-vars=KONG_DATABASE=off'

images:
 - 'us-central1-docker.pkg.dev/$PROJECT_ID/claimsprocessing/gateway:$SHORT_SHA'
 - 'us-central1-docker.pkg.dev/$PROJECT_ID/claimsprocessing/gateway:latest'

timeout: '1200s'

### Kong Gateway Features for PracticeForceOne

| Feature | Kong Plugin | Use Case |
| --- | --- | --- |
| **Authentication** | jwt, oauth2, key-auth | Validate JWT tokens, API keys |
| **Rate Limiting** | rate-limiting | 100 req/min per client |
| **Request Validation** | request-validator | Validate JSON schemas |
| **Response Transform** | response-transformer | Add security headers |
| **Logging** | file-log, http-log | Send to Cloud Logging |
| **Caching** | proxy-cache | Cache GET requests |
| **Circuit Breaker** | circuit-breaker | Prevent cascade failures |
| **Load Balancing** | Built-in | Round-robin, least-conn |
| **Health Checks** | Built-in | Active/passive checks |
| **IP Restriction** | ip-restriction | Whitelist clearinghouses |
| **Bot Detection** | bot-detection | Block malicious bots |
| **Request Size** | request-size-limiting | Max 10MB uploads |

### Alternative: Apigee X Configuration

If budget allows for Apigee X (~$500/month), here's the equivalent setup:

```yaml
# apigee/apiproxy/claimsprocessing-proxy.xml
<?xml version="1.0" encoding="UTF-8"?>
<APIProxy name="claimsprocessing">
 <Description>PracticeForceOne API Gateway</Description>
 <BasePaths>/api</BasePaths>
 <Policies>
 <Policy>JWT-Verify</Policy>
 <Policy>Rate-Limit</Policy>
 <Policy>CORS</Policy>
 <Policy>Logging</Policy>
 </Policies>
 <ProxyEndpoints>
 <ProxyEndpoint>default</ProxyEndpoint>
 </ProxyEndpoints>
 <TargetEndpoints>
 <TargetEndpoint>auth</TargetEndpoint>
 <TargetEndpoint>claims</TargetEndpoint>
 <TargetEndpoint>patients</TargetEndpoint>
 <TargetEndpoint>providers</TargetEndpoint>
 <TargetEndpoint>denials</TargetEndpoint>
 <TargetEndpoint>payments</TargetEndpoint>
 </TargetEndpoints>
</APIProxy>

### Gateway Deployment Steps

1. **Create Kong config** (`kong.yml`) with service URLs
2. **Build Docker image** with Kong + config
3. **Deploy to Cloud Run** as `claimsprocessing-gateway`
4. **Configure Cloud Load Balancer** to point to gateway
5. **Update DNS** to route `api.claimsprocessing.com` to gateway
6. **Test all routes** through gateway
7. **Remove direct access** to backend services (internal only)

### Gateway Monitoring Dashboard

 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " Kong Gateway - PracticeForceOne "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " "
 " Requests/min: 1,247 Errors: 0.3% Latency P99: 234ms "
 " "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " Requests by Service " "
 " " - - - - - - - - - - - - - - - - - - - - - - - - claims-service 45% " "
 " " - - - - - - - - - - - - - - auth-service 28% " "
 " " - - - - - - - - patients-service 15% " "
 " " - - - - denials-service 8% " "
 " " - - other 4% " "
 " "" " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " Response Codes " "
 " " 200 OK: 89.2% " 401 Unauthorized: 2.1% " "
 " " 201 Created: 5.4% " 404 Not Found: 1.8% " "
 " " 204 No Content: 1.2% " 500 Error: 0.3% " "
 " "" " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " "
 " Rate Limited: 12 requests Blocked IPs: 0 Active Consumers: 847 "
 " "
 "" " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "


#### 2. Auth Service
**Purpose**: Authentication, authorization, user management

| Aspect | Details |
| --- | --- |
| **Image** | `claimsprocessing-auth` |
| **Port** | 8081 |
| **Database** | `auth` schema |
| **Endpoints** | `/api/auth/*`, `/api/users/*`, `/api/organizations/*` |

**Tables Owned**:
- `users`
- `user_sessions`
- `organizations`
- `pending_registrations`
- `password_reset_tokens`
- `api_keys`
- `auth_audit`

**API Endpoints**:
POST /api/auth/register
POST /api/auth/verify
POST /api/auth/login
POST /api/auth/logout
POST /api/auth/forgot-password
POST /api/auth/reset-password
POST /api/auth/resend-code
GET /api/auth/me
GET /api/users
POST /api/users
GET /api/users/:id
PUT /api/users/:id
DELETE /api/users/:id
GET /api/organizations
POST /api/organizations
PUT /api/organizations/:id

#### 3. Claims Service
**Purpose**: Claims lifecycle management, claim lines, diagnoses

| Aspect | Details |
| --- | --- |
| **Image** | `claimsprocessing-claims` |
| **Port** | 8082 |
| **Database** | `claims` schema |
| **Dependencies** | Auth Service (JWT validation), Patients Service, Providers Service |

**Tables Owned**:
- `claims`
- `claim_lines`
- `claim_diagnoses`
- `claim_status_history`
- `claim_scrub_results`
- `claim_attachments`

**API Endpoints**:
GET /api/claims
POST /api/claims
GET /api/claims/:id
PUT /api/claims/:id
DELETE /api/claims/:id
POST /api/claims/:id/submit
GET /api/claims/:id/history
GET /api/claim-lines?claimId=
POST /api/claim-lines
PUT /api/claim-lines/:id
DELETE /api/claim-lines/:id
GET /api/claim-diagnoses?claimId=
POST /api/claim-diagnoses
PUT /api/claim-diagnoses/:id
DELETE /api/claim-diagnoses/:id

#### 4. Patients Service
**Purpose**: Patient demographics, insurance management

| Aspect | Details |
| --- | --- |
| **Image** | `claimsprocessing-patients` |
| **Port** | 8083 |
| **Database** | `patients` schema |
| **Dependencies** | Auth Service |

**Tables Owned**:
- `patients`
- `patient_insurances`
- `eligibility_checks`

**API Endpoints**:
GET /api/patients
POST /api/patients
GET /api/patients/:id
PUT /api/patients/:id
DELETE /api/patients/:id
GET /api/patient-insurances?patientId=
POST /api/patient-insurances
PUT /api/patient-insurances/:id
DELETE /api/patient-insurances/:id
POST /api/eligibility/check
GET /api/eligibility/history?patientId=

#### 5. Providers Service
**Purpose**: Provider management, payer configurations, fee schedules

| Aspect | Details |
| --- | --- |
| **Image** | `claimsprocessing-providers` |
| **Port** | 8084 |
| **Database** | `providers` schema |
| **Dependencies** | Auth Service |

**Tables Owned**:
- `providers`
- `referring_providers`
- `provider_enrollments`
- `payers_master`
- `practice_payers`
- `payer_contracts`
- `fee_schedule_items`
- `practices`

**API Endpoints**:
GET /api/providers
POST /api/providers
GET /api/providers/:id
PUT /api/providers/:id
DELETE /api/providers/:id
GET /api/referring-providers
POST /api/referring-providers
PUT /api/referring-providers/:id
DELETE /api/referring-providers/:id
GET /api/payers-master
GET /api/practice-payers
POST /api/practice-payers
PUT /api/practice-payers/:id
DELETE /api/practice-payers/:id
GET /api/practices
POST /api/practices
PUT /api/practices/:id
DELETE /api/practices/:id

#### 6. Denials Service
**Purpose**: Denial management, appeals workflow, AI-assisted appeals

| Aspect | Details |
| --- | --- |
| **Image** | `claimsprocessing-denials` |
| **Port** | 8085 |
| **Database** | `denials` schema |
| **Dependencies** | Auth Service, Claims Service, AI Service |

**Tables Owned**:
- `denials`
- `appeals`
- `appeal_templates`
- `denial_actions`
- `denial_analytics`
- `worklists`

**API Endpoints**:
GET /api/denials
POST /api/denials
GET /api/denials/:id
PUT /api/denials/:id
DELETE /api/denials/:id
POST /api/denials/:id/appeal
POST /api/denials/:id/write-off
POST /api/denials/:id/resolve
GET /api/denials/:id/actions
POST /api/denials/:id/actions
GET /api/appeals
POST /api/appeals
GET /api/appeals/:id
PUT /api/appeals/:id
POST /api/denials/:id/generate-appeal
GET /api/appeal-templates
POST /api/appeal-templates

#### 7. Payments Service
**Purpose**: Payment processing, remittance, ERA/835 import

| Aspect | Details |
| --- | --- |
| **Image** | `claimsprocessing-payments` |
| **Port** | 8086 |
| **Database** | `payments` schema |
| **Dependencies** | Auth Service, Claims Service |

**Tables Owned**:
- `remittance_batches`
- `payments`
- `payment_lines`
- `payment_adjustments`
- `patient_payments`
- `secondary_billing_queue`

**API Endpoints**:
GET /api/remittance/batches
POST /api/remittance/import
GET /api/remittance/batches/:id
POST /api/remittance/batches/:id/post
GET /api/payments
POST /api/payments
GET /api/payments/:id
PUT /api/payments/:id
GET /api/patient-payments
POST /api/patient-payments

#### 8. AI Service
**Purpose**: Claude integration, appeal letter generation, denial prediction

| Aspect | Details |
| --- | --- |
| **Image** | `claimsprocessing-ai` |
| **Port** | 8087 |
| **Database** | `ai` schema (for caching/vectors) |
| **Dependencies** | Auth Service |
| **External** | Claude API |

**Tables Owned**:
- `ai_requests_log`
- `appeal_letter_cache`
- `denial_predictions`
- `embeddings` (pgvector)

**API Endpoints**:
POST /api/ai/generate-appeal
POST /api/ai/predict-denial
POST /api/ai/analyze-claim
POST /api/ai/chat
GET /api/ai/suggestions?claimId=

#### 9. EDI Service
**Purpose**: EDI file generation and processing (837/835)

| Aspect | Details |
| --- | --- |
| **Image** | `claimsprocessing-edi` |
| **Port** | 8088 |
| **Database** | `edi` schema |
| **Dependencies** | Claims Service, Payments Service |

**Tables Owned**:
- `edi_submissions`
- `edi_files`
- `edi_acknowledgments`

**API Endpoints**:
POST /api/edi/generate-837
POST /api/edi/parse-835
GET /api/edi/submissions
GET /api/edi/submissions/:id
POST /api/edi/submit
GET /api/edi/files/:id/download

#### 10. UI Service
**Purpose**: Serve static frontend files

| Aspect | Details |
| --- | --- |
| **Image** | `claimsprocessing-ui` |
| **Port** | 80 |
| **Type** | Nginx serving static files |
| **Content** | HTML, JS, CSS from `/ui/public/` |


## Database Strategy

### Option A: Shared Database, Separate Schemas (Recommended for Phase 1)
```sql
-- Single Cloud SQL instance with schemas per service
CREATE SCHEMA auth;
CREATE SCHEMA claims;
CREATE SCHEMA patients;
CREATE SCHEMA providers;
CREATE SCHEMA denials;
CREATE SCHEMA payments;
CREATE SCHEMA edi;
CREATE SCHEMA ai;

**Pros**: Simpler management, easier cross-service queries during migration
**Cons**: Single point of failure, tight coupling

### Option B: Database per Service (Target State)
| Service | Database Instance |
| --- | --- |
| Auth | `claimsprocessing-auth-db` |
| Claims | `claimsprocessing-claims-db` |
| Patients | `claimsprocessing-patients-db` |
| Providers | `claimsprocessing-providers-db` |
| Denials | `claimsprocessing-denials-db` |
| Payments | `claimsprocessing-payments-db` |

**Pros**: True isolation, independent scaling, fault tolerance
**Cons**: More complex, eventual consistency challenges


## Communication Patterns

### Synchronous (REST)
Used for: Real-time queries, user-facing operations
Gateway ' Auth Service (JWT validation)
Gateway ' Claims Service ' Patients Service (patient lookup)

### Asynchronous (Pub/Sub)
Used for: Events, notifications, background processing
Claims Service ' [claim.submitted] ' EDI Service
Payments Service ' [payment.posted] ' Claims Service
Denials Service ' [appeal.created] ' AI Service

### Event Topics
| Topic | Publisher | Subscribers |
| --- | --- | --- |
| `claim.created` | Claims Service | Audit, Analytics |
| `claim.submitted` | Claims Service | EDI Service |
| `claim.status.changed` | Claims Service | Notifications |
| `payment.received` | Payments Service | Claims Service |
| `denial.created` | Denials Service | AI Service, Notifications |
| `appeal.submitted` | Denials Service | Notifications |
| `user.created` | Auth Service | Audit |


## Migration Strategy

### Phase 1: Extract Auth Service (Week 1-2)
1. Create `claimsprocessing-auth` service
2. Extract auth endpoints from monolith
3. Set up JWT validation middleware
4. Deploy alongside monolith
5. Route `/api/auth/*` to new service
6. Keep monolith handling other routes

### Phase 2: Extract Patients Service (Week 3)
1. Create `claimsprocessing-patients` service
2. Extract patient/insurance endpoints
3. Update Claims Service to call Patients Service
4. Route `/api/patients/*` to new service

### Phase 3: Extract Providers Service (Week 4)
1. Create `claimsprocessing-providers` service
2. Extract providers, payers, practices endpoints
3. Route to new service

### Phase 4: Extract Claims Service (Week 5-6)
1. Create `claimsprocessing-claims` service
2. Extract claims, lines, diagnoses endpoints
3. Implement service-to-service calls
4. Route to new service

### Phase 5: Extract Denials Service (Week 7)
1. Create `claimsprocessing-denials` service
2. Extract denials, appeals endpoints
3. Route to new service

### Phase 6: Extract Payments Service (Week 8)
1. Create `claimsprocessing-payments` service
2. Extract remittance, payments endpoints
3. Route to new service

### Phase 7: Add AI Service (Week 9)
1. Create `claimsprocessing-ai` service
2. Implement Claude integration
3. Connect to Denials Service

### Phase 8: Add EDI Service (Week 10)
1. Create `claimsprocessing-edi` service
2. Implement 837/835 processing
3. Connect to Claims and Payments

### Phase 9: API Gateway (Week 11)
1. Deploy API Gateway service
2. Configure routing rules
3. Add rate limiting
4. Deprecate direct service access

### Phase 10: Database Separation (Week 12+)
1. Migrate to separate schemas
2. Implement eventual consistency
3. Set up cross-service data sync


## Infrastructure Requirements

### Cloud Run Services
```yaml
services:
 - name: claimsprocessing-gateway
 cpu: 1
 memory: 512Mi
 min_instances: 1
 max_instances: 10

 - name: claimsprocessing-auth
 cpu: 1
 memory: 512Mi
 min_instances: 1
 max_instances: 5

 - name: claimsprocessing-claims
 cpu: 2
 memory: 1Gi
 min_instances: 1
 max_instances: 10

 - name: claimsprocessing-patients
 cpu: 1
 memory: 512Mi
 min_instances: 1
 max_instances: 5

 - name: claimsprocessing-providers
 cpu: 1
 memory: 512Mi
 min_instances: 0
 max_instances: 3

 - name: claimsprocessing-denials
 cpu: 1
 memory: 512Mi
 min_instances: 0
 max_instances: 5

 - name: claimsprocessing-payments
 cpu: 1
 memory: 512Mi
 min_instances: 0
 max_instances: 5

 - name: claimsprocessing-ai
 cpu: 1
 memory: 1Gi
 min_instances: 0
 max_instances: 3

 - name: claimsprocessing-edi
 cpu: 1
 memory: 512Mi
 min_instances: 0
 max_instances: 3

 - name: claimsprocessing-ui
 cpu: 0.5
 memory: 256Mi
 min_instances: 1
 max_instances: 5

### Cloud SQL
- Primary: `claimsprocessing-db` (existing)
- Read Replica: `claimsprocessing-db-replica` (for reporting)

### Cloud Pub/Sub Topics
claimsprocessing-claims-events
claimsprocessing-payments-events
claimsprocessing-denials-events
claimsprocessing-audit-events

### Cloud Storage Buckets
claimsprocessing-edi-files
claimsprocessing-attachments
claimsprocessing-exports

### Secret Manager
claimsprocessing-db-password
claimsprocessing-jwt-secret
claimsprocessing-claude-api-key
claimsprocessing-smtp-password
claimsprocessing-clearinghouse-key


## Project Structure

claimsprocessing/
 " " " services/
 " " " " gateway/
 " " " " " Dockerfile
 " " " " " cloudbuild.yaml
 " " "" " " src/
 " " " " auth/
 " " " " " Dockerfile
 " " " " " cloudbuild.yaml
 " " "" " " src/
 " " " " claims/
 " " " " " Dockerfile
 " " " " " cloudbuild.yaml
 " " "" " " src/
 " " " " patients/
 " " " " " Dockerfile
 " " " " " cloudbuild.yaml
 " " "" " " src/
 " " " " providers/
 " " " " " Dockerfile
 " " " " " cloudbuild.yaml
 " " "" " " src/
 " " " " denials/
 " " " " " Dockerfile
 " " " " " cloudbuild.yaml
 " " "" " " src/
 " " " " payments/
 " " " " " Dockerfile
 " " " " " cloudbuild.yaml
 " " "" " " src/
 " " " " ai/
 " " " " " Dockerfile
 " " " " " cloudbuild.yaml
 " " "" " " src/
 " " " " edi/
 " " " " " Dockerfile
 " " " " " cloudbuild.yaml
 " " "" " " src/
 " "" " " ui/
 " " " " Dockerfile
 " " " " cloudbuild.yaml
 " "" " " public/
 " " " shared/
 " " " " proto/ # gRPC definitions (if using)
 " " " " schemas/ # JSON schemas
 " "" " " utils/ # Shared utilities
 " " " infrastructure/
 " " " " terraform/
 " " " " " main.tf
 " " " " " cloud-run.tf
 " " " " " cloud-sql.tf
 " " " " " pubsub.tf
 " " "" " " secrets.tf
 " "" " " k8s/ # Future Kubernetes configs
 " " " docker-compose.yml # Local development
 "" " " cloudbuild.yaml # CI/CD pipeline


## CI/CD Pipeline

### Per-Service Build
```yaml
# services/claims/cloudbuild.yaml
steps:
 - name: 'gcr.io/cloud-builders/docker'
 args: ['build', '-t', 'us-central1-docker.pkg.dev/$PROJECT_ID/claimsprocessing/claims-service:$SHORT_SHA', '.']

 - name: 'gcr.io/cloud-builders/docker'
 args: ['push', 'us-central1-docker.pkg.dev/$PROJECT_ID/claimsprocessing/claims-service:$SHORT_SHA']

 - name: 'gcr.io/google.com/cloudsdktool/cloud-sdk'
 args:
 - 'run'
 - 'deploy'
 - 'claimsprocessing-claims'
 - '--image=us-central1-docker.pkg.dev/$PROJECT_ID/claimsprocessing/claims-service:$SHORT_SHA'
 - '--region=us-central1'

images:
 - 'us-central1-docker.pkg.dev/$PROJECT_ID/claimsprocessing/claims-service:$SHORT_SHA'

### Automated Testing
```yaml
# Run tests before deployment
steps:
 - name: 'maven'
 args: ['test']
 dir: 'services/claims'

 - name: 'gcr.io/cloud-builders/docker'
 args: ['build', '-t', '...']


## Monitoring & Observability

### Distributed Tracing
- Cloud Trace for request tracing across services
- Correlation IDs passed in headers

### Logging
- Structured JSON logging
- Log aggregation in Cloud Logging
- Service-specific log filters

### Metrics
- Cloud Monitoring dashboards per service
- Custom metrics for business KPIs
- Alerting policies

### Health Checks
Each service exposes:
GET /health - Liveness check
GET /health/ready - Readiness check
GET /health/startup - Startup probe


## Security Considerations

### Service-to-Service Authentication
- Use Cloud Run service accounts
- IAM-based authorization between services
- Internal traffic only (no public access except Gateway)

### JWT Validation
- Gateway validates JWT on all requests
- Services trust Gateway's validation
- Short-lived tokens (24 hours)

### Secrets Management
- All secrets in Secret Manager
- No secrets in environment variables
- Automatic rotation where possible

### Network Security
- VPC connector for Cloud SQL access
- Private IP for database
- Cloud Armor for DDoS protection (Gateway)


## Cost Estimation

| Service | Min Instances | Est. Monthly Cost |
| --- | --- | --- |
| Gateway | 1 | $25 |
| Auth | 1 | $25 |
| Claims | 1 | $35 |
| Patients | 1 | $25 |
| Providers | 0 | $15 |
| Denials | 0 | $15 |
| Payments | 0 | $15 |
| AI | 0 | $20 |
| EDI | 0 | $15 |
| UI | 1 | $20 |
| **Cloud Run Total** | | **~$210** |
| Cloud SQL | | ~$50 |
| Pub/Sub | | ~$10 |
| Storage | | ~$5 |
| Secrets | | ~$5 |
| **Total** | | **~$280/month** |

*Note: Current monolith costs ~$50/month. Microservices add operational complexity but enable independent scaling.*


## Success Metrics

### Technical
- [ ] Each service deployable independently
- [ ] Service startup time < 10 seconds
- [ ] P99 latency < 500ms
- [ ] Zero-downtime deployments
- [ ] Automated rollback on failure

### Business
- [ ] No user-facing downtime during migration
- [ ] Feature parity with monolith
- [ ] Improved development velocity
- [ ] Independent team ownership per service


## Risks & Mitigations

| Risk | Impact | Mitigation |
| --- | --- | --- |
| Distributed transactions | Data inconsistency | Saga pattern, eventual consistency |
| Network latency | Slower responses | Caching, async where possible |
| Operational complexity | Higher maintenance | Strong CI/CD, monitoring |
| Service discovery | Routing failures | Cloud Run built-in discovery |
| Database connections | Pool exhaustion | Connection pooling, PgBouncer |


## Decision Log

| Date | Decision | Rationale |
| --- | --- | --- |
| 2026-01-07 | Start with shared database | Simpler migration, split later |
| 2026-01-07 | Use Cloud Run | Serverless, auto-scaling, managed |
| 2026-01-07 | REST over gRPC | Team familiarity, debugging ease |
| 2026-01-07 | Extract Auth first | Foundation for all services |


## References

- [PracticeForceOne.md](PracticeForceOne.md) - Product specification
- [PracticeForceOneBuildPlan.md](PracticeForceOneBuildPlan.md) - Implementation roadmap
- [PracticeForceOneAI.md](PracticeForceOneAI.md) - AI architecture
- [Google Cloud Run Documentation](https://cloud.google.com/run/docs)
- [Microservices Patterns](https://microservices.io/patterns/)

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as a reference doc: a forward-looking architecture/migration PLAN, not an as-built record. Verified against current truth that none of it shipped - production is the single JAC router image on Cloud Run (`claimsprocessing-api` primary, plus `-auth`/`-gateway`/`-server`/`-ui` running the same image) + Cloud SQL + Secret Manager, region us-central1, per [PracticeForceOneGCP.md](<PracticeForceOneGCP.md>). No Kong, no Apigee, no per-domain service split, no Pub/Sub event mesh, no GKE.
- Added a prominent STATUS disclaimer at the top making clear this is a candidate target architecture (not adopted); softened the Overview from "the migration strategy" to "a candidate migration strategy"; corrected the "Current State Analysis" block (relabeled "Monolithic" -> "Current (as-built)", removed the inaccurate "same image deployed twice" claim, and noted the hermetic Cloud Build deploy path). Refreshed the Review/Last-updated header to 2026-06-23.
- Verified the referenced Kong gateway config exists only under `jac2024/app/com/claimsprocessing/docs/archive/jac-drift-2026-04-24/` (archived as drift, never live); no `services/` decomposition tree exists in the repo. Left the design body (service definitions, Kong config, phase plan, cost model) intact as the proposal it is - flagging for the founder that this plan appears dormant and may warrant an explicit accept/reject/retire decision rather than indefinite "plan" status.
