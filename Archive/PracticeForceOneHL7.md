# PracticeForceOne HL7 FHIR Implementation Guide

Review date: 2026-06-23
Last updated: 2026-06-23

## Overview

This document defines the HL7 FHIR R4 implementation for PracticeForceOne, enabling interoperability with EHR systems, health information exchanges (HIEs), and payer portals. As of the current deployed build, the live subset is focused on CMS-0057-F prior authorization: PAS submit/inquire, authenticated Patient/Coverage/ClaimResponse reads, and public PA metrics. Broader bidirectional EHR exchange remains roadmap.

## FHIR Version and Profiles

### Base Specification
- **FHIR Version**: R4 (4.0.1)
- **Base URL**: `https://api.claimsprocessing.com/fhir/r4`

### Implementation Guides
| Guide | Version | Purpose |
| --- | --- | --- |
| US Core | 6.1.0 | Base US healthcare profiles |
| Da Vinci PDex | 2.0.0 | Payer Data Exchange |
| Da Vinci Pas | 2.0.1 | Prior Authorization Support |
| Da Vinci CDex | 2.0.0 | Clinical Data Exchange |
| CARIN BB | 2.0.0 | Consumer-Directed Payer Data Exchange |


## Core FHIR Resources

### 1. Patient Resource

Maps to: `patients` table

```json
{
 "resourceType": "Patient",
 "id": "patient-123",
 "meta": {
 "profile": ["http://hl7.org/fhir/us/core/StructureDefinition/us-core-patient"]
 },
 "identifier": [
 {
 "type": {
 "coding": [{
 "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
 "code": "MR"
 }]
 },
 "system": "http://claimsprocessing.com/mrn",
 "value": "MRN123456"
 },
 {
 "type": {
 "coding": [{
 "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
 "code": "SS"
 }]
 },
 "system": "http://hl7.org/fhir/sid/us-ssn",
 "value": "123-45-6789"
 }
 ],
 "name": [{
 "use": "official",
 "family": "Smith",
 "given": ["John", "Robert"]
 }],
 "gender": "male",
 "birthDate": "1970-05-15",
 "address": [{
 "use": "home",
 "type": "physical",
 "line": ["123 Main Street", "Apt 4B"],
 "city": "Springfield",
 "state": "IL",
 "postalCode": "62701",
 "country": "US"
 }],
 "telecom": [
 {
 "system": "phone",
 "value": "555-123-4567",
 "use": "home"
 },
 {
 "system": "email",
 "value": "john.smith@email.com"
 }
 ]
}

**Database Mapping**:
| FHIR Element | Database Column | Notes |
| --- | --- | --- |
| `id` | `patient_id` | UUID |
| `identifier[MR]` | `mrn` | Medical Record Number |
| `identifier[SS]` | `ssn` | Encrypted at rest |
ame.family` | `last_name` | |
ame.given[0]` | `first_name` | |
ame.given[1]` | `middle_name` | |
| `gender` | `gender` | M/F/O/U |
| --- | --- | --- |
| `birthDate` | `date_of_birth` | |
| `address` | `address_*` columns | |
| `telecom[phone]` | `phone` | |
| `telecom[email]` | `email` | |


### 2. Practitioner Resource

Maps to: `providers` table

```json
{
 "resourceType": "Practitioner",
 "id": "practitioner-456",
 "meta": {
 "profile": ["http://hl7.org/fhir/us/core/StructureDefinition/us-core-practitioner"]
 },
 "identifier": [
 {
 "system": "http://hl7.org/fhir/sid/us-npi",
 "value": "1234567890"
 },
 {
 "system": "http://claimsprocessing.com/provider-id",
 "value": "PROV-456"
 }
 ],
 "name": [{
 "use": "official",
 "family": "Johnson",
 "given": ["Sarah"],
 "prefix": ["Dr."],
 "suffix": ["MD", "FACP"]
 }],
 "telecom": [{
 "system": "phone",
 "value": "555-987-6543",
 "use": "work"
 }],
 "address": [{
 "use": "work",
 "line": ["456 Medical Center Dr"],
 "city": "Chicago",
 "state": "IL",
 "postalCode": "60601"
 }],
 "qualification": [{
 "code": {
 "coding": [{
 "system": "http://terminology.hl7.org/CodeSystem/v2-0360",
 "code": "MD",
 "display": "Doctor of Medicine"
 }]
 },
 "issuer": {
 "display": "Illinois Medical Board"
 }
 }]
}

**Database Mapping**:
| FHIR Element | Database Column | Notes |
| --- | --- | --- |
| `id` | `provider_id` | UUID |
| `identifier[NPI]` |
pi` | National Provider ID |
| `identifier[tax]` | `tax_id` | |
ame.family` | `last_name` | |
ame.given` | `first_name` | |
| `qualification` | `provider_type` | MD, DO, NP, PA |
| --- | --- | --- |
| `specialty` | `specialty` | Via PractitionerRole |


