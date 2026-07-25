# CF Tracking — Field-Level Detail (part 31 of 40)

Companion to [PracticeForceOneCFTracking](PracticeForceOneCFTracking). Domains in this part: **Neonatology**, **Palliative Care**, **Primary Care**, **Scheduling**.

Every field of every published CF definition in these domains, exactly as the runtime renders it (read live from `/api/form-configurations`). `bind` is the write target when the definition overrides the field id.

## Neonatology

### Neonatal Jaundice (Phototherapy) — `neonatology_neonatal_jaundice_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Neonatal Jaundice — Bhutani Nomogram, Phototherapy, and Exchange | Assessment and Risk Stratification | `nomogram` | Bhutani Nomogram and Hour-Specific Assessment (serum bilirubin plotted against hour of life (6h-120h); low risk (<40th percentile), low-intermediate (40-75th), high-intermediate (75-95th), high risk (>95th percentile); measurement: TcB (transcutaneous bilirubin) screening then confirm with TSB; every-4-6h measurement for rising bilirubin; AAP 2022 guideline: UNIVERSAL bilirubin screening at 24-48h; phototherapy threshold tables based on age in hours + neurotoxicity risk factors; <=35 weeks gestational age: use gestational-age-specific tables; RISK FACTORS for neurotoxicity: isoimmune hemolytic disease (DAT+), G6PD deficiency, asphyxia, significant lethargy, temperature instability, sepsis, albumin <3 g/dL) | `text` |  |  |  |
| Neonatal Jaundice — Bhutani Nomogram, Phototherapy, and Exchange | Assessment and Risk Stratification | `cause_workup` | Etiology Workup | `select` |  |  |  |
| Neonatal Jaundice — Bhutani Nomogram, Phototherapy, and Exchange | Phototherapy and Exchange Transfusion | `phototherapy` | Phototherapy Protocol (AAP 2022; intensive phototherapy: irradiance >=30 microW/cm2/nm at 430-490 nm (blue-green spectrum); LED > fluorescent; BILI blanket (fiberoptic) for supplemental; maximize skin exposure: undress except diaper; eye protection; continuous monitoring; repeat TSB in 4-6h; discontinue when TSB 2-3 mg/dL below treatment threshold for age; rebound: recheck TSB 24h after discontinuation (especially if <38 weeks or hemolytic); AAP 2022 table: lower thresholds than 2004 guidelines for >=35 weeks; failure of phototherapy: TSB still rising or at exchange threshold despite 4-6h intense phototherapy; IVIG for isoimmune hemolytic disease: 0.5-1 g/kg (reduces need for exchange 2.7% to 1.5%)) | `text` |  |  |  |
| Neonatal Jaundice — Bhutani Nomogram, Phototherapy, and Exchange | Phototherapy and Exchange Transfusion | `exchange_transfusion` | Exchange Transfusion | `select` |  |  |  |

### Neonatal RDS — `neonatology_rds_surfactant_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Neonatal RDS — Surfactant Therapy and Ventilation | Pathophysiology, Prevention, and Treatment | `rds_f1` | Neonatal RDS Evaluation: PATHOPHYSIOLOGY (SURFACTANT DEFICIENCY Primary; Type II Pneumocytes Produce Surfactant; Mature By 34-36W Gestation; Surfactant Reduces Alveolar Surface Tension Prevents Collapse; IMMATURE LUNGS = Less Surfactant = Alveolar Atelectasis = V/Q Mismatch = Hypoxemia Hypercarbia = Increased Work Breathing; PROGRESSIVE RESPIRATORY FAILURE If Not Treated; EPIDEMIOLOGY: GA 28W = 80 pct RDS; GA 32W = 40 pct; GA 34W = 15 pct; GA 36W = 5 pct; Male > Female; Twin Second Born; Caesarean Without Labor; Maternal Diabetes; White Race; PRESENTATION: Onset Shortly After Birth Typically Worsens 24-48H; SIGNS: Tachypnea Over 60/Min; Grunting Expiratory Auto-PEEP; Nasal Flaring; Subcostal Intercostal Retractions; Cyanosis; CXR CLASSIC FINDINGS: Ground-Glass Opacification Diffuse; Air Bronchograms; Low Lung Volumes Atelectasis; Bell-Shaped Chest; SILVERMAN SCORE Severity (Upper Chest Retraction; Lower Chest Retraction; Xiphoid Retraction; Nares Dilation; Expiratory Grunt; 0-2 Mild; 3-6 Moderate; 7-10 Severe); DIFFERENTIAL (Transient Tachypnea Newborn TTN = Wet Lung Delayed Fluid Clearance; Self-Limited 24-48H; Prominent Perihilar Streaking CXR; Milder Course; PNEUMONIA Congenital GBS Beta-Hemolytic Strep Early Sepsis; Blood Culture Ampicillin Gentamicin; PNEUMOTHORAX Spontaneous Or Iatrogenic; DIAPHRAGMATIC HERNIA CDH Absent Bowel CXR; CHOANAL ATRESIA Bilateral Cannot Pass NG Tube); LABS: ABG Hypoxemia Hypercarbia Acidosis; CBC Blood Culture Sepsis Rule Out; Surfactant/Albumin Ratio Mature Over 55 mg/g; ECHO Echocardiogram Rule Congenital Heart PDA | `text` |  |  |  |
| Neonatal RDS — Surfactant Therapy and Ventilation | Pathophysiology, Prevention, and Treatment | `rds_f2` | Surfactant Therapy, CPAP, Ventilation, and BPD | `select` |  |  |  |

### Neonatal Sepsis — `nicu_sepsis_evaluation_cf`

Screen: 1 page(s) · 3 section(s) · 8 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Neonatal Sepsis Evaluation and Management | Sepsis Risk Factors (EOS vs. LOS) | `sepsis_onset` | Onset Type | `select` |  |  |  |
| Neonatal Sepsis Evaluation and Management | Sepsis Risk Factors (EOS vs. LOS) | `eos_risk_factors` | EOS Risk Factors (GBS+, ROM >18h, chorioamnionitis, maternal fever >38 deg C, GBS prophylaxis administered) | `textarea` |  |  |  |
| Neonatal Sepsis Evaluation and Management | Sepsis Risk Factors (EOS vs. LOS) | `neonatal_sepsis_calculator` | Kaiser EOS Calculator Score (online tool; uses GA, ROM duration, maternal GBS status, intrapartum antibiotics, clinical illness — categorizes clinical management) | `text` |  |  |  |
| Neonatal Sepsis Evaluation and Management | Clinical Presentation | `clinical_signs` | Clinical Signs (temperature instability, apnea/bradycardia, tachycardia, hypotension, poor perfusion, hypoglycemia, lethargy, seizure) | `textarea` |  |  |  |
| Neonatal Sepsis Evaluation and Management | Clinical Presentation | `clinical_score` | Clinical Appearance | `select` |  |  |  |
| Neonatal Sepsis Evaluation and Management | Workup and Treatment | `blood_culture` | Blood culture drawn (minimum 1 mL; BEFORE antibiotics; note: LP if clinically stable and full workup) | `checkbox` |  |  |  |
| Neonatal Sepsis Evaluation and Management | Workup and Treatment | `empiric_antibiotics` | Empiric Antibiotic Regimen | `select` |  |  |  |
| Neonatal Sepsis Evaluation and Management | Workup and Treatment | `antibiotic_duration` | Planned Antibiotic Duration | `select` |  |  |  |

### Neonatal Sepsis (EOS/LOS) — `neonatology_neonatal_sepsis_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Neonatal Sepsis — EOS Calculator, Antibiotics, and CSF | Early Onset Sepsis Risk Assessment | `eos_calc` | Early Onset Sepsis (EOS) Risk Stratification (EOS: <72 hours of life; primarily GBS + E. coli (preterm); SAFEEST CALCULATOR (Kaiser Neonatal EOS Calculator): INPUTS: gestational age; highest maternal intrapartum temperature; GBS status (positive, negative, unknown); ROM duration; intrapartum antibiotics (GBS-adequate: penicillin/ampicillin >=4 hours before delivery); OUTPUT: probability of sepsis per 1000 live births; CLINICAL CONDITION OVERLAY: well-appearing: observe; equivocal: observe with labs; clinical illness: empiric antibiotics; THRESHOLD FOR EMPIRIC TX: AAP 2022: illness status drives decision more than calculator probability; GBS PROPHYLAXIS: penicillin G (preferred) or ampicillin; IF PENICILLIN ALLERGIC: low-risk allergy: cefazolin; high-risk allergy (anaphylaxis): clindamycin (if GBS susceptible, tested at 35-37 weeks) or vancomycin; CHORIOAMNIONITIS/IAI: broadens antibiotic recommendation for neonate; RISK FACTORS: GBS+ untreated; ROM >18h; prematurity <37 weeks; intrapartum temperature >100.4F; FULL TERM WELL-APPEARING with NO risk factors: no labs or antibiotics required (ACOG 2020) | `text` |  |  |  |
| Neonatal Sepsis — EOS Calculator, Antibiotics, and CSF | Early Onset Sepsis Risk Assessment | `los` | Late Onset Sepsis (LOS) and Risk Factors | `select` |  |  |  |
| Neonatal Sepsis — EOS Calculator, Antibiotics, and CSF | Empiric Antibiotics and CSF Interpretation | `antibiotics` | Empiric Antibiotic Regimens (EOS EMPIRIC: ampicillin 50 mg/kg Q12h (q8h if >7 days GA-based) + gentamicin 4 mg/kg Q24-36h (extended interval dosing; once daily dosing; monitor troughs); COVERS: GBS, E. coli, Listeria; GBS is universally ampicillin-susceptible; TRANSITION: narrow if blood culture + within 36-48h; LOS EMPIRIC IN NICU: vancomycin + gentamicin (or cefotaxime); VANCOMYCIN: covers MRSA + CoNS (most CoNS resist oxacillin); TARGET AUC 400-600 (AUC-guided dosing; ASHP 2020 guidance); avoid trough-only monitoring; gentamicin covers gram negatives; CANDIDA IN NICU: amphotericin B deoxycholate (0.5-1 mg/kg QD) OR micafungin (4-10 mg/kg QD; preferred for Candida); fluconazole prophylaxis in VLBW (<1500g) in high-incidence units; DURATION: EOS blood culture negative + well-appearing: 36-48h then discontinue; EOS GBS bacteremia without meningitis: 10 days; EOS GBS meningitis: 14-21 days; LOS CoNS line-associated: 7-10 days (remove line); LOS MRSA bacteremia: 14 days from first negative culture) | `text` |  |  |  |
| Neonatal Sepsis — EOS Calculator, Antibiotics, and CSF | Empiric Antibiotics and CSF Interpretation | `csf` | CSF Interpretation in Neonates | `select` |  |  |  |

## Palliative Care

### GOC Family Meeting — `goals_of_care_family_meeting_cf`

Screen: 1 page(s) · 4 section(s) · 15 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Goals of Care / Family Meeting Documentation | Meeting Participants | `meeting_date` | Meeting Date | `date` |  |  |  |
| Goals of Care / Family Meeting Documentation | Meeting Participants | `participants` | Attendees (names and relationship to patient) | `textarea` |  |  |  |
| Goals of Care / Family Meeting Documentation | Meeting Participants | `patient_present` | Patient present and participated in discussion | `checkbox` |  |  |  |
| Goals of Care / Family Meeting Documentation | Meeting Participants | `interpreter_used` | Professional interpreter used | `checkbox` |  |  |  |
| Goals of Care / Family Meeting Documentation | Prognosis Communication | `prognosis_shared` | Prognosis discussed with patient/family | `checkbox` |  |  |  |
| Goals of Care / Family Meeting Documentation | Prognosis Communication | `understanding_assessed` | Family / Surrogate Understanding of Prognosis | `select` |  |  |  |
| Goals of Care / Family Meeting Documentation | Prognosis Communication | `ask_tell_ask` | Ask-Tell-Ask communication framework used | `checkbox` |  |  |  |
| Goals of Care / Family Meeting Documentation | Decision-Making and Advance Directives | `patient_capacity` | Patient Decision-Making Capacity | `select` |  |  |  |
| Goals of Care / Family Meeting Documentation | Decision-Making and Advance Directives | `surrogate_name` | Surrogate / Healthcare Proxy Name (if applicable) | `text` |  |  |  |
| Goals of Care / Family Meeting Documentation | Decision-Making and Advance Directives | `new_code_status` | Code Status After Meeting | `select` |  |  |  |
| Goals of Care / Family Meeting Documentation | Decision-Making and Advance Directives | `polst_signed` | POLST / MOLST signed during meeting | `checkbox` |  |  |  |
| Goals of Care / Family Meeting Documentation | Outcomes and Next Steps | `key_decisions` | Key Decisions Made / Plan Going Forward | `textarea` |  |  |  |
| Goals of Care / Family Meeting Documentation | Outcomes and Next Steps | `hospice_discussed` | Hospice discussed as an option | `checkbox` |  |  |  |
| Goals of Care / Family Meeting Documentation | Outcomes and Next Steps | `social_work_involved` | Social work / chaplaincy / bereavement support engaged | `checkbox` |  |  |  |
| Goals of Care / Family Meeting Documentation | Outcomes and Next Steps | `followup_meeting` | Follow-Up Meeting Scheduled (if needed) | `date` |  |  |  |

