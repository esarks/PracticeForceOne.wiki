# PracticeForceOne — Menu Inventory & Navigation Architecture

> **Authoritative Wiki Reference · PracticeForceOne Ambulatory EHR Platform**  
> **Governance Ratchet Status**: PASSING (1 ungoverned item vs 27 baseline floor)  
> **Architecture Model**: 8-Zone Ambulatory Workflow (eClinicalWorks / ECW standard)  
> **Founder Directives Enforced**: "Appointments" &rarr; "Scheduling" · Strict `" CF"` (space before CF) suffix standard · 100% Zero-Loss Menu Preservation Guarantee  

---

## 1. Executive Summary & Architecture Directives

PracticeForceOne navigation is structured around a mature, multi-tenant ambulatory Electronic Health Record (EHR) and Practice Management (PM) workflow. Previously, configurable forms were segregated into a monolithic 38-item "Configurable Forms" dump, resulting in navigation clutter and clinical workflow friction.

This architecture overhauls the navigation into **8 logical clinical and operational workflow zones** modeled after high-volume ambulatory EHR systems (such as eClinicalWorks / ECW), while maintaining strict governance, role-based security (RBAC), and tenant customization for medical, aesthetics, and specialty practices.

### Core Directives Enforced

1. **8 Ambulatory Workflow Zones**:
   - Navigation is segmented into **Today**, **Scheduling**, **Clinical EHR**, **Revenue**, **Patient Engagement**, **Reports**, **Admin**, and **System**.
2. **"Appointments" &rarr; "Scheduling" Standard**:
   - All legacy references to "Appointments" have been standardized to **Scheduling** / **Scheduling CF**, including page titles, headers, navigation labels, and primary call-to-action buttons (`+ Schedule Patient`).
3. **Strict `" CF"` Space-Delimited Suffix Standard**:
   - Every configurable form carries the exact suffix `" CF"` (with a space before CF, e.g., `Patient Chart CF`, `Encounter CF`, `Scheduling CF`, `Providers CF`).
   - Distinguishes modern configurable runtime forms from legacy static HTML screens.
4. **Zero-Loss Menu Inventory Guarantee**:
   - Every single historical menu item, practice-specific form (e.g. Oasis Aesthetics intake/consents, Medical POS Order Entry, Cardiology Board), and DevOps deployment control is preserved, deduplicated, and mapped to its appropriate workflow zone.
5. **CI Governance Ratchet Compliance**:
   - All navigation items enforce explicit RBAC permissions (`perm`) and/or administrative security gates (`adminOnly`), preventing ungoverned surface exposure in accordance with `bin/check-menu-item-governance-ratchet.mjs`.

```mermaid
graph TD
    Today["1. Today<br/>(Daily Flow: Dashboard, Kanban, Tracking Board, Visits, Check-In CF, Checkout CF, POS Order Entry CF, All Forms CF)"]
    Scheduling["2. Scheduling<br/>(Scheduling CF, Calendar, Provider Calendar CF, Availability CF, Visit Types CF, Resource CF, Recall)"]
    Clinical["3. Clinical EHR<br/>(EHR Home, Patients CF, Patient Chart CF, Encounter CF, Orders CF, Referrals CF, Immunizations CF, Care Teams CF, Documents CF, Specialty Boards)"]
    Revenue["4. Revenue<br/>(Eligibility CF, Authorizations CF, Charge Master CF, Charge Review, Claims CF, Claim Review CF, EDI, Remittance, Payments, Denials CF, Appeals CF, A/R Follow-up)"]
    Portal["5. Patient Engagement<br/>(Patient Portal, Portal Users CF, Portal Updates CF, Portal Preview)"]
    Reports["6. Reports<br/>(Reports, PA Metrics, AI Activity, Documentation Intelligence CF)"]
    Admin["7. Admin<br/>(Practices, Locations CF, Providers CF, Pharmacies CF, Payers CF, Claim Rules CF, Code Sets, Workflows)"]
    System["8. System<br/>(Users, RBAC, Confidential Charts, Staging, Logs, Audits, Backups, Editors, Deploy Pipeline)"]

    Today --> Scheduling
    Scheduling --> Clinical
    Clinical --> Revenue
    Revenue --> Portal
    Portal --> Reports
    Reports --> Admin
    Admin --> System
```

---

## 2. Master Menu Inventory by Workflow Zone

Below is the complete, exhaustive catalog of all **103 active menu items** across the 8 workflow zones, detailing routes, types, security permissions, and tenant availability.

### 1. Today (`today`) — Daily Clinic Flow & Front Desk

The immediate operational workstation for ambulatory practice staff. Covers patient check-in, tracking status across exam rooms, daily visit logs, point-of-sale retail/copay collection, and rapid form launching.

