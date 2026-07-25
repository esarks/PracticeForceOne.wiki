# CF Tracking — Field-Level Detail (part 36 of 41)

Companion to [PracticeForceOneCFTracking](PracticeForceOneCFTracking). Domains in this part: **Preventive Medicine**, **Urology Oncology**, **Women's Health**, **Clinical Nutrition**, **Documents**, **Family Medicine**, **Gynecologic Oncology**, **Interventional Cardiology**, **Maternal-Fetal Medicine**, **Pain Management**, **Pain Medicine**.

Every field of every published CF definition in these domains, exactly as the runtime renders it (read live from `/api/form-configurations`). `bind` is the write target when the definition overrides the field id.

## Preventive Medicine

### Pre-Travel Consultation — `travel_medicine_pretravel_cf`

Screen: 1 page(s) · 4 section(s) · 26 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pre-Travel Health Consultation | Travel Itinerary and Traveler Profile | `travel_destination` | Destination Countries / Regions | `text` |  |  |  |
| Pre-Travel Health Consultation | Travel Itinerary and Traveler Profile | `travel_departure_date` | Departure Date | `date` |  |  |  |
| Pre-Travel Health Consultation | Travel Itinerary and Traveler Profile | `travel_duration_days` | Duration (days) | `number` |  |  |  |
| Pre-Travel Health Consultation | Travel Itinerary and Traveler Profile | `travel_purpose` | Purpose of Travel | `select` |  |  |  |
| Pre-Travel Health Consultation | Travel Itinerary and Traveler Profile | `travel_accommodation` | Accommodation Type | `select` |  |  |  |
| Pre-Travel Health Consultation | Travel Itinerary and Traveler Profile | `travel_weeks_before` | Time Before Departure | `select` |  |  |  |
| Pre-Travel Health Consultation | Destination-Specific Risk Assessment | `travel_malaria_risk` | Malaria Risk at Destination | `select` |  |  |  |
| Pre-Travel Health Consultation | Destination-Specific Risk Assessment | `travel_yellow_fever_risk` | Yellow Fever Risk / Entry Requirement | `select` |  |  |  |
| Pre-Travel Health Consultation | Destination-Specific Risk Assessment | `travel_typhoid_risk` | Typhoid Risk | `select` |  |  |  |
| Pre-Travel Health Consultation | Destination-Specific Risk Assessment | `travel_hepatitis_a` | Hepatitis A Risk | `select` |  |  |  |
| Pre-Travel Health Consultation | Destination-Specific Risk Assessment | `travel_altitude` | High Altitude Destination | `select` |  |  |  |
| Pre-Travel Health Consultation | Vaccines Administered or Recommended | `travel_routine_vaccines` | Routine Vaccine Status Updated | `select` |  |  |  |
| Pre-Travel Health Consultation | Vaccines Administered or Recommended | `travel_hepatitis_a_vaccine` | Hepatitis A Vaccine | `select` |  |  |  |
| Pre-Travel Health Consultation | Vaccines Administered or Recommended | `travel_hepatitis_b_vaccine` | Hepatitis B Vaccine | `select` |  |  |  |
| Pre-Travel Health Consultation | Vaccines Administered or Recommended | `travel_typhoid_vaccine` | Typhoid Vaccine | `select` |  |  |  |
| Pre-Travel Health Consultation | Vaccines Administered or Recommended | `travel_yellow_fever_vaccine` | Yellow Fever Vaccine | `select` |  |  |  |
| Pre-Travel Health Consultation | Vaccines Administered or Recommended | `travel_meningococcal` | Meningococcal Vaccine | `select` |  |  |  |
| Pre-Travel Health Consultation | Vaccines Administered or Recommended | `travel_japanese_encephalitis` | Japanese Encephalitis Vaccine | `select` |  |  |  |
| Pre-Travel Health Consultation | Vaccines Administered or Recommended | `travel_rabies_vaccine` | Rabies Pre-Exposure Prophylaxis | `select` |  |  |  |
| Pre-Travel Health Consultation | Malaria Prophylaxis and Traveler Safety | `travel_malaria_prophylaxis` | Malaria Chemoprophylaxis | `select` |  |  |  |
| Pre-Travel Health Consultation | Malaria Prophylaxis and Traveler Safety | `travel_diarrhea_prevention` | Traveler Diarrhea Prevention and Treatment | `select` |  |  |  |
| Pre-Travel Health Consultation | Malaria Prophylaxis and Traveler Safety | `travel_altitude_rx` | Altitude Sickness Prevention | `select` |  |  |  |
| Pre-Travel Health Consultation | Malaria Prophylaxis and Traveler Safety | `travel_mosquito_protection` | Vector Protection Counseling | `select` |  |  |  |
| Pre-Travel Health Consultation | Malaria Prophylaxis and Traveler Safety | `travel_safety_counseling` | Travel Safety Counseling | `select` |  |  |  |
| Pre-Travel Health Consultation | Malaria Prophylaxis and Traveler Safety | `travel_medical_kit` | Travel Medical Kit | `select` |  |  |  |
| Pre-Travel Health Consultation | Malaria Prophylaxis and Traveler Safety | `travel_notes` | Travel Medicine Notes and Country-Specific Advisories | `textarea` |  |  |  |

### Prediabetes Prevention — `preventive_prediabetes_metabolic_cf`

Screen: 1 page(s) · 4 section(s) · 27 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Prediabetes and Metabolic Syndrome Prevention Visit | Diagnosis and Classification | `pre_a1c` | Most Recent A1C (%) | `text` |  |  |  |
| Prediabetes and Metabolic Syndrome Prevention Visit | Diagnosis and Classification | `pre_fasting_glucose` | Most Recent Fasting Glucose (mg/dL) | `text` |  |  |  |
| Prediabetes and Metabolic Syndrome Prevention Visit | Diagnosis and Classification | `pre_ogtt` | 2-Hour OGTT Result (mg/dL, if performed) | `text` |  |  |  |
| Prediabetes and Metabolic Syndrome Prevention Visit | Diagnosis and Classification | `pre_classification` | Glucose Status Classification | `select` |  |  |  |
| Prediabetes and Metabolic Syndrome Prevention Visit | Diagnosis and Classification | `pre_risk_score` | ADA Diabetes Risk Score | `select` |  |  |  |
| Prediabetes and Metabolic Syndrome Prevention Visit | Metabolic Syndrome Criteria (ATP-III) | `pre_waist` | Waist Circumference (inches) | `text` |  |  |  |
| Prediabetes and Metabolic Syndrome Prevention Visit | Metabolic Syndrome Criteria (ATP-III) | `pre_waist_criterion` | Waist Circumference Criterion Met | `select` |  |  |  |
| Prediabetes and Metabolic Syndrome Prevention Visit | Metabolic Syndrome Criteria (ATP-III) | `pre_triglycerides` | Fasting Triglycerides (mg/dL) | `text` |  |  |  |
| Prediabetes and Metabolic Syndrome Prevention Visit | Metabolic Syndrome Criteria (ATP-III) | `pre_tg_criterion` | Triglyceride Criterion Met | `select` |  |  |  |
| Prediabetes and Metabolic Syndrome Prevention Visit | Metabolic Syndrome Criteria (ATP-III) | `pre_hdl` | HDL Cholesterol (mg/dL) | `text` |  |  |  |
| Prediabetes and Metabolic Syndrome Prevention Visit | Metabolic Syndrome Criteria (ATP-III) | `pre_hdl_criterion` | HDL Criterion Met | `select` |  |  |  |
| Prediabetes and Metabolic Syndrome Prevention Visit | Metabolic Syndrome Criteria (ATP-III) | `pre_bp_criterion` | Blood Pressure Criterion Met | `select` |  |  |  |
| Prediabetes and Metabolic Syndrome Prevention Visit | Metabolic Syndrome Criteria (ATP-III) | `pre_glucose_criterion` | Fasting Glucose Criterion Met | `select` |  |  |  |
| Prediabetes and Metabolic Syndrome Prevention Visit | Metabolic Syndrome Criteria (ATP-III) | `pre_metabolic_criteria_count` | Total Metabolic Syndrome Criteria Met (0-5; diagnosis requires 3 or more) | `number` |  |  |  |
| Prediabetes and Metabolic Syndrome Prevention Visit | Lifestyle Assessment | `pre_bmi` | BMI | `text` |  |  |  |
| Prediabetes and Metabolic Syndrome Prevention Visit | Lifestyle Assessment | `pre_weight_change` | Weight Trend | `select` |  |  |  |
| Prediabetes and Metabolic Syndrome Prevention Visit | Lifestyle Assessment | `pre_physical_activity` | Physical Activity Level | `select` |  |  |  |
| Prediabetes and Metabolic Syndrome Prevention Visit | Lifestyle Assessment | `pre_diet_quality` | Diet Quality | `select` |  |  |  |
| Prediabetes and Metabolic Syndrome Prevention Visit | Lifestyle Assessment | `pre_sleep` | Sleep Quality and Duration | `select` |  |  |  |
| Prediabetes and Metabolic Syndrome Prevention Visit | Lifestyle Assessment | `pre_stress` | Psychosocial Stress Level | `select` |  |  |  |
| Prediabetes and Metabolic Syndrome Prevention Visit | Prevention Intervention and Goals | `pre_dpp_referral` | Diabetes Prevention Program (DPP) Referral | `select` |  |  |  |
| Prediabetes and Metabolic Syndrome Prevention Visit | Prevention Intervention and Goals | `pre_weight_goal` | Weight Loss Goal | `select` |  |  |  |
| Prediabetes and Metabolic Syndrome Prevention Visit | Prevention Intervention and Goals | `pre_metformin` | Metformin Discussion | `select` |  |  |  |
| Prediabetes and Metabolic Syndrome Prevention Visit | Prevention Intervention and Goals | `pre_a1c_goal` | A1C Goal | `select` |  |  |  |
| Prediabetes and Metabolic Syndrome Prevention Visit | Prevention Intervention and Goals | `pre_monitoring_plan` | Monitoring Plan | `select` |  |  |  |
| Prediabetes and Metabolic Syndrome Prevention Visit | Prevention Intervention and Goals | `pre_followup` | Follow-Up Interval | `select` |  |  |  |
| Prediabetes and Metabolic Syndrome Prevention Visit | Prevention Intervention and Goals | `pre_notes` | Clinical Notes and Patient Education Summary | `textarea` |  |  |  |

### Travel Medicine — `travel_medicine_cf`

Screen: 1 page(s) · 3 section(s) · 17 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Travel Medicine Pre-Trip Consultation | Trip Details | `destination_country` | Destination Country / Region | `text` |  |  |  |
| Travel Medicine Pre-Trip Consultation | Trip Details | `departure_date` | Departure Date | `date` |  |  |  |
| Travel Medicine Pre-Trip Consultation | Trip Details | `return_date` | Return Date | `date` |  |  |  |
| Travel Medicine Pre-Trip Consultation | Trip Details | `trip_purpose` | Trip Purpose | `select` |  |  |  |
| Travel Medicine Pre-Trip Consultation | Trip Details | `accommodation` | Accommodation Standard | `select` |  |  |  |
| Travel Medicine Pre-Trip Consultation | Trip Details | `high_altitude` | Travel above 2500m altitude | `checkbox` |  |  |  |
| Travel Medicine Pre-Trip Consultation | Trip Details | `freshwater_exposure` | Freshwater exposure expected (schistosomiasis risk) | `checkbox` |  |  |  |
| Travel Medicine Pre-Trip Consultation | Travel Vaccinations | `hepatitis_a` | Hepatitis A | `select` |  |  |  |
| Travel Medicine Pre-Trip Consultation | Travel Vaccinations | `typhoid` | Typhoid | `select` |  |  |  |
| Travel Medicine Pre-Trip Consultation | Travel Vaccinations | `yellow_fever` | Yellow Fever | `select` |  |  |  |
| Travel Medicine Pre-Trip Consultation | Travel Vaccinations | `meningococcal_travel` | Meningococcal (Hajj / Sub-Saharan Africa / Meningitis Belt) | `select` |  |  |  |
| Travel Medicine Pre-Trip Consultation | Travel Vaccinations | `rabies_preexposure` | Rabies Pre-Exposure Prophylaxis (wildlife exposure risk) | `select` |  |  |  |
| Travel Medicine Pre-Trip Consultation | Travel Vaccinations | `japanese_encephalitis` | Japanese Encephalitis (rural Asia) | `select` |  |  |  |
| Travel Medicine Pre-Trip Consultation | Prophylactic Medications | `malaria_prophylaxis` | Malaria Chemoprophylaxis | `select` |  |  |  |
| Travel Medicine Pre-Trip Consultation | Prophylactic Medications | `altitude_sickness` | Acetazolamide prescribed for altitude sickness prevention | `checkbox` |  |  |  |
| Travel Medicine Pre-Trip Consultation | Prophylactic Medications | `travelers_diarrhea` | Traveler's Diarrhea (standby treatment) | `select` |  |  |  |
| Travel Medicine Pre-Trip Consultation | Prophylactic Medications | `notes` | Assessment, Counseling and Plan | `textarea` |  |  |  |

## Urology Oncology

### Bladder Cancer — `urology_bladder_cancer_depth_cf`

Screen: 1 page(s) · 2 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Bladder Cancer — NMIBC and MIBC Management | Tumor Stage and Grade | `stage` | Stage | `select` |  |  |  |
| Bladder Cancer — NMIBC and MIBC Management | Intravesical Therapy (NMIBC) | `bcg_status` | BCG Response Status | `select` |  |  |  |

### Bladder Cancer — `urology_bladder_cancer_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Bladder Cancer — NMIBC, MIBC, and Advanced Disease | Bladder Cancer Diagnosis and Classification | `bc_f1` | Bladder Cancer: Transitional Cell (Urothelial) 90%, Smoking 3-4x Risk Number One Modifiable, Painless Hematuria Workup (CT Urography + Cystoscopy + Urine Cytology), NMIBC Ta/T1/CIS vs. MIBC T2+, Blue-Light Cystoscopy Improves Detection, and Upper Tract Urothelial Evaluation (BLADDER CA: EPIDEMIOLOGY: 4th common male cancer; 90% UROTHELIAL; squamous 5%; adenocarcinoma 2%; RISK: SMOKING 3-4x (most important; 50% attributable); aniline dyes; cyclophosphamide; pelvic radiation; chronic UTI/stones (squamous); SCHISTOSOMA haematobium (squamous Africa); PRESENTATION: PAINLESS GROSS HEMATURIA (80%); microscopic hematuria; dysuria; urgency; WORKUP: CT urography; CYSTOSCOPY (gold standard; biopsy); URINE CYTOLOGY (high-grade; CIS); BLUE-LIGHT CYSTOSCOPY: hexaminolevulinate; improves Ta/CIS detection; UPPER TRACT: bilateral renal pelvis and ureter evaluation; STAGING: Ta: non-invasive papillary; CIS (Tis): flat high-grade; T1: lamina propria; T2: muscularis propria; T3: perivesical fat; T4: adjacent organs; N/M; NMIBC: Ta/T1/CIS; MIBC: T2-T4; RISK STRATIFICATION: AUA low/intermediate/high) | `text` |  |  |  |
| Bladder Cancer — NMIBC, MIBC, and Advanced Disease | Bladder Cancer Diagnosis and Classification | `bc_f2` | Bladder Cancer NMIBC Risk Stratification: Low Risk (Low-Grade Ta Single Small), Intermediate Risk (Recurrent/Multifocal Low-Grade Ta or Single High-Grade T1), High Risk (T1 High-Grade or Any CIS or Multifocal High-Grade Ta or Variant Histology), and Progression to MIBC Risk | `select` |  |  |  |
| Bladder Cancer — NMIBC, MIBC, and Advanced Disease | Bladder Cancer Treatment | `bc_f3` | NMIBC Treatment: TURBT Complete Resection Then Intravesical BCG (High-Risk) or Gemcitabine/Mitomycin (Intermediate), BCG Induction 6-Week Course Then Maintenance 1-3 Years (SWOG Protocol 3 Years High-Risk), BCG Shortage Alternatives, and Radical Cystectomy for BCG-Unresponsive High-Risk (NMIBC TREATMENT: TURBT: complete resection staging and treatment; RE-TURBT: T1 or inadequate resection (13-25% T1 upstaged to T2 on re-resection); IMMEDIATE SINGLE-DOSE CHEMO: mitomycin C or gemcitabine within 6h post-TURBT (reduces recurrence 11-14%); AVOID if perforation suspected; BCG: INDUCTION: 6 weekly instillations; MAINTENANCE: SWOG protocol: 3 weeks at 3 months; 6 months; 12 months; 18 months; 24 months; 30 months; 36 months (if tolerating); BCG SHORTAGE: gemcitabine; mitomycin C; combo gemcitabine + docetaxel; erdafitinib (FGFR3+ BCG-unresponsive); SURVEILLANCE: cystoscopy Q3 months x2y; then Q6 months x2y; then annually; cytology; BCG-UNRESPONSIVE HIGH-RISK: RADICAL CYSTECTOMY (standard); pembrolizumab FDA 2020 (BCG-unresponsive CIS; ORR 41%); EV-plus-pembro trials ongoing) | `text` |  |  |  |
| Bladder Cancer — NMIBC, MIBC, and Advanced Disease | Bladder Cancer Treatment | `bc_f4` | MIBC and Advanced Bladder Cancer: Neoadjuvant Cisplatin-Based Chemotherapy (MVAC/GC) Then Radical Cystectomy Standard; Enfortumab Vedotin Plus Pembrolizumab FDA 2023 First-Line Metastatic (EV-302 HR 0.47 OS); Cisplatin-Ineligible Pembrolizumab Plus Enfortumab or Atezolizumab; Trimodal Therapy Bladder Preservation Select T2-T3 | `select` |  |  |  |

