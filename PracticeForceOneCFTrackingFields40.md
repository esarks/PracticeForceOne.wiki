# CF Tracking — Field-Level Detail (part 40 of 40)

Companion to [PracticeForceOneCFTracking](PracticeForceOneCFTracking). Domains in this part: **Gastroenterology / Allergy**, **Gastroenterology / GI Oncology**, **General**, **General Surgery**, **Home**, **Integrative Medicine**, **Neonatology / Developmental Pediatrics**, **Nuclear Medicine**, **OB-GYN**, **OB-GYN / Endocrinology**, **OB/GYN / Internal Medicine**, **OB/GYN / Oncology**, **OB/GYN / Reproductive Medicine**, **OB/Psychiatry**, **Obstetric**, **Otolaryngology**, **Outreach**, **PM&R**, **Patient Engagement**, **Pediatric Emergency**, **Pediatric Pulmonology**, **Pediatric Surgery**, **Pediatrics / Endocrinology**, **Pediatrics / Gastroenterology**, **Pediatrics / Neonatology**, **Perioperative Medicine**, **Physical Medicine**, **Physical Medicine and Rehab**, **Physical Medicine and Rehabilitation**, **Podiatry**, **Population Health**, **Preventive Care**, **Pulmonology / Thoracic Oncology**, **RCM / Authorization**, **Rheumatology / Internal Medicine**, **Security**, **Urology / Endocrinology**, **Urology / Gynecology**, **Urology / Men's Health**, **Urology / Oncology**, **Urology/Oncology**, **Utilization Management**, **Wound Care / Surgery**, **Wound Management**.

Every field of every published CF definition in these domains, exactly as the runtime renders it (read live from `/api/form-configurations`). `bind` is the write target when the definition overrides the field id.

## Gastroenterology / Allergy

### Eosinophilic Esophagitis (EoE) — `eosinophilic_esophagitis_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Eosinophilic Esophagitis Management Visit | Patient & Diagnosis | `patientId` | Patient | `typeahead` | Y |  |  |
| Eosinophilic Esophagitis Management Visit | Patient & Diagnosis | `visitDate` | Visit Date | `date` | Y |  |  |
| Eosinophilic Esophagitis Management Visit | Patient & Diagnosis | `provider` | Gastroenterologist / Allergist | `typeahead` | Y |  |  |
| Eosinophilic Esophagitis Management Visit | Patient & Diagnosis | `diagnosisDate` | EoE Diagnosis Date (Confirmed by Biopsy) | `date` |  |  |  |
| Eosinophilic Esophagitis Management Visit | Patient & Diagnosis | `atopy` | Atopic Background | `textarea` |  |  |  |
| Eosinophilic Esophagitis Management Visit | Symptom & Endoscopic Assessment | `dysphagiaScore` | Dysphagia Frequency (Dysphagia Symptom Score) | `select` | Y |  |  |
| Eosinophilic Esophagitis Management Visit | Symptom & Endoscopic Assessment | `eoeSymptoms` | Symptom Assessment | `textarea` | Y |  |  |
| Eosinophilic Esophagitis Management Visit | Symptom & Endoscopic Assessment | `endoscopicFindings` | Endoscopic / Histologic Findings | `textarea` | Y |  |  |
| Eosinophilic Esophagitis Management Visit | Treatment Plan | `plan` | Assessment & Treatment Plan | `textarea` | Y |  |  |

## Gastroenterology / GI Oncology

### Pancreatic Cancer — `gastroenterology_pancreatic_cancer_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pancreatic Cancer — Staging and Resectability Assessment | Staging and Resectability | `resectability` | Resectability Status (NCCN 2024) | `select` |  |  |  |
| Pancreatic Cancer — Staging and Resectability Assessment | Staging and Resectability | `biomarkers` | Tumor Biomarkers and Genetics (CA19-9 at baseline and post-treatment for response monitoring; CEA less specific; germline testing all pancreatic cancer (BRCA1/2, PALB2, ATM, MLH1/MSH2 Lynch — 15-17% of PDAC have germline mutation); somatic panel: KRAS (90%), SMAD4, TP53, CDKN2A; KRAS G12C/D targeted therapy trials; NGS for actionable alterations; NTRK fusion; RET fusion) | `text` |  |  |  |
| Pancreatic Cancer — Staging and Resectability Assessment | Whipple Procedure (if resectable) | `whipple_prep` | Pre-Whipple Assessment (CT angiography for vascular anatomy; biliary decompression — biliary stenting only if jaundice symptom-limiting or neoadjuvant planned; ERCP metal stent preferred over plastic (fewer infections) if chemotherapy planned; nutritional optimization; diabetes management; ERAS protocol; high-volume center (>20 Whipple/year) reduces mortality to <3%; robotic or laparoscopic Whipple at selected centers) | `text` |  |  |  |
| Pancreatic Cancer — Staging and Resectability Assessment | Whipple Procedure (if resectable) | `complications` | Post-Whipple Complication Management | `select` |  |  |  |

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

## Neonatology / Developmental Pediatrics

### NICU Graduate Follow-Up — `neonatal_icu_followup_cf`

Screen: 1 page(s) · 3 section(s) · 11 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| NICU Graduate Developmental Follow-Up Visit | Patient & NICU History | `patientId` | Patient (Infant) | `typeahead` | Y |  |  |
| NICU Graduate Developmental Follow-Up Visit | Patient & NICU History | `visitDate` | Visit Date | `date` | Y |  |  |
| NICU Graduate Developmental Follow-Up Visit | Patient & NICU History | `provider` | Developmental Pediatrician / Neonatology Follow-Up | `typeahead` | Y |  |  |
| NICU Graduate Developmental Follow-Up Visit | Patient & NICU History | `chronologicalAge` | Chronological Age | `text` |  |  |  |
| NICU Graduate Developmental Follow-Up Visit | Patient & NICU History | `correctedAge` | Corrected Age (for premature infants) | `text` |  |  |  |
| NICU Graduate Developmental Follow-Up Visit | Patient & NICU History | `gestationalAge` | Gestational Age at Birth | `text` |  |  |  |
| NICU Graduate Developmental Follow-Up Visit | Patient & NICU History | `birthWeight` | Birth Weight (grams) | `text` |  |  |  |
| NICU Graduate Developmental Follow-Up Visit | NICU Complications & Current Status | `nicuComplications` | NICU Complications (for risk stratification) | `textarea` | Y |  |  |
| NICU Graduate Developmental Follow-Up Visit | NICU Complications & Current Status | `currentStatus` | Current Health Status | `textarea` | Y |  |  |
| NICU Graduate Developmental Follow-Up Visit | Developmental Assessment & Plan | `developmental` | Developmental Milestone Assessment (Corrected Age) | `textarea` | Y |  |  |
| NICU Graduate Developmental Follow-Up Visit | Developmental Assessment & Plan | `plan` | Assessment & Plan | `textarea` | Y |  |  |

