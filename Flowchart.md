# PracticeForceOne — Master Business Process Flowchart & Clinic Training Guide
## End-to-End Clinical, Administrative, and Financial Aesthetic Workflow Architecture
### Interactive Swimlane Diagrams, Safety Gate Decision Logic, and Role-Based Operating Manual

> **Document ID:** WIKI-FLOWCHART-COMPLEX-DLP  
> **Target Wiki:** `PracticeForceOne.wiki`  
> **Controlling Standard:** OAS-TKT-0197 / Pilot Standards STD-01 & STD-06 / CONSENT-BLOCKER-001  
> **Practice Target:** ReCenter Oasis LLC (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)  
> **Target Audience:** Front Desk Staff, Medical Assistants (MAs), Licensed Clinicians (NP/RN Injectors), Supervising Physicians (Medical Directors), and Billing/Practice Managers.  
> **Clinical Scope:** Ambulatory Aesthetic Medicine, Multi-Modality Combination Encounters (Upper Facial Neurotoxins + Midfacial Hyaluronic Acid Dermal Fillers), Statutory Consents (FDA Boxed Warning, Vascular Occlusion Disclosures, Marketing Media Privacy), 18-Rule Real-Time Clinical Decision Support (CDIE), Safety Gate Precedence, Supply Chain Lot Protection, and Cash-Pay POS Financial Settlement.

---

## 1. Master End-to-End Business Process Swimlane Flowchart

The diagram below maps the entire patient lifecycle from remote portal booking through clinical treatment, record locking, and point-of-sale financial checkout across all six organizational domains.

