# CF Tracking — Field-Level Detail (part 26 of 40)

Companion to [PracticeForceOneCFTracking](PracticeForceOneCFTracking). Domains in this part: **Nephrology**, **RCM**, **Dermatology**.

Every field of every published CF definition in these domains, exactly as the runtime renders it (read live from `/api/form-configurations`). `bind` is the write target when the definition overrides the field id.

## Nephrology

### CKD Management — `ckd_management_cf`

Screen: 1 page(s) · 3 section(s) · 17 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| CKD Management Visit | Patient & CKD Staging | `patientId` | Patient | `typeahead` | Y |  |  |
| CKD Management Visit | Patient & CKD Staging | `visitDate` | Visit Date | `date` | Y |  |  |
| CKD Management Visit | Patient & CKD Staging | `provider` | Provider (Nephrologist / PCP) | `typeahead` | Y |  |  |
| CKD Management Visit | Patient & CKD Staging | `ckdCause` | Primary CKD Etiology | `select` | Y |  |  |
| CKD Management Visit | Patient & CKD Staging | `ckdStage` | CKD Stage (KDIGO 2022) | `select` | Y |  |  |
| CKD Management Visit | Kidney Function & Labs | `creatinine` | Creatinine (mg/dL) | `number` | Y |  |  |
| CKD Management Visit | Kidney Function & Labs | `gfr` | eGFR (mL/min/1.73m2) | `number` | Y |  |  |
| CKD Management Visit | Kidney Function & Labs | `uacr` | Urine Albumin-to-Creatinine Ratio (mg/g) | `number` |  |  |  |
| CKD Management Visit | Kidney Function & Labs | `bun` | BUN (mg/dL) | `number` |  |  |  |
| CKD Management Visit | Kidney Function & Labs | `potassium` | Potassium (mEq/L) | `number` |  |  |  |
| CKD Management Visit | Kidney Function & Labs | `bicarb` | Bicarbonate (mEq/L) | `number` |  |  |  |
| CKD Management Visit | Kidney Function & Labs | `hemoglobin` | Hemoglobin (g/dL) | `number` |  |  |  |
| CKD Management Visit | Kidney Function & Labs | `pth` | PTH (pg/mL) | `number` |  |  |  |
| CKD Management Visit | Kidney Function & Labs | `labNarrative` | Lab Interpretation | `textarea` | Y |  |  |
| CKD Management Visit | CKD Management Plan | `medications` | Kidney-Protective Medications | `textarea` | Y |  |  |
| CKD Management Visit | CKD Management Plan | `dialysisPrep` | Dialysis / Transplant Preparation (if GFR < 30) | `textarea` |  |  |  |
| CKD Management Visit | CKD Management Plan | `nextLabs` | Monitoring Plan | `textarea` | Y |  |  |

### CKD Management — `nephrology_ckd_management_cf`

Screen: 1 page(s) · 3 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| CKD Management: KDIGO Staging, Slowing Progression RAAS SGLT2i Finerenone, Anemia Mineral Bone Disease, and Dialysis Planning | CKD Diagnosis: KDIGO Staging eGFR Albuminuria, Risk Classification, Cause Identification | `ckd_class` | CKD KDIGO 2024 Classification: Staging by eGFR G: G1 Above 90 Normal or High; G2 60-89 Mildly Decreased; G3a 45-59 Mild Moderately; G3b 30-44 Moderate Severely; G4 15-29 Severely Decreased; G5 Below 15 Kidney Failure; Albuminuria Categories A: A1 Below 30 Normal Mildly Increased; A2 30-299 Moderately Increased; A3 Above 300 Severely Increased; Staging G+A Combined Risk: G1A1 Low Risk; G3bA3 Very High Risk; Risk Color Map Green Low Yellow Moderate Orange High Red Very High; Cause Identification Etiology: Diabetic Nephropathy Most Common 40%; Hypertensive Nephrosclerosis 25%; IgA Nephropathy; Focal Segmental Glomerulosclerosis FSGS; Lupus Nephritis Class III-V; Polycystic Kidney Disease PKD; Tubulointerstitial; Analgesic; Obstruction; PIGN; mTOR ANCA Associated; Diabetic Kidney Disease DKD: Albuminuria A2-A3 Without Other Explanation; Retinopathy Association; No Hematuria Typically; Biopsy Not Always Needed Typical DKD Presentation; Hypertensive Nephrosclerosis: Long-Standing Poorly Controlled HTN; Normal or Mildly Increased Albuminuria; Bland Sediment; Glomerulonephritis GN: Hematuria Proteinuria Dysmorphic RBC; ANA ANCA Anti-GBM Complement Testing; Biopsy Required Diagnosis; CKD Progression Markers: eGFR Slope Decline Rate Above 5 ml/min/1.73m2/Year Rapid; Proteinuria Increasing Worse Prognosis; UACR Target Below 300 Diabetic CKD; Below 500 IgAN; HbA1c Control Below 7%; BP Control Below 130/80 | `select` |  |  |  |
| CKD Management: KDIGO Staging, Slowing Progression RAAS SGLT2i Finerenone, Anemia Mineral Bone Disease, and Dialysis Planning | CKD Diagnosis: KDIGO Staging eGFR Albuminuria, Risk Classification, Cause Identification | `ckd_workup` | CKD Workup and Progression Risk Assessment | `text` |  |  |  |
| CKD Management: KDIGO Staging, Slowing Progression RAAS SGLT2i Finerenone, Anemia Mineral Bone Disease, and Dialysis Planning | CKD Treatment: Progression Slowing RAAS SGLT2i Finerenone, Anemia ESA, MBD, and Dialysis Preparation | `ckd_treatment` | CKD Treatment Progression Slowing: BP Target Below 130/80 All; Below 120/70 Albuminuria Above 30; ACE Inhibitor or ARB All CKD with Albuminuria Above 30; Titrate Maximum Tolerated; Monitor K+ Cr First 2-4 Weeks; SGLT2 Inhibitors: Dapagliflozin DAPA-CKD CKD With or Without Diabetes: 50% Relative Risk Reduction Kidney Failure or Death; Canagliflozin CREDENCE DKD; Empagliflozin EMPA-KIDNEY Any CKD Above 300 uACR or eGFR 20-45 Any Cause; eGFR Above 20 To Start; May Continue Lower; Finerenone Non-Steroidal MRA Kerendia: FIDELIO-DKD FIGARO-DKD Type 2 DKD; Albuminuria Plus Diabetes; Reduces Kidney Failure 23% Relative; Cardiovascular CV Benefit Also; Potassium Monitor K+ Above 4.8 Hold; GLP-1 Receptor Agonists: Semaglutide FLOW Trial CKD Endpoint; Glucose Control HbA1c Below 7%; Protein 0.8 g/kg Reduce Progression; Sodium Below 2g Low Sodium Renoprotective; GFR-Guided Drug Dosing Pharmacy; Metformin Continue to eGFR 30 Restart Above 45; Anemia CKD: ESA Erythropoiesis Stimulating Agents: Epoetin Alfa Darbepoetin Alfa; Target Hgb 10-11.5 g/dL NOT Above 13; Iron Replete First Ferritin Above 200 TSAT Above 20; IV Iron Preferred CKD Dialysis; Oral Iron Non-Dialysis; Roxadustat HIF-PHI FDA 2023 Non-Dialysis CKD Anemia; CKD Mineral Bone Disease MBD: Phosphate Restriction Diet; Phosphate Binders Calcium Carbonate Sevelamer Lanthanum; Active Vitamin D Calcitriol Paricalcitol; Cinacalcet Sensipar Calcimimetic Secondary Hyperparathyroidism; Target PTH 2-9x ULN HD; Bicarbonate Supplementation Oral If Below 22; Dialysis Preparation eGFR Below 20: AV Fistula AVF Surgery 6-12M Before Needed; Avoid Arm Veins; Peritoneal Dialysis PD Patient Education Choice; Transplant Evaluation All Candidates; Hospice Conservative Kidney Management Selected Patients | `select` |  |  |  |
| CKD Management: KDIGO Staging, Slowing Progression RAAS SGLT2i Finerenone, Anemia Mineral Bone Disease, and Dialysis Planning | CKD Treatment: Progression Slowing RAAS SGLT2i Finerenone, Anemia ESA, MBD, and Dialysis Preparation | `ckd_notes_detail` | CKD Management Plan and Notes: Cause of CKD, KDIGO Stage GxAx, eGFR Current and Trend Slope, UACR Current, BP Targets, ACE-I ARB Dose, SGLT2i Dapagliflozin Empagliflozin Canagliflozin, Finerenone Kerendia, GLP-1 RA Plan, Hemoglobin ESA Iron Saturation, PTH Calcium Phosphate CKD-MBD, Bicarbonate Supplementation, Dialysis Planning AVF PD Transplant Timeline, Nephrology Referral, KFRE Risk, Coordination Notes | `textarea` |  |  |  |
| CKD Management: KDIGO Staging, Slowing Progression RAAS SGLT2i Finerenone, Anemia Mineral Bone Disease, and Dialysis Planning | CKD Management Notes | `ckd_mgmt_notes` | CKD Management Notes and Nephrology Specialist CKD Care/Transplant Surgery Evaluation/Vascular Surgery AVF Creation/Peritoneal Dialysis Nurse Training/Dialysis Center Selection/Endocrinology Diabetes DKD Management/Cardiology CKD Cardiorenal/Hematology Anemia Refractory/Dietitian Renal Diet Phosphate Protein/Pharmacy Nephrotoxin Dose Adjustment/Palliative Care Conservative Kidney Management/Social Work Dialysis Planning/Coordination Notes | `textarea` |  |  |  |

### CKD Progression / RRT Prep — `nephrology_ckd_progression_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| CKD Progression Slowing and RRT Preparation | CKD Staging and Risk | `ckd_stage` | CKD Stage (KDIGO 2012) | `select` |  |  |  |
| CKD Progression Slowing and RRT Preparation | CKD Staging and Risk | `slowing_strategies` | CKD Progression Slowing (ACEi or ARB first-line for diabetic and non-diabetic CKD with proteinuria — reduces UPCR 35-40% and GFR decline; AVOID dual RAAS blockade (ACEi+ARB hyperkalemia/AKI, ALTITUDE/ONTARGET); SGLT2i: empagliflozin/dapagliflozin reduce ESKD regardless diabetes status; BP target <130/80 mmHg; salt restriction; glycemic target HbA1c 7-7.5% for DKD (ACCORD, ADVANCE); smoking cessation; avoid NSAIDs; iodinated contrast nephropathy prevention (hydration + hold metformin); anemia: iron repletion first (IV iron preferred CKD ≥3b if TSAT <30%)) | `text` |  |  |  |
| CKD Progression Slowing and RRT Preparation | RRT Modality Planning | `rrt_modality` | RRT Modality Selection | `select` |  |  |  |

### CKD Renoprotection — `nephrology_ckd_renoprotection_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| CKD Renoprotection — Staging, Risk, and Evidence-Based Therapy | CKD Staging and Risk Assessment | `ckd_f1` | CKD Staging KDIGO: G1 eGFR 90+ (With Kidney Damage Markers); G2 60-89; G3a 45-59; G3b 30-44; G4 15-29; G5 Under 15 (Kidney Failure); ALBUMINURIA: A1 UACR Under 30; A2 30-300 (Moderately Increased); A3 Over 300 (Severely Increased or Nephrotic Over 3500); GFR + ALBUMINURIA Grid Determines Progression Risk (CGA Green/Yellow/Orange/Red); EGFR DECLINE RATE: Rapid = Over 5 mL/min/1.73m2/year or Greater Than 25% in 12 Months (Investigate Superimposed Cause); REFERRAL: GFR Under 30; UACR Over 300; Rapid Decline; Uncertain Diagnosis; AKI; Hypertension Refractory; KDIGO HEAT MAP: High and Very High Risk (Orange-Red) = Prioritize Nephroprotection; KIDNEY FAILURE RISK EQUATION: 2-Year and 5-Year Risk Using Age; Sex; GFR; UACR; CARDIOVASCULAR RISK: CKD = Independent CVD Risk Factor; eGFR Under 45 = High Cardiovascular Risk Equivalent; UACR Elevated + Low eGFR = Highest CVD Risk | `text` |  |  |  |
| CKD Renoprotection — Staging, Risk, and Evidence-Based Therapy | CKD Staging and Risk Assessment | `ckd_f2` | CKD Renoprotective Hierarchy: ACEi or ARB First-Line UACR Over 300 (REDUCES UACR 30-40%; Slow GFR Decline; Use Even if Not Hypertensive); SGLT2 Inhibitor Add-On eGFR Above 20-25 (CREDENCE Canagliflozin; DAPA-CKD Dapagliflozin; EMPA-KIDNEY Empagliflozin - All Reduced Kidney Failure; Works Regardless Diabetes); Finerenone Add-On DKD if Potassium Under 4.8 (FIDELIO-DKD; FIGARO-DKD; Reduces UACR and Kidney Failure; Non-Steroidal MRA Lower Hyperkalemia Than Spironolactone); BP Target Under 120 Systolic If Tolerated | `select` |  |  |  |
| CKD Renoprotection — Staging, Risk, and Evidence-Based Therapy | CKD Complications and Special Populations | `ckd_f3` | CKD Complications Management: ANEMIA: EPO Deficiency; Target Hgb 10-11.5 g/dL (NOT Higher; TREAT Study); Ferritin Over 200 and Transferrin Sat Over 20% Before ESA; IV Iron (Ferric Carboxymaltose; IRONMAN Trial) Superior to Oral for CKD; SECONDARY HYPERPARATHYROIDISM: PTH Elevation; Restrict Phosphorus; Phosphate Binders (Calcium Carbonate; Sevelamer; Lanthanum); Vitamin D Analogs (Calcitriol; Paricalcitol; Doxercalciferol); Calcimimetics (Cinacalcet; Etelcalcetide) for High PTH; METABOLIC ACIDOSIS: Sodium Bicarbonate 0.5-1 mEq/kg/day (Target Bicarb Over 22; NIDDK CARB Trial; May Slow CKD Progression); VADADUSTAT or DAPRODUSTAT (HIF-PHI): Oral Alternative to ESA; FDA 2023; Non-Inferior ESA Dialysis; Concern MACE Events; HYPERKALEMIA: Low Potassium Diet; Patiromer or Sodium Zirconium Cyclosilicate (Allows Continued RAAS Blockade); HYPERPHOSPHATEMIA: Dietary Restriction Under 800 mg/day; Phosphate Binders With Meals | `text` |  |  |  |
| CKD Renoprotection — Staging, Risk, and Evidence-Based Therapy | CKD Complications and Special Populations | `ckd_f4` | CKD Cardiovascular and Transition Planning: CARDIOVASCULAR: CKD + Diabetes + CVD = Triple High Risk; Statin All CKD Stages 50+ or Cardiovascular History; SHARP Trial Simvastatin + Ezetimibe Reduces CV Events CKD (NOT Dialysis); AVOID FIBRATES With Low eGFR; Aspirin Secondary Prevention Only; BLOOD PRESSURE: Multiple Agents Required (ACEi/ARB + CCB + Diuretic Sequence); Avoid NSAIDs; Chlorthalidone Effective eGFR 30+ (CLICK Trial); PROTEIN: 0.8 g/kg/day NON-Dialysis CKD (Avoid High Protein; Amino Acid Catabolism Increases Azotemia); DIALYSIS PLANNING: Refer Nephrology eGFR Under 30; AV Fistula or Graft Creation eGFR 15-20 (Avoid Peripherals Dominant Arm); Peritoneal vs. Hemodialysis Shared Decision (PD Equivalent Outcomes First 2 Years; Home Advantage); TRANSPLANT: Refer eGFR Under 20; Living Donor Preferred; Preemptive If Available | `text` |  |  |  |

