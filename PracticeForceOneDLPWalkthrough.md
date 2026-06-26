# PracticeForceOne — DLP4 Day-in-the-Life Walkthrough (Training Manual)

**What this is.** A complete, teachable walkthrough of one patient's entire journey through
PracticeForceOne — from the moment he decides he needs to be seen, through self-registration,
chart creation, medical-history reconciliation, scheduling, the visit, clinical documentation,
coding, submitting the insurance claim, **and the external clearinghouse/payer steps that
finalize and pay it.** It is written as a training manual: every step gives you four things —

1. **Setup / the stimulus** — what just happened that triggers this step.
2. **What the user does** — the concrete action a real person takes.
3. **What is visible in the application** — exactly what appears in the patient portal, on the
   staff Kanban board, on the Dashboard, and in the chart.
4. **Under the hood** — the API call the system makes (for trainers, testers, and support).

This is "DLP4" — the fourth scripted *Day in the Life of a Patient* journey. It is fully
automated and runnable on demand (see the **Appendix**), so you can read this manual with the
real thing in front of you.

> **Last verified end-to-end:** live build **2192**, 2026-06-26. Claim **CR-1782479737238** was
> built, submitted, acknowledged by the payer, and finalized as **PAID**. The patient is reachable
> in the portal as **`dlp-dlp4demo@test.practiceforceone.local`** / **`Dlp4Demo#2026`**.

---

## The patient (persona)

| Field | Value |
|---|---|
| **Name** | Robert Castellano |
| **Sex / Language** | Male / English |
| **Date of birth** | 03/15/1958 (Medicare-age) |
| **MRN** | DLP4-DEMO |
| **Address** | 1605 Royal Palm Drive S, Gulfport, FL 33707 |
| **Phone** | (727) 804-1234 |
| **Contact email** | paul@themarshalls.us *(recorded on the chart — see the email note in the Appendix)* |
| **Spouse / emergency contact** | Anita Castellano — (727) 804-1235 |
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
- **Important negative:** **No prior cardiac history** — he is here for a *checkup*, not for a
  known heart condition.

## The cast (who does what)

- **Robert** — the patient, acting in the **patient portal**.
- **Registration Clerk** — reviews the incoming portal registration and creates the chart.
- **MA / Nurse** — reconciles the history (problems + medications), rooms the patient, records vitals.
- **Front Desk** — verifies eligibility, schedules, checks the patient in, and seats him.
- **Dr. Chen** — the provider, documents and signs the visit.
- **Coder / Biller** — turns the signed visit into a claim, scrubs it, and submits it.
- **External clearinghouse & payer** — *outside the practice* — acknowledge the claim and return
  the payment determination (see **Necessary External Steps**).

## The surfaces you'll watch

- **The patient portal** — what Robert sees: registration, email confirmation, his chart, his
  appointments.
- **The Kanban board** — one card per work-item that **walks the lanes** left to right as the
  visit progresses. Each step names the exact lane the card lands in.
- **The Dashboard** — practice-wide **counts** (Portal Users, Claims, EDI Queue, …) that tick up.
- **The chart** — Robert's clinical record: demographics, problem list, medications, insurance,
  eligibility, encounter, vitals, note, and charges.

**Board lane order (intake → billing → payer):** Review Registration → Patient Needs Appointment →
**patient_scheduled** → patient_arrived → **ready_for_intake** → ready_for_provider →
**visit_in_progress** → **ready_for_coding** → **claim_needs_scrub** → **ready_to_submit** →
**payer_response** → **acknowledged** → **paid**.

---

## Step 1 — Robert decides he needs a cardiology checkup, and self-registers

**Setup / Stimulus.** Robert has been feeling occasional palpitations and decides he should be
seen by **Dr. Chen at Bayside Cardiology** for a heart checkup. He has never been a patient here.

**What the user does.** Robert opens the **patient portal** and chooses **Register / New
Patient**. He completes the form: demographics (DOB 03/15/1958, male, English, 1605 Royal Palm
Drive S, Gulfport FL 33707, phone 727-804-1234), **emergency contact** Anita (727-804-1235),
**insurance** (Medicare A&B primary, United American secondary), **reason** "Heart checkup" with
Dr. Chen, and a brief **history** (type 2 diabetes; prostate cancer s/p radiation Dec 2025; no
prior cardiac history; PCP Donald Pearson MD). He submits.

