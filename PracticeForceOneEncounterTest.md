# Encounter Work & Clinical Intelligence Testing Guide (`EncounterTest.md`)

## Executive Summary

The **Encounter Work** tab (Tab 7) in the PracticeForceOne Electronic Health Record (EHR) is powered by the **Clinical Documentation Intelligence Engine (CDIE)**. Rather than forcing clinicians to fill out rigid, static checklists, the CDIE operates reactively: it reads the clinical encounter context (chief complaints, diagnoses, vitals, procedures, medications, consents, and allergies) and evaluates active practice rules in real time.

When an encounter is brand new or has no documented chief complaint/findings, it sits in an unevaluated **"Not Assessed"** state:
> *"This encounter has not been assessed, so nothing here can be relied on yet."*  
> *Encounter Progress: 0% of required work complete*  
> *Clinical Actions: nothing outstanding*

This guide provides concrete, step-by-step clinical workflows and test scenarios that **bring this encounter alive**, taking it from 0% "Not Assessed" through active blockers and guided resolutions, all the way to **100% "Ready to Sign"**.

---

## 1. What Are the Instructions Called? (Terminology & Architecture)

In this EHR and clinical architecture, instructions and clinical intelligence operate across distinct layers. Depending on whether you are speaking from the clinical, regulatory, or system perspective, here is what each component is called:

| Layer | Name | Description & Storage | Where It Appears in the UI |
|---|---|---|---|
| **Engine / Rules** | **CDIE Rules** *(or CDS Rules)* | **Clinical Decision Support / Documentation Inference Rules**. Coded logic rules (in PostgreSQL table `cdie_rules` evaluated by `CdieEvaluator.script`). Triggered by keyword matching, ICD-10 codes, or clinical state. | Evaluated via `POST /api/documentation/inference` |
| **UI Blocking Items** | **Clinical Actions** *(or Blockers)* | High-priority documentation requirements that **must be completed or clinically justified before signing**. Evaluated under `necessity: "required"`. | Red/pink alert banner: *"N items below are waiting on your judgment. You choose when to sign."* and the top card list. |
| **UI Quality Items** | **Suggested Actions** *(Care Gaps)* | Quality measures, HEDIS/MIPS care gaps, longitudinal health tracking, and coding completeness that are recommended but do not block encounter signature. | Under the **"Suggested"** accordion / lower card section. |
| **Data Contract** | **Encounter Obligations** | The data payload returned to the UI: divided into `primary` (blocking obligations) and `more` (suggested recommendations), tracked as `documentation_recommendation`. | Feeds the **Encounter Progress Bar** (e.g., `completed / (completed + open)`). |
| **Patient Post-Care** | **Post-Procedure Instructions** | Procedure-specific clinical directions given to aesthetic or surgical patients (e.g., botox aftercare, swelling management, sun avoidance, activity restrictions). Stored in `post_procedure_instructions` module. | Found in clinical notes and aesthetic documentation forms (`doc-*-default.json`). |
| **Discharge Summary** | **Discharge Instructions** | The legally formal post-visit care plan (`discharge_instructions` entity), containing diet, wound care, medication changes, and return precautions. | Managed via `/api/discharge-instructions`, signed by provider and patient. |
| **Patient Document** | **After-Visit Summary (AVS)** | The comprehensive, patient-friendly packet printed or sent to the patient portal containing visit notes, diagnoses, vital signs, upcoming appointments, and discharge instructions. | Launched via the **[After-Visit Summary]** encounter action button. |

---

## 2. The Four Encounter Readiness States

The CDIE evaluates every encounter into one of four distinct states:

```mermaid
stateDiagram-v2
    [*] --> NOT_ASSESSED: Blank Encounter / No Assessment
    NOT_ASSESSED --> BLOCKED: Enter Chief Complaint / Diagnoses
    BLOCKED --> READY_TO_SIGN: All Blockers Resolved or Dismissed
    READY_TO_SIGN --> COMPLETE: Provider Signs Encounter
    COMPLETE --> [*]
```

1. **`NOT_ASSESSED` (Yellow Banner)**:
   - *Message*: "This encounter has not been assessed, so nothing here can be relied on yet."
   - *Progress*: 0% complete.
   - *Cause*: Chief complaint is empty, or no rule evaluation has occurred.
2. **`BLOCKED` / `in_progress` (Rose/Red Banner)**:
   - *Message*: *"N items below are waiting on your judgment. You choose when to sign."*
   - *Progress*: 0% to 99% of required obligations complete.
   - *Cause*: Rules fired (e.g., missing Good Faith Exam, unrecorded Informed Consent, unverified allergies).