### 3. Organization Resource

Maps to: `practices`, `organizations`, `payers` tables

```json
{
 "resourceType": "Organization",
 "id": "org-789",
 "meta": {
 "profile": ["http://hl7.org/fhir/us/core/StructureDefinition/us-core-organization"]
 },
 "identifier": [
 {
 "system": "http://hl7.org/fhir/sid/us-npi",
 "value": "1234567893"
 },
 {
 "system": "urn:oid:2.16.840.1.113883.4.4",
 "value": "12-3456789"
 }
 ],
 "active": true,
 "type": [{
 "coding": [{
 "system": "http://terminology.hl7.org/CodeSystem/organization-type",
 "code": "prov",
 "display": "Healthcare Provider"
 }]
 }],
 "name": "Springfield Family Medicine",
 "telecom": [{
 "system": "phone",
 "value": "555-111-2222",
 "use": "work"
 }],
 "address": [{
 "line": ["100 Healthcare Blvd"],
 "city": "Springfield",
 "state": "IL",
 "postalCode": "62702"
 }]
}


### 4. Coverage Resource

Maps to: `patient_insurance` table

```json
{
 "resourceType": "Coverage",
 "id": "coverage-101",
 "status": "active",
 "type": {
 "coding": [{
 "system": "http://terminology.hl7.org/CodeSystem/v3-ActCode",
 "code": "HIP",
 "display": "health insurance plan policy"
 }]
 },
 "subscriber": {
 "reference": "Patient/patient-123"
 },
 "subscriberId": "SUB123456789",
 "beneficiary": {
 "reference": "Patient/patient-123"
 },
 "relationship": {
 "coding": [{
 "system": "http://terminology.hl7.org/CodeSystem/subscriber-relationship",
 "code": "self"
 }]
 },
 "period": {
 "start": "2024-01-01",
 "end": "2024-12-31"
 },
 "payor": [{
 "reference": "Organization/payer-bcbs"
 }],
 "class": [
 {
 "type": {
 "coding": [{
 "system": "http://terminology.hl7.org/CodeSystem/coverage-class",
 "code": "group"
 }]
 },
 "value": "GRP001",
 "name": "ABC Corporation"
 },
 {
 "type": {
 "coding": [{
 "system": "http://terminology.hl7.org/CodeSystem/coverage-class",
 "code": "plan"
 }]
 },
 "value": "PPO-GOLD",
 "name": "PPO Gold Plan"
 }
 ],
 "network": "PPO"
}

**Database Mapping**:
| FHIR Element | Database Column | Notes |
| --- | --- | --- |
| `id` | `insurance_id` | UUID |
| `subscriberId` | `subscriber_id` | |
| `beneficiary` | `patient_id` | FK to patients |
| `payor` | `payer_id` | FK to payers |
| `class[group].value` | `group_number` | |
| `class[plan].value` | `plan_name` | |
| `period.start` | `effective_date` | |
| `period.end` | `termination_date` | |
| `order` | `coordination_order` | Primary=1, Secondary=2 |


### 5. Claim Resource

Maps to: `claims`, `claim_lines` tables

