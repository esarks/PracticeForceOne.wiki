# ReCenter Oasis LLC — DLP-OAS-18 Walkthrough
## Package Pre-Payment & Multi-Visit Depletion Ledger

> **Journey ID:** `DLP-OAS-18`  
> **Category:** Financial Exceptions, POS Declines & Payment Recovery  
> **Modality / Protocol:** DiamondGlow 3-Pack Treatment Series ($750.00 Package Pre-Paid)  
> **Settlement Structure:** Package Credit Depletion ($0.00 Due Today / 2 Remaining)  
> **Target Practice:** **ReCenter Oasis LLC** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)  
> **Scope Invariant:** 100% Cash-Pay / POS Financing / Memberships (**Zero Insurance Claims**)  
> **Interactive Studio Runner:** [`/ui/dlp-journeys.html?journey=DLP-OAS-18`](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-18)

---

## 1. Executive Summary & Clinical Story

Multi-session aesthetic package ledger management. Demonstrates patient purchasing a 3-treatment DiamondGlow package, redeeming Visit 1 today, deducting 1 session from the chart balance, and checking out with $0.00 due while maintaining a transparent balance ledger.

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

Below is the verified phase-by-phase execution of **`DLP-OAS-18`**:

### Phase 1: 1. Patient Portal
* **Primary Actor:** `Patient (Self-Service)`
* **Application Screen:** [`/portal/login.html`](http://localhost:8080/portal/login.html)
* **Clinical Action & System Assertion:**
  > Registration seeking DiamondGlow package savings

### Phase 2: 2. Front Desk
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Intake verified; Chart created

### Phase 3: 3. POS Package Purchase
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Patient purchases 'DiamondGlow 3-Treatment Package' for $750.00 via credit card

### Phase 4: 4. Chart Package Ledger
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > System credits patient chart with 3 DiamondGlow service entitlements

### Phase 5: 5. Clinical Rooming & Treatment
* **Primary Actor:** `Clinical Medical Assistant (MA)`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Aesthetician delivers Visit 1 DiamondGlow microdermabrasion with TNS infusion

### Phase 6: 6. Clinical Documentation
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Clinical note filed; session 1 of 3 marked completed

### Phase 7: 7. Front Desk Checkout
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Clerk opens POS checkout; system automatically detects active package balance

### Phase 8: 8. Package Depletion
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > System deducts 1 package credit; displays 'Today's Balance: $0.00 (Credits Remaining: 2)'

### Phase 9: 9. Zero-Balance Receipt
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Receipt #POS-PKG-7721 printed confirming zero payment due today and remaining entitlement

### Phase 10: 10. Follow-Up Booking
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/cf.html?formType=appointments_cf`](http://localhost:8080/ui/cf.html?formType=appointments_cf)
* **Clinical Action & System Assertion:**
  > Visit 2 of package scheduled in 4 weeks

### Phase 11: 11. Sign & Lock Encounter
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Encounter legally sealed to SIGNED

### Phase 12: 12. Compliance Audit
* **Primary Actor:** `Compliance Auditor / Practice Administrator`
* **Application Screen:** [`/ui/staging.html#uatTests`](http://localhost:8080/ui/staging.html#uatTests)
* **Clinical Action & System Assertion:**
  > Package liability ledger reconciled; zero insurance claims

---

## 4. Run This Journey in PracticeForceOne

* **Interactive Step-by-Step Studio:** [Launch DLP-OAS-18 in Journey Studio](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-18)
* **Batch UAT Runner:** [Launch Staging Console](http://localhost:8080/ui/staging.html#uatTests)
* **Return to Catalog:** [User Acceptance DLP Journey Catalog](PracticeForceOneUatDlpCatalog)
