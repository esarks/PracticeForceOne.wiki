# PracticeForceOne® Master Clinical & Operational Journey Suite: Touchmark Senior Living Communities
## Complete Atomic Stimulus-Response Specification across All 4 Healthcare & Living Practices (`PracticeForceOneTouchmark08.md`)

> **Governing Standards**: PracticeForceOne Clinical Architecture, AgentDLP & AgentCF  
> **Master Document ID**: `PracticeForceOneTouchmark08.md`  
> **Scenario Count**: **8 Unique Atomic Clinical & Operational Scenarios (`TM-01` through `TM-08`)**  
> **Target Enterprise**: **Touchmark Senior Living Communities** (`org_id: 99000000-0000-0000-0000-000000000001`, Bend, OR)  
> **Target Date**: **Sunday, October 11, 2026** (Revision 10/11/2026 Contiguous Schedule)  
> **Document Purpose**: Atomic, click-by-click stimulus-response specification for end-to-end automated regression harnesses, interactive walkthroughs, and Muse video synthesis. Every user interaction is documented as an isolated Stimulus-Response pair with exact DOM selectors, API payloads, system state transitions, and voiceover cues.
> **Database Reset Safety**: Every scenario contains an explicit **Stage 0** cascaded SQL purge block. The 8 resident personas are verified to have zero preexisting collisions in both DEV (`claimsprocessing`) and INT (`claimsprocessing_int`).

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
   * All 8 test personas are distinct from permanently seeded production residents and previous demo suites.
   * Before executing or rerunning any scenario, execute its Stage 0 SQL script to cascade-delete all prior encounter, appointment, claim, and portal data.
6. **Multi-Repository Synchronization**:
   * Keep this specification synchronized identically across:
     - Root repository: `PracticeForceOneTouchmark08.md`
     - Training portal distribution: `jac2024/app/com/claimsprocessing/business/marketing-site/training/PracticeForceOneTouchmark08.md`
     - GitHub Wiki: `PracticeForceOne.wiki/PracticeForceOneTouchmark08.md` (and `PracticeForceOneTouchmark8.md`)
     - ArchitectsCompanion Wiki: `ArchitectsCompanion.wiki/PracticeForceOneTouchmark08.md`

---

## Master Practice & Scenario Distribution Index

| Practice Name | Practice ID | Code | Model & Blueprint | Scenario ID & Resident | Unique Clinical Focus & Blocker Tested |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Touchmark Assisted Living & Care** | `99000000-0000-0000-0000-000000000010` | `AL_CARE` | Cash/Care Plan (`billsInsurance: false`) · `OasisBaseline` + `@pfo/pack-senior-living-poa` | **TM-01** · Constance Holloway | Memory Care Admission, Wandering/Elopement Risk (`BLOCK-AL-ELOPE`) & eMAR 4-Pass Review |
| **Touchmark Assisted Living & Care** | `99000000-0000-0000-0000-000000000010` | `AL_CARE` | Cash/Care Plan (`billsInsurance: false`) · `OasisBaseline` + `@pfo/pack-senior-living-poa` | **TM-02** · Franklin Fairchild | Acuity Tier 3 Escalation, Fall Risk Assessment (`BLOCK-AL-FALL`) & Oregon DHS ADL Matrix |
| **Touchmark Outpatient Rehab & Therapy** | `99000000-0000-0000-0000-000000000020` | `PT_REHAB` | Insurance Claims (`billsInsurance: true`) · `@pfo/tree-medical-primary` + `@pfo/pack-therapy-8min-rule` | **TM-03** · Adelaide Montgomery | PT Initial Evaluation, Insurance Pre-Auth Blocker (`BLOCK-PT-AUTH`) & Berg/TUG Baseline |
| **Touchmark Outpatient Rehab & Therapy** | `99000000-0000-0000-0000-000000000020` | `PT_REHAB` | Insurance Claims (`billsInsurance: true`) · `@pfo/tree-medical-primary` + `@pfo/pack-therapy-8min-rule` | **TM-04** · Theodore Kensington | OT Stroke Recovery, CMS 8-Minute Rule Allocation & Medicare Therapy Cap KX Blocker (`BLOCK-OT-KX`) |
| **Touchmark Home Health** | `99000000-0000-0000-0000-000000000030` | `HOME_HLTH` | Insurance Claims (`billsInsurance: true`) · `@pfo/tree-medical-primary` + `@pfo/pack-home-health-oasis` | **TM-05** · Miriam Davenport | Home Health Start of Care (SOC), OASIS-E & Homebound Physician Certification Blocker (`BLOCK-HH-HOMEBOUND`) |
| **Touchmark Home Health** | `99000000-0000-0000-0000-000000000030` | `HOME_HLTH` | Insurance Claims (`billsInsurance: true`) · `@pfo/tree-medical-primary` + `@pfo/pack-home-health-oasis` | **TM-06** · Garrison Prescott | Skilled Nursing Wound Care Protocol, Staging & Medication Reconciliation Blocker (`BLOCK-HH-MEDREC`) |
| **Touchmark Wellness & Active Life** | `99000000-0000-0000-0000-000000000040` | `WELLNESS` | Direct POS / Membership (`billsInsurance: false`) · `OasisBaseline` + `@pfo/pack-cashpay-pos` | **TM-07** · Salvatore Moretti | Senior Longevity Functional Fitness & Cardiac Medical Clearance Blocker (`BLOCK-WL-CLEARANCE`) |
| **Touchmark Wellness & Active Life** | `99000000-0000-0000-0000-000000000040` | `WELLNESS` | Direct POS / Membership (`billsInsurance: false`) · `OasisBaseline` + `@pfo/pack-cashpay-pos` | **TM-08** · Bernadette Beaulieu | Group Tai Chi Fall Prevention Class, Liability Waiver Blocker (`BLOCK-WL-WAIVER`) & Multi-Pass Redemption |

---

# SECTION 1: TOUCHMARK ASSISTED LIVING & CARE (`AL_CARE`)
### Practice ID: `99000000-0000-0000-0000-000000000010` | Care Model: Senior Assisted Living & Memory Care

---

