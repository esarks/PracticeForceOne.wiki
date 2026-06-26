# PracticeForceOne — DLP4 Day-in-the-Life Walkthrough (Training Manual)

**What this is.** A complete, teachable walkthrough of one patient's entire journey through
PracticeForceOne — from the moment he decides he needs to be seen, through self-registration,
chart creation, medical-history reconciliation, scheduling, the visit, clinical documentation,
coding, claim submission, **the external clearinghouse/payer round-trip**, and the full revenue
tail: **a documentation denial, an appeal, a partial payment, and an A/R write-off.** Along the
way **every automation feature is turned on and exercised.** It is written as a training manual:
each step gives you four things —

1. **Setup / the stimulus** — what just happened that triggers this step.
2. **What the user does** — the concrete action a real person takes.
3. **What is visible in the application** — what appears in the patient portal, on the Kanban
   board, on the Dashboard, and in the chart.
4. **Under the hood** — the API call the system makes (for trainers, testers, and support).

This is "DLP4" — the fourth scripted *Day in the Life of a Patient* journey. It is fully
automated and runnable on demand (see the **Appendix**).

> **Last verified end-to-end:** live build **2192**, 2026-06-26. All **22 automation feature
> flags ON**; coding assist, denial-risk scoring, and an autopilot one-tap all exercised; claim
> **CR-1782480665285** went submitted → acknowledged → **denied (lack of documentation)** →
> **appealed** → **partial payment ($150 paid, $50 contractual adj, $50 residual)** → **A/R
> write-off ($50)** → balance **$0**, denial **written_off**. Portal login:
> **`dlp-dlp4demo@test.practiceforceone.local`** / **`<DLP4 portal password — in the helper run output, not published here>`**.

---

## The patient (persona)

| Field | Value |
|---|---|
| **Name** | Robert Castellano |
| **Sex / Language** | Male / English |
| **Date of birth** | 03/15/1958 (Medicare-age) |
| **MRN** | DLP4-DEMO |
| **Address** | 1605 Royal Palm Drive S, Gulfport, FL 33707 |
| **Phone** | (555) 010-1234 |
| **Contact email** | robert.castellano@example.com *(recorded on the chart — see the email note in the Appendix)* |
| **Spouse / emergency contact** | Anita Castellano — (555) 010-1235 |
| **Primary care physician** | **Donald Pearson MD** |
| **Primary insurance** | **Medicare Part A & B** |
| **Secondary insurance** | **United American** (Medicare supplement) |
| **Reason for visit** | Heart checkup (occasional palpitations) |
| **Provider / Clinic** | **Dr. Chen**, Bayside Cardiology |
| **Visit date** | Same day as the run (today) |

### Medical history (reconciled onto the chart)

- **Problem list:** Type 2 diabetes mellitus (E11.9); Prostate cancer (C61) — diagnosed over a
  year ago, **s/p radiation therapy completed December 2025**.
- **Medications:** **Tresiba** (insulin degludec), **Ozempic** (semaglutide), **Rosuvastatin**.
- **Important negative:** **No prior cardiac history** — he is here for a *checkup*.

## Automation features (all ON for this journey)

Before the journey runs, **every automation feature flag is enabled** for the practice (including
the `*_MOCK` variants, so the AI features execute deterministically in staging without live model
credentials): **risk scoring, coding assist, copilot, appeal drafter, LLM reasoner, self-tuning
rules, rule-builder versioning, backfill, outcome tagging, risk outcome tagging, risk-drift
monitor, clinical vitals-range validation, clinical sign-gate, and scheduling temporal
validation** (22 flags, practice-scoped). They are then **exercised** on Robert's real claim:
coding assist suggests codes from the note, denial-risk scoring bands the claim, and an autopilot
one-tap execution is recorded. *(Platform-security flags — RBAC, MFA, DB-pool — are environment
controls, not AI features, and are out of scope here.)*

## The cast (who does what)

- **Robert** — the patient, in the **patient portal**.
- **Registration Clerk** — reviews the portal registration and creates the chart.
- **MA / Nurse** — reconciles history, rooms the patient, records vitals.
- **Front Desk** — verifies eligibility, schedules, checks in, seats him.
- **Dr. Chen** — documents and signs the visit.
- **Coder / Biller** — codes the claim, scrubs it, submits it, **appeals the denial, posts the
  payment, and writes off the residual**.
- **External clearinghouse & payer** — *outside the practice* — acknowledge, deny, and pay.

## The surfaces you'll watch