**What is visible in the application.**
- **Patient portal:** a confirmation that the registration was received and that he must
  **confirm his email** before signing in.
- **Kanban board:** a new card, **"Castellano, Robert,"** appears in **Review Registration**,
  flagged "portal registration — needs staff review." No chart exists yet.
- **Dashboard:** the **Portal Users** tile's **pending-review** count increments **+1**.

**Under the hood.** `POST /api/portal/auth/register` — creates the portal user
(`account UNCONFIRMED`) and issues an inline email-verification code.

---

## Step 2 — Robert validates his email

**Setup / Stimulus.** The system issued a verification code. The account can't become real until
he proves he owns the email address.

**What the user does.** Robert enters the **verification code** to **confirm his email**.

**What is visible in the application.**
- **Patient portal:** his email is **confirmed** — but a login attempt is still **politely told
  the account is pending clinic review**.
- **Kanban board:** the card **stays in Review Registration**.
- **Dashboard:** no headline count changes.

**Under the hood.** `POST /api/portal/auth/confirm-email`.

---

## Step 3 — The registration clerk reviews it and creates the chart

**Setup / Stimulus.** An email-confirmed registration is now in the staff review queue.

**What the user does.** The **registration clerk** opens the **Review Registration** card, checks
Robert's information, and clicks **Create Patient / Activate**. The system creates a real
**patient chart** and links Robert's portal account to it. (Re-running is safe — it dedups by
name + DOB.)

**What is visible in the application.**
- **Staff side:** a new **patient chart** for **Robert Castellano** (MRN **DLP4-DEMO**) exists,
  with his portal account linked. Demographics carry his phone, address, and a NOTES line with
  his contact email (paul@themarshalls.us), PCP (Donald Pearson MD), and spouse.
- **Kanban board:** the card moves from **Review Registration → Patient Needs Appointment**.
- **Dashboard:** the **Portal Users** tile flips this user **pending → active**.
- **Patient portal:** Robert can now sign in and **"my chart" resolves**.

**Under the hood.** `PUT /api/admin/portal-users/{id}/create-patient` (`status: active`), then
`PUT /api/patients/{id}` for the full demographics + NOTES.

---

## Step 4 — The MA reconciles Robert's medical history into the chart

**Setup / Stimulus.** Robert self-reported his history at registration. Before the visit, the MA
turns that into a structured **problem list** and **medication list** on the chart.

**What the user does.** The MA records:
- **Problems:** Type 2 diabetes mellitus (E11.9); Prostate cancer (C61), s/p radiation Dec 2025.
- **Medications:** Tresiba (insulin degludec), Ozempic (semaglutide), Rosuvastatin.
- Confirms **no prior cardiac history** and the PCP (**Donald Pearson MD**).

**What is visible in the application.**
- **Chart:** the **Problem List** shows the two diagnoses; the **Medications** panel shows the
  three drugs with dose/route/frequency. This context is what Dr. Chen reviews during the visit.

**Under the hood.** `POST /api/patients/{id}/problems` (×2) and
`POST /api/patients/{id}/medications` (×3).

---

## Step 5 — The clerk records Robert's coverage

**Setup / Stimulus.** The claim at the end of the visit needs active insurance tied to a payer.

**What the user does.** On Robert's chart, under **Insurance**, the clerk adds **Medicare A&B**
(primary) and **United American** (secondary).

**What is visible in the application.**
- **Chart:** the **Insurance / Coverage** section lists both payers in priority order.

**Under the hood.** `POST /api/patient-insurances` (×2; payers resolved by name).

---

## Step 6 — Front desk verifies eligibility

**Setup / Stimulus.** Before the visit, the front desk confirms coverage is active.

**What the user does.** Runs an **eligibility check** against Robert's **Medicare** policy.

**What is visible in the application.**
- **Chart / eligibility view:** the check returns **ACTIVE**, saved with a timestamp.

**Under the hood.** `POST /api/eligibility/check` → **ACTIVE**.

---

## Step 7 — The front desk schedules the visit (same day) with Dr. Chen

**Setup / Stimulus.** Robert wants to be seen **today**.

