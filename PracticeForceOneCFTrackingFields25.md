# CF Tracking — Field-Level Detail (part 25 of 41)

Companion to [PracticeForceOneCFTracking](PracticeForceOneCFTracking). Domains in this part: **Pediatrics**, **Pulmonology**, **Psychiatry**.

Every field of every published CF definition in these domains, exactly as the runtime renders it (read live from `/api/form-configurations`). `bind` is the write target when the definition overrides the field id.

## Pediatrics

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

### Pediatric Constipation — `pediatric_constipation_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Constipation Management Visit | Patient & Symptom History | `patientId` | Patient | `typeahead` | Y |  |  |
| Pediatric Constipation Management Visit | Patient & Symptom History | `visitDate` | Visit Date | `date` | Y |  |  |
| Pediatric Constipation Management Visit | Patient & Symptom History | `provider` | Pediatrician / Pediatric GI | `typeahead` | Y |  |  |
| Pediatric Constipation Management Visit | Patient & Symptom History | `childAge` | Age (years) | `number` | Y |  |  |
| Pediatric Constipation Management Visit | Patient & Symptom History | `romeCriteria` | Rome IV Criteria Fulfilled? | `select` | Y |  |  |
| Pediatric Constipation Management Visit | Patient & Symptom History | `bsScore` | Stool Consistency (Bristol Stool Scale) | `select` | Y |  |  |
| Pediatric Constipation Management Visit | Examination & Red Flags | `redFlags` | Red Flag Screening (Organic Cause Exclusion) | `textarea` | Y |  |  |
| Pediatric Constipation Management Visit | Examination & Red Flags | `labs` | Labs & Imaging (if obtained) | `textarea` |  |  |  |
| Pediatric Constipation Management Visit | Disimpaction & Maintenance Plan | `plan` | Assessment & Treatment Plan | `textarea` | Y |  |  |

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

### Pediatric T1DM — `pediatric_type1_diabetes_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Type 1 Diabetes Management Visit | Patient & Diagnosis | `patientId` | Patient | `typeahead` | Y |  |  |
| Pediatric Type 1 Diabetes Management Visit | Patient & Diagnosis | `visitDate` | Visit Date | `date` | Y |  |  |
| Pediatric Type 1 Diabetes Management Visit | Patient & Diagnosis | `provider` | Pediatric Endocrinologist | `typeahead` | Y |  |  |
| Pediatric Type 1 Diabetes Management Visit | Patient & Diagnosis | `childAge` | Age (years) | `number` | Y |  |  |
| Pediatric Type 1 Diabetes Management Visit | Patient & Diagnosis | `diabetesDuration` | Duration of Diabetes Diagnosis | `text` |  |  |  |
| Pediatric Type 1 Diabetes Management Visit | Patient & Diagnosis | `insulinRegimen` | Insulin Delivery Method | `select` | Y |  |  |
| Pediatric Type 1 Diabetes Management Visit | Glucose Control Assessment | `cgmData` | CGM Data Review (past 14 days) | `textarea` | Y |  |  |
| Pediatric Type 1 Diabetes Management Visit | Glucose Control Assessment | `hypoglycemia` | Hypoglycemia Events | `textarea` | Y |  |  |
| Pediatric Type 1 Diabetes Management Visit | Insulin Adjustment & Complications Screening | `insulinAdjustment` | Insulin Regimen Adjustment | `textarea` | Y |  |  |
| Pediatric Type 1 Diabetes Management Visit | Insulin Adjustment & Complications Screening | `complications` | Annual Complications Screening | `textarea` | Y |  |  |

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

## Pulmonology

### ARDS Management — `pulmonology_ards_management_cf`

Screen: 1 page(s) · 2 section(s) · 6 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| ARDS: Berlin Classification, Ventilator Strategy, and Rescue Therapies | ARDS Berlin Definition, Severity, and Etiologies | `ards_berlin` | Berlin Definition (2012) and ARDS Severity Classification | `select` |  |  |  |
| ARDS: Berlin Classification, Ventilator Strategy, and Rescue Therapies | ARDS Berlin Definition, Severity, and Etiologies | `ards_etiology` | ARDS Workup, Differential, and Monitoring — INITIAL WORKUP: CXR (bilateral infiltrates; avoid portable CXR as only imaging; CT if diagnosis unclear); ABG (PaO2 + PaCO2 + pH; calculate P/F ratio; assess driving pressure = plateau pressure - PEEP; assess static compliance = VT / (Pplat - PEEP)); troponin + BNP/NT-proBNP (cardiac vs non-cardiac edema differentiation; high BNP = cardiac but can be elevated in ARDS too); ECHO (bedside TTE or TEE: left ventricular function; pericardial effusion; cardiac output; volume responsiveness; RV failure: cor pulmonale risk with ARDS + high PEEP); bronchoscopy + BAL (cultures: bacterial; fungal; viral; Pneumocystis; cytology; hemosiderin-laden macrophages = diffuse alveolar hemorrhage; neutrophilia above 80% of differential = ARDS; eosinophilia = eosinophilic pneumonia); CBC + CMP + LFTs + coagulation; lactate; procalcitonin (sepsis source); blood cultures x2; sputum cultures; urinary Legionella + pneumococcal antigen; respiratory viral PCR panel; CLINICAL ENDPOINTS TO MONITOR: P/F ratio (track daily); driving pressure (Pplat - PEEP): target below 15 cmH2O (independent predictor mortality); transpulmonary pressure if esophageal balloon (TP Pplat = Pplat - Pes; TP PEEP = PEEP - PEes); static compliance (VT/(Pplat-PEEP): normal 40-100 mL/cmH2O; ARDS: below 30); dead space fraction (Vd/Vt); lung stress (transpulmonary pressure) + strain (VT/FRC); ventilator-induced lung injury (VILI) avoidance: minimize strain + stress | `text` |  |  |  |
| ARDS: Berlin Classification, Ventilator Strategy, and Rescue Therapies | Ventilator Strategy, Prone Positioning, and Rescue Therapies | `ards_ltvv` | Low Tidal Volume Ventilation and PEEP Strategy | `select` |  |  |  |
| ARDS: Berlin Classification, Ventilator Strategy, and Rescue Therapies | Ventilator Strategy, Prone Positioning, and Rescue Therapies | `ards_prone` | Prone Positioning and Neuromuscular Blockade | `select` |  |  |  |
| ARDS: Berlin Classification, Ventilator Strategy, and Rescue Therapies | Ventilator Strategy, Prone Positioning, and Rescue Therapies | `ards_rescue` | ARDS Rescue Therapies: Steroids, Inhaled Vasodilators, ECMO | `select` |  |  |  |
| ARDS: Berlin Classification, Ventilator Strategy, and Rescue Therapies | Ventilator Strategy, Prone Positioning, and Rescue Therapies | `ards_notes` | ARDS Management Notes and Pulmonology/Critical Care/Cardiac Surgery ECMO Program/Respiratory Therapy/Nursing/Nutrition Coordination | `textarea` |  |  |  |

### Alpha-1 Antitrypsin — `pulmonology_alpha1_antitrypsin_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Alpha-1 Antitrypsin Deficiency AATD — Genetics, Pulmonary, and Hepatic Manifestations | Genetics, Diagnosis, and Phenotypes | `aatd_f1` | AATD Evaluation: EPIDEMIOLOGY (1 IN 2500-5000 EUROPEAN ANCESTRY; UNDERDIAGNOSED AVERAGE DELAY 5-7 YEARS; AUTOSOMAL CODOMINANT; SERPINA1 GENE CHROMOSOME 14; AAT SERINE PROTEASE INHIBITOR PRINCIPAL; PROTECTS LUNG FROM NEUTROPHIL ELASTASE NE PROTEASES; DEFICIENCY LEADS TO UNRESTRAINED ELASTASE LUNG DESTRUCTION; GENOTYPE PHENOTYPE (COMMON ALLELES: M NORMAL; S REDUCED 60 pct; Z SEVERELY REDUCED 15 pct; NULL NO PROTEIN; PI*MM NORMAL 100 pct LEVEL; PI*MS INTERMEDIATE 80 pct; PI*SS 52 pct; PI*MZ INTERMEDIATE 57 pct; PI*ZZ SEVERE DEFICIENCY 15 pct MOST AFFECTED; PI*SZ 37 pct; PI*ZZ CLINICAL DISEASE LUNG AND LIVER; Z ALLELE MISFOLDING POLYMERIZATION LIVER RETENTION; LIVER DAMAGE ACCUMULATION INTRAHEPATIC POLYMERS; DIAGNOSTIC WORKUP (SERUM AAT LEVEL (UNDER 11 MICROMOL/L 57 mg/dL THRESHOLD SEVERE DEFICIENCY; SERUM LEVEL LOW ACUTE PHASE REACTANT; GENOTYPING SERPINA1 PREFERRED; PHENOTYPING IEF ISOELECTRIC FOCUSING; SPIROMETRY FEV1/FVC OBSTRUCTIVE PATTERN COPD; LUNG VOLUMES HYPERINFLATION RV TLC; DLCO REDUCED EMPHYSEMA; HRCT CHEST (BASILAR PANACINAR EMPHYSEMA CHARACTERISTIC; UPPER LOBE EMPHYSEMA SMOKING-RELATED; AIR TRAPPING MOSAIC ATTENUATION; LIVER ASSESSMENT: LFTs AST ALT BILIRUBIN; ABDOMINAL ULTRASOUND CIRRHOSIS; BIOPSY PAS-POSITIVE DIASTASE-RESISTANT GLOBULES HEPATOCYTES; FIB-4 ELASTOGRAPHY FIBROSIS STAGING) | `text` |  |  |  |
| Alpha-1 Antitrypsin Deficiency AATD — Genetics, Pulmonary, and Hepatic Manifestations | Genetics, Diagnosis, and Phenotypes | `aatd_f2` | Augmentation Therapy and Organ Management | `select` |  |  |  |

### Asthma — `pulmonology_asthma_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Asthma — GINA 2024 Management | Diagnosis and Stepped Therapy | `asthma_f1` | Asthma Diagnosis (GINA 2024): SPIROMETRY FEV1/FVC Under LLN + Reversibility (FEV1 Over 12% and 200 mL Post-BD); Peak Flow Variability Over 10%; Bronchoprovocation (Methacholine PC20 Under 16 mg/mL); SYMPTOMS: Episodic Wheeze; Chest Tightness; Cough Night/Exercise; Dyspnea; CLASSIFY SEVERITY: Intermittent; Mild Persistent; Moderate Persistent; Severe Persistent; GINA CONTROL: Controlled (No Symptoms; No SABA); Partly Controlled; Uncontrolled; PHENOTYPES: ALLERGIC (Most Common; IgE; Atopy; Childhood); EOSINOPHILIC (Late Onset; Severe; Eos Over 300; High FeNO); ASPIRIN-EXACERBATED; EXERCISE-INDUCED; OBESITY; BIOMARKERS: FeNO (Fractional Exhaled NO; Over 25 ppb = Eosinophilic Inflammation; Predicts ICS Response); BLOOD EOS Over 300; TOTAL IgE; PERIOSTIN | `text` |  |  |  |
| Asthma — GINA 2024 Management | Diagnosis and Stepped Therapy | `asthma_f2` | GINA Stepped Care and Biologics | `select` |  |  |  |

