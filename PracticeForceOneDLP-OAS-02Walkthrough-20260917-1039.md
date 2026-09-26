# ReCenter Oasis LLC — DLP-OAS-02 Walkthrough
## Longitudinal Sculptra (PLLA) Neocollagenesis Series (3-Visit Arc)

> **Journey ID:** `DLP-OAS-02`  
> **Category:** Multi-Visit Staged Facial Transformation  
> **Modality / Protocol:** Sculptra Aesthetic (4 Vials total across 2 injection sessions)  
> **Settlement Structure:** Cash-Pay Multi-Session Package ($3,200.00)  
> **Target Practice:** **ReCenter Oasis LLC** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)  
> **Scope Invariant:** 100% Cash-Pay / POS Financing / Memberships (**Zero Insurance Claims**)  
> **Interactive Studio Runner:** [`/ui/dlp-journeys.html?journey=DLP-OAS-02`](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-02)

---

## 1. Executive Summary & Clinical Story

Rigorous 3-visit biostimulator protocol spaced across 4 months. Evaluates 48-hour pre-hydration reconstitution proof, Month 2 subdermal nodule palpation clearance prior to second treatment, 5-5-5 massage adherence, and package depletion.

### Clinical & Operational Invariants
* **Zero Insurance Routing:** ReCenter Oasis operates with `bills_insurance: false`. No HCFA-1500 or EDI-837P claims are generated.
* **Point-of-Sale Settlement:** Every financial touchpoint terminates in a cashiered Square POS debit/credit transaction, financing installment, membership draft, or explicit $0 safety waiver.
* **Audit Trail:** Every clinical event, consent binding, and inventory lot reservation is immutably logged to the patient chart.

---

## 2. Verified Test Execution Results

| Test Target | Runtime Endpoint | Status | Step Count | Duration | Verified Timestamp |
| :--- | :--- | :---: | :---: | :---: | :--- |
| **Local Backend** | `http://127.0.0.1:8080` | **`PASS`** | 17 steps | ~0.08s | 2026-09-15T19:13:09.614Z |
| **Cloud Production** | `https://practiceforceone.net` | **`PASS`** | 17 steps | ~0.49s | 2026-09-15T19:08:20.530Z |

---

## 3. Step-by-Step Clinical & Operational Walkthrough

Below is the verified phase-by-phase execution of **`DLP-OAS-02`**:

### Phase 1: 1. Patient Portal
* **Primary Actor:** `Patient (Self-Service)`
* **Application Screen:** [`/portal/login.html`](http://localhost:8080/portal/login.html)
* **Clinical Action & System Assertion:**
  > Registration seeking natural gradual collagen building for generalized facial deflation

### Phase 2: 2. Front Desk
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Intake verified; patient chart minted

### Phase 3: 3. Visit 1 (Month 0 - Baseline)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Check-in, vitals, and 5-view baseline photography documenting temporal and cheek hollowing

### Phase 4: 4. Visit 1 (Reconstitution Verification)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Action Center verifies 2 vials reconstituted 48 hours prior in 18mL SWFI + lidocaine

### Phase 5: 5. Visit 1 (PLLA Administration)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Subdermal fanning of 2 vials Sculptra across bilateral midface and preauricular vectors

### Phase 6: 6. Visit 1 (Massage & Education)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Immediate 5-min provider massage; delivery of 5-5-5 post-treatment massage instructions

### Phase 7: 7. Visit 1 (Package POS Settlement)
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Front desk collects full 2-session Sculptra package payment ($3,200.00) via Visa

### Phase 8: 8. Interval Monitoring
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Portal compliance survey confirms patient performing 5-min massage 5 times daily for 5 days

### Phase 9: 9. Visit 2 (Month 2 - Reinforcement)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Check-in and progress Canfield photography showing early neocollagenesis

### Phase 10: 10. Visit 2 (Nodule Palpation Safety Screen)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Provider performs deep manual palpation across prior injection zones; zero granulomas or nodules confirmed

### Phase 11: 11. Visit 2 (Second Session)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Subdermal delivery of 2 booster vials Sculptra targeting temple and jawline contouring

### Phase 12: 12. Interval Monitoring
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > 8-week tissue maturation monitoring; skin firmness and dermal thickness visibly improved

### Phase 13: 13. Visit 3 (Month 4 - Final Outcome)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Check-in and 5-view polarized final outcome photography demonstrating restored facial volume

### Phase 14: 14. Final Master Sign-Off
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Provider files final regenerative milestone report; encounter locked to SIGNED

### Phase 15: 15. POS Closeout
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Package ledger closed with $0 balance due; annual collagen maintenance visit scheduled

### Phase 16: 16. Compliance Audit
* **Primary Actor:** `Compliance Auditor / Practice Administrator`
* **Application Screen:** [`/ui/staging.html#uatTests`](http://localhost:8080/ui/staging.html#uatTests)
* **Clinical Action & System Assertion:**
  > Inventory deduction ledger verified for 4 vials; zero third-party billing

---

## 4. Run This Journey in PracticeForceOne

* **Interactive Step-by-Step Studio:** [Launch DLP-OAS-02 in Journey Studio](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-02)
* **Batch UAT Runner:** [Launch Staging Console](http://localhost:8080/ui/staging.html#uatTests)
* **Return to Catalog:** [User Acceptance DLP Journey Catalog](PracticeForceOneUatDlpCatalog)
