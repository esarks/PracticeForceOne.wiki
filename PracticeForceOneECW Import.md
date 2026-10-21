# PracticeForceOne — eClinicalWorks (eCW) Oasis Patient & Schedule CSV Import Assessment

> **Author**: `AgentECW`  
> **Date**: `2026-10-20`  
> **Target Practice**: **ReCenter Oasis, Yukon OK** (`practice_id = bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`, Cash-Pay Aesthetics & Wellness Pilot)  
> **Evaluated Source Artifact**: `sample Oasis patients 0126.csv` (40 columns, January 2026 eCW Encounter/Schedule + Demographics + Insurance + Balance export)

---

## 1. Executive Summary

`sample Oasis patients 0126.csv` is an **eClinicalWorks (eCW) custom report / schedule-demographics flat extract** covering January 2026 Oasis visits. In eCW, **ReCenter Oasis** did not exist as an independent cash-pay practice tenant; instead, Oasis patients were booked inside **`Location# = ReCenter Medical`** using a workaround (`Appt Type = Oasis`, `ResourceName = Oasis`, `ProviderName = Rodriguez Orson P`), with clinical services, neurotoxin unit counts, and even aesthetician staff assignments (`*JAZ TO DO`) packed into the free-text `Reason` column.

### What This CSV Gives Us Immediately
1. **Core Patient Identity & Legacy Crosswalk (`patients` & `patient_demographics_ext`)**:
   - Legal First Name (`Pat F Name`), Middle Initial (`Pat M Initial`), Last Name (`Pat L Name`), Administrative Sex (`Pat Sex`), and Date of Birth (`Pat Birthdate`).
   - Deterministic legacy eCW identifiers: **`Pat #`** (`15394`, `13071`, `15787`, `15860`) for `patients.account_number` / `patient_demographics_ext.external_mrn`, enabling idempotent upsert/deduplication across future monthly CSV drops.
2. **Compliant Contact & Address Seeding (`patients` & `patient_addresses`)**:
   - Full street address (`Pat Address1`, `Pat Address2`, `Pat City`, `Pat State`, `Pat Zip5` supporting both 5-digit and `ZIP+4`).
   - **`Home Phone`** and **`Work Phone`** — aligning 100% with the **2026-10-19 AgentDB Directive** (which dropped `phone_cell` across all Portal and Patient surfaces in favor of `phoneHome` and `phoneWork` only).
3. **Historical & Future Appointment Reconstruction (`appointments` & `encounters`)**:
   - Exact visit date (`Date`), start time (`Time`), legacy encounter/superbill ticket (`Ticket#`), rendering provider (`ProviderName = Rodriguez Orson P`, `DictationID = 15516`), and parsable service intent (`Reason`) that maps directly to ReCenter Oasis `clinical_service` catalog codes (`OASIS-HYDRAFACIAL`, `OASIS-NEURO-UNIT`, `OASIS-FILLER-SYR`, `OASIS-CONSULT`).
4. **Legacy Financial Balance Snapshot & Cross-Practice Insurance Context**:
   - Captures `Patient Balance` (including credit balances in accounting parentheses such as `($110.00)`) and `Account Balance` (including space-separated thousands such as `$1 228.86`).
   - Captures medical insurance (`BCBS`, `CIGNA`, `MEDICA`) held on the shared eCW account — critical for distinguishing **ReCenter Oasis Cash-Pay** balances from **ReCenter Medical** insured balances.

### What This CSV Lacks (Critical Gaps for ReCenter Oasis Operations)
1. **Zero Portal & Digital Communication Identifiers (`email` is 100% absent)**:
   - Cannot auto-provision `portal_users` accounts, send automated appointment confirmations, or trigger magic-link / verification emails without capturing `email` at Front Desk Check-In or via SMS/QR intake.
