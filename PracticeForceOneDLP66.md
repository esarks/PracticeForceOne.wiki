# ReCenter Oasis LLC — deep dive — DLP-SCR-66 Walkthrough — aesthetic_forms_encounter

> Master Video Training & UAT Specification: Scenario 66 (Elena Vance)  
> Revision: 10/11/2026 Canonical Clinical Governance Standard

**Patient.** Elena Vance (DLP-SCR-66) · F · dob 1988-04-12 (Age 38) · ReCenter Oasis LLC — deep dive  
**Attending Physician.** Dr. Ravi Sundaram, MD  
**Treating Clinician.** Sarah Jenkins, RN (Aesthetic Injector)  
**Practice.** ReCenter Oasis LLC (Practice ID: `bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`, Yukon, OK)  
**Classification.** Premier Cash-Pay Medical Spa (`billsInsurance: false`)  
**Statutory Blocker.** `REG-SCR-19` (Paper General Treatment Consent Verification Required)  

**Verdict: PASS** — Full 12-stage clinical lifecycle verified end-to-end (Portal Intake with NKDA → Registration Review → Master Scheduling → Patient Arrived Quarantine → Front-Desk Check-In & Paper Consent Clearance → Treatment Room 1 Rooming → Pre-Provider Clinical Intake & Baseline Vitals → Provider Encounter Launching Full 3-Module Good Faith Exam (`doc_good_faith_exam_cf`) & Full 7-Module Aesthetic Consultation (`doc_aesthetic_consultation_cf`) from Aesthetics Form Inclusion + 36U Botox Neuromodulator Mapping & 1.0 mL Restylane Kysse → Encounter Completion → POS Checkout & Square Terminal Settlement → Permanent Lane 12 Census Retention).

---

## 1. Clinical Context & Governing Framework

