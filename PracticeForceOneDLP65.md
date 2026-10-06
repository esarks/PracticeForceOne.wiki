# PracticeForceOne DLP Screening Scenarios Specification: 65 Verified MedSpa Journeys

> **Authority**: PracticeForceOne Medical Governance, AgentDLP & AgentCF  
> **Canonical Suite**: `DLPScreening` (`DLP-SCR-01` through `DLP-SCR-65`)  
> **Target Practice**: **ReCenter Oasis LLC** (Practice ID: `bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)  
> **Facility Classification**: **Premier Medical Spa & Wellness Practice (Cash-Pay MedSpa · `billsInsurance: false`)**  
> **Audit Status**: Certified 100% PASS across Local Development, Integration (Pre-Prod Gate), and Cloud Production  

---

## Executive Summary & MedSpa Governance Model

The **PracticeForceOne DLP Screening Engine** governs patient onboarding and intake exclusively for **ReCenter Oasis LLC**, a dedicated **Medical Spa (MedSpa)** providing advanced aesthetic medicine, facial rejuvenation, cosmetic injectables, laser/energy treatments, and holistic wellness therapies. As a specialized cash-pay facility (`billsInsurance: false`), ReCenter Oasis operates under strict medical spa regulations, supervisory standards, and aesthetic safety protocols.

Prior to clinical encounter creation, rooming, or appointment advancement, every registration submitted through the patient portal, front-desk iPad, or quick-intake wizard must be evaluated against a comprehensive matrix of **65 statutory, safety, and clinical screening rules**.

### Key Architecture & Workflow Invariants for ReCenter Oasis
1. **First-Lane Integrity (`review_registration`)**: All newly submitted patient registrations land strictly in **Lane 1: Registration Review** (`review_registration`). A MedSpa client cannot be advanced to scheduling, rooming, or clinical charting without satisfying or acknowledging active screening items.
2. **Two-Tier Governance (Blockers vs. Clinical Alerts)**:
   - **Screening Blockers (23 Scenarios)**: Strictly **halt workflow progression** (`screening.assertAdvanceBlocked`). Advance to `patient_needs_schedule` or encounter creation is hard-blocked at the API and UI level. Front desk and aesthetic staff must resolve missing discrete legal data, obtain statutory consents, or verify safety gates (e.g., pregnancy gates, Accutane deferrals, lidocaine allergies, Good Faith Exams) before the chart can be established.
   - **Clinical Alerts & Advisories (42 Scenarios)**: Highlight critical aesthetic contraindications, facial vascular danger zones, bleeding/bruising risks from anticoagulants/supplements, body dysmorphia screening, or medical comorbidities. These populate distinctive alert chips on the card face and drawer, prompting clinician intervention during consultation without halting operational registration.
3. **Zero Test Data Pollution & Isolation**: Each DLP journey enforces `journey.clearPrior` to clear prior test artifacts for that specific journey before executing, ensuring idempotence and leaving the live MedSpa board clean.

---

## Suite Matrix: 65 ReCenter Oasis (MedSpa) Screening Scenarios

| Journey ID | MedSpa Patient Demographics | Rule ID | Type | UI Badge / Chip | Screen Location & Visible Field Label | Triggering Data Value on Screen | MedSpa Clinical Intent |
|---|---|---|---|---|---|---|---|
| **DLP-SCR-01** | Kailani (DLP-SCR-01) . (M, DOB: 1995-04-18) | `REG-SCR-01` | 🔴 **Blocker** | `⚠ 1 Screening Blocker(s)` | **Legal Last Name**<br><sub>Portal Registration Wizard / Front-Desk Intake → Step 1: Personal Details</sub> | `. (single dot / blank with Single Legal Name checked)` | Single-name input (missing discrete legal surname) |
| **DLP-SCR-02** | Soren Lindqvist (DLP-SCR-02) (M, DOB: 1900-01-01) | `REG-SCR-02` | 🔴 **Blocker** | `⚠ 1 Screening Blocker(s)` | **Date of Birth**<br><sub>Portal Registration Wizard / Front-Desk Intake → Step 1: Personal Details</sub> | `1900-01-01 (sentinel placeholder date or unparseable format invalid-dob)` | Missing or unparseable Date of Birth / sentinel DOB |
| **DLP-SCR-03** | Chloe Vaughn (DLP-SCR-03) (M, DOB: 2010-06-15) | `REG-SCR-03` | 🔴 **Blocker** | `⚠ 1 Screening Blocker(s)` | **Legal Guardian Full Name & Guardian Contact Phone**<br><sub>Portal Registration Wizard / Front-Desk Intake → Step 2: Parent / Legal Guardian Information (rendered dynamically when Age < 18)</sub> | `[Blank / Empty] while Date of Birth is 2010-06-15 (Minor, Age 15)` | Minor patient (< 18 yrs) without legal guardian contact |
| **DLP-SCR-04** | Mateo Rossi (DLP-SCR-04) (M, DOB: 1991-09-12) | `REG-SCR-04` | 🔴 **Blocker** | `⚠ 1 Screening Blocker(s)` | **Mobile / Primary Phone Number**<br><sub>Portal Registration Wizard / Front-Desk Intake → Step 1: Personal Details</sub> | `[Blank / Empty]` | Missing primary contact phone / emergency phone |
| **DLP-SCR-05** | Harper Ellis (DLP-SCR-05) (M, DOB: 1987-03-24) | `REG-SCR-05` | 🔴 **Blocker** | `⚠ 1 Screening Blocker(s)` | **State & ZIP Code**<br><sub>Portal Registration Wizard / Front-Desk Intake → Step 1: Personal Details</sub> | `[Blank / Empty] (with Address Line 1 100 Medical Plaza, City Beverly Hills)` | Incomplete physical address (missing state/ZIP) |
| **DLP-SCR-06** | Darius Mercer (DLP-SCR-06) (M, DOB: 1988-11-22) | `REG-SCR-18` | 🔴 **Blocker** | `⚠ 1 Screening Blocker(s)` | **I acknowledge receipt of the HIPAA Notice of Privacy Practices (Checkbox & Electronic Signature)**<br><sub>Portal Registration Wizard / Front-Desk Intake → Step 6: Consents & Agreements</sub> | `[ ] Unchecked / Unsigned (hipaaAcknowledgement = false)` | Unsigned HIPAA Privacy Notice acknowledgment |
| **DLP-SCR-07** | Nadia Petrova (DLP-SCR-07) (M, DOB: 1992-07-14) | `REG-SCR-19` | 🔴 **Blocker** | `⚠ 1 Screening Blocker(s)` | **General Consent for Outpatient Care & Aesthetic Evaluation (Checkbox & Electronic Signature)**<br><sub>Portal Registration Wizard / Front-Desk Intake → Step 6: Consents & Agreements</sub> | `[ ] Unchecked / Unsigned (treatmentConsent = false, consentToTreat = false)` | Unsigned General Consent to Care & Treatment |
| **DLP-SCR-08** | Elena Rostova (DLP-SCR-08) (F, DOB: 1990-05-15) | `AES-PREGNANCY-CONTRAINDICATION` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Are you currently pregnant, nursing, or planning pregnancy?**<br><sub>Portal Registration / Clinical Intake → Step 3: Medical History & Conditions</sub> | `[x] Yes (Currently pregnant - first trimester, and breastfeeding)` | Disclosed active pregnancy or breastfeeding |
| **DLP-SCR-09** | Maya Lin (DLP-SCR-09) (F, DOB: 1990-05-15) | `AES-PREGNANCY-SCREEN` | 🔴 **Blocker** | `⚠ 1 Screening Blocker(s)` | **Biological Sex / Gender (`Female`), Date of Birth (`1990-05-15`, Age 36), & Reason for Visit (`Laser resurfacing / Neurotoxin`)**<br><sub>Portal Registration / Clinical Intake → Step 1: Personal Details & Step 3: Medical History</sub> | `Gender: Female, Age: 36 (Childbearing Potential), with missing documented pre-procedure pregnancy test` | Female of childbearing potential without documented test |
| **DLP-SCR-10** | Julian Sterling (DLP-SCR-10) (M, DOB: 1990-05-15) | `AES-COMORB-NEUROMUSCULAR` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Do you have any history of neuromuscular disorders (e.g. Myasthenia Gravis, ALS, Eaton-Lambert syndrome)?**<br><sub>Portal Registration / Clinical Intake → Step 3: Medical History & Conditions</sub> | `[x] Yes — Myasthenia Gravis with Requested Service: Botox Neurotoxin Glabella Injection` | History of Myasthenia Gravis / Eaton-Lambert |
| **DLP-SCR-11** | Brianna Brooks (DLP-SCR-11) (F, DOB: 1990-05-15) | `AES-ISOTRETINOIN-DEFER` | 🔴 **Blocker** | `⚠ 1 Screening Blocker(s)` | **Have you used oral Accutane (Isotretinoin) within the last 12 months?**<br><sub>Portal Registration / Clinical Intake → Step 4: Medications & Skincare History</sub> | `[x] Yes — Accutane 40mg daily (< 6 months ago) with Requested Service: Full Face Fractional CO2 Laser Resurfacing` | Oral Isotretinoin/Accutane use within past 12 mo |
| **DLP-SCR-12** | Gemma Sinclair (DLP-SCR-12) (F, DOB: 1990-05-15) | `AES-PERIORAL-HERPES-PROPHYLAXIS` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Do you have a history of cold sores, fever blisters, or oral Herpes Simplex (HSV-1)?**<br><sub>Portal Registration / Clinical Intake → Step 3: Medical History & Conditions</sub> | `[x] Yes — Recurrent herpes labialis (cold sores) with Requested Service: Juvederm Lip Filler Augmentation` | History of HSV-1 / recurrent cold sores |
| **DLP-SCR-13** | Katarina Dahl (DLP-SCR-13) (F, DOB: 1990-05-15) | `AES-ALLERGY-LIDOCAINE-HYALURONATE` | 🔴 **Blocker** | `⚠ 1 Screening Blocker(s)` | **Known Drug Allergies & Reactions**<br><sub>Portal Registration / Clinical Intake → Step 5: Allergies & Adverse Reactions</sub> | `Lidocaine (anaphylactoid reaction to amide local anesthetics) with Requested Service: Cheek and Midface Dermal Filler` | Documented Lidocaine / local amide anesthetic allergy |
| **DLP-SCR-14** | Marcus Vance (DLP-SCR-14) (M, DOB: 1990-05-15) | `AES-KELOID-RESURFACING-RISK` | 🔴 **Blocker** | `⚠ 1 Screening Blocker(s)` | **Do you have a personal or family history of keloid scars or hypertrophic scarring?**<br><sub>Portal Registration / Clinical Intake → Step 3: Medical History & Conditions</sub> | `[x] Yes — History of keloid scarring after minor cuts with Requested Service: Microneedling / Laser Resurfacing` | History of keloids / hypertrophic scarring |
| **DLP-SCR-15** | Devon Chen (DLP-SCR-15) (M, DOB: 1990-05-15) | `AES-FITZPATRICK-REQUIRED` | 🔴 **Blocker** | `⚠ 1 Screening Blocker(s)` | **Fitzpatrick Skin Phototype (Scale I–VI)**<br><sub>Clinical Intake & Pre-Procedure Charting → Skin Evaluation Section</sub> | `[Unassessed / Blank] (skin.fitzpatrick === null) for scheduled laser/energy device appointment` | Missing Fitzpatrick skin type baseline |
| **DLP-SCR-16** | Amara Okafor (DLP-SCR-16) (M, DOB: 1990-05-15) | `AES-FITZPATRICK-PIGMENT` | 🔴 **Blocker** | `⚠ 1 Screening Blocker(s)` | **Fitzpatrick Skin Phototype**<br><sub>Clinical Intake & Pre-Procedure Charting → Skin Evaluation Section</sub> | `Phototype V (or Phototype VI) scheduled for short-wavelength laser resurfacing (e.g. 755nm / 532nm)` | Fitzpatrick skin type V–VI undergoing laser |
| **DLP-SCR-17** | Sophia Valenti (DLP-SCR-17) (F, DOB: 1990-05-15) | `AES-HIGH-RISK-ANATOMY` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Planned Injection Area / Facial Anatomical Zone**<br><sub>Aesthetic Consultation / Procedure Plan → Anatomical Mapping Section</sub> | `Glabella / Nose / Piriform Aperture / Tear Trough (Facial vascular danger zones)` | Injection planned in high-risk vascular territory |
| **DLP-SCR-18** | Liam Gallagher (DLP-SCR-18) (M, DOB: 1990-05-15) | `AES-FILLER-DISCLOSURE` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Dermal Filler Vascular Occlusion, Skin Necrosis & Blindness Disclosure**<br><sub>Portal Registration / Consents & Agreements → Step 6: Consents</sub> | `[ ] Unchecked / Unsigned while booking dermal filler` | Dermal filler planned without vascular disclosure |
| **DLP-SCR-19** | Natalie Cruz (DLP-SCR-19) (F, DOB: 1990-05-15) | `AES-FILLER-REVERSAL-READINESS` | 🔴 **Blocker** | `⚠ 1 Screening Blocker(s)` | **Emergency Hyaluronidase Reversal Kit Verified on Premises**<br><sub>Pre-Procedure Clinical Safety Check → Practice Emergency Readiness</sub> | `[Unverified / Missing Kit Confirmation] (emergencyKit.hyaluronidaseVerified === false)` | Dermal filler scheduled without reversal verification |
| **DLP-SCR-20** | Christian Bale (DLP-SCR-20) (M, DOB: 1990-05-15) | `AES-BEFORE-PHOTOS` | 🔴 **Blocker** | `⚠ 1 Screening Blocker(s)` | **Pre-Procedure Clinical Photographs (5 Standardized Views)**<br><sub>Clinical Charting → Photography & Baseline Documentation Tab</sub> | `0 Photographs Uploaded (documentsPresent.filter(d => d === 'photo_before').length === 0)` | Missing standardized baseline pre-procedure photos |
| **DLP-SCR-21** | Sierra Washington (DLP-SCR-21) (F, DOB: 1990-05-15) | `AES-CONSENT-CURRENT` | 🔴 **Blocker** | `⚠ 1 Screening Blocker(s)` | **Procedure-Specific Informed Consent Currency (Valid 12 Months)**<br><sub>Patient Chart → Consents & Legal Agreements Tab</sub> | `Last signed: > 365 days ago (or [Unsigned])` | Procedure consent unsigned or older than 12 months |
| **DLP-SCR-22** | Ethan Hunt (DLP-SCR-22) (M, DOB: 1990-05-15) | `SAFE-ALLERGY-DOCUMENTED` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Known Drug Allergies & No Known Drug Allergies (NKDA)**<br><sub>Portal Registration / Clinical Intake → Step 5: Allergies & Adverse Reactions</sub> | `[Both fields unassessed / blank] (No allergies listed and NKDA checkbox unselected)` | No allergy status documented in chart |
| **DLP-SCR-23** | Robert Langdon (DLP-SCR-23) (M, DOB: 1990-05-15) | `MED-ANTICOAG-NSAID` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Current Medications & Over-the-Counter Drugs**<br><sub>Portal Registration / Clinical Intake → Step 4: Medications & Skincare History</sub> | `Aspirin 81mg daily; Ibuprofen 400mg PRN; Naproxen (Antiplatelet / NSAID use)` | Patient taking Eliquis / Plavix / high-dose NSAID |
| **DLP-SCR-24** | Olivia Wilde (DLP-SCR-24) (M, DOB: 1990-05-15) | `AES-GFE-MISSING` | 🔴 **Blocker** | `⚠ 1 Screening Blocker(s)` | **Documented In-Person / Synchronous Telehealth Good Faith Exam (GFE)**<br><sub>Patient Chart → Good Faith Exam (GFE) / Regulatory Clearance Section</sub> | `[None on file] (!gfe.completed)` | No active Good Faith Exam (GFE) on file |
| **DLP-SCR-25** | Lucas Scott (DLP-SCR-25) (M, DOB: 1990-05-15) | `AES-GFE-SCOPE` | 🔴 **Blocker** | `⚠ 1 Screening Blocker(s)` | **Approved GFE Modalities & Clinical Scope**<br><sub>Patient Chart → Good Faith Exam (GFE) Section</sub> | `GFE on file covers Neuromodulators Only, but scheduled visit is for Ablative CO2 Laser & Deep Dermal Fillers` | Requested procedure exceeds scope of existing GFE |
| **DLP-SCR-26** | Natasha Romanoff (DLP-SCR-26) (M, DOB: 1990-05-15) | `AES-GLABELLA-PTOSIS-RISK` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **History of Eyelid Droop (Ptosis), Brow Heaviness, or Prior Eye Surgery**<br><sub>Clinical Intake → Step 3: Medical History & Facial Assessment</sub> | `[x] Yes — Pre-existing left upper eyelid ptosis and mild brow dermatochalasis` | Glabellar treatment with pre-existing lid laxity / ptosis |
| **DLP-SCR-27** | Hailey Bieber (DLP-SCR-27) (M, DOB: 1990-05-15) | `AES-MINOR-GUARDIAN-CONSENT` | 🔴 **Blocker** | `⚠ 1 Screening Blocker(s)` | **Parental / Legal Guardian Consent for Minor Elective Aesthetic Treatment**<br><sub>Portal Registration / Consents → Step 6: Consents & Agreements</sub> | `[ ] Unsigned / Blank for patient Age 17 booking elective cosmetic procedure` | Cosmetic treatment in minor under 18 |
| **DLP-SCR-28** | Victor Stone (DLP-SCR-28) (M, DOB: 1990-05-15) | `AES-INJECTABLE-ANTICOAGULANT-BRUISING` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Vitamins, Herbal Supplements & Blood Thinning Products**<br><sub>Portal Registration / Clinical Intake → Step 4: Medications & Skincare History</sub> | `Fish Oil 2000mg; High-Dose Vitamin E; Ginkgo Biloba; St. John's Wort` | Patient on antiplatelet / fish oil therapy |
| **DLP-SCR-29** | Diana Prince (DLP-SCR-29) (M, DOB: 1990-05-15) | `AES-INJECTABLE-INTAKE-BASELINE` | 🔴 **Blocker** | `⚠ 1 Screening Blocker(s)` | **Previous Cosmetic Treatments & Injectable History**<br><sub>Portal Registration / Clinical Intake → Step 3: Medical History & Cosmetic Goals</sub> | `[Unanswered / Blank] (!formData.cosmeticHistory)` | Incomplete baseline cosmetic and skin intake |
| **DLP-SCR-30** | Barry Allen (DLP-SCR-30) (M, DOB: 1990-05-15) | `AES-INTAKE-SET` | 🔴 **Blocker** | `⚠ 1 Screening Blocker(s)` | **Selected Service Modality Track**<br><sub>Portal Registration → Appointment Booking / Service Track Selection</sub> | `Energy/Laser Resurfacing Track Selected, but General Spa Intake Packet submitted without Laser Intake Supplement` | Track selected without modality-specific intake packet |
| **DLP-SCR-31** | Bruce Wayne (DLP-SCR-31) (M, DOB: 1990-05-15) | `AES-AFTER-PHOTOS` | 🔴 **Blocker** | `⚠ 1 Screening Blocker(s)` | **Post-Procedure Outcome Photographs (After-Photos)**<br><sub>Follow-Up Encounter / 2-Week Post-Procedure Review → Photography Tab</sub> | `0 Follow-Up Photographs Uploaded (missing(photo.after))` | Follow-up encounter without post-procedure photos |
| **DLP-SCR-32** | Arthur Curry (DLP-SCR-32) (M, DOB: 1990-05-15) | `GEN-PROCEDURE-CONSENT` | 🔴 **Blocker** | `⚠ 1 Screening Blocker(s)` | **Informed Consent for Minor Surgical / In-Office Excision / Biopsy**<br><sub>Clinical Charting → Consents Tab</sub> | `[ ] Unsigned / Blank for scheduled skin lesion excision or punch biopsy` | In-office excision/biopsy without signed consent |
| **DLP-SCR-33** | Clark Kent (DLP-SCR-33) (M, DOB: 1990-05-15) | `ENC-NEW-PATIENT-HISTORY` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **New Patient Comprehensive Baseline History & Physical (H&P)**<br><sub>Clinical Charting → Encounter Work Tab</sub> | `[Incomplete / Blank Past Medical, Surgical & Family History]` | New patient encounter without complete baseline history |
| **DLP-SCR-34** | Claire Bennett (DLP-SCR-34) (F, DOB: 1998-09-21) | `PREV-DEPRESSION-SCREEN` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **PHQ-2 / PHQ-9 Depression Screener (Annual USPSTF Assessment)**<br><sub>Portal Check-In / Clinical Intake → Behavioral Health Section</sub> | `[Unassessed / Due (> 365 days)] for adult patient Age 28` | Annual USPSTF depression screening due |
| **DLP-SCR-35** | Seth Cohen (DLP-SCR-35) (M, DOB: 1995-09-21) | `BEHAV-DEPRESSION-FOLLOWUP` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Depression Screener Score (PHQ-9 Total Score)**<br><sub>Clinical Intake → Behavioral Health / Screener Results</sub> | `Score: 14 (Moderate Depression) with suicidal ideation question positive` | Positive depression screen (PHQ-9 >= 10) |
| **DLP-SCR-36** | Lucas Scott (DLP-SCR-36) (M, DOB: 1992-09-21) | `BEHAV-ALCOHOL-SCREEN` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **AUDIT-C Alcohol Use Frequency Screener**<br><sub>Portal Check-In / Clinical Intake → Lifestyle & Health Habits Section</sub> | `[Unassessed / Due (> 365 days)] for adult patient Age 34` | Annual alcohol misuse screening due |
| **DLP-SCR-37** | Jesse Pinkman (DLP-SCR-37) (M, DOB: 2000-09-21) | `BEHAV-SUD-FOLLOWUP` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Past or Present Substance Use Disorder (SUD) / Chemical Dependency**<br><sub>Clinical Intake → Step 3: Medical History & Diagnoses</sub> | `[x] Documented Opioid/Sedative Dependence on Problem List` | Substance use disorder on problem list |
| **DLP-SCR-38** | Summer Roberts (DLP-SCR-38) (F, DOB: 2002-09-21) | `PREV-ANXIETY-SCREEN` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **GAD-7 Anxiety Screener (USPSTF Screening for Adults 19–64)**<br><sub>Portal Check-In / Clinical Intake → Behavioral Health Section</sub> | `[Unassessed / Due (> 365 days)] for adult patient Age 24` | USPSTF anxiety screening due (Adults 19–64) |
| **DLP-SCR-39** | Don Draper (DLP-SCR-39) (M, DOB: 1982-09-21) | `PREV-TOBACCO-CESSATION` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Tobacco / Nicotine Use Status**<br><sub>Portal Registration / Clinical Intake → Step 3: Health Habits</sub> | `[x] Current Daily Cigarette Smoker (1 Pack/Day)` | Active tobacco use disclosed during check-in |
| **DLP-SCR-40** | Arthur Pendelton (DLP-SCR-40) (M, DOB: 1954-09-21) | `PREV-FALL-RISK` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Annual Fall Risk Assessment (CDC STEADI Screener)**<br><sub>Clinical Intake → Step 3: Health & Mobility Profile</sub> | `[Unassessed / Due] for senior patient Age 72 (DOB: 1954-09-21)` | Annual fall risk assessment due (Age 65+) |
| **DLP-SCR-41** | Eleanor Vance (DLP-SCR-41) (F, DOB: 1958-09-21) | `GERI-COGNITIVE-SCREEN` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Annual Cognitive Impairment & Dementia Screening (Mini-Cog)**<br><sub>Clinical Intake → Cognitive Health Section</sub> | `[Unassessed / Due] for senior patient Age 68 (DOB: 1958-09-21)` | Annual baseline cognitive assessment due (Age 65+) |
| **DLP-SCR-42** | Harold Finch (DLP-SCR-42) (M, DOB: 1951-09-21) | `GERI-FUNCTIONAL-STATUS` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Annual Functional Status & Mobility Assessment (ADL / IADL)**<br><sub>Clinical Intake → Activities of Daily Living (ADL) Section</sub> | `[Unassessed / Due] for senior patient Age 75 (DOB: 1951-09-21)` | Annual functional status assessment due (Age 65+) |
| **DLP-SCR-43** | Leonard Hofstadter (DLP-SCR-43) (M, DOB: 1955-09-21) | `SAFE-ANTICOAG-ELDERLY-FALL` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Current Anticoagulants & Fall Risk Evaluation**<br><sub>Clinical Intake → Step 4: Medications & Mobility</sub> | `Eliquis (Apixaban) 5mg BID + Documented positive fall risk score for senior patient Age 71` | Senior on anticoagulant with high fall risk |
| **DLP-SCR-44** | Victoria Hughes (DLP-SCR-44) (F, DOB: 1984-09-21) | `PREV-BMI-COUNSELING` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Body Mass Index (BMI)**<br><sub>Intake Vitals & Biometrics → Body Mass Index (BMI)</sub> | `BMI: 33.4 kg/m² (Class I Obesity) without documented behavioral counseling on file` | Documented BMI $\ge$ 30 (Obesity) without counseling |
| **DLP-SCR-45** | Tony Soprano (DLP-SCR-45) (M, DOB: 1977-09-21) | `ASSOC-OBESITY-OSA` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Documented Obesity / Severe Weight Management**<br><sub>Clinical Intake → Step 3: Medical History & Chronic Conditions</sub> | `Diagnoses: Obesity (ICD-10 E66.01) with unassessed Obstructive Sleep Apnea` | Obesity with unassessed obstructive sleep apnea |
| **DLP-SCR-46** | Walter Bishop (DLP-SCR-46) (M, DOB: 1964-09-21) | `CHRON-OSA-ADHERENCE` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Diagnosed Obstructive Sleep Apnea (OSA) & CPAP Device Therapy**<br><sub>Clinical Intake → Step 3: Medical History & Respiratory Devices</sub> | `Diagnoses: Sleep Apnea (ICD-10 G47.33) without documented CPAP compliance verification` | Diagnosed obstructive sleep apnea on CPAP |
| **DLP-SCR-47** | Walter White (DLP-SCR-47) (M, DOB: 1970-09-21) | `PREV-LUNG-SCREEN` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Smoking Pack-Year History & Duration**<br><sub>Portal Registration / Clinical Intake → Step 3: Health Habits</sub> | `30 Pack-Year Smoking History for adult patient Age 56 (DOB: 1970-09-21)` | Age 50–80 with $\ge$ 20 pack-year smoking history |
| **DLP-SCR-48** | Gregory House (DLP-SCR-48) (M, DOB: 1974-09-21) | `PREV-COLORECTAL-SCREEN` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Colorectal Cancer Screening History (Colonoscopy / Cologuard)**<br><sub>Portal Registration / Health Maintenance → Preventative Screenings</sub> | `[None on file / Overdue] for adult patient Age 52 (DOB: 1974-09-21)` | Age 45–75 due for colorectal cancer screening |
| **DLP-SCR-49** | Lisa Cuddy (DLP-SCR-49) (F, DOB: 1980-09-21) | `PREV-BREAST-SCREEN` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Biennial Screening Mammography History**<br><sub>Portal Registration / Health Maintenance → Women's Health Section</sub> | `[None on file / Overdue] for female patient Age 46 (DOB: 1980-09-21)` | Age 40–74 due for biennial screening mammography |
| **DLP-SCR-50** | Allison Cameron (DLP-SCR-50) (F, DOB: 1997-09-21) | `PREV-CERVICAL-SCREEN` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Cervical Cancer Cytology (Pap Smear) & High-Risk HPV Co-testing**<br><sub>Portal Registration / Health Maintenance → Women's Health Section</sub> | `[None on file / Overdue (> 3 yrs Pap / > 5 yrs HPV)] for female patient Age 29 (DOB: 1997-09-21)` | Female 21–65 due for cervical cytology / HPV |
| **DLP-SCR-51** | James Wilson (DLP-SCR-51) (M, DOB: 1978-09-21) | `PREV-HEPC-SCREEN` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Hepatitis C Virus (HCV) Antibody Blood Test**<br><sub>Portal Registration / Health Maintenance → Infection Surveillance</sub> | `[Never screened / Due] for adult patient Age 48 (DOB: 1978-09-21)` | USPSTF Hepatitis C screening due (Adults 18–79) |
| **DLP-SCR-52** | Eric Foreman (DLP-SCR-52) (M, DOB: 1990-09-21) | `PREV-HIV-SCREEN` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Universal HIV Screening Blood Test**<br><sub>Portal Registration / Health Maintenance → Infection Surveillance</sub> | `[Never screened / Due] for adult patient Age 36 (DOB: 1990-09-21)` | USPSTF HIV screening due (Adolescents/Adults 15–65) |
| **DLP-SCR-53** | Jessica Fletcher (DLP-SCR-53) (F, DOB: 1959-09-21) | `PREV-OSTEOPOROSIS-SCREEN` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **DEXA Bone Mineral Densitometry Scan**<br><sub>Portal Registration / Health Maintenance → Bone Health Section</sub> | `[Never screened / Due] for female patient Age 67 (DOB: 1959-09-21)` | Female 65+ due for bone density DEXA scan |
| **DLP-SCR-54** | Jack Bauer (DLP-SCR-54) (M, DOB: 1960-09-21) | `PREV-AAA-SCREEN` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Abdominal Aortic Aneurysm (AAA) Duplex Ultrasound**<br><sub>Portal Registration / Health Maintenance → Vascular Health Section</sub> | `[Never screened] for male patient Age 66 (DOB: 1960-09-21) with history of tobacco smoking` | Male 65–75 who has ever smoked: one-time AAA screen |
| **DLP-SCR-55** | Charles Xavier (DLP-SCR-55) (M, DOB: 1957-09-21) | `PREV-ADVANCE-CARE-PLANNING` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Advance Healthcare Directive / Medical Power of Attorney (DPOA)**<br><sub>Patient Chart → Legal Directives & Advance Care Tab</sub> | `[None on file / Unrecorded] for senior patient Age 69 (DOB: 1957-09-21)` | Senior / chronic patient without advance directive |
| **DLP-SCR-56** | Peggy Carter (DLP-SCR-56) (F, DOB: 1960-09-21) | `PREV-ADULT-IMMUNIZATION` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Adult Senior Immunization Record (Pneumococcal / Shingrix / Flu / COVID-19)**<br><sub>Portal Registration / Health Maintenance → Immunizations Tab</sub> | `[Incomplete / Unreviewed] for senior patient Age 66 (DOB: 1960-09-21)` | Adults 65+ immunization status review |
| **DLP-SCR-57** | Toby Miller (DLP-SCR-57) (M, DOB: 2025-03-21) | `PEDS-DEVELOPMENTAL-SCREEN` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Standardized Developmental Milestone Screening (ASQ-3 / M-CHAT)**<br><sub>Pediatric Intake → Milestones & Development Section</sub> | `[Unassessed / Due] for infant patient Age 18 months (DOB: 2025-03-21)` | Periodic developmental milestone assessment due |
| **DLP-SCR-58** | Lily Potter (DLP-SCR-58) (F, DOB: 2022-09-21) | `PEDS-IMMUNIZATION-STATUS` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Childhood ACIP Immunization Schedule Compliance**<br><sub>Pediatric Intake → Immunization Registry Tab</sub> | `[Overdue / Missing Childhood Vaccines (DTaP, MMR, Varicella)] for child Age 4 (DOB: 2022-09-21)` | Pediatric ACIP immunization schedule review |
| **DLP-SCR-59** | James Potter (DLP-SCR-59) (M, DOB: 2025-09-21) | `PEDS-LEAD-SCREEN` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Capillary / Venous Blood Lead Screening Test**<br><sub>Pediatric Intake → Environmental Toxicology Section</sub> | `[Never screened / Due] for toddler Age 12 months (DOB: 2025-09-21)` | Routine pediatric blood lead screening due (12 & 24 mo) |
| **DLP-SCR-60** | Harry Potter (DLP-SCR-60) (M, DOB: 1990-05-15) | `PEDS-VISION-SCREEN` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Pediatric Visual Acuity / Amblyopia Screener**<br><sub>Pediatric Intake → Sensory Screening Section</sub> | `[Unassessed / Due] for child Age 4 (DOB: 1990-05-15 / peds profile)` | USPSTF vision screening for amblyopia (Ages 3–5) |
| **DLP-SCR-61** | John Watson (DLP-SCR-61) (M, DOB: 1990-05-15) | `SAFE-PROBLEM-LIST-RECONCILE` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Chronic Medical Conditions & New Diagnoses**<br><sub>Portal Registration / Clinical Intake → Step 3: Medical History & Conditions</sub> | `Newly Disclosed Hypertension & Hyperlipidemia not yet reconciled into active problem list` | Disclosed new chronic diagnosis during portal check-in |
| **DLP-SCR-62** | Mycroft Holmes (DLP-SCR-62) (M, DOB: 1990-05-15) | `MED-ANTICOAG-MONITOR` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Current Medications & Prescription Anticoagulants**<br><sub>Portal Registration / Clinical Intake → Step 4: Medications & Skincare History</sub> | `Warfarin (Coumadin) 5mg daily with unassessed recent INR lab value` | Active Warfarin / Coumadin therapy |
| **DLP-SCR-63** | Bruce Banner (DLP-SCR-63) (M, DOB: 1975-12-18) | `ASSOC-CKD-ANEMIA` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Documented Chronic Kidney Disease (CKD)**<br><sub>Clinical Intake → Step 3: Medical History & Chronic Conditions</sub> | `Diagnoses: Chronic Kidney Disease Stage 3 (ICD-10 N18.3) with unassessed hemoglobin / CBC` | Chronic kidney disease with unassessed anemia |
| **DLP-SCR-64** | Steve Rogers (DLP-SCR-64) (M, DOB: 1978-07-04) | `ASSOC-HF-IRON` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Documented Congestive Heart Failure (CHF)**<br><sub>Clinical Intake → Step 3: Medical History & Chronic Conditions</sub> | `Diagnoses: Heart Failure with Reduced Ejection Fraction (ICD-10 I50.2) with unassessed serum iron / ferritin` | Heart failure with unassessed iron status |
| **DLP-SCR-65** | Peter Parker (DLP-SCR-65) (M, DOB: 1994-08-10) | `ASSOC-DM-NAFLD` | 🟡 *Warning* | `⚠ 1 Clinical Alert(s)` | **Documented Type 2 Diabetes Mellitus**<br><sub>Clinical Intake → Step 3: Medical History & Chronic Conditions</sub> | `Diagnoses: Type 2 Diabetes Mellitus (ICD-10 E11.9) with unassessed nonalcoholic fatty liver disease` | Type 2 diabetes with unassessed fatty liver |

---

## Comprehensive Journey-by-Journey Specifications (ReCenter Oasis LLC)

### DLP-SCR-01: REG-SCR-01 Blocker — Kailani (DLP-SCR-01) .

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **SCREENING BLOCKER (HARD ADVANCE GATE)**
* **Rule ID**: `REG-SCR-01`
* **Card Face Indicator Chip**: `⚠ 1 Screening Blocker(s)`
* **MedSpa Domain**: MedSpa Registration & Legal Identity
* **Category**: Legal Identity & Surname Integrity

#### 1. Scenario Overview
DLP-SCR-01: Single-name input (missing discrete legal surname). Evaluator triggers REG-SCR-01 (Blocker).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Kailani (DLP-SCR-01) .
* **Date of Birth**: `1995-04-18`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for REG-SCR-01"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Single-name input (missing discrete legal surname) on MedSpa intake
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration Wizard / Front-Desk Intake ➔ Step 1: Personal Details (`/portal/registration.html` or `/portal/intake-cf.html`)
* **Visible Field Label on Screen**: **"Legal Last Name"**
* **Triggering Data Value on Screen**: `. (single dot / blank with Single Legal Name checked)`
* **Programmatic Evaluation Trigger**: `formData.lastName === '.' || formData.lastName === '-' || formData.singleName === true`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Screening Blocker(s)]` (Red Blocker Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🔴 **⚠ SCREENING BLOCKER** ➔ `REG-SCR-01: Discrete legal name required` — *Missing discrete legal last name (single-name input). Both legal first and last name required.*
* **Workflow Advance Gate Enforcement**:
  > Strictly hard-blocked by gate `screening_blockers_present`. Card cannot advance from Lane 1 (`review_registration`) to scheduling or charting until verified discrete legal surname is documented.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: The evaluator analyzes `formData.lastName`, `formData.legalLastName`, and parsed patient name. If the surname is empty, a single dot ('.'), dash ('-'), or marked as single-name (`singleName === true`), the system detects a missing discrete legal surname.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: In an aesthetic medical spa performing medical-grade procedures (injectables, prescription lasers, controlled substances), patient verification is required for electronic health records, prescription writing, and financial responsibility. Single-name clients must be legally verified by front desk staff before aesthetic charting.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Blocker: strictly halts workflow advance to `patient_needs_schedule`. The MedSpa intake card cannot leave Lane 1 until staff verifies legal identification.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Screening Blocker(s) and screening indicators verified in drawer.`

