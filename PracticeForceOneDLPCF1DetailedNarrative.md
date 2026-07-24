# PracticeForceOne — DLPCF1 Detailed Narrative

**Last reviewed: 2026-07-24**

**Companion to:** [PracticeForceOneDLPCF1](<PracticeForceOneDLPCF1.md>) (the certification ledger — runs, pass/fail, defects)
**Owner:** AgentDLP (certification) · **Created:** 2026-07-11 · **Live build under narration:** 1713
**What this is:** the step-by-step operator's script for *Casey Winters'* first visit — every role, every screen, every form and field, in the order a real clinic performs them. Read the certification ledger for *whether* it works; read this for *how it is done*. Where a step runs on a classic surface pending its CF screen, the step is marked **INTERIM** (see the CF-screen coverage table in the ledger).

**The patient:** Casey Winters — new-ish patient, one commercial insurance, arriving for a problem visit (persistent cough).

**The canonical path (CORRECTED + EXPANDED, founder 2026-07-11 — the full clinic day, enrollment through revenue realization):**
`Patient Portal Enrollment (home) → Schedule (phone scheduler) → Appointment Search → Check-In → Eligibility → Rooming / Intake Encounter (Nurse) → Provider Encounter → Checkout (next appt? + payment?) → Charge Coding → Claim Scrubbing → Clearinghouse Submission (EDI) → Denial Processing & Resolution`

This corrects the earlier draft that stopped at one undifferentiated "Encounter": the real day has a **nurse/MA rooming + intake encounter** THEN a **separate provider encounter**; a **checkout** that both books the next appointment and collects patient payment; and the full **back-office revenue cycle** (coding → scrubbing → clearinghouse → denial resolution). See the [DLPCF1 ledger](<PracticeForceOneDLPCF1.md>) step table for the authoritative 14-step list; this narrative walks each with its role, screen, and fields.

---

# Part 1 — The Roles

A single clinic day touches seven staff roles plus the patient (Patient · Scheduler · Front Desk · Nurse/MA · Provider · Billing/Coder · Denials-AR · Administrator). PracticeForceOne models "who does what" three ways at once: **RBAC permissions** (what screens/APIs a login may touch), **the sidebar** (what a role sees, gated by those permissions), and **the Kanban lanes** (how work arrives at a role and moves between them). The Kanban board is the shared operational spine — each lane is owned by a role, and a card moving from one lane to the next *is* the hand-off between roles.

### 1.1 Patient (Casey)
- **Responsible for:** her own pre-visit work — confirming identity, entering demographics and insurance, acknowledging consents, before she arrives or from the waiting-room iPad.
- **System access:** the **Patient Portal only** (`/portal/*`). No clinic-side login, no chart, no Kanban. **Enrollment (brand-new patient):** New Patient Intake from her own computer at home — she has no login yet, so no kiosk code is possible (the code is an *existing-patient* check-in tool). **Check-in (once enrolled):** a **staff-issued 6-digit kiosk code** scoped to one appointment.
- **How the system is configured for her:** the portal check-in packet is a configurable questionnaire (`DYNAMIC_FORMS_CONFIGURATION`); her answers land in `portal-staff/check-in-submissions` for staff review, never directly onto the chart — a staff attestation gate stands between patient input and the medical record.
- **Kanban:** none. Her actions *produce* cards in staff lanes (a new-patient registration surfaces in `review_registration`; a submitted check-in packet raises a review chip).

### 1.1a Scheduler (phone booking — a distinct act from enrollment)
- **Responsible for:** booking the appointment for the patient, commonly by phone, after the patient has enrolled from home. Enrollment and scheduling are **separate acts by different actors** — the patient self-enrolls; the scheduler books.
- **System access:** Calendar, Patients, Visit TypesCF. Permission family: `appointments.*`, `patients.view`.
- **Kanban lanes:** feeds `patient_scheduled` (the appointments the front desk works day-of); may work `patient_needs_schedule` for appointment requests.