### Goals of Care — `palliative_care_goals_cf`

Screen: 1 page(s) · 3 section(s) · 7 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Goals of Care — Serious Illness Conversation | Prognosis and Disease Understanding | `disease_understanding` | Patient/Family Understanding of Illness | `select` |  |  |  |
| Goals of Care — Serious Illness Conversation | Prognosis and Disease Understanding | `prognosis_months` | Estimated Prognosis | `select` |  |  |  |
| Goals of Care — Serious Illness Conversation | Goals, Values, and Priorities | `primary_goal` | Primary Goal of Care | `select` |  |  |  |
| Goals of Care — Serious Illness Conversation | Goals, Values, and Priorities | `fears_worries` | Patient/Family Fears and Worries (loss of independence, being a burden, pain, dying alone, family conflict, financial concerns — address each explicitly; document verbatim if possible) | `textarea` |  |  |  |
| Goals of Care — Serious Illness Conversation | Goals, Values, and Priorities | `most_important` | Most Important to Patient (what matters most; what they are living for; specific goals — time, function, events; use REMAP framework: Reframe, Expect emotion, Map prognosis, Align with values, Plan treatment) | `text` |  |  |  |
| Goals of Care — Serious Illness Conversation | Advance Directives | `polst_status` | POLST / MOLST / DNR Status | `select` |  |  |  |
| Goals of Care — Serious Illness Conversation | Advance Directives | `hospice_referral` | Hospice Referral | `select` |  |  |  |

### Goals of Care / ACP — `palliative_care_goals_of_care_cf`

Screen: 1 page(s) · 3 section(s) · 6 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Goals of Care and Advance Care Planning | Prognosis Communication | `illness_trajectory` | Illness Trajectory Pattern | `select` |  |  |  |
| Goals of Care and Advance Care Planning | Prognosis Communication | `prognosis_tool` | Prognostic Tool Applied (Palliative Performance Scale PPS 0-100%; ECOG 0-5; PaP score for cancer; SUPPORT study criteria; "surprise question" — Would I be surprised if this patient died in 12 months?; ePrognosis online tool for older adults; document communicated to patient and family on this date) | `text` |  |  |  |
| Goals of Care and Advance Care Planning | Goals of Care Conversation | `goals_summary` | Goals of Care Summary (document using REMAP or SPIKES framework: Reframe for serious illness, Expect emotion, Map values, Align recommendations, Plan and document; patient stated goals verbatim; what matters most; quality vs. quantity of life; tolerance for burdensome treatment; home vs. hospital death; cultural and spiritual values; who to involve in decisions) | `textarea` |  |  |  |
| Goals of Care and Advance Care Planning | Goals of Care Conversation | `code_status` | Current Code Status | `select` |  |  |  |
| Goals of Care and Advance Care Planning | Advance Directives and Legal Documents | `ad_status` | Advance Directive Status | `select` |  |  |  |
| Goals of Care and Advance Care Planning | Advance Directives and Legal Documents | `hospice_referral` | Hospice Eligibility and Referral | `select` |  |  |  |

### Goals of Care Conversation — `palliative_goals_of_care_cf`

Screen: 1 page(s) · 4 section(s) · 20 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Goals of Care Conversation Documentation | Clinical Context | `goc_diagnosis` | Serious Illness Diagnosis | `text` |  |  |  |
| Goals of Care Conversation Documentation | Clinical Context | `goc_prognosis` | Clinician Prognosis Estimate | `select` |  |  |  |
| Goals of Care Conversation Documentation | Clinical Context | `goc_surprise_question` | Clinician Surprise Question | `select` |  |  |  |
| Goals of Care Conversation Documentation | Clinical Context | `goc_participants` | Participants in Conversation (patient, family members, HCP, social work, chaplain) | `textarea` |  |  |  |
| Goals of Care Conversation Documentation | Clinical Context | `goc_patient_awareness` | Patient Understanding of Illness | `select` |  |  |  |
| Goals of Care Conversation Documentation | Patient Values and Life Goals | `goc_what_matters` | What Matters Most to You? (patient words — quality of life, relationships, activities, independence) | `textarea` |  |  |  |
| Goals of Care Conversation Documentation | Patient Values and Life Goals | `goc_fears` | Fears or Worries About This Illness (pain, being a burden, dying alone, loss of dignity) | `textarea` |  |  |  |
| Goals of Care Conversation Documentation | Patient Values and Life Goals | `goc_functional_priorities` | Most Important Function to Maintain | `select` |  |  |  |
| Goals of Care Conversation Documentation | Patient Values and Life Goals | `goc_unfinished_business` | Unfinished Business or Goals (trips, events, reconciliations, milestones the patient wants to achieve) | `textarea` |  |  |  |
| Goals of Care Conversation Documentation | Code Status and Treatment Preferences | `goc_current_code` | Current Code Status | `select` |  |  |  |
| Goals of Care Conversation Documentation | Code Status and Treatment Preferences | `goc_code_change` | Code Status Change This Visit | `select` |  |  |  |
| Goals of Care Conversation Documentation | Code Status and Treatment Preferences | `goc_hospitalization` | Hospital Admission Preference for Future Deterioration | `select` |  |  |  |
| Goals of Care Conversation Documentation | Code Status and Treatment Preferences | `goc_icu` | Intensive Care / ICU Preference | `select` |  |  |  |
| Goals of Care Conversation Documentation | Code Status and Treatment Preferences | `goc_artificial_nutrition` | Artificial Nutrition and Hydration Preference | `select` |  |  |  |
| Goals of Care Conversation Documentation | Code Status and Treatment Preferences | `goc_place_of_death` | Preferred Place of Death | `select` |  |  |  |
| Goals of Care Conversation Documentation | Advance Care Planning Documents | `goc_advance_directive` | Advance Directive (Living Will) | `select` |  |  |  |
| Goals of Care Conversation Documentation | Advance Care Planning Documents | `goc_polst` | POLST / MOLST Form (Provider Orders for Life-Sustaining Treatment) | `select` |  |  |  |
| Goals of Care Conversation Documentation | Advance Care Planning Documents | `goc_healthcare_proxy` | Healthcare Proxy / Durable Power of Attorney for Healthcare (name and relationship) | `text` |  |  |  |
| Goals of Care Conversation Documentation | Advance Care Planning Documents | `goc_hospice_discussed` | Hospice Discussed | `select` |  |  |  |
| Goals of Care Conversation Documentation | Advance Care Planning Documents | `goc_notes` | Conversation Notes (patient or family quotes, emotional tone, family dynamics, follow-up needed) | `textarea` |  |  |  |

### Hospice Admission — `hospice_admission_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hospice Admission Assessment | Hospice Eligibility | `level_of_care` | Hospice Level of Care | `select` |  |  |  |
| Hospice Admission Assessment | Hospice Eligibility | `six_month_prognosis` | Prognosis Basis for ≤6 Month Certification | `select` |  |  |  |
| Hospice Admission Assessment | Comfort Medication Kit | `comfort_kit` | Home Comfort Medication Kit (standing order at bedside — typically: morphine 2-4 mg PO/SL q1h PRN pain/dyspnea; lorazepam 0.5-1 mg SL q2h PRN anxiety; glycopyrrolate 0.2 mg SL q4h PRN secretions; haloperidol 1-2 mg SL/SC q4h PRN delirium; scopolamine patch 1.5 mg q72h for secretions) | `textarea` |  |  |  |
| Hospice Admission Assessment | Comfort Medication Kit | `medications_discontinued` | Medications Discontinued at Hospice Enrollment (statin, antihypertensive, SSRI, anticoagulation if not comfort-directed; document rationale; communicate to pharmacy and caregiver) | `textarea` |  |  |  |

### Hospice Eligibility — `hospice_eligibility_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hospice Eligibility Documentation | Terminal Diagnosis and Prognosis | `primary_diagnosis` | Primary Life-Limiting Diagnosis (ICD-10 required for claim) | `text` |  |  |  |
| Hospice Eligibility Documentation | Terminal Diagnosis and Prognosis | `prognosis_basis` | Clinical Basis for ≤6 Month Prognosis | `select` |  |  |  |
| Hospice Eligibility Documentation | Terminal Diagnosis and Prognosis | `kps_score` | Karnofsky Performance Score (KPS, 0-100; ≤40% = very dependent) | `number` |  |  |  |
| Hospice Eligibility Documentation | Terminal Diagnosis and Prognosis | `pps_score` | Palliative Performance Scale (PPS, 0-100) | `number` |  |  |  |
| Hospice Eligibility Documentation | Functional and Nutritional Decline | `weight_loss_6mo` | Weight Loss in Last 6 Months (lbs) | `number` |  |  |  |
| Hospice Eligibility Documentation | Functional and Nutritional Decline | `albumin` | Serum Albumin (g/dL — <2.5 supports poor prognosis) | `number` |  |  |  |
| Hospice Eligibility Documentation | Functional and Nutritional Decline | `decline_trajectory` | Functional Decline Trajectory | `select` |  |  |  |
| Hospice Eligibility Documentation | Functional and Nutritional Decline | `oral_intake_decline` | Markedly decreased oral intake (unable to maintain adequate nutrition) | `checkbox` |  |  |  |
| Hospice Eligibility Documentation | Hospice Election | `patient_family_agrees` | Patient / family informed of hospice benefits and elected hospice | `checkbox` |  |  |  |
| Hospice Eligibility Documentation | Hospice Election | `curative_treatment_waived` | Curative / life-prolonging treatment waived for primary diagnosis (as required by Medicare Hospice Benefit) | `checkbox` |  |  |  |
| Hospice Eligibility Documentation | Hospice Election | `hospice_agency` | Hospice Agency | `text` |  |  |  |
| Hospice Eligibility Documentation | Hospice Election | `hospice_level` | Hospice Level of Care | `select` |  |  |  |
| Hospice Eligibility Documentation | Hospice Election | `physician_attestation` | Physician attestation: patient has terminal illness with prognosis ≤6 months if disease runs its normal course | `checkbox` |  |  |  |

### Palliative Care — `palliative_care_pain_goals_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Palliative Care — Symptom Management, Goals of Care, and Hospice | Pain Management, Symptom Control, and Opioid Titration | `pal_f1` | Palliative Care Evaluation: PALLIATIVE CARE PHILOSOPHY (IMPROVE QUALITY OF LIFE PATIENTS AND FAMILIES; RELIEVE SUFFERING PHYSICAL PSYCHOLOGICAL SOCIAL SPIRITUAL; APPROPRIATE ANY STAGE ILLNESS NOT JUST END STAGE; ALONGSIDE CURATIVE TREATMENT; EVIDENCE: EARLY PALLIATIVE CARE EXTENDS SURVIVAL NSCLC; PAIN MANAGEMENT WHO ANALGESIC LADDER (STEP 1 MILD PAIN: NON-OPIOIDS ACETAMINOPHEN NSAIDS; STEP 2 MODERATE: WEAK OPIOIDS TRAMADOL LOW DOSE OPIOID; STEP 3 SEVERE: STRONG OPIOIDS TITRATE; PAIN ASSESSMENT (PAIN SCALE 0-10; LOCATION CHARACTER RADIATION; QUALITY ACHING BURNING STABBING SHOOTING; TEMPORAL PATTERN CONSTANT Or INTERMITTENT; AGGRAVATING ALLEVIATING FACTORS; FUNCTIONAL IMPACT SLEEP MOOD ACTIVITY; OPIOID TITRATION PRINCIPLES (START LOW TITRATE TO EFFECT; MORPHINE FIRST LINE MOST STUDIED; 5-15 mg ORAL Q4H OPIOID NAIVE; IV EQUIVALENT 1/3 ORAL DOSE; IMMEDIATE RELEASE FOR BREAKTHROUGH; BREAKTHROUGH DOSE 10-15 pct TOTAL DAILY DOSE; INCREASE TOTAL DAILY DOSE 25-50 pct IF USING 3+ BREAKTHROUGH PER DAY; EQUIANALGESIC CONVERSION (MORPHINE 30 mg ORAL = 10 mg IV = OXYCODONE 20 mg = HYDROMORPHONE 7.5 mg ORAL; INCOMPLETE CROSS TOLERANCE REDUCE NEW OPIOID 25-50 pct; OPIOID SIDE EFFECTS (CONSTIPATION UNIVERSAL: START BOWEL REGIMEN DAY 1 SENNA MIRALAX; PROPHYLACTIC; NAUSEA: FIRST FEW DAYS OFTEN RESOLVES; PROCHLORPERAZINE ONDANSETRON; SEDATION: OFTEN RESOLVES; RESPIRATORY DEPRESSION: LESS COMMON APPROPRIATE DOSING TITRATE; NALOXONE 0.04 mg IV TITRATE AVOID PRECIPITATING ACUTE WITHDRAWAL) | `text` |  |  |  |
| Palliative Care — Symptom Management, Goals of Care, and Hospice | Pain Management, Symptom Control, and Opioid Titration | `pal_f2` | Dyspnea Nausea Goals of Care and Hospice | `select` |  |  |  |