3. **`READY_TO_SIGN` (Green Banner)**:
   - *Message*: *"Everything required is documented. You can sign."*
   - *Progress*: 100% complete.
   - *Cause*: All required obligations have been completed, verified, or clinically dismissed.
4. **`COMPLETE` (Muted/Blue Banner)**:
   - *Message*: *"This encounter is signed and closed."*
   - *Cause*: Provider executed `Sign Encounter`. Note is locked and cryptographically attested.

---

## 3. Hands-On Test Scenarios

### Scenario 1: Awakening the Tab from "Not Assessed" to "In Progress"

**Objective**: Take an empty encounter from the inert "Not Assessed" state and watch the CDIE engine ignite.

1. Open an encounter (e.g., Paul Marshall, `2886ca75-fd0c-4192-81fe-c7948896cf7a` at ReCenter Oasis LLC).
2. Click **Tab 7: Encounter Work**.
   - **Baseline Observation**: Notice the yellow banner: *"Not Assessed — This encounter has not been assessed, so nothing here can be relied on yet."* with 0% progress.
3. Click **Tab 1: Encounter** (or Reason for Visit).
4. Locate the **Chief Complaint** field and type:
   ```text
   Botox for forehead wrinkles and glabellar frown lines
   ```
5. Click **[Save Encounter]** (or switch to **Tab 7: Encounter Work** and click **[Re-run rules]**).
6. **Expected Result**:
   - The yellow "Not Assessed" banner disappears.
   - A rose-tinted header appears: **"In Progress"** with the subtext: *"2 items below are waiting on your judgment. You choose when to sign."*
   - The **Encounter Progress** meter displays `0% of required work complete (0/2)`.
   - The **Clinical Actions** section populates with active blocker cards.

---

### Scenario 2: Triggering Aesthetics Rule Packs (ReCenter Oasis LLC)

**Objective**: Verify the specialized medspa/aesthetics clinical decision support rules.

When an aesthetics chief complaint or neuromodulator intent is detected, the CDIE fires specific high-liability safety rules:

#### A. Blocking Cards (Must be resolved to sign):
1. **Good Faith Exam (GFE) Missing (`AES-GFE-MISSING`)**:
   - *Title*: **Complete Good Faith Exam**
   - *Clinical Rationale*: A nurse practitioner, physician assistant, or physician must perform and document an in-person or synchronous telehealth Good Faith Exam before a patient's first neuromodulator or dermal filler treatment.
   - *Action button*: `Complete Exam` / `Save — the platform files the rest`.
2. **Informed Consent Required (`AES-INTENT-CONSENT-BEFORE-TREATMENT`)**:
   - *Title*: **Record Consent for Botox/Neurotoxin**
   - *Clinical Rationale*: Neuromodulators carry risks of ptosis, asymmetry, and bruising; a signed informed consent is legally required prior to injection.
   - *Action button*: `Record Consent`.

#### B. Suggested Cards (Quality & Longitudinal):
3. **Photographic Starting Point (`AES-INTENT-BASELINE-RECORD`)**:
   - *Title*: **Record the starting point (Before Photos)**
   - *Clinical Rationale*: Pre-treatment baseline photographs (resting and animated) are required for clinical comparison and liability protection.
4. **Dose Mapping & Injection Sites (`AES-INTENT-NEUROTOXIN`)**:
   - *Title*: **Record Dose Map & Injection Units**
   - *Clinical Rationale*: Exact injection pattern (frontalis, procerus, corrugators) and unit dosages (e.g., 20u total) must be logged.
5. **Product Lot Tracking (`AES-INTENT-INJECTABLE-LOT`)**:
   - *Title*: **Record Lot Number & Expiration Date**
   - *Clinical Rationale*: Required FDA drug tracking for biological toxins.

---

### Scenario 3: Fulfilling Obligations & Advancing the Progress Bar

**Objective**: Watch the Encounter Progress bar advance dynamically as clinical documentation is completed.

1. On the **Record Consent for Botox/Neurotoxin** card:
   - Click the action button **[Save — the platform files the rest]** (or navigate to Consents in Tab 7 and record a signed consent).
2. The card updates with a green checkmark indicating resolution.
3. Click **[Re-run rules]**.
4. **Expected Result**:
   - The **Encounter Progress** bar immediately updates:
     50% of required work complete (1/2).
   - The card transitions from the active list to the collapsed **"Completed"** section.
5. Next, resolve the **Good Faith Exam** obligation:
   - Attest or link a completed GFE evaluation for the patient.
   - Re-run rules.
6. **Expected Result**:
   - The banner turns bright green: **"Ready to Sign — Everything required is documented. You can sign."**
   - Progress bar fills to **100%**.
   - The **[Sign Encounter]** button in the header and footer is now fully unblocked.