---

### DLP-SCR-02: REG-SCR-02 Blocker — Soren Lindqvist (DLP-SCR-02)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **SCREENING BLOCKER (HARD ADVANCE GATE)**
* **Rule ID**: `REG-SCR-02`
* **Card Face Indicator Chip**: `⚠ 1 Screening Blocker(s)`
* **MedSpa Domain**: MedSpa Registration & Legal Identity
* **Category**: Date of Birth & Age Verification

#### 1. Scenario Overview
DLP-SCR-02: Missing or unparseable Date of Birth / sentinel DOB. Evaluator triggers REG-SCR-02 (Blocker).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Soren Lindqvist (DLP-SCR-02)
* **Date of Birth**: `1900-01-01`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for REG-SCR-02"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Missing, unparseable, or placeholder Date of Birth (e.g., '1900-01-01', 'invalid-dob')
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration Wizard / Front-Desk Intake ➔ Step 1: Personal Details
* **Visible Field Label on Screen**: **"Date of Birth"**
* **Triggering Data Value on Screen**: `1900-01-01 (sentinel placeholder date or unparseable format invalid-dob)`
* **Programmatic Evaluation Trigger**: `!formData.dateOfBirth || formData.dateOfBirth.startsWith('1900-01-01') || isNaN(Date.parse(formData.dateOfBirth))`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Screening Blocker(s)]` (Red Blocker Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🔴 **⚠ SCREENING BLOCKER** ➔ `REG-SCR-02: Valid date of birth required` — *Missing or unparseable Date of Birth. A valid YYYY-MM-DD date of birth is required.*
* **Workflow Advance Gate Enforcement**:
  > Strictly hard-blocked by gate `screening_blockers_present`. Advancement prohibited until genuine birthdate is verified to establish patient age and legal treatment capacity.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: The evaluator parses `formData.dateOfBirth` or `portal_patient_establishment_requests.requested_dob`. If unparseable, null, or set to placeholder/sentinel dates such as '1900-01-01', the rule triggers.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: MedSpa procedures have strict statutory age restrictions (e.g., neurotoxins FDA-indicated for 18+, lasers requiring adult legal capacity). An accurate birthdate is mandatory to calculate age and trigger minor protection gates.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Blocker: strictly prevents advance out of Registration Review until verified birthdate documentation is recorded.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Screening Blocker(s) and screening indicators verified in drawer.`

---

### DLP-SCR-03: REG-SCR-03 Blocker — Chloe Vaughn (DLP-SCR-03)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **SCREENING BLOCKER (HARD ADVANCE GATE)**
* **Rule ID**: `REG-SCR-03`
* **Card Face Indicator Chip**: `⚠ 1 Screening Blocker(s)`
* **MedSpa Domain**: MedSpa Registration & Legal Identity
* **Category**: Minor Aesthetic Protection & Guardian Consent

