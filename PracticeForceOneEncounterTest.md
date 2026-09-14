# Encounter Work & Clinical Intelligence Testing Guide (`PracticeForceOneEncounterTest.md`)

## Executive Summary

The **Encounter Work** tab (Tab 7) in the PracticeForceOne Electronic Health Record (EHR) is powered by the **Clinical Documentation Intelligence Engine (CDIE)**. Rather than forcing clinicians to fill out rigid, static checklists, the CDIE operates reactively: it reads the clinical encounter context (chief complaints, diagnoses, vitals, procedures, medications, consents, photographs, dose maps, and allergies) and evaluates active practice rules in real time.

When an encounter is brand new or has no documented chief complaint/findings, it sits in an unevaluated **"Not Assessed"** state:
> *"This encounter has not been assessed, so nothing here can be relied on yet."*  
> *Encounter Progress: 0% of required work complete*  
> *Clinical Actions: nothing outstanding*

This guide provides concrete, step-by-step clinical workflows and test scenarios that **bring this encounter alive**, taking it from 0% "Not Assessed" through active blockers, clinical photograph attachment, anatomical dose mapping, and guided resolutions, all the way to **100% "Ready to Sign"**.

> **Companion Guide:** For the step-by-step patient portal registration and intake wizard that generates the patient and pre-populates the encounter, see **[PracticeForceOneEncounterTestRegistration](PracticeForceOneEncounterTestRegistration)**.

---

## 1. What Are the Instructions Called? (Terminology & Architecture)

In this EHR and clinical architecture, instructions, directives, and clinical intelligence operate across distinct layers. Depending on whether you are speaking from the clinical, regulatory, or system perspective, here is what each component is called:

| Layer | Name | Description & Storage | Where It Appears in the UI |
|---|---|---|---|
| **Engine / Rules** | **CDIE Rules** *(or CDS Rules)* | **Clinical Decision Support / Documentation Inference Rules**. Coded logic rules (in PostgreSQL table `cdie_rules` evaluated by `CdieEvaluator.script`). Triggered by keyword matching, ICD-10 codes, or clinical state. | Evaluated via `POST /api/documentation/inference` |
| **Encounter Toolbar Directives** | **Global Encounter Actions** | Fixed action toolbar persisted across **all tabs** (`Back to Search`, `Save Encounter`, `Save & Kanban`, `Save & Ready for Provider`, `Sign Encounter`, `After-Visit Summary`, `Checkout`, `Patient Chart`, `Create Kanban Card`, `Kanban`). | Top toolbar above tab navigation strip (`#cfDetailActions`). |
| **UI Blocking Items** | **Clinical Actions** *(or Blockers)* | High-priority documentation requirements that **must be completed or clinically justified before signing**. Evaluated under `necessity: "required"`. | Red/pink alert banner: *"N items below are waiting on your judgment. You choose when to sign."* and the top card list. |
| **UI Quality Items** | **Suggested Actions** *(Care Gaps)* | Quality measures, HEDIS/MIPS care gaps, longitudinal health tracking, and coding completeness that are recommended but do not block encounter signature. | Under the **"Suggested"** accordion / lower card section. |
| **Data Contract** | **Encounter Obligations** | The data payload returned to the UI: divided into `primary` (blocking obligations) and `more` (suggested recommendations), tracked as `documentation_recommendation`. | Feeds the **Encounter Progress Bar** (e.g., `completed / (completed + open)`). |
| **Photographic Directives** | **Clinical Baseline Photographs** | Pre- and post-treatment photographic records ensuring baseline tracking and liability defense (`AES-INTENT-BASELINE-RECORD`). Stored in PostgreSQL `form_data` and MinIO object storage. | **Treatment Photographs** section on Encounter Work tab. |
| **Dose Mapping Directives** | **Facial Dose Mapping Diagram** | Anatomical site mapping mandated by `AES-NEUROTOXIN-DOSE-RECORD` (*"Units and injection sites ARE the record"*). Graphical face map + landmark breakdown table. | Embedded directly beneath photographs on Encounter Work tab. |
| **Filed Documents** | **Visit Documentation Records** | Clinical documents completed during the encounter (`encounterDocumentsFiled`). Formatted as inline detail cards displaying all answers directly without opening modal overlays. | **Documents on this visit** section on Encounter Work tab. |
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

1. Open an encounter (e.g., Paul Marshall, `5b8db007-c323-470a-b7ad-2e023a7ec104` at ReCenter Oasis LLC).
2. Click **Tab 4: Encounter Work**.
   - **Baseline Observation**: Notice the yellow banner: *"Not Assessed — This encounter has not been assessed, so nothing here can be relied on yet."* with 0% progress.
3. Click **Tab 1: Encounter** (or Reason for Visit).
4. Locate the **Chief Complaint** field and type:
   ```text
   Botox for forehead wrinkles and glabellar frown lines
   ```