```mermaid
flowchart TD
    %% -------------------------------------------------------------
    %% STYLING CLASSES
    %% -------------------------------------------------------------
    classDef startEnd fill:#0f172a,stroke:#334155,stroke-width:2px,color:#f8fafc,font-weight:bold;
    classDef patientNode fill:#eff6ff,stroke:#3b82f6,stroke-width:2px,color:#1e3a8a;
    classDef staffNode fill:#f0fdf4,stroke:#22c55e,stroke-width:2px,color:#14532d;
    classDef maNode fill:#fefce8,stroke:#eab308,stroke-width:2px,color:#713f12;
    classDef providerNode fill:#faf5ff,stroke:#a855f7,stroke-width:2px,color:#581c87;
    classDef gateNode fill:#fff1f2,stroke:#f43f5e,stroke-width:2px,color:#881337;
    classDef blockerNode fill:#450a0a,stroke:#dc2626,stroke-width:2px,color:#fef2f2,font-weight:bold;
    classDef posNode fill:#f0fdfa,stroke:#14b8a6,stroke-width:2px,color:#134e4a;

    %% -------------------------------------------------------------
    %% SWIMLANE 1: PATIENT ENGAGEMENT & INTAKE (PORTAL)
    %% -------------------------------------------------------------
    subgraph S1 ["1. Patient Portal Engagement (Remote & In-Clinic Mobile)"]
        START([Patient Initiates Request]):::startEnd
        P_REG["<b>Phase 1: Online Self-Registration</b><br/>Enters Legal Demographics & Emergency Contact<br/>Chief Complaint: Glabellar Lines + Nasolabial Folds"]:::patientNode
        P_HIST["<b>Polypharmacy & Risk Screening</b><br/>• Drug Allergies: Sulfa (TMP-SMX)<br/>• Anticoagulants: Aspirin 81mg, Fish Oil<br/>• Pathology: Recurrent Herpes Labialis<br/>• Phototype: Fitzpatrick Skin Type III<br/>• Pregnancy Screen: Negative (LMP 12d, active barrier)"]:::patientNode
        P_BASE["<b>Foundational Agreement</b><br/>Signs General Outpatient Treatment Terms"]:::patientNode
    end

    %% -------------------------------------------------------------
    %% SWIMLANE 2: FRONT DESK OPERATIONS (STAFF EHR)
    %% -------------------------------------------------------------
    subgraph S2 ["2. Front Desk Administration & Triage (Staff EHR)"]
        FD_REV["<b>Phase 2: Review Registration Card</b><br/>Staff inspects incoming card in Kanban<br/>Validates identity & payment preference (Self-Pay)"]:::staffNode
        FD_MINT["<b>Mint Official Patient Chart</b><br/>Generates permanent Chart UUID<br/>Enforces duplicate protection (Zero data drop)"]:::staffNode
        FD_SCHED["<b>Phase 3: Dual-Modality Scheduling</b><br/>Books 60-min appointment on calendar<br/>Links: Botox 20U + HA Dermal Filler 1.0mL<br/>Provider: Colette Marchand, NP"]:::staffNode
        FD_ARRIVE["<b>Patient Arrival Check-In</b><br/>Staff marks patient status: ARRIVED"]:::staffNode
    end

    %% -------------------------------------------------------------
    %% SWIMLANE 3: CLINICAL MA ROOMING & PRE-OP
    %% -------------------------------------------------------------
    subgraph S3 ["3. Clinical Rooming & Pre-Op Triage (Medical Assistant)"]
        MA_ROOM["<b>Phase 4: Clinical Rooming</b><br/>Assigns patient to Exam / Treatment Room 1"]:::maNode
        MA_VITALS["<b>Capture Baseline Vitals</b><br/>BP 142/88 mmHg, HR 74, RR 16, Temp 98.6°F<br/>Height 66 in, Weight 145 lbs, BMI 23.4"]:::maNode
        MA_RECON["<b>Clinical Reconciliations</b><br/>• Confirm Sulfa allergy & flag chart<br/>• Deliver Aspirin bruising risk counseling<br/>• Screen Herpes Labialis & verify antiviral plan"]:::maNode
        MA_PHOTO["<b>Phase 5: Diagnostic Baseline Photography</b><br/>Captures 3 Canfield Cross-Polarized Facial Views:<br/>Frontal (0°), Left Oblique (45°), Right Oblique (45°)<br/>Filed under CLINICAL_PHOTOGRAPHY consent"]:::maNode
    end

    %% -------------------------------------------------------------
    %% SWIMLANE 4: STATUTORY CONSENTS & SAFETY GATE PRECEDENCE
    %% -------------------------------------------------------------
    subgraph S4 ["4. Statutory Consents & Safety Blocker Precedence"]
        MA_DISPATCH["Care Team Dispatches Electronic Consents<br/>to Patient Portal / In-Room Tablet"]:::maNode
        P_CONSENT_VIEW["<b>Phase 6: Patient Review & Signatures</b><br/>Patient reviews statutory legal disclosures"]:::patientNode
        P_SIGN_NEURO["<b>Sign Neuromodulator Consent</b><br/>Acknowledges FDA Boxed Warning:<br/>Distant spread of toxin, blepharoptosis (1-3%)"]:::patientNode
        P_SIGN_FILLER["<b>Sign Dermal Filler Consent</b><br/>Acknowledges Vascular Occlusion,<br/>Arterial Embolization, Necrosis, Blindness,<br/>and Emergency Hyaluronidase Reversal Protocol"]:::patientNode
        P_OPT_MEDIA["<b>Marketing Media Addendum</b><br/>Patient selects: DECLINED (Opt-Out)<br/>Marketing publishing blocked; Charting authorized"]:::patientNode
        
        GATE_CONSENT{"<b>Safety Gate Check</b><br/>CONSENT-BLOCKER-001<br/>Are all mandatory procedure<br/>consents electronically signed?"}:::gateNode
        BLOCK_CONSENT["⛔ HARD STOP / TREATMENT REFUSED<br/>HTTP 403 CONSENT_REQUIRED<br/>Card locked in patient_needs_consent lane"]:::blockerNode
    end

    %% -------------------------------------------------------------
    %% SWIMLANE 5: CLINICIAN EHR, CDIE ENGINE & TREATMENTS
    %% -------------------------------------------------------------
    subgraph S5 ["5. Clinician EHR, CDIE Warning Engine & Treatment Execution"]
        PROV_ENTER["Licensed Injector (Colette Marchand, NP) Opens Chart<br/>Encounter status marked: IN_PROGRESS"]:::providerNode
        CDIE_ENGINE["<b>Phase 7: Action Center (18 Rules)</b><br/>Real-Time CDIE Evaluates Risk Context:<br/>• AES-GFE-MISSING (Good Faith Exam Required)<br/>• AES-HIGH-RISK-ANATOMY (Facial Danger Zone)<br/>• AES-FILLER-REVERSAL-READINESS (Reversal Kit Check)<br/>• AES-GLABELLA-PTOSIS-RISK (Brow Margin Baseline)<br/>• AES-NEUROTOXIN-INTERVAL (>= 12 Weeks)<br/>• AES-INJECTABLE-ANTICOAGULANT-BRUISING"]:::providerNode
        
        PROV_AUTH["<b>Phase 8: Resolve Clinical Authorizations</b><br/>1. Perform in-person Good Faith Exam (GFE)<br/>2. Supervising MD Linked: Elliot Nazari, MD<br/>3. Document Eyelid Baseline: MRD-1 = 4.5 mm<br/>4. Verify 1500U Hylenex kit physically in room"]:::providerNode
        
        GATE_CLINICAL{"<b>Clinical Safety Gate</b><br/>Are all CDIE obligations cleared<br/>& reversal agent in room?"}:::gateNode
        BLOCK_CLINICAL["⛔ PROCEDURE BLOCKED<br/>Cannot inject without GFE clearance & Reversal Kit"]:::blockerNode
        
        PROV_TX_BOTOX["<b>Phase 9A: Neurotoxin Injection</b><br/>20.0 Units Botox to Glabellar Complex<br/>(4U Procerus, 8U Med Corrugators, 8U Lat Corrugators)<br/>Deducted from active lot: TEST-NEURO-STOCK"]:::providerNode
        PROV_TX_FILLER["<b>Phase 9B: HA Dermal Filler Injection</b><br/>1.0 mL Cross-linked HA to Nasolabial Folds<br/>Tool: 27G x 38mm blunt microcannula<br/>Technique: 5-sec negative aspiration verified<br/>Deducted from lot: LOT-OAS-4471"]:::providerNode
        
        INV_CHECK{"<b>Reserve Lot Guard</b><br/>Did deduction touch<br/>TEST-NEURO-B?"}:::gateNode
        INV_SAFE["✓ Reserve Lot Integrity Maintained<br/>TEST-NEURO-B untouched at 100.0 Units"]:::staffNode
        
        PROV_SOAP["<b>Phase 10: SOAP Note & Touch-Up Booking</b><br/>• Subjective/Objective/Assessment/Plan filed<br/>• 4-Hour upright posture instructions delivered<br/>• 14-Day outcome touch-up scheduled on calendar"]:::providerNode
        
        PROV_PIN["<b>Phase 11: Finalize & PIN Signature</b><br/>Clinician enters PIN to authenticate chart<br/>Encounter locked to SIGNED (Read-Only)"]:::providerNode
    end

    %% -------------------------------------------------------------
    %% SWIMLANE 6: CHECKOUT, POS & FINANCIAL AUDIT
    %% -------------------------------------------------------------
    subgraph S6 ["6. Checkout, POS Settlement & Compliance Audit"]
        FD_POS["<b>Phase 12: Front Desk POS Settlement</b><br/>Itemized invoice generated ($1,037.00 total):<br/>• Botox Glabella 20U ($280.00)<br/>• HA Dermal Filler 1.0mL ($650.00)<br/>• Hydrating Recovery Cream ($38.00)<br/>• Mineral Sunscreen SPF 50 ($45.00)<br/>• Arnica Bruise Healing Gel ($24.00)"]:::posNode
        
        FD_PAY["<b>Payment Tender</b><br/>Credit Card processed & captured<br/>Receipt #POS-CMPLX-9014 generated<br/>Card moves to COMPLETED column"]:::posNode
        
        RCM_AUDIT["<b>Phase 13: Compliance Audit</b><br/>Audit revenue cycle clearinghouse queues<br/><b>Verified: Zero Insurance Claims Submitted</b>"]:::staffNode
        
        COMPLETE([Encounter Complete & Chart Archived]):::startEnd
    end

    %% -------------------------------------------------------------
    %% PROCESS TRANSITIONS
    %% -------------------------------------------------------------
    START --> P_REG
    P_REG --> P_HIST
    P_HIST --> P_BASE
    P_BASE --> FD_REV
    
    FD_REV --> FD_MINT
    FD_MINT --> FD_SCHED
    FD_SCHED --> FD_ARRIVE
    
    FD_ARRIVE --> MA_ROOM
    MA_ROOM --> MA_VITALS
    MA_VITALS --> MA_RECON
    MA_RECON --> MA_PHOTO
    
    MA_PHOTO --> MA_DISPATCH
    MA_DISPATCH --> P_CONSENT_VIEW
    P_CONSENT_VIEW --> P_SIGN_NEURO
    P_SIGN_NEURO --> P_SIGN_FILLER
    P_SIGN_FILLER --> P_OPT_MEDIA
    P_OPT_MEDIA --> GATE_CONSENT
    
    GATE_CONSENT -- "NO (Unsigned Consents)" --> BLOCK_CONSENT
    GATE_CONSENT -- "YES (treatmentPermitted=true)" --> PROV_ENTER
    
    PROV_ENTER --> CDIE_ENGINE
    CDIE_ENGINE --> PROV_AUTH
    PROV_AUTH --> GATE_CLINICAL
    
    GATE_CLINICAL -- "NO (Open Blocker)" --> BLOCK_CLINICAL
    GATE_CLINICAL -- "YES (Clearance Granted)" --> PROV_TX_BOTOX
    
    PROV_TX_BOTOX --> PROV_TX_FILLER
    PROV_TX_FILLER --> INV_CHECK
    INV_CHECK --> INV_SAFE
    
    INV_SAFE --> PROV_SOAP
    PROV_SOAP --> PROV_PIN
    
    PROV_PIN --> FD_POS
    FD_POS --> FD_PAY
    FD_PAY --> RCM_AUDIT
    RCM_AUDIT --> COMPLETE
```

