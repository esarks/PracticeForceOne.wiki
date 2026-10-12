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

### Step 1.17: Complete Clinical Safety Screening
* **Actor**: Patient
* **Stimulus**: Select `No` for `#cf_safety_pregnancyStatus`, `No` for `#cf_safety_neuromuscularDisorder`, `No` for `#cf_safety_injectionSiteInfection`, enter `No known drug allergies (NKDA)` into `#cf_safety_allergies`, and enter `Multivitamin, Vitamin D3` into `#cf_safety_currentMedications`
* **Response**: Clinical safety screening verifies zero contraindications.

### Step 1.18: Advance to Screen 5: Aesthetic Goals
* **Actor**: Patient
* **Stimulus**: Click `#cfPage_safety button:has-text("Next")`
* **Response**: Screen 4 collapses; Screen 5 (Aesthetic & Wellness Goals) renders.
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

### 🧠 Clinical & Architectural Reasoning: How Did We Get Here and Why Every Decision Was Made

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

## Stage 8: Attending Provider Encounter — The 7 Aesthetic Clinical Forms

### Form 1: Physician Good Faith Exam (GFE)

> ### 🔒 [SYNC-BARRIER: scene_10_good_faith_exam] · Dwell: ~14.5s
> * **Visual Anchor**: Form 1 — Physician Good Faith Exam Workstation (`doc_good_faith_exam_cf`).

### Step 8.1: Attending Physician Opens Good Faith Exam
* **Actor**: Attending Physician (Dr. Ravi Sundaram, MD)
* **Stimulus**: Navigate to Good Faith Exam (`/ui/cf.html?formType=doc_good_faith_exam_cf&encounterId=<encId>&patientId=<patId>&practiceId=...`)
* **Response**: Good Faith Exam workstation loads. Focus rests on focused examination and statutory authorization fields.

### Step 8.2: Conduct Cranial Nerve & Facial Symmetry Evaluation
* **Actor**: Attending Physician
* **Stimulus**: Document clinical exam in findings textarea:
  `Cranial nerves V and VII intact bilaterally. Facial symmetry maintained with dynamic expression. No ptosis or asymmetric lid droop. Skin clear of active infection or lesions. Standing 1-year clinical clearance issued for neuromodulators, HA dermal fillers, and IV wellness therapy.`
* **Response**: Clinical findings documented.

### Step 8.3: Select Authorized Modalities & 1-Year Standing Validity
* **Actor**: Attending Physician
* **Stimulus**: Select checkboxes for Neurotoxins, Dermal Fillers, and IV Wellness Infusions. Set expiration date to `2027-10-11` (1-year standing validity).
* **Response**: Modalities authorized.

### Step 8.4: Click Sign & Authorize GFE
* **Actor**: Attending Physician
* **Stimulus**: Click `button:has-text("Sign & Authorize"), button#btnSignGFE`
* **Response**:
  * Good Faith Exam note is locked and cryptographically signed.
  * Standing GFE clearance badge activates across patient chart.
* **Narration**: *"Doctor Ravi Sundaram conducts the statutory Good Faith Exam, evaluating facial symmetry, screening contraindications, and issuing a one-year standing authorization for neurotoxins, dermal fillers, and intravenous therapies."*

---

### Form 2: Aesthetic Consultation

> ### 🔒 [SYNC-BARRIER: scene_11_aesthetic_consultation] · Dwell: ~10.9s
> * **Visual Anchor**: Form 2 — Aesthetic Consultation Workstation (`doc_aesthetic_consultation_cf`).

### Step 8.5: Open Aesthetic Consultation Workstation
* **Actor**: Treating Clinician (Sarah Jenkins, RN)
* **Stimulus**: Navigate to Aesthetic Consultation (`/ui/cf.html?formType=doc_aesthetic_consultation_cf&encounterId=<encId>&patientId=<patId>&practiceId=...`)
* **Response**: Structural facial analysis form renders.

### Step 8.6: Document Structural Analysis & Treatment Plan
* **Actor**: Treating Clinician
* **Stimulus**: Enter consultation notes in assessment textarea:
  `Facial structural analysis: Dynamic glabellar rhytids and frontalis horizontal lines responsive to 36U Botox. Upper vermilion border loss of definition responsive to 1.0mL Restylane Kysse. Vitality depletion addressed via Myers Cocktail IV infusion.`