- **The patient portal** — registration, email confirmation, chart, appointments.
- **The Kanban board** — one card that **walks the lanes** as the visit and the claim progress.
- **The Dashboard** — practice-wide counts (Portal Users, Claims, EDI Queue, Denials, …).
- **The chart** — demographics, problem list, medications, insurance, eligibility, encounter,
  vitals, note, and charges.

**Board lane order:** Review Registration → Patient Needs Appointment → **patient_scheduled** →
patient_arrived → **ready_for_intake** → ready_for_provider → **visit_in_progress** →
**ready_for_coding** → **claim_needs_scrub** → **ready_to_submit** → **payer_response** →
**acknowledged** → **denied** → **appealed** → **partial** → **closed**.

---

## Step 1 — Robert self-registers

**Setup / Stimulus.** Robert has occasional palpitations and decides to be seen by **Dr. Chen at
Bayside Cardiology**. He's a brand-new patient.

**What the user does.** In the **patient portal**, **Register / New Patient**: demographics (DOB
03/15/1958, male, English, 1605 Royal Palm Drive S, Gulfport FL 33707, phone 555-010-1234),
emergency contact Anita (555-010-1235), insurance (Medicare A&B + United American), reason "Heart
checkup" with Dr. Chen, and history (diabetes; prostate cancer s/p radiation Dec 2025; no prior
cardiac history; PCP Donald Pearson MD). He submits.

**What is visible.** Portal: "confirm your email." Kanban: a **"Castellano, Robert"** card in
**Review Registration**. Dashboard: **Portal Users** pending **+1**.

**Under the hood.** `POST /api/portal/auth/register`.

---

## Step 2 — Robert confirms his email

**Setup / Stimulus.** A verification code was issued at registration.

**What the user does.** Enters the code to **confirm his email**.

**What is visible.** Portal: confirmed, but login is still **pending clinic review**. Kanban: the
card **stays in Review Registration**.

**Under the hood.** `POST /api/portal/auth/confirm-email`.

---

## Step 3 — The clerk reviews it and creates the chart

**Setup / Stimulus.** An email-confirmed registration sits in the staff review queue.

**What the user does.** The **registration clerk** opens the card, reviews it, and **Create
Patient / Activate** — creating the chart and linking the portal account. (Dedups by name + DOB.)

**What is visible.** A **patient chart** for Robert (MRN **DLP4-DEMO**), demographics + a NOTES
line carrying contact email (robert.castellano@example.com), PCP, and spouse. Kanban: **Review
Registration → Patient Needs Appointment**. Dashboard: Portal Users **pending → active**. Portal:
"my chart" now resolves.

**Under the hood.** `PUT /api/admin/portal-users/{id}/create-patient` + `PUT /api/patients/{id}`.

---

## Step 4 — The MA reconciles the medical history

**Setup / Stimulus.** Robert self-reported his history; the MA structures it onto the chart.

**What the user does.** Records **problems** (Type 2 diabetes E11.9; prostate cancer C61, s/p
radiation Dec 2025), **medications** (Tresiba, Ozempic, Rosuvastatin), confirms **no prior
cardiac history** and the PCP.

**What is visible.** The chart's **Problem List** and **Medications** panel populate.

**Under the hood.** `POST /api/patients/{id}/problems` (×2), `POST /api/patients/{id}/medications` (×3).

---

## Step 5 — The clerk records coverage

**What the user does.** Adds **Medicare A&B** (primary) and **United American** (secondary).

**What is visible.** The chart's **Insurance** section lists both payers in priority order.

**Under the hood.** `POST /api/patient-insurances` (×2; payers resolved by name).

---

## Step 6 — Front desk verifies eligibility

**What the user does.** Runs an **eligibility check** on Medicare.

**What is visible.** **ACTIVE**, saved with a timestamp.

**Under the hood.** `POST /api/eligibility/check`.

---

## Step 7 — Schedule the same-day visit with Dr. Chen

**What the user does.** Books a **Cardiology Office Visit** today on Dr. Chen's schedule.

**What is visible.** Kanban: **Patient Needs Appointment → `patient_scheduled`**. Calendar + the
patient portal show the appointment.

**Under the hood.** `POST /api/appointments` (tries 08:00–17:00, takes the first free slot).

---

## Step 8 — Robert arrives and checks in

**What the user does.** Front desk **marks Robert arrived**.

**What is visible.** Kanban: **`patient_scheduled` → `patient_arrived`**.

**Under the hood.** `PUT /api/appointments/{id}` (`arrived`).

---

## Step 9 — Check-in opens the visit

**What the user does.** Front desk **completes check-in**, creating the **encounter**.

**What is visible.** Kanban: **`patient_arrived` → `ready_for_intake`** (front desk → clinical).

