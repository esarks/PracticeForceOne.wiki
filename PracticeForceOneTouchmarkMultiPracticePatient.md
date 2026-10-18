# PracticeForceOne® Master Clinical Continuum Specification: Single Resident Across All Four Practices
## Complete Click-by-Click Stimulus-Response Journey for Harrison Kensington (`PracticeForceOneTouchmarkMultiPracticePatient.md`)

> **Governing Standards**: PracticeForceOne Clinical Architecture, AgentDLP & AgentCF  
> **Master Document ID**: `PracticeForceOneTouchmarkMultiPracticePatient.md`  
> **Target Enterprise**: **Touchmark Senior Living Communities** (`org_id: 99000000-0000-0000-0000-000000000001`, Bend, OR)  
> **Resident Subject**: **Harrison "Harry" Kensington** (Male, DOB: `1946-06-18`, Age 80, Magnolia Suite 314)  
> **Target Date**: **Sunday, October 11, 2026** (Revision 10/11/2026 Master Governance Schedule)  
> **Document Purpose**: Atomic, click-by-click stimulus-response specification demonstrating how **ONE resident** participates actively across all **four connected care practices** on a single shared Enterprise Master Patient Index (EMPI). Every form interaction details explicit clinical inputs, dosages, functional outcome scores, CPT codes, and billing calculations with zero placeholder shells.
> **Database Reset Safety**: Contains an explicit **Stage 0** cascaded SQL purge block. The persona is verified collision-free in DEV (`claimsprocessing`) and INT (`claimsprocessing_int`).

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
5. **Multi-Repository Synchronization**:
   * Keep this specification synchronized identically across:
     - Root repository: `PracticeForceOneTouchmarkMultiPracticePatient.md`
     - GitHub Wiki: `PracticeForceOne.wiki/PracticeForceOneTouchmarkMultiPracticePatient.md`
     - ArchitectsCompanion Wiki: `ArchitectsCompanion.wiki/PracticeForceOneTouchmarkMultiPracticePatient.md`
     - Training portal distribution: `jac2024/app/com/claimsprocessing/business/marketing-site/training/PracticeForceOneTouchmarkMultiPracticePatient.md`

---

## Executive Summary & Clinical Rationale: The Single-Resident Continuum

Touchmark Senior Living operates as a full Life Plan Community (Continuing Care Retirement Community / CCRC). In legacy senior housing suites (MatrixCare, PointClickCare), resident care is fragmented across three or four disconnected software silos.

**PracticeForceOne solves this by binding one resident to one unified chart across four specialized practice baselines:**

```
🏢 TOUCHMARK SENIOR LIVING ENTERPRISE (Bend, OR)
   │  [Unified Resident Master Index (EMPI) · Advance Directives · POLST · Family Portal]
   │
   ├───🏛️ PRACTICE 1: ASSISTED LIVING & CARE (`AL_CARE`)
   │     └── Harrison lives in Suite 314; daily 4-pass eMAR and Oregon DHS ADL tracking.
   │
   ├───🏛️ PRACTICE 2: OUTPATIENT REHAB & THERAPY (`PT_REHAB`)
   │     └── Harrison receives PT for balance decline; Berg Balance, TUG, and CMS 8-minute rule SOAP.
   │
   ├───🏛️ PRACTICE 3: TOUCHMARK HOME HEALTH (`HOME_HLTH`)
   │     └── Post-acute in-apartment nursing under Medicare PDGM; CMS OASIS-E & CMS-485 Plan.
   │
   └───🏛️ PRACTICE 4: WELLNESS & ACTIVE LIFE (`WELLNESS`)
         └── Tuesday/Thursday warm-water aquatic mobility & hydrotherapy; POS terminal checkout.
```

---

## Master Four-Practice Journey Blueprint for Harrison Kensington

