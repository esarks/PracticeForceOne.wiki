# ReCenter Oasis LLC — DLP-OAS-05 Walkthrough
## Staged Submental Kybella Double-Chin Lipolysis (2-Visit Arc)

> **Journey ID:** `DLP-OAS-05`  
> **Category:** Multi-Visit Staged Facial Transformation  
> **Modality / Protocol:** Deoxycholic Acid (Kybella Session 1: 2 Vials -> Session 2: 1 Vial)  
> **Settlement Structure:** Cash-Pay POS Credit Card ($1,800.00 Total)  
> **Target Practice:** **ReCenter Oasis LLC** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)  
> **Scope Invariant:** 100% Cash-Pay / POS Financing / Memberships (**Zero Insurance Claims**)  
> **Interactive Studio Runner:** [`/ui/dlp-journeys.html?journey=DLP-OAS-05`](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-05)

---

## 1. Executive Summary & Clinical Story

Two-visit staged adipolysis for submental fullness. Evaluates post-injection inflammatory edema resolution at 6 weeks, marginal mandibular nerve margin verification, and second session contour touch-up.

### Clinical & Operational Invariants
* **Zero Insurance Routing:** ReCenter Oasis operates with `bills_insurance: false`. No HCFA-1500 or EDI-837P claims are generated.
* **Point-of-Sale Settlement:** Every financial touchpoint terminates in a cashiered Square POS debit/credit transaction, financing installment, membership draft, or explicit $0 safety waiver.
* **Audit Trail:** Every clinical event, consent binding, and inventory lot reservation is immutably logged to the patient chart.

---

## 2. Verified Test Execution Results

| Test Target | Runtime Endpoint | Status | Step Count | Duration | Verified Timestamp |
| :--- | :--- | :---: | :---: | :---: | :--- |
| **Local Backend** | `http://127.0.0.1:8080` | **`PASS`** | 14 steps | ~0.08s | 2026-09-15T19:13:09.614Z |
| **Cloud Production** | `https://practiceforceone.net` | **`PASS`** | 14 steps | ~0.49s | 2026-09-15T19:08:20.530Z |

---

## 3. Step-by-Step Clinical & Operational Walkthrough

Below is the verified phase-by-phase execution of **`DLP-OAS-05`**:

### Phase 1: 1. Patient Portal
* **Primary Actor:** `Patient (Self-Service)`
* **Application Screen:** [`/portal/login.html`](http://localhost:8080/portal/login.html)
* **Clinical Action & System Assertion:**
  > Registration with chief complaint of persistent genetic double chin

### Phase 2: 2. Front Desk
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Intake review and official Chart creation

### Phase 3: 3. Visit 1 (Day 0 - Initial Lipolysis)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Arrival, vitals, and submental pinch test (>1.5cm pre-platysmal fat confirmed)

### Phase 4: 4. Visit 1 (Anatomical Mapping)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > 5-view baseline photography; temporary 1cm grid tattooed strictly below mandibular safety border

### Phase 5: 5. Visit 1 (Kybella 2 Vials)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Provider administers 20 micro-depots of deoxycholic acid (4.0 mL total); severe transient swelling expected

### Phase 6: 6. Visit 1 (POS Settlement)
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Front desk collects Session 1 fee ($1,200.00) via credit card

### Phase 7: 7. Interval Monitoring
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > 2-week text follow-up confirms expected bullfrog swelling peaked at day 4 and is resolving normally

### Phase 8: 8. Visit 2 (Week 6 - Touch-Up Evaluation)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Arrival and 6-week post-lipolysis photography showing 40% submental volume reduction

### Phase 9: 9. Visit 2 (Marginal Mandibular Nerve Check)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Symmetrical lower lip eversion verified (zero marginal mandibular nerve paresis)

### Phase 10: 10. Visit 2 (Kybella 1 Vial)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Provider delivers 10 targeted micro-depots (2.0 mL) into residual central submental fat pad

### Phase 11: 11. Final Master Sign-Off
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Provider documents successful 2-session protocol; encounter locked to SIGNED

### Phase 12: 12. Visit 2 (POS Settlement)
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Front desk collects Session 2 touch-up fee ($600.00); 12-week final contour check scheduled

### Phase 13: 13. Compliance Audit
* **Primary Actor:** `Compliance Auditor / Practice Administrator`
* **Application Screen:** [`/ui/staging.html#uatTests`](http://localhost:8080/ui/staging.html#uatTests)
* **Clinical Action & System Assertion:**
  > Medical spa inventory ledger reconciled; zero insurance claims

---

## 4. Run This Journey in PracticeForceOne

* **Interactive Step-by-Step Studio:** [Launch DLP-OAS-05 in Journey Studio](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-05)
* **Batch UAT Runner:** [Launch Staging Console](http://localhost:8080/ui/staging.html#uatTests)
* **Return to Catalog:** [User Acceptance DLP Journey Catalog](PracticeForceOneUatDlpCatalog)
