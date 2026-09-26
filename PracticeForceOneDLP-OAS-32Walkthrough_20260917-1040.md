# ReCenter Oasis LLC — DLP-OAS-32 Walkthrough
## Emergency Hyaluronidase Infiltration (1500 USP Units Hylenex)

> **Journey ID:** `DLP-OAS-32`  
> **Category:** Aesthetic Safety Gates, Refusals & Emergency Protocols  
> **Modality / Protocol:** Emergency Hyaluronidase Infiltration (Hylenex 1,500 USP Units)  
> **Settlement Structure:** Emergency Care Settlement & Waiver ($0.00)  
> **Target Practice:** **ReCenter Oasis LLC** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)  
> **Scope Invariant:** 100% Cash-Pay / POS Financing / Memberships (**Zero Insurance Claims**)  
> **Interactive Studio Runner:** [`/ui/dlp-journeys.html?journey=DLP-OAS-32`](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-32)

---

## 1. Executive Summary & Clinical Story

Emergency acute aesthetic complication protocol. Simulates sudden blanching and severe pain during nasolabial filler injection. Triggers immediate reversal protocol, high-dose Hylenex flooding, warm compress, and zero patient charge.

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

Below is the verified phase-by-phase execution of **`DLP-OAS-32`**:

### Phase 1: 1. Patient Portal
* **Primary Actor:** `Patient (Self-Service)`
* **Application Screen:** [`/portal/login.html`](http://localhost:8080/portal/login.html)
* **Clinical Action & System Assertion:**
  > Registration and intake for nasolabial dermal filler

### Phase 2: 2. Front Desk
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Chart creation and rooming

### Phase 3: 3. Clinical Rooming
* **Primary Actor:** `Clinical Medical Assistant (MA)`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Baseline vitals and photography

### Phase 4: 4. Treatment Initiation
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Right nasolabial fold filler administration initiated

### Phase 5: 5. Acute Event
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Immediate focal blanching, livedo reticularis, and severe pain detected along angular artery territory

### Phase 6: 6. Action Center CDIE
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Emergency Protocol Trigger: IMPENDING-VASCULAR-OCCLUSION alert fires immediately

### Phase 7: 7. Emergency Intervention
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Treatment halted; emergency reversal kit deployed: 1,500 USP Units Hylenex injected across vascular territory

### Phase 8: 8. Supportive Therapy
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Vigorous massage, heat packs, oral aspirin 325mg, and topical nitroglycerin applied

### Phase 9: 9. Photography & Perfusion Audit
* **Primary Actor:** `Clinical Medical Assistant (MA)`
* **Application Screen:** [`/ui/photography.html`](http://localhost:8080/ui/photography.html)
* **Clinical Action & System Assertion:**
  > Serial photography every 15 min proving capillary refill restored (<2 sec) and blanching resolved

### Phase 10: 10. Clinical Documentation
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Detailed emergency incident report filed and supervising physician alerted

### Phase 11: 11. Follow-Up Booking
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/cf.html?formType=appointments_cf`](http://localhost:8080/ui/cf.html?formType=appointments_cf)
* **Clinical Action & System Assertion:**
  > Mandatory 24-hour in-person vascular reassessment scheduled

### Phase 12: 12. Zero-Charge Checkout
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Encounter settled with emergency waiver at zero patient charge ($0.00)

---

## 4. Run This Journey in PracticeForceOne

* **Interactive Step-by-Step Studio:** [Launch DLP-OAS-32 in Journey Studio](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-32)
* **Batch UAT Runner:** [Launch Staging Console](http://localhost:8080/ui/staging.html#uatTests)
* **Return to Catalog:** [User Acceptance DLP Journey Catalog](PracticeForceOneUatDlpCatalog)
