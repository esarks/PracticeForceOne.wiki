# CF Tracking — Field-Level Detail (part 37 of 41)

Companion to [PracticeForceOneCFTracking](PracticeForceOneCFTracking). Domains in this part: **Pain Medicine**, **Pediatric**, **Quality**, **Radiation Oncology**, **Thoracic Surgery**, **Toxicology**, **Clinical Genetics**, **Interventional Radiology**, **Medical Genetics**, **Medical Oncology**, **OB/GYN**, **Preventive**.

Every field of every published CF definition in these domains, exactly as the runtime renders it (read live from `/api/form-configurations`). `bind` is the write target when the definition overrides the field id.

## Pain Medicine

### Interventional Pain Procedures — `pain_medicine_interventional_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Interventional Pain — ESI, Facet Blocks, SCS, and RFA | Epidural Steroid Injections | `esi_types` | Epidural Steroid Injection Types and Indications (INDICATIONS: radicular pain (sciatica/cervical radiculopathy) from herniated disc, foraminal stenosis, lateral recess stenosis; APPROACHES: INTERLAMINAR (ILM): needle in epidural space between lamina; CAUDAL: approach via sacral hiatus; lower risk; preferred for bilateral; TRANSFORAMINAL (TF): needle in neuroforamen; targeted delivery to affected nerve root; higher risk (vascular); PARTICULATE vs. NON-PARTICULATE STEROIDS: PARTICULATE (methylprednisolone, triamcinolone, betamethasone acetate): larger particles; longer duration; risk of embolic injury with intravascular injection; NOT for cervical TF (vertebral artery); TRIAMCINOLONE: NOT recommended for cervical/thoracic TF; FDA 2014 safety communication; NON-PARTICULATE (dexamethasone, betamethasone phosphate): smaller particles; safer for cervical TF; shorter duration; FDA RECOMMENDED: non-particulate for cervical TF; CONTRAST INJECTION: confirm epidural spread (not vascular); fluoroscopy guidance MANDATORY (or CT); EFFICACY: short-term pain relief + functional improvement (3-6 months); limited evidence for long-term; ISASS GUIDELINES 2020: support ESI for radiculopathy; LIMIT: ASIPP guidelines: <=3 per 6 months; >=4 per year; COMPLICATIONS: steroid-related (transient hyperglycemia, fluid retention); infection (<0.1%); spinal headache (ILM); nerve injury (<0.1%); epidural hematoma (rare) | `text` |  |  |  |
| Interventional Pain — ESI, Facet Blocks, SCS, and RFA | Epidural Steroid Injections | `esi_evidence` | ESI Evidence and Anticoagulation Management | `select` |  |  |  |
| Interventional Pain — ESI, Facet Blocks, SCS, and RFA | Facet Blocks, RFA, and Spinal Cord Stimulation | `facet_rfa` | Facet Joint Blocks and Radiofrequency Ablation (FACET JOINT (ZYGAPOPHYSEAL JOINT) PAIN: lumbar (L3-L4, L4-L5, L5-S1 most common); cervical; thoracic; CLINICAL: axial low back/neck pain; worse with extension; no radiculopathy; DIAGNOSIS: MEDIAL BRANCH BLOCKS (MBB): anesthetic injection at medial branch of dorsal ramus (innervates facet); DIAGNOSTIC: >=50% pain relief (or 80%): positive test; DUAL MBB protocol (2 blocks with different anesthetics): ASIPP criteria before RFA; RADIOFREQUENCY ABLATION (RFA): thermal lesion at medial branch; denervates facet; CONVENTIONAL RFA (CRF): 80-90 degrees C; 60-90 seconds; 6-12 months pain relief; COOLED RFA: larger lesion radius; increased success; longer duration; PULSED RFA: lower temperature (42 degrees); non-destructive; neuropathic pain applications; RESPONSE RATE: 50-70% achieve >=50% relief; REPEAT RFA: as medial branch regenerates (6-24 months); repeat RFA effective; CERVICAL FACET PAIN: C3-C4 through C6-C7; CERVICOGENIC HEADACHE: C2-C3 facet + GON (greater occipital nerve) block; SACROILIAC JOINT (SI JOINT): SIJ block + cooled RFA of lateral branch; APTA: 15-25% of low back pain from SIJ; fluoroscopy-guided; PROVOCATIVE TESTING: Gaenslen, FABER, thigh thrust; >=3 of 5 positive tests suggest SIJ) | `text` |  |  |  |
| Interventional Pain — ESI, Facet Blocks, SCS, and RFA | Facet Blocks, RFA, and Spinal Cord Stimulation | `scs` | Spinal Cord Stimulation (SCS) Indications and Types | `select` |  |  |  |

