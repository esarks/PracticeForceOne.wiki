# CF Tracking — Field-Level Detail (part 27 of 40)

Companion to [PracticeForceOneCFTracking](PracticeForceOneCFTracking). Domains in this part: **Dermatology**, **Geriatrics**, **Urology**, **Specialty**.

Every field of every published CF definition in these domains, exactly as the runtime renders it (read live from `/api/form-configurations`). `bind` is the write target when the definition overrides the field id.

## Dermatology

### Atopic Dermatitis — `dermatology_atopic_dermatitis_cf`

Screen: 1 page(s) · 3 section(s) · 5 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Atopic Dermatitis: Severity Assessment, Barrier Repair, Biologics, and JAK Inhibitor Therapy | Atopic Dermatitis Diagnosis: Hanifin-Rajka Criteria, EASI IGA Severity, and Trigger Assessment | `ad_class` | Atopic Dermatitis Diagnosis and Severity: Hanifin-Rajka Criteria: Major 3 of 4: Pruritus; Typical Morphology and Distribution; Flexural Lichenification Adults; Facial and Extensor Infants; Chronic Relapsing Dermatitis; Personal or Family History Atopy; Minor: Many Including Xerosis Ichthyosis Keratoconus Food Intolerance IgE Elevation; UK Working Party Criteria Simpler: Pruritus Plus 3 of: Rash Flexural History; Current Flexural Rash; Dry Skin General; Personal Atopy History; Age Onset Below 2; Severity Scores: IGA Investigator Global Assessment 0-4: Clear IGA0; Almost Clear IGA1; Mild IGA2; Moderate IGA3; Severe IGA4; EASI Eczema Area and Severity Index 0-72: Area Percent 6 Regions; Severity Erythema Edema Excoriation Lichenification 0-3; Clinical Threshold: Moderate IGA3 or EASI Above 16 Most Biologic Trials; NRS Pruritus 0-10; DLQI Quality of Life; POEM Patient Oriented Eczema Measure; Morphology: Acute: Vesicular Weeping Crusted; Subacute: Papular Scaling; Chronic: Lichenification Hyperpigmentation; Distribution: Infants: Face Scalp Extensor; Children: Antecubital Popliteal Neck; Adults: Flexural Hand Eyelid Neck; Triggers: Irritants Soap Detergent Water; Allergens Dust Mite Pet Pollen; Infection S Aureus Colonization 90%; Temperature Extremes; Stress; Food IgE-Mediated Young Children Milk Egg Peanut Wheat; Filaggrin FLG Loss-of-Function Mutation Skin Barrier Genetics European; Th2 Immune Pathway IL-4 IL-13 IL-31 Key Cytokines; IgE Elevation Often Correlated Severity; Patch Testing Contact Sensitization | `select` |  |  |  |
| Atopic Dermatitis: Severity Assessment, Barrier Repair, Biologics, and JAK Inhibitor Therapy | Atopic Dermatitis Diagnosis: Hanifin-Rajka Criteria, EASI IGA Severity, and Trigger Assessment | `ad_workup` | Atopic Dermatitis Workup and Pre-Systemic Assessment | `text` |  |  |  |
| Atopic Dermatitis: Severity Assessment, Barrier Repair, Biologics, and JAK Inhibitor Therapy | AD Treatment: Emollients, Topical Steroids, Dupilumab, Tralokinumab, and JAK Inhibitors | `ad_treatment` | Atopic Dermatitis Treatment: Basic Skincare: Emollients Moisturizers Core Every Day Apply After Bath; Ceramide-Containing Moisturizers Barrier Repair; Gentle Soap-Free Cleanser; Avoid Irritants Fragrance; Wet Wrap Therapy Severe Acute; Trigger Identification Avoidance; Topical Therapy: TCS Topical Corticosteroids Mainstay Flares: Low-Potency Hydrocortisone 1-2.5% Face Thin Skin; Mid-Potency Triamcinolone 0.1%; High-Potency Clobetasol 0.05% Thick Skin Short-Term; Skin Atrophy Risk Face Folds; Topical Calcineurin Inhibitors TCI: Tacrolimus 0.03% 0.1% Pimecrolimus 1%; Face Eyelids Skin Folds; Steroid-Sparing Non-Atrophogenic; Black Box Malignancy Theoretical Outdated; Crisaborole Eucrisa PDE4 Inhibitor 2% Non-Steroidal Mild Moderate; Ruxolitinib Opzelura JAK1/2 Cream 1.5% Mild-Moderate 12+ Years Topical; Biologics Moderate-Severe: Dupilumab Dupixent IL-4 IL-13 Receptor Alpha Dual Block: 600mg Load Then 300mg Q2W Adult; 200mg or 300mg Q4W Weight-Based Pediatric; SOLO LIBERTY CHRONOS Trials; IGA 0-1 Response 36-38%; EASI-75 Composite 51%; Injection Site Reaction; Conjunctivitis 10-20% Dupilumab; Ocular Lubrication Tacrolimus Drops; Tralokinumab Adbry Anti-IL-13 300mg Q2W Load Then Q2W Q4W FDA 2021; ECZTRA1 ECZTRA2; Lebrikizumab Ebglyss IL-13 ADH-502; Q2W Then Q4W EU FDA 2023; Nemolizumab IL-31 Anti-Pruritus Emerging; JAK Inhibitors Oral Moderate-Severe: Abrocitinib Cibinqo JAK1 100-200mg QD FDA 2022; Upadacitinib Rinvoq JAK1 15-30mg QD FDA 2022; Both Faster Onset vs Dupilumab; SE Zoster Thrombocytopenia Lipids VTE CV Boxed Warning; Baricitinib JAK1/2 4mg QD EU Approved; Traditional: Cyclosporine 3-5mg/kg/day Short-Term 3-6 Months BP Renal; Phototherapy NB-UVB 3x Weekly; MTX Azathioprine Second-Line | `select` |  |  |  |
| Atopic Dermatitis: Severity Assessment, Barrier Repair, Biologics, and JAK Inhibitor Therapy | AD Treatment: Emollients, Topical Steroids, Dupilumab, Tralokinumab, and JAK Inhibitors | `ad_notes_detail` | Atopic Dermatitis Management Plan and Notes: IGA and EASI Score, BSA Affected, Pruritus NRS, DLQI, Trigger Identified Dust Mite Pet Food, S Aureus Infection Superimposed, Eczema Herpeticum History, Emollient Used Daily, TCS Potency Plan, TCI Tacrolimus Pimecrolimus Use, Crisaborole Plan, Dupilumab Tralokinumab Choice, Conjunctivitis Management, JAK Inhibitor Consideration Abrocitinib Upadacitinib, Cyclosporine Short-Course, Coordination Notes | `textarea` |  |  |  |
| Atopic Dermatitis: Severity Assessment, Barrier Repair, Biologics, and JAK Inhibitor Therapy | Atopic Dermatitis Management Notes | `ad_mgmt_notes` | Atopic Dermatitis Management Notes and Dermatology Eczema Specialist/Allergy-Immunology Patch Testing Food Allergy IgE/Ophthalmology Dupilumab Conjunctivitis Keratoconus/Pediatrics Young Child Eczema Management/Pharmacy Dupilumab REMS JAK Inhibitor Monitoring/Infectious Disease Eczema Herpeticum Recurrence Prevention/Nutrition Food Allergy Young Children/Psychology Sleep Anxiety/Nursing Patient Education Skincare Routine/Coordination Notes | `textarea` |  |  |  |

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

