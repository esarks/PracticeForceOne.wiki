# CF Tracking — Field-Level Detail (part 38 of 40)

Companion to [PracticeForceOneCFTracking](PracticeForceOneCFTracking). Domains in this part: **Telehealth**, **Workflow**, **Allergy**, **Allergy/Immunology**, **Care Management**, **ENT / Otolaryngology**, **GI Oncology**, **Gynecology Oncology**, **Hematology Oncology**, **Neurosurgery**, **Orders**, **Orthopedic Oncology**, **Pediatric Neurology**, **Platform**, **Therapy**, **Administration**, **Anesthesia**, **Cardiology / Internal Medicine**, **GYN Oncology**.

Every field of every published CF definition in these domains, exactly as the runtime renders it (read live from `/api/form-configurations`). `bind` is the write target when the definition overrides the field id.

## Telehealth

### Mental Health Telehealth — `telehealth_mental_health_cf`

Screen: 1 page(s) · 4 section(s) · 20 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Mental Health Follow-Up (Telehealth) | Visit Setup and Safety Screen | `mh_consent` | Telehealth Consent | `select` |  |  |  |
| Mental Health Follow-Up (Telehealth) | Visit Setup and Safety Screen | `mh_patient_location` | Patient Current Location / State (licensing) | `text` |  |  |  |
| Mental Health Follow-Up (Telehealth) | Visit Setup and Safety Screen | `mh_private_setting` | Privacy of Patient Setting | `select` |  |  |  |
| Mental Health Follow-Up (Telehealth) | Visit Setup and Safety Screen | `mh_safety_screen` | Safety Screen (Suicidality) | `select` |  |  |  |
| Mental Health Follow-Up (Telehealth) | Visit Setup and Safety Screen | `mh_primary_diagnosis` | Primary Psychiatric Diagnosis | `select` |  |  |  |
| Mental Health Follow-Up (Telehealth) | Symptom Review and Rating Scales | `mh_phq9_score` | PHQ-9 Score (Depression) | `select` |  |  |  |
| Mental Health Follow-Up (Telehealth) | Symptom Review and Rating Scales | `mh_gad7_score` | GAD-7 Score (Anxiety) | `select` |  |  |  |
| Mental Health Follow-Up (Telehealth) | Symptom Review and Rating Scales | `mh_mood_overall` | Patient-Reported Mood (Overall) | `select` |  |  |  |
| Mental Health Follow-Up (Telehealth) | Symptom Review and Rating Scales | `mh_sleep` | Sleep Quality | `select` |  |  |  |
| Mental Health Follow-Up (Telehealth) | Symptom Review and Rating Scales | `mh_energy_concentration` | Energy and Concentration | `select` |  |  |  |
| Mental Health Follow-Up (Telehealth) | Symptom Review and Rating Scales | `mh_functioning` | Functional Status (Work / School / Social) | `select` |  |  |  |
| Mental Health Follow-Up (Telehealth) | Medication Review | `mh_current_medications` | Current Psychiatric Medications (name, dose, frequency) | `textarea` |  |  |  |
| Mental Health Follow-Up (Telehealth) | Medication Review | `mh_medication_response` | Response to Current Regimen | `select` |  |  |  |
| Mental Health Follow-Up (Telehealth) | Medication Review | `mh_side_effects` | Medication Side Effects | `select` |  |  |  |
| Mental Health Follow-Up (Telehealth) | Medication Review | `mh_adherence` | Medication Adherence | `select` |  |  |  |
| Mental Health Follow-Up (Telehealth) | Assessment and Treatment Plan | `mh_medication_plan` | Medication Plan | `select` |  |  |  |
| Mental Health Follow-Up (Telehealth) | Assessment and Treatment Plan | `mh_therapy_status` | Psychotherapy Status | `select` |  |  |  |
| Mental Health Follow-Up (Telehealth) | Assessment and Treatment Plan | `mh_crisis_plan` | Crisis Resources Reviewed | `select` |  |  |  |
| Mental Health Follow-Up (Telehealth) | Assessment and Treatment Plan | `mh_follow_up` | Next Appointment | `select` |  |  |  |
| Mental Health Follow-Up (Telehealth) | Assessment and Treatment Plan | `mh_notes` | Clinical Notes and Plan Details | `textarea` |  |  |  |

### New Patient Telehealth — `telehealth_new_patient_cf`

Screen: 1 page(s) · 6 section(s) · 34 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| New Patient Virtual Visit | Telehealth Consent and Technical Setup | `tele_consent_obtained` | Informed Consent for Telehealth | `select` |  |  |  |
| New Patient Virtual Visit | Telehealth Consent and Technical Setup | `tele_platform` | Platform Used | `select` |  |  |  |
| New Patient Virtual Visit | Telehealth Consent and Technical Setup | `tele_tech_quality` | Technical Quality | `select` |  |  |  |
| New Patient Virtual Visit | Telehealth Consent and Technical Setup | `tele_patient_location` | Patient Location / State During Visit (required for licensing) | `text` |  |  |  |
| New Patient Virtual Visit | Telehealth Consent and Technical Setup | `tele_provider_location` | Provider Location / State During Visit | `text` |  |  |  |
| New Patient Virtual Visit | Telehealth Consent and Technical Setup | `tele_interpreter` | Interpreter Services | `select` |  |  |  |
| New Patient Virtual Visit | History of Present Illness and Reason for Visit | `tele_reason` | Reason for New Patient Visit | `text` |  |  |  |
| New Patient Virtual Visit | History of Present Illness and Reason for Visit | `tele_referral_source` | Referral Source | `select` |  |  |  |
| New Patient Virtual Visit | History of Present Illness and Reason for Visit | `tele_primary_concern` | Primary Concern (HPI) | `textarea` |  |  |  |
| New Patient Virtual Visit | History of Present Illness and Reason for Visit | `tele_hpi_onset` | Onset, Duration, Character, Modifying Factors | `text` |  |  |  |
| New Patient Virtual Visit | Past Medical and Surgical History | `tele_pmh_list` | Past Medical History (diagnoses, chronic conditions) | `textarea` |  |  |  |
| New Patient Virtual Visit | Past Medical and Surgical History | `tele_psh_list` | Past Surgical History | `textarea` |  |  |  |
| New Patient Virtual Visit | Past Medical and Surgical History | `tele_allergies` | Drug Allergies and Reactions | `textarea` |  |  |  |
| New Patient Virtual Visit | Past Medical and Surgical History | `tele_medications` | Current Medications (name, dose, frequency) | `textarea` |  |  |  |
| New Patient Virtual Visit | Past Medical and Surgical History | `tele_family_hx` | Family History (first-degree relatives, hereditary conditions) | `textarea` |  |  |  |
| New Patient Virtual Visit | Past Medical and Surgical History | `tele_social_hx` | Social History Key Points | `select` |  |  |  |
| New Patient Virtual Visit | Review of Systems | `tele_ros_general` | Constitutional | `select` |  |  |  |
| New Patient Virtual Visit | Review of Systems | `tele_ros_cv` | Cardiovascular | `select` |  |  |  |
| New Patient Virtual Visit | Review of Systems | `tele_ros_resp` | Respiratory | `select` |  |  |  |
| New Patient Virtual Visit | Review of Systems | `tele_ros_gi` | Gastrointestinal | `select` |  |  |  |
| New Patient Virtual Visit | Review of Systems | `tele_ros_msk` | Musculoskeletal | `select` |  |  |  |
| New Patient Virtual Visit | Review of Systems | `tele_ros_neuro` | Neurological | `select` |  |  |  |
| New Patient Virtual Visit | Review of Systems | `tele_ros_psych` | Psychiatric | `select` |  |  |  |
| New Patient Virtual Visit | Telehealth-Adapted Physical Examination | `tele_gen_appearance` | General Appearance (Visual) | `select` |  |  |  |
| New Patient Virtual Visit | Telehealth-Adapted Physical Examination | `tele_self_reported_vitals` | Patient-Reported Vitals (home BP, weight, pulse oximetry if available) | `textarea` |  |  |  |
| New Patient Virtual Visit | Telehealth-Adapted Physical Examination | `tele_skin_visible` | Skin (camera-visible areas) | `select` |  |  |  |
| New Patient Virtual Visit | Telehealth-Adapted Physical Examination | `tele_exam_limitations` | Examination Limitations Documented (exam limited by telehealth; in-person follow-up recommended for: _____) | `textarea` |  |  |  |
| New Patient Virtual Visit | Assessment and Plan | `tele_diagnoses` | Assessment (diagnoses and ICD-10 codes) | `textarea` |  |  |  |
| New Patient Virtual Visit | Assessment and Plan | `tele_plan` | Plan (medications, labs, referrals, follow-up) | `textarea` |  |  |  |
| New Patient Virtual Visit | Assessment and Plan | `tele_new_rx` | New Prescriptions | `select` |  |  |  |
| New Patient Virtual Visit | Assessment and Plan | `tele_labs_ordered` | Labs Ordered | `select` |  |  |  |
| New Patient Virtual Visit | Assessment and Plan | `tele_imaging_ordered` | Imaging Ordered | `select` |  |  |  |
| New Patient Virtual Visit | Assessment and Plan | `tele_follow_up` | Follow-Up Plan | `select` |  |  |  |
| New Patient Virtual Visit | Assessment and Plan | `tele_care_coordination` | Care Coordination (PCP notification, specialist letters, care summary sent) | `textarea` |  |  |  |

### RPM Review — `remote_patient_monitoring_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Remote Patient Monitoring Review | RPM Program | `monitoring_type` | Primary Monitoring Type | `select` |  |  |  |
| Remote Patient Monitoring Review | RPM Program | `monitoring_days_this_period` | Days Monitored This Billing Period | `number` |  |  |  |
| Remote Patient Monitoring Review | RPM Program | `adherence_pct` | Transmission Adherence (%) | `number` |  |  |  |
| Remote Patient Monitoring Review | Data Review | `bp_avg_systolic` | Average SBP (if BP monitoring) | `number` |  |  |  |
| Remote Patient Monitoring Review | Data Review | `bp_avg_diastolic` | Average DBP | `number` |  |  |  |
| Remote Patient Monitoring Review | Data Review | `glucose_avg` | Average Glucose (mg/dL) | `number` |  |  |  |
| Remote Patient Monitoring Review | Data Review | `weight_trend` | Weight Trend (if monitored) | `select` |  |  |  |
| Remote Patient Monitoring Review | Data Review | `alerts_triggered` | Clinical Alerts Triggered This Period | `number` |  |  |  |
| Remote Patient Monitoring Review | Data Review | `alert_response_actions` | Alert Response Actions Taken | `textarea` |  |  |  |
| Remote Patient Monitoring Review | Plan | `medication_adjustment` | Medication adjustment based on RPM data | `checkbox` |  |  |  |
| Remote Patient Monitoring Review | Plan | `patient_counseled` | Patient counseled on RPM findings | `checkbox` |  |  |  |
| Remote Patient Monitoring Review | Plan | `continue_rpm` | Continue RPM program | `checkbox` |  |  |  |
| Remote Patient Monitoring Review | Plan | `notes` | Clinical Notes and Plan | `textarea` |  |  |  |

## Workflow

### Workflow Board — `workflow_board_cf`

Screen: 3 page(s) · 8 section(s) · 44 field(s) · UI LIVE · DB BUILT · tables `APPOINTMENTS`, `CHARGE_REVIEW_QUEUE`, `CLAIMS`, `CLINICAL_TASKS`, `DENIALS`, `ENCOUNTERS`, `PORTAL_PATIENT_ESTABLISHMENT_REQUESTS`, `PORTAL_USERS`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Board View | Board Parameters | `wbPracticeId` | Practice ID (optional, all authorized if blank) | `text` |  |  |  |
| Board View | Board Parameters | `wbBoardDate` | Board Date (YYYY-MM-DD, defaults to today) | `date` |  |  |  |
| Board View | Board Parameters | `wbHorizonDays` | Horizon Days (default 730) | `number` |  |  |  |
| Board View | Board Summary | `wbEntityScope` | Entity Scope | `text` |  |  |  |
| Board View | Board Summary | `wbGeneratedAt` | Generated At | `text` |  |  |  |
| Work Item Detail | Work Item | `wbItemId` | Work Item ID | `text` |  |  |  |
| Work Item Detail | Work Item | `wbEntityType` | Entity Type | `text` |  |  |  |
| Work Item Detail | Work Item | `wbEntityId` | Entity ID | `text` |  |  |  |
| Work Item Detail | Work Item | `wbLane` | Lane | `text` |  |  |  |
| Work Item Detail | Work Item | `wbStatus` | Status | `text` |  |  |  |
| Work Item Detail | Work Item | `wbPatientId` | Patient ID | `text` |  |  |  |
| Work Item Detail | Claim / A/R Info | `wbBalance` | Balance | `text` |  |  |  |
| Work Item Detail | Claim / A/R Info | `wbDaysInAr` | Days in A/R | `number` |  |  |  |
| Work Item Detail | Claim / A/R Info | `wbClaimNumber` | Claim Number | `text` |  |  |  |
| Work Item Detail | Claim / A/R Info | `wbRiskScore` | Denial Risk Score | `number` |  |  |  |
| Work Item Detail | Claim / A/R Info | `wbRiskTier` | Denial Risk Tier | `text` |  |  |  |
| Work Item Detail | Visit / Clinical Info | `wbAppointmentId` | Appointment ID | `text` |  |  |  |
| Work Item Detail | Visit / Clinical Info | `wbEncounterId` | Encounter ID | `text` |  |  |  |
| Work Item Detail | Visit / Clinical Info | `wbTitle` | Task Title | `text` |  |  |  |
| Work Item Detail | Visit / Clinical Info | `wbTaskType` | Task Type | `text` |  |  |  |
| Work Item Detail | Visit / Clinical Info | `wbSeverity` | Task Severity | `text` |  |  |  |
| Work Item Detail | Visit / Clinical Info | `wbEmail` | Portal User Email | `text` |  |  |  |
| Work Item Detail | Visit / Clinical Info | `wbPatientName` | Patient Name | `text` |  |  |  |
| Lane Counts | Front Desk Lanes | `wbLcReviewRegistration` | review_registration | `number` |  |  |  |
| Lane Counts | Front Desk Lanes | `wbLcPatientNeedsSchedule` | patient_needs_schedule | `number` |  |  |  |
| Lane Counts | Front Desk Lanes | `wbLcPatientScheduled` | patient_scheduled | `number` |  |  |  |
| Lane Counts | Front Desk Lanes | `wbLcPatientArrived` | patient_arrived | `number` |  |  |  |
| Lane Counts | Front Desk Lanes | `wbLcInsuranceException` | insurance_exception | `number` |  |  |  |
| Lane Counts | Clinical Lanes | `wbLcReadyForIntake` | ready_for_intake | `number` |  |  |  |
| Lane Counts | Clinical Lanes | `wbLcReadyToEncounter` | ready_to_encounter | `number` |  |  |  |
| Lane Counts | Clinical Lanes | `wbLcReadyForProvider` | ready_for_provider | `number` |  |  |  |
| Lane Counts | Clinical Lanes | `wbLcVisitInProgress` | visit_in_progress | `number` |  |  |  |
| Lane Counts | Clinical Lanes | `wbLcClinicalFollowUp` | clinical_follow_up | `number` |  |  |  |
| Lane Counts | Clinical Lanes | `wbLcDocIncomplete` | documentation_incomplete | `number` |  |  |  |
| Lane Counts | Clinical Lanes | `wbLcReadyToSign` | ready_to_sign | `number` |  |  |  |
| Lane Counts | Billing Lanes | `wbLcReadyForCoding` | ready_for_coding | `number` |  |  |  |
| Lane Counts | Billing Lanes | `wbLcReadyToClaim` | ready_to_claim | `number` |  |  |  |
| Lane Counts | Billing Lanes | `wbLcClaimNeedsScrub` | claim_needs_scrub | `number` |  |  |  |
| Lane Counts | Billing Lanes | `wbLcReadyToSubmit` | ready_to_submit | `number` |  |  |  |
| Lane Counts | Billing Lanes | `wbLcPayerResponse` | payer_response | `number` |  |  |  |
| Lane Counts | Billing Lanes | `wbLcDenialAppeal` | denial_appeal | `number` |  |  |  |
| Lane Counts | Billing Lanes | `wbLcArFollowUp` | ar_follow_up | `number` |  |  |  |
| Lane Counts | Billing Lanes | `wbLcPatientBalance` | patient_balance | `number` |  |  |  |
| Lane Counts | Billing Lanes | `wbLcBlockedReview` | blocked_review | `number` |  |  |  |

