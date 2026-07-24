# PracticeForceOne OpenSearch Integration

Review date: 2026-06-23
Last updated: 2026-06-23

## Comprehensive Audit Logging with OpenSearch

> **As-built note (2026-06-23):** OpenSearch is LIVE today, but in a narrower
> shape than the full dual-write design below. What actually shipped is a
> one-way **API access-log mirror** (`util/ApiLogger.script` indexes each request
> into daily `api-access-*` indices over HTTP), running against a single
> **Compute Engine VM** (`claimsprocessing-opensearch`, e2-standard-4, internal
> IP only, OpenSearch + Dashboards on 9200/5601 over the VPC, no TLS). It is NOT
> the managed Aiven cluster recommended in section 9, and the full dual-write
> `AuditService` / `OpenSearchService` / `OpenSearchAuditService` orchestration in
> sections 3-7 is a forward design (the `OpenSearchConnectionFactory`,
> `CircuitBreaker`, and `AsyncAuditQueue` scaffolding exists under `util/`, but the
> live wiring is `ApiLogger`). Sections 1-12 below are the implementation PLAN;
> **section 13 is the accurate operational runbook for the running system.**


## Table of Contents

1. [Executive Summary](#1-executive-summary)
2. [Why OpenSearch for Audit Logging](#2-why-opensearch-for-audit-logging)
3. [Architecture Overview](#3-architecture-overview)
4. [JAC Integration Patterns](#4-jac-integration-patterns)
5. [OpenSearch Index Design](#5-opensearch-index-design)
6. [Implementation Phases](#6-implementation-phases)
7. [Code Structure](#7-code-structure)
8. [Configuration](#8-configuration)
9. [Deployment Options](#9-deployment-options)
10. [Testing Strategy](#10-testing-strategy)
11. [Migration Plan](#11-migration-plan)
12. [Operations & Monitoring](#12-operations--monitoring)
13. [Viewing API Access Logs](#13-viewing-api-access-logs)


## 1. Executive Summary

### Overview

This document outlines the implementation plan for integrating OpenSearch into the PracticeForceOne platform for enhanced audit logging, security monitoring, and compliance analytics. OpenSearch will complement the existing PostgreSQL audit tables with advanced search, analytics, and visualization capabilities.

### Goals

| Goal | Description |
| --- | --- |
| **Enhanced Search** | Full-text search across all audit events |
| **Real-time Analytics** | Live dashboards for security and compliance |
| **HIPAA Compliance** | Immutable audit trail with configurable retention |
| **Anomaly Detection** | Automated detection of suspicious patterns |
| **Scalability** | Handle millions of audit events per day |

### Key Deliverables

- OpenSearch cluster deployment (GCP)
- JAC OpenSearch client library integration
- Dual-write audit logging (PostgreSQL + OpenSearch)
- OpenSearch Dashboards for visualization
- Security monitoring alerting
- Index lifecycle management (ILM)


## 2. Why OpenSearch for Audit Logging

### PostgreSQL vs OpenSearch Comparison

| Capability | PostgreSQL (Current) | OpenSearch (Proposed) |
| --- | --- | --- |
| **Full-text Search** | Limited (pg_trgm) | Native, powerful |
| **Time-series Queries** | Slow at scale | Optimized |
| **Aggregations** | Manual SQL | Built-in, fast |
| **Visualization** | External tools | OpenSearch Dashboards |
| **Retention Policies** | Manual/pg_cron | Index Lifecycle Mgmt |
| **Alerting** | External tools | Built-in alerting |
| **Storage Cost** | Higher (relational) | Lower (document store) |
| **Query Performance** | Degrades at scale | Consistent |

### Use Cases Enabled by OpenSearch

1. SECURITY MONITORING
 - Failed login pattern detection
 - Unusual access patterns (PHI access outside hours)
 - Privilege escalation attempts
 - Geographic anomalies (login from new locations)

2. COMPLIANCE REPORTING
 - PHI access audit trails
 - User activity reports
 - Data export tracking
 - HIPAA compliance dashboards

3. OPERATIONAL ANALYTICS
 - API performance monitoring
 - Error rate tracking
 - Usage patterns by practice/user
 - System health metrics

4. FORENSIC INVESTIGATION
 - Cross-reference events across time
 - User activity reconstruction
 - Data breach investigation
 - Incident timeline analysis

### Dual-Write Strategy

We maintain PostgreSQL as the **source of truth** while using OpenSearch for **search and analytics**:

 " " " " " " " " " " " " " " " " " " " " " " "
 " Audit Event "
 "" " " " " " " " " " " " " " " " " " " " " " "
 "
 " " " " " " " " " " " - " " " " " " " " " " "
 " AuditService "
 " (Orchestrator) "
 "" " " " " " " " " " " " " " " " " " " " " " "
 "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " "
 " " " " " " " " " - " " " " " " " " " " " " " " " - " " " " " " " " " " " " " - " " " " " " "
 " PostgreSQL " " OpenSearch " " Async "
 " (Primary) " " (Analytics) " " Queue "
 " MUST succeed " " Best effort " " (Backup) "
 "" " " " " " " " " " " " " " " " " " " "" " " " " " " " " " " " " "" " " " " " " " " " " " " " "

**Benefits:**
- PostgreSQL guarantees ACID compliance
- OpenSearch failures don't block operations
- Async queue handles OpenSearch backpressure
- Complete audit trail even if OpenSearch is down


## 3. Architecture Overview

### System Architecture

 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " CLAIMSPROCESSING APPLICATION "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " Endpoints " " " " - " Services " " " " - " AuditService " " " " - " Repos " "
 " "" " " " " " " " " " " " " " " "" " " " " " " " " " " " " " " "" " " " " " " " " " " " " " " "" " " " " " " " " " " " " " " "
 " " "
 " " "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " " " "
 " - - - "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " AuditLogRepo " " OpenSearchService " " AsyncQueue " "
 " " (PostgreSQL) " " (Search/Analytics) " " (Backup) " "
 " "" " " " " " " " " " " " " " " " " " " " " " "" " " " " " " " " " " " " " " " " " " " " " "" " " " " " " " " " " " " " "
 " " " " "
 "" " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " "
 " " " " " " " " " " - " " " " " " " " " " " " " " " " " " " " - " " " " " " " " " " "
 " " " " "
 " PostgreSQL " " OpenSearch " - " " " " " " " " "
 " Cloud SQL " " Cluster " (Retry failed)
 " " " "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " audit_log " " " " audit-* " "
 " " auth_audit " " " " security-* " "
 " " api_request " " " " api-access-* " "
 " " export_audit " " " " phi-access-* " "
 " "" " " " " " " " " " " " " " " " " "" " " " " " " " " " " " " " " "
 " " " "
 "" " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " OpenSearch " "
 " " Dashboards " "
 " "" " " " " " " " " " " " " " " "
 " "
 "" " " " " " " " " " " " " " " " " " " " "

### Component Responsibilities

| Component | Responsibility |
| --- | --- |
| **AuditService** | Orchestrates dual-write to PostgreSQL and OpenSearch |
| **AuditLogRepo** | PostgreSQL writes (source of truth) |
| **OpenSearchService** | OpenSearch client wrapper for indexing and search |
| **OpenSearchConnectionFactory** | Connection pooling and client management |
| **AsyncQueue** | Buffers OpenSearch writes during failures |
| **OpenSearch Dashboards** | Visualization and alerting |


## 4. JAC Integration Patterns

### 4.1 OpenSearch Client Library

Add the OpenSearch Java client to JAC's library structure:

jac2024/jacBuild24/lib/opensearch/
 " " " opensearch-java-2.8.1.jar # Main client library
 " " " opensearch-rest-client-2.8.1.jar # REST client
 " " " httpclient5-5.2.1.jar # HTTP client
 " " " httpcore5-5.2.1.jar # HTTP core
 " " " jackson-databind-2.15.2.jar # JSON processing
 " " " jackson-core-2.15.2.jar
 " " " jackson-annotations-2.15.2.jar
 "" " " commons-logging-1.2.jar

**Maven coordinates (for download):**
```xml
<dependency>
 <groupId>org.opensearch.client</groupId>
 <artifactId>opensearch-java</artifactId>
 <version>2.8.1</version>
</dependency>

### 4.2 JAC Build Script Updates

Update `bin/jac.sh` to include OpenSearch libraries:

```bash
# Add to CLASSPATH in jac.sh
OPENSEARCH_LIBS="$JAC_HOME/lib/opensearch/*"
export CLASSPATH="$CLASSPATH:$OPENSEARCH_LIBS"

### 4.3 OpenSearchConnectionFactory Pattern

Following the established `DbConnectionFactory` pattern:

 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " OpenSearchConnectionFactory.script "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " "
 " - Singleton pattern (matches DbConnectionFactory) "
 " - Configuration from environment variables "
 " - Connection pooling via RestHighLevelClient "
 " - Health check methods "
 " - Graceful shutdown "
 " "
 " Methods: "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " getInstance() ' OpenSearchConnectionFactory " "
 " " getClient() ' OpenSearchClient " "
 " " getAsyncClient() ' OpenSearchAsyncClient " "
 " " isHealthy() ' boolean " "
 " " close() ' void " "
 " "" " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " "
 " Environment Variables: "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " OPENSEARCH_HOST ' Cluster endpoint " "
 " " OPENSEARCH_PORT ' Port (default 443 for managed) " "
 " " OPENSEARCH_USERNAME ' Authentication username " "
 " " OPENSEARCH_PASSWORD ' Authentication password " "
 " " OPENSEARCH_USE_SSL ' Enable TLS (default true) " "
 " "" " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " "
 "" " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "


## 5. OpenSearch Index Design

### 5.1 Index Strategy

Use **time-based indices** with Index Lifecycle Management (ILM):

Index Naming Convention:
 " " " " " " " " " " " " " " " " " " " " " " " " "
audit-YYYY.MM.DD ' General audit events
security-YYYY.MM.DD ' Authentication/authorization events
api-access-YYYY.MM.DD ' API request logs
phi-access-YYYY.MM.DD ' PHI access tracking

### 5.2 Index Templates

#### audit-* Template

```json
{
 "index_patterns": ["audit-*"],
 "template": {
 "settings": {
 "number_of_shards": 2,
 "number_of_replicas": 1,
 "index.lifecycle.name": "audit-policy",
 "index.lifecycle.rollover_alias": "audit"
 },
 "mappings": {
 "properties": {
 "@timestamp": { "type": "date" },
 "event_id": { "type": "keyword" },

 "actor": {
 "properties": {
 "user_id": { "type": "keyword" },
 "user_email": { "type": "keyword" },
 "org_id": { "type": "keyword" },
 "practice_id": { "type": "keyword" },
 "ip_address": { "type": "ip" },
 "user_agent": { "type": "text" },
 "session_id": { "type": "keyword" }
 }
 },

 "event": {
 "properties": {
 "type": { "type": "keyword" },
 "category": { "type": "keyword" },
 "action": { "type": "keyword" },
 "outcome": { "type": "keyword" }
 }
 },

 "resource": {
 "properties": {
 "type": { "type": "keyword" },
 "id": { "type": "keyword" },
 "name": { "type": "text" }
 }
 },

 "request": {
 "properties": {
 "method": { "type": "keyword" },
 "endpoint": { "type": "keyword" },
 "query_params": { "type": "flattened" }
 }
 },

 "changes": {
 "properties": {
 "old_values": { "type": "flattened" },
 "new_values": { "type": "flattened" },
 "changed_fields": { "type": "keyword" }
 }
 },

 "phi": {
 "properties": {
 "accessed": { "type": "boolean" },
 "fields": { "type": "keyword" }
 }
 },

 "error": {
 "properties": {
 "message": { "type": "text" },
 "code": { "type": "keyword" }
 }
 },

 "metadata": { "type": "flattened" }
 }
 }
 }
}

#### security-* Template

```json
{
 "index_patterns": ["security-*"],
 "template": {
 "settings": {
 "number_of_shards": 1,
 "number_of_replicas": 1,
 "index.lifecycle.name": "security-policy",
 "index.lifecycle.rollover_alias": "security"
 },
 "mappings": {
 "properties": {
 "@timestamp": { "type": "date" },
 "event_type": {
 "type": "keyword"
 },

 "user": {
 "properties": {
 "id": { "type": "keyword" },
 "email": { "type": "keyword" },
 "org_id": { "type": "keyword" }
 }
 },

 "auth": {
 "properties": {
 "method": { "type": "keyword" },
 "success": { "type": "boolean" },
 "failure_reason": { "type": "keyword" },
 "mfa_used": { "type": "boolean" }
 }
 },

 "client": {
 "properties": {
 "ip": { "type": "ip" },
 "user_agent": { "type": "text" },
 "device_fingerprint": { "type": "keyword" },
 "geo": {
 "properties": {
 "country": { "type": "keyword" },
 "region": { "type": "keyword" },
 "city": { "type": "keyword" },
 "location": { "type": "geo_point" }
 }
 }
 }
 },

 "risk": {
 "properties": {
 "score": { "type": "integer" },
 "factors": { "type": "keyword" }
 }
 }
 }
 }
 }
}

### 5.3 Index Lifecycle Policy

```json
{
 "policy": {
 "phases": {
 "hot": {
 "min_age": "0ms",
 "actions": {
 "rollover": {
 "max_size": "10gb",
 "max_age": "1d"
 },
 "set_priority": {
 "priority": 100
 }
 }
 },
 "warm": {
 "min_age": "7d",
 "actions": {
 "set_priority": {
 "priority": 50
 },
 "shrink": {
 "number_of_shards": 1
 },
 "forcemerge": {
 "max_num_segments": 1
 }
 }
 },
 "cold": {
 "min_age": "30d",
 "actions": {
 "set_priority": {
 "priority": 0
 },
 "freeze": {}
 }
 },
 "delete": {
 "min_age": "365d",
 "actions": {
 "delete": {}
 }
 }
 }
 }
}

**Retention Policy (HIPAA):**
- Hot: 0-7 days (full search capability)
- Warm: 7-30 days (reduced resources)
- Cold: 30-365 days (frozen, archive storage)
- Delete: After 365 days (or 7 years per HIPAA requirements)


## 6. Implementation Phases

### Phase Overview

| Phase | Duration | Deliverables |
| --- | --- | --- |
| **Phase 1: Foundation** | 1 week | Library setup, connection factory, configuration |
| **Phase 2: Core Services** | 1 week | OpenSearchService, AuditService refactor |
| **Phase 3: Index Setup** | 1 week | Templates, ILM policies, initial indices |
| **Phase 4: Dual-Write** | 1 week | PostgreSQL + OpenSearch integration |
| **Phase 5: Dashboards** | 1 week | OpenSearch Dashboards, visualizations |
| **Phase 6: Alerting** | 1 week | Security alerts, anomaly detection |

**Total: 6 weeks**


### Phase 1: Foundation (Week 1)

#### Tasks

- [ ] Download and add OpenSearch Java client libraries to JAC
- [ ] Update build scripts to include OpenSearch classpath
- [ ] Create `OpenSearchConnectionFactory.script`
- [ ] Add OpenSearch configuration to `Properties.xml`
- [ ] Create environment variable documentation
- [ ] Write unit tests for connection factory

#### Deliverables

claimsprocessing/
 " " " util/
 " "" " " OpenSearchConnectionFactory.script # NEW
 " " " config/
 " "" " " Properties.xml # MODIFIED (add opensearch section)
 "" " " tests/unit/util/
 "" " " OpenSearchConnectionFactoryTest.script # NEW


### Phase 2: Core Services (Week 2)

#### Tasks

- [ ] Create `OpenSearchService.script` (indexing, search, bulk operations)
- [ ] Create `OpenSearchAuditService.script` (audit-specific operations)
- [ ] Create async queue for OpenSearch failures
- [ ] Refactor `AuditService` to use dual-write pattern
- [ ] Add OpenSearch health endpoint
- [ ] Write unit and integration tests

#### Deliverables

claimsprocessing/
 " " " services/
 " "" " " opensearch/
 " " " " OpenSearchService.script # NEW
 " "" " " OpenSearchAuditService.script # NEW
 " " " util/
 " "" " " AsyncAuditQueue.script # NEW
 "" " " tests/
 " " " unit/services/opensearch/
 " " " " OpenSearchServiceTest.script # NEW
 " "" " " OpenSearchAuditServiceTest.script # NEW
 "" " " integration/
 "" " " OpenSearchIntegrationTest.script # NEW


### Phase 3: Index Setup (Week 3)

#### Tasks

- [ ] Create index template definitions (JSON files)
- [ ] Create ILM policy definitions
- [ ] Create index initialization script
- [ ] Implement index creation on startup
- [ ] Create index alias management
- [ ] Test rollover and lifecycle transitions

#### Deliverables

claimsprocessing/
 " " " config/
 " "" " " opensearch/
 " " " " templates/
 " " " " " audit-template.json # NEW
 " " " " " security-template.json # NEW
 " " " " " api-access-template.json # NEW
 " " "" " " phi-access-template.json # NEW
 " "" " " policies/
 " " " " audit-ilm-policy.json # NEW
 " "" " " security-ilm-policy.json # NEW
 "" " " scripts/
 "" " " setup/
 "" " " init-opensearch.script # NEW


### Phase 4: Dual-Write Integration (Week 4)

#### Tasks

- [ ] Modify `AuditLogRepo` to call OpenSearch after PostgreSQL write
- [ ] Implement retry logic for OpenSearch failures
- [ ] Add circuit breaker pattern for OpenSearch
- [ ] Create bulk indexing for backfill operations
- [ ] Add audit event enrichment (geo-IP, device detection)
- [ ] Performance testing under load

#### Deliverables

claimsprocessing/
 " " " repositories/
 " "" " " AuditLogRepo.script # MODIFIED (add OpenSearch calls)
 " " " util/
 " " " " CircuitBreaker.script # NEW
 " "" " " GeoIpService.script # NEW (optional)
 "" " " scripts/
 "" " " migration/
 "" " " backfill-opensearch.script # NEW


### Phase 5: Dashboards (Week 5)

#### Tasks

- [ ] Deploy OpenSearch Dashboards
- [ ] Create index patterns
- [ ] Build security monitoring dashboard
- [ ] Build PHI access dashboard
- [ ] Build API performance dashboard
- [ ] Build user activity dashboard
- [ ] Create saved searches and visualizations

#### Dashboard Specifications

1. SECURITY MONITORING DASHBOARD
 " " " Login activity timeline
 " " " Failed login attempts by IP
 " " " Geographic distribution of logins
 " " " Unusual access patterns
 "" " " Privilege escalation events

2. PHI ACCESS DASHBOARD
 " " " PHI access by user
 " " " PHI access by patient
 " " " Access outside business hours
 " " " Bulk data exports
 "" " " Printing activity

3. API PERFORMANCE DASHBOARD
 " " " Request volume over time
 " " " Response time percentiles
 " " " Error rates by endpoint
 " " " Top users by request count
 "" " " Slowest endpoints

4. COMPLIANCE DASHBOARD
 " " " Audit event volume
 " " " Data modification tracking
 " " " User activity reports
 " " " Export tracking
 "" " " Retention compliance


### Phase 6: Alerting (Week 6)

#### Tasks

- [ ] Configure OpenSearch alerting plugin
- [ ] Create security alert rules
- [ ] Create compliance alert rules
- [ ] Integrate with notification channels (email, Slack)
- [ ] Create alert response runbooks
- [ ] Test alert triggering and escalation

#### Alert Definitions

```yaml
# Security Alerts
- name: "Failed Login Threshold"
 condition: "count(auth.success=false) > 5 in 5m for same IP"
 severity: HIGH
 action: email, slack

- name: "Unusual Access Hours"
 condition: "event.type=login AND hour NOT IN [6-22] AND user.role != admin"
 severity: MEDIUM
 action: email

- name: "PHI Bulk Access"
 condition: "phi.accessed=true AND count > 50 in 1h for same user"
 severity: HIGH
 action: email, slack, page

- name: "Geographic Anomaly"
 condition: "login from new country for user within 24h"
 severity: HIGH
 action: email, require_mfa

# Operational Alerts
- name: "High Error Rate"
 condition: "error rate > 5% in 5m"
 severity: MEDIUM
 action: slack

- name: "Slow Endpoints"
 condition: "p99 response_time > 5000ms"
 severity: MEDIUM
 action: slack


## 7. Code Structure

### 7.1 Directory Layout

claimsprocessing/
 " " " util/
 " " " " OpenSearchConnectionFactory.script # Connection management
 " " " " AsyncAuditQueue.script # Failure queue
 " "" " " CircuitBreaker.script # Fault tolerance
 "
 " " " services/
 " "" " " opensearch/
 " " " " OpenSearchService.script # Core CRUD operations
 " " " " OpenSearchAuditService.script # Audit-specific operations
 " "" " " OpenSearchQueryBuilder.script # Query construction
 "
 " " " config/
 " " " " Properties.xml # Main config (modified)
 " "" " " opensearch/
 " " " " templates/ # Index templates
 " " " " " audit-template.json
 " " " " " security-template.json
 " " " " " api-access-template.json
 " " "" " " phi-access-template.json
 " "" " " policies/ # ILM policies
 " " " " audit-ilm-policy.json
 " "" " " security-ilm-policy.json
 "
 " " " scripts/
 " "" " " setup/
 " "" " " init-opensearch.script # Index initialization
 "
 "" " " tests/
 " " " unit/
 " "" " " services/opensearch/
 " " " " OpenSearchServiceTest.script
 " "" " " OpenSearchAuditServiceTest.script
 "" " " integration/
 "" " " OpenSearchIntegrationTest.script

### 7.2 OpenSearchConnectionFactory.script

```java
context micScriptComponent
end

// ============================================================================
// OpenSearchConnectionFactory - OpenSearch Client Management
// Follows DbConnectionFactory singleton pattern
// ============================================================================

public class OpenSearchConnectionFactory {

 private static OpenSearchConnectionFactory instance;
 private org.opensearch.client.opensearch.OpenSearchClient client;
 private org.opensearch.client.opensearch.OpenSearchAsyncClient asyncClient;
 private org.opensearch.client.transport.OpenSearchTransport transport;
 private boolean initialized = false;
 private boolean healthy = true;

 // Configuration
 private String host;
 private int port;
 private String username;
 private String password;
 private boolean useSsl;

 /**
 * Private constructor - use getInstance()
 */
 private OpenSearchConnectionFactory() {
 initialize();
 }

 /**
 * Initialize OpenSearch configuration from environment variables
 */
 private void initialize() {
 if (initialized) return;

 // Configuration from environment (REQUIRED)
 this.host = System.getenv("OPENSEARCH_HOST");
 this.username = System.getenv("OPENSEARCH_USERNAME");
 this.password = System.getenv("OPENSEARCH_PASSWORD");

 // Optional with defaults
 String portStr = System.getenv("OPENSEARCH_PORT");
 this.port = (portStr != null && !portStr.isEmpty()) ? Integer.parseInt(portStr) : 443;
 String sslStr = System.getenv("OPENSEARCH_USE_SSL");
 this.useSsl = (sslStr == null || sslStr.isEmpty()) ? true : Boolean.parseBoolean(sslStr);

 // Validate required configuration
 if (host == null || host.isEmpty()) {
 throw new RuntimeException("FATAL: OPENSEARCH_HOST environment variable is required");
 }
 if (username == null || username.isEmpty()) {
 throw new RuntimeException("FATAL: OPENSEARCH_USERNAME environment variable is required");
 }
 if (password == null || password.isEmpty()) {
 throw new RuntimeException("FATAL: OPENSEARCH_PASSWORD environment variable is required");
 }

 // Build HTTP client
 try {
 org.apache.http.HttpHost httpHost = new org.apache.http.HttpHost(
 host, port, useSsl ? "https" : "http");

 org.apache.http.impl.nio.client.HttpAsyncClientBuilder httpClientBuilder =
 org.apache.http.impl.nio.client.HttpAsyncClients.custom();

 // Add authentication
 org.apache.http.auth.CredentialsProvider credentialsProvider =
 new org.apache.http.impl.client.BasicCredentialsProvider();
 credentialsProvider.setCredentials(
 org.apache.http.auth.AuthScope.ANY,
 new org.apache.http.auth.UsernamePasswordCredentials(username, password));

 httpClientBuilder.setDefaultCredentialsProvider(credentialsProvider);

 // Build REST client
 org.opensearch.client.RestClient restClient =
 org.opensearch.client.RestClient.builder(httpHost)
 .setHttpClientConfigCallback(httpClientBuilder -> httpClientBuilder
 .setDefaultCredentialsProvider(credentialsProvider))
 .setRequestConfigCallback(requestConfigBuilder -> requestConfigBuilder
 .setConnectTimeout(5000)
 .setSocketTimeout(60000))
 .build();

 // Create transport and clients
 this.transport = new org.opensearch.client.transport.rest_client.RestClientTransport(
 restClient,
 new org.opensearch.client.json.jackson.JacksonJsonpMapper());

 this.client = new org.opensearch.client.opensearch.OpenSearchClient(transport);
 this.asyncClient = new org.opensearch.client.opensearch.OpenSearchAsyncClient(transport);

 initialized = true;
 System.out.println("[OpenSearch] Connected to: " + host + ":" + port);

 } catch (Exception e) {
 System.err.println("[OpenSearch] Failed to initialize: " + e.getMessage());
 throw new RuntimeException("Failed to initialize OpenSearch client", e);
 }
 }

 /**
 * Get singleton instance
 */
 public static synchronized OpenSearchConnectionFactory getInstance() {
 if (instance == null) {
 instance = new OpenSearchConnectionFactory();
 }
 return instance;
 }

 /**
 * Get synchronous client
 */
 public org.opensearch.client.opensearch.OpenSearchClient getClient() {
 return client;
 }

 /**
 * Get asynchronous client for non-blocking operations
 */
 public org.opensearch.client.opensearch.OpenSearchAsyncClient getAsyncClient() {
 return asyncClient;
 }

 /**
 * Check cluster health
 */
 public boolean isHealthy() {
 try {
 org.opensearch.client.opensearch.cluster.HealthResponse health =
 client.cluster().health();
 healthy = !"red".equals(health.status().toString());
 return healthy;
 } catch (Exception e) {
 healthy = false;
 return false;
 }
 }

 /**
 * Close connections gracefully
 */
 public void close() {
 try {
 if (transport != null) {
 transport.close();
 }
 System.out.println("[OpenSearch] Connection closed");
 } catch (Exception e) {
 System.err.println("[OpenSearch] Error closing connection: " + e.getMessage());
 }
 }
}

### 7.3 OpenSearchService.script

```java
context micScriptComponent
end

// ============================================================================
// OpenSearchService - Core OpenSearch Operations
// ============================================================================

public class OpenSearchService {

 private OpenSearchConnectionFactory connectionFactory;

 public OpenSearchService() {
 this.connectionFactory = OpenSearchConnectionFactory.getInstance();
 }

 // ========================================================================
 // Index Operations
 // ========================================================================

 /**
 * Index a single document
 */
 public String index(String indexName, String documentId, java.util.Map<String, Object> document)
 throws Exception {

 org.opensearch.client.opensearch.OpenSearchClient client = connectionFactory.getClient();

 org.opensearch.client.opensearch.core.IndexResponse response = client.index(i -> i
 .index(indexName)
 .id(documentId)
 .document(document));

 return response.id();
 }

 /**
 * Index with auto-generated ID
 */
 public String index(String indexName, java.util.Map<String, Object> document) throws Exception {
 String documentId = java.util.UUID.randomUUID().toString();
 return index(indexName, documentId, document);
 }

 /**
 * Bulk index documents
 */
 public int bulkIndex(String indexName, java.util.List<java.util.Map<String, Object>> documents)
 throws Exception {

 org.opensearch.client.opensearch.OpenSearchClient client = connectionFactory.getClient();

 org.opensearch.client.opensearch.core.BulkRequest.Builder br =
 new org.opensearch.client.opensearch.core.BulkRequest.Builder();

 for (java.util.Map<String, Object> doc : documents) {
 String id = (String) doc.getOrDefault("event_id", java.util.UUID.randomUUID().toString());
 br.operations(op -> op
 .index(idx -> idx
 .index(indexName)
 .id(id)
 .document(doc)));
 }

 org.opensearch.client.opensearch.core.BulkResponse response = client.bulk(br.build());

 if (response.errors()) {
 System.err.println("[OpenSearch] Bulk indexing had errors");
 }

 return documents.size();
 }

 // ========================================================================
 // Search Operations
 // ========================================================================

 /**
 * Search with query string
 */
 public java.util.List<java.util.Map<String, Object>> search(
 String indexPattern, String query, int size) throws Exception {

 org.opensearch.client.opensearch.OpenSearchClient client = connectionFactory.getClient();

 org.opensearch.client.opensearch.core.SearchResponse<java.util.Map> response =
 client.search(s -> s
 .index(indexPattern)
 .query(q -> q
 .queryString(qs -> qs.query(query)))
 .size(size),
 java.util.Map.class);

 java.util.List<java.util.Map<String, Object>> results = new java.util.ArrayList<>();
 for (org.opensearch.client.opensearch.core.search.Hit<java.util.Map> hit : response.hits().hits()) {
 results.add(hit.source());
 }

 return results;
 }

 /**
 * Search by field value
 */
 public java.util.List<java.util.Map<String, Object>> searchByField(
 String indexPattern, String field, String value, int size) throws Exception {

 org.opensearch.client.opensearch.OpenSearchClient client = connectionFactory.getClient();

 org.opensearch.client.opensearch.core.SearchResponse<java.util.Map> response =
 client.search(s -> s
 .index(indexPattern)
 .query(q -> q
 .term(t -> t.field(field).value(value)))
 .size(size)
 .sort(so -> so.field(f -> f.field("@timestamp").order(
 org.opensearch.client.opensearch._types.SortOrder.Desc))),
 java.util.Map.class);

 java.util.List<java.util.Map<String, Object>> results = new java.util.ArrayList<>();
 for (org.opensearch.client.opensearch.core.search.Hit<java.util.Map> hit : response.hits().hits()) {
 results.add(hit.source());
 }

 return results;
 }

 /**
 * Date range search
 */
 public java.util.List<java.util.Map<String, Object>> searchByDateRange(
 String indexPattern, String startDate, String endDate, int size) throws Exception {

 org.opensearch.client.opensearch.OpenSearchClient client = connectionFactory.getClient();

 org.opensearch.client.opensearch.core.SearchResponse<java.util.Map> response =
 client.search(s -> s
 .index(indexPattern)
 .query(q -> q
 .range(r -> r
 .field("@timestamp")
 .gte(org.opensearch.client.opensearch._types.FieldValue.of(startDate))
 .lte(org.opensearch.client.opensearch._types.FieldValue.of(endDate))))
 .size(size)
 .sort(so -> so.field(f -> f.field("@timestamp").order(
 org.opensearch.client.opensearch._types.SortOrder.Desc))),
 java.util.Map.class);

 java.util.List<java.util.Map<String, Object>> results = new java.util.ArrayList<>();
 for (org.opensearch.client.opensearch.core.search.Hit<java.util.Map> hit : response.hits().hits()) {
 results.add(hit.source());
 }

 return results;
 }

 // ========================================================================
 // Aggregation Operations
 // ========================================================================

 /**
 * Count events by field (e.g., event type distribution)
 */
 public java.util.Map<String, Long> countByField(String indexPattern, String field) throws Exception {

 org.opensearch.client.opensearch.OpenSearchClient client = connectionFactory.getClient();

 org.opensearch.client.opensearch.core.SearchResponse<Void> response =
 client.search(s -> s
 .index(indexPattern)
 .size(0)
 .aggregations("count_by_field", a -> a
 .terms(t -> t.field(field).size(100))),
 Void.class);

 java.util.Map<String, Long> counts = new java.util.LinkedHashMap<>();
 org.opensearch.client.opensearch._types.aggregations.StringTermsAggregate agg =
 response.aggregations().get("count_by_field").sterms();

 for (org.opensearch.client.opensearch._types.aggregations.StringTermsBucket bucket :
 agg.buckets().array()) {
 counts.put(bucket.key().stringValue(), bucket.docCount());
 }

 return counts;
 }

 // ========================================================================
 // Health Check
 // ========================================================================

 /**
 * Check if OpenSearch is available
 */
 public boolean isAvailable() {
 return connectionFactory.isHealthy();
 }
}

### 7.4 OpenSearchAuditService.script

```java
context micScriptComponent
end

// ============================================================================
// OpenSearchAuditService - Audit-specific OpenSearch Operations
// ============================================================================

public class OpenSearchAuditService {

 private OpenSearchService openSearchService;
 private static final String AUDIT_INDEX_PREFIX = "audit-";
 private static final String SECURITY_INDEX_PREFIX = "security-";
 private static final String API_INDEX_PREFIX = "api-access-";
 private static final String PHI_INDEX_PREFIX = "phi-access-";

 public OpenSearchAuditService() {
 this.openSearchService = new OpenSearchService();
 }

 // ========================================================================
 // Index Naming
 // ========================================================================

 private String getIndexName(String prefix) {
 java.time.LocalDate today = java.time.LocalDate.now();
 return prefix + today.format(java.time.format.DateTimeFormatter.ofPattern("yyyy.MM.dd"));
 }

 // ========================================================================
 // Audit Event Indexing
 // ========================================================================

 /**
 * Index a general audit event
 */
 public void indexAuditEvent(java.util.Map<String, Object> event) {
 try {
 event.put("@timestamp", java.time.Instant.now().toString());
 if (!event.containsKey("event_id")) {
 event.put("event_id", java.util.UUID.randomUUID().toString());
 }
 openSearchService.index(getIndexName(AUDIT_INDEX_PREFIX), event);
 } catch (Exception e) {
 System.err.println("[OpenSearchAudit] Failed to index audit event: " + e.getMessage());
 // Queue for retry (handled by AsyncAuditQueue)
 }
 }

 /**
 * Index a security event (login, logout, password change, etc.)
 */
 public void indexSecurityEvent(java.util.Map<String, Object> event) {
 try {
 event.put("@timestamp", java.time.Instant.now().toString());
 if (!event.containsKey("event_id")) {
 event.put("event_id", java.util.UUID.randomUUID().toString());
 }
 openSearchService.index(getIndexName(SECURITY_INDEX_PREFIX), event);
 } catch (Exception e) {
 System.err.println("[OpenSearchAudit] Failed to index security event: " + e.getMessage());
 }
 }

 /**
 * Index an API access event
 */
 public void indexApiEvent(java.util.Map<String, Object> event) {
 try {
 event.put("@timestamp", java.time.Instant.now().toString());
 if (!event.containsKey("event_id")) {
 event.put("event_id", java.util.UUID.randomUUID().toString());
 }
 openSearchService.index(getIndexName(API_INDEX_PREFIX), event);
 } catch (Exception e) {
 System.err.println("[OpenSearchAudit] Failed to index API event: " + e.getMessage());
 }
 }

 /**
 * Index a PHI access event
 */
 public void indexPhiAccessEvent(java.util.Map<String, Object> event) {
 try {
 event.put("@timestamp", java.time.Instant.now().toString());
 event.put("phi.accessed", true);
 if (!event.containsKey("event_id")) {
 event.put("event_id", java.util.UUID.randomUUID().toString());
 }
 openSearchService.index(getIndexName(PHI_INDEX_PREFIX), event);
 } catch (Exception e) {
 System.err.println("[OpenSearchAudit] Failed to index PHI access event: " + e.getMessage());
 }
 }

 // ========================================================================
 // Search Operations
 // ========================================================================

 /**
 * Search audit events for a specific user
 */
 public java.util.List<java.util.Map<String, Object>> findByUserId(
 String userId, int days, int limit) throws Exception {

 String startDate = java.time.Instant.now()
 .minus(java.time.Duration.ofDays(days))
 .toString();
 String endDate = java.time.Instant.now().toString();

 return openSearchService.search(
 AUDIT_INDEX_PREFIX + "*",
 "actor.user_id:" + userId + " AND @timestamp:[" + startDate + " TO " + endDate + "]",
 limit);
 }

 /**
 * Search security events (logins, etc.)
 */
 public java.util.List<java.util.Map<String, Object>> findSecurityEvents(
 String eventType, int days, int limit) throws Exception {

 return openSearchService.searchByField(
 SECURITY_INDEX_PREFIX + "*",
 "event_type",
 eventType,
 limit);
 }

 /**
 * Find failed login attempts
 */
 public java.util.List<java.util.Map<String, Object>> findFailedLogins(
 int hours, int limit) throws Exception {

 String startDate = java.time.Instant.now()
 .minus(java.time.Duration.ofHours(hours))
 .toString();
 String endDate = java.time.Instant.now().toString();

 return openSearchService.search(
 SECURITY_INDEX_PREFIX + "*",
 "auth.success:false AND @timestamp:[" + startDate + " TO " + endDate + "]",
 limit);
 }

 /**
 * Find PHI access events for a patient
 */
 public java.util.List<java.util.Map<String, Object>> findPhiAccessByPatient(
 String patientId, int days, int limit) throws Exception {

 return openSearchService.searchByField(
 PHI_INDEX_PREFIX + "*",
 "resource.id",
 patientId,
 limit);
 }

 // ========================================================================
 // Analytics
 // ========================================================================

 /**
 * Get event type distribution
 */
 public java.util.Map<String, Long> getEventTypeDistribution() throws Exception {
 return openSearchService.countByField(AUDIT_INDEX_PREFIX + "*", "event.type");
 }

 /**
 * Get login statistics
 */
 public java.util.Map<String, Long> getLoginStatistics() throws Exception {
 return openSearchService.countByField(SECURITY_INDEX_PREFIX + "*", "event_type");
 }

 /**
 * Check if OpenSearch is available for audit logging
 */
 public boolean isAvailable() {
 return openSearchService.isAvailable();
 }
}


## 8. Configuration

### 8.1 Properties.xml Addition

Add to `config/Properties.xml`:

```xml
 <!-- OpenSearch Configuration -->
 <opensearch>
 <enabled>true</enabled>
 <host>${OPENSEARCH_HOST}</host>
 <port>443</port>
 <username>${OPENSEARCH_USERNAME}</username>
 <password>${OPENSEARCH_PASSWORD}</password>
 <useSsl>true</useSsl>

 <!-- Index settings -->
 <indices>
 <audit>
 <prefix>audit-</prefix>
 <shards>2</shards>
 <replicas>1</replicas>
 </audit>
 <security>
 <prefix>security-</prefix>
 <shards>1</shards>
 <replicas>1</replicas>
 </security>
 <apiAccess>
 <prefix>api-access-</prefix>
 <shards>2</shards>
 <replicas>1</replicas>
 </apiAccess>
 <phiAccess>
 <prefix>phi-access-</prefix>
 <shards>1</shards>
 <replicas>1</replicas>
 </phiAccess>
 </indices>

 <!-- Retention settings (days) -->
 <retention>
 <hot>7</hot>
 <warm>30</warm>
 <cold>365</cold>
 <delete>2555</delete> <!-- 7 years for HIPAA -->
 </retention>

 <!-- Performance settings -->
 <bulk>
 <batchSize>500</batchSize>
 <flushInterval>5000</flushInterval>
 </bulk>

 <!-- Circuit breaker settings -->
 <circuitBreaker>
 <failureThreshold>5</failureThreshold>
 <resetTimeout>60000</resetTimeout>
 </circuitBreaker>
 </opensearch>

### 8.2 Environment Variables

```bash
# Required
# As-built host is the internal IP of the claimsprocessing-opensearch GCE VM
# (e.g. 10.128.0.2); the amazonaws.com form below is illustrative for a managed
# AWS deployment only.
OPENSEARCH_HOST=10.128.0.2
OPENSEARCH_USERNAME=admin
OPENSEARCH_PASSWORD=<secure-password>

# Optional. As-built prod uses port 9200 over the VPC with SSL OFF (the managed
# 443/SSL defaults below apply only to a TLS-terminated managed endpoint).
OPENSEARCH_PORT=9200
OPENSEARCH_USE_SSL=false

### 8.3 GCP Secret Manager Integration

```bash
# Create secrets
gcloud secrets create opensearch-host --data-file=-
gcloud secrets create opensearch-username --data-file=-
gcloud secrets create opensearch-password --data-file=-

# Grant access to Cloud Run service account
gcloud secrets add-iam-policy-binding opensearch-password \
 --member="serviceAccount:PROJECT_NUMBER-compute@developer.gserviceaccount.com" \
 --role="roles/secretmanager.secretAccessor"

# Reference in Cloud Run
gcloud run services update claimsprocessing-server \
 --set-secrets="OPENSEARCH_HOST=opensearch-host:latest,\
 OPENSEARCH_USERNAME=opensearch-username:latest,\
 OPENSEARCH_PASSWORD=opensearch-password:latest"


## 9. Deployment Options

### 9.1 Option 1: Amazon OpenSearch Service (Recommended)

**Pros:**
- Fully managed
- Automatic backups
- Easy scaling
- OpenSearch Dashboards included
- Cross-region replication available

**Cons:**
- AWS-specific (not GCP native)
- Network latency if app is on GCP
- Additional cloud provider to manage

**Setup:**
```bash
# Create domain via AWS CLI
aws opensearch create-domain \
 --domain-name claimsprocessing-audit \
 --engine-version OpenSearch_2.11 \
 --cluster-config InstanceType=r6g.large.search,InstanceCount=2 \
 --ebs-options EBSEnabled=true,VolumeType=gp3,VolumeSize=100 \
 --access-policies file://access-policy.json \
 --encryption-at-rest-options Enabled=true \
 --node-to-node-encryption-options Enabled=true

### 9.2 Option 2: GCP Marketplace OpenSearch (Aiven)

**Pros:**
- GCP Marketplace deployment
- Same region as application
- Managed by Aiven
- Lower latency

**Cons:**
- Third-party managed service
- Additional cost over self-hosted

**Setup:**
1. Navigate to GCP Marketplace
2. Search for "Aiven for OpenSearch"
3. Deploy to `us-central1`
4. Configure VPC peering

### 9.3 Option 3: Self-Hosted on GKE

**Pros:**
- Full control
- GCP native
- Cost-effective at scale
- Custom configuration

**Cons:**
- Operational overhead
- Must manage upgrades, backups
- Requires Kubernetes expertise

**Kubernetes Deployment:**
```yaml
# opensearch-deployment.yaml
apiVersion: apps/v1
kind: StatefulSet
metadata:
 name: opensearch
spec:
 serviceName: opensearch
 replicas: 3
 selector:
 matchLabels:
 app: opensearch
 template:
 metadata:
 labels:
 app: opensearch
 spec:
 containers:
 - name: opensearch
 image: opensearchproject/opensearch:2.11.0
 ports:
 - containerPort: 9200
 - containerPort: 9300
 env:
 - name: cluster.name
 value: claimsprocessing
 - name: node.name
 valueFrom:
 fieldRef:
 fieldPath: metadata.name
 - name: discovery.seed_hosts
 value: "opensearch-0.opensearch,opensearch-1.opensearch,opensearch-2.opensearch"
 - name: cluster.initial_master_nodes
 value: "opensearch-0,opensearch-1,opensearch-2"
 - name: OPENSEARCH_JAVA_OPTS
 value: "-Xms512m -Xmx512m"
 volumeMounts:
 - name: data
 mountPath: /usr/share/opensearch/data
 volumeClaimTemplates:
 - metadata:
 name: data
 spec:
 accessModes: ["ReadWriteOnce"]
 storageClassName: standard
 resources:
 requests:
 storage: 100Gi

### 9.4 Recommendation

> **As-built (2026-06-23):** The recommendation below (Aiven) was NOT the path
> taken. What is running in prod is closest to Option 3 but simpler than the GKE
> StatefulSet shown there: a **single Compute Engine VM** (`claimsprocessing-opensearch`,
> e2-standard-4 / 100GB pd-ssd, Debian, single-node OpenSearch + Dashboards,
> internal IP only, no TLS), provisioned by
> `deploy/gcp/opensearch/deploy-opensearch.sh` + `startup-script.sh`. Cloud Run
> reaches it over the VPC via `OPENSEARCH_HOST`/`OPENSEARCH_PORT=9200`/`OPENSEARCH_USE_SSL=false`.
> This is the one VM exception to PracticeForceOne's otherwise all-serverless
> Cloud Run footprint. Migrating to a managed cluster (Aiven/Option 2) remains an
> open future option, not a delivered state.

**For PracticeForceOne, use Option 2 (Aiven on GCP Marketplace):**

| Factor | Recommendation |
| --- | --- |
| Latency | Same region as Cloud Run (us-central1) |
| Management | Fully managed, no operational overhead |
| Compliance | HIPAA-eligible, SOC 2 certified |
| Cost | Predictable pricing, scales with usage |
| Integration | VPC peering for private connectivity |

**Estimated Cost:**
- Startup tier: ~$200-400/month
- Production tier: ~$500-1000/month


## 10. Testing Strategy

### 10.1 Unit Tests

tests/unit/
 " " " util/
 " " " " OpenSearchConnectionFactoryTest.script
 " "" " " CircuitBreakerTest.script
 "" " " services/opensearch/
 " " " OpenSearchServiceTest.script
 "" " " OpenSearchAuditServiceTest.script

**Test Categories:**
- Connection factory initialization
- Client creation and pooling
- Index operations (mock OpenSearch)
- Search query building
- Error handling
- Circuit breaker behavior

### 10.2 Integration Tests

tests/integration/
 " " " OpenSearchIntegrationTest.script
 " " " DualWriteIntegrationTest.script
 "" " " AuditSearchIntegrationTest.script

**Test Scenarios:**
- Index creation and deletion
- Document indexing and retrieval
- Bulk operations
- Search queries
- Aggregations
- ILM policy application

### 10.3 Performance Tests

tests/performance/
 " " " OpenSearchLoadTest.script
 "" " " BulkIndexingTest.script

**Metrics:**
- Indexing throughput (docs/second)
- Search latency (p50, p95, p99)
- Bulk operation performance
- Connection pool efficiency

### 10.4 Test Environment

```yaml
# docker-compose.test.yml
services:
 opensearch-test:
 image: opensearchproject/opensearch:2.11.0
 environment:
 - discovery.type=single-node
 - DISABLE_SECURITY_PLUGIN=true
 - OPENSEARCH_JAVA_OPTS=-Xms256m -Xmx256m
 ports:
 - "9200:9200"
 healthcheck:
 test: ["CMD", "curl", "-f", "http://localhost:9200/_cluster/health"]
 interval: 10s
 timeout: 5s
 retries: 5


## 11. Migration Plan

### 11.1 Backfill Strategy

Migrate existing PostgreSQL audit data to OpenSearch:

```java
// scripts/migration/backfill-opensearch.script

public class BackfillOpenSearch {

 public void backfillAuditLogs(String startDate, String endDate, int batchSize) {
 AuditLogRepo auditLogRepo = new AuditLogRepo();
 OpenSearchAuditService osAuditService = new OpenSearchAuditService();

 int offset = 0;
 boolean hasMore = true;

 while (hasMore) {
 // Fetch batch from PostgreSQL
 java.util.List<java.util.Map<String, Object>> batch =
 auditLogRepo.findByDateRange(startDate, endDate, batchSize, offset);

 if (batch.isEmpty()) {
 hasMore = false;
 continue;
 }

 // Transform and index to OpenSearch
 for (java.util.Map<String, Object> record : batch) {
 java.util.Map<String, Object> osDocument = transformToOpenSearchFormat(record);
 osAuditService.indexAuditEvent(osDocument);
 }

 offset += batchSize;
 System.out.println("Backfilled " + offset + " records...");

 // Rate limit to avoid overwhelming OpenSearch
 Thread.sleep(100);
 }

 System.out.println("Backfill complete. Total records: " + offset);
 }

 private java.util.Map<String, Object> transformToOpenSearchFormat(
 java.util.Map<String, Object> pgRecord) {

 java.util.Map<String, Object> osDoc = new java.util.HashMap<>();

 osDoc.put("@timestamp", pgRecord.get("event_time"));
 osDoc.put("event_id", pgRecord.get("id"));

 // Actor
 java.util.Map<String, Object> actor = new java.util.HashMap<>();
 actor.put("user_id", pgRecord.get("user_id"));
 actor.put("user_email", pgRecord.get("user_email"));
 actor.put("org_id", pgRecord.get("org_id"));
 actor.put("practice_id", pgRecord.get("practice_id"));
 actor.put("ip_address", pgRecord.get("ip_address"));
 osDoc.put("actor", actor);

 // Event
 java.util.Map<String, Object> event = new java.util.HashMap<>();
 event.put("type", pgRecord.get("event_type"));
 event.put("category", pgRecord.get("event_category"));
 event.put("action", pgRecord.get("action"));
 event.put("outcome", (Boolean) pgRecord.get("success") ? "success" : "failure");
 osDoc.put("event", event);

 // Resource
 java.util.Map<String, Object> resource = new java.util.HashMap<>();
 resource.put("type", pgRecord.get("resource_type"));
 resource.put("id", pgRecord.get("resource_id"));
 resource.put("name", pgRecord.get("resource_name"));
 osDoc.put("resource", resource);

 return osDoc;
 }
}

### 11.2 Migration Steps

1. **Phase 1: Deploy OpenSearch** (Day 1)
 - Provision OpenSearch cluster
 - Configure networking (VPC peering)
 - Apply index templates and ILM policies

2. **Phase 2: Deploy Dual-Write** (Day 2)
 - Deploy updated AuditService with OpenSearch integration
 - Monitor for errors
 - Verify documents appearing in OpenSearch

3. **Phase 3: Backfill Historical Data** (Day 3-5)
 - Run backfill script for last 90 days
 - Verify data integrity
 - Monitor OpenSearch performance

4. **Phase 4: Deploy Dashboards** (Day 6)
 - Create index patterns
 - Import dashboard configurations
 - Test visualizations

5. **Phase 5: Enable Alerting** (Day 7)
 - Configure alert rules
 - Test alert triggers
 - Set up notification channels


## 12. Operations & Monitoring

### 12.1 Health Monitoring

**Cluster Health Endpoint:**
GET /_cluster/health

{
 "cluster_name": "claimsprocessing",
 "status": "green",
 "number_of_nodes": 3,
 "active_shards": 20,
 "relocating_shards": 0,
 "initializing_shards": 0,
 "unassigned_shards": 0
}

**Application Health Check:**
```java
// Add to SystemHealthEndpoint.script
public java.util.Map<String, Object> getOpenSearchHealth() {
 OpenSearchConnectionFactory factory = OpenSearchConnectionFactory.getInstance();

 java.util.Map<String, Object> health = new java.util.HashMap<>();
 health.put("status", factory.isHealthy() ? "UP" : "DOWN");
 health.put("host", System.getenv("OPENSEARCH_HOST"));

 return health;
}

### 12.2 Key Metrics to Monitor

| Metric | Threshold | Action |
| --- | --- | --- |
| Cluster status | != green | Investigate node health |
| Indexing rate | < expected | Check application logs |
| Search latency p95 | > 500ms | Scale cluster or optimize queries |
| Disk usage | > 80% | Add nodes or reduce retention |
| JVM heap usage | > 75% | Increase heap or add nodes |

### 12.3 Backup Strategy

**Snapshot Repository (GCS):**
```bash
# Register GCS snapshot repository
PUT /_snapshot/gcs-backup
{
 "type": "gcs",
 "settings": {
 "bucket": "claimsprocessing-opensearch-backups",
 "base_path": "snapshots"
 }
}

# Create daily snapshot policy
PUT /_slm/policy/daily-snapshots
{
 "schedule": "0 0 * * * ?",
 "name": "<daily-snap-{now/d}>",
 "repository": "gcs-backup",
 "config": {
 "indices": ["audit-*", "security-*", "api-access-*", "phi-access-*"]
 },
 "retention": {
 "expire_after": "30d",
 "min_count": 5,
 "max_count": 50
 }
}

### 12.4 Runbooks

**Runbook: OpenSearch Cluster Yellow**
1. Check cluster health: GET /_cluster/health
2. Identify unassigned shards: GET /_cat/shards?v&h=index,shard,prirep,state,unassigned.reason
3. Check node status: GET /_cat/nodes?v
4. If disk full:
 a. Delete old indices
 b. Add storage
 c. Increase retention policy delete age
5. If node down:
 a. Check node logs
 b. Restart node if needed
 c. Verify recovery: GET /_cat/recovery

**Runbook: OpenSearch Unavailable**
1. Check application circuit breaker status
2. Verify PostgreSQL audit logging is working (primary)
3. Check OpenSearch cluster status via console
4. If cluster is down:
 a. Contact managed service provider (Aiven)
 b. Wait for recovery
 c. Verify async queue is buffering events
5. When recovered:
 a. Drain async queue
 b. Verify dual-write resumed
 c. Check for gaps in OpenSearch data


## 13. Viewing API Access Logs

### 13.1 Check OpenSearch Status

**Via API Health Endpoint:**
```bash
curl -s https://claimsprocessing-server-785269596530.us-central1.run.app/api/health/opensearch

**Expected Response:**
```json
{
 "enabled": true,
 "host": "10.128.0.2",
 "port": 9200,
 "status": "YELLOW",
 "healthy": true,
 "timestamp": "2026-01-07T17:03:01.833Z"
}

> **Note:** YELLOW status is normal for a single-node cluster (no replicas available).

### 13.2 View Logs via SSH

Connect to the OpenSearch VM to query logs directly:

```bash
# SSH into the OpenSearch VM
gcloud compute ssh claimsprocessing-opensearch \
 --zone=us-central1-a \
 --project=claimsprocessing

**Check Document Count:**
```bash
curl -s 'http://localhost:9200/api-access-*/_count'

**View Recent Logs (Last 10):**
```bash
curl -s 'http://localhost:9200/api-access-*/_search?size=10&sort=timestamp:desc' | python3 -m json.tool

**Search by Path:**
```bash
curl -s 'http://localhost:9200/api-access-*/_search' -H 'Content-Type: application/json' -d '{
 "query": {
 "match": {
 "path": "/api/claims"
 }
 },
 "size": 10,
 "sort": [{"timestamp": "desc"}]
}' | python3 -m json.tool

**Search by User ID:**
```bash
curl -s 'http://localhost:9200/api-access-*/_search' -H 'Content-Type: application/json' -d '{
 "query": {
 "term": {
 "user_id": "5a7aea72-f27f-4a1a-8537-8c2cae68f5c8"
 }
 },
 "size": 20,
 "sort": [{"timestamp": "desc"}]
}' | python3 -m json.tool

**Search by Status Code (e.g., Errors):**
```bash
curl -s 'http://localhost:9200/api-access-*/_search' -H 'Content-Type: application/json' -d '{
 "query": {
 "range": {
 "response_status": {
 "gte": 400
 }
 }
 },
 "size": 20,
 "sort": [{"timestamp": "desc"}]
}' | python3 -m json.tool

**Search by Date Range:**
```bash
curl -s 'http://localhost:9200/api-access-*/_search' -H 'Content-Type: application/json' -d '{
 "query": {
 "range": {
 "timestamp": {
 "gte": "2026-01-07T00:00:00Z",
 "lte": "2026-01-07T23:59:59Z"
 }
 }
 },
 "size": 50,
 "sort": [{"timestamp": "desc"}]
}' | python3 -m json.tool

### 13.3 Log Document Structure

Each API access log entry contains:

| Field | Description | Example |
| --- | --- | --- |
| `request_id` | UUID for request correlation | `cd61f013-d59d-4a47-8ae7-26e01a4357b4` |
| `timestamp` | ISO 8601 timestamp | `2026-01-07T17:03:37.096Z` |
| `method` | HTTP method | `GET`, `POST`, `PUT`, `DELETE` |
| `path` | API endpoint path | `/api/claims` |
| `query_string` | URL query parameters | `limit=10&offset=0` |
| `client_ip` | Client IP address | `173.168.18.206` |
| `user_id` | Authenticated user ID (from JWT) | `5a7aea72-f27f-4a1a-...` |
| `org_id` | Organization ID (from JWT) | `83bb8b9b-dded-4ddf-...` |
| `user_agent` | Client user agent | `curl/8.7.1` |
| `response_status` | HTTP response code | `200`, `401`, `500` |
| `response_body_preview` | Truncated response (1KB max) | `{"success":true,...}` |
| `duration_ms` | Request duration in milliseconds | `45` |

### 13.4 Index Naming Convention

Logs are stored in daily indices:

api-access-YYYY-MM-DD

**Examples:**
- `api-access-2026-01-07` - Today's logs
- `api-access-2026-01-06` - Yesterday's logs

**List All Indices:**
```bash
curl -s 'http://localhost:9200/_cat/indices/api-access-*?v&s=index:desc'

### 13.5 Useful Aggregation Queries

**Request Count by Endpoint:**
```bash
curl -s 'http://localhost:9200/api-access-*/_search' -H 'Content-Type: application/json' -d '{
 "size": 0,
 "aggs": {
 "by_path": {
 "terms": {
 "field": "path",
 "size": 20
 }
 }
 }
}' | python3 -m json.tool

**Request Count by Status Code:**
```bash
curl -s 'http://localhost:9200/api-access-*/_search' -H 'Content-Type: application/json' -d '{
 "size": 0,
 "aggs": {
 "by_status": {
 "terms": {
 "field": "response_status",
 "size": 10
 }
 }
 }
}' | python3 -m json.tool

**Average Response Time by Endpoint:**
```bash
curl -s 'http://localhost:9200/api-access-*/_search' -H 'Content-Type: application/json' -d '{
 "size": 0,
 "aggs": {
 "by_path": {
 "terms": {
 "field": "path",
 "size": 20
 },
 "aggs": {
 "avg_duration": {
 "avg": {
 "field": "duration_ms"
 }
 }
 }
 }
 }
}' | python3 -m json.tool

### 13.6 Cloud Run Logs

API logging activity can also be verified in Cloud Run logs:

```bash
# Check for API logging initialization
gcloud logging read 'resource.type="cloud_run_revision" AND resource.labels.service_name="claimsprocessing-server" AND textPayload=~"API_LOG"' \
 --project=claimsprocessing \
 --limit=10 \
 --format="value(textPayload)"

**Expected Output:**
[API_LOG] OpenSearch API logging enabled: 10.128.0.2:9200


## Summary

This implementation plan provides a comprehensive roadmap for integrating OpenSearch into the PracticeForceOne platform for enhanced audit logging. Key points:

1. **Dual-Write Architecture**: PostgreSQL remains the source of truth; OpenSearch provides search and analytics
2. **JAC Integration**: Follows established patterns (ConnectionFactory, Services, Repositories)
3. **6-Week Implementation**: Phased approach from foundation to alerting
4. **HIPAA Compliance**: 7-year retention, PHI access tracking, immutable audit trail
5. **Deployment**: Recommend Aiven on GCP Marketplace for managed service
6. **Operations**: Comprehensive monitoring, backup, and runbook documentation

**Next Steps:**
1. Review and approve this plan
2. Provision OpenSearch cluster (Aiven or alternative)
3. Begin Phase 1 implementation

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classification: reference (technical implementation plan + live operational runbook). Verified against the repo: OpenSearch is genuinely deployed and the supporting code exists (`util/ApiLogger.script`, `util/OpenSearchConnectionFactory.script`, `util/CircuitBreaker.script`, `util/AsyncAuditQueue.script`, `config/opensearch/*`, `deploy/gcp/opensearch/deploy-opensearch.sh` + `startup-script.sh`, `config/Properties.xml` opensearch block).
- Corrected the as-built vs. planned gap: the LIVE system is a one-way API access-log mirror (`ApiLogger` -> daily `api-access-*` indices) running on a single Compute Engine VM (`claimsprocessing-opensearch`, e2-standard-4, internal IP, port 9200, SSL off) -- NOT the managed Aiven cluster "recommended" in section 9, and NOT the full dual-write AuditService/OpenSearchService orchestration in sections 3-7 (that scaffolding exists but is not the live wiring). Added as-built notes at the top, in section 9.4, and fixed the section 8.2 env-var example (host 10.128.0.2 / port 9200 / SSL false instead of the amazonaws.com 443/SSL form). Refreshed the header Review/Last-updated dates to 2026-06-23.
- Flagged for founder: section 13.1/13.6 and section 8.3 reference Cloud Run service `claimsprocessing-server`; the primary JAC router that runs `ApiLogger` is `claimsprocessing-api` per the architecture assessment. Both services exist, so I did not guess-edit the service name in those live curl/log examples -- please confirm which service actually serves `/api/health/opensearch` and emits the `[API_LOG]` lines, and correct if needed. Also: the six-week phase plan / unchecked task lists in sections 6-11 are aspirational and never executed as written (the VM-mirror path was taken instead); left intact as the forward design but noted up top.