---

## 2. Safety Gate Precedence Architecture

PracticeForceOne enforces **strict fail-closed safety gate precedence**. Ordinary progression is subordinate to patient safety constraints:

```mermaid
flowchart LR
    classDef gate fill:#fff1f2,stroke:#f43f5e,stroke-width:2px,color:#881337;
    classDef stop fill:#450a0a,stroke:#dc2626,stroke-width:2px,color:#fff;
    classDef pass fill:#f0fdf4,stroke:#22c55e,stroke-width:2px,color:#14532d;

    G1["1. Consent Gate<br/>(CONSENT-BLOCKER-001)"]:::gate
    G2["2. Intake Gate<br/>(Allergy & Meds)"]:::gate
    G3["3. Scope Gate<br/>(GFE Authorized Area)"]:::gate
    G4["4. CDIE Gate<br/>(18 Clinical Rules)"]:::gate
    G5["5. Lot Gate<br/>(Reserve Lot Isolation)"]:::gate
    G6["6. Lock Gate<br/>(Provider PIN Signed)"]:::gate
    G7["7. RCM Gate<br/>(Cash Segregation)"]:::gate

    STOP["⛔ REFUSAL / HARD STOP<br/>(HTTP 403 / 422 Block)"]:::stop
    TREAT["✓ PERMITTED TO INJECT"]:::pass
    CLOSE["✓ ENCOUNTER LOCKED & CLOSED"]:::pass

    G1 -- "Unsigned" --> STOP
    G1 -- "Signed" --> G2
    G2 -- "Incomplete" --> STOP
    G2 -- "Reconciled" --> G3
    G3 -- "Off-Plan" --> STOP
    G3 -- "In-Scope" --> G4
    G4 -- "Open Blocker" --> STOP
    G4 -- "Cleared" --> TREAT
    TREAT --> G5
    G5 -- "Reserve Touch" --> STOP
    G5 -- "Active Lot Only" --> G6
    G6 -- "Unsigned" --> STOP
    G6 -- "PIN Authenticated" --> G7
    G7 -- "Claim Minted" --> STOP
    G7 -- "Zero Claims" --> CLOSE
```

