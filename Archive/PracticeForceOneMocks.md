# PracticeForceOne Mock Services Plan

Review date: 2026-06-23
Last updated: 2026-06-23

> Note (2026-06-23): The mock-services schema below (mock_payers, mock_rules,
> mock_test_cases, mock_submissions, mock_response_templates, plus carc_codes /
> rarc_codes) is verified against ddl/schema/13_mock_services.sql and is current.
> The HTTP surface in "API Endpoints" below describes the original design naming
> (/api/mock/*); the live router today serves the mock surface under
> /api/mock-services/* (see util/MockServicesRoutes.script). Treat the /api/mock/*
> paths here as illustrative of the design rather than the exact live paths. The
> two-environment UI references staging.html (live) and mock.html (no standalone
> mock.html page ships today; the mock UI is driven by ui/public/mock.js).

## Current Implementation Summary

| Component | Count | Status |
| --- | --- | --- |
| **Staging Tables** | 10 | Deployed |
| **Mock Payers** | 6 | Deployed |
| **Adjudication Rules** | 34 | Deployed |
| **Test Cases** | 54 | Deployed |
| **Test Claims** | 54 | 100% coverage |
| **CARC Codes** | 24 | Loaded |
| **RARC Codes** | 19 | Loaded |

## Staging Tables (10 Tables)

| Table | Purpose | Key Fields |
| --- | --- | --- |
| `staging_patients` | Test patient records | staging_code, name, DOB, insurance_type, test_purpose |
| `staging_providers` | Test provider records | staging_code, NPI, specialty, is_out_of_network |
| `staging_payers` | Test payer configurations | staging_code, payer_id, payer_type, timely_filing_days |
| `staging_patient_insurances` | Patient coverage links | staging_patient_id, member_id, copay, deductible |
| `staging_claims` | Test claims with expectations | staging_code, expected_outcome, expected_carc |
| `staging_claim_lines` | Claim service lines | procedure_code, units, charge_amount, expected_payment |
| `staging_mock_payers` | Mock payer behaviors | accept_rate, payment_rate, processing_days |
| `staging_mock_rules` | Adjudication rules | match_criteria, action_type, carc_code |
| `staging_test_cases` | Test scenario definitions | test_code, category, expected_outcome |
| `staging_promotion_log` | Promotion audit trail | promoted_at, items_promoted, target_practice_id |

## Overview

Mock services for testing claims submission, adjudication, and response processing without connecting to real clearinghouses. These mocks simulate payer behavior and allow full control over claim acceptance/rejection scenarios through configuration tables.

## Two Testing Environments

PracticeForceOne provides two complementary testing environments:

### Staging Data (`/ui/staging.html`)

A **sandbox environment** for creating and validating test data before promotion to production.

| Aspect | Details |
| --- | --- |
| **Purpose** | Create/configure test data in isolation |
| **Tables** | `staging_*` tables (staging_test_cases, staging_mock_payers, staging_mock_rules, etc.) |
| **Test Cases** | 10 starter scenarios for configuration validation |
| **Use Case** | Experiment with configurations before affecting production mock system |

### Mock Testing (`/ui/mock.html`)

The **production mock clearinghouse** with a comprehensive regression test suite.

| Aspect | Details |
| --- | --- |
| **Purpose** | Full regression testing against production mock system |
| **Tables** | `mock_*` tables (mock_test_cases, mock_payers, mock_rules, etc.) |
| **Test Cases** | 54 comprehensive scenarios covering all claim workflows |
| **Use Case** | Run full test suites, validate adjudication behavior |

### Environment Relationship

 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " STAGING DATA ENVIRONMENT "
 " Tables: staging_test_cases, staging_mock_payers, staging_mock_rules "
 " Test Cases: 10 (validation scenarios) "
 " "
 " Purpose: Safe sandbox to experiment without affecting Mock Testing "
 " "Run Tests" validates YOUR staging configuration works "
 " "
 " " PROMOTE " "
 "" " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " MOCK TESTING ENVIRONMENT (Production Mock) "
 " Tables: mock_test_cases, mock_payers, mock_rules, mock_submissions "
 " Test Cases: 54 (comprehensive regression suite) "
 " "
 " Purpose: Full production-level regression testing "
 " Pre-deployed with comprehensive test coverage "
 "" " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "

### When to Use Each

| Task | Environment |
| --- | --- |
| Creating new payer configurations | Staging Data |
| Testing new adjudication rules | Staging Data |
| Validating configuration changes | Staging Data ' Run Tests |
| Moving validated config to production | Staging Data ' Promote |
| Running full regression tests | Mock Testing |
| Submitting claims to mock clearinghouse | Mock Testing |
| Viewing submission history | Mock Testing |

## Architecture

 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " MOCK CLEARINGHOUSE SYSTEM "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " Claims " " " " - " Mock Clearinghouse " " " " - " Mock Adjudication " "
 " " Submission " " API " " Engine " "
 " "" " " " " " " " " " " " " " " " "" " " " " " " " " " " " " " " " " " " " " "" " " " " " " " " " " " " " " " " " " " " " " " "
 " " " "
 " - - "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " Rule Matching " " Response Generator " "
 " " Engine " " (999/277/835) " "
 " "" " " " " " " " " " " " " " " " " " " " " "" " " " " " " " " " " " " " " " " " " " " " " " "
 " " " "
 " - - "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " CONFIGURATION TABLES " "
 " " mock_payers - Simulated payer configurations " "
 " " mock_rules - Adjudication rules and scenarios " "
 " " mock_test_cases - Pre-defined test scenarios " "
 " " mock_responses - Response templates " "
 " " mock_submissions - Submission history and tracking " "
 " "" " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " "
 "" " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "

## Database Schema

### mock_payers

Configuration for simulated payers with adjudication behavior settings.

```sql
CREATE TABLE mock_payers (
 id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
 practice_id UUID NOT NULL REFERENCES practices(id) ON DELETE CASCADE,

 -- Payer identity
 payer_code VARCHAR(20) NOT NULL, -- e.g., MOCK_BCBS, MOCK_AETNA
 payer_name VARCHAR(255) NOT NULL,
 payer_id VARCHAR(50), -- Simulated payer ID

 -- Default behavior
 default_accept_rate DECIMAL(5,2) DEFAULT 100.00, -- % of claims to accept
 default_payment_rate DECIMAL(5,2) DEFAULT 80.00, -- % of allowed amount to pay
 default_processing_days INTEGER DEFAULT 14, -- Days until payment

 -- Fee schedule simulation
 use_fee_schedule BOOLEAN DEFAULT false,
 fee_schedule_discount DECIMAL(5,2) DEFAULT 20.00, -- % discount from billed

 -- Response timing (for async simulation)
 ack_delay_seconds INTEGER DEFAULT 5, -- 999 acknowledgment delay
 adjudication_delay_seconds INTEGER DEFAULT 60, -- 277/835 response delay

 -- Enabled
 is_active BOOLEAN DEFAULT true,

 created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
 updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

### mock_rules

Adjudication rules that determine claim acceptance, rejection, or denial patterns.

```sql
CREATE TABLE mock_rules (
 id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
 mock_payer_id UUID REFERENCES mock_payers(id) ON DELETE CASCADE,
 practice_id UUID NOT NULL REFERENCES practices(id) ON DELETE CASCADE,

 -- Rule identity
 rule_name VARCHAR(100) NOT NULL,
 rule_description TEXT,
 rule_priority INTEGER DEFAULT 100, -- Lower = higher priority

 -- Matching criteria (JSON for flexibility)
 match_criteria JSONB NOT NULL,
 -- Examples:
 -- {"procedure_code": "99213"}
 -- {"diagnosis_code": {"$startsWith": "J"}}
 -- {"total_charge": {"$gt": 1000}}
 -- {"patient_age": {"$lt": 18}}
 -- {"claim_type": "institutional"}
 -- {"place_of_service": ["11", "22"]}
 -- {"modifier": "25"}

 -- Action when matched
 action_type VARCHAR(20) NOT NULL,
 -- accept, reject, deny, pend, partial_pay

 -- Response configuration
 status_code VARCHAR(10), -- X12 status code (A1, R3, etc.)
 reason_code VARCHAR(10), -- CARC code
 remark_code VARCHAR(10), -- RARC code
 denial_reason TEXT,

 -- Payment modification (for partial_pay or accept)
 payment_percentage DECIMAL(5,2), -- % of charge to pay
 payment_amount DECIMAL(10,2), -- Fixed amount to pay
 adjustment_amount DECIMAL(10,2), -- Adjustment to apply
 patient_responsibility DECIMAL(10,2), -- Patient resp override

 -- Timing
 delay_days INTEGER DEFAULT 0, -- Extra processing delay

 -- Validity
 effective_date DATE,
 termination_date DATE,
 is_active BOOLEAN DEFAULT true,

 created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
 updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_mock_rules_payer ON mock_rules(mock_payer_id);
CREATE INDEX idx_mock_rules_practice ON mock_rules(practice_id);
CREATE INDEX idx_mock_rules_priority ON mock_rules(rule_priority);

### mock_test_cases

Pre-defined test scenarios for regression testing and demos.

```sql
CREATE TABLE mock_test_cases (
 id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
 practice_id UUID NOT NULL REFERENCES practices(id) ON DELETE CASCADE,

 -- Test case identity
 test_case_code VARCHAR(50) NOT NULL, -- e.g., TC001_BASIC_ACCEPT
 test_case_name VARCHAR(255) NOT NULL,
 test_case_description TEXT,
 category VARCHAR(50), -- acceptance, denial, partial, etc.

 -- Claim template (JSON)
 claim_template JSONB NOT NULL,
 -- {
 -- "patient": {"lastName": "TestPatient", "firstName": "John"},
 -- "procedures": [{"code": "99213", "charge": 150.00}],
 -- "diagnoses": ["J06.9"],
 -- "provider_npi": "1234567890"
 -- }

 -- Expected outcome
 expected_status VARCHAR(20) NOT NULL, -- accepted, rejected, denied, partial
 expected_payment DECIMAL(10,2),
 expected_adjustment DECIMAL(10,2),
 expected_reason_code VARCHAR(10),
 expected_remark_code VARCHAR(10),

 -- Tags for filtering
 tags TEXT[],

 -- Execution tracking
 last_run_at TIMESTAMP WITH TIME ZONE,
 last_run_result VARCHAR(20), -- pass, fail, error
 last_run_details JSONB,

 is_active BOOLEAN DEFAULT true,
 created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
 updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),

 UNIQUE(practice_id, test_case_code)
);

CREATE INDEX idx_mock_test_cases_practice ON mock_test_cases(practice_id);
CREATE INDEX idx_mock_test_cases_category ON mock_test_cases(category);

### mock_submissions

Track submissions to mock clearinghouse for debugging and testing.

```sql
CREATE TABLE mock_submissions (
 id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
 practice_id UUID NOT NULL REFERENCES practices(id) ON DELETE CASCADE,
 claim_id UUID REFERENCES claims(id) ON DELETE SET NULL,
 mock_payer_id UUID REFERENCES mock_payers(id) ON DELETE SET NULL,
 test_case_id UUID REFERENCES mock_test_cases(id) ON DELETE SET NULL,

 -- Submission details
 submission_time TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
 claim_data JSONB NOT NULL, -- Full claim as submitted

 -- Processing
 rules_evaluated JSONB, -- List of rules checked
 rule_matched_id UUID, -- Which rule matched

 -- Response
 response_status VARCHAR(20), -- accepted, rejected, denied, pending
 response_time TIMESTAMP WITH TIME ZONE,
 response_data JSONB, -- Full response data

 -- 999 Acknowledgment
 ack_999_sent BOOLEAN DEFAULT false,
 ack_999_time TIMESTAMP WITH TIME ZONE,
 ack_999_data JSONB,

 -- 277 Status (if used)
 status_277_sent BOOLEAN DEFAULT false,
 status_277_time TIMESTAMP WITH TIME ZONE,
 status_277_data JSONB,

 -- 835 Remittance
 remit_835_sent BOOLEAN DEFAULT false,
 remit_835_time TIMESTAMP WITH TIME ZONE,
 remit_835_data JSONB,

 -- Payment posted
 payment_id UUID REFERENCES payments(id) ON DELETE SET NULL,
 payment_posted BOOLEAN DEFAULT false,

 created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_mock_submissions_practice ON mock_submissions(practice_id);
CREATE INDEX idx_mock_submissions_claim ON mock_submissions(claim_id);
CREATE INDEX idx_mock_submissions_status ON mock_submissions(response_status);
CREATE INDEX idx_mock_submissions_time ON mock_submissions(submission_time);

### mock_response_templates

Templates for generating X12 responses.

```sql
CREATE TABLE mock_response_templates (
 id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),

 -- Template identity
 template_code VARCHAR(50) NOT NULL UNIQUE, -- e.g., 999_ACCEPT, 835_PAID
 template_name VARCHAR(255) NOT NULL,
 template_type VARCHAR(20) NOT NULL, -- 999, 277, 835

 -- Template content
 template_data JSONB NOT NULL, -- Template with placeholders

 -- Example placeholders for 835:
 -- {{batch_number}}, {{check_number}}, {{payment_date}},
 -- {{claim_number}}, {{paid_amount}}, {{allowed_amount}},
 -- {{adjustment_reason}}, {{patient_responsibility}}

 is_active BOOLEAN DEFAULT true,
 created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

## API Endpoints

### Mock Clearinghouse API

POST /api/mock/submit - Submit claim to mock clearinghouse
GET /api/mock/submissions - List mock submissions
GET /api/mock/submissions/{id} - Get submission details with responses
POST /api/mock/process - Manually trigger processing of pending submissions

### Mock Configuration API

GET /api/mock/payers - List mock payers
POST /api/mock/payers - Create mock payer
PUT /api/mock/payers/{id} - Update mock payer
DELETE /api/mock/payers/{id} - Delete mock payer

GET /api/mock/rules - List adjudication rules
POST /api/mock/rules - Create rule
PUT /api/mock/rules/{id} - Update rule
DELETE /api/mock/rules/{id} - Delete rule
POST /api/mock/rules/test - Test a rule against sample claim

### Test Case API

GET /api/mock/test-cases - List test cases
POST /api/mock/test-cases - Create test case
PUT /api/mock/test-cases/{id} - Update test case
DELETE /api/mock/test-cases/{id} - Delete test case
POST /api/mock/test-cases/{id}/run - Run specific test case
POST /api/mock/test-cases/run-all - Run all active test cases
GET /api/mock/test-cases/results - Get test run results

## Adjudication Engine Logic

1. RECEIVE claim submission
2. VALIDATE basic claim structure
 - If invalid ' Return 999 Reject (code R)

3. FIND matching mock payer
 - If not found ' Use default payer or return error

4. EVALUATE rules in priority order:
 FOR each rule WHERE mock_payer_id matches OR practice-level rule:
 IF claim matches rule criteria:
 APPLY rule action
 BREAK

5. IF no rule matched:
 APPLY default payer behavior (accept_rate, payment_rate)

6. GENERATE responses:
 a. 999 Acknowledgment (immediate)
 b. 277 Status Response (after ack_delay)
 c. 835 Remittance (after adjudication_delay)

7. CREATE payment record with posting_status = 'pending'

## Rule Matching Criteria

### Supported Operators

| Operator | Description | Example |
| --- | --- | --- |
| `$eq` | Equals | `{"procedure_code": {"$eq": "99213"}}` |
| `$ne` | Not equals | `{"status": {"$ne": "paid"}}` |
| `$gt` | Greater than | `{"total_charge": {"$gt": 1000}}` |
| `$gte` | Greater than or equal | `{"units": {"$gte": 2}}` |
| `$lt` | Less than | `{"patient_age": {"$lt": 18}}` |
| `$lte` | Less than or equal | `{"patient_age": {"$lte": 65}}` |
| `$in` | In array | `{"place_of_service": {"$in": ["11", "22"]}}` |
| `$nin` | Not in array | `{"modifier": {"$nin": ["26", "TC"]}}` |
| `$startsWith` | String starts with | `{"diagnosis": {"$startsWith": "J"}}` |
| `$endsWith` | String ends with | `{"procedure_code": {"$endsWith": "99"}}` |
| `$contains` | String contains | `{"notes": {"$contains": "urgent"}}` |
| `$regex` | Regular expression | `{"npi": {"$regex": "^123"}}` |
| `$exists` | Field exists | `{"prior_auth": {"$exists": true}}` |
| `$and` | All conditions | `{"$and": [{...}, {...}]}` |
| `$or` | Any condition | `{"$or": [{...}, {...}]}` |

### Example Rules

```json
// Reject claims without prior auth for certain procedures
{
 "rule_name": "Prior Auth Required",
 "match_criteria": {
 "$and": [
 {"procedure_code": {"$in": ["27447", "27130", "27446"]}},
 {"prior_auth_number": {"$exists": false}}
 ]
 },
 "action_type": "reject",
 "reason_code": "A1",
 "denial_reason": "Prior authorization required"
}

// Deny duplicate claims
{
 "rule_name": "Duplicate Claim Check",
 "match_criteria": {
 "is_duplicate": true
 },
 "action_type": "deny",
 "reason_code": "18",
 "denial_reason": "Exact duplicate claim"
}

// Pay E/M codes at 80%
{
 "rule_name": "E/M Payment Rate",
 "match_criteria": {
 "procedure_code": {"$regex": "^99[0-9]{3}$"}
 },
 "action_type": "accept",
 "payment_percentage": 80.00
}

// Deny for non-covered diagnosis
{
 "rule_name": "Non-covered Diagnosis",
 "match_criteria": {
 "primary_diagnosis": {"$startsWith": "Z"}
 },
 "action_type": "deny",
 "reason_code": "50",
 "denial_reason": "Non-covered diagnosis"
}

## Pre-built Test Cases

### Category: Acceptance

| Code | Name | Description |
| --- | --- | --- |
| TC_ACCEPT_001 | Basic E/M Accept | Simple office visit, full payment |
| TC_ACCEPT_002 | Multiple Lines | Claim with 3 procedures, all accepted |
| TC_ACCEPT_003 | Modifier Accept | Claim with modifiers 25 and 59 |

### Category: Denials

| Code | Name | Description |
| --- | --- | --- |
| TC_DENY_001 | No Prior Auth | High-cost procedure without auth |
| TC_DENY_002 | Non-covered Dx | Z-code primary diagnosis |
| TC_DENY_003 | Timely Filing | Claim >90 days old |
| TC_DENY_004 | Duplicate | Exact duplicate submission |

### Category: Partial Payment

| Code | Name | Description |
| --- | --- | --- |
| TC_PARTIAL_001 | Fee Schedule | Paid at fee schedule rate |
| TC_PARTIAL_002 | Units Reduced | Units paid < units billed |
| TC_PARTIAL_003 | CO-45 | Charge exceeds fee schedule |

### Category: Rejections

| Code | Name | Description |
| --- | --- | --- |
| TC_REJECT_001 | Invalid NPI | Invalid provider NPI |
| TC_REJECT_002 | Missing Patient | No patient ID |
| TC_REJECT_003 | Invalid DOS | Future date of service |

## Implementation Phases

### Phase M1: Core Infrastructure - COMPLETE

1. ~~Create database tables (DDL)~~ - Schema deployed (13_mock_services.sql)
2. ~~Create basic mock payer CRUD API~~ - API endpoints active
3. ~~Create basic rule CRUD API~~ - API endpoints active
4. ~~Implement simple rule matching engine~~ - Engine operational

### Phase M2: Submission Processing - COMPLETE

1. ~~Create mock submission endpoint~~ - /api/mock/submit active
2. ~~Implement rule evaluation logic~~ - Priority-based matching
3. ~~Generate 999 acknowledgment response~~ - Templates deployed
4. ~~Store submission history~~ - Full audit trail

### Phase M3: Adjudication & Response - COMPLETE

1. ~~Implement payment calculation~~ - Percentage and fixed amount support
2. ~~Generate 835-style response data~~ - JSON responses
3. ~~Create payment records~~ - Auto-posting enabled
4. ~~Link to remittance batches~~ - Batch tracking active

### Phase M4: Test Cases - COMPLETE

1. ~~Create test case CRUD API~~ - Full CRUD operational
2. ~~Implement test case runner~~ - Suite execution support
3. ~~Add result comparison logic~~ - Pass/fail validation
4. ~~Create pre-built test cases~~ - 54 test cases deployed

### Phase M5: UI Integration - COMPLETE

1. ~~Mock payer configuration page~~ - Full management UI
2. ~~Rule builder interface~~ - JSON criteria builder
3. ~~Test case management~~ - Suite and individual execution
4. ~~Submission viewer/debugger~~ - Full audit visibility

## Success Criteria

1. Submit claim to mock clearinghouse and receive acknowledgment
2. Configure rules to accept/deny specific claim patterns
3. Auto-generate payment records from mock adjudication
4. Run test cases and verify expected outcomes
5. Debug claim processing with full audit trail
6. No external clearinghouse connection required for testing

## Configuration Examples

### Setup Mock Payer

```json
{
 "payerCode": "MOCK_BCBS",
 "payerName": "Mock Blue Cross Blue Shield",
 "defaultAcceptRate": 95.00,
 "defaultPaymentRate": 85.00,
 "defaultProcessingDays": 14,
 "useFeeSchedule": true,
 "feeScheduleDiscount": 15.00
}

### Setup Denial Rule

```json
{
 "ruleName": "Deny Non-covered Service",
 "matchCriteria": {
 "procedure_code": {"$in": ["S0000", "S0001", "S0002"]}
 },
 "actionType": "deny",
 "reasonCode": "96",
 "remarkCode": "N130",
 "denialReason": "Non-covered charge"
}

### Setup Test Case

```json
{
 "testCaseCode": "TC_ACCEPT_BASIC",
 "testCaseName": "Basic Office Visit Acceptance",
 "category": "acceptance",
 "claimTemplate": {
 "claimType": "professional",
 "placeOfService": "11",
 "procedures": [
 {"code": "99213", "charge": 150.00, "units": 1}
 ],
 "diagnoses": ["J06.9"]
 },
 "expectedStatus": "accepted",
 "expectedPayment": 127.50
}

---

## Review Epilog -- 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as reference (design + schema spec for the mock clearinghouse / staging-vs-mock testing environments). Verified the mock-services schema against jac2024/app/com/claimsprocessing/ddl/schema/13_mock_services.sql: the five mock_* tables (mock_payers, mock_rules, mock_test_cases, mock_submissions, mock_response_templates) plus carc_codes / rarc_codes all exist as described, and the staging_* tables exist in ddl/staging.sql + ddl/staging_expansion.sql. Schema content is current.
- Refreshed the stale Review/Last-updated header (was 2026-06-05) to 2026-06-23 and added a top note clarifying that the live HTTP surface is served under /api/mock-services/* (util/MockServicesRoutes.script), not the design-era /api/mock/* paths documented in the API Endpoints section, and that no standalone mock.html page ships today (the mock UI is driven by ui/public/mock.js; staging.html does ship).
- Flag for founder: this remains a design/plan doc. The "Phase M1-M5 COMPLETE" claims and the detailed /api/mock/* CRUD endpoint list do not all correspond to live routes (live mock routing is the narrower /api/mock-services/transactions[/{id}][/respond] surface). Left the design body intact per surgical-edit policy; consider a future pass to reconcile the endpoint catalog and phase-status table with the shipped MockServicesRoutes surface.
- Note: lines ~65-124 contain pre-existing corrupted box-drawing ASCII art (relationship/architecture diagrams). Left as-is to avoid a non-surgical rewrite; a future cleanup could re-render these diagrams.