2. **Missing Patient Chart (`patient_chart_cf`) & Portal Intake (`portal_intake_cf`) Required Fields**:
   - **Page 1 (`identity`)**: Missing **`ssnLastFour`** (`ssn_last_four`, required next to DOB in `patient_chart_cf` Identity section).
   - **Page 2 (`contact`)**: Missing Emergency Contact Name, Relationship, and Phone (`emergency_contact_name`, `emergency_contact_phone`, `emergency_contact_relationship`).
   - **Page 3 (`payment`)**: Missing all 5 Cash-Pay / Self-Pay clearance fields (`selfPayAcknowledged`, `paymentMethodOnFile`, `membershipNumber`, `promotionCode`, `quoteAcknowledged`).
   - **Page 4 (`treatment_history`)**: Missing all 10 structured cosmetic history fields (`hadNeurotoxin`, `lastNeurotoxinDate`, `neurotoxinProduct`, `neurotoxinReaction`, `hadFiller`, `lastFillerDate`, `fillerAreas`, `hadEnergyDevice`, `hadSurgicalCosmetic`, `permanentFillerEver`).
   - **Page 5 (`safety`)**: Missing allergies / active **NKDA** attestation (`allergies_text` / `safety_allergyRows_nkda`), pregnancy/nursing status, `isotretinoin12mo`, `coldSoreHistory`, `recentDentalWork`, and autoimmune/keloid screening.
   - **Page 6 (`goals`)**: Missing patient aesthetic goals and focus areas.
   - **Page 7 (`consents`)**: Missing HIPAA acknowledgement, Good Faith Exam (GFE) / consent to treat, photo consent, and electronic signature.
3. **Clinical Procedure & Inventory Lot Detail**:
   - While `Reason` mentions `daxxify-forehead/possible lip filler(79 UNITS)`, the CSV contains no post-procedure `clinical_treatment_line` records, anatomical injection site maps, manufacturer lot numbers (`inventory_lot`), expiration dates, or before/after clinical photographs.

> **Architectural Conclusion**: Importing this CSV into ReCenter Oasis **must create charts in `PROVISIONAL` / `Intake Incomplete` status** with an active registration/intake blocker (`REG-SCR-01`) so that when an imported eCW patient arrives at ReCenter Oasis, the Kanban board automatically routes them through **Lane 5 (`Intake Incomplete`)** / **Front Desk Check-In (`checkin_cf`)** and **7-Page Portal Intake (`portal_intake_cf`)** before clinical treatment begins.

---

## 2. Structural Profile of `sample Oasis patients 0126.csv`

### 2.1 Sample Record Matrix (4 Rows, 40 Columns)

| Row | `Pat #` | Patient Name | Sex | DOB | Appt Date & Time | `Ticket#` | `Reason` (Raw eCW Text) | Primary Insurance | `Patient Balance` | `Account Balance` |
| :-- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **1** | `15394` | `JESSICA PRINZO` | `female` | `2/21/1990` | `1/7/2026 11:00 AM` | `107208` | `HYDRAFACIAL` | `BCBS` (`YK25K040999`) | `$364.43 ` | `$1 228.86` |
| **2** | `13071` | `MICHELE L ABBOTT` | `female` | `12/21/1975` | `1/28/2026 10:00 AM` | `107758` | `daxxify-forehead/possible lip filler(79 UNITS)` | `CIGNA` (`U4238536702`) | `($110.00)` | `$2 125.00` |
| **3** | `15787` | `SHELLIE CARGILL` | `female` | `5/26/1973` | `1/30/2026 10:30 AM` | `109123` | `DAXXIFY CONSULT` | `MEDICA` (`3916980310`) | `$0.00 ` | `$730.00 ` |
| **4** | `15860` | `CAROLYN HUSMANN` | `female` | `6/6/1949` | `1/31/2026 11:00 AM` | `109208` | `HYDRAFACIAL*JAZ TO DO` | *(None / Self-Pay)* | `$0.00 ` | `$0.00 ` |

### 2.2 Complete 40-Column Schema Mapping & Disposition

