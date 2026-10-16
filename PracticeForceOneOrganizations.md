# PracticeForceOne Multi-Practice Enterprise Architecture
## Business, Legal, Database, and Codebase Deep Dive for Dual-Clinic Operations

**Document Title:** Multi-Practice Organizational Architecture & Dual-Clinic Operating Model  
**Wiki Page:** `PracticeForceOneOrganizations.md`  
**Governing Organization:** ReCenter Medical & Wellness, LLC (`organization_id`)  
**Operating Clinics:**
1. **ReCenter Oasis** — Aesthetic Medicine, Injectables, Lasers & Cash-Pay Wellness (`practice_id_oasis`)
2. **ReCenter Medical** — Clinical Medicine, Dermatology, Biopsies & Insurance Billing (`practice_id_med`)  
**Architecture Classification:** Enterprise Multi-Tenant / Sibling Practice Partitioning under HIPAA Affiliated Covered Entity (ACE)  
**Schema Target Version:** PostgreSQL Schema Version 139  

---

## 1. Executive Summary & The Architectural Invariant

The core architectural requirement for multi-clinic operations in PracticeForceOne (PF1) is:

> **A Single Unified Patient Identity (EMPI) Paired with Strict Operational Isolation for Scheduling, Kanban Boards, Clinical Encounters, and Financial Billing.**

A patient (e.g., *Elena Vance*) must have **one unified identity** across the enterprise:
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

## 2. Comprehensive Business & Legal Assessment

Operating two distinct clinics under a single corporate umbrella requires strict adherence to corporate structuring, Corporate Practice of Medicine (CPOM) doctrines, tax regulations, and clinical supervision laws.

### A. Corporate Entity Structuring & CPOM Compliance

Most US states (including California, Texas, New York, and Illinois) enforce the **Corporate Practice of Medicine (CPOM)** doctrine, prohibiting non-physicians or standard commercial business entities from employing physicians or directly practicing clinical medicine.

To remain fully compliant while scaling, the recommended corporate structure is a **Management Services Organization (MSO) Model**:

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

1. **ReCenter MSO, LLC:** Holds the corporate Master Services Agreement (MSA), software licenses, leases, marketing assets, and administrative overhead.
2. **ReCenter Medical, P.C. (or P.A. / PLLC):** 100% owned by a licensed physician (e.g., Dr. Marchand). Holds the clinical malpractice policy, Medicare/commercial payer credentialing, National Provider Identifiers (Type 1 individual NPI and Type 2 organization NPI), and clinical bank accounts.
3. **ReCenter Oasis, LLC:** Operating entity handling elective aesthetic services, cash-pay cosmetic procedures, and retail skincare products. Operates under an established Medical Director oversight agreement.

### B. Financial Segregation & Revenue Cycle Management

Co-mingling cash-pay wellness transactions with insurance receivables creates catastrophic accounting errors, audit penalties, and sales tax compliance failures.

| Dimension | ReCenter Oasis (Aesthetics) | ReCenter Medical (Clinical) |
| :--- | :--- | :--- |
| **Payer Model** | 100% Cash-Pay, Membership, CareCredit | Third-Party Commercial Payers, Medicare, Self-Pay |
| **Merchant Processing** | Stripe / Square Terminal POS integration | Healthcare Clearinghouse (Change Healthcare / Waystar / Availity) |
| **Billing Formats** | POS itemized receipts, cosmetic quotes | HIPAA EDI 837P Professional Claims & 835 Remittances |
| **Tax Identification** | Oasis FEIN & State Sales Tax Registration | Medical P.C. FEIN & State Professional Entity ID |
| **NPI Requirements** | Optional for cash-pay; used for Medical Director | Mandatory Type 1 (Individual) + Type 2 (Group NPI) |
| **Sales Tax Handling** | **Taxable:** Retail cosmeceuticals, OTC skincare, retail retail products subject to state/local sales tax. | **Tax-Exempt:** Medical consultations, skin cancer screenings, biopsies, and medically necessary treatments. |
| **Bank Accounts** | Oasis Operating Account & Cash Depository | Medical P.C. Operating Account & Lockbox |

**PF1 Architectural Enforcement:**
- Each practice in PF1 has its own `billing_configuration` row storing distinct merchant tokens, fee schedules, sales tax rules, and clearinghouse credentials.
- Checkout in Oasis directs funds directly to the Oasis merchant gateway.
- Checkout in Medical generates a claim queue entry for EDI 837P generation.

