# ReCenter Oasis LLC — DLP-OAS-11 Walkthrough
## Active Systemic Lupus Erythematosus (SLE) & Severe Photosensitivity

> **Journey ID:** `DLP-OAS-11`  
> **Category:** Significant Comorbidities & High-Risk Triage  
> **Modality / Protocol:** Aesthetic Laser/IPL Lockout & Pivot to Lymphatic Hydration Protocol  
> **Settlement Structure:** Cash-Pay POS Debit Card ($250.00)  
> **Target Practice:** **ReCenter Oasis LLC** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)  
> **Scope Invariant:** 100% Cash-Pay / POS Financing / Memberships (**Zero Insurance Claims**)  
> **Interactive Studio Runner:** [`/ui/dlp-journeys.html?journey=DLP-OAS-11`](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-11)

---

## 1. Executive Summary & Clinical Story

Autoimmune connective tissue comorbidity. Patient requests IPL photofacial and laser resurfacing for facial erythema, but discloses diagnosed Systemic Lupus Erythematosus (SLE) on hydroxychloroquine. Action Center triggers hard thermal/optical lockout to prevent severe cutaneous Lupus flare.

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

Below is the verified phase-by-phase execution of **`DLP-OAS-11`**:

### Phase 1: 1. Patient Portal
* **Primary Actor:** `Patient (Self-Service)`
* **Application Screen:** [`/portal/login.html`](http://localhost:8080/portal/login.html)
* **Clinical Action & System Assertion:**
  > Registration requesting IPL photofacial; notes diagnosis of Systemic Lupus Erythematosus (SLE) and daily Plaquenil

### Phase 2: 2. Front Desk
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Intake verified; patient chart minted with AUTOIMMUNE_PHOTOSENSITIVITY alert

### Phase 3: 3. Clinic Arrival
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Check-in and room assignment

### Phase 4: 4. Clinical Rooming
* **Primary Actor:** `Clinical Medical Assistant (MA)`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Vitals, antinuclear antibody history, and inspection of malar rash (sparing nasolabial folds)

### Phase 5: 5. Action Center CDIE
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Absolute Blocker Trigger: AES-AUTOIMMUNE-LUPUS-PHOTOSENSITIVITY fires; permanently locks all IPL and laser resurfacing modules

### Phase 6: 6. Provider Consultation
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Provider counsels patient that thermal and broad-spectrum light energy can trigger severe disfiguring cutaneous Lupus flares

### Phase 7: 7. Safe Protocol Pivot
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Patient agrees to non-thermal gentle manual lymphatic drainage and soothing hyaluronic acid biocellulose mask

### Phase 8: 8. Clinical Photography
* **Primary Actor:** `Clinical Medical Assistant (MA)`
* **Application Screen:** [`/ui/photography.html`](http://localhost:8080/ui/photography.html)
* **Clinical Action & System Assertion:**
  > Polarized baseline photography documenting erythema distribution for rheumatology baseline

### Phase 9: 9. Aesthetician Treatment
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Gentle manual lymphatic drainage facial + barrier repair peptide serum application (zero heat, zero light)

### Phase 10: 10. Clinical Documentation
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Documentation of Lupus safety protocol, thermal avoidance rationale, and soothing skin barrier response

### Phase 11: 11. Follow-Up Booking
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/cf.html?formType=appointments_cf`](http://localhost:8080/ui/cf.html?formType=appointments_cf)
* **Clinical Action & System Assertion:**
  > Monthly barrier maintenance facial scheduled

### Phase 12: 12. Sign & Lock Encounter
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Provider PIN sign-off; encounter sealed to SIGNED

### Phase 13: 13. POS Checkout
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Settled via debit card payment ($250.00)

### Phase 14: 14. Compliance Audit
* **Primary Actor:** `Compliance Auditor / Practice Administrator`
* **Application Screen:** [`/ui/staging.html#uatTests`](http://localhost:8080/ui/staging.html#uatTests)
* **Clinical Action & System Assertion:**
  > Autoimmune safety rule execution audited clean; zero claims generated

---

## 4. Run This Journey in PracticeForceOne

* **Interactive Step-by-Step Studio:** [Launch DLP-OAS-11 in Journey Studio](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-11)
* **Batch UAT Runner:** [Launch Staging Console](http://localhost:8080/ui/staging.html#uatTests)
* **Return to Catalog:** [User Acceptance DLP Journey Catalog](PracticeForceOneUatDlpCatalog)