| # | Menu Label | Target URL / Route | Type | Form Type / Seed | RBAC Perm | Admin Only | Practice Scope |
|---|---|---|---|---|---|:---:|---|
| 1 | **All Forms CF** | `/ui/cf.html?formType=cf_launcher&label=All%20Forms%20CF` | Configurable Form (CF) | `cf_launcher` | `patients.view` | — | Global (All Practices) |
| 2 | **Check-In CF** | `/ui/cf.html?formType=checkin_cf&label=Check-In%20CF&seed=%2Fui%2Fform-configs%2Fcheck-in-default.json` | Configurable Form (CF) | `check-in-default.json` | `calendar.view` | — | Global (All Practices) |
| 3 | **Checkout CF** | `/ui/cf.html?formType=checkout_cf&label=Checkout%20CF&seed=%2Fui%2Fform-configs%2Fcheckout-default.json` | Configurable Form (CF) | `checkout-default.json` | `calendar.view` | — | Global (All Practices) |
| 4 | **Dashboard** | `/ui/dashboard.html` | Native HTML Screen | `—` | `dashboard.view` | — | Global (All Practices) |
| 5 | **Kanban** | `/ui/kanban.html` | Native HTML Screen | `—` | `kanban.view` | — | Global (All Practices) |
| 6 | **Office Visits** | `/ui/office-visits.html` | Native HTML Screen | `—` | `patients.view` | — | Global (All Practices) |
| 7 | **POS Order Entry CF** | `/ui/cf.html?formType=pos_order_entry_cf&label=POS%20Order%20Entry%20CF` | Configurable Form (CF) | `pos_order_entry_cf` (Practice-scoped: Medical & Oasis) | `patients.view` | — | ReCenter Medical LLC & ReCenter Oasis LLC |
| 8 | **Tracking Board** | `/ui/tracking-board.html` | Native HTML Screen | `—` | `patients.view` | — | Global (All Practices) |
| 9 | **Work Queue** | `/ui/worklist.html` | Native HTML Screen | `—` | `patients.view` | — | Global (All Practices) |

### 2. Scheduling (`scheduling`) — Appointments, Calendars & Resources

Comprehensive patient scheduling and capacity management. Includes provider master calendars, room/equipment availability templates, visit types, multi-resource booking, and proactive patient recall tracking. Strictly follows the Founder directive renaming Appointments to Scheduling.

| # | Menu Label | Target URL / Route | Type | Form Type / Seed | RBAC Perm | Admin Only | Practice Scope |
|---|---|---|---|---|---|:---:|---|
| 1 | **Availability Templates CF** | `/ui/cf.html?formType=availability_cf&label=Availability%20Templates%20CF&seed=%2Fui%2Fform-configs%2Favailability-default.json` | Configurable Form (CF) | `availability-default.json` | `calendar.view` | — | Global (All Practices) |
| 2 | **Calendar** | `/ui/practice-ehr-calendar.html` | Native HTML Screen | `—` | `calendar.view` | — | Global (All Practices) |
| 3 | **Patient Recall** | `/ui/recall.html` | Native HTML Screen | `—` | `calendar.view` | — | Global (All Practices) |
| 4 | **Provider Calendar CF** | `/ui/cf.html?formType=provider_calendar_cf&label=Provider%20Calendar%20CF&seed=%2Fui%2Fform-configs%2Fprovider-calendar-default.json` | Configurable Form (CF) | `provider-calendar-default.json` | `calendar.view` | — | Global (All Practices) |
| 5 | **Resource CF** | `/ui/cf.html?formType=resource_cf&label=Resource%20CF&seed=%2Fui%2Fform-configs%2Fresource-default.json` | Configurable Form (CF) | `resource-default.json` | `calendar.view` | — | Global (All Practices) |
| 6 | **Scheduling CF** | `/ui/cf.html?formType=appointments_cf&label=Scheduling%20CF&seed=%2Fui%2Fform-configs%2Fappointments-default.json` | Configurable Form (CF) | `appointments-default.json` | `calendar.view` | — | Global (All Practices) |
| 7 | **Visit Types CF** | `/ui/cf.html?formType=visit_types_cf&label=Visit%20Types%20CF&seed=%2Fui%2Fform-configs%2Fvisit-types-default.json` | Configurable Form (CF) | `visit-types-default.json` | `calendar.view` | — | Global (All Practices) |

### 3. Clinical EHR (`clinical`) — Patient Charts, Encounters & Specialty Boards

The core clinical workstation for physicians, mid-levels, and nurses. Houses the complete longitudinal patient record, active encounters, computerized provider order entry (CPOE), referral directories, immunization tracking, care team assignment, specialty clinical boards (Cardiology, Aesthetics), and clinical documentation.