### C. Staff Credentialing, Licensing, and Supervision Tiers

Both clinics operate with overlapping personnel who possess different legal scopes of practice depending on the room they enter:

1. **Good Faith Exam (GFE / Rule 18 Oversight):**
   - In aesthetic medicine, before a Registered Nurse (RN) or Esthetician may inject neurotoxin or filler, a licensed physician (MD/DO) or Advanced Practice Registered Nurse (APRN/NP/PA) must perform an initial **Good Faith Exam (GFE)** establishing medical clearance.
   - PF1 tracks the GFE timestamp directly on the patient's master record. The Oasis workstation blocks injection charting if a valid GFE is not on file within the past 12 months.
2. **Medical Supervision & Incident-To Billing:**
   - In ReCenter Medical, services billed to commercial payers under "incident-to" rules require direct physician presence on-premises.
   - PF1 binds the supervising provider's Type 1 NPI to the encounter prior to claim packaging.
3. **Cross-Facility Malpractice & Staff Scheduling:**
   - A Registered Nurse working Tuesday at Oasis (Aesthetic Injector) and Wednesday at Medical (Clinical Triage Nurse) operates under separate clinical malpractice endorsements.
   - PF1's multi-practice provider schedule blocks prevent cross-facility scheduling collisions while logging distinct provider roles per clinic.

### D. Private Equity & MSO Valuation Multipliers (EBITDA Impact)

When healthcare practices seek private equity investment, debt recapitalization, or MSO roll-up partnerships, enterprise software architecture directly impacts the valuation multiple:

```
┌─────────────────────────────────────────────────────────────┐
│  FRAGMENTED SILOS (Two Separate Systems)                    │
│  - Oasis on Aesthetic Record / Zenoti; Medical on eClinical │
│  - Fragmented patient rosters, duplicate marketing spend    │
│  - Cross-referral leakage (aesthetics patients not captured │
│    for dermatology; medical patients not captured for spas) │
│  ➔ Private Equity Valuation: 6.0x – 8.5x EBITDA             │
└─────────────────────────────────────────────────────────────┘
                              ▼
┌─────────────────────────────────────────────────────────────┐
│  UNIFIED PRACTICEFORCEONE ENTERPRISE ARCHITECTURE           │
│  - Single DB, Unified EMPI, Isolated Operational Queues     │
│  - Automated internal cross-referral tracking               │
│  - Consolidated executive financial reporting across clinics │
│  - Rapid clinic replication (< 48h to onboard Clinic #3)    │
│  ➔ Private Equity Valuation: 12.0x – 16.0x EBITDA           │
└─────────────────────────────────────────────────────────────┘
```

A unified database with partitioned operating practices yields an estimated **40% to 100% premium** in enterprise value during MSO recapitalization by proving scalable unit economics and frictionless expansion.

---

## 3. Regulatory & HIPAA Compliance Architecture

### A. The Affiliated Covered Entity (ACE) Designation (45 CFR § 164.105(b))

Under federal HIPAA regulations, legally separate covered entities that are under **common corporate ownership or control** may designate themselves as a single **Affiliated Covered Entity (ACE)**:

1. **Legal Effect:**
   - ReCenter Oasis, LLC and ReCenter Medical, P.C. designate themselves as the *ReCenter Affiliated Covered Entity*.
   - Because they are an ACE, sharing Protected Health Information (PHI) for Treatment, Payment, and Health Care Operations (TPO) **does not require a Business Associate Agreement (BAA)** between the sister clinics.
   - It eliminates the requirement for HIPAA authorizations when transferring clinical chart history, allergies, and patient records between Oasis and Medical.
2. **Single Joint Notice of Privacy Practices (NPP):**
   - The patient signs a single electronic Joint Notice of Privacy Practices (`REG-SCR-18`) upon first onboarding.
   - The NPP expressly informs the patient that ReCenter Medical and ReCenter Oasis operate under a unified health record system to maximize clinical safety, emergency drug-interaction checking, and continuity of care.

### B. The "Minimum Necessary" Rule vs. Emergency Clinical Safety

HIPAA Privacy Rule (45 CFR § 164.502(b)) mandates that workforce members access only the "minimum necessary" PHI required to perform their duties.

