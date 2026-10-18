# PracticeForceOne® Master Clinical & Operational Journey Suite: Touchmark Senior Living Communities
## Complete Atomic Stimulus-Response Specification across All 4 Healthcare & Living Practices (`PracticeForceOneTouchmark24.md`)

> **Governing Standards**: PracticeForceOne Clinical Architecture, AgentDLP & AgentCF  
> **Master Document ID**: `PracticeForceOneTouchmark24.md`  
> **Scenario Count**: **24 Unique Atomic Clinical & Operational Scenarios (`TM-01` through `TM-24`)**  
> **Target Enterprise**: **Touchmark Senior Living Communities** (`org_id: 99000000-0000-0000-0000-000000000001`, Bend, OR)  
> **Target Date**: **Sunday, October 11, 2026** (Revision 10/11/2026 Contiguous Schedule)  
> **Document Purpose**: Atomic, click-by-click stimulus-response specification for end-to-end automated regression harnesses, interactive walkthroughs, and Muse video synthesis. Every user interaction is documented as an isolated Stimulus-Response pair with exact DOM selectors, API payloads, system state transitions, and voiceover cues.
> **Database Reset Safety**: Every scenario contains an explicit **Stage 0** cascaded SQL purge block. All 24 resident personas are verified to have zero preexisting collisions in both DEV (`claimsprocessing`) and INT (`claimsprocessing_int`).

---

## 🔒 MANDATORY GOVERNANCE & AUDIO-VISUAL INVARIANTS (REVISION 10/11/2026)

1. **Zero Banned Words (`"record"` / `"records"`)**:
   * **NEVER** use the word `"record"` or `"records"` anywhere in spoken narration, audio manifests, or speech cues. (TTS engines mispronounce the verb as the noun "vinyl record").
   * Approved clinical alternatives: *"document"*, *"capture"*, *"enter"*, *"log"*, *"save"*, *"chart"*, or *"clinical chart"*.
2. **Neutral Action Narration (Never Speak Entered Values)**:
   * **NEVER** read out specific entered field values, vital statistics (blood pressure, heart rate, temperature, SpO2, pain scores), dates, phone numbers, addresses, lot numbers, doses, or dollar amounts in the spoken narrative.
   * Describe clinical actions neutrally so spoken audio never contradicts typed UI values (e.g., *"Sarah enters the baseline blood pressure and pulse before advancing to the clinical assessment."*).
3. **No Scheduling Pause**:
   * The scheduler modal must smoothly and immediately select provider, appointment type, calendar date, and slot upon opening without long dwell delays.
4. **Blocker Preservation & Front-Desk Quarantine**:
   * Pre-arrival clinical and regulatory blockers are **strictly preserved** through Registration Review (Lane 2) and Master Scheduling (Lanes 3 & 4).
   * Upon resident arrival, the card immediately quarantines in **Lane 5 (Intake Incomplete)** until staff completes on-camera verification and check-in attestation.
5. **Zero Test Data Collision & Pre-Flight Purge**:
   * All 24 test personas are distinct from permanently seeded production residents and previous demo suites.
   * Before executing or rerunning any scenario, execute its Stage 0 SQL script to cascade-delete all prior encounter, appointment, claim, and portal data.
6. **Canonical Invariant Filename & Extensibility Protocol**:
   * The file name **`PracticeForceOneTouchmark24.md`** is permanent and invariant.
   * Mirroring the canonical standard set by `PracticeForceOneDLP65.md` (which remains the permanent master anchor for the DLP suite regardless of subsequent additions), this document filename **remains identical and will not change** even as additional scenarios, edge-case journeys, or specialized practice variations are incorporated.
   * When subsequent clinical journeys or scenario batches are introduced, the document's internal narrative, metadata counters, and practice matrix are updated in place to explain the expanded scope, preserving stable references, permalinks, and integration harnesses.
7. **Multi-Repository Synchronization**:
   * Keep this specification synchronized identically across:
     - Root repository: `PracticeForceOneTouchmark24.md`
     - Training portal distribution: `jac2024/app/com/claimsprocessing/business/marketing-site/training/PracticeForceOneTouchmark24.md`
     - GitHub Wiki: `PracticeForceOne.wiki/PracticeForceOneTouchmark24.md`
     - ArchitectsCompanion Wiki: `ArchitectsCompanion.wiki/PracticeForceOneTouchmark24.md`

---

## Master Practice & Scenario Distribution Index (24 Atomic Scenarios)

| Practice Name | Practice ID | Code | Model & Blueprint | Scenario ID & Resident | Unique Clinical Focus & Blocker Tested |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Touchmark Assisted Living & Care** | `99000000-0000-0000-0000-000000000010` | `AL_CARE` | Cash/Care Plan (`billsInsurance: false`) | **TM-01** · Constance Holloway | Memory Care Admission, Wandering/Elopement Risk (`BLOCK-AL-ELOPE`) & eMAR 4-Pass Review |
| **Touchmark Assisted Living & Care** | `99000000-0000-0000-0000-000000000010` | `AL_CARE` | Cash/Care Plan (`billsInsurance: false`) | **TM-02** · Franklin Fairchild | Acuity Tier 3 Escalation, Fall Risk Assessment (`BLOCK-AL-FALL`) & Oregon DHS ADL Matrix |
| **Touchmark Assisted Living & Care** | `99000000-0000-0000-0000-000000000010` | `AL_CARE` | Cash/Care Plan (`billsInsurance: false`) | **TM-03** · Rosalind Carlisle | Move-In Advance Directive Gate, Missing State POLST / DNR Blocker (`BLOCK-AL-POLST`) |
| **Touchmark Assisted Living & Care** | `99000000-0000-0000-0000-000000000010` | `AL_CARE` | Cash/Care Plan (`billsInsurance: false`) | **TM-04** · Eugene Abernathy | Infection Control Gate, Mandatory TB Screening & Communal Dining Blocker (`BLOCK-AL-TB`) |
| **Touchmark Assisted Living & Care** | `99000000-0000-0000-0000-000000000010` | `AL_CARE` | Cash/Care Plan (`billsInsurance: false`) | **TM-05** · Sylvia Pemberton | Controlled Substance Pain Regimen, Dual-Nurse eMAR Witness Blocker (`BLOCK-AL-CONTROLLED`) |
| **Touchmark Assisted Living & Care** | `99000000-0000-0000-0000-000000000010` | `AL_CARE` | Cash/Care Plan (`billsInsurance: false`) | **TM-06** · Clarence Lockwood | 30-Day Respite Stay Agreement, Per-Diem Ledger Billing & Deposit Blocker (`BLOCK-AL-RESPITE`) |
| **Touchmark Outpatient Rehab & Therapy** | `99000000-0000-0000-0000-000000000020` | `PT_REHAB` | Insurance Claims (`billsInsurance: true`) | **TM-07** · Adelaide Montgomery | PT Initial Evaluation, Insurance Pre-Auth Blocker (`BLOCK-PT-AUTH`) & Berg/TUG Baseline |
| **Touchmark Outpatient Rehab & Therapy** | `99000000-0000-0000-0000-000000000020` | `PT_REHAB` | Insurance Claims (`billsInsurance: true`) | **TM-08** · Theodore Kensington | OT Stroke Recovery, CMS 8-Minute Rule Allocation & Therapy Cap KX Blocker (`BLOCK-OT-KX`) |
| **Touchmark Outpatient Rehab & Therapy** | `99000000-0000-0000-0000-000000000020` | `PT_REHAB` | Insurance Claims (`billsInsurance: true`) | **TM-09** · Archibald Sterling-Cole | Speech Therapy (SLP) Dysphagia, Missing Physician Script Blocker (`BLOCK-ST-ORDER`) |
| **Touchmark Outpatient Rehab & Therapy** | `99000000-0000-0000-0000-000000000020` | `PT_REHAB` | Insurance Claims (`billsInsurance: true`) | **TM-10** · Henrietta Caldwell | Therapy Plan of Care (POC) 90-Day Recertification & Physician Co-Signature Gate (`BLOCK-PT-CERT`) |
| **Touchmark Outpatient Rehab & Therapy** | `99000000-0000-0000-0000-000000000020` | `PT_REHAB` | Insurance Claims (`billsInsurance: true`) | **TM-11** · Benton Harrington | Maintenance Therapy Transition, Mandatory Medicare ABN Form CMS-R-131 (`BLOCK-PT-ABN`) |
| **Touchmark Outpatient Rehab & Therapy** | `99000000-0000-0000-0000-000000000020` | `PT_REHAB` | Insurance Claims (`billsInsurance: true`) | **TM-12** · Gwendolyn Thorne | Physical Therapy Discharge Encounter, Comparative Goal Scrub & CMS-1500 Release |
| **Touchmark Home Health** | `99000000-0000-0000-0000-000000000030` | `HOME_HLTH` | Insurance Claims (`billsInsurance: true`) | **TM-13** · Miriam Davenport | Home Health Start of Care (SOC), OASIS-E & Homebound Certification Blocker (`BLOCK-HH-HOMEBOUND`) |
| **Touchmark Home Health** | `99000000-0000-0000-0000-000000000030` | `HOME_HLTH` | Insurance Claims (`billsInsurance: true`) | **TM-14** · Garrison Prescott | Skilled Nursing Wound Care Protocol, Staging & Med Reconciliation Blocker (`BLOCK-HH-MEDREC`) |
| **Touchmark Home Health** | `99000000-0000-0000-0000-000000000030` | `HOME_HLTH` | Insurance Claims (`billsInsurance: true`) | **TM-15** · Percival Winthrop | Resumption of Care (ROC) Post-Hospital Stay & 48-Hour Assessment Blocker (`BLOCK-HH-ROC48`) |
| **Touchmark Home Health** | `99000000-0000-0000-0000-000000000030` | `HOME_HLTH` | Insurance Claims (`billsInsurance: true`) | **TM-16** · Cordelia Danforth | 60-Day Episodic Recertification & CMS-485 Plan of Care Co-Signature Blocker (`BLOCK-HH-485SIGN`) |
| **Touchmark Home Health** | `99000000-0000-0000-0000-000000000030` | `HOME_HLTH` | Insurance Claims (`billsInsurance: true`) | **TM-17** · Silas Weatherby | Visiting PT In-Home Safety & Suite Architectural Fall Hazard Evaluation (`BLOCK-HH-SAFETY`) |
| **Touchmark Home Health** | `99000000-0000-0000-0000-000000000030` | `HOME_HLTH` | Insurance Claims (`billsInsurance: true`) | **TM-18** · Genevieve Beaumont | Final Episode Discharge, Clinical OASIS-E Lock & Final PDGM Claim Release (`BLOCK-HH-DISCHARGE`) |
| **Touchmark Wellness & Active Life** | `99000000-0000-0000-0000-000000000040` | `WELLNESS` | Direct POS / Membership (`billsInsurance: false`) | **TM-19** · Salvatore Moretti | Senior Longevity Functional Fitness & Cardiac Medical Clearance Blocker (`BLOCK-WL-CLEARANCE`) |
| **Touchmark Wellness & Active Life** | `99000000-0000-0000-0000-000000000040` | `WELLNESS` | Direct POS / Membership (`billsInsurance: false`) | **TM-20** · Bernadette Beaulieu | Group Tai Chi Fall Prevention Class, Liability Waiver Blocker (`BLOCK-WL-WAIVER`) & Multi-Pass |
| **Touchmark Wellness & Active Life** | `99000000-0000-0000-0000-000000000040` | `WELLNESS` | Direct POS / Membership (`billsInsurance: false`) | **TM-21** · Dominic Marchetti | Monthly Membership Auto-Renewal & Payment Decline Recovery Blocker (`BLOCK-WL-PAYMENT`) |
| **Touchmark Wellness & Active Life** | `99000000-0000-0000-0000-000000000040` | `WELLNESS` | Direct POS / Membership (`billsInsurance: false`) | **TM-22** · Lucinda Albright | Parkinson's Movement Program Enrollment & Neurological Clearance Blocker (`BLOCK-WL-NEURO`) |
| **Touchmark Wellness & Active Life** | `99000000-0000-0000-0000-000000000040` | `WELLNESS` | Direct POS / Membership (`billsInsurance: false`) | **TM-23** · Ignacio Vasquez | Retail Pro Shop POS Order Entry with Apartment Room Ledger Posting (`BLOCK-WL-ROOMCHARGE`) |
| **Touchmark Wellness & Active Life** | `99000000-0000-0000-0000-000000000040` | `WELLNESS` | Direct POS / Membership (`billsInsurance: false`) | **TM-24** · Estelle Broussard | Senior Resident Guest Day Pass & Minor Aquatic Safety Waiver Blocker (`BLOCK-WL-GUEST`) |

---

# SECTION 1: TOUCHMARK ASSISTED LIVING & CARE (`AL_CARE`)
### Practice ID: `99000000-0000-0000-0000-000000000010` | Care Model: Senior Assisted Living & Memory Care (Cash/Care Plan)

---

## Scenario TM-01: Memory Care Admission with Wandering/Elopement Blocker & eMAR Review
* **Resident Persona**: **Constance Holloway** (Female, DOB: `1943-04-14`, Age 83, Magnolia Suite 22)
* **Designated Proxy / Contact**: **Richard Holloway (Son & Healthcare POA)**
* **Attending Provider**: **Dr. Rebecca Lin, MD, CMD (99000000-0000-0000-0004-000000000005)**
* **Lead Staff**: **Sarah Jenkins, RN, BSN (99000000-0000-0000-0004-000000000002)**
* **Scenario Goal**: Execute an end-to-end memory care admission workflow starting from designated POA digital intake, triggering the mandatory Memory Care Wandering & Elopement Risk Blocker (BLOCK-AL-ELOPE), quarantining the card upon arrival, clearing the blocker through nurse verification, conducting an in-suite memory care cognitive evaluation (99483) with 4-pass eMAR review, and completing monthly care plan billing.
* **Why This Scenario is Unique**:
  1. **Designated Legal Proxy Workflow**: Demonstrates family member proxy registration on behalf of a resident with severe cognitive impairment.
  1. **Statutory Safety Blocker (BLOCK-AL-ELOPE)**: Proves safety gating that prevents resident suite rooming until wander-guard bracelet and perimeter sensor enrollment are clinically certified.
  1. **Senior Living eMAR & Care Plan Integration**: Illustrates medication administration schedule review and non-insurance facility care plan billing.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL (`claimsprocessing` / `claimsprocessing_int`):

```sql
DO $$
DECLARE
    v_pids UUID[];
    v_uids UUID[];
    v_eids UUID[];
BEGIN
    SELECT array_agg(id) INTO v_pids FROM patients WHERE first_name ILIKE '%Constance%' AND last_name ILIKE '%Holloway%';
    SELECT array_agg(id) INTO v_uids FROM portal_users WHERE (first_name ILIKE '%Constance%' OR first_name ILIKE '%Richard%') AND (last_name ILIKE '%Holloway%' OR last_name ILIKE '%Holloway%');
    
    IF v_pids IS NOT NULL THEN
        SELECT array_agg(id) INTO v_eids FROM encounters WHERE patient_id = ANY(v_pids);
        IF v_eids IS NOT NULL THEN
            DELETE FROM encounter_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_versions WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_amendments WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_hpi WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_ros WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_diagnoses WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_charges WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_assessment_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM em_coding_history WHERE encounter_id = ANY(v_eids);
            DELETE FROM charge_review_queue WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_tasks WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_consent WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_photograph WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_treatment_line WHERE encounter_id = ANY(v_eids);
            DELETE FROM letter_executions WHERE encounter_id = ANY(v_eids);
            DELETE FROM order_dx_pointers WHERE encounter_id = ANY(v_eids);
            DELETE FROM review_attestations WHERE encounter_id = ANY(v_eids);
            DELETE FROM source_record_events WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_vitals WHERE encounter_id = ANY(v_eids);
        END IF;

        DELETE FROM appointments WHERE patient_id = ANY(v_pids);
        DELETE FROM appointment_waitlist WHERE patient_id = ANY(v_pids);
        DELETE FROM claims WHERE patient_id = ANY(v_pids);
        DELETE FROM authorizations WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_checks WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM erx_prescriptions WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_manual_cards WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_schedule_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_allergies WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_care_gap_records WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_demographics_log WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_implants WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_insurances WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_medications WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payment_method WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payments WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_problems WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_statements WHERE patient_id = ANY(v_pids);
        DELETE FROM payment_transaction WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_interpretation WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_report WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_review WHERE patient_id = ANY(v_pids);
        DELETE FROM resident_med_passes WHERE resident_id = ANY(v_pids);
        DELETE FROM resident_adl_logs WHERE resident_id = ANY(v_pids);
        DELETE FROM telephone_encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM acct_deferred_revenue_contracts WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_practices WHERE patient_id = ANY(v_pids);
        DELETE FROM portal_patient_relationships WHERE patient_id = ANY(v_pids);
        DELETE FROM encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM patients WHERE id = ANY(v_pids);
    END IF;

    IF v_uids IS NOT NULL THEN
        DELETE FROM portal_check_in_questionnaires WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_email_confirmations WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_kiosk_check_in_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_establishment_requests WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_relationships WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_quick_access_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_sessions WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_users WHERE id = ANY(v_uids);
    END IF;
END $$;
```

### Step 1.1: Designated POA Portal Access & Resident Identity Intake
* **Actor**: Richard Holloway (POA)
* **Stimulus**: Open browser to http://127.0.0.1:8080/portal/register.html?practiceId=99000000-0000-0000-0000-000000000010
* **Response**: Portal loads Touchmark Assisted Living & Care branding, displaying resident admission options and button #btnStartRegistration.
* **Narration**: *"Richard Holloway opens the Touchmark Assisted Living portal to complete the memory care admission intake for his mother."*

### Step 1.2: Enter Resident Demographics & Unit Assignment
* **Actor**: Richard Holloway
* **Stimulus**: Enter resident name Constance Holloway, DOB 1943-04-14, Unit Magnolia Suite 22, and proxy relationship Son / Healthcare POA into the intake wizard.
* **Response**: System validates senior living admission fields, calculates age (83 years), and flags memory care unit designation.
* **Narration**: *"He provides personal demographic details, designated suite information, and power of attorney contact information."*

### Step 1.3: Trigger Memory Care Wandering Blocker (BLOCK-AL-ELOPE)
* **Actor**: Richard Holloway
* **Stimulus**: In Cognitive & Behavioral History, select Diagnosed Alzheimer's Disease with Active Exit Seeking / Wandering History.
* **Response**: Form triggers statutory alert BLOCK-AL-ELOPE (Mandatory Elopement Risk & Wander-Guard Protocol Required). Badge ⚠ Safety Blocker Flagged displays in telemetry.
* **Narration**: *"Richard discloses his mother's history of wandering, prompting the clinical governance engine to establish an elopement safety blocker."*

### Step 1.4: POA Electronic Signature & Legal Attestation
* **Actor**: Richard Holloway
* **Stimulus**: Check admission agreement, advance directive (DNR) acknowledgment, and type Richard Holloway (POA) into #cf_consents_signer and click submit.
* **Response**: Cryptographic consent hash generated. Network sends POST /api/portal/auth/register returning HTTP 201 Created.
* **Narration**: *"Signs the admission agreement and legal authorizations on behalf of the resident, submitting the file to the clinic control tower."*

### Step 1.5: Front-Desk Card Routing to Lane 2 (Registration Review)
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Open Kanban board at http://127.0.0.1:8080/ui/kanban.html?practiceId=99000000-0000-0000-0000-000000000010.
* **Response**: Constance Holloway's card appears in Lane 2 (review_registration) bearing the BLOCK-AL-ELOPE alert chip.
* **Narration**: *"Sarah views the incoming memory care admission card in registration review."*

### Step 1.6: Review Admission File & Preserve Blocker
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Click Constance Holloway's card in Lane 2, open review drawer, inspect POA documents, and click #btnCreatePatientChart.
* **Response**: Unified senior living resident chart created. The BLOCK-AL-ELOPE blocker is strictly preserved. Card advances to Lane 3 (appointment_needed).
* **Narration**: *"Sarah verifies the legal power of attorney documents and creates the resident chart, ensuring the elopement safety blocker remains active."*

### Step 1.7: Schedule In-Suite Clinical Admission Assessment
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Open scheduling modal, select Dr. Rebecca Lin MD, visit type Memory Care Cognitive & Elopement Safety Assessment (99483), select date on calendar, and confirm slot.
* **Response**: Appointment booked in database. Card moves to Lane 4 (patient_scheduled).
* **Narration**: *"Schedules the comprehensive in-suite admission assessment with the attending physician."*

### Step 1.8: Resident Arrival & Quarantine in Lane 5 (Intake Incomplete)
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Click Mark Resident Arrived on card.
* **Response**: Card immediately transfers to Lane 5 (Intake Incomplete) due to the unassessed BLOCK-AL-ELOPE blocker. Board visually halts further rooming.
* **Narration**: *"Upon arrival, the clinical safety engine quarantines the resident in Intake Incomplete until mandatory elopement precautions are verified."*

### Step 1.9: Front-Desk Check-In & Blocker Clearance Attestation
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Open Check-In modal, inspect wander-guard RF wristband ID, confirm perimeter sensor pairing, click Resolve Elopement Blocker, and click Confirm Check-In.
* **Response**: BLOCK-AL-ELOPE resolves to cleared status in database. Card smoothly moves to Lane 6 (ready_for_treatment_room).
* **Narration**: *"Sarah confirms the wander-guard device is operational and verified, clearing the statutory blocker at check-in."*

### Step 1.10: Assign Resident Suite & Handoff to Provider
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Select Magnolia Suite 22 from rooming menu and click Send to Room.
* **Response**: Card updates with Magnolia Suite 22 room chip and advances to Lane 7 (ready_for_provider).
* **Narration**: *"Assigns the residential suite and prepares the clinical handoff for the physician."*

### Step 1.11: Attending Physician In-Suite Clinical Encounter
* **Actor**: Dr. Rebecca Lin, MD
* **Stimulus**: Open encounter from card. Navigate to Clinical Assessment. Review Mini-Mental State Examination (MMSE) score, orientation, and safety behaviors.
* **Response**: Clinical form captures cognitive impairment staging, behavioral baseline, and wandering precautions under CPT 99483.
* **Narration**: *"Dr. Lin opens the clinical encounter to document the comprehensive cognitive and behavioral assessment."*

### Step 1.12: eMAR 4-Pass Medication Administration Reconciliation
* **Actor**: Dr. Rebecca Lin, MD / Sarah Jenkins, RN
* **Stimulus**: Click eMAR Reconciliation tab. Verify the 4-pass daily medication schedule (Morning, Noon, Evening, Bedtime) including memantine and donepezil.
* **Response**: eMAR schedule validated with active prescriber signatures and zero conflicting drug interactions.
* **Narration**: *"The clinical team reviews and confirms the four-pass daily medication administration schedule."*

### Step 1.13: Provider Attestation & Encounter Sign-Off
* **Actor**: Dr. Rebecca Lin, MD
* **Stimulus**: Enter clinical summary in chart, click Sign & Finalize Encounter, and enter electronic PIN.
* **Response**: Encounter status transitions to COMPLETED. Cryptographic signature stored. Card advances to Lane 11 (ready_for_checkout).
* **Narration**: *"Dr. Lin signs and seals the clinical assessment, routing the file to billing and administration."*

### Step 1.14: Monthly Care Plan Billing & Resident Departure
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Open Checkout from card. Verify monthly memory care baseline fee ($350.00 care coordination tier). Apply to resident ledger. Click Finalize Resident Checkout.
* **Response**: Ledger updates with zero outstanding balance. Card moves to Lane 12 (completed) with persistent operational audit trail.
* **Narration**: *"Sarah applies the care coordination tier to the resident account and completes checkout, archiving the encounter in the audit trail."*

---