| Phase | Care Practice | Practice ID | Clinical Form & Activity | Key Data Values Entered |
| :--- | :--- | :--- | :--- | :--- |
| **Stage 1** | **Enterprise Intake** | Campus-Wide | Portal Intake CF (`portal_intake_cf`) | Identity, DPOA Proxy, Medicare Part B, POLST, DNR |
| **Stage 2** | **Assisted Living** | `99000000-0000-0000-0000-000000000010` | Assisted Living eMAR Pass (`touchmark_al_emar_pass_cf`) | Lisinopril 10mg, Metformin 500mg, BP 126/80, 2-Nurse Signoff |
| **Stage 2b** | **Assisted Living** | `99000000-0000-0000-0000-000000000010` | Oregon DHS ADL Matrix (`touchmark_al_adl_tracking_cf`) | 6 domains scored; 13 pts = Acuity Tier 2 escalation |
| **Stage 3** | **Outpatient Rehab** | `99000000-0000-0000-0000-000000000020` | PT Evaluation (`touchmark_pt_eval_cf`) | Berg Balance (42/56), TUG (14.4s), CPT 97162 |
| **Stage 3b** | **Outpatient Rehab** | `99000000-0000-0000-0000-000000000020` | Therapy Daily SOAP (`touchmark_therapy_soap_cf`) | 23m CPT 97110 + 15m CPT 97112 = 3 timed units (KX modifier) |
| **Stage 4** | **Home Health** | `99000000-0000-0000-0000-000000000030` | OASIS-E & CMS-485 (`touchmark_hh_oasis_cf`) | M1000, M1021 (M62.81), M1830, F2F cert, 60-day plan |
| **Stage 5** | **Wellness Club** | `99000000-0000-0000-0000-000000000040` | Wellness Assessment (`touchmark_wellness_assessment_cf`) | Senior Longevity 97750, 30s Chair Stand (11), Aquatic 97113 |
| **Stage 5b** | **Wellness Club** | `99000000-0000-0000-0000-000000000040` | Point-of-Sale Order (`pos_order_entry_cf`) | $160.00 package, card-on-file terminal charge, $0.00 balance |
| **Stage 6** | **Campus Command** | Enterprise | Dashboard (`touchmark-dashboard.html`) | 4-Practice reconciliation, audit trail validation |

---

## Stage 0: Pre-Flight Environment Setup & Database Cleanup

To reset the environment or purge previous test artifacts prior to running or rerunning this scenario, execute the following SQL in PostgreSQL (`claimsprocessing` / `claimsprocessing_int`):

```sql
DO $$
DECLARE
    v_pids UUID[];
    v_uids UUID[];
    v_eids UUID[];
BEGIN
    SELECT array_agg(id) INTO v_pids FROM patients WHERE first_name ILIKE '%Harrison%' AND last_name ILIKE '%Kensington%';
    SELECT array_agg(id) INTO v_uids FROM portal_users WHERE (first_name ILIKE '%Harrison%' OR first_name ILIKE '%Victoria%') AND last_name ILIKE '%Kensington%';
    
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
        DELETE FROM portal_password_resets WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_mfa_challenges WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_auth_tokens WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_relationships WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_patient_establishment_requests WHERE portal_user_id = ANY(v_uids);
        DELETE FROM portal_users WHERE id = ANY(v_uids);
    END IF;

    DELETE FROM kanban_card_overrides WHERE card_key ILIKE '%kensington%';
END $$;
```

---

## Stage 1: Enterprise Portal Registration & Intake

> ### 🔒 [SYNC-BARRIER: stage_1_registration] · Dwell: ~45.0s
> * **Visual Anchor**: Touchmark Senior Living Resident & Family Portal (`/ui/cf.html?formType=portal_intake_cf`).
> * **Badge**: `Rev 10/11/2026 · PracticeForceOne Master Clinical Governance Suite`.
> * **Spoken Narration**: *"Victoria Kensington completes the online registration on behalf of her father, entering legal identity, Medicare coverage, and safety alerts into the unified resident portal."*

### Click-by-Click Interaction Sequence:
1. **Navigate to Portal**: Open `/ui/cf.html?formType=portal_intake_cf`.
2. **Page 1 (Identity)**:
   * **Click & Type**: `#cfField_identity_firstName` ➔ `Harrison`
   * **Click & Type**: `#cfField_identity_lastName` ➔ `Kensington`
   * **Click & Type**: `#cfField_identity_preferredName` ➔ `Harry`
   * **Click & Type**: `#cfField_identity_dob` ➔ `1946-06-18`
   * **Select**: `#cfField_identity_gender` ➔ `male`
   * **Click & Type**: `#cfField_identity_ssnLast4` ➔ `5821`
   * **Advance**: Click `button#cfBtn_nextPage` ➔ Transition to Page 2.