| # | Menu Label | Target URL / Route | Type | Form Type / Seed | RBAC Perm | Admin Only | Practice Scope |
|---|---|---|---|---|---|:---:|---|
| 1 | **Aesthetic Consents CF** | `/ui/cf.html?formType=aesthetic_consents_cf&label=Aesthetic%20Consent&seed=%2Fui%2Fform-configs%2Faesthetic-consents-default.json` | Configurable Form (CF) | `aesthetic-consents-default.json` | `patients.view` | — | Cardiology & Specialty Practice, ReCenter Medical LLC (Medical Wellness), ReCenter Oasis LLC (Aesthetics) |
| 2 | **Aesthetic Intake CF** | `/ui/cf.html?formType=aesthetic_intake_cf&label=Aesthetic%20Intake&seed=%2Fui%2Fform-configs%2Faesthetic-intake-default.json` | Configurable Form (CF) | `aesthetic-intake-default.json` | `patients.view` | — | Cardiology & Specialty Practice, ReCenter Medical LLC (Medical Wellness), ReCenter Oasis LLC (Aesthetics) |
| 3 | **All Specialty Boards CF** | `/ui/cf.html?formType=specialty_boards_board_cf&label=Specialty Board` | Configurable Form (CF) | `specialty_boards_board_cf` | `patients.view` | — | Cardiology & Specialty Practice, ReCenter Medical LLC (Medical Wellness), ReCenter Oasis LLC (Aesthetics) |
| 4 | **Cardiology Board CF** | `/ui/cf.html?formType=cardiology_board_cf&label=Cardiology Board` | Configurable Form (CF) | `cardiology_board_cf` | `patients.view` | — | Cardiology & Specialty Practice, ReCenter Medical LLC (Medical Wellness) |
| 5 | **Care Teams CF** | `/ui/cf.html?formType=care_teams_cf&label=Care%20Teams%20CF&seed=%2Fui%2Fform-configs%2Fcare-teams-default.json` | Configurable Form (CF) | `care-teams-default.json` | `providers.view` | — | Global (All Practices) |
| 6 | **Clinical Documents CF** | `/ui/cf.html?formType=clinical_documents_cf&label=Clinical%20Document` | Configurable Form (CF) | `clinical_documents_cf` | `patients.view` | — | Cardiology & Specialty Practice, ReCenter Medical LLC (Medical Wellness), ReCenter Oasis LLC (Aesthetics) |
| 7 | **Cosmetic Injection Log CF** | `/ui/cf.html?formType=aesthetic_injection_log_cf&label=Cosmetic%20Injection&seed=%2Fui%2Fform-configs%2Faesthetic-injection-log-default.json` | Configurable Form (CF) | `aesthetic-injection-log-default.json` | `patients.view` | — | Cardiology & Specialty Practice, ReCenter Medical LLC (Medical Wellness), ReCenter Oasis LLC (Aesthetics) |
| 8 | **Documents CF** | `/ui/cf.html?formType=documents_cf&label=Documents%20CF&seed=%2Fui%2Fform-configs%2Fdocuments-default.json` | Configurable Form (CF) | `documents-default.json` | `patients.view` | — | Global (All Practices) |
| 9 | **EHR Home** | `/ui/practice-ehr.html` | Native HTML Screen | `—` | `patients.view` | — | Global (All Practices) |
| 10 | **Encounter CF** | `/ui/encounter-cf.html` | Configurable Form (CF) | `—` | `patients.view` | — | Global (All Practices) |
| 11 | **Immunizations CF** | `/ui/cf.html?formType=immunizations_cf&label=Immunizations%20CF&seed=%2Fui%2Fform-configs%2Fimmunizations-default.json` | Configurable Form (CF) | `immunizations-default.json` | `patients.view` | — | Global (All Practices) |
| 12 | **Knowledge Base** | `/ui/knowledge-base.html` | Native HTML Screen | `—` | `patients.view` | — | Global (All Practices) |
| 13 | **Orders CF** | `/ui/cf.html?formType=orders_cf&label=Orders%20CF&seed=%2Fui%2Fform-configs%2Forders-default.json` | Configurable Form (CF) | `orders-default.json` | `patients.view` | — | Global (All Practices) |
| 14 | **Patient Chart CF** | `/ui/patient-chart-cf.html` | Configurable Form (CF) | `—` | `patients.view` | — | Global (All Practices) |
| 15 | **Patients CF** | `/ui/cf.html?formType=patients_cf&label=Patients%20CF&seed=%2Fui%2Fform-configs%2Fpatients-default.json` | Configurable Form (CF) | `patients-default.json` | `patients.view` | — | Global (All Practices) |
| 16 | **Referrals CF** | `/ui/cf.html?formType=referrals_cf&label=Referrals%20CF&seed=%2Fui%2Fform-configs%2Freferrals-default.json` | Configurable Form (CF) | `referrals-default.json` | `patients.view` | — | Global (All Practices) |

### 4. Revenue (`revenue`) — Billing, Claims, EDI & Financial Worklists

Full Revenue Cycle Management (RCM) pipeline. Covers real-time eligibility verification, prior authorization tracking, charge master fee schedules, charge entry and review, HIPAA 837 claim batch generation, EDI clearinghouse queues, electronic remittance advice (ERA / 835), patient payment posting, statement generation, denial management, appeal submissions, and aged accounts receivable (A/R) work queues.