* **Response**: Treatment plan captured.

### Step 8.7: Click Save Consultation Button
* **Actor**: Treating Clinician
* **Stimulus**: Click `button:has-text("Save Consultation"), button#btnSaveConsult`
* **Response**: Aesthetic Consultation note saved to encounter ledger.
* **Narration**: *"Sarah opens the Aesthetic Consultation form to document structural facial analysis, noting dynamic contraction vectors and mapping a comprehensive rejuvenation plan."*

---

### Form 3: Standardized 5-Angle Clinical Photography

> ### 🔒 [SYNC-BARRIER: scene_12_clinical_photography] · Dwell: ~11.1s
> * **Visual Anchor**: Form 3 — 5-Angle Clinical Photography Gallery (`aesthetic_photos_cf`).

### Step 8.8: Open Clinical Photography Workstation
* **Actor**: Treating Clinician
* **Stimulus**: Navigate to Clinical Photography (`/ui/cf.html?formType=aesthetic_photos_cf&encounterId=<encId>&patientId=<patId>&practiceId=...`)
* **Response**: Standardized 5-angle photographic gallery renders.

### Step 8.9: Capture Standardized 5-Angle Photographic Series
* **Actor**: Treating Clinician
* **Stimulus**: Capture and review the 5 standard clinical angles under calibrated ring lighting:
  1. Frontal at Rest
  2. Frontal Dynamic Smile
  3. 45-Degree Oblique Left
  4. 45-Degree Oblique Right
  5. Lateral Left Profile
* **Response**: Photographic series loaded. Tier 2 (`CHART_ONLY`) privacy watermark confirmed.

### Step 8.10: Click Save Photos Button
* **Actor**: Treating Clinician
* **Stimulus**: Click `button:has-text("Save Photos"), button#btnSavePhotos`
* **Response**: Photos encrypted and saved to patient chart under Tier 2 authorization.
* **Narration**: *"Next, standardized clinical photography captures five baseline angles under calibrated lighting, creating an essential visual foundation for clinical progress tracking."*

---

### Form 4 & Form 6: Neuromodulator Dose Mapping & DSCSA Injection Log

> ### 🔒 [SYNC-BARRIER: scene_13_neuromodulator_mapping] · Dwell: ~12.5s
> * **Visual Anchor**: Form 4 & 6 — Neuromodulator Interactive Facial Diagram & Inventory Lot Tracking (`doc_neuromodulator_treatment_cf` & `aesthetic_injection_log_cf`).

### Step 8.11: Open Neuromodulator Treatment Workstation
* **Actor**: Treating Clinician
* **Stimulus**: Navigate to Neuromodulator Treatment (`/ui/cf.html?formType=doc_neuromodulator_treatment_cf&encounterId=<encId>&patientId=<patId>&practiceId=...`)
* **Response**: Interactive facial dose diagram and inventory tracking controls render.

### Step 8.12: Select Verified Product & Inventory Lot
* **Actor**: Treating Clinician
* **Stimulus**: Select `Botox Cosmetic (onabotulinumtoxinA) 100U Vial` and choose verified clinic `Lot #C3892-A1 (Exp: 2027-08)`
* **Response**: Product and lot confirmed with reconstitution timestamp.

### Step 8.13: Map Neuromodulator Grid Across Anatomical Landmarks
* **Actor**: Treating Clinician
* **Stimulus**: Map planned injection units across facial grid:
  * Procerus: 4 Units
  * Corrugator Supercilii Left: 4 Units
  * Corrugator Supercilii Right: 4 Units
  * Frontalis Medial Upper & Lower: 12 Units (6 sites x 2U)
  * Lateral Canthal Crow's Feet: 12 Units (6U left, 6U right)
  * Total Planned Dose: 36 Units
* **Response**: Cyan dose markers render on facial diagram totaling 36 Units.

