# CF Tracking — Field-Level Detail (part 24 of 40)

Companion to [PracticeForceOneCFTracking](PracticeForceOneCFTracking). Domains in this part: **Pediatrics**, **Psychiatry**.

Every field of every published CF definition in these domains, exactly as the runtime renders it (read live from `/api/form-configurations`). `bind` is the write target when the definition overrides the field id.

## Pediatrics

### Autism Spectrum Disorder — `pediatrics_autism_spectrum_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| ASD — Screening, DSM-5, ABA, Comorbidities, and Family Support | ASD Screening and Diagnosis | `mchat` | M-CHAT-R Screening and DSM-5 ASD Criteria (AUTISM SPECTRUM DISORDER (ASD) PREVALENCE: 1 in 36 children (CDC 2023); 4:1 male:female; SCREENING: M-CHAT-R/F (MODIFIED CHECKLIST FOR AUTISM IN TODDLERS, REVISED): 18-24 months well-child visit; 20-item parent report; SCORING: LOW RISK: 0-2 (re-administer at 24 months if <=2 years); MEDIUM RISK: 3-7 (follow-up interview M-CHAT-R/F); HIGH RISK: 8-20 (immediate referral); AAP RECOMMENDS: ASD-specific screening at 18 and 24 months + developmental surveillance at every well-child visit; EARLY INDICATORS (RED FLAGS): NO BABBLING by 12 months; NO SINGLE WORDS by 16 months; NO 2-WORD PHRASES by 24 months; ANY REGRESSION in language or social skills at any age; DSM-5 CRITERIA: DOMAIN A: PERSISTENT DEFICITS IN SOCIAL COMMUNICATION (all 3 required): A1: social-emotional reciprocity; A2: nonverbal communication; A3: developing/maintaining relationships; DOMAIN B: RESTRICTED/REPETITIVE BEHAVIORS (>=2 of 4): B1: stereotyped/repetitive speech or movements; B2: insistence on sameness; B3: highly restricted fixated interests; B4: hyperreactivity/hyporeactivity to sensory input; LEVEL OF SUPPORT (1-3): Level 1: requiring support; Level 2: substantial support; Level 3: very substantial support; SPECIFIERS: with/without intellectual disability; with/without language impairment; DIAGNOSIS: MULTIDISCIPLINARY TEAM; ADOS-2 (Autism Diagnostic Observation Schedule): gold standard; DEVELOPMENTAL HISTORY; standardized cognitive testing | `text` |  |  |  |
| ASD — Screening, DSM-5, ABA, Comorbidities, and Family Support | ASD Screening and Diagnosis | `eval` | Comprehensive ASD Evaluation and Early Intervention | `select` |  |  |  |
| ASD — Screening, DSM-5, ABA, Comorbidities, and Family Support | ASD Comorbidities and Management | `comorbid_asd` | ADHD, Anxiety, GI, and Sleep Comorbidities in ASD (ASD COMORBIDITIES (70-80% of ASD have >=1): INTELLECTUAL DISABILITY (ID): 30-40%; ADHD: 30-50% (DSM-5 allows dual diagnosis since 2013); ANXIETY DISORDERS: 40-60%; social anxiety; OCD; GENERALIZED ANXIETY; DEPRESSION: adolescents + adults; SEIZURE DISORDER: 25-30% (highest risk: ID + severe ASD); standard AED workup; SLEEP DISORDERS: 50-80%; insomnia; irregular sleep-wake; melatonin deficiency; GI SYMPTOMS: 40-70%; constipation; diarrhea; GERD; unclear if GI-behavior link; ELIMINATION DIET (gluten-free/casein-free): NO EVIDENCE; FEEDING DIFFICULTIES: restricted food preferences; texture aversion; oral-motor; OT evaluation; MACROCEPHALY: 20-25%; HEAD CIRCUMFERENCE MONITORING; FRAGILE X SCREENING: especially if ID + ASD + family history; CHROMOSOMAL MICROARRAY: yield 10-15%; first-tier genetic test; WHOLE EXOME SEQUENCING: yield 10-20%; second-tier if CMA negative; PHARMACOTHERAPY: NO FDA-APPROVED medication for core ASD symptoms; IRRITABILITY/AGGRESSION: RISPERIDONE (FDA 2006 for irritability in ASD 5-16 years) 0.5-3 mg/day; ARIPIPRAZOLE (FDA 2009 for irritability in ASD 6-17 years) 2-15 mg/day; METABOLIC MONITORING: weight, glucose, lipids; ADHD MEDICATIONS: methylphenidate and amphetamines (reduced efficacy + more side effects vs. non-ASD); alpha-2 agonists (guanfacine, clonidine) often better tolerated; ANXIETY: SSRIs (fluoxetine, sertraline): modest evidence; titrate slowly; watch for behavioral activation; OCD: fluoxetine; CBT (modified for ASD; FIT ABA techniques; SLEEP: MELATONIN: 0.5-10 mg; FDA MELATONIN: Pediatric SHELFform (Secrotonex): investigational; SLEEP HYGIENE: visual schedules; weighted blankets; white noise | `text` |  |  |  |
| ASD — Screening, DSM-5, ABA, Comorbidities, and Family Support | ASD Comorbidities and Management | `family_support` | Family Support, Transition to Adulthood, and Community Resources | `select` |  |  |  |

### Congenital Heart Disease — `pediatrics_congenital_heart_disease_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Congenital Heart Disease — Classification and Management | Acyanotic Lesions (Left-to-Right Shunt) | `acyanotic_lesion` | Acyanotic Defect | `select` |  |  |  |
| Congenital Heart Disease — Classification and Management | Cyanotic Lesions (Right-to-Left Shunt) | `cyanotic_lesion` | Cyanotic Defect | `select` |  |  |  |
| Congenital Heart Disease — Classification and Management | Cyanotic Lesions (Right-to-Left Shunt) | `newborn_echo` | Newborn Cardiac Evaluation (pulse oximetry CHD screening: <=95% in right hand or foot or >=3% difference = positive screen (sensitivity 75%, specificity 99%); critical CHD: TGA, HLHS, ToF, TAPVR, DORV, common arterial trunk, coarctation, pulmonary atresia; fetal echo: indicated for family Hx CHD, maternal diabetes, teratogen exposure, fetal arrhythmia; 4-chamber view screening view; structural heart disease: cardiology referral; PGE1 bridge to surgery) | `text` |  |  |  |

### Croup and Bronchiolitis — `pediatrics_croup_bronchiolitis_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Croup and RSV Bronchiolitis — Pediatric Respiratory Emergencies | Croup and Bronchiolitis Management | `croup_f1` | Croup Evaluation: DEFINITION AND EPIDEMIOLOGY (CROUP LARYNGOTRACHEOBRONCHITIS; MOST COMMON CAUSE INFECTIOUS STRIDOR CHILDREN; AGE 6 MONTHS TO 3 YEARS PEAK; MALE PREDOMINANCE SLIGHT; AUTUMN WINTER PEAK SEASON; PARAINFLUENZA VIRUS TYPE 1 MOST COMMON 75 pct; TYPE 2 3 ALSO; RSV INFLUENZA ADENOVIRUS OTHERS; PATHOPHYSIOLOGY: SUBGLOTTIC EDEMA NARROWING; TURBULENT AIRFLOW STRIDOR INSPIRATORY; BARKING COUGH LIKE SEAL; CLINICAL FEATURES (PRODROME 1-3 DAYS URI RHINORRHEA; THEN BARKY COUGH CLASSIC Sounds Like Seal Or Dog Bark; STRIDOR INSPIRATORY Turbulent Subglottic; HOARSE VOICE DYSPHONIA; RETRACTIONS SUPRASTERNAL SUBCOSTAL Severe; NO DROOLING NO TRIPOD No Toxicity Unlike EPIGLOTTITIS; FEVER LOW-GRADE 38-39C; SYMPTOMS WORSE NIGHT AGITATION; CRYING WORSENS; QUIET REST IMPROVES; SEVERITY WESTLEY CROUP SCORE (STRIDOR RETRACTIONS CYANOSIS AIR ENTRY LEVEL CONSCIOUSNESS 0-17; MILD Under 2 Home; MODERATE 2-7 DEXAMETHASONE CONSIDER EPINEPHRINE; SEVERE 8+ EMERGENCY EPINEPHRINE DEXAMETHASONE ADMIT; DIAGNOSIS CLINICAL DO NOT DELAY FOR X-RAY; STEEPLE SIGN X-RAY AP NECK: Subglottic Narrowing Typical Pencil-Like; NOT REQUIRED FOR DIAGNOSIS; DIFFERENTIAL (EPIGLOTTITIS: TOXIC DROOLING TRIPOD THUMB SIGN; BACTERIAL TRACHEITIS STAPH: VERY ILL FEVER HIGH MUCOPURULENT EXUDATE; FOREIGN BODY ASPIRATION Sudden Onset Without URI; PERITONSILLAR ABSCESS OLDER; ANGIOEDEMA ALLERGIC) | `text` |  |  |  |
| Croup and RSV Bronchiolitis — Pediatric Respiratory Emergencies | Croup and Bronchiolitis Management | `croup_f2` | Croup Treatment and RSV Bronchiolitis Management | `select` |  |  |  |

### Developmental Milestones — `pediatrics_developmental_milestone_cf`

Screen: 1 page(s) · 5 section(s) · 17 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Developmental Milestone Assessment | Visit Information | `dev_age_months` | Patient Age (months) | `number` |  |  |  |
| Pediatric Developmental Milestone Assessment | Visit Information | `dev_visit_type` | Well-Child Visit Type | `select` |  |  |  |
| Pediatric Developmental Milestone Assessment | Visit Information | `dev_gestational_age` | Birth History | `select` |  |  |  |
| Pediatric Developmental Milestone Assessment | Visit Information | `dev_parent_concern` | Parent or Caregiver Developmental Concern | `select` |  |  |  |
| Pediatric Developmental Milestone Assessment | Gross Motor Development | `dev_gm_current` | Gross Motor Skill Achievement | `select` |  |  |  |
| Pediatric Developmental Milestone Assessment | Gross Motor Development | `dev_gm_concern` | Gross Motor Red Flags Present | `select` |  |  |  |
| Pediatric Developmental Milestone Assessment | Speech and Language Development | `dev_lang_current` | Language Milestone Achievement | `select` |  |  |  |
| Pediatric Developmental Milestone Assessment | Speech and Language Development | `dev_lang_red_flags` | Language Red Flags Present | `select` |  |  |  |
| Pediatric Developmental Milestone Assessment | Speech and Language Development | `dev_bilingual` | Bilingual or Multilingual Household | `select` |  |  |  |
| Pediatric Developmental Milestone Assessment | Social-Emotional and Autism Screening | `dev_social_milestone` | Social-Emotional Milestone Achievement | `select` |  |  |  |
| Pediatric Developmental Milestone Assessment | Social-Emotional and Autism Screening | `dev_mchat_18` | M-CHAT-R/F Autism Screen Result (18-24 month visits) | `select` |  |  |  |
| Pediatric Developmental Milestone Assessment | Social-Emotional and Autism Screening | `dev_autism_red_flags` | Autism Red Flags Present (any age) | `select` |  |  |  |
| Pediatric Developmental Milestone Assessment | Developmental Screening Tools and Plan | `dev_asq_result` | ASQ-3 (Ages and Stages Questionnaire) Result | `select` |  |  |  |
| Pediatric Developmental Milestone Assessment | Developmental Screening Tools and Plan | `dev_overall_impression` | Overall Developmental Assessment | `select` |  |  |  |
| Pediatric Developmental Milestone Assessment | Developmental Screening Tools and Plan | `dev_referrals` | Referrals Placed | `select` |  |  |  |
| Pediatric Developmental Milestone Assessment | Developmental Screening Tools and Plan | `dev_parent_education` | Parent Education and Anticipatory Guidance Provided (activities to support development) | `textarea` |  |  |  |
| Pediatric Developmental Milestone Assessment | Developmental Screening Tools and Plan | `dev_notes` | Developmental Assessment Notes | `textarea` |  |  |  |

### Developmental Milestones (AAP 2022) — `pediatrics_developmental_milestones_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Developmental Milestones — AAP 2022 Surveillance and ASD Screening | AAP 2022 Updated Developmental Milestones | `language` | Language Milestones (AAP 2022; 2 months: coos; 4 months: laughs; 6 months: babbles with consonants (ba, ma, ga); 9 months: different sounds (mama, dada nonspecific); says mama/dada specifically; 12 months: 1-2 words besides mama/dada; 15 months: 3+ words; 18 months: 10 words; 24 months: 50 words + 2-word phrases; 30 months: 2-3 word sentences + 50% strangers understand; 3 years: 3-word sentences, 75% strangers; 4 years: sentences of 4+ words, 100% understood; AAP 2022: removed ambiguous "maybe" milestones; 10th percentile represents typical range; RED FLAGS: no social smile by 2 months; no babbling by 9 months; no words by 15 months; no 2-word phrases by 24 months) | `text` |  |  |  |
| Developmental Milestones — AAP 2022 Surveillance and ASD Screening | AAP 2022 Updated Developmental Milestones | `motor_milestones` | Motor and Social Milestones | `select` |  |  |  |
| Developmental Milestones — AAP 2022 Surveillance and ASD Screening | ASD Screening and Early Intervention | `asd_screening` | ASD Screening Protocol (AAP: formal ASD screening at 18 and 24 months; M-CHAT-R/F (Modified Checklist for Autism in Toddlers Revised with Follow-Up): 20-item screener; positive screen: telecare follow-up interview; Baird 2011: sensitivity 85%; specificity 99%; ADOS-2 (Autism Diagnostic Observation Schedule) + ADI-R (Autism Diagnostic Interview Revised): gold standard diagnostic; ASD diagnosis: DSM-5: persistent deficits in social communication (social-emotional reciprocity, nonverbal communication, relationship deficits) + restricted/repetitive behaviors (sensory, routines, stereotypies, fixated interests) + present early development; Level 1/2/3 by support needed; early intensive behavioral intervention (ABA) 20-40h/week for ages 2-5: most evidence for long-term outcomes) | `text` |  |  |  |
| Developmental Milestones — AAP 2022 Surveillance and ASD Screening | ASD Screening and Early Intervention | `early_intervention` | Early Intervention Referral | `select` |  |  |  |

### Developmental Screening — `developmental_screening_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Developmental Surveillance and Screening | Developmental Screening (AAP Schedule) | `age_months` | Child Age (months) | `number` |  |  |  |
| Developmental Surveillance and Screening | Developmental Screening (AAP Schedule) | `asa_score` | Developmental Surveillance Concerns (per parent) | `select` |  |  |  |
| Developmental Surveillance and Screening | Developmental Screening (AAP Schedule) | `ase3_done` | ASQ-3 completed (at 9, 18, 30 months + any concern) | `checkbox` |  |  |  |
| Developmental Surveillance and Screening | Developmental Screening (AAP Schedule) | `ase3_result` | ASQ-3 Result | `select` |  |  |  |
| Developmental Surveillance and Screening | Developmental Screening (AAP Schedule) | `mchat_done` | M-CHAT-R/F completed (18 and 24 months) | `checkbox` |  |  |  |
| Developmental Surveillance and Screening | Developmental Screening (AAP Schedule) | `mchat_result` | M-CHAT-R/F Result | `select` |  |  |  |
| Developmental Surveillance and Screening | Milestone Check | `gross_motor` | Gross Motor Milestones | `select` |  |  |  |
| Developmental Surveillance and Screening | Milestone Check | `fine_motor` | Fine Motor / Adaptive Milestones | `select` |  |  |  |
| Developmental Surveillance and Screening | Milestone Check | `speech_language` | Speech and Language Milestones | `select` |  |  |  |
| Developmental Surveillance and Screening | Milestone Check | `social_emotional` | Social-Emotional Milestones | `select` |  |  |  |
| Developmental Surveillance and Screening | Referrals and Follow-Up | `early_intervention` | Early Intervention (EI) referral placed (<3 yr — IDEA Part C, free services) | `checkbox` |  |  |  |
| Developmental Surveillance and Screening | Referrals and Follow-Up | `school_referral` | School district referral (≥3 yr — IDEA Part B, IEP evaluation) | `checkbox` |  |  |  |
| Developmental Surveillance and Screening | Referrals and Follow-Up | `developmental_peds` | Developmental pediatrics / neurodevelopmental consult | `checkbox` |  |  |  |
| Developmental Surveillance and Screening | Referrals and Follow-Up | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Failure to Thrive — `pediatrics_failure_to_thrive_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Failure to Thrive FTT — Evaluation, Etiology, and Nutritional Management | Definition, Classification, and Evaluation | `ftt_f1` | Failure to Thrive Evaluation: DEFINITION (INADEQUATE WEIGHT GAIN Or LOSS; WEIGHT UNDER 3RD TO 5TH PERCENTILE FOR AGE AND SEX; Or WEIGHT DECLINE CROSSING TWO MAJOR PERCENTILE LINES DOWNWARD; Or WEIGHT-FOR-HEIGHT RATIO UNDER 10TH PERCENTILE; PREVALENCE 3-10 pct HOSPITALIZED CHILDREN; 5 pct OUTPATIENTS; HIGHER URBAN LOW SOCIOECONOMIC STATUS; ETIOLOGY CLASSIFICATION (INADEQUATE CALORIC INTAKE MOST COMMON: FEEDING DIFFICULTIES; POVERTY FOOD INSECURITY; NEGLECT; MATERNAL DEPRESSION; INAPPROPRIATE FORMULA PREPARATION; BREASTFEEDING INADEQUACY; ORAL MOTOR PROBLEMS; CRANIOFACIAL; INAPPROPRIATE DIET JUICE RESTRICTION; INADEQUATE ABSORPTION: CELIAC DISEASE; CYSTIC FIBROSIS CF; INFLAMMATORY BOWEL DISEASE; SHORT BOWEL SYNDROME; MILK PROTEIN ALLERGY; GIARDIA; INCREASED METABOLIC DEMAND: CONGENITAL HEART DISEASE; BRONCHOPULMONARY DYSPLASIA; MALIGNANCY; CHRONIC INFECTION; CHRONIC KIDNEY DISEASE; THYROID DISORDERS; SOCIAL AND ENVIRONMENTAL: FOOD INSECURITY; DOMESTIC VIOLENCE; MATERNAL MENTAL HEALTH; TRAUMA ACE ADVERSE CHILDHOOD EXPERIENCES; NEGLECT ABUSE; HISTORY (FEEDING HISTORY DETAILED: TYPE VOLUME DURATION FREQUENCY; FORMULA PREPARATION METHOD; LATCHING BREASTFEEDING; DIET RECALL 3-DAY FOOD DIARY; DEVELOPMENTAL HISTORY MOTOR MILESTONES; PSYCHOSOCIAL HISTORY FAMILY; PAST MEDICAL INFECTIONS HOSPITALIZATIONS; REVIEW OF SYSTEMS: GI SYMPTOMS; PULMONARY CARDIAC) | `text` |  |  |  |
| Failure to Thrive FTT — Evaluation, Etiology, and Nutritional Management | Definition, Classification, and Evaluation | `ftt_f2` | Workup and Nutritional Intervention | `select` |  |  |  |

### Febrile Infant — `pediatrics_febrile_infant_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Febrile Infant — Evaluation and Management | Risk Stratification and Workup | `fi_f1` | Febrile Infant Evaluation: FEVER DEFINITION: Rectal Temp Over 38.0C (100.4F; Oral Axillary Less Reliable); NEVER Rectal Under 28D (Neonates Any Fever = Full Sepsis Workup); EPIDEMIOLOGY: 8-10 pct Febrile Infants Have Serious Bacterial Infection SBI; UTI Most Common (7-8 pct); Bacteremia 2-3 pct; Meningitis 0.3-0.5 pct; ALGORITHMS BY AGE: UNDER 28 DAYS (Full Sepsis Workup All; CBC CMP UA UCx BCx LP CSF; Admit All; Empiric Ampicillin + Gentamicin +/- Acyclovir; No Stratify Risk); 28-60 DAYS AAP 2021 STEP-BY-STEP: PROCALCITONIN Under 0.5 + ANC Under 10K + UA Negative = LOW-RISK (Outpatient; Return Precautions; Close F/U 24H; No LP Required If All Low-Risk); INTERMEDIATE (1+ Abnormal; LP Recommended); HIGH-RISK (LP Required; Admit; Empiric Abx); ROCHESTER CRITERIA (Older Alternative; CBC WBC 5K-15K; Band Under 1500; UA WBC Under 10 HPF; CSF WBC Under 8; CXR No Infiltrate; No Focal Infection; Full-Term Healthy; Not Immunized); STEP-BY-STEP 2021 (AAP; Most Current; Uses PCT CRP ANC UA; Outpatient Possible 29-60D; LP if UA WBC Over 10 or PCT Over 0.5 or ANC Over 10K; BCx Required If PCT Elevated); WELL-APPEARING ASSESSMENT: Cry; Consolability; Color; Activity; Playfulness; Feeding; Fontanelle (6 Signs Well-Appearing); POOR-APPEARING: Immediate Admit All Ages; HSV RISK: Vesicles; Maternal HSV History; Seizures; Liver Failure; Thrombocytopenia; CSF Pleocytosis; ACYCLOVIR 20 mg/kg IV Q8H Empiric If HSV Suspected | `text` |  |  |  |
| Febrile Infant — Evaluation and Management | Risk Stratification and Workup | `fi_f2` | Empiric Antibiotics and Disposition | `select` |  |  |  |

### Febrile Seizures — `pediatrics_febrile_seizures_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Febrile Seizures — Classification and Management | Classification, Workup, and Recurrence | `fs_f1` | Febrile Seizures Evaluation: DEFINITION (Seizure Associated Fever Temperature Over 38C Without CNS Infection Or Metabolic Cause; AGE 6 MONTHS TO 5 YEARS Typical Range; INCIDENCE 2-5 pct Children US; PEAK 18 MONTHS; FEBRIS CONVULSIO Most Common Seizure Pediatric Population; CLASSIFICATION SIMPLE vs COMPLEX: SIMPLE FEBRILE SEIZURE (ALL FOUR CRITERIA: GENERALIZED Tonic-Clonic Only; DURATION Under 15 Minutes; SINGLE Episode In 24H; NORMAL NEUROLOGIC EXAM Pre-Ictal Post-Ictal; COMPLEX FEBRILE SEIZURE Any Of: FOCAL Onset Or Focal Features Post-Ictally; Duration Over 15 Minutes Prolonged; MULTIPLE Seizures In 24H More Than One; OR ABNORMAL NEUROLOGIC EXAM Preexisting; FEBRILE STATUS EPILEPTICUS FSSE Duration Over 30 Min Or Multiple Without Recovery; 5 pct Febrile Seizures; MRI If Prolonged; TRIGGERS Common Febrile Illness (Viral Most Common HHV6 Roseola Influenza RSV; Otitis Media URI Gastroenteritis; VACCINATIONS MMR Varicella Day 5-12 Post; Rapid Rise Fever Rate May Matter More Than Absolute Level; FAMILY HISTORY First-Degree Relative Doubles Risk; RISK FACTORS FOR FIRST FEBRILE SEIZURE: Family History; Lower Temperature Threshold; Delayed Developmental Milestones Early Childhood; PATHOPHYSIOLOGY: Immature Brain Temperature-Sensitive Thresholds; Gamma-Aminobutyric Acid GABA Receptor Sensitivity Fever; Sodium Channel Sensitivity; GENES SCN1A SCN1B GABRG2 GABRB2 Associated Familial; GENETICS Polygenic Typically; DRAVET SYNDROME SCN1A Mutation Severe Epilepsy Starts As Febrile Seizures Differentiate) | `text` |  |  |  |
| Febrile Seizures — Classification and Management | Classification, Workup, and Recurrence | `fs_f2` | Workup, Recurrence Risk, and Long-Term Prognosis | `select` |  |  |  |

### Growth Disorders — `pediatrics_growth_disorders_cf`

Screen: 1 page(s) · 4 section(s) · 30 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Growth Disorders | Growth Assessment | `growth_current_height` | Current Height (cm) | `number` |  |  |  |
| Pediatric Growth Disorders | Growth Assessment | `growth_height_percentile` | Height Percentile (%) | `number` |  |  |  |
| Pediatric Growth Disorders | Growth Assessment | `growth_height_sds` | Height SDS (standard deviation score) | `number` |  |  |  |
| Pediatric Growth Disorders | Growth Assessment | `growth_current_weight` | Current Weight (kg) | `number` |  |  |  |
| Pediatric Growth Disorders | Growth Assessment | `growth_weight_percentile` | Weight Percentile (%) | `number` |  |  |  |
| Pediatric Growth Disorders | Growth Assessment | `growth_bmi_sds` | BMI SDS | `number` |  |  |  |
| Pediatric Growth Disorders | Growth Assessment | `growth_velocity` | Growth Velocity (cm/year over last 6-12 months) | `number` |  |  |  |
| Pediatric Growth Disorders | Growth Assessment | `growth_velocity_percentile` | Growth Velocity Assessment | `select` |  |  |  |
| Pediatric Growth Disorders | Growth Assessment | `growth_mpah` | Mid-Parental Target Height (cm) | `number` |  |  |  |
| Pediatric Growth Disorders | Growth Assessment | `growth_mpah_sds` | Height SDS relative to Mid-Parental Height SDS | `number` |  |  |  |
| Pediatric Growth Disorders | Diagnosis | `growth_diagnosis_type` | Growth Disorder Diagnosis | `select` |  |  |  |
| Pediatric Growth Disorders | Diagnosis | `growth_bone_age` | Bone Age (years) - Left Wrist X-ray | `text` |  |  |  |
| Pediatric Growth Disorders | Diagnosis | `growth_bone_age_interpretation` | Bone Age vs Chronological Age | `select` |  |  |  |
| Pediatric Growth Disorders | Diagnosis | `growth_predicted_adult_height` | Predicted Adult Height (Bayley-Pinneau, cm) | `number` |  |  |  |
| Pediatric Growth Disorders | Laboratory and Hormonal Testing | `growth_igf1` | IGF-1 Level (ng/mL) | `number` |  |  |  |
| Pediatric Growth Disorders | Laboratory and Hormonal Testing | `growth_igf1_sds` | IGF-1 SDS | `number` |  |  |  |
| Pediatric Growth Disorders | Laboratory and Hormonal Testing | `growth_igfbp3` | IGFBP-3 (mg/L) | `number` |  |  |  |
| Pediatric Growth Disorders | Laboratory and Hormonal Testing | `growth_gh_stim_test` | GH Stimulation Test Result | `select` |  |  |  |
| Pediatric Growth Disorders | Laboratory and Hormonal Testing | `growth_peak_gh` | Peak GH on Stimulation Test (ng/mL) | `number` |  |  |  |
| Pediatric Growth Disorders | Laboratory and Hormonal Testing | `growth_thyroid_screen` | Thyroid Screen (TSH, free T4) | `select` |  |  |  |
| Pediatric Growth Disorders | Laboratory and Hormonal Testing | `growth_celiac_screen` | Celiac Screen (tTG-IgA) | `select` |  |  |  |
| Pediatric Growth Disorders | Laboratory and Hormonal Testing | `growth_karyotype` | Karyotype (girls with short stature) | `select` |  |  |  |
| Pediatric Growth Disorders | Treatment and Puberty | `growth_gh_therapy` | Growth Hormone Therapy | `select` |  |  |  |
| Pediatric Growth Disorders | Treatment and Puberty | `growth_gh_brand` | GH Brand and Dose (mg/week) | `text` |  |  |  |
| Pediatric Growth Disorders | Treatment and Puberty | `growth_epigenetics_lonapegsomatropin` | Once-Weekly GH (Skytrofa) | `select` |  |  |  |
| Pediatric Growth Disorders | Treatment and Puberty | `growth_puberty_stage` | Pubertal Stage (Tanner) | `select` |  |  |  |
| Pediatric Growth Disorders | Treatment and Puberty | `growth_precocious_puberty` | Precocious Puberty Concern | `select` |  |  |  |
| Pediatric Growth Disorders | Treatment and Puberty | `growth_gnrh_analog` | GnRH Analog for Precocious Puberty | `select` |  |  |  |
| Pediatric Growth Disorders | Treatment and Puberty | `growth_endo_referral` | Pediatric Endocrinology | `select` |  |  |  |
| Pediatric Growth Disorders | Treatment and Puberty | `growth_notes` | Additional Notes | `textarea` |  |  |  |

### Hirschsprung Disease — `pediatrics_hirschsprung_disease_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hirschsprung Disease — Genetics, Diagnosis, Surgery, and HAEC | Genetics and Diagnosis | `hd_genetics` | RET Proto-Oncogene (Chromosome 10q11), Neural Crest Cell Migration Failure, Short Segment 80% vs. Long Segment 15-20% vs. Total Colonic 5%, Down Syndrome 4-16%, Male:Female 4:1, and MEN2A/2B Association (HIRSCHSPRUNG DISEASE (HD): CONGENITAL AGANGLIONIC MEGACOLON; EPIDEMIOLOGY: 1 in 5000 live births; MALE:FEMALE 4:1 (short segment); equal in long segment; PATHOGENESIS: NEURAL CREST CELL MIGRATION FAILURE during weeks 5-12 gestation; RET PROTO-ONCOGENE (10q11): most common gene; encodes receptor tyrosine kinase; DOMINANT INHERITANCE (variable penetrance); MUTATIONS: RET (SHORT segment); EDNRB/EDN3 (LONG segment); ZFHX1B; SOX10; PHOX2B; DOWN SYNDROME: 4-16% of HD (trisomy 21 association; 50-100x increased risk); CONGENITAL CENTRAL HYPOVENTILATION SYNDROME (CCHS): PHOX2B; MEN2A (RET C634Y): HD + medullary thyroid cancer + pheochromocytoma; EXTENT CLASSIFICATION: SHORT SEGMENT (80%): aganglionic segment ends at sigmoid colon; LONG SEGMENT (15-20%): aganglionic segment extends proximal to sigmoid; TOTAL COLONIC AGANGLIONOSIS (5%): entire colon; poor prognosis; ASSOCIATED ANOMALIES: Down syndrome 4-16%; congenital heart disease; genitourinary; PATHOPHYSIOLOGY: ABSENCE OF GANGLION CELLS in myenteric (Auerbach) + submucosal (Meissner) plexuses; FUNCTIONAL OBSTRUCTION: aganglionic segment fails to relax; BOWEL OBSTRUCTION with proximal dilation; TRANSITION ZONE: between normal proximal and aganglionic distal bowel | `text` |  |  |  |
| Hirschsprung Disease — Genetics, Diagnosis, Surgery, and HAEC | Genetics and Diagnosis | `hd_diagnosis` | Diagnostic Approach: Failure to Pass Meconium >48h, Barium Enema Transition Zone, Anorectal Manometry Absent RAIR, and Rectal Biopsy Gold Standard (Absent Ganglion Cells, AChE-Positive Hypertrophied Nerve Fibers, Calretinin) | `select` |  |  |  |
| Hirschsprung Disease — Genetics, Diagnosis, Surgery, and HAEC | Surgical Treatment and HAEC Complication | `hd_surgery` | Definitive Pull-Through Surgery: Soave Endorectal (Mucosa Stripped), Swenson (Full-Thickness Resection to Dentate Line), Duhamel (Retrorectal Tunnel Side-to-Side Anastomosis), Primary vs. Staged, Laparoscopic Standard, and Intraoperative Frozen Sections to Confirm Ganglionic Bowel (HD SURGICAL TREATMENT: PRIMARY PULL-THROUGH: standard of care (single-stage); LAPAROSCOPIC PRIMARY PULL-THROUGH: most centers; avoids colostomy; safe even in neonates; STAGED: COLOSTOMY FIRST then pull-through 2-6 months later; indications: severely ill neonate; significant enterocolitis; total colonic HD; nutritional depletion; INTRAOPERATIVE FROZEN SECTIONS: confirm GANGLION CELLS at resection margin before anastomosis; MULTIPLE LEVELS may be needed; PULL-THROUGH TECHNIQUES: SWENSON PROCEDURE: full-thickness bowel resection; anastomosis 0.5-1 cm above dentate line; original technique 1948; risk: pelvic dissection; SOAVE PROCEDURE: ENDORECTAL PULL-THROUGH; muscular cuff of aganglionic rectum left in situ; mucosa stripped; ganglionic bowel pulled through cuff; most common in North America; DUHAMEL PROCEDURE: RETRORECTAL TUNNEL; aganglionic rectum left anteriorly; ganglionic bowel brought through retrorectal space; SIDE-TO-SIDE ANASTOMOSIS; useful for total colonic; TRANSANAL ENDORECTAL PULL-THROUGH (TEPT): entirely transanal; no abdominal incision; no laparoscopy; high selectivity; SHORT-SEGMENT ONLY; OUTCOMES: CONTINENCE: 70-80% normal; CONSTIPATION RECURRENCE: 10-30%; SOILING: 10-30% adolescents; related to internal sphincter damage; BOTULINUM TOXIN INJECTION: obstructed defecation post-pull-through (tight sphincter or residual aganglionosis); REDO PULL-THROUGH: persistent obstruction; residual aganglionic segment | `text` |  |  |  |
| Hirschsprung Disease — Genetics, Diagnosis, Surgery, and HAEC | Surgical Treatment and HAEC Complication | `hd_haec` | Hirschsprung-Associated Enterocolitis (HAEC): Most Serious Complication (30% Mortality Untreated), Pastor Criteria Grade I-III, Rectal Irrigation 10 mL/kg Normal Saline 3x/Day, and Metronidazole plus Ampicillin Treatment | `select` |  |  |  |

### Immunization Status Review — `pediatrics_immunization_review_cf`

Screen: 1 page(s) · 5 section(s) · 24 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Childhood Immunization Status Review | Patient Information | `imm_age_months` | Patient Age (months) | `number` |  |  |  |
| Childhood Immunization Status Review | Patient Information | `imm_age_years` | Patient Age (years, if applicable) | `number` |  |  |  |
| Childhood Immunization Status Review | Patient Information | `imm_vfc_eligible` | Vaccines for Children (VFC) Eligibility | `select` |  |  |  |
| Childhood Immunization Status Review | Patient Information | `imm_registry_checked` | Immunization Registry Queried | `select` |  |  |  |
| Childhood Immunization Status Review | DTaP, Polio, Hib, and Hepatitis B Series | `imm_dtap_status` | DTaP Status | `select` |  |  |  |
| Childhood Immunization Status Review | DTaP, Polio, Hib, and Hepatitis B Series | `imm_tdap_booster` | Tdap Booster (adolescents 11-12 years) | `select` |  |  |  |
| Childhood Immunization Status Review | DTaP, Polio, Hib, and Hepatitis B Series | `imm_ipv_status` | IPV (Polio) Status | `select` |  |  |  |
| Childhood Immunization Status Review | DTaP, Polio, Hib, and Hepatitis B Series | `imm_hib_status` | Hib (Haemophilus influenzae type b) Status | `select` |  |  |  |
| Childhood Immunization Status Review | DTaP, Polio, Hib, and Hepatitis B Series | `imm_hepb_status` | Hepatitis B Series Status | `select` |  |  |  |
| Childhood Immunization Status Review | MMR, Varicella, Pneumococcal, and Meningococcal | `imm_mmr_status` | MMR (Measles-Mumps-Rubella) Status | `select` |  |  |  |
| Childhood Immunization Status Review | MMR, Varicella, Pneumococcal, and Meningococcal | `imm_varicella_status` | Varicella (Chickenpox) Vaccine Status | `select` |  |  |  |
| Childhood Immunization Status Review | MMR, Varicella, Pneumococcal, and Meningococcal | `imm_pcv_status` | PCV15/PCV20 (Pneumococcal Conjugate) Status | `select` |  |  |  |
| Childhood Immunization Status Review | MMR, Varicella, Pneumococcal, and Meningococcal | `imm_mening_status` | MenACWY (Meningococcal) Status | `select` |  |  |  |
| Childhood Immunization Status Review | MMR, Varicella, Pneumococcal, and Meningococcal | `imm_menb_status` | MenB (Meningococcal B) Status | `select` |  |  |  |
| Childhood Immunization Status Review | MMR, Varicella, Pneumococcal, and Meningococcal | `imm_rota_status` | Rotavirus Vaccine Status | `select` |  |  |  |
| Childhood Immunization Status Review | HPV, Influenza, and Hepatitis A | `imm_hpv_status` | HPV Vaccine Status (recommended 11-12 years; ideally before sexual debut) | `select` |  |  |  |
| Childhood Immunization Status Review | HPV, Influenza, and Hepatitis A | `imm_flu_status` | Influenza Vaccine (annual, from 6 months of age) | `select` |  |  |  |
| Childhood Immunization Status Review | HPV, Influenza, and Hepatitis A | `imm_hepa_status` | Hepatitis A Vaccine Status | `select` |  |  |  |
| Childhood Immunization Status Review | HPV, Influenza, and Hepatitis A | `imm_covid_status` | COVID-19 Vaccine Status | `select` |  |  |  |
| Childhood Immunization Status Review | Vaccine Administration and Counseling | `imm_vaccines_given_today` | Vaccines Administered Today (name, lot number, manufacturer, injection site) | `textarea` |  |  |  |
| Childhood Immunization Status Review | Vaccine Administration and Counseling | `imm_catch_up_plan` | Catch-Up Schedule Plan (vaccines needed and timing) | `textarea` |  |  |  |
| Childhood Immunization Status Review | Vaccine Administration and Counseling | `imm_parent_refusal` | Vaccine Refusal or Hesitancy | `select` |  |  |  |
| Childhood Immunization Status Review | Vaccine Administration and Counseling | `imm_vis_given` | Vaccine Information Statements (VIS) Given | `select` |  |  |  |
| Childhood Immunization Status Review | Vaccine Administration and Counseling | `imm_notes` | Immunization Notes and Special Considerations (immunocompromised, asplenia, travel) | `textarea` |  |  |  |

### Inborn Errors of Metabolism — `pediatrics_inborn_errors_metabolism_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| IEM — Newborn Screening, FAO Defects, Organic Acidemias, PKU, and Urea Cycle | Newborn Screening and FAO Defects | `iem_fao_overview` | NBS Tandem MS/MS RUSP 35 Core Conditions; MCAD Most Common FAO 1:10000 ACADM Gene C8 Acylcarnitine Elevated Hypoketotic Hypoglycemia; VLCAD ACADVL Gene C14:1 Three Forms (Neonatal Cardiomyopathy, Childhood Hypoglycemia, Adult Myopathy); LCHAD Trifunctional Protein Maternal AFLP/HELLP if Carrier; Emergency Protocol ALL FAO D10W Bolus 2 mL/kg Then GIR 8-10 mg/kg/min Never Fast (MCAD: MOST COMMON FAO; incidence 1:10,000-17,000; AR; ACADM gene; NBS: ELEVATED C8 ACYLCARNITINE; CANNOT oxidize medium-chain fatty acids (C6-C12) during fasting; PRESENTATION: HYPOKETOTIC HYPOGLYCEMIA; lethargy; seizures; hepatomegaly; SUDDEN DEATH pre-NBS; c.985A>G (80% alleles); VLCAD: ACADVL gene; NBS: C14:1 elevated; SEVERE (cardiomyopathy neonatal); INTERMEDIATE (hypoglycemia childhood); MILD (rhabdomyolysis exercise adults); LCHAD: TFP gene; RETINOPATHY (unique); neuropathy; MATERNAL AFLP or HELLP in carrier mothers; DHA supplementation; CPT-1/CPT-2; SCAD; SCHAD; EMERGENCY ALL FAO: IV D10W BOLUS 2 mL/kg then GIR 8-10 mg/kg/min; SICK DAY: NEVER fast >4-6h (MCAD); D10 oral if tolerating feeds; ER if vomiting; MAINTENANCE: AVOID prolonged fasting; MCT oil (LCHAD/VLCAD); L-carnitine; LOW-FAT DIET (VLCAD/LCHAD); avoid prolonged exercise) | `text` |  |  |  |
| IEM — Newborn Screening, FAO Defects, Organic Acidemias, PKU, and Urea Cycle | Newborn Screening and FAO Defects | `iem_oa` | Organic Acidemias PA (PCCA/PCCB) and MMA (MUT/MMAA/MMAB): NBS C3 Propionylcarnitine, Metabolic Crisis Anion Gap Acidosis + Hyperammonemia + Hypoglycemia, Ammonul (Sodium Benzoate 250 + Phenylacetate 250 mg/kg), and MMA B12-Responsiveness Trial | `select` |  |  |  |
| IEM — Newborn Screening, FAO Defects, Organic Acidemias, PKU, and Urea Cycle | PKU and Urea Cycle Disorders | `iem_pku_overview` | PKU: PAH Gene Chromosome 12 Phenylalanine Hydroxylase NBS Phe >120 mcmol/L, Dietary Phe Restriction 200-400 mg/day Phe-Free Formula, Target 120-360 mcmol/L Lifetime, Sapropterin Kuvan BH4 10-20 mg/kg/day for BH4-Responsive (50% Mild/Moderate), Pegvaliase Palynziq PEG-PAL Adults Anaphylaxis Risk REMS, and Maternal PKU Syndrome (PAH PKU: AR; chromosome 12q23; CANNOT convert Phe to Tyr; Phe accumulates (neurotoxic); BH4 = PAH cofactor; CLASSIC PKU: Phe >1200 mcmol/L; MODERATE: 600-1200; UNTREATED: intellectual disability; seizures; microcephaly; mousy odor; MATERNAL PKU SYNDROME: untreated PKU mother = congenital CHD; microcephaly; ID in offspring; TREATMENT: PHE RESTRICTION 200-400 mg/day; PHE-FREE FORMULA; MONITOR plasma Phe: target 120-360 mcmol/L lifetime; SAPROPTERIN (Kuvan; BH4): 10-20 mg/kg/day oral; stabilizes residual PAH; TRIAL: Phe reduction >=30% = RESPONDER; ~50% mild/moderate; fewer classic; PEGVALIASE (Palynziq; PEG-PAL): PAL enzyme; ADULTS >=16 years uncontrolled; SQ injection; slow titration months; ANAPHYLAXIS RISK: REMS; pre-inject antihistamine; epinephrine on hand; GENE THERAPY: AAV PAH liver trials) | `text` |  |  |  |
| IEM — Newborn Screening, FAO Defects, Organic Acidemias, PKU, and Urea Cycle | PKU and Urea Cycle Disorders | `iem_ucd_overview` | UCD: OTC Deficiency X-Linked Most Common 1:56000 (Severe Males, Variable Females by X-Inactivation), CPS1/ASS1/ASL/ARG1 AR; Neonatal NH3 >1000 Without Treatment Fatal; Nitrogen Scavengers Sodium Phenylbutyrate/Glycerol Phenylbutyrate (Ravicti); and Liver Transplant Corrective | `select` |  |  |  |

### Infant Feeding and Nutrition — `pediatrics_infant_feeding_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Infant Feeding — Breastfeeding, Formula, Solids, and FTT | Breastfeeding Support and Assessment | `bf_support` | Breastfeeding Initiation, Latch, and Common Problems (BREASTFEEDING: AAP RECOMMENDATION: exclusive breastfeeding x6 months; CONTINUED >=12 months (as long as mutually desired); WHO: >=2 years; BENEFITS INFANT: passive immunity (IgA, lactoferrin, lysozyme); reduced risk: SIDS, otitis media, GI infections, NEC, obesity, asthma, childhood leukemia; NEURODEVELOPMENTAL: IQ benefit; BENEFITS MOTHER: reduces postpartum hemorrhage; reduces breast + ovarian cancer; postpartum weight loss; natural child spacing; CONTRAINDICATIONS: HIV (US — formula preferred); HTLV-1/2; galactosemia in infant; active untreated TB; herpes simplex on breast; phenylketonuria (PKU): low phenylalanine formula; most maternal medications COMPATIBLE with breastfeeding (LactMed database); LATCH ASSESSMENT: LATCH SCORE (latching, audible swallowing, type of nipple, comfort, hold); CORRECT LATCH: wide open mouth; lower lip flanged out; most areola in mouth; symmetrical; chin touching breast; audible swallowing; FEEDING FREQUENCY: newborn 8-12 times/24h; Q2-3 hours; EARLY SIGNS HUNGER: sucking hands; rooting; mouthing; LATE: crying; ADEQUATE INTAKE: 6+ wet diapers/day by day 3-5; yellow seedy stools by day 4-5; back to birth weight by 2 weeks; WEIGHT LOSS: <=7-10% birthweight first week = acceptable; EARLY DISCHARGE: LC visit at 3-5 days; PROBLEMS: SORE NIPPLES: correct latch; lanolin; ENGORGEMENT: frequent feeding; warm compress before; cold after; MASTITIS: flu-like + breast erythema; continued breastfeeding; dicloxacillin or cephalexin 500 mg QID x10-14 days; BLOCKED DUCT: massage; frequent feeding; BREAST ABSCESS: ultrasound-guided aspiration or I&D; continue breastfeeding if possible | `text` |  |  |  |
| Infant Feeding — Breastfeeding, Formula, Solids, and FTT | Breastfeeding Support and Assessment | `formula` | Formula Selection and Supplementation | `select` |  |  |  |
| Infant Feeding — Breastfeeding, Formula, Solids, and FTT | Solid Food Introduction and FTT Evaluation | `solids` | Introduction of Solid Foods and Early Allergen Introduction (INTRODUCTION OF SOLID FOODS: TIMING: NOT BEFORE 4 months; RECOMMEND: 4-6 months when developmental readiness met; SIGNS OF READINESS: head control; sitting with support; interest in food; loss of tongue-thrust reflex; FIRST FOODS: iron-rich foods first (iron-fortified cereals; pureed meat); variety of single-ingredient purees; no need to follow specific order; TEXTURE PROGRESSION: purees → mashed → soft finger foods → table foods by 12 months; BABY-LED WEANING (BLW): soft appropriate finger foods from 6 months; equal nutritional outcomes; enhances self-regulation; requires supervision; AVOID: honey (botulism) before 1 year; cow whole milk before 12 months; added salt/sugar; choking hazards (grapes, nuts, raw carrots); HIGH-NITRATE VEGETABLES (spinach, beets, carrots): avoid before 6 months (methemoglobinemia); EARLY PEANUT INTRODUCTION (LEAP TRIAL): high-risk infants (severe eczema or egg allergy): introduce peanut at 4-6 months (not avoid) → 81% reduction in peanut allergy; NIAID GUIDELINES: evaluate for peanut allergy (SPT, sIgE) if high risk before introduction; LEARNING EARLY ABOUT PEANUT (LEAP-ON): sustained tolerance if introduced early; EARLY INTRODUCTION ALL COMMON ALLERGENS: peanut, egg, fish, wheat, sesame by 6 months reduces allergy risk; INFANT FEEDING QUESTIONNAIRE: 24h recall; breastfeeding duration; formula type; first foods introduced; feeding behaviors; COLIC: defined as crying >=3h/day x >=3 days/week x >=3 weeks; rule out organic causes; reassure family; probiotics (L. reuteri) may help; simethicone: no evidence | `text` |  |  |  |
| Infant Feeding — Breastfeeding, Formula, Solids, and FTT | Solid Food Introduction and FTT Evaluation | `ftt` | Failure to Thrive Evaluation and Management | `select` |  |  |  |

### JIA Juvenile Arthritis — `pediatrics_juvenile_arthritis_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Juvenile Idiopathic Arthritis — Classification, Uveitis, and Biologics | Classification and Monitoring | `jia_f1` | JIA Evaluation: DEFINITION AND EPIDEMIOLOGY (JIA UMBRELLA TERM CHRONIC ARTHRITIS ONSET UNDER 16Y DURATION OVER 6 WEEKS; MOST COMMON CHRONIC RHEUMATIC DISEASE CHILDHOOD; INCIDENCE 5-18 PER 100000; PREVALENCE 1-2 PER 1000 CHILDREN; FEMALE PREDOMINANCE MOST CATEGORIES; ILAR CLASSIFICATION 7 SUBTYPES 2001 (OLIGOARTICULAR JIA MOST COMMON 50 pct (UNDER 5 JOINTS FIRST 6 MONTHS; PERSISTENT UNDER 5 Lifetime; EXTENDED OVER 5 JOINTS After 6M; AGE 2-4Y GIRLS ANA POSITIVE; HIGHEST UVEITIS RISK; RF NEGATIVE; GOOD PROGNOSIS MOST; POLYARTICULAR RF NEGATIVE (OVER 5 JOINTS; ANA POSITIVE OR NEGATIVE; BIMODAL 2-4Y AND 6-12Y; MODERATE DISEASE ACTIVITY; POLYARTICULAR RF POSITIVE (OVER 5 JOINTS RF POSITIVE; OLDER GIRLS 9-16Y; LIKE ADULT RA Erosive; WORST JOINT PROGNOSIS; SYSTEMIC JIA sJIA ALSO CALLED STILL DISEASE (QUOTIDIAN FEVER DAILY OR BID SPIKE OVER 39C; SALMON-COLORED EVANESCENT RASH TRUNK EXTREMITIES; LYMPHADENOPATHY; HEPATOSPLENOMEGALY; SEROSITIS PERICARDITIS PLEURITIS; JOINT ARTHRITIS May Be Later; IL-1 IL-6 DRIVEN; PSORIATIC ARTHRITIS PsJIA (PSORIASIS PLUS ARTHRITIS Or Dactylitis Plus Nail PITS ONYCHOLYSIS; ENTHESITIS-RELATED ARTHRITIS ERA (BOYS OLDER 6-10Y; HLA-B27 POSITIVE; SACROILIAC AXIAL INVOLVEMENT; ENTHESITIS HEEL PLANTAR; RISK ANKYLOSING SPONDYLITIS ADULT; UNDIFFERENTIATED If Cannot Classify; UVEITIS CRITICAL COMPLICATION (ANTERIOR UVEITIS MOST COMMON JIA; INSIDIOUS ASYMPTOMATIC White Quiet Eye; OLIGOARTICULAR ANA-POSITIVE HIGHEST RISK; SLIT-LAMP EXAM MANDATORY SCREENING All JIA; FREQUENCY (OLIGO ANA+ Young Onset: Q3M FIRST 4Y; Q6M After; SYSTEMIC: Q12M; RF POSITIVE: Q6M; SEQUELAE UNTREATED: BAND KERATOPATHY; CATARACT; GLAUCOMA; VISION LOSS PERMANENT; TOPICAL CORTICOSTEROIDS FIRST-LINE UVEITIS; ADALIMUMAB TNF FDA UVEITIS PEDIATRIC JIA) | `text` |  |  |  |
| Juvenile Idiopathic Arthritis — Classification, Uveitis, and Biologics | Classification and Monitoring | `jia_f2` | Treatment Steps and MAS Recognition | `select` |  |  |  |

### Juvenile Idiopathic Arthritis — `pediatrics_jia_management_cf`

Screen: 1 page(s) · 2 section(s) · 6 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Juvenile Idiopathic Arthritis: Classification, Monitoring, and Treatment | ILAR Classification and Subtypes | `jia_subtype` | JIA Subtype (ILAR 2001 Classification) | `select` |  |  |  |
| Juvenile Idiopathic Arthritis: Classification, Monitoring, and Treatment | ILAR Classification and Subtypes | `jia_uveitis` | JIA-Associated Uveitis Screening and Treatment | `select` |  |  |  |
| Juvenile Idiopathic Arthritis: Classification, Monitoring, and Treatment | Treatment Protocols and MAS Management | `jia_pharmacology` | DMARDs and Biologics for JIA | `select` |  |  |  |
| Juvenile Idiopathic Arthritis: Classification, Monitoring, and Treatment | Treatment Protocols and MAS Management | `jia_mas` | Macrophage Activation Syndrome (MAS) | `select` |  |  |  |
| Juvenile Idiopathic Arthritis: Classification, Monitoring, and Treatment | Treatment Protocols and MAS Management | `jia_monitoring` | Monitoring and Transition to Adult Care — disease activity (JADAS: Juvenile Arthritis Disease Activity Score; 0-10 scale with 10 joints; remission below 1-2 by subtype); functional status (CHAQ: Childhood Health Assessment Questionnaire); school attendance; pain VAS; CBC/CMP Q3 months on MTX/biologics; ophthalmology Q3-6 months lifelong; bone density (DEXA) for chronic steroid use; growth monitoring; delayed puberty surveillance; mental health screening; vaccination: annual flu, Pneumovax before biologics; HPV series; meningococcal; varicella prior to biologics; live vaccines 3 months before starting; transition: begin at age 14-16; rheumatology transition program (RACER, GRoW); adult rheumatologist handoff by age 18-21 | `text` |  |  |  |
| Juvenile Idiopathic Arthritis: Classification, Monitoring, and Treatment | Treatment Protocols and MAS Management | `jia_notes` | JIA Management Notes and Pediatric Rheumatology/Ophthalmology/PT/OT/School Liaison Coordination | `textarea` |  |  |  |

### Kawasaki Disease — `pediatrics_kawasaki_disease_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Kawasaki Disease — Diagnosis, Cardiac Complications, and Treatment | Diagnostic Criteria and Clinical Features | `kd_f1` | Kawasaki Disease Evaluation: EPIDEMIOLOGY (MEDIUM VESSEL VASCULITIS CHILDREN; MOST COMMON ACQUIRED HEART DISEASE CHILDHOOD DEVELOPED COUNTRIES; INCIDENCE 9-19 PER 100000 CHILDREN UNDER 5 IN US; HIGHEST ASIAN PACIFIC ISLANDER JAPANESE; PEAK AGE 6 MONTHS TO 5 YEARS; RARE OVER 8 YEARS; ETIOLOGY UNKNOWN; IMMUNE DYSREGULATION; POSSIBLY INFECTIOUS TRIGGER SUPERANTIGEN; DIAGNOSIS CLINICAL (CLASSIC CRITERIA: FEVER AT LEAST 5 DAYS REQUIRED PLUS 4 OF 5: BILATERAL NONPURULENT BULBAR CONJUNCTIVAL INJECTION; CHANGES LIPS ORAL CAVITY: STRAWBERRY TONGUE ERYTHEMA CRACKING FISSURING PHARYNGEAL ERYTHEMA; POLYMORPHOUS EXANTHEM RASH TRUNK; CHANGES EXTREMITIES: ERYTHEMA EDEMA HANDS FEET ACUTE; DESQUAMATION PERIUNGUAL FINGERS TOES SUBACUTE; CERVICAL LYMPHADENOPATHY AT LEAST ONE NODE OVER 1.5 CM; DIAGNOSIS ESTABLISHED 5 DAYS FEVER PLUS 4 CRITERIA; INCOMPLETE KAWASAKI: FEVER 5 DAYS PLUS 2-3 CRITERIA; COMMON INFANTS MOST AT RISK CORONARY ANEURYSM; SUPPLEMENTAL LABORATORY CRITERIA AHA: CRP OVER 3 mg/dL; ESR OVER 40 mm/h; ALBUMIN UNDER 3 g/dL; ANEMIA FOR AGE; WBC OVER 15000; URINE 10 WBC/HPF; ALT ELEVATED; PLATELET OVER 450000 AFTER DAY 7; PHASES: ACUTE 1-2 WEEKS FEVER; SUBACUTE 2-8 WEEKS THROMBOCYTOSIS; CONVALESCENT RETURN NORMAL 6-8 WEEKS; ATYPICAL FEATURES: HYDROPIC GALLBLADDER; HEPATITIS; ARTHRITIS; UVEITIS; ASEPTIC MENINGITIS; URETHRITIS) | `text` |  |  |  |
| Kawasaki Disease — Diagnosis, Cardiac Complications, and Treatment | Diagnostic Criteria and Clinical Features | `kd_f2` | Treatment and Cardiac Monitoring | `select` |  |  |  |

### Kawasaki Disease Depth — `pediatrics_kawasaki_disease_depth_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Kawasaki Disease — Diagnosis, CAA Classification, IVIG, Resistance, and Long-Term Surveillance | Kawasaki Disease Diagnosis and Coronary Artery Aneurysm Classification | `kawasaki_overview` | Complete KD AHA 2004 Criteria (Fever >=5 Days Plus 4 of 5 Features), Incomplete KD Algorithm (CRP/ESR Plus Echo), and Giant Coronary Aneurysm Z>=10 Defining Feature (KAWASAKI DISEASE (KD): ACUTE FEBRILE VASCULITIS of medium-sized vessels; MOST COMMON ACQUIRED HEART DISEASE in children (developed countries); EPIDEMIOLOGY: peak 6-24 months; rare <3 months or >8 years; Japanese>Korean>Hawaiian>other; COMPLETE KD (AHA 2004 CRITERIA): FEVER >=5 DAYS + >=4 OF: 1) BILATERAL BULBAR CONJUNCTIVAL INJECTION (non-exudative; no discharge); 2) ORAL CHANGES: ERYTHEMA/CRACKING LIPS; STRAWBERRY TONGUE; erythema of oral mucosa; 3) CERVICAL LYMPHADENOPATHY: >=1 node >=1.5 cm (unilateral; anterior cervical); 4) POLYMORPHOUS RASH: maculopapular/morbilliform/erythema multiforme-like; truncal; 5) EXTREMITY CHANGES: erythema palms/soles; indurative edema hands/feet; PERIUNGUAL DESQUAMATION (late finding 2-3 weeks; alone does not diagnose acute KD); INCOMPLETE KD (ATYPICAL): fewer clinical criteria; INFANTS <6 months: incomplete presentation common; high aneurysm risk; FEVER + ONLY 2-3 FEATURES + ECHO or LABORATORY FINDINGS consistent; LABORATORY: ELEVATED ESR >=40 mm/h; CRP >=3 mg/dL; ANEMIA; LEUKOCYTOSIS; LOW ALBUMIN; ELEVATED ALT; STERILE PYURIA; ELEVATED PLATELETS (THROMBOCYTOSIS: appears week 2-3; >=450,000/microL; giant CAA risk); ECHO: CORONARY ARTERY ANEURYSM (CAA) or DILATION; CORONARY ARTERY Z-SCORE CLASSIFICATION (AHA 2017): NORMAL: z <2; DILATION: z 2-2.5; SMALL ANEURYSM: z 2.5-5; MEDIUM ANEURYSM: z 5-10; LARGE/GIANT ANEURYSM: z >=10 (HIGHEST THROMBOSIS RISK; WORST PROGNOSIS; CORONARY SURGERY risk); CORONARY ARTERIES AFFECTED: LMCA; LAD; RCA; LCX; rarely others; BILATERAL CAA in 15-25%; PATHOGENESIS: IMMUNE DYSREGULATION; T-CELL ACTIVATION; CYTOKINE CASCADE (TNF; IL-1; IL-6); ENDOTHELIAL INFLAMMATION + VASCULITIS; unknown infectious trigger; genetic susceptibility (ITPKC; FCGR2A; BLK); PHASES: ACUTE (1-2 weeks); SUBACUTE (2-4 weeks; thrombocytosis peaks); CONVALESCENT (6-8 weeks; labs normalize) | `text` |  |  |  |
| Kawasaki Disease — Diagnosis, CAA Classification, IVIG, Resistance, and Long-Term Surveillance | Kawasaki Disease Diagnosis and Coronary Artery Aneurysm Classification | `caa_surveillance` | Coronary Artery Aneurysm Long-Term Surveillance: Echo Intervals by Z-Score, Anticoagulation for Giant CAA, and Catheter-Based or CT Coronary Angiography in Older Children | `select` |  |  |  |
| Kawasaki Disease — Diagnosis, CAA Classification, IVIG, Resistance, and Long-Term Surveillance | Kawasaki Disease Acute Treatment and IVIG Resistance | `kawasaki_initial_tx` | High-Dose IVIG 2g/kg Single Infusion, Aspirin Regimen (Anti-Inflammatory then Antiplatelet), and Fever Response as Treatment Success Criterion (KD ACUTE TREATMENT: IVIG: INTRAVENOUS IMMUNOGLOBULIN 2 g/kg IV SINGLE INFUSION over 10-12 hours; MOST IMPORTANT TREATMENT; reduces CAA from 25% untreated to 3-5%; MECHANISM: unknown; immunomodulatory; Fc receptor blockade; T-cell regulation; B-cell suppression; ASPIRIN: ANTI-INFLAMMATORY DOSE: 30-50 mg/kg/day divided Q6h (high-dose) DURING ACUTE PHASE (until fever-free 48-72h); ANTIPLATELET DOSE: 3-5 mg/kg/day ONCE DAILY after afebrile (low-dose); CONTROVERSY: some centers use low-dose throughout; 80-100 mg/kg/day in some protocols; TREATMENT SUCCESS: FEVER RESOLVES within 24-48 HOURS of IVIG infusion; TREATMENT FAILURE: PERSISTENT OR RECRUDESCENT FEVER >=36 hours after IVIG completion (10-15% of patients); TIMING: OPTIMAL: day 5-10 of illness; BEFORE DAY 5: may increase resistance rate; can still treat if clear diagnosis; BEYOND DAY 10: treat if still febrile; CAN TREAT LATE if echo shows evolving CAA; IVIG-RELATED: ASEPTIC MENINGITIS (self-limited); HEMOLYTIC ANEMIA; TRANSFUSION REACTIONS; IgA DEFICIENCY: anaphylaxis risk (test first); LIVE VACCINES: defer 11 months after high-dose IVIG; IBUPROFEN AVOIDANCE: if on aspirin (competition for COX-1 binding); FEVER CURVE MONITORING: daily temp; define response vs. resistance; ECHO: AT DIAGNOSIS + 2 weeks + 6-8 weeks; if CAA detected, more frequent; KOBAYASHI SCORE: Japanese scoring system predicting IVIG RESISTANCE (pre-treatment); 7 variables; not widely validated outside Japan; EGAMI; SANO scores: similar Japan-specific tools | `text` |  |  |  |
| Kawasaki Disease — Diagnosis, CAA Classification, IVIG, Resistance, and Long-Term Surveillance | Kawasaki Disease Acute Treatment and IVIG Resistance | `ivig_resistance` | IVIG Resistance Treatment: Second IVIG Dose, Infliximab KD-1 RCT, Corticosteroids RAISE Trial, Cyclosporine, and Anakinra IL-1 Blockade for Refractory KD | `select` |  |  |  |

### Neonatal — `pediatrics_neonatal_assessment_cf`

Screen: 1 page(s) · 5 section(s) · 35 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Neonatal Assessment | Delivery and APGAR | `neo_ga_at_birth` | Gestational Age at Birth (weeks + days) | `text` |  |  |  |
| Neonatal Assessment | Delivery and APGAR | `neo_birth_weight` | Birth Weight (grams) | `number` |  |  |  |
| Neonatal Assessment | Delivery and APGAR | `neo_delivery_mode` | Delivery Mode | `select` |  |  |  |
| Neonatal Assessment | Delivery and APGAR | `neo_apgar_1min` | APGAR Score — 1 Minute | `number` |  |  |  |
| Neonatal Assessment | Delivery and APGAR | `neo_apgar_5min` | APGAR Score — 5 Minutes | `number` |  |  |  |
| Neonatal Assessment | Delivery and APGAR | `neo_apgar_10min` | APGAR Score — 10 Minutes (if indicated) | `number` |  |  |  |
| Neonatal Assessment | Delivery and APGAR | `neo_resuscitation` | Resuscitation Required | `select` |  |  |  |
| Neonatal Assessment | Delivery and APGAR | `neo_admission_location` | Admission Location | `select` |  |  |  |
| Neonatal Assessment | Respiratory Status | `neo_respiratory_status` | Respiratory Status | `select` |  |  |  |
| Neonatal Assessment | Respiratory Status | `neo_oxygen_support` | Oxygen Support | `select` |  |  |  |
| Neonatal Assessment | Respiratory Status | `neo_surfactant` | Surfactant Administered | `select` |  |  |  |
| Neonatal Assessment | Respiratory Status | `neo_betamethasone_antenatal` | Antenatal Steroids Received | `select` |  |  |  |
| Neonatal Assessment | Jaundice and Hypoglycemia | `neo_peak_bili` | Peak Total Bilirubin (mg/dL) | `number` |  |  |  |
| Neonatal Assessment | Jaundice and Hypoglycemia | `neo_bili_age` | Age at Peak Bilirubin (hours of life) | `text` |  |  |  |
| Neonatal Assessment | Jaundice and Hypoglycemia | `neo_phototherapy` | Phototherapy | `select` |  |  |  |
| Neonatal Assessment | Jaundice and Hypoglycemia | `neo_ivig_exchange` | IVIG or Exchange Transfusion | `select` |  |  |  |
| Neonatal Assessment | Jaundice and Hypoglycemia | `neo_coombs` | Direct Coombs Test | `select` |  |  |  |
| Neonatal Assessment | Jaundice and Hypoglycemia | `neo_glucose_screen` | Initial Glucose Screen (mg/dL) | `number` |  |  |  |
| Neonatal Assessment | Jaundice and Hypoglycemia | `neo_hypoglycemia_treatment` | Hypoglycemia Treatment | `select` |  |  |  |
| Neonatal Assessment | Infection Risk and Sepsis | `neo_gbs_status` | Maternal GBS Status | `select` |  |  |  |
| Neonatal Assessment | Infection Risk and Sepsis | `neo_rom_hours` | Duration ROM (hours) | `number` |  |  |  |
| Neonatal Assessment | Infection Risk and Sepsis | `neo_maternal_fever` | Maternal Intrapartum Fever | `select` |  |  |  |
| Neonatal Assessment | Infection Risk and Sepsis | `neo_sepsis_evaluation` | Sepsis Evaluation | `select` |  |  |  |
| Neonatal Assessment | Infection Risk and Sepsis | `neo_antibiotics` | Empiric Antibiotics | `select` |  |  |  |
| Neonatal Assessment | Infection Risk and Sepsis | `neo_culture_result` | Culture Results | `text` |  |  |  |
| Neonatal Assessment | Newborn Screening and Discharge | `neo_nbs_date` | Newborn Metabolic Screen Date | `date` |  |  |  |
| Neonatal Assessment | Newborn Screening and Discharge | `neo_nbs_result` | NBS Result | `select` |  |  |  |
| Neonatal Assessment | Newborn Screening and Discharge | `neo_hearing_screen` | Hearing Screen Result | `select` |  |  |  |
| Neonatal Assessment | Newborn Screening and Discharge | `neo_critical_chd` | Critical CHD Screen (Pulse Ox) | `select` |  |  |  |
| Neonatal Assessment | Newborn Screening and Discharge | `neo_hep_b_vaccine` | Hepatitis B Vaccine | `select` |  |  |  |
| Neonatal Assessment | Newborn Screening and Discharge | `neo_discharge_weight` | Discharge Weight (grams) | `number` |  |  |  |
| Neonatal Assessment | Newborn Screening and Discharge | `neo_pct_weight_loss` | Percent Weight Loss from Birth (%) | `number` |  |  |  |
| Neonatal Assessment | Newborn Screening and Discharge | `neo_feeding_method` | Feeding Method at Discharge | `select` |  |  |  |
| Neonatal Assessment | Newborn Screening and Discharge | `neo_followup_date` | Newborn Follow-up Appointment Date | `date` |  |  |  |
| Neonatal Assessment | Newborn Screening and Discharge | `neo_notes` | Additional Notes | `textarea` |  |  |  |

### Neonatal Jaundice — `pediatrics_neonatal_jaundice_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Neonatal Jaundice — Risk Assessment, Phototherapy, and Complications | Physiology, Causes, and Risk Factors | `nj_f1` | Neonatal Jaundice Evaluation: EPIDEMIOLOGY (60 pct TERM NEONATES; 80 pct PRETERM; MOST COMMON NEONATAL CONDITION REQUIRING MEDICAL ATTENTION; PHYSIOLOGIC JAUNDICE MOST COMMON; PATHOLOGIC JAUNDICE SUBSET REQUIRING INTERVENTION; BILIRUBIN PHYSIOLOGY (HEME CATABOLISM PRODUCES BILIRUBIN; NEONATES HIGH RBC TURNOVER; IMMATURE LIVER CONJUGATION GLUCURONYL TRANSFERASE; INDIRECT UNCONJUGATED BILIRUBIN LIPID-SOLUBLE CROSSES BBB; CONJUGATED DIRECT BILIRUBIN ALWAYS PATHOLOGIC; CLINICAL ASSESSMENT (CEPHALOCAUDAL PROGRESSION HEAD TO TOE; VISUAL ASSESSMENT UNRELIABLE; TRANSCUTANEOUS BILIRUBIN TCBILI SCREENING; SERUM TOTAL BILIRUBIN TSB CONFIRMS; HOUR-SPECIFIC NORMOGRAMS BHUTANI CURVE (RISK ZONES HIGH HIGH-INTERMEDIATE LOW-INTERMEDIATE LOW; PLOT TSB AGAINST HOURS OF LIFE; GREATER THAN 95TH PERCENTILE HIGH RISK; CAUSES PHYSIOLOGIC (PEAK DAYS 2-3 TERM DAYS 3-4 PRETERM; DECLINES BY DAY 5-7 TERM; BREASTFEEDING JAUNDICE: INADEQUATE INTAKE FIRST DAYS STARVATION; DIFFERENT FROM BREAST MILK JAUNDICE; CAUSES PATHOLOGIC (HEMOLYTIC CAUSES: ABO INCOMPATIBILITY MOST COMMON HEMOLYTIC; INDIRECT COOMBS DAT POSITIVE; RH INCOMPATIBILITY RARER MORE SEVERE; G6PD DEFICIENCY ENZYME DEFICIENCY; HEREDITARY SPHEROCYTOSIS; PYRUVATE KINASE DEFICIENCY; NON-HEMOLYTIC: INFECTIONS SEPSIS; CRIGLER-NAJJAR; GILBERT SYNDROME BENIGN; BREAST MILK JAUNDICE WEEK 2-3 PEAKS; DIRECT CONJUGATED HYPERBILIRUBINEMIA ALWAYS PATHOLOGIC (BILIARY ATRESIA MUST EXCLUDE; NEONATAL HEPATITIS; METABOLIC DISORDERS; KASAI PROCEDURE BILIARY ATRESIA BEFORE 60 DAYS LIFE) | `text` |  |  |  |
| Neonatal Jaundice — Risk Assessment, Phototherapy, and Complications | Physiology, Causes, and Risk Factors | `nj_f2` | Phototherapy, Exchange Transfusion, and Kernicterus | `select` |  |  |  |

### Neonatal NEC — `pediatrics_neonatal_nec_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Necrotizing Enterocolitis — Staging, Diagnosis, and Management | Bell Staging, Diagnosis, and Treatment | `nec_f1` | Neonatal NEC Evaluation: EPIDEMIOLOGY (MOST COMMON GI EMERGENCY Preterm Neonates; Incidence 1-3 Per 1000 Live Births; 7-10 pct VLBW Under 1500g Infants; Mortality 15-30 pct; PEAK AGE GA 28-32 Weeks; Rare Term Infants But Possible Congenital Heart Or Asphyxia; PATHOPHYSIOLOGY MULTIFACTORIAL: Premature Bowel Barrier Dysfunction; Microbial Dysbiosis; Formula Feeding Risk Higher Than Breast Milk; Mucosal Ischemia Reperfusion; Inflammatory Cascade TLR4 Signaling Epithelial Apoptosis; RISK FACTORS: Extreme Prematurity; Formula Over Breast Milk; Polycythemia; Perinatal Asphyxia; Intrauterine Growth Restriction IUGR; Congenital Heart Cyanotic; PRESENTATION: Abdominal DISTENSION Bilious Emesis; Bloody Stools; Temperature Instability; Lethargy Apnea; Metabolic Acidosis; Ileus; BELL STAGING MODIFIED WALSH KLIEGMAN: STAGE I SUSPECTED NEC (I-A Systemic Signs Mild; Temperature Instability Apnea; I-B Stage I Plus Gross Bloody Stool); STAGE II DEFINITE NEC (II-A Mildly Ill Absent Bowel Sounds Abdominal Tenderness; Radiograph Ileus Or PNEUMATOSIS INTESTINALIS PI Intramural Air; II-B Moderately Ill Mild Metabolic Acidosis Mild Thrombocytopenia; Radiograph PORTAL VENOUS GAS Plus PI); STAGE III ADVANCED NEC (III-A Severely Ill Hypotension Bradycardia Severe Apnea Metabolic And Respiratory Acidosis DIC Neutropenia; Intact Bowel Radiograph Ascites; III-B Stage III-A Plus Bowel PERFORATION Free Air Pneumoperitoneum; KEY XRAY SIGNS: Pneumatosis Intestinalis Intramural Bubbly Air Pathognomonic; Portal Venous Gas Liver Branches; Free Air Perforation = Emergency Surgery; Fixed Loop Same Loop Xray Multiple Views Necrosis; Diffuse Gasless Abdomen Ascites) | `text` |  |  |  |
| Necrotizing Enterocolitis — Staging, Diagnosis, and Management | Bell Staging, Diagnosis, and Treatment | `nec_f2` | Medical and Surgical Management | `select` |  |  |  |

### Neonatal Seizures — `pediatrics_neonatal_seizures_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Neonatal Seizures — Phenobarbital, LEV, aEEG, HIE, Pyridoxine | Neonatal Seizure Recognition and Classification | `neo_sz_class` | Neonatal Seizure Subtypes, Electroclinical Dissociation, and EEG-Based Classification (NEONATAL SEIZURE EPIDEMIOLOGY: 1-3.5/1000 live births; highest risk period for seizures in any age group; most common in first 3 days of life; CLINICAL SUBTYPES: FOCAL CLONIC: rhythmic jerking of one limb or face; most common type with EEG correlate; FOCAL TONIC: sustained posturing of one limb; MYOCLONIC: sudden brief jerks; multifocal or generalized; variable EEG correlate; SPASMS: flexion or extension; may be infantile spasms onset; SUBTLE SEIZURES: MOST COMMON in preterm; eye deviation; oral-buccal movements; apnea; cycling leg movements; high proportion are ELECTROGRAPHIC ONLY (no clinical correlate); ELECTROCLINICAL DISSOCIATION: phenomenon where clinical manifestations resolve but EEG seizures continue; DECOUPLING after treatment; clinical improvement without EEG improvement; EEG-BASED CLASSIFICATION (ILAE 2021): CLINICAL SEIZURES WITH EEG CORRELATE; CLINICAL SEIZURES WITHOUT EEG CORRELATE (behavioral/subcortical/jitteriness); ELECTROGRAPHIC-ONLY SEIZURES (EEG confirmed; no clinical); CONTINUOUS EEG MONITORING (cEEG): recommended for all neonates with seizures or risk; AMPLITUDE-INTEGRATED EEG (aEEG): trend display; detects status epilepticus; used at bedside; NEONATE-SPECIFIC: non-convulsive seizures VERY COMMON; ELECTROGRAPHIC STATUS EPILEPTICUS (ESE): >=30 min; or seizure burden >=50% of any 1-hour epoch; JITTERINESS vs. SEIZURE: jitteriness = stimulus-sensitive; suppressed by gentle restraint; no EEG correlate; regular rhythmic movements; seizures = not suppressible by restraint; often have EEG changes | `text` |  |  |  |
| Neonatal Seizures — Phenobarbital, LEV, aEEG, HIE, Pyridoxine | Neonatal Seizure Recognition and Classification | `etiology` | Neonatal Seizure Etiology — HIE, Stroke, Metabolic, Genetic | `select` |  |  |  |
| Neonatal Seizures — Phenobarbital, LEV, aEEG, HIE, Pyridoxine | Neonatal Seizure Pharmacotherapy | `pheno_lev` | Phenobarbital vs. Levetiracetam NEOLEV2 Trial and Treatment Algorithm (NEONATAL SEIZURE TREATMENT: FIRST-LINE: PHENOBARBITAL (PB): TRADITIONAL FIRST-LINE; dose 20 mg/kg IV bolus; additional 5-10 mg/kg IV boluses to max 40-60 mg/kg; SEIZURE FREEDOM: 43-57% with PB alone; MECHANISM: GABA-A potentiation; barbiturate; HALF-LIFE NEONATES: 100-150h (prolonged vs. adults); THERAPEUTIC LEVEL: 20-40 mcg/mL; SIDE EFFECTS: respiratory depression (monitor); sedation; hypotension; LONG-TERM CONCERN: apoptotic neurodegeneration (animal data; human significance unclear); LEVETIRACETAM (LEV): NEOLEV2 TRIAL (NEJM 2023): multicenter RCT; PB 20 mg/kg vs. LEV 60 mg/kg IV; PRIMARY ENDPOINT: seizure cessation within 5 min and no recurrence at 24h; RESULT: PB 80% seizure freedom vs. LEV 28% (p<0.0001); PB CLEARLY SUPERIOR; CONCLUSION: phenobarbital remains first-line; levetiracetam NOT equivalent to PB; DOSE: LEV 60-100 mg/kg IV; SAFETY PROFILE: respiratory depression less than PB; ROLE: second-line or adjunct; BENZODIAZEPINES (SECOND-LINE): LORAZEPAM 0.05-0.1 mg/kg IV or MIDAZOLAM; short-acting; useful for acute breakthrough; FOSPHENYTOIN: 20 mg PE/kg IV (alternative to PB in some centers); PHENYTOIN: not preferred neonates; LIDOCAINE: used in Europe; 2 mg/kg bolus; tachyarrhythmia risk; DO NOT COMBINE with phenytoin; PYRIDOXINE TRIAL: 100 mg IV x3 during EEG; BIOTINIDASE: start biotin empirically if suspected; BUMETANIDE: NKCC1 (Na-K-2Cl cotransporter-1) inhibitor; rationale (GABAergic excitation in neonates); NEMO trial: failed; hearing loss concern; TREATMENT GOALS: seizure burden <10 min/hour; prevent brain injury; DURATION OF THERAPY: typically 2-3 months; wean if EEG normalized; underlying etiology resolved | `text` |  |  |  |
| Neonatal Seizures — Phenobarbital, LEV, aEEG, HIE, Pyridoxine | Neonatal Seizure Pharmacotherapy | `hie_protocol` | HIE Cooling Protocol, MRI Timing, and Outcome Prediction | `select` |  |  |  |

### Newborn Exam — `newborn_exam_cf`

Screen: 1 page(s) · 4 section(s) · 24 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Newborn Physical Examination | Birth Information | `gestational_age` | Gestational Age (weeks) | `number` |  |  |  |
| Newborn Physical Examination | Birth Information | `birth_weight` | Birth Weight (grams) | `number` |  |  |  |
| Newborn Physical Examination | Birth Information | `birth_length` | Birth Length (cm) | `number` |  |  |  |
| Newborn Physical Examination | Birth Information | `head_circumference` | Head Circumference (cm) | `number` |  |  |  |
| Newborn Physical Examination | Birth Information | `apgar_1min` | APGAR at 1 minute (0-10) | `number` |  |  |  |
| Newborn Physical Examination | Birth Information | `apgar_5min` | APGAR at 5 minutes (0-10) | `number` |  |  |  |
| Newborn Physical Examination | Birth Information | `delivery_type` | Delivery Type | `select` |  |  |  |
| Newborn Physical Examination | Physical Examination | `skin` | Skin | `select` |  |  |  |
| Newborn Physical Examination | Physical Examination | `red_reflex` | Red reflex bilateral — present (absent → urgent ophthalmology) | `checkbox` |  |  |  |
| Newborn Physical Examination | Physical Examination | `palate_intact` | Palate intact (cleft palate excluded) | `checkbox` |  |  |  |
| Newborn Physical Examination | Physical Examination | `cardiovascular` | Cardiovascular | `select` |  |  |  |
| Newborn Physical Examination | Physical Examination | `respiratory` | Respiratory | `select` |  |  |  |
| Newborn Physical Examination | Physical Examination | `abdomen` | Abdomen / Umbilicus | `select` |  |  |  |
| Newborn Physical Examination | Physical Examination | `hips` | Hip Exam (Ortolani / Barlow) | `select` |  |  |  |
| Newborn Physical Examination | Physical Examination | `spine` | Spine intact — no sacral dimple with hair tuft / no visible defect | `checkbox` |  |  |  |
| Newborn Physical Examination | Newborn Screening | `newborn_screen_done` | Newborn state metabolic screen completed (heel stick — 24-48 hrs) | `checkbox` |  |  |  |
| Newborn Physical Examination | Newborn Screening | `cchd_screen` | CCHD Pulse Oximetry Screen (at ≥24 hrs) | `select` |  |  |  |
| Newborn Physical Examination | Newborn Screening | `hearing_screen` | Newborn Hearing Screen (AABR) | `select` |  |  |  |
| Newborn Physical Examination | Newborn Screening | `bili_checked` | Transcutaneous bilirubin (TcB) / total serum bilirubin (if jaundice) | `checkbox` |  |  |  |
| Newborn Physical Examination | Discharge Instructions | `feeding_type` | Feeding Method | `select` |  |  |  |
| Newborn Physical Examination | Discharge Instructions | `circumcision` | Circumcision (if male) | `select` |  |  |  |
| Newborn Physical Examination | Discharge Instructions | `hepatitis_b` | Hepatitis B vaccine given (if family consented) | `checkbox` |  |  |  |
| Newborn Physical Examination | Discharge Instructions | `followup_72hrs` | Follow-up appointment scheduled within 48-72 hours (AAP recommendation) | `checkbox` |  |  |  |
| Newborn Physical Examination | Discharge Instructions | `safe_sleep_counseled` | Safe sleep counseled (ABCs: Alone, Back, Crib — no soft bedding, smoking, co-sleeping) | `checkbox` |  |  |  |

### Newborn Nursery Assessment — `neonatology_newborn_assessment_cf`

Screen: 1 page(s) · 5 section(s) · 34 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Newborn Nursery Assessment | Birth Information | `nb_dob` | Date of Birth | `date` |  |  |  |
| Newborn Nursery Assessment | Birth Information | `nb_gestational_age` | Gestational Age at Delivery (weeks and days) | `text` |  |  |  |
| Newborn Nursery Assessment | Birth Information | `nb_birth_weight` | Birth Weight (grams) | `text` |  |  |  |
| Newborn Nursery Assessment | Birth Information | `nb_birth_length` | Birth Length (cm) | `text` |  |  |  |
| Newborn Nursery Assessment | Birth Information | `nb_hc` | Head Circumference at Birth (cm) | `text` |  |  |  |
| Newborn Nursery Assessment | Birth Information | `nb_delivery_type` | Delivery Type | `select` |  |  |  |
| Newborn Nursery Assessment | Birth Information | `nb_apgar_1min` | APGAR Score at 1 Minute (0-10) | `number` |  |  |  |
| Newborn Nursery Assessment | Birth Information | `nb_apgar_5min` | APGAR Score at 5 Minutes (0-10) | `number` |  |  |  |
| Newborn Nursery Assessment | Birth Information | `nb_apgar_10min` | APGAR Score at 10 Minutes (if 5-min below 7) | `text` |  |  |  |
| Newborn Nursery Assessment | Birth Information | `nb_resuscitation` | Delivery Room Resuscitation | `select` |  |  |  |
| Newborn Nursery Assessment | Maternal History and Risk Factors | `nb_maternal_gbs` | Maternal GBS Status | `select` |  |  |  |
| Newborn Nursery Assessment | Maternal History and Risk Factors | `nb_maternal_infections` | Maternal Infections or Exposures | `select` |  |  |  |
| Newborn Nursery Assessment | Maternal History and Risk Factors | `nb_maternal_meds` | Maternal Medications Affecting Newborn | `select` |  |  |  |
| Newborn Nursery Assessment | Maternal History and Risk Factors | `nb_maternal_dm` | Maternal Diabetes | `select` |  |  |  |
| Newborn Nursery Assessment | Newborn Physical Examination | `nb_vitals` | Vital Signs | `select` |  |  |  |
| Newborn Nursery Assessment | Newborn Physical Examination | `nb_general` | General Appearance | `select` |  |  |  |
| Newborn Nursery Assessment | Newborn Physical Examination | `nb_heent` | HEENT | `select` |  |  |  |
| Newborn Nursery Assessment | Newborn Physical Examination | `nb_cardiac` | Cardiovascular | `select` |  |  |  |
| Newborn Nursery Assessment | Newborn Physical Examination | `nb_abdomen` | Abdomen | `select` |  |  |  |
| Newborn Nursery Assessment | Newborn Physical Examination | `nb_hips` | Hip Examination (DDH Screen) | `select` |  |  |  |
| Newborn Nursery Assessment | Newborn Physical Examination | `nb_genitalia` | Genitalia | `select` |  |  |  |
| Newborn Nursery Assessment | Newborn Physical Examination | `nb_neuro` | Neurological | `select` |  |  |  |
| Newborn Nursery Assessment | Feeding and Jaundice | `nb_feeding_method` | Feeding Method | `select` |  |  |  |
| Newborn Nursery Assessment | Feeding and Jaundice | `nb_feeding_assessment` | Feeding Assessment | `select` |  |  |  |
| Newborn Nursery Assessment | Feeding and Jaundice | `nb_bilirubin` | Total Serum or Transcutaneous Bilirubin (mg/dL) and Age in Hours | `text` |  |  |  |
| Newborn Nursery Assessment | Feeding and Jaundice | `nb_jaundice_risk` | Jaundice Risk and Management | `select` |  |  |  |
| Newborn Nursery Assessment | Feeding and Jaundice | `nb_weight_change_pct` | Percent Weight Change from Birth Weight (%) | `text` |  |  |  |
| Newborn Nursery Assessment | Newborn Screening and Immunizations | `nb_metabolic_screen` | Newborn Metabolic Screen (NBS) | `select` |  |  |  |
| Newborn Nursery Assessment | Newborn Screening and Immunizations | `nb_hearing_screen` | Newborn Hearing Screen | `select` |  |  |  |
| Newborn Nursery Assessment | Newborn Screening and Immunizations | `nb_critical_chd_screen` | Critical CHD Pulse Oximetry Screen (at 24h or before discharge) | `select` |  |  |  |
| Newborn Nursery Assessment | Newborn Screening and Immunizations | `nb_hbv_vaccine` | Hepatitis B Vaccine | `select` |  |  |  |
| Newborn Nursery Assessment | Newborn Screening and Immunizations | `nb_discharge_plan` | Discharge Readiness | `select` |  |  |  |
| Newborn Nursery Assessment | Newborn Screening and Immunizations | `nb_followup` | Pediatrician Follow-Up Appointment | `select` |  |  |  |
| Newborn Nursery Assessment | Newborn Screening and Immunizations | `nb_notes` | Newborn Assessment Notes and Parent Education | `textarea` |  |  |  |

### Otitis Media — `pediatrics_otitis_media_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Otitis Media — AOM, OME, and Treatment | Diagnosis and Treatment | `om_f1` | Otitis Media Evaluation: EPIDEMIOLOGY (MOST COMMON REASON ANTIBIOTIC PRESCRIPTION IN CHILDREN; MOST CHILDREN 1+ EPISODE BY AGE 3; SECOND ONLY TO COMMON COLD In Pediatric Office Visits; PEAK AGE 6-18 MONTHS; INCIDENCE DECREASES After Age 6Y; RISK FACTORS: Daycare Attendance; Siblingss; Bottle Feeding Not Breastfed; Pacifier Use After 6M; Tobacco Smoke Exposure; Native American Alaska Native High Risk; Down Syndrome Cleft Palate Higher Risk; BACTERIOLOGY: STREPTOCOCCUS PNEUMONIAE 35 pct Most Common PCV13 Reduces; HAEMOPHILUS INFLUENZAE NON-TYPEABLE NTHi 30 pct; MORAXELLA CATARRHALIS 10-15 pct; VIRAL 25 pct RSV Rhinovirus Influenza; BETA-LACTAMASE PRODUCERS H. influenzae Moraxella; CLASSIFICATION: ACUTE OTITIS MEDIA AOM (ACUTE ONSET Symptoms Under 48H; MIDDLE EAR EFFUSION Tympanic Membrane Bulging Opacified Air-Fluid; SIGNS INFLAMMATION Erythema TM Or Otalgia Distinct; ACUTE CRITERIA ALL THREE: Moderate-Severe Bulging TM Any Age; OR Mild Bulging Plus Under 2Y Plus Bilateral; OPAQUE TM Purulent Otorrhea Not External; OTITIS MEDIA WITH EFFUSION OME GLUE EAR: Middle Ear Fluid WITHOUT Signs Acute Inflammation; Follows AOM Or Independent; Self-Limiting Most; 90 pct Resolve 3 Months; HEARING LOSS Main Concern OME; RECURRENT AOM: 3 Or More Episodes 6 Months Or 4 Or More 12 Months; CHRONIC SUPPURATIVE OTITIS MEDIA CSOM: Perforation Chronic Otorrhea Over 2W; DIAGNOSIS: PNEUMATIC OTOSCOPY GOLD STANDARD Mobility; TYMPANOMETRY Flat Type B Or C Negative Pressure; ACOUSTIC REFLECTOMETRY; TYMPANOCENTESIS Perforation Severe Or Immunocompromised; COMPLICATIONS (RARE): Mastoiditis; Meningitis; Facial Nerve Palsy; Lateral Sinus Thrombosis; Cholesteatoma; Intracranial Abscess; HEARING SCREEN All Established OME Over 3M) | `text` |  |  |  |
| Otitis Media — AOM, OME, and Treatment | Diagnosis and Treatment | `om_f2` | Antibiotic Treatment, Watch and Wait, and Prevention | `select` |  |  |  |

### Pediatric ADHD — `pediatrics_adhd_cf`

Screen: 1 page(s) · 4 section(s) · 28 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric ADHD Assessment and Management | Diagnosis and Presentation | `adhd_dsm_type` | ADHD DSM-5 Presentation Type | `select` |  |  |  |
| Pediatric ADHD Assessment and Management | Diagnosis and Presentation | `adhd_age_onset` | Age at Symptom Onset | `text` |  |  |  |
| Pediatric ADHD Assessment and Management | Diagnosis and Presentation | `adhd_age_diagnosis` | Age at Formal Diagnosis | `text` |  |  |  |
| Pediatric ADHD Assessment and Management | Diagnosis and Presentation | `adhd_severity` | Severity | `select` |  |  |  |
| Pediatric ADHD Assessment and Management | Diagnosis and Presentation | `adhd_settings_impaired` | Settings with Impairment | `select` |  |  |  |
| Pediatric ADHD Assessment and Management | Diagnosis and Presentation | `adhd_psychoeducational_testing` | Psychoeducational / Neuropsychological Testing | `select` |  |  |  |
| Pediatric ADHD Assessment and Management | Rating Scales and Comorbidities | `adhd_vanderbilt_parent` | Vanderbilt Parent Scale | `select` |  |  |  |
| Pediatric ADHD Assessment and Management | Rating Scales and Comorbidities | `adhd_vanderbilt_teacher` | Vanderbilt Teacher Scale | `select` |  |  |  |
| Pediatric ADHD Assessment and Management | Rating Scales and Comorbidities | `adhd_conners_score` | CONNERS Score (if used) | `text` |  |  |  |
| Pediatric ADHD Assessment and Management | Rating Scales and Comorbidities | `adhd_learning_disability` | Comorbid Learning Disability | `select` |  |  |  |
| Pediatric ADHD Assessment and Management | Rating Scales and Comorbidities | `adhd_anxiety` | Comorbid Anxiety | `select` |  |  |  |
| Pediatric ADHD Assessment and Management | Rating Scales and Comorbidities | `adhd_oppositional` | Comorbid ODD / Conduct Disorder | `select` |  |  |  |
| Pediatric ADHD Assessment and Management | Rating Scales and Comorbidities | `adhd_autism_spectrum` | Comorbid Autism Spectrum Disorder | `select` |  |  |  |
| Pediatric ADHD Assessment and Management | Rating Scales and Comorbidities | `adhd_sleep_issues` | Sleep Problems | `select` |  |  |  |
| Pediatric ADHD Assessment and Management | Treatment Plan | `adhd_medication_class` | Medication Class | `select` |  |  |  |
| Pediatric ADHD Assessment and Management | Treatment Plan | `adhd_current_med` | Current Medication and Dose | `text` |  |  |  |
| Pediatric ADHD Assessment and Management | Treatment Plan | `adhd_med_formulation` | Formulation | `select` |  |  |  |
| Pediatric ADHD Assessment and Management | Treatment Plan | `adhd_response` | Medication Response | `select` |  |  |  |
| Pediatric ADHD Assessment and Management | Treatment Plan | `adhd_side_effects` | Side Effects Reported | `textarea` |  |  |  |
| Pediatric ADHD Assessment and Management | Treatment Plan | `adhd_appetite_weight` | Appetite/Weight Impact (lbs, trend) | `text` |  |  |  |
| Pediatric ADHD Assessment and Management | Treatment Plan | `adhd_hr_bp` | Baseline HR and BP on stimulant | `text` |  |  |  |
| Pediatric ADHD Assessment and Management | Treatment Plan | `adhd_behavioral_therapy` | Behavioral Therapy | `select` |  |  |  |
| Pediatric ADHD Assessment and Management | School and Functional Outcomes | `adhd_504_iep` | 504 Plan or IEP | `select` |  |  |  |
| Pediatric ADHD Assessment and Management | School and Functional Outcomes | `adhd_accommodations` | Key Accommodations in Place | `textarea` |  |  |  |
| Pediatric ADHD Assessment and Management | School and Functional Outcomes | `adhd_grade_performance` | Academic Performance | `select` |  |  |  |
| Pediatric ADHD Assessment and Management | School and Functional Outcomes | `adhd_functional_impairment` | Key Functional Impairments to Target | `textarea` |  |  |  |
| Pediatric ADHD Assessment and Management | School and Functional Outcomes | `adhd_followup_interval` | Follow-up Interval | `select` |  |  |  |
| Pediatric ADHD Assessment and Management | School and Functional Outcomes | `adhd_notes` | Additional Notes | `textarea` |  |  |  |

### Pediatric ADHD Eval — `adhd_evaluation_pediatric_cf`

Screen: 1 page(s) · 4 section(s) · 17 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric ADHD Evaluation (DSM-5) | Presenting Concerns and History | `age_at_eval` | Age at Evaluation (years) | `number` |  |  |  |
| Pediatric ADHD Evaluation (DSM-5) | Presenting Concerns and History | `referral_source` | Referral Source | `select` |  |  |  |
| Pediatric ADHD Evaluation (DSM-5) | Presenting Concerns and History | `symptom_onset` | Symptom Onset (DSM-5 requires before age 12) | `select` |  |  |  |
| Pediatric ADHD Evaluation (DSM-5) | Presenting Concerns and History | `settings` | Settings Where Symptoms Present (home / school / peers) | `textarea` |  |  |  |
| Pediatric ADHD Evaluation (DSM-5) | Validated Rating Scales | `vanderbilt_parent` | Vanderbilt Parent Rating Scale — ADHD subscale (raw score) | `number` |  |  |  |
| Pediatric ADHD Evaluation (DSM-5) | Validated Rating Scales | `vanderbilt_teacher` | Vanderbilt Teacher Rating Scale — ADHD subscale (raw score) | `number` |  |  |  |
| Pediatric ADHD Evaluation (DSM-5) | Validated Rating Scales | `conners_score` | Conners' Rating Scale T-score (≥65 = significant) | `number` |  |  |  |
| Pediatric ADHD Evaluation (DSM-5) | Validated Rating Scales | `presentation` | ADHD Presentation (DSM-5) | `select` |  |  |  |
| Pediatric ADHD Evaluation (DSM-5) | Comorbidities and Differential | `anxiety_comorbid` | Anxiety (common comorbidity — treat first if severe) | `checkbox` |  |  |  |
| Pediatric ADHD Evaluation (DSM-5) | Comorbidities and Differential | `learning_disability` | Learning disability / dyslexia | `checkbox` |  |  |  |
| Pediatric ADHD Evaluation (DSM-5) | Comorbidities and Differential | `sleep_disorder` | Sleep disorder (poor sleep mimics ADHD) | `checkbox` |  |  |  |
| Pediatric ADHD Evaluation (DSM-5) | Comorbidities and Differential | `vision_hearing_checked` | Vision and hearing screened / normal | `checkbox` |  |  |  |
| Pediatric ADHD Evaluation (DSM-5) | Comorbidities and Differential | `lead_thyroid_checked` | Lead level / thyroid function checked (if indicated) | `checkbox` |  |  |  |
| Pediatric ADHD Evaluation (DSM-5) | Treatment Plan | `behavioral_therapy` | Parent behavior training / behavioral therapy first (preferred for <6 yr) | `checkbox` |  |  |  |
| Pediatric ADHD Evaluation (DSM-5) | Treatment Plan | `school_accommodations` | 504 / IEP accommodations requested | `checkbox` |  |  |  |
| Pediatric ADHD Evaluation (DSM-5) | Treatment Plan | `medication` | Medication (if pharmacotherapy chosen) | `select` |  |  |  |
| Pediatric ADHD Evaluation (DSM-5) | Treatment Plan | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Pediatric Asthma — `pediatric_asthma_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Asthma Management Visit | Asthma Control Assessment (GINA / NAEPP) | `acs_score` | Asthma Control Level | `select` |  |  |  |
| Pediatric Asthma Management Visit | Asthma Control Assessment (GINA / NAEPP) | `saba_uses_week` | SABA Uses per Week (goal ≤2) | `number` |  |  |  |
| Pediatric Asthma Management Visit | Asthma Control Assessment (GINA / NAEPP) | `nighttime_symptoms` | Nighttime Symptoms per Month (goal 0) | `number` |  |  |  |
| Pediatric Asthma Management Visit | Asthma Control Assessment (GINA / NAEPP) | `er_hospitalization` | ED visit or hospitalization for asthma in past year | `checkbox` |  |  |  |
| Pediatric Asthma Management Visit | Asthma Control Assessment (GINA / NAEPP) | `peak_flow_pct` | Peak Flow (% Personal Best — if ≥5 yr) | `number` |  |  |  |
| Pediatric Asthma Management Visit | Severity Classification (initial visit) / Step-Up | `step` | Current NAEPP Step | `select` |  |  |  |
| Pediatric Asthma Management Visit | Severity Classification (initial visit) / Step-Up | `ics_inhaler` | Current ICS Inhaler and Dose | `text` |  |  |  |
| Pediatric Asthma Management Visit | Severity Classification (initial visit) / Step-Up | `laba_add_on` | LABA add-on prescribed (only in combination with ICS — never LABA alone in asthma) | `checkbox` |  |  |  |
| Pediatric Asthma Management Visit | Severity Classification (initial visit) / Step-Up | `biologic` | Biologic Add-On (if severe uncontrolled, ≥6 yr) | `select` |  |  |  |
| Pediatric Asthma Management Visit | Asthma Action Plan | `action_plan_updated` | Written asthma action plan updated and given to family + school | `checkbox` |  |  |  |
| Pediatric Asthma Management Visit | Asthma Action Plan | `inhaler_technique_checked` | Inhaler technique observed and corrected | `checkbox` |  |  |  |
| Pediatric Asthma Management Visit | Asthma Action Plan | `spacer_used` | Spacer / valved holding chamber used with MDI | `checkbox` |  |  |  |
| Pediatric Asthma Management Visit | Asthma Action Plan | `trigger_avoidance` | Environmental Trigger Avoidance Plan (smoke, pets, mold, dust mites) | `textarea` |  |  |  |
| Pediatric Asthma Management Visit | Asthma Action Plan | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Pediatric Asthma — `pediatrics_asthma_cf`

Screen: 1 page(s) · 4 section(s) · 30 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Asthma Management | Asthma Classification and Severity | `asthma_severity` | Asthma Severity (initial classification) | `select` |  |  |  |
| Pediatric Asthma Management | Asthma Classification and Severity | `asthma_control` | Current Asthma Control | `select` |  |  |  |
| Pediatric Asthma Management | Asthma Classification and Severity | `asthma_act_score` | Childhood Asthma Control Test (C-ACT) Score | `number` |  |  |  |
| Pediatric Asthma Management | Asthma Classification and Severity | `asthma_gina_step` | Current GINA Treatment Step | `select` |  |  |  |
| Pediatric Asthma Management | Asthma Classification and Severity | `asthma_age_onset` | Age at Asthma Onset | `text` |  |  |  |
| Pediatric Asthma Management | Asthma Classification and Severity | `asthma_atopy_present` | Atopic Comorbidities | `select` |  |  |  |
| Pediatric Asthma Management | Lung Function and Triggers | `asthma_fev1_pct` | FEV1 (% predicted) | `number` |  |  |  |
| Pediatric Asthma Management | Lung Function and Triggers | `asthma_fev1_fvc` | FEV1/FVC Ratio | `number` |  |  |  |
| Pediatric Asthma Management | Lung Function and Triggers | `asthma_bronchodilator_response` | Bronchodilator Reversibility | `select` |  |  |  |
| Pediatric Asthma Management | Lung Function and Triggers | `asthma_peak_flow` | Peak Flow (L/min, % personal best) | `text` |  |  |  |
| Pediatric Asthma Management | Lung Function and Triggers | `asthma_triggers` | Identified Triggers (allergens, exercise, cold air, smoke, viral) | `textarea` |  |  |  |
| Pediatric Asthma Management | Lung Function and Triggers | `asthma_exercise_induced` | Exercise-Induced Bronchoconstriction (EIB) | `select` |  |  |  |
| Pediatric Asthma Management | Lung Function and Triggers | `asthma_allergen_testing` | Allergy Testing (skin prick or RAST) | `select` |  |  |  |
| Pediatric Asthma Management | Controller and Reliever Medications | `asthma_saba` | Short-Acting Beta Agonist (SABA) | `select` |  |  |  |
| Pediatric Asthma Management | Controller and Reliever Medications | `asthma_saba_frequency` | SABA Use Frequency | `select` |  |  |  |
| Pediatric Asthma Management | Controller and Reliever Medications | `asthma_ics` | Inhaled Corticosteroid (ICS) | `select` |  |  |  |
| Pediatric Asthma Management | Controller and Reliever Medications | `asthma_laba` | Long-Acting Beta Agonist (LABA - over 5 years) | `select` |  |  |  |
| Pediatric Asthma Management | Controller and Reliever Medications | `asthma_montelukast` | Montelukast (LTRA) | `select` |  |  |  |
| Pediatric Asthma Management | Controller and Reliever Medications | `asthma_biologic` | Biologic Agent (Step 5) | `select` |  |  |  |
| Pediatric Asthma Management | Controller and Reliever Medications | `asthma_inhaler_technique` | Inhaler Technique Assessment | `select` |  |  |  |
| Pediatric Asthma Management | Controller and Reliever Medications | `asthma_spacer_use` | Spacer / Valved Holding Chamber | `select` |  |  |  |
| Pediatric Asthma Management | Asthma Action Plan and School | `asthma_action_plan_given` | Written Asthma Action Plan | `select` |  |  |  |
| Pediatric Asthma Management | Asthma Action Plan and School | `asthma_school_plan` | School Asthma Action Plan | `select` |  |  |  |
| Pediatric Asthma Management | Asthma Action Plan and School | `asthma_ed_visits` | ED Visits for Asthma in Past 12 Months | `number` |  |  |  |
| Pediatric Asthma Management | Asthma Action Plan and School | `asthma_hospitalizations` | Hospitalizations for Asthma in Past 12 Months | `number` |  |  |  |
| Pediatric Asthma Management | Asthma Action Plan and School | `asthma_oral_steroid_courses` | Oral Steroid Courses in Past 12 Months | `number` |  |  |  |
| Pediatric Asthma Management | Asthma Action Plan and School | `asthma_missed_school_days` | School Days Missed Due to Asthma (past year) | `number` |  |  |  |
| Pediatric Asthma Management | Asthma Action Plan and School | `asthma_step_change` | Treatment Step Change Today | `select` |  |  |  |
| Pediatric Asthma Management | Asthma Action Plan and School | `asthma_pulm_referral` | Pulmonology / Allergy Referral | `select` |  |  |  |
| Pediatric Asthma Management | Asthma Action Plan and School | `asthma_notes` | Additional Notes | `textarea` |  |  |  |

### Pediatric Asthma — `pediatrics_acute_asthma_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Acute Asthma — Severity Assessment, Treatment, and Chronic Management | Severity Assessment and Acute Treatment | `pasta_f1` | Pediatric Asthma Evaluation: EPIDEMIOLOGY (6.5 MILLION US CHILDREN WITH ASTHMA; MOST COMMON CHRONIC DISEASE CHILDREN; 1 IN 12 CHILDREN; LEADING CAUSE SCHOOL ABSENTEEISM PEDIATRIC HOSPITALIZATION; DISPARITIES: AFRICAN AMERICAN PUERTO RICAN CHILDREN HIGHEST PREVALENCE MORTALITY; URBAN INDOOR ALLERGENS COCKROACH MOUSE; PATHOPHYSIOLOGY (AIRWAY INFLAMMATION; MUCUS PLUGGING; BRONCHOSPASM; REVERSIBLE AIRFLOW OBSTRUCTION; REMODELING CHRONIC UNTREATED; IgE-MEDIATED ALLERGIC MOST COMMON CHILDREN; TRIGGERS (VIRAL UPPER RESPIRATORY INFECTION MOST COMMON TRIGGER; ALLERGENS DUST MITES PET DANDER COCKROACH MOLD; EXERCISE-INDUCED BRONCHOSPASM; COLD AIR; TOBACCO SMOKE SECONDHAND; INDOOR AIR QUALITY; STRONG ODORS; EMOTIONAL STRESS; ASPIRIN NSAID SENSITIVE OLDER CHILDREN; SEVERITY CLASSIFICATION ACUTE (MILD: TALKING IN SENTENCES PEFR OVER 70 pct; MODERATE: TALKING IN PHRASES PEFR 40-70 pct; SEVERE: TALKING IN WORDS OR LESS PEFR UNDER 40 pct; LIFE-THREATENING: SILENT CHEST CYANOSIS ALTERED MENTAL STATUS; PEDIATRIC RESPIRATORY ASSESSMENT MEASURE PRAM; PULMONARY SCORE; PHYSICAL EXAM (RESPIRATORY RATE TACHYPNEA; ACCESSORY MUSCLES USE RETRACTIONS; NASAL FLARING; AUDIBLE WHEEZE Or SILENT CHEST SEVERE; PEAK EXPIRATORY FLOW RATE PEFR OVER 5 YEARS; SpO2 OXIMETRY) | `text` |  |  |  |
| Pediatric Acute Asthma — Severity Assessment, Treatment, and Chronic Management | Severity Assessment and Acute Treatment | `pasta_f2` | ED Management and Chronic Stepwise Therapy | `select` |  |  |  |

### Pediatric Asthma Action Plan — `pediatrics_asthma_action_plan_cf`

Screen: 1 page(s) · 3 section(s) · 18 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Asthma Action Plan and Severity Classification | Asthma Severity and Control | `asthma_age_group` | Age Group | `select` |  |  |  |
| Pediatric Asthma Action Plan and Severity Classification | Asthma Severity and Control | `asthma_severity` | Asthma Severity Classification (NAEPP / GINA) | `select` |  |  |  |
| Pediatric Asthma Action Plan and Severity Classification | Asthma Severity and Control | `asthma_control` | Current Asthma Control Status | `select` |  |  |  |
| Pediatric Asthma Action Plan and Severity Classification | Asthma Severity and Control | `asthma_act_score` | Asthma Control Test (ACT) Score — 25 = fully controlled; below 20 = not well controlled; below 15 = very poor control | `text` |  |  |  |
| Pediatric Asthma Action Plan and Severity Classification | Asthma Severity and Control | `asthma_er_visits` | ED Visits or Hospitalizations in Past Year (asthma-related) | `number` |  |  |  |
| Pediatric Asthma Action Plan and Severity Classification | Asthma Severity and Control | `asthma_oral_steroids` | Oral Steroid Courses in Past Year (more than 2 = risk factor for severe exacerbation) | `number` |  |  |  |
| Pediatric Asthma Action Plan and Severity Classification | Trigger Identification and Control | `asthma_triggers_identified` | Identified Triggers | `select` |  |  |  |
| Pediatric Asthma Action Plan and Severity Classification | Trigger Identification and Control | `asthma_allergy_testing` | Allergy Testing | `select` |  |  |  |
| Pediatric Asthma Action Plan and Severity Classification | Trigger Identification and Control | `asthma_environmental_control` | Environmental Control Measures (HEPA filters, allergen covers, no pets in bedroom, smoke-free home, roach control) | `textarea` |  |  |  |
| Pediatric Asthma Action Plan and Severity Classification | Action Plan and Medications | `asthma_rescue_saba` | Rescue SABA | `select` |  |  |  |
| Pediatric Asthma Action Plan and Severity Classification | Action Plan and Medications | `asthma_controller_ics` | Controller Inhaled Corticosteroid (ICS) | `select` |  |  |  |
| Pediatric Asthma Action Plan and Severity Classification | Action Plan and Medications | `asthma_add_on` | Add-On Controller Therapy (Step 3-6) | `select` |  |  |  |
| Pediatric Asthma Action Plan and Severity Classification | Action Plan and Medications | `asthma_spirometry` | Spirometry Results | `select` |  |  |  |
| Pediatric Asthma Action Plan and Severity Classification | Action Plan and Medications | `asthma_green_zone` | Green Zone Instructions (doing well — continue controller medications daily; use rescue SABA only as needed) | `textarea` |  |  |  |
| Pediatric Asthma Action Plan and Severity Classification | Action Plan and Medications | `asthma_yellow_zone` | Yellow Zone Instructions (caution — peak flow 50-79% personal best; start albuterol, continue controller, call doctor if not improving in 24h) | `textarea` |  |  |  |
| Pediatric Asthma Action Plan and Severity Classification | Action Plan and Medications | `asthma_red_zone` | Red Zone Instructions (emergency — peak flow below 50%, severe difficulty breathing; albuterol NOW, call 911 or go to ED immediately) | `textarea` |  |  |  |
| Pediatric Asthma Action Plan and Severity Classification | Action Plan and Medications | `asthma_school_plan` | School Asthma Action Plan Provided | `select` |  |  |  |
| Pediatric Asthma Action Plan and Severity Classification | Action Plan and Medications | `asthma_notes` | Asthma Management Notes | `textarea` |  |  |  |

### Pediatric Asthma Exacerbation — `pediatrics_asthma_exacerbation_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Asthma Exacerbation — Severity and ED Treatment | Exacerbation Severity Assessment | `pefr` | PEFR (% predicted; if ≥5 years and cooperative; mild >70%; moderate 40-70%; severe <40%; ≥5 years post-bronchodilator response; use personal best if known; PEFR not required if unable to perform; SpO2 and symptoms guide severity below 5 years) | `number` |  |  |  |
| Pediatric Asthma Exacerbation — Severity and ED Treatment | Exacerbation Severity Assessment | `severity_class` | NAEPP Severity Classification | `select` |  |  |  |
| Pediatric Asthma Exacerbation — Severity and ED Treatment | Treatment and Discharge Planning | `discharge_criteria` | Discharge Criteria (PEFR ≥70% predicted post-treatment; SpO2 ≥95% on room air; minimal/no dyspnea or wheezing; tolerating PO; adequate home support; reliable follow-up; prescriptions: albuterol MDI 4-8 puffs Q4-6h x 5 days; oral prednisolone 1-2 mg/kg/day x 5 days (max 40 mg); continue ICS; step-up if frequent exacerbations; written asthma action plan; educate: trigger avoidance, proper inhaler technique, when to return to ED) | `text` |  |  |  |
| Pediatric Asthma Exacerbation — Severity and ED Treatment | Treatment and Discharge Planning | `controller_stepup` | Controller Therapy Step-Up | `select` |  |  |  |

### Pediatric Behavioral — `pediatric_behavioral_health_cf`

Screen: 1 page(s) · 2 section(s) · 8 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Behavioral Health Screen | Screening Results | `phq_a_score` | PHQ-A Score | `number` |  |  |  |
| Behavioral Health Screen | Screening Results | `phq_a_interpretation` | PHQ-A Interpretation | `select` |  |  |  |
| Behavioral Health Screen | Screening Results | `gad7_score` | GAD-7 Score | `number` |  |  |  |
| Behavioral Health Screen | Screening Results | `gad7_interpretation` | GAD-7 Interpretation | `select` |  |  |  |
| Behavioral Health Screen | Behavioral Concerns | `safety_screen` | Safety Screen (Suicidality) | `select` |  |  |  |
| Behavioral Health Screen | Behavioral Concerns | `safety_plan_in_place` | Safety plan in place | `checkbox` |  |  |  |
| Behavioral Health Screen | Behavioral Concerns | `referral_made` | Mental health referral made | `checkbox` |  |  |  |
| Behavioral Health Screen | Behavioral Concerns | `plan` | Assessment and Plan | `textarea` |  |  |  |

### Pediatric Epilepsy — `pediatrics_epilepsy_cf`

Screen: 1 page(s) · 4 section(s) · 25 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Epilepsy Management | Diagnosis and Seizure Classification | `ep_epilepsy_syndrome` | Epilepsy Syndrome | `select` |  |  |  |
| Pediatric Epilepsy Management | Diagnosis and Seizure Classification | `ep_seizure_types` | Seizure Types Present (list all) | `textarea` |  |  |  |
| Pediatric Epilepsy Management | Diagnosis and Seizure Classification | `ep_age_onset` | Age at First Seizure | `text` |  |  |  |
| Pediatric Epilepsy Management | Diagnosis and Seizure Classification | `ep_etiology` | Etiology | `select` |  |  |  |
| Pediatric Epilepsy Management | Diagnosis and Seizure Classification | `ep_gene_result` | Genetic Panel Result (if done) | `text` |  |  |  |
| Pediatric Epilepsy Management | Diagnosis and Seizure Classification | `ep_drug_resistant` | Drug-Resistant Epilepsy (failed 2 or more appropriate ASMs) | `select` |  |  |  |
| Pediatric Epilepsy Management | Diagnostic Workup | `ep_eeg_result` | EEG Result | `select` |  |  |  |
| Pediatric Epilepsy Management | Diagnostic Workup | `ep_mri_result` | Brain MRI Result | `select` |  |  |  |
| Pediatric Epilepsy Management | Diagnostic Workup | `ep_metabolic_workup` | Metabolic/Lab Workup Result | `text` |  |  |  |
| Pediatric Epilepsy Management | Diagnostic Workup | `ep_csf_result` | CSF Analysis Result (if done) | `text` |  |  |  |
| Pediatric Epilepsy Management | Anti-Seizure Medications (ASM) | `ep_current_asm_1` | ASM #1 (name, dose, frequency) | `text` |  |  |  |
| Pediatric Epilepsy Management | Anti-Seizure Medications (ASM) | `ep_current_asm_2` | ASM #2 (if on polytherapy) | `text` |  |  |  |
| Pediatric Epilepsy Management | Anti-Seizure Medications (ASM) | `ep_current_asm_3` | ASM #3 (if on polytherapy) | `text` |  |  |  |
| Pediatric Epilepsy Management | Anti-Seizure Medications (ASM) | `ep_asm_side_effects` | ASM Side Effects Reported | `textarea` |  |  |  |
| Pediatric Epilepsy Management | Anti-Seizure Medications (ASM) | `ep_seizure_free_months` | Months Seizure-Free on Current Regimen | `number` |  |  |  |
| Pediatric Epilepsy Management | Anti-Seizure Medications (ASM) | `ep_last_seizure_date` | Date of Most Recent Seizure | `date` |  |  |  |
| Pediatric Epilepsy Management | Anti-Seizure Medications (ASM) | `ep_rescue_medication` | Rescue Medication at Home | `select` |  |  |  |
| Pediatric Epilepsy Management | Anti-Seizure Medications (ASM) | `ep_valproate_monitoring` | Valproate Level / LFT Monitoring | `select` |  |  |  |
| Pediatric Epilepsy Management | Alternative Therapies and Restrictions | `ep_ketogenic_diet` | Ketogenic Diet | `select` |  |  |  |
| Pediatric Epilepsy Management | Alternative Therapies and Restrictions | `ep_vns_therapy` | Vagus Nerve Stimulator (VNS) | `select` |  |  |  |
| Pediatric Epilepsy Management | Alternative Therapies and Restrictions | `ep_surgery_evaluation` | Epilepsy Surgery Evaluation | `select` |  |  |  |
| Pediatric Epilepsy Management | Alternative Therapies and Restrictions | `ep_sports_restrictions` | Sports and Activity Restrictions | `select` |  |  |  |
| Pediatric Epilepsy Management | Alternative Therapies and Restrictions | `ep_school_accommodations` | School Seizure Action Plan | `select` |  |  |  |
| Pediatric Epilepsy Management | Alternative Therapies and Restrictions | `ep_neurology_followup` | Pediatric Neurology Follow-up | `text` |  |  |  |
| Pediatric Epilepsy Management | Alternative Therapies and Restrictions | `ep_notes` | Additional Notes | `textarea` |  |  |  |

### Pediatric Epilepsy — `pediatrics_seizures_epilepsy_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Seizures and Epilepsy — Diagnosis, Syndromes, and Treatment | Seizure Classification and Common Syndromes | `pse_f1` | Pediatric Seizures Evaluation: EPIDEMIOLOGY (1 IN 26 PERSONS LIFETIME EPILEPSY; 150000 NEW CASES US ANNUALLY; HIGHEST INCIDENCE UNDER 2 AND OVER 65; MOST COMMON NEUROLOGICAL DISORDER CHILDREN; ILAE 2017 CLASSIFICATION (FOCAL SEIZURES: UNILATERAL HEMISPHERE ORIGIN; FOCAL AWARE CONSCIOUSNESS PRESERVED; FOCAL IMPAIRED AWARENESS; FOCAL TO BILATERAL TONIC-CLONIC; GENERALIZED SEIZURES: BOTH HEMISPHERES; ABSENCE ATONIC MYOCLONIC TONIC TONIC-CLONIC; UNKNOWN ONSET; PEDIATRIC EPILEPSY SYNDROMES (INFANTILE SPASMS WEST SYNDROME (UNDER 1 YEAR; SALAAM ATTACKS SUDDEN FLEXION EXTENSION; EEG HYPSARRHYTHMIA CHAOTIC HIGH AMPLITUDE; VIGABATRIN ACTH FIRST-LINE; POOR NEURODEVELOPMENTAL PROGNOSIS MANY; DRAVET SYNDROME (SCN1A GENE MUTATION; FEBRILE PROLONGED SEIZURES FIRST YEAR; PROGRESSIVE DRUG-RESISTANT EPILEPSY; VALPROATE CLOBAZAM FENFLURAMINE STIRIPENTOL; AVOID LAMOTRIGINE CARBAMAZEPINE WORSEN; LENNOX-GASTAUT SYNDROME (MULTIPLE SEIZURE TYPES; EEG SLOW SPIKE-WAVE; ATONIC DROPS; SEVERE INTELLECTUAL DISABILITY; VALPROATE CLOBAZAM LAMOTRIGINE FELBAMATE TOPIRAMATE RUFINAMIDE; CHILDHOOD ABSENCE EPILEPSY CAE (4-8 YEARS PEAK; FREQUENT STARE EPISODES 10-30 SEC; EEG 3 Hz SPIKE-WAVE; ETHOSUXIMIDE FIRST-LINE; VALPROATE LAMOTRIGINE; REMISSION 70 pct; JUVENILE MYOCLONIC EPILEPSY JME (ADOLESCENCE ONSET; MORNING MYOCLONIC JERKS TONIC-CLONIC; VALPROATE LEVETIRACETAM LAMOTRIGINE; LIFELONG THERAPY OFTEN; ROLANDIC EPILEPSY BECTS (5-10 YEARS FACIAL TWITCHING SLEEP; EEG CENTROTEMPORAL SPIKES; BENIGN SELF-LIMITING) | `text` |  |  |  |
| Pediatric Seizures and Epilepsy — Diagnosis, Syndromes, and Treatment | Seizure Classification and Common Syndromes | `pse_f2` | Febrile Seizures, ASMs, and Status Epilepticus | `select` |  |  |  |

### Pediatric Failure to Thrive — `pediatric_failure_to_thrive_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Failure to Thrive Evaluation | Patient & Growth Parameters | `patientId` | Patient | `typeahead` | Y |  |  |
| Pediatric Failure to Thrive Evaluation | Patient & Growth Parameters | `visitDate` | Visit Date | `date` | Y |  |  |
| Pediatric Failure to Thrive Evaluation | Patient & Growth Parameters | `provider` | Pediatrician / Pediatric Gastroenterologist | `typeahead` | Y |  |  |
| Pediatric Failure to Thrive Evaluation | Patient & Growth Parameters | `weightKg` | Weight (kg) | `number` | Y |  |  |
| Pediatric Failure to Thrive Evaluation | Patient & Growth Parameters | `heightCm` | Height / Length (cm) | `number` | Y |  |  |
| Pediatric Failure to Thrive Evaluation | Patient & Growth Parameters | `headCircCm` | Head Circumference (cm, if < 3 years) | `number` |  |  |  |
| Pediatric Failure to Thrive Evaluation | Patient & Growth Parameters | `weightPercentile` | Weight-for-Age Percentile (WHO/CDC) | `number` |  |  |  |
| Pediatric Failure to Thrive Evaluation | Patient & Growth Parameters | `heightPercentile` | Height-for-Age Percentile | `number` |  |  |  |
| Pediatric Failure to Thrive Evaluation | Patient & Growth Parameters | `weightHeightPercentile` | Weight-for-Length/Height Percentile | `number` |  |  |  |
| Pediatric Failure to Thrive Evaluation | Patient & Growth Parameters | `fttDefinition` | FTT Definition Met | `select` | Y |  |  |
| Pediatric Failure to Thrive Evaluation | Etiology Workup | `etiologyCategory` | Suspected FTT Category | `select` | Y |  |  |
| Pediatric Failure to Thrive Evaluation | Etiology Workup | `dietaryHistory` | Dietary History (24-48h Recall) | `textarea` | Y |  |  |
| Pediatric Failure to Thrive Evaluation | Etiology Workup | `medicalWorkup` | Medical Workup | `textarea` | Y |  |  |
| Pediatric Failure to Thrive Evaluation | Management Plan | `plan` | Assessment & Management Plan | `textarea` | Y |  |  |

### Pediatric Growth — `pediatric_growth_cf`

Screen: 1 page(s) · 3 section(s) · 11 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Growth Assessment | Measurements | `weight_kg` | Weight (kg) | `number` |  |  |  |
| Growth Assessment | Measurements | `height_cm` | Height (cm) | `number` |  |  |  |
| Growth Assessment | Measurements | `head_circumference` | Head Circumference (cm) | `number` |  |  |  |
| Growth Assessment | Measurements | `bmi` | BMI | `computed` |  |  |  |
| Growth Assessment | Percentiles | `weight_percentile` | Weight Percentile | `text` |  |  |  |
| Growth Assessment | Percentiles | `height_percentile` | Height Percentile | `text` |  |  |  |
| Growth Assessment | Percentiles | `bmi_percentile` | BMI Percentile | `text` |  |  |  |
| Growth Assessment | Percentiles | `hc_percentile` | Head Circumference Percentile | `text` |  |  |  |
| Growth Assessment | Growth Concerns | `growth_velocity` | Growth Velocity | `select` |  |  |  |
| Growth Assessment | Growth Concerns | `concerns` | Growth concern identified | `checkbox` |  |  |  |
| Growth Assessment | Growth Concerns | `growth_notes` | Growth Notes | `textarea` |  |  |  |

### Pediatric Nutrition — `pediatric_nutrition_cf`

Screen: 1 page(s) · 2 section(s) · 9 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Nutrition Assessment | Feeding History | `feeding_method` | Primary Feeding Method | `select` |  |  |  |
| Nutrition Assessment | Feeding History | `feeding_frequency` | Feeding Frequency | `text` |  |  |  |
| Nutrition Assessment | Feeding History | `appetite` | Appetite | `select` |  |  |  |
| Nutrition Assessment | Feeding History | `texture_stage` | Food Texture/Stage | `text` |  |  |  |
| Nutrition Assessment | Dietary Assessment | `variety_adequate` | Adequate dietary variety | `checkbox` |  |  |  |
| Nutrition Assessment | Dietary Assessment | `iron_sources` | Adequate iron sources | `checkbox` |  |  |  |
| Nutrition Assessment | Dietary Assessment | `calcium_sources` | Adequate calcium sources | `checkbox` |  |  |  |
| Nutrition Assessment | Dietary Assessment | `concerns` | Nutritional Concerns | `textarea` |  |  |  |
| Nutrition Assessment | Dietary Assessment | `recommendations` | Dietary Recommendations | `textarea` |  |  |  |

### Pediatric Obesity — `pediatric_obesity_cf`

Screen: 1 page(s) · 3 section(s) · 19 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Overweight / Obesity Visit (AAP 2023) | Biometrics | `weight_kg` | Weight (kg) | `number` |  |  |  |
| Pediatric Overweight / Obesity Visit (AAP 2023) | Biometrics | `height_cm` | Height (cm) | `number` |  |  |  |
| Pediatric Overweight / Obesity Visit (AAP 2023) | Biometrics | `bmi` | BMI (kg/m²) | `number` |  |  |  |
| Pediatric Overweight / Obesity Visit (AAP 2023) | Biometrics | `bmi_percentile` | BMI Percentile for Age and Sex | `number` |  |  |  |
| Pediatric Overweight / Obesity Visit (AAP 2023) | Biometrics | `bmi_category` | Weight Category (CDC 2022) | `select` |  |  |  |
| Pediatric Overweight / Obesity Visit (AAP 2023) | Biometrics | `bp` | BP (compare to age/sex/height percentile chart) | `text` |  |  |  |
| Pediatric Overweight / Obesity Visit (AAP 2023) | Comorbidity Screening | `fasting_glucose` | Fasting Glucose (mg/dL — prediabetes ≥100) | `number` |  |  |  |
| Pediatric Overweight / Obesity Visit (AAP 2023) | Comorbidity Screening | `hba1c` | HbA1c (%) | `number` |  |  |  |
| Pediatric Overweight / Obesity Visit (AAP 2023) | Comorbidity Screening | `ast` | AST (U/L — MASLD screen) | `number` |  |  |  |
| Pediatric Overweight / Obesity Visit (AAP 2023) | Comorbidity Screening | `alt` | ALT (U/L — MASLD screen; elevated if >1× ULN) | `number` |  |  |  |
| Pediatric Overweight / Obesity Visit (AAP 2023) | Comorbidity Screening | `lipid_panel` | Fasting lipid panel obtained | `checkbox` |  |  |  |
| Pediatric Overweight / Obesity Visit (AAP 2023) | Comorbidity Screening | `sleep_apnea_screen` | OSA screening questionnaire (PSQ-SA) / referral to sleep study | `checkbox` |  |  |  |
| Pediatric Overweight / Obesity Visit (AAP 2023) | Comorbidity Screening | `orthopedic_concerns` | Orthopedic concern (SCFE / Blount disease — check gait) | `checkbox` |  |  |  |
| Pediatric Overweight / Obesity Visit (AAP 2023) | Treatment Plan (AAP 2023 — Intensive Behavioral Health Treatment first) | `ibh_referral` | Intensive behavioral health treatment program referral (≥26 hrs/year — AAP first-line for all obesity) | `checkbox` |  |  |  |
| Pediatric Overweight / Obesity Visit (AAP 2023) | Treatment Plan (AAP 2023 — Intensive Behavioral Health Treatment first) | `dietary_counseling` | Dietary Counseling Provided (limit SSBs / fast food, family meals, balanced MyPlate) | `textarea` |  |  |  |
| Pediatric Overweight / Obesity Visit (AAP 2023) | Treatment Plan (AAP 2023 — Intensive Behavioral Health Treatment first) | `physical_activity` | Physical Activity Goal (60 min/day moderate-vigorous; screen time <2 hr/day) | `textarea` |  |  |  |
| Pediatric Overweight / Obesity Visit (AAP 2023) | Treatment Plan (AAP 2023 — Intensive Behavioral Health Treatment first) | `medication` | Pharmacotherapy (if ≥12 yr with class 2+ obesity or comorbidities) | `select` |  |  |  |
| Pediatric Overweight / Obesity Visit (AAP 2023) | Treatment Plan (AAP 2023 — Intensive Behavioral Health Treatment first) | `bariatric_referral` | Bariatric surgery referral (class 3 / severe comorbidities unresponsive to IBH; adolescent-specific program) | `checkbox` |  |  |  |
| Pediatric Overweight / Obesity Visit (AAP 2023) | Treatment Plan (AAP 2023 — Intensive Behavioral Health Treatment first) | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Pediatric Sepsis — `pediatrics_sepsis_shock_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Sepsis and Shock — Recognition, Resuscitation, and Antibiotic Therapy | Definition, Recognition, and Etiology | `psep_f1` | Pediatric Sepsis Evaluation: EPIDEMIOLOGY (75000 PEDIATRIC SEPSIS CASES US ANNUALLY; 7200 DEATHS; INCIDENCE INCREASING; MORTALITY 10-20 pct; NEONATES AND IMMUNOCOMPROMISED HIGHEST RISK; DEFINITIONS PEDIATRIC SEPSIS (SEPSIS: LIFE-THREATENING ORGAN DYSFUNCTION CAUSED BY DYSREGULATED HOST RESPONSE TO INFECTION; PHOENIX SEPSIS CRITERIA NEW 2024; PRIOR SIRS-BASED DEFINITION PEDIATRIC OLDER; SIRS IN CHILDREN (TWO OR MORE: TEMPERATURE OVER 38.5 Or UNDER 36C; HEART RATE ABOVE AGE-APPROPRIATE; RESPIRATORY RATE ABOVE AGE-APPROPRIATE; WBC ABNORMAL FOR AGE; SEPTIC SHOCK: SEPSIS WITH CARDIOVASCULAR DYSFUNCTION REQUIRING FLUID AND VASOPRESSOR; COMMON CAUSES BY AGE (NEONATES UNDER 28 DAYS: GBS B STREPTOCOCCUS; E COLI; LISTERIA; HERPES SIMPLEX; INFANTS 1-3 MONTHS: GBS GRAM NEGATIVES STREP PNEUMONIAE; OLDER INFANTS CHILDREN: STREP PNEUMO MOST COMMON COMMUNITY; N. MENINGITIDIS VACCINE-PREVENTABLE; H. INFLUENZAE B VACCINE-PREVENTABLE; STAPHYLOCOCCUS AUREUS MRSA; GRAM NEGATIVES UTI SOURCE; VIRAL: INFLUENZA RSV ENTEROVIRUS SEVERE YOUNG; IMMUNOCOMPROMISED: GRAM NEGATIVE FUNGAL VIRAL; CLINICAL RECOGNITION (VITAL SIGN ALERTS AGE-APPROPRIATE THRESHOLDS; INFANTS POOR FEEDING HYPOTONIA BULGING FONTANELLE RASH; OLDER CHILDREN FEVER CHILLS ALTERED MENTAL STATUS; PETECHIAE PURPURA MENINGOCOCCEMIA EMERGENCY; CAPILLARY REFILL OVER 2 SECONDS COOL EXTREMITIES; HYPOTENSION LATE SIGN PEDIATRICS; LABS: CBC WITH DIFFERENTIAL; CMP LACTATE; BLOOD CULTURES 2 SETS; URINALYSIS CULTURE LUMBAR PUNCTURE) | `text` |  |  |  |
| Pediatric Sepsis and Shock — Recognition, Resuscitation, and Antibiotic Therapy | Definition, Recognition, and Etiology | `psep_f2` | Resuscitation, Antibiotics, and Vasopressors | `select` |  |  |  |

### Pediatric T1D — `pediatrics_type1_diabetes_cf`

Screen: 1 page(s) · 2 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Type 1 Diabetes: Management and Follow-Up | Glycemic Targets and Technology | `p1d_hba1c` | HbA1c (%) — ADA 2024 target below 7.0% for most youth; individualize; below 7.5% for high hypoglycemia unawareness risk; document trend and age-adjusted goals; HbA1c may underestimate average glucose if high TIR (CGM preferred to assess glycemia) | `text` |  |  |  |
| Pediatric Type 1 Diabetes: Management and Follow-Up | Glycemic Targets and Technology | `p1d_tir` | Time in Range (TIR) % — CGM-based; TIR 70-180 mg/dL target above 70%; Time Below Range (TBR below 70 mg/dL) target below 4%; TBR below 54 mg/dL target below 1%; Time Above Range (TAR above 180) below 25%; TIR above 70% correlates with HbA1c below 7% | `text` |  |  |  |
| Pediatric Type 1 Diabetes: Management and Follow-Up | Glycemic Targets and Technology | `p1d_cgm` | CGM Device and Status | `select` |  |  |  |
| Pediatric Type 1 Diabetes: Management and Follow-Up | Glycemic Targets and Technology | `p1d_insulin_delivery` | Insulin Delivery Method | `select` |  |  |  |
| Pediatric Type 1 Diabetes: Management and Follow-Up | Glycemic Targets and Technology | `p1d_insulin_ratios` | Insulin-to-Carb Ratio (ICR), Correction/Sensitivity Factor, Basal Rates — document current settings and most recent adjustment date; ratio requirements increase during puberty (insulin resistance); dawn phenomenon; exercise effect on insulin needs | `text` |  |  |  |
| Pediatric Type 1 Diabetes: Management and Follow-Up | Hypoglycemia, DKA, and Complication Screening | `p1d_hypoglycemia` | Hypoglycemia Assessment | `select` |  |  |  |
| Pediatric Type 1 Diabetes: Management and Follow-Up | Hypoglycemia, DKA, and Complication Screening | `p1d_dka_history` | DKA History and Prevention | `select` |  |  |  |
| Pediatric Type 1 Diabetes: Management and Follow-Up | Hypoglycemia, DKA, and Complication Screening | `p1d_complication_screen` | Annual Complication Screening (ADA) | `select` |  |  |  |
| Pediatric Type 1 Diabetes: Management and Follow-Up | Hypoglycemia, DKA, and Complication Screening | `p1d_autoimmune` | Associated Autoimmune Conditions | `select` |  |  |  |
| Pediatric Type 1 Diabetes: Management and Follow-Up | Hypoglycemia, DKA, and Complication Screening | `p1d_psychosocial` | Psychosocial and School Assessment | `select` |  |  |  |
| Pediatric Type 1 Diabetes: Management and Follow-Up | Hypoglycemia, DKA, and Complication Screening | `p1d_school_plan` | School Diabetes Management Plan | `select` |  |  |  |
| Pediatric Type 1 Diabetes: Management and Follow-Up | Hypoglycemia, DKA, and Complication Screening | `p1d_transition` | Transition Planning (Adolescents) | `select` |  |  |  |
| Pediatric Type 1 Diabetes: Management and Follow-Up | Hypoglycemia, DKA, and Complication Screening | `p1d_notes` | Pediatric T1D Management Notes and Multidisciplinary Team (CDE, Dietitian, Psychologist, School) Coordination | `textarea` |  |  |  |

### RSV Bronchiolitis — `pediatrics_rsv_bronchiolitis_cf`

Screen: 1 page(s) · 4 section(s) · 27 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| RSV and Bronchiolitis Management | Presentation and Severity | `rsv_age_months` | Age (months) | `number` |  |  |  |
| RSV and Bronchiolitis Management | Presentation and Severity | `rsv_test_result` | RSV Rapid Test Result | `select` |  |  |  |
| RSV and Bronchiolitis Management | Presentation and Severity | `rsv_other_virus` | Other Viral Pathogen Identified | `select` |  |  |  |
| RSV and Bronchiolitis Management | Presentation and Severity | `rsv_severity` | Clinical Severity | `select` |  |  |  |
| RSV and Bronchiolitis Management | Presentation and Severity | `rsv_spo2` | SpO2 on Room Air (%) | `number` |  |  |  |
| RSV and Bronchiolitis Management | Presentation and Severity | `rsv_rr` | Respiratory Rate (/min) | `number` |  |  |  |
| RSV and Bronchiolitis Management | Presentation and Severity | `rsv_wob` | Work of Breathing | `select` |  |  |  |
| RSV and Bronchiolitis Management | Presentation and Severity | `rsv_feeding_status` | Feeding Status | `select` |  |  |  |
| RSV and Bronchiolitis Management | High-Risk Factors | `rsv_prematurity` | Prematurity History | `select` |  |  |  |
| RSV and Bronchiolitis Management | High-Risk Factors | `rsv_chd` | Congenital Heart Disease | `select` |  |  |  |
| RSV and Bronchiolitis Management | High-Risk Factors | `rsv_chronic_lung` | Chronic Lung Disease (BPD) | `select` |  |  |  |
| RSV and Bronchiolitis Management | High-Risk Factors | `rsv_immunocompromised` | Immunocompromised | `select` |  |  |  |
| RSV and Bronchiolitis Management | High-Risk Factors | `rsv_down_syndrome` | Down Syndrome | `select` |  |  |  |
| RSV and Bronchiolitis Management | Supportive Management | `rsv_nasal_suction` | Nasal Suctioning | `select` |  |  |  |
| RSV and Bronchiolitis Management | Supportive Management | `rsv_oxygen` | Supplemental Oxygen | `select` |  |  |  |
| RSV and Bronchiolitis Management | Supportive Management | `rsv_hfnc_flow` | HFNC Flow Rate (L/min) | `text` |  |  |  |
| RSV and Bronchiolitis Management | Supportive Management | `rsv_hydration` | Hydration Route | `select` |  |  |  |
| RSV and Bronchiolitis Management | Supportive Management | `rsv_albuterol_trial` | Albuterol Trial Response | `select` |  |  |  |
| RSV and Bronchiolitis Management | Supportive Management | `rsv_hypertonic_saline` | Hypertonic Saline Nebulization | `select` |  |  |  |
| RSV and Bronchiolitis Management | Supportive Management | `rsv_antibiotics` | Antibiotics | `select` |  |  |  |
| RSV and Bronchiolitis Management | Prevention and Disposition | `rsv_palivizumab` | Palivizumab Prophylaxis Status | `select` |  |  |  |
| RSV and Bronchiolitis Management | Prevention and Disposition | `rsv_nirsevimab` | Nirsevimab (Beyfortus) Status | `select` |  |  |  |
| RSV and Bronchiolitis Management | Prevention and Disposition | `rsv_disposition` | Disposition Decision | `select` |  |  |  |
| RSV and Bronchiolitis Management | Prevention and Disposition | `rsv_discharge_criteria_met` | Discharge Criteria Met | `select` |  |  |  |
| RSV and Bronchiolitis Management | Prevention and Disposition | `rsv_return_precautions` | Return Precautions Reviewed | `textarea` |  |  |  |
| RSV and Bronchiolitis Management | Prevention and Disposition | `rsv_followup` | Follow-up Timeframe | `text` |  |  |  |
| RSV and Bronchiolitis Management | Prevention and Disposition | `rsv_notes` | Additional Notes | `textarea` |  |  |  |

### Short Stature / Growth — `pediatrics_short_stature_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Short Stature and Growth Failure Evaluation | Growth Measurements and History | `ss_height_percentile` | Current Height (cm), Weight (kg), and Percentiles for Age/Sex (CDC or WHO chart) | `text` |  |  |  |
| Short Stature and Growth Failure Evaluation | Growth Measurements and History | `ss_height_velocity` | Height Velocity (cm/year) — below 4-5 cm/year pre-pubertal = abnormal; below 2 cm/year = seriously subnormal; minimum 6-month interval for accurate calculation | `text` |  |  |  |
| Short Stature and Growth Failure Evaluation | Growth Measurements and History | `ss_mid_parental_height` | Mid-Parental Height (MPH) Target — boys: (father + mother + 13) / 2; girls: (father + mother - 13) / 2; short stature if height below MPH minus 2 standard deviations (below MPH -8.5 cm for boys, -9 cm for girls) | `text` |  |  |  |
| Short Stature and Growth Failure Evaluation | Growth Measurements and History | `ss_bone_age` | Bone Age (left hand and wrist X-ray by Greulich and Pyle atlas) | `select` |  |  |  |
| Short Stature and Growth Failure Evaluation | Growth Measurements and History | `ss_sga_history` | Birth History (SGA / IUGR) | `select` |  |  |  |
| Short Stature and Growth Failure Evaluation | Etiology Classification | `ss_etiology_type` | Most Likely Etiology (differential diagnosis) | `select` |  |  |  |
| Short Stature and Growth Failure Evaluation | Etiology Classification | `ss_labs_initial` | Initial Laboratory Workup | `select` |  |  |  |
| Short Stature and Growth Failure Evaluation | Etiology Classification | `ss_igf1` | IGF-1 Level (ng/mL) and Age/Sex-Specific Z-score — IGF-1 below -2 SD for age and sex suggests GHD; also low in malnutrition, hypothyroidism, liver disease | `text` |  |  |  |
| Short Stature and Growth Failure Evaluation | Etiology Classification | `ss_gh_stim` | GH Stimulation Test Results (peak GH ng/mL, agents used) — arginine + GHRH or glucagon + propranolol preferred; requires 2 tests for diagnosis in many guidelines; insulin tolerance test (ITT) gold standard but hypoglycemia risk | `text` |  |  |  |
| Short Stature and Growth Failure Evaluation | Growth Hormone Therapy and Monitoring | `ss_gh_therapy` | Growth Hormone Therapy Status | `select` |  |  |  |
| Short Stature and Growth Failure Evaluation | Growth Hormone Therapy and Monitoring | `ss_lonapegsomatropin` | Weekly GH (Lonapegsomatropin / Skytrofa) | `select` |  |  |  |
| Short Stature and Growth Failure Evaluation | Growth Hormone Therapy and Monitoring | `ss_gh_response` | Response to GH Treatment | `select` |  |  |  |
| Short Stature and Growth Failure Evaluation | Growth Hormone Therapy and Monitoring | `ss_pediatric_endo_referral` | Pediatric Endocrinology Referral | `select` |  |  |  |
| Short Stature and Growth Failure Evaluation | Growth Hormone Therapy and Monitoring | `ss_notes` | Growth and Short Stature Management Notes | `textarea` |  |  |  |

### Well Child Visit — `well_child_visit_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Well Child Visit | Developmental Milestones | `gross_motor` | Gross Motor | `select` |  |  |  |
| Well Child Visit | Developmental Milestones | `fine_motor` | Fine Motor | `select` |  |  |  |
| Well Child Visit | Developmental Milestones | `language` | Language | `select` |  |  |  |
| Well Child Visit | Developmental Milestones | `social_emotional` | Social/Emotional | `select` |  |  |  |
| Well Child Visit | Screenings | `vision_screen` | Vision Screen | `select` |  |  |  |
| Well Child Visit | Screenings | `hearing_screen` | Hearing Screen | `select` |  |  |  |
| Well Child Visit | Screenings | `lead_screen` | Lead Screen | `select` |  |  |  |
| Well Child Visit | Screenings | `autism_screen` | Autism Screen (M-CHAT) | `select` |  |  |  |
| Well Child Visit | Anticipatory Guidance | `guidance_topics` | Topics Discussed | `select` |  |  |  |
| Well Child Visit | Anticipatory Guidance | `plan` | Plan and Return Instructions | `textarea` |  |  |  |

## Psychiatry

### ADHD — `psychiatry_adhd_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| ADHD — Attention Deficit Hyperactivity Disorder | Diagnosis and Pharmacotherapy | `adhd_f1` | ADHD Diagnosis (DSM-5): INATTENTIVE SYMPTOMS 6+ (Under 17; 5+ Adults Over 17): Careless Mistakes; Sustained Attention; Listening; Instructions; Organization; Avoids Mental Effort; Loses Things; Distracted; Forgetful; HYPERACTIVE-IMPULSIVE 6+: Fidgets; Leaves Seat; Runs Climbs Inappropriate; Quiet Play Difficult; On-The-Go; Talks Excessively; Blurts; Awaiting Turn; Interrupts; TYPES: Predominantly Inattentive; Predominantly Hyperactive-Impulsive; Combined (Most Common); CRITERIA: Onset Under 12Y; 2+ Settings; Impairment; Not Better Explained; ADULT ADHD (ASRS Screener; Symptoms Less Hyperactive More Inattentive; Executive Function; Internal Restlessness); DIFFERENTIAL: Sleep Deprivation; Anxiety Disorder (Worry-Driven Distraction); DCD; Learning Disability; Bipolar; Autism; Trauma; ASSESSMENT: CONNERS Rating Scale; BRIEF (Executive Function); WISC (IQ Testing); Teacher + Parent Report; Structured Interview; NEUROPSYCHOLOGICAL TESTING Selected Cases | `text` |  |  |  |
| ADHD — Attention Deficit Hyperactivity Disorder | Diagnosis and Pharmacotherapy | `adhd_f2` | ADHD Pharmacotherapy | `select` |  |  |  |

### ADHD Management — `psychiatry_adhd_management_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| ADHD — Diagnosis and Treatment | ADHD Pharmacotherapy | `adhd_f1` | ADHD DSM-5 and Stimulants: 5+ Inattentive or Hyperactive-Impulsive Symptoms; Present Under Age 12; Multiple Settings; Functional Impairment; STIMULANTS FIRST-LINE: Methylphenidate (Ritalin IR 5 mg BID-TID; Concerta ER 18 mg QAM Max 72 mg; Daytrana Patch); Amphetamine (Adderall XR 5-10 mg QAM Max 30-60 mg; Lisdexamfetamine/Vyvanse 20-70 mg QAM; Dextroamphetamine); Titrate Q1-2 Weeks; Long-Acting Preferred; HEIGHT and WEIGHT Q3-6 Months; BP and HR Each Visit; ECG if Family History QTc; Schedule II (Electronic Rx; 30-Day Supply; No Early Refills); BEHAVIOR THERAPY First-Line Under Age 6 (AAP); Classroom Accommodations 504/IEP; CBT Adults | `text` |  |  |  |
| ADHD — Diagnosis and Treatment | ADHD Pharmacotherapy | `adhd_f2` | Non-Stimulants and Special Populations | `select` |  |  |  |

### Addiction Medicine — `psychiatry_addiction_medicine_cf`

Screen: 1 page(s) · 4 section(s) · 26 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Addiction Medicine and Substance Use | Screening and Diagnosis | `sud_primary_substance` | Primary Substance of Concern | `select` |  |  |  |
| Addiction Medicine and Substance Use | Screening and Diagnosis | `sud_dsm_diagnosis` | DSM-5 Severity | `select` |  |  |  |
| Addiction Medicine and Substance Use | Screening and Diagnosis | `sud_audit_score` | AUDIT Score (if alcohol) | `number` |  |  |  |
| Addiction Medicine and Substance Use | Screening and Diagnosis | `sud_dast_score` | DAST-10 Score (if drug use) | `number` |  |  |  |
| Addiction Medicine and Substance Use | Screening and Diagnosis | `sud_last_use_date` | Date of Last Use | `date` |  |  |  |
| Addiction Medicine and Substance Use | Screening and Diagnosis | `sud_uds_result` | Urine Drug Screen Results | `textarea` |  |  |  |
| Addiction Medicine and Substance Use | Screening and Diagnosis | `sud_overdose_hx` | Overdose History | `select` |  |  |  |
| Addiction Medicine and Substance Use | Screening and Diagnosis | `sud_naloxone_prescribed` | Naloxone Prescribed (opioid risk) | `select` |  |  |  |
| Addiction Medicine and Substance Use | Withdrawal Assessment | `sud_withdrawal_symptoms` | Withdrawal Symptoms Present | `select` |  |  |  |
| Addiction Medicine and Substance Use | Withdrawal Assessment | `sud_ciwa_score` | CIWA-Ar Score (alcohol withdrawal) | `number` |  |  |  |
| Addiction Medicine and Substance Use | Withdrawal Assessment | `sud_cows_score` | COWS Score (opioid withdrawal) | `number` |  |  |  |
| Addiction Medicine and Substance Use | Withdrawal Assessment | `sud_alcohol_withdrawal_seizure_hx` | Prior Alcohol Withdrawal Seizure | `select` |  |  |  |
| Addiction Medicine and Substance Use | Withdrawal Assessment | `sud_delirium_tremens_hx` | Prior Delirium Tremens | `select` |  |  |  |
| Addiction Medicine and Substance Use | Withdrawal Assessment | `sud_withdrawal_setting` | Detoxification Setting | `select` |  |  |  |
| Addiction Medicine and Substance Use | Medications for Addiction Treatment (MAT) | `sud_opioid_mat` | Opioid Use Disorder MAT | `select` |  |  |  |
| Addiction Medicine and Substance Use | Medications for Addiction Treatment (MAT) | `sud_bupe_dose` | Buprenorphine Dose (mg/day) | `text` |  |  |  |
| Addiction Medicine and Substance Use | Medications for Addiction Treatment (MAT) | `sud_alcohol_mat` | Alcohol Use Disorder MAT | `select` |  |  |  |
| Addiction Medicine and Substance Use | Medications for Addiction Treatment (MAT) | `sud_mat_adherence` | MAT Adherence | `select` |  |  |  |
| Addiction Medicine and Substance Use | Medications for Addiction Treatment (MAT) | `sud_tobacco_treatment` | Tobacco Use Treatment | `select` |  |  |  |
| Addiction Medicine and Substance Use | Psychosocial Treatment | `sud_counseling` | Counseling Modality | `select` |  |  |  |
| Addiction Medicine and Substance Use | Psychosocial Treatment | `sud_treatment_program` | Treatment Program Enrollment | `select` |  |  |  |
| Addiction Medicine and Substance Use | Psychosocial Treatment | `sud_stage_change` | Stage of Change (Prochaska) | `select` |  |  |  |
| Addiction Medicine and Substance Use | Psychosocial Treatment | `sud_recovery_support` | Recovery Support (sponsor, sober living, family) | `textarea` |  |  |  |
| Addiction Medicine and Substance Use | Psychosocial Treatment | `sud_comorbid_mh` | Co-occurring Mental Health Diagnoses | `textarea` |  |  |  |
| Addiction Medicine and Substance Use | Psychosocial Treatment | `sud_social_determinants` | Social Determinants (housing, employment, legal) | `textarea` |  |  |  |
| Addiction Medicine and Substance Use | Psychosocial Treatment | `sud_notes` | Additional Notes | `textarea` |  |  |  |

### Adult ADHD — `psychiatry_adult_adhd_cf`

Screen: 1 page(s) · 3 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Adult ADHD: DSM-5 Diagnosis, Stimulant Non-Stimulant Treatment, Comorbidity Management, and Diversion Risk | Adult ADHD Diagnosis: DSM-5 Criteria, Inattentive vs Hyperactive-Impulsive Subtypes, and Conners Rating | `adhd_class` | Adult ADHD DSM-5 Diagnosis: 5 or More Inattentive Symptoms OR 5 or More Hyperactive-Impulsive Symptoms; Symptoms Present Before Age 12; Present in 2 or More Settings; Symptoms Clear Interference Function Quality of Life; Not Explained by Other Conditions; Inattentive Symptoms 9: Often Fails Sustain Attention Details; Often Has Difficulty Sustaining Attention Tasks; Often Does Not Seem to Listen When Spoken Directly; Often Does Not Follow Through Instructions; Often Has Difficulty Organizing Tasks; Often Avoids Dislikes Tasks Sustained Mental Effort; Often Loses Things; Often Easily Distracted External Stimuli; Often Forgetful Daily Activities; Hyperactive-Impulsive Symptoms 9: Often Fidgets Squirms; Often Leaves Seat When Expected Remain; Often Runs Climbs Situations Inappropriate Adults Subjective Restlessness; Often Unable to Play Quietly; Often On the Go Driven by Motor; Often Talks Excessively; Often Blurts Out; Often Has Difficulty Waiting Turn; Often Interrupts Intrudes; Subtypes: Predominantly Inattentive 314.00; Predominantly Hyperactive-Impulsive 314.01; Combined 314.01; Adults Often Predominantly Inattentive; Mild Moderate Severe Specifier; Rating Scales: Conners Adult ADHD Rating Scales CAARS Self-Report Observer; Barkley Adult ADHD Rating Scale BAARS; Adult ADHD Self-Report Scale ASRS v1.1 6 Items WHO Screen; WAIS IQ Testing; Neuropsychological Assessment Objective; DIVA Interview; Comorbidities Common Adults: Depression 40%; Anxiety 50%; Substance Use Disorder 30%; Bipolar Disorder 20%; Sleep Disorders; Autism Spectrum; ODD; Cardiovascular Risk Hypertension Pre-existing; Tic Disorder Tourette Complicates Stimulants; Diversion Risk Assessment Substance Use History; Urine Drug Screen Baseline; Pill Counting; Prescription Drug Monitoring Program PDMP Check | `select` |  |  |  |
| Adult ADHD: DSM-5 Diagnosis, Stimulant Non-Stimulant Treatment, Comorbidity Management, and Diversion Risk | Adult ADHD Diagnosis: DSM-5 Criteria, Inattentive vs Hyperactive-Impulsive Subtypes, and Conners Rating | `adhd_workup` | Adult ADHD Workup, Cardiovascular Screen, and Pre-Medication Assessment | `text` |  |  |  |
| Adult ADHD: DSM-5 Diagnosis, Stimulant Non-Stimulant Treatment, Comorbidity Management, and Diversion Risk | ADHD Treatment: Stimulant Methylphenidate Amphetamine and Non-Stimulant Atomoxetine Viloxazine Guanfacine Therapies | `adhd_treatment` | ADHD Treatment Adults: First-Line Stimulants: Methylphenidate MPH Class: Concerta 18-54mg QAM XR OROS; Ritalin LA 10-40mg; Ritalin IR 5-20mg BID-TID; Daytrana Patch; Jornay PM Nighttime Dosing; Aptensio XR; Cotempla XR-ODT; Mechanism Dopamine Norepinephrine Reuptake Inhibitor DAT NAT; Amphetamine Class: Mixed Amphetamine Salts MAS Adderall IR 5-40mg BID-TID; Adderall XR 5-40mg QAM; Lisdexamfetamine Vyvanse 20-70mg QAM Prodrug Hydrolyzed Lysine Lower Abuse; Dextroamphetamine Dexedrine; Mechanism Dopamine Norepinephrine Release and Reuptake Block; Equivalent Dose Amphetamine 2X More Potent mg/mg vs MPH; Dosing Start Low Titrate; IR Good Onset Fast Flexibility; XR Preferred Adherence Abuse; DEA Schedule II Stimulants; SE Appetite Suppression Weight Loss Insomnia Dry Mouth Tachycardia HTN Irritability Rebound Tics Worsening; Contraindications: MAO-I Within 14 Days; Symptomatic Cardiovascular; Hypertension Uncontrolled; Hyperthyroidism; Pheochromocytoma; Drug Interactions: MAOI Serotonin Syndrome; CYP2D6 Inhibitors; Non-Stimulants: Atomoxetine Strattera SNRI NE Selective Reuptake Inhibitor: 40-100mg QD or Divided; Onset 4-8 Weeks; CYP2D6 Poor Metabolizers Dose Adjust; SUD No Abuse Potential; SE Nausea Insomnia Dry Mouth Sexual Dysfunction HTN; Black Box Warning Suicidality Below Age 24; Viloxazine Qelbree NE Reuptake Inhibitor SNRI Type: 100-600mg QD FDA 2021 Adult; Faster Onset 1-2 Weeks vs Atomoxetine; No CYP2D6; SUD No Abuse; Alpha-2 Agonists: Guanfacine ER Intuniv 1-7mg QD; Clonidine ER Kapvay 0.1-0.4mg BID; Adjuncts Monotherapy Comorbid Anxiety Tics; Sedation Risk; Bupropion Wellbutrin Off-Label; Comorbid Depression; Low Abuse; Tricyclics Desipramine Imipramine Last Resort; Behavioral Therapy CBT ADHD; Skills Training; Exercise; Coaching | `select` |  |  |  |
| Adult ADHD: DSM-5 Diagnosis, Stimulant Non-Stimulant Treatment, Comorbidity Management, and Diversion Risk | ADHD Treatment: Stimulant Methylphenidate Amphetamine and Non-Stimulant Atomoxetine Viloxazine Guanfacine Therapies | `adhd_notes_detail` | ADHD Management Plan and Notes: DSM-5 Subtype Inattentive Hyperactive-Impulsive Combined, ASRS Score, CAARS Score, Stimulant Choice Methylphenidate Amphetamine IR vs XR Dose, Non-Stimulant Atomoxetine Viloxazine Plan, Alpha-2 Agonist Guanfacine Adjunct, Comorbidity Depression Anxiety SUD Bipolar Plan, BP HR Baseline, PDMP Checked, UDS Baseline, Abuse Risk Assessment, CBT Coaching Referral, Accommodations Documentation, Coordination Notes | `textarea` |  |  |  |
| Adult ADHD: DSM-5 Diagnosis, Stimulant Non-Stimulant Treatment, Comorbidity Management, and Diversion Risk | ADHD Management Notes | `adhd_mgmt_notes` | ADHD Management Notes and Psychiatry Medication Management/Psychology CBT ADHD Neuropsychological Testing/Primary Care Cardiovascular Monitoring/Neurology Tic Tourette Management/Substance Abuse Counseling SUD Comorbid/Cardiology EKG Structural Heart Disease Concern/Pharmacy Stimulant DEA Schedule II PDMP/Academic/Vocational Accommodations Coordination/Coaching Executive Function/Sleep Medicine OSA Restless Legs/Coordination Notes | `textarea` |  |  |  |

### Adult ADHD — `psychiatry_adhd_adult_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Adult ADHD — Stimulants, Non-Stimulants, and Comorbidities | Adult ADHD Diagnosis and Assessment | `adhd_dx` | DSM-5 ADHD Criteria, Adult Presentation, and Diagnostic Rating Scales (ADULT ADHD DSM-5 CRITERIA: >=5 of 9 inattentive symptoms (not 6 as in children) OR >=5 of 9 hyperactive-impulsive; present since childhood (<12 years onset); present in >=2 settings; functional impairment; not better explained by other disorder; PRESENTATIONS: PREDOMINANTLY INATTENTIVE: most common in adults; organizational difficulties; forgetfulness; mind-wandering; PREDOMINANTLY HYPERACTIVE-IMPULSIVE: less common; restlessness; impulsivity; COMBINED: both; ADULT PRESENTATION (differs from children): INATTENTION predominates; HYPERACTIVITY internalized (inner restlessness); executive dysfunction: time management; planning; task initiation; emotional dysregulation; ACADEMIC + OCCUPATIONAL IMPAIRMENT; MOTOR RESTLESSNESS instead of overt hyperactivity; COMORBIDITIES (70-80% of adult ADHD): ANXIETY DISORDERS: 50%; MAJOR DEPRESSION: 30-50%; BIPOLAR DISORDER: 20%; SUBSTANCE USE DISORDERS (SUD): 2x risk; ODD/CONDUCT: pediatric onset; SLEEP DISORDERS: insomnia; delayed sleep phase; AUTISM SPECTRUM: 20-50% comorbidity; ASSESSMENT TOOLS: ADULT ADHD SELF-REPORT SCALE (ASRS-v1.1): 18-item screening; CONNERS ADULT ADHD RATING SCALE (CAARS): validated; BROWN ATTENTION-DEFICIT DISORDER RATING SCALE; NEUROPSYCHOLOGICAL TESTING: not required but helpful for comorbidities; DIAGNOSIS IS CLINICAL: no lab or imaging test; MIMICS: anxiety (inattention); depression (concentration); PTSD; learning disability; thyroid disease; sleep apnea; substance use; WAIS-IV: working memory + processing speed low in ADHD; not diagnostic alone | `text` |  |  |  |
| Adult ADHD — Stimulants, Non-Stimulants, and Comorbidities | Adult ADHD Diagnosis and Assessment | `adhd_screen` | ADHD Screening, Differential, and Validity Assessment | `select` |  |  |  |
| Adult ADHD — Stimulants, Non-Stimulants, and Comorbidities | ADHD Pharmacotherapy in Adults | `stimulants` | Methylphenidate vs. Amphetamine Products, Formulations, and Side Effect Management (ADULT ADHD PHARMACOTHERAPY: STIMULANTS (FIRST-LINE; Level A evidence): METHYLPHENIDATE (MPH) CLASS: MECHANISM: blocks dopamine + norepinephrine reuptake; SHORT-ACTING: methylphenidate IR (Ritalin) 5-20 mg BID-TID; INTERMEDIATE: methylphenidate ER (Ritalin LA, Metadate CD) QD; LONG-ACTING: CONCERTA (osmotic OROS; 22% immediate + 78% delayed); QUILLIVANT XR (liquid); DAYTRANA (transdermal patch); JORNAY PM (evening dosing; peak morning; methylphenidate ER); DEXMETHYLPHENIDATE (Focalin): d-isomer only; 2x potent; Focalin XR; AMPHETAMINE CLASS: MECHANISM: blocks + reverses DA/NE transporter; MORE POTENT than MPH; MIXED AMPHETAMINE SALTS (Adderall): 75% d-amphetamine + 25% l-amphetamine; Adderall XR; LISDEXAMFETAMINE (VYVANSE): prodrug; l-lysine + d-amphetamine; onset 1.5-2h; duration 14h; lower abuse potential; once daily; DEXTROAMPHETAMINE (Dexedrine): d-amphetamine only; METHAMPHETAMINE (Desoxyn): not preferred; abuse potential; CHOOSING: TRIAL AND ERROR basis; no head-to-head superiority; AMPHETAMINE often more potent for some; METHYLPHENIDATE preferred in anxiety-prone or substance use risk; DOSE TITRATION: start low; titrate weekly; EFFICACY: 70-80% response; SIDE EFFECTS: APPETITE SUPPRESSION: monitor weight; eat breakfast before dose; INSOMNIA: avoid dosing after 3 PM; CARDIOVASCULAR: HR + BP increase (modest); contraindicated in uncontrolled HTN or symptomatic CVD; GROWTH: not concern in adults; ANXIETY/IRRITABILITY: dose reduction or switch; HEADACHE; PSYCHIATRIC: mania activation (screen for BD first); psychosis (rare, especially at high doses); REBOUND EFFECT: irritability when dose wears off; add low-dose IR PM or long-acting; ABUSE POTENTIAL: DEA Schedule II; PRESCRIPTION MONITORING PROGRAM (PMP) check; pill count/monitoring if SUD risk; DRUG HOLIDAY: weekends/summers optional in adults | `text` |  |  |  |
| Adult ADHD — Stimulants, Non-Stimulants, and Comorbidities | ADHD Pharmacotherapy in Adults | `nonstimulants` | Atomoxetine, Viloxazine, Bupropion, Guanfacine, and Clonidine | `select` |  |  |  |

### Adult ADHD Management — `psychiatry_adult_adhd_management_cf`

Screen: 1 page(s) · 2 section(s) · 12 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Adult ADHD Management | Diagnosis and Symptom Characterization | `adhd_presentation` | ADHD Presentation (DSM-5) | `select` |  |  |  |
| Adult ADHD Management | Diagnosis and Symptom Characterization | `adhd_asrs` | ASRS v1.1 Score (Adult ADHD Self-Report Scale, 0-72) — Part A (6 items) above 14 = probable ADHD; Part B provides additional context; validated screening tool | `text` |  |  |  |
| Adult ADHD Management | Diagnosis and Symptom Characterization | `adhd_impairment_domains` | Primary Functional Impairment Domain | `select` |  |  |  |
| Adult ADHD Management | Diagnosis and Symptom Characterization | `adhd_comorbidities` | Comorbid Conditions (60-80% of adults with ADHD have at least one comorbidity) | `select` |  |  |  |
| Adult ADHD Management | Diagnosis and Symptom Characterization | `adhd_onset_documentation` | Childhood Symptom Onset Documented (DSM-5 requires before age 12) | `select` |  |  |  |
| Adult ADHD Management | Pharmacologic Treatment | `adhd_stimulant` | Stimulant Medication (First-Line) | `select` |  |  |  |
| Adult ADHD Management | Pharmacologic Treatment | `adhd_nonstimulant` | Non-Stimulant Option | `select` |  |  |  |
| Adult ADHD Management | Pharmacologic Treatment | `adhd_cardiovascular` | Cardiovascular Monitoring (stimulants increase HR and BP) | `select` |  |  |  |
| Adult ADHD Management | Pharmacologic Treatment | `adhd_appetite_growth` | Appetite Suppression and Weight Monitoring | `select` |  |  |  |
| Adult ADHD Management | Pharmacologic Treatment | `adhd_diversion_risk` | Stimulant Diversion and Misuse Risk Assessment | `select` |  |  |  |
| Adult ADHD Management | Pharmacologic Treatment | `adhd_cbt` | Cognitive Behavioral Therapy (CBT) for ADHD | `select` |  |  |  |
| Adult ADHD Management | Pharmacologic Treatment | `adhd_notes` | ADHD Management Notes and Functional Goals | `textarea` |  |  |  |

### Alcohol Use Disorder — `psychiatry_alcohol_use_disorder_cf`

Screen: 1 page(s) · 3 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Alcohol Use Disorder: Diagnosis, Detoxification, Pharmacotherapy, and Psychosocial Treatment | AUD Diagnosis, DSM-5 Criteria, Severity, and Screening Tools | `aud_class` | AUD DSM-5 Criteria 2+ of 11: Consumed More Than Intended; Failed to Cut Down; Significant Time Obtaining Using Recovering; Craving; Failure Major Role Obligations; Persistent Use Despite Social Problems; Social Activities Given Up; Use in Hazardous Situations; Continued Use Physical Psychological Problems; Tolerance; Withdrawal; Severity Mild 2-3; Moderate 4-5; Severe 6+; AUDIT Alcohol Use Disorders Identification Test 10 Items; AUDIT-C 3 Items Faster Screen; CAGE 4 Questions; DAST-10 Drug; DSM-5 Severity; NIAAA Low-Risk Drinking Definition: Men 14 Drinks/Week or 4 Per Day; Women 7/Week or 3 Per Day; National Average Heavy Drinking 4+ Day 14+Week Men 3+ Day 7+Week Women; Dual Diagnosis MDD Anxiety PTSD 50% Co-Occurring | `select` |  |  |  |
| Alcohol Use Disorder: Diagnosis, Detoxification, Pharmacotherapy, and Psychosocial Treatment | AUD Diagnosis, DSM-5 Criteria, Severity, and Screening Tools | `aud_withdrawal` | Alcohol Withdrawal Assessment: CIWA-Ar Clinical Institute Withdrawal Assessment Alcohol Revised Scale 10 Items 0-67; Mild Below 10; Moderate 10-20; Severe Above 20; Symptoms: Anxiety Agitation Nausea Tremor Sweating Perceptual Disturbances; Seizure Risk 24-48H After Last Drink; DTs Delirium Tremens 72-96H Risk 5% Untreated; Mortality Untreated DTs 5-10%; Indications ICU: Prior Seizures; CIWA Above 20; Poor Social Support; Comorbidities; Protocol: Symptom-Triggered BZD CIWA-Guided; Lorazepam 1-4mg Q30M PRN; Diazepam Long-Acting; Phenobarbital Second-Line; DEX Alpha-2 Agonist Adjunct; Thiamine Wernicke Prophylaxis 100-500mg IV Before Dextrose; Magnesium Replenish; Electrolytes; Nutrition; Monitoring QTc Glucose Sodium -- WITHDRAWAL MANAGEMENT: CIWA-AR ASSESSMENT: NAUSEA/VOMITING [0-7]; TREMOR [0-7]; PAROXYSMAL SWEATS [0-7]; ANXIETY [0-7]; AGITATION [0-7]; TACTILE DISTURBANCES [FORMICATION; 0-7]; AUDITORY [0-7]; VISUAL [0-7]; HEADACHE [0-7]; ORIENTATION/CLOUDING OF SENSORIUM [0-4]; TOTAL MAXIMUM 67; MILD [BELOW 10; OUTPATIENT OK; MONITOR CLOSELY]; MODERATE [10-20; MEDICALLY MANAGED OUTPATIENT OR INPATIENT]; SEVERE [ABOVE 20; HOSPITAL; DTs RISK]; TIMELINE: DAY 1 [TREMOR ANXIETY NAUSEA; 6H POST LAST DRINK]; DAY 1-2 [SEIZURE RISK HIGHEST [24-48H]; GENERALIZED TONIC-CLONIC MOST; BRIEF; STATUS EPILEPTICUS RARE BUT LIFE-THREATENING]; DAY 2-4 [DTs RISK [72-96H]; DELIRIUM + AUTONOMIC INSTABILITY [FEVER TACHYCARDIA HYPERTENSION]; HALOPERIDOL BENZODIAZEPINES; MORTALITY 5-10% UNTREATED; UNDER 1% TREATED ICU]; RISK FACTORS SEVERE WITHDRAWAL: PRIOR SEIZURES OR DTs; PRIOR MULTIPLE DETOX ATTEMPTS [KINDLING EFFECT; EACH WITHDRAWAL WORSE]; HIGH CURRENT BAL; POOR LIVER FUNCTION; CONCURRENT BENZODIAZEPINE/OPIOID USE; CIWA SCORE ELEVATED; SYMPTOM-TRIGGERED PROTOCOL [PREFERRED; LESS BZD TOTAL; CIWA Q1H ACTIVE WITHDRAWAL]: LORAZEPAM [ATIVAN; 1-4 mg IV/IM/PO; SHORT-ACTING; RENAL FAILURE OK; PREFERRED LIVER DISEASE INTOXICATION]; DIAZEPAM [VALIUM; 10-20 mg PO LONG-ACTING; SELF-TAPER; LIVER ACTIVATION TO ACTIVE METABOLITES; AVOID LIVER FAILURE]; CHLORDIAZEPOXIDE [LIBRIUM; 25-100 mg PO; LONG-ACTING; OUTPATIENT DETOX]; PHENOBARBITAL [15-20 mg/kg IV LOAD; REFRACTORY; CROSS-TOLERANT GABA]; DEXMEDETOMIDINE [ALPHA-2 AGONIST; ICU ADJUNCT; NOT SEIZURE-PROTECTIVE ALONE]; PROPOFOL [INTUBATED DTs; ICU]; THIAMINE [CRITICAL; WERNICKE ENCEPHALOPATHY PREVENTION; 100-500 mg IV/IM x3 DAYS MINIMUM; GIVE BEFORE ANY DEXTROSE; CEREBELLAR ATAXIA OPHTHALMOPLEGIA CONFUSION TRIAD; KORSAKOFF AMNESIA FOLLOWS UNTREATED]; MAGNESIUM [REPLETE; DEPLETED BY ALCOHOL; WORSENS SEIZURE RISK]; ELECTROLYTES [SODIUM POTASSIUM PHOSPHORUS CORRECT] | `text` |  |  |  |
| Alcohol Use Disorder: Diagnosis, Detoxification, Pharmacotherapy, and Psychosocial Treatment | AUD Pharmacotherapy and Psychosocial Treatment | `aud_pharmacotherapy` | AUD FDA-Approved Pharmacotherapy: Naltrexone Oral 50mg QD or Extended-Release IM Vivitrol 380mg Q4W Opioid Antagonist Reduces Craving Reward; Contraindicated Opioid Use Active Liver Disease AST/ALT Above 5x; Acamprosate 333-666mg TID Calcium Acetyl-homotaurine GABA Glutamate; Contraindicated Severe Renal GFR Below 30; Disulfiram 250-500mg QD Inhibits ALDH Acetaldehyde Accumulation; Flushing Palpitations Nausea Warning; Naltrexone vs Acamprosate: COMBINE Trial Not Superior NTX+AMP+CBI; Gabapentin 900-1800mg QD Glutamatergic Off-Label; Topiramate Off-Label Glutamate GABA Promising; Baclofen GABA-B European Off-Label; Ondansetron 5HT3 Early-Onset Males; Psychosocial: ASAM Level 0.5-4 Intensity; Motivational Interviewing MI; Cognitive Behavioral Therapy CBT; Twelve-Step Facilitation TSF; Alcoholics Anonymous AA; Contingency Management; SMART Recovery; Brief Intervention FRAMES; NNT Naltrexone 10-20 | `select` |  |  |  |
| Alcohol Use Disorder: Diagnosis, Detoxification, Pharmacotherapy, and Psychosocial Treatment | AUD Pharmacotherapy and Psychosocial Treatment | `aud_notes_detail` | AUD Management Plan and Notes: DSM-5 Severity, Last Drink Date, CIWA-Ar Score if Acute, Detox Completed, Current Medication Naltrexone Acamprosate Disulfiram Gabapentin, Psychosocial Program Level, Co-Occurring Psychiatric Disorders, Medical Comorbidities Liver, Social Support AA Sponsor, Relapse History, Motivation Stage, Coordination Notes | `textarea` |  |  |  |
| Alcohol Use Disorder: Diagnosis, Detoxification, Pharmacotherapy, and Psychosocial Treatment | Alcohol Use Disorder Management Notes | `aud_mgmt_notes` | Alcohol Use Disorder Management Notes and Psychiatry/Addiction Medicine/Psychology CBT MI/Hepatology Liver/Gastroenterology Pancreatitis/Primary Care/Pharmacy Naltrexone/Social Work Housing Employment/AA 12-Step/SMART Recovery/Occupational Therapy ADL/Nursing Education/Emergency Medicine Withdrawal Coordination | `textarea` |  |  |  |

### Anxiety — `anxiety_disorder_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Anxiety Disorder Management | Anxiety Diagnosis | `anxiety_type` | Primary Anxiety Diagnosis (DSM-5) | `select` |  |  |  |
| Anxiety Disorder Management | Anxiety Diagnosis | `gad7` | GAD-7 Score (0-21) | `number` |  |  |  |
| Anxiety Disorder Management | Anxiety Diagnosis | `pcl5` | PCL-5 Score (PTSD, 0-80) | `number` |  |  |  |
| Anxiety Disorder Management | Treatment | `ssri_snri` | SSRI / SNRI (first-line, name + dose) | `text` |  |  |  |
| Anxiety Disorder Management | Treatment | `buspirone` | Buspirone (non-BZD, adjunct for GAD) | `checkbox` |  |  |  |
| Anxiety Disorder Management | Treatment | `benzo_prescribed` | Benzodiazepine prescribed (limited, as-needed only) | `checkbox` |  |  |  |
| Anxiety Disorder Management | Treatment | `benzo_name_dose` | Benzodiazepine (if prescribed) | `text` |  |  |  |
| Anxiety Disorder Management | Treatment | `propranolol_prn` | Propranolol PRN (situational performance anxiety) | `checkbox` |  |  |  |
| Anxiety Disorder Management | Treatment | `therapy_type` | Psychotherapy | `select` |  |  |  |
| Anxiety Disorder Management | Notes | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Anxiety Disorders — `psychiatry_anxiety_disorders_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Anxiety Disorders — GAD, Panic, PTSD | Diagnosis and Pharmacotherapy | `anx_f1` | Anxiety Disorders: GENERALIZED ANXIETY DISORDER GAD: Excessive Uncontrollable Worry Over 6M; 3+ Symptoms (Restlessness; Fatigue; Concentration; Irritability; Muscle Tension; Sleep); GAD-7 Score (Over 10 = Moderate; Over 15 = Severe); PANIC DISORDER: Recurrent Unexpected Panic Attacks; Persistent Concern; Palpitations Sweating Trembling Chest Pain Derealization Fear Dying; Agoraphobia Association; SOCIAL ANXIETY: Marked Fear Social Scrutiny; Avoidance; PTSD DSM-5: Trauma Exposure + Intrusions + Avoidance + Negative Cognitions + Hyperarousal 1M+; PCL-5 Score Over 33 Diagnostic; Criterion A (Death Serious Injury Sexual Violence); ASSESSMENT: Distinguish Medical (Hyperthyroid; Pheo; Cardiac Arrhythmia; Hypoglycemia; Stimulant Use); Screen Substance Use; COMORBID DEPRESSION 50 pct; OCD Different From GAD (Ego-Dystonic Obsessions Compulsions) | `text` |  |  |  |
| Anxiety Disorders — GAD, Panic, PTSD | Diagnosis and Pharmacotherapy | `anx_f2` | Anxiety and PTSD Treatment | `select` |  |  |  |

### Bipolar Disorder — `bipolar_disorder_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Bipolar Disorder Management | Current Episode Status | `bd_type` | Bipolar Type | `select` |  |  |  |
| Bipolar Disorder Management | Current Episode Status | `current_episode` | Current Episode | `select` |  |  |  |
| Bipolar Disorder Management | Current Episode Status | `ymrs` | YMRS (Young Mania Rating Scale, 0-60) | `number` |  |  |  |
| Bipolar Disorder Management | Current Episode Status | `phq9` | PHQ-9 (0-27) | `number` |  |  |  |
| Bipolar Disorder Management | Mood Stabilizer Regimen | `lithium` | Lithium carbonate | `checkbox` |  |  |  |
| Bipolar Disorder Management | Mood Stabilizer Regimen | `lithium_level` | Lithium Level (mEq/L) | `number` |  |  |  |
| Bipolar Disorder Management | Mood Stabilizer Regimen | `valproate` | Valproate / Depakote | `checkbox` |  |  |  |
| Bipolar Disorder Management | Mood Stabilizer Regimen | `vpa_level` | Valproate Level (mcg/mL) | `number` |  |  |  |
| Bipolar Disorder Management | Mood Stabilizer Regimen | `lamotrigine` | Lamotrigine (especially for bipolar depression) | `checkbox` |  |  |  |
| Bipolar Disorder Management | Mood Stabilizer Regimen | `atypical_ap` | Atypical Antipsychotic (name + dose) | `text` |  |  |  |
| Bipolar Disorder Management | Plan | `labs_ordered` | Monitoring Labs Ordered (lithium/VPA levels, CMP, TSH, renal) | `text` |  |  |  |
| Bipolar Disorder Management | Plan | `hospitalization_risk` | Hospitalization Risk | `select` |  |  |  |
| Bipolar Disorder Management | Plan | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Bipolar Disorder — `psychiatry_bipolar_disorder_cf`

Screen: 1 page(s) · 3 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Bipolar Disorder: Diagnosis, Phase-Specific Treatment, Mood Stabilizers, and Safety | Bipolar Disorder Diagnosis: DSM-5 Criteria, Phases, and Comorbidities | `bd_class` | Bipolar Disorder DSM-5 Classification: Bipolar I: Manic Episode Required 7+ Days or Hospitalization Severe; Depression Common But Not Required; Psychosis Possible; Most Severe Impairment; Bipolar II: Hypomanic Episode 4+ Days Less Severe No Hospitalization No Psychosis; At Least One Major Depressive Episode Required; Often Misdiagnosed Unipolar Depression; Cyclothymic Disorder: Subthreshold Hypomania and Depressive Symptoms At Least 2 Years; Rapid Cycling: Above 4 Episodes Per Year; More Common Women; Thyroid Hypothyroid Trigger; Antidepressant Precipitation; Harder to Treat; Manic Episode DSM-5: Abnormally Elevated Expansive or Irritable Mood; Increased Activity Energy; 3+ Symptoms: Grandiosity; Decreased Sleep Need; Pressured Speech Talkativeness; Racing Thoughts Flight of Ideas; Distractibility; Increased Goal-Directed Activity or Psychomotor Agitation; Risky Behavior; Hypomanic Same Less Severe; Depressive Episode MDD Criteria 5+ for 2 Weeks; Differential: Substance Intoxication Withdrawal; Medical Neurological; Thyroid Cushing; Personality Disorder Borderline; ADHD; Schizophrenia Spectrum; Comorbidities: Anxiety 75%; ADHD 20%; Substance Use Disorders 45%; PTSD; Metabolic Syndrome Antipsychotics; Thyroid Lithium; Suicide Risk Elevated 20-30x General Population | `select` |  |  |  |
| Bipolar Disorder: Diagnosis, Phase-Specific Treatment, Mood Stabilizers, and Safety | Bipolar Disorder Diagnosis: DSM-5 Criteria, Phases, and Comorbidities | `bd_safety` | Bipolar Disorder Suicide Risk and Pregnancy Safety | `text` |  |  |  |
| Bipolar Disorder: Diagnosis, Phase-Specific Treatment, Mood Stabilizers, and Safety | Bipolar Disorder Pharmacotherapy: Phase-Specific and Maintenance Strategies | `bd_treatment` | Bipolar Disorder Pharmacotherapy: Acute Mania Treatment: Lithium Carbonate 900-1800mg/day Target 0.8-1.2 mEq/L Acute; Valproate Depakote 15-60mg/kg/day Level 85-125 ug/mL Acute; Atypical Antipsychotics All FDA Mania: Quetiapine 800mg; Olanzapine 20mg; Risperidone 6mg; Aripiprazole 30mg; Ziprasidone 160mg; Cariprazine Vraylar 3-6mg; Asenapine 20mg; Severe Agitation: IM Haloperidol + Lorazepam; IM Olanzapine; IM Ziprasidone; Depakote IV Loading 15-20mg/kg; Bipolar Depression Treatment: Quetiapine Seroquel 300-600mg FDA First-Line Depression; Lurasidone Latuda 20-120mg plus Food FDA 2013; Cariprazine Vraylar 1.5-3mg FDA 2021 Bipolar Depression; Lamotrigine 100-400mg Maintenance; Olanzapine-Fluoxetine Combination Symbyax FDA; Lithium or Valproate Standard Add; Avoid Antidepressants Monotherapy Risk Mania Switch Rapid Cycling; ECT Bipolar Depression First-Line Pregnant Severe; Maintenance Mood Stabilizer Required All Bipolar: Lithium First-Line Level 0.6-0.8 Maintenance; Valproate Alternative; Lamotrigine Excellent Bipolar II Prevention Depression; Quetiapine FDA Maintenance; Aripiprazole Maintenance; Monitoring: Lithium Renal Thyroid Q6M; Valproate LFT PLT Q6M; Antipsychotics Metabolic Annually; Clozapine Refractory Bipolar Suicidality; CANMAT ISBD Guidelines 2023 | `select` |  |  |  |
| Bipolar Disorder: Diagnosis, Phase-Specific Treatment, Mood Stabilizers, and Safety | Bipolar Disorder Pharmacotherapy: Phase-Specific and Maintenance Strategies | `bd_notes_detail` | Bipolar Disorder Management Plan and Notes: BD I vs II, Current Phase, Rapid Cycling Status, Mood Stabilizer Lithium Level, Valproate Level LFT PLT, Lamotrigine Dose Titration, Antipsychotic Metabolic Monitoring, Suicide Risk Assessment C-SSRS, Safety Plan Means Restriction, Pregnancy Plan Teratogenicity, Psychotherapy Type, Substance Use, Coordination Notes | `textarea` |  |  |  |
| Bipolar Disorder: Diagnosis, Phase-Specific Treatment, Mood Stabilizers, and Safety | Bipolar Disorder Management Notes | `bd_mgmt_notes` | Bipolar Disorder Management Notes and Psychiatry/Psychotherapy CBT IPSRT/Pharmacy Lithium Level Monitoring/Primary Care Metabolic Annual/Endocrinology Lithium Thyroid/Nephrology Lithium Renal Long-Term/OB-GYN Reproductive Planning Teratogenicity/Nursing Education Safety Plan Crisis Resources/Social Work Housing Employment Support/Peer Support Groups DBSA NAMI/Coordination Notes | `textarea` |  |  |  |

### Bipolar Disorder Management — `psychiatry_bipolar_spectrum_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Bipolar I/II/Cyclothymia — Diagnosis, Mood Stabilizers, Monitoring | Bipolar Diagnosis and Risk Assessment | `bipolar_dx` | DSM-5-TR Manic vs. Hypomanic Criteria, Bipolar I vs. II vs. Cyclothymia, and Bipolar Depression Features (BIPOLAR SPECTRUM DISORDERS (DSM-5-TR): BIPOLAR I: MANIC EPISODE required (at least once); may have depressive episodes; manic episode is NECESSARY AND SUFFICIENT; MANIC EPISODE CRITERIA: DISTINCT PERIOD of ABNORMALLY ELEVATED/EXPANSIVE/IRRITABLE MOOD + INCREASED GOAL-DIRECTED ACTIVITY for >=7 days (any duration if hospitalized); PLUS 3 SYMPTOMS (4 if mood is irritable only): GRANDIOSITY or INFLATED SELF-ESTEEM; DECREASED NEED FOR SLEEP (3-4 hours and feels rested); MORE TALKATIVE than usual; FLIGHT OF IDEAS or racing thoughts; DISTRACTIBILITY; INCREASED GOAL-DIRECTED ACTIVITY or psychomotor agitation; EXCESSIVE INVOLVEMENT IN HIGH-RISK ACTIVITIES (spending; sexual; investments); SEVERITY: marked impairment OR hospitalization OR psychotic features; NOT due to substances or medical; BIPOLAR II: HYPOMANIC EPISODE + MAJOR DEPRESSIVE EPISODE; NO manic episode (ever); HYPOMANIC EPISODE: same criteria as manic but >=4 days + not severe enough to cause marked impairment or require hospitalization + no psychosis; CYCLOTHYMIC DISORDER: at least 2 years of hypomanic symptoms + depressive symptoms (not meeting full criteria) >50% of the time; BIPOLAR DEPRESSION: PRESENTS MORE OFTEN THAN MANIA; FEATURES SUGGESTING BIPOLAR DEPRESSION (vs. MDD): FAMILY HISTORY of bipolar; EARLY ONSET; MULTIPLE PRIOR EPISODES (rapid cycling); ATYPICAL FEATURES (hypersomnia; hyperphagia; leaden paralysis); PSYCHOMOTOR RETARDATION; PSYCHOSIS; ANTIDEPRESSANT-INDUCED MANIA/HYPOMANIA; BIPOLARITY INDEX; MDQ (MOOD DISORDER QUESTIONNAIRE): screening tool; LIFETIME PREVALENCE: BD I: 1%; BD II: 1.1%; spectrum including cyclothymia: 2-5%; MISDIAGNOSIS: bipolar as MDD (antidepressant monotherapy risk); ONSET: usually late teens to early 20s; SUICIDE RISK: 20-30x general population; SUBSTANCE USE: high comorbidity; ANXIETY: most common comorbidity; ADHD: frequent comorbidity; evaluate carefully | `text` |  |  |  |
| Bipolar I/II/Cyclothymia — Diagnosis, Mood Stabilizers, Monitoring | Bipolar Diagnosis and Risk Assessment | `bipolar_risk` | Bipolar Suicide Risk, Substance Comorbidity, and Screening Tools for Bipolar in MDD Patients | `select` |  |  |  |
| Bipolar I/II/Cyclothymia — Diagnosis, Mood Stabilizers, Monitoring | Bipolar Pharmacotherapy | `mood_stabilizers` | Lithium Therapeutic Levels, Monitoring, Toxicity, and Valproate vs. Carbamazepine (BIPOLAR PHARMACOTHERAPY: MOOD STABILIZERS: LITHIUM: FIRST-LINE for bipolar I (mania + maintenance + antisuicidal); ACUTE MANIA: levels 0.8-1.2 mEq/L; MAINTENANCE: 0.6-0.8 mEq/L (or 0.8-1.0 for high-risk); RENAL CLEARANCE: renal function monitoring; NSAIDS + ACEi/ARB: increase lithium levels (reduced renal clearance); THIAZIDE DIURETICS: increase lithium; LOOP DIURETICS: safer but still monitor; DEHYDRATION: lithium toxicity risk; TOXICITY: MILD (1.5-2.5 mEq/L): tremor; nausea; polyuria; MODERATE (2.5-3.5 mEq/L): confusion; ataxia; slurred speech; SEVERE (>3.5 mEq/L): seizures; coma; cardiac arrhythmia; TREATMENT: stop lithium; IV fluids; hemodialysis if severe; MONITORING: LITHIUM LEVELS Q3-6 months; TSH + renal function Q6-12 months; HYPOTHYROIDISM: 20-40% with long-term lithium; treat with levothyroxine (do not stop lithium); NEPHROGENIC DIABETES INSIPIDUS: polyuria; dilute urine; treat with amiloride or low-dose hydrochlorothiazide; TERATOGENICITY: EBSTEIN ANOMALY (risk slightly increased but low absolute risk; registry data); counsel; FETAL MONITORING if used in pregnancy; VALPROATE (DIVALPROEX SODIUM): BROAD SPECTRUM (mania + mixed + maintenance); TERATOGENIC: NEURAL TUBE DEFECTS (1-2%); COGNITIVE EFFECTS in children; CONTRAINDICATED IN PREGNANCY (or women of childbearing age without reliable contraception); FDA BLACK BOX: neural tube defect + hepatotoxicity + pancreatitis + teratogenicity; FOLIC ACID: 4 mg/day pre-conception if must use; LEVELS: therapeutic 50-125 mcg/mL (mania); MONITORING: LFTs; CBC; ammonia if encephalopathy; DRUG INTERACTIONS: inhibits CYP2C9; CARBAMAZEPINE: HEPATIC INDUCER (CYP3A4); drug interactions; APLASTIC ANEMIA + AGRANULOCYTOSIS (rare; CBC monitoring); HYPONATREMIA; TERATOGENIC (spina bifida); LEVELS: 4-12 mcg/mL; HLA-B*15:02: STEVENS-JOHNSON SYNDROME risk (Asian ancestry; screen before prescribing); OXCARBAZEPINE: less induction; similar efficacy; HYPONATREMIA prominent | `text` |  |  |  |
| Bipolar I/II/Cyclothymia — Diagnosis, Mood Stabilizers, Monitoring | Bipolar Pharmacotherapy | `atypicals_bipolar` | Quetiapine for All Phases, Lamotrigine Bipolar Depression, and Metabolic Monitoring Protocol | `select` |  |  |  |
