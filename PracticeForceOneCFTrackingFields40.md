# CF Tracking — Field-Level Detail (part 40 of 41)

Companion to [PracticeForceOneCFTracking](PracticeForceOneCFTracking). Domains in this part: **Occupational Health**, **Patient**, **Pediatric Hematology**, **Pediatric Oncology**, **Pediatrics / Developmental**, **Pharmacy**, **Providers**, **Rehabilitation**, **Remote Patient Monitoring**, **Reports**, **Reproductive Endocrinology**, **Research**, **Settings**, **Spine Surgery**, **Surgery/Emergency**, **User Settings**, **AI**, **Administrative**, **Analytics**, **Bariatric Surgery**, **Clinical Pharmacology**, **Clinical Pharmacology / Toxicology**, **Communications**, **Dashboard**, **Diagnostics**, **ENT / Allergy**, **ENT / Audiology**, **ENT / Head and Neck**, **General**, **General Surgery**, **Home**, **Integrative Medicine**, **Nuclear Medicine**, **OB/GYN / Internal Medicine**, **OB/GYN / Oncology**, **OB/GYN / Reproductive Medicine**, **OB/Psychiatry**, **Obstetric**, **Otolaryngology**, **Outreach**, **PM&R**, **Patient Engagement**, **Pediatric Emergency**, **Pediatric Pulmonology**, **Pediatric Surgery**, **Perioperative Medicine**.

Every field of every published CF definition in these domains, exactly as the runtime renders it (read live from `/api/form-configurations`). `bind` is the write target when the definition overrides the field id.

## Occupational Health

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

## General

### Notifications — `notifications_cf`

Screen: 3 page(s) · 4 section(s) · 31 field(s) · UI LIVE · DB BUILT · tables `NOTIFICATION_DELIVERIES`, `USERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| My Notifications | Notification | `notifId` | ID | `text` |  |  |  |
| My Notifications | Notification | `notifSeverity` | Severity | `select` |  |  |  |
| My Notifications | Notification | `notifTitle` | Title | `text` |  |  |  |
| My Notifications | Notification | `notifBody` | Body | `textarea` |  |  |  |
| My Notifications | Notification | `notifActionUrl` | Action URL | `text` |  |  |  |
| My Notifications | Notification | `notifDeliveryStatus` | Delivery Status | `text` |  |  |  |
| My Notifications | Notification | `notifRead` | Read | `checkbox` |  |  |  |
| My Notifications | Notification | `notifReadAt` | Read At | `text` |  |  |  |
| My Notifications | Notification | `notifCreatedAt` | Created At | `text` |  |  |  |
| My Notifications | Notification | `notifChannel` | Channel | `text` |  |  |  |
| My Notifications | Notification | `notifEventType` | Event Type | `text` |  |  |  |
| Notification Preferences | Email Alerts | `notifPrefEmailEnabled` | Email Enabled | `checkbox` |  |  |  |
| Notification Preferences | Email Alerts | `notifPrefDenialAlerts` | Denial Alerts | `checkbox` |  |  |  |
| Notification Preferences | Email Alerts | `notifPrefPaymentReceived` | Payment Received | `checkbox` |  |  |  |
| Notification Preferences | Email Alerts | `notifPrefTimelyFilingWarnings` | Timely Filing Warnings | `checkbox` |  |  |  |
| Notification Preferences | Email Alerts | `notifPrefAppealUpdates` | Appeal Updates | `checkbox` |  |  |  |
| Notification Preferences | Email Alerts | `notifPrefClaimStatusChanges` | Claim Status Changes | `checkbox` |  |  |  |
| Notification Preferences | Email Alerts | `notifPrefDailyDigest` | Daily Digest | `checkbox` |  |  |  |
| Notification Preferences | Email Alerts | `notifPrefWeeklySummary` | Weekly Summary | `checkbox` |  |  |  |
| Notification Preferences | Digest Settings | `notifPrefDigestCadence` | Digest Cadence | `select` |  |  |  |
| Notification Preferences | Digest Settings | `notifPrefDigestChannel` | Digest Channel | `select` |  |  |  |
| Notification Preferences | Digest Settings | `notifPrefQuietHoursStart` | Quiet Hours Start (HH:MM) | `text` |  |  |  |
| Notification Preferences | Digest Settings | `notifPrefQuietHoursEnd` | Quiet Hours End (HH:MM) | `text` |  |  |  |
| Notification Preferences | Digest Settings | `notifPrefDenialAmountThreshold` | Denial Amount Threshold | `number` |  |  |  |
| Notification Preferences | Digest Settings | `notifPrefTimelyFilingWarningDays` | Timely Filing Warning Days | `number` |  |  |  |
| Digest Preview | Unread Summary | `notifDigestUnreadCount` | Unread | `number` |  |  |  |
| Digest Preview | Unread Summary | `notifDigestUrgentCount` | Urgent | `number` |  |  |  |
| Digest Preview | Unread Summary | `notifDigestWarningCount` | Warning | `number` |  |  |  |
| Digest Preview | Unread Summary | `notifDigestEscalationCount` | Escalation | `number` |  |  |  |
| Digest Preview | Unread Summary | `notifDigestStaleCount` | Stale | `number` |  |  |  |
| Digest Preview | Unread Summary | `notifDigestMessage` | Message | `text` |  |  |  |

## General Surgery

### Appendicitis — Adult — `general_surgery_appendicitis_adult_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Acute Appendicitis — Diagnosis and Management | Alvarado Score and CT Findings | `alvarado_score` | Alvarado Score (MANTRELS; M: migration pain RLQ +1; A: anorexia +1; N: nausea/vomiting +1; T: tenderness RLQ +2; R: rebound tenderness +1; E: elevated temp +1; L: leukocytosis +2; S: shift left WBC +1; total 0-10; <=3: low risk (CT not needed; reassess); 4-6: intermediate (CT recommended or close observation); >=7: high risk (surgical consultation; OR CT); sensitivity 68% alone — not sufficient without imaging) | `number` |  |  |  |
| Acute Appendicitis — Diagnosis and Management | Alvarado Score and CT Findings | `ct_findings` | CT Findings Classification | `select` |  |  |  |
| Acute Appendicitis — Diagnosis and Management | Surgical and Antibiotic Treatment | `surgical_tx` | Laparoscopic Appendectomy (3-port laparoscopic (RLQ port + umbilical camera + suprapubic); LigaSure or stapler for mesoappendix and base; endobag removal; endoloop for simple or linear stapler; specimen pathology always; if cecum uninvolved: laparoscopic safe; conversion to open: 3-5% (Masaoka? adhesions, perforation); preoperative: cefazolin 2g IV (3g if >120 kg); anaerobe coverage if complicated: piperacillin-tazobactam or cefoxitin + metronidazole; early laparoscopy (same-day) vs. delayed (morning) safe if <=12h from diagnosis for simple appendicitis) | `text` |  |  |  |
| Acute Appendicitis — Diagnosis and Management | Surgical and Antibiotic Treatment | `antibiotics_tx` | Antibiotic Protocol | `select` |  |  |  |

