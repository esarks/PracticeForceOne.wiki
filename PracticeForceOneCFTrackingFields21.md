# CF Tracking — Field-Level Detail (part 21 of 40)

Companion to [PracticeForceOneCFTracking](PracticeForceOneCFTracking). Domains in this part: **Billing**, **Endocrinology**.

Every field of every published CF definition in these domains, exactly as the runtime renders it (read live from `/api/form-configurations`). `bind` is the write target when the definition overrides the field id.

## Billing

### Payments — `payment_cf`

Screen: 1 page(s) · 2 section(s) · 7 field(s) · UI LIVE · DB BUILT · tables `PAYMENTS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Payment | Payment Info | `paymentDate` | Payment Date | `text` |  | paymentDate |  |
| Payment | Payment Info | `payerName` | Payer | `text` |  | payerName |  |
| Payment | Payment Info | `paymentAmount` | Amount | `text` |  | paymentAmount |  |
| Payment | Payment Info | `paymentType` | Type | `text` |  | paymentType |  |
| Payment | Payment Info | `checkNumber` | Check/Ref Number | `text` |  | checkNumber |  |
| Payment | Payment Info | `status` | Status | `text` |  | status |  |
| Payment | Posting Notes | `notes` | Notes | `textarea` |  | notes |  |

### Payments — `payments_posting_cf`

Screen: 0 page(s) · 0 section(s) · 0 field(s) · UI STUB · DB BUILT · tables `PAYMENTS`

_No fields declared (nav stub)._

### Practice Payers — `PRACTICE_PAYERS`

Screen: 1 page(s) · 1 section(s) · 13 field(s) · UI LIVE · DB BUILT · tables `PAYERS_MASTER`, `PRACTICES`, `PRACTICE_PAYERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Practice-Payer Enrollment | Payer Enrollment | `ppyId` | Record ID (read-only) | `text` |  |  |  |
| Practice-Payer Enrollment | Payer Enrollment | `ppyPracticeId` | Practice ID (required for POST) | `text` | Y |  |  |
| Practice-Payer Enrollment | Payer Enrollment | `ppyPayerMasterId` | Payer Master ID (required for POST) | `text` | Y |  |  |
| Practice-Payer Enrollment | Payer Enrollment | `ppyPayerName` | Payer Name (resolved) | `text` |  |  |  |
| Practice-Payer Enrollment | Payer Enrollment | `ppyPayerId` | EDI Payer ID (clearinghouse) | `text` |  |  |  |
| Practice-Payer Enrollment | Payer Enrollment | `ppyEdiPayerId` | EDI Payer ID (override) | `text` |  |  |  |
| Practice-Payer Enrollment | Payer Enrollment | `ppyEdiReceiverId` | EDI 837 Receiver ID (override) | `text` |  |  |  |
| Practice-Payer Enrollment | Payer Enrollment | `ppyProviderId` | Billing Provider ID (optional) | `text` |  |  |  |
| Practice-Payer Enrollment | Payer Enrollment | `ppyGroupNumber` | Group Number | `text` |  |  |  |
| Practice-Payer Enrollment | Payer Enrollment | `ppyEnrollmentStatus` | Enrollment Status (pending/active/inactive) | `text` |  |  |  |
| Practice-Payer Enrollment | Payer Enrollment | `ppyTimelyFilingDays` | Timely Filing Days (integer) | `text` |  |  |  |
| Practice-Payer Enrollment | Payer Enrollment | `ppyClearinghouse` | Clearinghouse (override) | `text` |  |  |  |
| Practice-Payer Enrollment | Payer Enrollment | `ppySubmissionMethod` | Submission Method (clearinghouse/paper/direct/other) | `text` |  |  |  |

### Prior Auth — `authorizations_wq_cf`

Screen: 1 page(s) · 1 section(s) · 12 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `AUTHORIZATIONS`, `AUTH_REQUIRED_RULES`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Prior Authorization | Authorization | `patient_id` | Patient | `typeahead` |  |  |  |
| Prior Authorization | Authorization | `service_type` | Service Type | `text` | Y |  |  |
| Prior Authorization | Authorization | `cpt_code` | CPT Code(s) | `text` |  |  |  |
| Prior Authorization | Authorization | `dx_code` | Diagnosis Code | `text` |  |  |  |
| Prior Authorization | Authorization | `payer_name` | Payer | `text` |  |  |  |
| Prior Authorization | Authorization | `submitted_date` | Submitted Date | `date` |  |  |  |
| Prior Authorization | Authorization | `auth_number` | Authorization Number | `text` |  |  |  |
| Prior Authorization | Authorization | `approved_units` | Approved Units | `number` |  |  |  |
| Prior Authorization | Authorization | `valid_from` | Valid From | `date` |  |  |  |
| Prior Authorization | Authorization | `valid_through` | Valid Through | `date` |  |  |  |
| Prior Authorization | Authorization | `status` | Status | `select` |  |  |  |
| Prior Authorization | Authorization | `notes` | Notes | `textarea` |  |  |  |

### Prior Auth Request — `prior_auth_request_cf`

Screen: 1 page(s) · 4 section(s) · 25 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLAIMS`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Prior Authorization Request | Request Details | `patientId` | Patient | `typeahead` | Y |  |  |
| Prior Authorization Request | Request Details | `requestDate` | Request Date | `date` | Y |  |  |
| Prior Authorization Request | Request Details | `urgency` | Urgency | `select` |  |  |  |
| Prior Authorization Request | Request Details | `requestingProvider` | Requesting Provider | `typeahead` | Y |  |  |
| Prior Authorization Request | Request Details | `insurancePayer` | Insurance / Payer | `text` | Y |  |  |
| Prior Authorization Request | Request Details | `memberNumber` | Member ID | `text` |  |  |  |
| Prior Authorization Request | Request Details | `groupNumber` | Group Number | `text` |  |  |  |
| Prior Authorization Request | Service / Procedure | `serviceType` | Service Type | `select` |  |  |  |
| Prior Authorization Request | Service / Procedure | `procedureCode` | Procedure / CPT Code | `typeahead` |  |  |  |
| Prior Authorization Request | Service / Procedure | `ndc` | NDC (for medications) | `text` |  |  |  |
| Prior Authorization Request | Service / Procedure | `diagnosisCode` | Diagnosis (ICD-10) | `typeahead` | Y |  |  |
| Prior Authorization Request | Service / Procedure | `serviceDescription` | Service Description | `textarea` | Y |  |  |
| Prior Authorization Request | Service / Procedure | `startDate` | Requested Service Start Date | `date` |  |  |  |
| Prior Authorization Request | Service / Procedure | `endDate` | Requested Service End Date (if ongoing) | `date` |  |  |  |
| Prior Authorization Request | Service / Procedure | `unitsRequested` | Units / Visits Requested | `number` |  |  |  |
| Prior Authorization Request | Clinical Justification | `clinicalNarrative` | Clinical Narrative | `textarea` | Y |  |  |
| Prior Authorization Request | Clinical Justification | `priorTreatments` | Prior Treatments / Step Therapy | `textarea` |  |  |  |
| Prior Authorization Request | Clinical Justification | `supportingDocs` | Supporting Documentation Attached | `select` |  |  |  |
| Prior Authorization Request | Authorization Status | `authStatus` | Authorization Status | `select` |  |  |  |
| Prior Authorization Request | Authorization Status | `authNumber` | Authorization Number | `text` |  |  |  |
| Prior Authorization Request | Authorization Status | `authApprovalDate` | Approval / Decision Date | `date` |  |  |  |
| Prior Authorization Request | Authorization Status | `authExpirationDate` | Authorization Expiration Date | `date` |  |  |  |
| Prior Authorization Request | Authorization Status | `denialReason` | Denial Reason / Notes | `textarea` |  |  |  |
| Prior Authorization Request | Authorization Status | `appealPending` | Appeal in progress | `checkbox` |  |  |  |
| Prior Authorization Request | Authorization Status | `authNotes` | Authorization Notes | `textarea` |  |  |  |

### Prior Auth Rules — `prior_auth_rules_cf`

Screen: 1 page(s) · 1 section(s) · 9 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `AUTHORIZATIONS`, `AUTH_REQUIRED_RULES`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pre-Auth Requirement Rule (ECW-RF-9) | Auth Rule Definition | `payerName` | Payer Name | `text` | Y |  |  |
| Pre-Auth Requirement Rule (ECW-RF-9) | Auth Rule Definition | `payerId` | Payer ID | `text` |  |  |  |
| Pre-Auth Requirement Rule (ECW-RF-9) | Auth Rule Definition | `cptCode` | CPT / HCPCS Code | `text` | Y |  |  |
| Pre-Auth Requirement Rule (ECW-RF-9) | Auth Rule Definition | `icdFilter` | ICD-10 Filter (if any) | `text` |  |  |  |
| Pre-Auth Requirement Rule (ECW-RF-9) | Auth Rule Definition | `authRequired` | Prior Auth Required | `select` |  |  |  |
| Pre-Auth Requirement Rule (ECW-RF-9) | Auth Rule Definition | `urgentAuthProcess` | Urgent Auth Process | `text` |  |  |  |
| Pre-Auth Requirement Rule (ECW-RF-9) | Auth Rule Definition | `typicalLeadDays` | Typical Lead Time (days) | `number` |  |  |  |
| Pre-Auth Requirement Rule (ECW-RF-9) | Auth Rule Definition | `autoSpawnWorkItem` | Auto-Spawn Auth Work Item | `checkbox` |  |  |  |
| Pre-Auth Requirement Rule (ECW-RF-9) | Auth Rule Definition | `ruleNotes` | Rule Notes | `textarea` |  |  |  |

### Prior Authorization — `prior_auth_cf`

Screen: 2 page(s) · 4 section(s) · 22 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Request Details | Patient & Insurance | `patientId` | Patient | `typeahead` | Y |  |  |
| Request Details | Patient & Insurance | `encounterId` | Related Encounter | `text` |  |  |  |
| Request Details | Patient & Insurance | `requestDate` | Request Submitted Date | `date` | Y |  |  |
| Request Details | Patient & Insurance | `payer` | Insurance Payer | `text` | Y |  |  |
| Request Details | Patient & Insurance | `memberId` | Member ID | `text` | Y |  |  |
| Request Details | Patient & Insurance | `groupNumber` | Group Number | `text` |  |  |  |
| Request Details | Authorization Request | `requestType` | Request Type | `select` | Y |  |  |
| Request Details | Authorization Request | `serviceDescription` | Service / Medication Requested | `textarea` | Y |  |  |
| Request Details | Authorization Request | `cptHcpcsCode` | CPT / HCPCS Code | `text` |  |  |  |
| Request Details | Authorization Request | `diagnosisCodes2` | ICD-10 Diagnosis Code(s) | `text` | Y |  |  |
| Request Details | Authorization Request | `urgency2` | Urgency | `select` | Y |  |  |
| Request Details | Authorization Request | `startDate` | Requested Start Date | `date` | Y |  |  |
| Request Details | Authorization Request | `endDate` | Requested End Date | `date` |  |  |  |
| Clinical Justification & Tracking | Clinical Justification | `clinicalJustification` | Clinical Justification | `textarea` | Y |  |  |
| Clinical Justification & Tracking | Clinical Justification | `priorTreatmentsFailed` | Prior Treatments Tried / Failed | `textarea` |  |  |  |
| Clinical Justification & Tracking | Clinical Justification | `supportingDocuments` | Supporting Documents Attached | `textarea` |  |  |  |
| Clinical Justification & Tracking | Authorization Tracking | `authStatus` | Authorization Status | `select` | Y |  |  |
| Clinical Justification & Tracking | Authorization Tracking | `authNumber` | Authorization Number (if approved) | `text` |  |  |  |
| Clinical Justification & Tracking | Authorization Tracking | `approvedDates` | Approved Dates | `text` |  |  |  |
| Clinical Justification & Tracking | Authorization Tracking | `denialReason` | Denial Reason (if denied) | `textarea` |  |  |  |
| Clinical Justification & Tracking | Authorization Tracking | `peerToPeerDate` | Peer-to-Peer Date (if scheduled) | `date` |  |  |  |
| Clinical Justification & Tracking | Authorization Tracking | `expirationDate` | Auth Expiration Date | `date` |  |  |  |

### Provider Billing — `provider_billing_cf`

Screen: 2 page(s) · 2 section(s) · 17 field(s) · UI LIVE · DB BUILT · tables `APPOINTMENTS`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Payer Provider Billing Overrides | Billing ID Override | `payerId` | Payer ID | `text` | Y | payerId |  |
| Payer Provider Billing Overrides | Billing ID Override | `providerId` | Provider ID | `text` | Y | providerId |  |
| Payer Provider Billing Overrides | Billing ID Override | `npi` | NPI | `text` |  | npi |  |
| Payer Provider Billing Overrides | Billing ID Override | `taxId` | Tax ID | `text` |  | taxId |  |
| Payer Provider Billing Overrides | Billing ID Override | `pinNumber` | PIN (HCFA 24J) | `text` |  | pinNumber |  |
| Payer Provider Billing Overrides | Billing ID Override | `groupNumber` | Group Number (HCFA 33) | `text` |  | groupNumber |  |
| Payer Provider Billing Overrides | Billing ID Override | `emcId` | EMC ID | `text` |  | emcId |  |
| Payer Provider Billing Overrides | Billing ID Override | `commercialId` | Commercial ID | `text` |  | commercialId |  |
| Payer Provider Billing Overrides | Billing ID Override | `effectiveDate` | Effective Date | `date` |  | effectiveDate |  |
| Payer Provider Billing Overrides | Billing ID Override | `endDate` | End Date | `date` |  | endDate |  |
| Appointment Provider Overrides | Rendering / Supervising / Pay-To | `appointmentId` | Appointment ID | `text` |  | appointmentId |  |
| Appointment Provider Overrides | Rendering / Supervising / Pay-To | `renderingProviderId` | Rendering Provider | `text` |  | renderingProviderId |  |
| Appointment Provider Overrides | Rendering / Supervising / Pay-To | `supervisorProviderId` | Supervising Provider | `text` |  | supervisorProviderId |  |
| Appointment Provider Overrides | Rendering / Supervising / Pay-To | `payToProviderId` | Pay-To Provider | `text` |  | payToProviderId |  |
| Appointment Provider Overrides | Rendering / Supervising / Pay-To | `renderingName` | Rendering Name | `text` |  | renderingName |  |
| Appointment Provider Overrides | Rendering / Supervising / Pay-To | `supervisorName` | Supervisor Name | `text` |  | supervisorName |  |
| Appointment Provider Overrides | Rendering / Supervising / Pay-To | `payToName` | Pay-To Name | `text` |  | payToName |  |

### Provider Billing — `provider_billing_overrides_cf`

Screen: 1 page(s) · 1 section(s) · 5 field(s) · UI LIVE · DB PARTIAL · tables `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Provider Billing Override | Override | `provider_id` | Provider | `typeahead` |  |  |  |
| Provider Billing Override | Override | `override_type` | Override Type | `select` |  |  |  |
| Provider Billing Override | Override | `override_value` | Override Value | `text` | Y |  |  |
| Provider Billing Override | Override | `effective_date` | Effective Date | `date` |  |  |  |
| Provider Billing Override | Override | `is_active` | Active | `checkbox` |  |  |  |

### Provider Billing IDs — `payer_provider_billing_cf`

Screen: 1 page(s) · 3 section(s) · 15 field(s) · UI LIVE · DB BUILT · tables `APPOINTMENTS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Provider Billing ID Override | Scope | `provider_id` | Provider | `typeahead` |  |  |  |
| Provider Billing ID Override | Scope | `payer_id` | Payer | `typeahead` |  |  |  |
| Provider Billing ID Override | Scope | `service_date_from` | Effective From | `date` |  |  |  |
| Provider Billing ID Override | Scope | `service_date_to` | Effective To | `date` |  |  |  |
| Provider Billing ID Override | Scope | `active` | Active | `checkbox` |  |  |  |
| Provider Billing ID Override | Legacy Billing IDs (HCFA Box 24J/33) | `pin_number` | PIN Number | `text` |  |  |  |
| Provider Billing ID Override | Legacy Billing IDs (HCFA Box 24J/33) | `group_number` | Group Number | `text` |  |  |  |
| Provider Billing ID Override | Legacy Billing IDs (HCFA Box 24J/33) | `emc_provider_id` | EMC Provider ID | `text` |  |  |  |
| Provider Billing ID Override | Legacy Billing IDs (HCFA Box 24J/33) | `commercial_number` | Commercial Number | `text` |  |  |  |
| Provider Billing ID Override | Legacy Billing IDs (HCFA Box 24J/33) | `provider_number` | Provider Number | `text` |  |  |  |
| Provider Billing ID Override | Legacy Billing IDs (HCFA Box 24J/33) | `site_id` | Site ID | `text` |  |  |  |
| Provider Billing ID Override | Billing Overrides | `npi_override` | NPI Override | `text` |  |  |  |
| Provider Billing ID Override | Billing Overrides | `tax_id_override` | Tax ID Override | `text` |  |  |  |
| Provider Billing ID Override | Billing Overrides | `billing_name_override` | Billing Name Override | `text` |  |  |  |
| Provider Billing ID Override | Billing Overrides | `billing_address_override` | Billing Address Override | `textarea` |  |  |  |

### Remittance — `remittance_cf`

Screen: 2 page(s) · 3 section(s) · 23 field(s) · UI LIVE · DB BUILT · tables `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Batch Detail | Batch Information | `remId` | ID | `text` |  |  |  |
| Batch Detail | Batch Information | `remPracticeId` | Practice ID | `text` |  |  |  |
| Batch Detail | Batch Information | `remPayerId` | Payer ID | `text` |  |  |  |
| Batch Detail | Batch Information | `remPayerName` | Payer Name | `text` |  |  |  |
| Batch Detail | Batch Information | `remBatchNumber` | Batch Number | `text` |  |  |  |
| Batch Detail | Batch Information | `remCheckNumber` | Check Number | `text` |  |  |  |
| Batch Detail | Batch Information | `remEftTraceNumber` | EFT Trace Number | `text` |  |  |  |
| Batch Detail | Batch Information | `remBatchDate` | Batch Date | `date` |  |  |  |
| Batch Detail | Batch Information | `remReceivedDate` | Received Date | `date` |  |  |  |
| Batch Detail | Batch Information | `remPaymentMethod` | Payment Method | `select` |  |  |  |
| Batch Detail | Batch Information | `remStatus` | Status | `select` |  |  |  |
| Batch Detail | Amounts | `remTotalAmount` | Total Amount | `text` |  |  |  |
| Batch Detail | Amounts | `remAppliedAmount` | Applied Amount | `text` |  |  |  |
| Batch Detail | Amounts | `remUnappliedAmount` | Unapplied Amount | `text` |  |  |  |
| Batch Detail | Amounts | `remPaidAmount` | Paid Amount | `text` |  |  |  |
| Batch Detail | Amounts | `remAdjustmentAmount` | Adjustment Amount | `text` |  |  |  |
| Batch Detail | Amounts | `remTotalClaims` | Total Claims | `number` |  |  |  |
| Batch Detail | Amounts | `remPostedClaims` | Posted Claims | `number` |  |  |  |
| Batch Detail | Amounts | `remPendingClaims` | Pending Claims | `number` |  |  |  |
| Batch Detail | Amounts | `remEdiFileName` | EDI File Name | `text` |  |  |  |
| Batch Detail | Amounts | `remRecommendedAction` | Recommended Action | `text` |  |  |  |
| Post / Reconcile | Batch Lifecycle | `remActionBatchId` | Batch ID | `text` | Y |  |  |
| Post / Reconcile | Batch Lifecycle | `remActionType` | Action | `select` | Y |  |  |

### Result Charge Rules — `result_charge_rules_cf`

Screen: 1 page(s) · 1 section(s) · 6 field(s) · UI LIVE · DB BUILT

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Lab/Procedure Result Charge Rules | Charge Trigger | `resultType` | Result Type | `select` | Y | resultType |  |
| Lab/Procedure Result Charge Rules | Charge Trigger | `triggerCode` | Trigger Code | `text` |  | triggerCode |  |
| Lab/Procedure Result Charge Rules | Charge Trigger | `cptCode` | CPT Code | `text` | Y | cptCode |  |
| Lab/Procedure Result Charge Rules | Charge Trigger | `icd10Default` | ICD-10 Default | `text` |  | icd10Default |  |
| Lab/Procedure Result Charge Rules | Charge Trigger | `description` | Description | `text` |  | description |  |
| Lab/Procedure Result Charge Rules | Charge Trigger | `units` | Units | `number` |  | units |  |

### Rx Prior Auth — `medication_prior_auth_cf`

Screen: 1 page(s) · 4 section(s) · 19 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Medication Prior Authorization | Patient & Drug | `patientId` | Patient | `typeahead` | Y |  |  |
| Medication Prior Authorization | Patient & Drug | `requestDate` | Request Date | `date` | Y |  |  |
| Medication Prior Authorization | Patient & Drug | `requestingProvider` | Requesting Provider | `typeahead` | Y |  |  |
| Medication Prior Authorization | Patient & Drug | `medicationRequested` | Medication Requested | `text` | Y |  |  |
| Medication Prior Authorization | Patient & Drug | `medicationNDC` | NDC / Drug Code | `text` |  |  |  |
| Medication Prior Authorization | Patient & Drug | `medicationQuantity` | Quantity / Days Supply | `text` |  |  |  |
| Medication Prior Authorization | Insurance | `insurer` | Insurance Plan | `text` | Y |  |  |
| Medication Prior Authorization | Insurance | `paPhone` | PA Phone Number | `text` |  |  |  |
| Medication Prior Authorization | Insurance | `paFax` | PA Fax Number | `text` |  |  |  |
| Medication Prior Authorization | Insurance | `referenceNumber` | PA Reference / Case Number | `text` |  |  |  |
| Medication Prior Authorization | Insurance | `submissionMethod` | Submission Method | `select` |  |  |  |
| Medication Prior Authorization | Clinical Justification | `diagnosis` | Primary Diagnosis (ICD-10) | `text` | Y |  |  |
| Medication Prior Authorization | Clinical Justification | `stepTherapy` | Step Therapy — Prior Drug Trials | `textarea` |  |  |  |
| Medication Prior Authorization | Clinical Justification | `clinicalNotes` | Additional Clinical Notes | `textarea` |  |  |  |
| Medication Prior Authorization | PA Status Tracking | `paStatus` | PA Status | `select` | Y |  |  |
| Medication Prior Authorization | PA Status Tracking | `authNumber` | Authorization Number (if approved) | `text` |  |  |  |
| Medication Prior Authorization | PA Status Tracking | `authStartDate` | Authorization Start Date | `date` |  |  |  |
| Medication Prior Authorization | PA Status Tracking | `authEndDate` | Authorization End Date | `date` |  |  |  |
| Medication Prior Authorization | PA Status Tracking | `denialReason` | Denial Reason (if denied) | `textarea` |  |  |  |

### Secondary Billing — `secondary_billing_cf`

Screen: 0 page(s) · 0 section(s) · 0 field(s) · UI STUB · DB BUILT · tables `CLAIMS`

_No fields declared (nav stub)._

### Sliding Fee — `sliding_fee_cf`

Screen: 2 page(s) · 2 section(s) · 13 field(s) · UI LIVE · DB BUILT · tables `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Sliding Fee Schedule | Schedule Details | `name` | Schedule Name | `text` | Y | name |  |
| Sliding Fee Schedule | Schedule Details | `fplYear` | FPL Year | `number` |  | fplYear |  |
| Sliding Fee Schedule | Schedule Details | `effectiveDate` | Effective Date | `date` |  | effectiveDate |  |
| Sliding Fee Schedule | Schedule Details | `endDate` | End Date | `date` |  | endDate |  |
| Sliding Fee Schedule | Schedule Details | `isDefault` | Set as Default Schedule | `checkbox` |  | isDefault |  |
| Sliding Fee Schedule | Schedule Details | `active` | Active | `checkbox` |  | active |  |
| Sliding Fee Schedule | Schedule Details | `description` | Description | `textarea` |  | description |  |
| Evaluate Patient Discount | Patient Eligibility Inputs | `fplPct` | FPL Percentage (%) | `number` |  | fplPct |  |
| Evaluate Patient Discount | Patient Eligibility Inputs | `familySize` | Family Size | `number` |  | familySize |  |
| Evaluate Patient Discount | Patient Eligibility Inputs | `chargeCategory` | Charge Category | `select` |  | chargeCategory |  |
| Evaluate Patient Discount | Patient Eligibility Inputs | `discountPct` | Discount % | `number` |  | discountPct |  |
| Evaluate Patient Discount | Patient Eligibility Inputs | `flatCopay` | Flat Copay ($) | `text` |  | flatCopay |  |
| Evaluate Patient Discount | Patient Eligibility Inputs | `tierName` | Tier Name | `text` |  | tierName |  |

### Statements — `statements_cf`

Screen: 3 page(s) · 5 section(s) · 23 field(s) · UI LIVE · DB BUILT · tables `CLAIMS`, `PATIENTS`, `PATIENT_STATEMENTS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Statements | Filter | `stmtPatientId` | Patient ID | `text` |  |  |  |
| Statements | Filter | `stmtPracticeId` | Practice ID | `text` |  |  |  |
| Statements | Statement Summary | `stmtId` | Statement ID | `text` |  |  |  |
| Statements | Statement Summary | `stmtPatientName` | Patient Name | `text` |  |  |  |
| Statements | Statement Summary | `stmtNumber` | Statement Number | `text` |  |  |  |
| Statements | Statement Summary | `stmtFromDate` | From Date | `date` |  |  |  |
| Statements | Statement Summary | `stmtToDate` | To Date | `date` |  |  |  |
| Statements | Statement Summary | `stmtTotalCharges` | Total Charges | `text` |  |  |  |
| Statements | Statement Summary | `stmtTotalPayments` | Total Payments | `text` |  |  |  |
| Statements | Statement Summary | `stmtTotalAdjustments` | Total Adjustments | `text` |  |  |  |
| Statements | Statement Summary | `stmtTotalDue` | Total Due | `text` |  |  |  |
| Statements | Statement Summary | `stmtStatus` | Status | `select` |  |  |  |
| Statements | Statement Summary | `stmtDeliveryMethod` | Delivery Method | `select` |  |  |  |
| Statements | Statement Summary | `stmtSentAt` | Sent At | `text` |  |  |  |
| Statements | Statement Summary | `stmtGeneratedAt` | Generated At | `text` |  |  |  |
| Generate Statement | Generation Parameters | `stmtGenPatientId` | Patient ID | `text` | Y |  |  |
| Generate Statement | Generation Parameters | `stmtGenFromDate` | From Date (yyyy-MM-dd) | `date` |  |  |  |
| Generate Statement | Generation Parameters | `stmtGenToDate` | To Date (yyyy-MM-dd) | `date` |  |  |  |
| Batch Generate | Batch Parameters | `stmtBatchPracticeId` | Practice ID | `text` | Y |  |  |
| Batch Generate | Batch Parameters | `stmtBatchFromDate` | From Date (yyyy-MM-dd) | `date` |  |  |  |
| Batch Generate | Batch Parameters | `stmtBatchToDate` | To Date (yyyy-MM-dd) | `date` |  |  |  |
| Batch Generate | Batch Parameters | `stmtBatchMinBalance` | Minimum Balance | `number` |  |  |  |
| Batch Generate | Batch Result | `stmtBatchCount` | Statements Generated | `number` |  |  |  |

### Superbill — `superbill_cf`

Screen: 1 page(s) · 4 section(s) · 24 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLAIMS`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Superbill / Charge Entry | Encounter | `patientId` | Patient | `typeahead` | Y |  |  |
| Superbill / Charge Entry | Encounter | `encounterId` | Encounter ID | `text` | Y |  |  |
| Superbill / Charge Entry | Encounter | `dos` | Date of Service | `date` | Y |  |  |
| Superbill / Charge Entry | Encounter | `renderingProvider` | Rendering Provider | `typeahead` | Y |  |  |
| Superbill / Charge Entry | Encounter | `facilityId` | Facility / POS | `text` |  |  |  |
| Superbill / Charge Entry | Diagnoses (ICD-10) | `dx1` | Dx 1 (Primary) | `typeahead` | Y |  |  |
| Superbill / Charge Entry | Diagnoses (ICD-10) | `dx2` | Dx 2 | `typeahead` |  |  |  |
| Superbill / Charge Entry | Diagnoses (ICD-10) | `dx3` | Dx 3 | `typeahead` |  |  |  |
| Superbill / Charge Entry | Diagnoses (ICD-10) | `dx4` | Dx 4 | `typeahead` |  |  |  |
| Superbill / Charge Entry | Procedure Codes (CPT) | `cpt1` | CPT 1 | `typeahead` | Y |  |  |
| Superbill / Charge Entry | Procedure Codes (CPT) | `cpt1Modifier` | CPT 1 Modifier | `text` |  |  |  |
| Superbill / Charge Entry | Procedure Codes (CPT) | `cpt1Units` | CPT 1 Units | `number` |  |  |  |
| Superbill / Charge Entry | Procedure Codes (CPT) | `cpt1Dx` | CPT 1 Pointing Dx | `text` |  |  |  |
| Superbill / Charge Entry | Procedure Codes (CPT) | `cpt1Charge` | CPT 1 Charge ($) | `number` |  |  |  |
| Superbill / Charge Entry | Procedure Codes (CPT) | `cpt2` | CPT 2 | `typeahead` |  |  |  |
| Superbill / Charge Entry | Procedure Codes (CPT) | `cpt2Modifier` | CPT 2 Modifier | `text` |  |  |  |
| Superbill / Charge Entry | Procedure Codes (CPT) | `cpt2Units` | CPT 2 Units | `number` |  |  |  |
| Superbill / Charge Entry | Procedure Codes (CPT) | `cpt2Charge` | CPT 2 Charge ($) | `number` |  |  |  |
| Superbill / Charge Entry | Procedure Codes (CPT) | `cpt3` | CPT 3 | `typeahead` |  |  |  |
| Superbill / Charge Entry | Procedure Codes (CPT) | `cpt3Charge` | CPT 3 Charge ($) | `number` |  |  |  |
| Superbill / Charge Entry | Billing Details | `placeOfService` | Place of Service | `select` |  |  |  |
| Superbill / Charge Entry | Billing Details | `referringProviderId` | Referring Provider | `typeahead` |  |  |  |
| Superbill / Charge Entry | Billing Details | `copayCollected` | Copay Collected ($) | `number` |  |  |  |
| Superbill / Charge Entry | Billing Details | `chargeStatus` | Charge Status | `select` |  |  |  |

### Visit Type Charges — `visit_type_charges`

Screen: 2 page(s) · 2 section(s) · 20 field(s) · UI LIVE · DB BUILT · tables `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Visit Type Charges | vtcListSection | `vtcId` | ID | `text` |  |  |  |
| Visit Type Charges | vtcListSection | `vtcVisitTypeCode` | Visit Type Code | `text` |  |  |  |
| Visit Type Charges | vtcListSection | `vtcVisitTypeName` | Visit Type Name | `text` |  |  |  |
| Visit Type Charges | vtcListSection | `vtcCptCode` | CPT Code | `text` |  |  |  |
| Visit Type Charges | vtcListSection | `vtcDefaultFee` | Default Fee | `text` |  |  |  |
| Visit Type Charges | vtcListSection | `vtcUnits` | Units | `text` |  |  |  |
| Visit Type Charges | vtcListSection | `vtcPosCode` | POS Code | `text` |  |  |  |
| Visit Type Charges | vtcListSection | `vtcActive` | Active | `text` |  |  |  |
| Visit Type Charge Details | vtcEditSection | `vtcEditPracticeId` | Practice ID | `text` | Y |  |  |
| Visit Type Charge Details | vtcEditSection | `vtcEditVisitTypeCode` | Visit Type Code | `text` | Y |  |  |
| Visit Type Charge Details | vtcEditSection | `vtcEditVisitTypeName` | Visit Type Name | `text` | Y |  |  |
| Visit Type Charge Details | vtcEditSection | `vtcEditCptCode` | CPT Code | `text` |  |  |  |
| Visit Type Charge Details | vtcEditSection | `vtcEditIcd10Default` | ICD-10 Default | `text` |  |  |  |
| Visit Type Charge Details | vtcEditSection | `vtcEditDefaultFee` | Default Fee | `text` |  |  |  |
| Visit Type Charge Details | vtcEditSection | `vtcEditUnits` | Units | `text` |  |  |  |
| Visit Type Charge Details | vtcEditSection | `vtcEditModifiers` | Modifiers | `text` |  |  |  |
| Visit Type Charge Details | vtcEditSection | `vtcEditRevenueCode` | Revenue Code | `text` |  |  |  |
| Visit Type Charge Details | vtcEditSection | `vtcEditPosCode` | POS Code | `text` |  |  |  |
| Visit Type Charge Details | vtcEditSection | `vtcEditDescription` | Description | `textarea` |  |  |  |
| Visit Type Charge Details | vtcEditSection | `vtcEditActive` | Active | `select` |  |  |  |

