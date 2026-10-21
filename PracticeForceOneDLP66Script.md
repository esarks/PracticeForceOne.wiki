# PracticeForceOne® Master Video Training Specification: DLP 66 (Elena Vance)
## Complete Atomic Stimulus-Response Clinical Lifecycle Script for Muse Video Synthesis

> **Authority**: PracticeForceOne Clinical Architecture, AgentDLP & AgentCF  
> **Scenario ID**: `DLP-SCR-66` / `DLP 66` (Elena Vance)  
> **Governing Framework**: Aesthetics Encounter Multi-Form Lifecycle (`AES-FORMS-ENCOUNTER` / `REG-SCR-19`)  
> **Category**: Aesthetic Medicine & Clinical Governance  
> **Target Facility**: **ReCenter Oasis LLC** (Practice ID: `bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`, Yukon, OK)  
> **Facility Classification**: Premier Cash-Pay Medical Spa (`billsInsurance: false`)  
> **Target Date**: **Sunday, October 11, 2026** (Revision 10/11/2026 Contiguous Provider Schedule)  
> **Attending Physician**: **Dr. Ravi Sundaram, MD** (`c38ca153-1576-46b0-bb02-e2d9b2cecfb4`)  
> **Treating Clinician**: **Sarah Jenkins, RN** (Aesthetic Injector)  
> **Patient Persona**: **Elena Vance** (Female, DOB: `1988-04-12`, Age 38, Fitzpatrick Phototype III)  
> **Address**: `1224 NW 50th St, Oklahoma City, OK 73118` | **Phone**: `(405) 555-0166`  
> **Emergency Contact**: Sarah Vance (`Sister`), Phone `(405) 555-0198`  
> **Statutory Screening Blocker**: **`REG-SCR-19` (Paper General Treatment Consent Verification Required)**  
> **Blocker Mechanism**: In Screen 7, patient opts for physical paper general treatment consent verification at the clinic. Requires front-desk on-camera paper inspection, photo ID match, and attestation clearance before rooming.  
> **Document Purpose**: Atomic, step-by-step stimulus-response specification for Muse video training generation. Every user interaction is documented as an isolated Stimulus-Response pair with exact DOM selectors, payloads, system state transitions, and narration cues.

> ## 🔒 MANDATORY RIGID AUDIO-VISUAL SYNCHRONIZATION DIRECTIVE (ZERO-DRIFT PROTOCOL)
> 
> **CRITICAL EXECUTION REQUIREMENT FOR AUTOMATION HARNESSES, SYNTHESIS ENGINES & AGENTS**:
> Video recording and audio voiceover MUST remain in 100% mathematical lockstep throughout the entire clinical lifecycle.
> Open-loop arbitrary timeouts or static pre-rendered audio muxing are STRICTLY PROHIBITED because real browser DOM events, animations, and database roundtrips naturally fluctuate in duration.
> 
> ### The 3 Inviolable Synchronization Laws:
> 1. **Closed-Loop Timestamp Recording (`markScene(scene_id)`)**:
>    At the exact millisecond each major stage, workstation, or sub-step appears on screen, the test runner MUST log an immutable timestamp `markScene(scene_id)`.
> 2. **Visual Speech Hold Barrier (`holdForSpeech(scene_id)`)**:
>    The camera/viewport MUST remain visibly focused on the current workstation, modal, or lane for AT LEAST the full duration of that scene's spoken narrative (`SPEECH_DURATIONS[scene_id]`). If user interactions finish before the voiceover completes, the harness MUST dwell on the relevant elements with natural cursor movements. The viewport is FORBIDDEN from transitioning to a subsequent workstation until the spoken narrative has completed.
> 3. **Dynamic Closed-Loop Audio Assembly (`assemble_closed_loop_sync`)**:
>    Final master video MUST be synthesized by assembling individual scene audio clips padded with trailing silence to exactly match the real elapsed video duration: `duration = timestamp[next] - timestamp[current]`. Every spoken sentence will then begin on the exact video frame where the corresponding workstation appears on screen.

> ## 🔒 REVISION 10/11/2026 FOUNDER REQUIREMENTS (MANDATORY FOR ALL RUNS)
> 1. **Neutral narration only**: Never speak entered field values — no vital stats, dates, phone numbers, addresses, ZIP codes, lot numbers, unit doses, or dollar amounts. Describe the action (e.g., *"Sarah selects the provider and appointment type, selects the date on the calendar, and confirms the appointment."*).
> 2. **Banned word**: Never use the word "record" or "records" in narration.
> 3. **No scheduling pause**: Provider, appointment type, date, and slot are selected immediately on entering scheduling.
> 4. **Blocker preservation**: Screening blockers are never cleared before Intake Incomplete. On arrival the card routes to Intake Incomplete.
> 5. **Visible blocker clearance at Check-In**: The screening card must be shown on the Check-In screen and resolved on camera.
> 6. **Portal checkboxes**: "Images may show my face" and "all information is correct and complete" start unchecked, are clicked on camera, and remain checked at submission.
> 7. **Visible rooming**: The card is clicked in Ready for Treatment Room, the room is selected, Send to Room is clicked, and the card is shown moving to Ready for Encounter with the room chip. No direct URL jump to the encounter.
> 8. **No pause after Ready for Provider**: No silent board round-trip; the provider scene starts immediately.
> 9. **Visible checkout entry**: Sarah finds the card in Ready for Checkout on the Kanban board and opens Checkout from it. No direct URL jump to checkout.
> 10. **Card retention**: The completed card remains permanently in the Completed lane for operational auditing.
> 11. **Portal NKDA option**: Patients declare allergy status in the portal by selecting the new "NKDA — No Known Drug Allergies" option (`input#cfField_safety_allergyRows_nkda`), satisfying the mandatory safety screening validation gate without entering individual allergens.

---

## Stage 0: Pre-Flight Environment Setup & Title Card Display

> ### 🔒 [SYNC-BARRIER: scene_00_title] · Dwell: ~37.5s
> * **Visual Anchor**: Full-Screen Aurora Gradient Title Card (`Scenario 66: Elena Vance · Aesthetic Forms in Encounter`).
> * **Badge**: `Rev 10/11/2026 · PracticeForceOne Master Clinical Governance Suite`.
> * **Speech Lock Rule**: The viewport MUST remain locked on the title card for the full duration of the scene narration. Under no circumstances may the screen navigate to the patient portal before this narration completes.

### Step 0.1: Clean Prior Test Artifacts via Cascaded PostgreSQL
* **Actor**: Automation Test Runner / Database Administrator
* **Stimulus**: Execute cascaded SQL script in `claimsprocessing` database:
  ```sql
  SET session_replication_role = replica;
  DELETE FROM payment_transaction WHERE patient_id IN (SELECT id FROM patients WHERE first_name ILIKE '%Elena%' AND last_name ILIKE '%Vance%');
  DELETE FROM clinical_treatment_line WHERE encounter_id IN (SELECT id FROM encounters WHERE patient_id IN (SELECT id FROM patients WHERE first_name ILIKE '%Elena%' AND last_name ILIKE '%Vance%'));
  DELETE FROM encounter_vitals WHERE patient_id IN (SELECT id FROM patients WHERE first_name ILIKE '%Elena%' AND last_name ILIKE '%Vance%');
  DELETE FROM clinical_consent WHERE patient_id IN (SELECT id FROM patients WHERE first_name ILIKE '%Elena%' AND last_name ILIKE '%Vance%');
  DELETE FROM encounters WHERE patient_id IN (SELECT id FROM patients WHERE first_name ILIKE '%Elena%' AND last_name ILIKE '%Vance%');
  DELETE FROM appointments WHERE patient_id IN (SELECT id FROM patients WHERE first_name ILIKE '%Elena%' AND last_name ILIKE '%Vance%') OR visit_reason ILIKE '%DLP 66%';
  DELETE FROM portal_patient_establishment_requests WHERE requested_email ILIKE '%elena.vance%' OR portal_user_id IN (SELECT id FROM portal_users WHERE email ILIKE '%elena.vance%');
  DELETE FROM portal_users WHERE email ILIKE '%elena.vance%' OR (first_name ILIKE '%Elena%' AND last_name ILIKE '%Vance%');
  DELETE FROM patients WHERE first_name ILIKE '%Elena%' AND last_name ILIKE '%Vance%';
  SET session_replication_role = DEFAULT;
  ```
* **Response**: Database returns clean status. Zero prior entries exist for Elena Vance.
* **Narration**: *"PracticeForceOne clinical training suite, revision October eleventh, twenty twenty-six. Scenario sixty-six: Elena Vance, Aesthetic Forms in Encounter. This scenario demonstrates the complete clinical lifecycle of a cash-pay aesthetic patient at ReCenter Oasis in Yukon, Oklahoma. We examine the full spectrum of aesthetic documentation, including the physician Good Faith Exam, aesthetic consultation, standardized clinical photography, neuromodulator dose mapping, dermal filler administration with aspiration verification, cosmetic injection log tracking, and intravenous wellness therapy."*

---

## Stage 1: Patient Self-Service Registration & Intake Blocker Triggering

> ### 🔒 [SYNC-BARRIER: scene_01_step0_identity through scene_01_step6_consents] · Total Dwell: ~80.0s
> * **Closed-Loop Rule**: Each of the 7 portal registration sub-steps is an isolated synchronization block. The runner MUST invoke `markScene` upon rendering each step and `holdForSpeech` before clicking "Next":
>   * `scene_01_step0_identity`: Min Dwell 14.2s (Personal details & identity input)
>   * `scene_01_step1_contact`: Min Dwell 8.6s (Residential address & emergency contact)
>   * `scene_01_step2_payment`: Min Dwell 7.5s (Cosmetic self-pay terms & payment agreement)
>   * `scene_01_step3_history`: Min Dwell 8.6s (Aesthetic treatment history & Fitzpatrick skin typing)
>   * `scene_01_step4_safety`: Min Dwell 10.5s (Safety screening & allergy confirmation)
>   * `scene_01_step5_goals`: Min Dwell 8.7s (Aesthetic & wellness rejuvenation goals)
>   * `scene_01_step6_consents`: Min Dwell 14.4s (Consents, REG-SCR-19 paper option, and on-camera checkboxes)

### Step 1.1: Open Patient Portal Registration Page
* **Actor**: Patient (Elena Vance)
* **Stimulus**: Navigate browser to `http://127.0.0.1:8080/portal/intake-cf.html?practiceId=bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`
* **Response**: Portal registration wizard loads with ReCenter Oasis branding. Focus defaults to Screen 0: Personal Identity.
* **Narration**: *"In the patient self-service portal, Elena begins registration for a multi-modal aesthetic consultation."*

### Step 1.2: Enter First Name
* **Actor**: Patient
* **Stimulus**: Type `Elena` into `input#cf_identity_firstName`
* **Response**: Input displays `Elena`.

### Step 1.3: Enter Last Name
* **Actor**: Patient
* **Stimulus**: Type `Vance` into `input#cf_identity_lastName`
* **Response**: Input displays `Vance`.

### Step 1.4: Enter Date of Birth
* **Actor**: Patient
* **Stimulus**: Type `1988-04-12` into `input#cf_identity_dateOfBirth`
* **Response**: Input displays `1988-04-12`.

### Step 1.5: Select Biological Sex
* **Actor**: Patient
* **Stimulus**: Select `Female` from `select#cf_identity_gender`
* **Response**: Gender updates to `Female`.

### Step 1.6: Enter Phone Number & Social Security Last 4
* **Actor**: Patient
* **Stimulus**: Type `(405) 555-0166` into `input#cf_identity_phoneCell` and `4412` into `input#cf_identity_ssnLastFour`
* **Response**: Phone number and SSN fields validate with green checkmarks.

### Step 1.7: Advance to Screen 1: Contact & Address
* **Actor**: Patient
* **Stimulus**: Click `#cfPage_identity button:has-text("Next")`
* **Response**: Screen 0 validates successfully; Screen 1 expands into view.
* **Narration**: *"Elena enters her legal name, date of birth, and biological sex, establishing adult patient identity."*

### Step 1.8: Enter Street Address & City
* **Actor**: Patient
* **Stimulus**: Type `1224 NW 50th St` into `input#cf_contact_addressLine1` and `Oklahoma City` into `input#cf_contact_city`
* **Response**: Address fields populated.

### Step 1.9: Select State & Enter ZIP Code
* **Actor**: Patient
* **Stimulus**: Select `OK` from `select#cf_contact_state` and enter `73118` into `input#cf_contact_zipCode`
* **Response**: State and ZIP code format validated.

### Step 1.10: Enter Email Address & Emergency Contact
* **Actor**: Patient
* **Stimulus**: Type `elena.vance@example.com` into `input#cf_contact_email`, `Sarah Vance` into `input#cf_contact_emergencyContactName`, `(405) 555-0198` into `input#cf_contact_emergencyContactPhone`, and select `Sister` from `select#cf_contact_emergencyContactRelationship`
* **Response**: Emergency contact information verified.

