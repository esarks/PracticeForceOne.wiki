# ReCenter Oasis LLC — DLP-OAS-16 Walkthrough
## High-Value Procedure ($3,400) Fraud Alert Hold & Bank Override

> **Journey ID:** `DLP-OAS-16`  
> **Category:** Financial Exceptions, POS Declines & Payment Recovery  
> **Modality / Protocol:** Pan-Facial Multi-Syringe Transformation ($3,400.00 Total)  
> **Settlement Structure:** High-Value POS Card with Mobile 2FA Authorization ($3,400.00)  
> **Target Practice:** **ReCenter Oasis LLC** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)  
> **Scope Invariant:** 100% Cash-Pay / POS Financing / Memberships (**Zero Insurance Claims**)  
> **Interactive Studio Runner:** [`/ui/dlp-journeys.html?journey=DLP-OAS-16`](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-16)

---

## 1. Executive Summary & Clinical Story

High-ticket aesthetic transaction security protocol. Checkout for multi-syringe treatment triggers a bank fraud freeze with code `DECLINED_DO_NOT_HONOR_SUSPECTED_FRAUD`. Patient completes mobile 2FA security text from card issuer, front desk re-submits terminal charge, and payment clears.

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

Below is the verified phase-by-phase execution of **`DLP-OAS-16`**:

### Phase 1: 1. Patient Portal
* **Primary Actor:** `Patient (Self-Service)`
* **Application Screen:** [`/portal/login.html`](http://localhost:8080/portal/login.html)
* **Clinical Action & System Assertion:**
  > Registration and intake for multi-syringe pan-facial transformation

### Phase 2: 2. Clinical Treatment
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Provider administers 4.0 mL filler + 40U neurotoxin; record signed and locked

### Phase 3: 3. Front Desk Checkout
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Receptionist swipes patient's Mastercard for $3,400.00

### Phase 4: 4. POS Terminal Freeze
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Terminal displays error: `05: DECLINED_DO_NOT_HONOR / SUSPECTED_FRAUD_HOLD`

### Phase 5: 5. Bank Mobile Alert
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Patient's mobile phone rings with bank fraud notification text: 'Did you attempt $3,400.00 at ReCenter Oasis?'

### Phase 6: 6. Patient Fraud Verification
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Patient replies 'YES' to bank SMS prompt; bank confirms 'Card hold released, please re-try charge now'

### Phase 7: 7. POS Terminal Re-Submission
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Front desk re-inserts card and processes transaction

### Phase 8: 8. Payment Approved
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Terminal approves transaction with authorization code #AUTH-99281; transaction receipt generated

### Phase 9: 9. Receipt Delivery
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Detailed itemized invoice #POS-TRANS-3400 issued to patient with cosmetic lot numbers

### Phase 10: 10. Kanban Advance
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Workflow card moves to 'Completed & Fully Paid'

### Phase 11: 11. Compliance Audit
* **Primary Actor:** `Compliance Auditor / Practice Administrator`
* **Application Screen:** [`/ui/staging.html#uatTests`](http://localhost:8080/ui/staging.html#uatTests)
* **Clinical Action & System Assertion:**
  > Medical spa high-value transaction audit passed; zero insurance billing

---

## 4. Run This Journey in PracticeForceOne

* **Interactive Step-by-Step Studio:** [Launch DLP-OAS-16 in Journey Studio](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-16)
* **Batch UAT Runner:** [Launch Staging Console](http://localhost:8080/ui/staging.html#uatTests)
* **Return to Catalog:** [User Acceptance DLP Journey Catalog](PracticeForceOneUatDlpCatalog)