#### 1. Scenario Overview
DLP-SCR-03: Minor patient (< 18 yrs) without legal guardian contact. Evaluator triggers REG-SCR-03 (Blocker).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Chloe Vaughn (DLP-SCR-03)
* **Date of Birth**: `2010-06-15`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for REG-SCR-03"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Minor patient (< 18 years old) registering for MedSpa services without legal guardian contact
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration Wizard / Front-Desk Intake ➔ Step 2: Parent / Legal Guardian Information (rendered dynamically when Age < 18)
* **Visible Field Label on Screen**: **"Legal Guardian Full Name & Guardian Contact Phone"**
* **Triggering Data Value on Screen**: `[Blank / Empty] while Date of Birth is 2010-06-15 (Minor, Age 15)`
* **Programmatic Evaluation Trigger**: `patientAge < 18 && (!formData.guardianName || !formData.guardianPhone)`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Screening Blocker(s)]` (Red Blocker Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🔴 **⚠ SCREENING BLOCKER** ➔ `REG-SCR-03: Legal guardian required for minor` — *Minor patient (< 18 yrs) without legal guardian contact. Contact name and phone required.*
* **Workflow Advance Gate Enforcement**:
  > Strictly hard-blocked by gate `screening_blockers_present`. Minors cannot be scheduled or roomed without verified adult parent/guardian identification and emergency contact.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Calculates chronological age from DOB. If `age < 18` and neither `formData.guardianName` nor `formData.medicalHistory.guardianName` nor `formData.admission.powerOfAttorney` is present with valid contact details, the rule triggers.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Minors seeking cosmetic or aesthetic care lack legal capacity to contract for fee-for-service aesthetic treatments or sign informed procedure consents without an authorized parent or court-appointed legal guardian.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Blocker: halts progression. MedSpa registration cannot be accepted until verified guardian authorization is attached.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Screening Blocker(s) and screening indicators verified in drawer.`

---

### DLP-SCR-04: REG-SCR-04 Blocker — Mateo Rossi (DLP-SCR-04)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **SCREENING BLOCKER (HARD ADVANCE GATE)**
* **Rule ID**: `REG-SCR-04`
* **Card Face Indicator Chip**: `⚠ 1 Screening Blocker(s)`
* **MedSpa Domain**: MedSpa Registration & Legal Identity
* **Category**: Patient Telephony & Direct Contact

#### 1. Scenario Overview
DLP-SCR-04: Missing primary contact phone / emergency phone. Evaluator triggers REG-SCR-04 (Blocker).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Mateo Rossi (DLP-SCR-04)
* **Date of Birth**: `1991-09-12`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for REG-SCR-04"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Missing primary contact telephone number on MedSpa intake
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration Wizard / Front-Desk Intake ➔ Step 1: Personal Details
* **Visible Field Label on Screen**: **"Mobile / Primary Phone Number"**
* **Triggering Data Value on Screen**: `[Blank / Empty]`
* **Programmatic Evaluation Trigger**: `!formData.phone && !formData.phoneNumber && !formData.mobilePhone`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Screening Blocker(s)]` (Red Blocker Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🔴 **⚠ SCREENING BLOCKER** ➔ `REG-SCR-04: Primary contact phone required` — *Missing primary contact phone number. Valid 10-digit phone required for appointment confirmations and emergency reachability.*
* **Workflow Advance Gate Enforcement**:
  > Strictly hard-blocked by gate `screening_blockers_present`. Phone number is mandatory for clinical appointment SMS reminders and peri-procedure complication reachability.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Evaluator checks `phone`, `phoneNumber`, and `mobilePhone`. If all phone fields are blank or contain fewer than 7 valid digits, the rule triggers.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: MedSpa post-treatment follow-up, vascular occlusion checks, procedural appointment reminders, and pre-treatment instructions (e.g., stopping blood thinners, arnica protocols) require direct phone contact.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Blocker: workflow blocked until a reachable telephone number is documented.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Screening Blocker(s) and screening indicators verified in drawer.`

---

### DLP-SCR-05: REG-SCR-05 Blocker — Harper Ellis (DLP-SCR-05)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **SCREENING BLOCKER (HARD ADVANCE GATE)**
* **Rule ID**: `REG-SCR-05`
* **Card Face Indicator Chip**: `⚠ 1 Screening Blocker(s)`
* **MedSpa Domain**: MedSpa Registration & Legal Identity
* **Category**: Physical Domicile & Legal Jurisdiction

#### 1. Scenario Overview
DLP-SCR-05: Incomplete physical address (missing state/ZIP). Evaluator triggers REG-SCR-05 (Blocker).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Harper Ellis (DLP-SCR-05)
* **Date of Birth**: `1987-03-24`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for REG-SCR-05"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Incomplete physical street address (missing state, ZIP code, or street) on registration
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration Wizard / Front-Desk Intake ➔ Step 1: Personal Details
* **Visible Field Label on Screen**: **"State & ZIP Code"**
* **Triggering Data Value on Screen**: `[Blank / Empty] (with Address Line 1 100 Medical Plaza, City Beverly Hills)`
* **Programmatic Evaluation Trigger**: `!formData.state || !formData.zip || !formData.zipCode`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Screening Blocker(s)]` (Red Blocker Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🔴 **⚠ SCREENING BLOCKER** ➔ `REG-SCR-05: Complete physical domicile required` — *Incomplete physical address (missing state/ZIP). Physical domicile required for emergency dispatch and medical licensing jurisdiction.*
* **Workflow Advance Gate Enforcement**:
  > Strictly hard-blocked by gate `screening_blockers_present`. Address integrity is required to establish provider clinical jurisdiction and emergency medical dispatch.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Evaluates `addressLine1`, `city`, `state`, and `zip`. If `state` or `zip` is empty or invalid, the rule triggers.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Required for establishing patient residency jurisdiction, emergency service dispatch, sales tax calculation on retail aesthetic products, and medical board compliance.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Blocker: prevents MedSpa chart creation until complete address is supplied.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Screening Blocker(s) and screening indicators verified in drawer.`

---

### DLP-SCR-06: REG-SCR-18 Blocker — Darius Mercer (DLP-SCR-06)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **SCREENING BLOCKER (HARD ADVANCE GATE)**
* **Rule ID**: `REG-SCR-18`
* **Card Face Indicator Chip**: `⚠ 1 Screening Blocker(s)`
* **MedSpa Domain**: MedSpa Registration & Legal Identity
* **Category**: Statutory Privacy Governance

#### 1. Scenario Overview
DLP-SCR-06: Unsigned HIPAA Privacy Notice acknowledgment. Evaluator triggers REG-SCR-18 (Blocker).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Darius Mercer (DLP-SCR-06)
* **Date of Birth**: `1988-11-22`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for REG-SCR-18"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Unsigned HIPAA Notice of Privacy Practices acknowledgment
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration Wizard / Front-Desk Intake ➔ Step 6: Consents & Agreements
* **Visible Field Label on Screen**: **"I acknowledge receipt of the HIPAA Notice of Privacy Practices (Checkbox & Electronic Signature)"**
* **Triggering Data Value on Screen**: `[ ] Unchecked / Unsigned (hipaaAcknowledgement = false)`
* **Programmatic Evaluation Trigger**: `formData.hipaaAcknowledgement !== true`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Screening Blocker(s)]` (Red Blocker Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🔴 **⚠ SCREENING BLOCKER** ➔ `REG-SCR-18: HIPAA Privacy acknowledgment unsigned` — *Registration submitted with unsigned HIPAA Privacy acknowledgment.*
* **Workflow Advance Gate Enforcement**:
  > Strictly hard-blocked by gate `screening_blockers_present`. Federal statutory privacy compliance requires signed acknowledgment prior to clinical record processing.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Evaluates `formData.hipaaAcknowledgement` or `consents.hipaa`. If false or missing, triggers `REG-SCR-18`.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Even as a cash-pay aesthetic spa, ReCenter Oasis handles protected health information (PHI), clinical photography, and electronic health records governed by Federal HIPAA regulations (45 CFR § 164.520).
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Blocker: prevents onboarding until the HIPAA acknowledgment is signed.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Screening Blocker(s) and screening indicators verified in drawer.`

---

### DLP-SCR-07: REG-SCR-19 Blocker — Nadia Petrova (DLP-SCR-07)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **SCREENING BLOCKER (HARD ADVANCE GATE)**
* **Rule ID**: `REG-SCR-19`
* **Card Face Indicator Chip**: `⚠ 1 Screening Blocker(s)`
* **MedSpa Domain**: MedSpa Registration & Legal Identity
* **Category**: General Aesthetic Treatment Consent

#### 1. Scenario Overview
DLP-SCR-07: Unsigned General Consent to Care & Treatment. Evaluator triggers REG-SCR-19 (Blocker).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Nadia Petrova (DLP-SCR-07)
* **Date of Birth**: `1992-07-14`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for REG-SCR-19"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Unsigned General Consent to Care & Aesthetic Evaluation
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration Wizard / Front-Desk Intake ➔ Step 6: Consents & Agreements
* **Visible Field Label on Screen**: **"General Consent for Outpatient Care & Aesthetic Evaluation (Checkbox & Electronic Signature)"**
* **Triggering Data Value on Screen**: `[ ] Unchecked / Unsigned (treatmentConsent = false, consentToTreat = false)`
* **Programmatic Evaluation Trigger**: `formData.treatmentConsent !== true && formData.consentToTreat !== true`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Screening Blocker(s)]` (Red Blocker Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🔴 **⚠ SCREENING BLOCKER** ➔ `REG-SCR-19: General Consent to Treat unsigned` — *Registration submitted with unsigned General Consent to Treat.*
* **Workflow Advance Gate Enforcement**:
  > Strictly hard-blocked by gate `screening_blockers_present`. Common law and medical licensing require signed general consent prior to any clinical touch or evaluation.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Evaluates `formData.treatmentConsent` or `formData.consentToTreat`. If false or missing, triggers `REG-SCR-19`.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: A signed general consent agreement authorizing physical assessment, skin evaluation, and general outpatient aesthetic care must be executed prior to clinician examination.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Blocker: halts chart establishment until signed general consent is captured.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Screening Blocker(s) and screening indicators verified in drawer.`

---

### DLP-SCR-08: AES-PREGNANCY-CONTRAINDICATION Critical Alert — Elena Rostova (DLP-SCR-08)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `AES-PREGNANCY-CONTRAINDICATION`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Procedural Safety & Absolute Contraindications
* **Category**: Pregnancy / Lactation Neurotoxin Safety

#### 1. Scenario Overview
DLP-SCR-08: Disclosed active pregnancy or breastfeeding. Evaluator triggers AES-PREGNANCY-CONTRAINDICATION (Critical Alert).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Elena Rostova (DLP-SCR-08)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `F`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for AES-PREGNANCY-CONTRAINDICATION"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Disclosed active pregnancy or breastfeeding status booking neurotoxin / aesthetic consultation
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration / Clinical Intake ➔ Step 3: Medical History & Conditions
* **Visible Field Label on Screen**: **"Are you currently pregnant, nursing, or planning pregnancy?"**
* **Triggering Data Value on Screen**: `[x] Yes (Currently pregnant - first trimester, and breastfeeding)`
* **Programmatic Evaluation Trigger**: `formData.pregnant === true || formData.nursing === true || /pregnant|breastfeeding|nursing/i.test(formData.medicalConditions)`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `AES-PREGNANCY-CONTRAINDICATION: Absolute pregnancy/nursing contraindication` — *Patient reported pregnancy or breastfeeding. Elective neurotoxin and cosmetic procedures contraindicated.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Front desk / intake flags chart for immediate practitioner cancellation or conversion to pregnancy-safe prenatal wellness therapies.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Evaluates `formData.pregnant === true` or `formData.nursing === true` or free-text keywords ('pregnant', 'first trimester', 'breastfeeding') in medical conditions while booking aesthetic procedures (e.g., Botox, Dysport, Retinoids).
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Cosmetic neuromodulators (Botox, Xeomin, Daxxify) and active retinoid chemical peels are strictly contraindicated during pregnancy and breastfeeding due to potential fetal toxicity and maternal liability.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Critical Clinical Alert: surfaces prominent warning chip on MedSpa card face; triggers mandatory clinician consultation before any injectable or laser service.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-09: AES-PREGNANCY-SCREEN Safety Gate — Maya Lin (DLP-SCR-09)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **SCREENING BLOCKER (HARD ADVANCE GATE)**
* **Rule ID**: `AES-PREGNANCY-SCREEN`
* **Card Face Indicator Chip**: `⚠ 1 Screening Blocker(s)`
* **MedSpa Domain**: MedSpa Procedural Safety & Absolute Contraindications
* **Category**: Teratogenic Pre-Procedure Pregnancy Screening

