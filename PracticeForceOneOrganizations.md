# PracticeForceOne Organizations & Multi-Practice Enterprise Architecture
## Consolidated Governance, Administrative UI, Data Model, and Dual-Clinic Operating Model

**Document Title:** PracticeForceOne Organizations & Multi-Practice Enterprise Architecture  
**Wiki Page:** `PracticeForceOneOrganizations.md`  
**Classification:** Canonical System Specification & Enterprise Governance Blueprint  
**Governing Organization Model:** Single-Tenant Enterprise / Multi-Practice Affiliated Covered Entity (ACE)  
**Reference Enterprise:** ReCenter Medical & Wellness, LLC (`organization_id`)  
**Operating Clinics:**
1. **ReCenter Oasis** — Aesthetic Medicine, Injectables, Lasers & Cash-Pay Wellness (`practice_id_oasis`)
2. **ReCenter Medical** — Clinical Medicine, Dermatology, Biopsies & Insurance Billing (`practice_id_med`)  
**Database Parity Target:** Schema Version 139 (DEV `:8080` = INT `:8090` = PROD `Cloud SQL`)

---

# PART I: The Organization Entity & Baseline Tenancy

## 1. What an Organization Is

An **Organization** is the top-level tenant in PracticeForceOne. Every user, every practice, every patient, every appointment, every claim, and every audit log entry is bound within exactly one Organization. The Organization owns the overarching health data and security perimeter; operating practices function within it.

Typical real-world configurations:
- **An MSO / Multi-Clinic Health Group** (e.g., *ReCenter Medical & Wellness, LLC*), owning both an aesthetic cash-pay clinic and an insurance-billing medical clinic under common clinical governance.
- **A Medical Billing Service / MSO**, managing revenue cycle operations for multiple clinical practices.
- **A Single-Clinic Practice**, acting as its own standalone organization (one practice, one organization).

When an account is provisioned, the initial onboarding flow creates both the primary user and the user's Organization. From that point forward, the user's authenticated session carries an `org_id` JWT claim, and every backend API call is fundamentally validated against that organization boundary.

```
ORGANIZATIONS (Top-Level Tenant & HIPAA ACE Boundary)
 │
 ├── USERS (One organization has N users / providers)
 │    └── USER_SESSIONS
 │
 ├── PATIENTS (Master Patient Index / Enterprise EMPI)
 │    ├── PATIENT_ALLERGIES & CRITICAL SAFETY CONTRAINDICATIONS
 │    └── PATIENT_PRACTICES (Bridge table to enrolled clinics)
 │
 ├── PRACTICES (One organization owns N operating clinics)
 │    ├── APPOINTMENTS (Clinic treatment rooms & calendars)
 │    ├── ENCOUNTERS (Clinic chairside documentation & charts)
 │    ├── WORKFLOW_BOARD (Clinic 12-lane Kanban floor state)
 │    ├── INVENTORY_LOTS (Physical vaults & medication refrigerators)
 │    └── BILLING_CONFIG (Merchant POS tokens vs. EDI 837P NPIs)
 │
 └── AI_FEATURE_FLAGS (Global defaults at org level; clinic overrides)
```

---

## 2. The Organizations Administrative UI (`/ui/organizations.html`)

The Organizations administrative interface allows authorized enterprise executives and compliance officers to manage corporate identity, subscription parameters, and child clinic configurations.

### A. Purpose of the UI
1. **Monitor Corporate Identity:** View and manage legal entity names, corporate FEIN tax IDs, billing NPIs, and executive contact information.
2. **Track Subscription Status:** Inspect platform subscription tier (`starter`, `professional`, `enterprise`), claims-per-month ceilings, and practice licensing quotas.
3. **Manage Child Practices:** Directly drill into the list of child practices owned by the organization via the practice management console.

### B. What Each Row Displays

| Column | Meaning & Business Function |
| :--- | :--- |
| **Organization Name** | Corporate legal name (e.g., "ReCenter Medical & Wellness, LLC"). |
| **Tax ID** | Federal Tax ID / FEIN (`XX-XXXXXXX`) utilized on corporate reporting and payer credentialing. |
| **Contact** | Primary executive contact (Practice Administrator, Chief Medical Officer, or MSO Director). |
| **Phone** | Primary corporate telephone number. |
| **Practices** | Real-time count of active operating practices licensed under this organization. |
| **Status** | Corporate account status (`active`, `suspended`, `cancelled`). |
| **Actions** | **Edit** (modify corporate metadata) and **Practices** (drill into the child practice roster). |

### C. Adding or Editing an Organization
The **+ New Organization** modal collects:
- **Organization Name** (Required)
- **Federal Tax ID** (FEIN in `XX-XXXXXXX` format)
- **Organization NPI** (10-digit Type 2 Group NPI)
- **Corporate Address** (Street, Suite, City, State, ZIP)
- **Corporate Contact Info** (Phone, Email, Primary Officer Name)
- **Subscription Tier & Usage Quotas**

---

## 3. Data Model: The `ORGANIZATIONS` Table

The backing PostgreSQL `organizations` table carries 24 foundational columns:

