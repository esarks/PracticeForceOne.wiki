# ReCenter Oasis LLC — DLP-OAS-01 Walkthrough
## Full-Face Staged Restoration (3-Visit Longitudinal Care Arc)

> **Journey ID:** `DLP-OAS-01`  
> **Category:** Multi-Visit Staged Facial Transformation  
> **Modality / Protocol:** Staged Protocol: Botox (34U) -> Voluma XC (2.0mL) -> Kysse (1.0mL)  
> **Settlement Structure:** Staged Cash-Pay POS Card ($2,844.00 Total Package)  
> **Target Practice:** **ReCenter Oasis LLC** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)  
> **Scope Invariant:** 100% Cash-Pay / POS Financing / Memberships (**Zero Insurance Claims**)  
> **Interactive Studio Runner:** [`/ui/dlp-journeys.html?journey=DLP-OAS-01`](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-01)

---

## 1. Executive Summary & Clinical Story

Flagship 3-visit longitudinal transformation arc. Visit 1 (Day 0) establishes upper face dynamic relaxation; Visit 2 (Week 2) assesses 14-day toxin symmetry and delivers midface malar structural lift; Visit 3 (Week 6) completes perioral lip architecture and delivers final balance sign-off.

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

Below is the verified phase-by-phase execution of **`DLP-OAS-01`**:

### Phase 1: 1. Patient Portal
* **Primary Actor:** `Patient (Self-Service)`
* **Application Screen:** [`/portal/login.html`](http://localhost:8080/portal/login.html)
* **Clinical Action & System Assertion:**
  > Registration with aesthetic goals of full-face rejuvenation and pan-facial aging reversal

### Phase 2: 2. Front Desk
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Intake triage, identity check, and master Chart UUID creation

### Phase 3: 3. Visit 1 (Day 0 - Initial Staging)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Scheduling & Arrival for 60-min comprehensive facial consultation

### Phase 4: 4. Visit 1 (Clinical Rooming & Photos)
* **Primary Actor:** `Clinical Medical Assistant (MA)`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Baseline vitals, polypharmacy check, and 5-view Canfield baseline photography

### Phase 5: 5. Visit 1 (Toxin Treatment)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Provider administers upper face 3-zone Botox (34.0U); lot deducted; 4hr upright instructions given

### Phase 6: 6. Visit 1 (POS Partial Settlement)
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Front desk collects Visit 1 procedure fee ($544.00) via credit card

### Phase 7: 7. Interval Monitoring
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Automated portal 7-day post-toxin symptom check-in; zero brow ptosis reported

### Phase 8: 8. Visit 2 (Week 2 - Midface Volumization)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Check-in and 14-day toxin outcome photography (smooth glabella/frontalis confirmed)

### Phase 9: 9. Visit 2 (Structural Dermal Filler)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Provider delivers Juvéderm Voluma XC (2.0mL) deep supraperiosteal on cheekbones via 27G cannula

### Phase 10: 10. Visit 2 (POS Settlement)
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Front desk processes Visit 2 structural filler charge ($1,600.00)

### Phase 11: 11. Interval Monitoring
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > 4-week healing check-in; mild bruising resolved; no delayed inflammatory nodules

### Phase 12: 12. Visit 3 (Week 6 - Lip & Perioral Finish)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Check-in and multi-spectral photography evaluating cheek-to-lip proportions

### Phase 13: 13. Visit 3 (Lip Architecture)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Provider injects Restylane Kysse (1.0mL) for vermilion border and philtral column definition

### Phase 14: 14. Final Master Sign-Off
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Provider documents comprehensive completion note; seals 3-visit chart to SIGNED

### Phase 15: 15. Visit 3 (Final POS Settlement)
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Final checkout collected via credit card ($700.00); 6-month maintenance plan scheduled

### Phase 16: 16. Compliance Audit
* **Primary Actor:** `Compliance Auditor / Practice Administrator`
* **Application Screen:** [`/ui/staging.html#uatTests`](http://localhost:8080/ui/staging.html#uatTests)
* **Clinical Action & System Assertion:**
  > Verification of cash medspa ledger across all 3 visits; zero insurance claims minted

---

## 4. Run This Journey in PracticeForceOne

* **Interactive Step-by-Step Studio:** [Launch DLP-OAS-01 in Journey Studio](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-01)
* **Batch UAT Runner:** [Launch Staging Console](http://localhost:8080/ui/staging.html#uatTests)
* **Return to Catalog:** [User Acceptance DLP Journey Catalog](PracticeForceOneUatDlpCatalog)
