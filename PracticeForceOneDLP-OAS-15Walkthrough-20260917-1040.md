# ReCenter Oasis LLC — DLP-OAS-15 Walkthrough
## Monthly VIP Membership Auto-Debit Failure & Grace Recovery Protocol

> **Journey ID:** `DLP-OAS-15`  
> **Category:** Financial Exceptions, POS Declines & Payment Recovery  
> **Modality / Protocol:** MedSpa VIP Glow & Slim Monthly Membership ($399.00/month)  
> **Settlement Structure:** Recurring Auto-Debit with Expired Card Recovery ($399.00)  
> **Target Practice:** **ReCenter Oasis LLC** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)  
> **Scope Invariant:** 100% Cash-Pay / POS Financing / Memberships (**Zero Insurance Claims**)  
> **Interactive Studio Runner:** [`/ui/dlp-journeys.html?journey=DLP-OAS-15`](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-15)

---

## 1. Executive Summary & Clinical Story

Recurring wellness membership revenue recovery workflow. Automated monthly membership draft fails with code `CARD_EXPIRED`. System initiates 5-day grace period, sends secure card update link to patient mobile portal, patient enters new card, and auto-retry recovers full payment.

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

Below is the verified phase-by-phase execution of **`DLP-OAS-15`**:

### Phase 1: 1. Membership Billing Cron
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Scheduled monthly membership auto-debit triggers for patient's $399.00 VIP Wellness tier

### Phase 2: 2. Billing Exception Trigger
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Payment gateway returns: `DECLINED: CARD_EXPIRED (Exp: 08/26)`

### Phase 3: 3. Workflow Exception State
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Membership marked 'Past Due - Grace Period Day 1'; automated SMS & email notification dispatched

### Phase 4: 4. Patient Portal Self-Service
* **Primary Actor:** `Patient (Self-Service)`
* **Application Screen:** [`/portal/login.html`](http://localhost:8080/portal/login.html)
* **Clinical Action & System Assertion:**
  > Patient receives text alert with one-click secure tokenized card update link

### Phase 5: 5. Patient Portal Card Update
* **Primary Actor:** `Patient (Self-Service)`
* **Application Screen:** [`/portal/login.html`](http://localhost:8080/portal/login.html)
* **Clinical Action & System Assertion:**
  > Patient enters replacement Visa debit card with updated 2029 expiration date

### Phase 6: 6. Automated Payment Retry
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Gateway triggers immediate re-try of $399.00 balance; returns `TRANSACTION_APPROVED` (Auth #M91048)

### Phase 7: 7. Membership Status Restored
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Membership automatically transitions back to 'Active / Good Standing'

### Phase 8: 8. Treatment Entitlement Unlocked
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Patient's monthly Botox banking units (10 Units) and complimentary B12 shot credited to chart ledger

### Phase 9: 9. Patient Check-In & Service
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Patient arrives at clinic; front desk verifies active membership; B12 booster administered at $0 copay

### Phase 10: 10. Sign & Lock Encounter
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Provider PIN sign-off; encounter sealed

### Phase 11: 11. POS Closeout
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Checkout completed under active membership entitlement ($0 balance due)

### Phase 12: 12. Compliance Audit
* **Primary Actor:** `Compliance Auditor / Practice Administrator`
* **Application Screen:** [`/ui/staging.html#uatTests`](http://localhost:8080/ui/staging.html#uatTests)
* **Clinical Action & System Assertion:**
  > Recurring revenue audit verified; zero claims generated

---

## 4. Run This Journey in PracticeForceOne

* **Interactive Step-by-Step Studio:** [Launch DLP-OAS-15 in Journey Studio](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-15)
* **Batch UAT Runner:** [Launch Staging Console](http://localhost:8080/ui/staging.html#uatTests)
* **Return to Catalog:** [User Acceptance DLP Journey Catalog](PracticeForceOneUatDlpCatalog)