### 1.2 Front Desk (check-in / arrival / checkout)
- **Responsible for:** finding the patient day-of, issuing the iPad code, marking arrival, reviewing the submitted packet, promoting insurance to the chart, and — at the end — **checkout (booking the next appointment AND collecting patient payment/copay)**.
- **System access:** Calendar, Kanban, Patients, EligibilityCF, the portal-staff endpoints, Visit TypesCF. Permission family: `appointments.*`, `patients.view`, `portal.*`, `eligibility.view`.
- **Kanban lanes owned (front-desk view):** `review_registration` · `patient_needs_schedule` · `patient_scheduled` · `needs_pre_check_in` · `patient_arrived` · `insurance_exception` · `patient_balance` · `blocked_review`.
- **How work arrives:** appointments for the selected business date populate `patient_scheduled`; a submitted portal packet raises a review chip; marking arrival advances the card to `patient_arrived`, which is the clinical team's cue.

### 1.3 Medical Assistant / Nurse (rooming & intake)
- **Responsible for:** rooming the patient, reviewing the chart, taking vitals, reconciling meds/allergies, capturing the chief complaint — readying the visit for the provider.
- **System access:** Patient ChartCF, EncounterCF (intake sections), Kanban clinical view. Permission family: `patients.view`, `encounters.*`.
- **Kanban lanes owned (clinical view):** `ready_for_intake` (checked-in, ready to room) · `ready_to_encounter` (rooming/intake in progress) · shares visibility of `patient_arrived` and `insurance_exception`.
- **How work arrives:** a front-desk check-in moves the card into `ready_for_intake`; "Send to Room" advances it to `ready_to_encounter`; "Mark Ready for Provider" hands it to the provider lane.

### 1.4 Provider (the visit)
- **Responsible for:** the clinical encounter — history, exam, assessment, diagnosis coding, orders/prescriptions, the note, and signing.
- **System access:** EncounterCF (all pages), Patient ChartCF. Permission family: `encounters.*`, `patients.view`, plus prescribing gates (EPCS for controlled substances).
- **Kanban lanes owned (provider view):** `ready_for_provider` · `visit_in_progress`.
- **How work arrives:** "Mark Ready for Provider" surfaces the card in `ready_for_provider`; starting the encounter moves it to `visit_in_progress`; **Sign** closes clinical work and pushes the visit toward billing (`checked_out` → charge review).

### 1.5 Billing / Coder (charge coding → scrubbing → clearinghouse)
- **Responsible for:** the front of the revenue cycle — **code** the signed encounter (CPT/ICD linkage, validate against the charge master), **scrub** the claim (modifiers, payer rules, demographics — the clean-claim gate), and **submit** it to the **clearinghouse** via EDI.
- **System access:** Charge MasterCF, Claim ReviewCF, ClaimsCF, EDICF. Permission family: `claims.*`, `charge_review.*`.
- **Kanban lanes owned (billing view):** `ready_for_coding` · `ready_to_claim` · `claim_needs_scrub` · `ready_to_submit` · `payer_response`.
- **How work arrives:** signing an encounter creates the charge-review hand-off; the charge appears in `ready_for_coding`; it moves through scrub to `ready_to_submit`; submission sends it and it awaits `payer_response`.

### 1.5a Denials / AR Specialist (resolution — closing the revenue loop)
- **Responsible for:** working returned/denied claims to resolution — decode the denial reason, correct, appeal or resubmit; work aged receivables until the money is collected or written off.
- **System access:** Denials worklist, AR follow-up, ClaimsCF; Claim Status CodesCF **configures** the practice's denial/status vocabulary. Permission family: `claims.*`, `denials.*`.
- **Kanban lanes owned (denial/AR view):** `payer_response` · `denial_appeal` · `ar_follow_up`.
- **How work arrives:** a denied/underpaid claim surfaces in `payer_response`/`denial_appeal` with the decode + a deep link to the exact denial item; resolution updates AR.

### 1.6 Practice Administrator (configuration, not in the visit loop)
- **Responsible for:** the definitions the day runs on — visit types, claim status codes, providers, charge master, payers, and the CF form configurations themselves.
- **System access:** all CF config screens + `/api/form-configurations` (admin PUT / set-default / delete). Permission family: admin.
- **Kanban:** none in the visit loop — the admin configures the surfaces the other roles operate. **This is the zero-deploy power** (Part 3, step 7): the admin can relabel or repage a live CF form with no deploy.