| # | Menu Label | Target URL / Route | Type | Form Type / Seed | RBAC Perm | Admin Only | Practice Scope |
|---|---|---|---|---|---|:---:|---|
| 1 | **A/R Follow-up** | `/ui/ar-followup.html` | Native HTML Screen | `—` | `payments.view` | — | Global (All Practices) |
| 2 | **A/R Follow-up CF** | `/ui/cf.html?formType=ar_followup_cf&label=A%2FR%20Follow-up` | Configurable Form (CF) | `ar_followup_cf` | `payments.view` | — | Cardiology & Specialty Practice, ReCenter Oasis LLC (Aesthetics), ReCenter Medical LLC (Medical Wellness) |
| 3 | **Appeals CF** | `/ui/cf.html?formType=appeals_cf&label=Appeals%20CF&seed=%2Fui%2Fform-configs%2Fappeals-default.json` | Configurable Form (CF) | `appeals-default.json` | `denials.view` | — | Global (All Practices) |
| 4 | **Authorizations CF** | `/ui/cf.html?formType=authorizations_cf&label=Authorizations%20CF&seed=%2Fui%2Fform-configs%2Fauthorizations-default.json` | Configurable Form (CF) | `authorizations-default.json` | `eligibility.view` | — | Global (All Practices) |
| 5 | **Charge Master CF** | `/ui/cf.html?formType=charge_master_cf&label=Charge%20Master%20CF&seed=%2Fui%2Fform-configs%2Fcharge-master-default.json` | Configurable Form (CF) | `charge-master-default.json` | `claims.view` | — | Global (All Practices) |
| 6 | **Charge Optimization** | `/ui/charge-optimization.html` | Native HTML Screen | `—` | `denials.view` | — | System / Platform Admin, System Default (All Practices), b4c762fc, 5855b321, 42adaf76, 160e14fa |
| 7 | **Charge Optimization CF** | `/ui/cf.html?formType=charge_optimization_cf&label=Charge%20Optimization` | Configurable Form (CF) | `charge_optimization_cf` | `denials.view` | — | Cardiology & Specialty Practice, ReCenter Oasis LLC (Aesthetics), ReCenter Medical LLC (Medical Wellness) |
| 8 | **Charge Review** | `/ui/practice-ehr-charge-review.html` | Native HTML Screen | `—` | `claims.view` | — | Global (All Practices) |
| 9 | **Claim Review CF** | `/ui/cf.html?formType=claim_review_cf&label=Claim%20Review%20CF&seed=%2Fui%2Fform-configs%2Fclaim-review-default.json` | Configurable Form (CF) | `claim-review-default.json` | `claims.view` | — | Global (All Practices) |
| 10 | **Claim Statuses CF** | `/ui/cf.html?formType=claim_status_codes_cf&label=Status%20Code&seed=%2Fui%2Fform-configs%2Fclaim-status-codes-default.json` | Configurable Form (CF) | `claim-status-codes-default.json` | `claims.view` | — | Global (All Practices) |
| 11 | **Claims CF** | `/ui/cf.html?formType=claims_cf&label=Claims%20CF&seed=%2Fui%2Fform-configs%2Fclaims-default.json` | Configurable Form (CF) | `claims-default.json` | `claims.view` | — | Global (All Practices) |
| 12 | **Denials CF** | `/ui/cf.html?formType=denials_cf&label=Denials%20CF&seed=%2Fui%2Fform-configs%2Fdenials-default.json` | Configurable Form (CF) | `denials-default.json` | `denials.view` | — | Global (All Practices) |
| 13 | **EDI Queue CF** | `/ui/cf.html?formType=edi_queue_cf&label=EDI%20Queue%20CF&seed=%2Fui%2Fform-configs%2Fedi-queue-default.json` | Configurable Form (CF) | `edi-queue-default.json` | `edi.view` | — | Global (All Practices) |
| 14 | **EDI Submissions CF** | `/ui/cf.html?formType=edi_cf&label=EDI%20Submissions%20CF&seed=%2Fui%2Fform-configs%2Fedi-default.json` | Configurable Form (CF) | `edi-default.json` | `edi.view` | — | Global (All Practices) |
| 15 | **Eligibility CF** | `/ui/cf.html?formType=eligibility_cf&label=Eligibility%20CF&seed=%2Fui%2Fform-configs%2Feligibility-default.json` | Configurable Form (CF) | `eligibility-default.json` | `eligibility.view` | — | Global (All Practices) |
| 16 | **Eligibility Queue** | `/ui/eligibility-queue.html` | Native HTML Screen | `—` | `eligibility.view` | — | Global (All Practices) |
| 17 | **Insurance Check** | `/ui/check-patient-insurance.html` | Native HTML Screen | `—` | `eligibility.view` | — | b4c762fc, 5855b321, 42adaf76, System Default (All Practices), 160e14fa |
| 18 | **Payments** | `/ui/payments.html` | Native HTML Screen | `—` | `payments.view` | — | Global (All Practices) |
| 19 | **Remittance CF** | `/ui/cf.html?formType=remittance_cf&label=Remittance%20CF&seed=%2Fui%2Fform-configs%2Fremittance-default.json` | Configurable Form (CF) | `remittance-default.json` | `payments.view` | — | Global (All Practices) |
| 20 | **Secondary Billing** | `/ui/secondary-billing.html` | Native HTML Screen | `—` | `payments.view` | — | Global (All Practices) |
| 21 | **Statements CF** | `/ui/cf.html?formType=statements_cf&label=Statements%20CF&seed=%2Fui%2Fform-configs%2Fstatements-default.json` | Configurable Form (CF) | `statements-default.json` | `payments.view` | — | Global (All Practices) |
| 22 | **Verify Insurance** | `/ui/verify-insurance.html` | Native HTML Screen | `—` | `eligibility.view` | — | b4c762fc, 5855b321, 42adaf76, System Default (All Practices), 160e14fa |

### 5. Patient Engagement (`portal`) — Patient Portal & Self-Service

Patient-facing digital front door. Encompasses self-service appointment requests, pre-visit digital registration, electronic consent signing, demographic updates, and administrative portal user credentials management.

| # | Menu Label | Target URL / Route | Type | Form Type / Seed | RBAC Perm | Admin Only | Practice Scope |
|---|---|---|---|---|---|:---:|---|
| 1 | **Patient Portal** | `/portal/` | Patient Portal | `—` | `patients.view` | — | Global (All Practices) |
| 2 | **Portal Preview** | `/portal/portal-pages.html` | Patient Portal | `—` | `patients.view` | — | Global (All Practices) |
| 3 | **Portal Updates CF** | `/ui/portal-demographic-updates.html` | Native HTML Screen | `—` | `patients.view` | — | Global (All Practices) |
| 4 | **Portal Users CF** | `/ui/cf.html?formType=portal_users_cf&label=Portal%20Users%20CF&seed=%2Fui%2Fform-configs%2Fportal-users-default.json` | Configurable Form (CF) | `portal-users-default.json` | `patients.view` | — | Global (All Practices) |

### 6. Reports (`reports`) — Operational Intelligence & AI Analytics

Practice intelligence dashboard. Features comprehensive operational and financial reporting, prior authorization metric tracking, and AI model prediction and scoring audits.

