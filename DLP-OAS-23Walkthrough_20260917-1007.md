# ReCenter Oasis LLC — DLP-OAS-23 Walkthrough
## Jawline Angle & Mentum Retraction Profile Harmonization

> **Journey ID:** `DLP-OAS-23`  
> **Category:** Targeted Facial Volumization & Micro-Cannula  
> **Modality / Protocol:** Juvéderm Volux XC Structural Filler (2.0 mL)  
> **Settlement Structure:** Cash-Pay POS Credit Card ($1,700.00)  
> **Target Practice:** **ReCenter Oasis LLC** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)  
> **Scope Invariant:** 100% Cash-Pay / POS Financing / Memberships (**Zero Insurance Claims**)  
> **Interactive Studio Runner:** [`/ui/dlp-journeys.html?journey=DLP-OAS-23`](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-23)

---

## 1. Executive Summary & Clinical Story

Lower face profile harmonization targeting microgenia (receding chin) and mandibular angle definition. Enforces mental foramen and facial notch anatomical safe zones, profile alignment, and POS settlement.

### Clinical & Operational Invariants
* **Zero Insurance Routing:** ReCenter Oasis operates with `bills_insurance: false`. No HCFA-1500 or EDI-837P claims are generated.
* **Point-of-Sale Settlement:** Every financial touchpoint terminates in a cashiered Square POS debit/credit transaction, financing installment, membership draft, or explicit $0 safety waiver.
* **Audit Trail:** Every clinical event, consent binding, and inventory lot reservation is immutably logged to the patient chart.

---

## 2. Verified Test Execution Results

| Test Target | Runtime Endpoint | Status | Step Count | Duration | Verified Timestamp |
| :--- | :--- | :---: | :---: | :---: | :--- |
| **Local Backend** | `http://127.0.0.1:8080` | **`PASS`** | 15 steps | ~0.08s | 2026-09-15T19:13:09.614Z |
| **Cloud Production** | `https://practiceforceone.net` | **`PASS`** | 15 steps | ~0.49s | 2026-09-15T19:08:20.530Z |

---

## 3. Step-by-Step Clinical & Operational Walkthrough

Below is the verified phase-by-phase execution of **`DLP-OAS-23`**:

### Phase 1: 1. Patient Portal
* **Primary Actor:** `Patient (Self-Service)`
* **Application Screen:** [`/portal/login.html`](http://localhost:8080/portal/login.html)
* **Clinical Action & System Assertion:**
  > Registration with chief complaint of weak chin, submental skin laxity, and undefined jawline

### Phase 2: 2. Front Desk
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Demographic intake check and Chart UUID creation

### Phase 3: 3. Scheduling
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/cf.html?formType=appointments_cf`](http://localhost:8080/ui/cf.html?formType=appointments_cf)
* **Clinical Action & System Assertion:**
  > 60-minute structural jawline appointment booked with Colette Marchand, NP

### Phase 4: 4. Clinic Arrival
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Check-in and room assignment

### Phase 5: 5. Clinical Rooming
* **Primary Actor:** `Clinical Medical Assistant (MA)`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Baseline vitals, topical ice application, and bony landmark mapping

### Phase 6: 6. Clinical Photography
* **Primary Actor:** `Clinical Medical Assistant (MA)`
* **Application Screen:** [`/ui/photography.html`](http://localhost:8080/ui/photography.html)
* **Clinical Action & System Assertion:**
  > 5-view baseline photography with true 90-degree lateral profile measuring Rickett's E-line

### Phase 7: 7. Informed Consent
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > High-density structural filler consent signed covering bone resorption and mental nerve safety

### Phase 8: 8. Action Center CDIE
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Anatomical danger zone check: mental foramen location verified prior to injection

### Phase 9: 9. Provider Treatment
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Deep supraperiosteal bolus to pogonion and mentum (1.0 mL) plus mandibular angle contouring (1.0 mL)

### Phase 10: 10. Clinical Documentation
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Documented negative aspiration on bone, forward projection improvement, and capillary refill

### Phase 11: 11. Follow-Up Booking
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/cf.html?formType=appointments_cf`](http://localhost:8080/ui/cf.html?formType=appointments_cf)
* **Clinical Action & System Assertion:**
  > 30-day structural integration review booked

### Phase 12: 12. Sign & Lock Encounter
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Signed with provider PIN; record locked to SIGNED

### Phase 13: 13. POS Checkout
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Full POS payment settled via Visa card ($1,700.00)

### Phase 14: 14. Compliance Audit
* **Primary Actor:** `Compliance Auditor / Practice Administrator`
* **Application Screen:** [`/ui/staging.html#uatTests`](http://localhost:8080/ui/staging.html#uatTests)
* **Clinical Action & System Assertion:**
  > Pure self-pay medspa transaction; zero clearinghouse involvement

---

## 4. Run This Journey in PracticeForceOne

* **Interactive Step-by-Step Studio:** [Launch DLP-OAS-23 in Journey Studio](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-23)
* **Batch UAT Runner:** [Launch Staging Console](http://localhost:8080/ui/staging.html#uatTests)
* **Return to Catalog:** [User Acceptance DLP Journey Catalog](PracticeForceOneUatDlpCatalog)