**Role-to-lane hand-off chain (the spine of the demo):**
`Patient (enroll from home) → Scheduler (books) → Front Desk (arrived → checked-in) → Nurse/MA (rooming → ready for provider) → Provider (in progress → signed) → Front Desk (checkout: next appt + payment) → Billing (coding → scrub → clearinghouse) → Denials/AR (resolution)`

---

# Part 2 — Configuration that makes the day work

- **Kanban view per role:** the board filters lanes by the logged-in role (front_desk / clinical / provider / billing / all). A role sees its own queue by default; "All Work" aggregates. This is how a four-provider clinic keeps five roles out of each other's way on one board.
- **Business-date scoping:** the board shows the selected day's appointments; Appointment Search reveals matches outside the current view when a patient is searched.
- **CF forms are definitions, not code:** every "…CF" screen is a `pfo-cf-v1` JSON configuration bound to live tables. The administrator can change field labels, page layout, and paging live. New entity screens are added by writing a definition + a sidebar link — no deploy.
- **The patient/staff boundary:** patient portal answers are never written straight to the chart. They sit in a review queue; a front-desk attestation (Check-In Reviewed) promotes them. This is both a safety control and the demo's most human moment — staff sees what the patient entered before it becomes the record.

---

# Part 3 — The Journey, step by step

Each step: a header, then **Role**, **Screen**, **Forms & fields completed**, **What the system does**, and **Certification note**.

Each step: a header, then **Role**, **Screen**, **Forms & fields completed**, **What the system does**, and **Certification note**.