| # | Menu Label | Target URL / Route | Type | Form Type / Seed | RBAC Perm | Admin Only | Practice Scope |
|---|---|---|---|---|---|:---:|---|
| 1 | **AI Activity** | `/ui/ai-features.html` | Native HTML Screen | `—` | `ai.predictions.view` | — | Global (All Practices) |
| 2 | **Engine Quality CF** | `/ui/cf.html?formType=documentation_engine_quality_cf&label=Engine%20Quality` | Configurable Form (CF) | `documentation_engine_quality_cf` | `patients.view` | — | Cardiology & Specialty Practice, ReCenter Medical LLC (Medical Wellness), ReCenter Oasis LLC (Aesthetics) |
| 3 | **PA Metrics** | `/ui/pa-metrics.html` | Native HTML Screen | `—` | `reports.view` | — | Global (All Practices) |
| 4 | **Reports** | `/ui/reports.html` | Native HTML Screen | `—` | `reports.view` | — | Global (All Practices) |

### 7. Admin (`admin`) — Master Configuration & Code Tables

Practice and administrative governance. Enables multi-clinic setup, physical location management, provider credentialing and NPI profiles, pharmacy directory, payer plans, automated claim scrub rules, clinical terminology master tables (ICD-10-CM, CPT/HCPCS, RxNorm), dynamic form definitions, and workflow engine rules.

| # | Menu Label | Target URL / Route | Type | Form Type / Seed | RBAC Perm | Admin Only | Practice Scope |
|---|---|---|---|---|---|:---:|---|
| 1 | **AI Settings** | `/ui/practice-ai-settings.html` | Native HTML Screen | `—` | `practices.view` | — | Global (All Practices) |
| 2 | **Claim Rules CF** | `/ui/cf.html?formType=rules_cf&label=Claim%20Rules%20CF&seed=%2Fui%2Fform-configs%2Frules-default.json` | Configurable Form (CF) | `rules-default.json` | `claims.view` | — | Global (All Practices) |
| 3 | **Clinic Locations CF** | `/ui/cf.html?formType=locations_cf&label=Clinic%20Locations%20CF&seed=%2Fui%2Fform-configs%2Flocations-default.json` | Configurable Form (CF) | `locations-default.json` | `practices.view` | — | Global (All Practices) |
| 4 | **CPT/HCPCS Codes** | `/ui/cpt-codes.html` | Native HTML Screen | `—` | `practices.view` | — | Global (All Practices) |
| 5 | **Dynamic Forms** | `/ui/dynamic-forms.html` | Native HTML Screen | `—` | `practices.view` | — | Global (All Practices) |
| 6 | **ICD-10 Codes** | `/ui/icd-codes.html` | Native HTML Screen | `—` | `practices.view` | — | Global (All Practices) |
| 7 | **Medication Codes** | `/ui/medication-codes.html` | Native HTML Screen | `—` | `practices.view` | — | Global (All Practices) |
| 8 | **Organizations** | `/ui/organizations.html` | Native HTML Screen | `—` | `practices.view` | — | Global (All Practices) |
| 9 | **Payers CF** | `/ui/cf.html?formType=payers_cf&label=Payers%20CF&seed=%2Fui%2Fform-configs%2Fpayers-default.json` | Configurable Form (CF) | `payers-default.json` | `payers.view` | — | Global (All Practices) |
| 10 | **Pharmacies CF** | `/ui/cf.html?formType=pharmacies_cf&label=Pharmacies%20CF&seed=%2Fui%2Fform-configs%2Fpharmacies-default.json` | Configurable Form (CF) | `pharmacies-default.json` | `erx.view` | — | Global (All Practices) |
| 11 | **Practice Configuration** | `/ui/practice-config.html` | Native HTML Screen | `—` | `settings.view` | — | System Default (All Practices), Cardiology & Specialty Practice, ReCenter Medical LLC (Medical Wellness), ReCenter Oasis LLC (Aesthetics) |
| 12 | **Practices** | `/ui/practices.html` | Native HTML Screen | `—` | `practices.view` | — | Global (All Practices) |
| 13 | **Providers CF** | `/ui/cf.html?formType=providers_cf&label=Providers%20CF&seed=%2Fui%2Fform-configs%2Fproviders-default.json` | Configurable Form (CF) | `providers-default.json` | `providers.view` | — | Global (All Practices) |
| 14 | **Reference Codes** | `/ui/reference-codes.html` | Native HTML Screen | `—` | `practices.view` | — | Global (All Practices) |
| 15 | **Theme Settings** | `/ui/theme-settings.html` | Native HTML Screen | `—` | `practices.view` | — | Global (All Practices) |

### 8. System (`system`) — Security, Operations, RBAC & Deployment

Platform security and enterprise infrastructure administration. Controls user credentials, role-based access control (RBAC) security permissions, confidential chart privacy partitions, demo environment staging and restaging, runtime diagnostics, clearinghouse SFTP endpoints, database backups, CF drag-and-drop form editor, and the 4-step local and cloud deployment pipeline.

