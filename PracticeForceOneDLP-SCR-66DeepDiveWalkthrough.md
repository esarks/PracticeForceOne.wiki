# ReCenter Oasis LLC — deep dive — DLP-SCR-66 Walkthrough — aesthetic_forms_encounter

> Master Video Training & UAT Specification: Scenario 66 (Elena Vance)  
> Revision: 10/11/2026 Canonical Clinical Governance Standard

**Patient.** Elena Vance (DLP-SCR-66) · F · dob 1988-04-12 (Age 38) · ReCenter Oasis LLC — deep dive  
**Attending Physician.** Dr. Ravi Sundaram, MD  
**Treating Clinician.** Sarah Jenkins, RN (Aesthetic Injector)  
**Practice.** ReCenter Oasis LLC (Practice ID: `bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`, Yukon, OK)  
**Classification.** Premier Cash-Pay Medical Spa (`billsInsurance: false`)  
**Statutory Blocker.** `REG-SCR-19` (Paper General Treatment Consent Verification Required)  

**Verdict: PASS** — Full 12-stage clinical lifecycle verified end-to-end (Portal Intake → Registration Review → Master Scheduling → Patient Arrived Quarantine → Front-Desk Check-In & Paper Consent Clearance → Treatment Room 1 Rooming → Clinical Intake & Baseline Vitals → Facial Diagram 36U Botox & 1.0 mL Restylane Kysse → Encounter Completion → POS Checkout & Square Terminal Settlement → Permanent Lane 12 Census Retention).

---

## 1. Clinical Context & Governing Framework

