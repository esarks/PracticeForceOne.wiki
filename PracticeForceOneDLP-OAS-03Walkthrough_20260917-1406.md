# ReCenter Oasis LLC — DLP-OAS-03 Walkthrough
## Morpheus8 RF Microneedling 3-Pass Package (3-Visit Arc)

> **Journey ID:** `DLP-OAS-03`  
> **Category:** Multi-Visit Staged Facial Transformation  
> **Modality / Protocol:** Morpheus8 Subdermal Remodeling (3 Sessions at 6-week intervals)  
> **Settlement Structure:** Cash-Pay POS Credit Card ($3,600.00 3-Pack)  
> **Target Practice:** **ReCenter Oasis LLC** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)  
> **Scope Invariant:** 100% Cash-Pay / POS Financing / Memberships (**Zero Insurance Claims**)  
> **Interactive Studio Runner:** [`/ui/dlp-journeys.html?journey=DLP-OAS-03`](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-03)

---

## 1. Executive Summary & Clinical Story

Serial fractional radiofrequency treatment arc for deep subdermal adipose remodeling. Visit 1 covers full face and neck; Visit 2 escalates depth to 4mm for submental tightening; Visit 3 delivers superficial 1mm resurfacing with topical exosomes.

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

Below is the verified phase-by-phase execution of **`DLP-OAS-03`**:

### Phase 1: 1. Patient Portal
* **Primary Actor:** `Patient (Self-Service)`
* **Application Screen:** [`/portal/login.html`](http://localhost:8080/portal/login.html)
* **Clinical Action & System Assertion:**
  > Registration seeking non-surgical jowl tightening and submental fat remodeling

### Phase 2: 2. Front Desk
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Demographic intake check and Chart UUID creation

### Phase 3: 3. Visit 1 (Session 1 - Day 0)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Arrival, vitals, pacemaker screening, and 45-minute compounding BLT topical numbing

### Phase 4: 4. Visit 1 (Imaging & Safety)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > High-definition photography; implant safety gate cleared

### Phase 5: 5. Visit 1 (RF Treatment)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Morpheus8 24-pin tip delivered across face and neck (3mm/2mm fixed mode, energy 30 mJ)

### Phase 6: 6. Visit 1 (POS Package Settlement)
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Settled via credit card payment for complete 3-session package ($3,600.00)

### Phase 7: 7. Interval Monitoring
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Day 4 text check-in confirms grid marks fading and erythema resolving normally

### Phase 8: 8. Visit 2 (Session 2 - Week 6)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Check-in and 6-week post-Session 1 progress photography confirming improved jawline definition

### Phase 9: 9. Visit 2 (Deep Submental Escalation)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Provider delivers high-energy burst mode (4mm depth, energy 40 mJ) to submentum and jowls

### Phase 10: 10. Visit 2 (Package Ledger Deduction)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Front desk logs redemption of Session 2 of 3 (Balance remaining: 1 session, $0 due)

### Phase 11: 11. Interval Monitoring
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > 6-week recovery check confirms zero post-inflammatory hyperpigmentation

### Phase 12: 12. Visit 3 (Session 3 - Week 12)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Arrival and pre-procedure numbing

### Phase 13: 13. Visit 3 (Final Resurfacing & Exosomes)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Full face treatment at 1.5mm followed by topical application of 5 billion ExoXpert exosomes

### Phase 14: 14. Final Master Sign-Off
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Provider documents completion of 3-pass protocol; encounter locked to SIGNED

### Phase 15: 15. POS Closeout
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Package ledger completed; sunscreen maintenance regimen dispensed; 1-year recall booked

### Phase 16: 16. Compliance Audit
* **Primary Actor:** `Compliance Auditor / Practice Administrator`
* **Application Screen:** [`/ui/staging.html#uatTests`](http://localhost:8080/ui/staging.html#uatTests)
* **Clinical Action & System Assertion:**
  > Medical spa device pulse counter logged; zero insurance claims

---

## 4. Run This Journey in PracticeForceOne

* **Interactive Step-by-Step Studio:** [Launch DLP-OAS-03 in Journey Studio](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-03)
* **Batch UAT Runner:** [Launch Staging Console](http://localhost:8080/ui/staging.html#uatTests)
* **Return to Catalog:** [User Acceptance DLP Journey Catalog](PracticeForceOneUatDlpCatalog)