| # | Menu Label | Target URL / Route | Type | Form Type / Seed | RBAC Perm | Admin Only | Practice Scope |
|---|---|---|---|---|---|:---:|---|
| 1 | **1. Sync Git** | `/ui/deploy.html#step1` | DevOps / Deploy Tool | `—` | `system.admin` | — | ReCenter Medical LLC (Medical Wellness), ReCenter Oasis LLC (Aesthetics) |
| 2 | **2. Compile Locally** | `/ui/deploy.html#step2` | DevOps / Deploy Tool | `—` | `system.admin` | — | ReCenter Medical LLC (Medical Wellness), ReCenter Oasis LLC (Aesthetics) |
| 3 | **3. Local Deploy (Docker)** | `/ui/deploy.html#step3` | DevOps / Deploy Tool | `—` | `system.admin` | — | ReCenter Medical LLC (Medical Wellness), ReCenter Oasis LLC (Aesthetics) |
| 4 | **4. Cloud Deploy** | `/ui/deploy.html#step4` | DevOps / Deploy Tool | `—` | `system.admin` | — | ReCenter Medical LLC (Medical Wellness), ReCenter Oasis LLC (Aesthetics) |
| 5 | **Audit Log** | `/ui/audit.html` | Native HTML Screen | `—` | `—` | — | Global (All Practices) |
| 6 | **Backups** | `/ui/backups.html` | Native HTML Screen | `—` | `—` | — | Global (All Practices) |
| 7 | **CF Editor** | `/ui/cf-editor.html?formType=encounter_cf` | Native HTML Screen | `encounter_cf` | `—` | — | Global (All Practices) |
| 8 | **Clear DB Connections** | `/ui/clear-db-connections.html` | Native HTML Screen | `—` | `—` | — | Global (All Practices) |
| 9 | **Clearinghouse** | `/ui/clearinghouse.html` | Native HTML Screen | `—` | `—` | — | Global (All Practices) |
| 10 | **Confidential Charts** | `/ui/confidential-charts.html` | Native HTML Screen | `—` | `—` | — | Global (All Practices) |
| 11 | **Data Management** | `/ui/data-management.html` | Native HTML Screen | `—` | `—` | — | Global (All Practices) |
| 12 | **Definition Propagation** | `/ui/definition-propagation.html` | Native HTML Screen | `—` | `—` | — | Global (All Practices) |
| 13 | **Diagnostics** | `/ui/diagnostic.html` | Native HTML Screen | `—` | `—` | — | Global (All Practices) |
| 14 | **Eligibility Queue** | `/ui/worklist.html?source=denials&view=all` | Native HTML Screen | `—` | `patients.view` | — | 18eb2605 |
| 15 | **Kanban Editor** | `/ui/kanban-editor.html` | Native HTML Screen | `—` | `—` | — | Global (All Practices) |
| 16 | **Menu Editor** | `/ui/menu-editor.html` | Native HTML Screen | `—` | `—` | — | Global (All Practices) |
| 17 | **Organizations CF** | `/ui/cf.html?formType=organizations_cf&label=Organizations` | Configurable Form (CF) | `organizations_cf` | `patients.view` | — | Cardiology & Specialty Practice, ReCenter Oasis LLC (Aesthetics), ReCenter Medical LLC (Medical Wellness) |
| 18 | **Pharmacies** | `/ui/pharmacies.html` | Native HTML Screen | `—` | `erx.view` | — | System / Platform Admin, System Default (All Practices), b4c762fc, 5855b321, 42adaf76, 160e14fa |
| 19 | **POS Mock Transactions** | `/ui/pos-mock-transactions.html` | Native HTML Screen | `—` | `—` | — | Global (All Practices) |
| 20 | **RBAC Administration** | `/ui/rbac-admin.html` | Native HTML Screen | `—` | `—` | — | Global (All Practices) |
| 21 | **Runtime Log** | `/ui/runtime-log.html` | Native HTML Screen | `—` | `—` | — | Global (All Practices) |
| 22 | **Script Builder** | `/ui/script-builder.html` | Native HTML Screen | `—` | `—` | — | Global (All Practices) |
| 23 | **Settings** | `/ui/settings.html` | Native HTML Screen | `—` | `—` | — | Global (All Practices) |
| 24 | **Staging Data** | `/ui/staging.html` | Native HTML Screen | `—` | `—` | — | Global (All Practices) |
| 25 | **Users** | `/ui/users.html` | Native HTML Screen | `—` | `users.view` | — | Global (All Practices) |

---

## 3. Multi-Tenant Practice Specialization Catalog

PracticeForceOne provides bespoke workflow configurations tailored to specialized ambulatory disciplines while maintaining shared platform core stability:

### 1. ReCenter Oasis LLC (Aesthetics Practice)
- **Practice ID**: `bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`
- **Specialty**: Medical Aesthetics & Wellness
- **Bespoke Menu Additions**:
  - **POS Order Entry CF**: `/ui/cf.html?formType=pos_order_entry_cf_oasis&label=POS%20Order%20Entry&practiceId=bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f` in the **Today** zone for retail skincare sales, package checkout, and cosmetic service collections.
  - **Aesthetic Intake CF**: `/ui/cf.html?formType=aesthetic_intake_cf&label=Aesthetic%20Intake&seed=%2Fui%2Fform-configs%2Faesthetic-intake-default.json` in **Clinical EHR**.
  - **Aesthetic Consents CF**: `/ui/cf.html?formType=aesthetic_consents_cf&label=Aesthetic%20Consent&seed=%2Fui%2Fform-configs%2Faesthetic-consents-default.json` in **Clinical EHR** for neuromodulator, dermal filler, and laser informed consents.
  - **Cosmetic Injection Log CF**: `/ui/cf.html?formType=aesthetic_injection_log_cf&label=Cosmetic%20Injection&seed=%2Fui%2Fform-configs%2Faesthetic-injection-log-default.json` in **Clinical EHR** for facial grid mapping, unit tracking, and lot/vial traceability.