## Nuclear Medicine

### Cardiac MPI / Nuclear Stress — `nuclear_medicine_cardiac_imaging_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Cardiac Nuclear Imaging — MPI, PET, and Viability | MPI SPECT and Stress Protocol | `stress_protocol` | Exercise vs. Pharmacologic Stress Protocol | `select` |  |  |  |
| Cardiac Nuclear Imaging — MPI, PET, and Viability | MPI SPECT and Stress Protocol | `interpretation` | MPI Interpretation and Report (ECTENSION: low-risk: normal MPI + normal LVEF; MODERATE: perfusion defect 1 territory (<10% LV area); HIGH RISK: 2+ territory perfusion defects or large (>10% LV area); summed stress score (SSS): 0-3 normal; 4-8 mildly abnormal; >=9 moderately-severely abnormal; LVEF post-stress (gated SPECT/PET): normal >55%; reduced = cardiomyopathy or extensive ischemia; TRANSIENT ISCHEMIC DILATION (TID): LV appears larger on stress than rest = severe ischemia (diffuse subendocardial ischemia); lung uptake (Tl-201): elevated = elevated PCWP; HIBERNATING MYOCARDIUM: perfusion defect at rest that persists; glucose metabolism (FDG PET): viable (mismatched) vs. scar (matched)) | `text` |  |  |  |
| Cardiac Nuclear Imaging — MPI, PET, and Viability | Cardiac PET and Viability Assessment | `cardiac_pet` | Cardiac PET Imaging | `select` |  |  |  |

## OB-GYN

### Contraception — `obstetrics_contraception_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Contraception — Options and Counseling | Contraception Methods and Efficacy | `contra_f1` | Contraception Overview: PEARL INDEX: Pregnancies Per 100 Women-Years Typical Use; EFFECTIVENESS TIERS: TIER 1 LARC (Most Effective Over 99 pct; User-Independent): IUDs + Implant; TIER 2 INJECTABLE/PATCH/RING (91-99 pct Typical; 99 pct Perfect Use): DMPA Patch NuvaRing Pills; TIER 3 BARRIER (Typical 82-88 pct Condom 85 pct): Condom Diaphragm Sponge; TIER 4 Behavioral (Typical 76-88 pct); INTRAUTERINE DEVICES (IUD): HORMONAL (Mirena 52 mcg LNG 5-8Y; Kyleena 19.5 mcg 5Y; Liletta 7Y; Skyla 13.5 mcg 3Y; Amenorrhea 20-25 pct; Decreased Dysmenorrhea; Treats AUB/HMB); COPPER PARAGARD (Non-Hormonal 10Y; Emergency Contraception if Within 5D; Heavier Cramping); NEXPLANON IMPLANT (68 mg Etonogestrel; Subderm Upper Arm; 3Y; Most Effective 99.9 pct; Irregular Bleeding Most Common; No Estrogen); COMBINED ORAL CONTRACEPTIVE (COC): VTE RISK (3-4x; Drospirenone Desogestrel Higher; Estrogen Dose Dependent; ABSOLUTE CI: Personal VTE History Migraine with Aura Stroke; Smoker Over 35 Heavy); PROGESTIN-ONLY PILL (POP Minipill; Norethindrone; Desogestrel Slynd 24-4 Pack; Safe Breastfeeding; Safe VTE History Migraine with Aura; Must Take Same Time QD 3H Window; Irregular Spotting) | `text` |  |  |  |
| Contraception — Options and Counseling | Contraception Methods and Efficacy | `contra_f2` | Hormonal Methods and Emergency Contraception | `select` |  |  |  |

## OB-GYN / Endocrinology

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

## Pediatrics / Endocrinology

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

## Pediatrics / Gastroenterology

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

## Pediatrics / Neonatology

### Newborn Jaundice / Hyperbilirubinemia — `newborn_hyperbilirubinemia_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Newborn Hyperbilirubinemia Management | Neonate & Risk Assessment | `patientId` | Patient (Neonate) | `typeahead` | Y |  |  |
| Newborn Hyperbilirubinemia Management | Neonate & Risk Assessment | `visitDate` | Visit Date | `date` | Y |  |  |
| Newborn Hyperbilirubinemia Management | Neonate & Risk Assessment | `provider` | Pediatrician / Neonatologist | `typeahead` | Y |  |  |
| Newborn Hyperbilirubinemia Management | Neonate & Risk Assessment | `gestationalAge` | Gestational Age (weeks) | `number` | Y |  |  |
| Newborn Hyperbilirubinemia Management | Neonate & Risk Assessment | `ageHours` | Infant Age at Assessment (hours of life) | `number` | Y |  |  |
| Newborn Hyperbilirubinemia Management | Neonate & Risk Assessment | `birthWeight` | Birth Weight (grams) | `number` | Y |  |  |
| Newborn Hyperbilirubinemia Management | Neonate & Risk Assessment | `feedingType` | Feeding Method | `select` | Y |  |  |
| Newborn Hyperbilirubinemia Management | Bilirubin Assessment | `tsb` | Total Serum Bilirubin (TSB, mg/dL) | `number` | Y |  |  |
| Newborn Hyperbilirubinemia Management | Bilirubin Assessment | `directBili` | Direct (Conjugated) Bilirubin (mg/dL) | `number` |  |  |  |
| Newborn Hyperbilirubinemia Management | Bilirubin Assessment | `tcbReading` | TcB (Transcutaneous Bilirubin) if checked (mg/dL) | `number` |  |  |  |
| Newborn Hyperbilirubinemia Management | Bilirubin Assessment | `bhzoneAssessment` | Bilirubin Risk Zone (Bhutani Nomogram) | `textarea` | Y |  |  |
| Newborn Hyperbilirubinemia Management | Treatment Plan | `phototherapyPlan` | Phototherapy Management | `textarea` | Y |  |  |
| Newborn Hyperbilirubinemia Management | Treatment Plan | `plan` | Assessment & Follow-Up Plan | `textarea` | Y |  |  |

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

## Physical Medicine

### Stroke Rehab — `pmr_stroke_rehabilitation_cf`