### Complement TMA/aHUS/TTP — `nephrology_complement_mediated_tma_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Thrombotic Microangiopathy — TTP vs. HUS vs. aHUS vs. MAHA | TMA Classification and MAHA Workup | `tma_class` | TMA Diagnosis Framework and Differential (THROMBOTIC MICROANGIOPATHY (TMA): DEFINITION: triad of MAHA (microangiopathic hemolytic anemia) + thrombocytopenia + end-organ dysfunction; MAHA HALLMARKS: elevated LDH; low/absent haptoglobin; SCHISTOCYTES on peripheral smear (>2 per HPF or >1%); DAT (Coombs) NEGATIVE (distinguishes from autoimmune hemolytic anemia); CAUSES OF TMA: (1) TTP (Thrombotic Thrombocytopenic Purpura): ADAMTS13 <10% (severe deficiency) + inhibitor; (2) STEC-HUS (Shiga toxin-associated): E. coli O157:H7 or O104:H4; bloody diarrhea prodrome; children; (3) ATYPICAL HUS (aHUS): complement dysregulation; NO STEC; NO severe ADAMTS13 deficiency; genes: CFH, CFI, C3, MCP (CD46), THBD, CFB, CFHR1-5; (4) SECONDARY TMA: pregnancy (HELLP, TTP); HIV; transplant (TA-TMA); drugs (quinine, clopidogrel, ticlopidine, calcineurin inhibitors, VEGF-targeted); malignancy; antiphospholipid syndrome; DIC (NOT typical TMA — fibrinogen low, PT/PTT prolonged; TMA: fibrinogen normal); DIAGNOSTIC PRIORITY: SEND ADAMTS13 FIRST before plasma exchange; anti-ADAMTS13 IgG antibody (inhibitor); level <10% = TTP; 10-50% = may be non-TTP TMA; STEC CULTURE: O157:H7; STEC toxin; bloody diarrhea context) | `text` |  |  |  |
| Thrombotic Microangiopathy — TTP vs. HUS vs. aHUS vs. MAHA | TMA Classification and MAHA Workup | `adamts13_ttp` | TTP — ADAMTS13 Deficiency and Plasma Exchange | `select` |  |  |  |
| Thrombotic Microangiopathy — TTP vs. HUS vs. aHUS vs. MAHA | aHUS and Complement Blockade | `ahus` | Atypical HUS Pathophysiology and Genetic Testing (ATYPICAL HUS (aHUS): PATHOPHYSIOLOGY: dysregulation of ALTERNATIVE COMPLEMENT PATHWAY; loss-of-function: CFH (complement factor H: main regulator) CFI, MCP (CD46), THBD; gain-of-function: C3, CFB; CFHR mutations: CFHR1-3 deletion (associated with anti-CFH antibodies); CLINICAL: severe AKI (dialysis in 50%); MAHA + thrombocytopenia (may be MILD initially); EXTRARENAL TMA: CNS (seizures, stroke), cardiac, GI, pulmonary; RECURRENCE AFTER RENAL TRANSPLANT: HIGH (CFH mutations 80%; CFI 45%; C3/CFB 50%; MCP-associated: low recurrence); DIAGNOSIS: EXCLUDE TTP (ADAMTS13 >=10%) + EXCLUDE STEC; COMPLEMENT PANEL: C3, C4, CH50, AH50, CFH level, CFI level, anti-CFH antibodies, MCP on leukocytes; GENETIC TESTING: sequencing of CFH, CFI, MCP, C3, CFB, THBD, CFHRs; results take weeks — DO NOT WAIT before starting treatment; anti-CFH antibodies (auto-immune aHUS): RITUXIMAB + plasma exchange; SCID/HSCT in children with MCP mutations; SECONDARY aHUS-LIKE: calcineurin inhibitor toxicity (tacrolimus, cyclosporine); VEGF-targeted drugs (bevacizumab, sunitinib); pregnancy (postpartum); transplant-associated TMA (TA-TMA) | `text` |  |  |  |
| Thrombotic Microangiopathy — TTP vs. HUS vs. aHUS vs. MAHA | aHUS and Complement Blockade | `eculizumab` | Eculizumab and Ravulizumab for aHUS | `select` |  |  |  |

### Dialysis Access — `dialysis_access_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Dialysis Access Assessment | Current Access | `access` | Access Type | `select` |  |  |  |
| Dialysis Access Assessment | Current Access | `access_site` | Access Site (e.g. Left RC-AVF) | `text` |  |  |  |
| Dialysis Access Assessment | Current Access | `access_age_months` | Age of Access (months) | `number` |  |  |  |
| Dialysis Access Assessment | Current Access | `dialysis_modality` | Dialysis Modality | `select` |  |  |  |
| Dialysis Access Assessment | Access Function | `kt_v` | Kt/V (most recent) | `number` |  |  |  |
| Dialysis Access Assessment | Access Function | `blood_flow_rate` | Blood Flow Rate (mL/min) | `number` |  |  |  |
| Dialysis Access Assessment | Access Function | `thrill_palpable` | Thrill palpable (AVF/AVG) | `checkbox` |  |  |  |
| Dialysis Access Assessment | Access Function | `bruit_present` | Bruit present on auscultation | `checkbox` |  |  |  |
| Dialysis Access Assessment | Access Function | `stenosis_signs` | Signs of stenosis (prolonged bleeding, high venous pressure) | `checkbox` |  |  |  |
| Dialysis Access Assessment | Access Function | `infection_signs` | Signs of access infection | `checkbox` |  |  |  |
| Dialysis Access Assessment | Plan | `imaging_ordered` | Doppler/fistulogram ordered | `checkbox` |  |  |  |
| Dialysis Access Assessment | Plan | `intervention_plan` | Intervention Plan | `select` |  |  |  |
| Dialysis Access Assessment | Plan | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Dialysis Access — `nephrology_dialysis_access_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Dialysis Access and Adequacy — Hemodialysis, Peritoneal Dialysis, and Complications | Hemodialysis Access and Adequacy Targets | `dial_f1` | Dialysis Evaluation: INDICATIONS (ESRD GFR UNDER 15; UREMIC SYMPTOMS PERICARDITIS ENCEPHALOPATHY COAGULOPATHY; REFRACTORY FLUID OVERLOAD; REFRACTORY HYPERKALEMIA; REFRACTORY ACIDOSIS; TIMING: ASYMPTOMATIC START NOT PROVEN BETTER EARLY; SYMPTOM-GUIDED PREFERRED; HEMODIALYSIS HD VASCULAR ACCESS (ARTERIOVENOUS FISTULA AVF: NATIVE VESSEL RADIAL BRACHIAL ARTERY CEPHALIC BASILIC VEIN ANASTOMOSIS; PREFERRED FISTULA FIRST CATHETER LAST PARADIGM; 3-4 MONTHS MATURATION TIME; HIGHEST PATENCY LOWEST INFECTION RATE; CANNULATION NEEDLE INSERTION; AVF SURVEILLANCE FLOW MEASUREMENT; ARTERIOVENOUS GRAFT AVG: PROSTHETIC MATERIAL PTFE; BRIDGE FISTULA NOT MATURED Or POOR VESSELS; SHORTER MATURATION 3-4 WEEKS; HIGHER THROMBOSIS INFECTION RATE THAN AVF; TUNNELED CUFFED DIALYSIS CATHETER: JUGULAR INTERNAL SUBCLAVIAN FEMORAL; IMMEDIATE USE; HIGHEST INFECTION SEPSIS RISK; AVOID SUBCLAVIAN CENTRAL STENOSIS; BACTEREMIA: STAPH AUREUS MOST COMMON CATHETER; TREAT 6 WEEKS BACTEREMIA; REMOVE CATHETER FUNGAL; DIALYSIS ADEQUACY HEMODIALYSIS (KT/V TARGET MINIMUM 1.2 PER SESSION; URR UREA REDUCTION RATIO OVER 65 pct; THREE TIMES WEEKLY CONVENTIONAL 4 HOURS; NOCTURNAL OR SHORT DAILY EXTENDED DOSING; HIGH-FLUX MEMBRANES; ONLINE HEMODIAFILTRATION HDF; ACCESS THROMBOSIS MANAGEMENT DECLOT; ANGIOPLASTY STENOSIS; VEIN MAPPING PLANNING) | `text` |  |  |  |
| Dialysis Access and Adequacy — Hemodialysis, Peritoneal Dialysis, and Complications | Hemodialysis Access and Adequacy Targets | `dial_f2` | Peritoneal Dialysis and Complications | `select` |  |  |  |

### Dialysis Initiation (HD vs. PD) — `nephrology_dialysis_initiation_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Dialysis Initiation — Timing, Modality Selection, and Vascular Access | CKD Stage and Dialysis Timing | `ckd_staging` | CKD Staging and Preparation (CKD G4 (eGFR 15-29): nephrology referral mandatory; KDIGO 2022; discuss RRT options; all modalities presented; CKD G5 (eGFR <15): initiation planning; refer vascular surgery for AV fistula creation (maturation 6-8 weeks minimum, ideally 6 months); Kt/V monitoring; uremic symptoms: nausea, pruritus, encephalopathy = initiation triggers; WHEN TO INITIATE: symptom-driven rather than eGFR threshold; IDEAL-K trial (2010): early (eGFR 10-14) vs. late (eGFR 5-7) initiation: NO survival benefit; current practice: wait for symptoms OR eGFR 5-9 without symptoms; precipitous decline may require earlier; medications adjust: avoid NSAIDs, dose-adjust renally-cleared drugs) | `text` |  |  |  |
| Dialysis Initiation — Timing, Modality Selection, and Vascular Access | CKD Stage and Dialysis Timing | `hd_vs_pd` | Modality Selection — HD vs. PD | `select` |  |  |  |
| Dialysis Initiation — Timing, Modality Selection, and Vascular Access | Vascular Access Planning and CKD Complications | `fistula_planning` | AV Fistula Creation and Planning (KDOQI 2019: fistula first initiative; radiocephalic (wrist) first choice; brachiocephalic; transposed brachiobasilic (2-stage); vein mapping (US): cephalic vein >=2.5 mm, radial artery >=2 mm; vein depth <6 mm ideal; CVC avoidance critical (associated with 3x higher infection rate + central vein stenosis); temporary femoral CVC: use with dialysis initiation if no access; subclavian CVC: AVOID (central vein stenosis 50% → destroys ipsilateral upper extremity access potential); internal jugular: preferred tunneled site; fistula maturation: 6-8 weeks minimum; 6-month ideal; steal syndrome: pain/paresthesia hand post-fistula creation; banding or DRIL procedure) | `text` |  |  |  |
| Dialysis Initiation — Timing, Modality Selection, and Vascular Access | Vascular Access Planning and CKD Complications | `ckd_complications` | CKD Mineral Bone Disease and Anemia | `select` |  |  |  |

### FSGS and Minimal Change Disease — `nephrology_podocytopathy_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Podocytopathy — FSGS, MCD, Sparsentan, Cyclosporine, Genetics | FSGS and MCD Diagnosis | `podocyte_dx` | FSGS Columbia Classification, MCD vs. Primary FSGS, and Nephrotic Syndrome Workup (PODOCYTOPATHY OVERVIEW: NEPHROTIC SYNDROME: TRIAD: proteinuria >3.5 g/day (or PCR >3500 mg/g); HYPOALBUMINEMIA <3.5 g/dL; EDEMA; plus HYPERLIPIDEMIA + LIPIDURIA; MINIMAL CHANGE DISEASE (MCD): most common nephrotic syndrome in children; adults: 10-15%; LIGHT MICROSCOPY: normal; ELECTRON MICROSCOPY: diffuse foot process effacement (>80%); IF: negative; SECONDARY CAUSES: NSAIDs; lithium; lymphoma (Hodgkin); TREATMENT: high-dose steroids (see below); EXCELLENT prognosis (90% CR); FOCAL SEGMENTAL GLOMERULOSCLEROSIS (FSGS): COLUMBIA CLASSIFICATION: FSGS-NOS (not otherwise specified); TIP LESION (best prognosis); COLLAPSING VARIANT (worst; HIV; parvovirus; drug; genetic); PERIHILAR; CELLULAR; BIOPSY: segmental sclerosis in subset of glomeruli; IF: IgM + C3 in sclerosing segments (non-specific); ELECTRON MICROSCOPY: foot process effacement variable; PRIMARY (IDIOPATHIC) FSGS: circulating permeability factor (suPAR, CLCF1); SECONDARY FSGS: ADAPTIVE (hyperfiltration): obesity; reduced nephron mass (single kidney; reflux nephropathy); maladaptive; low-grade proteinuria; hypertrophic glomeruli; GENETIC FSGS: NPHS2 (podocin); WT1; INF2; ACTN4; TRPC6; TESTING: genetic panel all patients <=30 years or family history or steroid resistance; VIRAL: HIV-associated nephropathy (HIVAN); collapsing FSGS; parvovirus B19; DRUG: heroin nephropathy; pamidronate; MEMBRANOUS NEPHROPATHY: anti-PLA2R antibody; DIAGNOSIS: URINE PCR or 24h protein; albumin; lipid panel; COMPLEMENT: normal in primary nephrotic; low C3/C4 = secondary; SEROLOGY: ANA, HIV, hepatitis B/C; RENAL ULTRASOUND; BIOPSY: all adults with nephrotic syndrome | `text` |  |  |  |
| Podocytopathy — FSGS, MCD, Sparsentan, Cyclosporine, Genetics | FSGS and MCD Diagnosis | `fsgs_workup` | Surace Permeability Factor Testing, Secondary FSGS Evaluation, and Kidney Biopsy | `select` |  |  |  |
| Podocytopathy — FSGS, MCD, Sparsentan, Cyclosporine, Genetics | FSGS and MCD Treatment | `steroid_protocol` | High-Dose Prednisone Protocol, Steroid Resistance, and Cyclosporine/Tacrolimus (TREATMENT OF PRIMARY NEPHROTIC SYNDROME: MINIMAL CHANGE DISEASE (MCD) FIRST-LINE: PREDNISONE 1 mg/kg/day (max 80 mg) for 4-16 weeks; RESPONSE: 80-90% COMPLETE REMISSION within 4-8 weeks; DEFINITION COMPLETE REMISSION: urine PCR <200 mg/g or protein <0.3 g/day; DEFINITION PARTIAL REMISSION: 50% reduction and protein <3.5 g/day; RELAPSE: 50-75% relapse after initial response; FREQUENTLY RELAPSING MCD (>=2 relapses within 6 months or >=4 within 12 months): CALCINEURIN INHIBITOR (CNI): cyclosporine or tacrolimus; MYCOPHENOLATE MOFETIL (MMF); CYCLOPHOSPHAMIDE; RITUXIMAB; PRIMARY FSGS FIRST-LINE: PREDNISONE 1 mg/kg/day (max 80 mg) for 4-6 months (KDIGO 2021: high-dose steroids); STEROID RESISTANCE (SR-FSGS): NO REMISSION after 4-6 months steroids; CALCINEURIN INHIBITORS: CYCLOSPORINE 3-5 mg/kg/day (target trough 100-200 ng/mL): RESPONSE: 70% achieve remission; 50% relapse when stopped; DEPENDENT on CNI; TACROLIMUS: 0.1-0.2 mg/kg/day (trough 5-10 ng/mL); similar efficacy to cyclosporine; less gingival hyperplasia + hirsutism; COMBINATION: low-dose steroids + CNI for steroid-resistant; MYCOPHENOLATE MOFETIL (MMF): 1.5-2 g/day; second-line; more for relapsing; RITUXIMAB: anti-CD20; EMERGING for steroid-dependent and frequently relapsing; ABATACEPT (CTLA4-Ig): some cases with apolipoprotein L1 FSGS; GALACTOSE: preoperative and recurrence prevention; MONITORING: serum creatinine + proteinuria monthly; drug levels for CNI; blood pressure; EDEMA MANAGEMENT: LOOP DIURETICS (furosemide); low-sodium diet | `text` |  |  |  |
| Podocytopathy — FSGS, MCD, Sparsentan, Cyclosporine, Genetics | FSGS and MCD Treatment | `sparsentan` | Sparsentan DUPLEX Trial and IgA Nephropathy Sparsentan | `select` |  |  |  |

### Glomerulonephritis — `glomerulonephritis_cf`

Screen: 1 page(s) · 3 section(s) · 17 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Glomerulonephritis Evaluation | Presentation | `creatinine` | Creatinine (mg/dL) | `number` |  |  |  |
| Glomerulonephritis Evaluation | Presentation | `egfr` | eGFR | `number` |  |  |  |
| Glomerulonephritis Evaluation | Presentation | `urine_rbc_casts` | RBC casts on urinalysis | `checkbox` |  |  |  |
| Glomerulonephritis Evaluation | Presentation | `proteinuria_nephrotic` | Nephrotic-range proteinuria (>3.5g/day) | `checkbox` |  |  |  |
| Glomerulonephritis Evaluation | Presentation | `hematuria` | Hematuria present | `checkbox` |  |  |  |
| Glomerulonephritis Evaluation | Presentation | `edema` | Edema present | `checkbox` |  |  |  |
| Glomerulonephritis Evaluation | Presentation | `hypertension` | New or worsening hypertension | `checkbox` |  |  |  |
| Glomerulonephritis Evaluation | Serologic Workup | `anca_positive` | ANCA positive (PR3 or MPO) | `checkbox` |  |  |  |
| Glomerulonephritis Evaluation | Serologic Workup | `anti_gbm` | Anti-GBM positive | `checkbox` |  |  |  |
| Glomerulonephritis Evaluation | Serologic Workup | `low_complement` | Low complement (C3/C4) | `checkbox` |  |  |  |
| Glomerulonephritis Evaluation | Serologic Workup | `anti_dsdna` | Anti-dsDNA elevated (lupus) | `checkbox` |  |  |  |
| Glomerulonephritis Evaluation | Serologic Workup | `asot_elevated` | ASO titer elevated (post-streptococcal) | `checkbox` |  |  |  |
| Glomerulonephritis Evaluation | Serologic Workup | `hep_b_hep_c` | Hepatitis B or C associated | `checkbox` |  |  |  |
| Glomerulonephritis Evaluation | Biopsy and Treatment | `biopsy_done` | Renal biopsy performed | `checkbox` |  |  |  |
| Glomerulonephritis Evaluation | Biopsy and Treatment | `biopsy_result` | Biopsy Result (if done) | `select` |  |  |  |
| Glomerulonephritis Evaluation | Biopsy and Treatment | `immunosuppression` | Immunosuppressive Therapy | `select` |  |  |  |
| Glomerulonephritis Evaluation | Biopsy and Treatment | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Glomerulonephritis — `nephrology_glomerulonephritis_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Glomerulonephritis: Classification, Biopsy Interpretation, and Targeted Immunotherapy | GN Diagnosis, Biopsy Classification, and Serologic Workup | `gn_class` | GN Classification: Nephrotic Syndrome Protein Above 3.5g Edema Hypoalbuminemia Hyperlipidemia Lipiduria; Nephritic Hematuria RBC Casts Hypertension AKI; IgA Oxford MEST-C M1E1S1T2C1; ANCA MPO PR3 Pauci-Immune; Anti-GBM Goodpasture; MN PLA2R Spiking; MCD Minimal Change; FSGS APOL1 Podocytopathy; MPGN C3 Glomerulopathy | `select` |  |  |  |
| Glomerulonephritis: Classification, Biopsy Interpretation, and Targeted Immunotherapy | GN Diagnosis, Biopsy Classification, and Serologic Workup | `gn_treatment` | GN Treatment: MCD Prednisone 1mg/kg 8-16W 80% Remission Cyclophosphamide Tacrolimus Relapse; FSGS Prednisone RTX Cyclosporine Sparsentan APOL1 High-Risk; MN Rituximab MENTOR 2x1000mg Anti-PLA2R Titer; ANCA Cyclophosphamide IV NIH or RTX RAVE; Avacopan ADVOCATE 30mg BID; Anti-GBM Pulse Steroids Cyclophosphamide Plasmapheresis; Dialysis -- GN TARGETED TREATMENT BY TYPE: MINIMAL CHANGE DISEASE [MCD; MOST COMMON NEPHROTIC ADULTS BELOW 30Y; PODOCYTE EFFACEMENT ON EM; NORMAL LM; NEGATIVE IF]: INDUCTION [PREDNISONE 1 mg/kg/DAY OR 2 mg/kg EVERY OTHER DAY; MAX 80 mg; COMPLETE REMISSION 80% AT 8-16 WEEKS; TAPER SLOWLY OVER 6 MONTHS]; RELAPSE [FREQUENT; STEROID-SENSITIVE RELAPSING; STEROID-DEPENDENT]: CYCLOPHOSPHAMIDE [2-2.5 mg/kg/DAY PO x8-12 WEEKS; SUSTAINED REMISSION; GONADOTOXIC]; RITUXIMAB [375 mg/m2 x4 OR 1000 mg x2; EMERGING FIRST-LINE FREQUENT RELAPSING]; TACROLIMUS [0.05-0.1 mg/kg/DAY; CNHB; MONITOR LEVELS; TAPER SLOWLY]; MYCOPHENOLATE [SECOND-LINE]; SECONDARY MCD CAUSES [NSAIDS; LYMPHOMA HODGKIN; HIV; NSAID-INDUCED; TREAT UNDERLYING]; FSGS [FOCAL SEGMENTAL GLOMERULOSCLEROSIS; PODOCYTOPATHY; PRIMARY VS SECONDARY VS GENETIC]: APOL1 HIGH-RISK [G1/G2 VARIANTS AFRICAN DESCENT; COLLAPSING FSGS HIV; MALADAPTIVE FORMS]; PRIMARY FSGS TREATMENT [PREDNISONE 1 mg/kg/DAY UP TO 16 WEEKS; PARTIAL/COMPLETE REMISSION 30-40%]; STEROID-RESISTANT [CALCINEURIN INHIBITORS: CYCLOSPORINE 3-5 mg/kg/DAY; TACROLIMUS; CYCLOPHOSPHAMIDE; MYCOPHENOLATE; RITUXIMAB]; SPARSENTAN [DUPLEX TRIAL FSGS PROMISING]; MEMBRANOUS NEPHROPATHY [MN; SUBEPITHELIAL DEPOSITS; PRIMARY VS SECONDARY]: ANTI-PLA2R [PRIMARY MARKER; TITER GUIDES TREATMENT]; SECONDARY [HBV HEPATITIS B; NSAIDS; MALIGNANCY [COLON; LUNG; BREAST]; SLE; CHECK BEFORE TREATING]; CONSERVATIVE [RISK STRATIFY; LOW-RISK PROTEIN BELOW 4 g/G STABLE GFR: SUPPORTIVE ONLY; MODERATE-HIGH RISK: TREAT]; RITUXIMAB [MENTOR NEJM 2019: RTX 1000 mg IV x2 DOSES 6M APART SUPERIOR CYCLOSPORINE AT 24M; COMPLETE/PARTIAL REMISSION 60%; ANTI-PLA2R MONITORING GUIDE; FDA NOT APPROVED BUT STANDARD]; TACROLIMUS+MMF [MODIFIED PONTICELLI]; ANCA VASCULITIS GLOMERULONEPHRITIS [RAPIDLY PROGRESSIVE GN; CRESCENTIC]: INDUCTION REMISSION: RITUXIMAB [RAVE NEJM 2010: RTX = CYCLOPHOSPHAMIDE; NON-INFERIOR; SUPERIOR FOR RELAPSING AND PR3+; 375 mg/m2 WEEKLY x4 OR 500-1000 mg x2; PREFERRED]; CYCLOPHOSPHAMIDE [0.5-1.0 g/m2 IV Q3W NIH PROTOCOL; OR 2 mg/kg PO DAILY; EUVAS PROTOCOLS; BLADDER TOXICITY MESNA]; STEROIDS [METHYLPREDNISOLONE PULSE 500-1000 mg x3 DAYS; THEN PREDNISONE 1 mg/kg/DAY TAPER]; AVACOPAN [CCYNE; C5a RECEPTOR ANTAGONIST; ADVOCATE NEJM 2021: AVACOPAN 30 mg BID NON-INFERIOR PREDNISONE INDUCTION; SUPERIOR SUSTAINED REMISSION AT 52W [65.7% vs 54.9%]; REDUCED STEROID TOXICITY; FDA 2021 COMBINED WITH CYC OR RTX; 30 mg BID]; MAINTENANCE: RITUXIMAB Q6M x18-24 MONTHS [SUPERIOR AZATHIOPRINE MAINRITSAN]; AZATHIOPRINE; ANTI-GBM [GOODPASTURE]: PLASMAPHERESIS [60% PLASMA EXCHANGE DAILY x14 OR UNTIL ANTIBODY NEGATIVE]; PULSE STEROIDS; CYCLOPHOSPHAMIDE; DIALYSIS [CREATININE ABOVE 6-7; DIALYSIS-DEPENDENT POOR RENAL RECOVERY; LUNG HEMORRHAGE LIFE-THREATENING TREAT REGARDLESS]; ANTI-GBM NEGATIVE WITHIN 3-4 WEEKS; NO RELAPSE TYPICALLY [UNLIKE ANCA]; TRANSPLANT ONLY ANTI-GBM NEGATIVE 6+ MONTHS | `text` |  |  |  |
| Glomerulonephritis: Classification, Biopsy Interpretation, and Targeted Immunotherapy | GN Management Notes | `gn_mgmt_notes` | Glomerulonephritis Management Notes and Nephrology/Pathology/Rheumatology/Pharmacy/Nursing/Dialysis/Transplant/Plasmapheresis Coordination | `textarea` |  |  |  |

### Hyperkalemia — `nephrology_hyperkalemia_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hyperkalemia — Emergency Management and Prevention | Causes, ECG, and Treatment Steps | `hk_f1` | Hyperkalemia Evaluation: DEFINITION AND ETIOLOGY (NORMAL SERUM K PLUS 3.5-5.0 mEq/L; HYPERKALEMIA OVER 5.5 mEq/L MILD; OVER 6.0 MODERATE; OVER 6.5 SEVERE; LIFE-THREATENING OVER 7.0 Or ANY With ECG Changes; PSEUDOHYPERKALEMIA: HEMOLYSIS SAMPLE; THROMBOCYTOSIS PLATELETS RELEASE K; LEUKOCYTOSIS WBC RELEASE; REPEAT SAMPLE BEFORE TREATING If No ECG Changes And Clinical Context Low; ETIOLOGY 3 MECHANISMS (EXCESS INTAKE: DIETARY HIGH K DIET SUPPLEMENTS; DECREASED EXCRETION MOST COMMON CAUSE: RENAL FAILURE CKD AKI REDUCED GFR; PRIMARY HYPOALDOSTERONISM ADDISON DISEASE; HYPORENINEMIC HYPOALDOSTERONISM TYPE 4 RTA DIABETES OBSTRUCTIVE NEPHROPATHY; MEDICATIONS RAAS: ACE INHIBITORS ARBs ALDOSTERONE ANTAGONISTS SPIRONOLACTONE EPLERENONE; HEPARIN; NSAIDS REDUCE RENIN; TMP-SMX K-SPARING Effect; TRANSCELLULAR SHIFT FROM ICF TO ECF: ACIDOSIS METABOLIC H+ Enters Cell K Exits; INSULIN DEFICIENCY DKA K Exits Cell No Insulin Push In; BETA-BLOCKADE Non-Selective Blocks Beta-2 Catecholamine K Uptake; DIGOXIN TOXICITY Blocks Na-K-ATPase; CELL LYSIS CRUSH INJURY RHABDO TUMOR LYSIS HEMOLYSIS Intracellular K Release; HYPERGLYCEMIA HYPEROSMOLARITY Osmotic Pull Water And K From Cell; CLINICAL FEATURES (GENERALLY ASYMPTOMATIC EARLY; MUSCLE WEAKNESS Ascending; FATIGUE MALAISE; PARESTHESIAS; PALPITATIONS; CARDIAC ARREST VENTRICULAR FIBRILLATION SEVERE; ECG CHANGES (EARLIEST PEAKED NARROW T WAVES; PR PROLONGATION; WIDE QRS COMPLEX; SINE WAVE PATTERN LATE EMERGENCY IMMINENT ARREST; P WAVE ABSENT; VENTRICULAR FIBRILLATION ASYSTOLE FATAL; ECG CHANGES DO NOT ALWAYS CORRELATE Serum Level; ABSENT ECG CHANGES NOT SAFE If Level Very High; CHECK ECG IMMEDIATELY On Any Hyperkalemia Diagnosis; LABS: COMPREHENSIVE METABOLIC PANEL CMP; URINE K UA OSMOL CREATININE; ALDOSTERONE RENIN IF CHRONIC; POTASSIUM EXCRETION FRACTION TTKG; ABG ACID-BASE STATUS; DIGOXIN LEVEL IF ON DIGOXIN) | `text` |  |  |  |
| Hyperkalemia — Emergency Management and Prevention | Causes, ECG, and Treatment Steps | `hk_f2` | Emergency Treatment Steps and Prevention | `select` |  |  |  |

### Hyperkalemia Management — `nephrology_hyperkalemia_management_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hyperkalemia — ECG Recognition, Acute Tx, and K+ Binders | Recognition and ECG Findings | `ecg_signs` | Hyperkalemia ECG Progression (MILD: 5.5-6.0 mEq/L: peaked/tall narrow T waves (first ECG sign); MODERATE: 6.0-6.5 mEq/L: peaked T waves + prolonged PR interval + widening QRS + loss of P waves; SEVERE >=6.5 mEq/L: sinusoidal pattern (wide QRS merges with T wave); pre-terminal; bradycardia; complete heart block; ventricular fibrillation; PSEUDO-HYPERKALEMIA: hemolysis in tube (most common — repeat; spin immediately); thrombocytosis (>1 million platelets — get plasma K+); extreme leukocytosis; prolonged tourniquet; CAUSES: ACE-I/ARB + kidney disease; RAAS inhibitors + spironolactone combination; heparin (aldosterone inhibition); NSAIDs; trimethoprim (amiloride-like); calcineurin inhibitors (cyclosporine, tacrolimus); succinylcholine (K+ release from muscle); transfusions; adrenal insufficiency; type IV RTA (hypoaldosteronism/diabetic nephropathy); cellular shift (acidosis, insulin deficiency, beta-blockers, rhabdomyolysis); DISTRIBUTION: chronic kidney disease most common cause; dialysis non-compliance) | `text` |  |  |  |
| Hyperkalemia — ECG Recognition, Acute Tx, and K+ Binders | Recognition and ECG Findings | `etiology` | Hyperkalemia Etiology and RAAS Medications | `select` |  |  |  |
| Hyperkalemia — ECG Recognition, Acute Tx, and K+ Binders | Acute Treatment and Chronic Prevention | `acute_tx` | Stepwise Hyperkalemia Treatment (STEP 1: CARDIAC STABILIZATION (if ECG changes or K+ >6.5): CALCIUM GLUCONATE 1g IV over 2-3 min; onset 1-3 min; duration 30-60 min; does NOT lower potassium; stabilizes cardiac membrane; CALCIUM CHLORIDE (3x more calcium but more caustic): if central line available; REPEAT if no ECG improvement in 5 min; STEP 2: SHIFT INTO CELLS: INSULIN 10 units regular IV + GLUCOSE 50g (1 amp D50W) simultaneously; onset 15-20 min; duration 4-6h; lowers K+ by 0.5-1.0 mEq/L; monitor glucose Q30-60 min (hypoglycemia in 10-15% — continue dextrose drip); ALBUTEROL 10-20 mg nebulized (high-dose; 4-8x regular dose): onset 15-20 min; lowers K+ by 0.5-1.0 mEq/L; ADDITIVE TO INSULIN-GLUCOSE; AVOID in ACS; SODIUM BICARBONATE: only beneficial in metabolic acidosis (drives K+ into cells); minimal effect in normal acid-base; STEP 3: ELIMINATION: FUROSEMIDE if adequate urine output; KAYEXALATE (sodium polystyrene sulfonate): slower onset; risk of intestinal necrosis (in post-op, bowel disease); DIALYSIS: most rapid definitive treatment for severe persistent hyperkalemia; STEP 4: prevent recurrence | `text` |  |  |  |
| Hyperkalemia — ECG Recognition, Acute Tx, and K+ Binders | Acute Treatment and Chronic Prevention | `potassium_binders` | New Potassium Binders and Chronic Management | `select` |  |  |  |

### Hypertensive CKD — `nephrology_hypertensive_ckd_cf`

Screen: 1 page(s) · 2 section(s) · 10 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| CKD Progression Prevention and Hypertensive Nephropathy | CKD Staging and Risk Stratification | `ckd_etiology` | Primary Etiology of CKD | `select` |  |  |  |
| CKD Progression Prevention and Hypertensive Nephropathy | CKD Staging and Risk Stratification | `ckd_kdigo_stage` | KDIGO CKD Classification (GFR + Albuminuria) | `select` |  |  |  |
| CKD Progression Prevention and Hypertensive Nephropathy | CKD Staging and Risk Stratification | `ckd_proteinuria` | Proteinuria Quantification and Target — spot urine ACR (albumin-to-creatinine ratio): preferred method; ACR below 30 mg/g: normal; 30-300: moderately increased; above 300: severely increased; 24-hour urine protein more accurate for heavy proteinuria (above 3 g/day: nephrotic); urine protein electrophoresis for myeloma; treatment target: ACR reduction by 40-50% with RAAS blockade (ACEi or ARB); residual proteinuria above 500-700 mg/g despite RAAS + SGLT2i: add sparsentan or finerenone; nonsteroidal MRA (finerenone) reduces proteinuria by additional 30% | `text` |  |  |  |
| CKD Progression Prevention and Hypertensive Nephropathy | Disease-Modifying and Supportive Therapy | `ckd_raas` | RAAS Blockade (ACEi or ARB) | `select` |  |  |  |
| CKD Progression Prevention and Hypertensive Nephropathy | Disease-Modifying and Supportive Therapy | `ckd_sglt2i` | SGLT2 Inhibitors for CKD | `select` |  |  |  |
| CKD Progression Prevention and Hypertensive Nephropathy | Disease-Modifying and Supportive Therapy | `ckd_finerenone` | Finerenone (Kerendia) — Nonsteroidal MRA | `select` |  |  |  |
| CKD Progression Prevention and Hypertensive Nephropathy | Disease-Modifying and Supportive Therapy | `ckd_bp_management` | Blood Pressure Targets in CKD | `select` |  |  |  |
| CKD Progression Prevention and Hypertensive Nephropathy | Disease-Modifying and Supportive Therapy | `ckd_anemia` | CKD Anemia Management | `select` |  |  |  |
| CKD Progression Prevention and Hypertensive Nephropathy | Disease-Modifying and Supportive Therapy | `ckd_dialysis_prep` | Dialysis Preparation and Transplant Timing | `select` |  |  |  |
| CKD Progression Prevention and Hypertensive Nephropathy | Disease-Modifying and Supportive Therapy | `ckd_notes` | CKD Management Notes and Nephrology/Cardiology/Endocrinology/Transplant Coordination | `textarea` |  |  |  |

### Hyponatremia — `nephrology_hyponatremia_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hyponatremia — Classification, Workup, and Correction | Evaluation and Management | `hypo_f1` | Hyponatremia Evaluation: DEFINITION Na UNDER 135 mEq/L (MILD 130-135; MODERATE 125-130; SEVERE Under 125; ACUTE Under 48H; CHRONIC Over 48H Or Unknown; STEP 1 PLASMA OSMOLALITY (HYPOOSMOLAR HYPONATREMIA Most Common True; ISOTONIC PSEUDOHYPONATREMIA Hyperlipidemia Hyperproteinemia Lab Artifact Direct ISE Not Affected; HYPERTONIC HYPONATREMIA Glucose Mannitol Glycine Hypertonic Draws Water Out; GLUCOSE CORRECTION Add 1.6 mEq/L Na Per 100 mg/dL Glucose Above 100; STEP 2 URINE OSMOLALITY IF HYPOOSMOLAR: UOSM UNDER 100 Maximally Dilute = Excess Water Intake Psychogenic Polydipsia Tea And Toast Low Solute Beer Potomania; UOSM OVER 100 Non-Maximally Dilute = ADH Active; STEP 3 VOLUME STATUS AND URINE SODIUM: HYPOVOLEMIC HYPONATREMIA UOSM Over 100 (UNa UNDER 20 Extra-Renal Loss Diarrhea Vomiting Burns; UNa OVER 20 Renal Loss Diuretics Cerebral Salt Wasting Addison Disease Aldosterone; EUVOLEMIC HYPONATREMIA UOSM Over 100 UNa Over 20 (SIADH Most Common; Hypothyroidism Screen TSH; Adrenal Insufficiency Screen AM Cortisol; SIADH CAUSES: CNS Meningitis Stroke Tumor SAH; Pulmonary Pneumonia Cancer TB PEEP; Medications SSRIs SNRIs TCA Carbamazepine Oxcarbazepine Cyclophosphamide NSAIDs Desmopressin Opioids; Malignancy SCLC Pancreas; Postoperative; HYPERVOLEMIC HYPONATREMIA UOSM Over 100 (UNa UNDER 20 CHF Cirrhosis Nephrotic; UNa OVER 20 ACUTE KIDNEY INJURY AKI CKD; FENA OR UNa Interpretation In Context Of Diuretics); SIADH DIAGNOSIS BARTTER-SCHWARTZ CRITERIA: Serum Osm Under 275; Urine Osm Over 100; Clinical Euvolemia; Urine Na Over 40; Normal Thyroid Adrenal; Not On Diuretics; Low Uric Acid Helps; CEREBRAL SALT WASTING CSW Distinguish From SIADH (Hypovolemic Volume Depleted; Higher Urine Volume; CNS Injury SAH; TREAT With NS Not Fluid Restriction) | `text` |  |  |  |
| Hyponatremia — Classification, Workup, and Correction | Evaluation and Management | `hypo_f2` | Treatment and Correction Rate Rules | `select` |  |  |  |

### Hyponatremia and Hypernatremia — `nephrology_electrolyte_hyponatremia_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hyponatremia — Osmolality, SIADH, Tolvaptan, Correction Rate | Hyponatremia Classification and Workup | `hypo_dx` | Serum Osmolality Approach, Urine Sodium Cutoffs, and Volume Status Assessment (HYPONATREMIA CLASSIFICATION: DEFINITION: serum sodium <135 mEq/L; SERUM OSMOLALITY (Posm) FIRST STEP: ISOTONIC HYPONATREMIA (Posm 280-295): PSEUDOHYPONATREMIA; artifact; triglycerides >1500 mg/dL; paraprotein; ACTUAL SODIUM NORMAL; labs report falsely low; HYPOTONIC HYPONATREMIA (Posm <280): TRUE hyponatremia; most cases; further classify by VOLUME STATUS; HYPERTONIC HYPONATREMIA (Posm >295): hyperglycemia; mannitol; contrast; sodium drops 1.6 mEq/L per 100 mg/dL rise in glucose (Katz correction); HYPOTONIC HYPONATREMIA CLASSIFICATION BY VOLUME STATUS: HYPERVOLEMIC HYPONATREMIA: edematous states; URINE SODIUM <20 mEq/L: heart failure; cirrhosis; nephrotic syndrome (dilutional; sodium-avid); URINE SODIUM >20 mEq/L: advanced kidney disease (AKI/CKD); EUVOLEMIC HYPONATREMIA (clinically normal volume): URINE OSMOLALITY >100 mOsm/kg: SIADH; hypothyroidism; adrenal insufficiency (cortisol deficiency); URINE OSMOLALITY <100 mOsm/kg: primary polydipsia; beer potomania; HYPOVOLEMIC HYPONATREMIA: volume depleted; URINE SODIUM <20 mEq/L: EXTRARENAL LOSSES (vomiting; diarrhea; sweating; burns); GI losses; URINE SODIUM >20 mEq/L: RENAL LOSSES: diuretics (thiazide; more than loop); salt-wasting nephropathy; cerebral salt wasting; THYROID STATUS: hypothyroidism can cause euvolemic hyponatremia (decreased CO + decreased water excretion); CORTISOL: glucocorticoid deficiency impairs free water excretion; ACTH STIMULATION: if adrenal insufficiency suspected; CORRECTION FORMULA: ADROGUE-MADIAS equation; infusate sodium + potassium compared to serum sodium; predicted change per liter infused; FREE WATER DEFICIT (hypernatremia): TBW x (serum Na/140 - 1) | `text` |  |  |  |
| Hyponatremia — Osmolality, SIADH, Tolvaptan, Correction Rate | Hyponatremia Classification and Workup | `siadh` | SIADH Diagnostic Criteria, SIADH Causes, and Cerebral vs. SIADH Salt Wasting Distinction | `select` |  |  |  |
| Hyponatremia — Osmolality, SIADH, Tolvaptan, Correction Rate | Hyponatremia Treatment and Rate of Correction | `hypo_correction` | Maximum Correction Rate, ODS (Osmotic Demyelination Syndrome), Tolvaptan, and 3% Saline Protocol (HYPONATREMIA TREATMENT: CORRECTION RATE: MAXIMUM SAFE: 10-12 mEq/L per 24 hours; 18 mEq/L per 48h; HIGH-RISK ODS: correction >8-10 mEq/L per 24h = risk of OSMOTIC DEMYELINATION SYNDROME (ODS; formerly central pontine myelinolysis + extrapontine); ODS RISK FACTORS: severe hyponatremia (<120 mEq/L); chronic hyponatremia (>48h); alcoholism; malnutrition; liver disease; hypokalemia; OVERCORRECTION: if sodium rises >10-12 mEq/L in 24h = RELOWERING; RELOWERING PROTOCOL: 5% dextrose IV + desmopressin (DDAVP) 2 mcg IV Q6-8h; slows rate; monitor Q2-4h sodium; SYMPTOMATIC SEVERE HYPONATREMIA (SEIZURE; COMA; RESPIRATORY FAILURE): 3% HYPERTONIC SALINE: 150 mL IV bolus over 20 min; repeat x2 if no improvement; TARGET: raise sodium 5 mEq/L then reassess; THEN: slower correction to maintain <10-12 mEq/L/24h; 3% SALINE RATE CALCULATION: Adrogue-Madias formula; approximately 1-2 mL/kg/h 3% saline; MILD-MODERATE SYMPTOMATIC: fluid restriction + treat underlying cause; CHRONIC ASYMPTOMATIC HYPONATREMIA (SIADH): FLUID RESTRICTION: primary treatment; restrict total fluid <1000-1200 mL/day; SALT TABLETS: increase osmolar load; UREA: increases urine osmole excretion; DEMECLOCYCLINE: blocks renal ADH action; nephrotoxic; rarely used; TOLVAPTAN (SAMSCA; JYNARQUE): ORAL V2 RECEPTOR ANTAGONIST; aquaresis (free water excretion without sodium loss); FDA 2009 for SIADH + HF + cirrhosis (SAMSCA); JYNARQUE: for autosomal dominant PKD; SALT-1 SALT-2 TRIALS: tolvaptan vs. placebo in hyponatremia; SODIUM NORMALIZATION in 30-80%; HEPATOTOXICITY BLACK BOX WARNING: AVOID in liver disease >30 days or underlying liver disease; LIVER FUNCTION MONITORING; DOSE: start 15 mg QD; may increase to 30 or 60 mg QD; DO NOT RESTRICT FLUID (risk hypernatremia); CONIVAPTAN (VAPRISOL): IV V1a+V2 antagonist; hospital only; SATAVAPTAN: discontinued (liver toxicity) | `text` |  |  |  |
| Hyponatremia — Osmolality, SIADH, Tolvaptan, Correction Rate | Hyponatremia Treatment and Rate of Correction | `hypernatremia` | Hypernatremia Causes, Free Water Deficit Calculation, and Central vs. Nephrogenic Diabetes Insipidus | `select` |  |  |  |

### IgA Nephropathy — `nephrology_igan_management_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| IgA Nephropathy: Diagnosis, Risk Stratification, and Targeted Therapy | IgAN Diagnosis, Oxford Classification, and Risk Stratification | `igan_class` | Renal Biopsy Diagnosis: Oxford MEST-C Mesangial M0/M1, Endocapillary E0/E1, Segmental Sclerosis S0/S1, Tubular Atrophy T0-T2, Crescents C0-C2; 2-Year eGFR Decline Prediction | `select` |  |  |  |
| IgA Nephropathy: Diagnosis, Risk Stratification, and Targeted Therapy | IgAN Diagnosis, Oxford Classification, and Risk Stratification | `igan_raas` | IgAN Supportive Care: ACEi/ARB Proteinuria Below 1g Target, BP Below 130/80, Fish Oil, SGLT2i Dapagliflozin, Tonsillectomy -- IgAN SUPPORTIVE CARE (ALL PATIENTS): RAAS BLOCKADE [GOLD STANDARD FIRST STEP IN ALL IgAN; TARGET: PROTEINURIA BELOW 0.5-1 g/day]: ACEi [RAMIPRIL; LISINOPRIL; PERINDOPRIL; START AT LOW DOSE; TITRATE TO MAXIMUM TOLERATED; MONITOR K + CREATININE; DUAL RAAS NOT RECOMMENDED; COMBINATION RAAS INCREASES AKI + HYPERKALEMIA WITHOUT ADDED BENEFIT]; ARB [LOSARTAN; VALSARTAN; IRBESARTAN; ALTERNATIVE TO ACEi; SOME PREFER ARB IN COUGH]; BLOOD PRESSURE [TARGET BELOW 130/80 mmHg; BELOW 120/80 IF TOLERATED IN HIGH-RISK]; MAXIMIZE RAAS BEFORE ADDING THERAPY [MINIMUM 3-6 MONTHS]; FISH OIL [OMEGA-3 FATTY ACIDS; VARIOUS DOSING [3-4 g EPA/DHA/DAY]; TORONTO IgAN STUDY + META-ANALYSES: MODEST BENEFIT; RENOPROTECTIVE MECHANISM [ANTI-INFLAMMATORY; REDUCES TXA2; PLATELET AGGREGATION]; LOW RISK; WIDELY USED AS ADJUNCT; NOT IN ISN 2021 AS MANDATORY BUT COMMON PRACTICE]; SGLT2 INHIBITORS [DAPAGLIFLOZIN DAPA-CKD + EMPAGLIFLOZIN EMPA-KIDNEY: BOTH SHOW BENEFIT IN CKD + ALBUMINURIA INCLUDING IgAN SUBGROUPS; REDUCE PROTEINURIA + GFR DECLINE; ADD ON TOP OF RAAS; ISN 2021: RECOMMEND WHERE APPROVED FOR CKD]; LIPID CONTROL [STATINS; DYSLIPIDEMIA WORSENS PROTEINURIC CKD; LDL BELOW 70 IN HIGH CKD RISK]; LIFESTYLE [WEIGHT REDUCTION; SMOKING CESSATION; SODIUM RESTRICTION BELOW 2g/DAY]; TONSILLECTOMY [AMYGDALECTOMY; ROLE IN IgAN PARTICULARLY IN JAPANESE GUIDELINES; RATIONALE: TONSILLAR MUCOSA PRODUCES GALACTOSE-DEFICIENT IgA1 [Gd-IgA1]; TONSILLECTOMY REDUCES HEMATURIA + PROTEINURIA; JAPANESE RCT + OBSERVATIONAL: REDUCED ESRD RISK; WESTERN GUIDELINES [ISN/KDIGO] MORE CAUTIOUS; CONSIDERED IN PATIENTS WITH RECURRENT TONSILLITIS + SYNPHARYNGITIC HEMATURIA + MILD-MODERATE CKD]; DIETARY PROTEIN [BELOW 0.8-1.0 g/kg/day IN PROGRESSIVE CKD; HIGH PROTEIN WORSENS PROTEINURIA; DIETITIAN REFERRAL] | `text` |  |  |  |
| IgA Nephropathy: Diagnosis, Risk Stratification, and Targeted Therapy | IgAN Targeted Therapy: Budesonide Nefecon, Sparsentan, Avacopan, Immunosuppression | `igan_targeted_tx` | Nefecon Budesonide 16mg Targeted Release NEFIGARD Proteinuria Reduction, Sparsentan PROTECT Dual AT1 ET-A Receptor Blocker, Avacopan Complement C5a, ISN High-Risk Steroids | `select` |  |  |  |
| IgA Nephropathy: Diagnosis, Risk Stratification, and Targeted Therapy | IgAN Targeted Therapy: Budesonide Nefecon, Sparsentan, Avacopan, Immunosuppression | `igan_notes` | IgA Nephropathy Management Notes and Nephrology/Pathology/Rheumatology/Pharmacy/Nutrition/Genetics Coordination | `textarea` |  |  |  |

### IgA Nephropathy — `nephrology_iga_nephropathy_cf`

Screen: 1 page(s) · 3 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| IgA Nephropathy: Oxford Classification, Risk Stratification, Supportive Care, and Novel Targeted Therapies | IgAN Diagnosis: Oxford MEST-C Classification, Risk Stratification, and Galactose-Deficient IgA1 Pathophysiology | `igan_class` | IgA Nephropathy Classification: Diagnosis Kidney Biopsy Required: IgA Dominant or Co-Dominant Mesangial Deposits Immunofluorescence; C3 Co-Deposits Common; IgG Subclass IgA1 Galactose-Deficient Gd-IgA1; Oxford MEST-C Classification Histologic: M Mesangial Hypercellularity Score 0-1: M0 Below 50% M1 50 or More Percent Glomeruli; E Endocapillary Hypercellularity 0-1; S Segmental Sclerosis Adhesions 0-1; T Tubular Atrophy Interstitial Fibrosis: T0 Below 25% T1 25-50% T2 Above 50%; C Crescents: C0 None C1 Below 25% C2 25 or More Percent; Higher Scores Worse Prognosis; Risk Stratification: Low Risk All: eGFR Above 50 Proteinuria Below 0.5 g/day No Hematuria No Hypertension; Moderate Risk Any: Proteinuria 0.5-1.0; High Risk Any: Proteinuria Above 1 g/day eGFR Below 60 Hypertension Crescents T1-T2; International IgAN Prediction Tool 2023 TESTING4: Integrates Age Sex Race eGFR Proteinuria Pathology Scores Predicts 5-Year KFRE; Pathophysiology: Gd-IgA1 Galactose-Deficient Hinge Region IgA1 Increased Production; Anti-Gd-IgA1 IgG Autoantibodies; Immune Complexes Bind Mesangial IgA Fc Receptor CD89; Mesangial Cell Activation Complement Alternative and Lectin Pathway; C3 Activation; APRIL BAFF B-Cell Survival Targets; Budesonide Targeted-Release Sparsentan Dual ET-R RAAS; Iptacopan Complement Factor B Alternative Pathway; UACR UPCR 24H Protein Collection; Hematuria Gross or Microscopic; IgA Serum Level Not Diagnostic; Gd-IgA1 Research Biomarker; KFRE Kidney Failure Risk Equation 5 and 10 Year | `select` |  |  |  |
| IgA Nephropathy: Oxford Classification, Risk Stratification, Supportive Care, and Novel Targeted Therapies | IgAN Diagnosis: Oxford MEST-C Classification, Risk Stratification, and Galactose-Deficient IgA1 Pathophysiology | `igan_workup` | IgAN Workup and Risk Stratification Assessment | `text` |  |  |  |
| IgA Nephropathy: Oxford Classification, Risk Stratification, Supportive Care, and Novel Targeted Therapies | IgAN Treatment: Supportive RAAS, SGLT2i, Budesonide, Sparsentan Dual Blocker, and Iptacopan Complement | `igan_treatment` | IgAN Treatment: Supportive Care All Patients: BP Target Below 130/80 All; Below 125/75 High Risk; ACE Inhibitor or ARB First-Line All; RAS Blockade Proteinuria Reduction Renoprotective; Dual RAAS Not Recommended Added Risk; SGLT2 Inhibitors: Dapagliflozin Canagliflozin; Reduce Proteinuria 30-40% Independent of Diabetes; eGFR Above 20 To Start; Cardio-Renal Benefits DAPA-CKD EMPA-KIDNEY; Low Sodium Diet Below 2g; High Fluid Intake 2-3L; Omega-3 Fish Oil Modest Benefit; Tonsillectomy Debated Eastern Data Japan Korea; Specific Therapies: Targeted-Release Budesonide Nefecon Tarpeyo FDA 2023: 16mg Daily Oral Delayed-Release Targeted Ileal Peyer Patches Site IgA Origin; NEFIGAN PROTECT Trials; Reduces Proteinuria 43% From Baseline; High-Risk Patients eGFR Above 35 UPCR Above 0.8; 9 Months Treatment Then Reassess; SE Similar Oral Steroids But Less Systemic Via First-Pass Liver; Sparsentan Filspari FDA 2023 Dual Endothelin ET-A and Angiotensin AT1 Receptor Antagonist: 200-400mg Daily Oral; PROTECT Trial; 49% Proteinuria Reduction Vs 15% IRB; eGFR Slope Benefit 24 Months; Approved Above Age 18 eGFR 30 or More UPCR 1.5 or More; Hepatotoxicity Monitor LFT; Avoid Pregnancy Teratogenic; Iptacopan Fabhalta FDA 2024 Complement Factor B Inhibitor Alternative Pathway: 200mg BID Oral; APPLAUSE-IgAN Trial; Reduces Proteinuria 38% Placebo Adjusted; High-Risk Only; Systemic Steroids: Methylprednisolone 1g IV x3 Days Then Oral Controversial; STOP-IgAN No Benefit Added Toxicity; TESTING Reduced Adverse Events Reduced-Dose; Selected High-Risk Rapidly Progressive; Rituximab Anti-CD20 Limited Data; Cyclophosphamide Not Recommended Except Crescentic | `select` |  |  |  |
| IgA Nephropathy: Oxford Classification, Risk Stratification, Supportive Care, and Novel Targeted Therapies | IgAN Treatment: Supportive RAAS, SGLT2i, Budesonide, Sparsentan Dual Blocker, and Iptacopan Complement | `igan_notes_detail` | IgAN Management Plan and Notes: Oxford MEST-C Score, KFRE 5Y 10Y Risk, UPCR Baseline and Current, eGFR CKD Stage, BP Target Achieved, ACE-I ARB Dose, SGLT2i Dapagliflozin Canagliflozin, Budesonide Nefecon Plan, Sparsentan Filspari Plan, Iptacopan Fabhalta Plan, Systemic Steroid Indication Crescentic, Rituximab Plan, LFT Monitoring Sparsentan, Vaccination Pre-Iptacopan, Coordination Notes | `textarea` |  |  |  |
| IgA Nephropathy: Oxford Classification, Risk Stratification, Supportive Care, and Novel Targeted Therapies | IgAN Management Notes | `igan_mgmt_notes` | IgAN Management Notes and Nephrology IgA Nephropathy Specialist/Kidney Biopsy Pathology Oxford MEST-C/Transplant Nephrology eGFR Below 20/Pharmacy Sparsentan REMS Iptacopan Vaccine/Infectious Disease Pre-Iptacopan Vaccination Meningococcal/Cardiology CKD Cardiovascular/Radiology Renal Ultrasound/Nutrition CKD Renal Diet/Genetics Hereditary IgAN Alport Evaluation/Coordination Notes | `textarea` |  |  |  |

### Interstitial Nephritis — `nephrology_interstitial_nephritis_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Acute Interstitial Nephritis AIN — Diagnosis and Management | Etiology and Diagnosis | `ain_f1` | Acute Interstitial Nephritis Evaluation: EPIDEMIOLOGY AND PATHOPHYSIOLOGY (AIN 15-27 pct OF ACUTE KIDNEY INJURY ON BIOPSY; FREQUENTLY DRUG-INDUCED 70-75 pct; PATHOPHYSIOLOGY: IMMUNE-MEDIATED INFLAMMATION RENAL TUBULES INTERSTITIUM; T-CELL MEDIATED HYPERSENSITIVITY TYPE IV; INTERSTITIAL EDEMA MONONUCLEAR CELL INFILTRATE; TUBULAR INJURY SECONDARY; ETIOLOGY DRUG-INDUCED 70-75 pct (NSAIDS IBUPROFEN NAPROXEN Most Common Cause; PROTON PUMP INHIBITORS PPIs OMEPRAZOLE COMMON Increasingly Recognized; BETA-LACTAM ANTIBIOTICS METHICILLIN CLASSIC PENICILLIN CEPHALOSPORINS; SULFONAMIDES TMP-SMX; FLUOROQUINOLONES CIPROFLOXACIN; RIFAMPIN; ALLOPURINOL; 5-AMINOSALICYLATE MESALAMINE INFLAMMATORY BOWEL; IMMUNE CHECKPOINT INHIBITORS PEMBROLIZUMAB NIVOLUMAB PD-1 CTLA-4; VANCOMYCIN RARE; INFECTION-ASSOCIATED 15 pct (STREPTOCOCCAL PHARYNGITIS CLASSIC POST-STREP AIN; LEGIONELLA; CMV EBV VIRAL; LEPTOSPIROSIS; HANTA VIRUS; AUTOIMMUNE/SYSTEMIC 10 pct (SARCOIDOSIS GRANULOMATOUS TYPICALLY; LUPUS SLE; SJOGREN SYNDROME; IgG4-RELATED DISEASE PLASMA CELL-RICH FIBROSIS; TINU SYNDROME: TUBULOINTERSTITIAL NEPHRITIS UVEITIS; YOUNG WOMEN; PRESENTS SIMULTANEOUSLY Or UVEITIS MONTHS LATER; CLINICAL PRESENTATION (CLASSIC TRIAD ONLY 10 pct: FEVER RASH EOSINOPHILIA; DRUG AIN: SUBACUTE ONSET WEEKS AFTER EXPOSURE ESPECIALLY PPIs; ACUTE ONSET DAYS PENICILLIN CEPHALOSPORINS; FEVER 30-50 pct; RASH 15-20 pct; FLANK PAIN RARE; URINALYSIS (PYURIA WBC CASTS PATHOGNOMONIC IF PRESENT; HEMATURIA MICROSCOPIC COMMON; PROTEINURIA USUALLY UNDER 2g MILD-MODERATE; EOSINOPHILURIA HANSEL STAIN: LOW SENSITIVITY 40 pct But Specific; NOT REQUIRED FOR DIAGNOSIS; BLOOD: EOSINOPHILIA 20 pct PERIPHERAL; ELEVATED CREATININE ACUTE RISE; ELECTROLYTES FANCONI PARTIAL DISTAL RTA TYPES) | `text` |  |  |  |
| Acute Interstitial Nephritis AIN — Diagnosis and Management | Etiology and Diagnosis | `ain_f2` | Biopsy Indication and Treatment | `select` |  |  |  |

### Kidney Stones — `kidney_stones_cf`

Screen: 1 page(s) · 3 section(s) · 16 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Kidney Stone Management | Stone Episode Details | `stone_location` | Stone Location | `select` |  |  |  |
| Kidney Stone Management | Stone Episode Details | `stone_size_mm` | Stone Size (mm) | `number` |  |  |  |
| Kidney Stone Management | Stone Episode Details | `hounsfield` | Hounsfield Units (if CT done) | `number` |  |  |  |
| Kidney Stone Management | Stone Episode Details | `obstruction_present` | Obstruction/hydronephrosis present | `checkbox` |  |  |  |
| Kidney Stone Management | Stone Episode Details | `infection_signs` | Signs of infection (fever, leukocytosis) | `checkbox` |  |  |  |
| Kidney Stone Management | Stone Composition (if analyzed) | `stone_type` | Stone Type | `select` |  |  |  |
| Kidney Stone Management | Stone Composition (if analyzed) | `hypercalciuria` | 24-hr urine: hypercalciuria | `checkbox` |  |  |  |
| Kidney Stone Management | Stone Composition (if analyzed) | `hyperoxaluria` | 24-hr urine: hyperoxaluria | `checkbox` |  |  |  |
| Kidney Stone Management | Stone Composition (if analyzed) | `hypocitraturia` | 24-hr urine: hypocitraturia | `checkbox` |  |  |  |
| Kidney Stone Management | Stone Composition (if analyzed) | `low_urine_volume` | 24-hr urine: low volume (<2L) | `checkbox` |  |  |  |
| Kidney Stone Management | Treatment | `immediate_plan` | Immediate Management | `select` |  |  |  |
| Kidney Stone Management | Treatment | `prevention_counseling` | Dietary prevention counseling provided | `checkbox` |  |  |  |
| Kidney Stone Management | Treatment | `thiazide` | Thiazide prescribed (for hypercalciuria) | `checkbox` |  |  |  |
| Kidney Stone Management | Treatment | `potassium_citrate` | Potassium citrate prescribed | `checkbox` |  |  |  |
| Kidney Stone Management | Treatment | `allopurinol` | Allopurinol prescribed (uric acid stones) | `checkbox` |  |  |  |
| Kidney Stone Management | Treatment | `notes` | Notes | `textarea` |  |  |  |

### Kidney Transplant — `nephrology_kidney_transplant_cf`

Screen: 1 page(s) · 2 section(s) · 7 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Kidney Transplant: Immunosuppression, Rejection, and Long-Term Management | Standard Immunosuppression Protocols | `transplant_maintenance` | Maintenance Immunosuppression Regimens | `select` |  |  |  |
| Kidney Transplant: Immunosuppression, Rejection, and Long-Term Management | Standard Immunosuppression Protocols | `transplant_monitoring` | Post-Transplant Monitoring Schedule — BMP + CBC + tacrolimus trough: daily while hospitalized; Q2-3 days first week; QW month 1; Q2 weeks months 2-3; monthly thereafter; urine protein/creatinine ratio: Q6 months; DSA (donor-specific antibodies): at 1 year and with any elevation in creatinine; donor-derived cell-free DNA (dd-cfDNA; AlloSure): subclinical rejection screening Q1-3 months; surveillance biopsy: at 1 year (many centers); creatinine baseline and trajectory; lipid panel, glucose: Q6 months; CMV PCR: Q2 weeks x3 months; EBV PCR if EBV mismatch; BK polyomavirus (BKPyV): blood PCR Q1-3 months x24 months; urine decoy cells; vaccination: influenza annually; pneumococcal Q3-5 years; no live vaccines; cancer screening: skin (Q yearly + dermatology); PTLD surveillance; liver cancer in polycystic kidney/HCV recipients; cervical (HPV: accelerated annual Pap); colon per age guidelines; breast | `text` |  |  |  |
| Kidney Transplant: Immunosuppression, Rejection, and Long-Term Management | Rejection, BK Virus, and Surgical Complications | `transplant_rejection` | Rejection: TCMR and ABMR | `select` |  |  |  |
| Kidney Transplant: Immunosuppression, Rejection, and Long-Term Management | Rejection, BK Virus, and Surgical Complications | `bk_nephropathy` | BK Polyomavirus Nephropathy | `select` |  |  |  |
| Kidney Transplant: Immunosuppression, Rejection, and Long-Term Management | Rejection, BK Virus, and Surgical Complications | `transplant_surgical` | Delayed Graft Function and Vascular Complications | `select` |  |  |  |
| Kidney Transplant: Immunosuppression, Rejection, and Long-Term Management | Rejection, BK Virus, and Surgical Complications | `transplant_longterm` | Long-Term Management — CNI nephrotoxicity vs rejection balance: reduce CNI when eGFR declining without rejection on biopsy (consider belatacept conversion); chronic allograft injury (IFTA: interstitial fibrosis + tubular atrophy): RAAS blockade + BP target below 130/80; proteinuria control (ACEI/ARB); statin for cardiovascular risk (all transplant recipients); avoid NSAIDs; minimal contrast exposure (pre-hydrate; consider iso-osmolar contrast); skin cancer: most common cancer post-transplant; sunscreen; annual dermatology; sirolimus (mTOR inhibitor): antiproliferative + antineoplastic; may reduce skin cancer in long-term transplant; avoid early post-transplant (wound healing impairment; proteinuria); PTLD (post-transplant lymphoproliferative disease): EBV-driven; 1-3% of transplants; reduce immunosuppression; rituximab; chemotherapy for aggressive lymphoma; NODAT (new-onset DM after transplant): tacrolimus + steroid exposure; treat with metformin/SGLT2i/insulin; standard DM monitoring; transition to adult transplant care programs by 18-21 years in pediatric recipients | `text` |  |  |  |
| Kidney Transplant: Immunosuppression, Rejection, and Long-Term Management | Rejection, BK Virus, and Surgical Complications | `transplant_notes` | Transplant Management Notes and Nephrology/Transplant Surgery/Infectious Disease/Dermatology/Oncology Coordination | `textarea` |  |  |  |

### Lupus Nephritis — `nephrology_lupus_nephritis_cf`

Screen: 1 page(s) · 3 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Lupus Nephritis: ISN Classification, Renal Biopsy, and Induction/Maintenance Therapy | Lupus Nephritis Diagnosis: ISN/RPS Classification and Biomarkers | `ln_class` | Lupus Nephritis ISN/RPS Classification 2003/2018: Class I Minimal Mesangial; Class II Mesangial Proliferative; Class III Focal Proliferative Below 50% Glomeruli Active A Chronic C; Class IV Diffuse Proliferative Above 50% Glomeruli: IVS Segmental; IVG Global Most Severe; Class V Membranous Pure or Combined III/IV; Class VI Advanced Sclerosis; Indications for Biopsy: New Proteinuria Above 0.5g/g Cr; Active Urine Sediment RBC Casts; Renal Insufficiency Unexplained; Reassess Lupus Nephritis Activity; Biomarkers: Anti-dsDNA Rising Titer Correlates Activity; C3 C4 Low Complement Consumption; Creatinine GFR Trend; Urine Protein Creatinine Ratio PCR; 24H Urine Protein; Urine Sediment RBC WBC Casts; CBC Hemolytic Anemia Thrombocytopenia; anti-CL antiphospholipid; Renal Goals: Complete Renal Response CRR Proteinuria Below 0.5 SCr Normal; Partial PRR Proteinuria 50% Reduction SCr Near-Normal; SLEDAI-2K Activity Score; Renal Flare Doubling Proteinuria or Creatinine; Lupus Nephritis Screening: All New SLE Every 3-6 Months UA PCR anti-dsDNA C3 C4; Hydroxychloroquine All SLE Baseline | `select` |  |  |  |
| Lupus Nephritis: ISN Classification, Renal Biopsy, and Induction/Maintenance Therapy | Lupus Nephritis Diagnosis: ISN/RPS Classification and Biomarkers | `ln_monitoring` | Lupus Nephritis Monitoring and Prognosis | `text` |  |  |  |
| Lupus Nephritis: ISN Classification, Renal Biopsy, and Induction/Maintenance Therapy | Lupus Nephritis Treatment: Induction and Maintenance by Class | `ln_treatment` | Lupus Nephritis Treatment ACR EULAR 2019 2023 Guidelines: Class I-II: Hydroxychloroquine Plus Prednisone If Active; Class III-IV Induction: Standard MMF Mycophenolate Mofetil 2-3g/day Plus Prednisone 0.5-1mg/kg/day Taper; Alternative: NIH Cyclophosphamide IV 0.5-1g/m2 Monthly x6 Pulse or Euro LMMC Low-Dose 500mg Q2W x6; Belimumab 200mg SQ QW or 10mg/kg IV Q4W Added to Standard Therapy: BLISS-LN NEJM 2020 Primary Renal Response 43% vs 32%; FDA 2021 Add-On; Voclosporin Lupkynis 23.7mg BID Calcineurin CNI Added Standard MMF Prednisone: AURORA 1 CRR 40.8% vs 22.5% FDA 2021 Add-On; Triple Therapy MMF+Belimumab or MMF+Voclosporin+HCQ Most Effective; Class V Membranous: MMF + HCQ; CNI Tacrolimus Alternative; Class IV+V: High-Dose MMF + Prednisone; Add Belimumab or Voclosporin; Maintenance: MMF 1-2g/day x3+ Years; Azathioprine Pregnancy Planning Alternative; Withdraw Steroids Over 6-12 Months; Remission Switch HCQ Maintenance Long-Term; Obinutuzumab Anti-CD20 Phase 3 NOBILITY: CRR 35% vs 23% 2Y Superior Rituximab-Like; Rituximab Rescue Refractory Refractory LN; ESRD Dialysis Transplant; Steroids: Minimize Long-Term; Avoid Prolonged High Dose; Pulse Solumedrol Severe Active | `select` |  |  |  |
| Lupus Nephritis: ISN Classification, Renal Biopsy, and Induction/Maintenance Therapy | Lupus Nephritis Treatment: Induction and Maintenance by Class | `ln_notes_detail` | Lupus Nephritis Management Plan and Notes: ISN Class on Biopsy, Chronicity Index, Creatinine and GFR Trend, Proteinuria PCR Trend, anti-dsDNA C3 C4 Trend, Induction Regimen MMF CYC, Add-On Belimumab Voclosporin, HCQ Dose and Duration, Maintenance Plan, Pregnancy Plan AZA Switch, APL Antibody Status, Antiphospholipid Anticoagulation, CVD Risk, Coordination Notes | `textarea` |  |  |  |
| Lupus Nephritis: ISN Classification, Renal Biopsy, and Induction/Maintenance Therapy | Lupus Nephritis Management Notes | `ln_mgmt_notes` | Lupus Nephritis Management Notes and Nephrology/Rheumatology SLE/Pharmacy MMF Belimumab Voclosporin TDM/Ophthalmology HCQ Macular Annual/OB-GYN High-Risk Pregnancy/Infectious Disease Pneumocystis Screen/Bone Health Osteoporosis Calcium Vitamin D/Cardiology CVD Risk/Dialysis Access Planning ESRD/Transplant Nephrology/Nursing Education/Social Work/Coordination Notes | `textarea` |  |  |  |

### MPGN and C3 Glomerulopathy — `nephrology_mpgn_c3g_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| MPGN, C3G, DDD — Diagnosis, Complement, and Biologic Treatment | MPGN Reclassification and Pathology | `mpgn_dx` | MPGN Pathological Classification and IF Findings (MEMBRANOPROLIFERATIVE GLOMERULONEPHRITIS (MPGN): UPDATED CLASSIFICATION (2012): based on IMMUNOFLUORESCENCE (IF); IMMUNE COMPLEX-MEDIATED MPGN: IF + for IgG + C3 + C1q (complement activation via CLASSICAL pathway); CAUSES: HCV (most common in US); SLE; cryoglobulinemia; MGUS; endocarditis; hepatitis B; COMPLEMENT-MEDIATED MPGN (C3 GLOMERULOPATHY): IF shows C3 DOMINANT (little/no Ig); ALTERNATIVE COMPLEMENT PATHWAY dysregulation; C3G SUBTYPES: C3 GLOMERULONEPHRITIS (C3GN): C3 dominant; mesangial + subendothelial deposits; DENSE DEPOSIT DISEASE (DDD): osmiophilic sausage-shaped deposits in GBM on EM; C3 nephritic factor (C3NeF): stabilizes C3 convertase; LIGHT MICROSCOPY (LM): MPGN PATTERN: lobular mesangial expansion; double-contour (tram-tracking) GBM; intracapillary hypercellularity; thickened GBM; ELECTRON MICROSCOPY (EM): immune deposits location: mesangial, subendothelial, subepithelial; DDD: DENSE DEPOSITS replacing GBM; CLINICAL PRESENTATION: hematuria + proteinuria + hypertension + reduced GFR + low complement; C3: depressed (alternative pathway activation); C4: NORMAL (classical pathway NOT activated) in C3G vs. low C4 in IC-MPGN; PARTIAL LIPODYSTROPHY: DDD association (Factor H deficiency + adipocyte complement activation) | `text` |  |  |  |
| MPGN, C3G, DDD — Diagnosis, Complement, and Biologic Treatment | MPGN Reclassification and Pathology | `complement_panel` | Complement Workup for C3G and Genetic Testing | `select` |  |  |  |
| MPGN, C3G, DDD — Diagnosis, Complement, and Biologic Treatment | Treatment of MPGN and C3G | `ic_mpgn_tx` | Immune Complex MPGN Treatment — HCV, SLE, Cryoglobulinemia (IMMUNE COMPLEX MPGN TREATMENT (TREAT UNDERLYING CAUSE): HCV-ASSOCIATED MPGN/CRYOGLOBULINEMIA: DIRECT-ACTING ANTIVIRALS (DAAs): glecaprevir/pibrentasvir (8-12 weeks); ledipasvir/sofosbuvir; 95%+ SVR12; RENAL RESPONSE: GFR stabilization; proteinuria reduction; CRYOGLOBULINEMIA VASCULITIS: RITUXIMAB: 375 mg/m2 x4 weekly (preferred over cyclophosphamide); SEVERE CRYOGLOBULINEMIA (rapidly progressive): plasma exchange; rituximab; steroids; SLE NEPHRITIS (class III/IV MPGN pattern): MYCOPHENOLATE MOFETIL + HYDROXYCHLOROQUINE + STEROIDS: standard; VOCLOSPORIN (Lupkynis) + MMF + BLISIBIMOD: investigational; BELIMUMAB (Benlysta): BLISS-LN trial: FDA 2021 for active lupus nephritis; BLyS inhibitor; reduces flares; ADD to standard care; SUBACUTE BACTERIAL ENDOCARDITIS (SBE): treat infection; GFR usually recovers; MGUS-ASSOCIATED: clonal control (daratumumab, bortezomib for plasma cell clone; rituximab for B-cell clone); RENIN-ANGIOTENSIN BLOCKADE: ACEi/ARB for all MPGN with proteinuria; BLOOD PRESSURE CONTROL: <130/80; FISH OIL: weak evidence; DDD + partial lipodystrophy + AMD: eculizumab; plasma infusion (Factor H replacement) | `text` |  |  |  |
| MPGN, C3G, DDD — Diagnosis, Complement, and Biologic Treatment | Treatment of MPGN and C3G | `c3g_tx` | C3 Glomerulopathy Treatment and Emerging Therapies | `select` |  |  |  |

### Membranous Nephropathy / Nephrotic — `nephrology_membranous_nephropathy_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Membranous Nephropathy and Nephrotic Syndromes | Nephrotic Syndrome and Membranous Nephropathy | `mn_f1` | Nephrotic Syndrome Definition: Protein Over 3.5 g/24h or UPCR Over 3.0-3.5 Plus Hypoalbuminemia Under 3.0 Plus Edema Plus Hyperlipidemia Plus Lipiduria (Oval Fat Bodies; Maltese Cross); VTE RISK (Especially Membranous 25-50%); Anticoagulate Albumin Under 2.5 in Membranous; CAUSES: Minimal Change Disease (MCD; Prednisone 80-90% Response; Children Most Common; Adults NSAIDs; Hodgkin); FSGS (Primary vs. Secondary Adaptive Obesity/HIV/Reflux; Steroid-Resistant); Membranous Nephropathy (Adults Most Common Primary; Anti-PLA2R 75%; THSD7A 5%; IgG4 Subclass; Secondary: Malignancy; HBV; SLE; Drugs Gold/Mercury/NSAID); Diabetic Nephropathy (Nodular Sclerosis Kimmelstiel-Wilson); Amyloidosis (Congo Red; Monoclonal Protein; SAP Scintigraphy) | `text` |  |  |  |
| Membranous Nephropathy and Nephrotic Syndromes | Nephrotic Syndrome and Membranous Nephropathy | `mn_f2` | Membranous Nephropathy Treatment: Anti-PLA2R Titer Under 15 = Remission Monitor; Over 150 = High Risk; SECONDARY MN: Treat Underlying (Malignancy Workup Age Over 60; HBV Antivirals; SLE Immunosuppression; Remove Causative Drug); PRIMARY MN: Watch if Albumin Over 3.0 and Cr Stable (Spontaneous Remission 30% at 2-3 Years); TREAT if Albumin Under 2.8 or Cr Rising or Protein Over 8 g/day; RITUXIMAB 375 mg/m2 Weekly x4 or 1g x2 (MENTOR 64% vs. 34% Remission at 24 Months vs. Cyclosporine; Superior Long-Term); Cyclosporine Historical Alternative; Ponticelli Protocol CYC + Steroids; Obinutuzumab Emerging | `select` |  |  |  |
| Membranous Nephropathy and Nephrotic Syndromes | FSGS and Minimal Change Disease | `mn_f3` | FSGS Classification and Treatment: PRIMARY FSGS: Podocytopathy; Circulating Permeability Factor; Steroid Trial 1 mg/kg/day MAX 80 mg x12-16 Weeks (CR 25-40%); CNI Cyclosporine or Tacrolimus Steroid-Resistant; SPARSENTAN (Filspari) Dual Angioiotensin-Endothelin Blocker FDA 2023 (DUPLEX Trial 45% Proteinuria Reduction); Rituximab Steroid-Dependent FSGS; SECONDARY ADAPTIVE FSGS (Obesity; Reflux; Single Kidney; CKD Remnant Nephron): ACEi/ARB; Weight Reduction; NOT Immunosuppressive Therapy; COLUMBIA CLASSIFICATION: NOS; Tip Lesion (Best Prognosis); Perihilar (Secondary); Cellular; Collapsing (HIV-Associated; HIVAN; Worst; ART Mandatory); HIVAN: ART Treatment Improves or Resolves; ACEi; Prednisone Some Data | `text` |  |  |  |
| Membranous Nephropathy and Nephrotic Syndromes | FSGS and Minimal Change Disease | `mn_f4` | Minimal Change Disease Treatment: PREDNISONE 1 mg/kg/day MAX 80 mg Daily Until Complete Remission (UPCR Under 300); Then Taper 6 Months; RESPONSE: 80-90% Adults; Near-Universal Children; FREQUENT RELAPSE (2+ per Year) or STEROID-DEPENDENT: CYCLOPHOSPHAMIDE 2 mg/kg/day x8 Weeks (Durable Remission 70%; Alkylating Toxicity Cumulative); RITUXIMAB (NEPHIGG; Reduces Relapse Rate; Preferred Over CYC if Possible); CNI Cyclosporine or Tacrolimus Steroid-Dependent; Mycophenolate Less Effective; LEVAMISOLE Children (Reduce Relapses; Immunomodulator); SECONDARY MCD: NSAIDs Classic (Nephrotic + AIN Simultaneously); Hodgkin Lymphoma (Screen Adults; Treat Lymphoma = Resolves); Interferon; Lithium; EDEMA: Sodium Restriction; Furosemide; Albumin 20% IV Plus Furosemide If Severe Hypoalbuminemia; VTE Prophylaxis Mobilization; NEPHROTIC INFECTIONS: Encapsulated Organisms Risk; Pneumococcal Vaccine; Prophylactic Antibiotics Debated | `text` |  |  |  |

### Nephrotic Syndrome — `nephrology_nephrotic_syndrome_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Nephrotic Syndrome: Evaluation and Management | Diagnosis and Pathology | `ns_cause` | Nephrotic Syndrome Etiology | `select` |  |  |  |
| Nephrotic Syndrome: Evaluation and Management | Diagnosis and Pathology | `ns_upcr` | Urine Protein-Creatinine Ratio (UPCR g/g) — nephrotic range above 3.5 g/g; below 1.0 after treatment = partial remission; below 0.3 = complete remission | `text` |  |  |  |
| Nephrotic Syndrome: Evaluation and Management | Diagnosis and Pathology | `ns_albumin` | Serum Albumin (g/dL) — below 3.0 g/dL: significant hypoalbuminemia; below 2.0: high VTE and infection risk; edema typically below 3.0 | `text` |  |  |  |
| Nephrotic Syndrome: Evaluation and Management | Diagnosis and Pathology | `ns_biopsy` | Kidney Biopsy Findings | `select` |  |  |  |
| Nephrotic Syndrome: Evaluation and Management | Nephrotic Complications Management | `ns_edema` | Edema Management | `select` |  |  |  |
| Nephrotic Syndrome: Evaluation and Management | Nephrotic Complications Management | `ns_vte` | Venous Thromboembolism (VTE) Risk and Prophylaxis | `select` |  |  |  |
| Nephrotic Syndrome: Evaluation and Management | Nephrotic Complications Management | `ns_infection` | Infection Risk Management | `select` |  |  |  |
| Nephrotic Syndrome: Evaluation and Management | Nephrotic Complications Management | `ns_hyperlipidemia` | Hyperlipidemia Management | `select` |  |  |  |
| Nephrotic Syndrome: Evaluation and Management | Disease-Specific Immunosuppression | `ns_steroid_plan` | Corticosteroid Protocol | `select` |  |  |  |
| Nephrotic Syndrome: Evaluation and Management | Disease-Specific Immunosuppression | `ns_cni` | Calcineurin Inhibitor (CNI) Protocol | `select` |  |  |  |
| Nephrotic Syndrome: Evaluation and Management | Disease-Specific Immunosuppression | `ns_rituximab` | Rituximab Protocol | `select` |  |  |  |
| Nephrotic Syndrome: Evaluation and Management | Disease-Specific Immunosuppression | `ns_raas` | RAAS Blockade and Antiproteinuric Therapy | `select` |  |  |  |
| Nephrotic Syndrome: Evaluation and Management | Disease-Specific Immunosuppression | `ns_notes` | Nephrotic Syndrome Management Notes and Nephrology Follow-Up Plan | `textarea` |  |  |  |

### Primary GN — `nephrology_primary_gn_cf`

Screen: 1 page(s) · 2 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Primary Glomerulonephritis: IgAN, Membranous, FSGS, ANCA, Anti-GBM | IgA Nephropathy and Membranous Nephropathy | `igan_tx` | IgA Nephropathy: PROTECT, Budesonide Tarpeyo, and Sparsentan | `select` |  |  |  |
| Primary Glomerulonephritis: IgAN, Membranous, FSGS, ANCA, Anti-GBM | IgA Nephropathy and Membranous Nephropathy | `membranous_tx` | Membranous Nephropathy: PLA2R, Rituximab MENTOR, and Cyclophosphamide — MEMBRANOUS NEPHROPATHY (MN): most common cause nephrotic syndrome adults over 50; subepithelial immune complex deposits (IgG4; PLA2R: phospholipase A2 receptor antibody: auto-antigen); PRIMARY (80%): PLA2R antibody positive (70-80% of primary MN); anti-THSD7A (thrombospondin type-1 domain-containing 7A; 2-5%); NELL1; EXT1/EXT2; NCAM1; PCDH7; SECONDARY CAUSES (20%): lupus (Class V LN); drugs (NSAIDs; gold; penicillamine; captopril); cancer (lung; colon; prostate; carcinoid: malignancy work-up in all new MN above 60 and/or PLA2R antibody NEGATIVE); hepatitis B (anti-hepatitis B viral treatment resolves MN); WORKUP: serum anti-PLA2R IgG (ELISA; positive in 70-80% primary MN; titer correlates with disease activity and treatment response; monitor to guide therapy duration); complement C3/C4 (normal in primary MN; low in lupus MN + Class V LN); biopsy (light microscopy: thickened GBM; silver stain: spikes; EM: subepithelial deposits; IF: granular IgG + C3 +/- C4d; IgG4 dominant in primary; IgG1-3 dominant in secondary); SPONTANEOUS REMISSION: 30-35% of primary MN (monitor off treatment for 6 months in low-risk patients); IMMUNOSUPPRESSIVE THERAPY INDICATIONS: persistent proteinuria above 4 g/day + above 50% of baseline x6 months; declining eGFR; severe nephrotic syndrome complications; PONTELLANO (Ponticelli) REGIMEN: alternating methylprednisolone pulse IV 1 g/day x3 days + oral prednisone 0.5 mg/kg/day x1 month + chlorambucil (or cyclophosphamide) 0.2 mg/kg/day x1 month; alternate x6 months (3 months steroids + 3 months cytotoxic); RITUXIMAB: MENTOR TRIAL (NEJM 2019): rituximab 1 g IV Q6 months x2 doses vs cyclosporine x12 months: rituximab SUPERIOR at 24 months (59% complete or partial remission vs 20%); anti-PLA2R titer decline predicts remission; DOSE: rituximab 375 mg/m2 IV QW x4 or 1 g IV x2 doses Q6 months; ANTI-PLA2R MONITORING: titer monitored Q3 months; titer declines before proteinuria improves (titer = leading indicator); if titer rises after remission: retreatment; CALCINEURIN INHIBITORS: tacrolimus (STATAK trial); cyclosporine (alternative; MENTOR comparator); rapid relapse on discontinuation; ADRENOCORTICOTROPIC HORMONE (ACTH; tetracosactide; Acthar gel): refractory cases; SPARSENTAN (DUPLICATE trial: MN ongoing) | `text` |  |  |  |
| Primary Glomerulonephritis: IgAN, Membranous, FSGS, ANCA, Anti-GBM | FSGS, ANCA Vasculitis, and Anti-GBM Disease | `fsgs_tx` | FSGS: Primary vs Secondary, Sparsentan DUPLEX, and Genetic Testing | `select` |  |  |  |
| Primary Glomerulonephritis: IgAN, Membranous, FSGS, ANCA, Anti-GBM | FSGS, ANCA Vasculitis, and Anti-GBM Disease | `anca_antigbm` | ANCA Vasculitis and Anti-GBM Goodpasture Syndrome Treatment — ANCA VASCULITIS (GPA/MPA/EGPA): GRANULOMATOSIS WITH POLYANGIITIS (GPA; Wegener): PR3-ANCA (c-ANCA); granulomatous inflammation; upper + lower airway + kidney; ear/nose/throat (ENT): nasal saddle deformity; sinus; subglottic stenosis; MICROSCOPIC POLYANGIITIS (MPA): MPO-ANCA (p-ANCA); no granuloma; kidney-predominant; pulmonary hemorrhage; EOSINOPHILIC GPA (EGPA; Churg-Strauss): eosinophilia + asthma + granuloma; MPO-ANCA in 40%; mepolizumab for eosinophilic disease; TREATMENT ANCA GN (RPGN): INDUCTION: RITUXIMAB (RAVE trial: NEJM 2010: rituximab vs cyclophosphamide for ANCA vasculitis; remission 64% vs 53% at 6 months; FDA 2011 for GPA/MPA) + HIGH-DOSE METHYLPREDNISOLONE IV 1 g/day x3 then oral prednisone taper; CYCLOPHOSPHAMIDE (IV pulse or oral) + steroids: alternative for severe/life-threatening + for EGPA; AVACOPAN (Tavneos; C5aR complement inhibitor; ADVOCATE trial NEJM 2021): avacopan 30 mg twice daily vs prednisone: SUSTAINED remission at 52 weeks superior with avacopan (65% vs 55%); FDA 2021 for ANCA GPA/MPA; reduces steroid burden; AEs: N/V; liver enzyme elevation; serious infections; MAINTENANCE (12-18 months after induction): RITUXIMAB 500 mg Q6 months (MAINRITSAN 1/2/3: superior to azathioprine for preventing relapse; FDA maintenance indication); AZATHIOPRINE (if rituximab not tolerated; CYCAZAREM); methotrexate (less severe disease; non-renal); TRIMETHOPRIM-SULFAMETHOXAZOLE: UPPER AIRWAY ONLY GPA maintenance (nasal colonization Staphylococcus aureus triggers; DS TMP-SMX daily); PLASMA EXCHANGE: PEXIVAS TRIAL (NEJM 2020): plasma exchange in severe ANCA GN (creatinine above 5.7 or dialysis-requiring): plasma exchange NO benefit for ESRD or death at 7 years; dialysis dependence: 28.4% vs 31.0%; no benefit from plasma exchange in most ANCA; RESERVED for: anti-GBM overlap; diffuse alveolar hemorrhage (DAH) life-threatening; ANTI-GBM DISEASE (Goodpasture): anti-GBM antibody (type IV collagen alpha-3 chain; NC1 domain); linear IgG on IF; glomerular + pulmonary (Goodpasture syndrome); TREATMENT: HIGH URGENCY - PLASMA EXCHANGE (daily 60 mL/kg for 14 days or until anti-GBM antibody negative; removes circulating anti-GBM antibodies); + CYCLOPHOSPHAMIDE 2 mg/kg/day + PREDNISONE 1 mg/kg/day; DO NOT wait: irreversible injury; antibody titer predicts renal recovery; ESRD AT DIAGNOSIS: dialysis-dependent at diagnosis: renal recovery unlikely; continue plasma exchange for pulmonary hemorrhage (life-threatening); TRANSPLANT: anti-GBM antibodies must be negative for 6-12 months before listing; disease rarely recurs in transplant (antibody-mediated) | `text` |  |  |  |
| Primary Glomerulonephritis: IgAN, Membranous, FSGS, ANCA, Anti-GBM | FSGS, ANCA Vasculitis, and Anti-GBM Disease | `gn_notes` | Primary GN Management Notes and Nephrology/Pathology (Renal Biopsy Reading)/Rheumatology/Pulmonology/Transplant/Genetics Coordination | `textarea` |  |  |  |

### Transplant Nephrology — `transplant_nephrology_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Transplant Nephrology Follow-up | Transplant Details | `transplant_type` | Donor Type | `select` |  |  |  |
| Transplant Nephrology Follow-up | Transplant Details | `transplant_date` | Transplant Date | `date` |  |  |  |
| Transplant Nephrology Follow-up | Transplant Details | `days_post_transplant` | Days Post-Transplant | `number` |  |  |  |
| Transplant Nephrology Follow-up | Transplant Details | `hla_mismatch` | HLA Mismatch Count | `number` |  |  |  |
| Transplant Nephrology Follow-up | Graft Function | `creatinine` | Current Creatinine (mg/dL) | `number` |  |  |  |
| Transplant Nephrology Follow-up | Graft Function | `egfr` | eGFR (mL/min/1.73m2) | `number` |  |  |  |
| Transplant Nephrology Follow-up | Graft Function | `urine_protein_creatinine` | Urine Protein/Creatinine Ratio | `number` |  |  |  |
| Transplant Nephrology Follow-up | Graft Function | `tacrolimus_level` | Tacrolimus Trough (ng/mL) | `number` |  |  |  |
| Transplant Nephrology Follow-up | Graft Function | `rejection_suspected` | Rejection suspected (rising Cr, oliguria, tenderness) | `checkbox` |  |  |  |
| Transplant Nephrology Follow-up | Graft Function | `biopsy_ordered` | Graft biopsy ordered | `checkbox` |  |  |  |
| Transplant Nephrology Follow-up | Immunosuppression | `cni` | CNI | `select` |  |  |  |
| Transplant Nephrology Follow-up | Immunosuppression | `antiproliferative` | Antiproliferative | `select` |  |  |  |
| Transplant Nephrology Follow-up | Immunosuppression | `steroid` | Corticosteroid | `select` |  |  |  |
| Transplant Nephrology Follow-up | Immunosuppression | `notes` | Assessment and Plan | `textarea` |  |  |  |

## RCM

### A/R Follow-up — `workflow_ar_followup_cf`

Screen: 2 page(s) · 2 section(s) · 21 field(s) · UI LIVE · DB BUILT · tables `CLAIMS`, `PATIENTS`, `PAYERS_MASTER`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| A/R Queue | Filter | `arfPracticeId` | Practice ID | `text` |  |  |  |
| A/R Queue | Filter | `arfStatus` | Status | `select` |  |  |  |
| A/R Queue | Filter | `arfAgingBucket` | Aging Bucket | `select` |  |  |  |
| A/R Queue | Filter | `arfMinBalance` | Min Balance | `number` |  |  |  |
| Claim Detail | Claim Information | `arfId` | Claim ID | `text` |  |  |  |
| Claim Detail | Claim Information | `arfClaimNumber` | Claim Number | `text` |  |  |  |
| Claim Detail | Claim Information | `arfPatientName` | Patient | `text` |  |  |  |
| Claim Detail | Claim Information | `arfPayerName` | Payer | `text` |  |  |  |
| Claim Detail | Claim Information | `arfServiceDateFrom` | Service Date | `date` |  |  |  |
| Claim Detail | Claim Information | `arfSubmittedAt` | Submitted At | `text` |  |  |  |
| Claim Detail | Claim Information | `arfStatus` | Status | `text` |  |  |  |
| Claim Detail | Claim Information | `arfTotalCharge` | Total Charge | `text` |  |  |  |
| Claim Detail | Claim Information | `arfTotalPaid` | Total Paid | `text` |  |  |  |
| Claim Detail | Claim Information | `arfBalance` | Balance | `text` |  |  |  |
| Claim Detail | Claim Information | `arfDaysInAr` | Days in A/R | `number` |  |  |  |
| Claim Detail | Claim Information | `arfBucket` | Aging Bucket | `text` |  |  |  |
| Claim Detail | Claim Information | `arfPriority` | Priority | `text` |  |  |  |
| Claim Detail | Claim Information | `arfRecommendedAction` | Recommended Action | `text` |  |  |  |
| Claim Detail | Claim Information | `arfQueueReason` | Queue Reason | `text` |  |  |  |
| Claim Detail | Claim Information | `arfBillingNotes` | Billing Notes | `textarea` |  |  |  |
| Claim Detail | Claim Information | `arfLastStatusChange` | Last Status Change | `text` |  |  |  |

### Appeal Templates — `APPEAL_TEMPLATES`

Screen: 1 page(s) · 1 section(s) · 4 field(s) · UI LIVE · DB BUILT

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Appeal Template | Template | `atId` | Template ID (e.g. template-medical-necessity) | `text` |  |  |  |
| Appeal Template | Template | `atName` | Template Name | `text` |  |  |  |
| Appeal Template | Template | `atDescription` | Description | `text` |  |  |  |
| Appeal Template | Template | `atCategory` | Category (medical_necessity/coding/timely_filing) | `text` |  |  |  |

### Appeal Templates — `appeal_templates`

Screen: 1 page(s) · 1 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Appeal Templates | atListSection | `atId` | ID | `text` |  |  |  |
| Appeal Templates | atListSection | `atName` | Template Name | `text` |  |  |  |
| Appeal Templates | atListSection | `atDescription` | Description | `text` |  |  |  |
| Appeal Templates | atListSection | `atCategory` | Category | `text` |  |  |  |

### Appeals — `APPEALS`

Screen: 1 page(s) · 1 section(s) · 13 field(s) · UI LIVE · DB BUILT · tables `APPEALS`, `CLAIMS`, `DENIALS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Appeal | Claim Appeal (ECW-BI-25) | `aplId` | Appeal ID (read-only) | `text` |  |  |  |
| Appeal | Claim Appeal (ECW-BI-25) | `aplClaimId` | Claim ID (required) | `text` | Y |  |  |
| Appeal | Claim Appeal (ECW-BI-25) | `aplDenialId` | Denial ID (optional) | `text` |  |  |  |
| Appeal | Claim Appeal (ECW-BI-25) | `aplStatus` | Status (draft/submitted/pending_review/approved/denied/final) | `text` |  |  |  |
| Appeal | Claim Appeal (ECW-BI-25) | `aplPayerId` | Payer ID | `text` |  |  |  |
| Appeal | Claim Appeal (ECW-BI-25) | `aplDenialReason` | Denial Reason Code | `text` |  |  |  |
| Appeal | Claim Appeal (ECW-BI-25) | `aplAppealReason` | Appeal Reason | `textarea` |  |  |  |
| Appeal | Claim Appeal (ECW-BI-25) | `aplSubmittedAt` | Submitted At (ISO 8601) | `text` |  |  |  |
| Appeal | Claim Appeal (ECW-BI-25) | `aplDeadlineDate` | Appeal Deadline (YYYY-MM-DD) | `text` |  |  |  |
| Appeal | Claim Appeal (ECW-BI-25) | `aplResponseDate` | Response Date (YYYY-MM-DD) | `text` |  |  |  |
| Appeal | Claim Appeal (ECW-BI-25) | `aplAmountDisputed` | Amount Disputed ($) | `text` |  |  |  |
| Appeal | Claim Appeal (ECW-BI-25) | `aplAmountRecovered` | Amount Recovered ($) | `text` |  |  |  |
| Appeal | Claim Appeal (ECW-BI-25) | `aplNotes` | Notes | `textarea` |  |  |  |

### Charge Optimization — `charge_optimization_cf`

Screen: 2 page(s) · 2 section(s) · 12 field(s) · UI LIVE · DB BUILT · tables `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Analysis Parameters | Filter Parameters | `coPracticeId` | Practice ID (required) | `text` | Y |  |  |
| Analysis Parameters | Filter Parameters | `coDateFrom` | Date From (YYYY-MM-DD, default 12 mo ago) | `text` |  |  |  |
| Analysis Parameters | Filter Parameters | `coDateTo` | Date To (YYYY-MM-DD, default today) | `text` |  |  |  |
| Analysis Parameters | Filter Parameters | `coPayerId` | Payer ID (optional filter) | `text` |  |  |  |
| Analysis Summary | Totals | `summaryDateFrom` | Date From | `text` |  |  |  |
| Analysis Summary | Totals | `summaryDateTo` | Date To | `text` |  |  |  |
| Analysis Summary | Totals | `summaryClaimsAnalyzed` | Claims Analyzed | `number` |  |  |  |
| Analysis Summary | Totals | `summaryCptsAnalyzed` | CPTs Analyzed | `number` |  |  |  |
| Analysis Summary | Totals | `summaryTotalUnderbilling` | Total Underbilling Gap | `number` |  |  |  |
| Analysis Summary | Totals | `summaryTotalOverbilling` | Total Overbilling | `number` |  |  |  |
| Analysis Summary | Totals | `summaryModifierCount` | Modifier Opportunities | `number` |  |  |  |
| Analysis Summary | Totals | `summaryOverbillingRows` | Overbilling CPT Rows | `number` |  |  |  |

### Claim Exceptions — `CLAIM_EXCEPTIONS`

Screen: 1 page(s) · 1 section(s) · 13 field(s) · UI LIVE · DB BUILT · tables `CLAIM_EXCEPTIONS`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Claim Exception | Exception (EDI/clearinghouse rejection) | `cxId` | Exception ID (read-only) | `text` |  |  |  |
| Claim Exception | Exception (EDI/clearinghouse rejection) | `cxClaimId` | Claim ID | `text` |  |  |  |
| Claim Exception | Exception (EDI/clearinghouse rejection) | `cxSubmissionId` | Submission ID | `text` |  |  |  |
| Claim Exception | Exception (EDI/clearinghouse rejection) | `cxSourceTransaction` | Source Transaction (277/835/clearinghouse) | `text` |  |  |  |
| Claim Exception | Exception (EDI/clearinghouse rejection) | `cxErrorCode` | Error Code | `text` |  |  |  |
| Claim Exception | Exception (EDI/clearinghouse rejection) | `cxErrorDescription` | Error Description | `textarea` |  |  |  |
| Claim Exception | Exception (EDI/clearinghouse rejection) | `cxRawSegment` | Raw EDI Segment | `textarea` |  |  |  |
| Claim Exception | Exception (EDI/clearinghouse rejection) | `cxClassification` | Classification (duplicate/rejection/warning/informational) | `text` |  |  |  |
| Claim Exception | Exception (EDI/clearinghouse rejection) | `cxRetryCount` | Retry Count | `text` |  |  |  |
| Claim Exception | Exception (EDI/clearinghouse rejection) | `cxResolutionStatus` | Resolution Status (pending/resolved/retry) | `text` |  |  |  |
| Claim Exception | Exception (EDI/clearinghouse rejection) | `cxResolutionNotes` | Resolution Notes | `textarea` |  |  |  |
| Claim Exception | Exception (EDI/clearinghouse rejection) | `cxResolvedAt` | Resolved At (ISO 8601) | `text` |  |  |  |
| Claim Exception | Exception (EDI/clearinghouse rejection) | `cxResolvedBy` | Resolved By (user ID) | `text` |  |  |  |

### Claim Lines — `CLAIM_LINES`

Screen: 1 page(s) · 1 section(s) · 15 field(s) · UI LIVE · DB BUILT · tables `CLAIMS`, `CLAIM_LINES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Claim Line | Claim Service Line (HCFA box 24) | `clnId` | Line ID (read-only) | `text` |  |  |  |
| Claim Line | Claim Service Line (HCFA box 24) | `clnClaimId` | Claim ID (required) | `text` | Y |  |  |
| Claim Line | Claim Service Line (HCFA box 24) | `clnLineNumber` | Line Number (1-based integer) | `text` |  |  |  |
| Claim Line | Claim Service Line (HCFA box 24) | `clnCptCode` | CPT/HCPCS Code (required) | `text` | Y |  |  |
| Claim Line | Claim Service Line (HCFA box 24) | `clnModifiers` | Modifiers (comma-separated: 25,59,etc.) | `text` |  |  |  |
| Claim Line | Claim Service Line (HCFA box 24) | `clnDiagnosisPointers` | Diagnosis Pointers (comma-separated: A,B,C) | `text` |  |  |  |
| Claim Line | Claim Service Line (HCFA box 24) | `clnUnits` | Units (required; positive integer) | `text` | Y |  |  |
| Claim Line | Claim Service Line (HCFA box 24) | `clnChargeAmount` | Charge Amount ($; required) | `text` | Y |  |  |
| Claim Line | Claim Service Line (HCFA box 24) | `clnAllowedAmount` | Allowed Amount ($) | `text` |  |  |  |
| Claim Line | Claim Service Line (HCFA box 24) | `clnPaidAmount` | Paid Amount ($) | `text` |  |  |  |
| Claim Line | Claim Service Line (HCFA box 24) | `clnServiceDateFrom` | Service Date From (YYYY-MM-DD) | `text` |  |  |  |
| Claim Line | Claim Service Line (HCFA box 24) | `clnServiceDateTo` | Service Date To (YYYY-MM-DD) | `text` |  |  |  |
| Claim Line | Claim Service Line (HCFA box 24) | `clnPlaceOfService` | Place of Service Code (default 11) | `text` |  |  |  |
| Claim Line | Claim Service Line (HCFA box 24) | `clnStatus` | Status (pending/approved/denied/partial) | `text` |  |  |  |
| Claim Line | Claim Service Line (HCFA box 24) | `clnDescription` | Description (optional) | `text` |  |  |  |

### Claim Resubmissions — `claim_resubmission_cf`

Screen: 1 page(s) · 4 section(s) · 20 field(s) · UI LIVE · DB BUILT

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Claim Resubmission | Denial Details | `originalClaimNumber` | Original Claim # | `text` |  |  |  |
| Claim Resubmission | Denial Details | `denialDate` | Denial Date | `date` |  |  |  |
| Claim Resubmission | Denial Details | `denialCode` | Denial Code | `text` |  |  |  |
| Claim Resubmission | Denial Details | `denialReason` | Denial Reason | `textarea` |  |  |  |
| Claim Resubmission | Denial Details | `denialCategory` | Category | `select` |  |  |  |
| Claim Resubmission | Denial Details | `resubmissionType` | Resubmission Type | `select` | Y |  |  |
| Claim Resubmission | Denial Details | `priority` | Priority | `select` |  |  |  |
| Claim Resubmission | Denial Details | `timelyFilingDeadline` | Filing Deadline | `date` |  |  |  |
| Claim Resubmission | Denial Details | `assignedTo` | Assigned To | `text` |  |  |  |
| Claim Resubmission | Payer & Amounts | `payerName` | Payer Name | `text` |  |  |  |
| Claim Resubmission | Payer & Amounts | `payerId` | Payer ID | `text` |  |  |  |
| Claim Resubmission | Payer & Amounts | `billedAmount` | Billed Amount | `number` |  |  |  |
| Claim Resubmission | Payer & Amounts | `allowedAmount` | Allowed Amount | `number` |  |  |  |
| Claim Resubmission | Payer & Amounts | `paidAmount` | Paid Amount | `number` |  |  |  |
| Claim Resubmission | Correction Notes | `correctedDiagnosis` | Corrected Diagnosis | `textarea` |  |  |  |
| Claim Resubmission | Correction Notes | `correctedProcedures` | Corrected Procedures | `textarea` |  |  |  |
| Claim Resubmission | Correction Notes | `correctionNotes` | Correction Notes | `textarea` |  |  |  |
| Claim Resubmission | Status | `status` | Status | `text` |  | status |  |
| Claim Resubmission | Status | `resubmissionNumber` | RSB # | `text` |  | resubmissionNumber |  |
| Claim Resubmission | Status | `createdBy` | Created By | `text` |  |  |  |

### Claim Review — `workflow_claim_review_cf`

Screen: 2 page(s) · 3 section(s) · 25 field(s) · UI LIVE · DB BUILT · tables `CLAIMS`, `CLAIM_LINES`, `ELIGIBILITY_CHECKS`, `PAYERS_MASTER`, `PAYER_RULES`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Claim Review Queue | Filter | `wcrPracticeId` | Practice ID (optional, all authorized if blank) | `text` |  |  |  |
| Claim Review Detail | Claim Information | `wcrId` | Claim ID | `text` |  |  |  |
| Claim Review Detail | Claim Information | `wcrClaimNumber` | Claim Number | `text` |  |  |  |
| Claim Review Detail | Claim Information | `wcrPatientName` | Patient | `text` |  |  |  |
| Claim Review Detail | Claim Information | `wcrProviderName` | Provider | `text` |  |  |  |
| Claim Review Detail | Claim Information | `wcrPayerName` | Payer | `text` |  |  |  |
| Claim Review Detail | Claim Information | `wcrServiceDateFrom` | Service Date | `date` |  |  |  |
| Claim Review Detail | Claim Information | `wcrTotalCharge` | Total Charge | `text` |  |  |  |
| Claim Review Detail | Claim Information | `wcrStatus` | Status | `text` |  |  |  |
| Claim Review Detail | Claim Information | `wcrStatusReason` | Status Reason | `textarea` |  |  |  |
| Claim Review Detail | Claim Information | `wcrLineCount` | Service Lines | `number` |  |  |  |
| Claim Review Detail | Claim Information | `wcrDiagnosisCodes` | Diagnosis Codes | `text` |  |  |  |
| Claim Review Detail | Pre-submission Risk Assessment | `wcrFirstPassRiskLevel` | First-Pass Risk Level | `text` |  |  |  |
| Claim Review Detail | Pre-submission Risk Assessment | `wcrPreventableDenialRiskScore` | Preventable Denial Risk Score (0-99) | `number` |  |  |  |
| Claim Review Detail | Pre-submission Risk Assessment | `wcrApprovalReadiness` | Approval Readiness | `text` |  |  |  |
| Claim Review Detail | Pre-submission Risk Assessment | `wcrPriority` | Priority | `text` |  |  |  |
| Claim Review Detail | Pre-submission Risk Assessment | `wcrAgeDays` | Age (days) | `number` |  |  |  |
| Claim Review Detail | Pre-submission Risk Assessment | `wcrReviewSlaStatus` | SLA Status | `text` |  |  |  |
| Claim Review Detail | Pre-submission Risk Assessment | `wcrReviewSlaBucket` | SLA Bucket | `text` |  |  |  |
| Claim Review Detail | Pre-submission Risk Assessment | `wcrReviewSlaAction` | SLA Action | `text` |  |  |  |
| Claim Review Detail | Pre-submission Risk Assessment | `wcrPreSubmissionErrorCount` | Errors | `number` |  |  |  |
| Claim Review Detail | Pre-submission Risk Assessment | `wcrPreSubmissionWarningCount` | Warnings | `number` |  |  |  |
| Claim Review Detail | Pre-submission Risk Assessment | `wcrRecommendedAction` | Recommended Action | `textarea` |  |  |  |
| Claim Review Detail | Pre-submission Risk Assessment | `wcrIssueSummary` | Issue Summary | `text` |  |  |  |
| Claim Review Detail | Pre-submission Risk Assessment | `wcrIssueCount` | Issue Count | `number` |  |  |  |

### Claims — `CLAIMS`

Screen: 1 page(s) · 1 section(s) · 12 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLAIMS`, `CLAIM_LINES`, `CLAIM_STATUS_HISTORY`, `ELIGIBILITY_CHECKS`, `PATIENT_INSURANCES`, `PAYERS_MASTER`, `PAYER_RULES`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Claim | Claim | `claimId` | Claim ID | `text` |  |  |  |
| Claim | Claim | `claimNumber` | Claim Number | `text` |  |  |  |
| Claim | Claim | `claimPatientId` | Patient ID (required) | `text` | Y |  |  |
| Claim | Claim | `claimPracticeId` | Practice ID (required) | `text` | Y |  |  |
| Claim | Claim | `claimProviderId` | Provider ID (required) | `text` | Y |  |  |
| Claim | Claim | `claimPayerId` | Payer ID (required) | `text` | Y |  |  |
| Claim | Claim | `claimStatus` | Status (draft/submitted/accepted/paid/denied/appealed) | `text` |  |  |  |
| Claim | Claim | `claimDateOfService` | Date of Service (YYYY-MM-DD) | `text` |  |  |  |
| Claim | Claim | `claimTotalCharged` | Total Charged ($) | `text` |  |  |  |
| Claim | Claim | `claimTotalPaid` | Total Paid ($, read-only) | `text` |  |  |  |
| Claim | Claim | `claimBalance` | Balance ($, read-only) | `text` |  |  |  |
| Claim | Claim | `claimPrimaryDiagnosis` | Primary Diagnosis (ICD-10) | `text` |  |  |  |

### Dashboard — `dashboard`

Screen: 1 page(s) · 3 section(s) · 11 field(s) · UI LIVE · DB BUILT · tables `CLAIMS`, `DENIALS`, `PAYMENTS`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Dashboard Summary | Claims | `totalClaims` | Total Claims | `text` |  |  |  |
| Dashboard Summary | Claims | `totalCharges` | Total Charges | `text` |  |  |  |
| Dashboard Summary | Claims | `totalBalance` | Total Balance | `text` |  |  |  |
| Dashboard Summary | Claims | `draftCount` | Draft | `text` |  |  |  |
| Dashboard Summary | Claims | `submittedCount` | Submitted | `text` |  |  |  |
| Dashboard Summary | Claims | `paidCount` | Paid | `text` |  |  |  |
| Dashboard Summary | Claims | `deniedCount` | Denied | `text` |  |  |  |
| Dashboard Summary | Payments | `totalPaid` | Total Paid | `text` |  |  |  |
| Dashboard Summary | Payments | `paymentsCount` | Payments Count | `text` |  |  |  |
| Dashboard Summary | Denials | `openDenials` | Open Denials | `text` |  |  |  |
| Dashboard Summary | Denials | `deniedAmount` | Denied Amount | `text` |  |  |  |

### Denials — `DENIALS`

Screen: 1 page(s) · 1 section(s) · 9 field(s) · UI LIVE · DB BUILT · tables `APPEALS`, `AUDIT_LOG`, `CLAIMS`, `DENIALS`, `DENIAL_REASONINGS`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Denial | Denial Details | `denClaimId` | Claim ID | `text` |  |  |  |
| Denial | Denial Details | `denDenialCode` | Denial Code | `text` |  |  |  |
| Denial | Denial Details | `denDenialReason` | Denial Reason | `text` |  |  |  |
| Denial | Denial Details | `denDenialCategory` | Category | `text` |  |  |  |
| Denial | Denial Details | `denStatus` | Status | `text` |  |  |  |
| Denial | Denial Details | `denAmount` | Denied Amount | `text` |  |  |  |
| Denial | Denial Details | `denDenialDate` | Denial Date | `date` |  |  |  |
| Denial | Denial Details | `denActionDeadline` | Action Deadline | `date` |  |  |  |
| Denial | Denial Details | `denNotes` | Notes | `text` |  |  |  |

### Dunning Series — `LETTER_DUNNING_SERIES`

Screen: 1 page(s) · 1 section(s) · 5 field(s) · UI LIVE · DB BUILT · tables `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Letter Dunning Series | Dunning Series (ECW-LT-2; letter_dunning_series table; automated multi-step letter sequences for AR follow-up; steps=JSON array of {dayOffset, templateId, action}) | `ldsId` | Series ID (read-only UUID) | `text` |  |  |  |
| Letter Dunning Series | Dunning Series (ECW-LT-2; letter_dunning_series table; automated multi-step letter sequences for AR follow-up; steps=JSON array of {dayOffset, templateId, action}) | `ldsName` | Series Name (required; max 120 chars) | `text` | Y |  |  |
| Letter Dunning Series | Dunning Series (ECW-LT-2; letter_dunning_series table; automated multi-step letter sequences for AR follow-up; steps=JSON array of {dayOffset, templateId, action}) | `ldsDescription` | Description (optional) | `textarea` |  |  |  |
| Letter Dunning Series | Dunning Series (ECW-LT-2; letter_dunning_series table; automated multi-step letter sequences for AR follow-up; steps=JSON array of {dayOffset, templateId, action}) | `ldsSteps` | Steps (JSON array; [{dayOffset, templateId, action}]; required) | `textarea` | Y |  |  |
| Letter Dunning Series | Dunning Series (ECW-LT-2; letter_dunning_series table; automated multi-step letter sequences for AR follow-up; steps=JSON array of {dayOffset, templateId, action}) | `ldsActive` | Active (true/false; default true) | `checkbox` |  |  |  |

### EDI — `EDI`

Screen: 1 page(s) · 1 section(s) · 11 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `AUTHORIZATIONS`, `CLAIMS`, `CLAIM_EXCEPTIONS`, `PATIENTS`, `PAYERS_MASTER`, `REMITTANCE_BATCHES`, `USERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| EDI Transaction | EDI Transaction (X12 837/835/277/278/999/TA1) | `ediId` | Transaction ID (read-only) | `text` |  |  |  |
| EDI Transaction | EDI Transaction (X12 837/835/277/278/999/TA1) | `ediClaimId` | Claim ID | `text` |  |  |  |
| EDI Transaction | EDI Transaction (X12 837/835/277/278/999/TA1) | `ediTransactionType` | Transaction Set (837P/835/277/278/999/TA1) | `text` |  |  |  |
| EDI Transaction | EDI Transaction (X12 837/835/277/278/999/TA1) | `ediInterchangeId` | Interchange Control Number (ISA13) | `text` |  |  |  |
| EDI Transaction | EDI Transaction (X12 837/835/277/278/999/TA1) | `ediFunctionalGroupId` | Functional Group Control Number (GS06) | `text` |  |  |  |
| EDI Transaction | EDI Transaction (X12 837/835/277/278/999/TA1) | `ediTransactionSetId` | Transaction Set Control Number (ST02) | `text` |  |  |  |
| EDI Transaction | EDI Transaction (X12 837/835/277/278/999/TA1) | `ediPayerId` | Payer ID (EDI trading partner) | `text` |  |  |  |
| EDI Transaction | EDI Transaction (X12 837/835/277/278/999/TA1) | `ediStatus` | EDI Status (pending/submitted/accepted/rejected/error) | `text` |  |  |  |
| EDI Transaction | EDI Transaction (X12 837/835/277/278/999/TA1) | `ediErrorCode` | Error Code (999 AAA segment) | `text` |  |  |  |
| EDI Transaction | EDI Transaction (X12 837/835/277/278/999/TA1) | `ediCreatedAt` | Created At (ISO 8601) | `text` |  |  |  |
| EDI Transaction | EDI Transaction (X12 837/835/277/278/999/TA1) | `ediRawSegment` | Raw Segment Excerpt (EDI element) | `textarea` |  |  |  |

### EDI Queue — `workflow_edi_queue_cf`

Screen: 2 page(s) · 2 section(s) · 15 field(s) · UI LIVE · DB BUILT · tables `CLAIMS`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| EDI Queue | Filter | `weqPracticeId` | Practice ID (optional, all authorized if blank) | `text` |  |  |  |
| EDI Claim Detail | Claim / EDI Information | `weqId` | Claim ID | `text` |  |  |  |
| EDI Claim Detail | Claim / EDI Information | `weqClaimNumber` | Claim Number | `text` |  |  |  |
| EDI Claim Detail | Claim / EDI Information | `weqPatientId` | Patient ID | `text` |  |  |  |
| EDI Claim Detail | Claim / EDI Information | `weqPayerId` | Payer ID | `text` |  |  |  |
| EDI Claim Detail | Claim / EDI Information | `weqTotalCharge` | Total Charge | `text` |  |  |  |
| EDI Claim Detail | Claim / EDI Information | `weqStatus` | Claim Status | `text` |  |  |  |
| EDI Claim Detail | Claim / EDI Information | `weqEdiStatus` | EDI Status | `text` |  |  |  |
| EDI Claim Detail | Claim / EDI Information | `weqEdiBatchId` | EDI Batch ID | `text` |  |  |  |
| EDI Claim Detail | Claim / EDI Information | `weqEdiControlNumber` | EDI Control Number | `text` |  |  |  |
| EDI Claim Detail | Claim / EDI Information | `weqSubmittedAt` | Submitted At | `text` |  |  |  |
| EDI Claim Detail | Claim / EDI Information | `weqSubmittedBy` | Submitted By | `text` |  |  |  |
| EDI Claim Detail | Claim / EDI Information | `weqSubmissionCount` | Submission Count | `number` |  |  |  |
| EDI Claim Detail | Claim / EDI Information | `weqAcknowledgedAt` | Acknowledged At | `text` |  |  |  |
| EDI Claim Detail | Claim / EDI Information | `weqDaysSinceSubmit` | Days Since Submit | `number` |  |  |  |

### Eligibility Queue — `workflow_eligibility_queue_cf`

Screen: 2 page(s) · 2 section(s) · 23 field(s) · UI LIVE · DB BUILT · tables `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Eligibility Queue | Filter | `welqPracticeId` | Practice ID (optional, all authorized if blank) | `text` |  |  |  |
| Eligibility Check Detail | Eligibility Check | `welqId` | Check ID | `text` |  |  |  |
| Eligibility Check Detail | Eligibility Check | `welqPatientName` | Patient | `text` |  |  |  |
| Eligibility Check Detail | Eligibility Check | `welqPatientId` | Patient ID | `text` |  |  |  |
| Eligibility Check Detail | Eligibility Check | `welqPatientInsuranceId` | Insurance ID | `text` |  |  |  |
| Eligibility Check Detail | Eligibility Check | `welqServiceDate` | Service Date | `date` |  |  |  |
| Eligibility Check Detail | Eligibility Check | `welqServiceType` | Service Type | `text` |  |  |  |
| Eligibility Check Detail | Eligibility Check | `welqStatus` | Status | `text` |  |  |  |
| Eligibility Check Detail | Eligibility Check | `welqResponseCode` | Response Code | `text` |  |  |  |
| Eligibility Check Detail | Eligibility Check | `welqResponseMessage` | Response Message | `textarea` |  |  |  |
| Eligibility Check Detail | Eligibility Check | `welqCoverageActive` | Coverage Active | `text` |  |  |  |
| Eligibility Check Detail | Eligibility Check | `welqCopay` | Copay | `text` |  |  |  |
| Eligibility Check Detail | Eligibility Check | `welqDeductible` | Deductible | `text` |  |  |  |
| Eligibility Check Detail | Eligibility Check | `welqDeductibleRemaining` | Deductible Remaining | `text` |  |  |  |
| Eligibility Check Detail | Eligibility Check | `welqCoinsurancePercent` | Coinsurance % | `number` |  |  |  |
| Eligibility Check Detail | Eligibility Check | `welqCheckedAt` | Checked At | `text` |  |  |  |
| Eligibility Check Detail | Eligibility Check | `welqCheckedBy` | Checked By | `text` |  |  |  |
| Eligibility Check Detail | Eligibility Check | `welqClearinghouse` | Clearinghouse | `text` |  |  |  |
| Eligibility Check Detail | Eligibility Check | `welqDaysSinceCheck` | Days Since Check | `number` |  |  |  |
| Eligibility Check Detail | Eligibility Check | `welqQueueCategory` | Queue Category | `text` |  |  |  |
| Eligibility Check Detail | Eligibility Check | `welqRefreshPriority` | Refresh Priority | `text` |  |  |  |
| Eligibility Check Detail | Eligibility Check | `welqRecommendedAction` | Recommended Action | `text` |  |  |  |
| Eligibility Check Detail | Eligibility Check | `welqNextRefreshDueAt` | Next Refresh Due | `text` |  |  |  |

### Export — `EXPORT`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB PARTIAL · tables `CLAIMS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Data Export | Export (REPORTS_EXPORT RBAC; org-scoped CSV download) | `expType` | Export Type (claims/payments/denials) | `text` |  |  |  |
| Data Export | Export (REPORTS_EXPORT RBAC; org-scoped CSV download) | `expFormat` | Format (csv) | `text` |  |  |  |

### Group NPI Rules — `GROUP_NPI_RULES`

Screen: 1 page(s) · 1 section(s) · 9 field(s) · UI LIVE · DB BUILT · tables `APPOINTMENTS`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Group NPI Rule | Group NPI Rule (ECW-BI-11; group_npi_rules table; maps group NPI to provider/facility/payer for HCFA box 33 routing; effective date range) | `gnrId` | Rule ID (read-only UUID) | `text` |  |  |  |
| Group NPI Rule | Group NPI Rule (ECW-BI-11; group_npi_rules table; maps group NPI to provider/facility/payer for HCFA box 33 routing; effective date range) | `gnrGroupNpi` | Group NPI (required; 15 chars max) | `text` | Y |  |  |
| Group NPI Rule | Group NPI Rule (ECW-BI-11; group_npi_rules table; maps group NPI to provider/facility/payer for HCFA box 33 routing; effective date range) | `gnrProviderId` | Provider ID (optional; scope to specific provider) | `text` |  |  |  |
| Group NPI Rule | Group NPI Rule (ECW-BI-11; group_npi_rules table; maps group NPI to provider/facility/payer for HCFA box 33 routing; effective date range) | `gnrFacilityId` | Facility ID (optional; scope to specific facility) | `text` |  |  |  |
| Group NPI Rule | Group NPI Rule (ECW-BI-11; group_npi_rules table; maps group NPI to provider/facility/payer for HCFA box 33 routing; effective date range) | `gnrPayerId` | Payer ID (optional; scope to specific payer) | `text` |  |  |  |
| Group NPI Rule | Group NPI Rule (ECW-BI-11; group_npi_rules table; maps group NPI to provider/facility/payer for HCFA box 33 routing; effective date range) | `gnrEffectiveDateFrom` | Effective From (YYYY-MM-DD; optional) | `text` |  |  |  |
| Group NPI Rule | Group NPI Rule (ECW-BI-11; group_npi_rules table; maps group NPI to provider/facility/payer for HCFA box 33 routing; effective date range) | `gnrEffectiveDateTo` | Effective To (YYYY-MM-DD; optional) | `text` |  |  |  |
| Group NPI Rule | Group NPI Rule (ECW-BI-11; group_npi_rules table; maps group NPI to provider/facility/payer for HCFA box 33 routing; effective date range) | `gnrDescription` | Description (optional; max 200 chars) | `text` |  |  |  |
| Group NPI Rule | Group NPI Rule (ECW-BI-11; group_npi_rules table; maps group NPI to provider/facility/payer for HCFA box 33 routing; effective date range) | `gnrActive` | Active (true/false; default true) | `checkbox` |  |  |  |

### ICD-CPT Rules — `icd_cpt_rules`

Screen: 2 page(s) · 2 section(s) · 12 field(s) · UI LIVE · DB BUILT

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| ICD to CPT Rules | icrListSection | `icrId` | ID | `text` |  |  |  |
| ICD to CPT Rules | icrListSection | `icrIcd10Code` | ICD-10 Code | `text` |  |  |  |
| ICD to CPT Rules | icrListSection | `icrCptCode` | CPT Code | `text` |  |  |  |
| ICD to CPT Rules | icrListSection | `icrModifier` | Modifier | `text` |  |  |  |
| ICD to CPT Rules | icrListSection | `icrAutoSuggest` | Auto-Suggest | `text` |  |  |  |
| ICD to CPT Rules | icrListSection | `icrActive` | Active | `text` |  |  |  |
| ICD to CPT Rules | icrListSection | `icrCreatedAt` | Created At | `text` |  |  |  |
| ICD-CPT Rule Details | icrEditSection | `icrEditPracticeId` | Practice ID (optional) | `text` |  |  |  |
| ICD-CPT Rule Details | icrEditSection | `icrEditIcd10Code` | ICD-10 Code | `text` | Y |  |  |
| ICD-CPT Rule Details | icrEditSection | `icrEditCptCode` | CPT Code | `text` | Y |  |  |
| ICD-CPT Rule Details | icrEditSection | `icrEditModifier` | Modifier | `text` |  |  |  |
| ICD-CPT Rule Details | icrEditSection | `icrEditAutoSuggest` | Auto-Suggest | `select` |  |  |  |

### Payments — `PAYMENTS`

Screen: 1 page(s) · 1 section(s) · 10 field(s) · UI LIVE · DB BUILT · tables `PAYMENTS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Payment | Payment (ERA 835 / manual posting) | `pymId` | Payment ID (read-only) | `text` |  |  |  |
| Payment | Payment (ERA 835 / manual posting) | `pymClaimId` | Claim ID | `text` |  |  |  |
| Payment | Payment (ERA 835 / manual posting) | `pymPaymentNumber` | Payment / Check Number | `text` |  |  |  |
| Payment | Payment (ERA 835 / manual posting) | `pymPayerClaimNumber` | Payer Claim Control Number | `text` |  |  |  |
| Payment | Payment (ERA 835 / manual posting) | `pymPaymentDate` | Payment Date (YYYY-MM-DD) | `text` |  |  |  |
| Payment | Payment (ERA 835 / manual posting) | `pymPaidAmount` | Paid Amount ($) | `text` |  |  |  |
| Payment | Payment (ERA 835 / manual posting) | `pymPaymentType` | Payment Type (check/eft/credit_card/patient) | `text` |  |  |  |
| Payment | Payment (ERA 835 / manual posting) | `pymAdjustmentAmount` | Adjustment Amount ($) | `text` |  |  |  |
| Payment | Payment (ERA 835 / manual posting) | `pymAdjustmentReason` | Adjustment Reason Code (CO/PR/OA/PI) | `text` |  |  |  |
| Payment | Payment (ERA 835 / manual posting) | `pymStatus` | Status (posted/pending/reversed) | `text` |  |  |  |

### Payments — `payments_cf`

Screen: 1 page(s) · 3 section(s) · 27 field(s) · UI LIVE · DB BUILT · tables `PAYMENTS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Payment Detail | Payment | `id` | Payment ID | `text` |  |  |  |
| Payment Detail | Payment | `paymentNumber` | Payment Number | `text` |  |  |  |
| Payment Detail | Payment | `payerClaimNumber` | Payer Claim Number | `text` |  |  |  |
| Payment Detail | Payment | `paymentDate` | Payment Date | `text` |  |  |  |
| Payment Detail | Payment | `postedDate` | Posted Date | `text` |  |  |  |
| Payment Detail | Payment | `paymentType` | Payment Type | `text` |  |  |  |
| Payment Detail | Payment | `status` | Status | `text` |  |  |  |
| Payment Detail | Payment | `isManual` | Manual Payment | `checkbox` |  |  |  |
| Payment Detail | Payment | `manualReason` | Manual Reason | `text` |  |  |  |
| Payment Detail | Amounts | `totalCharge` | Total Charge | `number` |  |  |  |
| Payment Detail | Amounts | `allowedAmount` | Allowed Amount | `number` |  |  |  |
| Payment Detail | Amounts | `paidAmount` | Paid Amount | `number` |  |  |  |
| Payment Detail | Amounts | `adjustedAmount` | Adjusted Amount | `number` |  |  |  |
| Payment Detail | Amounts | `patientResponsibility` | Patient Responsibility | `number` |  |  |  |
| Payment Detail | References | `claimId` | Claim ID | `text` |  |  |  |
| Payment Detail | References | `claimNumber` | Claim Number | `text` |  |  |  |
| Payment Detail | References | `remittanceBatchId` | Remittance Batch ID | `text` |  |  |  |
| Payment Detail | References | `batchNumber` | Batch Number | `text` |  |  |  |
| Payment Detail | References | `eftTraceNumber` | EFT Trace Number | `text` |  |  |  |
| Payment Detail | References | `checkNumber` | Check Number | `text` |  |  |  |
| Payment Detail | References | `patientName` | Patient Name | `text` |  |  |  |
| Payment Detail | References | `payerName` | Payer Name | `text` |  |  |  |
| Payment Detail | References | `serviceDate` | Service Date | `text` |  |  |  |
| Payment Detail | References | `createdAt` | Created At | `text` |  |  |  |
| Payment Detail | References | `practiceId` | Practice ID | `text` |  |  |  |
| Payment Detail | References | `isRecoupment` | Recoupment | `checkbox` |  |  |  |
| Payment Detail | References | `recoupmentReason` | Recoupment Reason | `text` |  |  |  |

### Prior Authorizations — `AUTHORIZATIONS`

Screen: 1 page(s) · 1 section(s) · 14 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `AUTHORIZATIONS`, `AUTH_REQUIRED_RULES`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Prior Authorization | Authorization (ECW-BI-18) | `azId` | Auth ID (read-only) | `text` |  |  |  |
| Prior Authorization | Authorization (ECW-BI-18) | `azPracticeId` | Practice ID (required) | `text` | Y |  |  |
| Prior Authorization | Authorization (ECW-BI-18) | `azPatientId` | Patient ID (required) | `text` | Y |  |  |
| Prior Authorization | Authorization (ECW-BI-18) | `azPayerId` | Payer ID (required) | `text` | Y |  |  |
| Prior Authorization | Authorization (ECW-BI-18) | `azProviderId` | Provider ID (optional) | `text` |  |  |  |
| Prior Authorization | Authorization (ECW-BI-18) | `azCptCode` | CPT Code (procedure requiring auth) | `text` |  |  |  |
| Prior Authorization | Authorization (ECW-BI-18) | `azIcd10Code` | ICD-10 Diagnosis Code | `text` |  |  |  |
| Prior Authorization | Authorization (ECW-BI-18) | `azAuthNumber` | Authorization Number (from payer) | `text` |  |  |  |
| Prior Authorization | Authorization (ECW-BI-18) | `azStatus` | Status (pending/approved/denied/expired/cancelled) | `text` |  |  |  |
| Prior Authorization | Authorization (ECW-BI-18) | `azEffectiveDate` | Effective Date (YYYY-MM-DD) | `text` |  |  |  |
| Prior Authorization | Authorization (ECW-BI-18) | `azExpirationDate` | Expiration Date (YYYY-MM-DD) | `text` |  |  |  |
| Prior Authorization | Authorization (ECW-BI-18) | `azUnitsApproved` | Units Approved (integer) | `text` |  |  |  |
| Prior Authorization | Authorization (ECW-BI-18) | `azUnitsUsed` | Units Used (integer) | `text` |  |  |  |
| Prior Authorization | Authorization (ECW-BI-18) | `azNotes` | Notes | `textarea` |  |  |  |

### Quality Measures — `QUALITY_MEASURES`

Screen: 1 page(s) · 1 section(s) · 7 field(s) · UI LIVE · DB BUILT

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Quality Measure | Quality Measure (ECW-BI-30; QualityMeasuresRoutes; PQRS/MIPS HEDIS measures; seeded standard CMS measures (CMS110/128/130/147/165/182/226/236/317/349/50/69/68/2 + DSRIP-LSM01); custom measures addable via POST; GET /suggest for per-visit applicable measures; attestations tracked separately via quality_measures_attestations) | `qmId` | Measure ID (read-only UUID) | `text` |  |  |  |
| Quality Measure | Quality Measure (ECW-BI-30; QualityMeasuresRoutes; PQRS/MIPS HEDIS measures; seeded standard CMS measures (CMS110/128/130/147/165/182/226/236/317/349/50/69/68/2 + DSRIP-LSM01); custom measures addable via POST; GET /suggest for per-visit applicable measures; attestations tracked separately via quality_measures_attestations) | `qmMeasureNumber` | Measure Number (required; e.g. CMS110/CMS128; max 40) | `text` | Y |  |  |
| Quality Measure | Quality Measure (ECW-BI-30; QualityMeasuresRoutes; PQRS/MIPS HEDIS measures; seeded standard CMS measures (CMS110/128/130/147/165/182/226/236/317/349/50/69/68/2 + DSRIP-LSM01); custom measures addable via POST; GET /suggest for per-visit applicable measures; attestations tracked separately via quality_measures_attestations) | `qmName` | Measure Name (required; max 200 chars) | `text` | Y |  |  |
| Quality Measure | Quality Measure (ECW-BI-30; QualityMeasuresRoutes; PQRS/MIPS HEDIS measures; seeded standard CMS measures (CMS110/128/130/147/165/182/226/236/317/349/50/69/68/2 + DSRIP-LSM01); custom measures addable via POST; GET /suggest for per-visit applicable measures; attestations tracked separately via quality_measures_attestations) | `qmDescription` | Description (required; full measure text) | `textarea` | Y |  |  |
| Quality Measure | Quality Measure (ECW-BI-30; QualityMeasuresRoutes; PQRS/MIPS HEDIS measures; seeded standard CMS measures (CMS110/128/130/147/165/182/226/236/317/349/50/69/68/2 + DSRIP-LSM01); custom measures addable via POST; GET /suggest for per-visit applicable measures; attestations tracked separately via quality_measures_attestations) | `qmCptTriggers` | CPT Triggers (optional; comma-separated CPT codes that trigger this measure) | `text` |  |  |  |
| Quality Measure | Quality Measure (ECW-BI-30; QualityMeasuresRoutes; PQRS/MIPS HEDIS measures; seeded standard CMS measures (CMS110/128/130/147/165/182/226/236/317/349/50/69/68/2 + DSRIP-LSM01); custom measures addable via POST; GET /suggest for per-visit applicable measures; attestations tracked separately via quality_measures_attestations) | `qmIcdTriggers` | ICD-10 Triggers (optional; comma-separated ICD codes) | `text` |  |  |  |
| Quality Measure | Quality Measure (ECW-BI-30; QualityMeasuresRoutes; PQRS/MIPS HEDIS measures; seeded standard CMS measures (CMS110/128/130/147/165/182/226/236/317/349/50/69/68/2 + DSRIP-LSM01); custom measures addable via POST; GET /suggest for per-visit applicable measures; attestations tracked separately via quality_measures_attestations) | `qmActive` | Active (true/false; default true) | `checkbox` |  |  |  |

### Reconciliation — `RECONCILIATION`

Screen: 1 page(s) · 1 section(s) · 10 field(s) · UI LIVE · DB BUILT · tables `CLAIMS`, `PATIENTS`, `PAYMENTS`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Reconciliation | Payment-to-Claim Reconciliation (read-only) | `recId` | Payment ID | `text` |  |  |  |
| Reconciliation | Payment-to-Claim Reconciliation (read-only) | `recPaymentNumber` | Payment Number | `text` |  |  |  |
| Reconciliation | Payment-to-Claim Reconciliation (read-only) | `recPayerClaimNumber` | Payer Claim Number | `text` |  |  |  |
| Reconciliation | Payment-to-Claim Reconciliation (read-only) | `recPaymentDate` | Payment Date | `text` |  |  |  |
| Reconciliation | Payment-to-Claim Reconciliation (read-only) | `recPaidAmount` | Paid Amount ($) | `text` |  |  |  |
| Reconciliation | Payment-to-Claim Reconciliation (read-only) | `recPaymentType` | Payment Type (check/eft/credit_card/patient) | `text` |  |  |  |
| Reconciliation | Payment-to-Claim Reconciliation (read-only) | `recStatus` | Status (matched/unmatched/partial) | `text` |  |  |  |
| Reconciliation | Payment-to-Claim Reconciliation (read-only) | `recClaimId` | Matched Claim ID | `text` |  |  |  |
| Reconciliation | Payment-to-Claim Reconciliation (read-only) | `recClaimNumber` | Matched Claim Number | `text` |  |  |  |
| Reconciliation | Payment-to-Claim Reconciliation (read-only) | `recPatientName` | Patient Name | `text` |  |  |  |

### Reconciliation — `reconciliation_cf`

Screen: 2 page(s) · 2 section(s) · 21 field(s) · UI LIVE · DB BUILT · tables `CLAIMS`, `PATIENTS`, `PAYMENTS`, `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Reconciliation Summary | Payment Statistics | `recTotalPayments` | Total Payments | `number` |  |  |  |
| Reconciliation Summary | Payment Statistics | `recMatchedPayments` | Matched Payments | `number` |  |  |  |
| Reconciliation Summary | Payment Statistics | `recUnmatchedPayments` | Unmatched Payments | `number` |  |  |  |
| Reconciliation Summary | Payment Statistics | `recTotalPaid` | Total Paid | `text` |  |  |  |
| Reconciliation Summary | Payment Statistics | `recMatchedAmount` | Matched Amount | `text` |  |  |  |
| Reconciliation Summary | Payment Statistics | `recUnmatchedAmount` | Unmatched Amount | `text` |  |  |  |
| Reconciliation Summary | Payment Statistics | `recReconciliationRate` | Reconciliation Rate (%) | `text` |  |  |  |
| Reconciliation Summary | Payment Statistics | `recReconciliationStatus` | Reconciliation Status | `select` |  |  |  |
| Reconciliation Summary | Payment Statistics | `recRecommendedAction` | Recommended Action | `text` |  |  |  |
| Unmatched Payments | Payment Detail | `recUnmId` | Payment ID | `text` |  |  |  |
| Unmatched Payments | Payment Detail | `recUnmPaymentNumber` | Payment Number | `text` |  |  |  |
| Unmatched Payments | Payment Detail | `recUnmPayerClaimNumber` | Payer Claim Number | `text` |  |  |  |
| Unmatched Payments | Payment Detail | `recUnmPaymentDate` | Payment Date | `date` |  |  |  |
| Unmatched Payments | Payment Detail | `recUnmPaidAmount` | Paid Amount | `text` |  |  |  |
| Unmatched Payments | Payment Detail | `recUnmPaymentType` | Payment Type | `text` |  |  |  |
| Unmatched Payments | Payment Detail | `recUnmStatus` | Status | `text` |  |  |  |
| Unmatched Payments | Payment Detail | `recUnmClaimId` | Claim ID | `text` |  |  |  |
| Unmatched Payments | Payment Detail | `recUnmClaimNumber` | Claim Number | `text` |  |  |  |
| Unmatched Payments | Payment Detail | `recUnmPatientName` | Patient | `text` |  |  |  |
| Unmatched Payments | Payment Detail | `recUnmMatchStatus` | Match Status | `text` |  |  |  |
| Unmatched Payments | Payment Detail | `recUnmRecommendedAction` | Recommended Action | `text` |  |  |  |

### Remittance (ERA) — `REMITTANCE`

Screen: 1 page(s) · 1 section(s) · 14 field(s) · UI LIVE · DB BUILT · tables `PRACTICES`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Remittance Batch | Remittance Batch (ERA 835) | `remId` | Batch ID (read-only) | `text` |  |  |  |
| Remittance Batch | Remittance Batch (ERA 835) | `remPracticeId` | Practice ID (required) | `text` | Y |  |  |
| Remittance Batch | Remittance Batch (ERA 835) | `remPayerId` | Payer ID | `text` |  |  |  |
| Remittance Batch | Remittance Batch (ERA 835) | `remBatchNumber` | Batch Number | `text` |  |  |  |
| Remittance Batch | Remittance Batch (ERA 835) | `remCheckNumber` | Check / EFT Check Number | `text` |  |  |  |
| Remittance Batch | Remittance Batch (ERA 835) | `remEftTraceNumber` | EFT Trace Number | `text` |  |  |  |
| Remittance Batch | Remittance Batch (ERA 835) | `remBatchDate` | Batch Date (YYYY-MM-DD) | `text` |  |  |  |
| Remittance Batch | Remittance Batch (ERA 835) | `remPaymentMethod` | Payment Method (check/eft/virtual_card) | `text` |  |  |  |
| Remittance Batch | Remittance Batch (ERA 835) | `remTotalAmount` | Total Amount ($) | `text` |  |  |  |
| Remittance Batch | Remittance Batch (ERA 835) | `remAppliedAmount` | Applied Amount ($) | `text` |  |  |  |
| Remittance Batch | Remittance Batch (ERA 835) | `remUnappliedAmount` | Unapplied Amount ($) | `text` |  |  |  |
| Remittance Batch | Remittance Batch (ERA 835) | `remTotalClaims` | Total Claims in Batch | `text` |  |  |  |
| Remittance Batch | Remittance Batch (ERA 835) | `remStatus` | Status (pending/posted/partial/error) | `text` |  |  |  |
| Remittance Batch | Remittance Batch (ERA 835) | `remEdiFileName` | EDI 835 File Name | `text` |  |  |  |

### Reports — `REPORTS`

Screen: 1 page(s) · 1 section(s) · 6 field(s) · UI LIVE · DB MISSING · tables `APPOINTMENTS`, `AUTHORIZATIONS`, `CLAIMS`, `DENIALS`, `ELIGIBILITY_CHECKS`, `ENCOUNTERS`, `PAYERS_MASTER`, `PAYMENTS`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Report | Analytics Report (REPORTS_VIEW RBAC; ECW-BI-* report family) | `rptType` | Report Type | `text` |  |  |  |
| Report | Analytics Report (REPORTS_VIEW RBAC; ECW-BI-* report family) | `rptPracticeId` | Practice ID | `text` |  |  |  |
| Report | Analytics Report (REPORTS_VIEW RBAC; ECW-BI-* report family) | `rptDateFrom` | Date From | `text` |  |  |  |
| Report | Analytics Report (REPORTS_VIEW RBAC; ECW-BI-* report family) | `rptDateTo` | Date To | `text` |  |  |  |
| Report | Analytics Report (REPORTS_VIEW RBAC; ECW-BI-* report family) | `rptGeneratedAt` | Generated At | `text` |  |  |  |
| Report | Analytics Report (REPORTS_VIEW RBAC; ECW-BI-* report family) | `rptSummary` | Summary Data (JSON / table rows) | `textarea` |  |  |  |

### Reports — `reports`

Screen: 1 page(s) · 1 section(s) · 3 field(s) · UI LIVE · DB MISSING · tables `APPOINTMENTS`, `AUTHORIZATIONS`, `CLAIMS`, `DENIALS`, `ELIGIBILITY_CHECKS`, `ENCOUNTERS`, `PAYERS_MASTER`, `PAYMENTS`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Report | Report Parameters | `practiceId` | Practice | `text` |  |  |  |
| Report | Report Parameters | `fromDate` | From Date | `text` |  |  |  |
| Report | Report Parameters | `toDate` | To Date | `text` |  |  |  |

### Result Charge Rules — `result_charge_rules`

Screen: 2 page(s) · 2 section(s) · 15 field(s) · UI LIVE · DB BUILT

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Result-Based Charge Rules | rcrListSection | `rcrId` | ID | `text` |  |  |  |
| Result-Based Charge Rules | rcrListSection | `rcrResultType` | Result Type | `text` |  |  |  |
| Result-Based Charge Rules | rcrListSection | `rcrTriggerCode` | Trigger Code | `text` |  |  |  |
| Result-Based Charge Rules | rcrListSection | `rcrCptCode` | CPT Code | `text` |  |  |  |
| Result-Based Charge Rules | rcrListSection | `rcrIcd10Default` | ICD-10 Default | `text` |  |  |  |
| Result-Based Charge Rules | rcrListSection | `rcrDescription` | Description | `text` |  |  |  |
| Result-Based Charge Rules | rcrListSection | `rcrUnits` | Units | `text` |  |  |  |
| Result-Based Charge Rules | rcrListSection | `rcrActive` | Active | `text` |  |  |  |
| Add Charge Rule | rcrCreateSection | `rcrCreatePracticeId` | Practice ID (optional) | `text` |  |  |  |
| Add Charge Rule | rcrCreateSection | `rcrCreateResultType` | Result Type | `select` |  |  |  |
| Add Charge Rule | rcrCreateSection | `rcrCreateTriggerCode` | Trigger Code (LOINC/CPT) | `text` |  |  |  |
| Add Charge Rule | rcrCreateSection | `rcrCreateCptCode` | CPT Code to Charge | `text` | Y |  |  |
| Add Charge Rule | rcrCreateSection | `rcrCreateIcd10Default` | ICD-10 Default | `text` |  |  |  |
| Add Charge Rule | rcrCreateSection | `rcrCreateDescription` | Description | `textarea` |  |  |  |
| Add Charge Rule | rcrCreateSection | `rcrCreateUnits` | Default Units | `text` |  |  |  |

### Rule Grammar — `RULE_GRAMMAR`

Screen: 1 page(s) · 1 section(s) · 6 field(s) · UI LIVE · DB BUILT

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Rule Grammar Schema (read-only) | Rule Grammar (fields, operators, limits for RuleGrammarValidator) | `rgGrammarVersion` | Grammar Version (read-only) | `text` |  |  |  |
| Rule Grammar Schema (read-only) | Rule Grammar (fields, operators, limits for RuleGrammarValidator) | `rgFields` | Available Fields (JSON array; read-only) | `textarea` |  |  |  |
| Rule Grammar Schema (read-only) | Rule Grammar (fields, operators, limits for RuleGrammarValidator) | `rgOps` | Available Operators (JSON array; read-only) | `textarea` |  |  |  |
| Rule Grammar Schema (read-only) | Rule Grammar (fields, operators, limits for RuleGrammarValidator) | `rgMaxDepth` | Max Nesting Depth (read-only) | `text` |  |  |  |
| Rule Grammar Schema (read-only) | Rule Grammar (fields, operators, limits for RuleGrammarValidator) | `rgMaxInValues` | Max IN() Array Values (read-only) | `text` |  |  |  |
| Rule Grammar Schema (read-only) | Rule Grammar (fields, operators, limits for RuleGrammarValidator) | `rgSchemaUrl` | JSON Schema URL (read-only) | `text` |  |  |  |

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

## Dermatology

### Acne Management — `dermatology_acne_cf`

Screen: 1 page(s) · 2 section(s) · 9 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Acne Vulgaris Management | Acne Severity Assessment | `severity_grade` | Severity Grade (Global Acne Assessment) | `select` |  |  |  |
| Acne Vulgaris Management | Acne Severity Assessment | `distribution` | Distribution | `select` |  |  |  |
| Acne Vulgaris Management | Acne Severity Assessment | `scarring` | Scarring present (atrophic / ice-pick / boxcar / rolling — resurfacing after active disease controlled) | `checkbox` |  |  |  |
| Acne Vulgaris Management | Acne Severity Assessment | `prior_treatment_failure` | Prior Treatments Failed (topicals, antibiotics, hormonal — duration and response) | `textarea` |  |  |  |
| Acne Vulgaris Management | Treatment Plan | `topical_retinoid` | Topical Retinoid (cornerstone — unclog pores) | `select` |  |  |  |
| Acne Vulgaris Management | Treatment Plan | `topical_antimicrobial` | Topical Antimicrobial | `select` |  |  |  |
| Acne Vulgaris Management | Treatment Plan | `oral_antibiotic` | Oral Antibiotic (limit to 3-6 months max) | `select` |  |  |  |
| Acne Vulgaris Management | Treatment Plan | `hormonal` | Hormonal Therapy (females only) | `select` |  |  |  |
| Acne Vulgaris Management | Treatment Plan | `isotretinoin` | Isotretinoin referral initiated (severe nodulocystic / scarring / treatment-resistant — iPLEDGE program enrollment required) | `checkbox` |  |  |  |

### Acne Treatment — `dermatology_acne_treatment_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Acne Vulgaris Treatment | Acne Stepwise Therapy | `acne_f1` | Acne Classification: MILD (Comedones; Papules/Pustules Under 20); MODERATE (20-100 Lesions; Some Nodules); SEVERE (Over 100; Nodules/Cysts; Scarring); MILD: TOPICAL RETINOID (Adapalene 0.1% OTC or 0.3%; Tretinoin 0.025-0.1%; Apply Evening; Sun Protection; Initial Purge Warn); TOPICAL BPO (2.5-10%; Bactericidal; Reduces Resistance; Bleaches Fabrics/Linens); TOPICAL CLINDAMYCIN (Combine With BPO to Reduce Resistance; 1-2%); AZELAIC ACID 15-20% (PIH; Melasma; Rosacea); NIACINAMIDE 4-10% OTC; SALICYLIC ACID 0.5-2% Comedolytic; MODERATE: ADD ORAL TETRACYCLINE (Doxycycline 50-100 mg BID or DR 40 mg QD; Minocycline 100 mg BID; Take With Food; Photosensitivity); Limit Oral Antibiotic Duration 3-6 Months | `text` |  |  |  |
| Acne Vulgaris Treatment | Acne Stepwise Therapy | `acne_f2` | Isotretinoin and Hormonal Therapy | `select` |  |  |  |

### Acne Vulgaris — `acne_vulgaris_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Acne Vulgaris Management Visit | Patient & Acne Severity | `patientId` | Patient | `typeahead` | Y |  |  |
| Acne Vulgaris Management Visit | Patient & Acne Severity | `visitDate` | Visit Date | `date` | Y |  |  |
| Acne Vulgaris Management Visit | Patient & Acne Severity | `provider` | Dermatologist / Provider | `typeahead` | Y |  |  |
| Acne Vulgaris Management Visit | Patient & Acne Severity | `acneSeverity` | Acne Severity (IGA Scale) | `select` | Y |  |  |
| Acne Vulgaris Management Visit | Patient & Acne Severity | `acneType` | Predominant Acne Lesion Type | `select` | Y |  |  |
| Acne Vulgaris Management Visit | Patient & Acne Severity | `distribution` | Distribution | `text` |  |  |  |
| Acne Vulgaris Management Visit | Contributing Factors | `factors` | Contributing Factors & History | `textarea` | Y |  |  |
| Acne Vulgaris Management Visit | Contributing Factors | `lesionCount` | Lesion Count | `text` |  |  |  |
| Acne Vulgaris Management Visit | Treatment Plan | `plan` | Assessment & Treatment Plan | `textarea` | Y |  |  |

### Acne Vulgaris — `dermatology_acne_vulgaris_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Acne Vulgaris — Topical, Oral Antibiotics, Hormonal, and Isotretinoin | Acne Pathogenesis, Classification, and Grading | `acne_f1` | Acne Evaluation: PATHOGENESIS (FOUR KEY FACTORS: FOLLICULAR HYPERKERATINIZATION COMEDONE FORMATION; EXCESS SEBUM ANDROGEN DRIVEN; CUTIBACTERIUM ACNES FORMERLY PROPIONIBACTERIUM ACNES COLONIZATION; INFLAMMATION CYTOKINE CASCADE; TYPES (COMEDONAL: OPEN BLACKHEADS; CLOSED WHITEHEADS; NON-INFLAMMATORY; INFLAMMATORY: PAPULES PUSTULES NODULES CYSTS; ACNE CONGLOBATA: SEVERE NODULAR TUNNELING; ACNE FULMINANS: SEVERE SYSTEMIC FEVER JOINT PAIN; GRADING SEVERITY (MILD: COMEDONES FEW PAPULOPUSTULES NO NODULES; MODERATE: MANY PAPULOPUSTULES SOME NODULES; SEVERE: NODULOCYSTIC EXTENSIVE; SITES (FACE CHEEKS FOREHEAD; BACK; CHEST; SHOULDERS; HORMONAL PATTERNS (ADULT FEMALE: MANDIBULAR JAWLINE CHIN CYCLIC; PCOS HYPERANDROGENISM; LATE ONSET MALE DRUGS; TRIGGERS (ANDROGENIC HORMONES: PUBERTY PCOS ANABOLIC STEROIDS TESTOSTERONE; COSMETICS OCCLUSIVE POMADE ACNE; MEDICATIONS: LITHIUM CORTICOSTEROIDS PHENYTOIN IODIDES; MECHANICAL FRICTION HELMET CHIN STRAP; DAIRY HIGH GLYCEMIC DIET POSSIBLE; STRESS EXACERBATION; SCARRING (ATROPHIC ICE PICK BOXCAR ROLLING; KELOID HYPERTROPHIC POST-INFLAMMATORY HYPERPIGMENTATION; PERMANENT SKIN CHANGES; PSYCHOLOGICAL IMPACT DEPRESSION ANXIETY; NEONATAL INFANTILE ACNE: DIFFERENT ORGANISM MALASSEZIA Or HORMONAL TRANSIENT) | `text` |  |  |  |
| Acne Vulgaris — Topical, Oral Antibiotics, Hormonal, and Isotretinoin | Acne Pathogenesis, Classification, and Grading | `acne_f2` | Topical Systemic Hormonal and Isotretinoin Treatment | `select` |  |  |  |

### Acne and Rosacea — `dermatology_acne_rosacea_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Acne Vulgaris and Rosacea — Treatment Ladders | Acne Vulgaris and Rosacea Management | `acne_f1` | Acne and Rosacea Evaluation: ACNE VULGARIS PATHOGENESIS (MULTIFACTORIAL: Excess Sebum Production; Follicular Hyperkeratinization; Cutibacterium Acnes Colonization; Inflammation IL-1 IL-17; HORMONAL COMPONENT Androgens Stimulate Sebocytes; CLASSIFICATION COMEDONAL Under 12Y; PAPULOPUSTULAR Inflammatory Moderate; NODULAR Large Deep Painful; CYSTIC Nodulocystic Severe Risk Scarring; ACNE CONGLOBATA Sinus Tracts Most Severe; GRADING Mild Under 20 Lesions; Moderate 20-100; Severe Over 100 Or Cystic Or Scarring; TREATMENT LADDER MILD COMEDONAL: TOPICAL RETINOID Adapalene 0.1-0.3 pct Gel Tretinoin 0.025-0.1 pct First-Line; BENZOYL PEROXIDE BPO 2.5-10 pct Keratolytic Antimicrobial; COMBINATION Adapalene BPO Fixed Dose Epiduo; AZELAIC ACID 20 pct Alternative; MODERATE PAPULOPUSTULAR: TOPICAL RETINOID Plus BPO Plus Antibiotic Gel Clindamycin; ORAL DOXYCYCLINE 100 mg QD-BID MOST COMMON; SARECYCLINE 1.5 mg/kg Narrow Spectrum; MAXIMUM 3 MONTHS ORAL ANTIBIOTICS Then Maintain BPO Resistance; SEVERE NODULAR CYSTIC: ORAL ISOTRETINOIN 0.5-1 mg/kg/D Total Dose 120-150 mg/kg; IPLEDGE PROGRAM Two Forms Contraception Fertile Women Monthly Pregnancy Test; TERATOGEN Box Warning; SE Cheilitis Dry Skin Triglycerides LFTs; SPIRONOLACTONE 50-200 mg/D Women Hormonal Anti-Androgen; HORMONAL OCP Yaz Ortho Tri-Cyclen FDA Approved Acne; INTRALESIONAL TRIAMCINOLONE 2.5 mg/mL Cystic Immediate; POST-INFLAMMATORY HYPERPIGMENTATION Azelaic Niacinamide | `text` |  |  |  |
| Acne Vulgaris and Rosacea — Treatment Ladders | Acne Vulgaris and Rosacea Management | `acne_f2` | Rosacea Subtypes and Management | `select` |  |  |  |

### Atopic Dermatitis — `dermatology_atopic_dermatitis_depth_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Atopic Dermatitis — Pathogenesis, Biologics, and JAK Inhibitors | AD Pathogenesis and Topical Therapy | `ad_f1` | AD Pathogenesis: FLG Filaggrin Mutation Impaired Skin Barrier, Th2/Th22 Skewing IL-4/IL-13/IL-31 Pruritogenic, Staph Aureus 90% Lesional, EASI/IGA Scoring, Atopic March AD to Rhinitis to Asthma, and Stepwise Care (FLG loss-of-function 30% European AD; transepidermal water loss; Th2: IL-4/IL-13/IL-31 pruritus; Th22 epidermal hyperplasia; Th17 more in Asian AD; IgE elevated; ATOPIC MARCH; SCORING: EASI; IGA 0-4; NRS pruritus; COMORBIDITIES: depression 50% severe AD; sleep disturbance; food allergy; STAPH AUREUS: 90% lesional; IL-13 drives colonization; superantigen; STEP 1: emollients ceramide QD-BID; soak-and-seal; STEP 2: TCS low potency face/folds; mid body; 2-4 weeks; TACHYPHYLAXIS; TCI tacrolimus 0.03% age 2-15 or 0.1% adults face/folds BLACK BOX malignancy; CRISABOROLE 2% PDE4 mild-moderate; RUXOLITINIB CREAM 1.5% JAK1/2 FDA age 12+ max 8 weeks 20% BSA) | `text` |  |  |  |
| Atopic Dermatitis — Pathogenesis, Biologics, and JAK Inhibitors | AD Pathogenesis and Topical Therapy | `ad_f2` | AD Dupilumab and IL-13 Biologics: Dupilumab Anti-IL4Ra FDA 6 Months SOLO 38% IGA 0-1 vs. 10% Placebo 300mg Q2W Conjunctivitis 10-30%; Tralokinumab Anti-IL13 ECZTRA 300mg Q2W then Q4W; Lebrikizumab ADvocate 500mg Loading then Q4W Maintenance (DUPILUMAB: anti-IL4Ralpha dual block IL-4+IL-13; FDA >=6 months; also asthma CRS-NP EoE; 300 mg Q2W 600 mg loading; SOLO 1/2: IGA 0-1 38% vs. 10%; EASI-75 52% vs. 15%; CONJUNCTIVITIS 10-30% treat topical cyclosporine; no increased infection risk; TRALOKINUMAB (Adbry): selective anti-IL13; 600 mg loading then 300 mg Q2W; Q4W if controlled 16 weeks; ECZTRA trials; less conjunctivitis vs. dupilumab; LEBRIKIZUMAB (Ebglyss): anti-IL13; ADvocate; 500 mg loading x2 weeks then 250 mg Q2W; Q4W maintenance after 16 weeks; NEMOLIZUMAB anti-IL31Ra: pruritus targeted; FDA 2024) | `text` |  |  |  |
| Atopic Dermatitis — Pathogenesis, Biologics, and JAK Inhibitors | AD Oral JAK Inhibitors and Second-Line | `ad_f3` | AD JAK1 Inhibitors Oral: Upadacitinib 15-30 mg QD FDA 12+ Years Measure Up IGA 50-62% vs. 7%; Abrocitinib 100-200 mg QD JADE IGA 43% 200 mg; Both Require Black Box Warning Serious Infections Malignancy MACE Thrombosis; Screen TB HBV; Prefer Dupilumab for Children | `select` |  |  |  |
| Atopic Dermatitis — Pathogenesis, Biologics, and JAK Inhibitors | AD Oral JAK Inhibitors and Second-Line | `ad_f4` | AD Topical Ruxolitinib and Emerging Therapies: Opzelura 1.5% Cream JAK1/2 FDA Age 12+ Mild-Moderate 8 Weeks Max 20% BSA (TRuE-AD IGA 0-1 38% vs. 25%); Tapinarof AhR Agonist Vtama 1% FDA Age 2+; Roflumilast 0.15% Zoryve Cream PDE4; and Tralokinumab Pediatric Age 6+ | `select` |  |  |  |
