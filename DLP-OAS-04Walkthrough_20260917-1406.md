# ReCenter Oasis LLC — DLP-OAS-04 Walkthrough
## 16-Week Medical Weight Loss & Metabolic Reset (4-Visit Arc)

> **Journey ID:** `DLP-OAS-04`  
> **Category:** Multi-Visit Staged Facial Transformation  
> **Modality / Protocol:** Compounded Semaglutide Protocol (0.25mg -> 0.50mg -> 1.0mg Titration)  
> **Settlement Structure:** Cash-Pay Recurring Monthly Membership ($399.00/mo x 4 Months)  
> **Target Practice:** **ReCenter Oasis LLC** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)  
> **Scope Invariant:** 100% Cash-Pay / POS Financing / Memberships (**Zero Insurance Claims**)  
> **Interactive Studio Runner:** [`/ui/dlp-journeys.html?journey=DLP-OAS-04`](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-04)

---

## 1. Executive Summary & Clinical Story

Longitudinal 4-visit medical spa metabolic optimization protocol. Evaluates InBody 770 body composition tracking across 16 weeks, thyroid cancer / MEN-2 screening, GI tolerance triage, dose escalation, and muscle mass preservation.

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

Below is the verified phase-by-phase execution of **`DLP-OAS-04`**:

### Phase 1: 1. Patient Portal
* **Primary Actor:** `Patient (Self-Service)`
* **Application Screen:** [`/portal/login.html`](http://localhost:8080/portal/login.html)
* **Clinical Action & System Assertion:**
  > Weight loss intake: dietary patterns, metabolic struggles, and goal weight (-25 lbs)

### Phase 2: 2. Front Desk
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Intake verified; patient chart minted

### Phase 3: 3. Visit 1 (Week 0 - Baseline)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Arrival, vitals (BP 132/84, BMI 30.2), and InBody 770 baseline scan (Weight: 194.5 lbs, Skeletal Muscle: 68.2 lbs)

### Phase 4: 4. Visit 1 (Safety Clearance & Injection)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Thyroid/pancreas safety gate cleared; initiation dose Semaglutide 0.25mg administered

### Phase 5: 5. Visit 1 (Membership POS Setup)
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Enrolled in recurring monthly MedSpa weight loss membership ($399.00/mo)

### Phase 6: 6. Interval Monitoring
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Weekly portal injection tracker confirms compliance and mild nausea managed with ginger

### Phase 7: 7. Visit 2 (Week 4 - Month 2 Titration)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Check-in, vitals (188.2 lbs, -6.3 lbs), and InBody scan showing 100% fat loss with muscle preserved

### Phase 8: 8. Visit 2 (Escalation to 0.50mg)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Provider approves escalation to 0.50mg weekly; dietary protein intake verified (110g/day)

### Phase 9: 9. Visit 2 (Membership Auto-Debit)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Month 2 automated debit verified ($399.00 processed)

### Phase 10: 10. Visit 3 (Week 8 - Month 3 Escalation)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Check-in, vitals (181.4 lbs, -13.1 lbs total), and GI tolerance screening passed

### Phase 11: 11. Visit 3 (Escalation to 1.0mg)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Provider increases dose to 1.0mg weekly; resistance training adherence confirmed

### Phase 12: 12. Visit 3 (Membership Auto-Debit)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Month 3 automated debit verified ($399.00 processed)

### Phase 13: 13. Visit 4 (Week 16 - Final Milestone)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Check-in, vitals (172.5 lbs, -22.0 lbs total!), and InBody scan confirming visceral fat score drop from 14 to 8

### Phase 14: 14. Final Master Sign-Off
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Provider documents 16-week success milestone; patient transitions to maintenance bi-weekly dosing

### Phase 15: 15. POS Closeout
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Month 4 membership debit finalized; celebratory aesthetic facial voucher issued

### Phase 16: 16. Compliance Audit
* **Primary Actor:** `Compliance Auditor / Practice Administrator`
* **Application Screen:** [`/ui/staging.html#uatTests`](http://localhost:8080/ui/staging.html#uatTests)
* **Clinical Action & System Assertion:**
  > Compounded pharmacy dispensing ledger audited; zero insurance claims

---

## 4. Run This Journey in PracticeForceOne

* **Interactive Step-by-Step Studio:** [Launch DLP-OAS-04 in Journey Studio](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-04)
* **Batch UAT Runner:** [Launch Staging Console](http://localhost:8080/ui/staging.html#uatTests)
* **Return to Catalog:** [User Acceptance DLP Journey Catalog](PracticeForceOneUatDlpCatalog)