### Falls Risk Assessment — `geriatrics_falls_risk_cf`

Screen: 1 page(s) · 3 section(s) · 15 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Falls Risk Assessment and Prevention | Fall History | `falls_in_past_year` | Falls in the Past 12 Months | `select` |  |  |  |
| Falls Risk Assessment and Prevention | Fall History | `falls_near_miss` | Near Misses or Unsteadiness | `select` |  |  |  |
| Falls Risk Assessment and Prevention | Fall History | `falls_injury` | Injury from Most Recent Fall | `select` |  |  |  |
| Falls Risk Assessment and Prevention | Fall History | `falls_circumstances` | Fall Circumstances (tripping on object, reaching overhead, at night, from standing, positional) | `textarea` |  |  |  |
| Falls Risk Assessment and Prevention | Functional Assessment Tools | `falls_tug_result` | Timed Up and Go (TUG) Test Result | `select` |  |  |  |
| Falls Risk Assessment and Prevention | Functional Assessment Tools | `falls_gait_observation` | Gait Observation | `select` |  |  |  |
| Falls Risk Assessment and Prevention | Functional Assessment Tools | `falls_4stage_balance` | 4-Stage Balance Test Result | `select` |  |  |  |
| Falls Risk Assessment and Prevention | Functional Assessment Tools | `falls_orthostatic` | Orthostatic Hypotension Assessment | `select` |  |  |  |
| Falls Risk Assessment and Prevention | Modifiable Risk Factors | `falls_polypharmacy` | Polypharmacy and High-Risk Medications | `select` |  |  |  |
| Falls Risk Assessment and Prevention | Modifiable Risk Factors | `falls_vision` | Vision Status | `select` |  |  |  |
| Falls Risk Assessment and Prevention | Modifiable Risk Factors | `falls_vitamin_d` | Vitamin D Status | `select` |  |  |  |
| Falls Risk Assessment and Prevention | Modifiable Risk Factors | `falls_footwear` | Footwear Assessment | `select` |  |  |  |
| Falls Risk Assessment and Prevention | Modifiable Risk Factors | `falls_home_safety` | Home Safety Evaluation | `select` |  |  |  |
| Falls Risk Assessment and Prevention | Modifiable Risk Factors | `falls_physical_therapy` | Physical Therapy / Exercise Program | `select` |  |  |  |
| Falls Risk Assessment and Prevention | Modifiable Risk Factors | `falls_notes` | Falls Risk Assessment Notes and Individualized Prevention Plan | `textarea` |  |  |  |

### Falls and Osteoporosis — `geriatrics_falls_osteoporosis_cf`

