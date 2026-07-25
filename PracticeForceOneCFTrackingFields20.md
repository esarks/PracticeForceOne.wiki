# CF Tracking — Field-Level Detail (part 20 of 41)

Companion to [PracticeForceOneCFTracking](PracticeForceOneCFTracking). Domains in this part: **Neurology**, **Billing**.

Every field of every published CF definition in these domains, exactly as the runtime renders it (read live from `/api/form-configurations`). `bind` is the write target when the definition overrides the field id.

## Neurology

### Lumbar Puncture — `lumbar_puncture_cf`

Screen: 1 page(s) · 3 section(s) · 15 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Lumbar Puncture / CSF Analysis | Procedure Details | `indication` | Indication | `select` |  |  |  |
| Lumbar Puncture / CSF Analysis | Procedure Details | `guided` | Guidance | `select` |  |  |  |
| Lumbar Puncture / CSF Analysis | Procedure Details | `position` | Patient Position | `select` |  |  |  |
| Lumbar Puncture / CSF Analysis | Procedure Details | `attempts` | Number of Attempts | `number` |  |  |  |
| Lumbar Puncture / CSF Analysis | CSF Results | `opening_pressure` | Opening Pressure (cmH2O) | `number` |  |  |  |
| Lumbar Puncture / CSF Analysis | CSF Results | `appearance` | CSF Appearance | `select` |  |  |  |
| Lumbar Puncture / CSF Analysis | CSF Results | `wbc` | CSF WBC (cells/μL) | `number` |  |  |  |
| Lumbar Puncture / CSF Analysis | CSF Results | `rbc` | CSF RBC (cells/μL) | `number` |  |  |  |
| Lumbar Puncture / CSF Analysis | CSF Results | `protein` | CSF Protein (mg/dL) | `number` |  |  |  |
| Lumbar Puncture / CSF Analysis | CSF Results | `glucose` | CSF Glucose (mg/dL) | `number` |  |  |  |
| Lumbar Puncture / CSF Analysis | CSF Results | `gram_stain` | Gram Stain | `select` |  |  |  |
| Lumbar Puncture / CSF Analysis | CSF Results | `culture_sent` | Culture, sensitivity, and special studies sent | `checkbox` |  |  |  |
| Lumbar Puncture / CSF Analysis | Interpretation and Plan | `interpretation` | CSF Interpretation | `textarea` |  |  |  |
| Lumbar Puncture / CSF Analysis | Interpretation and Plan | `empiric_treatment` | Empiric Treatment Initiated (if infectious) | `text` |  |  |  |
| Lumbar Puncture / CSF Analysis | Interpretation and Plan | `notes` | Additional Notes | `textarea` |  |  |  |

### MS Clinic — `multiple_sclerosis_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Multiple Sclerosis Visit | MS Classification | `ms_type` | MS Type | `select` |  |  |  |
| Multiple Sclerosis Visit | MS Classification | `dx_year` | Year of MS Diagnosis | `number` |  |  |  |
| Multiple Sclerosis Visit | MS Classification | `edss` | EDSS Score | `number` |  |  |  |
| Multiple Sclerosis Visit | MS Classification | `last_relapse_date` | Date of Last Relapse | `date` |  |  |  |
| Multiple Sclerosis Visit | Disease Modifying Therapy | `current_dmt` | Current DMT | `select` |  |  |  |
| Multiple Sclerosis Visit | Disease Modifying Therapy | `dmt_adherence` | DMT Adherence | `select` |  |  |  |
| Multiple Sclerosis Visit | Disease Modifying Therapy | `mri_recent` | MRI obtained in past 12 months | `checkbox` |  |  |  |
| Multiple Sclerosis Visit | Disease Modifying Therapy | `new_lesions` | New T2/gadolinium lesions on recent MRI | `checkbox` |  |  |  |
| Multiple Sclerosis Visit | Symptom Assessment | `fatigue` | Fatigue | `select` |  |  |  |
| Multiple Sclerosis Visit | Symptom Assessment | `spasticity` | Spasticity present | `checkbox` |  |  |  |
| Multiple Sclerosis Visit | Symptom Assessment | `bladder_dysfunction` | Bladder dysfunction | `checkbox` |  |  |  |
| Multiple Sclerosis Visit | Symptom Assessment | `cognitive_symptoms` | Cognitive symptoms | `checkbox` |  |  |  |
| Multiple Sclerosis Visit | Symptom Assessment | `notes` | Assessment and Plan | `textarea` |  |  |  |