---

### Scenario 4: Clinical Dismissal with Reasoning ("Doesn't apply?")

**Objective**: Test the clinical judgment override flow when a recommended action is clinically inappropriate for a specific visit.

1. Locate any active recommendation card (e.g., *Record the starting point* or *Record Dose Map*).
2. Click the small **"Doesn't apply?"** link at the bottom right of the card.
3. A clinical justification drawer or popover appears with the following options:
   - **Reason Code**: Select one:
     - `patient_refused` (*"Patient declined"* - e.g., refused baseline photographs)
     - `medical_exception` (*"Medical contraindication / exception"*)
     - `already_documented` (*"Documented in prior visit / external record"*)
     - `clinical_judgment` (*"Provider clinical judgment"*)
4. Enter a brief clinical note in the reasoning box:
   ```text
   Patient declined repeat baseline photos; 30-day baseline photo on file remains clinically valid.
   ```
5. Click **[Dismiss Recommendation]**.
6. **Expected Result**:
   - The card is immediately moved to the dismissed ledger.
   - The obligation is marked as satisfied with clinical exception.
   - If this was the last outstanding blocker, the status flips to **Ready to Sign**.

---

### Scenario 5: Medical / Chronic Care CDIE Rules (Primary Care & Multi-Specialty)

**Objective**: Verify chronic disease management, quality care gaps, and safety alerts.

1. Navigate to **Tab 3: Diagnoses**.
2. Enter ICD-10 code `I10` (Essential Hypertension) and click **[Add Diagnosis]**.
3. Re-run rules on Tab 7.
   - **Rule Fired**: `CLIN-HTN-CONTROL` (Hypertension Management).
   - **Expected Card**: *"Document Blood Pressure and Target Control"* — requires systolic and diastolic vitals within the current visit.
4. Add ICD-10 code `E11.9` (Type 2 Diabetes Mellitus without complications).
   - **Rules Fired**:
     - `CLIN-DM-HBA1C`: Quality measure prompting for HbA1c result within 3-6 months.
     - `CLIN-DM-FOOT`: Annual diabetic foot examination check.
     - `CLIN-DM-EYE`: Annual dilated retinal eye exam referral.
5. Navigate to **Medications** and add an active medication (e.g., *Lisinopril 10mg PO Daily*) without having documented patient allergies:
   - **Rule Fired**: `SAFE-ALLERGY-DOCUMENTED`.
   - **Expected Card**: *"Reconcile and Document Known Allergies"* — safety blocker preventing signature when medications are altered without verified allergies or "No Known Drug Allergies (NKDA)".

---

### Scenario 6: The Real-Time Flashing "Add Diagnosis" Button

**Objective**: Verify the visual cue that prevents clinicians from typing a diagnosis and navigating away without clicking Add.

1. Go to **Tab 3: Diagnoses**.
2. Look at the diagnosis input field and the adjacent **[Add Diagnosis]** button.
   - **Initial State**: The button is solid, styled per config (`btn-success` / emerald green), stationary with no animation.
3. Begin typing into the diagnosis input field (e.g., type `M54.5` or `Low back pain`):
   - **Expected Behavior**: As soon as the first character is typed (or selected from the ICD-10 typeahead dropdown), the **[Add Diagnosis]** button immediately begins **pulsating / flashing bright emerald green** with a glowing aura (`cf-btn-flash` keyframe animation).
4. Backspace all text so the input field is completely empty:
   - **Expected Behavior**: The flashing stops immediately; the button returns to static resting state.
5. Type `M54.5` again -> button begins flashing.
6. Click **[Add Diagnosis]**:
   - **Expected Behavior**: The diagnosis is appended to the patient's active diagnosis table, the text box clears automatically, and the button stops flashing.

#### Configuration Reference:
The flashing behavior is fully configurable in the JSON form schema (`form-configs/encounter-default.json` and `dynamic_forms_configuration` table) under `fields.diagnoses`:
```json
{
  "$field": "diagnoses",
  "addButton": {
    "label": "Add Diagnosis",
    "style": "success",
    "flashOnEntry": true
  }
}
```

---

### Scenario 7: Encounter Action Buttons Workflow Verification

**Objective**: Verify the exact button ordering, labels, and workflow integrations.

The encounter page toolbar strictly follows the user-defined sequence:

```
[ Back to Search ]  (Upper left back-navigation link)
---------------------------------------------------------------------------------------------------------
[ Save Encounter ]
[ Save Encounter & Kanban ]
[ Save & Ready for Provider ]
[ Sign Encounter ]
[ After-Visit Summary ]
[ Checkout ]
[ Patient Chart ]
[ Create Kanban Card ]
[ Kanban ]
```