**What the user does.** The front desk opens the **Scheduler**, finds an open slot on **Dr.
Chen's** schedule today, and books a **Cardiology Office Visit** ("Heart checkup").

**What is visible in the application.**
- **Kanban board:** the card moves from **Patient Needs Appointment → `patient_scheduled`**.
- **Calendar:** the appointment appears on Dr. Chen's schedule for today.
- **Patient portal:** the appointment shows in Robert's **"My Appointments."**

**Under the hood.** `POST /api/appointments` (tries 08:00–17:00, takes the first free slot).

---

## Step 8 — Robert shows up and checks in

**Setup / Stimulus.** It's appointment time. Robert arrives.

**What the user does.** The front desk **marks Robert as arrived**.

**What is visible in the application.**
- **Kanban board:** card moves from **`patient_scheduled` → `patient_arrived`**.

**Under the hood.** `PUT /api/appointments/{id}` (`status: arrived`).

---

## Step 9 — Front desk completes the check-in and opens the visit

**Setup / Stimulus.** Robert is here; the front desk completes check-in and opens his visit.

**What the user does.** Completes the **check-in**, which creates the **encounter** and links it.

**What is visible in the application.**
- **Kanban board:** card moves from **`patient_arrived` → `ready_for_intake`**. A clinical
  **encounter** now exists. This is the **front desk → clinical** hand-off.

**Under the hood.** `POST /api/encounters`, then `PUT /api/appointments/{id}` (`status: checked_in`, `encounterId`).

---

## Step 10 — Robert is roomed and his vitals are taken

**Setup / Stimulus.** A room opens. The MA rooms Robert and takes vitals before the provider.

**What the user does.** The MA records **vitals** — BP **128/78**, HR **72**.

**What is visible in the application.**
- **Kanban board:** card advances **`ready_for_intake` → `ready_for_provider` → `visit_in_progress`**.
- **Chart:** vitals recorded on the encounter; visit "in progress," waiting on the provider.

**Under the hood.** `POST /api/encounters/{id}/vitals`, then `PUT /api/appointments/{id}` (`in_progress`).

---

## Step 11 — Dr. Chen documents and signs the visit

**Setup / Stimulus.** Dr. Chen evaluates the palpitations against Robert's history (diabetes;
prostate cancer s/p radiation; **no prior cardiac history**) and closes out documentation. This
is the **clinical → billing seam**.

**What the user does.** **Dr. Chen** writes the note (palpitations — low risk, no prior cardiac
history; type 2 DM on insulin + GLP-1; h/o prostate cancer; plan: EKG + lipid panel, continue
rosuvastatin, coordinate with PCP Dr. Pearson and oncology, follow-up 3 months) and **signs**.

**What is visible in the application.**
- **Chart:** the note is **signed and locked**.
- **Kanban board:** signing produces a **charge review**; the card moves to **`ready_for_coding`**.

**Under the hood.** `PUT /api/encounters/{id}/note`, then `POST /api/encounters/{id}/sign` → **chargeReviewId**.

---

## Step 12 — Coding turns the visit into a billable claim

**Setup / Stimulus.** The signed visit is in the coding queue.

**What the user does.** The **coder/biller** opens the **charge review**, confirms diagnoses and
charges, and **approves** it into a **claim**.

**What is visible in the application.**
- **A claim is created** (this run: **CR-1782479737238**), tied to Medicare.
- **Kanban board:** card moves **`ready_for_coding` → `claim_needs_scrub`**.
- **Dashboard:** the **Claims** tile increments.

**Under the hood.** `POST /api/charge-review/{id}/approve` → **claimId**, **claimNumber**.

---

## Step 13 — Pre-submission scrub / validation

**Setup / Stimulus.** Before sending the claim out, the system validates it.

**What the user does.** The biller runs (or reviews) the **claim scrub**.

**What is visible in the application.**
- **Claim / scrub view:** a **server-authoritative scrub verdict** — clean and ready to submit.

**Under the hood.** `GET /api/claim-scrub-preview`.

---

## Step 14 — The claim is submitted (837) to the clearinghouse

**Setup / Stimulus.** The claim is clean. Time to bill the payer.

**What the user does.** The **biller submits** the claim. The system generates an **837 batch**
and sends it to the clearinghouse.