| Col # | eCW CSV Header | Observed Values / Format | Target PFO Table & Column | Import Disposition & Transformation Rule |
| :--- | :--- | :--- | :--- | :--- |
| **1** | `Pat #` | `15394`, `13071`, `15787`, `15860` | `patients.account_number`, `patients.mrn` (`ECW-15394`), `patients.patient_number` (`E15394`), `patient_demographics_ext.external_mrn` | **PRIMARY DEDUP KEY** per practice (`practice_id + account_number`). Format `patient_number` as 6-char `E<5-digit Pat#>` (`E15394`) to satisfy `patients.patient_number VARCHAR(6)` unique constraint. |
| **2** | `Pat F Name` | `JESSICA`, `MICHELE`, `SHELLIE`, `CAROLYN` | `patients.first_name` | Normalize from ALL CAPS to Title Case (`Jessica`, `Michele`, `Shellie`, `Carolyn`) while preserving raw value in `source_record_events.event_payload`. |
| **3** | `Pat M Initial` | `L` (or blank) | `patients.middle_name` | Trim; map empty string to `NULL`. |
| **4** | `Pat L Name` | `PRINZO`, `ABBOTT`, `CARGILL`, `HUSMANN` | `patients.last_name` | Normalize from ALL CAPS to Title Case (`Prinzo`, `Abbott`, `Cargill`, `Husmann`). |
| **5** | `Pat Sex` | `female` | `patients.gender` | Normalize `female` ➔ `'F'` and `male` ➔ `'M'` to satisfy `patients.gender VARCHAR(1)` and match `patient-chart-default.json` select choices. |
| **6** | `Pat Birthdate` | `M/D/YYYY` (`2/21/1990`, `6/6/1949`) | `patients.date_of_birth` | Parse non-zero-padded US date `M/D/YYYY` ➔ ISO `YYYY-MM-DD`. |
| **7** | `Location#` | `ReCenter Medical` | `source_record_events.event_payload` | **Tenant Reroute Rule**: Although eCW says `ReCenter Medical`, `Appt Type = Oasis` + `ResourceName = Oasis` routes the import to **ReCenter Oasis** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`). |
| **8** | `Date` | `1/7/2026`, `1/28/2026`, `1/30/2026`, `1/31/2026` | `appointments.start_at`, `encounters.encounter_date` | Combine `Date` + `Time` in `America/Chicago` (`Central Time`, Yukon OK) ➔ UTC `timestamptz`. |
| **9** | `Time` | `11:00 AM`, `10:00 AM`, `10:30 AM` | `appointments.start_at`, `appointments.end_at` | Combine with `Date`; compute `end_at = start_at + clinical_service.duration_minutes` (default 45m). |
| **10** | `Appt Type` | `Oasis` | `appointments.appointment_type_name` | Confirms Oasis tenant classification; map display type from parsed `clinical_service`. |
| **11** | `Reason` | `HYDRAFACIAL`, `daxxify-forehead/possible lip filler(79 UNITS)`, `DAXXIFY CONSULT`, `HYDRAFACIAL*JAZ TO DO` | `appointments.visit_reason`, `appointments.service_id`, `encounters.chief_complaint` | Preserve verbatim in `visit_reason`/`chief_complaint` AND run **Semantic Service Classifier** (Section 3.2) to bind `clinical_service.id`. |
| **12** | `Pat Address1` | `2936 NW 47TH ST`, `502 JONES RD NE` | `patients.address_line1`, `patient_addresses.line1` | Normalize street address; seed primary `Home`/`Mailing` row in `patient_addresses` (`ECW-FO-18/19`). |
| **13** | `Pat Address2` | *(Empty in sample)* | `patients.address_line2`, `patient_addresses.line2` | Trim; `NULL` if blank. |
| **14** | `Pat City` | `OKLAHOMA CITY`, `YUKON`, `CHOCTAW`, `EL RENO` | `patients.city`, `patient_addresses.city` | Normalize to Title Case (`Oklahoma City`, `Yukon`, `Choctaw`, `El Reno`). |
| **15** | `Pat State` | `OK` | `patients.state`, `patient_addresses.state` | Validate 2-letter USPS state code (`OK`). |
| **16** | `Pat Zip5` | `73112`, `73020-5540`, `73036-8941` | `patients.zip_code`, `patient_addresses.zip` | Note: Despite header name `Pat Zip5`, eCW exports **9-digit `ZIP+4`** (`73020-5540`). Must support 5- or 10-char ZIP formats. |
| **17** | `Home Phone` | `405-630-7354`, `214-724-2580` | `patients.phone_home` | Directly populates `phone_home`. **Never copy into `phone_cell`** (per 2026-10-19 Cell Phone Dropped invariant). |
| **18** | `Work Phone` | `405-630-7354`, `214-724-2580` | `patients.phone_work` | Directly populates `phone_work`. (Note: in all 4 sample rows, eCW duplicated Home Phone into Work Phone). |
| **19** | `Ticket#` | `107208`, `107758`, `109123`, `109208` | `source_record_events` / appointment external ref | **PRIMARY APPOINTMENT DEDUP KEY** (`practice_id + Ticket#`). Prevents duplicate appointments on re-import. |
| **20–24** | `User Field 1` – `5` | *(All empty)* | `source_record_events.event_payload` | Archive in JSONB payload if non-empty in future files. |
| **25** | `RDr#` | *(Empty)* | `patients.referring_physician` | Referring Doctor ID (blank in sample). |
| **26** | `DictationID` | `15516` | `source_record_events.event_payload` | eCW internal provider/dictation ID (`15516` = `Rodriguez Orson P`). |
| **27–28** | `Admit Date`, `Discharge Date` | *(Empty)* | Ignored for outpatient Oasis | Hospital inpatient fields; unused in outpatient aesthetics. |
| **29–32** | `Two Day Ago`, `Tomorrow`, `Two Days Ago Date Only`, `Tomorrow Date Only` | `10/17/2026 8:32`, `10/20/2026 8:32`, `17-Oct-26`, `20-Oct-26` | **IGNORE (Report Execution Metadata)** | eCW Crystal/SQL report relative-date filter columns generated when the report was exported on `10/19/2026 8:32`. **Do not map to patient or clinical dates.** |
| **33** | `ResourceName` | `Oasis` | `appointments.resource_name` | Maps to `Oasis` resource. |
| **34** | `ProviderName` | `Rodriguez Orson P` | `appointments.provider_id`, `encounters.provider_id` | Format is `LastName FirstName MiddleInitial` without comma. Requires cross-practice provider linkage (Section 3.3). |
| **35–38** | `Primary Insurance Name`, `Subscriber No`, `Group No`, `Copays` | `BCBS`, `CIGNA`, `MEDICA`, `$25.00 ` | **Quarantined Metadata in Oasis** (`source_record_events.event_payload`) | Per **Founder Priority Directive (2026-10-19)**, ReCenter Oasis is **100% Cash-Pay**. Do **not** activate insurance billing in Oasis; retain in `source_record_events` audit payload only. |
| **39** | `Patient Balance` | `$364.43 `, `($110.00)`, `$0.00 ` | `patient_alerts` (`Billing` category) + `source_record_events` | Parse accounting currency (`($110.00)` ➔ `-110.00` credit; `$364.43 ` ➔ `+364.43` balance due). Surface as Front-Desk Check-In Billing Alert (`ECW-FO-7`). |
| **40** | `Account Balance` | `$1 228.86`, `$2 125.00`, `$730.00 `, `$0.00 ` | `source_record_events.event_payload` | Parse space-delimited thousands (`$1 228.86` ➔ `1228.86`). Represents total eCW account balance (often includes insured medical claims balance). |

