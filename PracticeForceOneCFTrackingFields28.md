# CF Tracking — Field-Level Detail (part 28 of 41)

Companion to [PracticeForceOneCFTracking](PracticeForceOneCFTracking). Domains in this part: **RCM**, **Allergy and Immunology**, **Urology**, **Geriatrics**.

Every field of every published CF definition in these domains, exactly as the runtime renders it (read live from `/api/form-configurations`). `bind` is the write target when the definition overrides the field id.

## RCM

### Rules Catalog — `RULES`

Screen: 1 page(s) · 1 section(s) · 8 field(s) · UI LIVE · DB BUILT · tables `PAYERS_MASTER`, `PAYER_RULES`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Claim Rule | Rule (MUE/NCCI/Payer/Timely-Filing/Modifier) | `rulId` | Rule ID (read-only) | `text` |  |  |  |
| Claim Rule | Rule (MUE/NCCI/Payer/Timely-Filing/Modifier) | `rulType` | Rule Type (mue/ncci/payer/timely-filing/modifiers) | `text` |  |  |  |
| Claim Rule | Rule (MUE/NCCI/Payer/Timely-Filing/Modifier) | `rulCptCode` | CPT / HCPCS Code | `text` |  |  |  |
| Claim Rule | Rule (MUE/NCCI/Payer/Timely-Filing/Modifier) | `rulDescription` | Rule Description | `textarea` |  |  |  |
| Claim Rule | Rule (MUE/NCCI/Payer/Timely-Filing/Modifier) | `rulMaxUnits` | Max Units Allowed (MUE) | `text` |  |  |  |
| Claim Rule | Rule (MUE/NCCI/Payer/Timely-Filing/Modifier) | `rulDays` | Timely Filing Days (timely-filing) | `text` |  |  |  |
| Claim Rule | Rule (MUE/NCCI/Payer/Timely-Filing/Modifier) | `rulPayerId` | Payer ID (payer-specific rules) | `text` |  |  |  |
| Claim Rule | Rule (MUE/NCCI/Payer/Timely-Filing/Modifier) | `rulEffectiveDate` | Effective Date (YYYY-MM-DD) | `text` |  |  |  |

### Scheduled Reports — `SCHEDULED_REPORTS`

Screen: 1 page(s) · 1 section(s) · 11 field(s) · UI LIVE · DB BUILT · tables `PRACTICES`, `SCHEDULED_REPORTS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Scheduled Report | Scheduled Report (REPORTS_EXPORT RBAC for writes) | `schId` | Schedule ID (read-only) | `text` |  |  |  |
| Scheduled Report | Scheduled Report (REPORTS_EXPORT RBAC for writes) | `schName` | Schedule Name (required) | `text` | Y |  |  |
| Scheduled Report | Scheduled Report (REPORTS_EXPORT RBAC for writes) | `schReportType` | Report Type (required) | `text` | Y |  |  |
| Scheduled Report | Scheduled Report (REPORTS_EXPORT RBAC for writes) | `schPracticeId` | Practice ID (required) | `text` | Y |  |  |
| Scheduled Report | Scheduled Report (REPORTS_EXPORT RBAC for writes) | `schCronExpression` | Cron Expression (e.g. 0 8 * * 1 = Mon 8am) | `text` |  |  |  |
| Scheduled Report | Scheduled Report (REPORTS_EXPORT RBAC for writes) | `schFrequency` | Frequency (daily/weekly/monthly) | `text` |  |  |  |
| Scheduled Report | Scheduled Report (REPORTS_EXPORT RBAC for writes) | `schEmailRecipients` | Email Recipients (comma-separated) | `text` |  |  |  |
| Scheduled Report | Scheduled Report (REPORTS_EXPORT RBAC for writes) | `schFileFormat` | File Format (pdf/csv/xlsx) | `text` |  |  |  |
| Scheduled Report | Scheduled Report (REPORTS_EXPORT RBAC for writes) | `schIsActive` | Is Active | `checkbox` |  |  |  |
| Scheduled Report | Scheduled Report (REPORTS_EXPORT RBAC for writes) | `schLastRunAt` | Last Run At (read-only) | `text` |  |  |  |
| Scheduled Report | Scheduled Report (REPORTS_EXPORT RBAC for writes) | `schNextRunAt` | Next Run At (read-only) | `text` |  |  |  |

### Sliding Fee Schedules — `SLIDING_FEE_SCHEDULES`

Screen: 1 page(s) · 1 section(s) · 7 field(s) · UI LIVE · DB BUILT · tables `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Sliding Fee Schedule | Sliding Fee Schedule (ECW-BI-22; SlidingFeeRoutes; FQHC/safety-net FPL-based discount; sliding_fee_schedules + sliding_fee_tiers tables; GET/POST/PUT/DELETE /{id}/tiers for FPL tier management; POST /evaluate returns applicable tier for patient income+family-size; org+practice-scoped) | `sfsId` | Schedule ID (read-only UUID) | `text` |  |  |  |
| Sliding Fee Schedule | Sliding Fee Schedule (ECW-BI-22; SlidingFeeRoutes; FQHC/safety-net FPL-based discount; sliding_fee_schedules + sliding_fee_tiers tables; GET/POST/PUT/DELETE /{id}/tiers for FPL tier management; POST /evaluate returns applicable tier for patient income+family-size; org+practice-scoped) | `sfsName` | Schedule Name (required; max 120 chars) | `text` | Y |  |  |
| Sliding Fee Schedule | Sliding Fee Schedule (ECW-BI-22; SlidingFeeRoutes; FQHC/safety-net FPL-based discount; sliding_fee_schedules + sliding_fee_tiers tables; GET/POST/PUT/DELETE /{id}/tiers for FPL tier management; POST /evaluate returns applicable tier for patient income+family-size; org+practice-scoped) | `sfsDescription` | Description (optional) | `textarea` |  |  |  |
| Sliding Fee Schedule | Sliding Fee Schedule (ECW-BI-22; SlidingFeeRoutes; FQHC/safety-net FPL-based discount; sliding_fee_schedules + sliding_fee_tiers tables; GET/POST/PUT/DELETE /{id}/tiers for FPL tier management; POST /evaluate returns applicable tier for patient income+family-size; org+practice-scoped) | `sfsFplYear` | FPL Year (optional; Federal Poverty Level poverty year; e.g. 2025) | `text` |  |  |  |
| Sliding Fee Schedule | Sliding Fee Schedule (ECW-BI-22; SlidingFeeRoutes; FQHC/safety-net FPL-based discount; sliding_fee_schedules + sliding_fee_tiers tables; GET/POST/PUT/DELETE /{id}/tiers for FPL tier management; POST /evaluate returns applicable tier for patient income+family-size; org+practice-scoped) | `sfsEffectiveDate` | Effective Date (YYYY-MM-DD; optional) | `text` |  |  |  |
| Sliding Fee Schedule | Sliding Fee Schedule (ECW-BI-22; SlidingFeeRoutes; FQHC/safety-net FPL-based discount; sliding_fee_schedules + sliding_fee_tiers tables; GET/POST/PUT/DELETE /{id}/tiers for FPL tier management; POST /evaluate returns applicable tier for patient income+family-size; org+practice-scoped) | `sfsEndDate` | End Date (YYYY-MM-DD; optional) | `text` |  |  |  |
| Sliding Fee Schedule | Sliding Fee Schedule (ECW-BI-22; SlidingFeeRoutes; FQHC/safety-net FPL-based discount; sliding_fee_schedules + sliding_fee_tiers tables; GET/POST/PUT/DELETE /{id}/tiers for FPL tier management; POST /evaluate returns applicable tier for patient income+family-size; org+practice-scoped) | `sfsIsDefault` | Is Default (true/false; used when no explicit schedule assigned to patient) | `checkbox` |  |  |  |

## Allergy and Immunology

### Allergic Rhinitis Asthma — `allergy_allergic_asthma_rhinitis_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Allergic Rhinitis and Asthma — Allergen Testing, Pharmacotherapy, and Immunotherapy | Allergic Rhinitis Classification, Diagnosis, and Triggers | `ar_f1` | Allergic Rhinitis Evaluation: EPIDEMIOLOGY (400 MILLION WORLDWIDE; 20-30 pct US ADULTS; ATOPIC MARCH CONNECTION; CLASSIFICATION ARIA GUIDELINES (INTERMITTENT: UNDER 4 DAYS/WEEK Or UNDER 4 WEEKS; PERSISTENT: OVER 4 DAYS/WEEK And OVER 4 WEEKS; MILD: NORMAL SLEEP ACTIVITIES WORK; MODERATE-SEVERE: ABNORMAL SLEEP ACTIVITIES; SEASONAL PERENNIAL DISTINCTION LESS USEFUL; ALLERGEN TRIGGERS (SEASONAL: TREE POLLEN SPRING; GRASS POLLEN SPRING SUMMER; RAGWEED FALL; ALTERNARIA CLADOSPORIUM MOLD; PERENNIAL: HOUSE DUST MITE MOST COMMON WORLDWIDE; CAT DOG PET DANDER; COCKROACH; ASPERGILLUS INDOOR MOLD; OCCUPATIONAL ALLERGENS; SYMPTOMS (NASAL: CONGESTION RHINORRHEA PRURITUS SNEEZING; OCULAR: PRURITUS TEARING INJECTION ALLERGIC CONJUNCTIVITIS; SYMPTOMS WORSE ON EXPOSURE; BETTER INDOORS WHEN POLLEN IF OUTDOOR ALLERGIC; COMORBIDITIES (ASTHMA: UNITED AIRWAY DISEASE 40 pct RHINITIS HAVE ASTHMA; CHRONIC SINUSITIS: INFLAMMATORY MUCOSAL; NASAL POLYPS ASPIRIN EXACERBATED RESPIRATORY DISEASE AERD SAMTER TRIAD; EOSINOPHILIC ESOPHAGITIS; SLEEP DISORDERED BREATHING CONGESTION; DIAGNOSIS (SKIN PRICK TESTING GOLD STANDARD: ALLERGEN-SPECIFIC IgE EVALUATION; INTRADERMAL TESTING MORE SENSITIVE; SPECIFIC IgE SERUM CORRELATION; NASAL SMEAR EOSINOPHILS: SUPPORTS ALLERGIC; PHYSICAL: PALE BOGGY TURBINATES; ALLERGIC SHINERS; DENNIE-MORGAN LINES; NASAL CREASE TRANSVERSE ALLERGIC SALUTE) | `text` |  |  |  |
| Allergic Rhinitis and Asthma — Allergen Testing, Pharmacotherapy, and Immunotherapy | Allergic Rhinitis Classification, Diagnosis, and Triggers | `ar_f2` | Pharmacotherapy and Allergen Immunotherapy | `select` |  |  |  |

### Anaphylaxis — `allergy_immunology_anaphylaxis_cf`

Screen: 1 page(s) · 2 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Anaphylaxis and Allergic Reaction Assessment | Trigger and Clinical Presentation | `trigger` | Suspected Trigger | `select` |  |  |  |
| Anaphylaxis and Allergic Reaction Assessment | Trigger and Clinical Presentation | `grade` | Severity Grade (WAO classification) | `select` |  |  |  |
| Anaphylaxis and Allergic Reaction Assessment | Acute Treatment and Discharge Plan | `epinephrine_given` | Epinephrine Given | `select` |  |  |  |
| Anaphylaxis and Allergic Reaction Assessment | Acute Treatment and Discharge Plan | `observation` | Observation Duration | `select` |  |  |  |
| Anaphylaxis and Allergic Reaction Assessment | Acute Treatment and Discharge Plan | `discharge_plan` | Discharge Plan (EpiPen 0.3 mg × 2; administration training; anaphylaxis action plan; Medic Alert bracelet; follow-up allergy/immunology within 1-4 weeks; trigger avoidance counseling) | `textarea` |  |  |  |

### Anaphylaxis — `allergy_anaphylaxis_cf`

Screen: 1 page(s) · 3 section(s) · 20 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Anaphylaxis Evaluation and Management | Anaphylaxis Episode Details | `ana_trigger` | Identified Trigger | `select` |  |  |  |
| Anaphylaxis Evaluation and Management | Anaphylaxis Episode Details | `ana_onset` | Time from Trigger to Symptoms | `select` |  |  |  |
| Anaphylaxis Evaluation and Management | Anaphylaxis Episode Details | `ana_severity` | Anaphylaxis Severity Grade | `select` |  |  |  |
| Anaphylaxis Evaluation and Management | Anaphylaxis Episode Details | `ana_symptoms` | Presenting Symptoms (urticaria, angioedema, wheezing, hypotension, vomiting, syncope, LOC) | `textarea` |  |  |  |
| Anaphylaxis Evaluation and Management | Anaphylaxis Episode Details | `ana_epinephrine_given` | Epinephrine Administered | `select` |  |  |  |
| Anaphylaxis Evaluation and Management | Anaphylaxis Episode Details | `ana_biphasic_risk` | Biphasic Reaction Risk Assessment | `select` |  |  |  |
| Anaphylaxis Evaluation and Management | Diagnostic Workup | `ana_tryptase` | Serum Tryptase (draw within 1-3 hours of event, mcg/L) | `text` |  |  |  |
| Anaphylaxis Evaluation and Management | Diagnostic Workup | `ana_tryptase_baseline` | Baseline Serum Tryptase (4+ hours after resolution, mcg/L) | `text` |  |  |  |
| Anaphylaxis Evaluation and Management | Diagnostic Workup | `ana_tryptase_elevated` | Tryptase Elevation Interpretation | `select` |  |  |  |
| Anaphylaxis Evaluation and Management | Diagnostic Workup | `ana_specific_ige_testing` | Specific IgE Testing (if trigger unclear - include allergens tested and results) | `textarea` |  |  |  |
| Anaphylaxis Evaluation and Management | Diagnostic Workup | `ana_mastocytosis_workup` | Mastocytosis/MCAS Evaluation | `select` |  |  |  |
| Anaphylaxis Evaluation and Management | Ongoing Management and Prevention | `ana_epinephrine_rx` | Epinephrine Auto-Injector Prescription | `select` |  |  |  |
| Anaphylaxis Evaluation and Management | Ongoing Management and Prevention | `ana_action_plan` | Anaphylaxis Emergency Action Plan | `select` |  |  |  |
| Anaphylaxis Evaluation and Management | Ongoing Management and Prevention | `ana_medic_alert` | Medical Alert Identification | `select` |  |  |  |
| Anaphylaxis Evaluation and Management | Ongoing Management and Prevention | `ana_venom_immunotherapy` | Venom Immunotherapy (VIT) - for hymenoptera anaphylaxis | `select` |  |  |  |
| Anaphylaxis Evaluation and Management | Ongoing Management and Prevention | `ana_drug_desensitization` | Drug Desensitization | `select` |  |  |  |
| Anaphylaxis Evaluation and Management | Ongoing Management and Prevention | `ana_cofactor_avoidance` | Cofactor Avoidance (EIAE) | `select` |  |  |  |
| Anaphylaxis Evaluation and Management | Ongoing Management and Prevention | `ana_antihistamine_scheduled` | Scheduled Antihistamines (idiopathic or MCAS) | `select` |  |  |  |
| Anaphylaxis Evaluation and Management | Ongoing Management and Prevention | `ana_follow_up` | Follow-Up Plan | `select` |  |  |  |
| Anaphylaxis Evaluation and Management | Ongoing Management and Prevention | `ana_notes` | Additional Notes | `textarea` |  |  |  |

### Angioedema — `angioedema_evaluation_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Angioedema Evaluation | Angioedema Characterization | `angioedema_type` | Type (by mechanism) | `select` |  |  |  |
| Angioedema Evaluation | Angioedema Characterization | `location` | Location of Swelling | `select` |  |  |  |
| Angioedema Evaluation | Angioedema Characterization | `airway_involvement` | Laryngeal / airway involvement (life-threatening — manage urgently) | `checkbox` |  |  |  |
| Angioedema Evaluation | Angioedema Characterization | `urticaria_concurrent` | Concurrent urticaria present | `checkbox` |  |  |  |
| Angioedema Evaluation | Laboratory Workup | `c4_level` | Complement C4 (mg/dL) | `number` |  |  |  |
| Angioedema Evaluation | Laboratory Workup | `c1_inh_level` | C1-Inhibitor Level (%) | `number` |  |  |  |
| Angioedema Evaluation | Laboratory Workup | `c1_inh_function` | C1-Inhibitor Function (%) | `number` |  |  |  |
| Angioedema Evaluation | Laboratory Workup | `c1q` | C1q Level (mg/dL) | `number` |  |  |  |
| Angioedema Evaluation | Acute and Long-Term Management | `ace_stopped` | ACE inhibitor stopped (if implicated — do not switch to ARB for HAE) | `checkbox` |  |  |  |
| Angioedema Evaluation | Acute and Long-Term Management | `hae_acute_tx` | HAE Acute Treatment (if HAE) | `select` |  |  |  |
| Angioedema Evaluation | Acute and Long-Term Management | `hae_prophylaxis` | HAE Long-Term Prophylaxis | `select` |  |  |  |
| Angioedema Evaluation | Acute and Long-Term Management | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Drug Allergy — `allergy_drug_hypersensitivity_cf`