## Scenario TM-02: Assisted Living Acuity Tier Escalation with Fall Risk Blocker
* **Resident Persona**: **Franklin Fairchild** (Male, DOB: `1939-11-03`, Age 86, Suite 305)
* **Designated Proxy / Contact**: **Laura Fairchild (Daughter / Designated Contact)**
* **Attending Provider**: **Dr. Rebecca Lin, MD, CMD (99000000-0000-0000-0004-000000000005)**
* **Lead Staff**: **Sarah Jenkins, RN, BSN (99000000-0000-0000-0004-000000000002)**
* **Scenario Goal**: Conduct an assisted living semi-annual acuity reassessment, triggering the High Fall Risk & Orthostatic Vitals Blocker (BLOCK-AL-FALL), documenting the 6-domain Oregon DHS 411-054 ADL tracking matrix, upgrading the care tier to Tier 3, and issuing orders for physical therapy evaluation.
* **Why This Scenario is Unique**:
  1. **State-Regulated ADL Assessment**: Demonstrates documentation of the 6 core Activities of Daily Living (ADLs) required for state residential care licensing.
  1. **Clinical Fall Safety Blocker (BLOCK-AL-FALL)**: Requires objective orthostatic vital signs (lying/sitting/standing blood pressure) before clinical release.
  1. **Care Tier Escalation & Multi-Disciplinary Referral**: Shows automated escalation from Tier 2 to Tier 3 with electronic cross-referral to Touchmark Outpatient Rehab.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL (`claimsprocessing` / `claimsprocessing_int`):

```sql
DO $$
DECLARE
    v_pids UUID[];
    v_uids UUID[];
    v_eids UUID[];
BEGIN
    SELECT array_agg(id) INTO v_pids FROM patients WHERE first_name ILIKE '%Franklin%' AND last_name ILIKE '%Fairchild%';
    SELECT array_agg(id) INTO v_uids FROM portal_users WHERE (first_name ILIKE '%Franklin%' OR first_name ILIKE '%Laura%') AND (last_name ILIKE '%Fairchild%' OR last_name ILIKE '%Fairchild%');
    
    IF v_pids IS NOT NULL THEN
        SELECT array_agg(id) INTO v_eids FROM encounters WHERE patient_id = ANY(v_pids);
        IF v_eids IS NOT NULL THEN
            DELETE FROM encounter_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_versions WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_amendments WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_hpi WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_ros WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_diagnoses WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_charges WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_assessment_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM em_coding_history WHERE encounter_id = ANY(v_eids);
            DELETE FROM charge_review_queue WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_tasks WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_consent WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_photograph WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_treatment_line WHERE encounter_id = ANY(v_eids);
            DELETE FROM letter_executions WHERE encounter_id = ANY(v_eids);
            DELETE FROM order_dx_pointers WHERE encounter_id = ANY(v_eids);
            DELETE FROM review_attestations WHERE encounter_id = ANY(v_eids);
            DELETE FROM source_record_events WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_vitals WHERE encounter_id = ANY(v_eids);
        END IF;

        DELETE FROM appointments WHERE patient_id = ANY(v_pids);
        DELETE FROM appointment_waitlist WHERE patient_id = ANY(v_pids);
        DELETE FROM claims WHERE patient_id = ANY(v_pids);
        DELETE FROM authorizations WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_checks WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM erx_prescriptions WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_manual_cards WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_schedule_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_allergies WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_care_gap_records WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_demographics_log WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_implants WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_insurances WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_medications WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payment_method WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payments WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_problems WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_statements WHERE patient_id = ANY(v_pids);
        DELETE FROM payment_transaction WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_interpretation WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_report WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_review WHERE patient_id = ANY(v_pids);
        DELETE FROM resident_med_passes WHERE resident_id = ANY(v_pids);
        DELETE FROM resident_adl_logs WHERE resident_id = ANY(v_pids);
        DELETE FROM telephone_encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM acct_deferred_revenue_contracts WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_practices WHERE patient_id = ANY(v_pids);
        DELETE FROM portal_patient_relationships WHERE patient_id = ANY(v_pids);
        DELETE FROM encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM patients WHERE id = ANY(v_pids);
    END IF;

    IF v_uids IS NOT NULL THEN
        DELETE FROM portal_check_in_questionnaires WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_email_confirmations WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_kiosk_check_in_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_establishment_requests WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_relationships WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_quick_access_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_sessions WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_users WHERE id = ANY(v_uids);
    END IF;
END $$;
```

### Step 2.1: Resident Quarterly Health Status Portal Update
* **Actor**: Laura Fairchild
* **Stimulus**: Log into portal at http://127.0.0.1:8080/portal/check-in.html?practiceId=99000000-0000-0000-0000-000000000010.
* **Response**: Portal opens Franklin Fairchild's ongoing assisted living care profile.
* **Narration**: *"Laura Fairchild accesses the family portal to complete her father's scheduled care reassessment questionnaire."*

### Step 2.2: Disclose Unassisted Fall Incident & Trigger Blocker (BLOCK-AL-FALL)
* **Actor**: Laura Fairchild
* **Stimulus**: In Functional Mobility questionnaire, check Experienced unassisted fall in suite within last 30 days and Requires two-person transfer assistance.
* **Response**: Clinical engine triggers BLOCK-AL-FALL (High Fall Risk & Mandatory Orthostatic Screening Blocker).
* **Narration**: *"Reporting a recent fall incident immediately activates the clinical fall risk governance blocker."*

### Step 2.3: Front-Desk Quarantines Card in Lane 5 (Intake Incomplete)
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: View Kanban board. As Franklin arrives at the wellness clinic, mark arrived.
* **Response**: Card lands in Lane 5 (Intake Incomplete) displaying BLOCK-AL-FALL alert badge.
* **Narration**: *"The resident card quarantines in Intake Incomplete due to the active fall safety alert."*

### Step 2.4: Conduct Orthostatic Blood Pressure & Clear Fall Blocker
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: In Check-In workstation, enter lying, sitting, and standing blood pressures, verify walker stability, and click Authorize Safety Clearance.
* **Response**: Orthostatic vitals log to database. Blocker resolves. Card advances to Lane 6 (ready_for_treatment_room).
* **Narration**: *"Sarah documents baseline orthostatic vital signs and confirms mobility equipment clearance, resolving the safety blocker."*

### Step 2.5: In-Suite Encounter & Oregon DHS 411-054 ADL Assessment
* **Actor**: Dr. Rebecca Lin, MD
* **Stimulus**: Open clinical encounter. Navigate to Resident ADL Tracking tab. Document scores across 6 domains: Bathing (Level 3), Dressing (Level 3), Toileting (Level 2), Mobility (Level 3), Eating (Level 1), and Cognition (Level 2).
* **Response**: System computes aggregate acuity score (14 points), triggering recommendation for Level of Care Tier 3.
* **Narration**: *"Dr. Lin opens the clinical encounter to document the six standard daily living activity domains under state regulatory guidelines."*

### Step 2.6: Care Tier Reclassification & Physical Therapy Order
* **Actor**: Dr. Rebecca Lin, MD
* **Stimulus**: Select Escalate to Assisted Living Tier 3. In Orders tab, enter electronic referral for Outpatient Physical Therapy Gait & Balance Evaluation to practice PT_REHAB.
* **Response**: Patient acuity tier updates in database (level_of_care_tier = 'AL_TIER_3'). Cross-practice order transmits to Touchmark Outpatient Rehab queue.
* **Narration**: *"The physician confirms the care tier escalation and submits an order for outpatient physical therapy evaluation."*

### Step 2.7: Encounter Finalization & Care Plan Archive
* **Actor**: Dr. Rebecca Lin, MD / Sarah Jenkins, RN
* **Stimulus**: Sign encounter with electronic PIN. Complete checkout in administration console.
* **Response**: Updated care plan published to family portal. Card archives into Lane 12 (completed).
* **Narration**: *"The encounter is signed and sealed, updating the care plan and archiving the work item in the clinical governance board."*

---

## Scenario TM-03: Assisted Living Move-In with Missing POLST / Advance Directive Blocker
* **Resident Persona**: **Rosalind Carlisle** (Female, DOB: `1940-08-11`, Age 86, Magnolia Suite 18)
* **Designated Proxy / Contact**: **Arthur Carlisle (Son & Legal Representative)**
* **Attending Provider**: **Dr. Rebecca Lin, MD, CMD (99000000-0000-0000-0004-000000000005)**
* **Lead Staff**: **Sarah Jenkins, RN, BSN (99000000-0000-0000-0004-000000000002)**
* **Scenario Goal**: Execute an assisted living move-in intake for a resident lacking statutory Oregon POLST (Physician Orders for Life-Sustaining Treatment) documentation, triggering the Missing POLST / Advance Directive Blocker (BLOCK-AL-POLST), holding suite occupancy until clinical review, completing physician consultation to establish code status, uploading verified state POLST registry documentation, and completing facility onboarding.
* **Why This Scenario is Unique**:
  1. **Statutory Senior Living Move-In Mandate**: Enforces Oregon Administrative Rule requirement for discrete code status (DNR vs Full Code) prior to independent suite occupancy.
  1. **Clinical POLST Registry Integration**: Captures cardiopulmonary resuscitation, medical interventions (comfort vs full), and artificially administered nutrition orders.
  1. **Emergency Preparedness Handoff**: Transmits verified POLST summary to front-desk emergency responder binder and digital quick-access badge.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL (`claimsprocessing` / `claimsprocessing_int`):

```sql
DO $$
DECLARE
    v_pids UUID[];
    v_uids UUID[];
    v_eids UUID[];
BEGIN
    SELECT array_agg(id) INTO v_pids FROM patients WHERE first_name ILIKE '%Rosalind%' AND last_name ILIKE '%Carlisle%';
    SELECT array_agg(id) INTO v_uids FROM portal_users WHERE (first_name ILIKE '%Rosalind%' OR first_name ILIKE '%Arthur%') AND (last_name ILIKE '%Carlisle%' OR last_name ILIKE '%Carlisle%');
    
    IF v_pids IS NOT NULL THEN
        SELECT array_agg(id) INTO v_eids FROM encounters WHERE patient_id = ANY(v_pids);
        IF v_eids IS NOT NULL THEN
            DELETE FROM encounter_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_versions WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_amendments WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_hpi WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_ros WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_diagnoses WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_charges WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_assessment_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM em_coding_history WHERE encounter_id = ANY(v_eids);
            DELETE FROM charge_review_queue WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_tasks WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_consent WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_photograph WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_treatment_line WHERE encounter_id = ANY(v_eids);
            DELETE FROM letter_executions WHERE encounter_id = ANY(v_eids);
            DELETE FROM order_dx_pointers WHERE encounter_id = ANY(v_eids);
            DELETE FROM review_attestations WHERE encounter_id = ANY(v_eids);
            DELETE FROM source_record_events WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_vitals WHERE encounter_id = ANY(v_eids);
        END IF;

        DELETE FROM appointments WHERE patient_id = ANY(v_pids);
        DELETE FROM appointment_waitlist WHERE patient_id = ANY(v_pids);
        DELETE FROM claims WHERE patient_id = ANY(v_pids);
        DELETE FROM authorizations WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_checks WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM erx_prescriptions WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_manual_cards WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_schedule_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_allergies WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_care_gap_records WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_demographics_log WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_implants WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_insurances WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_medications WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payment_method WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payments WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_problems WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_statements WHERE patient_id = ANY(v_pids);
        DELETE FROM payment_transaction WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_interpretation WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_report WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_review WHERE patient_id = ANY(v_pids);
        DELETE FROM resident_med_passes WHERE resident_id = ANY(v_pids);
        DELETE FROM resident_adl_logs WHERE resident_id = ANY(v_pids);
        DELETE FROM telephone_encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM acct_deferred_revenue_contracts WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_practices WHERE patient_id = ANY(v_pids);
        DELETE FROM portal_patient_relationships WHERE patient_id = ANY(v_pids);
        DELETE FROM encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM patients WHERE id = ANY(v_pids);
    END IF;

    IF v_uids IS NOT NULL THEN
        DELETE FROM portal_check_in_questionnaires WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_email_confirmations WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_kiosk_check_in_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_establishment_requests WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_relationships WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_quick_access_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_sessions WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_users WHERE id = ANY(v_uids);
    END IF;
END $$;
```

### Step 3.1: Move-In Intake Submission Lacking POLST Documentation
* **Actor**: Arthur Carlisle (Son)
* **Stimulus**: Submit portal move-in packet for Rosalind Carlisle at http://127.0.0.1:8080/portal/register.html?practiceId=99000000-0000-0000-0000-000000000010 leaving POLST / Advance Directive section unchecked.
* **Response**: Registration intake validates general fields but emits BLOCK-AL-POLST (Mandatory Oregon POLST / DNR Order Missing). Telemetry badge displays ⚠ Statutory Legal Gate.
* **Narration**: *"Arthur submits the move-in documentation without an active POLST order, triggering the statutory advance directive blocker."*

### Step 3.2: Registration Review & Blocker Hold in Lane 2
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Open Kanban board. View Rosalind Carlisle card in Lane 2 displaying BLOCK-AL-POLST.
* **Response**: Review drawer marks advance directive status as PENDING CLINICAL CONSULT. Card routes to Lane 3 with blocker active.
* **Narration**: *"Sarah flags the missing advance directive in registration review, preserving the safety gate for clinical consultation."*

### Step 3.3: Schedule Physician POLST & Code Status Consultation
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Book appointment with Dr. Rebecca Lin MD for Move-In POLST Consultation and Care Planning.
* **Response**: Appointment confirmed on calendar. Card advances to Lane 4 (patient_scheduled).
* **Narration**: *"Schedules the code status and care planning consultation with the medical director."*

### Step 3.4: Resident Arrival & Quarantine in Lane 5
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Mark Rosalind Carlisle arrived at facility lobby.
* **Response**: Card immediately transfers into Lane 5 (Intake Incomplete) halting suite key release until blocker clearance.
* **Narration**: *"Upon resident arrival, the control board halts suite admission in Intake Incomplete pending physician code status confirmation."*

### Step 3.5: Physician POLST Execution & Blocker Resolution
* **Actor**: Dr. Rebecca Lin, MD / Sarah Jenkins, RN
* **Stimulus**: Review life-sustaining wishes with resident and son. Complete digital Oregon POLST: DNR (Do Not Resuscitate), Limited Additional Interventions, No Tube Feeding. Upload signed document and click Clear POLST Blocker.
* **Response**: POLST hash registered in database. BLOCK-AL-POLST clears. Card advances to Lane 6 (ready_for_treatment_room).
* **Narration**: *"Dr. Lin completes the standardized life-sustaining treatment order with the family, clearing the statutory blocker."*

### Step 3.6: Rooming to Magnolia Suite 18 & Clinical Sign-Off
* **Actor**: Sarah Jenkins, RN / Dr. Rebecca Lin, MD
* **Stimulus**: Assign room Magnolia Suite 18. Complete move-in nursing assessment and sign chart with PIN.
* **Response**: Suite occupancy confirmed. POLST summary badges display on chart face. Card moves to Lane 11 for checkout.
* **Narration**: *"Assigns the residential suite and seals the admission documentation in the clinical file."*

### Step 3.7: Move-In Account Finalization
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Open Checkout from card. Post standard move-in coordination charge ($285.00) to resident account. Complete checkout.
* **Response**: Ledger registers entry. Card advances to Lane 12 (completed).
* **Narration**: *"Sarah completes the move-in accounting review, finalizing the resident admission workflow in the governance board."*

---

## Scenario TM-04: Infection Control Gate with Mandatory TB Screening & Communal Clearance Blocker
* **Resident Persona**: **Eugene Abernathy** (Male, DOB: `1938-03-29`, Age 88, Suite 208)
* **Designated Proxy / Contact**: **Self (Mentally Capable / Independent)**
* **Attending Provider**: **Dr. Rebecca Lin, MD, CMD (99000000-0000-0000-0004-000000000005)**
* **Lead Staff**: **Sarah Jenkins, RN, BSN (99000000-0000-0000-0004-000000000002)**
* **Scenario Goal**: Enforce state residential care infection control requirements by triggering the Mandatory TB Screening & Communal Clearance Blocker (BLOCK-AL-TB) during assisted living move-in, placing the resident on temporary suite meal delivery, placing and reading a negative QuantiFERON gold laboratory report, certifying infection clearance, and lifting communal restrictions.
* **Why This Scenario is Unique**:
  1. **Infection Surveillance Mandate**: Demonstrates state Department of Health tuberculosis screening gating required before new residents enter communal dining or activity spaces.
  1. **Temporary Facility Quarantine Protocol**: Automates temporary meal tray delivery orders while communal access remains restricted.
  1. **Laboratory Diagnostic Clearance**: Shows integration of verified blood assay or Mantoux skin test results directly clearing facility infection gates.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL (`claimsprocessing` / `claimsprocessing_int`):

```sql
DO $$
DECLARE
    v_pids UUID[];
    v_uids UUID[];
    v_eids UUID[];
BEGIN
    SELECT array_agg(id) INTO v_pids FROM patients WHERE first_name ILIKE '%Eugene%' AND last_name ILIKE '%Abernathy%';
    SELECT array_agg(id) INTO v_uids FROM portal_users WHERE first_name ILIKE '%Eugene%' AND last_name ILIKE '%Abernathy%';
    
    IF v_pids IS NOT NULL THEN
        SELECT array_agg(id) INTO v_eids FROM encounters WHERE patient_id = ANY(v_pids);
        IF v_eids IS NOT NULL THEN
            DELETE FROM encounter_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_versions WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_amendments WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_hpi WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_ros WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_diagnoses WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_charges WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_assessment_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM em_coding_history WHERE encounter_id = ANY(v_eids);
            DELETE FROM charge_review_queue WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_tasks WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_consent WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_photograph WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_treatment_line WHERE encounter_id = ANY(v_eids);
            DELETE FROM letter_executions WHERE encounter_id = ANY(v_eids);
            DELETE FROM order_dx_pointers WHERE encounter_id = ANY(v_eids);
            DELETE FROM review_attestations WHERE encounter_id = ANY(v_eids);
            DELETE FROM source_record_events WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_vitals WHERE encounter_id = ANY(v_eids);
        END IF;

        DELETE FROM appointments WHERE patient_id = ANY(v_pids);
        DELETE FROM appointment_waitlist WHERE patient_id = ANY(v_pids);
        DELETE FROM claims WHERE patient_id = ANY(v_pids);
        DELETE FROM authorizations WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_checks WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM erx_prescriptions WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_manual_cards WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_schedule_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_allergies WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_care_gap_records WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_demographics_log WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_implants WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_insurances WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_medications WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payment_method WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payments WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_problems WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_statements WHERE patient_id = ANY(v_pids);
        DELETE FROM payment_transaction WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_interpretation WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_report WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_review WHERE patient_id = ANY(v_pids);
        DELETE FROM resident_med_passes WHERE resident_id = ANY(v_pids);
        DELETE FROM resident_adl_logs WHERE resident_id = ANY(v_pids);
        DELETE FROM telephone_encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM acct_deferred_revenue_contracts WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_practices WHERE patient_id = ANY(v_pids);
        DELETE FROM portal_patient_relationships WHERE patient_id = ANY(v_pids);
        DELETE FROM encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM patients WHERE id = ANY(v_pids);
    END IF;

    IF v_uids IS NOT NULL THEN
        DELETE FROM portal_check_in_questionnaires WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_email_confirmations WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_kiosk_check_in_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_establishment_requests WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_relationships WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_quick_access_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_sessions WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_users WHERE id = ANY(v_uids);
    END IF;
END $$;
```

### Step 4.1: Resident Intake Disclosing Pending Tuberculosis Screening
* **Actor**: Eugene Abernathy
* **Stimulus**: Complete assisted living registration wizard. In Medical Screening section, select TB Test Not Performed Within Past 12 Months.
* **Response**: System triggers BLOCK-AL-TB (Tuberculosis Screening Required Prior to Communal Facility Access). Badge ⚠ Infection Gate displays.
* **Narration**: *"Eugene indicates that his annual tuberculosis screening is outstanding, prompting an automated infection control alert."*

### Step 4.2: Registration Review & In-Suite Dining Flag
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Open Kanban board. Inspect Eugene Abernathy card in Lane 2. Approve chart creation with active BLOCK-AL-TB.
* **Response**: Chart created. System automatically appends dietary tag In-Suite Meal Delivery Only until TB clearance confirmed. Card moves to Lane 3.
* **Narration**: *"Sarah establishes the resident chart while automatically routing meals to the suite until health screening is verified."*

### Step 4.3: Schedule Nursing Clinical Health Surveillance Visit
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Schedule clinical evaluation slot with Sarah Jenkins RN for TB screening and vitals assessment.
* **Response**: Appointment booked. Card advances to Lane 4 (patient_scheduled).
* **Narration**: *"Schedules the nursing health surveillance and screening visit."*

### Step 4.4: Arrival & Lane 5 Quarantine
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Mark card arrived upon resident arrival.
* **Response**: Card lands in Lane 5 (Intake Incomplete) with prominent infection control banner.
* **Narration**: *"The control board holds the card in Intake Incomplete while infection screening requirements are satisfied."*

### Step 4.5: Review QuantiFERON Gold Blood Assay & Clear Blocker
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: In Check-In workstation, attach negative QuantiFERON-TB Gold laboratory report dated 3 days prior. Click Certify Negative TB & Clear Blocker.
* **Response**: BLOCK-AL-TB resolves in database. In-suite meal delivery restriction expires. Card moves to Lane 6 (ready_for_treatment_room).
* **Narration**: *"Sarah verifies the negative laboratory screening document, successfully lifting communal dining restrictions."*

### Step 4.6: Rooming to Suite 208 & Vital Signs Check
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Direct card to Suite 208. Enter baseline blood pressure and temperature in nursing chart. Sign clinical note.
* **Response**: Nursing visit complete. Resident fully cleared for all community dining and wellness activities. Card advances to Lane 11.
* **Narration**: *"Transfers the resident to Suite 208, captures baseline vitals, and signs the clinical surveillance summary."*

### Step 4.7: Administration Sign-Off & Checkout
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Finalize checkout in front-desk workstation.
* **Response**: Card archives into Lane 12 (completed). Complete audit log retained.
* **Narration**: *"Sarah completes the administrative checkout, storing the certified screening file in the operational registry."*

---

## Scenario TM-05: Controlled Substance Medication Change with Dual-Nurse eMAR Verification Blocker
* **Resident Persona**: **Sylvia Pemberton** (Female, DOB: `1942-11-14`, Age 83, Suite 314)
* **Designated Proxy / Contact**: **Self / David Pemberton (Son)**
* **Attending Provider**: **Dr. Rebecca Lin, MD, CMD (99000000-0000-0000-0004-000000000005)**
* **Lead Staff**: **Sarah Jenkins, RN, BSN (99000000-0000-0000-0004-000000000002)**
* **Scenario Goal**: Process an acute pain management medication change for an existing assisted living resident, introducing a Schedule II controlled substance (Oxycodone 5mg PRN), triggering the Controlled Substance Dual-Nurse Verification Blocker (BLOCK-AL-CONTROLLED), verifying Prescription Monitoring Program (PMP) registry review, executing physical narcotic count witness sign-off, and logging the first dose in the 4-pass eMAR.
* **Why This Scenario is Unique**:
  1. **DEA & State Pharmacy Board Compliance**: Enforces mandatory dual-nurse witness verification and physical narcotic count before adding Schedule II opioids to facility eMAR.
  1. **Prescription Monitoring Program (PMP) Check**: Documents attending physician review of state controlled substance dispensing database.
  1. **Medication Pass Governance**: Shows atomic locking of the medication cabinet pass until secondary nurse credential verification is signed.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL (`claimsprocessing` / `claimsprocessing_int`):