PF1 balances Minimum Necessary with Clinical Patient Safety:
- **Baseline Clinical Lists (Shared for Safety):**
  - Severe allergies (e.g., Lidocaine, topical anesthetics, latex, egg protein/albumin in Dysport).
  - Current medications (e.g., blood thinners, Accutane/Isotretinoin, immunosuppressants).
  - Contraindications (e.g., active keloid scarring, neuromuscular disorders, pregnancy/lactation).
  - *Rationale:* If a patient is diagnosed with an active skin infection or prescribed anticoagulants at ReCenter Medical, an injector at ReCenter Oasis **must** see this alert to prevent chairside vascular occlusion, hematoma, or infection.
- **Detailed Clinical Notes (Restricted by Role):**
  - **Aesthetic Estheticians & RNs:** Access is scoped by default to Oasis encounters, aesthetic photo series, and consent forms. Medical dermatology SOAP notes can be viewed in read-only summary mode if authorized.
  - **Physicians & Mid-Levels (MD, DO, NP, PA):** Unrestricted longitudinal chart access across both practices.
  - **Front-Desk Staff:** Scoped strictly to appointment scheduling and demographic confirmation for their active clinic.

### C. HIPAA Audit Logging & Access Provenance (§ 164.312(b))

Under PF1’s audit framework (`AUDIT_LOG`), every query, single-record read, update, or deletion captures:
```json
{
  "timestamp": "2026-10-16T14:30:00Z",
  "userId": "usr_99812",
  "userRole": "aesthetic_injector",
  "orgId": "recenter-org-uuid",
  "activePracticeId": "recenter-oasis-uuid",
  "accessedPatientId": "pat_elena_vance",
  "targetEncounterPracticeId": "recenter-med-uuid",
  "eventCategory": "phi_access",
  "isCrossPracticeAccess": true,
  "justification": "treatment_safety_review"
}
```
If an aesthetic injector views a medical encounter from sister clinic ReCenter Medical, the system logs a `cross_practice_phi_access` audit event with non-repudiation guarantees.

---

## 4. Operational Domain Separation Matrix

The following matrix defines how data and workflows are partitioned or unified across the platform:

| Domain | Scope Level | Unification State | Architectural Mechanism |
| :--- | :--- | :--- | :--- |
| **Enterprise Patient Pool (EMPI)** | `organization_id` | **Unified** | Single record in `patients`, single `patient_number`, deduplication by SSN-4 / Name / DOB. |
| **Safety, Allergies & Warnings** | `organization_id` | **Unified** | `patient_allergies` and contraindications broadcast across all clinics in the organization. |
| **Patient Portal Account** | `organization_id` | **Unified** | Single login at `practiceforceone.net/portal`. Unified documents and messaging center. |
| **Front-Desk Scheduling** | `practice_id` | **Strictly Isolated** | Calendars display only the active clinic’s treatment suites/rooms and service menus. |
| **Kanban Operations** | `practice_id` | **Strictly Isolated** | `GET /api/workflow/board?practiceId=...` scopes live lobby and rooming lanes strictly to today's arrivals. |
| **Encounter Authoring** | `practice_id` | **Strictly Isolated** | Encounters carry `practice_id`. An Oasis user cannot write or sign a Medical encounter. |
| **Encounter History (Chart Timeline)** | `organization_id` | **Contextual Visibility** | Single timeline displaying all visits, badged with practice colors (`[OASIS]`, `[MEDICAL]`). |
| **Inventory & Drug Vaults** | `practice_id` | **Strictly Isolated** | Lot numbers, unit vials, expiration dates, and physical vaults are locked to facility location. |
| **Superbills & POS Billing** | `practice_id` | **Strictly Isolated** | Cash-pay POS receipts (Oasis) vs. EDI 837P insurance claims (Medical) run on separate pipelines. |
| **Staff & User Access** | `organization_id` | **Role-Partitioned** | `users.practice_ids` array determines which clinics a user is authorized to switch into. |

---

## 5. Deep Dive: Scheduling Isolation Without Co-Mingling

### The Problem
A shared patient (*Elena Vance*) books an aesthetic lip filler appointment at ReCenter Oasis on Tuesday morning, and a clinical skin cancer screening at ReCenter Medical on Friday afternoon. If the appointment schedules co-mingle:
1. Receptionists at Oasis see medical slots cluttering their aesthetic suite calendar.
2. Aesthetic booking options (e.g. 15-minute Dysport touch-up) appear in the medical clinic's booking options.
3. Providers working across both facilities risk being double-booked at the same time in two different physical locations.