Screen: 1 page(s) · 3 section(s) · 20 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Drug Hypersensitivity Evaluation | Reported Reaction | `dh_implicated_drug` | Implicated Drug (generic name) | `text` |  |  |  |
| Drug Hypersensitivity Evaluation | Reported Reaction | `dh_drug_class` | Drug Class | `select` |  |  |  |
| Drug Hypersensitivity Evaluation | Reported Reaction | `dh_reaction_date` | Reaction Date (or year) | `date` |  |  |  |
| Drug Hypersensitivity Evaluation | Reported Reaction | `dh_latency` | Latency (time from drug to reaction onset) | `select` |  |  |  |
| Drug Hypersensitivity Evaluation | Reported Reaction | `dh_reaction_type` | Reaction Manifestation | `select` |  |  |  |
| Drug Hypersensitivity Evaluation | Reported Reaction | `dh_severity` | Reaction Severity | `select` |  |  |  |
| Drug Hypersensitivity Evaluation | Reported Reaction | `dh_hospitalized` | Hospitalization Required | `select` |  |  |  |
| Drug Hypersensitivity Evaluation | Reported Reaction | `dh_treatment_of_reaction` | Treatment of Reaction (epinephrine, antihistamines, steroids, supportive care) | `textarea` |  |  |  |
| Drug Hypersensitivity Evaluation | Allergy Evaluation | `dh_penicillin_skin_test` | Penicillin Skin Testing (if applicable) | `select` |  |  |  |
| Drug Hypersensitivity Evaluation | Allergy Evaluation | `dh_cross_reactivity` | Cross-Reactivity Assessment | `select` |  |  |  |
| Drug Hypersensitivity Evaluation | Allergy Evaluation | `dh_hla_testing` | Pharmacogenomic / HLA Testing | `select` |  |  |  |
| Drug Hypersensitivity Evaluation | Allergy Evaluation | `dh_scar_work_up` | SCAR (Severe Cutaneous Adverse Reaction) Workup | `select` |  |  |  |
| Drug Hypersensitivity Evaluation | Management and Drug Allergy Label | `dh_delabeling` | Drug Allergy De-labeling | `select` |  |  |  |
| Drug Hypersensitivity Evaluation | Management and Drug Allergy Label | `dh_graded_challenge_protocol` | Graded Challenge Protocol (if performed) | `select` |  |  |  |
| Drug Hypersensitivity Evaluation | Management and Drug Allergy Label | `dh_desensitization` | Drug Desensitization (if drug essential despite confirmed allergy) | `select` |  |  |  |
| Drug Hypersensitivity Evaluation | Management and Drug Allergy Label | `dh_alternative_prescribed` | Safe Alternative Drug Prescribed | `text` |  |  |  |
| Drug Hypersensitivity Evaluation | Management and Drug Allergy Label | `dh_avoidance_instructions` | Avoidance Instructions and Cross-Reactive Drug List | `textarea` |  |  |  |
| Drug Hypersensitivity Evaluation | Management and Drug Allergy Label | `dh_epipen` | Epinephrine Auto-Injector Prescribed | `select` |  |  |  |
| Drug Hypersensitivity Evaluation | Management and Drug Allergy Label | `dh_medic_alert` | Medical Alert Bracelet / ID | `select` |  |  |  |
| Drug Hypersensitivity Evaluation | Management and Drug Allergy Label | `dh_notes` | Additional Notes | `textarea` |  |  |  |

### Drug Allergy / Challenge — `allergy_immunology_drug_allergy_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Drug Allergy Evaluation and Challenge | Drug Allergy History | `reported_drug` | Reported Drug Allergy and Reaction (drug name, dose, indication, reaction type/symptoms, time to onset from exposure, treatment required, year) | `text` |  |  |  |
| Drug Allergy Evaluation and Challenge | Drug Allergy History | `reaction_phenotype` | Reaction Phenotype | `select` |  |  |  |
| Drug Allergy Evaluation and Challenge | Drug Challenge / Desensitization | `risk_stratification` | Risk Stratification for Challenge | `select` |  |  |  |
| Drug Allergy Evaluation and Challenge | Drug Challenge / Desensitization | `challenge_outcome` | Challenge / Desensitization Outcome | `select` |  |  |  |

### Drug Allergy Eval — `drug_allergy_evaluation_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Drug Allergy / ADR Evaluation | Reported Reaction History | `implicated_drug` | Implicated Drug (name + class) | `text` |  |  |  |
| Drug Allergy / ADR Evaluation | Reported Reaction History | `reaction_description` | Reaction Description (symptoms + timing) | `textarea` |  |  |  |
| Drug Allergy / ADR Evaluation | Reported Reaction History | `time_to_onset` | Time from Drug to Reaction | `select` |  |  |  |
| Drug Allergy / ADR Evaluation | Reported Reaction History | `anaphylaxis` | Anaphylaxis occurred (hypotension / airway) | `checkbox` |  |  |  |
| Drug Allergy / ADR Evaluation | Reported Reaction History | `drug_discontinued` | Drug was discontinued at reaction | `checkbox` |  |  |  |
| Drug Allergy / ADR Evaluation | Allergy Evaluation | `penicillin_spt` | Penicillin / Beta-lactam Skin Test (if indicated) | `select` |  |  |  |
| Drug Allergy / ADR Evaluation | Allergy Evaluation | `drug_challenge` | Drug Challenge / Graded Challenge | `select` |  |  |  |
| Drug Allergy / ADR Evaluation | Allergy Evaluation | `cross_reactivity` | Cross-Reactivity Analysis (alternative drug options) | `textarea` |  |  |  |
| Drug Allergy / ADR Evaluation | Resolution and Documentation | `allergy_confirmed` | Drug allergy confirmed — added to permanent medical record | `checkbox` |  |  |  |
| Drug Allergy / ADR Evaluation | Resolution and Documentation | `allergy_de_labeled` | Drug allergy de-labeled (low-risk — removed from allergy list) | `checkbox` |  |  |  |
| Drug Allergy / ADR Evaluation | Resolution and Documentation | `alternative_drug` | Alternative Drug Recommended | `text` |  |  |  |
| Drug Allergy / ADR Evaluation | Resolution and Documentation | `desensitization_planned` | Drug desensitization protocol planned (if no alternative) | `checkbox` |  |  |  |
| Drug Allergy / ADR Evaluation | Resolution and Documentation | `notes` | Assessment and Plan | `textarea` |  |  |  |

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

### Eosinophilic Disorders — `eosinophilic_disorders_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Eosinophilic Disorder Evaluation | Eosinophilia Classification | `eos_absolute` | Absolute Eosinophil Count (cells/μL) | `number` |  |  |  |
| Eosinophilic Disorder Evaluation | Eosinophilia Classification | `eos_severity` | Eosinophilia Severity | `select` |  |  |  |
| Eosinophilic Disorder Evaluation | Eosinophilia Classification | `disorder` | Primary Eosinophilic Disorder | `select` |  |  |  |
| Eosinophilic Disorder Evaluation | End-Organ Assessment | `cardiac_involvement` | Cardiac involvement (Löffler endocarditis — echo ordered) | `checkbox` |  |  |  |
| Eosinophilic Disorder Evaluation | End-Organ Assessment | `pulmonary_involvement` | Pulmonary involvement (PIE / Löffler syndrome) | `checkbox` |  |  |  |
| Eosinophilic Disorder Evaluation | End-Organ Assessment | `skin_involvement` | Skin involvement (urticaria / rash / angioedema) | `checkbox` |  |  |  |
| Eosinophilic Disorder Evaluation | End-Organ Assessment | `gi_involvement` | GI involvement (dysphagia / abdominal pain / diarrhea) | `checkbox` |  |  |  |
| Eosinophilic Disorder Evaluation | Treatment | `systemic_corticosteroid` | Systemic corticosteroids prescribed (if HES / end-organ) | `checkbox` |  |  |  |
| Eosinophilic Disorder Evaluation | Treatment | `biologic` | Biologic Therapy | `select` |  |  |  |
| Eosinophilic Disorder Evaluation | Treatment | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Food Allergy — `allergy_food_allergy_cf`

Screen: 1 page(s) · 3 section(s) · 22 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Food Allergy Evaluation | Food Allergens (FALCPA 9 Major Allergens) | `fa_peanut` | Peanut Allergy | `select` |  |  |  |
| Food Allergy Evaluation | Food Allergens (FALCPA 9 Major Allergens) | `fa_tree_nuts` | Tree Nut Allergy (specify: cashew, walnut, almond, pistachio, pecan, hazelnut) | `textarea` |  |  |  |
| Food Allergy Evaluation | Food Allergens (FALCPA 9 Major Allergens) | `fa_milk` | Cow Milk Allergy | `select` |  |  |  |
| Food Allergy Evaluation | Food Allergens (FALCPA 9 Major Allergens) | `fa_egg` | Egg Allergy | `select` |  |  |  |
| Food Allergy Evaluation | Food Allergens (FALCPA 9 Major Allergens) | `fa_wheat` | Wheat Allergy | `select` |  |  |  |
| Food Allergy Evaluation | Food Allergens (FALCPA 9 Major Allergens) | `fa_shellfish` | Shellfish Allergy (crustacean vs mollusk - shrimp, crab, lobster, oyster, clam, scallop) | `textarea` |  |  |  |
| Food Allergy Evaluation | Food Allergens (FALCPA 9 Major Allergens) | `fa_fish` | Fish Allergy (specify species if possible) | `textarea` |  |  |  |
| Food Allergy Evaluation | Food Allergens (FALCPA 9 Major Allergens) | `fa_soy` | Soy Allergy | `select` |  |  |  |
| Food Allergy Evaluation | Food Allergens (FALCPA 9 Major Allergens) | `fa_sesame` | Sesame Allergy (9th major allergen since 2023) | `select` |  |  |  |
| Food Allergy Evaluation | Food Allergens (FALCPA 9 Major Allergens) | `fa_alpha_gal` | Alpha-Gal Syndrome (mammalian meat, tick-bite associated) | `select` |  |  |  |
| Food Allergy Evaluation | Allergy Testing | `fa_skin_prick_test` | Skin Prick Test (SPT) Result | `select` |  |  |  |
| Food Allergy Evaluation | Allergy Testing | `fa_specific_ige` | Allergen-Specific IgE (ImmunoCAP kU/L values for relevant foods) | `text` |  |  |  |
| Food Allergy Evaluation | Allergy Testing | `fa_peanut_component` | Peanut Component Testing (Ara h 2) | `select` |  |  |  |
| Food Allergy Evaluation | Allergy Testing | `fa_oral_food_challenge` | Oral Food Challenge (OFC) - gold standard | `select` |  |  |  |
| Food Allergy Evaluation | Allergy Testing | `fa_oas` | Oral Allergy Syndrome (OAS / Pollen-Food Allergy) | `select` |  |  |  |
| Food Allergy Evaluation | Management | `fa_epipen_prescribed` | Epinephrine Auto-Injector | `select` |  |  |  |
| Food Allergy Evaluation | Management | `fa_action_plan` | Written Emergency Action Plan | `select` |  |  |  |
| Food Allergy Evaluation | Management | `fa_avoidance_counseling` | Avoidance Counseling | `select` |  |  |  |
| Food Allergy Evaluation | Management | `fa_oit` | Oral Immunotherapy (OIT) | `select` |  |  |  |
| Food Allergy Evaluation | Management | `fa_school_504` | School Accommodations (504 Plan) | `select` |  |  |  |
| Food Allergy Evaluation | Management | `fa_tolerance_recheck` | Tolerance Recheck Planning | `select` |  |  |  |
| Food Allergy Evaluation | Management | `fa_notes` | Additional Notes | `textarea` |  |  |  |