```json
{
 "resourceType": "Claim",
 "id": "claim-2024-001",
 "status": "active",
 "type": {
 "coding": [{
 "system": "http://terminology.hl7.org/CodeSystem/claim-type",
 "code": "professional"
 }]
 },
 "use": "claim",
 "patient": {
 "reference": "Patient/patient-123"
 },
 "created": "2024-01-15T10:30:00Z",
 "provider": {
 "reference": "Organization/org-789"
 },
 "priority": {
 "coding": [{
 "code": "normal"
 }]
 },
 "prescription": {
 "reference": "MedicationRequest/med-req-1"
 },
 "payee": {
 "type": {
 "coding": [{
 "code": "provider"
 }]
 },
 "party": {
 "reference": "Organization/org-789"
 }
 },
 "careTeam": [{
 "sequence": 1,
 "provider": {
 "reference": "Practitioner/practitioner-456"
 },
 "role": {
 "coding": [{
 "system": "http://terminology.hl7.org/CodeSystem/claimcareteamrole",
 "code": "primary"
 }]
 }
 }],
 "diagnosis": [{
 "sequence": 1,
 "diagnosisCodeableConcept": {
 "coding": [{
 "system": "http://hl7.org/fhir/sid/icd-10-cm",
 "code": "J06.9",
 "display": "Acute upper respiratory infection, unspecified"
 }]
 },
 "type": [{
 "coding": [{
 "system": "http://terminology.hl7.org/CodeSystem/ex-diagnosistype",
 "code": "principal"
 }]
 }]
 }],
 "insurance": [{
 "sequence": 1,
 "focal": true,
 "coverage": {
 "reference": "Coverage/coverage-101"
 }
 }],
 "item": [
 {
 "sequence": 1,
 "careTeamSequence": [1],
 "diagnosisSequence": [1],
 "productOrService": {
 "coding": [{
 "system": "http://www.ama-assn.org/go/cpt",
 "code": "99213",
 "display": "Office visit, established patient, low complexity"
 }]
 },
 "servicedDate": "2024-01-15",
 "locationCodeableConcept": {
 "coding": [{
 "system": "https://www.cms.gov/Medicare/Coding/place-of-service-codes",
 "code": "11",
 "display": "Office"
 }]
 },
 "quantity": {
 "value": 1
 },
 "unitPrice": {
 "value": 150.00,
 "currency": "USD"
 },
 "net": {
 "value": 150.00,
 "currency": "USD"
 },
 "modifier": [{
 "coding": [{
 "system": "http://www.ama-assn.org/go/cpt",
 "code": "25",
 "display": "Significant, Separately Identifiable E/M Service"
 }]
 }]
 }
 ],
 "total": {
 "value": 150.00,
 "currency": "USD"
 }
}

**Database Mapping**:
| FHIR Element | Database Column | Table |
| --- | --- | --- |
| `id` | `claim_id` | claims |
| `status` | `status` | claims |
| `patient` | `patient_id` | claims |
| `created` | `created_at` | claims |
| `provider` | `practice_id` | claims |
| `careTeam[].provider` | `rendering_provider_id` | claims |
| `diagnosis[].code` | `diagnosis_code_*` | claims |
| `insurance[].coverage` | `primary_insurance_id` | claims |
| `item[].sequence` | `line_number` | claim_lines |
| `item[].productOrService` | `cpt_code` | claim_lines |
| `item[].servicedDate` | `service_date` | claim_lines |
| `item[].unitPrice` | `charge_amount` | claim_lines |
| `item[].modifier` | `modifier_*` | claim_lines |


### 6. ExplanationOfBenefit (EOB) Resource

Maps to: `claims`, `payments`, `payment_details` tables

The EOB resource represents processed claims with payment information - the FHIR equivalent of the 835 ERA.

```json
{
 "resourceType": "ExplanationOfBenefit",
 "id": "eob-2024-001",
 "meta": {
 "profile": ["http://hl7.org/fhir/us/carin-bb/StructureDefinition/C4BB-ExplanationOfBenefit-Professional-NonClinician"]
 },
 "status": "active",
 "type": {
 "coding": [{
 "system": "http://terminology.hl7.org/CodeSystem/claim-type",
 "code": "professional"
 }]
 },
 "use": "claim",
 "patient": {
 "reference": "Patient/patient-123"
 },
 "billablePeriod": {
 "start": "2024-01-15",
 "end": "2024-01-15"
 },
 "created": "2024-01-20T14:30:00Z",
 "insurer": {
 "reference": "Organization/payer-bcbs"
 },
 "provider": {
 "reference": "Organization/org-789"
 },
 "outcome": "complete",
 "disposition": "Claim processed",
 "careTeam": [{
 "sequence": 1,
 "provider": {
 "reference": "Practitioner/practitioner-456"
 },
 "role": {
 "coding": [{
 "code": "primary"
 }]
 }
 }],
 "diagnosis": [{
 "sequence": 1,
 "diagnosisCodeableConcept": {
 "coding": [{
 "system": "http://hl7.org/fhir/sid/icd-10-cm",
 "code": "J06.9"
 }]
 }
 }],
 "insurance": [{
 "focal": true,
 "coverage": {
 "reference": "Coverage/coverage-101"
 }
 }],
 "item": [{
 "sequence": 1,
 "productOrService": {
 "coding": [{
 "system": "http://www.ama-assn.org/go/cpt",
 "code": "99213"
 }]
 },
 "servicedDate": "2024-01-15",
 "adjudication": [
 {
 "category": {
 "coding": [{
 "system": "http://terminology.hl7.org/CodeSystem/adjudication",
 "code": "submitted"
 }]
 },
 "amount": {
 "value": 150.00,
 "currency": "USD"
 }
 },
 {
 "category": {
 "coding": [{
 "system": "http://terminology.hl7.org/CodeSystem/adjudication",
 "code": "eligible"
 }]
 },
 "amount": {
 "value": 125.00,
 "currency": "USD"
 }
 },
 {
 "category": {
 "coding": [{
 "system": "http://terminology.hl7.org/CodeSystem/adjudication",
 "code": "benefit"
 }]
 },
 "amount": {
 "value": 100.00,
 "currency": "USD"
 }
 },
 {
 "category": {
 "coding": [{
 "system": "http://terminology.hl7.org/CodeSystem/adjudication",
 "code": "copay"
 }]
 },
 "amount": {
 "value": 25.00,
 "currency": "USD"
 }
 }
 ]
 }],
 "total": [
 {
 "category": {
 "coding": [{
 "code": "submitted"
 }]
 },
 "amount": {
 "value": 150.00,
 "currency": "USD"
 }
 },
 {
 "category": {
 "coding": [{
 "code": "benefit"
 }]
 },
 "amount": {
 "value": 100.00,
 "currency": "USD"
 }
 }
 ],
 "payment": {
 "type": {
 "coding": [{
 "code": "complete"
 }]
 },
 "date": "2024-01-25",
 "amount": {
 "value": 100.00,
 "currency": "USD"
 },
 "identifier": {
 "system": "http://claimsprocessing.com/check-number",
 "value": "CHK123456"
 }
 }
}


