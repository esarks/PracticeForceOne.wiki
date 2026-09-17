# ReCenter Oasis LLC — DLP-OAS-17 Walkthrough
## Late Cancellation Policy Enforcement & Booking Deposit Forfeiture

> **Journey ID:** `DLP-OAS-17`  
> **Category:** Financial Exceptions, POS Declines & Payment Recovery  
> **Modality / Protocol:** Aesthetic Procedure Booking Deposit Retainer ($200.00)  
> **Settlement Structure:** Enforced Deposit Forfeiture Conversion ($200.00)  
> **Target Practice:** **ReCenter Oasis LLC** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)  
> **Scope Invariant:** 100% Cash-Pay / POS Financing / Memberships (**Zero Insurance Claims**)  
> **Interactive Studio Runner:** [`/ui/dlp-journeys.html?journey=DLP-OAS-17`](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-17)

---

## 1. Executive Summary & Clinical Story

Operational financial policy enforcement. Patient with a booked 90-minute Morpheus8 RF procedure fails to arrive without giving 24 hours notice. The system enforces the medical spa cancellation policy: the $200 pre-booking deposit is forfeited and converted to a non-refundable clinic credit ledger.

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

Below is the verified phase-by-phase execution of **`DLP-OAS-17`**:

### Phase 1: 1. Patient Portal
* **Primary Actor:** `Patient (Self-Service)`
* **Application Screen:** [`/portal/login.html`](http://localhost:8080/portal/login.html)
* **Clinical Action & System Assertion:**
  > Patient books high-demand 90-minute Morpheus8 procedure 5 days in advance

### Phase 2: 2. Booking Deposit Charged
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/cf.html?formType=appointments_cf`](http://localhost:8080/ui/cf.html?formType=appointments_cf)
* **Clinical Action & System Assertion:**
  > Mandatory $200.00 credit card booking deposit processed at time of scheduling

### Phase 3: 3. Pre-Appointment Reminders
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Automated SMS reminders sent at 48 hours and 24 hours outlining the cancellation policy

### Phase 4: 4. Scheduled Appointment Time
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Appointment slot arrives; patient fails to arrive after 20 minutes (No-Show)

### Phase 5: 5. Reception Triage
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Front desk marks appointment status as 'No-Show / Unexcused Late Cancellation'

### Phase 6: 6. Action Center CDIE
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Cancellation Policy Rule: LATE-CANCELLATION-NO-SHOW-POLICY executes

### Phase 7: 7. Deposit Forfeiture
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > System automatically converts the $200.00 booking deposit to a forfeited late cancellation fee

### Phase 8: 8. Ledger Accounting
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > In-house patient ledger credited with $200 clinic retainer; schedule slot released for standby waitlist

### Phase 9: 9. Patient Notification
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Automated polite notification email transmitted with copy of signed cancellation agreement

### Phase 10: 10. Encounter Closeout
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Operational encounter closed with $0 outstanding balance

### Phase 11: 11. Compliance Audit
* **Primary Actor:** `Compliance Auditor / Practice Administrator`
* **Application Screen:** [`/ui/staging.html#uatTests`](http://localhost:8080/ui/staging.html#uatTests)
* **Clinical Action & System Assertion:**
  > Medical spa policy enforcement audit verified clean

---

## 4. Run This Journey in PracticeForceOne

* **Interactive Step-by-Step Studio:** [Launch DLP-OAS-17 in Journey Studio](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-17)
* **Batch UAT Runner:** [Launch Staging Console](http://localhost:8080/ui/staging.html#uatTests)
* **Return to Catalog:** [User Acceptance DLP Journey Catalog](PracticeForceOneUatDlpCatalog)
