# CF Tracking — Field-Level Detail (part 27 of 41)

Companion to [PracticeForceOneCFTracking](PracticeForceOneCFTracking). Domains in this part: **Dermatology**, **RCM**.

Every field of every published CF definition in these domains, exactly as the runtime renders it (read live from `/api/form-configurations`). `bind` is the write target when the definition overrides the field id.

## Dermatology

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

### Atopic Dermatitis — `dermatology_atopic_dermatitis_cf`

Screen: 1 page(s) · 3 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Atopic Dermatitis: Severity Assessment, Barrier Repair, Biologics, and JAK Inhibitor Therapy | Atopic Dermatitis Diagnosis: Hanifin-Rajka Criteria, EASI IGA Severity, and Trigger Assessment | `ad_class` | Atopic Dermatitis Diagnosis and Severity: Hanifin-Rajka Criteria: Major 3 of 4: Pruritus; Typical Morphology and Distribution; Flexural Lichenification Adults; Facial and Extensor Infants; Chronic Relapsing Dermatitis; Personal or Family History Atopy; Minor: Many Including Xerosis Ichthyosis Keratoconus Food Intolerance IgE Elevation; UK Working Party Criteria Simpler: Pruritus Plus 3 of: Rash Flexural History; Current Flexural Rash; Dry Skin General; Personal Atopy History; Age Onset Below 2; Severity Scores: IGA Investigator Global Assessment 0-4: Clear IGA0; Almost Clear IGA1; Mild IGA2; Moderate IGA3; Severe IGA4; EASI Eczema Area and Severity Index 0-72: Area Percent 6 Regions; Severity Erythema Edema Excoriation Lichenification 0-3; Clinical Threshold: Moderate IGA3 or EASI Above 16 Most Biologic Trials; NRS Pruritus 0-10; DLQI Quality of Life; POEM Patient Oriented Eczema Measure; Morphology: Acute: Vesicular Weeping Crusted; Subacute: Papular Scaling; Chronic: Lichenification Hyperpigmentation; Distribution: Infants: Face Scalp Extensor; Children: Antecubital Popliteal Neck; Adults: Flexural Hand Eyelid Neck; Triggers: Irritants Soap Detergent Water; Allergens Dust Mite Pet Pollen; Infection S Aureus Colonization 90%; Temperature Extremes; Stress; Food IgE-Mediated Young Children Milk Egg Peanut Wheat; Filaggrin FLG Loss-of-Function Mutation Skin Barrier Genetics European; Th2 Immune Pathway IL-4 IL-13 IL-31 Key Cytokines; IgE Elevation Often Correlated Severity; Patch Testing Contact Sensitization | `select` |  |  |  |
| Atopic Dermatitis: Severity Assessment, Barrier Repair, Biologics, and JAK Inhibitor Therapy | Atopic Dermatitis Diagnosis: Hanifin-Rajka Criteria, EASI IGA Severity, and Trigger Assessment | `ad_workup` | Atopic Dermatitis Workup and Pre-Systemic Assessment | `text` |  |  |  |
| Atopic Dermatitis: Severity Assessment, Barrier Repair, Biologics, and JAK Inhibitor Therapy | AD Treatment: Emollients, Topical Steroids, Dupilumab, Tralokinumab, and JAK Inhibitors | `ad_treatment` | Atopic Dermatitis Treatment: Basic Skincare: Emollients Moisturizers Core Every Day Apply After Bath; Ceramide-Containing Moisturizers Barrier Repair; Gentle Soap-Free Cleanser; Avoid Irritants Fragrance; Wet Wrap Therapy Severe Acute; Trigger Identification Avoidance; Topical Therapy: TCS Topical Corticosteroids Mainstay Flares: Low-Potency Hydrocortisone 1-2.5% Face Thin Skin; Mid-Potency Triamcinolone 0.1%; High-Potency Clobetasol 0.05% Thick Skin Short-Term; Skin Atrophy Risk Face Folds; Topical Calcineurin Inhibitors TCI: Tacrolimus 0.03% 0.1% Pimecrolimus 1%; Face Eyelids Skin Folds; Steroid-Sparing Non-Atrophogenic; Black Box Malignancy Theoretical Outdated; Crisaborole Eucrisa PDE4 Inhibitor 2% Non-Steroidal Mild Moderate; Ruxolitinib Opzelura JAK1/2 Cream 1.5% Mild-Moderate 12+ Years Topical; Biologics Moderate-Severe: Dupilumab Dupixent IL-4 IL-13 Receptor Alpha Dual Block: 600mg Load Then 300mg Q2W Adult; 200mg or 300mg Q4W Weight-Based Pediatric; SOLO LIBERTY CHRONOS Trials; IGA 0-1 Response 36-38%; EASI-75 Composite 51%; Injection Site Reaction; Conjunctivitis 10-20% Dupilumab; Ocular Lubrication Tacrolimus Drops; Tralokinumab Adbry Anti-IL-13 300mg Q2W Load Then Q2W Q4W FDA 2021; ECZTRA1 ECZTRA2; Lebrikizumab Ebglyss IL-13 ADH-502; Q2W Then Q4W EU FDA 2023; Nemolizumab IL-31 Anti-Pruritus Emerging; JAK Inhibitors Oral Moderate-Severe: Abrocitinib Cibinqo JAK1 100-200mg QD FDA 2022; Upadacitinib Rinvoq JAK1 15-30mg QD FDA 2022; Both Faster Onset vs Dupilumab; SE Zoster Thrombocytopenia Lipids VTE CV Boxed Warning; Baricitinib JAK1/2 4mg QD EU Approved; Traditional: Cyclosporine 3-5mg/kg/day Short-Term 3-6 Months BP Renal; Phototherapy NB-UVB 3x Weekly; MTX Azathioprine Second-Line | `select` |  |  |  |
| Atopic Dermatitis: Severity Assessment, Barrier Repair, Biologics, and JAK Inhibitor Therapy | AD Treatment: Emollients, Topical Steroids, Dupilumab, Tralokinumab, and JAK Inhibitors | `ad_notes_detail` | Atopic Dermatitis Management Plan and Notes: IGA and EASI Score, BSA Affected, Pruritus NRS, DLQI, Trigger Identified Dust Mite Pet Food, S Aureus Infection Superimposed, Eczema Herpeticum History, Emollient Used Daily, TCS Potency Plan, TCI Tacrolimus Pimecrolimus Use, Crisaborole Plan, Dupilumab Tralokinumab Choice, Conjunctivitis Management, JAK Inhibitor Consideration Abrocitinib Upadacitinib, Cyclosporine Short-Course, Coordination Notes | `textarea` |  |  |  |
| Atopic Dermatitis: Severity Assessment, Barrier Repair, Biologics, and JAK Inhibitor Therapy | Atopic Dermatitis Management Notes | `ad_mgmt_notes` | Atopic Dermatitis Management Notes and Dermatology Eczema Specialist/Allergy-Immunology Patch Testing Food Allergy IgE/Ophthalmology Dupilumab Conjunctivitis Keratoconus/Pediatrics Young Child Eczema Management/Pharmacy Dupilumab REMS JAK Inhibitor Monitoring/Infectious Disease Eczema Herpeticum Recurrence Prevention/Nutrition Food Allergy Young Children/Psychology Sleep Anxiety/Nursing Patient Education Skincare Routine/Coordination Notes | `textarea` |  |  |  |

### Atopic Dermatitis — `dermatology_atopic_dermatitis_depth_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Atopic Dermatitis — Pathogenesis, Biologics, and JAK Inhibitors | AD Pathogenesis and Topical Therapy | `ad_f1` | AD Pathogenesis: FLG Filaggrin Mutation Impaired Skin Barrier, Th2/Th22 Skewing IL-4/IL-13/IL-31 Pruritogenic, Staph Aureus 90% Lesional, EASI/IGA Scoring, Atopic March AD to Rhinitis to Asthma, and Stepwise Care (FLG loss-of-function 30% European AD; transepidermal water loss; Th2: IL-4/IL-13/IL-31 pruritus; Th22 epidermal hyperplasia; Th17 more in Asian AD; IgE elevated; ATOPIC MARCH; SCORING: EASI; IGA 0-4; NRS pruritus; COMORBIDITIES: depression 50% severe AD; sleep disturbance; food allergy; STAPH AUREUS: 90% lesional; IL-13 drives colonization; superantigen; STEP 1: emollients ceramide QD-BID; soak-and-seal; STEP 2: TCS low potency face/folds; mid body; 2-4 weeks; TACHYPHYLAXIS; TCI tacrolimus 0.03% age 2-15 or 0.1% adults face/folds BLACK BOX malignancy; CRISABOROLE 2% PDE4 mild-moderate; RUXOLITINIB CREAM 1.5% JAK1/2 FDA age 12+ max 8 weeks 20% BSA) | `text` |  |  |  |
| Atopic Dermatitis — Pathogenesis, Biologics, and JAK Inhibitors | AD Pathogenesis and Topical Therapy | `ad_f2` | AD Dupilumab and IL-13 Biologics: Dupilumab Anti-IL4Ra FDA 6 Months SOLO 38% IGA 0-1 vs. 10% Placebo 300mg Q2W Conjunctivitis 10-30%; Tralokinumab Anti-IL13 ECZTRA 300mg Q2W then Q4W; Lebrikizumab ADvocate 500mg Loading then Q4W Maintenance (DUPILUMAB: anti-IL4Ralpha dual block IL-4+IL-13; FDA >=6 months; also asthma CRS-NP EoE; 300 mg Q2W 600 mg loading; SOLO 1/2: IGA 0-1 38% vs. 10%; EASI-75 52% vs. 15%; CONJUNCTIVITIS 10-30% treat topical cyclosporine; no increased infection risk; TRALOKINUMAB (Adbry): selective anti-IL13; 600 mg loading then 300 mg Q2W; Q4W if controlled 16 weeks; ECZTRA trials; less conjunctivitis vs. dupilumab; LEBRIKIZUMAB (Ebglyss): anti-IL13; ADvocate; 500 mg loading x2 weeks then 250 mg Q2W; Q4W maintenance after 16 weeks; NEMOLIZUMAB anti-IL31Ra: pruritus targeted; FDA 2024) | `text` |  |  |  |
| Atopic Dermatitis — Pathogenesis, Biologics, and JAK Inhibitors | AD Oral JAK Inhibitors and Second-Line | `ad_f3` | AD JAK1 Inhibitors Oral: Upadacitinib 15-30 mg QD FDA 12+ Years Measure Up IGA 50-62% vs. 7%; Abrocitinib 100-200 mg QD JADE IGA 43% 200 mg; Both Require Black Box Warning Serious Infections Malignancy MACE Thrombosis; Screen TB HBV; Prefer Dupilumab for Children | `select` |  |  |  |
| Atopic Dermatitis — Pathogenesis, Biologics, and JAK Inhibitors | AD Oral JAK Inhibitors and Second-Line | `ad_f4` | AD Topical Ruxolitinib and Emerging Therapies: Opzelura 1.5% Cream JAK1/2 FDA Age 12+ Mild-Moderate 8 Weeks Max 20% BSA (TRuE-AD IGA 0-1 38% vs. 25%); Tapinarof AhR Agonist Vtama 1% FDA Age 2+; Roflumilast 0.15% Zoryve Cream PDE4; and Tralokinumab Pediatric Age 6+ | `select` |  |  |  |

### Atopic Dermatitis (Adult) — `atopic_dermatitis_adult_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Atopic Dermatitis (Adult) Management Visit | Patient & Disease Severity | `patientId` | Patient | `typeahead` | Y |  |  |
| Atopic Dermatitis (Adult) Management Visit | Patient & Disease Severity | `visitDate` | Visit Date | `date` | Y |  |  |
| Atopic Dermatitis (Adult) Management Visit | Patient & Disease Severity | `provider` | Dermatologist / Allergist | `typeahead` | Y |  |  |
| Atopic Dermatitis (Adult) Management Visit | Patient & Disease Severity | `easi` | EASI Score (Eczema Area and Severity Index) | `number` | Y |  |  |
| Atopic Dermatitis (Adult) Management Visit | Patient & Disease Severity | `scorad` | SCORAD (optional) | `text` |  |  |  |
| Atopic Dermatitis (Adult) Management Visit | Patient & Disease Severity | `itch` | Itch NRS (Numeric Rating Scale, 0-10) | `number` | Y |  |  |
| Atopic Dermatitis (Adult) Management Visit | Patient & Disease Severity | `sleepLoss` | Sleep Loss NRS (nights disturbed per week) | `number` |  |  |  |
| Atopic Dermatitis (Adult) Management Visit | Examination & Triggers | `skinExam` | Skin Examination | `textarea` | Y |  |  |
| Atopic Dermatitis (Adult) Management Visit | Examination & Triggers | `allergyWorkup` | Allergy & Trigger Assessment | `textarea` | Y |  |  |
| Atopic Dermatitis (Adult) Management Visit | Treatment Plan | `plan` | Assessment & Treatment Plan | `textarea` | Y |  |  |

