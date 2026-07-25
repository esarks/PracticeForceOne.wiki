# CF Tracking — Field-Level Detail (part 34 of 40)

Companion to [PracticeForceOneCFTracking](PracticeForceOneCFTracking). Domains in this part: **Urgent Care**, **ENT**, **Obstetrics**, **Operations**, **Pediatric Subspecialties**, **Plastic Surgery**, **Preventive Medicine**, **Women's Health**.

Every field of every published CF definition in these domains, exactly as the runtime renders it (read live from `/api/form-configurations`). `bind` is the write target when the definition overrides the field id.

## Urgent Care

### Skin Infection / I&D — `urgent_care_skin_infection_cf`

Screen: 1 page(s) · 4 section(s) · 21 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Skin Infection and Abscess Management | Infection Type and Classification | `ssti_type` | Infection Type | `select` |  |  |  |
| Skin Infection and Abscess Management | Infection Type and Classification | `ssti_location` | Location of Infection | `text` |  |  |  |
| Skin Infection and Abscess Management | Infection Type and Classification | `ssti_size_cm` | Size of Abscess or Erythema (cm x cm) | `text` |  |  |  |
| Skin Infection and Abscess Management | Infection Type and Classification | `ssti_fluctuance` | Fluctuance Present | `select` |  |  |  |
| Skin Infection and Abscess Management | Infection Type and Classification | `ssti_lymphangitis` | Lymphangitic Streaking | `select` |  |  |  |
| Skin Infection and Abscess Management | Infection Type and Classification | `ssti_severity` | Severity Classification | `select` |  |  |  |
| Skin Infection and Abscess Management | Infection Type and Classification | `ssti_immunocompromised` | Immunocompromised Status | `select` |  |  |  |
| Skin Infection and Abscess Management | Incision and Drainage Procedure | `ssti_id_performed` | I&D Performed | `select` |  |  |  |
| Skin Infection and Abscess Management | Incision and Drainage Procedure | `ssti_anesthesia` | Anesthesia for I&D | `select` |  |  |  |
| Skin Infection and Abscess Management | Incision and Drainage Procedure | `ssti_drainage_volume` | Drainage Character | `select` |  |  |  |
| Skin Infection and Abscess Management | Incision and Drainage Procedure | `ssti_culture_sent` | Wound Culture Sent | `select` |  |  |  |
| Skin Infection and Abscess Management | Incision and Drainage Procedure | `ssti_packing` | Wound Packing | `select` |  |  |  |
| Skin Infection and Abscess Management | Incision and Drainage Procedure | `ssti_packing_removal` | Packing Removal | `select` |  |  |  |
| Skin Infection and Abscess Management | Antibiotic Selection | `ssti_antibiotic` | Antibiotic Prescribed | `select` |  |  |  |
| Skin Infection and Abscess Management | Antibiotic Selection | `ssti_mrsa_risk` | MRSA Risk Assessment | `select` |  |  |  |
| Skin Infection and Abscess Management | Disposition and Follow-Up | `ssti_disposition` | Disposition | `select` |  |  |  |
| Skin Infection and Abscess Management | Disposition and Follow-Up | `ssti_necrotizing_screen` | Necrotizing Fasciitis Screening | `select` |  |  |  |
| Skin Infection and Abscess Management | Disposition and Follow-Up | `ssti_wound_care` | Wound Care Instructions | `select` |  |  |  |
| Skin Infection and Abscess Management | Disposition and Follow-Up | `ssti_follow_up_plan` | Follow-Up Plan | `select` |  |  |  |
| Skin Infection and Abscess Management | Disposition and Follow-Up | `ssti_return_precautions` | Return Precautions (rapid spread, fever, red streaking, numbness, extreme pain, worsening) | `textarea` |  |  |  |
| Skin Infection and Abscess Management | Disposition and Follow-Up | `ssti_notes` | Clinical Notes | `textarea` |  |  |  |

### URI Antibiotic Decision — `urgent_care_upper_respiratory_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Upper Respiratory Infections — Antibiotic Decision Framework | Pharyngitis — Centor/McIsaac and RADT | `centor_score` | McIsaac Score (1 pt each: tonsillar exudate, tender anterior cervical LAD, fever >38C, absent cough; -1 pt if age >=45; total -1 to 4; 0-1: no test or antibiotic; 2-3: RADT (rapid antigen detection test); 4+: empiric antibiotics; negative RADT in adults: no further testing; negative RADT in children: throat culture (higher sensitivity); treatment if GAS positive: amoxicillin 500 mg BID x 10 days or penicillin V 500 mg BID x 10 days; PCN allergy: azithromycin 5-day Z-pack or cephalexin 500 mg BID x 10 days) | `number` |  |  |  |
| Upper Respiratory Infections — Antibiotic Decision Framework | Pharyngitis — Centor/McIsaac and RADT | `sinusitis_criteria` | Acute Bacterial Sinusitis Criteria (IDSA 2012: viral URI + any of: (1) onset with severe symptoms (fever >=39C + purulent nasal discharge/facial pain) x >=3-4 days; or (2) worsening symptoms after initial improvement (double sickening); or (3) persistent symptoms >=10 days without improvement; most URI NOT bacterial — viral etiology 98-99% first 7-10 days; first-line: amoxicillin-clavulanate 875/125 mg BID x 5-7 days; beta-lactam allergy: doxycycline 100 mg BID x 5-7 days or levofloxacin 500 mg QD x 5 days; no imaging required for uncomplicated; CHILLS adjunct: CT for complications (orbital, intracranial)) | `text` |  |  |  |
| Upper Respiratory Infections — Antibiotic Decision Framework | Acute Otitis Media and Otitis Externa | `aom_criteria` | AOM Antibiotic Decision (AAP 2013) | `select` |  |  |  |
| Upper Respiratory Infections — Antibiotic Decision Framework | Acute Otitis Media and Otitis Externa | `otitis_externa` | Otitis Externa (swimmer ear; bacteria: Pseudomonas, Staphylococcus aureus; ear pain with tragus manipulation + erythema, edema, exudate in canal; no systemic antibiotics; topical ciprofloxacin-hydrocortisone drops 4 drops BID x 7 days; alternative: ofloxacin; keep ear dry; ear wick if canal edematous; necrotizing (malignant) OE: DM/immunocompromised; Pseudomonas extending to bone; CT skull base; IV antipseudomonal; ENT; 6-8 weeks IV antibiotics) | `text` |  |  |  |

### Urgent Care Visit — `urgent_care_visit_cf`

Screen: 1 page(s) · 3 section(s) · 16 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Urgent Care Visit | Chief Complaint and Triage | `chief_complaint` | Chief Complaint | `text` |  |  |  |
| Urgent Care Visit | Chief Complaint and Triage | `duration` | Symptom Duration | `text` |  |  |  |
| Urgent Care Visit | Chief Complaint and Triage | `triage_level` | ESI Triage Level | `select` |  |  |  |
| Urgent Care Visit | Chief Complaint and Triage | `onset` | Onset | `select` |  |  |  |
| Urgent Care Visit | Vital Signs | `temp` | Temperature (°F) | `number` |  |  |  |
| Urgent Care Visit | Vital Signs | `hr` | Heart Rate | `number` |  |  |  |
| Urgent Care Visit | Vital Signs | `rr` | Respiratory Rate | `number` |  |  |  |
| Urgent Care Visit | Vital Signs | `sbp` | SBP (mmHg) | `number` |  |  |  |
| Urgent Care Visit | Vital Signs | `dbp` | DBP (mmHg) | `number` |  |  |  |
| Urgent Care Visit | Vital Signs | `spo2` | SpO2 (%) | `number` |  |  |  |
| Urgent Care Visit | Vital Signs | `pain_score` | Pain Score (0-10) | `number` |  |  |  |
| Urgent Care Visit | Assessment and Plan | `working_diagnosis` | Working Diagnosis | `text` |  |  |  |
| Urgent Care Visit | Assessment and Plan | `treatment_given` | Treatment Administered in Office | `textarea` |  |  |  |
| Urgent Care Visit | Assessment and Plan | `disposition` | Disposition | `select` |  |  |  |
| Urgent Care Visit | Assessment and Plan | `return_precautions` | Return Precautions Given | `textarea` |  |  |  |
| Urgent Care Visit | Assessment and Plan | `prescriptions` | Prescriptions Written | `textarea` |  |  |  |

## ENT

### Audiology — `audiology_evaluation_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Audiology Evaluation | Pure Tone Audiometry | `pta_right` | PTA Right (dB HL) | `number` |  |  |  |
| Audiology Evaluation | Pure Tone Audiometry | `pta_left` | PTA Left (dB HL) | `number` |  |  |  |
| Audiology Evaluation | Pure Tone Audiometry | `srt_right` | SRT Right (dB HL) | `number` |  |  |  |
| Audiology Evaluation | Pure Tone Audiometry | `srt_left` | SRT Left (dB HL) | `number` |  |  |  |
| Audiology Evaluation | Pure Tone Audiometry | `wrs_right` | Word Recognition Score Right (%) | `number` |  |  |  |
| Audiology Evaluation | Pure Tone Audiometry | `wrs_left` | Word Recognition Score Left (%) | `number` |  |  |  |
| Audiology Evaluation | Hearing Loss Classification | `type_right` | Type Right | `select` |  |  |  |
| Audiology Evaluation | Hearing Loss Classification | `type_left` | Type Left | `select` |  |  |  |
| Audiology Evaluation | Hearing Loss Classification | `degree_right` | Degree Right | `select` |  |  |  |
| Audiology Evaluation | Hearing Loss Classification | `degree_left` | Degree Left | `select` |  |  |  |
| Audiology Evaluation | Recommendations | `hearing_aid_recommended` | Hearing aid(s) recommended | `checkbox` |  |  |  |
| Audiology Evaluation | Recommendations | `hearing_aid_ear` | Hearing Aid Ear | `select` |  |  |  |
| Audiology Evaluation | Recommendations | `medical_referral` | ENT/medical referral indicated | `checkbox` |  |  |  |
| Audiology Evaluation | Recommendations | `notes` | Assessment and Recommendations | `textarea` |  |  |  |

### Chronic Sinusitis — `ent_chronic_sinusitis_cf`