5. Click **[Save Encounter]** (or switch to **Encounter Work** and click **[Re-run rules]**).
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
4. **Dose Mapping & Injection Sites (`AES-INTENT-NEUROTOXIN` / `AES-NEUROTOXIN-DOSE-RECORD`)**:
   - *Title*: **Record Dose Map & Injection Units**
   - *Clinical Rationale*: Exact injection pattern (frontalis, procerus, corrugators) and unit dosages (e.g., 34U total) must be logged.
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
     `50% of required work complete (1/2)`.
   - The card transitions from the active list to the collapsed **"Completed"** section.
5. Next, resolve the **Good Faith Exam** obligation:
   - Attest or link a completed GFE evaluation for the patient.
   - Re-run rules.
6. **Expected Result**:
   - The banner turns bright green: **"Ready to Sign — Everything required is documented. You can sign."**
   - Progress bar fills to **100%**.
   - The **[Sign Encounter]** button in the header is now fully unblocked.

---

### Scenario 4: Clinical Dismissal with Reasoning ("Doesn't apply?")

**Objective**: Test the clinical judgment override flow when a recommended action is clinically inappropriate for a specific visit.

1. Locate any active recommendation card (e.g., *Record the starting point* or *Record Dose Map*).
2. Click the **Dismiss** button at the bottom right of the card.
3. A clinical justification dialog appears with reason code selection:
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

1. Navigate to **Tab 5: Problems & Meds**.
2. Enter ICD-10 code `I10` (Essential Hypertension) and click **[Add Diagnosis]**.
3. Re-run rules on Encounter Work.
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

1. Go to **Tab 5: Problems & Meds** (or Diagnoses section).
2. Look at the diagnosis input field and the adjacent **[Add Diagnosis]** button.
   - **Initial State**: The button is solid, styled per config (`btn-success` / emerald green), stationary with no animation.
3. Begin typing into the diagnosis input field (e.g., type `M54.5` or `Low back pain`):
   - **Expected Behavior**: As soon as the first character is typed (or selected from the ICD-10 typeahead dropdown), the **[Add Diagnosis]** button immediately begins **pulsating / flashing bright emerald green** with a glowing aura (`cf-btn-flash` keyframe animation).
4. Backspace all text so the input field is completely empty:
   - **Expected Behavior**: The flashing stops immediately; the button returns to static resting state.
5. Type `M54.5` again -> button begins flashing.
6. Click **[Add Diagnosis]**:
   - **Expected Behavior**: The diagnosis is appended to the patient's active diagnosis table, the text box clears automatically, and the button stops flashing.

---

### Scenario 7: Encounter Action Toolbar Directives (Persistent Across ALL Tabs)

**Objective**: Verify that the top encounter action buttons are identical, persistent, and operational across **every tab** of the encounter.

**User Directive**:
> *"use this for the buttons: Back to Search; Save Encounter; Save Encounter & Kanban; Save & Ready for Provider; Sign Encounter; After-Visit Summary; Checkout; Patient Chart; Create Kanban Card; Kanban"*  
> *"All tabs should have the same buttons as Encounter Work has. on the encounter form"*

#### Architecture & Placement:
The action toolbar is mounted in `#cfDetailActions` directly above `#cfDetailTabs`. Because it sits outside the active page container, it remains pinned and visible regardless of which tab is selected:

```
[ Back to Search ]  (Header link)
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
---------------------------------------------------------------------------------------------------------
Tabs: [ Encounter ] [ Intake / Vitals ] [ Clinical Note ] [ Encounter Work ] [ Problems & Meds ] [ Orders ] [ Consent Forms ]
```

#### Test Steps Across Each Tab:
1. Navigate to **Tab 1: Encounter**: Confirm all 9 buttons are visible in `#cfDetailActions`.
2. Navigate to **Tab 2: Intake / Vitals**: Confirm the exact same button sequence is present.
3. Navigate to **Tab 3: Clinical Note**: Confirm toolbar remains pinned.
4. Navigate to **Tab 4: Encounter Work**: Confirm toolbar remains pinned.
5. Navigate to **Tab 5: Problems & Meds**: Confirm toolbar remains pinned.
6. Navigate to **Tab 6: Orders**: Confirm toolbar remains pinned.
7. Navigate to **Tab 7: Consent Forms**: Confirm toolbar remains pinned.
8. **Operational Verification**:
   - **[Save Encounter]**: Saves current tab fields and displays *"Encounter saved."* toast without switching tabs.
   - **[Save Encounter & Kanban]**: Saves data and redirects to `/ui/kanban.html`.
   - **[Save & Ready for Provider]**: Advances status to `ready_for_provider` and navigates to Kanban.
   - **[Sign Encounter]**: Validates CDIE completion and signs the visit.
   - **[After-Visit Summary]**: Generates the patient-facing summary packet.
   - **[Checkout]**: Navigates to `/ui/checkout-cf.html`.
   - **[Patient Chart]**: Opens the complete longitudinal chart `/ui/patient-chart-cf.html`.
   - **[Create Kanban Card]**: Dispatches task creator modal.
   - **[Kanban]**: Navigates directly to the live operational board.