Screen: 1 page(s) · 3 section(s) · 11 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Falls Prevention and Osteoporosis Management in Older Adults | Falls Risk Assessment | `falls_history` | Fall History and Risk Stratification | `select` |  |  |  |
| Falls Prevention and Osteoporosis Management in Older Adults | Falls Risk Assessment | `falls_medications` | High-Fall-Risk Medications (Beers Criteria) | `select` |  |  |  |
| Falls Prevention and Osteoporosis Management in Older Adults | Falls Risk Assessment | `falls_physical` | Physical Function Assessment — TUG (Timed Up and Go): have patient rise from chair, walk 3 meters, return, sit; above 12s: high fall risk; above 20s: needs full assistance; 30-Second Chair Stand Test (CST): number of stands from chair without arms in 30s; below age-norm: impaired lower extremity strength; Berg Balance Scale (14 items, 0-56; below 45 = fall risk); gait speed (4-meter walk test; below 0.8 m/s = slow); grip strength (handheld dynamometer; below 27 kg men, 16 kg women: probable sarcopenia by EWGSOP2) | `text` |  |  |  |
| Falls Prevention and Osteoporosis Management in Older Adults | Osteoporosis Diagnosis and Treatment Decision | `osteoporosis_dexa` | DXA Findings and T-Score Classification | `select` |  |  |  |
| Falls Prevention and Osteoporosis Management in Older Adults | Osteoporosis Diagnosis and Treatment Decision | `osteoporosis_frax` | FRAX Score and Secondary Causes — FRAX 10-year probability of major osteoporotic fracture (MOF) and hip fracture; at or above 20% MOF or at or above 3% hip: treatment threshold; secondary causes: hyperparathyroidism (PTH, calcium); hyperthyroidism (TSH); vitamin D deficiency (25-OH-D); MGUS/myeloma (SPEP); celiac disease (tTG-IgA; malabsorption); Cushings (24h urine cortisol if suspected); hypogonadism (testosterone/estradiol); inflammatory disease on steroids; medications: chronic GCS, anticonvulsants (enzyme-inducing), heparin, aromatase inhibitors, GnRH agonists, PPIs (weak association) | `text` |  |  |  |
| Falls Prevention and Osteoporosis Management in Older Adults | Osteoporosis Diagnosis and Treatment Decision | `osteoporosis_labs` | Bone Turnover Markers (BTM) — CTX-1 (C-terminal telopeptide of type I collagen): resorption marker; P1NP (procollagen type 1 N-terminal propeptide): formation marker; baseline before therapy; BTMs guide treatment response and adherence monitoring; on bisphosphonates: CTX falls 50-80% within 3-6 months (confirm adherence/absorption if not); on teriparatide: P1NP rises within 1-3 months | `text` |  |  |  |
| Falls Prevention and Osteoporosis Management in Older Adults | Pharmacotherapy for Osteoporosis | `osteoporosis_bisphosphonate` | Bisphosphonates (First-Line Antiresorptive) | `select` |  |  |  |
| Falls Prevention and Osteoporosis Management in Older Adults | Pharmacotherapy for Osteoporosis | `osteoporosis_denosumab` | Denosumab (Prolia) — Anti-RANKL | `select` |  |  |  |
| Falls Prevention and Osteoporosis Management in Older Adults | Pharmacotherapy for Osteoporosis | `osteoporosis_anabolic` | Anabolic Therapy for Very High-Risk Osteoporosis | `select` |  |  |  |
| Falls Prevention and Osteoporosis Management in Older Adults | Pharmacotherapy for Osteoporosis | `osteoporosis_holiday` | Bisphosphonate Drug Holiday | `select` |  |  |  |
| Falls Prevention and Osteoporosis Management in Older Adults | Pharmacotherapy for Osteoporosis | `osteoporosis_notes` | Falls and Osteoporosis Notes and Geriatrics/Physical Therapy/Endocrinology/Orthopedics Coordination | `textarea` |  |  |  |

### Frailty and Falls — `geriatrics_frailty_falls_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Frailty and Falls Prevention — Assessment, Polypharmacy, and Multidisciplinary Intervention | Frailty Assessment, Sarcopenia, and Falls Risk | `frail_f1` | Frailty Falls Evaluation: FRAILTY DEFINITION (VULNERABILITY PHYSIOLOGIC STRESSORS; REDUCED RESERVE CAPACITY; DISABILITY HOSPITALIZATION DEATH RISK; DISTINCT FROM DISABILITY COMORBIDITY THOUGH OVERLAP; FRIED PHENOTYPE CRITERIA (1 WEIGHT LOSS UNINTENTIONAL OVER 10 LBS YEAR; 2 EXHAUSTION SELF-REPORT; 3 WEAKNESS GRIP STRENGTH BY SEX BMI; 4 SLOWNESS GAIT SPEED UNDER 0.8 m/s; 5 LOW PHYSICAL ACTIVITY; PRE-FRAIL 1-2 CRITERIA; FRAIL 3 OR MORE CRITERIA; FRAILTY INDEX (ACCUMULATION DEFICITS; OVER 36 DEFICITS POSSIBLE; RATIO DEFICITS TO TOTAL; OVER 0.25 FRAIL; MORE COMPREHENSIVE; SARCOPENIA (MUSCLE MASS STRENGTH FUNCTION; SARCOPENIA CRITERIA EWGSOP2: LOW GRIP STRENGTH PRIMARY; PLUS LOW MUSCLE MASS; PLUS IMPAIRED PHYSICAL PERFORMANCE; DEXA SCAN MUSCLE MASS; BIA BIOIMPEDANCE; CT CROSS-SECTIONAL; SHORT PHYSICAL PERFORMANCE BATTERY SPPB: UNDER 9 ABNORMAL; CAUSES SARCOPENIA: AGING ATROPHY; DISUSE INACTIVITY; MALNUTRITION PROTEIN; INFLAMMATION CACHEXIA; FALLS EPIDEMIOLOGY (30 pct ADULTS OVER 65 FALL ANNUALLY; 50 pct OVER 80; LEADING CAUSE INJURY DEATH OLDER ADULTS; HIP FRACTURE 1-YEAR MORTALITY 20-30 pct; INTRINSIC RISK FACTORS: AGE WEAKNESS GAIT BALANCE; VISION COGNITIVE IMPAIRMENT; MEDICATIONS; EXTRINSIC: HOME HAZARDS LIGHTING; FUNCTIONAL ASSESSMENT (ACTIVITIES DAILY LIVING ADL; INSTRUMENTAL ADL IADL; WALKING AID USE; GAIT SPEED TIMED UP GO TUG; TINETTI BALANCE GAIT TOOL; 30-SECOND CHAIR STAND; FUNCTIONAL REACH; ORTHOSTATIC VITAL SIGNS) | `text` |  |  |  |
| Frailty and Falls Prevention — Assessment, Polypharmacy, and Multidisciplinary Intervention | Frailty Assessment, Sarcopenia, and Falls Risk | `frail_f2` | Comprehensive Geriatric Assessment and Polypharmacy | `select` |  |  |  |