### 7. CoverageEligibilityRequest/Response

Maps to: `eligibility_checks` table

**Request:**
```json
{
 "resourceType": "CoverageEligibilityRequest",
 "id": "eligibility-req-001",
 "status": "active",
 "purpose": ["benefits", "validation"],
 "patient": {
 "reference": "Patient/patient-123"
 },
 "servicedDate": "2024-01-15",
 "created": "2024-01-14T09:00:00Z",
 "provider": {
 "reference": "Organization/org-789"
 },
 "insurer": {
 "reference": "Organization/payer-bcbs"
 },
 "insurance": [{
 "coverage": {
 "reference": "Coverage/coverage-101"
 }
 }],
 "item": [{
 "category": {
 "coding": [{
 "system": "http://terminology.hl7.org/CodeSystem/ex-benefitcategory",
 "code": "medical",
 "display": "Medical Care"
 }]
 },
 "productOrService": {
 "coding": [{
 "system": "http://www.ama-assn.org/go/cpt",
 "code": "99213"
 }]
 }
 }]
}

**Response:**
```json
{
 "resourceType": "CoverageEligibilityResponse",
 "id": "eligibility-resp-001",
 "status": "active",
 "purpose": ["benefits", "validation"],
 "patient": {
 "reference": "Patient/patient-123"
 },
 "servicedDate": "2024-01-15",
 "created": "2024-01-14T09:01:00Z",
 "request": {
 "reference": "CoverageEligibilityRequest/eligibility-req-001"
 },
 "outcome": "complete",
 "disposition": "Policy is currently in-force",
 "insurer": {
 "reference": "Organization/payer-bcbs"
 },
 "insurance": [{
 "coverage": {
 "reference": "Coverage/coverage-101"
 },
 "inforce": true,
 "benefitPeriod": {
 "start": "2024-01-01",
 "end": "2024-12-31"
 },
 "item": [{
 "category": {
 "coding": [{
 "code": "medical"
 }]
 },
 "network": {
 "coding": [{
 "code": "in"
 }]
 },
 "benefit": [
 {
 "type": {
 "coding": [{
 "code": "deductible"
 }]
 },
 "allowedMoney": {
 "value": 500.00,
 "currency": "USD"
 },
 "usedMoney": {
 "value": 250.00,
 "currency": "USD"
 }
 },
 {
 "type": {
 "coding": [{
 "code": "copay"
 }]
 },
 "allowedMoney": {
 "value": 25.00,
 "currency": "USD"
 }
 },
 {
 "type": {
 "coding": [{
 "code": "coinsurance"
 }]
 },
 "allowedUnsignedInt": 20
 }
 ]
 }]
 }]
}


