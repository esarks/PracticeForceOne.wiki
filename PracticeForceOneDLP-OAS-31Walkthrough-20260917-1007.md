# ReCenter Oasis LLC — DLP-OAS-31 Walkthrough
## Mandatory Consent Safety Blocker (CONSENT-BLOCKER-001)

> **Journey ID:** `DLP-OAS-31`  
> **Category:** Aesthetic Safety Gates, Refusals & Emergency Protocols  
> **Modality / Protocol:** Safety Gate Enforcement (CONSENT-BLOCKER-001)  
> **Settlement Structure:** Zero-Charge Clean Exit ($0.00)  
> **Target Practice:** **ReCenter Oasis LLC** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)  
> **Scope Invariant:** 100% Cash-Pay / POS Financing / Memberships (**Zero Insurance Claims**)  
> **Interactive Studio Runner:** [`/ui/dlp-journeys.html?journey=DLP-OAS-31`](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-31)

---

## 1. Executive Summary & Clinical Story

High-integrity clinical safety barrier test. When a patient refuses to sign the FDA Boxed Warning or informed consent disclosures, the system triggers a hard stop: treatment is physically blocked, no inventory is deducted, and encounter is closed at zero fee.

### Clinical & Operational Invariants
* **Zero Insurance Routing:** ReCenter Oasis operates with `bills_insurance: false`. No HCFA-1500 or EDI-837P claims are generated.
* **Point-of-Sale Settlement:** Every financial touchpoint terminates in a cashiered Square POS debit/credit transaction, financing installment, membership draft, or explicit $0 safety waiver.
* **Audit Trail:** Every clinical event, consent binding, and inventory lot reservation is immutably logged to the patient chart.

---

## 2. Verified Test Execution Results

| Test Target | Runtime Endpoint | Status | Step Count | Duration | Verified Timestamp |
| :--- | :--- | :---: | :---: | :---: | :--- |
| **Local Backend** | `http://127.0.0.1:8080` | **`PASS`** | 8 steps | ~0.08s | 2026-09-15T19:13:09.614Z |
| **Cloud Production** | `https://practiceforceone.net` | **`PASS`** | 8 steps | ~0.49s | 2026-09-15T19:08:20.530Z |

---

## 3. Step-by-Step Clinical & Operational Walkthrough

Below is the verified phase-by-phase execution of **`DLP-OAS-31`**:

### Phase 1: 1. Patient Portal
* **Primary Actor:** `Patient (Self-Service)`
* **Application Screen:** [`/portal/login.html`](http://localhost:8080/portal/login.html)
* **Clinical Action & System Assertion:**
  > Patient registers for full-face neurotoxin and dermal filler procedure

### Phase 2: 2. Front Desk
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Chart minted and appointment booked

### Phase 3: 3. Clinic Arrival
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Patient checks in and arrives in room

### Phase 4: 4. Informed Consent Refusal
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Patient explicitly declines the mandatory FDA Boxed Warning electronic consent form

### Phase 5: 5. Action Center CDIE
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Hard Gate Trigger: CONSENT-BLOCKER-001 fires; disables injection buttons and locks lot selection

### Phase 6: 6. Clinical Discharge
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Provider counsel logged; appointment aborted safely; zero inventory deducted

### Phase 7: 7. Front Desk Checkout
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Encounter closed at zero fee ($0.00) with clean audit trail

---

## 4. Run This Journey in PracticeForceOne

* **Interactive Step-by-Step Studio:** [Launch DLP-OAS-31 in Journey Studio](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-31)
* **Batch UAT Runner:** [Launch Staging Console](http://localhost:8080/ui/staging.html#uatTests)
* **Return to Catalog:** [User Acceptance DLP Journey Catalog](PracticeForceOneUatDlpCatalog)