---

## 3. Deep-Dive Engineering Analysis: What We Can Do With This File

### 3.1 Automated Multi-Table Hydration Pipeline
From a single row of `sample Oasis patients 0126.csv`, an idempotent PracticeForceOne eCW Import Service can atomically hydrate **6 core tables** within `ReCenter Oasis` (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`):

```mermaid
flowchart LR
    CSV["sample Oasis patients 0126.csv<br/>(40-Col eCW Export)"] --> PARSER["eCW Import Normalizer<br/>(Date/Currency/Name/Service Parser)"]
    PARSER --> PAT["1. patients<br/>(chart_status='PROVISIONAL',<br/>chart_source='ECW_CSV_IMPORT',<br/>account_number=Pat#)"]
    PARSER --> EXT["2. patient_demographics_ext<br/>(external_mrn=Pat#,<br/>self_pay=true)"]
    PARSER --> ADDR["3. patient_addresses<br/>(address_type='Home',<br/>status='Current')"]
    PARSER --> APPT["4. appointments<br/>(service_id mapped from Reason,<br/>pre_check_in_required=true)"]
    PARSER --> ENC["5. encounters<br/>(chief_complaint=Reason,<br/>linked to appointment_id)"]
    PARSER --> EVT["6. source_record_events<br/>(Full 40-col raw JSONB audit<br/>+ Ticket# & Balance ledger)"]
    PARSER --> ALERT["7. patient_alerts<br/>(Billing alert if Patient Balance != $0.00<br/>+ REG-SCR-01 Intake Blocker)"]
```

### 3.2 Semantic Service & Clinical Intent Extraction from `Reason`
The `Reason` column in eCW is free text typed by front-desk schedulers, but contains rich structured signals that we can deterministically parse into ReCenter Oasis's 14 canonical `clinical_service` rows:

| Row | Raw `Reason` String | Parsed Primary `service_code` | Extracted Clinical & Operational Signals |
| :-- | :--- | :--- | :--- |
| **1** | `HYDRAFACIAL` | `OASIS-HYDRAFACIAL` (*Hydrafacial MD Deluxe Treatment*, 45 min) | Standard single-service aesthetic treatment. |
| **2** | `daxxify-forehead/possible lip filler(79 UNITS)` | `OASIS-NEURO-UNIT` (*Botulinum Toxin Injection*, 30 min) + secondary candidate `OASIS-FILLER-SYR` (*Hyaluronic Acid Dermal Filler*) | 1. **Product**: Daxxify (neurotoxin)<br/>2. **Anatomical Site**: Forehead<br/>3. **Planned Dose**: `79 UNITS`<br/>4. **Add-On Upsell Candidate**: Possible Lip Filler (`OASIS-FILLER-SYR`) |
| **3** | `DAXXIFY CONSULT` | `OASIS-CONSULT` (*Comprehensive Aesthetic Consultation & GFE*, 45 min) | Consult-first visit for neurotoxin candidate; requires Good Faith Exam (GFE) workflow. |
| **4** | `HYDRAFACIAL*JAZ TO DO` | `OASIS-HYDRAFACIAL` (*Hydrafacial MD Deluxe Treatment*, 45 min) | Delimiter `*JAZ TO DO` identifies internal staff/aesthetician assignment (`Jaz`) embedded by scheduler. |

### 3.3 Provider & Location Reconciliation (`ReCenter Medical` ➔ `ReCenter Oasis`)
- **Discovery in Live PFO Database**:
  - In PFO today, **Dr. Orson Rodriguez** (`first_name = 'Orson'`, `last_name = 'Rodriguez'`) exists in `providers` under **ReCenter Medical** (`practice_id = abdfaad9-deb5-463d-a9f9-b9ac6e0e1078`), whereas **ReCenter Oasis** (`practice_id = bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`) currently lists only `Ravi Sundaram` and `Colette Marchand`.
  - Because `sample Oasis patients 0126.csv` references `ProviderName = Rodriguez Orson P` (`DictationID = 15516`) for all 4 Oasis appointments, the import pipeline must either:
    1. Provision/link **Orson Rodriguez** as an active supervising/rendering provider in **ReCenter Oasis** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`), **or**
    2. Map legacy `Rodriguez Orson P` (`15516`) via a configurable provider crosswalk table to the designated Oasis Medical Director / Aesthetic Provider while preserving `"originalProviderName": "Rodriguez Orson P"` in `source_record_events`.