### Bladder Cancer — `urology_oncology_bladder_cancer_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Bladder Cancer NMIBC and MIBC — TURBT, BCG, Cystectomy, and Systemic Therapy | Bladder Cancer Epidemiology, Diagnosis, and Staging | `bc_f1` | Bladder Cancer Evaluation: EPIDEMIOLOGY (MOST COMMON URINARY TRACT CANCER; 80000 NEW US CASES ANNUALLY; MALE PREDOMINANCE 3-4:1; PEAK ONSET 65-85 YEARS; RISK FACTORS (SMOKING STRONGEST: 50 pct ATTRIBUTABLE; AROMATIC AMINES OCCUPATIONAL: RUBBER DYE CHEMICAL; CYCLOPHOSPHAMIDE: HEMORRHAGIC CYSTITIS HED LESION; CHRONIC INFECTION SCHISTOSOMIASIS; ARISTOLOCHIC ACID; PHENACETIN; PATHOLOGY (UROTHELIAL TRANSITIONAL CELL CARCINOMA 90 pct; SQUAMOUS CELL CARCINOMA 5 pct SCHISTOSOMIASIS; ADENOCARCINOMA 1-2 pct; SMALL CELL CARCINOMA AGGRESSIVE; CLINICAL PRESENTATION (PAINLESS GROSS HEMATURIA 85 pct; MICROSCOPIC HEMATURIA; IRRITATIVE VOIDING SYMPTOMS DYSURIA FREQUENCY URGENCY; CARCINOMA IN SITU CIS; DIAGNOSIS AND STAGING (CYSTOSCOPY AND BIOPSY GOLD STANDARD; TRANSURETHRAL RESECTION BLADDER TUMOR TURBT; URINE CYTOLOGY: HIGH SENSITIVITY HIGH GRADE; CT UROGRAPHY IVP: UPPER TRACT EVALUATION; CT ABDOMEN PELVIS STAGING MIBC; MRI LOCAL STAGING; BONE SCAN METASTASIS SYMPTOMS; TNM STAGING (NON-MUSCLE INVASIVE NMIBC: TA PAPILLARY MUCOSA; T1 LAMINA PROPRIA; CIS FLAT HIGH GRADE; MUSCLE INVASIVE MIBC: T2 MUSCULARIS; T3 PERIVESICAL; T4 ADJACENT ORGANS; METASTATIC: N NODAL M DISTANT; RISK STRATIFICATION NMIBC (LOW RISK: SOLITARY SMALL TA LOW GRADE; INTERMEDIATE: MULTIPLE RECURRENT; HIGH RISK: HIGH GRADE T1 CIS LARGE MULTIFOCAL) | `text` |  |  |  |
| Bladder Cancer NMIBC and MIBC — TURBT, BCG, Cystectomy, and Systemic Therapy | Bladder Cancer Epidemiology, Diagnosis, and Staging | `bc_f2` | TURBT BCG MIBC Cystectomy and Systemic Therapy | `select` |  |  |  |

### Prostate Cancer — `urology_oncology_prostate_cancer_detail_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Prostate Cancer — Staging, Treatment by Stage, CRPC, and PSMA Theranostics | Prostate Cancer Staging, Grading, and Initial Treatment | `pca_f1` | Prostate Cancer Evaluation: PATHOLOGY GRADING (GLEASON SCORE: PRIMARY PLUS SECONDARY GRADE; GRADE GROUP 1: GLEASON 3+3=6; GRADE GROUP 2: 3+4=7; GRADE GROUP 3: 4+3=7; GRADE GROUP 4: 4+4 OR 3+5 8; GRADE GROUP 5: 9-10; STAGING TNM (LOCALIZED: T1 NON-PALPABLE NON-VISIBLE; T2 PALPABLE ORGAN CONFINED; LOCALLY ADVANCED: T3 EXTRACAPSULAR SEMINAL VESICLE; T4 ADJACENT STRUCTURES; NODAL N1 DISTANT M1; RISK STRATIFICATION (LOW RISK: PSA UNDER 10 GG1 T1-T2A; FAVORABLE INTERMEDIATE: ONE IR FACTOR; UNFAVORABLE INTERMEDIATE: MULTIPLE IR FACTORS; HIGH RISK: PSA OVER 20 GG4-5 T3A; VERY HIGH: OVER T3B MULTIPLE HR FACTORS; REGIONAL N1; METASTATIC M1; LOCALIZED TREATMENT CHOICES (ACTIVE SURVEILLANCE: LOW RISK FAVORABLE INTERMEDIATE; SERIAL PSA BIOPSY IMAGING; RADICAL PROSTATECTOMY: ALL RISK GROUPS; NERVE SPARING SELECTED; ROBOTIC LAPAROSCOPIC OPEN; COMPLICATIONS: ERECTILE DYSFUNCTION INCONTINENCE; EXTERNAL BEAM RADIATION THERAPY EBRT (CONVENTIONALLY FRACTIONATED 45 FRACTIONS; MODERATELY HYPOFRACTIONATED 20 FRACTIONS; STEREOTACTIC BODY RADIOSURGERY SBRT 5 FRACTIONS; HIGH DOSE BRACHYTHERAPY HDR; COMBINATION EBRT PLUS ADT HIGH RISK; PROTON THERAPY: NO SURVIVAL ADVANTAGE; BRACHYTHERAPY LOW DOSE LDR SEEDS SELECTED; FOCAL THERAPY: HIFU CRYOTHERAPY SELECTED LOW RISK RESEARCH) | `text` |  |  |  |
| Prostate Cancer — Staging, Treatment by Stage, CRPC, and PSMA Theranostics | Prostate Cancer Staging, Grading, and Initial Treatment | `pca_f2` | ADT Hormone Therapy CRPC and PSMA Theranostics | `select` |  |  |  |

### Prostate Cancer — AS vs. Treatment — `urology_prostate_cancer_active_surveillance_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Prostate Cancer — Active Surveillance vs. Definitive Treatment | NCCN Risk Stratification | `risk_group` | NCCN Risk Group | `select` |  |  |  |
| Prostate Cancer — Active Surveillance vs. Definitive Treatment | NCCN Risk Stratification | `as_monitoring` | Active Surveillance Protocol (UCSF/PRIAS hybrid; PSA Q3-6 months year 1, then Q6-12 months; DRE annually; mpMRI at enrollment — if PIRADS 4-5 = MRI-targeted + systematic biopsy; confirmatory biopsy within 6-12 months of enrollment; annual or Q2 year biopsy thereafter; trigger to treatment: GG upgrade to ≥2, >50% of cores positive, significant MRI progression, patient anxiety/preference; maintain: PSA doubling time >3 years = favorable; avoid biopsy >Q3 years in stable) | `text` |  |  |  |
| Prostate Cancer — Active Surveillance vs. Definitive Treatment | Metastatic and Castration-Resistant Disease | `mcspc` | mCSPC (metastatic castration-sensitive) | `select` |  |  |  |
| Prostate Cancer — Active Surveillance vs. Definitive Treatment | Metastatic and Castration-Resistant Disease | `mcrpc` | mCRPC Sequencing (castration-resistant: testosterone <50 ng/dL + PSA progression or radiographic progression + continuing ADT; first-line: abiraterone (COU-AA-302) or enzalutamide (PREVAIL) or darolutamide or apalutamide; second-line: alternate ARAT if no prior or docetaxel 75 mg/m2 Q3 weeks (or cabazitaxel); germline/somatic BRCA1/2 or HRRm: olaparib (PROfound) or rucaparib (TRITON2); PSMA-PET positive: 177Lu-PSMA-617 (VISION); bone mets: zoledronic acid or denosumab (monthly); sipuleucel-T (Provenge) immunotherapy minimal survival benefit asymptomatic mCRPC) | `text` |  |  |  |

### Renal Cell Carcinoma — `urology_oncology_renal_cell_carcinoma_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Renal Cell Carcinoma RCC — Surgery, Immunotherapy, and Targeted Therapy | RCC Epidemiology, Histology, Risk Factors, and Staging | `rcc_f1` | RCC Evaluation: EPIDEMIOLOGY (MOST COMMON KIDNEY CANCER 90 pct; 76000 NEW CASES US ANNUALLY; MALE TO FEMALE 2:1; PEAK ONSET 60-70 YEARS; HISTOLOGIC SUBTYPES (CLEAR CELL 70-80 pct: VHL MUTATION; MOST COMMON TARGETED THERAPY RESPONSIVE; PAPILLARY TYPE 1 MET GENE; PAPILLARY TYPE 2 FH MUTATION; CHROMOPHOBE FAVORABLE PROGNOSIS; COLLECTING DUCT AGGRESSIVE RARE; MEDULLARY SICKLE CELL TRAIT YOUNG BLACK; TRANSLOCATION XPII YOUNG PATIENTS; HEREDITARY SYNDROMES (VON HIPPEL-LINDAU VHL: CLEAR CELL BILATERAL YOUNG; HEMANGIOBLASTOMAS PHEOCHROMOCYTOMA; HEREDITARY PAPILLARY RENAL CELL CANCER HPRC: MET MUTATION; BIRT-HOGG-DUBE BHD: FLCN MUTATION; CHROMOPHOBE ONCOCYTOMA; LUNG CYSTS; HEREDITARY LEIOMYOMATOSIS RENAL CELL CANCER HLRCC: FH; SUCCINATE DEHYDROGENASE: SDHB C D; RISK FACTORS (SMOKING OBESITY HYPERTENSION; ANALGESIC ABUSE PHENACETIN; CHRONIC DIALYSIS ACQUIRED CYSTIC DISEASE; CLINICAL PRESENTATION (CLASSIC TRIAD: HEMATURIA FLANK PAIN PALPABLE MASS LESS THAN 10 pct NOW; MOST INCIDENTAL IMAGING; PARANEOPLASTIC: HYPERCALCEMIA POLYCYTHEMIA HYPERTENSION; STAUFFER SYNDROME LIVER DYSFUNCTION; STAGING (T1 UNDER 7 cm ORGAN CONFINED T1A UNDER 4 cm T1B 4-7 cm; T2 OVER 7 cm ORGAN CONFINED; T3 RENAL VEIN IVC PERINEPHRIC; T4 GEROTA FASCIA; N0 N1; M0 M1) | `text` |  |  |  |
| Renal Cell Carcinoma RCC — Surgery, Immunotherapy, and Targeted Therapy | RCC Epidemiology, Histology, Risk Factors, and Staging | `rcc_f2` | Surgery IMDC Risk Stratification and Systemic Therapy | `select` |  |  |  |

### Renal Cell Carcinoma — `urology_kidney_cancer_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Renal Cell Carcinoma — Staging and Treatment | Diagnosis and Staging | `histology` | RCC Histologic Subtype | `select` |  |  |  |
| Renal Cell Carcinoma — Staging and Treatment | Diagnosis and Staging | `imdc_score` | IMDC Prognostic Score (favorable/intermediate/poor risk) | `select` |  |  |  |
| Renal Cell Carcinoma — Staging and Treatment | Surgical Management | `surgery` | Surgical Approach | `select` |  |  |  |

## Women's Health

### Gyn Oncology — `gynecologic_oncology_cf`

Screen: 1 page(s) · 2 section(s) · 8 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Gynecologic Oncology | Diagnosis and Staging | `gyn_cancer_type` | Cancer Type | `select` |  |  |  |
| Gynecologic Oncology | Diagnosis and Staging | `figo_stage` | FIGO Stage | `select` |  |  |  |
| Gynecologic Oncology | Diagnosis and Staging | `histology` | Histology / Grade | `text` |  |  |  |
| Gynecologic Oncology | Diagnosis and Staging | `molecular_markers` | Molecular Markers (BRCA/MMR/MSI/HER2, if tested) | `textarea` |  |  |  |
| Gynecologic Oncology | Treatment | `primary_treatment` | Primary Treatment | `select` |  |  |  |
| Gynecologic Oncology | Treatment | `ca125` | CA-125 (if ovarian) | `number` |  |  |  |
| Gynecologic Oncology | Treatment | `surveillance_visit` | Surveillance visit (treatment complete) | `checkbox` |  |  |  |
| Gynecologic Oncology | Treatment | `notes` | Assessment and Plan | `textarea` |  |  |  |

### MFM Consult — `maternal_fetal_medicine_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Maternal-Fetal Medicine Consultation | Referral Reason | `gestational_age_weeks` | Gestational Age (weeks) | `number` |  |  |  |
| Maternal-Fetal Medicine Consultation | Referral Reason | `referral_reason` | Primary Referral Reason | `select` |  |  |  |
| Maternal-Fetal Medicine Consultation | Referral Reason | `gravida` | Gravida | `number` |  |  |  |
| Maternal-Fetal Medicine Consultation | Referral Reason | `para` | Para (P-T-P-A-L) | `text` |  |  |  |
| Maternal-Fetal Medicine Consultation | Assessment | `cervical_length_mm` | Cervical Length by TV-US (mm) | `number` |  |  |  |
| Maternal-Fetal Medicine Consultation | Assessment | `fetal_weight_estimate` | Estimated Fetal Weight (grams) | `number` |  |  |  |
| Maternal-Fetal Medicine Consultation | Assessment | `fetal_weight_percentile` | EFW Percentile | `number` |  |  |  |
| Maternal-Fetal Medicine Consultation | Assessment | `placental_location` | Placental Location | `select` |  |  |  |
| Maternal-Fetal Medicine Consultation | Assessment | `biophysical_profile` | Biophysical Profile Score (0-10) | `number` |  |  |  |
| Maternal-Fetal Medicine Consultation | Plan | `corticosteroids` | Antenatal corticosteroids ordered (24-34 weeks, preterm risk) | `checkbox` |  |  |  |
| Maternal-Fetal Medicine Consultation | Plan | `progesterone` | Progesterone supplementation (17-OHPC or vaginal) | `checkbox` |  |  |  |
| Maternal-Fetal Medicine Consultation | Plan | `cerclage` | Cervical cerclage placed / planned | `checkbox` |  |  |  |
| Maternal-Fetal Medicine Consultation | Plan | `delivery_planning` | Delivery Planning and Timing | `textarea` |  |  |  |
| Maternal-Fetal Medicine Consultation | Plan | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Menopause — `perimenopause_menopause_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Perimenopause / Menopause Management | Menopausal Status | `stage` | Stage | `select` |  |  |  |
| Perimenopause / Menopause Management | Menopausal Status | `age_at_menopause` | Age at Natural Menopause | `number` |  |  |  |
| Perimenopause / Menopause Management | Menopausal Status | `lmp` | Last Menstrual Period | `date` |  |  |  |
| Perimenopause / Menopause Management | Symptom Assessment | `hot_flashes_per_day` | Hot Flashes / Day | `number` |  |  |  |
| Perimenopause / Menopause Management | Symptom Assessment | `hot_flash_severity` | Hot Flash Severity | `select` |  |  |  |
| Perimenopause / Menopause Management | Symptom Assessment | `gsa_symptoms` | GSM (vaginal dryness / dyspareunia / urinary symptoms) | `checkbox` |  |  |  |
| Perimenopause / Menopause Management | Symptom Assessment | `sleep_disturbance` | Sleep disturbance / night sweats | `checkbox` |  |  |  |
| Perimenopause / Menopause Management | Symptom Assessment | `mood_changes` | Mood changes / cognitive symptoms | `checkbox` |  |  |  |
| Perimenopause / Menopause Management | Symptom Assessment | `mss_score` | Menopause Rating Scale (MRS) or MENQOL Score | `number` |  |  |  |
| Perimenopause / Menopause Management | Menopause Hormone Therapy | `mht_candidate` | Candidate for systemic MHT (no contraindications) | `checkbox` |  |  |  |
| Perimenopause / Menopause Management | Menopause Hormone Therapy | `mht_regimen` | MHT Regimen | `select` |  |  |  |
| Perimenopause / Menopause Management | Menopause Hormone Therapy | `mht_route` | Estrogen Route (if MHT) | `select` |  |  |  |
| Perimenopause / Menopause Management | Menopause Hormone Therapy | `bone_density` | DEXA Bone Density | `select` |  |  |  |
| Perimenopause / Menopause Management | Menopause Hormone Therapy | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Menopause Management — `womens_health_menopause_cf`

Screen: 1 page(s) · 3 section(s) · 15 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Menopause Management | Menopausal Status and Symptom Burden | `meno_stage` | Menopausal Stage | `select` |  |  |  |
| Menopause Management | Menopausal Status and Symptom Burden | `meno_hot_flash_freq` | Hot Flash Frequency | `select` |  |  |  |
| Menopause Management | Menopausal Status and Symptom Burden | `meno_sleep` | Sleep Disruption | `select` |  |  |  |
| Menopause Management | Menopausal Status and Symptom Burden | `meno_mood` | Mood and Cognitive Symptoms | `select` |  |  |  |
| Menopause Management | Menopausal Status and Symptom Burden | `meno_gus` | Genitourinary Syndrome of Menopause (GSM) | `select` |  |  |  |
| Menopause Management | Risk Assessment for MHT | `meno_breast_ca_risk` | Breast Cancer History or Risk | `select` |  |  |  |
| Menopause Management | Risk Assessment for MHT | `meno_cvd_risk` | Cardiovascular Disease Risk | `select` |  |  |  |
| Menopause Management | Risk Assessment for MHT | `meno_vte_risk` | VTE Risk (Deep Vein Thrombosis / PE) | `select` |  |  |  |
| Menopause Management | Risk Assessment for MHT | `meno_uterus_status` | Uterine Status (critical for progestogen choice) | `select` |  |  |  |
| Menopause Management | Treatment Plan | `meno_estrogen` | Systemic Estrogen Therapy | `select` |  |  |  |
| Menopause Management | Treatment Plan | `meno_progestogen` | Progestogen (for women with intact uterus) | `select` |  |  |  |
| Menopause Management | Treatment Plan | `meno_local_estrogen` | Vaginal (Local) Estrogen for GSM | `select` |  |  |  |
| Menopause Management | Treatment Plan | `meno_nonhormonal` | Non-Hormonal Vasomotor Symptom Treatment | `select` |  |  |  |
| Menopause Management | Treatment Plan | `meno_followup` | Follow-Up Plan | `select` |  |  |  |
| Menopause Management | Treatment Plan | `meno_notes` | Menopause Management Notes | `textarea` |  |  |  |

### Pelvic Floor — `female_pelvic_medicine_cf`

Screen: 1 page(s) · 3 section(s) · 11 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Female Pelvic Medicine Evaluation | Chief Complaint | `chief_complaint` | Primary Complaint | `select` |  |  |  |
| Female Pelvic Medicine Evaluation | Chief Complaint | `severity` | Symptom Severity | `select` |  |  |  |
| Female Pelvic Medicine Evaluation | Chief Complaint | `prior_pelvic_surgery` | Prior pelvic surgery (hysterectomy / prolapse repair / sling) | `checkbox` |  |  |  |
| Female Pelvic Medicine Evaluation | Pelvic Exam | `pop_q_stage` | POP-Q Stage (largest prolapse compartment) | `select` |  |  |  |
| Female Pelvic Medicine Evaluation | Pelvic Exam | `prolapse_compartment` | Dominant Compartment | `select` |  |  |  |
| Female Pelvic Medicine Evaluation | Pelvic Exam | `stress_test_positive` | Positive cough stress test (SUI confirmed) | `checkbox` |  |  |  |
| Female Pelvic Medicine Evaluation | Treatment Plan | `pelvic_pt` | Pelvic floor PT ordered | `checkbox` |  |  |  |
| Female Pelvic Medicine Evaluation | Treatment Plan | `pessary` | Pessary fitted | `checkbox` |  |  |  |
| Female Pelvic Medicine Evaluation | Treatment Plan | `medication` | Medication Prescribed (anticholinergic / beta-3 / topical estrogen) | `text` |  |  |  |
| Female Pelvic Medicine Evaluation | Treatment Plan | `surgical_plan` | Surgical Plan (if indicated) | `text` |  |  |  |
| Female Pelvic Medicine Evaluation | Treatment Plan | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Postpartum Visit — `postpartum_care_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Postpartum Visit | Patient & Delivery | `patientId` | Patient | `typeahead` | Y |  |  |
| Postpartum Visit | Patient & Delivery | `visitDate` | Visit Date | `date` | Y |  |  |
| Postpartum Visit | Patient & Delivery | `provider` | Provider | `typeahead` | Y |  |  |
| Postpartum Visit | Patient & Delivery | `deliveryDate` | Delivery Date | `date` | Y |  |  |
| Postpartum Visit | Patient & Delivery | `deliveryType` | Delivery Type | `select` | Y |  |  |
| Postpartum Visit | Patient & Delivery | `gestationalAge` | Gestational Age at Delivery | `text` |  |  |  |
| Postpartum Visit | Patient & Delivery | `infantInfo` | Infant | `text` |  |  |  |
| Postpartum Visit | Postpartum Review | `symptoms` | Current Symptoms / Concerns | `textarea` | Y |  |  |
| Postpartum Visit | Postpartum Review | `moodScreen` | Edinburgh Postnatal Depression Scale (EPDS) | `select` | Y |  |  |
| Postpartum Visit | Postpartum Review | `bondingScreen` | Bonding / Attachment | `select` |  |  |  |
| Postpartum Visit | Postpartum Review | `physicalExam` | Physical Exam | `textarea` | Y |  |  |
| Postpartum Visit | Plan | `contraception` | Contraception Plan | `select` | Y |  |  |
| Postpartum Visit | Plan | `ppPlan` | Plan / Counseling | `textarea` | Y |  |  |