## Step 0 — Patient Portal Enrollment (from home)
**Role:** Patient (brand-new, on her own computer). **Screen:** Portal New Patient Intake (`/portal/portal-pages.html`, registration mode — reached from the login page's "New Patient Intake" gateway).
**Forms & fields completed:**
- **Clinic** — select the practice (required; carried into the wizard, portalpages07 fix).
- **Create your account:** email, password, confirm password.
- **About you:** legal name, date of birth, address, phone, marital status, language, gender identity, race, ethnicity.
- **Your insurance:** payer, member ID, group number, subscriber (name/DOB/relationship).
- (Appointment request is optional here — booking is usually the scheduler's job, Step 1.)
**What the system does:** creates the portal login and a **pending registration** the practice reviews before medical-record access opens; no chart yet.
**Certification note:** the gateway + clinic-carry is verified on live; full enrollment→review is a back-half certification target.

## Step 1 — Schedule
**Role:** Phone Scheduler (staff — NOT the patient). **Screen:** Calendar — **INTERIM** (SchedulingCF pending); Visit TypesCF supplies the visit-type vocabulary.
**Forms & fields completed (New Appointment):** Patient (typeahead), Provider, Start/End slot, **Visit Type** (from Visit TypesCF), Visit Reason.
**What the system does:** `POST /api/appointments` → `status=scheduled`; the card appears in Kanban `patient_scheduled` for the business date.
**Certification note:** PASS (INTERIM); Visit TypesCF confirmed feeding it.

## Step 2 — Appointment Search
**Role:** Front Desk. **Screen:** Kanban search — **INTERIM** (Appointment SearchCF pending); Calendar lookup is the alternate.
**Forms & fields completed:** type the patient name (either order, comma-insensitive); double-click the card to fill + select.
**What the system does:** filters the board to the patient and carries context forward.
**Certification note:** PASS (INTERIM) — ≤3 interactions.

## Step 3 — Check-In (patient kiosk + staff review)
**Role:** Patient (now an existing portal patient), then Front Desk. **Screen:** Portal kiosk check-in + Kanban card actions — **INTERIM** (Check-InCF pending).
**Forms & fields completed — PATIENT:** kiosk 6-digit code + birthdate to log in; then the check-in packet — demographics confirm, **insurance (payer / member ID / group / subscriber)**, allergies, medications, history, screenings, consents (checkboxes); **Send Check-In**.
**Forms & fields completed — FRONT DESK:** **Patient Arrived** (card action, first-click move + highlight); **Check-In Reviewed** (attest the packet).
**What the system does:** the packet lands in the review queue; **Check-In Reviewed promotes the patient's insurance answers to the chart** (encrypted; unknown payers promote cleanly via the D2 fix); card → `ready_for_intake`.
**Certification note:** PASS on 1713 — patient filled 96 fields; review promoted 3 insurance rows from HER answers.

## Step 4 — Eligibility
**Role:** Front Desk. **Screen:** **EligibilityCF**.
**Forms & fields completed:** find the patient; run/inspect the eligibility check on the **promoted primary insurance** (service type, coverage active, copay, deductible remaining).
**What the system does:** `POST /api/eligibility/check`; the row renders tied to the patient + promoted payer; failures surface loudly.
**Certification note:** PASS on 1713.

## Step 5 — Rooming / Intake Encounter (the nurse's initial encounter)
**Role:** Nurse / Medical Assistant. **Screen:** **Patient ChartCF** (review) + **EncounterCF** intake sections.
**Forms & fields completed:**
- **Room the patient** — "Send to Room" (card → `ready_to_encounter`); optional room number.
- **Review the chart** (ChartCF): demographics, promoted insurance, existing meds/allergies.
- **Vitals:** heart rate, systolic/diastolic BP, temperature, respiratory rate, O2 sat, weight, height (BMI computes).
- **Reconcile medications + allergies:** confirm/add/mark verified.
- **Chief complaint + intake history:** the reason for today's visit and the intake questions.
- **Mark Ready for Provider** (card → `ready_for_provider`).
**What the system does:** the intake data persists on the encounter; the visit is now teed up for the provider — a distinct hand-off, nurse → provider.
**Certification note:** vitals/chart render certified on 1713; rooming-as-a-distinct-step is a back-half re-run target.

## Step 6 — Provider Encounter
**Role:** Provider (MD/DO/NP/PA). **Screen:** **EncounterCF** (4 pages).
**Forms & fields completed:** review the nurse's intake; **ICD-10 diagnosis** (typeahead — "cough" → R05.9); **orders / eRx** (medication collection — add via typeahead, Edit, Remove/discontinue; **Send to Pharmacy**, EPCS-gated); **clinical note** (S/O/A/P); **Sign Encounter** (detail action, confirm — locks the note, E7 immutable) or **Save & Go to Kanban**.
**What the system does:** entries persist and re-read; **Sign** locks the note and transitions the visit toward `checked_out`, creating the charge-review hand-off.
**Certification note:** PASS on 1713 — dx/note/sign all certified.

## Step 7 — Checkout (next appointment + payment)
**Role:** Front Desk. **Screen:** **CheckoutCF pending** (@AgentCF, T23) — **INTERIM:** `checked_out` transition + charge hand-off.
**Forms & fields completed:**
- **Next appointment?** — if the provider ordered follow-up, book it now (carrying the patient from context — no re-search).
- **Payment?** — collect the patient's **copay / balance / today's payment** (amount, method); post it to the account.
- Complete the visit (status → `checked_out`).
**What the system does:** the visit closes clinically; any follow-up appointment is created; the patient payment is recorded; the charge moves to billing.
**Certification note:** INTERIM — `checked_out` + charge hand-off PASS; the **payment collection + follow-up-from-context are the newly-scoped parts**, certified when CheckoutCF lands.

## Step 8 — Charge Coding
**Role:** Coder / Biller. **Screen:** **Charge MasterCF** + **Claim ReviewCF**.
**Forms & fields completed:** code the signed encounter (CPT + ICD linkage); validate against the charge master; capture the charge.
**What the system does:** the encounter's charge appears in `ready_for_coding`; coding produces a claim-ready charge.
**Certification note:** Claim ReviewCF renders on 1713; coding depth is a back-half target.

## Step 9 — Claim Scrubbing
**Role:** Biller. **Screen:** **ClaimsCF** + scrub rules.
**Forms & fields completed:** run the claim through scrub (missing modifiers, payer-specific rules, demographic mismatches); fix flagged errors.
**What the system does:** the claim passes the **clean-claim gate** or surfaces named errors — no silent submission of a bad claim.
**Certification note:** newly scoped — first certification run pending.

## Step 10 — Clearinghouse Submission (EDI)
**Role:** Biller. **Screen:** **EDICF**.
**Forms & fields completed:** submit the scrubbed claim to the clearinghouse; confirm the acknowledgement.
**What the system does:** the claim transmits; EDI status + acknowledgement are recorded; the claim awaits payer response.
**Certification note:** EDICF renders on 1713; end-to-end submission is a back-half target.

## Step 11 — Denial Processing & Resolution
**Role:** Denials / AR Specialist. **Screen:** Denials worklist + AR follow-up (Claim Status CodesCF configures the statuses).
**Forms & fields completed:** open a denied/underpaid claim; **decode** the denial (CARC/RARC); correct; **appeal or resubmit**; drive it to a resolved status; work the AR balance.
**What the system does:** the denial surfaces with its decode + a deep link; resolution updates the claim status and AR — the revenue loop closes (paid or written off).
**Certification note:** newly scoped — first certification run pending; the denials/AR lanes exist on the classic board today.

## Step 12 — Zero-Deploy Configuration Proof (cross-cutting)
**Role:** Practice Administrator. **Screen:** `/api/form-configurations` (admin) + any CF screen to observe.
**Forms & fields completed:** PUT a CF definition with one label changed (raw UTF-8 bytes — PS 5.1 `ConvertTo-Json` corrupts); reload → the live form shows the new label; PUT the original back → state-neutral restore.
**What the system does:** the live UI changes with **zero code, zero deploy, zero recompile**.
**Certification note:** capability PROVEN standalone; the *in-journey* check is blocked by defect **CF1-D1** (carried-search row-click, @AgentCF) — re-certifies when D1 ships.

# Part 4 — Operator quick-reference (the demo cheat-sheet)

| Step | Role | Screen | The one thing they do |
|---|---|---|---|
| 0 | Patient (home) | Portal New Patient Intake | Pick clinic, create login, enter demographics + insurance |
| 1 | Phone Scheduler | Calendar (INTERIM) | Book the slot with a Visit Type |
| 2 | Front Desk | Kanban search (INTERIM) | Type the name (either order), double-click the card |
| 3 | Patient (kiosk) + Front Desk | Portal kiosk -> Kanban | Patient: code login + packet; staff: Arrived -> Check-In Reviewed (promotes insurance) |
| 4 | Front Desk | EligibilityCF | Run eligibility on the promoted coverage |
| 5 | Nurse / MA | ChartCF + EncounterCF | Room, vitals, reconcile meds/allergies, chief complaint -> Ready for Provider |
| 6 | Provider | EncounterCF | ICD-10 dx, orders/eRx, note, **Sign** |
| 7 | Front Desk | CheckoutCF (INTERIM) | Book next appointment + collect payment/copay -> checked_out |
| 8 | Coder/Biller | Charge MasterCF + Claim ReviewCF | Code the encounter, capture the charge |
| 9 | Biller | ClaimsCF | Scrub the claim (clean-claim gate) |
| 10 | Biller | EDICF | Submit to the clearinghouse |
| 11 | Denials/AR | Denials + AR lanes | Decode + resolve any denial; work the AR balance |
| 12 | Administrator | form-configurations | Relabel a live form, no deploy (zero-deploy proof) |

**Interim steps (classic surface pending its CF screen):** 1 Schedule · 2 Appointment Search · 3 Check-In (staff side) · 7 Checkout. **Newly-scoped (first cert run pending):** 5 Rooming distinct from 6 Provider · 7 Checkout PAYMENT · 9 Scrubbing · 10 Clearinghouse · 11 Denials. **Open demo-visible defects:** CF1-D1 (EncounterCF carried-search row-click, @AgentCF) · CF1-D3 (portal date-picker autofill, @AgentMR9). All certification status lives in the [DLPCF1 ledger](<PracticeForceOneDLPCF1.md>).

## Review Epilog — 2026-07-24

- Narrated against build 1713; live build is now **1943** (gate 251/251 GREEN). Operator script and role definitions remain accurate.
- Platform framing updated: PracticeForceOne is a **configurable healthcare app platform** — every CF screen described here is a definition executed by a runtime engine, not custom EHR code.
- CF1-D1 and CF1-D3 remain OPEN; the back-half (steps 8–11 Scrubbing/EDI/Denials) is certified in DLPCF13 18/18 on build 1783.
- The seven-role hand-off chain (Patient→Scheduler→Front Desk→Nurse→Provider→Billing→Denials) and the Kanban lane descriptions are current.
