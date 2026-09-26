# ReCenter Oasis LLC — DLP-OAS-08 Walkthrough
## Severe Neuromuscular Disease (Myasthenia Gravis) Absolute Toxin Halt

> **Journey ID:** `DLP-OAS-08`  
> **Category:** Significant Comorbidities & High-Risk Triage  
> **Modality / Protocol:** CDIE Absolute Blocker: Botulinum Toxin Prohibited in Myasthenia Gravis  
> **Settlement Structure:** Non-Thermal Radiofrequency Skin Tightening ($350.00)  
> **Target Practice:** **ReCenter Oasis LLC** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)  
> **Scope Invariant:** 100% Cash-Pay / POS Financing / Memberships (**Zero Insurance Claims**)  
> **Interactive Studio Runner:** [`/ui/dlp-journeys.html?journey=DLP-OAS-08`](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-08)

---

## 1. Executive Summary & Clinical Story

High-risk neurological comorbidity screening. Patient requests Botox but discloses diagnosis of Myasthenia Gravis treated with pyridostigmine. Triggers an absolute CDIE contraindication halt, patient education on respiratory muscle paralysis risk, and safe pivot to non-neuromodulator RF tightening.

### Clinical & Operational Invariants
* **Zero Insurance Routing:** ReCenter Oasis operates with `bills_insurance: false`. No HCFA-1500 or EDI-837P claims are generated.
* **Point-of-Sale Settlement:** Every financial touchpoint terminates in a cashiered Square POS debit/credit transaction, financing installment, membership draft, or explicit $0 safety waiver.
* **Audit Trail:** Every clinical event, consent binding, and inventory lot reservation is immutably logged to the patient chart.

---

## 2. Verified Test Execution Results

| Test Target | Runtime Endpoint | Status | Step Count | Duration | Verified Timestamp |
| :--- | :--- | :---: | :---: | :---: | :--- |
| **Local Backend** | `http://127.0.0.1:8080` | **`PASS`** | 14 steps | ~0.08s | 2026-09-15T19:13:09.614Z |
| **Cloud Production** | `https://practiceforceone.net` | **`PASS`** | 14 steps | ~0.49s | 2026-09-15T19:08:20.530Z |

---

## 3. Step-by-Step Clinical & Operational Walkthrough

Below is the verified phase-by-phase execution of **`DLP-OAS-08`**:

### Phase 1: 1. Patient Portal
* **Primary Actor:** `Patient (Self-Service)`
* **Application Screen:** [`/portal/login.html`](http://localhost:8080/portal/login.html)
* **Clinical Action & System Assertion:**
  > Registration seeking upper face Botox; notes history of fluctuating ocular ptosis and Pyridostigmine (Mestinon)

### Phase 2: 2. Front Desk
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Check-in and arrival confirmation

### Phase 3: 3. Clinical Rooming
* **Primary Actor:** `Clinical Medical Assistant (MA)`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Vitals recorded; MA confirms diagnosed Myasthenia Gravis under active neurology management

### Phase 4: 4. Action Center CDIE
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Absolute Contraindication Trigger: AES-NEUROMUSCULAR-MYASTHENIA fires hard lock permanently blocking all neurotoxins

### Phase 5: 5. Provider Consultation
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Provider counsels patient on FDA Boxed Warning: botulinum toxin can precipitate fatal myasthenic crisis and dysphagia

### Phase 6: 6. Clinical Protocol Override
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Neurotoxin canceled; provider and patient agree on non-neuromuscular radiofrequency skin tightening

### Phase 7: 7. Photography & Re-Consent
* **Primary Actor:** `Clinical Medical Assistant (MA)`
* **Application Screen:** [`/ui/photography.html`](http://localhost:8080/ui/photography.html)
* **Clinical Action & System Assertion:**
  > 3-view facial baseline photos captured; RF tightening informed consent executed in portal

### Phase 8: 8. Provider Treatment
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Safe non-invasive bipolar radiofrequency skin tightening delivered across forehead and periorbital zone (zero toxin)

### Phase 9: 9. Clinical Documentation
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Detailed documentation of Myasthenia Gravis refusal, neurological discussion, and safe alternative therapy

### Phase 10: 10. Follow-Up Booking
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/cf.html?formType=appointments_cf`](http://localhost:8080/ui/cf.html?formType=appointments_cf)
* **Clinical Action & System Assertion:**
  > 4-week skin tightening review scheduled

### Phase 11: 11. Sign & Lock Encounter
* **Primary Actor:** `Provider / Clinician`
* **Application Screen:** [`/ui/encounter-cf.html`](http://localhost:8080/ui/encounter-cf.html)
* **Clinical Action & System Assertion:**
  > Signed with provider PIN; encounter locked to SIGNED

### Phase 12: 12. POS Checkout
* **Primary Actor:** `Front Desk / Patient Care Coordinator`
* **Application Screen:** [`/ui/kanban.html`](http://localhost:8080/ui/kanban.html)
* **Clinical Action & System Assertion:**
  > Front desk settles RF procedure fee ($350.00) via debit card

### Phase 13: 13. Compliance Audit
* **Primary Actor:** `Compliance Auditor / Practice Administrator`
* **Application Screen:** [`/ui/staging.html#uatTests`](http://localhost:8080/ui/staging.html#uatTests)
* **Clinical Action & System Assertion:**
  > Safety refusal and alternative treatment audited clean; zero insurance claims

---

## 4. Run This Journey in PracticeForceOne

* **Interactive Step-by-Step Studio:** [Launch DLP-OAS-08 in Journey Studio](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-08)
* **Batch UAT Runner:** [Launch Staging Console](http://localhost:8080/ui/staging.html#uatTests)
* **Return to Catalog:** [User Acceptance DLP Journey Catalog](PracticeForceOneUatDlpCatalog)
