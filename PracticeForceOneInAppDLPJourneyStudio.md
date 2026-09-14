# PracticeForceOne — In-App Interactive DLP Journey Studio
## Direct In-App Step-by-Step Execution of Clinical, Operational, and Financial Test Journeys

> **Document ID:** WIKI-INAPP-DLP-JOURNEY-STUDIO  
> **Route in App:** `http://localhost:8080/ui/dlp-journeys.html`  
> **Target Wiki:** `PracticeForceOne.wiki`  
> **Controlling Specifications:** OAS-TKT-0197 / Pilot Standards STD-01 through STD-06 / CONSENT-BLOCKER-001  
> **Practices Supported:** ReCenter Oasis LLC (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`) & ReCenter Medical LLC (`abdfaad9-deb5-463d-a9f9-b9ac6e0e1078`)  
> **Audience:** Clinicians, Medical Directors, Clinic Staff, QA Engineers, and System Architects

---

## 1. Executive Summary

Historically, Discrete Lifecycle Proof (DLP) journeys in PracticeForceOne were executed via command-line Node scripts (`bin/dlp.mjs`, `bin/complex-dlp.mjs`). While effective for headless automated CI/CD runs, clinicians and operators needed the ability to **experience, train on, and execute these journeys directly inside the application itself, one step at a time**.

The **DLP Journey Studio** (`/ui/dlp-journeys.html`) is an interactive, browser-native execution surface embedded directly within the PracticeForceOne web application. It enables users to:

1. **Step-by-Step Execution:** Trigger each discrete clinical, administrative, and financial action individually with a single click.
2. **Direct Screen Deep-Links:** Jump directly to the live screen in PracticeForceOne (`/portal/`, `/ui/kanban.html`, `/ui/encounter-cf.html`, `/ui/checkout-cf.html`) corresponding to the current step to inspect state changes in real time.
3. **Live Evidence & Invariant Assertions:** View real-time HTTP requests, response payloads, cryptographic signatures, safety gate evaluations, and lot deduction records.
4. **Automated & Manual Modes:** Choose between granular one-step-at-a-time inspection or continuous automated progression.

```
┌──────────────────────────────────────────────────────────────────────────────────┐
│                         DLP JOURNEY STUDIO ARCHITECTURE                          │
├──────────────────────┬──────────────────────────────┬────────────────────────────┤
│ 1. Journey Selector  │ 2. Step Execution Console    │ 3. Live App Verification   │
│    • Complex OASIS   │    • [Execute Step Live]     │    • [↗ Open Screen in App]│
│    • Botox Mono      │    • Live Invariant Checks   │    • Real-time EHR updates │
│    • Filler Safety   │    • HTTP Request / Response │    • Kanban Card Movement  │
│    • Consent Refusal │    • Cryptographic Attest.   │    • 100% Audit Trace      │
└──────────────────────┴──────────────────────────────┴────────────────────────────┘
```

---

## 2. Accessing the Journey Studio in PracticeForceOne

### Navigation Route
* **In-App Sidebar:** Click **`DLP Journey Studio`** in the main navigation menu (under the Core / Clinical section).
* **Direct Browser URL:**
  ```text
  http://localhost:8080/ui/dlp-journeys.html
  ```
*(Requires active login session or standard development credentials `uat-harness@esarks.com`)*.

---

## 3. Available Extensive DLP Journeys

The studio includes five comprehensive journeys covering both cash-pay aesthetics and commercial primary care:

### Journey 1 (Flagship): Complex Deep Dive: Multi-Modality Combination (OASIS)
* **Scope:** 16 discrete steps traversing the entire clinical, operational, and financial lifecycle.
* **Practice:** ReCenter Oasis LLC (Cash-Pay Aesthetics).
* **Patient Persona:** Elena Reyes-Rostova (or custom generated test identity).
* **Clinical Modalities:** Upper Facial Botox (20.0 Units) + Midfacial Hyaluronic Acid Dermal Filler (1.0 mL Syringe).

#### Step-by-Step Sequence:
1. **Step 1 (Portal):** Patient Online Self-Registration & Polypharmacy Screening (`POST /api/portal/auth/register`).
2. **Step 2 (Front Desk):** Kanban Review & Official Patient Chart Minting (`POST /api/patients`).
3. **Step 3 (Front Desk):** Dual-Modality Appointment Scheduling with Colette Marchand, NP (`POST /api/appointments`).
4. **Step 4 (Front Desk):** Arrival Check-In; Kanban card moves to `patient_arrived` (`PUT /api/appointments/{id}`).
5. **Step 5 (Clinical MA):** Rooming, Baseline Vitals (BP 142/88) & Sulfa/Aspirin Reconciliation (`POST /api/vitals`).
6. **Step 6 (Clinical MA):** Standardized Pre-Op Canfield Cross-Polarized Photography (3 Views) (`POST /api/photographs`).
7. **Step 7 (Patient Portal):** Statutory Electronic Consents (FDA Boxed Warning & Vascular Necrosis) (`POST /api/consents`).
8. **Step 8 (Patient Portal):** Marketing Media Privacy Addendum (`CHART_ONLY` Opt-Out Refusal) (`POST /api/consents`).
9. **Step 9 (Safety Gate):** `CONSENT-BLOCKER-001` Precedence Enforcement Check (`GET /api/consents`).
10. **Step 10 (Clinician EHR):** Encounter Open & 18-Rule CDIE Action Center Evaluation (`POST /api/documentation/inference`).
11. **Step 11 (Clinician EHR):** Clinical Authorizations: In-Person GFE, Ptosis Baseline (MRD-1 4.5mm) & Reversal Kit Verification (`POST /api/clinical-documents`).
12. **Step 12 (Treatment):** Facial Injections & Inventory Lot Guard (`TEST-NEURO-B` reserve integrity) (`POST /api/inventory/dispense`).
13. **Step 13 (Documentation):** SOAP Clinical Note Narrative & 14-Day Touch-Up Calendar Booking (`POST /api/clinical-notes`).
14. **Step 14 (Chart Lock):** Provider Cryptographic PIN Signature & Read-Only Lock (`POST /api/encounters/{id}/sign`).
15. **Step 15 (POS):** Cash-Pay Multi-Item Point of Sale Checkout ($1,037.00 Credit Card Transaction) (`POST /api/pos/checkout`).
16. **Step 16 (Compliance Audit):** Post-Settlement Regulatory Compliance Audit (Enforces Zero 837P Claims) (`GET /api/claims`).

---

### Journey 2: Neurotoxin Facial Rejuvenation (OASIS)
* **Scope:** 7 focused steps.
* **Focus:** Glabellar complex & forehead rhytids, 34-unit anatomical facial dose mapping (`AES-NEUROTOXIN-DOSE-RECORD`), 12-week retreatment interval validation (`AES-NEUROTOXIN-INTERVAL`), active stock dispensation, and cash-pay settlement ($544.00).

### Journey 3: Dermal Filler & Vascular Safety Gate (OASIS)
* **Scope:** 8 focused steps.
* **Focus:** Nasolabial fold midfacial augmentation, facial danger zone alert near angular artery (`AES-HIGH-RISK-ANATOMY`), in-room 1500U Hyaluronidase emergency kit verification (`AES-FILLER-REVERSAL-READINESS`), blunt microcannula documentation, 5-second negative aspiration verification, and settlement ($700.00).

### Journey 4: Statutory Consent Refusal & Exception Hard-Stop (OASIS)
* **Scope:** 5 focused steps.
* **Focus:** Regulatory refusal path: Patient reviews FDA Boxed Warning and clicks *Decline/Refuse*. Verifies `CONSENT-BLOCKER-001` hard stop: system returns `HTTP 403 CONSENT_REQUIRED`, card locks in `patient_needs_consent`, injection is blocked, and encounter is cancelled cleanly without charges.

### Journey 5: Primary Care Chronic & Quality Gaps (MEDICAL)
* **Scope:** 6 focused steps.
* **Practice:** ReCenter Medical LLC (Commercial Multi-Payer).
* **Focus:** Dual-insurance commercial intake (BlueCross), 270/271 real-time eligibility check, essential hypertension (`I10`) blood pressure vitals control, Type 2 diabetes (`E11.9`) HbA1c/Foot/Eye care gaps, CPT 99214 coding, and 837P clearinghouse claim generation ($185.00).

---

## 4. How to Execute a Journey Step-by-Step

```
Step 1: Select Journey ──> Step 2: Click [Execute Step] ──> Step 3: Click [↗ Open Screen in App] ──> Step 4: Click [Next Step →]
```

1. **Select Journey:** Choose **`1. Complex Deep Dive: Combination (OASIS)`** from the top-left dropdown.
2. **Review Step Metadata:**
   * Notice the **Domain & Role Badge** (e.g., `PATIENT PORTAL`, `CLINICAL MA`, `PROVIDER (NP)`).
   * Review the **Clinical & Operational Purpose** card explaining why this step exists and what regulations govern it.
3. **Execute the Step Live:**
   * Click the bright blue **`[ Execute Step Directly in App ]`** button.
   * The button animates to *Executing Live...* and dispatches real API calls to the backend.
   * Upon completion, the status badge updates to **`✓ PASSED`** (or `✗ FAILED` if an invariant is violated).
   * The **Live Execution Evidence** panel displays verified assertions with green checkmarks.
   * The **HTTP Request & Response Log** console prints the exact method, endpoint, HTTP status, and round-trip duration in milliseconds.
4. **Inspect the Result in PracticeForceOne:**
   * Click **`[ ↗ Open Screen in App ]`** to open the real EHR screen in a separate browser tab.
   * For example, on Step 2, clicking this button opens `/ui/kanban.html` showing the newly minted patient card in the Kanban board.
   * On Step 5, it opens `/ui/encounter-cf.html` showing the recorded baseline vitals and reconciled Sulfa allergy.
   * On Step 15, it opens `/ui/checkout-cf.html` displaying the paid $1,037 receipt.
5. **Advance to Next Step:**
   * Click **`[ Next Step → ]`** to move forward, or check **`Auto-advance (2s)`** to have the runner automatically execute subsequent steps sequentially.
6. **Reset / Generate New Persona:**
   * Click **`[ + New Identity ]`** at any time to generate a fresh patient persona with unique email and timestamp, allowing infinite repeatable runs without database collisions.

---

## 5. Technical Architecture & File Inventory

| Component | Repository Path | Container Path (pfo-app) | Description |
| :--- | :--- | :--- | :--- |
| **Interactive Studio HTML** | `jac2024/app/.../ui/public/dlp-journeys.html` | `/app/scripts/.../ui/public/dlp-journeys.html` | Core in-app execution UI, state manager & API driver |
| **In-App Sidebar Navigation** | `jac2024/app/.../ui/public/sidebar.js` | `/app/scripts/.../ui/public/sidebar.js` | Registers `DLP Journey Studio` link in application menu |
| **Automated Headless Runner** | `jac2024/app/.../bin/complex-dlp.mjs` | — | Headless Chrome runner for CI/CD parity |
| **HTML Walkthrough Report** | `docs/dlp/walkthroughs/PracticeForceOneComplexDLPWalkthrough.html` | — | Static audited walkthrough viewer on port 8123 |
| **Wiki Training Manual** | `PracticeForceOne.wiki/PracticeForceOneInAppDLPJourneyStudio.md` | — | Official wiki user guide and operator manual |

---

> **Wiki Documentation Status:** Canonical System Feature  
> **Source Repository:** `PracticeForceOne.wiki`  
> **Author:** AgentDLP & AgentAesthetics (Clinical Journey Parity & Operational Verification)