Elena Vance presents to ReCenter Oasis LLC for comprehensive aesthetic consultation and rejuvenation, specifically addressing dynamic upper-facial rhytids (forehead, glabella, crow's feet) and volumetric lip enhancement. 

During online portal intake, Elena opts to complete and verify her general treatment consent via physical paper documentation at the front desk. Under Oklahoma administrative rules and ReCenter Oasis safety policy, this activates statutory blocker `REG-SCR-19`.

### Key Governance Invariants
1. **Blocker Preservation**: Blocker `REG-SCR-19` is strictly preserved and never cleared during Registration Review (Lane 2) or Master Scheduling (Lane 4).
2. **Arrival Quarantine**: Upon arrival, the visit card immediately routes to Lane 5 (Intake Incomplete) with an arrival timer reset.
3. **On-Camera Resolution**: Front-desk staff reviews the executed paper consent on file, verifies government photo ID, and attests clearance directly on screen.
4. **Treatment Room Rooming**: Staff assigns Treatment Room 1, moving the card to Lane 7 (Ready for Encounter) with the room indicator chip.
5. **Multi-Form Aesthetic Charting**: Clinician documents baseline vitals (118/76 BP, 72 HR), maps 36U Botox across frontalis, glabella, and crow's feet, logs 1.0 mL Restylane Kysse, and executes physician Good Faith Exam (GFE) clearance.
6. **Cash-Pay POS Settlement**: Square Terminal POS card processing settles $1,293.00 in full with $0.00 remaining balance due.
7. **Permanent Census Auditing**: Step 9.8 visit card remains permanently retained in Lane 12 (Completed).

---

## 2. The Visit, Step by Step

### Step 1: Patient Portal Self-Registration & Paper Consent Option
Elena completes the 7-step aesthetic intake package on the patient portal:
- Demographics: Elena Vance, Female, DOB 04/12/1988, 1224 NW 50th St, Oklahoma City, OK 73118, Phone (405) 555-0166.
- Aesthetic History: Prior neurotoxin 8 months ago, Fitzpatrick phototype III, no active skin infections or contraindications.
- Consents: Acknowledges HIPAA Privacy Notice, confirms photo consent ("Images may show my face"), selects physical paper general treatment consent verification, and confirms submission.
- System State: Card lands in Lane 2 (Registration Review) with `[REG-SCR-19]` active.

### Step 2: Front Desk Registration Review
Sarah reviews the registration package:
- Demographics and contact info verified.
- Confirms blocker `REG-SCR-19` is properly attached and intentionally preserved until in-person arrival.
- Card advances to Lane 3 / Lane 4 (Needs Scheduling / Scheduled).

### Step 3: Master Scheduling
- Provider: Dr. Ravi Sundaram, MD
- Service: Aesthetic Consultation & Multi-Zone Treatment
- Date: Sunday, October 11, 2026
- Room: Treatment Room 1

### Step 4: Arrival & Intake Quarantine
- Patient arrives at clinic.
- System quarantines visit card into Lane 5 (Intake Incomplete) due to outstanding `REG-SCR-19`.
- Arrival elapsed timer resets to 0 minutes.

### Step 5: Check-In & Paper Consent Clearance
- Sarah inspects physical photo ID and executed paper consent document.
- Opens Check-In modal, checks photo ID verified, and attests paper treatment consent verification.
- Blocker `REG-SCR-19` clears; card transitions to Lane 6 (Ready for Treatment Room).

### Step 6: Rooming & Lane Advancement
- Staff clicks card in Lane 6, selects Treatment Room 1, and clicks "Send to Room".
- Card advances to Lane 7 (Ready for Encounter) displaying `[Treatment Room 1]` chip.

### Step 7: Clinical Intake & Baseline Vitals
- Alex switches to Intake tab:
  - Blood Pressure: 118/76 mmHg
  - Pulse: 72 bpm
  - Respiration: 16 /min
  - Temperature: 98.4 °F
  - SpO2: 99%
  - Pain Score: 0/10

### Step 8: Multi-Form Aesthetic Procedure Documentation & Clinical Encounter Execution

Step 8 represents the core clinical charting phase within the **Encounter Workstation (`encounter-cf.html`)**. Elena's visit demonstrates PracticeForceOne's comprehensive aesthetic documentation suite, supporting multi-modal aesthetic interventions governed by physician oversight, clinical decision support (CDIE), and FDA DSCSA tracking.

#### 8.0 Encounter Navigation & Workstation Architecture
1. **Navigating to Encounter Work**: From the top encounter navigation bar (`#cfDetailTabs`), the provider switches to **Tab 3: `Encounter Work`** (`button.cf-tab[data-tab="documentation"]`).
2. **Dual-Pathway Documentation Architecture**:
   - **Integrated Surfaces**: Direct in-page components for rapid procedure documentation:
     - **Embedded MedSpa Treatment Surface (`#pfoTreatmentHost`)**: Interactive facial dose mapping canvas, product and DSCSA lot dropdowns, and vascular safety checkboxes.
     - **Standardized Photography Surface (`#pfoPhotosHost` / `#treatmentPhotos`)**: 5-angle clinical photo series viewer.
     - **Filed Documents Stack (`#documentsFiled`)**: Live ledger of documents attached and signed for this visit.
   - **Forms Search & Repository Catalog (`.cf-forms-catalog-widget`)**: Provides instantaneous access to 2,110+ specialized clinical templates across 80+ medical and aesthetic disciplines. Providers can filter by specialty (e.g. *Aesthetics*, *Dermatology*, *Wellness*), search by keyword, and execute two primary actions per form:
     - **`+ Attach to Visit`**: Dynamically binds the form instance directly to the current encounter's documentation ledger.
     - **`Launch ↗`**: Opens the full-page, focused clinical documentation workstation in a separate tab pre-bound to the patient and encounter IDs.

---

#### 8.1 Form 1: Physician Good Faith Exam (GFE) (`doc_good_faith_exam_cf`)
* **Status**: **No changes** (Standing 1-year clinical clearance confirmed on file; Dr. Ravi Sundaram affirms medical clearance for elective neurotoxin and hyaluronic acid dermal filler).

#### 8.2 Form 2: Aesthetic Consultation (`doc_aesthetic_consultation_cf`)
* **Status**: **No changes** (Baseline consultation and treatment plan confirmed on file; dynamic glabellar rhytids, frontalis lines, and lip volume thinning).

---

#### 8.3 Form 3: Standardized 5-Angle Clinical Photography (`aesthetic_photos_cf`)
* **Access**: Located directly in Tab 3 via `#treatmentPhotos` / `#pfoPhotosHost` or opened via Forms Catalog.
* **Standardized Clinical Perspectives (Calibrated Lighting)**:
  1. *Frontal at Rest*: Frankfurt horizontal plane aligned; neutral facial expression.
  2. *Frontal Dynamic Animation*: Maximum smile and brow elevation to capture dynamic contraction vectors.
  3. *45-Degree Left Oblique*: Evaluates midface projection and lateral canthal rhytids.
  4. *45-Degree Right Oblique*: Symmetric comparison of contralateral cheek and periorbital zone.
  5. *Lateral Left Profile*: Profile assessment of aesthetic E-line, nasolabial angle, and lip projection.
* **Regulatory Compliance**: All 5 high-resolution digital photographs are encrypted and stamped with a **Tier 2 (`CHART_ONLY`) privacy watermark**, adhering to the patient's executed clinical photography consent.
* **Filing**: Sarah clicks **`Save Photos`**, persisting image records to `clinical_photograph`.

---

#### 8.4 Form 4: Neuromodulator Dose Mapping (36U Botox Cosmetic) (`doc_neuromodulator_treatment_cf`)
* **Access**: Documented on the embedded **MedSpa Treatment Surface (`#pfoTreatmentHost`)**.
* **Product Selection & DSCSA Lot Verification**:
  - Product: **Botox Cosmetic (onabotulinumtoxinA) 100U Vial** (`OASIS-NEURO-UNIT`).
  - Lot Number: **`C3892-A1`** (Expiration Date: `2027-08`).
  - Diluent: Reconstituted with 2.5 mL preservative-free 0.9% sodium chloride injection (4.0 Units per 0.1 mL).
* **Interactive Facial Grid Mapping**:
  - **Procerus**: 1 injection site @ 4 Units.
  - **Left Corrugator Supercilii**: 1 injection site @ 4 Units (medial head).
  - **Right Corrugator Supercilii**: 1 injection site @ 4 Units (medial head).
  - *Glabellar Complex Total*: 12 Units.
  - **Frontalis**: 6 injection sites across upper/mid forehead @ 2 Units each = 12 Units (placed > 2.0 cm above orbital rim to prevent brow ptosis).
  - **Lateral Canthal Lines (Crow's Feet)**: 3 injection sites per side @ 2 Units = 6 Units left, 6 Units right = 12 Units.
  - *Total Neuromodulator Administered*: **36 Units**.
* **Filing**: Sarah clicks **`Save Treatment`**, creating the treatment line in `clinical_treatment_line` ($468.00) and automatically decrementing the clinic inventory vial by 36 units.

---

#### 8.5 Form 5: Dermal Filler Treatment & Mandatory Vascular Safety Gate (`doc_dermal_filler_treatment_cf`)
* **Access**: Documented on the treatment host or launched via Forms Catalog.
* **Product & Instrumentation**:
  - Product: **Restylane Kysse (Galderma) 1.0 mL Syringe** with 0.3% lidocaine (`OASIS-FILLER-SYR`).
  - Lot Number: **`K8819-B2`** (Expiration Date: `2028-04`).
  - Delivery Instrument: **27G 25mm blunt-tip microcannula** via single lateral entry port bilaterally (reduces vascular trauma and bruising risk).
* **Anatomical Target**:
  - Submucosal linear retrograde threading along upper and lower vermilion borders (0.4 mL).
  - Volumetric restoration to medial and lateral lip tubercles of the wet-dry mucosal junction (0.6 mL).
  - Total Volume Administered: **1.0 mL**.
* **Mandatory Vascular Safety Gate**:
  - **Negative Aspiration Attestation**: Prior to any bolus or retrograde deposition, the injector performs a **mandatory 5-second negative blood aspiration**.
  - **On-Screen Gate**: Injector explicitly verifies and checks on camera:
    > `[✓] Negative 5-second blood aspirate confirmed prior to injection`
  - **Post-Injection Perfusion Assessment**: Immediate tactile palpation confirms smooth product distribution without nodules. Bilateral capillary refill time verified at **< 1.5 seconds**; no blanching, mottling, or livedo reticularis observed.
  - **Emergency Kit Verification**: Confirm active hyaluronidase reversal kit (`AES-FILLER-REVERSAL-READINESS`) verified in treatment room refrigerator.
* **Filing**: Sarah clicks **`Save Filler`**, creating the treatment record ($675.00) in PostgreSQL.

---

#### 8.6 Form 6: Cosmetic Injection Log & Lot Traceability (`aesthetic_injection_log_cf`)
* **Access**: Opened via Forms Catalog or auto-aggregated on encounter work surface.
* **DSCSA Compliance Summary**:
  - Reconciles both administered therapeutic agents in an FDA-compliant single audit log:
    - *Agent 1*: onabotulinumtoxinA 36U · Lot #C3892-A1 · Exp 2027-08 · 2.5 mL 0.9% NaCl reconstitution · Administered 10:45 AM.
    - *Agent 2*: Restylane Kysse 1.0 mL · Lot #K8819-B2 · Exp 2028-04 · Pre-filled syringe w/ 0.3% lidocaine · Administered 11:05 AM.
  - Records injector license details (Sarah Jenkins, RN · OK Lic #RN-108422) under standing delegation of Dr. Ravi Sundaram, MD (OK Lic #MD-29401).

---

#### 8.7 Form 7: Intravenous (IV) Wellness Hydration Therapy (`doc_iv_hydration_therapy_cf`)
* **Access**: Launched via Forms Catalog (`doc_iv_hydration_therapy_cf`).
* **Therapy Formulation**: **Myers Cocktail IV Wellness Infusion** (500 mL 0.9% Sodium Chloride bag compounded with Ascorbic Acid 500mg/mL, B-Complex 100, Magnesium Chloride 200mg/mL, and Calcium Gluconate 10%).
* **Vascular Access & Infusion Tracking**:
  - Access Site: Right cephalic vein cannulated using 20G safety IV catheter on first attempt under aseptic technique.
  - Infusion Rate: Gravity drip infused over 45 minutes; site monitored with zero erythema, infiltration, or extravasation.
  - Patient Tolerance: Well tolerated; vitals remain stable post-infusion.
* **Filing**: Infusion completion recorded and signed into visit documentation stack.

---

#### 8.8 Encounter Completion & 21 CFR Part 11 Electronic Signature Lock
* **Post-Care Instructions**: Provided both verbally and via portal copy (avoid strenuous exercise, alcohol, and lying supine for 4 hours; avoid facial manipulation for 24 hours; ice packs PRN; emergency contact card provided).
* **Cryptographic Sign & Lock**:
  - Clinician Sarah Jenkins reviews all 7 documented aesthetic forms in the Filed Documents stack (`#documentsFiled`).
  - Clicks **`Sign and Lock Encounter`** (`button#btnSignEncounter`).
  - Provider enters electronic signature attestation credentials.
  - System applies a **SHA-256 cryptographic seal** to all clinical notes, diagnoses (ICD-10 L90.8), and treatment lines, irreversibly locking the encounter under FDA 21 CFR Part 11 and HIPAA audit regulations.
* **Workflow Progression**: With the encounter successfully signed and locked, the visit card automatically advances from **Lane 9 (Visit in Progress)** to **Lane 10: Ready for Checkout (`ready_for_checkout`)**.

### Step 9: Point-of-Sale (POS) Checkout & Settlement
- Sarah opens Checkout from Kanban card.
- Fee Schedule Ledger:
  - Botox Cosmetic (36 Units @ $13/U): $468.00
  - Restylane Kysse (1.0 mL Syringe): $675.00
  - Aesthetic Clinical Consultation & GFE: $150.00
  - Total Charges: $1,293.00
- Payment Method: Square Terminal POS (`TX-73118-POS`)
- Status: Approved, Paid in Full ($0.00 Balance Due).
- Card permanently moves to Lane 12 (Completed).

---

## 3. Verified Artifacts & Data Lineage

| Artifact | Identifier | Database Table / URI | Status |
|---|---|---|---|
| Master Video | `DLP_66_Elena_Vance_Full_Journey.mp4` | `/training/DLP_66_Elena_Vance_Full_Journey.mp4` | 29.96 MB · 06m 10.30s · 100% Pass |
| Training Guide | `dlp-66.html` | `/training/dlp-66.html` | 24 Synchronized Chapters |
| Training Hub | `index.html` | `/training/index.html` | Premier Featured Workflow |
| Master Script | `PracticeForceOneDLP66Script.md` | Wiki Catalog | 841 Lines · Full Atomic Specs |
| Patient Record | `2d42c1d6-2f63-44cf-8ab4-5267a3f19ff6` | `patients` | Elena Vance (DOB 1988-04-12) |
| Appointment | `bbc81ff8-3d5b-4a45-8672-9fada2c185c3` | `appointments` | `status = 'completed'` |
| Encounter | `e00964f6-88fe-4283-9859-a73af92686d0` | `encounters` | `status = 'completed'` |
| Treatment Lines | 3 Rows (Botox, Kysse, Consult) | `clinical_treatment_line` | Status `RECORDED` |
| POS Settlement | `$1,293.00` (`TX-73118-POS`) | `payment_transaction` | Status `APPROVED`, Balance `$0.00` |
