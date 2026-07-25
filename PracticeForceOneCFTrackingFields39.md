# CF Tracking — Field-Level Detail (part 39 of 41)

Companion to [PracticeForceOneCFTracking](PracticeForceOneCFTracking). Domains in this part: **Aesthetics**, **Care Management**, **ENT / Otolaryngology**, **GI Oncology**, **Gynecology Oncology**, **Neurosurgery**, **OB/GYN / Endocrinology**, **Orders**, **Orthopedic Oncology**, **Pediatric Neurology**, **Platform**, **Therapy**, **Workflow**, **Administration**, **Anesthesia**, **Cardiology / Internal Medicine**, **GYN Oncology**, **Genetics**, **Hospice / Palliative Care**, **Kanban**, **Occupational Health**.

Every field of every published CF definition in these domains, exactly as the runtime renders it (read live from `/api/form-configurations`). `bind` is the write target when the definition overrides the field id.

## Aesthetics

### Aesthetic Consents — `aesthetic_consents_cf`

Screen: 1 page(s) · 3 section(s) · 16 field(s) · UI LIVE · DB PARTIAL · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Consent | Consent | `patientId` | Client | `lookup` | Y |  |  |
| Consent | Consent | `modality` | Modality | `select` | Y |  |  |
| Consent | Consent | `validThrough` | Valid Through | `date` |  |  |  |
| Consent | Disclosure | `procedureDescription` | Procedure / product & areas | `textarea` |  |  |  |
| Consent | Disclosure | `risksDisclosed` | Risks disclosed | `textarea` |  |  |  |
| Consent | Disclosure | `benefitsDisclosed` | Expected results & duration | `textarea` |  |  |  |
| Consent | Disclosure | `alternativesDisclosed` | Alternatives | `textarea` |  |  |  |
| Consent | Disclosure | `offLabelDisclosure` | Off-label / compounded disclosure (AES-CN-27/28) | `textarea` |  |  |  |
| Consent | Capacity, Guardian & Witness | `clientCapacity` | Client capacity | `select` |  |  |  |
| Consent | Capacity, Guardian & Witness | `questionsAnswered` | All questions answered | `checkbox` |  |  |  |
| Consent | Capacity, Guardian & Witness | `guardianName` | Guardian / authorized signer | `text` |  |  |  |
| Consent | Capacity, Guardian & Witness | `guardianRelationship` | Relationship | `text` |  |  |  |
| Consent | Capacity, Guardian & Witness | `interpreterUsed` | Interpreter used | `checkbox` |  |  |  |
| Consent | Capacity, Guardian & Witness | `interpreterName` | Interpreter name | `text` |  |  |  |
| Consent | Capacity, Guardian & Witness | `language` | Language | `text` |  |  |  |
| Consent | Capacity, Guardian & Witness | `providerName` | Provider obtaining consent | `text` |  |  |  |

### Aesthetic Intake & Skin Assessment — `aesthetic_intake_cf`

Screen: 1 page(s) · 4 section(s) · 19 field(s) · UI LIVE · DB PARTIAL · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Aesthetic Intake | Goals & Areas of Interest (AES-IN-6) | `patientId` | Client | `lookup` | Y |  |  |
| Aesthetic Intake | Goals & Areas of Interest (AES-IN-6) | `submittedVia` | Submitted Via | `select` |  |  |  |
| Aesthetic Intake | Goals & Areas of Interest (AES-IN-6) | `primaryConcerns` | Primary concerns | `textarea` | Y |  |  |
| Aesthetic Intake | Goals & Areas of Interest (AES-IN-6) | `areasOfInterest` | Interested in | `text` |  |  |  |
| Aesthetic Intake | Goals & Areas of Interest (AES-IN-6) | `eventTimeline` | Event / timeline | `text` |  |  |  |
| Aesthetic Intake | Goals & Areas of Interest (AES-IN-6) | `clientQuestions` | Questions for the provider | `textarea` |  |  |  |
| Aesthetic Intake | Aesthetic & Medical History (AES-IN-2/5) | `overallHealth` | Overall health | `select` |  |  |  |
| Aesthetic Intake | Aesthetic & Medical History (AES-IN-2/5) | `priorTreatment` | Previous aesthetic treatment | `select` |  |  |  |
| Aesthetic Intake | Aesthetic & Medical History (AES-IN-2/5) | `currentMedications` | Current medications & supplements | `textarea` |  |  |  |
| Aesthetic Intake | Aesthetic & Medical History (AES-IN-2/5) | `medicationChanges` | Medication changes since last visit | `checkbox` |  |  |  |
| Aesthetic Intake | Aesthetic & Medical History (AES-IN-2/5) | `priorSatisfaction` | Prior treatment satisfaction (0-10) | `number` |  |  |  |
| Aesthetic Intake | Skin Assessment (AES-IN-4) | `fitzpatrickType` | Fitzpatrick type | `select` |  |  |  |
| Aesthetic Intake | Skin Assessment (AES-IN-4) | `glogauType` | Glogau photoaging | `select` |  |  |  |
| Aesthetic Intake | Skin Assessment (AES-IN-4) | `isotretinoin12mo` | Isotretinoin in last 12 months | `checkbox` |  |  |  |
| Aesthetic Intake | Contraindication Screen (AES-IN-2/3/8) | `pregnantNursing` | Pregnant or nursing | `select` |  |  |  |
| Aesthetic Intake | Contraindication Screen (AES-IN-2/3/8) | `allergyUpdate` | Allergy / sensitivity to report | `checkbox` |  |  |  |
| Aesthetic Intake | Contraindication Screen (AES-IN-2/3/8) | `allergens` | Allergens (AES-IN-3) | `textarea` |  |  |  |
| Aesthetic Intake | Contraindication Screen (AES-IN-2/3/8) | `smokingStatus` | Smoking status | `select` |  |  |  |
| Aesthetic Intake | Contraindication Screen (AES-IN-2/3/8) | `alcoholRecent` | Alcohol in the last 24-48h | `select` |  |  |  |

### Cosmetic Injection Log — `aesthetic_injection_log_cf`

Screen: 1 page(s) · 3 section(s) · 24 field(s) · UI LIVE · DB PARTIAL · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Injection | Treatment | `patientId` | Client | `lookup` | Y |  |  |
| Injection | Treatment | `treatmentDate` | Date | `date` |  |  |  |
| Injection | Treatment | `treatmentTime` | Time | `text` |  |  |  |
| Injection | Treatment | `productClass` | Product class | `select` | Y |  |  |
| Injection | Treatment | `productName` | Product | `text` | Y |  |  |
| Injection | Treatment | `unitsOrSyringes` | Units / Syringes | `text` | Y |  |  |
| Injection | Treatment | `treatmentArea` | Treatment area | `select` |  |  |  |
| Injection | Treatment | `injectionPlane` | Plane / technique | `select` |  |  |  |
| Injection | Treatment | `injector` | Injector | `text` |  |  |  |
| Injection | Treatment | `supervisingProvider` | Supervising provider (GFE) | `text` |  |  |  |
| Injection | Treatment | `gfeId` | Good Faith Exam ID (AES-T1) | `text` |  |  |  |
| Injection | Traceability — lot & expiry (AES-P6) | `lotNumber` | Lot Number | `text` | Y |  |  |
| Injection | Traceability — lot & expiry (AES-P6) | `lotExpiry` | Expiry | `date` |  |  |  |
| Injection | Traceability — lot & expiry (AES-P6) | `manufacturer` | Manufacturer | `text` |  |  |  |
| Injection | Traceability — lot & expiry (AES-P6) | `ndcCode` | NDC | `text` |  |  |  |
| Injection | Traceability — lot & expiry (AES-P6) | `sessionNumber` | Session # in series | `number` |  |  |  |
| Injection | Traceability — lot & expiry (AES-P6) | `rebookDue` | Recall / rebook due | `date` |  |  |  |
| Injection | Traceability — lot & expiry (AES-P6) | `serviceCode` | CPT / service code | `text` |  |  |  |
| Injection | Traceability — lot & expiry (AES-P6) | `seriesComplete` | Series complete | `checkbox` |  |  |  |
| Injection | Observation & Outcome | `observationMinutes` | Post-treatment observation (min) | `number` |  |  |  |
| Injection | Observation & Outcome | `observationCompleted` | Observation completed | `checkbox` |  |  |  |
| Injection | Observation & Outcome | `adverseEvent` | Adverse event | `checkbox` |  |  |  |
| Injection | Observation & Outcome | `adverseEventDetail` | Adverse event detail | `textarea` |  |  |  |
| Injection | Observation & Outcome | `techniqueNotes` | Technique notes | `textarea` |  |  |  |

## Care Management

### CCM Complex Care — `care_management_ccm_comprehensive_cf`

Screen: 1 page(s) · 4 section(s) · 21 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Complex Chronic Care Management (CCM) | CCM Eligibility and Service Time | `ccm_eligible_conditions` | CCM-Qualifying Chronic Conditions | `select` |  |  |  |
| Complex Chronic Care Management (CCM) | CCM Eligibility and Service Time | `ccm_service_minutes` | CCM Service Time This Month | `select` |  |  |  |
| Complex Chronic Care Management (CCM) | CCM Eligibility and Service Time | `ccm_billing_month` | Billing Month and Year | `text` |  |  |  |
| Complex Chronic Care Management (CCM) | CCM Eligibility and Service Time | `ccm_care_manager` | Care Manager Name and Role | `text` |  |  |  |
| Complex Chronic Care Management (CCM) | CCM Eligibility and Service Time | `ccm_supervising_physician` | Supervising Physician | `text` |  |  |  |
| Complex Chronic Care Management (CCM) | Chronic Condition Status | `ccm_condition1_name` | Primary Condition 1 | `text` |  |  |  |
| Complex Chronic Care Management (CCM) | Chronic Condition Status | `ccm_condition1_status` | Condition 1 Control | `select` |  |  |  |
| Complex Chronic Care Management (CCM) | Chronic Condition Status | `ccm_condition2_name` | Primary Condition 2 | `text` |  |  |  |
| Complex Chronic Care Management (CCM) | Chronic Condition Status | `ccm_condition2_status` | Condition 2 Control | `select` |  |  |  |
| Complex Chronic Care Management (CCM) | Chronic Condition Status | `ccm_labs_reviewed` | Recent Labs Reviewed | `select` |  |  |  |
| Complex Chronic Care Management (CCM) | Care Plan Goals and Barriers | `ccm_active_goals` | Active Care Plan Goals (SMART: Specific, Measurable, Attainable, Relevant, Time-bound) | `textarea` |  |  |  |
| Complex Chronic Care Management (CCM) | Care Plan Goals and Barriers | `ccm_goal_progress` | Progress Toward Goals | `select` |  |  |  |
| Complex Chronic Care Management (CCM) | Care Plan Goals and Barriers | `ccm_barriers` | Identified Barriers to Care | `select` |  |  |  |
| Complex Chronic Care Management (CCM) | Care Plan Goals and Barriers | `ccm_interventions` | Interventions This Month (patient education, medication review, referrals, community resources) | `textarea` |  |  |  |
| Complex Chronic Care Management (CCM) | Care Coordination Activities | `ccm_patient_contact_method` | Primary Contact Method This Month | `select` |  |  |  |
| Complex Chronic Care Management (CCM) | Care Coordination Activities | `ccm_hospital_ed` | Hospital or ED Visits Since Last Contact | `select` |  |  |  |
| Complex Chronic Care Management (CCM) | Care Coordination Activities | `ccm_referrals_placed` | Referrals or Transitions | `select` |  |  |  |
| Complex Chronic Care Management (CCM) | Care Coordination Activities | `ccm_medication_reconciliation` | Medication Reconciliation | `select` |  |  |  |
| Complex Chronic Care Management (CCM) | Care Coordination Activities | `ccm_care_plan_updated` | Care Plan Updated | `select` |  |  |  |
| Complex Chronic Care Management (CCM) | Care Coordination Activities | `ccm_patient_engagement` | Patient Engagement Level | `select` |  |  |  |
| Complex Chronic Care Management (CCM) | Care Coordination Activities | `ccm_notes` | Care Manager Monthly Note | `textarea` |  |  |  |