```sql
DO $$
DECLARE
    v_pids UUID[];
    v_uids UUID[];
    v_eids UUID[];
BEGIN
    SELECT array_agg(id) INTO v_pids FROM patients WHERE first_name ILIKE '%Sylvia%' AND last_name ILIKE '%Pemberton%';
    SELECT array_agg(id) INTO v_uids FROM portal_users WHERE (first_name ILIKE '%Sylvia%' OR first_name ILIKE '%David%') AND (last_name ILIKE '%Pemberton%' OR last_name ILIKE '%Pemberton%');
    
    IF v_pids IS NOT NULL THEN
        SELECT array_agg(id) INTO v_eids FROM encounters WHERE patient_id = ANY(v_pids);
        IF v_eids IS NOT NULL THEN
            DELETE FROM encounter_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_versions WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_amendments WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_hpi WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_ros WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_diagnoses WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_charges WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_assessment_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM em_coding_history WHERE encounter_id = ANY(v_eids);
            DELETE FROM charge_review_queue WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_tasks WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_consent WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_photograph WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_treatment_line WHERE encounter_id = ANY(v_eids);
            DELETE FROM letter_executions WHERE encounter_id = ANY(v_eids);
            DELETE FROM order_dx_pointers WHERE encounter_id = ANY(v_eids);
            DELETE FROM review_attestations WHERE encounter_id = ANY(v_eids);
            DELETE FROM source_record_events WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_vitals WHERE encounter_id = ANY(v_eids);
        END IF;

        DELETE FROM appointments WHERE patient_id = ANY(v_pids);
        DELETE FROM appointment_waitlist WHERE patient_id = ANY(v_pids);
        DELETE FROM claims WHERE patient_id = ANY(v_pids);
        DELETE FROM authorizations WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_checks WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM erx_prescriptions WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_manual_cards WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_schedule_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_allergies WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_care_gap_records WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_demographics_log WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_implants WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_insurances WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_medications WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payment_method WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payments WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_problems WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_statements WHERE patient_id = ANY(v_pids);
        DELETE FROM payment_transaction WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_interpretation WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_report WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_review WHERE patient_id = ANY(v_pids);
        DELETE FROM resident_med_passes WHERE resident_id = ANY(v_pids);
        DELETE FROM resident_adl_logs WHERE resident_id = ANY(v_pids);
        DELETE FROM telephone_encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM acct_deferred_revenue_contracts WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_practices WHERE patient_id = ANY(v_pids);
        DELETE FROM portal_patient_relationships WHERE patient_id = ANY(v_pids);
        DELETE FROM encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM patients WHERE id = ANY(v_pids);
    END IF;

    IF v_uids IS NOT NULL THEN
        DELETE FROM portal_check_in_questionnaires WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_email_confirmations WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_kiosk_check_in_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_establishment_requests WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_relationships WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_quick_access_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_sessions WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_users WHERE id = ANY(v_uids);
    END IF;
END $$;
```

### Step 5.1: Attending Physician Orders Schedule II Medication
* **Actor**: Dr. Rebecca Lin, MD
* **Stimulus**: Open Sylvia Pemberton chart from Suite 314. In Clinical eRx, select Oxycodone HCl 5mg oral tablet Q6H PRN for severe breakthrough pain. Perform Oregon PMP check.
* **Response**: PMP registry returns zero aberrant dispensing events. Prescription sent electronically to institutional pharmacy. System emits BLOCK-AL-CONTROLLED.
* **Narration**: *"Dr. Lin reviews the state prescription monitoring program and enters the controlled pain medication order."*

### Step 5.2: Pharmacy Delivery & Medication Intake Blocker Trigger
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: In eMAR workstation, receive pharmacy medication package for Sylvia Pemberton.
* **Response**: eMAR displays alert: Schedule II Controlled Substance. BLOCK-AL-CONTROLLED active. Administration locked until secondary nurse counter-signature.
* **Narration**: *"The pharmacy delivery registers in the eMAR, halting medication release until dual-nurse verification is satisfied."*

### Step 5.3: Dual-Nurse Witness Narcotic Count & Blocker Clearance
* **Actor**: Sarah Jenkins, RN / Elena Rostova, RN
* **Stimulus**: Open Narcotic Vault drawer in eMAR. Enter physical blister pack pill count (30 tablets). Sarah Jenkins signs as primary nurse; Elena Rostova enters PIN as witness. Click Authorize Controlled eMAR Pass.
* **Response**: Vault count matches. Cryptographic dual signatures stored. BLOCK-AL-CONTROLLED clears. eMAR status updates to READY_FOR_ADMINISTRATION.
* **Narration**: *"Two licensed nurses physically verify the medication count and execute digital signatures, clearing the governance blocker."*

### Step 5.4: Conduct In-Suite Bedside Medication Pass
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Visit Suite 314. Verify resident identity badge. Assess pain score (7/10). Administer 1 tablet Oxycodone 5mg. Tap Sign Medication Pass in eMAR.
* **Response**: Dose timestamped. Remaining narcotic count decrements to 29 tablets. Resident chart updates with pain medication administration event.
* **Narration**: *"Sarah confirms the resident identity at the bedside, administers the prescribed dose, and logs the administration in the digital chart."*

### Step 5.5: Physician Counter-Sign & Chart Archive
* **Actor**: Dr. Rebecca Lin, MD / Sarah Jenkins, RN
* **Stimulus**: Close encounter in clinical console. Complete visit checkout.
* **Response**: Work item moves to Lane 12 (completed). Full chain of custody archived.
* **Narration**: *"The attending physician confirms the medication review, archiving the clinical episode in the continuous timeline."*

---

## Scenario TM-06: 30-Day Respite Stay Agreement with Per-Diem Ledger Billing & Security Deposit Blocker
* **Resident Persona**: **Clarence Lockwood** (Male, DOB: `1944-05-02`, Age 82, Respite Suite 101)
* **Designated Proxy / Contact**: **Karen Lockwood (Daughter & Financial Guarantor)**
* **Attending Provider**: **Dr. Rebecca Lin, MD, CMD (99000000-0000-0000-0004-000000000005)**
* **Lead Staff**: **Sarah Jenkins, RN, BSN (99000000-0000-0000-0004-000000000002)**
* **Scenario Goal**: Execute a short-term temporary 30-day respite stay admission for an assisted living resident recovering from caregiver burnout, triggering the Respite Agreement & Security Deposit Blocker (BLOCK-AL-RESPITE), capturing the designated guarantor signature, charging the initial $1,500.00 refundable respite deposit, establishing the daily per-diem care plan ($215.00/day), and conducting clinical check-in.
* **Why This Scenario is Unique**:
  1. **Short-Term Respite Contract Model**: Demonstrates non-permanent residential admission with fixed departure date and designated family caregiver resumption plan.
  1. **Financial Guarantor Security Gate (BLOCK-AL-RESPITE)**: Blocks suite access until respite deposit is processed and contract terms are executed.
  1. **Per-Diem Ledger Accrual**: Sets up automated daily rate billing rather than monthly long-term residential billing.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL (`claimsprocessing` / `claimsprocessing_int`):

```sql
DO $$
DECLARE
    v_pids UUID[];
    v_uids UUID[];
    v_eids UUID[];
BEGIN
    SELECT array_agg(id) INTO v_pids FROM patients WHERE first_name ILIKE '%Clarence%' AND last_name ILIKE '%Lockwood%';
    SELECT array_agg(id) INTO v_uids FROM portal_users WHERE (first_name ILIKE '%Clarence%' OR first_name ILIKE '%Karen%') AND (last_name ILIKE '%Lockwood%' OR last_name ILIKE '%Lockwood%');
    
    IF v_pids IS NOT NULL THEN
        SELECT array_agg(id) INTO v_eids FROM encounters WHERE patient_id = ANY(v_pids);
        IF v_eids IS NOT NULL THEN
            DELETE FROM encounter_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_versions WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_amendments WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_hpi WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_ros WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_diagnoses WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_charges WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_assessment_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM em_coding_history WHERE encounter_id = ANY(v_eids);
            DELETE FROM charge_review_queue WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_tasks WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_consent WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_photograph WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_treatment_line WHERE encounter_id = ANY(v_eids);
            DELETE FROM letter_executions WHERE encounter_id = ANY(v_eids);
            DELETE FROM order_dx_pointers WHERE encounter_id = ANY(v_eids);
            DELETE FROM review_attestations WHERE encounter_id = ANY(v_eids);
            DELETE FROM source_record_events WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_vitals WHERE encounter_id = ANY(v_eids);
        END IF;

        DELETE FROM appointments WHERE patient_id = ANY(v_pids);
        DELETE FROM appointment_waitlist WHERE patient_id = ANY(v_pids);
        DELETE FROM claims WHERE patient_id = ANY(v_pids);
        DELETE FROM authorizations WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_checks WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM erx_prescriptions WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_manual_cards WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_schedule_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_allergies WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_care_gap_records WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_demographics_log WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_implants WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_insurances WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_medications WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payment_method WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payments WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_problems WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_statements WHERE patient_id = ANY(v_pids);
        DELETE FROM payment_transaction WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_interpretation WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_report WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_review WHERE patient_id = ANY(v_pids);
        DELETE FROM resident_med_passes WHERE resident_id = ANY(v_pids);
        DELETE FROM resident_adl_logs WHERE resident_id = ANY(v_pids);
        DELETE FROM telephone_encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM acct_deferred_revenue_contracts WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_practices WHERE patient_id = ANY(v_pids);
        DELETE FROM portal_patient_relationships WHERE patient_id = ANY(v_pids);
        DELETE FROM encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM patients WHERE id = ANY(v_pids);
    END IF;

    IF v_uids IS NOT NULL THEN
        DELETE FROM portal_check_in_questionnaires WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_email_confirmations WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_kiosk_check_in_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_establishment_requests WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_relationships WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_quick_access_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_sessions WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_users WHERE id = ANY(v_uids);
    END IF;
END $$;
```

### Step 6.1: Respite Short-Stay Digital Registration
* **Actor**: Karen Lockwood (Daughter / Guarantor)
* **Stimulus**: Navigate to http://127.0.0.1:8080/portal/register.html?practiceId=99000000-0000-0000-0000-000000000010. Select Admission Type: 30-Day Respite Stay. Enter Clarence Lockwood demographics and unit Respite Suite 101.
* **Response**: System flags short-term admission track. Emits BLOCK-AL-RESPITE (Mandatory Respite Agreement & Security Deposit Required).
* **Narration**: *"Karen accesses the admission portal to register her father for a thirty-day respite stay, activating the respite contract alert."*

### Step 6.2: Front-Desk Review & Contract Staging in Lane 2
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Select Clarence Lockwood card in Lane 2. Verify planned departure date (November 10, 2026). Approve chart creation.
* **Response**: Chart created with resident classification RESPITE_TEMPORARY. Card advances to Lane 3 with BLOCK-AL-RESPITE active.
* **Narration**: *"Sarah verifies the temporary length of stay and caregiver resumption plan, advancing the chart to scheduling."*

### Step 6.3: Schedule Respite Move-In Orientation & Vitals Check
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Schedule move-in orientation with Sarah Jenkins RN for Respite Suite 101.
* **Response**: Appointment saved. Card moves to Lane 4 (patient_scheduled).
* **Narration**: *"Schedules the respite move-in orientation and baseline assessment."*

### Step 6.4: Arrival & Lane 5 Quarantine
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Mark card arrived as Clarence and Karen enter the building.
* **Response**: Card halts in Lane 5 (Intake Incomplete) displaying deposit and contract required alerts.
* **Narration**: *"The arrival triggers a quarantine in Intake Incomplete until deposit collection and contract execution are confirmed."*

### Step 6.5: Collect Respite Security Deposit & Clear Blocker
* **Actor**: Sarah Jenkins, RN / Karen Lockwood
* **Stimulus**: In Check-In workstation, open Respite Financial drawer. Execute digital Respite Contract. Swipe card for $1,500.00 refundable deposit. Click Clear Respite Blocker.
* **Response**: Payment processes successfully. Security deposit logs to resident ledger. BLOCK-AL-RESPITE clears. Card advances to Lane 6.
* **Narration**: *"Sarah processes the respite security deposit and executes the agreement, clearing the financial governance blocker."*

### Step 6.6: Rooming to Respite Suite 101 & Baseline Clinical Assessment
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Escort resident to Respite Suite 101. Enter baseline vital signs and complete temporary emergency profile in chart. Sign clinical note.
* **Response**: Chart reflects completed respite intake. Daily per-diem billing rule established ($215.00/day). Card moves to Lane 11.
* **Narration**: *"Escorts the resident to the respite suite, completes the initial safety assessment, and establishes the daily rate schedule."*

### Step 6.7: Checkout & Complete Onboarding
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Complete checkout in front-desk workstation.
* **Response**: Card transitions to Lane 12 (completed). Full respite onboarding logged in audit trail.
* **Narration**: *"Sarah finalizes the checkout, confirming the successful temporary respite admission."*

---


# SECTION 2: TOUCHMARK OUTPATIENT REHAB & THERAPY (`PT_REHAB`)
### Practice ID: `99000000-0000-0000-0000-000000000020` | Care Model: Outpatient PT / OT Insurance Claims

---

## Scenario TM-07: PT Initial Evaluation with Missing Prior Authorization Blocker & Functional Scoring
* **Resident Persona**: **Adelaide Montgomery** (Female, DOB: `1945-07-22`, Age 81, Cottage 402)
* **Designated Proxy / Contact**: **Self**
* **Attending Provider**: **Dr. Marcus Vance, PT, DPT (99000000-0000-0000-0004-000000000001)**
* **Lead Staff**: **Sarah Jenkins (Intake & Billing Specialist)**
* **Scenario Goal**: Conduct an outpatient physical therapy evaluation for balance deconditioning, triggering the Missing Insurance Prior Authorization Blocker (BLOCK-PT-AUTH), performing real-time 270/271 eligibility verification, executing standardized functional testing (Berg Balance Scale & Timed Up and Go), building a 90-day physical therapy Plan of Care, and generating a clean professional claim (CMS-1500).
* **Why This Scenario is Unique**:
  1. **Third-Party Medical Insurance Gate (billsInsurance**: true): Tests insurance eligibility capture, co-pay determination, and authorization gating not present in cash-pay workflows.
  1. **Standardized Geriatric Functional Outcome Metrics**: Documents Berg Balance Scale (0-56) and TUG metrics directly linked to CPT 97162.
  1. **Plan of Care (POC) Compliance Gate**: Demonstrates the regulatory requirement for physician certification of therapy treatment plans within Medicare guidelines.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL (`claimsprocessing` / `claimsprocessing_int`):

```sql
DO $$
DECLARE
    v_pids UUID[];
    v_uids UUID[];
    v_eids UUID[];
BEGIN
    SELECT array_agg(id) INTO v_pids FROM patients WHERE first_name ILIKE '%Adelaide%' AND last_name ILIKE '%Montgomery%';
    SELECT array_agg(id) INTO v_uids FROM portal_users WHERE first_name ILIKE '%Adelaide%' AND last_name ILIKE '%Montgomery%';
    
    IF v_pids IS NOT NULL THEN
        SELECT array_agg(id) INTO v_eids FROM encounters WHERE patient_id = ANY(v_pids);
        IF v_eids IS NOT NULL THEN
            DELETE FROM encounter_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_versions WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_amendments WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_hpi WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_ros WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_diagnoses WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_charges WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_assessment_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM em_coding_history WHERE encounter_id = ANY(v_eids);
            DELETE FROM charge_review_queue WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_tasks WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_consent WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_photograph WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_treatment_line WHERE encounter_id = ANY(v_eids);
            DELETE FROM letter_executions WHERE encounter_id = ANY(v_eids);
            DELETE FROM order_dx_pointers WHERE encounter_id = ANY(v_eids);
            DELETE FROM review_attestations WHERE encounter_id = ANY(v_eids);
            DELETE FROM source_record_events WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_vitals WHERE encounter_id = ANY(v_eids);
        END IF;

        DELETE FROM appointments WHERE patient_id = ANY(v_pids);
        DELETE FROM appointment_waitlist WHERE patient_id = ANY(v_pids);
        DELETE FROM claims WHERE patient_id = ANY(v_pids);
        DELETE FROM authorizations WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_checks WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM erx_prescriptions WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_manual_cards WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_schedule_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_allergies WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_care_gap_records WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_demographics_log WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_implants WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_insurances WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_medications WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payment_method WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payments WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_problems WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_statements WHERE patient_id = ANY(v_pids);
        DELETE FROM payment_transaction WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_interpretation WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_report WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_review WHERE patient_id = ANY(v_pids);
        DELETE FROM resident_med_passes WHERE resident_id = ANY(v_pids);
        DELETE FROM resident_adl_logs WHERE resident_id = ANY(v_pids);
        DELETE FROM telephone_encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM acct_deferred_revenue_contracts WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_practices WHERE patient_id = ANY(v_pids);
        DELETE FROM portal_patient_relationships WHERE patient_id = ANY(v_pids);
        DELETE FROM encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM patients WHERE id = ANY(v_pids);
    END IF;

    IF v_uids IS NOT NULL THEN
        DELETE FROM portal_check_in_questionnaires WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_email_confirmations WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_kiosk_check_in_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_establishment_requests WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_relationships WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_quick_access_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_sessions WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_users WHERE id = ANY(v_uids);
    END IF;
END $$;
```

### Step 7.1: Patient Self-Service Therapy Intake & Insurance Card Upload
* **Actor**: Adelaide Montgomery
* **Stimulus**: Navigate to http://127.0.0.1:8080/portal/register.html?practiceId=99000000-0000-0000-0000-000000000020. Complete personal details, select Outpatient Physical Therapy Evaluation, and enter primary insurance information.
* **Response**: Wizard captures demographic profile and insurance policy details.
* **Narration**: *"Adelaide accesses the therapy intake portal to register for outpatient physical therapy, providing her Medicare insurance information."*

### Step 7.2: Trigger Missing Prior Authorization Blocker (BLOCK-PT-AUTH)
* **Actor**: Adelaide Montgomery
* **Stimulus**: Advance past insurance screen without pre-authorized authorization number. Click submit registration.
* **Response**: System detects therapy specialty requiring payer medical necessity validation. Emits BLOCK-PT-AUTH (Missing Insurance Prior Authorization & Medical Necessity).
* **Narration**: *"Because commercial and specialized therapy plans require pre-certification, the system logs a prior authorization governance alert."*

### Step 7.3: Front-Desk Card Review & Real-Time Eligibility (270/271)
* **Actor**: Sarah Jenkins
* **Stimulus**: Open Kanban board. Select Adelaide Montgomery in Lane 2. Click Verify Insurance Eligibility.
* **Response**: System executes electronic 270 inquiry and receives 271 response confirming active coverage with $0.00 therapy deductible remaining and copay of $20.00. Chip Coverage Verified appears.
* **Narration**: *"Sarah reviews the registration package and executes an electronic insurance eligibility inquiry, verifying active benefits."*

### Step 7.4: Resolve Pre-Authorization & Schedule PT Evaluation
* **Actor**: Sarah Jenkins
* **Stimulus**: Enter payer reference authorization code, attach physician script, click Resolve Auth Blocker, and book appointment with Dr. Marcus Vance PT for PT Evaluation Moderate Complexity (97162).
* **Response**: Blocker clears in database. Card moves through Lane 3 to Lane 4 (patient_scheduled).
* **Narration**: *"Enters the payer authorization reference and schedules the physical therapy evaluation."*

### Step 7.5: Resident Check-In & Collection of Insurance Copay
* **Actor**: Sarah Jenkins / Adelaide Montgomery
* **Stimulus**: On arrival, open Check-In workstation. Collect $20.00 insurance copay via credit card terminal. Click Complete Check-In.
* **Response**: Payment transaction registers. Card advances to Lane 6 (ready_for_treatment_room).
* **Narration**: *"Sarah checks in the patient, captures the verified specialist copay, and directs the chart to the therapy gym."*

### Step 7.6: Clinical Rooming to Physical Therapy Gym
* **Actor**: Sarah Jenkins
* **Stimulus**: Select Rehab Gym — Parallel Bars & Mat Table from location selector and click Send to Room.
* **Response**: Card updates with gym location chip and advances to Lane 7 (ready_for_provider).
* **Narration**: *"Transfers the active card to the physical therapy rehabilitation gym."*

### Step 7.7: Physical Therapy Objective Functional Assessment
* **Actor**: Dr. Marcus Vance, PT, DPT
* **Stimulus**: Open encounter. Navigate to Objective Examination. Enter Berg Balance Score (38 / 56 - Moderate Fall Risk) and Timed Up and Go (15.4 seconds).
* **Response**: System calculates fall risk stratification and links objective scores to ICD-10 R26.81 (Unsteadiness on feet).
* **Narration**: *"Dr. Vance documents baseline functional mobility metrics including the standardized balance scale and timed walking score."*

### Step 7.8: 90-Day Plan of Care (POC) Formulation & Goals
* **Actor**: Dr. Marcus Vance, PT, DPT
* **Stimulus**: Navigate to Plan tab. Set treatment frequency 2x/week for 6 weeks. Enter long-term goals: improve Berg score to >45 and reduce TUG to <11 seconds.
* **Response**: Medicare-compliant 90-day Plan of Care generated with automated physician recertification calendar reminder.
* **Narration**: *"The therapist establishes measurable functional goals and formulates the multi-week therapy plan of care."*

### Step 7.9: Provider Sign-Off & Claim Generation
* **Actor**: Dr. Marcus Vance, PT, DPT
* **Stimulus**: Enter electronic signature PIN and click Sign & Submit to Billing.
* **Response**: Encounter seals. System creates professional claim item for CPT 97162 with diagnostic link to R26.81. Card advances to Lane 8 (ready_for_coding).
* **Narration**: *"Signs the evaluation note, automatically transmitting the billing item to the claims review queue."*

### Step 7.10: Professional Claim Scrubbing & CMS-1500 Staging
* **Actor**: Sarah Jenkins (Biller)
* **Stimulus**: In Claims Review workstation, run automated scrubber on Adelaide Montgomery's claim. Verify NPI, taxonomy code 2251G0304X, and payer ID.
* **Response**: Scrubber passes all 12 Medicare Part B validation checks. Claim status updates to READY_TO_SUBMIT.
* **Narration**: *"The billing engine verifies clinical coding and payer rules, staging the professional claim for electronic clearinghouse submission."*

---

## Scenario TM-08: OT Stroke Recovery with CMS 8-Minute Rule & Therapy Cap KX Modifier Blocker
* **Resident Persona**: **Theodore Kensington** (Male, DOB: `1941-09-17`, Age 85, Cottage 118)
* **Designated Proxy / Contact**: **Self**
* **Attending Provider**: **Claire Bennett, MS, OTR/L (99000000-0000-0004-0000-000000000006)**
* **Lead Staff**: **Sarah Jenkins (Intake & Billing Specialist)**
* **Scenario Goal**: Conduct an occupational therapy upper-extremity rehabilitative treatment, triggering the Medicare Therapy Cap Threshold Blocker (BLOCK-OT-KX), executing 38 minutes of timed treatment, applying the CMS 8-Minute Rule calculation (2 units 97110 + 1 unit 97530), validating the KX modifier, and submitting the electronic claim.
* **Why This Scenario is Unique**:
  1. **CMS 8-Minute Rule Timed Unit Math**: Demonstrates exact calculation of Medicare timed therapy units where total timed minutes govern billable units.
  1. **Statutory Therapy Cap Blocker (BLOCK-OT-KX)**: Enforces clinical attestation when cumulative annual therapy exceeds the Medicare financial threshold ($2,330 limit).
  1. **Multi-Unit Coding Reconciliation**: Verifies scrubber validation of multiple CPT codes in a single rehabilitation session.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL (`claimsprocessing` / `claimsprocessing_int`):