### Palliative Care Consult — `palliative_care_consult_cf`

Screen: 1 page(s) · 4 section(s) · 19 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Palliative Care Consultation | Reason for Consultation | `primary_diagnosis` | Primary Life-Limiting Diagnosis | `text` |  |  |  |
| Palliative Care Consultation | Reason for Consultation | `prognosis_estimate` | Estimated Prognosis | `select` |  |  |  |
| Palliative Care Consultation | Reason for Consultation | `consult_focus` | Primary Consultation Focus | `select` |  |  |  |
| Palliative Care Consultation | Symptom Burden (ESAS-r) | `pain_score` | Pain (0-10 NRS) | `number` |  |  |  |
| Palliative Care Consultation | Symptom Burden (ESAS-r) | `dyspnea_score` | Shortness of Breath (0-10) | `number` |  |  |  |
| Palliative Care Consultation | Symptom Burden (ESAS-r) | `nausea_score` | Nausea (0-10) | `number` |  |  |  |
| Palliative Care Consultation | Symptom Burden (ESAS-r) | `fatigue_score` | Tiredness / Fatigue (0-10) | `number` |  |  |  |
| Palliative Care Consultation | Symptom Burden (ESAS-r) | `depression_score` | Depression (0-10) | `number` |  |  |  |
| Palliative Care Consultation | Symptom Burden (ESAS-r) | `anxiety_score` | Anxiety (0-10) | `number` |  |  |  |
| Palliative Care Consultation | Symptom Burden (ESAS-r) | `appetite_score` | Appetite (0-10, 0=best appetite) | `number` |  |  |  |
| Palliative Care Consultation | Symptom Burden (ESAS-r) | `wellbeing_score` | Overall Wellbeing (0-10, 0=best) | `number` |  |  |  |
| Palliative Care Consultation | Goals of Care | `patient_goals` | Patient's Stated Goals and Values | `textarea` |  |  |  |
| Palliative Care Consultation | Goals of Care | `goals_discussed` | Goals of care discussion held (patient + family/surrogate) | `checkbox` |  |  |  |
| Palliative Care Consultation | Goals of Care | `code_status` | Code Status (current) | `select` |  |  |  |
| Palliative Care Consultation | Goals of Care | `polst_completed` | POLST / MOLST form completed and signed | `checkbox` |  |  |  |
| Palliative Care Consultation | Goals of Care | `advance_directive` | Advance directive / healthcare proxy on file | `checkbox` |  |  |  |
| Palliative Care Consultation | Plan | `symptom_plan` | Symptom Management Plan | `textarea` |  |  |  |
| Palliative Care Consultation | Plan | `hospice_referral` | Hospice referral placed | `checkbox` |  |  |  |
| Palliative Care Consultation | Plan | `followup` | Follow-Up Plan | `text` |  |  |  |

### Palliative Dyspnea — `dyspnea_palliative_cf`

Screen: 1 page(s) · 2 section(s) · 9 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Palliative Dyspnea Management | Dyspnea Assessment | `dyspnea_score` | Dyspnea Score (0-10 NRS — patient-reported) | `number` |  |  |  |
| Palliative Dyspnea Management | Dyspnea Assessment | `primary_cause` | Primary Cause | `select` |  |  |  |
| Palliative Dyspnea Management | Dyspnea Assessment | `spo2` | SpO2 at Rest (%) | `number` |  |  |  |
| Palliative Dyspnea Management | Management | `opioids_dyspnea` | Low-dose opioids prescribed (morphine 2-4 mg PO q4h — reduces breathlessness sensation; NOT oxygen by itself) | `checkbox` |  |  |  |
| Palliative Dyspnea Management | Management | `supplemental_o2` | Supplemental O2 (only for hypoxic patients — SpO2 <88%; fan to face equally effective for non-hypoxic) | `checkbox` |  |  |  |
| Palliative Dyspnea Management | Management | `fan_to_face` | Fan to face (stimulates trigeminal receptors — reduces dyspnea sensation) | `checkbox` |  |  |  |
| Palliative Dyspnea Management | Management | `anxiolytic` | Anxiolytic (lorazepam / clonazepam — treat anxiety component) | `checkbox` |  |  |  |
| Palliative Dyspnea Management | Management | `pleural_drainage` | Thoracentesis / tunneled pleural catheter (if malignant pleural effusion) | `checkbox` |  |  |  |
| Palliative Dyspnea Management | Management | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Palliative Pain Mgmt — `pain_management_palliative_cf`

Screen: 1 page(s) · 5 section(s) · 18 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Palliative Pain Management | Pain Assessment | `pain_score` | Current Pain Score (0-10 NRS) | `number` |  |  |  |
| Palliative Pain Management | Pain Assessment | `pain_type` | Pain Type | `select` |  |  |  |
| Palliative Pain Management | Pain Assessment | `breakthrough_pain` | Breakthrough / incident pain episodes | `checkbox` |  |  |  |
| Palliative Pain Management | Pain Assessment | `pain_location` | Pain Location(s) | `text` |  |  |  |
| Palliative Pain Management | Current Opioid Regimen | `long_acting` | Long-Acting Opioid (name, dose, frequency) | `text` |  |  |  |
| Palliative Pain Management | Current Opioid Regimen | `short_acting` | Short-Acting / Breakthrough Opioid (dose, frequency — goal 10-15% of total daily dose) | `text` |  |  |  |
| Palliative Pain Management | Current Opioid Regimen | `oral_morphine_equivalents` | Total Daily OME (mg/day) | `number` |  |  |  |
| Palliative Pain Management | Current Opioid Regimen | `opioid_side_effects` | Opioid Side Effects (constipation, sedation, nausea) | `textarea` |  |  |  |
| Palliative Pain Management | Adjuvant / Co-Analgesics | `dexamethasone` | Dexamethasone (bone / neural compression pain) | `checkbox` |  |  |  |
| Palliative Pain Management | Adjuvant / Co-Analgesics | `nsaid` | NSAID (if renal/GI risks acceptable) | `checkbox` |  |  |  |
| Palliative Pain Management | Adjuvant / Co-Analgesics | `gabapentin_pregabalin` | Gabapentin / pregabalin (neuropathic component) | `checkbox` |  |  |  |
| Palliative Pain Management | Adjuvant / Co-Analgesics | `tca` | TCA (low-dose amitriptyline / nortriptyline — neuropathic) | `checkbox` |  |  |  |
| Palliative Pain Management | Adjuvant / Co-Analgesics | `bisphosphonate` | Bisphosphonate / denosumab (osteolytic bone mets) | `checkbox` |  |  |  |
| Palliative Pain Management | Adjuvant / Co-Analgesics | `ketamine_low_dose` | Ketamine infusion (refractory / opioid-induced hyperalgesia) | `checkbox` |  |  |  |
| Palliative Pain Management | Adjuvant / Co-Analgesics | `palliative_radiation` | Palliative radiation referral (bone mets / cord compression) | `checkbox` |  |  |  |
| Palliative Pain Management | Opioid-Induced Constipation (OIC) | `bowel_regimen` | Bowel regimen prescribed (stimulant laxative — senna; NOT bulking agents) | `checkbox` |  |  |  |
| Palliative Pain Management | Opioid-Induced Constipation (OIC) | `pamora` | PAMORA prescribed if unresponsive (methylnaltrexone / naloxegol) | `checkbox` |  |  |  |
| Palliative Pain Management | Plan | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Palliative Symptom Management — `palliative_symptom_management_cf`

Screen: 1 page(s) · 3 section(s) · 16 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Palliative Care — Advanced Illness Symptom Management | Patient Overview and Prognosis | `pc_primary_diagnosis` | Primary Diagnosis (underlying illness driving palliative needs) | `text` |  |  |  |
| Palliative Care — Advanced Illness Symptom Management | Patient Overview and Prognosis | `pc_prognosis` | Estimated Prognosis | `select` |  |  |  |
| Palliative Care — Advanced Illness Symptom Management | Patient Overview and Prognosis | `pc_pps` | Palliative Performance Scale (PPS) | `select` |  |  |  |
| Palliative Care — Advanced Illness Symptom Management | Patient Overview and Prognosis | `pc_code_status` | Code Status | `select` |  |  |  |
| Palliative Care — Advanced Illness Symptom Management | Patient Overview and Prognosis | `pc_hospice_status` | Hospice Status | `select` |  |  |  |
| Palliative Care — Advanced Illness Symptom Management | Pain Management | `pc_pain_score` | Current Pain Score (NRS 0-10) | `select` |  |  |  |
| Palliative Care — Advanced Illness Symptom Management | Pain Management | `pc_pain_type` | Pain Etiology | `select` |  |  |  |
| Palliative Care — Advanced Illness Symptom Management | Pain Management | `pc_current_opioid` | Current Opioid Regimen | `select` |  |  |  |
| Palliative Care — Advanced Illness Symptom Management | Pain Management | `pc_opioid_dose` | Current Opioid Total Daily Dose (mg oral morphine equivalent) and Breakthrough Dose (10-15% of 24h oral MME every 1-4h PRN) | `text` |  |  |  |
| Palliative Care — Advanced Illness Symptom Management | Pain Management | `pc_opioid_side_effects` | Opioid Side Effect Management | `select` |  |  |  |
| Palliative Care — Advanced Illness Symptom Management | Other Symptom Management | `pc_dyspnea` | Dyspnea (Breathlessness) Management | `select` |  |  |  |
| Palliative Care — Advanced Illness Symptom Management | Other Symptom Management | `pc_nausea` | Nausea and Vomiting | `select` |  |  |  |
| Palliative Care — Advanced Illness Symptom Management | Other Symptom Management | `pc_delirium` | Delirium Management | `select` |  |  |  |
| Palliative Care — Advanced Illness Symptom Management | Other Symptom Management | `pc_depression_anxiety` | Depression and Anxiety | `select` |  |  |  |
| Palliative Care — Advanced Illness Symptom Management | Other Symptom Management | `pc_family_communication` | Family and Caregiver Communication | `select` |  |  |  |
| Palliative Care — Advanced Illness Symptom Management | Other Symptom Management | `pc_notes` | Palliative Care Notes — Symptom Burden Summary, Goals, and Next Priorities | `textarea` |  |  |  |

### Palliative Symptom Management — `palliative_care_symptom_cf`

Screen: 1 page(s) · 3 section(s) · 8 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Palliative Symptom Assessment and Management | Pain Assessment and Opioid Management | `pain_score` | Current Pain Score (NRS 0-10) | `number` |  |  |  |
| Palliative Symptom Assessment and Management | Pain Assessment and Opioid Management | `pain_type` | Pain Type | `select` |  |  |  |
| Palliative Symptom Assessment and Management | Pain Assessment and Opioid Management | `opioid_regimen` | Current Opioid Regimen (long-acting + short-acting: drug, dose, frequency; MEDD calculation; PRN breakthrough = 10-15% of 24h MEDD; add laxative — senna; avoid codeine in renal failure) | `text` |  |  |  |
| Palliative Symptom Assessment and Management | Pain Assessment and Opioid Management | `opioid_rotation` | Opioid Rotation If Needed (indication: intolerable SE, tolerance, route change; calculate MEDD → reduce new opioid 25-50% for incomplete cross-tolerance; equianalgesic table reference) | `text` |  |  |  |
| Palliative Symptom Assessment and Management | Dyspnea Management | `dyspnea_score` | Dyspnea Score (Modified Borg 0-10; NRS 0-10; document at rest and with activity) | `number` |  |  |  |
| Palliative Symptom Assessment and Management | Dyspnea Management | `dyspnea_treatment` | Dyspnea Management Strategy | `select` |  |  |  |
| Palliative Symptom Assessment and Management | Nausea / Vomiting | `nausea_cause` | Nausea Etiology | `select` |  |  |  |
| Palliative Symptom Assessment and Management | Nausea / Vomiting | `antiemetic` | Antiemetic Regimen (agent, dose, route — rectal/SC if unable to take PO; combine agents targeting different receptors for refractory nausea) | `text` |  |  |  |