```sql
CREATE TABLE IF NOT EXISTS organizations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name VARCHAR(255) NOT NULL,
  type VARCHAR(80) DEFAULT 'medical_group',
  tax_id VARCHAR(50),
  npi VARCHAR(10),
  address_line1 VARCHAR(255),
  address_line2 VARCHAR(255),
  city VARCHAR(100),
  state VARCHAR(50),
  zip_code VARCHAR(20),
  phone VARCHAR(50),
  email VARCHAR(255),
  website VARCHAR(255),
  subscription_tier VARCHAR(50) DEFAULT 'enterprise',
  subscription_status VARCHAR(50) DEFAULT 'active',
  claims_limit INTEGER DEFAULT 100000,
  practices_limit INTEGER DEFAULT 10,
  settings JSONB DEFAULT '{}'::jsonb,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
  created_by UUID,
  updated_by UUID,
  deleted_at TIMESTAMPTZ
);
```

---

## 4. Baseline API Surface

- `GET /api/organizations` — Returns the authenticated user's organization profile.
- `PUT /api/organizations` — Updates corporate metadata (restricted strictly to users with the `admin` role).
- `GET /api/organizations/practices` — Lists all operating clinics belonging to the caller's organization.

---

# PART II: Multi-Practice Operating Model & Business Governance

## 5. Executive Summary & The Architectural Invariant

When an Organization scales to operate multiple specialized clinics (such as *ReCenter Oasis* for aesthetic wellness and *ReCenter Medical* for clinical dermatology), it must enforce:

> **A Single Unified Patient Identity (EMPI) Paired with Strict Operational Isolation for Scheduling, Kanban Boards, Clinical Encounters, and Financial Billing.**

A patient (*Elena Vance*) must have **one unified identity** across the enterprise:
- She logs into `practiceforceone.net/portal` once.
- Her demographic details, emergency contacts, baseline medical history, and critical safety contraindications (e.g., Lidocaine anaphylaxis, Accutane history, pregnancy) are entered once and protect her across all visits.
- She has a single Master Patient Index / Enterprise Patient ID (`patient_number`).

However, **operational execution must never co-mingle**:
- **Front-Desk Scheduling:** Front-desk receptionists at ReCenter Oasis must not see medical dermatology biopsies clogging their aesthetic suite calendar, and vice versa.
- **12-Lane Kanban Tracking Board:** The waiting room and live floor status for Oasis must only reflect patients physically arriving for aesthetic treatments. Medical clinic patients must never appear on the Oasis board.
- **Encounter Documentation:** Medical SOAP notes and aesthetic facial vector maps (`#cfFaceDoseDiagram`) remain strictly authored and locked to their respective originating practice.
- **Financial Segregation:** Cash-pay POS receipts and card-on-file packages (Oasis) must never blend into EDI 837P insurance claims and clearinghouse remittances (Medical).

```
🏢 RECENTER MEDICAL & WELLNESS, LLC (organization_id)
   │  [HIPAA Affiliated Covered Entity Boundary · Enterprise EMPI · Enterprise RBAC]
   │
   ├───🏛️ RECENTER OASIS (practice_id_oasis)
   │     ├── Scheduling: Aesthetic Suites 1–4, Injections, Lasers, Consultations
   │     ├── Kanban: 12-Lane Aesthetic Board (Arrivals, Lobby Dwell, Rooming, In-Room)
   │     ├── Workstation: 2D Anatomical Vector SVG Pinning (#cfFaceDoseDiagram)
   │     ├── Formulary: FDA DSCSA Lot Tracking, USP <797> BUD, Botox / Juvederm
   │     └── Financials: Cash-Pay POS, Merchant Card-on-File, Retail Sales Tax
   │
   └───🏛️ RECENTER MEDICAL (practice_id_med)
         ├── Scheduling: Exam Rooms 1–4, Clinical Dermatology, Lesion Biopsies
         ├── Kanban: 12-Lane Medical Board (Triage, Vitals, Provider Exam, Checkout)
         ├── Workstation: Clinical SOAP Notes, Diagnostic Lab Orders, e-Prescribing
         ├── Formulary: Clinical Therapeutics, Surgical Trays, Pathology Kits
         └── Financials: HIPAA EDI 837P Insurance Claims, NPI 1 & 2, Clearinghouse ERA
```

---

## 6. Comprehensive Business & Legal Assessment

### A. Corporate Entity Structuring & CPOM Compliance
Most US states enforce the **Corporate Practice of Medicine (CPOM)** doctrine, barring non-physicians or standard commercial LLCs from practicing clinical medicine or directly employing physicians.

The compliant architecture implements a **Management Services Organization (MSO) Model**:

```
           ┌──────────────────────────────────────────────┐
           │     RECENTER MSO, LLC (Business Entity)      │
           │  - Owns PF1 Software Licenses, Leases & IP   │
           │  - Employs Administrative, Billing & IT Staff│
           │  - Provides Non-Clinical Practice Management │
           └──────────────┬────────────────┬──────────────┘
                          │ (MSA Contract) │ (MSA Contract)
                          ▼                ▼
┌─────────────────────────────────┐   ┌─────────────────────────────────┐
│     RECENTER OASIS, LLC         │   │   RECENTER MEDICAL, P.C.        │
│   (Aesthetic / Cash Entity)     │   │   (Professional Medical Corp)   │
│ - Owned by Management/Physician │   │ - 100% Owned by Licensed MD     │
│ - Cash-Pay Aesthetics & Skincare│   │ - Insurance-Billed Dermatology  │
│ - Medical Director Oversight    │   │ - Clinical Diagnostic Medicine  │
│ - Retail Sales Tax Permitted    │   │ - Tax-Exempt Healthcare Svcs    │
└─────────────────────────────────┘   └─────────────────────────────────┘
```

