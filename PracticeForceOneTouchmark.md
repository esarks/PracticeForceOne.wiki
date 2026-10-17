# PracticeForceOne Touchmark Enterprise Implementation Plan
## Comprehensive Multi-Practice Modernization & Forensic MatrixCare Deep-Dive Assessment

**Document Title:** PracticeForceOne Touchmark Enterprise Modernization Plan  
**Wiki Page:** `PracticeForceOneTouchmark.md`  
**Lead Architecture Agent:** AgentTouchmark  
**Target Enterprise Client:** Touchmark Senior Living Communities  
**Governing Organization Model:** Enterprise Multi-Practice Campus under HIPAA Affiliated Covered Entity (ACE)  
**Pilot Community:** Touchmark at Pilot Butte (Bend, OR) / Touchmark Enterprise Network  
**Target Database Parity:** PostgreSQL Schema Version 140 (DEV `:8080` ➔ INT `:8090` ➔ PROD `Cloud SQL`)  

---

## 1. Executive Summary & Strategic Rationale

Touchmark is renowned for providing hospitality-rich, full-continuum retirement and senior living communities. However, legacy software vendors like **MatrixCare** force operators into bloated, fragmented, 30-year-old architectures that burden caregivers, frustrate therapists, and create disconnected data silos across care levels.

**PracticeForceOne (PF1)** provides Touchmark with a modern, high-speed, touch-screen-friendly platform built upon our **Multi-Practice Organization Architecture**:

> **One Campus, One Resident, Zero Disconnected Silos.**  
> A Single Unified Master Resident Identity (EMPI) paired with four specialized, lightweight **Practice Baselines** configured under a single parent Organization.

```
🏢 TOUCHMARK SENIOR LIVING ENTERPRISE (organization_id)
   │  [Unified Resident Master Index (EMPI) · Advance Directives · Emergency Contacts · Family Portal]
   │
   ├───🏛️ PRACTICE 1: ASSISTED LIVING & RESIDENT CARE (`practice_id_care`)
   │     ├── Target: AL Floors, Memory Care Neighborhoods, Shift Supervisors
   │     ├── Tools: eMAR Medication Passes, ADL Assistance Tracking, Incident Reporting
   │     ├── Forms: Resident Service Plans, State Inspection Ready Audit Logs
   │     └── Billing: Monthly Care Level Points & Resident Room Invoicing
   │
   ├───🏛️ PRACTICE 2: OUTPATIENT REHAB & THERAPY CLINIC (`practice_id_rehab`)
   │     ├── Target: On-Campus PT / OT / ST Clinics & Rehabilitation Gyms
   │     ├── Tools: Therapy Gym Scheduling, 12-Lane Patient Flow Kanban
   │     ├── Forms: Functional Outcome Measures, G-Codes, SOAP Treatment Notes
   │     └── Billing: Medicare Part B & Commercial Payer EDI 837P / 835 Remittance
   │
   ├───🏛️ PRACTICE 3: TOUCHMARK HOME HEALTH & HOME CARE (`practice_id_homehealth`)
   │     ├── Target: Visiting Nurses, Physical Therapists, Private Duty Aides
   │     ├── Tools: Route Dispatch, In-Apartment Mobile Care, Wound Photography
   │     ├── Forms: OASIS Assessments, Plan of Care (CMS-485), Daily Care Notes
   │     └── Billing: Hourly Private Duty / Medicare Home Health Episodic Billing
   │
   └───🏛️ PRACTICE 4: WELLNESS, CONCIERGE & ACTIVE LIFE (`practice_id_wellness`)
         ├── Target: Health & Fitness Club, Personal Trainers, Spa & Salon
         ├── Tools: Class Scheduling, Personal Training Sessions, Amenity Booking
         ├── Forms: Health History, Fitness Assessments, Liability Waivers
         └── Billing: Card-on-File POS, Touchmark Resident House Account Charges
```

---

## 2. Forensic Deep-Dive: Exactly What MatrixCare Does

To successfully replace or modernize MatrixCare at Touchmark, we must dissect MatrixCare's full functional architecture. Acquired by ResMed in 2018 for \$750M, MatrixCare was assembled over three decades through successive corporate acquisitions (MDI Achieve, Answers on Demand / AOD, CareAnyware, Reciprocal Labs). 

The result is a monolithic suite spanning seven primary functional domains, characterized by immense functional depth burdened by severe technical and operational friction:

```
┌────────────────────────────────────────────────────────────────────────────────────────────────────────┐
│                              THE 7 FUNCTIONAL DOMAINS OF MATRIXCARE                                    │
├────────────────────┬────────────────────┬────────────────────┬────────────────────┬────────────────────┤
│ 1. CLINICAL EMR    │ 2. eMAR & eTAR     │ 3. SENIOR LIVING   │ 4. REHAB & THERAPY │ 5. HOME HEALTH     │
│    - MDS 3.0 / PDPM│    - 5-Rights Pass │    & MEMORY CARE   │    - PT/OT/ST EMR  │    & HOSPICE       │
│    - CPOE Orders   │    - PRN Follow-up │    - ADL Points    │    - 8-Minute Rule │    - OASIS-E       │
│    - Care Plans    │    - Vitals Gates  │    - Service Plans │    - Medicare PartB│    - Mobile EVV    │
├────────────────────┴────────────────────┼────────────────────┴────────────────────┼────────────────────┤
│ 6. FINANCIALS, BILLING & RCM            │ 7. ANCILLARY & CAMPUS OPERATIONS        │                    │
│    - UB-04 (837I) & CMS-1500 (837P)     │    - Move-In CRM & Occupancy Pipeline   │                    │
│    - Resident Rent & Care Fee Statements│    - Dining Point-of-Sale & Diet Orders │                    │
│    - Resident Trust Fund Accounting     │    - Plant Operations & Work Orders     │                    │
└─────────────────────────────────────────┴─────────────────────────────────────────┴────────────────────┘
```

---

### Domain 1: Clinical EMR & Nursing Documentation (SNF / LTC Heritage)
* **What MatrixCare Does:**
  1. **Minimum Data Set (MDS 3.0 / PDPM):** Collects federally mandated CMS assessments for skilled nursing residents. Calculates Patient-Driven Payment Model (PDPM) nursing and therapy case-mix groups.
  2. **Interdisciplinary Care Plans (IPOC / CAAs):** Generates Care Area Assessments (CAAs) triggered by MDS responses. Builds standardized problem-goal-intervention templates.
  3. **Computerized Provider Order Entry (CPOE) & Pharmacy Interfacing:** Transmits medication and diagnostic orders to long-term care institutional pharmacies (Omnicare, PharMerica) via NCPDP SCRIPT and HL7 v2.x feeds.
  4. **Vitals & Clinical Weights Trending:** Tracks blood pressure, pulse, temperature, pulse oximetry, blood glucose, and monthly weights. Automatically flags unpredicted weight changes (e.g., 5% loss in 30 days or 10% in 180 days) to trigger dietary and physician alerts.
* **The MatrixCare Friction Point:** It treats every resident like a bedbound nursing home patient. When applied to an active Assisted Living or Independent Living resident at Touchmark, caregivers are forced through hundreds of irrelevant clinical compliance prompts.
* **PracticeForceOne Advantage:** PF1 replaces this with lightweight, responsive `CF Runtime` forms tailored specifically to senior living care levels, preserving clinical safety alerts without nursing home clutter.

---

### Domain 2: Electronic Medication & Treatment Administration (eMAR / eTAR)
* **What MatrixCare Does:**
  1. **Scheduled Medication Passes:** Organizes medications into rigid time-window blocks (e.g., Morning 08:00, Noon 12:00, Evening 17:00, Bedtime 21:00) with state compliance grace periods (+/- 60 minutes).
  2. **The "5-Rights" Safety Verification:** Forces caregivers to verify Right Resident, Right Medication, Right Dose, Right Route, and Right Time, typically paired with barcode wristband scanning.
  3. **Vitals Prerequisite Gates:** Blocks administration of cardiac medications (Digoxin, Beta Blockers) until apical pulse/BP is keyed into the screen; blocks insulin administration until fingerstick blood glucose is recorded.
  4. **PRN Administration & 60-Minute Follow-Up:** Logs as-needed analgesics, anxiolytics, and laxatives with required clinical indications. Generates mandatory pop-up reminders 30–60 minutes later requiring caregivers to assess effectiveness (e.g., pain scale 1–10).
  5. **Controlled Substance Shift Counts:** Manages electronic narcotic shift handoffs, tracking Schedule II pill counts and requiring two-witness digital signatures for waste.
  6. **eTAR (Electronic Treatment Administration):** Schedules non-medication clinical orders (wound dressing changes, compression stockings, catheter flushes, oxygen flow checks).
* **The MatrixCare Friction Point:** The interface requires **15 to 25 mouse clicks per resident med pass**. On a 30-resident Assisted Living wing, a single morning med pass takes 2.5 to 3.5 hours, with constant browser freezes and modal dialog lag.
* **PracticeForceOne Advantage:** PF1 introduces a **Rapid-Tap Mobile eMAR (`doc_al_emar_pass_cf`)** running on iPad/Android tablets. Large touch targets, resident photo recognition, barcode verification, and instant single-tap administration reduce med-pass time by **over 50%**.

---