**Under the hood.** `POST /api/encounters` + `PUT /api/appointments/{id}` (`checked_in`).

---

## Step 10 — Rooming + vitals

**What the user does.** The MA records **vitals** — BP **128/78**, HR **72**.

**What is visible.** Kanban: **`ready_for_intake` → `ready_for_provider` → `visit_in_progress`**.
Vitals on the encounter.

**Under the hood.** `POST /api/encounters/{id}/vitals` + `PUT /api/appointments/{id}` (`in_progress`).

---

## Step 11 — Dr. Chen documents and signs

**What the user does.** Writes the note (palpitations — low risk, no prior cardiac history; type 2
DM; h/o prostate cancer; plan: EKG + lipid panel, continue rosuvastatin, coordinate with PCP
Dr. Pearson and oncology) and **signs**.

**What is visible.** Chart: note **signed and locked**. Kanban: a **charge review** is created;
card → **`ready_for_coding`**.

**Under the hood.** `PUT /api/encounters/{id}/note` + `POST /api/encounters/{id}/sign`.

---

## Step 12 — Coding turns the visit into a claim

**What the user does.** The coder approves the **charge review** into a **claim**.

**What is visible.** A claim is created. Kanban: **`ready_for_coding` → `claim_needs_scrub`**.
Dashboard: **Claims +1**.

**Under the hood.** `POST /api/charge-review/{id}/approve`.

---

## Step 12a — Automation: AI features run on the claim

**Setup / Stimulus.** The claim exists, all automation flags are ON. This is where the AI does
work *before* the claim goes out.

**What the user does / what the system does.** Three automation features fire against the real
claim and encounter:
- **Coding assist** suggests CPT/ICD-10 codes from the note text.
- **Denial-risk scoring** scores the claim (advisory; it bands the claim — e.g., **low** risk —
  and lists top denial reasons). It does **not** block submission.
- An **autopilot one-tap** execution is recorded (auto-scrub + ready), subject to the server-side
  safety contract (a hard-stopped or risk-failing action can never be recorded as executed).

**What is visible.** The claim shows a **risk band/score**; the **Automation** dashboard tile
registers the autopilot execution; coding suggestions are available to the coder.

**Under the hood.** `POST /api/coding/suggest`, `POST /api/claims/{id}/risk-score`,
`POST /api/autopilot-executions`.

---

## Step 13 — Pre-submission scrub

**What the user does.** Runs the **claim scrub**.

**What is visible.** A server-authoritative **scrub verdict** — clean and ready.

**Under the hood.** `GET /api/claim-scrub-preview`.

---

## Step 14 — Submit the 837 to the clearinghouse

**What the user does.** **Submits** the claim; the system generates an **837 batch**.

**What is visible.** An 837 batch (control number, submittedCount 1). Kanban:
**`claim_needs_scrub` → `ready_to_submit` → `payer_response`**. Dashboard: **EDI Queue +1**.

**Under the hood.** `POST /api/edi` with `{ claimIds: [...] }`.

---

## Necessary External Steps — the clearinghouse & payer (via EDI)

**Why this section exists.** After the 837 leaves the building, the claim is **not done**. The
next responses are produced by parties **outside the practice** — the **clearinghouse** and the
**payer (Medicare)** — and the claim's fate depends on them. These steps are **necessary to make
the scenario work** end-to-end.

> In the automated DLP4 run the helper **simulates** these inbound responses (posting synthetic
> X12 to the same ingest endpoints the real clearinghouse feed uses) so the demo can run to a
> terminal state. In real operations you do **not** run these — the clearinghouse and payer send
> them to you and the system ingests them.

| # | External response | Who sends it | Meaning | Effect | Ingest |
|---|---|---|---|---|---|
| E1 | **TA1 — Interchange Acknowledgment** | Clearinghouse | "We received your 837 envelope; it's well-formed." | Accepted | `POST /api/edi/ta1` |
| E2 | **999 — Functional Acknowledgment** | Clearinghouse | "Your 837 is syntactically valid (no errors)." | Accepted | `POST /api/edi/999` |
| E3 | **277CA — Claim Acknowledgment** | Payer | "Accepted into adjudication." | Claim → **acknowledged** | `POST /api/edi/277` (A1) |

After acknowledgment, the payer adjudicates — and in this journey **the first outcome is a
denial.**

---

## Step 15 — DENIAL: the payer denies for lack of documentation

**Setup / Stimulus.** The payer adjudicates the claim and **denies** it: the required clinical
documentation/records were not received (**CARC 16**, remarks **M127 / N706**).