## Home

### Dashboard — `DASHBOARD`

Screen: 1 page(s) · 1 section(s) · 10 field(s) · UI LIVE · DB BUILT · tables `CLAIMS`, `DENIALS`, `PAYMENTS`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Dashboard Summary | Dashboard KPIs (SANCTIONED RAW SQL aggregates; ECW-BI-20) | `dshTotalClaims` | Total Claims (read-only) | `text` |  |  |  |
| Dashboard Summary | Dashboard KPIs (SANCTIONED RAW SQL aggregates; ECW-BI-20) | `dshTotalCharges` | Total Charges ($; read-only) | `text` |  |  |  |
| Dashboard Summary | Dashboard KPIs (SANCTIONED RAW SQL aggregates; ECW-BI-20) | `dshTotalBalance` | Total Balance ($; read-only) | `text` |  |  |  |
| Dashboard Summary | Dashboard KPIs (SANCTIONED RAW SQL aggregates; ECW-BI-20) | `dshTotalPaid` | Total Paid ($; read-only) | `text` |  |  |  |
| Dashboard Summary | Dashboard KPIs (SANCTIONED RAW SQL aggregates; ECW-BI-20) | `dshDraftCount` | Draft Claims (read-only) | `text` |  |  |  |
| Dashboard Summary | Dashboard KPIs (SANCTIONED RAW SQL aggregates; ECW-BI-20) | `dshSubmittedCount` | Submitted Claims (read-only) | `text` |  |  |  |
| Dashboard Summary | Dashboard KPIs (SANCTIONED RAW SQL aggregates; ECW-BI-20) | `dshPaidCount` | Paid Claims (read-only) | `text` |  |  |  |
| Dashboard Summary | Dashboard KPIs (SANCTIONED RAW SQL aggregates; ECW-BI-20) | `dshDeniedCount` | Denied Claims (read-only) | `text` |  |  |  |
| Dashboard Summary | Dashboard KPIs (SANCTIONED RAW SQL aggregates; ECW-BI-20) | `dshOpenDenials` | Open Denials (read-only) | `text` |  |  |  |
| Dashboard Summary | Dashboard KPIs (SANCTIONED RAW SQL aggregates; ECW-BI-20) | `dshDeniedAmount` | Denied Amount ($; read-only) | `text` |  |  |  |

## Integrative Medicine

### Acupuncture Intake — `integrative_acupuncture_intake_cf`

