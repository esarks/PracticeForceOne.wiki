# ReCenter Oasis LLC — DLP-OAS-09 Walkthrough
## Severe Labile Hypertension Crisis in Rooming (BP 188/112 mmHg)

> **Journey ID:** `DLP-OAS-09`  
> **Category:** Significant Comorbidities & High-Risk Triage  
> **Modality / Protocol:** Emergency Hypertensive Triage & Procedure Deferral Protocol  
> **Settlement Structure:** Zero-Charge Safe Outpatient Medical Referral ($0.00)  
> **Target Practice:** **ReCenter Oasis LLC** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)  
> **Scope Invariant:** 100% Cash-Pay / POS Financing / Memberships (**Zero Insurance Claims**)  
> **Interactive Studio Runner:** [`/ui/dlp-journeys.html?journey=DLP-OAS-09`](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-09)

---

## 1. Executive Summary & Clinical Story

Critical hemodynamic comorbidity triage in medical spa. Patient arrives for combination filler and neurotoxin. Rooming vitals detect severe Stage 2 hypertensive urgency (188/112 mmHg). Triggers immediate procedure halt, quiet room re-check, supervising MD consult, and urgent primary care referral.

### Clinical & Operational Invariants
* **Zero Insurance Routing:** ReCenter Oasis operates with `bills_insurance: false`. No HCFA-1500 or EDI-837P claims are generated.
* **Point-of-Sale Settlement:** Every financial touchpoint terminates in a cashiered Square POS debit/credit transaction, financing installment, membership draft, or explicit $0 safety waiver.
* **Audit Trail:** Every clinical event, consent binding, and inventory lot reservation is immutably logged to the patient chart.

---

## 2. Verified Test Execution Results

| Test Target | Runtime Endpoint | Status | Step Count | Duration | Verified Timestamp |
| :--- | :--- | :---: | :---: | :---: | :--- |
| **Local Backend** | `http://127.0.0.1:8080` | **`PASS`** | 13 steps | ~0.08s | 2026-09-15T19:13:09.614Z |
| **Cloud Production** | `https://practiceforceone.net` | **`PASS`** | 13 steps | ~0.49s | 2026-09-15T19:08:20.530Z |

---

## 3. Step-by-Step Clinical & Operational Walkthrough

Below is the verified phase-by-phase execution of **`DLP-OAS-09`**:

### Phase 1: 1. Patient Portal
* **Primary Actor:** `Patient (Self-Service)`
* **Application Screen:** [`/portal/login.html`](http://localhost:8080/portal/login.html)
* **Clinical Action & System Assertion:**
  > Registration for lip filler and forehead Botox; denies active cardiovascular symptoms

### Phase 2: 2. Front Desk
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Intake verified; patient chart minted

### Phase 3: 3. Clinic Arrival
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Check-in and escorted to aesthetic treatment room

### Phase 4: 4. Clinical Rooming Vitals
* **Primary Actor:** `Clinical Medical Assistant (MA)`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Automated blood pressure cuff reads critical alert: BP 188/112 mmHg, HR 92 bpm

### Phase 5: 5. Action Center CDIE
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Critical Blocker Trigger: HEMODYNAMIC-HYPERTENSIVE-CRISIS fires; locks all aesthetic injection and laser tabs

### Phase 6: 6. Clinical Protocol Hold
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Room dimmed, patient rested recumbent for 15 minutes; manual repeat BP confirms 184/108 mmHg

### Phase 7: 7. Supervising Physician Consultation
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Medical Director evaluates patient in room: no acute chest pain or neurological deficit, but unsafe for elective cosmetic injections

### Phase 8: 8. Procedure Abort & Patient Education
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Elective treatment deferred due to severe hematoma and cerebrovascular risk; urgent PCP referral initiated

### Phase 9: 9. Clinical Documentation
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Full hemodynamic log, physician note, and warm-handoff referral note transmitted to patient's primary care physician

### Phase 10: 10. Safe Discharge
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Patient escorted to car with family; appointment deferred until blood pressure stabilized (<140/90)

### Phase 11: 11. Zero-Charge Checkout
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Encounter closed at zero fee ($0.00) with complete clinical safety audit trail

### Phase 12: 12. Compliance Audit
* **Primary Actor:** `Compliance Auditor / Practice Administrator`
* **Application Screen:** [`/ui/staging.html#uatTests`](http://localhost:8080/ui/staging.html#uatTests)
* **Clinical Action & System Assertion:**
  > Medical spa clinical emergency triage audit verified clean

---

## 4. Run This Journey in PracticeForceOne

* **Interactive Step-by-Step Studio:** [Launch DLP-OAS-09 in Journey Studio](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-09)
* **Batch UAT Runner:** [Launch Staging Console](http://localhost:8080/ui/staging.html#uatTests)
* **Return to Catalog:** [User Acceptance DLP Journey Catalog](PracticeForceOneUatDlpCatalog)