## Scenario TM-01: Memory Care Admission with Wandering/Elopement Blocker & eMAR Review
* **Resident Persona**: **Constance Holloway** (Female, DOB: `1943-04-14`, Age 83, Magnolia Suite 22)
* **Designated Proxy / POA**: **Richard Holloway** (Son & Legal Healthcare Representative)
* **Attending Provider**: **Dr. Rebecca Lin, MD, CMD** (`99000000-0000-0000-0004-000000000005`)
* **Lead Charge Nurse**: **Sarah Jenkins, RN, BSN** (`99000000-0000-0000-0004-000000000002`)
* **Scenario Goal**: Execute an end-to-end memory care admission workflow starting from designated POA digital intake, triggering the mandatory **Memory Care Wandering & Elopement Risk Blocker (`BLOCK-AL-ELOPE`)**, quarantining the card upon arrival, clearing the blocker through nurse verification, conducting an in-suite memory care cognitive evaluation (`99483`) with 4-pass eMAR review, and completing monthly care plan billing.
* **Why This Scenario is Unique**:
  1. **Designated Legal Proxy Workflow**: Demonstrates family member proxy registration on behalf of a resident with severe cognitive impairment.
  2. **Statutory Safety Blocker (`BLOCK-AL-ELOPE`)**: Proves safety gating that prevents resident suite rooming until wander-guard bracelet and perimeter sensor enrollment are clinically certified.
  3. **Senior Living eMAR & Care Plan Integration**: Illustrates medication administration schedule review and non-insurance facility care plan billing.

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
    SELECT array_agg(id) INTO v_uids FROM portal_users WHERE (first_name ILIKE '%Constance%' OR first_name ILIKE '%Richard%') AND last_name ILIKE '%Holloway%';
    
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
* **Stimulus**: Open browser to `http://127.0.0.1:8080/portal/register.html?practiceId=99000000-0000-0000-0000-000000000010`
* **Response**: Portal loads Touchmark Assisted Living & Care branding, displaying resident admission options and button `#btnStartRegistration`.
* **Narration**: *"Richard Holloway opens the Touchmark Assisted Living portal to complete the memory care admission intake for his mother."*

### Step 1.2: Enter Resident Demographics & Unit Assignment
* **Actor**: Richard Holloway
* **Stimulus**: Enter resident name `Constance Holloway`, DOB `1943-04-14`, Unit `Magnolia Suite 22`, and proxy relationship `Son / Healthcare POA` into the intake wizard.
* **Response**: System validates senior living admission fields, calculates age (83 years), and flags memory care unit designation.
* **Narration**: *"He provides personal demographic details, designated suite information, and power of attorney contact information."*

### Step 1.3: Trigger Memory Care Wandering Blocker (`BLOCK-AL-ELOPE`)
* **Actor**: Richard Holloway
* **Stimulus**: In Cognitive & Behavioral History, select `Diagnosed Alzheimer's Disease with Active Exit Seeking / Wandering History`.
* **Response**: Form triggers statutory alert **`BLOCK-AL-ELOPE` (Mandatory Elopement Risk & Wander-Guard Protocol Required)**. Badge `⚠ Safety Blocker Flagged` displays in telemetry.
* **Narration**: *"Richard discloses his mother's history of wandering, prompting the clinical governance engine to establish an elopement safety blocker."*

### Step 1.4: POA Electronic Signature & Legal Attestation
* **Actor**: Richard Holloway
* **Stimulus**: Check admission agreement, advance directive (DNR) acknowledgment, and type `Richard Holloway (POA)` into `#cf_consents_signer` and click submit.
* **Response**: Cryptographic consent hash generated. Network sends `POST /api/portal/auth/register` returning HTTP 201 Created.
* **Narration**: *"Signs the admission agreement and legal authorizations on behalf of the resident, submitting the file to the clinic control tower."*

### Step 1.5: Front-Desk Card Routing to Lane 2 (Registration Review)
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Open Kanban board at `http://127.0.0.1:8080/ui/kanban.html?practiceId=99000000-0000-0000-0000-000000000010`.
* **Response**: Constance Holloway's card appears in Lane 2 (`review_registration`) bearing the `BLOCK-AL-ELOPE` alert chip.
* **Narration**: *"Sarah views the incoming memory care admission card in registration review."*

### Step 1.6: Review Admission File & Preserve Blocker
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Click Constance Holloway's card in Lane 2, open review drawer, inspect POA documents, and click `#btnCreatePatientChart`.
* **Response**: Unified senior living resident chart created. The `BLOCK-AL-ELOPE` blocker is strictly preserved. Card advances to Lane 3 (`appointment_needed`).
* **Narration**: *"Sarah verifies the legal power of attorney documents and creates the resident chart, ensuring the elopement safety blocker remains active."*

### Step 1.7: Schedule In-Suite Clinical Admission Assessment
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Open scheduling modal, select Dr. Rebecca Lin MD, visit type `Memory Care Cognitive & Elopement Safety Assessment (99483)`, select date on calendar, and confirm slot.
* **Response**: Appointment booked in database. Card moves to Lane 4 (`patient_scheduled`).
* **Narration**: *"Schedules the comprehensive in-suite admission assessment with the attending physician."*

### Step 1.8: Resident Arrival & Quarantine in Lane 5 (Intake Incomplete)
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Click `Mark Resident Arrived` on card.
* **Response**: Card immediately transfers to **Lane 5 (Intake Incomplete)** due to the unassessed `BLOCK-AL-ELOPE` blocker. Board visually halts further rooming.
* **Narration**: *"Upon arrival, the clinical safety engine quarantines the resident in Intake Incomplete until mandatory elopement precautions are verified."*

### Step 1.9: Front-Desk Check-In & Blocker Clearance Attestation
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Open Check-In modal, inspect wander-guard RF wristband ID, confirm perimeter sensor pairing, click `Resolve Elopement Blocker`, and click `Confirm Check-In`.
* **Response**: `BLOCK-AL-ELOPE` resolves to cleared status in database. Card smoothly moves to Lane 6 (`ready_for_treatment_room`).
* **Narration**: *"Sarah confirms the wander-guard device is operational and verified, clearing the statutory blocker at check-in."*

### Step 1.10: Assign Resident Suite & Handoff to Provider
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Select `Magnolia Suite 22` from rooming menu and click `Send to Room`.
* **Response**: Card updates with `Magnolia Suite 22` room chip and advances to Lane 7 (`ready_for_provider`).
* **Narration**: *"Assigns the residential suite and prepares the clinical handoff for the physician."*

### Step 1.11: Attending Physician In-Suite Clinical Encounter
* **Actor**: Dr. Rebecca Lin, MD
* **Stimulus**: Open encounter from card. Navigate to Clinical Assessment. Review Mini-Mental State Examination (MMSE) score, orientation, and safety behaviors.
* **Response**: Clinical form captures cognitive impairment staging, behavioral baseline, and wandering precautions under CPT `99483`.
* **Narration**: *"Dr. Lin opens the clinical encounter to document the comprehensive cognitive and behavioral assessment."*

### Step 1.12: eMAR 4-Pass Medication Administration Reconciliation
* **Actor**: Dr. Rebecca Lin, MD / Sarah Jenkins, RN
* **Stimulus**: Click `eMAR Reconciliation` tab. Verify the 4-pass daily medication schedule (Morning, Noon, Evening, Bedtime) including memantine and donepezil.
* **Response**: eMAR schedule validated with active prescriber signatures and zero conflicting drug interactions.
* **Narration**: *"The clinical team reviews and confirms the four-pass daily medication administration schedule."*