### REI / Infertility — `reproductive_endocrinology_cf`

Screen: 1 page(s) · 2 section(s) · 9 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Reproductive Endocrinology and Infertility | Infertility Workup | `duration_trying_months` | Duration Trying to Conceive (months) | `number` |  |  |  |
| Reproductive Endocrinology and Infertility | Infertility Workup | `prior_pregnancies` | Prior Pregnancies | `number` |  |  |  |
| Reproductive Endocrinology and Infertility | Infertility Workup | `female_factor` | Female Factor | `select` |  |  |  |
| Reproductive Endocrinology and Infertility | Infertility Workup | `male_factor` | Male Factor (semen analysis result) | `select` |  |  |  |
| Reproductive Endocrinology and Infertility | Infertility Workup | `amh` | Anti-Mullerian Hormone (ng/mL) | `number` |  |  |  |
| Reproductive Endocrinology and Infertility | Infertility Workup | `antral_follicle_count` | Antral Follicle Count (total both ovaries) | `number` |  |  |  |
| Reproductive Endocrinology and Infertility | Treatment Plan | `treatment` | Treatment Plan | `select` |  |  |  |
| Reproductive Endocrinology and Infertility | Treatment Plan | `cycle_number` | Current Cycle Number | `number` |  |  |  |
| Reproductive Endocrinology and Infertility | Treatment Plan | `notes` | Assessment and Plan | `textarea` |  |  |  |

## Clinical Nutrition

### Bariatric Nutrition — `bariatric_nutrition_cf`

Screen: 1 page(s) · 4 section(s) · 18 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Bariatric Surgery Nutrition Follow-Up | Surgery History | `bariatric_procedure` | Bariatric Procedure | `select` |  |  |  |
| Bariatric Surgery Nutrition Follow-Up | Surgery History | `months_post_op` | Months Post-Operation | `number` |  |  |  |
| Bariatric Surgery Nutrition Follow-Up | Surgery History | `pre_op_weight` | Pre-Op Weight (lbs) | `number` |  |  |  |
| Bariatric Surgery Nutrition Follow-Up | Surgery History | `current_weight` | Current Weight (lbs) | `number` |  |  |  |
| Bariatric Surgery Nutrition Follow-Up | Surgery History | `excess_weight_loss_pct` | % Excess Weight Loss (%EWL) | `number` |  |  |  |
| Bariatric Surgery Nutrition Follow-Up | Micronutrient Labs | `ferritin` | Ferritin (ng/mL) | `number` |  |  |  |
| Bariatric Surgery Nutrition Follow-Up | Micronutrient Labs | `b12` | Vitamin B12 (pg/mL) | `number` |  |  |  |
| Bariatric Surgery Nutrition Follow-Up | Micronutrient Labs | `vit_d_25oh` | 25-OH Vitamin D (ng/mL) | `number` |  |  |  |
| Bariatric Surgery Nutrition Follow-Up | Micronutrient Labs | `pth` | PTH (pg/mL) | `number` |  |  |  |
| Bariatric Surgery Nutrition Follow-Up | Micronutrient Labs | `zinc` | Zinc (mcg/dL) | `number` |  |  |  |
| Bariatric Surgery Nutrition Follow-Up | Micronutrient Labs | `thiamine_b1` | Thiamine / B1 (nmol/L) | `number` |  |  |  |
| Bariatric Surgery Nutrition Follow-Up | Micronutrient Labs | `copper` | Copper (mcg/dL) | `number` |  |  |  |
| Bariatric Surgery Nutrition Follow-Up | Diet Stage and Compliance | `diet_stage` | Current Diet Stage | `select` |  |  |  |
| Bariatric Surgery Nutrition Follow-Up | Diet Stage and Compliance | `protein_intake` | Estimated Protein Intake (g/day — goal 60-80g+) | `number` |  |  |  |
| Bariatric Surgery Nutrition Follow-Up | Diet Stage and Compliance | `vitamin_compliance` | Multivitamin / Supplement Compliance | `select` |  |  |  |
| Bariatric Surgery Nutrition Follow-Up | Diet Stage and Compliance | `dumping_syndrome` | Dumping syndrome symptoms (post-prandial: nausea, diaphoresis, diarrhea) | `checkbox` |  |  |  |
| Bariatric Surgery Nutrition Follow-Up | Plan | `supplement_changes` | Supplement Adjustments | `textarea` |  |  |  |
| Bariatric Surgery Nutrition Follow-Up | Plan | `dietary_counseling` | Dietary Counseling Provided | `textarea` |  |  |  |

### Diabetes MNT — `diabetes_nutrition_cf`

Screen: 1 page(s) · 4 section(s) · 11 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Diabetes Medical Nutrition Therapy | Metabolic Status | `diabetes_type` | Diabetes Type | `select` |  |  |  |
| Diabetes Medical Nutrition Therapy | Metabolic Status | `a1c` | HbA1c (%) | `number` |  |  |  |
| Diabetes Medical Nutrition Therapy | Metabolic Status | `cgm_time_in_range` | CGM Time in Range 70-180 (%) | `number` |  |  |  |
| Diabetes Medical Nutrition Therapy | Metabolic Status | `cgm_cv` | CGM Coefficient of Variation (CV%, goal <36%) | `number` |  |  |  |
| Diabetes Medical Nutrition Therapy | Dietary Pattern Assessment | `carb_intake` | Estimated Carbohydrate Intake (g/day) | `number` |  |  |  |
| Diabetes Medical Nutrition Therapy | Dietary Pattern Assessment | `carb_pattern` | Recommended Carbohydrate Pattern | `select` |  |  |  |
| Diabetes Medical Nutrition Therapy | Dietary Pattern Assessment | `meal_timing` | Meal Timing / Pattern Reviewed | `textarea` |  |  |  |
| Diabetes Medical Nutrition Therapy | Hypoglycemia Prevention | `hypo_freq` | Hypoglycemia Frequency | `select` |  |  |  |
| Diabetes Medical Nutrition Therapy | Hypoglycemia Prevention | `rule_of_15` | Rule of 15 education provided (15g fast-acting carbs → recheck 15 min) | `checkbox` |  |  |  |
| Diabetes Medical Nutrition Therapy | Hypoglycemia Prevention | `glucagon_rx` | Nasal glucagon or glucagon kit prescribed | `checkbox` |  |  |  |
| Diabetes Medical Nutrition Therapy | Plan | `education_provided` | Nutrition Education Provided | `textarea` |  |  |  |

### Enteral Nutrition — `enteral_nutrition_management_cf`

Screen: 1 page(s) · 4 section(s) · 14 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Enteral Nutrition Management | Feeding Access | `tube_type` | Feeding Tube Type | `select` |  |  |  |
| Enteral Nutrition Management | Feeding Access | `tube_position_verified` | Tube position verified (X-ray / pH / CO2) | `checkbox` |  |  |  |
| Enteral Nutrition Management | Formula and Regimen | `formula_name` | Formula Name / Type | `text` |  |  |  |
| Enteral Nutrition Management | Formula and Regimen | `formula_kcal_ml` | Caloric Density (kcal/mL) | `number` |  |  |  |
| Enteral Nutrition Management | Formula and Regimen | `rate_ml_hr` | Rate (mL/hr) — continuous feed | `number` |  |  |  |
| Enteral Nutrition Management | Formula and Regimen | `bolus_volume` | Bolus Volume (mL) — bolus feed | `number` |  |  |  |
| Enteral Nutrition Management | Formula and Regimen | `bolus_frequency` | Bolus Frequency (e.g., Q4h) | `text` |  |  |  |
| Enteral Nutrition Management | Formula and Regimen | `total_volume_day` | Total Volume per Day (mL) | `number` |  |  |  |
| Enteral Nutrition Management | Formula and Regimen | `total_calories_day` | Total Calories per Day (kcal) | `number` |  |  |  |
| Enteral Nutrition Management | Monitoring and Tolerability | `gastric_residual` | Gastric Residual Volume (mL — hold if >500) | `number` |  |  |  |
| Enteral Nutrition Management | Monitoring and Tolerability | `diarrhea` | Diarrhea (>3 loose stools/day) — check soluble fiber / osmolality / infection | `checkbox` |  |  |  |
| Enteral Nutrition Management | Monitoring and Tolerability | `aspiration_risk` | Aspiration Risk | `select` |  |  |  |
| Enteral Nutrition Management | Monitoring and Tolerability | `free_water_flushes` | Free Water Flushes per Day (mL total) | `number` |  |  |  |
| Enteral Nutrition Management | Plan | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Malnutrition / Clinical Nutrition — `clinical_nutrition_malnutrition_cf`

Screen: 1 page(s) · 2 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Malnutrition Assessment and Nutritional Support | Nutrition Screening and Diagnosis | `nutrition_screen` | Nutrition Screen Result (MST/NRS-2002) | `select` |  |  |  |
| Malnutrition Assessment and Nutritional Support | Nutrition Screening and Diagnosis | `glim_diagnosis` | GLIM Malnutrition Diagnosis | `select` |  |  |  |
| Malnutrition Assessment and Nutritional Support | Nutritional Support Plan | `calorie_protein` | Calorie and Protein Goals (calories: 25-30 kcal/kg IBW for stable; 20-25 kcal/kg for ICU (permissive underfeeding if morbidly obese 60-70% goal); protein: 1.2-2.0 g/kg IBW standard (1.5-2.5 g/kg for burns or ICU); Harris-Benedict equation + stress factor; indirect calorimetry (metabolic cart) if available; high-protein hypocaloric for obese ICU: 2.0 g/kg IBW calories at 60-70% goal) | `text` |  |  |  |
| Malnutrition Assessment and Nutritional Support | Nutritional Support Plan | `enteral_route` | Enteral Nutrition Route | `select` |  |  |  |
| Malnutrition Assessment and Nutritional Support | Nutritional Support Plan | `pn` | Parenteral Nutrition (PN — when EN contraindicated or goal not met; central PN (TPN) via PICC or central line; peripheral PN <900 mOsm/L only; components: dextrose (g/kg/day), amino acids (1.0-2.0 g/kg), lipid emulsion (SMOF or SO-based 1-1.5 g/kg max), electrolytes, vitamins, trace elements; cyclic PN for home PN (12-16h nocturnal); GI rest for severe IBD or short bowel; goal transition to EN as soon as feasible; catheter-related bloodstream infection prevention) | `text` |  |  |  |

### Nutrition Assessment — `nutrition_assessment_cf`

Screen: 1 page(s) · 4 section(s) · 20 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Medical Nutrition Therapy Assessment | Anthropometrics | `weight_kg` | Weight (kg) | `number` |  |  |  |
| Medical Nutrition Therapy Assessment | Anthropometrics | `height_cm` | Height (cm) | `number` |  |  |  |
| Medical Nutrition Therapy Assessment | Anthropometrics | `bmi` | BMI (kg/m²) | `number` |  |  |  |
| Medical Nutrition Therapy Assessment | Anthropometrics | `weight_change_lbs` | Unintentional Weight Change (lbs, - = loss) | `number` |  |  |  |
| Medical Nutrition Therapy Assessment | Anthropometrics | `weight_change_pct` | Weight Change (%) | `number` |  |  |  |
| Medical Nutrition Therapy Assessment | Dietary Intake Assessment | `calorie_estimate` | Estimated Current Calorie Intake (kcal/day) | `number` |  |  |  |
| Medical Nutrition Therapy Assessment | Dietary Intake Assessment | `protein_estimate` | Estimated Protein Intake (g/day) | `number` |  |  |  |
| Medical Nutrition Therapy Assessment | Dietary Intake Assessment | `diet_quality` | Overall Diet Quality | `select` |  |  |  |
| Medical Nutrition Therapy Assessment | Dietary Intake Assessment | `appetite` | Appetite | `select` |  |  |  |
| Medical Nutrition Therapy Assessment | Dietary Intake Assessment | `dysphagia` | Dysphagia / modified texture diet required | `checkbox` |  |  |  |
| Medical Nutrition Therapy Assessment | Dietary Intake Assessment | `nausea_vomiting` | Nausea / vomiting affecting intake | `checkbox` |  |  |  |
| Medical Nutrition Therapy Assessment | Malnutrition Screening (GLIM 2018) | `malnutrition_phenotypic` | Phenotypic Criterion | `select` |  |  |  |
| Medical Nutrition Therapy Assessment | Malnutrition Screening (GLIM 2018) | `malnutrition_etiologic` | Etiologic Criterion | `select` |  |  |  |
| Medical Nutrition Therapy Assessment | Malnutrition Screening (GLIM 2018) | `malnutrition_severity` | Malnutrition Diagnosis (GLIM) | `select` |  |  |  |
| Medical Nutrition Therapy Assessment | Nutrition Diagnosis and Intervention | `calorie_goal` | Calorie Goal (kcal/day) | `number` |  |  |  |
| Medical Nutrition Therapy Assessment | Nutrition Diagnosis and Intervention | `protein_goal` | Protein Goal (g/day) | `number` |  |  |  |
| Medical Nutrition Therapy Assessment | Nutrition Diagnosis and Intervention | `oral_supplement` | Oral Nutritional Supplement (type, amount/day) | `text` |  |  |  |
| Medical Nutrition Therapy Assessment | Nutrition Diagnosis and Intervention | `enteral_nutrition` | Enteral nutrition (tube feeding) initiated | `checkbox` |  |  |  |
| Medical Nutrition Therapy Assessment | Nutrition Diagnosis and Intervention | `parenteral_nutrition` | Parenteral nutrition (TPN/PPN) initiated | `checkbox` |  |  |  |
| Medical Nutrition Therapy Assessment | Nutrition Diagnosis and Intervention | `nutrition_intervention` | Dietary Counseling / Education Provided | `textarea` |  |  |  |

### Renal Diet — `renal_diet_counseling_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Renal Diet Counseling | CKD Context | `ckd_stage` | CKD Stage | `select` |  |  |  |
| Renal Diet Counseling | CKD Context | `egfr` | Current eGFR (mL/min/1.73m²) | `number` |  |  |  |
| Renal Diet Counseling | Key Nutrient Assessment | `potassium` | Serum Potassium (mEq/L) | `number` |  |  |  |
| Renal Diet Counseling | Key Nutrient Assessment | `potassium_restrict` | Potassium restriction counseled (goal <2000 mg/day if >5.0) | `checkbox` |  |  |  |
| Renal Diet Counseling | Key Nutrient Assessment | `phosphorus` | Serum Phosphorus (mg/dL) | `number` |  |  |  |
| Renal Diet Counseling | Key Nutrient Assessment | `phosphorus_restrict` | Phosphorus restriction counseled (<800-1000 mg/day) | `checkbox` |  |  |  |
| Renal Diet Counseling | Key Nutrient Assessment | `phosphate_binders` | Phosphate binders prescribed (take with meals) | `checkbox` |  |  |  |
| Renal Diet Counseling | Key Nutrient Assessment | `sodium_restrict` | Sodium restriction counseled (<2000 mg/day) | `checkbox` |  |  |  |
| Renal Diet Counseling | Key Nutrient Assessment | `fluid_restrict` | Fluid restriction (dialysis patients — interdialytic weight gain goal <2 kg) | `checkbox` |  |  |  |
| Renal Diet Counseling | Key Nutrient Assessment | `protein_goal` | Protein Goal | `select` |  |  |  |
| Renal Diet Counseling | Counseling Provided | `education_topics` | Counseling Topics Covered (reading food labels, dining out, fluid management) | `textarea` |  |  |  |
| Renal Diet Counseling | Counseling Provided | `renal_dietitian_referral` | Renal dietitian follow-up scheduled | `checkbox` |  |  |  |