Screen: 1 page(s) · 4 section(s) · 28 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Stroke Rehabilitation Assessment | Stroke Overview | `sr_stroke_date` | Stroke Date | `date` |  |  |  |
| Stroke Rehabilitation Assessment | Stroke Overview | `sr_stroke_type` | Stroke Type | `select` |  |  |  |
| Stroke Rehabilitation Assessment | Stroke Overview | `sr_territory` | Vascular Territory Affected | `select` |  |  |  |
| Stroke Rehabilitation Assessment | Stroke Overview | `sr_nihss_acute` | Initial NIHSS Score (stroke severity at admission) | `number` |  |  |  |
| Stroke Rehabilitation Assessment | Stroke Overview | `sr_mrs_premorbid` | Pre-Stroke mRS (Modified Rankin Scale) | `select` |  |  |  |
| Stroke Rehabilitation Assessment | Stroke Overview | `sr_rehab_setting` | Current Rehabilitation Setting | `select` |  |  |  |
| Stroke Rehabilitation Assessment | Functional Status | `sr_fim_score` | FIM Total Score (18-126, higher = more independent) | `number` |  |  |  |
| Stroke Rehabilitation Assessment | Functional Status | `sr_fim_motor` | FIM Motor Subscore (13-91) | `number` |  |  |  |
| Stroke Rehabilitation Assessment | Functional Status | `sr_fim_cognitive` | FIM Cognitive Subscore (5-35) | `number` |  |  |  |
| Stroke Rehabilitation Assessment | Functional Status | `sr_mrs_current` | Current mRS (Modified Rankin Scale) | `select` |  |  |  |
| Stroke Rehabilitation Assessment | Functional Status | `sr_ambulation` | Ambulation Status | `select` |  |  |  |
| Stroke Rehabilitation Assessment | Functional Status | `sr_assistive_device` | Assistive Device | `select` |  |  |  |
| Stroke Rehabilitation Assessment | Neurological Deficits | `sr_motor` | Motor Deficit | `select` |  |  |  |
| Stroke Rehabilitation Assessment | Neurological Deficits | `sr_spasticity` | Spasticity (Modified Ashworth Scale) | `select` |  |  |  |
| Stroke Rehabilitation Assessment | Neurological Deficits | `sr_aphasia` | Aphasia Type | `select` |  |  |  |
| Stroke Rehabilitation Assessment | Neurological Deficits | `sr_dysphagia` | Dysphagia | `select` |  |  |  |
| Stroke Rehabilitation Assessment | Neurological Deficits | `sr_neglect` | Hemispatial Neglect | `select` |  |  |  |
| Stroke Rehabilitation Assessment | Neurological Deficits | `sr_cognition_deficits` | Cognitive Deficits (attention, memory, executive function, processing speed) | `textarea` |  |  |  |
| Stroke Rehabilitation Assessment | Neurological Deficits | `sr_post_stroke_depression` | Post-Stroke Depression | `select` |  |  |  |
| Stroke Rehabilitation Assessment | Neurological Deficits | `sr_shoulder_pain` | Hemiplegic Shoulder Pain | `select` |  |  |  |
| Stroke Rehabilitation Assessment | Rehabilitation Interventions | `sr_botulinum` | Botulinum Toxin for Spasticity | `select` |  |  |  |
| Stroke Rehabilitation Assessment | Rehabilitation Interventions | `sr_oral_antispasticity` | Oral Antispasticity Agent | `select` |  |  |  |
| Stroke Rehabilitation Assessment | Rehabilitation Interventions | `sr_it_baclofen` | Intrathecal Baclofen Pump | `select` |  |  |  |
| Stroke Rehabilitation Assessment | Rehabilitation Interventions | `sr_constraint_induced` | Constraint-Induced Movement Therapy (CIMT) | `select` |  |  |  |
| Stroke Rehabilitation Assessment | Rehabilitation Interventions | `sr_rehab_goals` | Rehabilitation Goals (ambulation distance, transfers, ADL independence, return home) | `textarea` |  |  |  |
| Stroke Rehabilitation Assessment | Rehabilitation Interventions | `sr_secondary_prevention` | Secondary Stroke Prevention (antiplatelets or anticoagulation, BP control, statin, risk factor management) | `textarea` |  |  |  |
| Stroke Rehabilitation Assessment | Rehabilitation Interventions | `sr_discharge_plan` | Anticipated Discharge Destination | `select` |  |  |  |
| Stroke Rehabilitation Assessment | Rehabilitation Interventions | `sr_notes` | Additional Notes | `textarea` |  |  |  |

## Physical Medicine and Rehab

### Spinal Cord Injury — `pmr_spinal_cord_injury_cf`

Screen: 1 page(s) · 2 section(s) · 11 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Spinal Cord Injury: Comprehensive Management | SCI Level and Classification | `sci_level` | Neurological Level of Injury (NLI) | `select` |  |  |  |
| Spinal Cord Injury: Comprehensive Management | SCI Level and Classification | `sci_asia` | ASIA Impairment Scale (AIS) | `select` |  |  |  |
| Spinal Cord Injury: Comprehensive Management | SCI Level and Classification | `sci_time_since` | Time Since Injury | `select` |  |  |  |
| Spinal Cord Injury: Comprehensive Management | Secondary Conditions and Management | `sci_autonomic_dysreflexia` | Autonomic Dysreflexia (AD) — Medical Emergency in T6 and Above | `select` |  |  |  |
| Spinal Cord Injury: Comprehensive Management | Secondary Conditions and Management | `sci_spasticity` | Spasticity Management | `select` |  |  |  |
| Spinal Cord Injury: Comprehensive Management | Secondary Conditions and Management | `sci_bladder` | Neurogenic Bladder Management | `select` |  |  |  |
| Spinal Cord Injury: Comprehensive Management | Secondary Conditions and Management | `sci_bowel` | Neurogenic Bowel Program | `select` |  |  |  |
| Spinal Cord Injury: Comprehensive Management | Secondary Conditions and Management | `sci_pain` | Neuropathic Pain Management | `select` |  |  |  |
| Spinal Cord Injury: Comprehensive Management | Secondary Conditions and Management | `sci_pressure_injuries` | Pressure Injury Prevention and Management | `select` |  |  |  |
| Spinal Cord Injury: Comprehensive Management | Secondary Conditions and Management | `sci_vte` | DVT and PE Prophylaxis | `select` |  |  |  |
| Spinal Cord Injury: Comprehensive Management | Secondary Conditions and Management | `sci_notes` | SCI Comprehensive Management Notes and Rehabilitation Team Plan | `textarea` |  |  |  |

## Physical Medicine and Rehabilitation