Screen: 1 page(s) · 3 section(s) · 22 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Acupuncture Initial Assessment | Chief Complaint and Medical History | `acu_chief_complaint` | Chief Complaint (patient words) | `textarea` |  |  |  |
| Acupuncture Initial Assessment | Chief Complaint and Medical History | `acu_pain_location` | Location of Pain or Dysfunction | `text` |  |  |  |
| Acupuncture Initial Assessment | Chief Complaint and Medical History | `acu_duration` | Duration of Symptoms | `text` |  |  |  |
| Acupuncture Initial Assessment | Chief Complaint and Medical History | `acu_conventional_tx` | Prior Conventional Treatments for This Condition | `select` |  |  |  |
| Acupuncture Initial Assessment | Chief Complaint and Medical History | `acu_medications` | Current Medications (relevant to acupuncture — anticoagulants, immunosuppressants, herbal supplements) | `textarea` |  |  |  |
| Acupuncture Initial Assessment | Chief Complaint and Medical History | `acu_contraindications` | Acupuncture Contraindications Screened | `select` |  |  |  |
| Acupuncture Initial Assessment | Traditional Chinese Medicine Assessment | `acu_tongue` | Tongue Body Color | `select` |  |  |  |
| Acupuncture Initial Assessment | Traditional Chinese Medicine Assessment | `acu_tongue_coat` | Tongue Coat | `select` |  |  |  |
| Acupuncture Initial Assessment | Traditional Chinese Medicine Assessment | `acu_pulse_quality` | Overall Pulse Quality | `select` |  |  |  |
| Acupuncture Initial Assessment | Traditional Chinese Medicine Assessment | `acu_temperature_preference` | Temperature Preference | `select` |  |  |  |
| Acupuncture Initial Assessment | Traditional Chinese Medicine Assessment | `acu_sleep_quality` | Sleep Quality (TCM Relevance) | `select` |  |  |  |
| Acupuncture Initial Assessment | Traditional Chinese Medicine Assessment | `acu_digestion` | Digestive Function | `select` |  |  |  |
| Acupuncture Initial Assessment | Traditional Chinese Medicine Assessment | `acu_emotional_state` | Predominant Emotional State | `select` |  |  |  |
| Acupuncture Initial Assessment | TCM Diagnosis and Treatment Plan | `acu_tcm_pattern` | Primary TCM Pattern Diagnosis | `select` |  |  |  |
| Acupuncture Initial Assessment | TCM Diagnosis and Treatment Plan | `acu_primary_points` | Primary Acupuncture Points Selected (e.g., LR3, ST36, SP6, GB34, KD3) | `textarea` |  |  |  |
| Acupuncture Initial Assessment | TCM Diagnosis and Treatment Plan | `acu_technique` | Needling Technique | `select` |  |  |  |
| Acupuncture Initial Assessment | TCM Diagnosis and Treatment Plan | `acu_retention_time` | Needle Retention Time | `select` |  |  |  |
| Acupuncture Initial Assessment | TCM Diagnosis and Treatment Plan | `acu_treatment_frequency` | Treatment Frequency Plan | `select` |  |  |  |
| Acupuncture Initial Assessment | TCM Diagnosis and Treatment Plan | `acu_planned_sessions` | Planned Number of Sessions in Initial Course | `number` |  |  |  |
| Acupuncture Initial Assessment | TCM Diagnosis and Treatment Plan | `acu_western_dx` | Western (ICD-10) Diagnosis for Billing | `text` |  |  |  |
| Acupuncture Initial Assessment | TCM Diagnosis and Treatment Plan | `acu_patient_response` | Patient Response During and After First Treatment (deqi sensation, relaxation, symptoms) | `textarea` |  |  |  |
| Acupuncture Initial Assessment | TCM Diagnosis and Treatment Plan | `acu_notes` | Treatment Notes and Integrative Care Coordination | `textarea` |  |  |  |

## Nuclear Medicine

### Cardiac MPI / Nuclear Stress — `nuclear_medicine_cardiac_imaging_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Cardiac Nuclear Imaging — MPI, PET, and Viability | MPI SPECT and Stress Protocol | `stress_protocol` | Exercise vs. Pharmacologic Stress Protocol | `select` |  |  |  |
| Cardiac Nuclear Imaging — MPI, PET, and Viability | MPI SPECT and Stress Protocol | `interpretation` | MPI Interpretation and Report (ECTENSION: low-risk: normal MPI + normal LVEF; MODERATE: perfusion defect 1 territory (<10% LV area); HIGH RISK: 2+ territory perfusion defects or large (>10% LV area); summed stress score (SSS): 0-3 normal; 4-8 mildly abnormal; >=9 moderately-severely abnormal; LVEF post-stress (gated SPECT/PET): normal >55%; reduced = cardiomyopathy or extensive ischemia; TRANSIENT ISCHEMIC DILATION (TID): LV appears larger on stress than rest = severe ischemia (diffuse subendocardial ischemia); lung uptake (Tl-201): elevated = elevated PCWP; HIBERNATING MYOCARDIUM: perfusion defect at rest that persists; glucose metabolism (FDG PET): viable (mismatched) vs. scar (matched)) | `text` |  |  |  |
| Cardiac Nuclear Imaging — MPI, PET, and Viability | Cardiac PET and Viability Assessment | `cardiac_pet` | Cardiac PET Imaging | `select` |  |  |  |

## OB/GYN / Internal Medicine