### 8. ClaimResponse Resource

Maps to: `claims` table (status updates)

```json
{
 "resourceType": "ClaimResponse",
 "id": "claim-response-001",
 "status": "active",
 "type": {
 "coding": [{
 "system": "http://terminology.hl7.org/CodeSystem/claim-type",
 "code": "professional"
 }]
 },
 "use": "claim",
 "patient": {
 "reference": "Patient/patient-123"
 },
 "created": "2024-01-16T08:00:00Z",
 "insurer": {
 "reference": "Organization/payer-bcbs"
 },
 "request": {
 "reference": "Claim/claim-2024-001"
 },
 "outcome": "complete",
 "disposition": "Claim adjudicated as primary",
 "item": [{
 "itemSequence": 1,
 "adjudication": [{
 "category": {
 "coding": [{
 "code": "benefit"
 }]
 },
 "amount": {
 "value": 100.00,
 "currency": "USD"
 }
 }]
 }],
 "total": [{
 "category": {
 "coding": [{
 "code": "benefit"
 }]
 },
 "amount": {
 "value": 100.00,
 "currency": "USD"
 }
 }]
}


## Prior Authorization (Da Vinci PAS)

### PriorAuthorizationRequest

```json
{
 "resourceType": "Claim",
 "id": "prior-auth-001",
 "status": "active",
 "type": {
 "coding": [{
 "system": "http://terminology.hl7.org/CodeSystem/claim-type",
 "code": "professional"
 }]
 },
 "use": "preauthorization",
 "patient": {
 "reference": "Patient/patient-123"
 },
 "created": "2024-01-10T10:00:00Z",
 "provider": {
 "reference": "Organization/org-789"
 },
 "insurer": {
 "reference": "Organization/payer-bcbs"
 },
 "priority": {
 "coding": [{
 "code": "normal"
 }]
 },
 "insurance": [{
 "sequence": 1,
 "focal": true,
 "coverage": {
 "reference": "Coverage/coverage-101"
 }
 }],
 "item": [{
 "sequence": 1,
 "productOrService": {
 "coding": [{
 "system": "http://www.ama-assn.org/go/cpt",
 "code": "27447",
 "display": "Total knee replacement"
 }]
 },
 "servicedPeriod": {
 "start": "2024-02-01",
 "end": "2024-02-03"
 },
 "quantity": {
 "value": 1
 }
 }],
 "supportingInfo": [{
 "sequence": 1,
 "category": {
 "coding": [{
 "code": "info"
 }]
 },
 "valueReference": {
 "reference": "DocumentReference/clinical-notes-001"
 }
 }]
}


## Code Systems and Value Sets

### Standard Code Systems
| System | URI | Description |
| --- | --- | --- |
| ICD-10-CM | `http://hl7.org/fhir/sid/icd-10-cm` | Diagnosis codes |
| CPT | `http://www.ama-assn.org/go/cpt` | Procedure codes |
| HCPCS | `http://www.cms.gov/Medicare/Coding/HCPCSReleaseCodeSets` | Supplies/services |
| NDC | `http://hl7.org/fhir/sid/ndc` | Drug codes |
| NPI | `http://hl7.org/fhir/sid/us-npi` | Provider identifiers |
| SNOMED CT | `http://snomed.info/sct` | Clinical terms |
| LOINC | `http://loinc.org` | Lab/clinical observations |
| RxNorm | `http://www.nlm.nih.gov/research/umls/rxnorm` | Medications |
| Place of Service | `https://www.cms.gov/Medicare/Coding/place-of-service-codes` | Service locations |

