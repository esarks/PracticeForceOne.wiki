# Commercial PracticeForceOne Database Schema Guide

Review date: 2026-06-05
Last updated: 2026-06-05

## Table of Contents

1. [Overview](#overview)
2. [Core Entity Model](#core-entity-model)
3. [EDI X12 Data Mapping](#edi-x12-data-mapping)
4. [HL7 FHIR Resources](#hl7-fhir-resources)
5. [Database Schema Design](#database-schema-design)
6. [Revenue Cycle Integration](#revenue-cycle-integration)
7. [Data Quality & Validation](#data-quality--validation)
8. [Implementation Recommendations](#implementation-recommendations)


## Overview

Modern healthcare claims processing systems must support multiple data exchange standards while maintaining a normalized, scalable database architecture. This document provides guidance on designing database schemas that accommodate:

- **EDI X12 transactions** (837P/I/D, 835, 270/271, 276/277)
- **HL7 v2.x messages** (ADT, DFT, ORM, ORU)
- **HL7 FHIR R4 resources** (Claim, ClaimResponse, ExplanationOfBenefit)
- **Multi-tenant/multi-practice architectures**
- **Real-time adjudication and payment posting**

Current deployed subset: the production schema now includes PA SLA/appeal fields on `authorizations`, payment allowed-amount fields used by Charge Optimization, payer contract/fee-schedule tables, AI feature/persistence tables, and org-scoped `app_settings` for the Testing Date override. FHIR support is currently the CMS-0057-F subset rather than the full generic facade: PAS Claim `$submit`/`$inquire`, Patient, Coverage, ClaimResponse, and public PA metrics.

### Industry Standards Compliance

| Standard | Purpose | Regulatory Mandate |
| --- | --- | --- |
| ANSI X12 5010 | EDI claims/payments | HIPAA |
| HL7 FHIR R4 | API data exchange | CMS Interoperability Rule |
| ICD-10-CM/PCS | Diagnosis codes | HIPAA |
| CPT/HCPCS | Procedure codes | CMS |
| NPI | Provider identification | HIPAA |


## Core Entity Model

### Entity Relationship Overview

 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " ORGANIZATIONAL HIERARCHY "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " "
 " " " " " " " " " " " " " " " " 1:N " " " " " " " " " " " " " " " N:M " " " " " " " " " " " " " " " "
 " " Organization " " " " " " " " " " " " " " - " Practice " - " " " " " " " " " " " " - " User " "
 " " (Tenant) " " (Facility) " " (Staff) " "
 " "" " " " " " " " " " " " " " " "" " " " " " " " " " " " " " " "" " " " " " " " " " " " " " " "
 " " "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " " " "
 " - - - "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " Provider " " Patient " " PracticePayer " "
 " "" " " " " " " " " " " " "" " " " " " " " " " " " "" " " " " " " " " " " " " " " " "
 " " " " "
 "" " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " CLINICAL/BILLING DOMAIN " "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " " " "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " " " " "
 " - - - - "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " Encounter " " Insurance " "
 " " (Visit/Case) " " (Coverage) " "
 " "" " " " " " " " " " " " " " " " " "" " " " " " " " " " " " " " " " " " "
 " " "
 " - "
 " " " " " " " " " " " " " " " " " " 1:N " " " " " " " " " " " " " " " " " "
 " " Claim " " " " " " " " " " " " " " - " ClaimLine " "
 " " (Header) " " (Service) " "
 " "" " " " " " " " " " " " " " " " " "" " " " " " " " " " " " " " " " " "
 " " "
 " " " " " " " " " " " " " " " " " " " " " " " " "
 " " " " "
 " - - - "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " Diagnosis " " Payment " " Denial " "
 " " (DX) " " (ERA) " " (Appeal) " "
 " "" " " " " " " " " " " " "" " " " " " " " " " " "" " " " " " " " " " " " "
 " "
 "" " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "

### Core Entities

| Entity | Description | Key Identifiers |
| --- | --- | --- |
| **Organization** | Top-level tenant (billing service, CBO) | org_id, tax_id |
| **Practice** | Healthcare facility/clinic | practice_id, NPI, tax_id |
| **User** | System user with role-based access | user_id, email, practice_ids[] |
| **Provider** | Rendering/billing provider | provider_id, NPI |
| **Patient** | Patient demographics | patient_id, MRN |
| **Insurance** | Patient coverage information | insurance_id, policy_number |
| **Payer** | Insurance company/plan | payer_id, payer_edi_id |
| **Claim** | Claim header | claim_id, claim_number |
| **ClaimLine** | Service line detail | line_id, line_number |
| **Payment** | ERA/835 payment record | payment_id, check_number |
| **Denial** | Denied claim tracking | denial_id, denial_code |


## EDI X12 Data Mapping

### 837P Professional Claim Mapping

The 837P transaction maps to database entities as follows:

#### Envelope & Control Segments

| Segment | Element | Database Field | Table |
| --- | --- | --- | --- |
| ISA01 | Authorization Info Qualifier | edi_auth_qualifier | edi_interchange |
| ISA05 | Interchange ID Qualifier (Sender) | sender_id_qualifier | edi_interchange |
| ISA06 | Interchange Sender ID | sender_id | edi_interchange |
| ISA07 | Interchange ID Qualifier (Receiver) | receiver_id_qualifier | edi_interchange |
| ISA08 | Interchange Receiver ID | receiver_id | edi_interchange |
| ISA09 | Interchange Date | interchange_date | edi_interchange |
| ISA13 | Interchange Control Number | interchange_control_number | edi_interchange |
| GS01 | Functional ID Code | functional_id | edi_functional_group |
| GS02 | Application Sender Code | app_sender_code | edi_functional_group |
| GS06 | Group Control Number | group_control_number | edi_functional_group |
| ST02 | Transaction Set Control Number | transaction_control_number | edi_transaction |

#### Loop 2010AA - Billing Provider

| Segment | Element | Database Field | Table |
| --- | --- | --- | --- |
| NM103 | Billing Provider Last/Org Name | name | practices |
| NM109 | Billing Provider NPI | npi | practices |
| N301 | Address Line 1 | address_line1 | practices |
| N302 | Address Line 2 | address_line2 | practices |
| N401 | City | city | practices |
| N402 | State | state | practices |
| N403 | ZIP Code | zip_code | practices |
| REF02 (EI) | Tax ID | tax_id | practices |

#### Loop 2010BA - Subscriber

| Segment | Element | Database Field | Table |
| --- | --- | --- | --- |
| NM103 | Subscriber Last Name | last_name | patients |
| NM104 | Subscriber First Name | first_name | patients |
| NM105 | Subscriber Middle Name | middle_name | patients |
| NM109 | Subscriber ID | subscriber_id | patient_insurances |
| N301 | Address Line 1 | address_line1 | patients |
| N401 | City | city | patients |
| N402 | State | state | patients |
| N403 | ZIP | zip_code | patients |
| DMG02 | Date of Birth | date_of_birth | patients |
| DMG03 | Gender | gender | patients |
| SBR01 | Payer Responsibility | payer_sequence | patient_insurances |
| SBR03 | Group Number | group_number | patient_insurances |
| SBR09 | Claim Filing Indicator | claim_filing_code | patient_insurances |

#### Loop 2010BB - Payer

| Segment | Element | Database Field | Table |
| --- | --- | --- | --- |
| NM103 | Payer Name | name | payers_master |
| NM109 | Payer ID | payer_id | payers_master |
| N301 | Payer Address | claims_address | payers_master |
| N401 | City | (parsed from claims_address) | payers_master |
| REF02 (2U) | Payer Secondary ID | edi_payer_id | practice_payers |

#### Loop 2300 - Claim Information

| Segment | Element | Database Field | Table |
| --- | --- | --- | --- |
| CLM01 | Claim Submitter ID | claim_number | claims |
| CLM02 | Total Claim Charge | total_charge | claims |
| CLM05-1 | Place of Service | place_of_service | claims |
| CLM05-3 | Claim Frequency Code | frequency_code | claims |
| CLM06 | Provider Signature | provider_signature | claims |
| CLM07 | Assignment of Benefits | assignment_of_benefits | claims |
| CLM08 | Benefits Assignment Certification | benefit_assignment | claims |
| CLM09 | Release of Information | release_of_info | claims |
| DTP03 (472) | Service Date | service_date_from | claims |
| DTP03 (431) | Onset Date | onset_date | claims |
| REF02 (D9) | Claim ID | claim_id | claims |
| REF02 (EA) | Medical Record Number | mrn | patients |
| HI01-2 | Principal Diagnosis (ICD-10) | diagnosis_code_1 | claim_diagnoses |
| HI02-2 | Diagnosis 2 | diagnosis_code_2 | claim_diagnoses |
| HI03-2..HI12-2 | Additional Diagnoses | diagnosis_code_n | claim_diagnoses |

#### Loop 2310B - Rendering Provider

| Segment | Element | Database Field | Table |
| --- | --- | --- | --- |
| NM103 | Rendering Provider Last Name | last_name | providers |
| NM104 | Rendering Provider First Name | first_name | providers |
| NM109 | Rendering Provider NPI | npi | providers |
| PRV03 | Provider Taxonomy Code | taxonomy_code | providers |
| REF02 (0B) | State License Number | state_license | providers |

#### Loop 2400 - Service Line

| Segment | Element | Database Field | Table |
| --- | --- | --- | --- |
| LX01 | Line Number | line_number | claim_lines |
| SV101-2 | CPT/HCPCS Code | procedure_code | claim_lines |
| SV101-3 | Modifier 1 | modifier_1 | claim_lines |
| SV101-4 | Modifier 2 | modifier_2 | claim_lines |
| SV101-5 | Modifier 3 | modifier_3 | claim_lines |
| SV101-6 | Modifier 4 | modifier_4 | claim_lines |
| SV101-7 | Description | description | claim_lines |
| SV102 | Line Charge Amount | charge_amount | claim_lines |
| SV103 | Unit of Measure | unit_type | claim_lines |
| SV104 | Units | units | claim_lines |
| SV107-1 | Diagnosis Pointer 1 | diagnosis_pointer_1 | claim_lines |
| DTP03 (472) | Service Date | service_date_from | claim_lines |
| REF02 (6R) | Line Item Control Number | line_control_number | claim_lines |


### 835 Electronic Remittance Advice Mapping

#### Header Level

| Segment | Element | Database Field | Table |
| --- | --- | --- | --- |
| BPR01 | Transaction Handling Code | transaction_type | remittance_batches |
| BPR02 | Monetary Amount | total_paid | remittance_batches |
| BPR03 | Credit/Debit Flag | credit_debit | remittance_batches |
| BPR04 | Payment Method | payment_method | remittance_batches |
| BPR16 | Check/EFT Date | payment_date | remittance_batches |
| TRN02 | Check/EFT Trace Number | check_number | remittance_batches |
| DTM02 (405) | Production Date | production_date | remittance_batches |

#### Loop 2100 - Claim Payment Information

| Segment | Element | Database Field | Table |
| --- | --- | --- | --- |
| CLP01 | Claim Submitter ID | claim_number | claim_payments |
| CLP02 | Claim Status Code | claim_status | claim_payments |
| CLP03 | Total Claim Charge | billed_amount | claim_payments |
| CLP04 | Total Claim Payment | paid_amount | claim_payments |
| CLP05 | Patient Responsibility | patient_responsibility | claim_payments |
| CLP06 | Claim Filing Indicator | filing_indicator | claim_payments |
| CLP07 | Payer Claim Control Number | payer_claim_id | claim_payments |
| CAS01 | Adjustment Group Code | adjustment_group | claim_adjustments |
| CAS02 | Adjustment Reason Code | reason_code | claim_adjustments |
| CAS03 | Adjustment Amount | adjustment_amount | claim_adjustments |
| NM109 (QC) | Patient ID | patient_id | claim_payments |
| DTM02 (232) | Claim Statement From | statement_from | claim_payments |
| DTM02 (233) | Claim Statement To | statement_to | claim_payments |

#### Loop 2110 - Service Payment Information

| Segment | Element | Database Field | Table |
| --- | --- | --- | --- |
| SVC01-2 | Procedure Code | procedure_code | line_payments |
| SVC02 | Line Charge Amount | billed_amount | line_payments |
| SVC03 | Line Payment Amount | paid_amount | line_payments |
| SVC04 | Revenue Code | revenue_code | line_payments |
| SVC05 | Units Paid | units_paid | line_payments |
| SVC06-2 | Adjudicated Procedure Code | adjudicated_code | line_payments |
| DTM02 (472) | Service Date | service_date | line_payments |
| CAS01 | Adjustment Group | adjustment_group | line_adjustments |
| CAS02 | Reason Code | reason_code | line_adjustments |
| CAS03 | Adjustment Amount | amount | line_adjustments |
| REF02 (6R) | Line Item Control Number | line_control_number | line_payments |
| AMT02 (B6) | Allowed Amount | allowed_amount | line_payments |
| AMT02 (KH) | Deductible Amount | deductible | line_payments |
| AMT02 (T) | Tax Amount | tax_amount | line_payments |
| LQ02 | Remark Code | remark_code | line_remarks |

#### Adjustment Codes

| Group Code | Name | Description | Write-off Type |
| --- | --- | --- | --- |
| CO | Contractual Obligation | Provider contractual adjustment | Yes |
| PR | Patient Responsibility | Patient owes | No |
| OA | Other Adjustment | Other payer adjustments | Depends |
| PI | Payer Initiated | Payer-initiated reduction | Yes |
| CR | Correction/Reversal | Prior payment correction | No |

#### Provider Level Adjustments (PLB)

| Segment | Element | Database Field | Table |
| --- | --- | --- | --- |
| PLB01 | Provider ID | provider_npi | provider_adjustments |
| PLB02 | Fiscal Period Date | fiscal_date | provider_adjustments |
| PLB03-1 | Adjustment Reason | adjustment_reason | provider_adjustments |
| PLB03-2 | Reference ID | reference_id | provider_adjustments |
| PLB04 | Adjustment Amount | amount | provider_adjustments |


### 270/271 Eligibility Mapping

#### 270 Request Elements

| Segment | Element | Database Field | Table |
| --- | --- | --- | --- |
| NM109 (PR) | Payer ID | payer_id | eligibility_requests |
| NM109 (1P) | Provider NPI | provider_npi | eligibility_requests |
| NM103 (IL) | Subscriber Last Name | subscriber_last_name | eligibility_requests |
| NM104 (IL) | Subscriber First Name | subscriber_first_name | eligibility_requests |
| NM109 (IL) | Subscriber ID | subscriber_id | eligibility_requests |
| DMG02 | Subscriber DOB | date_of_birth | eligibility_requests |
| DTP03 | Eligibility Date | eligibility_date | eligibility_requests |
| EQ01 | Service Type Code | service_type | eligibility_requests |

#### 271 Response Elements

| Segment | Element | Database Field | Table |
| --- | --- | --- | --- |
| EB01 | Eligibility/Benefit Info | eligibility_status | eligibility_responses |
| EB02 | Coverage Level | coverage_level | eligibility_responses |
| EB03 | Service Type | service_type | eligibility_responses |
| EB04 | Insurance Type | insurance_type | eligibility_responses |
| EB05 | Plan Coverage Description | plan_description | eligibility_responses |
| EB06 | Time Period Qualifier | period_qualifier | eligibility_responses |
| EB07 | Benefit Amount | benefit_amount | eligibility_responses |
| EB08 | Benefit Percent | benefit_percent | eligibility_responses |
| DTP03 (346) | Plan Begin Date | plan_begin_date | eligibility_responses |
| DTP03 (347) | Plan End Date | plan_end_date | eligibility_responses |
| MSG01 | Free-form Message | message_text | eligibility_responses |


## HL7 FHIR Resources

### FHIR R4 Claim Resource Mapping

| FHIR Element | Database Field | Table |
| --- | --- | --- |
| Claim.identifier | claim_number | claims |
| Claim.status | status | claims |
| Claim.type.coding.code | claim_type | claims |
| Claim.use | claim_use | claims |
| Claim.patient.reference | patient_id | claims |
| Claim.billablePeriod.start | service_date_from | claims |
| Claim.billablePeriod.end | service_date_to | claims |
| Claim.created | created_at | claims |
| Claim.provider.reference | billing_provider_id | claims |
| Claim.priority.coding.code | priority | claims |
| Claim.insurance[].coverage | insurance_id | claim_insurances |
| Claim.diagnosis[].diagnosisCodeableConcept | diagnosis_code | claim_diagnoses |
| Claim.diagnosis[].sequence | sequence | claim_diagnoses |
| Claim.item[].sequence | line_number | claim_lines |
| Claim.item[].productOrService.coding.code | procedure_code | claim_lines |
| Claim.item[].servicedDate | service_date_from | claim_lines |
| Claim.item[].quantity.value | units | claim_lines |
| Claim.item[].unitPrice.value | charge_amount | claim_lines |
| Claim.item[].net.value | total_charge | claim_lines |
| Claim.total.value | total_charge | claims |

### FHIR ExplanationOfBenefit (EOB) Mapping

The EOB resource corresponds to the 835 remittance:

| FHIR Element | Database Field | Table |
| --- | --- | --- |
| EOB.identifier | payment_id | claim_payments |
| EOB.status | status | claim_payments |
| EOB.type.coding.code | claim_type | claim_payments |
| EOB.patient.reference | patient_id | claim_payments |
| EOB.created | created_at | claim_payments |
| EOB.insurer.reference | payer_id | claim_payments |
| EOB.provider.reference | provider_id | claim_payments |
| EOB.claim.reference | claim_id | claim_payments |
| EOB.outcome | outcome | claim_payments |
| EOB.payment.amount.value | paid_amount | claim_payments |
| EOB.payment.date | payment_date | claim_payments |
| EOB.item[].adjudication[].category | adjustment_group | line_adjustments |
| EOB.item[].adjudication[].reason | reason_code | line_adjustments |
| EOB.item[].adjudication[].amount | amount | line_adjustments |
| EOB.total[].category | category | claim_payments |
| EOB.total[].amount.value | amount | claim_payments |

### FHIR Coverage Resource Mapping

| FHIR Element | Database Field | Table |
| --- | --- | --- |
| Coverage.identifier | policy_number | patient_insurances |
| Coverage.status | status | patient_insurances |
| Coverage.type.coding.code | coverage_type | patient_insurances |
| Coverage.subscriber.reference | subscriber_id | patient_insurances |
| Coverage.beneficiary.reference | patient_id | patient_insurances |
| Coverage.relationship.coding.code | relationship | patient_insurances |
| Coverage.period.start | effective_date | patient_insurances |
| Coverage.period.end | termination_date | patient_insurances |
| Coverage.payor[].reference | payer_id | patient_insurances |
| Coverage.class[].type (group) | group_number | patient_insurances |
| Coverage.class[].value (plan) | plan_code | patient_insurances |
| Coverage.order | payer_sequence | patient_insurances |


## Database Schema Design

### Complete Table Definitions

#### Organizations Table

```sql
CREATE TABLE organizations (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 name VARCHAR(255) NOT NULL,
 tax_id VARCHAR(10),
 npi VARCHAR(10),
 address_line1 VARCHAR(255),
 address_line2 VARCHAR(255),
 city VARCHAR(100),
 state CHAR(2),
 zip_code VARCHAR(10),
 phone VARCHAR(20),
 email VARCHAR(255),
 website VARCHAR(255),
 settings JSONB DEFAULT '{}',
 is_active BOOLEAN DEFAULT true,
 created_at TIMESTAMPTZ DEFAULT NOW(),
 updated_at TIMESTAMPTZ DEFAULT NOW()
);

#### Practices Table

```sql
CREATE TABLE practices (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 org_id UUID NOT NULL REFERENCES organizations(id),
 name VARCHAR(255) NOT NULL,
 npi VARCHAR(10) NOT NULL,
 tax_id VARCHAR(10),
 taxonomy_code VARCHAR(10),
 address_line1 VARCHAR(255),
 address_line2 VARCHAR(255),
 city VARCHAR(100),
 state CHAR(2),
 zip_code VARCHAR(10),
 phone VARCHAR(20),
 fax VARCHAR(20),
 email VARCHAR(255),
 contact_name VARCHAR(255),
 edi_submitter_id VARCHAR(50),
 edi_receiver_id VARCHAR(50),
 clearinghouse_id VARCHAR(50),
 settings JSONB DEFAULT '{}',
 is_active BOOLEAN DEFAULT true,
 created_at TIMESTAMPTZ DEFAULT NOW(),
 updated_at TIMESTAMPTZ DEFAULT NOW(),
 created_by UUID,
 updated_by UUID
);

CREATE INDEX idx_practices_org ON practices(org_id);
CREATE INDEX idx_practices_npi ON practices(npi);

#### Users Table

```sql
CREATE TABLE users (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 org_id UUID NOT NULL REFERENCES organizations(id),
 practice_ids UUID[] DEFAULT '{}',
 email VARCHAR(255) NOT NULL UNIQUE,
 password_hash VARCHAR(255) NOT NULL,
 first_name VARCHAR(100),
 last_name VARCHAR(100),
 role VARCHAR(50) NOT NULL DEFAULT 'user',
 phone VARCHAR(20),
 is_active BOOLEAN DEFAULT true,
 email_verified BOOLEAN DEFAULT false,
 last_login TIMESTAMPTZ,
 failed_login_attempts INTEGER DEFAULT 0,
 locked_until TIMESTAMPTZ,
 created_at TIMESTAMPTZ DEFAULT NOW(),
 updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_users_org ON users(org_id);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_practice_ids ON users USING GIN(practice_ids);

#### Providers Table

```sql
CREATE TABLE providers (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 practice_id UUID NOT NULL REFERENCES practices(id),
 npi VARCHAR(10) NOT NULL,
 tax_id VARCHAR(10),
 first_name VARCHAR(100),
 last_name VARCHAR(100) NOT NULL,
 middle_name VARCHAR(100),
 suffix VARCHAR(20),
 credentials VARCHAR(50),
 specialty VARCHAR(100),
 taxonomy_code VARCHAR(10),
 state_license VARCHAR(50),
 dea_number VARCHAR(20),
 upin VARCHAR(20),
 email VARCHAR(255),
 phone VARCHAR(20),
 provider_type VARCHAR(50),
 is_rendering BOOLEAN DEFAULT true,
 is_billing BOOLEAN DEFAULT false,
 is_referring BOOLEAN DEFAULT false,
 is_active BOOLEAN DEFAULT true,
 created_at TIMESTAMPTZ DEFAULT NOW(),
 updated_at TIMESTAMPTZ DEFAULT NOW(),
 created_by UUID,
 updated_by UUID
);

CREATE INDEX idx_providers_practice ON providers(practice_id);
CREATE INDEX idx_providers_npi ON providers(npi);
CREATE INDEX idx_providers_name ON providers(last_name, first_name);

#### Patients Table

```sql
CREATE TABLE patients (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 practice_id UUID NOT NULL REFERENCES practices(id),
 mrn VARCHAR(50),
 first_name VARCHAR(100) NOT NULL,
 last_name VARCHAR(100) NOT NULL,
 middle_name VARCHAR(100),
 suffix VARCHAR(20),
 date_of_birth DATE NOT NULL,
 gender CHAR(1),
 ssn_last4 CHAR(4),
 address_line1 VARCHAR(255),
 address_line2 VARCHAR(255),
 city VARCHAR(100),
 state CHAR(2),
 zip_code VARCHAR(10),
 phone_home VARCHAR(20),
 phone_cell VARCHAR(20),
 phone_work VARCHAR(20),
 email VARCHAR(255),
 preferred_language VARCHAR(50),
 marital_status CHAR(1),
 race VARCHAR(50),
 ethnicity VARCHAR(50),
 emergency_contact_name VARCHAR(255),
 emergency_contact_phone VARCHAR(20),
 emergency_contact_relationship VARCHAR(50),
 guarantor_id UUID,
 is_active BOOLEAN DEFAULT true,
 created_at TIMESTAMPTZ DEFAULT NOW(),
 updated_at TIMESTAMPTZ DEFAULT NOW(),
 created_by UUID,
 updated_by UUID
);

CREATE INDEX idx_patients_practice ON patients(practice_id);
CREATE INDEX idx_patients_name ON patients(last_name, first_name);
CREATE INDEX idx_patients_dob ON patients(date_of_birth);
CREATE INDEX idx_patients_mrn ON patients(practice_id, mrn);

#### Patient Insurances Table

```sql
CREATE TABLE patient_insurances (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 patient_id UUID NOT NULL REFERENCES patients(id),
 payer_master_id UUID REFERENCES payers_master(id),
 payer_sequence INTEGER NOT NULL DEFAULT 1,
 policy_number VARCHAR(50) NOT NULL,
 group_number VARCHAR(50),
 group_name VARCHAR(255),
 plan_name VARCHAR(255),
 plan_type VARCHAR(50),
 coverage_type VARCHAR(50),
 subscriber_id VARCHAR(50),
 subscriber_first_name VARCHAR(100),
 subscriber_last_name VARCHAR(100),
 subscriber_dob DATE,
 subscriber_gender CHAR(1),
 subscriber_relationship VARCHAR(20),
 subscriber_address_line1 VARCHAR(255),
 subscriber_city VARCHAR(100),
 subscriber_state CHAR(2),
 subscriber_zip VARCHAR(10),
 employer_name VARCHAR(255),
 effective_date DATE,
 termination_date DATE,
 copay_amount DECIMAL(10,2),
 deductible_amount DECIMAL(10,2),
 coinsurance_percent DECIMAL(5,2),
 authorization_required BOOLEAN DEFAULT false,
 is_active BOOLEAN DEFAULT true,
 created_at TIMESTAMPTZ DEFAULT NOW(),
 updated_at TIMESTAMPTZ DEFAULT NOW(),
 created_by UUID,
 updated_by UUID
);

CREATE INDEX idx_patient_insurances_patient ON patient_insurances(patient_id);
CREATE INDEX idx_patient_insurances_payer ON patient_insurances(payer_master_id);
CREATE INDEX idx_patient_insurances_policy ON patient_insurances(policy_number);

#### Payers Master Table

```sql
CREATE TABLE payers_master (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 payer_id VARCHAR(20) NOT NULL UNIQUE,
 name VARCHAR(255) NOT NULL,
 payer_type VARCHAR(50) NOT NULL,
 edi_payer_id VARCHAR(50),
 edi_receiver_id VARCHAR(50),
 edi_qualifier VARCHAR(10),
 availity_id VARCHAR(50),
 change_hc_id VARCHAR(50),
 phone VARCHAR(20),
 fax VARCHAR(20),
 website VARCHAR(255),
 claims_address TEXT,
 appeals_address TEXT,
 accepts_electronic BOOLEAN DEFAULT true,
 timely_filing_days INTEGER DEFAULT 90,
 is_active BOOLEAN DEFAULT true,
 created_at TIMESTAMPTZ DEFAULT NOW(),
 updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_payers_master_payer_id ON payers_master(payer_id);
CREATE INDEX idx_payers_master_name ON payers_master(name);
CREATE INDEX idx_payers_master_type ON payers_master(payer_type);

#### Practice Payers Table

```sql
CREATE TABLE practice_payers (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 practice_id UUID NOT NULL REFERENCES practices(id),
 payer_master_id UUID NOT NULL REFERENCES payers_master(id),
 provider_id VARCHAR(50),
 group_number VARCHAR(50),
 enrollment_status VARCHAR(50) DEFAULT 'pending',
 enrollment_date DATE,
 effective_date DATE,
 termination_date DATE,
 timely_filing_days INTEGER,
 requires_auth BOOLEAN DEFAULT false,
 accepts_assignment BOOLEAN DEFAULT true,
 edi_payer_id VARCHAR(50),
 edi_receiver_id VARCHAR(50),
 edi_submitter_id VARCHAR(50),
 fee_schedule_id UUID,
 contract_rate_percent DECIMAL(5,2),
 claim_rules JSONB DEFAULT '{}',
 settings JSONB DEFAULT '{}',
 is_active BOOLEAN DEFAULT true,
 created_at TIMESTAMPTZ DEFAULT NOW(),
 updated_at TIMESTAMPTZ DEFAULT NOW(),
 created_by UUID,
 updated_by UUID,
 UNIQUE(practice_id, payer_master_id)
);

CREATE INDEX idx_practice_payers_practice ON practice_payers(practice_id);
CREATE INDEX idx_practice_payers_payer ON practice_payers(payer_master_id);

#### Claims Table

```sql
CREATE TABLE claims (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 practice_id UUID NOT NULL REFERENCES practices(id),
 patient_id UUID NOT NULL REFERENCES patients(id),
 patient_insurance_id UUID REFERENCES patient_insurances(id),
 claim_number VARCHAR(50) NOT NULL,
 original_claim_id UUID REFERENCES claims(id),
 claim_type VARCHAR(20) DEFAULT 'professional',
 claim_frequency VARCHAR(2) DEFAULT '1',
 status VARCHAR(50) DEFAULT 'draft',
 billing_provider_id UUID REFERENCES providers(id),
 rendering_provider_id UUID REFERENCES providers(id),
 referring_provider_id UUID,
 supervising_provider_id UUID,
 facility_id UUID,
 place_of_service VARCHAR(2) DEFAULT '11',
 service_date_from DATE NOT NULL,
 service_date_to DATE,
 admission_date DATE,
 discharge_date DATE,
 onset_date DATE,
 last_menstrual_date DATE,
 authorization_number VARCHAR(50),
 referral_number VARCHAR(50),
 prior_auth_number VARCHAR(50),
 total_charge DECIMAL(12,2) DEFAULT 0,
 total_paid DECIMAL(12,2) DEFAULT 0,
 total_adjusted DECIMAL(12,2) DEFAULT 0,
 patient_paid DECIMAL(12,2) DEFAULT 0,
 balance DECIMAL(12,2) DEFAULT 0,
 assignment_of_benefits BOOLEAN DEFAULT true,
 release_of_info BOOLEAN DEFAULT true,
 accept_assignment BOOLEAN DEFAULT true,
 patient_signature_date DATE,
 provider_signature_date DATE,
 diagnosis_codes TEXT[],
 external_claim_id VARCHAR(100),
 payer_claim_id VARCHAR(100),
 clearinghouse_claim_id VARCHAR(100),
 submitted_at TIMESTAMPTZ,
 accepted_at TIMESTAMPTZ,
 adjudicated_at TIMESTAMPTZ,
 paid_at TIMESTAMPTZ,
 denied_at TIMESTAMPTZ,
 submission_count INTEGER DEFAULT 0,
 last_submission_date DATE,
 last_status_check DATE,
 notes TEXT,
 is_active BOOLEAN DEFAULT true,
 created_at TIMESTAMPTZ DEFAULT NOW(),
 updated_at TIMESTAMPTZ DEFAULT NOW(),
 created_by UUID,
 updated_by UUID,
 UNIQUE(practice_id, claim_number)
);

CREATE INDEX idx_claims_practice ON claims(practice_id);
CREATE INDEX idx_claims_patient ON claims(patient_id);
CREATE INDEX idx_claims_status ON claims(status);
CREATE INDEX idx_claims_date ON claims(service_date_from);
CREATE INDEX idx_claims_number ON claims(claim_number);
CREATE INDEX idx_claims_payer_id ON claims(payer_claim_id);

#### Claim Diagnoses Table

```sql
CREATE TABLE claim_diagnoses (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 claim_id UUID NOT NULL REFERENCES claims(id) ON DELETE CASCADE,
 sequence INTEGER NOT NULL,
 diagnosis_code VARCHAR(10) NOT NULL,
 diagnosis_type VARCHAR(10) DEFAULT 'ABK',
 present_on_admission CHAR(1),
 is_primary BOOLEAN DEFAULT false,
 created_at TIMESTAMPTZ DEFAULT NOW(),
 UNIQUE(claim_id, sequence)
);

CREATE INDEX idx_claim_diagnoses_claim ON claim_diagnoses(claim_id);
CREATE INDEX idx_claim_diagnoses_code ON claim_diagnoses(diagnosis_code);

#### Claim Lines Table

```sql
CREATE TABLE claim_lines (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 claim_id UUID NOT NULL REFERENCES claims(id) ON DELETE CASCADE,
 line_number INTEGER NOT NULL,
 procedure_code VARCHAR(10) NOT NULL,
 modifier_1 VARCHAR(2),
 modifier_2 VARCHAR(2),
 modifier_3 VARCHAR(2),
 modifier_4 VARCHAR(2),
 revenue_code VARCHAR(4),
 description VARCHAR(255),
 service_date_from DATE NOT NULL,
 service_date_to DATE,
 place_of_service VARCHAR(2),
 units DECIMAL(10,3) NOT NULL DEFAULT 1,
 unit_type VARCHAR(2) DEFAULT 'UN',
 charge_amount DECIMAL(12,2) NOT NULL,
 allowed_amount DECIMAL(12,2),
 paid_amount DECIMAL(12,2) DEFAULT 0,
 adjusted_amount DECIMAL(12,2) DEFAULT 0,
 patient_responsibility DECIMAL(12,2) DEFAULT 0,
 balance DECIMAL(12,2),
 diagnosis_pointers INTEGER[] DEFAULT '{1}',
 rendering_provider_id UUID,
 referring_provider_id UUID,
 purchased_service_provider_id UUID,
 ndc_code VARCHAR(20),
 ndc_units DECIMAL(10,3),
 ndc_unit_type VARCHAR(2),
 authorization_number VARCHAR(50),
 line_control_number VARCHAR(50),
 status VARCHAR(50) DEFAULT 'pending',
 adjudication_date DATE,
 notes TEXT,
 is_active BOOLEAN DEFAULT true,
 created_at TIMESTAMPTZ DEFAULT NOW(),
 updated_at TIMESTAMPTZ DEFAULT NOW(),
 UNIQUE(claim_id, line_number)
);

CREATE INDEX idx_claim_lines_claim ON claim_lines(claim_id);
CREATE INDEX idx_claim_lines_procedure ON claim_lines(procedure_code);
CREATE INDEX idx_claim_lines_date ON claim_lines(service_date_from);

#### Remittance Batches Table (835 Header)

```sql
CREATE TABLE remittance_batches (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 practice_id UUID NOT NULL REFERENCES practices(id),
 payer_master_id UUID REFERENCES payers_master(id),
 batch_number VARCHAR(50),
 check_number VARCHAR(50),
 eft_trace_number VARCHAR(50),
 payment_method VARCHAR(20),
 payment_date DATE,
 deposit_date DATE,
 total_paid DECIMAL(12,2),
 total_claims INTEGER,
 payer_name VARCHAR(255),
 payer_id VARCHAR(50),
 payee_name VARCHAR(255),
 payee_npi VARCHAR(10),
 payee_tax_id VARCHAR(10),
 edi_file_name VARCHAR(255),
 edi_interchange_id VARCHAR(50),
 processing_status VARCHAR(50) DEFAULT 'pending',
 processed_at TIMESTAMPTZ,
 posted_at TIMESTAMPTZ,
 posted_by UUID,
 notes TEXT,
 is_active BOOLEAN DEFAULT true,
 created_at TIMESTAMPTZ DEFAULT NOW(),
 updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_remittance_practice ON remittance_batches(practice_id);
CREATE INDEX idx_remittance_check ON remittance_batches(check_number);
CREATE INDEX idx_remittance_date ON remittance_batches(payment_date);

#### Claim Payments Table (835 CLP Level)

```sql
CREATE TABLE claim_payments (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 remittance_batch_id UUID REFERENCES remittance_batches(id),
 claim_id UUID REFERENCES claims(id),
 patient_id UUID REFERENCES patients(id),
 claim_number VARCHAR(50),
 payer_claim_id VARCHAR(50),
 claim_status_code VARCHAR(2),
 claim_status VARCHAR(50),
 billed_amount DECIMAL(12,2),
 paid_amount DECIMAL(12,2),
 patient_responsibility DECIMAL(12,2),
 filing_indicator VARCHAR(10),
 statement_from DATE,
 statement_to DATE,
 received_date DATE,
 patient_first_name VARCHAR(100),
 patient_last_name VARCHAR(100),
 rendering_provider_npi VARCHAR(10),
 posting_status VARCHAR(50) DEFAULT 'pending',
 posted_at TIMESTAMPTZ,
 posted_by UUID,
 notes TEXT,
 created_at TIMESTAMPTZ DEFAULT NOW(),
 updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_claim_payments_batch ON claim_payments(remittance_batch_id);
CREATE INDEX idx_claim_payments_claim ON claim_payments(claim_id);
CREATE INDEX idx_claim_payments_number ON claim_payments(claim_number);

#### Claim Adjustments Table (835 CAS at Claim Level)

```sql
CREATE TABLE claim_adjustments (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 claim_payment_id UUID NOT NULL REFERENCES claim_payments(id) ON DELETE CASCADE,
 adjustment_group VARCHAR(2) NOT NULL,
 reason_code VARCHAR(10) NOT NULL,
 amount DECIMAL(12,2) NOT NULL,
 quantity DECIMAL(10,3),
 created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_claim_adjustments_payment ON claim_adjustments(claim_payment_id);
CREATE INDEX idx_claim_adjustments_code ON claim_adjustments(reason_code);

#### Line Payments Table (835 SVC Level)

```sql
CREATE TABLE line_payments (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 claim_payment_id UUID NOT NULL REFERENCES claim_payments(id) ON DELETE CASCADE,
 claim_line_id UUID REFERENCES claim_lines(id),
 line_number INTEGER,
 procedure_code VARCHAR(10),
 adjudicated_procedure_code VARCHAR(10),
 modifier_1 VARCHAR(2),
 modifier_2 VARCHAR(2),
 revenue_code VARCHAR(4),
 billed_amount DECIMAL(12,2),
 paid_amount DECIMAL(12,2),
 allowed_amount DECIMAL(12,2),
 deductible DECIMAL(12,2),
 coinsurance DECIMAL(12,2),
 copay DECIMAL(12,2),
 units_billed DECIMAL(10,3),
 units_paid DECIMAL(10,3),
 service_date DATE,
 line_control_number VARCHAR(50),
 posting_status VARCHAR(50) DEFAULT 'pending',
 notes TEXT,
 created_at TIMESTAMPTZ DEFAULT NOW(),
 updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_line_payments_claim_payment ON line_payments(claim_payment_id);
CREATE INDEX idx_line_payments_claim_line ON line_payments(claim_line_id);

#### Line Adjustments Table (835 CAS at Line Level)

```sql
CREATE TABLE line_adjustments (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 line_payment_id UUID NOT NULL REFERENCES line_payments(id) ON DELETE CASCADE,
 adjustment_group VARCHAR(2) NOT NULL,
 reason_code VARCHAR(10) NOT NULL,
 amount DECIMAL(12,2) NOT NULL,
 quantity DECIMAL(10,3),
 created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_line_adjustments_payment ON line_adjustments(line_payment_id);

#### Line Remarks Table (835 LQ)

```sql
CREATE TABLE line_remarks (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 line_payment_id UUID NOT NULL REFERENCES line_payments(id) ON DELETE CASCADE,
 remark_code VARCHAR(10) NOT NULL,
 remark_type VARCHAR(10) DEFAULT 'HE',
 created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_line_remarks_payment ON line_remarks(line_payment_id);

#### Denials Table

```sql
CREATE TABLE denials (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 practice_id UUID NOT NULL REFERENCES practices(id),
 claim_id UUID REFERENCES claims(id),
 claim_line_id UUID REFERENCES claim_lines(id),
 patient_id UUID REFERENCES patients(id),
 payer_master_id UUID REFERENCES payers_master(id),
 claim_number VARCHAR(50),
 denial_date DATE NOT NULL,
 denial_code VARCHAR(10) NOT NULL,
 denial_reason TEXT,
 remark_codes TEXT[],
 adjustment_group VARCHAR(2),
 denied_amount DECIMAL(12,2),
 denial_category VARCHAR(50),
 root_cause VARCHAR(100),
 status VARCHAR(50) DEFAULT 'open',
 priority VARCHAR(20) DEFAULT 'medium',
 assigned_to UUID,
 due_date DATE,
 appeal_deadline DATE,
 days_to_appeal INTEGER,
 resolution VARCHAR(50),
 resolution_date DATE,
 resolution_amount DECIMAL(12,2),
 resolution_notes TEXT,
 appeal_count INTEGER DEFAULT 0,
 last_appeal_date DATE,
 notes TEXT,
 is_active BOOLEAN DEFAULT true,
 created_at TIMESTAMPTZ DEFAULT NOW(),
 updated_at TIMESTAMPTZ DEFAULT NOW(),
 created_by UUID,
 updated_by UUID
);

CREATE INDEX idx_denials_practice ON denials(practice_id);
CREATE INDEX idx_denials_claim ON denials(claim_id);
CREATE INDEX idx_denials_status ON denials(status);
CREATE INDEX idx_denials_code ON denials(denial_code);
CREATE INDEX idx_denials_date ON denials(denial_date);

#### Appeals Table

```sql
CREATE TABLE appeals (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 denial_id UUID NOT NULL REFERENCES denials(id),
 appeal_level INTEGER NOT NULL DEFAULT 1,
 appeal_date DATE NOT NULL,
 appeal_type VARCHAR(50),
 appeal_method VARCHAR(50),
 appeal_letter TEXT,
 supporting_docs TEXT[],
 submitted_by UUID,
 submitted_at TIMESTAMPTZ,
 tracking_number VARCHAR(100),
 payer_received_date DATE,
 expected_response_date DATE,
 actual_response_date DATE,
 outcome VARCHAR(50),
 outcome_amount DECIMAL(12,2),
 outcome_notes TEXT,
 status VARCHAR(50) DEFAULT 'pending',
 is_active BOOLEAN DEFAULT true,
 created_at TIMESTAMPTZ DEFAULT NOW(),
 updated_at TIMESTAMPTZ DEFAULT NOW(),
 created_by UUID,
 updated_by UUID
);

CREATE INDEX idx_appeals_denial ON appeals(denial_id);
CREATE INDEX idx_appeals_status ON appeals(status);
CREATE INDEX idx_appeals_date ON appeals(appeal_date);


## Revenue Cycle Integration

### Workflow States

 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " Draft " " " " - " Validated " " " " - " Submitted " " " " - " Accepted "
 "" " " " " " " " " " " "" " " " " " " " " " " " "" " " " " " " " " " " " " "" " " " " " " " " " " "
 "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " Adjudicated " " " " - " Paid " " " " - " Posted "
 "" " " " " " " " " " " " " " " " "" " " " " " " " " " "" " " " " " " " " " " "
 "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " Denied " " " " - " Appealed " " " " - " Resolved "
 "" " " " " " " " " " " " " " " " "" " " " " " " " " " " " "" " " " " " " " " " " "

### Status Codes

| Status | Description | Next Actions |
| --- | --- | --- |
| draft | Claim created, not validated | Validate |
| validated | Passed scrubbing rules | Submit |
| submitted | Sent to clearinghouse | Wait for 277 |
| accepted | Clearinghouse accepted | Wait for adjudication |
| in_review | Payer reviewing | Wait |
| adjudicated | Payer processed | Post payment or work denial |
| paid | Payment received | Post ERA |
| partial_paid | Partial payment | Post ERA, secondary billing |
| denied | Claim denied | Appeal or write-off |
| appealed | Appeal submitted | Wait for response |
| closed | Fully resolved | Archive |


## Data Quality & Validation

### Required Field Validation

| Entity | Required Fields |
| --- | --- |
| Patient | first_name, last_name, date_of_birth, gender |
| Provider | npi, last_name |
| Claim | patient_id, billing_provider_id, service_date_from, place_of_service |
| Claim Line | procedure_code, units, charge_amount, service_date_from |
| Insurance | policy_number, payer_sequence |

### Code Validation

| Code Type | Validation |
| --- | --- |
| NPI | 10 digits, Luhn check digit |
| ICD-10 | 3-7 chars, format validation |
| CPT | 5 digits |
| HCPCS | 1 letter + 4 digits |
| Modifiers | 2 alphanumeric |
| Place of Service | 2 digits (01-99) |
| Taxonomy | 10 alphanumeric |

### Business Rules

1. Service date cannot be in the future
2. Service date must be within patient's coverage period
3. Rendering provider must be enrolled with payer
4. Diagnosis codes must support procedure codes
5. Modifiers must be valid for procedure code
6. Units must be positive
7. Charge amount must be positive
8. Claim total must equal sum of line charges


## Implementation Recommendations

### Indexing Strategy

1. **Primary key indexes** - Automatic on UUID columns
2. **Foreign key indexes** - On all FK columns
3. **Search indexes** - On commonly queried fields (name, date, status)
4. **Composite indexes** - For common query patterns
5. **GIN indexes** - For array columns (practice_ids, diagnosis_codes)

### Partitioning Strategy

For high-volume tables, consider:

```sql
-- Partition claims by year
CREATE TABLE claims (
 ...
) PARTITION BY RANGE (service_date_from);

CREATE TABLE claims_2025 PARTITION OF claims
 FOR VALUES FROM ('2025-01-01') TO ('2026-01-01');

CREATE TABLE claims_2026 PARTITION OF claims
 FOR VALUES FROM ('2026-01-01') TO ('2027-01-01');

### Audit Trail

```sql
CREATE TABLE audit_log (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 table_name VARCHAR(100) NOT NULL,
 record_id UUID NOT NULL,
 action VARCHAR(20) NOT NULL,
 old_values JSONB,
 new_values JSONB,
 changed_by UUID,
 changed_at TIMESTAMPTZ DEFAULT NOW(),
 ip_address INET,
 user_agent TEXT
);

CREATE INDEX idx_audit_table ON audit_log(table_name, record_id);
CREATE INDEX idx_audit_time ON audit_log(changed_at);


## References

- [X12 837P Implementation Guide](https://www.cgsmedicare.com/pdf/edi/837p_compguide.pdf)
- [X12 835 Implementation Guide](https://www.cgsmedicare.com/pdf/edi/835_compguide.pdf)
- [HL7 FHIR Claim Resource](http://hl7.org/fhir/claim.html)
- [Da Vinci Payer Data Exchange](https://www.hl7.org/fhir/us/davinci-pdex/index.html)
- [CARIN Blue Button IG](https://build.fhir.org/ig/HL7/carin-bb/)
- [CMS EDI Standards](https://www.cms.gov/Medicare/Billing/ElectronicBillingEDITrans)
- [WEDI EDI Guidelines](https://www.wedi.org/)
- [Oracle Health Insurance Claims Model](https://docs.oracle.com/en/industries/insurance/health-insurance-components/claims-3.21.3/operations/claims/claims-model/claims-model.html)
- [Salesforce Health Cloud Data Model](https://trailhead.salesforce.com/content/learn/modules/health-cloud-data-models/investigate-the-health-insurance-and-claims-data-model)


*Last Updated: January 2026*
*Version: 1.0*

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: CURRENT.

- Classified as reference (technical DB schema / EDI X12 + FHIR mapping guide). Content is largely evergreen design guidance, not build/ship/gate state.
- Spot-verified the "Current deployed subset" note (Overview): the core entities it cites (claims, patients, providers, payers_master, patient_insurances, authorizations PA/appeal fields, app_settings Testing Date override, AI feature/persistence tables) all correspond to real CRUD scripts under jac2024/app/com/claimsprocessing/data/, and the CMS-0057-F PAS subset framing ($submit/$inquire, Patient, Coverage, ClaimResponse, public PA metrics) is consistent with the codebase. No platform/MR/build claims are present to drift, and there are no [[wikilinks]] or legacy-deploy-path references to correct.
- FLAG for founder: the header "Review date" / "Last updated" (2026-06-05) and footer "Last Updated: January 2026" were left as-is. The SQL DDL in this guide is illustrative reference and was NOT re-validated column-by-column against the live Cloud SQL schema, so the date fields were not refreshed. Also note the body's ASCII ER/workflow diagrams and several ```sql code fences appear corrupted/unclosed from an earlier edit; left untouched per surgical-edit rule, but they may warrant a formatting cleanup pass.