```sql
DO $$
DECLARE
    v_pids UUID[];
    v_uids UUID[];
    v_eids UUID[];
BEGIN
    SELECT array_agg(id) INTO v_pids FROM patients WHERE first_name ILIKE '%Theodore%' AND last_name ILIKE '%Kensington%';
    SELECT array_agg(id) INTO v_uids FROM portal_users WHERE first_name ILIKE '%Theodore%' AND last_name ILIKE '%Kensington%';
    
    IF v_pids IS NOT NULL THEN
        SELECT array_agg(id) INTO v_eids FROM encounters WHERE patient_id = ANY(v_pids);
        IF v_eids IS NOT NULL THEN
            DELETE FROM encounter_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_versions WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_amendments WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_hpi WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_ros WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_diagnoses WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_charges WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_assessment_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM em_coding_history WHERE encounter_id = ANY(v_eids);
            DELETE FROM charge_review_queue WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_tasks WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_consent WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_photograph WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_treatment_line WHERE encounter_id = ANY(v_eids);
            DELETE FROM letter_executions WHERE encounter_id = ANY(v_eids);
            DELETE FROM order_dx_pointers WHERE encounter_id = ANY(v_eids);
            DELETE FROM review_attestations WHERE encounter_id = ANY(v_eids);
            DELETE FROM source_record_events WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_vitals WHERE encounter_id = ANY(v_eids);
        END IF;

        DELETE FROM appointments WHERE patient_id = ANY(v_pids);
        DELETE FROM appointment_waitlist WHERE patient_id = ANY(v_pids);
        DELETE FROM claims WHERE patient_id = ANY(v_pids);
        DELETE FROM authorizations WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_checks WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM erx_prescriptions WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_manual_cards WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_schedule_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_allergies WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_care_gap_records WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_demographics_log WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_implants WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_insurances WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_medications WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payment_method WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payments WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_problems WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_statements WHERE patient_id = ANY(v_pids);
        DELETE FROM payment_transaction WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_interpretation WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_report WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_review WHERE patient_id = ANY(v_pids);
        DELETE FROM resident_med_passes WHERE resident_id = ANY(v_pids);
        DELETE FROM resident_adl_logs WHERE resident_id = ANY(v_pids);
        DELETE FROM telephone_encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM acct_deferred_revenue_contracts WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_practices WHERE patient_id = ANY(v_pids);
        DELETE FROM portal_patient_relationships WHERE patient_id = ANY(v_pids);
        DELETE FROM encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM patients WHERE id = ANY(v_pids);
    END IF;

    IF v_uids IS NOT NULL THEN
        DELETE FROM portal_check_in_questionnaires WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_email_confirmations WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_kiosk_check_in_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_establishment_requests WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_relationships WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_quick_access_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_sessions WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_users WHERE id = ANY(v_uids);
    END IF;
END $$;
```

### Step 8.1: Scheduled Therapy Check-In & Blocker Trigger (BLOCK-OT-KX)
* **Actor**: Sarah Jenkins / Theodore Kensington
* **Stimulus**: Open Kanban board. Select Theodore Kensington in Lane 4. Click Check In.
* **Response**: System evaluates historical year-to-date therapy billing across Touchmark and flags that Theodore has reached $2,380.00 in annual Part B therapy. Triggers BLOCK-OT-KX (Medicare Therapy Cap Exceeded — Mandatory KX Modifier Attestation Required). Card halts in Lane 5.
* **Narration**: *"Upon check-in, the system flags that annual therapy costs have exceeded the statutory cap, triggering the mandatory therapy modifier alert."*

### Step 8.2: Front-Desk Attestation & Confirmation of Medical Necessity
* **Actor**: Sarah Jenkins / Claire Bennett, OTR/L
* **Stimulus**: Open blocker detail in Check-In modal. Confirm active physician order for ongoing stroke rehabilitation. Check Attest Medical Necessity for Exceeded Therapy Cap (KX Modifier) and confirm check-in.
* **Response**: System attaches attestation certificate to chart. Blocker resolves. Card advances to Lane 7 (ready_for_provider).
* **Narration**: *"The clinical team confirms continuing medical necessity for stroke recovery, clearing the cap blocker and routing the chart to occupational therapy."*

### Step 8.3: Occupational Therapy Timed Modality Treatment
* **Actor**: Claire Bennett, OTR/L
* **Stimulus**: Open encounter in Rehab Suite. Document treatment: Therapeutic Exercise (97110): Upper extremity neuromuscular re-education — 23 minutes. Therapeutic Activities (97530): Functional meal preparation and buttoning retraining — 15 minutes. Total Timed Minutes: 38 minutes.
* **Response**: System stores exact start/stop timestamps for each clinical activity.
* **Narration**: *"Claire documents thirty-eight minutes of timed rehabilitative therapy across therapeutic exercise and daily living task retraining."*

### Step 8.4: Automated CMS 8-Minute Rule Unit Allocation
* **Actor**: Automated Claims Engine / Claire Bennett, OTR/L
* **Stimulus**: Click Calculate Billable Therapy Units.
* **Response**: Total timed minutes = 38 (CMS 8-Minute Rule Table: 38-52 minutes = 3 billable units). System allocates: 97110 = 2 units (23 min) + 97530 = 1 unit (15 min). Total = 3 units. System automatically appends modifier KX and modifier GO (Occupational Therapy Service) to each claim line.
* **Narration**: *"The automated coding engine applies the federal eight-minute rule, correctly calculating three billable units and applying the required statutory modifiers."*

### Step 8.5: Sign-Off & Clean Claim Transmission
* **Actor**: Claire Bennett, OTR/L
* **Stimulus**: Enter signature PIN and submit to billing.
* **Response**: Encounter completes. Professional claim generates with lines 97110-GO-KX (x2) and 97530-GO-KX (x1). Scrubber returns zero errors. Card advances to Lane 12 (completed).
* **Narration**: *"The therapist signs the encounter note, successfully releasing the compliant multi-unit claim to the billing stream."*

---

## Scenario TM-09: Speech-Language Pathology Dysphagia Evaluation with Missing Physician Script Blocker
* **Resident Persona**: **Archibald Sterling-Cole** (Male, DOB: `1941-12-19`, Age 84, Cottage 220)
* **Designated Proxy / Contact**: **Self / Eleanor Sterling-Cole (Spouse)**
* **Attending Provider**: **Dr. Marcus Vance, PT, DPT (99000000-0000-0000-0004-000000000001)**
* **Lead Staff**: **Sarah Jenkins (Intake & Billing Specialist)**
* **Scenario Goal**: Conduct a specialized Speech-Language Pathology (SLP) swallowing and dysphagia diagnostic evaluation (CPT 92610), triggering the Missing Physician Written Prescription Blocker (BLOCK-ST-ORDER), executing an electronic physician order intake workflow, documenting clinical bedside swallow trials with modified liquid consistencies, formulating dietary texture recommendations, and generating a compliant outpatient therapy claim.
* **Why This Scenario is Unique**:
  1. **Speech-Language Pathology (SLP) Discipline Coverage**: Exercises specialized swallow and dysphagia coding distinct from PT/OT physical modalities.
  1. **Physician Prescription Regulatory Gate (BLOCK-ST-ORDER)**: Validates state licensing requirement that SLP clinical evaluations cannot proceed without an active signed order from an MD/DO.
  1. **Dietary Texture Modification Integration**: Directly routes clinical swallow findings to Touchmark assisted living dining and culinary teams.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL (`claimsprocessing` / `claimsprocessing_int`):

```sql
DO $$
DECLARE
    v_pids UUID[];
    v_uids UUID[];
    v_eids UUID[];
BEGIN
    SELECT array_agg(id) INTO v_pids FROM patients WHERE first_name ILIKE '%Archibald%' AND last_name ILIKE '%Sterling-Cole%';
    SELECT array_agg(id) INTO v_uids FROM portal_users WHERE first_name ILIKE '%Archibald%' AND last_name ILIKE '%Sterling-Cole%';
    
    IF v_pids IS NOT NULL THEN
        SELECT array_agg(id) INTO v_eids FROM encounters WHERE patient_id = ANY(v_pids);
        IF v_eids IS NOT NULL THEN
            DELETE FROM encounter_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_versions WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_amendments WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_hpi WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_ros WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_diagnoses WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_charges WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_assessment_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM em_coding_history WHERE encounter_id = ANY(v_eids);
            DELETE FROM charge_review_queue WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_tasks WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_consent WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_photograph WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_treatment_line WHERE encounter_id = ANY(v_eids);
            DELETE FROM letter_executions WHERE encounter_id = ANY(v_eids);
            DELETE FROM order_dx_pointers WHERE encounter_id = ANY(v_eids);
            DELETE FROM review_attestations WHERE encounter_id = ANY(v_eids);
            DELETE FROM source_record_events WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_vitals WHERE encounter_id = ANY(v_eids);
        END IF;

        DELETE FROM appointments WHERE patient_id = ANY(v_pids);
        DELETE FROM appointment_waitlist WHERE patient_id = ANY(v_pids);
        DELETE FROM claims WHERE patient_id = ANY(v_pids);
        DELETE FROM authorizations WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_checks WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM erx_prescriptions WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_manual_cards WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_schedule_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_allergies WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_care_gap_records WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_demographics_log WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_implants WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_insurances WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_medications WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payment_method WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payments WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_problems WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_statements WHERE patient_id = ANY(v_pids);
        DELETE FROM payment_transaction WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_interpretation WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_report WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_review WHERE patient_id = ANY(v_pids);
        DELETE FROM resident_med_passes WHERE resident_id = ANY(v_pids);
        DELETE FROM resident_adl_logs WHERE resident_id = ANY(v_pids);
        DELETE FROM telephone_encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM acct_deferred_revenue_contracts WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_practices WHERE patient_id = ANY(v_pids);
        DELETE FROM portal_patient_relationships WHERE patient_id = ANY(v_pids);
        DELETE FROM encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM patients WHERE id = ANY(v_pids);
    END IF;

    IF v_uids IS NOT NULL THEN
        DELETE FROM portal_check_in_questionnaires WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_email_confirmations WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_kiosk_check_in_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_establishment_requests WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_relationships WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_quick_access_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_sessions WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_users WHERE id = ANY(v_uids);
    END IF;
END $$;
```

### Step 9.1: Resident Self-Referral for Choking & Coughing at Meals
* **Actor**: Archibald Sterling-Cole
* **Stimulus**: Submit outpatient therapy intake requesting Speech Swallowing Evaluation due to recurrent coughing while drinking fluids. Leave Referring Physician Order blank.
* **Response**: System detects SLP specialty requiring mandatory signed medical script. Triggers BLOCK-ST-ORDER (Missing Physician Prescription for Speech Pathology). Card lands in Lane 2.
* **Narration**: *"Archibald registers for swallowing therapy, triggering an alert that a signed physician prescription is required."*

### Step 9.2: Review Referral & Obtain Physician e-Prescription
* **Actor**: Sarah Jenkins
* **Stimulus**: In Lane 2 review drawer, transmit electronic order request to Dr. Rebecca Lin MD. Receive and upload signed prescription for SLP Swallowing Evaluation (ICD-10 R13.10 Dysphagia). Click Clear Order Blocker.
* **Response**: Physician order attached with electronic NPI stamp. BLOCK-ST-ORDER clears. Card advances to Lane 3 (appointment_needed).
* **Narration**: *"Sarah obtains the signed medical prescription from the physician, resolving the regulatory order blocker."*

### Step 9.3: Schedule Dysphagia Diagnostic Assessment
* **Actor**: Sarah Jenkins
* **Stimulus**: Book appointment slot for Speech-Language Swallow Evaluation (92610) with therapy clinical team.
* **Response**: Appointment confirmed. Card advances to Lane 4 (patient_scheduled).
* **Narration**: *"Schedules the swallowing evaluation session with the outpatient clinical specialist."*

### Step 9.4: Arrival & Check-In
* **Actor**: Sarah Jenkins / Archibald Sterling-Cole
* **Stimulus**: Mark arrived on card. Collect Medicare primary copay ($20.00). Send card to Rehab Suite Consultation Room.
* **Response**: Card advances through Lane 6 to Lane 7 (ready_for_provider).
* **Narration**: *"Checks in the resident, collects the copay, and directs the chart to the speech pathology suite."*

### Step 9.5: Bedside Clinical Swallow Diagnostic Evaluation
* **Actor**: Dr. Marcus Vance, PT, DPT / Clinical SLP Specialist
* **Stimulus**: Open encounter. Document clinical swallow examination: Thin liquids (mild coughing / penetration noted), Nectar-thick liquids (tolerated well without laryngeal elevation delay), Pureed foods (cleared effectively). Assign CPT 92610 with modifier GN (Speech-Language Service).
* **Response**: Clinical findings stored. Automated dietary alert transmitted to facility kitchen: Nectar-thick liquids ordered.
* **Narration**: *"The clinician conducts the standardized swallow trials, noting tolerance across fluid consistencies and updating dietary safety guidelines."*

### Step 9.6: Sign Note & Submit Professional Claim
* **Actor**: Dr. Marcus Vance, PT, DPT
* **Stimulus**: Sign clinical note with PIN and submit to billing.
* **Response**: Professional claim stages for CPT 92610-GN. Card moves to Lane 12 (completed).
* **Narration**: *"Signs the clinical evaluation note, releasing the compliant diagnostic claim to the billing clearinghouse."*

---

## Scenario TM-10: Therapy Plan of Care 90-Day Recertification with Physician Co-Signature Gate
* **Resident Persona**: **Henrietta Caldwell** (Female, DOB: `1943-07-08`, Age 83, Cottage 115)
* **Designated Proxy / Contact**: **Self**
* **Attending Provider**: **Dr. Marcus Vance, PT, DPT (99000000-0000-0000-0004-000000000001)**
* **Lead Staff**: **Sarah Jenkins (Intake & Billing Specialist)**
* **Scenario Goal**: Manage an ongoing physical therapy treatment episode reaching day 85 of its 90-day Medicare certification period, triggering the 90-Day Plan of Care Recertification Blocker (BLOCK-PT-CERT), conducting a formal re-evaluation encounter (CPT 97164), updating functional progress, generating the CMS recertification document, securing the attending physician electronic co-signature, and lifting the billing hold.
* **Why This Scenario is Unique**:
  1. **Medicare Part B Statutory Recertification Mandate**: Demonstrates the strict 30-day/90-day physician certification requirement that halts therapy billing if an MD fails to co-sign the treatment plan.
  1. **Physical Therapy Re-Evaluation (CPT 97164)**: Differentiates between initial evaluations and formal mid-episode re-evaluations.
  1. **Physician Electronic Co-Signature Handshake**: Demonstrates multi-provider clinical coordination across the Touchmark continuum.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL (`claimsprocessing` / `claimsprocessing_int`):

```sql
DO $$
DECLARE
    v_pids UUID[];
    v_uids UUID[];
    v_eids UUID[];
BEGIN
    SELECT array_agg(id) INTO v_pids FROM patients WHERE first_name ILIKE '%Henrietta%' AND last_name ILIKE '%Caldwell%';
    SELECT array_agg(id) INTO v_uids FROM portal_users WHERE first_name ILIKE '%Henrietta%' AND last_name ILIKE '%Caldwell%';
    
    IF v_pids IS NOT NULL THEN
        SELECT array_agg(id) INTO v_eids FROM encounters WHERE patient_id = ANY(v_pids);
        IF v_eids IS NOT NULL THEN
            DELETE FROM encounter_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_versions WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_amendments WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_hpi WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_ros WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_diagnoses WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_charges WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_assessment_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM em_coding_history WHERE encounter_id = ANY(v_eids);
            DELETE FROM charge_review_queue WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_tasks WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_consent WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_photograph WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_treatment_line WHERE encounter_id = ANY(v_eids);
            DELETE FROM letter_executions WHERE encounter_id = ANY(v_eids);
            DELETE FROM order_dx_pointers WHERE encounter_id = ANY(v_eids);
            DELETE FROM review_attestations WHERE encounter_id = ANY(v_eids);
            DELETE FROM source_record_events WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_vitals WHERE encounter_id = ANY(v_eids);
        END IF;

        DELETE FROM appointments WHERE patient_id = ANY(v_pids);
        DELETE FROM appointment_waitlist WHERE patient_id = ANY(v_pids);
        DELETE FROM claims WHERE patient_id = ANY(v_pids);
        DELETE FROM authorizations WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_checks WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM erx_prescriptions WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_manual_cards WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_schedule_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_allergies WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_care_gap_records WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_demographics_log WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_implants WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_insurances WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_medications WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payment_method WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payments WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_problems WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_statements WHERE patient_id = ANY(v_pids);
        DELETE FROM payment_transaction WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_interpretation WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_report WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_review WHERE patient_id = ANY(v_pids);
        DELETE FROM resident_med_passes WHERE resident_id = ANY(v_pids);
        DELETE FROM resident_adl_logs WHERE resident_id = ANY(v_pids);
        DELETE FROM telephone_encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM acct_deferred_revenue_contracts WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_practices WHERE patient_id = ANY(v_pids);
        DELETE FROM portal_patient_relationships WHERE patient_id = ANY(v_pids);
        DELETE FROM encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM patients WHERE id = ANY(v_pids);
    END IF;

    IF v_uids IS NOT NULL THEN
        DELETE FROM portal_check_in_questionnaires WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_email_confirmations WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_kiosk_check_in_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_establishment_requests WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_relationships WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_quick_access_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_sessions WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_users WHERE id = ANY(v_uids);
    END IF;
END $$;
```

### Step 10.1: Check-In Triggers 90-Day POC Recertification Blocker (BLOCK-PT-CERT)
* **Actor**: Sarah Jenkins
* **Stimulus**: Select Henrietta Caldwell in Lane 4. Click Check In for scheduled session.
* **Response**: System evaluates episode calendar. Medicare 90-day certification expires in 5 days. Emits BLOCK-PT-CERT (Physician Recertification Co-Signature Required). Card halts in Lane 5.
* **Narration**: *"Upon check-in, the system flags that the ninety-day therapy certification period is expiring, halting billing progression."*

### Step 10.2: Temporary Clinical Attestation to Proceed with Re-Evaluation
* **Actor**: Sarah Jenkins / Dr. Marcus Vance, PT, DPT
* **Stimulus**: In Check-In workstation, confirm appointment is designated for Formal Re-Evaluation (97164) to generate recertification. Check Authorize Recertification Encounter. Advance card to Lane 7.
* **Response**: Card unlocks for re-evaluation encounter with Dr. Marcus Vance PT. Blocker marked PENDING_MD_SIGNATURE.
* **Narration**: *"Sarah confirms the appointment is for clinical re-evaluation, advancing the chart to the physical therapist."*

### Step 10.3: Conduct PT Re-Evaluation & Measure Functional Progress
* **Actor**: Dr. Marcus Vance, PT, DPT
* **Stimulus**: Open clinical re-evaluation encounter. Document objective improvements: Berg Balance Scale increased from 36 to 44/56; TUG improved from 16.2s to 12.8s. Formulate next 60-day goals. Select CPT 97164.
* **Response**: System compiles formal Plan of Care Recertification packet. Card routes to Physician Co-Signature Queue.
* **Narration**: *"Dr. Vance documents measurable functional progress on standardized balance tests and drafts the extended plan of care."*

### Step 10.4: Attending Physician Review & Cryptographic Co-Signature
* **Actor**: Dr. Rebecca Lin, MD
* **Stimulus**: In Medical Director Review Queue, open Henrietta Caldwell Plan of Care Recertification. Review functional gains, click Approve & Co-Sign POC, and enter signature PIN.
* **Response**: CMS-compliant electronic signature applied. Certification date extended 60 days in database. BLOCK-PT-CERT completely resolves.
* **Narration**: *"Dr. Lin reviews the objective rehabilitation progress and executes the electronic co-signature, renewing the certified episode."*

### Step 10.5: Release Staged Claim & Complete Visit
* **Actor**: Sarah Jenkins (Biller)
* **Stimulus**: In Claims Review, release staged claim for CPT 97164. Finalize checkout.
* **Response**: Claim transmits to clearinghouse with verified certification on file. Card moves to Lane 12 (completed).
* **Narration**: *"The billing engine verifies physician certification and releases the clean claim, archiving the encounter."*

---

## Scenario TM-11: Maintenance Therapy Transition with Mandatory Medicare ABN Form CMS-R-131 Blocker
* **Resident Persona**: **Benton Harrington** (Male, DOB: `1939-10-25`, Age 86, Cottage 310)
* **Designated Proxy / Contact**: **Self**
* **Attending Provider**: **Dr. Marcus Vance, PT, DPT (99000000-0000-0000-0004-000000000001)**
* **Lead Staff**: **Sarah Jenkins (Intake & Billing Specialist)**
* **Scenario Goal**: Transition a chronic Parkinsonian resident from skilled restorative therapy to non-covered maintenance exercise therapy, triggering the Mandatory Medicare Advance Beneficiary Notice Blocker (BLOCK-PT-ABN), presenting Option 1 / Option 2 statutory financial disclosures, capturing an electronic resident signature on Form CMS-R-131, applying the GA modifier to claim lines, and collecting direct self-pay settlement.
* **Why This Scenario is Unique**:
  1. **Federal ABN Statutory Compliance**: Enforces delivery and execution of CMS-R-131 before providing services Medicare is expected to deny as not medically reasonable and necessary.
  1. **GA vs GY Healthcare Modifier Logic**: Demonstrates automatic modifier scrubbing (GA: ABN on file; GY: Non-covered service).
  1. **Hybrid Insurance-to-Private Pay Transition**: Illustrates seamless resident transition from Medicare Part B claims to direct out-of-pocket payment.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL (`claimsprocessing` / `claimsprocessing_int`):

```sql
DO $$
DECLARE
    v_pids UUID[];
    v_uids UUID[];
    v_eids UUID[];
BEGIN
    SELECT array_agg(id) INTO v_pids FROM patients WHERE first_name ILIKE '%Benton%' AND last_name ILIKE '%Harrington%';
    SELECT array_agg(id) INTO v_uids FROM portal_users WHERE first_name ILIKE '%Benton%' AND last_name ILIKE '%Harrington%';
    
    IF v_pids IS NOT NULL THEN
        SELECT array_agg(id) INTO v_eids FROM encounters WHERE patient_id = ANY(v_pids);
        IF v_eids IS NOT NULL THEN
            DELETE FROM encounter_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_versions WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_amendments WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_hpi WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_ros WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_diagnoses WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_charges WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_assessment_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM em_coding_history WHERE encounter_id = ANY(v_eids);
            DELETE FROM charge_review_queue WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_tasks WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_consent WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_photograph WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_treatment_line WHERE encounter_id = ANY(v_eids);
            DELETE FROM letter_executions WHERE encounter_id = ANY(v_eids);
            DELETE FROM order_dx_pointers WHERE encounter_id = ANY(v_eids);
            DELETE FROM review_attestations WHERE encounter_id = ANY(v_eids);
            DELETE FROM source_record_events WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_vitals WHERE encounter_id = ANY(v_eids);
        END IF;

        DELETE FROM appointments WHERE patient_id = ANY(v_pids);
        DELETE FROM appointment_waitlist WHERE patient_id = ANY(v_pids);
        DELETE FROM claims WHERE patient_id = ANY(v_pids);
        DELETE FROM authorizations WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_checks WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM erx_prescriptions WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_manual_cards WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_schedule_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_allergies WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_care_gap_records WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_demographics_log WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_implants WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_insurances WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_medications WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payment_method WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payments WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_problems WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_statements WHERE patient_id = ANY(v_pids);
        DELETE FROM payment_transaction WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_interpretation WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_report WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_review WHERE patient_id = ANY(v_pids);
        DELETE FROM resident_med_passes WHERE resident_id = ANY(v_pids);
        DELETE FROM resident_adl_logs WHERE resident_id = ANY(v_pids);
        DELETE FROM telephone_encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM acct_deferred_revenue_contracts WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_practices WHERE patient_id = ANY(v_pids);
        DELETE FROM portal_patient_relationships WHERE patient_id = ANY(v_pids);
        DELETE FROM encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM patients WHERE id = ANY(v_pids);
    END IF;

    IF v_uids IS NOT NULL THEN
        DELETE FROM portal_check_in_questionnaires WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_email_confirmations WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_kiosk_check_in_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_establishment_requests WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_relationships WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_quick_access_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_sessions WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_users WHERE id = ANY(v_uids);
    END IF;
END $$;
```

### Step 11.1: Check-In for Maintenance Therapy Triggers ABN Blocker
* **Actor**: Sarah Jenkins / Benton Harrington
* **Stimulus**: Select Benton Harrington in Lane 4. Check in for Scheduled Maintenance Therapy. Restorative goals have plateaued.
* **Response**: Clinical engine flags visit as non-restorative maintenance therapy. Emits BLOCK-PT-ABN (Mandatory Advance Beneficiary Notice Required). Card halts in Lane 5.
* **Narration**: *"Upon check-in, the system recognizes that maintenance therapy requires federal financial notification, halting the workflow."*