### Technical Solution & Workflow Rules

```
                      PATIENT SELF-SCHEDULING PORTAL
                   (https://practiceforceone.net/portal)
                                     │
                 ┌───────────────────┴───────────────────┐
                 ▼                                       ▼
       [Book ReCenter Oasis]                   [Book ReCenter Medical]
   (Aesthetics & Wellness Menu)             (Clinical Dermatology Menu)
                 │                                       │
                 ▼                                       ▼
  - Select Treatment Suite 1–4            - Select Exam Rooms 1–4
  - Select Injector / Esthetician         - Select Dermatologist / PA
  - Deposit / Card-on-File Captured       - Insurance Card Verified
                 │                                       │
                 ▼                                       ▼
     `appointments` Table                    `appointments` Table
  (practice_id = oasis_uuid)              (practice_id = med_uuid)
```

1. **Facility Location Binding (`practice_locations`):**
   - Treatment rooms are child entities of `practice_locations`, which strictly belong to a single `practice_id`:
     - *Oasis Rooms:* Laser Suite 1, Injectable Suite 2, Aesthetic Suite 3, Quiet Lounge.
     - *Medical Rooms:* Exam Room 1, Exam Room 2, Exam Room 3, Minor Surgery Suite.
   - The calendar UI filters the room dropdown exclusively by the active `practice_id`.
2. **Provider Multi-Clinic Availability Partitioning:**
   - When a provider (e.g., Dr. Marchand) practices at both clinics, their availability is stored in `provider_practice_schedules`:
     - *Oasis Availability:* Tuesdays & Thursdays, 09:00–17:00.
     - *Medical Availability:* Mondays & Wednesdays, 08:30–16:30.
   - **Cross-Clinic Double-Booking Guard:** When creating an appointment in either practice, the backend validation query checks for provider conflicts across the entire `organization_id`:
     ```sql
     SELECT id, practice_id, start_time, end_time 
     FROM appointments 
     WHERE provider_id = :providerId 
       AND status NOT IN ('cancelled', 'rescheduled')
       AND start_time < :requestedEnd 
       AND end_time > :requestedStart;
     ```
     If Dr. Marchand has a medical biopsy scheduled at Medical from 10:00 to 10:30, the Oasis calendar renders that slot as **"Provider Busy (Off-Site)"** without revealing the medical patient's name or reason for visit to aesthetic staff.

---

## 6. Deep Dive: 12-Lane Kanban Board Scoping

### The Problem
The 12-Lane Kanban Board represents the physical operational heartbeat of the clinic:
- Lane 1: Scheduled Today
- Lane 2: Intake Incomplete (Registration Blockers)
- Lane 3: Intake Complete
- Lane 4: Screening Hold (Contraindications)
- Lane 5: Arrived / Lobby Waiting
- Lane 6: Lobby Dwell Elapsed
- Lane 7: Rooming In Progress
- Lane 8: Chairside / In-Suite (Provider In-Room)
- Lane 9: Encounter Documented
- Lane 10: Checkout / Superbill Ready
- Lane 11: Payment Complete
- Lane 12: Departed

If cards from ReCenter Medical appear on the ReCenter Oasis board:
- The Oasis lobby coordinator sees medical patients in their queue who are sitting in a completely different building or room.
- The **Visit Clock (0m / 0:00)** computes dwell times across the wrong staff.
- Front-desk throughput KPIs become meaningless.

### Technical Enforcement
1. **Strict Active Practice Query Parameter:**
   - The Kanban board fetches data via:
     `GET /api/workflow/board?practiceId=<active_practice_id>`
   - The server validates that `active_practice_id` matches the user's authenticated session (via `PracticeScope.script`).
   - The SQL query joins `appointments` and `encounters` filtered strictly by `practice_id`:
     ```sql
     SELECT a.*, e.id AS encounter_id, e.status AS encounter_status, p.first_name, p.last_name, p.patient_number
     FROM appointments a
     JOIN patients p ON a.patient_id = p.id
     LEFT JOIN encounters e ON e.appointment_id = a.id
     WHERE a.practice_id = :trustedPracticeId
       AND a.appointment_date = CURRENT_DATE
       AND a.status != 'cancelled'
     ORDER BY a.start_time ASC;
     ```