### Step 1.13: Provider Attestation & Encounter Sign-Off
* **Actor**: Dr. Rebecca Lin, MD
* **Stimulus**: Enter clinical summary in chart, click `Sign & Finalize Encounter`, and enter electronic PIN.
* **Response**: Encounter status transitions to `COMPLETED`. Cryptographic signature stored. Card advances to Lane 11 (`ready_for_checkout`).
* **Narration**: *"Dr. Lin signs and seals the clinical assessment, routing the file to billing and administration."*

### Step 1.14: Monthly Care Plan Billing & Resident Departure
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: Open Checkout from card. Verify monthly memory care baseline fee (`$350.00` care coordination tier). Apply to resident ledger. Click `Finalize Resident Checkout`.
* **Response**: Ledger updates with zero outstanding balance. Card moves to Lane 12 (`completed`) with persistent operational audit trail.
* **Narration**: *"Sarah applies the care coordination tier to the resident account and completes checkout, archiving the encounter in the audit trail."*

---

## Scenario TM-02: Assisted Living Acuity Tier Escalation with Fall Risk Blocker
* **Resident Persona**: **Franklin Fairchild** (Male, DOB: `1939-11-03`, Age 86, Suite 305)
* **Care Tier**: Level of Care Tier 2 ➔ Tier 3 Escalation
* **Designated Contact**: **Laura Fairchild** (Daughter)
* **Attending Provider**: **Dr. Rebecca Lin, MD, CMD** (`99000000-0000-0000-0004-000000000005`)
* **Lead Charge Nurse**: **Sarah Jenkins, RN, BSN** (`99000000-0000-0000-0004-000000000002`)
* **Scenario Goal**: Conduct an assisted living semi-annual acuity reassessment, triggering the **High Fall Risk & Orthostatic Vitals Blocker (`BLOCK-AL-FALL`)**, documenting the 6-domain Oregon DHS 411-054 ADL tracking matrix, upgrading the care tier to Tier 3, and issuing orders for physical therapy evaluation.
* **Why This Scenario is Unique**:
  1. **State-Regulated ADL Assessment**: Demonstrates documentation of the 6 core Activities of Daily Living (ADLs) required for state residential care licensing.
  2. **Clinical Fall Safety Blocker (`BLOCK-AL-FALL`)**: Requires objective orthostatic vital signs (lying/sitting/standing blood pressure) before clinical release.
  3. **Care Tier Escalation & Multi-Disciplinary Referral**: Shows automated escalation from Tier 2 to Tier 3 with electronic cross-referral to Touchmark Outpatient Rehab.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL:

```sql
DO $$
DECLARE
    v_pids UUID[];
    v_uids UUID[];
    v_eids UUID[];
BEGIN
    SELECT array_agg(id) INTO v_pids FROM patients WHERE first_name ILIKE '%Franklin%' AND last_name ILIKE '%Fairchild%';
    SELECT array_agg(id) INTO v_uids FROM portal_users WHERE (first_name ILIKE '%Franklin%' OR first_name ILIKE '%Laura%') AND last_name ILIKE '%Fairchild%';
    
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
* **Actor**: Laura Fairchild (Daughter / Designated Contact)
* **Stimulus**: Log into portal at `http://127.0.0.1:8080/portal/check-in.html?practiceId=99000000-0000-0000-0000-000000000010`.
* **Response**: Portal opens Franklin Fairchild's ongoing assisted living care profile.
* **Narration**: *"Laura Fairchild accesses the family portal to complete her father's scheduled care reassessment questionnaire."*

### Step 2.2: Disclose Unassisted Fall Incident & Trigger Blocker (`BLOCK-AL-FALL`)
* **Actor**: Laura Fairchild
* **Stimulus**: In Functional Mobility questionnaire, check `Experienced unassisted fall in suite within last 30 days` and `Requires two-person transfer assistance`.
* **Response**: Clinical engine triggers **`BLOCK-AL-FALL` (High Fall Risk & Mandatory Orthostatic Screening Blocker)**.
* **Narration**: *"Reporting a recent fall incident immediately activates the clinical fall risk governance blocker."*

### Step 2.3: Front-Desk Quarantines Card in Lane 5 (Intake Incomplete)
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: View Kanban board. As Franklin arrives at the wellness clinic, mark arrived.
* **Response**: Card lands in **Lane 5 (Intake Incomplete)** displaying `BLOCK-AL-FALL` alert badge.
* **Narration**: *"The resident card quarantines in Intake Incomplete due to the active fall safety alert."*

### Step 2.4: Conduct Orthostatic Blood Pressure & Clear Fall Blocker
* **Actor**: Sarah Jenkins, RN
* **Stimulus**: In Check-In workstation, enter lying, sitting, and standing blood pressures, verify walker stability, and click `Authorize Safety Clearance`.
* **Response**: Orthostatic vitals log to database. Blocker resolves. Card advances to Lane 6 (`ready_for_treatment_room`).
* **Narration**: *"Sarah documents baseline orthostatic vital signs and confirms mobility equipment clearance, resolving the safety blocker."*

### Step 2.5: In-Suite Encounter & Oregon DHS 411-054 ADL Assessment
* **Actor**: Dr. Rebecca Lin, MD
* **Stimulus**: Open clinical encounter. Navigate to `Resident ADL Tracking` tab. Document scores across 6 domains: Bathing (Level 3), Dressing (Level 3), Toileting (Level 2), Mobility (Level 3), Eating (Level 1), and Cognition (Level 2).
* **Response**: System computes aggregate acuity score (14 points), triggering recommendation for **Level of Care Tier 3**.
* **Narration**: *"Dr. Lin opens the clinical encounter to document the six standard daily living activity domains under state regulatory guidelines."*

### Step 2.6: Care Tier Reclassification & Physical Therapy Order
* **Actor**: Dr. Rebecca Lin, MD
* **Stimulus**: Select `Escalate to Assisted Living Tier 3`. In Orders tab, enter electronic referral for `Outpatient Physical Therapy Gait & Balance Evaluation` to practice `PT_REHAB`.
* **Response**: Patient acuity tier updates in database (`level_of_care_tier = 'AL_TIER_3'`). Cross-practice order transmits to Touchmark Outpatient Rehab queue.
* **Narration**: *"The physician confirms the care tier escalation and submits an order for outpatient physical therapy evaluation."*

### Step 2.7: Encounter Finalization & Care Plan Archive
* **Actor**: Dr. Rebecca Lin, MD / Sarah Jenkins, RN
* **Stimulus**: Sign encounter with electronic PIN. Complete checkout in administration console.
* **Response**: Updated care plan published to family portal. Card archives into Lane 12 (`completed`).
* **Narration**: *"The encounter is signed and sealed, updating the care plan and archiving the work item in the clinical governance board."*

