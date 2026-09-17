# ReCenter Oasis LLC — DLP-OAS-36 Walkthrough
## Pregnancy / Lactation Screening Gate (Absolute Contraindication Halt)

> **Journey ID:** `DLP-OAS-36`  
> **Category:** Aesthetic Safety Gates, Refusals & Emergency Protocols  
> **Modality / Protocol:** Absolute Contraindication Gate (AES-PREGNANCY-HALT)  
> **Settlement Structure:** Zero-Charge Clean Exit ($0.00)  
> **Target Practice:** **ReCenter Oasis LLC** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)  
> **Scope Invariant:** 100% Cash-Pay / POS Financing / Memberships (**Zero Insurance Claims**)  
> **Interactive Studio Runner:** [`/ui/dlp-journeys.html?journey=DLP-OAS-36`](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-36)

---

## 1. Executive Summary & Clinical Story

Absolute safety contraindication gate. When intake or urine hCG testing indicates pregnancy or active breastfeeding, all aesthetic injectable, laser, and chemical resurfacing procedures are immediately locked.

### Clinical & Operational Invariants
* **Zero Insurance Routing:** ReCenter Oasis operates with `bills_insurance: false`. No HCFA-1500 or EDI-837P claims are generated.
* **Point-of-Sale Settlement:** Every financial touchpoint terminates in a cashiered Square POS debit/credit transaction, financing installment, membership draft, or explicit $0 safety waiver.
* **Audit Trail:** Every clinical event, consent binding, and inventory lot reservation is immutably logged to the patient chart.

---

## 2. Verified Test Execution Results

| Test Target | Runtime Endpoint | Status | Step Count | Duration | Verified Timestamp |
| :--- | :--- | :---: | :---: | :---: | :--- |
| **Local Backend** | `http://127.0.0.1:8080` | **`PASS`** | 8 steps | ~0.08s | 2026-09-15T19:13:09.614Z |
| **Cloud Production** | `https://practiceforceone.net` | **`PASS`** | 8 steps | ~0.49s | 2026-09-15T19:08:20.530Z |

---

## 3. Step-by-Step Clinical & Operational Walkthrough

Below is the verified phase-by-phase execution of **`DLP-OAS-36`**:

### Phase 1: 1. Patient Portal
* **Primary Actor:** `Patient (Self-Service)`
* **Application Screen:** [`/portal/login.html`](http://localhost:8080/portal/login.html)
* **Clinical Action & System Assertion:**
  > Patient books appointment for Botox and Morpheus8 RF microneedling

### Phase 2: 2. Front Desk
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Check-in and arrival confirmation

### Phase 3: 3. Clinical Rooming
* **Primary Actor:** `Clinical Medical Assistant (MA)`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Patient mentions missed menstrual period (LMP 6 weeks ago); in-clinic urine hCG test performed and confirmed positive

### Phase 4: 4. Action Center CDIE
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Absolute Blocker Trigger: PREGNANCY-LACTATION-CONTRAINDICATION fires; permanently locks neurotoxin, filler, and laser controls

### Phase 5: 5. Provider Consultation
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Provider congratulates patient and counsels on absolute medical spa contraindication during pregnancy/nursing

### Phase 6: 6. Clinical Discharge
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Safe pregnancy-compatible skincare regimen provided (azelaic acid, hyaluronic acid hydration); procedure aborted

### Phase 7: 7. Zero-Charge Checkout
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Encounter closed at zero fee ($0.00) with congratulatory aesthetic gift card issued

---

## 4. Run This Journey in PracticeForceOne

* **Interactive Step-by-Step Studio:** [Launch DLP-OAS-36 in Journey Studio](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-36)
* **Batch UAT Runner:** [Launch Staging Console](http://localhost:8080/ui/staging.html#uatTests)
* **Return to Catalog:** [User Acceptance DLP Journey Catalog](PracticeForceOneUatDlpCatalog)