### Step 8.14: Click Save Neuromodulator Treatment Button
* **Actor**: Treating Clinician
* **Stimulus**: Click `button:has-text("Save Treatment"), button#btnSaveNeuromodulator`
* **Response**:
  * 36 Units Botox Cosmetic saved to documented services ledger.
  * Clinic inventory lot decrements 36 units.
* **Narration**: *"Sarah maps the neuromodulator injection grid across the glabella, forehead, and lateral canthal zones, verifying product lot details and reconstitution timestamps in the cosmetic injection log."*

---

### Form 5: Dermal Filler Treatment with Negative Aspiration Verification

> ### 🔒 [SYNC-BARRIER: scene_14_dermal_filler_aspiration] · Dwell: ~13.1s
> * **Visual Anchor**: Form 5 — Dermal Filler Treatment with Aspiration Attestation (`doc_dermal_filler_treatment_cf`).

### Step 8.15: Open Dermal Filler Treatment Workstation
* **Actor**: Treating Clinician
* **Stimulus**: Navigate to Dermal Filler Treatment (`/ui/cf.html?formType=doc_dermal_filler_treatment_cf&encounterId=<encId>&patientId=<patId>&practiceId=...`)
* **Response**: Dermal filler procedural documentation form renders.

### Step 8.16: Select Filler Product & Delivery Instrument
* **Actor**: Treating Clinician
* **Stimulus**: Select `Restylane Kysse 1.0 mL Syringe` and choose `27G 25mm blunt-tip microcannula`
* **Response**: Product and cannula specifications documented.

### Step 8.17: Affirm Mandatory Negative Blood Aspiration on Camera
* **Actor**: Treating Clinician
* **Stimulus**: Move cursor to `input#chkAspiration, input[type="checkbox"]` and click on camera:
  **"Negative 5-second blood aspirate confirmed prior to injection"**
* **Response**: Checkbox affirmatively toggles to `[✓] Checked`.

### Step 8.18: Document Linear Retrograde Threading & Capillary Refill
* **Actor**: Treating Clinician
* **Stimulus**: Document submucosal linear retrograde threading across upper and lower lip vermilion border; affirm post-procedure capillary refill < 1.5 seconds.
* **Response**: Procedural safety parameters confirmed.

### Step 8.19: Click Save Filler Button
* **Actor**: Treating Clinician
* **Stimulus**: Click `button:has-text("Save Filler"), button#btnSaveFiller`
* **Response**: Dermal filler procedure saved to services ledger.
* **Narration**: *"Moving to dermal filler administration, Sarah selects a microcannula approach for lip definition, documents the mandatory negative blood aspiration attestation, and confirms immediate healthy capillary refill."*

---

### Form 7: IV Wellness Therapy & Glutathione Infusion

> ### 🔒 [SYNC-BARRIER: scene_15_wellness_infusion] · Dwell: ~11.2s
> * **Visual Anchor**: Form 7 — IV Wellness Therapy (`doc_wellness_therapy_cf`).

### Step 8.20: Open IV Wellness Therapy Workstation
* **Actor**: Treating Clinician
* **Stimulus**: Navigate to Wellness Therapy (`/ui/cf.html?formType=doc_wellness_therapy_cf&encounterId=<encId>&patientId=<patId>&practiceId=...`)
* **Response**: IV therapy documentation form renders.

### Step 8.21: Document Peripheral IV Placement & Infusion Protocol
* **Actor**: Treating Clinician
* **Stimulus**: Document 22G safety catheter in right cephalic vein, initiate 500 mL Myers' Cocktail micronutrient infusion, and administer 600mg Glutathione antioxidant slow push.
* **Response**: Infusion protocol documented.

### Step 8.22: Document Post-Infusion Vitals & IV Removal
* **Actor**: Treating Clinician
* **Stimulus**: Document post-infusion vitals stable, catheter discontinued with intact tip, and hemostasis achieved.
* **Response**: Discharge criteria affirmed.

### Step 8.23: Click Start / Save Infusion Button
* **Actor**: Treating Clinician
* **Stimulus**: Click `button:has-text("Start Infusion"), button:has-text("Save"), button#btnSaveWellness`
* **Response**: Wellness therapy saved to encounter ledger.
* **Narration**: *"Elena is escorted to the wellness lounge where Sarah initiates an intravenous micronutrient infusion with an antioxidant booster, documenting catheter placement and post-infusion vitals."*

