# CF Tracking — Field-Level Detail (part 39 of 40)

Companion to [PracticeForceOneCFTracking](PracticeForceOneCFTracking). Domains in this part: **GYN Oncology**, **Genetics**, **Hospice / Palliative Care**, **Immunology**, **Kanban**, **OB/GYN / Endocrinology**, **Occupational Health**, **Patient**, **Pediatric Hematology**, **Pediatric Oncology**, **Pediatrics / Developmental**, **Pharmacy**, **Providers**, **Rehabilitation**, **Remote Patient Monitoring**, **Reports**, **Reproductive Endocrinology**, **Research**, **Settings**, **Spine Surgery**, **Surgery/Emergency**, **User Settings**, **AI**, **Administrative**, **Allergy-Immunology**, **Analytics**, **Bariatric Surgery**, **Cardiology/EP**, **Clinical Pharmacology**, **Clinical Pharmacology / Toxicology**, **Communications**, **Dashboard**, **Dermatology / Allergy**, **Dermatology / Oncology**, **Dermatology/Oncology**, **Diagnostics**, **ENT / Allergy**, **ENT / Audiology**, **ENT / Head and Neck**, **Endocrinology / Oncology**.

Every field of every published CF definition in these domains, exactly as the runtime renders it (read live from `/api/form-configurations`). `bind` is the write target when the definition overrides the field id.

## GYN Oncology

### Ovarian Cancer Follow-Up — `ovarian_cancer_followup_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Ovarian Cancer Surveillance Visit | Patient & Cancer Characteristics | `patientId` | Patient | `typeahead` | Y |  |  |
| Ovarian Cancer Surveillance Visit | Patient & Cancer Characteristics | `visitDate` | Visit Date | `date` | Y |  |  |
| Ovarian Cancer Surveillance Visit | Patient & Cancer Characteristics | `provider` | GYN Oncologist | `typeahead` | Y |  |  |
| Ovarian Cancer Surveillance Visit | Patient & Cancer Characteristics | `histology` | Ovarian Cancer Histology | `select` | Y |  |  |
| Ovarian Cancer Surveillance Visit | Patient & Cancer Characteristics | `figo` | FIGO Stage | `select` | Y |  |  |
| Ovarian Cancer Surveillance Visit | Patient & Cancer Characteristics | `brca` | BRCA / HRD Status | `select` | Y |  |  |
| Ovarian Cancer Surveillance Visit | Surveillance Assessment | `ca125` | CA-125 Trend (Primary Ovarian Cancer Marker) | `textarea` | Y |  |  |
| Ovarian Cancer Surveillance Visit | Surveillance Assessment | `imagingToxicity` | Maintenance Therapy Toxicity & Imaging | `textarea` | Y |  |  |
| Ovarian Cancer Surveillance Visit | Genetic Testing & Long-Term Plan | `genetics` | Genetic Testing & Family Counseling | `textarea` | Y |  |  |
| Ovarian Cancer Surveillance Visit | Genetic Testing & Long-Term Plan | `plan` | Assessment & Long-Term Plan | `textarea` | Y |  |  |

## Genetics

### Genetic Counseling — `genetic_counseling_cf`

Screen: 1 page(s) · 3 section(s) · 11 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Genetic Counseling Intake | Referral Reason | `reason` | Reason for Referral | `select` |  |  |  |
| Genetic Counseling Intake | Referral Reason | `family_hx_cancer` | Family History of Cancer (type, age, relationship) | `textarea` |  |  |  |
| Genetic Counseling Intake | Referral Reason | `family_hx_genetic` | Known Genetic Conditions in Family | `textarea` |  |  |  |
| Genetic Counseling Intake | Genetic Testing | `prior_genetic_testing` | Prior genetic testing done | `checkbox` |  |  |  |
| Genetic Counseling Intake | Genetic Testing | `prior_test_result` | Prior Test Result Summary (if done) | `text` |  |  |  |
| Genetic Counseling Intake | Genetic Testing | `testing_ordered_today` | Testing Ordered Today | `select` |  |  |  |
| Genetic Counseling Intake | Genetic Testing | `lab` | Testing Laboratory | `text` |  |  |  |
| Genetic Counseling Intake | Psychosocial Assessment | `patient_understanding` | Patient Understanding of Genetics Concepts | `select` |  |  |  |
| Genetic Counseling Intake | Psychosocial Assessment | `emotional_response` | Emotional Response / Psychosocial Concerns | `textarea` |  |  |  |
| Genetic Counseling Intake | Psychosocial Assessment | `insurance_discrimination` | GINA / insurance discrimination concerns discussed | `checkbox` |  |  |  |
| Genetic Counseling Intake | Psychosocial Assessment | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Hereditary Cancer — `genetics_hereditary_cancer_cf`

Screen: 1 page(s) · 4 section(s) · 20 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hereditary Cancer Syndrome Evaluation | Family and Personal Cancer History | `hcs_personal_cancer` | Personal Cancer History (type, age at diagnosis, bilateral) | `textarea` |  |  |  |
| Hereditary Cancer Syndrome Evaluation | Family and Personal Cancer History | `hcs_family_history` | Family Cancer History (first and second degree - cancer type, age, side of family) | `textarea` |  |  |  |
| Hereditary Cancer Syndrome Evaluation | Family and Personal Cancer History | `hcs_ancestry` | Ashkenazi Jewish Ancestry (BRCA1/2 founder mutations) | `select` |  |  |  |
| Hereditary Cancer Syndrome Evaluation | Family and Personal Cancer History | `hcs_referral_indication` | Referral Indication | `select` |  |  |  |
| Hereditary Cancer Syndrome Evaluation | Genetic Testing | `hcs_germline_test_status` | Germline Genetic Testing Status | `select` |  |  |  |
| Hereditary Cancer Syndrome Evaluation | Genetic Testing | `hcs_panel_type` | Testing Panel Type | `select` |  |  |  |
| Hereditary Cancer Syndrome Evaluation | Genetic Testing | `hcs_gene_finding` | Pathogenic Variant Identified | `select` |  |  |  |
| Hereditary Cancer Syndrome Evaluation | Cancer Surveillance Protocol | `hcs_breast_surveillance` | Breast Cancer Surveillance | `select` |  |  |  |
| Hereditary Cancer Syndrome Evaluation | Cancer Surveillance Protocol | `hcs_colorectal_surveillance` | Colorectal Cancer Surveillance | `select` |  |  |  |
| Hereditary Cancer Syndrome Evaluation | Cancer Surveillance Protocol | `hcs_ovarian_surveillance` | Ovarian Cancer Surveillance | `select` |  |  |  |
| Hereditary Cancer Syndrome Evaluation | Cancer Surveillance Protocol | `hcs_endometrial_surveillance` | Endometrial Surveillance (Lynch) | `select` |  |  |  |
| Hereditary Cancer Syndrome Evaluation | Cancer Surveillance Protocol | `hcs_pancreatic_surveillance` | Pancreatic Cancer Surveillance | `select` |  |  |  |
| Hereditary Cancer Syndrome Evaluation | Cancer Surveillance Protocol | `hcs_prostate_surveillance` | Prostate Cancer Surveillance (BRCA2, Lynch) | `select` |  |  |  |
| Hereditary Cancer Syndrome Evaluation | Cancer Surveillance Protocol | `hcs_skin_surveillance` | Skin/Other Surveillance | `select` |  |  |  |
| Hereditary Cancer Syndrome Evaluation | Risk Reduction | `hcs_rrso` | Risk-Reducing Salpingo-Oophorectomy (RRSO) | `select` |  |  |  |
| Hereditary Cancer Syndrome Evaluation | Risk Reduction | `hcs_prophylactic_mastectomy` | Risk-Reducing Mastectomy | `select` |  |  |  |
| Hereditary Cancer Syndrome Evaluation | Risk Reduction | `hcs_chemoprevention_breast` | Chemoprevention (Breast) | `select` |  |  |  |
| Hereditary Cancer Syndrome Evaluation | Risk Reduction | `hcs_cascade_testing` | Cascade Family Testing (inform at-risk relatives) | `select` |  |  |  |
| Hereditary Cancer Syndrome Evaluation | Risk Reduction | `hcs_counselor_referral` | Genetic Counselor Follow-Up | `select` |  |  |  |
| Hereditary Cancer Syndrome Evaluation | Risk Reduction | `hcs_notes` | Additional Notes | `textarea` |  |  |  |

## Hospice / Palliative Care

### Inpatient Symptom Management — `hospice_inpatient_pain_management_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Inpatient Hospice — Symptom Management | Pain Management | `pain_severity` | Pain NRS (0-10; patient-reported or behavioral assessment if non-verbal (CPOT, PAINAD scale for dementia); re-assess Q4h or after each intervention; document pain location, character, radiation, aggravating/relieving; opioid-naive vs. opioid-tolerant (tolerant = ≥60 mg MEDD/day); NRS ≥7 = severe; functional goal: NRS ≤3) | `number` |  |  |  |
| Inpatient Hospice — Symptom Management | Pain Management | `opioid_regimen` | Opioid Dosing at End of Life (morphine preferred (pain + dyspnea); opioid-naive: oral morphine IR 2.5-5 mg Q4h + Q1h PRN (1/6 of total daily dose); IV/SQ if unable to swallow (IV morphine = 3x oral potency); fentanyl patch after stable oral dose established (12.5-25 mcg/hr = 30-60 mg MEDD); hydromorphone for renal impairment; methadone for neuropathic or difficult-to-treat pain (specialized prescribing); titrate 25-50% Q24-48h if ≥4 PRN doses/day used; renal failure: avoid morphine (M6G accumulation), use hydromorphone or fentanyl) | `textarea` |  |  |  |
| Inpatient Hospice — Symptom Management | Dyspnea and Comfort Medications | `dyspnea_tx` | Dyspnea Management | `select` |  |  |  |
| Inpatient Hospice — Symptom Management | Dyspnea and Comfort Medications | `comfort_orders` | Standard Comfort Order Set (PRN orders: morphine Q1h IV for pain/dyspnea; lorazepam 0.5-1 mg IV Q2h for anxiety/terminal restlessness; glycopyrrolate 0.2 mg IV Q4h for secretions; haloperidol 0.5-1 mg IV Q8h for delirium; ondansetron 4 mg IV Q6h for nausea; antiperistaltic for diarrhea; skin care/moisture barrier; mouth care; pressure injury prevention; restrict unnecessary monitoring/vital signs; diet per comfort; chaplain/social work; family support; VSED (voluntarily stopping eating and drinking) counseling if requested by patient) | `text` |  |  |  |

### Palliative Prognostication / ACP — `palliative_care_prognosis_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Palliative Prognostication and Advance Care Planning | Prognosis Tools and Clinical Indicators | `pps_score` | Palliative Performance Scale (PPS) | `select` |  |  |  |
| Palliative Prognostication and Advance Care Planning | Prognosis Tools and Clinical Indicators | `surprise_question` | Surprise Question and Triggers (Surprise Question: "Would you be surprised if this patient died in the next 12 months (or 6 months for hospice)?" No = consider goals-of-care discussion; clinical triggers: unplanned hospitalization, multiple ED visits, weight loss >10%, PPS decline >10% in 1 month, albumin <2.5, refractory symptoms, caregiver burden, patient requests prognosis discussion; SPICT tool: supportive/palliative care needs identification; ICD-10 principal palliative diagnosis required for hospice billing; 6-month prognosis if natural disease course) | `text` |  |  |  |
| Palliative Prognostication and Advance Care Planning | Advance Care Planning and POLST | `acp_documents` | ACP Documents and Scope | `select` |  |  |  |
| Palliative Prognostication and Advance Care Planning | Advance Care Planning and POLST | `family_meeting` | Goals of Care Family Meeting Framework (REMAP: Reframe why we are meeting; Expect emotion + Empathize; Map out patient values; Align with patient values; Plan treatments based on values; or VitalTalk framework: Ask-Tell-Ask; ask what patient knows, tell prognosis in plain language, ask what matters most; avoid: cure-or-comfort dichotomy; lead with values not treatments; use silence after prognosis; normalize that "hoping for the best" and "preparing for the worst" are compatible; document: family meeting note including who attended, what was discussed, decisions made, follow-up plan) | `text` |  |  |  |

## Immunology

