# CF Tracking — Field-Level Detail (part 29 of 41)

Companion to [PracticeForceOneCFTracking](PracticeForceOneCFTracking). Domains in this part: **Geriatrics**, **Specialty**, **Sports Medicine**.

Every field of every published CF definition in these domains, exactly as the runtime renders it (read live from `/api/form-configurations`). `bind` is the write target when the definition overrides the field id.

## Geriatrics

### Falls Risk Assessment — `geriatrics_falls_risk_cf`

Screen: 1 page(s) · 3 section(s) · 15 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Falls Risk Assessment and Prevention | Fall History | `falls_in_past_year` | Falls in the Past 12 Months | `select` |  |  |  |
| Falls Risk Assessment and Prevention | Fall History | `falls_near_miss` | Near Misses or Unsteadiness | `select` |  |  |  |
| Falls Risk Assessment and Prevention | Fall History | `falls_injury` | Injury from Most Recent Fall | `select` |  |  |  |
| Falls Risk Assessment and Prevention | Fall History | `falls_circumstances` | Fall Circumstances (tripping on object, reaching overhead, at night, from standing, positional) | `textarea` |  |  |  |
| Falls Risk Assessment and Prevention | Functional Assessment Tools | `falls_tug_result` | Timed Up and Go (TUG) Test Result | `select` |  |  |  |
| Falls Risk Assessment and Prevention | Functional Assessment Tools | `falls_gait_observation` | Gait Observation | `select` |  |  |  |
| Falls Risk Assessment and Prevention | Functional Assessment Tools | `falls_4stage_balance` | 4-Stage Balance Test Result | `select` |  |  |  |
| Falls Risk Assessment and Prevention | Functional Assessment Tools | `falls_orthostatic` | Orthostatic Hypotension Assessment | `select` |  |  |  |
| Falls Risk Assessment and Prevention | Modifiable Risk Factors | `falls_polypharmacy` | Polypharmacy and High-Risk Medications | `select` |  |  |  |
| Falls Risk Assessment and Prevention | Modifiable Risk Factors | `falls_vision` | Vision Status | `select` |  |  |  |
| Falls Risk Assessment and Prevention | Modifiable Risk Factors | `falls_vitamin_d` | Vitamin D Status | `select` |  |  |  |
| Falls Risk Assessment and Prevention | Modifiable Risk Factors | `falls_footwear` | Footwear Assessment | `select` |  |  |  |
| Falls Risk Assessment and Prevention | Modifiable Risk Factors | `falls_home_safety` | Home Safety Evaluation | `select` |  |  |  |
| Falls Risk Assessment and Prevention | Modifiable Risk Factors | `falls_physical_therapy` | Physical Therapy / Exercise Program | `select` |  |  |  |
| Falls Risk Assessment and Prevention | Modifiable Risk Factors | `falls_notes` | Falls Risk Assessment Notes and Individualized Prevention Plan | `textarea` |  |  |  |

### Falls and Osteoporosis — `geriatrics_falls_osteoporosis_cf`

Screen: 1 page(s) · 3 section(s) · 11 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Falls Prevention and Osteoporosis Management in Older Adults | Falls Risk Assessment | `falls_history` | Fall History and Risk Stratification | `select` |  |  |  |
| Falls Prevention and Osteoporosis Management in Older Adults | Falls Risk Assessment | `falls_medications` | High-Fall-Risk Medications (Beers Criteria) | `select` |  |  |  |
| Falls Prevention and Osteoporosis Management in Older Adults | Falls Risk Assessment | `falls_physical` | Physical Function Assessment — TUG (Timed Up and Go): have patient rise from chair, walk 3 meters, return, sit; above 12s: high fall risk; above 20s: needs full assistance; 30-Second Chair Stand Test (CST): number of stands from chair without arms in 30s; below age-norm: impaired lower extremity strength; Berg Balance Scale (14 items, 0-56; below 45 = fall risk); gait speed (4-meter walk test; below 0.8 m/s = slow); grip strength (handheld dynamometer; below 27 kg men, 16 kg women: probable sarcopenia by EWGSOP2) | `text` |  |  |  |
| Falls Prevention and Osteoporosis Management in Older Adults | Osteoporosis Diagnosis and Treatment Decision | `osteoporosis_dexa` | DXA Findings and T-Score Classification | `select` |  |  |  |
| Falls Prevention and Osteoporosis Management in Older Adults | Osteoporosis Diagnosis and Treatment Decision | `osteoporosis_frax` | FRAX Score and Secondary Causes — FRAX 10-year probability of major osteoporotic fracture (MOF) and hip fracture; at or above 20% MOF or at or above 3% hip: treatment threshold; secondary causes: hyperparathyroidism (PTH, calcium); hyperthyroidism (TSH); vitamin D deficiency (25-OH-D); MGUS/myeloma (SPEP); celiac disease (tTG-IgA; malabsorption); Cushings (24h urine cortisol if suspected); hypogonadism (testosterone/estradiol); inflammatory disease on steroids; medications: chronic GCS, anticonvulsants (enzyme-inducing), heparin, aromatase inhibitors, GnRH agonists, PPIs (weak association) | `text` |  |  |  |
| Falls Prevention and Osteoporosis Management in Older Adults | Osteoporosis Diagnosis and Treatment Decision | `osteoporosis_labs` | Bone Turnover Markers (BTM) — CTX-1 (C-terminal telopeptide of type I collagen): resorption marker; P1NP (procollagen type 1 N-terminal propeptide): formation marker; baseline before therapy; BTMs guide treatment response and adherence monitoring; on bisphosphonates: CTX falls 50-80% within 3-6 months (confirm adherence/absorption if not); on teriparatide: P1NP rises within 1-3 months | `text` |  |  |  |
| Falls Prevention and Osteoporosis Management in Older Adults | Pharmacotherapy for Osteoporosis | `osteoporosis_bisphosphonate` | Bisphosphonates (First-Line Antiresorptive) | `select` |  |  |  |
| Falls Prevention and Osteoporosis Management in Older Adults | Pharmacotherapy for Osteoporosis | `osteoporosis_denosumab` | Denosumab (Prolia) — Anti-RANKL | `select` |  |  |  |
| Falls Prevention and Osteoporosis Management in Older Adults | Pharmacotherapy for Osteoporosis | `osteoporosis_anabolic` | Anabolic Therapy for Very High-Risk Osteoporosis | `select` |  |  |  |
| Falls Prevention and Osteoporosis Management in Older Adults | Pharmacotherapy for Osteoporosis | `osteoporosis_holiday` | Bisphosphonate Drug Holiday | `select` |  |  |  |
| Falls Prevention and Osteoporosis Management in Older Adults | Pharmacotherapy for Osteoporosis | `osteoporosis_notes` | Falls and Osteoporosis Notes and Geriatrics/Physical Therapy/Endocrinology/Orthopedics Coordination | `textarea` |  |  |  |

### Frailty and Falls — `geriatrics_frailty_falls_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Frailty and Falls Prevention — Assessment, Polypharmacy, and Multidisciplinary Intervention | Frailty Assessment, Sarcopenia, and Falls Risk | `frail_f1` | Frailty Falls Evaluation: FRAILTY DEFINITION (VULNERABILITY PHYSIOLOGIC STRESSORS; REDUCED RESERVE CAPACITY; DISABILITY HOSPITALIZATION DEATH RISK; DISTINCT FROM DISABILITY COMORBIDITY THOUGH OVERLAP; FRIED PHENOTYPE CRITERIA (1 WEIGHT LOSS UNINTENTIONAL OVER 10 LBS YEAR; 2 EXHAUSTION SELF-REPORT; 3 WEAKNESS GRIP STRENGTH BY SEX BMI; 4 SLOWNESS GAIT SPEED UNDER 0.8 m/s; 5 LOW PHYSICAL ACTIVITY; PRE-FRAIL 1-2 CRITERIA; FRAIL 3 OR MORE CRITERIA; FRAILTY INDEX (ACCUMULATION DEFICITS; OVER 36 DEFICITS POSSIBLE; RATIO DEFICITS TO TOTAL; OVER 0.25 FRAIL; MORE COMPREHENSIVE; SARCOPENIA (MUSCLE MASS STRENGTH FUNCTION; SARCOPENIA CRITERIA EWGSOP2: LOW GRIP STRENGTH PRIMARY; PLUS LOW MUSCLE MASS; PLUS IMPAIRED PHYSICAL PERFORMANCE; DEXA SCAN MUSCLE MASS; BIA BIOIMPEDANCE; CT CROSS-SECTIONAL; SHORT PHYSICAL PERFORMANCE BATTERY SPPB: UNDER 9 ABNORMAL; CAUSES SARCOPENIA: AGING ATROPHY; DISUSE INACTIVITY; MALNUTRITION PROTEIN; INFLAMMATION CACHEXIA; FALLS EPIDEMIOLOGY (30 pct ADULTS OVER 65 FALL ANNUALLY; 50 pct OVER 80; LEADING CAUSE INJURY DEATH OLDER ADULTS; HIP FRACTURE 1-YEAR MORTALITY 20-30 pct; INTRINSIC RISK FACTORS: AGE WEAKNESS GAIT BALANCE; VISION COGNITIVE IMPAIRMENT; MEDICATIONS; EXTRINSIC: HOME HAZARDS LIGHTING; FUNCTIONAL ASSESSMENT (ACTIVITIES DAILY LIVING ADL; INSTRUMENTAL ADL IADL; WALKING AID USE; GAIT SPEED TIMED UP GO TUG; TINETTI BALANCE GAIT TOOL; 30-SECOND CHAIR STAND; FUNCTIONAL REACH; ORTHOSTATIC VITAL SIGNS) | `text` |  |  |  |
| Frailty and Falls Prevention — Assessment, Polypharmacy, and Multidisciplinary Intervention | Frailty Assessment, Sarcopenia, and Falls Risk | `frail_f2` | Comprehensive Geriatric Assessment and Polypharmacy | `select` |  |  |  |

### Frailty and Polypharmacy — `geriatrics_frailty_polypharmacy_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Geriatric Assessment | Frailty Falls and Polypharmacy | `ger_f1` | FRAILTY (Fried): Weight Loss; Exhaustion; Low Activity; Slowness; Weakness; Frail 3+; Pre-Frail 1-2; FALLS (STEADI): Screen All Over 65; RISK: Prior Falls; Sedatives; Orthostatic HTN; Vision Problems; INTERVENTION: Vit D 800-1000 IU; Balance Exercise Tai Chi; Home Safety; Review Meds; DELIRIUM (CAM): Acute Onset + Inattention + Disorganized Thinking or Altered Consciousness; Non-Pharm First; Remove Offenders; Haloperidol 0.5-1 mg Only Severe; MoCA Cognitive Screen; MCI Under 26; Dementia Under 18 | `text` |  |  |  |
| Geriatric Assessment | Frailty Falls and Polypharmacy | `ger_f2` | Beers Criteria and Deprescribing | `select` |  |  |  |

### Geriatric Assessment — `geriatric_assessment_cf`