1. **ReCenter MSO, LLC:** Holds the corporate Master Services Agreement (MSA), software licenses, facility leases, and administrative overhead.
2. **ReCenter Medical, P.C. (or P.A. / PLLC):** 100% owned by a licensed physician (e.g., Dr. Marchand). Holds clinical malpractice policies, commercial payer credentialing, Medicare enrollments, and Type 1 / Type 2 NPIs.
3. **ReCenter Oasis, LLC:** Operating entity handling elective aesthetic services, cash-pay cosmetic procedures, and retail skincare products under a formal Medical Director oversight agreement.

### B. Financial Segregation & Revenue Cycle Management

| Dimension | ReCenter Oasis (Aesthetics) | ReCenter Medical (Clinical) |
| :--- | :--- | :--- |
| **Payer Model** | 100% Cash-Pay, Membership, CareCredit | Commercial Payers, Medicare, Self-Pay |
| **Merchant Processing** | Stripe / Square Terminal POS integration | Healthcare Clearinghouse (Change / Waystar / Availity) |
| **Billing Formats** | POS itemized receipts, cosmetic quotes | HIPAA EDI 837P Professional Claims & 835 Remittances |
| **Tax Identification** | Oasis FEIN & State Sales Tax Registration | Medical P.C. FEIN & State Professional Entity ID |
| **NPI Requirements** | Optional for cash-pay; used for Medical Director | Mandatory Type 1 (Individual) + Type 2 (Group NPI) |
| **Sales Tax Handling** | **Taxable:** Retail cosmeceuticals, OTC skincare, retail products subject to state/local sales tax. | **Tax-Exempt:** Medical consultations, skin cancer screenings, biopsies, and medically necessary treatments. |
| **Bank Accounts** | Oasis Operating Account & Cash Depository | Medical P.C. Operating Account & Lockbox |

### C. Staff Credentialing, Licensing, and Supervision Tiers
1. **Good Faith Exam (GFE / Rule 18 Oversight):** Before an RN or Esthetician may inject neurotoxin or filler at Oasis, an MD/DO or APRN/NP must perform an initial Good Faith Exam. PF1 tracks the GFE timestamp directly on the patient's master record. The Oasis workstation blocks injection charting if a valid GFE is not on file within the past 12 months.
2. **Medical Supervision & Incident-To Billing:** In ReCenter Medical, services billed to commercial payers under "incident-to" rules require direct physician presence on-premises. PF1 binds the supervising provider's Type 1 NPI to the encounter prior to claim packaging.
3. **Cross-Facility Malpractice & Scheduling:** A provider practicing at both clinics operates under separate malpractice schedules. PF1's multi-practice schedule blocks prevent cross-facility double-booking.

### D. Private Equity & MSO Valuation Multipliers (EBITDA Impact)
- **Fragmented Silos (Two Separate EMRs):** Oasis on Aesthetic Record / Zenoti; Medical on eClinicalWorks. Causes duplicate marketing spend, fragmented rosters, and cross-referral leakage. Trades at **6.0x – 8.5x EBITDA**.
- **Unified PracticeForceOne Architecture:** Single DB, Unified EMPI, Isolated Operational Queues. Delivers cross-referral tracking, centralized reporting, and rapid clinic replication (< 48 hours). Commands **12.0x – 16.0x EBITDA** (a 40% to 100% valuation premium).

---

## 7. Regulatory & HIPAA Compliance Architecture

### A. The Affiliated Covered Entity (ACE) Designation (45 CFR § 164.105(b))
Under federal HIPAA regulations, legally separate covered entities under common ownership or control may designate themselves as a single **Affiliated Covered Entity (ACE)**:
1. **No BAA Required:** Sharing PHI between ReCenter Oasis and ReCenter Medical for Treatment, Payment, and Health Care Operations (TPO) **does not require a Business Associate Agreement**.
2. **Single Joint Notice of Privacy Practices (NPP):** Patients sign a single electronic Joint NPP (`REG-SCR-18`) during onboarding, notifying them that ReCenter Medical and ReCenter Oasis operate under a unified health record system for clinical safety and continuity of care.

### B. The "Minimum Necessary" Rule vs. Emergency Clinical Safety
- **Shared Safety Profile (Organization-Wide):** Severe allergies (Lidocaine, topical anesthetics, latex), current medications (blood thinners, Accutane), and contraindications (pregnancy, active keloids) broadcast enterprise-wide. If an alert is logged at Medical, an Oasis injector sees it before needle-to-skin.
- **Role-Based Note Scoping:** Aesthetic Estheticians and RNs are scoped by default to Oasis encounters. Medical dermatology SOAP notes are viewable in read-only summary mode if authorized. Physicians and mid-levels (MD, DO, NP, PA) possess full longitudinal chart access across both practices.

### C. HIPAA Audit Logging & Access Provenance (§ 164.312(b))
Under PF1’s audit framework (`AUDIT_LOG`), every query, single-record read, update, or deletion captures `org_id`, `activePracticeId`, `accessedPatientId`, and `targetEncounterPracticeId`. Cross-practice chart reviews automatically record `is_cross_practice = true`.

---

# PART III: Operational Domain Isolation Deep Dives

## 8. Scheduling Isolation Without Co-Mingling

1. **Facility Location Binding (`practice_locations`):** Treatment rooms belong strictly to a single `practice_id`:
   - *Oasis Rooms:* Laser Suite 1, Injectable Suite 2, Aesthetic Suite 3, Quiet Lounge.
   - *Medical Rooms:* Exam Room 1, Exam Room 2, Exam Room 3, Minor Surgery Suite.
   The calendar UI filters the room dropdown exclusively by the active `practice_id`.