3. **Page 2 (Contact & Designated Proxy)**:
   * **Click & Type**: `#cfField_contact_addressLine1` ➔ `1125 NE Penn Ave, Suite 314`
   * **Click & Type**: `#cfField_contact_city` ➔ `Bend`
   * **Select**: `#cfField_contact_state` ➔ `OR`
   * **Click & Type**: `#cfField_contact_zipCode` ➔ `97701`
   * **Click & Type**: `#cfField_contact_phone` ➔ `(541) 555-0314`
   * **Click & Type**: `#cfField_contact_emergencyName` ➔ `Victoria Kensington`
   * **Click & Type**: `#cfField_contact_emergencyPhone` ➔ `(541) 555-0315`
   * **Select**: `#cfField_contact_emergencyRelationship` ➔ `Daughter & Healthcare DPOA`
   * **Advance**: Click `button#cfBtn_nextPage` ➔ Transition to Page 3.
4. **Page 3 (Payers & Living Contract)**:
   * **Click & Type**: `#cfField_insurance_primaryPayer` ➔ `Medicare Part B (Oregon Noridian)`
   * **Click & Type**: `#cfField_insurance_policyNumber` ➔ `1EG4-TE5-MK72`
   * **Click & Type**: `#cfField_insurance_secondaryPayer` ➔ `Mutual of Omaha Plan F`
   * **Select**: `#cfField_contract_tier` ➔ `Touchmark Assisted Living Care Plan (Tier 2)`
   * **Advance**: Click `button#cfBtn_nextPage` ➔ Transition to Page 4.
5. **Page 4 (Medical History & Medications)**:
   * **Check Medical Conditions**: Check `#cfCond_hypertension`, `#cfCond_type2diabetes`, `#cfCond_cognitiveImpairment`.
   * **Document Prior Surgery**: Click `#cfField_surgical_history` ➔ `Right Total Hip Arthroplasty (2025)`.
   * **Enter Medications**:
     - Line 1: `Lisinopril 10mg Oral Tablet Daily (Morning)`
     - Line 2: `Metformin 500mg Oral Tablet Twice Daily (Morning & Evening)`
     - Line 3: `Donepezil 10mg Oral Tablet at Bedtime`
   * **Advance**: Click `button#cfBtn_nextPage` ➔ Transition to Page 5.
6. **Page 5 (Safety Screening & Risk Gates)**:
   * **Wandering / Elopement Risk**: Check `[x] Yes — Resident exhibits sundowning agitation and wander risk`. Triggers blocker `BLOCK-AL-ELOPE`.
   * **Morse Fall Scale**: Check `[x] Morse Score: 45 (High Risk - front-wheeled walker)`.
   * **Allergies**: Check `#cfField_safety_allergyRows_nkda` (*"Affirms no known drug allergies"*).
   * **Advance**: Click `button#cfBtn_nextPage` ➔ Transition to Page 6.
7. **Page 6 (Consents & Electronic Signature)**:
   * **Check Consents**: Check `#cfConsent_treatment`, `#cfConsent_hipaa`, `#cfConsent_polstDNR`.
   * **Sign Electronic Attestation**: Type `#cfField_signature` ➔ `Victoria Kensington (DPOA for Harrison Kensington)`.
   * **Submit**: Click `button#cfBtn_submitForm`.
   * **Response**: Submission successful (`status: 200 OK`). Resident created in Enterprise Master Index (`EMPI: TM-MP-001`). Card lands in Lane 1 with `⚠ 1 Blocker(s): BLOCK-AL-ELOPE`.

---

## Stage 2: Practice 1 — Touchmark Assisted Living & Care (`AL_CARE`)

> ### 🔒 [SYNC-BARRIER: stage_2_assisted_living] · Dwell: ~50.0s
> * **Visual Anchor**: Touchmark Assisted Living & Care (`/ui/kanban.html` & eMAR / ADL forms).
> * **Practice ID**: `99000000-0000-0000-0000-000000000010`.
> * **Spoken Narration**: *"In Assisted Living, staff verifies the resident elopement sensor before administering scheduled morning medications and completing the Oregon daily living acuity assessment."*

