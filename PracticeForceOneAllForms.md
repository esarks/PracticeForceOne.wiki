# PracticeForceOne All Forms CF — Catalog Architecture & Clinical Utilization Guide

**Document:** PracticeForceOne Wiki / Platform Architecture  
**Topic:** The 2,110 Configurable Forms (CF) Catalog, Clinical Workflows, and Encounter Attachment  
**Related Directives:** [PracticeForceOne Clinical Documentation System](PracticeForceOneClinicalDocumentationSystem) · [Clinical Documentation Intelligence (CDIE)](PracticeForceOneDocumentationIntelligence) · [Specialty Forms Architecture](PracticeForceOneSpecialtyForms) · [CF Inventory](PracticeForceOneCFInventory)

---

## 1. Executive Summary: What Are These 2,110 Forms?

The **All Forms CF** catalog in PracticeForceOne represents the platform's exhaustive library of definition-driven screens and clinical templates. Built on the canonical **`pfo-cf-v1`** JSON specification and stored in the `dynamic_forms_configuration` repository, every form in this catalog defines:
1. **Search & List Projections**: Configurable tabular columns, filters, quick-search criteria, and action buttons.
2. **Detail Page & Section Layouts**: Multi-tab page arrangements, multi-column field grids, visibility rules, and workflow checklists.
3. **Data Bindings**: REST endpoint contracts (`read`, `create`, `update`, `delete`, and `list`) that communicate directly with platform services.

### Catalog Domain Breakdown
The ~2,110 active forms span five major operational spheres:

| Sphere | Approximate Forms | Scope & Examples |
| :--- | :--- | :--- |
| **Clinical Specialties** | ~1,550 forms | Complete disease, symptom, and evaluation templates across 30+ medical specialties (Cardiology, Dermatology, Endocrinology, Gastroenterology, Neurology, Oncology, Orthopedics, Pediatrics, Psychiatry, Rheumatology, Urology, Pulmonology, etc.). |
| **Encounter & Visit Notes** | ~120 forms | General encounter notes, SOAP documentation, intake questionnaires, pre-check-in questionnaires, review of systems (ROS), physical exams, and discharge summaries. |
| **Aesthetics & Cash-Pay** | ~140 forms | Aesthetic consultations, facial assessment, Fitzpatrick typing, Botox/filler injection logs, phototherapy mapping, laser treatment tracking, and informed consent forms. |
| **Revenue Cycle (RCM) & Billing** | ~180 forms | Charge capture, result-based charge rules, fee schedules, payments, claims review, denials management, secondary billing, patient statements, and clearinghouse EDI queues. |
| **Practice Administration & Reference** | ~120 forms | User management, RBAC matrices, provider credentials, referring providers, practice configurations, automated reporting rules, audit logging, and backup management. |

---

## 2. Access Vectors: How Users Access and Open Forms

Because scanning an index of over 2,000 forms is impractical during active patient care, PracticeForceOne provides **four distinct access vectors** depending on the user's role and task:

```mermaid
graph TD
    A["User Entry Point"] --> B["Vector 1: All Forms CF Launcher<br/>(Discovery & Admin)"]
    A --> C["Vector 2: In-Encounter CDIE<br/>(Recommended Clinical Docs)"]
    A --> D["Vector 3: Patient Chart<br/>(Historical & Longitudinal)"]
    A --> E["Vector 4: Specialty Boards<br/>(Curated Specialty Worklists)"]

    B --> F["/ui/cf.html?formType=..."]
    C --> G["Embedded Encounter Documentation<br/>(Auto-attaches encounterId & patientId)"]
    D --> H["Chart Review & Document Viewer"]
    E --> F
```