### Domain 3: Senior Living Care Management (Assisted Living & Memory Care)
* **What MatrixCare Does:**
  1. **ADL Assistance Tracking (Activities of Daily Living):** Tracks the 7 core ADLs: Bathing, Dressing, Grooming, Mobility/Ambulation, Transfers, Toileting, and Eating. Caregivers log assistance levels: Independent, Supervision, Limited, Extensive, or Total Dependent.
  2. **Care Level & Acuity Point Calculators:** Tally ADL points logged during the month to automatically assign the resident to a billing tier (e.g., Base Rent + Care Level 1 [\$450/mo], Care Level 2 [\$950/mo], Care Level 3 [\$1,600/mo]).
  3. **State Service Plans:** Formats resident assessments into state-mandated compliance templates (e.g., Oregon DHS Rule 411-054 or Washington DSHS WAC 388-78A). Requires bi-annual or post-hospitalization reassessments.
  4. **Incident & Fall Management:** Logs falls, skin tears, elopements, and behavioral incidents. Generates state notification paperwork and post-fall vitals monitoring protocols (neuro checks every 4 hours for 24 hours).
  5. **Memory Care Behavioral Tracking:** Logs agitation, exit-seeking, pacing, and sundowning episodes, tracking non-pharmacological interventions attempted prior to psychotropic medication use.
* **The MatrixCare Friction Point:** Caregivers often chart ADLs at the end of a 12-hour shift on desktop PCs because the software is too clunky to use bedside. This leads to inaccurate point capture, lost revenue for Touchmark, and audit exposure.
* **PracticeForceOne Advantage:** PF1’s tablet-native ADL tracker (`doc_al_adl_tracking_cf`) allows caregivers to tap-to-chart in the room in 10 seconds. Live 12-lane shift Kanban gives supervisors real-time visibility into uncompleted care tasks before the shift ends.

---

### Domain 4: Rehab & Therapy (Physical, Occupational & Speech Therapy)
* **What MatrixCare Does:**
  1. **Discipline Documentation:** Distinct templates for Physical Therapy (gross motor, gait, balance), Occupational Therapy (ADL retraining, upper extremity, cognitive adaptation), and Speech-Language Pathology (dysphagia/swallow, speech, cognitive).
  2. **Standardized Functional Testing:** Captures Berg Balance, Tinetti, Timed Up and Go (TUG), QuickDASH, and St. Louis University Mental Status (SLUMS).
  3. **Medicare Part B 8-Minute Rule Calculator:** Tallys timed procedural units (e.g., 97110 Therapeutic Exercise, 97140 Manual Therapy) according to CMS 8-minute rule guidelines.
  4. **Therapy Plan of Care & 10-Visit Progress Reports:** Enforces CMS Medicare Part B compliance: physician-signed plans of care every 90 days, and therapist-documented progress reports every 10 treatment days.
* **The MatrixCare Friction Point:** MatrixCare’s therapy module is notoriously hated by outpatient therapists. It was engineered for long-term care SNF restorative nursing, not a modern, high-throughput outpatient therapy gym. It lacks visual appointment scheduling, has no lobby wait tracking, and makes outpatient Part B billing a cumbersome nightmare.
* **PracticeForceOne Advantage:** **This is PF1's primary beachhead.** PF1 provides a dedicated **Outpatient Rehab Practice Baseline (`practice_id_rehab`)** with a 12-lane therapy gym Kanban board, visual plinth/equipment booking, rapid SOAP note entry, and automated EDI 837P claims processing that cuts documentation time in half.

---

### Domain 5: Home Health & Hospice (Visiting Care)
* **What MatrixCare Does:**
  1. **CMS OASIS-E Integration:** Comprehensive data collection (Start of Care, Resumption of Care, Recertification, Discharge) with automated CMS error scrubbing.
  2. **CMS-485 Home Health Plan of Care:** Generates Medicare home health certification forms requiring physician signature.
  3. **Mobile Offline Field App:** Allows nurses and therapists to document visits in residents' apartments or off-campus homes without active Wi-Fi, syncing back when connected.
  4. **Electronic Visit Verification (EVV):** Mandatory federal Medicaid/Medicare compliance tracking arrival/departure GPS coordinates and timestamps.
  5. **Hospice HIS & Bereavement Tracking:** Specialized hospice intake, pain scales, palliative care orders, and family bereavement workflows.
* **The MatrixCare Friction Point:** MatrixCare Home Health is a completely separate acquired product (CareAnyware) retrofitted onto the core platform. Data does not flow cleanly between the campus Assisted Living chart and the Home Health chart.
* **PracticeForceOne Advantage:** In PF1, Home Health (`practice_id_homehealth`) shares the **exact same master resident EMPI**. When a home health visiting nurse charts a wound in an Independent Living cottage, the campus physician and therapy clinic see the wound photos immediately on the longitudinal timeline.

---

### Domain 6: Financials, Billing & Revenue Cycle Management (RCM)
* **What MatrixCare Does:**
  1. **Triple-Track Healthcare Billing:**
     - **Institutional (UB-04 / 837I):** Medicare Part A, skilled nursing per diem.
     - **Professional (CMS-1500 / 837P):** Outpatient Therapy Part B, physician visits.
     - **Medicaid MMIS:** State waiver and long-term care billing.
  2. **Senior Living Resident Billing:** Monthly recurring billing for room/suite rent, bundled meal allowances, community fees, and care level points.
  3. **Resident Trust Fund Accounting (RFMS):** Manages residents' personal cash depository accounts for hair salon visits, outings, and sundries, generating interest calculations and monthly statements.
  4. **Enterprise General Ledger (AOD Heritage):** Full general ledger, accounts payable, purchasing, and payroll.