2. **Physical Arrival Event Isolation:**
   - When Elena Vance arrives at ReCenter Oasis for her 10:00 AM filler visit, the receptionist clicks **"Arrived"**.
   - This fires an arrival event stamped with `practice_id = recenter-oasis-uuid`.
   - The Oasis card transitions to Lane 5 (*Arrived*), and the Visit Clock resets to `0m`.
   - If Elena has a follow-up medical visit at ReCenter Medical on Friday, her Medical record remains in Lane 1 (*Scheduled*) for Friday and never triggers on the Oasis board.

---

## 7. Deep Dive: Patient Chart Encounters — Separation vs. Longitudinal Visibility

### The Clinical Requirement
Clinicians must have complete clinical safety awareness (allergies, prior procedures, neurotoxin history) without administrative chaos or billing contamination.

### A. Physical Data Separation (Writing & Modifying)
1. **Encounter Ownership Lockdown:**
   - Every encounter row in `encounters` contains immutable references: `id`, `organization_id`, `practice_id`, `patient_id`, `provider_id`.
   - An encounter can only be edited or signed while the clinician's active session is switched to the encounter's owning `practice_id`.
   - An injector operating in ReCenter Oasis **cannot** modify, append addenda to, or close an encounter originating in ReCenter Medical.
2. **Specialized Clinical Tooling Scoping:**
   - **Oasis Encounter CF:** Loads the 2D Anatomical Vector SVG Facial Dose Map (`#cfFaceDoseDiagram`), FDA DSCSA neurotoxin lot selector, unit-to-syringe reconstitution calculators, and cosmetic package deduction tools.
   - **Medical Encounter CF:** Loads clinical SOAP notes, ICD-10 dermatology code pickers, biopsy specimen site tagging, laboratory requisitions, and e-Prescribing interfaces.

### B. Longitudinal Chart Visibility (Reading & Reviewing)
When Dr. Marchand or an aesthetic injector opens Elena Vance's master chart, they view a unified longitudinal timeline with **Visual Practice Badging**:

```
┌─────────────────────────────────────────────────────────────────────────────────┐
│ ELENA VANCE (DOB: 04/12/1988 · ID: WZJ7A0) · Master Patient Chart               │
│ [Safety Alerts: NKDA · Prior Neurotoxin: Yes · Accutane: Discontinued 2024]     │
├─────────────────────────────────────────────────────────────────────────────────┤
│ Filter Timeline: [● All Encounters] [○ ReCenter Oasis Only] [○ Medical Only]    │
├─────────────────────────────────────────────────────────────────────────────────┤
│                                                                                 │
│ 🟣 2026-10-11 · RECENTER OASIS · AESTHETICS                                    │
│    Provider: Sarah Jenkins, RN (Injector) | Supervising: Dr. Marchand, MD       │
│    Chief Complaint: Glabella & Forehead Rhytids                                │
│    Procedure: Botox Cosmetic (24 Units total: 14U Glabella, 10U Frontalis)      │
│    Lot #: C3490A2 (Exp: 11/2027) | Pinpoint Facial Diagram: Recorded            │
│    Billing: Cash POS · $312.00 Paid (Card on File)                              │
│                                                                                 │
│ 🔵 2026-09-18 · RECENTER MEDICAL · DERMATOLOGY                                 │
│    Provider: Dr. Robert Marchand, MD                                            │
│    Chief Complaint: Irregular pigmented macule, left zygoma                     │
│    Assessment: Dysplastic Nevus (ICD-10 D22.39)                                 │
│    Plan: 2mm punch biopsy performed, specimen sent to Quest Pathology           │
│    Billing: EDI 837P Claim to Aetna Commercial · Status: Adjudicated / Paid     │
│                                                                                 │
└─────────────────────────────────────────────────────────────────────────────────┘
```

1. **Practice Badging:** Every card is color-coded (Purple for Oasis, Blue for Medical) with clinic name, provider credentials, and procedure category.
2. **Clinical Safety Context:** Before an injector places filler in the midface, they immediately observe from the timeline that Dr. Marchand performed a punch biopsy on the left zygoma one month prior. This prevents injecting dermal filler directly into healing surgical tissue.
3. **Role-Based Redaction:** Non-clinical aesthetic staff (e.g., frontend spa concierge) can be restricted to viewing only Oasis entries, maintaining compliance with the Minimum Necessary standard.

---

## 8. Database Schema Assessment & DDL Migrations