### Opioid Stewardship (MME/OUD Risk) — `pain_medicine_opioid_stewardship_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Opioid Stewardship — MME Calculation, Risk Tools, and Safe Prescribing | Morphine Milligram Equivalents and Conversion | `mme_calculator` | MME Conversion Factors (CDC 2022 Clinical Practice Guideline; MME = daily dose x conversion factor; common conversions: codeine 30 mg = 0.15 MME (factor 0.15; tramadol 1 MME per 10 mg PO (0.1); hydrocodone 1:1 with morphine (1.0); oxycodone x1.5 per mg (1.5); hydromorphone (Dilaudid): 4-6x morphine PO (4-7); fentanyl patch: mcg/hr x 2.4 = MME/day; methadone: complex ratio (varies by dose: 30 mg = 4-8x MME; 30-60 mg = up to 8x; >60 mg = up to 12x — underestimation risk); buprenorphine: partial agonist — partial ceiling effect; 8 mg SL bupe ~70 MME; avoid exact MME for buprenorphine in pain settings; FDA: MME not interchangeable across opioids due to incomplete cross-tolerance) | `text` |  |  |  |
| Opioid Stewardship — MME Calculation, Risk Tools, and Safe Prescribing | Morphine Milligram Equivalents and Conversion | `cdc_threshold` | CDC MME Thresholds and Prescribing Principles | `select` |  |  |  |
| Opioid Stewardship — MME Calculation, Risk Tools, and Safe Prescribing | OUD Risk Assessment and Naloxone Co-Prescribing | `oud_risk` | OUD Risk Assessment Tools (ORT (Opioid Risk Tool): 5 questions; personal/family history substance abuse, age 16-45, history sexual abuse, psychological disease; scoring: low (0-3), moderate (4-7), high (>=8); DIRE Score: Diagnosis, Intractability, Risk, Efficacy; SOAPP-R (Screener and Opioid Assessment for Patients with Pain-Revised): 24-item; DIRE + SOAPP-R: for chronic pain patients; universal precautions: informed consent, treatment agreement (pain contract), pill counts, PDMP checks, UDS (urine drug screens), prescription fills tracking; URINE DRUG SCREEN: baseline + random; confirm positives with quantitative LC-MS/MS (immunoassay cross-reactivity traps; synthetic opioids may not show on standard screen) | `text` |  |  |  |
| Opioid Stewardship — MME Calculation, Risk Tools, and Safe Prescribing | OUD Risk Assessment and Naloxone Co-Prescribing | `naloxone` | Naloxone Co-Prescribing (CDC 2022) | `select` |  |  |  |

## Pediatric

### Adolescent Wellness — `adolescent_wellness_cf`

Screen: 1 page(s) · 3 section(s) · 16 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Adolescent Wellness Visit (HEEADSSS) | Patient | `patientId` | Patient | `typeahead` | Y |  |  |
| Adolescent Wellness Visit (HEEADSSS) | Patient | `visitDate` | Visit Date | `date` | Y |  |  |
| Adolescent Wellness Visit (HEEADSSS) | Patient | `provider` | Provider | `typeahead` | Y |  |  |
| Adolescent Wellness Visit (HEEADSSS) | Patient | `ageYears` | Age (years) | `number` | Y |  |  |
| Adolescent Wellness Visit (HEEADSSS) | Patient | `confidentialityDisclosed` | Confidentiality (Adolescent privacy rights) reviewed with patient and parent | `checkbox` |  |  |  |
| Adolescent Wellness Visit (HEEADSSS) | HEEADSSS Psychosocial Screening | `home` | H — Home (living situation, safety at home, relationships) | `textarea` | Y |  |  |
| Adolescent Wellness Visit (HEEADSSS) | HEEADSSS Psychosocial Screening | `education` | E — Education/Employment (school performance, attendance) | `textarea` | Y |  |  |
| Adolescent Wellness Visit (HEEADSSS) | HEEADSSS Psychosocial Screening | `eating` | E — Eating (diet, body image, disordered eating concern) | `textarea` | Y |  |  |
| Adolescent Wellness Visit (HEEADSSS) | HEEADSSS Psychosocial Screening | `activities` | A — Activities (hobbies, screen time, exercise) | `textarea` | Y |  |  |
| Adolescent Wellness Visit (HEEADSSS) | HEEADSSS Psychosocial Screening | `drugs` | D — Drugs/Alcohol (CRAFFT, substance use) | `textarea` | Y |  |  |
| Adolescent Wellness Visit (HEEADSSS) | HEEADSSS Psychosocial Screening | `sex` | S — Sexuality (sexual activity, orientation, contraception, STI risk) | `textarea` | Y |  |  |
| Adolescent Wellness Visit (HEEADSSS) | HEEADSSS Psychosocial Screening | `suicide` | S — Suicide/Depression (PHQ-A, self-harm, safety screen) | `textarea` | Y |  |  |
| Adolescent Wellness Visit (HEEADSSS) | HEEADSSS Psychosocial Screening | `safety` | S — Safety (seatbelts, helmets, bullying, weapons at home) | `textarea` | Y |  |  |
| Adolescent Wellness Visit (HEEADSSS) | Vaccines & Plan | `vaccinesAdolescent` | Vaccines Reviewed / Given | `textarea` | Y |  |  |
| Adolescent Wellness Visit (HEEADSSS) | Vaccines & Plan | `anticipatoryGuidance` | Anticipatory Guidance | `textarea` | Y |  |  |
| Adolescent Wellness Visit (HEEADSSS) | Vaccines & Plan | `nextVisit` | Next Annual Wellness Visit | `date` |  |  |  |

### Immunization Review — `pediatric_immunization_review_cf`

Screen: 1 page(s) · 2 section(s) · 19 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Immunization Review | Patient | `patientId` | Patient | `typeahead` | Y |  |  |
| Pediatric Immunization Review | Patient | `reviewDate` | Review Date | `date` | Y |  |  |
| Pediatric Immunization Review | Patient | `provider` | Provider | `typeahead` | Y |  |  |
| Pediatric Immunization Review | Patient | `ageMonths` | Age (months) | `number` |  |  |  |
| Pediatric Immunization Review | Patient | `visitContext` | Visit Context | `select` | Y |  |  |
| Pediatric Immunization Review | Vaccine Checklist | `hepB` | Hepatitis B (3-dose series) | `select` |  |  |  |
| Pediatric Immunization Review | Vaccine Checklist | `dtap` | DTaP (5-dose series, last at 4-6y) | `select` |  |  |  |
| Pediatric Immunization Review | Vaccine Checklist | `hib` | Hib (2-4 doses per brand) | `select` |  |  |  |
| Pediatric Immunization Review | Vaccine Checklist | `pcv` | PCV15/PCV20 (4-dose series) | `select` |  |  |  |
| Pediatric Immunization Review | Vaccine Checklist | `rv` | Rotavirus (2-3 doses) | `select` |  |  |  |
| Pediatric Immunization Review | Vaccine Checklist | `ipv` | IPV Polio (4-dose series) | `select` |  |  |  |
| Pediatric Immunization Review | Vaccine Checklist | `mmr` | MMR (2 doses) | `select` |  |  |  |
| Pediatric Immunization Review | Vaccine Checklist | `varicella` | Varicella (2 doses) | `select` |  |  |  |
| Pediatric Immunization Review | Vaccine Checklist | `hepa` | Hepatitis A (2-dose series) | `select` |  |  |  |
| Pediatric Immunization Review | Vaccine Checklist | `flu` | Influenza (annual) | `select` |  |  |  |
| Pediatric Immunization Review | Vaccine Checklist | `covid` | COVID-19 | `select` |  |  |  |
| Pediatric Immunization Review | Vaccine Checklist | `hpv` | HPV (2-3 dose series, 9+ years) | `select` |  |  |  |
| Pediatric Immunization Review | Vaccine Checklist | `meningACWY` | Meningococcal ACWY (2 doses, 11-12y + 16y booster) | `select` |  |  |  |
| Pediatric Immunization Review | Vaccine Checklist | `immNotes` | Immunization Notes / VIS Given | `textarea` |  |  |  |

### Newborn Visit — `neonatal_newborn_cf`

Screen: 1 page(s) · 4 section(s) · 33 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Neonatal / Newborn Visit | Infant & Visit | `patientId` | Patient (Infant) | `typeahead` | Y |  |  |
| Neonatal / Newborn Visit | Infant & Visit | `visitDate` | Visit Date | `date` | Y |  |  |
| Neonatal / Newborn Visit | Infant & Visit | `provider` | Provider | `typeahead` | Y |  |  |
| Neonatal / Newborn Visit | Infant & Visit | `visitType` | Visit Type | `select` | Y |  |  |
| Neonatal / Newborn Visit | Infant & Visit | `infantDob` | Date of Birth | `date` | Y |  |  |
| Neonatal / Newborn Visit | Infant & Visit | `gestationalAge` | Gestational Age at Birth | `text` | Y |  |  |
| Neonatal / Newborn Visit | Infant & Visit | `deliveryType` | Delivery Type | `select` |  |  |  |
| Neonatal / Newborn Visit | Infant & Visit | `parentPresent` | Parent / Guardian Present | `text` |  |  |  |
| Neonatal / Newborn Visit | Vitals & Growth | `birthWeight` | Birth Weight (g) | `number` |  |  |  |
| Neonatal / Newborn Visit | Vitals & Growth | `currentWeight` | Current Weight (g) | `number` | Y |  |  |
| Neonatal / Newborn Visit | Vitals & Growth | `weightChange` | Weight Change From Birth | `text` |  |  |  |
| Neonatal / Newborn Visit | Vitals & Growth | `length` | Length (cm) | `number` |  |  |  |
| Neonatal / Newborn Visit | Vitals & Growth | `hc` | Head Circumference (cm) | `number` |  |  |  |
| Neonatal / Newborn Visit | Vitals & Growth | `temp` | Temperature (°C) | `number` |  |  |  |
| Neonatal / Newborn Visit | Vitals & Growth | `hr` | Heart Rate (bpm) | `number` |  |  |  |
| Neonatal / Newborn Visit | Vitals & Growth | `rr` | Resp Rate (/min) | `number` |  |  |  |
| Neonatal / Newborn Visit | Vitals & Growth | `spO2` | SpO2 (%) | `number` |  |  |  |
| Neonatal / Newborn Visit | Physical Exam | `general` | General | `text` | Y |  |  |
| Neonatal / Newborn Visit | Physical Exam | `heent` | HEENT | `text` | Y |  |  |
| Neonatal / Newborn Visit | Physical Exam | `cardiac` | Cardiac | `text` | Y |  |  |
| Neonatal / Newborn Visit | Physical Exam | `resp` | Respiratory | `text` | Y |  |  |
| Neonatal / Newborn Visit | Physical Exam | `abdomen` | Abdomen | `text` | Y |  |  |
| Neonatal / Newborn Visit | Physical Exam | `genit` | Genitalia | `text` | Y |  |  |
| Neonatal / Newborn Visit | Physical Exam | `hip` | Hips | `text` | Y |  |  |
| Neonatal / Newborn Visit | Physical Exam | `neuro` | Neurological | `text` | Y |  |  |
| Neonatal / Newborn Visit | Physical Exam | `derm` | Skin | `text` | Y |  |  |
| Neonatal / Newborn Visit | Screenings & Vaccines | `jaundice` | Jaundice Assessment | `select` | Y |  |  |
| Neonatal / Newborn Visit | Screenings & Vaccines | `newbornScreen` | Newborn Metabolic Screen | `select` | Y |  |  |
| Neonatal / Newborn Visit | Screenings & Vaccines | `hearingScreen` | Newborn Hearing Screen | `select` | Y |  |  |
| Neonatal / Newborn Visit | Screenings & Vaccines | `criticalChd` | Critical CHD Screen (Pulse Ox at 24h+) | `select` |  |  |  |
| Neonatal / Newborn Visit | Screenings & Vaccines | `hepBVaccine` | Hepatitis B Vaccine | `select` | Y |  |  |
| Neonatal / Newborn Visit | Screenings & Vaccines | `feedingStatus` | Feeding Status | `select` | Y |  |  |
| Neonatal / Newborn Visit | Screenings & Vaccines | `sleepSafety` | Safe sleep counseling provided (ABCs: Alone, Back, Crib) | `checkbox` |  |  |  |

### Pediatric ADHD — `pediatric_adhd_cf`

Screen: 2 page(s) · 4 section(s) · 21 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| ADHD Evaluation | Patient | `patientId` | Patient | `typeahead` | Y |  |  |
| ADHD Evaluation | Patient | `visitDate` | Visit Date | `date` | Y |  |  |
| ADHD Evaluation | Patient | `provider` | Provider | `typeahead` | Y |  |  |
| ADHD Evaluation | Patient | `visitType` | Visit Type | `select` | Y |  |  |
| ADHD Evaluation | Patient | `parentName` | Parent / Guardian Present | `text` |  |  |  |
| ADHD Evaluation | Vanderbilt / Rating Scale | `parentVanderbilt` | Parent Vanderbilt (NICHQ) | `select` | Y |  |  |
| ADHD Evaluation | Vanderbilt / Rating Scale | `teacherVanderbilt` | Teacher Vanderbilt / School Report | `select` | Y |  |  |
| ADHD Evaluation | Vanderbilt / Rating Scale | `performanceScore` | Academic / Behavioral Performance (Vanderbilt Part 2) | `select` |  |  |  |
| Medication Management | Current Medication | `currentMed` | Current ADHD Medication | `text` |  |  |  |
| Medication Management | Current Medication | `doseStartDate` | Current Dose Since | `date` |  |  |  |
| Medication Management | Current Medication | `efficacy` | Medication Efficacy | `select` | Y |  |  |
| Medication Management | Current Medication | `sideEffects` | Side Effects Reported | `textarea` |  |  |  |
| Medication Management | Current Medication | `vitals_ht` | Height (cm) | `number` |  |  |  |
| Medication Management | Current Medication | `vitals_wt` | Weight (kg) | `number` |  |  |  |
| Medication Management | Current Medication | `bpSystolic` | BP Systolic | `number` |  |  |  |
| Medication Management | Current Medication | `bpDiastolic` | BP Diastolic | `number` |  |  |  |
| Medication Management | Current Medication | `heartRate` | Heart Rate | `number` |  |  |  |
| Medication Management | Plan | `medChange` | Medication Change Today | `select` | Y |  |  |
| Medication Management | Plan | `newMed` | New / Adjusted Medication | `text` |  |  |  |
| Medication Management | Plan | `schoolAccommodations` | School Accommodations / 504 Plan Notes | `textarea` |  |  |  |
| Medication Management | Plan | `nextVisit` | Next Follow-up | `date` |  |  |  |

### School / Camp Physical — `school_physical_cf`

Screen: 1 page(s) · 4 section(s) · 19 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| School / Camp Physical Examination | Patient | `patientId` | Patient | `typeahead` | Y |  |  |
| School / Camp Physical Examination | Patient | `visitDate` | Visit Date | `date` | Y |  |  |
| School / Camp Physical Examination | Patient | `provider` | Provider | `typeahead` | Y |  |  |
| School / Camp Physical Examination | Patient | `physicalType` | Type of Physical | `select` | Y |  |  |
| School / Camp Physical Examination | Patient | `grade` | Grade / School / Camp | `text` |  |  |  |
| School / Camp Physical Examination | Patient | `parentPresent` | Parent / Guardian | `text` |  |  |  |
| School / Camp Physical Examination | Vitals & Growth | `height` | Height (cm) | `number` | Y |  |  |
| School / Camp Physical Examination | Vitals & Growth | `weight` | Weight (kg) | `number` | Y |  |  |
| School / Camp Physical Examination | Vitals & Growth | `bmi` | BMI | `number` |  |  |  |
| School / Camp Physical Examination | Vitals & Growth | `bmiPercentile` | BMI Percentile | `text` |  |  |  |
| School / Camp Physical Examination | Vitals & Growth | `bp` | Blood Pressure | `text` |  |  |  |
| School / Camp Physical Examination | Vitals & Growth | `hr` | Heart Rate (bpm) | `number` |  |  |  |
| School / Camp Physical Examination | Vitals & Growth | `vision` | Vision Screen | `text` | Y |  |  |
| School / Camp Physical Examination | Vitals & Growth | `hearing` | Hearing Screen | `text` | Y |  |  |
| School / Camp Physical Examination | Physical Exam | `genExam` | General Exam Findings | `textarea` | Y |  |  |
| School / Camp Physical Examination | Immunizations & Clearance | `immunizationStatus` | Immunization Status | `select` | Y |  |  |
| School / Camp Physical Examination | Immunizations & Clearance | `immunizationsGiven` | Vaccines Given Today | `text` |  |  |  |
| School / Camp Physical Examination | Immunizations & Clearance | `clearance` | Clearance | `select` | Y |  |  |
| School / Camp Physical Examination | Immunizations & Clearance | `clearanceNotes` | Provider Notes | `textarea` | Y |  |  |

### Sports Physical (PPE) — `sports_pre_participation_cf`

Screen: 1 page(s) · 3 section(s) · 20 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Sports Pre-Participation Physical Exam | Patient & Sport | `patientId` | Patient | `typeahead` | Y |  |  |
| Sports Pre-Participation Physical Exam | Patient & Sport | `visitDate` | Visit Date | `date` | Y |  |  |
| Sports Pre-Participation Physical Exam | Patient & Sport | `provider` | Provider | `typeahead` | Y |  |  |
| Sports Pre-Participation Physical Exam | Patient & Sport | `sport` | Sport(s) | `text` | Y |  |  |
| Sports Pre-Participation Physical Exam | Patient & Sport | `grade` | Grade / School | `text` |  |  |  |
| Sports Pre-Participation Physical Exam | Patient & Sport | `season` | Season | `select` |  |  |  |
| Sports Pre-Participation Physical Exam | Cardiac Screening (AHA 14-element) | `exertionalChestPain` | Exertional chest pain / discomfort / pressure | `select` | Y |  |  |
| Sports Pre-Participation Physical Exam | Cardiac Screening (AHA 14-element) | `unexplainedSyncope` | Unexplained syncope or near-syncope with exercise | `select` | Y |  |  |
| Sports Pre-Participation Physical Exam | Cardiac Screening (AHA 14-element) | `exertionalDyspnea` | Excessive unexplained dyspnea / fatigue / palpitations with exercise | `select` | Y |  |  |
| Sports Pre-Participation Physical Exam | Cardiac Screening (AHA 14-element) | `heartMurmur` | Previously told have a heart murmur | `select` | Y |  |  |
| Sports Pre-Participation Physical Exam | Cardiac Screening (AHA 14-element) | `elevatedBp` | Known elevated blood pressure | `select` | Y |  |  |
| Sports Pre-Participation Physical Exam | Cardiac Screening (AHA 14-element) | `familyHistSuddenDeath` | Family history of premature sudden cardiac death (<50 years, unexplained) | `select` | Y |  |  |
| Sports Pre-Participation Physical Exam | Cardiac Screening (AHA 14-element) | `cardiacFindings` | Cardiac Exam Findings | `text` | Y |  |  |
| Sports Pre-Participation Physical Exam | Exam & Clearance Decision | `bpAtVisit` | BP at Visit | `text` | Y |  |  |
| Sports Pre-Participation Physical Exam | Exam & Clearance Decision | `hrAtVisit` | HR at Visit (bpm) | `number` |  |  |  |
| Sports Pre-Participation Physical Exam | Exam & Clearance Decision | `heightWeight` | Height / Weight / BMI | `text` |  |  |  |
| Sports Pre-Participation Physical Exam | Exam & Clearance Decision | `visionScreen` | Vision Screen (20/40 standard for most sports) | `select` |  |  |  |
| Sports Pre-Participation Physical Exam | Exam & Clearance Decision | `musculoskeletal` | Musculoskeletal Findings | `text` | Y |  |  |
| Sports Pre-Participation Physical Exam | Exam & Clearance Decision | `clearance` | Clearance Decision | `select` | Y |  |  |
| Sports Pre-Participation Physical Exam | Exam & Clearance Decision | `clearanceNotes` | Clearance Notes / Restrictions | `textarea` | Y |  |  |

## Quality

### Care Gaps — `patient_care_gaps_cf`

Screen: 1 page(s) · 1 section(s) · 6 field(s) · UI LIVE · DB MISSING

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Care Gaps | Open Gaps | `measureCode` | Measure code | `text` |  |  |  |
| Care Gaps | Open Gaps | `measureName` | Measure name | `text` |  |  |  |
| Care Gaps | Open Gaps | `gapStatus` | Status | `text` |  |  |  |
| Care Gaps | Open Gaps | `dueDate` | Due date | `text` |  |  |  |
| Care Gaps | Open Gaps | `closureMethod` | Closure method | `select` |  |  |  |
| Care Gaps | Open Gaps | `closureNotes` | Closure notes | `textarea` |  |  |  |

### Evidence Gaps — `evidence_gaps_cf`

Screen: 1 page(s) · 1 section(s) · 7 field(s) · UI LIVE · DB MISSING

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Evidence Gaps | Gap Details | `gapCategory` | Gap category | `select` |  |  |  |
| Evidence Gaps | Gap Details | `measureId` | Measure ID | `text` |  |  |  |
| Evidence Gaps | Gap Details | `description` | Gap description | `textarea` |  |  |  |
| Evidence Gaps | Gap Details | `patientBarrier` | Patient barrier | `select` |  |  |  |
| Evidence Gaps | Gap Details | `interventionPlanned` | Intervention planned | `select` |  |  |  |
| Evidence Gaps | Gap Details | `resolutionNotes` | Resolution notes | `textarea` |  |  |  |
| Evidence Gaps | Gap Details | `targetDate` | Target resolution date | `text` |  |  |  |

### HEDIS / Star Ratings — `quality_measures_hedis_star_cf`

Screen: 1 page(s) · 4 section(s) · 19 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| HEDIS and Star Ratings Quality Measure Tracker | Cancer Screening Measures | `qm_colorectal` | Colorectal Cancer Screening (COL) — Age 45-75 | `select` |  |  |  |
| HEDIS and Star Ratings Quality Measure Tracker | Cancer Screening Measures | `qm_breast` | Breast Cancer Screening (BCS) — Women 50-74 | `select` |  |  |  |
| HEDIS and Star Ratings Quality Measure Tracker | Cancer Screening Measures | `qm_cervical` | Cervical Cancer Screening (CCS) — Women 21-64 | `select` |  |  |  |
| HEDIS and Star Ratings Quality Measure Tracker | Cancer Screening Measures | `qm_lung_cancer` | Lung Cancer Screening (LCS) — Age 50-80, Heavy Smoker | `select` |  |  |  |
| HEDIS and Star Ratings Quality Measure Tracker | Diabetes Care Measures | `qm_hba1c` | Diabetes HbA1c Testing (CDC) | `select` |  |  |  |
| HEDIS and Star Ratings Quality Measure Tracker | Diabetes Care Measures | `qm_dm_bp` | Diabetes Blood Pressure Control | `select` |  |  |  |
| HEDIS and Star Ratings Quality Measure Tracker | Diabetes Care Measures | `qm_dm_eye` | Diabetic Eye Exam (DRE) | `select` |  |  |  |
| HEDIS and Star Ratings Quality Measure Tracker | Diabetes Care Measures | `qm_dm_kidney` | Diabetes Kidney Disease Monitoring (KED) | `select` |  |  |  |
| HEDIS and Star Ratings Quality Measure Tracker | Preventive Care Measures | `qm_bmi` | BMI and Weight Counseling | `select` |  |  |  |
| HEDIS and Star Ratings Quality Measure Tracker | Preventive Care Measures | `qm_tobacco` | Tobacco Use Assessment and Cessation (TUP/TCS) | `select` |  |  |  |
| HEDIS and Star Ratings Quality Measure Tracker | Preventive Care Measures | `qm_flu_vaccine` | Influenza Immunization | `select` |  |  |  |
| HEDIS and Star Ratings Quality Measure Tracker | Preventive Care Measures | `qm_pneumococcal` | Pneumococcal Vaccination (Age 65+ or High Risk) | `select` |  |  |  |
| HEDIS and Star Ratings Quality Measure Tracker | Preventive Care Measures | `qm_depression_screen` | Depression Screening (DSF) | `select` |  |  |  |
| HEDIS and Star Ratings Quality Measure Tracker | Preventive Care Measures | `qm_fall_risk` | Fall Risk Screening (Age 65+) | `select` |  |  |  |
| HEDIS and Star Ratings Quality Measure Tracker | Quality Gap Summary and Actions | `qm_gaps_total` | Total Open Quality Gaps This Visit | `select` |  |  |  |
| HEDIS and Star Ratings Quality Measure Tracker | Quality Gap Summary and Actions | `qm_gaps_closed_today` | Gaps Closed This Visit (measures completed, ordered, or referrals placed) | `textarea` |  |  |  |
| HEDIS and Star Ratings Quality Measure Tracker | Quality Gap Summary and Actions | `qm_gaps_remaining` | Remaining Open Gaps (patient declined, unreachable, clinical exclusion reason) | `textarea` |  |  |  |
| HEDIS and Star Ratings Quality Measure Tracker | Quality Gap Summary and Actions | `qm_payer_program` | Quality Program | `select` |  |  |  |
| HEDIS and Star Ratings Quality Measure Tracker | Quality Gap Summary and Actions | `qm_notes` | Clinical Notes and Quality Rationale | `textarea` |  |  |  |

### Incident Reports — `incident_report_cf`

Screen: 1 page(s) · 1 section(s) · 9 field(s) · UI LIVE · DB BUILT

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Incident Report | Incident | `incidentDescription` | Description | `textarea` | Y |  |  |
| Incident Report | Incident | `incidentDate` | Date | `date` |  |  |  |
| Incident Report | Incident | `incidentTime` | Time | `time` |  |  |  |
| Incident Report | Incident | `incidentType` | Type | `text` |  |  |  |
| Incident Report | Incident | `severity` | Severity | `select` |  |  |  |
| Incident Report | Incident | `location` | Location | `text` |  |  |  |
| Incident Report | Incident | `injuryOccurred` | Injury Occurred | `select` |  |  |  |
| Incident Report | Incident | `reportedBy` | Reported By | `text` |  |  |  |
| Incident Report | Incident | `status` | Status | `text` |  | status |  |

### Patient Grievances — `patient_grievance_cf`

Screen: 1 page(s) · 2 section(s) · 10 field(s) · UI LIVE · DB BUILT

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Patient Grievance | Complaint | `category` | Category | `select` |  |  |  |
| Patient Grievance | Complaint | `urgency` | Urgency | `select` |  |  |  |
| Patient Grievance | Complaint | `receivedVia` | Received Via | `text` |  |  |  |
| Patient Grievance | Complaint | `subject` | Subject | `text` | Y |  |  |
| Patient Grievance | Complaint | `grievanceDescription` | Description | `textarea` | Y |  |  |
| Patient Grievance | Complaint | `assignedTo` | Assigned To | `text` |  |  |  |
| Patient Grievance | Complaint | `dueDate` | Due Date | `date` |  |  |  |
| Patient Grievance | Complaint | `status` | Status | `text` |  | status |  |
| Patient Grievance | Resolution | `resolutionSummary` | Resolution Summary | `textarea` |  |  |  |
| Patient Grievance | Resolution | `preventiveActions` | Preventive Actions | `textarea` |  |  |  |

### Patient Surveys — `patient_surveys_cf`

Screen: 2 page(s) · 2 section(s) · 17 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Survey Definition | Survey | `surveyName` | Survey Name | `text` | Y |  |  |
| Survey Definition | Survey | `surveyType` | Type | `select` |  |  |  |
| Survey Definition | Survey | `isActive` | Active | `checkbox` |  |  |  |
| Survey Definition | Survey | `questions` | Questions (JSON) | `textarea` |  |  |  |
| Responses | Response | `patientId` | Patient | `lookup` |  |  |  |
| Responses | Response | `surveyDate` | Survey Date | `date` |  |  |  |
| Responses | Response | `respondedVia` | Channel | `select` |  |  |  |
| Responses | Response | `overallRating` | Overall Rating (1-5) | `number` |  |  |  |
| Responses | Response | `npsScore` | NPS Score (0-10) | `number` |  |  |  |
| Responses | Response | `wouldRecommend` | Would Recommend | `checkbox` |  |  |  |
| Responses | Response | `waitTimeRating` | Wait Time Rating (1-5) | `number` |  |  |  |
| Responses | Response | `staffRating` | Staff Rating (1-5) | `number` |  |  |  |
| Responses | Response | `providerRating` | Provider Rating (1-5) | `number` |  |  |  |
| Responses | Response | `facilityRating` | Facility Rating (1-5) | `number` |  |  |  |
| Responses | Response | `followUpRequested` | Follow-Up Requested | `checkbox` |  |  |  |
| Responses | Response | `comments` | Open-ended Comments | `textarea` |  |  |  |
| Responses | Response | `followUpNotes` | Follow-Up Notes | `textarea` |  |  |  |

## Radiation Oncology

### Bone Scan Report — `nuclear_medicine_bone_scan_cf`

Screen: 1 page(s) · 3 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Bone Scintigraphy Interpretation (Tc-99m MDP) | Indication | `indication` | Bone Scan Indication | `select` |  |  |  |
| Bone Scintigraphy Interpretation (Tc-99m MDP) | Findings | `lesion_distribution` | Lesion Distribution | `select` |  |  |  |
| Bone Scintigraphy Interpretation (Tc-99m MDP) | Findings | `specific_lesions` | Specific Lesion Locations and Characteristics (vertebral, rib, pelvis, long bones — describe each; size if measurable; comparison to prior if available) | `textarea` |  |  |  |
| Bone Scintigraphy Interpretation (Tc-99m MDP) | Impression and Recommendation | `impression` | Impression (correlation with clinical history and PSA/tumor markers; comparison to prior scan — regression, stable, progression; recommend supplemental MRI for equivocal findings) | `textarea` |  |  |  |

### PET-CT Report — `nuclear_medicine_pet_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| PET-CT Interpretation Report | Study Details | `tracer` | Radiotracer | `select` |  |  |  |
| PET-CT Interpretation Report | Study Details | `indication` | Clinical Indication (staging, restaging, treatment response, unknown primary, suspected recurrence) | `text` |  |  |  |
| PET-CT Interpretation Report | Study Details | `blood_glucose` | Pre-scan Blood Glucose (mg/dL; must be <200 for FDG; fasting 4-6h required) | `number` |  |  |  |
| PET-CT Interpretation Report | Findings | `primary_lesion` | Primary Lesion (location, SUVmax, size, morphology — specify CT findings) | `text` |  |  |  |
| PET-CT Interpretation Report | Findings | `nodal_disease` | Nodal Disease (FDG-avid nodes — region, SUVmax; define as regional vs. distant) | `text` |  |  |  |
| PET-CT Interpretation Report | Findings | `distant_metastases` | Distant Metastases (liver, lung, bone, brain, adrenal, peritoneum — location, SUVmax, size) | `text` |  |  |  |
| PET-CT Interpretation Report | Findings | `background_uptake` | Background Liver SUVmean / Mediastinal blood pool SUVmean (reference for lesion characterization — lesion SUV relative to liver) | `text` |  |  |  |
| PET-CT Interpretation Report | Impression | `overall_response` | Overall Response Assessment (PERCIST or Lugano criteria) | `select` |  |  |  |
| PET-CT Interpretation Report | Impression | `impression_text` | Interpretation and Recommendation (clinical correlation; comparison to prior; suggest biopsy if clinically indicated) | `textarea` |  |  |  |

### RT Treatment Planning — `radiation_oncology_treatment_planning_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Radiation Treatment Planning — Simulation Note | Prescription and Technique | `treatment_intent` | Treatment Intent | `select` |  |  |  |
| Radiation Treatment Planning — Simulation Note | Prescription and Technique | `technique` | RT Technique | `select` |  |  |  |
| Radiation Treatment Planning — Simulation Note | Treatment Volumes and Organs at Risk | `volumes_oar` | Target Volumes and OAR Constraints (GTV: gross tumor visible on imaging; CTV = GTV + subclinical extension margin (disease-site specific); ITV = CTV + internal motion; PTV = ITV + setup uncertainty; OAR dose constraints: spinal cord <45 Gy (conventional) or <14 Gy (SRS max); lung V20 <35%; heart V30 <46%; parotid mean <26 Gy bilateral; bowel V45 <195 cc for pelvis; liver mean <28-32 Gy; kidney mean bilateral <18-23 Gy; document per QUANTEC) | `textarea` |  |  |  |

### RadOnc Consultation — `radiation_oncology_consultation_cf`

Screen: 1 page(s) · 3 section(s) · 8 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Radiation Oncology Consultation and Treatment Planning | Referral and Indication | `cancer_type` | Cancer Type, Stage, and Histology (with AJCC stage and molecular markers if applicable) | `text` |  |  |  |
| Radiation Oncology Consultation and Treatment Planning | Referral and Indication | `radiation_intent` | Radiation Intent | `select` |  |  |  |
| Radiation Oncology Consultation and Treatment Planning | Referral and Indication | `concurrent_chemo` | Concurrent Chemotherapy or Immunotherapy (agent, schedule; radiosensitization — cisplatin, carboplatin, 5-FU, capecitabine, cetuximab) | `text` |  |  |  |
| Radiation Oncology Consultation and Treatment Planning | RT Technique and Dosing | `technique` | Radiation Technique | `select` |  |  |  |
| Radiation Oncology Consultation and Treatment Planning | RT Technique and Dosing | `total_dose` | Total Dose and Fractionation (Gy / # fractions; BED calculation — e.g., 60 Gy in 30 fx, 45 Gy in 25 fx, 24 Gy in 3 fx SBRT) | `text` |  |  |  |
| Radiation Oncology Consultation and Treatment Planning | RT Technique and Dosing | `critical_structures` | Critical Structure Dose Constraints (OAR — spinal cord Dmax <45 Gy, lung V20 <30%, rectum V70 <20%, parotid Dmean <26 Gy, heart V25 <10%) | `textarea` |  |  |  |
| Radiation Oncology Consultation and Treatment Planning | Acute and Late Side Effects | `acute_side_effects` | Expected Acute Side Effects (radiation dermatitis, mucositis, esophagitis, diarrhea, fatigue, alopecia — within 90 days) | `textarea` |  |  |  |
| Radiation Oncology Consultation and Treatment Planning | Acute and Late Side Effects | `late_effects` | Expected Late Effects (lymphedema, fibrosis, xerostomia, secondary malignancy, radiation necrosis, bowel dysfunction — beyond 90 days; informed consent) | `textarea` |  |  |  |

### RadOnc Follow-Up — `radiation_oncology_followup_cf`

Screen: 1 page(s) · 3 section(s) · 8 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Radiation Oncology On-Treatment and Follow-Up | Treatment Course | `fractions_completed` | Fractions Completed / Total Planned | `number` |  |  |  |
| Radiation Oncology On-Treatment and Follow-Up | Treatment Course | `treatment_breaks` | Treatment Interruptions (reason, duration; impact on local control — gaps >5 days in head/neck chemoRT significantly reduce tumor control probability) | `text` |  |  |  |
| Radiation Oncology On-Treatment and Follow-Up | Treatment Course | `ecog` | Performance Status (ECOG) | `select` |  |  |  |
| Radiation Oncology On-Treatment and Follow-Up | CTCAE Toxicity Assessment | `skin_toxicity` | Skin Reaction (CTCAE grade) | `select` |  |  |  |
| Radiation Oncology On-Treatment and Follow-Up | CTCAE Toxicity Assessment | `mucositis_grade` | Oral Mucositis Grade (if HN RT) | `select` |  |  |  |
| Radiation Oncology On-Treatment and Follow-Up | CTCAE Toxicity Assessment | `other_toxicity` | Other Toxicities (fatigue, nausea/vomiting, diarrhea, cystitis, pneumonitis — grade and management) | `textarea` |  |  |  |
| Radiation Oncology On-Treatment and Follow-Up | Treatment Response Assessment | `response_assessment` | Response Assessment (post-treatment imaging) | `select` |  |  |  |
| Radiation Oncology On-Treatment and Follow-Up | Treatment Response Assessment | `surveillance_plan` | Surveillance Plan (imaging: CT/PET-CT/MRI schedule; PSA/CEA/AFP if applicable; exam frequency; long-term late effects monitoring) | `text` |  |  |  |

### Thyroid Scan / RAI — `nuclear_medicine_thyroid_scan_cf`

Screen: 1 page(s) · 3 section(s) · 7 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Thyroid Scintigraphy and Radioactive Iodine (RAI) Therapy | Study Information | `study_type` | Study Type | `select` |  |  |  |
| Thyroid Scintigraphy and Radioactive Iodine (RAI) Therapy | Study Information | `tsh_pre` | TSH at Time of Study (mU/L; WBS for cancer: TSH >30 required — thyroid hormone withdrawal or rhTSH) | `number` |  |  |  |
| Thyroid Scintigraphy and Radioactive Iodine (RAI) Therapy | Uptake Results | `uptake_24h` | 24-hour Radioiodine Uptake (RAIU %; normal 10-30%; elevated = Graves or toxic goiter; suppressed = thyroiditis or exogenous hormone) | `number` |  |  |  |
| Thyroid Scintigraphy and Radioactive Iodine (RAI) Therapy | Uptake Results | `scan_pattern` | Scan Pattern | `select` |  |  |  |
| Thyroid Scintigraphy and Radioactive Iodine (RAI) Therapy | RAI Therapy (if applicable) | `rai_indication` | RAI Indication | `select` |  |  |  |
| Thyroid Scintigraphy and Radioactive Iodine (RAI) Therapy | RAI Therapy (if applicable) | `rai_dose` | I-131 Activity Administered (mCi) | `number` |  |  |  |
| Thyroid Scintigraphy and Radioactive Iodine (RAI) Therapy | RAI Therapy (if applicable) | `radiation_precautions` | Radiation Precautions Reviewed (isolation period; avoid close contact with children/pregnant women for 5-7 days; distance and time precautions; sweat/saliva contamination) | `textarea` |  |  |  |

## Thoracic Surgery

### Bronchoscopy Eval — `thoracic_tracheal_bronchial_cf`

Screen: 1 page(s) · 2 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Bronchoscopy and Airway Evaluation | Bronchoscopy Indication | `indication` | Procedure Indication | `select` |  |  |  |
| Bronchoscopy and Airway Evaluation | Bronchoscopy Indication | `lesion_location` | Target Lesion Location (lobe, segment — anatomy guides scope selection and approach) | `text` |  |  |  |
| Bronchoscopy and Airway Evaluation | Bronchoscopy Findings | `airways_appearance` | Airway Appearance | `select` |  |  |  |
| Bronchoscopy and Airway Evaluation | Bronchoscopy Findings | `specimens_taken` | Specimens Obtained (biopsy, brushing, BAL, transbronchial biopsy, cryo-biopsy, EBUS-FNA — sites and number of passes) | `textarea` |  |  |  |
| Bronchoscopy and Airway Evaluation | Bronchoscopy Findings | `complications` | Procedure Complications | `select` |  |  |  |

### Esophageal Cancer — `thoracic_esophageal_cancer_cf`

Screen: 1 page(s) · 2 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Esophageal Cancer Evaluation and Management | Tumor Characteristics | `histology` | Histology and Location | `select` |  |  |  |
| Esophageal Cancer Evaluation and Management | Tumor Characteristics | `stage` | Clinical Stage (AJCC 8th Edition) | `select` |  |  |  |
| Esophageal Cancer Evaluation and Management | Esophagectomy Planning | `surgical_approach` | Esophagectomy Approach | `select` |  |  |  |
| Esophageal Cancer Evaluation and Management | Esophagectomy Planning | `conduit` | Conduit Type | `select` |  |  |  |
| Esophageal Cancer Evaluation and Management | Esophagectomy Planning | `nutritional_plan` | Preoperative nutritional optimization (prehabilitation; dysphagia-adapted diet; jejunostomy feeding tube placed prophylactically) | `checkbox` |  |  |  |

### Lung Resection (VATS/Robotic) — `thoracic_surgery_lung_resection_depth_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Lung Resection — Minimally Invasive Assessment | Indication and Staging | `resection_indication` | Resection Indication | `select` |  |  |  |
| Lung Resection — Minimally Invasive Assessment | Indication and Staging | `pulmonary_function` | Pulmonary Function Assessment (FEV1 % predicted; DLCO % predicted; ppoFEV1 and ppoDLCO post-resection prediction: ppoFEV1 = preop FEV1 × (1 - [segments resected/19]); ppoFEV1 ≥40% + ppoDLCO ≥40% = standard risk; low risk = no further test; if borderline: VO2max >20 mL/kg/min = operable; VQ scan for asymmetric function; 6MWT) | `text` |  |  |  |
| Lung Resection — Minimally Invasive Assessment | Surgical Approach | `approach` | Minimally Invasive Approach | `select` |  |  |  |
| Lung Resection — Minimally Invasive Assessment | Surgical Approach | `perioperative` | Perioperative Management (ERAS: early ambulation, epidural/paravertebral block (PVB) or serratus anterior block, avoid routine chest tube; digital drainage assessment removes subjectivity; water seal day 1; remove tube if air leak <20 mL/min × 6 hours and drainage <250 mL/day; OLV management: TV 5 mL/kg IBW, PEEP 5-8 cmH2O, driving pressure <16) | `textarea` |  |  |  |

### Lung Resection Consult — `thoracic_lung_resection_cf`

Screen: 1 page(s) · 3 section(s) · 8 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Lung Resection Consultation (NSCLC) | Tumor Staging (8th Edition IASLC) | `clinical_stage` | Clinical Stage | `select` |  |  |  |
| Lung Resection Consultation (NSCLC) | Tumor Staging (8th Edition IASLC) | `histology` | Histology | `select` |  |  |  |
| Lung Resection Consultation (NSCLC) | Pulmonary Function and Operability | `fev1_percent` | FEV1 % Predicted (pre-op; lobectomy safe if >60%; pneumonectomy needs >80%) | `number` |  |  |  |
| Lung Resection Consultation (NSCLC) | Pulmonary Function and Operability | `dlco_percent` | DLCO % Predicted (pre-op; poor risk if <60%) | `number` |  |  |  |
| Lung Resection Consultation (NSCLC) | Pulmonary Function and Operability | `predicted_ppo` | ppoFEV1 and ppoDLCO (predicted post-operative; calculate segment-weighted; both >40% = low risk; <30% = high risk; 30-40% = cardiopulmonary exercise testing) | `text` |  |  |  |
| Lung Resection Consultation (NSCLC) | Pulmonary Function and Operability | `vo2_max` | VO2 max if CPET done (>20 mL/kg/min = low risk; 10-20 = moderate; <10 = high risk — consider sublobar or SBRT) | `text` |  |  |  |
| Lung Resection Consultation (NSCLC) | Surgical Plan | `approach` | Surgical Approach | `select` |  |  |  |
| Lung Resection Consultation (NSCLC) | Surgical Plan | `resection_type` | Planned Resection | `select` |  |  |  |

### Mediastinal Mass — `thoracic_mediastinal_mass_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Mediastinal Mass Evaluation | Location and Differential | `compartment` | Mediastinal Compartment (Felson classification) | `select` |  |  |  |
| Mediastinal Mass Evaluation | Location and Differential | `likely_diagnosis` | Most Likely Diagnosis | `select` |  |  |  |
| Mediastinal Mass Evaluation | Diagnostic Workup | `serum_markers` | Serum Markers (AFP, beta-hCG for GCT; LDH for lymphoma; anti-AChR antibody for MG if thymoma suspected; ACTH, cortisol for thymoma/NET) | `text` |  |  |  |
| Mediastinal Mass Evaluation | Diagnostic Workup | `biopsy` | Biopsy Strategy | `select` |  |  |  |

### Pleural Disease — `thoracic_pleural_disease_cf`

Screen: 1 page(s) · 3 section(s) · 8 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pleural Disease Evaluation and Management | Pleural Effusion | `effusion_type` | Pleural Effusion Classification (Light Criteria) | `select` |  |  |  |
| Pleural Disease Evaluation and Management | Pleural Effusion | `fluid_analysis` | Pleural Fluid Analysis (protein, LDH, glucose, pH, cell count with differential, culture, cytology — if malignancy suspected: PD-L1, genetic markers) | `textarea` |  |  |  |
| Pleural Disease Evaluation and Management | Pleural Effusion | `malignant_effusion` | Malignant effusion confirmed (cytology positive or biopsy proven) — indwelling pleural catheter (IPC) or pleurodesis (talc preferred) | `checkbox` |  |  |  |
| Pleural Disease Evaluation and Management | Parapneumonic Effusion / Empyema | `empyema_stage` | Empyema Stage (Light Classification) | `select` |  |  |  |
| Pleural Disease Evaluation and Management | Parapneumonic Effusion / Empyema | `fibrinolytics` | Intrapleural fibrinolytics (tPA 10 mg + DNase 5 mg BID x 6 doses) if complex/loculated non-responding to chest tube (MIST2 protocol) | `checkbox` |  |  |  |
| Pleural Disease Evaluation and Management | Pneumothorax | `ptx_type` | Pneumothorax Type | `select` |  |  |  |
| Pleural Disease Evaluation and Management | Pneumothorax | `size` | Size (ACCP Classification) | `select` |  |  |  |
| Pleural Disease Evaluation and Management | Pneumothorax | `surgical_indication` | VATS pleurodesis / pleurectomy indicated (recurrent PSP second episode; SSP first episode; bilateral; persistent air leak >3 days; high-risk occupation: pilot, diver) | `checkbox` |  |  |  |

## Toxicology

### Acetaminophen Overdose (NAC) — `toxicology_acetaminophen_overdose_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Acetaminophen Overdose — Nomogram, NAC Protocol, and Liver Failure | Risk Assessment and Nomogram Interpretation | `nomogram` | Rumack-Matthew Nomogram (HEPATOTOXICITY MECHANISM: NAPQI (N-acetyl-p-benzoquinone imine): toxic metabolite from CYP2E1/1A2; normally detoxified by glutathione; overdose depletes glutathione; NAPQI covalently binds hepatocytes; ZONE 3 (centrilobular) necrosis; CLINICAL PHASES: Phase I (0-24h): nausea/vomiting/malaise (mild; may be absent); Phase II (24-72h): AST/ALT rise; RUQ pain; Phase III (72-96h): peak hepatotoxicity (AST >1000; coagulopathy; encephalopathy); Phase IV (4 days - 2 weeks): recovery or fulminant liver failure; RUMACK-MATTHEW NOMOGRAM: TIMING: 4-24h post-ingestion (single acute ingestion); PLOT: serum acetaminophen level vs. time post-ingestion; TREATMENT LINE: 150 mcg/mL at 4h, declining; levels ABOVE treatment line → treat with NAC; POSSIBLE RISK LINE: 75 mcg/mL at 4h (historically used; now US uses treatment line only); LIMITATIONS: unreliable for: staggered ingestions; unknown time of ingestion; extended-release formulations (XR); chronic alcohol use (increased CYP2E1 + depleted glutathione); use NAC empirically if uncertain timing; EARLY TREATMENT CRITICAL: NAC most effective if started within 8-10 hours of ingestion | `text` |  |  |  |
| Acetaminophen Overdose — Nomogram, NAC Protocol, and Liver Failure | Risk Assessment and Nomogram Interpretation | `extended_release` | Extended-Release Acetaminophen Management | `select` |  |  |  |
| Acetaminophen Overdose — Nomogram, NAC Protocol, and Liver Failure | NAC Protocol and Liver Failure Criteria | `nac_protocol` | N-Acetylcysteine Protocol (NAC MECHANISM: restores glutathione; direct detoxification of NAPQI; anti-inflammatory; antioxidant; IV preferred for: encephalopathy, vomiting, liver injury already present; ORAL NAC (Acetadote PO): 140 mg/kg loading dose then 70 mg/kg Q4h x17 doses (72h course); acceptable if tolerating PO; unpleasant taste; IV NAC (FDA APPROVED 3-BAG PROTOCOL): BAG 1: 150 mg/kg in 200 mL D5W over 1h (LOADING dose); BAG 2: 50 mg/kg in 500 mL D5W over 4h; BAG 3: 100 mg/kg in 1000 mL D5W over 16h; TOTAL: 21h regimen; MODIFIED 2-BAG PROTOCOL: 200 mg/kg over 4h then 100 mg/kg over 16h; NAC INFUSION REACTION (anaphylactoid): 6-14% at loading dose (urticaria, angioedema, bronchospasm; histamine-mediated; NOT IgE); MANAGEMENT: slow rate; diphenhydramine; if severe: stop; restart at lower rate; WHEN TO CONTINUE NAC BEYOND 21H: persistent liver injury (elevated LFTs); ongoing elevation or rising; coagulopathy; DURATION: continue until AST/ALT trending down AND INR normalizing; BENEFIT BEYOND 24H: NAC still beneficial even late (>24h post-ingestion) in established hepatotoxicity | `text` |  |  |  |
| Acetaminophen Overdose — Nomogram, NAC Protocol, and Liver Failure | NAC Protocol and Liver Failure Criteria | `liver_failure` | Fulminant Hepatic Failure Criteria and KCC | `select` |  |  |  |

### Alcohol Withdrawal — `toxicology_alcohol_withdrawal_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Alcohol Withdrawal Protocol (Inpatient) | Risk Stratification | `ciwa_score` | CIWA-Ar Score (0-67; <8 = minimal; 8-15 = mild-moderate; >15 = severe — AWS risk) | `number` |  |  |  |
| Alcohol Withdrawal Protocol (Inpatient) | Risk Stratification | `seizure_history` | Prior alcohol withdrawal seizures (highest risk for recurrence — load phenobarbital regardless of current CIWA) | `checkbox` |  |  |  |
| Alcohol Withdrawal Protocol (Inpatient) | Risk Stratification | `delirium_tremens_hx` | Prior delirium tremens (DTs) — life-threatening if untreated; mortality 1-5% even with treatment | `checkbox` |  |  |  |
| Alcohol Withdrawal Protocol (Inpatient) | Risk Stratification | `last_drink` | Time of Last Drink (hours ago) — withdrawal typically begins 6-24h after cessation; peak at 24-72h | `text` |  |  |  |
| Alcohol Withdrawal Protocol (Inpatient) | Risk Stratification | `daily_consumption` | Daily Alcohol Consumption (number of drinks per day; chronicity of heavy use) | `text` |  |  |  |
| Alcohol Withdrawal Protocol (Inpatient) | Withdrawal Management Protocol | `benzodiazepine_protocol` | Benzodiazepine Protocol | `select` |  |  |  |
| Alcohol Withdrawal Protocol (Inpatient) | Withdrawal Management Protocol | `thiamine` | Thiamine 500 mg IV TID x 3 days (before any glucose — prevent Wernicke encephalopathy); then oral 100 mg daily | `checkbox` |  |  |  |
| Alcohol Withdrawal Protocol (Inpatient) | Withdrawal Management Protocol | `electrolytes` | Electrolyte Repletion (K+, Mg++, phosphate — depleted in chronic AUD; hypomagnesemia worsens withdrawal severity; target K+ >4.0, Mg++ >2.0) | `textarea` |  |  |  |
| Alcohol Withdrawal Protocol (Inpatient) | Complication Monitoring | `seizure_prophylaxis` | Seizure prophylaxis addressed (benzodiazepines are primary prevention; phenobarbital or levetiracetam if breakthrough) | `checkbox` |  |  |  |
| Alcohol Withdrawal Protocol (Inpatient) | Complication Monitoring | `dt_risk` | Delirium Tremens Risk Assessment | `select` |  |  |  |

### Med Safety Review — `toxicology_medication_reconciliation_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Medication Safety and Pharmacology Review | Drug Interaction Screening | `major_interactions` | Major Drug-Drug Interactions Identified (mechanism, clinical significance, management: avoid / adjust / monitor) | `textarea` |  |  |  |
| Medication Safety and Pharmacology Review | Drug Interaction Screening | `cyp450_concerns` | CYP450 Interactions (CYP3A4, 2D6, 2C9/2C19 inhibitors/inducers affecting drug levels — warfarin, tacrolimus, statins) | `textarea` |  |  |  |
| Medication Safety and Pharmacology Review | Drug Interaction Screening | `qt_prolongation` | QT-prolonging drug combinations (azithromycin + fluoroquinolone; antipsychotics + antiarrhythmics — baseline ECG; avoid if QTc >500ms) | `checkbox` |  |  |  |
| Medication Safety and Pharmacology Review | High-Alert Medication Review | `anticoagulants` | Anticoagulants (warfarin: INR target and range; DOAC: dose-check for renal function — dabigatran and apixaban dose thresholds) | `textarea` |  |  |  |
| Medication Safety and Pharmacology Review | High-Alert Medication Review | `insulin_regimen` | Insulin Safety (correct insulin type; dose; timing; sick-day rules; hypoglycemia action plan) | `textarea` |  |  |  |
| Medication Safety and Pharmacology Review | High-Alert Medication Review | `opioid_safety` | Opioid Safety (morphine milligram equivalents MME/day; >90 MME = red flag; equianalgesic conversion accuracy; naloxone co-prescribed) | `textarea` |  |  |  |
| Medication Safety and Pharmacology Review | Renal and Hepatic Dose Adjustments | `egfr` | eGFR (mL/min/1.73m2) for Renal Dose Adjustment | `number` |  |  |  |
| Medication Safety and Pharmacology Review | Renal and Hepatic Dose Adjustments | `renal_dose_adjustments` | Renal Dose Adjustments Made (metformin hold if eGFR <30; gabapentin reduce; DOAC dose reduce; NSAIDs avoid) | `textarea` |  |  |  |
| Medication Safety and Pharmacology Review | Renal and Hepatic Dose Adjustments | `hepatic_impairment` | Hepatic Impairment (Child-Pugh for dose adjustment guidance) | `select` |  |  |  |

### Occupational Exposure — `toxicology_occupational_exposure_cf`

Screen: 1 page(s) · 3 section(s) · 8 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hazardous Substance Occupational Exposure | Exposure Details | `agent` | Hazardous Agent | `select` |  |  |  |
| Hazardous Substance Occupational Exposure | Exposure Details | `duration` | Duration of Occupational Exposure (years) and Intensity (daily exposure level, PPE use) | `text` |  |  |  |
| Hazardous Substance Occupational Exposure | Exposure Details | `biologic_monitoring` | Biologic Monitoring Results (blood/urine heavy metals; cholinesterase levels; chest film; PFTs — reference ACGIH BEI values) | `textarea` |  |  |  |
| Hazardous Substance Occupational Exposure | Clinical Manifestations | `target_organs` | Target Organ Effects (CNS, peripheral neuropathy, pulmonary, renal, hepatic, hematologic, reproductive) | `textarea` |  |  |  |
| Hazardous Substance Occupational Exposure | Clinical Manifestations | `chelation_needed` | Chelation Therapy Indicated | `select` |  |  |  |
| Hazardous Substance Occupational Exposure | Work Restrictions and Reporting | `work_restriction` | Work Restriction | `select` |  |  |  |
| Hazardous Substance Occupational Exposure | Work Restrictions and Reporting | `osha_reportable` | OSHA reportable case (work-related illness affecting >3 days lost/restricted work — employer must record on OSHA 300 log) | `checkbox` |  |  |  |
| Hazardous Substance Occupational Exposure | Work Restrictions and Reporting | `workers_comp` | Workers compensation claim filed / in progress | `checkbox` |  |  |  |

### SUD Treatment Initiation — `toxicology_substance_use_treatment_cf`

Screen: 1 page(s) · 3 section(s) · 7 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Substance Use Disorder Treatment Initiation | OUD Treatment (MOUD) | `moud_choice` | Medication for Opioid Use Disorder (MOUD) | `select` |  |  |  |
| Substance Use Disorder Treatment Initiation | OUD Treatment (MOUD) | `cows_at_induction` | COWS Score at Induction (Clinical Opiate Withdrawal Scale; >8 = mild withdrawal; begin buprenorphine when COWS >8) | `number` |  |  |  |
| Substance Use Disorder Treatment Initiation | OUD Treatment (MOUD) | `starting_dose` | Starting Dose (buprenorphine: 2-4 mg test dose, then 8-16 mg target on day 1; titrate over 1-3 days to suppress cravings/withdrawal) | `text` |  |  |  |
| Substance Use Disorder Treatment Initiation | Alcohol Use Disorder Treatment | `aud_medication` | AUD Medication | `select` |  |  |  |
| Substance Use Disorder Treatment Initiation | Alcohol Use Disorder Treatment | `ciwa_protocol` | CIWA-Ar Score (Clinical Institute Withdrawal Assessment); protocol: CIWA >10 = lorazepam 2 mg q1h PRN; CIWA >15 = admit | `text` |  |  |  |
| Substance Use Disorder Treatment Initiation | Counseling and Recovery Support | `behavioral_treatment` | Behavioral Treatment Referral | `select` |  |  |  |
| Substance Use Disorder Treatment Initiation | Counseling and Recovery Support | `naloxone_prescribed` | Naloxone (Narcan) prescribed for patient and household members (SAMHSA recommendation: prescribe to all OUD patients) | `checkbox` |  |  |  |

### Toxicology Overdose — `toxicology_overdose_assessment_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Overdose and Poisoning Assessment | Exposure Details | `toxin_class` | Toxin / Drug Class | `select` |  |  |  |
| Overdose and Poisoning Assessment | Exposure Details | `route` | Route of Exposure | `select` |  |  |  |
| Overdose and Poisoning Assessment | Exposure Details | `estimated_dose` | Estimated Dose and Time of Ingestion (contact Poison Control: 1-800-222-1222 for management guidance) | `text` |  |  |  |
| Overdose and Poisoning Assessment | Exposure Details | `intentional` | Intent | `select` |  |  |  |
| Overdose and Poisoning Assessment | Toxidrome Assessment | `toxidrome_pattern` | Clinical Toxidrome | `select` |  |  |  |
| Overdose and Poisoning Assessment | Toxidrome Assessment | `vital_sign_abnormalities` | Vital Sign Abnormalities (temperature, HR, BP, RR, O2 sat — critical for toxidrome identification) | `textarea` |  |  |  |
| Overdose and Poisoning Assessment | Treatment | `decontamination` | GI Decontamination | `select` |  |  |  |
| Overdose and Poisoning Assessment | Treatment | `antidote` | Antidote / Specific Treatment (naloxone, NAC, atropine, fomepizole, Digibind, sodium bicarbonate, deferoxamine, flumazenil if needed) | `text` |  |  |  |
| Overdose and Poisoning Assessment | Treatment | `enhanced_elimination` | Enhanced elimination needed (hemodialysis for methanol, ethylene glycol, lithium, salicylates — threshold criteria met) | `checkbox` |  |  |  |

## Clinical Genetics

### Genetics Consultation — `clinical_genetics_hereditary_cf`

Screen: 1 page(s) · 3 section(s) · 6 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Clinical Genetics / Genetic Counseling Consultation | Referral Indication | `indication` | Indication for Referral | `select` |  |  |  |
| Clinical Genetics / Genetic Counseling Consultation | Three-Generation Pedigree | `cancer_history` | Cancer Family History (tumor type, age at diagnosis, relationship; bilateral/multiple primaries; Jewish ancestry — Ashkenazi BRCA prevalence 1:40) | `textarea` |  |  |  |
| Clinical Genetics / Genetic Counseling Consultation | Three-Generation Pedigree | `consanguinity` | Consanguinity | `select` |  |  |  |
| Clinical Genetics / Genetic Counseling Consultation | Three-Generation Pedigree | `ancestry` | Ethnic Background (Ashkenazi Jewish, Finnish, French-Canadian, African, South Asian — population-specific disease prevalence affects pretest probability and NBS panels) | `text` |  |  |  |
| Clinical Genetics / Genetic Counseling Consultation | Genetic Testing Plan | `testing_strategy` | Testing Strategy | `select` |  |  |  |
| Clinical Genetics / Genetic Counseling Consultation | Genetic Testing Plan | `vus_counseling` | Variant of Uncertain Significance (VUS) Counseling (classification may change; do not make clinical decisions based on VUS alone; annual reclassification check; encourage laboratory re-contact) | `textarea` |  |  |  |

### Hereditary Cancer Genetics — `clinical_genetics_cancer_hereditary_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hereditary Cancer Syndrome — Risk Assessment and Testing | Syndrome Assessment and Family History | `syndrome_type` | Suspected Hereditary Cancer Syndrome | `select` |  |  |  |
| Hereditary Cancer Syndrome — Risk Assessment and Testing | Syndrome Assessment and Family History | `pedigree` | 3-Generation Pedigree Summary (maternal and paternal lineage; cancer types, ages of onset, bilateral tumors, multiple primaries; identify all first and second-degree relatives with cancer; Ashkenazi Jewish ancestry; consanguinity; note deceased relatives and available tumor tissue for testing; NCCN Genetic/Familial High-Risk Assessment guidelines) | `textarea` |  |  |  |
| Hereditary Cancer Syndrome — Risk Assessment and Testing | Genetic Testing Plan | `testing_approach` | Testing Approach | `select` |  |  |  |
| Hereditary Cancer Syndrome — Risk Assessment and Testing | Genetic Testing Plan | `informed_consent` | Pre-test Counseling Documentation (informed consent; GINA (Genetic Information Nondiscrimination Act) explained — health insurance and employment protection; life/disability/long-term care insurance not protected; psychological impact of results; family implications; options for cascade testing of relatives; testing alternatives; planned post-result management if positive; time for decision-making if requested) | `text` |  |  |  |

### Hereditary Cancer Genetics (BRCA/Lynch) — `clinical_genetics_hereditary_cancer_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hereditary Cancer Syndromes — Testing Criteria and Risk Reduction | BRCA1/2 and PALB2 | `brca_testing` | BRCA Testing Criteria (NCCN 2024: genetic testing recommended for: breast cancer diagnosis <50 years; triple-negative breast cancer any age; bilateral breast cancer; breast + ovarian cancer (personal or family); male breast cancer; ovarian, fallopian tube, or peritoneal cancer (any); pancreatic or prostate cancer (high-grade) with FH; 2+ first-degree relatives with breast or ovarian cancer; FH suggesting hereditary syndrome; Ashkenazi Jewish ancestry with breast/ovarian cancer; MAINZ criteria; universal tumor testing: all ovarian + endometrial cancers tested for MMR (somatic + germline); multigene panel: BRCA1/2 + PALB2 + ATM + CHEK2 + RAD51C/D + STK11 (PJS) + CDH1 + PTEN (Cowden) + TP53 (Li-Fraumeni)) | `text` |  |  |  |
| Hereditary Cancer Syndromes — Testing Criteria and Risk Reduction | BRCA1/2 and PALB2 | `brca_management` | BRCA Mutation Management | `select` |  |  |  |
| Hereditary Cancer Syndromes — Testing Criteria and Risk Reduction | Lynch Syndrome Germline Testing and Counseling | `lynch_testing` | Lynch Germline Testing Indication | `select` |  |  |  |
| Hereditary Cancer Syndromes — Testing Criteria and Risk Reduction | Lynch Syndrome Germline Testing and Counseling | `vus` | Variant of Uncertain Significance (VUS) Management (VUS = variant where pathogenicity not yet classified; ~10-30% of panel tests; NCCN: manage based on PERSONAL/FAMILY history, NOT the VUS; do NOT offer prophylactic surgery for VUS alone; reclassification occurs as evidence accumulates (ClinVar, LOVD); recontact patient if reclassified; clinical context: if family history is compelling and VUS in plausible gene, may consider enhanced surveillance; genetic counseling required; discrimination protections: GINA (germline) — does NOT cover life/disability/LTC insurance; ACA prohibits health insurance discrimination) | `text` |  |  |  |

### Metabolic Genetics — `clinical_genetics_metabolic_cf`

Screen: 1 page(s) · 2 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Inborn Errors of Metabolism Assessment | Metabolic Diagnosis | `category` | Metabolic Category | `select` |  |  |  |
| Inborn Errors of Metabolism Assessment | Metabolic Diagnosis | `nbs_result` | Newborn Screen Result (NBS marker values; RUSP panel; confirmation testing required before clinical action) | `text` |  |  |  |
| Inborn Errors of Metabolism Assessment | Metabolic Management | `diet_restriction` | Dietary Restrictions (specific amino acid restriction; medical formula requirements; sick day plan — avoid fasting, increase calories; ER letter for metabolic crisis) | `textarea` |  |  |  |
| Inborn Errors of Metabolism Assessment | Metabolic Management | `enzyme_therapy` | Enzyme Replacement Therapy (ERT) or Substrate Reduction (agent, dose, frequency, infusion site; ADA monitoring; antibody formation surveillance) | `text` |  |  |  |
| Inborn Errors of Metabolism Assessment | Metabolic Management | `monitoring` | Metabolic Monitoring Plan (amino acid levels, acylcarnitines, ammonia, lactate/pyruvate, CBC, LFTs — frequency; age-specific normal ranges; development surveillance) | `text` |  |  |  |

### Newborn Screening (NBS / RUSP) — `clinical_genetics_newborn_screening_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Newborn Screening — RUSP, IEM Follow-Up, and WES in NICU | Newborn Screening Program Overview | `rusp` | RUSP (Recommended Uniform Screening Panel) (RUSP 2024: 37 core conditions; 26 secondary conditions; updated quarterly; PRIMARY METABOLIC CONDITIONS: AMINO ACID DISORDERS: PKU (phenylketonuria): PAH deficiency; Phe elevation; prevent intellectual disability with low-Phe diet + BH4 (sapropterin for BH4-responsive); MAPLE SYRUP URINE DISEASE (MSUD): branched-chain amino acid catabolism defect; protein restriction + thiamine for certain types; HOMOCYSTINURIA: CBS deficiency; methionine elevation; homocysteine restriction + B6 + betaine; FATTY ACID OXIDATION DEFECTS: MCAD (medium-chain acyl-CoA dehydrogenase): most common FAO; fasting intolerance; hypoketotic hypoglycemia; sudden death risk with illness; TREATMENT: avoid fasting; frequent feeds; cornstarch; L-carnitine supplementation; VLCAD: more severe; avoid fasting; MCT formula (bypass VLCAD); LCHAD: eye involvement; liver; peripheral neuropathy; ORGANIC ACIDEMIAS: PROPIONIC ACIDEMIA (PA), METHYLMALONIC ACIDEMIA (MMA): hyperammonemia crisis; protein restriction; B12 for responsive MMA; cobalamin supplementation; biotin; ISOVALERIC ACIDEMIA (IVA): glycine + carnitine; glutaric aciduria type I (GA-1): macrocephaly; striatal injury with febrile illness; high-carb, low-Lys diet; carnitine; HEMOGLOBIN: SCD (sickle cell disease) + SC + beta-thal; prophylactic penicillin age 2 months; immunizations; hydroxyurea | `text` |  |  |  |
| Newborn Screening — RUSP, IEM Follow-Up, and WES in NICU | Newborn Screening Program Overview | `nbs_conditions` | Other RUSP Core Conditions | `select` |  |  |  |
| Newborn Screening — RUSP, IEM Follow-Up, and WES in NICU | Follow-Up Protocols and WES in NICU | `followup_protocol` | NBS Follow-Up and Management Protocols (ABNORMAL NBS RESULT: contact family IMMEDIATELY (within 24-48h for urgent conditions); PROCESS: state public health lab contacts provider; NBS program often directly contacts family for urgent conditions; PRIMARY CARE PHYSICIAN ROLE: arrange urgent diagnostic testing; refer to metabolic specialist/clinical geneticist; DIAGNOSTIC CONFIRMATION: repeat plasma amino acids, acylcarnitines (MS/MS); urine organic acids (GC/MS); enzyme assay; molecular genetic testing; DO NOT DELAY: in metabolic emergencies (MSUD, PA, MMA, UCD): do not wait for genetic confirmation; treat emergently; ACUTE METABOLIC MANAGEMENT: stop protein temporarily; high caloric glucose infusion; carnitine supplementation; ammonia scavenger drugs (sodium benzoate + sodium phenylacetate = Ammonul for UCD); METABOLIC TEAM: dietitian + metabolic geneticist essential for ongoing management; FAMILY COUNSELING: autosomal recessive inheritance (PKU, MSUD, OA, FAO); 25% recurrence risk; carrier testing; prenatal diagnosis; NBS FALSE POSITIVES: common in prematurity, early collection, maternal conditions (maternal HCY for homocystinuria); always CONFIRM before treating; FALSE NEGATIVES: rare but occur; clinical suspicion overrides negative NBS; timing of sample collection critical (PKU: best >=24h after protein feeding) | `text` |  |  |  |
| Newborn Screening — RUSP, IEM Follow-Up, and WES in NICU | Follow-Up Protocols and WES in NICU | `wes_nicu` | Rapid Whole Exome Sequencing in NICU | `select` |  |  |  |

## Interventional Radiology

### Liver Biopsy (IR) — `ir_liver_biopsy_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Image-Guided Liver Biopsy Report | Pre-Procedure | `indication` | Indication for Biopsy | `text` |  |  |  |
| Image-Guided Liver Biopsy Report | Pre-Procedure | `inr_pre` | Pre-Procedure INR | `number` |  |  |  |
| Image-Guided Liver Biopsy Report | Pre-Procedure | `platelets_pre` | Pre-Procedure Platelets (k/μL) | `number` |  |  |  |
| Image-Guided Liver Biopsy Report | Pre-Procedure | `anticoagulation_held` | Anticoagulation held per protocol | `checkbox` |  |  |  |
| Image-Guided Liver Biopsy Report | Pre-Procedure | `approach` | Approach | `select` |  |  |  |
| Image-Guided Liver Biopsy Report | Biopsy Details | `needle_type` | Needle Type | `select` |  |  |  |
| Image-Guided Liver Biopsy Report | Biopsy Details | `passes` | Number of Passes | `number` |  |  |  |
| Image-Guided Liver Biopsy Report | Biopsy Details | `sample_adequacy` | Sample Adequacy (visual) | `select` |  |  |  |
| Image-Guided Liver Biopsy Report | Biopsy Details | `immediate_complications` | Immediate Complications | `select` |  |  |  |
| Image-Guided Liver Biopsy Report | Post-Procedure | `observation_period` | Observation Period | `text` |  |  |  |
| Image-Guided Liver Biopsy Report | Post-Procedure | `discharge_instructions` | Discharge Instructions / Restrictions | `textarea` |  |  |  |
| Image-Guided Liver Biopsy Report | Post-Procedure | `pathology_prelim` | Preliminary / Expected Pathology Findings | `text` |  |  |  |
| Image-Guided Liver Biopsy Report | Post-Procedure | `notes` | Impression and Plan | `textarea` |  |  |  |

### Peripheral Angio/Stent — `ir_peripheral_angioplasty_cf`

Screen: 1 page(s) · 3 section(s) · 18 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Peripheral Angioplasty / Stenting Report | Procedure Details | `indication` | Indication | `select` |  |  |  |
| Peripheral Angioplasty / Stenting Report | Procedure Details | `access_site` | Vascular Access Site | `select` |  |  |  |
| Peripheral Angioplasty / Stenting Report | Procedure Details | `sheath_size` | Sheath Size (Fr) | `text` |  |  |  |
| Peripheral Angioplasty / Stenting Report | Procedure Details | `contrast_volume` | Contrast Volume (mL) | `number` |  |  |  |
| Peripheral Angioplasty / Stenting Report | Procedure Details | `fluoroscopy_time` | Fluoroscopy Time (min) | `number` |  |  |  |
| Peripheral Angioplasty / Stenting Report | Lesion and Treatment | `target_vessel` | Target Vessel(s) | `text` |  |  |  |
| Peripheral Angioplasty / Stenting Report | Lesion and Treatment | `lesion_length` | Lesion Length (mm) | `number` |  |  |  |
| Peripheral Angioplasty / Stenting Report | Lesion and Treatment | `pre_stenosis` | Pre-Procedure Stenosis (%) | `number` |  |  |  |
| Peripheral Angioplasty / Stenting Report | Lesion and Treatment | `post_stenosis` | Residual Stenosis Post-Procedure (%) | `number` |  |  |  |
| Peripheral Angioplasty / Stenting Report | Lesion and Treatment | `balloon_type` | Balloon / DCB (drug-coated balloon) Size (mm × mm) | `text` |  |  |  |
| Peripheral Angioplasty / Stenting Report | Lesion and Treatment | `stent_placed` | Stent placed | `checkbox` |  |  |  |
| Peripheral Angioplasty / Stenting Report | Lesion and Treatment | `stent_details` | Stent Type and Size (if placed) | `text` |  |  |  |
| Peripheral Angioplasty / Stenting Report | Lesion and Treatment | `technical_success` | Technical success (<30% residual, no flow-limiting dissection) | `checkbox` |  |  |  |
| Peripheral Angioplasty / Stenting Report | Post-Procedure | `abi_post` | ABI Post-Procedure (target ≥0.9) | `number` |  |  |  |
| Peripheral Angioplasty / Stenting Report | Post-Procedure | `closure_device` | Closure Device / Method | `text` |  |  |  |
| Peripheral Angioplasty / Stenting Report | Post-Procedure | `complications` | Complications | `textarea` |  |  |  |
| Peripheral Angioplasty / Stenting Report | Post-Procedure | `anticoagulation` | Post-Procedure Antiplatelet / Anticoagulation Plan | `text` |  |  |  |
| Peripheral Angioplasty / Stenting Report | Post-Procedure | `notes` | Impression and Plan | `textarea` |  |  |  |

### Port / PICC Placement — `ir_port_placement_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Venous Port / PICC Placement Report | Device and Access | `device_type` | Device Type | `select` |  |  |  |
| Venous Port / PICC Placement Report | Device and Access | `indication` | Indication | `text` |  |  |  |
| Venous Port / PICC Placement Report | Device and Access | `access_vein` | Access Vein | `select` |  |  |  |
| Venous Port / PICC Placement Report | Device and Access | `ultrasound_guided` | Ultrasound guidance used for venous access | `checkbox` |  |  |  |
| Venous Port / PICC Placement Report | Technical Details | `catheter_tip_position` | Catheter Tip Position (fluoroscopy / CXR) | `select` |  |  |  |
| Venous Port / PICC Placement Report | Technical Details | `port_pocket_side` | Port Pocket Side (if port) | `select` |  |  |  |
| Venous Port / PICC Placement Report | Technical Details | `blood_return` | Good blood return and flush confirmed | `checkbox` |  |  |  |
| Venous Port / PICC Placement Report | Technical Details | `complications` | Complications (pneumothorax, arterial puncture, arrhythmia) | `textarea` |  |  |  |
| Venous Port / PICC Placement Report | Post-Procedure | `cxr_ordered` | Post-procedure CXR confirmed tip position | `checkbox` |  |  |  |
| Venous Port / PICC Placement Report | Post-Procedure | `notes` | Impression | `textarea` |  |  |  |

### Tumor Ablation — `ir_ablation_report_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Tumor Ablation Report | Target Lesion | `organ` | Organ | `select` |  |  |  |
| Tumor Ablation Report | Target Lesion | `tumor_size` | Tumor Size (mm) | `number` |  |  |  |
| Tumor Ablation Report | Target Lesion | `tumor_location` | Tumor Location (segment / pole / description) | `text` |  |  |  |
| Tumor Ablation Report | Target Lesion | `imaging_guidance` | Imaging Guidance | `select` |  |  |  |
| Tumor Ablation Report | Ablation Parameters | `ablation_type` | Ablation Modality | `select` |  |  |  |
| Tumor Ablation Report | Ablation Parameters | `probe_count` | Number of Probes / Antennas | `number` |  |  |  |
| Tumor Ablation Report | Ablation Parameters | `ablation_time` | Total Ablation Time (min) | `number` |  |  |  |
| Tumor Ablation Report | Ablation Parameters | `ablation_margin_mm` | Estimated Ablation Margin (mm) | `number` |  |  |  |
| Tumor Ablation Report | Ablation Parameters | `technical_success` | Technical success (≥5 mm margin achieved on imaging) | `checkbox` |  |  |  |
| Tumor Ablation Report | Post-Procedure | `complications` | Complications | `textarea` |  |  |  |
| Tumor Ablation Report | Post-Procedure | `followup_imaging` | Follow-Up Imaging Plan (CT/MRI at 1 month, then q3 months × 1 yr) | `text` |  |  |  |
| Tumor Ablation Report | Post-Procedure | `notes` | Impression and Plan | `textarea` |  |  |  |

### UFE Report — `uterine_fibroid_embolization_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| UFE Report | Pre-Procedure Assessment | `symptoms` | Primary Indication | `select` |  |  |  |
| UFE Report | Pre-Procedure Assessment | `uterine_size` | Uterine Size on MRI (cm) | `text` |  |  |  |
| UFE Report | Pre-Procedure Assessment | `dominant_fibroid_size` | Dominant Fibroid Diameter (cm) | `number` |  |  |  |
| UFE Report | Pre-Procedure Assessment | `fibroid_location` | Fibroid Location (FIGO) | `select` |  |  |  |
| UFE Report | Embolization Details | `access` | Vascular Access | `select` |  |  |  |
| UFE Report | Embolization Details | `embolic_agent` | Embolic Agent | `select` |  |  |  |
| UFE Report | Embolization Details | `bilateral_embolization` | Bilateral uterine artery embolization completed | `checkbox` |  |  |  |
| UFE Report | Embolization Details | `endpoint` | Embolization Endpoint | `select` |  |  |  |
| UFE Report | Embolization Details | `contrast_volume` | Contrast Volume (mL) | `number` |  |  |  |
| UFE Report | Embolization Details | `fluoroscopy_time` | Fluoroscopy Time (min) | `number` |  |  |  |
| UFE Report | Post-Procedure | `pain_control_plan` | Post-Procedure Pain Control Plan | `text` |  |  |  |
| UFE Report | Post-Procedure | `complications` | Complications | `textarea` |  |  |  |
| UFE Report | Post-Procedure | `followup_mri_ordered` | Follow-up MRI ordered (3-6 months) | `checkbox` |  |  |  |
| UFE Report | Post-Procedure | `notes` | Impression and Plan | `textarea` |  |  |  |

## Medical Genetics

### Carrier Screening — `carrier_screening_cf`

Screen: 1 page(s) · 3 section(s) · 8 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Preconception / Carrier Screening | Screening Panel | `screening_type` | Carrier Screening Approach | `select` |  |  |  |
| Preconception / Carrier Screening | Screening Panel | `both_partners` | Both partners being screened (couples screening — identifies at-risk couples directly) | `checkbox` |  |  |  |
| Preconception / Carrier Screening | Key Conditions Counseled | `cf_result` | Cystic Fibrosis (CFTR) | `select` |  |  |  |
| Preconception / Carrier Screening | Key Conditions Counseled | `sma_result` | Spinal Muscular Atrophy (SMN1) | `select` |  |  |  |
| Preconception / Carrier Screening | Key Conditions Counseled | `fragile_x` | Fragile X Premutation (FMR1) — offered to women | `select` |  |  |  |
| Preconception / Carrier Screening | Key Conditions Counseled | `hemoglobinopathy` | Hemoglobinopathy Screen (CBC + Hb electrophoresis) | `select` |  |  |  |
| Preconception / Carrier Screening | Reproductive Options (if at-risk couple identified) | `at_risk_couple` | At-risk couple identified (both carriers of same autosomal recessive condition — 25% risk per pregnancy) | `checkbox` |  |  |  |
| Preconception / Carrier Screening | Reproductive Options (if at-risk couple identified) | `options_counseled` | Reproductive Options Counseled (prenatal diagnosis via CVS/amnio, IVF + PGT-M, gamete donation, adoption, acceptance of risk) | `textarea` |  |  |  |

### Hereditary Cancer Genetics — `hereditary_cancer_genetics_cf`

Screen: 1 page(s) · 4 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hereditary Cancer Genetics Consultation | Referral Indication | `referral_reason` | Reason for Genetic Counseling | `select` |  |  |  |
| Hereditary Cancer Genetics Consultation | Referral Indication | `cancer_type_patient` | Patient's Own Cancer History (if any) | `text` |  |  |  |
| Hereditary Cancer Genetics Consultation | Three-Generation Pedigree Summary | `maternal_cancers` | Maternal Lineage Cancer History (type, age) | `textarea` |  |  |  |
| Hereditary Cancer Genetics Consultation | Three-Generation Pedigree Summary | `paternal_cancers` | Paternal Lineage Cancer History (type, age) | `textarea` |  |  |  |
| Hereditary Cancer Genetics Consultation | Three-Generation Pedigree Summary | `cancer_pattern` | Pedigree Pattern Suggests | `select` |  |  |  |
| Hereditary Cancer Genetics Consultation | Genetic Testing | `testing_recommended` | Germline genetic testing recommended | `checkbox` |  |  |  |
| Hereditary Cancer Genetics Consultation | Genetic Testing | `panel_type` | Testing Platform / Panel | `select` |  |  |  |
| Hereditary Cancer Genetics Consultation | Genetic Testing | `affected_relative_first` | Recommend testing affected relative first (highest yield) | `checkbox` |  |  |  |
| Hereditary Cancer Genetics Consultation | Genetic Testing | `lab_company` | Testing Laboratory | `text` |  |  |  |
| Hereditary Cancer Genetics Consultation | Surveillance / Prevention Recommendations | `mri_breast` | Annual breast MRI (if BRCA1/2 or lifetime risk ≥20%) | `checkbox` |  |  |  |
| Hereditary Cancer Genetics Consultation | Surveillance / Prevention Recommendations | `colonoscopy_lynch` | Colonoscopy interval (Lynch: q1-2yr; FAP: annual flex-sig) | `text` |  |  |  |
| Hereditary Cancer Genetics Consultation | Surveillance / Prevention Recommendations | `rrso` | Risk-reducing salpingo-oophorectomy (RRSO) discussed (BRCA1 35-40 yr, BRCA2 40-45 yr) | `checkbox` |  |  |  |
| Hereditary Cancer Genetics Consultation | Surveillance / Prevention Recommendations | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Pediatric Genetics — `pediatric_genetics_cf`

Screen: 1 page(s) · 4 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Genetics / Dysmorphology Consultation | Indication and History | `indication` | Reason for Genetics Consult | `select` |  |  |  |
| Pediatric Genetics / Dysmorphology Consultation | Indication and History | `family_history` | Family History (consanguinity, ethnicity, prior affected children) | `textarea` |  |  |  |
| Pediatric Genetics / Dysmorphology Consultation | Indication and History | `prenatal_exposures` | Prenatal History (teratogen exposure, infections, complications) | `textarea` |  |  |  |
| Pediatric Genetics / Dysmorphology Consultation | Dysmorphic Feature Inventory | `head_shape` | Head Shape (brachycephaly, dolichocephaly, microcephaly) | `text` |  |  |  |
| Pediatric Genetics / Dysmorphology Consultation | Dysmorphic Feature Inventory | `facial_features` | Facial Features (hypertelorism, synophrys, epicanthal folds, low-set ears, micrognathia) | `textarea` |  |  |  |
| Pediatric Genetics / Dysmorphology Consultation | Dysmorphic Feature Inventory | `limbs_hands` | Limb / Hand Findings (clinodactyly, polydactyly, brachydactyly, single palmar crease) | `textarea` |  |  |  |
| Pediatric Genetics / Dysmorphology Consultation | Dysmorphic Feature Inventory | `skin_findings` | Skin Findings (cafe-au-lait spots, ash leaf macules, axillary freckling) | `text` |  |  |  |
| Pediatric Genetics / Dysmorphology Consultation | Diagnostic Workup | `cma_ordered` | Chromosomal microarray (CMA) — first-tier for ID/ASD/MCA (15-20% yield) | `checkbox` |  |  |  |
| Pediatric Genetics / Dysmorphology Consultation | Diagnostic Workup | `exome_ordered` | Clinical exome / genome sequencing (if CMA negative + high suspicion; 25-40% yield) | `checkbox` |  |  |  |
| Pediatric Genetics / Dysmorphology Consultation | Diagnostic Workup | `metabolic_panel` | Metabolic workup (lactate, pyruvate, ammonia, amino acids, organic acids, urine OA) if IEM suspected | `checkbox` |  |  |  |
| Pediatric Genetics / Dysmorphology Consultation | Diagnostic Workup | `karyotype_ordered` | Karyotype (if Down/Turner/Klinefelter clinically suspected) | `checkbox` |  |  |  |
| Pediatric Genetics / Dysmorphology Consultation | Diagnosis and Plan | `suspected_diagnosis` | Clinical Diagnosis or Suspected Syndrome | `text` |  |  |  |
| Pediatric Genetics / Dysmorphology Consultation | Diagnosis and Plan | `notes` | Assessment and Plan / Referrals | `textarea` |  |  |  |

### Pharmacogenomics — `pharmacogenomics_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pharmacogenomics Consultation | Referral Indication | `referral_reason` | Reason for PGx Testing | `select` |  |  |  |
| Pharmacogenomics Consultation | Referral Indication | `prior_drug_reactions` | Prior Adverse Drug Reactions / Non-Response | `textarea` |  |  |  |
| Pharmacogenomics Consultation | Key CYP Phenotype Results | `cyp2d6` | CYP2D6 Phenotype | `select` |  |  |  |
| Pharmacogenomics Consultation | Key CYP Phenotype Results | `cyp2c19` | CYP2C19 Phenotype | `select` |  |  |  |
| Pharmacogenomics Consultation | Key CYP Phenotype Results | `cyp2c9` | CYP2C9 Phenotype (warfarin, NSAIDs) | `select` |  |  |  |
| Pharmacogenomics Consultation | Key CYP Phenotype Results | `slco1b1` | SLCO1B1 (statin myopathy risk) | `select` |  |  |  |
| Pharmacogenomics Consultation | Drug Therapy Recommendations | `actionable_findings` | Actionable PGx Findings and Drug Recommendations | `textarea` |  |  |  |
| Pharmacogenomics Consultation | Drug Therapy Recommendations | `ehr_flag` | PGx results added to EHR for future prescribing alerts | `checkbox` |  |  |  |
| Pharmacogenomics Consultation | Drug Therapy Recommendations | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Prenatal Genetics — `prenatal_genetics_cf`

Screen: 1 page(s) · 4 section(s) · 9 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Prenatal Genetic Counseling | Indication for Prenatal Genetics | `indication` | Indication | `select` |  |  |  |
| Prenatal Genetic Counseling | Indication for Prenatal Genetics | `ga_weeks` | Gestational Age (weeks) | `number` |  |  |  |
| Prenatal Genetic Counseling | cfDNA / Serum Screen Results | `nipt_result` | cfDNA / NIPT Result | `select` |  |  |  |
| Prenatal Genetic Counseling | cfDNA / Serum Screen Results | `nipt_limitation_counseled` | NIPT is a SCREENING test — positive must be confirmed by diagnostic testing (CVS / amnio) | `checkbox` |  |  |  |
| Prenatal Genetic Counseling | Diagnostic Testing | `diagnostic_offered` | Invasive diagnostic testing offered and discussed | `checkbox` |  |  |  |
| Prenatal Genetic Counseling | Diagnostic Testing | `diagnostic_chosen` | Diagnostic Test Chosen | `select` |  |  |  |
| Prenatal Genetic Counseling | Diagnostic Testing | `karyotype_cma` | Test Ordered on Sample | `select` |  |  |  |
| Prenatal Genetic Counseling | Plan | `mfm_referral` | MFM (maternal-fetal medicine) referral for level II anatomy ultrasound / fetal echocardiography | `checkbox` |  |  |  |
| Prenatal Genetic Counseling | Plan | `notes` | Assessment and Plan | `textarea` |  |  |  |

## Medical Oncology

### Colorectal Cancer — `medical_oncology_colorectal_cf`

Screen: 1 page(s) · 2 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Colorectal Cancer — Systemic Therapy and Molecular Profile | Molecular and MSI Profile | `ras_braf` | RAS/BRAF Status (required for systemic therapy selection) | `select` |  |  |  |
| Colorectal Cancer — Systemic Therapy and Molecular Profile | Molecular and MSI Profile | `msi` | MSI / MMR Status | `select` |  |  |  |
| Colorectal Cancer — Systemic Therapy and Molecular Profile | Molecular and MSI Profile | `her2` | HER2 Amplification | `select` |  |  |  |
| Colorectal Cancer — Systemic Therapy and Molecular Profile | Chemotherapy Regimen | `line` | Line of Therapy | `select` |  |  |  |
| Colorectal Cancer — Systemic Therapy and Molecular Profile | Chemotherapy Regimen | `resectability` | Metastatic Disease Resectability Assessment | `select` |  |  |  |

### Immunotherapy / irAE — `medical_oncology_immunotherapy_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Immunotherapy — irAE Assessment and Management | Immunotherapy Agent | `checkpoint_inhibitor` | Checkpoint Inhibitor (CPI) | `select` |  |  |  |
| Immunotherapy — irAE Assessment and Management | Immunotherapy Agent | `cycles_completed` | Cycles Completed | `number` |  |  |  |
| Immunotherapy — irAE Assessment and Management | irAE Assessment | `irae_type` | Active irAE Type | `select` |  |  |  |
| Immunotherapy — irAE Assessment and Management | irAE Assessment | `ctcae_grade` | CTCAE Grade of irAE | `select` |  |  |  |

### Lung Cancer — `medical_oncology_lung_cancer_cf`

Screen: 1 page(s) · 3 section(s) · 6 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Lung Cancer — Staging and Systemic Therapy | Histology and Molecular Profile | `histology` | Histologic Type | `select` |  |  |  |
| Lung Cancer — Staging and Systemic Therapy | Histology and Molecular Profile | `molecular` | Driver Mutation / Molecular Target | `select` |  |  |  |
| Lung Cancer — Staging and Systemic Therapy | Histology and Molecular Profile | `pdl1` | PD-L1 TPS (Tumor Proportion Score) | `select` |  |  |  |
| Lung Cancer — Staging and Systemic Therapy | Staging (AJCC 9th) | `stage` | Clinical Stage | `select` |  |  |  |
| Lung Cancer — Staging and Systemic Therapy | First-Line Systemic Therapy | `regimen` | Treatment Regimen (agent, dose, cycle length; EGFR/ALK/ROS1: appropriate TKI; KRAS G12C: carboplatin/pem/pembro then switch at progression; SCLC: EP + atezolizumab; oligometastatic strategies) | `text` |  |  |  |
| Lung Cancer — Staging and Systemic Therapy | First-Line Systemic Therapy | `response_monitoring` | Response Monitoring (CT C/A/P every 2 cycles; PET if needed; liquid biopsy for acquired resistance detection; CNS MRI if symptomatic or driver mutation) | `text` |  |  |  |

### Metastatic Breast Cancer — `medical_oncology_breast_cancer_advanced_cf`

Screen: 1 page(s) · 2 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Advanced / Metastatic Breast Cancer — Systemic Therapy | Receptor Status and Biology | `subtype` | Breast Cancer Subtype | `select` |  |  |  |
| Advanced / Metastatic Breast Cancer — Systemic Therapy | Receptor Status and Biology | `her2_status` | HER2 Status (IHC/ISH) | `select` |  |  |  |
| Advanced / Metastatic Breast Cancer — Systemic Therapy | Receptor Status and Biology | `brca_status` | BRCA Germline Status | `select` |  |  |  |
| Advanced / Metastatic Breast Cancer — Systemic Therapy | Systemic Treatment Plan | `line` | Line of Therapy | `select` |  |  |  |
| Advanced / Metastatic Breast Cancer — Systemic Therapy | Systemic Treatment Plan | `bone_mets_management` | Bone Metastases Management (denosumab 120 mg monthly or zoledronic acid monthly then q3 months; RANKL vs. bisphosphonate; dental evaluation before starting; jaw osteonecrosis risk; hypocalcemia supplement Ca/Vit D) | `text` |  |  |  |

### Prostate Cancer — `medical_oncology_prostate_cancer_cf`

Screen: 1 page(s) · 3 section(s) · 6 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Prostate Cancer — Metastatic and Castration-Resistant (mCRPC) | Disease State Classification | `stage` | Disease Stage | `select` |  |  |  |
| Prostate Cancer — Metastatic and Castration-Resistant (mCRPC) | Disease State Classification | `adt` | ADT Backbone (LHRH agonist or antagonist; bilateral orchiectomy; duration; testosterone level confirmation <50 ng/dL = castrate) | `text` |  |  |  |
| Prostate Cancer — Metastatic and Castration-Resistant (mCRPC) | Molecular and Biomarker Status | `brca_hrd` | HRR Gene Status (germline + somatic testing) | `select` |  |  |  |
| Prostate Cancer — Metastatic and Castration-Resistant (mCRPC) | Molecular and Biomarker Status | `msi_tmb` | MSI / TMB Status | `select` |  |  |  |
| Prostate Cancer — Metastatic and Castration-Resistant (mCRPC) | Systemic Treatment | `mhspc_regimen` | mHSPC Treatment Intensification (beyond ADT alone) | `select` |  |  |  |
| Prostate Cancer — Metastatic and Castration-Resistant (mCRPC) | Systemic Treatment | `psma_therapy` | 177Lu-PSMA-617 (lutetium-PSMA; VISION trial; mCRPC after ARSI + taxane; PSMA PET positive; dosimetry-selected; renal and salivary gland toxicity monitoring; q6 weeks × 6 cycles) | `text` |  |  |  |

## OB/GYN

### Contraception — `obstetrics_contraception_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Contraception — Options and Counseling | Contraception Methods and Efficacy | `contra_f1` | Contraception Overview: PEARL INDEX: Pregnancies Per 100 Women-Years Typical Use; EFFECTIVENESS TIERS: TIER 1 LARC (Most Effective Over 99 pct; User-Independent): IUDs + Implant; TIER 2 INJECTABLE/PATCH/RING (91-99 pct Typical; 99 pct Perfect Use): DMPA Patch NuvaRing Pills; TIER 3 BARRIER (Typical 82-88 pct Condom 85 pct): Condom Diaphragm Sponge; TIER 4 Behavioral (Typical 76-88 pct); INTRAUTERINE DEVICES (IUD): HORMONAL (Mirena 52 mcg LNG 5-8Y; Kyleena 19.5 mcg 5Y; Liletta 7Y; Skyla 13.5 mcg 3Y; Amenorrhea 20-25 pct; Decreased Dysmenorrhea; Treats AUB/HMB); COPPER PARAGARD (Non-Hormonal 10Y; Emergency Contraception if Within 5D; Heavier Cramping); NEXPLANON IMPLANT (68 mg Etonogestrel; Subderm Upper Arm; 3Y; Most Effective 99.9 pct; Irregular Bleeding Most Common; No Estrogen); COMBINED ORAL CONTRACEPTIVE (COC): VTE RISK (3-4x; Drospirenone Desogestrel Higher; Estrogen Dose Dependent; ABSOLUTE CI: Personal VTE History Migraine with Aura Stroke; Smoker Over 35 Heavy); PROGESTIN-ONLY PILL (POP Minipill; Norethindrone; Desogestrel Slynd 24-4 Pack; Safe Breastfeeding; Safe VTE History Migraine with Aura; Must Take Same Time QD 3H Window; Irregular Spotting) | `text` |  |  |  |
| Contraception — Options and Counseling | Contraception Methods and Efficacy | `contra_f2` | Hormonal Methods and Emergency Contraception | `select` |  |  |  |

### Gestational Diabetes — `obgyn_gestational_diabetes_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Gestational Diabetes Mellitus GDM — Screening, Glycemic Control, and Outcomes | Screening, Diagnosis, and Pathophysiology | `gdm_f1` | Gestational Diabetes Evaluation: EPIDEMIOLOGY (7-10 pct US PREGNANCIES; INCREASING INCIDENCE OBESITY; MOST COMMON MEDICAL COMPLICATION PREGNANCY; DISPARITIES: HISPANIC ASIAN PACIFIC ISLANDER NATIVE AMERICAN HIGHER RISK; PATHOPHYSIOLOGY (NORMAL PREGNANCY: INSULIN RESISTANCE INCREASES THIRD TRIMESTER; COUNTERBALANCED BY INCREASED BETA CELL FUNCTION; GDM: INSUFFICIENT BETA CELL COMPENSATION FOR INSULIN RESISTANCE; PLACENTAL HORMONES HPL PROGESTERONE CORTISOL CONTRIBUTE; RISK FACTORS (OBESITY BMI OVER 30; AGE OVER 35; PRIOR GDM OR MACROSOMIC INFANT; FAMILY HISTORY T2DM FIRST-DEGREE RELATIVE; POLYCYSTIC OVARY SYNDROME PCOS; PREDIABETES; MULTIPLE GESTATION; HIGH-RISK ETHNICITY; PRIOR STILLBIRTH; SCREENING (ALL PREGNANT 24-28 WEEKS; EARLY SCREENING RISK FACTORS (PREPREGNANCY DIABETES SCREENING; GLUCOSE CHALLENGE TEST GCT ONE-STEP (NON-FASTING 50 g ORAL GLUCOSE; 1-HOUR PLASMA GLUCOSE; THRESHOLD 130-140 mg/dL SCREEN POSITIVE; SENSITIVITY VARIES THRESHOLD; DIAGNOSTIC ORAL GLUCOSE TOLERANCE TEST OGTT THREE-HOUR 100 g (FASTING; THRESHOLD CARPENTER-COUSTAN: FASTING 95 DBH1 180 DBH2 155 DBH3 140 mg/dL TWO OR MORE ABNORMAL GDM; NDDG CRITERIA SLIGHTLY DIFFERENT; ALTERNATIVE ONE-STEP 75 g OGTT IADPSG CRITERIA (FASTING 92 1H 180 2H 153 mg/dL; ONE ABNORMAL VALUE DIAGNOSTIC; NOT UNIVERSAL STANDARD US; GLYCATED HEMOGLOBIN HBA1C (NOT PREFERRED FOR DIAGNOSIS ANEMIA DILUTION) | `text` |  |  |  |
| Gestational Diabetes Mellitus GDM — Screening, Glycemic Control, and Outcomes | Screening, Diagnosis, and Pathophysiology | `gdm_f2` | Glycemic Management and Perinatal Outcomes | `select` |  |  |  |

### Postpartum Hemorrhage — `obgyn_postpartum_hemorrhage_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Postpartum Hemorrhage PPH — Recognition, Uterotonic Therapy, and Surgical Control | Definition, Causes, and Risk Factors | `pph_f1` | Postpartum Hemorrhage Evaluation: EPIDEMIOLOGY (LEADING CAUSE MATERNAL MORTALITY GLOBALLY; 5-8 pct DELIVERIES; MOST PREVENTABLE MATERNAL DEATH; SIGNIFICANT DISPARITIES RACIAL; DEFINITION (CUMULATIVE BLOOD LOSS OVER 1000 mL Or BLOOD LOSS ASSOCIATED SIGNS SYMPTOMS HYPOVOLEMIA WITHIN 24H DELIVERY REGARDLESS ROUTE; OLDER DEFINITION OVER 500 mL VAGINAL OVER 1000 mL CESAREAN LESS USED; PRIMARY PPH: WITHIN 24H DELIVERY; SECONDARY PPH: 24H TO 12 WEEKS; CAUSES 4 Ts (TONE 80 pct: UTERINE ATONY MOST COMMON; FAILURE UTERUS CONTRACT; RISK FACTORS (OVERDISTENSION TWINS POLYHYDRAMNIOS; PROLONGED LABOR; CHORIOAMNIONITIS; HIGH PARITY; PREVIOUS PPH; UTERINE FIBROIDS; TOCOLYTICS MAGNESIUM HALOGENATED ANESTHETICS; TRAUMA 20 pct: LACERATIONS CERVICAL VAGINAL PERINEAL; UTERINE RUPTURE; EPISIOTOMY; UTERINE INVERSION; TISSUE 10 pct: RETAINED PLACENTA Or MEMBRANES; PLACENTA ACCRETA SPECTRUM PAS; THROMBIN 1 pct: COAGULOPATHY: DIC PREECLAMPSIA HELLP; AFIBRINOGENEMIA; VON WILLEBRAND DISEASE; ANTICOAGULATION; RISK ASSESSMENT (ANTENATAL: PLACENTA PREVIA ACCRETA PRIOR UTERINE SURGERY FIBROIDS MULTIPLE GESTATION GRAND MULTIPARITY HIGH BMI; INTRAPARTUM: PROLONGED LABOR CHORIOAMNIONITIS AUGMENTATION GENERAL ANESTHESIA; ACTIVE MANAGEMENT THIRD STAGE (UTEROTONIC IMMEDIATELY DELIVERY SHOULDERS; OXYTOCIN 10 IU IM STANDARD; CONTROLLED CORD TRACTION; UTERINE MASSAGE; DELAYED CORD CLAMPING NOT CONTRAINDICATED; REDUCES PPH 60 pct) | `text` |  |  |  |
| Postpartum Hemorrhage PPH — Recognition, Uterotonic Therapy, and Surgical Control | Definition, Causes, and Risk Factors | `pph_f2` | Uterotonic, Surgical, and Transfusion Management | `select` |  |  |  |

### Preeclampsia — `obgyn_preeclampsia_eclampsia_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Preeclampsia and Eclampsia — Diagnosis, Severity, and Management | Diagnosis, Classification, and Pathophysiology | `pree_f1` | Preeclampsia Evaluation: EPIDEMIOLOGY (5-8 pct PREGNANCIES WORLDWIDE; LEADING CAUSE MATERNAL MORBIDITY MORTALITY; DISPARITIES AFRICAN AMERICAN WOMEN 3x HIGHER MORTALITY; PRIMIPAROUS MULTIPLE GESTATION PRIOR PREECLAMPSIA CHRONIC HTN DIABETES OBESITY THROMBOPHILIA AUTOIMMUNE; PATHOPHYSIOLOGY (ABNORMAL PLACENTATION DEFECTIVE TROPHOBLAST INVASION SPIRAL ARTERIES; ANTI-ANGIOGENIC FACTORS: SOLUBLE FLT-1 sEng ELEVATED MATERNAL CIRCULATION; ENDOTHELIAL DYSFUNCTION SYSTEMIC; OXIDATIVE STRESS INFLAMMATION; MULTI-ORGAN EFFECT (HYPERTENSION PROTEINURIA THROMBOCYTOPENIA RENAL HEPATIC NEUROLOGIC; DIAGNOSTIC CRITERIA (HYPERTENSION: BP OVER 140/90 ON TWO OCCASIONS 4 HOURS APART; AFTER 20 WEEKS GESTATION; PROTEINURIA: OVER 300 mg/24H URINE; PROTEIN/CREATININE RATIO OVER 0.3; DIPSTICK 2+ IF QUANTITATIVE UNAVAILABLE; SEVERE FEATURES: SBP OVER 160 Or DBP OVER 110 CONFIRMED; THROMBOCYTOPENIA PLATELETS UNDER 100000; RENAL INSUFFICIENCY: CREATININE OVER 1.1 Or DOUBLE BASELINE; LIVER ENZYMES ELEVATED TWICE NORMAL; PULMONARY EDEMA; NEW-ONSET HEADACHE VISUAL DISTURBANCE; PREECLAMPSIA WITHOUT SEVERE FEATURES: ABOVE CRITERIA NO SEVERE; WITH SEVERE FEATURES: ANY SEVERE CRITERIA PRESENT; DIFFERENTIATE: GESTATIONAL HYPERTENSION NO PROTEINURIA NO ORGAN INVOLVEMENT; CHRONIC HYPERTENSION PRE-EXISTING BEFORE 20 WEEKS; SUPERIMPOSED PREECLAMPSIA ON CHRONIC HTN; HELLP SYNDROME (HEMOLYSIS ELEVATED LIVER ENZYMES LOW PLATELETS; SEVERE VARIANT; DELIVERS EVEN PREMATURE) | `text` |  |  |  |
| Preeclampsia and Eclampsia — Diagnosis, Severity, and Management | Diagnosis, Classification, and Pathophysiology | `pree_f2` | Treatment, Eclampsia, and Delivery | `select` |  |  |  |

### Prenatal Care Follow-Up — `prenatal_care_followup_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Prenatal Care Follow-Up Visit | Patient & Pregnancy Status | `patientId` | Patient | `typeahead` | Y |  |  |
| Prenatal Care Follow-Up Visit | Patient & Pregnancy Status | `visitDate` | Visit Date | `date` | Y |  |  |
| Prenatal Care Follow-Up Visit | Patient & Pregnancy Status | `provider` | OB/GYN / Midwife | `typeahead` | Y |  |  |
| Prenatal Care Follow-Up Visit | Patient & Pregnancy Status | `ga` | Gestational Age (weeks + days) | `text` | Y |  |  |
| Prenatal Care Follow-Up Visit | Patient & Pregnancy Status | `edd` | Estimated Due Date (EDD) | `date` | Y |  |  |
| Prenatal Care Follow-Up Visit | Patient & Pregnancy Status | `gravida` | Obstetric History (GTPAL) | `text` | Y |  |  |
| Prenatal Care Follow-Up Visit | Patient & Pregnancy Status | `weight` | Weight Today (lbs) | `number` |  |  |  |
| Prenatal Care Follow-Up Visit | Patient & Pregnancy Status | `bp` | Blood Pressure (mmHg) | `text` |  |  |  |
| Prenatal Care Follow-Up Visit | Prenatal Assessment | `vitalFetal` | Fetal & Uterine Assessment | `textarea` | Y |  |  |
| Prenatal Care Follow-Up Visit | Prenatal Assessment | `labs` | 28-Week Labs & Screening | `textarea` | Y |  |  |
| Prenatal Care Follow-Up Visit | Gestational Diabetes Management & Birth Plan | `gdmPlan` | GDM Management Plan (if applicable) | `textarea` | Y |  |  |
| Prenatal Care Follow-Up Visit | Gestational Diabetes Management & Birth Plan | `plan` | Overall Plan & Next Visit | `textarea` | Y |  |  |

## Preventive

### Annual Wellness — `annual_wellness_cf`

Screen: 1 page(s) · 4 section(s) · 22 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Annual Wellness Visit (AWV/IPPE) | Visit Type & Patient | `patientId` | Patient | `typeahead` | Y |  |  |
| Annual Wellness Visit (AWV/IPPE) | Visit Type & Patient | `visitDate` | Visit Date | `date` | Y |  |  |
| Annual Wellness Visit (AWV/IPPE) | Visit Type & Patient | `awvType` | Visit Type | `select` | Y |  |  |
| Annual Wellness Visit (AWV/IPPE) | Visit Type & Patient | `lastPreventiveDate` | Last Preventive Visit Date | `date` |  |  |  |
| Annual Wellness Visit (AWV/IPPE) | Health Status Review | `selfRatedHealth` | Self-Rated Health Status | `select` |  |  |  |
| Annual Wellness Visit (AWV/IPPE) | Health Status Review | `functionalStatus` | Functional Status (ADLs) | `select` |  |  |  |
| Annual Wellness Visit (AWV/IPPE) | Health Status Review | `mobilityAssessment` | Mobility / Gait | `select` |  |  |  |
| Annual Wellness Visit (AWV/IPPE) | Health Status Review | `fallsHistory` | Falls in Last 12 Months | `select` |  |  |  |
| Annual Wellness Visit (AWV/IPPE) | Health Status Review | `cognitiveScreening` | Cognitive Screening | `select` |  |  |  |
| Annual Wellness Visit (AWV/IPPE) | Health Status Review | `hearingVision` | Hearing / Vision Status | `textarea` |  |  |  |
| Annual Wellness Visit (AWV/IPPE) | Safety & Social Determinants | `homeSafety` | Home Safety | `select` |  |  |  |
| Annual Wellness Visit (AWV/IPPE) | Safety & Social Determinants | `socialIsolation` | Social Isolation Risk | `select` |  |  |  |
| Annual Wellness Visit (AWV/IPPE) | Safety & Social Determinants | `foodInsecurity` | Food Insecurity | `select` |  |  |  |
| Annual Wellness Visit (AWV/IPPE) | Safety & Social Determinants | `transportationBarriers` | Transportation barriers identified | `checkbox` |  |  |  |
| Annual Wellness Visit (AWV/IPPE) | Safety & Social Determinants | `medicationSafety` | High-risk medication review completed (Beers Criteria for 65+) | `checkbox` |  |  |  |
| Annual Wellness Visit (AWV/IPPE) | Safety & Social Determinants | `abuseScreening` | Elder Abuse / Neglect Screening | `select` |  |  |  |
| Annual Wellness Visit (AWV/IPPE) | Personalized Prevention Plan | `screeningsOrdered` | Screenings Ordered / Recommended | `textarea` |  |  |  |
| Annual Wellness Visit (AWV/IPPE) | Personalized Prevention Plan | `immunizationsGiven` | Immunizations Given / Recommended | `textarea` |  |  |  |
| Annual Wellness Visit (AWV/IPPE) | Personalized Prevention Plan | `healthGoals` | Health Goals (Patient-Identified) | `textarea` |  |  |  |
| Annual Wellness Visit (AWV/IPPE) | Personalized Prevention Plan | `interventions` | Recommended Interventions | `textarea` |  |  |  |
| Annual Wellness Visit (AWV/IPPE) | Personalized Prevention Plan | `referrals` | Referrals Made | `textarea` |  |  |  |
| Annual Wellness Visit (AWV/IPPE) | Personalized Prevention Plan | `awvNotes` | AWV Notes | `textarea` |  |  |  |

### Growth Chart — `growth_chart_cf`

Screen: 1 page(s) · 2 section(s) · 16 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Growth Chart | Growth Measurements | `patientId` | Patient | `typeahead` | Y |  |  |
| Pediatric Growth Chart | Growth Measurements | `measurementDate` | Measurement Date | `date` | Y |  |  |
| Pediatric Growth Chart | Growth Measurements | `ageMonths` | Age (months) | `number` |  |  |  |
| Pediatric Growth Chart | Growth Measurements | `weightKg` | Weight (kg) | `number` |  |  |  |
| Pediatric Growth Chart | Growth Measurements | `weightPercentile` | Weight Percentile | `number` |  |  |  |
| Pediatric Growth Chart | Growth Measurements | `heightCm` | Height / Length (cm) | `number` |  |  |  |
| Pediatric Growth Chart | Growth Measurements | `heightPercentile` | Height Percentile | `number` |  |  |  |
| Pediatric Growth Chart | Growth Measurements | `headCircumferenceCm` | Head Circumference (cm) | `number` |  |  |  |
| Pediatric Growth Chart | Growth Measurements | `headPercentile` | Head Circumference Percentile | `number` |  |  |  |
| Pediatric Growth Chart | Growth Measurements | `bmiPediatric` | BMI (age 2+) | `number` |  |  |  |
| Pediatric Growth Chart | Growth Measurements | `bmiPercentile` | BMI Percentile | `number` |  |  |  |
| Pediatric Growth Chart | Growth Measurements | `weightCategory` | Weight Category | `select` |  |  |  |
| Pediatric Growth Chart | Growth Assessment | `growthTrend` | Growth Trend | `select` |  |  |  |
| Pediatric Growth Chart | Growth Assessment | `nutritionAssessment` | Nutritional Assessment | `select` |  |  |  |
| Pediatric Growth Chart | Growth Assessment | `growthNotes` | Growth Notes | `textarea` |  |  |  |
| Pediatric Growth Chart | Growth Assessment | `parentCounseling` | Growth discussed with parent/guardian | `checkbox` |  |  |  |

### Health Risk Assessment — `health_risk_assessment_cf`

Screen: 1 page(s) · 3 section(s) · 17 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Health Risk Assessment | Assessment Details | `patientId` | Patient | `typeahead` | Y |  |  |
| Health Risk Assessment | Assessment Details | `assessmentDate` | Assessment Date | `date` | Y |  |  |
| Health Risk Assessment | Assessment Details | `assessmentType` | Assessment Type | `select` |  |  |  |
| Health Risk Assessment | Lifestyle Risk Factors | `smokingStatus` | Tobacco / Smoking Status | `select` |  |  |  |
| Health Risk Assessment | Lifestyle Risk Factors | `alcoholFrequency` | Alcohol Use | `select` |  |  |  |
| Health Risk Assessment | Lifestyle Risk Factors | `substanceUse` | Substance Use | `select` |  |  |  |
| Health Risk Assessment | Lifestyle Risk Factors | `exerciseFrequency` | Physical Activity | `select` |  |  |  |
| Health Risk Assessment | Lifestyle Risk Factors | `dietQuality` | Diet Quality (self-reported) | `select` |  |  |  |
| Health Risk Assessment | Lifestyle Risk Factors | `sleepHours` | Average Sleep (hours/night) | `number` |  |  |  |
| Health Risk Assessment | Lifestyle Risk Factors | `stressLevel` | Stress Level (0-10) | `range` |  |  |  |
| Health Risk Assessment | Medical History Risk Factors | `familyHistoryDiabetes` | Family history of diabetes | `checkbox` |  |  |  |
| Health Risk Assessment | Medical History Risk Factors | `familyHistoryHD` | Family history of heart disease / stroke | `checkbox` |  |  |  |
| Health Risk Assessment | Medical History Risk Factors | `familyHistoryCancer` | Family history of cancer | `checkbox` |  |  |  |
| Health Risk Assessment | Medical History Risk Factors | `chronicConditions` | Chronic Conditions | `textarea` |  |  |  |
| Health Risk Assessment | Medical History Risk Factors | `hraScore` | HRA Score (calculated) | `number` |  |  |  |
| Health Risk Assessment | Medical History Risk Factors | `riskLevel` | Overall Risk Level | `select` |  |  |  |
| Health Risk Assessment | Medical History Risk Factors | `hraSummary` | HRA Summary / Recommendations | `textarea` |  |  |  |

### Immunizations — `immunization_cf`

Screen: 1 page(s) · 2 section(s) · 18 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Immunization Record | Administer Vaccine | `patientId` | Patient | `typeahead` | Y |  |  |
| Immunization Record | Administer Vaccine | `vaccineName` | Vaccine | `select` | Y |  |  |
| Immunization Record | Administer Vaccine | `vaccineOther` | Other Vaccine Name (if Other) | `text` |  |  |  |
| Immunization Record | Administer Vaccine | `vaccineLot` | Lot Number | `text` | Y |  |  |
| Immunization Record | Administer Vaccine | `vaccineManufacturer` | Manufacturer | `text` |  |  |  |
| Immunization Record | Administer Vaccine | `vaccineExpiration` | Expiration Date | `date` | Y |  |  |
| Immunization Record | Administer Vaccine | `administrationDate` | Administration Date | `date` | Y |  |  |
| Immunization Record | Administer Vaccine | `administeredBy` | Administered By | `typeahead` |  |  |  |
| Immunization Record | Administer Vaccine | `site` | Injection Site | `select` |  |  |  |
| Immunization Record | Administer Vaccine | `route` | Route | `select` |  |  |  |
| Immunization Record | Administer Vaccine | `dose` | Dose | `text` |  |  |  |
| Immunization Record | Administer Vaccine | `doseNumber` | Dose Number in Series | `select` |  |  |  |
| Immunization Record | Administer Vaccine | `visSent` | VIS (Vaccine Information Statement) provided to patient | `checkbox` |  |  |  |
| Immunization Record | Administer Vaccine | `patientConsent` | Patient/guardian consent obtained | `checkbox` |  |  |  |
| Immunization Record | Administer Vaccine | `adverseReaction` | Adverse Reactions / Notes | `textarea` |  |  |  |
| Immunization Record | Immunization History | `historyNotes` | Immunization History Notes | `textarea` |  |  |  |
| Immunization Record | Immunization History | `registrySubmitted` | Submitted to state immunization registry (IIS) | `checkbox` |  |  |  |
| Immunization Record | Immunization History | `registryDate` | Registry Submission Date | `date` |  |  |  |