### Menopause Management — `menopause_management_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Menopause Management Visit | Patient & Menopause Status | `patientId` | Patient | `typeahead` | Y |  |  |
| Menopause Management Visit | Patient & Menopause Status | `visitDate` | Visit Date | `date` | Y |  |  |
| Menopause Management Visit | Patient & Menopause Status | `provider` | Provider / GYN / Internist | `typeahead` | Y |  |  |
| Menopause Management Visit | Patient & Menopause Status | `menopauseStatus` | Menopause Status | `select` | Y |  |  |
| Menopause Management Visit | Patient & Menopause Status | `lmp` | Last Menstrual Period (LMP) or Surgical Menopause Date | `date` |  |  |  |
| Menopause Management Visit | Patient & Menopause Status | `mssq` | Menopause Symptom Score (MRS total 0-44) | `number` |  |  |  |
| Menopause Management Visit | Symptom Assessment | `vasomotor` | Vasomotor Symptoms (Hot Flashes) | `textarea` | Y |  |  |
| Menopause Management Visit | Symptom Assessment | `genitourinarySymptoms` | GSM (Genitourinary Syndrome of Menopause) | `textarea` | Y |  |  |
| Menopause Management Visit | Symptom Assessment | `otherSymptoms` | Other Menopause Symptoms | `textarea` | Y |  |  |
| Menopause Management Visit | HRT & Treatment Plan | `hrtDiscussion` | HRT Risk-Benefit Discussion & Plan | `textarea` | Y |  |  |

## OB/GYN / Oncology

### Cervical Cancer Screening — `cervical_cancer_screening_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Cervical Cancer Screening / Colposcopy Visit | Patient & Screening History | `patientId` | Patient | `typeahead` | Y |  |  |
| Cervical Cancer Screening / Colposcopy Visit | Patient & Screening History | `visitDate` | Visit Date | `date` | Y |  |  |
| Cervical Cancer Screening / Colposcopy Visit | Patient & Screening History | `provider` | GYN / Colposcopist | `typeahead` | Y |  |  |
| Cervical Cancer Screening / Colposcopy Visit | Patient & Screening History | `visitType` | Visit Type | `select` | Y |  |  |
| Cervical Cancer Screening / Colposcopy Visit | Patient & Screening History | `papResult` | Most Recent Pap Result (Bethesda) | `select` | Y |  |  |
| Cervical Cancer Screening / Colposcopy Visit | Patient & Screening History | `hpvResult` | HPV Co-Test Result | `select` | Y |  |  |
| Cervical Cancer Screening / Colposcopy Visit | Colposcopy Findings | `colposcopy` | Colposcopy Examination Findings | `textarea` | Y |  |  |
| Cervical Cancer Screening / Colposcopy Visit | Colposcopy Findings | `biopsyResult` | Biopsy / Pathology Results | `textarea` | Y |  |  |
| Cervical Cancer Screening / Colposcopy Visit | Treatment & Surveillance Plan | `leepPlan` | LEEP / Treatment Plan | `textarea` | Y |  |  |
| Cervical Cancer Screening / Colposcopy Visit | Treatment & Surveillance Plan | `hpvVaccination` | HPV Vaccination Status & Counsel | `textarea` | Y |  |  |

## OB/GYN / Reproductive Medicine

### Infertility Evaluation — `infertility_evaluation_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Infertility Evaluation Visit | Patient & History | `patientId` | Patient (Female Partner) | `typeahead` | Y |  |  |
| Infertility Evaluation Visit | Patient & History | `visitDate` | Visit Date | `date` | Y |  |  |
| Infertility Evaluation Visit | Patient & History | `provider` | Reproductive Endocrinologist / OB-GYN | `typeahead` | Y |  |  |
| Infertility Evaluation Visit | Patient & History | `infertilityDuration` | Duration of Unprotected Intercourse Without Conception | `text` |  |  |  |
| Infertility Evaluation Visit | Patient & History | `femaleAge` | Female Partner Age | `number` | Y |  |  |
| Infertility Evaluation Visit | Patient & History | `infertilityType` | Infertility Type | `select` | Y |  |  |
| Infertility Evaluation Visit | Diagnostic Workup | `femaleWorkup` | Female Partner Evaluation | `textarea` | Y |  |  |
| Infertility Evaluation Visit | Diagnostic Workup | `maleWorkup` | Male Partner Semen Analysis | `textarea` | Y |  |  |
| Infertility Evaluation Visit | Treatment Plan | `plan` | Assessment & Infertility Treatment Plan | `textarea` | Y |  |  |

## OB/Psychiatry