### Frailty and Polypharmacy — `geriatrics_frailty_polypharmacy_cf`

Screen: 1 page(s) · 1 section(s) · 2 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Geriatric Assessment | Frailty Falls and Polypharmacy | `ger_f1` | FRAILTY (Fried): Weight Loss; Exhaustion; Low Activity; Slowness; Weakness; Frail 3+; Pre-Frail 1-2; FALLS (STEADI): Screen All Over 65; RISK: Prior Falls; Sedatives; Orthostatic HTN; Vision Problems; INTERVENTION: Vit D 800-1000 IU; Balance Exercise Tai Chi; Home Safety; Review Meds; DELIRIUM (CAM): Acute Onset + Inattention + Disorganized Thinking or Altered Consciousness; Non-Pharm First; Remove Offenders; Haloperidol 0.5-1 mg Only Severe; MoCA Cognitive Screen; MCI Under 26; Dementia Under 18 | `text` |  |  |  |
| Geriatric Assessment | Frailty Falls and Polypharmacy | `ger_f2` | Beers Criteria and Deprescribing | `select` |  |  |  |

### Geriatric Assessment — `geriatric_assessment_cf`

Screen: 1 page(s) · 4 section(s) · 20 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Comprehensive Geriatric Assessment | Functional Status | `adl_score` | ADL Score (Katz, 0-6; 6=independent) | `number` |  |  |  |
| Comprehensive Geriatric Assessment | Functional Status | `iadl_score` | IADL Score (Lawton, 0-8; 8=independent) | `number` |  |  |  |
| Comprehensive Geriatric Assessment | Functional Status | `tug_seconds` | Timed Up and Go (seconds) | `number` |  |  |  |
| Comprehensive Geriatric Assessment | Functional Status | `falls_past_year` | Falls in Past 12 Months | `number` |  |  |  |
| Comprehensive Geriatric Assessment | Functional Status | `gait_aid` | Assistive Device | `select` |  |  |  |
| Comprehensive Geriatric Assessment | Cognition and Mood | `moca_mmse` | MoCA or MMSE Score | `number` |  |  |  |
| Comprehensive Geriatric Assessment | Cognition and Mood | `cognitive_screen` | Tool Used | `select` |  |  |  |
| Comprehensive Geriatric Assessment | Cognition and Mood | `delirium_history` | Prior episodes of delirium | `checkbox` |  |  |  |
| Comprehensive Geriatric Assessment | Cognition and Mood | `gds_score` | GDS-15 Depression Score | `number` |  |  |  |
| Comprehensive Geriatric Assessment | Cognition and Mood | `depression_positive` | Depression screen positive (GDS ≥6 / PHQ-9 ≥10) | `checkbox` |  |  |  |
| Comprehensive Geriatric Assessment | Geriatric Syndromes | `frailty_score` | Frailty (Clinical Frailty Scale) | `select` |  |  |  |
| Comprehensive Geriatric Assessment | Geriatric Syndromes | `polypharmacy` | Polypharmacy (≥5 medications) | `checkbox` |  |  |  |
| Comprehensive Geriatric Assessment | Geriatric Syndromes | `beer_criteria_meds` | Beer Criteria medications present (requires review) | `checkbox` |  |  |  |
| Comprehensive Geriatric Assessment | Geriatric Syndromes | `malnutrition_risk` | Malnutrition risk (MNA-SF <12 or unintentional weight loss) | `checkbox` |  |  |  |
| Comprehensive Geriatric Assessment | Geriatric Syndromes | `incontinence` | Urinary incontinence | `checkbox` |  |  |  |
| Comprehensive Geriatric Assessment | Geriatric Syndromes | `social_isolation` | Social isolation / loneliness identified | `checkbox` |  |  |  |
| Comprehensive Geriatric Assessment | Care Planning | `advance_directive` | Advance directive on file | `checkbox` |  |  |  |
| Comprehensive Geriatric Assessment | Care Planning | `hcp_designated` | Healthcare proxy / power of attorney designated | `checkbox` |  |  |  |
| Comprehensive Geriatric Assessment | Care Planning | `caregiver_burden` | Caregiver burden assessed | `checkbox` |  |  |  |
| Comprehensive Geriatric Assessment | Care Planning | `notes` | Assessment and Plan | `textarea` |  |  |  |

### Geriatric Frailty Assessment — `geriatric_frailty_cf`