---

## 3. Step-by-Step Clinic Staff Operating Manual

### Phase 1: Patient Remote Self-Registration
* **Responsible Role:** Patient (via Web/Mobile Portal)
* **Screen Route:** `/portal/register.html` -> `/portal/intake-cf.html`
* **Clinical Purpose:** Capture legally binding demographics, polypharmacy, and aesthetic history remotely.
* **Key Data Captured:**
  * Demographics: Full name, DOB, phone, address, emergency contact.
  * Medical History: Recurrent Herpes Labialis (Cold Sores), Fitzpatrick Skin Type III.
  * Allergies: Sulfa drugs (TMP-SMX) with reaction specified as *Maculopapular rash*.
  * Polypharmacy: Daily Low-Dose Aspirin 81 mg and Fish Oil 1000 mg.
  * Pregnancy / Lactation: Negative status confirmed with date of LMP (12 days prior) and active barrier contraception.

### Phase 2: Front Desk Review & Chart Minting
* **Responsible Role:** Front Desk Receptionist
* **Screen Route:** `/ui/board.html` (Staff EHR Kanban Board)
* **Clinical Purpose:** Validate incoming portal registration, verify identity, and mint legal chart.
* **Operational Action:** Front Desk clicks *Review Registration* card. System mints the chart and prevents duplicate patient records (`409 DUPLICATE_PATIENT` guard).