### Step 1.11: Advance to Screen 2: Payment Terms
* **Actor**: Patient
* **Stimulus**: Click `#cfPage_contact button:has-text("Next")`
* **Response**: Screen 1 collapses; Screen 2 (Financial Clearance & Payment Agreement) renders.
* **Narration**: *"Next, she enters her residential address, telephone number, and email address for appointment updates and digital receipts."*

### Step 1.12: Acknowledge Cosmetic Self-Pay Terms
* **Actor**: Patient
* **Stimulus**: Click `input#cf_payment_selfPayAcknowledged` and `input#cf_payment_paymentMethodOnFile`
* **Response**: Both checkboxes toggle to checked (`true`).

### Step 1.13: Enter Membership Identification
* **Actor**: Patient
* **Stimulus**: Type `OASIS-VIP-4412` into `input#cf_payment_membershipNumber`
* **Response**: Membership number logged.

### Step 1.14: Advance to Screen 3: Aesthetic Treatment History
* **Actor**: Patient
* **Stimulus**: Click `#cfPage_payment button:has-text("Next")`
* **Response**: Screen 2 validates; Screen 3 (Aesthetic Treatment History) renders.
* **Narration**: *"On Screen three, the patient acknowledges cosmetic fee-for-service terms and cash-pay payment policies."*

### Step 1.15: Document Aesthetic Treatment History
* **Actor**: Patient
* **Stimulus**: Click `input#cf_treatment_history_hadNeurotoxin`, enter `2026-03-10` into `#cf_treatment_history_lastNeurotoxinDate`, `Botox Cosmetic` into `#cf_treatment_history_neurotoxinProduct`, and `Excellent response, no adverse events.` into `#cf_treatment_history_neurotoxinReaction`
* **Response**: Treatment history captured.

### Step 1.16: Advance to Screen 4: Clinical Safety Screening
* **Actor**: Patient
* **Stimulus**: Click `#cfPage_treatment_history button:has-text("Next")`
* **Response**: Screen 3 validates; Screen 4 (Safety Screening) renders.
* **Narration**: *"Screen four documents aesthetic history, noting prior treatments with positive outcomes and establishing baseline skin typing."*

### Step 1.17: Complete Clinical Safety Screening (Every Click & Field Documented)
* **Actor**: Patient (Elena Vance)
* **Screen Identity**: Screen 4 of 6 (UI Step 5 of 7: "Before We Treat" / Safety Screening in `intake-cf.html`)
* **Stimulus (Atomic Click Sequence)**:
  1. **Are you pregnant?**: Click `select#cf_safety_pregnancyStatus` and select option `No` (`value="No"`).
  2. **Are you breastfeeding?**: Click `select#cf_safety_breastfeeding` and select option `No` (`value="No"`). *(Mandatory required field)*
  3. **Any neuromuscular condition (myasthenia gravis, ALS)?**: Click `select#cf_safety_neuromuscularDisorder` and select option `No` (`value="No"`). *(Mandatory required field)*
  4. **Any infection, rash or active skin problem where you would be treated?**: Click `select#cf_safety_injectionSiteInfection` and select option `No` (`value="No"`). *(Mandatory required field)*
  5. **Blood thinners & Keloid Screening (Optional Checkboxes)**:
     - `input#cf_safety_bloodThinners`: Leave unchecked.
     - `input#cf_safety_keloidHistory`: Leave unchecked.
  6. **CRITICAL CLINICAL VALIDATION GATE — Allergies Declaration**:
     - **Target Element**: `input#cf_safety_allergyRows_nkda` (adjacent to label `<span style="color:#e53e3e;">NKDA — No Known Drug Allergies</span>`).
     - **Mandatory Click Action**: Move cursor to `input#cf_safety_allergyRows_nkda` and click to toggle `[✓] Checked`.
     - **Validation Rule**: The form enforces statutory allergy reconciliation. If the patient has no known allergies, this box **MUST be clicked**. If left unchecked and no allergen is added via `+ Add Allergy`, clicking `Next →` blocks form progression and triggers the red error toast:
       > `Please fix: Allergies — including lidocaine and latex is required`
     - Affirmative click triggers `CFForm.__alSync('cf_safety_allergyRows')`, setting hidden payload `cf_safety_allergyRows` to `[{"nkda":true}]` and clearing the validation blocker.
  7. **Current Medications & Supplements**:
     - Click `input#cf_safety_currentMedicationRows_q` and type `Multivitamin, Vitamin D3`.
     - Click button `Add` (`#cf_safety_currentMedicationRows_wrap button:has-text("Add")`). *(Alternatively, if taking none, leave empty as indicated by "No medications added yet. If you take none, leave this empty.")*
* **Response**:
  - All four contraindication select controls reflect `No`.
  - The NKDA checkbox shows `[✓] Checked` with red-highlighted border clearing.
  - Medication `Multivitamin, Vitamin D3` is added to the active table.
  - Clinical safety screening verifies zero contraindications.

### Step 1.18: Advance to Screen 5: Aesthetic Goals
* **Actor**: Patient
* **Stimulus**: Move cursor to and click `#cfPage_safety button:has-text("Next")` (or button selector `#cfPage_safety .btn-primary`)
* **Response**: Screen 4 validates with zero errors; collapses smoothly; Screen 5 (`#cfPage_goals` — Aesthetic & Wellness Goals) renders in viewport.
* **Narration**: *"Screen five conducts clinical safety screening, affirming no active skin lesions, no neuromuscular contraindications, and no known drug allergies."*

### Step 1.19: Specify Aesthetic & Wellness Goals
* **Actor**: Patient
* **Stimulus**: Enter `Glabellar frown lines, lateral canthal lines, and lip volume thinning.` into `textarea#cf_goals_primaryConcern` and `Natural facial rejuvenation, subtle lip definition, and overall wellness revitalization.` into `textarea#cf_goals_desiredOutcome`
* **Response**: Goals captured.

### Step 1.20: Advance to Screen 6: Statutory Consents & Regulatory Disclosures
* **Actor**: Patient
* **Stimulus**: Click `#cfPage_goals button:has-text("Next")`
* **Response**: Screen 5 collapses; Screen 6 (Consents, Regulatory Disclosures & Paper Verification Option) renders.
* **Narration**: *"Screen six captures aesthetic and wellness goals, selecting facial rejuvenation, lip definition, and vitality support."*

### Step 1.21: Opt for Paper General Consent at Clinic (Triggering REG-SCR-19)
* **Actor**: Patient
* **Stimulus**: In General Treatment Consent section, select **Request Physical Paper General Consent at Clinic** (opting out of digital general consent in portal, triggering regulatory screening blocker `[REG-SCR-19]`).
* **Response**: Option selected. System flags provisional registration for `REG-SCR-19` paper consent verification at clinic check-in.

### Step 1.22: Electronically Sign HIPAA Privacy Notice
* **Actor**: Patient
* **Stimulus**: Click `input#cf_consents_consentHipaa_agree`, enter `Elena Vance` into `input#cf_consents_consentHipaa_signer`, and click `button#cf_consents_consentHipaa_sign_btn`
* **Response**: HIPAA Notice certificate generates and displays `✓ SIGNED`.

### Step 1.23: Electronically Sign Clinical Photography Consent
* **Actor**: Patient
* **Stimulus**: Click `input#cf_consents_consentPhotography_agree`, enter `Elena Vance` into `input#cf_consents_consentPhotography_signer`, and click `button#cf_consents_consentPhotography_sign_btn`
* **Response**: Clinical Photography certificate generates and displays `✓ SIGNED`.

### Step 1.24: Select Tier 2 Usage Level (CHART_ONLY)
* **Actor**: Patient
* **Stimulus**: Select `CHART_ONLY` from `select#cf_consents_consentTier`
* **Response**: Usage tier locked to internal clinical chart documentation only.

### Step 1.25: Click "Images May Show My Face" Checkbox on Camera
* **Actor**: Patient
* **Stimulus**: Move cursor to `input#cf_consents_faceVisible` and click on camera. Box starts unchecked and turns visibly `[✓] Checked`.
* **Response**: Checkbox affirmatively checked.

### Step 1.26: Click "Registration Information Correct & Complete" Checkbox on Camera
* **Actor**: Patient
* **Stimulus**: Move cursor to `input#cf_consents_finalApproval` and click on camera. Box starts unchecked and turns visibly `[✓] Checked`.
* **Response**: Checkbox affirmatively checked. Both checkboxes verified checked simultaneously.

### Step 1.27: Click Send Registration Button
* **Actor**: Patient
* **Stimulus**: Click `#cfPage_consents button:has-text("Send Registration")`
* **Response**:
  * Network: `POST /api/portal/auth/register` creates portal user and establishment request.
  * System registers pending registration under Practice ID `bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`.
  * Dynamic Screening Engine evaluates intake submission and flags statutory screening blocker `[REG-SCR-19]` (Paper General Treatment Consent Verification Required).
  * Confirmation banner renders: *"Registration Received! Please see front desk upon arrival to verify physical paper consent."*
* **Narration**: *"On Screen seven, statutory consent agreements and a tiered media release are selected. Elena checks the required photo and completion acknowledgements on camera, signs the package, and submits the registration."*

---

## Stage 2: Front Desk Review & Screening Blocker Quarantine

> ### 🔒 [SYNC-BARRIER: scene_02_kanban_lane2_review & scene_03_attestation_chart_creation] · Dwell: ~8.2s + ~14.4s
> * **Visual Anchor**: Kanban Board — Lane 2: Registration Review (`[REG-SCR-19]`) & Registration Review Workstation (`portal_users_cf`).
> * **Clinical Invariant**: Screening blocker `REG-SCR-19` is strictly preserved and NEVER cleared before patient arrival at clinic.

### Step 2.1: Open Kanban Control Tower
* **Actor**: Front Desk Coordinator (Sarah Jenkins)
* **Stimulus**: Navigate browser to `http://127.0.0.1:8080/ui/kanban.html?practiceId=bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f&date=2026-10-11`
* **Response**: Kanban board renders. In **Lane 2: Registration Review** (`review_registration`), Elena Vance's card arrives displaying:
  * Title: `Elena Vance (DLP-SCR-66)`
  * Warning Chip: `▲ 1 Screening Blocker: [REG-SCR-19] Paper General Consent Verification Required`
* **Narration**: *"On the front-desk Kanban board, Elena's card arrives in Registration Review, flagged with a screening review blocker."*

### Step 2.2: Click Elena Vance Card in Lane 2 (Registration Review)
* **Actor**: Front Desk Coordinator
* **Stimulus**: Move cursor to and click `section[data-lane="review_registration"] .kanban-card:has-text("Elena")`
* **Response**: Right detail drawer (`#kanbanDetail`) slides open displaying patient summary, contact numbers, and screening blocker alert.

### Step 2.3: Click Review Registration Button in Drawer
* **Actor**: Front Desk Coordinator
* **Stimulus**: Click `#kanbanDetail a:has-text("Review registration")` (or `#kanbanDetail button:has-text("Review registration")`)
* **Response**: Navigates to Registration Review Workstation (`/ui/cf.html?formType=portal_users_cf&action=review&recordId=<portalUserId>&practiceId=...`).
* **Rendered View**: Workstation renders header `Record` (`Configuration: Portal User (default) v1.1`) with primary actions `Save Changes`, `Create Patient / Chart`, `Mark Registration Reviewed`, and secondary navigation tabs `Portal Account & Registration Review`, `Encounter Work 7`, and `Encounter Consents`.

---

### 🧠 Clinical & Architectural Reasoning: How Did We Got Here and Why Every Decision Was Made

#### 1. Provenance: How Did We Get to This Workstation Screen?
The workstation view (`Configuration: Portal User (default) v1.1`) represents the critical bridge between unverified remote patient intake and clinical chart establishment:
1. **Remote Intake Submission (Stage 1)**: Patient Elena Vance navigated the 7-screen patient self-service portal remotely from home. She entered her demographic identity, residential address, fee-for-service cosmetic terms, aesthetic history, clinical safety affirmations, and aesthetic rejuvenation goals.
2. **Statutory Blocker Activation (Screen 7)**: On Screen 7 (Consents), Elena checked the required media release ("Images may show my face") and completion affirmations on camera. However, under General Outpatient Treatment Consent, **she selected physical paper consent verification at the clinic** rather than signing electronically.
3. **Automated Screening Evaluation**: Upon submission, the PracticeForceOne Dynamic Screening Engine evaluated the package and flagged **Statutory Blocker `[REG-SCR-19]`** (*Paper General Treatment Consent Verification Required*).
4. **Kanban Ingestion (Lane 2)**: The intake packet was ingested into **Lane 2: Registration Review (`review_registration`)** on the front-desk Control Tower, tagged with the active red blocker chip.
5. **Workstation Launch**: Front Desk Coordinator Sarah Jenkins clicked Elena Vance's card in Lane 2 to open the drawer and selected **"Review registration"**, landing directly on the `Record` workstation shown in the verification record.