2. **Provider Availability Partitioning (`provider_practice_schedules`):**
   - Multi-clinic providers have distinct schedule blocks per clinic (Dr. Marchand at Oasis Tue/Thu; at Medical Mon/Wed).
   - **Cross-Clinic Double-Booking Guard:** When booking in either practice, the backend validates:
     ```sql
     SELECT id, practice_id, start_time, end_time 
     FROM appointments 
     WHERE provider_id = :providerId 
       AND status NOT IN ('cancelled', 'rescheduled')
       AND start_time < :requestedEnd 
       AND end_time > :requestedStart;
     ```
     If Dr. Marchand has a medical biopsy scheduled at Medical from 10:00 to 10:30, the Oasis calendar renders that slot as **"Provider Busy (Off-Site)"** without exposing medical PHI to aesthetic staff.
3. **Patient Portal Self-Scheduling:**
   When logging into `practiceforceone.net/portal`, patients choose:
   - **Option 1: ReCenter Oasis (Aesthetics & Wellness)** ➔ Botox, Juvederm, Lasers.
   - **Option 2: ReCenter Medical (Clinical & Dermatology)** ➔ Skin Checks, Biopsies, Consultations.

---

## 9. 12-Lane Kanban Board Scoping

1. **Strict Active Practice Query Parameter:**
   The Kanban board loads via `GET /api/workflow/board?practiceId=<active_practice_id>`. The server validates that `active_practice_id` matches the user's session claims (via `PracticeScope.script`). Patient cards only appear on the board corresponding to the practice where they physically checked in today.
2. **Visit Clock Zero-Reset Isolation (`0m / 0:00`):**
   Physical check-in at Oasis sets the `arrived_at` timestamp for that clinic’s encounter and tracks cycle times (*Lobby Dwell ➔ Suite Rooming ➔ Injector In-Room ➔ Checkout*). If the patient has a Medical appointment later that week, her Medical card remains in Lane 1 (*Scheduled*) until she arrives at the Medical facility.

---

## 10. Patient Chart Encounters: Separation vs. Longitudinal Visibility

1. **Physical Data Separation (Writing & Auditing):**
   - Every encounter carries `practice_id`, `provider_id`, and `organization_id`.
   - An encounter can only be edited or signed while the clinician's session is switched to the encounter's owning `practice_id`.
   - An injector at Oasis cannot modify, append to, or sign a clinical medical note authored at Medical.
2. **Specialized Clinical Tooling Scoping:**
   - **Oasis Encounter CF:** 2D Facial Vector SVG Map (`#cfFaceDoseDiagram`), FDA DSCSA neurotoxin lot selector, reconstitution calculators, and POS package deduction tools.
   - **Medical Encounter CF:** Clinical SOAP notes, ICD-10 dermatology code pickers, biopsy specimen site tagging, lab requisitions, and e-Prescribing interfaces.
3. **Longitudinal Patient Timeline (Reading & Clinical Safety):**
   - Each card on the longitudinal timeline is stamped with its clinic:
     - `[PURPLE BADGE: ReCenter Oasis — Aesthetic Injection (24U Botox) · Sarah, RN]`
     - `[BLUE BADGE: ReCenter Medical — Clinical Dermatology (Lesion Biopsy) · Dr. Marchand, MD]`
   - Clinicians can toggle between: **"All Encounters"**, **"ReCenter Oasis Only"**, and **"ReCenter Medical Only"**.

---

## 11. Master Navigation (F2) & Quick Search

The global `F2` hotkey opens the **Master Navigation Window** (Patient Search, Room Finder, and quick jumps to Kanban, Encounter, or Patient Chart).

Because rooms and daily floor queues are clinic-specific, **F2 takes on the active Practice Persona**:

1. **Room Finder Section (`🚪 Room Finder`):**
   - If dropdown is set to **✨ ReCenter Oasis**: Displays aesthetic suites (*Laser Suite 1, Injectable Suite 2, Aesthetic Suite 3*).
   - If dropdown is set to **🩺 ReCenter Medical**: Displays clinical rooms (*Exam Room 1, Exam Room 2, Minor Surgery Room*).
2. **Jumping to Kanban (`Target: Kanban`):**
   - Jumps directly to the patient's card on the **active clinic's Kanban board**.
3. **Cross-Clinic Smart Jump:**
   - If searching for a patient currently roomed at the sister clinic, F2 displays the clinic badge (`Elena Vance — [Roomed in Medical Exam 2]`).
   - Selecting it automatically calls `syncPracticeSession(medical_practice_id)` and switches the active practice persona seamlessly as the route opens.

---

# PART IV: Database Architecture & Phased Rollout Plan

## 12. The Three Database Tiers

Database tables are never crudely duplicated per clinic (there are no separate `patients_oasis` or `patients_med` tables). Instead, tables fall into **three architectural tiers** based on their foreign key scoping:

```
┌────────────────────────────────────────────────────────────────────────┐
│ 1. ORGANIZATION-LEVEL TABLES (Enterprise Boundary: `organization_id`)   │
│    Data that belongs to the patient or company regardless of clinic    │
│    Examples: organizations, patients (EMPI), users, audit_log, payers  │
└───────────────────────────────────┬────────────────────────────────────┘
                                    │
          ┌─────────────────────────┴─────────────────────────┐
          ▼                                                   ▼
┌───────────────────────────────────┐   ┌───────────────────────────────────┐
│ 2. PRACTICE-SPECIFIC TABLES       │   │ 2. PRACTICE-SPECIFIC TABLES       │
│    ReCenter Oasis (`practice_id`) │   │    ReCenter Medical (`practice_id`)│
│    - appointments                 │   │    - appointments                 │
│    - practice_locations (rooms)   │   │    - practice_locations (rooms)   │
│    - encounters (notes & vector)  │   │    - encounters (SOAP & biopsies) │
│    - workflow_board (Kanban state)│   │    - workflow_board (Kanban state)│
│    - inventory_lots & vaults      │   │    - inventory_lots & vaults      │
│    - pos_transactions (Stripe POS)│   │    - claims (EDI 837P / 835)      │
│    - service_catalogues / packages│   │    - fee_schedules / contracts    │
└───────────────────────────────────┘   └───────────────────────────────────┘
                                    ▲
                                    │
┌───────────────────────────────────┴────────────────────────────────────┐
│ 3. BRIDGE / MEMBERSHIP TABLES                                          │
│    Governs which providers, staff, and patients cross between clinics  │
│    - users.practice_ids / user_practices (staff practice entitlements) │
│    - provider_practice_schedules (clinic hours per facility)           │
│    - patient_practices (clinic memberships & originating tags)         │
└────────────────────────────────────────────────────────────────────────┘
```

---

## 13. Phased Database Rollout Plan

### Phase DB-1: Non-Breaking Additive Migrations & Data Backfill
* **Objective:** Introduce `organization_id` columns and bridge tables without invalidating existing application queries.
* **Actions:**
  1. Add nullable `organization_id UUID REFERENCES organizations(id)` to `patients`, `appointments`, and `encounters`.
  2. Backfill `organization_id` from existing `practice_id`:
     ```sql
     UPDATE patients p
     SET organization_id = pr.organization_id
     FROM practices pr
     WHERE p.practice_id = pr.id AND p.organization_id IS NULL;
     ```
  3. Create the `patient_practices` membership bridge table:
     ```sql
     CREATE TABLE IF NOT EXISTS patient_practices (
       id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
       organization_id UUID NOT NULL REFERENCES organizations(id),
       patient_id UUID NOT NULL REFERENCES patients(id) ON DELETE CASCADE,
       practice_id UUID NOT NULL REFERENCES practices(id),
       is_primary BOOLEAN DEFAULT FALSE,
       admitted_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
       UNIQUE (patient_id, practice_id)
     );
     ```
  4. Seed initial `patient_practices` rows from current `patients.practice_id`.

### Phase DB-2: Constraints, Foreign Keys & Enterprise EMPI Indexing
* **Objective:** Enforce referential integrity, prevent orphaned clinic records, and optimize high-throughput search queries.
* **Actions:**
  1. Apply `ALTER TABLE patients ALTER COLUMN organization_id SET NOT NULL;`.
  2. Apply `ALTER TABLE appointments ALTER COLUMN organization_id SET NOT NULL;`.
  3. Apply `ALTER TABLE encounters ALTER COLUMN organization_id SET NOT NULL;`.
  4. Create composite performance indices:
     ```sql
     -- Enterprise EMPI fast patient search
     CREATE INDEX IF NOT EXISTS idx_patients_org_lookup 
       ON patients (organization_id, LOWER(last_name), LOWER(first_name), date_of_birth);

     CREATE INDEX IF NOT EXISTS idx_patients_org_patient_number 
       ON patients (organization_id, patient_number);

     -- Isolated practice-level daily operations
     CREATE INDEX IF NOT EXISTS idx_appointments_practice_date 
       ON appointments (practice_id, appointment_date, status);

     -- Longitudinal patient encounter timeline
     CREATE INDEX IF NOT EXISTS idx_encounters_patient_timeline 
       ON encounters (patient_id, service_date DESC, practice_id);

     -- Cross-clinic provider availability collision guard
     CREATE INDEX IF NOT EXISTS idx_appointments_provider_conflict 
       ON appointments (provider_id, appointment_date, start_time, end_time)
       WHERE status NOT IN ('cancelled', 'rescheduled');
     ```

### Phase DB-3: Scoped Database Views & Row-Level Security (RLS)
* **Objective:** Provide zero-leak abstraction layers for legacy queries while enabling optional PostgreSQL Row-Level Security.
* **Actions:**
  1. Create `v_practice_roster`:
     ```sql
     CREATE OR REPLACE VIEW v_practice_roster AS
     SELECT p.*, pp.practice_id AS active_practice_id, pp.is_primary
     FROM patients p
     JOIN patient_practices pp ON p.id = pp.patient_id;
     ```
  2. Create `v_org_patient_search`:
     ```sql
     CREATE OR REPLACE VIEW v_org_patient_search AS
     SELECT p.id, p.organization_id, p.patient_number, p.first_name, p.last_name, 
            p.date_of_birth, p.gender, p.phone, p.email,
            ARRAY_AGG(pp.practice_id) AS enrolled_practice_ids
     FROM patients p
     LEFT JOIN patient_practices pp ON p.id = pp.patient_id
     GROUP BY p.id;
     ```

### Phase DB-4: Three-Tier Parity Certification
* **Objective:** Ensure Schema Version **139** deploys cleanly across DEV, INT, and PROD with row-for-row parity.
* **Actions:**
  1. Apply DDL migration to DEV (`pfo-postgres:5432/claimsprocessing`).
  2. Execute `pfo-int.ps1 stage -CopyDb` to sync to INT (`claimsprocessing_int`).
  3. Certify INT automated integration tests.
  4. Promote to Cloud SQL PROD via `node bin/copy-db-local-to-cloud.mjs --apply` and verify table counts across all 763 public tables.