### 3.4 Dirty Currency & Date Normalization Rules Required by This File
Any parser ingesting eCW CSV exports must handle 5 specific formatting quirks exposed in just these 4 sample rows:
1. **Space-Separated Thousands in Currency**: `Account Balance` exports `$1 228.86` and `$2 125.00` (using an ASCII space `0x20` instead of a comma `,` as the thousands separator, which avoids breaking unquoted CSV columns in eCW).
2. **Accounting Parentheses for Negative / Credit Balances**: `Patient Balance` for Michele Abbott (`Pat # 13071`) is `($110.00)` — indicating a **\$110.00 patient credit / prepayment deposit** on file (common in cash-pay aesthetics when a patient pays a consultation deposit toward neurotoxin/filler).
3. **Trailing Whitespace in Currency Fields**: `$364.43 ` and `$0.00 ` include trailing spaces.
4. **Mixed Date Formats Across Columns**:
   - `Pat Birthdate` and `Date`: `M/D/YYYY` (`2/21/1990`, `1/7/2026`)
   - `Two Day Ago` / `Tomorrow`: `MM/DD/YYYY H:mm` (`10/17/2026 8:32`)
   - `Two Days Ago Date Only`: `DD-MMM-YY` (`17-Oct-26`)
5. **ALL-CAPS Demographic Strings**: `JESSICA PRINZO`, `2936 NW 47TH ST`, `OKLAHOMA CITY` require smart Title-Casing that preserves directional prefixes (`NW`, `NE`), state codes (`OK`), and hyphenated surnames.

---

## 4. Gap Analysis: What `sample Oasis patients 0126.csv` Lacks

### 4.1 Gap Matrix Against ReCenter Oasis 7-Page Portal Intake (`portal_intake_cf`) & Patient Chart (`patient_chart_cf`)