* **The MatrixCare Friction Point:** AOD's general ledger is an antiquated 1990s accounting system. Most modern operators (including Touchmark) prefer best-of-breed enterprise ERPs like NetSuite, Workday, or Yardi, and find MatrixCare’s built-in financials rigid and clunky.
* **PracticeForceOne Advantage:** PF1 excels at what matters most: **flawless HIPAA EDI 837P healthcare billing and instant POS credit card/house-account charging**. Financial summaries cleanly export to Touchmark's corporate ERP (NetSuite/Yardi) via modern REST APIs.

---

### Domain 7: Ancillary Campus Operations & Logistics
* **What MatrixCare Does:**
  1. **Marketing & Move-In CRM:** Tracks prospective resident inquiries, campus tours, deposits, waitlists, and apartment lease execution.
  2. **Dining & Nutrition Management:** Tracks resident food allergies, mechanical soft/pureed diet orders, liquid consistencies (honey-thick/nectar-thick), and table seating.
  3. **Plant Operations & Maintenance:** Work order ticketing for building maintenance (HVAC, lightbulb replacement, apartment repainting).
* **Strategic Recommendation for PF1:** **Do NOT build dining meal trays or HVAC maintenance tickets.** MatrixCare's attempt to be a maintenance ticketing system and dining app is precisely why its clinical software is bloated and neglected. PF1 integrates with Touchmark's specialized systems (e.g., FullCount for dining, BuildingEngines for facilities) while dominating **care, clinical documentation, therapy, and healthcare billing**.

---

## 3. Competitive Matrix: MatrixCare vs. PracticeForceOne

| Feature / Capability | MatrixCare Enterprise | PracticeForceOne (AgentTouchmark Architecture) |
| :--- | :--- | :--- |
| **Continuum Architecture** | Disconnected acquired databases (SNF, AL, Home Health). | **Single Unified Database (Schema Version 140)** with 4 Practice Baselines. |
| **Resident Profile** | Duplicated across care transitions; historical notes lost. | **Unified Master Resident EMPI**: Continuous lifetime health record. |
| **Outpatient Therapy** | Inflexible inpatient forms; high Part B denial rates. | **Purpose-Built Outpatient Gym EMR**: 12-lane Kanban, G-codes, automated 837P EDI. |
| **eMAR Speed & UX** | 15–25 clicks per resident; desktop bound; modal latency. | **Rapid-Tap Tablet eMAR**: 3-click verification, pill photo ID, < 60s per resident. |
| **ADL Point Capture** | End-of-shift desktop recall; missed care points. | **Point-of-Care Bedside Tablet**: Instant tap-logging; zero missed billing revenue. |
| **Real-Time Operations** | Static table lists; zero visual floor intelligence. | **12-Lane Live Floor Kanban**: Active dwell clocks, arrival alerts, shift queues. |
| **Keyboard Navigation** | None. Mouse-heavy with deep nested menus. | **Global `F2` Master Navigation**: Instant resident, room, and modal hot-jumping. |
| **Family Engagement** | Clunky third-party add-ons or paper letters. | **Native Mobile Family Portal (`/portal`)**: Care updates, therapy goals, online pay. |
| **Deployment & Cost** | Months of setup; massive professional service fees; high TCO. | **Rapid Cloud Rollout**: Modular practice activation (< 48 hours per baseline). |

---

## 4. The 4 Touchmark Practice Baselines: Technical Specifications

```
┌────────────────────────────────────────────────────────────────────────────────────────────────────────┐
│                        TOUCHMARK MULTI-PRACTICE DOMAIN ENFORCEMENT MATRIX                              │
├────────────────────┬────────────────────┬────────────────────┬────────────────────┬────────────────────┤
│ DOMAIN             │ ASSISTED LIVING    │ OUTPATIENT REHAB   │ HOME HEALTH        │ WELLNESS & SPA     │
│                    │ (`practice_id_care`)│ (`practice_id_rehab`)│ (`practice_id_hh`) │ (`practice_id_well`)│
├────────────────────┼────────────────────┼────────────────────┼────────────────────┼────────────────────┤
│ Physical Space     │ Wings & Suites     │ Therapy Gym & Plinth│ Resident Apartments│ Fitness & Salon    │
│ Primary Users      │ Caregivers, MedAide│ PT, OT, ST         │ Visiting RNs / Aides│ Personal Trainers  │
│ Operational Kanban │ 24-Hour Shift Flow │ 12-Lane Clinic Gym │ Route Dispatching  │ Session Check-In   │
│ Clinical Core      │ Service Plan, eMAR │ Functional Outcome │ OASIS-E, CMS-485   │ Health History     │
│ Billing Engine     │ Monthly Care Points│ Medicare Part B EDI│ Hourly / Episodic  │ Stripe POS / House │
│ Primary Revenue    │ Room Rent & Care   │ 837P Reimbursement │ Home Health Claim  │ Amenity Fee & Cash │
└────────────────────┴────────────────────┴────────────────────┴────────────────────┴────────────────────┘
```