### Immunodeficiency — `immunodeficiency_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Immunodeficiency Assessment | Primary Immunodeficiency | `pi_type` | Immunodeficiency Type | `select` |  |  |  |
| Immunodeficiency Assessment | Primary Immunodeficiency | `age_diagnosis` | Age at Diagnosis (years) | `number` |  |  |  |
| Immunodeficiency Assessment | Primary Immunodeficiency | `prior_serious_infections` | Serious infections in past year | `number` |  |  |  |
| Immunodeficiency Assessment | Immunologic Labs | `igg` | IgG (mg/dL) | `number` |  |  |  |
| Immunodeficiency Assessment | Immunologic Labs | `iga` | IgA (mg/dL) | `number` |  |  |  |
| Immunodeficiency Assessment | Immunologic Labs | `igm` | IgM (mg/dL) | `number` |  |  |  |
| Immunodeficiency Assessment | Immunologic Labs | `igg_trough` | IgG Trough Level (if on IVIG) | `number` |  |  |  |
| Immunodeficiency Assessment | Immunologic Labs | `cd4` | CD4 Count (if applicable) | `number` |  |  |  |
| Immunodeficiency Assessment | Treatment and Prophylaxis | `ig_replacement` | Immunoglobulin Replacement | `select` |  |  |  |
| Immunodeficiency Assessment | Treatment and Prophylaxis | `antibiotic_prophylaxis` | Antibiotic prophylaxis prescribed | `checkbox` |  |  |  |
| Immunodeficiency Assessment | Treatment and Prophylaxis | `antifungal_prophylaxis` | Antifungal prophylaxis prescribed | `checkbox` |  |  |  |
| Immunodeficiency Assessment | Treatment and Prophylaxis | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Primary Immunodeficiency — `immunology_primary_immunodeficiency_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Primary Immunodeficiency — Classification, Diagnosis, and Replacement Therapy | Classification and Common Disorders | `pid_f1` | Primary Immunodeficiency Evaluation: CLASSIFICATION IUIS (OVER 450 KNOWN PRIMARY IMMUNODEFICIENCIES; BROADLY (ANTIBODY DEFICIENCIES MOST COMMON 50-60 pct; COMBINED T AND B CELL DEFICIENCIES; PHAGOCYTE DEFECTS; COMPLEMENT DEFICIENCIES; INNATE IMMUNITY DISORDERS; ANTIBODY DEFICIENCIES (COMMON VARIABLE IMMUNODEFICIENCY CVID MOST COMMON SYMPTOMATIC (LATE ONSET OVER 18Y; LOW IgG AND IgA Or IgM; NORMAL OR LOW B CELLS; ABSENT SPECIFIC ANTIBODY RESPONSE VACCINES; SINOPULMONARY INFECTIONS; AUTOIMMUNITY GRANULOMAS MALIGNANCY RISK; MANAGEMENT IV Or SC IMMUNOGLOBULIN LIFELONG; X-LINKED AGAMMAGLOBULINEMIA XLA BRUTON BTK GENE (BOYS ONLY X-LINKED; B-CELLS ABSENT; NO CIRCULATING IMMUNOGLOBULINS; PRESENTS 6-12 MONTHS MATERNAL ANTIBODY WANES; RECURRENT BACTERIAL INFECTIONS ENCAPSULATED ORGANISMS; IVIG REPLACEMENT LIFELONG; IgG SUBCLASS DEFICIENCY: SPECIFIC SUBCLASS LOW IgG1 IgG2 IgG3 Or IgG4; SELECTIVE IgA DEFICIENCY MOST COMMON 1:700 OFTEN ASYMPTOMATIC; SEVERE COMBINED IMMUNODEFICIENCY SCID (T AND B CELL ABSENT; MULTIPLE GENETIC FORMS ADA DEFICIENCY IL2RG X-LINKED; PRESENTS FIRST YEAR LIFE; FATAL WITHOUT TREATMENT; OPPORTUNISTIC INFECTIONS; HEMATOPOIETIC STEM CELL TRANSPLANT HSCT CURATIVE; GENE THERAPY ADENOSINE DEAMINASE ADA-SCID; DIGEORGE SYNDROME 22Q11.2 DELETION (THYMUS HYPOPLASIA; T-CELL DEFICIENCY; CARDIAC DEFECTS TETRALOGY TRUNCUS; HYPOCALCEMIA PARATHYROID; FACIAL FEATURES; SPECTRUM COMPLETE VERSUS PARTIAL; WISKOTT-ALDRICH SYNDROME WAS (BOYS WASp GENE X-LINKED; TRIAD: ECZEMA THROMBOCYTOPENIA INFECTIONS; T CELL AND B CELL DYSFUNCTION; HSCT CURATIVE; CHRONIC GRANULOMATOUS DISEASE CGD (NADPH OXIDASE DEFECT PHAGOCYTES; RECURRENT BACTERIAL FUNGAL INFECTIONS; ASPERGILLUS CATALASE-POSITIVE ORGANISMS; GRANULOMA FORMATION COLITIS; PROPHYLAXIS TMP-SMX ITRACONAZOLE INTERFERON GAMMA; HSCT GENE THERAPY) | `text` |  |  |  |
| Primary Immunodeficiency — Classification, Diagnosis, and Replacement Therapy | Classification and Common Disorders | `pid_f2` | Immunoglobulin Replacement and Diagnosis | `select` |  |  |  |

## Kanban

### Manual Cards — `kanban_manual_cards_cf`

Screen: 2 page(s) · 2 section(s) · 14 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `KANBAN_MANUAL_CARDS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Manual Cards | Card Details | `kmcId` | Card ID | `text` |  |  |  |
| Manual Cards | Card Details | `kmcPatientId` | Patient ID | `text` |  |  |  |
| Manual Cards | Card Details | `kmcPatientName` | Patient Name | `text` |  |  |  |
| Manual Cards | Card Details | `kmcPatientDob` | Date of Birth | `text` |  |  |  |
| Manual Cards | Card Details | `kmcState` | Card State | `select` |  |  |  |
| Manual Cards | Card Details | `kmcRoomNumber` | Room Number | `text` |  |  |  |
| Manual Cards | Card Details | `kmcNote` | Note | `textarea` |  |  |  |
| Manual Cards | Card Details | `kmcPriority` | Priority | `select` |  |  |  |
| Add Manual Card | New Card | `kmcAddPracticeId` | Practice ID | `text` | Y |  |  |
| Add Manual Card | New Card | `kmcAddPatientId` | Patient | `typeahead` |  |  |  |
| Add Manual Card | New Card | `kmcAddState` | Initial State | `select` |  |  |  |
| Add Manual Card | New Card | `kmcAddRoomNumber` | Room Number | `text` |  |  |  |
| Add Manual Card | New Card | `kmcAddNote` | Note | `textarea` |  |  |  |
| Add Manual Card | New Card | `kmcAddPriority` | Priority | `select` |  |  |  |

### Schedule Requests — `kanban_schedule_requests_cf`

Screen: 3 page(s) · 3 section(s) · 18 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `KANBAN_SCHEDULE_REQUESTS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Schedule Requests | Request Details | `ksrId` | Request ID | `text` |  |  |  |
| Schedule Requests | Request Details | `ksrPatientId` | Patient ID | `text` |  |  |  |
| Schedule Requests | Request Details | `ksrPatientName` | Patient | `text` |  |  |  |
| Schedule Requests | Request Details | `ksrPatientDob` | Date of Birth | `text` |  |  |  |
| Schedule Requests | Request Details | `ksrStatus` | Status | `select` |  |  |  |
| Schedule Requests | Request Details | `ksrRequestedDate` | Requested Date | `date` |  |  |  |
| Schedule Requests | Request Details | `ksrSource` | Source | `text` |  |  |  |
| Schedule Requests | Request Details | `ksrNote` | Note | `textarea` |  |  |  |
| Schedule Requests | Request Details | `ksrCreatedAt` | Created | `text` |  |  |  |
| Schedule Requests | Request Details | `ksrUpdatedAt` | Updated | `text` |  |  |  |
| Create Schedule Request | New Request | `ksrAddPracticeId` | Practice ID | `text` | Y |  |  |
| Create Schedule Request | New Request | `ksrAddPatientId` | Patient | `typeahead` |  |  |  |
| Create Schedule Request | New Request | `ksrAddRequestedDate` | Requested Date | `date` |  |  |  |
| Create Schedule Request | New Request | `ksrAddSource` | Source | `select` |  |  |  |
| Create Schedule Request | New Request | `ksrAddNote` | Note | `textarea` |  |  |  |
| Update Request | Update Fields | `ksrUpdId` | Request ID or Patient ID | `text` | Y |  |  |
| Update Request | Update Fields | `ksrUpdStatus` | New Status | `select` |  |  |  |
| Update Request | Update Fields | `ksrUpdRequestedDate` | Requested Date | `date` |  |  |  |

## OB/GYN / Endocrinology

### Gestational Diabetes — `gestational_diabetes_cf`

Screen: 1 page(s) · 3 section(s) · 8 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Gestational Diabetes Follow-Up Visit | Patient & GDM Status | `patientId` | Patient | `typeahead` | Y |  |  |
| Gestational Diabetes Follow-Up Visit | Patient & GDM Status | `visitDate` | Visit Date | `date` | Y |  |  |
| Gestational Diabetes Follow-Up Visit | Patient & GDM Status | `provider` | MFM / Endocrinologist / OB | `typeahead` | Y |  |  |
| Gestational Diabetes Follow-Up Visit | Patient & GDM Status | `ga` | Gestational Age | `text` | Y |  |  |
| Gestational Diabetes Follow-Up Visit | Patient & GDM Status | `gdmManagement` | GDM Management Type | `select` | Y |  |  |
| Gestational Diabetes Follow-Up Visit | Glucose Log Review | `glucoseLog` | Glucose Log Summary (past 2 weeks) | `textarea` | Y |  |  |
| Gestational Diabetes Follow-Up Visit | Glucose Log Review | `fetalGrowth` | Fetal Surveillance Results | `textarea` | Y |  |  |
| Gestational Diabetes Follow-Up Visit | Treatment Adjustment & Delivery Plan | `plan` | Assessment & Management Plan | `textarea` | Y |  |  |

### Premature Ovarian Insufficiency — `premature_ovarian_insufficiency_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Premature Ovarian Insufficiency (POI) Management Visit | Patient & Diagnosis | `patientId` | Patient | `typeahead` | Y |  |  |
| Premature Ovarian Insufficiency (POI) Management Visit | Patient & Diagnosis | `visitDate` | Visit Date | `date` | Y |  |  |
| Premature Ovarian Insufficiency (POI) Management Visit | Patient & Diagnosis | `provider` | GYN / Endocrinologist | `typeahead` | Y |  |  |
| Premature Ovarian Insufficiency (POI) Management Visit | Patient & Diagnosis | `poiEtiology` | POI Etiology | `select` | Y |  |  |
| Premature Ovarian Insufficiency (POI) Management Visit | Patient & Diagnosis | `ageOnset` | Age at POI Diagnosis | `number` | Y |  |  |
| Premature Ovarian Insufficiency (POI) Management Visit | Diagnostic Workup | `labs` | Diagnostic Labs (ESH/ASRM Criteria) | `textarea` | Y |  |  |
| Premature Ovarian Insufficiency (POI) Management Visit | Diagnostic Workup | `fertility` | Fertility Counseling | `textarea` | Y |  |  |
| Premature Ovarian Insufficiency (POI) Management Visit | HRT & Long-Term Health | `hrt` | Hormone Replacement Therapy (NON-OPTIONAL in POI) | `textarea` | Y |  |  |
| Premature Ovarian Insufficiency (POI) Management Visit | HRT & Long-Term Health | `plan` | Assessment & Plan | `textarea` | Y |  |  |

## Occupational Health

### Occupational Health / Workers' Comp — `occupational_health_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Occupational Health / Workers' Compensation | Patient & Injury Details | `patientId` | Patient | `typeahead` | Y |  |  |
| Occupational Health / Workers' Compensation | Patient & Injury Details | `visitDate` | Visit Date | `date` | Y |  |  |
| Occupational Health / Workers' Compensation | Patient & Injury Details | `provider` | Provider | `typeahead` | Y |  |  |
| Occupational Health / Workers' Compensation | Patient & Injury Details | `visitType` | Visit Type | `select` | Y |  |  |
| Occupational Health / Workers' Compensation | Patient & Injury Details | `employer` | Employer | `text` | Y |  |  |
| Occupational Health / Workers' Compensation | Patient & Injury Details | `injuryDate` | Date of Injury / Exposure | `date` |  |  |  |
| Occupational Health / Workers' Compensation | Patient & Injury Details | `claimNumber` | WC Claim Number | `text` |  |  |  |
| Occupational Health / Workers' Compensation | Injury Description & Exam | `injuryMechanism` | Mechanism of Injury | `textarea` | Y |  |  |
| Occupational Health / Workers' Compensation | Injury Description & Exam | `currentSymptoms` | Current Symptoms | `textarea` | Y |  |  |
| Occupational Health / Workers' Compensation | Injury Description & Exam | `exam` | Physical Exam | `textarea` | Y |  |  |
| Occupational Health / Workers' Compensation | Work Status & Plan | `diagnosis` | Work-Related Diagnosis | `text` | Y |  |  |
| Occupational Health / Workers' Compensation | Work Status & Plan | `workStatus` | Work Status | `select` | Y |  |  |
| Occupational Health / Workers' Compensation | Work Status & Plan | `restrictions` | Work Restrictions | `textarea` | Y |  |  |
| Occupational Health / Workers' Compensation | Work Status & Plan | `wcPlan` | Treatment Plan & WC Communication | `textarea` | Y |  |  |

### Occupational Medicine — `occupational_medicine_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Occupational Medicine Evaluation | Employment Details | `employer` | Employer Name | `text` |  |  |  |
| Occupational Medicine Evaluation | Employment Details | `job_title` | Job Title | `text` |  |  |  |
| Occupational Medicine Evaluation | Employment Details | `employment_duration_years` | Years in Current Job | `number` |  |  |  |
| Occupational Medicine Evaluation | Employment Details | `visit_type` | Visit Type | `select` |  |  |  |
| Occupational Medicine Evaluation | Injury / Illness Details | `work_related` | Injury / illness is work-related | `checkbox` |  |  |  |
| Occupational Medicine Evaluation | Injury / Illness Details | `incident_date` | Incident / Exposure Date | `date` |  |  |  |
| Occupational Medicine Evaluation | Injury / Illness Details | `body_part` | Body Part Affected | `text` |  |  |  |
| Occupational Medicine Evaluation | Injury / Illness Details | `osha_recordable` | OSHA recordable event | `checkbox` |  |  |  |
| Occupational Medicine Evaluation | Injury / Illness Details | `lost_time` | Lost time from work (>0 days) | `checkbox` |  |  |  |
| Occupational Medicine Evaluation | Work Status Disposition | `work_status` | Work Status | `select` |  |  |  |
| Occupational Medicine Evaluation | Work Status Disposition | `restrictions` | Specific Work Restrictions | `textarea` |  |  |  |
| Occupational Medicine Evaluation | Work Status Disposition | `next_appointment` | Next Appointment / Re-evaluation Date | `date` |  |  |  |
| Occupational Medicine Evaluation | Work Status Disposition | `notes` | Assessment and Plan | `textarea` |  |  |  |

## Patient

### Demographics Log — `patient_demographics_log_cf`

Screen: 1 page(s) · 1 section(s) · 6 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Change History | Audit Log | `changedAt` | Changed at | `text` |  |  |  |
| Change History | Audit Log | `changedBy` | Changed by | `text` |  |  |  |
| Change History | Audit Log | `fieldName` | Field | `text` |  |  |  |
| Change History | Audit Log | `oldValue` | Old value | `text` |  |  |  |
| Change History | Audit Log | `newValue` | New value | `text` |  |  |  |
| Change History | Audit Log | `changeReason` | Change reason | `text` |  |  |  |

### Patient Questionnaire — `patient_self_intake_cf`

Screen: 2 page(s) · 6 section(s) · 17 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Health History (Patient) | About You | `patientId` | Patient | `typeahead` | Y |  |  |
| Health History (Patient) | About You | `visitDate` | Appointment Date | `date` | Y |  |  |
| Health History (Patient) | About You | `completedDate` | Questionnaire Completed Date | `date` | Y |  |  |
| Health History (Patient) | About You | `primaryLanguage` | Preferred Language | `select` |  |  |  |
| Health History (Patient) | Reason for Visit | `visitReason` | Reason for Today's Visit (in your own words) | `textarea` | Y |  |  |
| Health History (Patient) | Reason for Visit | `newPatient` | Is this your first visit to this practice? | `select` |  |  |  |
| Health History (Patient) | Your Health History | `selfReportedConditions` | Current Health Conditions (mark all that apply or add others) | `textarea` |  |  |  |
| Health History (Patient) | Your Health History | `selfReportedSurgeries` | Surgeries in the Past (describe and year) | `textarea` |  |  |  |
| Health History (Patient) | Your Health History | `selfReportedAllergies` | Drug Allergies (list medication and reaction) | `textarea` |  |  |  |
| Medications & Lifestyle | Your Medications | `selfMedList` | Current Medications (include prescription, OTC, vitamins, supplements) | `textarea` | Y |  |  |
| Medications & Lifestyle | Lifestyle & Social History | `smokingStatus2` | Do you smoke or use tobacco? | `select` | Y |  |  |
| Medications & Lifestyle | Lifestyle & Social History | `packsPerDay` | If you smoke: how much per day? | `select` |  |  |  |
| Medications & Lifestyle | Lifestyle & Social History | `alcoholUse` | Alcohol Use | `select` | Y |  |  |
| Medications & Lifestyle | Lifestyle & Social History | `exerciseLevel` | Physical Activity | `select` |  |  |  |
| Medications & Lifestyle | Lifestyle & Social History | `livingArrangement` | Living Situation | `select` |  |  |  |
| Medications & Lifestyle | Screening Questions (PHQ-2) | `phq2_1` | Over the last 2 weeks, how often have you felt little interest or pleasure in doing things? | `select` | Y |  |  |
| Medications & Lifestyle | Screening Questions (PHQ-2) | `phq2_2` | Over the last 2 weeks, how often have you felt down, depressed, or hopeless? | `select` | Y |  |  |

