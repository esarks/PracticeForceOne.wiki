# ReCenter Oasis LLC — DLP-OAS-30 Walkthrough
## Myers Cocktail IV Micronutrient Infusion + Glutathione Push

> **Journey ID:** `DLP-OAS-30`  
> **Category:** Energy Devices, Advanced Peels & IV Therapy  
> **Modality / Protocol:** Myers Cocktail IV (500 mL Normal Saline + Vitamin C, B-Complex, Magnesium) + Glutathione 2000 mg  
> **Settlement Structure:** Cash-Pay POS Credit Card ($250.00)  
> **Target Practice:** **ReCenter Oasis LLC** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)  
> **Scope Invariant:** 100% Cash-Pay / POS Financing / Memberships (**Zero Insurance Claims**)  
> **Interactive Studio Runner:** [`/ui/dlp-journeys.html?journey=DLP-OAS-30`](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-30)

---

## 1. Executive Summary & Clinical Story

Relaxing wellness hydration lounge therapy. Evaluates renal clearance screening, sterile peripheral IV catheter placement, gravity infusion flow monitoring, antioxidant push, and POS payment.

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

Below is the verified phase-by-phase execution of **`DLP-OAS-30`**:

### Phase 1: 1. Patient Portal
* **Primary Actor:** `Patient (Self-Service)`
* **Application Screen:** [`/portal/login.html`](http://localhost:8080/portal/login.html)
* **Clinical Action & System Assertion:**
  > Intake seeking immune support, jet lag recovery, cellular detoxification, and skin brightness

### Phase 2: 2. Front Desk
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Intake review and official Chart creation

### Phase 3: 3. Scheduling
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/cf.html?formType=appointments_cf`](http://localhost:8080/ui/cf.html?formType=appointments_cf)
* **Clinical Action & System Assertion:**
  > 60-minute IV hydration lounge slot reserved

### Phase 4: 4. Clinic Arrival
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Check-in and escort to Hydration Lounge recliner

### Phase 5: 5. Clinical Rooming
* **Primary Actor:** `Clinical Medical Assistant (MA)`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Vitals, G6PD screening, kidney disease history check, and vein assessment

### Phase 6: 6. Clinical Photography
* **Primary Actor:** `Clinical Medical Assistant (MA)`
* **Application Screen:** [`/ui/photography.html`](http://localhost:8080/ui/photography.html)
* **Clinical Action & System Assertion:**
  > Documentation of sterile IV cannulation site in antecubital fossa

### Phase 7: 7. Informed Consent
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Intravenous micronutrient infusion and antioxidant push informed consent executed

### Phase 8: 8. Action Center CDIE
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Infusion rate and allergy check: confirms no allergy to sulfur or corn-derived Vitamin C

### Phase 9: 9. Provider Treatment
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > 22G IV catheter placed; 500 mL Myers Cocktail infused over 45 min followed by slow IV push of 2000 mg Glutathione

### Phase 10: 10. Clinical Documentation
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Site inspected post-removal with zero hematoma; vitals stable post-infusion; post-hydration water intake advised

### Phase 11: 11. Follow-Up Booking
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/cf.html?formType=appointments_cf`](http://localhost:8080/ui/cf.html?formType=appointments_cf)
* **Clinical Action & System Assertion:**
  > Bi-weekly wellness infusion reserved

### Phase 12: 12. Sign & Lock Encounter
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Provider PIN sign-off; encounter sealed

### Phase 13: 13. POS Checkout
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Settled via credit card POS transaction ($250.00)

### Phase 14: 14. Compliance Audit
* **Primary Actor:** `Compliance Auditor / Practice Administrator`
* **Application Screen:** [`/ui/staging.html#uatTests`](http://localhost:8080/ui/staging.html#uatTests)
* **Clinical Action & System Assertion:**
  > Compounded sterile inventory logged; zero claims generated

---

## 4. Run This Journey in PracticeForceOne

* **Interactive Step-by-Step Studio:** [Launch DLP-OAS-30 in Journey Studio](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-30)
* **Batch UAT Runner:** [Launch Staging Console](http://localhost:8080/ui/staging.html#uatTests)
* **Return to Catalog:** [User Acceptance DLP Journey Catalog](PracticeForceOneUatDlpCatalog)
