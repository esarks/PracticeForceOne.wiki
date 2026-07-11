# PracticeForceOne — DLPCF1 Detailed Narrative

**Companion to:** [PracticeForceOneDLPCF1](<PracticeForceOneDLPCF1.md>) (the certification ledger — runs, pass/fail, defects)
**Owner:** AgentDLP (certification) · **Created:** 2026-07-11 · **Live build under narration:** 1713
**What this is:** the step-by-step operator's script for *Casey Winters'* first visit — every role, every screen, every form and field, in the order a real clinic performs them. Read the certification ledger for *whether* it works; read this for *how it is done*. Where a step runs on a classic surface pending its CF screen, the step is marked **INTERIM** (see the CF-screen coverage table in the ledger).

**The patient:** Casey Winters — new-ish patient, one commercial insurance, arriving for a problem visit (persistent cough).

**The canonical path (with the mandatory patient-portal + billing-tail extensions):**
`Schedule → Appointment Search → Patient Portal → Check-In → Eligibility → Patient Chart → Encounter → Checkout → Charge Review → Claims`

---

# Part 1 — The Roles

A single clinic day touches five staff roles plus the patient. PracticeForceOne models "who does what" three ways at once: **RBAC permissions** (what screens/APIs a login may touch), **the sidebar** (what a role sees, gated by those permissions), and **the Kanban lanes** (how work arrives at a role and moves between them). The Kanban board is the shared operational spine — each lane is owned by a role, and a card moving from one lane to the next *is* the hand-off between roles.

### 1.1 Patient (Casey)
- **Responsible for:** her own pre-visit work — confirming identity, entering demographics and insurance, acknowledging consents, before she arrives or from the waiting-room iPad.
- **System access:** the **Patient Portal only** (`/portal/*`). No clinic-side login, no chart, no Kanban. Reaches the portal either with her own account or a **staff-issued 6-digit kiosk code** scoped to one appointment.
- **How the system is configured for her:** the portal check-in packet is a configurable questionnaire (`DYNAMIC_FORMS_CONFIGURATION`); her answers land in `portal-staff/check-in-submissions` for staff review, never directly onto the chart — a staff attestation gate stands between patient input and the medical record.
- **Kanban:** none. Her actions *produce* cards in staff lanes (a submitted packet surfaces as a review item on the front-desk board).

### 1.2 Front Desk (registration / check-in / scheduling)
- **Responsible for:** scheduling, finding the patient day-of, issuing the iPad code, marking arrival, reviewing the submitted packet, promoting insurance to the chart, and — at the end — checkout.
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

### 1.5 Billing / Coder
- **Responsible for:** turning the signed encounter's charges into a clean claim — charge review, coding validation, claim submission.
- **System access:** Charge ReviewCF (Claim ReviewCF), ClaimsCF, EDICF. Permission family: `claims.*`, `charge_review.*`.
- **Kanban lanes owned (billing view):** `ready_for_coding` · `clinical_follow_up` (RCM-owned tasks) · the denial/AR lanes downstream.
- **How work arrives:** signing an encounter creates the charge-review hand-off; the charge appears in `ready_for_coding`; working it produces a claim visible on ClaimsCF.

### 1.6 Practice Administrator (configuration, not in the visit loop)
- **Responsible for:** the definitions the day runs on — visit types, claim status codes, providers, charge master, payers, and the CF form configurations themselves.
- **System access:** all CF config screens + `/api/form-configurations` (admin PUT / set-default / delete). Permission family: admin.
- **Kanban:** none in the visit loop — the admin configures the surfaces the other roles operate. **This is the zero-deploy power** (Part 3, step 7): the admin can relabel or repage a live CF form with no deploy.

**Role-to-lane hand-off chain (the spine of the demo):**
`Patient (portal) → Front Desk (scheduled → arrived → checked-in) → MA (rooming → ready for provider) → Provider (in progress → signed) → Billing (coding → claim)`

---

# Part 2 — Configuration that makes the day work