#### 2. Visual Context & Workstation Component Breakdown
The rendered review screen provides dedicated clinical governance controls:
* **Primary Action Toolbar**:
  * `Create Patient / Chart` (Primary Blue): Mints the master EHR chart UUID and promotes structured intake data into PostgreSQL.
  * `Mark Registration Reviewed`: Attests administrative demographic vetting and authorizes the record for calendar scheduling.
  * `Save Changes` & `Send Missing Forms to Portal`: Administrative tools to update records or request supplementary documentation.
  * `Open Patient Chart` & `Kanban`: Cross-navigation shortcuts to the clinical EHR and master operations board.
* **Secondary Navigation**:
  * `Portal Account & Registration Review` (Active Tab): Displays portal credentials, contact details, and screening warnings.
  * `Encounter Work 7`: Displays the 7 clinical encounter forms (GFE, Aesthetic Consult, Photography, Neurotoxin, Dermal Filler, IV Therapy, Discharge).
  * `Encounter Consents`: Displays statutory consent state and media tiers.
* **Screening Alerts & Encounter Warnings Panel**:
  * `Appointment Screening Clearance` toggle: Visual indicator of overall screening clearance state.
  * `Hard Gate Blockers (Must resolve before scheduling)`: Identifies active statutory blockers (`REG-SCR-19`).
  * `Pre-Encounter Clinical Safety Advisories`: Carries clinical history notes forward to rooming and provider intake.

#### 3. Clinical Decisions & Rationale at This Workstation

| Decision Point | Clinical & Administrative Action | Medical-Legal Rationale & Governing Standard |
|---|---|---|
| **Blocker `REG-SCR-19` Handling** | **PRESERVE BLOCKER** (Do NOT clear) | **Oklahoma Medical Practice Act (59 O.S. § 480 & Okla. Admin. Code § 435:10-7-11)**: Elena is registering remotely prior to the visit. Staff cannot attest to inspecting a physical paper document with a wet-ink signature or matching government photo ID until the patient physically presents at the clinic front desk. Clearing the blocker remotely would constitute a fraudulent/invalid legal attestation. |
| **Chart Creation** | **Click `Create Patient / Chart`** | **Single Front Door Architecture**: PracticeForceOne requires clinical charts to be minted directly from patient portal intake. This creates the permanent `patients` table record (`patient_id` UUID) in PostgreSQL, establishes identity linkage, and transfers allergies, medical conditions, and Fitzpatrick skin typing directly into the EHR without manual transcription errors. |
| **Registration Review** | **Click `Mark Registration Reviewed`** | **Administrative Intake Clearance**: Staff certifies that all demographic fields, residential addresses, emergency contacts, and payment agreements are complete and valid. This authorizes the card to progress from Lane 2 to **Lane 3: Appointment Needed (`patient_needs_schedule`)**, unblocking the master scheduling grid. |
| **Downstream Quarantine Invariant** | **Blocker Carried Forward to Arrival** | **Zero-Failure Gate Architecture**: Because `REG-SCR-19` remains active, when Elena arrives for her scheduled appointment, the system automatically intercepts the card and routes it into **Lane 5: Intake Incomplete (`intake_incomplete`)** with a `0m` wait clock reset. The patient is hard-blocked from being roomed or injected until staff conducts the physical in-person inspection and executes on-camera clearance at Check-In (Lane 6). |

---

### Step 2.4: Inspect Demographics & Active Statutory Blocker (Blocker Preserved)
* **Actor**: Front Desk Coordinator
* **Stimulus**: Review patient identity and demographics in `Portal Account & Registration Review` tab. Inspect `Screening Alerts & Encounter Warnings` section:
  * Assessment Bar: `Screening Assessment: 1 Critical Blocker`
  * Action Constraint: `🚫 Must resolve prior to rooming`
  * Blocker Card: `SAFETY SCREENING · [REG-SCR-19] · Paper General Treatment Consent Verification Required` — *Patient opted for physical paper general treatment consent verification at clinic. Inspect signed paper document on file, verify identity match, and attest clearance prior to rooming.*
* **Response**: Demographics verified; active screening blocker `REG-SCR-19` is preserved.
* **CRITICAL CLINICAL INVARIANT**: Blocker is **NOT** cleared at this stage. Because the patient registered remotely and has not yet arrived at the facility, statutory compliance cannot be attested in advance. Blocker remains strictly active.

### Step 2.5: Click Create Patient / Chart Action Button & Return to Kanban
* **Actor**: Front Desk Coordinator
* **Stimulus**: Click `button#btnCreatePatientChart, button:has-text("Create Patient / Chart")`
* **Response**:
  * Network: `POST /api/admin/portal-users/<id>/create-patient` creates permanent patient EHR in PostgreSQL with verified demographics and contact numbers.
  * Registration is marked reviewed and the establishment request is promoted to `review_status = 'approved'`.
  * System transitions back to `/ui/kanban.html?practiceId=...&date=2026-10-11`.
  * **Card Progression**: Elena Vance's card visibly advances to **Lane 3: Appointment Needed** (`patient_needs_schedule`), displaying the alert chip `▲ 1 Screening Blocker: [REG-SCR-19] Paper General Consent Verification Required`.
* **Narration**: *"Sarah clicks the card to inspect the intake details in the registration. In strict adherence to clinic governance, Sarah preserves the blocker, reviews all submitted demographic and consent data, and establishes the clinical chart."*

---

## Stage 3: Master Scheduling (Contiguous Gap Score Engine) via Kanban Drawer

> ### 🔒 [SYNC-BARRIER: scene_04_master_scheduling & scene_05_schedule_confirm] · Dwell: ~8.5s + ~6.6s
> * **Visual Anchor**: Kanban Board Lane 3 (`patient_needs_schedule`) ➔ Slide-out `#kanbanDetail` Drawer ➔ Master Scheduling Grid (`appointments_cf`) — Sunday, October 11, 2026.
> * **Zero Pause Rule**: Provider, service type, date, and slot are selected immediately upon entry without idle delay.
> * **🔒 CLINICAL GOVERNANCE INVARIANT: STRICT PROHIBITION OF DIRECT URL NAVIGATION**:
>   Under PracticeForceOne Clinical Operating Governance, clinic coordinators are **strictly prohibited** from jumping directly between workstation URLs or using browser bookmarks to bypass the Kanban board.
>   Every appointment scheduling event must originate from the patient's card drawer in Lane 3:
>   1. The coordinator must view the card in Lane 3: Appointment Needed.
>   2. The coordinator must click the card to slide open the right-hand `#kanbanDetail` drawer.
>   3. The coordinator must click `[ Schedule appointment ]` inside the drawer.
>   This traversal requirement preserves the clinical audit trail, enforces role-based access logging, ensures that active screening blockers (`REG-SCR-19`) are propagated into the scheduling state machine, and provides complete visual accountability in training and regulatory reviews.

### Step 3.1: Locate and Click Elena Vance Card in Lane 3: Appointment Needed
* **Actor**: Front Desk Coordinator (Sarah Jenkins)
* **Stimulus**: Move virtual cursor to Lane 3 and click Elena Vance's visit card:
  `section[data-lane="patient_needs_schedule"] .kanban-card:has-text("Elena")`
* **Response**:
  * Elena Vance's card highlights with an active focus border.
  * Right detail drawer (`#kanbanDetail`) slides smoothly into view.
  * Drawer header displays patient name `Elena Vance`, DOB `04/12/1988`, and phone `(405) 555-0166`.
  * Drawer body renders the `Scheduling` context block with the prominent blue action button:
    `<a class="btn btn-secondary" href="...">Schedule appointment</a>`

### Step 3.2: Click Schedule Appointment Inside Detail Drawer
* **Actor**: Front Desk Coordinator
* **Stimulus**: Move cursor to detail drawer and click action button:
  `#kanbanDetail a:has-text("Schedule appointment"), #kanbanDetail button:has-text("Schedule appointment")`
* **Response**:
  * Browser traverses from Kanban to the Master Scheduling Workstation:
    `/ui/cf.html?formType=appointments_cf&action=schedule&source=kanban&patientId=<id>&practiceId=<practiceId>&date=2026-10-11`
  * Pre-populates patient identity context (`patientId = 2d42c1d6-...`), facility context (`practiceId`), and date context (`2026-10-11`).
  * Renders `Gap Score™ Clinical Scheduling Workstation` with provider selection dropdown, service modality selector, and contiguous appointment timeline.
* **Narration**: *"Sarah navigates to Master Scheduling to book an appointment with Doctor Ravi Sundaram for today's date using the Contiguous Gap Score scheduling engine."*

### Step 3.3: Select Attending Provider: Dr. Ravi Sundaram, MD
* **Actor**: Front Desk Coordinator
* **Stimulus**: Select `Dr. Ravi Sundaram, MD` (`c38ca153-1576-46b0-bb02-e2d9b2cecfb4`) from `select#pfoGapScoreProviderSelect`
* **Response**: Calendar grid populates with Dr. Ravi Sundaram's daily schedule.

### Step 3.4: Select Service Modality
* **Actor**: Front Desk Coordinator
* **Stimulus**: Select `Aesthetic Consultation & Treatment (60 min)` from `select#pfoGapToolbarAppointmentType`
* **Response**: Modality and 60-minute duration selected.

### Step 3.5: Select Target Date on Calendar: Sunday, October 11, 2026
* **Actor**: Front Desk Coordinator
* **Stimulus**: Click date cell for October 11, 2026 (`.cf-day[day="2026-10-11"]`, `.cf-day[data-date="2026-10-11"]`, or `.cf-day.is-today`)
* **Response**: Timeline displays available contiguous time slots.

### Step 3.6: Select First Available Contiguous Slot
* **Actor**: Front Desk Coordinator
* **Stimulus**: Click first available time slot button: `button:has-text("Select Slot")`
* **Response**: Slot highlights with green border and Gap Score efficiency rating. Booking modal opens.

### Step 3.7: Enter Visit Reason
* **Actor**: Front Desk Coordinator
* **Stimulus**: Type `Multi-modal aesthetic consultation and treatment (Botox, Filler, IV Therapy)` into `textarea#pfoGapReason`
* **Response**: Visit reason populated.

### Step 3.8: Click Confirm Appointment Button
* **Actor**: Front Desk Coordinator
* **Stimulus**: Click `#pfoGapBookingForm button[type="submit"], button:has-text("Confirm Appointment")`
* **Response**:
  * Network: `POST /api/appointments` saves appointment for Sunday, October 11, 2026 with Dr. Ravi Sundaram.
  * Scheduling window closes; browser returns to `/ui/kanban.html`.
  * **Card Progression**: Elena Vance card advances to **Lane 4: Ready for Visit** (`patient_scheduled`), displaying:
    * Time badge: `⏱ 10:00 AM (60m) · Dr. Ravi Sundaram, MD`
    * Blocker chip: `▲ 1 Screening Blocker: [REG-SCR-19]`
* **Narration**: *"Sarah selects the provider and appointment type, selects the date on the calendar, and confirms the appointment."*

---

## Stage 4: Day-of-Visit Patient Arrival & Zero-Minute Clock Reset

> ### 🔒 [SYNC-BARRIER: scene_06_arrival_clock_reset] · Dwell: ~8.0s
> * **Visual Anchor**: Kanban Board — Lane 4 to Lane 5 Transition & `0m` Clock Reset.
> * **Governance Invariant**: Patient arrival resets the wait clock to `0m` and routes card directly into Lane 5: Intake Incomplete.

### Step 4.1: Locate Scheduled Card in Lane 4: Ready for Visit
* **Actor**: Front Desk Coordinator
* **Stimulus**: View Elena Vance card in Lane 4: Ready for Visit (`patient_scheduled`).
* **Response**: Card displays `10:00 AM · Dr. Ravi Sundaram, MD · Scheduled` with red alert chip `▲ 1 Screening Blocker: [REG-SCR-19]`.

### Step 4.2: Click Mark Arrived on Card Face
* **Actor**: Front Desk Coordinator
* **Stimulus**: Click `section[data-lane="patient_scheduled"] .kanban-card:has-text("Elena") button:has-text("Mark Arrived")` (or `button:has-text("Arrived")`)
* **Response**:
  * Network: `POST /api/appointments/<id>/arrive` updates `status: "arrived"`, `arrived_at: CURRENT_TIMESTAMP`.

### Step 4.3: Invariant Verification — Visit Clock Resets to 0:00
* **Actor**: System / Audit Inspector
* **Stimulus**: Inspect `.kanban-chip-wait` on Elena Vance card.
* **Response**: Wait time chip displays **`⏱ 0m wait` (or `0:00`)**. Elapsed waiting time is calculated strictly from `arrived_at`.

### Step 4.4: Blocker Routing — Card Transitions Directly to Intake Incomplete
* **Actor**: System / Kanban Workflow Engine
* **Stimulus**: Patient arrival triggered with active screening blocker `REG-SCR-19`.
* **Response**:
  * Because physical paper general consent verification is required to clear `REG-SCR-19`, card immediately transitions into **Lane 5: Intake Incomplete** (`intake_incomplete`).
  * Card in Lane 5 displays:
    * Title: `Elena Vance (DLP-SCR-66)`
    * Lane: `Intake Incomplete` (`intake_incomplete`)
    * Alert Badge: `▲ 1 Screening Blocker: [REG-SCR-19] Paper General Consent Verification Required`
    * Action Button: `[ Check-In ➔ ]`
    * Wait Time: `0m`