### Phase 3: Dual-Modality Appointment Scheduling
* **Responsible Role:** Front Desk Receptionist
* **Screen Route:** `/ui/scheduling.html`
* **Clinical Purpose:** Schedule combination neurotoxin and dermal filler visit, reserving sufficient chair and provider time.
* **Operational Action:** Books a 60-minute visit with Colette Marchand, NP. System automatically creates linked clinical encounter (`ENC_ID`) in status `in_progress`.

### Phase 4: Clinical Rooming, Vitals & Reconciliation
* **Responsible Role:** Medical Assistant (MA)
* **Screen Route:** `/ui/encounter.html?encounterId={ENC_ID}`
* **Clinical Purpose:** Room patient, capture objective vital signs, and perform mandatory drug/allergy reconciliation.
* **Operational Action:** 
  * Records BP 142/88 mmHg, HR 74, RR 16, Temp 98.6°F, Height 66", Weight 145 lbs, BMI 23.4.
  * Confirms Sulfa allergy flag.
  * Logs Aspirin 81mg and Fish Oil bruising risk counseling.
  * Confirms cold sore history and logs prophylactic antiviral readiness.

### Phase 5: Diagnostic Baseline Photography
* **Responsible Role:** Medical Assistant (MA)
* **Screen Route:** `/ui/photography.html?encounterId={ENC_ID}`
* **Clinical Purpose:** Document objective anatomical baseline before any needle or cannula touch.
* **Operational Action:** Verifies `CLINICAL_PHOTOGRAPHY` authorization. Captures and uploads 3 standardized Canfield cross-polarized views:
  1. Frontal (0° direct view)
  2. Left Oblique (45° lateral view)
  3. Right Oblique (45° lateral view)

### Phase 6: High-Liability Electronic Consents
* **Responsible Role:** Patient (supervised by Clinical MA)
* **Screen Route:** `/portal/consents.html?patientId={PATIENT_ID}`
* **Clinical Purpose:** Enforce statutory informed consent with mandatory complication disclosures.
* **Operational Action:**
  * **Neuromodulator Consent (`NEUROMODULATOR`):** Attests to the **FDA Boxed Warning for Distant Spread of Toxin Effect**, ptosis (1–3%), and asymmetry.
  * **Hyaluronic Acid Dermal Filler Consent (`FILLER`):** Attests to **catastrophic vascular occlusion, facial arterial embolization, necrosis, blindness**, and emergency reversal protocol.
  * **Marketing Media Release (`MARKETING_MEDIA`):** Patient explicitly selects **DECLINED (Opt-Out)**. System blocks public marketing while permitting clinical charting.