### Autoimmune Bullous Diseases — `dermatology_bullous_diseases_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pemphigus Vulgaris, Bullous Pemphigoid — DIF, Treatment, Biologics | Pemphigus vs. Bullous Pemphigoid | `pv` | Pemphigus Vulgaris — Pathophysiology, DIF, and Clinical (PEMPHIGUS VULGARIS (PV): AUTOIMMUNE BLISTERING DISORDER; INTRAEPIDERMAL BLISTER (suprabasal); AUTOANTIBODIES: ANTI-DSG3 (desmoglein 3); mucosal dominant; ANTI-DSG1 + DSG3: mucocutaneous; ANTI-DSG1 alone: foliaceus; PATHOPHYSIOLOGY: IgG anti-desmoglein disrupts desmosomal cell adhesion → acantholysis → suprabasal split; CLINICAL: FLACCID FRAGILE BLISTERS: easily rupture; raw erosions; ORAL MUCOSA (often first): painful erosions; dysphagia; NIKOLSKY SIGN POSITIVE: lateral pressure on normal skin → shearing of epidermis; POSITIVE in PV; also positive in TEN/SJS; ASBOE-HANSEN SIGN (BULLA SPREAD SIGN): pressure on bulla → lateral extension; DIAGNOSIS: SKIN BIOPSY FOR H&E: suprabasal intraepidermal blister + acantholysis; DIRECT IMMUNOFLUORESCENCE (DIF): IgG + C3 in INTERCELLULAR SPACE (chicken-wire/fishnet pattern) within epidermis; PATHOGNOMONIC for pemphigus; INDIRECT IMMUNOFLUORESCENCE (IIF): monkey esophagus substrate; anti-desmoglein detected; ELISA: anti-DSG1 + anti-DSG3 levels; CORRELATE WITH DISEASE ACTIVITY; MONITORING: anti-DSG ELISA correlates with activity; DSG3 for mucosal; DSG1 for cutaneous; PEMPHIGUS FOLIACEUS: only anti-DSG1; superficial blisters; no mucosa (DSG1 not expressed in mucosa); PARANEOPLASTIC PEMPHIGUS: antibodies to multiple epithelial proteins; associated with hematologic malignancies | `text` |  |  |  |
| Pemphigus Vulgaris, Bullous Pemphigoid — DIF, Treatment, Biologics | Pemphigus vs. Bullous Pemphigoid | `bp` | Bullous Pemphigoid — DIF Pattern and Treatment | `select` |  |  |  |
| Pemphigus Vulgaris, Bullous Pemphigoid — DIF, Treatment, Biologics | Pemphigus Treatment — Rituximab and Steroid-Sparing | `pv_rtx` | Rituximab as First-Line for Pemphigus and Monitoring (PEMPHIGUS TREATMENT — RITUXIMAB: RITUXIMAB (Rituxan, MabThera): anti-CD20; depletes B cells; reduces anti-DSG antibodies; RITUX 3 TRIAL: RTX + short course steroids vs. steroids alone: RTX SUPERIOR: 90% vs. 28% complete remission at 24 months; FDA 2018 for moderate-severe pemphigus vulgaris; DOSE (FDA-approved for PV): 1000 mg IV day 1 + day 15 (2-dose cycle); MAINTENANCE: 500 mg at 12 months + 18 months (+ additional if anti-DSG rising); PREDNISONE (short course): 0.5-1 mg/kg/day starting with RTX; taper over 3-6 months; CORTICOSTEROIDS ALONE (historical): 60-80 mg/day; MORBIDITY: infections; DM; osteoporosis; MONITORING POST-RTX: ANTI-DSG ELISA: trend; rising = relapse; CD19 B-cell count (recovery precedes relapse); serum immunoglobulins (hypogammaglobulinemia risk); RETREATMENT: anti-DSG rising OR clinical relapse; STEROID-SPARING ADJUVANTS (if RTX unavailable or incomplete response): AZATHIOPRINE: TPMT testing; MYCOPHENOLATE MOFETIL: 2-3 g/day; preferred; DAPSONE: IgA pemphigus; cicatricial mucous membrane pemphigoid; IFITUMUMAB (ianalumab, anti-BAFF): phase 3 trials; EFGARTIGIMOD (neonatal Fc receptor blocker; reduces IgG half-life): emerging; WOUND CARE: topical antiseptics; non-adherent dressings; ORAL CARE: topical steroids; HCQ gel; lidocaine rinses; PREVENTION INFECTION: PCP prophylaxis with high-dose steroids | `text` |  |  |  |
| Pemphigus Vulgaris, Bullous Pemphigoid — DIF, Treatment, Biologics | Pemphigus Treatment — Rituximab and Steroid-Sparing | `other_bullous` | Linear IgA, MMP, EBA, and Rare Bullous Diseases | `select` |  |  |  |

### CTCL: Mycosis Fungoides — `dermatology_ctcl_mycosis_fungoides_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| MF/SS CTCL — Staging, Diagnosis, Skin-Directed, Systemic, and AlloSCT | Mycosis Fungoides Diagnosis and ISCL/EORTC Staging | `mf_overview` | MF Clinical Stages Patch, Plaque, Tumor, Erythroderma, Skin Biopsy Epidermotropism, and Sezary Syndrome Blood Criteria (MYCOSIS FUNGOIDES (MF) AND CUTANEOUS T-CELL LYMPHOMA (CTCL): EPIDEMIOLOGY: 50% of all primary cutaneous lymphomas; 0.5-1 per 100,000 US; male:female 2:1; median age 55-60; Black>White incidence; CLINICAL STAGES: PATCH (STAGE IA/IB): thin erythematous scaly patches; sun-protected areas (bathing suit distribution); may mimic psoriasis/eczema; years to decades before diagnosis; PLAQUE (STAGE IIA): raised infiltrated plaques; more well-defined; TUMOR (STAGE IIB): nodules/tumors >=1 cm; may ulcerate; LYMPH NODE involvement; ERYTHRODERMA (STAGE III): >80% BSA involvement; confluent erythema; edema; scaling; ISCL/EORTC TNMB STAGING 2007: T (SKIN): T1 <10% BSA; T2 >=10% BSA; T3 TUMOR; T4 ERYTHRODERMA; N (NODE): N0 no involvement; N1/N2 Dermatopathic; N3 effaced; M (VISCERA): M0/M1; B (BLOOD): B0 <5% Sezary cells; B1 >5% (low burden); B2 >=1000/microL Sezary cells or CD4:CD8>=10 (HIGH BURDEN); STAGE GROUPING: IA: T1N0M0B0-1; IB: T2N0M0B0-1; IIA: T1-2 N1-2; IIB: T3 any N; IIIA: T4 N0-2 B0; IIIB: T4 N0-2 B1; IVA1: any T any N B2; IVA2: any T N3; IVB: M1; SEZARY SYNDROME: TRIAD: ERYTHRODERMA + LYMPHADENOPATHY + SEZARY CELLS in blood (>=1000/microL absolute or CD4:CD8>=10 or CD4+CD7- or CD4+CD26- >=30%); PROGNOSIS: STAGE IA median survival near normal; IIB 5 year OS 40-65%; IVA1-2 median OS 3-5 years; HISTOPATHOLOGY: EPIDERMOTROPISM: Pautrier microabscesses (diagnostic); atypical lymphocytes in epidermis; LYMPHOCYTE LINEUP at dermo-epidermal junction; IMMUNOHISTOCHEMISTRY: CD3+; CD4+; CD8- (helper T-cell phenotype); CD7- and CD26- frequent LOSS (aberrant phenotype); T-CELL RECEPTOR GENE REARRANGEMENT: clonality; PCR in skin and blood; NGS increasingly used; MOLECULAR: dominant clones matched between skin and blood in SS | `text` |  |  |  |
| MF/SS CTCL — Staging, Diagnosis, Skin-Directed, Systemic, and AlloSCT | Mycosis Fungoides Diagnosis and ISCL/EORTC Staging | `mf_workup` | MF Workup Protocol: Skin Biopsy, Flow Cytometry, PET/CT Advanced Stage, and Bone Marrow Biopsy Indications | `select` |  |  |  |
| MF/SS CTCL — Staging, Diagnosis, Skin-Directed, Systemic, and AlloSCT | CTCL Skin-Directed and Systemic Therapy | `skin_directed_therapy` | Skin-Directed Therapies: Topical Steroids, Nitrogen Mustard (Mechlorethamine Gel Valchlor), NBUVB Phototherapy, PUVA, and TSEBT (SKIN-DIRECTED THERAPIES FOR CTCL: STAGE IA-IIA (EARLY STAGE): TOPICAL CORTICOSTEROIDS: HIGH POTENCY (Class I/II); first-line for limited patch/plaque; response 60-90%; maintenance; TOPICAL MECHLORETHAMINE (NITROGEN MUSTARD): VALCHLOR (topical gel 0.016%): FDA 2013; once daily application; avoids systemic exposure; RESPONSE RATE 60% (IB: 47%); SKIN IRRITATION; contact sensitization; TOPICAL CARMUSTINE (BCNU): alternative; less available; TOPICAL BEXAROTENE (TARGRETIN GEL 1%): FDA; retinoid; TOPICAL IMIQUIMOD: immune modulator; small studies; TOPICAL RESIQUIMOD: TLR7/8 agonist; early stage; NARROWBAND UVB (NBUVB) PHOTOTHERAPY: 3x/week; PATCHES AND THIN PLAQUES; excellent tolerability; LIMITATION: does not penetrate thick plaques; MINIMAL TUMOR/FOLLICULOTROPIC benefit; PSORALEN + UVA (PUVA): more penetrating; THICK PLAQUES; response 80-90%; 3x/week; EXTRACORPOREAL PHOTOPHERESIS (ECP): ERYTHRODERMA + BLOOD INVOLVEMENT; SS standard of care; lymphocytes exposed to UVA + 8-MOP; immunomodulatory; usually combined with other therapies; TOTAL SKIN ELECTRON BEAM THERAPY (TSEBT): stage IB-IIB; TUMOR STAGE; folliculotropic MF; 12-36 Gy to ENTIRE SKIN SURFACE; LOW DOSE TSEBT (12 Gy): reduced side effects; RESPONSE RATE 80-90%; TEMPORARY HAIR LOSS; nail loss; RADIATION: localized; palliative for individual tumors; excellent local control; STAGE IIB (TUMOR STAGE): SKIN-DIRECTED LESS EFFECTIVE; consider systemic OR combination; MULTIAGENT CHEMOTHERAPY generally NOT first-line (short response duration; no OS benefit) | `text` |  |  |  |
| MF/SS CTCL — Staging, Diagnosis, Skin-Directed, Systemic, and AlloSCT | CTCL Skin-Directed and Systemic Therapy | `systemic_therapy` | Systemic Therapies: Mogamulizumab MAVORIC Trial, Brentuximab Vedotin ALCANZA Trial, Romidepsin, Vorinostat, and Allogeneic SCT Advanced CTCL | `select` |  |  |  |

### Hidradenitis Suppurativa — `dermatology_hidradenitis_suppurativa_cf`

Screen: 1 page(s) · 2 section(s) · 3 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hidradenitis Suppurativa: Staging, Comorbidities, Medical Management, and Surgical Intervention | HS Diagnosis, Hurley Staging, and Comorbidity Assessment | `hs_class` | HS Diagnosis: Clinical Recurrent Painful Inflamed Nodules Abscesses Sinus Tracts Scarring; Locations: Axillae Inguinal Anogenital Inframammary Perineal; Hurley Stage I: Abscess No Sinus Tract No Scarring; Hurley II: Recurrent Abscesses Sinus Tracts Scars Widely Separated; Hurley III: Multiple Interconnected Sinus Tracts Abscesses Throughout Area; IHS4 International HS Severity Score; DLQI Dermatology Life Quality Index; Prevalence 1% Female 3:1 Male; Onset Puberty Early Adulthood; Follicular Occlusion; Comorbidities: Metabolic Syndrome Obesity DM Dyslipidemia; IBD Crohn; Acne; SAPHO; Pyoderma Gangrenosum; Major Depressive Disorder Anxiety; Pain Chronic Opioid Risk; Smoking Cessation Weight Loss | `select` |  |  |  |
| Hidradenitis Suppurativa: Staging, Comorbidities, Medical Management, and Surgical Intervention | HS Diagnosis, Hurley Staging, and Comorbidity Assessment | `hs_treatment` | HS Treatment: Weight Loss Smoking Cessation Lifestyle Modification; Topical Clindamycin 1% BID Hurley I; Antiseptic Zinc Pyrithione Benzoyl Peroxide Wash; Systemic Antibiotics: Doxycycline 100mg BID x12W; Clindamycin 300mg BID+Rifampin 300mg BID x10-12W Most Effective Combination; Resorcinol 15% Peeling; Intralesional Triamcinolone 10-40mg/mL Acute Flare; Biologics: Adalimumab Humira 160mg W0 80mg W2 40mg QW PIONEER I FDA 2015 PIONEER II 58.9% HiSCR50; Bimekizumab 320mg Q4W BE HEARD I II NEJM 2023 48% HiSCR50+; Secukinumab 300mg QW then Q4W SUNSHINE SUNRISE 2023; Hormonal Women: Spironolactone 100-200mg; OCP Combined Low-Androgen; Surgical: Incision Drainage Temporary No Curative; Deroofing; Wide Excision Hurley III; Laser CO2; Nd:YAG Hair Removal; Pain: Lidocaine Block -- HS MANAGEMENT: GENERAL MEASURES [ALL PATIENTS]: WEIGHT LOSS [GREATEST MODIFIABLE RISK FACTOR; 10% BODY WEIGHT REDUCTION IMPROVES HS; BARIATRIC SURGERY CASE SERIES; GLP-1 RA SEMAGLUTIDE EMERGING]; SMOKING CESSATION [IMPROVES DISEASE ACTIVITY; VARENICLINE BUPROPION NRT]; MECHANICAL AVOIDANCE [TIGHT CLOTHING; CHAFING; ANTIPERSPIRANT DEODORANT]; ANTIBACTERIAL WASH [CHLORHEXIDINE 4% BENZOYL PEROXIDE WASH; ZINC PYRITHIONE; DAILY]; PAIN MANAGEMENT [CHRONIC PAIN COMMON; NSAIDs; ACETAMINOPHEN; GABAPENTIN; AVOID LONG-TERM OPIOIDS]; TOPICAL THERAPY [HURLEY I; MILD DISEASE]: TOPICAL CLINDAMYCIN 1% SOLUTION BID [MODEST BENEFIT; NOT LONG-TERM RESISTANCE]; RESORCINOL 15% KERATOLYTIC [APPLIED ACTIVE LESIONS; PEELING AGENT; EUROPE MOST DATA]; TOPICAL DAPSONE [OFF-LABEL]; SYSTEMIC ANTIBIOTICS: DOXYCYCLINE [100-200 mg BID; 12 WEEKS; ANTI-INFLAMMATORY NOT JUST ANTIMICROBIAL; MODERATE EFFICACY; TOLERABILITY GOOD]; CLINDAMYCIN 300 mg BID + RIFAMPIN 300 mg BID [MOST EFFECTIVE COMBINATION; 10-12 WEEKS; 80% RESPONSE; RESISTANCE DEVELOPS]; TETRACYCLINE 500 mg BID [ALTERNATIVE]; ADJUNCTIVE ZINC GLUCONATE [90 mg/DAY; MODEST BENEFIT]; INTRALESIONAL CORTICOSTEROIDS [TRIAMCINOLONE 5-10 mg/mL; ACUTE FLARES; SINGLE INJECTION INTO NODULE; RAPID DEFLATION; NOT LONG-TERM]; BIOLOGICS [HURLEY II-III; INADEQUATE ANTIBIOTIC RESPONSE]: ADALIMUMAB [HUMIRA; ANTI-TNF-ALPHA; PIONEER I+II [RANDOMIZED PLACEBO-CONTROLLED; PIONEER II 58.9% HiSCR50 vs 27.6%; FDA 2015 FIRST APPROVED HS BIOLOGIC]; 160 mg W0 + 80 mg W2 + 40 mg QW MAINTENANCE; SCREEN TB+HEPB; CONTRAINDICATED ACTIVE INFECTION]; BIMEKIZUMAB [BIMZELX; DUAL IL-17A+IL-17F INHIBITOR; BE HEARD I NEJM 2023: 48% HiSCR75; BE HEARD II: 52% HiSCR75; FDA 2024; 320 mg SQ Q4W THEN Q4W MAINTENANCE; SUPERIOR ADALIMUMAB NUMERICALLY; CANDIDA RISK]; SECUKINUMAB [COSENTYX; IL-17A INHIBITOR; 300 mg QW x5 THEN Q4W; SUNSHINE SUNRISE TRIALS 2023: BOTH ARMS SUPERIOR PLACEBO; EUROPEAN APPROVAL; FDA SUBMITTED]; HORMONAL [WOMEN WITH PREMENSTRUAL FLARES+ANDROGEN EXCESS]: SPIRONOLACTONE [100-200 mg QD; ANTI-ANDROGEN; OFF-LABEL; MODERATE EVIDENCE; POTASSIUM MONITORING]; COMBINED OCP [LOW-ANDROGEN PROGESTIN; NORGESTIMATE+EE; MODERATE EVIDENCE]; CYPROTERONE ACETATE+EE [EUROPE; STRONGEST ANTI-ANDROGEN]; SURGICAL [ADJUNCT TO BIOLOGICS; HURLEY II LOCALIZED; HURLEY III]: DEROOFING [UNROOFING SINUS TRACTS; SURGICAL PROBE+INCISE; LOWER RECURRENCE THAN I+D; LOCAL ANESTHESIA]; WIDE LOCAL EXCISION [HURLEY III; REMOVE ENTIRE AFFECTED AREA; HIGH RECURRENCE WITHOUT BIOLOGIC]; LASER [CO2 LASER ABLATION; ND:YAG HAIR REMOVAL REDUCES FLARES; COMPLEMENTARY NOT CURATIVE]; INCISION+DRAINAGE [ACUTE RELIEF ONLY; HIGH RECURRENCE; NOT CURATIVE] | `text` |  |  |  |
| Hidradenitis Suppurativa: Staging, Comorbidities, Medical Management, and Surgical Intervention | Hidradenitis Suppurativa Management Notes | `hs_mgmt_notes` | Hidradenitis Suppurativa Management Notes and Dermatology/Surgery Dermatologic Surgery/GI IBD Crohn/Endocrinology Metabolic/Psychiatry Pain/Pharmacy Biologic/Nursing Wound Care/Dietitian Weight Loss/Social Work QOL Coordination | `textarea` |  |  |  |

### Hidradenitis Suppurativa — `hidradenitis_suppurativa_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Hidradenitis Suppurativa Management Visit | Patient & Severity | `patientId` | Patient | `typeahead` | Y |  |  |
| Hidradenitis Suppurativa Management Visit | Patient & Severity | `visitDate` | Visit Date | `date` | Y |  |  |
| Hidradenitis Suppurativa Management Visit | Patient & Severity | `provider` | Dermatologist | `typeahead` | Y |  |  |
| Hidradenitis Suppurativa Management Visit | Patient & Severity | `hurleyStage` | Hurley Staging | `select` | Y |  |  |
| Hidradenitis Suppurativa Management Visit | Patient & Severity | `ihs4Score` | IHS4 Score (International HS Severity Score) | `number` |  |  |  |
| Hidradenitis Suppurativa Management Visit | Patient & Severity | `affectedAreas` | Affected Anatomic Areas | `text` |  |  |  |
| Hidradenitis Suppurativa Management Visit | Skin Examination | `skinExam` | Lesion Inventory | `textarea` | Y |  |  |
| Hidradenitis Suppurativa Management Visit | Treatment Plan | `treatment` | Medical Treatment Plan | `textarea` | Y |  |  |
| Hidradenitis Suppurativa Management Visit | Treatment Plan | `lifestyle` | Lifestyle & Surgical Planning | `textarea` | Y |  |  |

### Inpatient Derm Consult — `dermatology_inpatient_consult_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Inpatient Dermatology Consult — Serious Skin Disorders | Dermatologic Presentation | `diagnosis` | Suspected Diagnosis | `select` |  |  |  |
| Inpatient Dermatology Consult — Serious Skin Disorders | Dermatologic Presentation | `body_surface_area` | BSA Involved (Rule of Nines; TBSA involved; TEN if >30%; SJS if <10%; overlap SJS-TEN 10-30%) | `number` |  |  |  |
| Inpatient Dermatology Consult — Serious Skin Disorders | Wound Care and Management | `wound_approach` | Wound Care Approach (non-adherent dressings; Mepitel or Biobrane; avoid tape adhesive; temperature regulation; nutrition support; ophthalmology consult for corneal/conjunctival involvement; oral hygiene) | `text` |  |  |  |
| Inpatient Dermatology Consult — Serious Skin Disorders | Wound Care and Management | `skin_biopsy` | Skin Biopsy Details (site selected — edge of blister with perilesional uninvolved skin; fresh tissue for direct immunofluorescence; H&E for histopathology; immunofluorescence pattern guides treatment selection) | `text` |  |  |  |

### Melanoma — `dermatology_melanoma_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Melanoma — Diagnosis, Staging, Surgical, and Systemic Therapy | Melanoma Risk Factors, Diagnosis, and Histologic Features | `mel_f1` | Melanoma Evaluation: EPIDEMIOLOGY (100000 NEW CASES US ANNUALLY; MOST LETHAL SKIN CANCER; INCIDENCE RISING; RISK FACTORS (UV RADIATION: BOTH UVA UVB; TANNING BEDS INCREASE RISK 75 pct; INTERMITTENT INTENSE BURNS MORE RISKY THAN CHRONIC; FAIR SKIN RED HAIR BLUE EYES; MULTIPLE ATYPICAL DYSPLASTIC NEVI; PERSONAL FAMILY HISTORY MELANOMA; XERODERMA PIGMENTOSUM CDKN2A MUTATION; IMMUNOSUPPRESSION; SUBTYPES (SUPERFICIAL SPREADING MOST COMMON 70 pct: RADIAL GROWTH PHASE; NODULAR MELANOMA 15-20 pct: VERTICAL GROWTH INVASIVE; LENTIGO MALIGNA MELANOMA: CHRONIC SUN-DAMAGED SKIN ELDERLY FACE; ACRAL LENTIGINOUS: PALMS SOLES NAILBEDS; MORE COMMON BLACK HISPANIC ASIAN; DESMOPLASTIC: PERINEURAL INVASION HIGH LOCAL RECURRENCE; DIAGNOSIS ABCDE CRITERIA (ASYMMETRY; BORDER IRREGULAR; COLOR VARIATION; DIAMETER OVER 6 mm; EVOLVING CHANGE; EFG ELEVATED FIRM GROWING FOR NODULAR; DERMOSCOPY (IMPROVES DIAGNOSTIC ACCURACY; ATYPICAL PIGMENT NETWORK; REGRESSION; BLUE-WHITE VEIL; IRREGULAR STREAKS DOTS GLOBULES; DIGITAL DERMOSCOPY MONITORING; BIOPSY (NARROW MARGIN EXCISIONAL PREFERRED FOR DIAGNOSIS; PUNCH BIOPSY LARGE LESIONS; NEVER SHAVE BIOPSY MELANOMA SUSPECT; INCISIONAL LARGE FACIAL LENTIGO MALIGNA; BRESLOW DEPTH: MOST IMPORTANT PROGNOSTIC FACTOR mm; CLARK LEVEL I-V DERMIS INVASION; MITOTIC RATE; ULCERATION; MICROSATELLITES; LYMPHOVASCULAR INVASION) | `text` |  |  |  |
| Melanoma — Diagnosis, Staging, Surgical, and Systemic Therapy | Melanoma Risk Factors, Diagnosis, and Histologic Features | `mel_f2` | Staging Sentinel Node and Systemic Treatment | `select` |  |  |  |

### Melanoma — `dermatology_melanoma_management_cf`

Screen: 1 page(s) · 2 section(s) · 8 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Melanoma: Staging, Surgery, and Systemic Therapy | Tumor Characteristics and Staging | `mel_breslow` | Breslow Depth (mm) — most important histopathologic prognostic factor; below 0.8 mm = T1a; 0.8-1.0 mm = T1b if ulcerated or mitosis above 1/mm2; 1.01-2.0 mm = T2; 2.01-4.0 mm = T3; above 4.0 mm = T4; deep = more lymph node metastasis risk; determines wide local excision margins | `text` |  |  |  |
| Melanoma: Staging, Surgery, and Systemic Therapy | Tumor Characteristics and Staging | `mel_tnm_stage` | AJCC 8th Edition Stage | `select` |  |  |  |
| Melanoma: Staging, Surgery, and Systemic Therapy | Tumor Characteristics and Staging | `mel_braf_status` | BRAF Mutation Status | `select` |  |  |  |
| Melanoma: Staging, Surgery, and Systemic Therapy | Tumor Characteristics and Staging | `mel_slnb` | Sentinel Lymph Node Biopsy (SLNB) Status | `select` |  |  |  |
| Melanoma: Staging, Surgery, and Systemic Therapy | Systemic Therapy and Surveillance | `mel_systemic_therapy` | Current Systemic Therapy | `select` |  |  |  |
| Melanoma: Staging, Surgery, and Systemic Therapy | Systemic Therapy and Surveillance | `mel_surveillance_schedule` | Post-Treatment Surveillance Schedule | `select` |  |  |  |
| Melanoma: Staging, Surgery, and Systemic Therapy | Systemic Therapy and Surveillance | `mel_sun_protection` | Sun Protection and Lifestyle | `select` |  |  |  |
| Melanoma: Staging, Surgery, and Systemic Therapy | Systemic Therapy and Surveillance | `mel_notes` | Melanoma Management Notes and Dermatology/Oncology/Surgery Coordination | `textarea` |  |  |  |

### Melanoma — `melanoma_cf`

Screen: 1 page(s) · 2 section(s) · 9 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Melanoma Surveillance and Management | Pathologic Staging | `ajcc_stage` | AJCC 8th Edition Stage | `select` |  |  |  |
| Melanoma Surveillance and Management | Pathologic Staging | `breslow_thickness_mm` | Breslow Thickness (mm) | `number` |  |  |  |
| Melanoma Surveillance and Management | Pathologic Staging | `ulceration` | Ulceration present | `checkbox` |  |  |  |
| Melanoma Surveillance and Management | Pathologic Staging | `mitotic_rate` | Mitotic Rate (per mm²) | `number` |  |  |  |
| Melanoma Surveillance and Management | Pathologic Staging | `slnb_status` | Sentinel Lymph Node Biopsy Result | `select` |  |  |  |
| Melanoma Surveillance and Management | Pathologic Staging | `braf_status` | BRAF Mutation Status | `select` |  |  |  |
| Melanoma Surveillance and Management | Current Treatment | `treatment` | Treatment / Surveillance Status | `select` |  |  |  |
| Melanoma Surveillance and Management | Current Treatment | `surveillance_interval` | Surveillance Visit Interval | `select` |  |  |  |
| Melanoma Surveillance and Management | Current Treatment | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Melanoma Staging and Treatment — `dermatology_melanoma_staging_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Melanoma — ABCDE, Staging, Sentinel Node, and Systemic Therapy | Melanoma Diagnosis and Staging | `abcde` | ABCDE Criteria and Dermoscopy (A = Asymmetry (one half not matching other); B = Border irregularity; C = Color variation (multiple colors: brown, black, red, white, blue); D = Diameter >6 mm (though earlier detection may be smaller); E = Evolution (any change in size, shape, color, new symptoms: bleeding, itching); Ugly Duckling sign: lesion that looks different from others; dermoscopy (dermatoscopy): atypical pigment network, regression structures, blue-white veil, irregular vessels; reflectance confocal microscopy (RCM): non-invasive real-time histology; total body photography + serial dermoscopy for high-risk patients) | `text` |  |  |  |
| Melanoma — ABCDE, Staging, Sentinel Node, and Systemic Therapy | Melanoma Diagnosis and Staging | `ajcc_staging` | AJCC 8th Edition Melanoma Staging | `select` |  |  |  |
| Melanoma — ABCDE, Staging, Sentinel Node, and Systemic Therapy | Systemic Therapy and BRAF Testing | `braf_testing` | BRAF Mutation Testing and Targeted Therapy (BRAF V600E mutation: 50% of melanomas; V600K: 10%; V600R/D: rare; BRAF testing: next-generation sequencing (NGS) or allele-specific PCR; test ALL patients with Stage IIIC/D or Stage IV before treatment; dabrafenib (BRAF inhibitor) + trametinib (MEK inhibitor): COMBI-D/COMBI-V: PFS 11.4 months; 3-year OS 44%; encorafenib + binimetinib (COLUMBUS): PFS 14.9 months; vemurafenib + cobimetinib (coBRIM): alternative; response rates 70% for BRAF V600; median duration 11-14 months (resistance); resistance mechanisms: MAPK reactivation, NRAS mutation, MEK1/2 mutations; rechallenge after immunotherapy gap) | `text` |  |  |  |
| Melanoma — ABCDE, Staging, Sentinel Node, and Systemic Therapy | Systemic Therapy and BRAF Testing | `immunotherapy` | Checkpoint Immunotherapy for Melanoma | `select` |  |  |  |

### Melanoma Surveillance — `dermatology_melanoma_surveillance_cf`

Screen: 1 page(s) · 3 section(s) · 19 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Melanoma Surveillance and Survivorship | Melanoma Diagnosis and Pathology | `mel_visit_type` | Visit Type | `select` |  |  |  |
| Melanoma Surveillance and Survivorship | Melanoma Diagnosis and Pathology | `mel_stage` | AJCC 8th Edition Stage at Diagnosis | `select` |  |  |  |
| Melanoma Surveillance and Survivorship | Melanoma Diagnosis and Pathology | `mel_breslow` | Breslow Thickness (mm) — primary prognostic factor | `text` |  |  |  |
| Melanoma Surveillance and Survivorship | Melanoma Diagnosis and Pathology | `mel_ulceration` | Ulceration | `select` |  |  |  |
| Melanoma Surveillance and Survivorship | Melanoma Diagnosis and Pathology | `mel_mitotic_rate` | Mitotic Rate (mitoses/mm2) — above 1 associated with worse prognosis | `text` |  |  |  |
| Melanoma Surveillance and Survivorship | Melanoma Diagnosis and Pathology | `mel_braf_status` | BRAF Mutation Status | `select` |  |  |  |
| Melanoma Surveillance and Survivorship | Melanoma Diagnosis and Pathology | `mel_slnb` | Sentinel Lymph Node Biopsy (SLNB) | `select` |  |  |  |
| Melanoma Surveillance and Survivorship | Surveillance Skin and Lymph Node Examination | `mel_full_skin_exam` | Full Body Skin Examination (FBSE) | `select` |  |  |  |
| Melanoma Surveillance and Survivorship | Surveillance Skin and Lymph Node Examination | `mel_dermoscopy` | Dermoscopy Assessment | `select` |  |  |  |
| Melanoma Surveillance and Survivorship | Surveillance Skin and Lymph Node Examination | `mel_scar_exam` | Primary Excision Scar Examination | `select` |  |  |  |
| Melanoma Surveillance and Survivorship | Surveillance Skin and Lymph Node Examination | `mel_lymph_node_exam` | Regional Lymph Node Palpation | `select` |  |  |  |
| Melanoma Surveillance and Survivorship | Surveillance Skin and Lymph Node Examination | `mel_imaging` | Surveillance Imaging | `select` |  |  |  |
| Melanoma Surveillance and Survivorship | Adjuvant Treatment and Toxicity Monitoring | `mel_adjuvant_therapy` | Adjuvant Systemic Therapy | `select` |  |  |  |
| Melanoma Surveillance and Survivorship | Adjuvant Treatment and Toxicity Monitoring | `mel_irae_thyroid` | Immune-Related AE — Thyroid (most common endocrine irAE) | `select` |  |  |  |
| Melanoma Surveillance and Survivorship | Adjuvant Treatment and Toxicity Monitoring | `mel_irae_other` | Other Immune-Related AE | `select` |  |  |  |
| Melanoma Surveillance and Survivorship | Adjuvant Treatment and Toxicity Monitoring | `mel_surveillance_schedule` | Recommended Surveillance Frequency | `select` |  |  |  |
| Melanoma Surveillance and Survivorship | Adjuvant Treatment and Toxicity Monitoring | `mel_sun_protection` | Sun Protection Counseling | `select` |  |  |  |
| Melanoma Surveillance and Survivorship | Adjuvant Treatment and Toxicity Monitoring | `mel_family_screen` | Family Screening Recommendation | `select` |  |  |  |
| Melanoma Surveillance and Survivorship | Adjuvant Treatment and Toxicity Monitoring | `mel_notes` | Melanoma Surveillance Notes | `textarea` |  |  |  |

### Melanoma Surveillance — `melanoma_surveillance_cf`

Screen: 1 page(s) · 3 section(s) · 9 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Melanoma Surveillance Visit | Patient & Stage | `patientId` | Patient | `typeahead` | Y |  |  |
| Melanoma Surveillance Visit | Patient & Stage | `visitDate` | Visit Date | `date` | Y |  |  |
| Melanoma Surveillance Visit | Patient & Stage | `provider` | Oncologist / Dermatologist | `typeahead` | Y |  |  |
| Melanoma Surveillance Visit | Patient & Stage | `melanomaStage` | AJCC Melanoma Stage at Diagnosis | `select` | Y |  |  |
| Melanoma Surveillance Visit | Patient & Stage | `mutationStatus` | Mutation Status | `select` | Y |  |  |
| Melanoma Surveillance Visit | Skin Exam & Surveillance | `skinExam` | Full-Body Skin Examination | `textarea` | Y |  |  |
| Melanoma Surveillance Visit | Skin Exam & Surveillance | `imaging` | Staging Imaging / Labs | `textarea` | Y |  |  |
| Melanoma Surveillance Visit | Adjuvant Therapy & Plan | `adjuvantTherapy` | Adjuvant Therapy Assessment | `textarea` | Y |  |  |
| Melanoma Surveillance Visit | Adjuvant Therapy & Plan | `plan` | Assessment & Plan | `textarea` | Y |  |  |

### Metastatic Melanoma — `dermatology_melanoma_metastatic_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Metastatic Melanoma — BRAF Testing, Immunotherapy, and Targeted Therapy | Melanoma Workup and Staging | `mel_f1` | Metastatic Melanoma: BRAF V600E Mutation 50%, BRAF V600K 10%, NRAS 15%, NF1 10%, Triple-Wild-Type 25%; Staging AJCC 8th Edition; M1a Skin/LN/Soft Tissue; M1b Lung; M1c Other Visceral; M1d CNS; LDH Elevated Worse Prognosis; Full Metastatic Workup CT or PET/CT Plus Brain MRI Required (MOLECULAR: BRAF V600E 50% (targetable; BRAF + MEK inhibitors); BRAF V600K 10%; NRAS: MEK inhibitor less effective; NF1: immune checkpoint preferred; WILD-TYPE: ICI standard; PD-L1: not required for ICI in melanoma; TMB: not routinely used; STAGING AJCC 8th: M1a: skin; subcutaneous; LN; M1b: lung; M1c: other visceral without CNS; M1d: CNS metastasis; LDH: elevated = worse prognosis (M1c(1) vs. M1c(0)); WORKUP: CT chest/abdomen/pelvis; PET/CT alternative; MRI BRAIN required (CNS mets in 50%); bone scan if symptomatic; PERFORMANCE STATUS: critical for treatment tolerance; PS 0-1 = full treatment; PS 2+ = reduced-intensity; UVEAL MELANOMA: different biology; no BRAF; poor ICI response; HER2 not expressed; MUCOSAL: worse prognosis; RARE DRIVER: c-KIT (acral/mucosal; imatinib)) | `text` |  |  |  |
| Metastatic Melanoma — BRAF Testing, Immunotherapy, and Targeted Therapy | Melanoma Workup and Staging | `mel_f2` | Melanoma Immune Checkpoint Therapy: Pembrolizumab Anti-PD1 KEYNOTE-006 (OS 43% 5-Year), Nivolumab Anti-PD1 CheckMate 066/067, Ipilimumab Plus Nivolumab Combination CheckMate 067 (OS 52% 5-Year 7.5 Years Follow-Up 72%), and Relatlimab Plus Nivolumab LAG3 FDA 2022 | `select` |  |  |  |
| Metastatic Melanoma — BRAF Testing, Immunotherapy, and Targeted Therapy | Melanoma Targeted Therapy and Special Situations | `mel_f3` | BRAF V600-Mutant Melanoma Targeted Therapy: Dabrafenib Plus Trametinib (COMBI-d/v 5-Year OS 34%), Vemurafenib Plus Cobimetinib, Encorafenib Plus Binimetinib COLUMBUS (5-Year OS 35%; Lowest Skin Toxicity); All BRAF+MEK Combos Superior to BRAF Alone; Resistance via NRAS/MEK2 Mutations (BRAF+MEK TARGETED: APPROVED COMBINATIONS: 1) DABRAFENIB (Tafinlar) + TRAMETINIB (Mekinist): COMBI-d/v; 5-year OS 34%; dose 150 mg BID + 2 mg QD; 2) VEMURAFENIB (Zelboraf) + COBIMETINIB (Cotellico): coBRIM; 5-year OS 31%; 3) ENCORAFENIB (Braftovi) + BINIMETINIB (Mektovi): COLUMBUS; 5-year OS 35%; 450 mg QD + 45 mg BID; LOWEST cuSCC and skin toxicity; SIDE EFFECTS: pyrexia/fever (dab+tram); arthralgias; cuSCC (less with combo); BRAF ALONE: AVOID (paradoxical activation); RESISTANCE: NRAS; MEK2; RAS-RAF bypass; TRIPLET: enco+bini+ICI (COMBI-i; TRILOGY); phase 3 negative; ICI SEQUENCING: ICI FIRST then BRAF or BRAF first then ICI after progression; no clear consensus; ICI first: long remissions possible; BRAF first: rapid response if symptomatic high-burden; COMBINATION: not standard (BRAF+ICI = hepatotoxicity risk) | `text` |  |  |  |
| Metastatic Melanoma — BRAF Testing, Immunotherapy, and Targeted Therapy | Melanoma Targeted Therapy and Special Situations | `mel_f4` | Melanoma ICI vs. BRAF Targeted Therapy Choice: High LDH/High-Burden Rapid Progression BRAF+ May Start Targeted (Fast Response), Otherwise ICI First for Potential Durable Remission, BRAF+ After ICI Progression, Adjuvant Pembrolizumab or Nivolumab Stage III-IV Resected, and Adjuvant Dabrafenib Plus Trametinib BRAF+ Stage III | `select` |  |  |  |