### Workflow Definitions — `workflows_cf`

Screen: 3 page(s) · 3 section(s) · 16 field(s) · UI LIVE · DB BUILT

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Workflow Definitions | Workflow | `wfsId` | Workflow ID | `text` |  |  |  |
| Workflow Definitions | Workflow | `wfsName` | Name | `text` |  |  |  |
| Workflow Definitions | Workflow | `wfsDescription` | Description | `text` |  |  |  |
| Workflow Definitions | Workflow | `wfsStepCount` | Step Count | `number` |  |  |  |
| Workflow Definitions | Workflow | `wfsInstanceSource` | Instance Source API | `text` |  |  |  |
| Step Detail | Workflow Step | `wfsStepId` | Step ID | `text` |  |  |  |
| Step Detail | Workflow Step | `wfsStepLabel` | Label | `text` |  |  |  |
| Step Detail | Workflow Step | `wfsStepScreen` | Screen (formType) | `text` |  |  |  |
| Step Detail | Workflow Step | `wfsStepUrl` | URL Template | `text` |  |  |  |
| Step Detail | Workflow Step | `wfsStepEntity` | Entity | `text` |  |  |  |
| Step Detail | Workflow Step | `wfsStepPrev` | Previous Step | `text` |  |  |  |
| Step Detail | Workflow Step | `wfsStepNext` | Next Step | `text` |  |  |  |
| Step Detail | Workflow Step | `wfsStepCompleteStatuses` | Complete When Status In | `text` |  |  |  |
| Step Detail | Workflow Step | `wfsStepLanes` | Board Lanes (JSON) | `textarea` |  |  |  |
| Edit Workflow Definition | Edit via API | `wfsEditWorkflowId` | Workflow ID to Update | `text` | Y |  |  |
| Edit Workflow Definition | Edit via API | `wfsEditStepsJson` | Steps Array (JSON) for PUT /api/workflows/{id} | `textarea` | Y |  |  |

### Workflow Events — `workflow_events_cf`