## Pediatric Hematology

### Pediatric ITP — `pediatric_hematology_itp_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Immune Thrombocytopenia — Diagnosis, Acute Treatment, and Chronic ITP | ITP Diagnosis and Workup | `itp_criteria` | Diagnostic Criteria (ASH 2019 ITP Guidelines; isolated thrombocytopenia (plt <100,000/mm3) in otherwise healthy child; EXCLUSION of other causes; CBC with differential: isolated low platelets + normal Hgb + normal WBC; peripheral blood smear: large platelets (megathrombocytes), no clumping (rule out pseudothrombocytopenia from EDTA), no schistocytes (TTP/HUS), no blasts (leukemia); PRIMARY ITP: no underlying cause; SECONDARY ITP: associated with SLE, antiphospholipid syndrome, HIV, HCV, H. pylori, drug-induced; workup: ASH 2019 recommends MINIMAL workup for classic presentation; bone marrow biopsy NOT routine (only if atypical features: anemia, lymphadenopathy, suspicious smear, concern for other disease); ANA for SLE screen if clinical features; HIV/HCV testing in adolescents or risk factors) | `text` |  |  |  |
| Immune Thrombocytopenia — Diagnosis, Acute Treatment, and Chronic ITP | ITP Diagnosis and Workup | `phases` | ITP Phase Classification and Bleeding Severity | `select` |  |  |  |
| Immune Thrombocytopenia — Diagnosis, Acute Treatment, and Chronic ITP | Acute Treatment and Chronic ITP Management | `ivig_steroids` | IVIG, Corticosteroids, and Anti-D (IVIG 1 g/kg IV: rapid response (hours-days); increase plt 20-30,000 by 24-48h; hold 1-2 doses; may repeat Q3-4 weeks; adverse effects: infusion reaction, headache (aseptic meningitis 10%), hemolytic anemia in blood type A/B/AB; anti-D immunoglobulin (WinRho): for Rh+ non-splenectomized patients; 75 mcg/kg IV; mechanism: RBC-antibody complex saturates Fc receptors; less effective but fewer infusions; AVOID if Hgb <10 or signs hemolysis; corticosteroids: prednisone 1-2 mg/kg/day x 2-4 weeks then taper; dexamethasone 20-40 mg/m2 x 4 days; equivalent platelet response; steroids: concerns with long-term use; first-line for newly diagnosed ITP; combination: IVIG + steroids in life-threatening bleed) | `text` |  |  |  |
| Immune Thrombocytopenia — Diagnosis, Acute Treatment, and Chronic ITP | Acute Treatment and Chronic ITP Management | `chronic_management` | Chronic ITP Second-Line Management | `select` |  |  |  |

### Pediatric Sickle Cell — `pediatric_sickle_cell_cf`

Screen: 1 page(s) · 3 section(s) · 8 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Sickle Cell Disease Management Visit | Patient & Genotype | `patientId` | Patient | `typeahead` | Y |  |  |
| Pediatric Sickle Cell Disease Management Visit | Patient & Genotype | `visitDate` | Visit Date | `date` | Y |  |  |
| Pediatric Sickle Cell Disease Management Visit | Patient & Genotype | `provider` | Pediatric Hematologist | `typeahead` | Y |  |  |
| Pediatric Sickle Cell Disease Management Visit | Patient & Genotype | `childAge` | Age (years) | `number` | Y |  |  |
| Pediatric Sickle Cell Disease Management Visit | Patient & Genotype | `genotype` | SCD Genotype | `select` | Y |  |  |
| Pediatric Sickle Cell Disease Management Visit | Disease Status & Labs | `labs` | Laboratory Assessment | `textarea` | Y |  |  |
| Pediatric Sickle Cell Disease Management Visit | Disease Status & Labs | `crisis` | Pain Crisis & Complications Review | `textarea` | Y |  |  |
| Pediatric Sickle Cell Disease Management Visit | Treatment Plan | `plan` | Assessment & Treatment Plan | `textarea` | Y |  |  |

## Pediatric Oncology

### Pediatric ALL — `pediatric_oncology_leukemia_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric ALL — Risk Stratification, MRD, CNS, and Relapsed | Risk Stratification and Prognostic Factors | `risk_stratification` | Pediatric ALL Risk Groups (COG CLASSIFICATION; STANDARD RISK (SR): age 1-9.99 years + WBC <50,000/uL (initial); favorable cytogenetics (ETV6-RUNX1/TEL-AML1; high hyperdiploidy: >50 chromosomes); MRD negative at end-induction; HIGH RISK (HR): age >=10 OR WBC >=50,000; or SR with MRD positive or unfavorable cytogenetics; VERY HIGH RISK: Ph+ (BCR-ABL1); Ph-like ALL (CRLF2 rearrangement, JAK2 mutation, ABL-class); hypodiploidy (<44 chromosomes); KMT2A (MLL) rearrangement; iAMP21; early T-cell precursor (ETP-ALL); UNFAVORABLE CYTOGENETICS: t(9;22) Ph+: most common in adults with ALL (25%); rare in children (3%); ALL Ph+: imatinib/dasatinib + chemotherapy (TKI improves outcomes dramatically); BCR-ABL1-like: CRLF2 overexpression (JAK inhibitor trials), ABL-class (ruxolitinib, imatinib); TCF3-HLF (extremely poor prognosis); FAVORABLE CYTOGENETICS: ETV6-RUNX1 (TEL-AML1): 25% pediatric ALL; excellent prognosis (90%+ EFS); High hyperdiploidy (trisomies 4,10,17): favorable; DUX4-rearranged (excellent prognosis); IKZF1 deletion: poor prognosis in B-ALL; T-ALL: 15% pediatric ALL; overall good outcome; ETP-ALL: poor | `text` |  |  |  |
| Pediatric ALL — Risk Stratification, MRD, CNS, and Relapsed | Risk Stratification and Prognostic Factors | `treatment_phases` | Treatment Phases and Protocol Overview | `select` |  |  |  |
| Pediatric ALL — Risk Stratification, MRD, CNS, and Relapsed | MRD Monitoring and CNS Prophylaxis | `mrd` | Minimal Residual Disease Monitoring (MRD IMPORTANCE: most powerful prognostic factor in ALL; DEFINITION: residual disease below conventional morphology (>5% blasts); detected by flow cytometry or PCR; SENSITIVITY: flow cytometry 1 in 10,000 cells; PCR 1 in 100,000; MRD TIMEPOINTS: end-induction (day 29-32): MRD <0.01% = favorable; MRD >=0.01% = treatment intensification indicated; MRD AT CONSOLIDATION: critical for risk re-stratification; negative MRD: de-escalate therapy; positive MRD: blinatumomab, inotuzumab, SCT consideration; MRD TECHNIQUES: multiparameter flow cytometry (MFC): leukemia-associated immunophenotype (LAIP); high-throughput sequencing (clonoSEQ): IGH rearrangement tracking; more sensitive; MORPHOLOGIC REMISSION ≠ MRD NEGATIVE: most relapses occur from MRD-positive remission; RELAPSE RISK: MRD >=0.1% end-induction in SR ALL: 50% relapse; MRD CONVERSION (negative to positive): early sign of impending relapse; change therapy; CTDNA-BASED MRD: emerging in liquid biopsy; not yet standard for ALL) | `text` |  |  |  |
| Pediatric ALL — Risk Stratification, MRD, CNS, and Relapsed | MRD Monitoring and CNS Prophylaxis | `cns_relapsed` | CNS Prophylaxis and Relapsed/Refractory ALL | `select` |  |  |  |

### Pediatric Leukemia (ALL) Follow-Up — `pediatric_leukemia_cf`

Screen: 1 page(s) · 3 section(s) · 11 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric ALL Surveillance Visit | Patient & Treatment History | `patientId` | Patient | `typeahead` | Y |  |  |
| Pediatric ALL Surveillance Visit | Patient & Treatment History | `visitDate` | Visit Date | `date` | Y |  |  |
| Pediatric ALL Surveillance Visit | Patient & Treatment History | `provider` | Pediatric Oncologist | `typeahead` | Y |  |  |
| Pediatric ALL Surveillance Visit | Patient & Treatment History | `childAge` | Current Age (years) | `number` | Y |  |  |
| Pediatric ALL Surveillance Visit | Patient & Treatment History | `ageAtDx` | Age at Diagnosis | `number` |  |  |  |
| Pediatric ALL Surveillance Visit | Patient & Treatment History | `allRisk` | ALL Risk Group at Diagnosis | `select` | Y |  |  |
| Pediatric ALL Surveillance Visit | Patient & Treatment History | `treatmentPhase` | Current Treatment/Surveillance Phase | `select` | Y |  |  |
| Pediatric ALL Surveillance Visit | Disease Monitoring | `labs` | CBC & Relapse Screening | `textarea` | Y |  |  |
| Pediatric ALL Surveillance Visit | Disease Monitoring | `symptoms` | Relapse Warning Sign Review | `textarea` | Y |  |  |
| Pediatric ALL Surveillance Visit | Late Effects & Long-Term Survivorship | `lateEffects` | Late Effects of Treatment | `textarea` | Y |  |  |
| Pediatric ALL Surveillance Visit | Late Effects & Long-Term Survivorship | `plan` | Assessment & Plan | `textarea` | Y |  |  |

## Pediatrics / Developmental

### Autism (ASD) Management — `pediatric_autism_cf`

Screen: 1 page(s) · 3 section(s) · 11 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Autism Spectrum Disorder Management Visit | Patient & ASD Profile | `patientId` | Patient | `typeahead` | Y |  |  |
| Autism Spectrum Disorder Management Visit | Patient & ASD Profile | `visitDate` | Visit Date | `date` | Y |  |  |
| Autism Spectrum Disorder Management Visit | Patient & ASD Profile | `provider` | Developmental Pediatrician / Psychiatrist | `typeahead` | Y |  |  |
| Autism Spectrum Disorder Management Visit | Patient & ASD Profile | `childAge` | Age (years) | `number` | Y |  |  |
| Autism Spectrum Disorder Management Visit | Patient & ASD Profile | `asdLevel` | ASD Support Level (DSM-5) | `select` | Y |  |  |
| Autism Spectrum Disorder Management Visit | Patient & ASD Profile | `diagnosisDate` | Date of ASD Diagnosis | `date` |  |  |  |
| Autism Spectrum Disorder Management Visit | Patient & ASD Profile | `currentPlacements` | Current Educational Placement & Services | `text` |  |  |  |
| Autism Spectrum Disorder Management Visit | Functional Assessment | `communication` | Communication & Social Skills Update | `textarea` | Y |  |  |
| Autism Spectrum Disorder Management Visit | Functional Assessment | `behavior` | Behavioral & Sensory Assessment | `textarea` | Y |  |  |
| Autism Spectrum Disorder Management Visit | Medical Management & Plan | `medications` | Medication Review (Comorbidity Management) | `textarea` | Y |  |  |
| Autism Spectrum Disorder Management Visit | Medical Management & Plan | `plan` | Assessment & Plan | `textarea` | Y |  |  |

### Developmental Delay Eval — `pediatric_developmental_delay_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Developmental Delay Evaluation | Patient & Chief Concern | `patientId` | Patient | `typeahead` | Y |  |  |
| Pediatric Developmental Delay Evaluation | Patient & Chief Concern | `visitDate` | Visit Date | `date` | Y |  |  |
| Pediatric Developmental Delay Evaluation | Patient & Chief Concern | `provider` | Developmental Pediatrician | `typeahead` | Y |  |  |
| Pediatric Developmental Delay Evaluation | Patient & Chief Concern | `childAge` | Child Age | `text` |  |  |  |
| Pediatric Developmental Delay Evaluation | Patient & Chief Concern | `referralConcern` | Primary Developmental Concern | `select` | Y |  |  |
| Pediatric Developmental Delay Evaluation | Developmental History | `milestones` | Milestone History | `textarea` | Y |  |  |
| Pediatric Developmental Delay Evaluation | Developmental History | `familySocial` | Family, Social & Risk History | `textarea` | Y |  |  |
| Pediatric Developmental Delay Evaluation | Assessment & Intervention Plan | `assessment` | Developmental Testing Results | `textarea` | Y |  |  |
| Pediatric Developmental Delay Evaluation | Assessment & Intervention Plan | `plan` | Intervention Plan | `textarea` | Y |  |  |

## Pharmacy

### MTM Pharmacy Review — `pharmacy_mtm_comprehensive_cf`

Screen: 1 page(s) · 4 section(s) · 20 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Medication Therapy Management (MTM) Comprehensive Medication Review | CMR Eligibility and Session Info | `mtm_eligibility_criteria` | MTM Eligibility Criteria Met | `select` |  |  |  |
| Medication Therapy Management (MTM) Comprehensive Medication Review | CMR Eligibility and Session Info | `mtm_pharmacist` | Pharmacist Name and Credentials | `text` |  |  |  |
| Medication Therapy Management (MTM) Comprehensive Medication Review | CMR Eligibility and Session Info | `mtm_session_type` | Session Type | `select` |  |  |  |
| Medication Therapy Management (MTM) Comprehensive Medication Review | CMR Eligibility and Session Info | `mtm_session_method` | Session Method | `select` |  |  |  |
| Medication Therapy Management (MTM) Comprehensive Medication Review | CMR Eligibility and Session Info | `mtm_session_minutes` | Session Duration (minutes) | `number` |  |  |  |
| Medication Therapy Management (MTM) Comprehensive Medication Review | Comprehensive Medication Review | `mtm_total_medications` | Total Medications on Current List (Rx + OTC + supplements) | `number` |  |  |  |
| Medication Therapy Management (MTM) Comprehensive Medication Review | Comprehensive Medication Review | `mtm_high_risk_meds` | High-Risk Medications Present (Beers Criteria / ISMP) | `select` |  |  |  |
| Medication Therapy Management (MTM) Comprehensive Medication Review | Comprehensive Medication Review | `mtm_duplicate_therapy` | Duplicate Therapy Identified | `select` |  |  |  |
| Medication Therapy Management (MTM) Comprehensive Medication Review | Comprehensive Medication Review | `mtm_drug_drug` | Drug-Drug Interactions | `select` |  |  |  |
| Medication Therapy Management (MTM) Comprehensive Medication Review | Comprehensive Medication Review | `mtm_drug_disease` | Drug-Disease Contraindications | `select` |  |  |  |
| Medication Therapy Management (MTM) Comprehensive Medication Review | Comprehensive Medication Review | `mtm_medications_detail` | Medications Reviewed (list key medications, indications, concerns) | `textarea` |  |  |  |
| Medication Therapy Management (MTM) Comprehensive Medication Review | Adherence and Cost Management | `mtm_adherence_assessment` | Overall Adherence Assessment | `select` |  |  |  |
| Medication Therapy Management (MTM) Comprehensive Medication Review | Adherence and Cost Management | `mtm_non_adherent_medications` | Non-Adherent Medications and Reasons (cost, side effects, complexity, denial of need) | `textarea` |  |  |  |
| Medication Therapy Management (MTM) Comprehensive Medication Review | Adherence and Cost Management | `mtm_cost_interventions` | Cost Reduction Interventions | `select` |  |  |  |
| Medication Therapy Management (MTM) Comprehensive Medication Review | Adherence and Cost Management | `mtm_refill_sync` | Medication Synchronization | `select` |  |  |  |
| Medication Therapy Management (MTM) Comprehensive Medication Review | Action Plan and Recommendations | `mtm_patient_map` | Personal Medication List (MAP) Provided — medications, doses, indications for patient reference | `textarea` |  |  |  |
| Medication Therapy Management (MTM) Comprehensive Medication Review | Action Plan and Recommendations | `mtm_action_plan` | Medication Action Plan (prioritized list of recommended changes) | `textarea` |  |  |  |
| Medication Therapy Management (MTM) Comprehensive Medication Review | Action Plan and Recommendations | `mtm_provider_recommendations` | Recommendations Communicated to Prescribing Provider (clinical issues, drug interactions, cost concerns) | `textarea` |  |  |  |
| Medication Therapy Management (MTM) Comprehensive Medication Review | Action Plan and Recommendations | `mtm_followup_plan` | Follow-Up Plan | `select` |  |  |  |
| Medication Therapy Management (MTM) Comprehensive Medication Review | Action Plan and Recommendations | `mtm_outcomes` | MTM Outcomes and Patient Education Provided | `textarea` |  |  |  |

