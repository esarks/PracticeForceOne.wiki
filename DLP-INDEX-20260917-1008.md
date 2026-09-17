# PracticeForceOne — Master DLP & UAT Results Index

> **Master Clearinghouse / Repository Root:** `jac2024/app/com/claimsprocessing/` (Clearinghouse Root)  
> **Environment Status:** Local (`http://127.0.0.1:8080`) & Cloud (`https://practiceforceone.net`)  
> **Total UAT Scenarios:** 74 (36 Clinical + 30 Kanban Progression + 8 CDIE) — **100% PASS (Local & Cloud)**  
> **Total DLP Journeys:** 66 (36 Standard Clinical + 30 Kanban Progression) — **100% PASS (Local & Cloud)**  
> **Target Practices:** **ReCenter Oasis LLC** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`) & **ReCenter Medical LLC**  
> **Patient Tagging Verification:** All patient records are explicitly tagged with `DLP` (e.g. `Elena (DLP)`, `DLP-OASIS-DLPOAS01`) or `UAT` (e.g. `Elena (UAT)`, `UAT-OASIS-DLPOASL02A`).  
> **Kanban Distribution:** All 15 actionable lanes satisfied with >= 2 journeys per lane on both Local and Cloud.  
> **Result File Timestamp Tagging:** All files tagged with format `YYYYMMDD-HHMM` (Current runs: `20260917-1008` and `20260917-1007`).

---

## 1. Master Results Spreadsheets (Clearinghouse Root Directory)

All verified spreadsheets have been formatted with patient names as `Patient Last Name`, `Patient First Name`, and `Patient Name (Last, First)`, with clear `DLP` or `UAT` tags.

### Master UAT Results (74 Scenarios — 100% PASS Local & Cloud)
- **[PracticeForceOne_All_UAT_Results.csv](PracticeForceOne_All_UAT_Results.csv)** (Complete 24-column CSV of all 74 UAT scenarios)
- **[PracticeForceOne_All_UAT_Results.xlsx](PracticeForceOne_All_UAT_Results.xlsx)** (Complete Excel Workbook of all 74 UAT scenarios)
- **[PracticeForceOne_All_UAT_Results.md](PracticeForceOne_All_UAT_Results.md)** (Full Markdown Table & Scorecard of all 74 scenarios)
- **[oasis_all_uat_results.xlsx](oasis_all_uat_results.xlsx)** (Consolidated UAT Excel Workbook)
- **[oasis_all_uat_results.csv](oasis_all_uat_results.csv)** (Consolidated UAT CSV)

#### Timestamped UAT Spreadsheets
- **Current Run (20260917-1008 / 20260917-1007 — Clean DB Tagged Run):**
  - [PracticeForceOne_All_UAT_Results-20260917-1008.csv](PracticeForceOne_All_UAT_Results-20260917-1008.csv) | [xlsx](PracticeForceOne_All_UAT_Results-20260917-1008.xlsx) | [md](PracticeForceOne_All_UAT_Results-20260917-1008.md)
  - [PracticeForceOne_All_UAT_Results-20260917-1007.csv](PracticeForceOne_All_UAT_Results-20260917-1007.csv) | [xlsx](PracticeForceOne_All_UAT_Results-20260917-1007.xlsx) | [md](PracticeForceOne_All_UAT_Results-20260917-1007.md)
  - [oasis_all_uat_results-20260917-1008.csv](oasis_all_uat_results-20260917-1008.csv) | [xlsx](oasis_all_uat_results-20260917-1008.xlsx)
  - [oasis_all_uat_results-20260917-1007.csv](oasis_all_uat_results-20260917-1007.csv) | [xlsx](oasis_all_uat_results-20260917-1007.xlsx)
- **Prior Run (20260917-0837):**
  - [PracticeForceOne_All_UAT_Results-20260917-0837.csv](PracticeForceOne_All_UAT_Results-20260917-0837.csv) | [xlsx](PracticeForceOne_All_UAT_Results-20260917-0837.xlsx) | [md](PracticeForceOne_All_UAT_Results-20260917-0837.md)
  - [oasis_all_uat_results-20260917-0837.csv](oasis_all_uat_results-20260917-0837.csv) | [xlsx](oasis_all_uat_results-20260917-0837.xlsx)
- **Prior Run (20260916-1825):**
  - [PracticeForceOne_All_UAT_Results-20260916-1825.csv](PracticeForceOne_All_UAT_Results-20260916-1825.csv) | [xlsx](PracticeForceOne_All_UAT_Results-20260916-1825.xlsx) | [md](PracticeForceOne_All_UAT_Results-20260916-1825.md)

---

### Master DLP Results (66 Journeys — 100% PASS Local & Cloud)
- **[PracticeForceOneOasisDlpSpreadsheet.csv](PracticeForceOneOasisDlpSpreadsheet.csv)** (Master 26-column DLP spreadsheet with full steps sequence)
- **[PracticeForceOneOasisDlpSpreadsheet.xlsx](PracticeForceOneOasisDlpSpreadsheet.xlsx)** (Master 26-column Excel workbook)
- **[oasis_dlp_patient_spreadsheet.csv](oasis_dlp_patient_spreadsheet.csv)** (Patient-level DLP spreadsheet with Last Name, First Name)
- **[oasis_dlp_patient_spreadsheet.xlsx](oasis_dlp_patient_spreadsheet.xlsx)** (Patient-level Excel workbook)
- **[oasis_dlp_master_spreadsheet.md](oasis_dlp_master_spreadsheet.md)** (Master DLP documentation, table, and metrics)
- **[PracticeForceOneOasisKanbanDistribution.csv](PracticeForceOneOasisKanbanDistribution.csv)** (16-lane distribution verification)
- **[PracticeForceOneOasisDlpSummary.csv](PracticeForceOneOasisDlpSummary.csv)** (Executive summary metrics)
- **[oasis_dlp_summary_table.csv](oasis_dlp_summary_table.csv)** (High-level category breakdown)

#### Timestamped DLP Spreadsheets
- **Current Run (20260917-1008 / 20260917-1007 — Clean DB Tagged Run):**
  - [PracticeForceOneOasisDlpSpreadsheet-20260917-1008.csv](PracticeForceOneOasisDlpSpreadsheet-20260917-1008.csv) | [xlsx](PracticeForceOneOasisDlpSpreadsheet-20260917-1008.xlsx)
  - [PracticeForceOneOasisDlpSpreadsheet-20260917-1007.csv](PracticeForceOneOasisDlpSpreadsheet-20260917-1007.csv) | [xlsx](PracticeForceOneOasisDlpSpreadsheet-20260917-1007.xlsx)
  - [oasis_dlp_patient_spreadsheet-20260917-1008.csv](oasis_dlp_patient_spreadsheet-20260917-1008.csv) | [xlsx](oasis_dlp_patient_spreadsheet-20260917-1008.xlsx)
  - [oasis_dlp_patient_spreadsheet-20260917-1007.csv](oasis_dlp_patient_spreadsheet-20260917-1007.csv) | [xlsx](oasis_dlp_patient_spreadsheet-20260917-1007.xlsx)
  - [PracticeForceOneOasisKanbanDistribution-20260917-1008.csv](PracticeForceOneOasisKanbanDistribution-20260917-1008.csv)
  - [PracticeForceOneOasisDlpSummary-20260917-1008.csv](PracticeForceOneOasisDlpSummary-20260917-1008.csv)
- **Prior Run (20260917-0837):**
  - [PracticeForceOneOasisDlpSpreadsheet-20260917-0837.csv](PracticeForceOneOasisDlpSpreadsheet-20260917-0837.csv) | [xlsx](PracticeForceOneOasisDlpSpreadsheet-20260917-0837.xlsx)
  - [oasis_dlp_patient_spreadsheet-20260917-0837.csv](oasis_dlp_patient_spreadsheet-20260917-0837.csv) | [xlsx](oasis_dlp_patient_spreadsheet-20260917-0837.xlsx)
  - [PracticeForceOneOasisKanbanDistribution-20260917-0837.csv](PracticeForceOneOasisKanbanDistribution-20260917-0837.csv)
  - [PracticeForceOneOasisDlpSummary-20260917-0837.csv](PracticeForceOneOasisDlpSummary-20260917-0837.csv)

---

## 2. 16-Lane Kanban Board Distribution Verification

All 15 actionable destination lanes (Lanes 2-16) have been verified to hold $\ge 2$ DLP journeys on both Local and Cloud runtimes.

| Lane # | Lane Key | Lane Title | Role | Local Count | Cloud Count | Target | Condition Met |
| :---: | :--- | :--- | :--- | :---: | :---: | :---: | :---: |
| **1** | `all_work` | All Work | all | **154** | **128** | >= 30 | **YES** |
| **2** | `review_registration` | Registration Review | front_desk | **5** | **5** | >= 2 | **YES** |
| **3** | `patient_needs_schedule` | Appointment Needed | front_desk | **14** | **14** | >= 2 | **YES** |
| **4** | `patient_scheduled` | Ready for Visit | front_desk | **8** | **6** | >= 2 | **YES** |
| **5** | `intake_incomplete` | Intake Incomplete | front_desk | **13** | **11** | >= 2 | **YES** |
| **6** | `patient_needs_consent` | Consent Needed | clinical | **9** | **7** | >= 2 | **YES** |
| **7** | `needs_pre_check_in` | Needs Pre-Visit Forms | front_desk | **8** | **6** | >= 2 | **YES** |
| **8** | `patient_arrived` | Arrived | front_desk | **9** | **7** | >= 2 | **YES** |
| **9** | `ready_for_intake` | Ready for Treatment Room | clinical | **9** | **7** | >= 2 | **YES** |
| **10** | `ready_to_encounter` | Procedure Ready | clinical | **8** | **6** | >= 2 | **YES** |
| **11** | `visit_in_progress` | In Treatment | provider | **8** | **6** | >= 2 | **YES** |
| **12** | `ready_for_checkout` | Ready for Checkout | front_desk | **29** | **25** | >= 2 | **YES** |
| **13** | `payment_exception` | Payment Exception | front_desk | **3** | **3** | >= 2 | **YES** |
| **14** | `completed` | Completed | all | **12** | **10** | >= 2 | **YES** |
| **15** | `clinical_follow_up` | Follow-Up Due | clinical | **11** | **9** | >= 2 | **YES** |
| **16** | `blocked_review` | Blocked / Needs Review | all | **8** | **6** | >= 2 | **YES** |

---

## 3. Walkthrough Index — All 36 Oasis MedSpa DLP Journeys

All 36 Oasis Walkthrough files are located directly in this clearinghouse root directory with both canonical and timestamped filenames (`-20260917-1008.md` / `-20260917-1007.md`).

### Category 1: Multi-Visit Staged Facial Transformation
| ID | Journey Name | Walkthrough Link | Destination Lane | Patient Name | Verdict |
| :--- | :--- | :--- | :--- | :--- | :---: |
| **DLP-OAS-01** | Full-Face Staged Restoration (3-Visit Longitudinal Care Arc) | [PracticeForceOneDLP-OAS-01Walkthrough.md](PracticeForceOneDLP-OAS-01Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS01, Elena (DLP)` | **PASS** |
| **DLP-OAS-02** | Longitudinal Sculptra (PLLA) Neocollagenesis Series (3-Visit Arc) | [PracticeForceOneDLP-OAS-02Walkthrough.md](PracticeForceOneDLP-OAS-02Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS02, Elena (DLP)` | **PASS** |
| **DLP-OAS-03** | Morpheus8 RF Microneedling 3-Pass Package (3-Visit Arc) | [PracticeForceOneDLP-OAS-03Walkthrough.md](PracticeForceOneDLP-OAS-03Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS03, Elena (DLP)` | **PASS** |
| **DLP-OAS-04** | 16-Week Medical Weight Loss & Metabolic Reset (4-Visit Arc) | [PracticeForceOneDLP-OAS-04Walkthrough.md](PracticeForceOneDLP-OAS-04Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS04, Elena (DLP)` | **PASS** |
| **DLP-OAS-05** | Staged Submental Kybella Double-Chin Lipolysis (2-Visit Arc) | [PracticeForceOneDLP-OAS-05Walkthrough.md](PracticeForceOneDLP-OAS-05Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS05, Elena (DLP)` | **PASS** |
| **DLP-OAS-06** | Melasma Triple-Peel Staged Depigmentation (3-Visit Arc) | [PracticeForceOneDLP-OAS-06Walkthrough.md](PracticeForceOneDLP-OAS-06Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS06, Elena (DLP)` | **PASS** |

### Category 2: Significant Comorbidities & High-Risk Triage
| ID | Journey Name | Walkthrough Link | Destination Lane | Patient Name | Verdict |
| :--- | :--- | :--- | :--- | :--- | :---: |
| **DLP-OAS-07** | Therapeutic Anticoagulation (Eliquis) Dermal Filler | [PracticeForceOneDLP-OAS-07Walkthrough.md](PracticeForceOneDLP-OAS-07Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS07, Elena (DLP)` | **PASS** |
| **DLP-OAS-08** | Severe Neuromuscular Disease (Myasthenia Gravis) Absolute Toxin Halt | [PracticeForceOneDLP-OAS-08Walkthrough.md](PracticeForceOneDLP-OAS-08Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS08, Elena (DLP)` | **PASS** |
| **DLP-OAS-09** | Severe Labile Hypertension Crisis in Rooming (BP 188/112 mmHg) | [PracticeForceOneDLP-OAS-09Walkthrough.md](PracticeForceOneDLP-OAS-09Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS09, Elena (DLP)` | **PASS** |
| **DLP-OAS-10** | Active Facial HSV-1 Cold Sore Outbreak Emergency Deferral | [PracticeForceOneDLP-OAS-10Walkthrough.md](PracticeForceOneDLP-OAS-10Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS10, Elena (DLP)` | **PASS** |
| **DLP-OAS-11** | Fitzpatrick Type VI Severe Keloid Tendency Resurfacing Refusal | [PracticeForceOneDLP-OAS-11Walkthrough.md](PracticeForceOneDLP-OAS-11Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS11, Elena (DLP)` | **PASS** |
| **DLP-OAS-12** | Severe Type 1 Latex & Lidocaine Hypersensitivity Protocol | [PracticeForceOneDLP-OAS-12Walkthrough.md](PracticeForceOneDLP-OAS-12Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS12, Elena (DLP)` | **PASS** |

### Category 3: Clinical Emergencies & Adverse Events
| ID | Journey Name | Walkthrough Link | Destination Lane | Patient Name | Verdict |
| :--- | :--- | :--- | :--- | :--- | :---: |
| **DLP-OAS-13** | Immediate Nasolabial Filler Vascular Occlusion Emergency Rescue Protocol | [PracticeForceOneDLP-OAS-13Walkthrough.md](PracticeForceOneDLP-OAS-13Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS13, Elena (DLP)` | **PASS** |
| **DLP-OAS-14** | Acute Anaphylactoid Reaction Post-Injection Rooming Emergency | [PracticeForceOneDLP-OAS-14Walkthrough.md](PracticeForceOneDLP-OAS-14Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS14, Elena (DLP)` | **PASS** |
| **DLP-OAS-15** | Post-Treatment Vasovagal Syncope & Fall Prevention Protocol | [PracticeForceOneDLP-OAS-15Walkthrough.md](PracticeForceOneDLP-OAS-15Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS15, Elena (DLP)` | **PASS** |
| **DLP-OAS-16** | Post-Laser Thermal Skin Burn Blistering & Urgent Dressing Protocol | [PracticeForceOneDLP-OAS-16Walkthrough.md](PracticeForceOneDLP-OAS-16Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS16, Elena (DLP)` | **PASS** |
| **DLP-OAS-17** | Delayed Hypersensitivity Swelling & Sterile Granuloma Reaction | [PracticeForceOneDLP-OAS-17Walkthrough.md](PracticeForceOneDLP-OAS-17Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS17, Elena (DLP)` | **PASS** |
| **DLP-OAS-18** | Late-Onset Bacterial Biofilm & Cutaneous Infection Management | [PracticeForceOneDLP-OAS-18Walkthrough.md](PracticeForceOneDLP-OAS-18Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS18, Elena (DLP)` | **PASS** |

### Category 4: Operational Friction, Walkouts & Exceptions
| ID | Journey Name | Walkthrough Link | Destination Lane | Patient Name | Verdict |
| :--- | :--- | :--- | :--- | :--- | :---: |
| **DLP-OAS-19** | Patient Refuses All Consent Signatures Mid-Visit Walkout | [PracticeForceOneDLP-OAS-19Walkthrough.md](PracticeForceOneDLP-OAS-19Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS19, Elena (DLP)` | **PASS** |
| **DLP-OAS-20** | Critical Equipment Malfunction (RF Handpiece Cable Fracture) | [PracticeForceOneDLP-OAS-20Walkthrough.md](PracticeForceOneDLP-OAS-20Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS20, Elena (DLP)` | **PASS** |
| **DLP-OAS-21** | Cold-Chain Breach Botox Reconstitution Expired Spoilage Waste | [PracticeForceOneDLP-OAS-21Walkthrough.md](PracticeForceOneDLP-OAS-21Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS21, Elena (DLP)` | **PASS** |
| **DLP-OAS-22** | Primary Credit Card Gateway Decline & Multi-Tender Settlement | [PracticeForceOneDLP-OAS-22Walkthrough.md](PracticeForceOneDLP-OAS-22Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS22, Elena (DLP)` | **PASS** |
| **DLP-OAS-23** | Post-Checkout Dispute, Discontent & Partial Retraction Protocol | [PracticeForceOneDLP-OAS-23Walkthrough.md](PracticeForceOneDLP-OAS-23Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS23, Elena (DLP)` | **PASS** |
| **DLP-OAS-24** | Intoxicated/Impaired Patient Capacity Assessment & Denial | [PracticeForceOneDLP-OAS-24Walkthrough.md](PracticeForceOneDLP-OAS-24Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS24, Elena (DLP)` | **PASS** |

### Category 5: Multi-Disciplinary Coordination
| ID | Journey Name | Walkthrough Link | Destination Lane | Patient Name | Verdict |
| :--- | :--- | :--- | :--- | :--- | :---: |
| **DLP-OAS-25** | Same-Day Cross-Provider Toxin & Chemical Peel Coordination | [PracticeForceOneDLP-OAS-25Walkthrough.md](PracticeForceOneDLP-OAS-25Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS25, Elena (DLP)` | **PASS** |
| **DLP-OAS-26** | Comprehensive Total Skin Care Package (HydraFacial + Laser + Home Regimen) | [PracticeForceOneDLP-OAS-26Walkthrough.md](PracticeForceOneDLP-OAS-26Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS26, Elena (DLP)` | **PASS** |
| **DLP-OAS-27** | Aesthetic Nurse Rooming to Physician Complex Escalation Handoff | [PracticeForceOneDLP-OAS-27Walkthrough.md](PracticeForceOneDLP-OAS-27Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS27, Elena (DLP)` | **PASS** |
| **DLP-OAS-28** | Compounded GLP-1 Patient Escalation with Severe GI Intolerance | [PracticeForceOneDLP-OAS-28Walkthrough.md](PracticeForceOneDLP-OAS-28Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS28, Elena (DLP)` | **PASS** |
| **DLP-OAS-29** | External Primary Care Physician Clearance for High-Risk Resurfacing | [PracticeForceOneDLP-OAS-29Walkthrough.md](PracticeForceOneDLP-OAS-29Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS29, Elena (DLP)` | **PASS** |
| **DLP-OAS-30** | Staged Combination Lip Filler & Dental Clearance Coordination | [PracticeForceOneDLP-OAS-30Walkthrough.md](PracticeForceOneDLP-OAS-30Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS30, Elena (DLP)` | **PASS** |

### Category 6: Longitudinal Maintenance & Retention
| ID | Journey Name | Walkthrough Link | Destination Lane | Patient Name | Verdict |
| :--- | :--- | :--- | :--- | :--- | :---: |
| **DLP-OAS-31** | 12-Month Botox Longitudinal Anti-Aging Maintenance Series | [PracticeForceOneDLP-OAS-31Walkthrough.md](PracticeForceOneDLP-OAS-31Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS31, Elena (DLP)` | **PASS** |
| **DLP-OAS-32** | VIP Annual Aesthetic Concierge Membership Package Tier | [PracticeForceOneDLP-OAS-32Walkthrough.md](PracticeForceOneDLP-OAS-32Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS32, Elena (DLP)` | **PASS** |
| **DLP-OAS-33** | 6-Month Post-Treatment Recall & Routine Assessment Check | [PracticeForceOneDLP-OAS-33Walkthrough.md](PracticeForceOneDLP-OAS-33Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS33, Elena (DLP)` | **PASS** |
| **DLP-OAS-34** | Post-Weight-Loss Staged Facial Restoration & Volumization Arc | [PracticeForceOneDLP-OAS-34Walkthrough.md](PracticeForceOneDLP-OAS-34Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS34, Elena (DLP)` | **PASS** |
| **DLP-OAS-35** | Patient Relocation Care Summary Transfer & Record Release | [PracticeForceOneDLP-OAS-35Walkthrough.md](PracticeForceOneDLP-OAS-35Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS35, Elena (DLP)` | **PASS** |
| **DLP-OAS-36** | Inactive Patient Reactivation Outreach & Re-Engagement Arc | [PracticeForceOneDLP-OAS-36Walkthrough.md](PracticeForceOneDLP-OAS-36Walkthrough.md) | `completed` | `DLP-OASIS-DLPOAS36, Elena (DLP)` | **PASS** |