Screen: 1 page(s) · 3 section(s) · 13 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Geriatric Frailty Assessment Visit | Patient & Frailty Screening | `patientId` | Patient | `typeahead` | Y |  |  |
| Geriatric Frailty Assessment Visit | Patient & Frailty Screening | `visitDate` | Visit Date | `date` | Y |  |  |
| Geriatric Frailty Assessment Visit | Patient & Frailty Screening | `provider` | Geriatrician / PCP | `typeahead` | Y |  |  |
| Geriatric Frailty Assessment Visit | Patient & Frailty Screening | `frailtyScore` | Clinical Frailty Scale (CFS) | `select` | Y |  |  |
| Geriatric Frailty Assessment Visit | Patient & Frailty Screening | `friedCriteria` | Fried Frailty Phenotype (Frailty Criteria Met) | `select` | Y |  |  |
| Geriatric Frailty Assessment Visit | Functional Assessment | `tug` | Timed Up and Go (TUG) Test (seconds; > 12s = fall risk) | `number` |  |  |  |
| Geriatric Frailty Assessment Visit | Functional Assessment | `gripStrength` | Grip Strength (kg; < 27 male / < 16 female = weakness) | `number` |  |  |  |
| Geriatric Frailty Assessment Visit | Functional Assessment | `gaitSpeed` | Gait Speed (m/s; < 0.8 = frailty criteria) | `number` |  |  |  |
| Geriatric Frailty Assessment Visit | Functional Assessment | `moca` | MoCA (Cognitive Screen; < 26 = abnormal) | `number` |  |  |  |
| Geriatric Frailty Assessment Visit | Functional Assessment | `phq` | PHQ-9 (Depression Screen) | `number` |  |  |  |
| Geriatric Frailty Assessment Visit | Functional Assessment | `functionalAssessment` | Comprehensive Functional Assessment | `textarea` | Y |  |  |
| Geriatric Frailty Assessment Visit | Functional Assessment | `beersCriteria` | Beers Criteria / Polypharmacy Review | `textarea` | Y |  |  |
| Geriatric Frailty Assessment Visit | Frailty Management Plan | `plan` | Assessment & Frailty Intervention Plan | `textarea` | Y |  |  |

