# ReCenter Oasis LLC — DLP-OAS-13 Walkthrough
## POS Card Insufficient Funds Decline & Split-Tender Payment Recovery

> **Journey ID:** `DLP-OAS-13`  
> **Category:** Financial Exceptions, POS Declines & Payment Recovery  
> **Modality / Protocol:** Cheek Volumization (2.0 mL Voluma XC) with POS Decline & Split Tender  
> **Settlement Structure:** Split-Tender POS: $800.00 Visa Card + $800.00 Cash ($1,600.00 Total)  
> **Target Practice:** **ReCenter Oasis LLC** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)  
> **Scope Invariant:** 100% Cash-Pay / POS Financing / Memberships (**Zero Insurance Claims**)  
> **Interactive Studio Runner:** [`/ui/dlp-journeys.html?journey=DLP-OAS-13`](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-13)

---

## 1. Executive Summary & Clinical Story

Real-world financial exception workflow. Following successful administration of 2.0 mL Voluma, the patient's primary credit card declines with code `DECLINED_INSUFFICIENT_FUNDS` on the full $1,600 balance. Front desk executes split-tender recovery: $800 to secondary Visa card + $800 cash.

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

Below is the verified phase-by-phase execution of **`DLP-OAS-13`**:

### Phase 1: 1. Patient Portal
* **Primary Actor:** `Patient (Self-Service)`
* **Application Screen:** [`/portal/login.html`](http://localhost:8080/portal/login.html)
* **Clinical Action & System Assertion:**
  > Registration and booking for cheek volumization ($1,600.00)

### Phase 2: 2. Front Desk
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Intake verified; patient chart minted

### Phase 3: 3. Clinical Treatment
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Provider successfully administers 2.0 mL Juvéderm Voluma XC; encounter signed and locked

### Phase 4: 4. Front Desk Checkout
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Receptionist initiates payment on Square POS terminal for $1,600.00 using primary debit card

### Phase 5: 5. POS Exception Trigger
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Terminal emits audible decline tone; returns code: `51: DECLINED_INSUFFICIENT_FUNDS`

### Phase 6: 6. Workflow Board State
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Kanban card auto-shifts to 'Payment Exception / Collections' lane with red badge

### Phase 7: 7. Financial Exception Handling
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Front desk clerk discreetly informs patient; initiates multi-tender split recovery workflow

### Phase 8: 8. Split Tender Execution
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Clerk enters Tender 1: $800.00 to patient's backup Visa credit card (Approved, Auth #V88192)

### Phase 9: 9. Secondary Tender Execution
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Clerk enters Tender 2: $800.00 cash payment accepted into cash drawer

### Phase 10: 10. POS Balance Reconciled
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Balance due updates from $1,600.00 to $0.00; receipt #POS-SPLIT-8812 printed showing dual tender breakdown

### Phase 11: 11. Card Status Cleared
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Kanban card automatically shifts to 'Completed / Paid in Full' lane

### Phase 12: 12. Compliance Audit
* **Primary Actor:** `Compliance Auditor / Practice Administrator`
* **Application Screen:** [`/ui/staging.html#uatTests`](http://localhost:8080/ui/staging.html#uatTests)
* **Clinical Action & System Assertion:**
  > Proof of dual-tender reconciliation and complete cash medspa ledger audit

---

## 4. Run This Journey in PracticeForceOne

* **Interactive Step-by-Step Studio:** [Launch DLP-OAS-13 in Journey Studio](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-13)
* **Batch UAT Runner:** [Launch Staging Console](http://localhost:8080/ui/staging.html#uatTests)
* **Return to Catalog:** [User Acceptance DLP Journey Catalog](PracticeForceOneUatDlpCatalog)