Screen: 1 page(s) · 5 section(s) · 23 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Chronic Rhinosinusitis Assessment | CRS Classification | `crs_type` | CRS Phenotype | `select` |  |  |  |
| Chronic Rhinosinusitis Assessment | CRS Classification | `crs_duration` | Duration and Course | `select` |  |  |  |
| Chronic Rhinosinusitis Assessment | CRS Classification | `crs_cardina_symptoms` | Cardinal Symptoms (2 required for diagnosis) | `select` |  |  |  |
| Chronic Rhinosinusitis Assessment | CRS Classification | `crs_vas_score` | Total Symptom VAS Score (0-10, over 5 = moderate-severe) | `number` |  |  |  |
| Chronic Rhinosinusitis Assessment | CRS Classification | `crs_comorbidities` | Comorbidities (asthma, allergic rhinitis, GERD, immunodeficiency, cystic fibrosis, ciliary dyskinesia) | `textarea` |  |  |  |
| Chronic Rhinosinusitis Assessment | Diagnostic Evaluation | `crs_endoscopy` | Nasal Endoscopy Findings | `select` |  |  |  |
| Chronic Rhinosinusitis Assessment | Diagnostic Evaluation | `crs_ct_staging` | CT Sinuses (Lund-Mackay Staging) | `select` |  |  |  |
| Chronic Rhinosinusitis Assessment | Diagnostic Evaluation | `crs_eosinophil_count` | Blood Eosinophil Count (cells/uL) | `text` |  |  |  |
| Chronic Rhinosinusitis Assessment | Diagnostic Evaluation | `crs_ige_total` | Total IgE (IU/mL) | `text` |  |  |  |
| Chronic Rhinosinusitis Assessment | Diagnostic Evaluation | `crs_culture` | Sinus Culture Results (if obtained via endoscopy) | `textarea` |  |  |  |
| Chronic Rhinosinusitis Assessment | Diagnostic Evaluation | `crs_allergy_testing` | Allergy Testing | `select` |  |  |  |
| Chronic Rhinosinusitis Assessment | Medical Management | `crs_intranasal_steroid` | Intranasal Corticosteroid | `select` |  |  |  |
| Chronic Rhinosinusitis Assessment | Medical Management | `crs_saline_irrigation` | Saline Nasal Irrigation | `select` |  |  |  |
| Chronic Rhinosinusitis Assessment | Medical Management | `crs_oral_steroid` | Oral Corticosteroids | `select` |  |  |  |
| Chronic Rhinosinusitis Assessment | Medical Management | `crs_antibiotics` | Antibiotics | `select` |  |  |  |
| Chronic Rhinosinusitis Assessment | Medical Management | `crs_antifungal` | Antifungal (allergic fungal sinusitis) | `select` |  |  |  |
| Chronic Rhinosinusitis Assessment | Biologic Therapy (Severe CRSwNP) | `crs_biologic_eligibility` | Biologic Eligibility (inadequate response to INS + surgery) | `select` |  |  |  |
| Chronic Rhinosinusitis Assessment | Biologic Therapy (Severe CRSwNP) | `crs_biologic_agent` | Biologic Agent | `select` |  |  |  |
| Chronic Rhinosinusitis Assessment | Biologic Therapy (Severe CRSwNP) | `crs_biologic_response` | Biologic Response at 16 Weeks | `select` |  |  |  |
| Chronic Rhinosinusitis Assessment | Surgical Management | `crs_fess` | Functional Endoscopic Sinus Surgery (FESS) | `select` |  |  |  |
| Chronic Rhinosinusitis Assessment | Surgical Management | `crs_fess_extent` | FESS Extent | `select` |  |  |  |
| Chronic Rhinosinusitis Assessment | Surgical Management | `crs_steroid_eluting` | Steroid-Eluting Implant | `select` |  |  |  |
| Chronic Rhinosinusitis Assessment | Surgical Management | `crs_notes` | Additional Notes | `textarea` |  |  |  |

### Cochlear Implant — `ent_cochlear_implant_cf`

Screen: 1 page(s) · 3 section(s) · 6 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Cochlear Implant Candidacy Assessment | Audiologic Candidacy Criteria | `adult_candidacy` | Adult Candidacy Criteria (FDA/Medicare) | `select` |  |  |  |
| Cochlear Implant Candidacy Assessment | Audiologic Candidacy Criteria | `pediatric_age` | Pediatric CI Candidacy (if applicable) | `select` |  |  |  |
| Cochlear Implant Candidacy Assessment | Pre-implant Workup | `imaging` | Pre-implant Imaging | `select` |  |  |  |
| Cochlear Implant Candidacy Assessment | Pre-implant Workup | `etiology` | Hearing Loss Etiology (genetic: GJB2/connexin-26 most common in congenital — excellent CI outcomes; CHARGE syndrome; Usher syndrome (vision impaired); DFNB1 panel; acquired: meningitis (ossification risk), ototoxicity (cisplatin, aminoglycosides), Ménière, otosclerosis (modified electrode); sudden SNHL workup; document duration and progression) | `text` |  |  |  |
| Cochlear Implant Candidacy Assessment | Device and Surgical Approach | `device` | Cochlear Implant Device System | `select` |  |  |  |
| Cochlear Implant Candidacy Assessment | Device and Surgical Approach | `surgical_approach` | Surgical Approach (mastoidectomy + posterior tympanotomy standard; round window approach preferred (atraumatic); cochleostomy when RW not accessible; general anesthesia; intraoperative NRT (neural response telemetry) to confirm electrode placement; perioperative steroids for hearing preservation; 2-4 weeks to activation) | `text` |  |  |  |

### Hearing Loss — `ent_hearing_loss_cf`

Screen: 1 page(s) · 4 section(s) · 20 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hearing Loss Evaluation | Classification and Onset | `hl_type` | Hearing Loss Type | `select` |  |  |  |
| Hearing Loss Evaluation | Classification and Onset | `hl_laterality` | Laterality | `select` |  |  |  |
| Hearing Loss Evaluation | Classification and Onset | `hl_onset` | Onset Pattern | `select` |  |  |  |
| Hearing Loss Evaluation | Classification and Onset | `hl_severity` | Severity by PTA (Better Ear) | `select` |  |  |  |
| Hearing Loss Evaluation | Classification and Onset | `hl_pta` | PTA (Pure Tone Average 0.5-2-4 kHz) in dB HL | `text` |  |  |  |
| Hearing Loss Evaluation | Etiology | `hl_etiology_select` | Suspected or Confirmed Etiology | `select` |  |  |  |
| Hearing Loss Evaluation | Etiology | `hl_tinnitus` | Associated Tinnitus | `select` |  |  |  |
| Hearing Loss Evaluation | Etiology | `hl_vertigo` | Associated Vertigo | `select` |  |  |  |
| Hearing Loss Evaluation | Audiologic Workup | `hl_audiogram_done` | Formal Audiogram | `select` |  |  |  |
| Hearing Loss Evaluation | Audiologic Workup | `hl_tympanometry` | Tympanometry Result | `select` |  |  |  |
| Hearing Loss Evaluation | Audiologic Workup | `hl_abr` | Auditory Brainstem Response (ABR) | `select` |  |  |  |
| Hearing Loss Evaluation | Audiologic Workup | `hl_mri_iac` | MRI Internal Auditory Canals | `select` |  |  |  |
| Hearing Loss Evaluation | Treatment | `hl_hearing_aid` | Hearing Aid | `select` |  |  |  |
| Hearing Loss Evaluation | Treatment | `hl_baha` | Bone-Anchored Hearing Aid (BAHA) | `select` |  |  |  |
| Hearing Loss Evaluation | Treatment | `hl_cochlear_implant` | Cochlear Implant | `select` |  |  |  |
| Hearing Loss Evaluation | Treatment | `hl_ssnhl_steroids` | SSNHL Oral Steroids (sudden SNHL within 72 hours) | `select` |  |  |  |
| Hearing Loss Evaluation | Treatment | `hl_aied_treatment` | AIED Treatment | `select` |  |  |  |
| Hearing Loss Evaluation | Treatment | `hl_cerumen_removal` | Cerumen Impaction Management | `select` |  |  |  |
| Hearing Loss Evaluation | Treatment | `hl_noise_protection` | Noise Protection Counseled | `select` |  |  |  |
| Hearing Loss Evaluation | Treatment | `hl_notes` | Additional Notes | `textarea` |  |  |  |

### Vertigo / Vestibular — `ent_vestibular_cf`

Screen: 1 page(s) · 3 section(s) · 16 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Vestibular / Vertigo Assessment | Presentation | `vv_symptom_type` | Predominant Symptom | `select` |  |  |  |
| Vestibular / Vertigo Assessment | Presentation | `vv_duration` | Episode Duration | `select` |  |  |  |
| Vestibular / Vertigo Assessment | Presentation | `vv_triggers` | Triggers (head position change, rising, Valsalva, visual motion, stress) | `textarea` |  |  |  |
| Vestibular / Vertigo Assessment | Presentation | `vv_associated` | Associated Symptoms (nausea/vomiting, tinnitus, hearing loss, ear fullness, headache, diplopia, dysarthria, ataxia) | `textarea` |  |  |  |
| Vestibular / Vertigo Assessment | Presentation | `vv_nihss_flag` | Red Flags for Central Cause (immediate MRI/stroke workup) | `select` |  |  |  |
| Vestibular / Vertigo Assessment | Diagnosis | `vv_diagnosis_select` | Working Diagnosis | `select` |  |  |  |
| Vestibular / Vertigo Assessment | Diagnosis | `vv_dix_hallpike` | Dix-Hallpike Test | `select` |  |  |  |
| Vestibular / Vertigo Assessment | Diagnosis | `vv_hit` | Head Impulse Test (HIT) | `select` |  |  |  |
| Vestibular / Vertigo Assessment | Treatment | `vv_epley` | Epley Canalith Repositioning (BPPV) | `select` |  |  |  |
| Vestibular / Vertigo Assessment | Treatment | `vv_vestibular_rehab` | Vestibular Rehabilitation Therapy (VRT) | `select` |  |  |  |
| Vestibular / Vertigo Assessment | Treatment | `vv_meniere_diet` | Meniere Disease - Low-Sodium Diet | `select` |  |  |  |
| Vestibular / Vertigo Assessment | Treatment | `vv_intratympanic_gent` | Intratympanic Gentamicin (Meniere - ablative) | `select` |  |  |  |
| Vestibular / Vertigo Assessment | Treatment | `vv_intratympanic_steroid` | Intratympanic Steroid (Meniere - preserving) | `select` |  |  |  |
| Vestibular / Vertigo Assessment | Treatment | `vv_vng` | Videonystagmography (VNG) / Caloric Testing | `select` |  |  |  |
| Vestibular / Vertigo Assessment | Treatment | `vv_antiemetic` | Acute Symptom Management | `select` |  |  |  |
| Vestibular / Vertigo Assessment | Treatment | `vv_notes` | Additional Notes | `textarea` |  |  |  |