### CCM Monthly Note — `chronic_care_management_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Chronic Care Management Monthly Note | CCM Service Details | `billing_period_month` | Billing Month/Year (e.g., July 2026) | `text` |  |  |  |
| Chronic Care Management Monthly Note | CCM Service Details | `total_minutes` | Total Clinical Staff Time This Month (minutes) | `number` |  |  |  |
| Chronic Care Management Monthly Note | CCM Service Details | `ccm_level` | CCM Level Billed | `select` |  |  |  |
| Chronic Care Management Monthly Note | CCM Service Details | `chronic_conditions` | Qualifying Chronic Conditions (2+ required) | `textarea` |  |  |  |
| Chronic Care Management Monthly Note | CCM Service Details | `patient_consent_on_file` | Written CCM consent on file | `checkbox` |  |  |  |
| Chronic Care Management Monthly Note | Care Plan Review | `care_plan_updated` | Comprehensive care plan reviewed / updated this month | `checkbox` |  |  |  |
| Chronic Care Management Monthly Note | Care Plan Review | `medication_reconciliation` | Medication reconciliation completed | `checkbox` |  |  |  |
| Chronic Care Management Monthly Note | Care Plan Review | `care_transitions` | Care transitions coordinated (ED visit / hospitalization follow-up) | `checkbox` |  |  |  |
| Chronic Care Management Monthly Note | Care Plan Review | `specialist_coordination` | Coordination with specialists documented | `checkbox` |  |  |  |
| Chronic Care Management Monthly Note | Care Plan Review | `patient_goals_reviewed` | Patient health goals reviewed | `checkbox` |  |  |  |
| Chronic Care Management Monthly Note | Contacts This Month | `patient_contacts_count` | Patient/Caregiver Contacts (calls/messages) | `number` |  |  |  |
| Chronic Care Management Monthly Note | Contacts This Month | `provider_contacts_count` | Provider/Specialist Contacts | `number` |  |  |  |
| Chronic Care Management Monthly Note | Contacts This Month | `issues_addressed` | Issues Addressed This Month | `textarea` |  |  |  |

### Case Management Note — `case_management_note_cf`

Screen: 1 page(s) · 2 section(s) · 11 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Case Management / Care Coordination Note | Patient & Program | `patientId` | Patient | `typeahead` | Y |  |  |
| Case Management / Care Coordination Note | Patient & Program | `noteDate` | Note Date | `date` | Y |  |  |
| Case Management / Care Coordination Note | Patient & Program | `caseManager` | Case Manager / Care Coordinator | `typeahead` | Y |  |  |
| Case Management / Care Coordination Note | Patient & Program | `programType` | Program / Activity Type | `select` | Y |  |  |
| Case Management / Care Coordination Note | Patient & Program | `contactType` | Contact Type | `select` | Y |  |  |
| Case Management / Care Coordination Note | Case Management Activity | `timeSpent` | Time Spent (minutes) | `number` |  |  |  |
| Case Management / Care Coordination Note | Case Management Activity | `barriersSdoh` | Barriers / SDOH Issues Addressed | `textarea` |  |  |  |
| Case Management / Care Coordination Note | Case Management Activity | `referralsCoordinated` | Referrals Coordinated / Follow-up Status | `textarea` | Y |  |  |
| Case Management / Care Coordination Note | Case Management Activity | `patientEngagement` | Patient Engagement Level | `select` | Y |  |  |
| Case Management / Care Coordination Note | Case Management Activity | `nextContact` | Next Planned Contact / Follow-up | `date` |  |  |  |
| Case Management / Care Coordination Note | Case Management Activity | `cmNotes` | Case Management Notes | `textarea` | Y |  |  |

## ENT / Otolaryngology

### Head/Neck Cancer — `ent_head_neck_cancer_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Head and Neck Cancer Evaluation | Primary Lesion | `site` | Primary Site | `select` |  |  |  |
| Head and Neck Cancer Evaluation | Primary Lesion | `hpv_status` | HPV / p16 Status | `select` |  |  |  |
| Head and Neck Cancer Evaluation | TNM Staging (AJCC 8th) | `t_stage` | T Stage | `select` |  |  |  |
| Head and Neck Cancer Evaluation | TNM Staging (AJCC 8th) | `n_stage` | N Stage | `select` |  |  |  |
| Head and Neck Cancer Evaluation | TNM Staging (AJCC 8th) | `m_stage` | M Stage | `select` |  |  |  |
| Head and Neck Cancer Evaluation | Multidisciplinary Treatment Plan | `primary_modality` | Primary Treatment Modality | `select` |  |  |  |
| Head and Neck Cancer Evaluation | Multidisciplinary Treatment Plan | `reconstruction` | Reconstructive surgery planned (free flap — fibula, radial forearm, ALT; microvascular) | `checkbox` |  |  |  |
| Head and Neck Cancer Evaluation | Multidisciplinary Treatment Plan | `dental_clearance` | Dental clearance before RT (extractions; fluoride trays — osteoradionecrosis prevention) | `checkbox` |  |  |  |
| Head and Neck Cancer Evaluation | Multidisciplinary Treatment Plan | `swallowing` | Speech and swallowing therapy referral (dysphagia — prophylactic exercises pre-RT) | `checkbox` |  |  |  |
| Head and Neck Cancer Evaluation | Multidisciplinary Treatment Plan | `tumor_board` | Multidisciplinary tumor board (H&N MDT) reviewed / planned | `checkbox` |  |  |  |

### Thyroid Nodule — `ent_thyroid_nodule_cf`

Screen: 1 page(s) · 2 section(s) · 11 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Thyroid Nodule Evaluation (ACR TIRADS) | Nodule Characteristics | `composition` | Composition | `select` |  |  |  |
| Thyroid Nodule Evaluation (ACR TIRADS) | Nodule Characteristics | `echogenicity` | Echogenicity | `select` |  |  |  |
| Thyroid Nodule Evaluation (ACR TIRADS) | Nodule Characteristics | `shape` | Shape | `select` |  |  |  |
| Thyroid Nodule Evaluation (ACR TIRADS) | Nodule Characteristics | `margin` | Margin | `select` |  |  |  |
| Thyroid Nodule Evaluation (ACR TIRADS) | Nodule Characteristics | `calcifications` | Echogenic Foci | `select` |  |  |  |
| Thyroid Nodule Evaluation (ACR TIRADS) | Nodule Characteristics | `tirads_score` | ACR TIRADS Score (0-12: TR1=0, TR2=2, TR3=3, TR4=4-6, TR5=≥7) | `number` |  |  |  |
| Thyroid Nodule Evaluation (ACR TIRADS) | Nodule Characteristics | `tirads_category` | TIRADS Category | `select` |  |  |  |
| Thyroid Nodule Evaluation (ACR TIRADS) | Nodule Characteristics | `size_largest` | Largest Diameter (cm) | `number` |  |  |  |
| Thyroid Nodule Evaluation (ACR TIRADS) | FNA and Bethesda | `fna_indicated` | FNA (fine-needle aspiration) biopsy indicated (per TIRADS + size) | `checkbox` |  |  |  |
| Thyroid Nodule Evaluation (ACR TIRADS) | FNA and Bethesda | `bethesda` | Bethesda Classification (if FNA done) | `select` |  |  |  |
| Thyroid Nodule Evaluation (ACR TIRADS) | FNA and Bethesda | `molecular_testing` | Molecular testing ordered (Afirma / ThyroSeq — Bethesda III/IV for risk stratification) | `checkbox` |  |  |  |

### Vertigo / Vestibular — `ent_vertigo_cf`