### MTM Visit — `medication_therapy_management_cf`

Screen: 1 page(s) · 3 section(s) · 17 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Medication Therapy Management Session | Session Details | `session_type` | Session Type | `select` |  |  |  |
| Medication Therapy Management Session | Session Details | `total_medications` | Total Medications (all Rx + OTC + supplements) | `number` |  |  |  |
| Medication Therapy Management Session | Session Details | `adherence_concerns` | Non-adherence identified as concern | `checkbox` |  |  |  |
| Medication Therapy Management Session | Drug-Related Problems (DRP) | `unnecessary_drug` | Unnecessary drug / no indication | `checkbox` |  |  |  |
| Medication Therapy Management Session | Drug-Related Problems (DRP) | `need_additional` | Need for additional drug therapy (untreated condition) | `checkbox` |  |  |  |
| Medication Therapy Management Session | Drug-Related Problems (DRP) | `ineffective_drug` | Ineffective drug (better agent available) | `checkbox` |  |  |  |
| Medication Therapy Management Session | Drug-Related Problems (DRP) | `dose_too_low` | Dosage too low | `checkbox` |  |  |  |
| Medication Therapy Management Session | Drug-Related Problems (DRP) | `adverse_drug_reaction` | Adverse drug reaction identified | `checkbox` |  |  |  |
| Medication Therapy Management Session | Drug-Related Problems (DRP) | `dose_too_high` | Dosage too high / toxicity concern | `checkbox` |  |  |  |
| Medication Therapy Management Session | Drug-Related Problems (DRP) | `non_adherence` | Non-adherence (patient not taking medication) | `checkbox` |  |  |  |
| Medication Therapy Management Session | Drug-Related Problems (DRP) | `drug_interaction` | Drug-drug or drug-disease interaction identified | `checkbox` |  |  |  |
| Medication Therapy Management Session | Recommendations | `drp_description` | DRP Details and Recommendations | `textarea` |  |  |  |
| Medication Therapy Management Session | Recommendations | `physician_communication` | Recommendation communicated to prescriber | `checkbox` |  |  |  |
| Medication Therapy Management Session | Recommendations | `physician_accepted` | Prescriber Response | `select` |  |  |  |
| Medication Therapy Management Session | Recommendations | `personal_med_list_given` | Personal Medication List (PML) provided to patient | `checkbox` |  |  |  |
| Medication Therapy Management Session | Recommendations | `map_given` | Medication Action Plan (MAP) provided to patient | `checkbox` |  |  |  |
| Medication Therapy Management Session | Recommendations | `notes` | Additional Notes | `textarea` |  |  |  |

## Providers

### Provider Supervision — `provider_supervision_cf`

Screen: 2 page(s) · 2 section(s) · 9 field(s) · UI LIVE · DB BUILT · tables `PRACTICES`, `PROVIDERS`, `PROVIDER_SUPERVISION`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Supervision Relationships | Relationship Detail | `svId` | ID | `text` |  |  |  |
| Supervision Relationships | Relationship Detail | `svPracticeId` | Practice ID | `text` |  |  |  |
| Supervision Relationships | Relationship Detail | `svSupervisingProviderId` | Supervising Provider ID | `text` |  |  |  |
| Supervision Relationships | Relationship Detail | `svRenderingProviderId` | Rendering Provider ID | `text` |  |  |  |
| Supervision Relationships | Relationship Detail | `svRelationshipType` | Relationship Type | `select` |  |  |  |
| Add Supervision Relationship | New Relationship | `svAddPracticeId` | Practice ID | `text` | Y |  |  |
| Add Supervision Relationship | New Relationship | `svAddSupervisingId` | Supervising Provider | `typeahead` |  |  |  |
| Add Supervision Relationship | New Relationship | `svAddRenderingId` | Rendering Provider | `typeahead` |  |  |  |
| Add Supervision Relationship | New Relationship | `svAddRelType` | Relationship Type | `select` | Y |  |  |

### Provider Teams — `provider_teams_cf`

Screen: 2 page(s) · 2 section(s) · 10 field(s) · UI LIVE · DB BUILT · tables `PRACTICES`, `PROVIDERS`, `PROVIDER_TEAMS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Provider Teams | Team Detail | `ptId` | ID | `text` |  |  |  |
| Provider Teams | Team Detail | `ptPracticeId` | Practice ID | `text` |  |  |  |
| Provider Teams | Team Detail | `ptName` | Team Name | `text` |  |  |  |
| Provider Teams | Team Detail | `ptDescription` | Description | `textarea` |  |  |  |
| Provider Teams | Team Detail | `ptLeadProviderId` | Lead Provider ID | `text` |  |  |  |
| Provider Teams | Team Detail | `ptIsActive` | Active | `checkbox` |  |  |  |
| Create Team | New Team | `ptCreatePracticeId` | Practice ID | `text` | Y |  |  |
| Create Team | New Team | `ptCreateName` | Team Name | `text` | Y |  |  |
| Create Team | New Team | `ptCreateDescription` | Description | `textarea` |  |  |  |
| Create Team | New Team | `ptCreateLeadId` | Lead Provider | `typeahead` |  |  |  |

## Rehabilitation

### Lymphedema — `lymphedema_cf`

Screen: 1 page(s) · 2 section(s) · 9 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Lymphedema Assessment and Management | Etiology and Stage | `etiology` | Etiology | `select` |  |  |  |
| Lymphedema Assessment and Management | Etiology and Stage | `affected_limb` | Affected Extremity | `select` |  |  |  |
| Lymphedema Assessment and Management | Etiology and Stage | `iss_stage` | ISL Stage | `select` |  |  |  |
| Lymphedema Assessment and Management | Etiology and Stage | `limb_volume_diff` | Limb Volume Differential (%) | `number` |  |  |  |
| Lymphedema Assessment and Management | Treatment | `cdt_enrolled` | Complete Decongestive Therapy (CDT) enrolled | `checkbox` |  |  |  |
| Lymphedema Assessment and Management | Treatment | `compression_garment` | Compression garment measured and ordered | `checkbox` |  |  |  |
| Lymphedema Assessment and Management | Treatment | `ipc_device` | Intermittent pneumatic compression (IPC) device ordered | `checkbox` |  |  |  |
| Lymphedema Assessment and Management | Treatment | `skin_care_counseled` | Skin care / infection prevention counseled | `checkbox` |  |  |  |
| Lymphedema Assessment and Management | Treatment | `notes` | Assessment and Plan | `textarea` |  |  |  |

### PM&R Consult — `physiatry_consult_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Physical Medicine & Rehabilitation Consult | Referral Reason | `referral_reason` | Reason for Referral | `select` |  |  |  |
| Physical Medicine & Rehabilitation Consult | Referral Reason | `functional_goal` | Stated Functional Goal | `text` |  |  |  |
| Physical Medicine & Rehabilitation Consult | Functional Assessment | `fim_self_care` | FIM Self-Care (7–49) | `number` |  |  |  |
| Physical Medicine & Rehabilitation Consult | Functional Assessment | `fim_mobility` | FIM Mobility (5–35) | `number` |  |  |  |
| Physical Medicine & Rehabilitation Consult | Functional Assessment | `fim_cognition` | FIM Cognition (5–35) | `number` |  |  |  |
| Physical Medicine & Rehabilitation Consult | Functional Assessment | `rancho_scale` | Rancho Los Amigos (if TBI) | `select` |  |  |  |
| Physical Medicine & Rehabilitation Consult | Rehabilitation Plan | `rehab_setting` | Rehabilitation Setting | `select` |  |  |  |
| Physical Medicine & Rehabilitation Consult | Rehabilitation Plan | `therapy_goals` | Therapy Goals and Program | `textarea` |  |  |  |
| Physical Medicine & Rehabilitation Consult | Rehabilitation Plan | `equipment` | Equipment / Orthotics / Prosthetics Ordered | `text` |  |  |  |
| Physical Medicine & Rehabilitation Consult | Rehabilitation Plan | `notes` | Assessment and Plan | `textarea` |  |  |  |

## Remote Patient Monitoring

### RPM: Diabetes CGM Review — `rpm_diabetes_cgm_review_cf`

Screen: 1 page(s) · 4 section(s) · 25 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| RPM Diabetes CGM Monthly Clinical Review | CGM Program Status | `rpm_cgm_review_month` | Review Month and Year | `text` |  |  |  |
| RPM Diabetes CGM Monthly Clinical Review | CGM Program Status | `rpm_cgm_device` | CGM Device | `select` |  |  |  |
| RPM Diabetes CGM Monthly Clinical Review | CGM Program Status | `rpm_cgm_sensor_active_pct` | Sensor Active / Wear Time (% of month) | `number` |  |  |  |
| RPM Diabetes CGM Monthly Clinical Review | CGM Program Status | `rpm_cgm_diabetes_type` | Diabetes Type | `select` |  |  |  |
| RPM Diabetes CGM Monthly Clinical Review | CGM Program Status | `rpm_cgm_cpt` | RPM CPT Codes Applicable | `select` |  |  |  |
| RPM Diabetes CGM Monthly Clinical Review | Ambulatory Glucose Profile (AGP) Review | `rpm_cgm_avg_glucose` | Average Glucose This Month (mg/dL) | `number` |  |  |  |
| RPM Diabetes CGM Monthly Clinical Review | Ambulatory Glucose Profile (AGP) Review | `rpm_cgm_gmi` | Glucose Management Indicator (GMI) — estimated A1C | `text` |  |  |  |
| RPM Diabetes CGM Monthly Clinical Review | Ambulatory Glucose Profile (AGP) Review | `rpm_cgm_time_in_range` | Time in Range 70-180 mg/dL (%) | `number` |  |  |  |
| RPM Diabetes CGM Monthly Clinical Review | Ambulatory Glucose Profile (AGP) Review | `rpm_cgm_time_above_180` | Time Above Range (above 180 mg/dL) (%) | `number` |  |  |  |
| RPM Diabetes CGM Monthly Clinical Review | Ambulatory Glucose Profile (AGP) Review | `rpm_cgm_time_above_250` | Time Very High (above 250 mg/dL) (%) | `number` |  |  |  |
| RPM Diabetes CGM Monthly Clinical Review | Ambulatory Glucose Profile (AGP) Review | `rpm_cgm_time_below_70` | Time Below Range (below 70 mg/dL) (%) | `number` |  |  |  |
| RPM Diabetes CGM Monthly Clinical Review | Ambulatory Glucose Profile (AGP) Review | `rpm_cgm_time_below_54` | Time Very Low (below 54 mg/dL) (%) | `number` |  |  |  |
| RPM Diabetes CGM Monthly Clinical Review | Ambulatory Glucose Profile (AGP) Review | `rpm_cgm_cv` | Glucose Coefficient of Variation (CV%) — variability index | `text` |  |  |  |
| RPM Diabetes CGM Monthly Clinical Review | Ambulatory Glucose Profile (AGP) Review | `rpm_cgm_tir_target` | TIR Target Achievement | `select` |  |  |  |
| RPM Diabetes CGM Monthly Clinical Review | Hypoglycemia Pattern Analysis | `rpm_cgm_hypo_episodes` | Number of Hypoglycemic Episodes (below 70 mg/dL) This Month | `number` |  |  |  |
| RPM Diabetes CGM Monthly Clinical Review | Hypoglycemia Pattern Analysis | `rpm_cgm_severe_hypo` | Severe Hypoglycemia Events (below 54 mg/dL) This Month | `number` |  |  |  |
| RPM Diabetes CGM Monthly Clinical Review | Hypoglycemia Pattern Analysis | `rpm_cgm_hypo_pattern` | Hypoglycemia Pattern | `select` |  |  |  |
| RPM Diabetes CGM Monthly Clinical Review | Hypoglycemia Pattern Analysis | `rpm_cgm_hypo_awareness` | Hypoglycemia Awareness Status | `select` |  |  |  |
| RPM Diabetes CGM Monthly Clinical Review | Hypoglycemia Pattern Analysis | `rpm_cgm_hypo_action` | Hypoglycemia Management Action | `select` |  |  |  |
| RPM Diabetes CGM Monthly Clinical Review | Medication Titration and Clinical Plan | `rpm_cgm_regimen` | Current Diabetes Medication Regimen (insulin doses, oral agents, GLP-1, SGLT2) | `textarea` |  |  |  |
| RPM Diabetes CGM Monthly Clinical Review | Medication Titration and Clinical Plan | `rpm_cgm_insulin_change` | Insulin Titration Decision | `select` |  |  |  |
| RPM Diabetes CGM Monthly Clinical Review | Medication Titration and Clinical Plan | `rpm_cgm_a1c_check` | A1C Lab Check | `select` |  |  |  |
| RPM Diabetes CGM Monthly Clinical Review | Medication Titration and Clinical Plan | `rpm_cgm_office_visit` | In-Person Visit Indicated | `select` |  |  |  |
| RPM Diabetes CGM Monthly Clinical Review | Medication Titration and Clinical Plan | `rpm_cgm_next_review` | Next RPM Monthly Review Date | `date` |  |  |  |
| RPM Diabetes CGM Monthly Clinical Review | Medication Titration and Clinical Plan | `rpm_cgm_notes` | Clinical Notes and Patient Communication (key discussion points, glucose education, goals) | `textarea` |  |  |  |

### RPM: Hypertension Review — `rpm_hypertension_review_cf`