## Documents

### Consult Notes — `consult_note_cf`

Screen: 1 page(s) · 3 section(s) · 16 field(s) · UI LIVE · DB BUILT · tables `APPEALS`, `AUTHORIZATIONS`, `CLAIMS`, `DENIALS`, `DOCUMENTS`, `DOCUMENT_ACCESS_LOG`, `DOCUMENT_FOLDERS`, `PATIENTS`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Consult Letter (ECW-DOC-11) | Consultation Information | `consultType` | Consult Type | `select` |  |  |  |
| Consult Letter (ECW-DOC-11) | Consultation Information | `referringProvider` | Referring Provider | `text` | Y |  |  |
| Consult Letter (ECW-DOC-11) | Consultation Information | `referringProviderFax` | Referring Provider Fax | `tel` |  |  |  |
| Consult Letter (ECW-DOC-11) | Consultation Information | `consultSpecialty` | Consulting Specialty | `text` |  |  |  |
| Consult Letter (ECW-DOC-11) | Consultation Information | `consultDate` | Consult Date | `date` |  |  |  |
| Consult Letter (ECW-DOC-11) | Consultation Information | `urgency` | Urgency | `select` |  |  |  |
| Consult Letter (ECW-DOC-11) | Consult Note Content (Generated from Chart) | `reasonForConsult` | Reason for Consultation | `textarea` |  |  |  |
| Consult Letter (ECW-DOC-11) | Consult Note Content (Generated from Chart) | `historyFromChart` | Relevant History (from chart) | `textarea` |  |  |  |
| Consult Letter (ECW-DOC-11) | Consult Note Content (Generated from Chart) | `physicalExamFindings` | Exam Findings at Consult | `textarea` |  |  |  |
| Consult Letter (ECW-DOC-11) | Consult Note Content (Generated from Chart) | `assessment` | Assessment & Impression | `textarea` |  |  |  |
| Consult Letter (ECW-DOC-11) | Consult Note Content (Generated from Chart) | `recommendations` | Recommendations to Referring Provider | `textarea` |  |  |  |
| Consult Letter (ECW-DOC-11) | Consult Note Content (Generated from Chart) | `followUpPlan` | Follow-Up Plan | `textarea` |  |  |  |
| Consult Letter (ECW-DOC-11) | Letter Delivery & Filing | `generationStatus` | Letter Generation Status | `select` |  |  |  |
| Consult Letter (ECW-DOC-11) | Letter Delivery & Filing | `deliveryMethod` | Send Via | `select` |  |  |  |
| Consult Letter (ECW-DOC-11) | Letter Delivery & Filing | `sentDate` | Sent Date | `date` |  |  |  |
| Consult Letter (ECW-DOC-11) | Letter Delivery & Filing | `filedToChart` | Filed to Patient Chart | `checkbox` |  |  |  |

### Document Folders — `document_folders_cf`

Screen: 1 page(s) · 1 section(s) · 8 field(s) · UI LIVE · DB BUILT · tables `DOCUMENTS`, `DOCUMENT_FOLDERS`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Folder | Folder Details | `id` | Folder ID | `text` |  |  |  |
| Folder | Folder Details | `practiceId` | Practice ID | `text` | Y |  |  |
| Folder | Folder Details | `name` | Name (no slashes, max 255 chars) | `text` | Y |  |  |
| Folder | Folder Details | `parentId` | Parent Folder ID (optional) | `text` |  |  |  |
| Folder | Folder Details | `fullPath` | Full Path | `text` |  |  |  |
| Folder | Folder Details | `depth` | Depth | `number` |  |  |  |
| Folder | Folder Details | `createdAt` | Created At | `text` |  |  |  |
| Folder | Folder Details | `updatedAt` | Updated At | `text` |  |  |  |

### Document Folders — `DOCUMENT_FOLDERS`

Screen: 1 page(s) · 1 section(s) · 8 field(s) · UI LIVE · DB BUILT · tables `DOCUMENTS`, `DOCUMENT_FOLDERS`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Document Folder | Folder (hierarchical path; '/' forbidden in name; cycle-guarded moves) | `dfId` | Folder ID (read-only) | `text` |  |  |  |
| Document Folder | Folder (hierarchical path; '/' forbidden in name; cycle-guarded moves) | `dfName` | Folder Name (required; no '/', '.', or '..') | `text` | Y |  |  |
| Document Folder | Folder (hierarchical path; '/' forbidden in name; cycle-guarded moves) | `dfParentId` | Parent Folder ID (null = root) | `text` |  |  |  |
| Document Folder | Folder (hierarchical path; '/' forbidden in name; cycle-guarded moves) | `dfPracticeId` | Practice ID (required) | `text` | Y |  |  |
| Document Folder | Folder (hierarchical path; '/' forbidden in name; cycle-guarded moves) | `dfFullPath` | Full Path (materialized; read-only) | `text` |  |  |  |
| Document Folder | Folder (hierarchical path; '/' forbidden in name; cycle-guarded moves) | `dfSortOrder` | Sort Order (integer; optional) | `text` |  |  |  |
| Document Folder | Folder (hierarchical path; '/' forbidden in name; cycle-guarded moves) | `dfIsShared` | Is Shared Folder (visible to all practice users) | `checkbox` |  |  |  |
| Document Folder | Folder (hierarchical path; '/' forbidden in name; cycle-guarded moves) | `dfDocumentCount` | Document Count (read-only aggregate) | `text` |  |  |  |

### Fax Inbox/Outbox — `fax_cf`