### Step 11.2: Present Form CMS-R-131 & Electronic Resident Election
* **Actor**: Sarah Jenkins / Benton Harrington
* **Stimulus**: Open ABN Workstation. Present Form CMS-R-131 explaining Medicare denial expectation ($85.00/session). Benton selects Option 1 (Submit claim to Medicare with ABN, resident pays if denied). Sign on touch display. Click Submit Signed ABN.
* **Response**: CMS-R-131 digitally archived with SHA-256 seal. BLOCK-PT-ABN resolves. Card advances to Lane 7 (ready_for_provider).
* **Narration**: *"Benton reviews the federal notice and signs the electronic disclosure, resolving the regulatory blocker."*

### Step 11.3: Deliver Maintenance Mobility Session
* **Actor**: Dr. Marcus Vance, PT, DPT
* **Stimulus**: Conduct 30 minutes of Parkinsonian gait preservation and range of motion (CPT 97110 x 2 units). Document maintenance protocol in clinical chart.
* **Response**: Encounter note completed. System automatically appends modifier GA (Waiver of liability on file) to claim lines.
* **Narration**: *"Dr. Vance delivers the specialized maintenance mobility session and seals the clinical note."*

### Step 11.4: Scrub Claim with GA Modifier & Collect Self-Pay Deposit
* **Actor**: Sarah Jenkins
* **Stimulus**: In Claims Workstation, verify claim line 97110-GA. In Checkout, collect $85.00 maintenance rate via credit card.
* **Response**: Payment logged. Compliant claim staged for expected Medicare denial / beneficiary transfer. Card moves to Lane 12 (completed).
* **Narration**: *"Sarah verifies the statutory modifiers, captures the maintenance fee, and finalizes the visit in the audit log."*

---

## Scenario TM-12: Physical Therapy Episode Discharge with Functional Goal Comparison & Claim Finalization
* **Resident Persona**: **Gwendolyn Thorne** (Female, DOB: `1945-02-14`, Age 81, Cottage 405)
* **Designated Proxy / Contact**: **Self**
* **Attending Provider**: **Dr. Marcus Vance, PT, DPT (99000000-0000-0000-0004-000000000001)**
* **Lead Staff**: **Sarah Jenkins (Intake & Billing Specialist)**
* **Scenario Goal**: Conduct the final discharge encounter of a 12-week outpatient physical therapy rehabilitation episode for total hip arthroplasty recovery, triggering the Discharge Functional Outcome Blocker (BLOCK-PT-DISCHARGE), repeating baseline Berg Balance and TUG tests, proving full goal attainment (Berg 54/56, TUG 9.4s), establishing an independent home exercise program (HEP), closing the episode, and staging the final CMS-1500 claim.
* **Why This Scenario is Unique**:
  1. **Formal Rehabilitation Episode Discharge**: Demonstrates complete longitudinal episode lifecycle closure rather than isolated visits.
  1. **Baseline vs Discharge Comparative Outcome Metrics**: Proves functional goal attainment (Berg score improvement from 32 to 54) linked to CMS quality metrics.
  1. **Cross-Practice Continuum Transition**: Generates automated electronic referral and invitation to Touchmark Wellness for senior maintenance classes.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL (`claimsprocessing` / `claimsprocessing_int`):

```sql
DO $$
DECLARE
    v_pids UUID[];
    v_uids UUID[];
    v_eids UUID[];
BEGIN
    SELECT array_agg(id) INTO v_pids FROM patients WHERE first_name ILIKE '%Gwendolyn%' AND last_name ILIKE '%Thorne%';
    SELECT array_agg(id) INTO v_uids FROM portal_users WHERE first_name ILIKE '%Gwendolyn%' AND last_name ILIKE '%Thorne%';
    
    IF v_pids IS NOT NULL THEN
        SELECT array_agg(id) INTO v_eids FROM encounters WHERE patient_id = ANY(v_pids);
        IF v_eids IS NOT NULL THEN
            DELETE FROM encounter_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_versions WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_amendments WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_hpi WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_ros WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_diagnoses WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_charges WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_assessment_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM em_coding_history WHERE encounter_id = ANY(v_eids);
            DELETE FROM charge_review_queue WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_tasks WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_consent WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_photograph WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_treatment_line WHERE encounter_id = ANY(v_eids);
            DELETE FROM letter_executions WHERE encounter_id = ANY(v_eids);
            DELETE FROM order_dx_pointers WHERE encounter_id = ANY(v_eids);
            DELETE FROM review_attestations WHERE encounter_id = ANY(v_eids);
            DELETE FROM source_record_events WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_vitals WHERE encounter_id = ANY(v_eids);
        END IF;

        DELETE FROM appointments WHERE patient_id = ANY(v_pids);
        DELETE FROM appointment_waitlist WHERE patient_id = ANY(v_pids);
        DELETE FROM claims WHERE patient_id = ANY(v_pids);
        DELETE FROM authorizations WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_checks WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM erx_prescriptions WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_manual_cards WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_schedule_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_allergies WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_care_gap_records WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_demographics_log WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_implants WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_insurances WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_medications WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payment_method WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payments WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_problems WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_statements WHERE patient_id = ANY(v_pids);
        DELETE FROM payment_transaction WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_interpretation WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_report WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_review WHERE patient_id = ANY(v_pids);
        DELETE FROM resident_med_passes WHERE resident_id = ANY(v_pids);
        DELETE FROM resident_adl_logs WHERE resident_id = ANY(v_pids);
        DELETE FROM telephone_encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM acct_deferred_revenue_contracts WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_practices WHERE patient_id = ANY(v_pids);
        DELETE FROM portal_patient_relationships WHERE patient_id = ANY(v_pids);
        DELETE FROM encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM patients WHERE id = ANY(v_pids);
    END IF;

    IF v_uids IS NOT NULL THEN
        DELETE FROM portal_check_in_questionnaires WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_email_confirmations WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_kiosk_check_in_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_establishment_requests WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_relationships WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_quick_access_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_sessions WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_users WHERE id = ANY(v_uids);
    END IF;
END $$;
```

### Step 12.1: Check-In for Scheduled Final Discharge Encounter
* **Actor**: Sarah Jenkins / Gwendolyn Thorne
* **Stimulus**: Select Gwendolyn Thorne in Lane 4. Check in for PT Final Discharge & Re-Evaluation.
* **Response**: Card advances to Lane 7. System flags episode as FINAL_DISCHARGE and triggers BLOCK-PT-DISCHARGE pending post-treatment functional scores.
* **Narration**: *"Sarah checks in the resident for the final discharge session, activating the functional outcome reporting gate."*

### Step 12.2: Conduct Final Functional Testing & Comparative Scoring
* **Actor**: Dr. Marcus Vance, PT, DPT
* **Stimulus**: Open discharge encounter. Document final assessments: Berg Balance Scale = 54 / 56 (Low Fall Risk); Timed Up and Go = 9.4 seconds (Normal Community Mobility). Compare against baseline (Berg 32, TUG 18.1s).
* **Response**: System charts comparative outcome graph showing 100% of long-term goals achieved.
* **Narration**: *"Dr. Vance documents the final functional balance scores, confirming complete recovery of mobility."*

### Step 12.3: Issue Home Exercise Program & Wellness Referral
* **Actor**: Dr. Marcus Vance, PT, DPT
* **Stimulus**: Upload personalized Home Exercise Program (HEP). Issue electronic referral to Touchmark Wellness for Tai Chi and aquatic fitness classes.
* **Response**: Discharge packet published to patient portal. Referral routes to Touchmark Wellness queue.
* **Narration**: *"Provides the home exercise plan and transmits an electronic referral to the wellness center for ongoing fitness."*

### Step 12.4: Sign Discharge Note & Resolve Blocker
* **Actor**: Dr. Marcus Vance, PT, DPT
* **Stimulus**: Select CPT 97164 (PT Re-Evaluation / Discharge). Sign with PIN. Click Finalize Episode Closure.
* **Response**: BLOCK-PT-DISCHARGE resolves. Episode status updates to DISCHARGED_GOALS_MET. Card moves to Lane 8.
* **Narration**: *"Signs the discharge note, officially closing the rehabilitation episode."*

### Step 12.5: Final Claim Scrub & Archival
* **Actor**: Sarah Jenkins (Biller)
* **Stimulus**: In Claims workstation, execute final scrubber on CPT 97164. Complete checkout.
* **Response**: Final CMS-1500 claim queued for clearinghouse submission. Card transitions to Lane 12 (completed).
* **Narration**: *"Sarah verifies the final claim and completes the encounter, archiving the completed episode in the audit log."*

---


# SECTION 3: TOUCHMARK HOME HEALTH (`HOME_HLTH`)
### Practice ID: `99000000-0000-0000-0000-000000000030` | Care Model: Home Health Skilled Nursing & OASIS-E (Insurance)

---

## Scenario TM-13: Home Health Start of Care with Homebound Certification Blocker & OASIS-E
* **Resident Persona**: **Miriam Davenport** (Female, DOB: `1938-12-30`, Age 87, Suite 112)
* **Designated Proxy / Contact**: **Self**
* **Attending Provider**: **Elena Rostova, RN, BSN, COS-C (99000000-0000-0000-0004-000000000003)**
* **Lead Staff**: **Sarah Jenkins (Home Health Intake Coordinator)**
* **Scenario Goal**: Execute an initial Home Health Start of Care (SOC) episode for a resident returning from acute care, triggering the Missing Homebound Certification & Face-to-Face Encounter Blocker (BLOCK-HH-HOMEBOUND), conducting the comprehensive CMS OASIS-E evaluation (G0162), formulating the CMS-485 Home Health Plan of Care, and establishing an episodic clinical schedule.
* **Why This Scenario is Unique**:
  1. **Federal Homebound Regulatory Gate**: Validates the two-part statutory test for Medicare homebound eligibility (taxing effort to leave home + requiring supportive assistance).
  1. **CMS OASIS-E Instrument Completion**: Captures complex assessment items (M1000 inpatient discharge, M1800 ADL functioning, B1300 health literacy) required for Medicare reimbursement.
  1. **CMS-485 Home Health Certification**: Generates the formal 60-day episodic medical plan of care for attending physician co-signature.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL (`claimsprocessing` / `claimsprocessing_int`):

```sql
DO $$
DECLARE
    v_pids UUID[];
    v_uids UUID[];
    v_eids UUID[];
BEGIN
    SELECT array_agg(id) INTO v_pids FROM patients WHERE first_name ILIKE '%Miriam%' AND last_name ILIKE '%Davenport%';
    SELECT array_agg(id) INTO v_uids FROM portal_users WHERE first_name ILIKE '%Miriam%' AND last_name ILIKE '%Davenport%';
    
    IF v_pids IS NOT NULL THEN
        SELECT array_agg(id) INTO v_eids FROM encounters WHERE patient_id = ANY(v_pids);
        IF v_eids IS NOT NULL THEN
            DELETE FROM encounter_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_versions WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_amendments WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_hpi WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_ros WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_diagnoses WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_charges WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_assessment_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM em_coding_history WHERE encounter_id = ANY(v_eids);
            DELETE FROM charge_review_queue WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_tasks WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_consent WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_photograph WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_treatment_line WHERE encounter_id = ANY(v_eids);
            DELETE FROM letter_executions WHERE encounter_id = ANY(v_eids);
            DELETE FROM order_dx_pointers WHERE encounter_id = ANY(v_eids);
            DELETE FROM review_attestations WHERE encounter_id = ANY(v_eids);
            DELETE FROM source_record_events WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_vitals WHERE encounter_id = ANY(v_eids);
        END IF;

        DELETE FROM appointments WHERE patient_id = ANY(v_pids);
        DELETE FROM appointment_waitlist WHERE patient_id = ANY(v_pids);
        DELETE FROM claims WHERE patient_id = ANY(v_pids);
        DELETE FROM authorizations WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_checks WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM erx_prescriptions WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_manual_cards WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_schedule_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_allergies WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_care_gap_records WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_demographics_log WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_implants WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_insurances WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_medications WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payment_method WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payments WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_problems WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_statements WHERE patient_id = ANY(v_pids);
        DELETE FROM payment_transaction WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_interpretation WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_report WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_review WHERE patient_id = ANY(v_pids);
        DELETE FROM resident_med_passes WHERE resident_id = ANY(v_pids);
        DELETE FROM resident_adl_logs WHERE resident_id = ANY(v_pids);
        DELETE FROM telephone_encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM acct_deferred_revenue_contracts WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_practices WHERE patient_id = ANY(v_pids);
        DELETE FROM portal_patient_relationships WHERE patient_id = ANY(v_pids);
        DELETE FROM encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM patients WHERE id = ANY(v_pids);
    END IF;

    IF v_uids IS NOT NULL THEN
        DELETE FROM portal_check_in_questionnaires WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_email_confirmations WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_kiosk_check_in_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_establishment_requests WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_relationships WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_quick_access_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_sessions WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_users WHERE id = ANY(v_uids);
    END IF;
END $$;
```

### Step 13.1: Hospital Discharge Referral Intake & Blocker Trigger
* **Actor**: Sarah Jenkins (Intake Coordinator)
* **Stimulus**: Open Home Health intake at http://127.0.0.1:8080/ui/worklist.html?practiceId=99000000-0000-0000-0000-000000000030. Select Miriam Davenport's post-acute hospital transition referral.
* **Response**: Referral loads with post-congestive heart failure diagnosis. System flags BLOCK-HH-HOMEBOUND (Missing Physician Face-to-Face Attestation & Homebound Certification).
* **Narration**: *"Sarah opens the home health transition referral, which immediately flags the statutory homebound certification alert."*

### Step 13.2: In-Person Homebound Criteria Verification & Blocker Resolution
* **Actor**: Elena Rostova, RN, COS-C
* **Stimulus**: Open Miriam Davenport's referral. Verify hospital discharge summary contains physician Face-to-Face encounter within 90 days. Document homebound justification: Resident requires wheelchair and human assistance to leave suite; leaving home requires considerable and taxing effort due to dyspnea on exertion. Click Resolve Homebound Blocker.
* **Response**: Legal attestation timestamped. Blocker resolves. Card advances to Lane 4 (patient_scheduled) for in-residence Start of Care visit.
* **Narration**: *"Elena validates the physician's face-to-face encounter documentation and logs the clinical homebound justification, resolving the regulatory blocker."*

### Step 13.3: In-Home Visit Dispatch & Rooming to Resident Suite
* **Actor**: Sarah Jenkins
* **Stimulus**: Dispatch visiting nurse to Suite 112 on Kanban board.
* **Response**: Card updates with location In-Residence: Suite 112 and transitions to Lane 7 (ready_for_provider).
* **Narration**: *"Dispatches the visiting nurse to the resident's suite and updates the clinical control board."*

### Step 13.4: Comprehensive CMS OASIS-E Start of Care Assessment
* **Actor**: Elena Rostova, RN
* **Stimulus**: Open encounter on tablet. Select OASIS-E Start of Care Assessment (G0162). Complete sections: M1000 / M1005: Inpatient discharge within 14 days for Heart Failure; M1021: Primary diagnosis ICD-10 I50.9 (Heart failure, unspecified); M1810 / M1830: Dressing lower body and bathing require physical assistance; M2001: Drug regimen review identified no unaddressed medication discrepancies.
* **Response**: OASIS validation engine evaluates all 114 fields with zero fatal logic skips. Data lock indicator displays green status.
* **Narration**: *"Elena conducts the comprehensive Start of Care assessment, noting clinical indicators across functional, medical, and cognitive domains."*

### Step 13.5: CMS-485 Home Health Plan of Care Formulation
* **Actor**: Elena Rostova, RN
* **Stimulus**: Click Generate CMS-485 Plan of Care. Set skilled nursing visit frequency 2x/week for 3 weeks, then 1x/week for 6 weeks. Enter orders for daily weight monitoring, fluid restriction oversight, and cardiopulmonary vitals surveillance.
* **Response**: Federal CMS-485 document rendered with automated electronic routing to attending physician Dr. Rebecca Lin for electronic signature.
* **Narration**: *"Generates the official sixty-day home health plan of care, establishing the clinical visit frequency and monitoring orders."*

### Step 13.6: Episode Lock & Claim Staging
* **Actor**: Elena Rostova, RN
* **Stimulus**: Sign OASIS assessment with COS-C credentials and transmit to billing queue.
* **Response**: 60-day home health episode locked. Start of Care claim stages in Lane 12 (completed) with billing code G0162.
* **Narration**: *"Signs and seals the comprehensive assessment, initiating the certified home health episode in the billing and clinical registry."*

---

## Scenario TM-14: Skilled Nursing Wound Care & Medication Discrepancy Blocker
* **Resident Persona**: **Garrison Prescott** (Male, DOB: `1937-05-19`, Age 89, Suite 224)
* **Designated Proxy / Contact**: **Self**
* **Attending Provider**: **Elena Rostova, RN, BSN, COS-C (99000000-0000-0000-0004-000000000003)**
* **Lead Staff**: **Sarah Jenkins (Intake Coordinator)**
* **Scenario Goal**: Conduct a follow-up skilled nursing wound care visit (G0299), triggering the High-Risk Medication Reconciliation Discrepancy Blocker (BLOCK-HH-MEDREC), documenting anatomical wound measurements and sterile dressing changes, resolving the medication conflict with the attending physician, and finalizing the clinical visit.
* **Why This Scenario is Unique**:
  1. **Clinical Wound Protocol & Staging**: Demonstrates precise anatomical wound documentation (length x width x depth, wound bed tissue percentage, exudate characteristics).
  1. **High-Risk Medication Safety Blocker (BLOCK-HH-MEDREC)**: Prevents visit sign-off when an unverified anticoagulant or antibiotic change exists between hospital and home regimens.
  1. **Skilled Nursing Routine Follow-Up Billing**: Tests episodic follow-up visit documentation under CPT G0299.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL (`claimsprocessing` / `claimsprocessing_int`):

```sql
DO $$
DECLARE
    v_pids UUID[];
    v_uids UUID[];
    v_eids UUID[];
BEGIN
    SELECT array_agg(id) INTO v_pids FROM patients WHERE first_name ILIKE '%Garrison%' AND last_name ILIKE '%Prescott%';
    SELECT array_agg(id) INTO v_uids FROM portal_users WHERE first_name ILIKE '%Garrison%' AND last_name ILIKE '%Prescott%';
    
    IF v_pids IS NOT NULL THEN
        SELECT array_agg(id) INTO v_eids FROM encounters WHERE patient_id = ANY(v_pids);
        IF v_eids IS NOT NULL THEN
            DELETE FROM encounter_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_versions WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_amendments WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_hpi WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_ros WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_diagnoses WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_charges WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_assessment_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM em_coding_history WHERE encounter_id = ANY(v_eids);
            DELETE FROM charge_review_queue WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_tasks WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_consent WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_photograph WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_treatment_line WHERE encounter_id = ANY(v_eids);
            DELETE FROM letter_executions WHERE encounter_id = ANY(v_eids);
            DELETE FROM order_dx_pointers WHERE encounter_id = ANY(v_eids);
            DELETE FROM review_attestations WHERE encounter_id = ANY(v_eids);
            DELETE FROM source_record_events WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_vitals WHERE encounter_id = ANY(v_eids);
        END IF;

        DELETE FROM appointments WHERE patient_id = ANY(v_pids);
        DELETE FROM appointment_waitlist WHERE patient_id = ANY(v_pids);
        DELETE FROM claims WHERE patient_id = ANY(v_pids);
        DELETE FROM authorizations WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_checks WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM erx_prescriptions WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_manual_cards WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_schedule_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_allergies WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_care_gap_records WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_demographics_log WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_implants WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_insurances WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_medications WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payment_method WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payments WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_problems WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_statements WHERE patient_id = ANY(v_pids);
        DELETE FROM payment_transaction WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_interpretation WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_report WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_review WHERE patient_id = ANY(v_pids);
        DELETE FROM resident_med_passes WHERE resident_id = ANY(v_pids);
        DELETE FROM resident_adl_logs WHERE resident_id = ANY(v_pids);
        DELETE FROM telephone_encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM acct_deferred_revenue_contracts WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_practices WHERE patient_id = ANY(v_pids);
        DELETE FROM portal_patient_relationships WHERE patient_id = ANY(v_pids);
        DELETE FROM encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM patients WHERE id = ANY(v_pids);
    END IF;

    IF v_uids IS NOT NULL THEN
        DELETE FROM portal_check_in_questionnaires WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_email_confirmations WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_kiosk_check_in_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_establishment_requests WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_relationships WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_quick_access_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_sessions WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_users WHERE id = ANY(v_uids);
    END IF;
END $$;
```

### Step 14.1: Open Scheduled Skilled Nursing Visit & Trigger Blocker (BLOCK-HH-MEDREC)
* **Actor**: Elena Rostova, RN
* **Stimulus**: Open Kanban board. Select Garrison Prescott in Lane 4. Click Start Home Visit.
* **Response**: System compares newly imported pharmacy refill list against hospital discharge summary and detects an unverified dosage discrepancy for Eliquis (5mg BID vs 2.5mg BID). Triggers BLOCK-HH-MEDREC (High-Risk Medication Reconciliation Discrepancy). Card halts in Lane 5.
* **Narration**: *"Upon opening the scheduled visit, the automated safety check identifies an unverified medication discrepancy, halting the encounter."*

### Step 14.2: Resolve Medication Conflict with Prescribing Physician
* **Actor**: Elena Rostova, RN
* **Stimulus**: In Medication Reconciliation workstation, enter telephone order clarification with Dr. Rebecca Lin confirming correct maintenance dose of 2.5mg BID due to renal clearance. Check Reconciliation Confirmed with Prescriber and clear blocker.
* **Response**: Medication profile updates with electronic verbal order timestamp. Blocker resolves. Card advances to Lane 7 (ready_for_provider).
* **Narration**: *"Elena clarifies the dosage with the attending physician, logs the telephone order, and resolves the safety blocker."*

### Step 14.3: Document Sterile Wound Care & Pressure Injury Staging
* **Actor**: Elena Rostova, RN
* **Stimulus**: Navigate to Wound Care Documentation tab. Document findings: Location: Sacrum / Coccyx; Staging: Stage 2 Pressure Injury (Partial thickness loss of dermis); Measurements: Length 2.1 cm, Width 1.8 cm, Depth 0.2 cm; Wound Bed: 90% healthy pink granulation, 10% slough. Exudate: Serosanguinous (Minimal); Intervention: Cleansed with normal saline, applied hydrocolloid dressing, repositioning schedule enforced.
* **Response**: Clinical wound grid updates with comparative healing graph.
* **Narration**: *"Documents the sterile wound dressing procedure, capturing exact anatomical measurements and tissue characteristics."*

### Step 14.4: Nurse Attestation & Visit Closure
* **Actor**: Elena Rostova, RN
* **Stimulus**: Complete clinical narrative, enter vital signs, sign with electronic credentials, and submit.
* **Response**: Skilled nursing encounter completes under code G0299. Card advances to Lane 12 (completed).
* **Narration**: *"Elena finalizes the clinical documentation, archiving the skilled nursing visit in the continuous resident chart."*

---

## Scenario TM-15: Home Health Resumption of Care (ROC) with 48-Hour Assessment Blocker
* **Resident Persona**: **Percival Winthrop** (Male, DOB: `1937-09-04`, Age 89, Suite 119)
* **Designated Proxy / Contact**: **Self**
* **Attending Provider**: **Elena Rostova, RN, BSN, COS-C (99000000-0000-0000-0004-000000000003)**
* **Lead Staff**: **Sarah Jenkins (Intake Coordinator)**
* **Scenario Goal**: Execute an unplanned Resumption of Care (ROC) episode for an active home health resident who was temporarily hospitalized for pneumonia for 4 days, triggering the 48-Hour Resumption of Care Blocker (BLOCK-HH-ROC48), conducting the mandatory in-suite OASIS-E ROC assessment within 48 hours of discharge, reconciling updated discharge medications, and resetting the 60-day episodic billing clock under PDGM.
* **Why This Scenario is Unique**:
  1. **CMS 48-Hour Regulatory Mandate**: Demonstrates compliance with the federal requirement that an OASIS ROC evaluation must be performed within 48 hours of inpatient discharge.
  1. **Hospital Readmission & Transfer Tracking**: Tests system management of hospital transfer (M0100 Reason for Assessment: ROC) without losing historical baseline data.
  1. **PDGM Clinical Grouping Adjustment**: Adjusts Patient-Driven Groupings Model (PDGM) score based on secondary acute respiratory diagnosis.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL (`claimsprocessing` / `claimsprocessing_int`):