Screen: 1 page(s) · 4 section(s) · 22 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| RPM Hypertension Monthly Clinical Review | RPM Program Status | `rpm_htn_review_month` | Review Month and Year | `text` |  |  |  |
| RPM Hypertension Monthly Clinical Review | RPM Program Status | `rpm_htn_device` | BP Monitoring Device | `select` |  |  |  |
| RPM Hypertension Monthly Clinical Review | RPM Program Status | `rpm_htn_days_monitored` | Days with BP Readings This Month | `number` |  |  |  |
| RPM Hypertension Monthly Clinical Review | RPM Program Status | `rpm_htn_readings_count` | Total Readings Transmitted This Month | `number` |  |  |  |
| RPM Hypertension Monthly Clinical Review | RPM Program Status | `rpm_htn_cpt` | Applicable CPT Codes This Month | `select` |  |  |  |
| RPM Hypertension Monthly Clinical Review | Blood Pressure Readings and Trend | `rpm_htn_avg_systolic` | Average Systolic BP This Month (mmHg) | `number` |  |  |  |
| RPM Hypertension Monthly Clinical Review | Blood Pressure Readings and Trend | `rpm_htn_avg_diastolic` | Average Diastolic BP This Month (mmHg) | `number` |  |  |  |
| RPM Hypertension Monthly Clinical Review | Blood Pressure Readings and Trend | `rpm_htn_avg_morning` | Average Morning BP (before medications) | `text` |  |  |  |
| RPM Hypertension Monthly Clinical Review | Blood Pressure Readings and Trend | `rpm_htn_avg_evening` | Average Evening BP | `text` |  |  |  |
| RPM Hypertension Monthly Clinical Review | Blood Pressure Readings and Trend | `rpm_htn_trend` | BP Trend vs. Last Month | `select` |  |  |  |
| RPM Hypertension Monthly Clinical Review | Blood Pressure Readings and Trend | `rpm_htn_target` | BP Target for This Patient | `select` |  |  |  |
| RPM Hypertension Monthly Clinical Review | Blood Pressure Readings and Trend | `rpm_htn_target_met` | Target BP Achieved This Month | `select` |  |  |  |
| RPM Hypertension Monthly Clinical Review | Blood Pressure Readings and Trend | `rpm_htn_elevated_alerts` | Number of Hypertensive Urgency Alerts (above 180/120) This Month | `number` |  |  |  |
| RPM Hypertension Monthly Clinical Review | Symptom Review and Adherence | `rpm_htn_symptoms` | Hypertension-Related Symptoms | `select` |  |  |  |
| RPM Hypertension Monthly Clinical Review | Symptom Review and Adherence | `rpm_htn_med_adherence` | Medication Adherence | `select` |  |  |  |
| RPM Hypertension Monthly Clinical Review | Symptom Review and Adherence | `rpm_htn_adherence_barriers` | Adherence Barriers Identified | `select` |  |  |  |
| RPM Hypertension Monthly Clinical Review | Symptom Review and Adherence | `rpm_htn_lifestyle` | Lifestyle Factors Reviewed | `select` |  |  |  |
| RPM Hypertension Monthly Clinical Review | Clinical Decision and Plan | `rpm_htn_med_change` | Medication Plan | `select` |  |  |  |
| RPM Hypertension Monthly Clinical Review | Clinical Decision and Plan | `rpm_htn_med_regimen` | Current Antihypertensive Regimen (medications, doses, timing) | `textarea` |  |  |  |
| RPM Hypertension Monthly Clinical Review | Clinical Decision and Plan | `rpm_htn_office_visit` | Office Visit Needed | `select` |  |  |  |
| RPM Hypertension Monthly Clinical Review | Clinical Decision and Plan | `rpm_htn_next_review` | Next RPM Monthly Review Date | `date` |  |  |  |
| RPM Hypertension Monthly Clinical Review | Clinical Decision and Plan | `rpm_htn_notes` | Clinical Notes and Patient Communication Summary | `textarea` |  |  |  |

## Reports

### Reports — `reports_cf`

Screen: 2 page(s) · 2 section(s) · 12 field(s) · UI LIVE · DB PARTIAL · tables `APPOINTMENTS`, `AUTHORIZATIONS`, `CLAIMS`, `DENIALS`, `ELIGIBILITY_CHECKS`, `ENCOUNTERS`, `PAYERS_MASTER`, `PAYMENTS`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Report Parameters | Select Report | `repType` | Report Type | `select` | Y |  |  |
| Report Parameters | Select Report | `repPracticeId` | Practice ID (optional filter) | `text` |  |  |  |
| Report Results | Generated Report | `repReportType` | Report Type | `text` |  |  |  |
| Report Results | Generated Report | `repGeneratedAt` | Generated At | `text` |  |  |  |
| Report Results | Generated Report | `repSummaryJson` | Report Data (JSON) | `textarea` |  |  |  |
| Report Results | Generated Report | `repTotalCharges` | Total Charges | `text` |  |  |  |
| Report Results | Generated Report | `repTotalPayments` | Total Payments | `text` |  |  |  |
| Report Results | Generated Report | `repCollectionRate` | Collection Rate (%) | `text` |  |  |  |
| Report Results | Generated Report | `repDenialRate` | Denial Rate (%) | `text` |  |  |  |
| Report Results | Generated Report | `repDaysInAr` | Avg Days in A/R | `text` |  |  |  |
| Report Results | Generated Report | `repTotalBalance` | Total Balance | `text` |  |  |  |
| Report Results | Generated Report | `repRowCount` | Rows | `number` |  |  |  |

### Scheduled Reports — `scheduled_reports_cf`

Screen: 2 page(s) · 4 section(s) · 21 field(s) · UI LIVE · DB BUILT · tables `PRACTICES`, `SCHEDULED_REPORTS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Scheduled Reports | Overview | `srName` | Report Name | `text` |  |  |  |
| Scheduled Reports | Overview | `srReportType` | Report Type | `select` |  |  |  |
| Scheduled Reports | Overview | `srFrequency` | Frequency | `select` |  |  |  |
| Scheduled Reports | Overview | `srRecipients` | Recipients (comma-separated emails) | `text` |  |  |  |
| Scheduled Reports | Overview | `srEnabled` | Enabled | `checkbox` |  |  |  |
| Scheduled Reports | Overview | `srNextRunAt` | Next Run At | `text` |  |  |  |
| Scheduled Reports | Overview | `srLastRunAt` | Last Run At | `text` |  |  |  |
| Scheduled Reports | Overview | `srLastRunStatus` | Last Run Status | `text` |  |  |  |
| Schedule Detail | Report Configuration | `srDetailName` | Name | `text` | Y |  |  |
| Schedule Detail | Report Configuration | `srDetailReportType` | Report Type | `select` | Y |  |  |
| Schedule Detail | Report Configuration | `srDetailReportParams` | Report Params (JSON) | `textarea` |  |  |  |
| Schedule Detail | Report Configuration | `srDetailOutputFormat` | Output Format | `select` |  |  |  |
| Schedule Detail | Schedule | `srDetailFrequency` | Frequency | `select` | Y |  |  |
| Schedule Detail | Schedule | `srDetailDayOfWeek` | Day of Week (0=Sun, 1=Mon�?�) | `number` |  |  |  |
| Schedule Detail | Schedule | `srDetailDayOfMonth` | Day of Month (1-31) | `number` |  |  |  |
| Schedule Detail | Schedule | `srDetailHourOfDay` | Hour of Day (0-23) | `number` |  |  |  |
| Schedule Detail | Schedule | `srDetailTimezone` | Timezone (e.g. America/New_York) | `text` |  |  |  |
| Schedule Detail | Delivery | `srDetailRecipients` | Recipients (comma-separated emails) | `text` | Y |  |  |
| Schedule Detail | Delivery | `srDetailSubjectTemplate` | Subject Template | `text` |  |  |  |
| Schedule Detail | Delivery | `srDetailBodyTemplate` | Body Template | `textarea` |  |  |  |
| Schedule Detail | Delivery | `srDetailEnabled` | Enabled | `checkbox` |  |  |  |

## Reproductive Endocrinology

### ART / IVF Cycle — `reproductive_endocrinology_art_cf`

Screen: 1 page(s) · 3 section(s) · 6 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Assisted Reproductive Technology Cycle Monitoring | Ovarian Reserve Assessment | `amh` | Anti-Mullerian Hormone (AMH ng/mL; <1.0 = diminished; 1.0-3.5 = normal; >3.5 = high/PCOS risk; predict ovarian response to stimulation; low AMH: minimal/poor response; high AMH: OHSS risk) | `number` |  |  |  |
| Assisted Reproductive Technology Cycle Monitoring | Ovarian Reserve Assessment | `afc` | Antral Follicle Count (AFC; transvaginal US; total number 2-10 mm follicles both ovaries; <7 = low reserve; 7-15 = normal; >20 = high response/PCOS; correlates with AMH and oocyte yield) | `number` |  |  |  |
| Assisted Reproductive Technology Cycle Monitoring | Ovarian Reserve Assessment | `fsh_d3` | Day 3 FSH (IU/L; <10 = normal; 10-20 = diminished reserve (interpret with E2); >20 = poor prognosis; CCCT if borderline — clomiphene challenge test) | `number` |  |  |  |
| Assisted Reproductive Technology Cycle Monitoring | ART Cycle Details | `art_type` | ART Procedure | `select` |  |  |  |
| Assisted Reproductive Technology Cycle Monitoring | ART Cycle Details | `stimulation_protocol` | Stimulation Protocol | `select` |  |  |  |
| Assisted Reproductive Technology Cycle Monitoring | OHSS Risk and Prevention | `ohss_risk` | OHSS Risk Level | `select` |  |  |  |

### IVF / ART Protocol — `reproductive_endocrinology_ivf_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| IVF — Ovarian Stimulation, OHSS, and Embryo Transfer | Ovarian Reserve Assessment | `ovarian_reserve` | Ovarian Reserve Testing (AMH (anti-Mullerian hormone): reflects antral follicle count; AMH >1.0 ng/mL = adequate reserve; AMH 0.5-1.0 = low-normal; AMH <0.5 = poor prognosis; antral follicle count (AFC): TVUS D2-3; AFC >=15 = adequate; 5-14 = low; <5 = very poor; FSH basal D2-3: <10 IU/L normal; 10-20 = reduced; >20 = poor responder; estradiol D2-3: <50 pg/mL suppression normal; elevated E2 masks FSH; combined testing; DOR (diminished ovarian reserve): AMH <1.1 ng/mL + AFC <5-7 + basal FSH >10; ovarian aging: AMH peaks 25 years, declines to menopause; POSEIDON classification for poor/suboptimal response) | `text` |  |  |  |
| IVF — Ovarian Stimulation, OHSS, and Embryo Transfer | Ovarian Reserve Assessment | `stimulation_protocol` | Ovarian Stimulation Protocol | `select` |  |  |  |
| IVF — Ovarian Stimulation, OHSS, and Embryo Transfer | OHSS Prevention and Embryo Transfer | `ohss` | OHSS Risk Stratification and Prevention (OHSS: ovarian hyperstimulation syndrome; risk factors: young age, low BMI, PCO/PCOS morphology, AFC >20, AMH >3.4 ng/mL, E2 >2500-3500 pg/mL trigger day, prior OHSS; prevention strategies: GnRH antagonist protocol (allows agonist trigger); GnRH agonist trigger (leuprolide) + freeze all: reduces severe OHSS risk to <1%; cabergoline 0.5 mg/day x 8 days at trigger (dopamine agonist — reduces vascular permeability); albumin infusion at retrieval (modest benefit); FREEZE ALL cycles: all embryos cryopreserved; ET next cycle; avoid hCG trigger in high-risk; coasting (withhold gonadotropins) for 1-3 days; OHSS management: mild/moderate: outpatient fluids, paracentesis for tense ascites; severe: hospitalization, hemoconcentration (Hct >45%), VTE prophylaxis, IVF) | `text` |  |  |  |
| IVF — Ovarian Stimulation, OHSS, and Embryo Transfer | OHSS Prevention and Embryo Transfer | `embryo_transfer` | Embryo Transfer Strategy | `select` |  |  |  |

## Research

### Clinical Trial Screen — `clinical_trial_screening_cf`

Screen: 1 page(s) · 3 section(s) · 15 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Clinical Trial Screening Visit | Trial Details | `trial_title` | Clinical Trial Title | `text` |  |  |  |
| Clinical Trial Screening Visit | Trial Details | `nct_number` | NCT Number (ClinicalTrials.gov) | `text` |  |  |  |
| Clinical Trial Screening Visit | Trial Details | `phase` | Trial Phase | `select` |  |  |  |
| Clinical Trial Screening Visit | Trial Details | `sponsor` | Study Sponsor | `text` |  |  |  |
| Clinical Trial Screening Visit | Trial Details | `randomized` | Randomized controlled trial | `checkbox` |  |  |  |
| Clinical Trial Screening Visit | Trial Details | `blinded` | Blinding | `select` |  |  |  |
| Clinical Trial Screening Visit | Eligibility Screening | `inclusion_met` | All inclusion criteria met | `checkbox` |  |  |  |
| Clinical Trial Screening Visit | Eligibility Screening | `exclusion_met` | No exclusion criteria present | `checkbox` |  |  |  |
| Clinical Trial Screening Visit | Eligibility Screening | `eligibility_summary` | Eligibility Summary Notes | `textarea` |  |  |  |
| Clinical Trial Screening Visit | Eligibility Screening | `consent_obtained` | Informed consent obtained and signed | `checkbox` |  |  |  |
| Clinical Trial Screening Visit | Eligibility Screening | `consent_date` | Consent Date | `date` |  |  |  |
| Clinical Trial Screening Visit | Eligibility Screening | `screen_outcome` | Screen Outcome | `select` |  |  |  |
| Clinical Trial Screening Visit | Baseline Assessments | `baseline_labs_collected` | Baseline labs and assessments collected per protocol | `checkbox` |  |  |  |
| Clinical Trial Screening Visit | Baseline Assessments | `ecog_ps` | ECOG Performance Status (oncology trials) | `select` |  |  |  |
| Clinical Trial Screening Visit | Baseline Assessments | `notes` | Assessment Notes | `textarea` |  |  |  |

### Clinical Trial Visit — `clinical_trial_visit_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Clinical Trial Visit Note | Trial & Visit Identification | `patientId` | Patient | `typeahead` | Y |  |  |
| Clinical Trial Visit Note | Trial & Visit Identification | `visitDate` | Visit Date | `date` | Y |  |  |
| Clinical Trial Visit Note | Trial & Visit Identification | `investigator` | Principal Investigator / Sub-I | `typeahead` | Y |  |  |
| Clinical Trial Visit Note | Trial & Visit Identification | `trialName` | Trial Name / Protocol Number | `text` | Y |  |  |
| Clinical Trial Visit Note | Trial & Visit Identification | `sponsor` | Sponsor | `text` |  |  |  |
| Clinical Trial Visit Note | Trial & Visit Identification | `phase` | Trial Phase | `select` |  |  |  |
| Clinical Trial Visit Note | Trial & Visit Identification | `subjectId` | Subject ID | `text` | Y |  |  |
| Clinical Trial Visit Note | Trial & Visit Identification | `visitName` | Scheduled Visit Name | `text` | Y |  |  |
| Clinical Trial Visit Note | Protocol Assessments | `eligibility` | Eligibility / Inclusion-Exclusion (if screening) | `textarea` |  |  |  |
| Clinical Trial Visit Note | Protocol Assessments | `protocolProcedures` | Protocol-Required Procedures Completed | `textarea` | Y |  |  |
| Clinical Trial Visit Note | Safety & AE Reporting | `adverseEvents` | Adverse Events (CTCAE grading) | `textarea` | Y |  |  |
| Clinical Trial Visit Note | Safety & AE Reporting | `protocolDeviation` | Protocol Deviation / Violation This Visit | `select` |  |  |  |
| Clinical Trial Visit Note | Safety & AE Reporting | `studyDrugStatus` | Study Drug Status | `select` | Y |  |  |