### Current Database State (Schema Version 138)
- `organizations`: Exists as top-level entity (`id`, `name`, `tax_id`, `created_at`).
- `practices`: Exists with `organization_id UUID REFERENCES organizations(id)`.
- `appointments`: Contains `practice_id UUID NOT NULL REFERENCES practices(id)`.
- `encounters`: Contains `practice_id UUID NOT NULL REFERENCES practices(id)`, `patient_id`, `provider_id`.
- `users`: Contains `organization_id UUID` and `practice_ids TEXT` / `preferred_practice_id UUID`.
- **`patients` Table Gap:** Currently contains `practice_id UUID NOT NULL`, but **lacks `organization_id`**. This forces patients to belong strictly to a single practice rather than the overarching enterprise organization.

### Proposed Migration: `V139__organization_patient_unification.sql`

```sql
-- ============================================================================
-- Migration V139: Multi-Practice Organization & Patient Pool Unification
-- Target Database: claimsprocessing (DEV), claimsprocessing_int (INT), Cloud SQL (PROD)
-- ============================================================================

BEGIN;

-- 1. Add organization_id to patients table
ALTER TABLE patients 
  ADD COLUMN IF NOT EXISTS organization_id UUID REFERENCES organizations(id);

-- 2. Backfill organization_id on existing patients using their current practice's organization
UPDATE patients p
SET organization_id = pr.organization_id
FROM practices pr
WHERE p.practice_id = pr.id
  AND p.organization_id IS NULL;

-- 3. Enforce NOT NULL constraint once backfilled
ALTER TABLE patients 
  ALTER COLUMN organization_id SET NOT NULL;

-- 4. Retain practice_id on patients as primary_practice_id (home clinic registration)
-- Rename or maintain alias for backwards compatibility
COMMENT ON COLUMN patients.practice_id IS 'Home/originating practice where patient was first registered';

-- 5. Add organization_id to appointments and encounters for multi-tier indexing
ALTER TABLE appointments
  ADD COLUMN IF NOT EXISTS organization_id UUID REFERENCES organizations(id);

UPDATE appointments a
SET organization_id = pr.organization_id
FROM practices pr
WHERE a.practice_id = pr.id
  AND a.organization_id IS NULL;

ALTER TABLE encounters
  ADD COLUMN IF NOT EXISTS organization_id UUID REFERENCES organizations(id);

UPDATE encounters e
SET organization_id = pr.organization_id
FROM practices pr
WHERE e.practice_id = pr.id
  AND e.organization_id IS NULL;

-- 6. Performance Indices for Enterprise EMPI Lookups
CREATE INDEX IF NOT EXISTS idx_patients_org_lookup 
  ON patients (organization_id, LOWER(last_name), LOWER(first_name), date_of_birth);

CREATE INDEX IF NOT EXISTS idx_patients_org_patient_number 
  ON patients (organization_id, patient_number);

CREATE INDEX IF NOT EXISTS idx_appointments_practice_date 
  ON appointments (practice_id, appointment_date, status);

CREATE INDEX IF NOT EXISTS idx_encounters_patient_timeline 
  ON encounters (patient_id, service_date DESC, practice_id);

CREATE INDEX IF NOT EXISTS idx_appointments_provider_conflict 
  ON appointments (provider_id, appointment_date, start_time, end_time)
  WHERE status NOT IN ('cancelled', 'rescheduled');

-- 7. Audit log support for cross-practice PHI access events
ALTER TABLE audit_log
  ADD COLUMN IF NOT EXISTS target_practice_id UUID REFERENCES practices(id),
  ADD COLUMN IF NOT EXISTS is_cross_practice BOOLEAN DEFAULT FALSE;

CREATE INDEX IF NOT EXISTS idx_audit_log_cross_practice 
  ON audit_log (org_id, is_cross_practice, created_at DESC) 
  WHERE is_cross_practice = TRUE;

COMMIT;
```

---

## 9. Codebase & API Architecture Assessment & Concrete Recommendations

### A. Patient Search & Directory API (`PatientRoutes.script`)

#### Current Behavior
Currently, `GET /api/patients` enforces strict single-practice isolation via:
```java
String plScopePredicate = com.claimsprocessing.util.PracticeScope.scopePredicateForActivePractice(plActivePractice, "PRACTICE_ID");
```
If an aesthetic receptionist searches for "Elena Vance", but Elena was initially registered at ReCenter Medical, she is not returned in the search results. This causes front-desk staff to create a duplicate patient record.