---

# PART V: Code Implementation & API Engineering Roadmap

## 14. Phased Code Engineering Roadmap

```
┌────────────────────────────────────────────────────────────────────────┐
│ PHASE CODE-1: Auth & RequestContext Hardening                          │
│ - RequestContext.script, RequestAuth.script, PracticeScope.script      │
│ - Dual-claim JWT validation: org_id + active_practice_id               │
└───────────────────────────────────┬────────────────────────────────────┘
                                    │
┌───────────────────────────────────┴────────────────────────────────────┐
│ PHASE CODE-2: Patient Directory & Enterprise EMPI Search API           │
│ - PatientRoutes.script: Default practice filter vs ?scope=organization │
│ - Cross-practice patient admission endpoint                            │
└───────────────────────────────────┬────────────────────────────────────┘
                                    │
┌───────────────────────────────────┴────────────────────────────────────┐
│ PHASE CODE-3: Scheduling Engine & Cross-Clinic Collision Guard         │
│ - AppointmentRoutes.script: Practice-scoped bookings                   │
│ - Multi-clinic provider schedule conflict detection query              │
└───────────────────────────────────┬────────────────────────────────────┘
                                    │
┌───────────────────────────────────┴────────────────────────────────────┐
│ PHASE CODE-4: Kanban Board Isolation & WebSocket Partitioning          │
│ - workflow-runtime.js, kanban-board-core.js, KanbanRoutes.script       │
│ - Strict practiceId filtering & isolated WebSocket broadcast channels  │
└───────────────────────────────────┬────────────────────────────────────┘
                                    │
┌───────────────────────────────────┴────────────────────────────────────┐
│ PHASE CODE-5: Patient Chart Timeline & Clinical Badging Engine         │
│ - EncounterRoutes.script, patient-chart-cf.js                          │
│ - Longitudinal timeline with clinic color-coding & write-lockout       │
└────────────────────────────────────────────────────────────────────────┘
```

### Phase CODE-1: Auth & RequestContext Hardening
* **Files:** `RequestContext.script`, `RequestAuth.script`, `PracticeScope.script`.
* **Changes:**
  - Token claims carry `org_id` and the user's `practice_ids` entitlement array.
  - When switching practices (`POST /api/auth/switch-practice`), the server verifies that the requested `practiceId` is contained in `user.practice_ids`.
  - `RequestContext.establishedPracticeId()` resolves the active practice; `RequestContext.organizationId()` resolves the enterprise parent.

### Phase CODE-2: Patient Directory & Enterprise EMPI Search API
* **File:** `PatientRoutes.script`.
* **Changes:**
  - **Daily Practice Roster (`GET /api/patients`):** Preserves existing scoped behavior. Receptionists at Oasis only see patients associated with Oasis.
  - **Enterprise Search (`GET /api/patients?search=Vance&scope=organization`):**
    ```java
    boolean enterpriseSearch = "organization".equalsIgnoreCase(requestedScope) && searchKeyword != null && !searchKeyword.trim().isEmpty();

    if (enterpriseSearch) {
        whereClause = "ORGANIZATION_ID = '" + com.claimsprocessing.util.SqlSafe.lit(orgId) + "' "
                    + "AND (LOWER(FIRST_NAME) LIKE '%" + safeKeyword + "%' OR LOWER(LAST_NAME) LIKE '%" + safeKeyword + "%' OR PATIENT_NUMBER = '" + safeKeyword + "') "
                    + "AND COALESCE(IS_ACTIVE, true) = true";
    } else {
        whereClause = "PRACTICE_ID = '" + safeActivePracticeId + "' AND COALESCE(IS_ACTIVE, true) = true";
    }
    ```
  - **Admit to Clinic Endpoint (`POST /api/patients/{id}/admit`):** Adds the existing patient to `patient_practices` for the current clinic without duplicating their demographic record.

### Phase CODE-3: Scheduling Engine & Cross-Clinic Collision Guard
* **File:** `AppointmentRoutes.script`.
* **Changes:**
  - Creating appointments (`POST /api/appointments`) requires `practice_id` matching active session.
  - Before confirming, executes an organization-wide provider availability check:
    ```sql
    SELECT a.id, p.name AS practice_name, a.start_time, a.end_time
    FROM appointments a
    JOIN practices p ON a.practice_id = p.id
    WHERE a.provider_id = ?::uuid
      AND a.appointment_date = ?::date
      AND a.status NOT IN ('cancelled', 'rescheduled')
      AND (a.start_time, a.end_time) OVERLAPS (?::time, ?::time);
    ```
  - If a collision exists, rejects with HTTP 409 `PROVIDER_CONFLICT` indicating the provider is already booked at sister clinic *ReCenter Medical*.

### Phase CODE-4: Kanban Board Isolation & WebSocket Partitioning
* **Files:** `kanban-board-core.js`, `workflow-runtime.js`, `KanbanRoutes.script`.
* **Changes:**
  - Strict enforcement of `GET /api/workflow/board?practiceId=<activePracticeId>`.
  - WebSocket/SSE live update channels partitioned by room: `ws://host/api/workflow/stream?practiceId=<activePracticeId>`.
  - Arrival events stamped with `practice_id` reset the Visit Clock (`0m / 0:00`) strictly on the active clinic board.