## Endocrinology

### Acromegaly — `endocrinology_acromegaly_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Acromegaly — Diagnosis, Surgery, and Somatostatin Analog Therapy | Acromegaly Features, Diagnosis, and Imaging | `acro_f1` | Acromegaly Evaluation: EPIDEMIOLOGY (3-4 PER MILLION PREVALENCE; DIAGNOSIS DELAYED AVERAGE 10 YEARS; INSIDIOUS ONSET; PATHOPHYSIOLOGY (EXCESS GROWTH HORMONE GH SECRETION; PITUITARY GH-SECRETING ADENOMA 98 pct; ECTOPIC GHRH RARE; GH STIMULATES IGF-1 LIVER; IGF-1 MEDIATES TISSUE EFFECTS; CLINICAL FEATURES SOFT TISSUE (ACRAL ENLARGEMENT: HANDS FEET SHOE RING SIZE INCREASE; FACIAL CHANGES: FRONTAL BOSSING PROGNATHISM JAW PROTRUSION; MACROGLOSSIA LARGE TONGUE; THICKENED SKIN; OILY SKIN HYPERHIDROSIS EXCESS SWEATING; HYPERSEBORRHEA; COARSENING FACIAL FEATURES; VISCERAL (CARDIOMEGALY: BIVENTRICULAR; LV HYPERTROPHY; DIASTOLIC DYSFUNCTION; ARRHYTHMIAS; CARDIOMYOPATHY; GOITER MULTINODULAR; HEPATOMEGALY SPLENOMEGALY; METABOLIC EFFECTS (DIABETES MELLITUS 20-50 pct; INSULIN RESISTANCE GH ANTAGONIZES INSULIN; HYPERTENSION; HYPERCALCIURIA; HYPERLIPIDEMIA; MUSCULOSKELETAL (ARTHROPATHY OSTEOARTHRITIS MAJOR MORBIDITY; CARPAL TUNNEL SYNDROME BILATERAL; KYPHOSIS VERTEBRAL FRACTURES; MYOPATHY PROXIMAL WEAKNESS; NEUROLOGICAL (HEADACHE PITUITARY MASS; VISUAL FIELD DEFECTS BITEMPORAL HEMIANOPIA; CRANIAL NERVE PALSIES; OBSTRUCTIVE SLEEP APNEA TONGUE SOFT TISSUE; SOMATOTROPINOMAS BENIGN MALIGANT RARE; COLORECTAL CANCER INCREASED RISK; DIAGNOSIS (SERUM IGF-1 ELEVATED AGE GENDER MATCHED; OGTT ORAL GLUCOSE TOLERANCE TEST: 75g GLUCOSE GH MEASURED; NORMAL GH SUPPRESSES UNDER 0.4 ng/mL; ACROMEGALY GH FAILS TO SUPPRESS; MRI PITUITARY ADENOMA: MACROADENOMA OVER 10 mm) | `text` |  |  |  |
| Acromegaly — Diagnosis, Surgery, and Somatostatin Analog Therapy | Acromegaly Features, Diagnosis, and Imaging | `acro_f2` | Surgery Medical Therapy and Long-Term Monitoring | `select` |  |  |  |