* **Narration**: *"When the patient arrives at the clinic, the visit card immediately routes to Intake Incomplete, and the clock resets."*

---

## Stage 5: Front Desk Identity Verification & Blocker Clearance

> ### 🔒 [SYNC-BARRIER: scene_07_checkin_blocker_clearance] · Dwell: ~9.8s
> * **Visual Anchor**: Check-In Custom Form (`checkin_cf`) with Visible Blocker Clearance.
> * **Clinical Standard**: On-camera physical photo ID inspection, paper consent verification, and attestation clearance.

### Step 5.1: Open Check-In from Card in Intake Incomplete
* **Actor**: Front Desk Coordinator (Sarah Jenkins)
* **Stimulus**: Click `section[data-lane="intake_incomplete"] .kanban-card:has-text("Elena") button:has-text("Check-In")` (or open detail drawer and click `[ Complete Check-In ]`)
* **Response**:
  * Check-In workstation opens in browser (`/ui/cf.html?formType=checkin_cf&recordId=<apptId>&practiceId=...`).
  * Top screening banner `#cfScreeningBannerHost` renders displaying:
    * Assessment Bar: `Screening Assessment: 🔴 1 Critical Blocker · 🚫 Must resolve prior to rooming`
    * Blocker Card: `SAFETY SCREENING · [REG-SCR-19] · Paper General Treatment Consent Verification Required` — *Patient opted for physical paper general treatment consent verification at clinic. Inspect signed paper document on file, verify identity match, and attest clearance prior to rooming.*

### Step 5.2: Verify Government Photo ID at Check-In Desk
* **Actor**: Front Desk Coordinator
* **Stimulus**: Move cursor to `input#cf_checkin_photoIdVerified` (or `input#photoIdVerified`) and click on camera.
* **Response**: Checkbox toggles to checked (`true`). Green checkmark renders confirming standard physical government driver's license inspection matching Elena Vance (`DOB: 1988-04-12`).

### Step 5.3: Review Signed Physical Paper General Consent
* **Actor**: Front Desk Coordinator
* **Stimulus**: Review the physical paper General Treatment Consent executed by Elena Vance on clinic clipboard, verifying patient signature and today's date.
* **Response**: Physical paper document matches patient chart.

### Step 5.4: Resolve Screening Blocker via Attestation Button (Visible On Camera)
* **Actor**: Front Desk Coordinator
* **Stimulus**: Move cursor to the active `[REG-SCR-19]` card in `#cfScreeningBannerHost` and click `button:has-text("Attest Verified & Clear")` (`#btnAttestScreening`) live on camera.
* **Response**:
  * Blocker card transitions from red quarantine to emerald resolved state on camera:
    * Badge: `✓ All Screening Rules Cleared`
    * Resolved Card: `✓ RESOLVED · [REG-SCR-19] Paper General Treatment Consent Verification Required — Sarah Jenkins · Just now`
  * System records screening resolution: `Attested and verified by staff: Physical paper General Treatment Consent executed and verified on file`.

### Step 5.5: Confirm Payment Card on File
* **Actor**: Front Desk Coordinator
* **Stimulus**: Click `input#cf_checkin_cashPayAcknowledged` (or `input#chk_payment_card_on_file`)
* **Response**: Payment card and cash-pay acknowledgment confirmed.

### Step 5.6: Click Ready for Rooming Action Button
* **Actor**: Front Desk Coordinator
* **Stimulus**: Click `button#btnReadyForRooming` (or `button:has-text("Ready for Rooming")`)
* **Response**:
  * Network: `PUT /api/appointments/<id>` updates status to `checked_in` (`ready_for_intake`).
  * Check-In workstation saves and redirects to `/ui/kanban.html`.
  * **Card Progression**: Elena Vance card advances to **Lane 6: Ready for Treatment Room** (`ready_for_intake`) with blocker cleared.
* **Narration**: *"Sarah reviews the license on file, confirms identity matching, resolves the screening blocker on camera, and completes front-desk check-in."*

---

## Stage 6: Room Assignment & Clinical Rooming Handoff

> ### 🔒 [SYNC-BARRIER: scene_08_treatment_rooming] · Dwell: ~10.0s
> * **Visual Anchor**: Kanban Board — Lane 6 to Lane 7 Transition with Visible Room Assignment.
> * **Founder Mandate**: Card must be clicked in Ready for Treatment Room, room assigned, Send to Room clicked, and shown moving to Ready for Encounter with room chip. No direct URL bypass.

### Step 6.1: Click Elena Vance Card in Lane 6: Ready for Treatment Room
* **Actor**: Clinical Staff (Sarah Jenkins, RN)
* **Stimulus**: On the Kanban board, click `section[data-lane="ready_for_intake"] .kanban-card:has-text("Elena")`
* **Response**: Right detail drawer (`#kanbanDetail`) slides open displaying room assignment controls.

### Step 6.2: Assign Treatment Room 1
* **Actor**: Clinical Staff
* **Stimulus**: Select `Treatment Room 1` from room dropdown (`#kanbanDetail select[name="room"]` or `#kanbanDetail select`)
* **Response**: Dropdown updates to `Treatment Room 1`.

### Step 6.3: Click Send to Room Button (Visible Board Transition)
* **Actor**: Clinical Staff
* **Stimulus**: Click `#kanbanDetail button:has-text("Send to Room")`
* **Response**:
  * Network: `PUT /api/appointments/<id>` updates `room_number = 'Treatment Room 1'`.
  * Card VISIBLY animates across the board from Lane 6 into **Lane 7: Ready for Encounter** (`ready_to_encounter`), displaying the room chip `Treatment Room 1`.
  * The camera dwells on the card in Lane 7 before launching the encounter.

### Step 6.4: Click Start Encounter Action
* **Actor**: Clinical Staff
* **Stimulus**: Open card in Lane 7 and click `#kanbanDetail a:has-text("Start Encounter"), button:has-text("Start Encounter")`
* **Response**:
  * Network: `POST /api/encounters` creates clinical encounter.
  * Browser opens Encounter Custom Form (`/ui/encounter-cf.html?recordId=<encId>&patientId=<patId>&practiceId=...`).
* **Narration**: *"Sarah selects the card in Ready for Treatment Room, assigns Treatment Room 1, and clicks Send to Room, visibly moving the card to Ready for Encounter."*

---

## Stage 7: Clinical Intake & Baseline Vitals (First-Tab Enforcement)

> ### 🔒 [SYNC-BARRIER: scene_09_vitals_intake] · Dwell: ~10.4s
> * **Visual Anchor**: Encounter Workstation (`encounter-cf.html`) — Tab 0 First Tab & Clinical Intake Tab.
> * **First-Tab Invariant**: Workstation opens strictly on the first tab (`Encounter`). Zero spoken vital values in narrative.

### Step 7.1: Encounter Opens Strictly on First Tab
* **Actor**: Clinical Staff
* **Stimulus**: Inspect browser upon encounter loading.
* **Response**: Workstation opens strictly on Tab 0: `Encounter`, displaying patient demographic banner, chief complaint (`Facial rejuvenation, lip enhancement, and IV wellness therapy`), and attending provider Dr. Ravi Sundaram.

### Step 7.2: Switch to Clinical Intake Tab
* **Actor**: Treating Clinician (Sarah Jenkins, RN)
* **Stimulus**: Click `button.cf-tab[data-tab="intake"]` (or `button:has-text("Intake / Vitals")`)
* **Response**: Clinical Intake panel activates displaying vitals inputs and allergy reconciliation.

### Step 7.3: Enter Systolic & Diastolic Blood Pressure
* **Actor**: Treating Clinician
* **Stimulus**: Type `118` into `input#cf_vitals_systolicBp` and `74` into `input#cf_vitals_diastolicBp`
* **Response**: Blood pressure displays `118/74 mmHg`.

### Step 7.4: Enter Heart Rate & Temperature
* **Actor**: Treating Clinician
* **Stimulus**: Type `68` into `input#cf_vitals_heartRate` and `98.6` into `input#cf_vitals_temperatureF`
* **Response**: Heart rate displays `68 bpm`; temperature displays `98.6 °F`.

### Step 7.5: Enter Oxygen Saturation, Respiratory Rate & Pain Score
* **Actor**: Treating Clinician
* **Stimulus**: Type `99` into `input#cf_vitals_oxygenSaturation`, `16` into `input#cf_vitals_respiratoryRate`, and `0` into `input#cf_vitals_painScore`
* **Response**: Oxygen saturation displays `99%`; respiratory rate displays `16`; pain score displays `0/10`.

### Step 7.6: Confirm Allergy Status (NKDA)
* **Actor**: Treating Clinician
* **Stimulus**: Inspect allergy verification chip.
* **Response**: Confirms `No Known Drug Allergies (NKDA)`.

### Step 7.7: Click Save Vitals Button
* **Actor**: Treating Clinician
* **Stimulus**: Click `button#cfSaveVitalsBtn, button:has-text("Save Vitals")`
* **Response**:
  * Network: `POST /api/clinical/vitals` saves vitals to `encounter_vitals`.
  * Header displays vitals chip: `BP: 118/74 · HR: 68 · Temp: 98.6°F · SpO2: 99% · NKDA`.

### Step 7.8: Click Ready for Provider Handoff Button (Zero Pause)
* **Actor**: Treating Clinician
* **Stimulus**: Click `button#btnReadyForProvider, button:has-text("Ready for Provider")`
* **Response**:
  * Network: `PUT /api/encounters/<id>` updates status to `ready_for_provider`.
  * Status chip updates.
* **NO-PAUSE RULE**: The click occurs as the scene narration concludes. Zero idle dead air; the attending provider scene opens immediately.
* **Narration**: *"In the encounter workstation, Sarah switches to the Clinical Intake tab to document baseline vitals and confirm allergy status before initiating provider handoff."*

---

## Stage 8: Attending Provider Encounter — Aesthetics Form Inclusion (GFE, Aesthetic Consult & Botox Treatment)

> ### 🔒 [SYNC-BARRIER: scene_10_good_faith_exam through scene_16_encounter_sign_lock] · Total Dwell: ~110.0s
> * **Visual Anchor**: Encounter Workstation (`encounter-cf.html`) — Tab 3: `Encounter Work`, Aesthetics Form Inclusion via CDIE Action Center & Forms Search & Repository Catalog (`.cf-forms-catalog-widget`), Full Interactive **Good Faith Exam (`doc_good_faith_exam_cf`)**, Full Interactive **Aesthetic Consultation (`doc_aesthetic_consultation_cf`)**, **Botox Neuromodulator Treatment (`doc_neuromodulator_treatment_cf` / `#pfoTreatmentHost`)**, and Cryptographic Electronic Signature.
> * **Encounter & Aesthetics Form Inclusion Architecture**:
>   1. **Stage 7 Handoff**: Following pre-provider rooming and baseline vitals on Tab 1 (`Intake / Vitals`), the clinician clicks `Ready for Provider` (`button#btnReadyForProvider`) with zero pause.
>   2. **Switching to Tab 3 (`Encounter Work`)**: The Attending Physician (**Dr. Ravi Sundaram, MD**) and Treating Clinician (**Sarah Jenkins, RN**) click **Tab 3: `Encounter Work`** (`button.cf-tab[data-tab="documentation"]`).
>   3. **Aesthetics Form Inclusion in Encounter**: Inside `Encounter Work`, Aesthetics clinical forms are surfaced, attached, and launched directly from the Encounter via two integrated mechanisms:
>      - **Pathway A — Clinical Documentation Intelligence Engine (CDIE) Action Center (`#cf_sec_documentationEngine` / "What this visit needs")**:
>        - Evaluates `/api/documentation-recommendations?encounterId=<encId>`.
>        - Rule `AES-R-008` (`AES-GFE-MISSING`, priority `BLOCKS_TREATMENT`) surfaces **`Examine and authorize this treatment`** -> `destinationFormType: doc_good_faith_exam_cf` with primary action button **`Complete Good Faith Exam`** (`button[data-doc-rec-goto]`).
>        - Rule `AES-R-001` surfaces **`Document Aesthetic Consultation & Treatment Plan`** -> `destinationFormType: doc_aesthetic_consultation_cf`.
>      - **Pathway B — Forms Search & Repository Catalog (`.cf-forms-catalog-widget` / `#cf_documentation_formsCatalogSearchMount`)**:
>        - Clinician filters by the **`Aesthetics`** specialty pill (`button[data-specialty="Aesthetics"]` or `select#cfFormsCatalogSpecialtySelect` -> `Aesthetics`) or types into `input#cfFormsCatalogSearchInput`.
>        - Clicking **`+ Attach to Visit`** (`button.btn-attach-catalog[data-form-type="..."]`) binds the form to the encounter (`✓ Attached` badge).
>        - Clicking **`Launch ↗`** (`a[href*="formType=doc_good_faith_exam_cf"]` / `a[href*="formType=doc_aesthetic_consultation_cf"]`) opens the full-capability interactive Custom Form (`/ui/cf.html?formType=...&encounterId=<encId>&patientId=<patId>&practiceId=<practiceId>`) composed from `module-library.json` (`libraryVersion: 2.5`) and backed by `POST / PUT /api/clinical-documents`.
> * **Zero Banned Words**: Exactly **0 occurrences** of the words *"record"* and *"records"* across all spoken narration and instructions.