### Asthma — `pulmonology_asthma_management_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Asthma: GINA Classification, Stepwise Therapy, Severe Asthma Biologics, and Monitoring | Asthma Diagnosis, Severity, and Biomarker Assessment | `asthma_dx` | GINA 2024: FEV1/FVC Below 0.7 Plus 12% Reversibility or Variability, ACT Score 5-25, FeNO Above 25ppb T2 High, EOS Above 300 | `select` |  |  |  |
| Asthma: GINA Classification, Stepwise Therapy, Severe Asthma Biologics, and Monitoring | Asthma Diagnosis, Severity, and Biomarker Assessment | `asthma_gina` | GINA 2024 Steps 1-5: SABA-Free Preferred, ICS-Formoterol SMART, Low-Medium-High ICS/LABA, OCS, Tiotropium Add-On -- GINA 2024 STEPWISE TREATMENT (PREFERRED CONTROLLER + RELIEVER): KEY CHANGE (GINA 2020+): SABA MONOTHERAPY RELIEVER NO LONGER RECOMMENDED (EVEN STEP 1); REASON: SABA OVER-RELIANCE ASSOCIATED WITH INCREASED MORTALITY; ICS-FORMOTEROL AS NEEDED PREFERRED RELIEVER AT ALL STEPS; STEP 1 (SYMPTOMS LESS THAN 2 DAYS/WEEK; NO NIGHTTIME; FEV1 ABOVE 80%): PREFERRED: AS-NEEDED LOW-DOSE ICS-FORMOTEROL [e.g., BUDESONIDE-FORMOTEROL 160/4.5 mcg AS NEEDED; FDA APPROVED GINA STEP 1; SYMBICORT SMART; REDUCES EXACERBATIONS vs SABA AS NEEDED [SYGMA 1/2 NEJM 2018]; ALTERNATIVE: LOW-DOSE ICS TAKEN WHENEVER SABA USED [PAIR STRATEGY]; STEP 2 (SYMPTOMS ABOVE 2/WEEK; NOT DAILY): PREFERRED: LOW-DOSE ICS DAILY + AS-NEEDED ICS-FORMOTEROL or ICS-SABA [LOW-DOSE ICS-FORMOTEROL DAILY; OR LEUKOTRIENE RECEPTOR ANTAGONIST [LTRA; MONTELUKAST 10 mg QD; ZAFIRLUKAST]]; STEP 3 (DAILY SYMPTOMS; SOME NIGHTS; FEV1 60-80%): PREFERRED: LOW-DOSE ICS-FORMOTEROL BOTH MAINTENANCE + RELIEVER [SMART; SINGLE INHALER MAINTENANCE AND RELIEVER THERAPY; BUDESONIDE-FORMOTEROL 80/4.5 OR 160/4.5; DRAMATICALLY REDUCES EXACERBATIONS [COMPASS; FACET TRIALS]; ALTERNATIVE: MEDIUM-DOSE ICS + SABA RELIEVER; STEP 4 (FREQUENTLY UNCONTROLLED; NIGHTTIME SYMPTOMS; FEV1 BELOW 60%): PREFERRED: MEDIUM-DOSE ICS-FORMOTEROL MAINTENANCE + RELIEVER; ALTERNATIVE: HIGH-DOSE ICS + LABA; ADD TIOTROPIUM [RESPIMAT; 5 mcg/day; ADD-ON AT STEP 4-5; GINA STEP 4-5 TIOTROPIUM ADD-ON: TEMPORIN TRIAL + TALLAGHT TRIAL: REDUCED EXACERBATIONS; IMPROVED FEV1 IN POORLY CONTROLLED ON ICS-LABA; FDA 2015 FOR ASTHMA ABOVE 6 YEARS]; STEP 5 (SEVERE UNCONTROLLED; HIGH-DOSE ICS-LABA + TIOTROPIUM + ADD-ON): PREFERRED: HIGH-DOSE ICS-FORMOTEROL + TIOTROPIUM + CONSIDER BIOLOGIC + MINIMIZE OCS; ORAL CORTICOSTEROIDS [OCS; 7.5-10 mg/day PREDNISOLONE; ONLY AS LAST RESORT; OCS-SPARING IS PRIMARY GOAL OF BIOLOGICS; OCS TOXICITY: OSTEOPOROSIS; DIABETES; CATARACTS; ADRENAL SUPPRESSION; HYPERTENSION; WEIGHT GAIN; TREAT MINIMUM EFFECTIVE DOSE]; ICS AGENTS: LOW-DOSE [FLUTICASONE PROPIONATE 100-250 mcg/day; BUDESONIDE 200-400 mcg/day; BECLOMETHASONE 100-200 mcg/day; CICLESONIDE 80-160 mcg/day]; MEDIUM-DOSE [FLUTICASONE PROPIONATE 250-500 mcg; BUDESONIDE 400-800 mcg]; HIGH-DOSE [FLUTICASONE PROPIONATE ABOVE 500 mcg; BUDESONIDE ABOVE 800 mcg; MOMETASONE]; LABA PAIR: FORMOTEROL [RAPID ONSET; SUITABLE AS RELIEVER IN SMART]; SALMETEROL [SLOWER ONSET; NOT FOR RELIEVER]; VILANTEROL; INDACATEROL; LTRA (MONTELUKAST [10 mg QD; ASPIRIN/NSAID-SENSITIVE ASTHMA; EXERCISE-INDUCED; RHINITIS COMORBIDITY; FDA WARNING [NEUROPSYCHIATRIC EVENTS: SUICIDALITY; MOOD CHANGES; NIGHTMARES; DISCONTINUE IF BEHAVIORAL CHANGE; BOX WARNING 2020]; ZAFIRLUKAST]; THEOPHYLLINE [NARROW THERAPEUTIC INDEX; DRUG INTERACTIONS; NAUSEA; RARELY USED NOW]; MACROLIDE ADD-ON [AZITHROMYCIN 250 mg 3x/WEEK; HERALD TRIAL + AZALEA TRIAL: REDUCES EXACERBATIONS IN UNCONTROLLED ASTHMA REGARDLESS OF T2 PHENOTYPE; NON-EOSINOPHILIC ASTHMA BENEFIT; ANTI-INFLAMMATORY + ANTIMICROBIAL MECHANISM; QTc MONITORING]; BRONCHIAL THERMOPLASTY [BT; OUTPATIENT PROCEDURE; RADIOFREQUENCY ABLATION OF AIRWAY SMOOTH MUSCLE; 3 BRONCHOSCOPY SESSIONS 3 WEEKS APART; AIR2 TRIAL: IMPROVES QOL + REDUCES SEVERE EXACERBATIONS IN REFRACTORY ASTHMA; FDA 2010; SELECTED SEVERE REFRACTORY NOT BIOLOGIC CANDIDATE; AEs: EXACERBATION POST-PROCEDURE; HEMOPTYSIS; PNEUMOTHORAX; LONG-TERM 5-YEAR BENEFIT MAINTAINED] | `text` |  |  |  |
| Asthma: GINA Classification, Stepwise Therapy, Severe Asthma Biologics, and Monitoring | Severe Asthma Biologics: Anti-IgE, Anti-IL-5, Anti-IL-4/13, Anti-TSLP | `asthma_bio` | Omalizumab EXTRA Anti-IgE 150-375mg Q2-4W, Mepolizumab DREAM/MENSA 100mg SQ Q4W EOS Above 300, Benralizumab SIROCCO 30mg Q8W, Dupilumab QUEST 300mg Q2W, Tezepelumab NAVIGATOR 210mg Q4W | `select` |  |  |  |
| Asthma: GINA Classification, Stepwise Therapy, Severe Asthma Biologics, and Monitoring | Severe Asthma Biologics: Anti-IgE, Anti-IL-5, Anti-IL-4/13, Anti-TSLP | `asthma_notes` | Asthma Management Notes and Pulmonology/Allergy-Immunology/ENT/Pharmacy/Respiratory Therapy/Nursing/Social Work Coordination | `textarea` |  |  |  |

### Asthma Biologics — `pulmonology_asthma_biologics_cf`

Screen: 1 page(s) · 2 section(s) · 9 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Asthma: Step Therapy and Severe/Eosinophilic Asthma Management | Severity, Control, and Phenotyping | `asthma_control` | Asthma Control Level (GINA 2023) | `select` |  |  |  |
| Asthma: Step Therapy and Severe/Eosinophilic Asthma Management | Severity, Control, and Phenotyping | `asthma_phenotype` | Asthma Phenotype for Biologic Selection | `select` |  |  |  |
| Asthma: Step Therapy and Severe/Eosinophilic Asthma Management | Severity, Control, and Phenotyping | `asthma_feno` | Biomarkers for Biologic Selection — FeNO (ppb): below 25 low type 2 inflammation; 25-50 intermediate; above 50 high (strong ICS response; dupilumab benefit); blood eosinophils: above 300: IL-5 biologics (mepolizumab, benralizumab) and dupilumab highly effective; 150-299: some benefit; below 150: tezepelumab or dupilumab; total IgE (IU/mL): omalizumab dosing by IgE + weight; elevated IgE with allergen sensitivity: omalizumab; skin prick testing or specific IgE for allergen sensitization; sputum eosinophils (research/specialist centers; more sensitive than blood eosinophils but invasive) | `text` |  |  |  |
| Asthma: Step Therapy and Severe/Eosinophilic Asthma Management | GINA Step Therapy and Biologics | `asthma_gina_steps` | GINA 2023 Step Therapy | `select` |  |  |  |
| Asthma: Step Therapy and Severe/Eosinophilic Asthma Management | GINA Step Therapy and Biologics | `asthma_biologics_il5` | IL-5 Pathway Biologics (Eosinophilic Asthma) | `select` |  |  |  |
| Asthma: Step Therapy and Severe/Eosinophilic Asthma Management | GINA Step Therapy and Biologics | `asthma_biologics_il4_13` | IL-4/IL-13 and IgE Biologics | `select` |  |  |  |
| Asthma: Step Therapy and Severe/Eosinophilic Asthma Management | GINA Step Therapy and Biologics | `asthma_tezepelumab` | Tezepelumab (Tezspire) — Type 2-Low and Broad Coverage | `select` |  |  |  |
| Asthma: Step Therapy and Severe/Eosinophilic Asthma Management | GINA Step Therapy and Biologics | `asthma_ocs_management` | Oral Corticosteroid Reduction and Adrenal Suppression | `select` |  |  |  |
| Asthma: Step Therapy and Severe/Eosinophilic Asthma Management | GINA Step Therapy and Biologics | `asthma_notes` | Asthma Management Notes and Pulmonology/Allergy-Immunology/ENT Coordination | `textarea` |  |  |  |

### Asthma Management — `asthma_management_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Asthma Management Visit | Patient & Asthma Classification | `patientId` | Patient | `typeahead` | Y |  |  |
| Asthma Management Visit | Patient & Asthma Classification | `visitDate` | Visit Date | `date` | Y |  |  |
| Asthma Management Visit | Patient & Asthma Classification | `provider` | Provider (PCP / Pulmonologist / Allergist) | `typeahead` | Y |  |  |
| Asthma Management Visit | Patient & Asthma Classification | `asthmaType` | Asthma Phenotype | `select` | Y |  |  |
| Asthma Management Visit | Patient & Asthma Classification | `severity` | Asthma Severity / GINA Step | `select` | Y |  |  |
| Asthma Management Visit | Asthma Control Assessment | `acqScore` | ACQ-6 (Asthma Control Questionnaire) | `number` |  |  |  |
| Asthma Management Visit | Asthma Control Assessment | `actScore` | ACT (Asthma Control Test, 25 max = fully controlled) | `number` |  |  |  |
| Asthma Management Visit | Asthma Control Assessment | `symptoms` | Symptom Assessment | `textarea` | Y |  |  |
| Asthma Management Visit | Asthma Control Assessment | `peakFlowStatus` | Spirometry / Peak Flow | `textarea` | Y |  |  |
| Asthma Management Visit | Treatment & Action Plan | `controllerMeds` | Controller Medications | `textarea` | Y |  |  |
| Asthma Management Visit | Treatment & Action Plan | `actionPlan` | Written Asthma Action Plan | `textarea` | Y |  |  |
| Asthma Management Visit | Treatment & Action Plan | `triggers` | Trigger Avoidance Plan | `textarea` | Y |  |  |

### Bronchiectasis — `pulmonology_bronchiectasis_cf`

Screen: 1 page(s) · 3 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Bronchiectasis: Diagnosis, Etiology Workup, Airway Clearance, and Long-Term Management | Bronchiectasis Diagnosis, Etiology Evaluation, and Severity Scoring | `be_class` | Bronchiectasis HRCT Morphology: Cylindrical Tubular Mild; Varicose Beaded Moderate; Cystic Saccular Severe; Signet Ring Sign Airway Diameter Exceeds Vessel; Tram Track Sign Airway Wall Thickening; Tree-in-Bud NTM or Active Infection; Distribution: Lower Lobe Both Idiopathic Post-Infectious; Upper Lobe CF PCD; Middle Lobe NTM MAC; Etiology Workup: Post-Infectious Most Common Pneumonia Pertussis TB; COPD Overlap; ABPA Aspergillus; NTM Non-Tuberculous Mycobacteria MAC Abscessus; Alpha-1 Antitrypsin; Immunodeficiency CVID Hypogammaglobulinemia IGIV; Primary Ciliary Dyskinesia PCD; Rheumatoid Arthritis Sjogren; GERD Aspiration; Yellow Nail; Marfan; BEIS Score; FACED Score; E-FACED; BSI Bronchiectasis Severity Index | `select` |  |  |  |
| Bronchiectasis: Diagnosis, Etiology Workup, Airway Clearance, and Long-Term Management | Bronchiectasis Diagnosis, Etiology Evaluation, and Severity Scoring | `be_features` | Bronchiectasis Clinical Features and Monitoring: Chronic Productive Cough Purulent Sputum; Daily Sputum Volume; Dyspnea MRC Scale; Hemoptysis Mild to Massive; Fatigue; Weight Loss; Recurrent Lower Respiratory Infections; Colonization H. influenzae P. aeruginosa S. aureus; Spirometry FEV1 FVC Obstructive Pattern; PFTs TLC RV Air Trapping; 24-Hour Sputum Volume; Sputum Culture Q3-6M; HRCT Q5Y Stable Q2Y Progressive; 6MWT; Pulse Oximetry Rest Exertion; CXR Annual; CBC CMP; Exacerbation Definition: Increase Cough Sputum Purulence Dyspnea; Systemic Inflammation; Require Antibiotic Treatment -- MONITORING AND EXACERBATIONS: CLINICAL MONITORING: SPUTUM MICROBIOLOGY [Q3-6 MONTHS STABLE; EACH EXACERBATION; INCLUDES NTM CULTURE 3 SPECIMENS/YEAR; P. AERUGINOSA CULTURES CRITICAL; CHRONIC COLONIZATION vs ACUTE INFECTION DISTINGUISH]; SPIROMETRY [ANNUALLY; FEV1 DECLINE RATE; OBSTRUCTIVE OR MIXED PATTERN; REVERSIBILITY]; 6-MINUTE WALK TEST [DISTANCE; DESATURATION]; CBC [LEUKOCYTOSIS NEUTROPHILIA INFLAMMATION; EOSINOPHILIA ABPA]; CRP ESR [ACTIVITY MARKERS]; HRCT [Q5Y STABLE DISEASE; Q2Y PROGRESSIVE OR YOUNG; MORPHOLOGICAL CHANGE; NEW AREAS]; EXACERBATION DEFINITION [BTS GUIDELINE]: DETERIORATION IN 3 OR MORE SYMPTOMS: COUGH; SPUTUM VOLUME/CONSISTENCY; SPUTUM PURULENCE; BREATHLESSNESS/EXERCISE TOLERANCE; FATIGUE/MALAISE; HEMOPTYSIS; ACCOMPANIED SYSTEMIC INFLAMMATION (CRP ELEVATION); TREATMENT REQUIRES ANTIBIOTICS; EXACERBATION MANAGEMENT: MILD-MODERATE [OUTPATIENT ORAL ANTIBIOTICS]: H. INFLUENZAE [AMOXICILLIN-CLAVULANATE 875 mg BID 14D; DOXYCYCLINE 100 mg BID]; P. AERUGINOSA [CIPROFLOXACIN 750 mg BID 14D; SENSITIVITY-GUIDED; RESISTANCE COMMON]; SPUTUM CULTURE-DIRECTED; SEVERE [INTRAVENOUS]: P. AERUGINOSA [PIPERACILLIN-TAZOBACTAM; CEFEPIME; TOBRAMYCIN; COLISTIN; COMBINATION; MDR PSEUDOMONAS CHALLENGING]; DURATION [ABOVE 14 DAYS; SOME GUIDE 21 DAYS]; HEMOPTYSIS [MILD: INCREASED ANTIBIOTICS; MASSIVE ABOVE 250mL: INTERVENTIONAL RADIOLOGY BRONCHIAL ARTERY EMBOLIZATION BAE] | `text` |  |  |  |
| Bronchiectasis: Diagnosis, Etiology Workup, Airway Clearance, and Long-Term Management | Bronchiectasis Treatment: Airway Clearance, Inhaled Antibiotics, and Long-Term Suppression | `be_treatment` | Airway Clearance Therapy: Chest Physiotherapy CPT Active Cycle of Breathing ACBT; Oscillating PEP Acapella Flutter; High-Frequency Chest Wall Oscillation HFCWO Vest; Autogenic Drainage Self-Drainage; Hypertonic Saline 7% 4-6mL Q12H Pre-Clearance; Isotonic 0.9% Less Effective; DNase Pulmozyme ONLY CF Not Non-CF May Worsen; Inhaled Mucolytics Bromhexine; Bronchodilators SABA SAMA LABA LAMA; Inhaled Antibiotics Chronic P. aeruginosa: Tobramycin 300mg Q12H ORBIT 28-On 28-Off; Colistimethate Inhaled Bethkis Bramitob; Aztreonam Lysine; Ciprofloxacin Dry Powder DPI; Long-Term Macrolide Azithromycin 250mg 3x/Week or 500mg QD BAT; Reduce Exacerbations 50%; NTM MAC Treatment ATS 2020: Azithromycin+Ethambutol+Rifampin; 12M Culture-Negative; Surgery Resection Localized Failed Medical | `select` |  |  |  |
| Bronchiectasis: Diagnosis, Etiology Workup, Airway Clearance, and Long-Term Management | Bronchiectasis Treatment: Airway Clearance, Inhaled Antibiotics, and Long-Term Suppression | `be_notes_detail` | Bronchiectasis Management Plan and Notes: HRCT Morphology Distribution, FEV1 Trend, Chronic Colonizing Organisms, Inhaled Antibiotic Regimen, Airway Clearance Technique, Long-Term Macrolide, NTM Treatment Status, Exacerbation Frequency, Annual Sputum Cultures, Supplemental Oxygen, Pulmonary Rehab Status, Coordination Notes | `textarea` |  |  |  |
| Bronchiectasis: Diagnosis, Etiology Workup, Airway Clearance, and Long-Term Management | Bronchiectasis Management Notes | `be_mgmt_notes` | Bronchiectasis Management Notes and Pulmonology/Infectious Disease NTM/Respiratory Therapy Airway Clearance/Immunology CVID/Genetics CF PCD/Radiology HRCT/Microbiology Culture/Pharmacy Inhaled Antibiotics/Dietitian Nutrition/PT Pulmonary Rehab/Nursing/Surgery Resection/Social Work Coordination | `textarea` |  |  |  |

### Bronchoscopy F/U — `bronchoscopy_followup_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Bronchoscopy Follow-up | Procedure Summary | `procedure_date` | Bronchoscopy Date | `date` |  |  |  |
| Bronchoscopy Follow-up | Procedure Summary | `indication` | Indication | `select` |  |  |  |
| Bronchoscopy Follow-up | Procedure Summary | `technique` | Technique | `select` |  |  |  |
| Bronchoscopy Follow-up | Procedure Summary | `biopsy_taken` | Biopsy / samples obtained | `checkbox` |  |  |  |
| Bronchoscopy Follow-up | Procedure Summary | `biopsy_result` | Biopsy Result (preliminary or final) | `text` |  |  |  |
| Bronchoscopy Follow-up | Post-Procedure Assessment | `days_post_procedure` | Days Post-Procedure | `number` |  |  |  |
| Bronchoscopy Follow-up | Post-Procedure Assessment | `pneumothorax` | Pneumothorax (check CXR if biopsy done) | `checkbox` |  |  |  |
| Bronchoscopy Follow-up | Post-Procedure Assessment | `bleeding` | Bleeding | `select` |  |  |  |
| Bronchoscopy Follow-up | Post-Procedure Assessment | `fever` | Post-procedure fever | `checkbox` |  |  |  |
| Bronchoscopy Follow-up | Follow-up Plan | `ct_chest_ordered` | CT chest ordered for follow-up | `checkbox` |  |  |  |
| Bronchoscopy Follow-up | Follow-up Plan | `repeat_bronch_planned` | Repeat bronchoscopy planned | `checkbox` |  |  |  |
| Bronchoscopy Follow-up | Follow-up Plan | `notes` | Assessment and Plan | `textarea` |  |  |  |

### COPD — `pulmonology_copd_management_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| COPD: GOLD Staging, Bronchodilators, Inhaled Therapy, Exacerbation Management, and Interventional Options | COPD Diagnosis, GOLD Staging, and Pharmacotherapy by Grade | `copd_class` | GOLD 2023 Spirometry: Post-BD FEV1/FVC Below 0.70; GOLD 1-4 FEV1; ABDE Groups: A Mild Low-Risk, B Dyspnea, D High-Exacerbation+Dyspnea, E High-Exacerbation; mMRC CAT Symptom Scores; Emphysema Chronic Bronchitis | `select` |  |  |  |
| COPD: GOLD Staging, Bronchodilators, Inhaled Therapy, Exacerbation Management, and Interventional Options | COPD Diagnosis, GOLD Staging, and Pharmacotherapy by Grade | `copd_pharma` | COPD Pharmacotherapy Escalation: SABA/SAMA Rescue; LAMA Tiotropium UPLIFT OS; LABA+LAMA Umeclidinium+Vilanterol IMPACT; LABA+ICS Salmeterol/Fluticasone; Triple Budesonide/Glycopyrrolate/Formoterol ETHOS; Roflumilast PDE4; Azithromycin Macrolide -- COPD PHARMACOTHERAPY [GOLD 2023; STEPWISE]: SHORT-ACTING BRONCHODILATORS [RESCUE]: SABA [SHORT-ACTING BETA-2 AGONIST; SALBUTAMOL/ALBUTEROL 2.5 mg NEB OR 90 mcg MDI PRN Q4-6H; IPRATROPIUM/ALBUTEROL COMBIVENT DUO FOR BREAKTHROUGH; FASTEST ONSET 15 MIN; DURATION 4-6H]; SAMA [SHORT-ACTING MUSCARINIC ANTAGONIST; IPRATROPIUM 0.5 mg NEB OR 17 mcg MDI PRN; DURATION 6-8H]; LONG-ACTING MUSCARINIC ANTAGONISTS [LAMA; FIRST-LINE MAINTENANCE]: TIOTROPIUM [SPIRIVA; 18 mcg HANDIHALER QD; UPLIFT TRIAL NEJM 2008: TIOTROPIUM vs PLACEBO 4 YEARS: FEV1 DECLINE SLOWED; EXACERBATIONS REDUCED 16%; HOSPITALIZATIONS REDUCED; MORTALITY TREND IMPROVEMENT; NS OS BENEFIT; STANDARD LAMA; ALSO RESPIMAT 2.5 mcg x2 PUFFS QD [LESS CV RISK THAN 5 mcg RESPIMAT]]; UMECLIDINIUM [INCRUSE; 62.5 mcg QD]; ACLIDINIUM [TUDORZA; 400 mcg BID; TWICE DAILY]; GLYCOPYRROLATE [BEVESPI+FORMOTEROL; LONHALA MAGNAIR NEVO]; LONG-ACTING BETA-2 AGONISTS [LABA]: FORMOTEROL [FORADIL; 12 mcg BID; ONSET 3 MIN; DURATION 12H]; SALMETEROL [SEREVENT; 50 mcg BID; DURATION 12H]; OLODATEROL [STRIVERDI; 5 mcg QD; DURATION 24H]; INDACATEROL [ARCAPTA; 75 mcg QD; ONCE DAILY]; COMBINATION INHALERS [STEPWISE]: LABA+LAMA [SUPERIOR TO MONO FOR FEV1 + EXACERBATION REDUCTION; PREFERRED GROUP B/E]: UMECLIDINIUM+VILANTEROL [ANORO ELLIPTA; 62.5/25 mcg QD]; TIOTROPIUM+OLODATEROL [STIOLTO; 5/5 mcg QD]; GLYCOPYRROLATE+FORMOTEROL [BEVESPI AEROSPHERE]; LABA+ICS [PREFERRED IF EOSINOPHILS ABOVE 300 OR ASTHMA OVERLAP]: SALMETEROL+FLUTICASONE [ADVAIR; 50/500 mcg BID]; FORMOTEROL+BUDESONIDE [SYMBICORT; 4.5/160 OR 4.5/320 mcg BID]; TRIPLE THERAPY [LABA+LAMA+ICS; GOLD E WITH EOSINOPHILS ABOVE 300; STEP UP FROM DUAL]: BUDESONIDE+GLYCOPYRROLATE+FORMOTEROL [BREZTRI AEROSPHERE; ETHOS TRIAL NEJM 2020: TRIPLE vs LABA+LAMA: MODERATE/SEVERE EXACERBATION RATE REDUCTION 23.5%; EOSINOPHIL ABOVE 150 BENEFIT]; FLUTICASONE FUROATE+UMECLIDINIUM+VILANTEROL [TRELEGY ELLIPTA; IMPACT TRIAL LANCET 2018: TRIPLE vs LABA+LAMA: EXACERBATIONS REDUCED 25% [EOSINOPHIL-DEPENDENT]; PNEUMONIA RISK ICS [NNH 20 PER YEAR]]; ICS SIDE EFFECTS [COPD]: PNEUMONIA [ESPECIALLY FLUTICASONE PROPIONATE]; THRUSH; OSTEOPOROSIS; DYSPHONIA; RINSE MOUTH AFTER; ICS WITHDRAWAL [IF EOSINOPHILS BELOW 100: CONSIDER ICS WITHDRAWAL WITHOUT INCREASING EXACERBATIONS; FLAME TRIAL]; ROFLUMILAST [DALIRESP; ORAL PDE4 INHIBITOR; INDICATION [FEV1 BELOW 50% + CHRONIC BRONCHITIS + HIGH EXACERBATOR]; REACT TRIAL: EXACERBATION REDUCTION ON TOP OF LABA+LAMA; 500 mcg QD; SIDE EFFECTS [NAUSEA; DIARRHEA; WEIGHT LOSS; PSYCHIATRIC: SUICIDAL IDEATION [RARE]]; AZITHROMYCIN [MACROLIDE; ALBERT TRIAL NEJM 2011: AZITHROMYCIN 250 mg QD vs PLACEBO 1 YEAR: EXACERBATIONS 1.48 vs 1.83 [HR 0.73]; EX-SMOKERS + MODERATE RISK; HEARING EVALUATION BEFORE; QTc MONITORING; NTM CONCERN; LOW-DOSE ONCE DAILY OR 3x/WEEK] | `text` |  |  |  |
| COPD: GOLD Staging, Bronchodilators, Inhaled Therapy, Exacerbation Management, and Interventional Options | Acute COPD Exacerbations, Oxygen Therapy, and Surgical Options | `copd_ae` | AECOPD: Antibiotics if Purulent Sputum or CRP; Prednisone 40mg x5 Days REDUCE; NPPV BiPAP; Controlled O2 SpO2 88-92%; LVRS NETT Upper Lobe Emphysema; Endobronchial Valve LIBERATE; Lung Transplant FEV1 Below 20%; Pulmonary Rehabilitation | `select` |  |  |  |
| COPD: GOLD Staging, Bronchodilators, Inhaled Therapy, Exacerbation Management, and Interventional Options | Acute COPD Exacerbations, Oxygen Therapy, and Surgical Options | `copd_notes` | COPD Management Notes and Pulmonology/Thoracic Surgery/Respiratory Therapy/Cardiac Rehab/Pharmacy/Physical Therapy/Palliative Care/Social Work Coordination | `textarea` |  |  |  |

### COPD — `pulmonology_copd_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| COPD — GOLD Classification and Management | GOLD Classification and Pharmacotherapy | `copd_f1` | COPD Diagnosis (GOLD 2024): POST-BRONCHODILATOR FEV1/FVC Under 0.70 Required; SPIROMETRY GRADES: GOLD 1 FEV1 Over 80%; GOLD 2 50-80%; GOLD 3 30-50%; GOLD 4 Under 30%; ABE GROUPS (Symptoms + Exacerbations): GROUP A Low Risk Few Symptoms mMRC 0-1 CAT Under 10; GROUP B Low Risk More Symptoms mMRC 2+ CAT 10+; GROUP E High Risk (2+ Moderate or 1+ Hospitalization); SYMPTOMS: mMRC Dyspnea Scale; CAT COPD Assessment Test; DIAGNOSIS PEARLS: Smoker Over 40; Progressive Dyspnea; Chronic Cough; OVERLAP ASTHMA-COPD (ACO): Reversibility; Eosinophilia; Atopy; WORK-UP: CXR Hyperinflation; CT Emphysema Bronchiectasis; ABG Severe; Echo Cor Pulmonale; ALPHA-1 ANTITRYPSIN Screen All COPD; Lab AAT Level | `text` |  |  |  |
| COPD — GOLD Classification and Management | GOLD Classification and Pharmacotherapy | `copd_f2` | COPD Pharmacotherapy | `select` |  |  |  |

### COPD Exacerbation Prevention — `pulmonology_copd_exacerbation_prevention_cf`

Screen: 1 page(s) · 3 section(s) · 15 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| COPD Exacerbation Prevention and Management | Exacerbation Risk Assessment | `copd_ex_history` | Exacerbation History (Prior Year) | `select` |  |  |  |
| COPD Exacerbation Prevention and Management | Exacerbation Risk Assessment | `copd_exacerbation_frequency` | Number of Exacerbations in Past 12 Months (moderate: needs antibiotic and/or steroid; severe: requires hospitalization) | `text` |  |  |  |
| COPD Exacerbation Prevention and Management | Exacerbation Risk Assessment | `copd_cat_score` | CAT Score (COPD Assessment Test, 0-40) — below 10: low symptom burden; 10-20: moderate; above 20: high; guides intensification | `text` |  |  |  |
| COPD Exacerbation Prevention and Management | Exacerbation Risk Assessment | `copd_blood_eosinophils` | Blood Eosinophils (cells/mcL) — above 300 cells/mcL: ICS most beneficial; 100-300: ICS added value; below 100: ICS less helpful, pneumonia risk may outweigh benefit | `text` |  |  |  |
| COPD Exacerbation Prevention and Management | Exacerbation Risk Assessment | `copd_fev1` | FEV1 % Predicted (post-bronchodilator) and GOLD Stage — I: above 80%; II: 50-79%; III: 30-49%; IV: below 30% | `text` |  |  |  |
| COPD Exacerbation Prevention and Management | Inhaler and Pharmacologic Optimization | `copd_current_inhaler` | Current Inhaler Regimen | `select` |  |  |  |
| COPD Exacerbation Prevention and Management | Inhaler and Pharmacologic Optimization | `copd_ics_justification` | ICS Justification (if prescribed) | `select` |  |  |  |
| COPD Exacerbation Prevention and Management | Inhaler and Pharmacologic Optimization | `copd_roflumilast` | Roflumilast (Daliresp) / Ensifentrine (Ohtuvayre) | `select` |  |  |  |
| COPD Exacerbation Prevention and Management | Inhaler and Pharmacologic Optimization | `copd_azithromycin` | Azithromycin Prophylaxis for Exacerbation Prevention | `select` |  |  |  |
| COPD Exacerbation Prevention and Management | Non-Pharmacologic Prevention | `copd_smoking` | Smoking Cessation Status | `select` |  |  |  |
| COPD Exacerbation Prevention and Management | Non-Pharmacologic Prevention | `copd_vaccinations` | Vaccination Status | `select` |  |  |  |
| COPD Exacerbation Prevention and Management | Non-Pharmacologic Prevention | `copd_rehab` | Pulmonary Rehabilitation | `select` |  |  |  |
| COPD Exacerbation Prevention and Management | Non-Pharmacologic Prevention | `copd_exacerbation_action_plan` | Written Exacerbation Action Plan | `select` |  |  |  |
| COPD Exacerbation Prevention and Management | Non-Pharmacologic Prevention | `copd_o2_suitability` | Home Oxygen Therapy Assessment | `select` |  |  |  |
| COPD Exacerbation Prevention and Management | Non-Pharmacologic Prevention | `copd_ex_notes` | COPD Exacerbation Prevention Notes and Care Coordination | `textarea` |  |  |  |

### COPD and Exacerbation — `pulmonology_copd_exacerbation_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| COPD — GOLD Staging, AECOPD, NIV, Triple Therapy | Stable COPD Assessment and Management | `gold_staging` | GOLD Spirometric Grades, ABE Symptom Groups, and Maintenance Inhaler Selection (COPD GOLD STAGING 2024: SPIROMETRY POST-BRONCHODILATOR: GOLD 1: FEV1 >=80% predicted (mild); GOLD 2: FEV1 50-79% (moderate); GOLD 3: FEV1 30-49% (severe); GOLD 4: FEV1 <30% (very severe); DIAGNOSIS: FEV1/FVC <0.70 post-bronchodilator + symptoms + exposure; ABE ASSESSMENT GROUPS (GOLD 2023 REVISED): GROUP A: low symptoms + low risk; CAT <10; mMRC 0-1; 0-1 exacerbations (no hospitalization); GROUP B: high symptoms; CAT >=10 or mMRC >=2; 0-1 exacerbations; GROUP E: HIGH EXACERBATION RISK (formerly C+D); >=2 exacerbations or >=1 hospitalization; TREATMENT BY GROUP: GROUP A: SABA or SAMA PRN (bronchodilator PRN); LAMA or LABA if persistent symptoms; GROUP B: LAMA + LABA (DUAL BRONCHODILATOR) as initial maintenance; GROUP E: LAMA + LABA + ICS (TRIPLE THERAPY) if blood eosinophils >=300; LAMA + LABA if eosinophils <300; ADD ROFLUMILAST: chronic bronchitis phenotype + FEV1 <50% + >=1 exacerbation/year; INHALER CLASSES: LAMA (LONG-ACTING MUSCARINIC ANTAGONIST): tiotropium (Spiriva; 18 mcg QD); umeclidinium (Incruse; 62.5 mcg QD); aclidinium; glycopyrronium; glycopyrrolate; LABA (LONG-ACTING BETA-2 AGONIST): formoterol; salmeterol; indacaterol; vilanterol; olodaterol; ICS (INHALED CORTICOSTEROID): fluticasone; budesonide; beclomethasone; COMBINATION DEVICES: LAMA+LABA: UMECLIDINIUM/VILANTEROL (Anoro); TIOTROPIUM/OLODATEROL (Stiolto); GLYCOPYRROLATE/FORMOTEROL (Bevespi); TRIPLE THERAPY: FLUTICASONE FUROATE/UMECLIDINIUM/VILANTEROL (Trelegy Ellipta); BUDESONIDE/GLYCOPYRROLATE/FORMOTEROL (Breztri Aerosphere); EVIDENCE FOR TRIPLE: TRILOGY/TRINITY/IMPACT: reduction in exacerbations; mortality benefit in high eosinophil subgroups (IMPACT); BLOOD EOSINOPHILS GUIDE ICS: >=300: benefit likely; 100-300: possible benefit; <100: no benefit; SABA RESCUE: short-acting beta-agonist (albuterol, levalbuterol) for acute symptom relief | `text` |  |  |  |
| COPD — GOLD Staging, AECOPD, NIV, Triple Therapy | Stable COPD Assessment and Management | `roflumilast` | Roflumilast Mechanism, ADD-ON Role, and COPD Phenotyping | `select` |  |  |  |
| COPD — GOLD Staging, AECOPD, NIV, Triple Therapy | Acute COPD Exacerbation Management | `aecopd_tx` | AECOPD Severity Classification, SABA/SAMA Nebulization, and Systemic Steroids (ACUTE EXACERBATION OF COPD (AECOPD): DEFINITION: acute worsening of respiratory symptoms beyond day-to-day variation; TRIGGERING EVENT: viral (rhinovirus, influenza, RSV — >50%); bacterial (H. influenzae, S. pneumoniae, M. catarrhalis, P. aeruginosa-severe); air pollution; SEVERITY CLASSIFICATION: MILD: outpatient management; increased rescue inhaler use only; MODERATE: SABA + oral antibiotics + corticosteroids; SEVERE: ED visit or hospitalization; VERY SEVERE: respiratory failure; INHALED BRONCHODILATORS: SHORT-ACTING BETA-2 AGONIST (SABA): albuterol MDI + spacer or NEBULIZATION 2.5 mg Q4h; SHORT-ACTING ANTICHOLINERGIC (SAMA): IPRATROPIUM BROMIDE 0.5 mg nebulized Q4-6h; COMBINED SABA + SAMA NEBULIZATION (DUONEB): efficient; SYSTEMIC CORTICOSTEROIDS: PREDNISONE 40 mg PO for 5 DAYS (GOLD 2024); SHORTER COURSE (5 days) as effective as 14 days (REDUCE trial); METHYLPREDNISOLONE 40-80 mg IV for hospitalized; REDUCE GI RISK: take with food; ANTIBIOTICS: INDICATION: increase in sputum purulence + sputum volume + dyspnea (any 2 of 3 Anthonisen criteria); ALL SEVERE AECOPD (hospitalized); CHOICE: AMOXICILLIN-CLAVULANATE; AZITHROMYCIN; DOXYCYCLINE; RESPIRATORY FLUOROQUINOLONE (levofloxacin, moxifloxacin) if P. aeruginosa risk or treatment failure; SPUTUM CULTURE: if hospitalized, severe, recent antibiotics; OXYGEN THERAPY: target SpO2 88-92% (COPD + hypercapnia risk); HIGH FLOW O2 can suppress hypoxic drive + cause hypercapnia; VENTURI MASK: precise FiO2; CONTROLLED O2: titrate; CLINICAL DETERIORATION: WORSENING HYPERCAPNIA or ACIDOSIS = NIV indication; AECOPD DISCHARGE CRITERIA: clinically improved; on regular maintenance therapy; off IV medications >=24h; patient understands medication changes; PREVENTION: pneumococcal + influenza vaccination; smoking cessation; GOLD-guided maintenance therapy | `text` |  |  |  |
| COPD — GOLD Staging, AECOPD, NIV, Triple Therapy | Acute COPD Exacerbation Management | `niv_copd` | NIPPV/BiPAP Protocol for Hypercapnic Respiratory Failure and ICU Criteria | `select` |  |  |  |

### CTD-ILD / Non-IPF ILD — `pulmonology_ild_ctd_cf`

Screen: 1 page(s) · 3 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| CTD-ILD and Non-IPF Interstitial Lung Disease: Diagnosis, Patterns, and Immunosuppression | Non-IPF ILD Diagnosis: HRCT Patterns, Multidisciplinary Diagnosis, and CTD Screen | `ild_class` | Non-IPF ILD Classification and Patterns: NSIP Nonspecific Interstitial Pneumonia: Ground Glass Bilateral Basal Subpleural Sparing; Most Common CTD-ILD; RA Systemic Sclerosis Myositis Sjogren Overlap; Good Prognosis Immunosuppression; COP Cryptogenic Organizing Pneumonia Boop: Consolidation Migration; Peribronchovascular Subpleural; Prednisone Response 80% Excellent; Infectious Differential; DIP Desquamative Interstitial Pneumonia: Smokers Ground Glass Macrophages; Quit Smoking Good Prognosis; RB-ILD Respiratory Bronchiolitis ILD Smokers Centrilobular; LIP Lymphoid Interstitial Pneumonia Sjogren HIV; CHP Chronic Hypersensitivity Pneumonitis: Antigen Exposure Bird Feather Mold; Upper Lobe Tree-in-Bud Bronchovascular Thickening; Antigen Avoidance Key; CPFE Combined Pulmonary Fibrosis Emphysema; PPFE Pleuroparenchymal Fibroelastosis; CTD-ILD: RA-ILD UIP NSIP; Systemic Sclerosis SSc-ILD NSIP Most Common; Polymyositis Dermatomyositis NSIP COP Anti-Jo1 Antisynthetase; Sjogren LIP; MCTD; SLE Acute Lupus Pneumonitis; Idiopathic Inflammatory Myopathy IIM Rapidly Progressive ILD; Diagnosis: HRCT Gold Standard Pattern; BAL Lavage; Surgical Lung Biopsy VATS If Uncertain; MDD Multidisciplinary Discussion Pulm Radiology Pathology Rheumatology | `select` |  |  |  |
| CTD-ILD and Non-IPF Interstitial Lung Disease: Diagnosis, Patterns, and Immunosuppression | Non-IPF ILD Diagnosis: HRCT Patterns, Multidisciplinary Diagnosis, and CTD Screen | `ild_monitoring` | ILD Monitoring Schedule and Progression Criteria | `text` |  |  |  |
| CTD-ILD and Non-IPF Interstitial Lung Disease: Diagnosis, Patterns, and Immunosuppression | CTD-ILD and Non-IPF ILD Treatment: Immunosuppression and Antifibrotics | `ild_treatment` | Non-IPF ILD Treatment by Pattern and CTD Cause: NSIP-CTD General: Prednisone 0.5mg/kg/day Taper Plus Steroid-Sparing; Mycophenolate Mofetil MMF 2-3g/day First-Line Steroid-Sparing PANTHER-IPF Established; Azathioprine 2mg/kg/day Alternative; Hydroxychloroquine Adjunct SLE Sjogren; SSc-ILD: Mycophenolate SLS2 Comparable Cyclophosphamide Without Toxicity; Nintedanib Ofev 150mg BID SSc-ILD SENSCIS Trial Reduces FVC Decline 44% FDA 2019; Tocilizumab IL-6R focuSSced Trial Reduces FVC Decline FDA 2021 SSc Autoantibody Positive; Rituximab Emerging SSc Refractory; COP Prednisone: 60mg/day 1-4W Then Taper Over 6 Months; High Relapse Rate Taper Monitor; CHP: Antigen Avoidance First; Prednisone Acute; Nintedanib Progressive Despite Antigen Avoidance; MMF Rituximab Emerging CHP Fibrotic; IIM-ILD Myositis: Prednisone Plus Steroid-Sparing; Rituximab Refractory IIM-ILD; Calcineurin Inhibitor Tacrolimus MDA5 Rapid Acute; RA-ILD: Rituximab Anti-CD20 Best Evidence RA-ILD; Abatacept Emerging; Stop Methotrexate If ILD Progressive; Nintedanib RA Fibrotic Pattern Emerging; Tofacitinib Caution RA-ILD Signal; Lung Transplant All Progressive End-Stage; Progressive Pulmonary Fibrosis PPF New Category: Any Non-IPF ILD That Progresses FVC Decline Honeycombing Nintedanib INBUILD Trial 57 Histologies PPF Reduces FVC Decline 107mL vs 211mL Year | `select` |  |  |  |
| CTD-ILD and Non-IPF Interstitial Lung Disease: Diagnosis, Patterns, and Immunosuppression | CTD-ILD and Non-IPF ILD Treatment: Immunosuppression and Antifibrotics | `ild_notes_detail` | CTD-ILD Management Plan and Notes: HRCT Pattern NSIP COP UIP CHP, CTD Diagnosis and Autoantibodies, FVC DLCO Baseline and Trend, 6MWT Distance and Desaturation, Biopsy Result If Done, Antigen Identified and Removed CHP, Prednisone Current Dose, Steroid-Sparing MMF AZA, SSc Nintedanib Tocilizumab, Rituximab Refractory Plan, Lung Transplant Referral Status, AE-ILD Episode History, Coordination Notes | `textarea` |  |  |  |
| CTD-ILD and Non-IPF Interstitial Lung Disease: Diagnosis, Patterns, and Immunosuppression | CTD-ILD Management Notes | `ild_mgmt_notes` | CTD-ILD Management Notes and Pulmonology ILD Clinic/Rheumatology CTD Underlying/Radiology HRCT Serial/Pathology Biopsy MDD/Pharmacy MMF Nintedanib Tocilizumab/Cardiac Pulmonary Hypertension Echo RHC/Respiratory Therapy Oxygen Supplemental/Pulmonary Rehabilitation/Infectious Disease Pneumocystis/Lung Transplant Center Referral/Nursing Education/Social Work/Palliative Care/Coordination Notes | `textarea` |  |  |  |

### Cystic Fibrosis Clinic — `cystic_fibrosis_cf`

Screen: 1 page(s) · 3 section(s) · 11 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Cystic Fibrosis Clinic Visit | Patient & Genotype | `patientId` | Patient | `typeahead` | Y |  |  |
| Cystic Fibrosis Clinic Visit | Patient & Genotype | `visitDate` | Visit Date | `date` | Y |  |  |
| Cystic Fibrosis Clinic Visit | Patient & Genotype | `provider` | CF Pulmonologist / CF Care Team | `typeahead` | Y |  |  |
| Cystic Fibrosis Clinic Visit | Patient & Genotype | `cfMutation` | CFTR Genotype / Mutation Class | `select` | Y |  |  |
| Cystic Fibrosis Clinic Visit | Patient & Genotype | `eltaMod` | CFTR Modulator Status | `select` | Y |  |  |
| Cystic Fibrosis Clinic Visit | Pulmonary Status | `fev1Percent` | FEV1 (% predicted) | `number` | Y |  |  |
| Cystic Fibrosis Clinic Visit | Pulmonary Status | `fev1Trend` | FEV1 Trend vs. Prior Visit | `select` | Y |  |  |
| Cystic Fibrosis Clinic Visit | Pulmonary Status | `sputumCulture` | Sputum / BAL Culture Results | `textarea` | Y |  |  |
| Cystic Fibrosis Clinic Visit | Pulmonary Status | `pulmonaryStatus` | Pulmonary Symptom Assessment | `textarea` | Y |  |  |
| Cystic Fibrosis Clinic Visit | Plan & Modulator Assessment | `modulatorResponse` | Trikafta Response Assessment | `textarea` | Y |  |  |
| Cystic Fibrosis Clinic Visit | Plan & Modulator Assessment | `plan` | Assessment & Plan | `textarea` | Y |  |  |

### Hypersensitivity Pneumonitis — `pulmonology_hypersensitivity_pneumonitis_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hypersensitivity Pneumonitis — Antigen Identification, Classification, and Treatment | HP Epidemiology, Causative Antigens, and Clinical Forms | `hp_f1` | Hypersensitivity Pneumonitis Evaluation: DEFINITION (IMMUNE-MEDIATED INTERSTITIAL LUNG DISEASE; INHALED ANTIGEN EXPOSURE SENSITIZED HOST; TYPE III AND IV HYPERSENSITIVITY; EPIDEMIOLOGY (FARMER LUNG: THERMOPHILIC ACTINOMYCETES; BIRD FANCIER LUNG: AVIAN PROTEINS MOST COMMON WORLDWIDE; HOT TUB LUNG: MYCOBACTERIUM AVIUM COMPLEX; HUMIDIFIER LUNG: VARIOUS MICROBES; CHEMICAL WORKERS: ISOCYANATES PAINTS VARNISH; MALT WORKER: ASPERGILLUS CLAVATUS; MUSHROOM WORKER COMPOST; CLASSIFICATION NEW 2020 ATS/ERS/JRS/ALAT (NON-FIBROTIC HP: LYMPHOCYTIC INFLAMMATION NO FIBROSIS; ACUTE SUB-ACUTE FORMS; FIBROTIC HP: UIP NSIP MIXED PATTERN; WORSE PROGNOSIS; CLINICAL PRESENTATIONS (ACUTE: FEVER CHILLS DYSPNEA COUGH 4-8 HOURS AFTER EXPOSURE; FLU-LIKE; RESOLVES 12-48 HOURS WITHOUT EXPOSURE; SUB-ACUTE: INSIDIOUS DYSPNEA COUGH OVER WEEKS; WEIGHT LOSS FATIGUE; CHRONIC FIBROTIC: PROGRESSIVE DYSPNEA FIBROSIS; MAY NOT RECALL ANTIGEN EXPOSURE; TYPICAL IMAGING NON-FIBROTIC HP (CT CHEST: GROUND-GLASS OPACITIES; CENTRILOBULAR NODULES; MOSAIC ATTENUATION AIR TRAPPING; MID-UPPER LUNG PREDOMINANCE; SPARING BASES CONTRAST USUAL INTERSTITIAL PNEUMONIA; FIBROTIC HP IMAGING (UIP PATTERN: HONEYCOMBING TRACTION BRONCHIECTASIS; NSIP GROUND-GLASS LOWER LOBE; COMBINED; CANNOT DISTINGUISH IPF WITHOUT CLINICAL ANTIGEN HISTORY) | `text` |  |  |  |
| Hypersensitivity Pneumonitis — Antigen Identification, Classification, and Treatment | HP Epidemiology, Causative Antigens, and Clinical Forms | `hp_f2` | Diagnosis Testing and Treatment Avoidance | `select` |  |  |  |

### ILD / IPF — `pulmonology_ild_ipf_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Interstitial Lung Disease — ILD Classification and IPF Treatment | Classification and Diagnosis | `ild_f1` | ILD Evaluation: EPIDEMIOLOGY AND CLASSIFICATION (INTERSTITIAL LUNG DISEASE ILD UMBRELLA TERM Over 200 Distinct Entities; MAJOR ILD CATEGORIES (IDIOPATHIC INTERSTITIAL PNEUMONIAS IIP: IPF Most Common Fatal; NSIP Nonspecific IP; COP Cryptogenic Organizing Pneumonia; DIP Desquamative IP; RB-ILD Respiratory Bronchiolitis; AIP Acute IP Hamman-Rich; PLCH Pulmonary Langerhans Cell Histiocytosis; LIP Lymphoid IP; CONNECTIVE TISSUE DISEASE ASSOCIATED CTILD: RA-ILD Most Common CTD All; SSC-ILD Scleroderma Severe; MCTD Overlap; PM/DM Anti-Jo1 MDA5 Antisynthetase Syndrome; SLE SJORGEN; HYPERSENSITIVITY PNEUMONITIS HP: Antigen-Driven Inflammation; ACUTE SUBACUTE CHRONIC Forms; Birds Feathers Mold HVAC Farmer Lung; Avoid Antigen Key; GRANULOMATOUS: SARCOIDOSIS Bilateral Hilar Adenopathy; EOSINOPHILIC PNEUMONIA; DRUG-INDUCED: AMIODARONE; METHOTREXATE; NITROFURANTOIN; BLEOMYCIN; IPF IDIOPATHIC PULMONARY FIBROSIS (MOST COMMON FATAL IIP; PREVALENCE 13-20 Per 100000 US; MEDIAN SURVIVAL 3-5 YEARS Without Therapy; PATHOLOGY UIP USUAL INTERSTITIAL PNEUMONIA Histologic Pattern; BASAL PERIPHERAL SUBPLEURAL DISTRIBUTION; TEMPORAL HETEROGENEITY Old And New Fibrosis; HONEYCOMBING TRACTION BRONCHIECTASIS; FIBROBLASTIC FOCI; CLINICAL (PROGRESSIVE EXERTIONAL DYSPNEA; DRY COUGH; INSIDIOUS ONSET OFTEN YEARS Before Diagnosis; VELCRO CRACKLES BIBASILAR Most Common Finding; DIGITAL CLUBBING 50 pct; PHYSICAL EXAM; SPIROMETRY RESTRICTIVE PATTERN FVC Low FEV1/FVC Normal Or Elevated; DLCO REDUCED Transfer Factor; DIAGNOSIS MULTIDISCIPLINARY DISCUSSION MDD Radiologist Pulmonologist Rheumatologist Pathologist; HRCT HIGH-RESOLUTION CT CHEST Without Contrast (UIP PATTERN On CT Diagnostic Of IPF No Biopsy Needed In Right Clinical Context: Basal Peripheral Honeycombing With Or Without Traction Bronchiectasis; PROBABLE UIP Basal Peripheral Reticular With Traction But No Honeycombing; AUTOIMMUNE SCREEN ANA RF Anti-CCP ANCA Jo-1 To Exclude CTILD Before Diagnosing IPF; BRONCHOALVEOLAR LAVAGE BAL Lymphocytosis Suggests HP Or NSIP Over IPF; SURGICAL LUNG BIOPSY VATS If CT Pattern Non-UIP; BIOMARKERS KL-6 SP-D Research Use; ECHOCARDIOGRAM PH Complication Assess) | `text` |  |  |  |
| Interstitial Lung Disease — ILD Classification and IPF Treatment | Classification and Diagnosis | `ild_f2` | IPF Treatment and ILD Management | `select` |  |  |  |

### ILD / IPF (Antifibrotic) — `pulmonology_interstitial_lung_disease_depth_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| ILD — UIP/NSIP Pattern, Antifibrotics, Acute Exacerbation, HP | ILD Classification and HRCT Interpretation | `hrct` | HRCT Patterns in ILD (USUAL INTERSTITIAL PNEUMONIA (UIP): HALLMARKS: basal + subpleural predominant honeycombing + traction bronchiectasis; IPF when UIP + no identifiable cause; DIAGNOSTIC CONFIDENCE: TYPICAL UIP (basal subpleural honeycombing + traction BE): IPF without biopsy (ATS/ERS 2022); PROBABLE UIP (reticular + traction BE, no honeycombing): biopsy may clarify; INDETERMINATE/ALTERNATIVE DX: seek other cause; NON-SPECIFIC INTERSTITIAL PNEUMONIA (NSIP): ground glass opacity + reticular (few/no honeycombing); symmetric lower lobe; ASSOCIATIONS: CTD-ILD (SSc, inflammatory myopathy, RA) — always test connective tissue serology; DESQUAMATIVE INTERSTITIAL PNEUMONIA (DIP): smokers; ground glass diffuse; smoking cessation + steroid response; RESPIRATORY BRONCHIOLITIS-ILD (RB-ILD): smokers; patchy centrilobular nodules; CRYPTOGENIC ORGANIZING PNEUMONIA (COP): peribronchovascular + subpleural consolidation; steroid-responsive; LYMPHOID INTERSTITIAL PNEUMONIA (LIP): diffuse GGO + cysts; Sjogren association; BRONCHOALVEOLAR LAVAGE (BAL): lymphocytic alveolitis: HP (>20-30% lymphocytes), NSIP, DIP; neutrophilic: IPF; eosinophilic alveolitis: CEP; CRYOBIOPSY: less invasive than surgical biopsy; 60-80% diagnostic yield) | `text` |  |  |  |
| ILD — UIP/NSIP Pattern, Antifibrotics, Acute Exacerbation, HP | ILD Classification and HRCT Interpretation | `ipf_diagnosis` | IPF Diagnosis and Multidisciplinary Discussion | `select` |  |  |  |
| ILD — UIP/NSIP Pattern, Antifibrotics, Acute Exacerbation, HP | Antifibrotic Treatment and Acute Exacerbation | `antifibrotic` | Antifibrotic Therapy for IPF (PIRFENIDONE (Esbriet): anti-fibrotic + anti-inflammatory; inhibits TGF-beta + PDGF; CAPACITY + ASCEND trials: reduces FVC decline; NINTEDANIB (Ofev): tyrosine kinase inhibitor; PDGF-R + VEGF-R + FGF-R; INPULSIS trials: reduces annual FVC decline by ~125 mL/year vs. placebo; BOTH APPROVED: FDA 2014 for IPF; NO MORTALITY BENEFIT in individual trials; COMBINATION: pirfenidone + nintedanib (INJOURNEY trial): no added benefit; increased toxicity; CHOICE: patient preference + side-effect profile; NINTEDANIB SIDE EFFECTS: diarrhea (most common 60%): loperamide; nausea; LFT elevation; GI distress; PIRFENIDONE SIDE EFFECTS: rash (photosensitivity: sunscreen + clothing); GI (nausea, anorexia); avoid strong CYP1A2 inducers (smoking reduces levels) or inhibitors (fluvoxamine); NINTEDANIB FOR NON-IPF PROGRESSIVE PULMONARY FIBROSIS (PPF): INBUILD trial: nintedanib reduces FVC decline in PPF (any ILD excluding IPF with progression criteria); FDA approved for SSc-ILD + PPF; ADJUNCT THERAPY: supplemental oxygen (rest + exertion + nocturnal); pulmonary rehabilitation; GERD treatment (aspiration link; most patients prescribed PPI despite unproven benefit in IPF); LUNG TRANSPLANT: single lung or bilateral; FVC <50% or declining rapidly; SpO2 <88% on 6MWT; 5-year post-transplant survival ~50%) | `text` |  |  |  |
| ILD — UIP/NSIP Pattern, Antifibrotics, Acute Exacerbation, HP | Antifibrotic Treatment and Acute Exacerbation | `ae_ipf` | Acute Exacerbation of IPF (AE-IPF) and HP | `select` |  |  |  |

### ILD / IPF Management — `interstitial_lung_disease_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Interstitial Lung Disease Management Visit | Patient & ILD Diagnosis | `patientId` | Patient | `typeahead` | Y |  |  |
| Interstitial Lung Disease Management Visit | Patient & ILD Diagnosis | `visitDate` | Visit Date | `date` | Y |  |  |
| Interstitial Lung Disease Management Visit | Patient & ILD Diagnosis | `provider` | Pulmonologist / ILD Specialist | `typeahead` | Y |  |  |
| Interstitial Lung Disease Management Visit | Patient & ILD Diagnosis | `ildType` | ILD / Fibrotic Lung Disease Diagnosis | `select` | Y |  |  |
| Interstitial Lung Disease Management Visit | Pulmonary Function & Imaging | `fvcPercent` | FVC (% predicted) | `number` | Y |  |  |
| Interstitial Lung Disease Management Visit | Pulmonary Function & Imaging | `dlcoPercent` | DLCO (% predicted) | `number` | Y |  |  |
| Interstitial Lung Disease Management Visit | Pulmonary Function & Imaging | `sixMwd` | 6-Minute Walk Distance (meters) | `number` |  |  |  |
| Interstitial Lung Disease Management Visit | Pulmonary Function & Imaging | `sixMwdO2` | 6MWT Minimum O2 Saturation (%) | `number` |  |  |  |
| Interstitial Lung Disease Management Visit | Pulmonary Function & Imaging | `fvcTrend` | FVC Trend vs. Prior Visit | `select` | Y |  |  |
| Interstitial Lung Disease Management Visit | Pulmonary Function & Imaging | `hrctFindings` | HRCT Chest Findings | `textarea` | Y |  |  |
| Interstitial Lung Disease Management Visit | Treatment Plan | `antifibrotic` | Antifibrotic Therapy Assessment | `textarea` | Y |  |  |
| Interstitial Lung Disease Management Visit | Treatment Plan | `plan` | Assessment & Plan | `textarea` | Y |  |  |

### ILD Management — `pulmonology_interstitial_lung_disease_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Interstitial Lung Disease — Classification and Management | ILD Classification | `ild_type` | ILD Type | `select` |  |  |  |
| Interstitial Lung Disease — Classification and Management | ILD Classification | `fvc_dlco` | PFTs (FVC %, DLCO %; FVC <80% = restriction; DLCO reduced out of proportion to restriction = vascular involvement; serial q3-6 months to monitor progression; >10% FVC decline = rapid progression; intensify treatment) | `text` |  |  |  |
| Interstitial Lung Disease — Classification and Management | Treatment | `antifibrotic` | Anti-fibrotic Therapy (IPF) | `select` |  |  |  |
| Interstitial Lung Disease — Classification and Management | Treatment | `oxygen` | Supplemental Oxygen (resting SpO2 ≤88% or <90% on 6MWT; 24h oxygen if LTOT criteria met; pulmonary rehabilitation; lung transplant evaluation for FVC <50% or rapid decline; IPF: transplant associated with 5-year survival 60%) | `text` |  |  |  |

### ILD Management — `pulmonology_ild_management_cf`

Screen: 1 page(s) · 3 section(s) · 15 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Interstitial Lung Disease (ILD) Management | ILD Diagnosis and Classification | `ild_type` | ILD Subtype | `select` |  |  |  |
| Interstitial Lung Disease (ILD) Management | ILD Diagnosis and Classification | `ild_hrct_pattern` | HRCT Pattern | `select` |  |  |  |
| Interstitial Lung Disease (ILD) Management | ILD Diagnosis and Classification | `ild_mdd` | Multidisciplinary Discussion (MDD) Diagnosis | `select` |  |  |  |
| Interstitial Lung Disease (ILD) Management | ILD Diagnosis and Classification | `ild_bronchoalveolar` | BAL / Surgical Lung Biopsy Results | `select` |  |  |  |
| Interstitial Lung Disease (ILD) Management | Pulmonary Function and Clinical Status | `ild_fvc` | FVC % Predicted (liters and %) — decline of 10% absolute or 5-10% with clinical worsening = disease progression; target to maintain above 70-80% | `text` |  |  |  |
| Interstitial Lung Disease (ILD) Management | Pulmonary Function and Clinical Status | `ild_dlco` | DLCO % Predicted — sensitive for vascular involvement; below 40% = severe; important for transplant candidacy and oxygen prescription | `text` |  |  |  |
| Interstitial Lung Disease (ILD) Management | Pulmonary Function and Clinical Status | `ild_6mwt` | 6-Minute Walk Test Distance (meters) and O2 Saturation Nadir — desaturation below 88% triggers supplemental O2 consideration | `text` |  |  |  |
| Interstitial Lung Disease (ILD) Management | Pulmonary Function and Clinical Status | `ild_dyspnea` | mMRC Dyspnea Score | `select` |  |  |  |
| Interstitial Lung Disease (ILD) Management | Pulmonary Function and Clinical Status | `ild_o2_requirement` | Supplemental Oxygen Requirement | `select` |  |  |  |
| Interstitial Lung Disease (ILD) Management | Treatment and Monitoring | `ild_antifibrotic` | Antifibrotic Therapy (IPF First-Line) | `select` |  |  |  |
| Interstitial Lung Disease (ILD) Management | Treatment and Monitoring | `ild_immunosuppression` | Immunosuppression (Non-IPF ILD) | `select` |  |  |  |
| Interstitial Lung Disease (ILD) Management | Treatment and Monitoring | `ild_transplant_eval` | Lung Transplant Evaluation | `select` |  |  |  |
| Interstitial Lung Disease (ILD) Management | Treatment and Monitoring | `ild_acute_exacerbation` | Acute Exacerbation of IPF (AE-IPF) History | `select` |  |  |  |
| Interstitial Lung Disease (ILD) Management | Treatment and Monitoring | `ild_pulm_rehab` | Pulmonary Rehabilitation | `select` |  |  |  |
| Interstitial Lung Disease (ILD) Management | Treatment and Monitoring | `ild_notes` | ILD Management Notes and Goals of Care Discussion | `textarea` |  |  |  |

### IPF / ILD — `pulmonology_ipf_cf`

Screen: 1 page(s) · 4 section(s) · 24 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Idiopathic Pulmonary Fibrosis / ILD Evaluation | Diagnosis and ILD Classification | `ipf_diagnosis_date` | Diagnosis Date | `date` |  |  |  |
| Idiopathic Pulmonary Fibrosis / ILD Evaluation | Diagnosis and ILD Classification | `ipf_ild_type` | ILD Type | `select` |  |  |  |
| Idiopathic Pulmonary Fibrosis / ILD Evaluation | Diagnosis and ILD Classification | `ipf_age_sex_smoking` | Demographics and Risk Factors (age over 50, male sex, smoking, MUC5B promoter SNP) | `textarea` |  |  |  |
| Idiopathic Pulmonary Fibrosis / ILD Evaluation | Diagnosis and ILD Classification | `ipf_antigen_exposure` | Antigen Exposure History (bird feathers, mold, hot tub, farming - HP evaluation) | `textarea` |  |  |  |
| Idiopathic Pulmonary Fibrosis / ILD Evaluation | HRCT and Pattern | `ipf_hrct_date` | HRCT Date | `date` |  |  |  |
| Idiopathic Pulmonary Fibrosis / ILD Evaluation | HRCT and Pattern | `ipf_hrct_pattern` | HRCT Pattern (Fleischner Society 2018) | `select` |  |  |  |
| Idiopathic Pulmonary Fibrosis / ILD Evaluation | HRCT and Pattern | `ipf_extent` | Radiographic Extent | `select` |  |  |  |
| Idiopathic Pulmonary Fibrosis / ILD Evaluation | HRCT and Pattern | `ipf_bronchoalveolar_lavage` | BAL Result | `select` |  |  |  |
| Idiopathic Pulmonary Fibrosis / ILD Evaluation | HRCT and Pattern | `ipf_biopsy` | Lung Biopsy (if needed) | `select` |  |  |  |
| Idiopathic Pulmonary Fibrosis / ILD Evaluation | Pulmonary Function and GAP Score | `ipf_fvc_percent` | FVC (% predicted) | `number` |  |  |  |
| Idiopathic Pulmonary Fibrosis / ILD Evaluation | Pulmonary Function and GAP Score | `ipf_fev1_fvc_ratio` | FEV1/FVC Ratio | `number` |  |  |  |
| Idiopathic Pulmonary Fibrosis / ILD Evaluation | Pulmonary Function and GAP Score | `ipf_dlco_percent` | DLCO (% predicted) | `number` |  |  |  |
| Idiopathic Pulmonary Fibrosis / ILD Evaluation | Pulmonary Function and GAP Score | `ipf_6mwd` | 6-Minute Walk Distance (meters) | `number` |  |  |  |
| Idiopathic Pulmonary Fibrosis / ILD Evaluation | Pulmonary Function and GAP Score | `ipf_6mwd_spo2_nadir` | 6MWT Nadir SpO2 (%) | `number` |  |  |  |
| Idiopathic Pulmonary Fibrosis / ILD Evaluation | Pulmonary Function and GAP Score | `ipf_gap_score` | GAP Score (Gender-Age-Physiology) | `select` |  |  |  |
| Idiopathic Pulmonary Fibrosis / ILD Evaluation | Pulmonary Function and GAP Score | `ipf_fvc_decline` | FVC Decline Trend (last 6-12 months) | `select` |  |  |  |
| Idiopathic Pulmonary Fibrosis / ILD Evaluation | Treatment | `ipf_antifibrotic` | Antifibrotic Therapy | `select` |  |  |  |
| Idiopathic Pulmonary Fibrosis / ILD Evaluation | Treatment | `ipf_nintedanib_dose` | Nintedanib Dose Adjustment | `select` |  |  |  |
| Idiopathic Pulmonary Fibrosis / ILD Evaluation | Treatment | `ipf_acute_exacerbation` | Acute Exacerbation (AE-IPF) | `select` |  |  |  |
| Idiopathic Pulmonary Fibrosis / ILD Evaluation | Treatment | `ipf_supplemental_oxygen` | Supplemental Oxygen | `select` |  |  |  |
| Idiopathic Pulmonary Fibrosis / ILD Evaluation | Treatment | `ipf_pulm_rehab` | Pulmonary Rehabilitation | `select` |  |  |  |
| Idiopathic Pulmonary Fibrosis / ILD Evaluation | Treatment | `ipf_transplant` | Lung Transplant Evaluation | `select` |  |  |  |
| Idiopathic Pulmonary Fibrosis / ILD Evaluation | Treatment | `ipf_gerd_treatment` | GERD Treatment (high prevalence, micro-aspiration role) | `select` |  |  |  |
| Idiopathic Pulmonary Fibrosis / ILD Evaluation | Treatment | `ipf_notes` | Additional Notes | `textarea` |  |  |  |

### IPF Management — `pulmonology_ipf_management_cf`

Screen: 1 page(s) · 2 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| IPF: Diagnosis, Prognostic Staging, and Antifibrotic Therapy | IPF Diagnosis: ATS/ERS/JRS/ALAT 2022 Guidelines and Multidisciplinary Discussion | `ipf_dx` | IPF Diagnostic Criteria, HRCT Patterns, and MDD | `select` |  |  |  |
| IPF: Diagnosis, Prognostic Staging, and Antifibrotic Therapy | IPF Diagnosis: ATS/ERS/JRS/ALAT 2022 Guidelines and Multidisciplinary Discussion | `ipf_staging` | IPF Prognosis: GAP Model, PFT Trajectories, and Acute Exacerbations — PFT FINDINGS: RESTRICTIVE PATTERN (FVC below LLN; TLC below LLN; FVC/FEV1 above 70%); REDUCED DLCO (DLCO below LLN; most sensitive; often precedes restriction; DLCO below 40% = severe); EXERCISE TESTING (6MWT: 6-minute walk distance; desaturation; SpO2 below 88% = significant; reflects functional impairment; PROGNOSTIC: below 250 meters = poor); CPET (VO2 max; dead space; VD/VT increased; useful for transplant evaluation); SERIAL PFT: FVC decline above 10% absolute in 6 months = SIGNIFICANT (mortality predictor); FVC decline above 5% + DLCO decline above 15% = significant; MONITORING: PFT Q3-6 months; 6MWT Q6 months; HIGH-RESOLUTION CT Q1-2 years; NT-proBNP (PH complication); TTE (PH screen: PASP above 35); SPO2 at rest; NOCTURNAL OXIMETRY (desaturation); GAP INDEX (Gender; Age; Physiology): staging system for IPF (KAPOOR 2014): GENDER: female=0; male=1; AGE: below 60=0; 60-65=1; above 65=2; PHYSIOLOGY: FVC (above 75%=0; 50-75%=1; below 50%=2) + DLCO (above 55%=0; 36-55%=1; below 36% or uninterpretable=2); TOTAL SCORE 0-8; Stage I (0-3: 1-year mortality 5%); Stage II (4-5; 16%); Stage III (6-8; 39%); ILD-GAP (for other ILDs): modified for HP; NSIP; CTD-ILD; ACUTE EXACERBATION OF IPF (AE-IPF): acute clinically significant respiratory deterioration without identifiable cause (infection excluded; pneumothorax excluded; fluid overload excluded; PE excluded); HRCT: new bilateral ground-glass opacities superimposed on UIP background (diffuse alveolar damage [DAD] or organizing pneumonia [OP] pattern); MORTALITY: 50-80% per episode; IDIOPATHIC AE vs TRIGGERED AE (infection-triggered; procedure-triggered); TREATMENT: HIGH-DOSE CORTICOSTEROIDS (methylprednisolone 500-1000 mg IV x3 days then taper; evidence low; empiric); SUPPORTIVE (mechanical ventilation with caution: poor prognosis; BRIDGE TO TRANSPLANT [intubation as bridge to listing]; NIV: palliative; comfort); ANTIBIOTICS (cover possible occult infection; BAL if feasible); PNEUMONIA PROPHYLAXIS: PCP prophylaxis for corticosteroid use; INFLUENZA + PNEUMOVAX vaccination; TELOMERE SYNDROME (telomeropathy: TERT/TERC/RTEL1 etc): FPF; hepatic cirrhosis; bone marrow failure; cutaneous manifestations; myeloid malignancy; SCREEN FPF PATIENTS; danazol trial (NBIH NEJM 2020); implications for transplant (BM failure risk; allograft rejection) | `text` |  |  |  |
| IPF: Diagnosis, Prognostic Staging, and Antifibrotic Therapy | IPF Antifibrotic Therapy, Symptom Management, and Lung Transplantation | `ipf_drugs` | Nintedanib INPULSIS/TOMORROW, Pirfenidone ASCEND/CAPACITY, and New Agents | `select` |  |  |  |
| IPF: Diagnosis, Prognostic Staging, and Antifibrotic Therapy | IPF Antifibrotic Therapy, Symptom Management, and Lung Transplantation | `ipf_sx_management` | IPF Symptom Management, Supplemental Oxygen, Pulmonary Rehab, and Lung Transplant — SUPPLEMENTAL OXYGEN: INDICATION: resting SpO2 below 88% OR exercise-induced desaturation below 88% (consistent with Medicare LTOT criteria); DELIVERY: nasal cannula (2-6 LPM rest); during exercise (higher flow); ambulatory liquid O2; nocturnal (if nocturnal desaturation on PSG); PULMONARY REHABILITATION: RECOMMENDED by ATS guidelines; reduces dyspnea; improves 6MWT; IMPROVES quality of life; symptom-based benefits; NOT proven to improve survival or PFT; COUGH (dry; chronic; distressing in 70%+): ETIOLOGY: chronic cough in IPF is multifactorial (microaspiration/GERD; airway sensory neuropathy; mechanical); TREATMENT: ACID SUPPRESSION (lansoprazole; omeprazole; PPI in all IPF patients; LOTUSS trial: pirfenidone did not worsen GERD; acid suppression may reduce acute exacerbations [debated]); OPIOIDS (low-dose codeine; morphine; hydrocodone; reduce cough impulse; sedation risk; constipation; titrate lowest effective dose for SEVERE cough); THALIDOMIDE (NEJM 2012; reduced cough + quality of life; sedation; neuropathy; REMS); GABAPENTIN (300-900 mg/day; cough hypersensitivity syndrome; some evidence); PURSED LIP BREATHING + COUGH SUPPRESSION THERAPY; NAFAMOSTAT (cough suppressor; ongoing trials); DYSPNEA MANAGEMENT: OPIOIDS (low-dose extended-release morphine for dyspnea; RCTS supported palliative use); BENZODIAZEPINES (anxiety component); FAN THERAPY (cool air to face; stimulates trigeminal receptors); PALLIATIVE CARE INTEGRATION: EARLY referral; goals of care discussion; advanced directives; PULMONARY HYPERTENSION IN IPF: INCIDENCE: 30-40% IPF patients have PH; TREATMENT: MACITENTAN (MERIT trial: failed primary endpoint in IPF-PH); SILDENAFIL (STEP-IPF trial: 20 mg TID: no 6MWT improvement but secondary endpoints); RIOCIGUAT (RISE-IIP: STOPPED for harm in IIP-PH including IPF-PH: increased mortality); TREPROSTINIL INHALED (INCREASE trial FDA 2021: increase group 3 PH including IPF-PH: primary PVR endpoint met + 6MWT improved; USE INHALED TREPROSTINIL for IPF-PH IF significant PH on RHC); TRANSPLANT (bilateral lung transplantation [BLNT] preferred over single): SURVIVAL: 5-year 50-60%; 10-year 30%; LISTING CRITERIA (ATS/ATS ILD-specific): FVC below 80% OR DLCO below 40% OR 6MWT below 250 m OR significant desaturation OR AE-IPF requiring hospitalization; NET ALLOCATION SCORE (LAS; US: bonus points for IPF given poor waitlist survival); BRIDGING: ambulatory O2; consider ECMO bridge (high-risk but feasible in select centers); CONTRAINDICATIONS: age above 65-70 (relative; program-specific); BMI above 35; active smoking; end-organ failure; active malignancy; GENETICS: telomere mutations complicate post-transplant course (BM failure; renal; liver); screen FPF families | `text` |  |  |  |
| IPF: Diagnosis, Prognostic Staging, and Antifibrotic Therapy | IPF Antifibrotic Therapy, Symptom Management, and Lung Transplantation | `ipf_notes` | IPF Management Notes and Pulmonology/Interventional Pulmonology/Thoracic Surgery/Thoracic Radiology/Pathology/Palliative Care/Social Work Coordination | `textarea` |  |  |  |

### Idiopathic Pulmonary Fibrosis — `pulmonology_idiopathic_pulmonary_fibrosis_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| IPF — Diagnosis, UIP Pattern, Antifibrotics, and Lung Transplant | IPF Diagnosis and UIP Pattern | `ipf_f1` | IPF: Most Common UIP-Pattern ILD, Males Over 60 Smokers, Insidious Exertional Dyspnea Plus Dry Cough Plus Bibasilar Velcro Crackles, HRCT Typical UIP: Basal Peripheral Honeycombing Plus Traction Bronchiectasis, FVC Percent Predicted and DLCO Decline Prognostic, Median Survival 3-5 Years Without Treatment (IPF: most common fibrotic ILD; median OS 3-5 years; DEMOGRAPHICS: male; age >60; smoking history; PRESENTATION: insidious exertional dyspnea; DRY COUGH; no fever/rash; BIBASILAR VELCRO CRACKLES; digital clubbing 30-50%; HRCT TYPICAL UIP: HONEYCOMBING (subpleural basal predominant with traction bronchiectasis); NO ground glass predominance; NO lymphadenopathy; HRCT PROBABLE UIP: traction bronchiectasis + subpleural basal reticulation without honeycombing; HRCT ALTERNATIVE DIAGNOSIS: peribronchovascular; upper/mid predominance; granulomas; BAL lymphocytosis >20%; LUNG BIOPSY: when HRCT indeterminate; CRYOBIOPSY or VATs; shows UIP: fibroblastic foci; heterogeneous fibrosis; honeycombing; PULMONARY FUNCTION: FVC% decline >=10% or DLCO >=15% over 6-12 months = significant; 6-minute walk test; SaO2 nadir; BIOMARKERS: MMP-7; KL-6; SP-D; CCL-18 in research) | `text` |  |  |  |
| IPF — Diagnosis, UIP Pattern, Antifibrotics, and Lung Transplant | IPF Diagnosis and UIP Pattern | `ipf_f2` | IPF UIP HRCT ATS/ERS 2022 Classification: Typical UIP (Honeycombing Basal Peripheral), Probable UIP (No Honeycombing Traction Bronchiectasis Reticulation Basal), Indeterminate UIP (Less Typical), and Alternative Diagnosis Features (Peribronchovascular Ground Glass Lymphadenopathy Granuloma) | `select` |  |  |  |
| IPF — Diagnosis, UIP Pattern, Antifibrotics, and Lung Transplant | IPF Treatment | `ipf_f3` | IPF Antifibrotics: Nintedanib 150 mg BID TYROSINE KINASE INHIBITOR (VEGFR/FGFR/PDGFR) INPULSIS FVC Decline Reduced 50% vs. Placebo, and Pirfenidone 2403 mg/day TGF-beta/Anti-fibrotic ASCEND FVC Decline Reduced 50%; Both Approved All Severity IPF; Nintedanib Also PPF and SCLC-ILD; NO Immunosuppression (PANTHER Trial Harm) (ANTIFIBROTICS: NINTEDANIB (Ofev): TKI (VEGFR; FGFR; PDGFR); INPULSIS 1+2: FVC annual decline reduced by ~50 mL vs. placebo; FDA 2014; ALSO: PPF (progressive pulmonary fibrosis) 2020; SSc-ILD 2019; DOSE: 150 mg BID with food; SIDE EFFECTS: DIARRHEA (use loperamide; reduce to 100 mg BID; discontinue if needed); hepatotoxicity (LFT q3 months); SMOKING cessation required (smoking reduces efficacy); PIRFENIDONE (Esbriet): antifibrotic; TGF-beta; ASCEND trial: FVC decline reduced ~50%; FDA 2014; DOSE: 267 mg TID titrate to 801 mg TID (2403 mg/day) over 2 weeks; SIDE EFFECTS: photosensitivity (sunscreen; long sleeves); GI (take with food); rash; AVOID IMMUNOSUPPRESSION: PANTHER trial: prednisone + AZA + NAC HARMFUL (increased mortality; hospitalizations); NAC ALONE: not beneficial; OPIOIDS: palliation for refractory dyspnea; OXYGEN: SaO2 <88% at rest or exercise) | `text` |  |  |  |
| IPF — Diagnosis, UIP Pattern, Antifibrotics, and Lung Transplant | IPF Treatment | `ipf_f4` | IPF Lung Transplant: Bilateral Preferred, SLPI Score for Priority, Referral Early FVC Under 80% or DLCO Under 40% or Declining, IPF Recurrence in Allograft Rare, Acute Exacerbation IPF 10-15% Annual Risk (Bilateral Infiltrates New on UIP Background, High Mortality 50%) | `select` |  |  |  |

### Lung Cancer Biomarker-Guided — `pulmonology_lung_cancer_staging_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Lung Cancer — Staging, Biomarkers, and Systemic Therapy | Pathology, Staging, and Biomarkers | `histology` | NSCLC Histology and Stage | `select` |  |  |  |
| Lung Cancer — Staging, Biomarkers, and Systemic Therapy | Pathology, Staging, and Biomarkers | `biomarkers` | Actionable Driver Mutation | `select` |  |  |  |
| Lung Cancer — Staging, Biomarkers, and Systemic Therapy | Early-Stage Treatment | `early_stage_tx` | Stage I-III Treatment (Stage IA-IB: VATS/robotic lobectomy; SABR for medically inoperable; Stage IIA-IIB: lobectomy + mediastinal lymph node dissection; adjuvant osimertinib (ADAURA) for EGFR+ Stage IB-IIIA; adjuvant pembrolizumab (PEARLS/KEYNOTE-091) for PD-L1 ≥1% Stage IB-IIIA; adjuvant atezolizumab (IMpower010) for PD-L1 ≥1% Stage II-IIIA; Stage IIIA-IIIB: concurrent chemoradiation + durvalumab consolidation (PACIFIC); neoadjuvant nivolumab+chemo for resectable III) | `text` |  |  |  |

### Massive / Submassive PE (PERT) — `pulmonology_pulmonary_embolism_massive_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Massive and Submassive PE — Risk Stratification and Intervention | PE Severity Classification and PESI Score | `pe_severity` | PE Hemodynamic Classification (ESC 2019) | `select` |  |  |  |
| Massive and Submassive PE — Risk Stratification and Intervention | PERT Protocol and Thrombolysis | `thrombolysis` | Systemic Thrombolysis Protocol (alteplase 100 mg IV over 2h (MAPPET-3); absolute contraindications: prior ICH, ischemic stroke <3 months, structural CNS lesion, malignant neoplasm CNS, active internal bleeding (GI, RP), significant closed head trauma <3 months, known coagulopathy; relative contraindications: SBP >180 or DBP >110, non-compressible venous puncture, traumatic CPR, recent surgery <3 weeks, pregnancy, severe thrombocytopenia, oral anticoagulants; MASSIVE PE: absolute contraindications relative; MASSIVE cardiac arrest: tenecteplase or alteplase CPR-dose (0.6 mg/kg max 50 mg bolus); re-check clot clearance with echo 60 min after lysis) | `text` |  |  |  |
| Massive and Submassive PE — Risk Stratification and Intervention | PERT Protocol and Thrombolysis | `pert` | PERT (PE Response Team) Protocol | `select` |  |  |  |

### Non-CF Bronchiectasis — `pulmonology_bronchiectasis_non_cf_depth_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Non-CF Bronchiectasis — Etiology, Severity, Airway Clearance, NTM, and Systemic Therapy | Bronchiectasis Diagnosis, Etiology, and Severity Scoring | `bronchiectasis_overview` | HRCT Diagnostic Criteria (Airway:Artery Ratio >1, Lack of Tapering, Airway Visible Within 1 cm of Pleura), Distribution, and Etiologic Workup (BRONCHIECTASIS: DEFINITION: PERMANENT ABNORMAL DILATATION of bronchi; bronchial wall thickening; DIAGNOSIS BY HRCT: CRITERIA: INNER AIRWAY DIAMETER > ADJACENT PULMONARY ARTERY DIAMETER (>1.0-1.5 ratio); LACK OF TAPERING of airways toward periphery; AIRWAY VISIBLE WITHIN 1 CM OF PLEURA (normally invisible); MORPHOLOGY: CYLINDRICAL (most common; parallel walls); VARICOSE (irregular beading); CYSTIC/SACCULAR (cluster of cysts; most severe; PCD); DISTRIBUTION: MIDDLE LOBE + LINGULA: NTM (Mycobacterium avium complex); UPPER LOBES: prior tuberculosis; CF; LOWER LOBES: ASPIRATION; recurrent infection; idiopathic; DIFFUSE: PCD; immunodeficiency; ETIOLOGY (COMMON): IDIOPATHIC: ~40-50% (no cause found after full workup); POST-INFECTIOUS: TUBERCULOSIS; childhood infections (pertussis; measles); bacterial pneumonia; NTM (causes + consequence); OBSTRUCTIVE: COPD; foreign body; tumor; IMMUNODEFICIENCY: COMMON VARIABLE IMMUNODEFICIENCY (CVID): hypogammaglobulinemia; recurrent infections; X-LINKED AGAMMAGLOBULINEMIA (XLA); SELECTIVE IgA DEFICIENCY; CONNECTIVE TISSUE DISEASE: RHEUMATOID ARTHRITIS (RA) most common (bilateral lower; independent of therapy); SLE; SJOGREN; ANKYLOSING SPONDYLITIS; INFLAMMATORY BOWEL DISEASE (IBD): ULCERATIVE COLITIS esp.; PRIMARY CILIARY DYSKINESIA (PCD): congenital; immotile cilia; situs inversus (KARTAGENER: bronchiectasis + situs inversus + sinusitis); nasal NO testing; ciliary biopsy TEM; ALLERGIC BRONCHOPULMONARY ASPERGILLOSIS (ABPA): complication of asthma or CF; central bronchiectasis; IgE >1000 IU; ALPHA-1 ANTITRYPSIN DEFICIENCY (A1AT): emphysema + lower zone bronchiectasis; ALPHA-FETOPROTEIN (ATAXIA-TELANGIECTASIA): upper zone; YOUNG SYNDROME: obstructive azoospermia + bronchiectasis; YELLOW NAIL SYNDROME: yellow nails + lymphedema + pleural effusion + bronchiectasis; ETIOLOGIC WORKUP: SPUTUM CULTURE; SPIROMETRY/PFTs; SWEAT CHLORIDE (if CF suspected); SERUM Ig (IgG; IgA; IgM; IgE); SPECIFIC ANTIBODY RESPONSES (vaccine titers); ALLERGY TESTING; ASPERGILLUS IgE/IgG + precipitins (ABPA); NASAL NO (PCD screening); CILIARY BIOPSY (PCD confirmation); AUTOIMMUNE PANEL; A1AT level; GENETIC TESTING if PCD; CF CFTR MUTATION PANEL | `text` |  |  |  |
| Non-CF Bronchiectasis — Etiology, Severity, Airway Clearance, NTM, and Systemic Therapy | Bronchiectasis Diagnosis, Etiology, and Severity Scoring | `bronchiectasis_severity` | BSI (Bronchiectasis Severity Index) Score Mild/Moderate/Severe and FACED Score 0-7 for Mortality Prediction | `select` |  |  |  |
| Non-CF Bronchiectasis — Etiology, Severity, Airway Clearance, NTM, and Systemic Therapy | Bronchiectasis Airway Clearance and Pharmacotherapy | `bronchiectasis_airway_clearance` | Airway Clearance Techniques: ACBT, Oscillating PEP (Aerobika, Acapella), High-Frequency Chest Wall Oscillation Vest, and Exercise (AIRWAY CLEARANCE THERAPY (ACT): CORNERSTONE OF BRONCHIECTASIS MANAGEMENT; MECHANISM: mobilizes secretions; reduces microbial burden; prevents mucus plugging; ACTIVE CYCLE OF BREATHING TECHNIQUE (ACBT): MOST WIDELY USED; 3 PHASES: 1) BREATHING CONTROL (relaxed diaphragmatic breathing); 2) THORACIC EXPANSION EXERCISES (deep breathing with inspiratory hold); 3) FORCED EXPIRATION TECHNIQUE (FET = "huffing"; high lung vol huff + low lung vol huff); AUTOGENIC DRAINAGE (AD): self-drainage; different lung volumes; complex to learn; OSCILLATING POSITIVE EXPIRATORY PRESSURE (OPEP) DEVICES: ACAPELLA: magnetic valve; oscillation during expiration; FLUTTER VALVE: ball-bearing; position dependent; AEROBIKA: adjustable resistance; THRESHOLD PEP (POSITIVE EXPIRATORY PRESSURE): non-oscillating; maintains airway patency; HIGH-FREQUENCY CHEST WALL OSCILLATION (HFCWO): VEST (THE VEST AIRWAY CLEARANCE SYSTEM): pneumatic vest; external vibrations; convenient; evidence in bronchiectasis limited; NEBULIZED THERAPIES BEFORE ACT: HYPERTONIC SALINE (3-7%): improves mucociliary clearance; reduces exacerbations; well-tolerated; MANNITOL (Bronchitol): dry powder; osmotic; mucokinetic; FDA approved for CF; data in non-CF bronchiectasis (OPTIMUM trial); NEBULIZED BETA-2 AGONISTS (SALBUTAMOL): bronchodilation before ACT; PEP TECHNIQUE WITH MASK or mouthpiece; tidal breathing x10-20; then ACBT; 2x/day; longer sessions during exacerbations; EXERCISE: AEROBIC EXERCISE: complements ACT; mucus mobilization; general conditioning; beneficial for exacerbation prevention; INSPIRATORY MUSCLE TRAINING: IMT; adds benefit; PHYSIOTHERAPY REFERRAL for initial training essential; DURATION: minimum 20-30 min twice daily; more during exacerbations; NONTUBERCULOUS MYCOBACTERIA (NTM) AND BRONCHIECTASIS: CHICKEN-EGG PROBLEM: NTM can CAUSE bronchiectasis (MAC-LD Lady Windermere form; right middle lobe + lingula); NTM can COLONIZE pre-existing bronchiectasis (incidental); TREATMENT DECISION COMPLEX: British Thoracic Society; ATS guidelines; NOT all NTM in bronchiectasis requires treatment; symptomatic; radiologic progression; macrolide regimen (azithromycin + ethambutol + rifampicin x 12+ months culture-negative) | `text` |  |  |  |
| Non-CF Bronchiectasis — Etiology, Severity, Airway Clearance, NTM, and Systemic Therapy | Bronchiectasis Airway Clearance and Pharmacotherapy | `macrolide_maintenance` | Macrolide Maintenance Therapy: Azithromycin EMBRACE/BAT/BLESS RCTs, Erythromycin Evidence, P. aeruginosa Colonization Inhaled Tobramycin/Aztreonam, and Exacerbation Management | `select` |  |  |  |

### Non-Invasive Ventilation — `pulmonology_niv_respiratory_failure_cf`

Screen: 1 page(s) · 2 section(s) · 7 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Non-Invasive Ventilation: Indications, Titration, and Chronic Management | Indications and Patient Selection | `niv_acute` | Acute NIV Indications (Hospital Setting) | `select` |  |  |  |
| Non-Invasive Ventilation: Indications, Titration, and Chronic Management | Indications and Patient Selection | `niv_chronic` | Chronic NIV Indications | `select` |  |  |  |
| Non-Invasive Ventilation: Indications, Titration, and Chronic Management | Device Selection, Settings, and Troubleshooting | `niv_modes` | NIV Modes and Settings | `select` |  |  |  |
| Non-Invasive Ventilation: Indications, Titration, and Chronic Management | Device Selection, Settings, and Troubleshooting | `niv_interface` | Mask Interface and Leak Management | `select` |  |  |  |
| Non-Invasive Ventilation: Indications, Titration, and Chronic Management | Device Selection, Settings, and Troubleshooting | `niv_download` | Device Download Interpretation and Compliance | `select` |  |  |  |
| Non-Invasive Ventilation: Indications, Titration, and Chronic Management | Device Selection, Settings, and Troubleshooting | `niv_followup` | Follow-Up Schedule and Titration Protocol — acute hospital start: discharge with home NIV + follow-up Q2-4 weeks; new home NIV for OHS/NM disease: Q1-4 week phone/telehealth check, then Q3-month clinic; chronic stable patients: Q6-12 months; ABG or end-tidal CO2 at each visit; download review each visit; if hypercapnia persists (PaCO2 above 45 on therapy): increase PS (raise IPAP); increase backup rate; consider AVAPS; check adherence; 6-minute walk test; PFTs for NM disease (FVC, NIF, MIP); PCF for cough clearance; acute exacerbation plan: action plan if increased dyspnea (increase IPAP 2-4 cmH2O; increase O2 if needed; emergency contact); invasive tracheostomy discussion: when BiPAP above 20 hours/day or PCF below 160 L/min (ALS); COPD rehabilitation during stable phase | `text` |  |  |  |
| Non-Invasive Ventilation: Indications, Titration, and Chronic Management | Device Selection, Settings, and Troubleshooting | `niv_notes` | NIV Management Notes and Pulmonology/Sleep Medicine/Respiratory Therapy/Neurology/DME Coordination | `textarea` |  |  |  |

### PAH — `pulmonology_pah_cf`

Screen: 1 page(s) · 3 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pulmonary Arterial Hypertension: Hemodynamic Classification, Risk Stratification, and PAH-Targeted Therapy | PAH Diagnosis: WHO Classification, RHC Hemodynamics, and Risk Stratification | `pah_class` | PAH WHO Classification Updated 2022 ESC Guidelines: Group 1 PAH: Idiopathic IPAH; Heritable BMPR2 ACVRL1; Drug and Toxin: Methamphetamine Fenfluramine Dasatinib Selexipag; Associated: CTD Scleroderma Highest Prevalence; Congenital Heart Disease; HIV; Portal Hypertension; Schistosomiasis; PVOD Pulmonary Veno-Occlusive Disease; Group 2 Left Heart Disease LHD Post-Capillary; Group 3 Lung Disease COPD ILD Hypoxia; Group 4 CTEPH Chronic Thromboembolic; Group 5 Unclear Mechanisms; Hemodynamic Diagnosis 2022 Updated: mPAP Above 20 mmHg; PVR Above 2 WU Wood Units; PCWP Below 15 mmHg; Right Heart Catheterization RHC Required; Previously mPAP Above 25; Vasoreactivity Testing Acute Vasodilator Challenge Adenosine Epoprostenol Nitric Oxide; Positive If mPAP Falls Below 40 and Decreases 10+ mmHg; Low-Risk Criteria: 6MWT Above 440m; RVEF Above 54%; BNP Below 50 or NT-proBNP Below 300; WHO Functional Class I-II; No Pericardial Effusion; TAPSE Above 2.4; RAP Below 8 | `select` |  |  |  |
| Pulmonary Arterial Hypertension: Hemodynamic Classification, Risk Stratification, and PAH-Targeted Therapy | PAH Diagnosis: WHO Classification, RHC Hemodynamics, and Risk Stratification | `pah_eval` | PAH Evaluation Workup: Echo Doppler TRV TR Velocity TAPSE RV Function RA Area; Perfusion Scan V-Q Rule Out CTEPH; CT Chest HRCT Ground Glass PVOD; Pulmonary Function Tests Spirometry DLCO; 6 Minute Walk Distance 6MWT Baseline; BNP NT-proBNP; LFT Renal Thyroid; ANA Anti-Scl-70 Anti-Centromere Anti-dsDNA; RF; HIV; LFTs; Coagulation INR; Genetic BMPR2 All Idiopathic Heritable; Liver Ultrasound Portal Hypertension; OB Contraception All Women PAH High Maternal Mortality 50%; Warfarin Anticoagulation IPAH Controversial Current Guidelines Individualize; Supplemental O2 SaO2 Below 90%; Iron Deficiency Common Ferritin TSAT Replace IV -- PAH EVALUATION AND WORKUP: ECHOCARDIOGRAPHY [INITIAL EVALUATION; SERIAL MONITORING]: TR VELOCITY [ABOVE 2.8 m/s ELEVATED PAP; ABOVE 3.4 m/s HIGHLY ELEVATED]; RV SIZE [RA:LA RATIO; RV/LV RATIO]; RV FUNCTION [TAPSE [TRICUSPID ANNULAR PLANE SYSTOLIC EXCURSION] ABOVE 1.8-2.4 NORMAL; BELOW 1.8 = RV DYSFUNCTION]; PERICARDIAL EFFUSION [MARKER SEVERITY; BELOW 2.5 cm LOW-RISK FEATURE; SIGN OF RV FAILURE ELEVATED RAP]; INFERIOR VENA CAVA [IVC COLLAPSIBILITY; ELEVATED RAP IF NON-COLLAPSING ABOVE 2.1 cm]; PULMONARY FUNCTION TESTING [ALL PATIENTS PAH]: SPIROMETRY [OFTEN NORMAL OR MILD RESTRICTIVE IDIOPATHIC; SEVERE OBSTRUCTION SUGGEST GROUP 3]; DLCO [DIFFUSING CAPACITY CO; REDUCED VASCULAR AREA; BELOW 60% COMMON CTD; SERIAL DECLINE SSC ANNUAL SCREEN]; EXERCISE TESTING [6MWT; CPET CARDIOPULMONARY EXERCISE]; LAB WORKUP [COMPREHENSIVE]: ANA [CTD SCREEN; IF POSITIVE ADD ANTI-DNA ANTI-SSA ANTI-CENTROMERE ANTI-Scl-70; SSC SCREEN ANTI-CENTROMERE ANTI-Scl-70]; RF ANTI-CCP [RA]; ANTI-PHOSPHOLIPID [CATASTROPHIC CTEPH RISK]; HIV [ALL NEW PAH]; HEPATITIS B C [LIVER DISEASE SCREEN]; THYROID [TSH; HYPO HYPER ASSOCIATED]; LFTs [CONGESTIVE HEPATOPATHY; DRUGS]; IRON STUDIES [FERRITIN TSAT; IRON DEFICIENCY VERY COMMON PAH 43%; IV IRON CORRECTION IMPROVES EXERCISE CAPACITY]; COAGULATION; PREGNANCY TEST [WOMEN CHILDBEARING AGE; CONTRACEPTION CRITICALLY IMPORTANT; MATERNAL MORTALITY 25-50% PAH PREGNANCY; AVOID PREGNANCY; ESTROGEN CONTRACEPTION AVOID THROMBOSIS RISK; IUD PREFERRED; SURGICAL STERILIZATION COUNSELED]; GENETIC COUNSELING [BMPR2 MUTATION ALL PATIENTS DIAGNOSED IPAH HERITABLE YOUNG; FAMILY SCREEN OBLIGATORY CARRIER 25% PENETRANCE]; V/Q SCAN [RULE OUT CTEPH GROUP 4; BETTER THAN CTPA FOR DISTAL DISEASE; NORMAL = GROUP 1-3]; CT PA [IF V/Q ABNORMAL; DEFINE ANATOMY; RULE OUT MEDIASTINAL FIBROSING]; OVERNIGHT OXIMETRY SLEEP STUDY [GROUP 3 CONTRIBUTION; TREAT OSA]; SUPPLEMENTAL O2 [ALL PATIENTS SaO2 BELOW 90%; NOCTURNAL O2 IF NOCTURNAL DESATURATIONS; AMBULATORY IF EXERCISE DESATURATIONS] | `text` |  |  |  |
| Pulmonary Arterial Hypertension: Hemodynamic Classification, Risk Stratification, and PAH-Targeted Therapy | PAH Targeted Therapy: ERA, PDE5i, sGC Stimulators, and Prostanoids | `pah_treatment` | PAH Targeted Therapy ESC Guidelines: ERA Endothelin Receptor Antagonist: Ambrisentan Letairis 5-10mg QD; Macitentan Opsumit 10mg QD Superior SERAPHIN Trial 45% Reduction Morbidity Mortality; Bosentan Tracleer 62.5-125mg BID Liver Toxicity Monthly LFT; PDE5 Inhibitor: Sildenafil 20mg TID SUPER-2; Tadalafil 40mg QD PHIRST; sGC Stimulator: Riociguat Adempas 0.5-2.5mg TID PATENT-1 NOT Combine PDE5; IP Receptor Agonist: Selexipag Uptravi 200-1600mcg BID GRIPHON 40% Event Reduction; Prostanoids: Epoprostenol IV Flolan Veletri Gold Standard Severe PAH NYHA III-IV; Treprostinil SubQ IV Inhaled Oral Orenitram; Iloprost Inhaled Ventavis 6-9x Daily; Initial Combination Therapy: ERA+PDE5i Ambrisentan+Tadalafil AMBITION 50% Risk Reduction; Balloon Atrial Septostomy Right Heart Failure Bridge Transplant; Lung Transplant End-Stage; CCB Vasoreactive Only Sustained Response; Avoid Digoxin Warfarin Routine; Iron IV Replace; O2 SaO2 Below 90%; Diuretics Congestive | `select` |  |  |  |
| Pulmonary Arterial Hypertension: Hemodynamic Classification, Risk Stratification, and PAH-Targeted Therapy | PAH Targeted Therapy: ERA, PDE5i, sGC Stimulators, and Prostanoids | `pah_notes_detail` | PAH Management Plan and Notes: WHO Group Confirmed, Hemodynamics RHC mPAP PVR PCWP CI, WHO Functional Class, 6MWT Baseline, BNP NT-proBNP, Risk Category Low Intermediate High, Current PAH Regimen, Vasoreactivity Result, BMPR2 Genetic Status, Contraception if Female, Iron Status, O2 Requirement, Next RHC Date, Transplant Referral Status, Coordination Notes | `textarea` |  |  |  |
| Pulmonary Arterial Hypertension: Hemodynamic Classification, Risk Stratification, and PAH-Targeted Therapy | PAH Management Notes | `pah_mgmt_notes` | PAH Management Notes and Pulmonology PAH Specialist/Cardiology RHC/Rheumatology CTD-PAH/Pharmacy ERA Prostanoid REMS/Nursing Home Epoprostenol Pump/Social Work REMS Education Insurance/Genetic Counseling BMPR2/Reproductive Health Contraception/Transplant Program Lung/Cardiac Rehab Exercise PAH/Cardiothoracic Surgery PEA CTEPH/Radiology V-Q CT/Coordination Notes | `textarea` |  |  |  |

### PFT Interpretation — `pft_interpretation_cf`

Screen: 1 page(s) · 3 section(s) · 11 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| PFT Results and Interpretation | Spirometry | `fvc_pct` | FVC % predicted | `number` |  |  |  |
| PFT Results and Interpretation | Spirometry | `fev1_pct` | FEV1 % predicted | `number` |  |  |  |
| PFT Results and Interpretation | Spirometry | `fev1_fvc_ratio` | FEV1/FVC Ratio | `number` |  |  |  |
| PFT Results and Interpretation | Spirometry | `post_bronch_improvement` | Significant post-bronchodilator improvement (>12% and >200mL FEV1) | `checkbox` |  |  |  |
| PFT Results and Interpretation | Lung Volumes (if done) | `tlc_pct` | TLC % predicted | `number` |  |  |  |
| PFT Results and Interpretation | Lung Volumes (if done) | `rv_pct` | RV % predicted | `number` |  |  |  |
| PFT Results and Interpretation | Lung Volumes (if done) | `dlco_pct` | DLCO % predicted | `number` |  |  |  |
| PFT Results and Interpretation | Lung Volumes (if done) | `kco_pct` | KCO % predicted | `number` |  |  |  |
| PFT Results and Interpretation | Interpretation | `pattern` | Spirometry Pattern | `select` |  |  |  |
| PFT Results and Interpretation | Interpretation | `severity` | Severity (if abnormal) | `select` |  |  |  |
| PFT Results and Interpretation | Interpretation | `clinical_correlation` | Clinical Correlation and Plan | `textarea` |  |  |  |

### PFT Interpretation — `pulmonology_pft_interpretation_cf`

Screen: 1 page(s) · 4 section(s) · 21 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pulmonary Function Test (PFT) Interpretation | Spirometry Results | `pft_fvc_pct` | FVC (% predicted) | `number` |  |  |  |
| Pulmonary Function Test (PFT) Interpretation | Spirometry Results | `pft_fev1_pct` | FEV1 (% predicted) | `number` |  |  |  |
| Pulmonary Function Test (PFT) Interpretation | Spirometry Results | `pft_fev1_fvc_ratio` | FEV1/FVC Ratio (post-bronchodilator) | `text` |  |  |  |
| Pulmonary Function Test (PFT) Interpretation | Spirometry Results | `pft_fef25_75_pct` | FEF 25-75% (% predicted) — small airway flow | `number` |  |  |  |
| Pulmonary Function Test (PFT) Interpretation | Spirometry Results | `pft_pef_pct` | Peak Expiratory Flow (% predicted) | `number` |  |  |  |
| Pulmonary Function Test (PFT) Interpretation | Spirometry Results | `pft_effort_quality` | Test Quality and Effort | `select` |  |  |  |
| Pulmonary Function Test (PFT) Interpretation | Spirometry Pattern Interpretation | `pft_pattern` | Spirometry Pattern | `select` |  |  |  |
| Pulmonary Function Test (PFT) Interpretation | Spirometry Pattern Interpretation | `pft_obstruction_severity` | Obstruction Severity (if obstructive pattern) | `select` |  |  |  |
| Pulmonary Function Test (PFT) Interpretation | Spirometry Pattern Interpretation | `pft_restriction_severity` | Restriction Severity (if restrictive pattern — requires TLC for confirmation) | `select` |  |  |  |
| Pulmonary Function Test (PFT) Interpretation | Spirometry Pattern Interpretation | `pft_bronchodilator_response` | Bronchodilator Reversibility (post-albuterol) | `select` |  |  |  |
| Pulmonary Function Test (PFT) Interpretation | Lung Volumes and Diffusing Capacity | `pft_tlc_pct` | Total Lung Capacity (TLC) — % predicted | `number` |  |  |  |
| Pulmonary Function Test (PFT) Interpretation | Lung Volumes and Diffusing Capacity | `pft_rv_pct` | Residual Volume (RV) — % predicted | `number` |  |  |  |
| Pulmonary Function Test (PFT) Interpretation | Lung Volumes and Diffusing Capacity | `pft_rv_tlc` | RV/TLC Ratio (elevated suggests air trapping) | `text` |  |  |  |
| Pulmonary Function Test (PFT) Interpretation | Lung Volumes and Diffusing Capacity | `pft_lung_volume_interpretation` | Lung Volume Interpretation | `select` |  |  |  |
| Pulmonary Function Test (PFT) Interpretation | Lung Volumes and Diffusing Capacity | `pft_dlco_pct` | DLCO (% predicted — corrected for hemoglobin if available) | `number` |  |  |  |
| Pulmonary Function Test (PFT) Interpretation | Lung Volumes and Diffusing Capacity | `pft_dlco_interpretation` | DLCO Interpretation | `select` |  |  |  |
| Pulmonary Function Test (PFT) Interpretation | Lung Volumes and Diffusing Capacity | `pft_dlco_obstruction_pattern` | Obstructive Disease with DLCO Context | `select` |  |  |  |
| Pulmonary Function Test (PFT) Interpretation | Clinical Diagnosis and Management | `pft_clinical_diagnosis` | Clinical Diagnosis Supported by PFT | `select` |  |  |  |
| Pulmonary Function Test (PFT) Interpretation | Clinical Diagnosis and Management | `pft_treatment_change` | Treatment Change Based on PFT | `select` |  |  |  |
| Pulmonary Function Test (PFT) Interpretation | Clinical Diagnosis and Management | `pft_follow_up_pft` | Repeat PFT Plan | `select` |  |  |  |
| Pulmonary Function Test (PFT) Interpretation | Clinical Diagnosis and Management | `pft_notes` | PFT Interpretation Notes and Clinical Correlation | `textarea` |  |  |  |

### Pleural Disease — `pulmonology_pleural_disease_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pleural Effusion — Light Criteria, Malignant Effusion, Empyema, Mesothelioma | Effusion Classification and Diagnostics | `light_criteria` | Light Criteria and Pleural Fluid Analysis (PLEURAL EFFUSION CLASSIFICATION: TRANSUDATE: low protein; elevated hydrostatic pressure or reduced oncotic pressure; EXUDATE: high protein; local inflammation; LIGHT CRITERIA (any one = exudate): (1) Pleural/serum protein ratio >0.5; (2) Pleural/serum LDH ratio >0.6; (3) Pleural LDH >2/3 ULN serum LDH; SENSITIVITY 98%; SPECIFICITY 83%; MISCLASSIFICATION: CHF on diuresis (borderline protein); CORRECT WITH SERUM-EFFUSION ALBUMIN GRADIENT (SEAG) or SERUM-EFFUSION PROTEIN GRADIENT; ADDITIONAL PLEURAL FLUID TESTS: PROTEIN + LDH + glucose + pH + cell differential + culture/Gram stain + cytology; pH <7.2: complicated parapneumonic or malignant; GLUCOSE: <60 mg/dL: complicated parapneumonic, TB, rheumatoid; CELL COUNT: PREDOMINANT PMN: parapneumonic, PE; LYMPHOCYTE PREDOMINANT (>50%): TB, malignancy, lymphoma, chylothorax; EOSINOPHIL PREDOMINANT (>10%): air or blood in pleural space; drug; parasites; CYTOLOGY: SINGLE SAMPLE SENSITIVITY: 60-70%; 3 SAMPLES: 80%; MESOTHELIOMA: cytology poor sensitivity; biopsy required; ADA (ADENOSINE DEAMINASE): elevated in TB pleuritis (sensitivity 93%, specificity 96%); useful in high TB prevalence; CHOLESTEROL: chylous effusion (TG >110); pseudochylous (rheumatoid); AMYLASE: elevated in esophageal rupture, pancreatitis, malignancy | `text` |  |  |  |
| Pleural Effusion — Light Criteria, Malignant Effusion, Empyema, Mesothelioma | Effusion Classification and Diagnostics | `empyema` | Parapneumonic Effusion and Empyema Staging | `select` |  |  |  |
| Pleural Effusion — Light Criteria, Malignant Effusion, Empyema, Mesothelioma | Malignant Pleural Effusion and Mesothelioma | `mpe` | Malignant Pleural Effusion Management and IPC (MALIGNANT PLEURAL EFFUSION (MPE): CAUSES: lung (36%), breast (25%), lymphoma (10%), ovarian (5%), GI (5%), mesothelioma, unknown primary; DIAGNOSIS: CYTOLOGY: positive in 60-70% (3 samples); PLEURAL BIOPSY (CT-guided or thoracoscopy): higher yield; THORACOSCOPIC BIOPSY: if cytology negative; PD-L1 testing on biopsy; PROGNOSIS: LENT SCORE (LDH, ECOG, NLR, tumor type): predicts survival; LOW LENT: longer survival; HIGH LENT: shorter; SYMPTOMATIC MANAGEMENT: THERAPEUTIC THORACENTESIS: 1-1.5 L removed; re-expansion pulmonary edema risk (limit rate); PLEURODESIS: CHEMICAL PLEURODESIS: talc (sterile); instillation via tube or insufflation via thoracoscopy (TALC PLEURAGE); TALC SLURRY vs. TALC POUDRAGE: similar efficacy; MESOFLOW trial; INDICATIONS: good performance status + trapped lung absent; INDWELLING PLEURAL CATHETER (IPC/Pleurx): tunneled subcutaneous; patient self-drains at home; AMPLE TRIAL: IPC vs. talc pleurodesis: similar QoL; SPONTANEOUS PLEURODESIS: 50% with IPC; IPC ADVANTAGE: outpatient; TRAPPED LUNG: IPC preferred over pleurodesis (lung will not re-expand); COMBINATION: IPC + pleurodesis (SWIFT trial): not superior; PALLIATIVE: focus on symptom control; dyspnea reduction; PLEURAL MANOMETRY: measure pleural pressure during drainage to detect trapped lung (pressure falls rapidly = elastic recoil not fluid) | `text` |  |  |  |
| Pleural Effusion — Light Criteria, Malignant Effusion, Empyema, Mesothelioma | Malignant Pleural Effusion and Mesothelioma | `mesothelioma` | Malignant Pleural Mesothelioma — Asbestos, Nivolumab/Ipilimumab, and Surgery | `select` |  |  |  |

### Pulmonary Embolism — `pulmonology_pulmonary_embolism_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pulmonary Embolism PE — Risk Stratification, Diagnosis, and Treatment | Pre-test Probability, Diagnosis, and Risk Classification | `pe_f1` | Pulmonary Embolism Evaluation: EPIDEMIOLOGY (600000-900000 CASES US ANNUALLY; THIRD MOST COMMON ACUTE CARDIOVASCULAR EVENT AFTER MI AND STROKE; 100000-200000 DEATHS; HALF OF VTE; RISK FACTORS (VIRCHOW TRIAD: HYPERCOAGULABILITY VENOUS STASIS ENDOTHELIAL INJURY; MAJOR RISKS: MAJOR SURGERY PARTICULARLY ORTHOPEDIC JOINT HIP KNEE; TRAUMA; ACTIVE CANCER MOST IMPORTANT ONGOING RISK; PROLONGED IMMOBILIZATION HOSPITALIZATION; PRIOR VTE STRONGEST RECURRENCE PREDICTOR; MODERATE RISKS: ORAL CONTRACEPTIVE PILLS ESTROGEN HORMONES; PREGNANCY POSTPARTUM 5x RISK HIGHEST POSTPARTUM; THROMBOPHILIA: FACTOR V LEIDEN MOST COMMON; PROTHROMBIN G20210A; ANTIPHOSPHOLIPID SYNDROME APL MOST CLINICALLY SIGNIFICANT; PROTEIN C S DEFICIENCY; ANTITHROMBIN DEFICIENCY; CLINICAL PRESENTATION (DYSPNEA MOST COMMON; PLEURITIC CHEST PAIN; HEMOPTYSIS; SYNCOPE PRESYNCOPE MASSIVE PE; TACHYCARDIA HYPOXIA SIGNS; DVT: UNILATERAL LEG SWELLING PAIN ERYTHEMA WARMTH; PRE-TEST PROBABILITY (WELLS PE SCORE: LESS THAN 2 LOW; 2-6 MODERATE; OVER 6 HIGH; ALTERNATIVE PE CLINICAL CRITERIA PESI; PERC RULE RULE OUT LOW RISK WITHOUT TESTING; PERC NEGATIVE NO TEST NEEDED; D-DIMER (HIGH SENSITIVITY LOW SPECIFICITY; NEGATIVE D-DIMER RULES OUT VTE LOW PROBABILITY; AGE-ADJUSTED D-DIMER REDUCES OVERDIAGNOSIS; NOT USEFUL MODERATE-HIGH PRETEST; CT PULMONARY ANGIOGRAPHY CTPA GOLD STANDARD; V/Q SCAN PREFERRED RENAL FAILURE CONTRAST ALLERGY; COMPRESSION ULTRASOUND DVT; ECHOCARDIOGRAPHY RV DYSFUNCTION STRAIN; TROPONIN BNP RISK STRATIFICATION) | `text` |  |  |  |
| Pulmonary Embolism PE — Risk Stratification, Diagnosis, and Treatment | Pre-test Probability, Diagnosis, and Risk Classification | `pe_f2` | Anticoagulation, Reperfusion, and Duration | `select` |  |  |  |

### Pulmonary Hypertension — `pulmonology_pulmonary_hypertension_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pulmonary Arterial Hypertension: WHO Classification, Right Heart Catheterization, and Targeted Therapy | PAH Diagnosis, WHO Classification Groups, and Hemodynamic Assessment | `pah_class` | WHO PH Classification: Group 1 PAH Idiopathic IPAH Heritable HPAH Drugs Toxins Associated APAH CTD SSc; Group 2 Left Heart Disease LV Systolic Diastolic Valvular; Group 3 Lung Disease Hypoxia COPD ILD; Group 4 CTEPH Chronic Thromboembolic Pulmonary Hypertension; Group 5 Unclear; RHC Definition mPAP Above 20 mmHg PVR Above 2 WU Wedge Below 15; 6MWT 6-Minute Walk Test; WHO FC I-IV NYHA Analog; BNP NT-proBNP; Echo Estimated RVSP; Risk Stratification Low Intermediate High; ESC 2022 Guidelines; PVOD Pulmonary Veno-Occlusive Disease | `select` |  |  |  |
| Pulmonary Arterial Hypertension: WHO Classification, Right Heart Catheterization, and Targeted Therapy | PAH Diagnosis, WHO Classification Groups, and Hemodynamic Assessment | `pah_treatment` | PAH Treatment WHO FC II-IV Goal-Oriented: Low Risk FC I-II 6MWT Above 440m BNP Normal; Endothelin Receptor Antagonists ERA: Bosentan BREATHE-1 125mg BID Dual ETA/ETB LFTs Monthly; Ambrisentan Letairis 5-10mg QD ETA Selective Less Hepatotoxic; Macitentan Opsumit 10mg QD SERAPHIN Reduce Mortality+Morbidity; PDE5 Inhibitors: Sildenafil Revatio 20mg TID; Tadalafil Adcirca 40mg QD; sGC Riociguat Adempas 0.5-2.5mg TID Never With PDE5i; Selexipag Uptravi IP Receptor Agonist GRIPHON Reduce Events; Prostacyclins: Epoprostenol Flolan IV Continuous Central Most Effective; Treprostinil Remodulin SC/IV Orenitram PO Tyvaso Inhaled; Iloprost Ventavis Inhaled; Combination AMBITION Ambrisentan+Tadalafil Superior Monotherapy FC II-III; Lung Transplant Refractory -- PAH TARGETED THERAPY: GENERAL PRINCIPLES [ESC 2022 GUIDELINES; RISK STRATIFICATION-BASED TREATMENT]: RISK ASSESSMENT [MULTI-PARAMETER: FC; 6MWT; BNP; HEMODYNAMICS; IMAGING; LOW RISK [FC I-II; 6MWT ABOVE 440M; BNP LOW] = AIM; INTERMEDIATE-LOW; INTERMEDIATE-HIGH; HIGH RISK [FC IV; 6MWT BELOW 165M; BNP HIGH; RA PRESSURE ABOVE 14; CI BELOW 2.0]]; INITIAL COMBINATION THERAPY [FC II-III; ESC 2022 RECOMMEND INITIAL DUAL COMBINATION]: AMBITION TRIAL [AMBRISENTAN+TADALAFIL vs MONOTHERAPY; PRIMARY EVENT RATE REDUCTION 50%; FC II-III; PREFERRED INITIAL STRATEGY]; ENDOTHELIN RECEPTOR ANTAGONISTS [ERA; BLOCK ET-1 VASOCONSTRICTION PROLIFERATION]: BOSENTAN [TRACLEER; 125 mg BID; DUAL ETA+ETB; BREATHE-1 TRIAL; LFTs MONTHLY [HEPATOTOXIC; CHECK ALT/AST]; TERATOGENIC; DRUG INTERACTIONS [SIMVASTATIN; OCP]]; AMBRISENTAN [LETAIRIS; PULMONARY HYPERTENSION; 5-10 mg QD; ETA SELECTIVE; ARIES-1/2; LESS HEPATOTOXICITY; PERIPHERAL EDEMA; TERATOGENIC REMS]; MACITENTAN [OPSUMIT; 10 mg QD; SERAPHIN [MORBIDITY+MORTALITY ENDPOINT REDUCTION 45%; NEJM 2013; FDA 2013]; BEST EVIDENCE ENDPOINT REDUCTION]; PDE-5 INHIBITORS [BLOCK cGMP BREAKDOWN; ENHANCE NO PATHWAY]: SILDENAFIL [REVATIO; 20 mg TID [OFF-LABEL HIGHER DOSES USED]; SUPER TRIAL; HYPOTENSION ERECTILE DYSFUNCTION VISION]; TADALAFIL [ADCIRCA; 40 mg QD; PHIRST TRIAL; QD PREFERRED ADHERENCE]; SOLUBLE GUANYLATE CYCLASE STIMULATOR: RIOCIGUAT [ADEMPAS; 0.5-2.5 mg TID TITRATE; CHEST TRIAL; PATENT-1+2 PAH+CTEPH; DO NOT COMBINE WITH PDE5i [PROFOUND HYPOTENSION; CONTRAINDICATED]]; PROSTACYCLIN RECEPTOR AGONIST: SELEXIPAG [UPTRAVI; IP RECEPTOR AGONIST [NOT PROSTANOID ITSELF]; GRIPHON NEJM 2015 [COMPOSITE ENDPOINT REDUCTION 40%]; 200-1600 mcg BID; TITRATE; HEADACHE NAUSEA JAW PAIN FLUSHING]; PROSTANOIDS/PROSTACYCLINS: EPOPROSTENOL [FLOLAN VELETRI; CONTINUOUS IV CENTRAL CATHETER; MOST EFFECTIVE CLASS [SURVIVE-1/2 SURVIVAL BENEFIT]; FIRST-LINE FC III-IV HIGH-RISK; DOSE 2-40 ng/kg/MIN; t1/2 3-5 MIN; NEVER ABRUPT DISCONTINUE [REBOUND PH DEATH]; PUMP/CATHETER COMPLICATIONS; COLD CHAIN]; TREPROSTINIL [REMODULIN SC [INFUSION PUMP; SITE PAIN LIMITING]; REMODULIN IV [CENTRAL; ALTERNATIVE]; TYVASO INHALED [4+ TIMES/DAY; COUGH]; ORENITRAM PO [BIOAVAILABILITY VARIABLE; GI SIDE EFFECTS]]; ILOPROST [VENTAVIS INHALED; 6-9X/DAY; BRONCHOSPASM; SYSTEMIC HYPOTENSION]; TRANSPLANT [BILATERAL LUNG OR HEART-LUNG; FC III-IV REFRACTORY TO MAX MEDICAL THERAPY; MEDIAN SURVIVAL 5Y POST-TRANSPLANT; LISTED EARLY DURING STABILIZATION]; ACUTE VASOREACTIVITY TESTING [5-10% IPAH POSITIVE RESPONDERS; CCBs LONG-TERM DILTIAZEM 720 mg QD AMLODIPINE 20 mg QD NIFEDIPINE 240 mg QD ONLY SUSTAINED RESPONDERS] | `text` |  |  |  |
| Pulmonary Arterial Hypertension: WHO Classification, Right Heart Catheterization, and Targeted Therapy | Pulmonary Hypertension Management Notes | `pah_mgmt_notes` | Pulmonary Hypertension Management Notes and Pulmonology PH Expert Center/Cardiology/Rheumatology CTD/Cardiothoracic Surgery/Pharmacy/Nursing/Social Work/Transplant Team/Genetics BMPR2/Right Heart Catheterization Lab Coordination | `textarea` |  |  |  |

### Sarcoidosis — `pulmonology_sarcoidosis_depth_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Sarcoidosis Depth — Staging, Extrapulmonary, Steroids, Steroid-Sparing, and Refractory | Sarcoidosis Diagnosis and Staging | `sarc_overview` | Scadding Radiographic Stages (Stage 0: Normal CXR, Stage I: BHL Only, Stage II: BHL + Parenchymal Infiltrates, Stage III: Parenchymal Only, Stage IV: Fibrosis), Non-Caseating Granuloma Pathogenesis, ACE and Calcium as Biomarkers, and Bronchoalveolar Lavage CD4:CD8 Ratio >3.5 (SARCOIDOSIS: SYSTEMIC GRANULOMATOUS DISEASE OF UNKNOWN ETIOLOGY; EPIDEMIOLOGY: African-American: 35-80/100,000; White: 10-14/100,000; peak onset 20-50 years; PATHOGENESIS: ENVIRONMENTAL TRIGGER (unknown antigen; possibly mycobacteria; propionibacteria) + SUSCEPTIBLE HOST + CD4 T-CELL ACTIVATION + MACROPHAGE AGGREGATION + NON-CASEATING GRANULOMA FORMATION; SCADDING STAGES: STAGE 0: NORMAL CHEST X-RAY; STAGE I: BILATERAL HILAR LYMPHADENOPATHY (BHL) ONLY; spontaneous remission 80% at 2 years; STAGE II: BHL + PARENCHYMAL INFILTRATES; remission 50-65%; STAGE III: PARENCHYMAL INFILTRATES only (no BHL); remission 25-30%; STAGE IV: PULMONARY FIBROSIS; irreversible; DIAGNOSIS: CLINICAL + RADIOLOGICAL + HISTOLOGICAL; non-caseating granuloma on biopsy (EXCLUDE TB; fungal; foreign body); TISSUE BIOPSY SITES: ENDOBRONCHIAL LESIONS; LYMPH NODES (mediastinal via EBUS-TBNA); SKIN; LIVER; CONJUNCTIVA; TRANSBRONCHIAL BIOPSY: 40-90% yield; BAL: CD4:CD8 RATIO >3.5 (diagnostic value; sensitivity 53%; specificity 94%); SERUM ACE: elevated in 60% active sarcoidosis; NOT diagnostic (low specificity); HYPERCALCEMIA: 10% patients; activated macrophages produce 1-alpha-hydroxylase (extrarenal); converts 25-OH-D3 to 1,25(OH)2D3; 24h URINE CALCIUM; AVOID excess vitamin D in sarcoidosis; SPEP (hypergammaglobulinemia); CRP; CBC (lymphopenia; anemia); PFTS: RESTRICTIVE PATTERN (reduced TLC; FVC; reduced DLCO); obstructive in endobronchial disease; mixed pattern; 6MWT; LOEFGREN SYNDROME: BHL + ERYTHEMA NODOSUM + BILATERAL ANKLE ARTHRITIS + FEVER; benign; 90% remit without treatment; HLA-DRB1*03; HEERFORDT SYNDROME (UVEOPAROTID FEVER): uveitis + parotid enlargement + fever + facial palsy | `text` |  |  |  |
| Sarcoidosis Depth — Staging, Extrapulmonary, Steroids, Steroid-Sparing, and Refractory | Sarcoidosis Diagnosis and Staging | `sarc_extrapulmonary` | Extrapulmonary Sarcoidosis: Ocular Uveitis 25% (Posterior Uveitis Aggressive, Topical and Systemic Steroids), Cutaneous Lupus Pernio Nasal/Cheek Violaceous, Neurosarcoidosis (CN VII Most Common, CSF Lymphocytosis), Hypercalcemia, and Cardiac (Separate Form) | `select` |  |  |  |
| Sarcoidosis Depth — Staging, Extrapulmonary, Steroids, Steroid-Sparing, and Refractory | Sarcoidosis Treatment Strategy | `sarc_steroids` | Corticosteroid Indications (Respiratory Failure, Hypercalcemia, Neurosarcoidosis, Cardiac, Ocular Failing Topical, Hepatic Failure), Prednisone 20-40 mg/day Initial, 6-24 Month Taper, Relapse 30% on Taper, and Monitoring PFTs and CXR Every 3-6 Months (SARCOIDOSIS TREATMENT STRATEGY: OBSERVATION (NO TREATMENT): STAGE I (BHL ONLY): 80% remit spontaneously; observe if asymptomatic; STAGE II: 50-60% remit; treat if symptomatic or PFT decline; STAGE III-IV: less spontaneous remission; treatment more often needed; CORTICOSTEROID INDICATIONS: PULMONARY: symptomatic disease; progressive PFT decline (FVC fall >10% or DLCO fall >15%); Stage III-IV; HYPERCALCEMIA; NEUROSARCOIDOSIS; CARDIAC SARCOIDOSIS; OCULAR: posterior uveitis; refractory anterior uveitis; HEPATIC FAILURE; CUTANEOUS: lupus pernio; disfiguring; SYSTEMIC SYMPTOMS: fever; fatigue; weight loss; PREDNISONE DOSING: INITIAL: 20-40 mg/day (0.5 mg/kg) x 1-3 months; MAINTENANCE: 10-20 mg/day x 6-12 months; TAPER: gradual over 12-24 months; relapse common (30%) on taper; TOTAL DURATION: 12-24 months minimum for pulmonary; MONITORING: PFTs Q3-6 months; CXR Q6 months; serum ACE (imperfect but trends useful); urinary calcium; BMD (DEXA at 6-12 months); STEROID COMPLICATIONS: bone loss; DM; hypertension; weight gain; cataracts; adrenal suppression; INHALED CORTICOSTEROIDS: endobronchial disease with cough; limited efficacy for parenchymal disease; TOPICAL STEROIDS: anterior uveitis; skin; nasal; LOEFGREN: usually NSAIDs only + observation; HYPERCALCEMIA: hydroxychloroquine effective; prednisone for severe; low calcium diet; avoid sun; avoid vitamin D supplements; CUTANEOUS SARCOID (non-lupus pernio): intralesional steroids; hydroxychloroquine | `text` |  |  |  |
| Sarcoidosis Depth — Staging, Extrapulmonary, Steroids, Steroid-Sparing, and Refractory | Sarcoidosis Treatment Strategy | `sarc_sparing` | Steroid-Sparing Agents: Methotrexate 10-15 mg/week (Most Studied, ATS Guidelines), Azathioprine 100-150 mg/day, Mycophenolate, Hydroxychloroquine for Skin and Calcium, and Refractory Anti-TNF Infliximab ACTOR Trial ORR vs. Adalimumab | `select` |  |  |  |

### Sarcoidosis — `pulmonology_sarcoidosis_cf`

Screen: 1 page(s) · 3 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Sarcoidosis: Diagnosis, Organ Involvement Staging, and Immunosuppressive Therapy | Sarcoidosis Diagnosis: Biopsy, Chest Staging, and Organ Assessment | `sarc_class` | Sarcoidosis Diagnosis: Non-Caseating Epithelioid Granulomas Pathognomonic Plus Exclusion Other Causes; Chest Radiograph Staging: 0 Normal; I Bilateral Hilar Lymphadenopathy BHL Only; II BHL + Parenchymal Infiltration; III Parenchymal Infiltration Without BHL; IV Pulmonary Fibrosis; Most Resolve Stage I-II Spontaneously; Stage III-IV Progressive; PFT Restrictive Reduced DLCO; HRCT Ground Glass Bronchovascular Nodules Lymph Nodes Upper Lobe; Biopsy Sites: Bronchoscopy BAL Endobronchial Biopsy EBUS-TBNA Transbronchial; Skin Biopsy If Lesion; Lymph Node FNA EBUS; Open Video Mediastinoscopy; BAL CD4/CD8 Ratio Above 3.5 Suggestive Not Diagnostic; ACE Angiotensin-Converting Enzyme Elevated 75% Active; LDH Elevated; Hypercalcemia Hypercalciuria 1-alpha Hydroxylase Granuloma Activation Vitamin D; Lofgren Syndrome Bilateral BHL Erythema Nodosum Arthritis Fever Good Prognosis 80% Resolve 2 Years; Heerfordt Uveoparotid Fever Uveitis Parotid Enlargement VII Nerve Palsy Fever; Hypopituitarism Diabetes Insipidus Neurosarcoid Hypothalamus | `select` |  |  |  |
| Sarcoidosis: Diagnosis, Organ Involvement Staging, and Immunosuppressive Therapy | Sarcoidosis Diagnosis: Biopsy, Chest Staging, and Organ Assessment | `sarc_organs` | Sarcoidosis Organ Involvement and Monitoring: Pulmonary 90%: Stage PFTs DLCO HRCT; Lymph Node Peripheral Mediastinal; Skin 25%: Lupus Pernio Violaceous Nasal Cheeks Specific; Erythema Nodosum Non-Specific; Eyes 25%: Anterior Posterior Uveitis Slit-Lamp Annual; Band Keratopathy Glaucoma; Retina; Liver Spleen 20-30%: Cholestatic LFT Hepatomegaly; Joints 5-40%: Arthritis Dactylitis Bone Lytic; Bone Marrow Hypercalcemia Anemia; Cardiac 5%: EKG Holter Echo CMR FDG-PET ICD Indication; Neurologic 5-10%: MRI CSF; Kidney: CKD Hypercalciuria Nephrolithiasis Creatinine; Parotid Salivary Glands; Sinus Nasal; Hypercalciuria 24H Urine Calcium Nephrology; Osteoporosis Corticosteroid Prevention; Annual Ophthalmology Slit-Lamp; Annual Cardiology ECG Holter; FDG-PET Total Body Activity Assessment -- SARCOIDOSIS ORGAN MONITORING: PULMONARY [MOST COMMON; 90% PATIENTS]: ASSESSMENT [CXR Q6-12M ACTIVE; HRCT BASELINE; PFTs [FVC DLCO Q6-12M ACTIVE]; 6MWT STAGE II-IV]; EXTRAPULMONARY [SYSTEMATIC SCREENING AT DIAGNOSIS]: EYES [ANNUAL OPHTHALMOLOGY SLIT-LAMP [ANTERIOR UVEITIS MOST COMMON; CATARACT STEROID-INDUCED; GLAUCOMA; BAND KERATOPATHY; RETINAL INVOLVEMENT]]; HEART [12-LEAD ECG ANNUALLY; 48H HOLTER PALPITATIONS PRESYNCOPE; ECHO BASELINE; CMR LATE GADOLINIUM BASELINE UNEXPLAINED; FDG-PET [INFLAMMATION ACTIVITY; GUIDE IMMUNOSUPPRESSION DURATION]; PROGRAMMED STIMULATION EP STUDY SELECTED]; ICD INDICATION [SUSTAINED VT; COMPLETE AV BLOCK; SYNCOPE WITH INDUCIBLE VT]; PERMANENT PACEMAKER [AV BLOCK 2ND-DEGREE MOBITZ II; COMPLETE 3RD-DEGREE; LBBB + SYNCOPE]; RESYNCHRONIZATION [IF CARDIOMYOPATHY LBBB EF BELOW 35%]; LIVER [LFTs BASELINE AND MONITORING; ALP GGT ELEVATION CHOLESTATIC; HEPATOMEGALY; PORTAL HYPERTENSION RARE; BIOPSY IF ABNORMAL UNEXPLAINED]; KIDNEY [CREATININE; URINALYSIS; 24H URINE CALCIUM CREATININE; NEPHROLITHIASIS RISK; HYPERCALCIURIA RESTRICT DIETARY CALCIUM 600 mg/DAY HYDROXYCHLOROQUINE REDUCES]; BONE HEALTH [DEXA SCAN BEFORE CORTICOSTEROIDS; REPEAT Q2Y ON STEROIDS; CALCIUM 600 mg VITAMIN D 400 IU; BISPHOSPHONATE T-SCORE BELOW -2.5]; NEUROSARCOID MONITORING [MRI BRAIN SPINE GADOLINIUM; CSF IF ACUTE; NERVE CONDUCTION STUDY EMG PERIPHERAL]; ACTIVITY MONITORING [FDG-PET CT WHOLE BODY: QUANTIFY INFLAMMATION; GUIDE IMMUNOSUPPRESSION DURATION TAPER; MOST SENSITIVE; SELECTED REFRACTORY CARDIAC]; SERUM ACE [FOLLOW RESPONSE; NOT PRIMARY TREATMENT DECISION]; sIL-2R [BETTER SENSITIVITY MARKER] | `text` |  |  |  |
| Sarcoidosis: Diagnosis, Organ Involvement Staging, and Immunosuppressive Therapy | Sarcoidosis Treatment: Corticosteroids, Steroid-Sparing Agents, and Refractory Biologics | `sarc_treatment` | Sarcoidosis Treatment Indications: Observation Stage I Asymptomatic Many Resolve Spontaneously; Treatment Indications: Symptomatic Pulmonary Stage II-III Worsening PFT; Ocular Sarcoidosis Unless Topical Sufficient; Cardiac Sarcoidosis Arrhythmia Cardiomyopathy Block; Neurosarcoidosis Any; Hypercalcemia Renal Involvement; Skin Cosmetically Significant; Corticosteroids First-Line: Prednisone 20-40mg QD x1 Month Then Taper to 10-15mg Over 6-12 Months; Total Duration 1-2 Years; Inhaled Budesonide Mild Lung Only; Local Ocular Drops Mydriatic; Steroid-Sparing Second-Line: Methotrexate 10-20mg QW; Azathioprine 100-200mg QD; Hydroxychloroquine 200-400mg QD Hypercalcemia Skin Joints Mild Pulmonary; Leflunomide; Refractory Third-Line TNF Biologics: Infliximab 3-5mg/kg IV Q4-8W; Adalimumab 40mg Q2W; Refractory Neurosarcoid Cardiac; Screen TB Before TNF; Pentoxifylline; Thalidomide Lenalidomide Lupus Pernio Skin; Rituximab Refractory; Lung Transplant Stage IV Fibrosis End-Stage; Repository Corticotropin Injection Acthar; MTP Pulse IV Solumedrol Neurosarcoid Cardiac Acute | `select` |  |  |  |
| Sarcoidosis: Diagnosis, Organ Involvement Staging, and Immunosuppressive Therapy | Sarcoidosis Treatment: Corticosteroids, Steroid-Sparing Agents, and Refractory Biologics | `sarc_notes_detail` | Sarcoidosis Management Plan and Notes: Stage Chest X-Ray, Organs Involved, Biopsy Site and Result, PFT Baseline and Trend, ACE Level, Calcium and Hypercalciuria, ECG and Holter Result, Cardiac CMR FDG-PET Status, Current Treatment Prednisone Dose Steroid-Sparing, TB Screen Status Before TNF, Ophthalmology Annual Status, ICD Pacemaker Decision, Coordination Notes | `textarea` |  |  |  |
| Sarcoidosis: Diagnosis, Organ Involvement Staging, and Immunosuppressive Therapy | Sarcoidosis Management Notes | `sarc_mgmt_notes` | Sarcoidosis Management Notes and Pulmonology/Cardiology Cardiac Sarcoid EP/Neurology Neurosarcoid/Ophthalmology Uveitis Annual/Nephrology Hypercalciuria/Hepatology Liver/Dermatology Lupus Pernio/Pharmacy Infliximab TNF MTX/Infectious Disease TB Screen/Nuclear Medicine FDG-PET/Lung Transplant Center Stage IV/Nursing Education/Social Work/Coordination Notes | `textarea` |  |  |  |

### Severe Asthma Biologics — `pulmonology_asthma_biologics_depth_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Severe Asthma — Phenotyping, Biomarkers, Biologic Selection | Severe Asthma Phenotyping and Biomarkers | `severe_asthma` | Severe Asthma Definition, Phenotypes, and Biomarkers (SEVERE ASTHMA: requiring STEP 5 (high-dose ICS + LABA + biologic or OCS) to maintain control; OR uncontrolled on Step 4-5; PREVALENCE: 5-10% of asthma patients; PHENOTYPES: (1) TYPE 2 HIGH (T2H): EOSINOPHILIC: blood eosinophilia >=150-300/mcL; sputum eosinophils >=2-3%; IgE-mediated (allergic) vs. non-allergic eosinophilic; late-onset; PERIOSTIN elevated; (2) T2-LOW/NON-EOSINOPHILIC: neutrophilic; paucigranulocytic; obese; less biologic response; BIOMARKERS: BLOOD EOSINOPHILS: >=300/mcL (high; strong predictor of IL-5 pathway biologics response); 150-299/mcL (intermediate); <150/mcL (low T2); FENO (FRACTIONAL EXHALED NITRIC OXIDE): >=25 ppb (low): ICS response likely; >=50 ppb (high): type 2 inflammation; dupilumab, mepolizumab, benralizumab benefit; IgE: TOTAL IgE (omalizumab eligibility: 30-1300 IU/mL); SPECIFIC IgE (allergen sensitization); PERIOSTIN: surrogate for IL-13; TSLP (thymic stromal lymphopoietin): elevated in both T2H and T2L; tezepelumab target; MUCUS PLUGGING: CT bronchial plugs; severe difficult-to-treat phenotype; ADULT ONSET EOSINOPHILIC ASTHMA: late-onset; non-atopic; often OCS-dependent; ASPIRIN-EXACERBATED RESPIRATORY DISEASE (AERD): Samter triad: asthma + nasal polyps + aspirin sensitivity; COX-1 inhibition → LTC4 excess; aspirin desensitization | `text` |  |  |  |
| Severe Asthma — Phenotyping, Biomarkers, Biologic Selection | Severe Asthma Phenotyping and Biomarkers | `biologic_biomarkers` | Biologic Selection by Phenotype and Comorbidity | `select` |  |  |  |
| Severe Asthma — Phenotyping, Biomarkers, Biologic Selection | Bronchial Thermoplasty and OCS Minimization | `thermoplasty` | Bronchial Thermoplasty and OCS Steroid Tapering (BRONCHIAL THERMOPLASTY (BT): FDA 2010; PROCEDURE: bronchoscopy-guided radiofrequency ablation; reduces airway smooth muscle mass; 3 sessions (Q3 weeks): RLL, RUL+LUL, LLL; MECHANISM: reduces bronchoconstriction (not treating inflammation); AIM2 trial: BT reduces severe exacerbations 32%; reduces ER visits 84% at 5 years; SELECTION: FEV1 >=60%; on Step 4-5; failure of or ineligibility for biologic; ADVERSE EFFECTS: transient FEV1 decline (4-6 weeks); wheezing + hospitalizations acutely; CONTRAINDICATION: pacemaker; FEV1 <60%; active respiratory infection; OCS (ORAL CORTICOSTEROID) TAPERING: BIOLOGIC INTRODUCTION enables OCS tapering; MENSA/SIRIUS/VENTURE: 50-60% achieve OCS elimination; OCS SIDE EFFECTS MONITORED: adrenal insufficiency (HPA axis suppression); osteoporosis (DEXA scan); HbA1c/glucose; cataracts; blood pressure; growth in children; OCS TAPER STRATEGY: reduce prednisone 1-2.5 mg every 4-8 weeks (after biologic stabilization); CORTISOL STIMULATION TEST: before tapering to <5 mg if prolonged high-dose OCS; SMART THERAPY (Symbicort Maintenance and Reliever Therapy): budesonide/formoterol as both maintenance + rescue; reduces exacerbations + OCS use; GINA 2023: recommended in Step 3-4 before biologic consideration; reduces OCS reliance; STEP 5 ADDITION OPTIONS: tiotropium (SPIRIVA Respimat: 5 mcg QD); low-dose OCS; biologic add-on; AZITHROMYCIN: anti-inflammatory; reduces exacerbations in T2-low/neutrophilic; obesity-asthma; 250-500 mg 3x/week | `text` |  |  |  |
| Severe Asthma — Phenotyping, Biomarkers, Biologic Selection | Bronchial Thermoplasty and OCS Minimization | `severe_asthma_monitoring` | Severe Asthma Monitoring and Treatment Response Assessment | `select` |  |  |  |

### Severe Asthma Biologics — `pulmonology_severe_asthma_biologics_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Severe Asthma Biologics — Phenotyping, Agent Selection, and Monitoring | Severe Asthma Phenotyping and Biomarkers | `asthma_f1` | Severe Asthma Phenotyping: Type 2 High (Eosinophilic or Allergic) vs. Type 2 Low (Non-T2); BIOMARKERS: Blood Eosinophils (Eos 150-300+ Target for IL-5 Pathway; 300+ Stronger Response); FeNO Exhaled Nitric Oxide (25+ Type 2 Signal; 50+ Dupilumab or Tezepelumab); Total IgE (30-1500 IU/mL Omalizumab Eligible with Perennial Allergen); Serum Periostin; SEVERE ASTHMA DEFINITION: Step 5-6 High-Dose ICS/LABA Still Uncontrolled or Requires Daily OCS to Maintain Control; WORKUP: Spirometry; Bronchodilator Response; FeNO; CBC with Eos; Total IgE; Allergy Testing (RAST/Skin Prick); Sputum Eos; Assess Comorbidities: GERD; Rhinosinusitis; Obesity; OSA; Vocal Cord Dysfunction; ABPA (IgE >1000; Aspergillus Precipitins) | `text` |  |  |  |
| Severe Asthma Biologics — Phenotyping, Agent Selection, and Monitoring | Severe Asthma Phenotyping and Biomarkers | `asthma_f2` | Biologic Agent Selection: Omalizumab Anti-IgE (Allergic T2; IgE 30-1500; Weight-Dosed Q2-4W); Mepolizumab Anti-IL5 100 mg SQ Q4W (Eos 150+); Benralizumab Anti-IL5R 30 mg SQ Q4W x3 Then Q8W (Rapid Eos Depletion; Eos 300+); Dupilumab Anti-IL4/13 200-300 mg Q2W (T2 Any; Also Comorbid Atopic Derm/CRS/EoE); Tezepelumab Anti-TSLP 210 mg Q4W (ALL Phenotypes Including Non-T2) | `select` |  |  |  |
| Severe Asthma Biologics — Phenotyping, Agent Selection, and Monitoring | Biologic Monitoring and Response | `asthma_f3` | Biologic Monitoring: Assess Response at 3-6 Months (Exacerbation Rate; OCS Use; ACT Score; FEV1; FeNO; Blood Eos); Continue If Partial Response; Switch If No Response After 6 Months; OCS Taper Goal (Reduce 25% Q3 Months If Controlled); Side Effects: Omalizumab Anaphylaxis 0.1% (Observe 30 Min); Dupilumab Conjunctivitis/Eosinophilia; Benralizumab Injection Site; All Biologics Generally Safe in Pregnancy; Avoid Live Vaccines Within 3 Months IL-5 Agents | `text` |  |  |  |
| Severe Asthma Biologics — Phenotyping, Agent Selection, and Monitoring | Biologic Monitoring and Response | `asthma_f4` | Severe Asthma Step 5-6 Non-Biologic: High-Dose ICS (Fluticasone 500 mcg BID or Budesonide 800 mcg BID) Plus LABA (Formoterol/Salmeterol); Add LAMA Tiotropium (GINA Step 5 Add-On); Azithromycin 250 mg 3x/Week (Neutrophilic/Non-Eosinophilic Asthma; Antimicrobial and Anti-Inflammatory); Bronchial Thermoplasty (BT; Radiofrequency Ablation ASM; 3 Procedures; Reduces Exacerbations; FDA Approved; Non-Biologic Option); OCS Burst for Exacerbations; Maintenance OCS Last Resort (Fracture; DM; Adrenal Suppression Risk) | `text` |  |  |  |

### Sleep Apnea — `pulmonology_obstructive_sleep_apnea_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Obstructive Sleep Apnea: Diagnosis, Risk Stratification, and Treatment Selection | OSA Diagnosis, Severity Classification, and Sleep Study Interpretation | `osa_class` | AHI Apnea-Hypopnea Index: Mild 5-14 Events/Hour; Moderate 15-29; Severe Above 30; Definitions: Apnea 10s Cessation; Hypopnea 30% Airflow Reduction + 3-4% Desaturation or Arousal; PSG Polysomnography Gold Standard; HSAT Home Sleep Apnea Test; Berlin Questionnaire Stop-Bang EPWORTH; Obesity BMI Risk; Retrognathia Macroglossia Anatomic; SpO2 Nadir; Central Apnea CSA no Effort; Complex Mixed; Treatment-Emergent CSA CPAP Induced; CSB Cheyne-Stokes Breathing HF; RERA Respiratory Effort-Related Arousal; RDI Includes RERAs | `select` |  |  |  |
| Obstructive Sleep Apnea: Diagnosis, Risk Stratification, and Treatment Selection | OSA Diagnosis, Severity Classification, and Sleep Study Interpretation | `osa_treatment` | OSA Treatment: CPAP Fixed or APAP Auto-Titrating First-Line All Severity; Optimal Pressure via APAP Titration; CPAP Adherence Above 4H Per Night 70% Nights; BiPAP When CPAP Intolerant High Pressure; Oral Appliance Mandibular Advancement Device MAD Mild-Moderate Lower CPAP Adherence; Positional Therapy Lateral Position for Positional OSA Supine AHI 2x Non-Supine; UPPP Uvulopalatopharyngoplasty 40% Success Long-Term; Inspire Hypoglossal Nerve Stimulator STAR Trial NEJM 2014 AHI 68 Percent Reduction FDA 2014 BMI Below 32 Not Concentric Collapse; Weight Loss GLP-1 Semaglutide SURMOUNT-OSA 2024 AHI 18-25 Reduction; Tirzepatide; Supplemental Oxygen Adjunct CSA; Acetazolamide High-Altitude; Solriamfetol Armodafinil Residual Sleepiness -- OSA TREATMENT: PAP THERAPY [FIRST-LINE; ANY SEVERITY SYMPTOMATIC OR AHI ABOVE 15]: CPAP [CONTINUOUS POSITIVE AIRWAY PRESSURE; PNEUMATICALLY SPLINTS UPPER AIRWAY; SINGLE FIXED PRESSURE; 4-20 cmH2O; MOST WIDELY PRESCRIBED]; APAP [AUTO-TITRATING PAP; ADJUSTS PRESSURE BREATH-BY-BREATH; PREFERRED INITIAL TITRATION; NO IN-LAB STUDY NEEDED; NOT FOR CSA; NOT SUPPLEMENTAL O2 NEEDS]; BiPAP [BILEVEL; IPAP+EPAP; INDICATED: CPAP INTOLERANCE HIGH PRESSURE; CENTRAL HYPOVENTILATION; OHS OBESITY HYPOVENTILATION; COPD-OSA OVERLAP; PREFER WIDE PRESSURE DIFFERENTIAL]; CPAP ADHERENCE [CRITICAL; ABOVE 4H/NIGHT ON 70% NIGHTS = ADEQUATE; AVERAGE ADHERENCE ONLY 30-60%; MAJOR CLINICAL CHALLENGE]: INTERVENTIONS [MASK FIT; HEATED HUMIDIFICATION; RAMP FUNCTION; EXPIRATORY PRESSURE RELIEF [EPR/CFLEX]; BEHAVIORAL COUNSELING; TELEMEDICINE MONITORING; CHINSTRAP FOR MOUTH BREATHING; NASAL SURGERY IF OBSTRUCTION]; SIDE EFFECTS [CLAUSTROPHOBIA; MASK LEAK; NASAL DRYNESS; AEROPHAGIA; INTERFACE PRESSURE ULCERS]; ORAL APPLIANCE THERAPY [OAT; MANDIBULAR ADVANCEMENT DEVICE MAD]: INDICATIONS [MILD-MODERATE OSA; CPAP INTOLERANT; POSITIONAL; PATIENT PREFERENCE; TRAVEL]; EFFICACY [LESS EFFECTIVE THAN CPAP FOR AHI REDUCTION; BUT ADHERENCE OFTEN SUPERIOR; CARDIOVASCULAR OUTCOMES MAY BE EQUIVALENT PER ADHERENCE-ADJUSTED ANALYSES]; MECHANISM [ADVANCES MANDIBLE 50-75% MAXIMUM PROTRUSION; ENLARGES AIRWAY PHARYNGEAL]; DENTAL FITTING [CUSTOM TITRATEABLE; OVER-THE-COUNTER NOT RECOMMENDED]; SIDE EFFECTS [TEMPOROMANDIBULAR PAIN; TOOTH MOVEMENT; EXCESSIVE SALIVATION; OCCLUSION CHANGES LONG-TERM]; POSITIONAL THERAPY: POSITIONAL OSA [AHI SUPINE ABOVE 2x NON-SUPINE AHI; BACK SLEEPER; 30-70% OSA PATIENTS]; DEVICES [BUMPER BELT; ZZOMA; NIGHT BALANCE CHEST-WORN VIBROTACTILE; SOMNIBEL HEAD-WORN]; TENNIS BALL TECHNIQUE [HISTORICAL; POOR LONG-TERM]; UPPER AIRWAY SURGERY: UPPP [UVULOPALATOPHARYNGOPLASTY; SOFT PALATE TRIMMING+TONSILLECTOMY+UVULECTOMY; 40% LONG-TERM SUCCESS; RETROPHARYNGEAL SPACE+SOFT PALATE ISSUE; NOT TONGUE BASE]; INSPIRE [HYPOGLOSSAL NERVE STIMULATOR; UPPER AIRWAY STIMULATION UAS]: STAR TRIAL [NEJM 2014; MULTI-CENTER; AHI REDUCTION 68% AT 12M; MEDIAN AHI 29.3 vs 9.0; 66% RESPONDENTS [AHI BELOW 15 + 50% REDUCTION]; FDA 2014]; INDICATIONS [MODERATE-SEVERE OSA AHI 15-65; CPAP FAILURE; BMI BELOW 32 [FDA LABELING; OUTCOMES WORSE ABOVE]; NO CONCENTRIC PALATE COLLAPSE [ENDOSCOPY DISE DRUG-INDUCED SLEEP ENDOSCOPY]; ANATOMY APPROPRIATE]; MECHANISM [STIMULATE HYPOGLOSSAL NERVE INSPIRATION; PROTRUDE TONGUE+DILATE AIRWAY; IMPLANTED IPG + SENSING LEAD + STIMULATION LEAD]; POST-IMPLANT [ACTIVATE 1M POST-OP; TITRATION CLINIC SLEEP STUDY]; WEIGHT LOSS [GLP-1 RECEPTOR AGONISTS 2024]: SEMAGLUTIDE [SURMOUNT-OSA NEJM 2024; TIRZEPATIDE vs PLACEBO; OSA COHORT 1 NOT ON PAP; AHI REDUCED 18.3 EVENTS/H; COHORT 2 ON PAP; AHI REDUCED 25.3; WEIGHT LOSS 17.4%]; ADJUNCT TREATMENT: SUPPLEMENTAL O2 [CSA ADJUNCT; NOT PRIMARY OSA; REDUCES DESATURATION; DOES NOT TREAT AIRWAY OBSTRUCTION]; ACETAZOLAMIDE [HIGH-ALTITUDE PERIODIC BREATHING; CARBONIC ANHYDRASE; METABOLIC ACIDOSIS STIMULATES BREATHING]; BENZODIAZEPINE/OPIOID OPTIMIZATION [REDUCE DOSE IF POSSIBLE; SIGNIFICANT OSA EXACERBATORS]; RESIDUAL EXCESSIVE SLEEPINESS [DESPITE PAP]: MODAFINIL [PROVIGIL]; ARMODAFINIL [NUVIGIL]; SOLRIAMFETOL [SUNOSI; REUPTAKE INHIBITOR NE+DA]; TREAT ONLY AFTER ADEQUATE PAP ADHERENCE CONFIRMED; OHS [OBESITY HYPOVENTILATION SYNDROME: BMI ABOVE 30 + DAYTIME HYPERCAPNIA PaCO2 ABOVE 45 + NO OTHER CAUSE]: BiPAP PREFERRED OVER CPAP; HIGH IPAP/EPAP DIFFERENTIAL; BPAP-ST IF SPONTANEOUS BREATHING INADEQUATE | `text` |  |  |  |
| Obstructive Sleep Apnea: Diagnosis, Risk Stratification, and Treatment Selection | OSA Management Notes | `osa_mgmt_notes` | OSA Management Notes and Pulmonology Sleep Medicine/ENT/Oral Surgery Oral Appliance/Dental/Bariatrics/Cardiology/Neurology/Endocrinology/Pharmacy/Nursing/CPAP Equipment DME Coordination | `textarea` |  |  |  |

### Sleep Apnea OSA — `pulmonology_sleep_apnea_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Obstructive Sleep Apnea OSA — Diagnosis, Severity, and Treatment | Diagnosis and Polysomnography | `osa_f1` | Sleep Apnea Evaluation: EPIDEMIOLOGY (26 pct ADULTS 30-70Y; MALE PREDOMINANCE 2:1; 80 pct UNDIAGNOSED; MAJOR RISK FACTOR OBESITY; INCREASING PREVALENCE PARALLEL OBESITY EPIDEMIC; PATHOPHYSIOLOGY (UPPER AIRWAY COLLAPSE DURING SLEEP; LOSS OF MUSCLE TONE; ANATOMICAL PREDISPOSITION NARROW OROPHARYNX; OBESITY SOFT TISSUE DEPOSITION CROWDING PHARYNX; RETROGNATHIA MICROGNATHIA SKELETAL; HYPOTHYROIDISM ACROMEGALY ENDOCRINE; SLEEP STAGE FRAGMENTATION AROUSALS; INTERMITTENT HYPOXIA REOXYGENATION CYCLES; OXIDATIVE STRESS INFLAMMATION; SYMPATHETIC ACTIVATION; CARDIOVASCULAR METABOLIC CONSEQUENCES; CLINICAL FEATURES (EXCESSIVE DAYTIME SLEEPINESS EDS; LOUD SNORING APNEA WITNESSED BY BED PARTNER; NOCTURIA; MORNING HEADACHE; COGNITIVE IMPAIRMENT MEMORY; IMPAIRED CONCENTRATION; MOOD DISTURBANCE DEPRESSION; ERECTILE DYSFUNCTION; CARDIOVASCULAR COMPLICATIONS: HYPERTENSION ATRIAL FIBRILLATION; HEART FAILURE STROKE PULMONARY HYPERTENSION; MORTALITY CARDIOVASCULAR UNTREATED OSA; EPWORTH SLEEPINESS SCALE ESS: 0-24 OVER 10 PATHOLOGICAL; STOP-BANG QUESTIONNAIRE (SNORING TIREDNESS OBSERVED APNEA BLOOD PRESSURE OVER 40Y BMI OVER 35 MALE NECK OVER 40 cm; OVER 3 HIGH RISK; POLYSOMNOGRAPHY PSG GOLD STANDARD DIAGNOSIS (IN-LAB OVERNIGHT MONITORING; EEG EOG EMG EKG SpO2 AIRFLOW EFFORT; AHI APNEA HYPOPNEA INDEX (EVENTS PER HOUR: UNDER 5 NORMAL; 5-14.9 MILD; 15-29.9 MODERATE; OVER 30 SEVERE; APNEA CESSATION AIRFLOW OVER 10 SECONDS; HYPOPNEA 30 pct AIRFLOW REDUCTION WITH SpO2 DROP OR AROUSAL; RDI RESPIRATORY DISTURBANCE INDEX INCLUDES RERAS; HOME SLEEP TESTING HST LEVEL III: 4-CHANNEL PORTABLE; APPROPRIATE UNCOMPLICATED MODERATE-HIGH PRETEST PROBABILITY) | `text` |  |  |  |
| Obstructive Sleep Apnea OSA — Diagnosis, Severity, and Treatment | Diagnosis and Polysomnography | `osa_f2` | CPAP Therapy and Surgical Options | `select` |  |  |  |

### Sleep Apnea OSA — `pulmonology_osa_cf`

Screen: 1 page(s) · 3 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Obstructive Sleep Apnea: Diagnosis, CPAP Therapy, and Alternative Treatments | OSA Diagnosis: AHI Classification, STOP-BANG Screening, and Polysomnography | `osa_class` | OSA Diagnosis and Severity: STOP-BANG Screening Score: Snoring Loud; Tired Daytime; Observed Apnea; Pressure High Blood Pressure; BMI Above 35; Age Above 50; Neck Above 40cm Men 37cm Women; Gender Male; Score 5-8 High Risk; HSAT Home Sleep Apnea Testing: Unattended Level 3 or 4; PSG In-Lab Preferable Complex; AHI Classification: Apnea-Hypopnea Index Events Per Hour: Normal Below 5; Mild 5-14; Moderate 15-29; Severe Above 30; Oxygen Desaturation Index ODI CT90 Time Below 90% SpO2; Hypopnea Definition: Chicago 2012 30% Airflow Reduction 10 Seconds Plus 3% Desaturation or Arousal; AASM 2017 Updated 4% Alternative; Arousal Spontaneous Fragmented Sleep Architecture; RERA Respiratory Effort Related Arousal; RDI Respiratory Disturbance Index Includes RERA; Clinical Features: Snoring Witnessed Apnea; Excessive Daytime Sleepiness EDS ESS Above 10 Epworth; Morning Headache; Nocturia; Cognitive Impairment Memory; Depression Anxiety; Sexual Dysfunction; Risk Factors: Obesity BMI Above 30; Retrognathia Small Mandible; Large Neck; Macroglossia Tonsillar Hypertrophy; Nasal Obstruction Septal Deviation Polyps; Alcohol Sedatives Opioids; Hypothyroidism; Acromegaly; Central Sleep Apnea CSA: Hunter-Cheyne-Stokes HF; Opioid-Induced; High-Altitude; Idiopathic; Adaptive Servo-Ventilation ASV; OHS Obesity Hypoventilation Syndrome: BMI Above 30 Plus Awake Hypercapnia PaCO2 Above 45 Without Other Cause | `select` |  |  |  |
| Obstructive Sleep Apnea: Diagnosis, CPAP Therapy, and Alternative Treatments | OSA Diagnosis: AHI Classification, STOP-BANG Screening, and Polysomnography | `osa_workup` | OSA Diagnostic Workup and Upper Airway Structural Assessment | `text` |  |  |  |
| Obstructive Sleep Apnea: Diagnosis, CPAP Therapy, and Alternative Treatments | OSA Treatment: CPAP Adherence, Oral Appliance, Positional, and Surgical Options | `osa_treatment` | OSA Treatment: CPAP Continuous Positive Airway Pressure: Gold Standard All Moderate-Severe OSA; Moderate AHI 15-29 With Comorbid HTN CVD EDS; Pressure Titration: Manual In-Lab; Auto-CPAP APAP At Home Adequate PS; Bilevel BiPAP: OHS; Complex CSA Emergent; Fixed Pressure Not Tolerated; AVAPS Average Volume Assured Pressure Support OHS; Heated Humidifier Improve Adherence Reduce Dryness; Mask Types: Nasal Pillow Nasal Mask Full Face; Adherence: Use Above 4 Hours Above 70% Nights Standard; Download Data Compliance Review 30 90 Day; Residual AHI Below 5 Target; Leak Rate Below 24 L/min; Resolution Symptoms ESS; CPAP Adherence Counseling Motivational Telephone Support; CPAP Benefits CV HTN AF Risk Reduction; Oral Appliance MAD Mandibular Advancement Device: Moderate Mild-Moderate Prefer Over CPAP or CPAP Intolerant; Custom Made Dental Titrated; AHI Reduce 50% Less Effective Than CPAP Severe; Dental Assessment Required; Side Effects: Tooth Soreness Bite Change TMJ; Follow-Up HSAT After Titration; Positional Therapy: Supine-Dependent OSA 50% Cases; Supine AHI Above 2x Lateral AHI; Tennis Ball Shirt Vibration Device Night Shift; Reduce AHI Mild Moderate Positional; Surgical Options: Uvulopalatopharyngoplasty UPPP Palatine Soft Palate Tonsils; Success Rate 50% Mild; MMA Maxillomandibular Advancement Most Effective Surgery 80-85%; Hypoglossal Nerve Stimulation Inspire: AHI 15-65; No Concentric Palatal Collapse VOTE; No Morbid Obesity BMI Below 32; FDA Approved; DCCV-controlled Response 79%; Nasal Surgery Septoplasty Turbinectomy; Bariatric Surgery Weight Loss Reduces AHI 50%; Pharmacotherapy: Daridorexant Emerging Daytime Sleepiness Adjunct; Solriamfetol Sunosi Modafinil Residual EDS Post-CPAP | `select` |  |  |  |
| Obstructive Sleep Apnea: Diagnosis, CPAP Therapy, and Alternative Treatments | OSA Treatment: CPAP Adherence, Oral Appliance, Positional, and Surgical Options | `osa_notes_detail` | OSA Management Plan and Notes: AHI Classification Mild Moderate Severe, ODI T90, ESS Score, STOP-BANG Score, CPAP Type Pressure Settings, Mask Type, Compliance Data Hours Per Night Residual AHI, Bilevel OHS Need, Positional Supine Dependent, MAD Candidate and Status, HNS Inspire Candidacy, Surgical Option Considered, Weight Loss Plan, Comorbid HTN AF Stroke DM, Coordination Notes | `textarea` |  |  |  |
| Obstructive Sleep Apnea: Diagnosis, CPAP Therapy, and Alternative Treatments | OSA Management Notes | `osa_mgmt_notes` | OSA Management Notes and Sleep Medicine Specialist/Pulmonology OHS/ENT Surgical Upper Airway Tonsillar/Oral Maxillofacial MAD MMA/Bariatric Surgery Weight Loss/Cardiology AF HTN Nocturnal/Neurology Stroke CSA/Psychiatry Depression Anxiety/Respiratory Therapy CPAP Training/Dental Sleep Medicine Oral Appliance/DME Equipment Supplier/Coordination Notes | `textarea` |  |  |  |

### Sleep Disorders — `pulmonology_sleep_disorders_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Sleep Disorders — OSA and Insomnia | Diagnosis and Treatment | `sleep_f1` | Sleep Disorders: OSA: PREVALENCE 30 pct Adults (Mostly Undiagnosed); SYMPTOMS: Snoring; Witnessed Apneas; Gasping; Non-Restorative Sleep; Excessive Daytime Sleepiness; Morning Headache; Nocturia; Cognitive Impairment; RISK: Obesity (BMI Over 30); Male; Age Over 50; Neck Over 40 cm; Retrognathia; Craniofacial Abnormality; SCREENING: STOP-BANG (4+= High Risk: Snoring; Tired; Observed Apnea; BP; BMI Over 35; Age Over 50; Neck Over 40; Male); Epworth Sleepiness Scale Over 10; DIAGNOSIS: POLYSOMNOGRAPHY (Gold Standard; In-Lab; AHI Apnea-Hypopnea Index; 5-14 Mild; 15-29 Moderate; Over 30 Severe); HOME SLEEP APNEA TEST HSAT (Portable; 3-7 Channel; Not Complex Sleep Disorder); CONSEQUENCES: HTN; AF; Stroke; HF; DM2; MVA; INSOMNIA DISORDER: Difficulty Initiating or Maintaining Sleep Over 3 Months; DSM-5; RISK: Depression; Anxiety; Chronic Pain; Menopause; Shift Work; Aging; SLEEP HYGIENE COUNSELING ALL | `text` |  |  |  |
| Sleep Disorders — OSA and Insomnia | Diagnosis and Treatment | `sleep_f2` | OSA and Insomnia Treatment | `select` |  |  |  |

### Sleep Study — `sleep_study_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Sleep Study Results | Study Details | `study_type` | Study Type | `select` |  |  |  |
| Sleep Study Results | Study Details | `study_date` | Study Date | `date` |  |  |  |
| Sleep Study Results | OSA Severity Metrics | `ahi` | AHI (events/hr) | `number` |  |  |  |
| Sleep Study Results | OSA Severity Metrics | `ahi_osa_severity` | OSA Severity | `select` |  |  |  |
| Sleep Study Results | OSA Severity Metrics | `rdi` | RDI (events/hr) | `number` |  |  |  |
| Sleep Study Results | OSA Severity Metrics | `nadir_spo2` | Nadir SpO2 (%) | `number` |  |  |  |
| Sleep Study Results | OSA Severity Metrics | `time_below_90` | % Time SpO2 <90% | `number` |  |  |  |
| Sleep Study Results | OSA Severity Metrics | `sleep_efficiency` | Sleep Efficiency (%) | `number` |  |  |  |
| Sleep Study Results | Treatment Plan | `treatment` | Treatment Recommended | `select` |  |  |  |
| Sleep Study Results | Treatment Plan | `optimal_cpap_pressure` | Optimal CPAP Pressure (cmH2O) | `number` |  |  |  |
| Sleep Study Results | Treatment Plan | `epworth_score` | Epworth Sleepiness Scale (pre-treatment) | `number` |  |  |  |
| Sleep Study Results | Treatment Plan | `notes` | Assessment and Plan | `textarea` |  |  |  |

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