---

# SECTION 2: TOUCHMARK OUTPATIENT REHAB & THERAPY (`PT_REHAB`)
### Practice ID: `99000000-0000-0000-0000-000000000020` | Care Model: Outpatient PT / OT Insurance Claims

---

## Scenario TM-03: PT Initial Evaluation with Missing Prior Authorization Blocker & Functional Scoring
* **Resident Persona**: **Adelaide Montgomery** (Female, DOB: `1945-07-22`, Age 81, Cottage 402)
* **Insurance Carrier**: Medicare Part B + UnitedHealthcare Senior Supplement
* **Attending Therapist**: **Dr. Marcus Vance, PT, DPT** (`99000000-0000-0000-0004-000000000001`)
* **Therapy Coordinator**: **Sarah Jenkins** (Intake & Billing Specialist)
* **Scenario Goal**: Conduct an outpatient physical therapy evaluation for balance deconditioning, triggering the **Missing Insurance Prior Authorization Blocker (`BLOCK-PT-AUTH`)**, performing real-time 270/271 eligibility verification, executing standardized functional testing (Berg Balance Scale & Timed Up and Go), building a 90-day physical therapy Plan of Care, and generating a clean professional claim (`CMS-1500`).
* **Why This Scenario is Unique**:
  1. **Third-Party Medical Insurance Gate (`billsInsurance: true`)**: Tests insurance eligibility capture, co-pay determination, and authorization gating not present in cash-pay workflows.
  2. **Standardized Geriatric Functional Outcome Metrics**: Documents Berg Balance Scale (0-56) and TUG metrics directly linked to CPT `97162`.
  3. **Plan of Care (POC) Compliance Gate**: Demonstrates the regulatory requirement for physician certification of therapy treatment plans within Medicare guidelines.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL:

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

### Step 3.1: Patient Self-Service Therapy Intake & Insurance Card Upload
* **Actor**: Adelaide Montgomery
* **Stimulus**: Navigate to `http://127.0.0.1:8080/portal/register.html?practiceId=99000000-0000-0000-0000-000000000020`. Complete personal details, select `Outpatient Physical Therapy Evaluation`, and enter primary insurance information.
* **Response**: Wizard captures demographic profile and insurance policy details.
* **Narration**: *"Adelaide accesses the therapy intake portal to register for outpatient physical therapy, providing her Medicare insurance information."*

### Step 3.2: Trigger Missing Prior Authorization Blocker (`BLOCK-PT-AUTH`)
* **Actor**: Adelaide Montgomery
* **Stimulus**: Advance past insurance screen without pre-authorized authorization number. Click submit registration.
* **Response**: System detects therapy specialty requiring payer medical necessity validation. Emits **`BLOCK-PT-AUTH` (Missing Insurance Prior Authorization & Medical Necessity)**.
* **Narration**: *"Because commercial and specialized therapy plans require pre-certification, the system logs a prior authorization governance alert."*

### Step 3.3: Front-Desk Card Review & Real-Time Eligibility (270/271)
* **Actor**: Sarah Jenkins
* **Stimulus**: Open Kanban board. Select Adelaide Montgomery in Lane 2. Click `Verify Insurance Eligibility`.
* **Response**: System executes electronic 270 inquiry and receives 271 response confirming active coverage with `$0.00` therapy deductible remaining and copay of `$20.00`. Chip `Coverage Verified` appears.
* **Narration**: *"Sarah reviews the registration package and executes an electronic insurance eligibility inquiry, verifying active benefits."*

### Step 3.4: Resolve Pre-Authorization & Schedule PT Evaluation
* **Actor**: Sarah Jenkins
* **Stimulus**: Enter payer reference authorization code, attach physician script, click `Resolve Auth Blocker`, and book appointment with Dr. Marcus Vance PT for `PT Evaluation Moderate Complexity (97162)`.
* **Response**: Blocker clears in database. Card moves through Lane 3 to Lane 4 (`patient_scheduled`).
* **Narration**: *"Enters the payer authorization reference and schedules the physical therapy evaluation."*

### Step 3.5: Resident Check-In & Collection of Insurance Copay
* **Actor**: Sarah Jenkins / Adelaide Montgomery
* **Stimulus**: On arrival, open Check-In workstation. Collect `$20.00` insurance copay via credit card terminal. Click `Complete Check-In`.
* **Response**: Payment transaction registers. Card advances to Lane 6 (`ready_for_treatment_room`).
* **Narration**: *"Sarah checks in the patient, captures the verified specialist copay, and directs the chart to the therapy gym."*

### Step 3.6: Clinical Rooming to Physical Therapy Gym
* **Actor**: Sarah Jenkins
* **Stimulus**: Select `Rehab Gym — Parallel Bars & Mat Table` from location selector and click `Send to Room`.
* **Response**: Card updates with gym location chip and advances to Lane 7 (`ready_for_provider`).
* **Narration**: *"Transfers the active card to the physical therapy rehabilitation gym."*

### Step 3.7: Physical Therapy Objective Functional Assessment
* **Actor**: Dr. Marcus Vance, PT, DPT
* **Stimulus**: Open encounter. Navigate to Objective Examination. Enter Berg Balance Score (`38 / 56 - Moderate Fall Risk`) and Timed Up and Go (`15.4 seconds`).
* **Response**: System calculates fall risk stratification and links objective scores to ICD-10 `R26.81` (Unsteadiness on feet).
* **Narration**: *"Dr. Vance documents baseline functional mobility metrics including the standardized balance scale and timed walking score."*

### Step 3.8: 90-Day Plan of Care (POC) Formulation & Goals
* **Actor**: Dr. Marcus Vance, PT, DPT
* **Stimulus**: Navigate to Plan tab. Set treatment frequency `2x/week for 6 weeks`. Enter long-term goals: improve Berg score to >45 and reduce TUG to <11 seconds.
* **Response**: Medicare-compliant 90-day Plan of Care generated with automated physician recertification calendar reminder.
* **Narration**: *"The therapist establishes measurable functional goals and formulates the multi-week therapy plan of care."*

### Step 3.9: Provider Sign-Off & Claim Generation
* **Actor**: Dr. Marcus Vance, PT, DPT
* **Stimulus**: Enter electronic signature PIN and click `Sign & Submit to Billing`.
* **Response**: Encounter seals. System creates professional claim item for CPT `97162` with diagnostic link to `R26.81`. Card advances to Lane 8 (`ready_for_coding`).
* **Narration**: *"Signs the evaluation note, automatically transmitting the billing item to the claims review queue."*