### Navigation: Switch to Tab 3: Encounter Work & Filter Aesthetics Form Inclusion
* **Actor**: Attending Physician (Dr. Ravi Sundaram, MD) / Treating Clinician (Sarah Jenkins, RN)
* **Stimulus**:
  1. Move cursor to top tab navigation bar (`nav#cfDetailTabs`) and click `button.cf-tab:has-text("Encounter Work")` (selector: `button.cf-tab[data-tab="documentation"]`).
  2. Scroll to the **Forms Search & Repository Catalog** widget (`.cf-forms-catalog-widget`) and click the **`Aesthetics`** specialty filter pill (`button[data-specialty="Aesthetics"]` or select `Aesthetics` in `select#cfFormsCatalogSpecialtySelect`).
* **Response**:
  - Tab 3 activates and highlights in royal blue (`class="cf-tab active"`).
  - `#cfPage_documentation` displays:
    1. **CDIE Action Center ("What this visit needs")** showing active Aesthetic governance rules (`AES-R-008` Good Faith Exam and `AES-R-001` Aesthetic Consultation).
    2. **Forms Search & Repository Catalog** filtered to the **Aesthetics** suite (`doc_good_faith_exam_cf`, `doc_aesthetic_consultation_cf`, `aesthetic_photos_cf`, `doc_neuromodulator_treatment_cf`, `doc_dermal_filler_treatment_cf`, `aesthetic_injection_log_cf`, `doc_wellness_therapy_cf`).
    3. **Treatment Photographs & Dose Mapping** (`#treatmentPhotos` and `#pfoPhotosHost`).
    4. **MedSpa Treatment Surface** (`#pfoTreatmentHost`).
    5. **Documents on this visit** (`#documentsFiled`).

---

### Form 1: Physician Good Faith Exam (GFE) (`doc_good_faith_exam_cf`) — Full 3-Module Capability

> ### 🔒 [SYNC-BARRIER: scene_10_good_faith_exam] · Dwell: ~22.0s
> * **Visual Anchor**: Encounter Aesthetics Form Inclusion -> Full Interactive **Good Faith Exam Workstation (`doc_good_faith_exam_cf`)**.
> * **Schema & Composition**: `pfo-cf-v1` · `documentType: AUTHORIZATION` · `instantiatedBy: ["AES-R-008"]` · Composed of **3 Canonical Clinical Modules** (`pre_procedure_screening`, `skin_assessment`, `standing_authorization`).
> * **Completion Conditions**: `gfe.approved_area exists`, `gfe.expiry exists`, `assessmentReviewed`, `signature.authorizing_provider`.

### Step 8.1: Attach & Launch Good Faith Exam from Aesthetics Form Inclusion in Encounter
* **Actor**: Attending Physician (Dr. Ravi Sundaram, MD)
* **Screen Identity**: Encounter Workstation (`encounter-cf.html` -> Tab 3 `Encounter Work`)
* **Stimulus (Atomic Cursor Click Sequence on Encounter Form)**:
  1. **Click 1 — Filter or Inspect Aesthetics Catalog**:
     - In `.cf-forms-catalog-widget`, verify the `Aesthetics` specialty filter is active (or type `Good Faith Exam` into `input#cfFormsCatalogSearchInput`).
     - Locate the **Good Faith Exam** (`doc_good_faith_exam_cf`) card in `#cfFormsCatalogGrid`.
  2. **Click 2 — Attach Form to Encounter**:
     - Click **`+ Attach to Visit`** (`button.btn-attach-catalog[data-form-type="doc_good_faith_exam_cf"]`).
     - Response: Button updates to emerald **`✓ Attached`** and registers the form in the encounter's active documentation stack.
  3. **Click 3 — Launch Full Interactive GFE Form**:
     - Click the blue **`Launch ↗`** button on the Good Faith Exam card (`.cf-forms-catalog-widget [data-form-type="doc_good_faith_exam_cf"] a:has-text("Launch ↗")` or click `button[data-doc-rec-goto]` **`Complete Good Faith Exam`** in the CDIE Action Center).
* **Response**:
  - Opens `/ui/cf.html?formType=doc_good_faith_exam_cf&encounterId=<encId>&patientId=<patId>&practiceId=<practiceId>` in interactive workstation view.
  - Header displays **`Good Faith Exam`** bound to patient `Elena Vance` and attending physician `Dr. Ravi Sundaram, MD`.
  - Renders all **3 clinical modules** (`Pre Procedure Screening`, `Skin Assessment`, and `Standing Authorization`).

### Step 8.2: Module 1 — Complete Pre-Procedure Screening (`pre_procedure_screening`)
* **Actor**: Attending Physician (Dr. Ravi Sundaram, MD)
* **Stimulus**: In Section 1 (**`Pre Procedure Screening`**, 2-column layout), populate every field to demonstrate full screening capability:
  1. **Screening Question Set (`select#cf_pre_procedure_screening_questionSet`)**:
     - Select `NEUROMODULATOR` (*Neuromodulator Safety Screening*).
  2. **Screening Responses (`#cf_pre_procedure_screening_responses` / `questionSetResponses` widget)**:
     - Affirm negative responses across all statutory neuromodulator screening questions:
       * *Pregnancy or active lactation*: `No`
       * *Neuromuscular junction disorders (Myasthenia Gravis, Eaton-Lambert, ALS)*: `No`
       * *Active infection, inflammation, or dermatosis at planned injection sites*: `No`
       * *Hypersensitivity to botulinum toxin type A or human albumin*: `No`
       * *Concurrent aminoglycoside antibiotics or cholinesterase inhibitors*: `No`
       * *Baseline eyelid ptosis, brow ptosis, or cranial nerve V/VII asymmetry*: `No`
  3. **Cleared to Proceed (`input#cf_pre_procedure_screening_clearedToProceed`, checkbox)**:
     - Click checkbox on camera -> **`[✓] Checked`** (emits clinical evidence token `screening.cleared`).
  4. **Blocking Findings (`textarea#cf_pre_procedure_screening_blockingFindings`)**:
     - Type: `None. Cranial nerves V and VII intact bilaterally with symmetric frontalis, corrugator, procerus, and orbicularis oculi excursion. Zero baseline lid or brow ptosis. Cleared to proceed.`
* **Response**: Module 1 (`pre_procedure_screening`) validates complete and emits `screening.cleared = true`.

### Step 8.3: Module 2 — Complete Comprehensive Skin Assessment (`skin_assessment`)
* **Actor**: Attending Physician (Dr. Ravi Sundaram, MD)
* **Stimulus**: Scroll to Section 2 (**`Skin Assessment`**, 2-column layout) and exercise every dermatologic classification control:
  1. **Fitzpatrick Skin Type (`select#cf_skin_assessment_fitzpatrickType`)**:
     - Select `III` (*III — sometimes burns, tans uniformly*).
  2. **Glogau Photoaging Scale (`select#cf_skin_assessment_glogauType`)**:
     - Select `II` (*II — wrinkles in motion*).
  3. **Baumann Skin Type (`input#cf_skin_assessment_baumannType`)**:
     - Type: `OSNT (Oily, Sensitive, Non-Pigmented, Tight) — hyperdynamic upper-third expression rhytids`.
  4. **Current Skincare Regimen (`textarea#cf_skin_assessment_currentRegimen`)**:
     - Type: `Gentle ceramide cleanser AM/PM, Vitamin C antioxidant serum AM, broad-spectrum mineral SPF 50 daily, hyaluronic acid barrier moisturizer PM.`
  5. **Active Topicals in Use (`#cf_skin_assessment_activeIngredients`, multiselect)**:
     - Select `VITAMIN_C` (verifying retinoids/tretinoin held 7 days pre-procedure).
  6. **Recent Sun / Tanning Exposure (`select#cf_skin_assessment_sunExposure`)**:
     - Select `MINIMAL`.
  7. **Pigmentation Concerns (`#cf_skin_assessment_pigmentationConcerns`, multiselect)**:
     - Select `NONE`.
  8. **Scarring Tendency (`select#cf_skin_assessment_scarringTendency`)**:
     - Select `NORMAL` (no hypertrophic or keloid history).
  9. **On Photosensitising Medications (`input#cf_skin_assessment_photosensitisingMeds`, checkbox)**:
     - Verify unchecked (`false`).
* **Response**: Module 2 (`skin_assessment`) captures complete baseline dermatologic phenotyping.

### Step 8.4: Module 3 — Execute Standing Authorization & Scope Grants (`standing_authorization`)
* **Actor**: Attending Physician (Dr. Ravi Sundaram, MD)
* **Stimulus**: Scroll to Section 3 (**`Standing Authorization`**, 2-column layout) and complete all statutory delegation and scope parameters (59 O.S. § 480):
  1. **Authorization Type (`select#cf_standing_authorization_main_authorizationType`)**:
     - Select `GOOD_FAITH_EXAM` (*Good Faith Exam (aesthetics)*).
  2. **Subject Scope (`select#cf_standing_authorization_main_subjectScope`)**:
     - Select `PATIENT` (*This patient*).
  3. **Patient (`#cf_standing_authorization_main_patientId`)**:
     - Verify bound to `Elena Vance`.
  4. **Authorizing Provider (`#cf_standing_authorization_main_authorizingProvider`)**:
     - Select / verify `Dr. Ravi Sundaram, MD` (`c38ca153-1576-46b0-bb02-e2d9b2cecfb4`).
  5. **Exam Date (`input#cf_standing_authorization_main_examDate`)**:
     - Enter `2026-10-11`.
  6. **Valid From (`input#cf_standing_authorization_main_validFrom`)**:
     - Enter `2026-10-11`.
  7. **Valid Through (`input#cf_standing_authorization_main_validThrough`)**:
     - Enter `2027-10-11` (365-day statutory standing validity; emits `gfe.expiry`).
  8. **Intake / History Reviewed (`input#cf_standing_authorization_main_assessmentReviewed`, checkbox)**:
     - Click checkbox on camera -> **`[✓] Checked`**.
  9. **Contraindications Found (`textarea#cf_standing_authorization_main_contraindicationsFound`)**:
     - Type: `None. Patient medically cleared for cosmetic neuromodulator therapy, hyaluronic acid dermal filler, and intravenous micronutrient hydration.`
  10. **Authorized Scope Grants (`#cf_standing_authorization_main_scopeGrants` / `grantSet` widget)**:
      - Add/select authorized treatment modalities and anatomical regions (emitting `gfe.approved_area` and `gfe.active`):
        * `COSMETIC_NEUROTOXIN`: `Glabellar Complex (Procerus & Bilateral Corrugator Supercilii), Frontalis (Forehead), Bilateral Lateral Canthal Lines (Orbicularis Oculi)`
        * `DERMAL_FILLER`: `Upper & Lower Vermilion Border / Perioral Mucosal Lip`
        * `IV_HYDRATION`: `Peripheral IV Micronutrient & Antioxidant Wellness Therapy`
  11. **Delegated Clinician Roles (`#cf_standing_authorization_main_delegationRoles`, multiselect)**:
      - Select `MD`, `RN`, `NP`, `PA` (authorizing Aesthetic Injector **Sarah Jenkins, RN** to administer under physician standing order).
  12. **Clinical Limits (`#cf_standing_authorization_main_limits` / `limitSet` widget)**:
      - Enter: `Max 64 Units onabotulinumtoxinA per session (min 12-week interval); Max 2.0 mL cross-linked HA filler per session.`

### Step 8.5: Save & Cryptographically Sign Good Faith Exam
* **Actor**: Attending Physician (Dr. Ravi Sundaram, MD)
* **Stimulus**: Click **`Save & Sign`** / **`Sign & Authorize`** (`button#cfSaveBtn, button#btnSignGFE, button:has-text("Save")`)
* **Response**:
  - Network: `POST /api/clinical-documents` persists `doc_good_faith_exam_cf` with `status: "signed"` and all 3 module payloads.
  - Emits clinical evidence tokens `gfe.active`, `gfe.approved_area`, `gfe.expiry`, and `screening.cleared`.
  - Reconciles CDIE rule `AES-R-008` (`Examine and authorize this treatment` -> `✓ Satisfied`) and lists `Good Faith Exam (Signed)` under `#documentsFiled` in the Encounter workstation.
* **Narration**: *"From the Encounter Work tab, Doctor Ravi Sundaram launches the Good Faith Exam from the Aesthetics form catalog. He completes the pre-procedure neuromodulator screening, documents the Fitzpatrick and Glogau skin assessment, and executes the standing authorization granting clinical clearance and RN delegation."*

---

### Form 2: Aesthetic Consultation (`doc_aesthetic_consultation_cf`) — Full 7-Module Capability

