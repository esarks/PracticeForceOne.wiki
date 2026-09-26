# ReCenter Oasis LLC — DLP-OAS-10 Walkthrough
## True Type I Amide Local Anesthetic (Lidocaine) Anaphylaxis

> **Journey ID:** `DLP-OAS-10`  
> **Category:** Significant Comorbidities & High-Risk Triage  
> **Modality / Protocol:** Preservative-Free Saline Botox Reconstitution + 100% Lidocaine-Free HA  
> **Settlement Structure:** Cash-Pay POS Credit Card ($850.00)  
> **Target Practice:** **ReCenter Oasis LLC** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)  
> **Scope Invariant:** 100% Cash-Pay / POS Financing / Memberships (**Zero Insurance Claims**)  
> **Interactive Studio Runner:** [`/ui/dlp-journeys.html?journey=DLP-OAS-10`](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-10)

---

## 1. Executive Summary & Clinical Story

Life-threatening pharmaceutical allergy comorbidity. Patient has confirmed IgE-mediated anaphylaxis to dental lidocaine requiring epinephrine. Action Center locks all standard pre-mixed lidocaine fillers; routes to special compounding with preservative-free plain saline and lidocaine-free HA.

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

Below is the verified phase-by-phase execution of **`DLP-OAS-10`**:

### Phase 1: 1. Patient Portal
* **Primary Actor:** `Patient (Self-Service)`
* **Application Screen:** [`/portal/login.html`](http://localhost:8080/portal/login.html)
* **Clinical Action & System Assertion:**
  > Registration documenting prior ICU admission following dental lidocaine injection (hives, bronchospasm, angioedema)

### Phase 2: 2. Front Desk
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Allergy banner permanently flagged: CRITICAL_LIDOCAINE_ANAPHYLAXIS; Chart created

### Phase 3: 3. Scheduling
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/cf.html?formType=appointments_cf`](http://localhost:8080/ui/cf.html?formType=appointments_cf)
* **Clinical Action & System Assertion:**
  > 60-minute allergy-safe aesthetic slot reserved

### Phase 4: 4. Clinic Arrival
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Check-in and room assignment

### Phase 5: 5. Clinical Rooming
* **Primary Actor:** `Clinical Medical Assistant (MA)`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Vitals recorded; provider verifies emergency EpiPen and diphenhydramine present in room

### Phase 6: 6. Action Center CDIE
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Hard Blocker: AMIDE-LOCAL-ANESTHETIC-BLOCKER fires; locks standard BLT numbing cream and all fillers containing lidocaine (-XC, -L)

### Phase 7: 7. Clinical Photography
* **Primary Actor:** `Clinical Medical Assistant (MA)`
* **Application Screen:** [`/ui/photography.html`](http://localhost:8080/ui/photography.html)
* **Clinical Action & System Assertion:**
  > 5-view baseline Canfield photography captured

### Phase 8: 8. Compounding & Sourcing Protocol
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Provider confirms 100% plain preservative-free normal saline for toxin; sources unadulterated lidocaine-free hyaluronic acid

### Phase 9: 9. Non-Pharmacologic Anesthesia
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Sensory distraction device (Beauty Bar vibration) + topical ice packs applied for 10 minutes (zero local anesthetic)

### Phase 10: 10. Provider Treatment
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Upper face Botox 20U reconstituted in plain saline + 1.0 mL plain lidocaine-free HA filler delivered via 27G cannula

### Phase 11: 11. Post-Procedure Allergy Surveillance
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Patient observed in clinic for 30 minutes; vital signs stable; zero pruritus, urticaria, or wheezing

### Phase 12: 12. Clinical Documentation
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Detailed documentation of zero-lidocaine protocol, compounding lot numbers, and clean 30-min observation period

### Phase 13: 13. Follow-Up Booking
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/cf.html?formType=appointments_cf`](http://localhost:8080/ui/cf.html?formType=appointments_cf)
* **Clinical Action & System Assertion:**
  > 14-day outcome evaluation scheduled

### Phase 14: 14. Sign & Lock Encounter
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Provider PIN sign-off; encounter locked to SIGNED

### Phase 15: 15. POS Checkout
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Front desk payment collected via credit card ($850.00)

### Phase 16: 16. Compliance Audit
* **Primary Actor:** `Compliance Auditor / Practice Administrator`
* **Application Screen:** [`/ui/staging.html#uatTests`](http://localhost:8080/ui/staging.html#uatTests)
* **Clinical Action & System Assertion:**
  > Sterile compounding and anaphylaxis protocol audited; zero insurance billing

---

## 4. Run This Journey in PracticeForceOne

* **Interactive Step-by-Step Studio:** [Launch DLP-OAS-10 in Journey Studio](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-10)
* **Batch UAT Runner:** [Launch Staging Console](http://localhost:8080/ui/staging.html#uatTests)
* **Return to Catalog:** [User Acceptance DLP Journey Catalog](PracticeForceOneUatDlpCatalog)