### Food Allergy (OIT / OFC) — `allergy_immunology_food_allergy_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Food Allergy — IgE Diagnosis, OFC, OIT, and Anaphylaxis | Food Allergy Diagnosis and Risk Assessment | `ige_diagnosis` | IgE-Mediated Food Allergy Diagnosis (skin prick test (SPT): wheal >=3 mm larger than negative control; serum specific IgE (sIgE); neither SPT nor sIgE alone confirm allergy (sensitivity high, specificity poor); sensitization vs. clinical allergy; gold standard: oral food challenge (OFC/double-blind placebo-controlled food challenge DBPCFC); component-resolved diagnostics (CRD): peanut (Ara h 2 >0.1 kU/L: high PPV for clinical allergy; Ara h 1/3/6; Ara h 8 (birch pollen-related, likely tolerant)); tree nuts (Ana o 3 cashew; Jug r 1 walnut); milk (casein vs. whey — casein less likely to tolerate heated milk); egg (ovomucoid: baked egg intolerant; ovalbumin: may tolerate baked)) | `text` |  |  |  |
| Food Allergy — IgE Diagnosis, OFC, OIT, and Anaphylaxis | Food Allergy Diagnosis and Risk Assessment | `ofc` | Oral Food Challenge Protocol | `select` |  |  |  |
| Food Allergy — IgE Diagnosis, OFC, OIT, and Anaphylaxis | Oral Immunotherapy and Biologics | `peanut_oit` | Oral Immunotherapy (OIT) for Peanut Allergy (Palforzia (peanut OIT; FDA approved Jan 2020; ages 4-17 initial; maintenance 300 mg/day peanut protein; reduces severity of accidental exposure; PALISADE trial: 67% desensitized (able to tolerate 600 mg); does NOT provide full immunity — dietary peanut still restricted; adverse events: abdominal pain most common; eosinophilic esophagitis (EoE) risk 2-3%; anaphylaxis risk; administer with food; avoid exercise 2h after dose; EPICX-4: community OIT; rice flour OIT off-label; egg/milk OIT: PACE trial (egg) — 75% desensitized; tree nut OIT investigational; XOLAIR + OIT combination (dupilumab, omalizumab): safety improvement) | `text` |  |  |  |
| Food Allergy — IgE Diagnosis, OFC, OIT, and Anaphylaxis | Oral Immunotherapy and Biologics | `biologics_allergy` | Biologic Adjuncts for Food Allergy OIT | `select` |  |  |  |

### Food Allergy Eval — `food_allergy_evaluation_cf`

Screen: 1 page(s) · 3 section(s) · 15 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Food Allergy Evaluation | Allergen History | `suspected_foods` | Suspected Food Allergen(s) | `text` |  |  |  |
| Food Allergy Evaluation | Allergen History | `reaction_type` | Reaction Symptoms | `select` |  |  |  |
| Food Allergy Evaluation | Allergen History | `anaphylaxis_history` | History of anaphylaxis to food | `checkbox` |  |  |  |
| Food Allergy Evaluation | Allergen History | `epinephrine_rx` | Epinephrine auto-injector currently prescribed | `checkbox` |  |  |  |
| Food Allergy Evaluation | Allergy Testing | `spt_done` | Skin prick test (SPT) performed | `checkbox` |  |  |  |
| Food Allergy Evaluation | Allergy Testing | `spt_results` | SPT Results (food, wheal size mm) | `text` |  |  |  |
| Food Allergy Evaluation | Allergy Testing | `specific_ige` | Serum-specific IgE (ImmunoCAP) obtained | `checkbox` |  |  |  |
| Food Allergy Evaluation | Allergy Testing | `specific_ige_results` | Specific IgE Results and Classes (kUA/L) | `text` |  |  |  |
| Food Allergy Evaluation | Allergy Testing | `oral_challenge_done` | Oral food challenge (OFC) performed | `checkbox` |  |  |  |
| Food Allergy Evaluation | Allergy Testing | `ofc_result` | OFC Result | `select` |  |  |  |
| Food Allergy Evaluation | Management Plan | `strict_avoidance` | Strict food avoidance counseled | `checkbox` |  |  |  |
| Food Allergy Evaluation | Management Plan | `oit_candidate` | Oral immunotherapy (OIT) candidate (peanut / milk / egg) | `checkbox` |  |  |  |
| Food Allergy Evaluation | Management Plan | `eai_training` | Epinephrine auto-injector training provided | `checkbox` |  |  |  |
| Food Allergy Evaluation | Management Plan | `anaphylaxis_action_plan` | Anaphylaxis action plan issued | `checkbox` |  |  |  |
| Food Allergy Evaluation | Management Plan | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Food Allergy Management — `food_allergy_management_cf`

Screen: 1 page(s) · 2 section(s) · 7 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Food Allergy Evaluation & Management | Patient & Allergy Profile | `patientId` | Patient | `typeahead` | Y |  |  |
| Food Allergy Evaluation & Management | Patient & Allergy Profile | `visitDate` | Visit Date | `date` | Y |  |  |
| Food Allergy Evaluation & Management | Patient & Allergy Profile | `provider` | Allergist / Immunologist / PCP | `typeahead` | Y |  |  |
| Food Allergy Evaluation & Management | Patient & Allergy Profile | `suspectedAllergens` | Suspected Food Allergens | `textarea` | Y |  |  |
| Food Allergy Evaluation & Management | Patient & Allergy Profile | `reactionHistory` | Reaction History | `textarea` | Y |  |  |
| Food Allergy Evaluation & Management | Allergy Testing & Management | `testing` | Allergy Testing Results | `textarea` | Y |  |  |
| Food Allergy Evaluation & Management | Allergy Testing & Management | `plan` | Assessment & Management Plan | `textarea` | Y |  |  |

### Hereditary Angioedema (HAE) — `allergy_immunology_hereditary_angioedema_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| HAE — C1-INH Deficiency, Acute Treatment, and Prophylaxis | HAE Diagnosis and Types | `hae_types` | HAE Types and Pathophysiology (HEREDITARY ANGIOEDEMA (HAE): bradykinin-mediated swelling (NOT histamine-mediated); DOES NOT respond to epinephrine, antihistamines, or steroids; potentially life-threatening laryngeal edema; TYPE I (80-85%): low C1-INH antigen + function; C1q normal; MUTATION: SERPING1 gene (>500 mutations); autosomal dominant; TYPE II (15-20%): normal or elevated C1-INH antigen BUT dysfunctional; low C4; DIAGNOSIS: low C4 (most sensitive; decreased during attack AND between attacks); TYPE III/nC1INH-HAE (formerly Estrogen-associated): normal C1-INH antigen and function; FXII mutation (factor XII gain-of-function; estrogen activates); estrogen-exacerbated; kasumi-related; WORKUP: C4 (screening; low in 98%); C1q (low = acquired; normal = HAE); C1-INH antigen + function; gene testing; ACQUIRED ANGIOEDEMA: AE-C1INH: lymphoproliferative disease consumes C1-INH; low C1q (unlike HAE); test for lymphoma; BRADYKININ ANGIOEDEMA FROM ACEi: most common cause of drug-induced; bradykinin accumulation; manage with C1-INH or icatibant; HEREDITARY SPECTRUM: same gene can produce different severity; TRIGGERS: infection, stress, trauma, procedures, estrogen (OCP, pregnancy) | `text` |  |  |  |
| HAE — C1-INH Deficiency, Acute Treatment, and Prophylaxis | HAE Diagnosis and Types | `acute_treatment` | Acute HAE Attack Treatment | `select` |  |  |  |
| HAE — C1-INH Deficiency, Acute Treatment, and Prophylaxis | Long-Term Prophylaxis and Trigger Management | `ltp` | Long-Term Prophylaxis Options (INDICATIONS FOR LTP: frequent attacks (>1/month); attacks causing significant disability or risk; difficulty with acute treatment access; LTP OPTIONS: LANADELUMAB (Takhzyro): plasma kallikrein inhibitor; anti-kallikrein monoclonal antibody; 300 mg SC Q2W (can extend to Q4W after 6 months if controlled); HERITAGE trial: 87% reduction in attacks vs. placebo; first-line biologic prophylaxis; BEROTRALSTAT (Orladeyo): oral plasma kallikrein inhibitor; 150 mg PO QD; ZENITH-1 trial: 44% attack reduction; convenience of oral; ICATIBANT HOME THERAPY: self-injection for acute attacks; ALL patients should have home treatment prescribed; C1-INH CONCENTRATE: IV or SC (HAEGARDA: SC C1-INH 60 units/kg 2x/week); more frequent administration; TRANEXAMIC ACID: antifibrinolytic; older agent; less effective; still used in some settings; DANAZOL (attenuated androgen): increases C1-INH production; effective but significant side effects (virilization, hepatotoxicity, polycythemia); avoid in children, pregnancy; reserve for those not tolerating biologics; SHORT-TERM PROPHYLAXIS (STP): before surgery, dental, procedures; C1-INH IV 1000-1500 units OR icatibant 30 mg SC 1-2h before procedure; ANDROGEN PRIMING before procedures) | `text` |  |  |  |
| HAE — C1-INH Deficiency, Acute Treatment, and Prophylaxis | Long-Term Prophylaxis and Trigger Management | `triggers` | Trigger Management and Pediatric HAE | `select` |  |  |  |

### Immunodeficiency — `immunodeficiency_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Immunodeficiency Assessment | Primary Immunodeficiency | `pi_type` | Immunodeficiency Type | `select` |  |  |  |
| Immunodeficiency Assessment | Primary Immunodeficiency | `age_diagnosis` | Age at Diagnosis (years) | `number` |  |  |  |
| Immunodeficiency Assessment | Primary Immunodeficiency | `prior_serious_infections` | Serious infections in past year | `number` |  |  |  |
| Immunodeficiency Assessment | Immunologic Labs | `igg` | IgG (mg/dL) | `number` |  |  |  |
| Immunodeficiency Assessment | Immunologic Labs | `iga` | IgA (mg/dL) | `number` |  |  |  |
| Immunodeficiency Assessment | Immunologic Labs | `igm` | IgM (mg/dL) | `number` |  |  |  |
| Immunodeficiency Assessment | Immunologic Labs | `igg_trough` | IgG Trough Level (if on IVIG) | `number` |  |  |  |
| Immunodeficiency Assessment | Immunologic Labs | `cd4` | CD4 Count (if applicable) | `number` |  |  |  |
| Immunodeficiency Assessment | Treatment and Prophylaxis | `ig_replacement` | Immunoglobulin Replacement | `select` |  |  |  |
| Immunodeficiency Assessment | Treatment and Prophylaxis | `antibiotic_prophylaxis` | Antibiotic prophylaxis prescribed | `checkbox` |  |  |  |
| Immunodeficiency Assessment | Treatment and Prophylaxis | `antifungal_prophylaxis` | Antifungal prophylaxis prescribed | `checkbox` |  |  |  |
| Immunodeficiency Assessment | Treatment and Prophylaxis | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Immunodeficiency Workup — `immunodeficiency_workup_cf`

Screen: 1 page(s) · 3 section(s) · 17 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Primary Immunodeficiency Evaluation | Clinical Features | `age_onset` | Age at Onset of Recurrent Infections (years) | `number` |  |  |  |
| Primary Immunodeficiency Evaluation | Clinical Features | `infection_types` | Types and Organisms of Recurrent Infections | `textarea` |  |  |  |
| Primary Immunodeficiency Evaluation | Clinical Features | `hospitalizations_for_infection` | Hospitalizations for Infection (lifetime) | `number` |  |  |  |
| Primary Immunodeficiency Evaluation | Clinical Features | `family_hx_pid` | Family history of immunodeficiency or recurrent infections | `checkbox` |  |  |  |
| Primary Immunodeficiency Evaluation | Clinical Features | `autoimmune_features` | Autoimmune features (cytopenias, arthritis, IBD) | `checkbox` |  |  |  |
| Primary Immunodeficiency Evaluation | Immunologic Workup | `cbc_diff` | CBC with Differential | `select` |  |  |  |
| Primary Immunodeficiency Evaluation | Immunologic Workup | `igg` | IgG (mg/dL) | `number` |  |  |  |
| Primary Immunodeficiency Evaluation | Immunologic Workup | `iga` | IgA (mg/dL) | `number` |  |  |  |
| Primary Immunodeficiency Evaluation | Immunologic Workup | `igm` | IgM (mg/dL) | `number` |  |  |  |
| Primary Immunodeficiency Evaluation | Immunologic Workup | `ige` | IgE (IU/mL) | `number` |  |  |  |
| Primary Immunodeficiency Evaluation | Immunologic Workup | `vaccine_titers` | Vaccine antibody titers obtained (tetanus/pneumococcal) | `checkbox` |  |  |  |
| Primary Immunodeficiency Evaluation | Immunologic Workup | `lymphocyte_subset` | Lymphocyte subset panel (CD4/CD8/CD19/NK) | `checkbox` |  |  |  |
| Primary Immunodeficiency Evaluation | Diagnosis and Treatment | `pid_diagnosis` | Primary Immunodeficiency Diagnosis | `select` |  |  |  |
| Primary Immunodeficiency Evaluation | Diagnosis and Treatment | `ivig_scig` | IVIG / SCIG prescribed | `checkbox` |  |  |  |
| Primary Immunodeficiency Evaluation | Diagnosis and Treatment | `ivig_dose` | IVIG Dose and Frequency | `text` |  |  |  |
| Primary Immunodeficiency Evaluation | Diagnosis and Treatment | `prophylactic_antibiotics` | Prophylactic antibiotics prescribed | `checkbox` |  |  |  |
| Primary Immunodeficiency Evaluation | Diagnosis and Treatment | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Immunotherapy — `allergy_immunotherapy_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Allergen Immunotherapy Management | Indication and Candidate Assessment | `ait_diagnosis` | Primary Diagnosis for Immunotherapy | `select` |  |  |  |
| Allergen Immunotherapy Management | Indication and Candidate Assessment | `ait_allergens` | Sensitizing Allergens (from SPT/IgE results - pollens, molds, dust mites, pet dander, cockroach) | `textarea` |  |  |  |
| Allergen Immunotherapy Management | Indication and Candidate Assessment | `ait_type` | Immunotherapy Type | `select` |  |  |  |
| Allergen Immunotherapy Management | Build-Up Protocol | `ait_buildup_schedule` | Build-Up Schedule | `select` |  |  |  |
| Allergen Immunotherapy Management | Build-Up Protocol | `ait_current_vial` | Current Vial and Dose (e.g., Vial 3, 0.50 mL) | `text` |  |  |  |
| Allergen Immunotherapy Management | Build-Up Protocol | `ait_buildup_reactions` | Build-Up Adverse Reactions | `select` |  |  |  |
| Allergen Immunotherapy Management | Build-Up Protocol | `ait_premedication` | Premedication for Injections | `select` |  |  |  |
| Allergen Immunotherapy Management | Maintenance Phase | `ait_maintenance_dose` | Maintenance Dose Achieved (e.g., 0.5 mL at 1:1 v/v concentration) | `text` |  |  |  |
| Allergen Immunotherapy Management | Maintenance Phase | `ait_maintenance_interval` | Maintenance Injection Interval | `select` |  |  |  |
| Allergen Immunotherapy Management | Maintenance Phase | `ait_clinical_response` | Clinical Response to Immunotherapy | `select` |  |  |  |
| Allergen Immunotherapy Management | Maintenance Phase | `ait_duration_planned` | Planned Total Duration | `select` |  |  |  |
| Allergen Immunotherapy Management | Maintenance Phase | `ait_completion_status` | Immunotherapy Completion Status | `select` |  |  |  |
| Allergen Immunotherapy Management | Maintenance Phase | `ait_observing_period` | Post-Injection Observation (SCIT) | `select` |  |  |  |
| Allergen Immunotherapy Management | Maintenance Phase | `ait_notes` | Additional Notes | `textarea` |  |  |  |

### Primary Immunodeficiency — `allergy_immunology_immunodeficiency_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Primary Immunodeficiency Evaluation | Clinical Presentation | `warning_signs` | Jeffrey Modell Warning Signs Present | `select` |  |  |  |
| Primary Immunodeficiency Evaluation | Clinical Presentation | `pid_category` | Suspected PID Category | `select` |  |  |  |
| Primary Immunodeficiency Evaluation | Immunologic Workup | `labs` | Immunologic Laboratory Evaluation (CBC + diff; immunoglobulins IgG/IgA/IgM/IgE; vaccine titers (tetanus, pneumococcus, diphtheria) pre and 4-week post-immunization; lymphocyte subset panel CD3/4/8/19/56; DHR for CGD; complement CH50/C3/C4; HIV) | `textarea` |  |  |  |
| Primary Immunodeficiency Evaluation | Immunologic Workup | `igg_therapy` | Immunoglobulin Replacement Therapy (IVIg or SCIg; indication: CVID/XLA/IgG subclass with recurrent infections; goal IgG trough >500-700 mg/dL; dosing: 400-600 mg/kg q3-4 weeks IVIG or weekly SCIg) | `text` |  |  |  |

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

### Primary Immunodeficiency — `immunology_primary_immunodeficiency_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Primary Immunodeficiency — Classification, Diagnosis, and Replacement Therapy | Classification and Common Disorders | `pid_f1` | Primary Immunodeficiency Evaluation: CLASSIFICATION IUIS (OVER 450 KNOWN PRIMARY IMMUNODEFICIENCIES; BROADLY (ANTIBODY DEFICIENCIES MOST COMMON 50-60 pct; COMBINED T AND B CELL DEFICIENCIES; PHAGOCYTE DEFECTS; COMPLEMENT DEFICIENCIES; INNATE IMMUNITY DISORDERS; ANTIBODY DEFICIENCIES (COMMON VARIABLE IMMUNODEFICIENCY CVID MOST COMMON SYMPTOMATIC (LATE ONSET OVER 18Y; LOW IgG AND IgA Or IgM; NORMAL OR LOW B CELLS; ABSENT SPECIFIC ANTIBODY RESPONSE VACCINES; SINOPULMONARY INFECTIONS; AUTOIMMUNITY GRANULOMAS MALIGNANCY RISK; MANAGEMENT IV Or SC IMMUNOGLOBULIN LIFELONG; X-LINKED AGAMMAGLOBULINEMIA XLA BRUTON BTK GENE (BOYS ONLY X-LINKED; B-CELLS ABSENT; NO CIRCULATING IMMUNOGLOBULINS; PRESENTS 6-12 MONTHS MATERNAL ANTIBODY WANES; RECURRENT BACTERIAL INFECTIONS ENCAPSULATED ORGANISMS; IVIG REPLACEMENT LIFELONG; IgG SUBCLASS DEFICIENCY: SPECIFIC SUBCLASS LOW IgG1 IgG2 IgG3 Or IgG4; SELECTIVE IgA DEFICIENCY MOST COMMON 1:700 OFTEN ASYMPTOMATIC; SEVERE COMBINED IMMUNODEFICIENCY SCID (T AND B CELL ABSENT; MULTIPLE GENETIC FORMS ADA DEFICIENCY IL2RG X-LINKED; PRESENTS FIRST YEAR LIFE; FATAL WITHOUT TREATMENT; OPPORTUNISTIC INFECTIONS; HEMATOPOIETIC STEM CELL TRANSPLANT HSCT CURATIVE; GENE THERAPY ADENOSINE DEAMINASE ADA-SCID; DIGEORGE SYNDROME 22Q11.2 DELETION (THYMUS HYPOPLASIA; T-CELL DEFICIENCY; CARDIAC DEFECTS TETRALOGY TRUNCUS; HYPOCALCEMIA PARATHYROID; FACIAL FEATURES; SPECTRUM COMPLETE VERSUS PARTIAL; WISKOTT-ALDRICH SYNDROME WAS (BOYS WASp GENE X-LINKED; TRIAD: ECZEMA THROMBOCYTOPENIA INFECTIONS; T CELL AND B CELL DYSFUNCTION; HSCT CURATIVE; CHRONIC GRANULOMATOUS DISEASE CGD (NADPH OXIDASE DEFECT PHAGOCYTES; RECURRENT BACTERIAL FUNGAL INFECTIONS; ASPERGILLUS CATALASE-POSITIVE ORGANISMS; GRANULOMA FORMATION COLITIS; PROPHYLAXIS TMP-SMX ITRACONAZOLE INTERFERON GAMMA; HSCT GENE THERAPY) | `text` |  |  |  |
| Primary Immunodeficiency — Classification, Diagnosis, and Replacement Therapy | Classification and Common Disorders | `pid_f2` | Immunoglobulin Replacement and Diagnosis | `select` |  |  |  |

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

### Severe Asthma Biologic — `allergy_immunology_asthma_biologic_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Severe Asthma — Biologic Candidate Assessment | Asthma Phenotype and Biomarkers | `eos_count` | Blood Eosinophil Count (cells/μL; ≥150 = eligible for anti-IL5 (mepolizumab/reslizumab/benralizumab); ≥300 = stronger benefit signal; ≥400 = highest responder; also check FeNO (fractional exhaled nitric oxide): ≥25 ppb = type 2 inflammation; serum IgE for anti-IgE eligibility; measure off systemic steroids for accuracy) | `number` |  |  |  |
| Severe Asthma — Biologic Candidate Assessment | Asthma Phenotype and Biomarkers | `feno` | FeNO (ppb; <25 = low; 25-50 = intermediate; >50 = high Th2 inflammation; GINA severe asthma biomarker; dupilumab benefit regardless of eosinophil level if FeNO ≥25; combined biomarker approach; point-of-care NIOX VERO) | `number` |  |  |  |
| Severe Asthma — Biologic Candidate Assessment | Biologic Agent Selection | `biologic_agent` | Recommended Biologic Agent | `select` |  |  |  |
| Severe Asthma — Biologic Candidate Assessment | Biologic Agent Selection | `monitoring` | Response Monitoring (assess at 4-6 months: exacerbation frequency, OCS dose reduction, ACQ-5 or ACT score, FEV1, FeNO; "super-responder" = eos 0 on anti-IL5; "non-responder" at 12 months = consider switching biologic; biomarker-guided switching algorithm; GINA step 5 guidance; patient adherence and inhaler technique re-evaluated before declaring failure) | `text` |  |  |  |

### Severe Asthma Biologics — `allergy_immunology_asthma_biologics_cf`

Screen: 1 page(s) · 2 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Severe Asthma — Biologic Therapy Selection | Asthma Phenotype and Biomarkers | `eosinophil_count` | Blood Eosinophil Count (cells/μL; ≥300 predicts Type 2 response; ≥150 threshold for some biologics; highest level in past 12 months) | `number` |  |  |  |
| Severe Asthma — Biologic Therapy Selection | Asthma Phenotype and Biomarkers | `ige_total` | Total IgE (IU/mL; omalizumab eligibility: 30-700 for skin-prick positive allergen-driven asthma) | `number` |  |  |  |
| Severe Asthma — Biologic Therapy Selection | Asthma Phenotype and Biomarkers | `feno` | FeNO (ppb; fractional exhaled nitric oxide; >25 ppb = elevated; >50 ppb = high eosinophilic airway inflammation; dupilumab independent of eosinophil count if FeNO elevated) | `number` |  |  |  |
| Severe Asthma — Biologic Therapy Selection | Biologic Selection | `biologic_choice` | Biologic Selected | `select` |  |  |  |
| Severe Asthma — Biologic Therapy Selection | Biologic Selection | `ocs_sparing` | Oral Corticosteroid Dependence | `select` |  |  |  |

## Urology

### BPH / LUTS — `bph_urology_cf`

Screen: 1 page(s) · 3 section(s) · 11 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| BPH / LUTS Evaluation | Symptom Assessment | `ipss_score` | IPSS Score (0-35) | `number` |  |  |  |
| BPH / LUTS Evaluation | Symptom Assessment | `ipss_category` | IPSS Severity | `select` |  |  |  |
| BPH / LUTS Evaluation | Symptom Assessment | `qol_score` | QoL Score (0-6) | `number` |  |  |  |
| BPH / LUTS Evaluation | Symptom Assessment | `pvr` | Post-Void Residual (mL by US) | `number` |  |  |  |
| BPH / LUTS Evaluation | Symptom Assessment | `max_flow_rate` | Qmax (mL/s, uroflowmetry) | `number` |  |  |  |
| BPH / LUTS Evaluation | Diagnostic Workup | `psa` | PSA (ng/mL) | `number` |  |  |  |
| BPH / LUTS Evaluation | Diagnostic Workup | `prostate_volume_cc` | Prostate Volume (cc by TRUS/US) | `number` |  |  |  |
| BPH / LUTS Evaluation | Diagnostic Workup | `urinalysis_done` | Urinalysis performed | `checkbox` |  |  |  |
| BPH / LUTS Evaluation | Diagnostic Workup | `upper_tract_imaging` | Upper tract imaging (renal US) obtained | `checkbox` |  |  |  |
| BPH / LUTS Evaluation | Treatment Plan | `treatment` | Treatment Selection | `select` |  |  |  |
| BPH / LUTS Evaluation | Treatment Plan | `notes` | Assessment and Plan | `textarea` |  |  |  |

### BPH / LUTS — `urology_bph_luts_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| BPH and LUTS — Assessment and Management | Diagnosis, Symptom Assessment, and Treatment | `bph_f1` | BPH LUTS Evaluation: EPIDEMIOLOGY (50 pct MEN Over 50Y Histologic BPH; 80 pct Over 80Y; LOWER URINARY TRACT SYMPTOMS LUTS = Storage Voiding Post-Micturition; STORAGE LUTS: Urgency Frequency Nocturia Urgency Incontinence; VOIDING LUTS: Weak Stream Intermittency Hesitancy Straining Incomplete Emptying; POST-MICTURITION Dribbling Incomplete; PATHOPHYSIOLOGY STATIC COMPONENT: Prostate Enlargement Mechanical Obstruction; DYNAMIC COMPONENT: Smooth Muscle Alpha-1 Adrenergic Tone Bladder Neck Internal Sphincter; OVERACTIVE BLADDER OAB Detrusor Overactivity Storage; BLADDER OUTFLOW OBSTRUCTION BOO Detrusor Hypocontractility Or Obstruction Voiding; DIFFERENTIAL DIAGNOSIS (URINARY TRACT INFECTION UTI Urinalysis Culture; PROSTATE CANCER PSA; BLADDER CANCER Hematuria Cystoscopy; URETHRAL STRICTURE Young Men; NEUROGENIC BLADDER DM Parkinson Spinal Cord; MEDICATIONS Diuretics Anticholinergics; INITIAL WORKUP: DIGITAL RECTAL EXAM DRE Prostate Size Consistency; URINALYSIS Infection Hematuria Glucose; SERUM PSA If Concern Cancer; POST-VOID RESIDUAL PVR By Bladder Scan Or Catheterization Under 150 mL Normal; AUA IPSS INTERNATIONAL PROSTATE SYMPTOM SCORE 0-35 Questions (7 Symptom Items Incomplete Emptying Frequency Intermittency Urgency Stream Straining Nocturia; 0-7 Mild 8-19 Moderate 20-35 Severe; QOL Quality Of Life Single Question 0-6); UROFLOWMETRY Qmax Under 10 mL/s Obstruction Likely; 10-15 Equivocal; Pressure-Flow Studies Urodynamics Gold Standard Invasive; RENAL FUNCTION BMP If Obstructive Uropathy Suspected; ULTRASOUND Renal Bilateral Hydronephrosis) | `text` |  |  |  |
| BPH and LUTS — Assessment and Management | Diagnosis, Symptom Assessment, and Treatment | `bph_f2` | Medical and Surgical Treatment for BPH | `select` |  |  |  |

### BPH / LUTS — `urology_bph_cf`

Screen: 1 page(s) · 3 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Benign Prostatic Hyperplasia: IPSS Assessment, Medical Therapy, and Procedural Options | BPH Diagnosis: IPSS, Symptom Assessment, and Urodynamics | `bph_class` | BPH Diagnostic Assessment: IPSS International Prostate Symptom Score: 7 Items 0-5 Each; Total 0-7 Mild 8-19 Moderate 20-35 Severe; Quality of Life 0-6; Bother Score; Symptoms: Incomplete Emptying; Frequency; Intermittency; Urgency; Weak Stream; Straining; Nocturia; Urodynamics Uroflowmetry Qmax Below 10 Obstructed 10-15 Equivocal Above 15 Likely Not Obstructed; PVR Post-Void Residual Ultrasound Catheter; Prostate Volume DRE Ultrasound TRUS PSA 0.15 per Gram; PSA Velocity; PSA Density; AUA Guidelines Moderate IPSS 8-19 or Bothersome Mild Treat; Hematuria Workup Cystoscopy; Urinalysis Infection Hematuria; Renal Function BMP; Upper Tract Imaging If Renal Insufficiency Large PVR; Bladder Outlet Obstruction BOO Detrusor Overactivity OAB Overlap; Urodynamics Pressure-Flow Study Gold Standard Obstruction | `select` |  |  |  |
| Benign Prostatic Hyperplasia: IPSS Assessment, Medical Therapy, and Procedural Options | BPH Diagnosis: IPSS, Symptom Assessment, and Urodynamics | `bph_comorbid` | BPH Complications and Differential Diagnosis: Acute Urinary Retention AUR Urologic Emergency; Recurrent UTI; Bladder Stones Calculi; Renal Insufficiency Hydronephrosis; Hematuria BPH Related; Differential: Prostate Cancer Concurrent; Prostatitis Acute Chronic; Bladder Cancer; Neurogenic Bladder; Detrusor Overactivity OAB; Urethral Stricture; Medication-Induced Decongestants Sympathomimetics Anticholinergics; Lifestyle Modifications: Fluid Management Evening Fluid Restriction; Avoid Alcohol Caffeine; Timed Voiding Bladder Training; Treat Constipation; Weight Loss; Watchful Waiting Mild IPSS 0-7 Without Bother; Annual IPSS Review -- BPH COMPLICATIONS AND DIFFERENTIAL: ABSOLUTE INDICATIONS FOR SURGICAL TREATMENT [AUA GUIDELINES]: ACUTE URINARY RETENTION [REQUIRING CATHETERIZATION; ESPECIALLY MULTIPLE EPISODES; SURGICAL PREFERRED]; RENAL INSUFFICIENCY [FROM BOO; BILATERAL HYDRONEPHROSIS]; REFRACTORY HEMATURIA [PROSTATIC ORIGIN]; BLADDER STONES [SECONDARY BOO]; RECURRENT UTI [SECONDARY LARGE PVR]; DIFFERENTIAL DIAGNOSIS: PROSTATE CANCER [CONCURRENT BPH+PROSTATE CANCER COMMON; PSA; BIOPSY IF SUSPICIOUS]; PROSTATITIS [ACUTE BACTERIAL: FEVER CHILLS PERINEAL PAIN; CHRONIC PELVIC PAIN SYNDROME CPPS; ANTIBIOTICS CHRONIC PELVIC PAIN; OVERLAP LUTS]; OAB [OVERACTIVE BLADDER; PRIMARILY DETRUSOR OVERACTIVITY; STORAGE SYMPTOMS PREDOMINATE; ANTIMUSCARINIC BETA-3 AGONIST TREATMENT]; URETHRAL STRICTURE [URETHRAL NARROWING; BULBAR MOST COMMON; HISTORY TRAUMA GONORRHEA CATHETER; URETHROGRAM]; NEUROGENIC BLADDER [STROKE MS PARKINSON DM SPINAL; URODYNAMICS REQUIRED; BACLOFEN CLEAN INTERMITTENT CATH]; MEDICATIONS WORSENING LUTS: ANTICHOLINERGICS [WORSEN VOIDING; INCREASE PVR; CONSTIPATION]; SYMPATHOMIMETICS [ALPHA-AGONIST; DECONGESTANTS [PSEUDOEPHEDRINE PHENYLEPHRINE]; TONE INCREASE SMOOTH MUSCLE; WORSEN VOIDING]; DIURETICS [INCREASE URGENCY FREQUENCY NOCTURIA]; CALCIUM CHANNEL BLOCKERS [DECREASE DETRUSOR CONTRACTION; WORSEN VOIDING]; LIFESTYLE MODIFICATIONS [FIRST-LINE ALL PATIENTS]: FLUID MANAGEMENT [AVOID LARGE FLUID BOLUS; RESTRICT FLUIDS 2H BEFORE BED; TARGET 1.5-2L/DAY; AVOID CAFFEINE ALCOHOL DIURETIC EFFECT]; TIMED VOIDING [Q2-3H REGARDLESS URGE; BLADDER RETRAINING]; CONSTIPATION TREATMENT [INCREASES BLADDER OUTLET PRESSURE]; BEHAVIORAL STRATEGIES; PELVIC FLOOR PT SELECTED | `text` |  |  |  |
| Benign Prostatic Hyperplasia: IPSS Assessment, Medical Therapy, and Procedural Options | BPH Medical and Procedural Treatment: Alpha Blockers, 5-ARIs, and Minimally Invasive | `bph_treatment` | BPH Medical Treatment: Alpha-1 Blockers Monotherapy First-Line: Tamsulosin 0.4mg QD After Meal Most Prescribed; Silodosin 8mg QD Uroselective Alpha1A Most Selective; Alfuzosin 10mg QR; Doxazosin Terazosin Titrate BP Effect; 5-Alpha Reductase Inhibitors 5-ARI Prostate Volume Above 30g: Finasteride Proscar 5mg QD Type 2 Only; Dutasteride Avodart 0.5mg QD Type 1+2 Superior Finasteride; 12 Month Onset Symptom Reduction 25% PSA Reduction; Combination Alpha+5ARI Superior Mono: CombAT Dutasteride+Tamsulosin; Medical Therapy of Prostatic Symptoms MTOPS Finasteride+Doxazosin; PDE5 Inhibitor Tadalafil 5mg QD FDA Approved BPH Erectile Dysfunction; Anticholinergic Antimuscarinic OAB Overlap Caution PVR; Beta-3 Mirabegron Vibegron OAB Storage Symptoms; Minimally Invasive: UroLift Prostatic Urethral Lift; Rezum Water Vapor Thermal Therapy; Aquablation Aquabeam Robotic; TUMT; TUNA; Surgical: TURP Gold Standard Monopolar Bipolar; HoLEP Holmium Laser Large Prostate Above 100g; TURP Band Retrograde Ejaculation 65-90%; Open Simple Prostatectomy Very Large Above 100g | `select` |  |  |  |
| Benign Prostatic Hyperplasia: IPSS Assessment, Medical Therapy, and Procedural Options | BPH Medical and Procedural Treatment: Alpha Blockers, 5-ARIs, and Minimally Invasive | `bph_notes_detail` | BPH Management Plan and Notes: IPSS Score Total and QOL, Prostate Volume Estimate, PSA Level and Density, Post-Void Residual, Qmax Uroflowmetry, Current Medical Therapy and Duration, Sexual Function Impact, Prior Procedures, AUR History, Surgical Candidacy, Ophthalmology IFIS Alert if Tamsulosin, Referral Decision, Next Assessment Date, Coordination Notes | `textarea` |  |  |  |
| Benign Prostatic Hyperplasia: IPSS Assessment, Medical Therapy, and Procedural Options | BPH Management Notes | `bph_mgmt_notes` | BPH Management Notes and Urology Specialty/Primary Care LUTS Management/Pharmacy Tamsulosin Dutasteride/Radiology TRUS/Pathology PSA Interpretation/Anesthesia Surgical Risk/Ophthalmology IFIS Alert/PT Pelvic Floor/Nursing Catheter Care/Social Work/Coordination Notes | `textarea` |  |  |  |

### BPH Comprehensive — `urology_benign_prostatic_hyperplasia_depth_cf`

Screen: 1 page(s) · 3 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| BPH — Comprehensive Assessment and Treatment Planning | LUTS Severity and Assessment | `ipss` | IPSS Score (International Prostate Symptom Score; 7 questions 0-5 each; +1 QoL question; 0-7 = mild; 8-19 = moderate; 20-35 = severe; storage symptoms: urgency, frequency, nocturia; voiding: weak stream, intermittency, incomplete emptying, straining) | `number` |  |  |  |
| BPH — Comprehensive Assessment and Treatment Planning | LUTS Severity and Assessment | `qmax` | Qmax Uroflowmetry (mL/sec; >15 = normal; 10-15 = equivocal; <10 = obstructed; paired with post-void residual PVR; volume >150 mL for valid study; Schafer nomogram; free flow vs. pressure-flow study for definitive obstruction diagnosis) | `number` |  |  |  |
| BPH — Comprehensive Assessment and Treatment Planning | Medical Therapy (Active or Prior) | `alpha_blocker` | Alpha-Blocker Therapy | `select` |  |  |  |
| BPH — Comprehensive Assessment and Treatment Planning | Medical Therapy (Active or Prior) | `five_ari` | 5-Alpha Reductase Inhibitor (5-ARI) | `select` |  |  |  |
| BPH — Comprehensive Assessment and Treatment Planning | Surgical Planning | `surgical_approach` | Surgical Approach Selection | `select` |  |  |  |

### BPH Management — `benign_prostatic_hyperplasia_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Benign Prostatic Hyperplasia Management Visit | Patient & Symptom Score | `patientId` | Patient | `typeahead` | Y |  |  |
| Benign Prostatic Hyperplasia Management Visit | Patient & Symptom Score | `visitDate` | Visit Date | `date` | Y |  |  |
| Benign Prostatic Hyperplasia Management Visit | Patient & Symptom Score | `provider` | Urologist / Provider | `typeahead` | Y |  |  |
| Benign Prostatic Hyperplasia Management Visit | Patient & Symptom Score | `ipss` | IPSS Score (International Prostate Symptom Score, 0-35) | `number` | Y |  |  |
| Benign Prostatic Hyperplasia Management Visit | Patient & Symptom Score | `qualityOfLife` | Quality of Life (IPSS Question 8) | `select` | Y |  |  |
| Benign Prostatic Hyperplasia Management Visit | Patient & Symptom Score | `ipssInterpretation` | IPSS Severity | `select` | Y |  |  |
| Benign Prostatic Hyperplasia Management Visit | Workup & Examination | `dre` | Digital Rectal Exam (DRE) | `textarea` | Y |  |  |
| Benign Prostatic Hyperplasia Management Visit | Workup & Examination | `labs` | PSA & Labs | `textarea` | Y |  |  |
| Benign Prostatic Hyperplasia Management Visit | Workup & Examination | `ultrasound` | Prostate Ultrasound / Imaging | `textarea` | Y |  |  |
| Benign Prostatic Hyperplasia Management Visit | Treatment Plan | `plan` | Assessment & Treatment Plan | `textarea` | Y |  |  |

### BPH Management — `urology_bph_management_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Benign Prostatic Hyperplasia (BPH) Management | Symptom Assessment and Evaluation | `bph_ipss` | IPSS / AUA Symptom Score (0-35) | `select` |  |  |  |
| Benign Prostatic Hyperplasia (BPH) Management | Symptom Assessment and Evaluation | `bph_ipss_score` | Total IPSS Score (numeric) and QoL Question Score (0-6) | `text` |  |  |  |
| Benign Prostatic Hyperplasia (BPH) Management | Symptom Assessment and Evaluation | `bph_psa` | Total PSA (ng/mL) and Date — elevated PSA in BPH (usually below 10); rapid PSA rise or above 0.35 ng/mL/year: consider prostate cancer evaluation; 5-ARI halves PSA after 6 months of use | `text` |  |  |  |
| Benign Prostatic Hyperplasia (BPH) Management | Symptom Assessment and Evaluation | `bph_prostate_size` | Prostate Volume (mL) by TRUS or POCUS or DRE Estimate — prostate above 30 mL: 5-ARI more beneficial; prostate above 80 mL: consider surgical evaluation; PSA/prostate volume ratio for cancer suspicion | `text` |  |  |  |
| Benign Prostatic Hyperplasia (BPH) Management | Symptom Assessment and Evaluation | `bph_uroflow` | Peak Urine Flow Rate (Qmax, mL/sec) — normal above 15 mL/sec; Qmax below 10: significant obstruction; Qmax 10-15: borderline; post-void residual (PVR) by ultrasound — PVR above 300 mL increases AUR risk | `text` |  |  |  |
| Benign Prostatic Hyperplasia (BPH) Management | Symptom Assessment and Evaluation | `bph_complications` | BPH Complications | `select` |  |  |  |
| Benign Prostatic Hyperplasia (BPH) Management | Medical Treatment | `bph_alpha_blocker` | Alpha-1 Adrenergic Blocker (fastest symptom relief) | `select` |  |  |  |
| Benign Prostatic Hyperplasia (BPH) Management | Medical Treatment | `bph_5ari` | 5-Alpha Reductase Inhibitor (5-ARI, reduces prostate size) | `select` |  |  |  |
| Benign Prostatic Hyperplasia (BPH) Management | Medical Treatment | `bph_combination` | Combination Alpha-Blocker + 5-ARI Therapy | `select` |  |  |  |
| Benign Prostatic Hyperplasia (BPH) Management | Medical Treatment | `bph_anticholinergic_avoid` | Medications That Worsen BPH (Avoid) | `select` |  |  |  |
| Benign Prostatic Hyperplasia (BPH) Management | Minimally Invasive and Surgical Options | `bph_procedure_history` | Minimally Invasive Surgical Therapy (MIST) | `select` |  |  |  |
| Benign Prostatic Hyperplasia (BPH) Management | Minimally Invasive and Surgical Options | `bph_urology_referral` | Urology Referral Status | `select` |  |  |  |
| Benign Prostatic Hyperplasia (BPH) Management | Minimally Invasive and Surgical Options | `bph_notes` | BPH Management Notes and Bladder Diary Findings | `textarea` |  |  |  |

### Bladder Cancer — `urology_bladder_cancer_surveillance_cf`

Screen: 1 page(s) · 2 section(s) · 8 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Bladder Cancer Surveillance and Management | Cancer History and Staging | `bca_stage` | Bladder Cancer Stage | `select` |  |  |  |
| Bladder Cancer Surveillance and Management | Cancer History and Staging | `bca_histology` | Histological Subtype | `select` |  |  |  |
| Bladder Cancer Surveillance and Management | Cancer History and Staging | `bca_smoking` | Smoking History | `select` |  |  |  |
| Bladder Cancer Surveillance and Management | Surveillance and Treatment Protocol | `bca_cystoscopy` | Cystoscopy Surveillance Schedule | `select` |  |  |  |
| Bladder Cancer Surveillance and Management | Surveillance and Treatment Protocol | `bca_bcg` | BCG Intravesical Therapy Status | `select` |  |  |  |
| Bladder Cancer Surveillance and Management | Surveillance and Treatment Protocol | `bca_intravesical_chemo` | Intravesical Chemotherapy (Non-BCG) | `select` |  |  |  |
| Bladder Cancer Surveillance and Management | Surveillance and Treatment Protocol | `bca_systemic_therapy` | Systemic Therapy for Advanced/Metastatic Disease | `select` |  |  |  |
| Bladder Cancer Surveillance and Management | Surveillance and Treatment Protocol | `bca_notes` | Bladder Cancer Management Notes and Urology/Oncology Coordination | `textarea` |  |  |  |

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

### Erectile Dysfunction — `urology_erectile_dysfunction_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Erectile Dysfunction — Evaluation and Treatment | Assessment and Pharmacotherapy | `ed_f1` | ED Evaluation: DEFINITION: Persistent Inability Achieve or Maintain Erection Satisfactory Sexual Activity Over 6M; PREVALENCE: 40 pct Over 40Y; 70 pct Over 70Y; Strong CV Risk Correlation (Princeton III Consensus); ASSESSMENT: IIEF INTERNATIONAL INDEX ERECTILE FUNCTION (15 Items; SHIM Short 5 Items; Under 21 = ED; 22-25 No ED; Classify Mild/Moderate/Severe); PSYCHOGENIC vs ORGANIC: Morning Erections (NPT; If Present Suggests Psychogenic); Abrupt Onset; Young Age; Relationship Issues; Performance Anxiety; ORGANIC: Gradual Onset; Older; CVD DM Risk; Surgery Radiation; Testosterone Low; LABS: Testosterone Total AM (Over 300 ng/dL Normal; Under 200 Low; 200-300 Borderline; Free T If Obese High SHBG; Repeat AM; LH FSH PRL If Low T; TSH; FBG HbA1c; Lipids CMP); ED AS CV RISK MARKER (Same Pathophysiology Atherosclerosis; ED Precedes CVD 3-5Y; Framingham Risk; If Intermediate CV Risk: Stress Test Before Sex Resume; Princeton Protocol); RISK FACTORS: DM Neuropathy Vasculopathy; HTN; Smoking; Alcohol; Low T Hypogonadism; Medications (Beta-Blockers; SSRIs; Anti-Androgens; Opioids; Diuretics); Pelvic Surgery Radiation (Nerve Sparing RP) | `text` |  |  |  |
| Erectile Dysfunction — Evaluation and Treatment | Assessment and Pharmacotherapy | `ed_f2` | PDE5 Inhibitors and Advanced Therapy | `select` |  |  |  |

### Kidney Stone Management — `urology_kidney_stone_cf`

Screen: 1 page(s) · 3 section(s) · 21 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Kidney Stone Management | Stone Presentation and Imaging | `ks_visit_type` | Visit Type | `select` |  |  |  |
| Kidney Stone Management | Stone Presentation and Imaging | `ks_pain` | Current Flank Pain / Colic | `select` |  |  |  |
| Kidney Stone Management | Stone Presentation and Imaging | `ks_stone_location` | Stone Location on Imaging | `select` |  |  |  |
| Kidney Stone Management | Stone Presentation and Imaging | `ks_stone_size` | Largest Stone Size on CT (mm) | `text` |  |  |  |
| Kidney Stone Management | Stone Presentation and Imaging | `ks_hu_density` | Hounsfield Unit Density on CT (HU) — affects ESWL success (below 1000 HU favors ESWL) | `text` |  |  |  |
| Kidney Stone Management | Stone Presentation and Imaging | `ks_hydronephrosis` | Hydronephrosis | `select` |  |  |  |
| Kidney Stone Management | Stone Presentation and Imaging | `ks_infection` | Infection (Struvite Stone or Obstructed Infected Kidney) | `select` |  |  |  |
| Kidney Stone Management | Stone Composition and Metabolic Profile | `ks_composition_type` | Stone Composition (if analyzed) | `select` |  |  |  |
| Kidney Stone Management | Stone Composition and Metabolic Profile | `ks_24h_urine_done` | 24-Hour Urine Metabolic Workup | `select` |  |  |  |
| Kidney Stone Management | Stone Composition and Metabolic Profile | `ks_24h_volume` | 24h Urine Volume (mL/day) — target above 2500 mL | `text` |  |  |  |
| Kidney Stone Management | Stone Composition and Metabolic Profile | `ks_24h_calcium` | 24h Urine Calcium (mg/day) — normal below 200 mg/day women, below 250 mg/day men | `text` |  |  |  |
| Kidney Stone Management | Stone Composition and Metabolic Profile | `ks_24h_oxalate` | 24h Urine Oxalate (mg/day) — normal below 40 mg/day | `text` |  |  |  |
| Kidney Stone Management | Stone Composition and Metabolic Profile | `ks_24h_citrate` | 24h Urine Citrate (mg/day) — target above 320 mg/day (low citrate = hypocitraturia; potassium citrate supplementation) | `text` |  |  |  |
| Kidney Stone Management | Stone Composition and Metabolic Profile | `ks_24h_uric_acid` | 24h Urine Uric Acid (mg/day) — target below 600 mg/day | `text` |  |  |  |
| Kidney Stone Management | Stone Composition and Metabolic Profile | `ks_24h_ph` | 24h Urine pH — low pH (below 5.5) favors uric acid stones; alkalinize with potassium citrate | `text` |  |  |  |
| Kidney Stone Management | Treatment Plan | `ks_met_alpha_blocker` | Medical Expulsive Therapy (MET) — stones 5-10 mm | `select` |  |  |  |
| Kidney Stone Management | Treatment Plan | `ks_intervention` | Planned Surgical Intervention | `select` |  |  |  |
| Kidney Stone Management | Treatment Plan | `ks_prevention_meds` | Preventive Medications | `select` |  |  |  |
| Kidney Stone Management | Treatment Plan | `ks_hydration_goal` | Hydration Counseling | `select` |  |  |  |
| Kidney Stone Management | Treatment Plan | `ks_diet_counseling` | Dietary Recommendations (low sodium, low oxalate for calcium-oxalate, low purine for uric acid, adequate dietary calcium 1000-1200 mg/day — paradoxically reduces urinary oxalate) | `textarea` |  |  |  |
| Kidney Stone Management | Treatment Plan | `ks_notes` | Kidney Stone Management Notes | `textarea` |  |  |  |

### Kidney Stones — `urology_kidney_stones_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Nephrolithiasis — Evaluation and Management | Diagnosis and Stone Type | `stone_f1` | Kidney Stone Evaluation: PRESENTATION: Acute Unilateral Flank Pain Colicky Radiating Groin Labia or Testicle; Hematuria 90 pct (Can Be Absent); Nausea Vomiting; URGENCY: Obstructing Stone + Fever = EMERGENCY (Sepsis Source; Drain Immediately); AKI Solitary Kidney; Intractable Pain or Vomiting; IMAGING: CT KUB Non-Contrast GOLD STANDARD (99 pct Sensitivity; Identify Size Location Density HU); US (Preferred Pregnancy Children; Lower Sensitivity; Detect Hydronephrosis); KUB Plain Film (Miss Radiolucent Uric Acid Stones); STONE TYPES: CALCIUM OXALATE 75-80 pct (Radiopaque; Oxalate Food: Spinach Nuts Chocolate; Low Urinary Citrate; Low Fluid; Hypercalciuria); CALCIUM PHOSPHATE (RTA; Hyperparathyroid; High Urine pH); URIC ACID 10 pct (Radiolucent CT; Low Urine pH; Gout; DM; Metabolic Sy; Alkalinize Urine); STRUVITE STAGHORN (Urease Bacteria Proteus Klebsiella; Infected; Large Branching; Women UTI); CYSTINE (Rare; Genetic; Low Urine pH; Hexagonal Crystals; Alkalinize; D-Pen); 24H URINE METABOLIC WORKUP: Indicated Recurrent or High-Risk (Volume; Calcium; Oxalate; Citrate; Uric Acid; pH; Sodium; Creatinine) | `text` |  |  |  |
| Nephrolithiasis — Evaluation and Management | Diagnosis and Stone Type | `stone_f2` | Acute Management and Surgical Intervention | `select` |  |  |  |

### Kidney Stones — `urology_nephrolithiasis_cf`

Screen: 1 page(s) · 4 section(s) · 31 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Nephrolithiasis Management | Presentation and Imaging | `stone_symptom_onset` | Symptom Onset Date | `date` |  |  |  |
| Nephrolithiasis Management | Presentation and Imaging | `stone_pain_location` | Pain Location | `select` |  |  |  |
| Nephrolithiasis Management | Presentation and Imaging | `stone_hematuria` | Hematuria | `select` |  |  |  |
| Nephrolithiasis Management | Presentation and Imaging | `stone_imaging_type` | Imaging Obtained | `select` |  |  |  |
| Nephrolithiasis Management | Presentation and Imaging | `stone_size_mm` | Stone Size (mm) | `number` |  |  |  |
| Nephrolithiasis Management | Presentation and Imaging | `stone_location` | Stone Location | `select` |  |  |  |
| Nephrolithiasis Management | Presentation and Imaging | `stone_obstruction` | Hydronephrosis / Obstruction | `select` |  |  |  |
| Nephrolithiasis Management | Presentation and Imaging | `stone_huo` | Infection / Urosepsis Signs | `select` |  |  |  |
| Nephrolithiasis Management | Management Strategy | `stone_mec` | Management Plan | `select` |  |  |  |
| Nephrolithiasis Management | Management Strategy | `stone_stent_placed` | Ureteral Stent Placed | `select` |  |  |  |
| Nephrolithiasis Management | Management Strategy | `stone_stent_removal_date` | Stent Removal Date (planned) | `date` |  |  |  |
| Nephrolithiasis Management | Management Strategy | `stone_alpha_blocker` | Alpha-Blocker (MET) Prescribed | `select` |  |  |  |
| Nephrolithiasis Management | Management Strategy | `stone_analgesia` | Analgesia Plan | `textarea` |  |  |  |
| Nephrolithiasis Management | Management Strategy | `stone_strain_urine` | Urine Straining for Stone Analysis | `select` |  |  |  |
| Nephrolithiasis Management | Management Strategy | `stone_composition` | Stone Composition (if analyzed) | `select` |  |  |  |
| Nephrolithiasis Management | Management Strategy | `stone_procedure_date` | Procedure Date (if applicable) | `date` |  |  |  |
| Nephrolithiasis Management | Metabolic Evaluation | `stone_24hr_urine` | 24-Hour Urine Collection | `select` |  |  |  |
| Nephrolithiasis Management | Metabolic Evaluation | `stone_serum_calcium` | Serum Calcium (mg/dL) | `number` |  |  |  |
| Nephrolithiasis Management | Metabolic Evaluation | `stone_serum_uric_acid` | Serum Uric Acid (mg/dL) | `number` |  |  |  |
| Nephrolithiasis Management | Metabolic Evaluation | `stone_pth` | PTH (pg/mL) | `number` |  |  |  |
| Nephrolithiasis Management | Metabolic Evaluation | `stone_metabolic_abnormality` | Metabolic Abnormality Found | `select` |  |  |  |
| Nephrolithiasis Management | Metabolic Evaluation | `stone_urine_ph` | Urine pH | `number` |  |  |  |
| Nephrolithiasis Management | Prevention Strategy | `stone_fluid_goal` | Daily Fluid Intake Goal (L/day) | `text` |  |  |  |
| Nephrolithiasis Management | Prevention Strategy | `stone_diet_modification` | Dietary Modifications Recommended | `textarea` |  |  |  |
| Nephrolithiasis Management | Prevention Strategy | `stone_thiazide` | Thiazide Diuretic (hypercalciuria) | `select` |  |  |  |
| Nephrolithiasis Management | Prevention Strategy | `stone_potassium_citrate` | Potassium Citrate (hypocitraturia/uric acid) | `select` |  |  |  |
| Nephrolithiasis Management | Prevention Strategy | `stone_allopurinol` | Allopurinol (hyperuricosuria) | `select` |  |  |  |
| Nephrolithiasis Management | Prevention Strategy | `stone_prior_episodes` | Prior Stone Episodes (count) | `number` |  |  |  |
| Nephrolithiasis Management | Prevention Strategy | `stone_family_history` | Family History of Stones | `select` |  |  |  |
| Nephrolithiasis Management | Prevention Strategy | `stone_followup` | Follow-up Plan and Repeat Imaging | `text` |  |  |  |
| Nephrolithiasis Management | Prevention Strategy | `stone_notes` | Additional Notes | `textarea` |  |  |  |

### Kidney Stones / Urolithiasis — `urology_urolithiasis_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Urolithiasis — Acute Management, MET, and Stone Prevention | Acute Presentation and Imaging | `imaging` | Imaging Modality | `select` |  |  |  |
| Urolithiasis — Acute Management, MET, and Stone Prevention | Acute Presentation and Imaging | `stone_size` | Stone Size (mm; <5 mm: 98% spontaneous passage; 5-10 mm: 50% passage; >10 mm: surgical intervention usually required; MET (medical expulsive therapy): tamsulosin 0.4 mg QD; SUSPEND trial (2015): no benefit over placebo for <9 mm stones at 4 weeks; STONE trial (2016): some benefit for >5 mm; meta-analysis: alpha-blocker benefit in distal ureter stones >5 mm; use tamsulosin while awaiting passage; ketorolac for acute pain; oral hydration) | `number` |  |  |  |
| Urolithiasis — Acute Management, MET, and Stone Prevention | Stone Composition and Prevention | `stone_type` | Stone Composition and Metabolic Workup | `select` |  |  |  |
| Urolithiasis — Acute Management, MET, and Stone Prevention | Stone Composition and Prevention | `surgical` | Surgical Options (ESWL: extracorporeal shockwave lithotripsy; <2 cm, non-lower pole stones; 50-80% stone-free at 3 months; avoid: coagulopathy, pregnancy, aortic aneurysm, pacemaker, obstructing distal stone; URS: ureteroscopy + laser lithotripsy (Holmium:YAG or MOSES pulsed Holmium); distal/ureteral stones or ESWL failures; flexible URS for upper tract stones; intrarenal stones; stone-free rate 90%+; PCNL: >=2 cm or staghorn; general anesthesia; prone or supine; nephroscope + ultrasonic or pneumatic lithotripter; best stone-free rate; risk: bleeding (interventional radiology embolization), sepsis (urosepsis after procedures), extravasation) | `text` |  |  |  |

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

### Male Infertility — `urology_male_infertility_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Male Infertility — Semen Analysis, Azoospermia, Varicocele, ART | Male Infertility Evaluation | `semen_analysis` | WHO 2021 Fifth Edition Reference Values, Semen Analysis Interpretation, and Initial Workup (MALE INFERTILITY EVALUATION: DEFINITION: failure to achieve pregnancy after 12 months unprotected intercourse (6 months if female >35); MALE FACTOR: contributes to 40-50% of couples infertility; EVALUATION INITIATION: concurrent with female evaluation; HISTORY: fertility history (prior conceptions); sexual history (frequency; dysfunction); medical (cryptorchidism; testicular trauma; orchitis; chemotherapy; radiation); SURGICAL: hernia repair; vasectomy; retroperitoneal; scrotal; MEDICATIONS: testosterone exogenous (suppresses spermatogenesis); alkylating agents; sulfasalazine; OCCUPATIONAL/EXPOSURE: heat; heavy metals; pesticides; LIFESTYLE: smoking; alcohol; marijuana (reduces sperm motility); anabolic steroids; PHYSICAL EXAM: genital exam; testicular volume (Prader orchidometer; normal 15-25 mL each); varicocele (dilated pampiniform plexus); vas deferens palpation; epididymis; SEMEN ANALYSIS (WHO 2021 5th EDITION CRITERIA): SAMPLE COLLECTION: 2-7 days abstinence; VOLUME: >=1.4 mL (2021 lowered from 1.5 mL); LOW VOLUME: ejaculatory duct obstruction; retrograde ejaculation; CONCENTRATION: >=16 million/mL (2021); total sperm count >=39 million per ejaculate; MOTILITY: TOTAL MOTILITY >=42%; PROGRESSIVE MOTILITY >=30%; MORPHOLOGY: >=4% normal forms (Kruger strict criteria; Tygerberg); VITALITY: >=54% live spermatozoa; LEUKOCYTES: <1 million WBC/mL; >1 million = leukocytospermia (infection; inflammatory); DNA FRAGMENTATION INDEX (DFI): SCSA or TUNEL; DFI >25-30% = poor IVF/IUI outcomes; SPERM CHROMATIN STRUCTURE ASSAY (SCSA); INITIAL LABS: FSH; LH; TOTAL TESTOSTERONE (morning); PROLACTIN; TSH; if severe oligo/azoospermia: KARYOTYPE + Y-CHROMOSOME MICRODELETION | `text` |  |  |  |
| Male Infertility — Semen Analysis, Azoospermia, Varicocele, ART | Male Infertility Evaluation | `azoospermia_dx` | Obstructive vs. Non-Obstructive Azoospermia Differential and Hormone Profile | `select` |  |  |  |
| Male Infertility — Semen Analysis, Azoospermia, Varicocele, ART | Varicocele Treatment and Sperm Retrieval for ART | `varicocele` | Varicocele Grade and Surgical Repair, Subinguinal Microsurgery, and Impact on Fertility (VARICOCELE: DEFINITION: dilated pampiniform plexus veins in scrotum; PREVALENCE: 15% general male population; 35-40% of infertile males; 80% of secondary infertility; PATHOPHYSIOLOGY: increased testicular temperature; oxidative stress; elevated reactive oxygen species (ROS); hypoxia; reflux of adrenal metabolites; CLASSIFICATION: GRADE I: palpable only with Valsalva; GRADE II: palpable without Valsalva; GRADE III: visible through skin; 90% LEFT-SIDED: left gonadal vein drains to left renal vein (90 degree angle); right gonadal vein to IVC (acute angle); BILATERAL: 10%; RIGHT ISOLATED: EVALUATE for retroperitoneal mass compressing IVC; DIAGNOSIS: SCROTAL ULTRASOUND WITH DOPPLER: varix diameter >2.5 mm (grade 3); dilation with Valsalva; reversal of flow; CLINICAL EXAMINATION: primary diagnostic tool; VARICOCELE REPAIR INDICATIONS (AUA 2021 GUIDELINES): 1) PALPABLE varicocele + ABNORMAL SEMEN ANALYSIS + COUPLE WITH OTHERWISE UNEXPLAINED INFERTILITY (or female with treatable cause); 2) ADOLESCENT with IPSILATERAL TESTICULAR ATROPHY >20% volume discrepancy; 3) HYPOGONADISM from varicocele; SURGICAL APPROACHES: SUBINGUINAL MICROSURGICAL VARICOCELECTOMY: GOLD STANDARD; magnification; internal spermatic artery + lymphatics spared; LOWEST RECURRENCE (1-2%); lowest hydrocele rate (0-1%); INGUINAL: slightly higher recurrence; LAPAROSCOPIC: higher recurrence (5-10%); higher hydrocele; PERCUTANEOUS EMBOLIZATION: radiological; no skin incision; higher failure; OUTCOMES OF REPAIR: SEMEN PARAMETER IMPROVEMENT: 60-70% improve motility; 45% improve sperm concentration; SPONTANEOUS PREGNANCY RATE: 40-50% within 1-2 years post-repair; TESTOSTERONE: modest improvement (100-150 ng/dL increase); ADOLESCENT REPAIR: prevents further volume loss + may allow catch-up growth | `text` |  |  |  |
| Male Infertility — Semen Analysis, Azoospermia, Varicocele, ART | Varicocele Treatment and Sperm Retrieval for ART | `mtese_icsi` | Microsurgical TESE for NOA, ICSI Success Rates, and Sperm Banking Before Cancer Treatment | `select` |  |  |  |

