# ReCenter Oasis LLC — DLP-OAS-34 Walkthrough
## Active Herpes Simplex (Cold Sore) Perioral Injection Halt

> **Journey ID:** `DLP-OAS-34`  
> **Category:** Aesthetic Safety Gates, Refusals & Emergency Protocols  
> **Modality / Protocol:** Infectious Safety Gate Enforcement (AES-ACTIVE-HERPETIC-LESION)  
> **Settlement Structure:** Antiviral Prescription & Reschedule ($0.00)  
> **Target Practice:** **ReCenter Oasis LLC** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)  
> **Scope Invariant:** 100% Cash-Pay / POS Financing / Memberships (**Zero Insurance Claims**)  
> **Interactive Studio Runner:** [`/ui/dlp-journeys.html?journey=DLP-OAS-34`](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-34)

---

## 1. Executive Summary & Clinical Story

Clinical safety triage for active perioral viral infection. Physical exam reveals an active vesicle on the lower lip border. Triggers an immediate injection halt, prescription for oral valacyclovir, and safe rescheduling.

### Clinical & Operational Invariants
* **Zero Insurance Routing:** ReCenter Oasis operates with `bills_insurance: false`. No HCFA-1500 or EDI-837P claims are generated.
* **Point-of-Sale Settlement:** Every financial touchpoint terminates in a cashiered Square POS debit/credit transaction, financing installment, membership draft, or explicit $0 safety waiver.
* **Audit Trail:** Every clinical event, consent binding, and inventory lot reservation is immutably logged to the patient chart.

---

## 2. Verified Test Execution Results

| Test Target | Runtime Endpoint | Status | Step Count | Duration | Verified Timestamp |
| :--- | :--- | :---: | :---: | :---: | :--- |
| **Local Backend** | `http://127.0.0.1:8080` | **`PASS`** | 9 steps | ~0.08s | 2026-09-15T19:13:09.614Z |
| **Cloud Production** | `https://practiceforceone.net` | **`PASS`** | 9 steps | ~0.49s | 2026-09-15T19:08:20.530Z |

---

## 3. Step-by-Step Clinical & Operational Walkthrough

Below is the verified phase-by-phase execution of **`DLP-OAS-34`**:

### Phase 1: 1. Patient Portal
* **Primary Actor:** `Patient (Self-Service)`
* **Application Screen:** [`/portal/login.html`](http://localhost:8080/portal/login.html)
* **Clinical Action & System Assertion:**
  > Registration seeking lip filler augmentation

### Phase 2: 2. Front Desk
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Check-in and arrival confirmation

### Phase 3: 3. Clinical Rooming
* **Primary Actor:** `Clinical Medical Assistant (MA)`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Vitals recorded; patient reports tingling sensation on left lower lip border that morning

### Phase 4: 4. Clinical Examination
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Visual inspection reveals a 2mm clustered erythematous vesicle consistent with active Herpes Simplex (HSV-1)

### Phase 5: 5. Action Center CDIE
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Safety Rule Fires: ACTIVE-HERPES-VIRAL-INFECTION locks all perioral and dermal filler procedures

### Phase 6: 6. Provider Triage
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Provider halts treatment to prevent catastrophic viral seeding; e-prescribes Valacyclovir 1000mg BID x 7 days

### Phase 7: 7. Clinical Documentation
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Infection finding photographed and charted; 14-day post-resolution reschedule booked

### Phase 8: 8. Checkout
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Zero fee checkout ($0.00) with written viral care instructions

---

## 4. Run This Journey in PracticeForceOne

* **Interactive Step-by-Step Studio:** [Launch DLP-OAS-34 in Journey Studio](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-34)
* **Batch UAT Runner:** [Launch Staging Console](http://localhost:8080/ui/staging.html#uatTests)
* **Return to Catalog:** [User Acceptance DLP Journey Catalog](PracticeForceOneUatDlpCatalog)