- **Kanban view per role:** the board filters lanes by the logged-in role (front_desk / clinical / provider / billing / all). A role sees its own queue by default; "All Work" aggregates. This is how a four-provider clinic keeps five roles out of each other's way on one board.
- **Business-date scoping:** the board shows the selected day's appointments; Appointment Search reveals matches outside the current view when a patient is searched.
- **CF forms are definitions, not code:** every "…CF" screen is a `pfo-cf-v1` JSON configuration bound to live tables. The administrator can change field labels, page layout, and paging live. New entity screens are added by writing a definition + a sidebar link — no deploy.
- **The patient/staff boundary:** patient portal answers are never written straight to the chart. They sit in a review queue; a front-desk attestation (Check-In Reviewed) promotes them. This is both a safety control and the demo's most human moment — staff sees what the patient entered before it becomes the record.

---

# Part 3 — The Journey, step by step

Each step: a header, then **Role**, **Screen**, **Forms & fields completed**, **What the system does**, and **Certification note**.

## Step 0 — Patient Portal Onboarding
**Role:** Patient (Casey), or Front Desk issuing the code.
**Screen:** `/portal/login.html` (Front Desk Code panel).
**Forms & fields completed:**
- **Front Desk (in Kanban, on Casey's scheduled/arrived card):** clicks **Get portal code** / **Create 6-Digit iPad Code** → the system returns a 6-digit code (`POST /api/portal-staff/check-in-code` with `{practiceId, appointmentId}`).
- **Patient (portal login, "Front Desk Code" form):**
  - **Six Digit Code** — the code from the front desk.
  - **Patient Birthdate** — a date field with a **required mm/dd/yyyy text entry** in front of the native picker (⚠ operator note: fill the visible mm/dd/yyyy box, not just the calendar — defect CF1-D3 covers the autofill edge here).
  - Button: **Continue**.
**What the system does:** `POST /api/portal/auth/kiosk-login {code, dateOfBirth, appointmentId}` establishes a scoped portal session and routes Casey straight to her check-in packet.
**Certification note:** PASS on 1713 — kiosk code → login → packet reached on the first click.

## Step 1 — Schedule
**Role:** Front Desk. **Screen:** Calendar (`practice-ehr-calendar.html`) — **INTERIM** (SchedulingCF pending @AgentCF); Visit TypesCF supplies the visit-type vocabulary.
**Forms & fields completed (New Appointment form):**
- **Patient** — typeahead (`appointmentPatientSearch`); pick Casey.
- **Provider** — the rendering/booking provider.
- **Start / End** — the slot (date + time).
- **Visit Type** — from Visit TypesCF (e.g. "Problem Visit"); the picker offers only bookable slot types.
- **Visit Reason** — free text ("Persistent cough").
**What the system does:** `POST /api/appointments` creates the appointment `status=scheduled`; it appears on the Kanban `patient_scheduled` lane for the business date.
**Certification note:** PASS (INTERIM) — booking succeeds; Visit TypesCF confirmed feeding it (11 configured types).

## Step 2 — Appointment Search
**Role:** Front Desk. **Screen:** Kanban search (`#kanbanSearch`) — **INTERIM** (Appointment SearchCF pending); Calendar lookup is the alternate.
**Forms & fields completed:**
- **Search box** — type the patient name in **either order** ("Winters Casey" or "Casey Winters"); matching is comma-insensitive.
- **Double-click the card** — fills the search with the canonical "Last, First" and selects the card (the 1709 fix).
**What the system does:** filters the board to Casey's card and carries her patient context forward to the EHR pages.
**Certification note:** PASS (INTERIM) — found + selected ≤3 interactions from either name order.

## Step 3 — Check-In (patient packet + staff review)
**Role:** Patient (packet), then Front Desk (arrival + review). **Screen:** Portal check-in (`/portal/check-in.html`) then Kanban card actions — **INTERIM** (Check-InCF pending).
**Forms & fields completed — PATIENT SIDE (the check-in packet, `#portalCheckInForm`, a configurable questionnaire):**
- **Demographics:** legal name, date of birth, address (line 1/2, city, state, ZIP), preferred phone, email, marital status, preferred language, gender identity, race, ethnicity.
- **Insurance (primary, and secondary/tertiary if applicable):** **Payer/Insurance company**, **Member ID**, **Group Number**, subscriber name, subscriber DOB, relationship to subscriber; "additional insurance?" status.
- **Medical:** allergies, current medications (name/dose/frequency), medical + surgical + family history, pharmacy preference.
- **Screenings & consents:** depression/suicide/fall-risk/etc. screenings; consent to treat, release of information, HIPAA acknowledgement, assignment of benefits, telehealth consent (checkboxes).
- Button: **Send Check-In**.
**Forms & fields completed — STAFF SIDE (Kanban, Casey's card):**
- **Patient Arrived** (card action) — moves the card to `patient_arrived` on the first click, highlight retained (1700 fix).
- **Check-In Reviewed** (packet review) — attests the submitted packet.
**What the system does:** the packet lands in `portal-staff/check-in-submissions`; **Check-In Reviewed promotes the patient's insurance answers to the chart** (`patient_insurances`, encrypted), resolving/creating the payer as needed (the payer_type fix, D2, makes unknown payers promote cleanly); the appointment advances to checked-in and the card moves to `ready_for_intake`.
**Certification note:** PASS on 1713 — Casey filled 96 fields herself; review promoted 3 insurance rows from HER answers (not staff entry).

## Step 4 — Eligibility
**Role:** Front Desk. **Screen:** **EligibilityCF** (`cf.html?formType=eligibility_cf`).
**Forms & fields completed:**
- **Search** — find Casey on the CF grid.
- Inspect / run the eligibility check on the **promoted primary insurance** (service type, coverage active, copay, deductible remaining).
**What the system does:** `POST /api/eligibility/check` records the result; the row renders on the EligibilityCF grid tied to Casey + the promoted payer. Failure states (inactive coverage) surface loudly rather than silently passing.
**Certification note:** PASS on 1713 — the check reflects the exact insurance the patient's packet produced.

## Step 5 — Patient Chart
**Role:** Medical Assistant. **Screen:** **Patient ChartCF** (`/ui/patient-chart-cf.html`, 7 pages).
**Forms & fields completed / reviewed:**
- **Search** → open Casey's chart.
- **Demographics page** — prefilled from her packet (name, DOB, contact).
- **Insurance page** — shows the promoted coverage.
- **Allergies / Medications pages** — reconcile (editable); mark Verified.
**What the system does:** renders the 7-page detail over the live patient record; edits round-trip through the CF bindings.
**Certification note:** PASS on 1713 — chart opens with real patient data across the pages.

## Step 6 — Encounter
**Role:** Provider. **Screen:** **EncounterCF** (`/ui/encounter-cf.html`, 4 pages).
**Forms & fields completed:**
- **Vitals page:** heart rate, systolic/diastolic BP, temperature, respiratory rate, O2 sat, weight, height (BMI computes).
- **Diagnoses:** ICD-10 **typeahead** — type "cough" by description, pick R05.9; code + description auto-fill; order.
- **Medications (collection):** add via typeahead; **Edit** an existing row (dose/frequency); **Remove/discontinue**; eRx draft + **Send to Pharmacy** (collection action; EPCS gate enforced for controlled substances).
- **Clinical Note:** Subjective / Objective / Assessment / Plan.
- **Detail action: Sign Encounter** (confirm) — locks the note (immutable, E7 contract); or **Save & Go to Kanban**.
**What the system does:** every entry persists and re-reads on the CF surface; **Sign** locks the note and transitions the visit toward `checked_out`, creating the charge-review hand-off.
**Certification note:** PASS on 1713 — vitals/note/diagnosis rendered; Sign detail action drove the encounter to checked_out.

## Step 7 — Zero-Deploy Configuration Proof (mid-journey)
**Role:** Practice Administrator. **Screen:** `/api/form-configurations` (admin) + EncounterCF to observe.
**Forms & fields completed:**
- **PUT the EncounterCF definition** with one field's label changed (raw UTF-8 bytes — PS 5.1 `ConvertTo-Json` corrupts the payload).
- Reload EncounterCF → the new label shows on the **live** form.
- **PUT the original definition** back → state-neutral restore.
**What the system does:** the live UI changes with **zero code, zero deploy, zero recompile** — CF's signature claim, demonstrated inside a real patient journey.
**Certification note:** capability PROVEN standalone; the *in-journey* check is currently blocked by defect **CF1-D1** (after a carried search, EncounterCF's filtered row-click is silently dead — filed to @AgentCF). Re-certifies the moment D1 ships.

## Step 8 — Checkout
**Role:** Front Desk. **Screen:** **CheckoutCF pending** (@AgentCF, T23) — **INTERIM:** kanban `checked_out` transition + Claim ReviewCF / ClaimsCF showing the visit's charge.
**Forms & fields completed (interim):**
- Complete the visit (status → `checked_out`); confirm the encounter's charge reached the billing hand-off.
**What the system does:** the visit reaches `checked_out`; a charge-review row exists for the encounter; the card leaves the clinical lanes for billing.
**Certification note:** PASS (INTERIM) — charge-review hand-off row FOUND; full step certifies when CheckoutCF lands.

## Step 9 — Charge Review
**Role:** Billing. **Screen:** **Claim ReviewCF** (`cf.html?formType=claim_review_cf`).
**Forms & fields completed:** open the encounter's charge; validate codes/amounts; advance it to a claim.
**What the system does:** the signed encounter's charge appears in `ready_for_coding`; working it produces a claim.
**Certification note:** renders on 1713; claim-conversion depth is a subsequent-run target.

## Step 10 — Claims
**Role:** Billing. **Screen:** **ClaimsCF** (`cf.html?formType=claims_cf`).
**Forms & fields completed:** confirm the claim exists with the correct patient + diagnosis linkage; (submission via EDICF is the downstream step).
**What the system does:** the claim is visible on the ClaimsCF grid, closing the clinical-to-revenue loop.
**Certification note:** ClaimsCF renders on 1713; end-to-end claim linkage is a subsequent-run target.

---

# Part 4 — Operator quick-reference (the demo cheat-sheet)

| Step | Role | Screen | The one thing they do |
|---|---|---|---|
| 0 | Front Desk → Patient | Kanban → Portal | Issue 6-digit code; patient logs in with code + DOB |
| 1 | Front Desk | Calendar (INTERIM) | Book the slot with a Visit Type |
| 2 | Front Desk | Kanban search (INTERIM) | Type the name (either order), double-click the card |
| 3 | Patient → Front Desk | Portal packet → Kanban | Patient fills packet; staff: Arrived → Check-In Reviewed (promotes insurance) |
| 4 | Front Desk | EligibilityCF | Run eligibility on the promoted coverage |
| 5 | MA | Patient ChartCF | Review chart, reconcile allergies/meds |
| 6 | Provider | EncounterCF | Vitals, ICD-10 dx, meds, note, **Sign** |
| 7 | Administrator | form-configurations | Relabel a live form, no deploy (zero-deploy proof) |
| 8 | Front Desk | CheckoutCF (INTERIM) | Complete visit → checked_out |
| 9 | Billing | Claim ReviewCF | Work the charge to a claim |
| 10 | Billing | ClaimsCF | Confirm the claim |

**Interim steps (classic surface pending its CF screen):** 1 Schedule · 2 Appointment Search · 3 Check-In (staff side) · 8 Checkout. **Open demo-visible defects:** CF1-D1 (EncounterCF carried-search row-click, @AgentCF) · CF1-D3 (portal date-picker autofill, @AgentMR9). All certification status lives in the [DLPCF1 ledger](<PracticeForceOneDLPCF1.md>).