### Post-Stroke Rehabilitation — `physical_medicine_rehabilitation_stroke_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Post-Stroke Rehab — IRF Criteria, CIMT, Aphasia, and Reintegration | Inpatient Rehabilitation Criteria and Team | `irf_criteria` | Inpatient Rehab Facility (IRF) Criteria (MEDICARE IRF COVERAGE CRITERIA: patient must REQUIRE and BENEFIT FROM at least 2 of the following therapies: PT, OT, speech/language pathology; patient must TOLERATE 3h/day of therapy (can be divided); patient must BENEFIT FROM multidisciplinary coordinated inpatient care; patient must HAVE REASONABLE EXPECTATION of functional improvement; PHYSICIAN: rehabilitation physician oversight 3h/week; STROKE TIMING: IRF generally within 2-4 weeks post-stroke for best outcomes; acute stroke: tPA → acute hospital → ASAP rehab initiation (early mobilization); FIM SCORE (Functional Independence Measure): 18 items; 7 levels (1=total assist to 7=complete independence); MOTOR SUBSCORES: eating, grooming, bathing, U/E dressing, L/E dressing, toileting, bladder, bowel, transfers (tub, toilet, chair/wheelchair, locomotion, stairs); COGNITIVE SUBSCORES: comprehension, expression, social interaction, problem solving, memory; ADMISSION FIM: stroke patients: typically 50-100 range; DISCHARGE FIM: goal >=80-90 (moderate-substantial assistance reduction); FIM EFFICIENCY: FIM gain/LOS; STROKE SEVERITY: NIHSS 5-15: good IRF candidates; NIHSS <5: may benefit from SNF or home PT; NIHSS >20: may need time in acute hospital + step-down SNF before IRF; BARTHEL INDEX: alternative functional assessment; 100 = independent) | `text` |  |  |  |
| Post-Stroke Rehab — IRF Criteria, CIMT, Aphasia, and Reintegration | Inpatient Rehabilitation Criteria and Team | `rehab_team` | Multidisciplinary Rehabilitation Team Roles | `select` |  |  |  |
| Post-Stroke Rehab — IRF Criteria, CIMT, Aphasia, and Reintegration | Evidence-Based Therapy and Community Reintegration | `cimt_aphasia` | CIMT and Aphasia Therapy (CONSTRAINT-INDUCED MOVEMENT THERAPY (CIMT): THEORY: overcomes learned non-use of paretic limb; TECHNIQUE: constrains unaffected upper extremity (glove or mitt) while intensively training paretic limb; DOSE: 6h/day massed practice x14 days; MODIFIED CIMT (mCIMT): 2h/day x 2-3 weeks + restraint; HOME-BASED: feasible; EVIDENCE: EXCITE trial (Wolf 2006): CIMT superior to usual care for UE function at 3-12 months; most effective when: >20 degrees active wrist extension + 10 degrees finger extension; TIMING: 3-9 months post-stroke (optimal window); TRANSCRANIAL MAGNETIC STIMULATION (TMS): CORTICAL EXCITABILITY modulation; inhibitory rTMS to unaffected hemisphere reduces interhemispheric inhibition; COMBINED WITH CIMT: emerging evidence; MIRROR THERAPY: motor imagery + visual feedback; improves arm function; VIRTUAL REALITY: gaming systems for UE rehabilitation; engaging; evidence growing; APHASIA THERAPY: SEMANTIC FEATURE ANALYSIS (SFA); CONSTRAINT-INDUCED APHASIA THERAPY (CIAT): massed practice with social interaction; MELODIC INTONATION THERAPY (MIT): for Broca aphasia with intact right hemisphere; uses singing/rhythm; SUPPORTED COMMUNICATION: partner training; communication books; AAC devices; TELEHEALTH: remote SLP growing evidence; GLOBAL APHASIA: most severe (both comprehension + expression); AAC most important; recovery possible for years post-stroke) | `text` |  |  |  |
| Post-Stroke Rehab — IRF Criteria, CIMT, Aphasia, and Reintegration | Evidence-Based Therapy and Community Reintegration | `community` | Community Reintegration and Return to Driving | `select` |  |  |  |

## Podiatry

### Diabetic Foot / Charcot — `podiatry_diabetic_foot_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Diabetic Foot Ulcer and Charcot Neuroarthropathy | Diabetic Foot Ulcer Classification | `wagner_grade` | Wagner Classification | `select` |  |  |  |
| Diabetic Foot Ulcer and Charcot Neuroarthropathy | Diabetic Foot Ulcer Classification | `infection_severity` | Infection Severity (IDSA) | `select` |  |  |  |
| Diabetic Foot Ulcer and Charcot Neuroarthropathy | Charcot Neuroarthropathy | `charcot_stage` | Eichenholtz Stage | `select` |  |  |  |

## Population Health

### Pop Health Outreach — `population_health_outreach_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Population Health Outreach | Outreach Event | `outreach_type` | Outreach Type | `select` |  |  |  |
| Population Health Outreach | Outreach Event | `contact_method` | Contact Method | `select` |  |  |  |
| Population Health Outreach | Outreach Event | `patient_receptive` | Patient Response | `select` |  |  |  |
| Population Health Outreach | Care Gaps Addressed | `screening_gap` | Screening / Care Gap Identified | `text` |  |  |  |
| Population Health Outreach | Care Gaps Addressed | `gap_closed` | Care gap closed / appointment scheduled | `checkbox` |  |  |  |
| Population Health Outreach | Care Gaps Addressed | `care_plan_updated` | Care plan updated in EHR | `checkbox` |  |  |  |
| Population Health Outreach | Documentation | `notes` | Outreach Notes | `textarea` |  |  |  |
| Population Health Outreach | Documentation | `escalation_needed` | Clinical escalation needed — physician notified | `checkbox` |  |  |  |
| Population Health Outreach | Documentation | `next_contact_date` | Next Planned Contact Date | `date` |  |  |  |

## Preventive Care

### Tobacco Cessation — `preventive_tobacco_cessation_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Tobacco Cessation — Screening and Treatment | Assessment and Pharmacotherapy | `tob_f1` | Tobacco Cessation Assessment: SCREENING: ASK Every Patient (Vital Sign); USPSTF GRADE A Cessation Counseling and Pharmacotherapy All Adults; BURDEN: 480,000 Deaths/Y USA; Leading Preventable Cause; 1/5 Cancer Deaths; 30 pct CVD; COPD; Stroke; NICOTINE DEPENDENCE (Fagerstroms Test 0-10; 0-2 Low; 3-4 Low-Moderate; 5-7 Moderate; 8-10 High); KEY QUESTIONS: Time to First Cigarette After Waking (Under 30M = High Dependence); Cigarettes Per Day; Past Quit Attempts; MOTIVATION: Stages of Change (Precontemplation; Contemplation; Preparation; Action; Maintenance); 5 Rs For Not Ready (Relevance; Risks; Rewards; Roadblocks; Repetition); CESSATION SUCCESS: Unaided 3-5 pct 1Y; Brief Advice 5-10 pct; NRT 10-15 pct; Varenicline 20-30 pct; COMBINATION Behavioral + Pharmacotherapy 35 pct; 5 As FRAMEWORK: Ask (Identify Tobacco Users); Advise (Clear Strong Personalized Message Quit); Assess (Readiness to Quit); Assist (Set Quit Date; Counseling; Pharmacotherapy; QuitLine); Arrange (Follow-Up; Prevent Relapse; 1-Week and 1-Month Call) | `text` |  |  |  |
| Tobacco Cessation — Screening and Treatment | Assessment and Pharmacotherapy | `tob_f2` | NRT and Prescription Pharmacotherapy | `select` |  |  |  |