---

### Encounter Review & Cryptographic Electronic Signature

> ### 🔒 [SYNC-BARRIER: scene_16_encounter_sign_lock] · Dwell: ~10.8s
> * **Visual Anchor**: Encounter Workstation (`encounter-cf.html`) — Comprehensive Ledger & Electronic Signature.

### Step 8.24: Review Multi-Service Documented Ledger
* **Actor**: Attending Physician / Clinician
* **Stimulus**: Return to Encounter Workstation (`/ui/encounter-cf.html?recordId=<encId>...`) and review the itemized services ledger:
  1. `Botox Cosmetic 36 Units · Glabella, Frontalis, Lateral Canthal · $468.00`
  2. `Restylane Kysse 1.0 mL Syringe · Upper & Lower Vermilion · $650.00`
  3. `Myers Cocktail IV Micronutrient Infusion + Glutathione Push · $175.00`
  Total Encounter Charges: `$1,293.00`.
* **Response**: All 3 procedure lines itemized; all 7 aesthetic forms verified completed.

### Step 8.25: Click Sign Encounter Button
* **Actor**: Attending Physician / Clinician
* **Stimulus**: Click `button#btnSignEncounter, button:has-text("Sign Encounter")`
* **Response**: Electronic signature modal opens.

### Step 8.26: Enter Electronic Signature & Lock Encounter
* **Actor**: Attending Physician / Clinician
* **Stimulus**: Type `Dr. Ravi Sundaram, MD / Sarah Jenkins, RN` into signature input and click `button:has-text("Confirm Signature"), button#btnConfirmSignature`
* **Response**:
  * Network: `POST /api/encounters/<id>/sign` locks encounter chart note.
  * Encounter status updates to `completed`.
  * Appointment status updates to `ready_for_checkout`.
  * System advances visit to **Lane 10: Ready for Checkout** (`ready_for_checkout`).
* **Narration**: *"Sarah reviews the documented services list, confirms that all clinical forms are complete, and electronically signs the encounter, advancing the visit to checkout."*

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
     * Line 1: `Botox Cosmetic 36U · Lot: C3892-A1 · 36 U across 9 sites · $468.00`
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
  * Network: `POST /api/payments` records transaction: `amount: 1293.00`, `payment_channel: "TERMINAL"`, `status: "APPROVED"`, `transaction_ref: "TX-73118-POS"`, `processor: "SQUARE"`.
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
| **Portal** | Checked Checkboxes | DOM form submission | Checkboxes clicked on camera and verified checked at submit. |
| **Rooming** | Visible Room Transition | Kanban DOM mutation | Card visibly transitions to Ready for Encounter with room chip. |
| **Provider** | Zero Post-Prep Pause | State machine timing | Provider scene opens immediately following handoff. |
| **Checkout** | Visible Card Entry | Kanban click trace | Checkout opened directly from Kanban card. |
| **Census** | Lane 12 Card Retention | PostgreSQL query | Visit card permanently preserved in Lane 12 (`completed`). |
| **Clinical** | GFE Statutory Authorization | `clinical_document` | Signed 1-year standing authorization on file. |
| **Safety** | Dermal Filler Aspiration | `clinical_document` | Mandatory negative blood aspirate attestation affirmed. |
| **DSCSA** | Inventory Lot Traceability | `inventory_transaction` | Valid manufacturer lot numbers and reconstitution timestamps. |
| **Sync** | Closed-Loop Audio-Video | Millisecond timestamp alignment | Sub-frame mathematical lockstep across all 18 scenes. |

---

## Complete Verification & Telemetry Summary Table

