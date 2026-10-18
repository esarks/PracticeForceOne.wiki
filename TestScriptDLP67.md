# PracticeForceOne® Master Video Training Specification: DLP 67 (Touchmark Continuum)
## Complete Atomic Stimulus-Response Clinical Lifecycle Script for Muse Video Synthesis

> **Authority**: PracticeForceOne Clinical Architecture, AgentDLP & AgentCF  
> **Scenario ID**: `DLP-SCR-67` / `DLP 67` (Touchmark Senior Living Continuum)  
> **Governing Framework**: Multi-Practice Connected Care Continuum (`MULTI-PRACTICE-CONTINUUM`)  
> **Category**: Multi-Discipline Senior Living, Rehabilitation, Home Health & Wellness  
> **Target Enterprise**: **Touchmark Senior Living Communities** (`org_id: 99000000-0000-0000-0000-000000000001`, Bend, OR)  
> **Connected Practices**:
> 1. **Touchmark Assisted Living & Care** (`AL_CARE` · `99000000-0000-0000-0000-000000000010`)
> 2. **Touchmark Outpatient Rehab & Therapy** (`PT_REHAB` · `99000000-0000-0000-0000-000000000020`)
> 3. **Touchmark Home Health** (`HOME_HLTH` · `99000000-0000-0000-0000-000000000030`)
> 4. **Touchmark Wellness & Active Life** (`WELLNESS` · `99000000-0000-0000-0000-000000000040`)  
> **Target Date**: **Sunday, October 11, 2026** (Revision 10/11/2026 Contiguous Schedule)  
> **Document Purpose**: Atomic, click-by-click stimulus-response specification for end-to-end multi-practice continuum video training. Demonstrates the complete connected patient lifecycle across all 4 practices on a shared Enterprise Master Patient Index (EMPI).

---

## 🔒 MANDATORY GOVERNANCE & AUDIO-VISUAL INVARIANTS (REVISION 10/11/2026)

1. **Zero Banned Words (`"record"` / `"records"`)**:
   * **NEVER** use the word `"record"` or `"records"` anywhere in spoken narration, audio manifests, or speech cues. (TTS engines mispronounce the verb as the noun "vinyl record").
   * Approved clinical alternatives: *"document"*, *"capture"*, *"enter"*, *"log"*, *"save"*, *"chart"*, or *"clinical chart"*.
2. **Neutral Action Narration (Never Speak Entered Values)**:
   * **NEVER** read out specific entered field values, vital statistics (blood pressure, heart rate, temperature, SpO2, pain scores), dates, phone numbers, addresses, lot numbers, doses, or dollar amounts in the spoken narrative.
   * Describe clinical actions neutrally so spoken audio never contradicts typed UI values.
3. **No Scheduling Pause**:
   * The scheduler modal must smoothly and immediately select provider, appointment type, calendar date, and slot upon opening without long dwell delays.
4. **Blocker Preservation & Front-Desk Quarantine**:
   * Pre-arrival clinical and regulatory blockers are **strictly preserved** through Registration Review (Lane 2) and Master Scheduling (Lanes 3 & 4).
   * Upon resident arrival, the card immediately quarantines in **Lane 5 (Intake Incomplete)** until staff completes on-camera verification and check-in attestation.

---

## Stage 0: Pre-Flight Environment Setup & Title Card Display

> ### 🔒 [SYNC-BARRIER: scene_00_title] · Dwell: ~30.0s
> * **Visual Anchor**: Full-Screen Aurora Gradient Title Card (`Scenario 67: Touchmark Senior Living Multi-Practice Continuum`).
> * **Badge**: `Rev 10/11/2026 · PracticeForceOne Master Clinical Governance Suite`.
> * **Spoken Narration**: *"PracticeForceOne clinical training suite, revision October eleventh, twenty twenty-six. Scenario sixty-seven demonstrates the multi-practice connected continuum across Touchmark Senior Living Communities, unifying Assisted Living, Outpatient Rehabilitation, Home Health, and Active Life Wellness on a single shared resident chart."*

---

## Act I: Unified Campus Command Center & 16-Lane Event Flow (00:00 – 00:30)
* **Visual Anchor**: Enterprise Multi-Practice Control Tower (`/ui/kanban.html`).
* **Stimulus**: Operator toggles campus overview filter displaying all 4 Touchmark practices simultaneously across the 16-lane event pipeline.
* **Response**: Real-time cards populate across Assisted Living (`TA`), Outpatient Rehab (`TR`), Home Health (`TH`), and Wellness (`TW`).
* **Narration**: *"The enterprise command center provides real-time operational visibility across all four campus practices, tracking patient progression from registration through clinical care and departure."*