### Phase CODE-5: Patient Chart Timeline & Clinical Badging Engine
* **Files:** `EncounterRoutes.script`, `patient-chart-cf.js`.
* **Changes:**
  - `GET /api/patients/{id}/chart` returns all encounters under the patient's `organization_id`.
  - Each encounter payload includes:
    - `practiceId`, `practiceName` ("ReCenter Oasis", "ReCenter Medical")
    - `practiceType` (`aesthetic_cash`, `clinical_insurance`)
    - `badgeColor` (`#7c3aed` purple for Oasis, `#2563eb` blue for Medical)
    - `canEdit` (boolean: true only if `encounter.practice_id == session.activePracticeId`)
  - If an encounter from a sister practice is opened, writes an audit row to `AUDIT_LOG` with `is_cross_practice = true`.

---

# PART VI: Navigation Architecture & UI Impact

## 15. Global Header Clinic Switcher (`sidebar.js`)

A persistent **Clinic Switcher Pill** is embedded directly in the top global navigation bar across all views:

```
┌────────────────────────────────────────────────────────────────────────────────────────────────────────┐
│ [PFO Logo]  [📍 Active Clinic: ✨ ReCenter Oasis (Aesthetics) ▼]           [Theme] [Jennie Henault (RN)]│
└────────────────────────────────────────────────────────────────────────────────────────────────────────┘
```

1. **Visual State & Behavior:**
   - Displays the clinic icon, clinic name, and operational specialty tag.
   - For multi-entitled users (e.g. Dr. Marchand, Jennie Henault), clicking the pill opens a quick dropdown:
     - `✨ ReCenter Oasis — Aesthetic Medicine & Cash Wellness`
     - `🩺 ReCenter Medical — Clinical Medicine & Dermatology`
     - `📊 Executive Multi-Clinic Overview (Aggregated View)`
   - Single-clinic staff (e.g. medical-only billing specialists or spa-only estheticians) see a static pill with no dropdown.
2. **Instant Hot-Switching (0ms Lag):**
   - Selecting a clinic fires `POST /api/auth/switch-practice`.
   - Updates `sessionStorage.setItem('activePracticeId', id)` and `localStorage.setItem('practiceId', id)`.
   - Seamlessly re-queries the current page context without requiring a full browser logout/login.

---

## 16. Canonical Sidebar Zones Dynamic Adaptation

The 4 canonical sidebar zones (`Today`, `EHR`, `System`, `Deprecated`) dynamically adjust their menu items and clinical templates based on the active practice type:

```
┌────────────────────────────────────────────────────────────────────────┐
│                        CANONICAL SIDEBAR ZONES                         │
├───────────────────────────────────┬────────────────────────────────────┤
│ WHEN SWITCHED TO RECENTER OASIS   │ WHEN SWITCHED TO RECENTER MEDICAL  │
├───────────────────────────────────┼────────────────────────────────────┤
│ 1. TODAY (`id: "today"`)          │ 1. TODAY (`id: "today"`)           │
│    - Dashboard (Aesthetic KPIs)   │    - Dashboard (Clinical RVU KPIs) │
│    - Kanban (12-Lane Aesthetic)   │    - Kanban (12-Lane Medical)      │
│    - Check-In CF (Cosmetic)       │    - Check-In CF (Insurance Card)  │
│    - Checkout CF (POS Terminal)   │    - Checkout CF (Copay/Co-ins)    │
│    - POS Order Entry CF (Packages)│    - Superbill CF (ICD-10 / CPT)   │
├───────────────────────────────────┼────────────────────────────────────┤
│ 2. EHR (`id: "clinical"`)         │ 2. EHR (`id: "clinical"`)          │
│    - Face Dose Diagram (#cfFace)  │    - Clinical SOAP Notes           │
│    - Aesthetic Injection Log      │    - Diagnostic Lab Orders         │
│    - Photo Series Before/After    │    - Biopsy Specimen Tracking      │
│    - Good Faith Exam (GFE) Tracker│    - e-Prescribing (DUR Check)     │
├───────────────────────────────────┼────────────────────────────────────┤
│ 3. SYSTEM (`id: "system"`)        │ 3. SYSTEM (`id: "system"`)         │
│    - All Forms CF                 │    - All Forms CF                  │
│    - CF Editor                    │    - CF Editor                     │
│    - InterOpPulse™ (FHIR Export)  │    - InterOpPulse™ (EDI 837P)      │
│    - RiskLens™                    │    - RiskLens™                     │
├───────────────────────────────────┼────────────────────────────────────┤
│ 4. DEPRECATED (`id: "deprecated"`)│ 4. DEPRECATED (`id: "deprecated"`) │
│    - Work Queue (Cash Balances)   │    - Work Queue (EDI Claims Scrub) │
│    - Tracking Board CF            │    - Tracking Board CF             │
│    - Office Visits (Legacy)       │    - Office Visits (Legacy)        │
└───────────────────────────────────┴────────────────────────────────────┘
```

---

## 17. Patient Chart Navigation (`patient-chart-cf.html`)

Inside the patient chart workstation:

```
┌────────────────────────────────────────────────────────────────────────────────────────┐
│ ELENA VANCE (DOB: 04/12/1988 · ID: WZJ7A0)                                            │
│ [Active Practice Persona: ✨ ReCenter Oasis]                                           │
├────────────────────────────────────────────────────────────────────────────────────────┤
│ LAYER 1: SHARED ENTERPRISE SAFETY & DEMOGRAPHICS (Always Visible)                      │
│ - Demographics: Mobile, Email, Emergency Contact, Portal Account                       │
│ - Safety Alerts: ⚠️ Severe Lidocaine Anaphylaxis · Accutane History · NKDA             │
│   (Synchronized organization-wide: Medical clinician and Oasis injector both see this) │
├────────────────────────────────────────────────────────────────────────────────────────┤
│ LAYER 2: PRACTICE-PERSONA SPECIFIC CLINICAL WORKSTATION                                │
│                                                                                        │
│ [Filter Timeline: ● ReCenter Oasis Only | ○ All Encounters | ○ ReCenter Medical Only]  │
│                                                                                        │
│ ✨ RECENTER OASIS ENCOUNTERS & TOOLS:                                                  │
│ - Button: [+ New Encounter] ➔ Launches Aesthetic Facial Injection Form                 │
│ - Tooling: 2D Face Dose Diagram (#cfFaceDoseDiagram), Botox Unit History               │
│ - Media: Before/After Aesthetic Photo Gallery                                         │
│ - Balances: Cosmetic Cash Packages & Prepaid Syringes                                  │
│                                                                                        │
│ (ReCenter Medical SOAP notes & biopsy results are tucked under "All Encounters" tab)   │
└────────────────────────────────────────────────────────────────────────────────────────┘
```

- **Layer 1: Shared Enterprise Safety Profile:** Demographics and severe allergies/contraindications are always visible regardless of active clinic persona.
- **Layer 2: Practice-Persona Workstation:** Tooling, defaults, and `+ New Encounter` forms adapt directly to the dropdown persona.
- **Longitudinal Filter Bar:** Clinicians toggle between `[All Encounters]`, `[Oasis Only]`, and `[Medical Only]` with write-lockout preventing cross-clinic alteration.

---

## 18. Patient Portal Navigation (`practiceforceone.net/portal`)

When patients log into the self-service web portal:

```
┌────────────────────────────────────────────────────────────────────────────────────────┐
│                              RECENTER MEDICAL & WELLNESS                               │
│                         Welcome back, Elena Vance (ID: WZJ7A0)                         │
├───────────────────────────────────────────┬────────────────────────────────────────────┤
│        🏛️ RECENTER OASIS                  │        🏛️ RECENTER MEDICAL                 │
│      (Aesthetics & Wellness)              │      (Clinical & Dermatology)              │
│                                           │                                            │
│  [📅 Book Aesthetic Injection / Laser]    │  [📅 Book Skin Check / Clinical Visit]     │
│  [💉 View Botox Unit & Filler History]    │  [🧪 View Laboratory & Biopsy Results]     │
│  [💳 Aesthetic Packages & Memberships]    │  [📄 Insurance Statements & EOBs]          │
│  [📸 Before & After Photo Gallery]        │  [💊 Request Prescription Refill]          │
├───────────────────────────────────────────┴────────────────────────────────────────────┤
│  SHARED HEALTH PROFILE: [Allergies: NKDA] · [Emergency Contact: Active] · [Payment Card]│
└────────────────────────────────────────────────────────────────────────────────────────┘
```

- **Dual Service Selection:** Clear separation of aesthetic booking menus from medical appointment types prevents patient booking errors.
- **Unified Profile Management:** Demographic updates, emergency contacts, and card-on-file billing tokens synchronize automatically across both facilities.

---

# PART VII: Implementation Action Plan & Strategic Value

## 19. Implementation Action Plan & Milestone Checklist

| Phase | Milestone | Primary Deliverable | Target System |
| :--- | :--- | :--- | :--- |
| **Phase 1** | **Database Schema Migration** | Execute `V139__organization_patient_unification.sql`. Add `organization_id` to `patients`, `appointments`, and `encounters`. Verify row-for-row parity across 763 tables. | DEV ➔ INT ➔ PROD |
| **Phase 2** | **Backend Scoping Enhancements** | Update `PatientRoutes.script` to allow enterprise search across `organization_id`. Add cross-practice provider double-booking validation in `AppointmentRoutes.script`. | `jac2024/app/com/claimsprocessing/util/` |
| **Phase 3** | **Encounter Timeline Badging** | Update `EncounterRoutes.script` and `patient-chart-cf.js` to return and render color-coded practice badges on the longitudinal chart timeline. | UI / Workstation |
| **Phase 4** | **Header Practice Switcher** | Implement persistent clinic switcher pill in `sidebar.js`. Synchronize with backend session claims. | Global Navigation |
| **Phase 5** | **Patient Portal Routing** | Deploy dual-clinic selector tiles on `practiceforceone.net/portal`. | Patient Portal |
| **Phase 6** | **Legal & Policy Verification** | Execute corporate Affiliated Covered Entity (ACE) documentation and Joint Notice of Privacy Practices (`REG-SCR-18`). | Compliance / Legal |

---

## 20. Conclusion & Strategic Value

By establishing **Organization (`organization_id`) as the HIPAA ACE and Patient Identity Boundary** while maintaining **Practice (`practice_id`) as the Operational, Scheduling, Kanban, and Billing Boundary**, PracticeForceOne achieves the gold standard of enterprise healthcare engineering:

1. **For the Patient:** A frictionless, single-login experience—one portal account, one card on file, one joint privacy disclosure, and seamless continuity of clinical care.
2. **For Front-Desk Coordinators:** Zero clutter—Oasis receptionists only see aesthetic appointments and waiting suites; Medical receptionists only see clinical dermatology queues.
3. **For Clinicians:** Complete clinical safety awareness—allergies and contraindications are enterprise-wide, while chart notes are neatly partitioned by practice badges with full write-protection.
4. **For Private Equity & MSO Leadership:** Proven institutional scalability capable of adding satellite locations in under 48 hours, commanding top-tier **12x–16x EBITDA** enterprise valuation.