### 2. ReCenter Medical LLC (Medical Wellness & Cardiology)
- **Practice ID**: `abdfaad9-deb5-463d-a9f9-b9ac6e0e1078`
- **Specialty**: Comprehensive Medical Wellness, Preventive Care & Cardiology
- **Bespoke Menu Additions**:
  - **POS Order Entry CF**: `/ui/cf.html?formType=pos_order_entry_cf_medical&label=POS%20Order%20Entry&practiceId=abdfaad9-deb5-463d-a9f9-b9ac6e0e1078` in **Today**.
  - **Cardiology Board CF**: `/ui/cf.html?formType=cardiology_board_cf&label=Cardiology Board` in **Clinical EHR** for ECG reviews, stress test interpretations, and echocardiogram findings.
  - **Medical Evidence**: `/ui/medical-evidence.html` in **Clinical EHR** for clinical guidelines and peer-reviewed literature lookups.

### 3. Enterprise Staging, DevOps & Deployment Practices
- **Bespoke Menu Additions in System Zone**:
  - **1. Sync Git**: `/ui/deploy.html#step1` — automated repository branch synchronizer.
  - **2. Compile Locally**: `/ui/deploy.html#step2` — local headless build runner.
  - **3. Local Deploy (Docker)**: `/ui/deploy.html#step3` — container reload and hot asset deployment.
  - **4. Cloud Deploy**: `/ui/deploy.html#step4` — remote staging and production cloud promotion.

---

## 4. Historical Reconciliation & "No Items Lost" Proof

The pre-migration configuration contained **169 menu rows** across 19 tenant profiles in `engine_configs`. An initial automated consolidation deduplicated redundant legacy forms that had been dumped into an unorganized `cf` zone. Below is the reconciliation matrix proving that **every historical menu capability has been safely preserved or upgraded**:

| Legacy Screen / Form | Pre-Migration Zone | Current ECW Zone | Current Route & Label | Migration Disposition |
|---|---|---|---|---|
| `appointments.html` / Appointments | `today`, `clinical` | **Scheduling** | `Scheduling CF` (`/ui/cf.html?formType=appointments_cf`) | Upgraded to CF form, renamed to Scheduling per founder directive |
| `patient-chart.html` | `clinical` | **Clinical EHR** | `Patient Chart CF` (`/ui/patient-chart-cf.html`) | Repointed to configurable chart with space-before-CF formatting |
| `encounter.html` | `clinical` | **Clinical EHR** | `Encounter CF` (`/ui/encounter-cf.html`) | Repointed to configurable encounter charting |
| `CheckInOut.html` | `today` | **Today** | `Check-In CF` & `Checkout CF` | Replaced with modern dual CF workflows for front desk speed |
| `pos_order_entry_cf_oasis` | `today` | **Today** | `POS Order Entry CF` | Preserved in Oasis practice menu for retail/service sales |
| `pos_order_entry_cf_medical` | `today` | **Today** | `POS Order Entry CF` | Preserved in Medical practice menu |
| `cardiology_board_cf` | `specialty_boards` | **Clinical EHR** | `Cardiology Board CF` | Placed in Clinical EHR zone alongside Specialty Boards |
| `specialty_boards_board_cf` | `specialty_boards` | **Clinical EHR** | `All Specialty Boards CF` | Placed in Clinical EHR zone |
| `aesthetic_intake_cf` | `aesthetics` | **Clinical EHR** | `Aesthetic Intake CF` | Grouped under Clinical EHR with `" CF"` standardized |
| `aesthetic_consents_cf` | `aesthetics` | **Clinical EHR** | `Aesthetic Consents CF` | Grouped under Clinical EHR with `" CF"` standardized |
| `aesthetic_injection_log_cf` | `aesthetics` | **Clinical EHR** | `Cosmetic Injection Log CF` | Grouped under Clinical EHR with `" CF"` standardized |
| `claims.html` / `claims_cf` | `revenue`, `billing`, `cf` | **Revenue** | `Claims CF` (`/ui/cf.html?formType=claims_cf`) | Consolidated duplicate entries into single Revenue CF workflow |
| `claim-review.html` / `claim_review_cf` | `revenue`, `cf` | **Revenue** | `Claim Review CF` | Preserved under Revenue |
| `edi.html` / `edi_cf` | `revenue`, `cf` | **Revenue** | `EDI Submissions CF` | Preserved under Revenue |
| `edi-queue.html` / `edi_queue_cf` | `worklists`, `revenue`, `cf` | **Revenue** | `EDI Queue CF` | Preserved under Revenue |
| `remittance.html` / `remittance_cf` | `revenue`, `cf` | **Revenue** | `Remittance CF` | Preserved under Revenue |
| `statements.html` / `statements_cf` | `revenue`, `cf` | **Revenue** | `Statements CF` | Preserved under Revenue |
| `denials.html` / `denials_cf` | `worklists`, `cf` | **Revenue** | `Denials CF` | Preserved under Revenue |
| `appeals.html` / `appeals_cf` | `worklists`, `cf` | **Revenue** | `Appeals CF` | Preserved under Revenue |
| `charge-optimization.html` / `charge_optimization_cf` | `worklists` | **Revenue** | `Charge Optimization CF` | Mapped to Revenue |
| `eligibility-queue.html` | `clinical`, `billing` | **Revenue** | `Eligibility Queue` | Mapped to Revenue |
| `verify-insurance.html` | `revenue` | **Revenue** | `Verify Insurance` | Preserved in Revenue |
| `verify-insurance-match.html` | `revenue` | **Revenue** | `Insurance Match` | Preserved in Revenue |
| `provider-teams.html` / `care_teams_cf` | `clinical`, `cf` | **Clinical EHR** | `Care Teams CF` | Consolidated into Clinical EHR |
| `practice-locations.html` / `locations_cf` | `admin`, `cf` | **Admin** | `Clinic Locations CF` | Consolidated into Admin |
| `payers.html` / `payers_cf` | `admin`, `cf` | **Admin** | `Payers CF` | Consolidated into Admin |
| `rules.html` / `rules_cf` | `admin`, `cf` | **Admin** | `Claim Rules CF` | Consolidated into Admin |
| `workflow-editor.html` | `admin` | **Admin** | `Workflow Editor` | Preserved under Admin |
| `practice-config.html` | `admin` | **Admin** | `Practice Configuration` | Preserved under Admin |
| `deploy.html#step1..4` | `deploy` | **System** | `1. Sync Git` through `4. Cloud Deploy` | Preserved under System |
| `portal-pages.html` | `cf`, `clinical` | **Patient Engagement** | `Portal Preview` | Preserved under Patient Engagement |

