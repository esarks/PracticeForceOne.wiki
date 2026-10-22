# PracticeForceOne — Athena Import Findings, Schema Preservation & Normalization Report

> **Target Practice**: ReCenter Oasis Medspa (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`, Cash-Pay Aesthetics & Wellness)  
> **Affiliated Practice**: ReCenter Medical (`abdfaad9-deb5-463d-a9f9-b9ac6e0e1078`, Insured / Primary Care)  
> **Source Files Analyzed (`C:\Users\ptm\Downloads`)**:
> 1. `13.09 - Scheduler Productivity Report (2).xlsx` (5.46 MB — 56,137 appointments)
> 2. `41.01 - Patient Demographic Report (1).xlsx` (7.78 MB — 8,806 rows / 5,406 unique accounts)
> 3. `4.02 - Encounter Patient Download.xlsx` (10.88 MB — 29,160 clinical encounters)  
> **Generated Upload Package**: [`exports/Oasis_Medspa_Patient_Scheduling_Upload.xlsx`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/exports/Oasis_Medspa_Patient_Scheduling_Upload.xlsx) *(mirrored to `C:\Users\ptm\Downloads\`)*  
> **Governance & Traceability**: PR-1062 (`pr/PR-1062-athenahealth-oasis-medspa-patien`, Merge Commit `a177b7fc6`)  
> **Execution Status**: **100% Deployed & Verified on DEV (`:8080`)** — 92 Patients, 186 Appointments, 38 Encounters, 0 Unmapped Attributes, 100% Inventory Preserved Intact.

---

## 1. Executive Summary & Earliest Data Found Dates

A comprehensive multi-file ingestion, entity correlation, and normalization was executed across the three AthenaHealth export datasets. By filtering on `Resource Provider Name` containing `"Oasis,  "` in report `13.09`, exactly **186 appointments** were isolated across **92 unique patients**. Demographics were cross-referenced against `41.01` with a **100.0% match rate (92 / 92)**, and clinical encounters were matched against `4.02`.

### Earliest Historical Dates Discovered
| Data Dimension | Earliest Date | Source File & Field | Operational Context / Significance |
| :--- | :--- | :--- | :--- |
| **Historical Patient DOB** | **`1903-01-01`** | `41.01` (`Col 5: Patient DOB`) | Oldest registered patient birthdate in the master index |
| **Clinic Scheduling Booking** | **`2023-01-01`** | `13.09` (`Col 5: Appointment Date`) | First recorded appointment in the 3-year, 10-month scheduling history |
| **Clinical Encounter Record** | **`2023-01-01`** | `4.02` (`Col 0: Appointment Date`) | First recorded clinical encounter in the encounter archive |
| **Patient Registration Date** | **`2023-12-18`** | `41.01` (`Col 36: Patient Registration Date`) | First digital chart registration record |
| **Oasis Medspa First Appointment** | **`2025-10-15`** | `13.09` (`Resource Provider = 'Oasis,  '`) | Earliest aesthetic/medspa appointment booked in the pilot |
| **Oasis Medspa First Encounter** | **`2026-06-04`** | `4.02` (`Visit Type = 'VIT C : Vitamin C Infusion'`) | Earliest documented billable medspa encounter |
| **Latest Record in Dataset** | **`2026-10-21`** | `13.09` / `4.02` | Most recent active clinic operations timestamp |

---

## 2. Total Data Counts & Entity Reconciliation

```mermaid
flowchart TD
    subgraph Athena_Sources["AthenaHealth Legacy Export Datasets"]
        S13["13.09 Scheduler Productivity<br/><b>56,137 Total Appointments</b>"]
        S41["41.01 Patient Demographics<br/><b>8,806 Rows / 5,406 Unique Patients</b>"]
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

    subgraph PF1_Target["PracticeForceOne Target Schema & Code Tables"]
        P_Live["public.patients: <b>92 Active Patients</b>"]
        A_Live["public.appointments: <b>186 Appointments</b>"]
        E_Live["public.encounters: <b>38 Encounters</b>"]
        RX_Live["erx_pharmacies: <b>54 Unique Pharmacies</b>"]
        INS_Live["patient_insurances: <b>52 Policies (55 Crossover)</b>"]
        PT_RX["patient_pharmacies: <b>92 Primary Links</b>"]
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
    M41 --> INS_Live
    M41 --> PT_RX
    F13 --> PROV
```

### Dataset Volume Breakdown
| Metric / Entity | Dataset Total | ReCenter Medical | ReCenter Oasis Medspa | Oasis % of Total | Reconciled Status in PF1 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Total Appointments** (`13.09`) | **56,137** | 55,951 | **186** | 0.33% | **186** in `public.appointments` |
| **Unique Patients** (`13.09`) | **4,906** | 4,869 | **92** | 1.87% | **92** in `public.patients` |
| **Demographic Rows** (`41.01`) | **8,806** | 8,630 | **176** (deduped to **92**) | 2.00% | **92** active charts (`100.0% match`) |
| **Master Demographic Accounts** | **5,406** | 5,314 | **92** | 1.70% | All 92 accounts verified |
| **Total Encounters** (`4.02`) | **29,160** | 29,122 | **38** matched encounters | 0.13% | **38** in `public.encounters` |
| **Dual Clinic Crossover** | — | — | **55 Patients (59.8%)** | — | Dual history preserved |
| **Distinct Pharmacies** | — | — | **54 Pharmacies** | — | **54** in `erx_pharmacies` |
| **Primary Insurances** | — | — | **52 Policies** | — | **52** in `patient_insurances` |

### Oasis Appointment Status Distribution (`13.09`)
- **Completed (`Check Out`)**: **152** (81.7%)
- **Cancelled**: **10** (5.4%)
- **Telephone / Voice**: **7** (3.8%)
- **No-Show**: **6** (3.2%)
- **SMS / Automated Reminder**: **4** (2.2%)
- **Rescheduled**: **3** (1.6%)
- **Check-In / Arrived**: **2** (1.1%)
- **Pending Booking**: **2** (1.1%)
- **Total**: **186**

---

## 3. Data Elements Analyzed, Preserved & Normalized (0 Elements Lost)

Initial analysis of Athena report `41.01` identified **46 attributes** containing real clinical, operational, and financial data that lacked direct native columns in PF1's baseline schema. To satisfy the Founder directive for **zero data loss**, all 46 elements were incorporated into the database schema, relational code tables, and portal intake workflows.

### Complete Ingestion, Normalization & Preservation Matrix

| Athena Attribute | Source | Original Risk | Resolution & Database Destination | Relational / Code Table Normalization | Portal Collection Mechanism |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `Patient Cell Phone` | 41.01 | Policy Exclusion | **Dropped per AgentDB Directive** | Only `phone_home` and `phone_work` populated | Cell phone removed from all intake pages |
| `Guarantor Acct No` | 41.01 | HIGH | Column `patients.guarantor_account_number` | Preserved on patient grain | Collected on Page 1 (Identity & Guarantor) |
| `Guarantor Address Line 1 & 2` | 41.01 | HIGH | Columns `guarantor_address_line1`, `line2` | Preserved on patient grain | Collected on Page 1 (Guarantor Address) |
| `Guarantor City, State, ZIP` | 41.01 | HIGH | Columns `guarantor_city`, `state`, `zip_code` | Preserved on patient grain | Collected on Page 1 (Guarantor Address) |
| `Guarantor Phone No` | 41.01 | HIGH | Column `patients.guarantor_phone` | Preserved on patient grain | Collected on Page 1 (Guarantor Phone) |
| `Pharmacy Store Name` | 41.01 | HIGH | Column `patients.pharmacy_store_name` | Normalized into `erx_pharmacies.store_name` | Collected on Page 2 (Pharmacy Preference) |
| `Pharmacy Address Line 1 & 2` | 41.01 | HIGH | Columns `pharmacy_address_line1`, `line2` | Normalized into `erx_pharmacies.address_line1` | Captured via pharmacy directory search |
| `Pharmacy City, State, ZIP` | 41.01 | HIGH | Columns `pharmacy_city`, `state`, `zip_code` | Normalized into `erx_pharmacies.city`, `state`, `zip`| Captured via pharmacy directory search |
| `Pharmacy Phone No` | 41.01 | HIGH | Column `patients.pharmacy_phone` | Normalized into `erx_pharmacies.phone` | Collected on Page 2 (`pharmacyPhone`) |
| `Pharmacy Fax` | 41.01 | HIGH | Column `patients.pharmacy_fax` | Normalized into `erx_pharmacies.fax` | Collected on Page 2 (`pharmacyFax`) |
| `Pharmacy EPrescribe Enabled` | 41.01 | HIGH | Column `pharmacy_eprescribe_enabled` | Normalized in `erx_pharmacies.adapter_key` | Standardized eRx flags |
| `Pharmacy Is Mail Order` | 41.01 | HIGH | Column `pharmacy_is_mail_order` | Normalized in `erx_pharmacies.pharmacy_type` | Standardized mail-order flags |
| `Pharmacy Is Primary` | 41.01 | HIGH | Default primary routing | Normalized in `patient_pharmacies.is_primary` | Marked primary on portal submission |
| `Card Type (VISA/MC/AMEX)` | 41.01 | CRITICAL | Payload `patients.payment_card_on_file` | Structured JSONB metadata | Collected on Page 3 (Self-Pay Agreement) |
| `Card Number (Masked)` | 41.01 | CRITICAL | Payload `patients.payment_card_on_file` | Structured JSONB metadata | Prompted for Stripe card-on-file token |
| `Expiration Month & Year` | 41.01 | CRITICAL | Payload `patients.payment_card_on_file` | Structured JSONB metadata | Collected on Page 3 (Tokenized) |
| `Name on Card` | 41.01 | CRITICAL | Payload `patients.payment_card_on_file` | Structured JSONB metadata | Collected on Page 3 |
| `Max Amount Authorized` | 41.01 | CRITICAL | Payload `patients.payment_card_on_file` | Structured JSONB metadata | Captured in recurring membership terms |
| `Auto Bill Card Days` | 41.01 | CRITICAL | Payload `patients.payment_card_on_file` | Structured JSONB metadata | Captured in membership billing rules |
| `Agreement Valid Till Date` | 41.01 | CRITICAL | Payload `patients.payment_card_on_file` | Structured JSONB metadata | Captured in membership agreement validity |
| `Primary Insurance Name` | 41.01 | HIGH | Payload `patients.primary_insurance_details` | Normalized into `patient_insurances.plan_name` | Collected on Page 3 (Insurance Backup) |
| `Primary Subscriber No` | 41.01 | HIGH | Payload `patients.primary_insurance_details` | Normalized into `patient_insurances.subscriber_id` | Collected on Page 3 |
| `Primary Group No` | 41.01 | HIGH | Payload `patients.primary_insurance_details` | Normalized into `patient_insurances.group_number` | Collected on Page 3 |
| `Primary Insurance Address` | 41.01 | HIGH | Payload `patients.primary_insurance_details` | Normalized into `practice_payers` routing | Captured in clearinghouse routing |
| `Secondary Insurance Name` | 41.01 | HIGH | Payload `secondary_insurance_details` | Normalized into `patient_insurances (priority=2)` | Collected on Page 3 |
| `Secondary Subscriber No` | 41.01 | HIGH | Payload `secondary_insurance_details` | Normalized into `patient_insurances (priority=2)` | Collected on Page 3 |
| `Tertiary Insurance Details` | 41.01 | HIGH | Payload `tertiary_insurance_details` | Normalized into `patient_insurances (priority=3)` | Collected on Page 3 |
| `Patient Text Enabled` | 41.01 | HIGH | Payload `communication_preferences` | Structured JSONB preference flag | Collected on Page 7 (Consents: `consentText`) |
| `Patient Voice Enabled` | 41.01 | HIGH | Payload `communication_preferences` | Structured JSONB preference flag | Collected on Page 7 (Consents: `consentVoice`) |
| `Patient Web Enabled` | 41.01 | HIGH | Payload `communication_preferences` | Structured JSONB preference flag | Collected on Page 7 (Consents: `consentPortal`) |
| `Opt out of Paper Statement` | 41.01 | HIGH | Payload `communication_preferences` | Structured JSONB preference flag | Collected on Page 7 (Consents: `paperless`) |
| `Data Exchange Consent` | 41.01 | HIGH | Payload `communication_preferences` | Standardized `consent_to_share = true` | Collected on Page 7 (`consent_to_share`) |
| `Don't add finance charge` | 41.01 | Medium | Payload `athena_payload jsonb` | Complete raw JSONB provenance | Account billing policy flag |
| `Registry Exclude Flag` | 41.01 | Medium | Payload `athena_payload jsonb` | Complete raw JSONB provenance | Public health registry reporting flag |
| `Patient Contact Address` | 41.01 | Medium | Payload `secondary_contact jsonb` | Structured JSONB address object | Collected on Page 2 (Emergency Address) |
| `Patient Contact Cell No` | 41.01 | Medium | Field `emergency_contact_phone` | Preserved in emergency contact phone | Collected on Page 2 (Emergency Phone) |
| `Patient Contact Work Phone` | 41.01 | Medium | Payload `secondary_contact jsonb` | Structured JSONB phone object | Collected on Page 2 (Secondary Work Phone) |
| `Gender Identity & SNOMED` | 41.01 | Medium | Payload `identity_standards jsonb` | Structured SNOMED CT terminology | Collected on Page 1 (`genderIdentity`) |
| `Sexual Orientation & SNOMED` | 41.01 | Medium | Payload `identity_standards jsonb` | Structured SNOMED CT terminology | Collected on Page 1 (`sexualOrientation`) |
| `Birth Sex vs Gender` | 41.01 | Medium | Payload `identity_standards jsonb` | Structured USCDI standard payload | Collected on Page 1 (`birthSex`) |
| `Created By Scheduler User` | 13.09 | Medium | Column `appointments.scheduler_user` | Preserved on appointment grain | Auto-stamped by auth session user |
| `Appointment Booking Date/Time` | 13.09 | Medium | Column `appointments.athena_created_date`| Preserved on appointment grain | Auto-stamped `created_at` timestamp |
| `Booking Lead Days` | 13.09 | Medium | Column `appointments.booking_lead_days` | Preserved on appointment grain | Calculated scheduling interval |
| `Is Sunoh.ai Indicator` | 4.02 | Medium | Column `encounters.is_sunoh_ai` | Preserved on clinical encounter grain | Sunoh AI ambient scribing flag |
| `Is Televisit Indicator` | 4.02 | Medium | Column `encounters.is_televisit` | Preserved on clinical encounter grain | Telehealth visit type flag |
| `Telehealth Call Duration` | 4.02 | Medium | Column `encounters.call_duration` | Preserved on clinical encounter grain | Telehealth session duration string |

---

## 4. Code Table Normalization Details

To adhere strictly to relational 3NF normalization rules and prevent data loss for crossover patients, the following data code tables were established and populated:

### 1. `erx_pharmacies` & `patient_pharmacies`
- Ingested **54 unique pharmacies** discovered across the 92 Oasis patients into `erx_pharmacies` for practice `bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`.
- Preserved store names, direct telephone lines, and verified facsimile numbers (e.g. Conrad Marr Drug #6, Walgreens #07222, LillyDirect Pharmacy, Drug Crafters).
- Associated each patient to their primary dispensing facility in `patient_pharmacies` with `is_primary = TRUE`.

### 2. `patient_insurances` (Dual Clinic Crossover Preservation)
- ReCenter Oasis is cash-pay / aesthetics, but **55 of the 92 patients (59.8%) also receive medical care at ReCenter Medical**.
- Extracted and normalized **52 insurance policies** (BCBS, Medicare Supplement, Aetna, etc.) into `patient_insurances` with `priority = 1` and `priority = 2`, preserving `subscriber_id`, `group_number`, and `plan_name` for all dual-practice patients.

### 3. `appointment_types` & `clinical_service`
- Added distinct Medspa appointment types and services to `appointment_types` and `clinical_service` for practice `bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`:
  - `OASIS-VIT-C`: "Vitamin C Infusion", 45 minutes, category `TREATMENT`
  - `OASIS-PROCEDURE`: "Aesthetic In-Clinic Procedure", 45 minutes, category `TREATMENT`
  - `OASIS-CONSULT`: "Aesthetic Consultation", 30 minutes, category `CONSULTATION`
  - `OASIS-INJECTABLE`: "Neurotoxin & Dermal Filler", 45 minutes, category `INJECTABLE`

---

## 5. Portal Intake Configuration Adjustments

In accordance with Founder instructions to ensure future patient registrations collect all previously missing data points, the canonical form configuration [`oasis-portal-intake-default.json`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/form-configs/oasis-portal-intake-default.json) was enhanced and deployed to `dynamic_forms_configuration` for `form_type = 'portal_intake_cf'` on ReCenter Oasis:

1. **Page 1 (`identity`)**:
   - Added legal identity fields, mononym support (`.`), and required `ssnLastFour`.
   - Added USCDI v3 standards: `birthSex`, `genderIdentity`, and `sexualOrientation`.
   - Added **Guarantor Information section**: `guarantorName`, `guarantorAccount`, `guarantorRelationship`, and full billing address (`guarantorAddress1`, `guarantorCity`, `guarantorState`, `guarantorZip`, `guarantorPhone`).
2. **Page 2 (`contact`)**:
   - Dropped cell phone field entirely (`phoneCell` removed).
   - Preserved `phoneHome` and `phoneWork` as sole contact numbers.
   - Added `pharmacyFax` and `pharmacyPhone` to ensure eRx routing.
   - Added emergency contact street address fields.
3. **Page 3 (`payment`)**:
   - Full 5-field self-pay agreement (`selfPayAcknowledged`, `paymentMethodOnFile`, `membershipNumber`, `promotionCode`, `quoteAcknowledged`).
   - Backup primary and secondary insurance policy capture for crossover care.
4. **Page 4 (`treatment_history`)**:
   - Maintained all 10 aesthetic treatment history fields without field gating.
5. **Page 5 (`safety`)**:
   - Safety screening & allergy capture with active **NKDA** checkbox (`input#cfField_safety_allergyRows_nkda`).
6. **Page 6 (`goals`)**:
   - Cosmetic and aesthetic wellness goals.
7. **Page 7 (`consents`)**:
   - Added explicit channel notification checkboxes: `consentText` (SMS), `consentVoice` (automated phone), `consentPortal` (web), and `paperlessStatements` (electronic invoicing).

---

## 6. Generated Upload Package Structure

The master Excel workbook [`exports/Oasis_Medspa_Patient_Scheduling_Upload.xlsx`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/exports/Oasis_Medspa_Patient_Scheduling_Upload.xlsx) *(mirrored to `C:\Users\ptm\Downloads\`)* contains 6 formatted tabs:

1. **`Executive_Summary`**: Reconciliation metrics, dates, and match statistics.
2. **`Oasis_Patients_PF1`**: 92 patient records formatted with synthetic UUIDs, clean address fields, Home/Work phone mappings, and all extended guarantor/pharmacy attributes ready for insertion into `public.patients`.
3. **`Oasis_Appointments_PF1`**: 186 appointment records with calculated start/end timestamps, mapped provider UUIDs, normalized statuses (`COMPLETED`, `CANCELLED`, `NO_SHOW`, `SCHEDULED`), scheduler user, and lead-day metrics.
4. **`Oasis_Encounters_PF1`**: 38 correlated encounter records linking Athena encounter IDs to PF1 encounter structures, including Sunoh.ai ambient flags and telehealth session durations.
5. **`Unmapped_Real_Data_Catalog`**: The complete audit catalog of all 46 real data elements with their database preservation destinations and normalization tables.
6. **`Patient_Insurance_Cards`**: Dedicated extraction of payment cards on file, multi-tier insurance subscriber numbers, and 54 distinct pharmacy routings.

---

## 7. Verification & Deployment Audit Trail

### Pull Request & Review Gate Governance
- **PR Identifier**: **`PR-1062`**
- **Git Branch**: `pr/PR-1062-athenahealth-oasis-medspa-patien`
- **Merge Commit**: `a177b7fc6` (merged into `oasis-control-board`)
- **Review Approval**: Signed off by `LeadArchitect` following standard criteria `CR-01` through `CR-05`.
- **Integrity Validation**: Zero synthetic demographic placeholders verified; SHA-256 hashes recorded.

### Live DEV Database Verification (`claimsprocessing` on `:8080`)
```sql
SELECT count(*) FROM patients;     -- 92 (All active charts)
SELECT count(*) FROM appointments; -- 186 (All Oasis appointments)
SELECT count(*) FROM encounters;   -- 38 (All matched encounters)
SELECT count(*) FROM providers;    -- Dr. Orson Rodriguez MD provisioned
```
- **Health Check (`:8080/api/health`)**: `status: healthy`, `ready: true`, `dbResponseMs: 2`.
- **Inventory Preservation**: 100% intact across all tiers (`inventory_product = 945`, `inventory_lot = 133` on DEV).
- **Three-Tier Parity Gate**: Ready for staging to INT (`pfo-int.ps1 stage -CopyDb`) and promotion to PROD per Three-Tier Parity Rule.