#### 1. Scenario Overview
DLP-SCR-09: Female of childbearing potential without documented test. Evaluator triggers AES-PREGNANCY-SCREEN (Safety Gate).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Maya Lin (DLP-SCR-09)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `F`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for AES-PREGNANCY-SCREEN"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Female patient of childbearing potential booking laser resurfacing without documented pregnancy test
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration / Clinical Intake ➔ Step 1: Personal Details & Step 3: Medical History
* **Visible Field Label on Screen**: **"Biological Sex / Gender (`Female`), Date of Birth (`1990-05-15`, Age 36), & Reason for Visit (`Laser resurfacing / Neurotoxin`)"**
* **Triggering Data Value on Screen**: `Gender: Female, Age: 36 (Childbearing Potential), with missing documented pre-procedure pregnancy test`
* **Programmatic Evaluation Trigger**: `isFemale && patAge >= 12 && patAge <= 55 && isCosmeticProcedure && !documentsPresent.includes('pregnancy_test')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Screening Blocker(s)]` (Red Blocker Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🔴 **⚠ SCREENING BLOCKER** ➔ `AES-PREGNANCY-SCREEN: Pregnancy screening required prior to procedure` — *Female patient of childbearing potential undergoing aesthetic/laser/injectable procedure. Negative pregnancy test required prior to treatment.*
* **Workflow Advance Gate Enforcement**:
  > Strictly hard-blocked by gate `screening_blockers_present`. Clinical policy blocks rooming and procedure execution until in-office urine hCG test is completed and negative result filed.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Evaluates female patients aged 12–50 scheduled for teratogenic or high-energy procedures (fractional CO2, ablative laser, oral retinoid therapy) without a verified negative pregnancy test on file.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Deep thermal laser energy, topical prescription anesthetics, and pre/post medications pose risks to early gestation. Negative pregnancy verification is required prior to high-energy aesthetic procedures.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Blocker: blocks clinical procedure clearance until negative pregnancy test is verified and entered.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Screening Blocker(s) and screening indicators verified in drawer.`

---

### DLP-SCR-10: AES-COMORB-NEUROMUSCULAR Critical Alert — Julian Sterling (DLP-SCR-10)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `AES-COMORB-NEUROMUSCULAR`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Procedural Safety & Absolute Contraindications
* **Category**: Neuromuscular Disease Injectable Contraindication

#### 1. Scenario Overview
DLP-SCR-10: History of Myasthenia Gravis / Eaton-Lambert. Evaluator triggers AES-COMORB-NEUROMUSCULAR (Critical Alert).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Julian Sterling (DLP-SCR-10)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for AES-COMORB-NEUROMUSCULAR"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Disclosed history of Myasthenia Gravis, Lambert-Eaton, or ALS booking cosmetic neurotoxin
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration / Clinical Intake ➔ Step 3: Medical History & Conditions
* **Visible Field Label on Screen**: **"Do you have any history of neuromuscular disorders (e.g. Myasthenia Gravis, ALS, Eaton-Lambert syndrome)?"**
* **Triggering Data Value on Screen**: `[x] Yes — Myasthenia Gravis with Requested Service: Botox Neurotoxin Glabella Injection`
* **Programmatic Evaluation Trigger**: `formData.neuromuscularDisorder === true || /myasthenia|als\b|eaton-lambert/i.test(formData.medicalConditions)` while visit is for neurotoxin
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `AES-COMORB-NEUROMUSCULAR: Absolute neurotoxin contraindication` — *Patient reported history of Myasthenia Gravis or ALS seeking Neurotoxin. Contraindication check required.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Immediate clinician review required; neuromuscular junction disorders carry black-box FDA contraindications for botulinum toxins due to risk of generalized weakness or respiratory distress.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Evaluates `formData.neuromuscularDisorder === true` or text matches for 'Myasthenia Gravis', 'Lambert-Eaton', or 'motor neuropathy' in medical history.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Botulinum toxin inhibits presynaptic acetylcholine release. In patients with neuromuscular junction disorders, cosmetic neurotoxin can precipitate generalized muscle weakness, ptosis, dysphagia, or systemic toxicity.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Critical Clinical Alert: flags absolute contraindication for botulinum toxin therapy on the MedSpa card.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-11: AES-ISOTRETINOIN-DEFER Safety Gate — Brianna Brooks (DLP-SCR-11)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **SCREENING BLOCKER (HARD ADVANCE GATE)**
* **Rule ID**: `AES-ISOTRETINOIN-DEFER`
* **Card Face Indicator Chip**: `⚠ 1 Screening Blocker(s)`
* **MedSpa Domain**: MedSpa Procedural Safety & Absolute Contraindications
* **Category**: Isotretinoin Laser Resurfacing Deferral

#### 1. Scenario Overview
DLP-SCR-11: Oral Isotretinoin/Accutane use within past 12 mo. Evaluator triggers AES-ISOTRETINOIN-DEFER (Safety Gate).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Brianna Brooks (DLP-SCR-11)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `F`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for AES-ISOTRETINOIN-DEFER"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Oral Isotretinoin (Accutane) therapy within the preceding 6–12 months booking laser resurfacing
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration / Clinical Intake ➔ Step 4: Medications & Skincare History
* **Visible Field Label on Screen**: **"Have you used oral Accutane (Isotretinoin) within the last 12 months?"**
* **Triggering Data Value on Screen**: `[x] Yes — Accutane 40mg daily (< 6 months ago) with Requested Service: Full Face Fractional CO2 Laser Resurfacing`
* **Programmatic Evaluation Trigger**: `formData.isotretinoin === true || /accutane|isotretinoin/i.test(formData.medications)` while visit is for laser/peel
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Screening Blocker(s)]` (Red Blocker Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🔴 **⚠ SCREENING BLOCKER** ➔ `AES-ISOTRETINOIN-DEFER: 12-month laser/peel deferral gate` — *Patient disclosed oral Accutane / Isotretinoin use (< 12 mo). Deferral gate required prior to laser/peel.*
* **Workflow Advance Gate Enforcement**:
  > Strictly hard-blocked by gate `screening_blockers_present`. Laser and chemical resurfacing strictly prohibited for 12 months post-isotretinoin due to risk of atypical hypertrophic scarring and impaired re-epithelialization.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Evaluates `formData.isotretinoin === true` or prescription history matching 'Accutane', 'Isotretinoin', 'Claravis', or 'Absorica' within 12 months for laser resurfacing or deep dermabrasion visits.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Systemic isotretinoin inhibits pilosebaceous re-epithelialization and wound healing, predisposing patients to hypertrophic scarring, keloids, and delayed healing after ablative or non-ablative laser resurfacing.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Blocker: procedure must be deferred until 6–12 month clearance window has elapsed.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Screening Blocker(s) and screening indicators verified in drawer.`

---

### DLP-SCR-12: AES-PERIORAL-HERPES-PROPHYLAXIS Clinical Alert — Gemma Sinclair (DLP-SCR-12)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `AES-PERIORAL-HERPES-PROPHYLAXIS`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Procedural Safety & Infection Prevention
* **Category**: Herpes Labialis (Cold Sore) Prophylaxis

#### 1. Scenario Overview
DLP-SCR-12: History of HSV-1 / recurrent cold sores. Evaluator triggers AES-PERIORAL-HERPES-PROPHYLAXIS (Clinical Alert).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Gemma Sinclair (DLP-SCR-12)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `F`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for AES-PERIORAL-HERPES-PROPHYLAXIS"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: History of recurrent HSV-1 / cold sores booking lip filler or perioral resurfacing
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration / Clinical Intake ➔ Step 3: Medical History & Conditions
* **Visible Field Label on Screen**: **"Do you have a history of cold sores, fever blisters, or oral Herpes Simplex (HSV-1)?"**
* **Triggering Data Value on Screen**: `[x] Yes — Recurrent herpes labialis (cold sores) with Requested Service: Juvederm Lip Filler Augmentation`
* **Programmatic Evaluation Trigger**: `formData.coldSores === true || /cold sore|hsv|herpes simplex/i.test(formData.medicalHistory)` while visit is for lip/perioral filler
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `AES-PERIORAL-HERPES-PROPHYLAXIS: Antiviral prophylaxis check` — *Patient disclosed history of HSV-1 / cold sores prior to Lip Filler. Antiviral prophylaxis check indicated.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Aesthetic provider must confirm or prescribe oral antiviral prophylaxis (e.g., Valacyclovir 1g) prior to perioral needle instrumentation to prevent explosive herpes outbreaks.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Evaluates `formData.coldSores === true` or text matches for 'HSV', 'herpes labialis', or 'cold sores' when scheduled for perioral dermal fillers, lip augmentation, or fractional laser.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Direct mechanical needle trauma and thermal laser energy trigger viral reactivation along the trigeminal nerve. Pre-procedure oral antiviral prophylaxis (Valacyclovir) is required to prevent widespread facial herpes eruption and scarring.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: prompts clinician to prescribe prophylactic antiviral regimen prior to procedure.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-13: AES-ALLERGY-LIDOCAINE-HYALURONATE Safety Gate — Katarina Dahl (DLP-SCR-13)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **SCREENING BLOCKER (HARD ADVANCE GATE)**
* **Rule ID**: `AES-ALLERGY-LIDOCAINE-HYALURONATE`
* **Card Face Indicator Chip**: `⚠ 1 Screening Blocker(s)`
* **MedSpa Domain**: MedSpa Procedural Safety & Absolute Contraindications
* **Category**: Local Anesthetic Allergy Gate

#### 1. Scenario Overview
DLP-SCR-13: Documented Lidocaine / local amide anesthetic allergy. Evaluator triggers AES-ALLERGY-LIDOCAINE-HYALURONATE (Safety Gate).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Katarina Dahl (DLP-SCR-13)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `F`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for AES-ALLERGY-LIDOCAINE-HYALURONATE"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Documented Lidocaine or amide local anesthetic allergy booking dermal fillers
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration / Clinical Intake ➔ Step 5: Allergies & Adverse Reactions
* **Visible Field Label on Screen**: **"Known Drug Allergies & Reactions"**
* **Triggering Data Value on Screen**: `Lidocaine (anaphylactoid reaction to amide local anesthetics) with Requested Service: Cheek and Midface Dermal Filler`
* **Programmatic Evaluation Trigger**: `/lidocaine|xylocaine|amide/i.test(formData.allergies)` while booking dermal filler
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Screening Blocker(s)]` (Red Blocker Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🔴 **⚠ SCREENING BLOCKER** ➔ `AES-ALLERGY-LIDOCAINE-HYALURONATE: Non-lidocaine filler required` — *Documented Lidocaine / Amide local anesthetic allergy. Non-lidocaine filler required.*
* **Workflow Advance Gate Enforcement**:
  > Strictly hard-blocked by gate `screening_blockers_present`. Common pre-mixed hyaluronic acid fillers (containing 0.3% lidocaine) are strictly blocked; provider must verify un-adulterated, preservative-free alternatives.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Evaluates `formData.allergies` containing 'lidocaine', 'xylocaine', 'amide anesthetic', or adverse reaction to dental numbing.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Virtually all modern cosmetic dermal fillers (Juvederm, Restylane, RHA) are premixed with 0.3% lidocaine. Injecting a lidocaine-allergic patient can trigger anaphylaxis, severe angioedema, or airway compromise.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Blocker: strictly gates treatment until non-lidocaine product alternatives or preservative-free formulas are confirmed.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Screening Blocker(s) and screening indicators verified in drawer.`

---

### DLP-SCR-14: AES-KELOID-RESURFACING-RISK Safety Gate — Marcus Vance (DLP-SCR-14)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **SCREENING BLOCKER (HARD ADVANCE GATE)**
* **Rule ID**: `AES-KELOID-RESURFACING-RISK`
* **Card Face Indicator Chip**: `⚠ 1 Screening Blocker(s)`
* **MedSpa Domain**: MedSpa Procedural Safety & Absolute Contraindications
* **Category**: Keloid & Hypertrophic Scarring Gate

#### 1. Scenario Overview
DLP-SCR-14: History of keloids / hypertrophic scarring. Evaluator triggers AES-KELOID-RESURFACING-RISK (Safety Gate).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Marcus Vance (DLP-SCR-14)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for AES-KELOID-RESURFACING-RISK"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: History of keloids or abnormal scarring booking laser resurfacing or microneedling
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration / Clinical Intake ➔ Step 3: Medical History & Conditions
* **Visible Field Label on Screen**: **"Do you have a personal or family history of keloid scars or hypertrophic scarring?"**
* **Triggering Data Value on Screen**: `[x] Yes — History of keloid scarring after minor cuts with Requested Service: Microneedling / Laser Resurfacing`
* **Programmatic Evaluation Trigger**: `formData.keloids === true || /keloid|hypertrophic scar/i.test(formData.medicalConditions)`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Screening Blocker(s)]` (Red Blocker Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🔴 **⚠ SCREENING BLOCKER** ➔ `AES-KELOID-RESURFACING-RISK: Keloid & hypertrophic scarring gate` — *History of keloids / hypertrophic scarring. Safety gate required prior to tissue-ablating or collagen-inducing procedures.*
* **Workflow Advance Gate Enforcement**:
  > Strictly hard-blocked by gate `screening_blockers_present`. Invasive resurfacing and deep collagen induction halted until formal physician risk counseling and signed scar disclosure are completed.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Evaluates `formData.keloids === true` or free text matching 'keloid', 'hypertrophic scar' for visits involving skin ablation, RF microneedling, or invasive incisions.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Collagen-stimulating or tissue-ablating MedSpa treatments risk triggering severe, irreversible keloidal scar overgrowth in genetically susceptible patients.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Blocker: requires staff/clinician review and documented risk counseling before scheduling collagen-inducing procedures.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Screening Blocker(s) and screening indicators verified in drawer.`

---

### DLP-SCR-15: AES-FITZPATRICK-REQUIRED Pre-Op Gate — Devon Chen (DLP-SCR-15)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **SCREENING BLOCKER (HARD ADVANCE GATE)**
* **Rule ID**: `AES-FITZPATRICK-REQUIRED`
* **Card Face Indicator Chip**: `⚠ 1 Screening Blocker(s)`
* **MedSpa Domain**: MedSpa Optical & Laser Safety
* **Category**: Fitzpatrick Skin Phototype Baseline Gate

#### 1. Scenario Overview
DLP-SCR-15: Missing Fitzpatrick skin type baseline. Evaluator triggers AES-FITZPATRICK-REQUIRED (Pre-Op Gate).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Devon Chen (DLP-SCR-15)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for AES-FITZPATRICK-REQUIRED"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Missing baseline Fitzpatrick Skin Phototype (I–VI) prior to laser / energy device treatment
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Clinical Intake & Pre-Procedure Charting ➔ Skin Evaluation Section
* **Visible Field Label on Screen**: **"Fitzpatrick Skin Phototype (Scale I–VI)"**
* **Triggering Data Value on Screen**: `[Unassessed / Blank] (skin.fitzpatrick === null) for scheduled laser/energy device appointment`
* **Programmatic Evaluation Trigger**: `missing(skin.fitzpatrick) && serviceCategory.includes('laser')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Screening Blocker(s)]` (Red Blocker Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🔴 **⚠ SCREENING BLOCKER** ➔ `AES-FITZPATRICK-REQUIRED: Fitzpatrick phototype baseline gate` — *Missing Fitzpatrick skin type baseline. Objective skin phototype classification required before laser device selection.*
* **Workflow Advance Gate Enforcement**:
  > Strictly hard-blocked by gate `screening_blockers_present`. Energy device treatments cannot proceed without objective Fitzpatrick phototyping to calibrate fluence, wavelength, and pulse width.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Evaluates `formData.fitzpatrickType` or `intake.fitzpatrickType`. If absent or unrecorded for laser, intense pulsed light (IPL), or chemical peel visits.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Laser wavelength, fluence, and pulse width settings depend entirely on melanin density and erythema response. Operating cosmetic lasers without documented Fitzpatrick classification creates extreme risk of epidermal burns.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Blocker: pre-op laser workflow is gated until photographic or in-person Fitzpatrick classification is documented.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Screening Blocker(s) and screening indicators verified in drawer.`

---

### DLP-SCR-16: AES-FITZPATRICK-PIGMENT Safety Gate — Amara Okafor (DLP-SCR-16)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **SCREENING BLOCKER (HARD ADVANCE GATE)**
* **Rule ID**: `AES-FITZPATRICK-PIGMENT`
* **Card Face Indicator Chip**: `⚠ 1 Screening Blocker(s)`
* **MedSpa Domain**: MedSpa Optical & Laser Safety
* **Category**: High Melanin Phototype Laser Risk

#### 1. Scenario Overview
DLP-SCR-16: Fitzpatrick skin type V–VI undergoing laser. Evaluator triggers AES-FITZPATRICK-PIGMENT (Safety Gate).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Amara Okafor (DLP-SCR-16)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for AES-FITZPATRICK-PIGMENT"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Fitzpatrick skin phototype V or VI scheduled for energetic laser resurfacing
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Clinical Intake & Pre-Procedure Charting ➔ Skin Evaluation Section
* **Visible Field Label on Screen**: **"Fitzpatrick Skin Phototype"**
* **Triggering Data Value on Screen**: `Phototype V (or Phototype VI) scheduled for short-wavelength laser resurfacing (e.g. 755nm / 532nm)`
* **Programmatic Evaluation Trigger**: `(skin.fitzpatrick === 'V' || skin.fitzpatrick === 'VI') && serviceCategory.includes('laser')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Screening Blocker(s)]` (Red Blocker Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🔴 **⚠ SCREENING BLOCKER** ➔ `AES-FITZPATRICK-PIGMENT: High melanin phototype laser risk` — *Fitzpatrick skin type V–VI undergoing laser. Wavelength and spot size parameter gate required to avoid post-inflammatory hyperpigmentation (PIH) or thermal burns.*
* **Workflow Advance Gate Enforcement**:
  > Strictly hard-blocked by gate `screening_blockers_present`. Advanced laser safety gate enforces long-pulsed Nd:YAG (1064nm) selection and test spots before full-area laser delivery.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Matches `fitzpatrickType` in `['V', 'VI']` scheduled for ablative laser resurfacing or non-safe IPL wavelengths.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Epidermal melanin competes with target chromophores. In skin types V–VI, inappropriate laser wavelengths cause severe thermal necrosis, post-inflammatory hyperpigmentation (PIH), or permanent hypopigmentation.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Blocker: blocks default laser scheduling until Nd:YAG 1064nm or non-optical safe protocols are explicitly approved.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Screening Blocker(s) and screening indicators verified in drawer.`

---

### DLP-SCR-17: AES-HIGH-RISK-ANATOMY Critical Safety — Sophia Valenti (DLP-SCR-17)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `AES-HIGH-RISK-ANATOMY`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Injectable Vascular Safety
* **Category**: High-Risk Facial Vascular Anatomy

#### 1. Scenario Overview
DLP-SCR-17: Injection planned in high-risk vascular territory. Evaluator triggers AES-HIGH-RISK-ANATOMY (Critical Safety).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Sophia Valenti (DLP-SCR-17)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `F`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for AES-HIGH-RISK-ANATOMY"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Soft tissue filler injection planned in high-risk facial vascular danger zones
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Aesthetic Consultation / Procedure Plan ➔ Anatomical Mapping Section
* **Visible Field Label on Screen**: **"Planned Injection Area / Facial Anatomical Zone"**
* **Triggering Data Value on Screen**: `Glabella / Nose / Piriform Aperture / Tear Trough (Facial vascular danger zones)`
* **Programmatic Evaluation Trigger**: `injection.area in ['glabella', 'nasal_dorsum', 'alar_groove', 'tear_trough', 'temple']`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `AES-HIGH-RISK-ANATOMY: High-risk facial vascular anatomy` — *Injection planned in high-risk vascular territory. Strict aspiration and micro-cannula technique advisory active to prevent vascular occlusion.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Prompts injector with vascular anatomy safety checklist (blunt cannula recommendation, low-pressure micro-bolus injection, aspiration, visual monitoring).

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Evaluates appointment or intake area of interest containing 'glabella', 'nasal dorsum', 'alar rim', 'temple', or 'forehead'.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: These zones contain terminal branches of ophthalmic and internal carotid arteries (supratrochlear, supraorbital, angular arteries) with direct pathway to retrograde embolization, retinal artery occlusion, and permanent blindness.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Critical Safety Alert: mandates blunt micro-cannula use, slow low-pressure injection, and emergency hyaluronidase readiness.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-18: AES-FILLER-DISCLOSURE Legal / Safety — Liam Gallagher (DLP-SCR-18)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `AES-FILLER-DISCLOSURE`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Statutory Informed Consent
* **Category**: Vascular Occlusion & Necrosis Disclosure

#### 1. Scenario Overview
DLP-SCR-18: Dermal filler planned without vascular disclosure. Evaluator triggers AES-FILLER-DISCLOSURE (Legal / Safety).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Liam Gallagher (DLP-SCR-18)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for AES-FILLER-DISCLOSURE"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Dermal filler appointment lacking specialized vascular occlusion & necrosis statutory disclosure
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration / Consents & Agreements ➔ Step 6: Consents
* **Visible Field Label on Screen**: **"Dermal Filler Vascular Occlusion, Skin Necrosis & Blindness Disclosure"**
* **Triggering Data Value on Screen**: `[ ] Unchecked / Unsigned while booking dermal filler`
* **Programmatic Evaluation Trigger**: `!formData.vascularOcclusionDisclosureSigned && serviceCategory.includes('filler')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `AES-FILLER-DISCLOSURE: Dermal filler vascular disclosure` — *Dermal filler planned without signed vascular disclosure. Statutory disclosure of occlusion, necrosis, and visual loss risks required.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Front desk / chairside staff must execute specialized vascular necrosis disclosure before patient enters treatment room.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Detects filler service code (`AES-FILLER`) where consent package lacks specific vascular occlusion, tissue necrosis, and visual loss disclosure addenda.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Aesthetic malpractice standards mandate that patients receive explicit written disclosure of rare but catastrophic complications (ischemia, skin necrosis, stroke, visual loss) prior to dermal filler injection.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: prompts staff to append specialized vascular disclosure to electronic consent packet.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-19: AES-FILLER-REVERSAL-READINESS Safety Gate — Natalie Cruz (DLP-SCR-19)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **SCREENING BLOCKER (HARD ADVANCE GATE)**
* **Rule ID**: `AES-FILLER-REVERSAL-READINESS`
* **Card Face Indicator Chip**: `⚠ 1 Screening Blocker(s)`
* **MedSpa Domain**: MedSpa Emergency Preparedness
* **Category**: Hyaluronidase Reversal Kit Verification

#### 1. Scenario Overview
DLP-SCR-19: Dermal filler scheduled without reversal verification. Evaluator triggers AES-FILLER-REVERSAL-READINESS (Safety Gate).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Natalie Cruz (DLP-SCR-19)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `F`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for AES-FILLER-REVERSAL-READINESS"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Dermal filler appointment without verified in-clinic unexpired hyaluronidase stock
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Pre-Procedure Clinical Safety Check ➔ Practice Emergency Readiness
* **Visible Field Label on Screen**: **"Emergency Hyaluronidase Reversal Kit Verified on Premises"**
* **Triggering Data Value on Screen**: `[Unverified / Missing Kit Confirmation] (emergencyKit.hyaluronidaseVerified === false)`
* **Programmatic Evaluation Trigger**: `serviceCategory.includes('filler') && !practiceStatus.hyaluronidaseVerified`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Screening Blocker(s)]` (Red Blocker Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🔴 **⚠ SCREENING BLOCKER** ➔ `AES-FILLER-REVERSAL-READINESS: Hyaluronidase reversal kit verification` — *Dermal filler scheduled without verified unexpired hyaluronidase reversal kit on site. Treatment blocked until kit is verified.*
* **Workflow Advance Gate Enforcement**:
  > Strictly hard-blocked by gate `screening_blockers_present`. Practice safety policy halts filler administration until minimum 1,500 units of unexpired hyaluronidase and diluent are physically logged.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Evaluates hyaluronic acid dermal filler scheduling against MedSpa inventory verification for unexpired hyaluronidase (Hylenex / Amphadase) stock.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Any facility injecting hyaluronic acid fillers must maintain immediate chairside access to at least 1500–3000 IU of active, unexpired hyaluronidase to dissolve intravascular filler in the event of an acute vascular occlusion.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Blocker: gates clinical injection release until reversal medication stock is verified.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Screening Blocker(s) and screening indicators verified in drawer.`

---

### DLP-SCR-20: AES-BEFORE-PHOTOS Pre-Op Gate — Christian Bale (DLP-SCR-20)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **SCREENING BLOCKER (HARD ADVANCE GATE)**
* **Rule ID**: `AES-BEFORE-PHOTOS`
* **Card Face Indicator Chip**: `⚠ 1 Screening Blocker(s)`
* **MedSpa Domain**: MedSpa Clinical Documentation Governance
* **Category**: Standardized Baseline Clinical Photography

#### 1. Scenario Overview
DLP-SCR-20: Missing standardized baseline pre-procedure photos. Evaluator triggers AES-BEFORE-PHOTOS (Pre-Op Gate).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Christian Bale (DLP-SCR-20)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for AES-BEFORE-PHOTOS"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Missing standardized pre-procedure baseline photographs prior to aesthetic treatment
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Clinical Charting ➔ Photography & Baseline Documentation Tab
* **Visible Field Label on Screen**: **"Pre-Procedure Clinical Photographs (5 Standardized Views)"**
* **Triggering Data Value on Screen**: `0 Photographs Uploaded (documentsPresent.filter(d => d === 'photo_before').length === 0)`
* **Programmatic Evaluation Trigger**: `missing(photo.before) && procedurePhase === 'pre_treatment'`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Screening Blocker(s)]` (Red Blocker Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🔴 **⚠ SCREENING BLOCKER** ➔ `AES-BEFORE-PHOTOS: Standardized baseline clinical photography` — *Missing standardized baseline pre-procedure photos. High-resolution frontal, oblique, and lateral views required before procedure execution.*
* **Workflow Advance Gate Enforcement**:
  > Strictly hard-blocked by gate `screening_blockers_present`. Clinical governance mandates before-photos prior to cosmetic needle insertion or laser emission.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Checks patient chart media store for standardized 5-angle photographic series (`before` views) prior to cosmetic injection or surgery.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Pre-procedure medical photography establishes anatomical baseline, documents pre-existing asymmetry, protects against medicolegal disputes, and validates aesthetic outcomes.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Blocker: gates provider treatment tab until baseline photographs are uploaded and verified.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Screening Blocker(s) and screening indicators verified in drawer.`

---

### DLP-SCR-21: AES-CONSENT-CURRENT Legal Gate — Sierra Washington (DLP-SCR-21)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **SCREENING BLOCKER (HARD ADVANCE GATE)**
* **Rule ID**: `AES-CONSENT-CURRENT`
* **Card Face Indicator Chip**: `⚠ 1 Screening Blocker(s)`
* **MedSpa Domain**: MedSpa Statutory Informed Consent
* **Category**: Annual Procedure Consent Currency

#### 1. Scenario Overview
DLP-SCR-21: Procedure consent unsigned or older than 12 months. Evaluator triggers AES-CONSENT-CURRENT (Legal Gate).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Sierra Washington (DLP-SCR-21)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `F`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for AES-CONSENT-CURRENT"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Procedure-specific informed consent is missing, unsigned, or older than 12 months
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Patient Chart ➔ Consents & Legal Agreements Tab
* **Visible Field Label on Screen**: **"Procedure-Specific Informed Consent Currency (Valid 12 Months)"**
* **Triggering Data Value on Screen**: `Last signed: > 365 days ago (or [Unsigned])`
* **Programmatic Evaluation Trigger**: `consentAgeDays > 365 || !consent.current`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Screening Blocker(s)]` (Red Blocker Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🔴 **⚠ SCREENING BLOCKER** ➔ `AES-CONSENT-CURRENT: Annual procedure consent currency` — *Procedure consent unsigned or older than 12 months. Fresh annual re-consent required.*
* **Workflow Advance Gate Enforcement**:
  > Strictly hard-blocked by gate `screening_blockers_present`. System expires procedure consents after 365 days; annual digital re-signature required before treatment.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Evaluates date of last signed procedure consent against current encounter date. If `timeElapsed > 365 days` or status is unexecuted.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Informed consent decays over time as medical history, risks, and procedural techniques evolve. Re-execution is legally required annually.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Blocker: halts patient rooming and treatment administration until current consent is signed.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Screening Blocker(s) and screening indicators verified in drawer.`

---

### DLP-SCR-22: SAFE-ALLERGY-DOCUMENTED Clinical Safety — Ethan Hunt (DLP-SCR-22)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `SAFE-ALLERGY-DOCUMENTED`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Clinical Intake & Safety Surveillance
* **Category**: Allergy Profile Documentation

#### 1. Scenario Overview
DLP-SCR-22: No allergy status documented in chart. Evaluator triggers SAFE-ALLERGY-DOCUMENTED (Clinical Safety).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Ethan Hunt (DLP-SCR-22)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for SAFE-ALLERGY-DOCUMENTED"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: No allergy status documented in MedSpa chart (Unassessed Allergy Profile)
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration / Clinical Intake ➔ Step 5: Allergies & Adverse Reactions
* **Visible Field Label on Screen**: **"Known Drug Allergies & No Known Drug Allergies (NKDA)"**
* **Triggering Data Value on Screen**: `[Both fields unassessed / blank] (No allergies listed and NKDA checkbox unselected)`
* **Programmatic Evaluation Trigger**: `missing(allergies.assessed) && !formData.allergies && !formData.nkda`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `SAFE-ALLERGY-DOCUMENTED: Allergy profile documentation` — *No allergy status documented in chart. Explicit allergy assessment or NKDA documentation required before clinical encounter.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Prescribing safety gate prompts clinician to document allergy reconciliation before finalizing treatment note.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Evaluates chart allergy table and intake questionnaire. If no allergies are entered and `noKnownAllergies` (NKDA) is unconfirmed.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Aesthetic procedures utilize topical numbing agents, antiseptics (chlorhexidine, iodine), post-procedure topicals, and injectables. Administering treatments without documented allergy review risks acute allergic reactions.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: flags chart to staff to perform formal allergy reconciliation at front desk or intake.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-23: MED-ANTICOAG-NSAID Clinical Alert — Robert Langdon (DLP-SCR-23)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `MED-ANTICOAG-NSAID`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Clinical Intake & Safety Surveillance
* **Category**: Anticoagulant & Antiplatelet Bleeding Risk

#### 1. Scenario Overview
DLP-SCR-23: Patient taking Eliquis / Plavix / high-dose NSAID. Evaluator triggers MED-ANTICOAG-NSAID (Clinical Alert).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Robert Langdon (DLP-SCR-23)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for MED-ANTICOAG-NSAID"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Patient actively taking anticoagulants, antiplatelets, or high-dose NSAIDs
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration / Clinical Intake ➔ Step 4: Medications & Skincare History
* **Visible Field Label on Screen**: **"Current Medications & Over-the-Counter Drugs"**
* **Triggering Data Value on Screen**: `Aspirin 81mg daily; Ibuprofen 400mg PRN; Naproxen (Antiplatelet / NSAID use)`
* **Programmatic Evaluation Trigger**: `/aspirin|ibuprofen|advil|aleve|naproxen|plavix|clopidogrel|eliquis|xarelto/i.test(formData.medications)`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `MED-ANTICOAG-NSAID: Anticoagulant & antiplatelet bleeding risk` — *Patient taking anticoagulants/NSAIDs prior to cosmetic injectable. Elevated hematoma and bruising risk advisory active.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Alerts injector to use prolonged local compression, smaller gauge needles, and provide post-procedure bruising expectations.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Cross-references active medication list for anticoagulants (Eliquis, Xarelto, Warfarin, Plavix, Aspirin, Ibuprofen, Fish Oil).
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Blood thinners dramatically increase needle/cannula bruising, extensive ecchymosis, hematoma formation, and swelling, compromising cosmetic results and prolonging social downtime.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: prompts clinician to assess peri-procedural bruising risk and consider holding guidance.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-24: AES-GFE-MISSING Regulatory Gate — Olivia Wilde (DLP-SCR-24)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **SCREENING BLOCKER (HARD ADVANCE GATE)**
* **Rule ID**: `AES-GFE-MISSING`
* **Card Face Indicator Chip**: `⚠ 1 Screening Blocker(s)`
* **MedSpa Domain**: MedSpa Regulatory Compliance & Supervision
* **Category**: Mandatory Good Faith Exam (GFE) Gate

#### 1. Scenario Overview
DLP-SCR-24: No active Good Faith Exam (GFE) on file. Evaluator triggers AES-GFE-MISSING (Regulatory Gate).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Olivia Wilde (DLP-SCR-24)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for AES-GFE-MISSING"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: No active Good Faith Exam (GFE) on file for MedSpa patient prior to RN/esthetician treatment
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Patient Chart ➔ Good Faith Exam (GFE) / Regulatory Clearance Section
* **Visible Field Label on Screen**: **"Documented In-Person / Synchronous Telehealth Good Faith Exam (GFE)"**
* **Triggering Data Value on Screen**: `[None on file] (!gfe.completed)`
* **Programmatic Evaluation Trigger**: `isMedSpa && missing(doc_good_faith_exam_cf)`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Screening Blocker(s)]` (Red Blocker Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🔴 **⚠ SCREENING BLOCKER** ➔ `AES-GFE-MISSING: Mandatory Good Faith Exam (GFE) gate` — *No active Good Faith Exam on file. State statutory compliance mandates an initial evaluation by Physician/NP/PA prior to RN injectable treatment.*
* **Workflow Advance Gate Enforcement**:
  > Strictly hard-blocked by gate `screening_blockers_present`. Registered nurses cannot treat without documented GFE by licensed medical provider.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Evaluates state-mandated GFE record in `clinical_treatment_line` or `documentation_recommendation`. Triggers if no physician/NP/PA exam has occurred within 12 months.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: State medical board corporate practice of medicine regulations require an in-person or telehealth face-to-face physician or advanced practice provider (NP/PA) Good Faith Exam before delegating aesthetic procedures to nurses or estheticians.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Blocker: delegable aesthetic procedures cannot be performed until licensed clinician GFE is completed.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Screening Blocker(s) and screening indicators verified in drawer.`