### Step 2.1: Blocker Resolution & Check-In
1. **Switch Practice**: Set session to `Touchmark Assisted Living & Care`.
2. **Open Kanban**: Navigate to `/ui/kanban.html`.
3. **Locate Harrison Kensington**: Card displayed in Lane 5 (`Intake Incomplete`) with `⚠ BLOCK-AL-ELOPE`.
4. **Clinical Verification**: Nurse Sarah Jenkins enters sensor confirmation: `Wander-Guard Bracelet WG-314-BND active; perimeter beacon paired`.
5. **Clear Blocker**: Click `button#btn_resolve_blocker`. Card advances to Lane 6 (`Ready for Care`).

### Step 2.2: Bedside 4-Pass eMAR Review (`touchmark_al_emar_pass_cf`)
1. **Open Form**: Launch `/ui/cf.html?formType=touchmark_al_emar_pass_cf`.
2. **Select Resident**: Type `Harrison Kensington` (Suite 314).
3. **Verify Scheduled Passes**:
   * `08:00 AM (Morning Pass)`:
     - `Lisinopril 10mg Tablet`: Click checkmark. Document vitals: BP `126/80`, HR `72`. Status: `GIVEN`.
     - `Metformin 500mg Tablet`: Click checkmark. Administered with breakfast. Status: `GIVEN`.
   * `12:00 PM (Noon Pass)`: Status: `SCHEDULED`.
   * `05:00 PM (Evening Pass)`: `Metformin 500mg Tablet`. Status: `SCHEDULED`.
   * `09:00 PM (Bedtime Pass)`: `Donepezil 10mg Tablet`. Status: `SCHEDULED`.
4. **Nurse Attestation**: Check dual-witness box. Enter nurse signature `Sarah Jenkins, RN` with witness `Rebecca Lin, RN`.
5. **Save**: Click `button#cfBtn_saveEmarPass`. Commit to chart.

### Step 2.3: Oregon DHS 411-054 ADL Matrix (`touchmark_al_adl_tracking_cf`)
1. **Open Form**: Launch `/ui/cf.html?formType=touchmark_al_adl_tracking_cf`.
2. **Score 6 Domains**:
   * **Bathing**: Select `3 - Extensive Assistance` (Staff assists with shower chair transfer and back/lower extremity washing).
   * **Dressing**: Select `2 - Limited Assistance` (Prompts for appropriate clothing; staff assists with compression footwear).
   * **Mobility / Ambulation**: Select `2 - Limited Assistance` (Supervision and contact guard while utilizing rolling walker).
   * **Toileting**: Select `2 - Supervision` (Scheduled prompt schedule maintained every 3 hours).
   * **Eating**: Select `1 - Independent` (Self-feeds regular diet in campus dining room).
   * **Cognition / Memory**: Select `3 - Moderate Impairment` (Requires orientation cues; wandering beacon verified).
3. **Acuity Calculation**: System calculates total points: `13 points` ➔ **Acuity Tier 2 Escalation**.
4. **Save**: Click `button#cfBtn_saveAdlMatrix`. Care plan updated with automated apartment ledger rate.

---

## Stage 3: Practice 2 — Touchmark Outpatient Rehab & Therapy (`PT_REHAB`)

> ### 🔒 [SYNC-BARRIER: stage_3_rehab_therapy] · Dwell: ~50.0s
> * **Visual Anchor**: Touchmark Outpatient Rehab Clinic (`/ui/kanban.html` & PT forms).
> * **Practice ID**: `99000000-0000-0000-0000-000000000020`.
> * **Spoken Narration**: *"The physical therapist conducts the baseline functional evaluation in the therapy gym, establishing standardized balance scores and applying the CMS eight-minute rule calculation."*

### Step 3.1: Session Switch & Eligibility Verification
1. **Switch Practice**: Set session to `Touchmark Outpatient Rehab & Therapy`.
2. **Open Kanban**: Navigate to `/ui/kanban.html`.
3. **Review Card**: Harrison Kensington appears under Outpatient PT with Medicare Part B 270/271 verified active.
4. **Advance**: Move card to Lane 8 (`In Treatment`).

### Step 3.2: Physical Therapy Initial Evaluation (`touchmark_pt_eval_cf`)
1. **Open Form**: Launch `/ui/cf.html?formType=touchmark_pt_eval_cf`.
2. **Select Resident**: Harrison Kensington. Attending Therapist: `Dr. Marcus Vance, PT, DPT`.
3. **Clinical Diagnoses**:
   * Primary ICD-10: `R26.81` (Unsteadiness on feet).
   * Secondary ICD-10: `M62.81` (Muscle weakness, generalized).