## Pulmonology / Thoracic Oncology

### Lung Cancer Biomarker-Guided — `pulmonology_lung_cancer_staging_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Lung Cancer — Staging, Biomarkers, and Systemic Therapy | Pathology, Staging, and Biomarkers | `histology` | NSCLC Histology and Stage | `select` |  |  |  |
| Lung Cancer — Staging, Biomarkers, and Systemic Therapy | Pathology, Staging, and Biomarkers | `biomarkers` | Actionable Driver Mutation | `select` |  |  |  |
| Lung Cancer — Staging, Biomarkers, and Systemic Therapy | Early-Stage Treatment | `early_stage_tx` | Stage I-III Treatment (Stage IA-IB: VATS/robotic lobectomy; SABR for medically inoperable; Stage IIA-IIB: lobectomy + mediastinal lymph node dissection; adjuvant osimertinib (ADAURA) for EGFR+ Stage IB-IIIA; adjuvant pembrolizumab (PEARLS/KEYNOTE-091) for PD-L1 ≥1% Stage IB-IIIA; adjuvant atezolizumab (IMpower010) for PD-L1 ≥1% Stage II-IIIA; Stage IIIA-IIIB: concurrent chemoradiation + durvalumab consolidation (PACIFIC); neoadjuvant nivolumab+chemo for resectable III) | `text` |  |  |  |

## RCM / Authorization

### Prior Auth Request — `prior_authorization_request_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Prior Authorization Request | Request Details | `auth_type` | Authorization Type | `select` |  |  |  |
| Prior Authorization Request | Request Details | `urgency` | Urgency | `select` |  |  |  |
| Prior Authorization Request | Request Details | `item_requested` | Medication / Procedure / Service Requested | `text` |  |  |  |
| Prior Authorization Request | Request Details | `icd10_code` | ICD-10 Diagnosis Code(s) | `text` |  |  |  |
| Prior Authorization Request | Request Details | `cpt_hcpcs_code` | CPT / HCPCS Code(s) | `text` |  |  |  |
| Prior Authorization Request | Request Details | `quantity_requested` | Quantity / Duration Requested | `text` |  |  |  |
| Prior Authorization Request | Clinical Justification | `clinical_indication` | Clinical Indication | `textarea` |  |  |  |
| Prior Authorization Request | Clinical Justification | `step_therapy_failed` | Step Therapy / First-Line Alternatives Tried and Failed | `textarea` |  |  |  |
| Prior Authorization Request | Clinical Justification | `supporting_evidence` | Supporting Clinical Evidence / Guidelines | `textarea` |  |  |  |
| Prior Authorization Request | Status Tracking | `submission_date` | Submission Date | `date` |  |  |  |
| Prior Authorization Request | Status Tracking | `status` | Authorization Status | `select` |  |  |  |
| Prior Authorization Request | Status Tracking | `auth_number` | Authorization Number (if approved) | `text` |  |  |  |
| Prior Authorization Request | Status Tracking | `valid_from` | Valid From | `date` |  |  |  |
| Prior Authorization Request | Status Tracking | `valid_through` | Valid Through | `date` |  |  |  |

## Rheumatology / Internal Medicine

### Gout Management — `gout_management_cf`

Screen: 1 page(s) · 3 section(s) · 11 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Gout / Hyperuricemia Management Visit | Patient & Gout History | `patientId` | Patient | `typeahead` | Y |  |  |
| Gout / Hyperuricemia Management Visit | Patient & Gout History | `visitDate` | Visit Date | `date` | Y |  |  |
| Gout / Hyperuricemia Management Visit | Patient & Gout History | `provider` | Provider | `typeahead` | Y |  |  |
| Gout / Hyperuricemia Management Visit | Patient & Gout History | `flareStatus` | Current Flare Status | `select` | Y |  |  |
| Gout / Hyperuricemia Management Visit | Patient & Gout History | `affectedJoint` | Affected Joint(s) | `text` |  |  |  |
| Gout / Hyperuricemia Management Visit | Patient & Gout History | `flareFrequency` | Flare Frequency (past 12 months) | `text` |  |  |  |
| Gout / Hyperuricemia Management Visit | Uric Acid & Labs | `uricAcid` | Serum Uric Acid (mg/dL) | `number` | Y |  |  |
| Gout / Hyperuricemia Management Visit | Uric Acid & Labs | `renal` | Renal Function & Comorbidities | `textarea` | Y |  |  |
| Gout / Hyperuricemia Management Visit | ULT Plan & Flare Prophylaxis | `acuteFlare` | Acute Flare Management (if active) | `textarea` |  |  |  |
| Gout / Hyperuricemia Management Visit | ULT Plan & Flare Prophylaxis | `ult` | Urate-Lowering Therapy (ULT) | `textarea` | Y |  |  |
| Gout / Hyperuricemia Management Visit | ULT Plan & Flare Prophylaxis | `lifestyle` | Lifestyle Modifications & Plan | `textarea` | Y |  |  |

## Security

### MFA — `mfa_cf`