### Vertigo/Vestibular — `vertigo_vestibular_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Vertigo and Vestibular Evaluation | Symptom Profile | `vertigo_type` | Dizziness Character | `select` |  |  |  |
| Vertigo and Vestibular Evaluation | Symptom Profile | `onset` | Onset | `select` |  |  |  |
| Vertigo and Vestibular Evaluation | Symptom Profile | `associated_hearing_loss` | Associated hearing loss | `checkbox` |  |  |  |
| Vertigo and Vestibular Evaluation | Symptom Profile | `associated_tinnitus` | Associated tinnitus | `checkbox` |  |  |  |
| Vertigo and Vestibular Evaluation | Symptom Profile | `associated_aural_fullness` | Aural fullness | `checkbox` |  |  |  |
| Vertigo and Vestibular Evaluation | Symptom Profile | `prior_episodes` | Prior similar episodes | `checkbox` |  |  |  |
| Vertigo and Vestibular Evaluation | Physical Exam Findings | `dix_hallpike` | Dix-Hallpike Test | `select` |  |  |  |
| Vertigo and Vestibular Evaluation | Physical Exam Findings | `head_impulse` | Head Impulse Test | `select` |  |  |  |
| Vertigo and Vestibular Evaluation | Physical Exam Findings | `nystagmus` | Nystagmus Description | `text` |  |  |  |
| Vertigo and Vestibular Evaluation | Physical Exam Findings | `romberg` | Romberg Test | `select` |  |  |  |
| Vertigo and Vestibular Evaluation | Diagnosis and Plan | `diagnosis` | Working Diagnosis | `select` |  |  |  |
| Vertigo and Vestibular Evaluation | Diagnosis and Plan | `epley_performed` | Epley/canalith repositioning performed (BPPV) | `checkbox` |  |  |  |
| Vertigo and Vestibular Evaluation | Diagnosis and Plan | `vrt_recommended` | Vestibular rehabilitation therapy recommended | `checkbox` |  |  |  |
| Vertigo and Vestibular Evaluation | Diagnosis and Plan | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Voice Disorders and Laryngology — `ent_laryngology_voice_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Voice Disorders — VFP, Spasmodic Dysphonia, Nodules, Polyps, LPR | Voice Anatomy and Diagnostic Evaluation | `voice_dx` | Stroboscopy, Voice Handicap Index, CAPE-V, and Acoustic Analysis (VOICE DISORDER EVALUATION: HISTORY: ONSET (sudden vs. gradual); QUALITY (hoarse; breathy; strained; diplophonia); DURATION; TRIGGERS; ASSOCIATED SYMPTOMS (dysphagia; odynophagia; globus; otalgia; stridor); OCCUPATION (teacher; singer; public speaker); EXPOSURES (tobacco; LPR; chemicals); PRIOR SURGERY (thyroid; cardiac; thoracic; cervical spine); INTUBATION HISTORY; VOICE HANDICAP INDEX (VHI-10): 10-item questionnaire; functional; emotional; physical subscales; 0-40 score; >11 significant handicap; CAPE-V (Consensus Auditory-Perceptual Evaluation of Voice): GRADE; ROUGHNESS; BREATHINESS; STRAIN; PITCH; LOUDNESS; 100 mm VAS scale; ACOUSTIC ANALYSIS: JITTER (pitch perturbation); SHIMMER (amplitude perturbation); HNR (harmonics-to-noise ratio); cepstral peak prominence (CPP); AERODYNAMIC TESTING: MAXIMUM PHONATION TIME (MPT) <10 sec in women or <11 sec in men = pathological; SUBGLOTTIC PRESSURE; AIR FLOW; GLOTTAL EFFICIENCY; LARYNGOSCOPY: FLEXIBLE LARYNGOSCOPY (NASOPHARYNGOLARYNGOSCOPY): transnasal; office procedure; visualization of all laryngeal structures; RIGID LARYNGOSCOPY (90 degree or 70 degree telescope): magnified view; difficult for dynamic assessment; VIDEOSTROBOSCOPY: KEY DIAGNOSTIC TOOL; strobe light at near-vocal-fold vibration rate; visualizes MUCOSAL WAVE; VIBRATORY CLOSURE; GLOTTAL CLOSURE PATTERN; PHASE SYMMETRY; PHASE CLOSURE; LARYNGEAL HIGH-SPEED VIDEOGRAPHY (HSV): actual vibration cycles; research; NARROW BAND IMAGING (NBI): enhanced vascular contrast; lesion margins; malignancy detection; ELECTROMYOGRAPHY (LEMG): laryngeal EMG; needle electrodes in thyroarytenoid + cricothyroid muscles; PROGNOSIS for VFP recovery; identifies neuropathic vs. cricoarytenoid fixation; VOICE THERAPY REFERRAL: speech-language pathologist (SLP); voice therapy FIRST for most non-surgical conditions; 4-8 weeks minimum | `text` |  |  |  |
| Voice Disorders — VFP, Spasmodic Dysphonia, Nodules, Polyps, LPR | Voice Anatomy and Diagnostic Evaluation | `common_lesions` | Vocal Fold Nodules vs. Polyps vs. Cysts — Differential and Management | `select` |  |  |  |
| Voice Disorders — VFP, Spasmodic Dysphonia, Nodules, Polyps, LPR | Vocal Fold Paralysis and Spasmodic Dysphonia | `vfp_overview` | Unilateral vs. Bilateral VFP, Etiology by Location, Injection Augmentation, and Thyroplasty (VOCAL FOLD PARALYSIS (VFP): UNILATERAL VFP (UVFP): BREATHY; WEAK voice; ASPIRATION risk; COMPLETE or PARTIAL; ETIOLOGY: LEFT RECURRENT LARYNGEAL NERVE (RLN): longer course under aortic arch; more common; CAUSES: THYROID SURGERY (most common iatrogenic); MALIGNANCY (lung; thyroid; esophageal; mediastinal); CARDIAC SURGERY (CABG with left internal mammary); AORTIC ANEURYSM; NECK SURGERY; IDIOPATHIC (viral neuropathy); RIGHT RLN: intrathoracic mass; thyroid; aortic; SUPERIOR LARYNGEAL NERVE (SLN): external branch; cricothyroid muscle; higher pitch impairment; WORKUP: CT SCAN neck to skull base to chest (all RLN course); MRI brain + skull base if central cause suspected; THYROID ULTRASOUND; LARYNGEAL EMG (LEMG): distinguishes neuropraxia (good prognosis) from axonotmesis/neurotmesis (poor prognosis); GLOTTAL GAP assessment; SWALLOWING EVALUATION (MBSS or FEES) if aspiration suspected; NATURAL HISTORY: 33% spontaneous recovery; wait 6-12 months if etiology known; TREATMENT UVFP: TEMPORARY: VOCAL FOLD INJECTION AUGMENTATION: HYALURONIC ACID; GELFOAM; RADIESSE; office or operating room; in-office awake; medialization brings paralyzed fold to midline; IMPROVES glottic closure; temporary 3-6 months (allows monitoring for recovery); PERMANENT: MEDIALIZATION THYROPLASTY (TYPE I THYROPLASTY): SILASTIC IMPLANT or Gore-Tex through thyroid cartilage window; awake procedure with voice assessment; ARYTENOID ADDUCTION: suture to adduct arytenoid; combined with thyroplasty for large posterior glottic gap; REINNERVATION: ansa cervicalis-RLN anastomosis; prevents atrophy; BILATERAL VFP: BIPHASIC STRIDOR; AIRWAY COMPROMISE; TRACHEOTOMY (immediate if severe); CORDOTOMY (lateralization of one vocal fold); ARYTENOIDECTOMY; POSTERIOR GLOTTOPLASTY; LASER TRANSVERSE CORDOTOMY; tradeoff: voice quality vs. airway | `text` |  |  |  |
| Voice Disorders — VFP, Spasmodic Dysphonia, Nodules, Polyps, LPR | Vocal Fold Paralysis and Spasmodic Dysphonia | `spasmodic` | Adductor vs. Abductor Spasmodic Dysphonia, Botulinum Toxin Type A Injection, and Essential Tremor Distinction | `select` |  |  |  |

## Obstetrics

### Gestational Diabetes — `obstetrics_gestational_diabetes_cf`

Screen: 1 page(s) · 2 section(s) · 9 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Gestational Diabetes: Screening, Diagnosis, and Management | Screening, Diagnosis, and Risk Assessment | `gdm_screening_method` | GDM Screening Approach | `select` |  |  |  |
| Gestational Diabetes: Screening, Diagnosis, and Management | Screening, Diagnosis, and Risk Assessment | `gdm_risk_factors` | GDM Risk Factors and Overt DM Distinction | `select` |  |  |  |
| Gestational Diabetes: Screening, Diagnosis, and Management | Screening, Diagnosis, and Risk Assessment | `gdm_monitoring` | Blood Glucose Monitoring Targets (ACOG) — fasting: below 95 mg/dL (ADA below 95; some centers below 90); 1-hour postprandial: below 140 mg/dL; 2-hour postprandial: below 120 mg/dL; insulin initiation threshold: fasting above 95 after 1-2 weeks dietary trial; 1h PP above 140 despite diet; home glucose meter (finger-stick 4x/day: fasting + after each meal); CGM in pregnancy: CONCEPTT trial (type 1 DM): improved outcomes; ADA 2024: CGM may be considered in GDM; HbA1c not routinely monitored in GDM (reflects prior 3 months; less useful in rapidly changing pregnancy state); ketone monitoring: not routine in GDM unless very low carbohydrate diet | `text` |  |  |  |
| Gestational Diabetes: Screening, Diagnosis, and Management | Dietary, Medical, and Obstetric Management | `gdm_diet` | Medical Nutrition Therapy (MNT) | `select` |  |  |  |
| Gestational Diabetes: Screening, Diagnosis, and Management | Dietary, Medical, and Obstetric Management | `gdm_insulin` | Insulin Therapy in GDM | `select` |  |  |  |
| Gestational Diabetes: Screening, Diagnosis, and Management | Dietary, Medical, and Obstetric Management | `gdm_oral` | Oral Agents: Metformin and Glyburide | `select` |  |  |  |
| Gestational Diabetes: Screening, Diagnosis, and Management | Dietary, Medical, and Obstetric Management | `gdm_obstetric` | Obstetric Monitoring and Delivery Planning | `select` |  |  |  |
| Gestational Diabetes: Screening, Diagnosis, and Management | Dietary, Medical, and Obstetric Management | `gdm_complications` | Neonatal Complications Monitoring — neonatal hypoglycemia (below 47 mg/dL in first 24h): check glucose at 1h and Q3-6h x24h; early feeding; if below 25 mg/dL or symptomatic: IV dextrose; macrosomia: above 4000 g; associated with operative delivery + shoulder dystocia; PIVOTAL: polyhydramnios (AFI above 25 or DVP above 8 cm); respiratory distress syndrome; hyperbilirubinemia (jaundice); polycythemia; hypomagnesemia; hypocalcemia (tetany); long-term: offspring of GDM mothers: 2x risk of metabolic syndrome; higher obesity and T2DM risk in childhood/adulthood; epigenetic programming; breastfeeding reduces offspring T2DM risk; maternal: GDM recurrence in 30-70%; preeclampsia risk; 50% T2DM within 10 years (more rapid if BMI obese at delivery) | `text` |  |  |  |
| Gestational Diabetes: Screening, Diagnosis, and Management | Dietary, Medical, and Obstetric Management | `gdm_notes` | GDM Management Notes and MFM/Endocrinology/Dietitian/Neonatology/PCP Coordination | `textarea` |  |  |  |

### Gestational Diabetes — `obstetrics_gdm_management_cf`

Screen: 1 page(s) · 2 section(s) · 10 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Gestational Diabetes Mellitus (GDM): Diagnosis and Management | Diagnosis and Risk Assessment | `gdm_screening` | Screening and Diagnostic Approach | `select` |  |  |  |
| Gestational Diabetes Mellitus (GDM): Diagnosis and Management | Diagnosis and Risk Assessment | `gdm_risk_factors` | GDM Risk Factors Present | `select` |  |  |  |
| Gestational Diabetes Mellitus (GDM): Diagnosis and Management | Diagnosis and Risk Assessment | `gdm_hba1c_diagnosis` | HbA1c at diagnosis (if checked) — HbA1c above 6.5% at any visit = pregestational T2DM (not GDM); HbA1c 5.7-6.4% = pregestational prediabetes; confirms diagnosis vs GDM (first identified in pregnancy) | `text` |  |  |  |
| Gestational Diabetes Mellitus (GDM): Diagnosis and Management | Medical Nutrition Therapy and Glucose Management | `gdm_glycemic_targets` | Glycemic Targets in GDM | `select` |  |  |  |
| Gestational Diabetes Mellitus (GDM): Diagnosis and Management | Medical Nutrition Therapy and Glucose Management | `gdm_mnt` | Medical Nutrition Therapy (MNT) — First-Line | `select` |  |  |  |
| Gestational Diabetes Mellitus (GDM): Diagnosis and Management | Medical Nutrition Therapy and Glucose Management | `gdm_medication` | Pharmacotherapy (when MNT fails to achieve targets) | `select` |  |  |  |
| Gestational Diabetes Mellitus (GDM): Diagnosis and Management | Medical Nutrition Therapy and Glucose Management | `gdm_obstetric_monitoring` | Obstetric Monitoring in GDM | `select` |  |  |  |
| Gestational Diabetes Mellitus (GDM): Diagnosis and Management | Medical Nutrition Therapy and Glucose Management | `gdm_labor` | Intrapartum Glucose Management | `select` |  |  |  |
| Gestational Diabetes Mellitus (GDM): Diagnosis and Management | Medical Nutrition Therapy and Glucose Management | `gdm_postpartum` | Postpartum Follow-Up and T2DM Prevention | `select` |  |  |  |
| Gestational Diabetes Mellitus (GDM): Diagnosis and Management | Medical Nutrition Therapy and Glucose Management | `gdm_notes` | GDM Management Notes and MFM/Endocrinology Coordination | `textarea` |  |  |  |

### High-Risk Pregnancy — `obstetrics_high_risk_pregnancy_cf`

Screen: 1 page(s) · 3 section(s) · 15 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| High-Risk Pregnancy (Maternal-Fetal Medicine) | Pregnancy Overview and Risk Factors | `hrob_gestational_age` | Gestational Age (weeks + days) and EDD by LMP / Ultrasound | `text` |  |  |  |
| High-Risk Pregnancy (Maternal-Fetal Medicine) | Pregnancy Overview and Risk Factors | `hrob_gravida_para` | Gravida / Para / TPAL (Term/Preterm/Abortus/Living) | `text` |  |  |  |
| High-Risk Pregnancy (Maternal-Fetal Medicine) | Pregnancy Overview and Risk Factors | `hrob_primary_risk_factor` | Primary High-Risk Indication | `select` |  |  |  |
| High-Risk Pregnancy (Maternal-Fetal Medicine) | Pregnancy Overview and Risk Factors | `hrob_mfm_referral` | MFM (Maternal-Fetal Medicine) Co-Management | `select` |  |  |  |
| High-Risk Pregnancy (Maternal-Fetal Medicine) | Fetal Surveillance and Monitoring | `hrob_last_us` | Date of Last Growth Ultrasound | `date` |  |  |  |
| High-Risk Pregnancy (Maternal-Fetal Medicine) | Fetal Surveillance and Monitoring | `hrob_efw` | EFW (Estimated Fetal Weight, grams and percentile) — below 10th percentile = FGR; above 90th percentile = macrosomia | `text` |  |  |  |
| High-Risk Pregnancy (Maternal-Fetal Medicine) | Fetal Surveillance and Monitoring | `hrob_afv` | Amniotic Fluid Volume | `select` |  |  |  |
| High-Risk Pregnancy (Maternal-Fetal Medicine) | Fetal Surveillance and Monitoring | `hrob_doppler` | Umbilical Artery Doppler (for FGR surveillance) | `select` |  |  |  |
| High-Risk Pregnancy (Maternal-Fetal Medicine) | Fetal Surveillance and Monitoring | `hrob_nst` | Most Recent NST Result | `select` |  |  |  |
| High-Risk Pregnancy (Maternal-Fetal Medicine) | Fetal Surveillance and Monitoring | `hrob_cervical_length` | Cervical Length (mm) by Transvaginal US — below 25 mm at 16-24 weeks warrants intervention; below 10 mm = very high preterm birth risk | `text` |  |  |  |
| High-Risk Pregnancy (Maternal-Fetal Medicine) | Preeclampsia and GDM Management | `hrob_bp_trend` | Blood Pressure Status | `select` |  |  |  |
| High-Risk Pregnancy (Maternal-Fetal Medicine) | Preeclampsia and GDM Management | `hrob_gdm_control` | GDM Glycemic Control | `select` |  |  |  |
| High-Risk Pregnancy (Maternal-Fetal Medicine) | Preeclampsia and GDM Management | `hrob_antenatal_steroids` | Antenatal Corticosteroid Administration | `select` |  |  |  |
| High-Risk Pregnancy (Maternal-Fetal Medicine) | Preeclampsia and GDM Management | `hrob_delivery_plan` | Delivery Planning | `select` |  |  |  |
| High-Risk Pregnancy (Maternal-Fetal Medicine) | Preeclampsia and GDM Management | `hrob_notes` | High-Risk Obstetrics Notes and Interdisciplinary Care Plan | `textarea` |  |  |  |

### Preeclampsia — `obstetrics_preeclampsia_cf`

Screen: 1 page(s) · 2 section(s) · 9 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Preeclampsia and Hypertensive Disorders of Pregnancy: Management | Classification and Diagnosis | `htn_type` | Hypertensive Disorder Classification (ACOG 2020) | `select` |  |  |  |
| Preeclampsia and Hypertensive Disorders of Pregnancy: Management | Classification and Diagnosis | `htn_chronic` | Chronic Hypertension Status | `select` |  |  |  |
| Preeclampsia and Hypertensive Disorders of Pregnancy: Management | Classification and Diagnosis | `htn_labs` | Laboratory Assessment — CBC with differential; AST, ALT, LDH; creatinine, BUN; uric acid; PT/INR, fibrinogen (if DIC concern); spot urine protein/creatinine ratio; 24-hour urine protein if time permits; peripheral blood smear (schistocytes for microangiopathy/HELLP); fetal: NST or BPP, Doppler umbilical artery if FGR; serum sFlt-1/PlGF ratio (above 85 European diagnostic aid; elevated weeks before clinical diagnosis; low PlGF below 100 pg/mL: high sensitivity for preeclampsia 4 weeks out; FDA cleared as rule-out test in USA 2023) | `text` |  |  |  |
| Preeclampsia and Hypertensive Disorders of Pregnancy: Management | Acute and Ongoing Management | `htn_acute_treatment` | Acute Severe Hypertension Treatment (SBP ≥160 or DBP ≥110) | `select` |  |  |  |
| Preeclampsia and Hypertensive Disorders of Pregnancy: Management | Acute and Ongoing Management | `htn_magnesium` | Magnesium Sulfate Seizure Prophylaxis | `select` |  |  |  |
| Preeclampsia and Hypertensive Disorders of Pregnancy: Management | Acute and Ongoing Management | `htn_delivery` | Delivery Timing and Mode | `select` |  |  |  |
| Preeclampsia and Hypertensive Disorders of Pregnancy: Management | Acute and Ongoing Management | `htn_prevention` | Prevention (Next Pregnancy) | `select` |  |  |  |
| Preeclampsia and Hypertensive Disorders of Pregnancy: Management | Acute and Ongoing Management | `htn_postpartum` | Postpartum Management and Cardiovascular Risk | `select` |  |  |  |
| Preeclampsia and Hypertensive Disorders of Pregnancy: Management | Acute and Ongoing Management | `htn_notes` | Preeclampsia Management Notes and MFM/OB/Anesthesia/Cardiology Coordination | `textarea` |  |  |  |

### Prenatal Visit — `obstetrics_prenatal_visit_cf`

Screen: 1 page(s) · 3 section(s) · 23 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Routine Prenatal Visit | Visit Information | `prenatal_edd` | Estimated Due Date (EDD) | `date` |  |  |  |
| Routine Prenatal Visit | Visit Information | `prenatal_ga` | Gestational Age at This Visit (weeks + days) | `text` |  |  |  |
| Routine Prenatal Visit | Visit Information | `prenatal_gravida_para` | Gravida / Para (G_P_) | `text` |  |  |  |
| Routine Prenatal Visit | Visit Information | `prenatal_visit_trimester` | Trimester | `select` |  |  |  |
| Routine Prenatal Visit | Visit Information | `prenatal_conception` | Conception Method | `select` |  |  |  |
| Routine Prenatal Visit | Visit Information | `prenatal_high_risk` | High-Risk Status | `select` |  |  |  |
| Routine Prenatal Visit | Vital Signs and Physical Exam | `prenatal_weight` | Weight (lbs) | `text` |  |  |  |
| Routine Prenatal Visit | Vital Signs and Physical Exam | `prenatal_weight_gain_total` | Total Weight Gain This Pregnancy (lbs) | `text` |  |  |  |
| Routine Prenatal Visit | Vital Signs and Physical Exam | `prenatal_bp` | Blood Pressure (mmHg) | `text` |  |  |  |
| Routine Prenatal Visit | Vital Signs and Physical Exam | `prenatal_bp_category` | Blood Pressure Assessment | `select` |  |  |  |
| Routine Prenatal Visit | Vital Signs and Physical Exam | `prenatal_fundal_height` | Fundal Height (cm) — expected to equal gestational age in cm after 20 weeks | `text` |  |  |  |
| Routine Prenatal Visit | Vital Signs and Physical Exam | `prenatal_fht` | Fetal Heart Tones (bpm) — Doppler | `text` |  |  |  |
| Routine Prenatal Visit | Vital Signs and Physical Exam | `prenatal_fetal_presentation` | Fetal Presentation (third trimester) | `select` |  |  |  |
| Routine Prenatal Visit | Vital Signs and Physical Exam | `prenatal_edema` | Edema Assessment | `select` |  |  |  |
| Routine Prenatal Visit | Fetal Wellbeing and Trimester-Specific Concerns | `prenatal_fetal_movement` | Fetal Movement (after 24 weeks) | `select` |  |  |  |
| Routine Prenatal Visit | Fetal Wellbeing and Trimester-Specific Concerns | `prenatal_nausea_vomiting` | Nausea and Vomiting | `select` |  |  |  |
| Routine Prenatal Visit | Fetal Wellbeing and Trimester-Specific Concerns | `prenatal_sti_screen` | STI and Infection Screening (per trimester) | `select` |  |  |  |
| Routine Prenatal Visit | Fetal Wellbeing and Trimester-Specific Concerns | `prenatal_labs_reviewed` | Labs Reviewed This Visit | `select` |  |  |  |
| Routine Prenatal Visit | Fetal Wellbeing and Trimester-Specific Concerns | `prenatal_ultrasound` | Ultrasound This Visit | `select` |  |  |  |
| Routine Prenatal Visit | Fetal Wellbeing and Trimester-Specific Concerns | `prenatal_patient_concerns` | Patient Concerns and Questions | `textarea` |  |  |  |
| Routine Prenatal Visit | Fetal Wellbeing and Trimester-Specific Concerns | `prenatal_counseling` | Anticipatory Guidance Provided | `select` |  |  |  |
| Routine Prenatal Visit | Fetal Wellbeing and Trimester-Specific Concerns | `prenatal_next_visit` | Next Prenatal Visit Date | `date` |  |  |  |
| Routine Prenatal Visit | Fetal Wellbeing and Trimester-Specific Concerns | `prenatal_notes` | Prenatal Visit Notes | `textarea` |  |  |  |

### Preterm Birth Prevention — `obstetrics_preterm_birth_cf`

Screen: 1 page(s) · 2 section(s) · 9 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Preterm Birth Prevention and Acute Management | Risk Assessment and Prevention | `ptb_risk` | Preterm Birth Risk Factors | `select` |  |  |  |
| Preterm Birth Prevention and Acute Management | Risk Assessment and Prevention | `ptb_progesterone` | Progesterone Supplementation | `select` |  |  |  |
| Preterm Birth Prevention and Acute Management | Risk Assessment and Prevention | `ptb_cerclage` | Cervical Cerclage Indications | `select` |  |  |  |
| Preterm Birth Prevention and Acute Management | Acute Preterm Labor and PPROM Management | `ptb_diagnosis` | Diagnosis of Preterm Labor and PPROM | `select` |  |  |  |
| Preterm Birth Prevention and Acute Management | Acute Preterm Labor and PPROM Management | `ptb_steroids` | Antenatal Corticosteroids (ACS) | `select` |  |  |  |
| Preterm Birth Prevention and Acute Management | Acute Preterm Labor and PPROM Management | `ptb_tocolysis` | Tocolysis for Preterm Labor | `select` |  |  |  |
| Preterm Birth Prevention and Acute Management | Acute Preterm Labor and PPROM Management | `ptb_magnesium` | Magnesium Sulfate for Neuroprotection | `select` |  |  |  |
| Preterm Birth Prevention and Acute Management | Acute Preterm Labor and PPROM Management | `ptb_delivery_planning` | Delivery Timing by Gestational Age | `select` |  |  |  |
| Preterm Birth Prevention and Acute Management | Acute Preterm Labor and PPROM Management | `ptb_notes` | Preterm Birth Management Notes and MFM/Neonatology/OB/Pediatrics Coordination | `textarea` |  |  |  |

### Preterm Labor — `obstetrics_preterm_labor_pprom_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Preterm Labor and PPROM — Tocolysis, Corticosteroids, and Prevention | Preterm Labor PPROM Risk Factors and Diagnosis | `ptl_f1` | Preterm Labor Evaluation: DEFINITION (REGULAR UTERINE CONTRACTIONS WITH CERVICAL CHANGE BEFORE 37 WEEKS; PRETERM BIRTH PTB: DELIVERY BEFORE 37 WEEKS; EPIDEMIOLOGY (10 pct US BIRTHS; LEADING CAUSE NEONATAL MORBIDITY MORTALITY; RISK FACTORS (PRIOR PRETERM BIRTH STRONGEST PREDICTOR; SHORT CERVICAL LENGTH UNDER 25 mm SECOND TRIMESTER; MULTIPLE GESTATIONS; UTERINE ANOMALIES FIBROIDS; INCOMPETENT CERVIX CERVICAL INSUFFICIENCY; INFECTIONS: BACTERIAL VAGINOSIS TRICHOMONAS UTI; PREECLAMPSIA PLACENTAL ABRUPTION; SMOKING COCAINE; LOW BMI; AFRICAN AMERICAN RACE; STRESS; ASSISTED REPRODUCTION; CERVICAL SURGERY CONE BIOPSY LEEP; PPROM PRETERM PREMATURE RUPTURE MEMBRANES (BEFORE LABOR; BEFORE 37 WEEKS; DIAGNOSIS: AMNIOTIC FLUID POOLING; FERNING; NITRAZINE BLUE; AMNIOCHECK AMNIOSURE RAPID TESTS; DIAGNOSIS PRETERM LABOR (REGULAR CONTRACTIONS: OVER 4 PER HOUR; CERVICAL CHANGE: DILATION EFFACEMENT; FETAL FIBRONECTIN FFN: HIGH NEGATIVE PREDICTIVE VALUE 99 pct; POSITIVE LESS HELPFUL; CERVICAL LENGTH ULTRASOUND: UNDER 20 mm HIGH RISK; 20-30 mm INTERMEDIATE; AVOID EXCESSIVE EVALUATION OVERDIAGNOSIS; INFECTION (GROUP B STREPTOCOCCUS GBS: 10-30 pct COLONIZED; PROPHYLAXIS REDUCES NEONATAL SEPSIS; CULTURE 35-37 WEEKS; INTRAPARTUM PENICILLIN G PREFERRED; AMPICILLIN ALTERNATIVE; CEPHALOSPORINS ALLERGY; VANCOMYCIN SEVERE ALLERGY; CHORIOAMNIONITIS INFECTION RISK PPROM) | `text` |  |  |  |
| Preterm Labor and PPROM — Tocolysis, Corticosteroids, and Prevention | Preterm Labor PPROM Risk Factors and Diagnosis | `ptl_f2` | Corticosteroids Tocolysis Magnesium and Prevention | `select` |  |  |  |

## Operations

### Interpreter Services — `interpreter_services_cf`

Screen: 1 page(s) · 1 section(s) · 11 field(s) · UI LIVE · DB BUILT

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Interpreter Request | Language & Type | `languageName` | Language | `text` | Y |  |  |
| Interpreter Request | Language & Type | `languageCode` | Language Code | `text` | Y |  |  |
| Interpreter Request | Language & Type | `interpreterType` | Interpreter Type | `select` |  |  |  |
| Interpreter Request | Language & Type | `serviceType` | Service Type | `text` |  |  |  |
| Interpreter Request | Language & Type | `urgency` | Urgency | `select` |  |  |  |
| Interpreter Request | Language & Type | `appointmentDatetime` | Appointment Date/Time | `datetime-local` |  |  |  |
| Interpreter Request | Language & Type | `estimatedDuration` | Est. Duration (min) | `number` |  |  |  |
| Interpreter Request | Language & Type | `adaCompliant` | ADA Compliant | `select` |  |  |  |
| Interpreter Request | Language & Type | `titleViDocumented` | Title VI Documented | `select` |  |  |  |
| Interpreter Request | Language & Type | `status` | Status | `text` |  | status |  |
| Interpreter Request | Language & Type | `requestNumber` | Request # | `text` |  | requestNumber |  |

### Notifications — `notifications_center_cf`

Screen: 0 page(s) · 0 section(s) · 0 field(s) · UI STUB · DB BUILT · tables `NOTIFICATION_DELIVERIES`, `USERS`

_No fields declared (nav stub)._

### Operations Reports — `ops_reports_cf`

Screen: 2 page(s) · 2 section(s) · 12 field(s) · UI LIVE · DB BUILT · tables `APPOINTMENTS`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| PM Task Status | Task Run | `jobName` | Job Name | `text` | Y | jobName |  |
| PM Task Status | Task Run | `jobType` | Job Type | `text` |  | jobType |  |
| PM Task Status | Task Run | `status` | Status | `select` |  | status |  |
| PM Task Status | Task Run | `triggeredBy` | Triggered By | `text` |  | triggeredBy |  |
| PM Task Status | Task Run | `notes` | Notes | `textarea` |  | notes |  |
| PM Task Status | Task Run | `errorMessage` | Error Message | `textarea` |  | errorMessage |  |
| Provider Productivity | Productivity Report | `providerId` | Provider | `text` |  | providerId |  |
| Provider Productivity | Productivity Report | `apptBooked` | Booked | `number` |  | apptBooked |  |
| Provider Productivity | Productivity Report | `apptSeen` | Seen | `number` |  | apptSeen |  |
| Provider Productivity | Productivity Report | `apptCancelled` | Cancelled | `number` |  | apptCancelled |  |
| Provider Productivity | Productivity Report | `noShow` | No-Show | `number` |  | noShow |  |
| Provider Productivity | Productivity Report | `uniquePatients` | Unique Patients | `number` |  | uniquePatients |  |

### PM Task Status — `PM_TASK_STATUS`

Screen: 1 page(s) · 1 section(s) · 12 field(s) · UI LIVE · DB BUILT · tables `APPOINTMENTS`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Task Run | Run Log | `pmtsId` | Run ID | `text` |  |  |  |
| Task Run | Run Log | `pmtsPracticeId` | Practice ID | `text` |  |  |  |
| Task Run | Run Log | `pmtsJobName` | Job Name (required) | `text` | Y |  |  |
| Task Run | Run Log | `pmtsJobType` | Job Type (custom) | `text` |  |  |  |
| Task Run | Run Log | `pmtsStatus` | Status (completed/failed/running) | `text` |  |  |  |
| Task Run | Run Log | `pmtsStartedAt` | Started At | `text` |  |  |  |
| Task Run | Run Log | `pmtsEndedAt` | Ended At | `text` |  |  |  |
| Task Run | Run Log | `pmtsDurationMs` | Duration (ms) | `text` |  |  |  |
| Task Run | Run Log | `pmtsRecordCount` | Record Count | `text` |  |  |  |
| Task Run | Run Log | `pmtsNotes` | Notes | `text` |  |  |  |
| Task Run | Run Log | `pmtsErrorMessage` | Error Message | `text` |  |  |  |
| Task Run | Run Log | `pmtsTriggeredBy` | Triggered By (scheduler) | `text` |  |  |  |

### Patient Messages — `messaging_cf`

Screen: 3 page(s) · 5 section(s) · 22 field(s) · UI LIVE · DB BUILT · tables `PATIENTS`, `PORTAL_PATIENT_RELATIONSHIPS`, `PORTAL_SESSIONS`, `PORTAL_USERS`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Message | Message | `patientName` | Patient | `text` |  |  |  |
| Message | Message | `direction` | Direction | `select` |  |  |  |
| Message | Message | `subject` | Subject | `text` | Y |  |  |
| Message | Message | `status` | Status | `select` |  |  |  |
| Message | Message Body | `body` | Message | `textarea` | Y |  |  |
| Message | Staff Reply | `replyBody` | Reply | `textarea` |  |  |  |
| Phone Message Work Queue (ECW-OPS-5) | Phone Message (ECW-OPS-5) | `callerName` | Caller Name | `text` |  |  |  |
| Phone Message Work Queue (ECW-OPS-5) | Phone Message (ECW-OPS-5) | `callerPhone` | Callback Number | `tel` |  |  |  |
| Phone Message Work Queue (ECW-OPS-5) | Phone Message (ECW-OPS-5) | `callDateTime` | Call Date/Time | `text` |  |  |  |
| Phone Message Work Queue (ECW-OPS-5) | Phone Message (ECW-OPS-5) | `callerRelationship` | Caller Relationship | `select` |  |  |  |
| Phone Message Work Queue (ECW-OPS-5) | Phone Message (ECW-OPS-5) | `urgency` | Urgency | `select` |  |  |  |
| Phone Message Work Queue (ECW-OPS-5) | Phone Message (ECW-OPS-5) | `assignedTo` | Assigned To | `text` |  |  |  |
| Phone Message Work Queue (ECW-OPS-5) | Phone Message (ECW-OPS-5) | `messageText` | Message | `textarea` |  |  |  |
| Phone Message Work Queue (ECW-OPS-5) | Phone Message (ECW-OPS-5) | `actionTaken` | Action Taken | `textarea` |  |  |  |
| Phone Encounter Documentation (ECW-OPS-6) | Phone Encounter Record (ECW-OPS-6) | `encounterType` | Encounter Type | `select` |  |  |  |
| Phone Encounter Documentation (ECW-OPS-6) | Phone Encounter Record (ECW-OPS-6) | `chiefComplaint` | Chief Complaint / Reason | `text` |  |  |  |
| Phone Encounter Documentation (ECW-OPS-6) | Phone Encounter Record (ECW-OPS-6) | `encounterNote` | Encounter Documentation | `textarea` |  |  |  |
| Phone Encounter Documentation (ECW-OPS-6) | Phone Encounter Record (ECW-OPS-6) | `assignedProvider` | Assigned Provider | `text` |  |  |  |
| Phone Encounter Documentation (ECW-OPS-6) | Phone Encounter Record (ECW-OPS-6) | `refillAuthorized` | Refill Authorized | `checkbox` |  |  |  |
| Phone Encounter Documentation (ECW-OPS-6) | Phone Encounter Record (ECW-OPS-6) | `refillMedication` | Refill Medication | `text` |  |  |  |
| Phone Encounter Documentation (ECW-OPS-6) | Phone Encounter Record (ECW-OPS-6) | `followUpRequired` | Follow-Up Appointment Required | `checkbox` |  |  |  |
| Phone Encounter Documentation (ECW-OPS-6) | Phone Encounter Record (ECW-OPS-6) | `billable` | Billable (G2012 / 99441-99443) | `checkbox` |  |  |  |

### Phone Messages — `phone_message_work_queue_cf`

Screen: 1 page(s) · 1 section(s) · 7 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Phone Message | Message Details | `patientName` | Patient | `text` |  |  |  |
| Phone Message | Message Details | `severity` | Urgency | `select` |  |  |  |
| Phone Message | Message Details | `status` | Status | `select` |  |  |  |
| Phone Message | Message Details | `assignedTo` | Assigned To | `text` |  |  |  |
| Phone Message | Message Details | `dueDate` | Due | `date` |  |  |  |
| Phone Message | Message Details | `notes` | Message / Notes | `textarea` |  |  |  |
| Phone Message | Message Details | `completedAt` | Completed At | `text` |  |  |  |

### Telephone Encounters — `telephone_encounter_cf`

Screen: 1 page(s) · 2 section(s) · 12 field(s) · UI LIVE · DB BUILT

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Call Details | Caller Information | `callerName` | Caller Name | `text` | Y |  |  |
| Call Details | Caller Information | `callerPhone` | Caller Phone | `tel` |  |  |  |
| Call Details | Caller Information | `callDateTime` | Date & Time | `text` |  |  |  |
| Call Details | Caller Information | `encounterType` | Call Type | `select` |  |  |  |
| Call Details | Caller Information | `subject` | Subject | `text` | Y |  |  |
| Call Details | Caller Information | `message` | Message | `textarea` |  |  |  |
| Call Details | Disposition | `priority` | Priority | `select` |  |  |  |
| Call Details | Disposition | `status` | Status | `select` |  |  |  |
| Call Details | Disposition | `disposition` | Disposition | `text` |  |  |  |
| Call Details | Disposition | `callDurationMins` | Duration (min) | `number` |  |  |  |
| Call Details | Disposition | `callbackRequested` | Callback Requested | `checkbox` |  |  |  |
| Call Details | Disposition | `notes` | Notes | `textarea` |  |  |  |

## Pediatric Subspecialties

### Neonatology — `neonatology_cf`

Screen: 1 page(s) · 4 section(s) · 15 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Neonatology / NICU Assessment | Infant Details | `gestational_age_at_birth` | Gestational Age at Birth (weeks) | `number` |  |  |  |
| Neonatology / NICU Assessment | Infant Details | `corrected_age_weeks` | Corrected Gestational Age Now (weeks) | `number` |  |  |  |
| Neonatology / NICU Assessment | Infant Details | `birth_weight_grams` | Birth Weight (grams) | `number` |  |  |  |
| Neonatology / NICU Assessment | Infant Details | `current_weight_grams` | Current Weight (grams) | `number` |  |  |  |
| Neonatology / NICU Assessment | Infant Details | `day_of_life` | Day of Life | `number` |  |  |  |
| Neonatology / NICU Assessment | Infant Details | `admission_reason` | Admission Reason | `select` |  |  |  |
| Neonatology / NICU Assessment | Respiratory Status | `respiratory_support` | Current Respiratory Support | `select` |  |  |  |
| Neonatology / NICU Assessment | Respiratory Status | `fio2_pct` | FiO2 (%) | `number` |  |  |  |
| Neonatology / NICU Assessment | Respiratory Status | `surfactant_given` | Surfactant administered | `checkbox` |  |  |  |
| Neonatology / NICU Assessment | Feeding and Nutrition | `feeding_type` | Feeding Type | `select` |  |  |  |
| Neonatology / NICU Assessment | Feeding and Nutrition | `feeding_route` | Feeding Route | `select` |  |  |  |
| Neonatology / NICU Assessment | Feeding and Nutrition | `weight_gain_adequate` | Weight gain adequate (≥15 g/kg/day preterm) | `checkbox` |  |  |  |
| Neonatology / NICU Assessment | Plan and Discharge Goals | `discharge_criteria_met` | Discharge criteria met (temp/weight/oral feeds/apnea-free) | `checkbox` |  |  |  |
| Neonatology / NICU Assessment | Plan and Discharge Goals | `discharge_target_date` | Estimated Discharge Target Date | `date` |  |  |  |
| Neonatology / NICU Assessment | Plan and Discharge Goals | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Ped Neurology — `pediatric_neurology_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Neurology Evaluation | Referral Reason | `age_years` | Age (years) | `number` |  |  |  |
| Pediatric Neurology Evaluation | Referral Reason | `chief_complaint` | Chief Complaint | `select` |  |  |  |
| Pediatric Neurology Evaluation | Developmental Milestones | `gross_motor` | Gross Motor | `select` |  |  |  |
| Pediatric Neurology Evaluation | Developmental Milestones | `fine_motor` | Fine Motor | `select` |  |  |  |
| Pediatric Neurology Evaluation | Developmental Milestones | `language` | Language / Communication | `select` |  |  |  |
| Pediatric Neurology Evaluation | Developmental Milestones | `social_adaptive` | Social / Adaptive | `select` |  |  |  |
| Pediatric Neurology Evaluation | Developmental Milestones | `eeg_done` | EEG obtained | `checkbox` |  |  |  |
| Pediatric Neurology Evaluation | Developmental Milestones | `mri_brain` | Brain MRI obtained | `checkbox` |  |  |  |
| Pediatric Neurology Evaluation | Plan | `early_intervention` | Early Intervention / school services referral (EI under 3, CPSE/CSE 3+) | `checkbox` |  |  |  |
| Pediatric Neurology Evaluation | Plan | `neuropsych_testing` | Neuropsychological testing ordered | `checkbox` |  |  |  |
| Pediatric Neurology Evaluation | Plan | `aed_started` | AED initiated (for epilepsy) | `checkbox` |  |  |  |
| Pediatric Neurology Evaluation | Plan | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Ped Oncology — `pediatric_oncology_cf`

Screen: 1 page(s) · 3 section(s) · 11 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Oncology Visit | Cancer Diagnosis | `cancer_type` | Cancer Type | `select` |  |  |  |
| Pediatric Oncology Visit | Cancer Diagnosis | `diagnosis_date` | Date of Diagnosis | `date` |  |  |  |
| Pediatric Oncology Visit | Cancer Diagnosis | `risk_stratification` | Risk Stratification | `select` |  |  |  |
| Pediatric Oncology Visit | Cancer Diagnosis | `protocol` | Treatment Protocol / COG Study # | `text` |  |  |  |
| Pediatric Oncology Visit | Treatment Status | `treatment_phase` | Treatment Phase | `select` |  |  |  |
| Pediatric Oncology Visit | Treatment Status | `anc` | ANC (cells/μL) | `number` |  |  |  |
| Pediatric Oncology Visit | Treatment Status | `plt` | Platelets (K/μL) | `number` |  |  |  |
| Pediatric Oncology Visit | Treatment Status | `fever_present` | Fever / febrile neutropenia (ANC <500) | `checkbox` |  |  |  |
| Pediatric Oncology Visit | Plan | `hospital_admission` | Hospital admission indicated (febrile neutropenia / toxicity) | `checkbox` |  |  |  |
| Pediatric Oncology Visit | Plan | `next_chemo_date` | Next Scheduled Chemotherapy Date | `date` |  |  |  |
| Pediatric Oncology Visit | Plan | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Pediatric Cardiology — `pediatric_cardiology_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Cardiology — Congenital Heart Disease and Arrhythmia | Congenital Heart Disease | `chd_type` | CHD Type | `select` |  |  |  |
| Pediatric Cardiology — Congenital Heart Disease and Arrhythmia | Congenital Heart Disease | `oxygen_saturation` | Baseline Oxygen Saturation (%) | `number` |  |  |  |
| Pediatric Cardiology — Congenital Heart Disease and Arrhythmia | Arrhythmia | `arrhythmia_type` | Arrhythmia Type | `select` |  |  |  |

### Pediatric Endocrinology — `pediatric_endocrinology_cf`

Screen: 1 page(s) · 3 section(s) · 7 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Endocrinology — Growth, Puberty, and Diabetes | Growth Assessment | `height_sds` | Height SDS (standard deviations from mean; <-2 SDS = short stature; mid-parental height target ± 2 SDS) | `number` |  |  |  |
| Pediatric Endocrinology — Growth, Puberty, and Diabetes | Growth Assessment | `growth_cause` | Growth Disorder Etiology | `select` |  |  |  |
| Pediatric Endocrinology — Growth, Puberty, and Diabetes | Puberty Assessment | `pubertal_stage` | Tanner Stage | `select` |  |  |  |
| Pediatric Endocrinology — Growth, Puberty, and Diabetes | Puberty Assessment | `puberty_concern` | Puberty Concern | `select` |  |  |  |
| Pediatric Endocrinology — Growth, Puberty, and Diabetes | Type 1 Diabetes Management | `a1c` | HbA1c (%) | `number` |  |  |  |
| Pediatric Endocrinology — Growth, Puberty, and Diabetes | Type 1 Diabetes Management | `insulin_regimen` | Insulin Regimen | `select` |  |  |  |
| Pediatric Endocrinology — Growth, Puberty, and Diabetes | Type 1 Diabetes Management | `cgm` | CGM Use | `select` |  |  |  |

### Pediatric Epilepsy — `pediatric_neurology_seizure_cf`

Screen: 1 page(s) · 2 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Epilepsy Assessment | Seizure Classification (ILAE 2017) | `onset` | Seizure Onset Type | `select` |  |  |  |
| Pediatric Epilepsy Assessment | Seizure Classification (ILAE 2017) | `epilepsy_syndrome` | Epilepsy Syndrome (if identified — CSWS, LKS, Lennox-Gastaut, BECTS/SELECTS, JMEI, childhood absence; specific EEG signatures and age of onset) | `text` |  |  |  |
| Pediatric Epilepsy Assessment | Antiseizure Medication (ASM) | `current_asm` | Current ASM(s) (drug, dose, mg/kg/day, frequency, level if applicable, side effects — levetiracetam behavioral, valproate hepatotoxicity/weight gain, lamotrigine rash) | `text` |  |  |  |
| Pediatric Epilepsy Assessment | Antiseizure Medication (ASM) | `rescue_therapy` | Seizure Rescue Protocol (diazepam rectal 0.2-0.5 mg/kg; midazolam intranasal 0.2 mg/kg; diazepam nasal spray Diastat; lorazepam buccal — for seizures >5 min at home; school action plan on file) | `text` |  |  |  |
| Pediatric Epilepsy Assessment | Antiseizure Medication (ASM) | `refractory_options` | Refractory Epilepsy Options (if ≥2 adequate ASMs failed) | `select` |  |  |  |

### Pediatric GI — `pediatric_gastroenterology_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Gastroenterology Assessment | Diagnosis | `gi_dx` | Gastrointestinal Diagnosis | `select` |  |  |  |
| Pediatric Gastroenterology Assessment | Nutritional Status | `growth_percentile` | Weight/Height Percentile (WHO growth chart; Crohn disease growth failure in 15-40%; catch-up growth goal after therapy; pubertal delay assessment) | `text` |  |  |  |
| Pediatric Gastroenterology Assessment | Nutritional Status | `nutritional_support` | Nutritional Support | `select` |  |  |  |

## Plastic Surgery

### Acute Burn Assessment — `burn_acute_assessment_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Acute Burn Assessment | Burn Characteristics | `mechanism` | Burn Mechanism | `select` |  |  |  |
| Acute Burn Assessment | Burn Characteristics | `tbsa_estimate` | TBSA % Burned (Rule of Nines or Lund-Browder chart for children) | `number` |  |  |  |
| Acute Burn Assessment | Burn Characteristics | `burn_depth` | Predominant Burn Depth | `select` |  |  |  |
| Acute Burn Assessment | Resuscitation (if TBSA >20%) | `parkland_formula` | Parkland Formula: 4 mL x kg x %TBSA = total in 24h (first half in 8h from injury time; second half over next 16h — use LR) | `text` |  |  |  |
| Acute Burn Assessment | Resuscitation (if TBSA >20%) | `urine_output_target` | Urine Output Target: 0.5-1.0 mL/kg/hr adults; 1 mL/kg/hr children; adjust fluid rate accordingly | `text` |  |  |  |
| Acute Burn Assessment | Resuscitation (if TBSA >20%) | `inhalation_injury` | Inhalation injury suspected (singed nares/eyebrows, hoarseness, carbonaceous sputum, facial burns, enclosed space fire) — early intubation before edema | `checkbox` |  |  |  |
| Acute Burn Assessment | Wound Plan | `early_excision` | Early tangential excision and grafting planned (within 48-72h for deep partial/full-thickness: reduces infection, LOS, mortality) | `checkbox` |  |  |  |
| Acute Burn Assessment | Wound Plan | `dressing` | Initial Dressing | `select` |  |  |  |
| Acute Burn Assessment | Wound Plan | `tetanus` | Tetanus status updated (Td booster if >5 years; TIG if unknown / unimmunized) | `checkbox` |  |  |  |

### Breast Reconstruction — `plastic_breast_reconstruction_cf`

Screen: 1 page(s) · 2 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Breast Reconstruction Consultation | Oncologic Context | `mastectomy_type` | Mastectomy Type | `select` |  |  |  |
| Breast Reconstruction Consultation | Oncologic Context | `radiation_planned` | Postmastectomy Radiation (PMRT) Status | `select` |  |  |  |
| Breast Reconstruction Consultation | Reconstruction Options Discussion | `timing` | Reconstruction Timing | `select` |  |  |  |
| Breast Reconstruction Consultation | Reconstruction Options Discussion | `reconstruction_type` | Reconstruction Type | `select` |  |  |  |
| Breast Reconstruction Consultation | Reconstruction Options Discussion | `patient_concerns` | Patient Priorities and Concerns (symmetry, nipple reconstruction, contralateral balancing, trade-offs discussed — BRCA status, bilateral considerations) | `textarea` |  |  |  |

### Breast Reconstruction — `plastic_surgery_breast_reconstruction_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Breast Reconstruction — Implant and Autologous Flap Planning | Reconstruction Timing and Approach | `timing` | Reconstruction Timing | `select` |  |  |  |
| Breast Reconstruction — Implant and Autologous Flap Planning | Reconstruction Timing and Approach | `approach` | Reconstruction Approach | `select` |  |  |  |
| Breast Reconstruction — Implant and Autologous Flap Planning | Nipple-Areola Complex | `nac_plan` | NAC Reconstruction Plan | `select` |  |  |  |
| Breast Reconstruction — Implant and Autologous Flap Planning | Nipple-Areola Complex | `complications` | Complication Risk Assessment (radiation history (most important risk factor); smoking (mandatory cessation 4+ weeks preop — fold necrosis risk); BMI >35; diabetes; prior chest surgery; bilateral vs. unilateral; infection: 1-3%; implant loss: 1-10%; seroma; capsular contracture Baker III-IV: 15-40% in radiated; discuss at consent) | `textarea` |  |  |  |

### Flap Reconstruction — `plastic_reconstruction_flap_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Reconstructive Flap Planning | Defect Assessment | `defect_location` | Defect Location (anatomic region — head/neck, breast, trunk, extremity, foot/ankle) | `text` |  |  |  |
| Reconstructive Flap Planning | Defect Assessment | `defect_size` | Defect Dimensions (length x width x depth in cm) | `text` |  |  |  |
| Reconstructive Flap Planning | Defect Assessment | `defect_etiology` | Defect Etiology | `select` |  |  |  |
| Reconstructive Flap Planning | Defect Assessment | `exposed_structures` | Exposed Structures (bone, tendon, hardware, vessels, viscera — direct determinant of reconstruction tier) | `textarea` |  |  |  |
| Reconstructive Flap Planning | Reconstructive Ladder Decision | `reconstruction_tier` | Reconstructive Option Selected | `select` |  |  |  |
| Reconstructive Flap Planning | Reconstructive Ladder Decision | `flap_type` | Specific Flap Name and Perforator Vessel (e.g., DIEP — deep inferior epigastric perforator; ALT — anterolateral thigh; fibular free flap) | `text` |  |  |  |
| Reconstructive Flap Planning | Reconstructive Ladder Decision | `recipient_vessels` | Recipient Vessels for Microsurgical Anastomosis (if free flap — preoperative vascular mapping with CTA) | `text` |  |  |  |
| Reconstructive Flap Planning | Post-Op Flap Monitoring Protocol | `monitoring_frequency` | Flap Check Frequency | `select` |  |  |  |
| Reconstructive Flap Planning | Post-Op Flap Monitoring Protocol | `monitoring_parameters` | Flap Monitoring Parameters (color, temperature, turgor, capillary refill, Doppler signal, implantable probe if used) | `textarea` |  |  |  |
| Reconstructive Flap Planning | Post-Op Flap Monitoring Protocol | `dvt_prophylaxis` | DVT prophylaxis protocol (sequential compression devices; anticoagulation per attending preference; early ambulation) | `checkbox` |  |  |  |

### Hand Surgery Eval — `plastic_hand_surgery_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hand Surgery Evaluation | Injury / Pathology | `hand_condition` | Primary Condition | `select` |  |  |  |
| Hand Surgery Evaluation | Injury / Pathology | `dominant_hand` | Hand Dominance and Injured Side | `select` |  |  |  |
| Hand Surgery Evaluation | Neurologic Function | `two_point_discrimination` | Two-Point Discrimination (normal <6 mm; >15 mm = poor sensation; test each digit independently) | `text` |  |  |  |
| Hand Surgery Evaluation | Neurologic Function | `median_nerve` | Median nerve function intact (thumb opposition; index/long finger DIP flexion — FDP; thenar motor) | `checkbox` |  |  |  |
| Hand Surgery Evaluation | Neurologic Function | `ulnar_nerve` | Ulnar nerve function intact (ring/small finger intrinsics; Froment sign negative; ring/small DIP flexion) | `checkbox` |  |  |  |
| Hand Surgery Evaluation | Neurologic Function | `radial_nerve` | Radial nerve function intact (wrist extension; finger MP extension — EPL, EDC) | `checkbox` |  |  |  |
| Hand Surgery Evaluation | Management Plan | `operative_plan` | Operative Plan (if indicated — tendon repair, ORIF, nerve repair, replantation, fasciectomy) | `textarea` |  |  |  |
| Hand Surgery Evaluation | Management Plan | `therapy_referral` | Hand therapy referral (certified hand therapist — CHT; splinting, edema control, ROM, strengthening, desensitization) | `checkbox` |  |  |  |
| Hand Surgery Evaluation | Management Plan | `return_to_work` | Estimated Return to Work / Activity Timeline (light duty vs. full duty; significant functional impact on livelihood) | `text` |  |  |  |

### Plastic Surgery — `plastic_surgery_consult_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Plastic Surgery Consultation | Reason for Consultation | `consult_type` | Consult Category | `select` |  |  |  |
| Plastic Surgery Consultation | Reason for Consultation | `referring_dx` | Referring Diagnosis / Indication | `text` |  |  |  |
| Plastic Surgery Consultation | Exam Findings | `defect_size_cm` | Defect / Lesion Size (cm) | `text` |  |  |  |
| Plastic Surgery Consultation | Exam Findings | `defect_location` | Anatomic Location | `text` |  |  |  |
| Plastic Surgery Consultation | Exam Findings | `tissue_quality` | Local Tissue Quality | `select` |  |  |  |
| Plastic Surgery Consultation | Exam Findings | `prior_surgery_at_site` | Prior surgery or radiation at site | `checkbox` |  |  |  |
| Plastic Surgery Consultation | Surgical Plan | `planned_procedure` | Planned Procedure | `text` |  |  |  |
| Plastic Surgery Consultation | Surgical Plan | `reconstruction_technique` | Reconstruction Technique (if applicable) | `select` |  |  |  |
| Plastic Surgery Consultation | Surgical Plan | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Skin Cancer Recon — `plastic_skin_cancer_reconstruction_cf`

Screen: 1 page(s) · 2 section(s) · 7 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Skin Cancer Reconstruction (Post-Mohs / Excision) | Lesion Details | `cancer_type` | Cancer Type | `select` |  |  |  |
| Skin Cancer Reconstruction (Post-Mohs / Excision) | Lesion Details | `location` | Defect Location (nose, ear, lip, eyelid, scalp, forehead, cheek — critical cosmetic subunit) | `text` |  |  |  |
| Skin Cancer Reconstruction (Post-Mohs / Excision) | Lesion Details | `defect_size_recon` | Post-Excision Defect Size (cm x cm) | `text` |  |  |  |
| Skin Cancer Reconstruction (Post-Mohs / Excision) | Lesion Details | `mohs_layers` | Mohs Layers Required (if Mohs) — more layers = larger defect | `number` |  |  |  |
| Skin Cancer Reconstruction (Post-Mohs / Excision) | Reconstruction Plan | `closure_type` | Reconstruction Approach | `select` |  |  |  |
| Skin Cancer Reconstruction (Post-Mohs / Excision) | Reconstruction Plan | `cosmetic_subunit_principle` | Aesthetic subunit principle applied (replace entire cosmetic subunit if >50% involved — better camouflage) | `checkbox` |  |  |  |
| Skin Cancer Reconstruction (Post-Mohs / Excision) | Reconstruction Plan | `follow_up_timeline` | Suture Removal / Follow-Up Timeline (face: 5-7 days; scalp/trunk: 10-14 days; post-op scar management) | `text` |  |  |  |

## Preventive Medicine

### Adolescent Health — `preventive_adolescent_cf`

Screen: 1 page(s) · 4 section(s) · 27 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Adolescent Preventive Care Visit | Growth and Vital Signs | `adol_age` | Age (years) | `number` |  |  |  |
| Adolescent Preventive Care Visit | Growth and Vital Signs | `adol_height_cm` | Height (cm) | `number` |  |  |  |
| Adolescent Preventive Care Visit | Growth and Vital Signs | `adol_weight_kg` | Weight (kg) | `number` |  |  |  |
| Adolescent Preventive Care Visit | Growth and Vital Signs | `adol_bmi_percentile` | BMI Percentile (for age and sex) | `number` |  |  |  |
| Adolescent Preventive Care Visit | Growth and Vital Signs | `adol_bmi_category` | BMI Category | `select` |  |  |  |
| Adolescent Preventive Care Visit | Growth and Vital Signs | `adol_bp` | Blood Pressure (mmHg) - hypertension over 130/80 age 13+ | `text` |  |  |  |
| Adolescent Preventive Care Visit | Growth and Vital Signs | `adol_tanner_stage` | Tanner Stage (Pubertal Development) | `select` |  |  |  |
| Adolescent Preventive Care Visit | Behavioral Health Screening | `adol_crafft_score` | CRAFFT Substance Use Score (age 12-21, pathologic 2 or above) | `number` |  |  |  |
| Adolescent Preventive Care Visit | Behavioral Health Screening | `adol_crafft_result` | CRAFFT Interpretation | `select` |  |  |  |
| Adolescent Preventive Care Visit | Behavioral Health Screening | `adol_phq_a` | PHQ-A / PHQ-9 Depression Screen (USPSTF 12+) | `select` |  |  |  |
| Adolescent Preventive Care Visit | Behavioral Health Screening | `adol_suicide_screen` | Suicide/Self-Harm Screening (ASQ or PHQ-9 Q9) | `select` |  |  |  |
| Adolescent Preventive Care Visit | Behavioral Health Screening | `adol_gad7` | Anxiety Screening (GAD-7) | `select` |  |  |  |
| Adolescent Preventive Care Visit | Behavioral Health Screening | `adol_screen_time` | Screen Time (hours per day) | `select` |  |  |  |
| Adolescent Preventive Care Visit | Behavioral Health Screening | `adol_sexual_health` | Sexual Health (HEEADSSS) | `select` |  |  |  |
| Adolescent Preventive Care Visit | Behavioral Health Screening | `adol_lgbtq` | LGBTQ+ Identity and Support | `select` |  |  |  |
| Adolescent Preventive Care Visit | Musculoskeletal and Sports | `adol_scoliosis` | Scoliosis Screen (Adams forward bend test) | `select` |  |  |  |
| Adolescent Preventive Care Visit | Musculoskeletal and Sports | `adol_sports_physical` | Pre-Participation Physical Evaluation (PPE) | `select` |  |  |  |
| Adolescent Preventive Care Visit | Musculoskeletal and Sports | `adol_cardiac_screening` | Cardiac Screening (PPE - sudden cardiac death) | `select` |  |  |  |
| Adolescent Preventive Care Visit | Immunizations and Screenings | `adol_hpv` | HPV Vaccine (ACIP: start at age 11-12, series through 26) | `select` |  |  |  |
| Adolescent Preventive Care Visit | Immunizations and Screenings | `adol_meningococcal` | Meningococcal Vaccine (MenACWY at 11, booster at 16) | `select` |  |  |  |
| Adolescent Preventive Care Visit | Immunizations and Screenings | `adol_tdap` | Tdap (single dose at 11-12 if not given) | `select` |  |  |  |
| Adolescent Preventive Care Visit | Immunizations and Screenings | `adol_flu_annual` | Annual Influenza Vaccine | `select` |  |  |  |
| Adolescent Preventive Care Visit | Immunizations and Screenings | `adol_vision_screen` | Vision Screening | `select` |  |  |  |
| Adolescent Preventive Care Visit | Immunizations and Screenings | `adol_hearing` | Hearing Screen | `select` |  |  |  |
| Adolescent Preventive Care Visit | Immunizations and Screenings | `adol_anemia_screen` | Anemia Screening (adolescent females) | `select` |  |  |  |
| Adolescent Preventive Care Visit | Immunizations and Screenings | `adol_heeadsss` | HEEADSSS Documentation (Home, Education, Eating, Activities, Drugs, Sex, Safety, Suicide) | `textarea` |  |  |  |
| Adolescent Preventive Care Visit | Immunizations and Screenings | `adol_notes` | Additional Notes and Anticipatory Guidance | `textarea` |  |  |  |

### Adult Preventive Care — `preventive_care_adult_cf`

Screen: 1 page(s) · 4 section(s) · 18 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Adult Preventive Care Visit | Cancer Screening (USPSTF) | `mammogram` | Mammography (women 40–74) | `select` |  |  |  |
| Adult Preventive Care Visit | Cancer Screening (USPSTF) | `pap_hpv` | Cervical cancer screening (Pap/HPV co-test) | `select` |  |  |  |
| Adult Preventive Care Visit | Cancer Screening (USPSTF) | `colorectal_screening` | Colorectal Cancer Screening (45–75) | `select` |  |  |  |
| Adult Preventive Care Visit | Cancer Screening (USPSTF) | `lung_ldct` | Lung Cancer Screening (LDCT, 50–80, ≥20 pack-years) | `select` |  |  |  |
| Adult Preventive Care Visit | Cancer Screening (USPSTF) | `aaa_screen` | AAA Ultrasound (one-time, men 65–75 ever-smokers) | `select` |  |  |  |
| Adult Preventive Care Visit | Cancer Screening (USPSTF) | `prostate_discussion` | PSA screening shared decision-making done (men 50–69) | `checkbox` |  |  |  |
| Adult Preventive Care Visit | Cardiometabolic Screening | `bp_screen` | Blood Pressure Measured | `select` |  |  |  |
| Adult Preventive Care Visit | Cardiometabolic Screening | `lipid_screen` | Lipid Panel (fasting) | `select` |  |  |  |
| Adult Preventive Care Visit | Cardiometabolic Screening | `diabetes_screen` | Diabetes Screening (BMI ≥25 / age 35–70) | `select` |  |  |  |
| Adult Preventive Care Visit | Immunizations | `flu_vaccine` | Influenza Vaccine (annual) | `select` |  |  |  |
| Adult Preventive Care Visit | Immunizations | `covid_vaccine` | COVID-19 Vaccine (annual updated) | `select` |  |  |  |
| Adult Preventive Care Visit | Immunizations | `tdap_td` | Tdap / Td Booster (every 10 years) | `select` |  |  |  |
| Adult Preventive Care Visit | Immunizations | `shingrix` | Shingrix (Shingles, age ≥50) | `select` |  |  |  |
| Adult Preventive Care Visit | Immunizations | `pneumococcal` | Pneumococcal (PCV15/20, age ≥65) | `select` |  |  |  |
| Adult Preventive Care Visit | Behavioral Counseling | `tobacco_screen` | Tobacco / Nicotine Status | `select` |  |  |  |
| Adult Preventive Care Visit | Behavioral Counseling | `alcohol_audit_c` | AUDIT-C Score | `number` |  |  |  |
| Adult Preventive Care Visit | Behavioral Counseling | `depression_phq2` | PHQ-2 Score | `number` |  |  |  |
| Adult Preventive Care Visit | Behavioral Counseling | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Geriatric Assessment — `preventive_geriatric_cf`

Screen: 1 page(s) · 6 section(s) · 30 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Comprehensive Geriatric Assessment | Patient Overview | `ger_age` | Age (years) | `number` |  |  |  |
| Comprehensive Geriatric Assessment | Patient Overview | `ger_living_situation` | Living Situation | `select` |  |  |  |
| Comprehensive Geriatric Assessment | Patient Overview | `ger_caregiver` | Primary Caregiver Name and Relationship | `text` |  |  |  |
| Comprehensive Geriatric Assessment | Patient Overview | `ger_advance_directive` | Advance Directive / Healthcare Proxy | `select` |  |  |  |
| Comprehensive Geriatric Assessment | Patient Overview | `ger_polst` | POLST / MOLST on File | `select` |  |  |  |
| Comprehensive Geriatric Assessment | Frailty and Physical Function | `ger_frailty_phenotype` | Fried Frailty Phenotype (5 criteria) | `select` |  |  |  |
| Comprehensive Geriatric Assessment | Frailty and Physical Function | `ger_gait_speed` | Gait Speed (m/s) - slow under 0.8 m/s (4m walk test) | `number` |  |  |  |
| Comprehensive Geriatric Assessment | Frailty and Physical Function | `ger_tug_test` | Timed Up and Go (TUG) - seconds (fall risk over 12s) | `number` |  |  |  |
| Comprehensive Geriatric Assessment | Frailty and Physical Function | `ger_grip_strength` | Grip Strength (kg) - weak under 27 (M) or under 16 (F) | `number` |  |  |  |
| Comprehensive Geriatric Assessment | Frailty and Physical Function | `ger_chair_stands` | 5x Chair Stand Test (seconds) - over 12s = low strength | `number` |  |  |  |
| Comprehensive Geriatric Assessment | Frailty and Physical Function | `ger_weight_loss` | Unintentional Weight Loss | `select` |  |  |  |
| Comprehensive Geriatric Assessment | Cognition and Mental Health | `ger_moca_score` | MoCA Score (out of 30, impairment under 26) | `number` |  |  |  |
| Comprehensive Geriatric Assessment | Cognition and Mental Health | `ger_mmse_score` | MMSE Score (out of 30, impairment under 24) | `number` |  |  |  |
| Comprehensive Geriatric Assessment | Cognition and Mental Health | `ger_cognitive_concern` | Cognitive Concern Level | `select` |  |  |  |
| Comprehensive Geriatric Assessment | Cognition and Mental Health | `ger_gds_score` | GDS-15 Depression Score (depressed 5+/15, or GDS-30) | `number` |  |  |  |
| Comprehensive Geriatric Assessment | Cognition and Mental Health | `ger_depression_status` | Depression Status | `select` |  |  |  |
| Comprehensive Geriatric Assessment | Cognition and Mental Health | `ger_delirium_history` | Delirium History | `select` |  |  |  |
| Comprehensive Geriatric Assessment | Functional Status | `ger_adl_status` | ADL Status (Bathing, Dressing, Toileting, Transferring, Continence, Feeding) | `select` |  |  |  |
| Comprehensive Geriatric Assessment | Functional Status | `ger_iadl_status` | IADL Status (Meals, Housework, Laundry, Shopping, Finance, Phone, Medications, Transportation) | `select` |  |  |  |
| Comprehensive Geriatric Assessment | Functional Status | `ger_driving` | Driving | `select` |  |  |  |
| Comprehensive Geriatric Assessment | Fall Risk and Prevention | `ger_fall_history` | Fall History (past 12 months) | `select` |  |  |  |
| Comprehensive Geriatric Assessment | Fall Risk and Prevention | `ger_fall_risk_factors` | Fall Risk Factors (polypharmacy, psychotropics, orthostasis, vision, footwear, home hazards) | `textarea` |  |  |  |
| Comprehensive Geriatric Assessment | Fall Risk and Prevention | `ger_fall_interventions` | Fall Prevention Interventions | `select` |  |  |  |
| Comprehensive Geriatric Assessment | Fall Risk and Prevention | `ger_orthostatic_bp` | Orthostatic Hypotension (drop over 20 systolic / 10 diastolic) | `select` |  |  |  |
| Comprehensive Geriatric Assessment | Polypharmacy and Medication Review | `ger_medication_count` | Total Number of Medications | `number` |  |  |  |
| Comprehensive Geriatric Assessment | Polypharmacy and Medication Review | `ger_beers_criteria` | Beers Criteria Review (AGS - medications to avoid in older adults) | `select` |  |  |  |
| Comprehensive Geriatric Assessment | Polypharmacy and Medication Review | `ger_stopp_start` | STOPP/START Criteria Review | `select` |  |  |  |
| Comprehensive Geriatric Assessment | Polypharmacy and Medication Review | `ger_deprescribing` | Medications Deprescribed or Simplified This Visit | `textarea` |  |  |  |
| Comprehensive Geriatric Assessment | Polypharmacy and Medication Review | `ger_social_support` | Social Support and Resource Needs (meals on wheels, transportation, respite, financial) | `textarea` |  |  |  |
| Comprehensive Geriatric Assessment | Polypharmacy and Medication Review | `ger_notes` | Additional Notes | `textarea` |  |  |  |

### Medical Nutrition Therapy — `nutrition_mnt_consultation_cf`

Screen: 1 page(s) · 4 section(s) · 24 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Medical Nutrition Therapy (MNT) Consultation | Referral and Diagnosis | `mnt_referral_dx` | Primary Diagnosis Requiring MNT | `select` |  |  |  |
| Medical Nutrition Therapy (MNT) Consultation | Referral and Diagnosis | `mnt_visit_type` | Visit Type | `select` |  |  |  |
| Medical Nutrition Therapy (MNT) Consultation | Referral and Diagnosis | `mnt_height` | Height | `text` |  |  |  |
| Medical Nutrition Therapy (MNT) Consultation | Referral and Diagnosis | `mnt_weight` | Weight | `text` |  |  |  |
| Medical Nutrition Therapy (MNT) Consultation | Referral and Diagnosis | `mnt_bmi` | BMI | `text` |  |  |  |
| Medical Nutrition Therapy (MNT) Consultation | Referral and Diagnosis | `mnt_weight_change` | Weight Change Since Last Visit | `select` |  |  |  |
| Medical Nutrition Therapy (MNT) Consultation | Dietary Assessment | `mnt_typical_meals` | 24-Hour Dietary Recall or Typical Daily Intake (breakfast, lunch, dinner, snacks) | `textarea` |  |  |  |
| Medical Nutrition Therapy (MNT) Consultation | Dietary Assessment | `mnt_calories_est` | Estimated Daily Caloric Intake | `select` |  |  |  |
| Medical Nutrition Therapy (MNT) Consultation | Dietary Assessment | `mnt_carb_intake` | Carbohydrate Intake Pattern | `select` |  |  |  |
| Medical Nutrition Therapy (MNT) Consultation | Dietary Assessment | `mnt_protein_intake` | Protein Intake Assessment | `select` |  |  |  |
| Medical Nutrition Therapy (MNT) Consultation | Dietary Assessment | `mnt_dietary_pattern` | Predominant Dietary Pattern | `select` |  |  |  |
| Medical Nutrition Therapy (MNT) Consultation | Dietary Assessment | `mnt_meal_timing` | Meal Timing and Frequency | `select` |  |  |  |
| Medical Nutrition Therapy (MNT) Consultation | Dietary Assessment | `mnt_fluid_intake` | Fluid Intake | `select` |  |  |  |
| Medical Nutrition Therapy (MNT) Consultation | Disease-Specific Nutrition Guidance | `mnt_diabetes_carb_counting` | Diabetes: Carbohydrate Counting Skill Level | `select` |  |  |  |
| Medical Nutrition Therapy (MNT) Consultation | Disease-Specific Nutrition Guidance | `mnt_renal_restrictions` | CKD Dietary Restrictions | `select` |  |  |  |
| Medical Nutrition Therapy (MNT) Consultation | Disease-Specific Nutrition Guidance | `mnt_cardiac_fat` | Cardiac: Dietary Fat Quality | `select` |  |  |  |
| Medical Nutrition Therapy (MNT) Consultation | Disease-Specific Nutrition Guidance | `mnt_sodium_intake` | Sodium Intake Assessment | `select` |  |  |  |
| Medical Nutrition Therapy (MNT) Consultation | Disease-Specific Nutrition Guidance | `mnt_weight_goal` | Weight Management Goal | `select` |  |  |  |
| Medical Nutrition Therapy (MNT) Consultation | Barriers and Nutrition Care Plan | `mnt_barriers` | Primary Barrier to Dietary Adherence | `select` |  |  |  |
| Medical Nutrition Therapy (MNT) Consultation | Barriers and Nutrition Care Plan | `mnt_goal_1` | SMART Goal 1 (Specific, Measurable, Achievable, Relevant, Time-bound) | `text` |  |  |  |
| Medical Nutrition Therapy (MNT) Consultation | Barriers and Nutrition Care Plan | `mnt_goal_2` | SMART Goal 2 | `text` |  |  |  |
| Medical Nutrition Therapy (MNT) Consultation | Barriers and Nutrition Care Plan | `mnt_meal_plan` | Meal Plan or Tools Provided | `select` |  |  |  |
| Medical Nutrition Therapy (MNT) Consultation | Barriers and Nutrition Care Plan | `mnt_followup_interval` | Follow-Up Interval | `select` |  |  |  |
| Medical Nutrition Therapy (MNT) Consultation | Barriers and Nutrition Care Plan | `mnt_notes` | MNT Dietitian Notes and Recommendations | `textarea` |  |  |  |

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