### Pemphigus Vulgaris — `dermatology_pemphigus_vulgaris_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Pemphigus Vulgaris — Diagnosis and Treatment | PV Diagnosis and Therapy | `pv_f1` | Pemphigus Vulgaris Diagnosis: IgG Against DESMOGLEIN-3 (Mucous Membranes) and DESMOGLEIN-1 (Skin); Suprabasal Acantholysis; Flaccid Blisters; Oral Mucosal Ulcers FIRST (Often Months Before Skin); Nikolsky Sign Positive; SUBTYPES: PV Mucocutaneous (Anti-DSG3+DSG1; Oral+Skin); PV Mucosal-Dominant (Anti-DSG3 Only); PF Foliaceus (Anti-DSG1; No Oral; Superficial); PARANEOPLASTIC (PNP): Thymoma; Lymphoma; CLL; Castleman; Bronchiolitis Obliterans; Anti-Periplakin/Envoplakin; Poor Prognosis; DIF Gold Standard: IgG Intercellular Chicken-Wire Pattern; DSG ELISA Titer Correlates Activity | `text` |  |  |  |
| Pemphigus Vulgaris — Diagnosis and Treatment | PV Diagnosis and Therapy | `pv_f2` | Rituximab and Steroid-Sparing Treatment | `select` |  |  |  |