### Claims-Specific Value Sets
| Value Set | URI | Use |
| --- | --- | --- |
| Claim Type | `http://hl7.org/fhir/ValueSet/claim-type` | professional, institutional, pharmacy |
| Process Priority | `http://hl7.org/fhir/ValueSet/process-priority` | stat, normal, deferred |
| Adjudication Codes | `http://hl7.org/fhir/ValueSet/adjudication` | submitted, eligible, benefit, copay |
| Remittance Outcome | `http://hl7.org/fhir/ValueSet/remittance-outcome` | queued, complete, error, partial |


## FHIR API Endpoints

### RESTful Operations

### Deployed CMS-0057-F Subset

| Operation | Endpoint | Description |
| --- | --- | --- |
| PAS submit | `POST /api/fhir/r4/Claim/$submit` | Accepts a FHIR R4 Bundle with preauthorization Claim + Coverage, inserts an authorization, and returns a Bundle ClaimResponse with SLA extensions. |
| PAS inquire | `POST /api/fhir/r4/Claim/$inquire` | Accepts Parameters, Bundle identifier, `?id=`, or `?preAuthRef=` and returns current authorization status/outcome with SLA extensions. |
| Patient read | `GET /api/fhir/r4/Patient/{id}` | JWT-scoped Patient resource mapped from the `patients` table. |
| Coverage read | `GET /api/fhir/r4/Coverage/{id}` | JWT-scoped Coverage resource mapped from `patient_insurances`. |
| ClaimResponse read | `GET /api/fhir/r4/ClaimResponse/{id}` | JWT-scoped ClaimResponse resource mapped from `authorizations`. |
| Public PA metrics | `GET /api/public/pa-metrics?orgId=...` | Public prior-authorization metrics, including appeal metrics from `authorizations.appeal_status`. |

The generic endpoint list below is the target FHIR facade design. Do not read it as fully deployed unless it appears in the deployed subset table above.

| Operation | Endpoint | Description |
| --- | --- | --- |
| Create | `POST /fhir/r4/{resourceType}` | Create new resource |
| Read | `GET /fhir/r4/{resourceType}/{id}` | Read single resource |
| Update | `PUT /fhir/r4/{resourceType}/{id}` | Update existing resource |
| Delete | `DELETE /fhir/r4/{resourceType}/{id}` | Delete resource |
| Search | `GET /fhir/r4/{resourceType}?{params}` | Search resources |
| History | `GET /fhir/r4/{resourceType}/{id}/_history` | Version history |

### Supported Search Parameters

**Patient:**
- `identifier` - Search by MRN, SSN
`name` - Search by name (family, given)
- `birthdate` - Search by DOB
- `_id` - Search by resource ID

**Claim:**
- `patient` - Search by patient reference
- `provider` - Search by provider reference
- `status` - Search by claim status
- `created` - Search by creation date
- `identifier` - Search by claim number

**Coverage:**
- `patient` - Search by patient reference
- `payor` - Search by payer
- `status` - Search by coverage status

**ExplanationOfBenefit:**
- `patient` - Search by patient reference
- `created` - Search by creation date
- `status` - Search by EOB status
- `identifier` - Search by EOB identifier

### Batch/Transaction Operations

