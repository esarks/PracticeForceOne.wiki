# ReCenter Oasis LLC — DLP-OAS-06 Walkthrough
## Melasma Triple-Peel Staged Depigmentation (3-Visit Arc)

> **Journey ID:** `DLP-OAS-06`  
> **Category:** Multi-Visit Staged Facial Transformation  
> **Modality / Protocol:** Modified Jessner -> TCA 15% -> DiamondGlow Infusion  
> **Settlement Structure:** Cash-Pay POS Debit Card ($950.00 3-Session Series)  
> **Target Practice:** **ReCenter Oasis LLC** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)  
> **Scope Invariant:** 100% Cash-Pay / POS Financing / Memberships (**Zero Insurance Claims**)  
> **Interactive Studio Runner:** [`/ui/dlp-journeys.html?journey=DLP-OAS-06`](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-06)

---

## 1. Executive Summary & Clinical Story

Staged multi-modality depigmentation series for recalcitrant epidermal melasma. Visit 1 delivers preparatory Modified Jessner; Visit 2 performs targeted TCA 15% peeling; Visit 3 completes dermal hydration infusion.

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

Below is the verified phase-by-phase execution of **`DLP-OAS-06`**:

### Phase 1: 1. Patient Portal
* **Primary Actor:** `Patient (Self-Service)`
* **Application Screen:** [`/portal/login.html`](http://localhost:8080/portal/login.html)
* **Clinical Action & System Assertion:**
  > Registration seeking correction of stubborn bilateral cheek and forehead melasma

### Phase 2: 2. Front Desk
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Intake verified; patient chart minted

### Phase 3: 3. Visit 1 (Day 0 - Preparatory Peel)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Arrival, Woods lamp epidermal melanin examination, and 2-week retinoid cessation verified

### Phase 4: 4. Visit 1 (Modified Jessner)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > 2 coats applied; mild erythema endpoint reached; zinc mineral SPF applied

### Phase 5: 5. Visit 1 (POS Settlement)
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Settled via debit card transaction for 3-treatment series ($950.00)

### Phase 6: 6. Interval Monitoring
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Day 5 check-in confirms light flaking without hyperpigmentation

### Phase 7: 7. Visit 2 (Week 4 - TCA 15% Deepening)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Check-in and polarized progress photography showing 30% melanin lightening

### Phase 8: 8. Visit 2 (TCA Resurfacing)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > 1 coat TCA 15% applied to recalcitrant patches until Level 1 cloudy white frosting reached

### Phase 9: 9. Interval Monitoring
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Day 7 check-in confirms complete re-epithelialization; strict sun avoidance maintained

### Phase 10: 10. Visit 3 (Week 8 - Hydration & Infusion)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Check-in and Canfield multi-spectral analysis showing 75% melasma clearance

### Phase 11: 11. Visit 3 (DiamondGlow TNS Infusion)
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Diamond-tip exfoliation and deep infusion of growth factors and tranexamic acid serum

### Phase 12: 12. Final Master Sign-Off
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Provider documents final depigmentation milestone; encounter locked to SIGNED

### Phase 13: 13. POS Closeout
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Series completed; home maintenance hydroquinone/antioxidant regimen dispensed; $0 due

### Phase 14: 14. Compliance Audit
* **Primary Actor:** `Compliance Auditor / Practice Administrator`
* **Application Screen:** [`/ui/staging.html#uatTests`](http://localhost:8080/ui/staging.html#uatTests)
* **Clinical Action & System Assertion:**
  > Pure self-pay medspa transaction; zero insurance billing

---

## 4. Run This Journey in PracticeForceOne

* **Interactive Step-by-Step Studio:** [Launch DLP-OAS-06 in Journey Studio](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-06)
* **Batch UAT Runner:** [Launch Staging Console](http://localhost:8080/ui/staging.html#uatTests)
* **Return to Catalog:** [User Acceptance DLP Journey Catalog](PracticeForceOneUatDlpCatalog)