#### Recommended Code Change
Support an enterprise search mode (`?scope=organization` or `?crossClinic=true`):
1. **Default Directory View (`GET /api/patients`):** Continues to scope to the active practice directory (`WHERE practice_id = :activePracticeId`) so the daily clinic roster remains clean and uncluttered.
2. **Explicit Enterprise Search (`GET /api/patients?search=Vance&scope=organization`):**
   - Scopes to `WHERE organization_id = :callerOrgId`.
   - Returns the master patient record along with an array of practice memberships.
   - Front-end displays: *"Elena Vance (Registered at ReCenter Medical) — [Admit to ReCenter Oasis]"*.
   - Clicking "Admit" adds Oasis to the patient's active clinic memberships without creating a duplicate database record.

```java
// PatientRoutes.script: Enhanced Query Handling
boolean enterpriseSearch = "organization".equalsIgnoreCase(requestedScope) && searchKeyword != null && !searchKeyword.trim().isEmpty();

if (enterpriseSearch) {
    // Scoped to caller's verified organization
    whereClause = "ORGANIZATION_ID = '" + com.claimsprocessing.util.SqlSafe.lit(orgId) + "' "
                + "AND (LOWER(FIRST_NAME) LIKE '%" + safeKeyword + "%' OR LOWER(LAST_NAME) LIKE '%" + safeKeyword + "%' OR PATIENT_NUMBER = '" + safeKeyword + "') "
                + "AND COALESCE(IS_ACTIVE, true) = true";
} else {
    // Standard daily practice directory
    whereClause = "PRACTICE_ID = '" + safeActivePracticeId + "' AND COALESCE(IS_ACTIVE, true) = true";
}
```

### B. Scheduling API & Provider Conflict Detection (`AppointmentRoutes.script`)

When creating an appointment (`POST /api/appointments`):
1. `practice_id` must match the current active clinic session.
2. The server must validate that the assigned provider does not have an overlapping appointment at **any** clinic within the parent organization.

```java
// Cross-Clinic Provider Availability Check
String conflictSql = "SELECT a.id, p.name AS practice_name "
                   + "FROM appointments a "
                   + "JOIN practices p ON a.practice_id = p.id "
                   + "WHERE a.provider_id = ?::uuid "
                   + "  AND a.status NOT IN ('cancelled', 'rescheduled') "
                   + "  AND a.appointment_date = ?::date "
                   + "  AND (a.start_time, a.end_time) OVERLAPS (?::time, ?::time)";

java.sql.PreparedStatement ps = conn.prepareStatement(conflictSql);
ps.setString(1, requestedProviderId);
ps.setDate(2, java.sql.Date.valueOf(apptDate));
ps.setTime(3, java.sql.Time.valueOf(startTime));
ps.setTime(4, java.sql.Time.valueOf(endTime));
java.sql.ResultSet rs = ps.executeQuery();
if (rs.next()) {
    String conflictPractice = rs.getString("practice_name");
    return jsonHelper.error("PROVIDER_CONFLICT", 
        "Provider is already scheduled at " + conflictPractice + " during this time window.");
}
```

### C. Kanban Board API (`workflow-runtime.js` & `KanbanRoutes.script`)

The 12-Lane Kanban board already utilizes `practiceId` as its primary query parameter.
**Invariant Enforcement:**
- Reject any request to `/api/workflow/board` where `practiceId` is omitted or does not match `RequestContext.establishedPracticeId()`.
- Ensure real-time WebSocket / SSE broadcast channels are partitioned by practice room (`/ws/kanban/{practiceId}`).

### D. Chart Timeline API (`EncounterRoutes.script`)