---

### DLP-SCR-25: AES-GFE-SCOPE Regulatory Gate — Lucas Scott (DLP-SCR-25)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **SCREENING BLOCKER (HARD ADVANCE GATE)**
* **Rule ID**: `AES-GFE-SCOPE`
* **Card Face Indicator Chip**: `⚠ 1 Screening Blocker(s)`
* **MedSpa Domain**: MedSpa Regulatory Compliance & Supervision
* **Category**: GFE Modality Scope Alignment

#### 1. Scenario Overview
DLP-SCR-25: Requested procedure exceeds scope of existing GFE. Evaluator triggers AES-GFE-SCOPE (Regulatory Gate).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Lucas Scott (DLP-SCR-25)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for AES-GFE-SCOPE"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Requested MedSpa service exceeds the authorized modality scope of the active GFE
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Patient Chart ➔ Good Faith Exam (GFE) Section
* **Visible Field Label on Screen**: **"Approved GFE Modalities & Clinical Scope"**
* **Triggering Data Value on Screen**: `GFE on file covers Neuromodulators Only, but scheduled visit is for Ablative CO2 Laser & Deep Dermal Fillers`
* **Programmatic Evaluation Trigger**: `gfe.approvedModalities.indexOf(requestedModality) === -1`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Screening Blocker(s)]` (Red Blocker Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🔴 **⚠ SCREENING BLOCKER** ➔ `AES-GFE-SCOPE: GFE modality scope alignment` — *Requested procedure exceeds scope of existing GFE. Supplemental provider examination required for newly requested modality.*
* **Workflow Advance Gate Enforcement**:
  > Strictly hard-blocked by gate `screening_blockers_present`. GFE authorization is modality-specific; provider must expand GFE scope before nurse administration.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Compares current visit service modality against `gfe.scopeGrants`. Triggers if the current modality (e.g., ablative laser) is not authorized in the existing GFE scope.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: A Good Faith Exam clearing a patient solely for neuromodulators does not legally grant clearance for high-powered ablative lasers, radiofrequency microneedling, or deep chemical peels.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Blocker: blocks treatment execution until GFE scope amendment is signed by supervising provider.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Screening Blocker(s) and screening indicators verified in drawer.`

---

### DLP-SCR-26: AES-GLABELLA-PTOSIS-RISK Clinical Safety — Natasha Romanoff (DLP-SCR-26)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `AES-GLABELLA-PTOSIS-RISK`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Anatomical Safety & Patient Selection
* **Category**: Pre-Existing Eyelid Ptosis & Brow Laxity

#### 1. Scenario Overview
DLP-SCR-26: Glabellar treatment with pre-existing lid laxity / ptosis. Evaluator triggers AES-GLABELLA-PTOSIS-RISK (Clinical Safety).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Natasha Romanoff (DLP-SCR-26)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for AES-GLABELLA-PTOSIS-RISK"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Pre-existing eyelid ptosis or severe skin laxity prior to glabellar/forehead neurotoxin
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Clinical Intake ➔ Step 3: Medical History & Facial Assessment
* **Visible Field Label on Screen**: **"History of Eyelid Droop (Ptosis), Brow Heaviness, or Prior Eye Surgery"**
* **Triggering Data Value on Screen**: `[x] Yes — Pre-existing left upper eyelid ptosis and mild brow dermatochalasis`
* **Programmatic Evaluation Trigger**: `formData.eyelidPtosis === true || /ptosis|blepharoplasty|brow droop/i.test(formData.medicalHistory)` with visit for upper face neurotoxin
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `AES-GLABELLA-PTOSIS-RISK: Pre-existing eyelid ptosis & brow laxity` — *Glabellar treatment with pre-existing lid laxity / ptosis. High risk of post-injection eyelid or eyebrow ptosis. Micro-dosing protocol indicated.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Advises injector to place neurotoxin injections at least 1-1.5cm above superior orbital rim and reduce frontalis dosing.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Evaluates intake answers indicating pre-existing lid droop, myasthenia, or excessive brow descent undergoing upper-face botulinum toxin.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Treating the frontalis or glabella in patients with compensatory brow elevation or subclinical ptosis risks precipitating overt functional blepharoptosis.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: recommends baseline margin reflex distance (MRD-1) measurement and conservative dosing.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-27: AES-MINOR-GUARDIAN-CONSENT Legal Gate — Hailey Bieber (DLP-SCR-27)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **SCREENING BLOCKER (HARD ADVANCE GATE)**
* **Rule ID**: `AES-MINOR-GUARDIAN-CONSENT`
* **Card Face Indicator Chip**: `⚠ 1 Screening Blocker(s)`
* **MedSpa Domain**: MedSpa Registration & Legal Identity
* **Category**: Minor Elective Cosmetic Procedure Authorization

#### 1. Scenario Overview
DLP-SCR-27: Cosmetic treatment in minor under 18. Evaluator triggers AES-MINOR-GUARDIAN-CONSENT (Legal Gate).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Hailey Bieber (DLP-SCR-27)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for AES-MINOR-GUARDIAN-CONSENT"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Elective cosmetic procedure requested for minor patient under age 18
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration / Consents ➔ Step 6: Consents & Agreements
* **Visible Field Label on Screen**: **"Parental / Legal Guardian Consent for Minor Elective Aesthetic Treatment"**
* **Triggering Data Value on Screen**: `[ ] Unsigned / Blank for patient Age 17 booking elective cosmetic procedure`
* **Programmatic Evaluation Trigger**: `patientAge < 18 && !consent.minorCosmeticSigned`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Screening Blocker(s)]` (Red Blocker Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🔴 **⚠ SCREENING BLOCKER** ➔ `AES-MINOR-GUARDIAN-CONSENT: Minor elective cosmetic procedure authorization` — *Cosmetic treatment in minor under 18 without signed guardian aesthetic consent. Statutory prohibition on elective procedures without parental sign-off.*
* **Workflow Advance Gate Enforcement**:
  > Strictly hard-blocked by gate `screening_blockers_present`. Underage elective cosmetic procedures without in-person parental co-signature are strictly prohibited.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Patient age < 18 scheduled for elective non-reconstructive aesthetic treatment.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Elective cosmetic procedures on minors require heightened scrutiny, in-person parental consultation, and statutory guardian co-signatures.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Blocker: requires in-person guardian presence and executed minor cosmetic consent.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Screening Blocker(s) and screening indicators verified in drawer.`

---

### DLP-SCR-28: AES-INJECTABLE-ANTICOAGULANT-BRUISING Clinical Alert — Victor Stone (DLP-SCR-28)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `AES-INJECTABLE-ANTICOAGULANT-BRUISING`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Clinical Intake & Safety Surveillance
* **Category**: Herbal Supplements & Bruising Risk

#### 1. Scenario Overview
DLP-SCR-28: Patient on antiplatelet / fish oil therapy. Evaluator triggers AES-INJECTABLE-ANTICOAGULANT-BRUISING (Clinical Alert).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Victor Stone (DLP-SCR-28)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for AES-INJECTABLE-ANTICOAGULANT-BRUISING"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Patient taking high-dose omega-3, vitamin E, ginkgo biloba, or OTC NSAIDs
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration / Clinical Intake ➔ Step 4: Medications & Skincare History
* **Visible Field Label on Screen**: **"Vitamins, Herbal Supplements & Blood Thinning Products"**
* **Triggering Data Value on Screen**: `Fish Oil 2000mg; High-Dose Vitamin E; Ginkgo Biloba; St. John's Wort`
* **Programmatic Evaluation Trigger**: `/fish oil|omega|vitamin e|ginkgo|st[.]? john|garlic/i.test(formData.supplements)`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `AES-INJECTABLE-ANTICOAGULANT-BRUISING: Herbal supplements & bruising risk` — *Patient on herbal supplements with anticoagulant properties. Elevated ecchymosis/bruising advisory active.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Prompts practitioner to review supplement cessation (ideally 7-14 days prior) and document bruising disclosure.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Intake review matches non-prescription anti-platelet herbal supplements or regular OTC analgesic use.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Herbal supplements interfere with normal clotting cascades and heighten hematoma risk during sub-dermal injection.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: prompts staff to review pre-procedure arnica and bruising prevention protocols.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-29: AES-INJECTABLE-INTAKE-BASELINE Intake Gate — Diana Prince (DLP-SCR-29)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **SCREENING BLOCKER (HARD ADVANCE GATE)**
* **Rule ID**: `AES-INJECTABLE-INTAKE-BASELINE`
* **Card Face Indicator Chip**: `⚠ 1 Screening Blocker(s)`
* **MedSpa Domain**: MedSpa Clinical Intake & Safety Surveillance
* **Category**: Aesthetic Medical & Cosmetic Baseline

#### 1. Scenario Overview
DLP-SCR-29: Incomplete baseline cosmetic and skin intake. Evaluator triggers AES-INJECTABLE-INTAKE-BASELINE (Intake Gate).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Diana Prince (DLP-SCR-29)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for AES-INJECTABLE-INTAKE-BASELINE"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Missing comprehensive aesthetic and cosmetic medical history questionnaire
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration / Clinical Intake ➔ Step 3: Medical History & Cosmetic Goals
* **Visible Field Label on Screen**: **"Previous Cosmetic Treatments & Injectable History"**
* **Triggering Data Value on Screen**: `[Unanswered / Blank] (!formData.cosmeticHistory)`
* **Programmatic Evaluation Trigger**: `missing(formData.aestheticBaseline) && isNewPatient`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Screening Blocker(s)]` (Red Blocker Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🔴 **⚠ SCREENING BLOCKER** ➔ `AES-INJECTABLE-INTAKE-BASELINE: Aesthetic medical & cosmetic baseline` — *Incomplete baseline cosmetic and skin intake. Comprehensive baseline documentation required prior to first injectable encounter.*
* **Workflow Advance Gate Enforcement**:
  > Strictly hard-blocked by gate `screening_blockers_present`. New aesthetic patients must document prior neurotoxin, filler, or surgical history before chart creation.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Detects incomplete answers to baseline facial assessment, prior aesthetic procedures, and implant history.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Injecting over previous permanent fillers (silicone, Artecoll) or surgical implants can induce severe granulomatous inflammation or infection.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Blocker: requires completion of facial baseline questionnaire prior to charting treatment.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Screening Blocker(s) and screening indicators verified in drawer.`

---

### DLP-SCR-30: AES-INTAKE-SET Intake Gate — Barry Allen (DLP-SCR-30)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **SCREENING BLOCKER (HARD ADVANCE GATE)**
* **Rule ID**: `AES-INTAKE-SET`
* **Card Face Indicator Chip**: `⚠ 1 Screening Blocker(s)`
* **MedSpa Domain**: MedSpa Clinical Intake & Safety Surveillance
* **Category**: Modality-Specific Specialized Intake Packet

