# CF Tracking — Field-Level Detail (part 34 of 41)

Companion to [PracticeForceOneCFTracking](PracticeForceOneCFTracking). Domains in this part: **Care Coordination**, **Reproductive Medicine**, **Sleep Medicine**, **Colorectal Surgery**, **Gynecology**, **Occupational Medicine**, **Orthopedic Surgery**, **Urgent Care**.

Every field of every published CF definition in these domains, exactly as the runtime renders it (read live from `/api/form-configurations`). `bind` is the write target when the definition overrides the field id.

## Care Coordination

### Skilled Nursing Home Visit — `home_health_skilled_nursing_cf`

Screen: 1 page(s) · 4 section(s) · 25 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Home Health Skilled Nursing Visit | Visit Information | `hh_visit_number` | Visit Number in Current Episode | `number` |  |  |  |
| Home Health Skilled Nursing Visit | Visit Information | `hh_visit_type` | Primary Skilled Service This Visit | `select` |  |  |  |
| Home Health Skilled Nursing Visit | Visit Information | `hh_diagnosis` | Primary Diagnosis Driving Home Health | `text` |  |  |  |
| Home Health Skilled Nursing Visit | Visit Information | `hh_homebound_status` | Homebound Status Confirmed | `select` |  |  |  |
| Home Health Skilled Nursing Visit | Visit Information | `hh_physician` | Certifying Physician | `text` |  |  |  |
| Home Health Skilled Nursing Visit | Vital Signs and Functional Assessment | `hh_bp` | Blood Pressure (mmHg) | `text` |  |  |  |
| Home Health Skilled Nursing Visit | Vital Signs and Functional Assessment | `hh_hr` | Heart Rate (bpm) | `text` |  |  |  |
| Home Health Skilled Nursing Visit | Vital Signs and Functional Assessment | `hh_temp` | Temperature | `text` |  |  |  |
| Home Health Skilled Nursing Visit | Vital Signs and Functional Assessment | `hh_o2sat` | O2 Saturation (%) | `text` |  |  |  |
| Home Health Skilled Nursing Visit | Vital Signs and Functional Assessment | `hh_weight` | Weight (lbs / kg) | `text` |  |  |  |
| Home Health Skilled Nursing Visit | Vital Signs and Functional Assessment | `hh_pain_scale` | Pain Level (0-10) | `select` |  |  |  |
| Home Health Skilled Nursing Visit | Vital Signs and Functional Assessment | `hh_functional_status` | Functional Status Compared to Last Visit | `select` |  |  |  |
| Home Health Skilled Nursing Visit | Vital Signs and Functional Assessment | `hh_fall_risk` | Fall Risk Assessment | `select` |  |  |  |
| Home Health Skilled Nursing Visit | Skilled Services Performed | `hh_wound_description` | Wound Assessment (size, stage, wound bed, exudate, periwound, odor) | `textarea` |  |  |  |
| Home Health Skilled Nursing Visit | Skilled Services Performed | `hh_wound_dressing` | Wound Dressing Applied | `select` |  |  |  |
| Home Health Skilled Nursing Visit | Skilled Services Performed | `hh_iv_therapy` | IV Therapy This Visit | `select` |  |  |  |
| Home Health Skilled Nursing Visit | Skilled Services Performed | `hh_education` | Patient and Caregiver Education | `select` |  |  |  |
| Home Health Skilled Nursing Visit | Skilled Services Performed | `hh_services_notes` | Skilled Service Notes (procedures, patient response, education outcomes) | `textarea` |  |  |  |
| Home Health Skilled Nursing Visit | Care Goals and Discharge Planning | `hh_episode_goals` | Episode Goals (specific, measurable outcomes for this episode of care) | `textarea` |  |  |  |
| Home Health Skilled Nursing Visit | Care Goals and Discharge Planning | `hh_goal_progress` | Progress Toward Episode Goals | `select` |  |  |  |
| Home Health Skilled Nursing Visit | Care Goals and Discharge Planning | `hh_discharge_criteria` | Discharge Criteria (what does the patient need to achieve to be discharged?) | `textarea` |  |  |  |
| Home Health Skilled Nursing Visit | Care Goals and Discharge Planning | `hh_estimated_discharge` | Estimated Discharge Timeline | `select` |  |  |  |
| Home Health Skilled Nursing Visit | Care Goals and Discharge Planning | `hh_md_notification` | Physician Notification Required | `select` |  |  |  |
| Home Health Skilled Nursing Visit | Care Goals and Discharge Planning | `hh_next_visit` | Next Scheduled Visit Date and Service | `text` |  |  |  |
| Home Health Skilled Nursing Visit | Care Goals and Discharge Planning | `hh_notes` | Visit Summary and Care Coordinator Notes | `textarea` |  |  |  |

### Social Work — `social_work_assessment_cf`

Screen: 1 page(s) · 2 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Social Work Assessment | Social Determinants of Health (SDOH) | `housing_stable` | Housing | `select` |  |  |  |
| Social Work Assessment | Social Determinants of Health (SDOH) | `food_security` | Food Security | `select` |  |  |  |
| Social Work Assessment | Social Determinants of Health (SDOH) | `transportation` | Transportation | `select` |  |  |  |
| Social Work Assessment | Social Determinants of Health (SDOH) | `financial_strain` | Financial Strain | `select` |  |  |  |
| Social Work Assessment | Social Determinants of Health (SDOH) | `insurance_coverage` | Insurance / Coverage | `select` |  |  |  |
| Social Work Assessment | Social Determinants of Health (SDOH) | `social_support` | Social Support | `select` |  |  |  |
| Social Work Assessment | Social Determinants of Health (SDOH) | `domestic_violence` | Domestic violence / IPV concern identified | `checkbox` |  |  |  |
| Social Work Assessment | Social Determinants of Health (SDOH) | `substance_use_concern` | Substance use concern identified | `checkbox` |  |  |  |
| Social Work Assessment | Social Determinants of Health (SDOH) | `mental_health_concern` | Mental health concern identified | `checkbox` |  |  |  |
| Social Work Assessment | Interventions and Referrals | `referrals_made` | Referrals Made (community resources, programs) | `textarea` |  |  |  |
| Social Work Assessment | Interventions and Referrals | `patient_assistance` | Prescription Assistance Program enrollment initiated | `checkbox` |  |  |  |
| Social Work Assessment | Interventions and Referrals | `discharge_planning` | Discharge planning initiated | `checkbox` |  |  |  |
| Social Work Assessment | Interventions and Referrals | `follow_up_plan` | Follow-up Plan | `textarea` |  |  |  |

## Reproductive Medicine

### Contraception Counseling — `contraception_counseling_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Contraception Counseling | Reproductive Goals | `future_pregnancy_desired` | Future Pregnancy Desired | `select` |  |  |  |
| Contraception Counseling | Reproductive Goals | `last_pregnancy_date` | Date of Last Pregnancy / Delivery (if applicable) | `date` |  |  |  |
| Contraception Counseling | Method Counseling | `contraindications` | Contraindications to Estrogen (migraines with aura, VTE, smoking ≥35 yr, uncontrolled HTN, cardiovascular disease) | `textarea` |  |  |  |
| Contraception Counseling | Method Counseling | `method_selected` | Contraceptive Method Selected | `select` |  |  |  |
| Contraception Counseling | Method Counseling | `side_effects_counseled` | Side effects, risks, and expected changes counseled | `checkbox` |  |  |  |
| Contraception Counseling | Method Counseling | `emergency_contraception` | Emergency contraception counseled (Plan B / Ella / copper IUD) | `checkbox` |  |  |  |
| Contraception Counseling | Initiation Plan | `start_date` | Planned Start Date | `date` |  |  |  |
| Contraception Counseling | Initiation Plan | `quick_start` | Quick start initiated (same day — if pregnancy reasonably excluded) | `checkbox` |  |  |  |
| Contraception Counseling | Initiation Plan | `followup` | Follow-Up Plan (IUD check string 4-6 wks / BP check with estrogen) | `text` |  |  |  |
| Contraception Counseling | Initiation Plan | `notes` | Plan Notes | `textarea` |  |  |  |