### Step 3.10: Professional Claim Scrubbing & CMS-1500 Staging
* **Actor**: Sarah Jenkins (Biller)
* **Stimulus**: In Claims Review workstation, run automated scrubber on Adelaide Montgomery's claim. Verify NPI, taxonomy code `2251G0304X`, and payer ID.
* **Response**: Scrubber passes all 12 Medicare Part B validation checks. Claim status updates to `READY_TO_SUBMIT`.
* **Narration**: *"The billing engine verifies clinical coding and payer rules, staging the professional claim for electronic clearinghouse submission."*

---

## Scenario TM-04: OT Stroke Recovery with CMS 8-Minute Rule & Therapy Cap KX Modifier Blocker
* **Resident Persona**: **Theodore Kensington** (Male, DOB: `1941-09-17`, Age 85, Cottage 118)
* **Insurance Carrier**: Medicare Part B Traditional
* **Attending Therapist**: **Claire Bennett, MS, OTR/L** (`99000000-0000-0004-0000-000000000006`)
* **Scenario Goal**: Conduct an occupational therapy upper-extremity rehabilitative treatment, triggering the **Medicare Therapy Cap Threshold Blocker (`BLOCK-OT-KX`)**, executing 38 minutes of timed treatment, applying the CMS 8-Minute Rule calculation (2 units `97110` + 1 unit `97530`), validating the KX modifier, and submitting the electronic claim.
* **Why This Scenario is Unique**:
  1. **CMS 8-Minute Rule Timed Unit Math**: Demonstrates exact calculation of Medicare timed therapy units where total timed minutes govern billable units.
  2. **Statutory Therapy Cap Blocker (`BLOCK-OT-KX`)**: Enforces clinical attestation when cumulative annual therapy exceeds the Medicare financial threshold ($2,330 limit).
  3. **Multi-Unit Coding Reconciliation**: Verifies scrubber validation of multiple CPT codes in a single rehabilitation session.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL:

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

### Step 4.1: Scheduled Therapy Check-In & Blocker Trigger (`BLOCK-OT-KX`)
* **Actor**: Sarah Jenkins / Theodore Kensington
* **Stimulus**: Open Kanban board. Select Theodore Kensington in Lane 4. Click `Check In`.
* **Response**: System evaluates historical year-to-date therapy billing across Touchmark and flags that Theodore has reached `$2,380.00` in annual Part B therapy. Triggers **`BLOCK-OT-KX` (Medicare Therapy Cap Exceeded — Mandatory KX Modifier Attestation Required)**. Card halts in Lane 5.
* **Narration**: *"Upon check-in, the system flags that annual therapy costs have exceeded the statutory cap, triggering the mandatory therapy modifier alert."*

### Step 4.2: Front-Desk Attestation & Confirmation of Medical Necessity
* **Actor**: Sarah Jenkins / Claire Bennett, OTR/L
* **Stimulus**: Open blocker detail in Check-In modal. Confirm active physician order for ongoing stroke rehabilitation. Check `Attest Medical Necessity for Exceeded Therapy Cap (KX Modifier)` and confirm check-in.
* **Response**: System attaches attestation certificate to chart. Blocker resolves. Card advances to Lane 7 (`ready_for_provider`).
* **Narration**: *"The clinical team confirms continuing medical necessity for stroke recovery, clearing the cap blocker and routing the chart to occupational therapy."*

### Step 4.3: Occupational Therapy Timed Modality Treatment
* **Actor**: Claire Bennett, OTR/L
* **Stimulus**: Open encounter in Rehab Suite. Document treatment:
  * Therapeutic Exercise (`97110`): Upper extremity neuromuscular re-education — **23 minutes**.
  * Therapeutic Activities (`97530`): Functional meal preparation and buttoning retraining — **15 minutes**.
  * Total Timed Minutes: **38 minutes**.
* **Response**: System stores exact start/stop timestamps for each clinical activity.
* **Narration**: *"Claire documents thirty-eight minutes of timed rehabilitative therapy across therapeutic exercise and daily living task retraining."*

### Step 4.4: Automated CMS 8-Minute Rule Unit Allocation
* **Actor**: Automated Claims Engine / Claire Bennett, OTR/L
* **Stimulus**: Click `Calculate Billable Therapy Units`.
* **Response**:
  * Total timed minutes = 38 (CMS 8-Minute Rule Table: 38-52 minutes = 3 billable units).
  * System allocates: `97110` = **2 units** (23 min) + `97530` = **1 unit** (15 min). Total = **3 units**.
  * System automatically appends modifier **`KX`** and modifier **`GO`** (Occupational Therapy Service) to each claim line.
* **Narration**: *"The automated coding engine applies the federal eight-minute rule, correctly calculating three billable units and applying the required statutory modifiers."*

### Step 4.5: Sign-Off & Clean Claim Transmission
* **Actor**: Claire Bennett, OTR/L
* **Stimulus**: Enter signature PIN and submit to billing.
* **Response**: Encounter completes. Professional claim generates with lines `97110-GO-KX (x2)` and `97530-GO-KX (x1)`. Scrubber returns zero errors. Card advances to Lane 12 (`completed`).
* **Narration**: *"The therapist signs the encounter note, successfully releasing the compliant multi-unit claim to the billing stream."*

---

# SECTION 3: TOUCHMARK HOME HEALTH (`HOME_HLTH`)
### Practice ID: `99000000-0000-0000-0000-000000000030` | Care Model: Home Health & Skilled Nursing

---

## Scenario TM-05: Home Health Start of Care (SOC) with Homebound Certification Blocker & OASIS-E
* **Resident Persona**: **Miriam Davenport** (Female, DOB: `1938-12-30`, Age 87, Suite 112)
* **Clinical Specialty**: Visiting Skilled Nursing & Certified OASIS Assessment
* **Attending Nurse**: **Elena Rostova, RN, BSN, COS-C** (`99000000-0000-0000-0004-000000000003`)
* **Scenario Goal**: Execute an initial Home Health Start of Care (SOC) episode for a resident returning from acute care, triggering the **Missing Homebound Certification & Face-to-Face Encounter Blocker (`BLOCK-HH-HOMEBOUND`)**, conducting the comprehensive CMS OASIS-E evaluation (`G0162`), formulating the CMS-485 Home Health Plan of Care, and establishing an episodic clinical schedule.
* **Why This Scenario is Unique**:
  1. **Federal Homebound Regulatory Gate**: Validates the two-part statutory test for Medicare homebound eligibility (taxing effort to leave home + requiring supportive assistance).
  2. **CMS OASIS-E Instrument Completion**: Captures complex assessment items (M1000 inpatient discharge, M1800 ADL functioning, B1300 health literacy) required for Medicare reimbursement.
  3. **CMS-485 Home Health Certification**: Generates the formal 60-day episodic medical plan of care for attending physician co-signature.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL:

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