## Settings

### Rx Credentials — `rx_provider_credentials_cf`

Screen: 1 page(s) · 1 section(s) · 7 field(s) · UI LIVE · DB BUILT · tables `PATIENT_INSURANCES`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Rx Provider Credential | Credentials | `provider_id` | Provider | `typeahead` |  |  |  |
| Rx Provider Credential | Credentials | `dea_number` | DEA Number | `text` |  |  |  |
| Rx Provider Credential | Credentials | `dea_expiry` | DEA Expiry | `date` |  |  |  |
| Rx Provider Credential | Credentials | `npi` | NPI | `text` |  |  |  |
| Rx Provider Credential | Credentials | `state_license` | State License # | `text` |  |  |  |
| Rx Provider Credential | Credentials | `state_license_expiry` | License Expiry | `date` |  |  |  |
| Rx Provider Credential | Credentials | `is_active` | Active | `checkbox` |  |  |  |

### Theme Settings — `settings_theme_cf`

Screen: 1 page(s) · 2 section(s) · 8 field(s) · UI LIVE · DB BUILT

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| UI Theme Configuration | Appearance | `sthMode` | Color Mode | `select` |  |  |  |
| UI Theme Configuration | Appearance | `sthPrimaryColor` | Primary Color (hex) | `text` |  |  |  |
| UI Theme Configuration | Appearance | `sthSecondaryColor` | Secondary Color (hex) | `text` |  |  |  |
| UI Theme Configuration | Appearance | `sthAccentColor` | Accent Color (hex) | `text` |  |  |  |
| UI Theme Configuration | Appearance | `sthFontSize` | Font Size | `select` |  |  |  |
| UI Theme Configuration | Layout | `sthSidebarCollapsed` | Sidebar Collapsed by Default | `checkbox` |  |  |  |
| UI Theme Configuration | Layout | `sthCompactMode` | Compact Mode | `checkbox` |  |  |  |
| UI Theme Configuration | Layout | `sthShowNotifications` | Show Notifications | `checkbox` |  |  |  |

## Spine Surgery

### Cervical Spine Surgery — `spine_surgery_cervical_cf`

Screen: 1 page(s) · 3 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Cervical Myelopathy and Radiculopathy Surgical Evaluation | Clinical Presentation | `presentation` | Primary Presentation | `select` |  |  |  |
| Cervical Myelopathy and Radiculopathy Surgical Evaluation | Clinical Presentation | `mjoa_score` | Modified Japanese Orthopedic Association (mJOA) Score (max 18; mild ≥15, moderate 12-14, severe <12; functional scoring: motor/sensation/bladder) | `number` |  |  |  |
| Cervical Myelopathy and Radiculopathy Surgical Evaluation | Imaging Findings | `cord_compression` | Degree of Cord/Nerve Root Compression | `select` |  |  |  |
| Cervical Myelopathy and Radiculopathy Surgical Evaluation | Imaging Findings | `levels_involved` | Levels Involved (e.g., C4-5, C5-6, C6-7; disc herniation vs. degenerative spondylosis with osteophyte; OPLL — ossification posterior longitudinal ligament) | `text` |  |  |  |
| Cervical Myelopathy and Radiculopathy Surgical Evaluation | Surgical Approach | `surgical_approach` | Planned Approach | `select` |  |  |  |

### Lumbar Fusion — `spine_surgery_lumbar_fusion_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Lumbar Fusion Surgical Planning | Indication for Fusion | `fusion_indication` | Fusion Indication | `select` |  |  |  |
| Lumbar Fusion Surgical Planning | Indication for Fusion | `approach` | Fusion Approach | `select` |  |  |  |
| Lumbar Fusion Surgical Planning | Sagittal Alignment Goals | `pi_ll_mismatch` | Pelvic Incidence - Lumbar Lordosis Mismatch (PI - LL in degrees; goal: PI - LL ≤10°; each fusion level adds ~5° lordosis; hyperextension cages preferred) | `number` |  |  |  |
| Lumbar Fusion Surgical Planning | Sagittal Alignment Goals | `bone_health` | Bone Health Assessment | `select` |  |  |  |

## Surgery/Emergency

### Appendicitis — `surgery_appendicitis_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Appendicitis — Diagnosis and Management | Diagnosis and Treatment | `app_f1` | Appendicitis Diagnosis: EPIDEMIOLOGY (Lifetime Risk 7 pct; Peak 10-30Y; Most Common Cause Acute Abdomen Requiring Surgery; Mortality Under 1 pct Uncomplicated; 5 pct Perforated); PATHOPHYSIOLOGY (Luminal Obstruction Fecalith Lymphoid Hyperplasia Tumor Foreign Body -> Bacterial Overgrowth -> Ischemia -> Perforation 24-72H); CLINICAL PRESENTATION (CLASSIC Migration: Periumbilical Pain -> RLQ McBurney Point; Anorexia 100 pct If Present; Nausea Vomiting After Pain; Low-Grade Fever; SIGNS: McBurney Point Tenderness 1/3 Way ASIS to Umbilicus; Rovsing Palpate LLQ Pain Felt RLQ; Psoas Sign Right Hip Extension; Obturator Sign Right Hip Internal Rotation; Dunphy Cough Tenderness RLQ; ATYPICAL: Retrocecal Appendix Psoas Signs; Pelvic Appendix Suprapubic Bladder Symptoms; Children Diffuse Pain Vomiting; ELDERLY Vague Perforation Early; PREGNANCY Fundal Height Displaces Appendix Superiorly; Point Of Maximum Tenderness Shifts); LABS (WBC Elevated 70-80 pct; Elevated CRP; Normal Labs Do Not Exclude; Urine Dip Hematuria Pyuria Proximity Inflamed Appendix); IMAGING (CT ABDOMEN PELVIS WITH CONTRAST GOLD STANDARD 96 Sensitivity 95 Specificity; Fat Stranding Dilated Appendix Over 6 mm Wall Thickening Periappendiceal Fluid Fecalith; ULTRASOUND Preferred Pediatric Pregnant Non-Visualized Appendix 20-30 pct Graded Compression; MRI Pregnancy Gold Standard No Radiation; X-RAY Fecalith Rare; INDETERMINATE CT Consider MRI Or Observe 6-12H Repeat); SCORING: ALVARADO SCORE (Migration Pain +1; Anorexia +1; Nausea Vomit +1; Tenderness RLQ +2; Rebound Tenderness +1; Elevated Temp +1; Leukocytosis +2; Left Shift +1; TOTAL 10; Under 5 Unlikely Discharge; 5-6 Observe; 7-8 Probable OR; Over 9 Definite OR; PEDIATRIC APPENDICITIS SCORE PAS Children 3-18Y Similar Factors; ADULT APPS SCORE UK Multicenter) | `text` |  |  |  |
| Appendicitis — Diagnosis and Management | Diagnosis and Treatment | `app_f2` | Operative vs Non-Operative Management | `select` |  |  |  |

### Bowel Obstruction — `surgery_bowel_obstruction_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Bowel Obstruction — Small and Large Bowel | Diagnosis and Management | `bo_f1` | Bowel Obstruction Evaluation: SBO SMALL BOWEL OBSTRUCTION: ETIOLOGY (ADHESIONS Most Common 60-70 pct Prior Surgery; HERNIAS Inguinal Femoral Ventral Obturator Spigelian Incarcerated Strangulated; MALIGNANCY Extrinsic Or Intraluminal; CROHN STRICTURE IBD; INTUSSUSCEPTION Adults Cancer Lead Point Children Idiopathic; GALLSTONE ILEUS Cholecystoenteric Fistula Gallstone Impaction Terminal Ileum; BEZOAR; VOLVULUS Small Bowel Rare); PRESENTATION (Colicky Abdominal Pain; Vomiting Bilious; Obstipation Constipation Complete; High-Pitched Bowel Sounds; Abdominal Distension; DISTINGUISH PARTIAL vs COMPLETE: Partial Flatus Stool; Complete None); IMAGING: ABDOMINAL X-RAY (Dilated Loops Small Bowel Over 3 cm; Air-Fluid Levels; Stepladder Pattern; Paucity Colon Gas; FREE AIR Perforation; SENSITIVITY LIMITED 66 pct; First Test); CT ABDOMEN PELVIS CONTRAST ORAL IV (GOLD STANDARD 90 pct Sensitivity 94 pct Specificity; Transition Point Etiology; Closed Loop 2 Points Obstruction Or Volvulus C or U Shape; STRANGULATION Signs: Mesenteric Swirl Fat Stranding Wall Thickening Portal Venous Gas Pneumatosis; FREE FLUID PERFORATION Free Air; ORAL CONTRAST To Transition Point = Adhesion Partial vs Strangulation); LABS (CBC Metabolic Lactate BMP; Leukocytosis Fever Tachycardia = Strangulation Ischemia; Elevated Lactate = Ischemia); LBO LARGE BOWEL OBSTRUCTION: ETIOLOGY (COLORECTAL CANCER Most Common 60 pct Sigmoid Descending; DIVERTICULAR STRICTURE; VOLVULUS SIGMOID Most Common LBO Volvulus 10-15 pct; CECAL VOLVULUS; EXTRINSIC COMPRESSION; PSEUDO-OBSTRUCTION OGILVIE); PRESENTATION (Distension Prominent; Constipation Obstipation; CECAL DILATION Over 12 cm Risk Perforation) | `text` |  |  |  |
| Bowel Obstruction — Small and Large Bowel | Diagnosis and Management | `bo_f2` | SBO Management and LBO Volvulus Treatment | `select` |  |  |  |

## User Settings

### My Favorites — `user_favorites_cf`

Screen: 1 page(s) · 2 section(s) · 6 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| My Pinned Items & Favorites | Current Favorites | `entityType` | Filter by Type | `select` |  |  |  |
| My Pinned Items & Favorites | Add Favorite | `entityLabel` | Label | `text` | Y |  |  |
| My Pinned Items & Favorites | Add Favorite | `entityUrl` | URL (optional) | `text` |  |  |  |
| My Pinned Items & Favorites | Add Favorite | `entityTypeNew` | Type | `select` |  |  |  |
| My Pinned Items & Favorites | Add Favorite | `entitySublabel` | Sub-label | `text` |  |  |  |
| My Pinned Items & Favorites | Add Favorite | `icon` | Icon (optional) | `text` |  |  |  |

### Order Preferences — `order_defaults_cf`

Screen: 1 page(s) · 1 section(s) · 6 field(s) · UI LIVE · DB BUILT

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| User Order Preferences | Order Entry Preferences | `defaultLabCompany` | Default Lab Company | `text` |  | defaultLabCompany |  |
| User Order Preferences | Order Entry Preferences | `carryForwardDx` | Carry Forward Diagnosis to Next Order | `checkbox` |  | carryForwardDx |  |
| User Order Preferences | Order Entry Preferences | `hideAliasInSearch` | Hide Aliases in Order Search | `checkbox` |  | hideAliasInSearch |  |
| User Order Preferences | Order Entry Preferences | `suppressLabelPrinterDialog` | Suppress Label Printer Dialog | `checkbox` |  | suppressLabelPrinterDialog |  |
| User Order Preferences | Order Entry Preferences | `defaultToFutureOrder` | Default to Future Order | `checkbox` |  | defaultToFutureOrder |  |
| User Order Preferences | Order Entry Preferences | `singleAssessmentMode` | Single Assessment Mode | `checkbox` |  | singleAssessmentMode |  |

## AI

### ML Predictions — `ML`