### Vector 1: The "All Forms CF" Master Launcher (`cf_launcher`)
* **URL**: `/ui/cf.html?formType=cf_launcher&label=All%20Forms%20CF`
* **Location in Navigation**: Left Sidebar -> **Platform** or **Clinical** -> **All Forms CF** (icon: `squares-2x2`).
* **Intended Users**: Clinic Administrators, IT/Informatics Specialists, Practice Admins, and clinical staff searching for specialized or unpinned forms.
* **Mechanism**:
  - The launcher calls `GET /api/form-configurations?catalog=1`.
  - The server returns metadata (`formType`, `formName`, `label`, `navGroup`, `icon`, `launchUrl`) for all active, nav-stamped configurations.
  - The grid provides full-text search across titles and groups, instant column filters, and an **`Open ▶`** row action.
  - Clicking `Open ▶` navigates the browser to `/ui/cf.html?formType={formType}`.

### Vector 2: The In-Encounter Action Center (Clinical Recommendation)
* **URL**: `/ui/encounter-cf.html?recordId={encounterId}`
* **Intended Users**: Providers (MD, DO, NP, PA) and Medical Assistants conducting a patient encounter.
* **Mechanism**:
  - *Core Directive: "The clinician documents the patient; the system determines the paperwork."*
  - The **Clinical Documentation Intelligence Engine (CDIE)** continuously inspects the encounter's visit type, chief complaint, vitals, and ICD-10 diagnosis codes.
  - Recommended specialty forms appear as active documentation cards directly in the Encounter workflow.
  - Clicking a card opens that specific form with the active `patientId` and `encounterId` already injected.

### Vector 3: Patient Chart & Clinical Document Viewer
* **URL**: `/ui/patient-chart-cf.html?recordId={patientId}`
* **Intended Users**: Providers and clinical staff reviewing longitudinal history.
* **Mechanism**:
  - The "Clinical Documents" tab displays all completed, signed, and amended forms across all previous visits.
  - Clicking any document opens the read-only view with full signature attestation, version history, and audit logs.

### Vector 4: Specialty Boards
* **URL**: `/ui/kanban.html?board={specialty}` or `/ui/cf.html?formType={specialty}_board_default`
* **Intended Users**: Departmental specialists (e.g., Cardiology, Behavioral Health, MedSpa).
* **Mechanism**: Specialty-specific boards pre-filter relevant patient queues and provide quick-launch dropdowns for the top 15–20 forms pertinent to that medical specialty.

---

## 3. The Encounter & Chart Attachment Architecture

A core foundation of PracticeForceOne is that **forms are documentation templates, not isolated databases**. Every clinical form persists into the platform's unified clinical document store.

### The Canonical Contract (`CLINICAL_FORM_INSTANCES`)
When any clinical form is saved or signed, it writes into the canonical table `clinical_form_instances` via `/api/clinical-documents`:
* **Organization & Practice**: Multi-tenant isolation enforced by the authenticated JWT.
* **Patient Link (`patient_id`)**: Permanently embeds the document into the patient's master chart.
* **Encounter Link (`encounter_id`)**: Binds the document directly to the specific clinical visit.
* **Lifecycle State**: Transitions from `draft` -> `completed` -> `signed`.
* **Immutability & Integrity**: Once signed, the answers and timestamps cannot be altered. Changes require an explicit amendment (`amends_instance_id`), preserving a complete medico-legal audit trail.

---

## 4. Concrete Walkthrough: Attaching "AKI Management" to an Encounter & Chart

To understand exactly how this works in real-world practice, consider a patient presenting with worsening renal function during a clinical encounter.

