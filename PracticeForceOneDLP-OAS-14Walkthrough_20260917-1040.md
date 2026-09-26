# ReCenter Oasis LLC — DLP-OAS-14 Walkthrough
## Cherry / CareCredit Financing Rejection & In-House Installment Agreement

> **Journey ID:** `DLP-OAS-14`  
> **Category:** Financial Exceptions, POS Declines & Payment Recovery  
> **Modality / Protocol:** Full Facial Transformation Package ($2,400.00 Total)  
> **Settlement Structure:** In-House MedSpa Installment Contract: $1,200 Down + 2 x $600 Monthly  
> **Target Practice:** **ReCenter Oasis LLC** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)  
> **Scope Invariant:** 100% Cash-Pay / POS Financing / Memberships (**Zero Insurance Claims**)  
> **Interactive Studio Runner:** [`/ui/dlp-journeys.html?journey=DLP-OAS-14`](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-14)

---

## 1. Executive Summary & Clinical Story

Third-party patient financing rejection protocol. Patient applies for $2,400 Cherry patient financing but is rejected due to credit tiering. Front desk initiates the Oasis MedSpa In-House Auto-Debit Agreement: 50% down payment today + automated recurring ACH debit for remaining balance.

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

Below is the verified phase-by-phase execution of **`DLP-OAS-14`**:

### Phase 1: 1. Patient Portal
* **Primary Actor:** `Patient (Self-Service)`
* **Application Screen:** [`/portal/login.html`](http://localhost:8080/portal/login.html)
* **Clinical Action & System Assertion:**
  > Registration seeking full-face liquid transformation; applies for third-party financing in portal

### Phase 2: 2. Financing Exception
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Cherry financing API returns: `APPLICATION_DECLINED: CREDIT_SCORE_BELOW_TIER_1`

### Phase 3: 3. Front Desk Consultation
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Front desk presents the Oasis MedSpa In-House 0% Installment Agreement

### Phase 4: 4. Digital Contract Execution
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Patient reviews and electronically signs legally binding 3-month installment promissory note

### Phase 5: 5. Clinical Treatment
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Provider delivers full facial treatment (Neurotoxin + Dermal Filler); encounter locked to SIGNED

### Phase 6: 6. Front Desk Down Payment
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Clerk processes mandatory 50% down payment ($1,200.00) via debit card

### Phase 7: 7. Payment Schedule Automation
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/cf.html?formType=appointments_cf`](http://localhost:8080/ui/cf.html?formType=appointments_cf)
* **Clinical Action & System Assertion:**
  > Automated debit schedule created: Installment 1 ($600.00 due in 30 days) and Installment 2 ($600.00 due in 60 days)

### Phase 8: 8. Card Vaulting
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Patient's debit card tokenized in Stripe vault for scheduled auto-drafting

### Phase 9: 9. POS Receipt Generated
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Receipt #POS-INSTALL-4029 printed displaying down payment paid and remaining installment schedule

### Phase 10: 10. Card Status Advanced
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Workflow card moved to 'Completed (Active Installment Plan)'

### Phase 11: 11. Compliance Audit
* **Primary Actor:** `Compliance Auditor / Practice Administrator`
* **Application Screen:** [`/ui/staging.html#uatTests`](http://localhost:8080/ui/staging.html#uatTests)
* **Clinical Action & System Assertion:**
  > Self-pay installment ledger audited clean; zero insurance billing

---

## 4. Run This Journey in PracticeForceOne

* **Interactive Step-by-Step Studio:** [Launch DLP-OAS-14 in Journey Studio](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-14)
* **Batch UAT Runner:** [Launch Staging Console](http://localhost:8080/ui/staging.html#uatTests)
* **Return to Catalog:** [User Acceptance DLP Journey Catalog](PracticeForceOneUatDlpCatalog)