| Stage | Action / Stimulus | Trigger Element / Selector | Expected Response & State Transition | Clinical / System Standard |
|---|---|---|---|---|
| **Stage 1** | Portal Intake Submission | `button#btnSubmitRegistration` | `POST /api/portal/auth/register` (201); lands in Lane 2 (Registration Review) with `▲ 1 Screening Blocker(s)` | `REG-SCR-19` (Paper General Treatment Consent Verification Required) |
| **Stage 2** | Create Patient / Chart | `button#btnCreatePatientChart` | `POST /api/admin/portal-users/<id>/create-patient`; returns to `/ui/kanban.html`; card in Lane 3 (`patient_needs_schedule`) | Chart creation & registration review; blocker preserved until clinic arrival |
| **Stage 3** | Contiguous Scheduling | `button:has-text("Confirm Appointment")` | `POST /api/appointments`; booked for Sunday, Oct 11, 2026 on Dr. Ravi Sundaram's schedule; card in Lane 4 (`patient_scheduled`) | Contiguous schedule placement; no room pre-assignment |
| **Stage 4** | Patient Arrival & Blocker Routing | `button:has-text("Mark Arrived")` | `POST /api/appointments/<id>/arrive`; clock resets to 0:00; card routes directly to Lane 5 (`intake_incomplete`) | Regulatory blocker routes arrival to Intake Incomplete (`intake_incomplete`) |
| **Stage 5** | Check-In & Blocker Clearance | `button:has-text("Attest Verified & Clear")` & `button#btnReadyForRooming` | Photo ID verified; signed paper consent inspected on camera; blocker cleared to `✓ RESOLVED`; card advances to Lane 6 (`ready_for_intake`) | In-person paper consent attestation & identity verification |
| **Stage 6** | Send to Room & Start Encounter | `button:has-text("Send to Room")` | Room assigned to Treatment Room 1; card advances to Lane 7 (`ready_to_encounter`) with room chip | Visible room assignment; card progression shown on board |
| **Stage 7** | Clinical Intake & Vitals | `button#cfSaveVitalsBtn` & `button#btnReadyForProvider` | Vitals persisted (118/74 BP, 68 HR, 98.6°F, 99% O2, NKDA); ready for provider handoff | Baseline health profile established; opened on First Tab (`Encounter`) |
| **Stage 8** | GFE Statutory Authorization | `button:has-text("Sign & Authorize")` | Form 1: Dr. Sundaram signs 1-year standing authorization for tox, filler, IV | Statutory Good Faith Exam compliance (59 O.S. § 480) |
| **Stage 8** | Aesthetic Consultation | `button:has-text("Save Consultation")` | Form 2: Structural analysis & rejuvenation treatment plan documented | Multi-modal aesthetic assessment |
| **Stage 8** | Clinical Photography | `button:has-text("Save Photos")` | Form 3: 5 standardized angles stored under Tier 2 (`CHART_ONLY`) encryption | Tier 2 visual progress baseline |
| **Stage 8** | Neuromodulator Dose Mapping | `button:has-text("Save Treatment")` | Form 4 & 6: 36U Botox mapped across Glabella, Forehead, Crow's Feet; Lot #C3892-A1 logged | Verified facial dose mapping & DSCSA lot tracking |
| **Stage 8** | Dermal Filler with Aspiration | `button:has-text("Save Filler")` | Form 5: 1.0 mL Restylane Kysse vermilion border; 5s negative aspirate affirmed | Vascular safety & aspiration attestation |
| **Stage 8** | IV Wellness Therapy | `button:has-text("Start Infusion")` | Form 7: Myers' Cocktail IV infusion + Glutathione push; post vitals documented | Micronutrient & antioxidant wellness therapy |
| **Stage 8** | Provider Sign Encounter | `button#btnSignEncounter` | Encounter sealed with electronic signature; status updates to `completed`; card moves to Lane 10 (`ready_for_checkout`) | 7 aesthetic forms sealed; immutable clinical chart |
| **Stage 9** | Slow Checkout Review & POS Payment | `button#btnCollectPayment` | Workstation scrolled slow enough showing all itemized entries; Square Terminal POS payment of $1,293.00; balance due $0.00 with `[✓ PAID IN FULL]` | Deliberate checkout review & visible Square Terminal POS charging |
| **Stage 9** | Complete Visit & Retain Card on Board | `button#btnCompleteCheckout` | Card placed and retained in Lane 12 (`completed`); preserved on Kanban board for daily census & audit | Daily census & encounter history retention (not deleted) |