* **Safety Gate (`CONSENT-BLOCKER-001`):** Card is held in `patient_needs_consent`. Injection attempts prior to signing are refused with HTTP 403.

### Phase 7: Action Center 18-Rule Warning Engine
* **Responsible Role:** Licensed Clinician (NP/MD)
* **Screen Route:** `/ui/encounter.html?encounterId={ENC_ID}` (Action Center Drawer)
* **Clinical Purpose:** Evaluate patient context against 18 real-time CDIE safety rules.
* **Operational Action:** Clinician reviews active warnings: GFE requirement, facial danger zone vascular alert, emergency reversal kit availability, and baseline brow ptosis.

### Phase 8: Resolving Clinical Authorizations
* **Responsible Role:** Licensed Clinician (NP) with Supervising MD
* **Screen Route:** `/ui/clinical-forms.html?encounterId={ENC_ID}`
* **Clinical Purpose:** Execute mandatory statutory clearances before treatment execution.
* **Operational Action:**
  1. Signs in-person Good Faith Exam (GFE) clearing Glabella and Nasolabial folds.
  2. Documents Marginal Reflex Distance-1 (MRD-1: 4.5 mm) baseline.
  3. Verifies unexpired 1500 USP Units Hylenex reversal kit physically in the room (Lot `HYAL-2026-98A`).

### Phase 9: Safety-Gated Dual Injections & Stock Deduction
* **Responsible Role:** Licensed Clinician (Colette Marchand, NP)
* **Screen Route:** `/ui/encounter.html?encounterId={ENC_ID}#treatments`
* **Clinical Purpose:** Administer treatments on 3D anatomical map with lot-level supply chain tracking.
* **Operational Action:**
  * **Botox 20.0 Units:** 4U Procerus, 4U Left Med Corrugator, 4U Right Med Corrugator, 4U Left Lat Corrugator, 4U Right Lat Corrugator. Deducted from `TEST-NEURO-STOCK`.
  * **Reserve Protection:** Reserve lot `TEST-NEURO-B` remains protected and untouched at 100.0 Units.
  * **HA Filler 1.0 mL:** 0.50 mL left nasolabial, 0.50 mL right nasolabial via 27G blunt microcannula with verified negative aspiration. Deducted from `LOT-OAS-4471`.

### Phase 10: SOAP Progress Note & 14-Day Touch-Up Booking
* **Responsible Role:** Licensed Clinician
* **Screen Route:** `/ui/notes.html?encounterId={ENC_ID}`
* **Clinical Purpose:** Record comprehensive medical documentation and continuity of care.
* **Operational Action:** Documents SOAP note (codes L90.8, Z41.1), delivers 4-hour upright posture aftercare instructions, and schedules 14-day touch-up review visit on calendar.

### Phase 11: Provider PIN Signature & Record Lock
* **Responsible Role:** Licensed Clinician
* **Screen Route:** Encounter Finalization Modal
* **Clinical Purpose:** Legally close and lock the clinical record.
* **Operational Action:** Enters signing PIN. Record transitions to `SIGNED` (read-only audit trail). Kanban card advances to *Ready for Checkout*.

### Phase 12: Front Desk Point-of-Sale (POS) Settlement
* **Responsible Role:** Front Desk Receptionist / Cashier
* **Screen Route:** `/ui/pos.html?encounterId={ENC_ID}`
* **Clinical Purpose:** Collect payment for clinical injectables and retail post-care regimen.
* **Operational Action:** Settles **$1,037.00** total:
  * Botox Glabella 20U: $280.00
  * HA Dermal Filler 1.0mL: $650.00
  * Recovery Skincare Kit (Cream $38, Sunscreen $45, Arnica Gel $24): $107.00
  * Processes credit card payment and issues receipt #POS-CMPLX-9014.