### Postpartum Depression — `psychiatry_postpartum_depression_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Postpartum Depression and Perinatal Mental Health | Screening, Diagnosis, and Treatment | `ppd_f1` | Postpartum Depression Evaluation: PERINATAL MENTAL HEALTH SPECTRUM: BABY BLUES (50-80 pct Mothers; Days 2-5 Post-Partum; Tearfulness Mood Lability Anxiety; Self-Limited Resolves Under 2W; REASSURE SUPPORT; Do Not Diagnose Depression); POSTPARTUM DEPRESSION PPD (10-15 pct Mothers; ONSET Within 4W DSM-5; Practically Recognized Up To 12M Postpartum; Full MDD Criteria; Persistent Sadness Anhedonia; Guilt Poor Bonding; Sleep Appetite Changes; RISK FACTORS: Prior PPD OR Depression 50 pct Recurrence; Bipolar History; Anxiety History; Stressful Life Events; Poor Social Support; Unintended Pregnancy; Partner Violence; Thyroid Disease Postpartum Thyroiditis; Infant NICU Poor Health; Premature Difficult Delivery); POSTPARTUM PSYCHOSIS (Rare 1-2/1000; EMERGENCY; Onset Rapid 1-2W Post-Partum; Confusion Hallucinations Delusions Manic; INFANTICIDE RISK; HOSPITALIZE; Lithium Mood Stabilizer; ANTIPSYCHOTICS; ELECTROCONVULSIVE THERAPY ECT Severe; RISK FACTOR Bipolar I VERY HIGH 30-50 pct Post-Partum Psychosis Risk WITHOUT Prophylaxis; PERINATAL ANXIETY (15-20 pct; Generalized Anxiety OCD Panic; May Co-Occur PPD; Postpartum OCD Intrusive Thoughts Harm Infant Ego-Dystonic; DISTINGUISH From Psychosis Intent Ego-Syntonic; SCREENING: EDINBURGH POSTNATAL DEPRESSION SCALE EPDS (10-Item Self-Report; Score Over 13 Probable PPD; Item 10 Suicide Screen; SCREEN All Women 1M And 3M Postpartum AAP ACOG Universal; ALSO Screen During Pregnancy 28W; PHQ-9 Alternative Standard Offices; ACOG USPSTF Screen All Perinatal) | `text` |  |  |  |
| Postpartum Depression and Perinatal Mental Health | Screening, Diagnosis, and Treatment | `ppd_f2` | Pharmacotherapy, Breastfeeding Safety, and Bipolar Postpartum | `select` |  |  |  |

## Obstetric

### Lactation Support — `lactation_support_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Lactation Support / IBCLC Consultation | Patient & Infant | `patientId` | Patient (Mother) | `typeahead` | Y |  |  |
| Lactation Support / IBCLC Consultation | Patient & Infant | `visitDate` | Visit Date | `date` | Y |  |  |
| Lactation Support / IBCLC Consultation | Patient & Infant | `consultant` | IBCLC / Provider | `typeahead` | Y |  |  |
| Lactation Support / IBCLC Consultation | Patient & Infant | `infantDob` | Infant Date of Birth | `date` | Y |  |  |
| Lactation Support / IBCLC Consultation | Patient & Infant | `deliveryType` | Delivery Type | `select` | Y |  |  |
| Lactation Support / IBCLC Consultation | Patient & Infant | `infantWeight` | Current Infant Weight (oz or g) | `text` |  |  |  |
| Lactation Support / IBCLC Consultation | Patient & Infant | `infantAge` | Infant Age (days / weeks) | `text` |  |  |  |
| Lactation Support / IBCLC Consultation | Breastfeeding Assessment | `latchAssessment` | Latch Assessment (LATCH Score 0-10) | `select` | Y |  |  |
| Lactation Support / IBCLC Consultation | Breastfeeding Assessment | `nippleCondition` | Nipple Condition | `select` | Y |  |  |
| Lactation Support / IBCLC Consultation | Breastfeeding Assessment | `milkSupply` | Milk Supply Assessment | `select` | Y |  |  |
| Lactation Support / IBCLC Consultation | Breastfeeding Assessment | `feedingPlan` | Feeding Concerns / Issues | `textarea` | Y |  |  |
| Lactation Support / IBCLC Consultation | Plan | `lacPlan` | Lactation Plan | `textarea` | Y |  |  |
| Lactation Support / IBCLC Consultation | Plan | `followUp` | Follow-up Date | `date` | Y |  |  |
| Lactation Support / IBCLC Consultation | Plan | `referrals` | Referrals | `textarea` |  |  |  |

## Otolaryngology