### Lewy Body Dementia — `geriatrics_lewy_body_dementia_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| DLB/LBD — Diagnosis, Core Features, Biomarkers, Treatment, and Safety Alerts | DLB McKeith 2017 Criteria and Biomarkers | `dlb_overview` | McKeith 2017 Core Features (Fluctuation, Visual Hallucinations, REM Sleep Behavior Disorder, Parkinsonism), Supportive/Indicative Biomarkers, and Lewy Body Pathology (DEMENTIA WITH LEWY BODIES (DLB): EPIDEMIOLOGY: 2ND MOST COMMON NEURODEGENERATIVE DEMENTIA (after AD); 10-15% of dementia; often unrecognized/misdiagnosed as AD; MALE PREDOMINANCE; NEUROPATHOLOGY: ALPHA-SYNUCLEIN AGGREGATES (LEWY BODIES + LEWY NEURITES): BRAINSTEM (substantia nigra; locus ceruleus; dorsal vagal nucleus); LIMBIC (amygdala; entorhinal); NEOCORTEX; LEWY BODY DISEASE SPECTRUM: PD; PD DEMENTIA (PDD); DLB; DLB vs. PDD: TEMPORAL RULE: DLB = dementia BEFORE or within 1 year of parkinsonism; PDD = parkinsonism >1 year before dementia; McKEITH 2017 CRITERIA (McKeith et al. Neurology 2017): ESSENTIAL: PROGRESSIVE COGNITIVE DECLINE sufficient to interfere with function; CORE FEATURES (4): 1) FLUCTUATING COGNITION: pronounced variation in attention + alertness; episodes of confusion alternating with lucidity; MINUTES TO HOURS fluctuations; 2) RECURRENT VISUAL HALLUCINATIONS: WELL-FORMED; DETAILED; USUALLY PEOPLE OR ANIMALS; early and persistent; 3) REM SLEEP BEHAVIOR DISORDER (RBD): acting out dreams; speaking; hitting during REM sleep; often PRECEDES cognitive decline by years; confirmed by polysomnography OR history; 4) SPONTANEOUS PARKINSONISM: bradykinesia; tremor; rigidity; onset AFTER cognitive symptoms (vs. PDD); PROBABLE DLB: 2+ CORE FEATURES; OR 1 CORE + 1 INDICATIVE BIOMARKER; POSSIBLE DLB: 1 CORE FEATURE; OR 1+ INDICATIVE BIOMARKER without core features; INDICATIVE BIOMARKERS: DaTSCAN (123-I-ioflupane SPECT): REDUCED DOPAMINE TRANSPORTER in CAUDATE + PUTAMEN; most sensitive biomarker; FDA 2011; MYOCARDIAL 123-I-MIBG SCINTIGRAPHY: reduced cardiac sympathetic innervation; not widely available US; PSG-CONFIRMED RBD; SUPPORTIVE BIOMARKERS: CT/MRI: RELATIVE PRESERVATION of MEDIAL TEMPORAL LOBE (vs. AD); EEG: posterior SLOW WAVES; temporal theta; METABOLIC: PET FDG: POSTERIOR OCCIPITAL HYPOMETABOLISM; supporting biomarker; amyloid PET: often positive (AD co-pathology common); ALPHA-SYNUCLEIN SEED AMPLIFICATION ASSAY (SAA): CSF; skin biopsy; olfactory mucosa; emerging; BIOFLUID: CSF ALPHA-SYNUCLEIN AGGREGATION; phospho-tau 181 and other AD markers (co-pathology) | `text` |  |  |  |
| DLB/LBD — Diagnosis, Core Features, Biomarkers, Treatment, and Safety Alerts | DLB McKeith 2017 Criteria and Biomarkers | `dlb_vs_ad` | DLB vs. AD Clinical Differentiation, DLB vs. PD Dementia 1-Year Rule, and DLB Cognitive Profile (Posterior Cortical Dysfunction) | `select` |  |  |  |
| DLB/LBD — Diagnosis, Core Features, Biomarkers, Treatment, and Safety Alerts | DLB Treatment and Safety Alerts | `dlb_medications` | Rivastigmine (EXPRESS Trial DLB), Memantine, Carbidopa-Levodopa for DLB Parkinsonism, and NEUROLEPTIC SENSITIVITY WARNING (DLBW-1: ANTIPSYCHOTIC CONTRAINDICATED) (DLB PHARMACOLOGICAL TREATMENT: CHOLINESTERASE INHIBITORS: RIVASTIGMINE: EXPRESS TRIAL (McKeith et al.): rivastigmine vs. placebo in DLB; significant improvement in attention + speed; ADL benefit; RECOMMENDED FIRST-LINE for DLB; DOSE: oral 1.5 mg BID titrate to 6 mg BID; PATCH: 4.6 mg/24h to 9.5 mg/24h; CHOLINERGIC SIDE EFFECTS: nausea; vomiting; diarrhea; DONEPEZIL: benefit in DLB (benefit in PDD Aricept study); 5-10 mg/day; GALANTAMINE: limited DLB-specific data; MEMANTINE: add-on in moderate-severe DLB (limited DLB-specific RCT data); 10 mg BID; generally well tolerated; PARKINSONISM TREATMENT: L-DOPA (CARBIDOPA-LEVODOPA): USE LOWEST EFFECTIVE DOSE; START LOW TITRATE SLOW; response often less robust than PD; risk of WORSENING PSYCHOSIS or CONFUSION; START: 25/100 mg TID with food; DOPAMINE AGONISTS: AVOID (higher risk confusion + hallucinations than L-dopa); MONOAMINE OXIDASE B (MAO-B) INHIBITORS: limited data; potential serotonin syndrome risk with antidepressants; RBD TREATMENT: CLONAZEPAM 0.25-0.5 mg at bedtime (most commonly used); MELATONIN 3-12 mg at bedtime (preferred in older patients; safer); ORTHOSTATIC HYPOTENSION: NON-PHARMACOLOGICAL: slow position change; compression stockings; head-of-bed elevation; FLUDROCORTISONE 0.1-0.2 mg/day; MIDODRINE (alpha-1 agonist; avoid supine hypertension); DROXIDOPA (Northera); VISUAL HALLUCINATIONS: REDUCE ANTICHOLINERGICS; OPTIMIZE SLEEP; REASSURANCE if non-threatening; cholinesterase inhibitor; QUETIAPINE (low dose; off-label; not evidence-based; use with EXTREME CAUTION); PIMAVANSERIN (Nuplazid): 5HT-2A inverse agonist; FDA for PD psychosis (data in DLB limited); DEPRESSION: SSRIs generally safe; tricyclics and paroxetine AVOID (anticholinergic); ANXIETY: SSRIs; benzodiazepines with caution | `text` |  |  |  |
| DLB/LBD — Diagnosis, Core Features, Biomarkers, Treatment, and Safety Alerts | DLB Treatment and Safety Alerts | `neuroleptic_warning` | NEUROLEPTIC SENSITIVITY REACTION: Antipsychotic Contraindication in DLB, Severe Reactions (Rigidity, Decreased LOC, Autonomic Instability), and Recommended Safe vs. Unsafe Agents | `select` |  |  |  |

### Medication Review — `medication_review_geriatric_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Geriatric Medication Review | Medication Burden | `total_medications` | Total Number of Medications | `number` |  |  |  |
| Geriatric Medication Review | Medication Burden | `polypharmacy` | Polypharmacy (≥5 medications) | `checkbox` |  |  |  |
| Geriatric Medication Review | Medication Burden | `hyperpolypharmacy` | Hyperpolypharmacy (≥10 medications) | `checkbox` |  |  |  |
| Geriatric Medication Review | Potentially Inappropriate Medications (Beers Criteria) | `antihistamine_1st_gen` | 1st-gen antihistamines (diphenhydramine, hydroxyzine) | `checkbox` |  |  |  |
| Geriatric Medication Review | Potentially Inappropriate Medications (Beers Criteria) | `benzodiazepine` | Benzodiazepines (all types) | `checkbox` |  |  |  |
| Geriatric Medication Review | Potentially Inappropriate Medications (Beers Criteria) | `z_drugs` | Non-BZD hypnotics (zolpidem, eszopiclone) | `checkbox` |  |  |  |
| Geriatric Medication Review | Potentially Inappropriate Medications (Beers Criteria) | `anticholinergic` | Anticholinergics (bladder relaxants, TCAs, antipsychotics) | `checkbox` |  |  |  |
| Geriatric Medication Review | Potentially Inappropriate Medications (Beers Criteria) | `antipsychotic` | Antipsychotics for behavioral symptoms in dementia | `checkbox` |  |  |  |
| Geriatric Medication Review | Potentially Inappropriate Medications (Beers Criteria) | `nsaids_chronic` | Chronic NSAIDs (GI/renal risk) | `checkbox` |  |  |  |
| Geriatric Medication Review | Potentially Inappropriate Medications (Beers Criteria) | `sulfonylureas` | Sulfonylureas (hypoglycemia risk: glibenclamide/chlorpropamide) | `checkbox` |  |  |  |
| Geriatric Medication Review | Potentially Inappropriate Medications (Beers Criteria) | `muscle_relaxants` | Muscle relaxants (cyclobenzaprine, methocarbamol) | `checkbox` |  |  |  |
| Geriatric Medication Review | Deprescribing Actions | `meds_discontinued` | Medications Discontinued / Dose-Reduced This Visit | `textarea` |  |  |  |
| Geriatric Medication Review | Deprescribing Actions | `patient_agreement` | Patient / caregiver agreement obtained for medication changes | `checkbox` |  |  |  |
| Geriatric Medication Review | Deprescribing Actions | `notes` | Plan and Follow-up | `textarea` |  |  |  |

### Memory Clinic — `geriatrics_memory_clinic_cf`

Screen: 1 page(s) · 3 section(s) · 10 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Memory Clinic — Cognitive Impairment Evaluation | Cognitive History | `onset` | Cognitive Decline Onset | `select` |  |  |  |
| Memory Clinic — Cognitive Impairment Evaluation | Cognitive History | `informant_report` | Informant Report (caregiver description: which domains affected first, functional impact at home) | `textarea` |  |  |  |
| Memory Clinic — Cognitive Impairment Evaluation | Cognitive History | `reversible_causes_checked` | Reversible causes evaluated (thyroid, B12, folate, RPR, CBC, metabolic panel, head imaging — DEMENTIAS mnemonic) | `checkbox` |  |  |  |
| Memory Clinic — Cognitive Impairment Evaluation | Cognitive Testing | `moca_total` | MoCA Total Score | `number` |  |  |  |
| Memory Clinic — Cognitive Impairment Evaluation | Cognitive Testing | `moca_domains` | MoCA Domain Breakdown (visuospatial, naming, memory, attention, language, abstraction, orientation) | `textarea` |  |  |  |
| Memory Clinic — Cognitive Impairment Evaluation | Cognitive Testing | `clock_draw` | Clock Drawing Test | `select` |  |  |  |
| Memory Clinic — Cognitive Impairment Evaluation | Cognitive Testing | `trails_b` | Trails B Time in Seconds (>180s = significant executive impairment; >300s = stop if unable to complete) | `text` |  |  |  |
| Memory Clinic — Cognitive Impairment Evaluation | Diagnostic Workup | `neuroimaging` | Brain Imaging | `select` |  |  |  |
| Memory Clinic — Cognitive Impairment Evaluation | Diagnostic Workup | `neuropsychological_testing` | Formal neuropsychological testing ordered (complex cases: prior high function, atypical presentation, legal/driving determination) | `checkbox` |  |  |  |
| Memory Clinic — Cognitive Impairment Evaluation | Diagnostic Workup | `biomarkers` | AD Biomarkers (CSF: A-beta42/40, p-tau, t-tau; Amyloid PET; blood-based: p-tau 217, GFAP — if pursuing disease-modifying therapy) | `textarea` |  |  |  |

### Polypharmacy / Deprescribing — `geriatrics_polypharmacy_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Polypharmacy — Beers Criteria, STOPP/START, and Deprescribing | Polypharmacy Screening Tools | `beers_criteria` | Beers Criteria 2023 (American Geriatrics Society; medications potentially inappropriate for older adults (>=65 years); AVOID in all older adults: benzodiazepines and Z-drugs (all types; falls, cognitive impairment, hip fracture); first-generation antihistamines (diphenhydramine, hydroxyzine; anticholinergic burden); antipsychotics (unless for schizophrenia/bipolar/dementia with symptoms; increased mortality + falls + stroke); TCAs (amitriptyline, imipramine: anticholinergic; QTc; orthostatic); meperidine (normeperidine neurotoxicity); muscle relaxants (cyclobenzaprine, methocarbamol: sedating + fall risk); AVOID with specific conditions: antimuscarinics with BPH; AVOID alpha-blockers for hypertension (prazosin, doxazosin for HTN — orthostatic; use for BPH only); digoxin >0.125 mg/day in HF (toxicity risk); NSAIDs (GI bleed, renal impairment; if necessary: use PPI; avoid if CrCl <30; avoid if HF or recent MI); CAUTIOUS USE: warfarin (TTR monitoring); rivaroxaban/apixaban (renal dose adjustment); PPIs >8 weeks without indication (C. diff, fractures) | `text` |  |  |  |
| Polypharmacy — Beers Criteria, STOPP/START, and Deprescribing | Polypharmacy Screening Tools | `stopp_start` | STOPP/START and MAI Tool | `select` |  |  |  |
| Polypharmacy — Beers Criteria, STOPP/START, and Deprescribing | Practical Deprescribing Framework | `deprescribing_steps` | Deprescribing Process (CANADIAN DEPRESCRIBING NETWORK; STEPS: (1) Reconcile all medications + OTCs + supplements; (2) Identify PIMs (potentially inappropriate medications) using Beers/STOPP; (3) Determine medications without clear indication OR where benefit/harm ratio unfavorable; (4) Prioritize: start with highest harm potential or most burdensome; (5) Discuss with patient + caregiver: goals of care, life expectancy, preferences; (6) Taper/stop: tapered withdrawal for benzodiazepines (10%/week), SSRIs, opioids, PPIs, beta-blockers; (7) Monitor: symptom rebound; de-prescribing triggers: frailty (CFS >=5), limited life expectancy (<1 year), falls, cognitive impairment, polypharmacy (>=10 drugs), hospitalization; TIME TO BENEFIT considerations: bisphosphonates (3-5 years), statins in primary prevention >75 years (PROSPER: benefit maintained; re-evaluate goals)) | `text` |  |  |  |
| Polypharmacy — Beers Criteria, STOPP/START, and Deprescribing | Practical Deprescribing Framework | `frailty_prescribing` | Frailty and End-of-Life Prescribing | `select` |  |  |  |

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

### Urinary Incontinence — `urology_urinary_incontinence_cf`

Screen: 1 page(s) · 2 section(s) · 4 field(s) · UI LIVE · DB UNBOUND

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Urinary Incontinence — Classification and Management | Classification and Workup | `ui_type` | Incontinence Type | `select` |  |  |  |
| Urinary Incontinence — Classification and Management | Classification and Workup | `evaluation` | Initial Evaluation (history: symptom type, duration, fluid intake, medications; ICIQ-UI for severity; bladder diary 3 days; physical exam: pelvic organ prolapse (POP-Q staging), rectal tone, neurologic; UA + culture; PVR; multichannel urodynamics for: surgical planning, mixed incontinence, prior failed surgery, suspected neurogenic; renal US if PVR >300 or recurrent UTI) | `text` |  |  |  |
| Urinary Incontinence — Classification and Management | Treatment Ladder and Surgery | `conservative` | Conservative Measures (pelvic floor PT: 12-week supervised Kegel program; 65% improvement in SUI; bladder training: progressive voiding intervals for OAB (2h target); fluid management: 1.5-2L/day, avoid caffeine/alcohol; weight loss: 5-10% body weight reduction significantly reduces SUI; topical estrogen for postmenopausal atrophy (Vagifem, Premarin cream); pessary: ring or Gelhorn for SUI with prolapse; absorbent products for quality of life while pursuing definitive treatment) | `text` |  |  |  |
| Urinary Incontinence — Classification and Management | Treatment Ladder and Surgery | `surgical` | Surgical Options | `select` |  |  |  |

## Specialty

### Allergy / Immunology — `allergy_immunology_eval_cf`

Screen: 1 page(s) · 3 section(s) · 12 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Allergy & Immunology Evaluation | Patient & Chief Complaint | `patientId` | Patient | `typeahead` | Y |  |  |
| Allergy & Immunology Evaluation | Patient & Chief Complaint | `visitDate` | Visit Date | `date` | Y |  |  |
| Allergy & Immunology Evaluation | Patient & Chief Complaint | `provider` | Provider | `typeahead` | Y |  |  |
| Allergy & Immunology Evaluation | Patient & Chief Complaint | `chiefComplaint` | Chief Complaint / Evaluation Type | `select` | Y |  |  |
| Allergy & Immunology Evaluation | Patient & Chief Complaint | `visitType` | Visit Type | `select` | Y |  |  |
| Allergy & Immunology Evaluation | Allergy Testing | `skinTestsPerformed` | Skin prick testing performed today | `checkbox` |  |  |  |
| Allergy & Immunology Evaluation | Allergy Testing | `skinTestResults` | Skin Test / IgE Results | `textarea` |  |  |  |
| Allergy & Immunology Evaluation | Allergy Testing | `challengeResult` | Oral Food/Drug Challenge Result (if performed) | `select` |  |  |  |
| Allergy & Immunology Evaluation | Treatment Plan | `avoidanceInstructions` | Allergen Avoidance / Environmental Control | `textarea` |  |  |  |
| Allergy & Immunology Evaluation | Treatment Plan | `pharmacotherapy` | Pharmacotherapy | `textarea` | Y |  |  |
| Allergy & Immunology Evaluation | Treatment Plan | `immunotherapyPlan` | Allergen Immunotherapy (AIT) Plan | `select` | Y |  |  |
| Allergy & Immunology Evaluation | Treatment Plan | `aiPlan` | Assessment & Plan | `textarea` | Y |  |  |

### Anticoagulation Clinic — `anticoagulation_cf`

Screen: 1 page(s) · 3 section(s) · 14 field(s) · UI LIVE · DB BUILT · tables `AUDIT_LOG`, `CLINICAL_TASKS`, `ENCOUNTER_VITALS`, `PATIENTS`, `PATIENT_ALLERGIES`, `PATIENT_INSURANCES`, `PATIENT_MEDICATIONS`, `PATIENT_PROBLEMS`, `PAYERS_MASTER`, `PRACTICES`, `PROVIDERS`

| Page | Section | Field id | Label | Type | Req | Bind | Opts |
|---|---|---|---|---|---|---|---|
| Anticoagulation Management Visit | Patient & Indication | `patientId` | Patient | `typeahead` | Y |  |  |
| Anticoagulation Management Visit | Patient & Indication | `visitDate` | Visit Date | `date` | Y |  |  |
| Anticoagulation Management Visit | Patient & Indication | `provider` | Provider | `typeahead` | Y |  |  |
| Anticoagulation Management Visit | Patient & Indication | `anticoagulant` | Anticoagulant | `select` | Y |  |  |
| Anticoagulation Management Visit | Patient & Indication | `indication` | Indication | `select` | Y |  |  |
| Anticoagulation Management Visit | Patient & Indication | `targetInr` | Target INR Range (Warfarin) | `select` |  |  |  |
| Anticoagulation Management Visit | Current Lab Values | `inr` | INR (Warfarin patients) | `number` |  |  |  |
| Anticoagulation Management Visit | Current Lab Values | `inrDate` | INR Date | `date` |  |  |  |
| Anticoagulation Management Visit | Current Lab Values | `daysSinceLastInr` | Days Since Last INR | `number` |  |  |  |
| Anticoagulation Management Visit | Current Lab Values | `inrTrend` | INR Trend | `select` |  |  |  |
| Anticoagulation Management Visit | Current Lab Values | `bleedingSymptoms` | Bleeding / Clotting Symptoms | `select` | Y |  |  |
| Anticoagulation Management Visit | Current Lab Values | `medicationChanges` | Medication Changes / Interactions | `textarea` | Y |  |  |
| Anticoagulation Management Visit | Dose Adjustment & Plan | `currentDose` | Current Warfarin Dose | `text` | Y |  |  |
| Anticoagulation Management Visit | Dose Adjustment & Plan | `doseAdjustment` | Dose Adjustment / Plan | `textarea` | Y |  |  |