### Acromegaly (Advanced) — `endocrinology_acromegaly_depth_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Acromegaly — Diagnosis, Surgery, SSA, Pegvisomant, Comorbidities | Biochemical Diagnosis and Imaging | `ige_criteria` | IGF-1 and GH Criteria for Acromegaly (ACROMEGALY: GH excess from pituitary adenoma (99%); ectopic GHRH (rare: neuroendocrine tumor); CLINICAL: acral enlargement; prognathism; macroglossia; coarsening features; ring size increase; soft tissue + bone changes; SYMPTOMS: headache; visual field defects (bitemporal hemianopia); hyperhidrosis; sleep apnea; arthropathy; carpal tunnel syndrome; BIOCHEMICAL DIAGNOSIS: SERUM IGF-1 (SOMATOMEDIN C): ELEVATED above age/sex normal = screening test; IGF-1 reflects integrated GH secretion; ORAL GLUCOSE TOLERANCE TEST (OGTT): 75g glucose; measure GH at 0, 30, 60, 90, 120 min; NORMAL GH NADIR: <1 ng/mL (ultrasensitive assay: <0.4 ng/mL); ACROMEGALY: GH does NOT suppress to <1 ng/mL; DIAGNOSTIC CRITERIA: elevated IGF-1 + failure of GH suppression to <1 ng/mL on OGTT; RANDOM GH: NOT useful (pulsatile; fluctuates); IMAGING: MRI PITUITARY with gadolinium: identify adenoma size and location; MICROADENOMA: <10 mm; MACROADENOMA: >=10 mm; suprasellar extension; cavernous sinus invasion; ECTOPIC GHRH: chest CT + abdominal CT (NETs); measure plasma GHRH level; BIOCHEMICAL CONTROL DEFINITION: IGF-1 normal (age/sex) + random GH <1 ng/mL (or mean GH <2.5 ng/mL on 5-point GH day curve); DISEASE ACTIVITY MONITORING: IGF-1 Q6 months (after therapy) | `text` |  |  |  |
| Acromegaly — Diagnosis, Surgery, SSA, Pegvisomant, Comorbidities | Biochemical Diagnosis and Imaging | `comorbidities` | Acromegaly Comorbidities and Surveillance Protocol | `select` |  |  |  |
| Acromegaly — Diagnosis, Surgery, SSA, Pegvisomant, Comorbidities | Treatment — Surgery, SSA, and Medical Therapy | `surgery_ssa` | Pituitary Surgery and Somatostatin Analogues (TRANSSPHENOIDAL SURGERY (TSS): FIRST-LINE for resectable tumors; REMISSION RATES: microadenoma 80-90%; macroadenoma without cavernous invasion 40-60%; cavernous sinus invasion: <40%; EXPERIENCED PITUITARY NEUROSURGEON: critical for outcomes; REMISSION CRITERIA post-op (at 12 weeks): IGF-1 normal + GH <1 on OGTT; REOPERATION: if residual/recurrent after first surgery; RADIATION THERAPY: stereotactic radiosurgery (SRS, Gamma Knife): residual/recurrent not controlled by surgery + medications; latency 2-10 years; hypopituitarism risk increases over time; FRACTIONATED RADIOTHERAPY: reserved for larger volumes; long-term hypopituitarism; SOMATOSTATIN ANALOGUES (SSA): OCTREOTIDE LAR (Sandostatin LAR): 20-30 mg IM monthly; LANREOTIDE AUTOGEL (Somatuline): 60-120 mg SC monthly; MECHANISM: sst2 receptor predominant; GH secretion inhibition; IGF-1 normalization; EFFICACY: GH control 50-60%; IGF-1 normalization 40-60%; TUMOR REDUCTION: 30-40%; use pre-op (debulking) or post-op adjuvant; SIDE EFFECTS: gallstones (biliary sludge); GI intolerance; bradycardia; hyperglycemia (short-term after injection); MONITORING: IGF-1 + GH Q3 months (titration); Q6 months (stable); liver function; glucose; PASIREOTIDE LAR (Signifor): pan-sst receptor (sst1-3,5); FDA for acromegaly inadequately controlled by SSA; 40-60 mg monthly; EFFICACY: superior GH/IGF-1 control vs. octreotide LAR; CAUTION: high risk hyperglycemia (45%); glucose monitoring + metformin | `text` |  |  |  |
| Acromegaly — Diagnosis, Surgery, SSA, Pegvisomant, Comorbidities | Treatment — Surgery, SSA, and Medical Therapy | `pegvisomant` | Pegvisomant and Combination Medical Therapy | `select` |  |  |  |

### Addison Disease — `endocrinology_addison_disease_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Addison Disease Primary Adrenal Insufficiency — Diagnosis and Replacement Therapy | Diagnosis and Etiology | `add_f1` | Addison Disease Evaluation: EPIDEMIOLOGY (100-140 CASES PER MILLION; RARE CONDITION HIGH DIAGNOSTIC DELAY; FEMALE PREDOMINANCE AUTOIMMUNE; EQUAL SEX TUBERCULOSIS CAUSE; CATEGORIES PRIMARY ADRENAL INSUFFICIENCY (CORTEX ITSELF DESTROYED; ALDOSTERONE AND CORTISOL BOTH DEFICIENT; AUTOIMMUNE 70-90 pct DEVELOPED COUNTRIES: 21-HYDROXYLASE AUTOANTIBODIES POSITIVE 90 pct; ASSOCIATED OTHER AUTOIMMUNE: TYPE 1 DIABETES HASHIMOTO VITILIGO SLE; AUTOIMMUNE POLYGLANDULAR SYNDROME APS1 APECED: HYPOPARATHYROIDISM MUCOCUTANEOUS CANDIDIASIS ADDISON; APS2 SCHMIDT: ADDISON PLUS THYROID Plus/Or TYPE 1 DIABETES; TUBERCULOSIS Most Common WORLDWIDE; GRANULOMATOUS DISEASES HISTOPLASMA COCCIDIOIDES SARCOID; BILATERAL ADRENAL HEMORRHAGE (WATERHOUSE-FRIDERICHSEN MENINGOCOCCAL; HEPARIN-INDUCED THROMBOCYTOPENIA ANTIPHOSPHOLIPID; ADRENAL METASTASIS: LUNG BREAST COLON MELANOMA; USUALLY OVER 90 pct DESTRUCTION Before Failure; BILATERAL ADRENALECTOMY; HIV CYTOMEGALOVIRUS CMV; MEDICATIONS (ETOMIDATE INHIBITS STEROIDOGENESIS; MITOTANE ADRENOLYTIC; AZOLE ANTIFUNGALS FLUCONAZOLE KETOCONAZOLE; MIFEPRISTONE GLUCOCORTICOID RECEPTOR ANTAGONIST; RIFAMPIN INCREASES CORTISOL METABOLISM RELATIVE DEFICIENCY; CLINICAL FEATURES (FATIGUE MOST COMMON; WEIGHT LOSS ANOREXIA; NAUSEA VOMITING ABDOMINAL PAIN; SALT CRAVING ALDOSTERONE DEFICIENCY PRIMARY ONLY; HYPERPIGMENTATION ACTH EXCESS PRIMARY ONLY (ELBOWS KNUCKLES BUCCAL MUCOSA SKIN FOLDS SCARS; ORTHOSTATIC HYPOTENSION; MUSCLE WEAKNESS ARTHRALGIAS; HYPOGLYCEMIA ESPECIALLY STRESS; SECONDARY PAI: HYPOPITUITARISM ACTH DEFICIENCY NO HYPERPIGMENTATION NO ALDOSTERONE DEFICIENCY) | `text` |  |  |  |
| Addison Disease Primary Adrenal Insufficiency — Diagnosis and Replacement Therapy | Diagnosis and Etiology | `add_f2` | Diagnosis Testing and Replacement Therapy | `select` |  |  |  |

### Adrenal Crisis / Pheo — `endocrinology_adrenal_crisis_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Adrenal Crisis and Pheochromocytoma Assessment | Adrenal Crisis Recognition and Treatment | `trigger` | Adrenal Crisis Precipitant | `select` |  |  |  |
| Adrenal Crisis and Pheochromocytoma Assessment | Adrenal Crisis Recognition and Treatment | `treatment_crisis` | Adrenal Crisis Treatment (hydrocortisone 100 mg IV bolus IMMEDIATELY without waiting for cortisol result; 50-100 mg q6-8h or continuous infusion 200 mg/24h; IV NS 1-2L fluid resuscitation; mineralocorticoid not needed if hydrocortisone >50 mg/day) | `text` |  |  |  |
| Adrenal Crisis and Pheochromocytoma Assessment | Pheochromocytoma / Paraganglioma | `pheo_presentation` | Presentation | `select` |  |  |  |
| Adrenal Crisis and Pheochromocytoma Assessment | Pheochromocytoma / Paraganglioma | `preop_pheo` | Pre-operative Preparation for Resection (phenoxybenzamine (non-selective alpha blockade) 10-40 mg BID starting 2 weeks before surgery; OR selective alpha-1 blocker: doxazosin/terazosin; maintain high sodium intake; add beta-blocker ONLY after alpha-blockade established; laparoscopic adrenalectomy preferred) | `text` |  |  |  |

### Adrenal Disorders — `endocrinology_adrenal_disorders_cf`

Screen: 1 page(s) · 2 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Adrenal Disorders: Cushing Syndrome Workup, Treatment, and Adrenal Insufficiency | Cushing Syndrome: Screening, Differential Diagnosis, and Localization | `cushing_screen` | Cushing Screening: UFC Above 4x ULN, LNSC Above 145 ng/dL x2, 1mg DST Cortisol Above 1.8 mcg/dL; ACTH-Dependent vs Independent; CD IPSS CRH Stimulation | `select` |  |  |  |
| Adrenal Disorders: Cushing Syndrome Workup, Treatment, and Adrenal Insufficiency | Cushing Syndrome: Screening, Differential Diagnosis, and Localization | `cushing_localize` | Cushing Localization: Plasma ACTH, CRH Stimulation, IPSS Central/Peripheral Ratio, Pituitary MRI, CT Chest/Abdomen for Ectopic -- CUSHING LOCALIZATION AFTER CONFIRMING HYPERCORTISOLISM: STEP 1 [ACTH-DEPENDENT vs INDEPENDENT]: PLASMA ACTH [9 AM; ACTH ABOVE 20 pg/mL = ACTH-DEPENDENT [CD OR ECTOPIC]; ACTH BELOW 5 pg/mL = ACTH-INDEPENDENT [ADRENAL]; ACTH 5-20 = INDETERMINATE [REPEAT + HIGH-DOSE DST]]; HIGH-DOSE DST [8 mg OVERNIGHT; CD: CORTISOL SUPPRESSES 50% FROM BASELINE [80-90% SENSITIVITY]; ECTOPIC: NO SUPPRESSION; ADRENAL: NO SUPPRESSION [AUTONOMOUS]]; STEP 2 ACTH-DEPENDENT [PITUITARY vs ECTOPIC]: PITUITARY MRI [GADOLINIUM; THIN CUTS; 3T; 60-80% DETECT MICROADENOMA; NEGATIVE MRI DOES NOT EXCLUDE CD; DYNAMIC PITUITARY MRI [SPOILED GRADIENT RECALLED ECHO]]; INFERIOR PETROSAL SINUS SAMPLING [IPSS; GOLD STANDARD DIFFERENTIAL DIAGNOSIS CD vs ECTOPIC]: BILATERAL SIMULTANEOUS IPSS BEFORE + AFTER CRH 100 mcg IV; CENTRAL/PERIPHERAL ACTH RATIO: ABOVE 2 BASAL or ABOVE 3 POST-CRH = CD [SENSITIVITY 95%; SPECIFICITY 100%]; BELOW 2 = ECTOPIC; LATERALIZATION [SIDE WITH HIGHER ACTH = IPSILATERAL ADENOMA; GUIDES SURGEON BUT NOT DEFINITIVE]; ECTOPIC ACTH SEARCH [IF IPSS SUGGESTS ECTOPIC]: 68-Ga DOTATATE PET/CT [SOMATOSTATIN RECEPTOR IMAGING; MOST SENSITIVE FOR CARCINOID; SENSITIVITY 70-90%]; CT CHEST/ABDOMEN/PELVIS; WHOLE BODY MRI; IN-111 OCTREOTIDE SCAN [LESS SENSITIVE THAN DOTATATE PET]; BRONCHOSCOPY; THYROID ULTRASOUND [MEDULLARY]; STEP 3 ACTH-INDEPENDENT [ADRENAL LOCALIZATION]: CT ADRENAL [NON-CONTRAST; Hounsfield UNITS ABOVE 10 = SUSPICIOUS; BELOW 10 + RAPID WASHOUT = BENIGN ADENOMA; LARGE ABOVE 4 cm = ACC CONCERN]; ADRENOCORTICAL CARCINOMA [ACC; SUSPECT: SIZE ABOVE 4-6 cm; HETEROGENEOUS; INVASION; HIGH UNENHANCED HU; SERUM ANDROGENS + CORTISOL + ESTROGENS ELEVATED; MITOTANE [ADRENOLYTIC; ADJUVANT AFTER SURGERY; BLOOD LEVEL MONITORING 14-20 mg/L]; EDP-M [ETOPOSIDE-DOXORUBICIN-CISPLATIN + MITOTANE FIRST-LINE METASTATIC ACC]; PRIMARY PIGMENTED NODULAR ADRENOCORTICAL DISEASE [PPNAD; CARNEY COMPLEX; PRKAR1A MUTATION; BILATERAL MICRONODULAR; PARADOXICAL CORTISOL RISE ON 8 mg DST [UNUSUAL]; BILATERAL ADRENALECTOMY]; TREATMENT CUSHING: CUSHING DISEASE [FIRST-LINE: TRANSSPHENOIDAL SURGERY [TSS; REMISSION 70-90% IN MICROADENOMA; 50-70% MACROADENOMA]; POSTOPERATIVE CORTISOL BELOW 2 mcg/dL = REMISSION; CORTISOL MONITORING 8 AM; HPA AXIS RECOVERY TAKES 6-12 MONTHS; RECURRENCE 15-25%; SECOND-LINE: REPEAT TSS; RADIOSURGERY [GAMMA KNIFE; SRS; 60-70% CONTROL AT 5 YEARS; DELAYED]; BILATERAL ADRENALECTOMY [IMMEDIATE CURE; NELSON SYNDROME [PITUITARY EXPANSION POST-ADRENALECTOMY; QUARTERLY MRI]; MEDICATIONS [BRIDGE OR INOPERABLE]]; MEDICAL THERAPY: OSILODROSTAT [ISTURISA; 11-BETA HYDROXYLASE INHIBITOR; 2-7 mg BID; LINC TRIALS NEJM 2020 + NEJM 2022: UFC NORMALIZATION 67-71%; FDA 2020]; LEVOKETOCONAZOLE [RECORLEV; STRONGER 11B-HYDROXYLASE + OTHER STEROIDOGENESIS BLOCKADE; 150-600 mg BID; LOGICS TRIAL FDA 2021]; KETOCONAZOLE [REPURPOSED; ADRENAL INHIBITOR; LIVER TOXICITY; 200-400 mg BID-TID; MONITOR LFTs; FDA WARNING HEPATOTOXICITY]; METYRAPONE [11B-HYDROXYLASE INHIBITOR; 250-1000 mg TID-QID; RAPID ONSET; HYPOKALEMIA; HIRSUTISM; DIZINESS]; MIFEPRISTONE [Korlym; GLUCOCORTICOID RECEPTOR ANTAGONIST; 300-1200 mg QD; DOES NOT LOWER CORTISOL [GR BLOCKED]; ONLY AGENT TARGETING GR NOT CORTISOL SYNTHESIS; USEFUL WHEN CORTISOL NOT MEASURABLE FOR MONITORING; FDA 2012 CUSHING-ASSOCIATED HYPERGLYCEMIA; ABORTIFACIENT; ADRENAL INSUFFICIENCY RISK; HYPOKALEMIA] | `text` |  |  |  |
| Adrenal Disorders: Cushing Syndrome Workup, Treatment, and Adrenal Insufficiency | Adrenal Insufficiency: Primary, Secondary, and Adrenal Crisis | `ai_dx` | Primary AI Addison Disease: ACTH-Stimulation Test Cortisol Below 18-20 mcg/dL, Autoimmune 21-OH Antibodies, Secondary: Low ACTH Low Cortisol, Tertiary: Exogenous Steroids | `select` |  |  |  |
| Adrenal Disorders: Cushing Syndrome Workup, Treatment, and Adrenal Insufficiency | Adrenal Insufficiency: Primary, Secondary, and Adrenal Crisis | `ai_treatment` | AI Replacement: Hydrocortisone 15-25mg/day AM/PM, Fludrocortisone PAI, Sick-Day Doubling Rule, Adrenal Crisis IV Hydrocortisone 100mg -- ADRENAL INSUFFICIENCY TREATMENT: GLUCOCORTICOID REPLACEMENT: HYDROCORTISONE [HC; PREFERRED; MOST PHYSIOLOGIC; CORTEF; 15-25 mg/DAY IN 2-3 DIVIDED DOSES [AM LARGER DOSE MIMICS CIRCADIAN RHYTHM]: MORNING [AM; 8-10 mg; TWO THIRDS TOTAL DAILY DOSE]; MID-DAY [2-4 PM; SMALLER DOSE]; EVENING DOSE AVOIDED [INSOMNIA; AVOID ABOVE 4 PM IN MOST]; ALTERNATIVE DOSING APPROACHES [MODIFIED-RELEASE HC: ONCE-DAILY CHRONOCORT/PLENADREN; MORE PHYSIOLOGIC CIRCADIAN RELEASE]; PREDNISONE [ALTERNATIVE; LONGER-ACTING; ONCE-DAILY DOSING 5-7.5 mg; LESS PHYSIOLOGIC; LESS CONTROL; DEXAMETHASONE [NOT PREFERRED; VERY POTENT; DIFFICULT TITRATION; IMMUNE SUPPRESSION]]; MINERALOCORTICOID REPLACEMENT [ONLY PAI; SECONDARY AND TERTIARY AI DO NOT NEED]: FLUDROCORTISONE [FLORINEF; 0.05-0.2 mg QD AM; SODIUM RETENTION + POTASSIUM EXCRETION; ADEQUACY MONITORING: BP ORTHOSTATIC; POTASSIUM; RENIN LEVEL [TARGET UPPER NORMAL RANGE]; EDEMA; HYPERTENSION = OVER-REPLACEMENT; HYPONATREMIA + HIGH RENIN = UNDER-REPLACEMENT]; DHEA SUPPLEMENTATION [DEHYDROEPIANDROSTERONE; 25-50 mg QD; PAI; IMPROVES LIBIDO; ENERGY; MOOD IN WOMEN [ENDOCRINE SOCIETY RECOMMENDS CONSIDERATION]; NOT ROUTINE]; SICK-DAY RULES [CRITICAL PATIENT EDUCATION]: MINOR ILLNESS [FEVER; NAUSEA; VOMITING]: DOUBLE DOSE HYDROCORTISONE [x2 USUAL DAILY DOSE FOR 3 DAYS; IF IMPROVING: RETURN TO NORMAL; IF NOT IMPROVING: SEEK CARE]; GI ILLNESS WITH VOMITING [CANNOT TAKE ORAL HC; PARENTERAL: IM HYDROCORTISONE SELF-INJECTION KIT [100 mg IM]; ER VISIT IMMEDIATELY]; FASTING/PROCEDURES [PRE-SEDATION: DOUBLE DOSE; MINOR SURGERY UNDER LOCAL: DOUBLE DOSE; MAJOR SURGERY: STRESS DOSE STEROIDS]; EXERCISE [PROLONGED ENDURANCE: EXTRA HC 5-10 mg 30 MIN BEFORE]; PATIENT EDUCATION: MEDICAL ALERT BRACELET; IM HYDROCORTISONE KIT; EDUCATE FAMILY MEMBER TO ADMINISTER]; ADRENAL CRISIS [ACUTE ADRENAL INSUFFICIENCY; LIFE-THREATENING EMERGENCY]: PRECIPITANTS [ANY PHYSIOLOGIC STRESS; INFECTION [#1]; SURGERY; TRAUMA; GI ILLNESS; STOPPING STEROIDS ABRUPTLY; UNDIAGNOSED AI + STRESS]; CLINICAL FEATURES [HYPOTENSION; SHOCK; VOMITING; ABDOMINAL PAIN; HYPOGLYCEMIA; CONFUSION; HYPONATREMIA; HYPERKALEMIA [PAI]]; TREATMENT [DO NOT DELAY FOR DIAGNOSTIC CONFIRMATION]: IV/IM HYDROCORTISONE 100 mg BOLUS THEN 200-300 mg/DAY CONTINUOUS OR Q6H BOLUSES; IV FLUID RESUSCITATION [NS RAPIDLY; 1-2 L INITIAL BOLUS]; GLUCOSE [DEXTROSE FOR HYPOGLYCEMIA]; TREAT PRECIPITANT [ANTIBIOTICS FOR INFECTION]; FLUDROCORTISONE [NOT NEEDED DURING CRISIS WHILE HC ABOVE 50 mg/DAY = SUFFICIENT MINERALOCORTICOID EFFECT]; TAPER TO MAINTENANCE OVER 1-3 DAYS AS TOLERATING PO; MONITORING [PLASMA GLUCOSE; ELECTROLYTES; BP EVERY 2-4H]; BILATERAL ADRENAL HEMORRHAGE [ACUTE; CT DIAGNOSTIC; IMMEDIATE STRESS-DOSE STEROIDS; ICU] | `text` |  |  |  |
| Adrenal Disorders: Cushing Syndrome Workup, Treatment, and Adrenal Insufficiency | Adrenal Insufficiency: Primary, Secondary, and Adrenal Crisis | `adrenal_notes` | Adrenal Disorders Management Notes and Endocrinology/Neurosurgery/Surgery/Oncology/Radiology/Pharmacy/Nursing/Patient Education Coordination | `textarea` |  |  |  |

### Adrenal Incidentaloma — `adrenal_incidentaloma_cf`

Screen: 1 page(s) · 3 section(s) · 8 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Adrenal Incidentaloma Evaluation | Imaging Characteristics | `size_cm` | Size (cm) | `number` |  |  |  |
| Adrenal Incidentaloma Evaluation | Imaging Characteristics | `hu_unenhanced` | CT Attenuation Unenhanced (HU) | `number` |  |  |  |
| Adrenal Incidentaloma Evaluation | Imaging Characteristics | `imaging_characteristic` | Primary Imaging Characteristic | `select` |  |  |  |
| Adrenal Incidentaloma Evaluation | Hormonal Workup | `overnight_dex` | 1mg Overnight Dexamethasone Suppression Test | `select` |  |  |  |
| Adrenal Incidentaloma Evaluation | Hormonal Workup | `plasma_metanephrines` | Plasma Metanephrines (rule out pheo) | `select` |  |  |  |
| Adrenal Incidentaloma Evaluation | Hormonal Workup | `aldosterone_renin` | Aldosterone/Renin Ratio (if hypertensive) | `select` |  |  |  |
| Adrenal Incidentaloma Evaluation | Management | `management_plan` | Management Plan | `select` |  |  |  |
| Adrenal Incidentaloma Evaluation | Management | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Adrenal Incidentaloma Evaluation — `endocrinology_adrenal_incidentaloma_cf`

Screen: 1 page(s) · 3 section(s) · 17 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Adrenal Incidentaloma Evaluation | Imaging Characteristics | `ai_discovery` | How Discovered | `select` |  |  |  |
| Adrenal Incidentaloma Evaluation | Imaging Characteristics | `ai_laterality` | Laterality | `select` |  |  |  |
| Adrenal Incidentaloma Evaluation | Imaging Characteristics | `ai_size` | Lesion Size (cm) — largest diameter on axial imaging; lesions above 4 cm have higher malignancy risk | `text` |  |  |  |
| Adrenal Incidentaloma Evaluation | Imaging Characteristics | `ai_hounsfield` | Attenuation on Non-Contrast CT (Hounsfield Units, HU) — below 10 HU = lipid-rich adenoma (benign, no further imaging needed); above 10 HU = lipid-poor, requires washout study | `text` |  |  |  |
| Adrenal Incidentaloma Evaluation | Imaging Characteristics | `ai_washout` | CT Washout Protocol (if HU above 10) | `select` |  |  |  |
| Adrenal Incidentaloma Evaluation | Imaging Characteristics | `ai_mri` | MRI Characteristics (if performed) | `select` |  |  |  |
| Adrenal Incidentaloma Evaluation | Imaging Characteristics | `ai_fdg_pet` | FDG-PET Findings (if performed) | `select` |  |  |  |
| Adrenal Incidentaloma Evaluation | Imaging Characteristics | `ai_known_malignancy` | History of Known Malignancy | `select` |  |  |  |
| Adrenal Incidentaloma Evaluation | Hormonal Evaluation | `ai_cortisol_dst` | Cortisol Autonomy — 1mg Overnight Dexamethasone Suppression Test (ODST) | `select` |  |  |  |
| Adrenal Incidentaloma Evaluation | Hormonal Evaluation | `ai_pheochromocytoma` | Pheochromocytoma Evaluation (MUST rule out before ANY adrenal biopsy or surgery) | `select` |  |  |  |
| Adrenal Incidentaloma Evaluation | Hormonal Evaluation | `ai_hyperaldosteronism` | Primary Hyperaldosteronism Evaluation (if hypertensive) | `select` |  |  |  |
| Adrenal Incidentaloma Evaluation | Hormonal Evaluation | `ai_androgen` | Androgen / Estrogen Excess (if mass above 4 cm or virilization / feminization) | `select` |  |  |  |
| Adrenal Incidentaloma Evaluation | Management Decision | `ai_biopsy` | Adrenal Biopsy (rarely indicated) | `select` |  |  |  |
| Adrenal Incidentaloma Evaluation | Management Decision | `ai_surgery` | Surgical Referral (Adrenalectomy) | `select` |  |  |  |
| Adrenal Incidentaloma Evaluation | Management Decision | `ai_surveillance_imaging` | Surveillance Imaging Plan | `select` |  |  |  |
| Adrenal Incidentaloma Evaluation | Management Decision | `ai_hormone_followup` | Hormonal Re-evaluation Schedule | `select` |  |  |  |
| Adrenal Incidentaloma Evaluation | Management Decision | `ai_notes` | Adrenal Incidentaloma Evaluation Notes | `textarea` |  |  |  |

### Adrenal Insufficiency — `adrenal_insufficiency_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Adrenal Insufficiency Management Visit | Patient & Diagnosis | `patientId` | Patient | `typeahead` | Y |  |  |
| Adrenal Insufficiency Management Visit | Patient & Diagnosis | `visitDate` | Visit Date | `date` | Y |  |  |
| Adrenal Insufficiency Management Visit | Patient & Diagnosis | `provider` | Endocrinologist / Provider | `typeahead` | Y |  |  |
| Adrenal Insufficiency Management Visit | Patient & Diagnosis | `aiType` | Adrenal Insufficiency Type | `select` | Y |  |  |
| Adrenal Insufficiency Management Visit | Patient & Diagnosis | `diagnosisDate` | AI Diagnosis Date | `date` |  |  |  |
| Adrenal Insufficiency Management Visit | Current Status & Labs | `morningCortisol` | Morning Cortisol pre-dose (mcg/dL) | `number` |  |  |  |
| Adrenal Insufficiency Management Visit | Current Status & Labs | `acth` | ACTH (pg/mL) | `number` |  |  |  |
| Adrenal Insufficiency Management Visit | Current Status & Labs | `sodium` | Sodium (mEq/L) | `number` |  |  |  |
| Adrenal Insufficiency Management Visit | Current Status & Labs | `potassium` | Potassium (mEq/L) | `number` |  |  |  |
| Adrenal Insufficiency Management Visit | Current Status & Labs | `status` | Current Clinical Status | `textarea` | Y |  |  |
| Adrenal Insufficiency Management Visit | Replacement Therapy & Sick Day Rules | `replacementMeds` | Glucocorticoid + Mineralocorticoid Replacement | `textarea` | Y |  |  |
| Adrenal Insufficiency Management Visit | Replacement Therapy & Sick Day Rules | `sickDayRules` | Sick Day / Stress Dosing Rules | `textarea` | Y |  |  |

### Adrenal Insufficiency — `endo_adrenal_insufficiency_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Adrenal Insufficiency Management | Diagnosis and Type | `ai_type` | Adrenal Insufficiency Type | `select` |  |  |  |
| Adrenal Insufficiency Management | Diagnosis and Type | `etiology` | Etiology | `select` |  |  |  |
| Adrenal Insufficiency Management | Diagnostic Tests | `am_cortisol` | Morning (8 AM) Cortisol (ug/dL; <3 = AI likely; >18 = AI unlikely; 3-18 = ACTH stim test needed) | `number` |  |  |  |
| Adrenal Insufficiency Management | Diagnostic Tests | `acth_stim` | ACTH Stimulation Test Result (250 mcg cosyntropin; peak cortisol at 30 or 60 min; <18 ug/dL = insufficient) | `text` |  |  |  |
| Adrenal Insufficiency Management | Diagnostic Tests | `acth_level` | Plasma ACTH Level (high in primary; low/normal in secondary — distinguishes type) | `text` |  |  |  |
| Adrenal Insufficiency Management | Diagnostic Tests | `aldosterone_renin` | Aldosterone + Renin (mineralocorticoid deficiency: low aldosterone + high renin = primary AI; check for hyponatremia, hyperkalemia) | `text` |  |  |  |
| Adrenal Insufficiency Management | Glucocorticoid Replacement | `gc_regimen` | Glucocorticoid Regimen | `select` |  |  |  |
| Adrenal Insufficiency Management | Glucocorticoid Replacement | `fludrocortisone` | Fludrocortisone (Florinef) prescribed (PRIMARY AI only: 0.05-0.2 mg/day; target serum Na, K, sitting/standing BP; renin in upper-normal range) | `checkbox` |  |  |  |
| Adrenal Insufficiency Management | Glucocorticoid Replacement | `sick_day_rules` | Sick Day Rules Educated (double/triple hydrocortisone dose with fever/illness/surgery; emergency injection kit prescribed; MedicAlert bracelet; adrenal crisis education) | `textarea` |  |  |  |

### Adrenal Insufficiency — `endocrinology_adrenal_insufficiency_cf`

Screen: 1 page(s) · 3 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Adrenal Insufficiency: Primary vs Secondary, Hormone Replacement, and Adrenal Crisis | Adrenal Insufficiency Diagnosis: Primary vs Secondary and Biochemical Workup | `ai_class` | Adrenal Insufficiency Diagnosis Primary PAI Addison vs Secondary SAI: Primary PAI: Low Cortisol Plus High ACTH; 21-Hydroxylase Antibody Positive 90% Autoimmune Addison; Adrenal CT: Calcification TB; Infiltrative Lymphoma; Hemorrhage; Bilateral Destruction; Secondary SAI: Low Cortisol Plus Low or Low-Normal ACTH; Central HPA Failure; Most Common Exogenous Steroid Suppression; Pituitary Tumor Post-Surgery; Traumatic; Infiltrative Lymphocytic; Sheehan Postpartum Necrosis; Diagnosis Low Morning Cortisol: Below 3-5 ug/dL Highly Suggestive; ACTH Stimulation Cosyntropin Test: 250 mcg IV or IM 30-60 Minute Cortisol; Peak Below 18-20 ug/dL = Insufficient; Primary Above 250 mcg Dose Both High and Low Dose; Secondary Low Dose 1 mcg May Detect Partial; Basal ACTH: High Primary; Low-Normal Secondary; Serum Aldosterone Renin PAI: Low Aldosterone High Renin; SAI: Normal Aldosterone; 21-Hydroxylase Antibodies Primary Autoimmune; Adrenal Associated Autoimmunity: Thyroid Hashimoto Graves; Type 1 Diabetes; Premature Ovarian Insufficiency; Vitiligo; Celiac; Pernicious Anemia APS1 APS2 Polyglandular Syndrome Screen; Adrenal Imaging CT: Bilateral Enlargement Bilateral Metastases; Hemorrhage Waterhouse-Friderichsen; TB Fungal Histoplasma Calcification | `select` |  |  |  |
| Adrenal Insufficiency: Primary vs Secondary, Hormone Replacement, and Adrenal Crisis | Adrenal Insufficiency Diagnosis: Primary vs Secondary and Biochemical Workup | `ai_crisis` | Adrenal Crisis Emergency Management and Sick Day Rules | `text` |  |  |  |
| Adrenal Insufficiency: Primary vs Secondary, Hormone Replacement, and Adrenal Crisis | Adrenal Insufficiency Replacement Therapy and Monitoring | `ai_treatment` | Adrenal Insufficiency Glucocorticoid Replacement: Hydrocortisone 15-25mg/day Divided: 2-3 Doses Higher Morning; AM Dose 10-15mg on Waking; Early Afternoon 5mg; If 3 Doses Earlier Third Dose Avoids Insomnia; Mimic Diurnal Cortisol; Modified-Release Hydrocortisone Plenadren 20-30mg QD More Physiologic Circadian; Plenadren FDA Europe; Chronic-Glucocorticoid-Induced-Hypoglycemia Monitor; Prednisolone 3-5mg QD Alternative; Dexamethasone 0.25-0.5mg QN Longest Duration Not Recommended Long-Term Cushing Risk; Dose by Weight Not Standard; Assess Adequacy: Symptom Resolution Not Overtreated; No Over-Replacement Signs Cushing Weight Gain Osteoporosis; Aldosterone Replacement PRIMARY Only: Fludrocortisone 50-200 mcg QD Morning; Renin Level Guide Adjust; Blood Pressure Edema Monitor; Sodium Potassium Normalize; DHS Goal Supine Renin Upper-Normal; Electrolytes Normalize; DHEA: Dhea-S Low Women PAI; Prasterone 25-50mg QD Women Only; Mood Wellbeing Energy Androgen; Not All Guidelines Recommend; Monitoring All AI: Morning Cortisol Profile 24H Urinary Free Cortisol; Electrolytes Renin PAI; Weight BP; Bone Density DEXA Annually If Overtreated; Glycemia; Quality of Life PRO Questionnaires; Cardiovascular Event Rates Elevated Addison; Immunizations Annual Flu Pneumococcal; Thyroid TSH APS2 | `select` |  |  |  |
| Adrenal Insufficiency: Primary vs Secondary, Hormone Replacement, and Adrenal Crisis | Adrenal Insufficiency Replacement Therapy and Monitoring | `ai_notes_detail` | Adrenal Insufficiency Management Plan and Notes: Primary vs Secondary Etiology, 21-OH Antibody, CT Adrenal, ACTH Level, Cortisol Peak Stimulation Test, Hydrocortisone Dose Schedule, Fludrocortisone Dose PAI, Renin Level Target, Electrolytes, Stress Dose Education Given, IM Emergency Kit Prescribed and Trained, APS Screen Results, DEXA Bone Density, Coordination Notes | `textarea` |  |  |  |
| Adrenal Insufficiency: Primary vs Secondary, Hormone Replacement, and Adrenal Crisis | Adrenal Insufficiency Management Notes | `ai_mgmt_notes` | Adrenal Insufficiency Management Notes and Endocrinology/Primary Care Sick Day Rule Training/Emergency Department Standing Order Alert/Pharmacy Fludrocortisone HC Prescription/Nursing Education Emergency Kit Training/Medical Alert Medical ID Bracelet/Bone Health Calcium Vitamin D/OB-GYN Pregnancy Stress Dose Plan/Surgery Perioperative HC Plan/Genetics APS1 APS2 CAH/Coordination Notes | `textarea` |  |  |  |

### Adrenal/Cushing — `endocrinology_adrenal_cushing_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Adrenal Insufficiency and Cushing Syndrome: Diagnosis, Replacement, and Tumor-Directed Therapy | Adrenal Insufficiency: Primary (PAI) and Secondary/Tertiary Diagnosis | `adrenal_ai_class` | PAI (Addison): Autoimmune Most Common; Hyperpigmentation Melanocyte-Stimulating Hormone MSH; Hyperkalemia Hyponatremia Volume Depletion Low Aldosterone; ACTH Stimulation Test Cortisol Below 18 mcg/dL at 60min; 21-Hydroxylase Ab APS-2; Tuberculosis; Adrenoleukodystrophy; SAI Secondary Pituitary; TAI Tertiary Exogenous Steroids | `select` |  |  |  |
| Adrenal Insufficiency and Cushing Syndrome: Diagnosis, Replacement, and Tumor-Directed Therapy | Adrenal Insufficiency: Primary (PAI) and Secondary/Tertiary Diagnosis | `adrenal_replacement` | AI Replacement: Hydrocortisone 15-25mg/day BID-TID (morning largest dose); Fludrocortisone 0.1mg QD PAI; Sick Day Rules 2x-3x Dose Illness; Crisis: Hydrocortisone 100mg IV Bolus Q8h Saline; MedAlert Bracelet; Cushing Syndrome: ACTH-Dep vs ACTH-Ind; UFC 24h Above 3x ULN; TSS Trans-Sphenoidal Surgery; Pasireotide; Metyrapone; Osilodrostat; Mifepristone -- AI REPLACEMENT THERAPY: GLUCOCORTICOID REPLACEMENT [CORTISOL PRODUCTION RATE 8-15 mg/DAY]: HYDROCORTISONE [HC; PREFERRED; SHORT-ACTING; PHYSIOLOGIC; TYPICAL DOSE 15-25 mg/DAY IN 2-3 DOSES; MORNING: 10-15 mg ON WAKING; AFTERNOON: 5-10 mg AT 12-2PM; EVENING: OPTIONAL 2.5-5 mg FOR SOME; CHRONOCORT ONCE-DAILY MODIFIED RELEASE PENDING FDA]; PREDNISOLONE [3-4 mg/DAY; SINGLE DOSE; LESS PHYSIOLOGIC; LONGER ACTING]; PREDNISONE [3-5 mg/DAY]; DEXAMETHASONE [0.5-0.75 mg/DAY QHS; LONGEST ACTING; AVOID EXCEPT SPECIFIC SITUATIONS]; FLUDROCORTISONE [PAI ONLY; MINERALOCORTICOID; 0.1 mg QD [0.05-0.2 mg]; RENIN TARGET UPPER-NORMAL; MONITOR BP+EDEMA+HYPOKALEMIA; NOT NEEDED SAI]; SICK DAY RULES [ALL ADRENAL INSUFFICIENCY PATIENTS; PREVENTS CRISIS; MUST EDUCATE]: RULE OF DOUBLES [MINOR ILLNESS/FEVER ABOVE 38.5: DOUBLE ORAL HC DOSE FOR DURATION ILLNESS; RETURN TO BASELINE WHEN WELL]; VOMITING [CANNOT TAKE ORAL: PARENTERAL INJECTION [EMERGENCY KIT]; IM INJECTION SOLU-CORTEF 100 mg STAT; GO TO ER]; MAJOR SURGERY/PROCEDURE [HYDROCORTISONE 100 mg IV BOLUS; THEN 50 mg IV Q6H OR 200 mg/24H CONTINUOUS INFUSION x24H; TAPER TO MAINTENANCE 1-2 DAYS POST]; ADRENAL CRISIS [EMERGENCY; LIFE-THREATENING]: PRESENTATION [HYPOTENSION; SHOCK; VOMITING; ABDOMINAL PAIN; SEVERE WEAKNESS; ALTERED MENTAL STATUS; HYPOGLYCEMIA; HYPONA+HYPERKALEMIA PAI]; TREATMENT [1. NS 1L BOLUS IMMEDIATELY; 2. HYDROCORTISONE 100 mg IV BOLUS STAT; 3. THEN HC 50 mg IV Q6H OR 200 mg CI/24H; 4. CORRECT HYPOGLYCEMIA; 5. SUPPORTIVE CARE; VASOPRESSORS IF NEEDED; TREAT PRECIPITANT]; MEDI-ALERT BRACELET [MANDATORY ALL AI PATIENTS; "STEROID DEPENDENT; DO NOT WITHHOLD HYDROCORTISONE STRESS"; PROVIDE EMERGENCY CARE CARD]; DHEA-S SUPPLEMENTATION [CONSIDER WOMEN PAI [LOW LIBIDO; FATIGUE]; DHEA 25-50 mg QD; NOT ROUTINE]; CUSHING SYNDROME [HYPERCORTISOLISM]: DIAGNOSIS [EXCLUDE EXOGENOUS CAUSES FIRST; 24-HOUR UFC [ABOVE 3x ULN = CONFIRMED]; LATE-NIGHT SALIVARY CORTISOL [LNSC; TWICE; ABOVE 2x ULN; LOSS OF CIRCADIAN RHYTHM]; OVERNIGHT DST [DEXAMETHASONE 1 mg AT MIDNIGHT; SERUM CORTISOL AT 8AM ABOVE 1.8 mcg/dL = ABNORMAL; SENSITIVE SCREEN]; ACTH-DEPENDENT [ACTH ABOVE 20; CUSHING DISEASE [PITUITARY ACTH-SECRETING ADENOMA 70%]; ECTOPIC ACTH [SCLC; CARCINOID; PHEO 15%]] vs ACTH-INDEPENDENT [ACTH BELOW 10; ADRENAL ADENOMA; ADRENAL CARCINOMA; BILATERAL HYPERPLASIA]]; CUSHING DISEASE TREATMENT: TRANS-SPHENOIDAL SURGERY [TSS; CURATIVE 65-85% EXPERIENCED NEUROSURGEON; FIRST-LINE; ADENOMA RESECTION; POST-OP ADRENAL INSUFFICIENCY = CURE MARKER; HYDROCORTISONE REPLACEMENT POST-OP]; MEDICAL [PASIREOTIDE [SOMATOSTATIN RECEPTOR AGONIST; 300-900 mcg SC BID OR LONG-ACTING MONTHLY; HYPERGLYCEMIA MAJOR SE]; CABERGOLINE [DOPAMINE AGONIST; 1-7 mg/WEEK; 40-50% REMISSION; CARDIAC VALVE MONITORING]; BILATERAL ADRENALECTOMY [DEFINITIVE AI CURE; CAUSES NELSON SYNDROME [PITUITARY TUMOR GROWTH]]; STEROIDOGENESIS INHIBITORS [ADRENAL SOURCE]: METYRAPONE [BLOCKS 11-BETA HYDROXYLASE; 500-6000 mg/DAY DIVIDED; HIRSUTISM; HTN; HYPOKALEMIA; MEASURE UFC]; OSILODROSTAT [ISTURISA; 11-BETA HYDROXYLASE INHIBITOR; LINFU 2022 LORENZI: MORE POTENT; FDA 2020; 1-30 mg BID; HYPOKALEMIA; QTc; NAUSEA]; KETOCONAZOLE [OLDER; HEPATOTOXIC; MULTIPLE DRUG INTERACTIONS; STILL USED]; MIFEPRISTONE [KORLYM; GLUCOCORTICOID RECEPTOR ANTAGONIST; FDA 2012 T2DM/GLUCOSE INTOLERANCE CUSHING; CANNOT MONITOR CORTISOL [BLOCKED]; HYPERKALEMIA; ENDOMETRIAL THICKENING]; PASIREOTIDE LAR [SIGNIFOR LAR IM MONTHLY; MOST EFFECTIVE MEDICAL CUSHING DISEASE] | `text` |  |  |  |
| Adrenal Insufficiency and Cushing Syndrome: Diagnosis, Replacement, and Tumor-Directed Therapy | Adrenal/Cushing Management Notes | `adrenal_mgmt_notes` | Adrenal/Cushing Management Notes and Endocrinology/Neurosurgery/Radiology/Nuclear Medicine/Pharmacy/Nursing/Patient Education Coordination | `textarea` |  |  |  |

### Adrenal/Pheo — `endocrinology_adrenal_pheochromocytoma_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Adrenal Incidentaloma and Pheochromocytoma | Workup and Management | `adrenal_f1` | Adrenal Incidentaloma Workup: PREVALENCE: CT Incidental Finding 4 pct; INITIAL EVALUATION ALL: 1-mg DST Overnight (Cortisol Under 1.8 ug/dL Normal; Over 1.8 Autonomous Cortisol; Over 5.0 Overt Cushing); ALDOSTERONE-TO-RENIN RATIO (HTN or Hypokalemia); PLASMA METANEPHRINES (Sensitivity 96 pct Pheo; Specificity 85 pct; Preferred Over Urine); DHEA-S Virilizing If Elevated; CT CHARACTERISTICS: Lipid-Rich (HU Under 10 = Benign Adenoma 98 pct); Lipid-Poor (HU Over 10; Check Washout; Over 60 pct Enhanced Washout = Adenoma); Size Under 4 cm Low Risk Malignancy; MALIGNANCY RISK: Under 4 cm = Under 2 pct; 4-6 cm = 6 pct; Over 6 cm = 25 pct Carcinoma; Irregular Margins Heterogeneous Lymph Nodes; CT BIOPSY CONTRAINDICATED Until Pheo Excluded; FOLLOW-UP NON-FUNCTIONAL LESS THAN 4 CM: Repeat CT 6-12M x 2Y; Hormonal Reassessment 2-4 Yearly | `text` |  |  |  |
| Adrenal Incidentaloma and Pheochromocytoma | Workup and Management | `adrenal_f2` | Pheochromocytoma and Adrenal Cortical Carcinoma | `select` |  |  |  |

### Advanced Dyslipidemia (PCSK9/FH) — `endocrinology_hyperlipidemia_advanced_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Advanced Dyslipidemia — PCSK9i, Inclisiran, Bempedoic Acid, and FH | PCSK9 Inhibitors and Novel Agents | `pcsk9_agents` | PCSK9 Inhibitor and Inclisiran Overview (PCSK9 MECHANISM: PCSK9 protein marks LDL-R for degradation; inhibiting PCSK9 increases LDL-R recycling; more LDL clearance; PCSK9 MONOCLONAL ANTIBODIES: EVOLOCUMAB (Repatha): 140 mg SC Q2W or 420 mg SC monthly; FOURIER trial: 15% cardiovascular risk reduction vs. placebo (on statins); LDL reduction 60%; ALIROCUMAB (Praluent): 75 mg SC Q2W (titrate to 150 mg); ODYSSEY OUTCOMES trial: 15% CV risk reduction; LDL reduction 55-60%; INCLISIRAN (Leqvio): siRNA targeting PCSK9 mRNA (liver); SC injection at baseline, 3 months, then Q6 months; LDL reduction 50-55%; ORION trials; CONVENIENCE: only Q6M dosing; different mechanism (RNA interference); SIDE EFFECTS of PCSK9 inhibitors: injection site reactions; nasopharyngitis; flu-like; neurocognitive (no clear signal in large trials); COST: high ($500-600/month); payer step-therapy requirements; PA requirements; specialty pharmacy; INDICATIONS (FDA): clinical ASCVD + LDL >=70 mg/dL on max statin; HeFH + LDL >=70 mg/dL; statin intolerance with ASCVD; LEQVIO APPROVAL: FDA 2021; patients with ASCVD or HeFH as adjunct to diet + maximally tolerated statins | `text` |  |  |  |
| Advanced Dyslipidemia — PCSK9i, Inclisiran, Bempedoic Acid, and FH | PCSK9 Inhibitors and Novel Agents | `novel_agents` | Ezetimibe, Bempedoic Acid, and Omega-3 | `select` |  |  |  |
| Advanced Dyslipidemia — PCSK9i, Inclisiran, Bempedoic Acid, and FH | Familial Hypercholesterolemia Cascade Testing | `fh_diagnosis` | FH Diagnosis and Cascade Screening (HETEROZYGOUS FH (HeFH): autosomal dominant; prevalence 1:250-500; LDL >190 mg/dL (without secondary cause); DUTCH LIPID CLINIC CRITERIA: LDL level + family history + clinical signs + genetic testing; GENETIC MUTATIONS: LDLR (most common: 80%), APOB, PCSK9 gain-of-function; POLYGENIC HYPERCHOLESTEROLEMIA: multiple SNPs contributing; LPS score; clinical diagnosis: SIMON BROOME criteria (UK): TOTAL CHOLESTEROL >7.5 mmol/L (>290 mg/dL) or LDL >4.9 mmol/L (>190 mg/dL) in adult + tendon xanthomata (self or 1st/2nd degree) OR genetic confirmation; CLINICAL FEATURES: tendon xanthomata (achilles, extensor tendons hands); arcus cornealis (<45 years — specific for FH); xanthelasma; premature ASCVD; HOMOZYGOUS FH (HoFH): both alleles; LDL >500 mg/dL; extremely rare (1:300,000-1M); premature severe CVD (childhood/teen); aortic stenosis; requires LDL apheresis + lomitapide or evinacumab; CASCADE SCREENING: genotype all index cases; screen first-degree relatives; child screening from age 2 (if parent with FH); genetic testing recommended; lipid-lowering from puberty in FH | `text` |  |  |  |
| Advanced Dyslipidemia — PCSK9i, Inclisiran, Bempedoic Acid, and FH | Familial Hypercholesterolemia Cascade Testing | `fh_treatment` | FH Treatment Goals and Special Therapies | `select` |  |  |  |

### Calcium Disorder — `calcium_disorder_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Calcium Disorder Evaluation | Key Laboratory Values | `serum_calcium` | Serum Total Calcium (mg/dL) | `number` |  |  |  |
| Calcium Disorder Evaluation | Key Laboratory Values | `corrected_calcium` | Corrected Calcium (if albumin low) | `number` |  |  |  |
| Calcium Disorder Evaluation | Key Laboratory Values | `ionized_calcium` | Ionized Calcium (mmol/L) | `number` |  |  |  |
| Calcium Disorder Evaluation | Key Laboratory Values | `pth_intact` | Intact PTH (pg/mL) | `number` |  |  |  |
| Calcium Disorder Evaluation | Key Laboratory Values | `vitamin_d_25oh` | 25-OH Vitamin D (ng/mL) | `number` |  |  |  |
| Calcium Disorder Evaluation | Key Laboratory Values | `phosphorus` | Serum Phosphorus (mg/dL) | `number` |  |  |  |
| Calcium Disorder Evaluation | Key Laboratory Values | `urine_calcium_24h` | 24-hour Urine Calcium (mg/day) | `number` |  |  |  |
| Calcium Disorder Evaluation | Diagnosis | `calcium_disorder` | Primary Diagnosis | `select` |  |  |  |
| Calcium Disorder Evaluation | Diagnosis | `dexa_done` | DEXA bone density obtained | `checkbox` |  |  |  |
| Calcium Disorder Evaluation | Diagnosis | `kidney_stones` | Nephrolithiasis history | `checkbox` |  |  |  |
| Calcium Disorder Evaluation | Management | `surgical_candidate` | Parathyroidectomy criteria met (for PHPT) | `checkbox` |  |  |  |
| Calcium Disorder Evaluation | Management | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Calcium Disorders — `endo_calcium_disorders_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Calcium Disorders Evaluation | Calcium Lab Values | `total_calcium` | Total Serum Calcium (mg/dL; normal 8.5-10.5) | `number` |  |  |  |
| Calcium Disorders Evaluation | Calcium Lab Values | `ionized_calcium` | Ionized Calcium (mg/dL; normal 4.6-5.3; preferred in hypoalbuminemia) | `number` |  |  |  |
| Calcium Disorders Evaluation | Calcium Lab Values | `albumin` | Serum Albumin (g/dL; corrected calcium = total Ca + 0.8 x [4 - albumin]) | `number` |  |  |  |
| Calcium Disorders Evaluation | Calcium Lab Values | `pth` | PTH (pg/mL; normal 10-65; elevated in hyperparathyroidism; low in malignancy/vitamin D excess) | `number` |  |  |  |
| Calcium Disorders Evaluation | Calcium Lab Values | `vitamin_d_25oh` | 25-OH Vitamin D (ng/mL; deficient <20; insufficient 20-29; optimal 30-60) | `number` |  |  |  |
| Calcium Disorders Evaluation | Calcium Lab Values | `pth_rp` | PTHrP (if suspected humoral hypercalcemia of malignancy — elevated with normal/low PTH) | `text` |  |  |  |
| Calcium Disorders Evaluation | Hypercalcemia Evaluation | `hypercalcemia_cause` | Most Likely Hypercalcemia Etiology | `select` |  |  |  |
| Calcium Disorders Evaluation | Hypercalcemia Evaluation | `hypercalcemia_severity` | Severity | `select` |  |  |  |
| Calcium Disorders Evaluation | Hypocalcemia Management | `hypocalcemia_cause` | Hypocalcemia Etiology | `select` |  |  |  |
| Calcium Disorders Evaluation | Hypocalcemia Management | `calcium_replacement` | Calcium Supplementation (acute: IV calcium gluconate; chronic: calcium carbonate 1000-1500 mg/day with meals; with calcitriol) | `text` |  |  |  |

### Cushing Syndrome — `endocrinology_cushing_syndrome_cf`

Screen: 1 page(s) · 3 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Cushing Syndrome: Diagnosis, Etiology Localization, and Medical Surgical Management | Cushing Syndrome Diagnostic Testing and Etiology Localization | `cs_class` | Cushing Syndrome Classification: Exogenous Iatrogenic Most Common; Endogenous ACTH-Dependent 80%: Cushing Disease Pituitary ACTH Adenoma 70%; Ectopic ACTH Secretion 10% Small Cell Lung SCLC Carcinoid Bronchial; ACTH-Independent 20%: Adrenal Adenoma; Adrenal Carcinoma; Bilateral Macronodular ACTH-Ind Hyperplasia BMAH; Diagnostic Tests: UFC 24-Hour Above 3-4x ULN; Late-Night Salivary Cortisol LNSC Sensitivity 95%; 1mg Overnight DST Cortisol Above 1.8 mcg/dL Sensitive; 2-Day LDDST 2mg/Day; HDDS High-Dose 8mg DST; CRH Stimulation; IPSS Inferior Petrosal Sinus Sampling Gold Standard Lateralize Pituitary; Cyclic Cushing | `select` |  |  |  |
| Cushing Syndrome: Diagnosis, Etiology Localization, and Medical Surgical Management | Cushing Syndrome Diagnostic Testing and Etiology Localization | `cs_features` | Cushing Syndrome Clinical Features and Comorbidities: Central Obesity Moon Face Dorsocervical Fat Pad Buffalo Hump; Proximal Muscle Weakness Myopathy; Wide Purple Striae Above 1cm; Thin Skin Easy Bruising; Hypertension; DM Type 2 Insulin Resistance; Dyslipidemia; Osteoporosis Vertebral Fractures; Depression Psychosis Cognitive Impairment; Poor Wound Healing Infections; Hypogonadism Oligomenorrhea ED; Acne Hirsutism; Hypokalemia Especially Ectopic; Growth Failure Pediatric; Elevated Evening Cortisol Diurnal Rhythm Loss; Cardiometabolic Mortality 4x Higher Untreated -- CLINICAL FEATURES AND GRADING: HIGHLY SPECIFIC [DISCRIMINATING]: WIDE PURPLE STRIAE [ABOVE 1cm; PURPLISH BLUE; ABDOMEN THIGHS AXILLAE; HIGH SPECIFICITY]; PROXIMAL MUSCLE WEAKNESS [SQUAT INABILITY TO RISE; SHOULDER MUSCLES; MYOPATHY]; FACIAL PLETHORA; EASY BRUISING [THIN FRAGILE SKIN; WITHOUT TRAUMA]; DORSOCERVICAL FAT PAD [BUFFALO HUMP]; FACIAL MOONING [MOON FACE]; LESS SPECIFIC [BUT COMMON]: CENTRAL OBESITY [TRUNCAL; BMI ELEVATED]; HYPERTENSION [MINERALOCORTICOID EXCESS]; DM/IMPAIRED GLUCOSE [CORTISOL INSULIN RESISTANCE]; DYSLIPIDEMIA; DEPRESSION COGNITIVE IMPAIRMENT [HIPPOCAMPAL ATROPHY]; PSYCHIATRIC [ANXIETY DEPRESSION IRRITABILITY PSYCHOSIS]; INFECTIONS [OPPORTUNISTIC: ASPERGILLOSIS PCP CANDIDA; IMMUNOSUPPRESSION]; POOR WOUND HEALING; ACNE HIRSUTISM [ANDROGENS]; OLIGOMENORRHEA AMENORRHEA; HYPOGONADISM [MEN]; HYPERCALCIURIA KIDNEY STONES; VERTEBRAL FRACTURES [GLUCOCORTICOID INDUCED OSTEOPOROSIS]; EDEMA; POLYDIPSIA POLYURIA [DI OR DM]; ECTOPIC-SPECIFIC [PLASMA CORTISOL ABOVE 50 mcg/dL; SEVERE HYPOKALEMIA BELOW 3.0 mEq/L; METABOLIC ALKALOSIS; EDEMA; HYPERPIGMENTATION [ACTH]; RAPID PROGRESSION]; CARDIOMETABOLIC BURDEN: 4-FOLD INCREASED MORTALITY UNTREATED; CV EVENTS DOMINANT; BONE FRACTURES; VENOUS THROMBOEMBOLISM [VTE; 3-5X INCREASED]; SCREEN DEXA; THROMBOPROPHYLAXIS HIGH RISK | `text` |  |  |  |
| Cushing Syndrome: Diagnosis, Etiology Localization, and Medical Surgical Management | Cushing Syndrome Treatment: Surgery and Steroidogenesis Inhibitors | `cs_treatment` | Cushing Disease Treatment: Transsphenoidal Adenomectomy TSA First-Line; Remission 65-90% Microadenoma; Experienced Pituitary Surgeon; Recurrence 20-30%; Repeat TSA If Residual Tumor; Bilateral Adrenalectomy Definitive Cure Nelson Syndrome Risk; Pituitary Radiation Gamma Knife Stereotactic Radiotherapy; Medical: Steroidogenesis Inhibitors Osilodrostat Isturisa 2mg BID LINC3 FDA 2020; Metyrapone 250-500mg QID Fastest Acting; Ketoconazole 200-1200mg/Day Hepatotoxic; Mifepristone Korlym GR Antagonist FDA 2012 Type 2 DM+Hypertension; Cabergoline Dopamine 0.5-7mg QW Shrinkage; Pasireotide SSA FDA 2012 Pituitary Reduction 15%; Ectopic ACTH Resect Primary Tumor; Adrenal Adenoma Unilateral Adrenalectomy Cure | `select` |  |  |  |
| Cushing Syndrome: Diagnosis, Etiology Localization, and Medical Surgical Management | Cushing Syndrome Treatment: Surgery and Steroidogenesis Inhibitors | `cs_notes_detail` | Cushing Syndrome Management Plan and Notes: Etiology, UFC Baseline, ACTH Level, IPSS Result, MRI Findings, Surgery Status, Medical Therapy Regimen and Response, Adrenal Insufficiency Replacement, DM/HTN/Osteoporosis Management, Nelson Syndrome Monitoring, Coordination Notes | `textarea` |  |  |  |
| Cushing Syndrome: Diagnosis, Etiology Localization, and Medical Surgical Management | Cushing Syndrome Management Notes | `cs_mgmt_notes` | Cushing Syndrome Management Notes and Endocrinology/Neurosurgery Pituitary/Interventional Radiology IPSS/Nuclear Medicine 68Ga-DOTATATE/Pharmacy Steroidogenesis/Oncology ACC Ectopic/Ophthalmology Nelson/Radiology RT Gamma Knife/Dietitian/Nursing Patient Education/Social Work Coordination | `textarea` |  |  |  |

### Cushing Syndrome — `endocrinology_cushings_syndrome_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Cushing Syndrome — Diagnosis and Treatment | Evaluation and Etiologic Workup | `cs_f1` | Cushing Syndrome Diagnosis: CLINICAL FEATURES: Central Obesity; Facial Plethora Moon Face; Dorsocervical Fat Pad Buffalo Hump; Supraclavicular Fat; Purple Wide Striae Over 1 cm Violaceous; Proximal Muscle Weakness (Difficulty Rising Chair; Hip Flexors); Easy Bruising; Facial Hirsutism; Acne; HTN; Glucose Intolerance DM; Osteoporosis Fragility Fractures; Menstrual Irregularity; Hypokalemia (Ectopic); SCREENING TESTS (Sensitivity All High 95 pct Each Test): 1. LATE NIGHT SALIVARY CORTISOL LNSC (2 Samples; Sensitive; Convenient Home Collection; Circadian Loss Cushing; Under 100 ng/dL Normal; AVOID Tobacco Contamination; Avoid In Night Shift Workers); 2. 24H URINARY FREE CORTISOL UFC (3 Collections; Cortisol Unbound Filtered; Over 4x ULN Diagnostic; False Negative Mild Cushing; False Positive High Fluid Intake Alcoholism Psychiatric Illness); 3. LOW-DOSE 1 MG OVERNIGHT DEXAMETHASONE SUPPRESSION DST (1 mg 11PM; Check Cortisol 8AM; Over 1.8 mcg/dL Abnormal; PSEUDO-CUSHING: Alcoholism Obesity Depression Meds; MEDICATIONS Interfere: Estrogen OCP Phenytoin Carbamazepine Rifampin Elevate CBG or Metabolism); CONFIRM WITH 2 ABNORMAL SCREENING TESTS; ESTABLISH ENDOGENOUS CORTISOL EXCESS; DIFFERENTIATE CD vs ADRENAL vs ECTOPIC: ACTH LEVEL (If ACTH Under 10 pg/mL = ACTH-INDEPENDENT Adrenal Cause CT Adrenals; If ACTH Over 10-20 = ACTH-DEPENDENT Pituitary or Ectopic; HIGH-DOSE 8 mg DST or CRH Test = Suppress Pituitary CD Not Ectopic; MRI PITUITARY 3T Microadenoma 60-70 pct Visual) | `text` |  |  |  |
| Cushing Syndrome — Diagnosis and Treatment | Evaluation and Etiologic Workup | `cs_f2` | Etiologies and Medical/Surgical Treatment | `select` |  |  |  |

### Hashimoto / Hypothyroidism — `endocrinology_hashimoto_hypothyroidism_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hashimoto and Hypothyroidism — Diagnosis, Treatment, Monitoring | Diagnosis and Classification | `hypo_f1` | Hypothyroidism: TSH Elevated + Low Free T4 = Overt; TSH Elevated + Normal FT4 = Subclinical; Hashimoto = Most Common US Cause (TPO-Ab 95%; Tg-Ab 60%; ANA speckled pattern; Female 10:1); Symptoms: Fatigue; Cold Intolerance; Weight Gain; Constipation; Dry Skin; Bradycardia; Hyperlipidemia; Slow Reflexes; Myxedema Severe (ICU IV T4+T3+Steroids); Other Causes: Post-RAI or Thyroidectomy; Amiodarone; Lithium; Checkpoint Inhibitors; Central (TSH Deficiency; Monitor FT4 Not TSH); Hashitoxicosis = Transient Hyper Phase | `text` |  |  |  |
| Hashimoto and Hypothyroidism — Diagnosis, Treatment, Monitoring | Diagnosis and Classification | `hypo_f2` | Subclinical Hypothyroidism Treatment: TSH 4.5-10 Treat If Symptomatic, TPO-Ab+, Age Under 65 with Persistent Elevation, Hyperlipidemia, Infertility, or Planning Pregnancy; TSH Over 10 Treat All Ages; Elderly TSH 4-7 Often Upper Normal Acceptable; Pregnancy TSH Over 2.5 First Trimester Treat Immediately | `select` |  |  |  |
| Hashimoto and Hypothyroidism — Diagnosis, Treatment, Monitoring | Treatment and Monitoring | `hypo_f3` | Levothyroxine (LT4): Full Replacement 1.6 mcg/kg/day Ideal Body Weight; Elderly or Cardiac Disease Start 25-50 mcg/day (Risk Angina; Arrhythmia; Titrate Slowly); Otherwise Start 50-100 mcg/day; Take Fasting 30-60 Minutes Before Food; Separate Calcium; Iron; Antacids by 4 Hours; Titrate Q6-8 Weeks (Steady State 6 Weeks); Target TSH 0.5-4.5 General; 0.5-2.5 Pregnancy; Adjust 12.5-25 mcg Increments; T4/T3 Combination: Not Recommended Routinely; Celiac or Bypass Surgery = Higher Doses Needed; Brand Consistency If Absorption Varies | `text` |  |  |  |
| Hashimoto and Hypothyroidism — Diagnosis, Treatment, Monitoring | Treatment and Monitoring | `hypo_f4` | Monitoring: TSH Every 6-12 Months Stable; Q4-8 Weeks Pregnancy; Post-Thyroidectomy DTC High-Risk TSH Target Under 0.1 Suppressive; Low-Risk DTC TSH 0.5-2.0; Amiodarone-Induced Treat LT4 While Continuing; Annual Lipid Panel; HCQ Eye Annually; Hashimoto Baseline US Once; TPO-Ab Titer Does Not Guide Dosing | `select` |  |  |  |

### Hyperaldosteronism — `endocrinology_hyperaldosteronism_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Primary Hyperaldosteronism — Screening, Subtype Differentiation, and Treatment | Primary Hyperaldosteronism Epidemiology, Screening, and Diagnosis | `ha_f1` | Primary Hyperaldosteronism Evaluation: EPIDEMIOLOGY (MOST COMMON SECONDARY CAUSE HYPERTENSION; 5-10 pct ALL HYPERTENSIVES; UP TO 20 pct RESISTANT HYPERTENSION; UNDERDIAGNOSED SIGNIFICANTLY; PATHOPHYSIOLOGY (AUTONOMOUS ALDOSTERONE SECRETION; NOT SUPPRESSED RENIN ANGIOTENSIN; SODIUM RETENTION POTASSIUM EXCRETION; HYPOKALEMIA ALKALOSIS; DIRECT CARDIAC RENAL TOXIC EFFECTS; SUBTYPES (BILATERAL ADRENAL HYPERPLASIA BAH 60-65 pct: MEDICAL MANAGEMENT; ALDOSTERONE-PRODUCING ADENOMA APA CONN ADENOMA 30-35 pct: SURGICAL CURE; UNILATERAL ADRENAL HYPERPLASIA UAH RARE; FAMILIAL HYPERALDOSTERONISM FH RARE; CLINICAL FEATURES (HYPERTENSION OFTEN SEVERE; HYPOKALEMIA: SPONTANEOUS UNDER 3.5 meq/L 40 pct; MAY BE NORMOKALEMIC; ALKALOSIS; MUSCLE WEAKNESS CRAMPS; POLYURIA POLYDIPSIA NEPHROGENIC DIABETES INSIPIDUS; HEADACHE; SCREENING INDICATIONS (RESISTANT HYPERTENSION OVER 3 DRUGS; HYPERTENSION PLUS SPONTANEOUS HYPOKALEMIA; HYPERTENSION PLUS ADRENAL INCIDENTALOMA; EARLY ONSET HYPERTENSION UNDER 40; FAMILY HISTORY HYPERALDOSTERONISM; HYPERTENSION OBSTRUCTIVE SLEEP APNEA; BIOCHEMICAL SCREENING (ALDOSTERONE RENIN RATIO ARR: MOST WIDELY USED; ALDOSTERONE OVER 15 ng/dL AND ARR OVER 30 POSITIVE SCREEN; PLASMA RENIN ACTIVITY Or DIRECT RENIN; MORNING AMBULATORY SAMPLE; CORRECT HYPOKALEMIA BEFORE TESTING; STOP SPIRONOLACTONE 6 WEEKS BEFORE; BETA BLOCKERS INCREASE RENIN EFFECT ACCOUNT FOR) | `text` |  |  |  |
| Primary Hyperaldosteronism — Screening, Subtype Differentiation, and Treatment | Primary Hyperaldosteronism Epidemiology, Screening, and Diagnosis | `ha_f2` | Confirmatory Testing Subtype Differentiation and Treatment | `select` |  |  |  |

### Hyperparathyroidism — `endocrinology_hyperparathyroidism_cf`

Screen: 1 page(s) · 3 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hyperparathyroidism: PTH Calcium Evaluation, Localization, and Parathyroidectomy vs Medical Management | Hyperparathyroidism Diagnosis: Type Classification and Biochemical Profile | `pth_class` | Hyperparathyroidism Diagnosis and Classification: Primary HPT PHPT: Single Adenoma 85%; Double Adenoma 4%; Diffuse Hyperplasia 10-15% MEN1 MEN2A; Parathyroid Carcinoma Less Than 1%; Biochemistry: Elevated or High-Normal PTH with Hypercalcemia; 24H Urine Calcium Elevated; Phosphorus Low-Normal; Increased Calcitriol 1,25OH2D3; Low or Low-Normal 25-OH-D; Alkaline Phosphatase; BMP Calcium Total Corrected for Albumin; Ionized Calcium Gold Standard; Symptomatic: Bones Stones Groans Moans; Kidney Stones Nephrolithiasis Nephrocalcinosis; Osteoporosis Low Bone Density; Osteitis Fibrosa Cystica Severe Rare; Neuropsychiatric Depression Fatigue Cognitive; Pancreatitis Peptic Ulcer; Asymptomatic PHPT Common: JCEM Guidelines Surgery vs Observation; Familial HPT MEN1 HRPT2 CDC73; MEN1 Syndrome Parathyroid Plus Pituitary Plus Pancreas; MEN2A Parathyroid Plus MTC Plus Pheochromocytoma; Calcium Sensing Receptor Mutation: FHH Familial Hypocalciuric Hypercalcemia: High Calcium Low Urine Calcium UCa/UCr Below 0.01; Do Not Operate; Secondary HPT: Low Calcium Stimulus: CKD Renal Failure Phosphate Retention Low Active Vit D; Vitamin D Deficiency; Malabsorption; Treat Underlying; Tertiary HPT: Autonomous After Renal Transplant; Parathyroidectomy Indicated; Hypercalcemic Crisis: Calcium Above 14 IV Fluids Calcitonin Bisphosphonate Denosumab Dialysis Cinacalcet | `select` |  |  |  |
| Hyperparathyroidism: PTH Calcium Evaluation, Localization, and Parathyroidectomy vs Medical Management | Hyperparathyroidism Diagnosis: Type Classification and Biochemical Profile | `pth_imaging` | PTH Localization Imaging and Bone/Kidney Assessment | `text` |  |  |  |
| Hyperparathyroidism: PTH Calcium Evaluation, Localization, and Parathyroidectomy vs Medical Management | Hyperparathyroidism Treatment: Surgery Indications, Cinacalcet, and Secondary HPT Management | `pth_treatment` | Hyperparathyroidism Treatment: Surgery PHPT Indications JCEM 2022 Guidelines: Symptomatic PHPT Always Operate; Asymptomatic PHPT Surgery If Any One: Serum Calcium Greater Than 1mg/dL Above ULN; T-Score Below -2.5 Any Site Lumbar Spine Hip Distal Radius; Fragility Fracture; 24H Urine Calcium Above 400 Plus High Stone Risk; eGFR Below 60; Age Below 50; Renal Stones or Nephrocalcinosis Imaging; Monitoring Not Feasible Preferred; Parathyroidectomy: Minimally Invasive With iPTH Monitoring 90% Success; Bilateral Neck Exploration MEN1 Hyperplasia; Success Criteria PTH Drop Greater Than 50% at 10 Minutes; Cryopreservation Permanent Hypoparathyroidism Risk; Cure Rate 95-98% Single Adenoma Expert Center; Complications: Hypocalcemia Hungry Bone Syndrome 3-5 Days After; Recurrent Laryngeal Nerve RLN; Permanent Hypoparathyroidism Rare 1-2%; Medical Management Non-Surgical: Observation: Annual Calcium PTH; DXA Every 1-2 Years; Renal US CT Every 2-3 Years; Cinacalcet Sensipar 30-90mg BID Calcimimetic: Lowers Calcium Allosteric CaSR Agonist; Does Not Increase BMD; Second-Line Non-Surgical Candidate Hypercalcemia Control; Bisphosphonates Alendronate Zoledronate: Improve BMD Do Not Lower Calcium; Vitamin D Repletion: Replete 25-OH-D Even HPT; Supplement Up to 50-60 ng/mL; Secondary HPT CKD: Activated Vitamin D Calcitriol Paricalcitol; Phosphate Binders Calcium Acetate Sevelamer; Cinacalcet Calcimimetic; Tertiary HPT Parathyroidectomy; Denosumab Hypercalcemic Crisis; Etelcalcetide KAPVAY IV Hemodialysis | `select` |  |  |  |
| Hyperparathyroidism: PTH Calcium Evaluation, Localization, and Parathyroidectomy vs Medical Management | Hyperparathyroidism Treatment: Surgery Indications, Cinacalcet, and Secondary HPT Management | `pth_notes_detail` | Hyperparathyroidism Management Plan and Notes: Type Primary Secondary Tertiary FHH, Calcium PTH Levels, 25-OH-D Level, 24H Urine Calcium UCa/Cr FHH Screen, Localization Imaging Sestamibi 4D-CT Ultrasound Result, DXA T-Score All Three Sites, Renal Stone Status CT Protocol, eGFR, Surgery Indication or Observation Rationale, Cinacalcet or Bisphosphonate, Post-Parathyroidectomy Hypocalcemia Management, Genetic Testing Plan, Coordination Notes | `textarea` |  |  |  |
| Hyperparathyroidism: PTH Calcium Evaluation, Localization, and Parathyroidectomy vs Medical Management | Hyperparathyroidism Management Notes | `pth_mgmt_notes` | Hyperparathyroidism Management Notes and Endocrinology/Endocrine Surgery Parathyroidectomy iPTH/Nephrology Secondary HPT Dialysis/Radiology Sestamibi 4D-CT PET/Nuclear Medicine Scan/Pathology Parathyroid Carcinoma/Genetics MEN1 MEN2A CASR HRPT2/Rheumatology Osteoporosis Fragility Fractures/Nephrology Stone Disease 24H Urine/Radiology Low-Dose CT Kidney/Coordination Notes | `textarea` |  |  |  |

### Hyperparathyroidism (Primary) — `primary_hyperparathyroidism_cf`

Screen: 1 page(s) · 3 section(s) · 15 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Primary Hyperparathyroidism Management Visit | Patient & Diagnosis | `patientId` | Patient | `typeahead` | Y |  |  |
| Primary Hyperparathyroidism Management Visit | Patient & Diagnosis | `visitDate` | Visit Date | `date` | Y |  |  |
| Primary Hyperparathyroidism Management Visit | Patient & Diagnosis | `provider` | Endocrinologist / Provider | `typeahead` | Y |  |  |
| Primary Hyperparathyroidism Management Visit | Patient & Diagnosis | `phptType` | PHPT Presentation | `select` | Y |  |  |
| Primary Hyperparathyroidism Management Visit | Patient & Diagnosis | `etiology` | Cause / Anatomy | `select` | Y |  |  |
| Primary Hyperparathyroidism Management Visit | Lab Results & Complications | `serumCa` | Serum Calcium Total (mg/dL) | `number` | Y |  |  |
| Primary Hyperparathyroidism Management Visit | Lab Results & Complications | `albumin` | Albumin (g/dL) for corrected Ca | `number` |  |  |  |
| Primary Hyperparathyroidism Management Visit | Lab Results & Complications | `ionizedCa` | Ionized Calcium (mmol/L) | `number` |  |  |  |
| Primary Hyperparathyroidism Management Visit | Lab Results & Complications | `intactPth` | Intact PTH (pg/mL — normal 15-65) | `number` | Y |  |  |
| Primary Hyperparathyroidism Management Visit | Lab Results & Complications | `vitD25oh` | Vitamin D 25-OH (ng/mL) | `number` |  |  |  |
| Primary Hyperparathyroidism Management Visit | Lab Results & Complications | `cr` | Creatinine / eGFR | `number` |  |  |  |
| Primary Hyperparathyroidism Management Visit | Lab Results & Complications | `urine24Ca` | 24-hour Urine Calcium (mg/day) | `number` |  |  |  |
| Primary Hyperparathyroidism Management Visit | Lab Results & Complications | `complicationsAssessment` | Complications Assessment | `textarea` | Y |  |  |
| Primary Hyperparathyroidism Management Visit | Surgical vs. Medical Decision | `surgicalDecision` | Surgical Decision (AACE/AAES 2022 Guidelines) | `textarea` | Y |  |  |
| Primary Hyperparathyroidism Management Visit | Surgical vs. Medical Decision | `plan` | Assessment & Plan | `textarea` | Y |  |  |

### Hyperthyroidism — `endocrinology_hyperthyroidism_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hyperthyroidism and Graves Disease | Diagnosis and Treatment | `hyper_f1` | Hyperthyroidism Diagnosis: SYMPTOMS: Palpitations; Tremor; Heat Intolerance; Sweating; Weight Loss Despite Increased Appetite; Diarrhea; Nervousness Anxiety Insomnia; Fatigue Weakness; Amenorrhea; Fine Hair; Onycholysis; SIGNS: Tachycardia; Atrial Fibrillation; Warm Moist Skin; Stare Lid Lag; GRAVES SPECIFIC: Diffuse Goiter; Exophthalmos Proptosis (Thyroid-Associated Ophthalmopathy TAO); Pretibial Myxedema Dermal; Thyroid Acropachy Rare; LABS: TSH Suppressed (Most Sensitive; Nearly Always Under 0.1 in Overt); Free T4 Elevated; Free T3 Elevated (T3 Toxicosis TSH Suppressed But T4 Normal); TRAb TSH Receptor Antibody (Positive Graves; IgG Stimulating; Diagnostic Specificity 97 pct; Also Predicts Neonatal Risk If Positive Pregnant); Anti-TPO Anti-TG (Less Specific; Hashimoto Also Positive But Hypothyroid); EVALUATION: RADIOACTIVE IODINE UPTAKE RAIU (24H; Graves Diffuse High; Toxic Adenoma Focal; Thyroiditis Low; Factitious Low Exogenous; Normal 10-30 pct; Graves 50-80 pct; AVOID If Pregnant or Breastfeeding); THYROID ULTRASOUND (Vascularity Doppler; Structural; Nodules If Inhomogeneous); ETIOLOGIES: GRAVES DISEASE Most Common (70 pct; Autoimmune TRAb Stimulates; Peak 30-50Y Women 7-10x); TOXIC MULTINODULAR GOITER (Older; Autonomously Functioning Multinodular; Hot Nodules RAIU); TOXIC ADENOMA (Single Autonomously Functioning Nodule; Under 40Y; RAIU Focal Hot; Resect or RAI); SUBACUTE THYROIDITIS (Pain Viral de Quervain; Self-Limited; RAIU Low) | `text` |  |  |  |
| Hyperthyroidism and Graves Disease | Diagnosis and Treatment | `hyper_f2` | Antithyroid Drugs, RAI, and Thyroid Storm | `select` |  |  |  |

### Hyperthyroidism / Graves — `hyperthyroidism_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hyperthyroidism Management Visit | Patient & Etiology | `patientId` | Patient | `typeahead` | Y |  |  |
| Hyperthyroidism Management Visit | Patient & Etiology | `visitDate` | Visit Date | `date` | Y |  |  |
| Hyperthyroidism Management Visit | Patient & Etiology | `provider` | Endocrinologist / Provider | `typeahead` | Y |  |  |
| Hyperthyroidism Management Visit | Patient & Etiology | `etiology` | Hyperthyroidism Etiology | `select` | Y |  |  |
| Hyperthyroidism Management Visit | Patient & Etiology | `diagnosisDate` | Diagnosis Date | `date` |  |  |  |
| Hyperthyroidism Management Visit | Labs & Symptoms | `tsh` | TSH (mIU/L) | `number` | Y |  |  |
| Hyperthyroidism Management Visit | Labs & Symptoms | `ft4` | Free T4 (ng/dL) | `number` |  |  |  |
| Hyperthyroidism Management Visit | Labs & Symptoms | `tt3` | Total T3 (ng/dL) | `number` |  |  |  |
| Hyperthyroidism Management Visit | Labs & Symptoms | `trab` | TRAb (TSH receptor antibodies) IU/L | `number` |  |  |  |
| Hyperthyroidism Management Visit | Labs & Symptoms | `symptoms` | Current Hyperthyroid Symptoms | `textarea` | Y |  |  |
| Hyperthyroidism Management Visit | Labs & Symptoms | `thyroidExam` | Thyroid Physical Exam | `textarea` | Y |  |  |
| Hyperthyroidism Management Visit | Treatment Plan | `currentTreatment` | Current / Prior Treatment | `textarea` | Y |  |  |
| Hyperthyroidism Management Visit | Treatment Plan | `definitiveTherapy` | Definitive Therapy Discussion | `textarea` | Y |  |  |
| Hyperthyroidism Management Visit | Treatment Plan | `plan` | Assessment & Plan | `textarea` | Y |  |  |

### Hypogonadism / Testosterone — `endocrinology_hypogonadism_testosterone_cf`

Screen: 1 page(s) · 3 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Male Hypogonadism: Diagnosis, Classification, Testosterone Replacement, and Monitoring | Hypogonadism Diagnosis, Laboratory Evaluation, and Classification | `hg_class` | Hypogonadism Classification: Primary Hypergonadotropic High LH FSH Low T: Klinefelter XXY 1/500 Males; Anorchia; Orchitis; Radiation; Chemotherapy; Varicocele; Secondary Hypogonadotropic Low LH FSH Low T: Idiopathic Hypogonadotropic IHH; Kallmann Syndrome Anosmia; Pituitary Adenoma; Hyperprolactinemia; Iron Overload Hemochromatosis; Obesity; Opioids; Anabolic Steroids; Mixed/Age-Related LOH Late-Onset Hypogonadism; Diagnosis: Testosterone Below 300 ng/dL Two Morning Fasting Specimens 8-10AM; Total Testosterone; Free Testosterone Calculated Equilibrium Dialysis; SHBG; LH FSH; Prolactin; Morning Collection; Symptoms: ADAM Questionnaire AMS Androgen Deficiency Aging Male | `select` |  |  |  |
| Male Hypogonadism: Diagnosis, Classification, Testosterone Replacement, and Monitoring | Hypogonadism Diagnosis, Laboratory Evaluation, and Classification | `hg_symptoms` | Hypogonadism Symptoms and Contraindications: Sexual: Low Libido Decreased Morning Erections ED Orgasmic Dysfunction Ejaculatory; Physical: Fatigue Low Energy Decreased Muscle Mass Sarcopenia Increased Body Fat Gynecomastia Decreased Body+Facial Hair Bone Loss Osteoporosis; Mood: Depression Irritability Cognitive Impairment Poor Concentration Memory; General: Anemia Normocytic Hot Flashes Reduced Motivation Poor Sleep; Absolute Contraindications TRT: Prostate Cancer Breast Cancer; Relative: PSA Above 4 High-Risk Prostate Cancer Family; Hematocrit Above 54%; Severe Obstructive Sleep Apnea Untreated; Infertility Future Desire Exogenous T Impairs Spermatogenesis; BPH Severe; Unstable Heart Failure CHF; Testosterone Therapy Benefits: Bone Density; Muscle Mass Strength; Body Composition Fat; Sexual Function; Energy Mood Cognition Moderate Evidence TOM TRAVERSE Trial -- SYMPTOMS AND RISK ASSESSMENT: SYMPTOMATIC EVALUATION [SYMPTOMS REQUIRED WITH LOW T FOR TREATMENT DECISION]: SEXUAL SYMPTOMS [MOST SPECIFIC]: DECREASED LIBIDO/SEXUAL DESIRE; ERECTILE DYSFUNCTION [ED; MEN TESTOSTERONE AND VASCULAR; ED MULTIFACTORIAL]; DECREASED SPONTANEOUS/MORNING ERECTIONS; DIMINISHED ORGASMIC INTENSITY; PHYSICAL SYMPTOMS: DECREASED MUSCLE MASS/STRENGTH [SARCOPENIA; SPECIFIC; ACCELERATED AGING]; INCREASED BODY FAT [CENTRAL; METABOLIC EFFECTS]; GYNECOMASTIA [RELATIVE ESTROGEN EXCESS]; DECREASED BONE MINERAL DENSITY [OSTEOPOROSIS; SCREENING DEXA OSTEOPOROSIS MEN]; HOT FLASHES SWEATING [HYPOGONADISM SPECIFIC; COMMON POST-ORCHIECTOMY]; DECREASED BODY/FACIAL/AXILLARY HAIR; SMALL TESTES; INFERTILITY; MOOD/COGNITIVE: FATIGUE LOW ENERGY VITALITY; DEPRESSED MOOD DYSTHYMIA; IRRITABILITY; DECREASED MOTIVATION; POOR CONCENTRATION; SLEEP DISTURBANCE; ABSOLUTE CONTRAINDICATIONS TRT [DO NOT TREAT]: KNOWN/SUSPECTED PROSTATE CANCER; BREAST CANCER MEN; HEMATOCRIT ABOVE 54% [POLYCYTHEMIA; VTE RISK]; UNCONTROLLED SEVERE CHF; SEVERE SLEEP APNEA UNTREATED [WORSENS APNEA; OBESITY HYPOVENTILATION]; RELATIVE CONTRAINDICATIONS [DISCUSS]: PSA ABOVE 4 ng/mL [EVALUATE UROLOGY FIRST]; ELEVATED PSA VELOCITY; PALPABLE PROSTATE NODULE; HIGH-RISK PROSTATE CANCER FAMILY HISTORY; FUTURE DESIRE FOR FERTILITY [EXOGENOUS T SUPPRESSES SPERMATOGENESIS; USE HCG OR CLOMIPHENE INSTEAD]; BPH SEVERE SYMPTOMS; UNTREATED OSA; DESIRE FERTILITY [DEFER TRT; USE CLOMIPHENE/HCG] | `text` |  |  |  |
| Male Hypogonadism: Diagnosis, Classification, Testosterone Replacement, and Monitoring | Testosterone Replacement Therapy: Formulations, Dosing, and Monitoring | `hg_treatment` | Testosterone Replacement Formulations: Intramuscular Testosterone Cypionate Depo-Testosterone 200mg/mL 100-200mg Q2W or 50mg QW; Testosterone Enanthate 200mg Q2W; IM Preferred Low Cost; Transdermal Gel 1% 1.62% AndroGel Testim 40-100mg QD; Transdermal Patch Androderm 4mg/24H Applied Evening; Intranasal Natesto 11mg TID Preserves Fertility FSH; Testosterone Undecanoate IM Aveed 750mg Q10W FDA 2014; Oral Jatenzo Kyzatrex Tlando No Hepatotoxic 17-alpha Alkylated; Buccal Striant 30mg Q12H; Subcutaneous Pellets Testopel 4-6 Pellets Q3-6M; Alternative Non-Fertility: Clomiphene Citrate 25-50mg QOD Stimulate LH; HCG Chorionic Gonadotropin Maintain Fertility Testicular Size 500-1500 IU 3x/Week; Anastrozole Aromatase Inhibitor Obesity High Estradiol; Monitor Q3-6M: Testosterone Target 400-700; Hematocrit Below 54%; PSA Velocity; DRE; Estradiol E2; Lipids | `select` |  |  |  |
| Male Hypogonadism: Diagnosis, Classification, Testosterone Replacement, and Monitoring | Testosterone Replacement Therapy: Formulations, Dosing, and Monitoring | `hg_notes_detail` | TRT Management Plan and Notes: Classification Primary vs Secondary, Testosterone Level Baseline and Target, Formulation Selected and Dose, Monitoring Schedule, PSA DRE Baseline, Hematocrit, Infertility Desire, Contraindications Screened, Clomiphene/HCG if Fertility-Sparing, Estradiol, Prolactin Workup, MRI Pituitary Result, Coordination Notes | `textarea` |  |  |  |
| Male Hypogonadism: Diagnosis, Classification, Testosterone Replacement, and Monitoring | Hypogonadism Management Notes | `hg_mgmt_notes` | Hypogonadism and Testosterone Deficiency Management Notes and Endocrinology/Urology/Reproductive Endocrinology Fertility/Pharmacy TRT/Psychiatry Depression/Oncology Prostate/Sleep Medicine OSA/Dietitian Weight Loss Obesity/Nursing/Primary Care Coordination | `textarea` |  |  |  |

### Hypoparathyroidism and Hypercalcemia — `endocrinology_hypoparathyroidism_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hypoparathyroidism — Hypocalcemia, PTH Replacement, Hypercalcemia Workup | Hypoparathyroidism Diagnosis and Acute Management | `hypopth_overview` | Post-Thyroidectomy Hypocalcemia, Autoimmune APS-1, DiGeorge Syndrome, and Hypomagnesemia (HYPOPARATHYROIDISM: DEFINITION: INADEQUATE PTH SECRETION or ACTION leading to HYPOCALCEMIA + HYPERPHOSPHATEMIA; EPIDEMIOLOGY: 70,000 US patients; ETIOLOGY: POST-SURGICAL (most common; 75%): POST-THYROIDECTOMY (most common cause); POST-PARATHYROIDECTOMY for hyperparathyroidism (hungry bone syndrome); radical neck dissection; TRANSIENT (resolves <6 months) vs. PERMANENT; AUTOIMMUNE: ANTI-CaSR ANTIBODIES; ANTI-PTH ANTIBODIES; AUTOIMMUNE POLYENDOCRINOPATHY CANDIDIASIS ECTODERMAL DYSTROPHY (APECED/APS-1): autoimmune hypoparathyroidism + Addison + mucocutaneous candidiasis; AIRE GENE MUTATION; SYSTEMIC DISEASE: HEMOCHROMATOSIS; WILSON DISEASE; RIEDEL THYROIDITIS; GRANULOMATOUS DISEASE; METASTATIC DISEASE (rare); HYPOMAGNESEMIA: LOW MAGNESIUM impairs PTH SECRETION + PTH RESISTANCE; ESSENTIAL to correct Mg before Ca normalizes; CHRONIC PANCREATITIS (Mg loss + Vitamin D impairment); GENETIC/CONGENITAL: DiGEORGE SYNDROME (22q11.2 deletion): CATCH-22; cardiac; dysmorphic; cleft palate; immune; hypoparathyroidism; AUTOSOMAL DOMINANT HYPOCALCEMIA (ADH): GAIN OF FUNCTION CaSR MUTATION; low PTH; low calcium; high urine calcium; FAMILIAL ISOLATED HYPOPARATHYROIDISM: PTH gene mutation; BLOMSTRAND OSTEOCHONDRODYSPLASIA: PTH/PTHrP receptor; CLINICAL: SYMPTOMS OF HYPOCALCEMIA: CHVOSTEK SIGN: facial twitch with tapping facial nerve; TROUSSEAU SIGN: carpopedal spasm with BP cuff inflation above systolic x 3 min; NUMBNESS/PARESTHESIAS (perioral; fingertips); MUSCLE CRAMPS; TETANY; SEIZURES; PROLONGED QTc; DEPRESSION; CHRONIC SYMPTOMS: BASAL GANGLIA CALCIFICATIONS; CATARACTS; PAPILLEDEMA; NEPHROCALCINOSIS (from supraphysiologic calcium + vitamin D supplementation); NEUROPSYCHIATRIC | `text` |  |  |  |
| Hypoparathyroidism — Hypocalcemia, PTH Replacement, Hypercalcemia Workup | Hypoparathyroidism Diagnosis and Acute Management | `hypocalcemia_tx` | IV Calcium Gluconate Infusion Rate, Oral Calcium + Calcitriol Protocol, and PTH 1-34 Natpara | `select` |  |  |  |
| Hypoparathyroidism — Hypocalcemia, PTH Replacement, Hypercalcemia Workup | Hypercalcemia Diagnosis and Management | `hypercalcemia_dx` | Hypercalcemia Differential — PTH Intact vs. PTH-Low, Primary vs. Malignancy vs. Granulomatous (HYPERCALCEMIA DIFFERENTIAL: DEFINITION: total Ca >10.5 mg/dL; ionized Ca >1.3 mmol/L; ALWAYS REPEAT + CONFIRM; ALBUMIN CORRECTION: add 0.8 mg/dL per 1 g/dL albumin below 4 g/dL; PTH-MEDIATED HYPERCALCEMIA (HIGH or INAPPROPRIATELY NORMAL PTH): PRIMARY HYPERPARATHYROIDISM: most common outpatient cause; parathyroid adenoma (80%); hyperplasia (15%; MEN1/2A); carcinoma (1%); FAMILIAL HYPOCALCIURIC HYPERCALCEMIA (FHH): INACTIVATING CaSR MUTATION; benign; low urine calcium (calcium:creatinine clearance ratio <0.01); genetic testing; distinguish from primary HPT; TERTIARY HYPERPARATHYROIDISM: end-stage renal disease; autonomous nodular parathyroid glands; high PTH; LITHIUM: inhibits CaSR; raises Ca + PTH set point; PTH-INDEPENDENT HYPERCALCEMIA (LOW PTH): MALIGNANCY (most common INPATIENT cause): HUMORAL HYPERCALCEMIA OF MALIGNANCY (HHM): PTHrP (PTH-related protein); binds PTH receptor; SCC lung; SCC head/neck; renal cell; breast; bladder; OSTEOLYTIC METASTASES: breast; multiple myeloma; LYMPHOMA: 1,25-OH vitamin D production (extra-renal hydroxylation); GRANULOMATOUS DISEASES: SARCOIDOSIS (most common); tuberculosis; histoplasmosis; berylliosis; MECHANISM: 1-alpha hydroxylase in granuloma macrophages converts 25-OH D to 1,25-OH D; STEROID RESPONSIVE; 25-OH VITAMIN D LEVEL normal or elevated; 1,25-OH D level ELEVATED; MEDICATIONS: THIAZIDE DIURETICS; LITHIUM; VITAMIN D TOXICITY; CALCIUM CARBONATE (milk-alkali syndrome); THYROTOXICOSIS; IMMOBILIZATION; LABORATORY WORKUP: PTH INTACT (iPTH); PTHrP; 25-OH-D; 1,25-OH-D; ACE (sarcoid); SPEP (myeloma); 24h urine calcium; creatinine clearance; IMAGING: neck ultrasound + 4D-CT or SESTAMIBI scan (primary HPT localization); PET/CT (malignancy); CT chest (sarcoid); BONE SCAN (osteolytic mets) | `text` |  |  |  |
| Hypoparathyroidism — Hypocalcemia, PTH Replacement, Hypercalcemia Workup | Hypercalcemia Diagnosis and Management | `hypercalcemia_tx` | Acute Hypercalcemia IV Fluids, Calcitonin, Zoledronic Acid, and Denosumab for Malignancy-Related | `select` |  |  |  |

### Hypothyroidism — `endocrinology_hypothyroidism_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hypothyroidism | Diagnosis and Levothyroxine Therapy | `hypo_f1` | Hypothyroidism: TSH Over 4.5 mIU/L + Low Free T4 = OVERT; TSH Over 4.5 + Normal Free T4 = SUBCLINICAL; CAUSES: HASHIMOTO (Anti-TPO Antibodies; Most Common US; Lymphocytic Infiltration); Post-Partum; Post-RAI or Surgery; Medications (Amiodarone; Lithium; Interferon; Checkpoint Inhibitors); SYMPTOMS: Fatigue; Cold Intolerance; Weight Gain; Constipation; Bradycardia; Hair Loss; Dry Skin; Myalgia; Cognitive Impairment; CENTRAL (Secondary): Low TSH + Low Free T4 = Pituitary MRI; TREAT BY FREE T4 NOT TSH; MYXEDEMA COMA: Altered MS; Hypothermia; Brady; ICU; IV T4 200-400 mcg Load Then 50-100 mcg + T3 5-20 mcg + Steroids + Supportive | `text` |  |  |  |
| Hypothyroidism | Diagnosis and Levothyroxine Therapy | `hypo_f2` | Levothyroxine Treatment | `select` |  |  |  |

### Hypothyroidism + Nodule — `endocrinology_hypothyroidism_thyroid_nodule_cf`

Screen: 1 page(s) · 2 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hypothyroidism, Thyroid Nodule Evaluation, and Thyroid Cancer Surveillance | Hypothyroidism: Diagnosis, Etiology, Treatment Goals | `hypo_dx` | Overt Hypothyroidism: TSH Above 10 + Low Free T4, Subclinical: TSH 4.5-10 Normal FT4, Hashimoto TPO-Ab, Target TSH 0.5-2.5 | `select` |  |  |  |
| Hypothyroidism, Thyroid Nodule Evaluation, and Thyroid Cancer Surveillance | Hypothyroidism: Diagnosis, Etiology, Treatment Goals | `hypo_treatment` | Levothyroxine Dosing, TSH Target, Combination T3/T4, Special Populations -- LEVOTHYROXINE TREATMENT: STANDARD OF CARE: LEVOTHYROXINE (T4; SYNTHETIC L-THYROXINE; MULTIPLE BRANDS [SYNTHROID; LEVOXYL; TIROSINT; UNITHROID; EUTHYROX]; BIOAVAILABILITY VARIES SLIGHTLY BETWEEN BRANDS [FDA ALLOWS NARROW BIOEQUIVALENCE RANGE; SOME PATIENTS SENSITIVE TO BRAND CHANGE; USE SAME BRAND WHEN POSSIBLE]; DOSING: FULL REPLACEMENT DOSE [YOUNG HEALTHY ADULTS]: 1.6 mcg/kg/day (LEAN BODY WEIGHT; LBW; USE ADJUSTED BODY WEIGHT IN OBESITY; OBESE: IBW + 0.4 x [TBW - IBW]); ELDERLY OR CARDIAC DISEASE: START LOW [25-50 mcg/day; INCREASE Q6-8 WEEKS]; POST-THYROIDECTOMY [TOTAL]: 100-125 mcg START; AFTER RAI [GRADUAL DOSE ADJUSTMENT]; TSH MONITORING: RECHECK TSH AT 6-8 WEEKS AFTER DOSE CHANGE [T4 HALF-LIFE = 7 DAYS; STEADY-STATE ~5 HALF-LIVES = 35 DAYS]; TARGET TSH: GENERAL [0.5-2.5 mIU/L]; ELDERLY [1-3 mIU/L; HIGHER TARGET ACCEPTABLE; OVERTREATMENT RISK: AF; BONE LOSS; MORTALITY]; PREGNANCY [BELOW 2.5 FIRST TRIMESTER; BELOW 3.0 SECOND/THIRD; INCREASE DOSE 25-30% EARLY PREGNANCY]; THYROID CANCER TSH SUPPRESSION [see thyroid cancer section]; ADMINISTRATION: TAKE ON EMPTY STOMACH; 30-60 MIN BEFORE FOOD AND OTHER MEDS; CALCIUM; IRON; ANTACIDS INTERFERE [TAKE SEPARATELY BY 4 HOURS]; PPI [REDUCES ABSORPTION; USE TIROSINT SOFT-GEL CAPSULE IN LIQUID FORMULATION IF PPI-DEPENDENT]; DRUG INTERACTIONS [CHOLESTYRAMINE; SUCRALFATE; SEVELAMER; CALCIUM; IRON; RIFAMPICIN [INCREASED T4 CLEARANCE]]; DOSE INCREASE IN PREGNANCY [25-30% EARLY [WEEK 4-6]; 50% IF SEVERELY DEFICIENT; MONITOR EVERY 4 WEEKS FIRST TRIMESTER; Q6 WEEKS THEREAFTER]; COMBINATION T3/T4 THERAPY (CONTROVERSIAL): MOST PATIENTS DO WELL ON T4 ALONE [PERIPHERAL CONVERSION T4→T3 BY DEIODINASES]; SUBSET WITH PERSISTENT SYMPTOMS ON T4 + TSH NORMAL [MAY BENEFIT FROM COMBINATION T3; COMMON PRACTICE BUT EVIDENCE MIXED]; IF USING T3: LIOTHYRONINE [CYTOMEL; SHORT HALF-LIFE 1 DAY; TID DOSING OR SUSTAINED RELEASE; TSH DOES NOT REFLECT T3 LEVELS; DESICCATED THYROID EXTRACT [DTE; NATURE-THROID; ARMOUR; CONTAINS T4 + T3 + T2 + T1 + CALCITONIN; PATIENT PREFERENCE; HIGHER T3 EXPOSURE; NOT PREFERRED IN GUIDELINES BUT USED BY SOME]; ATA/ETA POSITION: CONSIDER COMBINATION ONLY IF PERSISTENTLY SYMPTOMATIC ON ADEQUATE T4 + NORMAL TSH; DEIODINASE POLYMORPHISMS [DIO2 TH92ALA: IMPAIRED T3 CONVERSION; POSSIBLE BENEFIT FROM T4/T3]; SPECIAL POPULATIONS: PREGNANCY [CRITICAL: EVEN SUBCLINICAL HYPOTHYROIDISM IN PREGNANCY ASSOCIATED WITH FETAL NEURODEVELOPMENT IMPAIRMENT; IODINE SUPPLEMENTATION [150 mcg/day]; MONITOR Q4 WEEKS FIRST TRIMESTER; SCREEN ALL PREGNANT WOMEN WITH RISK FACTORS [PRIOR HYPOTHYROIDISM; GOITER; THYROID ANTIBODIES; SYMPTOMS; FAMILY HISTORY; TYPE 1 DM; PRIOR PREGNANCY LOSS; HEAD/NECK IRRADIATION; INFERTILITY]]; ELDERLY [HIGHER TSH "NORMAL" WITH AGE; TARGET 1-4 mIU/L IN ABOVE 70; OVERTREATMENT RISK: INCREASED FALLS; FRACTURES; AF]; CARDIAC DISEASE [START 25 mcg; TITRATE SLOWLY; ELDERLY CARDIAC: NEW AF + HYPOTHYROIDISM = LEVOTHYROXINE MAY WORSEN HEMODYNAMICS IF STARTED TOO FAST]; PERIOPERATIVE [ACUTE ILLNESS MAY SUPPRESS TSH; "SICK EUTHYROID" = NONTHYROIDAL ILLNESS SYNDROME; DO NOT START REPLACEMENT BASED ON EUTHYROID SICK; RETEST AFTER ACUTE ILLNESS RESOLVES]; MYXEDEMA COMA [IV LEVOTHYROXINE 200-500 mcg LOADING + IV T3 5-20 mcg; HYDROCORTISONE 100 mg Q8H [RELATIVE ADRENAL INSUFFICIENCY IN MYXEDEMA]; ICU; MECHANICAL VENTILATION; PASSIVE REWARMING; TREAT PRECIPITANTS] | `text` |  |  |  |
| Hypothyroidism, Thyroid Nodule Evaluation, and Thyroid Cancer Surveillance | Thyroid Nodule Evaluation and Thyroid Cancer | `nodule_eval` | TI-RADS 1-5 ACR: TR1 Benign TR4 Moderately Suspicious TR5 Highly Suspicious, FNA Bethesda I-VI, ATA Risk Low-Intermediate-High, RAI Remnant Ablation | `select` |  |  |  |
| Hypothyroidism, Thyroid Nodule Evaluation, and Thyroid Cancer Surveillance | Thyroid Nodule Evaluation and Thyroid Cancer | `thyroid_special` | Hyperthyroidism Graves Disease, AFTN, Amiodarone Thyrotoxicosis, Postpartum Thyroiditis, Nonthyroidal Illness -- HYPERTHYROIDISM: GRAVES DISEASE [MOST COMMON; TSH BELOW 0.1; HIGH FREE T4 + T3; TSH RECEPTOR ANTIBODIES [TRAb = TSHR-stimulating immunoglobulins = TSI; HIGH SPECIFICITY; DISTINGUISHES GRAVES FROM OTHER CAUSES]; CLINICAL: GOITER; OPHTHALMOPATHY [PROPTOSIS; EXOPHTHALMOS; PERIORBITAL EDEMA; DIPLOPIA; CORNEAL EXPOSURE; GRADED BY CAS; MR ORBITAL IMAGING]; DERMOPATHY [PRETIBIAL MYXEDEMA]; ATRIAL FIBRILLATION; THYROID ACROPACHY; TREATMENT OPTIONS: ANTITHYROID DRUGS [ATDs]: METHIMAZOLE [PREFERRED; 5-40 mg QD; BLOCKS THYROID PEROXIDASE; REMISSION RATE 30-40% AFTER 12-18 MONTHS; AGRANULOCYTOSIS [RARE; 0.1-0.5%; WARN PATIENT; CHECK WBC IF SORE THROAT/FEVER; DISCONTINUE IMMEDIATELY]; HEPATOTOXICITY; TERATOGENIC [FIRST TRIMESTER; USE PTU FIRST TRIMESTER THEN SWITCH]]; PROPYLTHIOURACIL [PTU; PREFERRED FIRST TRIMESTER PREGNANCY; 100-150 mg TID-QID; ALSO BLOCKS T4→T3 CONVERSION [USEFUL THYROID STORM]; BLACK BOX HEPATOTOXICITY [FULMINANT LIVER FAILURE; LESS COMMON THAN THOUGHT]; PROPRANOLOL [BETA-BLOCKER; 20-80 mg TID-QID; SYMPTOM CONTROL; RAPID EFFECT; BLOCKS CONVERSION T4→T3 [HIGH DOSE]; RELIEF: PALPITATIONS; TREMOR; HEAT INTOLERANCE]]; RADIOACTIVE IODINE ABLATION [RAI; I-131; MOST COMMON DEFINITIVE TREATMENT IN US; SINGLE DOSE [10-15 mCi; HIGHER FOR LARGE GOITERS]; AVOID IN ACTIVE OPHTHALMOPATHY [WORSENS 15-25%; PRETREAT WITH PREDNISONE]; PREGNANCY CONTRAINDICATED; HYPOTHYROIDISM IN 80-90% WITHIN 6 MONTHS; FOLLOW TSH Q6-8 WEEKS]; THYROIDECTOMY [FOR: LARGE GOITER; AIRWAY COMPRESSION; OPHTHALMOPATHY; PREGNANCY CONTRAINDICATION TO ATD; PATIENT PREFERENCE; SUSPICIOUS NODULE; RAPID CONTROL NEEDED]; TOXIC NODULAR GOITER/AFTN [AUTONOMOUS FUNCTIONING THYROID NODULE; HOT NODULE ON SCAN; LOW TSH + HIGH T4 T3; NO TSHR ANTIBODIES; NO OPHTHALMOPATHY; OLDER PATIENTS; DEFINITIVE: RAI OR SURGERY; ATD DOES NOT CAUSE REMISSION; ABLATION PREFERRED]; AMIODARONE THYROID DISEASE [AMIODARONE: 37% IODINE BY WEIGHT; TYPE I AMI THYROTOXICOSIS [EXCESS IODINE + ABNORMAL GLAND; TOXIC NODULAR GOITER; HIGH UPTAKE]: TREAT WITH METHIMAZOLE; TYPE II AMI THYROTOXICOSIS [DESTRUCTIVE THYROIDITIS; ZERO UPTAKE; STEROIDS; PREDNISONE 40 mg/day]; COLOR FLOW DOPPLER DIFFERENTIATE [TYPE I: HIGH FLOW; TYPE II: LOW FLOW]; CONTINUE OR STOP AMIODARONE [CARDIOLOGY DECISION; T1/2 = 60 DAYS AFTER STOPPING]; AMI HYPOTHYROIDISM [TREAT WITH LEVOTHYROXINE; DIFFICULT TSH INTERPRETATION; T4 STILL RELIABLE]; POSTPARTUM THYROIDITIS [PPT; AUTOIMMUNE; 5-10% POSTPARTUM WOMEN; TPO-Ab; TYPICALLY: HYPERTHYROID PHASE [1-4 MONTHS]: SYMPTOMATIC; PROPRANOLOL IF NEEDED; DO NOT USE ATD [DESTRUCTIVE NOT OVERPRODUCTION]; HYPOTHYROID PHASE [4-8 MONTHS]: LEVOTHYROXINE IF SYMPTOMATIC OR TTC; RECOVERY [70% WITHIN 12 MONTHS; 30% REMAIN HYPOTHYROID]; RECURS IN SUBSEQUENT PREGNANCIES; SCREEN AT 3 MONTHS POSTPARTUM IN HIGH-RISK [TPO-Ab+]]; NONTHYROIDAL ILLNESS [SICK EUTHYROID SYNDROME; EUTHYROID SICK SYNDROME; LOW T3 [REDUCED DEIODINASE]; LOW T4 IN SEVERE ILLNESS; TSH MAY BE TRANSIENTLY SUPPRESSED; CORTISOL SUPPRESSES TSH; DO NOT TREAT; RETEST AFTER RECOVERY; DO NOT CONFUSE WITH TRUE THYROID DISEASE] | `text` |  |  |  |
| Hypothyroidism, Thyroid Nodule Evaluation, and Thyroid Cancer Surveillance | Thyroid Nodule Evaluation and Thyroid Cancer | `thyroid_notes` | Thyroid Management Notes and Endocrinology/Surgery/Nuclear Medicine/Ophthalmology/Obstetrics/Oncology/Pharmacy Coordination | `textarea` |  |  |  |

### MEN Syndromes — `endocrinology_men_syndromes_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Multiple Endocrine Neoplasia — MEN1/MEN2/MEN4, RET, ZES | MEN1 and ZES/Gastrinoma | `men1_overview` | MEN1 (Wermer Syndrome) — Clinical Manifestations and Screening (MEN1 GENE: chromosome 11q13; tumor suppressor (MENIN protein); AUTOSOMAL DOMINANT; penetrance near-complete by age 50; CLINICAL: 3 Ps: PITUITARY (30-40%): prolactinoma (most common); GH-secreting (acromegaly); ACTH-secreting (Cushings); non-functioning; PARATHYROID (90-95%): PRIMARY HYPERPARATHYROIDISM (first manifestation typically); multigland disease; hypercalcemia; nephrolithiasis; PANCREATIC NEUROENDOCRINE TUMORS (PanNET) (50-70%): GASTRINOMA (Zollinger-Ellison Syndrome): most common (54%); INSULINOMA (2nd most common); glucagonoma (necrolytic migratory erythema); VIPoma (WDHA syndrome); non-functioning; DIAGNOSIS: MEN1 if 2 or more principal tumors; OR 1 tumor + first-degree relative with MEN1; OR genetic testing; GENETIC TESTING: germline MEN1 mutation; if found: screen all first-degree relatives; SCREENING IN KNOWN MEN1 (from age 5): Annual: PTH, calcium, glucose, insulin, gastrin, IGF-1, prolactin; Every 2-3 years: MRI pituitary + CT/MRI abdomen; TREATMENT PARATHYROID: subtotal parathyroidectomy (3.5 glands) + cryopreservation; OR total parathyroidectomy + auto-transplant; reoperations common) | `text` |  |  |  |
| Multiple Endocrine Neoplasia — MEN1/MEN2/MEN4, RET, ZES | MEN1 and ZES/Gastrinoma | `zes_gastrinoma` | Zollinger-Ellison Syndrome and PanNET Management | `select` |  |  |  |
| Multiple Endocrine Neoplasia — MEN1/MEN2/MEN4, RET, ZES | MEN2 and RET Mutation | `men2_variants` | MEN2A, MEN2B, and FMTC Variants (MEN2A (Sipple syndrome): MTC (medullary thyroid carcinoma) (95%): C-cell parafollicular cells; calcitonin biomarker; PHEO (pheochromocytoma) (50%): bilateral; benign; PHPT (hyperparathyroidism) (20-30%): multigland; HIRSCHSPRUNG DISEASE: variant; RET CODON 634: most common MEN2A (cysteine-rich domain); MEN2B: MTC + PHEO + MUCOSAL NEUROMAS + MARFANOID HABITUS + GANGLIONEUROMATOSIS; RET CODON 918 (M918T): highest risk; earliest onset MTC; most aggressive; FMTC (familial MTC): MTC only; lower risk RET mutations; MEN4: CDKN1B mutation; MEN1-like phenotype (pituitary + parathyroid); RET classification (ATA 2015 RISK STRATIFICATION): HIGHEST RISK (D: codon 918): thyroidectomy within 6 months of life; HIGH RISK (C: codons 634, 883): thyroidectomy before age 5; MODERATE RISK (B: other codons 533, 609, 611, 618, 620, 630, 768, 804, 891): thyroidectomy based on calcitonin + biochemistry; ATA RISK DETERMINES TIMING of prophylactic thyroidectomy; CALCITONIN SCREENING: annual in known MEN2; PHEO SCREENING: annual plasma/urine catecholamines; pheo first before thyroid surgery; GENETIC COUNSELING: first-degree relatives; RET testing in children) | `text` |  |  |  |
| Multiple Endocrine Neoplasia — MEN1/MEN2/MEN4, RET, ZES | MEN2 and RET Mutation | `prophylactic_thyroidectomy` | Prophylactic Thyroidectomy and Surgical Management | `select` |  |  |  |

### Metabolic Bone Disease — `endo_metabolic_bone_disease_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Metabolic Bone Disease Evaluation | Osteoporosis Assessment | `dxa_results` | DXA Results (T-score at lumbar spine, total hip, femoral neck; T-score <= -2.5 = osteoporosis; -1.0 to -2.5 = osteopenia) | `text` |  |  |  |
| Metabolic Bone Disease Evaluation | Osteoporosis Assessment | `frax_score` | FRAX Score (10-year probability of major osteoporotic fracture and hip fracture; treatment threshold: major >20% or hip >3%) | `text` |  |  |  |
| Metabolic Bone Disease Evaluation | Osteoporosis Assessment | `secondary_causes` | Secondary Causes Evaluated (steroids, hypogonadism, celiac, IBD, malabsorption, hyperthyroidism, MGUS, multiple myeloma, hyperparathyroidism) | `textarea` |  |  |  |
| Metabolic Bone Disease Evaluation | Osteoporosis Assessment | `prior_fragility_fracture` | Prior fragility fracture (hip, spine, wrist, shoulder — treat regardless of FRAX score; high-risk category) | `checkbox` |  |  |  |
| Metabolic Bone Disease Evaluation | Osteoporosis Treatment | `calcium_vitamin_d` | Calcium (1200 mg/day total from diet + supplement) and Vitamin D (800-1000 IU/day; target 25-OH VitD >30) | `text` |  |  |  |
| Metabolic Bone Disease Evaluation | Osteoporosis Treatment | `pharmacotherapy` | Pharmacotherapy | `select` |  |  |  |
| Metabolic Bone Disease Evaluation | Osteoporosis Treatment | `next_dxa` | Next DXA Date (typically 2 years on therapy) | `date` |  |  |  |
| Metabolic Bone Disease Evaluation | Paget Disease Assessment | `paget_suspected` | Paget disease suspected (bony pain, hearing loss, bone deformity, elevated ALP with normal liver function, lytic/sclerotic mixed lesion on XR) | `checkbox` |  |  |  |
| Metabolic Bone Disease Evaluation | Paget Disease Assessment | `alp_level` | Alkaline Phosphatase (IU/L) — bone-specific ALP elevated in Paget; marker of disease activity | `number` |  |  |  |
| Metabolic Bone Disease Evaluation | Paget Disease Assessment | `paget_treatment` | Bisphosphonate therapy initiated (zoledronic acid 5 mg single IV dose — most effective; normalize ALP) | `checkbox` |  |  |  |

### Metabolic Syndrome — `endocrinology_metabolic_syndrome_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Metabolic Syndrome — Criteria, Assessment, and Treatment | Diagnostic Criteria and CV Risk | `mets_criteria` | NCEP ATP III Criteria (any 3 of 5: 1) Waist circumference >102 cm men or >88 cm women (Asian: >90 cm men / >80 cm women — IDF); 2) Triglycerides >=150 mg/dL (or drug treatment); 3) HDL <40 mg/dL men / <50 mg/dL women (or drug treatment); 4) BP >=130/85 mmHg (or drug treatment); 5) Fasting glucose >=100 mg/dL (or drug treatment); prevalence: 30-35% US adults; associated with 5x risk T2DM and 2x risk CVD; insulin resistance pathophysiology; HOMA-IR index; adipokines (leptin elevated, adiponectin low in MetS); hs-CRP elevated (low-grade inflammation)) | `text` |  |  |  |
| Metabolic Syndrome — Criteria, Assessment, and Treatment | Diagnostic Criteria and CV Risk | `risk_assessment` | Cardiovascular Risk Assessment | `select` |  |  |  |
| Metabolic Syndrome — Criteria, Assessment, and Treatment | Lifestyle and Pharmacological Treatment | `lifestyle` | Lifestyle Intervention (cornerstone for MetS; Mediterranean diet (PREDIMED): 30% CV risk reduction; DASH diet for BP; caloric deficit 500-750 kcal/day; macronutrient composition secondary to caloric balance (PREDIMED-Plus); physical activity: >=150 min/week moderate aerobic (brisk walking); resistance training 2x/week; 5-10% weight loss reduces all MetS components; sleep optimization (OSAS treatment reduces insulin resistance); alcohol moderation; smoking cessation; GLP-1 agonists for overweight with CVD or high risk (SELECT trial: semaglutide 2.4 mg reduces MACE 20% regardless diabetes)) | `text` |  |  |  |
| Metabolic Syndrome — Criteria, Assessment, and Treatment | Lifestyle and Pharmacological Treatment | `pharmacotherapy` | Pharmacological Treatment | `select` |  |  |  |

### Obesity (GLP-1 / Semaglutide) — `endocrinology_obesity_medical_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Obesity — Assessment, GLP-1/GIP Agonists, and Comprehensive Management | Obesity Assessment and Classification | `adiposity_framework` | ABCD Framework — Adiposity-Based Chronic Disease (AACE/ACE: BMI: >=25 = overweight; >=30 = obese; >=40 = severe obesity; ethnic adjustment: Asian: overweight >=23, obese >=27.5; stage 0 (no complications); stage 1 (1+ mild-moderate complication); stage 2 (1+ severe complications); COMPLICATIONS: T2DM, HTN, dyslipidemia, MASLD/MASH, OSA, GERD, PCOS, osteoarthritis, HFpEF, ASCVD; waist circumference: cardiovascular risk; >102 cm men, >88 cm women (high risk); visceral adiposity assessment; DXA for body composition; Edmonton Obesity Staging System (EOSS): 0-4 (functional impairment, psychological, medical comorbidities); EOSS stage 2-4: drug/bariatric intervention regardless of BMI) | `text` |  |  |  |
| Obesity — Assessment, GLP-1/GIP Agonists, and Comprehensive Management | Obesity Assessment and Classification | `evaluation` | Baseline Evaluation for Weight Management | `select` |  |  |  |
| Obesity — Assessment, GLP-1/GIP Agonists, and Comprehensive Management | Anti-Obesity Medications and GLP-1/GIP Agonists | `semaglutide` | GLP-1 Receptor Agonist — Semaglutide and Tirzepatide (SEMAGLUTIDE (Wegovy 2.4 mg SC/week): STEP 1-4 trials; STEP1: 14.9% weight loss vs. 2.4% placebo; SELECT trial: 20% reduction MACE in obese patients without diabetes; FDA approved 2021 for chronic weight management (BMI >=30 or >=27 + comorbidity); DOSE ESCALATION: 0.25 mg weekly x4 weeks, escalate Q4 weeks to 2.4 mg target; nausea most common (44%); GI side effects diminish; CONTRAINDICATIONS: personal or family MTC, MEN2, pancreatitis history; TIRZEPATIDE (Zepbound 2.5-15 mg SC/week): dual GIP+GLP-1 receptor agonist; SURMOUNT-1: 20.9% weight loss (15 mg dose) vs. 3.1% placebo; superior to semaglutide (SURMOUNT-5: head-to-head 2024); SURMOUNT-2 (T2DM): 16% weight loss; FDA approved 2023; dose: 2.5 mg weekly x4 then escalate to 15 mg max; SELECT-similar CV outcomes trial (SURPASS-CVOT) completing 2025) | `text` |  |  |  |
| Obesity — Assessment, GLP-1/GIP Agonists, and Comprehensive Management | Anti-Obesity Medications and GLP-1/GIP Agonists | `other_medications` | Other FDA-Approved Anti-Obesity Medications | `select` |  |  |  |

### Obesity / Bariatric — `endocrinology_obesity_bariatric_cf`

Screen: 1 page(s) · 2 section(s) · 6 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Obesity Management: Pharmacotherapy, Bariatric Surgery, and Metabolic Outcomes | Obesity Classification, Assessment, and Treatment Selection | `obesity_class` | Obesity Classification and Clinical Assessment | `select` |  |  |  |
| Obesity Management: Pharmacotherapy, Bariatric Surgery, and Metabolic Outcomes | Obesity Classification, Assessment, and Treatment Selection | `obesity_workup` | Obesity Workup and Pre-Treatment Assessment — TSH (hypothyroidism: 5% of obesity); fasting glucose + HbA1c (T2DM); lipid panel (dyslipidemia); LFTs (MASH); CMP; CBC; uric acid (gout); HOMA-IR (insulin resistance); fasting insulin; sleep study (polysomnography or home sleep apnea test: OSA in 60-80% of severe obesity); ECG (bariatric pre-op); echocardiogram (pulmonary HTN if OSA or dyspnea); cortisol (24h urine or 1 mg DST) if Cushingoid features; genetic evaluation if early severe obesity (LEP, LEPR, MC4R, FTO); psychological evaluation for bariatric surgery candidates; dietary assessment; eating behavior screen (BES binge eating scale; NES night eating syndrome; YFAS Yale Food Addiction Scale); body composition (DEXA or BIA: percent fat vs lean mass); visceral adiposity (CT L4 cross-section; VAT above 100 cm2 = high risk); physical activity assessment; functional assessment (Disabilities of Arm, Shoulder, and Hand; 6MWT for cardiorespiratory fitness); readiness for change; social determinants (food security; neighborhood food environment; social support; health literacy) | `text` |  |  |  |
| Obesity Management: Pharmacotherapy, Bariatric Surgery, and Metabolic Outcomes | Pharmacotherapy, Bariatric Surgery, and Metabolic Outcomes | `obesity_glp1` | GLP-1 Receptor Agonists for Weight Management | `select` |  |  |  |
| Obesity Management: Pharmacotherapy, Bariatric Surgery, and Metabolic Outcomes | Pharmacotherapy, Bariatric Surgery, and Metabolic Outcomes | `bariatric_surgery` | Bariatric Surgery: RYGB, Sleeve, and Outcomes | `select` |  |  |  |
| Obesity Management: Pharmacotherapy, Bariatric Surgery, and Metabolic Outcomes | Pharmacotherapy, Bariatric Surgery, and Metabolic Outcomes | `obesity_metabolic` | Metabolic Effects and Weight Maintenance — WEIGHT REGAIN: most common long-term outcome without sustained treatment; 5-10% weight regain is normal after peak loss; above 20% weight regain: consider medication intensification or bariatric revision; ongoing pharmacotherapy indefinitely for most patients (obesity = chronic disease; require chronic treatment like DM or HTN); DURATION: AOM should be continued indefinitely if effective (above 5% weight loss at 12 weeks) and tolerated; SEMAGLUTIDE WITHDRAWAL: STEP 4 trial: stopping semaglutide = rapid weight regain; PRECISION trial (semaglutide + CT; recomposition); AOM combination therapy: semaglutide + naltrexone/bupropion; tirzepatide +/- lifestyle intensification; PRECISION: ORF (obesity-related fertility); weight loss + reproductive outcomes; POLYCYSTIC OVARY SYNDROME (PCOS): significant weight loss often restores ovulation and menstrual cycles; GLP-1 RA particularly effective for PCOS; obesity pharmacotherapy and cardiometabolic outcomes: SELECT trial (semaglutide): 20% MACE reduction; SURMOUNT-MMO (tirzepatide CV outcomes trial: ongoing); body weight setpoint hypothesis (leptin, ghrelin, neuropeptide Y circuits); PHARMACOGENOMICS: FTO, MC4R variants predict GLP-1 RA response; emerging individualized obesity medicine | `text` |  |  |  |
| Obesity Management: Pharmacotherapy, Bariatric Surgery, and Metabolic Outcomes | Pharmacotherapy, Bariatric Surgery, and Metabolic Outcomes | `obesity_notes` | Obesity/Bariatric Management Notes and Endocrinology/GI/Bariatric Surgery/Psychiatry/Dietitian/Primary Care Coordination | `textarea` |  |  |  |

### Obesity / Weight Mgmt — `endocrinology_obesity_weight_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Obesity and Metabolic Weight Management: Pharmacotherapy and Surgical Interventions | Obesity Classification, Metabolic Assessment, and Treatment Candidacy | `obesity_class` | BMI Classification: Underweight Below 18.5; Normal 18.5-24.9; Overweight 25-29.9; Obesity Class I 30-34.9; Class II 35-39.9; Class III Morbid 40+; Waist Circumference Men Above 40in 102cm Women Above 35in 88cm Visceral Risk; MASLD Metabolic Dysfunction-Associated Steatotic Liver Disease; Adipokines Leptin Resistance Adiponectin; Edmonton Obesity Staging System; Pharmacotherapy: BMI Above 30 or Above 27 with Comorbidity | `select` |  |  |  |
| Obesity and Metabolic Weight Management: Pharmacotherapy and Surgical Interventions | Obesity Classification, Metabolic Assessment, and Treatment Candidacy | `obesity_treatment` | Anti-Obesity Medications: GLP-1 RA Semaglutide Wegovy 2.4mg SC QW STEP 1 NEJM 2021 15.3% Weight Loss 15+ Months; STEP 4 Maintenance; SELECT CV Outcome Benefit MACE HR 0.80; Tirzepatide GIP+GLP-1 Zepbound 15mg QW SURMOUNT 22.5% Weight Loss 72W; Liraglutide Saxenda 3mg QD 8% Loss; Phentermine+Topiramate Qsymia ER 7.5/46-15/92mg; Naltrexone+Bupropion Contrave 32/360mg; Orlistat Xenical 120mg TID; RYGB 30% Bariatric Sleeve Gastrectomy 25%; LABS; GLP-1 Discontinuation Rebound -- ANTI-OBESITY PHARMACOTHERAPY: GLP-1 RECEPTOR AGONISTS [MOST EFFECTIVE APPROVED MEDICATIONS]: SEMAGLUTIDE SC WEEKLY [WEGOVY; 2.4 mg SC QW; STEP-1 NEJM 2021: 15.3% WEIGHT LOSS [vs 2.4% PLACEBO] AT 68W; STEP-4 [CONTINUED vs STOPPED]: REGAIN 6.9% CONTINUED vs 14.8% STOPPED; STEP-5 [2 YEARS]: MAINTAINED 15%+ WEIGHT LOSS; FDA 2021; SELECT TRIAL NEJM 2023 [ESTABLISHED CV + OBESITY; NO DM]: MACE HR 0.80 [20% CV EVENT REDUCTION]; FDA APPROVED SECONDARY CV PREVENTION 2024; DOSE ESCALATION [0.25 mg QW 4W; 0.5 mg QW 4W; 1 mg QW 4W; 1.7 mg QW 4W; 2.4 mg QW MAINTENANCE]; NAUSEA MOST COMMON; GASTROPARESIS PRE-OP CONCERN; PANCREATITIS RARE; MEDULLARY THYROID CA THEORETICAL [RODENT DATA; HUMAN DATA INSUFFICIENT CASUAL]]; TIRZEPATIDE [ZEPBOUND; DUAL GLP-1+GIP RECEPTOR AGONIST; SURMOUNT-1 NEJM 2022: 22.5% WEIGHT LOSS AT 72W [vs 2.4% PLACEBO] AT 15 mg; SURMOUNT-2 [DM]: 15.7% vs 3.3% AT 72W; SUPERIOR SEMAGLUTIDE SURPASS-7; FDA 2023 OBESITY; ESCALATION 2.5->5->7.5->10->12.5->15 mg QW OVER 20 WEEKS; NAUSEA; CONSTIPATION; WEIGHT LOSS SUPERIOR ALL AVAILABLE AGENTS]; LIRAGLUTIDE [SAXENDA; 3 mg SC QD; SCALE OBESITY+PREDIABETES: 8% WEIGHT LOSS; FDA 2014; DAILY VS WEEKLY [LESS CONVENIENT; LESS EFFECTIVE THAN SEMA]]; ORLISTAT [XENICAL; 120 mg TID WITH MEALS; LIPASE INHIBITOR [PANCREATIC]; PREVENTS 30% FAT ABSORPTION; 5-7% WEIGHT LOSS; GI SE [OIL SPOTTING; DIARRHEA; FECAL URGENCY; TAKE LOW-FAT DIET]; FDA 1999; ALLI 60 mg OTC]; PHENTERMINE+TOPIRAMATE ER [QSYMIA; 3.75/23 mg TITRATE TO 7.5/46 mg; MAX 15/92 mg QD; COMBINAT EFFECT; 10% WEIGHT LOSS; CONTROLLED SUBSTANCE IV [PHENTERMINE]; TERATOGENIC TOPIRAMATE; PREGNANCY TEST MONTHLY WOMEN; HEART RATE INCREASE; MOOD; FDA 2012]; NALTREXONE+BUPROPION [CONTRAVE; 8/90 mg TABLETS; ESCALATE 2 TABLETS BID [32/360 mg DAILY]; MECHANISM [PROOPIOMELANOCORTIN ARCUATE NUCLEUS; REWARD PATHWAY]; 5-6% WEIGHT LOSS; SEIZURES [DOSE-LIMIT]; NO MONOAMINE OXIDASE INHIBITORS; AVOID OPIOID DEPENDENCE; CARDIOVASCULAR SAFETY [LIGHT TRIAL INCOMPLETE]; FDA 2014]; SETMELANOTIDE [IMCIVREE; MC4R AGONIST; GENETIC OBESITY SYNDROMES [BARDET-BIEDL SYNDROME; POMC PCSK1 LEPR DEFICIENCY]; FDA 2020; RARE MONOGENIC]; CELLULOSE+CITRIC ACID [PLENITY; MEDICAL DEVICE; SUPERABSORBENT PARTICLES; FDA 2019 BMI 25-40; MODEST]; METABOLIC-BARIATRIC SURGERY [MBS]: ROUX-EN-Y GASTRIC BYPASS [RYGB; GOLD STANDARD 30+ YEARS; 30% SUSTAINED WEIGHT LOSS; DM REMISSION 60-80%; RESTRICTIVE+MALABSORPTIVE; DUMPING SYNDROME; NUTRITIONAL DEFICIENCIES [B12; IRON; CALCIUM; FOLATE; D]; ULCER RISK; ALCOHOL MISUSE RISK INCREASE POST]; SLEEVE GASTRECTOMY [SG; MOST PERFORMED; 70% STOMACH REMOVED; 25% WEIGHT LOSS; LESS NUTRITIONAL RISK THAN RYGB; GERD WORSENING; DM REMISSION 50%]; ADJUSTABLE GASTRIC BAND [AGB; DECLINING; LESS DURABLE; REMOVABLE]; BILIOPANCREATIC DIVERSION [BPD-DS; HIGHEST WEIGHT LOSS 35-40%; HIGHEST NUTRITIONAL RISK]; PERIOPERATIVE [LABS TRIAL; LOOK AHEAD; RCTs MBS SUPERIOR MEDICAL; SAGES 2022 GUIDELINES]; ENDOSCOPIC [INTRAGASTRIC BALLOON [ORBERA; OBALON; 6M]; ENDOSCOPIC SLEEVE GASTROPLASTY [ESG; APOLLO OverStitch; 15% WEIGHT LOSS; OUTPATIENT]; ASPIRE ASSIST]; GLP-1 RA POST-BARIATRIC [REGAIN; SURMOUNT AFTER MBS TIRZEPATIDE 18% ADDITIONAL WEIGHT LOSS POST-REGAIN] | `text` |  |  |  |
| Obesity and Metabolic Weight Management: Pharmacotherapy and Surgical Interventions | Obesity and Weight Management Notes | `obesity_mgmt_notes` | Obesity and Weight Management Notes and Endocrinology/Bariatric Surgery/Nutrition/Dietitian/Psychology Behavioral Health/Primary Care/Pharmacy/Nursing/Sleep Medicine/Hepatology MASLD Coordination | `textarea` |  |  |  |

### Obesity Management — `endocrinology_obesity_weight_management_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Obesity: Diagnosis, Medical Pharmacotherapy, and Bariatric Surgery | Obesity Classification, Complications, and Lifestyle Foundation | `ob_class` | BMI: Overweight 25-29.9, Obesity I 30-34.9, II 35-39.9, III Above 40; ABCD Adiposity-Based Chronic Disease; Waist Circumference Above 88cm Women 102cm Men; Metabolic Syndrome; Lifestyle Intervention Cornerstone | `select` |  |  |  |
| Obesity: Diagnosis, Medical Pharmacotherapy, and Bariatric Surgery | Obesity Classification, Complications, and Lifestyle Foundation | `ob_pharmacotherapy` | Pharmacotherapy: GLP-1 RA Semaglutide WEGOVY 2.4mg STEP1 14.9%, Tirzepatide SURMOUNT-1 20.9% GIP+GLP-1; Liraglutide SCALE 5.4%; Orlistat Lipase Inhibitor; Phentermine/Topiramate QSYMIA CONQUER; Bupropion/Naltrexone CONTRAVE -- OBESITY PHARMACOTHERAPY [BMI ABOVE 30 OR ABOVE 27 WITH COMORBIDITY; ADJUNCT TO LIFESTYLE]: GLP-1 RECEPTOR AGONISTS [STRONGEST WEIGHT LOSS EFFICACY]: SEMAGLUTIDE [WEGOVY; 2.4 mg SQ WEEKLY; TITRATE FROM 0.25 mg Q4W x16W TO 2.4 mg; STEP1 TRIAL NEJM 2021: SEMAGLUTIDE vs PLACEBO [NO DM; BMI ABOVE 30]: WEIGHT LOSS 14.9% vs 2.4% AT 68 WEEKS; 50.5% LOST ABOVE 15%; STEP2 [T2DM]: 9.6% vs 3.4%; STEP3 [INTENSIVE BEHAVIORAL]: 16.0% vs 5.7%; STEP4 [MAINTENANCE]: REGAIN AFTER DISCONTINUATION [WEIGHT CYCLING]; FDA 2021; MECHANISM: GLP-1 AGONIST CENTRAL SATIETY + DELAYED GASTRIC EMPTYING; GI SIDE EFFECTS [NAUSEA 44%; VOMITING; DIARRHEA; DOSE-RELATED; TITRATE SLOWLY; AVOID IN PERSONAL/FAMILY HISTORY MEDULLARY THYROID CARCINOMA; MEN2]; PANCREATITIS RISK; SEMAGLUTIDE ORAL [RYBELSUS 3/7/14 mg QD; LOWER WEIGHT LOSS THAN SQ; FDA T2DM]; TIRZEPATIDE [ZEPBOUND; DUAL GIP + GLP-1 RA; FIRST DUAL INCRETIN; SURMOUNT-1 NEJM 2022: TIRZEPATIDE 5/10/15 mg vs PLACEBO [NON-DM]: WEIGHT LOSS: 5 mg 15.0%; 10 mg 19.5%; 15 mg 20.9% vs 3.1% PLACEBO; 37.0% ACHIEVED ABOVE 20% WEIGHT LOSS ON 15 mg; SUPERIOR TO SEMAGLUTIDE INDIRECTLY; SURMOUNT-2 [T2DM]: 12.8-14.7% WEIGHT LOSS; FDA 2023 OBESITY; SAME DOSE 2.5 mg x4W TITRATE TO 5-15 mg QW SQ; GI SIDE EFFECTS SIMILAR]; LIRAGLUTIDE [SAXENDA; 3.0 mg SQ QD; SCALE OBESITY/PREDIABETES NEJM 2015: LIRAGLUTIDE vs PLACEBO: WEIGHT LOSS 8.4% vs 2.8% AT 56 WEEKS; 63.2% LOST ABOVE 5%; SCALE DM; SCALE MAINTENANCE; LESS EFFECTIVE THAN SEMAGLUTIDE/TIRZEPATIDE; DAILY INJECTION LESS CONVENIENT; FDA 2014]; ORLISTAT [XENICAL; 120 mg TID WITH MEALS; OTC [ALLI 60 mg]; LIPASE INHIBITOR [BLOCKS 30% DIETARY FAT ABSORPTION]; MODEST EFFICACY [3-5% WEIGHT LOSS vs PLACEBO]; GI SIDE EFFECTS [OILY SPOTTING; FECAL URGENCY; INCONTINENCE; HIGH-FAT MEAL = PRONOUNCED]; MALABSORPTION [FAT-SOLUBLE VITAMINS A/D/E/K; SUPPLEMENT 2H AWAY]; CYCLOSPORINE LEVEL REDUCED]; PHENTERMINE + TOPIRAMATE ER [QSYMIA; SYMPATHOMIMETIC + ANTICONVULSANT; CONQUER TRIAL LANCET 2011: 15/92 mg: WEIGHT LOSS 10.9% vs 1.6%; 70% LOST ABOVE 5%; FDA 2012; REMS PROGRAM [TERATOGENIC; MONTHLY PREGNANCY TEST; EFFECTIVE CONTRACEPTION REQUIRED]; SIDE EFFECTS: PARESTHESIAS [CARBONIC ANHYDRASE]; COGNITIVE SLOWING; TACHYCARDIA; TASTE DISTURBANCE; CONTRAINDICATED: GLAUCOMA; HYPERTHYROIDISM; MAOIs WITHIN 14 DAYS]; BUPROPION + NALTREXONE ER [CONTRAVE; COR-I TRIAL OBESITY 2010: WEIGHT LOSS 5% vs 1.3%; COR-II; COR-DIABETES; FDA 2014; MECHANISM: HYPOTHALAMIC DOPAMINE + OPIOID MODULATION; CONTRAINDICATIONS: SEIZURE HISTORY; OPIOID USE/WITHDRAWAL; UNCONTROLLED HTN; MAOIs; BULIMIA; ANOREXIA]; PHENTERMINE [ADIPEX; SHORT-TERM [SCHEDULE IV; 3-12 WEEKS]; MOST PRESCRIBED; WELL-STUDIED SHORT-TERM; LIMITED LONG-TERM DATA; CAUTION HTN/CV DISEASE; TACHYCARDIA]; OBESITY PHARMACOTHERAPY SELECTION [INDIVIDUALIZE]: T2DM [SEMAGLUTIDE/TIRZEPATIDE: GLYCEMIC + WEIGHT DUAL BENEFIT; PREFERRED]; NO DM HIGHEST WEIGHT LOSS [TIRZEPATIDE 15 mg]; COST [ORLISTAT CHEAPEST; GLP-1 RA EXPENSIVE BUT MOST EFFECTIVE]; PRIOR SEIZURE [AVOID BUPROPION/NALTREXONE + TOPIRAMATE]; HISTORY GALLSTONES [MONITOR WITH GLP-1 RA [CHOLESTASIS RISK]; DIETARY FAT AVOIDANCE]; PREGNANCY PLANNING [ORLISTAT SAFEST; AVOID QSYMIA]; DISCONTINUATION [WEIGHT REGAIN COMMON; TREAT AS CHRONIC DISEASE] | `text` |  |  |  |
| Obesity: Diagnosis, Medical Pharmacotherapy, and Bariatric Surgery | Bariatric Surgery: Procedures, Outcomes, and Post-Op Care | `ob_bariatric` | Criteria BMI Above 40 or Above 35 with Comorbidity; RYGB Gold Standard 30% EWL; Sleeve Gastrectomy 60% EWL; Adjustable Gastric Band Lowest; T2DM Remission 57% RYGB STAMPEDE NEJM 2012; Micronutrient Deficiencies B12 Iron Calcium | `select` |  |  |  |
| Obesity: Diagnosis, Medical Pharmacotherapy, and Bariatric Surgery | Bariatric Surgery: Procedures, Outcomes, and Post-Op Care | `ob_notes` | Obesity/Weight Management Notes and Endocrinology/Bariatric Surgery/Nutrition/Behavioral Health/Cardiology/Sleep Medicine/Orthopedics/Physical Therapy Coordination | `textarea` |  |  |  |

### Obesity Management — `endocrinology_obesity_management_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Obesity — Pharmacotherapy and Surgical Options | Assessment, Pharmacotherapy, and Bariatric Surgery | `ob_f1` | Obesity Evaluation: CLASSIFICATION (BMI = Weight kg Divided By Height m Squared; OVERWEIGHT 25-29.9; OBESITY Class I 30-34.9; Class II 35-39.9; Class III Severe Morbid Over 40; WAIST CIRCUMFERENCE Men Over 102 cm Women Over 88 cm Metabolic Risk; Visceral Adiposity); HEALTH CONSEQUENCES: CARDIOVASCULAR HTN DM2 Dyslipidemia Sleep Apnea Coronary Artery Disease HF; MALIGNANCY 13 Types Breast Endometrial Colon Liver Pancreatic Kidney; MUSCULOSKELETAL OA Hip Knee; GERD Hiatal Hernia; NAFLD MASLD Cirrhosis; Infertility PCOS; Mental Health Depression Anxiety; COMORBIDITY-BASED TREATMENT THRESHOLD (BMI Over 30 = Pharmacotherapy Acceptable; BMI 27 Plus Comorbidity = Also; BMI Over 35 Plus Comorbidity Or Over 40 = Bariatric; DISCUSS RISKS BENEFITS PATIENT VALUES); EVALUATION: METABOLIC SYNDROME (3 Of 5: Waist Over 102/88 cm; TG Over 150; HDL Under 40/50; BP Over 130/85; FG Over 100; Risk DM2 CVD); LABS: Fasting Glucose HbA1c; Lipid Panel; TSH Hypothyroid; LFTs MASLD; PCOS Workup Women; Cortisol Cushing If Features; SLEEP APNEA SCREEN ESS Berlin; ABCD A1C BP Cholesterol Depression; OBESITY TREATMENT PYRAMID: Level 1 LIFESTYLE BEHAVIOR (Foundation All; Structured Diet Reduced Calorie 500-750 kcal Deficit/D; Physical Activity 150-300 Min/W Moderate; Behavioral Modification Cognitive Strategies Self-Monitoring; 5-10 pct Weight Loss Reduces Comorbidities Significantly; Level 2 PHARMACOTHERAPY; Level 3 DEVICES; Level 4 BARIATRIC SURGERY) | `text` |  |  |  |
| Obesity — Pharmacotherapy and Surgical Options | Assessment, Pharmacotherapy, and Bariatric Surgery | `ob_f2` | GLP-1 Medications and Bariatric Surgery | `select` |  |  |  |

### Obesity Medicine — `endocrinology_obesity_medicine_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Obesity — Anti-Obesity Medications and Surgery | Anti-Obesity Pharmacotherapy | `ob_f1` | Anti-Obesity Medications (BMI 30+ or 27+ with Comorbidity): SEMAGLUTIDE (Wegovy) 2.4 mg SQ Weekly (STEP 1: -14.9% Body Weight; SELECT Trial 20% MACE Reduction Overweight/Obese Without DM); TIRZEPATIDE (Zepbound) GLP-1/GIP 15 mg SQ Weekly (SURMOUNT-1: -20.9%; Superior Semaglutide SURMOUNT-5); LIRAGLUTIDE (Saxenda) 3 mg SQ Daily (Older; Less Effective); GLP-1 SIDE EFFECTS: Nausea; Vomiting; Constipation; Pancreatitis Rare; Thyroid C-Cell (Medullary Thyroid Cancer Black Box Animal Data); PHENTERMINE-TOPIRAMATE ER (Qsymia) 7.5/46-15/92 mg QAM (-8-10%; Teratogenic; Monthly Pregnancy Test); NALTREXONE-BUPROPION (Contrave) 16/180 mg BID (-6%; Seizure Risk; Avoid Opioid Dependents); ORLISTAT 120 mg TID (-3-4%; Steatorrhea; Fat-Soluble Vitamin Loss); WEIGHT REGAIN: 50-70% Within 1 Year of Stopping; Chronic Treatment Needed; SET-POINT: Hypothalamic Regulation Overcomes Adaptive Thermogenesis with Pharmacotherapy | `text` |  |  |  |
| Obesity — Anti-Obesity Medications and Surgery | Anti-Obesity Pharmacotherapy | `ob_f2` | Bariatric Surgery and Lifestyle | `select` |  |  |  |

### Osteoporosis — `endocrinology_osteoporosis_detail_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Osteoporosis — DEXA Screening, FRAX Risk, Bisphosphonates, and Anabolic Therapy | Osteoporosis Screening, DEXA Interpretation, and FRAX Risk | `osteo_f1` | Osteoporosis Evaluation: DEFINITION (LOW BONE MASS MICROARCHITECTURAL DETERIORATION; INCREASED FRACTURE RISK; EPIDEMIOLOGY (200 MILLION WORLDWIDE; 10 MILLION US; FEMALE PREDOMINANCE 80 pct; MAJOR FRACTURES: HIP VERTEBRAL WRIST; HIP FRACTURE 1-YEAR MORTALITY 20-30 pct; RISK FACTORS (FEMALE SEX; OLDER AGE; ESTROGEN DEFICIENCY MENOPAUSE; LOW BODY WEIGHT BMI UNDER 20; FAMILY HISTORY FRACTURE; SMOKING; ALCOHOL OVER 3 DRINKS DAILY; GLUCOCORTICOID USE OVER 5 mg PREDNISONE 3 MONTHS; SECONDARY CAUSES: RHEUMATOID ARTHRITIS CELIAC THYROID EXCESS PRIMARY HYPERPARATHYROIDISM CKD; DEXA SCREENING RECOMMENDATIONS (WOMEN OVER 65 ALL; POSTMENOPAUSAL UNDER 65 WITH RISK FACTORS; MEN OVER 70; FRACTURE; GLUCOCORTICOID THERAPY; CLINICAL INTERPRETATION T-SCORE (NORMAL: T-SCORE ABOVE MINUS 1.0; OSTEOPENIA LOW BONE MASS: MINUS 1.0 TO MINUS 2.5; OSTEOPOROSIS: T-SCORE BELOW MINUS 2.5; SEVERE OSTEOPOROSIS: MINUS 2.5 PLUS FRAGILITY FRACTURE; SITES: HIP TOTAL HIP FEMORAL NECK LUMBAR SPINE; FEMORAL NECK LOWEST T-SCORE FOR CLASSIFICATION; FRAX FRACTURE RISK ASSESSMENT TOOL (10-YEAR PROBABILITY MAJOR OSTEOPOROTIC FRACTURE; INPUTS: AGE SEX WEIGHT HEIGHT; PRIOR FRACTURE; PARENT HIP FRACTURE; SMOKING; ALCOHOL; RHEUMATOID ARTHRITIS; SECONDARY OSTEOPOROSIS; GLUCOCORTICOIDS; FEMORAL NECK T-SCORE; TREAT IF MAJOR FRACTURE RISK OVER 20 pct Or HIP OVER 3 pct) | `text` |  |  |  |
| Osteoporosis — DEXA Screening, FRAX Risk, Bisphosphonates, and Anabolic Therapy | Osteoporosis Screening, DEXA Interpretation, and FRAX Risk | `osteo_f2` | Antiresorptive and Anabolic Therapy Decision | `select` |  |  |  |

### Osteoporosis / Fracture Prevention — `endocrinology_osteoporosis_fracture_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Osteoporosis — Fracture Risk, Treatment Selection, and Monitoring | FRAX and DXA Assessment | `dxa_result` | DXA T-Score Classification (WHO) | `select` |  |  |  |
| Osteoporosis — Fracture Risk, Treatment Selection, and Monitoring | FRAX and DXA Assessment | `frax_score` | FRAX 10-Year Hip Fracture Risk (%; input: age, sex, BMI, prior fracture, parental hip fracture Hx, smoking, glucocorticoid use, RA, secondary osteoporosis, alcohol >=3 units/day, femoral neck T-score (optional); treat if >=3% hip fracture or >=20% major osteoporotic fracture; use country-specific FRAX; limitation: underestimates for frequent fallers, prior vertebral fractures, DXA at other sites) | `number` |  |  |  |
| Osteoporosis — Fracture Risk, Treatment Selection, and Monitoring | Bisphosphonate and Anabolic Therapy | `antiresorptive` | Antiresorptive Therapy | `select` |  |  |  |
| Osteoporosis — Fracture Risk, Treatment Selection, and Monitoring | Bisphosphonate and Anabolic Therapy | `anabolic` | Anabolic Therapy (Severe/Refractory) | `select` |  |  |  |

### Osteoporosis Management — `endocrinology_osteoporosis_cf`

Screen: 1 page(s) · 3 section(s) · 23 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Osteoporosis Management | Fracture Risk Assessment | `ost_visit_type` | Visit Type | `select` |  |  |  |
| Osteoporosis Management | Fracture Risk Assessment | `ost_dexa_tscore_spine` | DXA T-score — Lumbar Spine (most sensitive site for treatment monitoring) | `text` |  |  |  |
| Osteoporosis Management | Fracture Risk Assessment | `ost_dexa_tscore_hip` | DXA T-score — Total Hip (WHO diagnostic reference) | `text` |  |  |  |
| Osteoporosis Management | Fracture Risk Assessment | `ost_dexa_tscore_femoral` | DXA T-score — Femoral Neck | `text` |  |  |  |
| Osteoporosis Management | Fracture Risk Assessment | `ost_dexa_date` | DXA Date | `date` |  |  |  |
| Osteoporosis Management | Fracture Risk Assessment | `ost_who_category` | WHO Diagnostic Category | `select` |  |  |  |
| Osteoporosis Management | Fracture Risk Assessment | `ost_frax_hip` | FRAX 10-Year Hip Fracture Probability (%) | `text` |  |  |  |
| Osteoporosis Management | Fracture Risk Assessment | `ost_frax_major` | FRAX 10-Year Major Osteoporotic Fracture Probability (%) — treat if above 20% (or above 3% hip) | `text` |  |  |  |
| Osteoporosis Management | Fracture Risk Assessment | `ost_prior_fracture` | Prior Fragility Fracture | `select` |  |  |  |
| Osteoporosis Management | Risk Factors and Secondary Causes | `ost_secondary_cause` | Secondary Causes Evaluated | `select` |  |  |  |
| Osteoporosis Management | Risk Factors and Secondary Causes | `ost_calcium_intake` | Estimated Dietary Calcium Intake (mg/day) — target 1200 mg/day for women over 50; food-first approach | `text` |  |  |  |
| Osteoporosis Management | Risk Factors and Secondary Causes | `ost_vitamin_d_level` | 25-OH Vitamin D Level (ng/mL) — target above 30 ng/mL; above 40-60 ng/mL for treatment response | `text` |  |  |  |
| Osteoporosis Management | Risk Factors and Secondary Causes | `ost_smoking` | Smoking Status | `select` |  |  |  |
| Osteoporosis Management | Risk Factors and Secondary Causes | `ost_alcohol` | Alcohol Intake | `select` |  |  |  |
| Osteoporosis Management | Pharmacologic Treatment Plan | `ost_bisphosphonate` | Bisphosphonate Therapy (antiresorptive — first-line for most) | `select` |  |  |  |
| Osteoporosis Management | Pharmacologic Treatment Plan | `ost_bisphosphonate_duration` | Bisphosphonate Duration and Drug Holiday | `select` |  |  |  |
| Osteoporosis Management | Pharmacologic Treatment Plan | `ost_denosumab` | Denosumab (Prolia) — antiresorptive RANKL inhibitor | `select` |  |  |  |
| Osteoporosis Management | Pharmacologic Treatment Plan | `ost_anabolic` | Anabolic Therapy (bone-building — for severe or very high risk) | `select` |  |  |  |
| Osteoporosis Management | Pharmacologic Treatment Plan | `ost_calcium_supplement` | Calcium Supplementation | `select` |  |  |  |
| Osteoporosis Management | Pharmacologic Treatment Plan | `ost_vitamin_d_supplement` | Vitamin D Supplementation | `select` |  |  |  |
| Osteoporosis Management | Pharmacologic Treatment Plan | `ost_next_dexa` | Next DXA Timing | `select` |  |  |  |
| Osteoporosis Management | Pharmacologic Treatment Plan | `ost_exercise` | Exercise Prescription | `select` |  |  |  |
| Osteoporosis Management | Pharmacologic Treatment Plan | `ost_notes` | Osteoporosis Management Notes | `textarea` |  |  |  |

### PCOS — `endocrinology_pcos_cf`

Screen: 1 page(s) · 3 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Polycystic Ovary Syndrome: Rotterdam Diagnosis, Metabolic Comorbidities, and Management | PCOS Diagnosis: Rotterdam Criteria, Androgen Evaluation, and Phenotypes | `pcos_class` | PCOS Rotterdam 2003 Criteria: 2 of 3 Required: Oligo-Anovulation Irregular Cycles Less Than 8 Per Year or Greater Than 35 Days; Clinical Biochemical Androgen Excess Hirsutism Ferriman-Gallwey Above 4-6 Acne Alopecia Testosterone Free Total Elevated; Polycystic Ovarian Morphology PCOM 12+ Follicles 2-9mm One Ovary or Volume Above 10cc Ultrasound; Exclude Secondary Causes: Thyroid Disease TSH; Hyperprolactinemia Prolactin; Non-Classical CAH 17-OHP Basal Above 2 or Stimulated Above 10; Cushings 24H UFC; Androgen-Secreting Tumor Rapid Virilization; Phenotypes A B C D; Phenotype A Classic All 3; Phenotype B Anovulation+Hyperandrogenism No PCOM; Phenotype C Hyperandrogenism+PCOM Regular Cycles; Phenotype D Anovulation+PCOM No Biochemical Androgen; AMH Anti-Mullerian Hormone Elevated PCOS; SHBG Low Increases Free Androgen; LH/FSH Ratio Above 2 Not Diagnostic But Supportive; Metabolic Assessment Fasting Glucose Insulin HOMA-IR HbA1c 2H OGTT | `select` |  |  |  |
| Polycystic Ovary Syndrome: Rotterdam Diagnosis, Metabolic Comorbidities, and Management | PCOS Diagnosis: Rotterdam Criteria, Androgen Evaluation, and Phenotypes | `pcos_metabolic` | PCOS Metabolic Comorbidities: Insulin Resistance 50-70% PCOS; Impaired Fasting Glucose; IGT 25%; T2DM Lifetime Risk 5-10x; GLP-1RA Emerging Semaglutide Weight Loss Metabolic; MetS Waist Above 88cm Women HDL Below 50 Triglycerides Above 150 BP Elevated Glucose; NAFLD Non-Alcoholic Fatty Liver 70% PCOS; OSA Obstructive Sleep Apnea; Endometrial Cancer Risk 2-3x Anovulation Unopposed Estrogen; Cardiovascular Risk CVD LDL Atherosclerosis CIMT; Depression Anxiety QOL Infertility Body Image; Pregnancy Complications Gestational DM Preeclampsia; Long-Term Surveillance Annual Glucose Lipids BP BMI; Metabolic Assessment HOMA-IR Fasting Glucose Insulin; Progestin Withdrawal Before Endometrial Biopsy Anovulation 6-12M -- PCOS METABOLIC COMORBIDITIES: INSULIN RESISTANCE [IR; HALLMARK 50-70% PCOS REGARDLESS BMI; MECHANISM: POST-RECEPTOR SERINE PHOSPHORYLATION IMPAIR GLUCOSE TRANSPORT; COMPENSATORY HYPERINSULINEMIA STIMULATES ANDROGEN PRODUCTION THECA CELLS; REDUCES SHBG LIVER; AMPLIFIES HYPERANDROGENISM]: ASSESSMENT [HOMA-IR = [FASTING GLUCOSE mg/dL x FASTING INSULIN uIU/mL] / 405; ABOVE 2.5-3.0 = IR; 2H OGTT 75g GOLD STANDARD T2DM SCREEN]; METABOLIC SYNDROME [PREVALENCE 30-40% PCOS; ATP-III CRITERIA: 3 OF 5: WAIST ABOVE 88 cm; HDL BELOW 50 mg/dL; TRIGLYCERIDES ABOVE 150 mg/dL; BP ABOVE 130/85; FASTING GLUCOSE ABOVE 100]; PREDIABETES-T2DM [25% IMPAIRED GLUCOSE TOLERANCE; 8-10% T2DM; SCREEN 75g 2H OGTT EVERY 1-3 YEARS ALL PCOS; ANNUAL HbA1c]; NAFLD [NON-ALCOHOLIC FATTY LIVER; 70% PCOS; AST ALT ELEVATION; LIVER STEATOSIS ULTRASOUND; NAFLD FIBROSIS SCORE]; OSA [OBSTRUCTIVE SLEEP APNEA; 5-30% PCOS; SCREEN EPWORTH POLYSOMNOGRAPHY; ASSOCIATED INSULIN RESISTANCE; CPAP]; CARDIOVASCULAR [LONG-TERM CVD RISK ELEVATED; CAROTID IMT INCREASED; ENDOTHELIAL DYSFUNCTION; STATIN IF DYSLIPIDEMIA; CLINICAL ASCVD RISK CALCULATORS; LIPID PANEL ANNUAL]; ENDOMETRIAL CANCER [2-3x RISK; UNOPPOSED ESTROGEN ANOVULATION; ENDOMETRIAL BIOPSY IF ABOVE 40 YEARS ABNORMAL BLEEDING; PROGESTIN PROTECTION: MENSES INDUCTION Q1-3M OR OCP]; DEPRESSION/ANXIETY [PREVALENCE 30-40%; SCREEN PHQ-9 GAD-7; BODY DYSMORPHIA INFERTILITY STRESS; REFER BEHAVIORAL HEALTH]; PREGNANCY COMPLICATIONS [GESTATIONAL DM; PREECLAMPSIA; PRETERM BIRTH; EARLY PREGNANCY LOSS; MONITOR CLOSELY IF PREGNANT]; SURVEILLANCE [ANNUAL: GLUCOSE HbA1c; LIPID PANEL; BP; BMI WAIST; THYROID TSH; SLEEP QUESTIONNAIRE] | `text` |  |  |  |
| Polycystic Ovary Syndrome: Rotterdam Diagnosis, Metabolic Comorbidities, and Management | PCOS Management: Ovulation Induction, Hirsutism, Menstrual Regulation | `pcos_treatment` | PCOS Treatment Goals: Lifestyle Weight Loss 5-10% BMI Reduces Androgens Restores Ovulation; Regular Exercise 150 Min Moderate; Menstrual Regulation: Combined OCP Low-Dose Ethinyl Estradiol 20-35mcg Progestin Anti-Androgenic Drospirenone Norgestimate Dienogest; Progestin-Only Norethindrone Medroxyprogesterone Withdrawal Q3M; IUD Mirena Progesterone; Hyperandrogenism Hirsutism: Spironolactone 50-200mg QD Androgen Receptor Blocker; Flutamide Lower Dose Hepatotoxic; Finasteride 5-ARi; Eflornithine Topical Vaniqa; Laser Electrolysis Definitive; OCP Also Anti-Androgenic; Ovulation Induction Fertility: Letrozole 2.5-7.5mg Aromatase Inhibitor Day 3-7 Superior Clomiphene PPCOS II NEJM 2014; Clomiphene 50-150mg QD x5 Days; Metformin Add-On Improves Response; FSH Injectable Gonadotropins; IUI Insemination; IVF Fragile Syndrome Freeze-All OHSS Risk; Insulin Sensitizers: Metformin 500-2000mg QD Extended Release; Inositol Myo-Inositol D-Chiro Supplement; GLP-1RA Semaglutide Emerging Weight IR; Pioglitazone Less Preferred; OHSS Ovarian Hyperstimulation Syndrome Leuprolide Trigger Not HCG | `select` |  |  |  |
| Polycystic Ovary Syndrome: Rotterdam Diagnosis, Metabolic Comorbidities, and Management | PCOS Management: Ovulation Induction, Hirsutism, Menstrual Regulation | `pcos_notes_detail` | PCOS Management Plan and Notes: Rotterdam Phenotype, Ferriman-Gallwey Score, Testosterone Level, AMH, HOMA-IR, BMI and Waist, Current OCP or Progestin, Spironolactone Dose and K+ Monitoring, Ovulation Induction Plan Letrozole Cycles, Fertility Goals, Metformin Dose, GLP-1RA if Obese, Endometrial Protection Status, Annual Metabolic Surveillance Schedule, Mental Health Screen, Coordination Notes | `textarea` |  |  |  |
| Polycystic Ovary Syndrome: Rotterdam Diagnosis, Metabolic Comorbidities, and Management | PCOS Management Notes | `pcos_mgmt_notes` | PCOS Management Notes and Endocrinology or OB-Gyn Specialist/Reproductive Endocrinology Fertility/Pharmacy OCP Spironolactone/Dermatology Hirsutism Acne/Nutrition Dietitian/Mental Health Psychology Infertility Stress/Social Work/Cardiology CVD Risk/Gastroenterology NAFLD/Sleep Medicine OSA/Nursing Education/Coordination Notes | `textarea` |  |  |  |

### PCOS — `pcos_cf`

Screen: 1 page(s) · 4 section(s) · 21 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| PCOS Evaluation | Rotterdam Criteria | `irregular_menses` | Oligo/anovulation (irregular or absent menses) | `checkbox` |  |  |  |
| PCOS Evaluation | Rotterdam Criteria | `hyperandrogenism_clinical` | Clinical hyperandrogenism (hirsutism/acne/alopecia) | `checkbox` |  |  |  |
| PCOS Evaluation | Rotterdam Criteria | `hyperandrogenism_biochemical` | Biochemical hyperandrogenism (elevated testosterone/DHEAS) | `checkbox` |  |  |  |
| PCOS Evaluation | Rotterdam Criteria | `pco_morphology` | Polycystic ovarian morphology on ultrasound | `checkbox` |  |  |  |
| PCOS Evaluation | Hormonal Labs | `testosterone_total` | Total Testosterone (ng/dL) | `number` |  |  |  |
| PCOS Evaluation | Hormonal Labs | `free_androgen_index` | Free Androgen Index or Free Testosterone | `number` |  |  |  |
| PCOS Evaluation | Hormonal Labs | `dheas` | DHEAS (mcg/dL) | `number` |  |  |  |
| PCOS Evaluation | Hormonal Labs | `lh_fsh_ratio` | LH/FSH Ratio | `number` |  |  |  |
| PCOS Evaluation | Hormonal Labs | `amh` | Anti-Mullerian Hormone (ng/mL) | `number` |  |  |  |
| PCOS Evaluation | Hormonal Labs | `prolactin` | Prolactin (ng/mL) | `number` |  |  |  |
| PCOS Evaluation | Hormonal Labs | `tsh` | TSH (rule out thyroid disorder) | `number` |  |  |  |
| PCOS Evaluation | Metabolic Screening | `bmi` | BMI | `number` |  |  |  |
| PCOS Evaluation | Metabolic Screening | `waist_circumference_cm` | Waist Circumference (cm) | `number` |  |  |  |
| PCOS Evaluation | Metabolic Screening | `fasting_glucose` | Fasting Glucose (mg/dL) | `number` |  |  |  |
| PCOS Evaluation | Metabolic Screening | `hba1c` | HbA1c (%) | `number` |  |  |  |
| PCOS Evaluation | Metabolic Screening | `ogtt_done` | 75g OGTT performed (preferred over fasting in PCOS) | `checkbox` |  |  |  |
| PCOS Evaluation | Treatment Plan | `goals` | Primary Treatment Goal | `select` |  |  |  |
| PCOS Evaluation | Treatment Plan | `ocp` | Combined oral contraceptive pill prescribed | `checkbox` |  |  |  |
| PCOS Evaluation | Treatment Plan | `metformin` | Metformin prescribed (metabolic / ovulation induction) | `checkbox` |  |  |  |
| PCOS Evaluation | Treatment Plan | `spironolactone` | Spironolactone prescribed (hirsutism/acne) | `checkbox` |  |  |  |
| PCOS Evaluation | Treatment Plan | `notes` | Assessment and Plan | `textarea` |  |  |  |

### PCOS Management — `endo_polycystic_ovary_syndrome_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Polycystic Ovary Syndrome (PCOS) Comprehensive Management | Rotterdam Criteria (need 2 of 3) | `oligo_ovulation` | Oligo-ovulation or anovulation (irregular cycles <21 days or >35 days; or <8 periods per year) | `checkbox` |  |  |  |
| Polycystic Ovary Syndrome (PCOS) Comprehensive Management | Rotterdam Criteria (need 2 of 3) | `hyperandrogenism` | Clinical or biochemical hyperandrogenism (hirsutism: Ferriman-Gallwey score >=8; acne; alopecia; or elevated total/free testosterone) | `checkbox` |  |  |  |
| Polycystic Ovary Syndrome (PCOS) Comprehensive Management | Rotterdam Criteria (need 2 of 3) | `polycystic_ovaries` | Polycystic ovaries on ultrasound (PCOM: >=20 follicles 2-9 mm per ovary OR ovarian volume >=10 mL on either ovary) | `checkbox` |  |  |  |
| Polycystic Ovary Syndrome (PCOS) Comprehensive Management | Laboratory Evaluation | `testosterone` | Total Testosterone (ng/dL; elevated in PCOS; assess in morning) | `number` |  |  |  |
| Polycystic Ovary Syndrome (PCOS) Comprehensive Management | Laboratory Evaluation | `shbg` | SHBG (low in PCOS with insulin resistance; calculate free testosterone) | `text` |  |  |  |
| Polycystic Ovary Syndrome (PCOS) Comprehensive Management | Laboratory Evaluation | `dhea_s` | DHEA-S (adrenal androgen; markedly elevated >700 = consider adrenal tumor or CAH) | `text` |  |  |  |
| Polycystic Ovary Syndrome (PCOS) Comprehensive Management | Laboratory Evaluation | `insulin_resistance` | Fasting glucose + insulin (HOMA-IR; 2-hour GTT if impaired fasting glucose) | `text` |  |  |  |
| Polycystic Ovary Syndrome (PCOS) Comprehensive Management | Laboratory Evaluation | `lh_fsh_ratio` | LH/FSH ratio (often >2:1 in PCOS; test early in cycle if menstruating) | `text` |  |  |  |
| Polycystic Ovary Syndrome (PCOS) Comprehensive Management | Laboratory Evaluation | `tsh_prolactin` | TSH + Prolactin (rule out thyroid disease and hyperprolactinemia as alternate cause) | `text` |  |  |  |
| Polycystic Ovary Syndrome (PCOS) Comprehensive Management | Treatment by Goal | `cycle_regulation` | Menstrual Cycle Regulation (no pregnancy desired) | `select` |  |  |  |
| Polycystic Ovary Syndrome (PCOS) Comprehensive Management | Treatment by Goal | `hirsutism_treatment` | Hirsutism Treatment (spironolactone 50-100 mg/day — requires contraception; finasteride; electrolysis; laser hair removal; OCP + anti-androgen combination) | `text` |  |  |  |
| Polycystic Ovary Syndrome (PCOS) Comprehensive Management | Treatment by Goal | `fertility_treatment` | Fertility Treatment (if desired: letrozole first-line — superior to clomiphene for PCOS; metformin adjunct; referral to REI for IVF if clomiphene/letrozole fail) | `text` |  |  |  |

### Pheochromocytoma — `endocrinology_pheochromocytoma_cf`

Screen: 1 page(s) · 2 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pheochromocytoma and Paraganglioma: Diagnosis, Genetics, Perioperative Management, and Advanced Disease | PPGL Diagnosis: Biochemistry, Imaging, and Genetic Testing | `ppgl_biochem` | Plasma Free Metanephrines Sensitivity 97%, 24h Urine Fractionated, Ga-68 DOTATATE PET Superior, MIBG | `select` |  |  |  |
| Pheochromocytoma and Paraganglioma: Diagnosis, Genetics, Perioperative Management, and Advanced Disease | PPGL Diagnosis: Biochemistry, Imaging, and Genetic Testing | `ppgl_imaging_genetics` | PPGL Imaging: CT/MRI, Ga-68 DOTATATE PET, MIBG, Genetic Testing SDHx/VHL/RET/NF1 -- PPGL IMAGING: ANATOMIC IMAGING (CT OR MRI; ADRENAL): CT (FIRST CHOICE adrenal incidentaloma workup; pheo often above 3-4 cm; UNENHANCED CT [HU]: above 10 HU = concerning; lipid-poor; unenhanced HU cannot distinguish pheo from metastasis/cortical carcinoma; characteristic CT features: LARGE; CENTRAL NECROSIS/HEMORRHAGE; HETEROGENEOUS ENHANCEMENT; AVOID IV CONTRAST before alpha-blockade [IV contrast can trigger catecholamine release; ENSURE ALPHA-BLOCKED before contrast injection in known or suspected PHEO]); MRI (PREFERRED over CT for: EXTRA-ADRENAL PGL localization; PEDIATRIC; PREGNANT; head/neck PGL; avoids radiation; PHEO classic T2: HYPERINTENSE [light-bulb sign] T2-weighted; HETEROGENEOUS with large lesions; T1: iso to hypointense; ADRENAL CHEMICAL SHIFT MRI: loss of signal on opposed-phase = lipid-rich adenoma [PHEO does NOT lose signal; pheo lipid-poor]; DYNAMIC CONTRAST MRI washout: pheo shows rapid washout less than 50% at 15 min [like cortical carcinoma; adenoma >50% washout]; FUNCTIONAL IMAGING (LOCALIZES DISEASE; DETECTS METASTATIC/MULTIFOCAL): GA-68 DOTATATE PET/CT (PREFERRED FUNCTIONAL IMAGING; FDA 2016; SOMATOSTATIN ANALOGUE BINDS SSTR2 ON NEUROENDOCRINE CELLS; sensitivity 93-96% vs MIBG 73%; detects: PRIMARY pheo; METASTATIC DISEASE; HEAD/NECK PGL; SMALL EXTRA-ADRENAL PGL; also used for therapeutic planning [177Lu-DOTATATE selection]; HIGH RESOLUTION; FASTER THAN MIBG [4h vs 24-48h imaging]); 123I-MIBG (META-IODOBENZYLGUANIDINE; NOREPINEPHRINE ANALOGUE; SCINTIGRAPHY or SPECT/CT; sensitivity 73-87%; FDA 2008; MIBG-POSITIVE REQUIRED before therapeutic 131I-MIBG [Azedra]; allows therapeutic follow-up; lower sensitivity than Ga-68 DOTATATE in most studies; some SDHB-PGL MIBG-NEGATIVE [SDHB mutations reduce MIBG uptake]; THERAPY-PLANNING ESSENTIAL: must document MIBG avidity for 131I-MIBG therapy); FDG-PET (generally less preferred; SDHx mutations often FDG-avid but DOTATATE preferred; SDHB-PGL may be FDG-avid; UTILITY: MIBG-NEGATIVE; SDHB; aggressive/metastatic]; GENETIC TESTING (UNIVERSAL GERMLINE TESTING IN ALL PPGL; ESMO + ENDO SOCIETY GUIDELINES 2022: test ALL patients [10-fold higher hereditary rate than other tumors; 25-30% germline; many with NO family history or other features]): SUSCEPTIBILITY GENES: SDHx GROUP (MOST COMMON HEREDITARY PGL/PHEO): SDHB (most common extra-adrenal PGL; HIGHEST MALIGNANT POTENTIAL [25-50% malignant]; DOPAMINE-SECRETING; MIBG negative often; ABDOMINAL; THORACIC; MULTI-FOCAL; head/neck PGL; GERMLINE SDHB = AGGRESSIVE; surveillance lifelong; siblings testing]; SDHD (predominantly HEAD/NECK parasympathetic PGL; NON-SECRETORY often; bilateral; PATERNAL TRANSMISSION [genomic imprinting; only paternally inherited allele expressed; MATERNAL TRANSMISSION usually asymptomatic]); SDHC (head/neck PGL; less aggressive); SDHA (GIST association; pheochromocytoma; rarer); SDHAF2 (head/neck PGL; imprinting like SDHD); VHL (VON HIPPEL-LINDAU; PHEO + RENAL CLEAR CELL CARCINOMA + CNS/RETINAL HEMANGIOBLASTOMA + PANCREATIC NEUROENDOCRINE TUMOR/CYSTS; PHEO BILATERAL 40%; MOSTLY ADRENAL; NORMETANEPHRINE SECRETING); RET (MEN2A/2B; RET PROTO-ONCOGENE; MEN2A: PHEO [BILATERAL; ADRENAL] + MTC [medullary thyroid carcinoma] + HPT [hyperparathyroidism]; MEN2B: PHEO + MTC + MUCOSAL NEUROMAS + MARFANOID HABITUS; PHEO OFTEN BILATERAL; PROPHYLACTIC THYROIDECTOMY IN MEN2; ANNUAL PHEO SCREEN); NF1 (NEUROFIBROMATOSIS TYPE 1; PHEO uncommon [0.1-5.7%]; cafe-au-lait spots; neurofibromas; Lisch nodules; PHEO usually adrenal; unilateral; EPINEPHRINE SECRETING); TMEM127; MAX; KIF1B; EGLN1/PHD2 (rarer) | `text` |  |  |  |
| Pheochromocytoma and Paraganglioma: Diagnosis, Genetics, Perioperative Management, and Advanced Disease | PPGL Perioperative Management, Adrenalectomy, and Metastatic Disease | `ppgl_periop` | Alpha-Blockade First Phenoxybenzamine 10mg BID uptitrate Then Beta-Block, Metyrosine, Surgical Approach | `select` |  |  |  |
| Pheochromocytoma and Paraganglioma: Diagnosis, Genetics, Perioperative Management, and Advanced Disease | PPGL Perioperative Management, Adrenalectomy, and Metastatic Disease | `ppgl_metastatic` | Metastatic PPGL: 177Lu-DOTATATE NETTER-1, 131I-MIBG Azedra, CVD Chemotherapy, Sunitinib, Surveillance -- MALIGNANT/METASTATIC PPGL DEFINITION: METASTASIS in non-chromaffin tissue (bone; liver; lung; lymph nodes); no benign histological features predict malignancy with certainty (capsular invasion; vascular invasion; necrosis are risk factors; PATHOLOGY SCORING: PASS [pheochromocytoma of the adrenal gland scaled score]; GAPP [grading system PGL+PHEO; grades 1-3]; HIGHEST MALIGNANT RISK: SDHB GERMLINE MUTATION [25-50%]; LARGE EXTRA-ADRENAL PGL; DOPAMINE-SECRETING; SUCCINATE:FUMARATE RATIO ELEVATED [SDHB]; SURVEILLANCE AFTER RESECTION (LIFELONG; ANNUAL): PLASMA FREE METANEPHRINES (or 24h urine fractionated metanephrines); Ga-68 DOTATATE PET/CT (or 123I-MIBG) at baseline post-op then annually or q2-3 years depending on risk; SDHB mutation: MORE FREQUENT IMAGING (annual); SYSTEMIC THERAPY FOR METASTATIC PPGL: 131I-MIBG (Azedra; high-specific-activity 131I-MIBG; FDA 2018; INOPERABLE/METASTATIC pheo/PGL with MIBG-avid disease [MUST be MIBG-avid on diagnostic scan]; 500 mCi fixed dose x2 doses 3 months apart; RESPONSE RATE [defined as 50% reduction antihypertensive medications x6 months]: 25%; TOXICITIES: MYELOSUPPRESSION [thrombocytopenia; neutropenia; prolonged; monitor CBC q2w x8 weeks]; THYROID RADIATION [prophylaxis: potassium iodide KI 130 mg QD starting 24h before dose for 2-3 weeks; protects thyroid from free radioactive iodide]; HOSPITALIZATION in shielded room x1-2 days post-therapy; radiation precautions; RADIATION DOSE: beta radiation to tumor + bone marrow; CRITERIA: MIBG-AVID on diagnostic 123I-MIBG scan; adequate bone marrow reserve; no rapidly progressive disease; 177Lu-DOTATATE (LUTATHERA; PEPTIDE RECEPTOR RADIONUCLIDE THERAPY [PRRT]; FDA 2018 FOR SOMATOSTATIN-RECEPTOR-POSITIVE GEP-NETs; OFF-LABEL for SSTR-positive PPGL [many express SSTR2; Ga-68-DOTATATE-POSITIVE = LIKELY SSTR2-EXPRESSING]; NETTER-1 trial: midgut NETs [not specifically PPGL] but basis for approval; PPGL: increasing evidence for 177Lu-DOTATATE in DOTATATE-avid metastatic PPGL; 7.4 GBq Q8W x4 cycles; SOMATOSTATIN ANALOGUE CONJUGATED to lutetium-177 beta emitter; TOXICITIES: NEPHROTOXICITY [co-infuse lysine + arginine amino acids to protect kidney; renal dosimetry]; MYELOSUPPRESSION; NAUSEA; REQUIREMENT: DOTATATE-AVID on Ga-68 DOTATATE PET [SELECT PATIENTS]; CVD CHEMOTHERAPY (CYCLOPHOSPHAMIDE + VINCRISTINE + DACARBAZINE; CLASSIC REGIMEN for metastatic PPGL; response rate 50-57% [partial responses]; short duration; TOXICITIES: MYELOSUPPRESSION; NEUROTOXICITY [vincristine]; hemorrhagic cystitis [cyclophosphamide; MESNA]; alternating vs continuous; DOSING: cyclophosphamide 750 mg/m2 + vincristine 1.4 mg/m2 [max 2 mg] + dacarbazine 600 mg/m2 IV day 1 + 2; Q21 days; most use x8-12 cycles); TARGETED THERAPIES: SUNITINIB (SUTENT; TYROSINE KINASE INHIBITOR; VEGFR; PDGFR; KIT; c-MET; RET; FDA 2016 off-label for malignant PHEO; small phase 2 studies; RESPONSE RATE 15-20%; stable disease more common; 37.5 mg QD [continuous] or 50 mg QD [4w on 2w off]; toxicity profile [HTN; hand-foot; fatigue; hypothyroidism; proteinuria]); CABOZANTINIB (RET + VEGFR + MET; CABOGAST + other studies; RET-mutated PPGL [MEN2A/B]; EVEROLIMUS (mTOR inhibitor; RADIANT-3 [not PPGL specific]; some activity]; BELZUTIFAN (FDA 2021 VHL disease; HIF2-alpha inhibitor; shrinks PHEO + RCC + PNET in VHL; for VHL-related PHEO]; TEMOZOLOMIDE (SDHB-PGL; hypermethylated MGMT; can respond; case series]); MEN2 PROPHYLACTIC THYROIDECTOMY: RET CODON-SPECIFIC TIMING (CODON 918 [MEN2B; highest risk]: thyroidectomy within first 6 months of life; CODON 634 [MEN2A; high risk]: by age 5; OTHER CODONS: by age 5-10; annual calcitonin; PHEO DEVELOP in MEN2A by 30s-40s; annual plasma metanephrines + normetanephrines) | `text` |  |  |  |
| Pheochromocytoma and Paraganglioma: Diagnosis, Genetics, Perioperative Management, and Advanced Disease | PPGL Perioperative Management, Adrenalectomy, and Metastatic Disease | `ppgl_notes` | PPGL Management Notes and Endocrinology/Surgery/Nuclear Medicine/Medical Oncology/Genetics/Cardiology/Interventional Radiology/Pharmacy Coordination | `textarea` |  |  |  |

### Pheochromocytoma PPGL — `endocrinology_pheo_ppgl_cf`

Screen: 1 page(s) · 2 section(s) · 6 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pheochromocytoma and Paraganglioma: Diagnosis, Genetics, and Management | Biochemical Diagnosis and Imaging | `ppgl_biochem` | Biochemical Testing | `select` |  |  |  |
| Pheochromocytoma and Paraganglioma: Diagnosis, Genetics, and Management | Biochemical Diagnosis and Imaging | `ppgl_genetics` | Hereditary Syndromes and Genetic Testing | `select` |  |  |  |
| Pheochromocytoma and Paraganglioma: Diagnosis, Genetics, and Management | Medical Preparation and Surgical Management | `ppgl_alpha_block` | Preoperative Medical Management | `select` |  |  |  |
| Pheochromocytoma and Paraganglioma: Diagnosis, Genetics, and Management | Medical Preparation and Surgical Management | `ppgl_malignant` | Malignant and Metastatic PPGL | `select` |  |  |  |
| Pheochromocytoma and Paraganglioma: Diagnosis, Genetics, and Management | Medical Preparation and Surgical Management | `ppgl_surveillance` | Long-Term Surveillance | `select` |  |  |  |
| Pheochromocytoma and Paraganglioma: Diagnosis, Genetics, and Management | Medical Preparation and Surgical Management | `ppgl_notes` | PPGL Management Notes and Endocrinology/Urology/General Surgery/Nuclear Medicine/Genetics Coordination | `textarea` |  |  |  |

### Pheochromocytoma/PGL — `endocrinology_pheochromocytoma_ppgl_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pheochromocytoma and Paraganglioma: Biochemical Diagnosis, Genetics, Surgery, and Malignant Disease | PPGL Biochemical Diagnosis and Genetic Testing | `ppgl_class` | Biochemical: Plasma Free Metanephrines Most Sensitive (98%); 24h Urine Metanephrines+Catecholamines; Episodic Hypertension Headache Sweating Palpitations Classic Triad; Hereditary 40%: VHL SDH RET NF1 MAX TMEM127; All PPGL Genetic Counseling | `select` |  |  |  |
| Pheochromocytoma and Paraganglioma: Biochemical Diagnosis, Genetics, Surgery, and Malignant Disease | PPGL Biochemical Diagnosis and Genetic Testing | `ppgl_imaging` | PPGL Imaging: CT Adrenal Protocol Rich Vascularity; MRI T2 Bright; Functional Imaging 68Ga-DOTATATE PET (Preferred for SDH); 123I-MIBG Functional; Adrenal Biopsy Contraindicated; Pre-Op Alpha Phenoxybenzamine 10-14 Days then Beta Blocker -- PPGL IMAGING AND PREOPERATIVE PREPARATION: ANATOMIC IMAGING: CT ADRENAL PROTOCOL [FIRST-LINE; HIGH RESOLUTION; TRIPLE-PHASE; UNENHANCED + ARTERIAL + DELAYED; PHEO FEATURES: LARGE ABOVE 3 CM; HETEROGENEOUS [NECROSIS/CYSTIC]; RICH VASCULARITY; HIGH HOUNSFIELD UNITS UNENHANCED ABOVE 10 HU; SLOW WASHOUT; BILATERAL 10-20%; EXTRA-ADRENAL PHEO LESS COMMON ON CT]; MRI [ALTERNATIVE IF CT UNAVAILABLE OR PREGNANCY; T2 BRIGHT [CLASSIC PHEO = HYPERINTENSE T2; "LIGHT BULB SIGN"]; FUNCTIONAL IMAGING [ALL CONFIRMED BIOCHEMICAL PPGL]: 68Ga-DOTATATE PET/CT [GALLIUM-68 DOTATATE; SSR SOMATOSTATIN RECEPTOR SCINTIGRAPHY; PREFERRED FUNCTIONAL IMAGING FOR SDH-RELATED PPGL [HIGH SDH TUMOR SSTR2 EXPRESSION]; SENSITIVITY 95-100%; ALSO GUIDES LUTETIUM DOTATATE TREATMENT ELIGIBILITY; FDA APPROVED]; 123I-MIBG SCAN [NOREPINEPHRINE TRANSPORTER; USED FOR: STAGING MALIGNANT PHEO; SELECTION FOR 131I-MIBG THERAPY; SENSITIVITY 77-87%; SUPERSEDED BY DOTATATE IN MOST CENTERS]; ADRENAL BIOPSY [ABSOLUTELY CONTRAINDICATED IN UNSUSPECTED/UNPREPARATED PHEO; RISK HYPERTENSIVE CRISIS + DEATH]; PREOPERATIVE PREPARATION [CRITICAL; MANDATORY BEFORE SURGERY]: ALPHA-ADRENERGIC BLOCKADE [START 7-14 DAYS BEFORE SURGERY; PHENOXYBENZAMINE [DIBENZYLINE; ORAL; NON-COMPETITIVE IRREVERSIBLE ALPHA BLOCKADE; START 10 mg BID; TITRATE EVERY 2-3 DAYS TO 20-40 mg BID; TARGET: ORTHOSTATIC HYPOTENSION; BP BELOW 130/80 SEATED; NASAL CONGESTION; ANTICIPATE ORTHOSTASIS; HIGH SODIUM DIET + LIBERAL FLUID INTAKE]; DOXAZOSIN/PRAZOSIN [SELECTIVE ALPHA-1; COMPETITIVE; MORE MANAGEABLE HYPOTENSION POST-OP; ALTERNATIVE IF PHENOXYBENZAMINE UNAVAILABLE]; BETA BLOCKADE [ADD ONLY AFTER ADEQUATE ALPHA BLOCKADE [RISK UNOPPOSED ALPHA = HYPERTENSIVE CRISIS IF BETA GIVEN FIRST]; PROPRANOLOL 10-40 mg TID OR ATENOLOL; CONTROL TACHYCARDIA; ARRHYTHMIA]; HIGH-SODIUM DIET [VOLUME EXPANSION; COUNTERACT ORTHOSTASIS FROM ALPHA BLOCKADE]; CALCIUM CHANNEL BLOCKERS [ADJUNCT; NICARDIPINE OR AMLODIPINE; FOR PERIOPERATIVE CONTROL]; PERIOPERATIVE MANAGEMENT [LAPAROSCOPIC ADRENALECTOMY STANDARD]: ARTERIAL LINE; CENTRAL ACCESS; ANESTHESIA [AVOID HISTAMINE-RELEASING AGENTS; DROPERIDOL; KETAMINE; SUCCINYLCHOLINE]; VOLATILE ANESTHETIC PREFERRED; INTRAOPERATIVE HYPERTENSIVE CRISIS [PHENTOLAMINE IV 2.5-5 mg BOLUS; NICARDIPINE INFUSION]; POST-ADRENALECTOMY HYPOTENSION [IV FLUIDS; PHENYLEPHRINE; CORTISOL SUPPLEMENTATION IF BILATERAL; HYPOGLYCEMIA MONITORING] | `text` |  |  |  |
| Pheochromocytoma and Paraganglioma: Biochemical Diagnosis, Genetics, Surgery, and Malignant Disease | Malignant PPGL: Systemic Therapy and Long-Term Surveillance | `ppgl_malignant_tx` | Malignant PPGL 10-17% of Pheo 40% SDHB; 131I-MIBG for MIBG-Avid Disease; Lutetium-177 DOTATATE DOTATATE-PRRT; Cabozantinib ARACNE Phase 2; Sunitinib; CVD Cyclophosphamide Vincristine Dacarbazine; Surveillance Biochemical Annual; MRI/CT 6-12 Months | `select` |  |  |  |
| Pheochromocytoma and Paraganglioma: Biochemical Diagnosis, Genetics, Surgery, and Malignant Disease | Malignant PPGL: Systemic Therapy and Long-Term Surveillance | `ppgl_notes` | PPGL Management Notes and Endocrinology/Surgery/Nuclear Medicine/Radiology/Oncology/Genetics/Pharmacy/Anesthesia Coordination | `textarea` |  |  |  |

### Pheochromocytoma/Paraganglioma — `endocrinology_pheochromocytoma_paraganglioma_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pheo/PGL — Genetics, Biochemistry, Surgery, and Malignant Disease | Pheo/PGL Diagnosis and Genetics | `pheo_f1` | Pheochromocytoma Adrenal / Paraganglioma Extra-Adrenal, 40% Hereditary (SDHx/VHL Cluster 1, RET/NF1 Cluster 2), SDHB Most Malignant (40-60%), Presentation Triad Headache/Palpitations/Diaphoresis with Hypertension, Plasma Free Metanephrines Sensitivity 97%, and Germline Testing ALL Patients (PHEO: adrenal medulla; PGL: extra-adrenal sympathetic or parasympathetic; HEREDITARY 40%: CLUSTER 1 SDHx(SDHA/B/C/D)/VHL: normadrenergic NE-dominant; CLUSTER 2 RET/NF1: adrenergic epi-dominant; SDHB = MOST MALIGNANT (40-60%); SDHD = paternal imprinting; PRESENTATION: TRIAD (headache; palpitations; diaphoresis); HTN (paroxysmal or sustained); HYPERTENSIVE CRISIS with meds/induction; BIOCHEMICAL TESTING: PLASMA FREE METANEPHRINES first-line; sensitivity 97%; specificity 85%; false positives: TCAs; decongestants; labetalol; methyldopa; 24h URINE FRACTIONATED METANEPHRINES alternative; GENETIC TESTING: ALL PATIENTS (40% hereditary); gene panel VHL/RET/NF1/SDHx/MAX/TMEM127) | `text` |  |  |  |
| Pheo/PGL — Genetics, Biochemistry, Surgery, and Malignant Disease | Pheo/PGL Diagnosis and Genetics | `pheo_f2` | Pheo/PGL Imaging: CT/MRI Adrenal First-Line, MRI T2 Bright Light Bulb Sign, 68Ga-DOTATATE PET Most Sensitive for SDHx/PGL, MIBG Scintigraphy for Functional Staging and Therapy Eligibility, FDG-PET for Metastatic SDHB, and Annual MRI Surveillance All SDHx+ Patients | `select` |  |  |  |
| Pheo/PGL — Genetics, Biochemistry, Surgery, and Malignant Disease | Pheo/PGL Treatment | `pheo_f3` | Pre-Op Alpha-Blockade FIRST (Phenoxybenzamine 10-40 mg/day, Never Start Beta-Blocker First = Hypertensive Crisis), High-Salt Diet and Fluids Volume Loading, 2 Weeks Minimum Prep, Then Beta-Blocker for Tachycardia, Laparoscopic Adrenalectomy Gold Standard, and Cortisol-Sparing for Bilateral Hereditary (PRE-OP ALPHA-BLOCKADE: PHENOXYBENZAMINE (non-selective alpha-1+2): START 10 mg BID; titrate 20-40 mg/day; mild orthostasis is the goal; high-salt diet (2g/meal) + INCREASE FLUID INTAKE (volume expansion for post-op hypotension prevention); START 2 WEEKS pre-op minimum; ALTERNATIVE: DOXAZOSIN (selective alpha-1; less orthostasis; used in Europe); BETA-BLOCKER: ADD AFTER ALPHA-BLOCKED; propranolol or metoprolol for tachycardia >100; NEVER BETA FIRST (unopposed alpha = CRISIS); METYROSINE: adjunct high-risk; reduces catecholamine synthesis; LAPAROSCOPIC ADRENALECTOMY: gold standard <6 cm; OPEN for large/adherent/malignant; CORTISOL-SPARING: bilateral hereditary (MEN2; VHL) to avoid lifelong steroid; INTRAOPERATIVE: arterial line; sodium nitroprusside/phentolamine for HTN crisis; vasopressors post-resection) | `text` |  |  |  |
| Pheo/PGL — Genetics, Biochemistry, Surgery, and Malignant Disease | Pheo/PGL Treatment | `pheo_f4` | Malignant Pheo/PGL: 131I-MIBG Azedra FDA 2018 (MIBG-Avid Unresectable ORR 23%), Sunitinib VEGFR TKI, Temozolomide for SDHB MGMT-Methylated (ORR 33%), 177Lu-DOTATATE PRRT for SSTR-Positive, and CVD Cyclophosphamide/Vincristine/Dacarbazine Historical 40% Response | `select` |  |  |  |

### Pituitary — `hyperpituitarism_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pituitary Tumor Evaluation | Tumor Characterization | `adenoma_type` | Adenoma Type | `select` |  |  |  |
| Pituitary Tumor Evaluation | Tumor Characterization | `size_cm` | Adenoma Size (cm on MRI) | `number` |  |  |  |
| Pituitary Tumor Evaluation | Tumor Characterization | `macro_micro` | Classification | `select` |  |  |  |
| Pituitary Tumor Evaluation | Tumor Characterization | `cavernous_sinus_invasion` | Cavernous sinus invasion | `checkbox` |  |  |  |
| Pituitary Tumor Evaluation | Tumor Characterization | `optic_chiasm_compression` | Optic chiasm compression | `checkbox` |  |  |  |
| Pituitary Tumor Evaluation | Hormonal Status | `prolactin` | Prolactin (ng/mL) | `number` |  |  |  |
| Pituitary Tumor Evaluation | Hormonal Status | `igf1` | IGF-1 (ng/mL) | `number` |  |  |  |
| Pituitary Tumor Evaluation | Hormonal Status | `panhypopituitarism` | Panhypopituitarism / hypopituitarism present | `checkbox` |  |  |  |
| Pituitary Tumor Evaluation | Hormonal Status | `cortisol_deficiency` | Cortisol deficiency confirmed (ACTH stimulation test) | `checkbox` |  |  |  |
| Pituitary Tumor Evaluation | Hormonal Status | `central_hypothyroid` | Central hypothyroidism | `checkbox` |  |  |  |
| Pituitary Tumor Evaluation | Management | `treatment` | Treatment | `select` |  |  |  |
| Pituitary Tumor Evaluation | Management | `replacement_hormones` | Replacement Hormone Regimen | `textarea` |  |  |  |
| Pituitary Tumor Evaluation | Management | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Pituitary Adenoma — `endocrinology_pituitary_adenoma_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pituitary Adenoma Management | Adenoma Classification and Imaging | `pit_type` | Pituitary Adenoma Type | `select` |  |  |  |
| Pituitary Adenoma Management | Adenoma Classification and Imaging | `pit_size` | Adenoma Size (MRI Sella) | `select` |  |  |  |
| Pituitary Adenoma Management | Adenoma Classification and Imaging | `pit_visual_fields` | Visual Field Testing | `select` |  |  |  |
| Pituitary Adenoma Management | Adenoma Classification and Imaging | `pit_cavernous_sinus` | Cavernous Sinus Invasion (Knosp Grade) | `select` |  |  |  |
| Pituitary Adenoma Management | Hormone Assessment | `pit_prolactin` | Serum Prolactin (ng/mL) — macro-prolactin trap: order with PEG precipitation if very high and no symptoms; hook effect with very high prolactin (dilute and retest) | `text` |  |  |  |
| Pituitary Adenoma Management | Hormone Assessment | `pit_igf1` | IGF-1 (ng/mL and age/sex matched % above ULN) — best screening test for acromegaly; treatment target: IGF-1 within age-normal range | `text` |  |  |  |
| Pituitary Adenoma Management | Hormone Assessment | `pit_gh_suppression` | GH Nadir on 75g OGTT (ng/mL) — acromegaly diagnosis: nadir GH above 1 ng/mL (ultrasensitive assay: above 0.4); treatment target: GH nadir below 1 ng/mL | `text` |  |  |  |
| Pituitary Adenoma Management | Hormone Assessment | `pit_cortisol` | Cortisol Studies (24h UFC, midnight salivary cortisol, 1mg DST) — Cushing screen; UFC more than 3x ULN is highly specific | `text` |  |  |  |
| Pituitary Adenoma Management | Hormone Assessment | `pit_anterior_axis` | Anterior Pituitary Axes (Hypopituitarism Screening) | `select` |  |  |  |
| Pituitary Adenoma Management | Treatment Plan | `pit_treatment_approach` | Primary Treatment | `select` |  |  |  |
| Pituitary Adenoma Management | Treatment Plan | `pit_cabergoline_dose` | Cabergoline Dose (mg twice weekly) and Prolactin Response | `text` |  |  |  |
| Pituitary Adenoma Management | Treatment Plan | `pit_diabetes_insipidus` | Diabetes Insipidus (post-surgical) | `select` |  |  |  |
| Pituitary Adenoma Management | Treatment Plan | `pit_mri_interval` | Next MRI Interval | `select` |  |  |  |
| Pituitary Adenoma Management | Treatment Plan | `pit_notes` | Pituitary Adenoma Management Notes and Neurosurgery Coordination | `textarea` |  |  |  |

### Pituitary Adenoma — `endo_pituitary_adenoma_cf`

Screen: 1 page(s) · 3 section(s) · 7 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pituitary Adenoma Evaluation | Tumor Characteristics | `size` | Adenoma Size | `select` |  |  |  |
| Pituitary Adenoma Evaluation | Tumor Characteristics | `visual_fields` | Visual Field Assessment | `select` |  |  |  |
| Pituitary Adenoma Evaluation | Tumor Characteristics | `hormone_type` | Functioning Adenoma Type | `select` |  |  |  |
| Pituitary Adenoma Evaluation | Hypopituitarism Screening | `axes_evaluated` | Pituitary Axes Evaluated (GH/IGF-1, TSH/FT4, LH/FSH/sex steroids, ACTH/cortisol, prolactin, ADH — screen all macroadenomas) | `textarea` |  |  |  |
| Pituitary Adenoma Evaluation | Hypopituitarism Screening | `hormone_deficiencies` | Identified Hormone Deficiencies and Replacement Plan (testosterone, estrogen, hydrocortisone, levothyroxine, GH in adults) | `textarea` |  |  |  |
| Pituitary Adenoma Evaluation | Management | `treatment` | Primary Treatment | `select` |  |  |  |
| Pituitary Adenoma Evaluation | Management | `mri_followup` | Next Pituitary MRI Date | `date` |  |  |  |

### Primary Hyperaldosteronism — `endocrinology_primary_hyperaldosteronism_cf`

Screen: 1 page(s) · 2 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Primary Hyperaldosteronism: Screening, Confirmation, Subtype Differentiation, and Treatment | Primary Hyperaldosteronism Screening, Biochemical Confirmation, and Imaging | `pha_screen` | Aldosterone-to-Renin Ratio Screening, Confirmation Tests, and CT Adrenal | `select` |  |  |  |
| Primary Hyperaldosteronism: Screening, Confirmation, Subtype Differentiation, and Treatment | Primary Hyperaldosteronism Screening, Biochemical Confirmation, and Imaging | `pha_confirm` | Confirmatory Tests, Adrenal Vein Sampling, and Subtypes — CONFIRMATION TESTS (after positive ARR; needed to confirm PA unless ARR very high + aldosterone above 30 + hypokalemia + unilateral CT adenoma in young patient): ORAL SODIUM LOADING (Fludrocortisone suppression; 3-day; high-salt diet 200 mEq/day x3 days + oral sodium tablets; 24-hour urine aldosterone last day): 24-hour urine aldosterone above 12-14 mcg/day = CONFIRMED PA; CAUTION with volume expansion (heart failure; hypertension emergency); INTRAVENOUS SALINE INFUSION (2L normal saline over 4h; plasma aldosterone 4h after infusion; above 10 ng/dL post-infusion = confirmed; below 5 = excluded; 5-10 = indeterminate); FLUDROCORTISONE SUPPRESSION TEST (FLORINEF 0.1 mg Q6h x4 days + potassium + NaCl supplementation; 10 AM sitting aldosterone day 4; above 6 ng/dL = PA confirmed; complex; inpatient preferred); CAPTOPRIL CHALLENGE (25-50 mg PO; plasma aldosterone + renin before + 1-2h after; PA: aldosterone NOT suppressed above 40%); SUBTYPE TESTING: ADRENAL VEIN SAMPLING (AVS; GOLD STANDARD for lateralization; required in: surgical candidates above 35 years [even if unilateral CT adenoma]; bilateral CT abnormalities; unable to identify on CT; DISTINGUISHES unilateral APA from bilateral hyperplasia): BILATERAL SIMULTANEOUS ADRENAL VEIN CATHETERIZATION; COSYNTROPIN STIMULATION (250 mcg bolus or continuous 50 mcg/h; stabilizes cortisol [selectivity index: adrenal vein cortisol/IVC cortisol above 3:1 = successful cannulation]); LATERALIZATION RATIO (LR): aldosterone/cortisol ratio DOMINANT SIDE vs NON-DOMINANT SIDE: LR above 4 = UNILATERAL (APA); LR below 3 = BILATERAL (BAH); LR 3-4 = INDETERMINATE; SUCCESS RATE: 90-95% at high-volume centers; COMPLICATIONS: rare venous injury; bilateral simultaneous superior to sequential; WHEN NOT TO DO AVS: below 35 years with unilateral clear CT adenoma + normal contralateral gland (unlikely bilateral; go directly to surgery); GENETIC TESTING FOR FH-I (GLUCOCORTICOID-REMEDIABLE ALDOSTERONISM; GRA): CYP11B1/CYP11B2 chimeric gene (LONG PCR; blood test); presentation: young age + family history + glucocorticoid-suppressible aldosterone; management: DEXAMETHASONE 0.125-0.25 mg QD (completely suppresses aldosterone in FH-I); IONOGRAPHIC SPECTRUM: OTHER FH types: FH-II (KCNJ5 germline; autosomal dominant; BAH or APA); FH-III (KCNJ5 somatic or germline massive hyperaldosteronism; total adrenalectomy needed) | `text` |  |  |  |
| Primary Hyperaldosteronism: Screening, Confirmation, Subtype Differentiation, and Treatment | PA Treatment: Adrenalectomy for Unilateral, MRA for Bilateral | `pha_surgical` | Laparoscopic Adrenalectomy, Spironolactone, Eplerenone, and BP Outcomes | `select` |  |  |  |
| Primary Hyperaldosteronism: Screening, Confirmation, Subtype Differentiation, and Treatment | PA Treatment: Adrenalectomy for Unilateral, MRA for Bilateral | `pha_followup` | Post-Treatment Monitoring, Cardiovascular Impact, and PA in Pregnancy — POST-SURGICAL FOLLOW-UP (UNILATERAL ADRENALECTOMY): BP AND MEDICATION ADJUSTMENT: week 1-2 post-op: taper antihypertensives as BP allows (often require significant tapering); WEEKS 1-4: Recheck K (risk hyperkalemia as contralateral gland recovers); OFF spironolactone immediately post-op; ALDOSTERONE + RENIN: 4-6 WEEKS POST-OP: BIOCHEMICAL SUCCESS (aldosterone-to-renin ratio normalized; aldosterone below 15 ng/dL + rising renin = successful): if rising renin + falling aldosterone but BP still elevated = RESIDUAL ESSENTIAL HTN (not failure of surgery); optimize lifestyle; EPLERENONE OR ACEi if aldosterone starting to rise (residual hyperplasia or bilateral disease missed); CLINICAL SUCCESS PREDICTORS (PASO clinical criteria 2017): COMPLETE BIOCHEMICAL SUCCESS (all criteria met: normokalemia without supplement; normal ARR; no hypertension-related organ damage worsening); COMPLETE CLINICAL SUCCESS (normal BP without antihypertensives); follow-up at 1; 6; 12 months post-surgery; INCOMPLETE BIOCHEMICAL RESPONSE: consider incomplete resection; bilateral disease (missed by AVS); aldosterone-producing cell cluster (APCC) outside main adenoma; HYBRID STEROIDOGENESIS (aldosterone + cortisol co-secretion; BILATERAL PA MORE COMMON than thought); CARDIOVASCULAR OUTCOMES: PA causes DIRECT CARDIAC + VASCULAR TOXICITY (beyond hypertension: aldosterone promotes fibrosis; inflammation; oxidative stress; LVH [more severe than essential HTN for same BP]; DIASTOLIC DYSFUNCTION; LV stiffness); MRA treatment (or adrenalectomy) reduces LVH; reduces AF risk; reduces proteinuria; ALDOSTERONE + FIBROSIS (TGF-beta pathway; cardiac fibrosis; PAI-1; reactive oxygen species); RENAL IMPACT: glomerular hyperfiltration in PA (increased GFR artificially; BEWARE: after treatment GFR drops 10-15% even when well-controlled; may appear as worsening CKD but actually normalization); DO NOT WITHHOLD MRA treatment for apparent CrCl drop if not dangerous; PA IN PREGNANCY: MINERALOCORTICOID EXCESS CAUSES PREGNANCY HYPERTENSION; FETAL RISKS (teratogenicity concerns with MRA); MANAGEMENT: AMILORIDE (potassium-sparing diuretic; ENaC blocker; NOT MRA; SAFER in pregnancy than spironolactone); SPIRONOLACTONE: CONTRAINDICATED PREGNANCY (anti-androgenic effects on male fetus; FDA Category X); EPLERENONE: LIMITED DATA; consider amiloride safer; UNILATERAL APA IN PREGNANCY: adrenalectomy 2nd trimester if uncontrolled; multidisciplinary management; NIFEDIPINE + METHYLDOPA as antihypertensives; SCREENING WOMEN PLANNING PREGNANCY with known PA: adrenalectomy before conception if APA | `text` |  |  |  |
| Primary Hyperaldosteronism: Screening, Confirmation, Subtype Differentiation, and Treatment | PA Treatment: Adrenalectomy for Unilateral, MRA for Bilateral | `pha_notes` | Primary Hyperaldosteronism Management Notes and Endocrinology/Hypertension/Interventional Radiology/Urology/Cardiology/Nephrology/Pharmacy/OB Coordination | `textarea` |  |  |  |

### T2DM Management — `endocrinology_t2dm_management_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Type 2 Diabetes Management | Glycemic Targets and Medication Selection | `t2dm_f1` | T2DM ADA 2024 Standards: GLYCEMIC TARGETS: A1c Under 7 pct (Most; ADA Standard); Under 6.5 pct (Short Duration; No Hx CVD; Not High Hypoglycemia Risk; YOUNG; ACCORD Risk Over 7.5 pct If CV Events); Under 8 pct (Long Duration Over 10Y; Extensive Comorbid; CKD Advanced; Frail Elderly); A1C INDIVIDUALIZE DO NOT HARM: SCREENING: FPG Over 126; A1c Over 6.5; 2H OGTT Over 200; PREDIABETES: A1c 5.7-6.4 pct; FPG 100-125; IMPAIRED GLUCOSE TOLERANCE 140-199 2H; LIFESTYLE INTERVENTION: ACHIEVE WEIGHT LOSS 5-10 pct (Intensive 7 pct Prevents DM DPP); Mediterranean Low Carb Diet; Exercise 150M/W Aerobic + Resistance; METFORMIN FIRST-LINE: 500-2000 mg QD-BID; GI SE Titrate Slowly; B12 Depletion Monitor; Hold Contrast 48H; GFR Under 30 Stop; MEDICATION SELECTION BY COMORBIDITY FIRST OVER A1C | `text` |  |  |  |
| Type 2 Diabetes Management | Glycemic Targets and Medication Selection | `t2dm_f2` | GLP-1 SGLT2 and Insulin | `select` |  |  |  |

### T2DM Management — `type2_diabetes_management_cf`

Screen: 1 page(s) · 4 section(s) · 12 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Type 2 Diabetes Management Visit | Patient & Diagnosis | `patientId` | Patient | `typeahead` | Y |  |  |
| Type 2 Diabetes Management Visit | Patient & Diagnosis | `visitDate` | Visit Date | `date` | Y |  |  |
| Type 2 Diabetes Management Visit | Patient & Diagnosis | `provider` | Provider | `typeahead` | Y |  |  |
| Type 2 Diabetes Management Visit | Patient & Diagnosis | `diagnosisDate` | T2DM Diagnosis Date | `date` |  |  |  |
| Type 2 Diabetes Management Visit | Patient & Diagnosis | `diabetesType` | Diabetes Classification | `select` | Y |  |  |
| Type 2 Diabetes Management Visit | Glycemic Assessment | `a1c` | A1C (%) | `number` | Y |  |  |
| Type 2 Diabetes Management Visit | Glycemic Assessment | `glucoseToday` | Fasting Glucose Today (mg/dL) | `number` |  |  |  |
| Type 2 Diabetes Management Visit | Glycemic Assessment | `a1cTarget` | A1C Target for This Patient | `select` | Y |  |  |
| Type 2 Diabetes Management Visit | Glycemic Assessment | `cgmData` | CGM / SMBG Data Review | `textarea` |  |  |  |
| Type 2 Diabetes Management Visit | Medications & Targets | `currentMeds` | Current Diabetes Medications | `textarea` | Y |  |  |
| Type 2 Diabetes Management Visit | Medications & Targets | `complicationMonitoring` | Complication Monitoring | `textarea` | Y |  |  |
| Type 2 Diabetes Management Visit | Assessment & Plan | `plan` | Plan | `textarea` | Y |  |  |