### Head and Neck Cancer (HPV/Larynx) — `otolaryngology_head_neck_cancer_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Head and Neck Cancer — HPV-OPC, Larynx Preservation, Immunotherapy | HPV-Oropharyngeal Cancer and Staging | `hpv_diagnosis` | HPV-Positive Oropharyngeal Cancer (OROPHARYNGEAL SQUAMOUS CELL CARCINOMA (OPSCC): TONSIL, BASE OF TONGUE: most common HPV-related sites; HPV PREVALENCE: 70-75% of OPSCC (rising epidemic; linked to oral-sexual behavior); HPV TESTING: p16 IHC (surrogate marker; high sensitivity for HPV+); confirm with HPV DNA ISH or PCR if p16+; PROGNOSIS: HPV+ OPSCC: dramatically better outcomes than HPV-negative; 3-year OS 85-90% vs. 60-70% HPV-; AJCC 8th EDITION: SEPARATE staging for p16+ and p16- OPSCC; HPV+ CLINICAL: younger patients (50s-60s); non-smokers predominate; CYSTIC NECK MASS (level 2 or 3): often first presentation of small primary; TRANSORAL ROBOTIC SURGERY (TORS): allows resection of base of tongue/tonsil; facilitates REDUCED DOSE RADIATION protocols; DE-ESCALATION TRIALS: ECOG 3311 (TORS + reduced dose RT 50 Gy): favorable results for HPV+ low-risk; NRG-HN002 (reduced dose CRT for HPV+): ongoing; NRG-HN005: chemo omission trials; CAUTION: standard of care remains concurrent chemoradiation (CRT) for locally advanced HPV+ OPSCC (awaiting level 1 de-escalation data); SMOKING MODIFIER: HPV+ OPSCC smokers have worse prognosis (more like HPV-negative) | `text` |  |  |  |
| Head and Neck Cancer — HPV-OPC, Larynx Preservation, Immunotherapy | HPV-Oropharyngeal Cancer and Staging | `staging` | AJCC 8th Edition and Workup | `select` |  |  |  |
| Head and Neck Cancer — HPV-OPC, Larynx Preservation, Immunotherapy | Treatment, Immunotherapy, and Swallowing | `treatment_hn` | Concurrent Chemoradiation and Larynx Preservation (STANDARD OF CARE: CONCURRENT CHEMORADIATION (CRT): concurrent cisplatin (100 mg/m2 Q3W x3 cycles) + IMRT (intensity-modulated radiation therapy; 70 Gy/35 fractions or 66 Gy in HPV+ favorable); IMRT: spares parotids, spinal cord, mandible; reduces xerostomia (dry mouth); AMIFOSTINE: reduces xerostomia (radioprotectant); LARYNX PRESERVATION (LARYNGEAL CANCER): VA Larynx Trial (1991): sequential chemotherapy + radiation vs. surgery + radiation: 64% larynx preservation; no survival difference; RTOG 91-11: concurrent CRT (cisplatin + radiation) superior to sequential for larynx preservation (75% vs. 64%); LARYNGEAL SURGERY vs. CRT: T1-T2 glottic: radiation alone (same survival; larynx preservation); T3-T4: CRT (PREFERRED) or total laryngectomy; T4b (massive invasion): total laryngectomy preferred (outcomes poor with CRT); CETUXIMAB: EGFR antibody; BONNER TRIAL: cetuximab + RT vs. RT alone for locally advanced HNSCC: OS benefit; LESS TOXIC than cisplatin; NOT equivalent to cisplatin for high-risk; use when cisplatin intolerant; CARBOPLATIN: weekly schedule; alternative to cisplatin (less nephrotoxicity, less ototoxicity) | `text` |  |  |  |
| Head and Neck Cancer — HPV-OPC, Larynx Preservation, Immunotherapy | Treatment, Immunotherapy, and Swallowing | `immunotherapy_swall` | Pembrolizumab and Swallowing Rehabilitation | `select` |  |  |  |

## Outreach

### Messaging Campaigns — `messaging_campaigns_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB BUILT · tables `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Campaign | Campaign | `name` | Campaign Name | `text` | Y |  |  |
| Campaign | Campaign | `campaignType` | Type | `select` |  |  |  |
| Campaign | Campaign | `channel` | Channel | `select` | Y |  |  |
| Campaign | Campaign | `scheduledAt` | Schedule For | `text` |  |  |  |
| Campaign | Message Template | `messageTemplate` | Message Content | `textarea` | Y |  |  |
| Campaign | Delivery Stats | `totalRecipients` | Total Recipients | `number` |  |  |  |
| Campaign | Delivery Stats | `sentCount` | Sent | `number` |  |  |  |
| Campaign | Delivery Stats | `failedCount` | Failed | `number` |  |  |  |
| Campaign | Delivery Stats | `launchedAt` | Launched At | `text` |  |  |  |

## PM&R

### SCI Rehabilitation — `physical_medicine_rehabilitation_spinal_cord_injury_cf`

Screen: 1 page(s) · 2 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Spinal Cord Injury — Acute Rehabilitation Assessment | ASIA Classification and NLI | `asia_grade` | ASIA Impairment Scale (AIS) | `select` |  |  |  |
| Spinal Cord Injury — Acute Rehabilitation Assessment | ASIA Classification and NLI | `nli` | Neurological Level of Injury (NLI — most caudal level with normal motor AND sensory bilaterally; ISNCSCI exam standardized; C4 diaphragm (C3-5), C5 elbow flexors, C6 wrist extensors, C7 elbow extensors, C8 finger flexors, T1 small hand, L2 hip flexors, L3 knee extensors, L4 ankle dorsiflex, L5 toe extensors, S1 ankle plantarflex; Zone of Partial Preservation in Complete SCI) | `text` |  |  |  |
| Spinal Cord Injury — Acute Rehabilitation Assessment | SCI Complications Management | `autonomic_dysreflexia` | Autonomic Dysreflexia (AD) Protocol (T6 and above at risk; SBP rise >20-30 mmHg; pounding headache, diaphoresis above level, bradycardia, flushing; EMERGENCY: sit patient up, loosen clothing, identify trigger (bladder distension most common — foley kinked; bowel impaction); nitropaste 2% 1-2 inches; nifedipine bite-crush 10 mg; if persistent or severe MAP >150 → ICU; educate patient + family) | `text` |  |  |  |
| Spinal Cord Injury — Acute Rehabilitation Assessment | SCI Complications Management | `pressure_injury` | Pressure Injury Prevention Protocol | `select` |  |  |  |
| Spinal Cord Injury — Acute Rehabilitation Assessment | SCI Complications Management | `dvt_prophylaxis` | VTE Prophylaxis (SCI highest DVT risk; LMWH enoxaparin 40 mg daily (or weight-based 0.5 mg/kg daily) for minimum 8 weeks; IVC filter if LMWH contraindicated; mechanical compression bilateral; SCD starting day 1; avoid UFH for routine prophylaxis in acute SCI; delay LMWH if epidural hematoma risk or active hemorrhage; ACCP Guidelines) | `text` |  |  |  |

## Patient Engagement

### Remote Monitoring — `remote_monitoring_cf`

Screen: 1 page(s) · 3 section(s) · 22 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLAIMS`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Remote Patient Monitoring (RPM) | RPM Enrollment | `patientId` | Patient | `typeahead` | Y |  |  |
| Remote Patient Monitoring (RPM) | RPM Enrollment | `enrollmentDate` | Enrollment Date | `date` | Y |  |  |
| Remote Patient Monitoring (RPM) | RPM Enrollment | `monitoringType` | Monitoring Device Type | `select` | Y |  |  |
| Remote Patient Monitoring (RPM) | RPM Enrollment | `indication` | Qualifying Condition (ICD-10) | `typeahead` | Y |  |  |
| Remote Patient Monitoring (RPM) | RPM Enrollment | `cptCode` | Billing Code | `text` |  |  |  |
| Remote Patient Monitoring (RPM) | RPM Enrollment | `deviceVendor` | Device Vendor / Platform | `text` |  |  |  |
| Remote Patient Monitoring (RPM) | RPM Enrollment | `consentObtained` | Patient consent for RPM obtained | `checkbox` | Y |  |  |
| Remote Patient Monitoring (RPM) | Alert Thresholds | `bpHighSystolic` | BP High Threshold - Systolic | `number` |  |  |  |
| Remote Patient Monitoring (RPM) | Alert Thresholds | `bpLowSystolic` | BP Low Threshold - Systolic | `number` |  |  |  |
| Remote Patient Monitoring (RPM) | Alert Thresholds | `glucoseHigh` | Glucose High Threshold (mg/dL) | `number` |  |  |  |
| Remote Patient Monitoring (RPM) | Alert Thresholds | `glucoseLow` | Glucose Low Threshold (mg/dL) | `number` |  |  |  |
| Remote Patient Monitoring (RPM) | Alert Thresholds | `weightChangeThreshold` | Weight Change Alert (lbs/day) | `number` |  |  |  |
| Remote Patient Monitoring (RPM) | Alert Thresholds | `o2LowThreshold` | O2 Sat Low Threshold (%) | `number` |  |  |  |
| Remote Patient Monitoring (RPM) | Alert Thresholds | `thresholdNotes` | Custom Threshold Notes | `textarea` |  |  |  |
| Remote Patient Monitoring (RPM) | Monthly Review | `reviewDate` | Review Date | `date` |  |  |  |
| Remote Patient Monitoring (RPM) | Monthly Review | `daysTransmitted` | Days Data Transmitted (this month) | `number` |  |  |  |
| Remote Patient Monitoring (RPM) | Monthly Review | `alertsGenerated` | Alerts Generated | `number` |  |  |  |
| Remote Patient Monitoring (RPM) | Monthly Review | `alertsActedOn` | Alerts Actioned | `number` |  |  |  |
| Remote Patient Monitoring (RPM) | Monthly Review | `avgBpReading` | Average BP Reading | `text` |  |  |  |
| Remote Patient Monitoring (RPM) | Monthly Review | `avgGlucose` | Average Glucose (mg/dL) | `number` |  |  |  |
| Remote Patient Monitoring (RPM) | Monthly Review | `reviewNotes` | Review Notes | `textarea` |  |  |  |
| Remote Patient Monitoring (RPM) | Monthly Review | `contactMinutes` | Clinical Staff Contact Time (minutes) | `number` |  |  |  |

## Pediatric Emergency

### Pediatric DKA Protocol — `pediatric_emergency_dka_pediatric_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric DKA — Fluid, Insulin, and Cerebral Edema | DKA Severity Classification | `severity` | Pediatric DKA Severity (ISPAD 2022) | `select` |  |  |  |
| Pediatric DKA — Fluid, Insulin, and Cerebral Edema | DKA Severity Classification | `insulin_protocol` | Insulin Protocol (ISPAD 2022) (insulin NOT started until after IV fluids for 1h (allow volume resuscitation first); start insulin infusion 0.05-0.1 units/kg/hr; lower doses (0.05 u/kg/hr) for young children, severe cerebral edema risk; glucose target: fall 50-100 mg/dL/hour; add D5-D10 to IV fluids when glucose 250-300 (two-bag system recommended — allows flexibility); NEVER stop insulin until ketones cleared (ketoacidosis correction = priority over glucose normalization); anion gap: must close; serum ketones: BHOB <1 mmol/L = DKA resolved; then transition to SC insulin) | `text` |  |  |  |
| Pediatric DKA — Fluid, Insulin, and Cerebral Edema | Cerebral Edema Recognition and Treatment | `cerebral_edema_dx` | Cerebral Edema Risk and Treatment | `select` |  |  |  |

## Pediatric Pulmonology

### Cystic Fibrosis (CFTR Modulators) — `pediatric_pulmonology_cystic_fibrosis_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Cystic Fibrosis — CFTR Modulators, Airway Clearance, and Exacerbations | CFTR Modulator Therapy | `modulators` | CFTR Modulator Selection (CFF 2024) | `select` |  |  |  |
| Cystic Fibrosis — CFTR Modulators, Airway Clearance, and Exacerbations | CFTR Modulator Therapy | `monitoring` | CF Monitoring and Comorbidity Management (lung function: spirometry Q3 months (ppFEV1, FVC, FEF25-75); sputum cultures: P. aeruginosa, MRSA, B. cepacia complex, MSSA, Aspergillus, Stenotrophomonas; annual: chest CT, OGTT (CFRD — CF-related diabetes: 20-50% adults; insulin required), DXA (bone disease), LFTs, vitamin ADEK levels; CFRD: basal-bolus insulin preferred; metformin not recommended; portal hypertension in CF liver disease; CF center multidisciplinary team: CF doctor + nurse + respiratory therapist + dietitian + social worker + psychologist; transition to adult care 16-21 years) | `text` |  |  |  |
| Cystic Fibrosis — CFTR Modulators, Airway Clearance, and Exacerbations | Airway Clearance and Exacerbation Management | `airway_clearance` | Airway Clearance Therapy (ACT: CFF recommends TWICE daily; modalities: HFCWO (high-frequency chest wall oscillation: The Vest), PEP (positive expiratory pressure: Flutter, Aerobika, TheraPEP), active cycle of breathing technique (ACBT), autogenic drainage; dornase alfa (Pulmozyme): inhaled DNase; reduces sputum viscosity; ppFEV1 +5.8% (PULMOZYME trial); QD or BID; 6 months+ age; hypertonic saline 7% (HTS) 4 mL BID: improves mucociliary clearance; TIGER trial (vs. mannitol); pretreat with bronchodilator (albuterol) before HTS; ivacaftor pre-treatment before ACT; exercise: complementary to ACT; aerobic 30 min/day; physiotherapy prescription) | `text` |  |  |  |
| Cystic Fibrosis — CFTR Modulators, Airway Clearance, and Exacerbations | Airway Clearance and Exacerbation Management | `exacerbation` | Pulmonary Exacerbation Management | `select` |  |  |  |

## Pediatric Surgery

### Pediatric Appendicitis — `pediatric_surgery_appendicitis_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Acute Appendicitis — Management Algorithm | Diagnosis and Scoring | `pas_score` | Pediatric Appendicitis Score (PAS; 0-10; ≤3 = low risk; 4-6 = intermediate; ≥7 = high; migration pain to RLQ, anorexia, nausea/vomiting, tenderness at McBurney, rebound/guarding, elevated temp, leukocytosis, PMN shift; Alvarado score (MANTRELS) also used; intermediate risk: ultrasound first (radiation-free); high risk: surgical consultation directly) | `number` |  |  |  |
| Pediatric Acute Appendicitis — Management Algorithm | Diagnosis and Scoring | `imaging` | Imaging Approach | `select` |  |  |  |
| Pediatric Acute Appendicitis — Management Algorithm | Surgical and Non-Surgical Management | `treatment_approach` | Treatment Approach | `select` |  |  |  |

## Perioperative Medicine

### Pre-op Cardiac Clearance — `perioperative_medicine_cardiac_clearance_cf`

Screen: 1 page(s) · 3 section(s) · 6 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pre-operative Cardiac Risk Assessment (AHA/ACC 2024) | Surgical Risk and Urgency | `surgery_risk` | Surgical Risk Category | `select` |  |  |  |
| Pre-operative Cardiac Risk Assessment (AHA/ACC 2024) | Surgical Risk and Urgency | `urgency` | Surgical Urgency | `select` |  |  |  |
| Pre-operative Cardiac Risk Assessment (AHA/ACC 2024) | RCRI Score | `rcri_score` | Revised Cardiac Risk Index (RCRI) Score (1 point each: high-risk surgery, ischemic heart disease, CHF, CVA/TIA, DM on insulin, creatinine >2 mg/dL; 0-1 = low risk <1%; ≥2 = consider further testing) | `number` |  |  |  |
| Pre-operative Cardiac Risk Assessment (AHA/ACC 2024) | RCRI Score | `mets` | Functional Capacity (METs) | `select` |  |  |  |
| Pre-operative Cardiac Risk Assessment (AHA/ACC 2024) | Perioperative Medication Management | `beta_blocker` | Beta-blocker Perioperative Plan | `select` |  |  |  |
| Pre-operative Cardiac Risk Assessment (AHA/ACC 2024) | Perioperative Medication Management | `anticoag_bridge` | Anticoagulation Bridging Plan | `select` |  |  |  |