Screen: 1 page(s) · 4 section(s) · 20 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Comprehensive Geriatric Assessment | Functional Status | `adl_score` | ADL Score (Katz, 0-6; 6=independent) | `number` |  |  |  |
| Comprehensive Geriatric Assessment | Functional Status | `iadl_score` | IADL Score (Lawton, 0-8; 8=independent) | `number` |  |  |  |
| Comprehensive Geriatric Assessment | Functional Status | `tug_seconds` | Timed Up and Go (seconds) | `number` |  |  |  |
| Comprehensive Geriatric Assessment | Functional Status | `falls_past_year` | Falls in Past 12 Months | `number` |  |  |  |
| Comprehensive Geriatric Assessment | Functional Status | `gait_aid` | Assistive Device | `select` |  |  |  |
| Comprehensive Geriatric Assessment | Cognition and Mood | `moca_mmse` | MoCA or MMSE Score | `number` |  |  |  |
| Comprehensive Geriatric Assessment | Cognition and Mood | `cognitive_screen` | Tool Used | `select` |  |  |  |
| Comprehensive Geriatric Assessment | Cognition and Mood | `delirium_history` | Prior episodes of delirium | `checkbox` |  |  |  |
| Comprehensive Geriatric Assessment | Cognition and Mood | `gds_score` | GDS-15 Depression Score | `number` |  |  |  |
| Comprehensive Geriatric Assessment | Cognition and Mood | `depression_positive` | Depression screen positive (GDS ≥6 / PHQ-9 ≥10) | `checkbox` |  |  |  |
| Comprehensive Geriatric Assessment | Geriatric Syndromes | `frailty_score` | Frailty (Clinical Frailty Scale) | `select` |  |  |  |
| Comprehensive Geriatric Assessment | Geriatric Syndromes | `polypharmacy` | Polypharmacy (≥5 medications) | `checkbox` |  |  |  |
| Comprehensive Geriatric Assessment | Geriatric Syndromes | `beer_criteria_meds` | Beer Criteria medications present (requires review) | `checkbox` |  |  |  |
| Comprehensive Geriatric Assessment | Geriatric Syndromes | `malnutrition_risk` | Malnutrition risk (MNA-SF <12 or unintentional weight loss) | `checkbox` |  |  |  |
| Comprehensive Geriatric Assessment | Geriatric Syndromes | `incontinence` | Urinary incontinence | `checkbox` |  |  |  |
| Comprehensive Geriatric Assessment | Geriatric Syndromes | `social_isolation` | Social isolation / loneliness identified | `checkbox` |  |  |  |
| Comprehensive Geriatric Assessment | Care Planning | `advance_directive` | Advance directive on file | `checkbox` |  |  |  |
| Comprehensive Geriatric Assessment | Care Planning | `hcp_designated` | Healthcare proxy / power of attorney designated | `checkbox` |  |  |  |
| Comprehensive Geriatric Assessment | Care Planning | `caregiver_burden` | Caregiver burden assessed | `checkbox` |  |  |  |
| Comprehensive Geriatric Assessment | Care Planning | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Geriatric Frailty Assessment — `geriatric_frailty_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Geriatric Frailty Assessment Visit | Patient & Frailty Screening | `patientId` | Patient | `typeahead` | Y |  |  |
| Geriatric Frailty Assessment Visit | Patient & Frailty Screening | `visitDate` | Visit Date | `date` | Y |  |  |
| Geriatric Frailty Assessment Visit | Patient & Frailty Screening | `provider` | Geriatrician / PCP | `typeahead` | Y |  |  |
| Geriatric Frailty Assessment Visit | Patient & Frailty Screening | `frailtyScore` | Clinical Frailty Scale (CFS) | `select` | Y |  |  |
| Geriatric Frailty Assessment Visit | Patient & Frailty Screening | `friedCriteria` | Fried Frailty Phenotype (Frailty Criteria Met) | `select` | Y |  |  |
| Geriatric Frailty Assessment Visit | Functional Assessment | `tug` | Timed Up and Go (TUG) Test (seconds; > 12s = fall risk) | `number` |  |  |  |
| Geriatric Frailty Assessment Visit | Functional Assessment | `gripStrength` | Grip Strength (kg; < 27 male / < 16 female = weakness) | `number` |  |  |  |
| Geriatric Frailty Assessment Visit | Functional Assessment | `gaitSpeed` | Gait Speed (m/s; < 0.8 = frailty criteria) | `number` |  |  |  |
| Geriatric Frailty Assessment Visit | Functional Assessment | `moca` | MoCA (Cognitive Screen; < 26 = abnormal) | `number` |  |  |  |
| Geriatric Frailty Assessment Visit | Functional Assessment | `phq` | PHQ-9 (Depression Screen) | `number` |  |  |  |
| Geriatric Frailty Assessment Visit | Functional Assessment | `functionalAssessment` | Comprehensive Functional Assessment | `textarea` | Y |  |  |
| Geriatric Frailty Assessment Visit | Functional Assessment | `beersCriteria` | Beers Criteria / Polypharmacy Review | `textarea` | Y |  |  |
| Geriatric Frailty Assessment Visit | Frailty Management Plan | `plan` | Assessment & Frailty Intervention Plan | `textarea` | Y |  |  |

### Lewy Body Dementia — `geriatrics_lewy_body_dementia_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| DLB/LBD — Diagnosis, Core Features, Biomarkers, Treatment, and Safety Alerts | DLB McKeith 2017 Criteria and Biomarkers | `dlb_overview` | McKeith 2017 Core Features (Fluctuation, Visual Hallucinations, REM Sleep Behavior Disorder, Parkinsonism), Supportive/Indicative Biomarkers, and Lewy Body Pathology (DEMENTIA WITH LEWY BODIES (DLB): EPIDEMIOLOGY: 2ND MOST COMMON NEURODEGENERATIVE DEMENTIA (after AD); 10-15% of dementia; often unrecognized/misdiagnosed as AD; MALE PREDOMINANCE; NEUROPATHOLOGY: ALPHA-SYNUCLEIN AGGREGATES (LEWY BODIES + LEWY NEURITES): BRAINSTEM (substantia nigra; locus ceruleus; dorsal vagal nucleus); LIMBIC (amygdala; entorhinal); NEOCORTEX; LEWY BODY DISEASE SPECTRUM: PD; PD DEMENTIA (PDD); DLB; DLB vs. PDD: TEMPORAL RULE: DLB = dementia BEFORE or within 1 year of parkinsonism; PDD = parkinsonism >1 year before dementia; McKEITH 2017 CRITERIA (McKeith et al. Neurology 2017): ESSENTIAL: PROGRESSIVE COGNITIVE DECLINE sufficient to interfere with function; CORE FEATURES (4): 1) FLUCTUATING COGNITION: pronounced variation in attention + alertness; episodes of confusion alternating with lucidity; MINUTES TO HOURS fluctuations; 2) RECURRENT VISUAL HALLUCINATIONS: WELL-FORMED; DETAILED; USUALLY PEOPLE OR ANIMALS; early and persistent; 3) REM SLEEP BEHAVIOR DISORDER (RBD): acting out dreams; speaking; hitting during REM sleep; often PRECEDES cognitive decline by years; confirmed by polysomnography OR history; 4) SPONTANEOUS PARKINSONISM: bradykinesia; tremor; rigidity; onset AFTER cognitive symptoms (vs. PDD); PROBABLE DLB: 2+ CORE FEATURES; OR 1 CORE + 1 INDICATIVE BIOMARKER; POSSIBLE DLB: 1 CORE FEATURE; OR 1+ INDICATIVE BIOMARKER without core features; INDICATIVE BIOMARKERS: DaTSCAN (123-I-ioflupane SPECT): REDUCED DOPAMINE TRANSPORTER in CAUDATE + PUTAMEN; most sensitive biomarker; FDA 2011; MYOCARDIAL 123-I-MIBG SCINTIGRAPHY: reduced cardiac sympathetic innervation; not widely available US; PSG-CONFIRMED RBD; SUPPORTIVE BIOMARKERS: CT/MRI: RELATIVE PRESERVATION of MEDIAL TEMPORAL LOBE (vs. AD); EEG: posterior SLOW WAVES; temporal theta; METABOLIC: PET FDG: POSTERIOR OCCIPITAL HYPOMETABOLISM; supporting biomarker; amyloid PET: often positive (AD co-pathology common); ALPHA-SYNUCLEIN SEED AMPLIFICATION ASSAY (SAA): CSF; skin biopsy; olfactory mucosa; emerging; BIOFLUID: CSF ALPHA-SYNUCLEIN AGGREGATION; phospho-tau 181 and other AD markers (co-pathology) | `text` |  |  |  |
| DLB/LBD — Diagnosis, Core Features, Biomarkers, Treatment, and Safety Alerts | DLB McKeith 2017 Criteria and Biomarkers | `dlb_vs_ad` | DLB vs. AD Clinical Differentiation, DLB vs. PD Dementia 1-Year Rule, and DLB Cognitive Profile (Posterior Cortical Dysfunction) | `select` |  |  |  |
| DLB/LBD — Diagnosis, Core Features, Biomarkers, Treatment, and Safety Alerts | DLB Treatment and Safety Alerts | `dlb_medications` | Rivastigmine (EXPRESS Trial DLB), Memantine, Carbidopa-Levodopa for DLB Parkinsonism, and NEUROLEPTIC SENSITIVITY WARNING (DLBW-1: ANTIPSYCHOTIC CONTRAINDICATED) (DLB PHARMACOLOGICAL TREATMENT: CHOLINESTERASE INHIBITORS: RIVASTIGMINE: EXPRESS TRIAL (McKeith et al.): rivastigmine vs. placebo in DLB; significant improvement in attention + speed; ADL benefit; RECOMMENDED FIRST-LINE for DLB; DOSE: oral 1.5 mg BID titrate to 6 mg BID; PATCH: 4.6 mg/24h to 9.5 mg/24h; CHOLINERGIC SIDE EFFECTS: nausea; vomiting; diarrhea; DONEPEZIL: benefit in DLB (benefit in PDD Aricept study); 5-10 mg/day; GALANTAMINE: limited DLB-specific data; MEMANTINE: add-on in moderate-severe DLB (limited DLB-specific RCT data); 10 mg BID; generally well tolerated; PARKINSONISM TREATMENT: L-DOPA (CARBIDOPA-LEVODOPA): USE LOWEST EFFECTIVE DOSE; START LOW TITRATE SLOW; response often less robust than PD; risk of WORSENING PSYCHOSIS or CONFUSION; START: 25/100 mg TID with food; DOPAMINE AGONISTS: AVOID (higher risk confusion + hallucinations than L-dopa); MONOAMINE OXIDASE B (MAO-B) INHIBITORS: limited data; potential serotonin syndrome risk with antidepressants; RBD TREATMENT: CLONAZEPAM 0.25-0.5 mg at bedtime (most commonly used); MELATONIN 3-12 mg at bedtime (preferred in older patients; safer); ORTHOSTATIC HYPOTENSION: NON-PHARMACOLOGICAL: slow position change; compression stockings; head-of-bed elevation; FLUDROCORTISONE 0.1-0.2 mg/day; MIDODRINE (alpha-1 agonist; avoid supine hypertension); DROXIDOPA (Northera); VISUAL HALLUCINATIONS: REDUCE ANTICHOLINERGICS; OPTIMIZE SLEEP; REASSURANCE if non-threatening; cholinesterase inhibitor; QUETIAPINE (low dose; off-label; not evidence-based; use with EXTREME CAUTION); PIMAVANSERIN (Nuplazid): 5HT-2A inverse agonist; FDA for PD psychosis (data in DLB limited); DEPRESSION: SSRIs generally safe; tricyclics and paroxetine AVOID (anticholinergic); ANXIETY: SSRIs; benzodiazepines with caution | `text` |  |  |  |
| DLB/LBD — Diagnosis, Core Features, Biomarkers, Treatment, and Safety Alerts | DLB Treatment and Safety Alerts | `neuroleptic_warning` | NEUROLEPTIC SENSITIVITY REACTION: Antipsychotic Contraindication in DLB, Severe Reactions (Rigidity, Decreased LOC, Autonomic Instability), and Recommended Safe vs. Unsafe Agents | `select` |  |  |  |

### Medication Review — `medication_review_geriatric_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Geriatric Medication Review | Medication Burden | `total_medications` | Total Number of Medications | `number` |  |  |  |
| Geriatric Medication Review | Medication Burden | `polypharmacy` | Polypharmacy (≥5 medications) | `checkbox` |  |  |  |
| Geriatric Medication Review | Medication Burden | `hyperpolypharmacy` | Hyperpolypharmacy (≥10 medications) | `checkbox` |  |  |  |
| Geriatric Medication Review | Potentially Inappropriate Medications (Beers Criteria) | `antihistamine_1st_gen` | 1st-gen antihistamines (diphenhydramine, hydroxyzine) | `checkbox` |  |  |  |
| Geriatric Medication Review | Potentially Inappropriate Medications (Beers Criteria) | `benzodiazepine` | Benzodiazepines (all types) | `checkbox` |  |  |  |
| Geriatric Medication Review | Potentially Inappropriate Medications (Beers Criteria) | `z_drugs` | Non-BZD hypnotics (zolpidem, eszopiclone) | `checkbox` |  |  |  |
| Geriatric Medication Review | Potentially Inappropriate Medications (Beers Criteria) | `anticholinergic` | Anticholinergics (bladder relaxants, TCAs, antipsychotics) | `checkbox` |  |  |  |
| Geriatric Medication Review | Potentially Inappropriate Medications (Beers Criteria) | `antipsychotic` | Antipsychotics for behavioral symptoms in dementia | `checkbox` |  |  |  |
| Geriatric Medication Review | Potentially Inappropriate Medications (Beers Criteria) | `nsaids_chronic` | Chronic NSAIDs (GI/renal risk) | `checkbox` |  |  |  |
| Geriatric Medication Review | Potentially Inappropriate Medications (Beers Criteria) | `sulfonylureas` | Sulfonylureas (hypoglycemia risk: glibenclamide/chlorpropamide) | `checkbox` |  |  |  |
| Geriatric Medication Review | Potentially Inappropriate Medications (Beers Criteria) | `muscle_relaxants` | Muscle relaxants (cyclobenzaprine, methocarbamol) | `checkbox` |  |  |  |
| Geriatric Medication Review | Deprescribing Actions | `meds_discontinued` | Medications Discontinued / Dose-Reduced This Visit | `textarea` |  |  |  |
| Geriatric Medication Review | Deprescribing Actions | `patient_agreement` | Patient / caregiver agreement obtained for medication changes | `checkbox` |  |  |  |
| Geriatric Medication Review | Deprescribing Actions | `notes` | Plan and Follow-up | `textarea` |  |  |  |

### Memory Clinic — `geriatrics_memory_clinic_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Memory Clinic — Cognitive Impairment Evaluation | Cognitive History | `onset` | Cognitive Decline Onset | `select` |  |  |  |
| Memory Clinic — Cognitive Impairment Evaluation | Cognitive History | `informant_report` | Informant Report (caregiver description: which domains affected first, functional impact at home) | `textarea` |  |  |  |
| Memory Clinic — Cognitive Impairment Evaluation | Cognitive History | `reversible_causes_checked` | Reversible causes evaluated (thyroid, B12, folate, RPR, CBC, metabolic panel, head imaging — DEMENTIAS mnemonic) | `checkbox` |  |  |  |
| Memory Clinic — Cognitive Impairment Evaluation | Cognitive Testing | `moca_total` | MoCA Total Score | `number` |  |  |  |
| Memory Clinic — Cognitive Impairment Evaluation | Cognitive Testing | `moca_domains` | MoCA Domain Breakdown (visuospatial, naming, memory, attention, language, abstraction, orientation) | `textarea` |  |  |  |
| Memory Clinic — Cognitive Impairment Evaluation | Cognitive Testing | `clock_draw` | Clock Drawing Test | `select` |  |  |  |
| Memory Clinic — Cognitive Impairment Evaluation | Cognitive Testing | `trails_b` | Trails B Time in Seconds (>180s = significant executive impairment; >300s = stop if unable to complete) | `text` |  |  |  |
| Memory Clinic — Cognitive Impairment Evaluation | Diagnostic Workup | `neuroimaging` | Brain Imaging | `select` |  |  |  |
| Memory Clinic — Cognitive Impairment Evaluation | Diagnostic Workup | `neuropsychological_testing` | Formal neuropsychological testing ordered (complex cases: prior high function, atypical presentation, legal/driving determination) | `checkbox` |  |  |  |
| Memory Clinic — Cognitive Impairment Evaluation | Diagnostic Workup | `biomarkers` | AD Biomarkers (CSF: A-beta42/40, p-tau, t-tau; Amyloid PET; blood-based: p-tau 217, GFAP — if pursuing disease-modifying therapy) | `textarea` |  |  |  |

### Polypharmacy / Deprescribing — `geriatrics_polypharmacy_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Polypharmacy — Beers Criteria, STOPP/START, and Deprescribing | Polypharmacy Screening Tools | `beers_criteria` | Beers Criteria 2023 (American Geriatrics Society; medications potentially inappropriate for older adults (>=65 years); AVOID in all older adults: benzodiazepines and Z-drugs (all types; falls, cognitive impairment, hip fracture); first-generation antihistamines (diphenhydramine, hydroxyzine; anticholinergic burden); antipsychotics (unless for schizophrenia/bipolar/dementia with symptoms; increased mortality + falls + stroke); TCAs (amitriptyline, imipramine: anticholinergic; QTc; orthostatic); meperidine (normeperidine neurotoxicity); muscle relaxants (cyclobenzaprine, methocarbamol: sedating + fall risk); AVOID with specific conditions: antimuscarinics with BPH; AVOID alpha-blockers for hypertension (prazosin, doxazosin for HTN — orthostatic; use for BPH only); digoxin >0.125 mg/day in HF (toxicity risk); NSAIDs (GI bleed, renal impairment; if necessary: use PPI; avoid if CrCl <30; avoid if HF or recent MI); CAUTIOUS USE: warfarin (TTR monitoring); rivaroxaban/apixaban (renal dose adjustment); PPIs >8 weeks without indication (C. diff, fractures) | `text` |  |  |  |
| Polypharmacy — Beers Criteria, STOPP/START, and Deprescribing | Polypharmacy Screening Tools | `stopp_start` | STOPP/START and MAI Tool | `select` |  |  |  |
| Polypharmacy — Beers Criteria, STOPP/START, and Deprescribing | Practical Deprescribing Framework | `deprescribing_steps` | Deprescribing Process (CANADIAN DEPRESCRIBING NETWORK; STEPS: (1) Reconcile all medications + OTCs + supplements; (2) Identify PIMs (potentially inappropriate medications) using Beers/STOPP; (3) Determine medications without clear indication OR where benefit/harm ratio unfavorable; (4) Prioritize: start with highest harm potential or most burdensome; (5) Discuss with patient + caregiver: goals of care, life expectancy, preferences; (6) Taper/stop: tapered withdrawal for benzodiazepines (10%/week), SSRIs, opioids, PPIs, beta-blockers; (7) Monitor: symptom rebound; de-prescribing triggers: frailty (CFS >=5), limited life expectancy (<1 year), falls, cognitive impairment, polypharmacy (>=10 drugs), hospitalization; TIME TO BENEFIT considerations: bisphosphonates (3-5 years), statins in primary prevention >75 years (PROSPER: benefit maintained; re-evaluate goals)) | `text` |  |  |  |
| Polypharmacy — Beers Criteria, STOPP/START, and Deprescribing | Practical Deprescribing Framework | `frailty_prescribing` | Frailty and End-of-Life Prescribing | `select` |  |  |  |

## Specialty

### Allergy / Immunology — `allergy_immunology_eval_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Allergy & Immunology Evaluation | Patient & Chief Complaint | `patientId` | Patient | `typeahead` | Y |  |  |
| Allergy & Immunology Evaluation | Patient & Chief Complaint | `visitDate` | Visit Date | `date` | Y |  |  |
| Allergy & Immunology Evaluation | Patient & Chief Complaint | `provider` | Provider | `typeahead` | Y |  |  |
| Allergy & Immunology Evaluation | Patient & Chief Complaint | `chiefComplaint` | Chief Complaint / Evaluation Type | `select` | Y |  |  |
| Allergy & Immunology Evaluation | Patient & Chief Complaint | `visitType` | Visit Type | `select` | Y |  |  |
| Allergy & Immunology Evaluation | Allergy Testing | `skinTestsPerformed` | Skin prick testing performed today | `checkbox` |  |  |  |
| Allergy & Immunology Evaluation | Allergy Testing | `skinTestResults` | Skin Test / IgE Results | `textarea` |  |  |  |
| Allergy & Immunology Evaluation | Allergy Testing | `challengeResult` | Oral Food/Drug Challenge Result (if performed) | `select` |  |  |  |
| Allergy & Immunology Evaluation | Treatment Plan | `avoidanceInstructions` | Allergen Avoidance / Environmental Control | `textarea` |  |  |  |
| Allergy & Immunology Evaluation | Treatment Plan | `pharmacotherapy` | Pharmacotherapy | `textarea` | Y |  |  |
| Allergy & Immunology Evaluation | Treatment Plan | `immunotherapyPlan` | Allergen Immunotherapy (AIT) Plan | `select` | Y |  |  |
| Allergy & Immunology Evaluation | Treatment Plan | `aiPlan` | Assessment & Plan | `textarea` | Y |  |  |

### Anticoagulation Clinic — `anticoagulation_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Anticoagulation Management Visit | Patient & Indication | `patientId` | Patient | `typeahead` | Y |  |  |
| Anticoagulation Management Visit | Patient & Indication | `visitDate` | Visit Date | `date` | Y |  |  |
| Anticoagulation Management Visit | Patient & Indication | `provider` | Provider | `typeahead` | Y |  |  |
| Anticoagulation Management Visit | Patient & Indication | `anticoagulant` | Anticoagulant | `select` | Y |  |  |
| Anticoagulation Management Visit | Patient & Indication | `indication` | Indication | `select` | Y |  |  |
| Anticoagulation Management Visit | Patient & Indication | `targetInr` | Target INR Range (Warfarin) | `select` |  |  |  |
| Anticoagulation Management Visit | Current Lab Values | `inr` | INR (Warfarin patients) | `number` |  |  |  |
| Anticoagulation Management Visit | Current Lab Values | `inrDate` | INR Date | `date` |  |  |  |
| Anticoagulation Management Visit | Current Lab Values | `daysSinceLastInr` | Days Since Last INR | `number` |  |  |  |
| Anticoagulation Management Visit | Current Lab Values | `inrTrend` | INR Trend | `select` |  |  |  |
| Anticoagulation Management Visit | Current Lab Values | `bleedingSymptoms` | Bleeding / Clotting Symptoms | `select` | Y |  |  |
| Anticoagulation Management Visit | Current Lab Values | `medicationChanges` | Medication Changes / Interactions | `textarea` | Y |  |  |
| Anticoagulation Management Visit | Dose Adjustment & Plan | `currentDose` | Current Warfarin Dose | `text` | Y |  |  |
| Anticoagulation Management Visit | Dose Adjustment & Plan | `doseAdjustment` | Dose Adjustment / Plan | `textarea` | Y |  |  |

### Cardiology Visit — `cardiology_visit_cf`

Screen: 1 page(s) · 4 section(s) · 15 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Cardiology Follow-up | Patient & Diagnosis | `patientId` | Patient | `typeahead` | Y |  |  |
| Cardiology Follow-up | Patient & Diagnosis | `visitDate` | Visit Date | `date` | Y |  |  |
| Cardiology Follow-up | Patient & Diagnosis | `provider` | Provider | `typeahead` | Y |  |  |
| Cardiology Follow-up | Patient & Diagnosis | `primaryDx` | Primary Cardiology Diagnosis | `text` | Y |  |  |
| Cardiology Follow-up | Patient & Diagnosis | `visitType` | Visit Type | `select` | Y |  |  |
| Cardiology Follow-up | Symptoms & Functional Status | `nyhClass` | NYHA Functional Class | `select` | Y |  |  |
| Cardiology Follow-up | Symptoms & Functional Status | `symptoms` | Cardiac Symptoms | `textarea` | Y |  |  |
| Cardiology Follow-up | Exam & Diagnostic Studies | `bpAtVisit` | Blood Pressure | `text` | Y |  |  |
| Cardiology Follow-up | Exam & Diagnostic Studies | `hrAtVisit` | Heart Rate (bpm) | `number` |  |  |  |
| Cardiology Follow-up | Exam & Diagnostic Studies | `rhythmAtVisit` | Rhythm at Visit | `select` | Y |  |  |
| Cardiology Follow-up | Exam & Diagnostic Studies | `cardiacExam` | Cardiac Exam | `textarea` | Y |  |  |
| Cardiology Follow-up | Exam & Diagnostic Studies | `recentStudies` | Recent Studies / Device Data | `textarea` | Y |  |  |
| Cardiology Follow-up | Exam & Diagnostic Studies | `icdInterogate` | Device Interrogation (if applicable) | `textarea` |  |  |  |
| Cardiology Follow-up | Medications & Plan | `hfMeds` | Guideline-Directed Medical Therapy (GDMT) | `textarea` | Y |  |  |
| Cardiology Follow-up | Medications & Plan | `cardPlan` | Assessment & Plan | `textarea` | Y |  |  |

### Dermatology Follow-up — `dermatology_followup_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Dermatology Follow-up | Patient & Diagnosis | `patientId` | Patient | `typeahead` | Y |  |  |
| Dermatology Follow-up | Patient & Diagnosis | `visitDate` | Visit Date | `date` | Y |  |  |
| Dermatology Follow-up | Patient & Diagnosis | `provider` | Provider | `typeahead` | Y |  |  |
| Dermatology Follow-up | Patient & Diagnosis | `primaryDx` | Primary Diagnosis | `text` | Y |  |  |
| Dermatology Follow-up | Patient & Diagnosis | `visitType` | Visit Type | `select` | Y |  |  |
| Dermatology Follow-up | Skin Exam | `bodyAreaAffected` | Body Areas Affected | `text` | Y |  |  |
| Dermatology Follow-up | Skin Exam | `bsa` | BSA (Body Surface Area Affected) | `select` | Y |  |  |
| Dermatology Follow-up | Skin Exam | `pasi` | PASI Score (psoriasis) | `number` |  |  |  |
| Dermatology Follow-up | Skin Exam | `dlqi` | DLQI Score (quality of life impact) | `number` |  |  |  |
| Dermatology Follow-up | Skin Exam | `lesionDescr` | Lesion Description | `textarea` | Y |  |  |
| Dermatology Follow-up | Skin Exam | `suspiciousLesions` | Suspicious Lesions / Biopsy | `textarea` |  |  |  |
| Dermatology Follow-up | Treatment | `currentTreatment` | Current Treatment | `textarea` | Y |  |  |
| Dermatology Follow-up | Treatment | `treatmentResponse` | Treatment Response | `select` | Y |  |  |
| Dermatology Follow-up | Treatment | `planChanges` | Plan / Changes | `textarea` | Y |  |  |

### ENT / Otolaryngology — `otolaryngology_visit_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| ENT / Otolaryngology Visit | Patient & Complaint | `patientId` | Patient | `typeahead` | Y |  |  |
| ENT / Otolaryngology Visit | Patient & Complaint | `visitDate` | Visit Date | `date` | Y |  |  |
| ENT / Otolaryngology Visit | Patient & Complaint | `provider` | Provider | `typeahead` | Y |  |  |
| ENT / Otolaryngology Visit | Patient & Complaint | `chiefComplaint` | Chief Complaint | `select` | Y |  |  |
| ENT / Otolaryngology Visit | Head & Neck Exam | `earExam` | Ear Exam | `textarea` | Y |  |  |
| ENT / Otolaryngology Visit | Head & Neck Exam | `noseExam` | Nose/Sinus Exam | `textarea` | Y |  |  |
| ENT / Otolaryngology Visit | Head & Neck Exam | `throatExam` | Throat / Oral Cavity | `textarea` | Y |  |  |
| ENT / Otolaryngology Visit | Head & Neck Exam | `nasoendoscopy` | Flexible Nasolaryngoscopy (if performed) | `textarea` |  |  |  |
| ENT / Otolaryngology Visit | Assessment & Plan | `entPlan` | Assessment & Plan | `textarea` | Y |  |  |

### Endocrinology Visit — `endocrinology_visit_cf`

Screen: 1 page(s) · 3 section(s) · 16 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Endocrinology Follow-up | Patient & Diagnosis | `patientId` | Patient | `typeahead` | Y |  |  |
| Endocrinology Follow-up | Patient & Diagnosis | `visitDate` | Visit Date | `date` | Y |  |  |
| Endocrinology Follow-up | Patient & Diagnosis | `provider` | Provider | `typeahead` | Y |  |  |
| Endocrinology Follow-up | Patient & Diagnosis | `primaryDx` | Primary Endocrine Diagnosis | `select` | Y |  |  |
| Endocrinology Follow-up | Patient & Diagnosis | `visitType` | Visit Type | `select` | Y |  |  |
| Endocrinology Follow-up | Key Labs (Endocrine) | `a1c` | A1C (%) | `number` |  |  |  |
| Endocrinology Follow-up | Key Labs (Endocrine) | `a1cTrend` | A1C Trend vs Last Visit | `select` |  |  |  |
| Endocrinology Follow-up | Key Labs (Endocrine) | `glucoseToday` | Fasting Glucose Today (mg/dL) | `number` |  |  |  |
| Endocrinology Follow-up | Key Labs (Endocrine) | `tsh` | TSH (mIU/L) | `number` |  |  |  |
| Endocrinology Follow-up | Key Labs (Endocrine) | `freeT4` | Free T4 (ng/dL) | `number` |  |  |  |
| Endocrinology Follow-up | Key Labs (Endocrine) | `lipidSummary` | Lipids (summary) | `text` |  |  |  |
| Endocrinology Follow-up | Key Labs (Endocrine) | `uacr` | UACR (mg/g, DM nephropathy screen) | `number` |  |  |  |
| Endocrinology Follow-up | Key Labs (Endocrine) | `vitD` | Vitamin D 25-OH (ng/mL) | `number` |  |  |  |
| Endocrinology Follow-up | Key Labs (Endocrine) | `dexaResult` | DEXA Result (T-score / Z-score) | `text` |  |  |  |
| Endocrinology Follow-up | Assessment & Plan | `glucoseData` | CGM / Glucose Log Data | `textarea` |  |  |  |
| Endocrinology Follow-up | Assessment & Plan | `endoPlan` | Plan / Medication Changes | `textarea` | Y |  |  |

### Gastroenterology Visit — `gastroenterology_visit_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Gastroenterology Follow-up | Patient & Diagnosis | `patientId` | Patient | `typeahead` | Y |  |  |
| Gastroenterology Follow-up | Patient & Diagnosis | `visitDate` | Visit Date | `date` | Y |  |  |
| Gastroenterology Follow-up | Patient & Diagnosis | `provider` | Provider | `typeahead` | Y |  |  |
| Gastroenterology Follow-up | Patient & Diagnosis | `primaryDx` | Primary GI Diagnosis | `text` | Y |  |  |
| Gastroenterology Follow-up | Patient & Diagnosis | `visitType` | Visit Type | `select` | Y |  |  |
| Gastroenterology Follow-up | Symptom Assessment | `symptoms` | Current GI Symptoms | `textarea` | Y |  |  |
| Gastroenterology Follow-up | Symptom Assessment | `diseaseActivity` | Disease Activity Assessment | `select` | Y |  |  |
| Gastroenterology Follow-up | Symptom Assessment | `caiHbiScore` | Disease Activity Score (Harvey-Bradshaw / Simple CAI / etc.) | `text` |  |  |  |
| Gastroenterology Follow-up | Labs & Plan | `labsToday` | Key Labs / Biomarkers | `textarea` | Y |  |  |
| Gastroenterology Follow-up | Labs & Plan | `currentMeds` | Current GI Medications | `textarea` | Y |  |  |
| Gastroenterology Follow-up | Labs & Plan | `endoscopyPlan` | Next Endoscopy / Imaging | `text` | Y |  |  |
| Gastroenterology Follow-up | Labs & Plan | `giPlan` | Assessment & Plan | `textarea` | Y |  |  |

### Hematology / Oncology — `hematology_oncology_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hematology / Oncology Follow-up | Patient & Disease | `patientId` | Patient | `typeahead` | Y |  |  |
| Hematology / Oncology Follow-up | Patient & Disease | `visitDate` | Visit Date | `date` | Y |  |  |
| Hematology / Oncology Follow-up | Patient & Disease | `provider` | Provider | `typeahead` | Y |  |  |
| Hematology / Oncology Follow-up | Patient & Disease | `cancerDx` | Cancer / Hematologic Diagnosis | `text` | Y |  |  |
| Hematology / Oncology Follow-up | Patient & Disease | `visitType` | Visit Type | `select` | Y |  |  |
| Hematology / Oncology Follow-up | Patient & Disease | `ecogPs` | ECOG Performance Status | `select` | Y |  |  |
| Hematology / Oncology Follow-up | Labs & Tumor Markers | `cbcSummary` | CBC Summary | `text` | Y |  |  |
| Hematology / Oncology Follow-up | Labs & Tumor Markers | `tumorMarkers` | Tumor Markers / Disease-Specific Labs | `textarea` |  |  |  |
| Hematology / Oncology Follow-up | Labs & Tumor Markers | `imagingSummary` | Recent Imaging / Disease Assessment | `textarea` | Y |  |  |
| Hematology / Oncology Follow-up | Treatment & Plan | `currentTreatment` | Current Treatment | `textarea` | Y |  |  |
| Hematology / Oncology Follow-up | Treatment & Plan | `sideEffects` | Treatment Side Effects / Toxicity | `textarea` | Y |  |  |
| Hematology / Oncology Follow-up | Treatment & Plan | `oncoPlan` | Assessment & Plan | `textarea` | Y |  |  |

### Infectious Disease — `infectious_disease_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Infectious Disease Consultation | Patient & Diagnosis | `patientId` | Patient | `typeahead` | Y |  |  |
| Infectious Disease Consultation | Patient & Diagnosis | `visitDate` | Visit Date | `date` | Y |  |  |
| Infectious Disease Consultation | Patient & Diagnosis | `provider` | Provider | `typeahead` | Y |  |  |
| Infectious Disease Consultation | Patient & Diagnosis | `primaryDx` | Primary ID Diagnosis | `select` | Y |  |  |
| Infectious Disease Consultation | Patient & Diagnosis | `visitType` | Visit Type | `select` | Y |  |  |
| Infectious Disease Consultation | HIV Labs & ART (if applicable) | `hivStatus` | HIV Status / Stage | `select` | Y |  |  |
| Infectious Disease Consultation | HIV Labs & ART (if applicable) | `viralLoad` | HIV Viral Load (copies/mL) | `text` |  |  |  |
| Infectious Disease Consultation | HIV Labs & ART (if applicable) | `cd4Count` | CD4 Count (cells/uL) | `number` |  |  |  |
| Infectious Disease Consultation | HIV Labs & ART (if applicable) | `cd4Pct` | CD4 Percentage (%) | `number` |  |  |  |
| Infectious Disease Consultation | HIV Labs & ART (if applicable) | `artRegimen` | Current ART Regimen | `textarea` |  |  |  |
| Infectious Disease Consultation | HIV Labs & ART (if applicable) | `hivScreening` | HIV Preventive Care Screenings | `textarea` |  |  |  |
| Infectious Disease Consultation | Assessment & Plan | `idPlan` | Assessment & Plan | `textarea` | Y |  |  |

### Nephrology / CKD — `nephrology_visit_cf`

Screen: 1 page(s) · 3 section(s) · 20 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Nephrology / CKD Follow-up | Patient | `patientId` | Patient | `typeahead` | Y |  |  |
| Nephrology / CKD Follow-up | Patient | `visitDate` | Visit Date | `date` | Y |  |  |
| Nephrology / CKD Follow-up | Patient | `provider` | Provider | `typeahead` | Y |  |  |
| Nephrology / CKD Follow-up | Patient | `primaryDx` | Primary Nephrology Diagnosis | `select` | Y |  |  |
| Nephrology / CKD Follow-up | Patient | `visitType` | Visit Type | `select` | Y |  |  |
| Nephrology / CKD Follow-up | Labs & Kidney Function | `gfr` | eGFR (mL/min/1.73m2) | `number` | Y |  |  |
| Nephrology / CKD Follow-up | Labs & Kidney Function | `creatinine` | Serum Creatinine (mg/dL) | `number` |  |  |  |
| Nephrology / CKD Follow-up | Labs & Kidney Function | `bun` | BUN (mg/dL) | `number` |  |  |  |
| Nephrology / CKD Follow-up | Labs & Kidney Function | `uacr` | Urine Albumin:Creatinine Ratio (UACR, mg/g) | `number` |  |  |  |
| Nephrology / CKD Follow-up | Labs & Kidney Function | `potassium` | Potassium (mEq/L) | `number` |  |  |  |
| Nephrology / CKD Follow-up | Labs & Kidney Function | `bicarb` | Bicarbonate (mEq/L) | `number` |  |  |  |
| Nephrology / CKD Follow-up | Labs & Kidney Function | `phos` | Phosphorus (mg/dL) | `number` |  |  |  |
| Nephrology / CKD Follow-up | Labs & Kidney Function | `pth` | PTH (pg/mL) | `number` |  |  |  |
| Nephrology / CKD Follow-up | Labs & Kidney Function | `hemoglobin` | Hemoglobin (g/dL) | `number` |  |  |  |
| Nephrology / CKD Follow-up | Labs & Kidney Function | `labTrend` | Kidney Function Trend | `select` | Y |  |  |
| Nephrology / CKD Follow-up | CKD Management | `bpControl` | Blood Pressure Control | `select` | Y |  |  |
| Nephrology / CKD Follow-up | CKD Management | `ckdMedications` | CKD-Targeted Medications | `textarea` | Y |  |  |
| Nephrology / CKD Follow-up | CKD Management | `dietCounseling` | Dietary Counseling / Restrictions | `textarea` |  |  |  |
| Nephrology / CKD Follow-up | CKD Management | `dialysisPlanning` | Dialysis / Transplant Planning | `textarea` |  |  |  |
| Nephrology / CKD Follow-up | CKD Management | `nextVisit` | Next Visit | `date` |  |  |  |

### Neurology Visit — `neurology_visit_cf`

Screen: 1 page(s) · 3 section(s) · 11 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Neurology Follow-up | Patient & Diagnosis | `patientId` | Patient | `typeahead` | Y |  |  |
| Neurology Follow-up | Patient & Diagnosis | `visitDate` | Visit Date | `date` | Y |  |  |
| Neurology Follow-up | Patient & Diagnosis | `provider` | Provider | `typeahead` | Y |  |  |
| Neurology Follow-up | Patient & Diagnosis | `primaryDx` | Primary Neurologic Diagnosis | `text` | Y |  |  |
| Neurology Follow-up | Patient & Diagnosis | `visitType` | Visit Type | `select` | Y |  |  |
| Neurology Follow-up | Neurological Exam | `cognitiveScreen` | Cognitive Screen | `text` | Y |  |  |
| Neurology Follow-up | Neurological Exam | `neuroExam` | Neurological Exam Findings | `textarea` | Y |  |  |
| Neurology Follow-up | Neurological Exam | `updrsScore` | Disease-Specific Score (UPDRS / EDSS / HIT-6 / etc.) | `text` |  |  |  |
| Neurology Follow-up | Medications & Plan | `currentMeds` | Current Neurologic Medications | `textarea` | Y |  |  |
| Neurology Follow-up | Medications & Plan | `medicationChanges` | Medication Changes Today | `textarea` |  |  |  |
| Neurology Follow-up | Medications & Plan | `neuroPlan` | Assessment & Plan | `textarea` | Y |  |  |

### Ophthalmology Visit — `ophthalmology_visit_cf`

Screen: 1 page(s) · 4 section(s) · 16 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Ophthalmology Exam | Patient & Visit | `patientId` | Patient | `typeahead` | Y |  |  |
| Ophthalmology Exam | Patient & Visit | `visitDate` | Visit Date | `date` | Y |  |  |
| Ophthalmology Exam | Patient & Visit | `provider` | Provider | `typeahead` | Y |  |  |
| Ophthalmology Exam | Patient & Visit | `chiefComplaint` | Chief Complaint / Visit Type | `select` | Y |  |  |
| Ophthalmology Exam | Visual Acuity & Refraction | `vaODsc` | VA OD (Right eye) — Uncorrected | `text` | Y |  |  |
| Ophthalmology Exam | Visual Acuity & Refraction | `vaOSsc` | VA OS (Left eye) — Uncorrected | `text` | Y |  |  |
| Ophthalmology Exam | Visual Acuity & Refraction | `vaODcc` | VA OD — Corrected (best corrected) | `text` |  |  |  |
| Ophthalmology Exam | Visual Acuity & Refraction | `vaOScc` | VA OS — Corrected | `text` |  |  |  |
| Ophthalmology Exam | Visual Acuity & Refraction | `iopOD` | IOP OD (mmHg) | `number` |  |  |  |
| Ophthalmology Exam | Visual Acuity & Refraction | `iopOS` | IOP OS (mmHg) | `number` |  |  |  |
| Ophthalmology Exam | Visual Acuity & Refraction | `pupilsPerrla` | Pupils PERRLA, no APD | `checkbox` |  |  |  |
| Ophthalmology Exam | Slit Lamp & Fundus Exam | `anteriorSegment` | Anterior Segment (Slit Lamp) | `textarea` | Y |  |  |
| Ophthalmology Exam | Slit Lamp & Fundus Exam | `posteriorSegment` | Posterior Segment (Dilated Exam) | `textarea` | Y |  |  |
| Ophthalmology Exam | Slit Lamp & Fundus Exam | `diabeticRetina` | Diabetic Retinopathy Level (if applicable) | `select` | Y |  |  |
| Ophthalmology Exam | Slit Lamp & Fundus Exam | `glaucomaStatus` | Glaucoma / IOP Status | `select` | Y |  |  |
| Ophthalmology Exam | Assessment & Plan | `ophPlan` | Assessment & Plan | `textarea` | Y |  |  |

### Orthopedic Visit — `orthopedic_visit_cf`

Screen: 1 page(s) · 3 section(s) · 15 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Orthopedic Surgery Follow-up | Patient & Procedure | `patientId` | Patient | `typeahead` | Y |  |  |
| Orthopedic Surgery Follow-up | Patient & Procedure | `visitDate` | Visit Date | `date` | Y |  |  |
| Orthopedic Surgery Follow-up | Patient & Procedure | `provider` | Provider | `typeahead` | Y |  |  |
| Orthopedic Surgery Follow-up | Patient & Procedure | `diagnosisOrProcedure` | Diagnosis / Procedure | `text` | Y |  |  |
| Orthopedic Surgery Follow-up | Patient & Procedure | `visitType` | Visit Type | `select` | Y |  |  |
| Orthopedic Surgery Follow-up | Patient & Procedure | `surgeryDate` | Surgery Date (if applicable) | `date` |  |  |  |
| Orthopedic Surgery Follow-up | Musculoskeletal Exam | `pain` | Pain Score (0-10) | `select` | Y |  |  |
| Orthopedic Surgery Follow-up | Musculoskeletal Exam | `functionalStatus` | Functional Status / Activity | `textarea` | Y |  |  |
| Orthopedic Surgery Follow-up | Musculoskeletal Exam | `woundStatus` | Wound / Incision Status | `select` | Y |  |  |
| Orthopedic Surgery Follow-up | Musculoskeletal Exam | `xrayFindings` | X-ray / Imaging Findings | `textarea` | Y |  |  |
| Orthopedic Surgery Follow-up | Plan | `weightBearing` | Weight-Bearing Status | `select` | Y |  |  |
| Orthopedic Surgery Follow-up | Plan | `therapyPlan` | PT/OT Plan | `text` | Y |  |  |
| Orthopedic Surgery Follow-up | Plan | `medications` | Pain / Medication Plan | `text` |  |  |  |
| Orthopedic Surgery Follow-up | Plan | `dvtScreen` | DVT Prophylaxis / Screen | `select` |  |  |  |
| Orthopedic Surgery Follow-up | Plan | `nextVisit` | Next Follow-up | `date` |  |  |  |

### PM&R Evaluation — `pm_rehabilitation_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| PM&R Evaluation | Patient & Diagnosis | `patientId` | Patient | `typeahead` | Y |  |  |
| PM&R Evaluation | Patient & Diagnosis | `visitDate` | Visit Date | `date` | Y |  |  |
| PM&R Evaluation | Patient & Diagnosis | `provider` | Provider | `typeahead` | Y |  |  |
| PM&R Evaluation | Patient & Diagnosis | `primaryDx` | Primary Diagnosis / Condition | `text` | Y |  |  |
| PM&R Evaluation | Patient & Diagnosis | `visitType` | Visit Type | `select` | Y |  |  |
| PM&R Evaluation | Functional Status | `fimScore` | FIM Score (Functional Independence Measure) | `text` | Y |  |  |
| PM&R Evaluation | Functional Status | `mobilityStatus` | Mobility Status | `select` | Y |  |  |
| PM&R Evaluation | Functional Status | `adlStatus` | ADL Status | `textarea` | Y |  |  |
| PM&R Evaluation | Rehabilitation Plan | `rehabilitationGoals` | Rehabilitation Goals | `textarea` | Y |  |  |
| PM&R Evaluation | Rehabilitation Plan | `therapyPrescription` | Therapy Prescription | `textarea` | Y |  |  |
| PM&R Evaluation | Rehabilitation Plan | `equipmentNeeds` | Equipment / Home Modifications | `textarea` |  |  |  |
| PM&R Evaluation | Rehabilitation Plan | `projectedDischarge` | Projected Discharge Setting / Date | `text` | Y |  |  |

### Pulmonology Visit — `pulmonology_visit_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pulmonology Follow-up | Patient & Diagnosis | `patientId` | Patient | `typeahead` | Y |  |  |
| Pulmonology Follow-up | Patient & Diagnosis | `visitDate` | Visit Date | `date` | Y |  |  |
| Pulmonology Follow-up | Patient & Diagnosis | `provider` | Provider | `typeahead` | Y |  |  |
| Pulmonology Follow-up | Patient & Diagnosis | `primaryDx` | Primary Pulmonary Diagnosis | `select` | Y |  |  |
| Pulmonology Follow-up | Patient & Diagnosis | `visitType` | Visit Type | `select` | Y |  |  |
| Pulmonology Follow-up | Symptoms & PFT | `dyspneaScale` | mMRC Dyspnea Scale | `select` | Y |  |  |
| Pulmonology Follow-up | Symptoms & PFT | `catScore` | CAT Score (COPD Assessment Test, 0-40) | `number` |  |  |  |
| Pulmonology Follow-up | Symptoms & PFT | `exacerbationsLastYear` | COPD Exacerbations Past 12 Months | `number` |  |  |  |
| Pulmonology Follow-up | Symptoms & PFT | `symptoms` | Respiratory Symptoms | `textarea` | Y |  |  |
| Pulmonology Follow-up | Symptoms & PFT | `pftResult` | Most Recent PFT / Spirometry | `textarea` | Y |  |  |
| Pulmonology Follow-up | Medications & Plan | `inhalerRegimen` | Inhaler / Pulmonary Medications | `textarea` | Y |  |  |
| Pulmonology Follow-up | Medications & Plan | `oxygenStatus` | Supplemental Oxygen Status | `select` |  |  |  |
| Pulmonology Follow-up | Medications & Plan | `pulmPlan` | Assessment & Plan | `textarea` | Y |  |  |

### Rheumatology Visit — `rheumatology_visit_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Rheumatology Follow-up | Patient & Diagnosis | `patientId` | Patient | `typeahead` | Y |  |  |
| Rheumatology Follow-up | Patient & Diagnosis | `visitDate` | Visit Date | `date` | Y |  |  |
| Rheumatology Follow-up | Patient & Diagnosis | `provider` | Provider | `typeahead` | Y |  |  |
| Rheumatology Follow-up | Patient & Diagnosis | `primaryDx` | Primary Diagnosis | `text` | Y |  |  |
| Rheumatology Follow-up | Patient & Diagnosis | `diseaseOnset` | Disease Onset / Duration | `text` |  |  |  |
| Rheumatology Follow-up | Disease Activity | `dasScore` | Disease Activity Score (DAS-28 or equivalent) | `text` | Y |  |  |
| Rheumatology Follow-up | Disease Activity | `jointExam` | Joint Exam | `textarea` | Y |  |  |
| Rheumatology Follow-up | Disease Activity | `extraArticular` | Extra-articular Manifestations | `textarea` |  |  |  |
| Rheumatology Follow-up | Disease Activity | `patientGlobal` | Patient Global Assessment (0-10) | `select` | Y |  |  |
| Rheumatology Follow-up | Labs & Medications | `labsToday` | Key Lab Results | `textarea` | Y |  |  |
| Rheumatology Follow-up | Labs & Medications | `currentMeds` | Current Medications | `textarea` | Y |  |  |
| Rheumatology Follow-up | Labs & Medications | `immunizationsRheum` | Immunization Status (immunocompromised considerations) | `textarea` |  |  |  |
| Rheumatology Follow-up | Labs & Medications | `rheumPlan` | Assessment & Plan | `textarea` | Y |  |  |

### Transplant Follow-up — `transplant_followup_cf`

Screen: 1 page(s) · 3 section(s) · 11 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Transplant Follow-up Visit | Patient & Transplant Details | `patientId` | Patient | `typeahead` | Y |  |  |
| Transplant Follow-up Visit | Patient & Transplant Details | `visitDate` | Visit Date | `date` | Y |  |  |
| Transplant Follow-up Visit | Patient & Transplant Details | `provider` | Transplant Provider | `typeahead` | Y |  |  |
| Transplant Follow-up Visit | Patient & Transplant Details | `organType` | Transplanted Organ | `select` | Y |  |  |
| Transplant Follow-up Visit | Patient & Transplant Details | `transplantDate` | Transplant Date | `date` | Y |  |  |
| Transplant Follow-up Visit | Patient & Transplant Details | `visitContext` | Visit Context | `select` | Y |  |  |
| Transplant Follow-up Visit | Organ Function & Immunosuppression | `organFunction` | Organ Function Assessment | `textarea` | Y |  |  |
| Transplant Follow-up Visit | Organ Function & Immunosuppression | `immunosuppression` | Immunosuppression Regimen | `textarea` | Y |  |  |
| Transplant Follow-up Visit | Organ Function & Immunosuppression | `complications` | Post-transplant Complications / History | `textarea` | Y |  |  |
| Transplant Follow-up Visit | Plan & Monitoring | `nextVisit` | Next Transplant Clinic Visit | `date` |  |  |  |
| Transplant Follow-up Visit | Plan & Monitoring | `plan` | Assessment & Plan | `textarea` | Y |  |  |

### Urology Visit — `urology_visit_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Urology Follow-up | Patient & Diagnosis | `patientId` | Patient | `typeahead` | Y |  |  |
| Urology Follow-up | Patient & Diagnosis | `visitDate` | Visit Date | `date` | Y |  |  |
| Urology Follow-up | Patient & Diagnosis | `provider` | Provider | `typeahead` | Y |  |  |
| Urology Follow-up | Patient & Diagnosis | `primaryDx` | Primary Urology Diagnosis | `select` | Y |  |  |
| Urology Follow-up | Patient & Diagnosis | `visitType` | Visit Type | `select` | Y |  |  |
| Urology Follow-up | Urinary Symptoms | `ipssScore` | IPSS Score (BPH / voiding symptoms) | `select` | Y |  |  |
| Urology Follow-up | Urinary Symptoms | `symptoms` | Urinary Symptom Narrative | `textarea` | Y |  |  |
| Urology Follow-up | Labs & Plan | `psaToday` | PSA Today (ng/mL) | `number` |  |  |  |
| Urology Follow-up | Labs & Plan | `psaTrend` | PSA Trend | `select` |  |  |  |
| Urology Follow-up | Labs & Plan | `otherLabs` | Other Relevant Labs | `text` |  |  |  |
| Urology Follow-up | Labs & Plan | `currentMeds` | Current Urology Medications | `textarea` | Y |  |  |
| Urology Follow-up | Labs & Plan | `uroPlan` | Assessment & Plan | `textarea` | Y |  |  |

### Vascular Surgery — `vascular_surgery_cf`

Screen: 1 page(s) · 3 section(s) · 11 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Vascular Surgery Follow-up | Patient & Diagnosis | `patientId` | Patient | `typeahead` | Y |  |  |
| Vascular Surgery Follow-up | Patient & Diagnosis | `visitDate` | Visit Date | `date` | Y |  |  |
| Vascular Surgery Follow-up | Patient & Diagnosis | `provider` | Provider | `typeahead` | Y |  |  |
| Vascular Surgery Follow-up | Patient & Diagnosis | `primaryDx` | Primary Vascular Diagnosis | `select` | Y |  |  |
| Vascular Surgery Follow-up | Patient & Diagnosis | `visitType` | Visit Type | `select` | Y |  |  |
| Vascular Surgery Follow-up | Vascular Exam & Studies | `pulses` | Peripheral Pulses | `textarea` | Y |  |  |
| Vascular Surgery Follow-up | Vascular Exam & Studies | `abi` | ABI (Ankle-Brachial Index) | `text` | Y |  |  |
| Vascular Surgery Follow-up | Vascular Exam & Studies | `duplex` | Duplex / Ultrasound Findings | `textarea` |  |  |  |
| Vascular Surgery Follow-up | Assessment & Plan | `walking` | Claudication / Walking Distance | `select` | Y |  |  |
| Vascular Surgery Follow-up | Assessment & Plan | `medications` | Vascular Medications | `textarea` | Y |  |  |
| Vascular Surgery Follow-up | Assessment & Plan | `vascPlan` | Assessment & Plan | `textarea` | Y |  |  |

## Sports Medicine

### ACL Reconstruction — `sports_medicine_acl_reconstruction_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| ACL Reconstruction — Graft, Timing, Rehab, and Return to Sport | Graft Selection and Surgical Technique | `graft_selection` | ACL Graft Selection Algorithm (AUTOGRAFT OPTIONS: BONE-PATELLAR TENDON-BONE (BTB/BPTB): strongest fixation (bone-to-bone healing); best for elite athletes, high-pivot sports; DISADVANTAGES: donor site morbidity (anterior knee pain, patellar fracture risk, knee kneeling pain); HAMSTRING TENDON (gracilis + semitendinosus, 4-strand graft): lower donor site morbidity; less anterior knee pain; DISADVANTAGES: higher re-tear rate in younger patients (KANON, STABILITY studies); may be size-limited (diameter <8 mm = higher failure); BONE-QUAD TENDON (QT): growing popularity; excellent biomechanical properties; QUADRICEPS STRENGTH CONSIDERATION; ALLOGRAFTS: higher re-tear rate in young active patients (up to 2x); no donor site morbidity; preferred >40 years or lower-demand athletes; GRAFT DIAMETER: <8 mm hamstring = higher failure; size femoral socket accordingly; PEDIATRIC ACL: physeal-sparing techniques (all-epiphyseal) for Tanner 1-2; physeal-respecting techniques for Tanner 2-3; standard procedures for skeletally mature; AUGMENTATION: lateral extra-articular tenodesis (LET) or anterolateral ligament (ALL) reconstruction: reduces rotational laxity; reduces re-tear (STABILITY trial: BTB + LET: 50% re-tear reduction in high-risk youth) | `text` |  |  |  |
| ACL Reconstruction — Graft, Timing, Rehab, and Return to Sport | Graft Selection and Surgical Technique | `timing` | Surgical Timing and Prehabilitation | `select` |  |  |  |
| ACL Reconstruction — Graft, Timing, Rehab, and Return to Sport | Rehabilitation and Return to Sport | `rehab_protocol` | ACL Rehab Protocol Milestones (PHASE 1 (0-2 weeks): control pain + swelling; restore full extension; partial weight-bearing with crutches; quad sets + straight leg raises; PHASE 2 (2-6 weeks): full weight-bearing; bike (stationary) at 4-6 weeks; quad strengthening; closed-chain exercises; PHASE 3 (6-12 weeks): single-leg exercises; light jogging on treadmill (12 weeks if ROM + strength criteria met); PHASE 4 (3-6 months): progressive running; agility; sport-specific movements; plyometrics; PHASE 5 (6-9 months): return to training; STRENGTH CRITERIA: limb symmetry index (LSI): quad >=90% of contralateral (ideally >=90%); isokinetic testing at 60 degrees/sec; LSI <90% = higher re-tear; FUNCTIONAL TESTING: hop tests (single-leg hop; triple hop; crossover hop): LSI >=90%; Y-balance test; PSYCHOLOGICAL READINESS: ACL-RSI (ACL Return to Sport after Injury scale): fear of re-injury mediates return; psychological readiness >=65 associated with return to sport; BRIDGE PHASE: full training before game contact 4-6 weeks) | `text` |  |  |  |
| ACL Reconstruction — Graft, Timing, Rehab, and Return to Sport | Rehabilitation and Return to Sport | `rts_risk` | Return to Sport Criteria and Re-Injury Risk | `select` |  |  |  |

### Acute Sports Injury — `sports_medicine_acute_injury_cf`

Screen: 1 page(s) · 4 section(s) · 11 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Acute Musculoskeletal Injury Evaluation | Injury Details | `mechanism` | Injury Mechanism | `select` |  |  |  |
| Acute Musculoskeletal Injury Evaluation | Injury Details | `sport` | Sport / Activity Level (recreational, high school, collegiate, professional — impacts treatment urgency and RTP timeline) | `text` |  |  |  |
| Acute Musculoskeletal Injury Evaluation | Injury Details | `prior_injury` | Prior injury to same area (recurrence risk; underlying instability; imaging review needed) | `checkbox` |  |  |  |
| Acute Musculoskeletal Injury Evaluation | MSK Examination | `effusion` | Joint Effusion | `select` |  |  |  |
| Acute Musculoskeletal Injury Evaluation | MSK Examination | `ligament_test` | Ligament Stability Tests (Lachman, anterior/posterior drawer, varus/valgus stress at 0 and 30 degrees, pivot shift, McMurray, Thessaly, FABER, FADIR) | `textarea` |  |  |  |
| Acute Musculoskeletal Injury Evaluation | MSK Examination | `neurovascular` | Neurovascular exam intact (pulses, sensation, motor — check if high-energy injury or dislocation) | `checkbox` |  |  |  |
| Acute Musculoskeletal Injury Evaluation | Ottawa Rules Application | `ottawa_ankle` | Ottawa Ankle Rules (if ankle injury) | `select` |  |  |  |
| Acute Musculoskeletal Injury Evaluation | Ottawa Rules Application | `imaging` | Imaging Ordered (X-ray, MRI with or without contrast, CT — indication and region) | `text` |  |  |  |
| Acute Musculoskeletal Injury Evaluation | Acute Management | `initial_treatment` | Initial Treatment Protocol | `select` |  |  |  |
| Acute Musculoskeletal Injury Evaluation | Acute Management | `weight_bearing` | Weight-Bearing Status | `select` |  |  |  |
| Acute Musculoskeletal Injury Evaluation | Acute Management | `rtp_timeline` | Return to Play Timeline (grade I sprain 1-2 weeks; grade II 2-4 weeks; grade III / ACL 6-9 months; stress fracture 6-12 weeks — location dependent) | `text` |  |  |  |

### Ankle Instability (Lateral) — `sports_medicine_ankle_instability_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Chronic Ankle Instability — Lateral Ligament Assessment | Clinical Assessment | `stability_tests` | Clinical Stability Tests (anterior drawer test: ATFL laxity — positive if >3 mm or difference >5-10 mm vs. contralateral; talar tilt test: CFL laxity — stress inversion; Cotton test for syndesmosis; squeeze test + PTTFL tenderness + external rotation stress = syndesmosis injury; deltoid ligament — eversion stress; document pain location: anterolateral (ATFL) vs. sinus tarsi vs. posterolateral (peroneal tendons) vs. posterior impingement) | `text` |  |  |  |
| Chronic Ankle Instability — Lateral Ligament Assessment | Clinical Assessment | `cai_diagnosis` | Chronic Ankle Instability Severity | `select` |  |  |  |
| Chronic Ankle Instability — Lateral Ligament Assessment | Treatment Planning | `surgery` | Surgical Approach (if indicated) | `select` |  |  |  |
| Chronic Ankle Instability — Lateral Ligament Assessment | Treatment Planning | `rehab` | Post-surgical Rehabilitation (0-2 weeks: NWB splint; 2-6 weeks: CAM boot WB; 6-8 weeks: progressive PT — ROM, peroneal strengthening; 8-12 weeks: sport-specific training; 12-16 weeks: return to cutting/jumping/pivoting sports; dynamic balance functional testing (Y-balance, single-leg hop) before clearance; ankle lace brace for 12 months post-op with activity) | `text` |  |  |  |

### Anterior Knee Pain — `anterior_knee_pain_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Anterior Knee Pain / Patellofemoral Evaluation | History | `onset` | Onset | `select` |  |  |  |
| Anterior Knee Pain / Patellofemoral Evaluation | History | `pain_location` | Pain Location | `select` |  |  |  |
| Anterior Knee Pain / Patellofemoral Evaluation | History | `aggravating` | Aggravating Factors (stairs, squatting, prolonged sitting) | `textarea` |  |  |  |
| Anterior Knee Pain / Patellofemoral Evaluation | Physical Examination | `patellar_tracking` | Patellar Tracking | `select` |  |  |  |
| Anterior Knee Pain / Patellofemoral Evaluation | Physical Examination | `j_sign` | J-sign present (lateral patellar jump on knee extension) | `checkbox` |  |  |  |
| Anterior Knee Pain / Patellofemoral Evaluation | Physical Examination | `squinting_patella` | Squinting patella (femoral anteversion) | `checkbox` |  |  |  |
| Anterior Knee Pain / Patellofemoral Evaluation | Physical Examination | `quad_strength` | Quadriceps Strength | `select` |  |  |  |
| Anterior Knee Pain / Patellofemoral Evaluation | Physical Examination | `vmo_atrophy` | VMO atrophy / weakness noted (key contributor) | `checkbox` |  |  |  |
| Anterior Knee Pain / Patellofemoral Evaluation | Treatment Plan | `pt_referral` | Physical therapy — quadriceps / hip strengthening, VMO activation | `checkbox` |  |  |  |
| Anterior Knee Pain / Patellofemoral Evaluation | Treatment Plan | `patellar_taping` | Patellar taping (McConnell) / brace recommended | `checkbox` |  |  |  |
| Anterior Knee Pain / Patellofemoral Evaluation | Treatment Plan | `activity_modification` | Activity modification (reduce stairs/squats during acute phase) | `checkbox` |  |  |  |
| Anterior Knee Pain / Patellofemoral Evaluation | Treatment Plan | `nsaid` | NSAIDs / topical diclofenac (short-term) | `checkbox` |  |  |  |
| Anterior Knee Pain / Patellofemoral Evaluation | Treatment Plan | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Concussion — `concussion_cf`

Screen: 1 page(s) · 3 section(s) · 18 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Concussion Evaluation and Management | Injury Assessment | `mechanism` | Mechanism (direct blow, whiplash, fall) | `text` |  |  |  |
| Concussion Evaluation and Management | Injury Assessment | `loc` | Loss of consciousness at time of injury | `checkbox` |  |  |  |
| Concussion Evaluation and Management | Injury Assessment | `loc_duration` | LOC Duration (if yes) | `select` |  |  |  |
| Concussion Evaluation and Management | Injury Assessment | `pta` | Post-traumatic amnesia present | `checkbox` |  |  |  |
| Concussion Evaluation and Management | Injury Assessment | `days_since` | Days Since Injury | `number` |  |  |  |
| Concussion Evaluation and Management | Symptom Assessment (PCSS) | `headache` | Headache (0-6) | `number` |  |  |  |
| Concussion Evaluation and Management | Symptom Assessment (PCSS) | `dizziness` | Dizziness (0-6) | `number` |  |  |  |
| Concussion Evaluation and Management | Symptom Assessment (PCSS) | `cognitive_fog` | Feeling mentally foggy (0-6) | `number` |  |  |  |
| Concussion Evaluation and Management | Symptom Assessment (PCSS) | `memory_problems` | Memory problems (0-6) | `number` |  |  |  |
| Concussion Evaluation and Management | Symptom Assessment (PCSS) | `light_sensitivity` | Sensitivity to light (0-6) | `number` |  |  |  |
| Concussion Evaluation and Management | Symptom Assessment (PCSS) | `noise_sensitivity` | Sensitivity to noise (0-6) | `number` |  |  |  |
| Concussion Evaluation and Management | Symptom Assessment (PCSS) | `sleep_disturbance` | Sleep disturbance (0-6) | `number` |  |  |  |
| Concussion Evaluation and Management | Symptom Assessment (PCSS) | `emotional` | Emotional (irritability/sadness, 0-6) | `number` |  |  |  |
| Concussion Evaluation and Management | Symptom Assessment (PCSS) | `pcss_total` | PCSS Total Score | `number` |  |  |  |
| Concussion Evaluation and Management | Return-to-Play Protocol | `rtp_step` | Current RTP Step (Concussion in Sport Group) | `select` |  |  |  |
| Concussion Evaluation and Management | Return-to-Play Protocol | `academic_accommodations` | Academic accommodations letter provided (student athletes) | `checkbox` |  |  |  |
| Concussion Evaluation and Management | Return-to-Play Protocol | `neuropsych_testing` | Neuropsychological testing ordered (prolonged symptoms >30 days) | `checkbox` |  |  |  |
| Concussion Evaluation and Management | Return-to-Play Protocol | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Concussion — `sports_medicine_concussion_cf`

Screen: 1 page(s) · 4 section(s) · 26 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Concussion Evaluation and Management | Injury Event | `con_injury_date` | Date of Injury | `date` |  |  |  |
| Concussion Evaluation and Management | Injury Event | `con_mechanism` | Mechanism | `select` |  |  |  |
| Concussion Evaluation and Management | Injury Event | `con_loc` | Loss of Consciousness (LOC) | `select` |  |  |  |
| Concussion Evaluation and Management | Injury Event | `con_pta` | Post-Traumatic Amnesia (PTA) | `select` |  |  |  |
| Concussion Evaluation and Management | Injury Event | `con_red_flags` | Red Flags Screened (seizure, repeated vomiting, focal deficit, worsening HA, GCS decline) | `textarea` |  |  |  |
| Concussion Evaluation and Management | Injury Event | `con_ct_ordered` | Head CT (Canadian CT / NEXUS II criteria) | `select` |  |  |  |
| Concussion Evaluation and Management | Symptom Assessment (SCAT-6 / PCSS) | `con_days_since_injury` | Days Since Injury (this evaluation) | `number` |  |  |  |
| Concussion Evaluation and Management | Symptom Assessment (SCAT-6 / PCSS) | `con_pcss_score` | PCSS Total Score (0-132) | `number` |  |  |  |
| Concussion Evaluation and Management | Symptom Assessment (SCAT-6 / PCSS) | `con_primary_symptoms` | Primary Symptoms (headache, dizziness, fogginess, visual symptoms, nausea) | `textarea` |  |  |  |
| Concussion Evaluation and Management | Symptom Assessment (SCAT-6 / PCSS) | `con_headache_severity` | Headache Severity (0-6) | `select` |  |  |  |
| Concussion Evaluation and Management | Symptom Assessment (SCAT-6 / PCSS) | `con_dizziness` | Dizziness/Vertigo | `select` |  |  |  |
| Concussion Evaluation and Management | Symptom Assessment (SCAT-6 / PCSS) | `con_cognitive_symptoms` | Cognitive Symptoms (fogginess, memory, concentration) | `select` |  |  |  |
| Concussion Evaluation and Management | Symptom Assessment (SCAT-6 / PCSS) | `con_sleep_symptoms` | Sleep Disturbance | `select` |  |  |  |
| Concussion Evaluation and Management | Symptom Assessment (SCAT-6 / PCSS) | `con_emotional_symptoms` | Emotional/Behavioral (irritability, sadness, anxiety, emotional lability) | `textarea` |  |  |  |
| Concussion Evaluation and Management | Clinical Assessment | `con_impact_testing` | Neurocognitive Testing (ImPACT / Cogstate) | `select` |  |  |  |
| Concussion Evaluation and Management | Clinical Assessment | `con_vestibular` | Vestibular Assessment (VOMS) | `select` |  |  |  |
| Concussion Evaluation and Management | Clinical Assessment | `con_cervical` | Cervical Spine Assessment | `select` |  |  |  |
| Concussion Evaluation and Management | Clinical Assessment | `con_balance` | Balance (BESS / modified BESS) | `select` |  |  |  |
| Concussion Evaluation and Management | Clinical Assessment | `con_visual` | Vision/Oculomotor Screen | `select` |  |  |  |
| Concussion Evaluation and Management | Management and Return to Activity | `con_rts_stage` | Return-to-Sport Stage (Zurich/Berlin Consensus) | `select` |  |  |  |
| Concussion Evaluation and Management | Management and Return to Activity | `con_school_accommodations` | Academic Accommodations (if student) | `select` |  |  |  |
| Concussion Evaluation and Management | Management and Return to Activity | `con_medication` | Medication | `select` |  |  |  |
| Concussion Evaluation and Management | Management and Return to Activity | `con_rehab_referral` | Rehabilitation Referral | `select` |  |  |  |
| Concussion Evaluation and Management | Management and Return to Activity | `con_prolonged_recovery` | Prolonged Recovery (over 4 weeks) | `select` |  |  |  |
| Concussion Evaluation and Management | Management and Return to Activity | `con_cleared` | Medical Clearance Status | `select` |  |  |  |
| Concussion Evaluation and Management | Management and Return to Activity | `con_notes` | Additional Notes | `textarea` |  |  |  |

### Concussion Eval — `concussion_evaluation_cf`

Screen: 1 page(s) · 3 section(s) · 22 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Concussion / Sport-Related Head Injury Evaluation | Injury Details | `injury_date` | Date of Injury | `date` |  |  |  |
| Concussion / Sport-Related Head Injury Evaluation | Injury Details | `mechanism` | Mechanism / Sport / Activity | `text` |  |  |  |
| Concussion / Sport-Related Head Injury Evaluation | Injury Details | `loc` | Loss of consciousness (LOC) occurred (any duration is significant) | `checkbox` |  |  |  |
| Concussion / Sport-Related Head Injury Evaluation | Injury Details | `loc_duration` | LOC Duration (if applicable) | `text` |  |  |  |
| Concussion / Sport-Related Head Injury Evaluation | Injury Details | `amnesia` | Amnesia Type | `select` |  |  |  |
| Concussion / Sport-Related Head Injury Evaluation | SCAT6 / Post-Concussion Symptoms | `headache` | Headache (0-6) | `number` |  |  |  |
| Concussion / Sport-Related Head Injury Evaluation | SCAT6 / Post-Concussion Symptoms | `pressure_in_head` | Pressure in Head (0-6) | `number` |  |  |  |
| Concussion / Sport-Related Head Injury Evaluation | SCAT6 / Post-Concussion Symptoms | `neck_pain` | Neck Pain (0-6) | `number` |  |  |  |
| Concussion / Sport-Related Head Injury Evaluation | SCAT6 / Post-Concussion Symptoms | `nausea` | Nausea / Vomiting (0-6) | `number` |  |  |  |
| Concussion / Sport-Related Head Injury Evaluation | SCAT6 / Post-Concussion Symptoms | `dizziness` | Dizziness (0-6) | `number` |  |  |  |
| Concussion / Sport-Related Head Injury Evaluation | SCAT6 / Post-Concussion Symptoms | `visual_problems` | Visual Problems / Blurry Vision (0-6) | `number` |  |  |  |
| Concussion / Sport-Related Head Injury Evaluation | SCAT6 / Post-Concussion Symptoms | `balance_problems` | Balance Problems (0-6) | `number` |  |  |  |
| Concussion / Sport-Related Head Injury Evaluation | SCAT6 / Post-Concussion Symptoms | `sensitivity_light` | Sensitivity to Light (0-6) | `number` |  |  |  |
| Concussion / Sport-Related Head Injury Evaluation | SCAT6 / Post-Concussion Symptoms | `sensitivity_noise` | Sensitivity to Noise (0-6) | `number` |  |  |  |
| Concussion / Sport-Related Head Injury Evaluation | SCAT6 / Post-Concussion Symptoms | `feeling_slowed` | Feeling Slowed Down (0-6) | `number` |  |  |  |
| Concussion / Sport-Related Head Injury Evaluation | SCAT6 / Post-Concussion Symptoms | `fogginess` | Feeling Like in a Fog (0-6) | `number` |  |  |  |
| Concussion / Sport-Related Head Injury Evaluation | SCAT6 / Post-Concussion Symptoms | `concentration` | Difficulty Concentrating (0-6) | `number` |  |  |  |
| Concussion / Sport-Related Head Injury Evaluation | SCAT6 / Post-Concussion Symptoms | `memory_difficulty` | Difficulty Remembering (0-6) | `number` |  |  |  |
| Concussion / Sport-Related Head Injury Evaluation | Return to Play / Learn | `rtp_stage` | Current RTP Stage (gradual, 24h per step) | `select` |  |  |  |
| Concussion / Sport-Related Head Injury Evaluation | Return to Play / Learn | `school_accommodations` | Academic accommodations recommended (reduced screen time, extra time) | `checkbox` |  |  |  |
| Concussion / Sport-Related Head Injury Evaluation | Return to Play / Learn | `red_flags_absent` | Red flags absent (no skull fracture, ICH, focal neuro deficits, repeated vomiting, GCS <15) | `checkbox` |  |  |  |
| Concussion / Sport-Related Head Injury Evaluation | Return to Play / Learn | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Concussion Protocol — `sports_medicine_concussion_protocol_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Concussion / Sport-Related Head Injury Protocol | Acute Sideline Assessment | `scat6_immediate` | Immediate On-Field Assessment | `select` |  |  |  |
| Concussion / Sport-Related Head Injury Protocol | Acute Sideline Assessment | `loc` | Loss of Consciousness | `select` |  |  |  |
| Concussion / Sport-Related Head Injury Protocol | Acute Sideline Assessment | `scat6_symptoms` | SCAT6 Symptom Score (22 symptoms rated 0-6; total score 0-132; baseline comparison essential) | `number` |  |  |  |
| Concussion / Sport-Related Head Injury Protocol | Acute Sideline Assessment | `maddocks_score` | Maddocks Questions Score (orientation: location, time of game, last score, opposing team, last game; 5 = normal) | `number` |  |  |  |
| Concussion / Sport-Related Head Injury Protocol | Office Follow-Up Assessment | `days_post_injury` | Days Since Injury | `number` |  |  |  |
| Concussion / Sport-Related Head Injury Protocol | Office Follow-Up Assessment | `current_symptoms` | Current Symptom Burden (headache, photophobia, phonophobia, cognitive fog, sleep disturbance, mood changes, balance; compare to SCAT6 baseline) | `textarea` |  |  |  |
| Concussion / Sport-Related Head Injury Protocol | Office Follow-Up Assessment | `cognitive_testing` | Cognitive Assessment (ImPACT, Cogstate, or SCAT6 cognitive section; baseline comparison; memory, reaction time, processing speed) | `text` |  |  |  |
| Concussion / Sport-Related Head Injury Protocol | Office Follow-Up Assessment | `balance` | Balance Testing (BESS — Balance Error Scoring System; or clinical balance exam; tandem gait) | `text` |  |  |  |
| Concussion / Sport-Related Head Injury Protocol | Return to Play Protocol (Graduated) | `rtp_stage` | Current RTP Protocol Stage (Zurich/CISG 6-step) | `select` |  |  |  |
| Concussion / Sport-Related Head Injury Protocol | Return to Play Protocol (Graduated) | `prolonged_recovery` | Prolonged recovery (>4 weeks symptomatic) — consider: physical therapy for cervicogenic/vestibular component, neuropsychology referral, graduated aerobic program (supervised), specialist evaluation | `checkbox` |  |  |  |

### Concussion Return to Play — `sports_med_concussion_rtp_cf`

Screen: 1 page(s) · 4 section(s) · 32 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Concussion Management and Return-to-Play Protocol | Injury Event and Initial Presentation | `conc_injury_date` | Date of Injury | `date` |  |  |  |
| Concussion Management and Return-to-Play Protocol | Injury Event and Initial Presentation | `conc_visit_date` | Date of This Assessment | `date` |  |  |  |
| Concussion Management and Return-to-Play Protocol | Injury Event and Initial Presentation | `conc_days_since_injury` | Days Since Injury | `number` |  |  |  |
| Concussion Management and Return-to-Play Protocol | Injury Event and Initial Presentation | `conc_sport` | Sport and Position | `text` |  |  |  |
| Concussion Management and Return-to-Play Protocol | Injury Event and Initial Presentation | `conc_mechanism` | Mechanism of Injury | `select` |  |  |  |
| Concussion Management and Return-to-Play Protocol | Injury Event and Initial Presentation | `conc_loc` | Loss of Consciousness | `select` |  |  |  |
| Concussion Management and Return-to-Play Protocol | Injury Event and Initial Presentation | `conc_pta` | Post-Traumatic Amnesia | `select` |  |  |  |
| Concussion Management and Return-to-Play Protocol | Injury Event and Initial Presentation | `conc_prior_concussions` | Number of Prior Concussions | `number` |  |  |  |
| Concussion Management and Return-to-Play Protocol | Injury Event and Initial Presentation | `conc_red_flags` | Red Flag Symptoms (requiring immediate emergency evaluation) | `select` |  |  |  |
| Concussion Management and Return-to-Play Protocol | SCAT Symptom Evaluation | `conc_headache` | Headache Severity (0-6) | `select` |  |  |  |
| Concussion Management and Return-to-Play Protocol | SCAT Symptom Evaluation | `conc_pressure_in_head` | Pressure in Head (0-6) | `select` |  |  |  |
| Concussion Management and Return-to-Play Protocol | SCAT Symptom Evaluation | `conc_neck_pain` | Neck Pain (0-6) | `select` |  |  |  |
| Concussion Management and Return-to-Play Protocol | SCAT Symptom Evaluation | `conc_dizziness` | Dizziness or Balance Problems (0-6) | `select` |  |  |  |
| Concussion Management and Return-to-Play Protocol | SCAT Symptom Evaluation | `conc_visual` | Blurred or Double Vision (0-6) | `select` |  |  |  |
| Concussion Management and Return-to-Play Protocol | SCAT Symptom Evaluation | `conc_light_sensitivity` | Sensitivity to Light (0-6) | `select` |  |  |  |
| Concussion Management and Return-to-Play Protocol | SCAT Symptom Evaluation | `conc_noise_sensitivity` | Sensitivity to Noise (0-6) | `select` |  |  |  |
| Concussion Management and Return-to-Play Protocol | SCAT Symptom Evaluation | `conc_cognitive` | Feeling Slow or Foggy (0-6) | `select` |  |  |  |
| Concussion Management and Return-to-Play Protocol | SCAT Symptom Evaluation | `conc_emotion` | Emotional Changes — Irritability or Sadness (0-6) | `select` |  |  |  |
| Concussion Management and Return-to-Play Protocol | SCAT Symptom Evaluation | `conc_sleep` | Sleep Difficulty or Fatigue (0-6) | `select` |  |  |  |
| Concussion Management and Return-to-Play Protocol | SCAT Symptom Evaluation | `conc_total_symptom_score` | Total Symptom Severity Score (0-132) | `number` |  |  |  |
| Concussion Management and Return-to-Play Protocol | Cognitive and Vestibular Assessment | `conc_sac_orientation` | SAC Orientation Score (0-5) | `select` |  |  |  |
| Concussion Management and Return-to-Play Protocol | Cognitive and Vestibular Assessment | `conc_immediate_recall` | Immediate Memory Score (word list — 0-15) | `select` |  |  |  |
| Concussion Management and Return-to-Play Protocol | Cognitive and Vestibular Assessment | `conc_delayed_recall` | Delayed Recall Score (0-5) | `select` |  |  |  |
| Concussion Management and Return-to-Play Protocol | Cognitive and Vestibular Assessment | `conc_balance_bess` | BESS Balance Testing (errors) | `select` |  |  |  |
| Concussion Management and Return-to-Play Protocol | Cognitive and Vestibular Assessment | `conc_vestibular_oculomotor` | Vestibular / Oculomotor Screen | `select` |  |  |  |
| Concussion Management and Return-to-Play Protocol | Return-to-Play Protocol and Clearance | `conc_rtp_stage` | Current Stage of Graded Return-to-Play Protocol | `select` |  |  |  |
| Concussion Management and Return-to-Play Protocol | Return-to-Play Protocol and Clearance | `conc_rtp_symptom_free` | Symptom-Free Status | `select` |  |  |  |
| Concussion Management and Return-to-Play Protocol | Return-to-Play Protocol and Clearance | `conc_school_protocol` | Academic (Return-to-Learn) Status | `select` |  |  |  |
| Concussion Management and Return-to-Play Protocol | Return-to-Play Protocol and Clearance | `conc_referrals` | Specialist Referrals | `select` |  |  |  |
| Concussion Management and Return-to-Play Protocol | Return-to-Play Protocol and Clearance | `conc_cleared` | Medical Clearance Decision | `select` |  |  |  |
| Concussion Management and Return-to-Play Protocol | Return-to-Play Protocol and Clearance | `conc_next_visit` | Next Concussion Follow-Up Date | `date` |  |  |  |
| Concussion Management and Return-to-Play Protocol | Return-to-Play Protocol and Clearance | `conc_notes` | Concussion Notes and Instructions to Patient and Coach | `textarea` |  |  |  |

### Environmental Illness — `sports_medicine_environmental_illness_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Heat Illness, EAH, Altitude Sickness — Diagnosis and Emergency Management | Heat Illness: Spectrum and Management | `heat_overview` | Heat Cramps, Heat Exhaustion, and Heat Stroke Classification — Classic vs. Exertional, CNS Dysfunction Definition, and Gold Standard Rectal Temperature Measurement (HEAT ILLNESS SPECTRUM: HEAT CRAMPS: PAINFUL MUSCLE SPASMS (legs; calves; abdomen; hands); during or after exercise; CAUSE: salt + fluid loss from sweating; TREATMENT: REST; fluids (PO or IV NaCl); stretching; sodium supplementation; HEAT SYNCOPE: LOSS OF CONSCIOUSNESS; VASODILATION + VENOUS POOLING in heat; ORTHOSTATIC HYPOTENSION on standing; TREATMENT: SUPINE POSITION; COOL + REHYDRATE; benign if brief; HEAT EXHAUSTION: CORE TEMPERATURE: usually <40 C (104 F); SYMPTOMS: HEAVY SWEATING; WEAKNESS; NAUSEA; HEADACHE; DIZZINESS; PALE/MOIST SKIN; NORMAL OR SLIGHTLY ALTERED MENTAL STATUS; NO SIGNIFICANT CNS DYSFUNCTION; DIAGNOSIS OF EXCLUSION (rule out heat stroke); TREATMENT: REMOVE FROM HEAT; SUPINE + LEGS ELEVATED; AGGRESSIVE ORAL HYDRATION; IV 0.9% NORMAL SALINE if unable to drink; COOL ENVIRONMENT; MONITOR for progression to heat stroke; HEAT STROKE: DEFINITION: CORE TEMPERATURE >40 C (104 F) + CNS DYSFUNCTION; CNS DYSFUNCTION: CONFUSION; DISORIENTATION; LOSS OF CONSCIOUSNESS; SEIZURES; BEHAVIORAL CHANGE; CLASSIC HEAT STROKE: ELDERLY; CHRONICALLY ILL; HOT ENVIRONMENT without exercise; NO SWEATING (anhidrosis in some); EXERTIONAL HEAT STROKE (EHS): ATHLETES; MILITARY; YOUNG HEALTHY; DURING STRENUOUS EXERCISE; MAY STILL BE SWEATING; BOTH ARE MEDICAL EMERGENCIES; TEMPERATURE MEASUREMENT: RECTAL TEMPERATURE: GOLD STANDARD (most accurate in exercise); AXILLARY: UNRELIABLE; ORAL: inaccurate in exercising athlete; TYMPANIC: inaccurate; RECTAL TEMPERATURE >40 C + CNS CHANGE = HEAT STROKE; EHS COMPLICATIONS: RHABDOMYOLYSIS (very common); AKI; LIVER FAILURE (AST/ALT >3000 U/L); DIC; CARDIAC ARRHYTHMIA; multi-organ failure; ELECTROLYTES: HYPONATREMIA (volume replacement); HYPOKALEMIA; HYPERKALEMIA (rhabdomyolysis); HYPOCALCEMIA (rhabdomyolysis); PATHOPHYSIOLOGY: DIRECT CELLULAR TOXICITY of hyperthermia; COAGULATION ACTIVATION; INFLAMMATORY CYTOKINE CASCADE; ENDOTOXIN TRANSLOCATION (gut barrier breakdown) | `text` |  |  |  |
| Heat Illness, EAH, Altitude Sickness — Diagnosis and Emergency Management | Heat Illness: Spectrum and Management | `heat_cooling` | Cold Water Immersion Gold-Standard EHS Cooling, Evaporative Cooling Technique, Dantrolene vs. No Role, and Exercise-Associated Hyponatremia (EAH) Hypotonic Saline Treatment | `select` |  |  |  |
| Heat Illness, EAH, Altitude Sickness — Diagnosis and Emergency Management | Altitude Illness: AMS, HACE, HAPE | `altitude_overview` | Lake Louise Score AMS Diagnosis, HACE Clinical Features, HAPE SIPA 1991 Lake Louise, and Acclimatization Physiology (ALTITUDE ILLNESS: PATHOPHYSIOLOGY: HYPOBARIC HYPOXIA (reduced atmospheric O2); HYPERVENTILATION (hypocapnia; respiratory alkalosis); CEREBRAL VASODILATION (CO2 reduction); INCREASED SYMPATHETIC TONE; PULMONARY HYPERTENSION (hypoxic pulmonary vasoconstriction); FLUID SHIFT; ALTITUDE ZONES: HIGH ALTITUDE: 2500-3500 m (8200-11,500 ft); VERY HIGH: 3500-5500 m; EXTREME: >5500 m (>18,000 ft); ACUTE MOUNTAIN SICKNESS (AMS): MOST COMMON altitude illness; LAKE LOUISE SCORE (LLS) 2018: HEADACHE (required): 0-3; GASTROINTESTINAL: 0-3; FATIGUE/WEAKNESS: 0-3; DIZZINESS/LIGHTHEADEDNESS: 0-3; AMS: HEADACHE + TOTAL LLS >=3; ONSET: 2-12h after ascent to altitude; ACCLIMATIZATION: gradual improvement over 1-4 days; SYMPTOMS: HEADACHE (cardinal); NAUSEA; ANOREXIA; FATIGUE; DIZZINESS; POOR SLEEP; HIGH-ALTITUDE CEREBRAL EDEMA (HACE): SEVERE END-SPECTRUM of AMS; ATAXIA (truncal; heel-to-toe difficulty): key early sign; ALTERED MENTAL STATUS (AMS = Altered Mental Status in HACE); LETHARGY; CONFUSION; STUPOR; COMA; MRI: CORPUS CALLOSUM T2/FLAIR changes; HIGH-ALTITUDE PULMONARY EDEMA (HAPE): MOST DEADLY ALTITUDE ILLNESS; LAKE LOUISE/SIPA CRITERIA 1991: SYMPTOMS (>=2 of): exertional dyspnea; cough; weakness; chest tightness; SIGNS (>=2 of): crackles or wheeze; central cyanosis; tachypnea; tachycardia; CXR: BILATERAL PATCHY INFILTRATES (non-cardiogenic pulmonary edema); ONSET: 2-4 days at new altitude; RISK FACTORS: INDIVIDUAL SUSCEPTIBILITY (previous HAPE major risk); rapid ascent; high altitude; exercise; PATHOPHYSIOLOGY: UNEVEN PULMONARY VASOCONSTRICTION; elevated pulmonary artery pressure; alveolar edema; inflammatory component; ACCLIMATIZATION PHYSIOLOGY: INCREASED BREATHING RATE (immediate); INCREASED EPO (renal; delayed days); INCREASED RBC + HEMOGLOBIN (weeks); 2,3-DPG increase (right-shifts O2-Hb curve); CEREBRAL AUTOREGULATION adjustments | `text` |  |  |  |
| Heat Illness, EAH, Altitude Sickness — Diagnosis and Emergency Management | Altitude Illness: AMS, HACE, HAPE | `altitude_treatment` | Altitude Illness Treatment: Descent Priority, Acetazolamide Prophylaxis/Treatment, Dexamethasone HACE, Nifedipine HAPE, and Gamow Bag | `select` |  |  |  |

### Exercise Testing — `sports_medicine_exercise_testing_cf`

Screen: 1 page(s) · 2 section(s) · 8 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Exercise Testing and Exercise Prescription | Exercise Test Results | `test_type` | Exercise Test Type | `select` |  |  |  |
| Exercise Testing and Exercise Prescription | Exercise Test Results | `vo2_max` | VO2 max (mL/kg/min; peak/maximal; <14 = very poor; 35-45 = average fit adult; >55 = elite endurance athlete) | `number` |  |  |  |
| Exercise Testing and Exercise Prescription | Exercise Test Results | `mets_achieved` | Peak METs Achieved (1 MET = 3.5 mL/kg/min O2; <5 METs = poor; >10 METs = good; >12 METs = excellent fitness; surgical risk threshold: >=4 METs) | `number` |  |  |  |
| Exercise Testing and Exercise Prescription | Exercise Test Results | `anaerobic_threshold` | Anaerobic / Ventilatory Threshold (AT) as % of VO2 max (normal 50-60%; reduced in cardiac or pulmonary limitation) | `number` |  |  |  |
| Exercise Testing and Exercise Prescription | Exercise Prescription (FITT-VP) | `frequency` | Frequency | `select` |  |  |  |
| Exercise Testing and Exercise Prescription | Exercise Prescription (FITT-VP) | `intensity` | Intensity | `select` |  |  |  |
| Exercise Testing and Exercise Prescription | Exercise Prescription (FITT-VP) | `target_hr` | Target Heart Rate Range (Karvonen formula: THR = [(HRmax - HRrest) x %intensity] + HRrest; or VO2-derived HR from CPET at target %VO2) | `text` |  |  |  |
| Exercise Testing and Exercise Prescription | Exercise Prescription (FITT-VP) | `type` | Exercise Mode (aerobic: walking, cycling, swimming; resistance training 2-3x/week: compound movements, progressive overload; flexibility + balance for older adults) | `text` |  |  |  |

### Hip FAI / Labrum — `sports_medicine_hip_pathology_cf`

Screen: 1 page(s) · 3 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hip Pathology Assessment — FAI and Labral Tear | FAI Classification | `fai_morphology` | FAI Morphology | `select` |  |  |  |
| Hip Pathology Assessment — FAI and Labral Tear | FAI Classification | `labral_status` | Labral Tear Classification | `select` |  |  |  |
| Hip Pathology Assessment — FAI and Labral Tear | Physical Examination Findings | `impingement_tests` | Impingement Tests (FADIR: flexion-adduction-internal rotation = anterior impingement — most sensitive; FABER: flexion-abduction-external rotation = posterior impingement + SI joint; Stinchfield = flexed hip resistance; log roll; Thomas test for flexion contracture; Ober for iliotibial band; document ROM degrees: flexion/extension/IR/ER) | `text` |  |  |  |
| Hip Pathology Assessment — FAI and Labral Tear | Physical Examination Findings | `sport` | Sport and Activity Level (soccer/football/dance/hockey most common FAI sports; position (goalkeeper, offensive lineman); Tegner activity score; UCLA activity scale; document time loss from sport; prior injections — diagnostic value of intra-articular corticosteroid; if relief confirms intra-articular source) | `text` |  |  |  |
| Hip Pathology Assessment — FAI and Labral Tear | Treatment Planning | `treatment_plan` | Treatment Plan | `select` |  |  |  |

### Knee Injury — `sports_medicine_knee_injury_cf`

Screen: 1 page(s) · 4 section(s) · 24 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Knee Injury Evaluation | Injury History | `knee_injury_date` | Date of Injury | `date` |  |  |  |
| Knee Injury Evaluation | Injury History | `knee_mechanism` | Mechanism of Injury | `select` |  |  |  |
| Knee Injury Evaluation | Injury History | `knee_pop_felt` | Audible or Felt Pop at Time of Injury | `select` |  |  |  |
| Knee Injury Evaluation | Injury History | `knee_immediate_swelling` | Swelling Onset | `select` |  |  |  |
| Knee Injury Evaluation | Injury History | `knee_prior_injuries` | Prior Knee Injuries (prior ACL, surgeries, same knee) | `textarea` |  |  |  |
| Knee Injury Evaluation | Physical Examination | `knee_effusion` | Effusion | `select` |  |  |  |
| Knee Injury Evaluation | Physical Examination | `knee_lachman` | Lachman Test | `select` |  |  |  |
| Knee Injury Evaluation | Physical Examination | `knee_pivot_shift` | Pivot Shift Test | `select` |  |  |  |
| Knee Injury Evaluation | Physical Examination | `knee_mcl_lcl` | MCL / LCL Valgus-Varus Stress Testing | `select` |  |  |  |
| Knee Injury Evaluation | Physical Examination | `knee_meniscal_tests` | Meniscal Tests (McMurray, Thessaly) | `select` |  |  |  |
| Knee Injury Evaluation | Physical Examination | `knee_pcl_posterior_drawer` | Posterior Drawer / PCL Assessment | `select` |  |  |  |
| Knee Injury Evaluation | Physical Examination | `knee_rom` | Range of Motion (extension/flexion degrees) | `text` |  |  |  |
| Knee Injury Evaluation | Imaging | `knee_xray` | Plain Radiograph | `select` |  |  |  |
| Knee Injury Evaluation | Imaging | `knee_mri_date` | MRI Date | `date` |  |  |  |
| Knee Injury Evaluation | Imaging | `knee_mri_acl` | MRI ACL Finding | `select` |  |  |  |
| Knee Injury Evaluation | Imaging | `knee_mri_meniscus` | MRI Meniscal Finding | `select` |  |  |  |
| Knee Injury Evaluation | Imaging | `knee_mri_other` | Other MRI Findings (bone bruise, cartilage, MCL/PCL, posterolateral corner) | `textarea` |  |  |  |
| Knee Injury Evaluation | Treatment Plan | `knee_acl_treatment` | ACL Treatment Decision | `select` |  |  |  |
| Knee Injury Evaluation | Treatment Plan | `knee_meniscus_treatment` | Meniscal Treatment | `select` |  |  |  |
| Knee Injury Evaluation | Treatment Plan | `knee_preop_prehab` | Prehabilitation (before ACLR) | `select` |  |  |  |
| Knee Injury Evaluation | Treatment Plan | `knee_brace` | Bracing | `select` |  |  |  |
| Knee Injury Evaluation | Treatment Plan | `knee_rts_criteria` | Return-to-Sport Criteria (post-ACLR) | `select` |  |  |  |
| Knee Injury Evaluation | Treatment Plan | `knee_orthopedics_referral` | Orthopedic Surgery Referral | `select` |  |  |  |
| Knee Injury Evaluation | Treatment Plan | `knee_notes` | Additional Notes | `textarea` |  |  |  |

### MSK Injection — `sports_medicine_injection_cf`

Screen: 1 page(s) · 2 section(s) · 6 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Musculoskeletal Injection Procedure | Injection Details | `target` | Injection Target | `select` |  |  |  |
| Musculoskeletal Injection Procedure | Injection Details | `guidance` | Imaging Guidance | `select` |  |  |  |
| Musculoskeletal Injection Procedure | Injection Details | `injectate` | Injectate | `select` |  |  |  |
| Musculoskeletal Injection Procedure | Post-Injection | `rest_period` | Rest Period (24-48h relative rest after corticosteroid injection; return to sport 1-3 days; PRP: rest 2-3 days; no NSAID for 2 weeks post-PRP) | `text` |  |  |  |
| Musculoskeletal Injection Procedure | Post-Injection | `frequency_limit` | Injection Frequency Limits (corticosteroid: max 3-4 per year per joint — tendon/cartilage risk; hyaluronic acid: once per season; PRP: no established limit) | `text` |  |  |  |
| Musculoskeletal Injection Procedure | Post-Injection | `adverse_events` | Adverse Events to Counsel (injection flare 24-48h; infection <0.01%; skin depigmentation/fat atrophy if superficial corticosteroid; hyperglycemia 1-3 days in diabetics) | `textarea` |  |  |  |

### Pre-Participation PE — `preparticipation_physical_cf`

Screen: 1 page(s) · 3 section(s) · 19 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pre-Participation Physical Examination (AHA 14-Element History + Exam) | Cardiovascular History Screening (AHA 14 Elements) | `exertional_chest_pain` | 1. Exertional chest pain / discomfort | `checkbox` |  |  |  |
| Pre-Participation Physical Examination (AHA 14-Element History + Exam) | Cardiovascular History Screening (AHA 14 Elements) | `unexplained_syncope` | 2. Unexplained syncope / near-syncope (during or after exercise) | `checkbox` |  |  |  |
| Pre-Participation Physical Examination (AHA 14-Element History + Exam) | Cardiovascular History Screening (AHA 14 Elements) | `exertional_dyspnea` | 3. Excessive exertional dyspnea / fatigue (unexplained) | `checkbox` |  |  |  |
| Pre-Participation Physical Examination (AHA 14-Element History + Exam) | Cardiovascular History Screening (AHA 14 Elements) | `murmur` | 4. Prior recognition of a heart murmur | `checkbox` |  |  |  |
| Pre-Participation Physical Examination (AHA 14-Element History + Exam) | Cardiovascular History Screening (AHA 14 Elements) | `elevated_bp` | 5. Elevated systemic blood pressure | `checkbox` |  |  |  |
| Pre-Participation Physical Examination (AHA 14-Element History + Exam) | Cardiovascular History Screening (AHA 14 Elements) | `prior_restriction` | 6. Prior restriction from sports participation for a cardiac reason | `checkbox` |  |  |  |
| Pre-Participation Physical Examination (AHA 14-Element History + Exam) | Cardiovascular History Screening (AHA 14 Elements) | `prior_cardiac_workup` | 7. Prior testing (ECG, echocardiogram, stress test) for a cardiac reason | `checkbox` |  |  |  |
| Pre-Participation Physical Examination (AHA 14-Element History + Exam) | Cardiovascular History Screening (AHA 14 Elements) | `premature_scd_family` | 8. Premature SCD in relative <50 yr (↑ risk genetic cardiomyopathy) | `checkbox` |  |  |  |
| Pre-Participation Physical Examination (AHA 14-Element History + Exam) | Cardiovascular History Screening (AHA 14 Elements) | `disability_relative` | 9. Disability from heart disease in close relative <50 yr | `checkbox` |  |  |  |
| Pre-Participation Physical Examination (AHA 14-Element History + Exam) | Cardiovascular History Screening (AHA 14 Elements) | `known_cardiac_condition` | 10. Knowledge of family cardiac condition (LQTS / Brugada / Marfan / HCM / DCM) | `checkbox` |  |  |  |
| Pre-Participation Physical Examination (AHA 14-Element History + Exam) | Physical Examination | `bp` | Blood Pressure (both arms) | `text` |  |  |  |
| Pre-Participation Physical Examination (AHA 14-Element History + Exam) | Physical Examination | `heart_rate` | Heart Rate (bpm) | `number` |  |  |  |
| Pre-Participation Physical Examination (AHA 14-Element History + Exam) | Physical Examination | `murmur_type` | Cardiac Auscultation Finding | `select` |  |  |  |
| Pre-Participation Physical Examination (AHA 14-Element History + Exam) | Physical Examination | `marfan_features` | Marfan syndrome features (tall, arm span > height, high arch palate, pectus, ectopia lentis) | `checkbox` |  |  |  |
| Pre-Participation Physical Examination (AHA 14-Element History + Exam) | Clearance Decision | `ecg_ordered` | ECG ordered (if AHA element positive, murmur, family history SCD) | `checkbox` |  |  |  |
| Pre-Participation Physical Examination (AHA 14-Element History + Exam) | Clearance Decision | `echo_ordered` | Echocardiogram ordered (murmur + dyspnea, or Marfan features) | `checkbox` |  |  |  |
| Pre-Participation Physical Examination (AHA 14-Element History + Exam) | Clearance Decision | `clearance_status` | Clearance Status | `select` |  |  |  |
| Pre-Participation Physical Examination (AHA 14-Element History + Exam) | Clearance Decision | `activity_restriction` | Activity Restrictions (if any) | `text` |  |  |  |
| Pre-Participation Physical Examination (AHA 14-Element History + Exam) | Clearance Decision | `notes` | Notes / Other Findings | `textarea` |  |  |  |

### Shoulder Instability — `shoulder_instability_cf`

Screen: 1 page(s) · 4 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Shoulder Instability Evaluation | Dislocation History | `dislocation_count` | Number of Dislocations (lifetime) | `number` |  |  |  |
| Shoulder Instability Evaluation | Dislocation History | `direction` | Direction of Instability | `select` |  |  |  |
| Shoulder Instability Evaluation | Dislocation History | `initial_age` | Age at First Dislocation | `number` |  |  |  |
| Shoulder Instability Evaluation | Physical Examination | `apprehension_sign` | Apprehension sign positive (anterior at 90° abduction + ER) | `checkbox` |  |  |  |
| Shoulder Instability Evaluation | Physical Examination | `relocation_test` | Relocation test positive (apprehension relieved by posterior force) | `checkbox` |  |  |  |
| Shoulder Instability Evaluation | Physical Examination | `sulcus_sign` | Sulcus sign positive (MDI — inferior laxity) | `checkbox` |  |  |  |
| Shoulder Instability Evaluation | Physical Examination | `beighton_score` | Beighton Hypermobility Score (0-9; ≥5 = generalized laxity) | `number` |  |  |  |
| Shoulder Instability Evaluation | Imaging | `xray_bankart` | Bony Bankart (glenoid rim fracture on X-ray/CT) | `checkbox` |  |  |  |
| Shoulder Instability Evaluation | Imaging | `hill_sachs` | Hill-Sachs lesion on MRI / CT (>20% engaging = surgery) | `checkbox` |  |  |  |
| Shoulder Instability Evaluation | Imaging | `labral_tear` | Labral tear (Bankart / SLAP) on MRI arthrogram | `checkbox` |  |  |  |
| Shoulder Instability Evaluation | Treatment | `first_dislocation_rx` | Management Strategy | `select` |  |  |  |
| Shoulder Instability Evaluation | Treatment | `immobilization` | Immobilization Duration (after acute dislocation) | `text` |  |  |  |
| Shoulder Instability Evaluation | Treatment | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Sports Injury — `sports_medicine_injury_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Sports Medicine Injury Evaluation | Injury Details | `injury_type` | Injury Type | `select` |  |  |  |
| Sports Medicine Injury Evaluation | Injury Details | `body_region` | Anatomic Region | `select` |  |  |  |
| Sports Medicine Injury Evaluation | Injury Details | `mechanism` | Mechanism of Injury | `text` |  |  |  |
| Sports Medicine Injury Evaluation | Injury Details | `days_since_injury` | Days Since Injury | `number` |  |  |  |
| Sports Medicine Injury Evaluation | Injury Details | `sport_activity` | Sport / Activity | `text` |  |  |  |
| Sports Medicine Injury Evaluation | Severity and Exam | `grade` | Injury Grade (if sprain/strain) | `select` |  |  |  |
| Sports Medicine Injury Evaluation | Severity and Exam | `mri_ordered` | MRI ordered | `checkbox` |  |  |  |
| Sports Medicine Injury Evaluation | Severity and Exam | `xray_done` | X-ray obtained | `checkbox` |  |  |  |
| Sports Medicine Injury Evaluation | Severity and Exam | `swelling` | Swelling / effusion present | `checkbox` |  |  |  |
| Sports Medicine Injury Evaluation | Treatment and Return-to-Play | `immediate_management` | Immediate Management | `select` |  |  |  |
| Sports Medicine Injury Evaluation | Treatment and Return-to-Play | `return_to_play_timeline` | Estimated Return-to-Play | `select` |  |  |  |
| Sports Medicine Injury Evaluation | Treatment and Return-to-Play | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Stress Fracture — `stress_fracture_cf`

Screen: 1 page(s) · 3 section(s) · 11 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Stress Fracture / Stress Reaction Evaluation | History | `location` | Anatomic Location | `select` |  |  |  |
| Stress Fracture / Stress Reaction Evaluation | History | `training_error` | Training Error (sudden mileage increase, change in surface, new shoes) | `textarea` |  |  |  |
| Stress Fracture / Stress Reaction Evaluation | History | `female_athlete_triad` | Female athlete triad / RED-S risk factors (low energy availability, menstrual dysfunction) | `checkbox` |  |  |  |
| Stress Fracture / Stress Reaction Evaluation | Imaging Grade | `xray_result` | X-Ray Finding | `select` |  |  |  |
| Stress Fracture / Stress Reaction Evaluation | Imaging Grade | `mri_grade` | MRI Grade (Arendt & Griffiths) | `select` |  |  |  |
| Stress Fracture / Stress Reaction Evaluation | Treatment and Return to Activity | `nwb_crutches` | Non-weight-bearing / crutches (high-risk sites: femoral neck tension, navicular, Jones 5th MT) | `checkbox` |  |  |  |
| Stress Fracture / Stress Reaction Evaluation | Treatment and Return to Activity | `cam_boot` | CAM boot (low-risk sites with persistent pain) | `checkbox` |  |  |  |
| Stress Fracture / Stress Reaction Evaluation | Treatment and Return to Activity | `activity_restriction` | Activity Restriction Duration (weeks) | `text` |  |  |  |
| Stress Fracture / Stress Reaction Evaluation | Treatment and Return to Activity | `vit_d_calcium` | Vitamin D + calcium supplementation ordered | `checkbox` |  |  |  |
| Stress Fracture / Stress Reaction Evaluation | Treatment and Return to Activity | `surgical_consult` | Orthopedic / surgical consult (high-risk, tension side femoral neck, complete Jones) | `checkbox` |  |  |  |
| Stress Fracture / Stress Reaction Evaluation | Treatment and Return to Activity | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Tendinopathy / Overuse — `sports_medicine_overuse_tendinopathy_cf`

Screen: 1 page(s) · 2 section(s) · 6 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Overuse Injuries and Tendinopathy Management | Tendinopathy Diagnosis | `condition` | Overuse Condition | `select` |  |  |  |
| Overuse Injuries and Tendinopathy Management | Tendinopathy Diagnosis | `visa_score` | VISA Score (condition-specific severity: VISA-P for patellar 0-100; VISA-A for Achilles 0-100; 100 = asymptomatic athlete) | `number` |  |  |  |
| Overuse Injuries and Tendinopathy Management | Tendinopathy Diagnosis | `duration` | Duration of Symptoms | `select` |  |  |  |
| Overuse Injuries and Tendinopathy Management | Rehabilitation Treatment | `loading_protocol` | Tendon Loading Protocol | `select` |  |  |  |
| Overuse Injuries and Tendinopathy Management | Rehabilitation Treatment | `injection` | Injection Therapy | `select` |  |  |  |
| Overuse Injuries and Tendinopathy Management | Rehabilitation Treatment | `adjuncts` | Adjunct Modalities (ESWT — extracorporeal shockwave therapy; TENS; acupuncture; NSAIDs — short-term acute phase only; education on load management) | `text` |  |  |  |
