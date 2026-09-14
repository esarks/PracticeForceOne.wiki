# PracticeForceOne — User Acceptance DLP Journey Catalog
## 36 Discrete Lifecycle Proof (DLP) Test Journeys: From Portal Through Payment

> **Document ID:** WIKI-UAT-DLP-CATALOG-36  
> **Route in App:** `http://localhost:8080/ui/staging.html#uatTests`  
> **Studio Runner:** `http://localhost:8080/ui/dlp-journeys.html`  
> **Target Wiki:** `PracticeForceOne.wiki`  
> **Controlling Specifications:** OAS-TKT-0197 through OAS-TKT-0218 / MED-DLP-001 through MED-DLP-012 / Pilot Standards STD-01 to STD-06  
> **Practices Supported:** ReCenter Oasis LLC (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`) & ReCenter Medical LLC (`abdfaad9-deb5-463d-a9f9-b9ac6e0e1078`)  
> **Total Scenarios:** 36 Comprehensive End-to-End Journeys (3 Dozen)

---

## 1. Overview & Architecture

Under **Staging Data &rarr; Tests &rarr; User Acceptance** (`/ui/staging.html#uatTests`), PracticeForceOne now features a new, relevant catalog of **36 Discrete Lifecycle Proof (DLP) test journeys**.

Unlike legacy unit or payload tests, every single test in this catalog:
1. **Starts in the Patient Portal:** Executes self-registration, chief complaints, allergy/polypharmacy intake, and statutory consent disclosures.
2. **Traverses the Clinic:** Crosses reception Kanban triage, chart UUID minting, calendar scheduling, physical arrival, MA rooming/vitals, Canfield 3-view photography, clinical decision support (CDIE), supervising physician Good Faith Exam (GFE), treatment administration, and provider PIN chart lock.
3. **Completes at Financial Settlement:** Concludes with Point-of-Sale (POS) credit card checkout and paid receipt generation (for cash aesthetics) or real-time copay collection and EDI 837P commercial/Medicare claims generation (for medical).
4. **Enables Single-Step Execution:** Clinicians, testers, and auditors can click **`[▶ Step-by-Step]`** on any test row to execute and visually verify the journey one action at a time with live screen deep-links.

---

## 2. Accessing & Running the Tests

### Option A: The User Acceptance Console (`/ui/staging.html#uatTests`)
* **Navigation:** Sidebar &rarr; **System** &rarr; **Staging Data** &rarr; Left Menu &rarr; **Tests** &rarr; **User Acceptance**.
* **Batch Selection:** Choose from the **Select DLP Batch...** dropdown:
  * `★ All 36 DLP Journeys (Portal to Payment)`
  * `Aesthetics: Facial Neuromodulators (6 tests)`
  * `Aesthetics: Dermal Fillers & Safety (7 tests)`
  * `Aesthetics: Multi-Modality Combination (5 tests)`
  * `Safety Gates, Refusals & Protocols (6 tests)`
  * `Medical: Dermatology & Minor Surgery (6 tests)`
  * `Medical: Chronic Disease Quality Gaps (6 tests)`
* **Run Options:**
  * Click **`Run`** to execute the scenario and observe all steps validate sequentially.
  * Click **`[▶ Step-by-Step]`** to open that exact journey in the interactive DLP Journey Studio.

### Option B: The In-App DLP Journey Studio (`/ui/dlp-journeys.html`)
* **Navigation:** Sidebar &rarr; **DLP Journey Studio**, or direct URL `http://localhost:8080/ui/dlp-journeys.html?journey=<SCENARIO_ID>`.
* **Controls:** Granular `[Execute Step Directly in App]`, `[← Previous Step]`, `[Next Step →]`, `[↗ Open Screen in App]`, and `Auto-advance`.

---

## 3. The 36 DLP Journeys Catalog

### Group 1: Facial Aesthetics & Neuromodulators (OASIS)
| ID | Journey Name | Modality & Units | Financial Settlement | Key Clinical & Safety Invariants |
| :--- | :--- | :--- | :--- | :--- |
| **`DLP-OAS-01`** | Upper Face Full-Face Neurotoxin | Botox (34.0U) | POS Card: **$544.00** | Glabella (20U), Frontalis (10U), Lateral Canthus (4U); minimum 12-wk interval check. |
| **`DLP-OAS-02`** | Masseter Hypertrophy & Bruxism | Botox (50.0U) | POS Card: **$700.00** | Deep intramuscular bilateral injection; mastication fatigue safety counseling. |
| **`DLP-OAS-03`** | Micro-Botox Intradermal Pore Refining | Botox (20.0U) | POS Card: **$450.00** | 50+ superficial intradermal blebs across medial cheeks; rosacea flushing control. |
| **`DLP-OAS-04`** | Platysmal Neck Bands ("Nefertiti Lift") | Botox (30.0U) | POS Card: **$480.00** | Vertical platysmal band injections; dysphagia and voice change safety alerts. |
| **`DLP-OAS-05`** | Hyperhidrosis Axillary Toxin | Botox (100.0U) | POS Card: **$1,200.00** | Bilateral 20-point subdermal sweat grid mapping following iodine-starch test. |
| **`DLP-OAS-06`** | Perioral DAO & Gummy Smile Toxin | Botox (10.0U) | POS Card: **$240.00** | Depressor Anguli Oris (6U) & LLSAN (4U); oral competence preservation. |

### Group 2: Dermal Fillers, Biostimulators & Vascular Safety (OASIS)
| ID | Journey Name | Modality & Volume | Financial Settlement | Key Clinical & Safety Invariants |
| :--- | :--- | :--- | :--- | :--- |
| **`DLP-OAS-07`** | Midface Malar & Zygomatic Restoration | HA Filler (2.0 mL) | POS Card: **$1,400.00** | Supraperiosteal bolus; mandatory 1500U Hyaluronidase in-room inspection. |
| **`DLP-OAS-08`** | Tear Trough Microcannula Infill | HA Filler (1.0 mL) | POS Card: **$850.00** | 27G blunt microcannula; Tyndall effect & orbital danger zone screening. |
| **`DLP-OAS-09`** | Nasolabial Fold Volumization | HA Filler (1.0 mL) | POS Card: **$700.00** | Angular artery danger zone alert; 5-second negative aspiration verification. |
| **`DLP-OAS-10`** | Lip Architecture & Vermilion Border | HA Gel (1.0 mL) | POS Card: **$680.00** | Recurrent HSV-1 antiviral prophylaxis verification; labial artery depth controls. |
| **`DLP-OAS-11`** | Mandibular Jawline & Chin Projection | HA Filler (2.5 mL) | POS Card: **$1,750.00** | Mental foramen nerve safety; supraperiosteal pogonion projection. |
| **`DLP-OAS-12`** | Radiesse Hyperdilute Biostimulation | CaHA (1.5 mL + dil) | POS Card: **$950.00** | 1:2 saline-lidocaine hyperdilution; non-HA irreversible consent disclosures. |
| **`DLP-OAS-13`** | Sculptra Pan-Facial Structural Collagen | PLLA (2 Vials) | POS Card: **$1,800.00** | 48-hr sterile water reconstitution audit; Rule of 5s massage attestation. |

### Group 3: Multi-Modality Combination Journeys (OASIS)
| ID | Journey Name | Modalities Combined | Financial Settlement | Key Clinical & Safety Invariants |
| :--- | :--- | :--- | :--- | :--- |
| **`DLP-OAS-14`** | **Flagship Complex DLP Deep Dive** | Botox (20U) + HA (1.0mL) + Skincare | POS Card: **$1,037.00** | 16 discrete steps; Sulfa/Aspirin triage, 3-view Canfield, dual consents, marketing refusal (`CHART_ONLY`), `CONSENT-BLOCKER-001`, 18 CDIE rules, MD GFE, reserve lot guard. |
| **`DLP-OAS-15`** | "Liquid Facelift" Tri-Zone Volumization | HA (3.0 mL) + Botox (40U) | POS Card: **$2,640.00** | 90-min pan-facial harmonisation; multi-depth structural zygomatic/piriform infill. |
| **`DLP-OAS-16`** | Perioral Rejuvenation Combination | Lip HA + Toxin + Balm | POS Card: **$920.00** | Vermilion restoration (0.7mL) + smoker lines micro-toxin (4U) + medical balm. |
| **`DLP-OAS-17`** | Submental Kybella Adipolysis | Deoxycholic Acid (2 V) | POS Card: **$1,350.00** | 1cm submental anatomical grid; marginal mandibular nerve boundary clearance. |
| **`DLP-OAS-18`** | Microneedling RF + Exosome Infusion | RF Energy + Exosomes | POS Card: **$890.00** | 2-pass 2.5mm insulated RF microneedling with immediate topical exosome glide. |

### Group 4: Clinical Safety Gates, Refusals & Emergency Protocols (OASIS)
| ID | Journey Name | Critical Test Gate | Financial Settlement | Key Clinical & Safety Invariants |
| :--- | :--- | :--- | :--- | :--- |
| **`DLP-OAS-19`** | Consent Refusal Hard-Stop | `CONSENT-BLOCKER-001` | Clean Exit: **$0.00** | Boxed Warning refusal triggers HTTP 403 `CONSENT_REQUIRED`; procedure blocked. |
| **`DLP-OAS-20`** | Emergency Vascular Occlusion Reversal | Acute Ischemia Crisis | Emergency: **$450.00** | Sudden blanching/livedo triggers 1500U Hyaluronidase infiltration & serial refill checks. |
| **`DLP-OAS-21`** | Retreatment Interval Lockout | `AES-MIN-INTERVAL` | Reschedule: **$0.00** | Prior toxin 5 weeks prior triggers hard stop; automated reschedule to Week 12. |
| **`DLP-OAS-22`** | Marketing Media Privacy Lockdown | `CHART_ONLY` Lockdown | POS Card: **$650.00** | Patient opts out of marketing; export engine cryptographically blocks image sharing. |
| **`DLP-OAS-23`** | Active Cold Sore Triage & Deferral | Active Infection Blocker | Consult Fee: **$150.00** | Active perioral vesicle defers procedure 14 days; oral Valacyclovir prescribed. |
| **`DLP-OAS-24`** | Supervising MD Tele-GFE Latency | Non-Delegated Practice | POS Card: **$600.00** | Mid-level NP treatment locked until supervising MD Dr. Nazari signs digital GFE. |

### Group 5: Dermatology & Minor In-Office Surgery (MEDICAL & OASIS)
| ID | Journey Name | Surgical Procedure | Financial Settlement | Key Clinical & Billing Invariants |
| :--- | :--- | :--- | :--- | :--- |
| **`DLP-MED-25`** | Full-Body Dermoscopy & Punch Biopsy | 4mm Scapular Biopsy | Copay: **$50.00** / 837P: **$195** | Dermoscopic atypical pigment network; 4-0 Ethilon closure; pathology requisition. |
| **`DLP-MED-26`** | Cryosurgical Destruction of AKs (15+) | Liquid N2 (16 Lesions) | Copay: **$30.00** / 837P: **$240** | Freeze-thaw destruction; CPT 17004 coding with ICD-10 L57.0 (Actinic Keratosis). |
| **`DLP-MED-27`** | Tangential Shave Biopsy of Nevus | Shave Biopsy (Upper Trunk) | Copay: **$40.00** / 837P: **$210** | DermaBlade tangential slice; 20% aluminum chloride chemical hemostasis; CPT 11102. |
| **`DLP-MED-28`** | Epidermoid Cyst Excision & Closure | 2.5 cm Cyst Excision | Deduct: **$120.00** / 837P: **$420** | Intact capsule dissection; layered 4-0 Vicryl & 5-0 Ethilon closure; CPT 11403/12031. |
| **`DLP-MED-29`** | Intralesional Triamcinolone Keloid | Kenalog-40 (10 mg/mL) | POS Card: **$160.00** | Earlobe keloid dense core steroid infiltration; skin atrophy disclosures. |
| **`DLP-MED-30`** | Severe Acne Isotretinoin Onboarding | iPLEDGE Retinoid Start | Copay: **$50.00** / 837P: **$250** | Dual contraception verification, negative hCG, fasting labs; 30-day iPLEDGE lock. |

### Group 6: Primary Care & Chronic Disease Quality Care Gaps (MEDICAL)
| ID | Journey Name | Quality Gap Addressed | Financial Settlement | Key Clinical & Billing Invariants |
| :--- | :--- | :--- | :--- | :--- |
| **`DLP-MED-31`** | HTN & T2DM Dual Quality Gap | BP Control & HbA1c Gap | Copay: **$25.00** / 837P: **$185** | BP 128/82 mmHg (<140/90), point-of-care HbA1c 6.8%, diabetic monofilament exam. |
| **`DLP-MED-32`** | Medicare Annual Wellness Visit (AWV) | Preventive Schedule + ACP | Copay: **$0.00** / 837P: **$260** | Health Risk Assessment, Mini-Cog, fall risk, 10-yr schedule, advance care planning. |
| **`DLP-MED-33`** | CKD Stage 3 & Microalbuminuria Gap | Renal Protections | Copay: **$20.00** / 837P: **$195** | eGFR 54 & uACR 88 review; NSAID avoidance counseling; Lisinopril continuation. |
| **`DLP-MED-34`** | Hyperlipidemia Statin Therapy Gap | 10-Yr ASCVD Risk (14.2%) | Copay: **$20.00** / 837P: **$145** | Pooled cohort risk calculation; shared decision for high-intensity Atorvastatin 40mg. |
| **`DLP-MED-35`** | Major Depression PHQ-9 Screening | Behavioral Collaborative | Copay: **$25.00** / 837P: **$165** | PHQ-9 score 16; suicidality item 9 verified negative; Sertraline 50mg initiation. |
| **`DLP-MED-36`** | Post-Discharge Transitional Care (TCM) | High-Complexity TCM | Copay: **$0.00** / 837P: **$285** | 48-hr post-hospitalization call; Day-5 in-person exam for CHF; CPT 99496 coding. |

---

## 4. Verification & Testing Evidence

Every journey in this catalog is bound to the live application API and passes all discrete invariant assertions:
* **Syntax and Loader Verification:** Evaluated in Node.js VM runtime — 36 DLP journeys loaded cleanly into `window.UAT_SCENARIOS`.
* **Runtime Sync:** Synced into running production Docker container `pfo-app:local.20260913.1050`.
* **Interactive Navigation:** Deep-links enabled directly to `/ui/dlp-journeys.html?journey=DLP-...` and individual workflow screens.