When fetching a patient's chart history (`GET /api/patients/{id}/chart`):
1. Verify caller has authorization for the patient's `organization_id`.
2. Return encounters grouped with metadata:
   - `practice_id`
   - `practice_name` (e.g. "ReCenter Oasis", "ReCenter Medical")
   - `practice_type` (`aesthetic_cash` vs `clinical_insurance`)
   - `badge_color` (`#7c3aed` purple vs `#2563eb` blue)
   - `is_external_practice` (`true` if not equal to caller's current `activePracticeId`)
3. If `is_external_practice` is true, write a cross-practice access audit record into `AUDIT_LOG`.

---

## 10. UI & Frontend Runtime Engineering Changes

### A. Global Header Practice Switcher (`sidebar.js`)
Currently, `localStorage.getItem('practiceId')` is set manually in `practices.js`.
In the production header:
1. Render a persistent **Practice Switcher Pill** in the top navigation bar:
   ```html
   <div class="pfo-practice-switcher">
     <span class="pfo-clinic-indicator">📍 Active Clinic:</span>
     <select id="pfoHeaderPracticeSelect" class="pfo-select-pill">
       <option value="recenter-oasis-uuid">✨ ReCenter Oasis (Aesthetics)</option>
       <option value="recenter-med-uuid">🩺 ReCenter Medical (Clinical)</option>
     </select>
   </div>
   ```
2. When the user changes the dropdown:
   - Calls `POST /api/auth/switch-practice` with `{ "practiceId": nextPracticeId }`.
   - Updates `sessionStorage.setItem('activePracticeId', nextPracticeId)` and `localStorage.setItem('practiceId', nextPracticeId)`.
   - Reloads or dynamically refreshes the active route (Kanban, Calendar, Encounter).

### B. Patient Chart Timeline Tabs (`patient-chart-cf.js`)
In the Patient Chart workstation:
1. Add quick-filter buttons above the timeline:
   - `[All Encounters (Total: 8)]`
   - `[✨ ReCenter Oasis (5)]`
   - `[🩺 ReCenter Medical (3)]`
2. Clicking a tab filters the timeline cards client-side without re-fetching data.

### C. Patient Portal Landing Experience (`practiceforceone.net/portal`)
When Elena Vance logs in:
1. **Welcome Screen:** Displays corporate banner *"Welcome to ReCenter Medical & Wellness"*.
2. **Clinic Action Tiles:**
   - **Tile 1 (ReCenter Oasis):** *"Book Aesthetic Treatments, View Botox History & Purchase Packages"*.
   - **Tile 2 (ReCenter Medical):** *"View Clinical Lab Results, Request Prescription Refills & Check Insurance Statements"*.
3. **Consolidated Billing Center:** Displays separate tabs for *Spa Invoices & Receipts* and *Insurance Explanations of Benefits (EOBs)*.

---

## 11. Implementation Action Plan & Checklist

| Phase | Milestone | Primary Deliverable | Target System |
| :--- | :--- | :--- | :--- |
| **Phase 1** | **Database Schema Migration** | Execute `V139__organization_patient_unification.sql`. Add `organization_id` to `patients`, `appointments`, and `encounters`. Verify row-for-row parity across 763 tables. | DEV ➔ INT ➔ PROD |
| **Phase 2** | **Backend Scoping Enhancements** | Update `PatientRoutes.script` to allow enterprise search across `organization_id`. Add cross-practice provider double-booking validation in `AppointmentRoutes.script`. | `jac2024/app/com/claimsprocessing/util/` |
| **Phase 3** | **Encounter Timeline Badging** | Update `EncounterRoutes.script` and `patient-chart-cf.js` to return and render color-coded practice badges on the longitudinal chart timeline. | UI / Workstation |
| **Phase 4** | **Header Practice Switcher** | Implement persistent clinic switcher pill in `sidebar.js`. Synchronize with backend session claims. | Global Navigation |
| **Phase 5** | **Patient Portal Routing** | Deploy dual-clinic selector tiles on `practiceforceone.net/portal`. | Patient Portal |
| **Phase 6** | **Legal & Policy Verification** | Execute corporate Affiliated Covered Entity (ACE) documentation and Joint Notice of Privacy Practices (`REG-SCR-18`). | Compliance / Legal |

---

## 12. Conclusion & Architectural Sign-Off

By establishing **Organization (`organization_id`) as the HIPAA ACE and Patient Identity Boundary** while maintaining **Practice (`practice_id`) as the Operational, Scheduling, Kanban, and Billing Boundary**, PracticeForceOne achieves the gold standard of enterprise healthcare engineering:

1. **Zero Data Duplication:** Elena Vance exists once in the database with lifetime continuity of care and unbroken safety disclosures.
2. **Zero Operational Clutter:** ReCenter Oasis and ReCenter Medical operate with total focus—separate calendars, separate waiting rooms, separate Kanban boards, and separate financial pipelines.
3. **Maximized Enterprise Valuation:** Provides institutional private equity buyers with an MSO-ready platform capable of scaling seamlessly to 50+ clinics across multiple specialties.