Screen: 1 page(s) · 2 section(s) · 9 field(s) · UI LIVE · DB BUILT · tables `CLAIMS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Prediction | Prediction Input (rule-based v1; denial risk + payment estimation) | `mlClaimId` | Claim ID (optional; loads full claim context for prediction) | `text` |  |  |  |
| Prediction | Prediction Input (rule-based v1; denial risk + payment estimation) | `mlPayerId` | Payer ID (inline override) | `text` |  |  |  |
| Prediction | Prediction Input (rule-based v1; denial risk + payment estimation) | `mlTotalCharge` | Total Charge ($ inline override) | `text` |  |  |  |
| Prediction | Prediction Input (rule-based v1; denial risk + payment estimation) | `mlStatus` | Current Claim Status (for rule scoring) | `text` |  |  |  |
| Prediction | Prediction Output (read-only) | `mlRiskScore` | Denial Risk Score (0.0 - 1.0; read-only) | `text` |  |  |  |
| Prediction | Prediction Output (read-only) | `mlRiskLevel` | Risk Level (low/medium/high; read-only) | `text` |  |  |  |
| Prediction | Prediction Output (read-only) | `mlRiskFactors` | Risk Factors (JSON array; read-only) | `textarea` |  |  |  |
| Prediction | Prediction Output (read-only) | `mlEstimatedPayment` | Estimated Payment ($; read-only) | `text` |  |  |  |
| Prediction | Prediction Output (read-only) | `mlModel` | Model Version (read-only) | `text` |  |  |  |

## Administrative

### Prior Authorization — `prior_authorization_cf`

Screen: 1 page(s) · 3 section(s) · 22 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Prior Authorization | Authorization Request | `patientId` | Patient | `typeahead` | Y |  |  |
| Prior Authorization | Authorization Request | `encounterId` | Encounter / Order Reference | `text` |  |  |  |
| Prior Authorization | Authorization Request | `authType` | Authorization Type | `select` | Y |  |  |
| Prior Authorization | Authorization Request | `requestedService` | Service / Drug / Procedure Requested | `text` | Y |  |  |
| Prior Authorization | Authorization Request | `serviceDescription` | Clinical Justification | `textarea` | Y |  |  |
| Prior Authorization | Authorization Request | `diagnosisCodes` | ICD-10 Codes | `text` | Y |  |  |
| Prior Authorization | Authorization Request | `cptCodes` | CPT Codes | `text` |  |  |  |
| Prior Authorization | Authorization Request | `urgency` | Urgency | `select` | Y |  |  |
| Prior Authorization | Authorization Request | `requestedBy` | Requesting Provider | `typeahead` | Y |  |  |
| Prior Authorization | Authorization Request | `requestedStartDate` | Requested Start Date | `date` |  |  |  |
| Prior Authorization | Authorization Request | `requestedEndDate` | Requested End Date | `date` |  |  |  |
| Prior Authorization | Insurance Information | `insuranceName` | Insurance Plan | `text` | Y |  |  |
| Prior Authorization | Insurance Information | `memberId` | Member ID | `text` |  |  |  |
| Prior Authorization | Insurance Information | `groupNumber` | Group Number | `text` |  |  |  |
| Prior Authorization | Insurance Information | `priorAuthPhone` | PA Phone | `text` |  |  |  |
| Prior Authorization | Insurance Information | `priorAuthFax` | PA Fax | `text` |  |  |  |
| Prior Authorization | Authorization Outcome (post-submission) | `authorizationNumber` | Authorization Number (if approved) | `text` |  |  |  |
| Prior Authorization | Authorization Outcome (post-submission) | `approvedStartDate` | Approved Start Date | `date` |  |  |  |
| Prior Authorization | Authorization Outcome (post-submission) | `approvedEndDate` | Approved End Date | `date` |  |  |  |
| Prior Authorization | Authorization Outcome (post-submission) | `approvedUnits` | Approved Units / Quantity | `text` |  |  |  |
| Prior Authorization | Authorization Outcome (post-submission) | `denialReason` | Denial Reason (if denied) | `text` |  |  |  |
| Prior Authorization | Authorization Outcome (post-submission) | `appealDeadline` | Appeal Deadline (if denied) | `date` |  |  |  |

## Allergy-Immunology

### Food Allergy (OIT / OFC) — `allergy_immunology_food_allergy_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Food Allergy — IgE Diagnosis, OFC, OIT, and Anaphylaxis | Food Allergy Diagnosis and Risk Assessment | `ige_diagnosis` | IgE-Mediated Food Allergy Diagnosis (skin prick test (SPT): wheal >=3 mm larger than negative control; serum specific IgE (sIgE); neither SPT nor sIgE alone confirm allergy (sensitivity high, specificity poor); sensitization vs. clinical allergy; gold standard: oral food challenge (OFC/double-blind placebo-controlled food challenge DBPCFC); component-resolved diagnostics (CRD): peanut (Ara h 2 >0.1 kU/L: high PPV for clinical allergy; Ara h 1/3/6; Ara h 8 (birch pollen-related, likely tolerant)); tree nuts (Ana o 3 cashew; Jug r 1 walnut); milk (casein vs. whey — casein less likely to tolerate heated milk); egg (ovomucoid: baked egg intolerant; ovalbumin: may tolerate baked)) | `text` |  |  |  |
| Food Allergy — IgE Diagnosis, OFC, OIT, and Anaphylaxis | Food Allergy Diagnosis and Risk Assessment | `ofc` | Oral Food Challenge Protocol | `select` |  |  |  |
| Food Allergy — IgE Diagnosis, OFC, OIT, and Anaphylaxis | Oral Immunotherapy and Biologics | `peanut_oit` | Oral Immunotherapy (OIT) for Peanut Allergy (Palforzia (peanut OIT; FDA approved Jan 2020; ages 4-17 initial; maintenance 300 mg/day peanut protein; reduces severity of accidental exposure; PALISADE trial: 67% desensitized (able to tolerate 600 mg); does NOT provide full immunity — dietary peanut still restricted; adverse events: abdominal pain most common; eosinophilic esophagitis (EoE) risk 2-3%; anaphylaxis risk; administer with food; avoid exercise 2h after dose; EPICX-4: community OIT; rice flour OIT off-label; egg/milk OIT: PACE trial (egg) — 75% desensitized; tree nut OIT investigational; XOLAIR + OIT combination (dupilumab, omalizumab): safety improvement) | `text` |  |  |  |
| Food Allergy — IgE Diagnosis, OFC, OIT, and Anaphylaxis | Oral Immunotherapy and Biologics | `biologics_allergy` | Biologic Adjuncts for Food Allergy OIT | `select` |  |  |  |

## Analytics

### Quality Measures — `quality_measures_cf`

Screen: 1 page(s) · 1 section(s) · 9 field(s) · UI LIVE · DB BUILT

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Measure Detail | Measure Summary | `measureNumber` | Measure Number | `text` |  |  |  |
| Measure Detail | Measure Summary | `measureName` | Measure Name | `text` |  |  |  |
| Measure Detail | Measure Summary | `category` | Category | `text` |  |  |  |
| Measure Detail | Measure Summary | `measureYear` | Measure Year | `text` |  |  |  |
| Measure Detail | Measure Summary | `eligiblePatients` | Eligible Patients | `number` |  |  |  |
| Measure Detail | Measure Summary | `numeratorMet` | Numerator Met | `number` |  |  |  |
| Measure Detail | Measure Summary | `denominatorExcluded` | Denominator Excluded | `number` |  |  |  |
| Measure Detail | Measure Summary | `performanceRate` | Performance Rate (%) | `number` |  |  |  |
| Measure Detail | Measure Summary | `benchmarkRate` | Benchmark (%) | `number` |  |  |  |

## Bariatric Surgery

### Bariatric Surgery Periop — `bariatric_surgery_periop_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Bariatric Surgery — Perioperative Assessment and Post-op Nutrition | Candidacy Assessment | `bmi_indication` | BMI-Based Indication | `select` |  |  |  |
| Bariatric Surgery — Perioperative Assessment and Post-op Nutrition | Candidacy Assessment | `procedure` | Planned Procedure | `select` |  |  |  |
| Bariatric Surgery — Perioperative Assessment and Post-op Nutrition | Post-op Nutrition and Supplementation | `supplementation` | Lifelong Supplementation Protocol (RYGB: multivitamin with iron (bariatric formula, 2× daily); calcium citrate (NOT carbonate — impaired absorption) 1500 mg/day in divided doses; B12 sublingual or IM 1000 mcg monthly; thiamine 100 mg daily; B1 critical in early post-op and vomiting; DEXA baseline and every 2 years; monitor CBC, iron studies, B12, folate, D3, zinc, copper, PTH, albumin every 3-6 months first year then annually; avoid iron + calcium within 2 hours) | `textarea` |  |  |  |
| Bariatric Surgery — Perioperative Assessment and Post-op Nutrition | Post-op Nutrition and Supplementation | `diet_progression` | Post-op Diet Progression (Week 1: clear liquids; Week 2-4: full liquids + protein shakes; Month 2: pureed; Month 3: soft; Month 4+: regular diet; no carbonated beverages; no alcohol first year (transfer addiction risk); no liquid calories; protein first at meals 60-80 g/day; no NSAIDS (ulcer risk); PPI standard for RYGB × 6-12 months; avoid drinking during meals; 30-minute rule) | `text` |  |  |  |

## Cardiology/EP

### Atrial Flutter (CTI Ablation) — `cardiology_electrophysiology_atrial_flutter_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Atrial Flutter — Classification, Ablation, and Anticoagulation | Flutter Classification and Diagnosis | `flutter_dx` | Atrial Flutter Classification (TYPICAL ATRIAL FLUTTER (CTI-dependent): cavotricuspid isthmus (CTI) dependent re-entry; COUNTERCLOCKWISE (CCW) flutter: most common; sawtooth pattern (negative flutter waves II, III, aVF; positive in V1); CLOCKWISE (CW) flutter: positive in II, III, aVF; negative in V1 (reverse typical); ECG: flutter rate 250-300 bpm; VENTRICULAR RATE: depends on AV conduction (2:1 = 150 bpm most common; 4:1 = 75 bpm; variable); IMPORTANT: 2:1 AV block with heart rate exactly 150 = ALWAYS think flutter; diagnose with vagal maneuver or adenosine (briefly increases AV block, reveals flutter waves); ATYPICAL FLUTTER: non-CTI-dependent; MULTIPLE MECHANISMS: post-cardiac surgery scar; prior RF ablation scar; mitral isthmus; roof-dependent; superior vena cava; DIAGNOSIS: EP study with entrainment mapping; DIFFERENTIATION FROM AFIB: flutter: regular ventricular response (unless variable AV conduction); AFib: irregularly irregular; differentiation can be difficult at rates 150-160; ADENOSINE TEST: 6-12 mg rapid IV push; transiently blocks AV node; reveals flutter waves or AF; atrial activity assessment) | `text` |  |  |  |
| Atrial Flutter — Classification, Ablation, and Anticoagulation | Flutter Classification and Diagnosis | `mechanisms` | Flutter Mechanisms and ECG Patterns | `select` |  |  |  |
| Atrial Flutter — Classification, Ablation, and Anticoagulation | Treatment and Anticoagulation | `cti_ablation` | CTI Ablation Procedure and Outcomes (CTI ABLATION: treatment of choice for typical flutter (Class I); PROCEDURE: radiofrequency or cryoablation; point-by-point RF lesions across CTI; ENDPOINT: bidirectional CTI block (block in both directions confirmed by differential pacing); no flutter inducibility; ACUTE SUCCESS: >95%; RECURRENCE RATE: 5-10% within 2 years (most common: incomplete CTI block); repeat ablation very effective; COMPLICATIONS: AV block (0.5-1%; uncommon; CTI adjacent to AV node); pericardial effusion (<1%); IRRIGATION: irrigated RF tip catheters (cooled tip): more effective lesions; lower steam-pop risk; CRYOABLATION: for CTI; lower risk; less pain; no steam-pop; comparable efficacy; OUTCOMES: better symptoms + QOL vs. antiarrhythmics; flutter elimination in >90%; ATYPICAL FLUTTER ABLATION: more complex; requires 3D mapping; success ~80-85%; higher recurrence than CTI flutter; POST-ABLATION: confirm bidirectional block before finishing; repeat flutter induction; 30-min waiting period; HYBRID APPROACH: if coexisting AFib: ablate flutter + consider AFib ablation in same session; RATE CONTROL: AV nodal agents (beta-blocker, diltiazem, digoxin); RHYTHM CONTROL: cardioversion + ablation) | `text` |  |  |  |
| Atrial Flutter — Classification, Ablation, and Anticoagulation | Treatment and Anticoagulation | `anticoagulation` | Anticoagulation Strategy for Atrial Flutter | `select` |  |  |  |

## Clinical Pharmacology

### Anticoagulation Reversal — `clinical_pharmacology_anticoagulation_reversal_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Anticoagulation Reversal — Emergency Protocols | Warfarin and Vitamin K Antagonist Reversal | `supratherapeutic_inr` | Supratherapeutic INR Management | `select` |  |  |  |
| Anticoagulation Reversal — Emergency Protocols | Warfarin and Vitamin K Antagonist Reversal | `ffp_indication` | FFP Indications (NOT for anticoagulation reversal if PCC available; FFP appropriate for: massive transfusion protocol (MTP) — ratio-based; TTP (plasma exchange); liver disease coagulopathy without PCC available; congenital factor deficiencies without specific concentrate; dose: 10-15 mL/kg = 2-4 units FFP (250 mL each); ABO-compatible; takes 30-60 min to prepare; massive transfusion protocol: 1:1:1 (PRBC:FFP:Plt) — PROPPR trial) | `text` |  |  |  |
| Anticoagulation Reversal — Emergency Protocols | DOAC and Heparin Reversal | `doac_reversal` | DOAC Reversal Agents | `select` |  |  |  |

## Clinical Pharmacology / Toxicology

### Drug Overdose / Antidotes — `clinical_pharmacology_drug_overdose_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Drug Overdose — Antidotes and Toxicologic Management | Toxidrome Identification | `toxidrome_type` | Toxidrome Pattern | `select` |  |  |  |
| Drug Overdose — Antidotes and Toxicologic Management | Toxidrome Identification | `antidotes` | Specific Antidotes Quick Reference (acetaminophen: NAC (N-acetylcysteine) if Rumack-Matthew nomogram or unknown time — 150 mg/kg IV load then 50/100 mg/kg × 4h/16h; digoxin: digoxin Fab (Digibind/DigiFab) 1 vial per 0.8 mg digoxin ingested; methanol/ethylene glycol: fomepizole (4-MP) 15 mg/kg IV load — preferred over ethanol; dialysis; calcium channel blocker/beta-blocker: high-dose insulin (1 unit/kg bolus then 0.5-2 u/kg/hr); calcium gluconate 3g; intralipid 1.5 mL/kg for lipid-soluble drug; serotonin syndrome: cyproheptadine 8 mg PO; heparin: protamine 1 mg/100 units heparin) | `text` |  |  |  |

## Communications

### Outreach Queue — `web_encounter_outreach_cf`

Screen: 1 page(s) · 2 section(s) · 8 field(s) · UI LIVE · DB BUILT · tables `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Encounter Detail | Encounter Information | `reason` | Reason | `text` |  |  |  |
| Encounter Detail | Encounter Information | `encounterChannel` | Channel | `select` |  |  |  |
| Encounter Detail | Encounter Information | `status` | Status | `select` |  |  |  |
| Encounter Detail | Encounter Information | `highPriority` | High Priority | `checkbox` |  |  |  |
| Encounter Detail | Encounter Information | `secureMessageFlag` | Secure Message | `checkbox` |  |  |  |
| Encounter Detail | Encounter Information | `channelPreference` | Contact preference | `select` |  |  |  |
| Encounter Detail | Encounter Information | `assignedTo` | Assigned to | `typeahead` |  |  |  |
| Encounter Detail | Response | `responseText` | Response / Notes | `textarea` |  |  |  |

## Dashboard

### Dashboard — `dashboard_cf`

Screen: 1 page(s) · 2 section(s) · 14 field(s) · UI LIVE · DB BUILT · tables `CLAIMS`, `DENIALS`, `PAYMENTS`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Summary | Claims Summary | `totalClaims` | Total Claims | `number` |  |  |  |
| Summary | Claims Summary | `totalCharges` | Total Charges | `text` |  |  |  |
| Summary | Claims Summary | `totalPaid` | Total Paid | `text` |  |  |  |
| Summary | Claims Summary | `totalBalance` | Total Balance | `text` |  |  |  |
| Summary | Claims Summary | `draftClaims` | Draft Claims | `number` |  |  |  |
| Summary | Claims Summary | `submittedClaims` | Submitted Claims | `number` |  |  |  |
| Summary | Claims Summary | `paidClaims` | Paid Claims | `number` |  |  |  |
| Summary | Claims Summary | `deniedClaims` | Denied Claims | `number` |  |  |  |
| Summary | Denials and Payments | `openDenials` | Open Denials | `number` |  |  |  |
| Summary | Denials and Payments | `deniedAmount` | Denied Amount | `text` |  |  |  |
| Summary | Denials and Payments | `totalPayments` | Total Payments | `number` |  |  |  |
| Summary | Denials and Payments | `totalDenials` | Total Denials | `number` |  |  |  |
| Summary | Denials and Payments | `collectionRate` | Collection Rate (%) | `text` |  |  |  |
| Summary | Denials and Payments | `denialRate` | Denial Rate (%) | `text` |  |  |  |

## Dermatology / Allergy

### Atopic Dermatitis (Adult) — `atopic_dermatitis_adult_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Atopic Dermatitis (Adult) Management Visit | Patient & Disease Severity | `patientId` | Patient | `typeahead` | Y |  |  |
| Atopic Dermatitis (Adult) Management Visit | Patient & Disease Severity | `visitDate` | Visit Date | `date` | Y |  |  |
| Atopic Dermatitis (Adult) Management Visit | Patient & Disease Severity | `provider` | Dermatologist / Allergist | `typeahead` | Y |  |  |
| Atopic Dermatitis (Adult) Management Visit | Patient & Disease Severity | `easi` | EASI Score (Eczema Area and Severity Index) | `number` | Y |  |  |
| Atopic Dermatitis (Adult) Management Visit | Patient & Disease Severity | `scorad` | SCORAD (optional) | `text` |  |  |  |
| Atopic Dermatitis (Adult) Management Visit | Patient & Disease Severity | `itch` | Itch NRS (Numeric Rating Scale, 0-10) | `number` | Y |  |  |
| Atopic Dermatitis (Adult) Management Visit | Patient & Disease Severity | `sleepLoss` | Sleep Loss NRS (nights disturbed per week) | `number` |  |  |  |
| Atopic Dermatitis (Adult) Management Visit | Examination & Triggers | `skinExam` | Skin Examination | `textarea` | Y |  |  |
| Atopic Dermatitis (Adult) Management Visit | Examination & Triggers | `allergyWorkup` | Allergy & Trigger Assessment | `textarea` | Y |  |  |
| Atopic Dermatitis (Adult) Management Visit | Treatment Plan | `plan` | Assessment & Treatment Plan | `textarea` | Y |  |  |

## Dermatology / Oncology

### Melanoma Surveillance — `melanoma_surveillance_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Melanoma Surveillance Visit | Patient & Stage | `patientId` | Patient | `typeahead` | Y |  |  |
| Melanoma Surveillance Visit | Patient & Stage | `visitDate` | Visit Date | `date` | Y |  |  |
| Melanoma Surveillance Visit | Patient & Stage | `provider` | Oncologist / Dermatologist | `typeahead` | Y |  |  |
| Melanoma Surveillance Visit | Patient & Stage | `melanomaStage` | AJCC Melanoma Stage at Diagnosis | `select` | Y |  |  |
| Melanoma Surveillance Visit | Patient & Stage | `mutationStatus` | Mutation Status | `select` | Y |  |  |
| Melanoma Surveillance Visit | Skin Exam & Surveillance | `skinExam` | Full-Body Skin Examination | `textarea` | Y |  |  |
| Melanoma Surveillance Visit | Skin Exam & Surveillance | `imaging` | Staging Imaging / Labs | `textarea` | Y |  |  |
| Melanoma Surveillance Visit | Adjuvant Therapy & Plan | `adjuvantTherapy` | Adjuvant Therapy Assessment | `textarea` | Y |  |  |
| Melanoma Surveillance Visit | Adjuvant Therapy & Plan | `plan` | Assessment & Plan | `textarea` | Y |  |  |

## Dermatology/Oncology

### Metastatic Melanoma — `dermatology_melanoma_metastatic_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Metastatic Melanoma — BRAF Testing, Immunotherapy, and Targeted Therapy | Melanoma Workup and Staging | `mel_f1` | Metastatic Melanoma: BRAF V600E Mutation 50%, BRAF V600K 10%, NRAS 15%, NF1 10%, Triple-Wild-Type 25%; Staging AJCC 8th Edition; M1a Skin/LN/Soft Tissue; M1b Lung; M1c Other Visceral; M1d CNS; LDH Elevated Worse Prognosis; Full Metastatic Workup CT or PET/CT Plus Brain MRI Required (MOLECULAR: BRAF V600E 50% (targetable; BRAF + MEK inhibitors); BRAF V600K 10%; NRAS: MEK inhibitor less effective; NF1: immune checkpoint preferred; WILD-TYPE: ICI standard; PD-L1: not required for ICI in melanoma; TMB: not routinely used; STAGING AJCC 8th: M1a: skin; subcutaneous; LN; M1b: lung; M1c: other visceral without CNS; M1d: CNS metastasis; LDH: elevated = worse prognosis (M1c(1) vs. M1c(0)); WORKUP: CT chest/abdomen/pelvis; PET/CT alternative; MRI BRAIN required (CNS mets in 50%); bone scan if symptomatic; PERFORMANCE STATUS: critical for treatment tolerance; PS 0-1 = full treatment; PS 2+ = reduced-intensity; UVEAL MELANOMA: different biology; no BRAF; poor ICI response; HER2 not expressed; MUCOSAL: worse prognosis; RARE DRIVER: c-KIT (acral/mucosal; imatinib)) | `text` |  |  |  |
| Metastatic Melanoma — BRAF Testing, Immunotherapy, and Targeted Therapy | Melanoma Workup and Staging | `mel_f2` | Melanoma Immune Checkpoint Therapy: Pembrolizumab Anti-PD1 KEYNOTE-006 (OS 43% 5-Year), Nivolumab Anti-PD1 CheckMate 066/067, Ipilimumab Plus Nivolumab Combination CheckMate 067 (OS 52% 5-Year 7.5 Years Follow-Up 72%), and Relatlimab Plus Nivolumab LAG3 FDA 2022 | `select` |  |  |  |
| Metastatic Melanoma — BRAF Testing, Immunotherapy, and Targeted Therapy | Melanoma Targeted Therapy and Special Situations | `mel_f3` | BRAF V600-Mutant Melanoma Targeted Therapy: Dabrafenib Plus Trametinib (COMBI-d/v 5-Year OS 34%), Vemurafenib Plus Cobimetinib, Encorafenib Plus Binimetinib COLUMBUS (5-Year OS 35%; Lowest Skin Toxicity); All BRAF+MEK Combos Superior to BRAF Alone; Resistance via NRAS/MEK2 Mutations (BRAF+MEK TARGETED: APPROVED COMBINATIONS: 1) DABRAFENIB (Tafinlar) + TRAMETINIB (Mekinist): COMBI-d/v; 5-year OS 34%; dose 150 mg BID + 2 mg QD; 2) VEMURAFENIB (Zelboraf) + COBIMETINIB (Cotellico): coBRIM; 5-year OS 31%; 3) ENCORAFENIB (Braftovi) + BINIMETINIB (Mektovi): COLUMBUS; 5-year OS 35%; 450 mg QD + 45 mg BID; LOWEST cuSCC and skin toxicity; SIDE EFFECTS: pyrexia/fever (dab+tram); arthralgias; cuSCC (less with combo); BRAF ALONE: AVOID (paradoxical activation); RESISTANCE: NRAS; MEK2; RAS-RAF bypass; TRIPLET: enco+bini+ICI (COMBI-i; TRILOGY); phase 3 negative; ICI SEQUENCING: ICI FIRST then BRAF or BRAF first then ICI after progression; no clear consensus; ICI first: long remissions possible; BRAF first: rapid response if symptomatic high-burden; COMBINATION: not standard (BRAF+ICI = hepatotoxicity risk) | `text` |  |  |  |
| Metastatic Melanoma — BRAF Testing, Immunotherapy, and Targeted Therapy | Melanoma Targeted Therapy and Special Situations | `mel_f4` | Melanoma ICI vs. BRAF Targeted Therapy Choice: High LDH/High-Burden Rapid Progression BRAF+ May Start Targeted (Fast Response), Otherwise ICI First for Potential Durable Remission, BRAF+ After ICI Progression, Adjuvant Pembrolizumab or Nivolumab Stage III-IV Resected, and Adjuvant Dabrafenib Plus Trametinib BRAF+ Stage III | `select` |  |  |  |

