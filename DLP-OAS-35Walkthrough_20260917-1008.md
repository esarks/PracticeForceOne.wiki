# ReCenter Oasis LLC — DLP-OAS-35 Walkthrough
## Supervising Physician Good Faith Exam (GFE) Missing Gate & Clearance

> **Journey ID:** `DLP-OAS-35`  
> **Category:** Aesthetic Safety Gates, Refusals & Emergency Protocols  
> **Modality / Protocol:** Supervising Physician GFE Approval Protocol  
> **Settlement Structure:** Cash-Pay POS Credit Card ($850.00)  
> **Target Practice:** **ReCenter Oasis LLC** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)  
> **Scope Invariant:** 100% Cash-Pay / POS Financing / Memberships (**Zero Insurance Claims**)  
> **Interactive Studio Runner:** [`/ui/dlp-journeys.html?journey=DLP-OAS-35`](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-35)

---

## 1. Executive Summary & Clinical Story

Compliance gate for midlevel provider aesthetic administration. Verifies that medical spa treatments cannot proceed until an official Good Faith Exam (GFE) is completed and counter-signed by the Medical Director.

### Clinical & Operational Invariants
* **Zero Insurance Routing:** ReCenter Oasis operates with `bills_insurance: false`. No HCFA-1500 or EDI-837P claims are generated.
* **Point-of-Sale Settlement:** Every financial touchpoint terminates in a cashiered Square POS debit/credit transaction, financing installment, membership draft, or explicit $0 safety waiver.
* **Audit Trail:** Every clinical event, consent binding, and inventory lot reservation is immutably logged to the patient chart.

---

## 2. Verified Test Execution Results

| Test Target | Runtime Endpoint | Status | Step Count | Duration | Verified Timestamp |
| :--- | :--- | :---: | :---: | :---: | :--- |
| **Local Backend** | `http://127.0.0.1:8080` | **`PASS`** | 12 steps | ~0.08s | 2026-09-15T19:13:09.614Z |
| **Cloud Production** | `https://practiceforceone.net` | **`PASS`** | 12 steps | ~0.49s | 2026-09-15T19:08:20.530Z |

---

## 3. Step-by-Step Clinical & Operational Walkthrough

Below is the verified phase-by-phase execution of **`DLP-OAS-35`**:

### Phase 1: 1. Patient Portal
* **Primary Actor:** `Patient (Self-Service)`
* **Application Screen:** [`/portal/login.html`](http://localhost:8080/portal/login.html)
* **Clinical Action & System Assertion:**
  > New patient self-registers for cheek and lip filler

### Phase 2: 2. Front Desk
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Identity verification and Chart creation

### Phase 3: 3. Scheduling
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/cf.html?formType=appointments_cf`](http://localhost:8080/ui/cf.html?formType=appointments_cf)
* **Clinical Action & System Assertion:**
  > Booking with registered nurse injector

### Phase 4: 4. Clinic Arrival
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Check-in and rooming

### Phase 5: 5. Action Center CDIE
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Blocker Triggered: GFE-MISSING halts procedure tab (no GFE on file for new patient in past 12 months)

### Phase 6: 6. Medical Director Consultation
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Supervising Physician performs telehealth Good Faith Exam, reviews medical history, and counter-signs GFE

### Phase 7: 7. Blocker Clearance
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > GFE clearance token recorded in chart; Action Center unlocks procedure tab in real time

### Phase 8: 8. Treatment Administration
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Aesthetic injector safely administers 1.0 mL cheek filler with verified lot deduction

### Phase 9: 9. Documentation & Signing
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Encounter documented and dual-signed

### Phase 10: 10. POS Checkout
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Front desk payment collected via credit card ($850.00)

### Phase 11: 11. Compliance Audit
* **Primary Actor:** `Compliance Auditor / Practice Administrator`
* **Application Screen:** [`/ui/staging.html#uatTests`](http://localhost:8080/ui/staging.html#uatTests)
* **Clinical Action & System Assertion:**
  > Proof of valid GFE prior to treatment time logged in audit vault

---

## 4. Run This Journey in PracticeForceOne

* **Interactive Step-by-Step Studio:** [Launch DLP-OAS-35 in Journey Studio](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-35)
* **Batch UAT Runner:** [Launch Staging Console](http://localhost:8080/ui/staging.html#uatTests)
* **Return to Catalog:** [User Acceptance DLP Journey Catalog](PracticeForceOneUatDlpCatalog)