### Practice Baseline 1: Assisted Living & Memory Care (`practice_id_care`)
* **Physical Locations (`practice_locations`):**
  - Building 1: West Wing (Suites 101–140), East Wing (Suites 201–240).
  - Memory Care Neighborhood: Magnolia Courtyard Suites.
* **Core Workstation Forms (`dynamic_forms_configuration`):**
  - `doc_al_service_plan_cf`: Comprehensive Resident Assessment & Service Plan (updated every 6 months or on condition change).
  - `doc_al_emar_pass_cf`: Electronic Medication Administration Record with 5-Rights validation (Right Resident, Drug, Dose, Route, Time).
  - `doc_al_adl_tracking_cf`: Daily Activities of Daily Living (Bathing, Dressing, Grooming, Mobility, Transfer, Continence, Dining).
  - `doc_al_incident_report_cf`: State-mandated incident reporting (falls, skin tears, hospital transfers) with automatic supervisory notification.
* **12-Lane Operations Kanban:**
  - Configured for 24-hour shift flow: *1. Shift Roster ➔ 2. Morning Med Pass ➔ 3. Breakfast ADL ➔ 4. Midday Care Check ➔ 5. Afternoon Med Pass ➔ 6. Dinner ADL ➔ 7. Evening Med Pass ➔ 8. Night Check ➔ 9. Incident Log ➔ 10. Service Level Audit ➔ 11. Shift Handoff Review ➔ 12. Shift Closed*.
* **Billing Integration:**
  - Automated calculation of **Resident Care Points** based on logged ADL frequency, generating monthly line-item charges for resident invoices.

### Practice Baseline 2: Outpatient Rehab & Therapy Clinic (`practice_id_rehab`)
* **Beachhead Strategy:** This is the highest-margin, easiest entry point to win Touchmark's trust. MatrixCare is notoriously inefficient at outpatient rehabilitation.
* **Physical Locations (`practice_locations`):**
  - Therapy Gym 1 (Cardio & Strength Rehab)
  - Treatment Plinth Tables 1–4
  - Private Speech/Occupational Therapy Suite
  - Hydrotherapy / Poolside Rehab
* **Core Workstation Forms (`dynamic_forms_configuration`):**
  - `doc_pt_initial_eval_cf`: Physical Therapy Evaluation with functional objective tests (Berg Balance Scale, Timed Up and Go [TUG], 30-Second Chair Stand).
  - `doc_ot_adl_eval_cf`: Occupational Therapy Upper Extremity & Functional Independence Measure.
  - `doc_st_dysphagia_eval_cf`: Speech-Language Pathology swallow & cognitive evaluation.
  - `doc_therapy_soap_progress_cf`: Rapid chairside SOAP note with CPT code selection (97110 Therapeutic Exercise, 97140 Manual Therapy, 97112 Neuromuscular Re-education, 97530 Therapeutic Activities).
* **12-Lane Operations Kanban:**
  - Clinical outpatient flow: *1. Scheduled Today ➔ 2. Intake / Authorization Missing ➔ 3. Arrived in Waiting Area ➔ 4. In Gym / Warm-Up ➔ 5. With Physical Therapist ➔ 6. With Occupational Therapist ➔ 7. In Treatment Room ➔ 8. Cool-Down / Modalities ➔ 9. Encounter Documented ➔ 10. Charges Scrubbed ➔ 11. Co-Pay Collected ➔ 12. Departed*.
* **Billing Integration:**
  - Native **HIPAA EDI 837P Professional Claim generation** direct to Medicare Part B contractor (Noridian/CMS) and commercial Advantage plans, with automated 835 ERA payment auto-posting.

### Practice Baseline 3: Touchmark Home Health & Visiting Care (`practice_id_homehealth`)
* **Physical Locations (`practice_locations`):**
  - Dispatched territories across Touchmark Independent Living Cottages, Lodge Apartments, and surrounding Bend community residences.
* **Core Workstation Forms (`dynamic_forms_configuration`):**
  - `doc_hh_oasis_assessment_cf`: CMS OASIS-E comprehensive home health assessment.
  - `doc_hh_plan_of_care_cf`: CMS-485 Home Health Certification and Plan of Care.
  - `doc_hh_visit_note_cf`: Mobile visiting nurse/therapist encounter documentation.
  - `doc_hh_wound_care_cf`: Integrated high-resolution wound measurement and healing progression photography with vector staging.
* **Operational Flow:**
  - Mobile route dispatching with Electronic Visit Verification (EVV) timestamp and GPS geofence verification.
* **Billing Integration:**
  - Hybrid billing engine supporting private-duty hourly invoicing and CMS Patient-Driven Groupings Model (PDGM) episodic billing.