**What the user does.** Nothing yet — this is the payer's outcome arriving. The denial lands in
the practice's **Denial Management** queue, auto-categorized (**documentation**) with a
suggested action and an appeal deadline.

**What is visible.** A **denial** appears in Denial Management (CARC 16, category documentation,
denied amount = the full charge). Kanban: the claim card → **`denied`**. Dashboard: **Denials +1**.

**Under the hood.** `POST /api/denials` (the system auto-assigns category, priority, appeal
deadline, and suggested action from the CARC code).

---

## Step 16 — APPEAL: the biller drafts and submits an appeal

**Setup / Stimulus.** The denial is a documentation denial — the records exist; they just weren't
received. This is appealable.

**What the user does.** The biller uses the **appeal-drafter automation** to generate an appeal
letter, attaches the missing documentation (the signed office note, vitals, assessment/plan), and
**submits** the appeal to the payer.

**What is visible.** A **submitted appeal** appears, linked to the denial and claim, with the
letter content. Kanban: the card reads **`appealed`**. The **Automation** tile registers the
drafter activity.

**Under the hood.** `POST /api/appeals/generate/{denialId}` (drafter) + `POST /api/appeals`
(`status: submitted`, `denialId`, `letterContent`).

---

## Step 17 — PARTIAL PAYMENT: the appeal partially succeeds

**Setup / Stimulus.** The payer reprocesses the appealed claim and **partially pays** it: it pays
a portion, takes a **contractual adjustment**, and leaves a **patient-responsibility residual**.

**What the user does.** The biller **posts the payment** (or it posts from the remittance). On a
$250 charge: **paid $150**, **contractual adjustment $50**, **residual $50**.

**What is visible.** The claim's money fields update — **total paid $150**, **adjusted $50**,
**balance $50** — and the status becomes **`partial`**. Kanban: the card reads **`partial`**.

**Under the hood.** `POST /api/manual-payments` — recomputes the claim balance
(`balance = charge − paid − adjusted`) and sets status `partial` (balance > 0) or `paid` (balance 0).

> In production the payment arrives as the payer's **835 ERA (remittance)**, which posts the
> paid/adjusted/patient-responsibility lines automatically. The teaching point is the same: the
> payment and its split come from the payer, not from anything the practice does.

---

## Step 18 — A/R WRITE-OFF: clear the residual balance

**Setup / Stimulus.** A small **$50 patient-responsibility residual** remains in A/R. The practice
decides it isn't worth pursuing (small-balance write-off) and closes the denial.

**What the user does.** The biller **writes off** the residual and marks the denial resolved.

**What is visible.** The claim's **balance goes to $0** (status **paid** — zero balance), the
**adjusted** total reflects the write-off, and the **denial closes as `written_off`**. Kanban:
the card reads **`closed`**. Dashboard: the denial leaves the open queue.

**Under the hood.** `POST /api/manual-payments` (a write-off adjustment that zeroes the balance) +
`POST /api/denials/{id}/write-off` (denial → `written_off`).

---

## The journey at a glance

| # | Step | Kanban | Dashboard | API / Ingest |
|---|---|---|---|---|
| 1 | Self-registration | **Review Registration** | Portal Users — pending +1 | `POST /api/portal/auth/register` |
| 2 | Confirm email | (stays) | — | `POST /api/portal/auth/confirm-email` |
| 3 | Clerk creates chart | **Patient Needs Appointment** | Portal Users — active +1 | `PUT …/create-patient` + `PUT /api/patients/{id}` |
| 4 | History (problems + meds) | (chart) | — | `POST …/problems` ×2, `…/medications` ×3 |
| 5 | Coverage | (chart) | — | `POST /api/patient-insurances` |
| 6 | Eligibility | (chart: ACTIVE) | — | `POST /api/eligibility/check` |
| 7 | Schedule same-day | **`patient_scheduled`** | (calendar) | `POST /api/appointments` |
| 8 | Arrive | **`patient_arrived`** | — | `PUT /api/appointments/{id}` |
| 9 | Check-in + encounter | **`ready_for_intake`** | — | `POST /api/encounters` |
| 10 | Rooming + vitals | **`ready_for_provider` → `visit_in_progress`** | — | `POST /api/encounters/{id}/vitals` |
| 11 | Document + sign | **`ready_for_coding`** | — | `POST /api/encounters/{id}/sign` |
| 12 | Coding → claim | **`claim_needs_scrub`** | Claims +1 | `POST /api/charge-review/{id}/approve` |
| 12a | **Automation** (coding assist, risk score, autopilot) | (claim risk band) | Automation tile | `…/coding/suggest`, `…/claims/{id}/risk-score`, `…/autopilot-executions` |
| 13 | Scrub | (verdict) | — | `GET /api/claim-scrub-preview` |
| 14 | Submit 837 | **`ready_to_submit` → `payer_response`** | EDI Queue +1 | `POST /api/edi` |
| E1 | TA1 interchange ack | (accepted) | — | `POST /api/edi/ta1` |
| E2 | 999 functional ack | (accepted) | — | `POST /api/edi/999` |
| E3 | 277CA claim ack | **`acknowledged`** | — | `POST /api/edi/277` (A1) |
| 15 | **Denial** (lack of docs) | **`denied`** | Denials +1 | `POST /api/denials` (CARC 16) |
| 16 | **Appeal** (drafter + submit) | **`appealed`** | Automation tile | `POST /api/appeals/generate/{id}` + `POST /api/appeals` |
| 17 | **Partial payment** | **`partial`** (balance $50) | — | `POST /api/manual-payments` |
| 18 | **A/R write-off** | **`closed`** (balance $0) | Denials closed | `POST /api/manual-payments` + `POST /api/denials/{id}/write-off` |

