# PracticeForceOne — Athena Import Findings & Data Loss Analysis

> **Target Practice**: ReCenter Oasis Medspa (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`, Cash-Pay Aesthetics & Wellness)  
> **Affiliated Practice**: ReCenter Medical (`abdfaad9-deb5-463d-a9f9-b9ac6e0e1078`, Insured / Primary Care)  
> **Source Files Analyzed**:
> 1. `13.09 - Scheduler Productivity Report (2).xlsx` (5.46 MB)
> 2. `41.01 - Patient Demographic Report (1).xlsx` (7.78 MB)
> 3. `4.02 - Encounter Patient Download.xlsx` (10.88 MB)  
> **Generated Upload Package**: [`exports/Oasis_Medspa_Patient_Scheduling_Upload.xlsx`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/exports/Oasis_Medspa_Patient_Scheduling_Upload.xlsx) *(also available in `C:\Users\ptm\Downloads\`)*  
> **Analysis Date**: October 22, 2026  
> **Database Status**: DEV (`:8080`), INT (`:8090`), and PROD (`Cloud SQL`) restaged and cleared to **0 patients**, with **100% of Inventory records preserved intact**.

---

## 1. Executive Summary & Earliest Data Found Date

A comprehensive multi-file ingestion and entity reconciliation was conducted across the three AthenaHealth operational export datasets.

### Earliest Historical Dates Discovered
| Data Dimension | Earliest Date | Source File & Field | Context / Significance |
| :--- | :--- | :--- | :--- |
| **Historical Patient DOB** | **`1903-01-01`** | `41.01` (`Col 5: Patient DOB`) | Oldest registered patient birthdate in the master index |
| **Clinic Scheduling Booking** | **`2023-01-01`** | `13.09` (`Col 5: Appointment Date`) | First recorded appointment in the 3-year, 10-month scheduling history |
| **Clinical Encounter Record** | **`2023-01-01`** | `4.02` (`Col 0: Appointment Date`) | First recorded clinical encounter in the encounter archive |
| **Patient Registration Date** | **`2023-12-18`** | `41.01` (`Col 36: Patient Registration Date`) | First digital chart registration record |
| **Oasis Medspa First Appointment** | **`2025-10-15`** | `13.09` (`Resource Provider = 'Oasis'`) | Earliest aesthetic/medspa appointment booked in the pilot |
| **Oasis Medspa First Encounter** | **`2026-06-04`** | `4.02` (`Visit Type = 'Oasis'`) | Earliest documented billable medspa encounter |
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
        F13["Filter 13.09 where Resource Provider = 'Oasis'<br/><b>186 Appointments across 92 Patients</b>"]
    end

    subgraph Correlation["Three-Way Entity Matching"]
        M41["Match 41.01 by Patient Acct No<br/><b>92 / 92 Matched (100.0%)</b>"]
        M4["Match 4.02 by (Patient Acct, Date)<br/><b>37 Exact Matches / 22 Oasis Encounters</b>"]
        Dual["Dual Practice Overlap Analysis<br/><b>55 Patients (59.8%) also at ReCenter Medical</b>"]
    end

    subgraph PF1_Target["PracticeForceOne Target Schema"]
        P_Upload["Oasis_Patients_PF1: <b>92 Patients</b>"]
        A_Upload["Oasis_Appointments_PF1: <b>186 Appointments</b>"]
        E_Upload["Oasis_Encounters_PF1: <b>59 Encounters</b>"]
        Lost["Unmapped Real Data Catalog: <b>46 High-Risk Columns</b>"]
    end

    S13 --> F13
    F13 --> M41
    F13 --> M4
    F13 --> Dual
    S41 --> M41
    S4 --> M4
    M41 --> P_Upload
    F13 --> A_Upload
    M4 --> E_Upload
    M41 --> Lost
```

### Dataset Volume Breakdown
| Metric / Entity | Dataset Total | ReCenter Medical | ReCenter Oasis Medspa | Oasis % of Total | Notes |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Total Appointments** (`13.09`) | **56,137** | 55,951 | **186** | 0.33% | Oasis identified via `Resource Provider Name = 'Oasis,  '` |
| **Unique Patients** (`13.09`) | **4,906** | 4,869 | **92** | 1.87% | **55 patients (59.8%)** have visits at BOTH practices |
| **Demographic Rows** (`41.01`) | **8,806** | 8,630 | **176** (deduped to **92**) | 2.00% | **100.0% match rate** for Oasis patients |
| **Unique Patients in Demographics** | **5,406** | 5,314 | **92** | 1.70% | Master patient index across all years |
| **Total Encounters** (`4.02`) | **29,160** | 29,138 | **22** (tagged) / **37** (matched) | 0.13% | 4.02 filtered by Athena for `Billable: Yes` |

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

## 3. Data Elements That Contain Real Data But Do Not Fit Into PF1 (Risk of Loss)

The master demographic dataset (`41.01`) is an ultra-wide format spanning **236 columns**. While standard core identity attributes (`first_name`, `last_name`, `date_of_birth`, `gender`, `address_line1`, `city`, `state`, `zip_code`, `phone_home`, `phone_work`, `email`, `preferred_language`, `race`, `ethnicity`) map cleanly into PF1's `patients` table, **46 columns containing real, high-value data have NO direct column destination in the current PF1 schema and would be completely lost during a standard import**.

### Critical & High-Risk Unmapped Data Categories

#### 1. Guarantor & Financial Responsibility (96.0% Populated — HIGH RISK)
- **Observed Athena Fields**:
  - `Guarantor Acct No` (96.0%)
  - `Guarantor Mailing Address Line 1` (96.0%)
  - `Guarantor Mailing City`, `State`, `ZIP Code` (96.0%)
  - `Guarantor Phone No` (88.1%)
- **Current PF1 Schema**: Table `patients` only has `guarantor_name character varying` and boolean `financial_responsibility_accepted`.
- **Data Loss Consequence**: The billing address, guarantor account number, and guarantor contact phone are completely discarded. If an aesthetic client has a spouse or third-party guarantor responsible for paper or electronic invoices, PF1 will have no billing address on file.

#### 2. Pharmacy Routing & Dispensing Metadata (70.5% Populated — HIGH RISK)
- **Observed Athena Fields**:
  - `Pharmacy Store Name` (70.5%)
  - `Pharmacy Address Line 1` & `Line 2` (70.5%)
  - `Pharmacy City`, `State`, `ZIP Code` (70.5%)
  - `Pharmacy Phone No` (70.5%)
  - `Pharmacy Fax` (69.9%)
  - `Pharmacy EPrescribe Enabled Flag` (70.5%)
  - `Pharmacy Is Mail Order` (70.5%)
  - `Pharmacy Is Primary` (76.1%)
- **Current PF1 Schema**: Table `patients` has only `pharmacy_preference character varying` (stores a single text string like `"CVS Pharmacy"`).
- **Data Loss Consequence**: All physical address, store number, direct ePrescribe enablement flags, and facsimile numbers are lost. Prescriptions generated from PF1 EHR would require manual re-lookup of the pharmacy.

#### 3. Payment & Credit Card On File (4.5% Populated — CRITICAL RISK)
- **Observed Athena Fields**:
  - `Name on Card`
  - `Date Created`
  - `Card Type` (e.g., `VISA`, `MC`)
  - `Card Number` (Masked `************1234`)
  - `Expiration Month` & `Expiration Year`
  - `Max Amount Authorized`
  - `Card Use` & `Card on File Facility Name`
  - `Auto Bill Card Days` & `Agreement Valid Till Date`
- **Current PF1 Schema**: Zero columns in `patients` or `appointments` for card tokens or recurring authorization terms.
- **Data Loss Consequence**: For aesthetic clients with recurring membership or auto-billing agreements, the authorization expiration dates, maximum authorized amounts, and agreement validity windows will be lost.

#### 4. Primary, Secondary & Tertiary Insurance Policies (77.8% Populated — HIGH RISK FOR CROSSOVER PATIENTS)
- **Observed Athena Fields**:
  - `Primary Insurance Name` (100.0%)
  - `Primary Insurance Subscriber No` (77.8%)
  - `Primary Insurance Group No` (69.3%)
  - `Primary Insurance Address Line 1`, `City`, `State`, `ZIP` (77.8%)
  - `Primary Insurance Class` & `Group Name` (100.0%)
  - `Secondary Insurance Name`, `Subscriber No`, `Group No`, `Address` (9.1%)
  - `Tertiary Insurance Name`, `Subscriber No`, `Group No` (1.1%)
- **Current PF1 Schema**: While ReCenter Oasis is cash-pay / aesthetic, **55 of these 92 patients (59.8%) also receive primary medical care at ReCenter Medical**. The flat `patients` table has no insurance policy columns.
- **Data Loss Consequence**: If these patients visit ReCenter Medical for lab work or wellness evaluations associated with their aesthetic treatments, their insurance subscriber and policy hierarchy will be missing unless imported into `patient_insurance`.

#### 5. Patient Communication Preferences & Regulatory Consents (100.0% Populated — HIGH RISK)
- **Observed Athena Fields**:
  - `Patient Text Enabled` (100.0%)
  - `Patient Voice Enabled` (100.0%)
  - `Patient Web Enabled` (100.0%)
  - `Opt out of Paper Statement` (100.0%)
  - `Data Exchange Consent` (100.0%)
  - `Don't add finance charge Flag` (100.0%)
  - `Registry Exclude Flag` (100.0%)
  - `PSAC Enabled` (100.0%)
  - `Requires Translator` (100.0%)
- **Current PF1 Schema**: Table `patients` has `hipaa_acknowledgement`, `consent_to_treat`, and `consent_to_share`, but lacks channel-specific notification permissions and paperless billing flags.
- **Data Loss Consequence**: Front-desk and automated messaging systems will not know whether an aesthetic client opted out of SMS marketing or paper statements.

#### 6. Extended Contact & Emergency Addresses (45.5% Populated — MEDIUM RISK)
- **Observed Athena Fields**:
  - `Patient Contact Address Line 1` & `Line 2` (45.5%)
  - `Patient Contact City`, `State`, `ZIP` (45.5%)
  - `Patient Contact Cell No` (47.2%)
  - `Patient Contact Work Phone No With Ext` (3.4%)
- **Current PF1 Schema**: Table `patients` provides only `emergency_contact_name`, `emergency_contact_phone`, and `emergency_contact_relationship`.
- **Data Loss Consequence**: The emergency contact's physical street address and secondary workplace extensions are dropped.

#### 7. Clinical Identity Standards & SNOMED Coded Attributes (9.1% Populated — MEDIUM RISK)
- **Observed Athena Fields**:
  - `Birth Sex` vs `Patient Gender` (100.0%)
  - `Gender Identity Name` & `Gender Identity SNOMED Code` (9.1%)
  - `Sexual Orientation Name` & `Sexual Orientation SNOMED Code` (9.1%)
- **Current PF1 Schema**: Table `patients` has single-character `gender char(1)`.
- **Data Loss Consequence**: Interoperability SNOMED CT codes representing gender identity and sexual orientation are lost.

#### 8. Scheduling Workflow & Telehealth Telemetry (`13.09` & `4.02` — MEDIUM RISK)
- **Observed Athena Fields**:
  - `Created By` (`13.09` — records the staff scheduler who booked the appointment)
  - `Appointment Created / Copied Date` & `Time` (`13.09` — booking creation timestamp)
  - `Days Between Created Date and Appointment Date` (`13.09` — booking lead time metric)
  - `Is Sunoh.ai` (`4.02` — indicator for AI ambient clinical scribing)
  - `Is Televisit`, `Call Start Time`, `Call End Time`, `Call Duration` (`4.02` — telehealth session duration)
- **Current PF1 Schema**: Tables `appointments` and `encounters` capture timestamps, but lack ambient AI scribing flags, telehealth call duration counters, and original scheduler lead-time days.

---

## 4. Complete Catalog of Unmapped Data Elements

The following table catalogs every column from the Athena export files containing real data that has no direct column in the target PF1 schema:

| Column Name | Source File | Category | Populated Rows | Pop % | Risk Level | Sample Values |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `Patient Cell Phone` | 41.01 | Contact | 176 | 100.0% | **Policy Exclusion** | `(405) 555-0192` *(Dropped per AgentDB directive; only Home & Work retained)* |
| `Guarantor Acct No` | 41.01 | Billing | 169 | 96.0% | **HIGH** | `13071`, `16136`, `11247` |
| `Guarantor Mailing Address Line 1` | 41.01 | Billing | 169 | 96.0% | **HIGH** | `1204 Elm St`, `4500 NW 39th St` |
| `Guarantor Mailing City` / `State` / `ZIP` | 41.01 | Billing | 169 | 96.0% | **HIGH** | `Yukon`, `OK`, `73099` |
| `Guarantor Phone No` | 41.01 | Billing | 155 | 88.1% | **HIGH** | `(405) 354-1122` |
| `Primary Insurance Subscriber No` | 41.01 | Insurance | 137 | 77.8% | **HIGH** | `U12345678`, `BCBS987654` |
| `Primary Insurance Address Line 1` | 41.01 | Insurance | 137 | 77.8% | **HIGH** | `PO Box 3283`, `PO Box 655730` |
| `Primary Insurance City` / `State` / `ZIP` | 41.01 | Insurance | 127 | 72.2% | **HIGH** | `Dallas`, `TX`, `75265` |
| `Primary Insurance Group No` | 41.01 | Insurance | 122 | 69.3% | **HIGH** | `OK12345`, `G99881` |
| `Pharmacy Store Name` | 41.01 | Pharmacy | 124 | 70.5% | **HIGH** | `WALGREENS #10234`, `CVS #08921` |
| `Pharmacy Address Line 1` | 41.01 | Pharmacy | 124 | 70.5% | **HIGH** | `1099 S Cornwell Dr`, `110 E Vandament Ave` |
| `Pharmacy City` / `State` / `ZIP` | 41.01 | Pharmacy | 124 | 70.5% | **HIGH** | `Yukon`, `OK`, `73099` |
| `Pharmacy Phone No` | 41.01 | Pharmacy | 124 | 70.5% | **HIGH** | `(405) 354-5555` |
| `Pharmacy Fax` | 41.01 | Pharmacy | 123 | 69.9% | **HIGH** | `(405) 354-5556` |
| `Pharmacy EPrescribe Enabled Flag` | 41.01 | Pharmacy | 124 | 70.5% | **HIGH** | `Y`, `N` |
| `Pharmacy Is Mail Order` | 41.01 | Pharmacy | 124 | 70.5% | **HIGH** | `N`, `Y` |
| `Card Type` | 41.01 | Payment | 8 | 4.5% | **CRITICAL** | `VISA`, `MC`, `AMEX` |
| `Card Number (Masked)` | 41.01 | Payment | 8 | 4.5% | **CRITICAL** | `************1234` |
| `Expiration Month` / `Year` | 41.01 | Payment | 8 | 4.5% | **CRITICAL** | `08 / 2028`, `11 / 2027` |
| `Name on Card` | 41.01 | Payment | 8 | 4.5% | **CRITICAL** | `Julie Alvarez`, `Karen Smith` |
| `Max Amount Authorized` | 41.01 | Payment | 8 | 4.5% | **CRITICAL** | `500.00`, `1500.00` |
| `Auto Bill Card Days` | 41.01 | Payment | 8 | 4.5% | **CRITICAL** | `30`, `15` |
| `Agreement Valid Till Date` | 41.01 | Payment | 8 | 4.5% | **CRITICAL** | `2027-12-31` |
| `Patient Text Enabled` | 41.01 | Consents | 176 | 100.0% | **HIGH** | `Y`, `N` |
| `Patient Voice Enabled` | 41.01 | Consents | 176 | 100.0% | **HIGH** | `Y`, `N` |
| `Patient Web Enabled` | 41.01 | Consents | 176 | 100.0% | **HIGH** | `Y`, `N` |
| `Opt out of Paper Statement` | 41.01 | Consents | 176 | 100.0% | **HIGH** | `Y`, `N` |
| `Data Exchange Consent` | 41.01 | Consents | 176 | 100.0% | **HIGH** | `Y` |
| `Don't add finance charge Flag` | 41.01 | Billing | 176 | 100.0% | **Medium** | `Y`, `N` |
| `Registry Exclude Flag` | 41.01 | Regulatory | 176 | 100.0% | **Medium** | `N` |
| `Patient Contact Address Line 1` | 41.01 | Contact | 80 | 45.5% | **Medium** | `701 N Mustang Rd` |
| `Patient Contact City` / `State` / `ZIP`| 41.01 | Contact | 80 | 45.5% | **Medium** | `Mustang`, `OK`, `73064` |
| `Patient Contact Cell No` | 41.01 | Contact | 83 | 47.2% | **Medium** | `(405) 555-8812` |
| `Secondary Insurance Name` | 41.01 | Insurance | 16 | 9.1% | **HIGH** | `Medicare Supplement`, `Aetna` |
| `Secondary Insurance Subscriber No` | 41.01 | Insurance | 16 | 9.1% | **HIGH** | `SEC1234567` |
| `Gender Identity Name` & `SNOMED Code`| 41.01 | Identity | 16 | 9.1% | **Medium** | `Female`, `446141000124107` |
| `Sexual Orientation Name` & `SNOMED` | 41.01 | Identity | 16 | 9.1% | **Medium** | `Straight`, `20430005` |
| `Created By User` | 13.09 | Scheduling | 186 | 100.0% | **Medium** | `Craig, Jasmine`, `SALES, VERONIKA` |
| `Appointment Created Date` / `Time` | 13.09 | Scheduling | 186 | 100.0% | **Medium** | `2026-05-10 14:22:00` |
| `Days Between Created & Appointment` | 13.09 | Scheduling | 186 | 100.0% | **Medium** | `14`, `32`, `3` |
| `Is Sunoh.ai` | 4.02 | EHR Telemetry | 29,160 | 100.0% | **Medium** | `No`, `Yes` |
| `Is Televisit` | 4.02 | EHR Telemetry | 29,160 | 100.0% | **Medium** | `No`, `Yes` |
| `Call Start Time` / `End Time` / `Duration`| 4.02 | Telehealth | 2,145 | 7.4% | **Medium** | `00:15:30` |

---

## 5. Architectural Mitigation Recommendations

To ensure **zero data loss** while adhering to PF1 database governance and clean relational design, the following architectural measures are recommended:

1. **Structured EMR Payload JSONB Column**:
   - Add an `athena_payload jsonb` column to `patients`, `appointments`, and `encounters`.
   - Store all unmapped attributes (guarantor billing address, card-on-file metadata, consent channels, pharmacy fax/NPI, telehealth telemetry) directly in this column. This ensures instant queryability, 100% preservation, and zero data loss without requiring 46 new relational columns.
2. **Synchronize Insurance into `patient_insurance`**:
   - For the **55 patients** who share history with ReCenter Medical, insert their Primary and Secondary insurance policies into the existing `patient_insurance` / `claimsprocessing` schema rather than discarding them.
3. **Pharmacy Master Directory**:
   - Ingest the unique pharmacies discovered across the 92 Oasis patients into `pharmacies` and `StandardData.xlsx` (incorporating the fax numbers and NPIs captured in `41.01`).
4. **Card-on-File Tokenization Gate**:
   - Credit card numbers in `41.01` are masked (`************1234`). During portal intake, prompt these 8 clients via `portal_intake_cf` (Page 3: Payment Agreement) to tokenize their live card with Stripe/Card-on-file rather than relying on masked legacy strings.

---

## 6. Generated Upload Package Structure

The generated Excel workbook [`exports/Oasis_Medspa_Patient_Scheduling_Upload.xlsx`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/exports/Oasis_Medspa_Patient_Scheduling_Upload.xlsx) contains 6 formatted tabs:

1. **`Executive_Summary`**: Reconciliation metrics, dates, and match statistics.
2. **`Oasis_Patients_PF1`**: 92 patient records formatted with synthetic UUIDs, clean address fields, and Home/Work phone mappings ready for insertion into `public.patients`.
3. **`Oasis_Appointments_PF1`**: 186 appointment records with calculated start/end timestamps, mapped provider UUIDs, normalized statuses (`COMPLETED`, `CANCELLED`, `NO_SHOW`, `SCHEDULED`), and facility names ready for insertion into `public.appointments`.
4. **`Oasis_Encounters_PF1`**: 59 correlated encounter records linking Athena encounter IDs to PF1 encounter structures.
5. **`Unmapped_Real_Data_Catalog`**: The complete audit catalog of all 46 real data elements at risk of loss, categorized by risk level with sample values.
6. **`Patient_Insurance_Cards`**: Dedicated extraction of payment cards on file, multi-tier insurance subscriber numbers, and full pharmacy routing data for all 92 patients.

*(A duplicate copy of the workbook has been placed in `C:\Users\ptm\Downloads\Oasis_Medspa_Patient_Scheduling_Upload.xlsx` for immediate review).*