### Pemphigus and Bullous Pemphigoid — `dermatology_pemphigus_bullous_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Autoimmune Blistering — PV, BP, DH, EBA, IgA Pemphigus | Pemphigus Vulgaris and Foliaceus | `pv_overview` | Desmoglein 1 vs. 3 Autoantibodies, Mucosal vs. Mucocutaneous Disease, and Nikolsky Sign (PEMPHIGUS VULGARIS (PV): PATHOPHYSIOLOGY: IgG AUTOANTIBODIES against DESMOGLEIN 3 (DSG3; mucosal) and/or DESMOGLEIN 1 (DSG1; skin); desmoglein = desmosomal cadherins; loss of keratinocyte adhesion (ACANTHOLYSIS); INTRAEPIDERMAL blister (suprabasal split); CLINICAL TYPES: MUCOSAL DOMINANT PV: anti-DSG3 only; oral erosions + mucosal; NO skin blisters; MUCOCUTANEOUS PV: anti-DSG3 + anti-DSG1; oral erosions + flaccid skin blisters; PEMPHIGUS FOLIACEUS (PF): anti-DSG1 ONLY; NO mucosal (DSG3 compensates in mucosa); superficial blisters; crusted erosions; NO intact oral blisters; DIFFERENTIAL: PV vs. Bullous Pemphigoid (subepidermal in BP); CLINICAL FEATURES: FLACCID BLISTERS (easily rupture; thin roof); NIKOLSKY SIGN: lateral pressure on skin = extension of blister; positive in PV; also positive in Staph Scalded Skin Syndrome; ASBOE-HANSEN SIGN: pressure on blister roof = lateral extension; MOUTH: painful oral erosions; gingival erosions; dysphagia; ESOPHAGEAL INVOLVEMENT: esophageal erosions; SKIN: trunk; flexures; scalp; face; BIOPSY: HISTOLOGY: intraepidermal acantholysis; suprabasal split; DIRECT IMMUNOFLUORESCENCE (DIF): IgG + C3 in INTERCELLULAR (chicken-wire) pattern; EPIDERMIS; INDIRECT IMMUNOFLUORESCENCE (IIF): circulating autoantibodies (monkey esophagus substrate); ELISA: anti-DSG1 and anti-DSG3 levels; TITERS CORRELATE WITH DISEASE ACTIVITY; EPIDEMIOLOGY: ASHKENAZI JEWISH descent; 0.5-3.2/100,000; median age 50-60; HLA-DRB1*04:02 + DQB1*05:03 association; PARANEOPLASTIC PEMPHIGUS (PNP): associated with lymphoma; thymoma; Castleman; anti-Envoplakin; anti-Periplakin; bronchiolitis obliterans; fatal | `text` |  |  |  |
| Autoimmune Blistering — PV, BP, DH, EBA, IgA Pemphigus | Pemphigus Vulgaris and Foliaceus | `pv_treatment` | Rituximab PEMPHIX Trial, Prednisone Dosing, Azathioprine/MMF Steroid-Sparing, and Remission Monitoring | `select` |  |  |  |
| Autoimmune Blistering — PV, BP, DH, EBA, IgA Pemphigus | Bullous Pemphigoid and Dermatitis Herpetiformis | `bp_overview` | BP180/BP230 Autoantibodies, BPAG1/BPAG2, Elderly Population, and BP Disease Activity Index (BULLOUS PEMPHIGOID (BP): PATHOPHYSIOLOGY: IgG (+ IgE) autoantibodies against HEMIDESMOSOMAL proteins; BP180 (BPAG2; COL17A1): collagen XVII; transmembrane; NC16A domain TARGET; BP230 (BPAG1): intracellular; SUBEPIDERMAL blister (dermoepidermal junction split); EOSINOPHIL RECRUITMENT; IgE ANTI-BP180: correlates with severity; urticarial/eczematous precursor; CLINICAL FEATURES: PRURITIC URTICARIAL PLAQUES (precede blisters by weeks-months; pre-bullous phase); TENSE BLISTERS: thick-walled; do not rupture easily; NIKOLSKY NEGATIVE; DISTRIBUTION: trunk; flexures (axillae; groin; inner thighs); MINIMAL ORAL INVOLVEMENT (unlike PV); ELDERLY POPULATION: median age 75-80 years; increasing incidence; NEUROLOGICAL ASSOCIATIONS: dementia; Parkinson; CVA; stroke (BP180 expressed in brain); DRUGS: dipeptidyl peptidase 4 (DPP4) INHIBITORS (gliptins: vildagliptin > sitagliptin): most common drug-induced BP; FUROSEMIDE; penicillamine; checkpoint inhibitors; ANTI-DIABETIC: DPP4i-induced BP often milder; non-inflammatory; mucous membrane; BIOPSY: HISTOLOGY: subepidermal blister; eosinophilic infiltrate; LINEAR IgG + C3 at DEJ (DIF); INDIRECT IIF: roof of NaCl-split skin; ELISA: NC16A domain of BP180; BP DISEASE AREA INDEX (BPDAI): validated; number + size of blisters; itch; mucous membranes; IKEDA CRITERIA: mild (5-10 new blisters/day); PEMPHIGOID VARIANTS: LINEAR IgA BULLOUS DERMATOSIS: IgA; drug (vancomycin); mucous membrane; OCP (ocular cicatricial pemphigoid); MMP (mucous membrane pemphigoid) | `text` |  |  |  |
| Autoimmune Blistering — PV, BP, DH, EBA, IgA Pemphigus | Bullous Pemphigoid and Dermatitis Herpetiformis | `bp_dh_tx` | Dupilumab for BP, Dapsone for DH, and Gluten-Free Diet in Dermatitis Herpetiformis | `select` |  |  |  |

### Psoriasis — `dermatology_psoriasis_cf`

Screen: 1 page(s) · 3 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Plaque Psoriasis: PASI BSA Assessment, Biologics IL-17 IL-23 TNF, Phototherapy, and Psoriatic Arthritis Screening | Psoriasis Diagnosis: Clinical Morphology, PASI BSA Severity, Variants, and Psoriatic Arthritis Screening | `pso_class` | Psoriasis Classification: Plaque Psoriasis Most Common 90%: Well-Demarcated Erythematous Plaques Silvery Scale; Auspitz Sign; Koebner Phenomenon; Chronic Relapsing; Variants: Guttate Teardrop Lesions Post-Streptococcal Children; Pustular Localized Palmoplantar von Zumbusch Generalized; Erythrodermic Widespread Skin Barrier Failure Hospitalize; Inverse Flexural No Scale; Scalp Psoriasis Common; Nail Psoriasis Pitting Onycholysis Oil Drop; Plaque Morphology: PASI Psoriasis Area Severity Index 0-72: Erythema Induration Desquamation 0-4 Each; Area 4 Body Regions Head Trunk Arms Legs; Mild PASI Below 5 BSA Below 3; Moderate PASI 5-10 BSA 3-10; Severe PASI Above 10 BSA Above 10; IGA Investigator Global Assessment; DLQI Quality of Life; Biologic Eligibility Conventional Failure or Severe or Impaired Quality of Life; Psoriatic Arthritis PsA: Affects 20-30% Psoriasis; CASPAR Criteria; Peripheral Oligoarthritis DIP Joints Enthesitis Dactylitis Spondylitis; PROMPT Trial Early PsA Biologic; Screen PEST Tool 5 Questions; Enthesitis Heel Achilles; Nail Psoriasis Strongest Predictor PsA; Comorbidities: Metabolic Syndrome; Cardiovascular Disease; Depression; Inflammatory Bowel Disease; Uveitis; Non-Alcoholic Fatty Liver; Sleep Disorders; Celiac Association; Cardiovascular Risk Elevated Independent Other Factors; Pathophysiology: Th17 IL-17A IL-17F Key Cytokines; Th1 TNF-alpha; IL-23 p19 Drives Th17; Keratinocyte Hyperproliferation; NF-kB Pathway; Genetic HLA-Cw6 Strong Association; FLG Not Associated Unlike AD; Strep Triggers Guttate; Lifestyle Alcohol Smoking Exacerbate; NSAIDs Beta-Blockers Lithium Hydroxychloroquine Antimalarials May Worsen | `select` |  |  |  |
| Plaque Psoriasis: PASI BSA Assessment, Biologics IL-17 IL-23 TNF, Phototherapy, and Psoriatic Arthritis Screening | Psoriasis Diagnosis: Clinical Morphology, PASI BSA Severity, Variants, and Psoriatic Arthritis Screening | `pso_workup` | Psoriasis Workup and Pre-Biologic Screening Assessment | `text` |  |  |  |
| Plaque Psoriasis: PASI BSA Assessment, Biologics IL-17 IL-23 TNF, Phototherapy, and Psoriatic Arthritis Screening | Psoriasis Treatment: Topical Phototherapy, Conventional Systemic, and Biologic IL-17 IL-23 TNF Therapies | `pso_treatment` | Psoriasis Treatment: Topical Mild-Moderate: TCS Corticosteroids Mainstay; Clobetasol 0.05% Betamethasone 0.05% High Potency Body; Hydrocortisone 2.5% Face Folds; Calcipotriene Vitamin D3 Analog Dovobet Combination; Calcitriol Vectical Safer Face Folds; Tazarotene Tazorac Retinoid Combination; Roflumilast Zoryve Cream 0.3% PDE4 FDA 2022; Tapinarof Vtama Aryl Hydrocarbon Receptor 1% Cream FDA 2022; Topical Calcineurin Inhibitors Face Folds; Salicylic Acid Keratolytic Scale; Coal Tar Old School; Phototherapy: NB-UVB 311nm 3x Weekly Excellent Safety Chronic Use; PUVA Psoralen Plus UVA More Potent Risk Melanoma; Excimer Laser 308nm Localized Patches; Conventional Systemic Moderate-Severe: Methotrexate 7.5-25mg Weekly Oral or SQ Folate 1-5mg Daily; LFT Monitoring Hepatotoxicity Fibrosis; Contraindications Renal Pregnancy Liver Disease Heavy Alcohol; Cyclosporine 2-5mg/kg/Day Maximum 1 Year Cumulative; Rapid Onset Bridge Flare; Renal BP Monitor; Acitretin Soriatane 25-50mg Daily Retinoid Teratogenic; Cannot Conceive 3 Years After Stopping; Apremilast Otezla PDE4 Oral 30mg BID; Mild-Moderate Safe No Labs; Diarrhea Nausea Dose Titration; Biologics Moderate-Severe or Psoriatic Arthritis: TNF Inhibitors: Adalimumab Humira 80mg Load 40mg Q2W; Etanercept Enbrel 50mg QW Less Effective Older; Infliximab 5mg/kg IV ZOSTER; IL-12/23 Ustekinumab Stelara 45 or 90mg Q12W; Excellent Safety IBD Benefit; IL-17A Inhibitors: Secukinumab Cosentyx 300mg Q1W x5 Then Q4W; PASI 90 75-80% of Patients; Best Nail Scalp; Avoid IBD; Ixekizumab Taltz 80mg Q2W x12W Then Q4W; IL-17A and F: Bimekizumab Bimzelx 320mg Q4W FDA 2023; Highest PASI 100 Response 60%; IL-23 p19: Guselkumab Tremfya 100mg Q4W x2 Then Q8W; Risankizumab Skyrizi 150mg Q12W Quarterly Best Adherence; Tildrakizumab Ilumya 100mg; All IL-23 Excellent Safety PASI 90 70-80% | `select` |  |  |  |
| Plaque Psoriasis: PASI BSA Assessment, Biologics IL-17 IL-23 TNF, Phototherapy, and Psoriatic Arthritis Screening | Psoriasis Treatment: Topical Phototherapy, Conventional Systemic, and Biologic IL-17 IL-23 TNF Therapies | `pso_notes_detail` | Psoriasis Management Plan and Notes: PASI Score BSA IGA DLQI Baseline, Psoriatic Arthritis Screening and Rheumatology Referral, Topical TCS Vitamin D Tapinarof Plan, Phototherapy NB-UVB Schedule, Methotrexate MTX Dose Folate LFT Monitoring, Cyclosporine Bridge Plan, Apremilast Plan, Biologic Choice IL-17 IL-23 TNF Rationale IBD PsA Considerations, Pre-Biologic Labs TB IGRA HBV HIV, Vaccine Plan Live Vaccines Before, Coordination Notes | `textarea` |  |  |  |
| Plaque Psoriasis: PASI BSA Assessment, Biologics IL-17 IL-23 TNF, Phototherapy, and Psoriatic Arthritis Screening | Psoriasis Management Notes | `pso_mgmt_notes` | Psoriasis Management Notes and Dermatology Biologics Psoriasis Specialist/Rheumatology PsA Biologic Management/Ophthalmology Uveitis PsA/Gastroenterology IBD Comorbidity/Cardiology Cardiovascular Risk/Pharmacy Biologic Prior Authorization REMS/Infectious Disease TB IGRA Hepatitis B Reactivation/Radiology Joint Imaging PsA Sacroiliitis/Pathology Biopsy Atypical/Nutrition Metabolic Syndrome/Psychology Depression Anxiety/Coordination Notes | `textarea` |  |  |  |

### Psoriasis (Advanced Biologics) — `dermatology_psoriasis_depth_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Psoriasis — PASI, IL-17/IL-23 Biologics, PsA, Methotrexate | Psoriasis Severity Assessment and Classification | `psoriasis_eval` | PASI Score, BSA, DLQI, and Psoriasis Subtypes (PSORIASIS EVALUATION: PASI (PSORIASIS AREA AND SEVERITY INDEX): gold standard for clinical trials; 4 regions (head/neck, trunk, upper/lower extremities); ERYTHEMA + INDURATION + SCALE scored 0-4 each; BSA weighted; PASI max 72; PASI 75 = 75% improvement from baseline = standard primary endpoint; PASI 90 and PASI 100 (complete clearance) = modern trial endpoints; BODY SURFACE AREA (BSA): rough estimate; 1 palm = 1%; MILD: BSA <5% or PASI <10; MODERATE: BSA 5-10% or PASI 10-20; SEVERE: BSA >10% or PASI >20; DLQI (DERMATOLOGY LIFE QUALITY INDEX): 10-item patient-reported outcome; 0-30; 0-1 = no effect; PSORIASIS SUBTYPES: PLAQUE PSORIASIS (PSORIASIS VULGARIS): most common (80-90%); well-demarcated erythematous plaques + silvery-white scale; Auspitz sign (pinpoint bleeding on scale removal); Koebner phenomenon; INVERSE PSORIASIS: flexural areas (axilla, groin, under breasts); red shiny plaques; no scale; irritated by friction; GUTTATE PSORIASIS: small drop-like plaques; sudden onset; often post-Strep infection; young; PUSTULAR PSORIASIS: GENERALIZED (von Zumbusch): sterile pustules on erythematous base; fever; systemic illness; IL-36 mutation (DITRA); spesolimab (anti-IL-36R): FDA 2022 for flares; PALMOPLANTAR PUSTULOSIS (PPP): palms + soles; hyperkeratosis + pustules; smoking association; ERYTHRODERMIC PSORIASIS: >90% BSA; medical emergency; hypothermia + infection + cardiac failure risk; SCALP PSORIASIS: common; flaking vs. seborrheic dermatitis; NAIL PSORIASIS: pitting; onycholysis; oil drop; salmon patch; subungual hyperkeratosis; ASSOCIATED WITH: PSORIATIC ARTHRITIS (PsA): 30% of psoriasis patients; metabolic syndrome; cardiovascular risk (chronic inflammation); depression; IBD; SCALP PSORIASIS TREATMENT: potent topical steroids + calcipotriol; CLOBETASOL FOAM/SOLUTION; biologic if severe | `text` |  |  |  |
| Psoriasis — PASI, IL-17/IL-23 Biologics, PsA, Methotrexate | Psoriasis Severity Assessment and Classification | `psa_overlap` | Psoriatic Arthritis CASPAR Criteria, Nail Disease Predictors, and Treatment | `select` |  |  |  |
| Psoriasis — PASI, IL-17/IL-23 Biologics, PsA, Methotrexate | Psoriasis Biologic Treatment | `biologic_choice` | IL-17 vs. IL-23 Inhibitor Clinical Comparison and Trial Data (PSORIASIS BIOLOGICS COMPARISON: TNF INHIBITORS (OLDER): ETANERCEPT: 50 mg SC BW x12 weeks, then 50 mg SC QW; lowest efficacy in head-to-head; ADALIMUMAB: 80 mg SC week 0, 40 mg week 1, then 40 mg Q2W; INFLIXIMAB: 5 mg/kg IV at 0,2,6 then Q8W; highest efficacy among TNFi for skin; ANTI-IL-12/23 (USTEKINUMAB): p40 subunit shared between IL-12 + IL-23; 45 mg SC (<=100 kg) or 90 mg SC (>100 kg) at 0, 4 weeks, then Q12W; MODERATE efficacy vs. IL-17/IL-23; ANTI-IL-17A: SECUKINUMAB (COSENTYX): 300 mg SC weekly x5 weeks, then Q4W; PASI 90 rate 59-68% at week 16; superior to etanercept + ustekinumab; IXEKIZUMAB (TALTZ): 160 mg SC week 0, 80 mg Q2W x12 weeks, then Q4W; PASI 90 rate 72-77% at week 12; BIMEKIZUMAB (BIMZELX): FDA 2023 for plaque psoriasis; dual IL-17A + IL-17F inhibitor; PASI 90 90% at week 16 (BEST-IN-CLASS skin clearance); BE READY trial; ANTI-IL-17RA: BRODALUMAB (SILIQ): 210 mg SC Q2W after induction; RISK: suicidality (REMS program); IL-17 CLASS CAUTION: INFLAMMATORY BOWEL DISEASE EXACERBATION; CANDIDA infections; not first-line if IBD comorbid; ANTI-IL-23 (p19 subunit): GUSELKUMAB (TREMFYA): 100 mg SC at 0, 4 weeks, then Q8W; VOYAGE trial: superior to adalimumab + secukinumab (vs. placebo); RISANKIZUMAB (SKYRIZI): 150 mg SC at 0, 4 weeks, then Q12W; PASI 90 rate 75-82%; favorable dosing; TILDRAKIZUMAB (ILUMYA): 100 mg SC at 0, 4 weeks, then Q12W; less data; SPESOLIMAB (SPEVIGO): anti-IL-36R; generalized pustular psoriasis flares (FDA 2022); 900 mg IV single dose; DEUCRAVACITINIB (SOTYKTU): oral TYK2 inhibitor (FDA 2022); PASI 75: 58% vs. 35% apremilast; daily oral tablet; no REMS; APREMILAST (OTEZLA): oral PDE4 inhibitor; moderate psoriasis or PsA; GASTROINTESTINAL SIDE EFFECTS; no lab monitoring; PsA + IBD + skin all-in-one | `text` |  |  |  |
| Psoriasis — PASI, IL-17/IL-23 Biologics, PsA, Methotrexate | Psoriasis Biologic Treatment | `topicals` | Topical Steroids, Calcipotriol, Roflumilast, and Tapinarof for Mild-Moderate Psoriasis | `select` |  |  |  |

### Psoriasis + PsA — `dermatology_psoriasis_psa_cf`

Screen: 1 page(s) · 2 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Psoriasis and Psoriatic Arthritis: Assessment, Conventional, Biologic, and Small Molecule Therapy | Psoriasis Classification, Severity Scoring, and Comorbidity Screening | `pso_severity` | PASI Score 0-72 Mild Below 10 BSA Below 10% DLQI Below 10, Moderate-Severe PASI Above 10 BSA Above 10% or Facial/Genital, Psoriatic Arthritis CASPAR | `select` |  |  |  |
| Psoriasis and Psoriatic Arthritis: Assessment, Conventional, Biologic, and Small Molecule Therapy | Psoriasis Classification, Severity Scoring, and Comorbidity Screening | `pso_conventional` | Topicals Calcipotriol Clobetasol Tazarotene, Phototherapy NB-UVB, Methotrexate, Cyclosporine, Acitretin -- PSORIASIS CONVENTIONAL THERAPIES: TOPICAL THERAPY (MILD-MODERATE; FIRST-LINE): CORTICOSTEROIDS [HIGH-POTENCY: CLOBETASOL PROPIONATE 0.05% [FOAM; GEL; CREAM; OINTMENT; QD-BID x2-4 WEEKS; MAX 50g/WEEK; AVOID FACE/GROIN/SKINFOLDS; ATROPHY + TELANGIECTASIA + STRIAE WITH PROLONGED USE; REBOUND POSSIBLE]; MID-POTENCY: TRIAMCINOLONE 0.1%; LOWER: HYDROCORTISONE 1-2.5% [FACE; SKINFOLDS]; TAPE/INTRALESIONAL: KENALOG 10 mg/mL for LOCALIZED RECALCITRANT PLAQUES]; VITAMIN D ANALOGUES [CALCIPOTRIOL/CALCIPOTRIENE [Dovonex; 0.005% CREAM/OINTMENT; QD-BID; ANTI-PROLIFERATIVE + PRO-DIFFERENTIATING; NO STEROID SIDE EFFECTS; COMBINATION: CALCIPOTRIOL + BETAMETHASONE DIPROPIONATE [TACLONEX; ENSTILAR foam; ONCE DAILY; superior to either alone; FDA APPROVED; CONVENIENT]; HYPERCALCEMIA rare at high doses; MILD LOCAL IRRITATION; AVOID FACE]; CALCIPOTRIOL/BETAMETHASONE ONCE-WEEKLY [MAINTENANCE]; TAZAROTENE [RETINOID; 0.05%; 0.1% GEL/CREAM; TERATOGENIC [Category X; contraception]; IRRITATION + DRYNESS; COMBINATION WITH STEROID MITIGATES IRRITATION; EFFECTIVE for THICK PLAQUES + NAIL]; TACROLIMUS 0.1% + PIMECROLIMUS 1% [TOPICAL CALCINEURIN INHIBITORS; OFF-LABEL PSORIASIS; FACE + INTERTRIGINOUS only; FDA WARNING MALIGNANCY [very low risk; used with caution]; ROFLUMILAST CREAM 0.3% [ZORYVE; FDA 2022; PDE4 INHIBITOR; non-steroidal; INTERTRIGINOUS + MILD-MODERATE PLAQUE; WELL TOLERATED; NO ATROPHY]; TAPINAROF 1% CREAM [VTAMA; FDA 2022; ARYL HYDROCARBON RECEPTOR MODULATOR; QD APPLICATION; CLEARANCE RATES APPROACHING MODERATE BIOLOGICS; OFF-TREATMENT REMISSION UP TO 4 MONTHS; UNIQUE MECHANISM]; PHOTOTHERAPY [MODERATE-SEVERE WITHOUT BIOLOGICS; NARROW-BAND UVB [NB-UVB; 311-312 nm; FIRST-LINE PHOTOTHERAPY; 3x/week; 20-30 sessions; PASI 75 40-70%; SAFE IN PREGNANCY; NO IMMUNOSUPPRESSION; DYSPIGMENTATION; CONVENIENT; BROAD AVAILABILITY]; PUVA [PSORALEN + UVA; MORE EFFECTIVE THAN NB-UVB; HIGHER SKIN CANCER RISK; ORAL PSORALEN; PHOTOSENSITIZER; NAIL PSORIASIS RESPONDS]; EXCIMER LASER [308 nm; TARGETED; LOCALIZED PLAQUES; PALMS + SOLES; GENITALS; SCALP]; COMBINATION PHOTOTHERAPY + MTX; PHOTOTHERAPY + BIOLOGICS [DEBATED; SOME USE SHORT-COURSE]; SYSTEMIC CONVENTIONAL (MODERATE-SEVERE; BIOLOGIC-NAIVE or CONTRA-INDICATED): METHOTREXATE (MTX; 7.5-25 mg/WEEK SC or ORAL; ONCE WEEKLY [ANCHOR TREATMENT; COMPARISON ARM IN BIOLOGIC TRIALS]; FOLATE 1-5 mg/WEEK [HEPATOTOXICITY MONITORING: LFTs EVERY 8-12 WEEKS; FIBROCHECK/FIBROSCAN PREFERRED OVER BIOPSY [if cumulative dose above 3.5-4g]; METHOTREXATE POLYGLUTAMATE testing in RBC for adherence; LYMPHOMA RISK [very low; usually B-cell; EBV-associated PTLD]; TERATOGENIC [Category X; BOTH SEXES]; PULMONARY [METHOTREXATE PNEUMONITIS; RARE; NEW DRY COUGH + DYSPNEA = EVALUATE]; AVOID NSAIDS [increase MTX levels]; MYELOSUPPRESSION [CBC EVERY 4-8 WEEKS]]; CYCLOSPORINE [3-5 mg/kg/day ORAL; RAPID ONSET [weeks]; NEPHROTOXICITY [CREATININE RISE 30% = DOSE REDUCE; NOT FOR LONG-TERM ABOVE 1-2 YEARS; AVOID COMBO WITH NSAIDS]; HTN [MONITOR BP CLOSELY]; DRUG INTERACTIONS [CYP3A4]; USEFUL FOR: FLARES; ERYTHRODERMIC; GENERALIZED PUSTULAR]; ACITRETIN [RETINOID; 10-50 mg/day; TERATOGENIC [WOMEN: CONTRACEPTION DURING + 3 YEARS AFTER in US {liver stores}]; MONITOR LIPIDS + LFTs; BEST FOR: PUSTULAR; ERYTHRODERMIC; PALMOPLANTAR; COMBINATION WITH PHOTOTHERAPY; HAIR LOSS; MUCOCUTANEOUS DRYNESS]; APREMILAST [see biologics/small molecules section] | `text` |  |  |  |
| Psoriasis and Psoriatic Arthritis: Assessment, Conventional, Biologic, and Small Molecule Therapy | Psoriasis Biologics: IL-17, IL-23, IL-12/23, TNFi, and PsA Small Molecules | `pso_bio_il17_il23` | IL-17A Secukinumab ERASURE FIXTURE 300mg, Ixekizumab UNCOVER, Bimekizumab BE VIVID IL-17A/F, IL-23 Guselkumab VOYAGE Risankizumab UltIMMa Tildrakizumab RESURFACE | `select` |  |  |  |
| Psoriasis and Psoriatic Arthritis: Assessment, Conventional, Biologic, and Small Molecule Therapy | Psoriasis Biologics: IL-17, IL-23, IL-12/23, TNFi, and PsA Small Molecules | `pso_psa` | Psoriatic Arthritis: CASPAR Criteria, Domains, Upadacitinib SELECT-PsA, Ixekizumab SPIRIT-P, Secukinumab FUTURE -- PSORIATIC ARTHRITIS (PsA): CASPAR CRITERIA (FOR CLASSIFICATION; SENSITIVITY 91.4%; SPECIFICITY 98.7%): INFLAMMATORY ARTICULAR DISEASE [JOINT; SPINE; or ENTHESIS] + 3 OR MORE POINTS FROM: CURRENT PSORIASIS [2 pts]; PSORIASIS HISTORY [1 pt]; FAMILY HISTORY OF PSORIASIS [1 pt]; DACTYLITIS CURRENT [1 pt] or HISTORY [1 pt]; JUXTAARTICULAR NEW BONE FORMATION on X-ray [1 pt]; RF NEGATIVE [1 pt]; NAIL DYSTROPHY CURRENT [1 pt]; DOMAINS OF PSA [GRAPPA 2021 guidelines]: PERIPHERAL ARTHRITIS [swollen + tender joint count; SHARP-VAN DER HEIJDE modified score for radiographic progression]; AXIAL DISEASE [INFLAMMATORY BACK PAIN; SACROILIITIS on MRI or X-ray; similar to Ankylosing Spondylitis management = TNFi; IL-17; JAK; IL-23 partial]; ENTHESITIS [HEEL [Achilles/plantar fascia]; QUADRICEPS; PATELLAR TENDON; LATERAL EPICONDYLE; LEEDS ENTHESITIS INDEX; MASEI; physical exam]; DACTYLITIS [SAUSAGE DIGIT; COMPLETE DIGIT SWELLING; TENDON + JOINT INFLAMMATION]; SKIN [PASI/BSA/IGA]; NAIL [NAIL PSORIASIS SEVERITY INDEX - NAPSI]; OUTCOMES MEASURES: DAS28 [CRP-based]; DAPSA [Disease Activity in PSoriatic Arthritis; JOINT COUNT + PATIENT + CRP]; cDAPSA [without CRP; for clinical use]; MDA [MINIMAL DISEASE ACTIVITY; COMPOSITE; 5 of 7 criteria]; TREATMENT BY DOMAIN: PERIPHERAL ARTHRITIS: NSAIDs [FIRST-LINE mild]; MTX [skin + peripheral joints; less evidence for joints vs RA]; LEFLUNOMIDE [20 mg QD; skin + joints; TERATOGENIC]; PsA BIOLOGICS: IL-17i [SECUKINUMAB FUTURE 1-5; IXEKIZUMAB SPIRIT-P1/P2]; IL-23i [GUSELKUMAB DISCOVER; RISANKIZUMAB KEEPsAKE]; TNFi [ADALIMUMAB ADEPT; INFLIXIMAB IMPACT; ETANERCEPT]; IL-12/23i [USTEKINUMAB PSUMMIT]; JAK INHIBITORS for PsA: UPADACITINIB [Rinvoq; SELECT-PsA-1 NEJM 2021: upadacitinib 15mg vs adalimumab vs placebo in inadequate DMARD response: ACR20: 71% vs 65% vs 36%; PASI 75: 62.4% vs 62.2% vs 20.3%; UPADACITINIB 30 mg SELECT-PsA-1: ACR50 58%; MDA 48%; BEST IN CLASS JOINT + SKIN; FDA 2021 PsA; 15 mg QD for PsA; FDA BLACK BOX JAK: THROMBOSIS; MACE; MALIGNANCY; MORTALITY vs TNFi in RA patients above 50 with CV risk factors [ORAL SURVEILLANCE trial mofetil]; PsA-specific trial population DIFFERENT from RA ORAL SURVEILLANCE; BENEFIT-RISK FAVORABLE for PsA specialist assessment]; TOFACITINIB [OPAL BROADEN/BEYOND; 5 mg BID or 10 mg BID; FDA 2017 PsA; JAK1/3; BLACK BOX]; FILGOTINIB [EU approved PsA]; AXIAL DISEASE IN PsA: TNFi [ADALIMUMAB; CERTOLIZUMAB; GOLIMUMAB; INFLIXIMAB]; IL-17i [SECUKINUMAB; IXEKIZUMAB]; JAK [UPADACITINIB; TOFACITINIB]; IL-23i LESS EFFECTIVE FOR AXIAL [COSMOS trial risankizumab axial PsA: MODEST]; ENTHESITIS: NSAIDs; TNFi; IL-17i; JAK; ULTRASOUND GUIDANCE for tendon injection [CORTICOSTEROID]; DACTYLITIS: SAME AS PERIPHERAL ARTHRITIS; IL-17 PARTICULARLY EFFECTIVE [DACTYLITIS resolution]; MONITORING PSA: DXA [BONE MINERAL DENSITY; STEROID + INFLAMMATION]; OPHTHALMOLOGY ANNUAL [UVEITIS]; RENAL [NSAID NEPHROTOXICITY]; CARDIOVASCULAR RISK ASSESSMENT; METABOLIC SYNDROME SCREEN; DEPRESSION | `text` |  |  |  |
| Psoriasis and Psoriatic Arthritis: Assessment, Conventional, Biologic, and Small Molecule Therapy | Psoriasis Biologics: IL-17, IL-23, IL-12/23, TNFi, and PsA Small Molecules | `pso_notes` | Psoriasis/PsA Management Notes and Dermatology/Rheumatology/Ophthalmology/Gastroenterology/Cardiology/Pharmacy Coordination | `textarea` |  |  |  |

### Psoriasis / PsA Management — `psoriasis_management_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Psoriasis / Psoriatic Arthritis Visit | Patient & Disease Profile | `patientId` | Patient | `typeahead` | Y |  |  |
| Psoriasis / Psoriatic Arthritis Visit | Patient & Disease Profile | `visitDate` | Visit Date | `date` | Y |  |  |
| Psoriasis / Psoriatic Arthritis Visit | Patient & Disease Profile | `provider` | Provider (Dermatology / Rheumatology) | `typeahead` | Y |  |  |
| Psoriasis / Psoriatic Arthritis Visit | Patient & Disease Profile | `psoriasisType` | Disease Manifestations | `select` | Y |  |  |
| Psoriasis / Psoriatic Arthritis Visit | Patient & Disease Profile | `severity` | Skin Severity (BSA / PASI) | `select` | Y |  |  |
| Psoriasis / Psoriatic Arthritis Visit | Disease Activity Assessment | `bsa` | Body Surface Area Involved (%) | `number` |  |  |  |
| Psoriasis / Psoriatic Arthritis Visit | Disease Activity Assessment | `pasi` | PASI Score | `number` |  |  |  |
| Psoriasis / Psoriatic Arthritis Visit | Disease Activity Assessment | `dlqi` | DLQI (Dermatology Life Quality Index) | `number` |  |  |  |
| Psoriasis / Psoriatic Arthritis Visit | Disease Activity Assessment | `skinStatus` | Skin Exam / Current Lesions | `textarea` | Y |  |  |
| Psoriasis / Psoriatic Arthritis Visit | Disease Activity Assessment | `arthritisStatus` | Psoriatic Arthritis Status | `textarea` | Y |  |  |
| Psoriasis / Psoriatic Arthritis Visit | Treatment Plan | `currentTreatment` | Current / Prior Treatments | `textarea` | Y |  |  |
| Psoriasis / Psoriatic Arthritis Visit | Treatment Plan | `plan` | Assessment & Plan | `textarea` | Y |  |  |

### Psoriasis Biologic Selection — `dermatology_psoriasis_biologic_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Psoriasis Biologics — IL-17, IL-23, TNF, and PsA Considerations | Disease Severity and Biologic Thresholds | `pasi_assessment` | Psoriasis Severity Assessment (PASI (Psoriasis Area and Severity Index): 0-72; erythema + induration + scale x area for 4 body regions; PASI 75/90/100: benchmark for biologic efficacy; DLQI (Dermatology Life Quality Index): quality of life impact; MODERATE-SEVERE DEFINITION: PASI >=10 OR BSA >=10% OR DLQI >10 (inadequate control); SPECIAL SITES (moderate-severe even with lower BSA): scalp, face, genitalia, hands/feet, nails, intertriginous; BIOLOGIC ELIGIBILITY: moderate-severe psoriasis failing topical + >=1 conventional systemic (methotrexate, cyclosporine, acitretin, PUVA); OR contraindication to conventional; INSURANCE STEP THERAPY: typically require methotrexate failure first; SCREENINGS BEFORE BIOLOGIC: TB (IGRA preferred; PPD if unavailable); hepatitis B (sAg, sAb, cAb); HIV; CBC; CMP; complete skin exam (NMSC risk with biologic); LIVE VACCINES: contraindicated on biologics; update before starting; shingrix (recombinant; OK on biologics); flu shot annually) | `text` |  |  |  |
| Psoriasis Biologics — IL-17, IL-23, TNF, and PsA Considerations | Disease Severity and Biologic Thresholds | `biologic_selection` | Biologic Selection by Mechanism | `select` |  |  |  |
| Psoriasis Biologics — IL-17, IL-23, TNF, and PsA Considerations | Psoriatic Arthritis and Special Considerations | `psa_mgmt` | Psoriatic Arthritis Co-Management (PREVALENCE: 30% of psoriasis patients; joint screen every visit; DOMAINS: peripheral arthritis, axial disease, enthesitis, dactylitis, skin; GRAPPA 2021 RECOMMENDATIONS BY DOMAIN: PERIPHERAL JOINTS: TNF inhibitors (first-line biologic); IL-17 (secukinumab/ixekizumab: proven); IL-23 (guselkumab/risankizumab: proven); apremilast (PDE4 inhibitor: mild-moderate); AXIAL DISEASE: TNF or IL-17 (IL-23 data insufficient for axial); ENTHESITIS/DACTYLITIS: IL-17 superior; SKIN DOMINANT: IL-17 or IL-23; NAIL PSORIASIS: ixekizumab best nail data (SPIRIT trials); DRUG CHOICE WITH PsA: IL-17 (ixekizumab/secukinumab): best for joints + skin together; TNF: use if IBD co-exists; JAK INHIBITORS (tofacitinib, upadacitinib, deucravacitinib): for PsA; PDE4 (apremilast): modest efficacy both skin and joints; NON-BIOLOGIC ANCHOR: methotrexate: peripheral joints (not axial/enthesitis); limited skin benefit vs. biologics; COMBINATION BIOLOGIC + METHOTREXATE: reduces immunogenicity; benefit in PsA data (vs. RA where clearer benefit) | `text` |  |  |  |
| Psoriasis Biologics — IL-17, IL-23, TNF, and PsA Considerations | Psoriatic Arthritis and Special Considerations | `monitoring` | Biologic Monitoring and Non-Response | `select` |  |  |  |

### Psoriasis Biologics — `dermatology_psoriasis_biologics_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Moderate-Severe Psoriasis — Biologic and Targeted Therapy | Psoriasis Assessment and Threshold for Systemic Therapy | `pso_f1` | Psoriasis Severity: Moderate-Severe Defined as BSA 10%+ or PASI 10+ or DLQI 10+; PASI (Psoriasis Area Severity Index) 0-72 Scale; PASI 90 (90% Reduction From Baseline) = Benchmark for Modern Biologics; PASI 100 (Clear) = Target for IL-17 and IL-23 agents; BSA (Body Surface Area; Palm = 1%); DLQI (Dermatology Life Quality Index; 0-30); SPECIAL SITES Qualifying for Systemic: Scalp; Face; Palmoplantar; Genitalia; Intertriginous (Low BSA High Burden); PSORIATIC ARTHRITIS (PsA): Screen EVERY Visit (PEST Score; CASPAR Criteria); 30% Psoriasis Develop PsA; Joint Pain; Dactylitis; Enthesitis; Axial Disease; NAIL PSORIASIS: Pitting; Onycholysis; Oil Drop Sign; Subungual Hyperkeratosis; Difficult to Treat; Biologics Most Effective; PHOTOTHERAPY: NB-UVB or PUVA Before Biologics in Milder Disease | `text` |  |  |  |
| Moderate-Severe Psoriasis — Biologic and Targeted Therapy | Psoriasis Assessment and Threshold for Systemic Therapy | `pso_f2` | Psoriasis Biologic Selection: IL-17 Agents Fastest Clearance (Secukinumab 80-88% PASI 90; Ixekizumab 88% PASI 90; Bimekizumab 85% PASI 100); IL-23 Agents Durability (Guselkumab 73% PASI 90; Risankizumab 75% PASI 90; Tildrakizumab); Ustekinumab IL-12/23 (PASI 90 60-65%; Less Frequent Q12W); Anti-TNF Adalimumab/Infliximab; Deucravacitinib TYK2 Oral All-New Mechanism (Sotyktu; POETYK Trial) | `select` |  |  |  |
| Moderate-Severe Psoriasis — Biologic and Targeted Therapy | Biologic Monitoring and Safety | `pso_f3` | Psoriasis Biologic Pre-Treatment Screening: TB IGRA Test (Treat LTBI Before Biologic); Hepatitis B Screen (HBsAg; HBcAb; Reactivation Risk on Anti-TNF; Prophylaxis Entecavir or Tenofovir); CBC and LFTs Baseline; Pregnancy Test; Update Vaccines (Live Vaccines at Least 4 Weeks Before Biologic; Avoid Live on Biologic); Herpes Zoster Shingrix Recommended; Influenza and Pneumococcal Vaccines; HIV Screen; MONITORING: Annual TB IGRA Re-Test; Annual Flu Vaccine; No Routine Labs Needed IL-17/IL-23 Without Concerns; Anti-TNF Monitor CBC LFTs Q6 Months; CANDIDIASIS: IL-17 Agents (2-6% IL-17A; 10-15% IL-17A+F Bimekizumab Oral/Genital Candida); Fluconazole; Usually Mild; Rarely Need to Stop | `text` |  |  |  |
| Moderate-Severe Psoriasis — Biologic and Targeted Therapy | Biologic Monitoring and Safety | `pso_f4` | Psoriasis Special Considerations: PREGNANCY - Certolizumab (Cimzia; PEGylated; Minimal Placental Transfer; Preferred Biologic in Pregnancy); Avoid Biologics if Possible First Trimester; IL-17/IL-23 Data Limited; INFLAMMATORY BOWEL DISEASE - Avoid IL-17 Agents in Crohn (May Worsen); Use Anti-TNF or Ustekinumab; MULTIPLE SCLEROSIS - Avoid Anti-TNF (Demyelination Risk); Use IL-17 or IL-23; MALIGNANCY HISTORY - Avoid Anti-TNF Active Malignancy; IL-17/IL-23 No Increased Risk; COMORBID PsA - IL-17 and IL-23 Preferred (Joint and Skin Efficacy); Upadacitinib (JAK) Approved PsA (Boxed Warning MACE; VTE; Malignancy Over 50) | `text` |  |  |  |

### Psoriasis Management — `dermatology_psoriasis_management_cf`

Screen: 1 page(s) · 3 section(s) · 17 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Psoriasis Management Visit | Disease Assessment and Severity | `pso_type` | Psoriasis Type | `select` |  |  |  |
| Psoriasis Management Visit | Disease Assessment and Severity | `pso_bsa` | Body Surface Area (BSA) Affected | `select` |  |  |  |
| Psoriasis Management Visit | Disease Assessment and Severity | `pso_pasi` | PASI Score (0-72) — Psoriasis Area and Severity Index | `text` |  |  |  |
| Psoriasis Management Visit | Disease Assessment and Severity | `pso_pga` | Physician's Global Assessment (PGA) | `select` |  |  |  |
| Psoriasis Management Visit | Disease Assessment and Severity | `pso_dlqi` | DLQI Score (Dermatology Life Quality Index, 0-30) | `number` |  |  |  |
| Psoriasis Management Visit | Disease Assessment and Severity | `pso_itch` | Pruritus (Itch) Severity | `select` |  |  |  |
| Psoriasis Management Visit | Disease Assessment and Severity | `pso_special_areas` | High-Impact Area Involvement | `select` |  |  |  |
| Psoriasis Management Visit | Psoriatic Arthritis and Comorbidities | `pso_psa_screen` | Psoriatic Arthritis (PsA) Screening | `select` |  |  |  |
| Psoriasis Management Visit | Psoriatic Arthritis and Comorbidities | `pso_metabolic` | Metabolic Comorbidities Screened | `select` |  |  |  |
| Psoriasis Management Visit | Psoriatic Arthritis and Comorbidities | `pso_depression` | Mental Health Impact Screened | `select` |  |  |  |
| Psoriasis Management Visit | Current Treatment and Plan | `pso_topical` | Topical Therapy | `select` |  |  |  |
| Psoriasis Management Visit | Current Treatment and Plan | `pso_phototherapy` | Phototherapy | `select` |  |  |  |
| Psoriasis Management Visit | Current Treatment and Plan | `pso_biologic` | Current Biologic Agent | `select` |  |  |  |
| Psoriasis Management Visit | Current Treatment and Plan | `pso_oral_systemic` | Oral Systemic Therapy | `select` |  |  |  |
| Psoriasis Management Visit | Current Treatment and Plan | `pso_treatment_response` | Treatment Response at This Visit | `select` |  |  |  |
| Psoriasis Management Visit | Current Treatment and Plan | `pso_followup` | Follow-Up Interval | `select` |  |  |  |
| Psoriasis Management Visit | Current Treatment and Plan | `pso_notes` | Psoriasis Management Notes and Patient Counseling (triggers, lifestyle modifications, sun protection) | `textarea` |  |  |  |

### Psoriasis Systemic — `dermatology_psoriasis_systemic_cf`

Screen: 1 page(s) · 2 section(s) · 10 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Moderate-to-Severe Plaque Psoriasis: Systemic and Biologic Therapy | Disease Assessment and Severity Classification | `psoriasis_severity` | Severity Classification | `select` |  |  |  |
| Moderate-to-Severe Plaque Psoriasis: Systemic and Biologic Therapy | Disease Assessment and Severity Classification | `psoriasis_indices` | Disease Severity Scores — PASI (Psoriasis Area and Severity Index: area + erythema/induration/scale weighted; max 72; 0-5 mild, 6-10 moderate, above 10 severe); BSA (Body Surface Area percent; palm of hand = 1%); PGA (Physician Global Assessment: 0 clear to 5 severe); DLQI (Dermatology Life Quality Index: 0-30; 11-20 very large effect on QoL); IGA 0/1 (Investigator Global Assessment clear or almost clear) is the regulatory endpoint for biologics; nail psoriasis NAPSI; document all indices at each visit and on treatment initiation | `text` |  |  |  |
| Moderate-to-Severe Plaque Psoriasis: Systemic and Biologic Therapy | Disease Assessment and Severity Classification | `psoriasis_comorbidities` | Psoriasis Comorbidities and Special Considerations | `select` |  |  |  |
| Moderate-to-Severe Plaque Psoriasis: Systemic and Biologic Therapy | Disease Assessment and Severity Classification | `psoriasis_tb_screen` | Pre-Biologic Infection Screening | `select` |  |  |  |
| Moderate-to-Severe Plaque Psoriasis: Systemic and Biologic Therapy | Systemic Therapy Selection | `psoriasis_il23` | IL-23 Inhibitors (Highest Efficacy for Skin) | `select` |  |  |  |
| Moderate-to-Severe Plaque Psoriasis: Systemic and Biologic Therapy | Systemic Therapy Selection | `psoriasis_il17` | IL-17 Inhibitors (Excellent Skin + Joint Efficacy) | `select` |  |  |  |
| Moderate-to-Severe Plaque Psoriasis: Systemic and Biologic Therapy | Systemic Therapy Selection | `psoriasis_tnf` | TNF Inhibitors (Long Track Record, Lower Cost) | `select` |  |  |  |
| Moderate-to-Severe Plaque Psoriasis: Systemic and Biologic Therapy | Systemic Therapy Selection | `psoriasis_conventional` | Conventional Systemic Agents and Oral Targeted Therapy | `select` |  |  |  |
| Moderate-to-Severe Plaque Psoriasis: Systemic and Biologic Therapy | Systemic Therapy Selection | `psoriasis_switching` | Treatment Failure and Switching Strategy | `select` |  |  |  |
| Moderate-to-Severe Plaque Psoriasis: Systemic and Biologic Therapy | Systemic Therapy Selection | `psoriasis_notes` | Psoriasis Systemic Treatment Notes and Dermatology/Rheumatology/Gastroenterology Coordination | `textarea` |  |  |  |

### Rosacea — `dermatology_rosacea_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Rosacea — Subtypes, Trigger Avoidance, Topical, and Systemic Management | Rosacea Subtypes, Pathogenesis, and Triggers | `ros_f1` | Rosacea Evaluation: EPIDEMIOLOGY (10 pct ADULTS; FAIR-SKINNED MOST COMMON; CELTIC NORTHERN EUROPEAN DESCENT; PEAK ONSET 30-60s; MORE SEVERE MEN PHYMATOUS; PATHOGENESIS (INNATE IMMUNE DYSFUNCTION; CATHELICIDIN LL-37 DYSREGULATION; DEMODEX FOLLICULORUM MITE COLONIZATION INCREASED; NEUROVASCULAR DYSFUNCTION; UV EXPOSURE; SUN DAMAGE VESSELS; ROSACEA SUBTYPES NRS CLASSIFICATION (ERYTHEMATOTELANGIECTATIC ETR: FLUSHING PERSISTENT ERYTHEMA TELANGIECTASIA; SENSITIVE SKIN STINGING; CENTROFACIAL; PAPULOPUSTULAR PPR: ACNE-LIKE PAPULES PUSTULES ON ERYTHEMATOUS BASE; CENTRAL FACE; DIFFERENTIATE ACNE: NO COMEDONES; PHYMATOUS: FIBROPLASIA SEBACEOUS HYPERPLASIA; RHINOPHYMA NOSE MOST COMMON; CHIN EARS FOREHEAD; W.C. FIELDS APPEARANCE; MORE COMMON MEN; OCULAR: BLEPHARITIS CONJUNCTIVITIS CHALAZION; 50 pct CONCURRENT SKIN DISEASE; CORNEAL INVOLVEMENT SEVERE; TRIGGERS (SUNLIGHT MOST COMMON; HEAT HOT DRINKS; COLD WIND; SPICY FOODS CAPSAICIN; ALCOHOL ESPECIALLY RED WINE; EMOTIONAL STRESS; EXERCISE; COSMETICS TOPICAL PRODUCTS; MEDICATIONS: NIACIN CALCIUM CHANNEL BLOCKERS AMIODARONE TOPICAL STEROIDS CHRONIC; MENOPAUSE HORMONAL; HOT SHOWERS SAUNAS; DIAGNOSIS CLINICAL: NO COMEDONES DISTINGUISHED FROM ACNE; CENTROFACIAL DISTRIBUTION; TELANGIECTAS; FLUSHING HISTORY; ASSESS TRIGGERS COMPREHENSIVELY) | `text` |  |  |  |
| Rosacea — Subtypes, Trigger Avoidance, Topical, and Systemic Management | Rosacea Subtypes, Pathogenesis, and Triggers | `ros_f2` | Treatment by Subtype Topical Systemic and Laser | `select` |  |  |  |

### Rosacea Management — `rosacea_management_cf`

Screen: 1 page(s) · 3 section(s) · 8 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Rosacea Management Visit | Patient & Rosacea Subtype | `patientId` | Patient | `typeahead` | Y |  |  |
| Rosacea Management Visit | Patient & Rosacea Subtype | `visitDate` | Visit Date | `date` | Y |  |  |
| Rosacea Management Visit | Patient & Rosacea Subtype | `provider` | Dermatologist | `typeahead` | Y |  |  |
| Rosacea Management Visit | Patient & Rosacea Subtype | `rosacea_subtype` | Rosacea Subtype (NRS Classification) | `select` | Y |  |  |
| Rosacea Management Visit | Patient & Rosacea Subtype | `cea` | Clinician Erythema Assessment (CEA) Score | `text` |  |  |  |
| Rosacea Management Visit | Triggers & Examination | `triggers` | Identified Triggers (Standardized Trigger Diary) | `textarea` | Y |  |  |
| Rosacea Management Visit | Triggers & Examination | `exam` | Skin Examination Findings | `textarea` | Y |  |  |
| Rosacea Management Visit | Treatment Plan | `plan` | Assessment & Treatment Plan | `textarea` | Y |  |  |

### Skin Cancer Eval — `dermatology_skin_cancer_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Skin Cancer Evaluation | Lesion Characterization | `lesion_type` | Lesion Type | `select` |  |  |  |
| Skin Cancer Evaluation | Lesion Characterization | `abcde` | ABCDE Criteria (Asymmetry, Border irregularity, Color variation, Diameter >6mm, Evolving) | `textarea` |  |  |  |
| Skin Cancer Evaluation | Lesion Characterization | `dermoscopy` | Dermoscopy Findings (atypical pigment network, regression, vascular pattern) | `text` |  |  |  |
| Skin Cancer Evaluation | Lesion Characterization | `location` | Lesion Location | `text` |  |  |  |
| Skin Cancer Evaluation | Lesion Characterization | `size` | Size (mm × mm) | `text` |  |  |  |
| Skin Cancer Evaluation | Biopsy and Management | `biopsy_type` | Biopsy Type | `select` |  |  |  |
| Skin Cancer Evaluation | Biopsy and Management | `pathology_result` | Pathology Result (if available — Breslow depth for melanoma) | `text` |  |  |  |
| Skin Cancer Evaluation | Biopsy and Management | `breslow_depth` | Breslow Depth (mm — prognosis and WLE margin determined by depth) | `number` |  |  |  |
| Skin Cancer Evaluation | Melanoma Staging (if melanoma) | `melanoma_stage` | Melanoma Stage (AJCC 8th) | `select` |  |  |  |
| Skin Cancer Evaluation | Melanoma Staging (if melanoma) | `slnb` | Sentinel lymph node biopsy (SLNB) indicated (Breslow ≥0.8mm or ulcerated ≥0.8mm) | `checkbox` |  |  |  |
| Skin Cancer Evaluation | Melanoma Staging (if melanoma) | `oncology_referral` | Medical oncology referral (stage III/IV) | `checkbox` |  |  |  |
| Skin Cancer Evaluation | Melanoma Staging (if melanoma) | `wle_margin` | WLE Margin Recommendation | `select` |  |  |  |

### Vitiligo Management — `vitiligo_management_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Vitiligo Management Visit | Patient & Disease Characteristics | `patientId` | Patient | `typeahead` | Y |  |  |
| Vitiligo Management Visit | Patient & Disease Characteristics | `visitDate` | Visit Date | `date` | Y |  |  |
| Vitiligo Management Visit | Patient & Disease Characteristics | `provider` | Dermatologist | `typeahead` | Y |  |  |
| Vitiligo Management Visit | Patient & Disease Characteristics | `vitiligoType` | Vitiligo Classification | `select` | Y |  |  |
| Vitiligo Management Visit | Patient & Disease Characteristics | `bsa` | Body Surface Area Affected (%) | `number` |  |  |  |
| Vitiligo Management Visit | Patient & Disease Characteristics | `vasi` | VASI Score (Vitiligo Area Scoring Index) | `text` |  |  |  |
| Vitiligo Management Visit | Disease Activity Assessment | `activity` | Disease Activity | `select` | Y |  |  |
| Vitiligo Management Visit | Disease Activity Assessment | `triggersCoexist` | Triggers, Koebner & Comorbidities | `textarea` | Y |  |  |
| Vitiligo Management Visit | Disease Activity Assessment | `woodsLamp` | Wood Lamp Examination | `textarea` |  |  |  |
| Vitiligo Management Visit | Treatment Plan | `topicalTherapy` | Topical Therapy | `textarea` | Y |  |  |
| Vitiligo Management Visit | Treatment Plan | `phototherapy` | Phototherapy Plan | `textarea` | Y |  |  |
| Vitiligo Management Visit | Treatment Plan | `plan` | Assessment & Plan | `textarea` | Y |  |  |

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

### Prior Auth Request — `prior_authorization_request_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Prior Authorization Request | Request Details | `auth_type` | Authorization Type | `select` |  |  |  |
| Prior Authorization Request | Request Details | `urgency` | Urgency | `select` |  |  |  |
| Prior Authorization Request | Request Details | `item_requested` | Medication / Procedure / Service Requested | `text` |  |  |  |
| Prior Authorization Request | Request Details | `icd10_code` | ICD-10 Diagnosis Code(s) | `text` |  |  |  |
| Prior Authorization Request | Request Details | `cpt_hcpcs_code` | CPT / HCPCS Code(s) | `text` |  |  |  |
| Prior Authorization Request | Request Details | `quantity_requested` | Quantity / Duration Requested | `text` |  |  |  |
| Prior Authorization Request | Clinical Justification | `clinical_indication` | Clinical Indication | `textarea` |  |  |  |
| Prior Authorization Request | Clinical Justification | `step_therapy_failed` | Step Therapy / First-Line Alternatives Tried and Failed | `textarea` |  |  |  |
| Prior Authorization Request | Clinical Justification | `supporting_evidence` | Supporting Clinical Evidence / Guidelines | `textarea` |  |  |  |
| Prior Authorization Request | Status Tracking | `submission_date` | Submission Date | `date` |  |  |  |
| Prior Authorization Request | Status Tracking | `status` | Authorization Status | `select` |  |  |  |
| Prior Authorization Request | Status Tracking | `auth_number` | Authorization Number (if approved) | `text` |  |  |  |
| Prior Authorization Request | Status Tracking | `valid_from` | Valid From | `date` |  |  |  |
| Prior Authorization Request | Status Tracking | `valid_through` | Valid Through | `date` |  |  |  |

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