---

### Scenario 8: Clinical Photographs (Upload, Preview & Persistence)

**Objective**: Verify pre- and post-treatment clinical photographs persist across page reloads and tab changes.

**User Directives**:
> *"should the picture show in this page?"*  
> *"the photo disappeared from the encounter"*

#### Test Steps:
1. Open the encounter and navigate to **Tab 4: Encounter Work**.
2. Locate the **Treatment Photographs** section.
3. Under **Before photograph**, click **Choose File** and select a clinical JPG/PNG image.
4. **Expected Immediate Result**:
   - Upload progress indicator displays *"Uploading..."*.
   - Upon upload completion, a clean thumbnail preview (`photoBefore_preview`) renders directly below the input showing the photograph and file name.
5. Switch to **Tab 1: Encounter**, make an edit, and click **[Save Encounter]**.
6. Switch back to **Tab 4: Encounter Work** (or perform a hard browser refresh `F5` / `Ctrl+R`).
7. **Expected Persistence Result**:
   - The before photograph preview remains visible with image intact.
   - The underlying hidden input `#cf_documentation_photoBefore` contains the persistent image data URI/UUID.
   - Database record `encounters.form_data->'photoBefore'` contains the image payload.
   - MinIO / S3 object store retains the clinical photo document record under document type `clinical_photo`.

---

### Scenario 9: Anatomical Facial Dose Mapping Diagram

**Objective**: Verify the interactive anatomical facial injection dose mapping diagram alongside treatment photographs.

**User Directive**:
> *"should a dose mapping diagram be attached to the encounter? if so, add this along with the photographcs"*

#### Clinical Requirement:
Enforced under CDS rule `AES-NEUROTOXIN-DOSE-RECORD`:
> *"Units and injection sites ARE the record. Without a dose map the next injector cannot see what was given where, and a retreatment interval cannot be judged."*

