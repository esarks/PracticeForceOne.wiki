# CF Tracking — Field-Level Detail (part 41 of 41)

Companion to [PracticeForceOneCFTracking](PracticeForceOneCFTracking). Domains in this part: **Physical Medicine**, **Physical Medicine and Rehab**, **Physical Medicine and Rehabilitation**, **Podiatry**, **Population Health**, **Preventive Care**, **Security**, **Utilization Management**, **Wound Care / Surgery**, **Wound Management**.

Every field of every published CF definition in these domains, exactly as the runtime renders it (read live from `/api/form-configurations`). `bind` is the write target when the definition overrides the field id.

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