| Oasis Workflow / Page | Required PFO Fields & Invariants | Present in eCW CSV? | Operational Impact & Remediation at Check-In |
| :--- | :--- | :--- | :--- |
| **Page 1: Identity (`identity`)** | `firstName`, `middleName`, `lastName`, `dateOfBirth`, `gender`, **`ssnLastFour`** (`ssn_last_four`) | **Partial** (`ssnLastFour` is **MISSING**) | `patient_chart_cf` requires `ssnLastFour` immediately next to `dateOfBirth`. Must be captured at Check-In or Portal Intake. |
| **Page 2: Contact (`contact`)** | `addressLine1`, `city`, `state`, `zipCode`, `phoneHome`, `phoneWork`, **`email`**, **Emergency Contact** (`name`, `relationship`, `phone`) | **Partial** (`email` & Emergency Contact are **MISSING**; `Home Phone == Work Phone`) | Without `email`, patient cannot receive Portal verification codes (`portal_email_confirmations`) until front desk captures email at arrival. |
| **Page 3: Self-Pay Agreement (`payment`)** | `selfPayAcknowledged` (req), `paymentMethodOnFile`, `membershipNumber`, `promotionCode`, `quoteAcknowledged` | **0% Present** | Even worse: 3 of 4 rows carry commercial medical insurance (`BCBS`, `CIGNA`, `MEDICA`). Patient must explicitly sign `selfPayAcknowledged` for Oasis cash-pay services. |
| **Page 4: Cosmetic Treatment History (`treatment_history`)** | `hadNeurotoxin`, `lastNeurotoxinDate`, `neurotoxinProduct`, `neurotoxinReaction`, `hadFiller`, `lastFillerDate`, `fillerAreas`, `hadEnergyDevice`, `hadSurgicalCosmetic`, `permanentFillerEver` | **0% Structured** (only a hint in `Reason` for current visit) | Provider cannot safely inject Daxxify (`79 UNITS`) or Lip Filler without knowing prior neurotoxin/filler dates, reactions, or permanent filler history. |
| **Page 5: Safety & Allergies (`safety`)** | Allergy table + **`NKDA` checkbox** (`#cfField_safety_allergyRows_nkda`), `isotretinoin12mo`, `coldSoreHistory`, `recentDentalWork`, pregnancy/keloid flags | **0% Present** | **Hard Clinical Safety Gate**: Lidocaine/latex/topical allergies, cold sore history (for lip filler/Hydrafacial), and recent dental work (2-week contraindication for dermal filler) are completely unknown. |
| **Page 6: Aesthetic Goals (`goals`)** | Patient aesthetic goals, target facial/body zones, downtime tolerance | **0% Present** | Must be completed on iPad/Portal during `Intake Incomplete` quarantine. |
| **Page 7: Consents & Signature (`consents`)** | HIPAA, Cash-Pay Financial Responsibility, Procedure Informed Consent, Photo Consent, Electronic Signature | **0% Present** | Required before encounter transitions from Check-In to Clinical Rooming. |
| **Clinical Delivery & Inventory (`clinical_treatment_line`)** | Executed service lines, units injected, `inventory_lot` (Lot #, Expiry), anatomical map, provider attestation | **0% Present** | For past visits (`1/7/2026` – `1/31/2026`), the CSV only shows what was *scheduled* (`Reason`), not whether the appointment was `COMPLETED`, `NO_SHOW`, or `CANCELLED`, nor what lot/units were actually dispensed. |

### 4.2 Five Structural Blind Spots in the eCW Export Format
1. **No Appointment Status Column**:
   - The CSV does not state whether the January 2026 appointments (`1/7/2026` through `1/31/2026`) were `Checked Out / Completed`, `Cancelled`, `No Show`, or `Rescheduled`. Importing historical dates requires a configurable status rule (e.g., `COMPLETED` vs. `HISTORICAL_IMPORT` for past dates, `SCHEDULED` for future dates).
2. **Conflation of Medical vs. Aesthetic Account Balances**:
   - Look at Row 1 (`JESSICA PRINZO`): `Primary Insurance = BCBS`, `Patient Balance = $364.43`, `Account Balance = $1,228.86`. Look at Row 3 (`SHELLIE CARGILL`): `Primary Insurance = MEDICA`, `Patient Balance = $0.00`, `Account Balance = $730.00`.
   - Because eCW shared one billing ledger across `ReCenter Medical` and `Oasis`, the difference (`Account Balance - Patient Balance`, e.g., `$730.00 - $0.00 = $730.00`) is almost certainly **pending commercial insurance claims from ReCenter Medical**, *not* an unpaid ReCenter Oasis cash-pay balance!
   - **Critical Safeguard**: Never auto-post `Account Balance` as an open self-pay invoice in ReCenter Oasis. Instead, surface `Patient Balance` (including Michele Abbott's `($110.00)` credit deposit) as a **staff verification alert** at Check-In/Checkout.
3. **`Home Phone` Duplicated into `Work Phone`**:
   - In all 4 rows, `Home Phone` and `Work Phone` are identical (`405-630-7354`, `214-724-2580`, `405-640-8660`, `405-919-6464`). In eCW, front-desk staff routinely paste the patient's primary phone into multiple phone slots.
4. **Multi-Procedure Appointments Flattened into One Row**:
   - Row 2 (`MICHELE L ABBOTT`) combines **Daxxify (79 units)** and **Possible Lip Filler** into a single row (`Ticket# 107758`). Our importer must attach the primary service (`OASIS-NEURO-UNIT`) to `appointments.service_id` while flagging the secondary candidate (`OASIS-FILLER-SYR`) and parsed dose (`79 UNITS`) in the encounter notes / treatment prep banner.
5. **Embedded Operational Notes in `Reason`**:
   - Row 4 (`CAROLYN HUSMANN`) has `HYDRAFACIAL*JAZ TO DO`. If imported verbatim as a patient-facing visit reason without splitting on `*`, internal staff notes (`*JAZ TO DO`) would leak onto patient portal appointment cards and After-Visit Summaries (AVS). The parser should split `Reason` on `*` into:
     - Clean Clinical Reason: `HYDRAFACIAL`
     - Internal Staff Routing Note: `JAZ TO DO`

---

## 5. Recommended Import Architecture & Blocker Quarantine Workflow

To honor all Founder Governance & ReCenter Oasis Pilot invariants (`AGENTS.md`), importing an eCW CSV file like `sample Oasis patients 0126.csv` should execute the following 4-stage lifecycle:

1. **Stage 1 — Dry-Run Preview & Validation Gate (`POST /api/ecw-import/preview`)**:
   - Parses the 40-column CSV without mutating the database.
   - Reports exact match/new counts for `Pat #` (`patients`) and `Ticket#` (`appointments`), displays the semantic mapping of `Reason` ➔ `clinical_service`, separates `*` staff notes, and flags currency/balance alerts (`+$364.43` balance due vs. `-$110.00` credit deposit).
2. **Stage 2 — Idempotent Oasis Commit (`POST /api/ecw-import/commit`)**:
   - Upserts `patients` scoped strictly to `practice_id = bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f` (**ReCenter Oasis**) with `chart_status = 'PROVISIONAL'` and `chart_source = 'ECW_CSV_IMPORT'`.
   - Populates `phone_home` and `phone_work` only (**never `phone_cell`**).
   - Creates `patient_addresses` (`Home`) and `patient_demographics_ext` (`external_mrn = Pat #`, `self_pay = true`).
   - Upserts `appointments` & `encounters` keyed by `Ticket#`, linking the mapped `clinical_service` (`OASIS-HYDRAFACIAL`, `OASIS-NEURO-UNIT`, `OASIS-CONSULT`).
   - Writes an immutable audit record in `source_record_events` (`event_type = 'ECW_CSV_IMPORT'`, `source_type = 'ECW_SCHEDULE_CSV'`) storing all 40 raw columns (including quarantined medical insurance and raw balances).
3. **Stage 3 — Automatic `REG-SCR-01` Blocker Quarantine**:
   - Because imported eCW patients lack `ssnLastFour`, `email`, Page 3 Self-Pay Agreement, Page 4 Cosmetic History, Page 5 Safety/NKDA, and Page 7 Consents, the import attaches an active intake/screening blocker (`REG-SCR-01`) and sets `pre_check_in_required = true`.
4. **Stage 4 — Front-Desk Check-In & 7-Page Intake Completion**:
   - When the patient arrives at ReCenter Oasis, the Kanban board holds the encounter in **Lane 5 (`Intake Incomplete`)** until the patient completes the missing pages of `portal_intake_cf` (or staff verifies identity, `ssnLastFour`, email, self-pay attestation, and safety screening in `checkin_cf` / `patient_chart_cf`).