### Overactive Bladder — `urology_overactive_bladder_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| OAB and LUTS — Antimuscarinics, Mirabegron, Botox, Neuromodulation | OAB Diagnosis and Assessment | `oab_dx` | OAB Definition, LUTS Evaluation, and Urodynamics (OVERACTIVE BLADDER (OAB): SYMPTOM SYNDROME: urgency (key) +/- urgency incontinence + frequency (>=8 voids/24h) + nocturia (>=2 voids/night); WITHOUT URINARY TRACT INFECTION or OBVIOUS PATHOLOGY; OAB WET: urgency + urgency urinary incontinence (UUI); OAB DRY: urgency without incontinence; PREVALENCE: 16% adults; increases with age; ETIOLOGY: DETRUSOR OVERACTIVITY (involuntary detrusor contractions); idiopathic vs. neurogenic (MS, PD, spinal cord injury, stroke); STRESS URINARY INCONTINENCE (SUI): different; leakage on effort (cough, sneeze, exercise); MIXED INCONTINENCE: both OAB + SUI components; EVALUATION: HISTORY: voiding diary (3 days): frequency, urgency episodes, incontinence events, fluid intake, nocturia; PHYSICAL EXAM: pelvic organ prolapse; atrophic vaginitis; prostate (men); URINALYSIS + CULTURE: exclude UTI; POSTVOID RESIDUAL (PVR): bladder scan or catheter; >150 mL = urinary retention concern; avoid antimuscarinics if high PVR; QUESTIONNAIRES: OAB-q; ICIQ-UI Short Form; OABSS; URODYNAMICS (NOT ROUTINE): for complex/refractory cases; multi-channel urodynamics: fill cystometry (detrusor overactivity confirmed); pressure-flow (BOO vs. detrusor underactivity); CYSTOSCOPY: hematuria; pain; high suspicion bladder pathology; IMAGING: upper tract US if hematuria; RED FLAGS: hematuria; pain; recurrent UTI; neurological symptoms; NOCTURIA: separately assess: nocturnal polyuria (NP): >33% urine at night; primary vs. 24h polyuria; cardiac/renal/medical causes; sleep disorders | `text` |  |  |  |
| OAB and LUTS — Antimuscarinics, Mirabegron, Botox, Neuromodulation | OAB Diagnosis and Assessment | `lifestyle` | Behavioral Therapy and First-Line OAB Management | `select` |  |  |  |
| OAB and LUTS — Antimuscarinics, Mirabegron, Botox, Neuromodulation | Pharmacologic and Procedural Treatment | `antimusc_mira` | Antimuscarinics, Mirabegron, and Combination Therapy (ANTIMUSCARINICS (SECOND-LINE after behavioral failure): MECHANISM: block M2/M3 muscarinic receptors in detrusor → reduce involuntary contractions; OXYBUTYNIN: IR 5 mg TID; ER 5-30 mg QD; patch 3.9 mg/day; gel 3%; HIGH CNS SIDE EFFECTS (lipophilic; crosses BBB); dry mouth, constipation; cognitive effects (AVOID in elderly with cognitive impairment); TOLTERODINE: IR 2 mg BID; ER 4 mg QD; less CNS than oxybutynin; SOLIFENACIN: 5-10 mg QD; M3 selective; DARIFENACIN: 7.5-15 mg QD; M3 selective; less CNS; TROSPIUM: 20 mg BID or ER 60 mg QD; quaternary amine (does NOT cross BBB); safest for cognition; FESOTERODINE: 4-8 mg QD; prodrug of tolterodine; BEERS CRITERIA: all antimuscarinics on AGS Beers list for elderly (avoid or use caution); MIRABEGRON (MYRBETRIQ): BETA-3 ADRENERGIC AGONIST; increases bladder capacity; NO anticholinergic side effects; 25-50 mg QD; eGFR-adjusted; BLOOD PRESSURE INCREASE (mild; contraindicated in severe HTN); no cognitive effects; COMBINATION (SYNERGY TRIAL): solifenacin 5 mg + mirabegron 25/50 mg: superior to monotherapy; FDA-approved combination pill (Vibegron + solifenacin not yet); VIBEGRON (Vibegron, Gemtesa): newer beta-3; 75 mg QD; less drug interactions; no BP effect; FDA 2020; MONITORING: PVR (antimuscarinics contraindicated if elevated); dry mouth management; dose reduction if intolerant; constipation: stool softeners | `text` |  |  |  |
| OAB and LUTS — Antimuscarinics, Mirabegron, Botox, Neuromodulation | Pharmacologic and Procedural Treatment | `botox_sn` | OnabotulinumtoxinA and Sacral Neuromodulation | `select` |  |  |  |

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

### Prostate Cancer — `prostate_cancer_cf`

Screen: 1 page(s) · 2 section(s) · 8 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Prostate Cancer Management | Staging and Risk | `psa_at_dx` | PSA at Diagnosis (ng/mL) | `number` |  |  |  |
| Prostate Cancer Management | Staging and Risk | `gleason_score` | Gleason Score (or Grade Group) | `select` |  |  |  |
| Prostate Cancer Management | Staging and Risk | `clinical_stage` | Clinical T Stage | `select` |  |  |  |
| Prostate Cancer Management | Staging and Risk | `risk_group` | NCCN Risk Group | `select` |  |  |  |
| Prostate Cancer Management | Staging and Risk | `current_psa` | Current PSA (ng/mL) | `number` |  |  |  |
| Prostate Cancer Management | Treatment and Surveillance | `treatment_status` | Current Treatment / Surveillance | `select` |  |  |  |
| Prostate Cancer Management | Treatment and Surveillance | `psa_nadir` | PSA Nadir Achieved | `number` |  |  |  |
| Prostate Cancer Management | Treatment and Surveillance | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Prostate Cancer — `urology_prostate_cancer_cf`

Screen: 1 page(s) · 2 section(s) · 9 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Prostate Cancer: Active Surveillance, Definitive Treatment, and Advanced Disease | Staging and Risk Stratification | `pca_risk_group` | NCCN Risk Group (Localized Disease) | `select` |  |  |  |
| Prostate Cancer: Active Surveillance, Definitive Treatment, and Advanced Disease | Staging and Risk Stratification | `pca_staging` | Staging Workup | `select` |  |  |  |
| Prostate Cancer: Active Surveillance, Definitive Treatment, and Advanced Disease | Staging and Risk Stratification | `pca_as_protocol` | Active Surveillance Protocol | `select` |  |  |  |
| Prostate Cancer: Active Surveillance, Definitive Treatment, and Advanced Disease | Staging and Risk Stratification | `pca_biomarkers` | Tissue and Serum Biomarkers — Decipher (GRID) genomic classifier: post-surgical risk of metastases (0-1 score; above 0.45 = high; drives adjuvant treatment decision); Oncotype DX Genomic Prostate Score (0-100; above 40 = unfavorable intermediate risk despite biopsy Grade Group); Prolaris cell cycle progression score; Select MDx urine test (pre-biopsy risk calculator); PSA density; PSA kinetics (doubling time and velocity); phi (Prostate Health Index: PSA + proPSA + free PSA); 4Kscore; AR-V7 splice variant (resistance to enzalutamide and abiraterone; detected in circulating tumor cells) | `text` |  |  |  |
| Prostate Cancer: Active Surveillance, Definitive Treatment, and Advanced Disease | ADT and Systemic Therapy for Advanced Disease | `pca_adt` | Androgen Deprivation Therapy (ADT) | `select` |  |  |  |
| Prostate Cancer: Active Surveillance, Definitive Treatment, and Advanced Disease | ADT and Systemic Therapy for Advanced Disease | `pca_mcspc` | Metastatic Castration-Sensitive Prostate Cancer (mCSPC) | `select` |  |  |  |
| Prostate Cancer: Active Surveillance, Definitive Treatment, and Advanced Disease | ADT and Systemic Therapy for Advanced Disease | `pca_crpc` | Castration-Resistant Prostate Cancer (CRPC) | `select` |  |  |  |
| Prostate Cancer: Active Surveillance, Definitive Treatment, and Advanced Disease | ADT and Systemic Therapy for Advanced Disease | `pca_adt_toxicity` | ADT Toxicity Management | `select` |  |  |  |
| Prostate Cancer: Active Surveillance, Definitive Treatment, and Advanced Disease | ADT and Systemic Therapy for Advanced Disease | `pca_notes` | Prostate Cancer Management Notes and Urology/Radiation Oncology/Medical Oncology/Genetics Coordination | `textarea` |  |  |  |

### Testicular Cancer — `urology_testicular_cancer_cf`

Screen: 1 page(s) · 4 section(s) · 26 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Testicular Cancer Management | Diagnosis and Staging | `tc_histology` | Histology | `select` |  |  |  |
| Testicular Cancer Management | Diagnosis and Staging | `tc_affected_side` | Affected Side | `select` |  |  |  |
| Testicular Cancer Management | Diagnosis and Staging | `tc_stage` | Clinical Stage (TNM) | `select` |  |  |  |
| Testicular Cancer Management | Diagnosis and Staging | `tc_igcccg_group` | IGCCCG Risk Group | `select` |  |  |  |
| Testicular Cancer Management | Diagnosis and Staging | `tc_lymphovascular_invasion` | Lymphovascular Invasion | `select` |  |  |  |
| Testicular Cancer Management | Diagnosis and Staging | `tc_retroperitoneal_nodes` | Largest Retroperitoneal Node (mm) | `text` |  |  |  |
| Testicular Cancer Management | Tumor Markers | `tc_afp_pre` | AFP Pre-orchiectomy (ng/mL) | `number` |  |  |  |
| Testicular Cancer Management | Tumor Markers | `tc_afp_post` | AFP Post-orchiectomy (ng/mL) | `number` |  |  |  |
| Testicular Cancer Management | Tumor Markers | `tc_hcg_pre` | Beta-hCG Pre-orchiectomy (mIU/mL) | `number` |  |  |  |
| Testicular Cancer Management | Tumor Markers | `tc_hcg_post` | Beta-hCG Post-orchiectomy (mIU/mL) | `number` |  |  |  |
| Testicular Cancer Management | Tumor Markers | `tc_ldh_pre` | LDH Pre-orchiectomy (U/L) | `number` |  |  |  |
| Testicular Cancer Management | Tumor Markers | `tc_ldh_post` | LDH Post-orchiectomy (U/L) | `number` |  |  |  |
| Testicular Cancer Management | Tumor Markers | `tc_markers_normalized` | Markers Normalized Post-surgery | `select` |  |  |  |
| Testicular Cancer Management | Treatment Plan | `tc_orchiectomy_date` | Radical Orchiectomy Date | `date` |  |  |  |
| Testicular Cancer Management | Treatment Plan | `tc_treatment_plan` | Post-orchiectomy Treatment | `select` |  |  |  |
| Testicular Cancer Management | Treatment Plan | `tc_chemo_cycles_given` | Chemotherapy Cycles Given | `number` |  |  |  |
| Testicular Cancer Management | Treatment Plan | `tc_residual_mass` | Residual Mass Post-chemotherapy | `select` |  |  |  |
| Testicular Cancer Management | Treatment Plan | `tc_sperm_banking` | Sperm Banking | `select` |  |  |  |
| Testicular Cancer Management | Treatment Plan | `tc_testosterone` | Testosterone Replacement | `select` |  |  |  |
| Testicular Cancer Management | Surveillance Schedule | `tc_surveillance_ct_schedule` | CT Surveillance Schedule | `text` |  |  |  |
| Testicular Cancer Management | Surveillance Schedule | `tc_current_markers` | Most Recent Tumor Markers + Date | `text` |  |  |  |
| Testicular Cancer Management | Surveillance Schedule | `tc_relapse_status` | Relapse Status | `select` |  |  |  |
| Testicular Cancer Management | Surveillance Schedule | `tc_contralateral_orch` | Contralateral Testicle Exam | `select` |  |  |  |
| Testicular Cancer Management | Surveillance Schedule | `tc_oncology_followup` | Next Oncology Follow-up Date | `text` |  |  |  |
| Testicular Cancer Management | Surveillance Schedule | `tc_late_effects` | Long-Term Effects Monitoring (cisplatin neuropathy, hearing, cardiac) | `textarea` |  |  |  |
| Testicular Cancer Management | Surveillance Schedule | `tc_notes` | Additional Notes | `textarea` |  |  |  |

### Urinary Incontinence — `urinary_incontinence_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Urinary Incontinence Evaluation | Patient & Symptom Profile | `patientId` | Patient | `typeahead` | Y |  |  |
| Urinary Incontinence Evaluation | Patient & Symptom Profile | `visitDate` | Visit Date | `date` | Y |  |  |
| Urinary Incontinence Evaluation | Patient & Symptom Profile | `provider` | Provider (Urology / OB-GYN / PCP) | `typeahead` | Y |  |  |
| Urinary Incontinence Evaluation | Patient & Symptom Profile | `incontinenceType` | Type of Incontinence | `select` | Y |  |  |
| Urinary Incontinence Evaluation | Patient & Symptom Profile | `severity` | Severity | `select` | Y |  |  |
| Urinary Incontinence Evaluation | Bladder History | `bladderDiary` | Bladder Diary Review (3-Day Diary) | `textarea` | Y |  |  |
| Urinary Incontinence Evaluation | Bladder History | `riskFactors` | Risk Factors | `textarea` | Y |  |  |
| Urinary Incontinence Evaluation | Bladder History | `examination` | Physical Examination | `textarea` | Y |  |  |
| Urinary Incontinence Evaluation | Management Plan | `plan` | Assessment & Plan | `textarea` | Y |  |  |

### Urinary Incontinence — `urology_urinary_incontinence_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Urinary Incontinence — Classification and Management | Classification and Workup | `ui_type` | Incontinence Type | `select` |  |  |  |
| Urinary Incontinence — Classification and Management | Classification and Workup | `evaluation` | Initial Evaluation (history: symptom type, duration, fluid intake, medications; ICIQ-UI for severity; bladder diary 3 days; physical exam: pelvic organ prolapse (POP-Q staging), rectal tone, neurologic; UA + culture; PVR; multichannel urodynamics for: surgical planning, mixed incontinence, prior failed surgery, suspected neurogenic; renal US if PVR >300 or recurrent UTI) | `text` |  |  |  |
| Urinary Incontinence — Classification and Management | Treatment Ladder and Surgery | `conservative` | Conservative Measures (pelvic floor PT: 12-week supervised Kegel program; 65% improvement in SUI; bladder training: progressive voiding intervals for OAB (2h target); fluid management: 1.5-2L/day, avoid caffeine/alcohol; weight loss: 5-10% body weight reduction significantly reduces SUI; topical estrogen for postmenopausal atrophy (Vagifem, Premarin cream); pessary: ring or Gelhorn for SUI with prolapse; absorbent products for quality of life while pursuing definitive treatment) | `text` |  |  |  |
| Urinary Incontinence — Classification and Management | Treatment Ladder and Surgery | `surgical` | Surgical Options | `select` |  |  |  |

### Urinary Incontinence — `urology_incontinence_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Urinary Incontinence Evaluation | Incontinence Type | `incontinence_type` | Incontinence Type | `select` |  |  |  |
| Urinary Incontinence Evaluation | Incontinence Type | `leakage_frequency` | Leakage Frequency | `select` |  |  |  |
| Urinary Incontinence Evaluation | Incontinence Type | `iciq_score` | ICIQ-SF Score (0-21 — impact on QoL; mild ≤5, moderate 6-12, severe ≥13) | `number` |  |  |  |
| Urinary Incontinence Evaluation | Incontinence Type | `pvr` | Post-Void Residual (mL — >300 = overflow; measure with bladder scan) | `number` |  |  |  |
| Urinary Incontinence Evaluation | Objective Testing | `cough_stress_test` | Cough stress test positive (visible leakage on full bladder cough — confirms SUI) | `checkbox` |  |  |  |
| Urinary Incontinence Evaluation | Objective Testing | `q_tip_test` | Q-Tip Test (degrees of deflection — >30° = urethral hypermobility; complements SUI eval) | `number` |  |  |  |
| Urinary Incontinence Evaluation | Objective Testing | `urodynamics` | Urodynamics performed (if complex / prior failed surgery / OAB symptoms with possible obstruction) | `checkbox` |  |  |  |
| Urinary Incontinence Evaluation | Treatment Plan | `conservative` | Conservative (first-line: pelvic floor physical therapy × 8-12 weeks; bladder training; fluid optimization; timed voiding) | `textarea` |  |  |  |
| Urinary Incontinence Evaluation | Treatment Plan | `oab_medications` | OAB Pharmacotherapy (UUI / mixed) | `select` |  |  |  |
| Urinary Incontinence Evaluation | Treatment Plan | `surgical_sui` | Surgical Options (SUI) | `select` |  |  |  |
| Urinary Incontinence Evaluation | Treatment Plan | `sacral_neuromod` | Sacral neuromodulation (InterStim — refractory OAB / UUI / non-obstructive urinary retention) | `checkbox` |  |  |  |
| Urinary Incontinence Evaluation | Treatment Plan | `botox_bladder` | Onabotulinumtoxin A (OnabotulinumtoxinA 100U — refractory OAB/UUI; repeat q6-12 months; risk of PVR elevation) | `checkbox` |  |  |  |

## Geriatrics

### Comprehensive Geriatric Assessment — `geriatrics_comprehensive_assessment_cf`

Screen: 1 page(s) · 3 section(s) · 6 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Comprehensive Geriatric Assessment (CGA) | Functional Status Assessment | `adl_iadl` | Functional Independence Level | `select` |  |  |  |
| Comprehensive Geriatric Assessment (CGA) | Functional Status Assessment | `gait_balance` | Gait and Fall Risk Assessment (Timed Up and Go (TUG): >12 sec = high fall risk; 4-meter gait speed: <0.8 m/sec = high risk, <0.6 m/sec = severely impaired; Tinetti POMA gait/balance; STEADI fall risk tool; orthostatic vital signs — defined as SBP drop ≥20 mmHg or DBP drop ≥10 mmHg 1 minute after standing; medication review for fall risk drugs) | `text` |  |  |  |
| Comprehensive Geriatric Assessment (CGA) | Cognitive and Psychological Assessment | `cognitive_screen` | Cognitive Screening Result | `select` |  |  |  |
| Comprehensive Geriatric Assessment (CGA) | Cognitive and Psychological Assessment | `depression` | Depression Screening (GDS) | `select` |  |  |  |
| Comprehensive Geriatric Assessment (CGA) | Polypharmacy and Frailty | `beers_criteria` | Beers Criteria Review (AGS Beers Criteria 2023; high-risk medications to avoid/use-cautiously: benzodiazepines (falls, delirium), first-generation antihistamines (anticholinergic), NSAIDs (GI bleed, renal), sulfonylureas long-acting (hypoglycemia), TCAs (cardiac, anticholinergic), muscle relaxants (excessive sedation); STOPP/START criteria in Europe; document medications reviewed and deprescribed) | `text` |  |  |  |
| Comprehensive Geriatric Assessment (CGA) | Polypharmacy and Frailty | `frailty_score` | Frailty Assessment | `select` |  |  |  |

### Delirium — `delirium_assessment_cf`

Screen: 1 page(s) · 3 section(s) · 20 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Delirium Assessment | CAM Criteria | `acute_onset` | Feature 1: Acute onset or fluctuating course | `checkbox` |  |  |  |
| Delirium Assessment | CAM Criteria | `inattention` | Feature 2: Inattention | `checkbox` |  |  |  |
| Delirium Assessment | CAM Criteria | `disorganized_thinking` | Feature 3: Disorganized thinking | `checkbox` |  |  |  |
| Delirium Assessment | CAM Criteria | `altered_loc` | Feature 4: Altered level of consciousness | `checkbox` |  |  |  |
| Delirium Assessment | CAM Criteria | `cam_positive` | CAM Positive (Features 1+2 AND 3 or 4) | `checkbox` |  |  |  |
| Delirium Assessment | CAM Criteria | `delirium_subtype` | Delirium Subtype | `select` |  |  |  |
| Delirium Assessment | Contributing Factors (DELIRIUM Mnemonic) | `drugs` | Drugs (anticholinergics, opioids, benzos, steroids) | `checkbox` |  |  |  |
| Delirium Assessment | Contributing Factors (DELIRIUM Mnemonic) | `electrolytes` | Electrolyte / metabolic disturbance | `checkbox` |  |  |  |
| Delirium Assessment | Contributing Factors (DELIRIUM Mnemonic) | `lack_of_drugs` | Withdrawal (alcohol, benzodiazepines) | `checkbox` |  |  |  |
| Delirium Assessment | Contributing Factors (DELIRIUM Mnemonic) | `infection` | Infection (UTI, pneumonia, sepsis) | `checkbox` |  |  |  |
| Delirium Assessment | Contributing Factors (DELIRIUM Mnemonic) | `reduced_sensory` | Sensory impairment (vision/hearing) | `checkbox` |  |  |  |
| Delirium Assessment | Contributing Factors (DELIRIUM Mnemonic) | `urinary_retention` | Urinary retention / constipation / pain | `checkbox` |  |  |  |
| Delirium Assessment | Contributing Factors (DELIRIUM Mnemonic) | `myocardial` | Cardiopulmonary event (MI, PE, hypoxia) | `checkbox` |  |  |  |
| Delirium Assessment | Non-Pharmacologic Interventions | `reorientation` | Reorientation (clock, calendar, familiar faces) | `checkbox` |  |  |  |
| Delirium Assessment | Non-Pharmacologic Interventions | `sleep_protocol` | Sleep-wake cycle normalized (minimize nighttime interruptions) | `checkbox` |  |  |  |
| Delirium Assessment | Non-Pharmacologic Interventions | `early_mobility` | Early mobility initiated | `checkbox` |  |  |  |
| Delirium Assessment | Non-Pharmacologic Interventions | `hearing_vision_aids` | Hearing aids / glasses in use | `checkbox` |  |  |  |
| Delirium Assessment | Non-Pharmacologic Interventions | `avoid_restraints` | Physical restraints avoided | `checkbox` |  |  |  |
| Delirium Assessment | Non-Pharmacologic Interventions | `antipsychotic_used` | Low-dose antipsychotic used (haloperidol/quetiapine) for severe agitation only | `checkbox` |  |  |  |
| Delirium Assessment | Non-Pharmacologic Interventions | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Delirium — `geriatrics_delirium_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Delirium — Diagnosis, Prevention, Nonpharmacologic and Pharmacologic Management | Delirium Definition, Epidemiology, and Risk Factors | `del_f1` | Delirium Evaluation: DEFINITION DSM-5 (DISTURBANCE ATTENTION AND AWARENESS; ADDITIONAL COGNITION DISTURBANCE; DEVELOPS OVER SHORT PERIOD HOURS DAYS; FLUCTUATES OVER COURSE OF DAY; DIRECT CONSEQUENCE MEDICAL CONDITION; EPIDEMIOLOGY (14-24 pct HOSPITALIZED MEDICAL PATIENTS; 37-46 pct POST-OPERATIVE; 80 pct ICU PATIENTS MECHANICALLY VENTILATED; COMPLICATION 20-30 pct HOSPITALIZED OLDER ADULTS; OUTCOMES (INCREASED MORTALITY 6-12 MONTHS; PROLONGED HOSPITALIZATION; FUNCTIONAL DECLINE; COGNITIVE DECLINE DEMENTIA ACCELERATION; INCREASED NURSING HOME PLACEMENT; INCREASED COSTS; SUBTYPES (HYPERACTIVE: AGITATION CONFUSION HALLUCINATIONS; HYPOACTIVE 50 pct: WITHDRAWN SOMNOLENT EASILY MISSED; MIXED: FLUCTUATING BOTH; HYPOACTIVE WORSE PROGNOSIS OFTEN UNDIAGNOSED; PREDISPOSING RISK FACTORS (AGE OVER 65; DEMENTIA STRONGEST BASELINE COGNITIVE IMPAIRMENT; PRIOR DELIRIUM; FUNCTIONAL IMPAIRMENT; DEHYDRATION; SEVERITY ILLNESS COMORBIDITIES; SENSORY IMPAIRMENT VISION HEARING; ALCOHOL DEPENDENCE; PRECIPITATING FACTORS I WATCH DEATH MNEMONIC (INFECTION WITHDRAWAL ACUTE METABOLIC TRAUMA CNS PATHOLOGY HYPOXIA DEFICIENCIES ENDOCRINOPATHIES ACUTE VASCULAR TOXINS HEAVY METALS; MEDICATIONS: OPIOIDS BENZODIAZEPINES ANTICHOLINERGICS ANTIHISTAMINES STEROIDS; URINARY CATHETERIZATION PHYSICAL RESTRAINTS; IMMOBILITY; PAIN POORLY CONTROLLED; SLEEP DEPRIVATION; ENVIRONMENTAL DISORIENTATION) | `text` |  |  |  |
| Delirium — Diagnosis, Prevention, Nonpharmacologic and Pharmacologic Management | Delirium Definition, Epidemiology, and Risk Factors | `del_f2` | CAM Diagnosis Prevention and Management | `select` |  |  |  |

### Delirium Management — `geriatrics_delirium_management_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Delirium Assessment and Management | CAM Delirium Diagnosis | `cam_result` | CAM (Confusion Assessment Method) Result | `select` |  |  |  |
| Delirium Assessment and Management | CAM Delirium Diagnosis | `cam_feature1` | Feature 1: Acute onset and fluctuating course (change from baseline; waxes and wanes) | `checkbox` |  |  |  |
| Delirium Assessment and Management | CAM Delirium Diagnosis | `cam_feature2` | Feature 2: Inattention (difficulty focusing; easily distracted; cannot follow commands) | `checkbox` |  |  |  |
| Delirium Assessment and Management | CAM Delirium Diagnosis | `cam_feature3` | Feature 3: Disorganized thinking (incoherent speech; rambling; irrelevant conversation) | `checkbox` |  |  |  |
| Delirium Assessment and Management | CAM Delirium Diagnosis | `cam_feature4` | Feature 4: Altered level of consciousness (other than alert: vigilant, lethargic, stupor, coma) | `checkbox` |  |  |  |
| Delirium Assessment and Management | CAM Delirium Diagnosis | `delirium_subtype` | Delirium Subtype | `select` |  |  |  |
| Delirium Assessment and Management | Precipitating Factors (DELIRIUM Mnemonic) | `precipitants` | Identified Precipitants (Drugs/alcohol, Emotional/pain, Low O2, Infection, Retention urinary/fecal, Ictal/neurological, Underhydration/nutrition, Metabolic/endocrine) | `textarea` |  |  |  |
| Delirium Assessment and Management | Precipitating Factors (DELIRIUM Mnemonic) | `contributing_meds` | Potentially Contributing Medications (benzodiazepines, opioids, anticholinergics, steroids, H2-blockers, antihistamines, antiepileptics) | `textarea` |  |  |  |
| Delirium Assessment and Management | Non-Pharmacological Management (HELP Protocol) | `reorientation` | Reorientation: clock, calendar, familiar objects; family presence encouraged; consistent staff | `checkbox` |  |  |  |
| Delirium Assessment and Management | Non-Pharmacological Management (HELP Protocol) | `sensory` | Sensory optimization: glasses and hearing aids in place; adequate lighting (avoid bright lights at night) | `checkbox` |  |  |  |
| Delirium Assessment and Management | Non-Pharmacological Management (HELP Protocol) | `mobility` | Early mobilization: OOB to chair; ambulation TID if safe; avoid restraints (worsen delirium) | `checkbox` |  |  |  |
| Delirium Assessment and Management | Non-Pharmacological Management (HELP Protocol) | `sleep_protocol` | Sleep protocol: limit night interruptions; earplugs/eye masks; no late medications if deferrable | `checkbox` |  |  |  |
| Delirium Assessment and Management | Non-Pharmacological Management (HELP Protocol) | `pharmacological` | Pharmacological Treatment (only if safety risk; low-dose haloperidol 0.5-1mg; avoid in DLB/PD; quetiapine if Parkinsonism) | `textarea` |  |  |  |

### Dementia — `geriatrics_dementia_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Dementia — Types, Diagnosis, Pharmacotherapy, and Caregiver Support | Dementia Classification, Diagnostic Criteria, and Workup | `dem_f1` | Dementia Evaluation: EPIDEMIOLOGY (6.5 MILLION US WITH DEMENTIA; DOUBLES EVERY 5 YEARS OVER 65; 2050 PROJECTED 13 MILLION; LEADING CAUSE DISABILITY; TYPES (ALZHEIMER DISEASE AD 60-80 pct: AMYLOID PLAQUES TAU TANGLES; EPISODIC MEMORY EARLY; GRADUAL PROGRESSIVE; VASCULAR DEMENTIA 10-20 pct: STEPWISE COGNITIVE DECLINE; STROKE DISEASE; EXECUTIVE FUNCTION PROMINENT; LEWY BODY DEMENTIA LBD 10-25 pct (FLUCTUATING COGNITION; VISUAL HALLUCINATIONS; PARKINSONISM; REM SLEEP BEHAVIOR DISORDER; FALLS; NEUROLEPTIC SENSITIVITY; ALPHA-SYNUCLEIN; FRONTOTEMPORAL DEMENTIA FTD 5-10 pct (BEHAVIORAL VARIANT: PERSONALITY DISINHIBITION; PRIMARY PROGRESSIVE APHASIA LANGUAGE; YOUNG ONSET; TAU TDP-43; MIXED DEMENTIA: MULTIPLE PATHOLOGIES COMMON ELDERLY; DIAGNOSIS (CRITERIA: COGNITIVE DECLINE 2 OR MORE DOMAINS; IMPAIRS DAILY FUNCTION; NOT DELIRIUM NOT PSYCHIATRIC; NIA-AA CRITERIA AD; NEUROPSYCHOLOGICAL TESTING; COGNITIVE SCREENING (MoCA: 30 POINTS UNDER 26 CONCERN; MMSE: 30 POINTS; CDR CLINICAL DEMENTIA RATING: 0-3 SEVERITY; MONTREAL COG TEST; CLOCK DRAW; MINI-COG; WORKUP (CBC CMP TSH VIT B12 FOLATE; EXCLUDE REVERSIBLE CAUSES; RPR SYPHILIS HIV SELECTED; STRUCTURAL MRI: HIPPOCAMPAL ATROPHY AD; MULTIPLE INFARCTS VASCULAR; ASYMMETRIC FRONTAL FTD; PET AMYLOID: POSITIVE HIGHLY SPECIFIC AD; CSF AMYLOID TAU: LOW AMYLOID 42 HIGH TAU P-TAU; BIOFLUID BIOMARKERS PLASMA AMYLOID TAU GFAP NfL EMERGING; BLOOD BIOMARKERS FDA CLEARED SOME; GENETIC TESTING SELECTED YOUNG APOE4 RISK FACTOR NOT DIAGNOSTIC) | `text` |  |  |  |
| Dementia — Types, Diagnosis, Pharmacotherapy, and Caregiver Support | Dementia Classification, Diagnostic Criteria, and Workup | `dem_f2` | Pharmacotherapy BPSD and Caregiver Management | `select` |  |  |  |

### Dementia BPSD Management — `geriatrics_dementia_bpsd_cf`

Screen: 1 page(s) · 3 section(s) · 11 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Dementia: Behavioral and Psychological Symptoms (BPSD) Management | Dementia Stage and BPSD Profile | `bpsd_dementia_type` | Underlying Dementia Type | `select` |  |  |  |
| Dementia: Behavioral and Psychological Symptoms (BPSD) Management | Dementia Stage and BPSD Profile | `bpsd_cdr` | Dementia Severity (CDR or FAST Stage) | `select` |  |  |  |
| Dementia: Behavioral and Psychological Symptoms (BPSD) Management | Dementia Stage and BPSD Profile | `bpsd_symptoms` | Predominant BPSD Type | `select` |  |  |  |
| Dementia: Behavioral and Psychological Symptoms (BPSD) Management | Dementia Stage and BPSD Profile | `bpsd_triggers` | Identified Precipitating Factors | `select` |  |  |  |
| Dementia: Behavioral and Psychological Symptoms (BPSD) Management | Nonpharmacologic Management (FIRST-LINE) | `bpsd_nonpharm_approaches` | Nonpharmacologic Interventions (Always Try First) | `select` |  |  |  |
| Dementia: Behavioral and Psychological Symptoms (BPSD) Management | Nonpharmacologic Management (FIRST-LINE) | `bpsd_caregiver_assessment` | Caregiver Burden Assessment | `select` |  |  |  |
| Dementia: Behavioral and Psychological Symptoms (BPSD) Management | Pharmacologic Management | `bpsd_antipsychotic_use` | Antipsychotic Therapy (Black Box Warning in Dementia — increased mortality) | `select` |  |  |  |
| Dementia: Behavioral and Psychological Symptoms (BPSD) Management | Pharmacologic Management | `bpsd_ssri` | SSRI for Depression or Anxiety in Dementia | `select` |  |  |  |
| Dementia: Behavioral and Psychological Symptoms (BPSD) Management | Pharmacologic Management | `bpsd_cholinesterase` | Cholinesterase Inhibitor/Memantine (Cognitive Therapy Effect on BPSD) | `select` |  |  |  |
| Dementia: Behavioral and Psychological Symptoms (BPSD) Management | Pharmacologic Management | `bpsd_antipsychotic_review` | Antipsychotic Deprescribing Review | `select` |  |  |  |
| Dementia: Behavioral and Psychological Symptoms (BPSD) Management | Pharmacologic Management | `bpsd_notes` | BPSD Management Notes and Care Team Coordination | `textarea` |  |  |  |

### Dementia Care Planning — `geriatrics_dementia_care_planning_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Dementia ACP, BPSD, Safety, Caregiver Support, and End-of-Life Planning | Advance Care Planning in Dementia | `dementia_acp_overview` | Early Advance Directive Discussion While Capacity Retained, POLST/MOLST Components, Health Care Proxy Designation, and Prognostication in Dementia (ADVANCE CARE PLANNING (ACP) IN DEMENTIA: OPTIMAL TIMING: EARLY IN DISEASE COURSE while patient retains decision-making capacity; diagnosis is a trigger for ACP conversation; COMPONENTS: HEALTH CARE PROXY (HCP)/HEALTHCARE AGENT: designated decision-maker when patient loses capacity; durable power of attorney for healthcare (DPAHS); WRITTEN ADVANCE DIRECTIVE: living will; specific preferences for: CPR; mechanical ventilation; artificial nutrition/hydration; hospitalization; POLST (PHYSICIAN ORDERS FOR LIFE-SUSTAINING TREATMENT): ACTIONABLE MEDICAL ORDERS (not just directives); SECTION A (CPR): YES CPR or DNR; SECTION B (MEDICAL INTERVENTIONS): Full treatment vs. Selective treatment vs. Comfort only; SECTION C (ARTIFICIAL NUTRITION): long-term; short-term; no artificial nutrition; MOLST (MEDICAL ORDERS FOR LIFE-SUSTAINING TREATMENT): similar; state-specific terminology; FOLLOWS PATIENT ACROSS SETTINGS; POLST replaces previous verbal orders; DECISION-MAKING CAPACITY ASSESSMENT: FOUR ELEMENTS (APPELBAUM): 1) UNDERSTAND information provided (can patient repeat diagnosis + options in own words?); 2) APPRECIATE how information applies to own situation; 3) REASON logically (weigh pros/cons; communicate reasoning); 4) EXPRESS CONSISTENT CHOICE (maintain and communicate decision); CAPACITY IS DECISION-SPECIFIC: may have capacity for simple decisions but not complex; FLUCTUATING CAPACITY in dementia: assess at time of decision; INCAPACITATED PATIENT: surrogate decision-making hierarchy; HEALTHCARE AGENT first; NEXT-OF-KIN (state hierarchy: spouse; adult children; parents; siblings; etc.); DECISION STANDARDS: SUBSTITUTED JUDGMENT (what would patient have wanted?); BEST INTEREST (when wishes unknown); PROGNOSTICATION: FAST SCALE (Functional Assessment Staging Test): stage 7c+ (loss of all intelligible speech; non-ambulatory; incontinent; <6 words; cannot sit independently); BIMS (Brief Interview for Mental Status); HOSPICE ELIGIBILITY: Medicare Hospice Benefit requires prognosis <=6 months + FAST 7c+; PROGNOSIS TABLES: Alzheimer Association; clinicians often overestimate prognosis in dementia | `text` |  |  |  |
| Dementia ACP, BPSD, Safety, Caregiver Support, and End-of-Life Planning | Advance Care Planning in Dementia | `capacity_assessment` | Surrogate Decision-Making Hierarchy, Guardianship vs. Conservatorship, Dementia Crises (APS Referral for Suspected Elder Abuse), and Safety at Home Assessment | `select` |  |  |  |
| Dementia ACP, BPSD, Safety, Caregiver Support, and End-of-Life Planning | Behavioral and Psychological Symptoms of Dementia (BPSD) and End-of-Life Care | `bpsd_overview` | BPSD Prevalence (>80% of Dementia), DICE Approach (Describe-Investigate-Create-Evaluate), Nonpharmacologic First, and TEEPA SNOW Dementia Communication Approach (BEHAVIORAL AND PSYCHOLOGICAL SYMPTOMS OF DEMENTIA (BPSD): PREVALENCE: >80% of people with dementia experience BPSD; TYPES: AGITATION/AGGRESSION; DEPRESSION; ANXIETY; APATHY; PSYCHOSIS (HALLUCINATIONS; DELUSIONS; PARANOIA); WANDERING; SLEEP DISTURBANCE; SEXUAL DISINHIBITION; SUNDOWNING (late afternoon/evening worsening); IMPACT: major cause of caregiver burden + nursing home placement; ASSESSMENT: rule out DELIRIUM first (acute change = infection; medication; pain; urinary retention; constipation); PAIN ASSESSMENT (nonverbal; PAINAD scale; FLACC scale); AIDES MNEMOIRES: DICE APPROACH (KALES et al.): DESCRIBE: what specifically is the behavior; when; where; who is present; INVESTIGATE: health causes (pain; constipation; UTI; medication side effect); unmet needs (hunger; cold; lonely; bored); environmental (noise; overstimulation); CAREGIVER FACTORS (approach; communication); CREATE: individualized plan; EVALUATE: monitor response; NONPHARMACOLOGIC APPROACHES (FIRST-LINE): PERSON-CENTERED CARE: individualized; maintain dignity; autonomy; TEEPA SNOW APPROACH: communication techniques for dementia; SENSORY STIMULATION: music therapy; aromatherapy; art therapy; pet therapy; STRUCTURED ACTIVITY: meaningful occupation; reminiscence; ENVIRONMENT: reducing noise; familiar objects; adequate lighting; safe wandering spaces; CAREGIVER TRAINING: education + communication techniques; AGITATION SPECIFIC: physical activity; massage; WHITE NOISE; VALIDATION THERAPY (Naomi Feil): enter patient reality; do not correct; BEHAVIORAL CHAIN ANALYSIS: antecedent-behavior-consequence (ABC) model; SLEEP HYGIENE: routine; light exposure; limited daytime sleeping; CAREGIVER SUPPORT: self-care; respite; support groups; dementia care consultant (ECHO-Dementia; Savvy Caregiver) | `text` |  |  |  |
| Dementia ACP, BPSD, Safety, Caregiver Support, and End-of-Life Planning | Behavioral and Psychological Symptoms of Dementia (BPSD) and End-of-Life Care | `bpsd_pharmacotherapy` | Antipsychotic Black Box Warning (1.7x Death Risk Elderly Dementia), When to Use Antipsychotics (Severe Distress Threatening Self or Others), SSRIs for Depression/Agitation Citalopram CitAD Trial, and Tube Feeding Late-Stage Dementia Evidence of Harm | `select` |  |  |  |

### Dementia Visit — `geriatrics_dementia_management_cf`

Screen: 1 page(s) · 4 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Dementia Management Visit | Dementia Type and Stage | `dementia_type` | Dementia Subtype | `select` |  |  |  |
| Dementia Management Visit | Dementia Type and Stage | `fastag_stage` | FAST Stage (Functional Assessment Staging for Alzheimer) | `select` |  |  |  |
| Dementia Management Visit | Behavioral and Psychiatric Symptoms (BPSD) | `agitation` | Agitation / aggression (non-pharmacological first: redirection, sensory modulation, structured activities) | `checkbox` |  |  |  |
| Dementia Management Visit | Behavioral and Psychiatric Symptoms (BPSD) | `psychosis` | Psychosis (hallucinations, delusions) — if DLB, AVOID typical antipsychotics (high mortality risk) | `checkbox` |  |  |  |
| Dementia Management Visit | Behavioral and Psychiatric Symptoms (BPSD) | `sleep_disturbance` | Sleep disturbance / sundowning (structured sleep hygiene; melatonin low-dose; bright light therapy) | `checkbox` |  |  |  |
| Dementia Management Visit | Behavioral and Psychiatric Symptoms (BPSD) | `wandering` | Wandering / elopement risk (ID bracelet, door alarms, Safe Return program, home locks) | `checkbox` |  |  |  |
| Dementia Management Visit | Behavioral and Psychiatric Symptoms (BPSD) | `bpsd_management` | BPSD Management Plan (non-pharmacological tried first; pharmacological only if severe/refractory) | `textarea` |  |  |  |
| Dementia Management Visit | Dementia-Specific Medications | `cholinesterase_inhibitor` | Cholinesterase Inhibitor (mild-moderate AD) | `select` |  |  |  |
| Dementia Management Visit | Dementia-Specific Medications | `memantine` | Memantine (Namenda) prescribed (moderate-severe AD; NMDA receptor antagonist; can combine with ChEI) | `checkbox` |  |  |  |
| Dementia Management Visit | Dementia-Specific Medications | `lecanemab` | Anti-amyloid therapy considered (lecanemab/donanemab) — requires amyloid confirmation + ARIA monitoring MRI | `checkbox` |  |  |  |
| Dementia Management Visit | Dementia-Specific Medications | `safety_concern_driving` | Driving safety addressed (recommend driving evaluation or cessation; reported to DMV per state law if unsafe) | `checkbox` |  |  |  |
| Dementia Management Visit | Caregiver Support | `caregiver_burden` | Caregiver Burden (Zarit Caregiver Burden Scale) | `select` |  |  |  |
| Dementia Management Visit | Caregiver Support | `resources` | Caregiver Resources Connected (Alzheimer Association, adult day program, respite care, support group, legal/financial planning) | `textarea` |  |  |  |

### Elder Abuse Screen — `elder_abuse_screening_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Elder Abuse and Neglect Screening | Clinical Indicators | `unexplained_injuries` | Unexplained injuries (bruises, burns, fractures) | `checkbox` |  |  |  |
| Elder Abuse and Neglect Screening | Clinical Indicators | `inconsistent_history` | Inconsistent or implausible injury history | `checkbox` |  |  |  |
| Elder Abuse and Neglect Screening | Clinical Indicators | `poor_hygiene` | Poor hygiene / malnutrition despite adequate resources | `checkbox` |  |  |  |
| Elder Abuse and Neglect Screening | Clinical Indicators | `financial_exploitation` | Signs of financial exploitation (unpaid bills, sudden poverty) | `checkbox` |  |  |  |
| Elder Abuse and Neglect Screening | Clinical Indicators | `isolation` | Caregiver prevents private conversation with patient | `checkbox` |  |  |  |
| Elder Abuse and Neglect Screening | Clinical Indicators | `patient_fearful` | Patient appears fearful of caregiver | `checkbox` |  |  |  |
| Elder Abuse and Neglect Screening | Clinical Indicators | `inappropriate_medication` | Inappropriate medication management (over/under-dosed) | `checkbox` |  |  |  |
| Elder Abuse and Neglect Screening | Validated Screening Tool | `easi_score` | EASI Score (0-6; ≥2 = positive screen) | `number` |  |  |  |
| Elder Abuse and Neglect Screening | Validated Screening Tool | `screen_positive` | Screen positive (EASI ≥2 or clinical concern) | `checkbox` |  |  |  |
| Elder Abuse and Neglect Screening | Actions Taken | `private_interview_done` | Private interview with patient conducted (without caregiver) | `checkbox` |  |  |  |
| Elder Abuse and Neglect Screening | Actions Taken | `social_work_consult` | Social work consulted | `checkbox` |  |  |  |
| Elder Abuse and Neglect Screening | Actions Taken | `aps_reported` | Adult Protective Services (APS) report filed | `checkbox` |  |  |  |
| Elder Abuse and Neglect Screening | Actions Taken | `mandatory_reporter_obligations_met` | Mandatory reporting obligations met (per state law) | `checkbox` |  |  |  |
| Elder Abuse and Neglect Screening | Actions Taken | `safety_plan` | Safety Plan / Notes | `textarea` |  |  |  |

### Falls Prevention — `geriatrics_falls_prevention_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Falls Prevention: Multifactorial Risk Assessment, Medication Review, Exercise, and Environmental Modification | Falls Risk Assessment, History, and Clinical Evaluation | `falls_class` | Falls Epidemiology: 30% Adults Above 65 Fall Annually; 50% Above 80; Most Common Cause Injury Death Elderly; History: Number Falls Past Year; Circumstances Fall; Injury; Fear of Falling; Gait Balance Assessment: Timed Up and Go TUG Above 12s High Risk; Berg Balance Scale 0-56 Below 45 Fall Risk; Gait Speed Below 0.8m/s Poor Prognosis; 30-Second Chair Stand; 4-Stage Balance Test; Orthostatic Hypotension 20/10 Drop Within 3M Standing; POMA Tinetti 0-28; Medications Contributing: Benzodiazepines Opioids Antipsychotics Antihypertensives Antiepileptics Alpha-Blockers; Polypharmacy Above 4; FRAX 10-Year Hip Fracture Probability; Vision Cataracts Glaucoma; Foot Care | `select` |  |  |  |
| Falls Prevention: Multifactorial Risk Assessment, Medication Review, Exercise, and Environmental Modification | Falls Risk Assessment, History, and Clinical Evaluation | `falls_treatment` | Falls Prevention Interventions: Medication Review Deprescribe Benzodiazepines Opioids Antipsychotics; Beers Criteria High-Risk Medications PIMs; STOPP START Tool; Vitamin D Supplementation 800-1000 IU QD; Calcium 1200mg/day Diet Plus Supplement; Exercise Tai Chi 3x/Week 60min Otago Home Exercise Program; Balance Training Progressive Resistance; Physical Therapy; Bisphosphonate Alendronate 70mg QW Risedronate Zoledronic Acid FRAX-Guided; FRAX Calculation WHO 10-Year Hip Major Fracture Risk; Home Modification Grab Bars Bath Night Lights Remove Rugs Non-Slip; Vision Correction Cataracts Surgery; Podiatry Foot Care; Hearing Aid Cochlear; Hip Protectors; Orthostatic Hypotension Hydration Compression Stockings Midodrine Fludrocortisone -- FALLS PREVENTION INTERVENTIONS: MEDICATION REVIEW [HIGH-IMPACT; REVIEW ALL MEDICATIONS]: BEERS CRITERIA 2023 [AMERICAN GERIATRICS SOCIETY; PIMS [POTENTIALLY INAPPROPRIATE MEDICATIONS] IN ELDERLY]: HIGH-RISK FOR FALLS: BENZODIAZEPINES [ALL: DIAZEPAM; LORAZEPAM; TEMAZEPAM; CLONAZEPAM; Z-DRUGS [ZOLPIDEM; ZALEPLON; ESZOPICLONE]; STRONG AVOID REGARDLESS DOSE]; OPIOIDS [ALL OLDER ADULTS HIGH FALL RISK; DOSE-DEPENDENT]; ANTIPSYCHOTICS [TYPICAL+ATYPICAL; ORTHOSTASIS SEDATION]; FIRST-GEN ANTIHISTAMINES [DIPHENHYDRAMINE BENADRYL; SEDATING ANTICHOLINERGIC]; ALPHA-1 BLOCKERS [TAMSULOSIN TERAZOSIN; ORTHOSTASIS]; TRICYCLICS [AMITRIPTYLINE NORTRIPTYLINE; ANTICHOLINERGIC ORTHOSTASIS]; ANTIEPILEPTICS [GABAPENTIN PREGABALIN; SEDATION DIZZINESS]; STOPP/START TOOL [EUROPEAN VALIDATED ALTERNATIVE BEERS; STOPP = INAPPROPRIATE; START = MISSING BENEFICIAL]; DEPRESCRIBING [SLOW TAPER BENZO; BENZO WITHDRAWAL SEIZURES; OPIOID TAPER SCHEDULE; CONSULT PHARMACIST]; VITAMIN D AND CALCIUM: VITAMIN D [800-1000 IU/DAY; REDUCE FALLS 19% TRIALS; REDUCE FRACTURE; TARGET 25-OH-D ABOVE 20-30 ng/mL; DEFICIENCY EXTREMELY COMMON ELDERLY]; CALCIUM [1200 mg/DAY TOTAL; DIET PREFERRED [DAIRY; FORTIFIED]; SUPPLEMENT IF INSUFFICIENT; CARBONATE WITH FOOD; CITRATE WITHOUT FOOD]; EXERCISE [MOST EFFECTIVE SINGLE INTERVENTION]: TAI CHI [3X/WEEK SESSIONS; BALANCE IMPROVEMENT; RCT EVIDENCE FALL REDUCTION 48%; MOST STUDIED; GROUP CLASS OR HOME VIDEO; SUSTAINED MOTIVATION]; OTAGO EXERCISE PROGRAM [HOME-BASED; PHYSIOTHERAPIST-PRESCRIBED; STRENGTHENING+BALANCE; 4-6 INITIAL VISITS+HOME; REDUCES FALLS 35%]; PROGRESSIVE RESISTANCE TRAINING [LOWER EXTREMITY STRENGTHENING; ANKLE KNEE HIP]; BALANCE TRAINING [ROMBERG; TANDEM; SINGLE LEG; UNSTABLE SURFACE]; PHYSICAL THERAPY [INDIVIDUALIZED ASSESSMENT+PROGRAM; WALKING AIDS CANE WALKER; PROPER FIT]; OSTEOPOROSIS MANAGEMENT [FRAX CALCULATOR WHO; 10-YEAR PROBABILITY HIP+MAJOR FRACTURE; PHARMACOTHERAPY THRESHOLD VARIES]; BISPHOSPHONATES [MOST COMMON FIRST-LINE]: ALENDRONATE [FOSAMAX; 70 mg PO QW; TAKE FASTING 30 MIN BEFORE FOOD+WATER ONLY; STAY UPRIGHT 30 MIN; ESOPHAGEAL ULCER RISK]; RISEDRONATE [ACTONEL; 35 mg QW OR 150 mg QM]; ZOLEDRONIC ACID [RECLAST; 5 mg IV ANNUAL; CONVENIENT ADHERENCE; ACUTE PHASE REACTION FIRST DOSE]; DENOSUMAB [PROLIA; RANK-L INHIBITOR; 60 mg SQ Q6M; REBOUND FRACTURE RISK ON DISCONTINUATION; PREFER NOT TO STOP]; ROMOSOZUMAB [EVENITY; ANABOLIC+ANTI-RESORPTIVE; 210 mg SQ QM x12; CARDIOVASCULAR RISK CAUTION]; TERIPARATIDE [FORTEO; PTH ANALOG; ANABOLIC; SEVERE OSTEOPOROSIS; 20 mcg SQ QD; 2Y LIMIT]; HOME SAFETY MODIFICATION [OCCUPATIONAL THERAPY HOME VISIT]: INSTALL GRAB BARS [TOILET; SHOWER; BATHTUB]; ADEQUATE LIGHTING [NIGHTLIGHTS BEDROOM BATHROOM HALLWAY]; REMOVE HAZARDS [THROW RUGS CLUTTER CORDS]; NON-SLIP MATS SHOWER STRIPS; RAISE TOILET SEAT; HAND RAILS STAIRWAYS BOTH SIDES; VISION [CATARACTS SURGERY REDUCES FALLS; BIFOCAL AVOID OUTSIDE STAIRS; SINGLE VISION DISTANCE GLASSES OUTDOOR]; HEARING [AID IF DEFICIT]; FOOTWEAR [FIRM RUBBER SOLES; SECURE HEEL; LOW FLAT; AVOID SLIPPERS]; HIP PROTECTORS [REDUCES HIP FRACTURE 60% IF WORN; COMPLIANCE POOR; NURSING HOME POPULATIONS] | `text` |  |  |  |
| Falls Prevention: Multifactorial Risk Assessment, Medication Review, Exercise, and Environmental Modification | Falls Prevention Management Notes | `falls_mgmt_notes` | Falls Prevention Notes and Geriatrics/Physical Therapy/Occupational Therapy Home Assessment/Pharmacy Medication Review/Endocrinology Osteoporosis/Ophthalmology/Audiology/Podiatry/Neurology/Primary Care/Social Work Coordination | `textarea` |  |  |  |

### Falls Risk — `falls_risk_cf`

Screen: 1 page(s) · 4 section(s) · 20 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Falls Risk Assessment | Fall History | `falls_12m` | Falls in Past 12 Months | `number` |  |  |  |
| Falls Risk Assessment | Fall History | `injurious_fall` | Injurious fall (fracture, laceration, head injury) | `checkbox` |  |  |  |
| Falls Risk Assessment | Fall History | `circumstances` | Circumstances of Most Recent Fall | `textarea` |  |  |  |
| Falls Risk Assessment | Risk Factors | `orthostatic_hypotension` | Orthostatic hypotension confirmed (≥20 mmHg SBP drop) | `checkbox` |  |  |  |
| Falls Risk Assessment | Risk Factors | `vision_impairment` | Vision impairment | `checkbox` |  |  |  |
| Falls Risk Assessment | Risk Factors | `lower_extremity_weakness` | Lower extremity weakness | `checkbox` |  |  |  |
| Falls Risk Assessment | Risk Factors | `neuropathy` | Peripheral neuropathy | `checkbox` |  |  |  |
| Falls Risk Assessment | Risk Factors | `cognitive_impairment` | Cognitive impairment | `checkbox` |  |  |  |
| Falls Risk Assessment | Risk Factors | `psychotropic_meds` | Psychotropic medications (benzodiazepines, antipsychotics, opioids) | `checkbox` |  |  |  |
| Falls Risk Assessment | Risk Factors | `antihypertensives` | Antihypertensives contributing | `checkbox` |  |  |  |
| Falls Risk Assessment | Risk Factors | `home_hazards` | Home environment hazards identified | `checkbox` |  |  |  |
| Falls Risk Assessment | Functional Assessments | `tug` | TUG Test (seconds; >12 = high risk) | `number` |  |  |  |
| Falls Risk Assessment | Functional Assessments | `30s_cst` | 30-Second Chair Stand Test (reps) | `number` |  |  |  |
| Falls Risk Assessment | Functional Assessments | `sppb` | Short Physical Performance Battery (SPPB, 0-12) | `number` |  |  |  |
| Falls Risk Assessment | Fall Prevention Interventions | `pt_balance` | PT for balance and strength training ordered | `checkbox` |  |  |  |
| Falls Risk Assessment | Fall Prevention Interventions | `med_review` | Medication reconciliation / deprescribing done | `checkbox` |  |  |  |
| Falls Risk Assessment | Fall Prevention Interventions | `vitamin_d` | Vitamin D supplementation (≥800 IU/day) | `checkbox` |  |  |  |
| Falls Risk Assessment | Fall Prevention Interventions | `home_safety_eval` | Home safety evaluation ordered (OT) | `checkbox` |  |  |  |
| Falls Risk Assessment | Fall Prevention Interventions | `hip_protectors` | Hip protectors offered | `checkbox` |  |  |  |
| Falls Risk Assessment | Fall Prevention Interventions | `notes` | Assessment and Plan | `textarea` |  |  |  |