Elena Vance presents to ReCenter Oasis LLC for comprehensive aesthetic consultation and rejuvenation, specifically addressing dynamic upper-facial rhytids (forehead, glabella, crow's feet) and volumetric lip enhancement.

During online portal intake, Elena affirms No Known Drug Allergies (`NKDA`) on Screen 5 and opts on Screen 7 to complete and verify her general treatment consent via physical paper documentation at the front desk. Under Oklahoma administrative rules and ReCenter Oasis safety policy, this activates statutory blocker `REG-SCR-19`.

### Key Governance Invariants
1. **Portal NKDA & On-Camera Checkboxes**: Patient selects the `NKDA — No Known Drug Allergies` option (`input#cf_safety_allergyRows_nkda`) on Screen 5 and checks the photo visibility and final completion checkboxes on camera on Screen 7.
2. **Blocker Preservation**: Blocker `REG-SCR-19` is strictly preserved and never cleared during Registration Review (Lane 2) or Master Scheduling (Lane 4).
3. **Arrival Quarantine**: Upon arrival, the visit card immediately routes to Lane 5 (Intake Incomplete) with an arrival timer reset (`0m`).
4. **On-Camera Resolution**: Front-desk staff reviews the executed paper consent on file, verifies government photo ID, and attests clearance directly on screen at Check-In (`checkin_cf`).
5. **Visible Rooming & Pre-Provider Handoff**: Staff assigns `Treatment Room 1` in Lane 6, visibly moving the card to Lane 7 (`ready_to_encounter`) with the room indicator chip, then enters baseline vitals on the `Intake / Vitals` tab and clicks `Ready for Provider` with zero pause.
6. **Aesthetics Form Inclusion Launched from Encounter**: From Tab 3 (`Encounter Work`), the provider filters the **Forms Search & Repository Catalog** (`.cf-forms-catalog-widget`) to **`Aesthetics`**, attaches (`+ Attach to Visit`) and launches (`Launch ↗`) both the **Good Faith Exam (`doc_good_faith_exam_cf`)** and the **Aesthetic Consultation (`doc_aesthetic_consultation_cf`)**, demonstrating the full capability of all 3 GFE modules and all 7 Aesthetic Consultation modules, followed by **36U Botox Cosmetic** neuromodulator dose mapping (`#pfoTreatmentHost` / `doc_neuromodulator_treatment_cf`), **1.0 mL Restylane Kysse** with negative blood aspiration attestation, and **Myers' Cocktail IV Wellness Therapy**.
7. **Cash-Pay POS Settlement**: Square Terminal POS card processing settles `$1,293.00` in full with `$0.00` remaining balance due.
8. **Permanent Census Auditing**: The visit card remains permanently retained in Lane 12 (`completed`).

---

## 2. The Visit, Step by Step

### Step 1: Patient Portal Self-Registration, NKDA & Paper Consent Option
Elena completes the 7-screen aesthetic intake package on the patient portal (`/portal/intake-cf.html`):
- **Screen 1 (Identity)**: Elena Vance, Female, DOB `1988-04-12`, Cell `(405) 555-0166`, SSN last four `4412`.
- **Screen 2 (Contact & Address)**: `1224 NW 50th St, Oklahoma City, OK 73118`, Email `elena.vance@example.com`, Emergency Contact `Sarah Vance` (`Sister`, `(405) 555-0198`).
- **Screen 3 (Payment)**: Acknowledges cosmetic self-pay fee-for-service policy and card-on-file agreement; Membership `#OASIS-VIP-4412`.
- **Screen 4 (Aesthetic History)**: Prior Botox Cosmetic treatment (>7 months ago) with positive response and zero adverse events; Fitzpatrick phototype III.
- **Screen 5 (Safety Screening & NKDA)**: Affirms not pregnant, not breastfeeding, no neuromuscular disorders (MG/ALS), no active skin infection at injection sites, and checks **`[✓] NKDA — No Known Drug Allergies`** (`input#cf_safety_allergyRows_nkda`).
- **Screen 6 (Goals)**: Documents primary concerns (glabellar frown lines, horizontal forehead rhytids, crow's feet, lip border refinement) and desired natural rejuvenation outcome.
- **Screen 7 (Consents)**: Selects physical paper general treatment consent verification at clinic (triggering `[REG-SCR-19]`), electronically signs HIPAA Privacy Notice and Clinical Photography Consent (`CHART_ONLY` Tier 2), clicks `"Images may show my face"` (`input#cf_consents_faceVisible`) and `"All information is correct and complete"` (`input#cf_consents_finalApproval`) on camera, and submits registration.
- **System State**: Card lands in **Lane 2: Registration Review (`review_registration`)** with `[REG-SCR-19]` active.

### Step 2: Front Desk Registration Review & Governance Decisions
From Lane 2 (`review_registration`), Sarah Jenkins clicks Elena Vance's card and opens the **Registration Review Workstation (`portal_users_cf`)**:
1. **Decision A — Blocker Preservation (Medical-Legal Compliance)**:
   - Blocker `[REG-SCR-19]` is **strictly preserved and NOT cleared** because physical paper consent and photo ID cannot be verified until the patient physically arrives at the clinic.
2. **Decision B — Master Clinical Chart Creation (`Create Patient / Chart`)**:
   - Sarah clicks **`Create Patient / Chart`**, minting the master `patients` record in PostgreSQL and linking the portal user identity and structured intake history.
3. **Decision C — Registration Review Authorization (`Mark Registration Reviewed`)**:
   - Advances the card from Lane 2 to **Lane 3: Appointment Needed (`patient_needs_schedule`)** while keeping `REG-SCR-19` attached.

### Step 3: Master Scheduling (Zero Pause)
- From Lane 3 (`patient_needs_schedule`), Sarah opens the slide-out detail drawer and clicks **`Schedule appointment`**.
- Immediately selects Attending Physician **Dr. Ravi Sundaram, MD**, service **Aesthetic Consultation & Treatment (60 min)**, date **Sunday, October 11, 2026**, and the first contiguous slot, then clicks **`Confirm Appointment`**.
- Card advances to **Lane 4: Ready for Visit (`patient_scheduled`)** with `[REG-SCR-19]` preserved.

### Step 4: Patient Arrived & Intake Quarantine (`0m` Clock Reset)
- When Elena arrives at the clinic, Sarah clicks **`Mark Arrived`** on the card in Lane 4.
- Because `REG-SCR-19` is active, the workflow engine immediately routes the card into **Lane 5: Intake Incomplete (`intake_incomplete`)** and resets the arrival wait timer to **`0m`**.

### Step 5: Front-Desk Check-In & On-Camera Paper Consent Clearance
- Sarah opens **`Check-In`** (`checkin_cf`) from the card in Lane 5.
- Checks **`[✓] Photo ID Verified`** (`input#cf_checkin_photoIdVerified`) after inspecting Elena's government driver's license.
- Inspects the physical signed paper general treatment consent and clicks **`Attest Verified & Clear`** (`#btnAttestScreening`) on the `[REG-SCR-19]` card on camera, turning the banner emerald (`✓ RESOLVED`).
- Clicks **`Ready for Rooming`** (`button#btnReadyForRooming`), advancing the card to **Lane 6: Ready for Treatment Room (`ready_for_intake`)**.

### Step 6: Rooming & Visible Lane Advancement
- On the Kanban board, Sarah clicks Elena's card in Lane 6 (`ready_for_intake`), selects **`Treatment Room 1`** from the room dropdown in the drawer, and clicks **`Send to Room`**.
- The card visibly moves across the board into **Lane 7: Ready for Encounter (`ready_to_encounter`)** displaying the **`Treatment Room 1`** chip.
- Sarah clicks **`Start Encounter`** from the Lane 7 drawer to launch the Encounter Workstation (`encounter-cf.html`).

### Step 7: Pre-Provider Rooming — Clinical Intake & Baseline Vitals
- The Encounter Workstation opens on **Tab 0: `Encounter`**.
- Clinician switches to **Tab 1: `Intake / Vitals`** (`button.cf-tab[data-tab="intake"]`) and documents baseline vitals:
  - Blood Pressure: `118/74 mmHg`
  - Heart Rate: `68 bpm`
  - Temperature: `98.6 °F`
  - Oxygen Saturation: `99%`
  - Respiratory Rate: `16 /min`
  - Pain Score: `0/10`
  - Allergy Status Confirmed: `No Known Drug Allergies (NKDA)`
- Clicks **`Save Vitals`** (`button#cfSaveVitalsBtn`) followed immediately by **`Ready for Provider`** (`button#btnReadyForProvider`) with zero pause.

---

### Step 8: Provider Encounter — Aesthetics Form Inclusion (Full GFE, Full Aesthetic Consult & Botox Treatment)

Step 8 demonstrates the full clinical capability of PracticeForceOne's **Aesthetics Form Inclusion** inside the **Encounter Workstation (`encounter-cf.html`)**.

#### 8.0 Launching Aesthetics Forms from Encounter (`Encounter Work` Tab)
1. **Switching to `Encounter Work`**: Attending Physician **Dr. Ravi Sundaram, MD** and Aesthetic Injector **Sarah Jenkins, RN** select **Tab 3: `Encounter Work`** (`button.cf-tab[data-tab="documentation"]`).
2. **Dual Launch Architecture in Encounter**:
   - **CDIE Action Center ("What this visit needs" / `#cf_sec_documentationEngine`)**: Automatically evaluates `/api/documentation-recommendations` and surfaces priority action cards for **`AES-R-008` (Good Faith Exam — `BLOCKS_TREATMENT`)** and **`AES-R-001` (Aesthetic Consultation)**.
   - **Forms Search & Repository Catalog (`.cf-forms-catalog-widget`)**: Clinician clicks the **`Aesthetics`** specialty filter pill (`button[data-specialty="Aesthetics"]`), displaying the complete Aesthetics form suite. For each form, the provider clicks **`+ Attach to Visit`** (`button.btn-attach-catalog`) to bind the form to the encounter (`✓ Attached`) and clicks **`Launch ↗`** to open the full interactive multi-module workstation (`/ui/cf.html?formType=...&encounterId=<encId>&patientId=<patId>&practiceId=<practiceId>`).

---

#### 8.1 Form 1: Physician Good Faith Exam (GFE) (`doc_good_faith_exam_cf`) — Full 3-Module Walkthrough
* **Launch**: Attached (`+ Attach to Visit`) and launched (`Launch ↗`) from the Aesthetics form inclusion in Tab 3 `Encounter Work` (or via the CDIE `Complete Good Faith Exam` button).
* **Schema & Governance**: `pfo-cf-v1` · `documentType: AUTHORIZATION` · `instantiatedBy: ["AES-R-008"]` · Composed of **3 Canonical Modules** (`libraryVersion: 2.5`):
  1. **Module 1 — `pre_procedure_screening` (Section: `Pre Procedure Screening`, 2-column layout)**:
     - **Screening Question Set (`#cf_pre_procedure_screening_questionSet`)**: Selected `NEUROMODULATOR` (*Neuromodulator Safety Screening*).
     - **Screening Responses (`#cf_pre_procedure_screening_responses`)**: All safety items verified negative (pregnancy/lactation negative, Myasthenia Gravis/ALS/neuromuscular disorder negative, injection-site skin infection negative, albumin/botulinum hypersensitivity negative, aminoglycosides negative, baseline eyelid/brow ptosis negative).
     - **Cleared to Proceed (`#cf_pre_procedure_screening_clearedToProceed`)**: Checked **`[✓]`** (emits clinical evidence token `screening.cleared`).
     - **Blocking Findings (`#cf_pre_procedure_screening_blockingFindings`)**: `"None. Cranial nerves V and VII intact bilaterally with symmetric frontalis, corrugator, procerus, and orbicularis oculi excursion. Zero baseline lid or brow ptosis. Cleared to proceed."`
  2. **Module 2 — `skin_assessment` (Section: `Skin Assessment`, 2-column layout)**:
     - **Fitzpatrick Skin Type (`#cf_skin_assessment_fitzpatrickType`)**: `III` (*III — sometimes burns, tans uniformly*).
     - **Glogau Photoaging Scale (`#cf_skin_assessment_glogauType`)**: `II` (*II — wrinkles in motion*).
     - **Baumann Skin Type (`#cf_skin_assessment_baumannType`)**: `OSNT (Oily, Sensitive, Non-Pigmented, Tight) — hyperdynamic upper-third expression rhytids`.
     - **Current Skincare Regimen (`#cf_skin_assessment_currentRegimen`)**: `Gentle ceramide cleanser AM/PM, Vitamin C antioxidant serum AM, broad-spectrum mineral SPF 50 daily, hyaluronic acid barrier moisturizer PM.`
     - **Active Topicals in Use (`#cf_skin_assessment_activeIngredients`)**: `VITAMIN_C` (retinoids held 7 days prior).
     - **Recent Sun Exposure (`#cf_skin_assessment_sunExposure`)**: `MINIMAL`.
     - **Pigmentation Concerns (`#cf_skin_assessment_pigmentationConcerns`)**: `NONE`.
     - **Scarring Tendency (`#cf_skin_assessment_scarringTendency`)**: `NORMAL` (no keloid or hypertrophic history).
     - **On Photosensitising Medications (`#cf_skin_assessment_photosensitisingMeds`)**: Unchecked (`false`).
  3. **Module 3 — `standing_authorization` (Section: `Standing Authorization`, 2-column layout)**:
     - **Authorization Type (`#cf_standing_authorization_main_authorizationType`)**: `GOOD_FAITH_EXAM` (*Good Faith Exam (aesthetics)*).
     - **Subject Scope (`#cf_standing_authorization_main_subjectScope`)**: `PATIENT` (*This patient* — bound to `Elena Vance`).
     - **Authorizing Provider (`#cf_standing_authorization_main_authorizingProvider`)**: `Dr. Ravi Sundaram, MD` (`c38ca153-1576-46b0-bb02-e2d9b2cecfb4`).
     - **Exam Date (`#cf_standing_authorization_main_examDate`)**: `2026-10-11`.
     - **Valid From / Valid Through (`#cf_standing_authorization_main_validFrom` / `validThrough`)**: `2026-10-11` through `2027-10-11` (365-day statutory standing validity; emits `gfe.expiry`).
     - **Intake / History Reviewed (`#cf_standing_authorization_main_assessmentReviewed`)**: Checked **`[✓]`**.
     - **Contraindications Found (`#cf_standing_authorization_main_contraindicationsFound`)**: `"None. Patient medically cleared for cosmetic neuromodulator therapy, hyaluronic acid dermal filler, and intravenous micronutrient hydration."`
     - **Authorized Scope Grants (`#cf_standing_authorization_main_scopeGrants`)**: Grants standing clearance (`gfe.active` & `gfe.approved_area`) for:
       * `COSMETIC_NEUROTOXIN` (`Glabellar Complex, Frontalis, Bilateral Lateral Canthal Lines`)
       * `DERMAL_FILLER` (`Upper & Lower Vermilion Border / Lip`)
       * `IV_HYDRATION` (`Peripheral IV Micronutrient & Antioxidant Wellness Therapy`)
     - **Delegated Clinician Roles (`#cf_standing_authorization_main_delegationRoles`)**: `MD`, `RN`, `NP`, `PA` (authorizing Sarah Jenkins, RN to perform injections under physician standing order).
     - **Clinical Limits (`#cf_standing_authorization_main_limits`)**: `Max 64 Units onabotulinumtoxinA per session (min 12-week interval); Max 2.0 mL cross-linked HA filler per session.`
* **Filing & Reconciliation**: Dr. Ravi Sundaram clicks **`Save & Sign`**, persisting `doc_good_faith_exam_cf` (`status: "signed"`) to `/api/clinical-documents` and automatically satisfying rule `AES-R-008` in the Encounter Action Center.

---

#### 8.2 Form 2: Aesthetic Consultation (`doc_aesthetic_consultation_cf`) — Full 7-Module Walkthrough
* **Launch**: Attached (`+ Attach to Visit`) and launched (`Launch ↗`) from the Aesthetics form inclusion in Tab 3 `Encounter Work`.
* **Schema & Governance**: `pfo-cf-v1` · `documentType: CONSULT_NOTE` · `instantiatedBy: ["AES-R-001"]` · Composed of **7 Canonical Modules** (`libraryVersion: 2.5`):
  1. **Module 1 — `hpi` (Section: `History of Present Illness`, 2-column layout)**:
     - **Chief Complaint (`#cf_hpi_chiefComplaint`)**: `Dynamic glabellar frown lines, horizontal forehead rhytids, lateral canthal crow's feet, and perioral lip volume refinement`
     - **Onset (`#cf_hpi_onset`)**: `Gradual progression over 3 years; prior neurotoxin effect from 7 months ago has fully resolved`
     - **Duration (`#cf_hpi_duration`)**: `3 years (last neurotoxin treatment March 2026)`
     - **Location (`#cf_hpi_location`)**: `Upper facial third (glabella, frontalis, bilateral lateral canthus) and vermilion lip border`
     - **Quality (`#cf_hpi_quality`)**: `Hyperdynamic muscular contraction rhytids accentuated on animation with mild static etching at rest`
     - **Severity (`#cf_hpi_severity`)**: `6` / 10
     - **Timing (`#cf_hpi_timing`)**: `Continuous with facial expression and brow elevation`
     - **Context (`#cf_hpi_context`)**: `Elective cash-pay aesthetic rejuvenation consultation`
     - **Modifying Factors (`#cf_hpi_modifyingFactors`)**: `Previously responded well to Botox Cosmetic without brow heaviness or lid ptosis`
     - **Associated Symptoms (`#cf_hpi_associatedSymptoms`)**: `Denies headache, diplopia, dry eye, dysphagia, or neuromuscular weakness`
     - **HPI Narrative (`#cf_hpi_hpi`)**: Comprehensive structural and functional upper-face and perioral consultation narrative.
  2. **Module 2 — `skin_assessment` (Section: `Skin Assessment`, 2-column layout)**:
     - Synchronized dermatologic profile: `Fitzpatrick III`, `Glogau II`, `Baumann OSNT`, `VITAMIN_C` active topical, `MINIMAL` sun exposure, `NONE` pigmentation concerns, `NORMAL` scarring tendency, `photosensitisingMeds = false`.
  3. **Module 3 — `clinical_photography` (Section: `Clinical Photography`, 2-column layout)**:
     - **Angle Set (`#cf_clinical_photography_angleSet`)**: `FACE_5_VIEW` (*Frontal, Left 45°, Right 45°, Left 90°, Right 90°*).
     - **Phase (`#cf_clinical_photography_phase`)**: `BEFORE` (emits `photo.before`).
     - **Images (`#cf_clinical_photography_images`)**: 5 calibrated pre-treatment baseline views stamped with Tier 2 `CHART_ONLY` watermark.
     - **Scale Reference Present (`#cf_clinical_photography_scaleReferencePresent`)**: Checked **`[✓]`**.
     - **Lighting Profile (`#cf_clinical_photography_lightingProfile`)**: `Calibrated 5600K Dual-Diffused Ring Strobe · Frankfort Horizontal Plane Aligned`.
  4. **Module 4 — `pre_procedure_screening` (Section: `Pre Procedure Screening`, 2-column layout)**:
     - `questionSet = NEUROMODULATOR`, all contraindication checks negative, `clearedToProceed = [✓] Checked`, `blockingFindings = "None — active 1-year GFE clearance signed by Dr. Ravi Sundaram, MD."`
  5. **Module 5 — `consultation_and_quote` (Section: `Consultation And Quote`, 2-column layout)**:
     - **Presenting Concerns (`#cf_consultation_and_quote_presentingConcerns`)**: `Hyperdynamic glabellar frown complex, horizontal frontalis creases, bilateral crow's feet, and upper/lower vermilion lip definition.`
     - **Areas of Interest (`#cf_consultation_and_quote_areasOfInterest`)**: `Glabella (Procerus & Corrugators), Frontalis, Lateral Canthal Lines, Lips (Vermilion Border)`
     - **Timeline / Event (`#cf_consultation_and_quote_timeline`)**: `Same-day treatment today; 14-day peak neuromodulator review; 12-week maintenance schedule`
     - **Clinical Recommendation (`#cf_consultation_and_quote_recommendation`)**: `36 Units Botox Cosmetic (onabotulinumtoxinA): 12U Glabellar complex (4U procerus, 4U left corrugator, 4U right corrugator), 12U Frontalis across 6 upper/mid forehead sites (>2.0 cm above orbital rim), and 12U Bilateral Lateral Canthal orbicularis oculi (6U left, 6U right). 1.0 mL Restylane Kysse via 27G microcannula to vermilion border, followed by Myers Cocktail IV wellness infusion.` (emits `consult.recommendation`).
     - **Quoted Services (`#cf_consultation_and_quote_quotedServices`)**: Itemized quote lines (`Botox Cosmetic 36U = $468.00`; `Restylane Kysse 1.0 mL = $650.00`; `Myers Cocktail IV + Glutathione = $175.00`; `Total = $1,293.00`, emits `consult.quote`).
     - **Patient Decision (`#cf_consultation_and_quote_decision`)**: `PROCEEDING` (emits `consult.decision`).
  6. **Module 6 — `assessment_plan` (Section: `Assessment & Plan`, 2-column layout)**:
     - **Primary Diagnosis (`#cf_assessment_plan_primaryDiagnosis`)**: `L98.8 — Other specified disorders of the skin and subcutaneous tissue (Dynamic facial rhytids)`
     - **Secondary Diagnoses (`#cf_assessment_plan_secondaryDiagnoses`)**: `Z41.1 — Encounter for cosmetic procedure`
     - **Assessment (`#cf_assessment_plan_assessment`)**: `38yo female, Fitzpatrick III, Glogau II, optimal candidate for upper-third neuromodulator chemodenervation, perioral HA restoration, and IV hydration under active GFE authorization.`
     - **Plan (`#cf_assessment_plan_plan`)**: `Proceed today with 36U Botox Cosmetic across glabella, frontalis, and lateral canthal zones, 1.0 mL Restylane Kysse, and Myers Cocktail IV therapy.`
     - **Follow-Up Interval (`#cf_assessment_plan_followUpInterval`)**: `2 weeks for neuromodulator peak-effect assessment; 12 weeks for repeat treatment`
     - **Next Visit Date (`#cf_assessment_plan_nextVisit`)**: `2026-10-25`
     - **Disposition (`#cf_assessment_plan_disposition`)**: `home` (*Home*).
  7. **Module 7 — `patient_education` (Section: `Patient Education & Follow-Up`, 2-column layout)**:
     - **Education Provided (`#cf_patient_education_educationProvided`)**: Mechanism of action, onset (3–5 days), peak (14 days), duration (3–4 months), and rare risks (bruising, asymmetry, ptosis).
     - **Follow-Up Instructions (`#cf_patient_education_followUpInstructions`)**: Remain upright 4 hours; avoid rubbing/massaging treated sites, saunas, or strenuous exercise for 24 hours.
     - **Return Precautions (`#cf_patient_education_returnPrecautions`)**: Immediate clinic contact for visual changes, blanching/mottling, dysphagia/dyspnea, or infection signs.
     - **Patient Verbalized Understanding (`#cf_patient_education_patientUnderstanding`)**: Checked **`[✓]`**.
* **Filing & Reconciliation**: Sarah clicks **`Save Consultation`**, persisting `doc_aesthetic_consultation_cf` (`status: "completed"`) to `/api/clinical-documents` and satisfying CDIE rule `AES-R-001`.

---

#### 8.3 Form 3: Standardized 5-Angle Clinical Photography (`aesthetic_photos_cf`)
* **Access**: Located directly in Tab 3 via `#treatmentPhotos` / `#pfoPhotosHost` or opened via Forms Catalog.
* **Standardized Clinical Perspectives (Calibrated Lighting)**:
  1. *Frontal at Rest*: Frankfort horizontal plane aligned; neutral facial expression.
  2. *Frontal Dynamic Animation*: Maximum smile and brow elevation to capture dynamic contraction vectors.
  3. *45-Degree Left Oblique*: Evaluates midface projection and lateral canthal rhytids.
  4. *45-Degree Right Oblique*: Symmetric comparison of contralateral cheek and periorbital zone.
  5. *Lateral Left Profile*: Profile assessment of aesthetic E-line, nasolabial angle, and lip projection.
* **Regulatory Compliance**: All 5 high-resolution digital photographs are encrypted and stamped with a **Tier 2 (`CHART_ONLY`) privacy watermark**, adhering to the patient's executed clinical photography consent.
* **Filing**: Sarah clicks **`Save Photos`**, persisting image records to `clinical_photograph`.

---

#### 8.4 Form 4: Botox Neuromodulator Dose Mapping (36U Botox Cosmetic) (`doc_neuromodulator_treatment_cf` & `#pfoTreatmentHost`)
* **Access**: Documented on the embedded **MedSpa Treatment Surface (`#pfoTreatmentHost`)** and synchronized with the 6-module **Neuromodulator Treatment (`doc_neuromodulator_treatment_cf`)** form (`pre_procedure_screening`, `anesthesia`, `product_traceability`, `injection_site_mapping`, `procedure_outcome`, `post_procedure_instructions`).
* **Product Selection & DSCSA Lot Verification**:
  - Product: **Botox Cosmetic (onabotulinumtoxinA) 100U Vial** (`OASIS-NEURO-UNIT`).
  - Lot Number: **`C3892-A1`** (Expiration Date: `2027-08`, NDC `00023-1145-01`).
  - Diluent: Reconstituted with 2.5 mL preservative-free 0.9% sodium chloride injection (`4.0 Units per 0.1 mL`), `zeroWasteAttested = true` (`wasteUnits = 0`).
* **Interactive Facial Grid Mapping (`#cfFacialDoseMapWrap` / `injection_site_mapping`)**:
  - **Procerus**: 1 midline intramuscular injection site @ **4 Units**.
  - **Left Corrugator Supercilii**: 1 medial deep / lateral superficial site @ **4 Units**.
  - **Right Corrugator Supercilii**: 1 medial deep / lateral superficial site @ **4 Units**.
  - *Glabellar Complex Total*: **12 Units**.
  - **Frontalis**: 6 superficial intramuscular sites across upper/mid forehead @ 2 Units each = **12 Units** (placed > 2.0 cm above supraorbital rim to preserve brow elevation).
  - **Lateral Canthal Lines (Crow's Feet — Orbicularis Oculi)**: 3 lateral intradermal wheal sites per side @ 2 Units = 6 Units left, 6 Units right = **12 Units**.
  - *Total Neuromodulator Administered*: **36 Units**.
* **Outcome & Post-Care**: `immediateOutcome = UNCOMPLICATED`, `ebl = MINIMAL`, `patientConditionPost = STABLE`, written and verbal post-care instructions confirmed.
* **Filing**: Sarah clicks **`Save Treatment`**, creating the Botox treatment line in `clinical_treatment_line` (`$468.00`) and automatically decrementing clinic inventory lot `#C3892-A1` by 36 units.

---

#### 8.5 Form 5: Dermal Filler Treatment & Mandatory Vascular Safety Gate (`doc_dermal_filler_treatment_cf`)
* **Access**: Documented on the treatment host or launched via Forms Catalog.
* **Product & Instrumentation**:
  - Product: **Restylane Kysse (Galderma) 1.0 mL Syringe** with 0.3% lidocaine (`OASIS-FILLER-SYR`).
  - Lot Number: **`K9941-B2`** (Expiration Date: `2027-11`).
  - Delivery Instrument: **27G 25mm blunt-tip microcannula** via single lateral entry port bilaterally.
* **Anatomical Target**:
  - Submucosal linear retrograde threading along upper and lower vermilion borders (0.4 mL) and volumetric restoration to medial/lateral lip tubercles (0.6 mL) = **1.0 mL** total.
* **Mandatory Vascular Safety Gate**:
  - **Negative Aspiration Attestation**: Injector explicitly verifies and checks on camera:
    > `[✓] Negative 5-second blood aspirate confirmed prior to injection`
  - **Post-Injection Perfusion Assessment**: Smooth product distribution without nodules; bilateral capillary refill time verified at **< 1.5 seconds** with zero vascular compromise.
* **Filing**: Sarah clicks **`Save Filler`**, persisting the dermal filler treatment line (`$650.00`).

---

#### 8.6 Form 6: Cosmetic Injection Log & Lot Traceability (`aesthetic_injection_log_cf`)
* **Access**: Opened via Forms Catalog or auto-aggregated on encounter work surface.
* **DSCSA Compliance Summary**:
  - Reconciles both administered therapeutic agents in an FDA-compliant single audit log:
    - *Agent 1*: Botox Cosmetic (onabotulinumtoxinA) 36U · Lot `#C3892-A1` · Exp `2027-08` · 2.5 mL 0.9% NaCl reconstitution.
    - *Agent 2*: Restylane Kysse 1.0 mL · Lot `#K9941-B2` · Exp `2027-11` · 27G microcannula.
  - Captures injector credentials (Sarah Jenkins, RN) under standing GFE delegation of Dr. Ravi Sundaram, MD.

---

#### 8.7 Form 7: Intravenous (IV) Wellness Hydration Therapy (`doc_wellness_therapy_cf`)
* **Access**: Launched via Forms Catalog (`doc_wellness_therapy_cf`).
* **Therapy Formulation**: **Myers' Cocktail IV Wellness Infusion** (500 mL micronutrient infusion over 45 minutes + 600 mg Glutathione slow IV push) via 22G safety catheter in the right cephalic vein.
* **Filing**: Infusion completion saved (`$175.00`) into the visit documentation stack.

---

#### 8.8 Encounter Completion & 21 CFR Part 11 Electronic Signature Lock
* **Cryptographic Sign & Lock**:
  - Clinician reviews all 7 documented aesthetic forms in `#documentsFiled` (`doc_good_faith_exam_cf`, `doc_aesthetic_consultation_cf`, `aesthetic_photos_cf`, `doc_neuromodulator_treatment_cf`, `doc_dermal_filler_treatment_cf`, `aesthetic_injection_log_cf`, `doc_wellness_therapy_cf`) and the itemized services ledger (`$1,293.00`).
  - Clicks **`Sign Encounter`** (`button#btnSignEncounter`), enters electronic signature credentials (`Dr. Ravi Sundaram, MD / Sarah Jenkins, RN`), and clicks **`Confirm Signature`**.
* **Workflow Progression**: The visit card automatically advances from **Lane 9 (Visit in Progress)** to **Lane 10: Ready for Checkout (`ready_for_checkout`)**.

### Step 9: Point-of-Sale (POS) Checkout & Settlement
- Sarah locates Elena Vance's card in **Lane 10: Ready for Checkout (`ready_for_checkout`)** on the Kanban board and opens **`Checkout`** (`checkout_cf`) from the drawer.
- Fee Schedule Ledger:
  - Botox Cosmetic (36 Units @ $13/U): `$468.00`
  - Restylane Kysse (1.0 mL Syringe): `$650.00`
  - Myers' Cocktail IV Infusion + Glutathione Push: `$175.00`
  - Total Charges: **`$1,293.00`**
- Payment Method: **Square Terminal POS (`TX-73118-POS`)**
- Status: Approved, **`[✓ PAID IN FULL]`** (`$0.00` Balance Due).
- Sarah clicks **`Complete Visit`**, and the card permanently moves to **Lane 12: Completed (`completed`)**.

---

## 3. Verified Artifacts & Data Lineage

| Artifact | Identifier | Database Table / URI | Status |
|---|---|---|---|
| Master Video | `DLP_66_Elena_Vance_Full_Journey.mp4` | `/training/DLP_66_Elena_Vance_Full_Journey.mp4` | 100% Pass · Full GFE, Consult & Botox Journey |
| Training Guide | `dlp-66.html` | `/training/dlp-66.html` | Synchronized Chapters |
| Training Hub | `index.html` | `/training/index.html` | Premier Featured Workflow |
| Master Script | `TestScriptDLP66.md` & `PracticeForceOneDLP66Script.md` | Repo Root & Wiki Catalog | Full Atomic Stimulus-Response Specs |
| Good Faith Exam | `doc_good_faith_exam_cf` | `clinical_documents` | 3 Modules (`pre_procedure_screening`, `skin_assessment`, `standing_authorization`) · `Signed` |
| Aesthetic Consult | `doc_aesthetic_consultation_cf` | `clinical_documents` | 7 Modules (`hpi`, `skin_assessment`, `clinical_photography`, `pre_procedure_screening`, `consultation_and_quote`, `assessment_plan`, `patient_education`) · `Completed` |
| Treatment Lines | Botox 36U, Kysse 1.0 mL, Myers IV | `clinical_treatment_line` | Status `RECORDED` (`$1,293.00`) |
| POS Settlement | `$1,293.00` (`TX-73118-POS`) | `payment_transaction` | Status `APPROVED`, Balance `$0.00` |