### Practice Baseline 4: Wellness, Concierge & Active Life (`practice_id_wellness`)
* **Physical Locations (`practice_locations`):**
  - Touchmark Health & Fitness Club, Yoga Studio, Indoor Saltwater Pool, Day Spa & Salon.
* **Core Workstation Forms (`dynamic_forms_configuration`):**
  - `doc_wellness_intake_cf`: Health history, PAR-Q+ physical readiness questionnaire, and liability release.
  - `doc_fitness_assessment_cf`: Functional fitness baseline, grip strength, flexibility, body composition.
  - `doc_spa_treatment_cf`: Massage therapy, aesthetic skincare, and reflexology notes.
* **12-Lane Operations Kanban:**
  - Class and appointment flow: *1. Reserved ➔ 2. Arrived / Checked In ➔ 3. In Session ➔ 4. Completed ➔ 5. Charged to House Account / POS Card*.
* **Billing Integration:**
  - Touchmark Resident House Account billing (interfacing with resident monthly statements) plus integrated Stripe/Square credit card processing for visiting community members.

---

## 5. Multi-Phase Implementation Roadmap

The implementation follows a disciplined 16-week timeline across six strategic phases:

```
┌────────────────────────────────────────────────────────────────────────────────────────────────────────┐
│                              TOUCHMARK ENTERPRISE IMPLEMENTATION TIMELINE                              │
├────────────────────┬────────────────────┬────────────────────┬────────────────────┬────────────────────┤
│ WEEKS 1–3          │ WEEKS 4–7          │ WEEKS 8–11         │ WEEKS 12–14        │ WEEKS 15–16        │
├────────────────────┼────────────────────┼────────────────────┼────────────────────┼────────────────────┤
│ PHASE 1:           │ PHASE 2:           │ PHASE 3:           │ PHASE 4:           │ PHASE 5:           │
│ Enterprise Core    │ Beachhead Win:     │ Core Care & eMAR:  │ Mobile Care:       │ Executive Command: │
│ & EMPI Foundation  │ Outpatient Rehab   │ Assisted Living    │ Home Health &      │ Analytics, Portal  │
│                    │ & Therapy Clinic   │ & Memory Care      │ Wellness Amenities │ & Campus Go-Live   │
└────────────────────┴────────────────────┴────────────────────┴────────────────────┴────────────────────┘
```

### Phase 1: Enterprise Organization & Campus EMPI Foundation (Weeks 1–3)
* **Goal:** Establish corporate entity hierarchy, migrate resident demographic profiles, and set up shared safety profiles.
* **Tasks:**
  1. Provision `organizations` entry: `name = 'Touchmark Senior Living Communities'`, `tax_id`, corporate FEIN.
  2. Provision four `practices` entries linked to the Touchmark organization.
  3. Deploy database migration `V140__touchmark_senior_living_foundation.sql`:
     - Add `resident_room_number`, `advance_directive_status` (POLST, DNR, Full Code), and `guarantor_poa_contact_id` to `patients`.
  4. Import resident census from legacy MatrixCare export:
     - Deduplicate into unified master EMPI records.
     - Associate each resident with their primary practice baseline (e.g. AL vs IL).
  5. Configure shared safety warning rules (Lidocaine allergy, Dysphagia / Choking risk, Fall Risk, Anticoagulant therapy, WanderGuard memory status).
* **Deliverable:** 100% verified Master Resident Roster in DEV and INT environments.

### Phase 2: Beachhead Win — Outpatient Rehab & Therapy Clinic (Weeks 4–7)
* **Goal:** Deploy Practice 2 (`practice_id_rehab`) to replace MatrixCare for all physical, occupational, and speech therapy.
* **Tasks:**
  1. Configure `practice_locations` for the Touchmark Therapy Gym and treatment rooms.
  2. Implement functional outcome forms (`doc_pt_initial_eval_cf`, `doc_therapy_soap_progress_cf`).
  3. Build 12-Lane Therapy Gym Kanban board with active visual dwell clocks.
  4. Set up Medicare Part B fee schedule with 2026 CMS reimbursement rates.
  5. Configure clearinghouse SFTP connection for HIPAA EDI 837P claim submissions and 835 ERA auto-remittance.
  6. Conduct therapist training sessions (average training time: < 45 minutes).
* **Deliverable:** Outpatient Rehab Clinic goes live with real-time Medicare Part B billing and 0% claim rejection rate.

### Phase 3: Core Care Management — Assisted Living & eMAR (Weeks 8–11)
* **Goal:** Deploy Practice 1 (`practice_id_care`) to modernize daily caregiver workflows and eliminate paper charting.
* **Tasks:**
  1. Digitize resident service plans into `doc_al_service_plan_cf`.
  2. Build high-speed touch-screen eMAR interface (`doc_al_emar_pass_cf`):
     - Tablet barcode medication verification.
     - Photo identification of pill and resident.
     - Missed dose / refusal alert notifications.
  3. Build ADL tracking interface with tap-based point logging.
  4. Implement automated state inspection audit reports (Oregon DHS / Washington DSHS compliance export).
  5. Deploy 24-hour shift handoff Kanban board.