### Step 5.1: Hospital Discharge Referral Intake & Blocker Trigger
* **Actor**: Sarah Jenkins (Intake Coordinator)
* **Stimulus**: Open Home Health intake at `http://127.0.0.1:8080/ui/worklist.html?practiceId=99000000-0000-0000-0000-000000000030`. Select Miriam Davenport's post-acute hospital transition referral.
* **Response**: Referral loads with post-congestive heart failure diagnosis. System flags **`BLOCK-HH-HOMEBOUND` (Missing Physician Face-to-Face Attestation & Homebound Certification)**.
* **Narration**: *"Sarah opens the home health transition referral, which immediately flags the statutory homebound certification alert."*

### Step 5.2: In-Person Homebound Criteria Verification & Blocker Resolution
* **Actor**: Elena Rostova, RN, COS-C
* **Stimulus**: Open Miriam Davenport's referral. Verify hospital discharge summary contains physician Face-to-Face encounter within 90 days. Document homebound justification: *"Resident requires wheelchair and human assistance to leave suite; leaving home requires considerable and taxing effort due to dyspnea on exertion."* Click `Resolve Homebound Blocker`.
* **Response**: Legal attestation timestamped. Blocker resolves. Card advances to Lane 4 (`patient_scheduled`) for in-residence Start of Care visit.
* **Narration**: *"Elena validates the physician's face-to-face encounter documentation and logs the clinical homebound justification, resolving the regulatory blocker."*

### Step 5.3: In-Home Visit Dispatch & Rooming to Resident Suite
* **Actor**: Sarah Jenkins
* **Stimulus**: Dispatch visiting nurse to `Suite 112` on Kanban board.
* **Response**: Card updates with location `In-Residence: Suite 112` and transitions to Lane 7 (`ready_for_provider`).
* **Narration**: *"Dispatches the visiting nurse to the resident's suite and updates the clinical control board."*

### Step 5.4: Comprehensive CMS OASIS-E Start of Care Assessment
* **Actor**: Elena Rostova, RN
* **Stimulus**: Open encounter on tablet. Select `OASIS-E Start of Care Assessment (G0162)`. Complete sections:
  * **M1000 / M1005**: Inpatient discharge within 14 days for Heart Failure.
  * **M1021**: Primary diagnosis ICD-10 `I50.9` (Heart failure, unspecified).
  * **M1810 / M1830**: Dressing lower body and bathing require physical assistance.
  * **M2001**: Drug regimen review identified no unaddressed medication discrepancies.
* **Response**: OASIS validation engine evaluates all 114 fields with zero fatal logic skips. Data lock indicator displays green status.
* **Narration**: *"Elena conducts the comprehensive Start of Care assessment, noting clinical indicators across functional, medical, and cognitive domains."*

### Step 5.5: CMS-485 Home Health Plan of Care Formulation
* **Actor**: Elena Rostova, RN
* **Stimulus**: Click `Generate CMS-485 Plan of Care`. Set skilled nursing visit frequency `2x/week for 3 weeks, then 1x/week for 6 weeks`. Enter orders for daily weight monitoring, fluid restriction oversight, and cardiopulmonary vitals surveillance.
* **Response**: Federal CMS-485 document rendered with automated electronic routing to attending physician Dr. Rebecca Lin for electronic signature.
* **Narration**: *"Generates the official sixty-day home health plan of care, establishing the clinical visit frequency and monitoring orders."*

### Step 5.6: Episode Lock & Claim Staging
* **Actor**: Elena Rostova, RN
* **Stimulus**: Sign OASIS assessment with COS-C credentials and transmit to billing queue.
* **Response**: 60-day home health episode locked. Start of Care claim stages in Lane 12 (`completed`) with billing code `G0162`.
* **Narration**: *"Signs and seals the comprehensive assessment, initiating the certified home health episode in the billing and clinical registry."*

---

## Scenario TM-06: Skilled Nursing Wound Care & Medication Discrepancy Blocker
* **Resident Persona**: **Garrison Prescott** (Male, DOB: `1937-05-19`, Age 89, Suite 224)
* **Clinical Presentation**: Stage 2 Sacral Pressure Injury + Complex Anticoagulant Regimen
* **Attending Nurse**: **Elena Rostova, RN, BSN, COS-C** (`99000000-0000-0004-0000-000000000003`)
* **Scenario Goal**: Conduct a follow-up skilled nursing wound care visit (`G0299`), triggering the **High-Risk Medication Reconciliation Discrepancy Blocker (`BLOCK-HH-MEDREC`)**, documenting anatomical wound measurements and sterile dressing changes, resolving the medication conflict with the attending physician, and finalizing the clinical visit.
* **Why This Scenario is Unique**:
  1. **Clinical Wound Protocol & Staging**: Demonstrates precise anatomical wound documentation (length x width x depth, wound bed tissue percentage, exudate characteristics).
  2. **High-Risk Medication Safety Blocker (`BLOCK-HH-MEDREC`)**: Prevents visit sign-off when an unverified anticoagulant or antibiotic change exists between hospital and home regimens.
  3. **Skilled Nursing Routine Follow-Up Billing**: Tests episodic follow-up visit documentation under CPT `G0299`.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL:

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

### Step 6.1: Open Scheduled Skilled Nursing Visit & Trigger Blocker (`BLOCK-HH-MEDREC`)
* **Actor**: Elena Rostova, RN
* **Stimulus**: Open Kanban board. Select Garrison Prescott in Lane 4. Click `Start Home Visit`.
* **Response**: System compares newly imported pharmacy refill list against hospital discharge summary and detects an unverified dosage discrepancy for Eliquis (5mg BID vs 2.5mg BID). Triggers **`BLOCK-HH-MEDREC` (High-Risk Medication Reconciliation Discrepancy)**. Card halts in Lane 5.
* **Narration**: *"Upon opening the scheduled visit, the automated safety check identifies an unverified medication discrepancy, halting the encounter."*

### Step 6.2: Resolve Medication Conflict with Prescribing Physician
* **Actor**: Elena Rostova, RN
* **Stimulus**: In Medication Reconciliation workstation, enter telephone order clarification with Dr. Rebecca Lin confirming correct maintenance dose of `2.5mg BID due to renal clearance`. Check `Reconciliation Confirmed with Prescriber` and clear blocker.
* **Response**: Medication profile updates with electronic verbal order timestamp. Blocker resolves. Card advances to Lane 7 (`ready_for_provider`).
* **Narration**: *"Elena clarifies the dosage with the attending physician, logs the telephone order, and resolves the safety blocker."*

### Step 6.3: Document Sterile Wound Care & Pressure Injury Staging
* **Actor**: Elena Rostova, RN
* **Stimulus**: Navigate to `Wound Care Documentation` tab. Document findings:
  * Location: Sacrum / Coccyx.
  * Staging: Stage 2 Pressure Injury (Partial thickness loss of dermis).
  * Measurements: Length `2.1 cm`, Width `1.8 cm`, Depth `0.2 cm`.
  * Wound Bed: 90% healthy pink granulation, 10% slough. Exudate: Serosanguinous (Minimal).
  * Intervention: Cleansed with normal saline, applied hydrocolloid dressing, repositioning schedule enforced.
