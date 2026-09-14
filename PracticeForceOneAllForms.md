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

## 3. Typical Clinical Use Case: Attaching a Form to an Encounter

A primary feature of the Configurable Forms runtime is that **specialty templates are documentation components, not isolated databases**. Every clinical form persists into the platform's unified clinical document store.

### Step-by-Step Encounter Flow

```mermaid
sequenceDiagram
    autonumber
    actor Provider
    participant UI as Encounter Screen (encounter-cf)
    participant CF as CF Runtime (cf-runtime.js)
    participant API as /api/clinical-documents
    participant DB as Postgres (clinical_form_instances)

    Provider->>UI: Opens Encounter (encounterId, patientId)
    UI->>Provider: Displays visit overview & CDIE Recommended Forms
    Provider->>CF: Selects Specialty Form (e.g. Diabetic Foot Exam)
    Note over CF: Carries patientId, encounterId, & providerId
    Provider->>CF: Enters clinical findings & observations
    Provider->>CF: Clicks "Save Draft" or "Complete"
    CF->>API: POST /api/clinical-documents (with answers & encounterId)
    API->>DB: INSERT into clinical_form_instances (status='draft')
    API-->>CF: Returns 201 Created (instanceId)
    Provider->>CF: Reviews completed note & clicks "Sign"
    CF->>API: POST /api/clinical-documents/{id}/sign
    API->>DB: UPDATE status='signed', locked=true, timestamp, signedBy
    API-->>UI: Refreshes Encounter Document Panel
    Note over UI: Document is locked, attached to encounter, & visible in Chart
```

### 1. Starting in Encounter Context
When a patient is seen, the provider opens the encounter record:
```
/ui/encounter-cf.html?recordId=enc_98765&patientId=pat_12345
```
The encounter workspace establishes the active context:
* `practiceId`: Current practice organization.
* `patientId`: Identity of the patient being treated.
* `encounterId`: Identity of the active visit encounter.
* `providerId`: Authenticated clinician.

### 2. Selecting and Opening the Form
The provider can attach a form in one of two ways:
1. **Via Recommended Cards (Standard)**: If the provider documents *"Type 2 Diabetes with neuropathy"* as a diagnosis or chief complaint, CDIE suggests the **Diabetic Foot Exam** (`diabetic_foot_exam_cf`). Clicking **"Document"** opens the template.
2. **Via All Forms / Action Center Dropdown**: If an ad-hoc assessment is required (e.g., an unexpected sports injury during an annual wellness exam), the provider uses the **Attach Form** search bar, typing the condition name (e.g. *"Knee Assessment"*), and selects the form.

The system opens the form carrying the visit context:
```
/ui/cf.html?formType=ortho_knee_exam_cf&patientId=pat_12345&encounterId=enc_98765
```

### 3. Filling Out Structured Observations
The provider completes the form fields:
* Numeric vitals and measurements (e.g. range of motion, millimeters, scores).
* Dropdown selections (e.g. Fitzpatrick scale, pain severity, staging).
* Text narratives (e.g. HPI observations, assessment comments).
* Image/file uploads (e.g. pre-procedure clinical photographs, lesion photos).

### 4. Saving and Attaching (The Canonical Contract)
When the provider clicks **Save Draft** or **Submit**, the form does not create an isolated database table. Instead, the runtime sends a standard payload to the clinical document service:

**`POST /api/clinical-documents`**
```json
{
  "patientId": "pat_12345",
  "encounterId": "enc_98765",
  "providerId": "prov_45678",
  "formType": "ortho_knee_exam_cf",
  "formTitle": "Orthopedic Knee Examination",
  "formDefinitionVersion": "1.0",
  "status": "completed",
  "diagnosisCode": "M25.561",
  "answers": {
    "laterality": "right",
    "rangeOfMotionFlexion": 115,
    "lachmanTest": "negative",
    "mcmurrayTest": "positive_medial",
    "jointEffusion": "mild",
    "planSummary": "Prescribed physical therapy 2x/week for 6 weeks; ordered MRI right knee."
  }
}
```

The database creates a row in `clinical_form_instances`:
* `id`: Unique document UUID.
* `encounter_id`: Explicit foreign link linking this document to the encounter.
* `patient_id`: Permanent link to the patient chart.
* `status`: Set to `completed` (ready for attestation).

### 5. Signing and Locking
Once reviewed, the provider clicks **Sign Note**:
* Calls `POST /api/clinical-documents/{id}/sign`.
* The server verifies the provider's credentials, locks `status = 'signed'`, and records `signed_by` and `signed_at`.
* **Immutability Guarantee**: Once signed, the answers and timestamps cannot be overwritten by any user or API call.

### 6. Verification on the Encounter & Chart
* **Encounter View**: When returning to `/ui/encounter-cf.html?recordId=enc_98765`, the **Clinical Documents on this Visit** table queries `GET /api/clinical-documents?encounterId=enc_98765`. The newly signed Knee Examination appears with a green `Signed` badge.
* **Patient Chart**: The document immediately appears under the patient's permanent record at `/ui/patient-chart-cf.html?recordId=pat_12345`, visible to any provider in the practice reviewing historical encounters.
* **Billing / Claims Trigger**: The platform's charge engine reads the completed clinical document. If the form documented specific procedures or tests, `result_charge_rules` automatically queues the appropriate CPT charge lines in Charge Review.

### 7. Amending a Signed Form
If a provider needs to add notes or correct an error after signing:
1. The provider opens the signed document in the chart and clicks **Amend**.
2. Calls `POST /api/clinical-documents/{id}/amend` with an `amendmentReason`.
3. The server generates a **new version** (`versionNo: 2`) with `amendsInstanceId` pointing to the original document.
4. The original signed note remains permanently intact for medico-legal auditability, while version 2 contains the addendum.

---

## 4. Administrative Configuration & RBAC

Access to the forms library is strictly governed by PracticeForceOne's Role-Based Access Control:

* **Documenting vs. Configuring**:
  - **Clinical Users (Providers, Staff, Billers)**: Hold operational permissions (e.g. `clinical.view`, `clinical.document`, `clinical.sign`). They can open, document, and sign forms, but cannot modify form layouts or JSON schemas. The **Configure** button on all CF forms is completely hidden from them.
  - **Informatics & Administrators**: Possess the special **`Configure`** category permission in RBAC Administration (`/ui/rbac-admin.html`). Users with this checkbox checked see the **Configure** button, allowing them to:
    - Edit form layouts, add new fields, or modify validation rules.
    - Set active default configurations vs. draft versions.
    - Export or seed updated form templates.

---

## 5. Summary & Best Practices

1. **Do not hunt through 2,110 forms manually**: Use the Encounter Action Center and CDIE recommendations as the primary workflow during patient visits.
2. **Use the All Forms Launcher for discovery**: When searching for niche specialty forms, visit `/ui/cf.html?formType=cf_launcher` and use the search bar.
3. **Always preserve encounter context**: Launch forms with `&encounterId=...` and `&patientId=...` so that the resulting documentation binds directly to the active visit and flows cleanly into billing and coding review.
4. **All forms share one destination**: Regardless of specialty, all clinical documentation flows into the canonical `clinical_form_instances` repository, providing seamless longitudinal charting, versioning, and compliance auditability.
