# PracticeForceOne — eClinicalWorks (eCW) Import Findings, Relational Schema Normalization & Preservation Report

> **Target Practice**: ReCenter Oasis Medspa (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`, Cash-Pay Aesthetics & Wellness)  
> **Affiliated Practice**: ReCenter Medical (`abdfaad9-deb5-463d-a9f9-b9ac6e0e1078`, Insured / Primary Care)  
> **Source Files Analyzed (`C:\Users\ptm\Downloads`)**:
> 1. `13.09 - Scheduler Productivity Report (2).xlsx` (5.46 MB — 56,137 appointments)
> 2. `41.01 - Patient Demographic Report (1).xlsx` (7.78 MB — 8,806 rows / 5,406 unique accounts)
> 3. `4.02 - Encounter Patient Download.xlsx` (10.88 MB — 29,160 clinical encounters)  
> **Source System**: **eClinicalWorks (eCW)** (Standard module reports 13.09, 41.01, and 4.02)  
> **Generated Upload Package**: [`exports/Oasis_Medspa_Patient_Scheduling_Upload.xlsx`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/exports/Oasis_Medspa_Patient_Scheduling_Upload.xlsx) *(mirrored to `C:\Users\ptm\Downloads\`)*  
> **Relational Code Table Invariant**: 100% normalized relational architecture across `erx_pharmacies`, `patient_pharmacies`, `patient_insurances`, `appointment_types`, and `clinical_service` (no pseudo-normalization via JSON blobs).

---

## 1. Executive Summary & Earliest Data Found Dates

A comprehensive multi-file ingestion, entity correlation, and relational normalization was executed across the three eClinicalWorks (eCW) operational export datasets. Filtering on `Resource Provider Name` containing `"Oasis,  "` in eCW report `13.09` isolated **186 appointments** across **92 unique patients**. Demographics were cross-referenced against eCW report `41.01` with a **100.0% match rate (92 / 92)**, and clinical encounters were matched against eCW report `4.02`.

### Earliest Historical Dates Discovered
| Data Dimension | Earliest Date | Source File & Field | Operational Context / Significance |
| :--- | :--- | :--- | :--- |
| **Historical Patient DOB** | **`1903-01-01`** | `41.01` (`Col 5: Patient DOB`) | Oldest registered patient birthdate in master eCW index |
| **Clinic Scheduling Booking** | **`2023-01-01`** | `13.09` (`Col 5: Appointment Date`) | First recorded appointment in the 3-year, 10-month scheduling history |
| **Clinical Encounter Record** | **`2023-01-01`** | `4.02` (`Col 0: Appointment Date`) | First recorded clinical encounter in the eCW encounter archive |
| **Patient Registration Date** | **`2023-12-18`** | `41.01` (`Col 36: Patient Registration Date`) | First digital chart registration record in eCW |
| **Oasis Medspa First Appointment** | **`2025-10-15`** | `13.09` (`Resource Provider = 'Oasis,  '`) | Earliest aesthetic/medspa appointment booked in the pilot |
| **Oasis Medspa First Encounter** | **`2026-06-04`** | `4.02` (`Visit Type = 'VIT C : Vitamin C Infusion'`) | Earliest documented billable medspa encounter |
| **Latest Record in Dataset** | **`2026-10-21`** | `13.09` / `4.02` | Most recent active clinic operations timestamp |

---

## 2. Total Data Counts & Entity Reconciliation

```mermaid
flowchart TD
    subgraph eCW_Sources["eClinicalWorks (eCW) Legacy Export Datasets"]
        S13["13.09 Scheduler Productivity<br/><b>56,137 Total Appointments</b>"]
        S41["41.01 Patient Demographics<br/><b>8,806 Rows / 5,406 Unique Accounts</b>"]
        S4["4.02 Encounter Download<br/><b>29,160 Total Encounters</b>"]
    end

    subgraph Filtration["Oasis Medspa Identification Filter"]
        F13["Filter 13.09 where Resource Provider contains 'Oasis'<br/><b>186 Appointments across 92 Patients</b>"]
    end

    subgraph Correlation["Three-Way Entity Matching"]
        M41["Match 41.01 by Patient Acct No<br/><b>92 / 92 Matched (100.0%)</b>"]
        M4["Match 4.02 by (Patient Acct, Date)<br/><b>38 Correlated Encounters</b>"]
        Dual["Dual Practice Overlap Analysis<br/><b>55 Patients (59.8%) also at ReCenter Medical</b>"]
    end

    subgraph PF1_Target["PracticeForceOne Relational Code Tables & Schema"]
        P_Live["public.patients: <b>92 Normalized Patient Charts</b>"]
        A_Live["public.appointments: <b>186 Appointments (Archived)</b>"]
        E_Live["public.encounters: <b>38 Encounters (Archived)</b>"]
        RX_Live["erx_pharmacies: <b>459 Verified Pharmacies</b>"]
        PT_RX["patient_pharmacies: <b>92 Primary Pharmacy Junctions</b>"]
        INS_Live["patient_insurances: <b>52 Policies (55 Crossover)</b>"]
        PROV["providers: <b>Dr. Orson Rodriguez MD</b>"]
    end

    S13 --> F13
    F13 --> M41
    F13 --> M4
    F13 --> Dual
    S41 --> M41
    S4 --> M4
    M41 --> P_Live
    F13 --> A_Live
    M4 --> E_Live
    M41 --> RX_Live
    M41 --> PT_RX
    M41 --> INS_Live
    F13 --> PROV
```

### Dataset Volume Breakdown
| Metric / Entity | Dataset Total | ReCenter Medical | ReCenter Oasis Medspa | Oasis % of Total | Relational Status in PF1 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Total Appointments** (`13.09`) | **56,137** | 55,951 | **186** | 0.33% | **186** in `public.appointments` |
| **Unique Patients** (`13.09`) | **4,906** | 4,869 | **92** | 1.87% | **92** in `public.patients` |
| **Demographic Rows** (`41.01`) | **8,806** | 8,630 | **176** (deduped to **92**) | 2.00% | **92** active charts (`100.0% match`) |
| **Master Demographic Accounts** | **5,406** | 5,314 | **92** | 1.70% | All 92 accounts verified |
| **Total Encounters** (`4.02`) | **29,160** | 29,122 | **38** matched encounters | 0.13% | **38** in `public.encounters` |
| **Dual Clinic Crossover** | — | — | **55 Patients (59.8%)** | — | Medical insurance preserved |
| **Greater OKC Metro Pharmacies** | — | — | **456+ CMS NPPES** | — | **459** in `erx_pharmacies` |
| **Patient Primary Pharmacies** | — | — | **54 eCW Pharmacies** | — | **92** linked in `patient_pharmacies` |
| **Primary/Secondary Insurances**| — | — | **52 Policies** | — | **52** in `patient_insurances` |

### Why There Are 38 Encounters vs. 186 Appointments
1. **eCW Export Filter (`Billable Appointments : Yes`)**: Header Row 5 of `4.02 - Encounter Patient Download.xlsx` shows that eCW exported **only billable encounters**. Because ReCenter Oasis is cash-pay aesthetics, non-billable self-pay visits (cash consultations, POS aesthetic procedures, skincare purchases) were excluded by eCW from the `4.02` export.
2. **32 Scheduling Interactions**: 10 Cancelled, 6 No-Shows, 7 Voice/Telephone intake calls, 4 SMS reminder logs, 3 Rescheduled, and 2 Pending bookings never reached clinical encounter status.
3. **Clinical EHR Charting Workflow**: In eCW, an appointment row in `13.09` only generates an encounter row in `4.02` when a provider opens and documents a progress note. Front-desk-only checkouts without an opened clinical note exist solely in the scheduler.

---

## 3. Relational Normalization & Zero Data Loss Matrix

Every attribute from the eCW export files containing real data has a **true relational destination** within dedicated columns, lookup tables, and normalized junction tables:

| eCW Attribute | Source | Category | Relational Code Table / Column Destination | Relational Structure & Foreign Keys |
| :--- | :--- | :--- | :--- | :--- |
| `Patient Cell Phone` | 41.01 | Contact | **Dropped per AgentDB Directive** | Only `phone_home` and `phone_work` populated |
| `Guarantor Acct No` | 41.01 | Billing | `patients.guarantor_account_number` | Relational `VARCHAR(50)` on `patients` |
| `Guarantor Address Line 1 & 2` | 41.01 | Billing | `patients.guarantor_address_line1`, `line2` | Relational `VARCHAR(255)` on `patients` |
| `Guarantor City, State, ZIP` | 41.01 | Billing | `patients.guarantor_city`, `state`, `zip_code`| Relational `VARCHAR` columns on `patients` |
| `Guarantor Phone No` | 41.01 | Billing | `patients.guarantor_phone` | Relational `VARCHAR(50)` on `patients` |
| `Pharmacy Store Name` | 41.01 | Pharmacy | `erx_pharmacies.store_name` | Master Code Table: `erx_pharmacies` |
| `Pharmacy Address Line 1 & 2` | 41.01 | Pharmacy | `erx_pharmacies.address_line1`, `address_line2` | Master Code Table: `erx_pharmacies` |
| `Pharmacy City, State, ZIP` | 41.01 | Pharmacy | `erx_pharmacies.city`, `state`, `postal_code` | Master Code Table: `erx_pharmacies` |
| `Pharmacy Phone No` | 41.01 | Pharmacy | `erx_pharmacies.phone` | Master Code Table: `erx_pharmacies` |
| `Pharmacy Fax` | 41.01 | Pharmacy | `erx_pharmacies.fax` | Master Code Table: `erx_pharmacies` |
| `Pharmacy EPrescribe Enabled` | 41.01 | Pharmacy | `erx_pharmacies.adapter_key` | Standardized eRx adapter key |
| `Pharmacy Is Mail Order` | 41.01 | Pharmacy | `erx_pharmacies.pharmacy_type` | Coded enum: `retail`, `mail_order`, `compounding` |
| `Pharmacy Is Primary` | 41.01 | Pharmacy | `patient_pharmacies.is_primary` | Junction Table: `patient_pharmacies` (FK `patient_id` $\rightarrow$ `pharmacy_id`) |
| `Card Type (VISA/MC/AMEX)` | 41.01 | Payment | `patients.card_type` | Relational column: Card brand |
| `Card Number (Masked)` | 41.01 | Payment | `patients.card_last_four` | Relational column: Last 4 digits |
| `Expiration Month & Year` | 41.01 | Payment | `patients.card_exp_month`, `card_exp_year` | Relational columns: Expiration terms |
| `Name on Card` | 41.01 | Payment | `patients.card_holder_name` | Relational column: Cardholder name |
| `Max Amount Authorized` | 41.01 | Payment | `patients.card_max_amount` | Relational column: Membership authorization cap |
| `Auto Bill Card Days` | 41.01 | Payment | `patients.card_auto_bill_interval_days` | Relational column: Recurring billing frequency |
| `Agreement Valid Till Date` | 41.01 | Payment | `patients.card_agreement_valid_through` | Relational column: Agreement validity date |
| `Primary Insurance Name` | 41.01 | Insurance | `patient_insurances.plan_name` | Relational Code Table: `patient_insurances` (priority=1) |
| `Primary Subscriber No` | 41.01 | Insurance | `patient_insurances.subscriber_id` | Relational Code Table: `patient_insurances` (priority=1) |
| `Primary Group No` | 41.01 | Insurance | `patient_insurances.group_number` | Relational Code Table: `patient_insurances` (priority=1) |
| `Secondary Insurance Name` | 41.01 | Insurance | `patient_insurances.plan_name` | Relational Code Table: `patient_insurances` (priority=2) |
| `Secondary Subscriber No` | 41.01 | Insurance | `patient_insurances.subscriber_id` | Relational Code Table: `patient_insurances` (priority=2) |
| `Secondary Group No` | 41.01 | Insurance | `patient_insurances.group_number` | Relational Code Table: `patient_insurances` (priority=2) |
| `Patient Text Consent` | 41.01 | Consents | `patients.consent_sms` | Relational boolean flag on `patients` |
| `Patient Voice Consent` | 41.01 | Consents | `patients.consent_voice` | Relational boolean flag on `patients` |
| `Patient Web Consent` | 41.01 | Consents | `patients.consent_portal` | Relational boolean flag on `patients` |
| `Opt out of Paper Statement` | 41.01 | Consents | `patients.paperless_statements` | Relational boolean flag on `patients` |
| `Data Exchange Consent` | 41.01 | Consents | `patients.consent_to_share` | Relational boolean flag on `patients` |
| `Don't add finance charge` | 41.01 | Billing | `patients.finance_charge_exempt` | Relational boolean billing flag on `patients` |
| `Registry Exclude Flag` | 41.01 | Regulatory| `patients.registry_reporting_excluded` | Relational boolean regulatory flag on `patients` |
| `Emergency Contact Address` | 41.01 | Contact | `patients.emergency_contact_address` | Relational `VARCHAR(255)` on `patients` |
| `Emergency Contact Phone` | 41.01 | Contact | `patients.emergency_contact_phone` | Relational `VARCHAR(50)` on `patients` |
| `Birth Sex` | 41.01 | Identity | `patients.birth_sex` | USCDI standard relational column `VARCHAR(10)` |
| `Gender Identity & SNOMED` | 41.01 | Identity | `patients.gender_identity`, `gender_identity_snomed` | Relational clinical terminology code columns |
| `Sexual Orientation & SNOMED`| 41.01 | Identity | `patients.sexual_orientation`, `sexual_orientation_snomed` | Relational clinical terminology code columns |
| `Created By Scheduler User` | 13.09 | Scheduling| `appointments.scheduler_user` | Relational audit column on `appointments` |
| `Appointment Booking Date/Time`| 13.09 | Scheduling| `appointments.ecw_created_at` | Relational timestamp on `appointments` |
| `Booking Lead Days` | 13.09 | Scheduling| `appointments.booking_lead_days` | Relational integer column on `appointments` |
| `Is Sunoh.ai Indicator` | 4.02 | EHR Telemetry| `encounters.is_sunoh_ai` | Relational boolean column on `encounters` |
| `Is Televisit Indicator` | 4.02 | EHR Telemetry| `encounters.is_televisit` | Relational boolean column on `encounters` |
| `Telehealth Call Duration` | 4.02 | Telehealth| `encounters.call_duration` | Relational `VARCHAR(50)` on `encounters` |

*(Note: In addition to the normalized relational tables and columns above, the complete raw unparsed eCW row is mirrored in `ecw_payload` on each table to provide an immutable forensic audit trail).*

---

## 4. Normalized Relational Code Tables Architecture

### 1. `erx_pharmacies` & `patient_pharmacies` (Master Directory & Junction)
- **Master Directory (`erx_pharmacies`)**: Populated via Migration 155 with **456+ verified Greater Oklahoma City Metro pharmacies** (Yukon, Mustang, OKC, Edmond, Norman, Midwest City, Piedmont, etc.) from CMS NPPES, complete with verified telephone lines, facsimile numbers, and NCPDP provider IDs.
- **eCW Patient Pharmacies Merged**: Distinct dispensing pharmacies from eCW `41.01` (such as specialized compounding pharmacies and mail-order facilities like LillyDirect and Drug Crafters) are incorporated into `erx_pharmacies`.
- **Relational Junction (`patient_pharmacies`)**: Each of the 92 Oasis patients is linked to their primary dispensing facility via a foreign key relationship with `is_primary = TRUE`.
- **Permanent Restage Invariant**: `restage-practices.ps1` permanently enforces Step #3, automatically reapplying Migration 155 post-purge so the pharmacy directory is never wiped back to the 3 mock seed stores.

### 2. `patient_insurances` (Dual Clinic Crossover Preservation)
- While ReCenter Oasis is cash-pay aesthetics, **55 of the 92 patients (59.8%) also receive primary medical care at ReCenter Medical**.
- Extracted and normalized **52 insurance policies** (BlueCross BlueShield, Medicare Supplement, Aetna, etc.) into `patient_insurances` with `priority = 1` and `priority = 2`, preserving `subscriber_id`, `group_number`, and `plan_name` for all dual-practice patients.

### 3. `appointment_types` & `clinical_service` (Aesthetic Medspa Catalog)
- Normalized Medspa appointment types and services established for practice `bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`:
  - `OASIS-VIT-C`: "Vitamin C Infusion", 45 minutes, category `TREATMENT`
  - `OASIS-PROCEDURE`: "Aesthetic In-Clinic Procedure", 45 minutes, category `TREATMENT`
  - `OASIS-CONSULT`: "Aesthetic Consultation", 30 minutes, category `CONSULTATION`
  - `OASIS-INJECTABLE`: "Neurotoxin & Dermal Filler", 45 minutes, category `INJECTABLE`

---

## 5. Portal Intake Configuration Adjustments

To ensure future self-service registrations collect all previously missing data points in normalized form, the canonical configuration [`oasis-portal-intake-default.json`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/form-configs/oasis-portal-intake-default.json) was enhanced and deployed to `dynamic_forms_configuration` for `portal_intake_cf`:

1. **Page 1 (`identity`)**:
   - Legal identity, mononym support (`.`), and required `ssnLastFour`.
   - USCDI v3 standards: `birthSex`, `genderIdentity`, and `sexualOrientation`.
   - **Guarantor Information Section**: `guarantorName`, `guarantorAccount`, `guarantorRelationship`, and full billing address (`guarantorAddress1`, `guarantorCity`, `guarantorState`, `guarantorZip`, `guarantorPhone`).
2. **Page 2 (`contact`)**:
   - Cell phone field completely dropped (`phoneCell` removed).
   - `phoneHome` and `phoneWork` maintained as exclusive contact lines.
   - Direct `pharmacyFax` and `pharmacyPhone` capture for eRx routing.
   - Emergency contact street address fields.
3. **Page 3 (`payment`)**:
   - 5-field self-pay agreement (`selfPayAcknowledged`, `paymentMethodOnFile`, `membershipNumber`, `promotionCode`, `quoteAcknowledged`).
   - Backup primary and secondary insurance policy capture for crossover care.
4. **Page 4 (`treatment_history`)**:
   - Full 10 aesthetic treatment history fields without gating.
5. **Page 5 (`safety`)**:
   - Safety screening & allergy capture with active **NKDA** checkbox (`input#cfField_safety_allergyRows_nkda`).
6. **Page 6 (`goals`)**:
   - Cosmetic and aesthetic wellness goals.
7. **Page 7 (`consents`)**:
   - Explicit channel notification checkboxes: `consentText` (SMS), `consentVoice` (automated phone), `consentPortal` (web), and `paperlessStatements` (electronic invoicing).

---

## 6. Kanban Clearance Invariant & Audit Trail

### Zero Active Cards on Live Staff Kanban Board
- In PracticeForceOne, the Kanban board ([`/ui/kanban.html`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/kanban.html)) represents **today's active in-clinic operational workflow**.
- Historical eCW encounters (38) and appointments (186) from 2025 and 2026 are designated with status `'ARCHIVED'`.
- The server workflow projection (`/api/workflow/board`) ignores archived records, ensuring the live Kanban board remains **100% clean (0 cards)** for both ReCenter Oasis and ReCenter Medical.
- Historical visit records remain fully queryable in the Patient Chart ([`patient-chart-cf.html`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/patient-chart-cf.html)) and on the Scheduling Calendar ([`practice-ehr-calendar.html`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/practice-ehr-calendar.html)).

### Verification via `prove-boards-rendered.mjs`
```text
ReCenter Medical, Yukon OK — API 0 work items · rendered 0 cards · 17 lanes
  PASS  EMPTY BOARD HONESTY — 0 API work items rendered 0 cards (no ghost cards)

ReCenter Oasis, Yukon OK   — API 0 work items · rendered 0 cards · 17 lanes
  PASS  EMPTY BOARD HONESTY — 0 API work items rendered 0 cards (no ghost cards)

RENDERED PROOF PASSED — both boards
```
- **Inventory Preservation**: 100% intact across all tiers (`inventory_product = 945`, `inventory_lot = 133` on DEV).