#### 1. Scenario Overview
DLP-SCR-30: Track selected without modality-specific intake packet. Evaluator triggers AES-INTAKE-SET (Intake Gate).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Barry Allen (DLP-SCR-30)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for AES-INTAKE-SET"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Specialized clinical service selected without modality-specific intake questionnaire
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration ➔ Appointment Booking / Service Track Selection
* **Visible Field Label on Screen**: **"Selected Service Modality Track"**
* **Triggering Data Value on Screen**: `Energy/Laser Resurfacing Track Selected, but General Spa Intake Packet submitted without Laser Intake Supplement`
* **Programmatic Evaluation Trigger**: `serviceModality === 'laser' && !packetsPresent.includes('laser_intake_cf')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Screening Blocker(s)]` (Red Blocker Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🔴 **⚠ SCREENING BLOCKER** ➔ `AES-INTAKE-SET: Modality-specific specialized intake packet` — *Track selected without modality-specific intake packet. Dedicated laser/energy safety questionnaire required.*
* **Workflow Advance Gate Enforcement**:
  > Strictly hard-blocked by gate `screening_blockers_present`. Modality-specific questionnaires (e.g. photosensitizing medication screen) must be attached.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Service booked requires specific safety questionnaire (e.g., hair restoration, weight loss, RF microneedling) that is absent from registration packet.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Each clinical domain requires tailored screening (e.g., cardiac pacing for RF devices; thyroid history for GLP-1 therapy).
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Blocker: automatically appends required specialty module to patient portal intake.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Screening Blocker(s) and screening indicators verified in drawer.`

---

### DLP-SCR-31: AES-AFTER-PHOTOS Follow-Up Gate — Bruce Wayne (DLP-SCR-31)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **SCREENING BLOCKER (HARD ADVANCE GATE)**
* **Rule ID**: `AES-AFTER-PHOTOS`
* **Card Face Indicator Chip**: `⚠ 1 Screening Blocker(s)`
* **MedSpa Domain**: MedSpa Clinical Documentation Governance
* **Category**: Post-Procedure Outcome Photography

#### 1. Scenario Overview
DLP-SCR-31: Follow-up encounter without post-procedure photos. Evaluator triggers AES-AFTER-PHOTOS (Follow-Up Gate).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Bruce Wayne (DLP-SCR-31)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for AES-AFTER-PHOTOS"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Post-procedure follow-up visit lacking standardized outcome photography
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Follow-Up Encounter / 2-Week Post-Procedure Review ➔ Photography Tab
* **Visible Field Label on Screen**: **"Post-Procedure Outcome Photographs (After-Photos)"**
* **Triggering Data Value on Screen**: `0 Follow-Up Photographs Uploaded (missing(photo.after))`
* **Programmatic Evaluation Trigger**: `isFollowUpVisit && missing(photo.after)`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Screening Blocker(s)]` (Red Blocker Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🔴 **⚠ SCREENING BLOCKER** ➔ `AES-AFTER-PHOTOS: Post-procedure outcome photography` — *Follow-up encounter without post-procedure photos. Standardized 'after' imaging required to verify clinical outcomes and evaluate symmetry.*
* **Workflow Advance Gate Enforcement**:
  > Strictly hard-blocked by gate `screening_blockers_present`. Touch-up or post-procedure review encounters require outcome photography before touch-up dosing.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Follow-up encounter opened within 14–30 days of prior procedure without recorded 'after' photographs.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Measuring neurotoxin efficacy, filler integration, or laser resolution requires standardized after-photos for clinical audit and quality assurance.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Blocker: follow-up encounter cannot be signed off until post-procedure photos are captured.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Screening Blocker(s) and screening indicators verified in drawer.`

---

### DLP-SCR-32: GEN-PROCEDURE-CONSENT Legal Gate — Arthur Curry (DLP-SCR-32)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **SCREENING BLOCKER (HARD ADVANCE GATE)**
* **Rule ID**: `GEN-PROCEDURE-CONSENT`
* **Card Face Indicator Chip**: `⚠ 1 Screening Blocker(s)`
* **MedSpa Domain**: MedSpa Registration & Legal Identity
* **Category**: Minor Surgical & Biopsy Consent

#### 1. Scenario Overview
DLP-SCR-32: In-office excision/biopsy without signed consent. Evaluator triggers GEN-PROCEDURE-CONSENT (Legal Gate).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Arthur Curry (DLP-SCR-32)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for GEN-PROCEDURE-CONSENT"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: In-office dermatologic excision, biopsy, or cryosurgery without signed procedure consent
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Clinical Charting ➔ Consents Tab
* **Visible Field Label on Screen**: **"Informed Consent for Minor Surgical / In-Office Excision / Biopsy"**
* **Triggering Data Value on Screen**: `[ ] Unsigned / Blank for scheduled skin lesion excision or punch biopsy`
* **Programmatic Evaluation Trigger**: `serviceCategory.includes('surgical') && !consent.procedureConsentSigned`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Screening Blocker(s)]` (Red Blocker Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🔴 **⚠ SCREENING BLOCKER** ➔ `GEN-PROCEDURE-CONSENT: Minor surgical & biopsy consent` — *In-office excision/biopsy without signed surgical consent. Procedure blocked until formal surgical consent is executed.*
* **Workflow Advance Gate Enforcement**:
  > Strictly hard-blocked by gate `screening_blockers_present`. Surgical blade or punch cannot be unsealed without executed operative informed consent.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Surgical/procedural CPT codes entered in encounter without corresponding signed surgical consent in document store.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Invasive dermatologic procedures carry risks of scar, infection, and nerve injury requiring signed specific procedural consent.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Blocker: gates surgical administration and provider note attestation.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Screening Blocker(s) and screening indicators verified in drawer.`

---

### DLP-SCR-33: ENC-NEW-PATIENT-HISTORY Clinical Baseline — Clark Kent (DLP-SCR-33)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `ENC-NEW-PATIENT-HISTORY`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Clinical Documentation Governance
* **Category**: New Patient Comprehensive Baseline History

#### 1. Scenario Overview
DLP-SCR-33: New patient encounter without complete baseline history. Evaluator triggers ENC-NEW-PATIENT-HISTORY (Clinical Baseline).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Clark Kent (DLP-SCR-33)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for ENC-NEW-PATIENT-HISTORY"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: New MedSpa patient initial consultation lacking baseline medical and surgical history
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Clinical Charting ➔ Encounter Work Tab
* **Visible Field Label on Screen**: **"New Patient Comprehensive Baseline History & Physical (H&P)"**
* **Triggering Data Value on Screen**: `[Incomplete / Blank Past Medical, Surgical & Family History]`
* **Programmatic Evaluation Trigger**: `isNewPatient && !history.comprehensiveComplete`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `ENC-NEW-PATIENT-HISTORY: New patient comprehensive baseline history` — *New patient encounter without complete baseline history. Recommended comprehensive clinical intake profile.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Prompts provider to complete medical history review before signing note.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Initial aesthetic consultation where core history components (medical conditions, prior surgeries, allergies, medications) are blank.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Even elective aesthetic treatments alter physiological tissue; establishing an accurate baseline past medical history is required for clinical decision support.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: prompts clinician to document complete history prior to closing chart.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-34: PREV-DEPRESSION-SCREEN Preventive — Claire Bennett (DLP-SCR-34)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `PREV-DEPRESSION-SCREEN`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Holistic Wellness & Behavioral Health
* **Category**: Preventive Depression Surveillance & Dysmorphia Screening

#### 1. Scenario Overview
DLP-SCR-34: Annual USPSTF depression screening due. Evaluator triggers PREV-DEPRESSION-SCREEN (Preventive).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Claire Bennett (DLP-SCR-34)
* **Date of Birth**: `1998-09-21`
* **Administrative Gender**: `F`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for PREV-DEPRESSION-SCREEN"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Annual depression screening (PHQ-2/PHQ-9) due for MedSpa consultation client
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Check-In / Clinical Intake ➔ Behavioral Health Section
* **Visible Field Label on Screen**: **"PHQ-2 / PHQ-9 Depression Screener (Annual USPSTF Assessment)"**
* **Triggering Data Value on Screen**: `[Unassessed / Due (> 365 days)] for adult patient Age 28`
* **Programmatic Evaluation Trigger**: `patientAge >= 12 && (!documentsPresent.includes('depression_screening') || docAgeDays > 365)`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `PREV-DEPRESSION-SCREEN: Preventive depression surveillance & dysmorphia screening` — *Annual USPSTF depression screening due. Routine screening recommended; also acts as body dysmorphic disorder surveillance.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. In aesthetic medicine, depression/anxiety screeners double as surveillance for body dysmorphic disorder (BDD).

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Patient age $\ge$ 12 with no documented depression screening (PHQ-2 or PHQ-9) within past 12 months.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Screening identifies underlying depressive disorders and potential Body Dysmorphic Disorder (BDD), common in cosmetic populations where aesthetic intervention may be clinically inappropriate.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: delivers standardized PHQ-2 questionnaire to patient portal or rooming tablet.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-35: BEHAV-DEPRESSION-FOLLOWUP Behavioral Safety — Seth Cohen (DLP-SCR-35)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `BEHAV-DEPRESSION-FOLLOWUP`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Holistic Wellness & Behavioral Health
* **Category**: Suicidality & Mental Health Safety Protocol

#### 1. Scenario Overview
DLP-SCR-35: Positive depression screen (PHQ-9 >= 10). Evaluator triggers BEHAV-DEPRESSION-FOLLOWUP (Behavioral Safety).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Seth Cohen (DLP-SCR-35)
* **Date of Birth**: `1995-09-21`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for BEHAV-DEPRESSION-FOLLOWUP"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Positive depression screen (PHQ-9 score $\ge$ 10) requiring safety evaluation
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Clinical Intake ➔ Behavioral Health / Screener Results
* **Visible Field Label on Screen**: **"Depression Screener Score (PHQ-9 Total Score)"**
* **Triggering Data Value on Screen**: `Score: 14 (Moderate Depression) with suicidal ideation question positive`
* **Programmatic Evaluation Trigger**: `phq9Score >= 10 || phq9Question9 === true`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `BEHAV-DEPRESSION-FOLLOWUP: Suicidality & mental health safety protocol` — *Positive depression screen (PHQ-9 >= 10). Safety protocol active; documented follow-up care plan and behavioral referral required.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Triggers immediate clinical safety assessment and warm handoff protocol.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Screening response reveals PHQ-9 score $\ge$ 10 or positive response on Question 9 (self-harm ideation).
* **Clinical & Regulatory Rationale (MedSpa Focus)**: High scores indicate moderate-to-severe depression requiring immediate safety assessment, suicide risk screening, and formal follow-up plan.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Critical Clinical Alert: alerts clinical staff immediately to initiate clinical safety protocol.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-36: BEHAV-ALCOHOL-SCREEN Behavioral — Lucas Scott (DLP-SCR-36)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `BEHAV-ALCOHOL-SCREEN`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Holistic Wellness & Behavioral Health
* **Category**: Alcohol Misuse & Peri-Procedure Bleeding Surveillance

#### 1. Scenario Overview
DLP-SCR-36: Annual alcohol misuse screening due. Evaluator triggers BEHAV-ALCOHOL-SCREEN (Behavioral).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Lucas Scott (DLP-SCR-36)
* **Date of Birth**: `1992-09-21`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for BEHAV-ALCOHOL-SCREEN"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Annual alcohol misuse screening (AUDIT-C) due for MedSpa client
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Check-In / Clinical Intake ➔ Lifestyle & Health Habits Section
* **Visible Field Label on Screen**: **"AUDIT-C Alcohol Use Frequency Screener"**
* **Triggering Data Value on Screen**: `[Unassessed / Due (> 365 days)] for adult patient Age 34`
* **Programmatic Evaluation Trigger**: `patientAge >= 18 && (!documentsPresent.includes('alcohol_screening') || docAgeDays > 365)`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `BEHAV-ALCOHOL-SCREEN: Alcohol misuse & peri-procedure bleeding surveillance` — *Annual alcohol misuse screening due. Recommended surveillance for peri-procedure vasodilation and bruising risks.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Identifies acute alcohol-induced vasodilation and coagulation impairment.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Patient age $\ge$ 18 without documented alcohol screening within past 12 months.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Excessive alcohol consumption impairs platelet aggregation, accelerates procedural swelling, and increases bruising during injectable and surgical procedures.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: mounts AUDIT-C screening questionnaire on intake form.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-37: BEHAV-SUD-FOLLOWUP Behavioral Safety — Jesse Pinkman (DLP-SCR-37)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `BEHAV-SUD-FOLLOWUP`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Holistic Wellness & Behavioral Health
* **Category**: Substance Use Disorder Cross-Check

#### 1. Scenario Overview
DLP-SCR-37: Substance use disorder on problem list. Evaluator triggers BEHAV-SUD-FOLLOWUP (Behavioral Safety).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Jesse Pinkman (DLP-SCR-37)
* **Date of Birth**: `2000-09-21`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for BEHAV-SUD-FOLLOWUP"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Active substance use disorder on problem list requiring clinical follow-up
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Clinical Intake ➔ Step 3: Medical History & Diagnoses
* **Visible Field Label on Screen**: **"Past or Present Substance Use Disorder (SUD) / Chemical Dependency"**
* **Triggering Data Value on Screen**: `[x] Documented Opioid/Sedative Dependence on Problem List`
* **Programmatic Evaluation Trigger**: `/substance use|opioid|dependency|addiction/i.test(diagnoses)`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `BEHAV-SUD-FOLLOWUP: Substance use disorder cross-check` — *Substance use disorder on problem list. Follow-up plan required; controlled substance prescribing caution active.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Alerts clinician against prescribing post-procedure oral narcotics or sedatives.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Chart contains active ICD-10 diagnosis for opioid, sedative, stimulant, or cannabis use disorder.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Critical for evaluating potential drug interactions with procedural sedatives, local anesthetics, or weight-loss wellness medications (GLP-1 agonists).
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: alerts provider to review active controlled substance registry and recovery plan.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-38: PREV-ANXIETY-SCREEN Preventive — Summer Roberts (DLP-SCR-38)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `PREV-ANXIETY-SCREEN`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Holistic Wellness & Behavioral Health
* **Category**: Anxiety & Procedural Vasovagal Risk

#### 1. Scenario Overview
DLP-SCR-38: USPSTF anxiety screening due (Adults 19–64). Evaluator triggers PREV-ANXIETY-SCREEN (Preventive).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Summer Roberts (DLP-SCR-38)
* **Date of Birth**: `2002-09-21`
* **Administrative Gender**: `F`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for PREV-ANXIETY-SCREEN"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: USPSTF anxiety screening (GAD-7) due for MedSpa adult patient
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Check-In / Clinical Intake ➔ Behavioral Health Section
* **Visible Field Label on Screen**: **"GAD-7 Anxiety Screener (USPSTF Screening for Adults 19–64)"**
* **Triggering Data Value on Screen**: `[Unassessed / Due (> 365 days)] for adult patient Age 24`
* **Programmatic Evaluation Trigger**: `patientAge >= 19 && patientAge <= 64 && !documentsPresent.includes('anxiety_screening')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `PREV-ANXIETY-SCREEN: Anxiety & procedural vasovagal risk` — *USPSTF anxiety screening due (Adults 19–64). Identifies heightened procedural anxiety and vasovagal syncope risk during needle procedures.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Alerts aesthetic nurse to prepare supine treatment chair positioning.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Adult patient aged 19–64 with no documented anxiety screening (GAD-7) within the past 12 months.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Severe anxiety frequently triggers peri-procedural vasovagal syncope during needle injections, requiring pre-procedural reassurance, supine positioning, and monitoring.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: serves GAD-7 screening module in registration portal.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-39: PREV-TOBACCO-CESSATION Preventive — Don Draper (DLP-SCR-39)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `PREV-TOBACCO-CESSATION`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Holistic Wellness & Behavioral Health
* **Category**: Tobacco Use & Microvascular Skin Healing

#### 1. Scenario Overview
DLP-SCR-39: Active tobacco use disclosed during check-in. Evaluator triggers PREV-TOBACCO-CESSATION (Preventive).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Don Draper (DLP-SCR-39)
* **Date of Birth**: `1982-09-21`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for PREV-TOBACCO-CESSATION"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Active tobacco use disclosed during MedSpa intake
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration / Clinical Intake ➔ Step 3: Health Habits
* **Visible Field Label on Screen**: **"Tobacco / Nicotine Use Status"**
* **Triggering Data Value on Screen**: `[x] Current Daily Cigarette Smoker (1 Pack/Day)`
* **Programmatic Evaluation Trigger**: `tobaccoStatus === 'current_smoker' || /smoker|tobacco|cigarettes/i.test(formData.socialHistory)`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `PREV-TOBACCO-CESSATION: Tobacco use & microvascular skin healing` — *Active tobacco use disclosed during check-in. Documented cessation counseling and microvascular healing warning required prior to skin surgery or deep peels.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Nicotine causes intense dermal vasoconstriction, risking skin flap necrosis.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Intake smoking status recorded as 'current everyday smoker' or 'current some-day smoker'.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Nicotine causes potent peripheral vasoconstriction and carbon monoxide hypoxemia, drastically elevating tissue necrosis risk following facial surgery, PDO threads, or laser resurfacing.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: triggers mandatory cessation counseling recommendation in clinical decision support.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-40: PREV-FALL-RISK Geriatric Safety — Arthur Pendelton (DLP-SCR-40)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `PREV-FALL-RISK`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Senior Care & Fall Prevention
* **Category**: Geriatric Fall Risk Surveillance

#### 1. Scenario Overview
DLP-SCR-40: Annual fall risk assessment due (Age 65+). Evaluator triggers PREV-FALL-RISK (Geriatric Safety).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Arthur Pendelton (DLP-SCR-40)
* **Date of Birth**: `1954-09-21`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for PREV-FALL-RISK"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Annual fall risk assessment due for senior patient (age 65+) visiting MedSpa
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Clinical Intake ➔ Step 3: Health & Mobility Profile
* **Visible Field Label on Screen**: **"Annual Fall Risk Assessment (CDC STEADI Screener)"**
* **Triggering Data Value on Screen**: `[Unassessed / Due] for senior patient Age 72 (DOB: 1954-09-21)`
* **Programmatic Evaluation Trigger**: `patientAge >= 65 && !documentsPresent.includes('fall_risk_assessment')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `PREV-FALL-RISK: Geriatric fall risk surveillance` — *Annual fall risk assessment due (Age 65+). Identifies gait instability and treatment chair transfer safety needs.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Ensures staff assistance when mounting or dismounting examination recliners.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Patient chronological age $\ge$ 65 without fall screening (STEADI protocol) in past 12 months.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Older adults visiting aesthetic spas often ambulate onto procedural examination beds or experience postural instability after recumbent injectable treatments.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: queues CDC STEADI 3-question fall screen on check-in tablet.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-41: GERI-COGNITIVE-SCREEN Cognitive — Eleanor Vance (DLP-SCR-41)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `GERI-COGNITIVE-SCREEN`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Senior Care & Fall Prevention
* **Category**: Cognitive Impairment & Consent Competence

#### 1. Scenario Overview
DLP-SCR-41: Annual baseline cognitive assessment due (Age 65+). Evaluator triggers GERI-COGNITIVE-SCREEN (Cognitive).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Eleanor Vance (DLP-SCR-41)
* **Date of Birth**: `1958-09-21`
* **Administrative Gender**: `F`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for GERI-COGNITIVE-SCREEN"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Annual baseline cognitive impairment assessment due for senior patient aged 65+
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Clinical Intake ➔ Cognitive Health Section
* **Visible Field Label on Screen**: **"Annual Cognitive Impairment & Dementia Screening (Mini-Cog)"**
* **Triggering Data Value on Screen**: `[Unassessed / Due] for senior patient Age 68 (DOB: 1958-09-21)`
* **Programmatic Evaluation Trigger**: `patientAge >= 65 && !documentsPresent.includes('cognitive_assessment')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `GERI-COGNITIVE-SCREEN: Cognitive impairment & consent competence` — *Annual baseline cognitive assessment due (Age 65+). Assesses independent decision-making and informed consent competence.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Protects vulnerable seniors from undergoing elective irreversible procedures without legal capacity.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Patient age $\ge$ 65 presenting for annual wellness visit without cognitive assessment within 12 months.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Verifying cognitive capacity is essential to ensure informed legal consent and realistic outcome expectations for elective aesthetic investments.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: queues Mini-Cog or Montreal Cognitive Assessment (MoCA) for clinician.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-42: GERI-FUNCTIONAL-STATUS Geriatric Assessment — Harold Finch (DLP-SCR-42)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `GERI-FUNCTIONAL-STATUS`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Senior Care & Fall Prevention
* **Category**: Functional Status & Post-Treatment Autonomy

#### 1. Scenario Overview
DLP-SCR-42: Annual functional status assessment due (Age 65+). Evaluator triggers GERI-FUNCTIONAL-STATUS (Geriatric Assessment).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Harold Finch (DLP-SCR-42)
* **Date of Birth**: `1951-09-21`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for GERI-FUNCTIONAL-STATUS"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Annual functional status and Activities of Daily Living (ADL/IADL) review due
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Clinical Intake ➔ Activities of Daily Living (ADL) Section
* **Visible Field Label on Screen**: **"Annual Functional Status & Mobility Assessment (ADL / IADL)"**
* **Triggering Data Value on Screen**: `[Unassessed / Due] for senior patient Age 75 (DOB: 1951-09-21)`
* **Programmatic Evaluation Trigger**: `patientAge >= 65 && !documentsPresent.includes('functional_status_assessment')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `GERI-FUNCTIONAL-STATUS: Functional status & post-treatment autonomy` — *Annual functional status assessment due (Age 65+). Evaluates physical capacity and post-treatment home care independence.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Identifies whether patient can independently perform post-procedure wound cleansing and topical applications.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Patient age $\ge$ 65 without documented functional independence assessment within 12 months.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Ensures elderly patients undergoing extensive skin resurfacing or sedative procedures have adequate home support during post-treatment recovery.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: serves Katz ADL questionnaire to patient or family portal.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-43: SAFE-ANTICOAG-ELDERLY-FALL Geriatric Safety — Leonard Hofstadter (DLP-SCR-43)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `SAFE-ANTICOAG-ELDERLY-FALL`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Senior Care & Fall Prevention
* **Category**: Anticoagulant Geriatric Fall & Hematoma Hazard

#### 1. Scenario Overview
DLP-SCR-43: Senior on anticoagulant with high fall risk. Evaluator triggers SAFE-ANTICOAG-ELDERLY-FALL (Geriatric Safety).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Leonard Hofstadter (DLP-SCR-43)
* **Date of Birth**: `1955-09-21`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for SAFE-ANTICOAG-ELDERLY-FALL"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Senior MedSpa patient on systemic blood thinners with high fall risk
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Clinical Intake ➔ Step 4: Medications & Mobility
* **Visible Field Label on Screen**: **"Current Anticoagulants & Fall Risk Evaluation"**
* **Triggering Data Value on Screen**: `Eliquis (Apixaban) 5mg BID + Documented positive fall risk score for senior patient Age 71`
* **Programmatic Evaluation Trigger**: `patientAge >= 65 && isAnticoagulated && fallRiskPositive`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `SAFE-ANTICOAG-ELDERLY-FALL: Anticoagulant geriatric fall & hematoma hazard` — *Senior on anticoagulant with high fall risk. Compounded subdural and intracranial hemorrhage risk advisory active.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Critical alert highlighting life-threatening hemorrhage risks if an elderly patient falls.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Cross-references active anticoagulant prescription with positive fall screening score or history of falls in patient age $\ge$ 65.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Older patients on anticoagulants who experience falls or soft-tissue trauma face catastrophic risk of expanding facial hematomas or intracranial hemorrhage.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Critical Clinical Alert: advises urgent clinician review of anticoagulation risk-benefit and physical therapy referral.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-44: PREV-BMI-COUNSELING Lifestyle — Victoria Hughes (DLP-SCR-44)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `PREV-BMI-COUNSELING`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Medical Wellness & Weight Management
* **Category**: Obesity Behavioral Counseling & Body Contouring

#### 1. Scenario Overview
DLP-SCR-44: Documented BMI $\ge$ 30 (Obesity) without counseling. Evaluator triggers PREV-BMI-COUNSELING (Lifestyle).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Victoria Hughes (DLP-SCR-44)
* **Date of Birth**: `1984-09-21`
* **Administrative Gender**: `F`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for PREV-BMI-COUNSELING"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Documented BMI $\ge$ 30 without active lifestyle/weight counseling
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Intake Vitals & Biometrics ➔ Body Mass Index (BMI)
* **Visible Field Label on Screen**: **"Body Mass Index (BMI)"**
* **Triggering Data Value on Screen**: `BMI: 33.4 kg/m² (Class I Obesity) without documented behavioral counseling on file`
* **Programmatic Evaluation Trigger**: `bmi >= 30 && !documentsPresent.includes('bmi_counseling')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `PREV-BMI-COUNSELING: Obesity behavioral counseling & body contouring` — *Documented BMI >= 30 (Obesity) without counseling. Lifestyle and nutritional counseling indicated; informs realistic expectations for non-surgical body contouring.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Prevents unrealistic expectations for non-surgical fat reduction (CoolSculpting / RF body contouring).

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Calculates BMI from height and weight. Triggers if `BMI >= 30.0` and no lifestyle/weight counseling is documented within 12 months.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Guides comprehensive medical weight loss counseling (GLP-1 therapy) and sets realistic expectations for body contouring modalities (CoolSculpting, Emsculpt).
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: prompts provider to document dietary and physical activity counseling.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-45: ASSOC-OBESITY-OSA Clinical Screening — Tony Soprano (DLP-SCR-45)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `ASSOC-OBESITY-OSA`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Medical Wellness & Weight Management
* **Category**: Obstructive Sleep Apnea (OSA) Screening

#### 1. Scenario Overview
DLP-SCR-45: Obesity with unassessed obstructive sleep apnea. Evaluator triggers ASSOC-OBESITY-OSA (Clinical Screening).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Tony Soprano (DLP-SCR-45)
* **Date of Birth**: `1977-09-21`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for ASSOC-OBESITY-OSA"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Severe obesity with unassessed obstructive sleep apnea symptoms
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Clinical Intake ➔ Step 3: Medical History & Chronic Conditions
* **Visible Field Label on Screen**: **"Documented Obesity / Severe Weight Management"**
* **Triggering Data Value on Screen**: `Diagnoses: Obesity (ICD-10 E66.01) with unassessed Obstructive Sleep Apnea`
* **Programmatic Evaluation Trigger**: `diagnoses.includes('obes') && !diagnoses.includes('sleep apnea') && !documentsPresent.includes('osa_screening')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `ASSOC-OBESITY-OSA: Obstructive Sleep Apnea (OSA) screening` — *Obesity with unassessed obstructive sleep apnea. STOP-Bang screening recommended to identify airway compromise and sedation risks.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Evaluates airway safety if nitrous oxide (Pronox) or oral sedation is planned.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Intake reports severe obesity, snoring, daytime fatigue, or morning headaches without formal polysomnography on file.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: OSA causes severe peri-procedural hypoxia during IV or oral sedation in aesthetic surgical suites and indicates elevated cardiometabolic risk.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: mounts STOP-BANG sleep apnea screening tool on chart.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-46: CHRON-OSA-ADHERENCE Chronic Care — Walter Bishop (DLP-SCR-46)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `CHRON-OSA-ADHERENCE`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Medical Wellness & Weight Management
* **Category**: CPAP Compliance & Wellness Monitoring

#### 1. Scenario Overview
DLP-SCR-46: Diagnosed obstructive sleep apnea on CPAP. Evaluator triggers CHRON-OSA-ADHERENCE (Chronic Care).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Walter Bishop (DLP-SCR-46)
* **Date of Birth**: `1964-09-21`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for CHRON-OSA-ADHERENCE"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Diagnosed Obstructive Sleep Apnea on CPAP therapy requiring annual review
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Clinical Intake ➔ Step 3: Medical History & Respiratory Devices
* **Visible Field Label on Screen**: **"Diagnosed Obstructive Sleep Apnea (OSA) & CPAP Device Therapy"**
* **Triggering Data Value on Screen**: `Diagnoses: Sleep Apnea (ICD-10 G47.33) without documented CPAP compliance verification`
* **Programmatic Evaluation Trigger**: `diagnoses.includes('sleep apnea') && !documentsPresent.includes('cpap_compliance')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `CHRON-OSA-ADHERENCE: CPAP compliance & wellness monitoring` — *Diagnosed obstructive sleep apnea on CPAP. Annual device adherence check recommended for peri-procedure safety.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Encourages CPAP adherence to maintain cardiovascular stability.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Active problem list diagnosis of OSA with CPAP equipment code lacking annual compliance download or mask review.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: CPAP adherence improves tissue oxygenation, peri-orbital puffiness, skin microcirculation, and overall aesthetic treatment recovery.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: flags annual CPAP compliance and mask fit evaluation.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-47: PREV-LUNG-SCREEN USPSTF Screening — Walter White (DLP-SCR-47)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `PREV-LUNG-SCREEN`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Preventive Wellness & Cancer Screening
* **Category**: Low-Dose CT Lung Cancer Screening

#### 1. Scenario Overview
DLP-SCR-47: Age 50–80 with $\ge$ 20 pack-year smoking history. Evaluator triggers PREV-LUNG-SCREEN (USPSTF Screening).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Walter White (DLP-SCR-47)
* **Date of Birth**: `1970-09-21`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for PREV-LUNG-SCREEN"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: MedSpa patient aged 50–80 with $\ge$ 20 pack-year smoking history due for annual LDCT
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration / Clinical Intake ➔ Step 3: Health Habits
* **Visible Field Label on Screen**: **"Smoking Pack-Year History & Duration"**
* **Triggering Data Value on Screen**: `30 Pack-Year Smoking History for adult patient Age 56 (DOB: 1970-09-21)`
* **Programmatic Evaluation Trigger**: `patientAge >= 50 && patientAge <= 80 && packYears >= 20 && !documentsPresent.includes('ldct_lung_screen')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `PREV-LUNG-SCREEN: Low-Dose CT lung cancer screening` — *Age 50–80 with >= 20 pack-year smoking history. Annual low-dose chest CT screening recommended per USPSTF guidelines.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Preventive surveillance quality reminder.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Patient age 50–80 with recorded smoking pack-years $\ge$ 20 and active smoking or quit within past 15 years, lacking low-dose chest CT within 12 months.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Identifies early-stage asymptomatic pulmonary malignancy in high-risk cosmetic/wellness patients seeking holistic anti-aging care.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: prompts ordering LDCT thoracic screening.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-48: PREV-COLORECTAL-SCREEN USPSTF Screening — Gregory House (DLP-SCR-48)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `PREV-COLORECTAL-SCREEN`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Preventive Wellness & Cancer Screening
* **Category**: Colorectal Cancer Screening

#### 1. Scenario Overview
DLP-SCR-48: Age 45–75 due for colorectal cancer screening. Evaluator triggers PREV-COLORECTAL-SCREEN (USPSTF Screening).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Gregory House (DLP-SCR-48)
* **Date of Birth**: `1974-09-21`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for PREV-COLORECTAL-SCREEN"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Adult aged 45–75 due for routine colorectal cancer screening
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration / Health Maintenance ➔ Preventative Screenings
* **Visible Field Label on Screen**: **"Colorectal Cancer Screening History (Colonoscopy / Cologuard)"**
* **Triggering Data Value on Screen**: `[None on file / Overdue] for adult patient Age 52 (DOB: 1974-09-21)`
* **Programmatic Evaluation Trigger**: `patientAge >= 45 && patientAge <= 75 && !documentsPresent.includes('colorectal_screening')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `PREV-COLORECTAL-SCREEN: Colorectal cancer screening` — *Age 45–75 due for colorectal cancer screening. USPSTF Grade A preventive recommendation.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Preventive surveillance quality reminder.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Patient aged 45–75 with no colonoscopy in 10 years, FIT test in 1 year, or sDNA-FIT (Cologuard) in 3 years.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Integrates core preventive healthcare maintenance into the patient's comprehensive wellness evaluation at the MedSpa.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: prompts clinician to order colonoscopy or noninvasive stool-based screening.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-49: PREV-BREAST-SCREEN USPSTF Screening — Lisa Cuddy (DLP-SCR-49)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `PREV-BREAST-SCREEN`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Preventive Wellness & Cancer Screening
* **Category**: Screening Mammography

#### 1. Scenario Overview
DLP-SCR-49: Age 40–74 due for biennial screening mammography. Evaluator triggers PREV-BREAST-SCREEN (USPSTF Screening).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Lisa Cuddy (DLP-SCR-49)
* **Date of Birth**: `1980-09-21`
* **Administrative Gender**: `F`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for PREV-BREAST-SCREEN"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Female MedSpa client aged 40–74 due for biennial screening mammography
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration / Health Maintenance ➔ Women's Health Section
* **Visible Field Label on Screen**: **"Biennial Screening Mammography History"**
* **Triggering Data Value on Screen**: `[None on file / Overdue] for female patient Age 46 (DOB: 1980-09-21)`
* **Programmatic Evaluation Trigger**: `isFemale && patientAge >= 40 && patientAge <= 74 && !documentsPresent.includes('mammogram_screening')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `PREV-BREAST-SCREEN: Screening mammography` — *Age 40–74 due for biennial screening mammography. USPSTF Grade B preventive recommendation.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Informs provider during wellness consultations.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Female patient aged 40–74 with no bilateral screening mammogram on file within preceding 24 months.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Ensures female patients seeking breast aesthetics, body contouring, or hormone therapy remain current on life-saving breast cancer surveillance.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: flags referral for 2D/3D screening mammogram.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-50: PREV-CERVICAL-SCREEN USPSTF Screening — Allison Cameron (DLP-SCR-50)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `PREV-CERVICAL-SCREEN`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Preventive Wellness & Cancer Screening
* **Category**: Cervical Cancer Cytology & HPV Screening

#### 1. Scenario Overview
DLP-SCR-50: Female 21–65 due for cervical cytology / HPV. Evaluator triggers PREV-CERVICAL-SCREEN (USPSTF Screening).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Allison Cameron (DLP-SCR-50)
* **Date of Birth**: `1997-09-21`
* **Administrative Gender**: `F`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for PREV-CERVICAL-SCREEN"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Female patient aged 21–65 due for cervical cytology or high-risk HPV screening
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration / Health Maintenance ➔ Women's Health Section
* **Visible Field Label on Screen**: **"Cervical Cancer Cytology (Pap Smear) & High-Risk HPV Co-testing"**
* **Triggering Data Value on Screen**: `[None on file / Overdue (> 3 yrs Pap / > 5 yrs HPV)] for female patient Age 29 (DOB: 1997-09-21)`
* **Programmatic Evaluation Trigger**: `isFemale && patientAge >= 21 && patientAge <= 65 && !documentsPresent.includes('cervical_screening')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `PREV-CERVICAL-SCREEN: Cervical cancer cytology & HPV screening` — *Female 21–65 due for cervical cytology / HPV. USPSTF Grade A preventive recommendation.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Preventive surveillance quality reminder.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Female aged 21–29 without Pap smear in 3 years, or aged 30–65 without Pap in 3 years or hrHPV co-test in 5 years.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Reinforces wellness surveillance in female aesthetic clients who utilize MedSpa services as their primary wellness touchpoint.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: prompts clinician to schedule cervical cytology and HPV screening.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-51: PREV-HEPC-SCREEN USPSTF Screening — James Wilson (DLP-SCR-51)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `PREV-HEPC-SCREEN`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Preventive Wellness & Infection Screening
* **Category**: Hepatitis C Virus (HCV) Screening

#### 1. Scenario Overview
DLP-SCR-51: USPSTF Hepatitis C screening due (Adults 18–79). Evaluator triggers PREV-HEPC-SCREEN (USPSTF Screening).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: James Wilson (DLP-SCR-51)
* **Date of Birth**: `1978-09-21`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for PREV-HEPC-SCREEN"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Adult aged 18–79 due for one-time USPSTF Hepatitis C virus screening
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration / Health Maintenance ➔ Infection Surveillance
* **Visible Field Label on Screen**: **"Hepatitis C Virus (HCV) Antibody Blood Test"**
* **Triggering Data Value on Screen**: `[Never screened / Due] for adult patient Age 48 (DOB: 1978-09-21)`
* **Programmatic Evaluation Trigger**: `patientAge >= 18 && patientAge <= 79 && !documentsPresent.includes('hepc_screening')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `PREV-HEPC-SCREEN: Hepatitis C Virus (HCV) screening` — *USPSTF Hepatitis C screening due (Adults 18–79). One-time universal screening recommendation.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Universal bloodborne pathogen surveillance.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Patient aged 18–79 with no recorded HCV antibody test in laboratory records.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: HCV infection causes silent hepatic fibrosis and increases bleeding/clotting abnormalities; curative DAA therapy prevents cirrhosis.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: queues HCV antibody reflex order.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-52: PREV-HIV-SCREEN USPSTF Screening — Eric Foreman (DLP-SCR-52)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `PREV-HIV-SCREEN`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Preventive Wellness & Infection Screening
* **Category**: Universal HIV Screening

#### 1. Scenario Overview
DLP-SCR-52: USPSTF HIV screening due (Adolescents/Adults 15–65). Evaluator triggers PREV-HIV-SCREEN (USPSTF Screening).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Eric Foreman (DLP-SCR-52)
* **Date of Birth**: `1990-09-21`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for PREV-HIV-SCREEN"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Adolescent or adult aged 15–65 due for routine universal HIV screening
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration / Health Maintenance ➔ Infection Surveillance
* **Visible Field Label on Screen**: **"Universal HIV Screening Blood Test"**
* **Triggering Data Value on Screen**: `[Never screened / Due] for adult patient Age 36 (DOB: 1990-09-21)`
* **Programmatic Evaluation Trigger**: `patientAge >= 15 && patientAge <= 65 && !documentsPresent.includes('hiv_screening')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `PREV-HIV-SCREEN: Universal HIV screening` — *USPSTF HIV screening due (Adolescents/Adults 15–65). Universal baseline screening recommendation.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Universal bloodborne pathogen surveillance.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Patient aged 15–65 with no documented 4th-generation HIV-1/2 antigen/antibody immunoassay on file.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Identifies occult immunocompromise, essential when evaluating recurrent dermal infections, delayed wound healing, or injectable safety.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: queues universal HIV screening recommendation.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-53: PREV-OSTEOPOROSIS-SCREEN USPSTF Screening — Jessica Fletcher (DLP-SCR-53)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `PREV-OSTEOPOROSIS-SCREEN`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Preventive Wellness & Bone Health
* **Category**: DEXA Bone Densitometry Screening

#### 1. Scenario Overview
DLP-SCR-53: Female 65+ due for bone density DEXA scan. Evaluator triggers PREV-OSTEOPOROSIS-SCREEN (USPSTF Screening).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Jessica Fletcher (DLP-SCR-53)
* **Date of Birth**: `1959-09-21`
* **Administrative Gender**: `F`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for PREV-OSTEOPOROSIS-SCREEN"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Postmenopausal female aged 65 or older due for DEXA bone densitometry
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration / Health Maintenance ➔ Bone Health Section
* **Visible Field Label on Screen**: **"DEXA Bone Mineral Densitometry Scan"**
* **Triggering Data Value on Screen**: `[Never screened / Due] for female patient Age 67 (DOB: 1959-09-21)`
* **Programmatic Evaluation Trigger**: `isFemale && patientAge >= 65 && !documentsPresent.includes('dexa_screening')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `PREV-OSTEOPOROSIS-SCREEN: DEXA bone densitometry screening` — *Female 65+ due for bone density DEXA scan. USPSTF Grade B preventive recommendation for fracture prevention.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Identifies bone density loss and secondary facial skeletal resorption.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Female patient age $\ge$ 65 without documented dual-energy X-ray absorptiometry (DEXA) scan within 24 months.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Screening identifies severe osteoporosis, crucial for patients undergoing posture/gait evaluation or hormone optimization.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: recommends ordering axial DEXA scan.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-54: PREV-AAA-SCREEN USPSTF Screening — Jack Bauer (DLP-SCR-54)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `PREV-AAA-SCREEN`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Preventive Wellness & Vascular Screening
* **Category**: Abdominal Aortic Aneurysm (AAA) Screening

#### 1. Scenario Overview
DLP-SCR-54: Male 65–75 who has ever smoked: one-time AAA screen. Evaluator triggers PREV-AAA-SCREEN (USPSTF Screening).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Jack Bauer (DLP-SCR-54)
* **Date of Birth**: `1960-09-21`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for PREV-AAA-SCREEN"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Male client aged 65–75 with smoking history due for one-time AAA ultrasound
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration / Health Maintenance ➔ Vascular Health Section
* **Visible Field Label on Screen**: **"Abdominal Aortic Aneurysm (AAA) Duplex Ultrasound"**
* **Triggering Data Value on Screen**: `[Never screened] for male patient Age 66 (DOB: 1960-09-21) with history of tobacco smoking`
* **Programmatic Evaluation Trigger**: `isMale && patientAge >= 65 && patientAge <= 75 && everSmoked && !documentsPresent.includes('aaa_ultrasound')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `PREV-AAA-SCREEN: Abdominal Aortic Aneurysm (AAA) screening` — *Male 65–75 who has ever smoked: one-time AAA screen. Ultrasound recommended to prevent lethal rupture.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Preventive surveillance quality reminder.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Male patient aged 65–75 with documented history of tobacco use lacking abdominal aortic ultrasound record.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Prevents fatal aortic dissection in older male clients presenting for wellness or body rejuvenation services.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: queues referral for diagnostic abdominal aortic duplex ultrasound.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-55: PREV-ADVANCE-CARE-PLANNING Care Planning — Charles Xavier (DLP-SCR-55)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `PREV-ADVANCE-CARE-PLANNING`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Preventive Wellness & Care Directives
* **Category**: Advance Directives & Healthcare Proxy

#### 1. Scenario Overview
DLP-SCR-55: Senior / chronic patient without advance directive. Evaluator triggers PREV-ADVANCE-CARE-PLANNING (Care Planning).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Charles Xavier (DLP-SCR-55)
* **Date of Birth**: `1957-09-21`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for PREV-ADVANCE-CARE-PLANNING"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Senior client (age 65+) or chronic illness without recorded advance directive or healthcare proxy
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Patient Chart ➔ Legal Directives & Advance Care Tab
* **Visible Field Label on Screen**: **"Advance Healthcare Directive / Medical Power of Attorney (DPOA)"**
* **Triggering Data Value on Screen**: `[None on file / Unrecorded] for senior patient Age 69 (DOB: 1957-09-21)`
* **Programmatic Evaluation Trigger**: `patientAge >= 65 && !documentsPresent.includes('advance_directive')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `PREV-ADVANCE-CARE-PLANNING: Advance directives & healthcare proxy` — *Senior / chronic patient without advance directive. Documented discussion of healthcare preferences recommended.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Advance care planning quality measure.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Patient aged $\ge$ 65 or carrying $\ge$ 2 chronic conditions without uploaded living will, POLST, or durable power of attorney for healthcare.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Ensures comprehensive medical wellness records include designated surrogate decision-makers.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: serves Advance Healthcare Directive onboarding packet to patient.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-56: PREV-ADULT-IMMUNIZATION Immunization — Peggy Carter (DLP-SCR-56)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `PREV-ADULT-IMMUNIZATION`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Preventive Wellness & Adult Immunization
* **Category**: Senior Immunization Status

#### 1. Scenario Overview
DLP-SCR-56: Adults 65+ immunization status review. Evaluator triggers PREV-ADULT-IMMUNIZATION (Immunization).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Peggy Carter (DLP-SCR-56)
* **Date of Birth**: `1960-09-21`
* **Administrative Gender**: `F`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for PREV-ADULT-IMMUNIZATION"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Adult aged 65+ due for ACIP pneumococcal, shingles (Shingrix), or influenza vaccination
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration / Health Maintenance ➔ Immunizations Tab
* **Visible Field Label on Screen**: **"Adult Senior Immunization Record (Pneumococcal / Shingrix / Flu / COVID-19)"**
* **Triggering Data Value on Screen**: `[Incomplete / Unreviewed] for senior patient Age 66 (DOB: 1960-09-21)`
* **Programmatic Evaluation Trigger**: `patientAge >= 65 && !documentsPresent.includes('adult_immunization_review')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `PREV-ADULT-IMMUNIZATION: Senior immunization status` — *Adults 65+ immunization status review. CDC/ACIP recommendation for pneumococcal conjugate and herpes zoster vaccination.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Senior immunization quality measure.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Patient aged $\ge$ 65 missing documented PCV20/pneumococcal conjugate, recombinant zoster 2-dose series, or current season influenza vaccine.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Shingles reactivation can cause severe facial scarring and ophthalmic complications; ensuring immunization protects facial dermatologic health.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: queues vaccine administration orders in clinic chart.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-57: PEDS-DEVELOPMENTAL-SCREEN Pediatric — Toby Miller (DLP-SCR-57)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `PEDS-DEVELOPMENTAL-SCREEN`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Pediatric & Adolescent Intake
* **Category**: Developmental Milestone Surveillance

#### 1. Scenario Overview
DLP-SCR-57: Periodic developmental milestone assessment due. Evaluator triggers PEDS-DEVELOPMENTAL-SCREEN (Pediatric).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Toby Miller (DLP-SCR-57)
* **Date of Birth**: `2025-03-21`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for PEDS-DEVELOPMENTAL-SCREEN"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Infant or child due for structured developmental milestone screening (9, 18, or 30 months)
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Pediatric Intake ➔ Milestones & Development Section
* **Visible Field Label on Screen**: **"Standardized Developmental Milestone Screening (ASQ-3 / M-CHAT)"**
* **Triggering Data Value on Screen**: `[Unassessed / Due] for infant patient Age 18 months (DOB: 2025-03-21)`
* **Programmatic Evaluation Trigger**: `patientAgeMonths in [9, 18, 30] && !documentsPresent.includes('peds_developmental_screening')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `PEDS-DEVELOPMENTAL-SCREEN: Developmental milestone surveillance` — *Periodic developmental milestone assessment due. Bright Futures / AAP quality surveillance.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Pediatric developmental surveillance.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Pediatric patient reaching 9, 18, or 30 months of age without validated developmental screening tool (Ages & Stages Questionnaire / ASQ-3) on file.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Evaluates child wellness when families bring pediatric dependents for laser port-wine stain or hemangioma evaluation.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: prompts guardian to complete ASQ-3 screening questionnaire.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-58: PEDS-IMMUNIZATION-STATUS Pediatric Quality — Lily Potter (DLP-SCR-58)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `PEDS-IMMUNIZATION-STATUS`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Pediatric & Adolescent Intake
* **Category**: Childhood Immunization Schedule

#### 1. Scenario Overview
DLP-SCR-58: Pediatric ACIP immunization schedule review. Evaluator triggers PEDS-IMMUNIZATION-STATUS (Pediatric Quality).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Lily Potter (DLP-SCR-58)
* **Date of Birth**: `2022-09-21`
* **Administrative Gender**: `F`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for PEDS-IMMUNIZATION-STATUS"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Pediatric patient behind on CDC/ACIP childhood vaccination schedule
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Pediatric Intake ➔ Immunization Registry Tab
* **Visible Field Label on Screen**: **"Childhood ACIP Immunization Schedule Compliance"**
* **Triggering Data Value on Screen**: `[Overdue / Missing Childhood Vaccines (DTaP, MMR, Varicella)] for child Age 4 (DOB: 2022-09-21)`
* **Programmatic Evaluation Trigger**: `patientAge < 18 && immunizationOverdue`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `PEDS-IMMUNIZATION-STATUS: Childhood immunization schedule` — *Pediatric ACIP immunization schedule review. Childhood vaccination completion audit recommended.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Pediatric quality measure.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Pediatric patient chart lacking age-appropriate DTaP, IPV, MMR, Varicella, Hib, or Rotavirus immunizations.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Ensures pediatric patients undergoing dermatologic or procedural evaluations have robust protection against communicable diseases.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: flags overdue immunizations on rooming dashboard.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-59: PEDS-LEAD-SCREEN Pediatric Safety — James Potter (DLP-SCR-59)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `PEDS-LEAD-SCREEN`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Pediatric & Adolescent Intake
* **Category**: Pediatric Blood Lead Toxicology

#### 1. Scenario Overview
DLP-SCR-59: Routine pediatric blood lead screening due (12 & 24 mo). Evaluator triggers PEDS-LEAD-SCREEN (Pediatric Safety).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: James Potter (DLP-SCR-59)
* **Date of Birth**: `2025-09-21`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for PEDS-LEAD-SCREEN"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Child aged 12 or 24 months due for routine blood lead screening
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Pediatric Intake ➔ Environmental Toxicology Section
* **Visible Field Label on Screen**: **"Capillary / Venous Blood Lead Screening Test"**
* **Triggering Data Value on Screen**: `[Never screened / Due] for toddler Age 12 months (DOB: 2025-09-21)`
* **Programmatic Evaluation Trigger**: `patientAgeMonths in [12, 24] && !documentsPresent.includes('blood_lead_test')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `PEDS-LEAD-SCREEN: Pediatric blood lead toxicology` — *Routine pediatric blood lead screening due (12 & 24 mo). Medicaid/AAP mandatory environmental toxicity prevention screen.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Pediatric toxicology quality measure.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Pediatric patient at age 12 or 24 months without capillary or venous blood lead level (BLL) test on file.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Mandatory public health screening to protect pediatric neurodevelopment.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: queues capillary blood lead lab order.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-60: PEDS-VISION-SCREEN Pediatric Preventive — Harry Potter (DLP-SCR-60)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `PEDS-VISION-SCREEN`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Pediatric & Adolescent Intake
* **Category**: Pediatric Amblyopia & Vision Screening

#### 1. Scenario Overview
DLP-SCR-60: USPSTF vision screening for amblyopia (Ages 3–5). Evaluator triggers PEDS-VISION-SCREEN (Pediatric Preventive).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Harry Potter (DLP-SCR-60)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for PEDS-VISION-SCREEN"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Child aged 3–5 due for vision screening to detect amblyopia and strabismus
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Pediatric Intake ➔ Sensory Screening Section
* **Visible Field Label on Screen**: **"Pediatric Visual Acuity / Amblyopia Screener"**
* **Triggering Data Value on Screen**: `[Unassessed / Due] for child Age 4 (DOB: 1990-05-15 / peds profile)`
* **Programmatic Evaluation Trigger**: `patientAge >= 3 && patientAge <= 5 && !documentsPresent.includes('vision_screen')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `PEDS-VISION-SCREEN: Pediatric amblyopia & vision screening` — *USPSTF vision screening for amblyopia (Ages 3–5). Vision assessment due to prevent permanent visual impairment.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Pediatric sensory quality measure.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Child aged 3 to 5 years with no instrument-based autorefraction or visual acuity chart screening on file.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Critical during pediatric periorbital vascular lesion or port-wine stain treatments to monitor visual axis development.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: prompts clinic staff to perform instrument-based vision screening.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-61: SAFE-PROBLEM-LIST-RECONCILE Clinical Governance — John Watson (DLP-SCR-61)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `SAFE-PROBLEM-LIST-RECONCILE`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Clinical Intake & Safety Surveillance
* **Category**: Disclosed Medical Comorbidity Reconciliation

#### 1. Scenario Overview
DLP-SCR-61: Disclosed new chronic diagnosis during portal check-in. Evaluator triggers SAFE-PROBLEM-LIST-RECONCILE (Clinical Governance).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: John Watson (DLP-SCR-61)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for SAFE-PROBLEM-LIST-RECONCILE"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: New chronic diagnosis or past medical condition disclosed during MedSpa portal registration
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration / Clinical Intake ➔ Step 3: Medical History & Conditions
* **Visible Field Label on Screen**: **"Chronic Medical Conditions & New Diagnoses"**
* **Triggering Data Value on Screen**: `Newly Disclosed Hypertension & Hyperlipidemia not yet reconciled into active problem list`
* **Programmatic Evaluation Trigger**: `formData.medicalConditions && !problemList.reconciled`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `SAFE-PROBLEM-LIST-RECONCILE: Disclosed medical comorbidity reconciliation` — *Disclosed new chronic diagnosis during portal check-in. Clinician reconciliation required to merge patient-reported conditions into active chart problem list.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Reconciles patient-reported intake data into immutable EHR problem list.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Patient submits free-text medical condition or past surgery in registration portal not yet reconciled into active EHR problem list.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Prevents undisclosed systemic illnesses from being overlooked prior to aesthetic intervention, anesthesia, or wellness pharmacotherapy.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: prompts clinician to accept or reject disclosed condition into coded ICD-10 problem list.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-62: MED-ANTICOAG-MONITOR Medication Safety — Mycroft Holmes (DLP-SCR-62)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `MED-ANTICOAG-MONITOR`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Clinical Intake & Safety Surveillance
* **Category**: Therapeutic Warfarin Anticoagulation Surveillance

#### 1. Scenario Overview
DLP-SCR-62: Active Warfarin / Coumadin therapy. Evaluator triggers MED-ANTICOAG-MONITOR (Medication Safety).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Mycroft Holmes (DLP-SCR-62)
* **Date of Birth**: `1990-05-15`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for MED-ANTICOAG-MONITOR"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Active Warfarin (Coumadin) therapy requiring regular INR lab monitoring
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Portal Registration / Clinical Intake ➔ Step 4: Medications & Skincare History
* **Visible Field Label on Screen**: **"Current Medications & Prescription Anticoagulants"**
* **Triggering Data Value on Screen**: `Warfarin (Coumadin) 5mg daily with unassessed recent INR lab value`
* **Programmatic Evaluation Trigger**: `/warfarin|coumadin/i.test(formData.medications) && !labsPresent.includes('inr')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `MED-ANTICOAG-MONITOR: Therapeutic Warfarin anticoagulation surveillance` — *Active Warfarin / Coumadin therapy. Current INR lab level documentation required before any invasive or injectable procedure.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Critical bleeding surveillance for therapeutic warfarin anticoagulation.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Patient medication list includes Warfarin without documented International Normalized Ratio (INR) lab result in preceding 30 days.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Supratherapeutic INR creates catastrophic bleeding risk during needle, cannula, or laser treatments.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: prompts clinician to review point-of-care INR or order laboratory prothrombin time.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-63: ASSOC-CKD-ANEMIA Chronic Condition — Bruce Banner (DLP-SCR-63)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `ASSOC-CKD-ANEMIA`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Medical Wellness & Comorbidity Management
* **Category**: Chronic Kidney Disease (CKD) Anemia Assessment

#### 1. Scenario Overview
DLP-SCR-63: Chronic kidney disease with unassessed anemia. Evaluator triggers ASSOC-CKD-ANEMIA (Chronic Condition).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Bruce Banner (DLP-SCR-63)
* **Date of Birth**: `1975-12-18`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for ASSOC-CKD-ANEMIA"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Chronic Kidney Disease (Stage 3+) with unassessed anemia of chronic disease
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Clinical Intake ➔ Step 3: Medical History & Chronic Conditions
* **Visible Field Label on Screen**: **"Documented Chronic Kidney Disease (CKD)"**
* **Triggering Data Value on Screen**: `Diagnoses: Chronic Kidney Disease Stage 3 (ICD-10 N18.3) with unassessed hemoglobin / CBC`
* **Programmatic Evaluation Trigger**: `diagnoses.includes('ckd|N18') && !documentsPresent.includes('anemia_assessment')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `ASSOC-CKD-ANEMIA: Chronic Kidney Disease (CKD) anemia assessment` — *Chronic kidney disease with unassessed anemia. Complete Blood Count (CBC) and erythropoietin status check recommended per KDIGO guidelines.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Co-occurring anemia monitoring in renal disease.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Chart contains active ICD-10 diagnosis for CKD (N18.3, N18.4, N18.5) without complete blood count (CBC) or ferritin/iron panel within 6 months.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Impaired renal drug clearance affects procedural medication dosing; unmanaged anemia delays wound healing and tissue repair.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: prompts ordering CBC, iron saturation, and ferritin.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-64: ASSOC-HF-IRON Chronic Condition — Steve Rogers (DLP-SCR-64)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `ASSOC-HF-IRON`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Medical Wellness & Comorbidity Management
* **Category**: Heart Failure Iron Deficiency Surveillance

#### 1. Scenario Overview
DLP-SCR-64: Heart failure with unassessed iron status. Evaluator triggers ASSOC-HF-IRON (Chronic Condition).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Steve Rogers (DLP-SCR-64)
* **Date of Birth**: `1978-07-04`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for ASSOC-HF-IRON"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Congestive Heart Failure (CHF) with unassessed iron deficiency
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Clinical Intake ➔ Step 3: Medical History & Chronic Conditions
* **Visible Field Label on Screen**: **"Documented Congestive Heart Failure (CHF)"**
* **Triggering Data Value on Screen**: `Diagnoses: Heart Failure with Reduced Ejection Fraction (ICD-10 I50.2) with unassessed serum iron / ferritin`
* **Programmatic Evaluation Trigger**: `diagnoses.includes('heart failure|I50') && !documentsPresent.includes('iron_deficiency_screen')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `ASSOC-HF-IRON: Heart Failure iron deficiency surveillance` — *Heart failure with unassessed iron status. Serum ferritin and transferrin saturation testing recommended per ACC/AHA guidelines.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Co-occurring iron deficiency monitoring in cardiovascular disease.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Patient carries heart failure diagnosis (I50.x) without serum ferritin and transferrin saturation testing within 12 months.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Crucial for assessing functional tolerance and peri-procedural fluid/vasomotor stability before prolonged aesthetic or wellness treatments.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: prompts clinician to order iron panel to evaluate for IV iron therapy.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---

### DLP-SCR-65: ASSOC-DM-NAFLD Chronic Condition — Peter Parker (DLP-SCR-65)

* **Target Practice**: ReCenter Oasis LLC (MedSpa)
* **Rule Classification**: **CLINICAL ALERT / ADVISORY (CLINICAL ACTION REQUIRED)**
* **Rule ID**: `ASSOC-DM-NAFLD`
* **Card Face Indicator Chip**: `⚠ 1 Clinical Alert(s)`
* **MedSpa Domain**: MedSpa Medical Wellness & Comorbidity Management
* **Category**: Metabolic Liver Disease (MASLD / MASH) Screening

#### 1. Scenario Overview
DLP-SCR-65: Type 2 diabetes with unassessed fatty liver. Evaluator triggers ASSOC-DM-NAFLD (Chronic Condition).

#### 2. Patient Demographics & Submitted Registration Profile
* **Legal Name**: Peter Parker (DLP-SCR-65)
* **Date of Birth**: `1994-08-10`
* **Administrative Gender**: `M`
* **Visit Reason / Chief Complaint**: "Aesthetic consultation and screening evaluation for ASSOC-DM-NAFLD"
* **Target Initial Lane**: `undefined` (Lane undefined)
* **Submitted Intake Payload Characteristics**:
  - MedSpa Condition Data: Type 2 Diabetes Mellitus with unassessed Metabolic Dysfunction-Associated Steatohepatitis
  - Core Registration Defaults: 93 baseline fields submitted through portal auth/registration.

#### 3. Screen-Identifiable Trigger Elements (Point-to-Screen Guide)
* **Screen / Form Location**: Clinical Intake ➔ Step 3: Medical History & Chronic Conditions
* **Visible Field Label on Screen**: **"Documented Type 2 Diabetes Mellitus"**
* **Triggering Data Value on Screen**: `Diagnoses: Type 2 Diabetes Mellitus (ICD-10 E11.9) with unassessed nonalcoholic fatty liver disease`
* **Programmatic Evaluation Trigger**: `diagnoses.includes('diabet|E11') && !diagnoses.includes('fatty liver|nafld|mash|masld') && !documentsPresent.includes('nafld_assessment')`
* **Card Face Indicator Chip (Point to Card)**: `[⚠ 1 Clinical Alert(s)]` (Amber Warning Chip on Card Face)
* **Drawer Alert Box (Point to Drawer)**:
  > 🟡 **⚠ CLINICAL ALERT** ➔ `ASSOC-DM-NAFLD: Metabolic liver disease (MASLD / MASH) screening` — *Type 2 diabetes with unassessed fatty liver. FIB-4 index or hepatic ultrasound screening recommended per ADA guidelines.*
* **Workflow Advance Gate Enforcement**:
  > Clinical Advisory Alert. Co-occurring metabolic liver disease surveillance in diabetes.

#### 4. Screening Rule Evaluation & Trigger Logic
* **Trigger Mechanism**: Patient carries Type 2 Diabetes diagnosis (E11.x) or metabolic syndrome without hepatic transaminases (ALT/AST) and FIB-4 noninvasive fibrosis score within 12 months.
* **Clinical & Regulatory Rationale (MedSpa Focus)**: Guides safe initiation of medical weight loss pharmacotherapy (GLP-1 receptor agonists) and monitors liver health in MedSpa wellness programs.
* **Workflow Gating & Resolution**:
  - **Board Placement**: Card lands strictly in `review_registration`.
  - **Advance Gate**: Clinical Alert: prompts calculation of FIB-4 score and liver ultrasound.
  - **Automated Invariant Assertion**: `Landed in review_registration with ⚠ 1 Clinical Alert(s) and screening indicators verified in drawer.`

---