---

## Appendix — How to run, reset, and re-run DLP4

**Run it (primary path — the helper script).** From `jac2024/app/com/claimsprocessing`:

```
node tests/ui/build-dlp4-scenario.mjs <baseUrl> <staffEmail> <staffPassword>
```

It builds the whole journey end-to-end against the live API — automation flags on + exercised, the
external clearinghouse/payer EDI steps, and the denial → appeal → partial payment → write-off tail
— and prints each step plus a JSON summary (patientId, problemsAdded, medicationsAdded, claimNumber,
ediBatchId, automationFlagsOn, riskBand, autopilot, denialId, appealId, partialPayment,
claimFinalStatus, finalBalance).

**Log in as the patient (portal).** After a run: **`dlp-dlp4demo@test.practiceforceone.local`** /
**`<DLP4 portal password — in the helper run output, not published here>`** → Robert Castellano's chart.

**Email note.** The portal login + patient email stay the synthetic, ClearDLP-sweepable address
`dlp-dlp4demo@test.practiceforceone.local`, because that address is the **clean-at-first-step key**
(cleanup matches `patients`/`portal_users` email `LIKE 'dlp-<runId>%@test…'`). The founder's contact
email **robert.castellano@example.com** is recorded on the chart's **NOTES** instead, so the self-cleaning
behavior is preserved.

**Automation flags.** The run enables all 22 canonical AI flags (incl. `*_MOCK`) at **practice
scope** for `fb899820…` so the AI features execute in staging. This is reversible and contained to
that one practice; it does not touch global scope or platform-security (RBAC/MFA/DB-pool) flags.

**Cleans at the FIRST step, persists at the END.** ClearDLP runs as step 0; there is no teardown,
so the completed journey (denied → appealed → partial → written-off, balance $0) is left intact for
review.

**It survives restages.** Dr. Chen, Medicare, and United American are resolved **by name** at run
time.

**Re-run safely.** The schedule step retries 08:00–17:00 until Dr. Chen is free.

**The external EDI + adjudication steps are simulated, on purpose.** TA1/999/277CA, the denial, the
partial payment, and the write-off are posted to the real ingest/RCM endpoints so the demo reaches a
terminal state. In production these arrive from the clearinghouse and payer (277CA/835) and the
practice works the denial/appeal/write-off in the app.

---

*Reference run — live build **2192**, 2026-06-26: patient Robert Castellano (chart MRN DLP4-DEMO),
phone 555-010-1234, contact robert.castellano@example.com, PCP Donald Pearson MD; problems type 2 diabetes
(E11.9) + prostate cancer s/p radiation (C61); meds Tresiba + Ozempic + rosuvastatin; NO prior
cardiac history; Medicare A&B + United American; same-day 08:00 visit with Dr. Chen; vitals 128/78 ·
HR 72; encounter signed; claim **CR-1782480665285** ($250). **All 22 automation flags ON**; coding
assist, risk-score (band **low**), and an autopilot one-tap exercised. Submitted → TA1/999 clean →
277CA **acknowledged** → **denied** (CARC 16, lack of documentation) → **appealed** (drafter +
submitted) → **partial payment** ($150 paid, $50 contractual adj, balance $50) → **A/R write-off**
($50 residual; denial **written_off**) → balance **$0**. Portal login verified:
`dlp-dlp4demo@test.practiceforceone.local` / `<DLP4 portal password — in the helper run output, not published here>`. Driver:
`tests/ui/build-dlp4-scenario.mjs`.*