```json
{
 "resourceType": "Bundle",
 "type": "batch",
 "entry": [
 {
 "request": {
 "method": "POST",
 "url": "Patient"
 },
 "resource": {
 "resourceType": "Patient",
 "name": [{"family": "Smith", "given": ["John"]}]
 }
 },
 {
 "request": {
 "method": "POST",
 "url": "Coverage"
 },
 "resource": {
 "resourceType": "Coverage",
 "status": "active",
 "beneficiary": {"reference": "urn:uuid:patient-1"}
 }
 }
 ]
}


## Integration Patterns

### 1. EHR Integration (Patient/Clinical Data)

EHR System PracticeForceOne
 |------ FHIR Patient --------->|
| --- |
 |------ FHIR Coverage -------->|
 |------ FHIR Condition ------->|
 |<----- FHIR Claim -----------|
 |<----- FHIR EOB -------------|

**Supported external clinical systems:**
- FHIR R4 and SMART-on-FHIR capable systems
- HL7 v2 capable scheduling, lab, imaging, and document systems
- Clearinghouse, payer, payment, and portal partner systems where an adapter is configured

### 2. Payer Integration (Claims/Eligibility)

PracticeForceOne Payer Portal
 |-- CoverageEligibilityReq -->|
| --- |
 |<-- CoverageEligibilityResp -|
 |-- Claim (preauth) --------->|
 |<-- ClaimResponse -----------|
 |-- Claim ------------------>|
 |<-- ExplanationOfBenefit ---|

### 3. HIE Integration

Health Information Exchange
 | FHIR Query
 v
 PracticeForceOne
 | Patient Match
 | (IHE PDQm)
 v
 Return Bundle


## Security and Compliance

### Authentication
- **SMART on FHIR**: OAuth 2.0 authorization
- **Backend Services**: Client credentials flow
- **Scopes**: `patient/*.read`, `patient/*.write`, `system/*.read`

### Authorization Scopes
| Scope | Access |
| --- | --- |
| `patient/Patient.read` | Read patient demographics |
| `patient/Coverage.read` | Read insurance coverage |
| `patient/Claim.read` | Read claims |
| `patient/ExplanationOfBenefit.read` | Read EOBs |
| `system/Claim.write` | Submit claims (backend) |

### Audit Requirements
All FHIR operations are logged with:
- User/system identifier
- Resource type and ID
- Operation type
- Timestamp
- Client IP address
- Response status

### Data Encryption
- TLS 1.3 for transport
- AES-256 for PHI at rest
- FHIR AuditEvent resources for audit trail


## Mapping: FHIR to X12 EDI

### Patient (FHIR) to 2010BA Loop (837P)

| FHIR Path | X12 Element | Description |
| --- | --- | --- |
| `Patient.name.family` | NM103 | Last name |
| `Patient.name.given[0]` | NM104 | First name |
| `Patient.identifier[MR]` | REF*1L | Patient account |
| `Patient.address.line` | N301 | Address line |
| `Patient.address.city` | N401 | City |
| `Patient.address.state` | N402 | State |
| `Patient.address.postalCode` | N403 | ZIP |
| `Patient.birthDate` | DMG02 | Birth date |
| `Patient.gender` | DMG03 | Gender |

### Coverage (FHIR) to 2000B/2010BB Loop (837P)

| FHIR Path | X12 Element | Description |
| --- | --- | --- |
| `Coverage.subscriberId` | NM109 | Member ID |
| `Coverage.class[group].value` | SBR03 | Group number |
| `Coverage.payor.display` | NM103 | Payer name |
| `Coverage.relationship` | SBR02 | Relationship code |

### Claim (FHIR) to 837P

| FHIR Path | X12 Loop/Segment | Description |
| --- | --- | --- |
| `Claim.total` | CLM02 | Total charge |
| `Claim.diagnosis[].code` | HI | Diagnosis codes |
| `Claim.item[].productOrService` | SV101 | CPT code |
| `Claim.item[].servicedDate` | DTP*472 | Service date |
| `Claim.item[].unitPrice` | SV102 | Line charge |
| `Claim.item[].quantity` | SV104 | Units |

### EOB (FHIR) to 835 ERA

| FHIR Path | X12 Loop/Segment | Description |
| --- | --- | --- |
| `EOB.payment.amount` | BPR02 | Payment amount |
| `EOB.payment.date` | BPR16 | Payment date |
| `EOB.payment.identifier` | TRN02 | Check/EFT number |
| `EOB.item[].adjudication[benefit]` | CLP04 | Paid amount |
| `EOB.item[].adjudication[submitted]` | CLP03 | Billed amount |


## Implementation Services

NOTE (2026-06-23): The class/file names in this section describe the planned
FHIR-facade layout and do NOT match the shipped code. The live FHIR routes are
implemented as `util/Fhir*Routes.script` (FhirClaimSubmitRoutes,
FhirClaimInquireRoutes, FhirClaimResponseRoutes, FhirPatientRoutes,
FhirCoverageRoutes, FhirMetadataRoutes, FhirEncounterRoutes,
FhirObservationRoutes, FhirDocumentReferenceRoutes, FhirPractitionerRoutes) plus
`util/PublicPaMetricsRoutes.script`, all wired in
`server/ClaimsProcessingRouter.script`. Treat the tables below as target design.

### FHIR Facade Classes

Location: `services/`

| Service | Purpose |
| --- | --- |
| `FhirPatientService.script` | Patient CRUD and search |
| `FhirCoverageService.script` | Coverage management |
| `FhirClaimService.script` | Claim submission and query |
| `FhirEobService.script` | EOB retrieval |
| `FhirEligibilityService.script` | Eligibility checks |
| `FhirAuthService.script` | Prior authorization |

### FHIR API Endpoints

Location: `api/fhir/`

| Endpoint | Path | Operations |
| --- | --- | --- |
| `PatientEndpoint.script` | `/fhir/r4/Patient` | CRUD, search |
| `CoverageEndpoint.script` | `/fhir/r4/Coverage` | CRUD, search |
| `ClaimEndpoint.script` | `/fhir/r4/Claim` | Create, read |
| `EobEndpoint.script` | `/fhir/r4/ExplanationOfBenefit` | Read, search |
| `EligibilityEndpoint.script` | `/fhir/r4/CoverageEligibility*` | Request/Response |

### FHIR Validation

All incoming FHIR resources are validated against:
1. Base FHIR R4 specification
2. US Core profiles
3. CARIN Blue Button profiles (for EOB)
4. Custom PracticeForceOne profiles


## Error Handling

### OperationOutcome Resource

```json
{
 "resourceType": "OperationOutcome",
 "issue": [{
 "severity": "error",
 "code": "invalid",
 "details": {
 "coding": [{
 "system": "http://claimsprocessing.com/fhir-errors",
 "code": "INVALID_NPI",
 "display": "Invalid NPI format"
 }]
 },
 "diagnostics": "NPI must be exactly 10 digits",
 "location": ["Practitioner.identifier[0].value"]
 }]
}

### HTTP Status Codes

| Code | Meaning | Use Case |
| --- | --- | --- |
| 200 | OK | Successful read/update |
| 201 | Created | Successful create |
| 400 | Bad Request | Invalid resource |
| 401 | Unauthorized | Missing/invalid token |
| 403 | Forbidden | Insufficient scope |
| 404 | Not Found | Resource doesn't exist |
| 422 | Unprocessable | Business rule violation |


## Testing

### FHIR Test Server
- **Sandbox URL**: `https://sandbox.claimsprocessing.com/fhir/r4`
- **Test Patients**: Pre-loaded with sample data
- **Mock Payers**: Simulated payer responses

### Validation Tools
- FHIR Validator (official HL7)
- Inferno (ONC certification testing)
- Touchstone (automated test platform)

### Sample Test Cases
1. Create Patient with US Core profile
2. Query eligibility for service
3. Submit professional claim
4. Retrieve EOB after payment


## References

- [HL7 FHIR R4](https://hl7.org/fhir/R4/)
- [US Core IG](https://www.hl7.org/fhir/us/core/)
- [Da Vinci PDex](https://hl7.org/fhir/us/davinci-pdex/)
- [Da Vinci PAS](https://hl7.org/fhir/us/davinci-pas/)
- [CARIN Blue Button](https://hl7.org/fhir/us/carin-bb/)
- [SMART on FHIR](https://docs.smarthealthit.org/)

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classification: reference (FHIR R4 implementation guide / spec + DB mapping + EDI crosswalk). Largely evergreen FHIR spec content; no MR-status or build-number claims to drift.
- Verified the "Deployed CMS-0057-F Subset" table against the live code: the PAS $submit/$inquire, JWT-scoped Patient/Coverage/ClaimResponse reads, and public pa-metrics endpoints are all registered in server/ClaimsProcessingRouter.script and backed by util/Fhir*Routes.script + util/PublicPaMetricsRoutes.script. Endpoint paths in the doc match the real routes. (Note: the live router also registers Encounter, Observation, DocumentReference, Practitioner, and /metadata reads beyond the documented subset — additive, not a contradiction.)
- Corrected: refreshed the Review date / Last updated header from 2026-06-05 to 2026-06-23 (content re-verified). Added a NOTE to the "Implementation Services" section because the listed services/Fhir*Service.script and api/fhir/*Endpoint.script files do not exist; the shipped routes live in util/Fhir*Routes.script. Pointed readers to the real files and reaffirmed the facade tables are target design.
- No flags for the founder; no contradictions with current platform truth (Cloud Run + Cloud SQL, hermetic Cloud Build deploy). Sample-data dates inside the JSON examples (2024-*) are illustrative payloads, intentionally left as-is.