**What is visible in the application.**
- **An 837 batch is generated** (this run: batch `6b7c51d8…`, control 479737453, submittedCount 1).
- **Kanban board:** card moves **`claim_needs_scrub` → `ready_to_submit` → `payer_response`**.
- **Dashboard:** the **EDI Queue** tile increments.

**Under the hood.** `POST /api/edi` with `{ claimIds: [...] }` → **batchId**, **controlNumber**, **submittedCount**.

---

## Necessary External Steps — the clearinghouse & payer finalize the claim (via EDI)

**Why this section exists.** After the 837 leaves the building, the claim is **not done** — it is
waiting on responses that, **in production, are produced by parties OUTSIDE the practice**: the
**clearinghouse** and the **payer (Medicare)**. Nothing in PracticeForceOne can mark the claim
*acknowledged* or *paid* on its own; those states only arrive when the external EDI responses come
back. These steps are **necessary to make the scenario work** end-to-end.

> In the automated DLP4 run, the helper **simulates** these inbound responses (it posts synthetic
> X12 to the same ingest endpoints the real clearinghouse feed uses) so the demo claim can advance
> all the way to **paid**. In real operations you do **not** run these — the clearinghouse and
> payer send them to you; the system ingests them automatically.

The real-world EDI round-trip, in order:

| # | External response | Who sends it | What it means | Effect in PracticeForceOne | Ingest |
|---|---|---|---|---|---|
| E1 | **TA1 — Interchange Acknowledgment** | Clearinghouse | "We received your 837 envelope and it is well-formed." | Envelope accepted (no exception raised) | `POST /api/edi/ta1` |
| E2 | **999 — Functional Acknowledgment** | Clearinghouse | "Your 837 transaction set is syntactically valid (no errors)." | Transaction accepted; any errors would open claim exceptions | `POST /api/edi/999` |
| E3 | **277CA — Claim Acknowledgment** | Payer (Medicare) | "We accepted the claim into our adjudication system." | Claim status → **acknowledged**; card → **acknowledged** | `POST /api/edi/277` |
| E4 | **835 ERA — Remittance / Payment** | Payer (Medicare) | "Adjudication is final; here is the payment." | Claim status → **paid**; remittance posts | (835 ERA; this harness delivers the *finalized payment determination* as a **277 F1**) |

**What is visible in the application** as these arrive: the claim's card walks the final lanes —
**`payer_response` → `acknowledged` → `paid`** — and the claim's status badge updates accordingly
(this run: acknowledged, then **paid**; payer paid $200.00 of a $250.00 charge, with a payer claim
number / ICN recorded).

**A note on the 835.** In production the payment is the **835 Electronic Remittance Advice**, which
posts the remittance lines and the paid amount. This staging harness has no inbound-835 POST
ingest, so it delivers the **finalized payment determination** as a **277 with category F1
(Finalized — Payment Determination)**, which the system maps to **paid**. The teaching point is
unchanged: *the payment state comes from an external payer response, not from anything the practice
does.*

---

## The journey at a glance

| # | Step | Kanban lane | Dashboard | API / Ingest |
|---|---|---|---|---|
| 1 | Self-registration | **Review Registration** | Portal Users — pending +1 | `POST /api/portal/auth/register` |
| 2 | Confirm email | Review Registration (stays) | — | `POST /api/portal/auth/confirm-email` |
| 3 | Clerk creates chart | **Patient Needs Appointment** | Portal Users — active +1 | `PUT …/create-patient` + `PUT /api/patients/{id}` |
| 4 | History (problems + meds) | (chart: problem list + meds) | — | `POST …/problems` ×2, `POST …/medications` ×3 |
| 5 | Record coverage | (chart: Medicare + United American) | — | `POST /api/patient-insurances` |
| 6 | Eligibility | (chart: eligibility ACTIVE) | — | `POST /api/eligibility/check` |
| 7 | Schedule same-day w/ Dr. Chen | **`patient_scheduled`** | (calendar) | `POST /api/appointments` |
| 8 | Patient arrives | **`patient_arrived`** | — | `PUT /api/appointments/{id}` (arrived) |
| 9 | Check-in + encounter | **`ready_for_intake`** | — | `POST /api/encounters` + `PUT …` (checked_in) |
| 10 | Rooming + vitals | **`ready_for_provider` → `visit_in_progress`** | — | `POST /api/encounters/{id}/vitals` |
| 11 | Document + sign | **`ready_for_coding`** | — | `POST /api/encounters/{id}/sign` |
| 12 | Coding → claim | **`claim_needs_scrub`** | Claims +1 | `POST /api/charge-review/{id}/approve` |
| 13 | Scrub | (claim: scrub verdict) | — | `GET /api/claim-scrub-preview` |
| 14 | Submit 837 | **`ready_to_submit` → `payer_response`** | EDI Queue +1 | `POST /api/edi` |
| E1 | **External:** TA1 interchange ack | (accepted) | — | `POST /api/edi/ta1` |
| E2 | **External:** 999 functional ack | (accepted) | — | `POST /api/edi/999` |
| E3 | **External:** 277CA claim ack | **`acknowledged`** | — | `POST /api/edi/277` (A1) |
| E4 | **External:** payment determination | **`paid`** | — | `POST /api/edi/277` (F1) / 835 ERA |