### MS DMT Selection — `neurology_multiple_sclerosis_dmt_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| MS DMT Selection — High-Efficacy, JCV, and Pregnancy | DMT Strategy and Efficacy Tiers | `strategy` | MS Treatment Strategy and Efficacy Tiers (TREAT-TO-TARGET: no relapses + no MRI activity + no disability progression; ESCALATION THERAPY: start low/moderate efficacy → escalate if breakthrough; INDUCTION/HIGH-EFFICACY FIRST: early aggressive (for high-risk features); RISK STRATIFICATION: HIGH RISK FEATURES: frequent relapses (>2/year); incomplete recovery; large/active lesions on MRI; posterior fossa/spinal cord lesions; gadolinium-enhancing lesions; young age + high lesion burden; EFFICACY TIERS: MODERATE (interferon-beta, glatiramer acetate, dimethyl fumarate, teriflunomide, siponimod): 30-50% ARR reduction; oral/injectable; HIGHER EFFICACY: natalizumab (68% ARR reduction, AFFIRM trial); alemtuzumab (77% ARR reduction; CARE-MS I/II trials); cladribine (58% ARR reduction; CLARITY trial); ocrelizumab (47-64% ARR reduction; OPERA trials; also PPMS approved — ORATORIO); ofatumumab (50.5% ARR reduction vs. teriflunomide; ASCLEPIOS); ublituximab (FDA 2022; ULTIMATE trials; 30-min infusion); ozanimod, ponesimod (S1P modulators; moderate-high efficacy) | `text` |  |  |  |
| MS DMT Selection — High-Efficacy, JCV, and Pregnancy | DMT Strategy and Efficacy Tiers | `high_efficacy` | High-Efficacy DMT Profiles | `select` |  |  |  |
| MS DMT Selection — High-Efficacy, JCV, and Pregnancy | JC Virus Monitoring and Pregnancy Planning | `jcv_monitoring` | JC Virus and PML Monitoring (PML OVERVIEW: opportunistic CNS infection with JC polyomavirus; rare but severe; mortality 20-50%; survivors often severely disabled; NATALIZUMAB PML RISK STRATIFICATION: JCV antibody status + index + duration + prior IS use; UNDETECTABLE ANTIBODY: very low risk (<1/10,000); recheck Q6 months; seroconversion rate 5-10%/year; JCV INDEX 0.4-1.5: intermediate; duration 2-4 years risk considerations; JCV INDEX >1.5 + prior IS: >24 months: 1 in 50 risk; consider switch; PML SURVEILLANCE: high-risk natalizumab patients: MRI brain Q3-6 months; asymptomatic PML detectable radiologically before clinical symptoms; IMMUNE RECONSTITUTION INFLAMMATORY SYNDROME (IRIS): paradoxical worsening when natalizumab discontinued before PML recognized; EXTENDED INTERVAL DOSING (EID): Q6W (vs Q4W): 91% PML risk reduction in JCV+ patients (NOVA trial); similar efficacy to Q4W; consider for JCV+ patients who wish to remain on natalizumab; SWITCHING FROM NATALIZUMAB: washout 4-8 weeks; disease reactivation risk during washout; overlap with new DMT; choice: ocrelizumab, alemtuzumab, cladribine for high-efficacy continuation | `text` |  |  |  |
| MS DMT Selection — High-Efficacy, JCV, and Pregnancy | JC Virus Monitoring and Pregnancy Planning | `pregnancy` | MS Pregnancy Planning and DMT Safety | `select` |  |  |  |

### MS Management — `neurology_ms_management_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Multiple Sclerosis (MS) Management | MS Phenotype and Diagnosis | `ms_type` | MS Phenotype (2013 Lublin Phenotypes) | `select` |  |  |  |
| Multiple Sclerosis (MS) Management | MS Phenotype and Diagnosis | `ms_mcdonald_criteria` | McDonald 2017 Criteria Fulfilled | `select` |  |  |  |
| Multiple Sclerosis (MS) Management | MS Phenotype and Diagnosis | `ms_edss` | EDSS Score (Expanded Disability Status Scale, 0-10) | `select` |  |  |  |
| Multiple Sclerosis (MS) Management | MS Phenotype and Diagnosis | `ms_last_relapse` | Most Recent Relapse Date and Description — relapse = new neurological symptom lasting above 24 hours without fever; pseudoexacerbation (Uhthoff with heat) must be excluded | `text` |  |  |  |
| Multiple Sclerosis (MS) Management | MRI and Biomarker Monitoring | `ms_mri_brain` | Most Recent Brain MRI Status | `select` |  |  |  |
| Multiple Sclerosis (MS) Management | MRI and Biomarker Monitoring | `ms_jcv` | JCV Antibody Index (if on natalizumab or considering it) — index below 0.9: low risk; 0.9-1.5: moderate; above 1.5: highest PML risk (1:100 at 24 months, prior immunosuppression); resample every 6 months | `text` |  |  |  |
| Multiple Sclerosis (MS) Management | MRI and Biomarker Monitoring | `ms_nfl` | Serum Neurofilament Light Chain (sNfL, pg/mL) — biomarker of axonal damage; elevated with relapse or progression; normal levels by age; useful for treatment response and silent disease activity monitoring; not FDA-approved as standalone test but emerging | `text` |  |  |  |
| Multiple Sclerosis (MS) Management | Disease-Modifying Therapy (DMT) | `ms_dmt_efficacy_tier` | DMT Efficacy Tier Strategy | `select` |  |  |  |
| Multiple Sclerosis (MS) Management | Disease-Modifying Therapy (DMT) | `ms_current_dmt` | Current DMT | `select` |  |  |  |
| Multiple Sclerosis (MS) Management | Disease-Modifying Therapy (DMT) | `ms_relapse_treatment` | Acute Relapse Treatment | `select` |  |  |  |
| Multiple Sclerosis (MS) Management | Disease-Modifying Therapy (DMT) | `ms_symptom_management` | MS Symptom Management | `select` |  |  |  |
| Multiple Sclerosis (MS) Management | Disease-Modifying Therapy (DMT) | `ms_notes` | MS Management Notes and Multidisciplinary Team Coordination | `textarea` |  |  |  |

### Memory Clinic — `dementia_cf`

Screen: 1 page(s) · 3 section(s) · 15 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Dementia / Memory Evaluation | Cognitive Diagnosis | `dementia_type` | Diagnosis | `select` |  |  |  |
| Dementia / Memory Evaluation | Cognitive Diagnosis | `cdr` | CDR (Clinical Dementia Rating) | `select` |  |  |  |
| Dementia / Memory Evaluation | Cognitive Diagnosis | `mmse_moca` | MMSE or MoCA Score | `number` |  |  |  |
| Dementia / Memory Evaluation | Cognitive Diagnosis | `test_type` | Cognitive Screening Tool Used | `select` |  |  |  |
| Dementia / Memory Evaluation | Biomarkers and Workup | `amyloid_pet` | Amyloid PET performed | `checkbox` |  |  |  |
| Dementia / Memory Evaluation | Biomarkers and Workup | `amyloid_positive` | Amyloid positive (if done) | `checkbox` |  |  |  |
| Dementia / Memory Evaluation | Biomarkers and Workup | `csf_biomarkers` | CSF biomarkers obtained | `checkbox` |  |  |  |
| Dementia / Memory Evaluation | Biomarkers and Workup | `genetic_testing` | APOE/genetic testing done | `checkbox` |  |  |  |
| Dementia / Memory Evaluation | Biomarkers and Workup | `mri_atrophy` | MRI Hippocampal Atrophy | `select` |  |  |  |
| Dementia / Memory Evaluation | Management | `cholinesterase_inhibitor` | Cholinesterase inhibitor prescribed (donepezil/rivastigmine/galantamine) | `checkbox` |  |  |  |
| Dementia / Memory Evaluation | Management | `memantine` | Memantine prescribed | `checkbox` |  |  |  |
| Dementia / Memory Evaluation | Management | `lecanemab_donanemab` | Anti-amyloid therapy (lecanemab/donanemab) prescribed | `checkbox` |  |  |  |
| Dementia / Memory Evaluation | Management | `driving_safety` | Driving safety discussed | `checkbox` |  |  |  |
| Dementia / Memory Evaluation | Management | `caregiver_support` | Caregiver support resources provided | `checkbox` |  |  |  |
| Dementia / Memory Evaluation | Management | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Migraine — `neurology_migraine_management_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Migraine: Diagnosis, Acute Treatment, Preventive Therapy, and Chronic Migraine Management | Migraine Diagnosis, Classification, and Disability Assessment | `migraine_class` | ICHD-3: Migraine Without Aura 5+ Attacks 4-72h 2/4 Unilateral Pulsating Moderate/Severe 1/2 N/V Photophobia; Chronic Above 15 Days Per Month 8+ Migraine; MIDAS HIT-6 | `select` |  |  |  |
| Migraine: Diagnosis, Acute Treatment, Preventive Therapy, and Chronic Migraine Management | Migraine Diagnosis, Classification, and Disability Assessment | `migraine_acute` | Acute Migraine: NSAIDs First-Line, Triptans 5-HT1B/D, CGRP Gepants Ubrogepant Rimegepant, Lasmiditan Ditan, Antiemetics; When NOT to Use Triptans -- ACUTE MIGRAINE TREATMENT: FIRST-LINE ACUTE [ALL HEADACHES; MILD-MODERATE]: NSAIDS [IBUPROFEN 400-800 mg; NAPROXEN SODIUM 550 mg; ASPIRIN 1000 mg; DICLOFENAC POTASSIUM 50-100 mg; TAKE EARLY [AT HEADACHE ONSET]; EFFECTIVE FOR MILD-MODERATE; GI SIDE EFFECTS; TAKE WITH FOOD; REBOUND RISK WITH FREQUENT USE]; ACETAMINOPHEN [1000 mg; SECOND-LINE; LESS EFFECTIVE THAN NSAIDS]; COMBINATION [EXCEDRIN MIGRAINE; ASPIRIN + ACETAMINOPHEN + CAFFEINE; OTC; CAFFEINE ENHANCES ABSORPTION]; TRIPTANS [5-HT1B/1D AGONISTS; VASOCONSTRICTION + TRIGEMINAL NERVE INHIBITION + NEUROINFLAMMATION REDUCTION]: SUMATRIPTAN [FIRST TRIPTAN; IMITREX; 25-100 mg ORAL [50 OR 100 mg PREFERRED]; 6 mg SQ [FASTEST ONSET; INJECTABLE; GOOD FOR SEVERE; NAUSEA]; 20 mg NASAL SPRAY; GENERIC CHEAPEST]; RIZATRIPTAN [MAXALT; 5-10 mg ORAL; MAXALT-MLT [ORALLY DISINTEGRATING; NO WATER NEEDED]; FASTEST ONSET AMONG ORAL; 10 mg STANDARD]; ELETRIPTAN [RELPAX; 40-80 mg; HIGHEST EFFICACY AMONG TRIPTANS; LONGER HALF-LIFE; LESS RECURRENCE; GOOD FOR LONGER ATTACKS]; ALMOTRIPTAN; FROVATRIPTAN [LONGEST T1/2 7-9H; MENSTRUAL MIGRAINE; MINI-PREVENTION]; NARATRIPTAN [6H T1/2; BEST TOLERATED; MENSTRUAL MINI-PREVENTION]; ZOLMITRIPTAN [5 mg NASAL + ORAL; 2.5-5 mg]; TRIPTAN SELECTION [ORAL IF NO NAUSEA; SQ/NASAL IF SEVERE/NAUSEA; ELETRIPTAN HIGHEST EFFICACY; RIZATRIPTAN FASTEST ORAL; SUMATRIPTAN SQ FASTEST OVERALL]; WHEN NOT TO USE TRIPTANS [CONTRAINDICATIONS]: UNCONTROLLED HTN; CAD; PRIOR MI; UNSTABLE ANGINA; STROKE/TIA HISTORY; HEMIPLEGIC MIGRAINE; BASILAR MIGRAINE; SEVERE HEPATIC; PERIPHERAL VASCULAR DISEASE; CONCURRENT ERGOTAMINE [24H SEPARATION]; MAO INHIBITORS [SUMATRIPTAN]; GEPANTS [CGRP RECEPTOR ANTAGONISTS; ORAL ACUTE TREATMENT; SAFE IN CV DISEASE; NO VASOCONSTRICTION; NO MOH RISK]: UBROGEPANT [UBRELVY; 50-100 mg ORAL; ACHIEVE-1/2 TRIALS 2019: PAIN-FREE 2H: 19.2% vs 11.9% [50 mg]; FDA 2019; NO TRIPTAN INTERACTIONS; AVOID WITH STRONG CYP3A4 INHIBITORS]; RIMEGEPANT [NURTEC ODT; 75 mg ORALLY DISINTEGRATING TABLET; ORAL PREVENTIVE USE AS WELL; ALSO APPROVED FOR PREVENTION EVERY OTHER DAY]; LASMIDITAN [REYVOW; 5-HT1F RECEPTOR AGONIST [DITAN; NO VASCULAR EFFECTS]; 50-200 mg QD ORAL; SAMURAI TRIAL: PAIN-FREE 2H 30-31% vs 15%; FDA 2019; SCHEDULE V CONTROLLED SUBSTANCE [CNS EFFECTS: DIZZINESS; SEDATION; DO NOT DRIVE 8 HOURS]; UNIQUE FOR: TRIPTAN CONTRAINDICATIONS; CV DISEASE; ANTIEMETICS [ADJUNCTS]: PROCHLORPERAZINE 10 mg IV/PO; METOCLOPRAMIDE 10 mg IV/IM/PO; DROPERIDOL 0.625-1.25 mg IV [POWERFUL; QT MONITOR]; ONDANSETRON 4-8 mg; PROMETHAZINE [AVOID IV; SQ TISSUE NECROSIS]; DEXAMETHASONE 8-10 mg IV [REDUCES RECURRENCE; STEROID BRIDGE]; DIHYDROERGOTAMINE [DHE; IV 0.75-1 mg Q8H x3 DAYS; BRIDGE THERAPY; REFRACTORY HOSPITAL TREATMENT; AVOID IN RECENT TRIPTAN [24H]]; OPIOIDS [LAST RESORT; HIGH MOH RISK; AHA RECOMMENDS AGAINST ROUTINE OPIOIDS IN HEADACHE; BUTORPHANOL NASAL [ALTERNATIVE IF NO OPTIONS]] | `text` |  |  |  |
| Migraine: Diagnosis, Acute Treatment, Preventive Therapy, and Chronic Migraine Management | Migraine Prevention: Traditional and CGRP-Targeted Biologics | `migraine_prevent` | Prevention Indications: 4+ Days/Month or Disability; Propranolol MIGREVENT, Topiramate, Amitriptyline, Valproate; Erenumab ARISE, Fremanezumab FOCUS, Galcanezumab EVOLVE, Eptinezumab PROMISE; Atogepant Rimegepant Oral CGRP | `select` |  |  |  |
| Migraine: Diagnosis, Acute Treatment, Preventive Therapy, and Chronic Migraine Management | Migraine Prevention: Traditional and CGRP-Targeted Biologics | `migraine_notes` | Migraine Management Notes and Neurology/Headache Specialist/Pharmacy/Psychology/Physical Therapy/Ophthalmology/Gynecology Coordination | `textarea` |  |  |  |

### Migraine — `neurology_migraine_cf`

Screen: 1 page(s) · 3 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Migraine: ICHD-3 Diagnosis, Acute Triptan CGRP Antagonist Therapy, and Preventive CGRP Inhibitor Management | Migraine Diagnosis: ICHD-3 Criteria, Episodic vs Chronic, Aura Assessment, and Red Flag Identification | `migraine_class` | Migraine Diagnosis ICHD-3: Migraine Without Aura 1.1: 5 or More Attacks 4-72 Hours; At Least 2 of 4 Features: Unilateral; Pulsating; Moderate-Severe Intensity; Worsened by Physical Activity; At Least 1: Nausea or Vomiting; Photophobia and Phonophobia; Not Better Explained Otherwise; Migraine With Aura 1.2: 2 or More Attacks; Aura: Visual Scintillating Scotoma Fortification Spectrum; Sensory Tingling; Language Speech Dysphasia; Motor Hemiplegic; Brainstem; Retinal Monocular Visual Loss; Each Aura 5-60 Minutes Duration; Headache Accompanies Within 60 Minutes; Chronic Migraine CM: Above 15 Headache Days Per Month More Than 3 Months; Above 8 Migraine Days Per Month; Medication Overuse Headache MOH: Triptan Use Above 10 Days Per Month; Simple Analgesic Above 15 Days; Combination Above 10 Days; Causes Chronification; MIDAS Migraine Disability Assessment Questionnaire; HIT-6 Headache Impact Test; VAS Pain Scale; Red Flags SNOOP4: Systemic Symptoms Fever HIV Cancer; Neurological Symptoms New Focal Abnormality; Onset Sudden Thunderclap; Older Age Above 50 First; Prior Headache Different Pattern Progressive; Positional Headache; Precipitated Valsalva Exertion Cough; Papilledema; Postural Headache Worse Supine; Associated Causes: Hormonal Menstrual Migraine Estrogen Drop; Stress Trigger; Sleep Disruption; Weather; Alcohol Red Wine; Caffeine Withdrawal; Food MSG Nitrates; Sensory Overstimulation | `select` |  |  |  |
| Migraine: ICHD-3 Diagnosis, Acute Triptan CGRP Antagonist Therapy, and Preventive CGRP Inhibitor Management | Migraine Diagnosis: ICHD-3 Criteria, Episodic vs Chronic, Aura Assessment, and Red Flag Identification | `migraine_workup` | Migraine Workup and Preventive Treatment Planning Assessment | `text` |  |  |  |
| Migraine: ICHD-3 Diagnosis, Acute Triptan CGRP Antagonist Therapy, and Preventive CGRP Inhibitor Management | Migraine Treatment: Acute Triptans CGRP Antagonists and Preventive CGRP mAb Management | `migraine_treatment` | Migraine Treatment Acute: NSAIDs First-Line Mild: Naproxen 500-550mg; Ibuprofen 400-800mg; Aspirin 900-1000mg; Diclofenac Powder K; Antiemetics: Metoclopramide 10-20mg; Prochlorperazine 10mg; Ondansetron; Triptans 5HT1B/1D Agonist Moderate-Severe Gold Standard: Sumatriptan Oral 25-100mg Nasal 20mg SQ 6mg Fastest; Rizatriptan 10mg; Zolmitriptan 5mg; Eletriptan 40-80mg; Frovatriptan Longest Half-Life 26H Menstrual; Naratriptan 2.5mg Slower Fewer SE; Almotriptan Maxalt Most SE Comparable; Contraindications Triptans: Coronary Artery Disease; Cerebrovascular Disease; Hemiplegic or Basilar Migraine; Uncontrolled HTN; CGRP Receptor Antagonists Gepants: Rimegepant Nurtec ODT 75mg Dissolves Mouth; Ubrogepant Ubrelvy 50-100mg; No Cardiovascular Contraindication; No Ergot or Serotonin Syndrome; Lasmiditan Reyvow 5HT1F Agonist Ditan: 50-100-200mg Oral; No Vasoconstriction; CNS SE Dizziness Sedation; Cannot Drive 8H; Second Dose if No Response Not Triptan Same Attack; DHE Dihydroergotamine Nasal IV Status Migrainosus; Preventive Indications: Above 4 Migraine Days Per Month OR High Disability; Frequent Triptan Use Risk MOH; Failed 2 Adequate Acute Therapies; Hemiplegic or Brainstem Migraine; Preventive Agents CGRP Monoclonal Antibodies: Erenumab Aimovig Anti-CGRP Receptor 70-140mg SQ Monthly; ARISE Strive LIBERTY; Fremanezumab Ajovy Anti-CGRP Ligand 225mg Monthly or 675mg Q3M; HALO-EM HALO-CM; Galcanezumab Emgality 240mg Load 120mg Monthly; EVOLVE REGAIN; Eptinezumab Vyepti 100-300mg IV Q3M Fastest Onset; PROMISE-1 PROMISE-2; All Similar Efficacy 50% Reduction 40-60%; Traditional Preventives: Topiramate 50-100mg BID Topamax; Propranolol 40-240mg Daily; Amitriptyline 10-75mg QHS; Venlafaxine 75-150mg; Valproate Sodium 500-1000mg; Candesartan; Lisinopril; Botulinum Toxin OnabotulinumtoxinA PREEMPT Chronic Migraine Only 155u Q12W 31 Injections; Rimegepant Gepant Preventive 75mg QOD First Small Molecule CGRP Preventive Oral Also | `select` |  |  |  |
| Migraine: ICHD-3 Diagnosis, Acute Triptan CGRP Antagonist Therapy, and Preventive CGRP Inhibitor Management | Migraine Treatment: Acute Triptans CGRP Antagonists and Preventive CGRP mAb Management | `migraine_notes_detail` | Migraine Management Plan and Notes: Migraine Type With or Without Aura, Episodic vs Chronic, MIDAS HIT-6 Score, Trigger Identification, Headache Diary Days Per Month, MOH Assessment Triptan NSAID Overuse, Current Acute Medication Triptan Gepant, Preventive Agent CGRP mAb Choice Monthly vs Quarterly, Traditional Preventive Topiramate Propranolol Amitriptyline, BOTOX Chronic Migraine Plan, Menstrual Migraine Frovatriptan, Coordination Notes | `textarea` |  |  |  |
| Migraine: ICHD-3 Diagnosis, Acute Triptan CGRP Antagonist Therapy, and Preventive CGRP Inhibitor Management | Migraine Management Notes | `migraine_mgmt_notes` | Migraine Management Notes and Neurology Headache Specialist/Primary Care Monthly Preventive/OB-GYN Menstrual Migraine Hormonal/Ophthalmology IIH Papilledema Aura/Emergency Medicine Status Migrainosus DHE/Pharmacy Triptan Gepant Drug Interactions CYP3A4/Psychology Biofeedback CBT/Physical Therapy Neck Trigger Points/Sleep Medicine Comorbid Insomnia/Psychiatry Depression Anxiety Migraine Comorbidity/Coordination Notes | `textarea` |  |  |  |

### Migraine Management — `migraine_management_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Migraine / Headache Management | Patient & Headache History | `patientId` | Patient | `typeahead` | Y |  |  |
| Migraine / Headache Management | Patient & Headache History | `visitDate` | Visit Date | `date` | Y |  |  |
| Migraine / Headache Management | Patient & Headache History | `provider` | Provider | `typeahead` | Y |  |  |
| Migraine / Headache Management | Patient & Headache History | `headacheDiagnosis` | Headache Diagnosis (ICHD-3) | `select` | Y |  |  |
| Migraine / Headache Management | Patient & Headache History | `headacheDuration` | Duration of Headache Disorder | `text` |  |  |  |
| Migraine / Headache Management | Headache Diary Review | `headacheDays` | Headache Days (Last Month) | `number` | Y |  |  |
| Migraine / Headache Management | Headache Diary Review | `migraineDays` | Migraine Days (Last Month) | `number` |  |  |  |
| Migraine / Headache Management | Headache Diary Review | `severityAvg` | Average Severity | `select` |  |  |  |
| Migraine / Headache Management | Headache Diary Review | `acuteMedsUsed` | Acute Medications Used (Last Month) | `text` |  |  |  |
| Migraine / Headache Management | Headache Diary Review | `triggers` | Triggers Identified | `textarea` |  |  |  |
| Migraine / Headache Management | Headache Diary Review | `disability` | MIDAS Score (Migraine Disability Assessment) | `select` |  |  |  |
| Migraine / Headache Management | Treatment Plan | `preventiveStatus` | Preventive Treatment Status | `textarea` | Y |  |  |
| Migraine / Headache Management | Treatment Plan | `acuteTreatment` | Acute Treatment Protocol | `textarea` | Y |  |  |
| Migraine / Headache Management | Treatment Plan | `nextPlan` | Plan | `textarea` | Y |  |  |

### Movement Disorder — `movement_disorder_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Movement Disorder Evaluation | Diagnosis | `movement_dx` | Movement Disorder Diagnosis | `select` |  |  |  |
| Movement Disorder Evaluation | Diagnosis | `dx_duration_years` | Years Since Diagnosis | `number` |  |  |  |
| Movement Disorder Evaluation | Parkinson's Specific (if applicable) | `updrs_iii` | MDS-UPDRS Part III (motor) | `number` |  |  |  |
| Movement Disorder Evaluation | Parkinson's Specific (if applicable) | `hoehn_yahr` | Hoehn and Yahr Stage | `select` |  |  |  |
| Movement Disorder Evaluation | Parkinson's Specific (if applicable) | `wearing_off` | Wearing-off fluctuations present | `checkbox` |  |  |  |
| Movement Disorder Evaluation | Parkinson's Specific (if applicable) | `dyskinesia` | Dyskinesia present | `checkbox` |  |  |  |
| Movement Disorder Evaluation | Parkinson's Specific (if applicable) | `dbs` | Deep brain stimulation in situ | `checkbox` |  |  |  |
| Movement Disorder Evaluation | Medication Summary | `pd_meds` | Current Movement Disorder Medications | `textarea` |  |  |  |
| Movement Disorder Evaluation | Medication Summary | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Multiple Sclerosis — `neurology_multiple_sclerosis_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Multiple Sclerosis: Diagnosis, MRI Criteria, Disease Course Classification, and DMT Selection | MS Diagnosis, McDonald 2017 Criteria, and MRI Findings | `ms_class` | McDonald 2017: DIS Dissemination in Space 1+ T2 Lesion in 2+ Regions Periventricular Cortical Infratentorial Spinal Cord; DIT Dissemination in Time New T2/Gd+ OR Simultaneous Gd+/T2 OR OCBs; RRMS Relapsing-Remitting; PPMS Primary Progressive; SPMS Secondary Progressive; Clinically Isolated Syndrome CIS; Expanded Disability Status Scale EDSS; OCBs Oligoclonal Bands CSF | `select` |  |  |  |
| Multiple Sclerosis: Diagnosis, MRI Criteria, Disease Course Classification, and DMT Selection | MS Diagnosis, McDonald 2017 Criteria, and MRI Findings | `ms_dmt` | MS DMTs: High-Efficacy: Ocrelizumab OPERA 1+2 RRMS 47% ARR ORATORIO PPMS 24% CDP; Natalizumab AFFIRM 68% ARR JC Virus PML STRATIFY; Ofatumumab ASCLEPIOS; Alemtuzumab CARE-MS; Cladribine CLARITY; Siponimod EXPAND SPMS; Moderate: Dimethyl Fumarate Tecfidera DEFINE; Ozanimod SUNBEAM; Ponesimod; Glatiramer; Interferon Beta -- MS DMTs [DISEASE-MODIFYING THERAPIES]: HIGH-EFFICACY PREFERRED EARLY ACTIVE DISEASE: OCRELIZUMAB [OCREVUS; ANTI-CD20 B-CELL DEPLETION; OPERA-1+OPERA-2 NEJM 2017 [RRMS]: OCRELIZUMAB 600 mg IV Q6M vs IFN-BETA-1a: ARR 46-47% REDUCTION; CDP 43% REDUCTION; MRI 83% REDUCTION; ORATORIO NEJM 2017 [PPMS]: FIRST APPROVED PPMS THERAPY; CDP AT 12W 32.9% vs 39.3% PLACEBO [HR 0.76; 24% REDUCTION]; FDA 2017 RRMS+PPMS; DOSE 300 mg IV x2 WEEKS APART FIRST DOSE THEN 600 mg Q6M; PML RISK LOW [BELOW 1/10,000]; HEPATITIS B SCREEN; VACCINATIONS UPDATE 4W BEFORE; COVID-19 VACCINE PRIORITY; BREAST CANCER SLIGHT INCREASE SURVEILLANCE]; NATALIZUMAB [TYSABRI; ANTI-ALPHA4 INTEGRIN; BLOCKS LYMPHOCYTE CNS ENTRY; AFFIRM NEJM 2006: ARR 68% REDUCTION; CDP 42% REDUCTION; FDA 2004 WITHDRAWN 2005 [PML] REAPPROVED 2006 REMS; PML [PROGRESSIVE MULTIFOCAL LEUKOENCEPHALOPATHY; JC VIRUS; JC Ab INDEX ABOVE 0.9 HIGH RISK [ABOVE 1:200 JC Ab+ ABOVE 2Y: PML RISK 1/50-100]; ANNUAL SERUM JC Ab STRATIFY; SWITCH IF HIGH RISK]; EXTENDED INTERVAL DOSING [Q6W vs Q4W; REDUCE PML RISK]; DOSE 300 mg IV Q4W; PREGNANCY SAFEST? DATA LIMITED]; OFATUMUMAB [KESIMPTA; ANTI-CD20 SC SELF-INJECT; ASCLEPIOS NEJM 2020: OFATUMUMAB vs TERIFLUNOMIDE: ARR 59% REDUCTION [OFC 0.11 vs 0.22]; FDA 2020 RRMS; DOSE 20 mg SC QW x3 DOSES THEN QM; HOME INJECTION; PML LOWER RISK]; ALEMTUZUMAB [LEMTRADA; ANTI-CD52; LYMPHOCYTE DEPLETION THEN RECONSTITUTION; CARE-MS I NEJM 2012+CARE-MS II: ARR 49-54% vs IFN; CDP REDUCTION; HIGH EFFICACY; MAJOR AUTOIMMUNE SE [THYROID 34%; ITP 2%; GLOMERULONEPHRITIS 0.3%]; IV INFUSION 2 COURSES YEAR 1+2; MONTHLY MONITORING LABS; REMS; RESERVED INADEQUATE RESPONSE OTHER DMTS]; CLADRIBINE [MAVENCLAD; ORAL PURINE NUCLEOSIDE ANALOGUE; CLARITY NEJM 2010: ARR 58% vs PLACEBO; 2-YEAR COURSE THEN 2 DRUG-FREE YEARS; LYMPHOPENIA; CONTRACEPTION; TERATOGENIC; NOT 1ST-LINE MANY CENTERS]; SPMS: SIPONIMOD [MAYZENT; S1P RECEPTOR MODULATOR; EXPAND NEJM 2018 SPMS: CDP AT 3M 26% vs 32% [HR 0.79; 21% REDUCTION] PLACEBO; COGNITIVE SLOWING; FDA 2019; CYP2C9 GENOTYPE REQUIRED [*1/*3 OR *2/*3 MAX 1 mg]; BRADYCARDIA INITIATION; VZV SEROLOGY]; OZANIMOD [ZEPOSIA; S1P; RADIANCE/SUNBEAM RRMS; ALSO UC]; MODERATE EFFICACY: DIMETHYL FUMARATE [TECFIDERA; ORAL; DEFINE NEJM 2012: ARR 53% vs PLACEBO; FDA 2013; 240 mg BID; FLUSHING; GI; PML RARE [LYMPHOPENIA; MONITOR LYMPHOCYTES]; RARE JC Ab+ CASES]; GLATIRAMER ACETATE [COPAXONE; 20 mg SC QD OR 40 mg SC TIW; 30% ARR; INJECT SITE LIPOATROPHY; SAFE PREGNANCY]; INTERFERON BETA [IFN-BETA-1a [AVONEX/REBIF]; IFN-BETA-1b [BETASERON/EXTAVIA]; IM OR SC; 30-60% ARR; FLU-LIKE; INJECTION SITE; LIVER; LOW EFFICACY]; TERIFLUNOMIDE [AUBAGIO; 7-14 mg QD; ORAL; 30-40% ARR; HEPATOTOXIC; TERATOGENIC; CHOLESTYRAMINE WASHOUT]; MONOMETHYL FUMARATE [BAFIERTAM; DIROXIMEL FUMARATE [VUMERITY]; LESS GI]; MITOXANTRONE [CARDIAC TOXICITY; LEUKEMIA; HISTORICAL ONLY] | `text` |  |  |  |
| Multiple Sclerosis: Diagnosis, MRI Criteria, Disease Course Classification, and DMT Selection | MS Management Notes | `ms_mgmt_notes` | MS Management Notes and Neurology/MS Specialist/Ophthalmology/Urology/PT-OT/Pharmacy/Nursing/Social Work/Mental Health/Palliative Care Coordination | `textarea` |  |  |  |

### Multiple Sclerosis — `neurology_multiple_sclerosis_detail_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Multiple Sclerosis — DMTs, Relapse Management, and EDSS Monitoring | MS Classification, McDonald Criteria, and Disease Activity Monitoring | `ms_det_f1` | MS Detailed Evaluation: PATHOPHYSIOLOGY RECAP (T-CELL CD4 MEDIATED AUTOIMMUNE; B-CELL ANTIBODY INVOLVEMENT; MYELIN OLIGODENDROCYTE ATTACK; AXONAL INJURY PROGRESSIVE; REMYELINATION INCOMPLETE; PHENOTYPES (RELAPSING REMITTING RRMS 85 pct: ATTACKS PARTIAL COMPLETE RECOVERY; SECONDARY PROGRESSIVE SPMS: FROM RRMS PROGRESSIVE WORSENING; PRIMARY PROGRESSIVE PPMS 10-15 pct: FROM ONSET PROGRESSIVE; NO RELAPSES; RADIOLOGICALLY ISOLATED SYNDROME RIS: MRI LESIONS NO SYMPTOMS; CLINICALLY ISOLATED SYNDROME CIS: FIRST DEMYELINATING EVENT; MCDONALD CRITERIA 2017 (MRI LESIONS: PERIVENTRICULAR CORTICAL INFRATENTORIAL JUXTACORTICAL SPINAL CORD; DISSEMINATION IN SPACE DIS: OVER 1 LESION 2 DIFFERENT CNS REGIONS; DISSEMINATION IN TIME DIT: NEW T2 LESION OR GADOLINIUM ENHANCING; CSF OLIGOCLONAL BANDS IF CLINICAL UNCERTAIN; VISUAL EVOKED POTENTIALS; DISEASE ACTIVITY MONITORING (MRI BRAIN SPINAL CORD: T2 LESION BURDEN; NEW T2 LESIONS ACTIVITY; GADOLINIUM ENHANCING ACTIVE INFLAMMATION; NO EVIDENCE OF DISEASE ACTIVITY NEDA: NO RELAPSES NO DISABILITY PROGRESSION NO MRI ACTIVITY; EXPANDED DISABILITY STATUS SCALE EDSS (0 NORMAL TO 10 DEATH MS; 0-3.5 AMBULATORY NO ASSISTANCE; 4-5.5 LIMITATION FULL AMBULATION; 6 ASSISTANCE WALKING; 7 WHEELCHAIR; 8 BEDRIDDEN; 9 TOTAL DEPENDENCE; MONITORING EVERY 6-12 MONTHS EDSS; COGNITIVE TESTING SYMBOL DIGIT MODALITIES TEST; NEUROFILAMENT LIGHT NfL BIOMARKER DISEASE ACTIVITY) | `text` |  |  |  |
| Multiple Sclerosis — DMTs, Relapse Management, and EDSS Monitoring | MS Classification, McDonald Criteria, and Disease Activity Monitoring | `ms_det_f2` | High-Efficacy DMTs and Relapse Treatment | `select` |  |  |  |

### Myasthenia Gravis — `neurology_myasthenia_gravis_cf`

Screen: 1 page(s) · 3 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Myasthenia Gravis: Antibody Classification, Therapy, and Myasthenic Crisis Management | Myasthenia Gravis Diagnosis: Antibodies, Electrodiagnosis, and Clinical Classification | `mg_class` | Myasthenia Gravis Diagnosis and Classification: Definition: Autoimmune NMJ Neuromuscular Junction Disorder; Fluctuating Fatigable Weakness; Clinical Features: Ptosis Diplopia Ocular 50% Initial; Bulbar Dysphagia Dysarthria Chewing; Limb Proximal; Respiratory Crisis; Worse With Activity Improves Rest; Antibody Classification: AChR Anti-Acetylcholine Receptor IgG Positive 85% Generalized 50% Ocular; MuSK Anti-Muscle Specific Kinase Positive 40% AChR-Negative; LRP4 Lipoprotein Receptor-Related Protein 4 Rare; Seronegative Negative All; AChR Subtypes: Binding Blocking Modulating; MGFA Classification: Class I Ocular Only; Class II Mild Generalized; IIa Limb IIb Oropharyngeal; Class III Moderate IIIa Limb IIIb Oropharyngeal; Class IV Severe; Class V Crisis Intubation; Electrodiagnostic: Repetitive Nerve Stimulation RNS 3Hz Decrement Above 10%; Single-Fiber EMG SFEMG Most Sensitive 90-95% Jitter; False Negative Ocular Only; Laboratory: AChR Ab; MuSK Ab If AChR Negative; Thymus Imaging CT Chest Thymoma Associated 15% MG; Thymic Hyperplasia Most; Pulmonary Function: FVC NIF Baseline; Tensilon Edrophonium Test Rarely Done Now; Ice Test Ptosis Improvement; Assoc: Thyroid Other Autoimmune Graves Hashimoto; Lung CT Exclude Thymoma; MG Score QMG MGFA Composite MG-ADL | `select` |  |  |  |
| Myasthenia Gravis: Antibody Classification, Therapy, and Myasthenic Crisis Management | Myasthenia Gravis Diagnosis: Antibodies, Electrodiagnosis, and Clinical Classification | `mg_crisis` | Myasthenic Crisis Management and Drug Contraindications | `text` |  |  |  |
| Myasthenia Gravis: Antibody Classification, Therapy, and Myasthenic Crisis Management | MG Treatment: Symptomatic, Immunosuppression, and Novel Complement/FcRn Inhibitors | `mg_treatment` | Myasthenia Gravis Treatment: Symptomatic: Pyridostigmine Mestinon 30-90mg Q3-4H up to 600mg/day; AChE Inhibitor; Not Modify Disease; Better Symptomatic Ocular Limb; Cholinergic SE Diarrhea Cramps Secretions Miosis; Reduce or Stop Crisis; MuSK MG Less Responsive; Immunosuppression First-Line: Prednisone Start Low 10-20mg Increase 5mg Weekly to 60-80mg QD; Initial Transient Worsening Risk Start Hospital; Slow Taper After Remission 6 Months; Target Alternate Day Dosing Long Term Below 20mg QOD; Azathioprine 2-3mg/kg/day Steroid-Sparing: TPMT Testing; Onset 6-12 Months Slow; Mycophenolate 2g/day Steroid-Sparing Faster; Tacrolimus Cyclosporine CsA Rescue; Thymectomy: MGTX Trial Thymectomy Plus Prednisone Superior Prednisone Alone Even Without Thymoma; Generalized AChR Positive Below 60; Not MuSK; Novel Complement Inhibitors AChR Only: Eculizumab Soliris 900mg Weekly 4W then Q2W FDA 2017; REGAIN Trial 3-Year Data Sustained; Ravulizumab Ultomiris 3000mg Q8W Less Frequent; Zilucoplan SQ QD FDA 2023 MSC AChR; ADAPT Trial; FcRn Inhibitors Reduce IgG All Subtypes: Efgartigimod Vyvgart 10mg/kg IV Q1W x4 Repeat Cycle FDA 2021; Rozanolixizumab Rystiggo SQ 600 or 840mg QW x6 FDA 2023; Nipocalimab Q2W; Rituximab Anti-CD20: MuSK MG First-Line Refractory AChR; RITUXiMG; Belimumab BLyS; IVIG PLEX Chronic Maintenance Selected | `select` |  |  |  |
| Myasthenia Gravis: Antibody Classification, Therapy, and Myasthenic Crisis Management | MG Treatment: Symptomatic, Immunosuppression, and Novel Complement/FcRn Inhibitors | `mg_notes_detail` | MG Management Plan and Notes: MGFA Class, AChR or MuSK or Seronegative, QMG MG-ADL Score, Thymus CT Result Thymoma Status, FVC and NIF Baseline, Pyridostigmine Dose and Timing, Prednisone Current Dose, Steroid-Sparing Agent, Complement Inhibitor or FcRn Inhibitor Indication, Thymectomy Status or Plan, Crisis History, Drug Avoidance List Given, Coordination Notes | `textarea` |  |  |  |
| Myasthenia Gravis: Antibody Classification, Therapy, and Myasthenic Crisis Management | MG Management Notes | `mg_mgmt_notes` | MG Management Notes and Neurology Neuromuscular/Pulmonology FVC Monitoring Crisis/ICU Myasthenic Crisis Management/Cardiothoracic Surgery Thymectomy/Pharmacy Pyridostigmine Drug Interactions Avoidance List/Ophthalmology Ptosis Diplopia/Speech Pathology Dysphagia/Nutrition Support/Nursing Education Crisis Recognition Drug Avoidance/Social Work/Coordination Notes | `textarea` |  |  |  |

### NMOSD (AQP4/MOG) — `neurology_neuromyelitis_optica_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| NMOSD/MOGAD — Diagnosis, Attack Treatment, and Prevention | NMOSD Diagnosis and Antibody Subtypes | `nmosd_dx` | NMOSD Diagnosis 2015 Criteria (INTERNATIONAL PANEL 2015; AQP4-IgG positive NMOSD: one core clinical characteristic (optic neuritis; acute myelitis; area postrema syndrome (intractable hiccups/vomiting); acute brainstem syndrome; symptomatic narcolepsy/diencephalic; symptomatic cerebral syndrome); AQP4-IgG SERONEG: two core clinical characteristics + MRI requirements; AQP4-IgG NEGATIVE — TEST FOR MOG-IgG: MOGAD (MOG antibody-associated disease): distinct entity; MOGAD CHARACTERISTICS: more monophasic (some relapsing); cortical encephalitis pattern; ADEM-like (especially children); bilateral optic neuritis (with optic disc edema); longitudinally extensive myelitis; BETTER prognosis than AQP4; IMPORTANT: standard MS DMTs (natalizumab, fingolimod, alemtuzumab) may WORSEN NMOSD; misdiagnosis risk high; SERONEG NMOSD: less severe; consider spinal MS, sarcoid, B12; MRI: longitudinally extensive transverse myelitis (LETM) >= 3 segments on spinal cord MRI; area postrema lesion on brain MRI (highly specific) | `text` |  |  |  |
| NMOSD/MOGAD — Diagnosis, Attack Treatment, and Prevention | NMOSD Diagnosis and Antibody Subtypes | `attack_treatment` | Acute Attack Treatment | `select` |  |  |  |
| NMOSD/MOGAD — Diagnosis, Attack Treatment, and Prevention | Long-Term Relapse Prevention | `maintenance_therapy` | NMOSD Relapse Prevention Therapies (AQP4-IgG POSITIVE NMOSD: all require maintenance therapy; FDA-APPROVED (2019-2020): ECULIZUMAB (Soliris): C5 complement inhibitor; N-MOmentum trial: 94% attack-free vs. 39% placebo; SC injection Q2W after loading; MENINGOCOCCAL VACCINATION REQUIRED (B + C/ACWY) before starting; INEBILIZUMAB (Uplizna): B-cell depleting (anti-CD19); N-MOmentum trial: 73% attack-free vs. 47%; IV infusion Q6 months; SATRALIZUMAB (Enspryng): IL-6 receptor inhibitor; SAkuraSky + SAkuraStar trials: 74% attack-free; SC injection Q4 weeks (loading) then Q8 weeks; RITUXIMAB (not FDA approved but widely used): anti-CD20; B-cell depleting; 375 mg/m2 x4 weekly doses then 1000 mg Q6 months; AZATHIOPRINE: 2-3 mg/kg/day; takes 3+ months to work; steroids as bridge; MYCOPHENOLATE MOFETIL: 2-3 g/day; effective; less monitoring; MOGAD prevention: less clear evidence for FDA-approved agents; rituximab commonly used; consider stopping after 2 years if seronegative | `text` |  |  |  |
| NMOSD/MOGAD — Diagnosis, Attack Treatment, and Prevention | Long-Term Relapse Prevention | `monitoring` | Monitoring and Avoided Therapies | `select` |  |  |  |

### NMOSD / MOG — `neurology_nmosd_cf`

Screen: 1 page(s) · 3 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Neuromyelitis Optica Spectrum Disorder: AQP4 and MOG Antibody Testing, Attacks, and Long-Term Prevention | NMOSD Diagnosis, IPND Criteria, and AQP4/MOG Antibody Testing | `nmo_class` | NMOSD IPND 2015 Criteria: Core Clinical Characteristic: Optic Neuritis; Acute Myelitis; Area Postrema Syndrome Hiccups Nausea Vomiting; Acute Brainstem Syndrome; Symptomatic Narcolepsy NREM Diencephalic Syndrome; Symptomatic Cerebral Syndrome; AQP4-IgG Seropositive: Any Core Clinical + Supportive MRI; AQP4-Seronegative or Unknown: Multiple Cores or 1 Core + MRI; Distinguish MS: LETM Long Extensive Transverse Myelitis Above 3 Segments; Optic Nerve Long Lesion; Area Postrema Lesion; Brain MRI Pattern; Periependymal; MOG-IgG: MOG Antibody Disease MOGAD Distinct from NMOSD AQP4; Monophasic; Better Prognosis; No Complement Inhibitors; Prevention Different; Rituximab MOG Less Effective; IVIG MOGAD; MRI Spinal STIR Above 3 Segments LETM; Optic Nerve Fat-Sat MRI; OCT Retinal Nerve Fiber; Brain AQP4 Periependymal DIENCEPHALON | `select` |  |  |  |
| Neuromyelitis Optica Spectrum Disorder: AQP4 and MOG Antibody Testing, Attacks, and Long-Term Prevention | NMOSD Diagnosis, IPND Criteria, and AQP4/MOG Antibody Testing | `nmo_attacks` | NMOSD Attacks and Acute Management: Attack Frequency 50% Monophasic 50% Relapsing; EDSS Disability Score; Residual Disability Accumulates Each Attack; Optic Neuritis Vision Outcome Moderate-Severe Loss; Transverse Myelitis Bladder Bowel Dysfunction; IVMP High-Dose 1g x5 Days First-Line; Plasma Exchange PLEX 5-7 Sessions Standard After IVMP or If Severe; PLEX Alone If No IVMP; Attack Protocol: IV Methylprednisolone 1g QD x5 Days; Then PLEX 5-7 Exchanges Q2D If Inadequate Response or Severe; Never MS DMT While Awaiting Antibody Result; Steroids Long-Term Bridge Before Preventive Therapy; Recovery 4-8 Weeks; Inpatient Rehab; PT OT; Bladder Management CIC; Bowel; Pain Neuropathic; Spasticity; Fatigue -- ATTACK MANAGEMENT AND DISABILITY: AQP4+ NMOSD ATTACK CHARACTERISTICS: OPTIC NEURITIS [WORSE THAN MS ON; BILATERAL SEQUENTIAL; VISION LOSS SEVERE; LIGHT PERCEPTION ONLY; SLOW PARTIAL RECOVERY; CHIASM INVOLVEMENT; GADOLINIUM ENHANCEMENT]; MYELITIS [LETM; PAIN DYSESTHESIA WEAKNESS BLADDER; BILATERAL SYMMETRIC CORD; GRAY MATTER CENTRAL]; AREA POSTREMA [INTRACTABLE HICCUPS WEEKS; NAUSEA VOMITING; WEIGHT LOSS CACHEXIA; AREA POSTREMA BIOPSY]; ATTACK PROTOCOL: 1ST [IV METHYLPREDNISOLONE 1 g QD x5 DAYS (SOMETIMES 3)]; 2ND [PLASMA EXCHANGE [PLEX; 5-7 SESSIONS EVERY OTHER DAY; START EARLY SEVERE ATTACKS OR IF IVMP PARTIAL RESPONSE; ESPECIALLY SIGHT-THREATENING; MOTOR PARAPLEGIA]; 3RD [IVMP 1g EXTENDED]; RESCUE [RITUXIMAB CASE SERIES]; DISABILITY ACCUMULATION [UNLIKE MS CUMULATIVE; EACH ATTACK LEAVES RESIDUAL; THEREFORE PREVENTION PARAMOUNT; WHEELCHAIR BLIND INCONTINENCE COMMON WITHOUT TREATMENT]; RESIDUAL SYMPTOMS MANAGEMENT: BLADDER [NEUROGENIC BLADDER; CLEAN INTERMITTENT CATHETERIZATION CIC; ANTICHOLINERGIC OXYBUTYNIN; BETA-3 MIRABEGRON; DESMOPRESSIN NOCTURIA]; SPASTICITY [BACLOFEN; TIZANIDINE; DIAZEPAM; INTRATHECAL BACLOFEN SEVERE]; NEUROPATHIC PAIN [GABAPENTIN; PREGABALIN; DULOXETINE; AMITRIPTYLINE]; FATIGUE [MODAFINIL; AMANTADINE; EXERCISE]; DEPRESSION [SSRI; COUNSELING]; REHABILITATION [INPATIENT REHAB ACUTE; OUTPATIENT CONTINUED]; OPHTHALMOLOGY [SERIAL OCT RNFL; VISUAL FIELDS; LOW VISION] | `text` |  |  |  |
| Neuromyelitis Optica Spectrum Disorder: AQP4 and MOG Antibody Testing, Attacks, and Long-Term Prevention | NMOSD Long-Term Prevention: FDA-Approved Biologics and Conventional Therapies | `nmo_treatment` | NMOSD Preventive Therapy: FDA-Approved AQP4+ Biologics: Eculizumab Soliris C5 Inhibitor PREVENT Trial 98% ARR Reduction FDA 2019; Inebilizumab Uplizna CD19 Inhibitor N-MOmentum 73% ARR Reduction FDA 2020; Satralizumab Enspryng IL-6 Receptor Inhibitor SAkuraSky SakuraStar FDA 2020; Ublituximab CD20 2024; Off-Label: Rituximab 1g Q6M Anti-CD20; Mycophenolate 2-3g QD; Azathioprine 2-3mg/kg; Long-Term Oral Steroids Bridge; Avoid MS Therapies Beta-Interferon Natalizumab Fingolimod Alemtuzumab Ozanimod Siponimod NMOSD Worsen; Ozanimod Contraindicated; MOGAD: MMF Azathioprine Rituximab IVIG; No Approved Biologics; IV Tocilizumab Emerging; OCT Monitor; Pregnancy NMOSD High Relapse Risk Postpartum; Eculizumab Satralizumab Pregnancy Data | `select` |  |  |  |
| Neuromyelitis Optica Spectrum Disorder: AQP4 and MOG Antibody Testing, Attacks, and Long-Term Prevention | NMOSD Long-Term Prevention: FDA-Approved Biologics and Conventional Therapies | `nmo_notes_detail` | NMOSD Management Plan and Notes: AQP4-IgG or MOG-IgG Status, Last Attack Date Type Severity, EDSS Score, Current Preventive Therapy, Vaccine History Meningococcal, Attack Rescue Protocol, Ophthalmology OCT Schedule, Bladder Management, Rehabilitation Status, Pregnancy Plan, MS Drug Avoidance Confirmed, Coordination Notes | `textarea` |  |  |  |
| Neuromyelitis Optica Spectrum Disorder: AQP4 and MOG Antibody Testing, Attacks, and Long-Term Prevention | NMOSD Management Notes | `nmo_mgmt_notes` | NMOSD Management Notes and Neurology/Ophthalmology Optic Nerve/Neuro-Ophthalmology/Neuro-Radiology MRI/MS Center/Pharmacy Biologic Rituximab/Infectious Disease Prophylaxis/Urology Neurogenic Bladder/Rehabilitation Inpatient Outpatient/PT OT/Pain Management/Nursing/Social Work/Pregnancy Planning Coordination | `textarea` |  |  |  |

### Neurofibromatosis — `neurology_neurofibromatosis_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Neurofibromatosis NF-1 and NF-2 — Diagnosis, Surveillance, and Treatment | NF-1 Diagnosis and Treatment | `nf1_criteria` | NF-1 NIH Diagnostic Criteria (2 of 7): Cafe-au-Lait Spots >=6 (>5mm Prepubertal, >15mm Postpubertal), Axillary/Inguinal Freckling, >=2 Lisch Nodules, >=2 Neurofibromas or 1 Plexiform, Optic Glioma, Distinctive Osseous Lesion, First-Degree Relative with NF-1; Chromosome 17q11.2 NF1 Gene, Neurofibromin GTPase-Activating Protein (NF-1: AUTOSOMAL DOMINANT; NF1 GENE: chromosome 17q11.2; neurofibromin = RAS-GAP (GTPase activating protein); loss of function = RAS OVERACTIVATION; MOSAICISM in 30-50% de novo; 50% DE NOVO; INCIDENCE: 1 in 3000; NIH CRITERIA: >=2 of 7: 1) CAFE-AU-LAIT (CAL) SPOTS: >=6; >5 mm (prepubertal); >15 mm (postpubertal); 2) NEUROFIBROMAS: >=2 cutaneous/subcutaneous OR 1 PLEXIFORM; 3) AXILLARY/INGUINAL FRECKLING (Crowe sign); 4) OPTIC PATHWAY GLIOMA (OPG): 15-20% of NF-1; usually low-grade pilocytic astrocytoma (LGG); SYMPTOMATIC in 30-50% of those with OPG; vision loss; proptosis; precocious puberty (chiasm); 5) LISCH NODULES: melanocytic iris hamartomas; 90% of adults; slit-lamp; 6) DISTINCTIVE OSSEOUS LESION: sphenoid wing dysplasia; tibial pseudarthrosis; 7) FIRST-DEGREE RELATIVE with NF-1; PLEXIFORM NEUROFIBROMAS: 30-50% of NF-1; can grow rapidly; MPNST (malignant peripheral nerve sheath tumor) transformation in 8-13%; FDG-PET: detect transformation; MPNST: 5-year OS <20%; LEARNING DISABILITY: 30-60%; GLIOMA: FLAIR BRIGHT/UNDEFINED BRIGHT OBJECTS (UBOs) on MRI; no treatment needed; CARDIOVASCULAR: PULMONARY STENOSIS; HYPERTENSION (renal artery stenosis); LEUKEMIA: JMML (juvenile myelomonocytic leukemia); GASTROINTESTINAL STROMAL TUMORS (GIST); PHEOCHROMOCYTOMA (rare) | `text` |  |  |  |
| Neurofibromatosis NF-1 and NF-2 — Diagnosis, Surveillance, and Treatment | NF-1 Diagnosis and Treatment | `nf1_treatment` | NF-1 MEK Inhibitor Selumetinib (Koselugo) FDA 2020 for Pediatric Inoperable Plexiform Neurofibromas, SPRINT Phase II ORR 70%, Optic Pathway Glioma Carboplatin/Vincristine First-Line, and MPNST Surgery plus Radiation | `select` |  |  |  |
| Neurofibromatosis NF-1 and NF-2 — Diagnosis, Surveillance, and Treatment | NF-2 and Schwannomatosis | `nf2_overview` | NF-2 Chromosome 22q12 Merlin/Schwannomin Tumor Suppressor, Bilateral Vestibular Schwannomas Pathognomonic, Manchester Criteria, Hearing Loss Management, and Schwannomatosis SMARCB1/LZTR1 Multiple Schwannomas without VS (NF-2: AUTOSOMAL DOMINANT; NF2 GENE: chromosome 22q12.2; MERLIN (SCHWANNOMIN): tumor suppressor; ERM family (Ezrin-Radixin-Moesin); regulates cell contact inhibition; INCIDENCE: 1 in 25,000-33,000; DE NOVO: 50%; BILATERAL VESTIBULAR SCHWANNOMAS (BVS): PATHOGNOMONIC; MANCHESTER CRITERIA: 1) BVS (any age) = DEFINITE NF-2; 2) FIRST-DEGREE RELATIVE with NF-2 + UNILATERAL VS (<30 years) OR any 2 of: meningioma/schwannoma/glioma/neurofibroma/PS lens opacity; 3) UNILATERAL VS <30 years + any 2 of same; 4) MULTIPLE MENINGIOMAS + unilateral VS OR any 2 of same; CLINICAL FEATURES: BILATERAL VESTIBULAR SCHWANNOMAS: tinnitus; hearing loss; dysequilibrium; PROGRESSIVE BILATERAL SENSORINEURAL HEARING LOSS; MENINGIOMAS: 50-75%; multiple; SPINAL TUMORS: ependymomas (intramedullary); schwannomas; CATARACTS: posterior subcapsular (adolescents; pathognomonic in young); PERIPHERAL NEUROPATHY: polyneuropathy (distinct from schwannomas); FACIAL NERVE PALSY: surgery + natural history; MRI BRAIN with contrast: GADOLINIUM-ENHANCING BILATERAL IAC masses; GENETICS: TRUNCATING MUTATIONS: severe phenotype; MISSENSE: milder; MOSAIC NF-2: mild; age-related; de novo mosaic; SCHWANNOMATOSIS: DISTINCT from NF-2; MULTIPLE SCHWANNOMAS without vestibular schwannomas; SMARCB1 (INI1) gene; LZTR1 gene; chromosome 22q; PAIN dominant presentation; segmental subtype; no BVS; MENINGIOMAS in some (LZTR1) | `text` |  |  |  |
| Neurofibromatosis NF-1 and NF-2 — Diagnosis, Surveillance, and Treatment | NF-2 and Schwannomatosis | `nf2_treatment` | NF-2 Treatment: Surgery vs. Stereotactic Radiosurgery (Gamma Knife) for VS, ABI Auditory Brainstem Implant, Bevacizumab VEGF Inhibitor for Hearing Preservation (NEJM 2009 ORR 57%), and Everolimus mTOR Inhibitor | `select` |  |  |  |

### Neuromuscular — `neuromuscular_disease_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Neuromuscular Disease Evaluation | Neuromuscular Diagnosis | `nmd_type` | Diagnosis Category | `select` |  |  |  |
| Neuromuscular Disease Evaluation | Neuromuscular Diagnosis | `onset_date` | Approximate Symptom Onset Date | `date` |  |  |  |
| Neuromuscular Disease Evaluation | Functional and Respiratory Status | `als_frs` | ALSFRS-R Score (if ALS) | `number` |  |  |  |
| Neuromuscular Disease Evaluation | Functional and Respiratory Status | `fvc_percent` | FVC % predicted (respiratory status) | `number` |  |  |  |
| Neuromuscular Disease Evaluation | Functional and Respiratory Status | `niv_used` | Non-invasive ventilation (BiPAP) in use | `checkbox` |  |  |  |
| Neuromuscular Disease Evaluation | Functional and Respiratory Status | `peg_tube` | PEG/G-tube in place | `checkbox` |  |  |  |
| Neuromuscular Disease Evaluation | Functional and Respiratory Status | `ambulation` | Ambulation Status | `select` |  |  |  |
| Neuromuscular Disease Evaluation | Disease Modifying and Supportive Therapy | `disease_modifying` | Disease Modifying Agents (if applicable) | `textarea` |  |  |  |
| Neuromuscular Disease Evaluation | Disease Modifying and Supportive Therapy | `pt_ot_slp` | PT / OT / SLP referrals in place | `checkbox` |  |  |  |
| Neuromuscular Disease Evaluation | Disease Modifying and Supportive Therapy | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Parkinson Disease — `neurology_parkinsons_disease_cf`

Screen: 1 page(s) · 2 section(s) · 11 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Parkinson Disease: Motor and Non-Motor Management | Clinical Assessment and Disease Stage | `pd_updrs` | MDS-UPDRS Score (Parts I-IV): Part I nonmotor experiences, Part II motor experiences of daily living, Part III motor examination, Part IV motor complications — total score 0-260; Part III ON state target below 30; Hoehn and Yahr stage (1-5); document ON/OFF state during examination | `text` |  |  |  |
| Parkinson Disease: Motor and Non-Motor Management | Clinical Assessment and Disease Stage | `pd_stage` | Hoehn and Yahr Disease Stage | `select` |  |  |  |
| Parkinson Disease: Motor and Non-Motor Management | Clinical Assessment and Disease Stage | `pd_motor_complications` | Motor Complications | `select` |  |  |  |
| Parkinson Disease: Motor and Non-Motor Management | Clinical Assessment and Disease Stage | `pd_falls` | Falls Assessment | `select` |  |  |  |
| Parkinson Disease: Motor and Non-Motor Management | Dopaminergic and Adjunctive Therapy | `pd_levodopa` | Levodopa-Carbidopa Regimen | `select` |  |  |  |
| Parkinson Disease: Motor and Non-Motor Management | Dopaminergic and Adjunctive Therapy | `pd_dopamine_agonist` | Dopamine Agonist | `select` |  |  |  |
| Parkinson Disease: Motor and Non-Motor Management | Dopaminergic and Adjunctive Therapy | `pd_mao_comt` | MAO-B and COMT Inhibitors | `select` |  |  |  |
| Parkinson Disease: Motor and Non-Motor Management | Dopaminergic and Adjunctive Therapy | `pd_dbs` | Deep Brain Stimulation (DBS) Candidacy | `select` |  |  |  |
| Parkinson Disease: Motor and Non-Motor Management | Dopaminergic and Adjunctive Therapy | `pd_nonmotor` | Non-Motor Symptom Management | `select` |  |  |  |
| Parkinson Disease: Motor and Non-Motor Management | Dopaminergic and Adjunctive Therapy | `pd_exercise` | Exercise and Rehabilitation Prescription | `select` |  |  |  |
| Parkinson Disease: Motor and Non-Motor Management | Dopaminergic and Adjunctive Therapy | `pd_notes` | PD Management Notes and Neurology/PT/OT/SLP Care Team Coordination | `textarea` |  |  |  |

### Parkinson Disease — `neurology_parkinson_detail_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Parkinson Disease — Motor and Non-Motor Features, Levodopa Complications, and DBS | Parkinson's Disease Diagnosis, Motor Features, and Dopaminergic Therapies | `pd_det_f1` | Parkinson Disease Evaluation: PATHOPHYSIOLOGY DETAILED (PROGRESSIVE LOSS DOPAMINERGIC NEURONS SUBSTANTIA NIGRA PARS COMPACTA; STRIATAL DOPAMINE DEPLETION; LEWY BODIES ALPHA-SYNUCLEIN AGGREGATES; BRAAK STAGING: CAUDAL TO ROSTRAL PROPAGATION; PRION-LIKE SPREAD; STAGING (STAGE 1 UNILATERAL ONLY; STAGE 2 BILATERAL NO BALANCE; STAGE 3 BILATERAL MILD POSTURAL; STAGE 4 SEVERE NEED ASSISTANCE; STAGE 5 WHEELCHAIR BEDRIDDEN; CARDINAL MOTOR FEATURES TRAP (TREMOR RESTING 4-6 HZ PILL ROLLING; RIGIDITY COGWHEEL LEADPIPE; AKINESIA BRADYKINESIA; POSTURAL INSTABILITY LATE; MOTOR EXAMINATION (REDUCED FACIAL EXPRESSION HYPOMIMIA; HYPOPHONIA SOFT VOICE; MICROGRAPHIA SMALL WRITING; SHUFFLING FESTINATING GAIT; FREEZING EPISODES; PULL TEST RETROPULSION; MOTOR ASYMMETRY EARLY; TREMOR UPPER LIMB REST; LEVODOPA RESPONSIVE CRITERIA; NON-MOTOR FEATURES (HYPOSMIA ANOSMIA: EARLIEST PRODROMAL; REM SLEEP BEHAVIOR DISORDER RBD: ACT OUT DREAMS; CONSTIPATION AUTONOMIC; DEPRESSION ANXIETY; COGNITIVE IMPAIRMENT DEMENTIA; ORTHOSTATIC HYPOTENSION SYNCOPE; URINARY URGENCY FREQUENCY; PAIN; EXCESSIVE DAYTIME SLEEPINESS; NEUROIMAGING (DAT SCAN DOPAMINE TRANSPORTER: STRIATAL REDUCTION PD; DIFFERENTIATES ESSENTIAL TREMOR; NOT DIAGNOSTIC ALONE; MRI TO EXCLUDE STRUCTURAL; GENETIC TESTING SELECTED: LRRK2 GBA SNCA PARKIN PINK1 DJ1) | `text` |  |  |  |
| Parkinson Disease — Motor and Non-Motor Features, Levodopa Complications, and DBS | Parkinson's Disease Diagnosis, Motor Features, and Dopaminergic Therapies | `pd_det_f2` | Dopaminergic Therapy Motor Complications and DBS | `select` |  |  |  |

### Parkinson Disease — `neurology_parkinson_disease_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Parkinson Disease: Diagnosis, Motor and Non-Motor Management, and Advanced Therapies | PD Diagnosis, Staging, and Differential Assessment | `pd_class` | PD Diagnosis: UK Brain Bank Bradykinesia Plus Rigidity or Tremor; Asymmetric Rest Tremor 4-6Hz Pill-Rolling; Postural Instability; Exclusion Criteria: Neuroleptic Before Onset; Multiple Systems Atrophy MSA; PSP Progressive Supranuclear Palsy; CBS; DLB; Biomarker: Alpha-Synuclein SAA CSF Skin Biopsy; DaTscan SPECT Dopamine Transporter; UPDRS MDS; H and Y Staging I-V | `select` |  |  |  |
| Parkinson Disease: Diagnosis, Motor and Non-Motor Management, and Advanced Therapies | PD Diagnosis, Staging, and Differential Assessment | `pd_treatment` | PD Treatment: Levodopa+Carbidopa Gold Standard 25/100mg TID-QID; Motor Fluctuations On-Off Wearing-Off; COMT Entacapone 200mg Each LD Dose Opicapone QD; MAO-B Rasagiline 1mg QD TEMPO Selegiline Safinamide; DA Pramipexole 0.5-1.5mg TID Ropinirole Rotigotine Patch; Apomorphine SQ Rescue; DBS STN or GPi; Amantadine 100mg BID Dyskinesia; Focused Ultrasound Tremor; Exercise Neuroprotective -- PD PHARMACOTHERAPY: LEVODOPA [GOLD STANDARD; DOPAMINE PRECURSOR; MOST EFFECTIVE; CARBIDOPA PREVENTS PERIPHERAL CONVERSION; C/L 25/100 mg; START 25/100 mg TID WITH MEALS; TITRATE BASED RESPONSE; C/L-ER SINEMET CR [LESS SMOOTH; NOT PREFERRED INITIATION]; RYTARY [IPX066; EXTENDED-RELEASE CARBIDOPA-LEVODOPA BEADS; LESS WEARING-OFF; FDA 2015]; MOTOR COMPLICATIONS [LONG-TERM LEVODOPA]: WEARING-OFF [END-OF-DOSE; SHORTER DURATION RESPONSE; INCREASE FREQUENCY; ADD COMT OR MAO-B INHIBITOR]; OFF-TIME [BRADYKINESIA; RIGIDITY; TREMOR RETURN; DYSPHONIA; PAIN; ANXIETY]; DYSKINESIA [PEAK-DOSE CHOREA; INVOLUNTARY MOVEMENTS; REDUCE DOSE; ADD AMANTADINE; DBS]; COMT INHIBITORS [CATECHOL-O-METHYL TRANSFERASE; EXTEND LEVODOPA EFFECT]: ENTACAPONE [COMTAN; 200 mg WITH EACH LEVODOPA DOSE; MAX 8 DOSES/DAY; DIARRHEA ORANGE URINE; AVAILABLE AS STALEVO [C/L/E COMBINATION]]; OPICAPONE [ONGENTYS; 50 mg QD AT BEDTIME; FDA 2020; LONG-ACTING; SIMPLER DOSING]; TOLCAPONE [TASMAR; HEPATOTOXIC; RARELY USED]; MAO-B INHIBITORS [BLOCK DOPAMINE BREAKDOWN; MILD SYMPTOMATIC; POSSIBLE NEUROPROTECTIVE]: RASAGILINE [AZILECT; 1 mg QD; TEMPO ARCH NEUROL 2004: EARLY PD; SELEGILINE METABOLITE SAFER; FEWER TYRAMINE INTERACTIONS]; SELEGILINE [10 mg QD OR 2.5 mg ODT ZELAPAR; AMPHETAMINE METABOLITE]; SAFINAMIDE [XADAGO; 50-100 mg QD; ALSO GLUTAMATE MODULATION; REDUCE OFF-TIME]; DOPAMINE AGONISTS [NON-ERGOT PREFERRED; FIRST-LINE YOUNGER PATIENTS DELAY DYSKINESIA; ERGOT [CABERGOLINE] NOT USED DUE VALVULOPATHY]: PRAMIPEXOLE [MIRAPEX; 0.5-1.5 mg TID; ER 0.375-4.5 mg QD; IMPULSE CONTROL DISORDERS [GAMBLING HYPERSEXUALITY 15%]; EDEMA; SOMNOLENCE; AUGMENTATION IN RLS]; ROPINIROLE [REQUIP; 1-8 mg TID; XL QD; SIMILAR PROFILE]; ROTIGOTINE [NEUPRO; TRANSDERMAL PATCH 2-8 mg/24H; CONTINUOUS DELIVERY; GI LESS; SITE REACTIONS]; APOMORPHINE [APOKYN; DOPAMINE AGONIST SC INJECTION 2-6 mg PRN OFF EPISODES; POWERFUL RESCUE; NAUSEA [TRIMETHOBENZAMIDE PRE-TREAT]; SL FILMS KYNMOBI; CONTINUOUS SC INFUSION]; AMANTADINE [SYMMETREL 100 mg BID-TID; REDUCE DYSKINESIA 70%; GOCOVRI ER 274 mg QD AT BEDTIME [FDA 2017 DYSKINESIA]; OSMOLEX ER; DOPAMINE RELEASE+NMDA ANTAGONIST; ANTICHOLINERGIC SIDE EFFECTS; RENAL DOSE]; DEVICE-AIDED THERAPIES: DBS [DEEP BRAIN STIMULATION; STN [SUBTHALAMIC NUCLEUS] OR GPi [GLOBUS PALLIDUS INTERNUS]; FDA 1997; REDUCE MEDICATION; OFF-TIME; DYSKINESIA; TREMOR; BEST LEVODOPA-RESPONSIVE PATIENTS WITHOUT DEMENTIA; BILATERAL STIMULATION; LEAD PLACEMENT; BATTERY 3-5Y; NEWER RECHARGEABLE; ADAPTIVE DBS EMERGING]; DUOPA [INTESTINAL GEL; LEVODOPA+CARBIDOPA ENTERAL INFUSION; JEJUNUM PEG-J TUBE; CONTINUOUS INFUSION; REDUCE MOTOR FLUCTUATIONS]; FOCUSED ULTRASOUND [INSIGHTEC EXABLATE NEURO; FDA 2016 TREMOR; UNILATERAL THALAMOTOMY; TREMOR 50-70% IMPROVEMENT; NON-INVASIVE; MRI-GUIDED; LIMITATION: BILATERAL RISKY; WINDOW SKULL DENSITY RATIO]; NEUROPROTECTION [UNPROVEN; EXERCISE MOST EVIDENCE: LSVT BIG+LOUD; RESISTANCE TRAINING; DANCE; TAI CHI; NEUROPROTECTIVE SIGNALS PRECLINICAL; VITAMIN C E COENZYME Q10 NO CLINICAL BENEFIT]; NON-MOTOR: DEPRESSION [SSRI/SNRI; PRAMIPEXOLE [ANTI-DEPRESSANT EFFECT]]; DEMENTIA [PDD; RIVASTIGMINE EXELON; DONEPEZIL]; PSYCHOSIS [QUETIAPINE [NO PARKINSONIAN WORSENING]; PIMAVANSERIN [NUPLAZID; FDA 2016; 5-HT2A INVERSE AGONIST]; CLOZAPINE LOW DOSE]; ORTHOSTASIS [MIDODRINE; DROXIDOPA [NORTHERA]]; CONSTIPATION [LUBIPROSTONE; POLYETHYLENE GLYCOL]; SIALORRHEA [GLYCOPYRROLATE; BOTULINUM TOXIN PAROTID]; SLEEP [CLONAZEPAM RBD; MELATONIN] | `text` |  |  |  |
| Parkinson Disease: Diagnosis, Motor and Non-Motor Management, and Advanced Therapies | Parkinson Disease Management Notes | `pd_mgmt_notes` | Parkinson Disease Management Notes and Neurology/Movement Disorders/DBS Team/Speech Therapy LSVT/PT OT/Neuropsychology/Pharmacy/Nursing/Palliative Care Coordination | `textarea` |  |  |  |

### Parkinson Disease — `neurology_parkinson_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Parkinson Disease — Pharmacotherapy and Advanced Therapies | Diagnosis and Drug Classes | `pd_f1` | Parkinson Disease Evaluation: EPIDEMIOLOGY AND PATHOPHYSIOLOGY (SECOND MOST COMMON NEURODEGENERATIVE DISEASE; 1 MILLION US 10 MILLION WORLDWIDE; INCIDENCE INCREASES AGE OVER 60Y; MALE PREDOMINANCE 1.5:1; PATHOLOGY: ALPHA-SYNUCLEIN MISFOLDED PROTEIN LEWY BODIES And LEWY NEURITES; DOPAMINERGIC NEURON LOSS SUBSTANTIA NIGRA PARS COMPACTA; BRAAK STAGING 1-6 Rostrocaudal Spread LB Pathology; STAGE 1-2 Medulla Olfactory Bulb Pre-Motor Symptoms; STAGE 3-4 Midbrain SN Motor Symptoms Appear; STAGE 5-6 Neocortex Dementia; GENETICS: LRRK2 MOST COMMON AD Especially Ashkenazi Jewish North African Arab; PARK7 DJ1 PARK2 PARKIN AR Young-Onset; SNCA Duplication Triplication Familial Lewy; GBA Gene Increased Risk Severe Course; ENVIRONMENTAL: PESTICIDE PARAQUAT ROTENONE MPTP; RURAL LIVING WELL WATER; TOBACCO SMOKING PROTECTIVE Nicotinic ACh Receptor; CAFFEINE PROTECTIVE; CLINICAL FEATURES MOTOR TRAP (TREMOR REST 4-6 Hz Pill-Rolling Classic; Asymmetric Onset; Suppressed By Action Intention; RIGIDITY COGWHEEL Or LEAD-PIPE Passive ROM; AKINESIA BRADYKINESIA Slowness Amplitude Decrement Repetitive Movements; POSTURAL INSTABILITY Late Feature PULL TEST; CARDINAL FEATURES AT LEAST 2 For Dx; SECONDARY MOTOR: MICROGRAPHIA Handwriting Small; HYPOPHONIA Voice Quiet; MASKED FACIES Hypomimia; SHUFFLING GAIT FESTINATION Short Steps Fast; FREEZING OF GAIT FOG Episodes Doorways Narrow Spaces; STOOPED POSTURE; CAMPTOCORMIA Severe Flexion; PRE-MOTOR NON-MOTOR (REM SLEEP BEHAVIOR DISORDER RBD Earliest Marker Acts Out Dreams; HYPOSMIA ANOSMIA Olfactory Loss Early; CONSTIPATION AUTONOMIC; DEPRESSION ANXIETY; DIAGNOSIS CLINICAL MDS CRITERIA 2015; DOPAMINE TRANSPORTER SCAN DATSCAN SPECT Confirms Dopaminergic Loss If Uncertain; MRI BRAIN Rule-Out Other Causes; PARKINSON PLUS SYNDROMES (MULTIPLE SYSTEM ATROPHY MSA Early Autonomic Failure Cerebellar; PROGRESSIVE SUPRANUCLEAR PALSY PSP Vertical Gaze Palsy Falls Early; CORTICOBASAL SYNDROME CBS Alien Limb Apraxia) | `text` |  |  |  |
| Parkinson Disease — Pharmacotherapy and Advanced Therapies | Diagnosis and Drug Classes | `pd_f2` | Drug Classes and Motor Complication Management | `select` |  |  |  |

### Parkinson Disease — `parkinson_disease_cf`

Screen: 1 page(s) · 3 section(s) · 11 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Parkinson Disease Management | Patient & PD Classification | `patientId` | Patient | `typeahead` | Y |  |  |
| Parkinson Disease Management | Patient & PD Classification | `visitDate` | Visit Date | `date` | Y |  |  |
| Parkinson Disease Management | Patient & PD Classification | `provider` | Neurologist (Movement Disorder Specialist) | `typeahead` | Y |  |  |
| Parkinson Disease Management | Patient & PD Classification | `diagnosisDate` | PD Diagnosis Date | `date` |  |  |  |
| Parkinson Disease Management | Patient & PD Classification | `hwStage` | Hoehn & Yahr Stage | `select` | Y |  |  |
| Parkinson Disease Management | Patient & PD Classification | `updrs3` | MDS-UPDRS Part III (Motor) — ON State | `number` |  |  |  |
| Parkinson Disease Management | Motor & Non-Motor Assessment | `motorSymptoms` | Motor Symptoms | `textarea` | Y |  |  |
| Parkinson Disease Management | Motor & Non-Motor Assessment | `motorFluctuations` | Motor Fluctuations / ON-OFF | `textarea` | Y |  |  |
| Parkinson Disease Management | Motor & Non-Motor Assessment | `nonMotor` | Non-Motor Symptoms | `textarea` | Y |  |  |
| Parkinson Disease Management | Medications & Plan | `currentMeds` | Carbidopa-Levodopa Regimen | `textarea` | Y |  |  |
| Parkinson Disease Management | Medications & Plan | `plan` | Assessment & Plan | `textarea` | Y |  |  |

### Parkinson Disease / Movement Disorders — `neurology_movement_disorders_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Parkinson Disease — Medications, DBS, and Atypical Parkinsonism | PD Diagnosis and UPDRS Assessment | `pd_diagnosis` | PD Diagnosis (MDS Criteria 2015; cardinal features: resting tremor 4-6 Hz (pill-rolling), bradykinesia, rigidity, postural instability (late); bradykinesia required for diagnosis; supportive criteria: dopaminergic responsiveness, levodopa-induced dyskinesias, resting tremor, anosmia; exclusion criteria: atypical features (early falls, early dementia, symmetry, early autonomic); DaTscan (dopamine transporter SPECT): differentiates PD from essential tremor (normal DaT) and drug-induced parkinsonism; not needed if clinical diagnosis clear; UPDRS Part III: Motor examination (0-108 score); H&Y staging: I-V; MDS-UPDRS: updated 4-part scale) | `text` |  |  |  |
| Parkinson Disease — Medications, DBS, and Atypical Parkinsonism | PD Diagnosis and UPDRS Assessment | `motor_fluctuations` | Motor Fluctuations and Dyskinesias | `select` |  |  |  |
| Parkinson Disease — Medications, DBS, and Atypical Parkinsonism | DBS and Atypical Parkinsonism | `dbs` | Deep Brain Stimulation (DBS) Criteria (STN-DBS superior to GPi-DBS for levodopa reduction; GPi-DBS: less medication reduction but better dyskinesia control; best candidates: young-onset PD, levodopa-responsive, dyskinesias/motor fluctuations, intact cognition (MoCA >24), minimal psychiatric comorbidity; CONTRA: dementia, depression poorly controlled, unrealistic expectations, brain atrophy, anticoagulation; EARLY-STIM trial: DBS at early motor complications equivalent to advanced disease — may benefit earlier; programming: stimulation parameters titrated; complications: hardware (lead migration, battery depletion); surgical (hemorrhage 1-2%, infection 5%); stimulation (speech, balance, mood) | `text` |  |  |  |
| Parkinson Disease — Medications, DBS, and Atypical Parkinsonism | DBS and Atypical Parkinsonism | `atypical` | Atypical Parkinsonism (PSP, MSA, CBD) | `select` |  |  |  |

### Parkinson's Disease Management — `neurology_parkinsons_management_cf`

Screen: 1 page(s) · 3 section(s) · 19 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Parkinson's Disease Management | Diagnosis and Disease Stage | `pd_diagnosis_type` | Parkinson Disease Subtype | `select` |  |  |  |
| Parkinson's Disease Management | Diagnosis and Disease Stage | `pd_duration` | Disease Duration (years since diagnosis) | `text` |  |  |  |
| Parkinson's Disease Management | Diagnosis and Disease Stage | `pd_hoehn_yahr` | Hoehn and Yahr Stage | `select` |  |  |  |
| Parkinson's Disease Management | Diagnosis and Disease Stage | `pd_dominant_feature` | Dominant Motor Feature | `select` |  |  |  |
| Parkinson's Disease Management | Motor Symptom Assessment | `pd_tremor` | Resting Tremor | `select` |  |  |  |
| Parkinson's Disease Management | Motor Symptom Assessment | `pd_rigidity` | Rigidity | `select` |  |  |  |
| Parkinson's Disease Management | Motor Symptom Assessment | `pd_bradykinesia` | Bradykinesia | `select` |  |  |  |
| Parkinson's Disease Management | Motor Symptom Assessment | `pd_gait_freezing` | Freezing of Gait (FOG) | `select` |  |  |  |
| Parkinson's Disease Management | Motor Symptom Assessment | `pd_falls` | Falls in Past 3 Months | `select` |  |  |  |
| Parkinson's Disease Management | Motor Symptom Assessment | `pd_dyskinesia` | Levodopa-Induced Dyskinesia (LID) | `select` |  |  |  |
| Parkinson's Disease Management | Motor Symptom Assessment | `pd_motor_fluctuations` | Motor Fluctuations (ON/OFF) | `select` |  |  |  |
| Parkinson's Disease Management | Medication Management | `pd_levodopa` | Levodopa/Carbidopa (gold standard dopaminergic therapy) | `select` |  |  |  |
| Parkinson's Disease Management | Medication Management | `pd_da_agonist` | Dopamine Agonist | `select` |  |  |  |
| Parkinson's Disease Management | Medication Management | `pd_mao_b` | MAO-B Inhibitor | `select` |  |  |  |
| Parkinson's Disease Management | Medication Management | `pd_comt_inhibitor` | COMT Inhibitor (extends levodopa effect) | `select` |  |  |  |
| Parkinson's Disease Management | Medication Management | `pd_amantadine` | Amantadine (for dyskinesia or tremor) | `select` |  |  |  |
| Parkinson's Disease Management | Medication Management | `pd_dbs_candidate` | Deep Brain Stimulation (DBS) Candidacy | `select` |  |  |  |
| Parkinson's Disease Management | Medication Management | `pd_non_motor` | Non-Motor Symptoms (constipation, orthostasis, anosmia, REM sleep behavior disorder, cognitive changes, depression, urinary urgency, pain) and management | `textarea` |  |  |  |
| Parkinson's Disease Management | Medication Management | `pd_notes` | Parkinson Disease Management Notes | `textarea` |  |  |  |

### Peripheral Neuropathy — `neurology_peripheral_neuropathy_cf`

Screen: 1 page(s) · 4 section(s) · 23 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Peripheral Neuropathy Evaluation | Symptom Characterization | `pn_distribution` | Neuropathy Distribution | `select` |  |  |  |
| Peripheral Neuropathy Evaluation | Symptom Characterization | `pn_fiber_type` | Fiber Type Affected | `select` |  |  |  |
| Peripheral Neuropathy Evaluation | Symptom Characterization | `pn_onset` | Onset Pattern | `select` |  |  |  |
| Peripheral Neuropathy Evaluation | Symptom Characterization | `pn_pain_character` | Neuropathic Pain Character | `select` |  |  |  |
| Peripheral Neuropathy Evaluation | Symptom Characterization | `pn_weakness` | Weakness Present | `select` |  |  |  |
| Peripheral Neuropathy Evaluation | Symptom Characterization | `pn_autonomic_features` | Autonomic Features (orthostasis, gastroparesis, sweating abnormality, sexual dysfunction) | `textarea` |  |  |  |
| Peripheral Neuropathy Evaluation | Etiology Workup | `pn_primary_cause` | Primary Etiology | `select` |  |  |  |
| Peripheral Neuropathy Evaluation | Etiology Workup | `pn_labs_done` | Laboratory Workup (fasting glucose, HbA1c, B12, TSH, SPEP, CBC, CMP) | `textarea` |  |  |  |
| Peripheral Neuropathy Evaluation | Etiology Workup | `pn_hba1c` | HbA1c (if metabolic cause) | `number` |  |  |  |
| Peripheral Neuropathy Evaluation | Etiology Workup | `pn_b12_level` | Vitamin B12 (pg/mL) | `number` |  |  |  |
| Peripheral Neuropathy Evaluation | Etiology Workup | `pn_spep_result` | SPEP / Immunofixation | `select` |  |  |  |
| Peripheral Neuropathy Evaluation | Etiology Workup | `pn_anti_mog_anti_nf` | Autoantibodies (anti-MAG, anti-ganglioside, if relevant) | `text` |  |  |  |
| Peripheral Neuropathy Evaluation | Electrodiagnostic and Other Testing | `pn_emg_ncs_date` | EMG/NCS Date | `date` |  |  |  |
| Peripheral Neuropathy Evaluation | Electrodiagnostic and Other Testing | `pn_emg_result` | EMG/NCS Result | `select` |  |  |  |
| Peripheral Neuropathy Evaluation | Electrodiagnostic and Other Testing | `pn_skin_biopsy` | Skin Punch Biopsy (small fiber neuropathy) | `select` |  |  |  |
| Peripheral Neuropathy Evaluation | Electrodiagnostic and Other Testing | `pn_genetic_testing` | Genetic Testing (CMT panel) | `select` |  |  |  |
| Peripheral Neuropathy Evaluation | Treatment | `pn_disease_treatment` | Disease-Modifying Treatment | `select` |  |  |  |
| Peripheral Neuropathy Evaluation | Treatment | `pn_pain_agent_1` | First-Line Pain Agent | `select` |  |  |  |
| Peripheral Neuropathy Evaluation | Treatment | `pn_pain_agent_2` | Second-Line or Add-On Agent | `select` |  |  |  |
| Peripheral Neuropathy Evaluation | Treatment | `pn_fall_risk` | Fall Risk Assessment | `select` |  |  |  |
| Peripheral Neuropathy Evaluation | Treatment | `pn_orthotics` | Orthotics / Assistive Devices | `select` |  |  |  |
| Peripheral Neuropathy Evaluation | Treatment | `pn_neurology_referral` | Neurology Referral | `select` |  |  |  |
| Peripheral Neuropathy Evaluation | Treatment | `pn_notes` | Additional Notes | `textarea` |  |  |  |

### Peripheral Neuropathy — `peripheral_neuropathy_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Peripheral Neuropathy Evaluation | Patient & Neuropathy Type | `patientId` | Patient | `typeahead` | Y |  |  |
| Peripheral Neuropathy Evaluation | Patient & Neuropathy Type | `visitDate` | Visit Date | `date` | Y |  |  |
| Peripheral Neuropathy Evaluation | Patient & Neuropathy Type | `provider` | Neurologist / Provider | `typeahead` | Y |  |  |
| Peripheral Neuropathy Evaluation | Patient & Neuropathy Type | `neuropathyType` | Neuropathy Type | `select` | Y |  |  |
| Peripheral Neuropathy Evaluation | Patient & Neuropathy Type | `fiber` | Fiber Type Involvement | `select` | Y |  |  |
| Peripheral Neuropathy Evaluation | Neurological Examination | `sensoryExam` | Sensory Examination | `textarea` | Y |  |  |
| Peripheral Neuropathy Evaluation | Neurological Examination | `motorReflexes` | Motor & Reflexes | `textarea` | Y |  |  |
| Peripheral Neuropathy Evaluation | Neurological Examination | `workup` | Workup | `textarea` | Y |  |  |
| Peripheral Neuropathy Evaluation | Treatment Plan | `plan` | Assessment & Plan | `textarea` | Y |  |  |

### Post-Stroke Rehab — `stroke_rehabilitation_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Post-Stroke Rehabilitation Visit | Patient & Stroke Event | `patientId` | Patient | `typeahead` | Y |  |  |
| Post-Stroke Rehabilitation Visit | Patient & Stroke Event | `visitDate` | Visit Date | `date` | Y |  |  |
| Post-Stroke Rehabilitation Visit | Patient & Stroke Event | `provider` | Provider (Neurologist / Rehab Physician) | `typeahead` | Y |  |  |
| Post-Stroke Rehabilitation Visit | Patient & Stroke Event | `strokeDate` | Stroke Date | `date` | Y |  |  |
| Post-Stroke Rehabilitation Visit | Patient & Stroke Event | `strokeType` | Stroke Type | `select` | Y |  |  |
| Post-Stroke Rehabilitation Visit | Patient & Stroke Event | `strokeLocation` | Stroke Location / Territory | `text` |  |  |  |
| Post-Stroke Rehabilitation Visit | Deficits & Rehabilitation Progress | `nihssAtDischarge` | NIHSS at Discharge | `number` |  |  |  |
| Post-Stroke Rehabilitation Visit | Deficits & Rehabilitation Progress | `nihssToday` | NIHSS Today | `number` |  |  |  |
| Post-Stroke Rehabilitation Visit | Deficits & Rehabilitation Progress | `barthel` | Barthel Index (100 = fully independent) | `number` |  |  |  |
| Post-Stroke Rehabilitation Visit | Deficits & Rehabilitation Progress | `deficitSummary` | Current Deficit Assessment | `textarea` | Y |  |  |
| Post-Stroke Rehabilitation Visit | Deficits & Rehabilitation Progress | `rehabParticipation` | Rehabilitation Participation | `textarea` | Y |  |  |
| Post-Stroke Rehabilitation Visit | Secondary Prevention | `secondaryPrevention` | Secondary Stroke Prevention | `textarea` | Y |  |  |
| Post-Stroke Rehabilitation Visit | Secondary Prevention | `plan` | Plan & Goals | `textarea` | Y |  |  |

### Progressive MS — `neurology_ms_progressive_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Progressive MS — PPMS, SPMS, Disability Monitoring, Treatment | Progressive MS Phenotypes and Disability Assessment | `prog_ms_overview` | PPMS vs. SPMS Phenotypes, McDonald Criteria 2017, and EDSS Disability Scale (PROGRESSIVE MS OVERVIEW: PHENOTYPES: PRIMARY PROGRESSIVE MS (PPMS): progressive disability from onset WITHOUT relapsing-remitting phase; 10-15% of MS; male = female; later onset (40-45 years); SECONDARY PROGRESSIVE MS (SPMS): relapsing course followed by progressive disability accumulation; 50% of RRMS within 10-15 years (historical); now fewer with DMT; ACTIVE SPMS: ongoing relapses or active MRI lesions; INACTIVE SPMS: no relapses/MRI activity; PROGRESSIVE RELAPSING MS (PRMS): now reclassified; CLINICALLY ISOLATED SYNDROME (CIS) to RRMS; McDonald 2017 CRITERIA: dissemination in space (DIS) + dissemination in time (DIT); EXPANDED DISABILITY STATUS SCALE (EDSS): 0-10; 0 = normal neurological exam; 1.0-4.5 = fully ambulatory; 4.5 = limited but can walk 300m without aid; 6.0 = unilateral aid for 100m; 7.0 = wheelchair; 8.0 = bed bound but functional arms; 10.0 = death due to MS; EDSS LIMITATIONS: ordinal; poor sensitivity to upper extremity + cognitive function; COMPOSITE ENDPOINTS: SDMT (Symbol Digit Modalities Test): cognitive processing; 9-HOLE PEG TEST: fine motor; T25FW (Timed 25-Foot Walk): ambulation; CONFIRMED DISABILITY PROGRESSION (CDP): 12-week or 24-week CDP used in trials; 6-MONTH CDP: more durable; MSFC (MS Functional Composite): T25FW + 9HPT + PASAT; MRI MONITORING: new T2 lesions; gadolinium-enhancing lesions; brain atrophy rate (loss >0.5%/year); SPINAL CORD MRI: frequent in progressive MS; OPTICAL COHERENCE TOMOGRAPHY (OCT): retinal nerve fiber layer thickness; biomarker of neurodegeneration; NEUROFILAMENT LIGHT (NfL): serum and CSF; biomarker of axonal damage; elevated in progressive MS | `text` |  |  |  |
| Progressive MS — PPMS, SPMS, Disability Monitoring, Treatment | Progressive MS Phenotypes and Disability Assessment | `prog_ms_risk` | Cerebrospinal Fluid Oligoclonal Bands, Evoked Potentials, and Progressive MS Risk Factors | `select` |  |  |  |
| Progressive MS — PPMS, SPMS, Disability Monitoring, Treatment | Progressive MS Disease-Modifying Therapy | `ocrelizumab_ppms` | Ocrelizumab ORATORIO Trial, PPMS FDA Approval, and Anti-CD20 Mechanism (OCRELIZUMAB (OCREVUS) IN PPMS: FIRST AND ONLY FDA-APPROVED DMT FOR PPMS (2017); MECHANISM: HUMANIZED ANTI-CD20 MONOCLONAL ANTIBODY; depletes B cells (memory B cells; B cell follicles in meninges); spares plasma cells; ORATORIO TRIAL: Phase 3 RCT; PPMS patients; primary endpoint: 12-WEEK CONFIRMED DISABILITY PROGRESSION (CDP); RESULT: 32.9% vs. 39.3% (ocrelizumab vs. placebo) reached primary endpoint; 24% relative risk reduction; SECONDARY ENDPOINTS: T25FW (25-foot walk); HAND DEXTERITY (9HPT); MRI (T2 lesion volume; brain atrophy rate); DOSE: 600 mg IV Q6 months (after initial two 300 mg doses 2 weeks apart); INFUSION REACTIONS: pre-medicate with methylprednisolone + antihistamine; PROGRESSIVE MULTIFOCAL LEUKOENCEPHALOPATHY (PML): very rare; JC virus; no anti-JCV antibody monitoring required (unlike natalizumab); HEPATITIS B REACTIVATION: screen before treatment; CANCER RISK: slight increase in breast cancer observed in trials; annual breast exam; IMMUNIZATION: live vaccines contraindicated; update before starting; OFATUMUMAB (KESIMPTA): FULLY HUMAN ANTI-CD20; SUBCUTANEOUS injection (monthly after loading); ASCLEPIOS I/II: RRMS trials; FDA 2020 for RRMS; being studied in progressive MS; UBLITUXIMAB (BRIUMVI): newer anti-CD20; ULTIMATE I/II trials; FDA 2022 for RRMS; ANTI-CD20 SWITCHING: from rituximab (off-label); to ocrelizumab or ofatumumab; EXTENDED INTERVAL DOSING: investigated; NfL monitoring guides re-dosing | `text` |  |  |  |
| Progressive MS — PPMS, SPMS, Disability Monitoring, Treatment | Progressive MS Disease-Modifying Therapy | `siponimod_btk` | Siponimod EXPAND Trial, BTK Inhibitors, and Neuroprotective Approaches in Progressive MS | `select` |  |  |  |

### Refractory Epilepsy and Surgery — `neurology_epilepsy_refractory_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Drug-Resistant Epilepsy — Surgery, RNS, VNS, Dietary Therapy | Drug-Resistant Epilepsy Evaluation | `dre_overview` | ILAE 2010 DRE Definition, Phase I/II Evaluation Protocol, and Surgical Candidacy (DRUG-RESISTANT EPILEPSY (DRE): ILAE 2010 DEFINITION: failure of adequate trials of 2 tolerated and appropriately chosen and used ANTISEIZURE MEDICATIONS (ASMs) to achieve SUSTAINED SEIZURE FREEDOM; ADEQUATELY TRIED: appropriate drug for seizure type; therapeutic dose; adequate duration; PREVALENCE: 30-40% of epilepsy patients; REFERRAL TO EPILEPSY CENTER: after 2 failed ASMs (not just 2 TRIED — must be adequate); EVALUATION STEP 1 — PHASE I (NON-INVASIVE): VIDEO-EEG MONITORING: 5-10 days inpatient; capture habitual seizures; LOCALIZATION: ictal onset zone (ictal EEG); seizure semiology (video); LESION IDENTIFICATION: MRI BRAIN (1.5T minimum; 3T preferred): high-resolution epilepsy protocol; FLAIR; T1; T2; T2*; DWI; coronal hippocampal views; COMMON LESIONS: HIPPOCAMPAL SCLEROSIS (most common surgically treated); FOCAL CORTICAL DYSPLASIA (FCD); CAVERNOMA; LOW-GRADE GLIOMA; TUBEROUS SCLEROSIS; PET SCAN (interictal FDG-PET): hypometabolism in seizure focus; ICTAL SPECT (SISCOM): injected during seizure; hyperperfusion at onset; MAGNETOENCEPHALOGRAPHY (MEG): spike source localization; maps language/motor cortex; NEUROPSYCHOLOGICAL TESTING: lateralizing deficit; memory; language; FMRI: functional mapping (motor; language); WADA TEST (intracarotid amobarbital): language + memory lateralization before temporal lobe surgery; replaced in part by fMRI; CONCORDANCE OF DATA: ictal EEG + MRI lesion + PET + SPECT + semiology pointing to same zone = high surgical success; DISCORDANT DATA: proceed to Phase II (invasive) | `text` |  |  |  |
| Drug-Resistant Epilepsy — Surgery, RNS, VNS, Dietary Therapy | Drug-Resistant Epilepsy Evaluation | `seeg` | SEEG vs. Subdural Grid/Strip Electrodes, Stereoelectroencephalography, and Resective Surgery Types | `select` |  |  |  |
| Drug-Resistant Epilepsy — Surgery, RNS, VNS, Dietary Therapy | Neuromodulation and Dietary Therapies | `rns_vns` | Responsive Neurostimulation (RNS System), Vagus Nerve Stimulation, and Deep Brain Stimulation for Epilepsy (NEUROMODULATION FOR EPILEPSY: VAGUS NERVE STIMULATION (VNS; Cyberonics/LivaNova): MECHANISM: stimulates left vagus nerve; ascending projections to thalamus + cortex; IMPLANT: pulse generator in chest; spiral electrodes on left vagus nerve; PROGRAMMING: duty cycle (30 sec ON/5 min OFF); RESPONDER RATE: >=50% seizure reduction in 50%; 10% seizure freedom; ONSET: 1-2 years for full response; AUTO-STIMULATION (AspireSR): heart rate increase triggers extra stimulation (ictal tachycardia); SIDE EFFECTS: hoarseness; cough; dyspnea during stimulation; MAGNET SWIPE: acute stimulation for prolonged seizure; VNS INDICATION: DRE not eligible for resective surgery; bilateral or multifocal; DEEP BRAIN STIMULATION (DBS) FOR EPILEPSY: SANTE TRIAL (2010): bilateral thalamic (anterior nuclei) DBS; 5-year results: 69% median seizure reduction; 16% seizure freedom; FDA 2018 for DRE with focal onset; IMPLANT: bilateral lead in anterior nucleus of thalamus; IPG in chest; PROGRAMMING: continuous or cyclic; RESPONSIVE NEUROSTIMULATION (RNS SYSTEM; NeuroPace): CLOSED-LOOP; detects electrographic seizures and DELIVERS STIMULATION in real-time; SENSING ELECTRODES: cortical strips or depth electrodes at seizure focus; STIMULATION GENERATOR: skull-implanted cranial device; PILOCTAL: 29-38% patients achieve 90%+ seizure reduction; No seizure freedom target (palliative); FDA 2013; CONTINUOUS DATA LOGGING: ECOG trends; physician review; INDICATION: mesial temporal OR neocortical DRE with up to 2 foci; NOT suitable for widespread multifocal; PROGRAMMING: detection parameters; stimulation parameters (charge density; amplitude; pulse width; frequency); ALL THREE DEVICES: no specific seizure type preference; DBS/RNS require clean surgical site; regular follow-up; COST AND ACCESS: neuromodulation devices >$30,000 in cost; coverage by payers varying | `text` |  |  |  |
| Drug-Resistant Epilepsy — Surgery, RNS, VNS, Dietary Therapy | Neuromodulation and Dietary Therapies | `ketogenic_diet` | Ketogenic Diet Protocols, Modified Atkins, MCT Diet, Anti-Seizure Mechanism, and Dietary Indications | `select` |  |  |  |

### Restless Legs Syndrome — `restless_legs_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Restless Legs Syndrome Visit | Patient & Diagnosis Criteria | `patientId` | Patient | `typeahead` | Y |  |  |
| Restless Legs Syndrome Visit | Patient & Diagnosis Criteria | `visitDate` | Visit Date | `date` | Y |  |  |
| Restless Legs Syndrome Visit | Patient & Diagnosis Criteria | `provider` | Neurologist / Sleep Medicine / PCP | `typeahead` | Y |  |  |
| Restless Legs Syndrome Visit | Patient & Diagnosis Criteria | `irlssgCriteria` | IRLSSG Diagnostic Criteria Met | `select` | Y |  |  |
| Restless Legs Syndrome Visit | Patient & Diagnosis Criteria | `severity` | IRLS Severity (International RLS Severity Scale) | `select` | Y |  |  |
| Restless Legs Syndrome Visit | Workup & Secondary Causes | `ferritin` | Serum Ferritin (ng/mL) | `number` | Y |  |  |
| Restless Legs Syndrome Visit | Workup & Secondary Causes | `rlsWorkup` | Secondary Cause Workup | `textarea` | Y |  |  |
| Restless Legs Syndrome Visit | Workup & Secondary Causes | `sleepStudy` | Sleep Study / PLMD | `textarea` | Y |  |  |
| Restless Legs Syndrome Visit | Treatment Plan | `plan` | Assessment & Plan | `textarea` | Y |  |  |

### SMA Management — `neurology_sma_management_cf`

Screen: 1 page(s) · 2 section(s) · 7 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Spinal Muscular Atrophy: Genetics, Treatment, and Multidisciplinary Care | Genetics, Classification, and Newborn Screening | `sma_genetics_detail` | SMN1/SMN2 Genetics and SMA Types | `select` |  |  |  |
| Spinal Muscular Atrophy: Genetics, Treatment, and Multidisciplinary Care | Genetics, Classification, and Newborn Screening | `sma_monitoring` | Clinical Assessments — CHOP INTEND (Children Hospital of Philadelphia Infant Test of Neuromuscular Disorders): 0-64; for infants/Type 1/2; HFMSE (Hammersmith Functional Motor Scale Expanded): 0-66; Type 2/3; RULM (Revised Upper Limb Module): 0-37; arm function; 6MWT: ambulatory patients; PUL 2.0: upper limb; spirometry (FVC, MIP, MEP, PCF): Q6-12 months; sleep study for nocturnal hypoventilation; pulse oximetry; videofluoroscopic swallow study; DEXA; scoliosis X-ray (Cobb angle); hip X-ray; feeding questionnaire; QoL measures (PedsQL, WHOQOL); developmental milestones; biomarkers: plasma NfL, SMN protein, phospho-neurofilament heavy chain (pNFH): research; creatinine (muscle mass proxy) | `text` |  |  |  |
| Spinal Muscular Atrophy: Genetics, Treatment, and Multidisciplinary Care | Disease-Modifying Therapies and Multidisciplinary Management | `sma_dmt` | Disease-Modifying Therapies (DMTs) | `select` |  |  |  |
| Spinal Muscular Atrophy: Genetics, Treatment, and Multidisciplinary Care | Disease-Modifying Therapies and Multidisciplinary Management | `sma_combination` | Combination Therapy and Treatment Selection | `select` |  |  |  |
| Spinal Muscular Atrophy: Genetics, Treatment, and Multidisciplinary Care | Disease-Modifying Therapies and Multidisciplinary Management | `sma_respiratory` | Respiratory Management | `select` |  |  |  |
| Spinal Muscular Atrophy: Genetics, Treatment, and Multidisciplinary Care | Disease-Modifying Therapies and Multidisciplinary Management | `sma_multidisciplinary` | Multidisciplinary SMA Care — neuromuscular clinic: neurologist + pulmonologist + PT + OT + SLP + orthopaedic + nutritionist + genetic counselor + social worker + palliative care; orthopedic: scoliosis (posterior spinal fusion if Cobb above 35-40 degrees; timing before FVC below 40%); hip subluxation/dislocation; contractures; adaptive equipment (power wheelchair, orthotics, standing frame, stander); nutrition: feeding tube (NG or PEG/MIC-KEY) for swallowing dysfunction; high-calorie formula; avoid aspiration; GI motility (proton pump inhibitors for GERD); constipation; respiratory fatigue after eating; communication AAC device; psychosocial: school integration (IEP); caregiver support (burnout); transition to adult care; palliative care integration from diagnosis; GOALS OF CARE discussions; advance directive education | `text` |  |  |  |
| Spinal Muscular Atrophy: Genetics, Treatment, and Multidisciplinary Care | Disease-Modifying Therapies and Multidisciplinary Management | `sma_notes` | SMA Management Notes and Neurology/Pulmonology/Orthopaedics/PT/OT/SLP/Nutrition/Genetics Coordination | `textarea` |  |  |  |

### Secondary Headache / Red Flags — `neurology_headache_secondary_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Secondary Headache — Red Flags, Thunderclap, and Workup | SNOOP4 Red Flags and Thunderclap Headache | `snoop4` | SNOOP4 Red Flags | `select` |  |  |  |
| Secondary Headache — Red Flags, Thunderclap, and Workup | SNOOP4 Red Flags and Thunderclap Headache | `iih` | Idiopathic Intracranial Hypertension (IIH; pseudotumor cerebri; obese women childbearing age; papilledema, pulsatile tinnitus, transient visual obscurations, headache; LP opening pressure >25 cmH2O in lateral decubitus (normal); normal CSF cell count/protein; MRI: empty sella, transverse sinus stenosis, optic nerve sheath dilation; treatment: weight loss (5-10% reduces ICP); acetazolamide 500-2000 mg/day (IIHTT trial: superior visual field at 6 months with weight loss + acetazolamide); topiramate alternative (weight loss benefit + headache prevention); LP shunting or optic nerve sheath fenestration for refractory or rapid visual loss) | `text` |  |  |  |
| Secondary Headache — Red Flags, Thunderclap, and Workup | Giant Cell Arteritis and ICP Emergencies | `gca_criteria` | Giant Cell Arteritis (GCA) | `select` |  |  |  |
| Secondary Headache — Red Flags, Thunderclap, and Workup | Giant Cell Arteritis and ICP Emergencies | `meningitis_dx` | Meningitis Workup (bacterial: fever + neck stiffness + altered mentation (Kernig, Brudzinski signs); CT before LP if: focal deficit, papilledema, altered mentation, seizure, HIV, immunocompromised, age >60; if CT needed: do NOT delay — give dexamethasone 10 mg IV + ceftriaxone 2g IV + vancomycin 25 mg/kg IV + ampicillin (if >50 or immunocompromised for Listeria) BEFORE CT; LP: WBC >1000 PMN, glucose <45, protein >200, turbid CSF; organism: Streptococcus pneumoniae most common adults; Neisseria meningitidis young adults; Listeria >50; crypto CSF India ink/Ag in HIV/immunocompromised) | `text` |  |  |  |

### Spinal Cord Injury — `neurology_spinal_cord_injury_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Spinal Cord Injury SCI — Acute Management and Rehabilitation | Classification, Acute Assessment, and Stabilization | `sci_f1` | Spinal Cord Injury Evaluation: EPIDEMIOLOGY (18000 NEW CASES US ANNUALLY; PREVALENCE 294000 PERSONS LIVING WITH SCI; MALE 78 pct; MEAN AGE AT INJURY 43Y INCREASING; CAUSES (VEHICULAR CRASHES 39 pct MOST COMMON; FALLS 31 pct SECOND; VIOLENCE GUNSHOT WOUNDS 14 pct; SPORTS RECREATION 8 pct; MEDICAL SURGICAL 4 pct; CLASSIFICATION ASIA IMPAIRMENT SCALE (AMERICAN SPINAL INJURY ASSOCIATION: AIS A COMPLETE: NO MOTOR SENSORY BELOW INJURY LEVEL; AIS B INCOMPLETE: SENSORY SPARED BUT NO MOTOR; AIS C INCOMPLETE: MOTOR FUNCTION PRESERVED MOST MUSCLES GRADE UNDER 3; AIS D INCOMPLETE: MOST MUSCLES GRADE 3 Or ABOVE; AIS E NORMAL MOTOR AND SENSORY; NEUROLOGICAL LEVEL OF INJURY NLI: MOST CAUDAL SEGMENT WITH NORMAL MOTOR AND SENSORY; SPINAL CORD SYNDROMES (CENTRAL CORD MOST COMMON INCOMPLETE: ARMS WEAKER THAN LEGS; ELDERLY CERVICAL STENOSIS; ANTERIOR CORD SYNDROME: MOTOR LOSS PAIN TEMPERATURE SPARED PROPRIOCEPTION; VASCULAR; BROWN-SEQUARD SYNDROME: IPSILATERAL MOTOR CONTRALATERAL PAIN TEMPERATURE; PENETRATING INJURY TYPICAL; POSTERIOR CORD SYNDROME RARE: PROPRIOCEPTION VIBRATION LOSS MOTOR SPARED; CONUS MEDULLARIS CAUDA EQUINA; ACUTE MANAGEMENT (IMMOBILIZATION CERVICAL COLLAR BACKBOARD; AVOID SECONDARY INJURY HYPOTENSION HYPOXIA; MAINTAIN MAP 85-90 mmHg FIRST 7 DAYS; TARGET SpO2 OVER 95 pct; CT SPINE INITIAL IMAGING; MRI CORD STATUS LIGAMENTOUS INJURY; SURGICAL DECOMPRESSION WITHIN 24H EVIDENCE IMPROVED OUTCOMES) | `text` |  |  |  |
| Spinal Cord Injury SCI — Acute Management and Rehabilitation | Classification, Acute Assessment, and Stabilization | `sci_f2` | Pharmacology, Complications, and Rehabilitation | `select` |  |  |  |

### Status Epilepticus — `neurology_status_epilepticus_cf`

Screen: 1 page(s) · 3 section(s) · 6 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Status Epilepticus — Time-Based Management Protocol | Phase 1: Stabilization (0-5 minutes) | `onset` | Seizure Onset Time (document precisely; generalized convulsive SE = ≥5 minutes continuous OR ≥2 seizures without return to baseline; focal SE ≥10 min; absence SE ≥10-15 min) | `text` |  |  |  |
| Status Epilepticus — Time-Based Management Protocol | Phase 1: Stabilization (0-5 minutes) | `initial_management` | Initial Management (0-5 min: IV/IO access; O2; glucose check + thiamine 100 mg IV; labs: CBC, BMP, LFTs, AED levels, tox screen, lactate; EEG if available; protect airway) | `text` |  |  |  |
| Status Epilepticus — Time-Based Management Protocol | Phase 2: Initial Therapy (5-20 minutes) | `benzo` | First-Line Benzodiazepine (RAMPART/VAREST protocols) | `select` |  |  |  |
| Status Epilepticus — Time-Based Management Protocol | Phase 2: Initial Therapy (5-20 minutes) | `phase2_outcome` | Response to Benzodiazepine | `select` |  |  |  |
| Status Epilepticus — Time-Based Management Protocol | Phase 3: Urgent Therapy (20-40 minutes) — Benzodiazepine Refractory | `second_line` | Second-Line AED (ESETT trial — non-inferior among three) | `select` |  |  |  |
| Status Epilepticus — Time-Based Management Protocol | Phase 3: Urgent Therapy (20-40 minutes) — Benzodiazepine Refractory | `refractory_plan` | Refractory SE Plan (>40 min) | `select` |  |  |  |

### Stroke / TIA — `neurology_stroke_cf`

Screen: 1 page(s) · 3 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Ischemic Stroke and TIA: Acute Management, Etiologic Evaluation, and Secondary Prevention | Stroke Diagnosis: NIHSS, Imaging, ASPECTS, and TOAST Classification | `stroke_class` | Ischemic Stroke and TIA: TOAST Etiologic Classification: Large Artery Atherosclerosis LAA Carotid Vertebral Intracranial Stenosis; Cardioembolism CE AF Thrombus Endocarditis Structural; Small Vessel Lacunar SV Penetrating Artery Hypertension DM; Other Determined OD Dissection Vasculitis Hypercoagulable; Undetermined CU Cryptogenic Including ESUS; NIHSS National Institutes of Health Stroke Scale 0-42; LOC 0-3; Gaze 0-2; Visual 0-3; Facial 0-3; Arm Left Right 0-4 Each; Leg Left Right 0-4 Each; Ataxia 0-2; Sensory 0-2; Language Aphasia 0-3; Dysarthria 0-2; Extinction Inattention 0-2; ASPECTS Alberta Stroke Program Early CT Score 0-10; 10 Normal; Below 7 Poor Outcome Large Infarct; Perfusion CT CTP; DWI MRI Diffusion Restricted; MRA Circle of Willis Vessels; CTA Carotid Arch; ABCD2 TIA Risk Score; Cardiac Monitor 30 Days Occult AF; Hypercoagulable Panel Antiphospholipid APLA; PFO Patent Foramen Ovale Young Stroke Bubble Study TEE; ESUS Embolic Stroke Undetermined Source | `select` |  |  |  |
| Ischemic Stroke and TIA: Acute Management, Etiologic Evaluation, and Secondary Prevention | Stroke Diagnosis: NIHSS, Imaging, ASPECTS, and TOAST Classification | `stroke_acute` | Stroke Acute Management: IV Thrombolysis: Alteplase 0.9mg/kg IV Max 90mg 10% Bolus 90% Infusion 60 Min Within 4.5 Hours Onset; Exclude Hemorrhage Contraindications Prior Stroke 3M ICH; Tenecteplase 0.25mg/kg IV Single Bolus Non-Inferior Alteplase ATTEST-2; Endovascular Thrombectomy EVT: Large Vessel Occlusion ICA M1 M2 Basilar; NIHSS Above 6 ASPECTS Above 6; Within 6 Hours From Onset; Extended 6-24 Hours If Mismatch DEFUSE-3 DAWN Trials; Imaging-Based No Time-Based Modern Standard; Blood Pressure 185/110 Before Lytics 220/120 No Lytics; BP Permissive After EVT Target 140; Aspirin 325mg Within 24H No Lytics; Anticoagulation AF 4-14 Days Post-Stroke; Small Vessel DAPT Aspirin-Clopidogrel 21-90 Days CHANCE POINT; Large Artery DAPT Short Course; Statins High-Intensity; Stroke Unit Care; Rehabilitation PT OT Speech; NIHSS Daily Monitoring; Swallowing Screen; DVT Prophylaxis -- STROKE ACUTE MANAGEMENT: IV THROMBOLYSIS [ALTEPLASE/TENECTEPLASE]: ALTEPLASE [TPA; FDA APPROVED; 0.9 mg/kg IV [MAX 90 mg]; 10% BOLUS FIRST MINUTE; 90% INFUSION OVER 60 MIN; WITHIN 4.5H FROM ONSET [3H FDA; 3-4.5H EXTENDED ECASS III]; WAKE-UP STROKE OR UNKNOWN ONSET: DWI-FLAIR MISMATCH [WAKE-UP ECASS-4]; CONTRAINDICATIONS: HEMORRHAGE ON CT; BP ABOVE 185/110 UNTREATED; INR ABOVE 1.7; HEPARIN ABOVE 48H; PLATELETS BELOW 100K; STROKE OR HEAD TRAUMA ABOVE 3 MONTHS; ACTIVE BLEEDING]; TENECTEPLASE [TNK; 0.25 mg/kg IV [MAX 25 mg] SINGLE BOLUS; NON-INFERIOR ALTEPLASE ATTEST-2 LANCET 2023; SIMPLER SINGLE-BOLUS PREFERRED WORKFLOW LVO]; ENDOVASCULAR THROMBECTOMY [EVT; MECHANICAL CLOT RETRIEVAL]: INDICATIONS [AHA/ASA 2022]: OCCLUSION [PROXIMAL: ICA M1-M2 BASILAR VERTEBRAL]; NIHSS ABOVE 6; ASPECTS ABOVE 6 [BELOW 6 POOR OUTCOMES; RECENT DATA MODEST BENEFIT SOME]; PREMORBID MODIFIED RANKIN SCORE MRS BELOW 2; WINDOW 0-6H [SOLITAIRE MRCLEAN THERAPY DAWN DEFUSE-3]: MRCLEAN [FIRST POSITIVE RCT EVT 2015]; WITHIN 6H [ICA/M1 OCCLUSION; NIHSS ABOVE 2; ASPECTS ABOVE 5]; 6-24H EXTENDED WINDOW [DEFUSE-3: 6-16H MISMATCH [CORE BELOW 70 mL; MISMATCH RATIO ABOVE 1.8]; DAWN: 6-24H [SMALL CORE LARGE CLINICAL DEFICIT]]; BASILAR ARTERY [EVT UP TO 24H; LOWEST OUTCOMES BUT DISMAL NATURAL HISTORY; BEST MRS 0-3]; TECHNIQUE [STENT RETRIEVERS; DIRECT ASPIRATION; COMBINATION; REVASCULARIZATION TICI 2b-3]; BLOOD PRESSURE MANAGEMENT [CRITICAL]: PRE-THROMBOLYSIS [BELOW 185/110 REQUIRED; LABETALOL NICARDIPINE]; NO THROMBOLYSIS NO EVT [ALLOW ABOVE 220/120; PERMISSIVE HYPERTENSION; DO NOT LOWER BELOW 220 FIRST 24H MOST]; POST-EVT SUCCESSFUL REVASCULARIZATION [TARGET BELOW 140 mmHg; REPERFUSION HEMORRHAGE RISK]; SWALLOWING SCREEN [BEFORE ANY ORAL INTAKE; ALL STROKE PATIENTS; NPO ASPIRATION RISK; SLP]; REHABILITATION [EARLY MOBILIZATION 24-48H; PT OT SLP; STROKE UNIT REDUCES MORTALITY] | `text` |  |  |  |
| Ischemic Stroke and TIA: Acute Management, Etiologic Evaluation, and Secondary Prevention | Secondary Stroke Prevention: Antiplatelet, Anticoagulation, and Risk Factor Control | `stroke_prevention` | Secondary Stroke Prevention By Etiology: Non-Cardioembolic Atherosclerotic: Aspirin 81-325mg QD or Clopidogrel 75mg QD; DAPT Aspirin+Clopidogrel 21-90 Days High-Risk TIA Minor Stroke NIHSS Below 3 CHANCE POINT Trials Then Monotherapy; Ticagrelor+Aspirin THALES TIA or Minor Stroke Non-Cardioembolic NIHSS Below 5; Aspirin+Dipyridamole ESPS-2; Statin High-Intensity Atorvastatin 80mg Rosuvastatin 40mg LDL Target Below 70 Below 55 High-Risk; Symptomatic Carotid 70-99% CEA Carotid Endarterectomy Within 2 Weeks; CAS Carotid Angioplasty Stent; Cardioembolic AF: Anticoagulation DOACs: Apixaban Superior Warfarin ARISTOTLE; Rivaroxaban; Dabigatran RE-LY; Edoxaban; Warfarin INR 2-3 Mechanical Valve Rheumatic MS; Start 4-14 Days Depending Stroke Size; PFO Closure Young Stroke Cryptogenic REDUCE CLOSE DEFENSE Trials PFO-Specific Therapy; Hypertension Below 130/80 ACEi+CCB Combination; DM HbA1c Below 7; Smoking Cessation Counseling Varenicline; Alcohol Moderate; Exercise Mediterranean Diet; ASCVD Risk Reduction | `select` |  |  |  |
| Ischemic Stroke and TIA: Acute Management, Etiologic Evaluation, and Secondary Prevention | Secondary Stroke Prevention: Antiplatelet, Anticoagulation, and Risk Factor Control | `stroke_notes_detail` | Stroke Management Plan and Notes: TOAST Etiology, NIHSS Initial and Current, Imaging Modality ASPECTS DWI, Time Last Known Well, IV tPA Given Yes No, EVT Performed TICI Score, Secondary Prevention Regimen Antiplatelet or Anticoag, Statin Dose, BP Target, AF Detection Cardiac Monitor, Carotid Stenosis Revascularization Status, PFO Evaluation, Rehab Level, Driving Restriction, Coordination Notes | `textarea` |  |  |  |
| Ischemic Stroke and TIA: Acute Management, Etiologic Evaluation, and Secondary Prevention | Stroke Management Notes | `stroke_mgmt_notes` | Stroke Management Notes and Vascular Neurology Stroke Specialist/Neuro-Interventional Radiology EVT/Cardiac Monitoring Implantable Loop Recorder/Cardiology AF Structural/Vascular Surgery CEA/Neuro-Radiology MRI CTA/Pharmacy DOAC Statin/Physical Therapy/Occupational Therapy ADL/Speech Language Pathology Swallowing Aphasia/Neuropsychology Cognitive/Social Work Driving Discharge/Coordination Notes | `textarea` |  |  |  |

### Stroke Secondary Prevention — `neurology_stroke_secondary_prevention_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Stroke and TIA — Secondary Prevention | Antithrombotic Strategy by Etiology | `stroke_f1` | Stroke Etiology and Antithrombotic Selection | `select` |  |  |  |
| Stroke and TIA — Secondary Prevention | Antithrombotic Strategy by Etiology | `stroke_f2` | Stroke Risk Factor Modification: BP UNDER 130/80 = Class I most patients (Strongest Modifiable Risk Factor; Thiazide or ACEi First-Line); LIPIDS: High-Intensity Statin (Atorvastatin 80 mg; Rosuvastatin 40 mg); LDL Target Under 70 mg/dL; Consider Ezetimibe or PCSK9i if not at goal; SMOKING: cessation counseling every visit; varenicline; DIABETES: A1c under 7-8% (no aggressive targets = hypoglycemia risk); GLP-1 or SGLT2 for ASCVD benefit; ALCOHOL: under 2 drinks/day; AF RISK FACTOR CONTROL: BP; obesity; alcohol reduction (lifestyle AF modification = 50% reduced burden); ANTIPLATELET THERAPY AFTER CARDIOEMBOLIC: avoid antiplatelet + anticoagulant combined unless mechanical valve or acute coronary syndrome | `text` |  |  |  |
| Stroke and TIA — Secondary Prevention | Carotid Disease and Structural Interventions | `stroke_f3` | CEA vs CAS and PFO Closure | `select` |  |  |  |

### Traumatic Brain Injury — `neurology_traumatic_brain_injury_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Traumatic Brain Injury TBI — Classification, ICP Management, and Outcomes | Classification, Diagnosis, and Acute Assessment | `tbi_f1` | TBI Evaluation: EPIDEMIOLOGY (3.8 MILLION TBI US ANNUALLY; 282000 HOSPITALIZATIONS; 56000 DEATHS; LEADING CAUSE DISABILITY YOUNG ADULTS; CAUSES (FALLS 48 pct MOST COMMON OVERALL; STRUCK BY OBJECT 17 pct; MOTOR VEHICLE CRASHES 20 pct SEVERE TBI; ASSAULT; BLAST INJURY MILITARY; CLASSIFICATION SEVERITY GCS GLASGOW COMA SCALE (MILD TBI CONCUSSION: GCS 13-15; BRIEF LOSS CONSCIOUSNESS UNDER 30 MIN; POST-TRAUMATIC AMNESIA UNDER 24H; NO STRUCTURAL LESION CT; MODERATE: GCS 9-12; LOC 30 MIN TO 24H; CT ABNORMALITY; SEVERE: GCS UNDER 9 Or AFTER RESUSCITATION; STRUCTURAL INJURY CT; PATHOLOGY TYPES (EPIDURAL HEMATOMA EDH: ARTERIAL MIDDLE MENINGEAL ARTERY TEMPORAL; LENS SHAPED CONCAVE CT; LUCID INTERVAL CLASSIC; SUBDURAL HEMATOMA SDH: VENOUS BRIDGING VEINS; CRESCENT SHAPED CT; ELDERLY ANTICOAGULATED; ACUTE CHRONIC; INTRACEREBRAL HEMORRHAGE ICH: PARENCHYMAL HEMORRHAGE CONTUSION; SUBARACHNOID HEMORRHAGE SAH; DIFFUSE AXONAL INJURY DAI: ACCELERATION-DECELERATION ROTATIONAL; MICROHEMORRHAGES CORPUS CALLOSUM; POOR PROGNOSIS; MRI SUPERIOR DETECT DAI; INITIAL MANAGEMENT (ABCDE PRIMARY SURVEY; SECURE AIRWAY GCS UNDER 8; AVOID HYPOTENSION SBP UNDER 90 DOUBLES MORTALITY; AVOID HYPOXIA UNDER 90 pct SpO2; CT HEAD IMMEDIATE; CT ANGIOGRAPHY IF VASCULAR INJURY SUSPECTED; ICP MONITORING SEVERE TBI GCS UNDER 8 ABNORMAL CT) | `text` |  |  |  |
| Traumatic Brain Injury TBI — Classification, ICP Management, and Outcomes | Classification, Diagnosis, and Acute Assessment | `tbi_f2` | ICP Management, Surgery, and Rehabilitation | `select` |  |  |  |

### Vertigo — BPPV / Vestibular Neuritis — `otolaryngology_vertigo_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Vertigo — Differential Diagnosis and Management | HINTS Exam and Central vs. Peripheral | `hints_findings` | HINTS Exam (for continuous vertigo) | `select` |  |  |  |
| Vertigo — Differential Diagnosis and Management | HINTS Exam and Central vs. Peripheral | `bppv` | BPPV — Dix-Hallpike and Epley (Benign Paroxysmal Positional Vertigo; most common cause peripheral vertigo; posterior canal (90%); canaliths; Dix-Hallpike test: positive = latency 2-30s, upbeat-torsional nystagmus toward affected ear, fatigable, brief; Epley canalith repositioning (CRP) 90%+ success; antivert/meclizine NOT recommended for BPPV (slows compensation); supine roll test for horizontal canal BPPV (less common); BBQ roll maneuver for horizontal canal; Semont maneuver alternative to Epley; teach patient self-Epley; resolution usually 1-3 sessions; recurrence 15%/year) | `text` |  |  |  |
| Vertigo — Differential Diagnosis and Management | Vestibular Neuritis and Meniere Disease | `vestibular_neuritis` | Vestibular Neuritis / Labyrinthitis | `select` |  |  |  |

### Wernicke-Korsakoff — `neurology_wernicke_korsakoff_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Wernicke-Korsakoff Syndrome — Thiamine Emergency and Chronic Amnestic Syndrome | Clinical Features, Causes, and Diagnosis | `wks_f1` | Wernicke-Korsakoff Evaluation: THIAMINE VITAMIN B1 PHYSIOLOGY (COFACTOR PYRUVATE DEHYDROGENASE ALPHA-KETOGLUTARATE DEHYDROGENASE TRANSKETOLASE; ESSENTIAL ATP PRODUCTION NERVE CONDUCTION; BODY STORES ONLY 18 DAYS; RAPIDLY DEPLETED STATES; CAUSES OF DEFICIENCY (ALCOHOL USE DISORDER MOST COMMON (POOR DIETARY INTAKE; IMPAIRED ABSORPTION GASTRIC MUCOSAL DAMAGE; IMPAIRED HEPATIC STORAGE; GLUCOSE INCREASES DEMAND WITHOUT THIAMINE; MALNUTRITION POVERTY FOOD INSECURITY; PROLONGED VOMITING: HYPEREMESIS GRAVIDARUM CHEMOTHERAPY GASTROPARESIS; BARIATRIC SURGERY GASTRIC BYPASS BAND; MALABSORPTION CELIAC CROHN SHORT BOWEL; PARENTERAL NUTRITION WITHOUT THIAMINE SUPPLEMENTATION; REFEEDING SYNDROME; HIV AIDS; CHRONIC DIALYSIS; CLINICAL TRIAD WERNICKE ENCEPHALOPATHY WE (ONLY 20-30 pct HAVE CLASSIC TRIAD; 1. ENCEPHALOPATHY: CONFUSION DISORIENTATION DROWSINESS APATHY; 2. OCULOMOTOR DYSFUNCTION: NYSTAGMUS MOST COMMON; LATERAL GAZE PALSY LATERAL RECTUS WEAKNESS; COMPLETE OPHTHALMOPLEGIA; 3. ATAXIA CEREBELLAR: GAIT ATAXIA TRUNCAL; WIDE-BASED GAIT; MRI BRAIN (T2 FLAIR HYPERINTENSITY MEDIAL THALAMI MAMMILLARY BODIES PERIAQUEDUCTAL GRAY; PERIVENTRICULAR REGIONS; MAMMILLARY BODY ATROPHY CLASSIC CHRONIC; THIAMINE BLOOD LEVEL (ERYTHROCYTE TRANSKETOLASE ACTIVITY; PLASMA THIAMINE PYROPHOSPHATE LEVEL; LABS: LOW MCV MACROCYTOSIS ALCOHOL; GLUCOSE LFTs BMP; TREAT BEFORE LABS OR GLUCOSE; EMPIRIC DIAGNOSIS CLINICAL HIGH SUSPICION) | `text` |  |  |  |
| Wernicke-Korsakoff Syndrome — Thiamine Emergency and Chronic Amnestic Syndrome | Clinical Features, Causes, and Diagnosis | `wks_f2` | Treatment and Korsakoff Syndrome | `select` |  |  |  |

## Billing

### A/R Follow-Up — `ar_followup_cf`

Screen: 1 page(s) · 1 section(s) · 13 field(s) · UI LIVE · DB BUILT · tables `CLAIMS`, `PATIENTS`, `PAYERS_MASTER`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Aged Claim | Claim | `claimNumber` | Claim Number | `text` |  |  |  |
| Aged Claim | Claim | `patientName` | Patient | `text` |  |  |  |
| Aged Claim | Claim | `payerName` | Payer | `text` |  |  |  |
| Aged Claim | Claim | `serviceDateFrom` | Service Date | `date` |  |  |  |
| Aged Claim | Claim | `totalCharge` | Total Charge | `number` |  |  |  |
| Aged Claim | Claim | `totalPaid` | Total Paid | `number` |  |  |  |
| Aged Claim | Claim | `balance` | Outstanding Balance | `number` |  |  |  |
| Aged Claim | Claim | `status` | Claim Status | `select` |  |  |  |
| Aged Claim | Claim | `daysInAr` | Days in A/R | `number` |  |  |  |
| Aged Claim | Claim | `agingBucket` | Aging Bucket | `text` |  |  |  |
| Aged Claim | Claim | `recommendedAction` | Recommended Action | `textarea` |  |  |  |
| Aged Claim | Claim | `priority` | Priority | `select` |  |  |  |
| Aged Claim | Claim | `billingNotes` | Billing Notes | `textarea` |  |  |  |

### A/R Work Queue — `ar_management_cf`

Screen: 1 page(s) · 2 section(s) · 10 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Accounts Receivable Work Queue | A/R Item | `patientId` | Patient | `typeahead` | Y |  |  |
| Accounts Receivable Work Queue | A/R Item | `claimId` | Claim ID | `text` | Y |  |  |
| Accounts Receivable Work Queue | A/R Item | `balanceAmount` | Balance Amount ($) | `number` | Y |  |  |
| Accounts Receivable Work Queue | A/R Item | `balanceType` | Balance Type | `select` | Y |  |  |
| Accounts Receivable Work Queue | A/R Item | `arBucket` | A/R Aging Bucket | `select` | Y |  |  |
| Accounts Receivable Work Queue | A/R Item | `priority` | Priority | `select` |  |  |  |
| Accounts Receivable Work Queue | A/R Item | `assignedTo` | Assigned To | `typeahead` |  |  |  |
| Accounts Receivable Work Queue | Follow-up Actions | `nextFollowUpDate` | Next Follow-up Date | `date` | Y |  |  |
| Accounts Receivable Work Queue | Follow-up Actions | `followUpStatus` | Follow-up Status | `select` | Y |  |  |
| Accounts Receivable Work Queue | Follow-up Actions | `arActionNotes` | Action Notes | `textarea` | Y |  |  |

### Appeal Templates — `appeal_templates_cf`

Screen: 1 page(s) · 1 section(s) · 3 field(s) · UI LIVE · DB BUILT

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Appeal Template | Template | `name` | Name | `text` |  | name |  |
| Appeal Template | Template | `category` | Category | `text` |  | category |  |
| Appeal Template | Template | `description` | Description | `textarea` |  | description |  |

### Appeals — `appeals_cf`

Screen: 1 page(s) · 2 section(s) · 19 field(s) · UI LIVE · DB BUILT · tables `APPEALS`, `CLAIMS`, `DENIALS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Appeal | Appeal Details | `id` | Appeal ID | `text` |  |  |  |
| Appeal | Appeal Details | `appealNumber` | Appeal Number | `text` |  |  |  |
| Appeal | Appeal Details | `denialId` | Denial ID | `text` | Y |  |  |
| Appeal | Appeal Details | `claimId` | Claim ID | `text` |  |  |  |
| Appeal | Appeal Details | `appealType` | Appeal Type | `select` | Y |  |  |
| Appeal | Appeal Details | `appealLevel` | Appeal Level | `number` |  |  |  |
| Appeal | Appeal Details | `status` | Status | `select` |  |  |  |
| Appeal | Appeal Details | `deadline` | Filing Deadline | `text` |  |  |  |
| Appeal | Appeal Details | `responseDeadline` | Response Deadline | `text` |  |  |  |
| Appeal | Submission | `submissionMethod` | Submission Method | `select` |  |  |  |
| Appeal | Submission | `submittedAt` | Submitted At | `text` |  |  |  |
| Appeal | Submission | `submittedBy` | Submitted By | `text` |  |  |  |
| Appeal | Submission | `statusDate` | Status Date | `text` |  |  |  |
| Appeal | Submission | `responseDate` | Response Date | `text` |  |  |  |
| Appeal | Submission | `responseNotes` | Response Notes | `textarea` |  |  |  |
| Appeal | Submission | `recoveredAmount` | Recovered Amount | `number` |  |  |  |
| Appeal | Submission | `letterContent` | Letter Content | `textarea` |  |  |  |
| Appeal | Submission | `aiGenerated` | AI Generated | `checkbox` |  |  |  |
| Appeal | Submission | `createdAt` | Created At | `text` |  |  |  |

### Appeals — `appeal_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB BUILT · tables `APPEALS`, `CLAIMS`, `DENIALS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Appeal | Appeal Info | `appealNumber` | Appeal # | `text` |  | appealNumber |  |
| Appeal | Appeal Info | `appealType` | Type | `text` |  | appealType |  |
| Appeal | Appeal Info | `appealLevel` | Level | `text` |  | appealLevel |  |
| Appeal | Appeal Info | `status` | Status | `text` |  | status |  |
| Appeal | Appeal Info | `deadline` | Deadline | `text` |  | deadline |  |
| Appeal | Appeal Info | `submissionMethod` | Submission Method | `text` |  | submissionMethod |  |
| Appeal | Recovery | `recoveredAmount` | Recovered Amount | `text` |  | recoveredAmount |  |
| Appeal | Recovery | `responseDate` | Response Date | `text` |  | responseDate |  |
| Appeal | Appeal Letter & Response | `letterContent` | Appeal Letter | `textarea` |  | letterContent |  |
| Appeal | Appeal Letter & Response | `responseNotes` | Response Notes | `textarea` |  | responseNotes |  |

### Authorizations — `authorization_cf`

Screen: 1 page(s) · 2 section(s) · 11 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `AUTHORIZATIONS`, `AUTH_REQUIRED_RULES`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Authorization | Authorization Info | `authorization_number` | Auth Number | `text` |  | authorization_number |  |
| Authorization | Authorization Info | `service_type` | Service Type | `text` |  | service_type |  |
| Authorization | Authorization Info | `auth_type` | Auth Type | `text` |  | auth_type |  |
| Authorization | Authorization Info | `status` | Status | `text` |  | status |  |
| Authorization | Authorization Info | `start_date` | Start Date | `text` |  | start_date |  |
| Authorization | Authorization Info | `end_date` | End Date | `text` |  | end_date |  |
| Authorization | Units & SLA | `requested_units` | Requested | `text` |  | requested_units |  |
| Authorization | Units & SLA | `approved_units` | Approved | `text` |  | approved_units |  |
| Authorization | Units & SLA | `remaining_units` | Remaining | `text` |  | remaining_units |  |
| Authorization | Units & SLA | `slaRiskLevel` | SLA Risk | `text` |  | slaRiskLevel |  |
| Authorization | Units & SLA | `days_to_expiration` | Days to Expiry | `text` |  | days_to_expiration |  |

### Authorizations — `authorizations_cf`

Screen: 1 page(s) · 3 section(s) · 29 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `AUTHORIZATIONS`, `AUTH_REQUIRED_RULES`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Authorization | Authorization | `id` | Authorization ID | `text` |  |  |  |
| Authorization | Authorization | `authorization_number` | Authorization Number | `text` |  |  |  |
| Authorization | Authorization | `referral_number` | Referral Number | `text` |  |  |  |
| Authorization | Authorization | `patient_id` | Patient ID | `text` | Y |  |  |
| Authorization | Authorization | `practice_id` | Practice ID | `text` | Y |  |  |
| Authorization | Authorization | `payer_id` | Payer ID | `text` |  |  |  |
| Authorization | Authorization | `auth_type` | Auth Type | `select` | Y |  |  |
| Authorization | Authorization | `service_type` | Service Type | `text` |  |  |  |
| Authorization | Authorization | `status` | Status | `select` |  |  |  |
| Authorization | Authorization | `is_expedited` | Expedited Review | `checkbox` |  |  |  |
| Authorization | Dates and Units | `start_date` | Start Date | `text` |  |  |  |
| Authorization | Dates and Units | `end_date` | End Date | `text` |  |  |  |
| Authorization | Dates and Units | `requested_units` | Requested Units | `number` |  |  |  |
| Authorization | Dates and Units | `approved_units` | Approved Units | `number` |  |  |  |
| Authorization | Dates and Units | `units_used` | Units Used | `number` |  |  |  |
| Authorization | Dates and Units | `remaining_units` | Remaining Units | `number` |  |  |  |
| Authorization | Dates and Units | `usage_status` | Usage Status | `text` |  |  |  |
| Authorization | Dates and Units | `days_to_expiration` | Days to Expiration | `number` |  |  |  |
| Authorization | Dates and Units | `expiry_status` | Expiry Status | `text` |  |  |  |
| Authorization | Dates and Units | `monitoring_status` | Monitoring Status | `text` |  |  |  |
| Authorization | SLA | `slaBreached` | SLA Breached | `checkbox` |  |  |  |
| Authorization | SLA | `slaRiskLevel` | SLA Risk Level | `text` |  |  |  |
| Authorization | SLA | `slaDueAt` | SLA Due At | `text` |  |  |  |
| Authorization | SLA | `slaWindowHours` | SLA Window Hours | `number` |  |  |  |
| Authorization | SLA | `appeal_status` | Appeal Status | `text` |  |  |  |
| Authorization | SLA | `notes` | Notes | `textarea` |  |  |  |
| Authorization | SLA | `referring_provider_id` | Referring Provider ID | `text` |  |  |  |
| Authorization | SLA | `created_at` | Created At | `text` |  |  |  |
| Authorization | SLA | `updated_at` | Updated At | `text` |  |  |  |

### Benefit Browser — `eligibility_benefit_browser_cf`

Screen: 3 page(s) · 5 section(s) · 15 field(s) · UI LIVE · DB BUILT · tables `ELIGIBILITY_CHECKS`, `PATIENTS`, `PATIENT_INSURANCES`, `PAYERS_MASTER`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Summary | Coverage Summary | `planName` | Plan name | `text` |  |  |  |
| Summary | Coverage Summary | `groupNumber` | Group number | `text` |  |  |  |
| Summary | Coverage Summary | `memberName` | Member name | `text` |  |  |  |
| Summary | Coverage Summary | `effectiveDate` | Effective date | `date` |  |  |  |
| Summary | Coverage Summary | `coverageActive` | Coverage active | `checkbox` |  |  |  |
| Summary | Coverage Summary | `deductible` | Deductible ($) | `number` |  |  |  |
| Summary | Coverage Summary | `deductibleRemaining` | Deductible remaining ($) | `number` |  |  |  |
| Summary | Coverage Summary | `copay` | Copay ($) | `number` |  |  |  |
| Summary | Authorization Requirements | `coverageInfo.referralRequired` | Referral required | `checkbox` |  |  |  |
| Summary | Authorization Requirements | `coverageInfo.pcpRequired` | PCP required | `checkbox` |  |  |  |
| Summary | Authorization Requirements | `coverageInfo.preAuthRequired` | Pre-auth required | `checkbox` |  |  |  |
| Summary | Authorization Requirements | `coverageInfo.outOfPocketMaxIndividual` | OOP max individual ($) | `number` |  |  |  |
| Deductibles by Category | Deductibles (X12 Service Categories) | `deductibles` | Deductibles | `collection` |  |  |  |
| Copays & Coinsurance | Copays by Service | `copays` | Copays | `collection` |  |  |  |
| Copays & Coinsurance | Coinsurance | `coinsurance` | Coinsurance | `collection` |  |  |  |

### Billing Admin — `billing_admin_cf`

Screen: 5 page(s) · 11 section(s) · 63 field(s) · UI LIVE · DB BUILT · tables `APPOINTMENTS`, `AUDIT_LOG`, `CHARGE_REVIEW_QUEUE`, `CLAIMS`, `CLAIM_LINES`, `CLAIM_STATUS_HISTORY`, `ELIGIBILITY_CHECKS`, `ENCOUNTERS`, `ENCOUNTER_DIAGNOSES`, `ENCOUNTER_NOTES`, `ENCOUNTER_NOTE_AMENDMENTS`, `ENCOUNTER_NOTE_VERSIONS`, `ENCOUNTER_VITALS`, `PATIENT_INSURANCES`, `PAYERS_MASTER`, `PAYER_RULES`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Provider Billing ID Overrides (ECW-BI-11) | Payer/Facility-Scoped Billing ID Model (ECW-BI-11) | `renderingProviderNpi` | Rendering Provider NPI | `text` |  |  |  |
| Provider Billing ID Overrides (ECW-BI-11) | Payer/Facility-Scoped Billing ID Model (ECW-BI-11) | `renderingProviderTaxId` | Rendering Provider Tax ID | `text` |  |  |  |
| Provider Billing ID Overrides (ECW-BI-11) | Payer/Facility-Scoped Billing ID Model (ECW-BI-11) | `payerSpecificId` | Payer-Specific Provider ID | `text` |  |  |  |
| Provider Billing ID Overrides (ECW-BI-11) | Payer/Facility-Scoped Billing ID Model (ECW-BI-11) | `facilityNpi` | Facility NPI (Type 2) | `text` |  |  |  |
| Provider Billing ID Overrides (ECW-BI-11) | Payer/Facility-Scoped Billing ID Model (ECW-BI-11) | `facilityTaxId` | Facility Tax ID | `text` |  |  |  |
| Provider Billing ID Overrides (ECW-BI-11) | Payer/Facility-Scoped Billing ID Model (ECW-BI-11) | `groupNpi` | Group Billing NPI | `text` |  |  |  |
| Provider Billing ID Overrides (ECW-BI-11) | Payer/Facility-Scoped Billing ID Model (ECW-BI-11) | `supervisingNpi` | Supervising Provider NPI | `text` |  |  |  |
| Provider Billing ID Overrides (ECW-BI-11) | Payer/Facility-Scoped Billing ID Model (ECW-BI-11) | `payToNpi` | Pay-To NPI | `text` |  |  |  |
| Provider Billing ID Overrides (ECW-BI-11) | Payer/Facility-Scoped Billing ID Model (ECW-BI-11) | `incidentToStatus` | Incident-To Billing | `select` |  |  |  |
| Guarantor A/R & Statements (ECW-BI-13) | Guarantor Account Receivable (ECW-BI-13) | `guarantorTotalBalance` | Guarantor Total Balance ($) | `number` |  |  |  |
| Guarantor A/R & Statements (ECW-BI-13) | Guarantor Account Receivable (ECW-BI-13) | `guarantorCurrentBalance` | Current (0-30 days) ($) | `number` |  |  |  |
| Guarantor A/R & Statements (ECW-BI-13) | Guarantor Account Receivable (ECW-BI-13) | `guarantorBalance31to60` | 31-60 Days ($) | `number` |  |  |  |
| Guarantor A/R & Statements (ECW-BI-13) | Guarantor Account Receivable (ECW-BI-13) | `guarantorBalance61to90` | 61-90 Days ($) | `number` |  |  |  |
| Guarantor A/R & Statements (ECW-BI-13) | Guarantor Account Receivable (ECW-BI-13) | `guarantorBalance91plus` | 91+ Days ($) | `number` |  |  |  |
| Guarantor A/R & Statements (ECW-BI-13) | Guarantor Account Receivable (ECW-BI-13) | `statementSentDate` | Last Statement Sent | `date` |  |  |  |
| Guarantor A/R & Statements (ECW-BI-13) | Guarantor Account Receivable (ECW-BI-13) | `statementCycle` | Statement Cycle | `select` |  |  |  |
| Guarantor A/R & Statements (ECW-BI-13) | Guarantor Account Receivable (ECW-BI-13) | `collectionStatus` | Collection Status | `select` |  |  |  |
| Guarantor A/R & Statements (ECW-BI-13) | Guarantor Account Receivable (ECW-BI-13) | `paymentPlanAmount` | Payment Plan Monthly Amount ($) | `number` |  |  |  |
| Charge Configuration (ECW-BI-10/14/15) | Place of Service Auto-Derivation (ECW-BI-14) | `placeOfService` | Place of Service Code | `select` |  |  |  |
| Charge Configuration (ECW-BI-10/14/15) | Place of Service Auto-Derivation (ECW-BI-14) | `posAutoDerive` | POS Auto-Derived from Visit Type | `checkbox` |  |  |  |
| Charge Configuration (ECW-BI-10/14/15) | Place of Service Auto-Derivation (ECW-BI-14) | `visitTypeToPos` | Visit Type → POS Mapping | `text` |  |  |  |
| Charge Configuration (ECW-BI-10/14/15) | Visit-Type Price List (ECW-BI-15) | `televisitFee` | Televisit Flat Fee ($) | `number` |  |  |  |
| Charge Configuration (ECW-BI-10/14/15) | Visit-Type Price List (ECW-BI-15) | `conciergeAnnualFee` | Concierge Annual Fee ($) | `number` |  |  |  |
| Charge Configuration (ECW-BI-10/14/15) | Visit-Type Price List (ECW-BI-15) | `noShowFee` | No-Show / Late Cancel Fee ($) | `number` |  |  |  |
| Charge Configuration (ECW-BI-10/14/15) | Visit-Type Price List (ECW-BI-15) | `procedureAdminFee` | Procedure Admin Fee ($) | `number` |  |  |  |
| Charge Configuration (ECW-BI-10/14/15) | Visit-Type Price List (ECW-BI-15) | `pricingNote` | Fee Schedule Notes | `textarea` |  |  |  |
| Charge Configuration (ECW-BI-10/14/15) | Result-Triggered Charge Hook (ECW-BI-10) | `autoChargeOnResult` | Auto-Charge on Lab Result | `checkbox` |  |  |  |
| Charge Configuration (ECW-BI-10/14/15) | Result-Triggered Charge Hook (ECW-BI-10) | `autoChargeCpt` | Auto-Charge CPT Code | `text` |  |  |  |
| Charge Configuration (ECW-BI-10/14/15) | Result-Triggered Charge Hook (ECW-BI-10) | `autoChargeCondition` | Trigger Condition | `select` |  |  |  |
| Charge Configuration (ECW-BI-10/14/15) | Result-Triggered Charge Hook (ECW-BI-10) | `autoChargeNote` | Charge Hook Notes | `textarea` |  |  |  |
| Billing Notes & Sliding Fee (ECW-BI-18/22) | Structured Billing Note (ECW-BI-18) | `billingNoteType` | Note Type | `select` |  |  |  |
| Billing Notes & Sliding Fee (ECW-BI-18/22) | Structured Billing Note (ECW-BI-18) | `billingNoteText` | Billing Note | `textarea` |  |  |  |
| Billing Notes & Sliding Fee (ECW-BI-18/22) | Structured Billing Note (ECW-BI-18) | `billingNoteActionDate` | Follow-Up Action Date | `date` |  |  |  |
| Billing Notes & Sliding Fee (ECW-BI-18/22) | Sliding-Fee Discount Engine (ECW-BI-22) | `slidingFeeEligible` | Sliding Fee Eligible | `checkbox` |  |  |  |
| Billing Notes & Sliding Fee (ECW-BI-18/22) | Sliding-Fee Discount Engine (ECW-BI-22) | `fplPercentage` | Federal Poverty Level (%) | `number` |  |  |  |
| Billing Notes & Sliding Fee (ECW-BI-18/22) | Sliding-Fee Discount Engine (ECW-BI-22) | `householdSize` | Household Size | `number` |  |  |  |
| Billing Notes & Sliding Fee (ECW-BI-18/22) | Sliding-Fee Discount Engine (ECW-BI-22) | `annualHouseholdIncome` | Annual Household Income ($) | `number` |  |  |  |
| Billing Notes & Sliding Fee (ECW-BI-18/22) | Sliding-Fee Discount Engine (ECW-BI-22) | `slidingFeeSchedule` | Fee Schedule Applied | `select` |  |  |  |
| Billing Notes & Sliding Fee (ECW-BI-18/22) | Sliding-Fee Discount Engine (ECW-BI-22) | `discountPercentage` | Discount Applied (%) | `number` |  |  |  |
| Billing Notes & Sliding Fee (ECW-BI-18/22) | Sliding-Fee Discount Engine (ECW-BI-22) | `slidingFeeNote` | Sliding Fee Note | `textarea` |  |  |  |
| Claim Quality & Rules (ECW-BI-25/27/28/29) | Payer vs. Chart Demographics Reconcile (ECW-BI-25) | `payerNameOnFile` | Payer Name on File | `text` |  |  |  |
| Claim Quality & Rules (ECW-BI-25/27/28/29) | Payer vs. Chart Demographics Reconcile (ECW-BI-25) | `payerDobOnFile` | Payer DOB on File | `date` |  |  |  |
| Claim Quality & Rules (ECW-BI-25/27/28/29) | Payer vs. Chart Demographics Reconcile (ECW-BI-25) | `payerMemberId` | Member ID / Policy # | `text` |  |  |  |
| Claim Quality & Rules (ECW-BI-25/27/28/29) | Payer vs. Chart Demographics Reconcile (ECW-BI-25) | `demogMismatchFlags` | Mismatch Flags | `textarea` |  |  |  |
| Claim Quality & Rules (ECW-BI-25/27/28/29) | Payer vs. Chart Demographics Reconcile (ECW-BI-25) | `demogReconcileStatus` | Reconcile Status | `select` |  |  |  |
| Claim Quality & Rules (ECW-BI-25/27/28/29) | Injury Case Claim Data — CMS-1500 Boxes (ECW-BI-27) | `cms1500Box10a` | Box 10a — Employment Related | `select` |  |  |  |
| Claim Quality & Rules (ECW-BI-25/27/28/29) | Injury Case Claim Data — CMS-1500 Boxes (ECW-BI-27) | `cms1500Box10b` | Box 10b — Auto Accident | `select` |  |  |  |
| Claim Quality & Rules (ECW-BI-25/27/28/29) | Injury Case Claim Data — CMS-1500 Boxes (ECW-BI-27) | `cms1500Box10bState` | Box 10b — Accident State | `text` |  |  |  |
| Claim Quality & Rules (ECW-BI-25/27/28/29) | Injury Case Claim Data — CMS-1500 Boxes (ECW-BI-27) | `cms1500Box10c` | Box 10c — Other Accident | `select` |  |  |  |
| Claim Quality & Rules (ECW-BI-25/27/28/29) | Injury Case Claim Data — CMS-1500 Boxes (ECW-BI-27) | `cms1500Box14` | Box 14 — Date of Injury/Illness | `date` |  |  |  |
| Claim Quality & Rules (ECW-BI-25/27/28/29) | Injury Case Claim Data — CMS-1500 Boxes (ECW-BI-27) | `cms1500Box16From` | Box 16 — Unable to Work From | `date` |  |  |  |
| Claim Quality & Rules (ECW-BI-25/27/28/29) | Injury Case Claim Data — CMS-1500 Boxes (ECW-BI-27) | `cms1500Box16To` | Box 16 — Unable to Work To | `date` |  |  |  |
| Claim Quality & Rules (ECW-BI-25/27/28/29) | Injury Case Claim Data — CMS-1500 Boxes (ECW-BI-27) | `cms1500Box18From` | Box 18 — Hospitalization From | `date` |  |  |  |
| Claim Quality & Rules (ECW-BI-25/27/28/29) | Injury Case Claim Data — CMS-1500 Boxes (ECW-BI-27) | `cms1500Box18To` | Box 18 — Hospitalization To | `date` |  |  |  |
| Claim Quality & Rules (ECW-BI-25/27/28/29) | WC Disability Tracking (ECW-BI-28) | `disabilityStatus` | Disability Status | `select` |  |  |  |
| Claim Quality & Rules (ECW-BI-25/27/28/29) | WC Disability Tracking (ECW-BI-28) | `workRestrictions` | Work Restrictions | `textarea` |  |  |  |
| Claim Quality & Rules (ECW-BI-25/27/28/29) | WC Disability Tracking (ECW-BI-28) | `disabilityStartDate` | Disability Start Date | `date` |  |  |  |
| Claim Quality & Rules (ECW-BI-25/27/28/29) | WC Disability Tracking (ECW-BI-28) | `expectedReturnToWork` | Expected RTW Date | `date` |  |  |  |
| Claim Quality & Rules (ECW-BI-25/27/28/29) | WC Disability Tracking (ECW-BI-28) | `disabilityFormCompleted` | Disability Form Completed | `checkbox` |  |  |  |
| Claim Quality & Rules (ECW-BI-25/27/28/29) | ICD → CPT Crosswalk Rules (ECW-BI-29) | `icdCode` | ICD-10 Diagnosis Code | `text` |  |  |  |
| Claim Quality & Rules (ECW-BI-25/27/28/29) | ICD → CPT Crosswalk Rules (ECW-BI-29) | `mappedCptCodes` | Commonly Mapped CPT Codes | `text` |  |  |  |
| Claim Quality & Rules (ECW-BI-25/27/28/29) | ICD → CPT Crosswalk Rules (ECW-BI-29) | `ruleStatus` | Rule Validation Status | `select` |  |  |  |
| Claim Quality & Rules (ECW-BI-25/27/28/29) | ICD → CPT Crosswalk Rules (ECW-BI-29) | `cptRuleNote` | Crosswalk Note | `textarea` |  |  |  |

### Billing Cases — `billing_cases`

Screen: 2 page(s) · 2 section(s) · 16 field(s) · UI LIVE · DB BUILT · tables `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Billing Cases | bcListSection | `bcId` | ID | `text` |  |  |  |
| Billing Cases | bcListSection | `bcPatientId` | Patient ID | `text` |  |  |  |
| Billing Cases | bcListSection | `bcPracticeId` | Practice ID | `text` |  |  |  |
| Billing Cases | bcListSection | `bcCaseLabel` | Case Label | `text` |  |  |  |
| Billing Cases | bcListSection | `bcStatus` | Status | `text` |  |  |  |
| Billing Cases | bcListSection | `bcClaimNumber` | Claim Number | `text` |  |  |  |
| Billing Cases | bcListSection | `bcCaseTypeCode` | Case Type | `text` |  |  |  |
| Billing Cases | bcListSection | `bcDateOfInjury` | Date of Injury | `text` |  |  |  |
| Billing Case Details | Case Information | `bcEditPracticeId` | Practice ID | `text` | Y |  |  |
| Billing Case Details | Case Information | `bcEditPatientId` | Patient ID | `text` | Y |  |  |
| Billing Case Details | Case Information | `bcEditCaseLabel` | Case Label | `text` | Y |  |  |
| Billing Case Details | Case Information | `bcEditCaseTypeId` | Case Type | `text` |  |  |  |
| Billing Case Details | Case Information | `bcEditClaimNumber` | Claim Number | `text` |  |  |  |
| Billing Case Details | Case Information | `bcEditDateOfInjury` | Date of Injury | `date` |  |  |  |
| Billing Case Details | Case Information | `bcEditStatus` | Status | `select` |  |  |  |
| Billing Case Details | Case Information | `bcEditNotes` | Notes | `textarea` |  |  |  |

### Billing Config — `billing_config_cf`

Screen: 2 page(s) · 2 section(s) · 16 field(s) · UI LIVE · DB BUILT · tables `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Visit Type Charge | Charge Mapping | `visitTypeCode` | Visit Type Code | `text` | Y | visitTypeCode |  |
| Visit Type Charge | Charge Mapping | `visitTypeName` | Visit Type Name | `text` |  | visitTypeName |  |
| Visit Type Charge | Charge Mapping | `cptCode` | CPT Code | `text` |  | cptCode |  |
| Visit Type Charge | Charge Mapping | `icd10Default` | Default ICD-10 | `text` |  | icd10Default |  |
| Visit Type Charge | Charge Mapping | `fee` | Fee ($) | `number` |  | fee |  |
| Visit Type Charge | Charge Mapping | `units` | Units | `number` |  | units |  |
| Visit Type Charge | Charge Mapping | `modifiers` | Modifiers | `text` |  | modifiers |  |
| Visit Type Charge | Charge Mapping | `revenueCode` | Revenue Code | `text` |  | revenueCode |  |
| Visit Type Charge | Charge Mapping | `posCode` | POS Code | `text` |  | posCode |  |
| Visit Type Charge | Charge Mapping | `description` | Description | `textarea` |  | description |  |
| Billing Notes | Billing Note | `claimId` | Claim ID | `text` |  | claimId |  |
| Billing Notes | Billing Note | `noteType` | Note Type | `select` |  | noteType |  |
| Billing Notes | Billing Note | `priority` | Priority | `select` |  | priority |  |
| Billing Notes | Billing Note | `noteText` | Note | `textarea` | Y | noteText |  |
| Billing Notes | Billing Note | `resolved` | Resolved | `checkbox` |  | resolved |  |
| Billing Notes | Billing Note | `resolutionNote` | Resolution Note | `textarea` |  | resolutionNote |  |

### Billing Notes — `billing_notes`

Screen: 3 page(s) · 3 section(s) · 15 field(s) · UI LIVE · DB BUILT · tables `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Billing Notes | bnListSection | `bnId` | ID | `text` |  |  |  |
| Billing Notes | bnListSection | `bnClaimId` | Claim ID | `text` |  |  |  |
| Billing Notes | bnListSection | `bnPatientId` | Patient ID | `text` |  |  |  |
| Billing Notes | bnListSection | `bnNoteType` | Note Type | `text` |  |  |  |
| Billing Notes | bnListSection | `bnNoteText` | Note Text | `text` |  |  |  |
| Billing Notes | bnListSection | `bnPriority` | Priority | `text` |  |  |  |
| Billing Notes | bnListSection | `bnResolved` | Resolved | `text` |  |  |  |
| Billing Notes | bnListSection | `bnCreatedBy` | Created By | `text` |  |  |  |
| Billing Note Details | bnEditSection | `bnEditPracticeId` | Practice ID | `text` | Y |  |  |
| Billing Note Details | bnEditSection | `bnEditPatientId` | Patient ID | `text` |  |  |  |
| Billing Note Details | bnEditSection | `bnEditClaimId` | Claim ID | `text` |  |  |  |
| Billing Note Details | bnEditSection | `bnEditNoteType` | Note Type | `select` |  |  |  |
| Billing Note Details | bnEditSection | `bnEditNoteText` | Note Text | `textarea` | Y |  |  |
| Billing Note Details | bnEditSection | `bnEditPriority` | Priority | `select` |  |  |  |
| Resolve Note | bnResolveSection | `bnResolveResolutionNote` | Resolution Note | `textarea` |  |  |  |

### Billing Rules — `billing_rules_cf`

Screen: 1 page(s) · 1 section(s) · 10 field(s) · UI LIVE · DB BUILT · tables `PAYERS_MASTER`, `PAYER_RULES`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Billing Rule | Rule Details | `id` | Rule ID | `text` |  |  |  |
| Billing Rule | Rule Details | `type` | Rule Type | `select` |  |  |  |
| Billing Rule | Rule Details | `cptCode` | CPT Code | `text` |  |  |  |
| Billing Rule | Rule Details | `maxUnits` | Max Units | `number` |  |  |  |
| Billing Rule | Rule Details | `description` | Description | `textarea` |  |  |  |
| Billing Rule | Rule Details | `rationale` | Rationale | `textarea` |  |  |  |
| Billing Rule | Rule Details | `effectiveDate` | Effective Date | `date` |  |  |  |
| Billing Rule | Rule Details | `payerName` | Payer (if payer-specific) | `text` |  |  |  |
| Billing Rule | Rule Details | `timelyFilingDays` | Timely Filing Days | `number` |  |  |  |
| Billing Rule | Rule Details | `modifier` | Modifier | `text` |  |  |  |

### Charge Automation — `charge_capture_cf`

Screen: 2 page(s) · 2 section(s) · 9 field(s) · UI LIVE · DB BUILT

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| ICD�?'CPT Auto-Suggest Rules | Charge Rule | `icdCode` | ICD-10 Code | `text` | Y | icdCode |  |
| ICD�?'CPT Auto-Suggest Rules | Charge Rule | `cptCode` | CPT Code | `text` | Y | cptCode |  |
| ICD�?'CPT Auto-Suggest Rules | Charge Rule | `description` | Description | `text` |  | description |  |
| ICD�?'CPT Auto-Suggest Rules | Charge Rule | `autoSuggest` | Auto-Suggest on Charge Entry | `checkbox` |  | autoSuggest |  |
| ICD�?'CPT Auto-Suggest Rules | Charge Rule | `active` | Active | `checkbox` |  | active |  |
| Controlled Rx Policies | Controlled Substance Policy | `scheduleLevel` | CSA Schedule | `select` | Y | scheduleLevel |  |
| Controlled Rx Policies | Controlled Substance Policy | `faxBanned` | Fax Banned | `checkbox` |  | faxBanned |  |
| Controlled Rx Policies | Controlled Substance Policy | `requiresDeaNumber` | Requires DEA Number | `checkbox` |  | requiresDeaNumber |  |
| Controlled Rx Policies | Controlled Substance Policy | `notes` | Policy Notes | `textarea` |  | notes |  |

### Charge Details — `patient_charge_details_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB BUILT · tables `APPOINTMENTS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Charges | PC / SC Split | `pcCharge` | PC Charge ($) | `number` |  |  |  |
| Charges | PC / SC Split | `scCharge` | SC Charge ($) | `number` |  |  |  |
| Charges | PC / SC Split | `totalCharge` | Total Charge ($) | `computed` |  |  |  |
| Charges | Insurance & Copay | `expectedInsurancePayment` | Expected insurance payment ($) | `number` |  |  |  |
| Charges | Insurance & Copay | `patientResponsibility` | Patient responsibility ($) | `number` |  |  |  |
| Charges | Insurance & Copay | `copayAmount` | Copay amount ($) | `number` |  |  |  |
| Charges | Insurance & Copay | `copayCollected` | Copay collected ($) | `number` |  |  |  |
| Charges | Insurance & Copay | `copayWaived` | Copay waived | `checkbox` |  |  |  |
| Charges | Insurance & Copay | `copayWaivedReason` | Waiver reason | `text` |  |  |  |
| Charges | Write-Off & Notes | `writeOffAmount` | Write-off amount ($) | `number` |  |  |  |
| Charges | Write-Off & Notes | `writeOffReason` | Write-off reason | `text` |  |  |  |
| Charges | Write-Off & Notes | `feeScheduleOverride` | Fee schedule override | `checkbox` |  |  |  |
| Charges | Write-Off & Notes | `overrideReason` | Override reason | `text` |  |  |  |
| Charges | Write-Off & Notes | `statementNote` | Statement note | `text` |  |  |  |

### Charge Entry — `cpt_charge_entry_cf`

Screen: 1 page(s) · 4 section(s) · 22 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| CPT Charge Entry | Visit / Encounter | `patientId` | Patient | `typeahead` | Y |  |  |
| CPT Charge Entry | Visit / Encounter | `encounterId` | Encounter ID | `text` | Y |  |  |
| CPT Charge Entry | Visit / Encounter | `dos2` | Date of Service | `date` | Y |  |  |
| CPT Charge Entry | Visit / Encounter | `renderingProvider` | Rendering Provider | `typeahead` | Y |  |  |
| CPT Charge Entry | Visit / Encounter | `facilityType` | Facility Type | `select` |  |  |  |
| CPT Charge Entry | CPT / Procedure Codes | `cpt1` | CPT Code 1 | `text` | Y |  |  |
| CPT Charge Entry | CPT / Procedure Codes | `cpt1Modifier` | Modifier 1 | `text` |  |  |  |
| CPT Charge Entry | CPT / Procedure Codes | `cpt1Units` | Units | `number` |  |  |  |
| CPT Charge Entry | CPT / Procedure Codes | `cpt2` | CPT Code 2 | `text` |  |  |  |
| CPT Charge Entry | CPT / Procedure Codes | `cpt2Modifier` | Modifier 2 | `text` |  |  |  |
| CPT Charge Entry | CPT / Procedure Codes | `cpt3` | CPT Code 3 | `text` |  |  |  |
| CPT Charge Entry | CPT / Procedure Codes | `cpt3Modifier` | Modifier 3 | `text` |  |  |  |
| CPT Charge Entry | CPT / Procedure Codes | `additionalCPTs` | Additional CPTs / G-Codes | `textarea` |  |  |  |
| CPT Charge Entry | Diagnoses (ICD-10) | `dx1` | Primary Diagnosis (ICD-10) | `text` | Y |  |  |
| CPT Charge Entry | Diagnoses (ICD-10) | `dx2` | Secondary Diagnosis | `text` |  |  |  |
| CPT Charge Entry | Diagnoses (ICD-10) | `dx3` | Third Diagnosis | `text` |  |  |  |
| CPT Charge Entry | Diagnoses (ICD-10) | `dx4` | Fourth Diagnosis | `text` |  |  |  |
| CPT Charge Entry | Billing & Compliance Notes | `e_m_level` | E/M Level Justification | `select` |  |  |  |
| CPT Charge Entry | Billing & Compliance Notes | `timeIfUsed` | Total Time (minutes) — if time-based | `number` |  |  |  |
| CPT Charge Entry | Billing & Compliance Notes | `telehealth95Modifier` | Telehealth: Modifier 95 appended; synchronous AV technology | `checkbox` |  |  |  |
| CPT Charge Entry | Billing & Compliance Notes | `coderNotes` | Coder Notes / Flags | `textarea` |  |  |  |
| CPT Charge Entry | Billing & Compliance Notes | `chargeStatus` | Charge Status | `select` | Y |  |  |

### Charge Master — `charge_master_cf`

Screen: 1 page(s) · 1 section(s) · 8 field(s) · UI LIVE · DB BUILT · tables `CHARGE_MASTER`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| CPT Code | CPT Information | `cptCode` | CPT Code | `text` |  | cptCode |  |
| CPT Code | CPT Information | `modifier` | Modifier | `text` |  | modifier |  |
| CPT Code | CPT Information | `description` | Description | `text` |  | description |  |
| CPT Code | CPT Information | `defaultChargeAmount` | Default Charge | `text` |  | defaultChargeAmount |  |
| CPT Code | CPT Information | `defaultUnits` | Default Units | `text` |  | defaultUnits |  |
| CPT Code | CPT Information | `active` | Active | `text` |  | active |  |
| CPT Code | CPT Information | `effectiveDate` | Effective Date | `text` |  | effectiveDate |  |
| CPT Code | CPT Information | `notes` | Notes | `textarea` |  | notes |  |

### Charge Master — `CHARGE_MASTER`

Screen: 1 page(s) · 1 section(s) · 10 field(s) · UI LIVE · DB BUILT · tables `CHARGE_MASTER`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Fee Schedule Entry | Fee Schedule Entry | `cmId` | Entry ID (read-only) | `text` |  |  |  |
| Fee Schedule Entry | Fee Schedule Entry | `cmPracticeId` | Practice ID (required) | `text` | Y |  |  |
| Fee Schedule Entry | Fee Schedule Entry | `cmCptCode` | CPT/HCPCS Code (required) | `text` | Y |  |  |
| Fee Schedule Entry | Fee Schedule Entry | `cmModifier` | Modifier (optional) | `text` |  |  |  |
| Fee Schedule Entry | Fee Schedule Entry | `cmDescription` | Description | `text` |  |  |  |
| Fee Schedule Entry | Fee Schedule Entry | `cmDefaultChargeAmount` | Default Charge Amount ($) | `text` | Y |  |  |
| Fee Schedule Entry | Fee Schedule Entry | `cmDefaultUnits` | Default Units (integer) | `text` |  |  |  |
| Fee Schedule Entry | Fee Schedule Entry | `cmEffectiveDate` | Effective Date (YYYY-MM-DD) | `text` |  |  |  |
| Fee Schedule Entry | Fee Schedule Entry | `cmActive` | Active | `checkbox` |  |  |  |
| Fee Schedule Entry | Fee Schedule Entry | `cmNotes` | Notes | `textarea` |  |  |  |

### Charge Review — `charge_review_cf`

Screen: 2 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLAIMS`, `CLAIM_LINES`, `CLAIM_STATUS_HISTORY`, `ELIGIBILITY_CHECKS`, `PATIENT_INSURANCES`, `PAYERS_MASTER`, `PAYER_RULES`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Charge Review | Claim Summary | `claimNumber` | Claim # | `text` |  | claimNumber |  |
| Charge Review | Claim Summary | `serviceDateFrom` | Date of Service | `text` |  | serviceDateFrom |  |
| Charge Review | Claim Summary | `status` | Status | `text` |  | status |  |
| Charge Review | Claim Summary | `totalCharge` | Total Charge | `text` |  | totalCharge |  |
| Charge Review | Claim Summary | `balance` | Balance | `text` |  | balance |  |
| Charge Review | Claim Summary | `ediStatus` | EDI Status | `text` |  | ediStatus |  |
| Charge Review | Diagnoses & Notes | `diagnosisCodes` | Diagnosis Codes (ICD-10) | `text` |  | diagnosisCodes |  |
| Charge Review | Diagnoses & Notes | `billingNotes` | Billing Notes | `textarea` |  | billingNotes |  |
| Charge Lines | CPT Codes & Charges | `cptCode` | CPT Code | `text` |  | cptCode |  |
| Charge Lines | CPT Codes & Charges | `description` | Description | `text` |  | description |  |
| Charge Lines | CPT Codes & Charges | `units` | Units | `text` |  | units |  |
| Charge Lines | CPT Codes & Charges | `chargeAmount` | Charge | `text` |  | chargeAmount |  |

### Charge Review — `charge_review_workqueue_cf`

Screen: 0 page(s) · 0 section(s) · 0 field(s) · UI STUB · DB BUILT · tables `CHARGE_REVIEW_QUEUE`, `ENCOUNTERS`

_No fields declared (nav stub)._

### Charge Review — `charge_review_wq_cf`

Screen: 0 page(s) · 0 section(s) · 0 field(s) · UI STUB · DB BUILT · tables `CHARGE_REVIEW_QUEUE`, `ENCOUNTERS`

_No fields declared (nav stub)._

### Charge Review — `CHARGE_REVIEW`

Screen: 1 page(s) · 1 section(s) · 8 field(s) · UI LIVE · DB BUILT · tables `CHARGE_REVIEW_QUEUE`, `ENCOUNTERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Charge Review Item | Charge Review | `crId` | Review Item ID (read-only) | `text` |  |  |  |
| Charge Review Item | Charge Review | `crPracticeId` | Practice ID | `text` |  |  |  |
| Charge Review Item | Charge Review | `crPatientId` | Patient ID | `text` |  |  |  |
| Charge Review Item | Charge Review | `crEncounterId` | Encounter ID | `text` |  |  |  |
| Charge Review Item | Charge Review | `crProcedureCode` | Procedure Code (CPT/HCPCS) | `text` |  |  |  |
| Charge Review Item | Charge Review | `crChargeAmount` | Charge Amount ($) | `text` |  |  |  |
| Charge Review Item | Charge Review | `crStatus` | Status (pending/approved/rejected) | `text` |  |  |  |
| Charge Review Item | Charge Review | `crNote` | Review Note | `textarea` |  |  |  |

### Claim Status Codes — `claim_status_codes_reg_cf`

Screen: 0 page(s) · 0 section(s) · 0 field(s) · UI STUB · DB BUILT · tables `CLAIM_STATUS_CODES`, `PRACTICES`

_No fields declared (nav stub)._