```mermaid
sequenceDiagram
    autonumber
    actor Clinician
    participant ENC as Encounter Screen (/ui/encounter-cf.html)
    participant LAUNCH as All Forms CF (/ui/cf.html?formType=cf_launcher)
    participant AKI as AKI Management Form (aki_management_cf)
    participant API as /api/clinical-documents
    participant DB as Postgres (clinical_form_instances)
    participant CHART as Patient Chart (/ui/patient-chart-cf.html)

    Clinician->>ENC: Opens active visit (encounterId: enc_98765, patientId: pat_12345)
    alt Option A: CDIE Suggestion
        ENC->>Clinician: CDIE recommends "AKI Management" based on ICD-10 N17.9 / labs
        Clinician->>AKI: Clicks "Document AKI"
    else Option B: All Forms Discovery
        Clinician->>LAUNCH: Searches "AKI Management" in All Forms CF
        Clinician->>AKI: Clicks "Open ▶" carrying &patientId=pat_12345&encounterId=enc_98765
    end

    Note over AKI: Form loads with encounterId & patientId context
    Clinician->>AKI: Enters Creatinine (2.8 mg/dL), KDIGO Stage 2, holds nephrotoxins
    Clinician->>AKI: Clicks "Save & Attach"
    AKI->>API: POST /api/clinical-documents (payload with answers, encounterId, patientId)
    API->>DB: INSERT into clinical_form_instances (status='completed')
    Clinician->>AKI: Clicks "Sign Note"
    AKI->>API: POST /api/clinical-documents/{id}/sign
    API->>DB: UPDATE status='signed', locked=true, timestamp, providerId

    API-->>ENC: Refresh visit panel -> "AKI Management (Signed)" appears
    API-->>CHART: Document permanently indexed under Patient Chart
```

### Step 1: Initiating the Encounter Context
The provider opens the patient's visit in the Encounter screen:
```
/ui/encounter-cf.html?recordId=enc_98765&patientId=pat_12345
```
The runtime captures the session context:
* **Patient ID**: `pat_12345` (e.g. John Doe, DOB 1964-08-12)
* **Encounter ID**: `enc_98765` (e.g. Office Visit — Established Patient)
* **Provider ID**: `prov_45678` (Dr. Sarah Jenkins, MD)

### Step 2: Locating & Launching "AKI Management"
There are two ways the provider reaches the form:
1. **Via In-Encounter CDIE (Standard Flow)**: If the provider records a diagnosis of Acute Kidney Injury (`ICD-10: N17.9`) or documents elevated serum creatinine, CDIE displays an **"AKI Management"** recommendation card in the Encounter Action Center. Clicking **"Document"** launches the form immediately.
2. **Via All Forms CF (Ad-Hoc / Direct Flow)**: The provider opens **All Forms CF** from the sidebar, types `"AKI Management"` in the search bar, and clicks **`Open ▶`**. Because the provider was actively working in an encounter, the runtime carries the query string:
   ```
   /ui/cf.html?formType=aki_management_cf&patientId=pat_12345&encounterId=enc_98765
   ```

### Step 3: Completing the Clinical Assessment
The `aki_management_cf` form renders its clinical fields:
* **Baseline Creatinine**: `1.1 mg/dL`
* **Current Creatinine**: `2.8 mg/dL` *(Calculates a 2.5x rise above baseline)*
* **Urine Output**: `< 0.5 mL/kg/h x 6 hours (Oliguria)`
* **KDIGO Staging**: Automatically evaluated or selected as **`Stage 2`**
* **Etiology Assessment**: Checkboxes for Prerenal (`checked`), Intrinsic ATN (`unchecked`), Intrinsic GIN (`unchecked`), Postrenal obstruction (`unchecked`)
* **Fractional Excretion of Sodium (FENa)**: `< 1% (Prerenal azotemia)`
* **Clinical Actions & Orders**:
  - `fluids_ordered`: **Yes** (Isotonic saline 100 mL/hr)
  - `nephrotoxins_held`: **Yes** (Lisinopril and Naproxen held; pharmacy notified)
  - `nephrology_consult`: **Yes** (Referral request triggered)

### Step 4: Saving and Attaching via the API
When the provider clicks **Save & Attach**, `cf-runtime.js` posts the clinical data:

**`POST /api/clinical-documents`**
```json
{
  "patientId": "pat_12345",
  "encounterId": "enc_98765",
  "providerId": "prov_45678",
  "formType": "aki_management_cf",
  "formTitle": "Acute Kidney Injury Management",
  "formDefinitionVersion": "1.0",
  "status": "completed",
  "diagnosisCode": "N17.9",
  "answers": {
    "baseline_creatinine": "1.1",
    "current_creatinine": "2.8",
    "urine_output": "oliguria_6h",
    "aki_stage": "stage_2",
    "prerenal": true,
    "intrinsic_atn": false,
    "fena": "less_than_1",
    "fluids_ordered": true,
    "nephrotoxins_held": true,
    "rrt_indicated": false,
    "nephrology_consult": true
  }
}
```