### Palliative Symptom Management — `palliative_care_symptom_management_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Palliative Care — Symptom Management and End-of-Life Care | Pain and Dyspnea Management | `opioid_eol` | Opioid Titration and Conversion at End of Life (EQUIANALGESIC TABLE: morphine 30 mg PO = 10 mg IV/SC = 7.5 mg hydromorphone PO = 1.5 mg hydromorphone IV; oxycodone 20 mg PO = morphine 30 mg PO; fentanyl patch mcg/hr = 24h IV morphine mg / 2 (approximate); CONVERSION STEPS: (1) calculate total 24h dose current opioid; (2) convert to oral morphine equivalents; (3) reduce by 25-50% for incomplete cross-tolerance; (4) divide into dosing schedule; SCHEDULED + PRN: continuous SC/IV infusion + BREAKTHROUGH doses; breakthrough = 10-15% of daily dose Q1-2h PRN; ROUTES when PO not tolerated: SC (preferred at home; small volume); SC/IV infusion; transdermal; sublingual buprenorphine; oral transmucosal fentanyl for breakthrough; HOSPICE: comfort kit (oxycodone, lorazepam, haloperidol, glycopyrrolate, docusate); titrate until comfort) | `text` |  |  |  |
| Palliative Care — Symptom Management and End-of-Life Care | Pain and Dyspnea Management | `dyspnea` | Dyspnea and Refractory Symptoms | `select` |  |  |  |
| Palliative Care — Symptom Management and End-of-Life Care | Nausea, Secretions, and Existential Distress | `nausea_mgmt` | Nausea and GI Symptoms (NAUSEA: identify cause: opioid-induced (initiate antiemetic; switch opioid); bowel obstruction (bowel rest + NG; octreotide 300-600 mcg/day SC; dexamethasone 4-8 mg BID to reduce peritumoral edema; venting G-tube for persistent); brain mets (dexamethasone); constipation (polyethylene glycol; methylnaltrexone (Relistor) for opioid-induced constipation 8-12 mg SC QOD; naloxegol PO; ANTI-EMETICS: haloperidol 0.5-1 mg SC Q8h (best for opioid-nausea + broad use at EOL); prochlorperazine 10 mg SC Q6h; ondansetron 4-8 mg Q8h (serotonin-related); metoclopramide 10-20 mg Q4-6h (gastroparesis, partial bowel obstruction — avoid complete SBO); dexamethasone 4-8 mg QD (multiple mechanisms); DEATH RATTLE (pharyngeal secretions): glycopyrrolate 0.2-0.4 mg SC Q4-6h; scopolamine patch 1.5 mg Q72h; repositioning; reassure family) | `text` |  |  |  |
| Palliative Care — Symptom Management and End-of-Life Care | Nausea, Secretions, and Existential Distress | `existential` | Existential Distress and Dignity Therapy | `select` |  |  |  |

## Primary Care

### Acute Care Visit — `acute_care_visit_cf`

Screen: 1 page(s) · 3 section(s) · 16 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Acute Care Visit | Presenting Complaint | `chief_complaint` | Chief Complaint | `text` |  |  |  |
| Acute Care Visit | Presenting Complaint | `onset` | Symptom Onset | `select` |  |  |  |
| Acute Care Visit | Presenting Complaint | `severity` | Severity (0-10 scale) | `number` |  |  |  |
| Acute Care Visit | Presenting Complaint | `associated_symptoms` | Associated Symptoms | `textarea` |  |  |  |
| Acute Care Visit | Presenting Complaint | `medications_tried` | OTC Medications Tried and Response | `text` |  |  |  |
| Acute Care Visit | Vital Signs | `temp` | Temperature (°F) | `number` |  |  |  |
| Acute Care Visit | Vital Signs | `bp` | Blood Pressure (mmHg) | `text` |  |  |  |
| Acute Care Visit | Vital Signs | `hr` | Heart Rate (bpm) | `number` |  |  |  |
| Acute Care Visit | Vital Signs | `rr` | Respiratory Rate (/min) | `number` |  |  |  |
| Acute Care Visit | Vital Signs | `spo2` | SpO2 (%) | `number` |  |  |  |
| Acute Care Visit | Vital Signs | `weight` | Weight (lbs) | `number` |  |  |  |
| Acute Care Visit | Assessment and Plan | `diagnosis` | Working Diagnosis (ICD-10) | `text` |  |  |  |
| Acute Care Visit | Assessment and Plan | `tests_ordered` | Tests / Labs / Imaging Ordered | `textarea` |  |  |  |
| Acute Care Visit | Assessment and Plan | `treatment_prescribed` | Treatment / Prescriptions | `textarea` |  |  |  |
| Acute Care Visit | Assessment and Plan | `return_precautions` | Return Precautions Discussed (when to seek ER) | `textarea` |  |  |  |
| Acute Care Visit | Assessment and Plan | `followup` | Follow-Up Instructions (days / condition) | `text` |  |  |  |

### Annual Wellness Visit — `annual_wellness_visit_cf`

Screen: 1 page(s) · 4 section(s) · 23 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Medicare Annual Wellness Visit | Health Risk Assessment | `falls_prior_year` | Fall(s) in prior 12 months | `checkbox` |  |  |  |
| Medicare Annual Wellness Visit | Health Risk Assessment | `fall_fear` | Fear of falling (activity limitation) | `checkbox` |  |  |  |
| Medicare Annual Wellness Visit | Health Risk Assessment | `tug_seconds` | Timed Up and Go (TUG, sec — ≥12s = fall risk) | `number` |  |  |  |
| Medicare Annual Wellness Visit | Health Risk Assessment | `smoking_status` | Tobacco Status | `select` |  |  |  |
| Medicare Annual Wellness Visit | Health Risk Assessment | `phq2` | PHQ-2 Score (0-6; ≥3 = positive → proceed to PHQ-9) | `number` |  |  |  |
| Medicare Annual Wellness Visit | Health Risk Assessment | `gad2` | GAD-2 Score (0-6; ≥3 = positive) | `number` |  |  |  |
| Medicare Annual Wellness Visit | Health Risk Assessment | `moca_score` | MoCA Score (0-30; <26 = cognitive impairment) | `number` |  |  |  |
| Medicare Annual Wellness Visit | Health Risk Assessment | `adl_deficits` | ADL / IADL Deficits (if any) | `textarea` |  |  |  |
| Medicare Annual Wellness Visit | Preventive Services Review | `colonoscopy_due` | Colonoscopy due (order if >10 yr since last) | `checkbox` |  |  |  |
| Medicare Annual Wellness Visit | Preventive Services Review | `mammo_due` | Mammogram due (annual if 40-74, biennial 50-74 USPSTF) | `checkbox` |  |  |  |
| Medicare Annual Wellness Visit | Preventive Services Review | `pap_due` | Cervical cancer screening due | `checkbox` |  |  |  |
| Medicare Annual Wellness Visit | Preventive Services Review | `lung_ct_eligible` | Lung CT screening eligible (50-80 yr, ≥20 pk-yr, current or quit <15 yr) | `checkbox` |  |  |  |
| Medicare Annual Wellness Visit | Preventive Services Review | `osteoporosis_dexa_due` | DEXA bone density due (women ≥65 or <65 with risk factors) | `checkbox` |  |  |  |
| Medicare Annual Wellness Visit | Preventive Services Review | `abdominal_aorta_us` | AAA screening ultrasound (men 65-75 who ever smoked — one-time) | `checkbox` |  |  |  |
| Medicare Annual Wellness Visit | Vaccine Review | `influenza_current` | Influenza (annual) — given or ordered | `checkbox` |  |  |  |
| Medicare Annual Wellness Visit | Vaccine Review | `covid_updated` | COVID-19 updated vaccine — given or ordered | `checkbox` |  |  |  |
| Medicare Annual Wellness Visit | Vaccine Review | `pneumo23` | PPSV23 given (≥65 or high-risk) | `checkbox` |  |  |  |
| Medicare Annual Wellness Visit | Vaccine Review | `prevnar20` | PCV20 given (≥65; preferred single-dose option) | `checkbox` |  |  |  |
| Medicare Annual Wellness Visit | Vaccine Review | `shingrix` | Shingrix (RZV, ≥50 yr — 2 doses) | `checkbox` |  |  |  |
| Medicare Annual Wellness Visit | Vaccine Review | `tdap` | Tdap booster (if not given as adult, then Td q10yr) | `checkbox` |  |  |  |
| Medicare Annual Wellness Visit | Advance Care Planning | `advance_directive_on_file` | Advance directive / healthcare proxy on file and current | `checkbox` |  |  |  |
| Medicare Annual Wellness Visit | Advance Care Planning | `advance_care_discussed` | Advance care planning discussion held (CPT 99497/99498 if ≥16 min) | `checkbox` |  |  |  |
| Medicare Annual Wellness Visit | Advance Care Planning | `personalized_prevention_plan` | Personalized Prevention Plan Summary | `textarea` |  |  |  |

### Chronic Disease Mgmt — `chronic_disease_management_visit_cf`

Screen: 1 page(s) · 5 section(s) · 19 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Chronic Disease Management Visit | Active Chronic Conditions Under Management | `conditions_list` | Conditions Being Managed (e.g., HTN, T2DM, CKD, HF, COPD, hyperlipidemia) | `textarea` |  |  |  |
| Chronic Disease Management Visit | Diabetes Metrics (if applicable) | `a1c` | HbA1c (%) | `number` |  |  |  |
| Chronic Disease Management Visit | Diabetes Metrics (if applicable) | `a1c_goal` | HbA1c Goal (e.g., <7% or <8% if frail) | `number` |  |  |  |
| Chronic Disease Management Visit | Diabetes Metrics (if applicable) | `cgm_available` | CGM data reviewed | `checkbox` |  |  |  |
| Chronic Disease Management Visit | Diabetes Metrics (if applicable) | `hypoglycemia_events` | Hypoglycemia Episodes (prior month) | `number` |  |  |  |
| Chronic Disease Management Visit | Blood Pressure / Cardiovascular (if applicable) | `bp_today` | BP Today (mmHg) | `text` |  |  |  |
| Chronic Disease Management Visit | Blood Pressure / Cardiovascular (if applicable) | `bp_goal` | BP Goal (e.g., <130/80) | `text` |  |  |  |
| Chronic Disease Management Visit | Blood Pressure / Cardiovascular (if applicable) | `bp_at_goal` | BP at goal | `checkbox` |  |  |  |
| Chronic Disease Management Visit | Blood Pressure / Cardiovascular (if applicable) | `ldl` | LDL (mg/dL) | `number` |  |  |  |
| Chronic Disease Management Visit | Blood Pressure / Cardiovascular (if applicable) | `ldl_goal` | LDL Goal (mg/dL) | `number` |  |  |  |
| Chronic Disease Management Visit | Blood Pressure / Cardiovascular (if applicable) | `statin_on` | Statin prescribed | `checkbox` |  |  |  |
| Chronic Disease Management Visit | Kidney Disease (if applicable) | `creatinine` | Creatinine (mg/dL) | `number` |  |  |  |
| Chronic Disease Management Visit | Kidney Disease (if applicable) | `egfr` | eGFR (mL/min/1.73m²) | `number` |  |  |  |
| Chronic Disease Management Visit | Kidney Disease (if applicable) | `uacr` | UACR (mg/g — microalbuminuria ≥30) | `number` |  |  |  |
| Chronic Disease Management Visit | Kidney Disease (if applicable) | `sglt2_on` | SGLT2 inhibitor on (renoprotective if T2DM + CKD) | `checkbox` |  |  |  |
| Chronic Disease Management Visit | Medication Review | `polypharmacy_flag` | Polypharmacy (≥5 medications) — deprescribing reviewed | `checkbox` |  |  |  |
| Chronic Disease Management Visit | Medication Review | `beers_criteria_flag` | Beers Criteria medication flagged (inappropriate for elderly) | `checkbox` |  |  |  |
| Chronic Disease Management Visit | Medication Review | `adherence_barriers` | Adherence Barriers Identified (cost, side effects, complexity) | `textarea` |  |  |  |
| Chronic Disease Management Visit | Medication Review | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Male Health / Low T — `male_health_testosterone_cf`

Screen: 1 page(s) · 4 section(s) · 28 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Male Health: Testosterone and Sexual Health | Low Testosterone Symptoms (AMS Scale) | `mh_libido` | Decreased Libido | `select` |  |  |  |
| Male Health: Testosterone and Sexual Health | Low Testosterone Symptoms (AMS Scale) | `mh_erectile_dysfunction` | Erectile Dysfunction | `select` |  |  |  |
| Male Health: Testosterone and Sexual Health | Low Testosterone Symptoms (AMS Scale) | `mh_energy_fatigue` | Energy and Fatigue | `select` |  |  |  |
| Male Health: Testosterone and Sexual Health | Low Testosterone Symptoms (AMS Scale) | `mh_mood` | Mood and Depression | `select` |  |  |  |
| Male Health: Testosterone and Sexual Health | Low Testosterone Symptoms (AMS Scale) | `mh_body_composition` | Body Composition Changes (increased fat, decreased muscle, osteopenia) | `textarea` |  |  |  |
| Male Health: Testosterone and Sexual Health | Low Testosterone Symptoms (AMS Scale) | `mh_hot_flashes_sweats` | Hot Flashes or Night Sweats | `select` |  |  |  |
| Male Health: Testosterone and Sexual Health | Low Testosterone Symptoms (AMS Scale) | `mh_cognitive` | Cognitive Changes (concentration, memory) | `select` |  |  |  |
| Male Health: Testosterone and Sexual Health | Hormonal Evaluation | `mh_total_testosterone` | Total Testosterone (ng/dL) - drawn AM fasting | `number` |  |  |  |
| Male Health: Testosterone and Sexual Health | Hormonal Evaluation | `mh_testosterone_timing` | Sample Timing | `select` |  |  |  |
| Male Health: Testosterone and Sexual Health | Hormonal Evaluation | `mh_free_testosterone` | Free Testosterone (pg/mL) - if SHBG suspected abnormal | `number` |  |  |  |
| Male Health: Testosterone and Sexual Health | Hormonal Evaluation | `mh_shbg` | SHBG (nmol/L) - elevated in obesity, older age | `number` |  |  |  |
| Male Health: Testosterone and Sexual Health | Hormonal Evaluation | `mh_lh` | LH (mIU/mL) | `number` |  |  |  |
| Male Health: Testosterone and Sexual Health | Hormonal Evaluation | `mh_fsh` | FSH (mIU/mL) | `number` |  |  |  |
| Male Health: Testosterone and Sexual Health | Hormonal Evaluation | `mh_hypogonadism_type` | Hypogonadism Classification | `select` |  |  |  |
| Male Health: Testosterone and Sexual Health | Hormonal Evaluation | `mh_prolactin` | Prolactin (ng/mL) - if secondary hypogonadism | `number` |  |  |  |
| Male Health: Testosterone and Sexual Health | Hormonal Evaluation | `mh_mri_pituitary` | MRI Pituitary (if prolactin elevated or secondary) | `select` |  |  |  |
| Male Health: Testosterone and Sexual Health | Hormonal Evaluation | `mh_secondary_causes` | Secondary Causes Evaluated (obesity, opioids, anabolic steroids, hemochromatosis, hypothyroid) | `textarea` |  |  |  |
| Male Health: Testosterone and Sexual Health | Testosterone Replacement Therapy (TRT) | `mh_trt_candidate` | TRT Candidacy | `select` |  |  |  |
| Male Health: Testosterone and Sexual Health | Testosterone Replacement Therapy (TRT) | `mh_trt_formulation` | TRT Formulation | `select` |  |  |  |
| Male Health: Testosterone and Sexual Health | Testosterone Replacement Therapy (TRT) | `mh_trt_monitoring` | TRT Monitoring (T level mid-cycle, hematocrit, PSA, symptom response) | `textarea` |  |  |  |
| Male Health: Testosterone and Sexual Health | Testosterone Replacement Therapy (TRT) | `mh_hematocrit` | Hematocrit on TRT (target under 54%) | `number` |  |  |  |
| Male Health: Testosterone and Sexual Health | Testosterone Replacement Therapy (TRT) | `mh_psa` | PSA (ng/mL) | `number` |  |  |  |
| Male Health: Testosterone and Sexual Health | Erectile Dysfunction | `mh_iief_score` | IIEF-5 Score (0-25, pathologic under 21) | `number` |  |  |  |
| Male Health: Testosterone and Sexual Health | Erectile Dysfunction | `mh_ed_cause` | ED Etiology | `select` |  |  |  |
| Male Health: Testosterone and Sexual Health | Erectile Dysfunction | `mh_pde5i` | PDE5 Inhibitor | `select` |  |  |  |
| Male Health: Testosterone and Sexual Health | Erectile Dysfunction | `mh_second_line_ed` | Second-Line ED Treatment (PDE5i failure) | `select` |  |  |  |
| Male Health: Testosterone and Sexual Health | Erectile Dysfunction | `mh_fertility` | Fertility Goals and Semen Analysis | `select` |  |  |  |
| Male Health: Testosterone and Sexual Health | Erectile Dysfunction | `mh_notes` | Additional Notes | `textarea` |  |  |  |

### New Patient Visit — `new_patient_visit_cf`

Screen: 1 page(s) · 6 section(s) · 24 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| New Patient Comprehensive Evaluation | Chief Complaint | `reason_for_visit` | Reason for New Patient Visit | `textarea` |  |  |  |
| New Patient Comprehensive Evaluation | Chief Complaint | `referred_by` | Referred By / Source of Referral | `text` |  |  |  |
| New Patient Comprehensive Evaluation | Past Medical History | `chronic_conditions` | Active Chronic Medical Conditions | `textarea` |  |  |  |
| New Patient Comprehensive Evaluation | Past Medical History | `prior_surgeries` | Prior Surgeries / Hospitalizations | `textarea` |  |  |  |
| New Patient Comprehensive Evaluation | Social History | `occupation` | Occupation | `text` |  |  |  |
| New Patient Comprehensive Evaluation | Social History | `tobacco` | Tobacco / Nicotine | `select` |  |  |  |
| New Patient Comprehensive Evaluation | Social History | `pack_years` | Pack-Year History (if ever-smoker) | `number` |  |  |  |
| New Patient Comprehensive Evaluation | Social History | `alcohol` | Alcohol Use | `select` |  |  |  |
| New Patient Comprehensive Evaluation | Social History | `substance_use` | Recreational Substance Use | `select` |  |  |  |
| New Patient Comprehensive Evaluation | Social History | `exercise_frequency` | Exercise Frequency | `select` |  |  |  |
| New Patient Comprehensive Evaluation | Family History | `family_cancer` | Family History of Cancer (type + relation) | `text` |  |  |  |
| New Patient Comprehensive Evaluation | Family History | `family_cardiac` | Family History of Early Heart Disease (relation + age) | `text` |  |  |  |
| New Patient Comprehensive Evaluation | Family History | `family_diabetes` | Family History of Diabetes | `checkbox` |  |  |  |
| New Patient Comprehensive Evaluation | Family History | `family_other` | Other Significant Family History | `text` |  |  |  |
| New Patient Comprehensive Evaluation | Review of Systems (ROS) | `constitutional` | Constitutional (weight change, fatigue, fever) | `text` |  |  |  |
| New Patient Comprehensive Evaluation | Review of Systems (ROS) | `cardiovascular` | Cardiovascular | `text` |  |  |  |
| New Patient Comprehensive Evaluation | Review of Systems (ROS) | `respiratory` | Respiratory | `text` |  |  |  |
| New Patient Comprehensive Evaluation | Review of Systems (ROS) | `gi` | GI | `text` |  |  |  |
| New Patient Comprehensive Evaluation | Review of Systems (ROS) | `genitourinary` | Genitourinary | `text` |  |  |  |
| New Patient Comprehensive Evaluation | Review of Systems (ROS) | `musculoskeletal` | Musculoskeletal | `text` |  |  |  |
| New Patient Comprehensive Evaluation | Review of Systems (ROS) | `neurological` | Neurological | `text` |  |  |  |
| New Patient Comprehensive Evaluation | Review of Systems (ROS) | `psychiatric` | Psychiatric | `text` |  |  |  |
| New Patient Comprehensive Evaluation | Assessment and Plan | `assessment` | Assessment (Problem List) | `textarea` |  |  |  |
| New Patient Comprehensive Evaluation | Assessment and Plan | `plan` | Plan (Labs / Referrals / Follow-up) | `textarea` |  |  |  |

### Obesity Medicine — `obesity_medicine_cf`

Screen: 1 page(s) · 3 section(s) · 25 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Obesity Medicine Evaluation | Anthropometric Assessment | `ob_height_cm` | Height (cm) | `number` |  |  |  |
| Obesity Medicine Evaluation | Anthropometric Assessment | `ob_weight_kg` | Weight (kg) | `number` |  |  |  |
| Obesity Medicine Evaluation | Anthropometric Assessment | `ob_bmi` | BMI (kg/m2) | `number` |  |  |  |
| Obesity Medicine Evaluation | Anthropometric Assessment | `ob_bmi_class` | BMI Classification (WHO) | `select` |  |  |  |
| Obesity Medicine Evaluation | Anthropometric Assessment | `ob_waist_cm` | Waist Circumference (cm) | `number` |  |  |  |
| Obesity Medicine Evaluation | Anthropometric Assessment | `ob_waist_risk` | Waist Circumference Risk (metabolic risk) | `select` |  |  |  |
| Obesity Medicine Evaluation | Anthropometric Assessment | `ob_weight_history` | Weight History (highest adult weight, onset, prior loss attempts, regain pattern) | `textarea` |  |  |  |
| Obesity Medicine Evaluation | Anthropometric Assessment | `ob_contributing_factors` | Contributing Factors (medications, sleep apnea, hypothyroid, Cushing, PCOS, depression) | `textarea` |  |  |  |
| Obesity Medicine Evaluation | Obesity-Related Complications | `ob_t2dm` | Type 2 Diabetes / Prediabetes | `select` |  |  |  |
| Obesity Medicine Evaluation | Obesity-Related Complications | `ob_hypertension` | Hypertension | `select` |  |  |  |
| Obesity Medicine Evaluation | Obesity-Related Complications | `ob_dyslipidemia` | Dyslipidemia | `select` |  |  |  |
| Obesity Medicine Evaluation | Obesity-Related Complications | `ob_osa` | Obstructive Sleep Apnea | `select` |  |  |  |
| Obesity Medicine Evaluation | Obesity-Related Complications | `ob_nafld_masld` | MASLD / Steatotic Liver Disease | `select` |  |  |  |
| Obesity Medicine Evaluation | Obesity-Related Complications | `ob_osteoarthritis` | Osteoarthritis | `select` |  |  |  |
| Obesity Medicine Evaluation | Obesity-Related Complications | `ob_gerd` | GERD | `select` |  |  |  |
| Obesity Medicine Evaluation | Obesity-Related Complications | `ob_mental_health` | Mental Health Comorbidity | `select` |  |  |  |
| Obesity Medicine Evaluation | Obesity Treatment | `ob_lifestyle` | Lifestyle Intervention (foundation of all treatment) | `select` |  |  |  |
| Obesity Medicine Evaluation | Obesity Treatment | `ob_pharmacotherapy` | Pharmacotherapy | `select` |  |  |  |
| Obesity Medicine Evaluation | Obesity Treatment | `ob_glp1_dose` | GLP-1/GIP Current Dose and Duration on Therapy | `text` |  |  |  |
| Obesity Medicine Evaluation | Obesity Treatment | `ob_glp1_response` | Pharmacotherapy Response (at 4-12 weeks) | `select` |  |  |  |
| Obesity Medicine Evaluation | Obesity Treatment | `ob_bariatric_candidacy` | Bariatric Surgery Candidacy (BMI 40+ or BMI 35+ with comorbidity) | `select` |  |  |  |
| Obesity Medicine Evaluation | Obesity Treatment | `ob_endoscopic` | Endoscopic Procedure | `select` |  |  |  |
| Obesity Medicine Evaluation | Obesity Treatment | `ob_weight_goal` | Target Weight Loss Goal (%) | `number` |  |  |  |
| Obesity Medicine Evaluation | Obesity Treatment | `ob_followup_interval` | Follow-Up Interval | `select` |  |  |  |
| Obesity Medicine Evaluation | Obesity Treatment | `ob_notes` | Additional Notes | `textarea` |  |  |  |

### Palliative Care — `palliative_care_cf`

Screen: 1 page(s) · 4 section(s) · 25 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Palliative Care and Goals of Care | Clinical Context | `pal_primary_diagnosis` | Primary Life-Limiting Diagnosis | `text` |  |  |  |
| Palliative Care and Goals of Care | Clinical Context | `pal_prognosis` | Estimated Prognosis | `select` |  |  |  |
| Palliative Care and Goals of Care | Clinical Context | `pal_pps_score` | Palliative Performance Scale (PPS) | `select` |  |  |  |
| Palliative Care and Goals of Care | Clinical Context | `pal_ecog` | ECOG Performance Status | `select` |  |  |  |
| Palliative Care and Goals of Care | Clinical Context | `pal_goals_of_care` | Goals of Care Orientation | `select` |  |  |  |
| Palliative Care and Goals of Care | Clinical Context | `pal_family_meeting` | Family/Goals of Care Meeting | `select` |  |  |  |
| Palliative Care and Goals of Care | Clinical Context | `pal_decision_maker` | Healthcare Decision Maker / Surrogate | `text` |  |  |  |
| Palliative Care and Goals of Care | Pain Management | `pal_pain_score` | Current Pain NRS Score (0-10) | `number` |  |  |  |
| Palliative Care and Goals of Care | Pain Management | `pal_pain_type` | Pain Type | `select` |  |  |  |
| Palliative Care and Goals of Care | Pain Management | `pal_current_opioid` | Current Opioid Regimen | `select` |  |  |  |
| Palliative Care and Goals of Care | Pain Management | `pal_oral_morphine_equivalents` | Total Daily Oral Morphine Equivalents (OME mg/day) | `number` |  |  |  |
| Palliative Care and Goals of Care | Pain Management | `pal_opioid_rotation` | Opioid Rotation (if inadequate or side effects) | `select` |  |  |  |
| Palliative Care and Goals of Care | Pain Management | `pal_bowel_regimen` | Opioid-Induced Constipation Prophylaxis | `select` |  |  |  |
| Palliative Care and Goals of Care | Pain Management | `pal_adjuvant_analgesia` | Adjuvant Analgesia (dexamethasone for bone/pressure pain, gabapentin/TCAs for neuropathic, NSAIDs, ketamine) | `textarea` |  |  |  |
| Palliative Care and Goals of Care | Symptom Management | `pal_dyspnea` | Dyspnea Management | `select` |  |  |  |
| Palliative Care and Goals of Care | Symptom Management | `pal_nausea` | Nausea Management | `select` |  |  |  |
| Palliative Care and Goals of Care | Symptom Management | `pal_death_rattle` | Death Rattle / Excessive Secretions (terminal) | `select` |  |  |  |
| Palliative Care and Goals of Care | Symptom Management | `pal_delirium` | Terminal Delirium Management | `select` |  |  |  |
| Palliative Care and Goals of Care | Symptom Management | `pal_depression_anxiety` | Psychosocial Symptoms (depression, anxiety, existential distress, spiritual care) | `textarea` |  |  |  |
| Palliative Care and Goals of Care | Advance Care Planning | `pal_polst_status` | POLST / MOLST Status | `select` |  |  |  |
| Palliative Care and Goals of Care | Advance Care Planning | `pal_hospitalization_preference` | Hospitalization Preference at End of Life | `select` |  |  |  |
| Palliative Care and Goals of Care | Advance Care Planning | `pal_hospice_referral` | Hospice Referral | `select` |  |  |  |
| Palliative Care and Goals of Care | Advance Care Planning | `pal_hospice_criteria` | Hospice Eligibility (6-month prognosis if disease runs natural course) | `select` |  |  |  |
| Palliative Care and Goals of Care | Advance Care Planning | `pal_chaplain_sw` | Spiritual and Social Support | `select` |  |  |  |
| Palliative Care and Goals of Care | Advance Care Planning | `pal_notes` | Additional Notes and Family Communication Summary | `textarea` |  |  |  |

### Pre-Op Evaluation — `preoperative_evaluation_cf`

Screen: 1 page(s) · 4 section(s) · 16 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Preoperative Medical Evaluation | Surgery Details | `planned_surgery` | Planned Surgical Procedure | `text` |  |  |  |
| Preoperative Medical Evaluation | Surgery Details | `scheduled_surgery_date` | Scheduled Surgery Date | `date` |  |  |  |
| Preoperative Medical Evaluation | Surgery Details | `surgeon` | Surgeon Name | `text` |  |  |  |
| Preoperative Medical Evaluation | Surgery Details | `anesthesia_type` | Expected Anesthesia Type | `select` |  |  |  |
| Preoperative Medical Evaluation | Surgery Details | `surgical_risk` | Surgical Risk Category (ACC/AHA) | `select` |  |  |  |
| Preoperative Medical Evaluation | Cardiac Risk Assessment | `rcri_score` | Revised Cardiac Risk Index (RCRI, 0-6) | `number` |  |  |  |
| Preoperative Medical Evaluation | Cardiac Risk Assessment | `mets` | Functional Capacity (METs) | `select` |  |  |  |
| Preoperative Medical Evaluation | Cardiac Risk Assessment | `cardiac_stress_test` | Cardiac stress test ordered (if poor METs + elevated RCRI) | `checkbox` |  |  |  |
| Preoperative Medical Evaluation | Cardiac Risk Assessment | `cardiology_consult` | Cardiology consultation ordered | `checkbox` |  |  |  |
| Preoperative Medical Evaluation | Perioperative Medication Management | `anticoagulation` | Anticoagulation Management | `select` |  |  |  |
| Preoperative Medical Evaluation | Perioperative Medication Management | `antiplatelet` | Antiplatelet Management | `select` |  |  |  |
| Preoperative Medical Evaluation | Perioperative Medication Management | `beta_blocker` | Beta-blocker continued perioperatively (do NOT abruptly stop) | `checkbox` |  |  |  |
| Preoperative Medical Evaluation | Perioperative Medication Management | `hold_metformin` | Hold metformin 48 hours post-op (if contrast / major surgery) | `checkbox` |  |  |  |
| Preoperative Medical Evaluation | Perioperative Medication Management | `hold_glp1` | Hold GLP-1 agonist week of surgery (aspiration risk) | `checkbox` |  |  |  |
| Preoperative Medical Evaluation | Clearance Decision | `medical_clearance` | Medical Clearance | `select` |  |  |  |
| Preoperative Medical Evaluation | Clearance Decision | `notes` | Notes and Recommendations to Surgeon / Anesthesia | `textarea` |  |  |  |

### Skin Infection / SSTI — `skin_soft_tissue_infection_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Skin and Soft Tissue Infection | Clinical Presentation | `infection_type` | Infection Type | `select` |  |  |  |
| Skin and Soft Tissue Infection | Clinical Presentation | `location` | Anatomic Location | `text` |  |  |  |
| Skin and Soft Tissue Infection | Clinical Presentation | `area_cm` | Size (cm × cm) | `text` |  |  |  |
| Skin and Soft Tissue Infection | Clinical Presentation | `purulent` | Purulent (fluctuant abscess or purulent drainage) | `checkbox` |  |  |  |
| Skin and Soft Tissue Infection | Clinical Presentation | `systemic_signs` | Systemic signs (fever ≥38°C, HR >90, WBC >12K) | `checkbox` |  |  |  |
| Skin and Soft Tissue Infection | Clinical Presentation | `spreading` | Marked boundary progression in past 24 hours | `checkbox` |  |  |  |
| Skin and Soft Tissue Infection | IDSA Severity Classification | `ssti_class` | IDSA Class | `select` |  |  |  |
| Skin and Soft Tissue Infection | IDSA Severity Classification | `culture_taken` | Wound / abscess culture sent | `checkbox` |  |  |  |
| Skin and Soft Tissue Infection | IDSA Severity Classification | `mrsa_risk` | MRSA risk factors present | `checkbox` |  |  |  |
| Skin and Soft Tissue Infection | Treatment | `incision_drainage` | Incision and Drainage (I&D) performed | `checkbox` |  |  |  |
| Skin and Soft Tissue Infection | Treatment | `antibiotic` | Antibiotic Prescribed | `select` |  |  |  |
| Skin and Soft Tissue Infection | Treatment | `hospital_admission` | Hospital admission required | `checkbox` |  |  |  |
| Skin and Soft Tissue Infection | Treatment | `outlines_on_skin` | Margins outlined / photographed for monitoring | `checkbox` |  |  |  |
| Skin and Soft Tissue Infection | Treatment | `followup_hours` | Follow-up Within (hours) | `number` |  |  |  |

### Telehealth Visit — `telehealth_visit_cf`

Screen: 1 page(s) · 4 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Telehealth Visit Documentation | Telehealth Visit Details | `platform` | Telemedicine Platform | `select` |  |  |  |
| Telehealth Visit Documentation | Telehealth Visit Details | `patient_location` | Patient Location (city, state — billing requires patient NOT in originating facility in some states) | `text` |  |  |  |
| Telehealth Visit Documentation | Telehealth Visit Details | `provider_location` | Provider Location | `text` |  |  |  |
| Telehealth Visit Documentation | Telehealth Visit Details | `technical_issues` | Technical issues documented (if any — audio dropout, connection loss) | `checkbox` |  |  |  |
| Telehealth Visit Documentation | Consent and Identity Verification | `verbal_consent` | Patient provided verbal consent for telehealth visit | `checkbox` |  |  |  |
| Telehealth Visit Documentation | Consent and Identity Verification | `identity_verified` | Patient identity verified (name, date of birth) | `checkbox` |  |  |  |
| Telehealth Visit Documentation | Consent and Identity Verification | `patient_alone` | Patient confirmed they are in a private location | `checkbox` |  |  |  |
| Telehealth Visit Documentation | Visit Content | `chief_complaint` | Chief Complaint / Reason for Visit | `text` |  |  |  |
| Telehealth Visit Documentation | Visit Content | `vitals_patient_reported` | Patient-Reported Vital Signs (BP, HR, SpO2, glucose, weight) | `textarea` |  |  |  |
| Telehealth Visit Documentation | Visit Content | `exam_limitations` | Physical Exam Limitations (telehealth constraints documented) | `textarea` |  |  |  |
| Telehealth Visit Documentation | Assessment and Plan | `in_person_needed` | In-person visit required for complete evaluation (communicated to patient) | `checkbox` |  |  |  |
| Telehealth Visit Documentation | Assessment and Plan | `er_referral` | ER referral / 911 instructed due to concerning findings | `checkbox` |  |  |  |
| Telehealth Visit Documentation | Assessment and Plan | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Transition of Care — `transition_of_care_visit_cf`

Screen: 1 page(s) · 4 section(s) · 15 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Post-Discharge / Transition of Care Visit | Prior Hospitalization Summary | `discharge_date` | Discharge Date | `date` |  |  |  |
| Post-Discharge / Transition of Care Visit | Prior Hospitalization Summary | `discharge_facility` | Discharging Facility | `text` |  |  |  |
| Post-Discharge / Transition of Care Visit | Prior Hospitalization Summary | `discharge_diagnosis` | Primary Discharge Diagnosis | `text` |  |  |  |
| Post-Discharge / Transition of Care Visit | Prior Hospitalization Summary | `procedures_performed` | Major Procedures / Interventions During Hospitalization | `textarea` |  |  |  |
| Post-Discharge / Transition of Care Visit | Medication Reconciliation | `new_meds` | New Medications Started at Discharge | `textarea` |  |  |  |
| Post-Discharge / Transition of Care Visit | Medication Reconciliation | `discontinued_meds` | Medications Discontinued at Discharge | `textarea` |  |  |  |
| Post-Discharge / Transition of Care Visit | Medication Reconciliation | `dose_changes` | Dose Changes | `textarea` |  |  |  |
| Post-Discharge / Transition of Care Visit | Medication Reconciliation | `discharge_summary_reviewed` | Discharge summary reviewed with patient | `checkbox` |  |  |  |
| Post-Discharge / Transition of Care Visit | Current Clinical Status | `symptom_improvement` | Symptoms Since Discharge | `select` |  |  |  |
| Post-Discharge / Transition of Care Visit | Current Clinical Status | `wound_status` | Wound / Incision Status (if applicable) | `select` |  |  |  |
| Post-Discharge / Transition of Care Visit | Current Clinical Status | `ed_visit_since_discharge` | ED visit since discharge | `checkbox` |  |  |  |
| Post-Discharge / Transition of Care Visit | Follow-Up and Care Plan | `pending_results` | Pending Tests / Cultures / Biopsy Results to Follow Up | `textarea` |  |  |  |
| Post-Discharge / Transition of Care Visit | Follow-Up and Care Plan | `specialist_followup` | Specialist Follow-Up Appointments (if any) | `textarea` |  |  |  |
| Post-Discharge / Transition of Care Visit | Follow-Up and Care Plan | `readmission_risk_factors` | Readmission Risk Factors Identified | `textarea` |  |  |  |
| Post-Discharge / Transition of Care Visit | Follow-Up and Care Plan | `notes` | Assessment and Plan | `textarea` |  |  |  |

### URI / Cold — `upper_respiratory_infection_cf`

Screen: 1 page(s) · 3 section(s) · 23 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Upper Respiratory Infection | Symptom Assessment | `symptom_days` | Symptom Duration (days) | `number` |  |  |  |
| Upper Respiratory Infection | Symptom Assessment | `nasal_congestion` | Nasal congestion | `checkbox` |  |  |  |
| Upper Respiratory Infection | Symptom Assessment | `rhinorrhea` | Rhinorrhea (runny nose) | `select` |  |  |  |
| Upper Respiratory Infection | Symptom Assessment | `sore_throat` | Sore throat | `checkbox` |  |  |  |
| Upper Respiratory Infection | Symptom Assessment | `cough` | Cough | `select` |  |  |  |
| Upper Respiratory Infection | Symptom Assessment | `fever` | Fever (>100.4°F) | `checkbox` |  |  |  |
| Upper Respiratory Infection | Symptom Assessment | `temperature` | Temperature (°F) | `number` |  |  |  |
| Upper Respiratory Infection | Symptom Assessment | `myalgia` | Myalgia / body aches | `checkbox` |  |  |  |
| Upper Respiratory Infection | Symptom Assessment | `headache` | Headache | `checkbox` |  |  |  |
| Upper Respiratory Infection | Symptom Assessment | `ear_pain` | Ear pain | `checkbox` |  |  |  |
| Upper Respiratory Infection | Symptom Assessment | `facial_pain` | Facial pressure / sinus pain | `checkbox` |  |  |  |
| Upper Respiratory Infection | Strep Assessment (CENTOR / McIsaac) | `centor_exudate` | Tonsillar exudate | `checkbox` |  |  |  |
| Upper Respiratory Infection | Strep Assessment (CENTOR / McIsaac) | `centor_tender_nodes` | Tender anterior cervical nodes | `checkbox` |  |  |  |
| Upper Respiratory Infection | Strep Assessment (CENTOR / McIsaac) | `centor_fever_hx` | Fever history (>38°C) | `checkbox` |  |  |  |
| Upper Respiratory Infection | Strep Assessment (CENTOR / McIsaac) | `centor_no_cough` | No cough | `checkbox` |  |  |  |
| Upper Respiratory Infection | Strep Assessment (CENTOR / McIsaac) | `rapid_strep` | Rapid Strep Test | `select` |  |  |  |
| Upper Respiratory Infection | Strep Assessment (CENTOR / McIsaac) | `covid_flu_tested` | COVID-19 / Influenza Testing | `select` |  |  |  |
| Upper Respiratory Infection | Plan | `diagnosis` | Final Diagnosis | `select` |  |  |  |
| Upper Respiratory Infection | Plan | `antibiotics` | Antibiotics prescribed (documented indication) | `checkbox` |  |  |  |
| Upper Respiratory Infection | Plan | `antibiotic_name` | Antibiotic and Duration (if prescribed) | `text` |  |  |  |
| Upper Respiratory Infection | Plan | `antiviral` | Antiviral prescribed (oseltamivir/nirmatrelvir-ritonavir) | `checkbox` |  |  |  |
| Upper Respiratory Infection | Plan | `symptomatic_treatment` | Symptomatic Treatment Recommended | `textarea` |  |  |  |
| Upper Respiratory Infection | Plan | `return_precautions` | Return Precautions | `text` |  |  |  |

### UTI — `urinary_tract_infection_cf`

Screen: 1 page(s) · 3 section(s) · 19 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Urinary Tract Infection | Symptoms | `dysuria` | Dysuria (pain with urination) | `checkbox` |  |  |  |
| Urinary Tract Infection | Symptoms | `frequency` | Urinary frequency | `checkbox` |  |  |  |
| Urinary Tract Infection | Symptoms | `urgency` | Urinary urgency | `checkbox` |  |  |  |
| Urinary Tract Infection | Symptoms | `hematuria` | Gross hematuria | `checkbox` |  |  |  |
| Urinary Tract Infection | Symptoms | `suprapubic_pain` | Suprapubic / pelvic pain | `checkbox` |  |  |  |
| Urinary Tract Infection | Symptoms | `flank_pain` | Flank / CVA pain (upper tract concern) | `checkbox` |  |  |  |
| Urinary Tract Infection | Symptoms | `fever` | Fever (>100.4°F) | `checkbox` |  |  |  |
| Urinary Tract Infection | Symptoms | `nausea_vomiting` | Nausea / vomiting | `checkbox` |  |  |  |
| Urinary Tract Infection | Symptoms | `days_of_symptoms` | Duration of Symptoms (days) | `number` |  |  |  |
| Urinary Tract Infection | Workup | `ua_performed` | Urinalysis (UA) performed | `checkbox` |  |  |  |
| Urinary Tract Infection | Workup | `ua_leukocyte_esterase` | Leukocyte Esterase | `select` |  |  |  |
| Urinary Tract Infection | Workup | `ua_nitrites` | Nitrites | `select` |  |  |  |
| Urinary Tract Infection | Workup | `ua_wbc` | UA WBC (per HPF) | `text` |  |  |  |
| Urinary Tract Infection | Workup | `urine_culture` | Urine Culture | `select` |  |  |  |
| Urinary Tract Infection | Workup | `organism` | Organism / Sensitivity (if culture done) | `text` |  |  |  |
| Urinary Tract Infection | Plan | `uti_type` | UTI Classification | `select` |  |  |  |
| Urinary Tract Infection | Plan | `antibiotic` | Antibiotic Treatment | `select` |  |  |  |
| Urinary Tract Infection | Plan | `phenazopyridine` | Phenazopyridine for symptom relief (max 2 days) | `checkbox` |  |  |  |
| Urinary Tract Infection | Plan | `hospital_admission` | Hospital admission required (severe pyelonephritis / sepsis) | `checkbox` |  |  |  |

## Scheduling

### Appointments — `appointments_cf`

Screen: 2 page(s) · 11 section(s) · 56 field(s) · UI LIVE · DB BUILT · tables `APPOINTMENTS`, `APPOINTMENT_TYPES`, `APPOINTMENT_WAITLIST`, `AUDIT_LOG`, `CALENDAR_RESOURCE_BLOCKS`, `CLINICAL_TASKS`, `ENCOUNTERS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PORTAL_CHECK_IN_QUESTIONNAIRES`, `PRACTICES`, `PROVIDERS`, `PROVIDER_AVAILABILITY_TEMPLATES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Appointment | Booking | `patientId` | Patient | `lookup` | Y |  |  |
| Appointment | Booking | `providerId` | Provider (for this appointment) | `lookup` | Y |  |  |
| Appointment | Booking | `appointmentTypeId` | Visit Type | `lookup` | Y |  |  |
| Appointment | Booking | `slotDuration` |  | `hidden` |  |  |  |
| Appointment | Booking | `scheduleGrid` | Find an open slot — set the visit type + provider above, then click a free slot (slot length = the visit type's duration) | `slotgrid` |  |  |  |
| Appointment | Booking | `status` | Status | `select` |  |  |  |
| Appointment | Booking | `startAt` | Start (YYYY-MM-DD HH:MM:SS) | `text` | Y |  |  |
| Appointment | Booking | `endAt` | End (YYYY-MM-DD HH:MM:SS) | `text` | Y |  |  |
| Appointment | Booking | `visitReason` | Visit Reason | `textarea` |  |  |  |
| Appointment | Visit Context (read-only) | `location_name` | Location | `text` |  | locationName |  |
| Appointment | Visit Context (read-only) | `room_number` | Room | `text` |  | roomNumber |  |
| Appointment | Visit Context (read-only) | `encounter_id` | Linked Encounter | `text` |  | encounterId |  |
| Appointment | Visit Context (read-only) | `eligibility_check_id` | Eligibility Check | `text` |  | eligibilityCheckId |  |
| Appointment | Visit Context (read-only) | `pre_check_in_required` | Pre-Check-In Required | `text` |  | preCheckInRequired |  |
| Appointment | Quick Demographics Edit (ECW-SC-18) | `patientPhone` | Phone (edit in-context) | `tel` |  |  |  |
| Appointment | Quick Demographics Edit (ECW-SC-18) | `patientEmail` | Email | `email` |  |  |  |
| Appointment | Quick Demographics Edit (ECW-SC-18) | `patientAddress` | Address (brief) | `text` |  |  |  |
| Appointment | Quick Demographics Edit (ECW-SC-18) | `addressValidated` | Address Validated | `checkbox` |  |  |  |
| Appointment | Quick Demographics Edit (ECW-SC-18) | `demographicsChangeNote` | Demographics Change Note | `textarea` |  |  |  |
| Appointment | ASAP / Move-Up Queue (ECW-SC-19) | `onAsapList` | On ASAP List | `checkbox` |  |  |  |
| Appointment | ASAP / Move-Up Queue (ECW-SC-19) | `asapPriority` | ASAP Priority | `select` |  |  |  |
| Appointment | ASAP / Move-Up Queue (ECW-SC-19) | `asapNote` | ASAP Note | `textarea` |  |  |  |
| Scheduling Tools | Bump / Move-Up List (ECW-SC-1) | `onBumpList` | On Bump List | `checkbox` |  |  |  |
| Scheduling Tools | Bump / Move-Up List (ECW-SC-1) | `bumpListPriority` | Bump Priority | `select` |  |  |  |
| Scheduling Tools | Bump / Move-Up List (ECW-SC-1) | `bumpListNotes` | Bump List Notes | `textarea` |  |  |  |
| Scheduling Tools | Appointment Clipboard & Prints (ECW-SC-2) | `printPatientInstructions` | Print Patient Instructions | `checkbox` |  |  |  |
| Scheduling Tools | Appointment Clipboard & Prints (ECW-SC-2) | `printEncounterForms` | Print Encounter Form (Superbill) | `checkbox` |  |  |  |
| Scheduling Tools | Appointment Clipboard & Prints (ECW-SC-2) | `printReferralSlip` | Print Referral Slip | `checkbox` |  |  |  |
| Scheduling Tools | Appointment Clipboard & Prints (ECW-SC-2) | `clipboardNote` | Clipboard / Print Notes | `textarea` |  |  |  |
| Scheduling Tools | Series Booking & Packages (ECW-SC-6) | `isSeries` | Part of Appointment Series | `checkbox` |  |  |  |
| Scheduling Tools | Series Booking & Packages (ECW-SC-6) | `seriesId` | Series ID | `text` |  |  |  |
| Scheduling Tools | Series Booking & Packages (ECW-SC-6) | `seriesSequence` | Series Sequence # | `number` |  |  |  |
| Scheduling Tools | Series Booking & Packages (ECW-SC-6) | `seriesTotal` | Total in Series | `number` |  |  |  |
| Scheduling Tools | Series Booking & Packages (ECW-SC-6) | `packageType` | Package / Program | `select` |  |  |  |
| Scheduling Tools | Series Booking & Packages (ECW-SC-6) | `waitlistPosition` | Waitlist Position | `number` |  |  |  |
| Scheduling Tools | Series Booking & Packages (ECW-SC-6) | `waitlistNotes` | Waitlist Notes | `textarea` |  |  |  |
| Scheduling Tools | Slot Format & Service Category (ECW-SC-9) | `slotFormatType` | Slot Format Type | `select` |  |  |  |
| Scheduling Tools | Slot Format & Service Category (ECW-SC-9) | `serviceCategory` | Service Category | `select` |  |  |  |
| Scheduling Tools | Slot Format & Service Category (ECW-SC-9) | `copayOverride` | Copay Override ($) | `number` |  |  |  |
| Scheduling Tools | Slot Format & Service Category (ECW-SC-9) | `visitTypeServiceMap` | Visit Type → Service Code | `text` |  |  |  |
| Scheduling Tools | Group Appointment (ECW-SC-20) | `isGroupAppointment` | Group Appointment | `checkbox` |  |  |  |
| Scheduling Tools | Group Appointment (ECW-SC-20) | `groupName` | Group / Class Name | `text` |  |  |  |
| Scheduling Tools | Group Appointment (ECW-SC-20) | `groupCapacity` | Group Capacity | `number` |  |  |  |
| Scheduling Tools | Group Appointment (ECW-SC-20) | `groupCurrentCount` | Current Enrollment | `number` |  |  |  |
| Scheduling Tools | Group Appointment (ECW-SC-20) | `reserveSlotReason` | Reserve Slot Reason | `select` |  |  |  |
| Scheduling Tools | Group Appointment (ECW-SC-20) | `bulkCopyNote` | Day-Level Bulk Copy Note | `textarea` |  |  |  |
| Scheduling Tools | Series / Constraint-Driven Slot Search (ECW-SC-21) | `constraintProvider` | Required Provider | `text` |  |  |  |
| Scheduling Tools | Series / Constraint-Driven Slot Search (ECW-SC-21) | `constraintLocation` | Required Location | `text` |  |  |  |
| Scheduling Tools | Series / Constraint-Driven Slot Search (ECW-SC-21) | `constraintDaysOfWeek` | Preferred Days | `text` |  |  |  |
| Scheduling Tools | Series / Constraint-Driven Slot Search (ECW-SC-21) | `constraintTimeWindow` | Preferred Time Window | `select` |  |  |  |
| Scheduling Tools | Series / Constraint-Driven Slot Search (ECW-SC-21) | `constraintIntervalDays` | Interval Between Slots (days) | `number` |  |  |  |
| Scheduling Tools | Series / Constraint-Driven Slot Search (ECW-SC-21) | `constraintNotes` | Constraint Notes | `textarea` |  |  |  |
| Scheduling Tools | Household / Same-Visit Booking (ECW-SC-25) | `householdGroupId` | Household Group ID | `text` |  |  |  |
| Scheduling Tools | Household / Same-Visit Booking (ECW-SC-25) | `linkedPatientIds` | Linked Patient IDs (comma-sep) | `text` |  |  |  |
| Scheduling Tools | Household / Same-Visit Booking (ECW-SC-25) | `householdBillingAggregation` | Household Billing Aggregation | `checkbox` |  |  |  |
| Scheduling Tools | Household / Same-Visit Booking (ECW-SC-25) | `householdBookingNote` | Booking Note | `textarea` |  |  |  |

### Appt Search — `appointment_search_cf`

Screen: 1 page(s) · 2 section(s) · 10 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Appointment Search | Search Criteria | `patientSearch` | Patient | `typeahead` |  |  |  |
| Appointment Search | Search Criteria | `providerSearch` | Provider | `typeahead` |  |  |  |
| Appointment Search | Search Criteria | `dateFrom` | From Date | `date` |  |  |  |
| Appointment Search | Search Criteria | `dateTo` | To Date | `date` |  |  |  |
| Appointment Search | Search Criteria | `appointmentStatus` | Status | `select` |  |  |  |
| Appointment Search | Search Criteria | `visitType` | Visit Type | `select` |  |  |  |
| Appointment Search | Search Criteria | `location` | Location / Room | `text` |  |  |  |
| Appointment Search | Results | `resultCount` | Results Found | `number` |  |  |  |
| Appointment Search | Results | `resultSummary` | Result Summary | `textarea` |  |  |  |
| Appointment Search | Results | `selectedAppointmentId` |  | `hidden` |  |  |  |

### Availability Templates — `availability_cf`

Screen: 3 page(s) · 5 section(s) · 8 field(s) · UI LIVE · DB BUILT · tables `APPOINTMENTS`, `APPOINTMENT_WAITLIST`, `AUDIT_LOG`, `CALENDAR_RESOURCE_BLOCKS`, `ENCOUNTERS`, `PORTAL_CHECK_IN_QUESTIONNAIRES`, `PRACTICES`, `PROVIDERS`, `PROVIDER_AVAILABILITY_TEMPLATES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| 1. Build Template | Template | `name` | Template Name | `text` | Y |  |  |
| 1. Build Template | Template | `notes` | Notes | `text` |  |  |  |
| 1. Build Template | Weekly Working Hours | `template` | Paint each day's available hours (drag to select; 5-minute increments) | `availgrid` |  | template |  |
| 2. Apply to Providers | Choose a template | `applyTemplateId` | Template | `lookup` | Y | id |  |
| 2. Apply to Providers | Apply to | `applyProviders` | Providers (select one or more) | `multilookup` |  |  |  |
| 2. Apply to Providers | Apply to | `applyDate` | Start Date (week begins Sunday) | `date` |  |  |  |
| 2. Apply to Providers | Apply to | `applyWeeks` | Number of Weeks | `number` |  |  |  |
| 3. Provider Availability | Provider availability — a year ahead | `providerAvailabilityView` | Select a provider, then click any day (up to a year ahead) to view, add, edit, or remove that day's availability slots | `provideravail` |  |  |  |

### Book Appointment — `appointment_booking_cf`

Screen: 2 page(s) · 2 section(s) · 6 field(s) · UI LIVE · DB BUILT · tables `APPOINTMENTS`, `APPOINTMENT_WAITLIST`, `AUDIT_LOG`, `CALENDAR_RESOURCE_BLOCKS`, `ENCOUNTERS`, `PORTAL_CHECK_IN_QUESTIONNAIRES`, `PRACTICES`, `PROVIDER_AVAILABILITY_TEMPLATES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Choose a Slot | Open Slots | `appointmentType` | Visit type | `select` | Y |  |  |
| Choose a Slot | Open Slots | `slotFinder` | Select a slot | `slotgrid` |  |  |  |
| Appointment Details | Details | `visitReason` | Visit reason | `text` | Y |  |  |
| Appointment Details | Details | `notes` | Scheduling notes | `textarea` |  |  |  |
| Appointment Details | Details | `preCheckInRequired` | Pre check-in required | `checkbox` |  |  |  |
| Appointment Details | Details | `reminderPreferred` | Reminder preference | `select` |  |  |  |

### No-Show Management — `no_show_management_cf`

Screen: 1 page(s) · 3 section(s) · 16 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| No-Show / Cancellation Follow-Up | Appointment | `patientId` | Patient | `typeahead` | Y |  |  |
| No-Show / Cancellation Follow-Up | Appointment | `appointmentId` | Appointment ID | `text` | Y |  |  |
| No-Show / Cancellation Follow-Up | Appointment | `appointmentDate` | Appointment Date | `date` |  |  |  |
| No-Show / Cancellation Follow-Up | Appointment | `appointmentTime` | Appointment Time | `text` |  |  |  |
| No-Show / Cancellation Follow-Up | Appointment | `provider` | Provider | `typeahead` |  |  |  |
| No-Show / Cancellation Follow-Up | Appointment | `noShowType` | Outcome Type | `select` | Y |  |  |
| No-Show / Cancellation Follow-Up | Outreach Attempt | `attemptNumber` | Attempt # | `select` |  |  |  |
| No-Show / Cancellation Follow-Up | Outreach Attempt | `contactDate` | Contact Attempt Date | `date` |  |  |  |
| No-Show / Cancellation Follow-Up | Outreach Attempt | `contactMethod` | Contact Method Used | `select` |  |  |  |
| No-Show / Cancellation Follow-Up | Outreach Attempt | `outcome` | Outreach Outcome | `select` |  |  |  |
| No-Show / Cancellation Follow-Up | Outreach Attempt | `reschedDate` | Rescheduled Date (if applicable) | `date` |  |  |  |
| No-Show / Cancellation Follow-Up | Outreach Attempt | `outreachNote` | Outreach Notes | `textarea` |  |  |  |
| No-Show / Cancellation Follow-Up | Policy Action | `policyAction` | Policy Action Applied | `select` |  |  |  |
| No-Show / Cancellation Follow-Up | Policy Action | `noShowFee` | No-Show Fee Amount ($) | `number` |  |  |  |
| No-Show / Cancellation Follow-Up | Policy Action | `dischargeLetter` | Discharge letter generated | `checkbox` |  |  |  |
| No-Show / Cancellation Follow-Up | Policy Action | `supervisorReview` | Flagged for supervisor review | `checkbox` |  |  |  |

### Patient Intake — `patient_intake_cf`

Screen: 3 page(s) · 8 section(s) · 50 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Patient Information | Demographics | `firstName` | First Name | `text` | Y |  |  |
| Patient Information | Demographics | `lastName` | Last Name | `text` | Y |  |  |
| Patient Information | Demographics | `middleName` | Middle Name | `text` |  |  |  |
| Patient Information | Demographics | `preferredName` | Preferred Name / Goes By | `text` |  |  |  |
| Patient Information | Demographics | `dob` | Date of Birth | `date` | Y |  |  |
| Patient Information | Demographics | `sex` | Sex Assigned at Birth | `select` | Y |  |  |
| Patient Information | Demographics | `gender` | Gender Identity | `select` |  |  |  |
| Patient Information | Demographics | `pronouns` | Pronouns | `select` |  |  |  |
| Patient Information | Demographics | `ssn` | Social Security Number (last 4) | `text` |  |  |  |
| Patient Information | Demographics | `race` | Race | `select` |  |  |  |
| Patient Information | Demographics | `ethnicity` | Ethnicity | `select` |  |  |  |
| Patient Information | Demographics | `preferredLanguage` | Preferred Language | `select` |  |  |  |
| Patient Information | Demographics | `interpreterNeeded` | Medical interpreter needed | `checkbox` |  |  |  |
| Patient Information | Contact Information | `address1` | Street Address | `text` | Y |  |  |
| Patient Information | Contact Information | `address2` | Apt / Suite | `text` |  |  |  |
| Patient Information | Contact Information | `city` | City | `text` | Y |  |  |
| Patient Information | Contact Information | `state` | State | `select` | Y |  |  |
| Patient Information | Contact Information | `zip` | ZIP Code | `text` | Y |  |  |
| Patient Information | Contact Information | `homePhone` | Home Phone | `text` |  |  |  |
| Patient Information | Contact Information | `cellPhone` | Cell Phone | `text` |  |  |  |
| Patient Information | Contact Information | `email` | Email Address | `text` |  |  |  |
| Patient Information | Contact Information | `smsConsent` | Consent to receive appointment reminders by text (SMS) | `checkbox` |  |  |  |
| Patient Information | Contact Information | `portalConsent` | Consent to patient portal communications (lab results, messages) | `checkbox` |  |  |  |
| Insurance & Emergency Contact | Primary Insurance | `insuranceName` | Insurance Company | `text` | Y |  |  |
| Insurance & Emergency Contact | Primary Insurance | `insurancePlanType` | Plan Type | `select` |  |  |  |
| Insurance & Emergency Contact | Primary Insurance | `memberId` | Member ID | `text` | Y |  |  |
| Insurance & Emergency Contact | Primary Insurance | `groupNumber` | Group Number | `text` |  |  |  |
| Insurance & Emergency Contact | Primary Insurance | `subscriberName` | Subscriber Name (if not patient) | `text` |  |  |  |
| Insurance & Emergency Contact | Primary Insurance | `subscriberDob` | Subscriber Date of Birth | `date` |  |  |  |
| Insurance & Emergency Contact | Primary Insurance | `subscriberRelationship` | Subscriber Relationship to Patient | `select` |  |  |  |
| Insurance & Emergency Contact | Secondary Insurance (if applicable) | `secondInsuranceName` | Secondary Insurance | `text` |  |  |  |
| Insurance & Emergency Contact | Secondary Insurance (if applicable) | `secondMemberId` | Secondary Member ID | `text` |  |  |  |
| Insurance & Emergency Contact | Emergency Contact | `emergencyName` | Emergency Contact Name | `text` | Y |  |  |
| Insurance & Emergency Contact | Emergency Contact | `emergencyRelationship` | Relationship | `select` | Y |  |  |
| Insurance & Emergency Contact | Emergency Contact | `emergencyPhone` | Emergency Contact Phone | `text` | Y |  |  |
| Insurance & Emergency Contact | Emergency Contact | `hipaaAuthorized` | HIPAA-authorized to discuss medical information | `checkbox` |  |  |  |
| Medical History | Medical History | `chiefComplaint` | Reason for Visit Today | `textarea` | Y |  |  |
| Medical History | Medical History | `pmhConditions` | Medical Conditions (list all) | `textarea` |  |  |  |
| Medical History | Medical History | `surgicalHistory` | Surgical History | `textarea` |  |  |  |
| Medical History | Medical History | `hospitalizations` | Hospitalizations (past 5 years) | `textarea` |  |  |  |
| Medical History | Medical History | `familyHistory` | Family Medical History | `textarea` |  |  |  |
| Medical History | Current Medications & Allergies | `currentMedications` | Current Medications (name, dose, frequency) | `textarea` | Y |  |  |
| Medical History | Current Medications & Allergies | `otcSupplements` | OTC Medications & Supplements | `textarea` |  |  |  |
| Medical History | Current Medications & Allergies | `drugAllergies` | Drug Allergies (drug + reaction) | `textarea` | Y |  |  |
| Medical History | Current Medications & Allergies | `otherAllergies` | Environmental / Food Allergies | `textarea` |  |  |  |
| Medical History | Social History | `smokingStatus` | Tobacco / Smoking Status | `select` |  |  |  |
| Medical History | Social History | `alcoholUse` | Alcohol Use | `select` |  |  |  |
| Medical History | Social History | `illicitDrugs` | Illicit Drug / Substance Use | `select` |  |  |  |
| Medical History | Social History | `employmentStatus` | Employment Status | `select` |  |  |  |
| Medical History | Social History | `livingSituation` | Living Situation | `select` |  |  |  |

### Provider Calendar — `provider_calendar_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB BUILT · tables `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Provider Calendar | Weekly Schedule | `providerId` |  | `hidden` |  | id |  |
| Provider Calendar | Weekly Schedule | `cal` | Provider Week | `providercal` |  |  |  |

### Recall List — `recall_list_cf`

Screen: 1 page(s) · 3 section(s) · 11 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLAIMS`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Patient Recall & Overdue Care | Recall Filter | `recallType` | Recall Reason | `select` | Y |  |  |
| Patient Recall & Overdue Care | Recall Filter | `recallProvider` | Provider Filter | `typeahead` |  |  |  |
| Patient Recall & Overdue Care | Recall Filter | `overdueDays` | Overdue By | `select` |  |  |  |
| Patient Recall & Overdue Care | Recall Filter | `recallDx` | Diagnosis Filter | `typeahead` |  |  |  |
| Patient Recall & Overdue Care | Recall Filter | `insuranceFilter` | Insurance/Payer Filter | `text` |  |  |  |
| Patient Recall & Overdue Care | Recall Results | `recallPatientId` | Add Single Patient to Recall | `typeahead` |  |  |  |
| Patient Recall & Overdue Care | Recall Results | `contactMethod` | Contact Method for Outreach | `select` |  |  |  |
| Patient Recall & Overdue Care | Recall Results | `recallNote` | Recall Message / Notes | `textarea` |  |  |  |
| Patient Recall & Overdue Care | Recall Action | `actionType` | Action on List | `select` |  |  |  |
| Patient Recall & Overdue Care | Recall Action | `assignedStaff` | Assign to Staff | `typeahead` |  |  |  |
| Patient Recall & Overdue Care | Recall Action | `dueDate` | Complete By Date | `date` |  |  |  |

### Schedule Enhancements — `schedule_enhancements_cf`

Screen: 1 page(s) · 2 section(s) · 8 field(s) · UI LIVE · DB MISSING

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Scheduling Rules | Appointment Slots | `defaultDuration` | Default slot duration (min) | `number` |  |  |  |
| Scheduling Rules | Appointment Slots | `bufferTime` | Buffer time between appts (min) | `number` |  |  |  |
| Scheduling Rules | Appointment Slots | `overbookLimit` | Max overbook per slot | `number` |  |  |  |
| Scheduling Rules | Appointment Slots | `allowSameDay` | Allow same-day scheduling | `checkbox` |  |  |  |
| Scheduling Rules | Resource Rules | `enableWaitlist` | Enable waitlist | `checkbox` |  |  |  |
| Scheduling Rules | Resource Rules | `waitlistCapacity` | Waitlist max slots | `number` |  |  |  |
| Scheduling Rules | Resource Rules | `reminderLeadDays` | Reminder lead (days) | `number` |  |  |  |
| Scheduling Rules | Resource Rules | `cancellationHours` | Cancellation cutoff (hours) | `number` |  |  |  |

### Slot Config — `schedule_slot_config_cf`

Screen: 1 page(s) · 1 section(s) · 6 field(s) · UI LIVE · DB BUILT · tables `APPOINTMENTS`, `ENCOUNTERS`, `PATIENTS`, `PROVIDERS`, `USERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Slot Config | Slot Configuration | `appointment_type` | Appointment Type | `text` | Y |  |  |
| Slot Config | Slot Configuration | `duration_minutes` | Duration (minutes) | `number` | Y |  |  |
| Slot Config | Slot Configuration | `buffer_minutes` | Buffer (minutes) | `number` |  |  |  |
| Slot Config | Slot Configuration | `max_per_day` | Max Per Day | `number` |  |  |  |
| Slot Config | Slot Configuration | `instructions` | Patient Instructions | `textarea` |  |  |  |
| Slot Config | Slot Configuration | `is_active` | Active | `checkbox` |  |  |  |