### Phase 13: Compliance Audit & Claims Segregation
* **Responsible Role:** Revenue Cycle System / Auditor
* **Screen Route:** `/api/claims`
* **Clinical Purpose:** Verify zero insurance claims are generated for cash-pay aesthetic encounters.
* **Operational Action:** Confirms zero 837P claims submitted to clearinghouses. Encounter moves to *Completed*.

---

## 4. Action Center (CDIE) 18-Rule Training Matrix

| Rule Code | Clinical Risk / Target Area | Severity Level | Trigger Condition | Required Resolution Action |
| :--- | :--- | :---: | :--- | :--- |
| **`AES-GFE-MISSING`** | Statutory Good Faith Exam | `CRITICAL_BLOCKER` | Injectable booked without prior in-person exam. | Clinician completes in-person exam and clears treatment areas. |
| **`AES-GFE-SCOPE`** | Scope of Practice Clearance | `HIGH_WARNING` | Injection scheduled outside authorized areas. | Confirm injection sites match GFE clearance scope. |
| **`AES-HIGH-RISK-ANATOMY`** | Facial Danger Zone Vascular Alert | `CRITICAL_BLOCKER` | Nasolabial injection near facial/angular artery. | Document blunt cannula usage, negative aspiration, refill <2s. |
| **`AES-FILLER-REVERSAL-READINESS`** | Hyaluronidase Emergency Kit | `CRITICAL_BLOCKER` | HA filler scheduled without reversal verification. | Physically inspect and verify 1500U Hylenex kit in room. |
| **`AES-INTENT-FILLER`** | Vascular Necrosis Disclosure | `CRITICAL_BLOCKER` | Filler requested without signed necrosis consent. | Obtain patient signature on Dermal Filler Consent. |
| **`AES-GLABELLA-PTOSIS-RISK`** | Baseline Brow / Eyelid Ptosis | `HIGH_WARNING` | Glabellar toxin risks blepharoptosis. | Document baseline Marginal Reflex Distance-1 (MRD-1 >= 4.0mm). |
| **`AES-NEUROTOXIN-DOSE-RECORD`** | Dose & Muscle Mapping | `HIGH_WARNING` | Neurotoxin administered without muscle distribution. | Map units across Procerus and Corrugator muscles on 3D map. |
| **`AES-NEUROTOXIN-INTERVAL`** | Retreatment Interval (12 Weeks) | `MEDIUM_WARNING` | Interval < 12 weeks risks antibody formation. | Verify previous neurotoxin treatment was >= 12 weeks ago. |
| **`AES-INJECTABLE-ANTICOAGULANT-BRUISING`**| Anticoagulant Interaction | `MEDIUM_WARNING` | Daily Aspirin/Fish Oil increases bruising risk. | Counsel patient on bruising; recommend Arnica gel. |
| **`AES-PERIORAL-HERPES-PROPHYLAXIS`** | Cold Sore Reactivation | `MEDIUM_WARNING` | Perioral injections can trigger cold sore outbreak.| Verify inactive status; offer oral antiviral prophylaxis. |
| **`AES-INTENT-PREGNANCY-CHECK`** | Pregnancy / Nursing Contraindication | `CRITICAL_BLOCKER` | Botulinum toxin contraindicated in pregnancy. | Confirm negative pregnancy, LMP, and active contraception. |
| **`AES-INJECTOR-ACCOUNTABILITY`** | Supervision & Licensure | `HIGH_WARNING` | Mid-level NP requires supervising MD of record. | Link Colette Marchand, NP to Elliot Nazari, MD. |
| **`AES-AFTERCARE-INSTRUCTIONS`** | Post-Procedure Safety Protocol | `HIGH_WARNING` | Toxin spread risk if patient bends or exercises. | Deliver 4-hour upright posture and heat avoidance instructions. |
| **`AES-TOUCHUP-FOLLOWUP-SCHEDULED`** | 14-Day Outcome Review | `MEDIUM_WARNING` | Standard-of-care outcome assessment. | Book 14-day touch-up review appointment on clinic calendar. |
| **`AES-FITZPATRICK-ASSESSMENT`** | Skin Phototype Documentation | `INFORMATIONAL` | Risk of post-inflammatory hyperpigmentation. | Record Fitzpatrick skin phototype in patient chart. |
| **`AES-POST-PROCEDURE-PHOTOGRAPHY`**| Post-Treatment Skin Inspection | `INFORMATIONAL` | Document immediate skin reaction and blanching. | Document immediate erythema and absence of vascular blanching. |
| **`AES-ASPIRATION-TECHNIQUE-VERIFIED`**| Intravascular Injection Prevention | `HIGH_WARNING` | High risk of arterial embolization without aspiration.| Confirm 5-second negative aspiration prior to filler deposition. |
| **`AES-ANESTHETIC-ALLERGY-CHECK`**| Local Anesthetic Allergy Screen | `MEDIUM_WARNING` | Lidocaine present in cross-linked filler. | Reconcile allergy list; confirm no amide anesthetic allergy. |