> ### 🔒 [SYNC-BARRIER: scene_11_aesthetic_consultation] · Dwell: ~24.0s
> * **Visual Anchor**: Encounter Aesthetics Form Inclusion -> Full Interactive **Aesthetic Consultation Workstation (`doc_aesthetic_consultation_cf`)**.
> * **Schema & Composition**: `pfo-cf-v1` · `documentType: CONSULT_NOTE` · `instantiatedBy: ["AES-R-001"]` · Composed of **7 Canonical Clinical Modules** (`hpi`, `skin_assessment`, `clinical_photography`, `pre_procedure_screening`, `consultation_and_quote`, `assessment_plan`, `patient_education`).
> * **Completion Conditions**: `consult.recommendation exists` (plus `consult.quote` and `consult.decision`).

### Step 8.6: Attach & Launch Aesthetic Consultation from Aesthetics Form Inclusion in Encounter
* **Actor**: Attending Physician (Dr. Ravi Sundaram, MD) / Treating Clinician (Sarah Jenkins, RN)
* **Screen Identity**: Encounter Workstation (`encounter-cf.html` -> Tab 3 `Encounter Work`)
* **Stimulus (Atomic Cursor Click Sequence on Encounter Form)**:
  1. **Click 1 — Locate Aesthetic Consultation in Catalog**:
     - In `.cf-forms-catalog-widget` (filtered to `Aesthetics`), locate the **Aesthetic Consultation** (`doc_aesthetic_consultation_cf`) card.
  2. **Click 2 — Attach Form to Visit**:
     - Click **`+ Attach to Visit`** (`button.btn-attach-catalog[data-form-type="doc_aesthetic_consultation_cf"]`) -> toggles to **`✓ Attached`**.
  3. **Click 3 — Launch Full Interactive Aesthetic Consultation Form**:
     - Click **`Launch ↗`** (`.cf-forms-catalog-widget [data-form-type="doc_aesthetic_consultation_cf"] a:has-text("Launch ↗")`).
* **Response**:
  - Opens `/ui/cf.html?formType=doc_aesthetic_consultation_cf&encounterId=<encId>&patientId=<patId>&practiceId=<practiceId>`.
  - Renders all **7 clinical modules** in a structured single-page clinical workstation:
    1. `History of Present Illness` (`hpi`)
    2. `Skin Assessment` (`skin_assessment`)
    3. `Clinical Photography` (`clinical_photography`)
    4. `Pre Procedure Screening` (`pre_procedure_screening`)
    5. `Consultation And Quote` (`consultation_and_quote`)
    6. `Assessment & Plan` (`assessment_plan`)
    7. `Patient Education & Follow-Up` (`patient_education`)

### Step 8.7: Module 1 — Document History of Present Illness (`hpi`)
* **Actor**: Treating Clinician (Sarah Jenkins, RN) / Attending Physician (Dr. Ravi Sundaram, MD)
* **Stimulus**: In Section 1 (**`History of Present Illness`**, 2-column layout), populate all 11 structured HPI elements:
  1. **Chief Complaint (`input#cf_hpi_chiefComplaint`)**: `Dynamic glabellar frown lines, horizontal forehead rhytids, lateral canthal crow's feet, and perioral lip volume refinement`
  2. **Onset (`input#cf_hpi_onset`)**: `Gradual progression over 3 years; prior neurotoxin effect from 7 months ago has fully resolved`
  3. **Duration (`input#cf_hpi_duration`)**: `3 years (last neurotoxin treatment March 2026)`
  4. **Location (`input#cf_hpi_location`)**: `Upper facial third (glabella, frontalis, bilateral lateral canthus) and vermilion lip border`
  5. **Quality (`input#cf_hpi_quality`)**: `Hyperdynamic muscular contraction rhytids accentuated on animation with mild static etching at rest`
  6. **Severity (`input#cf_hpi_severity`, 0–10)**: `6`
  7. **Timing (`input#cf_hpi_timing`)**: `Continuous with facial expression and brow elevation`
  8. **Context (`input#cf_hpi_context`)**: `Elective cash-pay aesthetic rejuvenation consultation`
  9. **Modifying Factors (`input#cf_hpi_modifyingFactors`)**: `Previously responded well to Botox Cosmetic without brow heaviness or lid ptosis`
  10. **Associated Symptoms (`input#cf_hpi_associatedSymptoms`)**: `Denies headache, diplopia, dry eye, dysphagia, or neuromuscular weakness`
  11. **HPI Narrative (`textarea#cf_hpi_hpi`)**: `38-year-old female presenting for comprehensive upper-face neuromodulator rejuvenation and subtle vermilion lip refinement. Patient desires softening of glabellar '11' lines, horizontal forehead lines, and lateral canthal crow's feet while preserving natural brow arch and expressive mobility.`
* **Response**: Module 1 (`hpi`) completed.

### Step 8.8: Module 2 & Module 3 — Verify Skin Assessment (`skin_assessment`) & Baseline Clinical Photography (`clinical_photography`)
* **Actor**: Treating Clinician
* **Stimulus**:
  1. **In Section 2 (`Skin Assessment`)**:
     - Confirm synchronized dermatologic profile: `fitzpatrickType = III`, `glogauType = II`, `baumannType = OSNT`, `activeIngredients = VITAMIN_C`, `sunExposure = MINIMAL`, `pigmentationConcerns = NONE`, `scarringTendency = NORMAL`, `photosensitisingMeds = false`.
  2. **In Section 3 (`Clinical Photography`)**:
     - **Angle Set (`select#cf_clinical_photography_angleSet`)**: Select `FACE_5_VIEW` (*Face 5-View: Frontal, Left 45°, Right 45°, Left 90°, Right 90°*).
     - **Phase (`select#cf_clinical_photography_phase`)**: Select `BEFORE` (pre-treatment baseline).
     - **Images (`#cf_clinical_photography_images` media gallery)**: Verify all 5 standardized baseline angles attached with `CHART_ONLY` Tier 2 privacy watermark.
     - **Scale Reference Present (`input#cf_clinical_photography_scaleReferencePresent`, checkbox)**: Click to check **`[✓] Checked`**.
     - **Lighting Profile (`input#cf_clinical_photography_lightingProfile`)**: Type `Calibrated 5600K Dual-Diffused Ring Strobe · Frankfort Horizontal Plane Aligned`.
* **Response**: Modules 2 and 3 validated with `photo.before` clinical evidence token emitted.

### Step 8.9: Module 4 & Module 5 — Complete Pre-Procedure Screening (`pre_procedure_screening`) & Consultation and Quote (`consultation_and_quote`)
* **Actor**: Treating Clinician
* **Stimulus**:
  1. **In Section 4 (`Pre Procedure Screening`)**:
     - Confirm `questionSet = NEUROMODULATOR`, all screening items negative, `clearedToProceed = [✓] Checked`, and `blockingFindings = "None — active 1-year GFE clearance signed by Dr. Ravi Sundaram, MD."`
  2. **In Section 5 (`Consultation And Quote`, 2-column layout)**:
     - **Presenting Concerns (`textarea#cf_consultation_and_quote_presentingConcerns`)**:
       Type: `Hyperdynamic glabellar frown complex, horizontal frontalis creases, bilateral crow's feet, and upper/lower vermilion lip definition.`
     - **Areas of Interest (`input#cf_consultation_and_quote_areasOfInterest`)**:
       Type: `Glabella (Procerus & Corrugators), Frontalis, Lateral Canthal Lines, Lips (Vermilion Border)`
     - **Timeline / Event (`input#cf_consultation_and_quote_timeline`)**:
       Type: `Same-day treatment today; 14-day peak neuromodulator review; 12-week maintenance schedule`
     - **Clinical Recommendation (`textarea#cf_consultation_and_quote_recommendation`)**:
       Type: `Administer 36 Units Botox Cosmetic (onabotulinumtoxinA): 12U Glabellar complex (4U procerus, 4U left corrugator, 4U right corrugator), 12U Frontalis across 6 upper/mid forehead sites (>2.0 cm above orbital rim), and 12U Bilateral Lateral Canthal orbicularis oculi (6U left, 6U right). Administer 1.0 mL Restylane Kysse via 27G microcannula to vermilion border, followed by Myers Cocktail IV wellness infusion.` *(Emits `consult.recommendation`)*
     - **Quoted Services (`#cf_consultation_and_quote_quotedServices` / `quoteLines` widget)**:
       Populate itemized treatment quote *(Emits `consult.quote`)*:
       * `Botox Cosmetic (onabotulinumtoxinA) · 36 Units @ $13.00/U = $468.00`
       * `Restylane Kysse Hyaluronic Acid Dermal Filler · 1.0 mL Syringe = $650.00`
       * `Myers Cocktail IV Micronutrient Infusion + Glutathione Push = $175.00`
       * `Total Quoted Package = $1,293.00`
     - **Patient Decision (`select#cf_consultation_and_quote_decision`)**:
       Select `PROCEEDING` *(Emits `consult.decision`)*.
* **Response**: Modules 4 and 5 completed; `consult.recommendation`, `consult.quote`, and `consult.decision = PROCEEDING` emitted to CDIE.

### Step 8.10: Module 6 & Module 7 — Complete Assessment & Plan (`assessment_plan`) and Patient Education (`patient_education`)
* **Actor**: Treating Clinician
* **Stimulus**:
  1. **In Section 6 (`Assessment & Plan`, 2-column layout)**:
     - **Primary Diagnosis (`input#cf_assessment_plan_primaryDiagnosis`)**: Type `L98.8 — Other specified disorders of the skin and subcutaneous tissue (Dynamic facial rhytids)`
     - **Secondary Diagnoses (`textarea#cf_assessment_plan_secondaryDiagnoses`)**: Type `Z41.1 — Encounter for cosmetic procedure`
     - **Clinical Assessment (`textarea#cf_assessment_plan_assessment`)**: Type `38yo female, Fitzpatrick III, Glogau II, optimal candidate for upper-third neuromodulator chemodenervation, perioral HA restoration, and IV hydration under active GFE authorization.`
     - **Treatment Plan (`textarea#cf_assessment_plan_plan`)**: Type `Proceed today with 36U Botox Cosmetic across glabella, frontalis, and lateral canthal zones after chlorhexidine prep and anatomical landmark mapping, 1.0 mL Restylane Kysse, and Myers Cocktail IV therapy.`
     - **Follow-Up Interval (`input#cf_assessment_plan_followUpInterval`)**: Type `2 weeks for neuromodulator peak-effect assessment; 12 weeks for repeat treatment`
     - **Next Visit Date (`input#cf_assessment_plan_nextVisit`)**: Enter `2026-10-25`
     - **Disposition (`select#cf_assessment_plan_disposition`)**: Select `home` (*Home*).
  2. **In Section 7 (`Patient Education & Follow-Up`, 2-column layout)**:
     - **Education Provided (`textarea#cf_patient_education_educationProvided`)**: Type `Reviewed botulinum toxin type A mechanism of action, onset (3–5 days), peak effect (14 days), expected duration (3–4 months), and potential risks including localized bruising, headache, asymmetry, or transient eyelid/brow ptosis.`
     - **Follow-Up Instructions (`textarea#cf_patient_education_followUpInstructions`)**: Type `Remain upright for 4 hours post-injection. Do not rub, massage, or apply pressure to treated areas for 24 hours. Avoid strenuous exercise, saunas, and tight headwear today.`
     - **Return Precautions (`textarea#cf_patient_education_returnPrecautions`)**: Type `Contact clinic immediately for any visual changes, severe pain, blanching/mottling, difficulty swallowing or breathing, or signs of infection.`
     - **Patient Verbalized Understanding (`input#cf_patient_education_patientUnderstanding`, checkbox)**: Click on camera -> **`[✓] Checked`**.

### Step 8.11: Click Save Consultation Button
* **Actor**: Treating Clinician (Sarah Jenkins, RN)
* **Stimulus**: Click **`Save`** / **`Save Consultation`** (`button#cfSaveBtn, button#btnSaveConsult, button:has-text("Save")`)
* **Response**:
  - Network: `POST /api/clinical-documents` persists `doc_aesthetic_consultation_cf` with `status: "completed"` and all 7 module payloads.
  - Reconciles CDIE rule `AES-R-001` and adds `Aesthetic Consultation (Completed)` to `#documentsFiled` on the Encounter workstation.
* **Narration**: *"Next, Sarah launches the Aesthetic Consultation form from the Encounter catalog, completing all seven clinical modules including the history of present illness, skin analysis, baseline five-angle photography, pre-procedure screening, itemized consultation quote with proceeding decision, assessment and plan, and patient education."*

---

### Form 3: Standardized 5-Angle Clinical Photography (`aesthetic_photos_cf`)

> ### 🔒 [SYNC-BARRIER: scene_12_clinical_photography] · Dwell: ~11.1s
> * **Visual Anchor**: Form 3 — 5-Angle Clinical Photography Gallery (`aesthetic_photos_cf` / `#treatmentPhotos`).