### Endometriosis — `endometriosis_management_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Endometriosis Management Visit | Disease Assessment | `staging_known` | ASRM/rASRM Stage (if surgically confirmed) | `select` |  |  |  |
| Endometriosis Management Visit | Disease Assessment | `endometrioma_size` | Endometrioma Diameter (cm — ultrasound; ≥4cm consider surgery) | `number` |  |  |  |
| Endometriosis Management Visit | Disease Assessment | `ca125` | CA-125 (U/mL — elevated in deep infiltrating, not diagnostic alone) | `number` |  |  |  |
| Endometriosis Management Visit | Symptom Burden | `dysmenorrhea` | Dysmenorrhea (0-10) | `number` |  |  |  |
| Endometriosis Management Visit | Symptom Burden | `dyspareunia` | Dyspareunia / deep pelvic pain (0-10) | `number` |  |  |  |
| Endometriosis Management Visit | Symptom Burden | `chronic_pelvic_pain` | Chronic pelvic pain — non-menstrual (0-10) | `number` |  |  |  |
| Endometriosis Management Visit | Symptom Burden | `infertility` | Infertility (primary/secondary — priority goal) | `checkbox` |  |  |  |
| Endometriosis Management Visit | Management | `hormonal_suppression` | Hormonal Suppression (first-line for pain) | `select` |  |  |  |
| Endometriosis Management Visit | Management | `surgical_referral` | Surgical referral (laparoscopy — excision preferred over ablation; endometrioma drainage + cystectomy) | `checkbox` |  |  |  |
| Endometriosis Management Visit | Management | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Fibroids Mgmt — `fibroids_management_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Uterine Fibroids (Leiomyomata) Management | Fibroid Characteristics | `uterine_size` | Uterine Size (weeks / cm on ultrasound) | `text` |  |  |  |
| Uterine Fibroids (Leiomyomata) Management | Fibroid Characteristics | `largest_fibroid` | Largest Fibroid Diameter (cm) | `number` |  |  |  |
| Uterine Fibroids (Leiomyomata) Management | Fibroid Characteristics | `fibroid_count` | Number of Fibroids (visible on US) | `number` |  |  |  |
| Uterine Fibroids (Leiomyomata) Management | Fibroid Characteristics | `figo_type` | FIGO Classification (dominant fibroid) | `select` |  |  |  |
| Uterine Fibroids (Leiomyomata) Management | Fibroid Characteristics | `cavity_distortion` | Uterine cavity distortion on SHG / hysterosonogram | `checkbox` |  |  |  |
| Uterine Fibroids (Leiomyomata) Management | Symptoms | `heavy_bleeding` | Heavy menstrual bleeding (AUB-L — quantify: PBAC score or flooding) | `checkbox` |  |  |  |
| Uterine Fibroids (Leiomyomata) Management | Symptoms | `pelvic_pressure` | Bulk symptoms (pelvic pressure / urinary frequency / constipation) | `checkbox` |  |  |  |
| Uterine Fibroids (Leiomyomata) Management | Symptoms | `dysmenorrhea` | Dysmenorrhea | `checkbox` |  |  |  |
| Uterine Fibroids (Leiomyomata) Management | Symptoms | `anemia` | Iron deficiency anemia (check CBC + ferritin) | `checkbox` |  |  |  |
| Uterine Fibroids (Leiomyomata) Management | Symptoms | `infertility` | Infertility / subfertility (submucosal fibroids reduce implantation) | `checkbox` |  |  |  |
| Uterine Fibroids (Leiomyomata) Management | Management | `medical_therapy` | Medical Therapy | `select` |  |  |  |
| Uterine Fibroids (Leiomyomata) Management | Management | `procedure` | Procedure / Surgery (if elected) | `select` |  |  |  |
| Uterine Fibroids (Leiomyomata) Management | Management | `notes` | Assessment and Plan | `textarea` |  |  |  |

### IVF Cycle Monitoring — `ivf_cycle_cf`

Screen: 1 page(s) · 3 section(s) · 16 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| IVF Cycle Monitoring Visit | Cycle Information | `cycle_day` | Cycle Day | `number` |  |  |  |
| IVF Cycle Monitoring Visit | Cycle Information | `stimulation_day` | Stimulation Day | `number` |  |  |  |
| IVF Cycle Monitoring Visit | Cycle Information | `protocol` | Ovarian Stimulation Protocol | `select` |  |  |  |
| IVF Cycle Monitoring Visit | Cycle Information | `gonadotropin_dose` | Current Gonadotropin Dose (FSH/hMG units/day) | `text` |  |  |  |
| IVF Cycle Monitoring Visit | Monitoring Results | `estradiol` | Estradiol E2 (pg/mL) | `number` |  |  |  |
| IVF Cycle Monitoring Visit | Monitoring Results | `lh` | LH (mIU/mL) | `number` |  |  |  |
| IVF Cycle Monitoring Visit | Monitoring Results | `progesterone` | Progesterone (ng/mL — premature rise if >1.5 pre-trigger) | `number` |  |  |  |
| IVF Cycle Monitoring Visit | Monitoring Results | `lead_follicle_size` | Lead Follicle Diameter (mm) | `number` |  |  |  |
| IVF Cycle Monitoring Visit | Monitoring Results | `follicles_right` | Right Ovary Follicles ≥14mm (count, sizes) | `text` |  |  |  |
| IVF Cycle Monitoring Visit | Monitoring Results | `follicles_left` | Left Ovary Follicles ≥14mm (count, sizes) | `text` |  |  |  |
| IVF Cycle Monitoring Visit | Monitoring Results | `total_follicles_14` | Total Follicles ≥14mm | `number` |  |  |  |
| IVF Cycle Monitoring Visit | Monitoring Results | `endometrial_thickness` | Endometrial Thickness (mm — target ≥7-8mm trilaminar) | `number` |  |  |  |
| IVF Cycle Monitoring Visit | Plan | `dose_adjustment` | Gonadotropin Dose Adjustment | `text` |  |  |  |
| IVF Cycle Monitoring Visit | Plan | `antagonist_started` | GnRH antagonist added (if protocol requires — LH <1-2, lead follicle ≥14mm) | `checkbox` |  |  |  |
| IVF Cycle Monitoring Visit | Plan | `trigger_plan` | Trigger Shot Plan | `select` |  |  |  |
| IVF Cycle Monitoring Visit | Plan | `next_appointment` | Next Monitoring Appointment | `text` |  |  |  |

### IVF Fertility — `reproductive_ivf_cf`

Screen: 1 page(s) · 4 section(s) · 31 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| IVF and Assisted Reproductive Technology | Infertility Diagnosis | `ivf_duration_trying` | Duration Trying to Conceive (months) | `text` |  |  |  |
| IVF and Assisted Reproductive Technology | Infertility Diagnosis | `ivf_primary_cause` | Primary Infertility Cause | `select` |  |  |  |
| IVF and Assisted Reproductive Technology | Infertility Diagnosis | `ivf_prior_pregnancies` | Gravida / Para (prior pregnancies/births) | `text` |  |  |  |
| IVF and Assisted Reproductive Technology | Infertility Diagnosis | `ivf_prior_art` | Prior ART Cycles | `select` |  |  |  |
| IVF and Assisted Reproductive Technology | Infertility Diagnosis | `ivf_male_semen` | Semen Analysis Result | `select` |  |  |  |
| IVF and Assisted Reproductive Technology | Ovarian Reserve Testing | `ivf_amh` | AMH (ng/mL) | `number` |  |  |  |
| IVF and Assisted Reproductive Technology | Ovarian Reserve Testing | `ivf_amh_interpretation` | AMH Interpretation | `select` |  |  |  |
| IVF and Assisted Reproductive Technology | Ovarian Reserve Testing | `ivf_fsh_day3` | Day 3 FSH (mIU/mL) | `number` |  |  |  |
| IVF and Assisted Reproductive Technology | Ovarian Reserve Testing | `ivf_afc` | Antral Follicle Count (AFC) Total | `number` |  |  |  |
| IVF and Assisted Reproductive Technology | Ovarian Reserve Testing | `ivf_e2_day3` | Day 3 Estradiol E2 (pg/mL) | `number` |  |  |  |
| IVF and Assisted Reproductive Technology | Ovarian Reserve Testing | `ivf_poseidon_group` | POSEIDON Classification (poor response) | `select` |  |  |  |
| IVF and Assisted Reproductive Technology | Stimulation Protocol and Monitoring | `ivf_protocol` | Ovarian Stimulation Protocol | `select` |  |  |  |
| IVF and Assisted Reproductive Technology | Stimulation Protocol and Monitoring | `ivf_gonadotropin` | Gonadotropin Protocol (type and dose) | `text` |  |  |  |
| IVF and Assisted Reproductive Technology | Stimulation Protocol and Monitoring | `ivf_stimulation_days` | Days of Stimulation | `number` |  |  |  |
| IVF and Assisted Reproductive Technology | Stimulation Protocol and Monitoring | `ivf_peak_e2` | Peak Estradiol on Trigger Day (pg/mL) | `number` |  |  |  |
| IVF and Assisted Reproductive Technology | Stimulation Protocol and Monitoring | `ivf_follicles_on_trigger` | Number of Follicles over 14mm on Trigger Day | `number` |  |  |  |
| IVF and Assisted Reproductive Technology | Stimulation Protocol and Monitoring | `ivf_trigger` | Trigger Agent | `select` |  |  |  |
| IVF and Assisted Reproductive Technology | Stimulation Protocol and Monitoring | `ivf_ohss_risk` | OHSS Risk | `select` |  |  |  |
| IVF and Assisted Reproductive Technology | Egg Retrieval and Embryo Transfer | `ivf_oocytes_retrieved` | Oocytes Retrieved | `number` |  |  |  |
| IVF and Assisted Reproductive Technology | Egg Retrieval and Embryo Transfer | `ivf_mii_oocytes` | Mature (MII) Oocytes | `number` |  |  |  |
| IVF and Assisted Reproductive Technology | Egg Retrieval and Embryo Transfer | `ivf_fertilization_method` | Fertilization Method | `select` |  |  |  |
| IVF and Assisted Reproductive Technology | Egg Retrieval and Embryo Transfer | `ivf_fertilized` | Fertilized (2PN) | `number` |  |  |  |
| IVF and Assisted Reproductive Technology | Egg Retrieval and Embryo Transfer | `ivf_blastocysts` | Blastocysts (Day 5/6) | `number` |  |  |  |
| IVF and Assisted Reproductive Technology | Egg Retrieval and Embryo Transfer | `ivf_embryos_biopsied` | Embryos Biopsied for PGT-A | `number` |  |  |  |
| IVF and Assisted Reproductive Technology | Egg Retrieval and Embryo Transfer | `ivf_euploid_embryos` | Euploid Embryos (PGT-A normal) | `number` |  |  |  |
| IVF and Assisted Reproductive Technology | Egg Retrieval and Embryo Transfer | `ivf_pgt_a` | PGT-A Testing | `select` |  |  |  |
| IVF and Assisted Reproductive Technology | Egg Retrieval and Embryo Transfer | `ivf_transfer_type` | Embryo Transfer Type | `select` |  |  |  |
| IVF and Assisted Reproductive Technology | Egg Retrieval and Embryo Transfer | `ivf_embryos_transferred` | Number of Embryos Transferred | `number` |  |  |  |
| IVF and Assisted Reproductive Technology | Egg Retrieval and Embryo Transfer | `ivf_beta_hcg_date` | Beta hCG Test Date (9-11 days post transfer) | `date` |  |  |  |
| IVF and Assisted Reproductive Technology | Egg Retrieval and Embryo Transfer | `ivf_outcome` | Cycle Outcome | `select` |  |  |  |
| IVF and Assisted Reproductive Technology | Egg Retrieval and Embryo Transfer | `ivf_notes` | Additional Notes | `textarea` |  |  |  |

### Male Infertility — `reproductive_male_infertility_cf`

Screen: 1 page(s) · 4 section(s) · 29 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Male Infertility Evaluation | Semen Analysis | `mi_sa_date` | Semen Analysis Date | `date` |  |  |  |
| Male Infertility Evaluation | Semen Analysis | `mi_abstinence_days` | Abstinence Days (2-7 optimal) | `number` |  |  |  |
| Male Infertility Evaluation | Semen Analysis | `mi_volume_ml` | Semen Volume (mL) | `number` |  |  |  |
| Male Infertility Evaluation | Semen Analysis | `mi_concentration` | Sperm Concentration (million/mL) | `number` |  |  |  |
| Male Infertility Evaluation | Semen Analysis | `mi_total_motile` | Total Motile Sperm Count (million) | `number` |  |  |  |
| Male Infertility Evaluation | Semen Analysis | `mi_motility_pr` | Progressive Motility (%) | `number` |  |  |  |
| Male Infertility Evaluation | Semen Analysis | `mi_motility_total` | Total Motility (%) | `number` |  |  |  |
| Male Infertility Evaluation | Semen Analysis | `mi_morphology` | Normal Morphology - Kruger Strict (%) | `number` |  |  |  |
| Male Infertility Evaluation | Semen Analysis | `mi_who_classification` | WHO 2021 Classification | `select` |  |  |  |
| Male Infertility Evaluation | Semen Analysis | `mi_repeat_sa` | Repeat Semen Analysis (abnormal repeat in 4-6 weeks) | `select` |  |  |  |
| Male Infertility Evaluation | Hormonal Evaluation | `mi_fsh` | FSH (mIU/mL) | `number` |  |  |  |
| Male Infertility Evaluation | Hormonal Evaluation | `mi_lh` | LH (mIU/mL) | `number` |  |  |  |
| Male Infertility Evaluation | Hormonal Evaluation | `mi_testosterone_total` | Total Testosterone (ng/dL) | `number` |  |  |  |
| Male Infertility Evaluation | Hormonal Evaluation | `mi_testosterone_free` | Free Testosterone (pg/mL) | `number` |  |  |  |
| Male Infertility Evaluation | Hormonal Evaluation | `mi_estradiol` | Estradiol E2 (pg/mL) | `number` |  |  |  |
| Male Infertility Evaluation | Hormonal Evaluation | `mi_prolactin` | Prolactin (ng/mL) | `number` |  |  |  |
| Male Infertility Evaluation | Hormonal Evaluation | `mi_hormonal_pattern` | Hormonal Pattern | `select` |  |  |  |
| Male Infertility Evaluation | Etiology | `mi_varicocele` | Varicocele | `select` |  |  |  |
| Male Infertility Evaluation | Etiology | `mi_obstruction` | Obstructive Azoospermia | `select` |  |  |  |
| Male Infertility Evaluation | Etiology | `mi_genetic_testing` | Genetic Testing | `select` |  |  |  |
| Male Infertility Evaluation | Etiology | `mi_cftr_testing` | CFTR Mutation (CBAVD) | `select` |  |  |  |
| Male Infertility Evaluation | Etiology | `mi_prior_history` | Relevant History (cryptorchidism, mumps orchitis, chemotherapy, radiation) | `textarea` |  |  |  |
| Male Infertility Evaluation | Treatment Plan | `mi_surgical_treatment` | Surgical Intervention | `select` |  |  |  |
| Male Infertility Evaluation | Treatment Plan | `mi_sperm_retrieval_result` | Sperm Retrieval Result | `select` |  |  |  |
| Male Infertility Evaluation | Treatment Plan | `mi_medical_treatment` | Medical Treatment | `select` |  |  |  |
| Male Infertility Evaluation | Treatment Plan | `mi_art_recommendation` | ART Recommendation | `select` |  |  |  |
| Male Infertility Evaluation | Treatment Plan | `mi_lifestyle` | Lifestyle Counseling (heat avoidance, smoking, anabolic steroids, BMI) | `textarea` |  |  |  |
| Male Infertility Evaluation | Treatment Plan | `mi_urology_referral` | Reproductive Urology Referral | `select` |  |  |  |
| Male Infertility Evaluation | Treatment Plan | `mi_notes` | Additional Notes | `textarea` |  |  |  |

### Male Infertility Evaluation — `male_infertility_evaluation_cf`

Screen: 1 page(s) · 2 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Male Infertility — Semen Analysis and Evaluation | Semen Analysis (WHO 2021 Reference Values) | `concentration` | Sperm Concentration (million/mL; WHO 5th centile: ≥16 M/mL; oligozoospermia <16 M/mL; severe oligozoospermia <5 M/mL; cryptozoospermia <1 M/mL; azoospermia = 0; atleast 2 specimens 2-3 months apart for diagnosis) | `number` |  |  |  |
| Male Infertility — Semen Analysis and Evaluation | Semen Analysis (WHO 2021 Reference Values) | `motility` | Total Motility (%; WHO 5th centile: ≥42% total motile; ≥30% progressive motility; asthenozoospermia <42%; multiple defects common (OAT = oligoasthenoteratozoospermia)) | `number` |  |  |  |
| Male Infertility — Semen Analysis and Evaluation | Diagnostic Workup | `hormones` | Hormonal Assessment (FSH: elevated = primary testicular failure (Sertoli cell only, Klinefelter); low/normal FSH + oligospermia = hypogonadotropic; LH; total testosterone (AM fasting); prolactin (if low T + low LH); estradiol; TSH; inhibin B marker of spermatogenesis; karyotype if azoospermia or severe oligospermia; Y-chromosome microdeletion (AZFa/b/c) for non-obstructive azoospermia; CFTR mutation for obstructive azoospermia/CBAVD) | `text` |  |  |  |
| Male Infertility — Semen Analysis and Evaluation | Diagnostic Workup | `azoospermia_type` | Azoospermia Classification | `select` |  |  |  |
| Male Infertility — Semen Analysis and Evaluation | Diagnostic Workup | `varicocele` | Varicocele Assessment | `select` |  |  |  |

### Recurrent Preg Loss — `recurrent_pregnancy_loss_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Recurrent Pregnancy Loss Evaluation | Loss History | `prior_losses` | Total Pregnancy Losses | `number` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | Loss History | `consecutive_losses` | Consecutive Losses (RPL defined as ≥2 clinical pregnancy losses) | `number` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | Loss History | `gestational_ages` | Gestational Ages at Time of Loss (weeks) | `textarea` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | Loss History | `karyotype_losses` | Pregnancy products sent for karyotype / chromosomal microarray | `checkbox` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | Loss History | `most_common_finding` | Chromosomal Result (if available) | `select` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | RPL Workup (ASRM Evidence-Based) | `antiphospholipid` | Antiphospholipid syndrome workup ordered (ACA, B2GP1, lupus anticoagulant × 2 tests 12 wks apart — strongest treatable cause) | `checkbox` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | RPL Workup (ASRM Evidence-Based) | `karyotype_parents` | Parental karyotype (5% balanced translocation in RPL couples) | `checkbox` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | RPL Workup (ASRM Evidence-Based) | `uterine_anatomy` | Uterine Anatomy Evaluation | `select` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | RPL Workup (ASRM Evidence-Based) | `tsh` | TSH (mIU/L — treat if >2.5 in RPL, even subclinical hypothyroid) | `number` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | RPL Workup (ASRM Evidence-Based) | `thrombophilia` | Hereditary thrombophilia panel (Factor V Leiden, prothrombin G20210A — controversial in RPL) | `checkbox` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | Management | `aspirin_heparin` | Low-dose aspirin + LMWH (if APS confirmed — reduces miscarriage rate from 90% → 25%) | `checkbox` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | Management | `progesterone` | Progesterone supplementation (empiric — PRISM trial supports vaginal progesterone for subchorionic bleeding/threatened AB) | `checkbox` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | Management | `ivf_pgt_a` | IVF with PGT-A discussed (for recurrent aneuploid losses or advanced maternal age) | `checkbox` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | Management | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Recurrent Preg Loss — `reproductive_recurrent_pregnancy_loss_cf`

Screen: 1 page(s) · 3 section(s) · 20 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Recurrent Pregnancy Loss Evaluation | Loss History | `rpl_number_losses` | Number of Pregnancy Losses (consecutive) | `number` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | Loss History | `rpl_loss_timing` | Typical Loss Timing | `select` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | Loss History | `rpl_prior_live_births` | Prior Live Births | `number` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | Loss History | `rpl_products_of_conception_karyotype` | POC Karyotype (if performed) | `select` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | Loss History | `rpl_most_recent_loss_date` | Most Recent Loss Date | `date` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | Diagnostic Workup | `rpl_aps_testing` | Antiphospholipid Syndrome (APS) Testing | `select` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | Diagnostic Workup | `rpl_aps_antibodies` | APS Antibody Titers (lupus AC, aCL IgG/IgM, anti-b2GPI) | `textarea` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | Diagnostic Workup | `rpl_parental_karyotype` | Parental Karyotype | `select` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | Diagnostic Workup | `rpl_uterine_anatomy` | Uterine Anatomy Assessment | `select` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | Diagnostic Workup | `rpl_imaging_method` | Uterine Imaging Method | `select` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | Diagnostic Workup | `rpl_thyroid` | Thyroid Screen | `select` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | Diagnostic Workup | `rpl_thrombophilia` | Inherited Thrombophilia Testing | `select` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | Diagnostic Workup | `rpl_unexplained` | Cause Identified | `select` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | Treatment and Next Pregnancy Plan | `rpl_aps_treatment` | APS Treatment (if confirmed) | `select` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | Treatment and Next Pregnancy Plan | `rpl_progesterone` | Progesterone Supplementation | `select` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | Treatment and Next Pregnancy Plan | `rpl_levothyroxine` | Levothyroxine (TSH target under 2.5) | `select` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | Treatment and Next Pregnancy Plan | `rpl_pgt_a` | PGT-A for Next IVF Cycle | `select` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | Treatment and Next Pregnancy Plan | `rpl_counseling` | Counseling and Support | `select` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | Treatment and Next Pregnancy Plan | `rpl_prognosis` | Prognosis Discussion (live birth rate 60-80% with unexplained RPL) | `textarea` |  |  |  |
| Recurrent Pregnancy Loss Evaluation | Treatment and Next Pregnancy Plan | `rpl_notes` | Additional Notes | `textarea` |  |  |  |

## Sleep Medicine