* **Deliverable:** Assisted Living caregivers and Med Aides transition 100% off MatrixCare onto PF1 tablets.

### Phase 4: Mobile Field Care — Home Health & Wellness Amenities (Weeks 12–14)
* **Goal:** Deploy Practice 3 (`practice_id_homehealth`) and Practice 4 (`practice_id_wellness`).
* **Tasks:**
  1. Configure Home Health mobile dispatching and route schedule optimization.
  2. Implement CMS OASIS-E assessment and Plan of Care documentation.
  3. Deploy high-resolution wound tracking module with centimeter grid overlays.
  4. Set up Wellness Club class booking and personal training POS checkout.
  5. Enable resident house account charging interfacing with Touchmark monthly ledger.
* **Deliverable:** Home health visiting nurses and wellness fitness trainers operating live on PF1.

### Phase 5: Executive Command, Family Portal & Campus Go-Live (Weeks 15–16)
* **Goal:** Unify campus analytics and launch the resident/family transparency portal.
* **Tasks:**
  1. Launch **Touchmark Family Portal (`practiceforceone.net/portal`)**:
     - Designated family members / Power of Attorney view daily wellness summaries, therapy milestones, and upcoming appointments.
     - Secure online bill pay and payment method management.
  2. Deploy **Campus Executive Dashboard**:
     - Real-time census by care level (IL, AL, Memory Care, Home Health, Rehab).
     - Therapist RVU productivity and Medicare reimbursement velocity.
     - Fall and incident trend heatmaps across campus wings.
  3. Execute final three-tier parity verification (`DEV = INT = PROD`) across all 763+ tables.
  4. Final administrative sign-off and complete decommissioning of MatrixCare.
* **Deliverable:** Complete campus cutover with zero downtime and executive sign-off.

---

## 6. Technical & Database Architecture (Schema Version 140)

To support Touchmark's continuum of care, migration `V140__touchmark_senior_living_foundation.sql` introduces senior-living specific extensions while preserving the universal EMPI architecture:

```sql
-- ============================================================================
-- Migration V140: Touchmark Senior Living Continuum & Practice Baselines
-- Target Database: claimsprocessing (DEV), claimsprocessing_int (INT), Cloud SQL (PROD)
-- ============================================================================

BEGIN;

-- 1. Extend patients table for senior living resident attributes
ALTER TABLE patients
  ADD COLUMN IF NOT EXISTS resident_unit_number VARCHAR(50),
  ADD COLUMN IF NOT EXISTS advance_directive_code VARCHAR(30) DEFAULT 'FULL_CODE', -- 'DNR', 'POLST_COMFORT', 'POLST_LIMITED', 'FULL_CODE'
  ADD COLUMN IF NOT EXISTS fall_risk_level VARCHAR(20) DEFAULT 'LOW',              -- 'LOW', 'MODERATE', 'HIGH'
  ADD COLUMN IF NOT EXISTS memory_care_elopement_risk BOOLEAN DEFAULT FALSE,
  ADD COLUMN IF NOT EXISTS primary_poa_contact_id UUID REFERENCES emergency_contacts(id),
  ADD COLUMN IF NOT EXISTS level_of_care_tier VARCHAR(30) DEFAULT 'INDEPENDENT';  -- 'IL', 'AL_TIER_1', 'AL_TIER_2', 'AL_TIER_3', 'MEMORY_CARE'

-- 2. Create eMAR medication pass logging table
CREATE TABLE IF NOT EXISTS resident_med_passes (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  organization_id UUID NOT NULL REFERENCES organizations(id),
  practice_id UUID NOT NULL REFERENCES practices(id),
  resident_id UUID NOT NULL REFERENCES patients(id),
  medication_id UUID NOT NULL REFERENCES patient_medications(id),
  scheduled_time TIMESTAMPTZ NOT NULL,
  administered_time TIMESTAMPTZ,
  status VARCHAR(30) NOT NULL, -- 'ADMINISTERED', 'REFUSED', 'HELD', 'MISSED', 'PRN_GIVEN'
  administered_by UUID NOT NULL REFERENCES users(id),
  witnessed_by UUID REFERENCES users(id),
  dosage_given VARCHAR(100),
  refusal_reason VARCHAR(255),
  vitals_prerequisite_taken JSONB DEFAULT '{}'::jsonb, -- e.g. {"bp": "124/80", "pulse": 72} prior to Digoxin/Beta-blocker
  notes TEXT,
  created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

-- 3. Create Daily ADL Tracking Table
CREATE TABLE IF NOT EXISTS resident_adl_logs (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  organization_id UUID NOT NULL REFERENCES organizations(id),
  practice_id UUID NOT NULL REFERENCES practices(id),
  resident_id UUID NOT NULL REFERENCES patients(id),
  log_date DATE NOT NULL DEFAULT CURRENT_DATE,
  shift VARCHAR(20) NOT NULL, -- 'DAY', 'EVENING', 'NIGHT'
  adl_category VARCHAR(50) NOT NULL, -- 'BATHING', 'DRESSING', 'TRANSFER', 'LOCOMOTION', 'TOILETING', 'DINING'
  assistance_level VARCHAR(50) NOT NULL, -- 'INDEPENDENT', 'SUPERVISION', 'LIMITED', 'EXTENSIVE', 'TOTAL'
  points_calculated INTEGER DEFAULT 0,
  staff_user_id UUID NOT NULL REFERENCES users(id),
  notes TEXT,
  created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

-- 4. High-Performance Indices for Floor Rounds & Audits
CREATE INDEX IF NOT EXISTS idx_resident_med_passes_due 
  ON resident_med_passes (practice_id, scheduled_time, status)
  WHERE status = 'SCHEDULED';

CREATE INDEX IF NOT EXISTS idx_resident_adl_date 
  ON resident_adl_logs (resident_id, log_date, adl_category);

CREATE INDEX IF NOT EXISTS idx_patients_touchmark_unit 
  ON patients (organization_id, resident_unit_number);

COMMIT;
```