* **Response**: Clinical wound grid updates with comparative healing graph.
* **Narration**: *"Documents the sterile wound dressing procedure, capturing exact anatomical measurements and tissue characteristics."*

### Step 6.4: Nurse Attestation & Visit Closure
* **Actor**: Elena Rostova, RN
* **Stimulus**: Complete clinical narrative, enter vital signs, sign with electronic credentials, and submit.
* **Response**: Skilled nursing encounter completes under code `G0299`. Card advances to Lane 12 (`completed`).
* **Narration**: *"Elena finalizes the clinical documentation, archiving the skilled nursing visit in the continuous resident chart."*

---

# SECTION 4: TOUCHMARK WELLNESS & ACTIVE LIFE (`WELLNESS`)
### Practice ID: `99000000-0000-0000-0000-000000000040` | Care Model: Direct POS / Membership Fitness

---

## Scenario TM-07: Senior Longevity Assessment with Cardiac Clearance Blocker & POS Checkout
* **Resident Persona**: **Salvatore Moretti** (Male, DOB: `1944-02-18`, Age 82, Cottage 215)
* **Lead Fitness Director**: **Alex Rivera, MS, CSCS** (`99000000-0000-0000-0004-000000000004`)
* **Billing Specialist**: **Sarah Jenkins** (Front Desk & POS Cashier)
* **Scenario Goal**: Conduct a senior longevity functional fitness and warm-water aquatic mobility evaluation, triggering the **Cardiovascular Medical Clearance Blocker (`BLOCK-WL-CLEARANCE`)**, uploading cardiologist clearance, executing functional fitness movement screening (`97750`), performing a warm-water pool session (`97113`), and executing direct Point-of-Sale credit card checkout with zero insurance claims.
* **Why This Scenario is Unique**:
  1. **Direct Cash-Pay & POS Order Entry (`billsInsurance: false`)**: Demonstrates private-pay senior living wellness without insurance submission or clearinghouse interaction.
  2. **Exercise Contraindication Safety Blocker (`BLOCK-WL-CLEARANCE`)**: Enforces cardiac safety screening for seniors with pacemakers or cardiovascular history prior to vigorous exercise.
  3. **Point-of-Sale (POS) Integrated Terminal**: Tests credit card charging, room charge ledger posting, and digital receipt generation.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL:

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

### Step 7.1: Member Wellness Enrollment Portal & Health Screening
* **Actor**: Salvatore Moretti
* **Stimulus**: Open browser to `http://127.0.0.1:8080/portal/register.html?practiceId=99000000-0000-0000-0000-000000000040`. Select `Senior Longevity Assessment & Aquatic Training`.
* **Response**: Wellness registration form displays Touchmark Wellness branding and health history questionnaire.
* **Narration**: *"Salvatore accesses the Touchmark Wellness portal to enroll in a personal fitness and warm-water conditioning program."*

### Step 7.2: Disclose Cardiac Pacemaker & Trigger Clearance Blocker
* **Actor**: Salvatore Moretti
* **Stimulus**: In Cardiovascular History, select `Permanent Cardiac Pacemaker Implanted` and `History of Atrial Fibrillation`. Click submit.
* **Response**: Wellness governance engine flags **`BLOCK-WL-CLEARANCE` (Mandatory Physician Medical Clearance for Aquatic & Exercise Activities)**. Registration package transmits to Lane 2.
* **Narration**: *"Reporting a cardiac pacemaker automatically activates the clinical safety blocker requiring physician clearance before physical activity."*

### Step 7.3: Review Package & Attach Physician Clearance Document
* **Actor**: Sarah Jenkins (Wellness Desk)
* **Stimulus**: Select Salvatore Moretti card in Lane 2. Open Review drawer. Attach scanned clearance letter from Bend Memorial Cardiology dated within 30 days. Click `Validate Clearance & Create Member Chart`.
* **Response**: Document securely attaches to chart. Blocker resolves. Card advances to Lane 3 (`appointment_needed`).
* **Narration**: *"Sarah verifies the signed medical clearance from the cardiologist and creates the active wellness member file."*

### Step 7.4: Schedule Longevity Assessment & Warm-Water Pool Session
* **Actor**: Sarah Jenkins
* **Stimulus**: Open scheduling modal. Select Alex Rivera MS CSCS, appointment type `Senior Longevity Assessment & Aquatic Session`, and confirm slot.
* **Response**: Appointment booked. Card advances to Lane 4 (`patient_scheduled`).
* **Narration**: *"Sarah schedules the functional assessment and aquatic training session with the fitness director."*

### Step 7.5: Member Check-In & Transfer to Wellness Pavilion
* **Actor**: Sarah Jenkins / Salvatore Moretti
* **Stimulus**: On arrival, mark card arrived. Verify zero remaining blockers. Direct card to `Hydrotherapy Pool & Fitness Studio`.
* **Response**: Card transitions through Lane 6 to Lane 7 (`ready_for_provider`).
* **Narration**: *"Checks in the member and transfers the active session card to the wellness pavilion."*

### Step 7.6: Functional Movement Screen & Warm-Water Aquatic Training
* **Actor**: Alex Rivera, MS, CSCS
* **Stimulus**: Open encounter on tablet. Document Senior Functional Fitness Assessment (`97750`):
  * 30-Second Chair Stand: 14 repetitions.
  * 2-Minute Step Test: 78 steps.
  * Chair Sit-and-Reach: +1.5 inches.
  * Warm-Water Aquatic Conditioning (`97113`): 30 minutes of low-impact buoyancy gait training and shoulder range-of-motion.
* **Response**: System logs functional performance scores and generates personalized longevity training plan.
* **Narration**: *"Alex documents the baseline functional movement assessment and guides the warm-water mobility conditioning session."*

### Step 7.7: Encounter Finalization & Routing to POS Checkout
* **Actor**: Alex Rivera, MS, CSCS
* **Stimulus**: Sign session note with electronic PIN and click `Send to POS Checkout`.
* **Response**: Session note seals. Card advances to Lane 11 (`ready_for_checkout`).
* **Narration**: *"Signs the training summary and routes the member file to the front desk for payment processing."*

### Step 7.8: Point-of-Sale (POS) Payment & Receipt Generation
* **Actor**: Sarah Jenkins / Salvatore Moretti
* **Stimulus**: Open Checkout from card. Order items automatically load:
  * Longevity Assessment (`97750`): `$95.00`
  * Aquatic Mobility Session (`97113`): `$65.00`
  * Total Due: **`$160.00`**.
  * Select Payment Method: `Credit Card (Stripe Terminal)`. Swipe card. Click `Process Payment & Issue Receipt`.