---

## Appendix — How to run, reset, and re-run DLP4

**Run it (primary path — the helper script).** From `jac2024/app/com/claimsprocessing`:

```
node tests/ui/build-dlp4-scenario.mjs <baseUrl> <staffEmail> <staffPassword>
```

It builds the whole journey end-to-end against the live API — **including the external
clearinghouse/payer EDI steps** — and prints what each step did, then a JSON summary (patientId,
problemsAdded, medicationsAdded, appointmentId, encounterId, claimNumber, ediBatchId,
claimAcknowledged, claimFinalStatus). Uses a **fixed, predictable identity** so the finished
patient is easy to find afterward.

**Log in as the patient (portal).** After a run, sign into the patient portal as
**`dlp-dlp4demo@test.practiceforceone.local`** / **`Dlp4Demo#2026`** — that resolves **Robert
Castellano's** chart.

**Email note.** The portal login + the patient's email stay the synthetic, ClearDLP-sweepable
address `dlp-dlp4demo@test.practiceforceone.local`, because that address is the **clean-at-first-
step key** (the cleanup matches `patients`/`portal_users` email `LIKE 'dlp-<runId>%@test…'`). The
founder's contact email **paul@themarshalls.us** is recorded on the chart's **NOTES** instead, so
the self-cleaning behavior is preserved. (Changing the patient email to a non-`dlp-` address would
silently break the clean-at-first-step sweep.)

**Cleans at the FIRST step, persists at the END.** The helper runs **ClearDLP** for its `dlp4demo`
identity as **step 0**, so each run starts clean, and **does NOT tear down at the end** — the
completed, *paid* journey is left intact in the portal and on the board for review.

**It survives restages.** The helper resolves **Dr. Chen**, **Medicare**, and **United American**
**by name** at run time, so a restage's new IDs don't break it.

**Re-run safely.** The schedule step retries hours **08:00–17:00** until Dr. Chen is free.

**The external EDI steps are simulated, on purpose.** Steps **E1–E4** post synthetic X12 to the
clearinghouse/payer ingest endpoints so the demo claim can reach **paid**. In production you do
**not** run these — the clearinghouse and payer send those files and the system ingests them.

---

*Reference run — live build **2192**, 2026-06-26: patient Robert Castellano (chart `5ecdbfce…`,
MRN DLP4-DEMO), phone 727-804-1234, contact paul@themarshalls.us, PCP Donald Pearson MD; problems
type 2 diabetes (E11.9) + prostate cancer s/p radiation (C61); meds Tresiba + Ozempic +
rosuvastatin; NO prior cardiac history; Medicare A&B + United American; same-day 08:00 visit with
Dr. Chen; vitals 128/78 · HR 72; encounter signed; charge approved; claim **CR-1782479737238**
submitted (837 batch `6b7c51d8…`); external acks TA1 clean → 999 clean → 277CA **acknowledged** →
finalized **PAID** ($200 of $250). Portal login verified: `dlp-dlp4demo@test.practiceforceone.local`
/ `Dlp4Demo#2026`. Driver: `tests/ui/build-dlp4-scenario.mjs`.*