4. **Objective Functional Tests**:
   * **Berg Balance Scale**: Enter `42 / 56` (Scores below 45 indicate significant fall risk).
   * **Timed Up and Go (TUG)**: Enter `14.4 seconds` (Normal elder threshold < 10 seconds).
   * **Right Hip Range of Motion**: Flexion `0 - 105 degrees`, Abduction `0 - 25 degrees`.
5. **Plan of Care & Frequency**:
   * Procedure Code: `CPT 97162` (Physical Therapy Evaluation - Moderate Complexity).
   * Prescribed Frequency: `2 times weekly for 6 weeks`.
6. **Submit**: Click `button#cfBtn_savePtEval`. Plan of Care locks for physician co-signature.

### Step 3.3: Therapy Daily SOAP Note & CMS 8-Minute Rule (`touchmark_therapy_soap_cf`)
1. **Open Form**: Launch `/ui/cf.html?formType=touchmark_therapy_soap_cf`.
2. **Document Daily Treatment Minutes**:
   * `CPT 97110` (Therapeutic Exercise - quad sets, seated band abduction, calf raises): Enter `23 minutes`.
   * `CPT 97112` (Neuromuscular Re-education - balance board, tandem stance weight shifting): Enter `15 minutes`.
3. **Automated CMS 8-Minute Math Engine**:
   * Total Timed Minutes: `38 minutes` (23 + 15).
   * Federal Range: `38 to 52 minutes` = **3 Billable Units**.
   * Discrete Unit Allocation:
     - `CPT 97110`: 2 Billable Units.
     - `CPT 97112`: 1 Billable Unit.
   * Medicare Therapy Cap Attestation: Check `#cfModifier_KX` (*"Services meet medical necessity exceptions criteria under Medicare Part B"*).
4. **Sign Note**: Enter signature `Dr. Marcus Vance, PT, DPT`. Save and commit encounter charges.

---

## Stage 4: Practice 3 — Touchmark Home Health (`HOME_HLTH`)

> ### 🔒 [SYNC-BARRIER: stage_4_home_health] · Dwell: ~45.0s
> * **Visual Anchor**: Touchmark Home Health Agency (`/ui/kanban.html` & OASIS-E form).
> * **Practice ID**: `99000000-0000-0000-0000-000000000030`.
> * **Spoken Narration**: *"Touchmark Home Health coordinates certified in-suite skilled care, completing the federal Start of Care dataset and establishing the sixty-day plan of care."*

### Step 4.1: Session Switch & Face-to-Face Certification
1. **Switch Practice**: Set session to `Touchmark Home Health`.
2. **Open Kanban**: Navigate to `/ui/kanban.html`.
3. **Verify Referral**: Harrison Kensington post-acute referral loaded.
4. **F2F Certification**: Statutory physician encounter verified on `2026-10-02` by `Dr. Rebecca Lin, MD` within mandatory 90-day window.

### Step 4.2: CMS OASIS-E Assessment & CMS-485 Plan (`touchmark_hh_oasis_cf`)
1. **Open Form**: Launch `/ui/cf.html?formType=touchmark_hh_oasis_cf`.
2. **Visiting Nurse**: `Elena Rostova, RN, BSN`.
3. **Enter OASIS-E Core Items**:
   * **M1000 (Inpatient Discharge)**: Select `1 - Hospital discharge within 14 days`.
   * **M1021 (Primary Diagnosis)**: Select `M62.81` (Muscle weakness).
   * **M1800 (Grooming)**: Select `1 - Able to groom self with supervision or assistance`.
   * **M1830 (Bathing)**: Select `3 - Participates in bathing entire body with caregiver assistance`.
   * **M1860 (Ambulation / Locomotion)**: Select `2 - Walks with assistance of another person and walker`.
4. **Homebound Verification**: Document that leaving home requires considerable, taxing effort and the assistance of a front-wheeled walker.
5. **CMS-485 Plan of Care**:
   * Skilled Nursing: 1x weekly for medication safety and post-surgical incision monitoring.
   * Home Physical Therapy: 2x weekly for apartment environmental hazard evaluation.
   * Episode: 60-day episodic certification window locked.