Screen: 4 page(s) · 5 section(s) · 18 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `ORGANIZATIONS`, `USERS`, `USER_MFA`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| MFA Status | Current Status | `mfaEnrolled` | Enrolled | `checkbox` |  |  |  |
| MFA Status | Current Status | `mfaEnabled` | Enabled | `checkbox` |  |  |  |
| MFA Status | Current Status | `mfaMethod` | Method | `text` |  |  |  |
| MFA Status | Current Status | `mfaEnrolledAt` | Enrolled At | `text` |  |  |  |
| MFA Status | Current Status | `mfaLastVerifiedAt` | Last Verified | `text` |  |  |  |
| MFA Status | Current Status | `mfaRecoveryCodesRemaining` | Recovery Codes Remaining | `number` |  |  |  |
| MFA Status | Current Status | `mfaLoginEnforcement` | Login Enforcement Active | `checkbox` |  |  |  |
| Enroll / Re-Enroll | TOTP Enrollment | `mfaEnrollSecret` | TOTP Secret (scan in authenticator app) | `text` |  |  |  |
| Enroll / Re-Enroll | TOTP Enrollment | `mfaEnrollOtpUri` | OTP Auth URI | `text` |  |  |  |
| Enroll / Re-Enroll | TOTP Enrollment | `mfaEnrollMessage` | Instructions | `textarea` |  |  |  |
| Verify / Activate | Verify Code | `mfaVerifyCode` | TOTP Code (6 digits) | `text` |  |  |  |
| Verify / Activate | Verify Code | `mfaVerifyRecoveryCode` | Or Recovery Code | `text` |  |  |  |
| Verify / Activate | Verification Result | `mfaVerifyVerified` | Verified | `checkbox` |  |  |  |
| Verify / Activate | Verification Result | `mfaVerifyEnabledOut` | MFA Enabled | `checkbox` |  |  |  |
| Verify / Activate | Verification Result | `mfaVerifyRecoveryCodes` | Recovery Codes (shown once) | `textarea` |  |  |  |
| Disable MFA | Disable | `mfaDisableCode` | TOTP Code | `text` |  |  |  |
| Disable MFA | Disable | `mfaDisableRecoveryCode` | Or Recovery Code | `text` |  |  |  |
| Disable MFA | Disable | `mfaDisableUserId` | Target User ID (admin only) | `text` |  |  |  |

## Urology / Endocrinology

### Male Hypogonadism / Low T — `male_hypogonadism_cf`

Screen: 1 page(s) · 3 section(s) · 16 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Male Hypogonadism / Testosterone Therapy Visit | Patient & Diagnosis | `patientId` | Patient | `typeahead` | Y |  |  |
| Male Hypogonadism / Testosterone Therapy Visit | Patient & Diagnosis | `visitDate` | Visit Date | `date` | Y |  |  |
| Male Hypogonadism / Testosterone Therapy Visit | Patient & Diagnosis | `provider` | Provider (Urologist / Endocrinologist) | `typeahead` | Y |  |  |
| Male Hypogonadism / Testosterone Therapy Visit | Patient & Diagnosis | `hypogonadismType` | Hypogonadism Type | `select` | Y |  |  |
| Male Hypogonadism / Testosterone Therapy Visit | Labs & Symptom Assessment | `totalT` | Total Testosterone (ng/dL) — AM draw | `number` | Y |  |  |
| Male Hypogonadism / Testosterone Therapy Visit | Labs & Symptom Assessment | `freeT` | Free Testosterone (pg/mL) | `number` |  |  |  |
| Male Hypogonadism / Testosterone Therapy Visit | Labs & Symptom Assessment | `lh` | LH (mIU/mL) | `number` |  |  |  |
| Male Hypogonadism / Testosterone Therapy Visit | Labs & Symptom Assessment | `fsh` | FSH (mIU/mL) | `number` |  |  |  |
| Male Hypogonadism / Testosterone Therapy Visit | Labs & Symptom Assessment | `prolactin` | Prolactin (ng/mL) | `number` |  |  |  |
| Male Hypogonadism / Testosterone Therapy Visit | Labs & Symptom Assessment | `shbg` | SHBG (nmol/L) | `number` |  |  |  |
| Male Hypogonadism / Testosterone Therapy Visit | Labs & Symptom Assessment | `hematocrit` | Hematocrit (%) — prior to TRT | `number` |  |  |  |
| Male Hypogonadism / Testosterone Therapy Visit | Labs & Symptom Assessment | `psa` | PSA (ng/mL) — prior to TRT | `number` |  |  |  |
| Male Hypogonadism / Testosterone Therapy Visit | Labs & Symptom Assessment | `symptoms` | Hypogonadism Symptom Score (AMS) | `textarea` | Y |  |  |
| Male Hypogonadism / Testosterone Therapy Visit | Treatment Plan | `fertilityCounseling` | Fertility Discussion | `textarea` | Y |  |  |
| Male Hypogonadism / Testosterone Therapy Visit | Treatment Plan | `trtPlan` | Testosterone Replacement Therapy Plan | `textarea` | Y |  |  |
| Male Hypogonadism / Testosterone Therapy Visit | Treatment Plan | `plan` | Assessment & Plan | `textarea` | Y |  |  |

## Urology / Gynecology

### Pelvic Floor Dysfunction — `pelvic_floor_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pelvic Floor Dysfunction Evaluation | Patient & Complaint | `patientId` | Patient | `typeahead` | Y |  |  |
| Pelvic Floor Dysfunction Evaluation | Patient & Complaint | `visitDate` | Visit Date | `date` | Y |  |  |
| Pelvic Floor Dysfunction Evaluation | Patient & Complaint | `provider` | Provider (Urogynecologist / Urology / OB-GYN) | `typeahead` | Y |  |  |
| Pelvic Floor Dysfunction Evaluation | Patient & Complaint | `primaryComplaint` | Primary Complaint | `select` | Y |  |  |
| Pelvic Floor Dysfunction Evaluation | Patient & Complaint | `obstetricHistory` | Relevant Obstetric / Surgical History | `textarea` |  |  |  |
| Pelvic Floor Dysfunction Evaluation | Symptom Quantification | `iciq` | ICIQ-SF Score (0-21; > 5 = significant UI) | `number` |  |  |  |
| Pelvic Floor Dysfunction Evaluation | Symptom Quantification | `popq` | Prolapse Stage (POP-Q) | `select` | Y |  |  |
| Pelvic Floor Dysfunction Evaluation | Symptom Quantification | `symptoms` | Bladder Diary / Symptom Assessment | `textarea` | Y |  |  |
| Pelvic Floor Dysfunction Evaluation | Symptom Quantification | `urinalysis` | Urinalysis / PVR | `textarea` | Y |  |  |
| Pelvic Floor Dysfunction Evaluation | Treatment Plan | `plan` | Assessment & Treatment Plan | `textarea` | Y |  |  |

## Urology / Men's Health