### CPAP Follow-Up — `cpap_followup_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| PAP Therapy Follow-Up | PAP Compliance (from Device Download) | `avg_hours_night` | Average Hours/Night (30-day) | `number` |  |  |  |
| PAP Therapy Follow-Up | PAP Compliance (from Device Download) | `pct_nights_4hr` | Nights Used ≥4 hrs (%) | `number` |  |  |  |
| PAP Therapy Follow-Up | PAP Compliance (from Device Download) | `residual_ahi` | Residual AHI (events/hr) | `number` |  |  |  |
| PAP Therapy Follow-Up | PAP Compliance (from Device Download) | `pressure_setting` | CPAP Pressure or APAP Range (cmH2O) | `text` |  |  |  |
| PAP Therapy Follow-Up | PAP Compliance (from Device Download) | `leak_90pct` | 90th Percentile Leak Rate (L/min) | `number` |  |  |  |
| PAP Therapy Follow-Up | Symptom Review | `ess_score` | Epworth Sleepiness Scale (0-24) | `number` |  |  |  |
| PAP Therapy Follow-Up | Symptom Review | `snoring_resolved` | Snoring resolved on PAP | `checkbox` |  |  |  |
| PAP Therapy Follow-Up | Symptom Review | `witnessed_apneas_resolved` | Witnessed apneas resolved on PAP | `checkbox` |  |  |  |
| PAP Therapy Follow-Up | Symptom Review | `side_effects` | Side Effects / Issues | `textarea` |  |  |  |
| PAP Therapy Follow-Up | Plan | `compliance_adequate` | Compliance adequate (CMS: >4hrs ≥70% of nights in 30-day window) | `checkbox` |  |  |  |
| PAP Therapy Follow-Up | Plan | `mask_change` | Mask change ordered | `checkbox` |  |  |  |
| PAP Therapy Follow-Up | Plan | `pressure_adjustment` | Pressure Adjustment (if any) | `text` |  |  |  |
| PAP Therapy Follow-Up | Plan | `retitration_ordered` | Retitration study ordered | `checkbox` |  |  |  |
| PAP Therapy Follow-Up | Plan | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Insomnia — `sleep_medicine_insomnia_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Insomnia Disorder — CBT-I, Pharmacotherapy, and Comorbidity Management | Insomnia Classification, Epidemiology, and Assessment | `insomnia_f1` | Insomnia Evaluation: DEFINITION (DIFFICULTY INITIATING Or MAINTAINING SLEEP Or EARLY MORNING AWAKENING; DESPITE ADEQUATE OPPORTUNITY; DAYTIME FUNCTIONAL IMPAIRMENT; EPIDEMIOLOGY (10-15 pct POPULATION CHRONIC INSOMNIA; 20-30 pct TRANSIENT; WOMEN MORE PREVALENT 1.5X; OLDER ADULTS; COMORBID CONDITIONS; CLASSIFICATION (ACUTE SHORT TERM UNDER 3 MONTHS; CHRONIC: OVER 3 MONTHS 3 NIGHTS WEEKLY Or MORE; DSMS-5: DISORDER IF MEETS FREQUENCY DURATION CRITERIA; SUBTYPES (SLEEP ONSET INSOMNIA: DIFFICULTY FALLING ASLEEP; SLEEP MAINTENANCE: WAKING MIDDLE NIGHT RETURNING SLEEP; EARLY MORNING AWAKENING DEPRESSION ASSOCIATED; MIXED; ETIOLOGY 3P MODEL (PREDISPOSING: GENETIC ANXIETY HYPERAROUSAL; PRECIPITATING: STRESS TRAUMA ILLNESS MEDICATIONS; PERPETUATING: CONDITIONED AROUSAL MALADAPTIVE BEHAVIORS; COMORBID CONDITIONS (DEPRESSION ANXIETY BIDIRECTIONAL; PAIN SYNDROMES; RESTLESS LEGS SYNDROME; MEDICAL: HEART FAILURE COPD GERD MENOPAUSE; MEDICATIONS: STEROIDS BETA BLOCKERS STIMULANTS ALCOHOL; SUBSTANCE USE; ASSESSMENT (SLEEP DIARY 1-2 WEEKS: BEDTIME WAKE TIME TST; SLEEP QUALITY; DAYTIME FUNCTIONING; PITTSBURGH SLEEP QUALITY INDEX PSQI: 0-21; OVER 5 POOR; INSOMNIA SEVERITY INDEX ISI: 0-28; OVER 14 MODERATE; EPWORTH SLEEPINESS SCALE: IF EXCESSIVE DAYTIME SLEEPINESS CONSIDER OSA; POLYSOMNOGRAPHY NOT ROUTINE: WHEN OSA OR PARASOMNIAS SUSPECTED; ACTIGRAPHY: OBJECTIVE SLEEP-WAKE PATTERNS OVER WEEKS) | `text` |  |  |  |
| Insomnia Disorder — CBT-I, Pharmacotherapy, and Comorbidity Management | Insomnia Classification, Epidemiology, and Assessment | `insomnia_f2` | CBT-I Treatment and Pharmacological Options | `select` |  |  |  |

### Insomnia Assessment — `insomnia_assessment_cf`

Screen: 1 page(s) · 3 section(s) · 11 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Insomnia Assessment | Insomnia Characteristics | `isi_score` | Insomnia Severity Index (ISI, 0-28) | `number` |  |  |  |
| Insomnia Assessment | Insomnia Characteristics | `insomnia_type` | Insomnia Type | `select` |  |  |  |
| Insomnia Assessment | Insomnia Characteristics | `duration` | Duration | `select` |  |  |  |
| Insomnia Assessment | Insomnia Characteristics | `avg_sleep_time` | Average Time in Bed / Sleep Time (hours) | `text` |  |  |  |
| Insomnia Assessment | Insomnia Characteristics | `comorbid_depression` | Comorbid depression (PHQ-9 elevated) | `checkbox` |  |  |  |
| Insomnia Assessment | Insomnia Characteristics | `comorbid_anxiety` | Comorbid anxiety (GAD-7 elevated) | `checkbox` |  |  |  |
| Insomnia Assessment | CBT-I Plan | `cbt_i_components` | CBT-I Components Prescribed (sleep restriction, stimulus control, sleep hygiene, cognitive restructuring, relaxation) | `textarea` |  |  |  |
| Insomnia Assessment | CBT-I Plan | `sleep_diary_ordered` | Sleep diary provided | `checkbox` |  |  |  |
| Insomnia Assessment | CBT-I Plan | `referral_psychologist` | Referral to CBT-I psychologist | `checkbox` |  |  |  |
| Insomnia Assessment | Pharmacotherapy (if CBT-I inadequate) | `sleep_med` | Sleep Aid Prescribed | `select` |  |  |  |
| Insomnia Assessment | Pharmacotherapy (if CBT-I inadequate) | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Narcolepsy — `sleep_medicine_narcolepsy_cf`

Screen: 1 page(s) · 3 section(s) · 21 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Narcolepsy and Hypersomnia Evaluation | Symptoms and Presentation | `narc_age_onset` | Age of Symptom Onset (bimodal peaks: 15-25 and 35-45) | `number` |  |  |  |
| Narcolepsy and Hypersomnia Evaluation | Symptoms and Presentation | `narc_ess_score` | Epworth Sleepiness Scale (ESS) Score (typically 15-24 in narcolepsy) | `number` |  |  |  |
| Narcolepsy and Hypersomnia Evaluation | Symptoms and Presentation | `narc_cataplexy` | Cataplexy (sudden loss of muscle tone with emotion) | `select` |  |  |  |
| Narcolepsy and Hypersomnia Evaluation | Symptoms and Presentation | `narc_cataplexy_triggers` | Cataplexy Triggers (laughter most common, surprise, excitement, anger) | `textarea` |  |  |  |
| Narcolepsy and Hypersomnia Evaluation | Symptoms and Presentation | `narc_sleep_paralysis` | Sleep Paralysis | `select` |  |  |  |
| Narcolepsy and Hypersomnia Evaluation | Symptoms and Presentation | `narc_hypnagogic_hallucinations` | Hypnagogic/Hypnopompic Hallucinations | `select` |  |  |  |
| Narcolepsy and Hypersomnia Evaluation | Symptoms and Presentation | `narc_disrupted_nocturnal` | Disrupted Nocturnal Sleep | `select` |  |  |  |
| Narcolepsy and Hypersomnia Evaluation | Symptoms and Presentation | `narc_automatic_behavior` | Automatic Behavior (microsleeps) | `select` |  |  |  |
| Narcolepsy and Hypersomnia Evaluation | Diagnostic Testing | `narc_psg_mslt_date` | PSG/MSLT Date | `date` |  |  |  |
| Narcolepsy and Hypersomnia Evaluation | Diagnostic Testing | `narc_psg_findings` | Nocturnal PSG Findings (night before MSLT) | `select` |  |  |  |
| Narcolepsy and Hypersomnia Evaluation | Diagnostic Testing | `narc_mslt_sol` | MSLT Mean Sleep Onset Latency (min) - narcolepsy under 8 min | `number` |  |  |  |
| Narcolepsy and Hypersomnia Evaluation | Diagnostic Testing | `narc_soremps` | Number of SOREMPs on MSLT (narcolepsy requires 2 or more) | `number` |  |  |  |
| Narcolepsy and Hypersomnia Evaluation | Diagnostic Testing | `narc_csf_hypocretin` | CSF Hypocretin-1 (Orexin) Level | `select` |  |  |  |
| Narcolepsy and Hypersomnia Evaluation | Diagnostic Testing | `narc_diagnosis` | Diagnosis | `select` |  |  |  |
| Narcolepsy and Hypersomnia Evaluation | Treatment | `narc_wake_promoting` | Wake-Promoting Agent (EDS) | `select` |  |  |  |
| Narcolepsy and Hypersomnia Evaluation | Treatment | `narc_sodium_oxybate` | Sodium Oxybate (GHB - Xyrem) for Cataplexy and EDS | `select` |  |  |  |
| Narcolepsy and Hypersomnia Evaluation | Treatment | `narc_cataplexy_agent` | Cataplexy Agent (if not on oxybate) | `select` |  |  |  |
| Narcolepsy and Hypersomnia Evaluation | Treatment | `narc_naps` | Scheduled Naps | `select` |  |  |  |
| Narcolepsy and Hypersomnia Evaluation | Treatment | `narc_driving_safety` | Driving Safety Counseling | `select` |  |  |  |
| Narcolepsy and Hypersomnia Evaluation | Treatment | `narc_schedule` | DEA Schedule Documentation | `select` |  |  |  |
| Narcolepsy and Hypersomnia Evaluation | Treatment | `narc_notes` | Additional Notes | `textarea` |  |  |  |

### Narcolepsy / Hypersomnia — `sleep_medicine_hypersomnia_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Central Hypersomnias — Narcolepsy, MSLT, and Idiopathic Hypersomnia | Narcolepsy Classification and Diagnosis | `narcolepsy_dx` | Narcolepsy Type 1 vs. Type 2 Criteria (NARCOLEPSY TYPE 1 (NT1) — HYPOCRETIN DEFICIENCY: ICSD-3 criteria: excessive daytime sleepiness >=3 months PLUS: CSF hypocretin-1 <=110 pg/mL (or <1/3 of normal mean) OR cataplexy + MSLT criteria; PATHOPHYSIOLOGY: selective loss of hypocretin-producing neurons (lateral hypothalamus); autoimmune destruction (HLA DQB1*06:02 — >95% of NT1); CATAPLEXY: sudden bilateral loss of muscle tone triggered by emotion (laughter, surprise, anger); consciousness preserved; MSLT CRITERIA for NT1 (without CSF hypocretin): mean sleep latency <=8 min + >=2 SOREMPs (sleep-onset REM periods); NARCOLEPSY TYPE 2 (NT2): EDS + MSLT criteria (<=8 min latency + >=2 SOREMPs); NO cataplexy; CSF hypocretin normal (>110 pg/mL or cannot be tested); HLA less commonly DQB1*06:02; MSLT PROTOCOL: 4-5 naps at 2-hour intervals (0800, 1000, 1200, 1400, 1600); preceded by overnight PSG (rule out: OSA, PLMD, insufficient sleep); MEDICATION WASHOUT: 2 weeks from most medications (REM-suppressing, sedating, stimulating); SOREMP: REM sleep occurring within 15 minutes of sleep onset; OVERNIGHT PSG SOREMP: one PSG-SOREMP = one MSLT-SOREMP for NT1 calculation | `text` |  |  |  |
| Central Hypersomnias — Narcolepsy, MSLT, and Idiopathic Hypersomnia | Narcolepsy Classification and Diagnosis | `treatment` | Narcolepsy Treatment Algorithm | `select` |  |  |  |
| Central Hypersomnias — Narcolepsy, MSLT, and Idiopathic Hypersomnia | Idiopathic Hypersomnia Treatment | `ih_dx` | Idiopathic Hypersomnia Diagnosis and Prevalence (IDIOPATHIC HYPERSOMNIA (IH): ICSD-3: EDS + long sleep time (>11h/24h) or short sleep time with unrefreshing naps; no cataplexy; MSLT: mean latency <=8 min + <2 SOREMPs (to distinguish from NT2); OR MSL >8 min with long sleep time document; PATHOPHYSIOLOGY: unknown; possible GABA-A receptor potentiation (small bioactive peptide in CSF); sleep inertia prominent (extreme difficulty awakening); SLEEP DRUNKENNESS: very severe morning confusion + automatic behavior; distinguishes IH from narcolepsy; ACTIGRAPHY + SLEEP DIARY: confirms long total sleep time before MSLT; DIAGNOSIS OF EXCLUSION: rule out sleep disorders (OSA, PLMD, circadian disorders), medications (sedating), psychiatric disorders (depression), thyroid, chronic fatigue; PREVALENCE: 0.5-1% (rarer than narcolepsy); HLA associations different from NT1; BIOMARKER SEARCH: CSF GABA-A potentiating peptide (research setting; not clinically available); CLINICAL FEATURES: long naps unrefreshing (unlike narcolepsy where brief naps refreshing); continuous sleepiness (not nap-wake cycling); foggy cognition; significant disability; quality of life severely impaired) | `text` |  |  |  |
| Central Hypersomnias — Narcolepsy, MSLT, and Idiopathic Hypersomnia | Idiopathic Hypersomnia Treatment | `ih_treatment` | IH Treatment — Clarithromycin and Flumazenil | `select` |  |  |  |

### Narcolepsy Eval — `narcolepsy_evaluation_cf`

Screen: 1 page(s) · 3 section(s) · 15 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Narcolepsy / Hypersomnia Evaluation | Clinical Features | `ess_score` | Epworth Sleepiness Scale (ESS, 0-24; >10 = EDS) | `number` |  |  |  |
| Narcolepsy / Hypersomnia Evaluation | Clinical Features | `cataplexy` | Cataplexy present (muscle weakness triggered by emotion) | `checkbox` |  |  |  |
| Narcolepsy / Hypersomnia Evaluation | Clinical Features | `sleep_paralysis` | Sleep paralysis episodes | `checkbox` |  |  |  |
| Narcolepsy / Hypersomnia Evaluation | Clinical Features | `hypnagogic_hallucinations` | Hypnagogic / hypnopompic hallucinations | `checkbox` |  |  |  |
| Narcolepsy / Hypersomnia Evaluation | Clinical Features | `fragmented_nocturnal` | Fragmented nocturnal sleep | `checkbox` |  |  |  |
| Narcolepsy / Hypersomnia Evaluation | Clinical Features | `automatic_behaviors` | Automatic behaviors (carries out tasks without memory) | `checkbox` |  |  |  |
| Narcolepsy / Hypersomnia Evaluation | Diagnostic Testing (MSLT) | `prior_psg_date` | Prior Night PSG Date | `date` |  |  |  |
| Narcolepsy / Hypersomnia Evaluation | Diagnostic Testing (MSLT) | `mslt_mean_sleep_latency` | MSLT Mean Sleep Latency (min — ≤8 min = EDS) | `number` |  |  |  |
| Narcolepsy / Hypersomnia Evaluation | Diagnostic Testing (MSLT) | `soremp_count` | SOREMPs on MSLT (≥2 + PSG SOREMP = criteria met) | `number` |  |  |  |
| Narcolepsy / Hypersomnia Evaluation | Diagnostic Testing (MSLT) | `psg_soremp` | PSG SOREMP <15 min (counts as 1 SOREMP for criteria) | `checkbox` |  |  |  |
| Narcolepsy / Hypersomnia Evaluation | Diagnostic Testing (MSLT) | `hypocretin` | CSF Hypocretin-1 Level (pg/mL — ≤110 = NT1) | `number` |  |  |  |
| Narcolepsy / Hypersomnia Evaluation | Diagnosis and Treatment | `narcolepsy_type` | Diagnosis | `select` |  |  |  |
| Narcolepsy / Hypersomnia Evaluation | Diagnosis and Treatment | `wake_promoting` | Wake-Promoting Agent | `select` |  |  |  |
| Narcolepsy / Hypersomnia Evaluation | Diagnosis and Treatment | `sodium_oxybate` | Sodium oxybate / low-sodium oxybate (Xyrem/Lumryz) prescribed for cataplexy | `checkbox` |  |  |  |
| Narcolepsy / Hypersomnia Evaluation | Diagnosis and Treatment | `notes` | Assessment and Plan | `textarea` |  |  |  |

### RLS / PLMD — `rls_plmd_evaluation_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| RLS / PLMD Evaluation | IRLSSG Diagnostic Criteria for RLS | `urge_to_move` | 1. Urge to move legs, usually accompanied by unpleasant sensations | `checkbox` |  |  |  |
| RLS / PLMD Evaluation | IRLSSG Diagnostic Criteria for RLS | `worse_rest` | 2. Symptoms worsen during inactivity / rest | `checkbox` |  |  |  |
| RLS / PLMD Evaluation | IRLSSG Diagnostic Criteria for RLS | `relieved_movement` | 3. Partially/totally relieved by movement | `checkbox` |  |  |  |
| RLS / PLMD Evaluation | IRLSSG Diagnostic Criteria for RLS | `worse_evening` | 4. Symptoms exclusively or predominantly in evening / night | `checkbox` |  |  |  |
| RLS / PLMD Evaluation | IRLSSG Diagnostic Criteria for RLS | `irls_score` | IRLS Rating Scale (0-40) | `number` |  |  |  |
| RLS / PLMD Evaluation | PLMD (from Sleep Study) | `plmi` | PLM Index (PLMI, events/hr) | `number` |  |  |  |
| RLS / PLMD Evaluation | PLMD (from Sleep Study) | `plmai` | PLM-Arousal Index (PLMAI) | `number` |  |  |  |
| RLS / PLMD Evaluation | PLMD (from Sleep Study) | `plmd_diagnosis` | PLMD diagnosed (PLMI ≥15 adults / ≥5 children + insomnia/EDS + not RLS) | `checkbox` |  |  |  |
| RLS / PLMD Evaluation | Workup and Treatment | `ferritin` | Serum Ferritin (ng/mL — target >75 for RLS) | `number` |  |  |  |
| RLS / PLMD Evaluation | Workup and Treatment | `iron_supplementation` | Iron supplementation recommended (ferritin <75) | `checkbox` |  |  |  |
| RLS / PLMD Evaluation | Workup and Treatment | `rls_tx` | RLS Pharmacotherapy | `select` |  |  |  |
| RLS / PLMD Evaluation | Workup and Treatment | `augmentation_noted` | Dopamine agonist augmentation noted (symptoms spreading / earlier onset) | `checkbox` |  |  |  |
| RLS / PLMD Evaluation | Workup and Treatment | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Sleep Apnea OSA — `sleep_medicine_osa_cf`

Screen: 1 page(s) · 3 section(s) · 25 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Obstructive Sleep Apnea Evaluation | Symptoms and Screening | `osa_epworth_score` | Epworth Sleepiness Scale (ESS) Score (0-24, pathologic over 10) | `number` |  |  |  |
| Obstructive Sleep Apnea Evaluation | Symptoms and Screening | `osa_stop_bang` | STOP-BANG Score | `select` |  |  |  |
| Obstructive Sleep Apnea Evaluation | Symptoms and Screening | `osa_snoring` | Snoring | `select` |  |  |  |
| Obstructive Sleep Apnea Evaluation | Symptoms and Screening | `osa_witnessed_apneas` | Witnessed Apneas | `select` |  |  |  |
| Obstructive Sleep Apnea Evaluation | Symptoms and Screening | `osa_nocturia` | Nocturia (OSA-associated) | `select` |  |  |  |
| Obstructive Sleep Apnea Evaluation | Symptoms and Screening | `osa_morning_headaches` | Morning Headaches | `select` |  |  |  |
| Obstructive Sleep Apnea Evaluation | Symptoms and Screening | `osa_risk_factors` | Risk Factors (BMI, neck circumference over 40 cm, retrognathia, nasal obstruction, hypothyroid, acromegaly) | `textarea` |  |  |  |
| Obstructive Sleep Apnea Evaluation | Sleep Testing | `osa_test_type` | Sleep Study Type | `select` |  |  |  |
| Obstructive Sleep Apnea Evaluation | Sleep Testing | `osa_test_date` | Sleep Study Date | `date` |  |  |  |
| Obstructive Sleep Apnea Evaluation | Sleep Testing | `osa_ahi` | AHI (Apnea-Hypopnea Index - events/hour) | `number` |  |  |  |
| Obstructive Sleep Apnea Evaluation | Sleep Testing | `osa_ahi_severity` | AHI Severity Classification | `select` |  |  |  |
| Obstructive Sleep Apnea Evaluation | Sleep Testing | `osa_nadir_spo2` | Nadir SpO2 (%) | `number` |  |  |  |
| Obstructive Sleep Apnea Evaluation | Sleep Testing | `osa_time_under_90` | Time SpO2 under 90% (% of total sleep) | `number` |  |  |  |
| Obstructive Sleep Apnea Evaluation | Sleep Testing | `osa_ahi_supine` | Supine AHI (positional component) | `number` |  |  |  |
| Obstructive Sleep Apnea Evaluation | Sleep Testing | `osa_ahi_nonsupine` | Non-Supine AHI | `number` |  |  |  |
| Obstructive Sleep Apnea Evaluation | Sleep Testing | `osa_plm_index` | PLM Index (if assessed) | `number` |  |  |  |
| Obstructive Sleep Apnea Evaluation | Treatment | `osa_primary_treatment` | Primary Treatment | `select` |  |  |  |
| Obstructive Sleep Apnea Evaluation | Treatment | `osa_cpap_pressure` | CPAP/APAP Pressure Setting (cmH2O) | `number` |  |  |  |
| Obstructive Sleep Apnea Evaluation | Treatment | `osa_cpap_compliance` | CPAP Compliance (CMS: over 4h for 70% of nights in 30 days) | `select` |  |  |  |
| Obstructive Sleep Apnea Evaluation | Treatment | `osa_cpap_ahi_on_therapy` | Residual AHI on CPAP (should be under 5) | `number` |  |  |  |
| Obstructive Sleep Apnea Evaluation | Treatment | `osa_cpap_mask_type` | Mask Interface | `select` |  |  |  |
| Obstructive Sleep Apnea Evaluation | Treatment | `osa_weight_management` | Weight Management | `select` |  |  |  |
| Obstructive Sleep Apnea Evaluation | Treatment | `osa_treatment_response` | Symptom Response to Treatment | `select` |  |  |  |
| Obstructive Sleep Apnea Evaluation | Treatment | `osa_comorbid_management` | Comorbid Management (hypertension, AFib, metabolic syndrome, depression - improved with CPAP) | `textarea` |  |  |  |
| Obstructive Sleep Apnea Evaluation | Treatment | `osa_notes` | Additional Notes | `textarea` |  |  |  |

### Sleep Study Interp — `sleep_study_interpretation_cf`

Screen: 1 page(s) · 3 section(s) · 20 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Polysomnography Interpretation | Sleep Architecture | `total_sleep_time` | Total Sleep Time (TST, min) | `number` |  |  |  |
| Polysomnography Interpretation | Sleep Architecture | `sleep_efficiency` | Sleep Efficiency (%) | `number` |  |  |  |
| Polysomnography Interpretation | Sleep Architecture | `sleep_onset_latency` | Sleep Onset Latency (min) | `number` |  |  |  |
| Polysomnography Interpretation | Sleep Architecture | `rem_latency` | REM Latency (min) | `number` |  |  |  |
| Polysomnography Interpretation | Sleep Architecture | `n1_pct` | N1 % (Light Sleep) | `number` |  |  |  |
| Polysomnography Interpretation | Sleep Architecture | `n2_pct` | N2 % (Core Sleep) | `number` |  |  |  |
| Polysomnography Interpretation | Sleep Architecture | `n3_pct` | N3 % (Slow-Wave/Deep) | `number` |  |  |  |
| Polysomnography Interpretation | Sleep Architecture | `rem_pct` | REM % | `number` |  |  |  |
| Polysomnography Interpretation | Respiratory Events | `ahi_total` | Total AHI (events/hr) | `number` |  |  |  |
| Polysomnography Interpretation | Respiratory Events | `ahi_supine` | AHI Supine (events/hr) | `number` |  |  |  |
| Polysomnography Interpretation | Respiratory Events | `ahi_nonsupine` | AHI Non-supine (events/hr) | `number` |  |  |  |
| Polysomnography Interpretation | Respiratory Events | `ahi_rem` | AHI REM (events/hr) | `number` |  |  |  |
| Polysomnography Interpretation | Respiratory Events | `obstructive_events` | Obstructive Apneas | `number` |  |  |  |
| Polysomnography Interpretation | Respiratory Events | `central_events` | Central Apneas | `number` |  |  |  |
| Polysomnography Interpretation | Respiratory Events | `hypopneas` | Hypopneas | `number` |  |  |  |
| Polysomnography Interpretation | Respiratory Events | `nadir_o2` | Nadir SpO2 (%) | `number` |  |  |  |
| Polysomnography Interpretation | Respiratory Events | `time_below_90` | Time SpO2 <90% (min) | `number` |  |  |  |
| Polysomnography Interpretation | Diagnosis and Severity | `osa_severity` | OSA Severity (AHI-based) | `select` |  |  |  |
| Polysomnography Interpretation | Diagnosis and Severity | `additional_findings` | Additional Findings (PLMS, parasomnia, UARS) | `textarea` |  |  |  |
| Polysomnography Interpretation | Diagnosis and Severity | `treatment_recommendation` | Recommended Treatment | `select` |  |  |  |

## Colorectal Surgery

### Anorectal Conditions — `colorectal_anorectal_cf`

Screen: 1 page(s) · 3 section(s) · 6 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Anorectal Conditions Evaluation and Treatment | Primary Anorectal Diagnosis | `diagnosis` | Anorectal Condition | `select` |  |  |  |
| Anorectal Conditions Evaluation and Treatment | Anorectal Examination | `digital_rectal` | Digital Rectal Exam (sphincter tone, lesion, palpable mass, blood on glove, prostate in males) | `text` |  |  |  |
| Anorectal Conditions Evaluation and Treatment | Anorectal Examination | `anoscopy` | Anoscopy / Proctoscopy Findings (hemorrhoid location and grade, fissure visualization, polyp at anorectal junction) | `text` |  |  |  |
| Anorectal Conditions Evaluation and Treatment | Anorectal Examination | `wexner_score` | Wexner Fecal Incontinence Score (0-20; 0 = perfect continence; 20 = complete incontinence) | `number` |  |  |  |
| Anorectal Conditions Evaluation and Treatment | Treatment Plan | `initial_treatment` | Conservative / Office Treatment (dietary fiber, sitz baths, topical medications, rubber band ligation, injection sclerotherapy) | `textarea` |  |  |  |
| Anorectal Conditions Evaluation and Treatment | Treatment Plan | `surgical_plan` | Surgical Plan (procedure, approach, anesthesia type, post-op plan, expected recovery — bowel regimen, wound care, pain management) | `text` |  |  |  |

### Colon Cancer (ERAS / MSI Testing) — `surgery_colorectal_colon_cancer_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Colon Cancer — Staging, Adjuvant Chemo, MSI, and ERAS | Staging and Molecular Testing | `ajcc_colon` | AJCC 8th Colon Cancer Staging (Stage I: T1-2 N0 M0; Stage II: T3-4 N0 M0 (A=T3, B=T4a, C=T4b); Stage III: any T N1-2 M0; Stage IV: any M1; N1a: 1 LN; N1b: 2-3 LN; N2a: 4-6 LN; N2b: >=7 LN; preoperative workup: CT chest/abdomen/pelvis (staging + extent); CEA baseline (prognosis + follow-up); colonoscopy synchronous lesions; LAPAROSCOPIC preferred when possible (equivalent oncologic outcomes; COST/CLASSIC trials; faster recovery); MSI/MMR testing: universal tumor testing for ALL stage II-IV colon cancer; KRAS/NRAS (exons 2-4): for metastatic CRC (anti-EGFR therapy decision); BRAF V600E: prognostic + therapeutic; HER2 amplification: emerging target; RAS wild-type + BRAF V600E: different prognosis (worst) — BRAF-MEK combo (BEACON-CRC) | `text` |  |  |  |
| Colon Cancer — Staging, Adjuvant Chemo, MSI, and ERAS | Staging and Molecular Testing | `msi_testing` | MSI/MMR Testing and Treatment Implications | `select` |  |  |  |
| Colon Cancer — Staging, Adjuvant Chemo, MSI, and ERAS | ERAS Protocol and Adjuvant Chemotherapy | `eras_protocol` | ERAS (Enhanced Recovery After Surgery) Protocol (ERAS Society 2023 for colorectal surgery; PREOPERATIVE: carbohydrate loading 400 mL clear carbs 2-3h before surgery; preoperative oral antibiotics + mechanical bowel prep for elective colon (Nyehus/PREVENT trial); avoid prolonged fasting; no sedative premedication; prehabilitation for deconditioned patients; INTRAOPERATIVE: epidural or TAP block; minimize opioids (opioid-sparing: ketorolac, acetaminophen, dexamethasone); laparoscopic/robotic preferred; goal-directed fluid therapy (GDFT — stroke volume optimization); normal temperature; avoid bowel prep for right hemicolectomy (COREAN/COLONPREV); POSTOPERATIVE: multimodal analgesia (no IV opioids if possible); early oral feeding POD0-1; early ambulation; VTE prophylaxis (SQ heparin or LMWH + compression stockings); early catheter removal POD1; no routine NG tube; oral laxatives) | `text` |  |  |  |
| Colon Cancer — Staging, Adjuvant Chemo, MSI, and ERAS | ERAS Protocol and Adjuvant Chemotherapy | `adjuvant_chemo` | Adjuvant Chemotherapy Indications | `select` |  |  |  |

### Colorectal Pre-Op — `colorectal_surgery_preop_cf`

Screen: 1 page(s) · 3 section(s) · 6 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Colorectal Surgery Pre-Operative Evaluation | Surgical Indication | `indication` | Primary Indication | `select` |  |  |  |
| Colorectal Surgery Pre-Operative Evaluation | Surgical Indication | `staging` | CRC Staging (TNM 8th edition; T1-4, N0-2, M0-1; MRI rectum for T3-4 or N1-2; CT C/A/P for systemic staging) | `text` |  |  |  |
| Colorectal Surgery Pre-Operative Evaluation | Bowel Preparation and ERAS | `bowel_prep` | Bowel Preparation Protocol | `select` |  |  |  |
| Colorectal Surgery Pre-Operative Evaluation | Bowel Preparation and ERAS | `eras_elements` | ERAS Protocol Elements (preoperative: carbohydrate loading 2h before; intraoperative: TAP block, minimize fluids, normothermia; postoperative: early ambulation, early oral feeds, VTE prophylaxis, limit opioids) | `textarea` |  |  |  |
| Colorectal Surgery Pre-Operative Evaluation | Stoma Counseling (If Applicable) | `stoma_planned` | Stoma Type and Timing | `select` |  |  |  |
| Colorectal Surgery Pre-Operative Evaluation | Stoma Counseling (If Applicable) | `stoma_education` | WOC nurse (wound-ostomy-continence) consultation completed; stoma site marked preoperatively; appliance selection education | `checkbox` |  |  |  |

### Hernia Evaluation — `general_surgery_hernia_cf`

Screen: 1 page(s) · 2 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hernia Evaluation and Repair Consultation | Hernia Classification | `type` | Hernia Type | `select` |  |  |  |
| Hernia Evaluation and Repair Consultation | Hernia Classification | `reducible` | Reducibility | `select` |  |  |  |
| Hernia Evaluation and Repair Consultation | Repair Strategy | `approach` | Surgical Approach | `select` |  |  |  |
| Hernia Evaluation and Repair Consultation | Repair Strategy | `mesh_type` | Mesh Type (synthetic polypropylene vs. biologic; lightweight vs. heavyweight; positioning — onlay, inlay, sublay/retromuscular, IPOM) | `text` |  |  |  |
| Hernia Evaluation and Repair Consultation | Repair Strategy | `recurrence_risk` | Recurrence Risk Factors Addressed (obesity, smoking cessation, constipation avoidance, occupational restrictions, wound healing optimization) | `text` |  |  |  |

### IBD Management — `colorectal_ibd_followup_cf`

Screen: 1 page(s) · 3 section(s) · 7 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Inflammatory Bowel Disease Management | Disease Activity | `ibd_type` | IBD Type | `select` |  |  |  |
| Inflammatory Bowel Disease Management | Disease Activity | `uc_score` | UC Activity (Mayo Score or Simple Clinical Colitis Activity Index) | `select` |  |  |  |
| Inflammatory Bowel Disease Management | Disease Activity | `cdai` | CDAI (Crohn Disease Activity Index; remission <150; mild 150-220; moderate 220-450; severe >450) | `number` |  |  |  |
| Inflammatory Bowel Disease Management | Biologic and Advanced Therapy | `current_therapy` | Current IBD Therapy | `select` |  |  |  |
| Inflammatory Bowel Disease Management | Biologic and Advanced Therapy | `drug_levels` | Biologic Drug Levels and Antibodies (trough: infliximab >3-7 ug/mL; adalimumab >7.5 ug/mL; ADA antibodies if subtherapeutic) | `text` |  |  |  |
| Inflammatory Bowel Disease Management | Complications and Monitoring | `extraintestinal` | Extraintestinal Manifestations (joints: sacroiliitis/peripheral arthritis; skin: pyoderma gangrenosum/EN; eyes: episcleritis/uveitis; PSC; anemia; VTE risk — IBD is prothrombotic) | `textarea` |  |  |  |
| Inflammatory Bowel Disease Management | Complications and Monitoring | `colonoscopy_surveillance` | Dysplasia surveillance colonoscopy on schedule (UC/Crohn colitis >8-10 years duration: colonoscopy every 1-3 years; annual if high-risk — PSC, extensive colitis, prior dysplasia) | `checkbox` |  |  |  |

### Lynch Syndrome / Polyposis Surveillance — `colorectal_surgery_lynch_syndrome_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Lynch Syndrome and Polyposis — Genetics, Surveillance, and Surgery | Lynch Syndrome Diagnosis and Surveillance | `lynch_dx` | Lynch Syndrome Diagnosis (Amsterdam II criteria: 3+ relatives CRC/Lynch cancers in 2+ generations, 1 first-degree relative, >=1 before age 50, FAP excluded; Bethesda guidelines trigger IHC/MSI testing; universal tumor screening (UTS): IHC for MMR proteins (MLH1/MSH2/MSH6/PMS2) on ALL CRC specimens regardless of age (ACS 2022, ASCO); MSI-H (high microsatellite instability) triggers germline testing; BRAF V600E mutation + MLH1 loss = sporadic methylation (not Lynch — no germline testing needed); Lynch genes: MLH1 (CRC risk 52-82%), MSH2, MSH6, PMS2; MSH2 mutations: extracolonic cancers; EPCAM deletion (upstream MSH2)) | `text` |  |  |  |
| Lynch Syndrome and Polyposis — Genetics, Surveillance, and Surgery | Lynch Syndrome Diagnosis and Surveillance | `lynch_surveillance` | Lynch Syndrome Cancer Surveillance | `select` |  |  |  |
| Lynch Syndrome and Polyposis — Genetics, Surveillance, and Surgery | FAP and MUTYH-Associated Polyposis | `fap` | Familial Adenomatous Polyposis (FAP) (APC gene; >100 adenomatous polyps; 100% CRC risk by age 40 without surgery; attenuated FAP (AFAP): 10-99 polyps, later onset; Gardner syndrome: FAP + extracolonic (desmoid, osteomas, dental); Turcot: FAP + brain tumors; surveillance: sigmoidoscopy/colonoscopy starting age 10-12 for FAP; duodenoscopy (Spigelman staging I-IV) for duodenal polyps (lifetime risk 4-10% duodenal cancer); prophylactic colectomy: typically age 15-25 or when polyps too numerous to control; procedure: IPAA (ileal pouch-anal anastomosis) — preferred; IRA if rectal sparing; sulindac + celecoxib: reduce polyp burden but not CRC prevention; desmoid: sulindac + tamoxifen; imatinib for progressing desmoids) | `text` |  |  |  |
| Lynch Syndrome and Polyposis — Genetics, Surveillance, and Surgery | FAP and MUTYH-Associated Polyposis | `mutyh` | MUTYH-Associated Polyposis (MAP) | `select` |  |  |  |

### Ostomy Management — `colorectal_ostomy_management_cf`

Screen: 1 page(s) · 3 section(s) · 7 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Ostomy Assessment and Management | Stoma Assessment | `ostomy_type` | Ostomy Type | `select` |  |  |  |
| Ostomy Assessment and Management | Stoma Assessment | `stoma_appearance` | Stoma Appearance | `select` |  |  |  |
| Ostomy Assessment and Management | Stoma Assessment | `peristomal_skin` | Peristomal Skin Condition | `select` |  |  |  |
| Ostomy Assessment and Management | Ostomy Output | `daily_output` | Daily Output (mL; ileostomy normal: 500-1200 mL; high output >1500 mL = risk of dehydration) | `number` |  |  |  |
| Ostomy Assessment and Management | Ostomy Output | `high_output_management` | High Ostomy Output Management (loperamide 2-4 mg before meals, psyllium, oral rehydration solution, restrict hypotonic fluids; consider octreotide or codeine if refractory) | `textarea` |  |  |  |
| Ostomy Assessment and Management | Patient Education | `appliance_change` | Appliance change technique demonstrated (1-piece vs. 2-piece; empty bag when 1/3-1/2 full; change every 3-7 days or as needed) | `checkbox` |  |  |  |
| Ostomy Assessment and Management | Patient Education | `diet_counseling` | Dietary Counseling (avoid blockage foods: nuts, corn, popcorn, raw celery for first 6-8 weeks; gas-reducing foods; adequate hydration 2-3 L/day) | `textarea` |  |  |  |

### Rectal Cancer Surgery — `colorectal_surgery_rectal_cancer_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Rectal Cancer — Neoadjuvant and Surgical Planning | Staging and MRI Assessment | `tumor_characteristics` | MRI Tumor Characteristics | `select` |  |  |  |
| Rectal Cancer — Neoadjuvant and Surgical Planning | Staging and MRI Assessment | `msimmc` | MMR/MSI Status | `select` |  |  |  |
| Rectal Cancer — Neoadjuvant and Surgical Planning | Surgical Approach | `procedure` | Planned Surgical Procedure | `select` |  |  |  |
| Rectal Cancer — Neoadjuvant and Surgical Planning | Surgical Approach | `robotic_laparoscopic` | Minimally Invasive Approach (Robotic TME superior pelvic visualization; narrowing pelvis ergonomics; ROLARR trial: conversion rate lower robotic vs. laparoscopic; reduced blood loss; comparable oncologic outcomes; structured robotic TME training required; cost consideration; open TME for emergent or unresectable) | `text` |  |  |  |

## Gynecology

### Chronic Pelvic Pain — `gynecology_chronic_pelvic_pain_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Chronic Pelvic Pain and Endometriosis — Diagnosis, Medical and Surgical Management | Chronic Pelvic Pain Differential Diagnosis and Evaluation | `cpp_f1` | Chronic Pelvic Pain Evaluation: DEFINITION (PELVIC PAIN LASTING OVER 6 MONTHS; BELOW UMBILICUS; NOT EXCLUSIVELY RELATED TO MENSTRUATION INTERCOURSE BOWEL; ASSOCIATED FUNCTIONAL IMPAIRMENT; EPIDEMIOLOGY (15-20 pct REPRODUCTIVE AGE WOMEN; MAJOR CAUSE DISABILITY; UNDERDIAGNOSED UNDER-TREATED; DIFFERENTIAL DIAGNOSIS (GYNECOLOGIC: ENDOMETRIOSIS MOST COMMON; ADENOMYOSIS; OVARIAN CYSTS; FIBROIDS LEIOMYOMA; PELVIC INFLAMMATORY DISEASE; PELVIC VENOUS CONGESTION; REMNANT OVARY SYNDROME; NON-GYNECOLOGIC: IRRITABLE BOWEL SYNDROME IBS 50 pct OVERLAP; INTERSTITIAL CYSTITIS PAINFUL BLADDER SYNDROME IC PBS; MUSCULOSKELETAL: PELVIC FLOOR DYSFUNCTION MYOFASCIAL; NEUROLOGIC: PUDENDAL NEURALGIA; ILIOINGUINAL ILIOHYPOGASTRIC NERVE; PSYCHOLOGICAL: DEPRESSION ANXIETY SOMATIC SYMPTOMS; TRAUMA HISTORY ABUSE; ENDOMETRIOSIS (MOST COMMON CAUSE CHRONIC PELVIC PAIN; 10 pct REPRODUCTIVE AGE WOMEN; ENDOMETRIAL GLANDS STROMA OUTSIDE UTERUS; PERITONEUM OVARIES OVARIAN ENDOMETRIOMA CHOCOLATE CYSTS; DEEP INFILTRATING ENDOMETRIOSIS DIE BLADDER BOWEL URETERS; STAGING I-IV REVISED ASRM NOT CORRELATE PAIN; SYMPTOMS: DYSMENORRHEA DYSPAREUNIA DYSCHEZIA; INFERTILITY ASSOCIATED; DIAGNOSIS CLINICAL OFTEN; LAPAROSCOPY GOLD STANDARD; CA-125 ELEVATED SOME NOT DIAGNOSTIC; ULTRASOUND ENDOMETRIOMAS; MRI DEEP INFILTRATING; ADENOMYOSIS (ENDOMETRIAL GLANDS UTERINE MYOMETRIUM; HEAVY PAINFUL PERIODS; ENLARGED GLOBULAR UTERUS; MRI SENSITIVE DIAGNOSIS; HYSTERECTOMY DEFINITIVE; MEDICAL HORMONAL TEMPORIZE) | `text` |  |  |  |
| Chronic Pelvic Pain and Endometriosis — Diagnosis, Medical and Surgical Management | Chronic Pelvic Pain Differential Diagnosis and Evaluation | `cpp_f2` | Medical and Surgical Treatment of Endometriosis | `select` |  |  |  |

### Endometriosis (Medical Mgmt) — `gynecology_endometriosis_medical_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Endometriosis — Staging, Medical Treatment, and Fertility | ASRM Staging and Diagnosis | `asrm_staging` | ASRM Staging and Diagnosis | `select` |  |  |  |
| Endometriosis — Staging, Medical Treatment, and Fertility | ASRM Staging and Diagnosis | `symptom_assessment` | Symptom Assessment (3 D symptoms: Dysmenorrhea + Dyspareunia + Dyschezia; CPP (chronic pelvic pain); infertility; pain scoring: NRS 0-10; menstrual calendar; impact on QOL (EHP-30 questionnaire); symptom duration (average 7-10 years to diagnosis); DIFFERENTIAL: adenomyosis (US: globular uterus, junctional zone >12 mm), interstitial cystitis, IBS, pelvic inflammatory disease, myofascial pain; COMORBID: IBS-endometriosis overlap 30%; chronic fatigue; anxiety/depression; central sensitization component) | `text` |  |  |  |
| Endometriosis — Staging, Medical Treatment, and Fertility | Medical Management and Fertility | `medical_mgmt` | Medical Management Ladder (ESHRE 2022/ACOG 2022; STEP 1: NSAIDs + hormonal contraceptives (combined OCP or progestin-only); combined OCP: continuous (skip periods) reduces dysmenorrhea; STEP 2: progestins (norethindrone acetate 5-15 mg QD; medroxyprogesterone acetate 10-30 mg QD; etonogestrel implant; LNG-IUS — Mirena; desogestrel-only pill; bone density concern with long-term); STEP 3: GnRH AGONIST (leuprolide 3.75 mg monthly or 11.25 mg Q3M; nafarelin nasal; goserelin implant; MEDICAL MENOPAUSE: hot flushes, bone loss — add-back therapy essential: norethindrone 5 mg QD or E2 + progestin; LIMIT without add-back: 6 months; with add-back: up to 2 years; STEP 4: GnRH ANTAGONIST (elagolix (Orilissa): 150 mg QD or 200 mg BID; oral; dose-dependent bone density loss; LINZAGOLIX + RELUGOLIX in development; dienogest 2 mg QD: progestin; preferred in Europe; bone-sparing vs. GnRH agonist) | `text` |  |  |  |
| Endometriosis — Staging, Medical Treatment, and Fertility | Medical Management and Fertility | `fertility` | Fertility and Surgical Decision | `select` |  |  |  |

### Endometriosis Surgical/Medical — `gynecology_endometriosis_surgical_cf`

Screen: 1 page(s) · 3 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Endometriosis — Surgical Staging and Medical Suppression | ASRM Staging and Phenotype | `asrm_stage` | ASRM Stage (Revised Classification) | `select` |  |  |  |
| Endometriosis — Surgical Staging and Medical Suppression | ASRM Staging and Phenotype | `symptoms` | Symptom Profile (dysmenorrhea: NRS/VAS; dyspareunia: deep vs. superficial; dyschezia (painful defecation); dysuria; pelvic pain cyclic vs. acyclic; infertility; fatigue; bowel symptoms (constipation/diarrhea); BIS (Biberoglu and Behrman Index); EHP-30 quality of life; "symptom island" mapping; pain diary) | `text` |  |  |  |
| Endometriosis — Surgical Staging and Medical Suppression | Medical Suppression | `hormonal_therapy` | Hormonal Suppression Agent | `select` |  |  |  |
| Endometriosis — Surgical Staging and Medical Suppression | Surgical Planning | `surgical_intent` | Surgical Goal | `select` |  |  |  |

### Infertility — `gynecology_infertility_evaluation_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Infertility Evaluation | Workup and Treatment | `inf_f1` | Infertility: No Conception After 12 Months Regular Unprotected Intercourse; EVALUATE AT 6 MONTHS: Over 35; Known Uterine/Tubal/Ovarian Disease; Known MFI; FEMALE WORKUP: Day 3 FSH and E2 (Ovarian Reserve; FSH Over 10 Diminished); AMH (Diminished Under 1.0 ng/mL); Antral Follicle Count US; Progesterone Day 21 (Confirms Ovulation); HSG (Tubal Patency; Uterine Anatomy); Pelvic US; MALE WORKUP: Semen Analysis First Step (Volume; Count; Motility; Morphology Kruger; Azoospermia = Refer Urology); CAUSES: Ovulatory 25%; Tubal/Peritoneal 25%; MFI 20%; Unexplained 25%; Uterine 5% | `text` |  |  |  |
| Infertility Evaluation | Workup and Treatment | `inf_f2` | ART and Ovulation Induction | `select` |  |  |  |

### Menopause — `gynecology_menopause_hormone_therapy_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Menopause and Perimenopause — Hormone Therapy, Vasomotor Symptoms, and Long-Term Health | Menopause Definition, Symptoms, and Diagnosis | `meno_f1` | Menopause Evaluation: DEFINITION (CESSATION MENSES 12 CONSECUTIVE MONTHS; AVERAGE AGE 51 US 49-52 RANGE; PERIMENOPAUSE: 4-8 YEARS PRIOR MENOPAUSE; VARIABLE CYCLES; PREMATURE MENOPAUSE UNDER 40: PRIMARY OVARIAN INSUFFICIENCY; SURGICAL MENOPAUSE: BILATERAL OOPHORECTOMY ANY AGE; SYMPTOMS (VASOMOTOR: HOT FLUSHES NIGHT SWEATS; MOST COMMON 75-80 pct; DURATION 7-10 YEARS MEDIAN LONGER SOME; SEVERE IN 25 pct; GENITOURINARY SYNDROME GSM: VULVAR VAGINAL DRYNESS ATROPHY; DYSPAREUNIA PAIN; URINARY URGENCY FREQUENCY; PREVIOUSLY CALLED ATROPHIC VAGINITIS; SLEEP DISTURBANCE; MOOD IRRITABILITY DEPRESSION; COGNITIVE COMPLAINTS BRAIN FOG; SEXUAL DYSFUNCTION; MUSCULOSKELETAL JOINT PAIN STIFFNESS; ASSESSMENT (FSH LH ELEVATED POST-MENOPAUSAL OVER 40 IU/L; ESTRADIOL LOW; DRAW DAY 3 CYCLE PERIMENOPAUSE; AMH ANTI-MULLERIAN: NOT ROUTINE MENOPAUSE DIAGNOSIS; MRS MENOPAUSE RATING SCALE; MENOPAUSE-SPECIFIC QUALITY OF LIFE QUESTIONNAIRE; GREEN CLIMACTERIC SCALE; LONG-TERM HEALTH RISKS (CARDIOVASCULAR DISEASE: ACCELERATES POST-MENOPAUSE; ESTROGEN PROTECTIVE PRE-MENOPAUSE; OSTEOPOROSIS: RAPID BONE LOSS FIRST 5 YEARS; GENITOURINARY ATROPHY PROGRESSIVE; SEXUAL FUNCTION DECLINE; COGNITIVE RISK DEMENTIA MODEST ELEVATION POST-MENOPAUSE; TYPE 2 DIABETES INSULIN RESISTANCE; WEIGHT GAIN VISCERAL ADIPOSITY) | `text` |  |  |  |
| Menopause and Perimenopause — Hormone Therapy, Vasomotor Symptoms, and Long-Term Health | Menopause Definition, Symptoms, and Diagnosis | `meno_f2` | Hormone Therapy and Non-Hormonal Treatments | `select` |  |  |  |

### Menopause and HRT — `gynecology_menopause_hrt_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Menopause | Menopause and Hormone Therapy | `meno_f1` | Menopause: No Menses 12M; FSH Over 40 + E2 Under 30; PERIMENOPAUSE: Irregular Cycles; SYMPTOMS: Hot Flashes; Night Sweats; GSM Vaginal Dryness Dyspareunia; Sleep; Mood; BONE LOSS: 2%/Year; Estrogen Protective; TIMING HYPOTHESIS: Cardioprotective Under 60 or Within 10Y Menopause; After 10Y Higher CV Risk; CONTRAINDICATIONS: Breast Cancer; CAD; Stroke; DVT/PE; Unexplained Vaginal Bleeding; Liver Disease; POI Under 40: HRT Until Average Menopause Age 51 | `text` |  |  |  |
| Menopause | Menopause and Hormone Therapy | `meno_f2` | HRT and Non-Hormonal Options | `select` |  |  |  |

### PCOS — `gynecology_pcos_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Polycystic Ovary Syndrome PCOS — Rotterdam Criteria, Metabolic Management, and Fertility | PCOS Diagnostic Criteria, Phenotypes, and Pathophysiology | `pcos_f1` | PCOS Evaluation: EPIDEMIOLOGY (5-20 pct REPRODUCTIVE AGE WOMEN; MOST COMMON ENDOCRINE DISORDER WOMEN; MAJOR CAUSE ANOVULATORY INFERTILITY; DIAGNOSTIC ROTTERDAM CRITERIA 2003 (2 OF 3: OLIGO-ANOVULATION IRREGULAR PERIODS; CLINICAL Or BIOCHEMICAL HYPERANDROGENISM; POLYCYSTIC MORPHOLOGY PCOS ULTRASOUND; EXCLUDE SECONDARY CAUSES: THYROID CUSHING CAH 21-HYDROXYLASE; PHENOTYPES (PHENOTYPE A: ALL 3 FEATURES CLASSIC; PHENOTYPE B: HYPERANDROGENISM ANOVULATION NO PCO; PHENOTYPE C: HYPERANDROGENISM PLUS PCO NO ANOVULATION; PHENOTYPE D: ANOVULATION PLUS PCO NO HYPERANDROGENISM MILD; PHENOTYPE A B WORST METABOLIC; PATHOPHYSIOLOGY (INSULIN RESISTANCE 70-80 pct PCOS; COMPENSATORY HYPERINSULINEMIA; INSULIN STIMULATES OVARIAN ANDROGEN; AUGMENTS LH STIMULATION THECA CELLS; REDUCED SHBG LIVER INCREASES FREE ANDROGEN; HYPOTHALAMIC: INCREASED LH PULSE; HIGH LH:FSH RATIO; RELATIVE FSH DEFICIENCY; FOLLICULAR ARREST MATURATION FAILURE; CLINICAL FEATURES (MENSTRUAL IRREGULARITY: OLIGOMENORRHEA AMENORRHEA; HYPERANDROGENISM: HIRSUTISM ACNE ALOPECIA; FERTILITY CHALLENGES; METABOLIC: OVERWEIGHT OBESITY 50-80 pct; INSULIN RESISTANCE; GLUCOSE INTOLERANCE DIABETES 30 pct; CARDIOVASCULAR RISK; POLYCYSTIC OVARIES ULTRASOUND: OVER 20 FOLLICLES 2-9mm; Or OVARIAN VOLUME OVER 10 mL; ANTI-MULLERIAN HORMONE AMH: ELEVATED MARKER ANTRAL FOLLICLE COUNT) | `text` |  |  |  |
| Polycystic Ovary Syndrome PCOS — Rotterdam Criteria, Metabolic Management, and Fertility | PCOS Diagnostic Criteria, Phenotypes, and Pathophysiology | `pcos_f2` | Metabolic Management Androgen and Fertility Treatment | `select` |  |  |  |

### Uterine Fibroids — `gynecology_uterine_fibroids_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Uterine Fibroids — Assessment and Management | Symptom Assessment and Classification | `symptom_burden` | Primary Symptom | `select` |  |  |  |
| Uterine Fibroids — Assessment and Management | Symptom Assessment and Classification | `fibroid_size` | Fibroid Characteristics (document: number, location, size in cm, FIGO classification for submucosal; dominant fibroid vs. multiple; uterine size (cm or weeks equivalent); relationship to endometrial cavity and serosa; vascularity on US or MRI; signal characteristics on T2: low-signal hypercellular vs. heterogeneous with degeneration; degeneration types: hyaline (most common), cystic, myxoid, red (carneous — painful, pregnancy), calcified) | `text` |  |  |  |
| Uterine Fibroids — Assessment and Management | Medical and Procedural Treatment | `medical` | Medical Treatment | `select` |  |  |  |
| Uterine Fibroids — Assessment and Management | Medical and Procedural Treatment | `procedural` | Procedural and Surgical Options | `select` |  |  |  |

## Occupational Medicine

### DOT Physical — `dot_physical_cf`

Screen: 1 page(s) · 4 section(s) · 18 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| DOT Commercial Driver Physical Examination (49 CFR Part 391.41) | Vitals | `bp` | Blood Pressure (mmHg) | `text` |  |  |  |
| DOT Commercial Driver Physical Examination (49 CFR Part 391.41) | Vitals | `pulse` | Pulse (bpm) | `number` |  |  |  |
| DOT Commercial Driver Physical Examination (49 CFR Part 391.41) | Vitals | `weight_lbs` | Weight (lbs) | `number` |  |  |  |
| DOT Commercial Driver Physical Examination (49 CFR Part 391.41) | Vitals | `height_in` | Height (inches) | `number` |  |  |  |
| DOT Commercial Driver Physical Examination (49 CFR Part 391.41) | Vision and Hearing | `vision_right_corrected` | Vision OD (corrected) | `text` |  |  |  |
| DOT Commercial Driver Physical Examination (49 CFR Part 391.41) | Vision and Hearing | `vision_left_corrected` | Vision OS (corrected) | `text` |  |  |  |
| DOT Commercial Driver Physical Examination (49 CFR Part 391.41) | Vision and Hearing | `vision_binocular` | Vision OU (binocular — must be ≥20/40 corrected) | `text` |  |  |  |
| DOT Commercial Driver Physical Examination (49 CFR Part 391.41) | Vision and Hearing | `vision_meets_standard` | Vision meets DOT standard (≥20/40 in each eye corrected) | `checkbox` |  |  |  |
| DOT Commercial Driver Physical Examination (49 CFR Part 391.41) | Vision and Hearing | `hearing_whisper_right` | Hearing — forced whisper distance OD (must be ≥5 ft) | `text` |  |  |  |
| DOT Commercial Driver Physical Examination (49 CFR Part 391.41) | Vision and Hearing | `hearing_whisper_left` | Hearing — forced whisper distance OS | `text` |  |  |  |
| DOT Commercial Driver Physical Examination (49 CFR Part 391.41) | Vision and Hearing | `hearing_meets_standard` | Hearing meets DOT standard (≥5 ft forced whisper or audiometry pass) | `checkbox` |  |  |  |
| DOT Commercial Driver Physical Examination (49 CFR Part 391.41) | Regulatory Review (49 CFR 391.41) | `cardiovascular` | Cardiovascular (no current cardiac conditions precluding safe driving) | `select` |  |  |  |
| DOT Commercial Driver Physical Examination (49 CFR Part 391.41) | Regulatory Review (49 CFR 391.41) | `bp_category` | BP Certification Category | `select` |  |  |  |
| DOT Commercial Driver Physical Examination (49 CFR Part 391.41) | Regulatory Review (49 CFR 391.41) | `diabetes_insulin` | Insulin-treated ITDM — under FMCSA diabetes exemption program | `checkbox` |  |  |  |
| DOT Commercial Driver Physical Examination (49 CFR Part 391.41) | Regulatory Review (49 CFR 391.41) | `seizure_epilepsy` | Seizure / Epilepsy | `select` |  |  |  |
| DOT Commercial Driver Physical Examination (49 CFR Part 391.41) | Regulatory Review (49 CFR 391.41) | `obstructive_sleep_apnea` | Sleep Apnea (if known) | `select` |  |  |  |
| DOT Commercial Driver Physical Examination (49 CFR Part 391.41) | Medical Certificate | `certification_decision` | Certification Decision | `select` |  |  |  |
| DOT Commercial Driver Physical Examination (49 CFR Part 391.41) | Medical Certificate | `notes` | Examiner Notes / Conditions / Waivers | `textarea` |  |  |  |

### DOT Physical Examination — `occ_health_dot_physical_cf`

Screen: 1 page(s) · 4 section(s) · 23 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| DOT Physical Examination (FMCSA CMV Driver Medical Evaluation) | Driver and Examination Information | `dot_cdl_class` | CDL Class | `select` |  |  |  |
| DOT Physical Examination (FMCSA CMV Driver Medical Evaluation) | Driver and Examination Information | `dot_exam_type` | Examination Type | `select` |  |  |  |
| DOT Physical Examination (FMCSA CMV Driver Medical Evaluation) | Driver and Examination Information | `dot_medications` | Current Medications (list all — critical for DOT qualification: opioids, seizure meds, insulin, psychiatric meds) | `textarea` |  |  |  |
| DOT Physical Examination (FMCSA CMV Driver Medical Evaluation) | Driver and Examination Information | `dot_conditions` | Driver-Reported Disqualifying Condition History | `select` |  |  |  |
| DOT Physical Examination (FMCSA CMV Driver Medical Evaluation) | Vital Signs and Vision Testing | `dot_bp_sitting` | Blood Pressure (seated, mmHg) | `text` |  |  |  |
| DOT Physical Examination (FMCSA CMV Driver Medical Evaluation) | Vital Signs and Vision Testing | `dot_bp_category` | BP DOT Category and Action | `select` |  |  |  |
| DOT Physical Examination (FMCSA CMV Driver Medical Evaluation) | Vital Signs and Vision Testing | `dot_hr` | Heart Rate (bpm) | `text` |  |  |  |
| DOT Physical Examination (FMCSA CMV Driver Medical Evaluation) | Vital Signs and Vision Testing | `dot_weight` | Weight (lbs) | `text` |  |  |  |
| DOT Physical Examination (FMCSA CMV Driver Medical Evaluation) | Vital Signs and Vision Testing | `dot_bmi` | BMI | `text` |  |  |  |
| DOT Physical Examination (FMCSA CMV Driver Medical Evaluation) | Vital Signs and Vision Testing | `dot_vision_distant` | Distant Visual Acuity (both eyes, with correction if worn) | `select` |  |  |  |
| DOT Physical Examination (FMCSA CMV Driver Medical Evaluation) | Vital Signs and Vision Testing | `dot_vision_field` | Field of Vision | `select` |  |  |  |
| DOT Physical Examination (FMCSA CMV Driver Medical Evaluation) | Vital Signs and Vision Testing | `dot_color_vision` | Color Vision (traffic signal recognition) | `select` |  |  |  |
| DOT Physical Examination (FMCSA CMV Driver Medical Evaluation) | Vital Signs and Vision Testing | `dot_hearing` | Hearing Standard | `select` |  |  |  |
| DOT Physical Examination (FMCSA CMV Driver Medical Evaluation) | Systems Examination | `dot_cardiac_exam` | Cardiovascular Examination | `select` |  |  |  |
| DOT Physical Examination (FMCSA CMV Driver Medical Evaluation) | Systems Examination | `dot_pulmonary_exam` | Pulmonary Examination | `select` |  |  |  |
| DOT Physical Examination (FMCSA CMV Driver Medical Evaluation) | Systems Examination | `dot_neuro_exam` | Neurological Examination | `select` |  |  |  |
| DOT Physical Examination (FMCSA CMV Driver Medical Evaluation) | Systems Examination | `dot_musculoskeletal` | Musculoskeletal / Ability to Control Vehicle | `select` |  |  |  |
| DOT Physical Examination (FMCSA CMV Driver Medical Evaluation) | Systems Examination | `dot_diabetes_detail` | Diabetes Status (Insulin-Using Drivers) | `select` |  |  |  |
| DOT Physical Examination (FMCSA CMV Driver Medical Evaluation) | Systems Examination | `dot_medications_disqualifying` | Potentially Disqualifying Medications | `select` |  |  |  |
| DOT Physical Examination (FMCSA CMV Driver Medical Evaluation) | Medical Examiner Decision | `dot_qualification` | Medical Qualification Decision | `select` |  |  |  |
| DOT Physical Examination (FMCSA CMV Driver Medical Evaluation) | Medical Examiner Decision | `dot_conditions_monitored` | Conditions Monitored and Requirements for Future Certification (if not full 2-year cert) | `textarea` |  |  |  |
| DOT Physical Examination (FMCSA CMV Driver Medical Evaluation) | Medical Examiner Decision | `dot_restrictions` | Restrictions on Medical Certificate (e.g., must wear corrective lenses, must use hearing aid, SPE required) | `textarea` |  |  |  |
| DOT Physical Examination (FMCSA CMV Driver Medical Evaluation) | Medical Examiner Decision | `dot_notes` | Medical Examiner Notes and Rationale | `textarea` |  |  |  |

### Fitness for Duty — `fitness_for_duty_cf`

Screen: 1 page(s) · 3 section(s) · 8 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Fitness for Duty Evaluation | Evaluation Context | `referral_reason` | Reason for FFD Evaluation | `select` |  |  |  |
| Fitness for Duty Evaluation | Evaluation Context | `job_physical_demands` | Job Physical Demand Level (US DOL) | `select` |  |  |  |
| Fitness for Duty Evaluation | Medical Assessment | `functional_limitations` | Functional Limitations Identified | `textarea` |  |  |  |
| Fitness for Duty Evaluation | Medical Assessment | `safety_concerns` | Safety Concerns (if any) | `textarea` |  |  |  |
| Fitness for Duty Evaluation | Medical Assessment | `prognosis` | Prognosis for Return | `select` |  |  |  |
| Fitness for Duty Evaluation | Certification | `restrictions` | Restrictions / Accommodations Required | `textarea` |  |  |  |
| Fitness for Duty Evaluation | Certification | `recheck_date` | Follow-Up / Recheck Date (if applicable) | `date` |  |  |  |
| Fitness for Duty Evaluation | Certification | `notes` | Clinical Notes / Summary | `textarea` |  |  |  |

### Occupational Spirometry — `spirometry_occupational_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Occupational Spirometry | Occupational Exposure | `industry` | Industry / Job Title | `text` |  |  |  |
| Occupational Spirometry | Occupational Exposure | `exposure_type` | Primary Pulmonary Hazard Exposure | `select` |  |  |  |
| Occupational Spirometry | Occupational Exposure | `years_exposed` | Years of Exposure | `number` |  |  |  |
| Occupational Spirometry | Occupational Exposure | `ppe_used` | Respiratory PPE used (N95 / half-face / PAPR) | `checkbox` |  |  |  |
| Occupational Spirometry | Spirometry Results | `fvc` | FVC (L) | `number` |  |  |  |
| Occupational Spirometry | Spirometry Results | `fvc_pct_pred` | FVC % Predicted | `number` |  |  |  |
| Occupational Spirometry | Spirometry Results | `fev1` | FEV1 (L) | `number` |  |  |  |
| Occupational Spirometry | Spirometry Results | `fev1_pct_pred` | FEV1 % Predicted | `number` |  |  |  |
| Occupational Spirometry | Spirometry Results | `fev1_fvc` | FEV1/FVC Ratio | `number` |  |  |  |
| Occupational Spirometry | Spirometry Results | `pattern` | Spirometry Pattern | `select` |  |  |  |
| Occupational Spirometry | Interpretation and Fitness Determination | `meets_osha_medical_removal` | OSHA Medical Removal Criteria (if applicable) | `select` |  |  |  |
| Occupational Spirometry | Interpretation and Fitness Determination | `trend_change` | Significant longitudinal decline noted (>15% decrease from baseline) | `checkbox` |  |  |  |
| Occupational Spirometry | Interpretation and Fitness Determination | `notes` | Physician Interpretation / Recommendations | `textarea` |  |  |  |

### Work Injury Eval — `work_injury_evaluation_cf`

Screen: 1 page(s) · 4 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Work-Related Injury / Illness Evaluation | Injury / Exposure Details | `date_of_injury` | Date of Injury / Exposure | `date` |  |  |  |
| Work-Related Injury / Illness Evaluation | Injury / Exposure Details | `employer` | Employer Name | `text` |  |  |  |
| Work-Related Injury / Illness Evaluation | Injury / Exposure Details | `job_title` | Job Title / Department | `text` |  |  |  |
| Work-Related Injury / Illness Evaluation | Injury / Exposure Details | `mechanism` | Mechanism / Nature of Injury | `select` |  |  |  |
| Work-Related Injury / Illness Evaluation | Injury / Exposure Details | `body_part` | Body Part(s) Affected | `text` |  |  |  |
| Work-Related Injury / Illness Evaluation | Work Status and Restrictions | `work_status` | Work Status | `select` |  |  |  |
| Work-Related Injury / Illness Evaluation | Work Status and Restrictions | `restrictions` | Work Restrictions (lifting limit lbs, no overhead, etc.) | `textarea` |  |  |  |
| Work-Related Injury / Illness Evaluation | Work Status and Restrictions | `return_to_work_date` | Anticipated Return to Full Duty | `date` |  |  |  |
| Work-Related Injury / Illness Evaluation | Workers' Compensation | `wc_claim_opened` | Workers' compensation claim opened | `checkbox` |  |  |  |
| Work-Related Injury / Illness Evaluation | Workers' Compensation | `claim_number` | Claim Number (if known) | `text` |  |  |  |
| Work-Related Injury / Illness Evaluation | Workers' Compensation | `authorized_treatment` | Treatment authorized by insurer | `checkbox` |  |  |  |
| Work-Related Injury / Illness Evaluation | Workers' Compensation | `mme_disability` | Maximum Medical Improvement (MMI) Status | `select` |  |  |  |
| Work-Related Injury / Illness Evaluation | Plan | `treatment_plan` | Treatment Plan / Referrals | `textarea` |  |  |  |

### Work Injury Evaluation — `occupational_medicine_work_injury_cf`

Screen: 1 page(s) · 3 section(s) · 22 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Occupational Medicine — Work Injury Evaluation | Injury Information | `wi_visit_type` | Visit Type | `select` |  |  |  |
| Occupational Medicine — Work Injury Evaluation | Injury Information | `wi_date_of_injury` | Date of Injury (or Date of Occupational Illness Onset) | `date` |  |  |  |
| Occupational Medicine — Work Injury Evaluation | Injury Information | `wi_employer` | Employer Name | `text` |  |  |  |
| Occupational Medicine — Work Injury Evaluation | Injury Information | `wi_job_title` | Job Title and Physical Demands of Position | `text` |  |  |  |
| Occupational Medicine — Work Injury Evaluation | Injury Information | `wi_mechanism` | Mechanism of Injury | `select` |  |  |  |
| Occupational Medicine — Work Injury Evaluation | Injury Information | `wi_body_part` | Primary Body Part Injured | `select` |  |  |  |
| Occupational Medicine — Work Injury Evaluation | Injury Information | `wi_diagnosis` | Diagnosis (ICD-10 code and description) | `text` |  |  |  |
| Occupational Medicine — Work Injury Evaluation | Injury Information | `wi_causal_relationship` | Causal Relationship to Work (medicolegal) | `select` |  |  |  |
| Occupational Medicine — Work Injury Evaluation | Clinical Findings and Functional Status | `wi_pain_score` | Pain Score (NRS 0-10) — current and with activity | `text` |  |  |  |
| Occupational Medicine — Work Injury Evaluation | Clinical Findings and Functional Status | `wi_rom` | Range of Motion Findings (degrees, comparison to contralateral side) | `text` |  |  |  |
| Occupational Medicine — Work Injury Evaluation | Clinical Findings and Functional Status | `wi_strength` | Strength Testing | `select` |  |  |  |
| Occupational Medicine — Work Injury Evaluation | Clinical Findings and Functional Status | `wi_neurological` | Neurological Findings | `select` |  |  |  |
| Occupational Medicine — Work Injury Evaluation | Clinical Findings and Functional Status | `wi_imaging` | Imaging Obtained | `select` |  |  |  |
| Occupational Medicine — Work Injury Evaluation | Work Status and MMI Assessment | `wi_mmi_status` | Maximum Medical Improvement (MMI) Status | `select` |  |  |  |
| Occupational Medicine — Work Injury Evaluation | Work Status and MMI Assessment | `wi_work_status` | Current Work Status | `select` |  |  |  |
| Occupational Medicine — Work Injury Evaluation | Work Status and MMI Assessment | `wi_work_restrictions` | Specific Work Restrictions (e.g., no lifting above 10 lbs, no repetitive gripping, sit/stand at will, no climbing ladders, maximum hours per day) | `textarea` |  |  |  |
| Occupational Medicine — Work Injury Evaluation | Work Status and MMI Assessment | `wi_fce` | Functional Capacity Evaluation (FCE) | `select` |  |  |  |
| Occupational Medicine — Work Injury Evaluation | Work Status and MMI Assessment | `wi_impairment_rating` | Permanent Partial Disability (PPD) Impairment Rating | `select` |  |  |  |
| Occupational Medicine — Work Injury Evaluation | Work Status and MMI Assessment | `wi_impairment_percent` | Whole Person Impairment (WPI) Percentage (if at MMI) | `text` |  |  |  |
| Occupational Medicine — Work Injury Evaluation | Work Status and MMI Assessment | `wi_treatment_plan` | Current Treatment Plan (PT, medications, injections, surgical consultation, pain management) | `textarea` |  |  |  |
| Occupational Medicine — Work Injury Evaluation | Work Status and MMI Assessment | `wi_osha_recordable` | OSHA Recordability | `select` |  |  |  |
| Occupational Medicine — Work Injury Evaluation | Work Status and MMI Assessment | `wi_notes` | Work Injury Evaluation Notes and Next Steps | `textarea` |  |  |  |

### Work-Related Injury (Occ Med) — `occupational_medicine_work_related_injury_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Work-Related Injury — OSHA, Functional Status, and RTW | OSHA Recordability and WC Documentation | `osha_recordable` | OSHA Recordability Criteria | `select` |  |  |  |
| Work-Related Injury — OSHA, Functional Status, and RTW | OSHA Recordability and WC Documentation | `causal_relationship` | Causal Relationship Documentation (work-relatedness: contributed more than minimally; AOE (arising out of employment) + COE (course of employment); acute traumatic: mechanism of injury clearly work-related; cumulative trauma: repetitive motion, ergonomic exposure — timeline, job analysis; aggravation vs. exacerbation: permanent aggravation (wage loss may be compensable) vs. temporary flare; pre-existing condition: apportionment in many states; diagnostic causation opinion: use more-probable-than-not standard (>50%); independent medical examination (IME): neutral evaluation; apportionment of pre-existing vs. work contribution) | `text` |  |  |  |
| Work-Related Injury — OSHA, Functional Status, and RTW | Functional Capacity and Return to Work | `work_status` | Work Status and Restrictions | `select` |  |  |  |

### Workplace Injury / WC — `occupational_medicine_workplace_injury_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Workplace Injury — Workers Compensation Evaluation and Return-to-Work | Injury Assessment | `injury_mechanism` | Injury Mechanism | `select` |  |  |  |
| Workplace Injury — Workers Compensation Evaluation and Return-to-Work | Injury Assessment | `apportionment` | Apportionment and Causation (work-related causation analysis: more likely than not >50% causation; apportionment between work injury and pre-existing condition (degenerative joint disease); IME (independent medical exam) if disputed; AMA Guides 6th Edition impairment rating; whole person impairment (WPI) %; MMI (maximum medical improvement) date; permanent restrictions vs. temporary; state-specific WC regulations) | `text` |  |  |  |
| Workplace Injury — Workers Compensation Evaluation and Return-to-Work | Return-to-Work Planning | `rtw_status` | Current Work Status | `select` |  |  |  |
| Workplace Injury — Workers Compensation Evaluation and Return-to-Work | Return-to-Work Planning | `fcl` | Functional Capacity Evaluation (FCE — comprehensive functional testing; Isernhagen Work Systems or Ergoscience; floor-to-waist lift, carry, push/pull, sit/stand tolerance; validity criteria (Waddell non-organic signs, Wadell 5: superficial tenderness, inappropriate weakness, simulated rotation/compression, distraction test, regional disturbances); lifting capacity; positional tolerances; used for RTW restrictions and impairment rating) | `text` |  |  |  |

## Orthopedic Surgery

### Fracture Management — `ortho_fracture_management_cf`

Screen: 1 page(s) · 3 section(s) · 11 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Fracture Evaluation and Management | Fracture Classification | `fracture_location` | Fracture Location (bone and specific site) | `text` |  |  |  |
| Fracture Evaluation and Management | Fracture Classification | `fracture_pattern` | Fracture Pattern | `select` |  |  |  |
| Fracture Evaluation and Management | Fracture Classification | `displacement` | Displacement | `select` |  |  |  |
| Fracture Evaluation and Management | Fracture Classification | `open_closed` | Open vs Closed | `select` |  |  |  |
| Fracture Evaluation and Management | Fracture Classification | `neurovascular_status` | Neurovascular Status (distal pulses, sensation, capillary refill, motor function — document BEFORE and AFTER manipulation) | `text` |  |  |  |
| Fracture Evaluation and Management | Imaging | `xray_views` | X-ray Views Obtained (minimum 2 orthogonal views; include joint above and below) | `text` |  |  |  |
| Fracture Evaluation and Management | Imaging | `ct_indicated` | CT scan indicated (intra-articular extension, comminution, pre-surgical planning, occult fracture) | `checkbox` |  |  |  |
| Fracture Evaluation and Management | Imaging | `compartment_concern` | Compartment syndrome concern (increasing pain, pain with passive stretch, tense compartment — measure pressures if >30 mmHg or delta P <30: emergent fasciotomy) | `checkbox` |  |  |  |
| Fracture Evaluation and Management | Treatment Plan | `management` | Primary Treatment | `select` |  |  |  |
| Fracture Evaluation and Management | Treatment Plan | `weight_bearing` | Weight-Bearing Status | `select` |  |  |  |
| Fracture Evaluation and Management | Treatment Plan | `follow_up` | Follow-Up (1-2 weeks for XR check; 6 weeks for callus; 3 months for union) | `text` |  |  |  |

### Knee Evaluation — `ortho_knee_evaluation_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Knee Evaluation | History | `mechanism` | Injury Mechanism | `select` |  |  |  |
| Knee Evaluation | History | `pop_heard` | Pop heard at time of injury (ACL — 60-70% have pop; effusion within 24h) | `checkbox` |  |  |  |
| Knee Evaluation | History | `effusion` | Acute joint effusion / hemarthrosis (ACL tear / fracture / peripheral meniscus tear — red blood vessels) | `checkbox` |  |  |  |
| Knee Evaluation | History | `mechanical_symptoms` | Mechanical symptoms (locking — displaced bucket-handle meniscus; catching; giving-way — ACL or patellar instability) | `checkbox` |  |  |  |
| Knee Evaluation | Physical Examination | `lachman` | Lachman Test (ACL) | `select` |  |  |  |
| Knee Evaluation | Physical Examination | `anterior_drawer` | Anterior drawer positive (ACL — less sensitive than Lachman) | `checkbox` |  |  |  |
| Knee Evaluation | Physical Examination | `mcmurray` | McMurray Test (Meniscus) | `select` |  |  |  |
| Knee Evaluation | Physical Examination | `joint_line_tenderness` | Joint Line Tenderness (medial / lateral / patella — document specific site) | `text` |  |  |  |
| Knee Evaluation | Physical Examination | `valgus_varus` | Valgus / Varus Stress Test (MCL / LCL — grade I-III; full extension and 30° flexion) | `text` |  |  |  |
| Knee Evaluation | MRI and Treatment | `mri_acl` | ACL on MRI | `select` |  |  |  |
| Knee Evaluation | MRI and Treatment | `meniscus_finding` | Meniscus on MRI | `select` |  |  |  |
| Knee Evaluation | MRI and Treatment | `acl_treatment` | ACL Treatment | `select` |  |  |  |
| Knee Evaluation | MRI and Treatment | `meniscus_treatment` | Meniscus Treatment | `select` |  |  |  |

### Rotator Cuff (Surgical vs. Conservative) — `orthopedic_shoulder_rotator_cuff_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Rotator Cuff — Classification, Treatment, and Reverse TSA | Tear Classification and Imaging | `tear_grade` | Rotator Cuff Tear Classification | `select` |  |  |  |
| Rotator Cuff — Classification, Treatment, and Reverse TSA | Tear Classification and Imaging | `conservative` | Conservative Treatment Protocol (PT: 8-12 weeks; scapular stabilization (lower trap, serratus); posterior capsule stretch (sleeper stretch); periscapular strengthening; avoid overhead loading; NSAIDs 2-4 weeks; subacromial corticosteroid injection (triamcinolone 40 mg + bupivacaine): provide 6-8 weeks pain relief; maximum 3 injections per year; PRP (platelet-rich plasma): growing evidence for partial tears (Rha 2013 RCT); platelet-rich plasma injection under US guidance; physical therapy for massive tears: deltoid-biased program when repair not possible; acromion decompression (bursectomy alone): no benefit for RCT primary repair outcomes) | `text` |  |  |  |
| Rotator Cuff — Classification, Treatment, and Reverse TSA | Surgical Repair and Reverse TSA | `surgical_repair` | Surgical Repair Options | `select` |  |  |  |

### Shoulder Eval — `ortho_shoulder_evaluation_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Shoulder Evaluation | Complaint and Mechanism | `onset` | Onset | `select` |  |  |  |
| Shoulder Evaluation | Complaint and Mechanism | `primary_complaint` | Primary Complaint | `select` |  |  |  |
| Shoulder Evaluation | Complaint and Mechanism | `sport_occupation` | Sport / Occupation (overhead athlete, manual labor, computer work) | `text` |  |  |  |
| Shoulder Evaluation | Physical Examination | `rom` | Range of Motion (forward flexion, abduction, ER at side and 90°, IR behind back) | `text` |  |  |  |
| Shoulder Evaluation | Physical Examination | `neer_sign` | Neer sign positive (impingement — pain with passive FF past 90°) | `checkbox` |  |  |  |
| Shoulder Evaluation | Physical Examination | `hawkins_kennedy` | Hawkins-Kennedy positive (impingement — IR at 90° abduction) | `checkbox` |  |  |  |
| Shoulder Evaluation | Physical Examination | `empty_can` | Empty can / Jobe test positive (supraspinatus weakness) | `checkbox` |  |  |  |
| Shoulder Evaluation | Physical Examination | `er_weakness` | External rotation weakness (infraspinatus — ER lag sign; posterior cuff tear) | `checkbox` |  |  |  |
| Shoulder Evaluation | Physical Examination | `apprehension` | Apprehension test positive (anterior instability — posteriorly-directed force with ER at 90°) | `checkbox` |  |  |  |
| Shoulder Evaluation | Physical Examination | `sulcus_sign` | Sulcus sign (inferior translation >2 cm — inferior laxity / MDI) | `checkbox` |  |  |  |
| Shoulder Evaluation | Imaging and Treatment | `mri_findings` | MRI Findings (tear size mm, retraction grade, atrophy — Goutallier, tendinosis, labral tear — Bankart) | `textarea` |  |  |  |
| Shoulder Evaluation | Imaging and Treatment | `treatment` | Treatment Plan | `select` |  |  |  |
| Shoulder Evaluation | Imaging and Treatment | `cortisone_injection` | Subacromial corticosteroid injection (impingement — short-term relief; max 3/year; avoid if repair planned) | `checkbox` |  |  |  |

### Spine Evaluation — `ortho_spine_evaluation_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Spine Evaluation | Presenting Complaint | `region` | Spinal Region | `select` |  |  |  |
| Spine Evaluation | Presenting Complaint | `primary_symptom` | Primary Symptom | `select` |  |  |  |
| Spine Evaluation | Presenting Complaint | `dermatomal_level` | Dermatomal / Myotomal Level (L4=medial leg, L5=dorsal foot, S1=lateral foot; C6=thumb, C7=middle finger) | `text` |  |  |  |
| Spine Evaluation | Presenting Complaint | `red_flags` | Red Flags (cauda equina: bladder/bowel incontinence, saddle anesthesia — URGENT; cancer, fever, night sweats, unexplained weight loss; trauma) | `textarea` |  |  |  |
| Spine Evaluation | Neurological Examination | `straight_leg_raise` | Straight Leg Raise (SLR) | `select` |  |  |  |
| Spine Evaluation | Neurological Examination | `motor` | Motor Strength (0-5 — hip flexion L2-3, knee ext L4, ankle dorsiflexion L4-5, great toe ext L5, plantarflexion S1) | `text` |  |  |  |
| Spine Evaluation | Neurological Examination | `reflexes` | Deep Tendon Reflexes (knee jerk L4; ankle jerk S1; Babinski — sign of myelopathy) | `text` |  |  |  |
| Spine Evaluation | Neurological Examination | `sensation` | Sensory Examination (dermatomal distribution) | `text` |  |  |  |
| Spine Evaluation | Imaging and Treatment | `mri_findings` | MRI Findings (disc herniation level, foraminal vs central, cord signal change, stenosis grade) | `textarea` |  |  |  |
| Spine Evaluation | Imaging and Treatment | `conservative` | Conservative Treatment (physical therapy, NSAIDs, epidural steroid injection, activity modification — 6-12 weeks trial) | `textarea` |  |  |  |
| Spine Evaluation | Imaging and Treatment | `surgical_indication` | Surgical Indication | `select` |  |  |  |
| Spine Evaluation | Imaging and Treatment | `procedure_planned` | Procedure Planned | `select` |  |  |  |

### THA Approach and Complications — `orthopedic_surgery_hip_replacement_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Total Hip Arthroplasty — Approach and Complication Prevention | Indication and Approach Selection | `hip_indication` | Indication for THA | `select` |  |  |  |
| Total Hip Arthroplasty — Approach and Complication Prevention | Indication and Approach Selection | `approach` | Surgical Approach | `select` |  |  |  |
| Total Hip Arthroplasty — Approach and Complication Prevention | VTE Prophylaxis and Dislocation Prevention | `vte_prophylaxis` | VTE Prophylaxis Protocol | `select` |  |  |  |
| Total Hip Arthroplasty — Approach and Complication Prevention | VTE Prophylaxis and Dislocation Prevention | `dislocation_prevention` | Dislocation Prevention (posterior approach precautions: avoid hip flexion >90 degrees, internal rotation, adduction across midline; activity restrictions 6 weeks; high-offset or large femoral head (36 mm or 40 mm) reduces dislocation; dual-mobility cup for high-risk (prior THA, abductor deficiency, neurological disorders, obese, flexion contracture); surgical: capsular repair; acetabular component orientation: anteversion 15-20 degrees, inclination 40-45 degrees) | `text` |  |  |  |

### TJA Pre-Op Eval — `ortho_total_joint_preop_cf`

Screen: 1 page(s) · 4 section(s) · 16 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Total Joint Arthroplasty Pre-Op | Surgical Indication | `joint` | Joint | `select` |  |  |  |
| Total Joint Arthroplasty Pre-Op | Surgical Indication | `diagnosis` | Primary Diagnosis | `select` |  |  |  |
| Total Joint Arthroplasty Pre-Op | Surgical Indication | `kellgren_lawrence` | Radiographic Grade (Kellgren-Lawrence) | `select` |  |  |  |
| Total Joint Arthroplasty Pre-Op | Surgical Indication | `conservative_failed` | Conservative Treatment Failed (PT, weight loss, NSAIDs, corticosteroid injections, viscosupplementation) | `textarea` |  |  |  |
| Total Joint Arthroplasty Pre-Op | Functional Status | `koos_womac` | KOOS / WOMAC / Harris Hip Score (baseline PRO — document for outcomes tracking) | `text` |  |  |  |
| Total Joint Arthroplasty Pre-Op | Functional Status | `walking_distance` | Walking Distance | `select` |  |  |  |
| Total Joint Arthroplasty Pre-Op | Functional Status | `stair_climbing` | Stair climbing limited by pain | `checkbox` |  |  |  |
| Total Joint Arthroplasty Pre-Op | Functional Status | `night_pain` | Night pain / rest pain (advanced disease) | `checkbox` |  |  |  |
| Total Joint Arthroplasty Pre-Op | Peri-Operative Risk Assessment | `bmi` | BMI (kg/m2 — most centers require <40-45 for elective TJA; higher VTE/SSI/loosening risk) | `number` |  |  |  |
| Total Joint Arthroplasty Pre-Op | Peri-Operative Risk Assessment | `hba1c` | HbA1c (% — surgery typically deferred if >8%; <7.5% preferred; wound healing) | `number` |  |  |  |
| Total Joint Arthroplasty Pre-Op | Peri-Operative Risk Assessment | `albumin` | Albumin (g/dL — <3.5 malnutrition; increased periprosthetic infection risk) | `number` |  |  |  |
| Total Joint Arthroplasty Pre-Op | Peri-Operative Risk Assessment | `anticoagulation_plan` | Anticoagulation Plan (warfarin bridge; DOAC hold; VTE prophylaxis post-op: LMWH/aspirin per AAHKS) | `textarea` |  |  |  |
| Total Joint Arthroplasty Pre-Op | Peri-Operative Risk Assessment | `preop_optimization` | Pre-Op Optimization Required (weight loss, HbA1c control, smoking cessation, dental clearance, iron deficiency) | `textarea` |  |  |  |
| Total Joint Arthroplasty Pre-Op | Implant and Anesthesia Plan | `anesthesia_type` | Planned Anesthesia | `select` |  |  |  |
| Total Joint Arthroplasty Pre-Op | Implant and Anesthesia Plan | `multimodal_pain` | Multimodal pain protocol (pre-op: celecoxib + gabapentin; intra-op: liposomal bupivacaine LIA; post-op: scheduled acetaminophen + NSAIDs; minimize opioids) | `checkbox` |  |  |  |
| Total Joint Arthroplasty Pre-Op | Implant and Anesthesia Plan | `blood_management` | Blood management: TXA (tranexamic acid) — IV or topical; IRON deficiency corrected pre-op; cell saver per surgeon protocol | `checkbox` |  |  |  |

### TKA Perioperative — `orthopedic_surgery_knee_replacement_cf`

Screen: 1 page(s) · 3 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Total Knee Arthroplasty — Perioperative Protocol | Indication and Patient Optimization | `koos` | KOOS/WOMAC Score (Knee Injury and Osteoarthritis Outcome Score; 5 subscales: pain, symptoms, ADL, sport/recreation, QoL; KOOS-12 abbreviated; WOMAC: pain, stiffness, function; document pre-operative baseline for PROMs; minimum clinically important difference (MCID) 8-10 points; benchmark at 6 weeks, 3 months, 12 months) | `text` |  |  |  |
| Total Knee Arthroplasty — Perioperative Protocol | Indication and Patient Optimization | `optimization` | Pre-surgical Optimization Status | `select` |  |  |  |
| Total Knee Arthroplasty — Perioperative Protocol | Implant and Surgical Approach | `implant_type` | Implant Constraint Level | `select` |  |  |  |
| Total Knee Arthroplasty — Perioperative Protocol | Implant and Surgical Approach | `approach` | Surgical Approach | `select` |  |  |  |
| Total Knee Arthroplasty — Perioperative Protocol | ERAS Protocol | `eras_elements` | ERAS Elements (multimodal analgesia: regional (adductor canal block + IPACK block for posterior pain) + NSAID (ketorolac 30 mg IV) + acetaminophen + gabapentin; avoid opioids as first-line; tranexamic acid (TXA): IV 1g + topical 1.5g reduces transfusion to <1%; early ambulation: day of surgery or POD1; physical therapy starts same-day; ice and elevation; CPM (continuous passive motion) not routinely recommended (no benefit RCT); discharge day 1-2 with home PT; knee flex goal 90° by 2 weeks) | `textarea` |  |  |  |

## Urgent Care

### Abdominal Pain — `urgent_care_abdominal_pain_cf`

Screen: 1 page(s) · 5 section(s) · 27 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Abdominal Pain Evaluation | Pain Characterization | `abd_onset` | Onset | `select` |  |  |  |
| Abdominal Pain Evaluation | Pain Characterization | `abd_duration` | Duration of Current Episode | `text` |  |  |  |
| Abdominal Pain Evaluation | Pain Characterization | `abd_location` | Pain Location | `select` |  |  |  |
| Abdominal Pain Evaluation | Pain Characterization | `abd_quality` | Pain Quality | `select` |  |  |  |
| Abdominal Pain Evaluation | Pain Characterization | `abd_severity` | Pain Severity (0-10) | `select` |  |  |  |
| Abdominal Pain Evaluation | Pain Characterization | `abd_radiation` | Radiation Pattern | `select` |  |  |  |
| Abdominal Pain Evaluation | Pain Characterization | `abd_associated` | Associated Symptoms | `select` |  |  |  |
| Abdominal Pain Evaluation | Vital Signs and Physical Exam | `abd_temp` | Temperature (degrees F) | `text` |  |  |  |
| Abdominal Pain Evaluation | Vital Signs and Physical Exam | `abd_hr` | Heart Rate (bpm) | `text` |  |  |  |
| Abdominal Pain Evaluation | Vital Signs and Physical Exam | `abd_bp` | Blood Pressure (mmHg) | `text` |  |  |  |
| Abdominal Pain Evaluation | Vital Signs and Physical Exam | `abd_appearance` | General Appearance | `select` |  |  |  |
| Abdominal Pain Evaluation | Vital Signs and Physical Exam | `abd_tenderness` | Abdominal Tenderness | `select` |  |  |  |
| Abdominal Pain Evaluation | Vital Signs and Physical Exam | `abd_peritoneal` | Peritoneal Signs | `select` |  |  |  |
| Abdominal Pain Evaluation | Vital Signs and Physical Exam | `abd_bowel_sounds` | Bowel Sounds | `select` |  |  |  |
| Abdominal Pain Evaluation | Vital Signs and Physical Exam | `abd_murphy_sign` | Murphy Sign (RUQ) | `select` |  |  |  |
| Abdominal Pain Evaluation | Vital Signs and Physical Exam | `abd_psoas_obturator` | Psoas and Obturator Signs | `select` |  |  |  |
| Abdominal Pain Evaluation | Red Flags and Risk Stratification | `abd_red_flags_check` | Surgical or Vascular Red Flags | `select` |  |  |  |
| Abdominal Pain Evaluation | Red Flags and Risk Stratification | `abd_ectopic_screen` | Pregnancy Test (females of reproductive age) | `select` |  |  |  |
| Abdominal Pain Evaluation | Diagnostic Workup | `abd_labs_ordered` | Labs Ordered | `select` |  |  |  |
| Abdominal Pain Evaluation | Diagnostic Workup | `abd_imaging_ordered` | Imaging Ordered | `select` |  |  |  |
| Abdominal Pain Evaluation | Diagnostic Workup | `abd_working_diagnosis` | Working Diagnosis / Differential | `text` |  |  |  |
| Abdominal Pain Evaluation | Treatment and Disposition | `abd_antiemetic` | Antiemetic Given | `select` |  |  |  |
| Abdominal Pain Evaluation | Treatment and Disposition | `abd_analgesia` | Analgesia Given | `select` |  |  |  |
| Abdominal Pain Evaluation | Treatment and Disposition | `abd_disposition` | Disposition | `select` |  |  |  |
| Abdominal Pain Evaluation | Treatment and Disposition | `abd_discharge_instructions` | Discharge Instructions | `select` |  |  |  |
| Abdominal Pain Evaluation | Treatment and Disposition | `abd_return_precautions` | Return Precautions (worsening pain, vomiting blood, black stool, fever above 101.5F, inability to keep fluids down) | `textarea` |  |  |  |
| Abdominal Pain Evaluation | Treatment and Disposition | `abd_notes` | Clinical Notes | `textarea` |  |  |  |