The database inserts a record into `clinical_form_instances`:
* `id`: `doc_77a8b9c0-d1e2-4567-f890-a1b2c3d4e5f6`
* `encounter_id`: `enc_98765`
* `patient_id`: `pat_12345`
* `status`: `completed`

### Step 5: Attestation (Signing the Form)
The provider reviews the evaluation and clicks **Sign Note**:
* Calls `POST /api/clinical-documents/doc_77a8b9c0-d1e2-4567-f890-a1b2c3d4e5f6/sign`.
* Server marks `status = 'signed'`, sets `signed_by = 'Dr. Sarah Jenkins, MD'`, and records the ISO 8601 signature timestamp.
* **Immutability**: The record is locked against in-place modifications.

### Step 6: Reflection on the Encounter
Returning to the Encounter screen (`/ui/encounter-cf.html?recordId=enc_98765`):
* The **Clinical Documents on this Visit** section automatically lists:
  ```
  [Signed] Acute Kidney Injury Management — KDIGO Stage 2 (Creatinine 2.8 mg/dL)
  Signed by: Dr. Sarah Jenkins, MD on 2026-09-13 23:35 | [View Document] [Print] [Amend]
  ```
* The visit summary note pulls key findings into the Assessment & Plan section.
* **E/M Coding Impact**: The Medical Decision Making (MDM) calculation engine detects acute illness with systemic signs requiring intravenous hydration, prescription drug discontinuation, and specialty consultation, supporting level 4/5 E/M visit coding (`99214` / `99215`).

### Step 7: How It Becomes Part of the Patient Chart
Navigating to the Patient Chart (`/ui/patient-chart-cf.html?recordId=pat_12345`):
1. **Clinical Documents Tab**: The signed "AKI Management" note appears chronologically under today's encounter, accessible to any clinician across the health network.
2. **Problems & Diagnoses**: Acute Kidney Injury (`N17.9`) is updated on the active problem list with a direct link back to this evaluation.
3. **Medication Reconciliation**: The medications recorded as held (Lisinopril and Naproxen) show an alert badge: *"Suspended due to AKI episode on 2026-09-13"*.
4. **Longitudinal Lab Tracking**: Subsequent repeat blood tests (BUN / Creatinine) are plotted with an indicator line referencing this documented AKI Stage 2 episode, ensuring continuity of care.

---

## 5. Administrative Configuration & RBAC

Access to the forms library is strictly governed by PracticeForceOne's Role-Based Access Control:

* **Documenting vs. Configuring**:
  - **Clinical Users (Providers, Staff, Billers)**: Hold operational permissions (e.g. `clinical.view`, `clinical.document`, `clinical.sign`). They can open, document, and sign forms like *AKI Management*, but cannot modify form layouts or JSON schemas. The **Configure** button on all CF forms is completely invisible to them.
  - **Informatics & Administrators**: Possess the special **`Configure`** category permission in RBAC Administration (`/ui/rbac-admin.html`). Users with this checkbox checked see the **Configure** button, allowing them to:
    - Edit form layouts, add new fields (e.g., adding a urinary biomarker field to AKI Management).
    - Set active default configurations vs. draft versions.
    - Export or seed updated form templates.

---

## 6. Summary & Best Practices

1. **Never hunt manually during visits**: Rely on the Encounter Action Center and CDIE recommendations to auto-suggest clinical templates like *AKI Management*.
2. **Always carry visit context**: Launch forms with `&encounterId=...` and `&patientId=...` so clinical observations link directly to the active visit.
3. **One unified storage layer**: All forms, whether general or specialized, write to `clinical_form_instances`, guaranteeing permanent chart indexing, tamper-proof signing, and audit compliance.