```sql
DO $$
DECLARE
    v_pids UUID[];
    v_uids UUID[];
    v_eids UUID[];
BEGIN
    SELECT array_agg(id) INTO v_pids FROM patients WHERE first_name ILIKE '%Percival%' AND last_name ILIKE '%Winthrop%';
    SELECT array_agg(id) INTO v_uids FROM portal_users WHERE first_name ILIKE '%Percival%' AND last_name ILIKE '%Winthrop%';
    
    IF v_pids IS NOT NULL THEN
        SELECT array_agg(id) INTO v_eids FROM encounters WHERE patient_id = ANY(v_pids);
        IF v_eids IS NOT NULL THEN
            DELETE FROM encounter_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_versions WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_amendments WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_hpi WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_ros WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_diagnoses WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_charges WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_assessment_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM em_coding_history WHERE encounter_id = ANY(v_eids);
            DELETE FROM charge_review_queue WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_tasks WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_consent WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_photograph WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_treatment_line WHERE encounter_id = ANY(v_eids);
            DELETE FROM letter_executions WHERE encounter_id = ANY(v_eids);
            DELETE FROM order_dx_pointers WHERE encounter_id = ANY(v_eids);
            DELETE FROM review_attestations WHERE encounter_id = ANY(v_eids);
            DELETE FROM source_record_events WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_vitals WHERE encounter_id = ANY(v_eids);
        END IF;

        DELETE FROM appointments WHERE patient_id = ANY(v_pids);
        DELETE FROM appointment_waitlist WHERE patient_id = ANY(v_pids);
        DELETE FROM claims WHERE patient_id = ANY(v_pids);
        DELETE FROM authorizations WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_checks WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM erx_prescriptions WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_manual_cards WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_schedule_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_allergies WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_care_gap_records WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_demographics_log WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_implants WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_insurances WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_medications WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payment_method WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payments WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_problems WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_statements WHERE patient_id = ANY(v_pids);
        DELETE FROM payment_transaction WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_interpretation WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_report WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_review WHERE patient_id = ANY(v_pids);
        DELETE FROM resident_med_passes WHERE resident_id = ANY(v_pids);
        DELETE FROM resident_adl_logs WHERE resident_id = ANY(v_pids);
        DELETE FROM telephone_encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM acct_deferred_revenue_contracts WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_practices WHERE patient_id = ANY(v_pids);
        DELETE FROM portal_patient_relationships WHERE patient_id = ANY(v_pids);
        DELETE FROM encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM patients WHERE id = ANY(v_pids);
    END IF;

    IF v_uids IS NOT NULL THEN
        DELETE FROM portal_check_in_questionnaires WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_email_confirmations WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_kiosk_check_in_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_establishment_requests WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_relationships WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_quick_access_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_sessions WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_users WHERE id = ANY(v_uids);
    END IF;
END $$;
```

### Step 15.1: Hospital Discharge Notification & Blocker Trigger (BLOCK-HH-ROC48)
* **Actor**: Sarah Jenkins
* **Stimulus**: Receive inpatient discharge report for Percival Winthrop following a 4-day hospital stay for bacterial pneumonia. Log hospital return in Home Health console.
* **Response**: System changes episode status from SUSPENDED_INPATIENT to ROC_PENDING. Emits BLOCK-HH-ROC48 (Mandatory 48-Hour ROC Evaluation Required). Card lands in Lane 2.
* **Narration**: *"Sarah logs the resident return from the hospital, activating the statutory forty-eight hour resumption of care alert."*

### Step 15.2: Emergency Visit Scheduling within 48 Hours
* **Actor**: Sarah Jenkins
* **Stimulus**: Schedule immediate clinical visit with Elena Rostova RN within 24 hours of hospital release.
* **Response**: Appointment confirmed. Card moves to Lane 4 (patient_scheduled).
* **Narration**: *"Schedules the urgent in-suite nursing resumption assessment within the mandatory time window."*

### Step 15.3: Arrival & Suite Dispatch
* **Actor**: Sarah Jenkins / Elena Rostova, RN
* **Stimulus**: Dispatch Elena Rostova to Suite 119.
* **Response**: Card transitions to Lane 7 (ready_for_provider).
* **Narration**: *"Dispatches the home health nurse to the residential suite."*

### Step 15.4: Conduct OASIS-E Resumption of Care Assessment
* **Actor**: Elena Rostova, RN
* **Stimulus**: Open encounter. Complete OASIS-E ROC items: M0100 = 03 (Resumption of Care); M1000 = Inpatient discharge within 14 days; M1400 = Oxygen therapy at home (2L via nasal cannula); M2020 = Added oral Levofloxacin antibiotic.
* **Response**: OASIS-E engine validates ROC data without inconsistencies. BLOCK-HH-ROC48 clears.
* **Narration**: *"Elena performs the comprehensive clinical reassessment, documenting oxygen therapy and updated medications."*

### Step 15.5: Submit Updated Plan of Care & Resume Episode
* **Actor**: Elena Rostova, RN
* **Stimulus**: Sign ROC note and transmit updated care orders to Dr. Rebecca Lin. Finalize visit under code G0162.
* **Response**: Home health episode successfully reactivated. Card moves to Lane 12 (completed).
* **Narration**: *"Signs the resumption document and restores the active home health episode in the clinical registry."*

---

## Scenario TM-16: Home Health 60-Day Recertification with CMS-485 Co-Signature Blocker
* **Resident Persona**: **Cordelia Danforth** (Female, DOB: `1940-01-22`, Age 86, Suite 214)
* **Designated Proxy / Contact**: **Self**
* **Attending Provider**: **Elena Rostova, RN, BSN, COS-C (99000000-0000-0000-0004-000000000003)**
* **Lead Staff**: **Sarah Jenkins (Intake Coordinator)**
* **Scenario Goal**: Execute a formal 60-day episodic recertification for a chronic diabetic home health resident reaching day 56 of her episode, triggering the CMS-485 Physician Co-Signature Blocker (BLOCK-HH-485SIGN), conducting the comprehensive OASIS-E Recertification assessment (M0100 = 04), updating skilled nursing goals, routing Form CMS-485 to the attending physician, securing the electronic co-signature, and authorizing the second 30-day billing period under PDGM.
* **Why This Scenario is Unique**:
  1. **PDGM 60-Day Episodic Recertification**: Demonstrates compliance with federal requirements for renewing home health episodes beyond the initial 60 days.
  1. **Physician Form CMS-485 Co-Signature Gate (BLOCK-HH-485SIGN)**: Enforces statutory lock on submitting the second PDGM payment claim until the physician signs the plan of care.
  1. **Chronic Care Skilled Surveillance**: Illustrates skilled nursing oversight of diabetic neuropathy, insulin titration, and foot skin integrity.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL (`claimsprocessing` / `claimsprocessing_int`):

```sql
DO $$
DECLARE
    v_pids UUID[];
    v_uids UUID[];
    v_eids UUID[];
BEGIN
    SELECT array_agg(id) INTO v_pids FROM patients WHERE first_name ILIKE '%Cordelia%' AND last_name ILIKE '%Danforth%';
    SELECT array_agg(id) INTO v_uids FROM portal_users WHERE first_name ILIKE '%Cordelia%' AND last_name ILIKE '%Danforth%';
    
    IF v_pids IS NOT NULL THEN
        SELECT array_agg(id) INTO v_eids FROM encounters WHERE patient_id = ANY(v_pids);
        IF v_eids IS NOT NULL THEN
            DELETE FROM encounter_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_versions WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_amendments WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_hpi WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_ros WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_diagnoses WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_charges WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_assessment_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM em_coding_history WHERE encounter_id = ANY(v_eids);
            DELETE FROM charge_review_queue WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_tasks WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_consent WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_photograph WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_treatment_line WHERE encounter_id = ANY(v_eids);
            DELETE FROM letter_executions WHERE encounter_id = ANY(v_eids);
            DELETE FROM order_dx_pointers WHERE encounter_id = ANY(v_eids);
            DELETE FROM review_attestations WHERE encounter_id = ANY(v_eids);
            DELETE FROM source_record_events WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_vitals WHERE encounter_id = ANY(v_eids);
        END IF;

        DELETE FROM appointments WHERE patient_id = ANY(v_pids);
        DELETE FROM appointment_waitlist WHERE patient_id = ANY(v_pids);
        DELETE FROM claims WHERE patient_id = ANY(v_pids);
        DELETE FROM authorizations WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_checks WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM erx_prescriptions WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_manual_cards WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_schedule_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_allergies WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_care_gap_records WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_demographics_log WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_implants WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_insurances WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_medications WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payment_method WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payments WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_problems WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_statements WHERE patient_id = ANY(v_pids);
        DELETE FROM payment_transaction WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_interpretation WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_report WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_review WHERE patient_id = ANY(v_pids);
        DELETE FROM resident_med_passes WHERE resident_id = ANY(v_pids);
        DELETE FROM resident_adl_logs WHERE resident_id = ANY(v_pids);
        DELETE FROM telephone_encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM acct_deferred_revenue_contracts WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_practices WHERE patient_id = ANY(v_pids);
        DELETE FROM portal_patient_relationships WHERE patient_id = ANY(v_pids);
        DELETE FROM encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM patients WHERE id = ANY(v_pids);
    END IF;

    IF v_uids IS NOT NULL THEN
        DELETE FROM portal_check_in_questionnaires WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_email_confirmations WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_kiosk_check_in_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_establishment_requests WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_relationships WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_quick_access_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_sessions WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_users WHERE id = ANY(v_uids);
    END IF;
END $$;
```

### Step 16.1: Episode Calendar Triggers 60-Day Recertification Blocker
* **Actor**: Sarah Jenkins
* **Stimulus**: Open Home Health episodic calendar. Cordelia Danforth has reached day 56 of 60. System creates Recertification card in Lane 2 and emits BLOCK-HH-485SIGN.
* **Response**: Card lands in Lane 2 with alert: 60-Day Recertification Due. Physician co-signature required for episode continuation.
* **Narration**: *"The system detects the approaching sixty-day milestone, generating a recertification work item with a physician signature alert."*

### Step 16.2: Schedule In-Suite Recertification Nursing Assessment
* **Actor**: Sarah Jenkins
* **Stimulus**: Book recertification visit with Elena Rostova RN for Suite 214.
* **Response**: Appointment confirmed. Card moves to Lane 4 (patient_scheduled).
* **Narration**: *"Schedules the in-suite recertification assessment with the primary visiting nurse."*

### Step 16.3: Arrival & Suite Rooming
* **Actor**: Sarah Jenkins / Elena Rostova, RN
* **Stimulus**: Dispatch Elena to Suite 214.
* **Response**: Card advances to Lane 7 (ready_for_provider).
* **Narration**: *"Dispatches the nurse to the residential suite for clinical evaluation."*

### Step 16.4: Conduct OASIS-E Recertification Assessment
* **Actor**: Elena Rostova, RN
* **Stimulus**: Open encounter. Complete OASIS-E Recertification items (M0100 = 04). Document ongoing skilled need: daily insulin administration oversight, peripheral diabetic neuropathy surveillance, and blood glucose monitoring. Generate Form CMS-485.
* **Response**: Form CMS-485 generated. Routed to attending physician Dr. Rebecca Lin for electronic signature.
* **Narration**: *"Elena documents ongoing skilled nursing necessity and generates the sixty-day recertification plan of care."*

### Step 16.5: Physician Electronic Co-Signature & Blocker Resolution
* **Actor**: Dr. Rebecca Lin, MD
* **Stimulus**: In Physician Review portal, inspect Cordelia Danforth CMS-485. Co-sign with electronic PIN. Click Submit Co-Signature.
* **Response**: Physician co-signature stored with timestamp. BLOCK-HH-485SIGN completely resolves. Episode extended for days 61-120.
* **Narration**: *"Dr. Lin reviews the clinical summary and co-signs the plan of care, clearing the regulatory signature blocker."*

### Step 16.6: Finalize Recertification & Stage Second PDGM Claim
* **Actor**: Sarah Jenkins (Biller)
* **Stimulus**: Complete visit in clinical console. Stage second 30-day PDGM claim line.
* **Response**: Card moves to Lane 12 (completed). Episode renewal archived in audit trail.
* **Narration**: *"Sarah stages the second thirty-day payment claim and finalizes the renewal workflow in the clinical control tower."*

---

## Scenario TM-17: Home Health Physical Therapy Assessment with Architectural Fall Hazard Blocker
* **Resident Persona**: **Silas Weatherby** (Male, DOB: `1938-06-17`, Age 88, Suite 302)
* **Designated Proxy / Contact**: **Self**
* **Attending Provider**: **Elena Rostova, RN, BSN, COS-C (99000000-0000-0000-0004-000000000003)**
* **Lead Staff**: **Sarah Jenkins (Intake Coordinator)**
* **Scenario Goal**: Conduct a certified home health physical therapy evaluation (G0151) for a resident with severe degenerative osteoarthritis, triggering the Home Environmental & Architectural Fall Hazard Blocker (BLOCK-HH-SAFETY), performing an in-suite room-by-room architectural fall assessment, identifying critical bathroom throw-rug and shower grab-bar hazards, issuing work orders to Touchmark facility maintenance, verifying safety modifications, and resolving the hazard blocker.
* **Why This Scenario is Unique**:
  1. **In-Home Environmental & Architectural Safety Assessment**: Demonstrates unique home health physical therapy scope evaluating physical living environments (lighting, rugs, bathroom transfers).
  1. **Facility Maintenance Cross-Operational Integration**: Generates automated electronic work orders directly to senior living facilities maintenance for grab-bar installation.
  1. **Multidisciplinary Home Health Model**: Exercises home health PT visits (G0151) coordinated alongside primary skilled nursing.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL (`claimsprocessing` / `claimsprocessing_int`):

```sql
DO $$
DECLARE
    v_pids UUID[];
    v_uids UUID[];
    v_eids UUID[];
BEGIN
    SELECT array_agg(id) INTO v_pids FROM patients WHERE first_name ILIKE '%Silas%' AND last_name ILIKE '%Weatherby%';
    SELECT array_agg(id) INTO v_uids FROM portal_users WHERE first_name ILIKE '%Silas%' AND last_name ILIKE '%Weatherby%';
    
    IF v_pids IS NOT NULL THEN
        SELECT array_agg(id) INTO v_eids FROM encounters WHERE patient_id = ANY(v_pids);
        IF v_eids IS NOT NULL THEN
            DELETE FROM encounter_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_versions WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_amendments WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_hpi WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_ros WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_diagnoses WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_charges WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_assessment_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM em_coding_history WHERE encounter_id = ANY(v_eids);
            DELETE FROM charge_review_queue WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_tasks WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_consent WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_photograph WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_treatment_line WHERE encounter_id = ANY(v_eids);
            DELETE FROM letter_executions WHERE encounter_id = ANY(v_eids);
            DELETE FROM order_dx_pointers WHERE encounter_id = ANY(v_eids);
            DELETE FROM review_attestations WHERE encounter_id = ANY(v_eids);
            DELETE FROM source_record_events WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_vitals WHERE encounter_id = ANY(v_eids);
        END IF;

        DELETE FROM appointments WHERE patient_id = ANY(v_pids);
        DELETE FROM appointment_waitlist WHERE patient_id = ANY(v_pids);
        DELETE FROM claims WHERE patient_id = ANY(v_pids);
        DELETE FROM authorizations WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_checks WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM erx_prescriptions WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_manual_cards WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_schedule_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_allergies WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_care_gap_records WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_demographics_log WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_implants WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_insurances WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_medications WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payment_method WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payments WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_problems WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_statements WHERE patient_id = ANY(v_pids);
        DELETE FROM payment_transaction WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_interpretation WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_report WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_review WHERE patient_id = ANY(v_pids);
        DELETE FROM resident_med_passes WHERE resident_id = ANY(v_pids);
        DELETE FROM resident_adl_logs WHERE resident_id = ANY(v_pids);
        DELETE FROM telephone_encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM acct_deferred_revenue_contracts WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_practices WHERE patient_id = ANY(v_pids);
        DELETE FROM portal_patient_relationships WHERE patient_id = ANY(v_pids);
        DELETE FROM encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM patients WHERE id = ANY(v_pids);
    END IF;

    IF v_uids IS NOT NULL THEN
        DELETE FROM portal_check_in_questionnaires WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_email_confirmations WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_kiosk_check_in_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_establishment_requests WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_relationships WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_quick_access_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_sessions WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_users WHERE id = ANY(v_uids);
    END IF;
END $$;
```

### Step 17.1: Intake Referral for Mobility Deconditioning in Suite
* **Actor**: Sarah Jenkins
* **Stimulus**: Process home health physical therapy referral for Silas Weatherby following recurrent near-falls in suite. Triggers BLOCK-HH-SAFETY (Mandatory Suite Architectural Safety & Fall Hazard Survey Required).
* **Response**: Referral accepted. Card lands in Lane 2 with safety blocker active.
* **Narration**: *"Sarah processes the physical therapy home health referral, which activates the environmental fall safety alert."*

### Step 17.2: Schedule Home Health PT Evaluation
* **Actor**: Sarah Jenkins
* **Stimulus**: Schedule visiting physical therapist for Suite 302.
* **Response**: Appointment confirmed. Card moves to Lane 4 (patient_scheduled).
* **Narration**: *"Schedules the in-suite physical therapy evaluation."*

### Step 17.3: Arrival & Dispatch
* **Actor**: Sarah Jenkins
* **Stimulus**: Dispatch therapist to Suite 302.
* **Response**: Card transitions to Lane 7 (ready_for_provider).
* **Narration**: *"Dispatches the physical therapist to the resident's suite."*

### Step 17.4: Conduct In-Suite Environmental & Mobility Evaluation
* **Actor**: Clinical PT Specialist / Elena Rostova, RN
* **Stimulus**: Open encounter. Complete Home Safety Grid: Living Room: 2 loose throw rugs identified (fall hazard); Bathroom: Shower lacks wall-mounted grab bars (critical transfer risk). Submit electronic Maintenance Work Order #WO-4412 for grab bar installation.
* **Response**: Work order dispatched to Touchmark Facilities. Findings linked to CPT G0151.
* **Narration**: *"The clinician assesses the living environment, identifies bathroom transfer risks, and dispatches a facility safety work order."*

### Step 17.5: Verify Maintenance Completion & Resolve Safety Blocker
* **Actor**: Elena Rostova, RN
* **Stimulus**: Inspect Suite 302 following maintenance completion. Confirm dual ADA grab bars installed in shower and throw rugs removed. Click Certify Suite Environmental Safety.
* **Response**: BLOCK-HH-SAFETY clears in database. Suite certified safe for independent mobility.
* **Narration**: *"The nurse verifies that grab bars have been installed and tripping hazards removed, resolving the safety alert."*

### Step 17.6: Sign Note & Stage Home Health PT Claim
* **Actor**: Elena Rostova, RN
* **Stimulus**: Sign clinical note with PIN and submit visit under code G0151.
* **Response**: Claim stages for episodic billing. Card moves to Lane 12 (completed).
* **Narration**: *"Signs the clinical safety note and releases the visit file to the billing stream."*

---

## Scenario TM-18: Home Health Episode Discharge with OASIS-E Lock & Final PDGM Claim Release
* **Resident Persona**: **Genevieve Beaumont** (Female, DOB: `1942-04-30`, Age 84, Suite 108)
* **Designated Proxy / Contact**: **Self**
* **Attending Provider**: **Elena Rostova, RN, BSN, COS-C (99000000-0000-0000-0004-000000000003)**
* **Lead Staff**: **Sarah Jenkins (Intake Coordinator)**
* **Scenario Goal**: Execute the formal discharge of an 8-week Home Health skilled nursing episode for a resident who achieved full independence following surgical knee replacement, triggering the OASIS-E Discharge Assessment Blocker (BLOCK-HH-DISCHARGE), completing all 98 CMS discharge assessment items (M0100 = 09), conducting medication reconciliation, verifying goal attainment, locking the episode dataset, and releasing the final PDGM balancing claim.
* **Why This Scenario is Unique**:
  1. **Comprehensive OASIS-E Discharge Instrument**: Tests completion and validation of the complex federal discharge dataset required for CMS Home Health Quality Reporting Program (HH QRP).
  1. **PDGM Final Claim Reconciliation**: Reconciles Request for Anticipated Payment (RAP) against final episodic billing lines.
  1. **Community Discharge Handoff**: Transitions the resident from home health to Touchmark Wellness for long-term independent fitness.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL (`claimsprocessing` / `claimsprocessing_int`):

```sql
DO $$
DECLARE
    v_pids UUID[];
    v_uids UUID[];
    v_eids UUID[];
BEGIN
    SELECT array_agg(id) INTO v_pids FROM patients WHERE first_name ILIKE '%Genevieve%' AND last_name ILIKE '%Beaumont%';
    SELECT array_agg(id) INTO v_uids FROM portal_users WHERE first_name ILIKE '%Genevieve%' AND last_name ILIKE '%Beaumont%';
    
    IF v_pids IS NOT NULL THEN
        SELECT array_agg(id) INTO v_eids FROM encounters WHERE patient_id = ANY(v_pids);
        IF v_eids IS NOT NULL THEN
            DELETE FROM encounter_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_versions WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_amendments WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_hpi WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_ros WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_diagnoses WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_charges WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_assessment_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM em_coding_history WHERE encounter_id = ANY(v_eids);
            DELETE FROM charge_review_queue WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_tasks WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_consent WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_photograph WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_treatment_line WHERE encounter_id = ANY(v_eids);
            DELETE FROM letter_executions WHERE encounter_id = ANY(v_eids);
            DELETE FROM order_dx_pointers WHERE encounter_id = ANY(v_eids);
            DELETE FROM review_attestations WHERE encounter_id = ANY(v_eids);
            DELETE FROM source_record_events WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_vitals WHERE encounter_id = ANY(v_eids);
        END IF;

        DELETE FROM appointments WHERE patient_id = ANY(v_pids);
        DELETE FROM appointment_waitlist WHERE patient_id = ANY(v_pids);
        DELETE FROM claims WHERE patient_id = ANY(v_pids);
        DELETE FROM authorizations WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_checks WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM erx_prescriptions WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_manual_cards WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_schedule_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_allergies WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_care_gap_records WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_demographics_log WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_implants WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_insurances WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_medications WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payment_method WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payments WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_problems WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_statements WHERE patient_id = ANY(v_pids);
        DELETE FROM payment_transaction WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_interpretation WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_report WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_review WHERE patient_id = ANY(v_pids);
        DELETE FROM resident_med_passes WHERE resident_id = ANY(v_pids);
        DELETE FROM resident_adl_logs WHERE resident_id = ANY(v_pids);
        DELETE FROM telephone_encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM acct_deferred_revenue_contracts WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_practices WHERE patient_id = ANY(v_pids);
        DELETE FROM portal_patient_relationships WHERE patient_id = ANY(v_pids);
        DELETE FROM encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM patients WHERE id = ANY(v_pids);
    END IF;

    IF v_uids IS NOT NULL THEN
        DELETE FROM portal_check_in_questionnaires WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_email_confirmations WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_kiosk_check_in_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_establishment_requests WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_relationships WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_quick_access_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_sessions WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_users WHERE id = ANY(v_uids);
    END IF;
END $$;
```