Screen: 3 page(s) · 3 section(s) · 30 field(s) · UI LIVE · DB BUILT · tables `PRACTICES`, `SOURCE_RECORD_EVENTS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Event Log | Filter | `wePracticeId` | Practice ID (required) | `text` | Y |  |  |
| Event Log | Filter | `weEventType` | Event Type Filter | `text` |  |  |  |
| Event Log | Filter | `weSourceType` | Source Type Filter | `text` |  |  |  |
| Event Log | Filter | `weLimit` | Limit (1-500, default 100) | `number` |  |  |  |
| Event Detail | Event | `weId` | Event ID | `text` |  |  |  |
| Event Detail | Event | `weEventTypeDisplay` | Event Type | `text` |  |  |  |
| Event Detail | Event | `weSourceTypeDisplay` | Source Type | `text` |  |  |  |
| Event Detail | Event | `weSourceId` | Source ID | `text` |  |  |  |
| Event Detail | Event | `wePatientId` | Patient ID | `text` |  |  |  |
| Event Detail | Event | `weEncounterId` | Encounter ID | `text` |  |  |  |
| Event Detail | Event | `wePriorState` | Prior State | `text` |  |  |  |
| Event Detail | Event | `weNewState` | New State | `text` |  |  |  |
| Event Detail | Event | `weActorUserId` | Actor User ID | `text` |  |  |  |
| Event Detail | Event | `weSummary` | Summary | `text` |  |  |  |
| Event Detail | Event | `weCreatedAt` | Created At | `text` |  |  |  |
| Create Event | New Event | `wePostPracticeId` | Practice ID (required) | `text` | Y |  |  |
| Create Event | New Event | `wePostEventType` | Event Type (required) | `text` | Y |  |  |
| Create Event | New Event | `wePostSourceType` | Source Type (required) | `text` | Y |  |  |
| Create Event | New Event | `wePostSourceId` | Source ID (UUID) | `text` |  |  |  |
| Create Event | New Event | `wePostPatientId` | Patient ID (UUID) | `text` |  |  |  |
| Create Event | New Event | `wePostEncounterId` | Encounter ID (UUID) | `text` |  |  |  |
| Create Event | New Event | `wePostPriorState` | Prior State | `text` |  |  |  |
| Create Event | New Event | `wePostNewState` | New State | `text` |  |  |  |
| Create Event | New Event | `wePostSummary` | Summary | `text` |  |  |  |
| Create Event | New Event | `wePostNotify` | Create Notification | `checkbox` |  |  |  |
| Create Event | New Event | `wePostNotifyRole` | Notify Role | `text` |  |  |  |
| Create Event | New Event | `wePostSeverity` | Notification Severity | `select` |  |  |  |
| Create Event | New Event | `wePostTitle` | Notification Title | `text` |  |  |  |
| Create Event | New Event | `wePostMessage` | Notification Message | `text` |  |  |  |
| Create Event | New Event | `wePostActionUrl` | Action URL | `text` |  |  |  |

### Workflows — `WORKFLOWS`

Screen: 1 page(s) · 2 section(s) · 11 field(s) · UI LIVE · DB BUILT

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Workflow Definition | Workflow | `wfId` | Workflow ID (e.g. primary-visit) | `text` |  |  |  |
| Workflow Definition | Workflow | `wfName` | Name | `text` |  |  |  |
| Workflow Definition | Workflow | `wfDescription` | Description | `text` |  |  |  |
| Workflow Definition | Workflow | `wfStepCount` | Step Count (in list view) | `text` |  |  |  |
| Workflow Definition | Steps (detail view) | `wfStepId` | Step ID | `text` |  |  |  |
| Workflow Definition | Steps (detail view) | `wfStepLabel` | Step Label | `text` |  |  |  |
| Workflow Definition | Steps (detail view) | `wfStepScreen` | Screen (formType) | `text` |  |  |  |
| Workflow Definition | Steps (detail view) | `wfStepUrl` | URL Template | `text` |  |  |  |
| Workflow Definition | Steps (detail view) | `wfStepEntity` | Entity | `text` |  |  |  |
| Workflow Definition | Steps (detail view) | `wfStepPrev` | Previous Step ID | `text` |  |  |  |
| Workflow Definition | Steps (detail view) | `wfStepNext` | Next Step ID | `text` |  |  |  |

## Allergy

### Allergic Rhinitis Asthma — `allergy_allergic_asthma_rhinitis_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Allergic Rhinitis and Asthma — Allergen Testing, Pharmacotherapy, and Immunotherapy | Allergic Rhinitis Classification, Diagnosis, and Triggers | `ar_f1` | Allergic Rhinitis Evaluation: EPIDEMIOLOGY (400 MILLION WORLDWIDE; 20-30 pct US ADULTS; ATOPIC MARCH CONNECTION; CLASSIFICATION ARIA GUIDELINES (INTERMITTENT: UNDER 4 DAYS/WEEK Or UNDER 4 WEEKS; PERSISTENT: OVER 4 DAYS/WEEK And OVER 4 WEEKS; MILD: NORMAL SLEEP ACTIVITIES WORK; MODERATE-SEVERE: ABNORMAL SLEEP ACTIVITIES; SEASONAL PERENNIAL DISTINCTION LESS USEFUL; ALLERGEN TRIGGERS (SEASONAL: TREE POLLEN SPRING; GRASS POLLEN SPRING SUMMER; RAGWEED FALL; ALTERNARIA CLADOSPORIUM MOLD; PERENNIAL: HOUSE DUST MITE MOST COMMON WORLDWIDE; CAT DOG PET DANDER; COCKROACH; ASPERGILLUS INDOOR MOLD; OCCUPATIONAL ALLERGENS; SYMPTOMS (NASAL: CONGESTION RHINORRHEA PRURITUS SNEEZING; OCULAR: PRURITUS TEARING INJECTION ALLERGIC CONJUNCTIVITIS; SYMPTOMS WORSE ON EXPOSURE; BETTER INDOORS WHEN POLLEN IF OUTDOOR ALLERGIC; COMORBIDITIES (ASTHMA: UNITED AIRWAY DISEASE 40 pct RHINITIS HAVE ASTHMA; CHRONIC SINUSITIS: INFLAMMATORY MUCOSAL; NASAL POLYPS ASPIRIN EXACERBATED RESPIRATORY DISEASE AERD SAMTER TRIAD; EOSINOPHILIC ESOPHAGITIS; SLEEP DISORDERED BREATHING CONGESTION; DIAGNOSIS (SKIN PRICK TESTING GOLD STANDARD: ALLERGEN-SPECIFIC IgE EVALUATION; INTRADERMAL TESTING MORE SENSITIVE; SPECIFIC IgE SERUM CORRELATION; NASAL SMEAR EOSINOPHILS: SUPPORTS ALLERGIC; PHYSICAL: PALE BOGGY TURBINATES; ALLERGIC SHINERS; DENNIE-MORGAN LINES; NASAL CREASE TRANSVERSE ALLERGIC SALUTE) | `text` |  |  |  |
| Allergic Rhinitis and Asthma — Allergen Testing, Pharmacotherapy, and Immunotherapy | Allergic Rhinitis Classification, Diagnosis, and Triggers | `ar_f2` | Pharmacotherapy and Allergen Immunotherapy | `select` |  |  |  |

### Drug Allergy Evaluation — `allergy_drug_allergy_delabeling_cf`

Screen: 1 page(s) · 2 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Drug Allergy Evaluation and Delabeling | Drug Allergy History | `dae_reported_drug` | Reported Drug Allergy (drug name, dose, route) | `text` |  |  |  |
| Drug Allergy Evaluation and Delabeling | Drug Allergy History | `dae_reaction_type` | Reported Reaction Type | `select` |  |  |  |
| Drug Allergy Evaluation and Delabeling | Drug Allergy History | `dae_reaction_timing` | Timing of Reaction After Drug Exposure | `select` |  |  |  |
| Drug Allergy Evaluation and Delabeling | Drug Allergy History | `dae_original_indication` | Original Indication for the Drug | `text` |  |  |  |
| Drug Allergy Evaluation and Delabeling | Drug Allergy History | `dae_years_ago` | Approximate Years Since Reaction | `text` |  |  |  |
| Drug Allergy Evaluation and Delabeling | Drug Allergy History | `dae_tolerability_now` | Recent Exposure to Same or Related Drugs | `select` |  |  |  |
| Drug Allergy Evaluation and Delabeling | Risk Stratification and Testing Plan | `dae_drug_class` | Drug Class Being Evaluated | `select` |  |  |  |
| Drug Allergy Evaluation and Delabeling | Risk Stratification and Testing Plan | `dae_risk_level` | Risk Stratification for Testing | `select` |  |  |  |
| Drug Allergy Evaluation and Delabeling | Risk Stratification and Testing Plan | `dae_skin_test` | Skin Testing (intradermal + prick test) | `select` |  |  |  |
| Drug Allergy Evaluation and Delabeling | Risk Stratification and Testing Plan | `dae_graded_challenge` | Graded Oral Challenge Performed | `select` |  |  |  |
| Drug Allergy Evaluation and Delabeling | Risk Stratification and Testing Plan | `dae_desensitization` | Desensitization (if drug required despite allergy) | `select` |  |  |  |
| Drug Allergy Evaluation and Delabeling | Risk Stratification and Testing Plan | `dae_record_update` | Allergy Record Update | `select` |  |  |  |
| Drug Allergy Evaluation and Delabeling | Risk Stratification and Testing Plan | `dae_notes` | Drug Allergy Evaluation Notes and Recommendations to Prescribers | `textarea` |  |  |  |

### SCIT Injection Visit — `allergy_scit_injection_cf`

Screen: 1 page(s) · 3 section(s) · 18 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Allergen Immunotherapy (SCIT) Injection Visit | Pre-Injection Patient Status | `scit_pre_peak_flow` | Pre-Injection Peak Flow (if asthmatic, L/min) | `text` |  |  |  |
| Allergen Immunotherapy (SCIT) Injection Visit | Pre-Injection Patient Status | `scit_asthma_control` | Asthma Control Status (Asthmatic Patients) | `select` |  |  |  |
| Allergen Immunotherapy (SCIT) Injection Visit | Pre-Injection Patient Status | `scit_systemic_illness` | Current Illness or Fever | `select` |  |  |  |
| Allergen Immunotherapy (SCIT) Injection Visit | Pre-Injection Patient Status | `scit_medications_today` | New Medications Affecting Immunotherapy Risk | `select` |  |  |  |
| Allergen Immunotherapy (SCIT) Injection Visit | Pre-Injection Patient Status | `scit_last_reaction` | Reaction at Last Visit | `select` |  |  |  |
| Allergen Immunotherapy (SCIT) Injection Visit | Injection Administration | `scit_vial_set` | Vial Set Number(s) Injected (e.g., Set 1, Set 2, or vial IDs) | `text` |  |  |  |
| Allergen Immunotherapy (SCIT) Injection Visit | Injection Administration | `scit_vial_concentration` | Current Vial Concentration (Treatment Phase) | `select` |  |  |  |
| Allergen Immunotherapy (SCIT) Injection Visit | Injection Administration | `scit_dose_ml` | Volume Injected (mL) per Vial Set | `text` |  |  |  |
| Allergen Immunotherapy (SCIT) Injection Visit | Injection Administration | `scit_injection_site` | Injection Site | `select` |  |  |  |
| Allergen Immunotherapy (SCIT) Injection Visit | Injection Administration | `scit_dose_adjustment` | Dose Adjustment This Visit | `select` |  |  |  |
| Allergen Immunotherapy (SCIT) Injection Visit | Injection Administration | `scit_missed_visits` | Missed Injection Interval | `select` |  |  |  |
| Allergen Immunotherapy (SCIT) Injection Visit | Post-Injection Observation | `scit_wait_time` | Observation Period Completed | `select` |  |  |  |
| Allergen Immunotherapy (SCIT) Injection Visit | Post-Injection Observation | `scit_local_reaction` | Local Reaction Observed | `select` |  |  |  |
| Allergen Immunotherapy (SCIT) Injection Visit | Post-Injection Observation | `scit_systemic_reaction` | Systemic Reaction (SR) During Observation | `select` |  |  |  |
| Allergen Immunotherapy (SCIT) Injection Visit | Post-Injection Observation | `scit_epinephrine_used` | Epinephrine Administration | `select` |  |  |  |
| Allergen Immunotherapy (SCIT) Injection Visit | Post-Injection Observation | `scit_patient_tolerated` | Overall Visit Outcome | `select` |  |  |  |
| Allergen Immunotherapy (SCIT) Injection Visit | Post-Injection Observation | `scit_next_visit` | Next Injection Visit Date | `date` |  |  |  |
| Allergen Immunotherapy (SCIT) Injection Visit | Post-Injection Observation | `scit_notes` | Injection Visit Notes (reaction details, dose schedule modifications, patient instructions) | `textarea` |  |  |  |

## Allergy/Immunology

### Hereditary Angioedema (HAE) — `allergy_immunology_hereditary_angioedema_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| HAE — C1-INH Deficiency, Acute Treatment, and Prophylaxis | HAE Diagnosis and Types | `hae_types` | HAE Types and Pathophysiology (HEREDITARY ANGIOEDEMA (HAE): bradykinin-mediated swelling (NOT histamine-mediated); DOES NOT respond to epinephrine, antihistamines, or steroids; potentially life-threatening laryngeal edema; TYPE I (80-85%): low C1-INH antigen + function; C1q normal; MUTATION: SERPING1 gene (>500 mutations); autosomal dominant; TYPE II (15-20%): normal or elevated C1-INH antigen BUT dysfunctional; low C4; DIAGNOSIS: low C4 (most sensitive; decreased during attack AND between attacks); TYPE III/nC1INH-HAE (formerly Estrogen-associated): normal C1-INH antigen and function; FXII mutation (factor XII gain-of-function; estrogen activates); estrogen-exacerbated; kasumi-related; WORKUP: C4 (screening; low in 98%); C1q (low = acquired; normal = HAE); C1-INH antigen + function; gene testing; ACQUIRED ANGIOEDEMA: AE-C1INH: lymphoproliferative disease consumes C1-INH; low C1q (unlike HAE); test for lymphoma; BRADYKININ ANGIOEDEMA FROM ACEi: most common cause of drug-induced; bradykinin accumulation; manage with C1-INH or icatibant; HEREDITARY SPECTRUM: same gene can produce different severity; TRIGGERS: infection, stress, trauma, procedures, estrogen (OCP, pregnancy) | `text` |  |  |  |
| HAE — C1-INH Deficiency, Acute Treatment, and Prophylaxis | HAE Diagnosis and Types | `acute_treatment` | Acute HAE Attack Treatment | `select` |  |  |  |
| HAE — C1-INH Deficiency, Acute Treatment, and Prophylaxis | Long-Term Prophylaxis and Trigger Management | `ltp` | Long-Term Prophylaxis Options (INDICATIONS FOR LTP: frequent attacks (>1/month); attacks causing significant disability or risk; difficulty with acute treatment access; LTP OPTIONS: LANADELUMAB (Takhzyro): plasma kallikrein inhibitor; anti-kallikrein monoclonal antibody; 300 mg SC Q2W (can extend to Q4W after 6 months if controlled); HERITAGE trial: 87% reduction in attacks vs. placebo; first-line biologic prophylaxis; BEROTRALSTAT (Orladeyo): oral plasma kallikrein inhibitor; 150 mg PO QD; ZENITH-1 trial: 44% attack reduction; convenience of oral; ICATIBANT HOME THERAPY: self-injection for acute attacks; ALL patients should have home treatment prescribed; C1-INH CONCENTRATE: IV or SC (HAEGARDA: SC C1-INH 60 units/kg 2x/week); more frequent administration; TRANEXAMIC ACID: antifibrinolytic; older agent; less effective; still used in some settings; DANAZOL (attenuated androgen): increases C1-INH production; effective but significant side effects (virilization, hepatotoxicity, polycythemia); avoid in children, pregnancy; reserve for those not tolerating biologics; SHORT-TERM PROPHYLAXIS (STP): before surgery, dental, procedures; C1-INH IV 1000-1500 units OR icatibant 30 mg SC 1-2h before procedure; ANDROGEN PRIMING before procedures) | `text` |  |  |  |
| HAE — C1-INH Deficiency, Acute Treatment, and Prophylaxis | Long-Term Prophylaxis and Trigger Management | `triggers` | Trigger Management and Pediatric HAE | `select` |  |  |  |

### Primary Immunodeficiency — `allergy_primary_immunodeficiency_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Primary Immunodeficiency (PID) Management | Diagnosis and Classification | `pid_type` | PID Diagnosis | `select` |  |  |  |
| Primary Immunodeficiency (PID) Management | Diagnosis and Classification | `pid_warning_signs` | Jeffrey Modell Foundation Warning Signs Fulfilled | `select` |  |  |  |
| Primary Immunodeficiency (PID) Management | Diagnosis and Classification | `pid_genetics` | Genetic Testing / Gene Panel | `select` |  |  |  |
| Primary Immunodeficiency (PID) Management | Immunologic Laboratory Assessment | `pid_igg` | IgG Level (mg/dL) — low below 700 in adults; IVIG target trough above 700-800 or higher based on clinical response; IgG half-life 21 days (IVIG) vs constant (SCIG) | `text` |  |  |  |
| Primary Immunodeficiency (PID) Management | Immunologic Laboratory Assessment | `pid_iga_igm` | IgA (mg/dL) and IgM (mg/dL) — document all three immunoglobulins at baseline and annually | `text` |  |  |  |
| Primary Immunodeficiency (PID) Management | Immunologic Laboratory Assessment | `pid_lymphocyte_panel` | Lymphocyte Subset Panel (Flow Cytometry) | `select` |  |  |  |
| Primary Immunodeficiency (PID) Management | Immunologic Laboratory Assessment | `pid_vaccine_response` | Vaccine Response Testing | `select` |  |  |  |
| Primary Immunodeficiency (PID) Management | Immunologic Laboratory Assessment | `pid_nihr_exclusion` | Secondary Causes Excluded | `select` |  |  |  |
| Primary Immunodeficiency (PID) Management | Immunoglobulin Replacement and Prophylaxis | `pid_igg_replacement` | Immunoglobulin Replacement Therapy | `select` |  |  |  |
| Primary Immunodeficiency (PID) Management | Immunoglobulin Replacement and Prophylaxis | `pid_antibiotics_prophylaxis` | Prophylactic Antibiotic Therapy | `select` |  |  |  |
| Primary Immunodeficiency (PID) Management | Immunoglobulin Replacement and Prophylaxis | `pid_bronchiectasis_monitoring` | Bronchiectasis Monitoring (common complication of PID) | `select` |  |  |  |
| Primary Immunodeficiency (PID) Management | Immunoglobulin Replacement and Prophylaxis | `pid_live_vaccine` | Live Vaccine Contraindication | `select` |  |  |  |
| Primary Immunodeficiency (PID) Management | Immunoglobulin Replacement and Prophylaxis | `pid_notes` | PID Management Notes and Immunology Specialist Coordination | `textarea` |  |  |  |

### Severe Asthma Biologic — `allergy_immunology_asthma_biologic_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Severe Asthma — Biologic Candidate Assessment | Asthma Phenotype and Biomarkers | `eos_count` | Blood Eosinophil Count (cells/μL; ≥150 = eligible for anti-IL5 (mepolizumab/reslizumab/benralizumab); ≥300 = stronger benefit signal; ≥400 = highest responder; also check FeNO (fractional exhaled nitric oxide): ≥25 ppb = type 2 inflammation; serum IgE for anti-IgE eligibility; measure off systemic steroids for accuracy) | `number` |  |  |  |
| Severe Asthma — Biologic Candidate Assessment | Asthma Phenotype and Biomarkers | `feno` | FeNO (ppb; <25 = low; 25-50 = intermediate; >50 = high Th2 inflammation; GINA severe asthma biomarker; dupilumab benefit regardless of eosinophil level if FeNO ≥25; combined biomarker approach; point-of-care NIOX VERO) | `number` |  |  |  |
| Severe Asthma — Biologic Candidate Assessment | Biologic Agent Selection | `biologic_agent` | Recommended Biologic Agent | `select` |  |  |  |
| Severe Asthma — Biologic Candidate Assessment | Biologic Agent Selection | `monitoring` | Response Monitoring (assess at 4-6 months: exacerbation frequency, OCS dose reduction, ACQ-5 or ACT score, FEV1, FeNO; "super-responder" = eos 0 on anti-IL5; "non-responder" at 12 months = consider switching biologic; biomarker-guided switching algorithm; GINA step 5 guidance; patient adherence and inhaler technique re-evaluated before declaring failure) | `text` |  |  |  |

## Care Management

### CCM Complex Care — `care_management_ccm_comprehensive_cf`

Screen: 1 page(s) · 4 section(s) · 21 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Complex Chronic Care Management (CCM) | CCM Eligibility and Service Time | `ccm_eligible_conditions` | CCM-Qualifying Chronic Conditions | `select` |  |  |  |
| Complex Chronic Care Management (CCM) | CCM Eligibility and Service Time | `ccm_service_minutes` | CCM Service Time This Month | `select` |  |  |  |
| Complex Chronic Care Management (CCM) | CCM Eligibility and Service Time | `ccm_billing_month` | Billing Month and Year | `text` |  |  |  |
| Complex Chronic Care Management (CCM) | CCM Eligibility and Service Time | `ccm_care_manager` | Care Manager Name and Role | `text` |  |  |  |
| Complex Chronic Care Management (CCM) | CCM Eligibility and Service Time | `ccm_supervising_physician` | Supervising Physician | `text` |  |  |  |
| Complex Chronic Care Management (CCM) | Chronic Condition Status | `ccm_condition1_name` | Primary Condition 1 | `text` |  |  |  |
| Complex Chronic Care Management (CCM) | Chronic Condition Status | `ccm_condition1_status` | Condition 1 Control | `select` |  |  |  |
| Complex Chronic Care Management (CCM) | Chronic Condition Status | `ccm_condition2_name` | Primary Condition 2 | `text` |  |  |  |
| Complex Chronic Care Management (CCM) | Chronic Condition Status | `ccm_condition2_status` | Condition 2 Control | `select` |  |  |  |
| Complex Chronic Care Management (CCM) | Chronic Condition Status | `ccm_labs_reviewed` | Recent Labs Reviewed | `select` |  |  |  |
| Complex Chronic Care Management (CCM) | Care Plan Goals and Barriers | `ccm_active_goals` | Active Care Plan Goals (SMART: Specific, Measurable, Attainable, Relevant, Time-bound) | `textarea` |  |  |  |
| Complex Chronic Care Management (CCM) | Care Plan Goals and Barriers | `ccm_goal_progress` | Progress Toward Goals | `select` |  |  |  |
| Complex Chronic Care Management (CCM) | Care Plan Goals and Barriers | `ccm_barriers` | Identified Barriers to Care | `select` |  |  |  |
| Complex Chronic Care Management (CCM) | Care Plan Goals and Barriers | `ccm_interventions` | Interventions This Month (patient education, medication review, referrals, community resources) | `textarea` |  |  |  |
| Complex Chronic Care Management (CCM) | Care Coordination Activities | `ccm_patient_contact_method` | Primary Contact Method This Month | `select` |  |  |  |
| Complex Chronic Care Management (CCM) | Care Coordination Activities | `ccm_hospital_ed` | Hospital or ED Visits Since Last Contact | `select` |  |  |  |
| Complex Chronic Care Management (CCM) | Care Coordination Activities | `ccm_referrals_placed` | Referrals or Transitions | `select` |  |  |  |
| Complex Chronic Care Management (CCM) | Care Coordination Activities | `ccm_medication_reconciliation` | Medication Reconciliation | `select` |  |  |  |
| Complex Chronic Care Management (CCM) | Care Coordination Activities | `ccm_care_plan_updated` | Care Plan Updated | `select` |  |  |  |
| Complex Chronic Care Management (CCM) | Care Coordination Activities | `ccm_patient_engagement` | Patient Engagement Level | `select` |  |  |  |
| Complex Chronic Care Management (CCM) | Care Coordination Activities | `ccm_notes` | Care Manager Monthly Note | `textarea` |  |  |  |

### CCM Monthly Note — `chronic_care_management_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Chronic Care Management Monthly Note | CCM Service Details | `billing_period_month` | Billing Month/Year (e.g., July 2026) | `text` |  |  |  |
| Chronic Care Management Monthly Note | CCM Service Details | `total_minutes` | Total Clinical Staff Time This Month (minutes) | `number` |  |  |  |
| Chronic Care Management Monthly Note | CCM Service Details | `ccm_level` | CCM Level Billed | `select` |  |  |  |
| Chronic Care Management Monthly Note | CCM Service Details | `chronic_conditions` | Qualifying Chronic Conditions (2+ required) | `textarea` |  |  |  |
| Chronic Care Management Monthly Note | CCM Service Details | `patient_consent_on_file` | Written CCM consent on file | `checkbox` |  |  |  |
| Chronic Care Management Monthly Note | Care Plan Review | `care_plan_updated` | Comprehensive care plan reviewed / updated this month | `checkbox` |  |  |  |
| Chronic Care Management Monthly Note | Care Plan Review | `medication_reconciliation` | Medication reconciliation completed | `checkbox` |  |  |  |
| Chronic Care Management Monthly Note | Care Plan Review | `care_transitions` | Care transitions coordinated (ED visit / hospitalization follow-up) | `checkbox` |  |  |  |
| Chronic Care Management Monthly Note | Care Plan Review | `specialist_coordination` | Coordination with specialists documented | `checkbox` |  |  |  |
| Chronic Care Management Monthly Note | Care Plan Review | `patient_goals_reviewed` | Patient health goals reviewed | `checkbox` |  |  |  |
| Chronic Care Management Monthly Note | Contacts This Month | `patient_contacts_count` | Patient/Caregiver Contacts (calls/messages) | `number` |  |  |  |
| Chronic Care Management Monthly Note | Contacts This Month | `provider_contacts_count` | Provider/Specialist Contacts | `number` |  |  |  |
| Chronic Care Management Monthly Note | Contacts This Month | `issues_addressed` | Issues Addressed This Month | `textarea` |  |  |  |

### Case Management Note — `case_management_note_cf`

Screen: 1 page(s) · 2 section(s) · 11 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Case Management / Care Coordination Note | Patient & Program | `patientId` | Patient | `typeahead` | Y |  |  |
| Case Management / Care Coordination Note | Patient & Program | `noteDate` | Note Date | `date` | Y |  |  |
| Case Management / Care Coordination Note | Patient & Program | `caseManager` | Case Manager / Care Coordinator | `typeahead` | Y |  |  |
| Case Management / Care Coordination Note | Patient & Program | `programType` | Program / Activity Type | `select` | Y |  |  |
| Case Management / Care Coordination Note | Patient & Program | `contactType` | Contact Type | `select` | Y |  |  |
| Case Management / Care Coordination Note | Case Management Activity | `timeSpent` | Time Spent (minutes) | `number` |  |  |  |
| Case Management / Care Coordination Note | Case Management Activity | `barriersSdoh` | Barriers / SDOH Issues Addressed | `textarea` |  |  |  |
| Case Management / Care Coordination Note | Case Management Activity | `referralsCoordinated` | Referrals Coordinated / Follow-up Status | `textarea` | Y |  |  |
| Case Management / Care Coordination Note | Case Management Activity | `patientEngagement` | Patient Engagement Level | `select` | Y |  |  |
| Case Management / Care Coordination Note | Case Management Activity | `nextContact` | Next Planned Contact / Follow-up | `date` |  |  |  |
| Case Management / Care Coordination Note | Case Management Activity | `cmNotes` | Case Management Notes | `textarea` | Y |  |  |

## ENT / Otolaryngology

### Head/Neck Cancer — `ent_head_neck_cancer_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Head and Neck Cancer Evaluation | Primary Lesion | `site` | Primary Site | `select` |  |  |  |
| Head and Neck Cancer Evaluation | Primary Lesion | `hpv_status` | HPV / p16 Status | `select` |  |  |  |
| Head and Neck Cancer Evaluation | TNM Staging (AJCC 8th) | `t_stage` | T Stage | `select` |  |  |  |
| Head and Neck Cancer Evaluation | TNM Staging (AJCC 8th) | `n_stage` | N Stage | `select` |  |  |  |
| Head and Neck Cancer Evaluation | TNM Staging (AJCC 8th) | `m_stage` | M Stage | `select` |  |  |  |
| Head and Neck Cancer Evaluation | Multidisciplinary Treatment Plan | `primary_modality` | Primary Treatment Modality | `select` |  |  |  |
| Head and Neck Cancer Evaluation | Multidisciplinary Treatment Plan | `reconstruction` | Reconstructive surgery planned (free flap — fibula, radial forearm, ALT; microvascular) | `checkbox` |  |  |  |
| Head and Neck Cancer Evaluation | Multidisciplinary Treatment Plan | `dental_clearance` | Dental clearance before RT (extractions; fluoride trays — osteoradionecrosis prevention) | `checkbox` |  |  |  |
| Head and Neck Cancer Evaluation | Multidisciplinary Treatment Plan | `swallowing` | Speech and swallowing therapy referral (dysphagia — prophylactic exercises pre-RT) | `checkbox` |  |  |  |
| Head and Neck Cancer Evaluation | Multidisciplinary Treatment Plan | `tumor_board` | Multidisciplinary tumor board (H&N MDT) reviewed / planned | `checkbox` |  |  |  |

### Thyroid Nodule — `ent_thyroid_nodule_cf`

Screen: 1 page(s) · 2 section(s) · 11 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Thyroid Nodule Evaluation (ACR TIRADS) | Nodule Characteristics | `composition` | Composition | `select` |  |  |  |
| Thyroid Nodule Evaluation (ACR TIRADS) | Nodule Characteristics | `echogenicity` | Echogenicity | `select` |  |  |  |
| Thyroid Nodule Evaluation (ACR TIRADS) | Nodule Characteristics | `shape` | Shape | `select` |  |  |  |
| Thyroid Nodule Evaluation (ACR TIRADS) | Nodule Characteristics | `margin` | Margin | `select` |  |  |  |
| Thyroid Nodule Evaluation (ACR TIRADS) | Nodule Characteristics | `calcifications` | Echogenic Foci | `select` |  |  |  |
| Thyroid Nodule Evaluation (ACR TIRADS) | Nodule Characteristics | `tirads_score` | ACR TIRADS Score (0-12: TR1=0, TR2=2, TR3=3, TR4=4-6, TR5=≥7) | `number` |  |  |  |
| Thyroid Nodule Evaluation (ACR TIRADS) | Nodule Characteristics | `tirads_category` | TIRADS Category | `select` |  |  |  |
| Thyroid Nodule Evaluation (ACR TIRADS) | Nodule Characteristics | `size_largest` | Largest Diameter (cm) | `number` |  |  |  |
| Thyroid Nodule Evaluation (ACR TIRADS) | FNA and Bethesda | `fna_indicated` | FNA (fine-needle aspiration) biopsy indicated (per TIRADS + size) | `checkbox` |  |  |  |
| Thyroid Nodule Evaluation (ACR TIRADS) | FNA and Bethesda | `bethesda` | Bethesda Classification (if FNA done) | `select` |  |  |  |
| Thyroid Nodule Evaluation (ACR TIRADS) | FNA and Bethesda | `molecular_testing` | Molecular testing ordered (Afirma / ThyroSeq — Bethesda III/IV for risk stratification) | `checkbox` |  |  |  |

### Vertigo / Vestibular — `ent_vertigo_cf`

Screen: 1 page(s) · 3 section(s) · 11 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Vertigo and Vestibular Disorders | Vertigo Characterization | `true_vertigo` | True vertigo (spinning sensation — peripheral or central; distinguish from presyncope/lightheadedness) | `checkbox` |  |  |  |
| Vertigo and Vestibular Disorders | Vertigo Characterization | `trigger` | Trigger | `select` |  |  |  |
| Vertigo and Vestibular Disorders | Vertigo Characterization | `duration` | Episode Duration | `select` |  |  |  |
| Vertigo and Vestibular Disorders | Vertigo Characterization | `associated_symptoms` | Associated Symptoms (tinnitus + hearing loss = Ménière's; headache = vestibular migraine; neurological = central) | `textarea` |  |  |  |
| Vertigo and Vestibular Disorders | Vestibular Exam | `nystagmus` | Nystagmus Pattern | `select` |  |  |  |
| Vertigo and Vestibular Disorders | Vestibular Exam | `head_impulse_test` | Head Impulse Test (HIT) | `select` |  |  |  |
| Vertigo and Vestibular Disorders | Vestibular Exam | `hints_exam` | HINTS (Head-Impulse, Nystagmus, Test-of-Skew) | `select` |  |  |  |
| Vertigo and Vestibular Disorders | Treatment | `diagnosis` | Working Diagnosis | `select` |  |  |  |
| Vertigo and Vestibular Disorders | Treatment | `epley_performed` | Epley canalith repositioning maneuver performed in office (BPPV — document response) | `checkbox` |  |  |  |
| Vertigo and Vestibular Disorders | Treatment | `vrt_referral` | Vestibular rehabilitation therapy (VRT) referral (physiotherapy — central compensation) | `checkbox` |  |  |  |
| Vertigo and Vestibular Disorders | Treatment | `mri_ordered` | MRI brain/posterior fossa ordered (central signs / unilateral SNHL / new neurological findings) | `checkbox` |  |  |  |

## GI Oncology

### Gastric Cancer — `gi_oncology_gastric_cancer_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Gastric and GEJ Cancer — Staging, Surgery, Perioperative Chemotherapy, and Systemic Therapy | Gastric Cancer Classification, Risk Factors, and Diagnosis | `gc_f1` | Gastric Cancer Evaluation: EPIDEMIOLOGY (5TH MOST COMMON CANCER WORLDWIDE; DECLINING INCIDENCE US; HIGH INCIDENCE EAST ASIA SOUTH AMERICA; MALE PREDOMINANCE 2:1; PATHOLOGY (LAUREN CLASSIFICATION: INTESTINAL TYPE: GLANDULAR ASSOCIATED H PYLORI LOWER SOCIOECONOMIC; DIFFUSE TYPE: SIGNET RING CELLS WORSE PROGNOSIS HEREDITARY; MIXED INDETERMINATE; ANATOMIC LOCATION (DISTAL ANTRUM BODY MOST COMMON INTESTINAL; PROXIMAL CARDIA GEJ: INCREASING US OBESITY GERD BARRETT; CLASSIFIED WITH ESOPHAGEAL ADENOCARCINOMA TREATMENT; RISK FACTORS (H PYLORI STRONGEST MODIFIABLE; CHRONIC GASTRITIS INTESTINAL METAPLASIA PROGRESSION; SMOKED PROCESSED FOODS NITRITES; SMOKING; FAMILY HISTORY; HEREDITARY DIFFUSE GASTRIC CANCER HDGC CDH1 MUTATION: PROPHYLACTIC GASTRECTOMY CONSIDERED; LYNCH SYNDROME HNPCC MSI; HEREDITARY NONPOLYPOSIS; CLINICAL PRESENTATION (EARLY: VAGUE DYSPEPSIA OFTEN NONE; LATE: DYSPHAGIA PROXIMAL; WEIGHT LOSS; EPIGASTRIC PAIN; HEMATEMESIS MELENA; ANEMIA; EARLY SATIETY FULLNESS; KRUKENBERG TUMOR OVARIAN METASTASIS; SISTER MARY JOSEPH NODULE UMBILICAL METASTASIS; VIRCHOW NODE LEFT SUPRACLAVICULAR; DIAGNOSIS (EGD WITH BIOPSY: MULTIPLE BIOPSIES 6-8; ENDOSCOPIC ULTRASOUND: LOCAL STAGING T AND N; CT CHEST ABDOMEN PELVIS STAGING; PET SCAN: METASTATIC DISEASE NON-DIFFUSE TYPE; PERITONEAL STAGING LAPAROSCOPY: PERITONEAL METASTASIS 25 pct CT MISS; MANDATORY BEFORE RESECTION LOCALLY ADVANCED; HER2 IHC FISH: ALL METASTATIC GASTRIC) | `text` |  |  |  |
| Gastric and GEJ Cancer — Staging, Surgery, Perioperative Chemotherapy, and Systemic Therapy | Gastric Cancer Classification, Risk Factors, and Diagnosis | `gc_f2` | Surgery Perioperative Chemotherapy and Systemic Therapy | `select` |  |  |  |

### HCC — `gi_oncology_hepatocellular_carcinoma_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hepatocellular Carcinoma HCC — Staging, Locoregional Therapy, and Systemic Treatment | HCC Epidemiology, Risk Factors, Surveillance, and Diagnosis | `hcc_f1` | HCC Evaluation: EPIDEMIOLOGY (6TH MOST COMMON CANCER WORLDWIDE; 3RD CAUSE CANCER DEATH; 85-90 pct CIRRHOSIS BACKGROUND; INCREASING INCIDENCE US NAFLD; RISK FACTORS (CIRRHOSIS: HEPATITIS B HEPATITIS C ALCOHOLIC NASH NAFLD; HEPATITIS B WITHOUT CIRRHOSIS ALSO RISK; AFLATOXIN: ASPERGILLUS MOLDY GRAINS; DIABETES OBESITY METABOLIC SYNDROME; HEMOCHROMATOSIS WILSON DISEASE; SURVEILLANCE RECOMMENDATIONS (HIGH RISK PATIENTS: ULTRASOUND EVERY 6 MONTHS; CIRRHOSIS ANY CAUSE; HEPATITIS B CIRRHOSIS; HEPATITIS B WITHOUT CIRRHOSIS: SELECTED SUBGROUPS; AFP NOT ADEQUATE ALONE; AASLD EASL GUIDELINES ULTRASOUND BASED; DIAGNOSIS (DYNAMIC CT Or MRI HEPATIC PROTOCOL: ARTERIAL ENHANCEMENT THEN VENOUS WASHOUT LIRADS SYSTEM; LIRAD 5 MAJOR HCC CRITERIA; BIOPSY: NOT ALWAYS REQUIRED TYPICAL IMAGING; REQUIRED ATYPICAL FEATURES; STAGING BCLC BARCELONA CLINIC LIVER CANCER (STAGE 0 VERY EARLY: SINGLE TUMOR UNDER 2 cm; STAGE A EARLY: SINGLE Or 3 TUMORS EACH UNDER 3 cm; CANDIDATE CURATIVE; STAGE B INTERMEDIATE: MULTIFOCAL; STAGE C ADVANCED: VASCULAR INVASION Or EXTRAHEPATIC; STAGE D END STAGE: PST 3-4 CHILD PUGH C; LIVER FUNCTION ASSESSMENT (CHILD PUGH SCORE A B C; MELD SCORE; PERFORMANCE STATUS PST; PORTAL HYPERTENSION; BILIRUBINS ALBUMIN COAGULOPATHY; AFP: RISING OVER 400 ng/mL HIGHLY SPECIFIC; MOST HCC AFP UNDER 400; COMBINING AFP AFP-L3 DCP ELEVATED HCC) | `text` |  |  |  |
| Hepatocellular Carcinoma HCC — Staging, Locoregional Therapy, and Systemic Treatment | HCC Epidemiology, Risk Factors, Surveillance, and Diagnosis | `hcc_f2` | Locoregional Therapies Systemic Treatment and Transplant | `select` |  |  |  |

### Pancreatic Cancer — `gi_oncology_pancreatic_cancer_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pancreatic Adenocarcinoma — Resectability, Chemotherapy, and Supportive Care | Pancreatic Cancer Epidemiology, Diagnosis, and Resectability | `panc_f1` | Pancreatic Cancer Evaluation: EPIDEMIOLOGY (50000 NEW CASES US ANNUALLY; 4TH LEADING CANCER DEATH; PROJECTED 2ND BY 2030; 5-YEAR SURVIVAL 11 pct POOR; OFTEN LATE STAGE DIAGNOSIS; RISK FACTORS (SMOKING DOUBLES RISK; OBESITY DIABETES; CHRONIC PANCREATITIS; FAMILY HISTORY 10 pct; HEREDITARY: BRCA1 BRCA2 PALB2 ATM CDKN2A MLH1 MSH2 STK11 PRSS1; PEUTZ-JEGHERS HIGHEST RISK; PATHOLOGY (PANCREATIC DUCTAL ADENOCARCINOMA PDAC 85 pct; HEAD 70 pct BODY TAIL 30 pct; NEUROENDOCRINE SEPARATE ENTITY; ACINAR CELL CARCINOMA RARE; CLINICAL PRESENTATION (HEAD TUMORS: PAINLESS JAUNDICE COURVOISIER SIGN PALPABLE GALLBLADDER; DARK URINE PALE STOOLS PRURITUS; WEIGHT LOSS ANOREXIA; BODY TAIL TUMORS: ABDOMINAL BACK PAIN; NEW ONSET DIABETES; DIAGNOSIS (CT ABDOMEN PELVIS PANCREAS PROTOCOL: STANDARD; MRCP ADDITIONAL DUCTAL EVALUATION; EUS ENDOSCOPIC ULTRASOUND FINE NEEDLE ASPIRATION: TISSUE DIAGNOSIS; MOST SENSITIVE; ERCP BILIARY OBSTRUCTION STENTING; CA 19-9 SERUM: NOT DIAGNOSTIC MONITORING; ELEVATED 80 pct; FALSELY ELEVATED BENIGN BILIARY OBSTRUCTION; FALSELY LOW LEWIS-NEGATIVE BLOOD GROUP; CEA LESS USEFUL; RESECTABILITY ASSESSMENT (RESECTABLE: NO SMA SMV PV CONTACT; NO DISTANT METASTASIS; BORDERLINE RESECTABLE: VENOUS CONTACT WITHOUT RECONSTRUCTION; LIMITED ARTERIAL ABUTMENT; LOCALLY ADVANCED UNRESECTABLE: ARTERIAL ENCASEMENT OVER 180 DEGREES; METASTATIC: LIVER PERITONEUM LUNG) | `text` |  |  |  |
| Pancreatic Adenocarcinoma — Resectability, Chemotherapy, and Supportive Care | Pancreatic Cancer Epidemiology, Diagnosis, and Resectability | `panc_f2` | Surgery Chemotherapy and Supportive Management | `select` |  |  |  |

## Gynecology Oncology

### Cervical Cancer — `gynecology_oncology_cervical_cancer_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Cervical Cancer — HPV Prevention, FIGO Staging, Chemoradiation, and Systemic Therapy | Cervical Cancer Epidemiology, HPV, Screening, and Staging | `cca_f1` | Cervical Cancer Evaluation: EPIDEMIOLOGY (4TH MOST COMMON CANCER WOMEN WORLDWIDE; 14000 NEW US CASES ANNUALLY; HIGHEST INCIDENCE LOW-INCOME COUNTRIES; DECLINING INCIDENCE SCREENING; HPV ASSOCIATION (NEARLY 100 pct HPV POSITIVE; HIGH RISK HPV 16 18 MOST CERVICAL CANCER; HPV 16: 50 pct SQUAMOUS CELL; HPV 18: 70 pct ADENOCARCINOMA; E6 E7 ONCOPROTEINS P53 RB INACTIVATION; PREVENTION (HPV VACCINE 9-VALENT GARDASIL: 9-45 YEARS; 2-3 DOSES DEPENDING AGE; HIGHLY EFFECTIVE PREVENT HPV 16 18 31 33 45 52 58; VACCINATION MALE AND FEMALE; REDUCES CANCER INCIDENCE; PATHOLOGY (SQUAMOUS CELL 70-80 pct: TRANSFORMATION ZONE; ADENOCARCINOMA 20-25 pct: ENDOCERVICAL GLANDS; ADENOSQUAMOUS RARE; SMALL CELL NEUROENDOCRINE MOST AGGRESSIVE; STAGING FIGO 2018 (IA MICROINVASIVE; IA1 UNDER 3mm INVASION; IA2 3-5mm INVASION; IB1 OVER 5mm UNDER 2 cm; IB2 2-4 cm; IB3 OVER 4 cm; IIA NO PARAMETRIUM 2A1 UNDER 4 cm 2A2 OVER; IIB PARAMETRIUM INVOLVEMENT; IIIA LOWER THIRD VAGINA; IIIB HYDRONEPHROSIS PELVIC WALL; IIIC NODAL; IVA BLADDER RECTUM; IVB DISTANT; CLINICAL PRESENTATION (POSTCOITAL BLEEDING; INTERMENSTRUAL BLEEDING; VAGINAL DISCHARGE; ADVANCED: PELVIC PAIN FLANK PAIN LEG EDEMA FISTULA; EARLY OFTEN ASYMPTOMATIC SCREENING DETECTED) | `text` |  |  |  |
| Cervical Cancer — HPV Prevention, FIGO Staging, Chemoradiation, and Systemic Therapy | Cervical Cancer Epidemiology, HPV, Screening, and Staging | `cca_f2` | Treatment by Stage and Systemic Therapy | `select` |  |  |  |

### Endometrial Cancer — `gynecology_oncology_endometrial_cancer_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Endometrial Cancer — Staging, Surgery, Chemotherapy, and Molecular Targeting | Endometrial Cancer Classification, Risk Factors, and Staging | `ec_f1` | Endometrial Cancer Evaluation: EPIDEMIOLOGY (MOST COMMON GYNECOLOGIC CANCER US; 65000 NEW CASES ANNUALLY; MOST DIAGNOSED EARLY; 5-YEAR SURVIVAL STAGE I 95 pct; RISK FACTORS (OBESITY ESTROGEN EXCESS STRONGEST; UNOPPOSED ESTROGEN THERAPY; PCOS ANOVULATION; NULLIPARITY; DIABETES METABOLIC SYNDROME; TAMOXIFEN BREAST CANCER; LYNCH SYNDROME HNPCC: LIFETIME RISK 60 pct; MLH1 MSH2 MSH6 PMS2; PROTECTIVE: COMBINED OCP; PROGESTERONE OPPOSITION; PATHOLOGY CLASSIFICATION (TYPE 1 ENDOMETRIOID 80 pct: ESTROGEN DRIVEN; MOSTLY EARLY STAGE; GRADE 1-3; MICROSATELLITE INSTABILITY; PIK3CA KRAS PTEN MUTATION; TYPE 2 SEROUS CLEAR CELL 20 pct: TP53 MUTATION; AGGRESSIVE EARLY SPREAD; MICROSATELLITE STABLE; HER2 AMPLIFICATION SEROUS; CARCINOSARCOMA RARE AGGRESSIVE; MOLECULAR CLASSIFICATION TCGA (POLE ULTRAMUTATED: BEST PROGNOSIS; MMR DEFICIENT MSI-H: IMMUNOTHERAPY RESPONSIVE; COPY NUMBER LOW: P53 WILD TYPE; COPY NUMBER HIGH SEROUS LIKE: TP53 MUTATION WORST; STAGING FIGO 2023 (IA ORGAN CONFINED UNDER 50 pct MYOMETRIAL; IB OVER 50 pct MYOMETRIAL; IC SEROSAL; IIA CERVICAL STROMA; IIB CERVICAL GLANDS; IIIA ADNEXA PERITONEUM; IIIB VAGINAL; IIIC1 PELVIC NODAL; IIIC2 PARAAORTIC NODAL; IVA BLADDER BOWEL; IVB DISTANT; CLINICAL PRESENTATION (POST-MENOPAUSAL BLEEDING: MOST COMMON; ABNORMAL PREMENOPAUSAL BLEEDING; ENDOMETRIAL BIOPSY DIAGNOSIS GOLD STANDARD) | `text` |  |  |  |
| Endometrial Cancer — Staging, Surgery, Chemotherapy, and Molecular Targeting | Endometrial Cancer Classification, Risk Factors, and Staging | `ec_f2` | Surgery Adjuvant Therapy and Systemic Treatment | `select` |  |  |  |

### Ovarian Cancer — `gynecology_oncology_ovarian_cancer_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Ovarian Cancer — Staging, Debulking Surgery, Chemotherapy, and PARP Inhibitors | Ovarian Cancer Epidemiology, Histology, and Diagnosis | `oc_f1` | Ovarian Cancer Evaluation: EPIDEMIOLOGY (5TH MOST COMMON GYNECOLOGIC CANCER DEATHS; 20000 NEW US CASES ANNUALLY; MOST DIAGNOSED ADVANCED STAGE; 5-YEAR SURVIVAL STAGE III-IV 30 pct; RISK FACTORS (BRCA1 BRCA2 HIGHEST RISK: BRCA1 44 pct LIFETIME; BRCA2 17 pct; LYNCH SYNDROME HNPCC: MLH1 MSH2; FAMILY HISTORY FIRST DEGREE; OLDER AGE; NULLIPARITY ENDOMETRIOSIS; TALC PERINEAL USE CONTROVERSIAL; PROTECTIVE: ORAL CONTRACEPTIVE USE; BREASTFEEDING; PATHOLOGY (HIGH GRADE SEROUS MOST COMMON 70 pct: FALLOPIAN TUBE ORIGIN; TP53 MUTATION UNIVERSAL; BRCA HRD OFTEN; ENDOMETRIOID: CLEAR CELL: CHEMOTHERAPY RESISTANT; LOW GRADE SEROUS: INDOLENT; MUCINOUS: APPENDIX RULE OUT; BORDERLINE MALIGNANT POTENTIAL; CLINICAL PRESENTATION (VAGUE SYMPTOMS: BLOATING FULLNESS EARLY SATIETY; PELVIC ABDOMINAL PAIN; URINARY FREQUENCY URGENCY; WEIGHT CHANGE; ASCITES DISTENSION LATE; SHORTNESS OF BREATH PLEURAL EFFUSION; DIAGNOSIS (TRANSVAGINAL ULTRASOUND: MORPHOLOGY COMPLEXITY; CT CHEST ABDOMEN PELVIS: STAGING PERITONEAL DISEASE; SERUM CA-125: ELEVATED 80 pct STAGE III-IV; NORMAL EARLY STAGE; NON-SPECIFIC ELEVATED BENIGN DISEASE; HE4 HUMAN EPIDIDYMIS PROTEIN 4: COMPLEMENTARY; RISK OF MALIGNANCY ALGORITHM ROMA; HER2 LESS RELEVANT; MRI AMBIGUOUS ULTRASOUND; STAGING FIGO SURGICAL (I OVARY ONLY; II PELVIS; III PERITONEAL; IV DISTANT PARENCHYMAL) | `text` |  |  |  |
| Ovarian Cancer — Staging, Debulking Surgery, Chemotherapy, and PARP Inhibitors | Ovarian Cancer Epidemiology, Histology, and Diagnosis | `oc_f2` | Surgery Chemotherapy PARP Inhibitors and Maintenance | `select` |  |  |  |

## Hematology Oncology

### Acute Leukemia — `hematology_leukemia_cf`

Screen: 1 page(s) · 2 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Acute Leukemia Assessment | Classification and Cytogenetics | `leukemia_type` | Leukemia Type | `select` |  |  |  |
| Acute Leukemia Assessment | Classification and Cytogenetics | `cytogenetics` | Cytogenetic/Molecular Risk | `select` |  |  |  |
| Acute Leukemia Assessment | Classification and Cytogenetics | `flt3` | FLT3 Status | `select` |  |  |  |
| Acute Leukemia Assessment | Induction and Consolidation | `induction` | Induction Regimen (7+3: cytarabine 100-200 mg/m²/day × 7d + anthracycline × 3d; add midostaurin if FLT3+; ivosidenib if IDH1; enasidenib if IDH2; repeat BM biopsy at day 14 and count recovery) | `text` |  |  |  |
| Acute Leukemia Assessment | Induction and Consolidation | `transplant_plan` | Allogeneic SCT Plan | `select` |  |  |  |

### Coagulation / Bleeding — `hematology_coagulation_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Coagulation Disorder and Bleeding Workup | Bleeding History (ISTH-BAT) | `bleeding_score` | ISTH Bleeding Assessment Tool (BAT) Score (>3 in males, >5 in females = abnormal; quantifies severity of bleeding history; scores: epistaxis, cutaneous bruising, oral mucosa, GI, hemarthrosis, muscle hematoma, post-procedure, post-dental, post-surgical, menorrhagia, postpartum, CNS) | `number` |  |  |  |
| Coagulation Disorder and Bleeding Workup | Bleeding History (ISTH-BAT) | `pattern` | Bleeding Pattern | `select` |  |  |  |
| Coagulation Disorder and Bleeding Workup | Specific Coagulation Disorders | `disorder` | Diagnosis | `select` |  |  |  |

### Lymphoma Surveillance — `hematology_lymphoma_surveillance_cf`

Screen: 1 page(s) · 3 section(s) · 15 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Lymphoma Surveillance — Post-Treatment Survivorship | Lymphoma Diagnosis and Treatment History | `lymph_type` | Lymphoma Type | `select` |  |  |  |
| Lymphoma Surveillance — Post-Treatment Survivorship | Lymphoma Diagnosis and Treatment History | `lymph_stage` | Stage at Diagnosis (Ann Arbor / Lugano) | `select` |  |  |  |
| Lymphoma Surveillance — Post-Treatment Survivorship | Lymphoma Diagnosis and Treatment History | `lymph_treatment` | Primary Treatment Completed | `select` |  |  |  |
| Lymphoma Surveillance — Post-Treatment Survivorship | Lymphoma Diagnosis and Treatment History | `lymph_months_post_tx` | Months Since Completion of Primary Treatment | `text` |  |  |  |
| Lymphoma Surveillance — Post-Treatment Survivorship | Lymphoma Diagnosis and Treatment History | `lymph_response` | Response to Treatment | `select` |  |  |  |
| Lymphoma Surveillance — Post-Treatment Survivorship | Surveillance and Relapse Monitoring | `lymph_symptoms` | B Symptoms or Relapse Symptoms | `select` |  |  |  |
| Lymphoma Surveillance — Post-Treatment Survivorship | Surveillance and Relapse Monitoring | `lymph_lm_petct` | Surveillance Imaging (PET-CT or CT) | `select` |  |  |  |
| Lymphoma Surveillance — Post-Treatment Survivorship | Surveillance and Relapse Monitoring | `lymph_ldh` | LDH (U/L) — elevated with active lymphoma; non-specific but useful trend marker | `text` |  |  |  |
| Lymphoma Surveillance — Post-Treatment Survivorship | Surveillance and Relapse Monitoring | `lymph_cbc` | CBC Status | `select` |  |  |  |
| Lymphoma Surveillance — Post-Treatment Survivorship | Surveillance and Relapse Monitoring | `lymph_surveillance_schedule` | Recommended Surveillance Frequency | `select` |  |  |  |
| Lymphoma Surveillance — Post-Treatment Survivorship | Late Treatment Effects and Survivorship | `lymph_cardiac` | Cardiotoxicity Monitoring (anthracycline and radiation exposure) | `select` |  |  |  |
| Lymphoma Surveillance — Post-Treatment Survivorship | Late Treatment Effects and Survivorship | `lymph_secondary_cancer` | Secondary Malignancy Surveillance | `select` |  |  |  |
| Lymphoma Surveillance — Post-Treatment Survivorship | Late Treatment Effects and Survivorship | `lymph_bleomycin_lung` | Bleomycin Pulmonary Toxicity (ABVD recipients) | `select` |  |  |  |
| Lymphoma Surveillance — Post-Treatment Survivorship | Late Treatment Effects and Survivorship | `lymph_fertility` | Fertility and Gonadal Concerns | `select` |  |  |  |
| Lymphoma Surveillance — Post-Treatment Survivorship | Late Treatment Effects and Survivorship | `lymph_survivorship_notes` | Survivorship Notes — Fatigue, Neuropathy, Cognitive Changes, Psychological Impact, Return to Work | `textarea` |  |  |  |

## Neurosurgery

### Cerebrovascular Surgery — `neurosurgery_vascular_cf`

Screen: 1 page(s) · 2 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Cerebrovascular Surgical Assessment | Intracranial Aneurysm | `aneurysm_size` | Maximum Aneurysm Diameter (mm; ISUIA data: <7 mm posterior communicating or posterior fossa has higher rupture risk) | `number` |  |  |  |
| Cerebrovascular Surgical Assessment | Intracranial Aneurysm | `aneurysm_location` | Aneurysm Location | `select` |  |  |  |
| Cerebrovascular Surgical Assessment | Intracranial Aneurysm | `treatment` | Treatment Approach | `select` |  |  |  |
| Cerebrovascular Surgical Assessment | Arteriovenous Malformation (AVM) | `spetzler_martin` | Spetzler-Martin Grade | `select` |  |  |  |
| Cerebrovascular Surgical Assessment | Arteriovenous Malformation (AVM) | `avm_treatment` | AVM Treatment Modality | `select` |  |  |  |

### Craniotomy / Brain Tumor — `neurosurgery_craniotomy_cf`

Screen: 1 page(s) · 2 section(s) · 6 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Craniotomy and Intracranial Tumor Assessment | Tumor Classification | `tumor_type` | Tumor Type | `select` |  |  |  |
| Craniotomy and Intracranial Tumor Assessment | Tumor Classification | `who_grade` | WHO 2021 CNS Grade | `select` |  |  |  |
| Craniotomy and Intracranial Tumor Assessment | Tumor Classification | `molecular` | Molecular Markers (IDH1/2, MGMT methylation, EGFR, TERT promoter, 1p/19q, BRAF, H3K27M for midline; drives treatment selection and prognosis) | `text` |  |  |  |
| Craniotomy and Intracranial Tumor Assessment | Surgical Planning | `extent_resection` | Planned Extent of Resection | `select` |  |  |  |
| Craniotomy and Intracranial Tumor Assessment | Surgical Planning | `awake_craniotomy` | Awake Craniotomy | `select` |  |  |  |
| Craniotomy and Intracranial Tumor Assessment | Surgical Planning | `neuromonitoring` | Intraoperative Monitoring (MEP/SSEP for motor/sensory cortex; ECoG for seizure foci; 5-ALA fluorescence-guided resection; iMRI for real-time resection extent) | `text` |  |  |  |

### Spine Surgery — `neurosurgery_spine_degenerative_cf`

Screen: 1 page(s) · 3 section(s) · 6 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Spine Surgery Evaluation — Degenerative and Traumatic | Surgical Indication | `indication` | Primary Indication | `select` |  |  |  |
| Spine Surgery Evaluation — Degenerative and Traumatic | Surgical Indication | `levels` | Spine Levels Involved (e.g., C5-C6, L4-L5-S1; indicate primary symptomatic level; correlate exam and MRI) | `text` |  |  |  |
| Spine Surgery Evaluation — Degenerative and Traumatic | Neurologic Assessment | `motor_deficits` | Motor Deficits (muscle group, grade 0-5; C5=deltoid, C6=wrist ext, C7=triceps, C8=finger flex, T1=interossei; L2=hip flex, L3=quad, L4=dorsiflexion, L5=EHL, S1=plantar flex) | `text` |  |  |  |
| Spine Surgery Evaluation — Degenerative and Traumatic | Neurologic Assessment | `myelopathy_signs` | Myelopathy Signs (cervical cord; Lhermitte, Hoffman, Babinski, hyperreflexia, clonus; mJOA score — moderate ≤11, severe ≤7; surgical urgency for progressive myelopathy) | `text` |  |  |  |
| Spine Surgery Evaluation — Degenerative and Traumatic | Neurologic Assessment | `cauda_equina` | Cauda Equina Syndrome Suspected | `select` |  |  |  |
| Spine Surgery Evaluation — Degenerative and Traumatic | Planned Procedure | `approach` | Surgical Approach | `select` |  |  |  |

## Orders

### Imaging Order — `imaging_order_cf`

Screen: 1 page(s) · 3 section(s) · 16 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Diagnostic Imaging Order | Patient & Order | `patientId` | Patient | `typeahead` | Y |  |  |
| Diagnostic Imaging Order | Patient & Order | `encounterId` | Encounter ID | `text` |  |  |  |
| Diagnostic Imaging Order | Patient & Order | `orderDate` | Order Date | `date` | Y |  |  |
| Diagnostic Imaging Order | Patient & Order | `orderingProvider` | Ordering Provider | `typeahead` | Y |  |  |
| Diagnostic Imaging Order | Patient & Order | `urgency4` | Urgency | `select` | Y |  |  |
| Diagnostic Imaging Order | Study Details | `modalityType` | Modality | `select` | Y |  |  |
| Diagnostic Imaging Order | Study Details | `bodyPart2` | Body Part / Region | `text` | Y |  |  |
| Diagnostic Imaging Order | Study Details | `withContrast` | Contrast | `select` |  |  |  |
| Diagnostic Imaging Order | Study Details | `views` | Views / Protocol | `text` |  |  |  |
| Diagnostic Imaging Order | Study Details | `cptCodeImaging` | CPT Code | `text` |  |  |  |
| Diagnostic Imaging Order | Study Details | `preferredFacility` | Preferred Facility | `text` |  |  |  |
| Diagnostic Imaging Order | Clinical Information | `diagnosisCodes5` | ICD-10 Code(s) | `text` | Y |  |  |
| Diagnostic Imaging Order | Clinical Information | `clinicalIndication2` | Clinical Indication | `textarea` | Y |  |  |
| Diagnostic Imaging Order | Clinical Information | `relevantHistory2` | Relevant History / Prior Studies | `textarea` |  |  |  |
| Diagnostic Imaging Order | Clinical Information | `pregnancyStatus` | Pregnancy Status (females) | `select` |  |  |  |
| Diagnostic Imaging Order | Clinical Information | `contrastAllergy` | Contrast Allergy / Contraindications | `select` |  |  |  |

### Lab Order — `lab_order_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Laboratory Order | Patient & Order Context | `patientId` | Patient | `typeahead` | Y |  |  |
| Laboratory Order | Patient & Order Context | `encounterId` | Encounter ID | `text` |  |  |  |
| Laboratory Order | Patient & Order Context | `orderDate` | Order Date | `date` | Y |  |  |
| Laboratory Order | Patient & Order Context | `orderingProvider` | Ordering Provider | `typeahead` | Y |  |  |
| Laboratory Order | Patient & Order Context | `orderPriority` | Priority | `select` | Y |  |  |
| Laboratory Order | Patient & Order Context | `collectionSite` | Collection Site | `select` |  |  |  |
| Laboratory Order | Tests Ordered | `panelName` | Common Panels (check one or list individually below) | `select` | Y |  |  |
| Laboratory Order | Tests Ordered | `specificTests` | Additional Tests / Specific Panels | `textarea` |  |  |  |
| Laboratory Order | Tests Ordered | `specimenType` | Specimen Type | `select` |  |  |  |
| Laboratory Order | Clinical Information | `diagnosisCodes4` | ICD-10 Diagnosis Code(s) | `text` | Y |  |  |
| Laboratory Order | Clinical Information | `clinicalIndicator` | Clinical Indication | `textarea` |  |  |  |
| Laboratory Order | Clinical Information | `fastingRequired` | Fasting required (patient instructed) | `checkbox` |  |  |  |
| Laboratory Order | Clinical Information | `patientInstructions` | Patient Instructions | `textarea` |  |  |  |
| Laboratory Order | Clinical Information | `copyToProvider` | Copy Results To | `text` |  |  |  |

### Therapy Orders — `therapy_orders_cf`

Screen: 1 page(s) · 4 section(s) · 18 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLAIMS`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Therapy Order (PT / OT / ST) | Order Details | `patientId` | Patient | `typeahead` | Y |  |  |
| Therapy Order (PT / OT / ST) | Order Details | `orderDate` | Order Date | `date` | Y |  |  |
| Therapy Order (PT / OT / ST) | Order Details | `orderedBy` | Ordering Provider | `typeahead` | Y |  |  |
| Therapy Order (PT / OT / ST) | Order Details | `therapyType` | Therapy Type | `select` | Y |  |  |
| Therapy Order (PT / OT / ST) | Order Details | `settingType` | Setting | `select` |  |  |  |
| Therapy Order (PT / OT / ST) | Clinical Indication | `diagnosis` | Primary Diagnosis (ICD-10) | `typeahead` | Y |  |  |
| Therapy Order (PT / OT / ST) | Clinical Indication | `functionalLimitations` | Functional Limitations | `textarea` | Y |  |  |
| Therapy Order (PT / OT / ST) | Clinical Indication | `therapyGoals` | Therapy Goals | `textarea` | Y |  |  |
| Therapy Order (PT / OT / ST) | Clinical Indication | `precautions` | Precautions / Contraindications | `textarea` |  |  |  |
| Therapy Order (PT / OT / ST) | Therapy Prescription | `frequencyPerWeek` | Frequency (sessions/week) | `number` | Y |  |  |
| Therapy Order (PT / OT / ST) | Therapy Prescription | `durationWeeks` | Duration (weeks) | `number` | Y |  |  |
| Therapy Order (PT / OT / ST) | Therapy Prescription | `totalVisits` | Total Visits Authorized | `number` |  |  |  |
| Therapy Order (PT / OT / ST) | Therapy Prescription | `startDate` | Start Date | `date` |  |  |  |
| Therapy Order (PT / OT / ST) | Therapy Prescription | `preferredFacility` | Preferred Therapy Facility | `text` |  |  |  |
| Therapy Order (PT / OT / ST) | Therapy Prescription | `specialInstructions` | Special Instructions | `textarea` |  |  |  |
| Therapy Order (PT / OT / ST) | Status & Progress | `referralStatus` | Referral Status | `select` |  |  |  |
| Therapy Order (PT / OT / ST) | Status & Progress | `sessionsCompleted` | Sessions Completed | `number` |  |  |  |
| Therapy Order (PT / OT / ST) | Status & Progress | `progressNote` | Progress Update | `textarea` |  |  |  |

## Orthopedic Oncology

### Bone Tumor — `orthopedic_oncology_bone_tumor_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Bone Tumor — Staging and Surgical Planning | Diagnosis and Staging | `tumor_type` | Bone Tumor Type | `select` |  |  |  |
| Bone Tumor — Staging and Surgical Planning | Diagnosis and Staging | `enneking_stage` | Enneking / MSTS Stage | `select` |  |  |  |
| Bone Tumor — Staging and Surgical Planning | Surgical Plan | `surgical_margins` | Planned Surgical Margins | `select` |  |  |  |
| Bone Tumor — Staging and Surgical Planning | Surgical Plan | `reconstruction` | Reconstruction After Resection | `select` |  |  |  |

### Shoulder Instability / RC — `sports_medicine_shoulder_instability_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Shoulder Instability and Rotator Cuff Tear Assessment | Shoulder Instability | `instability_type` | Instability Pattern | `select` |  |  |  |
| Shoulder Instability and Rotator Cuff Tear Assessment | Shoulder Instability | `glenoid_bone_loss` | Glenoid Bone Loss (%; >25% = Latarjet procedure; 15-25% = consider Latarjet; <15% = arthroscopic Bankart adequate if Hill-Sachs engaging) | `number` |  |  |  |
| Shoulder Instability and Rotator Cuff Tear Assessment | Rotator Cuff Tear | `tear_pattern` | Rotator Cuff Tear Pattern | `select` |  |  |  |
| Shoulder Instability and Rotator Cuff Tear Assessment | Rotator Cuff Tear | `fatty_infiltration` | Goutallier Fatty Infiltration Grade | `select` |  |  |  |

### Soft Tissue Sarcoma — `orthopedic_oncology_soft_tissue_sarcoma_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Soft Tissue Sarcoma Assessment | Histology and Staging | `histology` | Sarcoma Histotype | `select` |  |  |  |
| Soft Tissue Sarcoma Assessment | Histology and Staging | `fnclcc_grade` | FNCLCC Histological Grade | `select` |  |  |  |
| Soft Tissue Sarcoma Assessment | Multidisciplinary Treatment | `radiation` | Radiation Therapy Role | `select` |  |  |  |
| Soft Tissue Sarcoma Assessment | Multidisciplinary Treatment | `chemotherapy` | Systemic Therapy | `select` |  |  |  |

## Pediatric Neurology

### Autism Spectrum Disorder — `pediatric_neurology_autism_spectrum_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Autism Spectrum Disorder — Diagnosis and Early Intervention | DSM-5 Diagnostic Criteria | `social_communication` | Social Communication Deficits (DSM-5 Criterion A) | `select` |  |  |  |
| Autism Spectrum Disorder — Diagnosis and Early Intervention | DSM-5 Diagnostic Criteria | `diagnostic_tools` | Diagnostic Assessment Tools (ADOS-2: Autism Diagnostic Observation Schedule — gold standard observational; ADI-R: Autism Diagnostic Interview-Revised — caregiver interview; M-CHAT-R/F: 16-24 months screening; CARS-2; GARS-3; developmental pediatrics or child psychiatry referral; early diagnosis before 3 years optimal; hearing test and genetic workup for all new diagnoses) | `text` |  |  |  |
| Autism Spectrum Disorder — Diagnosis and Early Intervention | Comorbidities and Genetic Workup | `comorbidities` | Comorbidity Assessment (ADHD 40-80% — methylphenidate lower response vs. neurotypical, higher side effects; anxiety 40%; OCD overlap; epilepsy 20-30% — EEG if regression or seizure concern; GI issues (constipation, GERD); sleep disorders (melatonin first-line); intellectual disability 30%; genetics: chromosomal microarray (CNV detection) for all ASD; FMR1 (fragile X) for all males; PTEN if macrocephaly; Rett syndrome (MECP2) in females) | `text` |  |  |  |
| Autism Spectrum Disorder — Diagnosis and Early Intervention | Comorbidities and Genetic Workup | `intervention` | Early Intervention Plan | `select` |  |  |  |

### Pediatric Epilepsy — `pediatric_epilepsy_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Epilepsy Management Visit | Patient & Epilepsy Type | `patientId` | Patient | `typeahead` | Y |  |  |
| Pediatric Epilepsy Management Visit | Patient & Epilepsy Type | `visitDate` | Visit Date | `date` | Y |  |  |
| Pediatric Epilepsy Management Visit | Patient & Epilepsy Type | `provider` | Pediatric Neurologist | `typeahead` | Y |  |  |
| Pediatric Epilepsy Management Visit | Patient & Epilepsy Type | `childAge` | Age (years) | `number` | Y |  |  |
| Pediatric Epilepsy Management Visit | Patient & Epilepsy Type | `epilepsyType` | Epilepsy Syndrome / Seizure Type | `select` | Y |  |  |
| Pediatric Epilepsy Management Visit | Patient & Epilepsy Type | `lastSeizure` | Date of Most Recent Seizure | `date` |  |  |  |
| Pediatric Epilepsy Management Visit | Seizure Control & Medications | `seizureControl` | Seizure Control Assessment | `textarea` | Y |  |  |
| Pediatric Epilepsy Management Visit | Seizure Control & Medications | `medications` | Antiseizure Medication Review | `textarea` | Y |  |  |
| Pediatric Epilepsy Management Visit | Treatment Plan & School Safety | `plan` | Assessment & Plan | `textarea` | Y |  |  |

### Pediatric Epilepsy Syndromes — `pediatric_neurology_epilepsy_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pediatric Epilepsy Syndromes — Dravet, LGS, Spasms, and KD | Age-Specific Epilepsy Syndromes | `infantile_spasms` | Infantile Spasms (West Syndrome) (onset 3-12 months; hypsarrhythmia on EEG (chaotic high-amplitude pattern); clinical: clusters of spasms (axial flexion or extension) on waking; URGENT: ACTH vs. vigabatrin; CHILD STUDY: ACTH 150 units/m2/day x2 weeks superior to placebo; UKISS: vigabatrin vs. ACTH: equal efficacy; COMBINED (ACTH + vigabatrin): ISISS trial ongoing; TREATMENT STANDARD (AAN/CNS 2012): HIGH-DOSE ACTH 150 units/m2/day QD x14 days (preferred); OR vigabatrin 50-150 mg/kg/day (especially tuberous sclerosis complex — vigabatrin superior); prednisolone 40-60 mg/day (oral steroid): used in UK as alternative; TSC-associated spasms: vigabatrin first-line (EPISTOP); response: check EEG at 2 weeks; non-response: switch or combination; PROGNOSIS: poor (only 30% developmental outcome if pre-existing brain abnormality); cryptocrypt syndrome (no identified cause): better prognosis; infantile spasms: URGENT EVALUATION (MRI brain, metabolic panel, genetics) | `text` |  |  |  |
| Pediatric Epilepsy Syndromes — Dravet, LGS, Spasms, and KD | Age-Specific Epilepsy Syndromes | `dravet` | Dravet Syndrome and SCN1A | `select` |  |  |  |
| Pediatric Epilepsy Syndromes — Dravet, LGS, Spasms, and KD | Lennox-Gastaut and Ketogenic Diet | `lgs` | Lennox-Gastaut Syndrome (LGS) (onset 1-7 years; multiple seizure types (tonic most characteristic, atonic (drop attacks), atypical absence); slow spike-wave on EEG (1.5-2.5 Hz); mental retardation common; TREATMENT: valproate (first-line), rufinamide (BANZEL), lamotrigine (reduce slowly — lowers seizure threshold if too rapid), clobazam, topiramate; fenfluramine (REIN-LGS trial): FDA approved LGS 2020; cannabidiol (Epidiolex): FDA approved LGS; GWPCARE trials; seizure freedom rare; goal: reduce drop attacks; VNS (vagus nerve stimulator); ketogenic diet; CORPUS CALLOSOTOMY: reduces atonic (drop attacks) 50-80%; division of anterior 2/3 corpus callosum; FELBAMATE (Felbatol): LGS approved; aplastic anemia + hepatotoxicity risk; REMS program; reserve for refractory LGS) | `text` |  |  |  |
| Pediatric Epilepsy Syndromes — Dravet, LGS, Spasms, and KD | Lennox-Gastaut and Ketogenic Diet | `ketogenic_diet` | Ketogenic Diet (KD) for Epilepsy | `select` |  |  |  |

## Platform

### Kanban Lane Configs — `KANBAN_CONFIGS`

Screen: 1 page(s) · 1 section(s) · 6 field(s) · UI LIVE · DB BUILT

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Kanban Lane Config | Kanban Lane Config (KanbanLaneConfigsRoutes; GET /api/kanban-configs = list all org configs; POST = create (owner=caller); PUT /{id} = update name/lane_ids (OWNER ONLY); DELETE /{id} = remove (OWNER ONLY); kanban_lane_configs table (idempotent DDL; sanctioned raw SQL); fields: id/org_id/name/owner_user_id/owner_name/lane_ids (comma or JSON array of lane slugs: patient_scheduled/patient_arrived/ready_for_intake/...); everyone in org can READ+APPLY any config, only creator can edit/delete; show=true browsable shared org catalog) | `klcId` | Config ID (read-only UUID) | `text` |  |  |  |
| Kanban Lane Config | Kanban Lane Config (KanbanLaneConfigsRoutes; GET /api/kanban-configs = list all org configs; POST = create (owner=caller); PUT /{id} = update name/lane_ids (OWNER ONLY); DELETE /{id} = remove (OWNER ONLY); kanban_lane_configs table (idempotent DDL; sanctioned raw SQL); fields: id/org_id/name/owner_user_id/owner_name/lane_ids (comma or JSON array of lane slugs: patient_scheduled/patient_arrived/ready_for_intake/...); everyone in org can READ+APPLY any config, only creator can edit/delete; show=true browsable shared org catalog) | `klcName` | Config Name (required; e.g. Front Desk View / Billing Only) | `text` | Y |  |  |
| Kanban Lane Config | Kanban Lane Config (KanbanLaneConfigsRoutes; GET /api/kanban-configs = list all org configs; POST = create (owner=caller); PUT /{id} = update name/lane_ids (OWNER ONLY); DELETE /{id} = remove (OWNER ONLY); kanban_lane_configs table (idempotent DDL; sanctioned raw SQL); fields: id/org_id/name/owner_user_id/owner_name/lane_ids (comma or JSON array of lane slugs: patient_scheduled/patient_arrived/ready_for_intake/...); everyone in org can READ+APPLY any config, only creator can edit/delete; show=true browsable shared org catalog) | `klcOwnerName` | Owner Name (read-only; set from JWT name/email on create) | `text` |  |  |  |
| Kanban Lane Config | Kanban Lane Config (KanbanLaneConfigsRoutes; GET /api/kanban-configs = list all org configs; POST = create (owner=caller); PUT /{id} = update name/lane_ids (OWNER ONLY); DELETE /{id} = remove (OWNER ONLY); kanban_lane_configs table (idempotent DDL; sanctioned raw SQL); fields: id/org_id/name/owner_user_id/owner_name/lane_ids (comma or JSON array of lane slugs: patient_scheduled/patient_arrived/ready_for_intake/...); everyone in org can READ+APPLY any config, only creator can edit/delete; show=true browsable shared org catalog) | `klcLaneIds` | Lane IDs (comma-separated lane slugs to show; e.g. patient_scheduled,patient_arrived,ready_for_intake) | `textarea` | Y |  |  |
| Kanban Lane Config | Kanban Lane Config (KanbanLaneConfigsRoutes; GET /api/kanban-configs = list all org configs; POST = create (owner=caller); PUT /{id} = update name/lane_ids (OWNER ONLY); DELETE /{id} = remove (OWNER ONLY); kanban_lane_configs table (idempotent DDL; sanctioned raw SQL); fields: id/org_id/name/owner_user_id/owner_name/lane_ids (comma or JSON array of lane slugs: patient_scheduled/patient_arrived/ready_for_intake/...); everyone in org can READ+APPLY any config, only creator can edit/delete; show=true browsable shared org catalog) | `klcCreatedAt` | Created At (ISO 8601; read-only) | `text` |  |  |  |
| Kanban Lane Config | Kanban Lane Config (KanbanLaneConfigsRoutes; GET /api/kanban-configs = list all org configs; POST = create (owner=caller); PUT /{id} = update name/lane_ids (OWNER ONLY); DELETE /{id} = remove (OWNER ONLY); kanban_lane_configs table (idempotent DDL; sanctioned raw SQL); fields: id/org_id/name/owner_user_id/owner_name/lane_ids (comma or JSON array of lane slugs: patient_scheduled/patient_arrived/ready_for_intake/...); everyone in org can READ+APPLY any config, only creator can edit/delete; show=true browsable shared org catalog) | `klcUpdatedAt` | Updated At (ISO 8601; read-only) | `text` |  |  |  |

### Notifications — `NOTIFICATIONS`

Screen: 1 page(s) · 1 section(s) · 9 field(s) · UI LIVE · DB BUILT · tables `NOTIFICATION_DELIVERIES`, `USERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Notification | Notification | `ntfId` | Notification ID | `text` |  |  |  |
| Notification | Notification | `ntfType` | Type (claim_alert/result_review/task_assigned/workflow/system) | `text` |  |  |  |
| Notification | Notification | `ntfTitle` | Title | `text` |  |  |  |
| Notification | Notification | `ntfBody` | Body | `textarea` |  |  |  |
| Notification | Notification | `ntfPriority` | Priority (low/medium/high/urgent) | `text` |  |  |  |
| Notification | Notification | `ntfIsRead` | Is Read | `checkbox` |  |  |  |
| Notification | Notification | `ntfCreatedAt` | Created At | `text` |  |  |  |
| Notification | Notification | `ntfResourceType` | Resource Type (claim/patient/order/task) | `text` |  |  |  |
| Notification | Notification | `ntfResourceId` | Resource ID (link to context) | `text` |  |  |  |

### Workflow Board — `WORKFLOW_BOARD`

Screen: 1 page(s) · 1 section(s) · 8 field(s) · UI LIVE · DB BUILT · tables `APPOINTMENTS`, `CHARGE_REVIEW_QUEUE`, `CLAIMS`, `CLINICAL_TASKS`, `DENIALS`, `ENCOUNTERS`, `PORTAL_PATIENT_ESTABLISHMENT_REQUESTS`, `PORTAL_USERS`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Work Item | Workflow Board (WorkflowBoardRoutes; GET /api/workflow/board; JWT authenticate; optional practiceId/boardDate/horizonDays; SERVER-SIDE SINGLE-SOURCE OF TRUTH for Kanban + Event Dashboard parity (D7-F7 count-equals-cards invariant); projects ALL entity types: CLAIMS (lane via wbClaimLane: denial_appeal/ar_follow_up/patient_balance/payer_response/claim_needs_scrub/ready_to_submit) + ENCOUNTERS + CHARGE_REVIEW_QUEUE (ready_for_coding/ready_to_claim) + APPOINTMENTS (window-filtered: patient_scheduled/patient_arrived/ready_for_intake/insurance_exception/blocked_review) + PORTAL_USERS (review_registration/patient_needs_schedule) + CLINICAL_TASKS (clinical_follow_up); suppression passes + collapseToOneCardPerPatient; 22-lane WB_LANE_PROGRESSION; B3/D8.11 per-claim riskScore/riskTier from STATUS_REASON; CLAIMSCrud+DENIALSCrud+PRACTICESCrud+ENCOUNTERSCrud+CHARGE_REVIEW_QUEUECrud+APPOINTMENTSCrud+PORTAL_USERSCrud+PORTAL_PATIENT_ESTABLISHMENT_REQUESTSCrud+CLINICAL_TASKSCrud; org-scoped; returns {workItems, laneCounts, entityScope, generatedAt}) | `wbId` | Work Item ID (entityType:entityId:lane; read-only) | `text` |  |  |  |
| Work Item | Workflow Board (WorkflowBoardRoutes; GET /api/workflow/board; JWT authenticate; optional practiceId/boardDate/horizonDays; SERVER-SIDE SINGLE-SOURCE OF TRUTH for Kanban + Event Dashboard parity (D7-F7 count-equals-cards invariant); projects ALL entity types: CLAIMS (lane via wbClaimLane: denial_appeal/ar_follow_up/patient_balance/payer_response/claim_needs_scrub/ready_to_submit) + ENCOUNTERS + CHARGE_REVIEW_QUEUE (ready_for_coding/ready_to_claim) + APPOINTMENTS (window-filtered: patient_scheduled/patient_arrived/ready_for_intake/insurance_exception/blocked_review) + PORTAL_USERS (review_registration/patient_needs_schedule) + CLINICAL_TASKS (clinical_follow_up); suppression passes + collapseToOneCardPerPatient; 22-lane WB_LANE_PROGRESSION; B3/D8.11 per-claim riskScore/riskTier from STATUS_REASON; CLAIMSCrud+DENIALSCrud+PRACTICESCrud+ENCOUNTERSCrud+CHARGE_REVIEW_QUEUECrud+APPOINTMENTSCrud+PORTAL_USERSCrud+PORTAL_PATIENT_ESTABLISHMENT_REQUESTSCrud+CLINICAL_TASKSCrud; org-scoped; returns {workItems, laneCounts, entityScope, generatedAt}) | `wbEntityType` | Entity Type (claim/encounter/charge_review/appointment/portal_user/clinical_follow_up; read-only) | `text` |  |  |  |
| Work Item | Workflow Board (WorkflowBoardRoutes; GET /api/workflow/board; JWT authenticate; optional practiceId/boardDate/horizonDays; SERVER-SIDE SINGLE-SOURCE OF TRUTH for Kanban + Event Dashboard parity (D7-F7 count-equals-cards invariant); projects ALL entity types: CLAIMS (lane via wbClaimLane: denial_appeal/ar_follow_up/patient_balance/payer_response/claim_needs_scrub/ready_to_submit) + ENCOUNTERS + CHARGE_REVIEW_QUEUE (ready_for_coding/ready_to_claim) + APPOINTMENTS (window-filtered: patient_scheduled/patient_arrived/ready_for_intake/insurance_exception/blocked_review) + PORTAL_USERS (review_registration/patient_needs_schedule) + CLINICAL_TASKS (clinical_follow_up); suppression passes + collapseToOneCardPerPatient; 22-lane WB_LANE_PROGRESSION; B3/D8.11 per-claim riskScore/riskTier from STATUS_REASON; CLAIMSCrud+DENIALSCrud+PRACTICESCrud+ENCOUNTERSCrud+CHARGE_REVIEW_QUEUECrud+APPOINTMENTSCrud+PORTAL_USERSCrud+PORTAL_PATIENT_ESTABLISHMENT_REQUESTSCrud+CLINICAL_TASKSCrud; org-scoped; returns {workItems, laneCounts, entityScope, generatedAt}) | `wbEntityId` | Entity ID (UUID; read-only) | `text` |  |  |  |
| Work Item | Workflow Board (WorkflowBoardRoutes; GET /api/workflow/board; JWT authenticate; optional practiceId/boardDate/horizonDays; SERVER-SIDE SINGLE-SOURCE OF TRUTH for Kanban + Event Dashboard parity (D7-F7 count-equals-cards invariant); projects ALL entity types: CLAIMS (lane via wbClaimLane: denial_appeal/ar_follow_up/patient_balance/payer_response/claim_needs_scrub/ready_to_submit) + ENCOUNTERS + CHARGE_REVIEW_QUEUE (ready_for_coding/ready_to_claim) + APPOINTMENTS (window-filtered: patient_scheduled/patient_arrived/ready_for_intake/insurance_exception/blocked_review) + PORTAL_USERS (review_registration/patient_needs_schedule) + CLINICAL_TASKS (clinical_follow_up); suppression passes + collapseToOneCardPerPatient; 22-lane WB_LANE_PROGRESSION; B3/D8.11 per-claim riskScore/riskTier from STATUS_REASON; CLAIMSCrud+DENIALSCrud+PRACTICESCrud+ENCOUNTERSCrud+CHARGE_REVIEW_QUEUECrud+APPOINTMENTSCrud+PORTAL_USERSCrud+PORTAL_PATIENT_ESTABLISHMENT_REQUESTSCrud+CLINICAL_TASKSCrud; org-scoped; returns {workItems, laneCounts, entityScope, generatedAt}) | `wbLane` | Kanban Lane (see WB_LANE_PROGRESSION 22 values; read-only) | `text` |  |  |  |
| Work Item | Workflow Board (WorkflowBoardRoutes; GET /api/workflow/board; JWT authenticate; optional practiceId/boardDate/horizonDays; SERVER-SIDE SINGLE-SOURCE OF TRUTH for Kanban + Event Dashboard parity (D7-F7 count-equals-cards invariant); projects ALL entity types: CLAIMS (lane via wbClaimLane: denial_appeal/ar_follow_up/patient_balance/payer_response/claim_needs_scrub/ready_to_submit) + ENCOUNTERS + CHARGE_REVIEW_QUEUE (ready_for_coding/ready_to_claim) + APPOINTMENTS (window-filtered: patient_scheduled/patient_arrived/ready_for_intake/insurance_exception/blocked_review) + PORTAL_USERS (review_registration/patient_needs_schedule) + CLINICAL_TASKS (clinical_follow_up); suppression passes + collapseToOneCardPerPatient; 22-lane WB_LANE_PROGRESSION; B3/D8.11 per-claim riskScore/riskTier from STATUS_REASON; CLAIMSCrud+DENIALSCrud+PRACTICESCrud+ENCOUNTERSCrud+CHARGE_REVIEW_QUEUECrud+APPOINTMENTSCrud+PORTAL_USERSCrud+PORTAL_PATIENT_ESTABLISHMENT_REQUESTSCrud+CLINICAL_TASKSCrud; org-scoped; returns {workItems, laneCounts, entityScope, generatedAt}) | `wbPatientId` | Patient ID (read-only; empty for unmatched portal registrations) | `text` |  |  |  |
| Work Item | Workflow Board (WorkflowBoardRoutes; GET /api/workflow/board; JWT authenticate; optional practiceId/boardDate/horizonDays; SERVER-SIDE SINGLE-SOURCE OF TRUTH for Kanban + Event Dashboard parity (D7-F7 count-equals-cards invariant); projects ALL entity types: CLAIMS (lane via wbClaimLane: denial_appeal/ar_follow_up/patient_balance/payer_response/claim_needs_scrub/ready_to_submit) + ENCOUNTERS + CHARGE_REVIEW_QUEUE (ready_for_coding/ready_to_claim) + APPOINTMENTS (window-filtered: patient_scheduled/patient_arrived/ready_for_intake/insurance_exception/blocked_review) + PORTAL_USERS (review_registration/patient_needs_schedule) + CLINICAL_TASKS (clinical_follow_up); suppression passes + collapseToOneCardPerPatient; 22-lane WB_LANE_PROGRESSION; B3/D8.11 per-claim riskScore/riskTier from STATUS_REASON; CLAIMSCrud+DENIALSCrud+PRACTICESCrud+ENCOUNTERSCrud+CHARGE_REVIEW_QUEUECrud+APPOINTMENTSCrud+PORTAL_USERSCrud+PORTAL_PATIENT_ESTABLISHMENT_REQUESTSCrud+CLINICAL_TASKSCrud; org-scoped; returns {workItems, laneCounts, entityScope, generatedAt}) | `wbStatus` | Entity Status (normalized lowercase; read-only) | `text` |  |  |  |
| Work Item | Workflow Board (WorkflowBoardRoutes; GET /api/workflow/board; JWT authenticate; optional practiceId/boardDate/horizonDays; SERVER-SIDE SINGLE-SOURCE OF TRUTH for Kanban + Event Dashboard parity (D7-F7 count-equals-cards invariant); projects ALL entity types: CLAIMS (lane via wbClaimLane: denial_appeal/ar_follow_up/patient_balance/payer_response/claim_needs_scrub/ready_to_submit) + ENCOUNTERS + CHARGE_REVIEW_QUEUE (ready_for_coding/ready_to_claim) + APPOINTMENTS (window-filtered: patient_scheduled/patient_arrived/ready_for_intake/insurance_exception/blocked_review) + PORTAL_USERS (review_registration/patient_needs_schedule) + CLINICAL_TASKS (clinical_follow_up); suppression passes + collapseToOneCardPerPatient; 22-lane WB_LANE_PROGRESSION; B3/D8.11 per-claim riskScore/riskTier from STATUS_REASON; CLAIMSCrud+DENIALSCrud+PRACTICESCrud+ENCOUNTERSCrud+CHARGE_REVIEW_QUEUECrud+APPOINTMENTSCrud+PORTAL_USERSCrud+PORTAL_PATIENT_ESTABLISHMENT_REQUESTSCrud+CLINICAL_TASKSCrud; org-scoped; returns {workItems, laneCounts, entityScope, generatedAt}) | `wbRiskScore` | Risk Score (0-99; claim entity only; B3/D8.11 denial risk; read-only) | `text` |  |  |  |
| Work Item | Workflow Board (WorkflowBoardRoutes; GET /api/workflow/board; JWT authenticate; optional practiceId/boardDate/horizonDays; SERVER-SIDE SINGLE-SOURCE OF TRUTH for Kanban + Event Dashboard parity (D7-F7 count-equals-cards invariant); projects ALL entity types: CLAIMS (lane via wbClaimLane: denial_appeal/ar_follow_up/patient_balance/payer_response/claim_needs_scrub/ready_to_submit) + ENCOUNTERS + CHARGE_REVIEW_QUEUE (ready_for_coding/ready_to_claim) + APPOINTMENTS (window-filtered: patient_scheduled/patient_arrived/ready_for_intake/insurance_exception/blocked_review) + PORTAL_USERS (review_registration/patient_needs_schedule) + CLINICAL_TASKS (clinical_follow_up); suppression passes + collapseToOneCardPerPatient; 22-lane WB_LANE_PROGRESSION; B3/D8.11 per-claim riskScore/riskTier from STATUS_REASON; CLAIMSCrud+DENIALSCrud+PRACTICESCrud+ENCOUNTERSCrud+CHARGE_REVIEW_QUEUECrud+APPOINTMENTSCrud+PORTAL_USERSCrud+PORTAL_PATIENT_ESTABLISHMENT_REQUESTSCrud+CLINICAL_TASKSCrud; org-scoped; returns {workItems, laneCounts, entityScope, generatedAt}) | `wbRiskTier` | Risk Tier (critical/high/medium/low; claim entity only; read-only) | `text` |  |  |  |

## Therapy

### OT Evaluation — `occupational_therapy_eval_cf`

Screen: 1 page(s) · 3 section(s) · 17 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Occupational Therapy Evaluation | Patient & Referral | `patientId` | Patient | `typeahead` | Y |  |  |
| Occupational Therapy Evaluation | Patient & Referral | `evalDate` | Evaluation Date | `date` | Y |  |  |
| Occupational Therapy Evaluation | Patient & Referral | `therapist` | OT / COTA | `typeahead` | Y |  |  |
| Occupational Therapy Evaluation | Patient & Referral | `referringProvider` | Referring Provider | `typeahead` | Y |  |  |
| Occupational Therapy Evaluation | Patient & Referral | `referralDiagnosis` | Referral Diagnosis | `text` | Y |  |  |
| Occupational Therapy Evaluation | Patient & Referral | `referralReason` | Referral Reason | `select` | Y |  |  |
| Occupational Therapy Evaluation | ADL / IADL Assessment | `fedDressing` | Dressing | `select` | Y |  |  |
| Occupational Therapy Evaluation | ADL / IADL Assessment | `fedBathing` | Bathing / Hygiene | `select` | Y |  |  |
| Occupational Therapy Evaluation | ADL / IADL Assessment | `fedToileting` | Toileting | `select` | Y |  |  |
| Occupational Therapy Evaluation | ADL / IADL Assessment | `fedFeeding` | Feeding / Eating | `select` | Y |  |  |
| Occupational Therapy Evaluation | ADL / IADL Assessment | `fedMealPrep` | Meal Preparation (IADL) | `select` | Y |  |  |
| Occupational Therapy Evaluation | ADL / IADL Assessment | `fedMedMgmt` | Medication Management (IADL) | `select` | Y |  |  |
| Occupational Therapy Evaluation | ADL / IADL Assessment | `adlNarrative` | ADL/IADL Narrative | `textarea` | Y |  |  |
| Occupational Therapy Evaluation | Goals & Plan | `stGoals` | Short-Term Goals (4 weeks) | `textarea` | Y |  |  |
| Occupational Therapy Evaluation | Goals & Plan | `ltGoals` | Long-Term Goals (12 weeks) | `textarea` | Y |  |  |
| Occupational Therapy Evaluation | Goals & Plan | `frequency` | Treatment Frequency | `select` | Y |  |  |
| Occupational Therapy Evaluation | Goals & Plan | `equipment` | Adaptive Equipment Recommended | `textarea` |  |  |  |

### Physical Therapy Visit — `physical_therapy_visit_cf`

Screen: 1 page(s) · 4 section(s) · 15 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Physical Therapy Visit Note | Patient & Visit | `patientId` | Patient | `typeahead` | Y |  |  |
| Physical Therapy Visit Note | Patient & Visit | `visitDate` | Visit Date | `date` | Y |  |  |
| Physical Therapy Visit Note | Patient & Visit | `therapist` | PT / PTA | `typeahead` | Y |  |  |
| Physical Therapy Visit Note | Patient & Visit | `visitNumber` | Visit Number (this episode) | `number` |  |  |  |
| Physical Therapy Visit Note | Patient & Visit | `visitType` | Visit Type | `select` | Y |  |  |
| Physical Therapy Visit Note | Patient & Visit | `diagnosis` | Referring Diagnosis | `text` | Y |  |  |
| Physical Therapy Visit Note | Subjective | `painScore` | Pain NRS (0-10) | `select` | Y |  |  |
| Physical Therapy Visit Note | Subjective | `subjectiveReport` | Patient Report | `textarea` | Y |  |  |
| Physical Therapy Visit Note | Objective | `rom` | ROM / Measurements | `textarea` | Y |  |  |
| Physical Therapy Visit Note | Objective | `functionalMeasures` | Functional Measures / Tests | `textarea` | Y |  |  |
| Physical Therapy Visit Note | Treatment & Plan | `interventions` | Interventions Today | `textarea` | Y |  |  |
| Physical Therapy Visit Note | Treatment & Plan | `hep` | Home Exercise Program (HEP) | `textarea` | Y |  |  |
| Physical Therapy Visit Note | Treatment & Plan | `ptGoalsProgress` | Goal Progress | `select` | Y |  |  |
| Physical Therapy Visit Note | Treatment & Plan | `nextVisit` | Next Session | `date` |  |  |  |
| Physical Therapy Visit Note | Treatment & Plan | `remaining` | Sessions Remaining (authorized) | `number` |  |  |  |

### SLP Evaluation — `speech_therapy_eval_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Speech-Language Pathology Evaluation | Patient & Referral | `patientId` | Patient | `typeahead` | Y |  |  |
| Speech-Language Pathology Evaluation | Patient & Referral | `evalDate` | Evaluation Date | `date` | Y |  |  |
| Speech-Language Pathology Evaluation | Patient & Referral | `slp` | SLP / SLPA | `typeahead` | Y |  |  |
| Speech-Language Pathology Evaluation | Patient & Referral | `referralDx` | Referral Diagnosis | `text` | Y |  |  |
| Speech-Language Pathology Evaluation | Patient & Referral | `areaOfConcern` | Primary Area of Concern | `select` | Y |  |  |
| Speech-Language Pathology Evaluation | Swallowing Assessment (if applicable) | `dysphagiaPresent` | Dysphagia concern present | `checkbox` |  |  |  |
| Speech-Language Pathology Evaluation | Swallowing Assessment (if applicable) | `clinicalSwallow` | Clinical Swallowing Evaluation Result | `select` |  |  |  |
| Speech-Language Pathology Evaluation | Swallowing Assessment (if applicable) | `iddsiLevel` | IDDSI Diet Texture Level Recommended | `select` |  |  |  |
| Speech-Language Pathology Evaluation | Language / Speech Assessment | `expressiveLanguage` | Expressive Language | `select` |  |  |  |
| Speech-Language Pathology Evaluation | Language / Speech Assessment | `receptiveLanguage` | Receptive Language / Comprehension | `select` |  |  |  |
| Speech-Language Pathology Evaluation | Language / Speech Assessment | `speechIntelligibility` | Speech Intelligibility | `select` |  |  |  |
| Speech-Language Pathology Evaluation | Language / Speech Assessment | `findingsNarrative` | Clinical Findings Narrative | `textarea` | Y |  |  |
| Speech-Language Pathology Evaluation | Language / Speech Assessment | `slpGoals` | Treatment Goals | `textarea` | Y |  |  |
| Speech-Language Pathology Evaluation | Language / Speech Assessment | `slpFrequency` | Treatment Frequency | `select` | Y |  |  |

## Administration

### Staff Credentials — `staff_credentials_cf`

Screen: 1 page(s) · 5 section(s) · 23 field(s) · UI LIVE · DB BUILT

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Credential | Staff Member | `staffId` | Staff ID | `text` | Y |  |  |
| Credential | Staff Member | `staffName` | Staff Name | `text` |  |  |  |
| Credential | Staff Member | `staffRole` | Role / Title | `text` |  |  |  |
| Credential | Credential Details | `credentialType` | Type | `select` | Y |  |  |
| Credential | Credential Details | `credentialName` | Credential Name | `text` | Y |  |  |
| Credential | Credential Details | `credentialNumber` | License / Certificate Number | `text` |  |  |  |
| Credential | Credential Details | `issuingAuthority` | Issuing Authority | `text` |  |  |  |
| Credential | Credential Details | `issuingState` | State | `text` |  |  |  |
| Credential | Credential Details | `npi` | NPI | `text` |  |  |  |
| Credential | Dates | `issuedDate` | Issued Date | `date` |  |  |  |
| Credential | Dates | `effectiveDate` | Effective Date | `date` |  |  |  |
| Credential | Dates | `expirationDate` | Expiration Date | `date` |  |  |  |
| Credential | Dates | `renewalReminderDays` | Reminder Days Before Expiry | `number` |  |  |  |
| Credential | DEA / CDS Details | `cdsNumber` | CDS Number | `text` |  |  |  |
| Credential | DEA / CDS Details | `deaSchedule` | DEA Schedule | `text` |  |  |  |
| Credential | DEA / CDS Details | `primaryState` | Primary State Registration | `checkbox` |  |  |  |
| Credential | Verification | `verifiedBy` | Verified By | `text` |  |  |  |
| Credential | Verification | `verifiedDate` | Verified Date | `date` |  |  |  |
| Credential | Verification | `status` | Status | `select` |  |  |  |
| Credential | Verification | `documentRef` | Document Reference | `text` |  |  |  |
| Credential | Verification | `specialties` | Specialties | `text` |  |  |  |
| Credential | Verification | `restrictions` | Restrictions | `text` |  |  |  |
| Credential | Verification | `notes` | Notes | `textarea` |  |  |  |

### Staff Scheduling — `staff_scheduling_cf`

Screen: 1 page(s) · 1 section(s) · 11 field(s) · UI LIVE · DB BUILT

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Shift | Shift | `staffId` | Staff ID | `text` | Y |  |  |
| Shift | Shift | `staffName` | Staff Name | `text` |  |  |  |
| Shift | Shift | `staffRole` | Role | `text` |  |  |  |
| Shift | Shift | `shiftDate` | Shift Date | `date` | Y |  |  |
| Shift | Shift | `shiftType` | Shift Type | `select` |  |  |  |
| Shift | Shift | `startTime` | Start Time | `text` |  |  |  |
| Shift | Shift | `endTime` | End Time | `text` |  |  |  |
| Shift | Shift | `locationId` | Location ID | `text` |  |  |  |
| Shift | Shift | `locationName` | Location Name | `text` |  |  |  |
| Shift | Shift | `status` | Status | `select` |  |  |  |
| Shift | Shift | `notes` | Notes | `text` |  |  |  |

## Anesthesia

### Post-Op / PACU Note — `anesthesia_postop_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Post-Operative / PACU Note | Procedure Completed | `procedure_performed` | Procedure Performed | `text` |  |  |  |
| Post-Operative / PACU Note | Procedure Completed | `anesthesia_type_used` | Anesthesia Used | `select` |  |  |  |
| Post-Operative / PACU Note | Procedure Completed | `duration_anesthesia` | Anesthesia Duration (minutes) | `number` |  |  |  |
| Post-Operative / PACU Note | Procedure Completed | `blood_loss` | Estimated Blood Loss (mL) | `number` |  |  |  |
| Post-Operative / PACU Note | Procedure Completed | `fluids_given` | Fluids Administered (type and volume mL) | `text` |  |  |  |
| Post-Operative / PACU Note | PACU Assessment | `aldrete_score` | Aldrete Score (0-10 — ≥9 = discharge eligible from PACU: activity 2, resp 2, circulation 2, consciousness 2, SpO2 2) | `number` |  |  |  |
| Post-Operative / PACU Note | PACU Assessment | `pain_pacu` | Pain Score in PACU (0-10) | `number` |  |  |  |
| Post-Operative / PACU Note | PACU Assessment | `nausea_vomiting` | PONV (post-op nausea / vomiting) occurred (treated with ondansetron / promethazine / scopolamine) | `checkbox` |  |  |  |
| Post-Operative / PACU Note | PACU Assessment | `spo2_pacu` | SpO2 in PACU (%) | `number` |  |  |  |
| Post-Operative / PACU Note | PACU Assessment | `temperature` | Temperature on Arrival to PACU (°C — hypothermia <36°C: warming measures) | `number` |  |  |  |
| Post-Operative / PACU Note | Intra/Post-Op Complications | `complications_noted` | Complications | `select` |  |  |  |
| Post-Operative / PACU Note | Intra/Post-Op Complications | `disposition` | Disposition | `select` |  |  |  |
| Post-Operative / PACU Note | Intra/Post-Op Complications | `notes` | Post-Operative Notes and Instructions | `textarea` |  |  |  |

### Pre-Op Assessment — `anesthesia_preop_cf`

Screen: 1 page(s) · 5 section(s) · 19 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pre-Operative Anesthesia Assessment | Surgical Procedure | `planned_procedure` | Planned Procedure and Surgeon | `text` |  |  |  |
| Pre-Operative Anesthesia Assessment | Surgical Procedure | `surgery_date` | Surgery Date | `date` |  |  |  |
| Pre-Operative Anesthesia Assessment | Surgical Procedure | `urgency` | Urgency | `select` |  |  |  |
| Pre-Operative Anesthesia Assessment | Surgical Procedure | `anesthesia_type` | Planned Anesthesia | `select` |  |  |  |
| Pre-Operative Anesthesia Assessment | ASA Physical Status | `asa_class` | ASA Classification | `select` |  |  |  |
| Pre-Operative Anesthesia Assessment | ASA Physical Status | `mets` | Functional Capacity (METs) | `select` |  |  |  |
| Pre-Operative Anesthesia Assessment | Airway Assessment | `mallampati` | Mallampati Class | `select` |  |  |  |
| Pre-Operative Anesthesia Assessment | Airway Assessment | `mouth_opening` | Mouth Opening (cm — <3 cm = difficult laryngoscopy) | `number` |  |  |  |
| Pre-Operative Anesthesia Assessment | Airway Assessment | `thyromental_distance` | Thyromental Distance (cm — <6 cm = difficult intubation) | `number` |  |  |  |
| Pre-Operative Anesthesia Assessment | Airway Assessment | `neck_mobility` | Neck Mobility | `select` |  |  |  |
| Pre-Operative Anesthesia Assessment | Airway Assessment | `prior_difficult_airway` | History of difficult intubation (review anesthesia records; have video laryngoscope, GlideScope, FOB available) | `checkbox` |  |  |  |
| Pre-Operative Anesthesia Assessment | Medical History and Medications | `cardiac_risk` | Cardiac History (CAD, CHF, valvular disease, arrhythmias — stents, pacemaker, ICD) | `textarea` |  |  |  |
| Pre-Operative Anesthesia Assessment | Medical History and Medications | `pulmonary_risk` | Pulmonary History (COPD, OSA, asthma — CPAP use, recent exacerbation) | `textarea` |  |  |  |
| Pre-Operative Anesthesia Assessment | Medical History and Medications | `medications_to_hold` | Medications to Hold Pre-Op (date/time: ACEi/ARBs day of surgery, anticoagulants per bridge protocol, antidiabetics) | `textarea` |  |  |  |
| Pre-Operative Anesthesia Assessment | Medical History and Medications | `last_meal` | Last Meal / NPO Status (ASA: 8h solids, 6h light meal, 2h clear liquids for GA) | `text` |  |  |  |
| Pre-Operative Anesthesia Assessment | Medical History and Medications | `allergies` | Allergies (especially latex, antibiotics, contrast, anesthetic agents) | `textarea` |  |  |  |
| Pre-Operative Anesthesia Assessment | Anesthesia Plan | `anesthesia_plan` | Anesthesia Plan (induction, maintenance, monitoring, regional adjuncts, anticipated difficult airway plan) | `textarea` |  |  |  |
| Pre-Operative Anesthesia Assessment | Anesthesia Plan | `antiemetic_prophylaxis` | PONV (post-op nausea/vomiting) prophylaxis planned (Apfel score ≥2: ondansetron + dexamethasone + scopolamine; TIVA consideration) | `checkbox` |  |  |  |
| Pre-Operative Anesthesia Assessment | Anesthesia Plan | `preop_orders` | Pre-Op Orders Placed (IV access, monitoring, pre-med) | `textarea` |  |  |  |

## Cardiology / Internal Medicine

### Hyperlipidemia Management — `hyperlipidemia_management_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hyperlipidemia / Dyslipidemia Management Visit | Patient & Risk Stratification | `patientId` | Patient | `typeahead` | Y |  |  |
| Hyperlipidemia / Dyslipidemia Management Visit | Patient & Risk Stratification | `visitDate` | Visit Date | `date` | Y |  |  |
| Hyperlipidemia / Dyslipidemia Management Visit | Patient & Risk Stratification | `provider` | Provider | `typeahead` | Y |  |  |
| Hyperlipidemia / Dyslipidemia Management Visit | Patient & Risk Stratification | `riskCategory` | ASCVD Risk Category (ACC/AHA 2019) | `select` | Y |  |  |
| Hyperlipidemia / Dyslipidemia Management Visit | Patient & Risk Stratification | `ascvdRisk` | 10-Year ASCVD Risk Estimate (Pooled Cohort Equation, %) | `number` |  |  |  |
| Hyperlipidemia / Dyslipidemia Management Visit | Patient & Risk Stratification | `cac` | Coronary Artery Calcium (CAC) Score (if obtained) | `text` |  |  |  |
| Hyperlipidemia / Dyslipidemia Management Visit | Lipid Panel & Labs | `lipidPanel` | Current Fasting Lipid Panel | `textarea` | Y |  |  |
| Hyperlipidemia / Dyslipidemia Management Visit | Lipid Panel & Labs | `priorLipids` | Lipid Trend on Current Therapy | `textarea` |  |  |  |
| Hyperlipidemia / Dyslipidemia Management Visit | Treatment Optimization Plan | `statinIntolerance` | Statin Tolerance Assessment | `textarea` | Y |  |  |
| Hyperlipidemia / Dyslipidemia Management Visit | Treatment Optimization Plan | `plan` | Assessment & Plan | `textarea` | Y |  |  |

### Hypertension Management — `hypertension_management_cf`

Screen: 1 page(s) · 3 section(s) · 11 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hypertension Management Visit | Patient & BP Assessment | `patientId` | Patient | `typeahead` | Y |  |  |
| Hypertension Management Visit | Patient & BP Assessment | `visitDate` | Visit Date | `date` | Y |  |  |
| Hypertension Management Visit | Patient & BP Assessment | `provider` | Provider | `typeahead` | Y |  |  |
| Hypertension Management Visit | Patient & BP Assessment | `bpRight` | BP Right Arm (mmHg) | `text` | Y |  |  |
| Hypertension Management Visit | Patient & BP Assessment | `bpLeft` | BP Left Arm (mmHg) | `text` |  |  |  |
| Hypertension Management Visit | Patient & BP Assessment | `bpStanding` | BP Standing at 1 min (orthostatic) | `text` |  |  |  |
| Hypertension Management Visit | Patient & BP Assessment | `heartRate` | Heart Rate (bpm) | `number` |  |  |  |
| Hypertension Management Visit | Patient & BP Assessment | `htnClassification` | BP Classification (JNC 8 / ACC/AHA 2017) | `select` | Y |  |  |
| Hypertension Management Visit | Target Organ Assessment | `secondaryCauses` | Secondary Hypertension Screening | `textarea` | Y |  |  |
| Hypertension Management Visit | Target Organ Assessment | `endOrganDamage` | End-Organ Damage Assessment | `textarea` | Y |  |  |
| Hypertension Management Visit | Treatment Plan | `plan` | Assessment & Antihypertensive Plan | `textarea` | Y |  |  |

## GYN Oncology

### Endometrial Cancer Follow-Up — `endometrial_cancer_followup_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Endometrial Cancer Surveillance Visit | Patient & Cancer History | `patientId` | Patient | `typeahead` | Y |  |  |
| Endometrial Cancer Surveillance Visit | Patient & Cancer History | `visitDate` | Visit Date | `date` | Y |  |  |
| Endometrial Cancer Surveillance Visit | Patient & Cancer History | `provider` | GYN Oncologist | `typeahead` | Y |  |  |
| Endometrial Cancer Surveillance Visit | Patient & Cancer History | `histology` | Endometrial Cancer Histology | `select` | Y |  |  |
| Endometrial Cancer Surveillance Visit | Patient & Cancer History | `figo` | FIGO Stage at Diagnosis | `select` | Y |  |  |
| Endometrial Cancer Surveillance Visit | Surveillance Assessment | `recurrenceScreening` | Symptom Review & Physical Exam | `textarea` | Y |  |  |
| Endometrial Cancer Surveillance Visit | Surveillance Assessment | `labs` | Tumor Markers & Labs | `textarea` | Y |  |  |
| Endometrial Cancer Surveillance Visit | Late Effects & Surveillance Plan | `lateEffects` | Treatment Late Effects Management | `textarea` | Y |  |  |
| Endometrial Cancer Surveillance Visit | Late Effects & Surveillance Plan | `plan` | Assessment & Surveillance Plan | `textarea` | Y |  |  |