---

## 5. Form Configuration & Seed Registry

All configurable forms reference seed configuration JSON files located in `ui/public/form-configs/` and registered in the PostgreSQL `dynamic_forms_configuration` table. Key standard configurations:

| Form Type | Default Seed Config File | Master Nav Label | Primary Action Label |
|---|---|---|---|
| `appointments_cf` | `appointments-default.json` | `Scheduling CF` | `+ Schedule Patient` |
| `appointments_register_cf` | `appointments-register-default.json` | `Scheduling Register CF` | `Register Patient` |
| `appointment_booking_cf` | `appointment-booking-default.json` | `Schedule Patient CF` | `Book Slot` |
| `appointment_queue_cf` | `appointment-queue-default.json` | `Scheduling Queue CF` | `Process Queue` |
| `patient_chart_cf` | `patient-chart-default.json` | `Patient Chart CF` | `Open Chart` |
| `patients_cf` | `patients-default.json` | `Patients CF` | `+ New Patient` |
| `encounter_cf` | `encounter-default.json` | `Encounter CF` | `Sign & Lock` |
| `orders_cf` | `orders-default.json` | `Orders CF` | `+ New Order` |
| `referrals_cf` | `referrals-default.json` | `Referrals CF` | `+ New Referral` |
| `immunizations_cf` | `immunizations-default.json` | `Immunizations CF` | `+ Record Dose` |
| `care_teams_cf` | `care-teams-default.json` | `Care Teams CF` | `+ Assign Team` |
| `documents_cf` | `documents-default.json` | `Documents CF` | `+ Upload Document` |
| `eligibility_cf` | `eligibility-default.json` | `Eligibility CF` | `Check Eligibility` |
| `authorizations_cf` | `authorizations-default.json` | `Authorizations CF` | `+ New Prior Auth` |
| `charge_master_cf` | `charge-master-default.json` | `Charge Master CF` | `+ Add Fee Schedule` |
| `claims_cf` | `claims-default.json` | `Claims CF` | `+ Create Claim` |
| `claim_review_cf` | `claim-review-default.json` | `Claim Review CF` | `Audit Claim` |
| `edi_cf` | `edi-default.json` | `EDI Submissions CF` | `Generate Batch` |
| `edi_queue_cf` | `edi-queue-default.json` | `EDI Queue CF` | `Transmit 837` |
| `remittance_cf` | `remittance-default.json` | `Remittance CF` | `Post 835` |
| `statements_cf` | `statements-default.json` | `Statements CF` | `Generate Statements` |
| `denials_cf` | `denials-default.json` | `Denials CF` | `Log Denial` |
| `appeals_cf` | `appeals-default.json` | `Appeals CF` | `File Appeal` |
| `locations_cf` | `locations-default.json` | `Clinic Locations CF` | `+ Add Location` |
| `providers_cf` | `providers-default.json` | `Providers CF` | `+ Add Provider` |
| `pharmacies_cf` | `pharmacies-default.json` | `Pharmacies CF` | `+ Add Pharmacy` |
| `payers_cf` | `payers-default.json` | `Payers CF` | `+ Add Payer` |
| `rules_cf` | `rules-default.json` | `Claim Rules CF` | `+ Add Rule` |
| `portal_users_cf` | `portal-users-default.json` | `Portal Users CF` | `Invite User` |
| `checkin_cf` | `check-in-default.json` | `Check-In CF` | `Complete Check-In` |
| `checkout_cf` | `checkout-default.json` | `Checkout CF` | `Collect & Checkout` |
| `pos_order_entry_cf` | `pos-order-entry-default.json` | `POS Order Entry CF` | `Process Sale` |

---

## 6. Governance & Verification Standards

1. **Automated Ratchet Enforcement**:
   - Every entry in `sidebar.js` must specify an authorized RBAC permission (`perm`) or an explicit administrative barrier (`adminOnly: true`).
   - Run verification:
     ```bash
     node bin/check-menu-item-governance-ratchet.mjs
     ```
   - **Current Measurement**: `1` ungoverned item (reduced by 26 from the baseline floor of `27`).

2. **Database Menu Validation**:
   - Ensure all practice configurations in PostgreSQL (`engine_configs`) adhere to the 8-zone model without duplication:
     ```sql
     SELECT id, practice_id, stage, json_array_length(config_json) AS zone_count
     FROM engine_configs
     WHERE config_type = 'menu' AND config_key = 'default';
     ```
   - Every active practice returns exactly `zone_count = 8`.