### Step 18.1: Schedule Final Discharge Visit & Blocker Trigger
* **Actor**: Sarah Jenkins
* **Stimulus**: Open Genevieve Beaumont active episode. Flag appointment as Discharge from Agency. Triggers BLOCK-HH-DISCHARGE (Mandatory OASIS-E Discharge Dataset Required).
* **Response**: Card advances to Lane 4 (patient_scheduled) with discharge blocker displayed.
* **Narration**: *"Sarah schedules the final discharge visit, which activates the statutory discharge dataset requirement."*

### Step 18.2: Dispatch Nurse to Suite 108
* **Actor**: Sarah Jenkins
* **Stimulus**: Dispatch Elena Rostova RN to Suite 108.
* **Response**: Card advances to Lane 7 (ready_for_provider).
* **Narration**: *"Dispatches the nurse to the resident's suite for final discharge evaluation."*

### Step 18.3: Conduct Comprehensive OASIS-E Discharge Assessment
* **Actor**: Elena Rostova, RN
* **Stimulus**: Open encounter. Complete OASIS-E Discharge items: M0100 = 09 (Discharge from Agency); M2410 = Patient discharged to private residence / senior living suite; M1800 ADL Scores: All improved to Independent (Level 0); M2005 = Zero medication discrepancies at discharge. Click Validate & Lock Dataset.
* **Response**: OASIS validation engine passes all logic checks. Cryptographic discharge hash generated. BLOCK-HH-DISCHARGE resolves.
* **Narration**: *"Elena completes the federal discharge assessment, documenting independent mobility and zero medication issues."*

### Step 18.4: Provide Discharge Summary & Wellness Continuum Transition
* **Actor**: Elena Rostova, RN
* **Stimulus**: Provide printed discharge summary to resident. Electronic referral sent to Touchmark Wellness for warm-water pool classes.
* **Response**: Discharge summary signed by resident. Continuum handoff confirmed.
* **Narration**: *"Provides the formal discharge summary and transfers the resident to the community wellness program."*

### Step 18.5: Sign Discharge Note & Release Final PDGM Claim
* **Actor**: Elena Rostova, RN / Sarah Jenkins (Biller)
* **Stimulus**: Sign clinical note with PIN. In Billing workstation, release final 30-day PDGM balancing claim to Medicare clearinghouse.
* **Response**: Home health episode formally locked and closed. Final claim status: TRANSMITTED. Card moves to Lane 12 (completed).
* **Narration**: *"The clinical file is sealed and the final Medicare claim is released, completing the home health episode lifecycle."*

---


# SECTION 4: TOUCHMARK WELLNESS & ACTIVE LIFE (`WELLNESS`)
### Practice ID: `99000000-0000-0000-0000-000000000040` | Care Model: Direct POS / Membership Fitness & Retail

---

## Scenario TM-19: Senior Longevity Assessment with Cardiac Clearance Blocker & POS Checkout
* **Resident Persona**: **Salvatore Moretti** (Male, DOB: `1944-02-18`, Age 82, Cottage 215)
* **Designated Proxy / Contact**: **Self**
* **Attending Provider**: **Alex Rivera, MS, CSCS (99000000-0000-0000-0004-000000000004)**
* **Lead Staff**: **Sarah Jenkins (Wellness Desk & POS Cashier)**
* **Scenario Goal**: Conduct a senior longevity functional fitness and warm-water aquatic mobility evaluation, triggering the Cardiovascular Medical Clearance Blocker (BLOCK-WL-CLEARANCE), uploading cardiologist clearance, executing functional fitness movement screening (97750), performing a warm-water pool session (97113), and executing direct Point-of-Sale credit card checkout with zero insurance claims.
* **Why This Scenario is Unique**:
  1. **Direct Cash-Pay & POS Order Entry (billsInsurance**: false): Demonstrates private-pay senior living wellness without insurance submission or clearinghouse interaction.
  1. **Exercise Contraindication Safety Blocker (BLOCK-WL-CLEARANCE)**: Enforces cardiac safety screening for seniors with pacemakers or cardiovascular history prior to vigorous exercise.
  1. **Point-of-Sale (POS) Integrated Terminal**: Tests credit card charging, room charge ledger posting, and digital receipt generation.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL (`claimsprocessing` / `claimsprocessing_int`):

```sql
DO $$
DECLARE
    v_pids UUID[];
    v_uids UUID[];
    v_eids UUID[];
BEGIN
    SELECT array_agg(id) INTO v_pids FROM patients WHERE first_name ILIKE '%Salvatore%' AND last_name ILIKE '%Moretti%';
    SELECT array_agg(id) INTO v_uids FROM portal_users WHERE first_name ILIKE '%Salvatore%' AND last_name ILIKE '%Moretti%';
    
    IF v_pids IS NOT NULL THEN
        SELECT array_agg(id) INTO v_eids FROM encounters WHERE patient_id = ANY(v_pids);
        IF v_eids IS NOT NULL THEN
            DELETE FROM encounter_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_versions WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_amendments WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_hpi WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_ros WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_diagnoses WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_charges WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_assessment_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM em_coding_history WHERE encounter_id = ANY(v_eids);
            DELETE FROM charge_review_queue WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_tasks WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_consent WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_photograph WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_treatment_line WHERE encounter_id = ANY(v_eids);
            DELETE FROM letter_executions WHERE encounter_id = ANY(v_eids);
            DELETE FROM order_dx_pointers WHERE encounter_id = ANY(v_eids);
            DELETE FROM review_attestations WHERE encounter_id = ANY(v_eids);
            DELETE FROM source_record_events WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_vitals WHERE encounter_id = ANY(v_eids);
        END IF;

        DELETE FROM appointments WHERE patient_id = ANY(v_pids);
        DELETE FROM appointment_waitlist WHERE patient_id = ANY(v_pids);
        DELETE FROM claims WHERE patient_id = ANY(v_pids);
        DELETE FROM authorizations WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_checks WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM erx_prescriptions WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_manual_cards WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_schedule_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_allergies WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_care_gap_records WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_demographics_log WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_implants WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_insurances WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_medications WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payment_method WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payments WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_problems WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_statements WHERE patient_id = ANY(v_pids);
        DELETE FROM payment_transaction WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_interpretation WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_report WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_review WHERE patient_id = ANY(v_pids);
        DELETE FROM resident_med_passes WHERE resident_id = ANY(v_pids);
        DELETE FROM resident_adl_logs WHERE resident_id = ANY(v_pids);
        DELETE FROM telephone_encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM acct_deferred_revenue_contracts WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_practices WHERE patient_id = ANY(v_pids);
        DELETE FROM portal_patient_relationships WHERE patient_id = ANY(v_pids);
        DELETE FROM encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM patients WHERE id = ANY(v_pids);
    END IF;

    IF v_uids IS NOT NULL THEN
        DELETE FROM portal_check_in_questionnaires WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_email_confirmations WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_kiosk_check_in_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_establishment_requests WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_relationships WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_quick_access_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_sessions WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_users WHERE id = ANY(v_uids);
    END IF;
END $$;
```

### Step 19.1: Member Wellness Enrollment Portal & Health Screening
* **Actor**: Salvatore Moretti
* **Stimulus**: Open browser to http://127.0.0.1:8080/portal/register.html?practiceId=99000000-0000-0000-0000-000000000040. Select Senior Longevity Assessment & Aquatic Training.
* **Response**: Wellness registration form displays Touchmark Wellness branding and health history questionnaire.
* **Narration**: *"Salvatore accesses the Touchmark Wellness portal to enroll in a personal fitness and warm-water conditioning program."*

### Step 19.2: Disclose Cardiac Pacemaker & Trigger Clearance Blocker
* **Actor**: Salvatore Moretti
* **Stimulus**: In Cardiovascular History, select Permanent Cardiac Pacemaker Implanted and History of Atrial Fibrillation. Click submit.
* **Response**: Wellness governance engine flags BLOCK-WL-CLEARANCE (Mandatory Physician Medical Clearance for Aquatic & Exercise Activities). Registration package transmits to Lane 2.
* **Narration**: *"Reporting a cardiac pacemaker automatically activates the clinical safety blocker requiring physician clearance before physical activity."*

### Step 19.3: Review Package & Attach Physician Clearance Document
* **Actor**: Sarah Jenkins (Wellness Desk)
* **Stimulus**: Select Salvatore Moretti card in Lane 2. Open Review drawer. Attach scanned clearance letter from Bend Memorial Cardiology dated within 30 days. Click Validate Clearance & Create Member Chart.
* **Response**: Document securely attaches to chart. Blocker resolves. Card advances to Lane 3 (appointment_needed).
* **Narration**: *"Sarah verifies the signed medical clearance from the cardiologist and creates the active wellness member file."*

### Step 19.4: Schedule Longevity Assessment & Warm-Water Pool Session
* **Actor**: Sarah Jenkins
* **Stimulus**: Open scheduling modal. Select Alex Rivera MS CSCS, appointment type Senior Longevity Assessment & Aquatic Session, and confirm slot.
* **Response**: Appointment booked. Card advances to Lane 4 (patient_scheduled).
* **Narration**: *"Sarah schedules the functional assessment and aquatic training session with the fitness director."*

### Step 19.5: Member Check-In & Transfer to Wellness Pavilion
* **Actor**: Sarah Jenkins / Salvatore Moretti
* **Stimulus**: On arrival, mark card arrived. Verify zero remaining blockers. Direct card to Hydrotherapy Pool & Fitness Studio.
* **Response**: Card transitions through Lane 6 to Lane 7 (ready_for_provider).
* **Narration**: *"Checks in the member and transfers the active session card to the wellness pavilion."*

### Step 19.6: Functional Movement Screen & Warm-Water Aquatic Training
* **Actor**: Alex Rivera, MS, CSCS
* **Stimulus**: Open encounter on tablet. Document Senior Functional Fitness Assessment (97750): 30-Second Chair Stand: 14 repetitions; 2-Minute Step Test: 78 steps; Chair Sit-and-Reach: +1.5 inches; Warm-Water Aquatic Conditioning (97113): 30 minutes of low-impact buoyancy gait training and shoulder range-of-motion.
* **Response**: System logs functional performance scores and generates personalized longevity training plan.
* **Narration**: *"Alex documents the baseline functional movement assessment and guides the warm-water mobility conditioning session."*

### Step 19.7: Encounter Finalization & Routing to POS Checkout
* **Actor**: Alex Rivera, MS, CSCS
* **Stimulus**: Sign session note with electronic PIN and click Send to POS Checkout.
* **Response**: Session note seals. Card advances to Lane 11 (ready_for_checkout).
* **Narration**: *"Signs the training summary and routes the member file to the front desk for payment processing."*

### Step 19.8: Point-of-Sale (POS) Payment & Receipt Generation
* **Actor**: Sarah Jenkins / Salvatore Moretti
* **Stimulus**: Open Checkout from card. Order items automatically load: Longevity Assessment (97750): $95.00; Aquatic Mobility Session (97113): $65.00; Total Due: $160.00. Select Payment Method: Credit Card (Stripe Terminal). Swipe card. Click Process Payment & Issue Receipt.
* **Response**: Network: POST /api/pos/transactions returns HTTP 200 OK (status: 'APPROVED'). Balance due updates to $0.00. Digital receipt emailed to resident. Card moves to Lane 12 (completed).
* **Narration**: *"Sarah processes the payment through the point-of-sale terminal, provides a digital receipt, and archives the completed visit."*

---

## Scenario TM-20: Group Tai Chi Class with Liability Waiver Blocker & Multi-Pass Redemption
* **Resident Persona**: **Bernadette Beaulieu** (Female, DOB: `1946-10-09`, Age 80, Cottage 308)
* **Designated Proxy / Contact**: **Self**
* **Attending Provider**: **Alex Rivera, MS, CSCS (99000000-0000-0000-0004-000000000004)**
* **Lead Staff**: **Sarah Jenkins (Front Desk)**
* **Scenario Goal**: Enroll in a specialized group balance class (Tai Chi for Fall Prevention S9451), triggering the Missing Activity Liability Waiver Blocker (BLOCK-WL-WAIVER), capturing an electronic waiver signature at the kiosk, checking in to the group class roster, and redeeming a prepaid 10-class punchcard package.
* **Why This Scenario is Unique**:
  1. **Group Class Roster Management**: Demonstrates scheduling and check-in for group wellness activities rather than 1-on-1 medical visits.
  1. **Facility Liability Safety Gate (BLOCK-WL-WAIVER)**: Enforces state recreation and facility liability waiver execution before entering class spaces.
  1. **Prepaid Package / Punchcard Redemption**: Shows automated decrementation of multi-session class passes with zero balance POS reconciliation.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL (`claimsprocessing` / `claimsprocessing_int`):

```sql
DO $$
DECLARE
    v_pids UUID[];
    v_uids UUID[];
    v_eids UUID[];
BEGIN
    SELECT array_agg(id) INTO v_pids FROM patients WHERE first_name ILIKE '%Bernadette%' AND last_name ILIKE '%Beaulieu%';
    SELECT array_agg(id) INTO v_uids FROM portal_users WHERE first_name ILIKE '%Bernadette%' AND last_name ILIKE '%Beaulieu%';
    
    IF v_pids IS NOT NULL THEN
        SELECT array_agg(id) INTO v_eids FROM encounters WHERE patient_id = ANY(v_pids);
        IF v_eids IS NOT NULL THEN
            DELETE FROM encounter_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_versions WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_amendments WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_hpi WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_ros WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_diagnoses WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_charges WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_assessment_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM em_coding_history WHERE encounter_id = ANY(v_eids);
            DELETE FROM charge_review_queue WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_tasks WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_consent WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_photograph WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_treatment_line WHERE encounter_id = ANY(v_eids);
            DELETE FROM letter_executions WHERE encounter_id = ANY(v_eids);
            DELETE FROM order_dx_pointers WHERE encounter_id = ANY(v_eids);
            DELETE FROM review_attestations WHERE encounter_id = ANY(v_eids);
            DELETE FROM source_record_events WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_vitals WHERE encounter_id = ANY(v_eids);
        END IF;

        DELETE FROM appointments WHERE patient_id = ANY(v_pids);
        DELETE FROM appointment_waitlist WHERE patient_id = ANY(v_pids);
        DELETE FROM claims WHERE patient_id = ANY(v_pids);
        DELETE FROM authorizations WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_checks WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM erx_prescriptions WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_manual_cards WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_schedule_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_allergies WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_care_gap_records WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_demographics_log WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_implants WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_insurances WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_medications WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payment_method WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payments WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_problems WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_statements WHERE patient_id = ANY(v_pids);
        DELETE FROM payment_transaction WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_interpretation WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_report WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_review WHERE patient_id = ANY(v_pids);
        DELETE FROM resident_med_passes WHERE resident_id = ANY(v_pids);
        DELETE FROM resident_adl_logs WHERE resident_id = ANY(v_pids);
        DELETE FROM telephone_encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM acct_deferred_revenue_contracts WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_practices WHERE patient_id = ANY(v_pids);
        DELETE FROM portal_patient_relationships WHERE patient_id = ANY(v_pids);
        DELETE FROM encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM patients WHERE id = ANY(v_pids);
    END IF;

    IF v_uids IS NOT NULL THEN
        DELETE FROM portal_check_in_questionnaires WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_email_confirmations WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_kiosk_check_in_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_establishment_requests WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_relationships WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_quick_access_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_sessions WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_users WHERE id = ANY(v_uids);
    END IF;
END $$;
```

### Step 20.1: Walk-Up Kiosk Registration & Blocker Trigger (BLOCK-WL-WAIVER)
* **Actor**: Bernadette Beaulieu
* **Stimulus**: At wellness pavilion iPad kiosk, tap Group Class Registration. Select Tai Chi for Balance & Fall Prevention (S9451). Enter name Bernadette Beaulieu.
* **Response**: Kiosk identifies that Bernadette's annual liability waiver has expired. Triggers BLOCK-WL-WAIVER (Mandatory Senior Activity Liability Release & Emergency Contact Waiver). Screen halts registration.
* **Narration**: *"Bernadette attempts to register for the group balance class, triggering an alert that her annual activity waiver requires renewal."*

### Step 20.2: Electronic Waiver Execution on Kiosk Tablet
* **Actor**: Bernadette Beaulieu
* **Stimulus**: Review Touchmark Fitness & Aquatic Liability Terms. Check acknowledgment box, provide emergency contact phone (541) 555-0299, and sign on touch screen with finger. Tap Submit Waiver.
* **Response**: Waiver document digitally stamped with SHA-256 signature hash. Blocker resolves immediately. Kiosk issues class check-in pass.
* **Narration**: *"Bernadette signs the digital activity waiver and emergency disclosure, clearing the safety alert and confirming her registration."*

### Step 20.3: Class Roster Check-In on Group Activity Board
* **Actor**: Alex Rivera, MS, CSCS
* **Stimulus**: In Group Activity workstation, open 10:00 AM Tai Chi Class Roster. Verify Bernadette Beaulieu appears with green checkmark.
* **Response**: Bernadette marked as attendee in database class roster. Work item updates in Lane 7 (ready_for_provider).
* **Narration**: *"Alex opens the class roster on the group wellness board, confirming attendance before starting the session."*

### Step 20.4: Group Exercise Instruction & Balance Practice
* **Actor**: Alex Rivera, MS, CSCS
* **Stimulus**: Conduct 45-minute group balance class focusing on postural alignment, weight-shifting, and dual-task fall prevention exercises.
* **Response**: Instructor logs class completion status in group training ledger.
* **Narration**: *"Alex leads the balance session, incorporating gentle weight-shifting and postural stability exercises."*

### Step 20.5: Multi-Pass Package Punchcard Redemption & POS Balance $0.00
* **Actor**: Sarah Jenkins (Front Desk)
* **Stimulus**: Open Checkout from group roster. System detects Bernadette holds an active Touchmark 10-Class Wellness Punchcard (7 passes remaining). Select Redeem Package Punch. Click Finalize Checkout.
* **Response**: Package balance decrements to 6 passes remaining. Session fee of $45.00 offset 100% by package discount (Total Due: $0.00). Transaction completes with approved package audit log. Card moves to Lane 12 (completed).
* **Narration**: *"Sarah redeems one credit from the member's prepaid class package, balancing the transaction to zero and finalizing the completed visit."*

---

## Scenario TM-21: Monthly Wellness Membership Auto-Renewal with Payment Decline Recovery Blocker
* **Resident Persona**: **Dominic Marchetti** (Male, DOB: `1943-11-05`, Age 82, Cottage 218)
* **Designated Proxy / Contact**: **Self**
* **Attending Provider**: **Alex Rivera, MS, CSCS (99000000-0000-0000-0004-000000000004)**
* **Lead Staff**: **Sarah Jenkins (Front Desk Cashier)**
* **Scenario Goal**: Process a recurring monthly wellness center membership renewal ($125.00/month) for an active cottage resident whose credit card on file expires, triggering the Membership Payment Delinquency Blocker (BLOCK-WL-PAYMENT), halting gym RFID keycard turnstile access, presenting the payment update modal, capturing a new replacement payment card, executing real-time Stripe charge recovery, and restoring automated access.
* **Why This Scenario is Unique**:
  1. **Automated Recurring Subscription Billing**: Demonstrates monthly recurring membership dues management distinct from per-session fees.
  1. **Physical Access Control Integration**: Connects subscription payment status to facility turnstile and pool RFID door lock credentials.
  1. **Dunning & Payment Recovery Workflow**: Shows self-service and staff-assisted payment method updates clearing real-time access blocks.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL (`claimsprocessing` / `claimsprocessing_int`):

```sql
DO $$
DECLARE
    v_pids UUID[];
    v_uids UUID[];
    v_eids UUID[];
BEGIN
    SELECT array_agg(id) INTO v_pids FROM patients WHERE first_name ILIKE '%Dominic%' AND last_name ILIKE '%Marchetti%';
    SELECT array_agg(id) INTO v_uids FROM portal_users WHERE first_name ILIKE '%Dominic%' AND last_name ILIKE '%Marchetti%';
    
    IF v_pids IS NOT NULL THEN
        SELECT array_agg(id) INTO v_eids FROM encounters WHERE patient_id = ANY(v_pids);
        IF v_eids IS NOT NULL THEN
            DELETE FROM encounter_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_versions WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_amendments WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_hpi WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_ros WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_diagnoses WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_charges WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_assessment_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM em_coding_history WHERE encounter_id = ANY(v_eids);
            DELETE FROM charge_review_queue WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_tasks WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_consent WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_photograph WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_treatment_line WHERE encounter_id = ANY(v_eids);
            DELETE FROM letter_executions WHERE encounter_id = ANY(v_eids);
            DELETE FROM order_dx_pointers WHERE encounter_id = ANY(v_eids);
            DELETE FROM review_attestations WHERE encounter_id = ANY(v_eids);
            DELETE FROM source_record_events WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_vitals WHERE encounter_id = ANY(v_eids);
        END IF;

        DELETE FROM appointments WHERE patient_id = ANY(v_pids);
        DELETE FROM appointment_waitlist WHERE patient_id = ANY(v_pids);
        DELETE FROM claims WHERE patient_id = ANY(v_pids);
        DELETE FROM authorizations WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_checks WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM erx_prescriptions WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_manual_cards WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_schedule_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_allergies WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_care_gap_records WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_demographics_log WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_implants WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_insurances WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_medications WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payment_method WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payments WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_problems WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_statements WHERE patient_id = ANY(v_pids);
        DELETE FROM payment_transaction WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_interpretation WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_report WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_review WHERE patient_id = ANY(v_pids);
        DELETE FROM resident_med_passes WHERE resident_id = ANY(v_pids);
        DELETE FROM resident_adl_logs WHERE resident_id = ANY(v_pids);
        DELETE FROM telephone_encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM acct_deferred_revenue_contracts WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_practices WHERE patient_id = ANY(v_pids);
        DELETE FROM portal_patient_relationships WHERE patient_id = ANY(v_pids);
        DELETE FROM encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM patients WHERE id = ANY(v_pids);
    END IF;

    IF v_uids IS NOT NULL THEN
        DELETE FROM portal_check_in_questionnaires WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_email_confirmations WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_kiosk_check_in_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_establishment_requests WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_relationships WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_quick_access_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_sessions WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_users WHERE id = ANY(v_uids);
    END IF;
END $$;
```

### Step 21.1: Monthly Subscription Billing Fails & RFID Access Halts
* **Actor**: Automated Billing Engine / Dominic Marchetti
* **Stimulus**: Automated recurring billing run processes Dominic Marchetti's monthly dues ($125.00). Card on file is expired (error: expired_card). System emits BLOCK-WL-PAYMENT. At the fitness pavilion turnstile, Dominic scans RFID fob.
* **Response**: Turnstile gate flashes red: Access Denied — Payment Required. Card appears in Lane 2 with BLOCK-WL-PAYMENT.
* **Narration**: *"When monthly membership billing encounters an expired card, the system flags the account and suspends facility turnstile access."*

### Step 21.2: Front-Desk Notification & Member Assistance
* **Actor**: Sarah Jenkins (Front Desk)
* **Stimulus**: Greet Dominic at front desk. Open member profile from Lane 2 card. Explain expired card alert.
* **Response**: Review drawer loads payment update interface.
* **Narration**: *"Sarah assists the resident at the reception desk, explaining the billing alert and opening the payment update screen."*

### Step 21.3: Update Credit Card & Execute Outstanding Payment
* **Actor**: Sarah Jenkins / Dominic Marchetti
* **Stimulus**: Insert new Visa card into Stripe chip terminal. Authorize recurring monthly agreement. Click Retry Payment & Restore Access.
* **Response**: Payment of $125.00 approved. Default payment method updated in vault. BLOCK-WL-PAYMENT completely resolves.
* **Narration**: *"Captures the replacement payment card through the terminal and processes the outstanding dues, clearing the payment alert."*

### Step 21.4: Instant RFID Keycard Reactivation
* **Actor**: Sarah Jenkins / Dominic Marchetti
* **Stimulus**: Dominic scans RFID fob at the fitness turnstile.
* **Response**: Turnstile indicator turns green. Gate unlocks. Member access audit log confirms successful entry.
* **Narration**: *"The turnstile immediately recognizes the cleared account status, granting access to the fitness center."*