---

## 5. Staff Refusal Codes & Troubleshooting Quick-Card

| Code on Screen | Meaning to User | Cause | Immediate Resolution Action |
| :--- | :--- | :--- | :--- |
| **`CONSENT_REQUIRED`** | Treatment Refused (403) | Mandatory procedure consent not signed. | Open portal or tablet; have patient sign Botox or Filler consent. |
| **`INTAKE_INCOMPLETE`** | Rooming Blocked (422) | Allergies or medications not reconciled. | Open encounter triage tab; verify Sulfa allergy and save. |
| **`SCOPE_VIOLATION`** | Injection Blocked | Injection area outside GFE authorized territory. | Update GFE with supervising physician or treat approved area. |
| **`SIGNATURE_BLOCKED`** | PIN Refused | Open critical CDIE obligations remain. | Resolve MRD-1 baseline and reversal kit check in Action Center. |
| **`RESERVE_PROTECTED`** | Inventory Error | Selected lot is designated as protected reserve. | Select active dispensing lot (`TEST-NEURO-STOCK`). |

---

## 6. RACI Responsibility Hand-Off Matrix

| Workflow Phase | Patient | Front Desk | Medical Assistant | Licensed Clinician | Medical Director | Cashier / POS |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **1. Self-Registration & History** | **R / A** | I | I | C | I | I |
| **2. Chart Minting & Triage** | I | **R / A** | I | I | I | I |
| **3. Dual-Modality Scheduling** | C | **R / A** | I | I | I | I |
| **4. Rooming, Vitals & Reconciliation** | C | I | **R / A** | C | I | I |
| **5. Diagnostic Canfield Photography** | C | I | **R / A** | C | I | I |
| **6. Statutory Consents & Disclosures** | **R** | I | A | C | I | I |
| **7. CDIE Action Center Evaluation** | I | I | I | **R / A** | C | I |
| **8. In-Person GFE Clearance** | C | I | I | **R** | **A** | I |
| **9. Safety-Gated Treatments** | I | I | I | **R / A** | C | I |
| **10. SOAP Notes & Aftercare** | C | I | I | **R / A** | I | I |
| **11. PIN Finalization & Chart Lock** | I | I | I | **R / A** | I | I |
| **12. Multi-Item POS Settlement ($1,037)** | C | **R / A** | I | I | I | **R / A** |
| **13. Cash-Pay Invariant Compliance Audit** | I | I | I | I | I | **R / A** |

*Key: **R** = Responsible, **A** = Accountable, **C** = Consulted, **I** = Informed.*

---

> **Wiki Publication Status:** **OFFICIAL CANONICAL SPECIFICATION**  
> **Source Repository:** `PracticeForceOne.wiki`  
> **Author:** AgentDLP (Journey Validation, Traceability & Defect Reporting)