Screen: 1 page(s) · 3 section(s) · 15 field(s) · UI LIVE · DB BUILT · tables `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Fax Details | Fax Information | `direction` | Direction | `select` | Y |  |  |
| Fax Details | Fax Information | `status` | Status | `select` |  |  |  |
| Fax Details | Fax Information | `senderFax` | From Fax Number | `tel` |  |  |  |
| Fax Details | Fax Information | `recipientFax` | To Fax Number | `tel` |  |  |  |
| Fax Details | Fax Information | `subject` | Subject | `text` |  |  |  |
| Fax Details | Fax Information | `documentType` | Document Type | `select` |  |  |  |
| Fax Details | Fax Information | `pages` | Pages | `number` |  |  |  |
| Fax Details | Triage & Routing (ECW-DOC-6/9) | `triageStatus` | Triage Status | `select` |  |  |  |
| Fax Details | Triage & Routing (ECW-DOC-6/9) | `patientId` | Linked Patient ID | `text` |  |  |  |
| Fax Details | Triage & Routing (ECW-DOC-6/9) | `routingRule` | Routing Rule Applied | `select` |  |  |  |
| Fax Details | Triage & Routing (ECW-DOC-6/9) | `portalPublish` | Publish to Patient Portal | `checkbox` |  |  |  |
| Fax Details | Triage & Routing (ECW-DOC-6/9) | `triageNotes` | Triage Notes | `textarea` |  |  |  |
| Fax Details | Outbound Queue & Failure (ECW-DOC-7/8) | `failureReason` | Failure Reason | `text` |  |  |  |
| Fax Details | Outbound Queue & Failure (ECW-DOC-7/8) | `retryCount` | Retry Attempts | `number` |  |  |  |
| Fax Details | Outbound Queue & Failure (ECW-DOC-7/8) | `softDelete` | Soft Delete (remove from inbox) | `checkbox` |  |  |  |

### Patient Documents — `patient_documents_cf`

Screen: 0 page(s) · 0 section(s) · 0 field(s) · UI STUB · DB BUILT · tables `APPEALS`, `AUTHORIZATIONS`, `CLAIMS`, `DENIALS`, `DOCUMENTS`, `DOCUMENT_ACCESS_LOG`, `DOCUMENT_FOLDERS`, `PATIENTS`, `PRACTICES`

_No fields declared (nav stub)._

### Scan Queue — `scan_queue_cf`

Screen: 1 page(s) · 2 section(s) · 12 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Document Scan Queue | Index Document | `documentType` | Document Type | `select` | Y |  |  |
| Document Scan Queue | Index Document | `patientLink` | Link to Patient | `typeahead` |  |  |  |
| Document Scan Queue | Index Document | `encounterLink` | Link to Encounter ID | `text` |  |  |  |
| Document Scan Queue | Index Document | `documentDate` | Document Date | `date` | Y |  |  |
| Document Scan Queue | Index Document | `documentSource` | Source / Sender | `text` |  |  |  |
| Document Scan Queue | Index Document | `documentTitle` | Document Title / Description | `text` | Y |  |  |
| Document Scan Queue | Index Document | `urgentReview` | Requires urgent provider review | `checkbox` |  |  |  |
| Document Scan Queue | Index Document | `routeTo` | Route to Provider | `typeahead` |  |  |  |
| Document Scan Queue | Index Document | `indexingNotes` | Indexing Notes | `textarea` |  |  |  |
| Document Scan Queue | Queue Status | `queueFilter` | Filter Queue | `select` |  |  |  |
| Document Scan Queue | Queue Status | `queueCount` | Documents in Queue | `number` |  |  |  |
| Document Scan Queue | Queue Status | `oldestPending` | Oldest Pending Document | `date` |  |  |  |

## Family Medicine

### Alcohol Use Disorder Counseling — `family_medicine_alcohol_counseling_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Alcohol Screening, Brief Intervention, and Treatment — AUD Diagnosis and Pharmacotherapy | Alcohol Screening and Brief Intervention | `alcohol_overview` | AUDIT and AUDIT-C Screening, NIAAA Low-Risk Limits, SBIRT Framework, CAGE Questions, and Single-Question Screening (ALCOHOL SCREENING AND BRIEF INTERVENTION: NIAAA LOW-RISK DRINKING LIMITS: MEN: <=4 drinks/day AND <=14 drinks/week; WOMEN: <=3 drinks/day AND <=7 drinks/week; AGE >=65: same as women (reduced metabolism); STANDARD DRINK = 14 g PURE ALCOHOL: 12 oz regular beer (5%); 5 oz wine (12%); 1.5 oz spirits (40%); UNHEALTHY ALCOHOL USE SPECTRUM: AT-RISK: exceeds low-risk limits; BINGE DRINKING: >=4 drinks (women)/5 drinks (men) within 2 hours; HEAVY DRINKING: exceeds weekly limits; AUD (ALCOHOL USE DISORDER): DSM-5 criteria; ALCOHOL USE DISORDER IDENTIFICATION TEST (AUDIT): WHO validated tool; 10 questions; SCORE: 0-7 LOWER RISK; 8-15 INCREASING RISK; 16-19 HIGHER RISK; >=20 POSSIBLE DEPENDENCE; AUDIT-C (SHORT FORM): 3 questions (frequency; typical quantity; binge frequency); SCORE: MEN >=4; WOMEN >=3 = positive screen; SINGLE-QUESTION SCREEN: "How many times in the past year have you had >=5 (men) or >=4 (women) drinks in one day?"; >=1 time = positive; SENSITIVITY 82%; SPECIFICITY 79%; CAGE QUESTIONS: C (Cut down); A (Annoyed by criticism); G (Guilty feelings); E (Eye-opener); >=2 positive = concerning; LOWER SENSITIVITY than AUDIT; MAST (Michigan Alcohol Screening Test): 25 questions; SBIRT FRAMEWORK: SCREENING: AUDIT/AUDIT-C/single question; BRIEF INTERVENTION (BI): for at-risk/hazardous; REFERRAL TO TREATMENT (RT): for AUD; USPSTF GRADE B: screen all adults >=18 years; BRIEF INTERVENTION: FRAMES APPROACH: FEEDBACK: inform about risk; RESPONSIBILITY: patient chooses; ADVICE: clear recommendation to reduce/quit; MENU: multiple options presented; EMPATHY: reflective listening; SELF-EFFICACY: build confidence; MOTIVATIONAL INTERVIEWING (MI): foundational technique; DURATION: 5-15 minutes; EFFECTIVENESS: moderate reduction in unhealthy use; BRIEF MOTIVATIONAL COUNSELING: >=3 sessions; MORE INTENSIVE than BI; for AUD | `text` |  |  |  |
| Alcohol Screening, Brief Intervention, and Treatment — AUD Diagnosis and Pharmacotherapy | Alcohol Screening and Brief Intervention | `aud_diagnosis` | DSM-5 AUD Criteria (Mild 2-3, Moderate 4-5, Severe >=6 of 11), CAGE-AID, AUDIT Score Interpretation, and CIWA-Ar Withdrawal Assessment Tool | `select` |  |  |  |
| Alcohol Screening, Brief Intervention, and Treatment — AUD Diagnosis and Pharmacotherapy | AUD Pharmacotherapy and Referral to Treatment | `aud_medications` | Naltrexone (COMBINE Trial, ReVia/Vivitrol Monthly IM), Acamprosate (GABA/Glutamate Balance, COMBINE Trial), Disulfiram (Antabuse, Aldehyde Dehydrogenase Inhibitor), and Gabapentin and Baclofen Off-Label (AUD PHARMACOTHERAPY: NALTREXONE (REVIA; VIVITROL): MU-OPIOID RECEPTOR ANTAGONIST; MECHANISM: BLOCKS REWARD/REINFORCEMENT of alcohol (endorphin release blocked); reduces craving; reduces relapse to heavy drinking; COMBINE TRIAL (JAMA 2006; 1383 patients): naltrexone reduced heavy drinking days + increased abstinence; best with behavioral intervention; ORAL (ReVia): 50 mg QD; MONTHLY INJECTION (Vivitrol): 380 mg IM Q4W; EVIDENCE: reduces HEAVY DRINKING DAYS by 4/month; CONTRAINDICATIONS: OPIOID USE (acute withdrawal; competing opioid analgesic need); HEPATITIS (active; LFTs >3-5x ULN); LIVER FAILURE; PREGNANCY; SIDE EFFECTS: NAUSEA; HEADACHE; ABDOMINAL PAIN; ELEVATED LFTs (monitor); ACAMPROSATE (CAMPRAL): MECHANISM: GABA-B AGONIST + NMDA GLUTAMATE ANTAGONIST; NORMALIZES NEUROTRANSMITTER BALANCE after withdrawal; REDUCES PROTRACTED WITHDRAWAL SYMPTOMS (anxiety; dysphoria); DOSE: 666 mg TID (2 tablets 3x/day); RENALLY CLEARED (safe in liver disease; avoid in CKD); COMBINE TRIAL: acamprosate less effective than naltrexone in US population; more effective in alcohol-dependent with abstinence goal; META-ANALYSIS: superior to placebo for maintaining abstinence; COMBINE: COMBINATION of naltrexone + acamprosate: no additional benefit vs. naltrexone alone; DISULFIRAM (ANTABUSE): ALDEHYDE DEHYDROGENASE INHIBITOR; MECHANISM: BLOCKS acetaldehyde metabolism; DISULFIRAM-ALCOHOL REACTION: flushing; nausea; vomiting; hypotension; palpitations; headache; AVERSION THERAPY; DOSE: 250-500 mg QD; MONITORING: LFTs; neurological; CONTRAINDICATIONS: CORONARY ARTERY DISEASE; PSYCHOSIS; PREGNANCY; MEDICATIONS with alcohol (tinctures); uncontrolled seizures; EFFECTIVENESS: ADHERENCE DEPENDENT; supervised administration (partner-observed) improves outcomes; GABAPENTIN (OFF-LABEL): reduces cravings + withdrawal; EVIDENCE: MASON TRIAL (JAMA IM 2014): gabapentin 900-1800 mg/day; increased abstinence vs. placebo; TOPIRAMATE (OFF-LABEL): reduces heavy drinking; cognitive side effects; FDA not approved; BACLOFEN (OFF-LABEL): GABA-B agonist; approved in France; REDUCE study; mixed US evidence; possible use in patients with cirrhosis; VARENICLINE (CHANTIX): nicotinic acetylcholine antagonist; reduces alcohol craving (off-label); NALMEFENE (SELINCRO; not US approved): similar to naltrexone; approved EU for harm reduction | `text` |  |  |  |
| Alcohol Screening, Brief Intervention, and Treatment — AUD Diagnosis and Pharmacotherapy | AUD Pharmacotherapy and Referral to Treatment | `aud_treatment_referral` | Behavioral Therapies (CBT, Motivational Enhancement, Twelve-Step Facilitation, SMART Recovery), Residential vs. Outpatient IOP/OP Treatment Levels, and ASAM Criteria | `select` |  |  |  |

### Cancer Screening Protocols — `family_medicine_preventive_cancer_screening_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Cancer Screening — Breast, Colon, Lung, Cervical, Prostate | Breast and Colorectal Cancer Screening | `breast_screen` | Mammography USPSTF 2024, Dense Breast Supplemental Screening, and High-Risk MRI (BREAST CANCER SCREENING: USPSTF 2024 UPDATE: MAMMOGRAPHY EVERY 2 YEARS starting at age 40 (CHANGED from 50 in 2016 update); BIENNIAL preferred; ANNUAL vs. BIENNIAL: ACS recommends annual starting at 40; USPSTF biennial; NO UPPER AGE LIMIT specified by USPSTF but benefit-harm balance individualized >=75; SCREENING MODALITIES: DIGITAL BREAST TOMOSYNTHESIS (3D MAMMOGRAPHY, DBT): improved cancer detection rate; reduced recall rate; FDA cleared; replacing 2D in most centers; DIGITAL MAMMOGRAPHY (2D): standard; SCREENING INTERVAL: average risk: every 2 years (USPSTF) or annual (ACS, ACOG); HIGH-RISK DEFINITION: lifetime risk >=20-25% (Tyrer-Cuzick or BOADICEA model); known BRCA1/2 pathogenic variant; first-degree relative with BRCA; chest radiation 10-30 years old; Li-Fraumeni; Cowden; Bannayan-Riley-Ruvalcaba syndrome; HIGH-RISK SUPPLEMENTAL SCREENING: BREAST MRI ANNUALLY (starting at age 25-30 for BRCA+ or age 30 for other high-risk); ULTRASOUND: if MRI contraindicated; dense breast; DENSE BREAST NOTIFICATION: 45 states require notification; CATEGORY C (heterogeneously dense) or D (extremely dense): supplemental ultrasound or MRI discussion; ACR BI-RADS density: A-D; MRBI (MRI Breast Imaging Reporting and Data System); RISK ASSESSMENT MODEL: TYRER-CUZICK: best for genetic + family history; GAIL MODEL: for general population; outputs absolute 5-year + lifetime risk; NIPPLE DISCHARGE EVALUATION: unilateral bloody = imaging + cytology; NIPPLE ULTRASOUND; DUCTOGRAM; CHEMOPREVENTION: USPSTF: high-risk women >=35; TAMOXIFEN, RALOXIFENE, or AROMATASE INHIBITORS reduce risk 37-65%; discuss benefit vs. side effects; VTE risk (tamoxifen); bone effects; BRCA MANAGEMENT: BRCA1: prophylactic bilateral salpingo-oophorectomy (PBSO) at 35-40; prophylactic mastectomy option; BRCA2: BSO at 40-45; individualized; OLAPARIB/NIRAPARIB: adjuvant for BRCA+ early breast cancer | `text` |  |  |  |
| Cancer Screening — Breast, Colon, Lung, Cervical, Prostate | Breast and Colorectal Cancer Screening | `crc_screen` | Colorectal Cancer USPSTF Screening — Colonoscopy, FIT, MT-sDNA, and High-Risk | `select` |  |  |  |
| Cancer Screening — Breast, Colon, Lung, Cervical, Prostate | Lung, Cervical, and Prostate Screening | `lung_screen` | LDCT Lung Cancer Screening Eligibility, Lung-RADS, and Smoking Cessation Integration (LUNG CANCER SCREENING: USPSTF 2021: LOW-DOSE CT (LDCT) annually; ELIGIBILITY: ages 50-80 + 20 pack-year smoking history + currently smokes OR quit within past 15 years; CHANGED FROM 2013: lowered age from 55 to 50; lowered pack-years from 30 to 20; expands eligible population (includes more women, minorities); NLST TRIAL: LDCT vs. CXR; 20% reduction in lung cancer mortality; 6.7% reduction all-cause mortality; NELSON TRIAL: LDCT vs. no screening; mortality reduction confirmed in Europe; SHARED DECISION-MAKING: required before LDCT; discuss benefits (mortality reduction), harms (false positives, unnecessary procedures, radiation); LUNG-RADS (ACR Lung CT Reporting System): LUNG-RADS 1: negative; annual LDCT; LUNG-RADS 2: benign findings; annual; LUNG-RADS 3: probably benign; 6-month LDCT; LUNG-RADS 4A: suspicious (8-15 mm solid or new <6 mm solid); 3-month LDCT; LUNG-RADS 4B: highly suspicious (>15 mm solid); PET or biopsy; LUNG-RADS 4X: very suspicious + additional feature; diagnostic workup; SMOKING CESSATION INTEGRATION: SCREENING OPPORTUNITY: ldct setting = teachable moment; NRT + varenicline + bupropion offer; SMOKING CESSATION REDUCES CANCER RISK; 5As APPROACH; PULMONARY NODULE MANAGEMENT: FLEISCHNER SOCIETY GUIDELINES for incidentally found nodules (not screening context); SOLID NODULE <6 mm: no follow-up recommended (low risk); 6-8 mm: CT 6-12 months; >8 mm: CT 3 months or PET or biopsy; SUBSOLID NODULE: different guidelines; ground glass vs. part-solid; HIGH-RISK FEATURES: spiculated; irregular; upper lobe; upper lobe location; smoker; FDG uptake; SCREENING CESSATION: age >80 or stopped smoking >=15 years ago or limited life expectancy or cannot tolerate curative therapy | `text` |  |  |  |
| Cancer Screening — Breast, Colon, Lung, Cervical, Prostate | Lung, Cervical, and Prostate Screening | `cervical_prostate` | Cervical Cytology + HPV Co-Testing Schedule and PSA Shared Decision-Making | `select` |  |  |  |

### Chronic Pain Management — `family_medicine_chronic_pain_management_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Chronic Pain — Assessment, Non-Opioid Adjuncts, Opioid Safety, and CDC 2022 | Pain Assessment and Non-Opioid Therapy | `pain_overview` | Biopsychosocial Model (Biological + Psychological Catastrophizing/Fear-Avoidance/Depression + Social), Pain Types (Nociceptive/Neuropathic/Nociplastic/Mixed), PEG Scale, Central Sensitization, and Functional Goals Over Pain Scores (CHRONIC PAIN: persisting >3 months; 20-25% US adults; BIOPSYCHOSOCIAL MODEL: BIOLOGICAL (tissue/nerve); PSYCHOLOGICAL (catastrophizing; fear-avoidance; depression; anxiety; PTSD; Pain Catastrophizing Scale); SOCIAL (work disability; litigation; isolation); PAIN TYPES: NOCICEPTIVE (somatic: localized; visceral: diffuse); NEUROPATHIC (burning; shooting; allodynia; hyperalgesia; DPN; PHN; post-stroke; radiculopathy); NOCIPLASTIC (altered nociception without clear damage; fibromyalgia; IBS; central sensitization); MIXED (most common; low back pain); CENTRAL SENSITIZATION: widespread pain; allodynia; pain out of proportion; ASSESSMENT: PEG (Pain intensity; Enjoyment; General activity; 3-item functional tool); BPI; painDETECT (neuropathic component); PHQ-9 + GAD-7; AUDIT-C; ORT (Opioid Risk Tool): 0-7 low; 8-11 moderate; >=12 high; GOALS: FUNCTIONAL not pain-free; 30% reduction = clinically meaningful; MULTIMODAL: PT; CBT (most evidence); ACT; MBSR; occupational therapy; interdisciplinary pain program (IPP) for complex cases) | `text` |  |  |  |
| Chronic Pain — Assessment, Non-Opioid Adjuncts, Opioid Safety, and CDC 2022 | Pain Assessment and Non-Opioid Therapy | `pain_adj` | Non-Opioid Adjuncts: Duloxetine 60 mg SNRI (FDA DPN/Fibromyalgia/MSK), Amitriptyline TCA 25-75 mg QHS NNT 3-4, Gabapentin 1800-3600 mg/day or Pregabalin Schedule V, Topical Lidocaine 5% Patch (FDA PHN), Capsaicin 8% Qutenza 60-min Application 3-Month Relief | `select` |  |  |  |
| Chronic Pain — Assessment, Non-Opioid Adjuncts, Opioid Safety, and CDC 2022 | Opioid Safety and CDC 2022 Guidelines | `pain_cdc` | CDC 2022 Opioid Guidelines: Non-Opioid Preferred, IR Before ER/LA, Start Low Go Slow, Reassess 1-4 Weeks, PDMP Before Each Rx, Baseline UDS, Naloxone Co-Prescribe >=50 MME or CNS Depressants, Avoid Opioid+Benzo Combination, Slow Taper 10%/Week Avoid Abrupt Stop (CDC 2022 CLINICAL PRACTICE GUIDELINE: REPLACES 2016 (less rigid; more individualized); KEY: NONOPIOID PREFERRED for subacute + chronic pain; DISCUSS benefits vs. risks before starting; IR OPIOIDS FIRST: not ER/LA for opioid-naive; LOWEST EFFECTIVE DOSE; START LOW; REASSESS 1-4 WEEKS: pain + function + side effects + adherence; DOSE THRESHOLDS: >=50 MME/day: reassess; consider NALOXONE; >=90 MME/day: justify + document; consider specialist referral (NOT an absolute cap); SAFETY MONITORING: PDMP: check EACH prescription (state databases); UDS: baseline; random; verify opioid present + detect illicit; PILL COUNTS high-risk; MEDICATION AGREEMENTS; CO-PRESCRIBE NALOXONE: >=50 MME/day; concurrent CNS depressants; AVOID OPIOID+BENZODIAZEPINE (synergistic respiratory depression; highest OD risk); TAPER: SLOW 10% per WEEK or slower; AVOID ABRUPT DISCONTINUATION (withdrawal; increased suicide risk); SPECIAL POPULATIONS: ELDERLY (fall/fracture risk); RENAL/HEPATIC (accumulation); PREGNANCY (methadone or buprenorphine preferred; NOT abrupt stop); TRAMADOL: underappreciated risks (serotonin syndrome; seizures; CYP interactions); Schedule IV; ABUSE-DETERRENT FORMULATIONS: crush-resistant; unproven reduction in OUD) | `text` |  |  |  |
| Chronic Pain — Assessment, Non-Opioid Adjuncts, Opioid Safety, and CDC 2022 | Opioid Safety and CDC 2022 Guidelines | `pain_bupe` | Buprenorphine for Chronic Pain: Partial Mu-Agonist Ceiling Effect Respiratory Depression, Belbuca Buccal Film 75-900 mcg Q12h (FDA Chronic Pain), Butrans 7-Day Patch 5-20 mcg/h, No X-Waiver Since Jan 2023, Precipitated Withdrawal Risk When Rotating from Full Agonist | `select` |  |  |  |

### Diabetes Prevention / Prediabetes — `family_medicine_diabetes_prevention_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Prediabetes — DPP, Metformin, GLP-1, and Screening Cascade | Prediabetes Definition and Risk Identification | `prediab_dx` | Prediabetes Criteria and Progression Risk (PREDIABETES DEFINITIONS (ADA): IMPAIRED FASTING GLUCOSE (IFG): FPG 100-125 mg/dL; IMPAIRED GLUCOSE TOLERANCE (IGT): 2h PG 140-199 mg/dL on OGTT; HbA1c: 5.7-6.4% (ADA); 6.0-6.4% (AACE — more selective); PREVALENCE: 35% US adults (88 million); PROGRESSION TO T2DM: ~5-10%/year; RISK FACTORS FOR PROGRESSION: high-normal IFG/IGT (FPG 110-125; HbA1c 6.0-6.4%); high BMI; young age (<60 at diagnosis); family history T2DM; prior GDM; SCREENING INDICATIONS (ADA): overweight/obese + any risk factor; OR age >=35 (repeat Q3 years if normal); RISK FACTORS: family history first-degree; race/ethnicity (AA, Hispanic, Asian, Pacific Islander, Native American); prior GDM; HTN; HDL <35 + TG >250; PCOS; physical inactivity; CVD history; FINDRISC SCORE: Finland Diabetes Risk Score; DIABETES RISK CALCULATOR: ADA online tool; OGTT INDICATIONS: HbA1c 5.7-6.0% (intermediate; need OGTT confirmation); post-GDM follow-up; acromegaly; hemoglobinopathy (unreliable HbA1c); hemolytic anemia; METABOLIC SYNDROME OVERLAP: abdominal obesity + HTN + dyslipidemia + IFG/IGT; METABOLIC SYNDROME TREATMENT: lifestyle; ADDRESS ALL COMPONENTS; PREDIABETES + ASCVD risk: STATIN for CV risk reduction; LOW-DOSE ASPIRIN: primary prevention only if 10-yr risk >10%; COMPLICATION RISK IN PREDIABETES: neuropathy (small fiber); nephropathy (microalbuminuria); retinopathy (beginning); CVD risk intermediate | `text` |  |  |  |
| Prediabetes — DPP, Metformin, GLP-1, and Screening Cascade | Prediabetes Definition and Risk Identification | `screening` | High-Risk Populations and Screening Frequency | `select` |  |  |  |
| Prediabetes — DPP, Metformin, GLP-1, and Screening Cascade | Diabetes Prevention Interventions | `dpp` | Diabetes Prevention Program (DPP) and Lifestyle Intervention (DPP (DIABETES PREVENTION PROGRAM): LANDMARK TRIAL: lifestyle intervention vs. metformin vs. placebo; LIFESTYLE INTERVENTION: 58% reduction in T2DM incidence vs. placebo; METFORMIN: 31% reduction; LIFESTYLE SUPERIOR to metformin (especially age >=60); GOALS: >=7% weight loss (10 lb for 150-lb person = 10.5% body wt); >=150 min/week moderate physical activity (brisk walking); LOW-FAT DIET; STRUCTURED: 16-session core curriculum + monthly maintenance; NATIONAL DPP (CDC): community-based DPP; CMS coverage (2018) for Medicare; COACHES: trained lifestyle coaches; group or individual; DIGITAL DPP: app-based; CDC-recognized; insurance-covered; SUSTAINED BENEFIT: DPPOS (Diabetes Prevention Program Outcomes Study): 15-year follow-up: lifestyle 34% reduction vs. placebo; IMPLEMENTATION: refer all prediabetes patients to National DPP or recognized program; PHYSICAL ACTIVITY ALONE: 150-300 min/week aerobic (moderate intensity) + 2-3x/week resistance training; combined superior to aerobic alone; WEIGHT LOSS: 5-7% body weight = significant T2DM risk reduction; 15%+ (pharmacologic or bariatric): much greater reduction; MEDITERRANEAN DIET: supports prediabetes prevention; WHOLE FOODS: fruits, vegetables, whole grains, legumes, nuts; DASH DIET: blood pressure + T2DM prevention; ALCOHOL: moderate (if consumed): not protective for DM; SLEEP: poor sleep + OSA = insulin resistance; treat OSA; optimize sleep hygiene; STRESS REDUCTION: cortisol-induced hyperglycemia; mindfulness; CBT | `text` |  |  |  |
| Prediabetes — DPP, Metformin, GLP-1, and Screening Cascade | Diabetes Prevention Interventions | `metformin_glp1_prev` | Metformin, GLP-1 Agonists, and Bariatric for Prevention | `select` |  |  |  |

### Preventive Wellness Visit — `family_medicine_preventive_wellness_cf`

Screen: 1 page(s) · 3 section(s) · 7 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Adult Preventive Health and Wellness Visit (USPSTF) | Vital Signs and Anthropometrics | `bp_screen` | Blood Pressure Screening (USPSTF A) | `select` |  |  |  |
| Adult Preventive Health and Wellness Visit (USPSTF) | Vital Signs and Anthropometrics | `bmi` | BMI (kg/m2; USPSTF B: screen adults for obesity; BMI ≥30 = obese; refer to intensive multicomponent behavioral intervention ≥12 sessions/year; pharmacologic options: semaglutide (Wegovy) or tirzepatide (Zepbound) for BMI ≥30 or ≥27 + comorbidity; bariatric surgery BMI ≥35 + comorbidity or ≥40) | `number` |  |  |  |
| Adult Preventive Health and Wellness Visit (USPSTF) | Cancer Screening (USPSTF) | `colon_screen` | Colorectal Cancer Screening (USPSTF A) | `select` |  |  |  |
| Adult Preventive Health and Wellness Visit (USPSTF) | Cancer Screening (USPSTF) | `breast_screen` | Breast Cancer Screening | `select` |  |  |  |
| Adult Preventive Health and Wellness Visit (USPSTF) | Cancer Screening (USPSTF) | `cervical_screen` | Cervical Cancer Screening (USPSTF A) | `select` |  |  |  |
| Adult Preventive Health and Wellness Visit (USPSTF) | Immunizations and Counseling | `vaccines` | Immunization Review (annual influenza; COVID updated vaccine; Tdap once then Td Q10 years; RSV (Abrysvo/Mresvia) for 60+ or pregnant 32-36w; pneumococcal: PCV20 or PCV15 + PPSV23 for 65+; zoster (Shingrix) RZV 2-dose at 50+; HPV through 26 (shared decision 27-45); hepatitis B: catch-up through 59, offer 60+ (Heplisav-B 2-dose preferred adult); hepatitis A: travelers or chronic liver disease) | `textarea` |  |  |  |
| Adult Preventive Health and Wellness Visit (USPSTF) | Immunizations and Counseling | `behavioral_counseling` | Behavioral Counseling Priorities (tobacco: USPSTF A cessation counseling + pharmacotherapy (NRT + varenicline + bupropion); alcohol: AUDIT-C screen; brief intervention if positive; physical activity: ≥150 min/week moderate + 2 muscle-strengthening days; diet: Mediterranean or DASH; stress management; firearm storage if firearms in home; fall prevention age 65+: exercise programs + vitamin D) | `textarea` |  |  |  |

### Smoking Cessation — `family_medicine_smoking_cessation_depth_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Smoking Cessation — Assessment, Pharmacotherapy, and Counseling | Smoking Assessment and Readiness | `sc_f1` | Smoking Cessation 5A Model: Ask (All Patients Every Visit), Advise (Clear Strong Personalized Stop Advice), Assess (Readiness to Quit), Assist (Set Quit Date + Pharmacotherapy + Counseling), Arrange (Follow-Up Within First Week), USPSTF Grade A Counseling and Medication, and Fagerström Test for Nicotine Dependence (5A MODEL: 1) ASK: tobacco use every patient every visit; vital sign; electronic prompts; 2) ADVISE: clear strong personalized message; "quitting smoking is the most important thing you can do for your health"; 3) ASSESS: readiness to quit; STAGES OF CHANGE: precontemplation (not thinking); contemplation (considering); preparation (ready to quit in 30 days); action; maintenance; 4) ASSIST: SET QUIT DATE; PHARMACOTHERAPY; COUNSELING; problem-solving; social support; MOTIVATIONAL INTERVIEWING for precontemplators; 5) ARRANGE: follow-up call/visit within 1 week after quit date; QUITLINE: 1-800-QUIT-NOW; FAGERSTROM NICOTINE DEPENDENCE: cigarettes per day; time to first cigarette (<30 min = high dependence); high score predicts greater benefit from NRT; PACK-YEAR HISTORY: packs/day x years; lung cancer screening criteria; BRIEF COUNSELING: even 3 minutes increases cessation rates) | `text` |  |  |  |
| Smoking Cessation — Assessment, Pharmacotherapy, and Counseling | Smoking Assessment and Readiness | `sc_f2` | Pharmacotherapy Efficacy Comparison: Varenicline Superior to NRT and Bupropion (Abstinence Rate 33% vs. 23% NRT), Combination NRT (Patch Plus Short-Acting) Better Than Single NRT, Bupropion SR 150 mg BID Antidepressant Mechanism, Combination Varenicline Plus NRT Patch, and Cytisine Low-Cost Alkaloid Alternative | `select` |  |  |  |
| Smoking Cessation — Assessment, Pharmacotherapy, and Counseling | Pharmacotherapy Details and Counseling | `sc_f3` | Varenicline Champix/Chantix 0.5 mg QD x3 Days then 0.5 mg BID x4 Days then 1 mg BID (Partial Nicotinic Agonist; Reduces Craving and Withdrawal; Blocks Nicotine Reward); NRT Forms: Patch 7-14-21 mg 24h, Gum 2-4 mg PRN Chewed-Parked, Lozenge 2-4 mg, Inhaler, Nasal Spray; Bupropion SR 150 mg QD x3 Days then 150 mg BID Started 1-2 Weeks Before Quit Date (PHARMACOTHERAPY DETAILS: VARENICLINE: DOSE: 0.5 mg QD x3 days; 0.5 mg BID x4 days; 1 mg BID x12 weeks; START 1-2 weeks before quit date; MECHANISM: partial agonist at alpha4-beta2 nicotinic acetylcholine receptor; reduces withdrawal + cravings + blocks nicotine reward; SIDE EFFECTS: nausea (take with food; water; largest meal); insomnia; vivid dreams; DURATION: 12 weeks; may extend to 24 weeks; VARENICLINE + DEPRESSION: monitor; black box removed 2016; NRT NICOTINE PATCH: 21 mg 24h (>10 cigarettes/day); 14 mg; 7 mg; 6-12 weeks; rotate sites; avoid cutting; NRT GUM: 4 mg (>25 cig/day); 2 mg; chew-and-park technique (bite; park between cheek/gum; repeat); acidic beverages reduce absorption; NRT LOZENGE: similar to gum; dissolve in mouth; NRT NASAL SPRAY: fastest delivery; NRT INHALER: mimics smoking behavior; BUPROPION: 150 mg QD x3 days then BID; START 1-2 WEEKS BEFORE QUIT DATE; seizure threshold; CONTRAINDICATION: seizure disorder; eating disorder; MAOI) | `text` |  |  |  |
| Smoking Cessation — Assessment, Pharmacotherapy, and Counseling | Pharmacotherapy Details and Counseling | `sc_f4` | Smoking Cessation Counseling and E-Cigarettes: Behavioral Counseling Plus Pharmacotherapy Doubles 1-Year Abstinence Rate, Quitline 1-800-QUIT-NOW, Problem-Solving Triggers and Coping, Social Support, Electronic Cigarettes Not FDA-Approved for Cessation (Harm Reduction Role Debated) | `select` |  |  |  |

## Gynecologic Oncology

### BRCA / RRSO — `gynecologic_oncology_brca_rrso_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hereditary Gynecologic Cancer Risk and Risk-Reducing Surgery | Genetic Risk Assessment | `gene` | Pathogenic Gene Variant | `select` |  |  |  |
| Hereditary Gynecologic Cancer Risk and Risk-Reducing Surgery | Genetic Risk Assessment | `rrso_decision` | RRSO Decision / Counseling | `select` |  |  |  |
| Hereditary Gynecologic Cancer Risk and Risk-Reducing Surgery | Risk Reduction for BRCA Carriers with Ovarian Cancer | `parp_maintenance` | PARP Inhibitor Maintenance (olaparib 2 years for BRCA1/2 germline after first-line platinum response — SOLO-1: 5-yr PFS 48% vs 21%; discuss MDS/AML risk <1% but screen CBC q3 months; discontinue for PD or 2 years; re-challenge data emerging) | `textarea` |  |  |  |
| Hereditary Gynecologic Cancer Risk and Risk-Reducing Surgery | Risk Reduction for BRCA Carriers with Ovarian Cancer | `family_cascade` | Family Cascade Testing (first-degree relatives — 50% transmission risk for autosomal dominant; referral to genetic counseling; minor testing guidance; federal GINA protections) | `textarea` |  |  |  |

### Cervical Cancer — `gynecologic_oncology_cervical_cancer_cf`

Screen: 1 page(s) · 2 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Cervical Cancer Assessment | FIGO 2018 Clinical Staging | `histology` | Histology | `select` |  |  |  |
| Cervical Cancer Assessment | FIGO 2018 Clinical Staging | `figo_stage` | FIGO 2018 Stage | `select` |  |  |  |
| Cervical Cancer Assessment | FIGO 2018 Clinical Staging | `hpv_status` | HPV Status | `select` |  |  |  |
| Cervical Cancer Assessment | Fertility Preservation and Treatment | `fertility_desired` | Fertility Preservation Desired | `select` |  |  |  |
| Cervical Cancer Assessment | Fertility Preservation and Treatment | `fertility_approach` | Fertility-Sparing Approach (if stage IA1-IB1 <2 cm) | `select` |  |  |  |

### Endometrial Cancer — `gynecologic_oncology_endometrial_cancer_cf`

Screen: 1 page(s) · 2 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Endometrial Cancer Assessment and Molecular Classification | Molecular Classification (TCGA/ProMisE) | `molecular_group` | TCGA Molecular Group | `select` |  |  |  |
| Endometrial Cancer Assessment and Molecular Classification | Molecular Classification (TCGA/ProMisE) | `er_pr` | ER/PR Status | `select` |  |  |  |
| Endometrial Cancer Assessment and Molecular Classification | Molecular Classification (TCGA/ProMisE) | `her2` | HER2 Status (serous/clear cell) | `select` |  |  |  |
| Endometrial Cancer Assessment and Molecular Classification | FIGO 2023 Staging and Treatment | `figo_stage` | FIGO 2023 Stage | `select` |  |  |  |
| Endometrial Cancer Assessment and Molecular Classification | FIGO 2023 Staging and Treatment | `surgical_approach` | Surgical Approach | `select` |  |  |  |

### Ovarian Cancer — `gynecologic_oncology_ovarian_cancer_cf`

Screen: 1 page(s) · 2 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Ovarian Cancer Assessment | Diagnosis and Staging (FIGO 2023) | `histology` | Histologic Subtype | `select` |  |  |  |
| Ovarian Cancer Assessment | Diagnosis and Staging (FIGO 2023) | `figo_stage` | FIGO Stage | `select` |  |  |  |
| Ovarian Cancer Assessment | Diagnosis and Staging (FIGO 2023) | `brca_status` | BRCA Status and HRD | `select` |  |  |  |
| Ovarian Cancer Assessment | Treatment Plan | `surgery` | Surgical Approach | `select` |  |  |  |
| Ovarian Cancer Assessment | Treatment Plan | `maintenance` | Maintenance Therapy | `select` |  |  |  |

### Ovarian Cancer (PARP Inhibitors) — `gynecology_ovarian_cancer_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Ovarian Cancer — Staging, Chemotherapy, and Maintenance | Diagnosis and Surgical Staging | `workup` | Ovarian Cancer Workup (CA-125: elevated in 80% of epithelial ovarian cancer (EOC); elevated in endometriosis, fibroids, pelvic inflammatory disease, liver disease (non-specific); HE4 (human epididymis 4) + CA-125 ROMA (Risk of Ovarian Malignancy Algorithm): improves specificity; CT chest/abdomen/pelvis: staging + operability assessment; diagnostic laparoscopy for initial assessment; TVUS: complex adnexal mass (IOTA classification: M-rules vs. B-rules; LR1-5); histology: serous (70%; high-grade serous most common, BRCA1/2 association); endometrioid; clear cell (ARID1A mutation, poor chemo response); mucinous; carcinosarcoma; germline testing: ALL ovarian cancer patients (NCCN 2024: germline BRCA1/2 + MMR + other HRD genes) | `text` |  |  |  |
| Ovarian Cancer — Staging, Chemotherapy, and Maintenance | Diagnosis and Surgical Staging | `surgical_staging` | FIGO 2023 Surgical Staging | `select` |  |  |  |
| Ovarian Cancer — Staging, Chemotherapy, and Maintenance | Chemotherapy and PARP Inhibitor Maintenance | `carboplatin` | Carboplatin-Paclitaxel Protocol (carboplatin AUC 5-6 + paclitaxel 175 mg/m2 Q3W x 6 cycles; AUC calculated by Calvert formula: dose = AUC x (GFR + 25); GFR by Cockcroft-Gault or measured CrCl; bevacizumab: GOG-218/ICON7: add bevacizumab 15 mg/kg Q3W x 5-6 cycles then maintenance Q3W x 16-22 cycles; bevacizumab benefit: PFS only, minimal OS benefit; hypertension (38%), proteinuria, fistula risk; add bev for: IV or III with residual disease >1 cm; PARP inhibitors REPLACING bev as maintenance in BRCA/HRD patients; olaparib + bevacizumab (PAOLA-1): HRD+ and bevacizumab eligible) | `text` |  |  |  |
| Ovarian Cancer — Staging, Chemotherapy, and Maintenance | Chemotherapy and PARP Inhibitor Maintenance | `parp_maintenance` | PARP Inhibitor Maintenance Therapy | `select` |  |  |  |

### Vulvar / Vaginal Cancer — `gynecologic_oncology_vulvar_cancer_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Vulvar and Vaginal Cancer Assessment | Vulvar Cancer | `figo_vulvar` | FIGO Stage (Vulvar) | `select` |  |  |  |
| Vulvar and Vaginal Cancer Assessment | Vulvar Cancer | `slnb` | Sentinel Lymph Node Biopsy (Tc-99m ± blue dye; tumor ≤4 cm, not involving midline for ipsilateral SLNB; GROINSS-V-II data — groin RT if SLN+) | `text` |  |  |  |
| Vulvar and Vaginal Cancer Assessment | Vaginal Cancer | `figo_vaginal` | FIGO Stage (Vaginal) | `select` |  |  |  |
| Vulvar and Vaginal Cancer Assessment | Vaginal Cancer | `histology_vaginal` | Vaginal Histology | `select` |  |  |  |

## Interventional Cardiology

### EP Ablation Eval — `interventional_cardiology_ep_ablation_cf`

Screen: 1 page(s) · 3 section(s) · 7 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Cardiac Ablation Evaluation | Arrhythmia Characterization | `arrhythmia_type` | Target Arrhythmia | `select` |  |  |  |
| Cardiac Ablation Evaluation | Arrhythmia Characterization | `prior_therapy` | Prior Antiarrhythmic Drugs Tried and Failed (class I-IV; document drug, dose, duration, reason for discontinuation) | `textarea` |  |  |  |
| Cardiac Ablation Evaluation | Pre-Ablation Workup | `cardiac_imaging` | Cardiac Structural Evaluation | `select` |  |  |  |
| Cardiac Ablation Evaluation | Pre-Ablation Workup | `ct_laa` | CT cardiac / CT chest (PV anatomy, PV ostia size for CPVI sizing; LAA thrombus exclusion — TEE preferred for LAA thrombus) | `checkbox` |  |  |  |
| Cardiac Ablation Evaluation | Pre-Ablation Workup | `anticoagulation` | Anticoagulation Plan (AF ablation: continue therapeutic OAC through procedure — AXAFA: uninterrupted OAC reduces thromboembolic events; DOAC last dose 12-24h pre-procedure or skip morning dose per protocol) | `text` |  |  |  |
| Cardiac Ablation Evaluation | Post-Ablation Management | `blanking_period` | Blanking Period (3 months after AF ablation — arrhythmia recurrences in this period do not predict failure; continue antiarrhythmics during blanking) | `text` |  |  |  |
| Cardiac Ablation Evaluation | Post-Ablation Management | `monitor` | Rhythm Monitoring Plan | `select` |  |  |  |

### ICD / CRT Device — `interventional_cardiology_icd_crt_cf`

Screen: 1 page(s) · 3 section(s) · 8 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| ICD and CRT Device Management | Device Indication | `device_type` | Device Type | `select` |  |  |  |
| ICD and CRT Device Management | Device Indication | `primary_prevention` | Primary vs. Secondary Prevention | `select` |  |  |  |
| ICD and CRT Device Management | CRT Criteria | `lvef_for_crt` | LVEF (CRT indicated: <=35%) | `number` |  |  |  |
| ICD and CRT Device Management | CRT Criteria | `qrs_duration` | QRS Duration (ms; CRT most effective: LBBB >150 ms; LBBB 120-149 ms reasonable; non-LBBB benefit uncertain) | `number` |  |  |  |
| ICD and CRT Device Management | CRT Criteria | `qrs_morphology` | QRS Morphology | `select` |  |  |  |
| ICD and CRT Device Management | Device Interrogation / Follow-Up | `last_therapy` | Last Device Therapy (ATP or shock — date, arrhythmia type, appropriateness — inappropriate for SVT requires therapy adjustment) | `text` |  |  |  |
| ICD and CRT Device Management | Device Interrogation / Follow-Up | `battery_status` | Battery Status | `select` |  |  |  |
| ICD and CRT Device Management | Device Interrogation / Follow-Up | `sensing_threshold` | Lead Sensing and Threshold (sensing >2x programmed, threshold <2x output = acceptable lead function; lead impedance in range) | `text` |  |  |  |

### PCI Procedure — `interventional_cardiology_pci_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| PCI — Percutaneous Coronary Intervention | Indication and Lesion Assessment | `indication` | PCI Indication | `select` |  |  |  |
| PCI — Percutaneous Coronary Intervention | Indication and Lesion Assessment | `vessel` | Target Vessel | `select` |  |  |  |
| PCI — Percutaneous Coronary Intervention | Indication and Lesion Assessment | `lesion_complexity` | Lesion Complexity (ACC/AHA Classification) | `select` |  |  |  |
| PCI — Percutaneous Coronary Intervention | Indication and Lesion Assessment | `ffr` | FFR / iFR (fractional flow reserve <0.80 = ischemia; iFR <0.89 = ischemia; if in-lab physiology performed) | `text` |  |  |  |
| PCI — Percutaneous Coronary Intervention | Procedure Details | `access` | Vascular Access | `select` |  |  |  |
| PCI — Percutaneous Coronary Intervention | Procedure Details | `stent_type` | Stent Type | `select` |  |  |  |
| PCI — Percutaneous Coronary Intervention | Procedure Details | `anticoagulation` | Procedural Anticoagulation (UFH, bivalirudin for HIT, enoxaparin; activated clotting time ACT target 250-300s with UFH) | `text` |  |  |  |
| PCI — Percutaneous Coronary Intervention | Post-PCI Orders | `dapt` | DAPT Plan (Dual Antiplatelet Therapy) | `select` |  |  |  |
| PCI — Percutaneous Coronary Intervention | Post-PCI Orders | `statin` | High-intensity statin started or continued (atorvastatin 40-80 mg or rosuvastatin 20-40 mg; LDL target <70 mg/dL) | `checkbox` |  |  |  |

### Structural Heart — `interventional_cardiology_structural_cf`

Screen: 1 page(s) · 3 section(s) · 7 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Structural Heart Disease Evaluation | Mitral Regurgitation / MitraClip | `mr_etiology` | MR Etiology | `select` |  |  |  |
| Structural Heart Disease Evaluation | Mitral Regurgitation / MitraClip | `mr_severity` | MR Severity | `select` |  |  |  |
| Structural Heart Disease Evaluation | Mitral Regurgitation / MitraClip | `teer_eligibility` | TEER eligibility confirmed (TEE anatomy: A2/P2 coaptation gap <10mm; leaflet mobility; no calcification in grasping zone; no SAM risk for degenerative MR) | `checkbox` |  |  |  |
| Structural Heart Disease Evaluation | Left Atrial Appendage Occlusion (LAAO) | `laao_indication` | LAAO Indication (AF with non-valvular etiology + CHA2DS2-VASc >=2 + contraindication to long-term OAC — WATCHMAN device FDA approved 2015) | `text` |  |  |  |
| Structural Heart Disease Evaluation | Left Atrial Appendage Occlusion (LAAO) | `cha2ds2_vasc` | CHA2DS2-VASc Score (2+ in male, 3+ in female = anticoagulation or LAAO indicated) | `number` |  |  |  |
| Structural Heart Disease Evaluation | Left Atrial Appendage Occlusion (LAAO) | `oac_contraindication` | OAC Contraindication (prior major bleed, high fall risk, patient preference, compliance inability — document for device justification) | `textarea` |  |  |  |
| Structural Heart Disease Evaluation | ASD / PFO Closure | `indication` | ASD / PFO Closure Indication | `select` |  |  |  |

### Structural Heart (TAVR/MitraClip) — `interventional_cardiology_structural_heart_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Structural Heart Disease — TAVR, MitraClip, and Watchman | TAVR / TAVI Patient Selection | `tavr_criteria` | TAVR Indications and Risk Stratification | `select` |  |  |  |
| Structural Heart Disease — TAVR, MitraClip, and Watchman | TAVR / TAVI Patient Selection | `tavr_complications` | TAVR Complications Management (paravalvular leak (PVL): trace-mild acceptable; moderate-severe PVL: higher mortality — post-dilation; pacemaker: LBBB + high-degree block (predict pre-TAVR: HV interval, PR interval, RBBB at baseline; early PPM implant if complete heart block); stroke: 2-3% (30-day); embolic cerebral protection (Claret Sentinel): filters debris; bleeding: vascular access site — ACUITY trial: radial access; coronary access after TAVR (BASILICA procedure for high HALT risk); TEE/TTE guidance; heart team weekly planning) | `text` |  |  |  |
| Structural Heart Disease — TAVR, MitraClip, and Watchman | MitraClip and Watchman | `mitraclip` | MitraClip (TEER) Indications | `select` |  |  |  |

### TAVR Evaluation — `interventional_cardiology_tavr_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| TAVR (Transcatheter Aortic Valve Replacement) Evaluation | Aortic Stenosis Severity | `as_severity` | AS Severity (ACC/AHA Grading) | `select` |  |  |  |
| TAVR (Transcatheter Aortic Valve Replacement) Evaluation | Aortic Stenosis Severity | `symptoms` | Symptoms (SAD Triad — median survival without intervention) | `select` |  |  |  |
| TAVR (Transcatheter Aortic Valve Replacement) Evaluation | Aortic Stenosis Severity | `lvef` | LVEF % (low-flow low-gradient AS if AVA <1 cm2 + EF <50%; dobutamine stress echo to confirm true severe AS) | `number` |  |  |  |
| TAVR (Transcatheter Aortic Valve Replacement) Evaluation | Surgical Risk Assessment | `sts_score` | STS PROM Score (% 30-day mortality risk; <4% = low risk; 4-8% = intermediate; >8% = high risk) | `number` |  |  |  |
| TAVR (Transcatheter Aortic Valve Replacement) Evaluation | Surgical Risk Assessment | `frailty_assessment` | Frailty assessment (Fried phenotype, CFS, 5-meter walk test, grip strength — impacts TAVR outcomes independently of STS) | `checkbox` |  |  |  |
| TAVR (Transcatheter Aortic Valve Replacement) Evaluation | Surgical Risk Assessment | `annulus_anatomy` | CT Cardiac Anatomy (annulus diameter, aortic root, valve calcification, vascular access — CTA chest/abdomen/pelvis mandatory for TAVR planning) | `text` |  |  |  |
| TAVR (Transcatheter Aortic Valve Replacement) Evaluation | Valve and Access Strategy | `tavr_or_savr` | TAVR vs. SAVR Decision (Heart Team) | `select` |  |  |  |
| TAVR (Transcatheter Aortic Valve Replacement) Evaluation | Valve and Access Strategy | `access` | Access Route | `select` |  |  |  |
| TAVR (Transcatheter Aortic Valve Replacement) Evaluation | Valve and Access Strategy | `post_tavr_anticoag` | Post-TAVR Antithrombotic Plan | `select` |  |  |  |

## Maternal-Fetal Medicine

### Hypertensive Disorders of Pregnancy — `maternal_fetal_medicine_hypertension_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hypertensive Disorders of Pregnancy Management | Classification | `hdp_type` | Hypertensive Disorder Type | `select` |  |  |  |
| Hypertensive Disorders of Pregnancy Management | Classification | `bp_current` | Current Blood Pressure (range in last 24h; confirm on two occasions 4h apart for diagnosis; avoid inpatient white-coat effect; ABPM may be useful) | `text` |  |  |  |
| Hypertensive Disorders of Pregnancy Management | Acute Management | `antihypertensive` | Acute Antihypertensive (SBP ≥160 or DBP ≥110) | `select` |  |  |  |
| Hypertensive Disorders of Pregnancy Management | Acute Management | `magnesium` | Magnesium Sulfate for Seizure Prophylaxis | `select` |  |  |  |

### L&D Progress Note — `labor_delivery_cf`

Screen: 1 page(s) · 4 section(s) · 16 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Intrapartum Progress Note | Labor Status | `stage` | Stage of Labor | `select` |  |  |  |
| Intrapartum Progress Note | Labor Status | `dilation` | Dilation (cm) | `number` |  |  |  |
| Intrapartum Progress Note | Labor Status | `effacement` | Effacement (%) | `number` |  |  |  |
| Intrapartum Progress Note | Labor Status | `station` | Station | `select` |  |  |  |
| Intrapartum Progress Note | Labor Status | `membrane_status` | Membrane Status | `select` |  |  |  |
| Intrapartum Progress Note | Labor Status | `fluid_color` | Amniotic Fluid Color (if ROM) | `select` |  |  |  |
| Intrapartum Progress Note | Fetal Heart Rate Monitoring | `baseline_fhr` | Baseline FHR (bpm — normal 110-160) | `number` |  |  |  |
| Intrapartum Progress Note | Fetal Heart Rate Monitoring | `variability` | Variability | `select` |  |  |  |
| Intrapartum Progress Note | Fetal Heart Rate Monitoring | `accelerations` | Accelerations | `select` |  |  |  |
| Intrapartum Progress Note | Fetal Heart Rate Monitoring | `decelerations` | Decelerations | `select` |  |  |  |
| Intrapartum Progress Note | Fetal Heart Rate Monitoring | `oxytocin_dose` | Oxytocin (mU/min — if running) | `text` |  |  |  |
| Intrapartum Progress Note | Pain Management | `pain_management` | Analgesia in Use | `select` |  |  |  |
| Intrapartum Progress Note | Pain Management | `epidural_level` | Epidural Level / Adequacy (if in place) | `text` |  |  |  |
| Intrapartum Progress Note | Intrapartum Plan | `labor_status_assessment` | Labor Progress Assessment (adequate progress, arrest criteria?) | `text` |  |  |  |
| Intrapartum Progress Note | Intrapartum Plan | `delivery_plan` | Anticipated Delivery Route | `select` |  |  |  |
| Intrapartum Progress Note | Intrapartum Plan | `notes` | Notes / Plan | `textarea` |  |  |  |

### MFM Consult — `mfm_consult_cf`

Screen: 1 page(s) · 4 section(s) · 15 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| MFM High-Risk OB Consultation | Obstetric History | `gravida_para` | Gravida / Para (G_P_A_L_ — pregnancies / term / preterm / ab / living) | `text` |  |  |  |
| MFM High-Risk OB Consultation | Obstetric History | `ga` | Gestational Age (weeks + days — EDD by LMP and first trimester US) | `text` |  |  |  |
| MFM High-Risk OB Consultation | Obstetric History | `prior_complications` | Prior Pregnancy Complications (PTB, preeclampsia, GDM, c-section, fetal anomalies, IUGR) | `textarea` |  |  |  |
| MFM High-Risk OB Consultation | Obstetric History | `current_medications` | Current Medications (prenatal vitamins, progesterone, heparin, aspirin — include folic acid dose) | `textarea` |  |  |  |
| MFM High-Risk OB Consultation | Referral Indication | `indication` | Primary Indication for MFM Consultation | `select` |  |  |  |
| MFM High-Risk OB Consultation | Referral Indication | `cervical_length` | Cervical Length by TVUS (mm — short <25mm = risk for PTB) | `number` |  |  |  |
| MFM High-Risk OB Consultation | Referral Indication | `bp` | BP (mmHg — preeclampsia: ≥140/90 on 2 readings 4h apart) | `text` |  |  |  |
| MFM High-Risk OB Consultation | Antenatal Surveillance | `growth_us` | Growth Ultrasound EFW (g or percentile — repeat every 3-4 weeks for IUGR) | `text` |  |  |  |
| MFM High-Risk OB Consultation | Antenatal Surveillance | `afv` | Amniotic Fluid Volume | `select` |  |  |  |
| MFM High-Risk OB Consultation | Antenatal Surveillance | `umbilical_doppler` | Umbilical Artery Doppler (IUGR surveillance) | `select` |  |  |  |
| MFM High-Risk OB Consultation | Antenatal Surveillance | `nst_bpp` | NST / BPP Results | `text` |  |  |  |
| MFM High-Risk OB Consultation | MFM Plan | `delivery_plan` | Delivery Plan (timing, mode, anesthesia, NICU notification) | `textarea` |  |  |  |
| MFM High-Risk OB Consultation | MFM Plan | `medications_initiated` | Medications Initiated or Modified (betamethasone, magnesium, aspirin, progesterone, labetalol) | `textarea` |  |  |  |
| MFM High-Risk OB Consultation | MFM Plan | `follow_up` | Follow-Up Frequency and Next Appointment | `text` |  |  |  |
| MFM High-Risk OB Consultation | MFM Plan | `notes` | Assessment and Plan | `textarea` |  |  |  |

### OB Triage — `obstetric_triage_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Obstetric Triage Assessment | Presenting Complaint | `chief_complaint` | Chief Complaint | `select` |  |  |  |
| Obstetric Triage Assessment | Presenting Complaint | `ga_at_visit` | Gestational Age at Presentation (weeks + days) | `text` |  |  |  |
| Obstetric Triage Assessment | Presenting Complaint | `fhr_on_monitor` | Fetal Heart Rate on Monitor (bpm — normal 110-160) | `text` |  |  |  |
| Obstetric Triage Assessment | Presenting Complaint | `contraction_frequency` | Contraction Frequency (if present — e.g., q5 minutes × 45 sec) | `text` |  |  |  |
| Obstetric Triage Assessment | Cervical Examination | `dilation` | Dilation (cm) | `number` |  |  |  |
| Obstetric Triage Assessment | Cervical Examination | `effacement` | Effacement (%) | `number` |  |  |  |
| Obstetric Triage Assessment | Cervical Examination | `station` | Station | `select` |  |  |  |
| Obstetric Triage Assessment | Cervical Examination | `presentation` | Fetal Presentation | `select` |  |  |  |
| Obstetric Triage Assessment | Cervical Examination | `rom_confirmed` | ROM confirmed (pooling / ferning / nitrazine positive / PROM test positive) | `checkbox` |  |  |  |
| Obstetric Triage Assessment | Triage Disposition | `disposition` | Disposition | `select` |  |  |  |
| Obstetric Triage Assessment | Triage Disposition | `category_fhm` | FHR Monitor Category | `select` |  |  |  |
| Obstetric Triage Assessment | Triage Disposition | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Preterm Birth Prevention — `maternal_fetal_medicine_preterm_cf`

Screen: 1 page(s) · 2 section(s) · 6 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Preterm Labor and Preterm Birth Prevention | Risk Assessment | `gestational_age` | Gestational Age (weeks+days) | `number` |  |  |  |
| Preterm Labor and Preterm Birth Prevention | Risk Assessment | `cervical_length` | Transvaginal Cervical Length (mm; <25 mm at 18-24 weeks = short cervix; <10 mm = cervical insufficiency; screening recommended in singletons with prior sPTB; universal screening controversial) | `number` |  |  |  |
| Preterm Labor and Preterm Birth Prevention | Risk Assessment | `ffn` | Fetal Fibronectin (fFN) at 22-34 weeks | `select` |  |  |  |
| Preterm Labor and Preterm Birth Prevention | Risk Assessment | `prior_ptb` | Prior Spontaneous Preterm Birth | `select` |  |  |  |
| Preterm Labor and Preterm Birth Prevention | Preterm Birth Prevention Interventions | `cerclage` | Cerclage (cervical cerclage) | `select` |  |  |  |
| Preterm Labor and Preterm Birth Prevention | Preterm Birth Prevention Interventions | `antenatal_corticosteroids` | Antenatal Corticosteroids (ACS) | `select` |  |  |  |

### Preterm Labor (MFM) — `maternal_fetal_preterm_labor_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Preterm Labor — Tocolysis, Steroids, and Magnesium | Preterm Labor Diagnosis and Risk Assessment | `ptl_diagnosis` | Preterm Labor Diagnosis (gestational age 20 0/7 to 36 6/7 weeks; regular uterine contractions PLUS cervical change: dilation >=2 cm or effacement >=80% OR cervical length <20 mm on TVUS; fetal fibronectin (fFN): if positive (>=50 ng/mL) in symptomatic women: high PPV for delivery within 7 days; if negative: high NPV (>99% will NOT deliver in 7 days — reassuring); PAMG-1 (Partosure): single positive value >5 pmol/L; preterm PROM: ROM before 37 weeks without labor; fluid pooling, ferning, nitrazine positive, AmnioSense/PAMG-1; PPROM management differs from PTL) | `text` |  |  |  |
| Preterm Labor — Tocolysis, Steroids, and Magnesium | Preterm Labor Diagnosis and Risk Assessment | `risk_factors` | Preterm Birth Risk Factors and Prevention | `select` |  |  |  |
| Preterm Labor — Tocolysis, Steroids, and Magnesium | Tocolysis and Antenatal Corticosteroids | `tocolysis` | Tocolytic Agents | `select` |  |  |  |
| Preterm Labor — Tocolysis, Steroids, and Magnesium | Tocolysis and Antenatal Corticosteroids | `corticosteroids` | Antenatal Corticosteroids (ACS) and Magnesium Neuroprotection (betamethasone 12 mg IM Q24h x 2 doses (preferred over dexamethasone for brain maturation); OR dexamethasone 6 mg Q12h x 4 doses; ACS window: 24 0/7 to 34 6/7 weeks; rescue course: if previous ACS >14 days ago at <34 weeks; late preterm (34-36 6/7): ALPS trial: single course ACS reduces RDS, surfactant use, CPAP — ACOG recommends for late preterm if not given previously; magnesium for neuroprotection (NOT tocolysis): 24-31 6/7 weeks within 24h of delivery; MagPie/BEAM: 4g IV bolus + 1-2 g/hr infusion; reduces severe CP (cerebral palsy) by 30%; monitor DTRs + UO + Mg levels) | `text` |  |  |  |

## Pain Management

### Chronic Pain — `chronic_pain_management_cf`

Screen: 1 page(s) · 3 section(s) · 19 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Chronic Pain Management Visit | Pain Assessment | `pain_location` | Primary Pain Location | `text` |  |  |  |
| Chronic Pain Management Visit | Pain Assessment | `pain_duration_months` | Duration of Chronic Pain (months) | `number` |  |  |  |
| Chronic Pain Management Visit | Pain Assessment | `pain_type` | Pain Mechanism | `select` |  |  |  |
| Chronic Pain Management Visit | Pain Assessment | `pain_score_avg` | Average Pain Score (0-10) | `number` |  |  |  |
| Chronic Pain Management Visit | Pain Assessment | `pain_score_worst` | Worst Pain Score (0-10) | `number` |  |  |  |
| Chronic Pain Management Visit | Pain Assessment | `function_score` | Function Interference (0-10; 10=unable to function) | `number` |  |  |  |
| Chronic Pain Management Visit | Pain Assessment | `opioid_risk_tool` | Opioid Risk Tool (ORT) Score | `number` |  |  |  |
| Chronic Pain Management Visit | Current Treatment | `nonopioid_analgesics` | Non-Opioid Analgesics / Adjuvants | `textarea` |  |  |  |
| Chronic Pain Management Visit | Current Treatment | `opioid_prescribed` | Opioid analgesic currently prescribed | `checkbox` |  |  |  |
| Chronic Pain Management Visit | Current Treatment | `opioid_mme` | Total Daily MME (if on opioid) | `number` |  |  |  |
| Chronic Pain Management Visit | Current Treatment | `uds_current` | Urine Drug Screen (UDS) obtained this visit | `checkbox` |  |  |  |
| Chronic Pain Management Visit | Current Treatment | `pdmp_checked` | PDMP checked this visit | `checkbox` |  |  |  |
| Chronic Pain Management Visit | Current Treatment | `pt_therapy` | Physical therapy / exercise program active | `checkbox` |  |  |  |
| Chronic Pain Management Visit | Current Treatment | `interventional` | Interventional procedures (injections, nerve block, SCS) in use or planned | `checkbox` |  |  |  |
| Chronic Pain Management Visit | Current Treatment | `behavioral_pain_management` | Pain psychology / CBT-pain therapy enrolled | `checkbox` |  |  |  |
| Chronic Pain Management Visit | Plan | `taper_plan` | Opioid taper / dose reduction planned | `checkbox` |  |  |  |
| Chronic Pain Management Visit | Plan | `naloxone` | Naloxone co-prescribed | `checkbox` |  |  |  |
| Chronic Pain Management Visit | Plan | `pain_contract` | Opioid treatment agreement on file and reviewed | `checkbox` |  |  |  |
| Chronic Pain Management Visit | Plan | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Chronic Pain — `pain_management_chronic_pain_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Chronic Pain Management | Assessment and Multimodal Therapy | `pain_f1` | Chronic Pain Assessment: BIOPSYCHOSOCIAL MODEL: Sensory (Nociceptive; Neuropathic; Nociplastic); Psychological (Depression; Anxiety; PTSD; Catastrophizing); Social (Work; Family; Insurance); TOOLS: NRS 0-10; PEG Scale (Pain; Enjoyment; General Activity); GAD-7; PHQ-9 Depression; ORT (Opioid Risk Tool; 0-3 Low; 4-7 Moderate; 8+ High Risk); PDMP Prescription Drug Monitoring Check All Opioid Starts; UDS Urine Drug Screen Baseline + Q3-6M; PAIN TYPES: NOCICEPTIVE (Somatic Arthritis; Visceral IBS); NEUROPATHIC (Burning; Shooting; Allodynia; DN4 Score); CENTRAL SENSITIZATION (Fibromyalgia; Wide Spread; Wind-Up; No Structural); WORKUP: MRI Spine If Red Flags (Fever; Weight Loss; Cancer Hx; Bowel-Bladder); EMG/NCS Radiculopathy; Bone Scan; X-Ray Baseline | `text` |  |  |  |
| Chronic Pain Management | Assessment and Multimodal Therapy | `pain_f2` | Pharmacotherapy and Interventions | `select` |  |  |  |

### Chronic Pain Eval — `pain_management_chronic_cf`

Screen: 1 page(s) · 4 section(s) · 21 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Chronic Pain Evaluation | Pain Assessment | `pain_location` | Pain Location(s) — body map description | `text` |  |  |  |
| Chronic Pain Evaluation | Pain Assessment | `pain_score_avg` | Average Pain Score (0-10 NRS — last week) | `number` |  |  |  |
| Chronic Pain Evaluation | Pain Assessment | `pain_score_worst` | Worst Pain Score (0-10 last week) | `number` |  |  |  |
| Chronic Pain Evaluation | Pain Assessment | `pain_score_best` | Best Pain Score (0-10 last week) | `number` |  |  |  |
| Chronic Pain Evaluation | Pain Assessment | `pain_character` | Pain Character | `select` |  |  |  |
| Chronic Pain Evaluation | Pain Assessment | `duration_months` | Duration (months — chronic: >3 months) | `number` |  |  |  |
| Chronic Pain Evaluation | Pain Assessment | `pain_interference` | Functional Interference (work, ADLs, sleep, mood, social activities) | `textarea` |  |  |  |
| Chronic Pain Evaluation | Prior Treatments | `prior_medications` | Prior Medications Tried (agent, dose, duration, reason stopped / inadequate) | `textarea` |  |  |  |
| Chronic Pain Evaluation | Prior Treatments | `prior_procedures` | Prior Procedures (injections, nerve blocks, spinal cord stimulator, surgery — results) | `textarea` |  |  |  |
| Chronic Pain Evaluation | Prior Treatments | `physical_therapy` | Physical therapy completed (course, benefit) | `checkbox` |  |  |  |
| Chronic Pain Evaluation | Prior Treatments | `psychology_pain` | Pain psychology / CBT for chronic pain engaged | `checkbox` |  |  |  |
| Chronic Pain Evaluation | Current Pain Medications | `current_opioid` | Current Opioid (name, dose, frequency, total MME/day — high-dose threshold >90 MME/day CDC) | `text` |  |  |  |
| Chronic Pain Evaluation | Current Pain Medications | `pdmp_checked` | PDMP (prescription drug monitoring program) checked today | `checkbox` |  |  |  |
| Chronic Pain Evaluation | Current Pain Medications | `uds_done` | Urine drug screen (UDS) completed (random monitoring per opioid agreement) | `checkbox` |  |  |  |
| Chronic Pain Evaluation | Current Pain Medications | `opioid_agreement_signed` | Patient opioid treatment agreement on file and reviewed | `checkbox` |  |  |  |
| Chronic Pain Evaluation | Current Pain Medications | `non_opioid_adjuncts` | Non-Opioid Adjuncts (NSAIDs, SNRIs, gabapentinoids, TCAs, topicals, muscle relaxants) | `textarea` |  |  |  |
| Chronic Pain Evaluation | Treatment Plan | `functional_goal` | Functional Goal (SMART — realistic, measurable improvement target) | `text` |  |  |  |
| Chronic Pain Evaluation | Treatment Plan | `procedure_planned` | Procedure Planned | `select` |  |  |  |
| Chronic Pain Evaluation | Treatment Plan | `opioid_taper` | Opioid taper initiated (high-dose, inadequate function, risk outweighs benefit) | `checkbox` |  |  |  |
| Chronic Pain Evaluation | Treatment Plan | `naloxone_prescribed` | Naloxone prescribed / reviewed (required at >50 MME/day per CDC guidelines) | `checkbox` |  |  |  |
| Chronic Pain Evaluation | Treatment Plan | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Opioid Risk (ORT) — `pain_opioid_risk_cf`

Screen: 1 page(s) · 2 section(s) · 11 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Opioid Risk Tool (ORT) | Opioid Risk Tool (Webster) | `family_substance_abuse` | Family History of Substance Abuse | `select` |  |  |  |
| Opioid Risk Tool (ORT) | Opioid Risk Tool (Webster) | `personal_substance_abuse` | Personal History of Substance Abuse | `select` |  |  |  |
| Opioid Risk Tool (ORT) | Opioid Risk Tool (Webster) | `age_16_45` | Age 16-45 | `select` |  |  |  |
| Opioid Risk Tool (ORT) | Opioid Risk Tool (Webster) | `history_preadolescent_abuse` | Preadolescent Sexual Abuse | `select` |  |  |  |
| Opioid Risk Tool (ORT) | Opioid Risk Tool (Webster) | `psych_history` | Psychological Disease History | `select` |  |  |  |
| Opioid Risk Tool (ORT) | Opioid Risk Tool (Webster) | `ort_total` | ORT Total Score (0-7 low risk; 8-11 moderate; ≥12 high risk) | `number` |  |  |  |
| Opioid Risk Tool (ORT) | Monitoring Plan Based on Risk | `risk_category` | ORT Risk Category | `select` |  |  |  |
| Opioid Risk Tool (ORT) | Monitoring Plan Based on Risk | `opioid_agreement` | Opioid treatment agreement reviewed and signed (CDC guidelines compliance) | `checkbox` |  |  |  |
| Opioid Risk Tool (ORT) | Monitoring Plan Based on Risk | `naloxone_rx` | Naloxone prescribed and patient/family trained (CDC: prescribe at ≥50 MME/day) | `checkbox` |  |  |  |
| Opioid Risk Tool (ORT) | Monitoring Plan Based on Risk | `mat_referral` | MAT (medication-assisted treatment) referral placed (buprenorphine / methadone if OUD suspected) | `checkbox` |  |  |  |
| Opioid Risk Tool (ORT) | Monitoring Plan Based on Risk | `notes` | Risk Stratification Summary and Plan | `textarea` |  |  |  |

### Pain Intervention — `pain_management_intervention_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pain Management Intervention | Pre-Procedure Assessment | `pain_score` | Current Pain Score (0-10) | `number` |  |  |  |
| Pain Management Intervention | Pre-Procedure Assessment | `pain_location` | Primary Pain Location | `text` |  |  |  |
| Pain Management Intervention | Pre-Procedure Assessment | `pain_duration` | Duration of Pain | `text` |  |  |  |
| Pain Management Intervention | Pre-Procedure Assessment | `prior_intervention` | Prior procedure at this site | `checkbox` |  |  |  |
| Pain Management Intervention | Pre-Procedure Assessment | `prior_response` | Response to Prior Procedure (if any) | `select` |  |  |  |
| Pain Management Intervention | Procedure Details | `procedure_type` | Procedure Type | `select` |  |  |  |
| Pain Management Intervention | Procedure Details | `guidance` | Image Guidance | `select` |  |  |  |
| Pain Management Intervention | Procedure Details | `steroid_agent` | Steroid Agent | `select` |  |  |  |
| Pain Management Intervention | Procedure Details | `local_anesthetic` | Local Anesthetic | `select` |  |  |  |
| Pain Management Intervention | Post-Procedure | `immediate_pain_relief` | Immediate Pain Relief (%) | `number` |  |  |  |
| Pain Management Intervention | Post-Procedure | `complications` | Complications | `select` |  |  |  |
| Pain Management Intervention | Post-Procedure | `discharged_stable` | Discharged in stable condition | `checkbox` |  |  |  |
| Pain Management Intervention | Post-Procedure | `follow_up` | Follow-up Instructions / Timeline | `text` |  |  |  |

### Pain Procedure Note — `pain_interventional_procedure_cf`

Screen: 1 page(s) · 4 section(s) · 17 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pain Interventional Procedure Note | Procedure Information | `procedure_type` | Procedure | `select` |  |  |  |
| Pain Interventional Procedure Note | Procedure Information | `level` | Level(s) Treated (e.g., L4-L5, C5-C6, L3-L4 MBB) | `text` |  |  |  |
| Pain Interventional Procedure Note | Procedure Information | `side` | Side | `select` |  |  |  |
| Pain Interventional Procedure Note | Procedure Information | `guidance` | Guidance | `select` |  |  |  |
| Pain Interventional Procedure Note | Pre-Procedure Assessment | `consent_obtained` | Informed consent obtained (risks: infection, bleeding, nerve injury, dural puncture) | `checkbox` |  |  |  |
| Pain Interventional Procedure Note | Pre-Procedure Assessment | `timeout_performed` | Pre-procedure timeout performed (patient identity, procedure, site, laterality) | `checkbox` |  |  |  |
| Pain Interventional Procedure Note | Pre-Procedure Assessment | `anticoagulation_held` | Anticoagulation / antiplatelet held per guidelines (aspirin OK; warfarin INR ≤1.5; LMWH 24h; DOAC 48h) | `checkbox` |  |  |  |
| Pain Interventional Procedure Note | Pre-Procedure Assessment | `pre_procedure_pain` | Pre-Procedure Pain Score (0-10) | `number` |  |  |  |
| Pain Interventional Procedure Note | Pre-Procedure Assessment | `contrast_allergy_premedicated` | Contrast allergy premedicated (if applicable — methylprednisolone + diphenhydramine × 2 doses) | `checkbox` |  |  |  |
| Pain Interventional Procedure Note | Procedure Details | `injectate` | Injectate (steroid: dose/formulation; local anesthetic: agent, concentration, volume) | `textarea` |  |  |  |
| Pain Interventional Procedure Note | Procedure Details | `needle_type` | Needle Type and Size | `text` |  |  |  |
| Pain Interventional Procedure Note | Procedure Details | `contrast_confirmed` | Epidurogram / contrast confirmed correct placement before injectate | `checkbox` |  |  |  |
| Pain Interventional Procedure Note | Procedure Details | `complications` | Complications | `select` |  |  |  |
| Pain Interventional Procedure Note | Procedure Details | `post_procedure_pain` | Immediate Post-Procedure Pain Score (0-10) | `number` |  |  |  |
| Pain Interventional Procedure Note | Post-Procedure Instructions | `recovery_monitoring` | Recovery Room Monitoring Duration (standard 15-30 min; longer if sedation used) | `text` |  |  |  |
| Pain Interventional Procedure Note | Post-Procedure Instructions | `next_appointment` | Follow-Up (2-6 weeks — assess response; RFA eligibility after 2 positive MBBs) | `text` |  |  |  |
| Pain Interventional Procedure Note | Post-Procedure Instructions | `restrictions` | Activity Restrictions (no driving × 24h; avoid strenuous activity × 24-48h; no bath/pool × 48h) | `textarea` |  |  |  |

## Pain Medicine

### CRPS — `pain_medicine_crps_cf`

Screen: 1 page(s) · 2 section(s) · 17 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Complex Regional Pain Syndrome (CRPS) | Diagnosis and Classification | `crps_type` | CRPS Type | `select` |  |  |  |
| Complex Regional Pain Syndrome (CRPS) | Diagnosis and Classification | `crps_precipitant` | Precipitating Event | `select` |  |  |  |
| Complex Regional Pain Syndrome (CRPS) | Diagnosis and Classification | `crps_affected_limb` | Affected Extremity | `select` |  |  |  |
| Complex Regional Pain Syndrome (CRPS) | Diagnosis and Classification | `crps_budapest_sensory` | Budapest Criteria - Sensory | `select` |  |  |  |
| Complex Regional Pain Syndrome (CRPS) | Diagnosis and Classification | `crps_budapest_vasomotor` | Budapest Criteria - Vasomotor | `select` |  |  |  |
| Complex Regional Pain Syndrome (CRPS) | Diagnosis and Classification | `crps_budapest_sudomotor` | Budapest Criteria - Sudomotor/Edema | `select` |  |  |  |
| Complex Regional Pain Syndrome (CRPS) | Diagnosis and Classification | `crps_budapest_motor` | Budapest Criteria - Motor/Trophic | `select` |  |  |  |
| Complex Regional Pain Syndrome (CRPS) | Diagnosis and Classification | `crps_nrs` | Pain NRS (0-10) | `number` |  |  |  |
| Complex Regional Pain Syndrome (CRPS) | Treatment | `crps_pt_graded` | Graded Motor Imagery (GMI) / Desensitization PT | `select` |  |  |  |
| Complex Regional Pain Syndrome (CRPS) | Treatment | `crps_medications` | Current Medications (NSAIDs, gabapentin, amitriptyline, duloxetine, low-dose naltrexone, bisphosphonate, prednisolone short-course) | `textarea` |  |  |  |
| Complex Regional Pain Syndrome (CRPS) | Treatment | `crps_bisphosphonate` | Bisphosphonate Therapy | `select` |  |  |  |
| Complex Regional Pain Syndrome (CRPS) | Treatment | `crps_vitamin_c` | Vitamin C Prophylaxis (post-fracture/surgery prevention) | `select` |  |  |  |
| Complex Regional Pain Syndrome (CRPS) | Treatment | `crps_stellate_ganglion` | Sympathetic Block | `select` |  |  |  |
| Complex Regional Pain Syndrome (CRPS) | Treatment | `crps_ketamine` | Ketamine Infusion | `select` |  |  |  |
| Complex Regional Pain Syndrome (CRPS) | Treatment | `crps_scs` | Spinal Cord Stimulation | `select` |  |  |  |
| Complex Regional Pain Syndrome (CRPS) | Treatment | `crps_psychology` | Psychological Support | `select` |  |  |  |
| Complex Regional Pain Syndrome (CRPS) | Treatment | `crps_notes` | Additional Notes | `textarea` |  |  |  |

### Chronic Low Back Pain — `pain_medicine_low_back_cf`

Screen: 1 page(s) · 4 section(s) · 25 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Chronic Low Back Pain Assessment | Pain Classification | `lbp_duration` | Duration | `select` |  |  |  |
| Chronic Low Back Pain Assessment | Pain Classification | `lbp_pattern` | Pain Pattern | `select` |  |  |  |
| Chronic Low Back Pain Assessment | Pain Classification | `lbp_pain_score` | Current Pain NRS (0-10) | `number` |  |  |  |
| Chronic Low Back Pain Assessment | Pain Classification | `lbp_worst_pain` | Worst Pain in Past Month (NRS 0-10) | `number` |  |  |  |
| Chronic Low Back Pain Assessment | Pain Classification | `lbp_red_flags` | Red Flag Screening | `select` |  |  |  |
| Chronic Low Back Pain Assessment | Pain Classification | `lbp_function_oswestry` | Oswestry Disability Index (0-100, higher = more disabled) | `number` |  |  |  |
| Chronic Low Back Pain Assessment | Radiculopathy Assessment | `lbp_distribution` | Dermatomal Distribution | `select` |  |  |  |
| Chronic Low Back Pain Assessment | Radiculopathy Assessment | `lbp_slr` | Straight Leg Raise (SLR) | `select` |  |  |  |
| Chronic Low Back Pain Assessment | Radiculopathy Assessment | `lbp_mri_findings` | MRI Lumbar Spine Findings (disc level, herniation type, foraminal stenosis, central stenosis, Modic changes) | `textarea` |  |  |  |
| Chronic Low Back Pain Assessment | Radiculopathy Assessment | `lbp_neurogenic_claudication` | Neurogenic Claudication | `select` |  |  |  |
| Chronic Low Back Pain Assessment | Interventional Procedures | `lbp_esi` | Epidural Steroid Injection (ESI) | `select` |  |  |  |
| Chronic Low Back Pain Assessment | Interventional Procedures | `lbp_esi_response` | ESI Response | `select` |  |  |  |
| Chronic Low Back Pain Assessment | Interventional Procedures | `lbp_facet_mbb` | Facet Medial Branch Block (MBB) - Diagnostic | `select` |  |  |  |
| Chronic Low Back Pain Assessment | Interventional Procedures | `lbp_rfa` | Radiofrequency Ablation (RFA) - Facet Joint | `select` |  |  |  |
| Chronic Low Back Pain Assessment | Interventional Procedures | `lbp_sacroiliac` | Sacroiliac Joint Injection | `select` |  |  |  |
| Chronic Low Back Pain Assessment | Interventional Procedures | `lbp_scs` | Spinal Cord Stimulation (SCS) | `select` |  |  |  |
| Chronic Low Back Pain Assessment | Medication Management | `lbp_nsaids` | NSAIDs / COX-2 Inhibitors | `select` |  |  |  |
| Chronic Low Back Pain Assessment | Medication Management | `lbp_muscle_relaxant` | Muscle Relaxant (axial mechanical LBP) | `select` |  |  |  |
| Chronic Low Back Pain Assessment | Medication Management | `lbp_neuropathic` | Neuropathic Agents (radicular or central sensitization) | `select` |  |  |  |
| Chronic Low Back Pain Assessment | Medication Management | `lbp_opioid` | Opioid Analgesics | `select` |  |  |  |
| Chronic Low Back Pain Assessment | Medication Management | `lbp_opioid_mme` | Current Morphine Milligram Equivalent (MME) per Day | `number` |  |  |  |
| Chronic Low Back Pain Assessment | Medication Management | `lbp_pt` | Physical Therapy | `select` |  |  |  |
| Chronic Low Back Pain Assessment | Medication Management | `lbp_psychology` | Psychological / Behavioral Component | `select` |  |  |  |
| Chronic Low Back Pain Assessment | Medication Management | `lbp_surgical_referral` | Surgical Referral | `select` |  |  |  |
| Chronic Low Back Pain Assessment | Medication Management | `lbp_notes` | Additional Notes | `textarea` |  |  |  |

### Chronic Pain Comprehensive — `pain_medicine_chronic_pain_complex_cf`

Screen: 1 page(s) · 2 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Chronic Pain Comprehensive Assessment | Pain Characterization | `pain_type` | Primary Pain Diagnosis | `select` |  |  |  |
| Chronic Pain Comprehensive Assessment | Pain Characterization | `peg_score` | PEG Score (Pain-Enjoyment-General Activity; 3 items 0-10 each; max 30; track with opioid therapy; ORT (opioid risk tool) score for risk stratification; average NRS × frequency + breakthrough frequency) | `text` |  |  |  |
| Chronic Pain Comprehensive Assessment | Opioid Management | `medd` | Morphine Equivalent Daily Dose (MEDD mg/day; >50 MEDD = high risk (check PDMP); >90 MEDD = CDC guideline caution threshold; >120 MEDD = strongly consider specialist or referral; urine drug screen every 3-6 months) | `number` |  |  |  |
| Chronic Pain Comprehensive Assessment | Opioid Management | `opioid_risk` | Opioid Risk Stratification (ORT) | `select` |  |  |  |
| Chronic Pain Comprehensive Assessment | Opioid Management | `naloxone` | Naloxone Prescription | `select` |  |  |  |

### Chronic Pain Management — `pain_medicine_chronic_pain_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Chronic Pain — Multimodal Strategy | Non-Opioid Pharmacotherapy | `pain_f1` | Chronic Pain Pharmacotherapy: NEUROPATHIC PAIN: DULOXETINE 30-120 mg/day (DPN; Fibromyalgia; Chronic MSK); GABAPENTIN 300-3600 mg/day Divided; PREGABALIN 150-600 mg/day Schedule V; TCAs: Amitriptyline or Nortriptyline 10-75 mg HS; TOPICAL: Lidocaine 5% Patch (PHN; Focal Neuropathy); Capsaicin 8% Patch (Qutenza; 12 Weeks Effect); Diclofenac Gel (Local MSK); ACETAMINOPHEN 1-4 g/day (OA First-Line; Avoid 2 g/day If Liver Risk); NSAIDs: Naproxen Safest CV; Celecoxib (Avoid HF; CKD); MUSCLE RELAXANTS: Cyclobenzaprine; Tizanidine; Short-Term Only; Avoid Elderly; NON-PHARMACOLOGICAL: Aerobic + Resistance Exercise; CBT-CP; ACT; MBSR; Sleep CBT-I; Physical Therapy; MULTIDISCIPLINARY PAIN PROGRAM: Functional Restoration; Pain Psychology; Medication Optimization; Cochrane Level Evidence | `text` |  |  |  |
| Chronic Pain — Multimodal Strategy | Non-Opioid Pharmacotherapy | `pain_f2` | Opioid Management and Interventional | `select` |  |  |  |