### Step 8.12: Open Clinical Photography Surface & Verify 5-Angle Series
* **Actor**: Treating Clinician
* **Stimulus**: In Tab 3 `Encounter Work`, scroll to `#treatmentPhotos` / `#pfoPhotosHost` (or click `Launch ↗` on `aesthetic_photos_cf` in Forms Catalog) and inspect the 5 standard clinical angles under calibrated ring lighting:
  1. Frontal at Rest
  2. Frontal Dynamic Smile
  3. 45-Degree Oblique Left
  4. 45-Degree Oblique Right
  5. Lateral Left Profile
  Verify Tier 2 (`CHART_ONLY`) privacy watermark on all 5 images and click `button#btnSavePhotos, button:has-text("Save Photos")`.
* **Response**:
  - Network: `POST /api/documents` uploads encrypted photographic series under Tier 2 authorization.
* **Narration**: *"Standardized clinical photography captures five baseline angles under calibrated lighting, creating an essential visual foundation for clinical progress tracking."*

---

### Form 4: Botox Neuromodulator Dose Mapping & Treatment (`doc_neuromodulator_treatment_cf` & `#pfoTreatmentHost`)

> ### 🔒 [SYNC-BARRIER: scene_13_neuromodulator_mapping] · Dwell: ~16.5s
> * **Visual Anchor**: Form 4 & 6 — Neuromodulator Interactive Facial Diagram, 6-Module Treatment Form & DSCSA Inventory Lot Tracking (`doc_neuromodulator_treatment_cf`, `#pfoTreatmentHost`, & `aesthetic_injection_log_cf`).
> * **Schema & Composition**: `doc_neuromodulator_treatment_cf` (`pfo-cf-v1`, `documentType: PROCEDURE_NOTE`, `instantiatedBy: ["AES-R-002"]`) comprises **6 modules**: `pre_procedure_screening`, `anesthesia`, `product_traceability`, `injection_site_mapping`, `procedure_outcome`, and `post_procedure_instructions`, synchronized with the Encounter's embedded **MedSpa Treatment Surface (`#pfoTreatmentHost`)**.

### Step 8.13: Select Botox Neuromodulator Service, Reconstitution & Verified DSCSA Inventory Lot
* **Actor**: Treating Clinician (Sarah Jenkins, RN)
* **Stimulus**:
  1. In Tab 3 `Encounter Work`, scroll to `#pfoTreatmentHost` (and/or launch `doc_neuromodulator_treatment_cf` from the Aesthetics Catalog).
  2. Click dropdown `select#pfoTreatmentService` and select `OASIS-NEURO-UNIT (Neurotoxin treatment — Botox Cosmetic)`.
  3. Click dropdown `select#pfoLotSelect` (Module `product_traceability.productsUsed`) and select verified clinic inventory lot: `Botox Cosmetic (onabotulinumtoxinA) 100U Vial · Lot #C3892-A1 (Exp: 2027-08 · NDC 00023-1145-01 · 2.5 mL PF 0.9% NaCl reconstitution)`.
  4. In Module `anesthesia`: Select `NONE` / ice cryo-analgesia (`anesthesiaType = NONE`, `patientTolerance = GOOD`).
  5. Verify `zeroWasteAttested` (`input#cf_product_traceability_zeroWasteAttested`) is checked (`[✓]`) with `wasteUnits = 0`.
* **Response**: Botox Cosmetic lot `#C3892-A1`, expiration date, reconstitution dilution (`4U / 0.1 mL`), and DSCSA traceability parameters confirmed (`lot.neurotoxin` emitted).

### Step 8.14: Map 36U Botox Across Anatomical Landmarks on Interactive Facial Dose Diagram
* **Actor**: Treating Clinician (Sarah Jenkins, RN)
* **Stimulus**: On the interactive facial dose diagram (`#cfFacialDoseMapWrap` / Module `injection_site_mapping`), click anatomical injection landmarks and verify needle gauge (`31G 8mm insulin syringe`) and intramuscular/superficial injection depths:
  - **Procerus** (midline glabellar belly, intramuscular): click to allocate **4 Units** (1 site).
  - **Left Corrugator Supercilii** (medial deep + lateral superficial): click to allocate **4 Units**.
  - **Right Corrugator Supercilii** (medial deep + lateral superficial): click to allocate **4 Units**.
  - **Frontalis Medial & Lateral Upper/Mid Forehead** (6 sites placed >2.0 cm above supraorbital ridge, superficial intramuscular): click to allocate **12 Units** (2U per site).
  - **Lateral Canthal Crow's Feet — Orbicularis Oculi** (3 lateral intradermal wheal sites per side): click to allocate **12 Units** (6U left, 6U right).
* **Response**:
  - Cyan dose markers render across all anatomical zones on the facial canvas.
  - `injectionGrid` table populates site-by-site units, dilution, needle gauge, and depth.
  - `totalUnits` counter (`input#cf_injection_site_mapping_totalUnits`) dynamically calculates to **36 Units**.

### Step 8.15: Document Procedure Outcome, Post-Procedure Instructions & Save Botox Treatment
* **Actor**: Treating Clinician (Sarah Jenkins, RN)
* **Stimulus**:
  1. In Module `procedure_outcome`: Set `immediateOutcome = UNCOMPLICATED`, `ebl = MINIMAL`, `complications = NONE`, `patientConditionPost = STABLE`.
  2. In Module `post_procedure_instructions`: Check `writtenGiven` (`[✓]`), `verbalReviewed` (`[✓]`), and verify `emergencyContactProvided = "(405) 555-0100 ReCenter Oasis 24h Clinical Line"`.
  3. Click button `button#btnSaveNeuromodulator, button#btnSaveTreatment, button:has-text("Save Treatment")`.
* **Response**:
  - Network: `POST /api/encounters-treatments` creates the Botox clinical treatment line (`status: "RECORDED"`).
  - 36 Units Botox Cosmetic saved to documented services ledger (`$468.00`).
  - Clinic inventory lot `#C3892-A1` automatically decrements by 36 units.
* **Narration**: *"Returning to the Encounter treatment surface, Sarah selects Botox Cosmetic from the verified inventory lot, maps the neuromodulator injection grid across the glabella, frontalis, and lateral canthal zones, confirms procedure outcome and post-care instructions, and saves the treatment line."*

---

### Form 5: Dermal Filler Treatment with Negative Aspiration Verification (`doc_dermal_filler_treatment_cf`)

> ### 🔒 [SYNC-BARRIER: scene_14_dermal_filler_aspiration] · Dwell: ~13.1s
> * **Visual Anchor**: Form 5 — Dermal Filler Treatment with Aspiration Attestation (`doc_dermal_filler_treatment_cf`).

### Step 8.16: Select Dermal Filler Service, Affirm Mandatory Negative Blood Aspiration & Save
* **Actor**: Treating Clinician
* **Stimulus**:
  1. In Tab 3 `Encounter Work` treatment host (or Forms Catalog `Launch ↗`), select `OASIS-FILLER-SYR (Dermal filler treatment)`, product `Restylane Kysse 1.0 mL Syringe` (`Lot #K9941-B2`), delivery instrument `27G 25mm blunt-tip microcannula`, and treatment area `Lips / Vermilion Border` (`1.0 mL`).
  2. Move cursor to `input#chkAspiration, input#cf_filler_negativeAspiration` and click on camera: **`[✓] Negative 5-second blood aspirate confirmed prior to injection`**.
  3. Document submucosal linear retrograde threading and post-procedure capillary refill `< 1.5 seconds` with zero vascular compromise.
  4. Click button `button#btnSaveFiller, button:has-text("Save Filler")`.
* **Response**:
  - Network: `POST /api/encounters-treatments` persists dermal filler line (`$650.00`).
* **Narration**: *"Moving to dermal filler administration, Sarah selects a microcannula approach for lip definition, documents the mandatory negative blood aspiration attestation, and confirms immediate healthy capillary refill."*

---

### Form 6: Cosmetic Injection Log & DSCSA Traceability (`aesthetic_injection_log_cf`)

### Step 8.17: Verify Cosmetic Injection Log & Inventory Drawdown
* **Actor**: Treating Clinician
* **Stimulus**: In Tab 3 `Encounter Work`, review or launch Cosmetic Injection Log (`aesthetic_injection_log_cf`) and click `button#btnSaveInjectionLog, button:has-text("Save Log")`.
* **Response**:
  - Verifies DSCSA traceability parameters for Botox Cosmetic (Lot `#C3892-A1`, Exp `2027-08`, NDC `00023-1145-01`, 36 Units) and Restylane Kysse (Lot `#K9941-B2`, Exp `2027-11`, NDC `00299-3836-10`, 1.0 mL).

---

### Form 7: IV Wellness Therapy & Glutathione Infusion (`doc_wellness_therapy_cf`)

> ### 🔒 [SYNC-BARRIER: scene_15_wellness_infusion] · Dwell: ~11.2s
> * **Visual Anchor**: Form 7 — IV Wellness Therapy (`doc_wellness_therapy_cf`).

### Step 8.18: Document IV Wellness Therapy & Save
* **Actor**: Treating Clinician
* **Stimulus**: In Tab 3 `Encounter Work`, open `doc_wellness_therapy_cf`, document `22G Safety Catheter` in `Right Cephalic Vein`, `500 mL Myers' Cocktail` micronutrient infusion over 45 minutes with `600 mg Glutathione` slow IV push, affirm stable post-infusion vitals and intact catheter removal, and click `button#btnSaveWellness, button:has-text("Start Infusion"), button:has-text("Save")`.
* **Response**:
  - Network: `POST /api/clinical-documents` saves IV Wellness Therapy note (`$175.00`).
* **Narration**: *"Elena is escorted to the wellness lounge where Sarah initiates an intravenous micronutrient infusion with an antioxidant booster, documenting catheter placement and post-infusion vitals."*

---

### Encounter Review & Cryptographic Electronic Signature

> ### 🔒 [SYNC-BARRIER: scene_16_encounter_sign_lock] · Dwell: ~10.8s
> * **Visual Anchor**: Encounter Workstation (`encounter-cf.html`) — Comprehensive Ledger & Electronic Signature.

### Step 8.19: Review Multi-Service Documented Ledger & Filed Documents
* **Actor**: Attending Physician / Clinician
* **Stimulus**: In Tab 3 `Encounter Work`, scroll through:
  1. **Documents on this visit** (`#documentsFiled`): All 7 clinical documents verified complete and filed:
     - `doc_good_faith_exam_cf` (Physician Good Faith Exam · 3 Modules · Signed)
     - `doc_aesthetic_consultation_cf` (Aesthetic Consultation · 7 Modules · Completed)
     - `aesthetic_photos_cf` (Standardized Photography · 5 Angles · Completed)
     - `doc_neuromodulator_treatment_cf` (Botox Neuromodulator Treatment 36U · 6 Modules · Completed)
     - `doc_dermal_filler_treatment_cf` (Dermal Filler Treatment 1.0 mL · Completed)
     - `aesthetic_injection_log_cf` (Cosmetic Injection Log · Verified)
     - `doc_wellness_therapy_cf` (IV Wellness Therapy · Completed)
  2. **Itemized Services Ledger**:
     - `Botox Cosmetic 36 Units · Glabella, Frontalis, Lateral Canthal · $468.00`
     - `Restylane Kysse 1.0 mL Syringe · Upper & Lower Vermilion · $650.00`
     - `Myers Cocktail IV Micronutrient Infusion + Glutathione Push · $175.00`
     - Total Encounter Charges: **`$1,293.00`**.
* **Response**: All 3 procedure lines itemized; all 7 aesthetic forms verified completed.

### Step 8.20: Click Sign Encounter Button
* **Actor**: Attending Physician / Clinician
* **Stimulus**: Move cursor to header action bar and click `button#btnSignEncounter, button:has-text("Sign Encounter")`
* **Response**: Electronic signature modal (`#pfoSignModal`) opens over viewport.

### Step 8.21: Enter Electronic Signature & Confirm
* **Actor**: Attending Physician / Clinician
* **Stimulus**: Click signature input `input#pfoSignName` (or `.pfo-signature-input`), type `Dr. Ravi Sundaram, MD / Sarah Jenkins, RN`, and click button `button#btnConfirmSignature, button:has-text("Confirm Signature")`
* **Response**:
  - Network: `POST /api/encounters/<id>/sign` locks encounter chart note.
  - Encounter status updates to `completed`.
  - Appointment status updates to `ready_for_checkout`.
  - System advances visit to **Lane 10: Ready for Checkout** (`ready_for_checkout`).
* **Narration**: *"Sarah reviews the documented services list, confirms that the Good Faith Exam, Aesthetic Consultation, and all treatment forms are complete, and electronically signs the encounter, advancing the visit to checkout."*

---

## Stage 9: Financial Settlement, Point of Sale & Completed Census Card Retention

> ### 🔒 [SYNC-BARRIER: scene_17_pos_checkout_completed] · Dwell: ~18.1s
> * **Visual Anchor**: Kanban Board Lane 10, Checkout Workstation (`checkout_cf`), Square POS Settlement, and Lane 12 Retention.
> * **Mandatory Rule**: Sarah must find the card in Ready for Checkout on the Kanban board and open checkout from it. Completed card remains permanently in Lane 12.

