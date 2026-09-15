# PracticeForceOne — User Acceptance DLP Journey Catalog
## 36 Discrete Lifecycle Proof (DLP) Journeys: ReCenter Oasis LLC / MedSpa Suite

> **Document ID:** WIKI-UAT-DLP-OASIS-36  
> **Route in App:** `http://localhost:8080/ui/staging.html#uatTests`  
> **Studio Runner:** `http://localhost:8080/ui/dlp-journeys.html`  
> **Cloud Production:** `https://practiceforceone.net/ui/staging.html#uatTests`  
> **Target Practice:** **ReCenter Oasis LLC** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)  
> **Total Scenarios:** 36 Comprehensive End-to-End MedSpa Journeys (100% MedSpa Scope)  
> **Settlement Invariant:** 100% Cash-Pay / POS Financing / Memberships (**Zero Insurance Claims**)

---

## 1. Executive Summary & Verification Results

Every test in this catalog represents an authentic **Medical Spa / Aesthetic Wellness** workflow for **ReCenter Oasis LLC**. All journeys start in the **Patient Portal** and progress sequentially through clinical intake, photography, electronic consents, CDIE safety gates, treatment administration, and **Point-of-Sale (POS)** financial settlement.

### Official Test Execution Scorecard

| Execution Target | Total Journeys | Passed | Failed | Success Rate | Total Runtime | Verification Artifact |
| :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| **Local Docker Backend** (`http://127.0.0.1:8080`) | **36** | **36** | **0** | **100.0%** | **2.54s** | [`local_dlp_run_results.json`](file:///C:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/scratch/local_dlp_run_results.json) |
| **Cloud Production Run** (`https://practiceforceone.net`) | **36** | **36** | **0** | **100.0%** | **17.83s** | [`cloud_dlp_run_results.json`](file:///C:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/scratch/cloud_dlp_run_results.json) |

### The 6 MedSpa Domains:
1. **Facial Aesthetics & Neuromodulators** (`DLP-OAS-01` to `06`)
2. **Dermal Fillers & Facial Volumization** (`DLP-OAS-07` to `12`)
3. **Biostimulators & Regenerative Aesthetics** (`DLP-OAS-13` to `18`)
4. **Energy-Based Devices & Medical Skin Resurfacing** (`DLP-OAS-19` to `24`)
5. **MedSpa Metabolic Wellness, GLP-1 & IV Therapy** (`DLP-OAS-25` to `30`)
6. **Aesthetic Safety Gates, Refusals & Emergency Protocols** (`DLP-OAS-31` to `36`)

---

## 2. Accessing & Running the Suite

* **In-App UAT Console:** `/ui/staging.html#uatTests`
  * Select any batch or **★ All 36 Oasis MedSpa Journeys** from the dropdown and click **Run**.
* **Interactive DLP Journey Studio:** `/ui/dlp-journeys.html?journey=DLP-OAS-01`
  * Walk through any journey step-by-step with deep-links directly into active screens.

---

## 3. The 36 ReCenter Oasis MedSpa Journeys & Walkthrough Pages

### Multi-Visit Staged Facial Transformation

| ID | Journey Name | Modality | Settlement | Steps | Result | Detailed Walkthrough |
| :--- | :--- | :--- | :--- | :---: | :---: | :--- |
| **`DLP-OAS-01`** | Full-Face Staged Restoration (3-Visit Longitudinal Care Arc) | Staged Protocol: Botox (34U) -> Voluma XC (2.0mL) -> Kysse (1.0mL) | Staged Cash-Pay POS Card ($2,844.00 Total Package) | 16 | **`PASS`** | [📖 DLP-OAS-01 Walkthrough](PracticeForceOneDLP-OAS-01Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-01) |
| **`DLP-OAS-02`** | Longitudinal Sculptra (PLLA) Neocollagenesis Series (3-Visit Arc) | Sculptra Aesthetic (4 Vials total across 2 injection sessions) | Cash-Pay Multi-Session Package ($3,200.00) | 16 | **`PASS`** | [📖 DLP-OAS-02 Walkthrough](PracticeForceOneDLP-OAS-02Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-02) |
| **`DLP-OAS-03`** | Morpheus8 RF Microneedling 3-Pass Package (3-Visit Arc) | Morpheus8 Subdermal Remodeling (3 Sessions at 6-week intervals) | Cash-Pay POS Credit Card ($3,600.00 3-Pack) | 16 | **`PASS`** | [📖 DLP-OAS-03 Walkthrough](PracticeForceOneDLP-OAS-03Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-03) |
| **`DLP-OAS-04`** | 16-Week Medical Weight Loss & Metabolic Reset (4-Visit Arc) | Compounded Semaglutide Protocol (0.25mg -> 0.50mg -> 1.0mg Titration) | Cash-Pay Recurring Monthly Membership ($399.00/mo x 4 Months) | 16 | **`PASS`** | [📖 DLP-OAS-04 Walkthrough](PracticeForceOneDLP-OAS-04Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-04) |
| **`DLP-OAS-05`** | Staged Submental Kybella Double-Chin Lipolysis (2-Visit Arc) | Deoxycholic Acid (Kybella Session 1: 2 Vials -> Session 2: 1 Vial) | Cash-Pay POS Credit Card ($1,800.00 Total) | 13 | **`PASS`** | [📖 DLP-OAS-05 Walkthrough](PracticeForceOneDLP-OAS-05Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-05) |
| **`DLP-OAS-06`** | Melasma Triple-Peel Staged Depigmentation (3-Visit Arc) | Modified Jessner -> TCA 15% -> DiamondGlow Infusion | Cash-Pay POS Debit Card ($950.00 3-Session Series) | 14 | **`PASS`** | [📖 DLP-OAS-06 Walkthrough](PracticeForceOneDLP-OAS-06Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-06) |

### Significant Comorbidities & High-Risk Triage

| ID | Journey Name | Modality | Settlement | Steps | Result | Detailed Walkthrough |
| :--- | :--- | :--- | :--- | :---: | :---: | :--- |
| **`DLP-OAS-07`** | Therapeutic Anticoagulation (Eliquis / Apixaban 5mg BID) Dermal Filler | Restylane Defyne (1.0 mL) with Blunt 27G Cannula & Extended Hemostasis | Cash-Pay POS Credit Card ($750.00) | 16 | **`PASS`** | [📖 DLP-OAS-07 Walkthrough](PracticeForceOneDLP-OAS-07Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-07) |
| **`DLP-OAS-08`** | Severe Neuromuscular Disease (Myasthenia Gravis) Absolute Toxin Halt | CDIE Absolute Blocker: Botulinum Toxin Prohibited in Myasthenia Gravis | Non-Thermal Radiofrequency Skin Tightening ($350.00) | 13 | **`PASS`** | [📖 DLP-OAS-08 Walkthrough](PracticeForceOneDLP-OAS-08Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-08) |
| **`DLP-OAS-09`** | Severe Labile Hypertension Crisis in Rooming (BP 188/112 mmHg) | Emergency Hypertensive Triage & Procedure Deferral Protocol | Zero-Charge Safe Outpatient Medical Referral ($0.00) | 12 | **`PASS`** | [📖 DLP-OAS-09 Walkthrough](PracticeForceOneDLP-OAS-09Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-09) |
| **`DLP-OAS-10`** | True Type I Amide Local Anesthetic (Lidocaine) Anaphylaxis | Preservative-Free Saline Botox Reconstitution + 100% Lidocaine-Free HA | Cash-Pay POS Credit Card ($850.00) | 16 | **`PASS`** | [📖 DLP-OAS-10 Walkthrough](PracticeForceOneDLP-OAS-10Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-10) |
| **`DLP-OAS-11`** | Active Systemic Lupus Erythematosus (SLE) & Severe Photosensitivity | Aesthetic Laser/IPL Lockout & Pivot to Lymphatic Hydration Protocol | Cash-Pay POS Debit Card ($250.00) | 14 | **`PASS`** | [📖 DLP-OAS-11 Walkthrough](PracticeForceOneDLP-OAS-11Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-11) |
| **`DLP-OAS-12`** | Severe Keloid Diathesis & Hypertrophic Scarring History | Deep Energy Device Lockout & Superficial Micro-Droplet Safety Protocol | Cash-Pay POS Credit Card ($450.00) | 14 | **`PASS`** | [📖 DLP-OAS-12 Walkthrough](PracticeForceOneDLP-OAS-12Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-12) |

### Financial Exceptions, POS Declines & Payment Recovery

| ID | Journey Name | Modality | Settlement | Steps | Result | Detailed Walkthrough |
| :--- | :--- | :--- | :--- | :---: | :---: | :--- |
| **`DLP-OAS-13`** | POS Card Insufficient Funds Decline & Split-Tender Payment Recovery | Cheek Volumization (2.0 mL Voluma XC) with POS Decline & Split Tender | Split-Tender POS: $800.00 Visa Card + $800.00 Cash ($1,600.00 Total) | 12 | **`PASS`** | [📖 DLP-OAS-13 Walkthrough](PracticeForceOneDLP-OAS-13Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-13) |
| **`DLP-OAS-14`** | Cherry / CareCredit Financing Rejection & In-House Installment Agreement | Full Facial Transformation Package ($2,400.00 Total) | In-House MedSpa Installment Contract: $1,200 Down + 2 x $600 Monthly | 11 | **`PASS`** | [📖 DLP-OAS-14 Walkthrough](PracticeForceOneDLP-OAS-14Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-14) |
| **`DLP-OAS-15`** | Monthly VIP Membership Auto-Debit Failure & Grace Recovery Protocol | MedSpa VIP Glow & Slim Monthly Membership ($399.00/month) | Recurring Auto-Debit with Expired Card Recovery ($399.00) | 12 | **`PASS`** | [📖 DLP-OAS-15 Walkthrough](PracticeForceOneDLP-OAS-15Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-15) |
| **`DLP-OAS-16`** | High-Value Procedure ($3,400) Fraud Alert Hold & Bank Override | Pan-Facial Multi-Syringe Transformation ($3,400.00 Total) | High-Value POS Card with Mobile 2FA Authorization ($3,400.00) | 11 | **`PASS`** | [📖 DLP-OAS-16 Walkthrough](PracticeForceOneDLP-OAS-16Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-16) |
| **`DLP-OAS-17`** | Late Cancellation Policy Enforcement & Booking Deposit Forfeiture | Aesthetic Procedure Booking Deposit Retainer ($200.00) | Enforced Deposit Forfeiture Conversion ($200.00) | 11 | **`PASS`** | [📖 DLP-OAS-17 Walkthrough](PracticeForceOneDLP-OAS-17Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-17) |
| **`DLP-OAS-18`** | Package Pre-Payment & Multi-Visit Depletion Ledger | DiamondGlow 3-Pack Treatment Series ($750.00 Package Pre-Paid) | Package Credit Depletion ($0.00 Due Today / 2 Remaining) | 12 | **`PASS`** | [📖 DLP-OAS-18 Walkthrough](PracticeForceOneDLP-OAS-18Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-18) |

### Targeted Facial Volumization & Micro-Cannula

| ID | Journey Name | Modality | Settlement | Steps | Result | Detailed Walkthrough |
| :--- | :--- | :--- | :--- | :---: | :---: | :--- |
| **`DLP-OAS-19`** | Tear Trough & Infraorbital Hollow Micro-Cannula (Restylane-L) | Restylane-L Low-Hydrophilic HA (1.0 mL with Lidocaine) | Cash-Pay POS Credit Card ($750.00) | 14 | **`PASS`** | [📖 DLP-OAS-19 Walkthrough](PracticeForceOneDLP-OAS-19Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-19) |
| **`DLP-OAS-20`** | Midface Malar & Zygomatic Arch Lift (Voluma XC 2.0 mL) | Juvéderm Voluma XC High G-Prime HA (2.0 mL) | Cash-Pay POS Credit Card ($1,600.00) | 14 | **`PASS`** | [📖 DLP-OAS-20 Walkthrough](PracticeForceOneDLP-OAS-20Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-20) |
| **`DLP-OAS-21`** | Lip Architecture, Philtral Columns & Cupid's Bow (Restylane Kysse) | Restylane Kysse Flexible Cohesive HA (1.0 mL) | Cash-Pay POS Debit Card ($700.00) | 14 | **`PASS`** | [📖 DLP-OAS-21 Walkthrough](PracticeForceOneDLP-OAS-21Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-21) |
| **`DLP-OAS-22`** | Nasolabial & Marionette Deep Dynamic Softening (Restylane Defyne) | Restylane Defyne Dynamic HA Gel (1.5 mL) | Cash-Pay POS Credit Card ($975.00) | 14 | **`PASS`** | [📖 DLP-OAS-22 Walkthrough](PracticeForceOneDLP-OAS-22Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-22) |
| **`DLP-OAS-23`** | Jawline Angle & Mentum Retraction Profile Harmonization | Juvéderm Volux XC Structural Filler (2.0 mL) | Cash-Pay POS Credit Card ($1,700.00) | 14 | **`PASS`** | [📖 DLP-OAS-23 Walkthrough](PracticeForceOneDLP-OAS-23Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-23) |
| **`DLP-OAS-24`** | Temple Hollowing & Lateral Orbital Volumization (Voluma XC) | Juvéderm Voluma XC (1.5 mL) | Cash-Pay POS Credit Card ($1,200.00) | 14 | **`PASS`** | [📖 DLP-OAS-24 Walkthrough](PracticeForceOneDLP-OAS-24Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-24) |

### Energy Devices, Advanced Peels & IV Therapy

| ID | Journey Name | Modality | Settlement | Steps | Result | Detailed Walkthrough |
| :--- | :--- | :--- | :--- | :---: | :---: | :--- |
| **`DLP-OAS-25`** | Lumecca IPL Photofacial for Diffuse Dyschromia & Rosacea | Lumecca IPL High-Peak Power Photofacial (515nm / 580nm) | Cash-Pay POS Credit Card ($450.00) | 14 | **`PASS`** | [📖 DLP-OAS-25 Walkthrough](PracticeForceOneDLP-OAS-25Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-25) |
| **`DLP-OAS-26`** | 1927nm Fractional Thulium Sub-Ablative Laser Resurfacing | 1927nm Fractional Thulium Sub-Ablative Laser Resurfacing | Cash-Pay POS Credit Card ($950.00) | 14 | **`PASS`** | [📖 DLP-OAS-26 Walkthrough](PracticeForceOneDLP-OAS-26Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-26) |
| **`DLP-OAS-27`** | Medical-Grade Modified Jessner + TCA 15% Layered Chemical Peel | Modified Jessner (14% Resorcinol/Salicylic/Lactic) + TCA 15% Layered Peel | Cash-Pay POS Debit Card ($375.00) | 14 | **`PASS`** | [📖 DLP-OAS-27 Walkthrough](PracticeForceOneDLP-OAS-27Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-27) |
| **`DLP-OAS-28`** | DiamondGlow 3-in-1 Dermal Infusion + TNS Advanced Serum | DiamondGlow Recessed Diamond-Tip Exfoliation + TNS Growth Factor Infusion | Cash-Pay POS Credit Card ($275.00) | 14 | **`PASS`** | [📖 DLP-OAS-28 Walkthrough](PracticeForceOneDLP-OAS-28Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-28) |
| **`DLP-OAS-29`** | High-Fluence Diode Laser Hair Removal (Full Legs & Axillae) | 810nm Diode Laser Hair Removal with Contact Sapphire Cooling | Cash-Pay POS Credit Card ($650.00) | 14 | **`PASS`** | [📖 DLP-OAS-29 Walkthrough](PracticeForceOneDLP-OAS-29Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-29) |
| **`DLP-OAS-30`** | Myers Cocktail IV Micronutrient Infusion + Glutathione Push | Myers Cocktail IV (500 mL Normal Saline + Vitamin C, B-Complex, Magnesium) + Glutathione 2000 mg | Cash-Pay POS Credit Card ($250.00) | 14 | **`PASS`** | [📖 DLP-OAS-30 Walkthrough](PracticeForceOneDLP-OAS-30Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-30) |

### Aesthetic Safety Gates, Refusals & Emergency Protocols

| ID | Journey Name | Modality | Settlement | Steps | Result | Detailed Walkthrough |
| :--- | :--- | :--- | :--- | :---: | :---: | :--- |
| **`DLP-OAS-31`** | Mandatory Consent Safety Blocker (CONSENT-BLOCKER-001) | Safety Gate Enforcement (CONSENT-BLOCKER-001) | Zero-Charge Clean Exit ($0.00) | 7 | **`PASS`** | [📖 DLP-OAS-31 Walkthrough](PracticeForceOneDLP-OAS-31Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-31) |
| **`DLP-OAS-32`** | Emergency Hyaluronidase Infiltration (1500 USP Units Hylenex) | Emergency Hyaluronidase Infiltration (Hylenex 1,500 USP Units) | Emergency Care Settlement & Waiver ($0.00) | 12 | **`PASS`** | [📖 DLP-OAS-32 Walkthrough](PracticeForceOneDLP-OAS-32Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-32) |
| **`DLP-OAS-33`** | CDIE Retreatment Interval Gate (<12 Weeks Neurotoxin Refusal) | CDIE Retreatment Interval Gate (AES-INTERVAL-VIOLATION) | Zero-Fee Reschedule ($0.00) | 7 | **`PASS`** | [📖 DLP-OAS-33 Walkthrough](PracticeForceOneDLP-OAS-33Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-33) |
| **`DLP-OAS-34`** | Active Herpes Simplex (Cold Sore) Perioral Injection Halt | Infectious Safety Gate Enforcement (AES-ACTIVE-HERPETIC-LESION) | Antiviral Prescription & Reschedule ($0.00) | 8 | **`PASS`** | [📖 DLP-OAS-34 Walkthrough](PracticeForceOneDLP-OAS-34Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-34) |
| **`DLP-OAS-35`** | Supervising Physician Good Faith Exam (GFE) Missing Gate & Clearance | Supervising Physician GFE Approval Protocol | Cash-Pay POS Credit Card ($850.00) | 11 | **`PASS`** | [📖 DLP-OAS-35 Walkthrough](PracticeForceOneDLP-OAS-35Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-35) |
| **`DLP-OAS-36`** | Pregnancy / Lactation Screening Gate (Absolute Contraindication Halt) | Absolute Contraindication Gate (AES-PREGNANCY-HALT) | Zero-Charge Clean Exit ($0.00) | 7 | **`PASS`** | [📖 DLP-OAS-36 Walkthrough](PracticeForceOneDLP-OAS-36Walkthrough) · [▶ Run](http://localhost:8080/ui/dlp-journeys.html?journey=DLP-OAS-36) |

---

## 4. Step-by-Step Anatomy of an Oasis MedSpa Journey

Each journey follows the strict 14-step clinical lifecycle standard:

```mermaid
flowchart TD
    A[1. Patient Portal Registration & History] --> B[2. Reception Triage & Chart Minting]
    B --> C[3. Calendar Booking & Room Reservation]
    C --> D[4. Physical Clinic Arrival]
    D --> E[5. MA Rooming & Vitals Intake]
    E --> F[6. Standardized Canfield Photography]
    F --> G[7. Portal Electronic Informed Consents]
    G --> H[8. Action Center CDIE Safety Gates]
    H --> I[9. Safety-Gated Treatment & Lot Deduction]
    I --> J[10. Structured SOAP Note & Aftercare]
    J --> K[11. Provider PIN Electronic Sign-Off]
    K --> L[12. Point-of-Sale POS Payment & Settlement]
    L --> M[13. Zero-Claim MedSpa Compliance Audit]
```

---

*Generated and verified for PracticeForceOne ReCenter Oasis LLC.*