---

## Act II: One Shared Patient Chart Across All 4 Practices (00:30 – 01:00)
* **Visual Anchor**: Unified Resident Master Patient Index (EMPI) View.
* **Stimulus**: Open resident chart. Inspect practice enrollment tabs displaying active care relationships in Assisted Living, Outpatient Rehab, Home Health, and Wellness.
* **Response**: Unified problem list, medication regimen, and advance directives synchronize across all practices without data siloing.
* **Narration**: *"The unified patient chart connects every clinical discipline to a single master file, maintaining longitudinal history, active medications, and safety precautions campus-wide."*

---

## Act III & IV: Practice 1 (Assisted Living & Care) — eMAR Pass & ADL Acuity (01:00 – 02:05)
* **Visual Anchor**: Touchmark Assisted Living & Care eMAR & ADL Tracking Console (`AL_CARE`).
* **Stimulus**: Review the 4-pass daily medication administration schedule. Conduct bedside verification for memantine and donepezil. Open Oregon DHS 411-054 6-domain ADL tracking grid (bathing, dressing, toileting, mobility, eating, cognition).
* **Response**: eMAR administration timestamped. System computes aggregate acuity score (14 points) and confirms Level of Care Tier 3 reclassification. Electronic referral routes to Outpatient Rehab.
* **Narration**: *"The nursing team confirms the four-pass daily medication administration schedule before documenting the six standard daily living activity domains under state regulatory guidelines."*

---

## Act V & VI: Practice 2 (Outpatient Rehab & Therapy) — PT Eval & 8-Min Rule (02:05 – 03:10)
* **Visual Anchor**: Touchmark Outpatient Rehab & Therapy Workstation (`PT_REHAB`).
* **Stimulus**: Open physical therapy evaluation encounter (`97162`). Document Berg Balance Scale baseline (38/56) and Timed Up and Go (15.4 seconds). Execute 38 minutes of timed treatment (Therapeutic Exercise `97110` and Therapeutic Activities `97530`).
* **Response**: Automated claims engine applies the CMS 8-Minute Rule, calculating 3 billable units (2 units `97110` + 1 unit `97530`). Appends statutory modifiers KX and GO. Generates compliant CMS-1500 professional claim.
* **Narration**: *"The physical therapist documents standardized functional balance scores and delivers thirty-eight minutes of timed therapy, prompting the coding engine to allocate three compliant units under federal guidelines."*

---

## Act VII: Practice 3 (Home Health) — OASIS-E & CMS-485 Plan of Care (03:10 – 03:40)
* **Visual Anchor**: Touchmark Home Health OASIS-E & Skilled Nursing Console (`HOME_HLTH`).
* **Stimulus**: Open Start of Care encounter (`G0162`). Validate 114 CMS OASIS-E items. Formulate 60-day episodic CMS-485 Plan of Care with physician co-signature routing.
* **Response**: OASIS validation engine confirms zero fatal logic errors. 60-day home health episode locks in database. Start of Care claim stages for PDGM submission.
* **Narration**: *"The home health specialist completes the comprehensive Start of Care assessment, locking the certified clinical dataset and establishing the sixty-day plan of care."*

---

## Act VIII: Practice 4 (Wellness & Active Life) — Fitness Assessment & POS (03:40 – 04:10)
* **Visual Anchor**: Touchmark Wellness & Active Life Pavilion (`WELLNESS`).
* **Stimulus**: Conduct Senior Longevity Functional Fitness Assessment (`97750`) and Warm-Water Aquatic Mobility Session (`97113`). Finalize session and open Point-of-Sale checkout. Process $160.00 payment via integrated Stripe terminal.
* **Response**: Transaction approved (`status: APPROVED`). Ledger updates with zero outstanding balance. Digital receipt issued. Card advances to Completed lane.
* **Narration**: *"The wellness director guides the senior functional fitness session before staff processes payment through the point-of-sale terminal, balancing the account to zero."*

---

## Act IX & X: Family Connect Portal, General Ledger & Audit Trail (04:10 – 05:00)
* **Visual Anchor**: Multi-Entity Accounting Journal, Family Portal & Audit Trail.
* **Stimulus**: Inspect consolidated campus ledger reflecting cash-pay care plans, Medicare Part B insurance claims, PDGM episodic revenue, and retail POS transactions. Review complete operational audit trail.
* **Response**: InterOpPulse™ FHIR engine validates data liquidity. RiskLens™ compliance engine reports zero unaddressed governance alerts across the campus continuum.
* **Narration**: *"The financial console reconciles private care plans, third-party insurance claims, and retail sales, concluding the full continuum workflow in the verified audit trail."*