Screen: 1 page(s) · 3 section(s) · 11 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Vertigo and Vestibular Disorders | Vertigo Characterization | `true_vertigo` | True vertigo (spinning sensation — peripheral or central; distinguish from presyncope/lightheadedness) | `checkbox` |  |  |  |
| Vertigo and Vestibular Disorders | Vertigo Characterization | `trigger` | Trigger | `select` |  |  |  |
| Vertigo and Vestibular Disorders | Vertigo Characterization | `duration` | Episode Duration | `select` |  |  |  |
| Vertigo and Vestibular Disorders | Vertigo Characterization | `associated_symptoms` | Associated Symptoms (tinnitus + hearing loss = Ménière's; headache = vestibular migraine; neurological = central) | `textarea` |  |  |  |
| Vertigo and Vestibular Disorders | Vestibular Exam | `nystagmus` | Nystagmus Pattern | `select` |  |  |  |
| Vertigo and Vestibular Disorders | Vestibular Exam | `head_impulse_test` | Head Impulse Test (HIT) | `select` |  |  |  |
| Vertigo and Vestibular Disorders | Vestibular Exam | `hints_exam` | HINTS (Head-Impulse, Nystagmus, Test-of-Skew) | `select` |  |  |  |
| Vertigo and Vestibular Disorders | Treatment | `diagnosis` | Working Diagnosis | `select` |  |  |  |
| Vertigo and Vestibular Disorders | Treatment | `epley_performed` | Epley canalith repositioning maneuver performed in office (BPPV — document response) | `checkbox` |  |  |  |
| Vertigo and Vestibular Disorders | Treatment | `vrt_referral` | Vestibular rehabilitation therapy (VRT) referral (physiotherapy — central compensation) | `checkbox` |  |  |  |
| Vertigo and Vestibular Disorders | Treatment | `mri_ordered` | MRI brain/posterior fossa ordered (central signs / unilateral SNHL / new neurological findings) | `checkbox` |  |  |  |

## GI Oncology

### Gastric Cancer — `gi_oncology_gastric_cancer_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Gastric and GEJ Cancer — Staging, Surgery, Perioperative Chemotherapy, and Systemic Therapy | Gastric Cancer Classification, Risk Factors, and Diagnosis | `gc_f1` | Gastric Cancer Evaluation: EPIDEMIOLOGY (5TH MOST COMMON CANCER WORLDWIDE; DECLINING INCIDENCE US; HIGH INCIDENCE EAST ASIA SOUTH AMERICA; MALE PREDOMINANCE 2:1; PATHOLOGY (LAUREN CLASSIFICATION: INTESTINAL TYPE: GLANDULAR ASSOCIATED H PYLORI LOWER SOCIOECONOMIC; DIFFUSE TYPE: SIGNET RING CELLS WORSE PROGNOSIS HEREDITARY; MIXED INDETERMINATE; ANATOMIC LOCATION (DISTAL ANTRUM BODY MOST COMMON INTESTINAL; PROXIMAL CARDIA GEJ: INCREASING US OBESITY GERD BARRETT; CLASSIFIED WITH ESOPHAGEAL ADENOCARCINOMA TREATMENT; RISK FACTORS (H PYLORI STRONGEST MODIFIABLE; CHRONIC GASTRITIS INTESTINAL METAPLASIA PROGRESSION; SMOKED PROCESSED FOODS NITRITES; SMOKING; FAMILY HISTORY; HEREDITARY DIFFUSE GASTRIC CANCER HDGC CDH1 MUTATION: PROPHYLACTIC GASTRECTOMY CONSIDERED; LYNCH SYNDROME HNPCC MSI; HEREDITARY NONPOLYPOSIS; CLINICAL PRESENTATION (EARLY: VAGUE DYSPEPSIA OFTEN NONE; LATE: DYSPHAGIA PROXIMAL; WEIGHT LOSS; EPIGASTRIC PAIN; HEMATEMESIS MELENA; ANEMIA; EARLY SATIETY FULLNESS; KRUKENBERG TUMOR OVARIAN METASTASIS; SISTER MARY JOSEPH NODULE UMBILICAL METASTASIS; VIRCHOW NODE LEFT SUPRACLAVICULAR; DIAGNOSIS (EGD WITH BIOPSY: MULTIPLE BIOPSIES 6-8; ENDOSCOPIC ULTRASOUND: LOCAL STAGING T AND N; CT CHEST ABDOMEN PELVIS STAGING; PET SCAN: METASTATIC DISEASE NON-DIFFUSE TYPE; PERITONEAL STAGING LAPAROSCOPY: PERITONEAL METASTASIS 25 pct CT MISS; MANDATORY BEFORE RESECTION LOCALLY ADVANCED; HER2 IHC FISH: ALL METASTATIC GASTRIC) | `text` |  |  |  |
| Gastric and GEJ Cancer — Staging, Surgery, Perioperative Chemotherapy, and Systemic Therapy | Gastric Cancer Classification, Risk Factors, and Diagnosis | `gc_f2` | Surgery Perioperative Chemotherapy and Systemic Therapy | `select` |  |  |  |

### HCC — `gi_oncology_hepatocellular_carcinoma_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hepatocellular Carcinoma HCC — Staging, Locoregional Therapy, and Systemic Treatment | HCC Epidemiology, Risk Factors, Surveillance, and Diagnosis | `hcc_f1` | HCC Evaluation: EPIDEMIOLOGY (6TH MOST COMMON CANCER WORLDWIDE; 3RD CAUSE CANCER DEATH; 85-90 pct CIRRHOSIS BACKGROUND; INCREASING INCIDENCE US NAFLD; RISK FACTORS (CIRRHOSIS: HEPATITIS B HEPATITIS C ALCOHOLIC NASH NAFLD; HEPATITIS B WITHOUT CIRRHOSIS ALSO RISK; AFLATOXIN: ASPERGILLUS MOLDY GRAINS; DIABETES OBESITY METABOLIC SYNDROME; HEMOCHROMATOSIS WILSON DISEASE; SURVEILLANCE RECOMMENDATIONS (HIGH RISK PATIENTS: ULTRASOUND EVERY 6 MONTHS; CIRRHOSIS ANY CAUSE; HEPATITIS B CIRRHOSIS; HEPATITIS B WITHOUT CIRRHOSIS: SELECTED SUBGROUPS; AFP NOT ADEQUATE ALONE; AASLD EASL GUIDELINES ULTRASOUND BASED; DIAGNOSIS (DYNAMIC CT Or MRI HEPATIC PROTOCOL: ARTERIAL ENHANCEMENT THEN VENOUS WASHOUT LIRADS SYSTEM; LIRAD 5 MAJOR HCC CRITERIA; BIOPSY: NOT ALWAYS REQUIRED TYPICAL IMAGING; REQUIRED ATYPICAL FEATURES; STAGING BCLC BARCELONA CLINIC LIVER CANCER (STAGE 0 VERY EARLY: SINGLE TUMOR UNDER 2 cm; STAGE A EARLY: SINGLE Or 3 TUMORS EACH UNDER 3 cm; CANDIDATE CURATIVE; STAGE B INTERMEDIATE: MULTIFOCAL; STAGE C ADVANCED: VASCULAR INVASION Or EXTRAHEPATIC; STAGE D END STAGE: PST 3-4 CHILD PUGH C; LIVER FUNCTION ASSESSMENT (CHILD PUGH SCORE A B C; MELD SCORE; PERFORMANCE STATUS PST; PORTAL HYPERTENSION; BILIRUBINS ALBUMIN COAGULOPATHY; AFP: RISING OVER 400 ng/mL HIGHLY SPECIFIC; MOST HCC AFP UNDER 400; COMBINING AFP AFP-L3 DCP ELEVATED HCC) | `text` |  |  |  |
| Hepatocellular Carcinoma HCC — Staging, Locoregional Therapy, and Systemic Treatment | HCC Epidemiology, Risk Factors, Surveillance, and Diagnosis | `hcc_f2` | Locoregional Therapies Systemic Treatment and Transplant | `select` |  |  |  |

### Pancreatic Cancer — `gi_oncology_pancreatic_cancer_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pancreatic Adenocarcinoma — Resectability, Chemotherapy, and Supportive Care | Pancreatic Cancer Epidemiology, Diagnosis, and Resectability | `panc_f1` | Pancreatic Cancer Evaluation: EPIDEMIOLOGY (50000 NEW CASES US ANNUALLY; 4TH LEADING CANCER DEATH; PROJECTED 2ND BY 2030; 5-YEAR SURVIVAL 11 pct POOR; OFTEN LATE STAGE DIAGNOSIS; RISK FACTORS (SMOKING DOUBLES RISK; OBESITY DIABETES; CHRONIC PANCREATITIS; FAMILY HISTORY 10 pct; HEREDITARY: BRCA1 BRCA2 PALB2 ATM CDKN2A MLH1 MSH2 STK11 PRSS1; PEUTZ-JEGHERS HIGHEST RISK; PATHOLOGY (PANCREATIC DUCTAL ADENOCARCINOMA PDAC 85 pct; HEAD 70 pct BODY TAIL 30 pct; NEUROENDOCRINE SEPARATE ENTITY; ACINAR CELL CARCINOMA RARE; CLINICAL PRESENTATION (HEAD TUMORS: PAINLESS JAUNDICE COURVOISIER SIGN PALPABLE GALLBLADDER; DARK URINE PALE STOOLS PRURITUS; WEIGHT LOSS ANOREXIA; BODY TAIL TUMORS: ABDOMINAL BACK PAIN; NEW ONSET DIABETES; DIAGNOSIS (CT ABDOMEN PELVIS PANCREAS PROTOCOL: STANDARD; MRCP ADDITIONAL DUCTAL EVALUATION; EUS ENDOSCOPIC ULTRASOUND FINE NEEDLE ASPIRATION: TISSUE DIAGNOSIS; MOST SENSITIVE; ERCP BILIARY OBSTRUCTION STENTING; CA 19-9 SERUM: NOT DIAGNOSTIC MONITORING; ELEVATED 80 pct; FALSELY ELEVATED BENIGN BILIARY OBSTRUCTION; FALSELY LOW LEWIS-NEGATIVE BLOOD GROUP; CEA LESS USEFUL; RESECTABILITY ASSESSMENT (RESECTABLE: NO SMA SMV PV CONTACT; NO DISTANT METASTASIS; BORDERLINE RESECTABLE: VENOUS CONTACT WITHOUT RECONSTRUCTION; LIMITED ARTERIAL ABUTMENT; LOCALLY ADVANCED UNRESECTABLE: ARTERIAL ENCASEMENT OVER 180 DEGREES; METASTATIC: LIVER PERITONEUM LUNG) | `text` |  |  |  |
| Pancreatic Adenocarcinoma — Resectability, Chemotherapy, and Supportive Care | Pancreatic Cancer Epidemiology, Diagnosis, and Resectability | `panc_f2` | Surgery Chemotherapy and Supportive Management | `select` |  |  |  |

## Gynecology Oncology

### Cervical Cancer — `gynecology_oncology_cervical_cancer_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Cervical Cancer — HPV Prevention, FIGO Staging, Chemoradiation, and Systemic Therapy | Cervical Cancer Epidemiology, HPV, Screening, and Staging | `cca_f1` | Cervical Cancer Evaluation: EPIDEMIOLOGY (4TH MOST COMMON CANCER WOMEN WORLDWIDE; 14000 NEW US CASES ANNUALLY; HIGHEST INCIDENCE LOW-INCOME COUNTRIES; DECLINING INCIDENCE SCREENING; HPV ASSOCIATION (NEARLY 100 pct HPV POSITIVE; HIGH RISK HPV 16 18 MOST CERVICAL CANCER; HPV 16: 50 pct SQUAMOUS CELL; HPV 18: 70 pct ADENOCARCINOMA; E6 E7 ONCOPROTEINS P53 RB INACTIVATION; PREVENTION (HPV VACCINE 9-VALENT GARDASIL: 9-45 YEARS; 2-3 DOSES DEPENDING AGE; HIGHLY EFFECTIVE PREVENT HPV 16 18 31 33 45 52 58; VACCINATION MALE AND FEMALE; REDUCES CANCER INCIDENCE; PATHOLOGY (SQUAMOUS CELL 70-80 pct: TRANSFORMATION ZONE; ADENOCARCINOMA 20-25 pct: ENDOCERVICAL GLANDS; ADENOSQUAMOUS RARE; SMALL CELL NEUROENDOCRINE MOST AGGRESSIVE; STAGING FIGO 2018 (IA MICROINVASIVE; IA1 UNDER 3mm INVASION; IA2 3-5mm INVASION; IB1 OVER 5mm UNDER 2 cm; IB2 2-4 cm; IB3 OVER 4 cm; IIA NO PARAMETRIUM 2A1 UNDER 4 cm 2A2 OVER; IIB PARAMETRIUM INVOLVEMENT; IIIA LOWER THIRD VAGINA; IIIB HYDRONEPHROSIS PELVIC WALL; IIIC NODAL; IVA BLADDER RECTUM; IVB DISTANT; CLINICAL PRESENTATION (POSTCOITAL BLEEDING; INTERMENSTRUAL BLEEDING; VAGINAL DISCHARGE; ADVANCED: PELVIC PAIN FLANK PAIN LEG EDEMA FISTULA; EARLY OFTEN ASYMPTOMATIC SCREENING DETECTED) | `text` |  |  |  |
| Cervical Cancer — HPV Prevention, FIGO Staging, Chemoradiation, and Systemic Therapy | Cervical Cancer Epidemiology, HPV, Screening, and Staging | `cca_f2` | Treatment by Stage and Systemic Therapy | `select` |  |  |  |

### Endometrial Cancer — `gynecology_oncology_endometrial_cancer_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Endometrial Cancer — Staging, Surgery, Chemotherapy, and Molecular Targeting | Endometrial Cancer Classification, Risk Factors, and Staging | `ec_f1` | Endometrial Cancer Evaluation: EPIDEMIOLOGY (MOST COMMON GYNECOLOGIC CANCER US; 65000 NEW CASES ANNUALLY; MOST DIAGNOSED EARLY; 5-YEAR SURVIVAL STAGE I 95 pct; RISK FACTORS (OBESITY ESTROGEN EXCESS STRONGEST; UNOPPOSED ESTROGEN THERAPY; PCOS ANOVULATION; NULLIPARITY; DIABETES METABOLIC SYNDROME; TAMOXIFEN BREAST CANCER; LYNCH SYNDROME HNPCC: LIFETIME RISK 60 pct; MLH1 MSH2 MSH6 PMS2; PROTECTIVE: COMBINED OCP; PROGESTERONE OPPOSITION; PATHOLOGY CLASSIFICATION (TYPE 1 ENDOMETRIOID 80 pct: ESTROGEN DRIVEN; MOSTLY EARLY STAGE; GRADE 1-3; MICROSATELLITE INSTABILITY; PIK3CA KRAS PTEN MUTATION; TYPE 2 SEROUS CLEAR CELL 20 pct: TP53 MUTATION; AGGRESSIVE EARLY SPREAD; MICROSATELLITE STABLE; HER2 AMPLIFICATION SEROUS; CARCINOSARCOMA RARE AGGRESSIVE; MOLECULAR CLASSIFICATION TCGA (POLE ULTRAMUTATED: BEST PROGNOSIS; MMR DEFICIENT MSI-H: IMMUNOTHERAPY RESPONSIVE; COPY NUMBER LOW: P53 WILD TYPE; COPY NUMBER HIGH SEROUS LIKE: TP53 MUTATION WORST; STAGING FIGO 2023 (IA ORGAN CONFINED UNDER 50 pct MYOMETRIAL; IB OVER 50 pct MYOMETRIAL; IC SEROSAL; IIA CERVICAL STROMA; IIB CERVICAL GLANDS; IIIA ADNEXA PERITONEUM; IIIB VAGINAL; IIIC1 PELVIC NODAL; IIIC2 PARAAORTIC NODAL; IVA BLADDER BOWEL; IVB DISTANT; CLINICAL PRESENTATION (POST-MENOPAUSAL BLEEDING: MOST COMMON; ABNORMAL PREMENOPAUSAL BLEEDING; ENDOMETRIAL BIOPSY DIAGNOSIS GOLD STANDARD) | `text` |  |  |  |
| Endometrial Cancer — Staging, Surgery, Chemotherapy, and Molecular Targeting | Endometrial Cancer Classification, Risk Factors, and Staging | `ec_f2` | Surgery Adjuvant Therapy and Systemic Treatment | `select` |  |  |  |

### Ovarian Cancer — `gynecology_oncology_ovarian_cancer_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Ovarian Cancer — Staging, Debulking Surgery, Chemotherapy, and PARP Inhibitors | Ovarian Cancer Epidemiology, Histology, and Diagnosis | `oc_f1` | Ovarian Cancer Evaluation: EPIDEMIOLOGY (5TH MOST COMMON GYNECOLOGIC CANCER DEATHS; 20000 NEW US CASES ANNUALLY; MOST DIAGNOSED ADVANCED STAGE; 5-YEAR SURVIVAL STAGE III-IV 30 pct; RISK FACTORS (BRCA1 BRCA2 HIGHEST RISK: BRCA1 44 pct LIFETIME; BRCA2 17 pct; LYNCH SYNDROME HNPCC: MLH1 MSH2; FAMILY HISTORY FIRST DEGREE; OLDER AGE; NULLIPARITY ENDOMETRIOSIS; TALC PERINEAL USE CONTROVERSIAL; PROTECTIVE: ORAL CONTRACEPTIVE USE; BREASTFEEDING; PATHOLOGY (HIGH GRADE SEROUS MOST COMMON 70 pct: FALLOPIAN TUBE ORIGIN; TP53 MUTATION UNIVERSAL; BRCA HRD OFTEN; ENDOMETRIOID: CLEAR CELL: CHEMOTHERAPY RESISTANT; LOW GRADE SEROUS: INDOLENT; MUCINOUS: APPENDIX RULE OUT; BORDERLINE MALIGNANT POTENTIAL; CLINICAL PRESENTATION (VAGUE SYMPTOMS: BLOATING FULLNESS EARLY SATIETY; PELVIC ABDOMINAL PAIN; URINARY FREQUENCY URGENCY; WEIGHT CHANGE; ASCITES DISTENSION LATE; SHORTNESS OF BREATH PLEURAL EFFUSION; DIAGNOSIS (TRANSVAGINAL ULTRASOUND: MORPHOLOGY COMPLEXITY; CT CHEST ABDOMEN PELVIS: STAGING PERITONEAL DISEASE; SERUM CA-125: ELEVATED 80 pct STAGE III-IV; NORMAL EARLY STAGE; NON-SPECIFIC ELEVATED BENIGN DISEASE; HE4 HUMAN EPIDIDYMIS PROTEIN 4: COMPLEMENTARY; RISK OF MALIGNANCY ALGORITHM ROMA; HER2 LESS RELEVANT; MRI AMBIGUOUS ULTRASOUND; STAGING FIGO SURGICAL (I OVARY ONLY; II PELVIS; III PERITONEAL; IV DISTANT PARENCHYMAL) | `text` |  |  |  |
| Ovarian Cancer — Staging, Debulking Surgery, Chemotherapy, and PARP Inhibitors | Ovarian Cancer Epidemiology, Histology, and Diagnosis | `oc_f2` | Surgery Chemotherapy PARP Inhibitors and Maintenance | `select` |  |  |  |

## Neurosurgery

### Cerebrovascular Surgery — `neurosurgery_vascular_cf`

Screen: 1 page(s) · 2 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Cerebrovascular Surgical Assessment | Intracranial Aneurysm | `aneurysm_size` | Maximum Aneurysm Diameter (mm; ISUIA data: <7 mm posterior communicating or posterior fossa has higher rupture risk) | `number` |  |  |  |
| Cerebrovascular Surgical Assessment | Intracranial Aneurysm | `aneurysm_location` | Aneurysm Location | `select` |  |  |  |
| Cerebrovascular Surgical Assessment | Intracranial Aneurysm | `treatment` | Treatment Approach | `select` |  |  |  |
| Cerebrovascular Surgical Assessment | Arteriovenous Malformation (AVM) | `spetzler_martin` | Spetzler-Martin Grade | `select` |  |  |  |
| Cerebrovascular Surgical Assessment | Arteriovenous Malformation (AVM) | `avm_treatment` | AVM Treatment Modality | `select` |  |  |  |

### Craniotomy / Brain Tumor — `neurosurgery_craniotomy_cf`

Screen: 1 page(s) · 2 section(s) · 6 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Craniotomy and Intracranial Tumor Assessment | Tumor Classification | `tumor_type` | Tumor Type | `select` |  |  |  |
| Craniotomy and Intracranial Tumor Assessment | Tumor Classification | `who_grade` | WHO 2021 CNS Grade | `select` |  |  |  |
| Craniotomy and Intracranial Tumor Assessment | Tumor Classification | `molecular` | Molecular Markers (IDH1/2, MGMT methylation, EGFR, TERT promoter, 1p/19q, BRAF, H3K27M for midline; drives treatment selection and prognosis) | `text` |  |  |  |
| Craniotomy and Intracranial Tumor Assessment | Surgical Planning | `extent_resection` | Planned Extent of Resection | `select` |  |  |  |
| Craniotomy and Intracranial Tumor Assessment | Surgical Planning | `awake_craniotomy` | Awake Craniotomy | `select` |  |  |  |
| Craniotomy and Intracranial Tumor Assessment | Surgical Planning | `neuromonitoring` | Intraoperative Monitoring (MEP/SSEP for motor/sensory cortex; ECoG for seizure foci; 5-ALA fluorescence-guided resection; iMRI for real-time resection extent) | `text` |  |  |  |

### Spine Surgery — `neurosurgery_spine_degenerative_cf`

Screen: 1 page(s) · 3 section(s) · 6 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Spine Surgery Evaluation — Degenerative and Traumatic | Surgical Indication | `indication` | Primary Indication | `select` |  |  |  |
| Spine Surgery Evaluation — Degenerative and Traumatic | Surgical Indication | `levels` | Spine Levels Involved (e.g., C5-C6, L4-L5-S1; indicate primary symptomatic level; correlate exam and MRI) | `text` |  |  |  |
| Spine Surgery Evaluation — Degenerative and Traumatic | Neurologic Assessment | `motor_deficits` | Motor Deficits (muscle group, grade 0-5; C5=deltoid, C6=wrist ext, C7=triceps, C8=finger flex, T1=interossei; L2=hip flex, L3=quad, L4=dorsiflexion, L5=EHL, S1=plantar flex) | `text` |  |  |  |
| Spine Surgery Evaluation — Degenerative and Traumatic | Neurologic Assessment | `myelopathy_signs` | Myelopathy Signs (cervical cord; Lhermitte, Hoffman, Babinski, hyperreflexia, clonus; mJOA score — moderate ≤11, severe ≤7; surgical urgency for progressive myelopathy) | `text` |  |  |  |
| Spine Surgery Evaluation — Degenerative and Traumatic | Neurologic Assessment | `cauda_equina` | Cauda Equina Syndrome Suspected | `select` |  |  |  |
| Spine Surgery Evaluation — Degenerative and Traumatic | Planned Procedure | `approach` | Surgical Approach | `select` |  |  |  |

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

### PCOS Management — `polycystic_ovary_syndrome_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| PCOS Management Visit | Patient & Diagnosis Criteria | `patientId` | Patient | `typeahead` | Y |  |  |
| PCOS Management Visit | Patient & Diagnosis Criteria | `visitDate` | Visit Date | `date` | Y |  |  |
| PCOS Management Visit | Patient & Diagnosis Criteria | `provider` | Gynecologist / Endocrinologist / PCP | `typeahead` | Y |  |  |
| PCOS Management Visit | Patient & Diagnosis Criteria | `rotterdam` | Rotterdam Criteria Met (2 of 3) | `select` | Y |  |  |
| PCOS Management Visit | Patient & Diagnosis Criteria | `pcosPheno` | PCOS Phenotype | `select` | Y |  |  |
| PCOS Management Visit | Labs & Clinical Features | `lh` | LH (mIU/mL) | `number` |  |  |  |
| PCOS Management Visit | Labs & Clinical Features | `fsh` | FSH (mIU/mL) | `number` |  |  |  |
| PCOS Management Visit | Labs & Clinical Features | `testosterone` | Total Testosterone (ng/dL) | `number` |  |  |  |
| PCOS Management Visit | Labs & Clinical Features | `dheas` | DHEA-S (mcg/dL) | `number` |  |  |  |
| PCOS Management Visit | Labs & Clinical Features | `amh` | AMH (ng/mL) | `number` |  |  |  |
| PCOS Management Visit | Labs & Clinical Features | `clinicalFeatures` | Clinical Assessment | `textarea` | Y |  |  |
| PCOS Management Visit | Treatment Plan | `fertilityGoal` | Reproductive Goal | `select` | Y |  |  |
| PCOS Management Visit | Treatment Plan | `plan` | Assessment & Treatment Plan | `textarea` | Y |  |  |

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

## Orders

### Imaging Order — `imaging_order_cf`

Screen: 1 page(s) · 3 section(s) · 16 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Diagnostic Imaging Order | Patient & Order | `patientId` | Patient | `typeahead` | Y |  |  |
| Diagnostic Imaging Order | Patient & Order | `encounterId` | Encounter ID | `text` |  |  |  |
| Diagnostic Imaging Order | Patient & Order | `orderDate` | Order Date | `date` | Y |  |  |
| Diagnostic Imaging Order | Patient & Order | `orderingProvider` | Ordering Provider | `typeahead` | Y |  |  |
| Diagnostic Imaging Order | Patient & Order | `urgency4` | Urgency | `select` | Y |  |  |
| Diagnostic Imaging Order | Study Details | `modalityType` | Modality | `select` | Y |  |  |
| Diagnostic Imaging Order | Study Details | `bodyPart2` | Body Part / Region | `text` | Y |  |  |
| Diagnostic Imaging Order | Study Details | `withContrast` | Contrast | `select` |  |  |  |
| Diagnostic Imaging Order | Study Details | `views` | Views / Protocol | `text` |  |  |  |
| Diagnostic Imaging Order | Study Details | `cptCodeImaging` | CPT Code | `text` |  |  |  |
| Diagnostic Imaging Order | Study Details | `preferredFacility` | Preferred Facility | `text` |  |  |  |
| Diagnostic Imaging Order | Clinical Information | `diagnosisCodes5` | ICD-10 Code(s) | `text` | Y |  |  |
| Diagnostic Imaging Order | Clinical Information | `clinicalIndication2` | Clinical Indication | `textarea` | Y |  |  |
| Diagnostic Imaging Order | Clinical Information | `relevantHistory2` | Relevant History / Prior Studies | `textarea` |  |  |  |
| Diagnostic Imaging Order | Clinical Information | `pregnancyStatus` | Pregnancy Status (females) | `select` |  |  |  |
| Diagnostic Imaging Order | Clinical Information | `contrastAllergy` | Contrast Allergy / Contraindications | `select` |  |  |  |

### Lab Order — `lab_order_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Laboratory Order | Patient & Order Context | `patientId` | Patient | `typeahead` | Y |  |  |
| Laboratory Order | Patient & Order Context | `encounterId` | Encounter ID | `text` |  |  |  |
| Laboratory Order | Patient & Order Context | `orderDate` | Order Date | `date` | Y |  |  |
| Laboratory Order | Patient & Order Context | `orderingProvider` | Ordering Provider | `typeahead` | Y |  |  |
| Laboratory Order | Patient & Order Context | `orderPriority` | Priority | `select` | Y |  |  |
| Laboratory Order | Patient & Order Context | `collectionSite` | Collection Site | `select` |  |  |  |
| Laboratory Order | Tests Ordered | `panelName` | Common Panels (check one or list individually below) | `select` | Y |  |  |
| Laboratory Order | Tests Ordered | `specificTests` | Additional Tests / Specific Panels | `textarea` |  |  |  |
| Laboratory Order | Tests Ordered | `specimenType` | Specimen Type | `select` |  |  |  |
| Laboratory Order | Clinical Information | `diagnosisCodes4` | ICD-10 Diagnosis Code(s) | `text` | Y |  |  |
| Laboratory Order | Clinical Information | `clinicalIndicator` | Clinical Indication | `textarea` |  |  |  |
| Laboratory Order | Clinical Information | `fastingRequired` | Fasting required (patient instructed) | `checkbox` |  |  |  |
| Laboratory Order | Clinical Information | `patientInstructions` | Patient Instructions | `textarea` |  |  |  |
| Laboratory Order | Clinical Information | `copyToProvider` | Copy Results To | `text` |  |  |  |

### Therapy Orders — `therapy_orders_cf`

Screen: 1 page(s) · 4 section(s) · 18 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLAIMS`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Therapy Order (PT / OT / ST) | Order Details | `patientId` | Patient | `typeahead` | Y |  |  |
| Therapy Order (PT / OT / ST) | Order Details | `orderDate` | Order Date | `date` | Y |  |  |
| Therapy Order (PT / OT / ST) | Order Details | `orderedBy` | Ordering Provider | `typeahead` | Y |  |  |
| Therapy Order (PT / OT / ST) | Order Details | `therapyType` | Therapy Type | `select` | Y |  |  |
| Therapy Order (PT / OT / ST) | Order Details | `settingType` | Setting | `select` |  |  |  |
| Therapy Order (PT / OT / ST) | Clinical Indication | `diagnosis` | Primary Diagnosis (ICD-10) | `typeahead` | Y |  |  |
| Therapy Order (PT / OT / ST) | Clinical Indication | `functionalLimitations` | Functional Limitations | `textarea` | Y |  |  |
| Therapy Order (PT / OT / ST) | Clinical Indication | `therapyGoals` | Therapy Goals | `textarea` | Y |  |  |
| Therapy Order (PT / OT / ST) | Clinical Indication | `precautions` | Precautions / Contraindications | `textarea` |  |  |  |
| Therapy Order (PT / OT / ST) | Therapy Prescription | `frequencyPerWeek` | Frequency (sessions/week) | `number` | Y |  |  |
| Therapy Order (PT / OT / ST) | Therapy Prescription | `durationWeeks` | Duration (weeks) | `number` | Y |  |  |
| Therapy Order (PT / OT / ST) | Therapy Prescription | `totalVisits` | Total Visits Authorized | `number` |  |  |  |
| Therapy Order (PT / OT / ST) | Therapy Prescription | `startDate` | Start Date | `date` |  |  |  |
| Therapy Order (PT / OT / ST) | Therapy Prescription | `preferredFacility` | Preferred Therapy Facility | `text` |  |  |  |
| Therapy Order (PT / OT / ST) | Therapy Prescription | `specialInstructions` | Special Instructions | `textarea` |  |  |  |
| Therapy Order (PT / OT / ST) | Status & Progress | `referralStatus` | Referral Status | `select` |  |  |  |
| Therapy Order (PT / OT / ST) | Status & Progress | `sessionsCompleted` | Sessions Completed | `number` |  |  |  |
| Therapy Order (PT / OT / ST) | Status & Progress | `progressNote` | Progress Update | `textarea` |  |  |  |

## Orthopedic Oncology

### Bone Tumor — `orthopedic_oncology_bone_tumor_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Bone Tumor — Staging and Surgical Planning | Diagnosis and Staging | `tumor_type` | Bone Tumor Type | `select` |  |  |  |
| Bone Tumor — Staging and Surgical Planning | Diagnosis and Staging | `enneking_stage` | Enneking / MSTS Stage | `select` |  |  |  |
| Bone Tumor — Staging and Surgical Planning | Surgical Plan | `surgical_margins` | Planned Surgical Margins | `select` |  |  |  |
| Bone Tumor — Staging and Surgical Planning | Surgical Plan | `reconstruction` | Reconstruction After Resection | `select` |  |  |  |

### Shoulder Instability / RC — `sports_medicine_shoulder_instability_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Shoulder Instability and Rotator Cuff Tear Assessment | Shoulder Instability | `instability_type` | Instability Pattern | `select` |  |  |  |
| Shoulder Instability and Rotator Cuff Tear Assessment | Shoulder Instability | `glenoid_bone_loss` | Glenoid Bone Loss (%; >25% = Latarjet procedure; 15-25% = consider Latarjet; <15% = arthroscopic Bankart adequate if Hill-Sachs engaging) | `number` |  |  |  |
| Shoulder Instability and Rotator Cuff Tear Assessment | Rotator Cuff Tear | `tear_pattern` | Rotator Cuff Tear Pattern | `select` |  |  |  |
| Shoulder Instability and Rotator Cuff Tear Assessment | Rotator Cuff Tear | `fatty_infiltration` | Goutallier Fatty Infiltration Grade | `select` |  |  |  |

### Soft Tissue Sarcoma — `orthopedic_oncology_soft_tissue_sarcoma_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Soft Tissue Sarcoma Assessment | Histology and Staging | `histology` | Sarcoma Histotype | `select` |  |  |  |
| Soft Tissue Sarcoma Assessment | Histology and Staging | `fnclcc_grade` | FNCLCC Histological Grade | `select` |  |  |  |
| Soft Tissue Sarcoma Assessment | Multidisciplinary Treatment | `radiation` | Radiation Therapy Role | `select` |  |  |  |
| Soft Tissue Sarcoma Assessment | Multidisciplinary Treatment | `chemotherapy` | Systemic Therapy | `select` |  |  |  |

## Pediatric Neurology

### Autism Spectrum Disorder — `pediatric_neurology_autism_spectrum_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Autism Spectrum Disorder — Diagnosis and Early Intervention | DSM-5 Diagnostic Criteria | `social_communication` | Social Communication Deficits (DSM-5 Criterion A) | `select` |  |  |  |
| Autism Spectrum Disorder — Diagnosis and Early Intervention | DSM-5 Diagnostic Criteria | `diagnostic_tools` | Diagnostic Assessment Tools (ADOS-2: Autism Diagnostic Observation Schedule — gold standard observational; ADI-R: Autism Diagnostic Interview-Revised — caregiver interview; M-CHAT-R/F: 16-24 months screening; CARS-2; GARS-3; developmental pediatrics or child psychiatry referral; early diagnosis before 3 years optimal; hearing test and genetic workup for all new diagnoses) | `text` |  |  |  |
| Autism Spectrum Disorder — Diagnosis and Early Intervention | Comorbidities and Genetic Workup | `comorbidities` | Comorbidity Assessment (ADHD 40-80% — methylphenidate lower response vs. neurotypical, higher side effects; anxiety 40%; OCD overlap; epilepsy 20-30% — EEG if regression or seizure concern; GI issues (constipation, GERD); sleep disorders (melatonin first-line); intellectual disability 30%; genetics: chromosomal microarray (CNV detection) for all ASD; FMR1 (fragile X) for all males; PTEN if macrocephaly; Rett syndrome (MECP2) in females) | `text` |  |  |  |
| Autism Spectrum Disorder — Diagnosis and Early Intervention | Comorbidities and Genetic Workup | `intervention` | Early Intervention Plan | `select` |  |  |  |

### Pediatric Epilepsy — `pediatric_epilepsy_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Epilepsy Management Visit | Patient & Epilepsy Type | `patientId` | Patient | `typeahead` | Y |  |  |
| Pediatric Epilepsy Management Visit | Patient & Epilepsy Type | `visitDate` | Visit Date | `date` | Y |  |  |
| Pediatric Epilepsy Management Visit | Patient & Epilepsy Type | `provider` | Pediatric Neurologist | `typeahead` | Y |  |  |
| Pediatric Epilepsy Management Visit | Patient & Epilepsy Type | `childAge` | Age (years) | `number` | Y |  |  |
| Pediatric Epilepsy Management Visit | Patient & Epilepsy Type | `epilepsyType` | Epilepsy Syndrome / Seizure Type | `select` | Y |  |  |
| Pediatric Epilepsy Management Visit | Patient & Epilepsy Type | `lastSeizure` | Date of Most Recent Seizure | `date` |  |  |  |
| Pediatric Epilepsy Management Visit | Seizure Control & Medications | `seizureControl` | Seizure Control Assessment | `textarea` | Y |  |  |
| Pediatric Epilepsy Management Visit | Seizure Control & Medications | `medications` | Antiseizure Medication Review | `textarea` | Y |  |  |
| Pediatric Epilepsy Management Visit | Treatment Plan & School Safety | `plan` | Assessment & Plan | `textarea` | Y |  |  |

### Pediatric Epilepsy Syndromes — `pediatric_neurology_epilepsy_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Epilepsy Syndromes — Dravet, LGS, Spasms, and KD | Age-Specific Epilepsy Syndromes | `infantile_spasms` | Infantile Spasms (West Syndrome) (onset 3-12 months; hypsarrhythmia on EEG (chaotic high-amplitude pattern); clinical: clusters of spasms (axial flexion or extension) on waking; URGENT: ACTH vs. vigabatrin; CHILD STUDY: ACTH 150 units/m2/day x2 weeks superior to placebo; UKISS: vigabatrin vs. ACTH: equal efficacy; COMBINED (ACTH + vigabatrin): ISISS trial ongoing; TREATMENT STANDARD (AAN/CNS 2012): HIGH-DOSE ACTH 150 units/m2/day QD x14 days (preferred); OR vigabatrin 50-150 mg/kg/day (especially tuberous sclerosis complex — vigabatrin superior); prednisolone 40-60 mg/day (oral steroid): used in UK as alternative; TSC-associated spasms: vigabatrin first-line (EPISTOP); response: check EEG at 2 weeks; non-response: switch or combination; PROGNOSIS: poor (only 30% developmental outcome if pre-existing brain abnormality); cryptocrypt syndrome (no identified cause): better prognosis; infantile spasms: URGENT EVALUATION (MRI brain, metabolic panel, genetics) | `text` |  |  |  |
| Pediatric Epilepsy Syndromes — Dravet, LGS, Spasms, and KD | Age-Specific Epilepsy Syndromes | `dravet` | Dravet Syndrome and SCN1A | `select` |  |  |  |
| Pediatric Epilepsy Syndromes — Dravet, LGS, Spasms, and KD | Lennox-Gastaut and Ketogenic Diet | `lgs` | Lennox-Gastaut Syndrome (LGS) (onset 1-7 years; multiple seizure types (tonic most characteristic, atonic (drop attacks), atypical absence); slow spike-wave on EEG (1.5-2.5 Hz); mental retardation common; TREATMENT: valproate (first-line), rufinamide (BANZEL), lamotrigine (reduce slowly — lowers seizure threshold if too rapid), clobazam, topiramate; fenfluramine (REIN-LGS trial): FDA approved LGS 2020; cannabidiol (Epidiolex): FDA approved LGS; GWPCARE trials; seizure freedom rare; goal: reduce drop attacks; VNS (vagus nerve stimulator); ketogenic diet; CORPUS CALLOSOTOMY: reduces atonic (drop attacks) 50-80%; division of anterior 2/3 corpus callosum; FELBAMATE (Felbatol): LGS approved; aplastic anemia + hepatotoxicity risk; REMS program; reserve for refractory LGS) | `text` |  |  |  |
| Pediatric Epilepsy Syndromes — Dravet, LGS, Spasms, and KD | Lennox-Gastaut and Ketogenic Diet | `ketogenic_diet` | Ketogenic Diet (KD) for Epilepsy | `select` |  |  |  |

## Platform

### Kanban Lane Configs — `KANBAN_CONFIGS`

Screen: 1 page(s) · 1 section(s) · 6 field(s) · UI LIVE · DB BUILT

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Kanban Lane Config | Kanban Lane Config (KanbanLaneConfigsRoutes; GET /api/kanban-configs = list all org configs; POST = create (owner=caller); PUT /{id} = update name/lane_ids (OWNER ONLY); DELETE /{id} = remove (OWNER ONLY); kanban_lane_configs table (idempotent DDL; sanctioned raw SQL); fields: id/org_id/name/owner_user_id/owner_name/lane_ids (comma or JSON array of lane slugs: patient_scheduled/patient_arrived/ready_for_intake/...); everyone in org can READ+APPLY any config, only creator can edit/delete; show=true browsable shared org catalog) | `klcId` | Config ID (read-only UUID) | `text` |  |  |  |
| Kanban Lane Config | Kanban Lane Config (KanbanLaneConfigsRoutes; GET /api/kanban-configs = list all org configs; POST = create (owner=caller); PUT /{id} = update name/lane_ids (OWNER ONLY); DELETE /{id} = remove (OWNER ONLY); kanban_lane_configs table (idempotent DDL; sanctioned raw SQL); fields: id/org_id/name/owner_user_id/owner_name/lane_ids (comma or JSON array of lane slugs: patient_scheduled/patient_arrived/ready_for_intake/...); everyone in org can READ+APPLY any config, only creator can edit/delete; show=true browsable shared org catalog) | `klcName` | Config Name (required; e.g. Front Desk View / Billing Only) | `text` | Y |  |  |
| Kanban Lane Config | Kanban Lane Config (KanbanLaneConfigsRoutes; GET /api/kanban-configs = list all org configs; POST = create (owner=caller); PUT /{id} = update name/lane_ids (OWNER ONLY); DELETE /{id} = remove (OWNER ONLY); kanban_lane_configs table (idempotent DDL; sanctioned raw SQL); fields: id/org_id/name/owner_user_id/owner_name/lane_ids (comma or JSON array of lane slugs: patient_scheduled/patient_arrived/ready_for_intake/...); everyone in org can READ+APPLY any config, only creator can edit/delete; show=true browsable shared org catalog) | `klcOwnerName` | Owner Name (read-only; set from JWT name/email on create) | `text` |  |  |  |
| Kanban Lane Config | Kanban Lane Config (KanbanLaneConfigsRoutes; GET /api/kanban-configs = list all org configs; POST = create (owner=caller); PUT /{id} = update name/lane_ids (OWNER ONLY); DELETE /{id} = remove (OWNER ONLY); kanban_lane_configs table (idempotent DDL; sanctioned raw SQL); fields: id/org_id/name/owner_user_id/owner_name/lane_ids (comma or JSON array of lane slugs: patient_scheduled/patient_arrived/ready_for_intake/...); everyone in org can READ+APPLY any config, only creator can edit/delete; show=true browsable shared org catalog) | `klcLaneIds` | Lane IDs (comma-separated lane slugs to show; e.g. patient_scheduled,patient_arrived,ready_for_intake) | `textarea` | Y |  |  |
| Kanban Lane Config | Kanban Lane Config (KanbanLaneConfigsRoutes; GET /api/kanban-configs = list all org configs; POST = create (owner=caller); PUT /{id} = update name/lane_ids (OWNER ONLY); DELETE /{id} = remove (OWNER ONLY); kanban_lane_configs table (idempotent DDL; sanctioned raw SQL); fields: id/org_id/name/owner_user_id/owner_name/lane_ids (comma or JSON array of lane slugs: patient_scheduled/patient_arrived/ready_for_intake/...); everyone in org can READ+APPLY any config, only creator can edit/delete; show=true browsable shared org catalog) | `klcCreatedAt` | Created At (ISO 8601; read-only) | `text` |  |  |  |
| Kanban Lane Config | Kanban Lane Config (KanbanLaneConfigsRoutes; GET /api/kanban-configs = list all org configs; POST = create (owner=caller); PUT /{id} = update name/lane_ids (OWNER ONLY); DELETE /{id} = remove (OWNER ONLY); kanban_lane_configs table (idempotent DDL; sanctioned raw SQL); fields: id/org_id/name/owner_user_id/owner_name/lane_ids (comma or JSON array of lane slugs: patient_scheduled/patient_arrived/ready_for_intake/...); everyone in org can READ+APPLY any config, only creator can edit/delete; show=true browsable shared org catalog) | `klcUpdatedAt` | Updated At (ISO 8601; read-only) | `text` |  |  |  |

### Notifications — `NOTIFICATIONS`

Screen: 1 page(s) · 1 section(s) · 9 field(s) · UI LIVE · DB BUILT · tables `NOTIFICATION_DELIVERIES`, `USERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Notification | Notification | `ntfId` | Notification ID | `text` |  |  |  |
| Notification | Notification | `ntfType` | Type (claim_alert/result_review/task_assigned/workflow/system) | `text` |  |  |  |
| Notification | Notification | `ntfTitle` | Title | `text` |  |  |  |
| Notification | Notification | `ntfBody` | Body | `textarea` |  |  |  |
| Notification | Notification | `ntfPriority` | Priority (low/medium/high/urgent) | `text` |  |  |  |
| Notification | Notification | `ntfIsRead` | Is Read | `checkbox` |  |  |  |
| Notification | Notification | `ntfCreatedAt` | Created At | `text` |  |  |  |
| Notification | Notification | `ntfResourceType` | Resource Type (claim/patient/order/task) | `text` |  |  |  |
| Notification | Notification | `ntfResourceId` | Resource ID (link to context) | `text` |  |  |  |

### Workflow Board — `WORKFLOW_BOARD`

Screen: 1 page(s) · 1 section(s) · 8 field(s) · UI LIVE · DB BUILT · tables `APPOINTMENTS`, `CHARGE_REVIEW_QUEUE`, `CLAIMS`, `CLINICAL_TASKS`, `DENIALS`, `ENCOUNTERS`, `PORTAL_PATIENT_ESTABLISHMENT_REQUESTS`, `PORTAL_USERS`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Work Item | Workflow Board (WorkflowBoardRoutes; GET /api/workflow/board; JWT authenticate; optional practiceId/boardDate/horizonDays; SERVER-SIDE SINGLE-SOURCE OF TRUTH for Kanban + Event Dashboard parity (D7-F7 count-equals-cards invariant); projects ALL entity types: CLAIMS (lane via wbClaimLane: denial_appeal/ar_follow_up/patient_balance/payer_response/claim_needs_scrub/ready_to_submit) + ENCOUNTERS + CHARGE_REVIEW_QUEUE (ready_for_coding/ready_to_claim) + APPOINTMENTS (window-filtered: patient_scheduled/patient_arrived/ready_for_intake/insurance_exception/blocked_review) + PORTAL_USERS (review_registration/patient_needs_schedule) + CLINICAL_TASKS (clinical_follow_up); suppression passes + collapseToOneCardPerPatient; 22-lane WB_LANE_PROGRESSION; B3/D8.11 per-claim riskScore/riskTier from STATUS_REASON; CLAIMSCrud+DENIALSCrud+PRACTICESCrud+ENCOUNTERSCrud+CHARGE_REVIEW_QUEUECrud+APPOINTMENTSCrud+PORTAL_USERSCrud+PORTAL_PATIENT_ESTABLISHMENT_REQUESTSCrud+CLINICAL_TASKSCrud; org-scoped; returns {workItems, laneCounts, entityScope, generatedAt}) | `wbId` | Work Item ID (entityType:entityId:lane; read-only) | `text` |  |  |  |
| Work Item | Workflow Board (WorkflowBoardRoutes; GET /api/workflow/board; JWT authenticate; optional practiceId/boardDate/horizonDays; SERVER-SIDE SINGLE-SOURCE OF TRUTH for Kanban + Event Dashboard parity (D7-F7 count-equals-cards invariant); projects ALL entity types: CLAIMS (lane via wbClaimLane: denial_appeal/ar_follow_up/patient_balance/payer_response/claim_needs_scrub/ready_to_submit) + ENCOUNTERS + CHARGE_REVIEW_QUEUE (ready_for_coding/ready_to_claim) + APPOINTMENTS (window-filtered: patient_scheduled/patient_arrived/ready_for_intake/insurance_exception/blocked_review) + PORTAL_USERS (review_registration/patient_needs_schedule) + CLINICAL_TASKS (clinical_follow_up); suppression passes + collapseToOneCardPerPatient; 22-lane WB_LANE_PROGRESSION; B3/D8.11 per-claim riskScore/riskTier from STATUS_REASON; CLAIMSCrud+DENIALSCrud+PRACTICESCrud+ENCOUNTERSCrud+CHARGE_REVIEW_QUEUECrud+APPOINTMENTSCrud+PORTAL_USERSCrud+PORTAL_PATIENT_ESTABLISHMENT_REQUESTSCrud+CLINICAL_TASKSCrud; org-scoped; returns {workItems, laneCounts, entityScope, generatedAt}) | `wbEntityType` | Entity Type (claim/encounter/charge_review/appointment/portal_user/clinical_follow_up; read-only) | `text` |  |  |  |
| Work Item | Workflow Board (WorkflowBoardRoutes; GET /api/workflow/board; JWT authenticate; optional practiceId/boardDate/horizonDays; SERVER-SIDE SINGLE-SOURCE OF TRUTH for Kanban + Event Dashboard parity (D7-F7 count-equals-cards invariant); projects ALL entity types: CLAIMS (lane via wbClaimLane: denial_appeal/ar_follow_up/patient_balance/payer_response/claim_needs_scrub/ready_to_submit) + ENCOUNTERS + CHARGE_REVIEW_QUEUE (ready_for_coding/ready_to_claim) + APPOINTMENTS (window-filtered: patient_scheduled/patient_arrived/ready_for_intake/insurance_exception/blocked_review) + PORTAL_USERS (review_registration/patient_needs_schedule) + CLINICAL_TASKS (clinical_follow_up); suppression passes + collapseToOneCardPerPatient; 22-lane WB_LANE_PROGRESSION; B3/D8.11 per-claim riskScore/riskTier from STATUS_REASON; CLAIMSCrud+DENIALSCrud+PRACTICESCrud+ENCOUNTERSCrud+CHARGE_REVIEW_QUEUECrud+APPOINTMENTSCrud+PORTAL_USERSCrud+PORTAL_PATIENT_ESTABLISHMENT_REQUESTSCrud+CLINICAL_TASKSCrud; org-scoped; returns {workItems, laneCounts, entityScope, generatedAt}) | `wbEntityId` | Entity ID (UUID; read-only) | `text` |  |  |  |
| Work Item | Workflow Board (WorkflowBoardRoutes; GET /api/workflow/board; JWT authenticate; optional practiceId/boardDate/horizonDays; SERVER-SIDE SINGLE-SOURCE OF TRUTH for Kanban + Event Dashboard parity (D7-F7 count-equals-cards invariant); projects ALL entity types: CLAIMS (lane via wbClaimLane: denial_appeal/ar_follow_up/patient_balance/payer_response/claim_needs_scrub/ready_to_submit) + ENCOUNTERS + CHARGE_REVIEW_QUEUE (ready_for_coding/ready_to_claim) + APPOINTMENTS (window-filtered: patient_scheduled/patient_arrived/ready_for_intake/insurance_exception/blocked_review) + PORTAL_USERS (review_registration/patient_needs_schedule) + CLINICAL_TASKS (clinical_follow_up); suppression passes + collapseToOneCardPerPatient; 22-lane WB_LANE_PROGRESSION; B3/D8.11 per-claim riskScore/riskTier from STATUS_REASON; CLAIMSCrud+DENIALSCrud+PRACTICESCrud+ENCOUNTERSCrud+CHARGE_REVIEW_QUEUECrud+APPOINTMENTSCrud+PORTAL_USERSCrud+PORTAL_PATIENT_ESTABLISHMENT_REQUESTSCrud+CLINICAL_TASKSCrud; org-scoped; returns {workItems, laneCounts, entityScope, generatedAt}) | `wbLane` | Kanban Lane (see WB_LANE_PROGRESSION 22 values; read-only) | `text` |  |  |  |
| Work Item | Workflow Board (WorkflowBoardRoutes; GET /api/workflow/board; JWT authenticate; optional practiceId/boardDate/horizonDays; SERVER-SIDE SINGLE-SOURCE OF TRUTH for Kanban + Event Dashboard parity (D7-F7 count-equals-cards invariant); projects ALL entity types: CLAIMS (lane via wbClaimLane: denial_appeal/ar_follow_up/patient_balance/payer_response/claim_needs_scrub/ready_to_submit) + ENCOUNTERS + CHARGE_REVIEW_QUEUE (ready_for_coding/ready_to_claim) + APPOINTMENTS (window-filtered: patient_scheduled/patient_arrived/ready_for_intake/insurance_exception/blocked_review) + PORTAL_USERS (review_registration/patient_needs_schedule) + CLINICAL_TASKS (clinical_follow_up); suppression passes + collapseToOneCardPerPatient; 22-lane WB_LANE_PROGRESSION; B3/D8.11 per-claim riskScore/riskTier from STATUS_REASON; CLAIMSCrud+DENIALSCrud+PRACTICESCrud+ENCOUNTERSCrud+CHARGE_REVIEW_QUEUECrud+APPOINTMENTSCrud+PORTAL_USERSCrud+PORTAL_PATIENT_ESTABLISHMENT_REQUESTSCrud+CLINICAL_TASKSCrud; org-scoped; returns {workItems, laneCounts, entityScope, generatedAt}) | `wbPatientId` | Patient ID (read-only; empty for unmatched portal registrations) | `text` |  |  |  |
| Work Item | Workflow Board (WorkflowBoardRoutes; GET /api/workflow/board; JWT authenticate; optional practiceId/boardDate/horizonDays; SERVER-SIDE SINGLE-SOURCE OF TRUTH for Kanban + Event Dashboard parity (D7-F7 count-equals-cards invariant); projects ALL entity types: CLAIMS (lane via wbClaimLane: denial_appeal/ar_follow_up/patient_balance/payer_response/claim_needs_scrub/ready_to_submit) + ENCOUNTERS + CHARGE_REVIEW_QUEUE (ready_for_coding/ready_to_claim) + APPOINTMENTS (window-filtered: patient_scheduled/patient_arrived/ready_for_intake/insurance_exception/blocked_review) + PORTAL_USERS (review_registration/patient_needs_schedule) + CLINICAL_TASKS (clinical_follow_up); suppression passes + collapseToOneCardPerPatient; 22-lane WB_LANE_PROGRESSION; B3/D8.11 per-claim riskScore/riskTier from STATUS_REASON; CLAIMSCrud+DENIALSCrud+PRACTICESCrud+ENCOUNTERSCrud+CHARGE_REVIEW_QUEUECrud+APPOINTMENTSCrud+PORTAL_USERSCrud+PORTAL_PATIENT_ESTABLISHMENT_REQUESTSCrud+CLINICAL_TASKSCrud; org-scoped; returns {workItems, laneCounts, entityScope, generatedAt}) | `wbStatus` | Entity Status (normalized lowercase; read-only) | `text` |  |  |  |
| Work Item | Workflow Board (WorkflowBoardRoutes; GET /api/workflow/board; JWT authenticate; optional practiceId/boardDate/horizonDays; SERVER-SIDE SINGLE-SOURCE OF TRUTH for Kanban + Event Dashboard parity (D7-F7 count-equals-cards invariant); projects ALL entity types: CLAIMS (lane via wbClaimLane: denial_appeal/ar_follow_up/patient_balance/payer_response/claim_needs_scrub/ready_to_submit) + ENCOUNTERS + CHARGE_REVIEW_QUEUE (ready_for_coding/ready_to_claim) + APPOINTMENTS (window-filtered: patient_scheduled/patient_arrived/ready_for_intake/insurance_exception/blocked_review) + PORTAL_USERS (review_registration/patient_needs_schedule) + CLINICAL_TASKS (clinical_follow_up); suppression passes + collapseToOneCardPerPatient; 22-lane WB_LANE_PROGRESSION; B3/D8.11 per-claim riskScore/riskTier from STATUS_REASON; CLAIMSCrud+DENIALSCrud+PRACTICESCrud+ENCOUNTERSCrud+CHARGE_REVIEW_QUEUECrud+APPOINTMENTSCrud+PORTAL_USERSCrud+PORTAL_PATIENT_ESTABLISHMENT_REQUESTSCrud+CLINICAL_TASKSCrud; org-scoped; returns {workItems, laneCounts, entityScope, generatedAt}) | `wbRiskScore` | Risk Score (0-99; claim entity only; B3/D8.11 denial risk; read-only) | `text` |  |  |  |
| Work Item | Workflow Board (WorkflowBoardRoutes; GET /api/workflow/board; JWT authenticate; optional practiceId/boardDate/horizonDays; SERVER-SIDE SINGLE-SOURCE OF TRUTH for Kanban + Event Dashboard parity (D7-F7 count-equals-cards invariant); projects ALL entity types: CLAIMS (lane via wbClaimLane: denial_appeal/ar_follow_up/patient_balance/payer_response/claim_needs_scrub/ready_to_submit) + ENCOUNTERS + CHARGE_REVIEW_QUEUE (ready_for_coding/ready_to_claim) + APPOINTMENTS (window-filtered: patient_scheduled/patient_arrived/ready_for_intake/insurance_exception/blocked_review) + PORTAL_USERS (review_registration/patient_needs_schedule) + CLINICAL_TASKS (clinical_follow_up); suppression passes + collapseToOneCardPerPatient; 22-lane WB_LANE_PROGRESSION; B3/D8.11 per-claim riskScore/riskTier from STATUS_REASON; CLAIMSCrud+DENIALSCrud+PRACTICESCrud+ENCOUNTERSCrud+CHARGE_REVIEW_QUEUECrud+APPOINTMENTSCrud+PORTAL_USERSCrud+PORTAL_PATIENT_ESTABLISHMENT_REQUESTSCrud+CLINICAL_TASKSCrud; org-scoped; returns {workItems, laneCounts, entityScope, generatedAt}) | `wbRiskTier` | Risk Tier (critical/high/medium/low; claim entity only; read-only) | `text` |  |  |  |

## Therapy

### OT Evaluation — `occupational_therapy_eval_cf`

Screen: 1 page(s) · 3 section(s) · 17 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Occupational Therapy Evaluation | Patient & Referral | `patientId` | Patient | `typeahead` | Y |  |  |
| Occupational Therapy Evaluation | Patient & Referral | `evalDate` | Evaluation Date | `date` | Y |  |  |
| Occupational Therapy Evaluation | Patient & Referral | `therapist` | OT / COTA | `typeahead` | Y |  |  |
| Occupational Therapy Evaluation | Patient & Referral | `referringProvider` | Referring Provider | `typeahead` | Y |  |  |
| Occupational Therapy Evaluation | Patient & Referral | `referralDiagnosis` | Referral Diagnosis | `text` | Y |  |  |
| Occupational Therapy Evaluation | Patient & Referral | `referralReason` | Referral Reason | `select` | Y |  |  |
| Occupational Therapy Evaluation | ADL / IADL Assessment | `fedDressing` | Dressing | `select` | Y |  |  |
| Occupational Therapy Evaluation | ADL / IADL Assessment | `fedBathing` | Bathing / Hygiene | `select` | Y |  |  |
| Occupational Therapy Evaluation | ADL / IADL Assessment | `fedToileting` | Toileting | `select` | Y |  |  |
| Occupational Therapy Evaluation | ADL / IADL Assessment | `fedFeeding` | Feeding / Eating | `select` | Y |  |  |
| Occupational Therapy Evaluation | ADL / IADL Assessment | `fedMealPrep` | Meal Preparation (IADL) | `select` | Y |  |  |
| Occupational Therapy Evaluation | ADL / IADL Assessment | `fedMedMgmt` | Medication Management (IADL) | `select` | Y |  |  |
| Occupational Therapy Evaluation | ADL / IADL Assessment | `adlNarrative` | ADL/IADL Narrative | `textarea` | Y |  |  |
| Occupational Therapy Evaluation | Goals & Plan | `stGoals` | Short-Term Goals (4 weeks) | `textarea` | Y |  |  |
| Occupational Therapy Evaluation | Goals & Plan | `ltGoals` | Long-Term Goals (12 weeks) | `textarea` | Y |  |  |
| Occupational Therapy Evaluation | Goals & Plan | `frequency` | Treatment Frequency | `select` | Y |  |  |
| Occupational Therapy Evaluation | Goals & Plan | `equipment` | Adaptive Equipment Recommended | `textarea` |  |  |  |

### Physical Therapy Visit — `physical_therapy_visit_cf`

Screen: 1 page(s) · 4 section(s) · 15 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Physical Therapy Visit Note | Patient & Visit | `patientId` | Patient | `typeahead` | Y |  |  |
| Physical Therapy Visit Note | Patient & Visit | `visitDate` | Visit Date | `date` | Y |  |  |
| Physical Therapy Visit Note | Patient & Visit | `therapist` | PT / PTA | `typeahead` | Y |  |  |
| Physical Therapy Visit Note | Patient & Visit | `visitNumber` | Visit Number (this episode) | `number` |  |  |  |
| Physical Therapy Visit Note | Patient & Visit | `visitType` | Visit Type | `select` | Y |  |  |
| Physical Therapy Visit Note | Patient & Visit | `diagnosis` | Referring Diagnosis | `text` | Y |  |  |
| Physical Therapy Visit Note | Subjective | `painScore` | Pain NRS (0-10) | `select` | Y |  |  |
| Physical Therapy Visit Note | Subjective | `subjectiveReport` | Patient Report | `textarea` | Y |  |  |
| Physical Therapy Visit Note | Objective | `rom` | ROM / Measurements | `textarea` | Y |  |  |
| Physical Therapy Visit Note | Objective | `functionalMeasures` | Functional Measures / Tests | `textarea` | Y |  |  |
| Physical Therapy Visit Note | Treatment & Plan | `interventions` | Interventions Today | `textarea` | Y |  |  |
| Physical Therapy Visit Note | Treatment & Plan | `hep` | Home Exercise Program (HEP) | `textarea` | Y |  |  |
| Physical Therapy Visit Note | Treatment & Plan | `ptGoalsProgress` | Goal Progress | `select` | Y |  |  |
| Physical Therapy Visit Note | Treatment & Plan | `nextVisit` | Next Session | `date` |  |  |  |
| Physical Therapy Visit Note | Treatment & Plan | `remaining` | Sessions Remaining (authorized) | `number` |  |  |  |

### SLP Evaluation — `speech_therapy_eval_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Speech-Language Pathology Evaluation | Patient & Referral | `patientId` | Patient | `typeahead` | Y |  |  |
| Speech-Language Pathology Evaluation | Patient & Referral | `evalDate` | Evaluation Date | `date` | Y |  |  |
| Speech-Language Pathology Evaluation | Patient & Referral | `slp` | SLP / SLPA | `typeahead` | Y |  |  |
| Speech-Language Pathology Evaluation | Patient & Referral | `referralDx` | Referral Diagnosis | `text` | Y |  |  |
| Speech-Language Pathology Evaluation | Patient & Referral | `areaOfConcern` | Primary Area of Concern | `select` | Y |  |  |
| Speech-Language Pathology Evaluation | Swallowing Assessment (if applicable) | `dysphagiaPresent` | Dysphagia concern present | `checkbox` |  |  |  |
| Speech-Language Pathology Evaluation | Swallowing Assessment (if applicable) | `clinicalSwallow` | Clinical Swallowing Evaluation Result | `select` |  |  |  |
| Speech-Language Pathology Evaluation | Swallowing Assessment (if applicable) | `iddsiLevel` | IDDSI Diet Texture Level Recommended | `select` |  |  |  |
| Speech-Language Pathology Evaluation | Language / Speech Assessment | `expressiveLanguage` | Expressive Language | `select` |  |  |  |
| Speech-Language Pathology Evaluation | Language / Speech Assessment | `receptiveLanguage` | Receptive Language / Comprehension | `select` |  |  |  |
| Speech-Language Pathology Evaluation | Language / Speech Assessment | `speechIntelligibility` | Speech Intelligibility | `select` |  |  |  |
| Speech-Language Pathology Evaluation | Language / Speech Assessment | `findingsNarrative` | Clinical Findings Narrative | `textarea` | Y |  |  |
| Speech-Language Pathology Evaluation | Language / Speech Assessment | `slpGoals` | Treatment Goals | `textarea` | Y |  |  |
| Speech-Language Pathology Evaluation | Language / Speech Assessment | `slpFrequency` | Treatment Frequency | `select` | Y |  |  |

## Workflow

### Workflow Definitions — `workflows_cf`

Screen: 3 page(s) · 3 section(s) · 16 field(s) · UI LIVE · DB BUILT

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Workflow Definitions | Workflow | `wfsId` | Workflow ID | `text` |  |  |  |
| Workflow Definitions | Workflow | `wfsName` | Name | `text` |  |  |  |
| Workflow Definitions | Workflow | `wfsDescription` | Description | `text` |  |  |  |
| Workflow Definitions | Workflow | `wfsStepCount` | Step Count | `number` |  |  |  |
| Workflow Definitions | Workflow | `wfsInstanceSource` | Instance Source API | `text` |  |  |  |
| Step Detail | Workflow Step | `wfsStepId` | Step ID | `text` |  |  |  |
| Step Detail | Workflow Step | `wfsStepLabel` | Label | `text` |  |  |  |
| Step Detail | Workflow Step | `wfsStepScreen` | Screen (formType) | `text` |  |  |  |
| Step Detail | Workflow Step | `wfsStepUrl` | URL Template | `text` |  |  |  |
| Step Detail | Workflow Step | `wfsStepEntity` | Entity | `text` |  |  |  |
| Step Detail | Workflow Step | `wfsStepPrev` | Previous Step | `text` |  |  |  |
| Step Detail | Workflow Step | `wfsStepNext` | Next Step | `text` |  |  |  |
| Step Detail | Workflow Step | `wfsStepCompleteStatuses` | Complete When Status In | `text` |  |  |  |
| Step Detail | Workflow Step | `wfsStepLanes` | Board Lanes (JSON) | `textarea` |  |  |  |
| Edit Workflow Definition | Edit via API | `wfsEditWorkflowId` | Workflow ID to Update | `text` | Y |  |  |
| Edit Workflow Definition | Edit via API | `wfsEditStepsJson` | Steps Array (JSON) for PUT /api/workflows/{id} | `textarea` | Y |  |  |

### Workflow Events — `workflow_events_cf`

Screen: 3 page(s) · 3 section(s) · 30 field(s) · UI LIVE · DB BUILT · tables `PRACTICES`, `SOURCE_RECORD_EVENTS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Event Log | Filter | `wePracticeId` | Practice ID (required) | `text` | Y |  |  |
| Event Log | Filter | `weEventType` | Event Type Filter | `text` |  |  |  |
| Event Log | Filter | `weSourceType` | Source Type Filter | `text` |  |  |  |
| Event Log | Filter | `weLimit` | Limit (1-500, default 100) | `number` |  |  |  |
| Event Detail | Event | `weId` | Event ID | `text` |  |  |  |
| Event Detail | Event | `weEventTypeDisplay` | Event Type | `text` |  |  |  |
| Event Detail | Event | `weSourceTypeDisplay` | Source Type | `text` |  |  |  |
| Event Detail | Event | `weSourceId` | Source ID | `text` |  |  |  |
| Event Detail | Event | `wePatientId` | Patient ID | `text` |  |  |  |
| Event Detail | Event | `weEncounterId` | Encounter ID | `text` |  |  |  |
| Event Detail | Event | `wePriorState` | Prior State | `text` |  |  |  |
| Event Detail | Event | `weNewState` | New State | `text` |  |  |  |
| Event Detail | Event | `weActorUserId` | Actor User ID | `text` |  |  |  |
| Event Detail | Event | `weSummary` | Summary | `text` |  |  |  |
| Event Detail | Event | `weCreatedAt` | Created At | `text` |  |  |  |
| Create Event | New Event | `wePostPracticeId` | Practice ID (required) | `text` | Y |  |  |
| Create Event | New Event | `wePostEventType` | Event Type (required) | `text` | Y |  |  |
| Create Event | New Event | `wePostSourceType` | Source Type (required) | `text` | Y |  |  |
| Create Event | New Event | `wePostSourceId` | Source ID (UUID) | `text` |  |  |  |
| Create Event | New Event | `wePostPatientId` | Patient ID (UUID) | `text` |  |  |  |
| Create Event | New Event | `wePostEncounterId` | Encounter ID (UUID) | `text` |  |  |  |
| Create Event | New Event | `wePostPriorState` | Prior State | `text` |  |  |  |
| Create Event | New Event | `wePostNewState` | New State | `text` |  |  |  |
| Create Event | New Event | `wePostSummary` | Summary | `text` |  |  |  |
| Create Event | New Event | `wePostNotify` | Create Notification | `checkbox` |  |  |  |
| Create Event | New Event | `wePostNotifyRole` | Notify Role | `text` |  |  |  |
| Create Event | New Event | `wePostSeverity` | Notification Severity | `select` |  |  |  |
| Create Event | New Event | `wePostTitle` | Notification Title | `text` |  |  |  |
| Create Event | New Event | `wePostMessage` | Notification Message | `text` |  |  |  |
| Create Event | New Event | `wePostActionUrl` | Action URL | `text` |  |  |  |

### Workflows — `WORKFLOWS`

Screen: 1 page(s) · 2 section(s) · 11 field(s) · UI LIVE · DB BUILT

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Workflow Definition | Workflow | `wfId` | Workflow ID (e.g. primary-visit) | `text` |  |  |  |
| Workflow Definition | Workflow | `wfName` | Name | `text` |  |  |  |
| Workflow Definition | Workflow | `wfDescription` | Description | `text` |  |  |  |
| Workflow Definition | Workflow | `wfStepCount` | Step Count (in list view) | `text` |  |  |  |
| Workflow Definition | Steps (detail view) | `wfStepId` | Step ID | `text` |  |  |  |
| Workflow Definition | Steps (detail view) | `wfStepLabel` | Step Label | `text` |  |  |  |
| Workflow Definition | Steps (detail view) | `wfStepScreen` | Screen (formType) | `text` |  |  |  |
| Workflow Definition | Steps (detail view) | `wfStepUrl` | URL Template | `text` |  |  |  |
| Workflow Definition | Steps (detail view) | `wfStepEntity` | Entity | `text` |  |  |  |
| Workflow Definition | Steps (detail view) | `wfStepPrev` | Previous Step ID | `text` |  |  |  |
| Workflow Definition | Steps (detail view) | `wfStepNext` | Next Step ID | `text` |  |  |  |

## Administration

### Staff Credentials — `staff_credentials_cf`

Screen: 1 page(s) · 5 section(s) · 23 field(s) · UI LIVE · DB BUILT

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Credential | Staff Member | `staffId` | Staff ID | `text` | Y |  |  |
| Credential | Staff Member | `staffName` | Staff Name | `text` |  |  |  |
| Credential | Staff Member | `staffRole` | Role / Title | `text` |  |  |  |
| Credential | Credential Details | `credentialType` | Type | `select` | Y |  |  |
| Credential | Credential Details | `credentialName` | Credential Name | `text` | Y |  |  |
| Credential | Credential Details | `credentialNumber` | License / Certificate Number | `text` |  |  |  |
| Credential | Credential Details | `issuingAuthority` | Issuing Authority | `text` |  |  |  |
| Credential | Credential Details | `issuingState` | State | `text` |  |  |  |
| Credential | Credential Details | `npi` | NPI | `text` |  |  |  |
| Credential | Dates | `issuedDate` | Issued Date | `date` |  |  |  |
| Credential | Dates | `effectiveDate` | Effective Date | `date` |  |  |  |
| Credential | Dates | `expirationDate` | Expiration Date | `date` |  |  |  |
| Credential | Dates | `renewalReminderDays` | Reminder Days Before Expiry | `number` |  |  |  |
| Credential | DEA / CDS Details | `cdsNumber` | CDS Number | `text` |  |  |  |
| Credential | DEA / CDS Details | `deaSchedule` | DEA Schedule | `text` |  |  |  |
| Credential | DEA / CDS Details | `primaryState` | Primary State Registration | `checkbox` |  |  |  |
| Credential | Verification | `verifiedBy` | Verified By | `text` |  |  |  |
| Credential | Verification | `verifiedDate` | Verified Date | `date` |  |  |  |
| Credential | Verification | `status` | Status | `select` |  |  |  |
| Credential | Verification | `documentRef` | Document Reference | `text` |  |  |  |
| Credential | Verification | `specialties` | Specialties | `text` |  |  |  |
| Credential | Verification | `restrictions` | Restrictions | `text` |  |  |  |
| Credential | Verification | `notes` | Notes | `textarea` |  |  |  |

### Staff Scheduling — `staff_scheduling_cf`

Screen: 1 page(s) · 1 section(s) · 11 field(s) · UI LIVE · DB BUILT

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Shift | Shift | `staffId` | Staff ID | `text` | Y |  |  |
| Shift | Shift | `staffName` | Staff Name | `text` |  |  |  |
| Shift | Shift | `staffRole` | Role | `text` |  |  |  |
| Shift | Shift | `shiftDate` | Shift Date | `date` | Y |  |  |
| Shift | Shift | `shiftType` | Shift Type | `select` |  |  |  |
| Shift | Shift | `startTime` | Start Time | `text` |  |  |  |
| Shift | Shift | `endTime` | End Time | `text` |  |  |  |
| Shift | Shift | `locationId` | Location ID | `text` |  |  |  |
| Shift | Shift | `locationName` | Location Name | `text` |  |  |  |
| Shift | Shift | `status` | Status | `select` |  |  |  |
| Shift | Shift | `notes` | Notes | `text` |  |  |  |

## Anesthesia

### Post-Op / PACU Note — `anesthesia_postop_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Post-Operative / PACU Note | Procedure Completed | `procedure_performed` | Procedure Performed | `text` |  |  |  |
| Post-Operative / PACU Note | Procedure Completed | `anesthesia_type_used` | Anesthesia Used | `select` |  |  |  |
| Post-Operative / PACU Note | Procedure Completed | `duration_anesthesia` | Anesthesia Duration (minutes) | `number` |  |  |  |
| Post-Operative / PACU Note | Procedure Completed | `blood_loss` | Estimated Blood Loss (mL) | `number` |  |  |  |
| Post-Operative / PACU Note | Procedure Completed | `fluids_given` | Fluids Administered (type and volume mL) | `text` |  |  |  |
| Post-Operative / PACU Note | PACU Assessment | `aldrete_score` | Aldrete Score (0-10 — ≥9 = discharge eligible from PACU: activity 2, resp 2, circulation 2, consciousness 2, SpO2 2) | `number` |  |  |  |
| Post-Operative / PACU Note | PACU Assessment | `pain_pacu` | Pain Score in PACU (0-10) | `number` |  |  |  |
| Post-Operative / PACU Note | PACU Assessment | `nausea_vomiting` | PONV (post-op nausea / vomiting) occurred (treated with ondansetron / promethazine / scopolamine) | `checkbox` |  |  |  |
| Post-Operative / PACU Note | PACU Assessment | `spo2_pacu` | SpO2 in PACU (%) | `number` |  |  |  |
| Post-Operative / PACU Note | PACU Assessment | `temperature` | Temperature on Arrival to PACU (°C — hypothermia <36°C: warming measures) | `number` |  |  |  |
| Post-Operative / PACU Note | Intra/Post-Op Complications | `complications_noted` | Complications | `select` |  |  |  |
| Post-Operative / PACU Note | Intra/Post-Op Complications | `disposition` | Disposition | `select` |  |  |  |
| Post-Operative / PACU Note | Intra/Post-Op Complications | `notes` | Post-Operative Notes and Instructions | `textarea` |  |  |  |

### Pre-Op Assessment — `anesthesia_preop_cf`

Screen: 1 page(s) · 5 section(s) · 19 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pre-Operative Anesthesia Assessment | Surgical Procedure | `planned_procedure` | Planned Procedure and Surgeon | `text` |  |  |  |
| Pre-Operative Anesthesia Assessment | Surgical Procedure | `surgery_date` | Surgery Date | `date` |  |  |  |
| Pre-Operative Anesthesia Assessment | Surgical Procedure | `urgency` | Urgency | `select` |  |  |  |
| Pre-Operative Anesthesia Assessment | Surgical Procedure | `anesthesia_type` | Planned Anesthesia | `select` |  |  |  |
| Pre-Operative Anesthesia Assessment | ASA Physical Status | `asa_class` | ASA Classification | `select` |  |  |  |
| Pre-Operative Anesthesia Assessment | ASA Physical Status | `mets` | Functional Capacity (METs) | `select` |  |  |  |
| Pre-Operative Anesthesia Assessment | Airway Assessment | `mallampati` | Mallampati Class | `select` |  |  |  |
| Pre-Operative Anesthesia Assessment | Airway Assessment | `mouth_opening` | Mouth Opening (cm — <3 cm = difficult laryngoscopy) | `number` |  |  |  |
| Pre-Operative Anesthesia Assessment | Airway Assessment | `thyromental_distance` | Thyromental Distance (cm — <6 cm = difficult intubation) | `number` |  |  |  |
| Pre-Operative Anesthesia Assessment | Airway Assessment | `neck_mobility` | Neck Mobility | `select` |  |  |  |
| Pre-Operative Anesthesia Assessment | Airway Assessment | `prior_difficult_airway` | History of difficult intubation (review anesthesia records; have video laryngoscope, GlideScope, FOB available) | `checkbox` |  |  |  |
| Pre-Operative Anesthesia Assessment | Medical History and Medications | `cardiac_risk` | Cardiac History (CAD, CHF, valvular disease, arrhythmias — stents, pacemaker, ICD) | `textarea` |  |  |  |
| Pre-Operative Anesthesia Assessment | Medical History and Medications | `pulmonary_risk` | Pulmonary History (COPD, OSA, asthma — CPAP use, recent exacerbation) | `textarea` |  |  |  |
| Pre-Operative Anesthesia Assessment | Medical History and Medications | `medications_to_hold` | Medications to Hold Pre-Op (date/time: ACEi/ARBs day of surgery, anticoagulants per bridge protocol, antidiabetics) | `textarea` |  |  |  |
| Pre-Operative Anesthesia Assessment | Medical History and Medications | `last_meal` | Last Meal / NPO Status (ASA: 8h solids, 6h light meal, 2h clear liquids for GA) | `text` |  |  |  |
| Pre-Operative Anesthesia Assessment | Medical History and Medications | `allergies` | Allergies (especially latex, antibiotics, contrast, anesthetic agents) | `textarea` |  |  |  |
| Pre-Operative Anesthesia Assessment | Anesthesia Plan | `anesthesia_plan` | Anesthesia Plan (induction, maintenance, monitoring, regional adjuncts, anticipated difficult airway plan) | `textarea` |  |  |  |
| Pre-Operative Anesthesia Assessment | Anesthesia Plan | `antiemetic_prophylaxis` | PONV (post-op nausea/vomiting) prophylaxis planned (Apfel score ≥2: ondansetron + dexamethasone + scopolamine; TIVA consideration) | `checkbox` |  |  |  |
| Pre-Operative Anesthesia Assessment | Anesthesia Plan | `preop_orders` | Pre-Op Orders Placed (IV access, monitoring, pre-med) | `textarea` |  |  |  |

## Cardiology / Internal Medicine

### Hyperlipidemia Management — `hyperlipidemia_management_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hyperlipidemia / Dyslipidemia Management Visit | Patient & Risk Stratification | `patientId` | Patient | `typeahead` | Y |  |  |
| Hyperlipidemia / Dyslipidemia Management Visit | Patient & Risk Stratification | `visitDate` | Visit Date | `date` | Y |  |  |
| Hyperlipidemia / Dyslipidemia Management Visit | Patient & Risk Stratification | `provider` | Provider | `typeahead` | Y |  |  |
| Hyperlipidemia / Dyslipidemia Management Visit | Patient & Risk Stratification | `riskCategory` | ASCVD Risk Category (ACC/AHA 2019) | `select` | Y |  |  |
| Hyperlipidemia / Dyslipidemia Management Visit | Patient & Risk Stratification | `ascvdRisk` | 10-Year ASCVD Risk Estimate (Pooled Cohort Equation, %) | `number` |  |  |  |
| Hyperlipidemia / Dyslipidemia Management Visit | Patient & Risk Stratification | `cac` | Coronary Artery Calcium (CAC) Score (if obtained) | `text` |  |  |  |
| Hyperlipidemia / Dyslipidemia Management Visit | Lipid Panel & Labs | `lipidPanel` | Current Fasting Lipid Panel | `textarea` | Y |  |  |
| Hyperlipidemia / Dyslipidemia Management Visit | Lipid Panel & Labs | `priorLipids` | Lipid Trend on Current Therapy | `textarea` |  |  |  |
| Hyperlipidemia / Dyslipidemia Management Visit | Treatment Optimization Plan | `statinIntolerance` | Statin Tolerance Assessment | `textarea` | Y |  |  |
| Hyperlipidemia / Dyslipidemia Management Visit | Treatment Optimization Plan | `plan` | Assessment & Plan | `textarea` | Y |  |  |

### Hypertension Management — `hypertension_management_cf`

Screen: 1 page(s) · 3 section(s) · 11 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hypertension Management Visit | Patient & BP Assessment | `patientId` | Patient | `typeahead` | Y |  |  |
| Hypertension Management Visit | Patient & BP Assessment | `visitDate` | Visit Date | `date` | Y |  |  |
| Hypertension Management Visit | Patient & BP Assessment | `provider` | Provider | `typeahead` | Y |  |  |
| Hypertension Management Visit | Patient & BP Assessment | `bpRight` | BP Right Arm (mmHg) | `text` | Y |  |  |
| Hypertension Management Visit | Patient & BP Assessment | `bpLeft` | BP Left Arm (mmHg) | `text` |  |  |  |
| Hypertension Management Visit | Patient & BP Assessment | `bpStanding` | BP Standing at 1 min (orthostatic) | `text` |  |  |  |
| Hypertension Management Visit | Patient & BP Assessment | `heartRate` | Heart Rate (bpm) | `number` |  |  |  |
| Hypertension Management Visit | Patient & BP Assessment | `htnClassification` | BP Classification (JNC 8 / ACC/AHA 2017) | `select` | Y |  |  |
| Hypertension Management Visit | Target Organ Assessment | `secondaryCauses` | Secondary Hypertension Screening | `textarea` | Y |  |  |
| Hypertension Management Visit | Target Organ Assessment | `endOrganDamage` | End-Organ Damage Assessment | `textarea` | Y |  |  |
| Hypertension Management Visit | Treatment Plan | `plan` | Assessment & Antihypertensive Plan | `textarea` | Y |  |  |

## GYN Oncology

### Endometrial Cancer Follow-Up — `endometrial_cancer_followup_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Endometrial Cancer Surveillance Visit | Patient & Cancer History | `patientId` | Patient | `typeahead` | Y |  |  |
| Endometrial Cancer Surveillance Visit | Patient & Cancer History | `visitDate` | Visit Date | `date` | Y |  |  |
| Endometrial Cancer Surveillance Visit | Patient & Cancer History | `provider` | GYN Oncologist | `typeahead` | Y |  |  |
| Endometrial Cancer Surveillance Visit | Patient & Cancer History | `histology` | Endometrial Cancer Histology | `select` | Y |  |  |
| Endometrial Cancer Surveillance Visit | Patient & Cancer History | `figo` | FIGO Stage at Diagnosis | `select` | Y |  |  |
| Endometrial Cancer Surveillance Visit | Surveillance Assessment | `recurrenceScreening` | Symptom Review & Physical Exam | `textarea` | Y |  |  |
| Endometrial Cancer Surveillance Visit | Surveillance Assessment | `labs` | Tumor Markers & Labs | `textarea` | Y |  |  |
| Endometrial Cancer Surveillance Visit | Late Effects & Surveillance Plan | `lateEffects` | Treatment Late Effects Management | `textarea` | Y |  |  |
| Endometrial Cancer Surveillance Visit | Late Effects & Surveillance Plan | `plan` | Assessment & Surveillance Plan | `textarea` | Y |  |  |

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