#### Test Steps & Verifications:
1. **[Back to Search]**:
   - Click in header -> navigates safely back to `/ui/search.html` (or patient search view).
2. **[Save Encounter]**:
   - Saves all dirty form fields without changing workflow lane or leaving the page. Displays toast: *"Encounter saved."*
3. **[Save Encounter & Kanban]**:
   - Saves all form data, updates the visit, and redirects the clinician directly to `/ui/kanban.html`.
4. **[Save & Ready for Provider]**:
   - Used by medical assistants / rooming staff. Saves vitals and intake, transitions encounter workflow status to `ready_for_provider`, and moves the Kanban card to the **Procedure Ready** / **Ready for Provider** lane.
5. **[Sign Encounter]**:
   - Disabled/blocked if any required CDIE obligations remain open. Once obligations are satisfied, clicking prompts for provider PIN / signature attestation, stamps cryptographic hash and timestamp, locks form fields, and moves status to `COMPLETE`.
6. **[After-Visit Summary]**:
   - Launches the modal or standalone `/ui/cf.html?form=after-visit-summary-default` pre-populated with visit diagnoses, instructions, and medications ready for printing or portal delivery.
7. **[Checkout]**:
   - Direct link to the checkout desk view (`ready_for_checkout`), creating billing ledger entries and opening payment collection.
8. **[Patient Chart]**:
   - Opens the patient's complete longitudinal record (`/ui/patient-chart-cf.html?patientId=...`) in a new tab or drawer without losing encounter state.
9. **[Create Kanban Card]**:
   - Opens the manual task creator modal to attach an ad-hoc staff follow-up card to this encounter or patient.
10. **[Kanban]**:
    - Direct navigational link back to the practice's active operational board (`/ui/kanban.html`).

---

### Scenario 8: The On-Demand [Re-run rules] Button

**Objective**: Verify manual rules engine re-evaluation.

1. Navigate to **Tab 7: Encounter Work**.
2. Locate the **[Re-run rules]** button (styled with the refresh icon).
3. Open Developer Tools (F12) -> Network tab.
4. Click **[Re-run rules]**.
5. **Expected Technical Verification**:
   - A `POST` request is dispatched to `/api/documentation/inference`.
   - Server responds `200 OK` with updated recommendations array.
   - The UI re-renders the cards and progress meter instantly without a full page reload.

---

## 4. Troubleshooting & Developer Notes

### 1. "Not Assessed" Banner Will Not Clear
- **Cause**: The CDIE evaluator requires the staff session to have an active practice selected.
- **Fix**: Ensure `POST /api/auth/session/practice` has been called with the active practice ID (`practiceId`).

### 2. Kanban Count vs Dashboard Count Discrepancy
- **Cause**: If multiple duplicate portal registrations or patient records exist with the same name in the same lane (e.g., multiple prospective submissions for the same patient), `KanbanCollapse.reduce()` applies `oneCardPerPatientPerLane` to collapse them into a single surviving card with a `+N more in this lane` badge.
- **Verification**: Ensure `kanban-collapse.js` includes `oneCardPerPatientPerLane(list)` so the Dashboard's `/api/workflow/board` projection count matches the Kanban board's card count to the exact integer.

---

## 5. Summary Test Verification Matrix

| Step | Action | Expected Visual & Functional Result | Pass/Fail |
|---|---|---|:---:|
| **1** | Open blank encounter | Tab 7 shows yellow "Not Assessed" banner, 0% progress | [ ] |
| **2** | Enter Aesthetics Chief Complaint | Tab 7 flips to Rose "In Progress", GFE and Consent blockers appear | [ ] |
| **3** | Type into Diagnosis input | **[Add Diagnosis]** button pulses bright green with aura | [ ] |
| **4** | Click **[Add Diagnosis]** | Diagnosis added to table, input cleared, flashing stops | [ ] |
| **5** | Resolve Consent obligation | Progress meter jumps from 0% to 50% | [ ] |
| **6** | Dismiss GFE with clinical note | Reason recorded, card moves to dismissed, progress hits 100% | [ ] |
| **7** | Verify Header Banner | Changes to Green "Ready to Sign" | [ ] |
| **8** | Verify Button Sequence | Matches `Back to Search` -> `Save` -> `...` -> `Kanban` | [ ] |
| **9** | Click **[After-Visit Summary]** | AVS generated with diagnoses, treatments, and instructions | [ ] |
| **10** | Check Board vs Dashboard | Total card counts match exactly (e.g., 45 = 45) | [ ] |