### Step 9.1: Locate Card in Lane 10: Ready for Checkout on Kanban Board
* **Actor**: Front Desk Coordinator / Cashier (Sarah Jenkins)
* **Stimulus**: On the Kanban board (`/ui/kanban.html`), locate Elena Vance's card in **Lane 10: Ready for Checkout** (`ready_for_checkout`). Click the card.
* **Response**: Right detail drawer (`#kanbanDetail`) slides open displaying balance due of `$1,293.00` and button `[ Checkout ➔ ]`.

### Step 9.2: Click Checkout Button to Open Front Desk Checkout Workstation
* **Actor**: Front Desk Coordinator / Cashier
* **Stimulus**: Click `#kanbanDetail button:has-text("Checkout"), #btnOpenCheckout`
* **Response**:
  * Front Desk Checkout Workstation opens (`/ui/cf.html?formType=checkout_cf&recordId=<apptId>&practiceId=...`).
  * Header displays patient Elena Vance, scheduled time, provider Dr. Ravi Sundaram, and status Ready for Checkout.
* **Narration**: *"Sarah locates the card in Ready for Checkout on the Kanban board and opens checkout."*

### Step 9.3: Deliberate Training Inspection & Slow Scroll Through Entries
* **Actor**: Front Desk Coordinator & Training Viewer
* **Stimulus**: Scroll slowly through each section of the Checkout Workstation:
  1. **Visit Summary Section**: Patient `Elena Vance (DLP-SCR-66)`, Provider `Dr. Ravi Sundaram, MD`, Room `Treatment Room 1`, Status `In Progress / Ready for Checkout`.
  2. **Documented Clinical Services Card**:
     * Line 1: `Botox Cosmetic 36U · Lot: C3892-A1 · 36 U across 11 sites · $468.00`
     * Line 2: `Restylane Kysse 1.0 mL Syringe · Submucosal Cannula · $650.00`
     * Line 3: `Myers Cocktail IV Infusion + Glutathione Push · $175.00`
  3. **Ledger & Accounting Breakdown**:
     * Today's Charges: `$1,293.00`
     * Adjustments / Discounts: `$0.00`
     * Total Patient Responsibility / Balance Due: `$1,293.00`
* **Response**: Viewport smoothly scrolls through summary, services, and ledger, giving viewers adequate time to verify all charges.

### Step 9.4: Select Payment Method: Square Terminal POS Device
* **Actor**: Front Desk Coordinator / Cashier
* **Stimulus**: Select `Square Terminal Device (POS In-Person)` from `select#pfoCheckoutTenderSelect` (or `select[name="paymentMethod"]`)
* **Response**: Tender selection updates to Square Terminal device; terminal status displays ready.

### Step 9.5: Process Square Terminal Payment & Verify Live Settlement
* **Actor**: Front Desk Coordinator / Cashier
* **Stimulus**: Click `button#btnCollectPayment` (`Collect Payment / Process POS Payment $1,293.00`)
* **Response**:
  * Network: `POST /api/payments` persists transaction: `amount: 1293.00`, `payment_channel: "TERMINAL"`, `status: "APPROVED"`, `transaction_ref: "TX-73118-POS"`, `processor: "SQUARE"`.
  * Visual indicator displays POS terminal communication.
  * Terminal returns approved authorization receipt: `✓ Square Terminal POS Transaction Approved · Authorization #TX-73118-POS`.
  * Workstation ledger updates in real time:
    * Balance Due updates from `$1,293.00` to **`$0.00`**.
    * Status badge turns emerald: **`[✓ PAID IN FULL]`**.
  * Cashier pauses on the approved receipt and zeroed balance.

### Step 9.6: Click Complete Visit & Final Discharge
* **Actor**: Front Desk Coordinator / Cashier
* **Stimulus**: Click `button#btnCompleteCheckout, button:has-text("Complete Visit")`
* **Response**:
  * Network: `POST /api/appointments/<id>/discharge` sets appointment `status: "completed"`.
  * Digital receipt and multi-modal post-care instructions are dispatched to Elena Vance's patient portal.
  * Browser redirects to `/ui/kanban.html`.

### Step 9.7: Verify Card in Completed Lane & Permanent Retention
* **Actor**: System / Audit Inspector
* **Stimulus**: Observe **Lane 12: Completed / Discharged** (`completed`) on the Kanban board.
* **Response**:
  * Elena Vance's card rests permanently in **Lane 12: Completed / Discharged** (`completed`).
  * Card Face displays:
    * Title: `Elena Vance (DLP-SCR-66)`
    * Green Chip: `✓ Completed`
    * Ledger Badge: `Paid $1,293.00 · Balance $0.00`
    * Room Badge: `🚪 Treatment Room 1 (Released)`
  * Detail drawer displays `Documented, paid and closed.`
  * **STATUTORY CENSUS INVARIANT**: The completed card remains in Lane 12 on the Kanban board rather than being deleted, preserving the daily clinical census, legal encounter documentation history, and follow-up scheduling accessibility.
* **Narration**: *"Elena settles the balance using the point-of-sale terminal. With payment verified in full, the visit card transitions to the Completed lane, where it remains permanently archived for clinic census governance."*

---

## 🔒 AUDIT VERIFICATION MATRIX & INVARIANT RECONCILIATION

| Domain | Invariant Checkpoint | Verification Method | Expected Standard |
| :--- | :--- | :--- | :--- |
| **Narration** | Neutral Speech Rule | Lexical AST analysis | Zero spoken dollar amounts, doses, dates, lot numbers, or vital stats. |
| **Narration** | Banned Vocabulary | Exact string search | Exactly **0 occurrences** of the words `"record"` and `"records"`. |
| **Scheduling** | Zero Scheduling Pause | Video frame delta | Scheduling inputs populated contiguously without idle delay. |
| **Blockers** | Blocker Preservation | Lane 2 & 4 assertion | Screening blocker `REG-SCR-19` preserved until front-desk check-in. |
| **Check-In** | Visible Blocker Resolution | DOM event trace | Blocker attestation cleared visibly on camera. |
| **Portal** | Checked Checkboxes & NKDA | DOM form submission | NKDA checked on Page 5; Page 7 checkboxes clicked on camera and verified checked at submit. |
| **Rooming** | Visible Room Transition | Kanban DOM mutation | Card visibly transitions to Ready for Encounter with room chip. |
| **Provider** | Zero Post-Prep Pause | State machine timing | Provider scene opens immediately following `Ready for Provider` handoff. |
| **GFE Form** | Full 3-Module GFE Capability | `clinical_documents` (`doc_good_faith_exam_cf`) | Launched from Aesthetics inclusion in Encounter; `pre_procedure_screening`, `skin_assessment`, and `standing_authorization` completed & signed. |
| **Consult Form** | Full 7-Module Consult Capability | `clinical_documents` (`doc_aesthetic_consultation_cf`) | Launched from Aesthetics inclusion in Encounter; `hpi`, `skin_assessment`, `clinical_photography`, `pre_procedure_screening`, `consultation_and_quote`, `assessment_plan`, and `patient_education` completed. |
| **Botox** | Neuromodulator Dose Mapping & Lot | `clinical_treatment_line` & `doc_neuromodulator_treatment_cf` | 36U Botox mapped across Procerus, Corrugators, Frontalis, and Lateral Canthal; DSCSA Lot `#C3892-A1` tracked. |
| **Safety** | Dermal Filler Aspiration | `clinical_documents` | Mandatory 5-second negative blood aspirate attestation affirmed. |
| **Checkout** | Visible Card Entry | Kanban click trace | Checkout opened directly from Kanban card in Lane 10. |
| **Census** | Lane 12 Card Retention | PostgreSQL query | Visit card permanently preserved in Lane 12 (`completed`). |
| **Sync** | Closed-Loop Audio-Video | Millisecond timestamp alignment | Sub-frame mathematical lockstep across all scenes. |

---

## Complete Verification & Telemetry Summary Table

| Stage | Action / Stimulus | Trigger Element / Selector | Expected Response & State Transition | Clinical / System Standard |
|---|---|---|---|---|
| **Stage 1** | Portal Intake Submission (7 Screens + NKDA) | `input#cf_safety_allergyRows_nkda` & `button#btnSubmitRegistration` | `POST /api/portal/auth/register` (201); lands in Lane 2 (Registration Review) with `▲ 1 Screening Blocker(s)` | `REG-SCR-19` (Paper General Treatment Consent Verification Required) + NKDA verified |
| **Stage 2** | Create Patient / Chart | `button#btnCreatePatientChart` | `POST /api/admin/portal-users/<id>/create-patient`; returns to `/ui/kanban.html`; card in Lane 3 (`patient_needs_schedule`) | Chart creation & registration review; blocker preserved until clinic arrival |
| **Stage 3** | Contiguous Scheduling | `button:has-text("Confirm Appointment")` | `POST /api/appointments`; booked for Sunday, Oct 11, 2026 on Dr. Ravi Sundaram's schedule; card in Lane 4 (`patient_scheduled`) | Contiguous schedule placement; zero scheduling pause |
| **Stage 4** | Patient Arrival & Blocker Routing | `button:has-text("Mark Arrived")` | `POST /api/appointments/<id>/arrive`; clock resets to 0:00; card routes directly to Lane 5 (`intake_incomplete`) | Regulatory blocker routes arrival to Intake Incomplete (`intake_incomplete`) |
| **Stage 5** | Check-In & Blocker Clearance | `button:has-text("Attest Verified & Clear")` & `button#btnReadyForRooming` | Photo ID verified; signed paper consent inspected on camera; blocker cleared to `✓ RESOLVED`; card advances to Lane 6 (`ready_for_intake`) | In-person paper consent attestation & identity verification |
| **Stage 6** | Send to Room & Start Encounter | `button:has-text("Send to Room")` | Room assigned to Treatment Room 1; card advances to Lane 7 (`ready_to_encounter`) with room chip | Visible room assignment; card progression shown on board |
| **Stage 7** | Pre-Provider Rooming / Intake Vitals | `button#cfSaveVitalsBtn` & `button#btnReadyForProvider` | Vitals persisted (118/74 BP, 68 HR, 98.6°F, 99% O2, NKDA); ready for provider handoff with zero pause | Baseline health profile established; opened on First Tab (`Encounter`) |
| **Stage 8** | GFE (Launched from Encounter Aesthetics Inclusion) | `.cf-forms-catalog-widget [data-form-type="doc_good_faith_exam_cf"]` & `button#cfSaveBtn` | Form 1 (`doc_good_faith_exam_cf`): Full 3-module capability (`pre_procedure_screening`, `skin_assessment`, `standing_authorization`) completed & signed by Dr. Ravi Sundaram | Statutory Good Faith Exam compliance (59 O.S. § 480) & RN delegation |
| **Stage 8** | Aesthetic Consult (Launched from Encounter Aesthetics Inclusion) | `.cf-forms-catalog-widget [data-form-type="doc_aesthetic_consultation_cf"]` & `button#cfSaveBtn` | Form 2 (`doc_aesthetic_consultation_cf`): Full 7-module capability (`hpi`, `skin_assessment`, `clinical_photography`, `pre_procedure_screening`, `consultation_and_quote`, `assessment_plan`, `patient_education`) completed | Multi-modal aesthetic consultation, itemized quote & proceeding decision |
| **Stage 8** | Clinical Photography | `button:has-text("Save Photos")` | Form 3: 5 standardized angles stored under Tier 2 (`CHART_ONLY`) encryption | Tier 2 visual progress baseline |
| **Stage 8** | Botox Neuromodulator Dose Mapping | `#pfoTreatmentHost`, `#cfFacialDoseMapWrap` & `button:has-text("Save Treatment")` | Form 4 & 6: 36U Botox mapped across Glabella (12U), Frontalis (12U), Crow's Feet (12U); DSCSA Lot `#C3892-A1` logged | Interactive facial dose mapping & DSCSA inventory lot drawdown |
| **Stage 8** | Dermal Filler with Aspiration | `button:has-text("Save Filler")` | Form 5: 1.0 mL Restylane Kysse vermilion border; 5s negative aspirate affirmed | Vascular safety & aspiration attestation |
| **Stage 8** | IV Wellness Therapy | `button:has-text("Start Infusion")` | Form 7: Myers' Cocktail IV infusion + Glutathione push; post vitals documented | Micronutrient & antioxidant wellness therapy |
| **Stage 8** | Provider Sign Encounter | `button#btnSignEncounter` | Encounter sealed with electronic signature; status updates to `completed`; card moves to Lane 10 (`ready_for_checkout`) | All aesthetic forms sealed; immutable clinical chart |
| **Stage 9** | Slow Checkout Review & POS Payment | `button#btnCollectPayment` | Workstation scrolled slow enough showing all itemized entries; Square Terminal POS payment of $1,293.00; balance due $0.00 with `[✓ PAID IN FULL]` | Deliberate checkout review & visible Square Terminal POS charging |
| **Stage 9** | Complete Visit & Retain Card on Board | `button#btnCompleteCheckout` | Card placed and retained in Lane 12 (`completed`); preserved on Kanban board for daily census & audit | Daily census & encounter history retention (not deleted) |