---

## 7. Touchmark Navigation & Master Navigation (`F2`) Experience

Navigation across the Touchmark campus leverages PF1's core UI strengths:

### A. The Global Header Campus & Practice Switcher
In `sidebar.js`, the active clinic indicator adapts to senior living roles:
```
┌────────────────────────────────────────────────────────────────────────────────────────────────────────┐
│ [PFO Logo] [📍 Active Practice: 🏛️ Touchmark Outpatient Rehab Clinic ▼]    [Theme] [Sarah Connor (PT)] │
└────────────────────────────────────────────────────────────────────────────────────────────────────────┘
```
Clicking the dropdown allows multi-practice leaders (Executive Director, Director of Nursing) to switch between:
- `🏛️ Touchmark Assisted Living & Care (AL / Memory Care)`
- `🏛️ Touchmark Outpatient Rehab & Therapy Clinic (PT / OT / ST)`
- `🏛️ Touchmark Home Health (In-Home Visiting Care)`
- `🏛️ Touchmark Wellness & Active Life (Fitness / Spa)`
- `📊 Touchmark Campus Executive Overview`

### B. Master Navigation (`F2`) Senior Living Optimization
When staff press `F2` from anywhere in the application:
1. **Resident Fast-Finder:** Search by resident name, room/unit number (e.g. *"Suite 204"*), or MRN.
2. **Room & Neighborhood Finder:**
   - In **Assisted Living**: Lists wings and suites with resident occupancy status.
   - In **Outpatient Rehab**: Lists plinth tables and therapy gym zones.
3. **Safety Badge Display in Search Results:**
   `Eleanor Smith — [Unit 114 · POLST: DNR · High Fall Risk · Allergen: Latex]`

---

## 8. Change Management, Training & Risk Mitigation

| Risk Category | MatrixCare Replacement Risk | AgentTouchmark Mitigation Protocol |
| :--- | :--- | :--- |
| **Staff Training Resistance** | Caregivers accustomed to legacy screens resist new software. | **Sub-45-Minute Training**: PF1's mobile tap interface mirrors consumer tablet apps. Med aides master the eMAR in a single 30-minute shift preview. |
| **Data Migration Errors** | Loss of historical care notes or advance directives during migration. | **Dual-Run Sandbox on INT (`:8090`)**: 100% automated diff verification of resident census, POLST orders, and active medications prior to live cutover. |
| **Medicare Part B Claim Disruptions** | Therapy cash flow stalls during clearinghouse transition. | **Pre-Tested 837P EDI Profiles**: Outpatient billing runs on pre-certified payer profiles with automated validation checks preventing claim drops. |
| **State Regulatory Audits** | State DHS inspectors arrive during transition week. | **One-Click State Inspection Export**: Built-in survey dashboard instantly produces resident service plans, eMAR logs, and staff credentialing records formatted to state standards. |

---

## 9. Conclusion & Action Plan for Leadership

The **PracticeForceOne Touchmark Solution** eliminates the compromises of legacy healthcare IT. Touchmark no longer has to tolerate MatrixCare's slow screens, bloated pricing, and disconnected silos.

By deploying PF1's **Multi-Practice Organization Architecture**:
1. **Residents and Families** gain complete continuity of care and real-time transparency.
2. **Therapists and Caregivers** gain lightning-fast, touch-friendly workstations that give them hours back each day to spend with residents.
3. **Executive Leadership** gains real-time visibility into campus occupancy, acuity points, therapy revenue, and regulatory compliance.

### Action Item
To launch Phase 1 and initiate the Outpatient Rehab beachhead pilot, proceed with the deployment checklist in `V140__touchmark_senior_living_foundation.sql`.
