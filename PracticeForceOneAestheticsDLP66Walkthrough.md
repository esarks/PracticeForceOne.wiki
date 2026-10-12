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

### Step 2: Front Desk Registration Review & Governance Decisions
From Lane 2 (`review_registration`), Sarah Jenkins clicks Elena Vance's card and opens the **Registration Review Workstation (`Configuration: Portal User (default) v1.1`)**. Here, three distinct clinical and administrative decisions are executed:

1. **Decision A — Blocker Preservation (Medical-Legal Compliance)**:
   - **Action**: Blocker `[REG-SCR-19]` is **strictly preserved and NOT cleared**.
   - **Reasoning**: Under Oklahoma administrative governance (59 O.S. § 480 & Okla. Admin. Code § 435:10-7-11), informed consent cannot be attested without verified physical document execution. Because Elena registered remotely from home, staff cannot attest to inspecting a physical paper document with a wet-ink signature or matching government photo ID until the patient physically presents at the clinic. Clearing the blocker remotely would constitute a fraudulent/premature legal attestation.
2. **Decision B — Master Clinical Chart Creation (`Create Patient / Chart`)**:
   - **Action**: Sarah clicks the primary blue **`Create Patient / Chart`** button.
   - **Reasoning**: In PracticeForceOne architecture, the clinical EHR chart is minted directly from the self-service portal registration (single front door). This creates the master `patients` table record in PostgreSQL (`patient_id` UUID), links the portal user identity, and promotes structured intake data (allergies, medical conditions, Fitzpatrick skin typing) directly into the EHR without manual transcription errors.
3. **Decision C — Registration Review Authorization (`Mark Registration Reviewed`)**:
   - **Action**: Sarah clicks **`Mark Registration Reviewed`**.
   - **Reasoning**: Staff certifies that all demographic, residential, and emergency contact details are complete and validated. This unblocks the workflow engine, advancing the card from Lane 2 to **Lane 3: Appointment Needed (`patient_needs_schedule`)** while **keeping the blocker attached**.
4. **Downstream Safety Invariant (Arrival Quarantine)**:
   - Because `REG-SCR-19` was preserved, when Elena subsequently arrives on clinic day, the board intercepts the card and routes it into **Lane 5: Intake Incomplete (`intake_incomplete`)** with an arrival wait timer reset to `0m`. Elena cannot be roomed or treated until staff physically inspects the executed paper consent and driver's license at Check-In (Lane 6).

### Step 3: Master Scheduling via Kanban Drawer Traversal
- **Strict Prohibition of Direct URL Navigation**: Coordinators are strictly prohibited from bypassing the Kanban board via direct URLs or bookmarks. To maintain audit integrity, lane state tracking, and blocker linkage, scheduling must be launched directly through the patient's Kanban card.
- **Workflow Traversal**:
  1. Sarah returns to the Kanban board where Elena Vance's card arrives in **Lane 3: Appointment Needed (`patient_needs_schedule`)** with the red blocker chip intact.
  2. Sarah clicks the card in Lane 3, which slides open the right-hand `#kanbanDetail` drawer.
  3. Sarah clicks the primary `[ Schedule appointment ]` action button inside the drawer.
  4. The drawer initiates transition into the Master Scheduling Workstation (`appointments_cf`) with patient and practice context pre-populated.
- **Scheduling Configuration (Gap Score Engine)**:
  - Provider: Dr. Ravi Sundaram, MD
  - Service: Aesthetic Consultation & Multi-Zone Treatment (60 min)
  - Date: Sunday, October 11, 2026
  - Contiguous Slot: Immediate first available slot selected without pause.
  - Confirmation: Sarah clicks "Confirm Appointment"; card advances to **Lane 4: Ready for Visit (`patient_scheduled`)**.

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

### Step 8: Multi-Form Aesthetic Procedure Documentation
- **Physician Good Faith Exam (GFE)**: Dr. Ravi Sundaram confirms medical clearance for elective neurotoxin and hyaluronic acid dermal filler.
- **Botox Cosmetic Mapping**:
  - Frontalis: 10 Units
  - Glabella / Corrugator / Procerus: 20 Units
  - Lateral Canthal Rhytids: 6 Units
  - Total: 36 Units (Lot # C3902A, Exp 2027-11)
- **Dermal Filler Mapping**:
  - Restylane Kysse: 1.0 mL Vermilion border and lip body (Lot # K8819B, Exp 2028-04)
- **Post-Care Instructions**: Provided and documented.
- **Encounter Complete**: Clinical chart signed and locked under 21 CFR Part 11. Card moves to Lane 10 (Ready for Checkout).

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