## Diagnostics

### ECG — `ecg_cf`

Screen: 1 page(s) · 3 section(s) · 20 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| ECG / EKG | ECG Details | `patientId` | Patient | `typeahead` | Y |  |  |
| ECG / EKG | ECG Details | `ecgDate` | ECG Date | `date` | Y |  |  |
| ECG / EKG | ECG Details | `ecgTime` | Time | `text` |  |  |  |
| ECG / EKG | ECG Details | `indication` | Indication | `select` |  |  |  |
| ECG / EKG | ECG Details | `ecgPerformedBy` | Performed By | `typeahead` |  |  |  |
| ECG / EKG | Measurements | `rate` | Heart Rate (bpm) | `number` |  |  |  |
| ECG / EKG | Measurements | `rhythm` | Rhythm | `select` |  |  |  |
| ECG / EKG | Measurements | `prInterval` | PR Interval (ms) | `number` |  |  |  |
| ECG / EKG | Measurements | `qrsDuration` | QRS Duration (ms) | `number` |  |  |  |
| ECG / EKG | Measurements | `qtInterval` | QT Interval (ms) | `number` |  |  |  |
| ECG / EKG | Measurements | `qtc` | QTc (corrected) | `number` |  |  |  |
| ECG / EKG | Measurements | `axis` | Axis | `select` |  |  |  |
| ECG / EKG | Interpretation | `stChanges` | ST Changes | `select` |  |  |  |
| ECG / EKG | Interpretation | `tWaveChanges` | T-Wave Changes | `select` |  |  |  |
| ECG / EKG | Interpretation | `bundleBranch` | Bundle Branch Block | `select` |  |  |  |
| ECG / EKG | Interpretation | `lvh` | LVH / Hypertrophy | `select` |  |  |  |
| ECG / EKG | Interpretation | `overallInterpretation` | Overall Interpretation | `select` | Y |  |  |
| ECG / EKG | Interpretation | `ecgNotes` | Interpretation Notes | `textarea` |  |  |  |
| ECG / EKG | Interpretation | `interpretedBy` | Interpreted By (Provider) | `typeahead` | Y |  |  |
| ECG / EKG | Interpretation | `clinicalAction` | Clinical Action Taken | `textarea` |  |  |  |

## ENT / Allergy

### Chronic Sinusitis — `chronic_sinusitis_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Chronic Rhinosinusitis Management Visit | Patient & CRS Phenotype | `patientId` | Patient | `typeahead` | Y |  |  |
| Chronic Rhinosinusitis Management Visit | Patient & CRS Phenotype | `visitDate` | Visit Date | `date` | Y |  |  |
| Chronic Rhinosinusitis Management Visit | Patient & CRS Phenotype | `provider` | ENT / Otolaryngologist / Allergist | `typeahead` | Y |  |  |
| Chronic Rhinosinusitis Management Visit | Patient & CRS Phenotype | `crsPhenotype` | CRS Phenotype | `select` | Y |  |  |
| Chronic Rhinosinusitis Management Visit | Patient & CRS Phenotype | `symptomScore` | SNOT-22 Score (Sinonasal Outcome Test) | `text` |  |  |  |
| Chronic Rhinosinusitis Management Visit | Examination & Imaging | `nasalEndoscopy` | Nasal Endoscopy Findings | `textarea` | Y |  |  |
| Chronic Rhinosinusitis Management Visit | Examination & Imaging | `ctSinus` | CT Sinus Findings | `textarea` | Y |  |  |
| Chronic Rhinosinusitis Management Visit | Treatment Plan | `medicalTherapy` | Medical Therapy | `textarea` | Y |  |  |
| Chronic Rhinosinusitis Management Visit | Treatment Plan | `surgicalPlan` | Surgical Plan (FESS Consideration) | `textarea` | Y |  |  |

## ENT / Audiology

### Hearing Loss / Audiology — `hearing_loss_management_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hearing Loss Evaluation | Patient & History | `patientId` | Patient | `typeahead` | Y |  |  |
| Hearing Loss Evaluation | Patient & History | `visitDate` | Visit Date | `date` | Y |  |  |
| Hearing Loss Evaluation | Patient & History | `provider` | Audiologist / ENT | `typeahead` | Y |  |  |
| Hearing Loss Evaluation | Patient & History | `symptoms` | Presenting Symptoms | `textarea` | Y |  |  |
| Hearing Loss Evaluation | Patient & History | `riskFactors` | Risk Factors | `textarea` | Y |  |  |
| Hearing Loss Evaluation | Audiogram Results | `audiogramResults` | Pure Tone Audiometry (Air Conduction) | `textarea` | Y |  |  |
| Hearing Loss Evaluation | Audiogram Results | `speechDiscrim` | Speech Audiometry | `textarea` | Y |  |  |
| Hearing Loss Evaluation | Audiogram Results | `tympanometry` | Tympanometry / Acoustic Reflexes | `textarea` | Y |  |  |
| Hearing Loss Evaluation | Assessment & Plan | `hearingLossType` | Hearing Loss Classification | `select` | Y |  |  |
| Hearing Loss Evaluation | Assessment & Plan | `plan` | Assessment & Plan | `textarea` | Y |  |  |

## ENT / Head and Neck

### Thyroid Nodule / Parathyroid Surgery — `ent_thyroid_parathyroid_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Thyroid Nodule and Parathyroid — Evaluation and Surgery | Thyroid Nodule ATA Risk Stratification | `ata_risk` | ATA Risk Category (2015 Guidelines) | `select` |  |  |  |
| Thyroid Nodule and Parathyroid — Evaluation and Surgery | Thyroid Nodule ATA Risk Stratification | `bethesda` | Bethesda Classification (I: nondiagnostic/unsatisfactory; II: benign; III: AUS/FLUS (5-15% malignancy); IV: follicular neoplasm (15-30%); V: suspicious for malignancy (60-75%); VI: malignant (97-99%); molecular testing for Bethesda III-IV: ThyroSeq v3 (GPP classifier), Afirma GSC (93% sensitivity, 68% specificity for malignancy); NIFTP (non-invasive follicular thyroid neoplasm with papillary-like nuclear features) reclassified benign from follicular variant PTC — does NOT require RAI) | `text` |  |  |  |
| Thyroid Nodule and Parathyroid — Evaluation and Surgery | Hyperparathyroidism and Parathyroidectomy | `phpt` | Primary Hyperparathyroidism (PHPT) | `select` |  |  |  |

## Endocrinology / Oncology

### Thyroid Cancer Follow-Up — `thyroid_cancer_followup_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Thyroid Cancer Surveillance Visit | Patient & Cancer Type | `patientId` | Patient | `typeahead` | Y |  |  |
| Thyroid Cancer Surveillance Visit | Patient & Cancer Type | `visitDate` | Visit Date | `date` | Y |  |  |
| Thyroid Cancer Surveillance Visit | Patient & Cancer Type | `provider` | Endocrinologist / Oncologist | `typeahead` | Y |  |  |
| Thyroid Cancer Surveillance Visit | Patient & Cancer Type | `thyroidCancerType` | Thyroid Cancer Histology | `select` | Y |  |  |
| Thyroid Cancer Surveillance Visit | Patient & Cancer Type | `riskGroup` | ATA 2015 Risk Stratification | `select` | Y |  |  |
| Thyroid Cancer Surveillance Visit | Biochemical & Imaging Surveillance | `biochemical` | Biochemical Surveillance Results | `textarea` | Y |  |  |
| Thyroid Cancer Surveillance Visit | Biochemical & Imaging Surveillance | `imaging` | Imaging Surveillance | `textarea` | Y |  |  |
| Thyroid Cancer Surveillance Visit | TSH Suppression & Long-Term Plan | `levothyroxine` | Levothyroxine Management | `textarea` | Y |  |  |
| Thyroid Cancer Surveillance Visit | TSH Suppression & Long-Term Plan | `plan` | Assessment & Long-Term Plan | `textarea` | Y |  |  |