6. **Lock Dataset**: Click `button#cfBtn_lockOasisE`. System confirms zero fatal validation errors; PDGM revenue staging locked.

---

## Stage 5: Practice 4 — Touchmark Wellness & Active Life (`WELLNESS`)

> ### 🔒 [SYNC-BARRIER: stage_5_wellness] · Dwell: ~45.0s
> * **Visual Anchor**: Touchmark Wellness Pavilion (`/ui/cf.html?formType=touchmark_wellness_assessment_cf` & POS).
> * **Practice ID**: `99000000-0000-0000-0000-000000000040`.
> * **Spoken Narration**: *"At the Wellness Club, the director conducts the senior functional fitness screening before staff processes checkout through the point-of-sale terminal."*

### Step 5.1: Session Switch & Kiosk Liability Waiver
1. **Switch Practice**: Set session to `Touchmark Wellness & Active Life`.
2. **Member Verification**: Harrison Kensington (Suite 314).
3. **Kiosk Waiver**: Touchscreen annual hydrotherapy and fitness waiver attested.

### Step 5.2: Senior Longevity Assessment (`touchmark_wellness_assessment_cf`)
1. **Open Form**: Launch `/ui/cf.html?formType=touchmark_wellness_assessment_cf`.
2. **Wellness Director**: `Alex Rivera, MS, CSCS`.
3. **Functional Fitness Scoring (CPT 97750)**:
   * **30-Second Chair Stand**: Enter `11 completed repetitions` (Within normative range for 80-year-old male).
   * **2-Minute Step Test**: Enter `68 steps` (Cardiorespiratory benchmark).
   * **Grip Strength (Hand Dynamometer)**: Right `28 kg`, Left `26 kg`.
4. **Enrolled Amenity Program**:
   * `Aqua-Fit Senior Hydrotherapy Mobility (CPT 97113)`: Tuesdays & Thursdays @ 10:00 AM.
   * `Gentle Balance & Posture Conditioning`: Mondays @ 02:00 PM.
5. **Save**: Click `button#cfBtn_saveWellnessAssessment`.

### Step 5.3: Integrated Point-of-Sale Checkout (`pos_order_entry_cf`)
1. **Open POS Form**: Launch `/ui/cf.html?formType=pos_order_entry_cf`.
2. **Select Resident**: Harrison Kensington (Suite 314).
3. **Add Items**:
   * Item 1: `Aqua-Fit Hydrotherapy 10-Class Package` ➔ `$120.00`.
   * Item 2: `Personal Wellness Assessment (60 Min)` ➔ `$40.00`.
   * Subtotal: `$160.00`. Tax: `$0.00`. **Total Due: $160.00**.
4. **Select Payment Method**: `Square/Stripe POS In-Person Terminal`.
5. **Submit Payment**: Click `button#btn_process_pos`.
6. **Confirmation**: Status `APPROVED` (Auth: `#TX-314-POS-998`). Outstanding balance updates to **$0.00**. Receipt issued to resident account.

---

## Stage 6: Enterprise Closing & Audit Trail Reconciliation

> ### 🔒 [SYNC-BARRIER: stage_6_closing] · Dwell: ~30.0s
> * **Visual Anchor**: Touchmark Campus Command Center (`/ui/touchmark-dashboard.html`).
> * **Spoken Narration**: *"The enterprise console reconciles private care plans, therapy insurance claims, home health episodes, and retail sales, concluding the continuum on a single resident file."*

### Step 6.1: Cross-Practice Verification
1. **Navigate to Dashboard**: Open `/ui/touchmark-dashboard.html`.
2. **Inspect Shared EMPI Metrics**:
   * **Assisted Living**: Acuity Tier 2 confirmed with morning eMAR completed.
   * **Outpatient Rehab**: PT evaluation on file; 3 units billed under CMS 8-minute rule with KX modifier.
   * **Home Health**: OASIS-E Start of Care locked; 60-day CMS-485 Plan active.
   * **Wellness Club**: Functional longevity assessment documented; $160.00 package settled to zero balance.
3. **Audit Log Inspection**: Review system log confirming zero unaddressed compliance alerts, full data liquidity, and continuous audit integrity.