* **Response**:
  * Network: `POST /api/pos/transactions` returns HTTP 200 OK (`status: 'APPROVED'`).
  * Balance due updates to **`$0.00`**.
  * Digital receipt emailed to resident. Card moves to Lane 12 (`completed`).
* **Narration**: *"Sarah processes the payment through the point-of-sale terminal, provides a digital receipt, and archives the completed visit."*

---

## Scenario TM-08: Group Tai Chi Class with Liability Waiver Blocker & Multi-Pass Redemption
* **Resident Persona**: **Bernadette Beaulieu** (Female, DOB: `1946-10-09`, Age 80, Cottage 308)
* **Lead Fitness Instructor**: **Alex Rivera, MS, CSCS** (`99000000-0000-0000-0004-000000000004`)
* **Scenario Goal**: Enroll in a specialized group balance class (Tai Chi for Fall Prevention `S9451`), triggering the **Missing Activity Liability Waiver Blocker (`BLOCK-WL-WAIVER`)**, capturing an electronic waiver signature at the kiosk, checking in to the group class roster, and redeeming a prepaid 10-class punchcard package.
* **Why This Scenario is Unique**:
  1. **Group Class Roster Management**: Demonstrates scheduling and check-in for group wellness activities rather than 1-on-1 medical visits.
  2. **Facility Liability Safety Gate (`BLOCK-WL-WAIVER`)**: Enforces state recreation and facility liability waiver execution before entering class spaces.
  3. **Prepaid Package / Punchcard Redemption**: Shows automated decrementation of multi-session class passes with zero balance POS reconciliation.

### Stage 0: Pre-Flight Environment Setup & Database Cleanup
To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL:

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

### Step 8.1: Walk-Up Kiosk Registration & Blocker Trigger (`BLOCK-WL-WAIVER`)
* **Actor**: Bernadette Beaulieu
* **Stimulus**: At wellness pavilion iPad kiosk, tap `Group Class Registration`. Select `Tai Chi for Balance & Fall Prevention (S9451)`. Enter name `Bernadette Beaulieu`.
* **Response**: Kiosk identifies that Bernadette's annual liability waiver has expired. Triggers **`BLOCK-WL-WAIVER` (Mandatory Senior Activity Liability Release & Emergency Contact Waiver)**. Screen halts registration.
* **Narration**: *"Bernadette attempts to register for the group balance class, triggering an alert that her annual activity waiver requires renewal."*

### Step 8.2: Electronic Waiver Execution on Kiosk Tablet
* **Actor**: Bernadette Beaulieu
* **Stimulus**: Review Touchmark Fitness & Aquatic Liability Terms. Check acknowledgment box, provide emergency contact phone `(541) 555-0299`, and sign on touch screen with finger. Tap `Submit Waiver`.
* **Response**: Waiver document digitally stamped with SHA-256 signature hash. Blocker resolves immediately. Kiosk issues class check-in pass.
* **Narration**: *"Bernadette signs the digital activity waiver and emergency disclosure, clearing the safety alert and confirming her registration."*

### Step 8.3: Class Roster Check-In on Group Activity Board
* **Actor**: Alex Rivera, MS, CSCS
* **Stimulus**: In Group Activity workstation, open `10:00 AM Tai Chi Class Roster`. Verify Bernadette Beaulieu appears with green checkmark.
* **Response**: Bernadette marked as attendee in database class roster. Work item updates in Lane 7 (`ready_for_provider`).
* **Narration**: *"Alex opens the class roster on the group wellness board, confirming attendance before starting the session."*

### Step 8.4: Group Exercise Instruction & Balance Practice
* **Actor**: Alex Rivera, MS, CSCS
* **Stimulus**: Conduct 45-minute group balance class focusing on postural alignment, weight-shifting, and dual-task fall prevention exercises.
* **Response**: Instructor logs class completion status in group training ledger.
* **Narration**: *"Alex leads the balance session, incorporating gentle weight-shifting and postural stability exercises."*

### Step 8.5: Multi-Pass Package Punchcard Redemption & POS Balance $0.00
* **Actor**: Sarah Jenkins (Front Desk)
* **Stimulus**: Open Checkout from group roster. System detects Bernadette holds an active `Touchmark 10-Class Wellness Punchcard` (7 passes remaining). Select `Redeem Package Punch`. Click `Finalize Checkout`.
* **Response**:
  * Package balance decrements to 6 passes remaining.
  * Session fee of `$45.00` offset 100% by package discount (`Total Due: $0.00`).
  * Transaction completes with approved package audit log. Card moves to Lane 12 (`completed`).
* **Narration**: *"Sarah redeems one credit from the member's prepaid class package, balancing the transaction to zero and finalizing the completed visit."*

---

# SECTION 5: AUDIT TRAIL, DATA CONTRACT & REVISION SEAL

```json
{
  "specification": "PracticeForceOneTouchmark08.md",
  "revision": "10/11/2026",
  "enterprise": "Touchmark Senior Living Communities",
  "organizationId": "99000000-0000-0000-0000-000000000001",
  "totalScenarios": 8,
  "practicesCovered": [
    {
      "code": "AL_CARE",
      "id": "99000000-0000-0000-0000-000000000010",
      "name": "Touchmark Assisted Living & Care",
      "billingModel": "cash_care_plan",
      "billsInsurance": false,
      "scenarios": ["TM-01", "TM-02"],
      "blockersTested": ["BLOCK-AL-ELOPE", "BLOCK-AL-FALL"]
    },
    {
      "code": "PT_REHAB",
      "id": "99000000-0000-0000-0000-000000000020",
      "name": "Touchmark Outpatient Rehab & Therapy",
      "billingModel": "insurance_claims",
      "billsInsurance": true,
      "scenarios": ["TM-03", "TM-04"],
      "blockersTested": ["BLOCK-PT-AUTH", "BLOCK-OT-KX"]
    },
    {
      "code": "HOME_HLTH",
      "id": "99000000-0000-0000-0000-000000000030",
      "name": "Touchmark Home Health",
      "billingModel": "insurance_claims",
      "billsInsurance": true,
      "scenarios": ["TM-05", "TM-06"],
      "blockersTested": ["BLOCK-HH-HOMEBOUND", "BLOCK-HH-MEDREC"]
    },
    {
      "code": "WELLNESS",
      "id": "99000000-0000-0000-0000-000000000040",
      "name": "Touchmark Wellness & Active Life",
      "billingModel": "direct_pos_membership",
      "billsInsurance": false,
      "scenarios": ["TM-07", "TM-08"],
      "blockersTested": ["BLOCK-WL-CLEARANCE", "BLOCK-WL-WAIVER"]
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