### Step 21.5: Account Closure & Audit Archive
* **Actor**: Sarah Jenkins
* **Stimulus**: Finalize account review. Card advances to Lane 12 (completed).
* **Response**: Subscription active through next monthly billing cycle.
* **Narration**: *"Sarah closes the administrative review, archiving the resolved payment event in the operational registry."*

---

## Scenario TM-22: Parkinson's Movement Class Enrollment with Neurologist Clearance Blocker
* **Resident Persona**: **Lucinda Albright** (Female, DOB: `1946-08-16`, Age 80, Cottage 312)
* **Designated Proxy / Contact**: **Self**
* **Attending Provider**: **Alex Rivera, MS, CSCS (99000000-0000-0000-0004-000000000004)**
* **Lead Staff**: **Sarah Jenkins (Wellness Desk)**
* **Scenario Goal**: Enroll in a specialized non-contact senior boxing and motor-coordination class ("Rock Steady Movement" S9451) for Parkinson's disease management, triggering the Neurological Medical Clearance Blocker (BLOCK-WL-NEURO), attaching a movement disorder specialist authorization letter, conducting an initial motor-agility screen, and executing class attendance.
* **Why This Scenario is Unique**:
  1. **Specialized Neurological Movement Programming**: Demonstrates high-demand senior living programs tailored for neurodegenerative conditions.
  1. **Neurological Clinical Safety Gate (BLOCK-WL-NEURO)**: Ensures physician approval for agility and rotational training in seniors with resting tremors and postural instability.
  1. **Functional Motor Staging**: Logs baseline Hoehn & Yahr staging and dual-task reaction times.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL (`claimsprocessing` / `claimsprocessing_int`):

```sql
DO $$
DECLARE
    v_pids UUID[];
    v_uids UUID[];
    v_eids UUID[];
BEGIN
    SELECT array_agg(id) INTO v_pids FROM patients WHERE first_name ILIKE '%Lucinda%' AND last_name ILIKE '%Albright%';
    SELECT array_agg(id) INTO v_uids FROM portal_users WHERE first_name ILIKE '%Lucinda%' AND last_name ILIKE '%Albright%';
    
    IF v_pids IS NOT NULL THEN
        SELECT array_agg(id) INTO v_eids FROM encounters WHERE patient_id = ANY(v_pids);
        IF v_eids IS NOT NULL THEN
            DELETE FROM encounter_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_versions WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_amendments WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_hpi WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_ros WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_diagnoses WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_charges WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_assessment_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM em_coding_history WHERE encounter_id = ANY(v_eids);
            DELETE FROM charge_review_queue WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_tasks WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_consent WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_photograph WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_treatment_line WHERE encounter_id = ANY(v_eids);
            DELETE FROM letter_executions WHERE encounter_id = ANY(v_eids);
            DELETE FROM order_dx_pointers WHERE encounter_id = ANY(v_eids);
            DELETE FROM review_attestations WHERE encounter_id = ANY(v_eids);
            DELETE FROM source_record_events WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_vitals WHERE encounter_id = ANY(v_eids);
        END IF;

        DELETE FROM appointments WHERE patient_id = ANY(v_pids);
        DELETE FROM appointment_waitlist WHERE patient_id = ANY(v_pids);
        DELETE FROM claims WHERE patient_id = ANY(v_pids);
        DELETE FROM authorizations WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_checks WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM erx_prescriptions WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_manual_cards WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_schedule_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_allergies WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_care_gap_records WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_demographics_log WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_implants WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_insurances WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_medications WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payment_method WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payments WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_problems WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_statements WHERE patient_id = ANY(v_pids);
        DELETE FROM payment_transaction WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_interpretation WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_report WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_review WHERE patient_id = ANY(v_pids);
        DELETE FROM resident_med_passes WHERE resident_id = ANY(v_pids);
        DELETE FROM resident_adl_logs WHERE resident_id = ANY(v_pids);
        DELETE FROM telephone_encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM acct_deferred_revenue_contracts WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_practices WHERE patient_id = ANY(v_pids);
        DELETE FROM portal_patient_relationships WHERE patient_id = ANY(v_pids);
        DELETE FROM encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM patients WHERE id = ANY(v_pids);
    END IF;

    IF v_uids IS NOT NULL THEN
        DELETE FROM portal_check_in_questionnaires WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_email_confirmations WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_kiosk_check_in_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_establishment_requests WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_relationships WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_quick_access_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_sessions WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_users WHERE id = ANY(v_uids);
    END IF;
END $$;
```

### Step 22.1: Registration for Parkinson's Movement Class
* **Actor**: Lucinda Albright
* **Stimulus**: Submit online registration for Rock Steady Boxing & Parkinson's Movement Class. Disclose diagnosis of Parkinson's Disease (Hoehn & Yahr Stage II).
* **Response**: System triggers BLOCK-WL-NEURO (Neurologist Clinical Clearance Required for High-Agility Parkinson's Program). Card lands in Lane 2.
* **Narration**: *"Lucinda registers for the specialized Parkinson's class, prompting an alert for neurologist clinical clearance."*

### Step 22.2: Review & Verify Neurologist Clearance Document
* **Actor**: Sarah Jenkins
* **Stimulus**: In Lane 2 review drawer, upload signed clearance letter from St. Charles Neurology approving non-contact boxing and balance exercises. Click Clear Neuro Blocker.
* **Response**: Medical clearance securely stored. BLOCK-WL-NEURO resolves. Card moves to Lane 3 (appointment_needed).
* **Narration**: *"Sarah verifies the medical clearance from the resident's neurologist, resolving the specialized activity blocker."*

### Step 22.3: Schedule Intake Assessment & Movement Session
* **Actor**: Sarah Jenkins
* **Stimulus**: Book Parkinson's Movement Session with Alex Rivera MS CSCS.
* **Response**: Appointment saved on calendar. Card advances to Lane 4 (patient_scheduled).
* **Narration**: *"Schedules the individualized motor agility assessment with the fitness director."*

### Step 22.4: Arrival & Pavilion Transfer
* **Actor**: Sarah Jenkins / Lucinda Albright
* **Stimulus**: Mark arrived on card. Direct member to Boxing Studio.
* **Response**: Card advances through Lane 6 to Lane 7 (ready_for_provider).
* **Narration**: *"Checks in the member and transfers the active session card to the movement studio."*

### Step 22.5: Motor Agility Training & Dual-Task Drills
* **Actor**: Alex Rivera, MS, CSCS
* **Stimulus**: Conduct 45-minute training session incorporating speed bag rhythm, heavy bag target combinations, footwork ladder drills, and voice projection exercises. Document motor baseline.
* **Response**: Session notes complete. Exercise tolerance: Excellent.
* **Narration**: *"Alex conducts the specialized boxing and motor-coordination session, documenting agility and movement quality."*

### Step 22.6: Checkout & Class Package Redemption
* **Actor**: Sarah Jenkins
* **Stimulus**: Open Checkout from card. Redeem 1 credit from active Parkinson's Program pass. Balance: $0.00. Finalize checkout.
* **Response**: Card transitions to Lane 12 (completed).
* **Narration**: *"Sarah processes the class credit redemption, concluding the session documentation in the audit log."*

---

## Scenario TM-23: Retail Nutrition Store Purchase with Apartment Room Ledger Posting
* **Resident Persona**: **Ignacio Vasquez** (Male, DOB: `1945-05-20`, Age 81, Cottage 104)
* **Designated Proxy / Contact**: **Self**
* **Attending Provider**: **Sarah Jenkins (Wellness Cashier & Retail Coordinator)**
* **Lead Staff**: **Sarah Jenkins**
* **Scenario Goal**: Execute a walk-in retail Point-of-Sale (POS) transaction at the Touchmark Wellness Pro Shop for nutritional supplements and an orthopedic knee compression sleeve ($78.50), triggering the Room Charge Financial Authorization Blocker (BLOCK-WL-ROOMCHARGE), verifying resident apartment charging privileges, capturing the resident signature on the digital register, and posting the balance directly to the monthly resident apartment ledger.
* **Why This Scenario is Unique**:
  1. **Retail Pro Shop POS Order Entry**: Demonstrates non-clinical retail merchandise sales (supplements, joint braces, apparel) within the healthcare platform.
  1. **Apartment Room Charge Ledger Integration**: Connects wellness POS directly to the resident's central living facility monthly statement.
  1. **Resident Credit Limit Governance (BLOCK-WL-ROOMCHARGE)**: Enforces monthly charging authorization thresholds before posting charges to senior apartments.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL (`claimsprocessing` / `claimsprocessing_int`):

```sql
DO $$
DECLARE
    v_pids UUID[];
    v_uids UUID[];
    v_eids UUID[];
BEGIN
    SELECT array_agg(id) INTO v_pids FROM patients WHERE first_name ILIKE '%Ignacio%' AND last_name ILIKE '%Vasquez%';
    SELECT array_agg(id) INTO v_uids FROM portal_users WHERE first_name ILIKE '%Ignacio%' AND last_name ILIKE '%Vasquez%';
    
    IF v_pids IS NOT NULL THEN
        SELECT array_agg(id) INTO v_eids FROM encounters WHERE patient_id = ANY(v_pids);
        IF v_eids IS NOT NULL THEN
            DELETE FROM encounter_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_versions WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_amendments WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_hpi WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_ros WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_diagnoses WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_charges WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_assessment_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM em_coding_history WHERE encounter_id = ANY(v_eids);
            DELETE FROM charge_review_queue WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_tasks WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_consent WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_photograph WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_treatment_line WHERE encounter_id = ANY(v_eids);
            DELETE FROM letter_executions WHERE encounter_id = ANY(v_eids);
            DELETE FROM order_dx_pointers WHERE encounter_id = ANY(v_eids);
            DELETE FROM review_attestations WHERE encounter_id = ANY(v_eids);
            DELETE FROM source_record_events WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_vitals WHERE encounter_id = ANY(v_eids);
        END IF;

        DELETE FROM appointments WHERE patient_id = ANY(v_pids);
        DELETE FROM appointment_waitlist WHERE patient_id = ANY(v_pids);
        DELETE FROM claims WHERE patient_id = ANY(v_pids);
        DELETE FROM authorizations WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_checks WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM erx_prescriptions WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_manual_cards WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_schedule_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_allergies WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_care_gap_records WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_demographics_log WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_implants WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_insurances WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_medications WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payment_method WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payments WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_problems WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_statements WHERE patient_id = ANY(v_pids);
        DELETE FROM payment_transaction WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_interpretation WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_report WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_review WHERE patient_id = ANY(v_pids);
        DELETE FROM resident_med_passes WHERE resident_id = ANY(v_pids);
        DELETE FROM resident_adl_logs WHERE resident_id = ANY(v_pids);
        DELETE FROM telephone_encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM acct_deferred_revenue_contracts WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_practices WHERE patient_id = ANY(v_pids);
        DELETE FROM portal_patient_relationships WHERE patient_id = ANY(v_pids);
        DELETE FROM encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM patients WHERE id = ANY(v_pids);
    END IF;

    IF v_uids IS NOT NULL THEN
        DELETE FROM portal_check_in_questionnaires WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_email_confirmations WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_kiosk_check_in_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_establishment_requests WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_relationships WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_quick_access_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_sessions WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_users WHERE id = ANY(v_uids);
    END IF;
END $$;
```

### Step 23.1: POS Order Entry at Wellness Pro Shop
* **Actor**: Sarah Jenkins (Cashier) / Ignacio Vasquez
* **Stimulus**: Open POS Order Entry workstation at http://127.0.0.1:8080/ui/pos.html?practiceId=99000000-0000-0000-0000-000000000040. Scan barcode for Joint Support Glucosamine/Chondroitin ($32.50) and Orthopedic Knee Sleeve ($46.00). Total: $78.50. Select Resident: Ignacio Vasquez (Cottage 104).
* **Response**: Cart calculates items. Subtotal: $78.50. Tax: $0.00 (Oregon). Payment option Charge to Room selected.
* **Narration**: *"Sarah scans the wellness items at the pro shop register and links the purchase to Ignacio Vasquez in Cottage 104."*

### Step 23.2: Trigger Room Charge Verification Blocker (BLOCK-WL-ROOMCHARGE)
* **Actor**: Sarah Jenkins
* **Stimulus**: Click Charge to Resident Account.
* **Response**: System evaluates resident billing profile. Triggers BLOCK-WL-ROOMCHARGE (First-Time Retail Charge Authorization Required). Modal requests resident digital signature.
* **Narration**: *"Selecting room charge triggers a governance confirmation ensuring the resident authorizes facility ledger deductions."*

### Step 23.3: Resident Signature & Blocker Resolution
* **Actor**: Ignacio Vasquez / Sarah Jenkins
* **Stimulus**: Ignacio reviews purchase summary on customer-facing tablet and signs with stylus. Sarah clicks Authorize Ledger Charge.
* **Response**: Cryptographic signature stored. BLOCK-WL-ROOMCHARGE clears. Transaction status: APPROVED.
* **Narration**: *"Ignacio signs the digital authorization slip on the register tablet, approving the room ledger charge."*

### Step 23.4: Post to Central Apartment Ledger & Print Receipt
* **Actor**: Sarah Jenkins
* **Stimulus**: Click Finalize Sale & Issue Receipt.
* **Response**: Network posts transaction to accounting API: POST /api/pos/transactions. Balance of $78.50 added to Cottage 104 monthly statement. Thermal receipt printed.
* **Narration**: *"The system posts the charge to the resident's monthly living statement and issues a physical receipt."*

### Step 23.5: Audit Trail Confirmation
* **Actor**: Sarah Jenkins
* **Stimulus**: View completed sale in POS sales journal.
* **Response**: Sale registered in daily accounting closing report. Work item archived in Lane 12 (completed).
* **Narration**: *"Sarah confirms the retail transaction in the daily register journal, concluding the sale."*

---

## Scenario TM-24: Resident Guest Day Pass with Minor Pool Safety & Liability Waiver Blocker
* **Resident Persona**: **Estelle Broussard** (Female, DOB: `1947-01-12`, Age 79, Cottage 206)
* **Designated Proxy / Contact**: **Self (Hosting Guest: Chloe Broussard, Age 11, Granddaughter)**
* **Attending Provider**: **Alex Rivera, MS, CSCS (99000000-0000-0000-0004-000000000004)**
* **Lead Staff**: **Sarah Jenkins (Wellness Desk)**
* **Scenario Goal**: Process a resident guest day pass for an independent cottage resident hosting her 11-year-old visiting granddaughter (Chloe Broussard) for swimming pool access, triggering the Minor Guest Aquatic Safety Waiver Blocker (BLOCK-WL-GUEST), capturing parental legal guardian electronic consent, collecting the $15.00 guest fee, issuing a junior visitor wristband, and logging facility access.
* **Why This Scenario is Unique**:
  1. **Senior Living Resident Guest & Family Policy**: Demonstrates facility guest pass management where non-resident visitors utilize community amenities.
  1. **Minor Aquatic Safety Gate (BLOCK-WL-GUEST)**: Enforces state public pool regulations requiring legal guardian supervision and liability waivers for minors under 14.
  1. **Temporary Guest RFID Credentialing**: Issues temporary day-pass wristbands synchronized with front-desk surveillance.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL (`claimsprocessing` / `claimsprocessing_int`):

```sql
DO $$
DECLARE
    v_pids UUID[];
    v_uids UUID[];
    v_eids UUID[];
BEGIN
    SELECT array_agg(id) INTO v_pids FROM patients WHERE first_name ILIKE '%Estelle%' AND last_name ILIKE '%Broussard%';
    SELECT array_agg(id) INTO v_uids FROM portal_users WHERE first_name ILIKE '%Estelle%' AND last_name ILIKE '%Broussard%';
    
    IF v_pids IS NOT NULL THEN
        SELECT array_agg(id) INTO v_eids FROM encounters WHERE patient_id = ANY(v_pids);
        IF v_eids IS NOT NULL THEN
            DELETE FROM encounter_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_versions WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_note_amendments WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_hpi WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_ros WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_diagnoses WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_charges WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_assessment_notes WHERE encounter_id = ANY(v_eids);
            DELETE FROM em_coding_history WHERE encounter_id = ANY(v_eids);
            DELETE FROM charge_review_queue WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_tasks WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_consent WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_photograph WHERE encounter_id = ANY(v_eids);
            DELETE FROM clinical_treatment_line WHERE encounter_id = ANY(v_eids);
            DELETE FROM letter_executions WHERE encounter_id = ANY(v_eids);
            DELETE FROM order_dx_pointers WHERE encounter_id = ANY(v_eids);
            DELETE FROM review_attestations WHERE encounter_id = ANY(v_eids);
            DELETE FROM source_record_events WHERE encounter_id = ANY(v_eids);
            DELETE FROM encounter_vitals WHERE encounter_id = ANY(v_eids);
        END IF;

        DELETE FROM appointments WHERE patient_id = ANY(v_pids);
        DELETE FROM appointment_waitlist WHERE patient_id = ANY(v_pids);
        DELETE FROM claims WHERE patient_id = ANY(v_pids);
        DELETE FROM authorizations WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_checks WHERE patient_id = ANY(v_pids);
        DELETE FROM eligibility_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM erx_prescriptions WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_manual_cards WHERE patient_id = ANY(v_pids);
        DELETE FROM kanban_schedule_requests WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_allergies WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_care_gap_records WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_demographics_log WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_implants WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_insurances WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_medications WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payment_method WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_payments WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_problems WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_statements WHERE patient_id = ANY(v_pids);
        DELETE FROM payment_transaction WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_interpretation WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_report WHERE patient_id = ANY(v_pids);
        DELETE FROM pmp_review WHERE patient_id = ANY(v_pids);
        DELETE FROM resident_med_passes WHERE resident_id = ANY(v_pids);
        DELETE FROM resident_adl_logs WHERE resident_id = ANY(v_pids);
        DELETE FROM telephone_encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM acct_deferred_revenue_contracts WHERE patient_id = ANY(v_pids);
        DELETE FROM patient_practices WHERE patient_id = ANY(v_pids);
        DELETE FROM portal_patient_relationships WHERE patient_id = ANY(v_pids);
        DELETE FROM encounters WHERE patient_id = ANY(v_pids);
        DELETE FROM patients WHERE id = ANY(v_pids);
    END IF;

    IF v_uids IS NOT NULL THEN
        DELETE FROM portal_check_in_questionnaires WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_email_confirmations WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_kiosk_check_in_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_establishment_requests WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_relationships WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_quick_access_codes WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_sessions WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_users WHERE id = ANY(v_uids);
    END IF;
END $$;
```

### Step 24.1: Guest Pass Registration at Wellness Reception
* **Actor**: Sarah Jenkins / Estelle Broussard
* **Stimulus**: At front desk, select Guest Day Pass. Host Resident: Estelle Broussard (Cottage 206). Guest Name: Chloe Broussard (Age 11, Granddaughter).
* **Response**: System detects guest is a minor (< 18 years). Emits BLOCK-WL-GUEST (Minor Aquatic Safety Agreement & Guardian Liability Waiver Required).
* **Narration**: *"Sarah registers the visiting guest, prompting an immediate safety blocker for minor pool access and parental consent."*

### Step 24.2: Guardian Liability Waiver Execution
* **Actor**: Estelle Broussard (Acting Guardian) / Sarah Jenkins
* **Stimulus**: Present Touchmark Youth Aquatic Safety Disclosure. Verify adult supervision agreement (adult in water at all times). Estelle signs as designated guardian. Click Approve Guest Waiver.
* **Response**: Waiver digitally logged. BLOCK-WL-GUEST clears in database.
* **Narration**: *"Estelle signs the youth aquatic safety disclosure and supervision agreement, resolving the minor safety alert."*

### Step 24.3: Collect Guest Fee & Issue Junior Visitor Band
* **Actor**: Sarah Jenkins / Estelle Broussard
* **Stimulus**: Charge $15.00 Guest Pass fee to Cottage 206 room ledger. Issue color-coded junior visitor wristband.
* **Response**: Fee posted to room account ($15.00). Guest pass created with 1-day expiration.
* **Narration**: *"Sarah charges the guest pass to the resident account and issues a temporary swimming wristband."*

### Step 24.4: Pool Entry Check-In with Lifeguard / Aquatic Director
* **Actor**: Alex Rivera, MS, CSCS
* **Stimulus**: At hydrotherapy pool entrance, verify junior wristband and host adult presence. Log pool check-in on deck tablet.
* **Response**: Guest check-in registered in aquatic occupancy tracker.
* **Narration**: *"The aquatic director verifies the wristband at the pool entrance, logging pool deck admission."*

### Step 24.5: Guest Pass Closure & Archival
* **Actor**: Sarah Jenkins
* **Stimulus**: Complete guest workflow in front-desk workstation. Card advances to Lane 12 (completed).
* **Response**: Guest pass archived. Daily facility visitor census updated.
* **Narration**: *"Sarah closes the guest pass workflow, archiving the completed visit in the community operations registry."*

---

# SECTION 5: AUDIT TRAIL, DATA CONTRACT & REVISION SEAL

```json
{
  "specification": "PracticeForceOneTouchmark24.md",
  "revision": "10/11/2026",
  "enterprise": "Touchmark Senior Living Communities",
  "organizationId": "99000000-0000-0000-0000-000000000001",
  "totalScenarios": 24,
  "practicesCovered": [
    {
      "code": "AL_CARE",
      "id": "99000000-0000-0000-0000-000000000010",
      "name": "Touchmark Assisted Living & Care",
      "billingModel": "cash_care_plan",
      "billsInsurance": false,
      "scenarios": ["TM-01", "TM-02", "TM-03", "TM-04", "TM-05", "TM-06"],
      "blockersTested": ["BLOCK-AL-ELOPE", "BLOCK-AL-FALL", "BLOCK-AL-POLST", "BLOCK-AL-TB", "BLOCK-AL-CONTROLLED", "BLOCK-AL-RESPITE"]
    },
    {
      "code": "PT_REHAB",
      "id": "99000000-0000-0000-0000-000000000020",
      "name": "Touchmark Outpatient Rehab & Therapy",
      "billingModel": "insurance_claims",
      "billsInsurance": true,
      "scenarios": ["TM-07", "TM-08", "TM-09", "TM-10", "TM-11", "TM-12"],
      "blockersTested": ["BLOCK-PT-AUTH", "BLOCK-OT-KX", "BLOCK-ST-ORDER", "BLOCK-PT-CERT", "BLOCK-PT-ABN", "BLOCK-PT-DISCHARGE"]
    },
    {
      "code": "HOME_HLTH",
      "id": "99000000-0000-0000-0000-000000000030",
      "name": "Touchmark Home Health",
      "billingModel": "insurance_claims",
      "billsInsurance": true,
      "scenarios": ["TM-13", "TM-14", "TM-15", "TM-16", "TM-17", "TM-18"],
      "blockersTested": ["BLOCK-HH-HOMEBOUND", "BLOCK-HH-MEDREC", "BLOCK-HH-ROC48", "BLOCK-HH-485SIGN", "BLOCK-HH-SAFETY", "BLOCK-HH-DISCHARGE"]
    },
    {
      "code": "WELLNESS",
      "id": "99000000-0000-0000-0000-000000000040",
      "name": "Touchmark Wellness & Active Life",
      "billingModel": "direct_pos_membership",
      "billsInsurance": false,
      "scenarios": ["TM-19", "TM-20", "TM-21", "TM-22", "TM-23", "TM-24"],
      "blockersTested": ["BLOCK-WL-CLEARANCE", "BLOCK-WL-WAIVER", "BLOCK-WL-PAYMENT", "BLOCK-WL-NEURO", "BLOCK-WL-ROOMCHARGE", "BLOCK-WL-GUEST"]
    }
  ],
  "governanceCompliance": {
    "zeroBannedWordsEnforced": true,
    "neutralActionNarrationEnforced": true,
    "noSchedulingPauseEnforced": true,
    "lane5QuarantineEnforced": true,
    "preFlightDatabaseCleanupEnforced": true,
    "zeroPatientCollisionVerified": true
  }
}
```