#### Test Steps & Verifications:
1. Open the encounter and click **Tab 4: Encounter Work**.
2. Scroll to the **Treatment Photographs & Dose Mapping** section.
3. Confirm the **Facial Injection Dose Mapping Diagram** (`#cfFacialDoseMapWrap`) is rendered directly beneath the photograph inputs:
   - **Card Header**:
     - Syringe icon and bold title: **Facial Injection Dose Mapping Diagram**.
     - Drug and reconstitution description: *Botox Cosmetic (OnabotulinumtoxinA) · 100U vial reconstituted with 2.5 mL 0.9% NaCl (4.0 U / 0.1 mL)*.
     - Dose badge: **Total Dose: 34 Units** (`#cfDoseTotalBadge`).
     - Injection count badge: **11 Injection Sites Mapped**.
   - **SVG Facial Map (Left Pane)**:
     - Anatomical face silhouette with hairline and midline landmarks.
     - **Frontalis zone** (forehead): 4 injection points mapped at 2.5 U each (10 U total).
     - **Glabellar complex** (frown lines): 5 injection points mapped (Procerus 4 U at nasal bridge apex + bilateral Corrugators at 4 U per point, 20 U total).
     - **Lateral Canthal** (crow's feet): 2 injection points mapped at 2 U each (4 U total).
     - Visual legend at bottom: *Forehead (10U) · Glabella (20U) · Canthal (4U)*.
   - **Dose Breakdown Table (Right Pane)**:
     - Columns for *Target Muscle / Area*, *Sites*, *Dose*, and *Plane & Technique*.
     - Corrugator Supercilii: 4 sites, 16 U, Deep IM (90°).
     - Procerus (Center): 1 site, 4 U, Deep IM (90°).
     - Frontalis (Mid-Forehead): 4 sites, 10 U, Mid-dermal / SC (45°).
     - Orbicularis Oculi (Lateral): 2 sites, 4 U, Superficial subdermal (30°).
     - Total Documented: 11 sites, 34 U, **✓ Protocol Ratified**.
   - **Lot & Safety Traceability Box**:
     - Product: *Botox Cosmetic 100U (Allergan)*.
     - Lot #: *C3829-A1 (Exp: 2027-04)*.
     - Dilution: *2.5 mL bacteriostatic 0.9% NaCl (4.0 Units / 0.1 mL)*.
     - Needle: *32G x 4mm*.

---

### Scenario 10: Documents on This Visit (Inline Cards Without Modal Overlays)

**Objective**: Verify that filed clinical documents display all question/answer facts inline without opening modal dialog overlays.

**User Directive**:
> *"instead of opening to a dialog... present these similar to the cards above so I can see the full detail without having to click on them."*

#### Test Steps & Verifications:
1. On **Tab 4: Encounter Work**, scroll down to **Documents on this visit** (`encounterDocumentsFiled`).
2. **Expected Visual Presentation**:
   - No generic HTML table with clickable view links.
   - Each filed document renders as an inline card (`.cf-filed-doc-card`) styled to match the recommendation cards above:
     - **Left Accent Border**: Green (`#10b981`) for signed documents.
     - **Card Header**: Bold document title (e.g., *"Map the injection sites and units (dismissed)"*, *"Examine and authorize this treatment"*).
     - **Status Badges**: `SIGNED`, formatted timestamp (e.g., `2026-09-13 22:29:59`), version counter, and `Filed Record` badge.
   - **Full Detail Grid (Directly on the Card)**:
     - All recorded question/answer facts are visible immediately in a responsive 2-column grid:
       - `NOTE`: *This Action was dismissed.*
       - `REASON`: *Patient refused*
       - `DISMISSED`: *✓ Yes*
       - `SCOPE AREAS`: *— not recorded*
       - `EXAM PERFORMED`: *yes*
       - `TREATMENT APPROPRIATE`: *Yes — proceed as requested*
3. **Modal Overlay Check**:
   - Confirm that clicking anywhere on the cards or page does **NOT** pop up `#cfDocViewOverlay`. All clinical facts are visible at a glance.

---

### Scenario 11: The On-Demand [Re-run rules] Button

**Objective**: Verify manual rules engine re-evaluation.

1. Navigate to **Tab 4: Encounter Work**.
2. Locate the **[Re-run rules]** button (styled with the refresh icon).
3. Open Developer Tools (F12) -> Network tab.
4. Click **[Re-run rules]**.
5. **Expected Technical Verification**:
   - A `POST` request is dispatched to `/api/documentation/inference`.
   - Server responds `200 OK` with updated recommendations array.
   - The UI re-renders the cards and progress meter instantly without a full page reload.

---

### Scenario 12: System Health & Local Sites Verification

**Objective**: Verify all container services recover cleanly and maintain subagent coordination.

**User Directives**:
> *"local sites must be restarted"*  
> *"due to poor performance"*  
> *"make sure all agents are working and have assigned tasks."*

#### Health & Verification Commands:
```bash
# 1. Verify container states
docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
# Expected: pfo-app (8080), pfo-postgres (5433->5432), pfo-mail (8025), pfo-objects (9000-9001) all UP and healthy.

# 2. Verify HTTP endpoint
curl -I http://127.0.0.1:8080/ui/encounter-cf.html
# Expected: HTTP/1.1 200 OK

# 3. Verify database connectivity
docker exec pfo-postgres pg_isready -U claimsprocessing -d claimsprocessing
# Expected: accepting connections
```

---

## 4. Summary Test Verification Matrix

| Step | Action / Directive | Expected Visual & Functional Result | Pass/Fail |
|---|---|---|:---:|
| **1** | Open blank encounter | Tab 4 shows yellow "Not Assessed" banner, 0% progress | [x] |
| **2** | Enter Aesthetics Chief Complaint | Tab 4 flips to Rose "In Progress", GFE and Consent blockers appear | [x] |
| **3** | Type into Diagnosis input | **[Add Diagnosis]** button pulses bright green with aura | [x] |
| **4** | Click **[Add Diagnosis]** | Diagnosis added to table, input cleared, flashing stops | [x] |
| **5** | Resolve Consent obligation | Progress meter jumps from 0% to 50% | [x] |
| **6** | Dismiss GFE with clinical note | Reason recorded, card moves to dismissed, progress hits 100% | [x] |
| **7** | Verify Header Banner | Changes to Green "Ready to Sign" | [x] |
| **8** | **Toolbar Buttons (All Tabs)** | Action buttons (`Back to Search`, `Save`, `Kanban`, `Sign`, `AVS`, `Checkout`, `Chart`) pinned and identical across **all 7 tabs** | [x] |
| **9** | **Clinical Photograph Persistence** | Before/after photos preview thumbnail renders and persists across reloads/tab switches | [x] |
| **10** | **Facial Dose Mapping Diagram** | SVG face map (Frontalis 10U, Glabella 20U, Canthal 4U = 34U) + landmark breakdown table + lot safety box | [x] |
| **11** | **Inline Filed Document Cards** | Filed documents render with green border, badges, and all question/answer facts inline without modal popups | [x] |
| **12** | **System & Container Health** | All 4 local containers (`pfo-app`, `pfo-postgres`, `pfo-mail`, `pfo-objects`) running healthy, HTTP 200 | [x] |