### Erectile Dysfunction — `erectile_dysfunction_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Erectile Dysfunction Evaluation & Management | Patient & Severity | `patientId` | Patient | `typeahead` | Y |  |  |
| Erectile Dysfunction Evaluation & Management | Patient & Severity | `visitDate` | Visit Date | `date` | Y |  |  |
| Erectile Dysfunction Evaluation & Management | Patient & Severity | `provider` | Provider / Urologist | `typeahead` | Y |  |  |
| Erectile Dysfunction Evaluation & Management | Patient & Severity | `iief5` | IIEF-5 Score (International Index of Erectile Function, 5-25) | `number` |  |  |  |
| Erectile Dysfunction Evaluation & Management | Patient & Severity | `iief5Severity` | IIEF-5 Severity Category | `select` | Y |  |  |
| Erectile Dysfunction Evaluation & Management | Patient & Severity | `duration` | Duration of ED | `text` |  |  |  |
| Erectile Dysfunction Evaluation & Management | Patient & Severity | `edType` | ED Type (Clinical Classification) | `select` | Y |  |  |
| Erectile Dysfunction Evaluation & Management | Workup & Cardiovascular Risk | `labs` | Hormone & Metabolic Labs | `textarea` | Y |  |  |
| Erectile Dysfunction Evaluation & Management | Workup & Cardiovascular Risk | `cardiovascularRisk` | Princeton III Cardiovascular Risk Assessment | `textarea` | Y |  |  |
| Erectile Dysfunction Evaluation & Management | Treatment Plan | `plan` | Assessment & Treatment Plan | `textarea` | Y |  |  |

## Urology / Oncology

### Prostate Cancer — AS vs. Treatment — `urology_prostate_cancer_active_surveillance_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Prostate Cancer — Active Surveillance vs. Definitive Treatment | NCCN Risk Stratification | `risk_group` | NCCN Risk Group | `select` |  |  |  |
| Prostate Cancer — Active Surveillance vs. Definitive Treatment | NCCN Risk Stratification | `as_monitoring` | Active Surveillance Protocol (UCSF/PRIAS hybrid; PSA Q3-6 months year 1, then Q6-12 months; DRE annually; mpMRI at enrollment — if PIRADS 4-5 = MRI-targeted + systematic biopsy; confirmatory biopsy within 6-12 months of enrollment; annual or Q2 year biopsy thereafter; trigger to treatment: GG upgrade to ≥2, >50% of cores positive, significant MRI progression, patient anxiety/preference; maintain: PSA doubling time >3 years = favorable; avoid biopsy >Q3 years in stable) | `text` |  |  |  |
| Prostate Cancer — Active Surveillance vs. Definitive Treatment | Metastatic and Castration-Resistant Disease | `mcspc` | mCSPC (metastatic castration-sensitive) | `select` |  |  |  |
| Prostate Cancer — Active Surveillance vs. Definitive Treatment | Metastatic and Castration-Resistant Disease | `mcrpc` | mCRPC Sequencing (castration-resistant: testosterone <50 ng/dL + PSA progression or radiographic progression + continuing ADT; first-line: abiraterone (COU-AA-302) or enzalutamide (PREVAIL) or darolutamide or apalutamide; second-line: alternate ARAT if no prior or docetaxel 75 mg/m2 Q3 weeks (or cabazitaxel); germline/somatic BRCA1/2 or HRRm: olaparib (PROfound) or rucaparib (TRITON2); PSMA-PET positive: 177Lu-PSMA-617 (VISION); bone mets: zoledronic acid or denosumab (monthly); sipuleucel-T (Provenge) immunotherapy minimal survival benefit asymptomatic mCRPC) | `text` |  |  |  |

## Urology/Oncology

### Bladder Cancer — `urology_bladder_cancer_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Bladder Cancer — NMIBC, MIBC, and Advanced Disease | Bladder Cancer Diagnosis and Classification | `bc_f1` | Bladder Cancer: Transitional Cell (Urothelial) 90%, Smoking 3-4x Risk Number One Modifiable, Painless Hematuria Workup (CT Urography + Cystoscopy + Urine Cytology), NMIBC Ta/T1/CIS vs. MIBC T2+, Blue-Light Cystoscopy Improves Detection, and Upper Tract Urothelial Evaluation (BLADDER CA: EPIDEMIOLOGY: 4th common male cancer; 90% UROTHELIAL; squamous 5%; adenocarcinoma 2%; RISK: SMOKING 3-4x (most important; 50% attributable); aniline dyes; cyclophosphamide; pelvic radiation; chronic UTI/stones (squamous); SCHISTOSOMA haematobium (squamous Africa); PRESENTATION: PAINLESS GROSS HEMATURIA (80%); microscopic hematuria; dysuria; urgency; WORKUP: CT urography; CYSTOSCOPY (gold standard; biopsy); URINE CYTOLOGY (high-grade; CIS); BLUE-LIGHT CYSTOSCOPY: hexaminolevulinate; improves Ta/CIS detection; UPPER TRACT: bilateral renal pelvis and ureter evaluation; STAGING: Ta: non-invasive papillary; CIS (Tis): flat high-grade; T1: lamina propria; T2: muscularis propria; T3: perivesical fat; T4: adjacent organs; N/M; NMIBC: Ta/T1/CIS; MIBC: T2-T4; RISK STRATIFICATION: AUA low/intermediate/high) | `text` |  |  |  |
| Bladder Cancer — NMIBC, MIBC, and Advanced Disease | Bladder Cancer Diagnosis and Classification | `bc_f2` | Bladder Cancer NMIBC Risk Stratification: Low Risk (Low-Grade Ta Single Small), Intermediate Risk (Recurrent/Multifocal Low-Grade Ta or Single High-Grade T1), High Risk (T1 High-Grade or Any CIS or Multifocal High-Grade Ta or Variant Histology), and Progression to MIBC Risk | `select` |  |  |  |
| Bladder Cancer — NMIBC, MIBC, and Advanced Disease | Bladder Cancer Treatment | `bc_f3` | NMIBC Treatment: TURBT Complete Resection Then Intravesical BCG (High-Risk) or Gemcitabine/Mitomycin (Intermediate), BCG Induction 6-Week Course Then Maintenance 1-3 Years (SWOG Protocol 3 Years High-Risk), BCG Shortage Alternatives, and Radical Cystectomy for BCG-Unresponsive High-Risk (NMIBC TREATMENT: TURBT: complete resection staging and treatment; RE-TURBT: T1 or inadequate resection (13-25% T1 upstaged to T2 on re-resection); IMMEDIATE SINGLE-DOSE CHEMO: mitomycin C or gemcitabine within 6h post-TURBT (reduces recurrence 11-14%); AVOID if perforation suspected; BCG: INDUCTION: 6 weekly instillations; MAINTENANCE: SWOG protocol: 3 weeks at 3 months; 6 months; 12 months; 18 months; 24 months; 30 months; 36 months (if tolerating); BCG SHORTAGE: gemcitabine; mitomycin C; combo gemcitabine + docetaxel; erdafitinib (FGFR3+ BCG-unresponsive); SURVEILLANCE: cystoscopy Q3 months x2y; then Q6 months x2y; then annually; cytology; BCG-UNRESPONSIVE HIGH-RISK: RADICAL CYSTECTOMY (standard); pembrolizumab FDA 2020 (BCG-unresponsive CIS; ORR 41%); EV-plus-pembro trials ongoing) | `text` |  |  |  |
| Bladder Cancer — NMIBC, MIBC, and Advanced Disease | Bladder Cancer Treatment | `bc_f4` | MIBC and Advanced Bladder Cancer: Neoadjuvant Cisplatin-Based Chemotherapy (MVAC/GC) Then Radical Cystectomy Standard; Enfortumab Vedotin Plus Pembrolizumab FDA 2023 First-Line Metastatic (EV-302 HR 0.47 OS); Cisplatin-Ineligible Pembrolizumab Plus Enfortumab or Atezolizumab; Trimodal Therapy Bladder Preservation Select T2-T3 | `select` |  |  |  |

## Utilization Management

### Peer-to-Peer Review — `peer_to_peer_review_cf`

Screen: 1 page(s) · 2 section(s) · 12 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Peer-to-Peer Review Log | Review Details | `patientId` | Patient | `typeahead` | Y |  |  |
| Peer-to-Peer Review Log | Review Details | `reviewDate` | Review Date | `date` | Y |  |  |
| Peer-to-Peer Review Log | Review Details | `reviewTime` | Review Time | `text` |  |  |  |
| Peer-to-Peer Review Log | Review Details | `requestingProvider` | Our Requesting Provider (spoke on call) | `typeahead` | Y |  |  |
| Peer-to-Peer Review Log | Review Details | `insuranceName` | Insurance Company | `text` | Y |  |  |
| Peer-to-Peer Review Log | Review Details | `reviewingMD` | Reviewing Medical Director (Insurance MD) | `text` | Y |  |  |
| Peer-to-Peer Review Log | Review Details | `callRefNumber` | Call Reference / Case Number | `text` |  |  |  |
| Peer-to-Peer Review Log | Authorization Request & Denial | `requestedService` | Requested Service / Procedure | `text` | Y |  |  |
| Peer-to-Peer Review Log | Authorization Request & Denial | `denialReason` | Original Denial Reason | `textarea` | Y |  |  |
| Peer-to-Peer Review Log | Authorization Request & Denial | `clinicalJustification` | Clinical Justification Presented | `textarea` | Y |  |  |
| Peer-to-Peer Review Log | Authorization Request & Denial | `outcome` | P2P Outcome | `select` | Y |  |  |
| Peer-to-Peer Review Log | Authorization Request & Denial | `p2pNotes` | Additional Notes / Next Steps | `textarea` | Y |  |  |

## Wound Care / Surgery

### Wound Care Follow-Up — `wound_care_followup_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Wound Care Follow-Up Visit | Patient & Wound History | `patientId` | Patient | `typeahead` | Y |  |  |
| Wound Care Follow-Up Visit | Patient & Wound History | `visitDate` | Visit Date | `date` | Y |  |  |
| Wound Care Follow-Up Visit | Patient & Wound History | `provider` | Wound Care Specialist / Provider | `typeahead` | Y |  |  |
| Wound Care Follow-Up Visit | Patient & Wound History | `woundType` | Wound Type / Etiology | `select` | Y |  |  |
| Wound Care Follow-Up Visit | Patient & Wound History | `woundAge` | Wound Age (duration) | `text` |  |  |  |
| Wound Care Follow-Up Visit | Wound Assessment | `woundMeasure` | Wound Measurement | `textarea` | Y |  |  |
| Wound Care Follow-Up Visit | Wound Assessment | `woundStatus` | Infection / Exudate / Surrounding Skin | `textarea` | Y |  |  |
| Wound Care Follow-Up Visit | Dressing & Treatment Plan | `dressing` | Wound Debridement & Dressing Selection | `textarea` | Y |  |  |
| Wound Care Follow-Up Visit | Dressing & Treatment Plan | `plan` | Assessment, Systemic Optimization & Plan | `textarea` | Y |  |  |

## Wound Management

### Wound Care — `wound_care_cf`

Screen: 1 page(s) · 3 section(s) · 18 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Wound Care Assessment and Management | Wound Characteristics | `wound_type` | Wound Type | `select` |  |  |  |
| Wound Care Assessment and Management | Wound Characteristics | `location` | Wound Location (anatomic site) | `text` |  |  |  |
| Wound Care Assessment and Management | Wound Characteristics | `length_cm` | Length (cm) | `number` |  |  |  |
| Wound Care Assessment and Management | Wound Characteristics | `width_cm` | Width (cm) | `number` |  |  |  |
| Wound Care Assessment and Management | Wound Characteristics | `depth_cm` | Depth (cm) | `number` |  |  |  |
| Wound Care Assessment and Management | Wound Characteristics | `pressure_stage` | Pressure Injury Stage (if applicable) | `select` |  |  |  |
| Wound Care Assessment and Management | Wound Bed Assessment | `tissue_type` | Predominant Tissue Type | `select` |  |  |  |
| Wound Care Assessment and Management | Wound Bed Assessment | `exudate_amount` | Exudate Amount | `select` |  |  |  |
| Wound Care Assessment and Management | Wound Bed Assessment | `exudate_type` | Exudate Character | `select` |  |  |  |
| Wound Care Assessment and Management | Wound Bed Assessment | `periwound` | Periwound Skin | `select` |  |  |  |
| Wound Care Assessment and Management | Wound Bed Assessment | `wound_infection` | Signs of wound infection (purulence, cellulitis, odor, increasing pain) | `checkbox` |  |  |  |
| Wound Care Assessment and Management | Treatment Plan | `debridement` | Debridement | `select` |  |  |  |
| Wound Care Assessment and Management | Treatment Plan | `dressing_type` | Dressing Selected (product name / category) | `text` |  |  |  |
| Wound Care Assessment and Management | Treatment Plan | `change_frequency` | Dressing Change Frequency | `select` |  |  |  |
| Wound Care Assessment and Management | Treatment Plan | `npwt` | Negative pressure wound therapy (NPWT/VAC) in use | `checkbox` |  |  |  |
| Wound Care Assessment and Management | Treatment Plan | `offloading` | Offloading device ordered (diabetic/pressure wounds) | `checkbox` |  |  |  |
| Wound Care Assessment and Management | Treatment Plan | `next_wound_check` | Next Wound Re-evaluation Date | `date` |  |  |  |
| Wound Care Assessment and Management | Treatment Plan | `notes` | Assessment and Plan | `textarea` |  |  |  |
