# PracticeForceOne — DLP4 Day-in-the-Life Walkthrough (Training Manual)

**What this is.** A complete, teachable walk through **one patient's entire journey** through
PracticeForceOne — from the moment they decide they need care, all the way to a fully resolved,
paid-and-closed claim — with **every automation feature turned on and exercised**, and the
**necessary external clearinghouse/payer round-trip** included. The clinical-to-financial arc is:

> self-registration → email confirmation → chart creation → history reconciliation → coverage →
> eligibility → scheduling → arrival → check-in → rooming & vitals → provider note & signature →
> coding → claim → AI automation → scrub → **837 submission** → **TA1 / 999 / 277CA acknowledgments**
> → **denial (lack of documentation)** → **appeal** → **partial payment** → **A/R write-off** →
> **paid, balance $0, denial closed**.

For **every step** this manual gives you five teaching pieces **plus the live state of both surfaces**:

1. **The event** — what is happening in the real world at this moment.
2. **Who acts & what they do** — the concrete user action in the app.
3. **Under the hood** — the API call and what the system records.
4. **Kanban result** — the exact lane the patient's card is in (read live from the board).
5. **Dashboard result** — the widget → chip it maps to, and the live counter that moved.

Everything below was produced by **running the journey one step at a time against the live app and
reading both the Kanban board (`/api/workflow/board`) and the Dashboard (`/api/dashboard` +
`/api/dashboard/workflow-summary`) after each step**, so the per-step state is real, not illustrative.

> **Last verified end-to-end:** live build **1612**, **2026-06-28**. **22/22 automation flags ON** and
> exercised; risk band **low**; autopilot **executed**; the claim went submitted → acknowledged →
> **denied (CARC 16 / M127)** → **appealed** → **partial payment ($150 paid, $50 contractual
> adjustment, $50 residual)** → **A/R write-off** → balance **$0**, denial **written_off**. The
> patient is represented by **exactly one card per step** (the registration card clears the moment the
> visit is booked), and the board agrees with the live Kanban lane-for-lane.

---

## How to read this: the two surfaces

PracticeForceOne projects **all work into one model** and renders it through **two lenses**:

- **The Kanban board** (`GET /api/workflow/board`) — one **card** per real work-item that walks the
  **lanes** left-to-right as the work progresses. Each lane has a count (`laneCounts`). The board is
  the single source of truth: the Dashboard total equals the sum of the lane counts.
- **The Dashboard** — the same model shown as **widgets** containing **chips** (small counters). The
  board lanes appear as the **Kanban View** card, grouped into four queues, and billing steps also
  move the **RCM widgets** (Practice KPIs, Revenue Cycle, A/R, Denials).

  | Board queue | Lanes (each chip links to the matching Kanban lane) |
  |---|---|
  | **Front Desk** | Review Registration · Needs Appointment · Scheduled · Pre-Check-In · Arrived · Insurance Exception |
  | **Clinical** | Ready For Rooming · Rooming/Intake · Ready For Provider · Encounter In Progress · Clinical Follow-Up · Doc Incomplete · Ready To Sign |
  | **Billing** | Ready For Coding · Ready To Claim · Claim Needs Scrub · Ready To Submit |
  | **Payer / Denials / A/R** | Payer Response · Denial / Appeal · A/R Follow-Up · Patient Balance |

> **Reading the numbers.** The journey runs in one pass, so each step's Kanban lane is the card's
> position **at that moment**. The Dashboard RCM counters are **cumulative for the practice** — the
> "moved" note is the delta this step caused. The absolute counts in the reference run reflect the
> staging practice's existing volume (it already held ~85 claims); the **movement** is what matters.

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
| **Contact email** | robert.castellano@example.com *(recorded on the chart)* |
| **Spouse / emergency contact** | Anita Castellano — (555) 010-1235 |
| **Primary care physician** | **Donald Pearson MD** |
| **Primary insurance** | **Medicare Part A & B** |
| **Secondary insurance** | **United American** (Medicare supplement) |
| **Reason for visit** | Heart checkup (occasional palpitations) |
| **Provider / Clinic** | **Dr. Chen**, Bayside Cardiology |

**Medical history reconciled onto the chart:** Type 2 diabetes mellitus (E11.9, on Tresiba + Ozempic +
rosuvastatin); prostate cancer (C61), s/p radiation completed Dec 2025, in surveillance; **no prior
cardiac history**.

## Automation features (all ON, all exercised)

Before the journey runs, **all 22 canonical AI flags are enabled** for the practice (including the
`*_MOCK` variants so they execute deterministically in staging): risk scoring, coding assist, copilot,
appeal drafter, LLM reasoner, self-tuning rules, rule-builder versioning, backfill, outcome/risk
tagging, risk-drift monitor, and the clinical + scheduling validation gates. They are then **exercised
on Robert's actual claim** — in the reference run coding assist returned suggestions, denial-risk
scoring banded the claim **low**, and an autopilot one-tap **executed**. *(RBAC / MFA / DB-pool are
platform-security env flags, not AI features, and are out of scope here.)*

---

## Step 0 — Clean at the first step (baseline)

**The event.** A fresh demo must begin from a known-clean state, re-using the same predictable patient
identity each run so the data is reproducible.

**Who acts & what they do.** The harness sweeps any prior DLP4 patient/portal-user (ClearDLP), then
takes a **baseline snapshot** of both surfaces so every later movement is provably *this* journey's
contribution. There is intentionally **no teardown at the end** — the finished journey stays in the
system for review in the portal and on the board.

**Under the hood.** `POST /api/staging/clear-dlp` + baseline reads of `/api/dashboard` and
`/api/workflow/board`.

**Kanban result.** No Robert card yet.
**Dashboard result.** Baseline captured (practice's existing volume); nothing attributable to Robert.

---

## Step 1 — Robert self-registers in the patient portal

**The event.** Robert has been feeling occasional heart palpitations and decides to be seen by
**Dr. Chen at Bayside Cardiology**. He goes to the practice's patient portal to register himself as a
new patient — no phone call, no front-desk paperwork.

**Who acts & what they do.** In the **patient portal**, Robert completes **Register / New Patient**:
his demographics (name, DOB, sex, language, address, phone), his **emergency contact** (his wife
Anita), his **insurance** (Medicare A&B primary + United American supplement), the **reason for the
visit** ("Heart checkup") with a preferred provider (Dr. Chen), and his **medical history**. He
submits it to the clinic. The account is created **UNCONFIRMED** and an email verification code is
issued.

**Under the hood.** `POST /api/portal/auth/register` — creates a `portal_users` auth record plus a
`portal_patient_establishment_requests` row holding the full registration payload. No patient chart
exists yet (staff must review first).

**Kanban result.** A new card **"Castellano, Robert"** appears in lane **`review_registration`** (a
`portal_user` work-item). *Observed: `review_registration`.*

**Dashboard result.** **Kanban View → Front Desk → Review Registration** chip **+1**. (This is the
org-scoped registration count — a real establishment request tied to the practice, so it shows
identically on both the board and the Kanban.)

---

## Step 2 — Robert confirms his email

**The event.** The portal emailed Robert a verification code; he confirms his email address to prove
he owns it. Confirmation does **not** auto-create a chart — a staff member still reviews the
registration first (this is the safety gate that prevents portal sign-ups from silently becoming
charts).

**Who acts & what they do.** Robert opens the email and enters the verification code in the portal.

**Under the hood.** `POST /api/portal/auth/confirm-email` (HTTP 200, confirmed) — flips the
confirmation flag on the portal account; the registration stays in the review queue.

**Kanban result.** The card **stays in `review_registration`** (email-confirmed, still awaiting staff
review). *Observed: `review_registration`.*

**Dashboard result.** Same **Front Desk → Review Registration** chip still holds it — counts are
unchanged because it's the same pending item, now confirmed.

---

## Step 3 — The registration clerk creates the chart

**The event.** The new registration drops into the front-desk **Registration review** queue. A clerk
opens it, sanity-checks the identity and the requested clinic/provider, and decides to admit Robert as
a patient of the practice.

**Who acts & what they do.** The clerk clicks **Create Patient / Activate**. The system creates the
patient **chart** (MRN DLP4-DEMO), links it to the portal account, and copies the registration's
demographics onto the chart record.

**Under the hood.** `PUT /api/admin/portal-users/{id}/create-patient` (creates + links the
`patients` row from the establishment request) followed by `PUT /api/patients/{id}` (writes the full
demographics). The establishment request now carries a `matched_patient_id`.

**Kanban result.** The card moves **`review_registration` → `patient_needs_schedule`** — Robert is now
a real patient who needs an appointment. *Observed: `patient_needs_schedule`.*

**Dashboard result.** **Front Desk → Review Registration** chip **−1**, **Needs Appointment** chip
**+1**.

---

## Step 4 — The MA reconciles Robert's reported history into the chart

**The event.** Before the visit, a medical assistant turns Robert's free-text registration history
into **structured chart data** the care team and the biller can rely on — a coded problem list and a
medication list.

**Who acts & what they do.** The MA records **two problems** — Type 2 diabetes mellitus (**E11.9**) and
prostate cancer s/p radiation (**C61**, in surveillance) — and **three medications** — **Tresiba**
(basal insulin), **Ozempic** (GLP-1), and **rosuvastatin**. The MA confirms **no prior cardiac
history** and notes the PCP, Dr. Pearson.

**Under the hood.** `POST /api/patients/{id}/problems` (×2) and `POST /api/patients/{id}/medications`
(×3). *Observed: problems **+2/2**, meds **+3/3**.* These structured rows later feed denial-risk
scoring and the claim's diagnosis pointers.

**Kanban result.** The card sits in **`patient_needs_schedule`**; the chart now carries the coded
problem + medication lists. *Observed: `patient_needs_schedule`.*

**Dashboard result.** **Front Desk → Needs Appointment** holds the card — the structured history is
chart-level data, so it doesn't have its own RCM chip.

---

## Step 5 — The clerk records coverage on the chart

**The event.** Robert's two insurance cards are entered as structured coverage so the eventual claim
bills the right payers in the right order.

**Who acts & what they do.** The clerk adds **Medicare A&B** as **primary** and **United American** as
**secondary** (Medigap). Payers are resolved **by name** against the payer master, so a re-seeded
environment with new payer IDs still works.

**Under the hood.** `POST /api/patient-insurances` (×2) — writes two `patient_insurances` rows
(priority 1 and 2) with subscriber, group, and plan details.

**Kanban result.** The card remains in **`patient_needs_schedule`**; the insurance summary now lists
both payers. *Observed: `patient_needs_schedule`.*

**Dashboard result.** **Front Desk → Needs Appointment** holds the card; coverage is now on the chart
for the claim downstream.

---

## Step 6 — Front desk verifies Medicare eligibility

**The event.** Before booking, the front desk confirms Robert's Medicare coverage is **active** so the
visit isn't performed against dead coverage.

**Who acts & what they do.** The clerk runs an **eligibility check** against Medicare; it returns
**ACTIVE**.

**Under the hood.** `POST /api/eligibility/check` — records an eligibility result tied to the primary
insurance.

**Kanban result.** The card stays in **`patient_needs_schedule`** with an eligibility-ACTIVE result on
file. *Observed: `patient_needs_schedule`.*

**Dashboard result.** **Risk Rails → E2 Eligibility** reflects the verification (the first of the
pre-claim risk rails).

---

## Step 7 — Schedule the same-day visit with Dr. Chen

**The event.** Robert is booked for his cardiology visit. The moment a live appointment exists, the
"needs appointment" work is done — the registration card is owned by the visit from here on.

**Who acts & what they do.** The clerk books a **Cardiology Office Visit** for **today at 08:00** on
Dr. Chen's schedule.

**Under the hood.** `POST /api/appointments` — creates the appointment (status `scheduled`) linked to
the patient and provider, carrying the visit reason "Heart checkup".

**Kanban result.** An **appointment** card appears in **`patient_scheduled`**, and Robert's earlier
**`patient_needs_schedule` registration card clears** — so from here there is **exactly one Robert
card** (the visit/claim card that walks the remaining lanes). *Observed: `patient_scheduled`
(appointment); registration card gone.*

**Dashboard result.** **Front Desk → Scheduled** chip **+1**; **Needs Appointment** chip **−1**. (The
board reconciles the portal registration away once a live appointment exists — matching the Kanban.)

---

## Step 8 — Robert arrives and checks in at the front desk

**The event.** Robert physically arrives for his 8:00 appointment.

**Who acts & what they do.** The front desk **marks Robert arrived**.

**Under the hood.** `PUT /api/appointments/{id}` (`status = arrived`).

**Kanban result.** The card moves **`patient_scheduled` → `patient_arrived`**. *Observed:
`patient_arrived` (appointment).*

**Dashboard result.** **Front Desk → Arrived** chip **+1**.

---

## Step 9 — Check-in opens the clinical visit (encounter)

**The event.** The front desk validates the check-in and the visit becomes a **clinical encounter** —
the hand-off from the front office to the care team.

**Who acts & what they do.** The front desk **completes check-in**, which creates the **encounter** and
links it to the appointment. The appointment's visit reason carries onto the encounter's **chief
complaint**.

**Under the hood.** `POST /api/encounters` + `PUT /api/appointments/{id}` (`checked_in`). The encounter
is created `in_progress` and linked back to the appointment.

**Kanban result.** The visit becomes an **encounter** work-item and the live board shows it in
**`visit_in_progress`** immediately (the encounter's own state, collapsed onto the visit). *Observed:
`visit_in_progress` (encounter).*

**Dashboard result.** **Clinical → Encounter In Progress** chip **+1**; the **Visits in Progress**
widget → **In visit** picks it up.

---

## Step 10 — Rooming and vitals

**The event.** Robert is roomed and a pre-encounter is performed by the MA.

**Who acts & what they do.** The MA records **vitals — BP 128/78, HR 72** — and the appointment
advances rooming → intake-complete → in-progress, ready for the provider.

**Under the hood.** `POST /api/encounters/{id}/vitals` + `PUT /api/appointments/{id}` (`in_progress`).
(With the clinical-vitals validation gate ON, 128/78 passes the range check.)

**Kanban result.** The card stays on the **`visit_in_progress`** encounter (one card per visit).
*Observed: `visit_in_progress` (encounter).*

**Dashboard result.** **Clinical → Encounter In Progress**; **Visits in Progress → In visit**.

---

## Step 11 — Dr. Chen documents and signs the encounter

**The event.** The provider sees Robert, documents the visit, and **signs** the note. Signing is the
**clinical-to-billing seam**: a signed note becomes billable work.

**Who acts & what they do.** Dr. Chen writes the SOAP note (palpitations, low cardiac risk, continue
rosuvastatin, EKG + lipid panel, coordinate with PCP and oncology, return in 3 months) and **signs**
the encounter. (With the sign gate ON, the note must have narrative — it does.)

**Under the hood.** `PUT /api/encounters/{id}/note` + `POST /api/encounters/{id}/sign`. Signing creates
a **charge review** row — the billable artifact.

**Kanban result.** The card moves to **`ready_for_coding`** (now a `charge_review` work-item).
*Observed: `ready_for_coding` (charge_review).*

**Dashboard result.** **Clinical → Ready To Sign** clears; **Billing → Ready For Coding** chip **+1**;
**Visits in Progress → Signed**.

---

## Step 12 — Coding turns the visit into a billable claim

**The event.** A coder reviews the signed charge and approves it into a **claim**.

**Who acts & what they do.** The coder approves the **charge review**, creating the claim; the demo
then attaches a real **$250 charge** and the diagnosis pointers (I49.9 palpitations, E11.9 diabetes) so
the downstream money math is meaningful.

**Under the hood.** `POST /api/charge-review/{id}/approve` + `PUT /api/claims/{id}`.

**Kanban result.** The card moves **`ready_for_coding` → `claim_needs_scrub`** (now a `claim`).
*Observed: `claim_needs_scrub` (claim).*

**Dashboard result.** **Billing → Claim Needs Scrub** chip **+1**; **Practice KPIs → Total Claims**
**+1** *(observed: claims **85 → 86**)*; **Revenue Cycle → Review**.

---

## Step 12a — AI automation runs on the claim

**The event.** With every automation feature ON, the claim is run through the AI assistants before a
human spends time on it.

**Who acts & what they do.** The system runs **coding assist** (code suggestions), **denial-risk
scoring** (bands the claim), and an **autopilot one-tap** execution against the real claim.

**Under the hood.** `POST /api/coding/suggest`, `POST /api/claims/{id}/risk-score`,
`POST /api/autopilot-executions`. *Observed: coding suggestions returned, **risk band = low**,
autopilot **executed**.*

**Kanban result.** The claim card stays in **`claim_needs_scrub`** now carrying a **risk badge**.
*Observed: `claim_needs_scrub` (claim).*

**Dashboard result.** **Denial Risk Tiers → Low** **+1**; the **Autopilot** and **Automation** widgets
register the activity.

---

## Step 13 — Pre-submission scrub

**The event.** The claim is validated against scrub rules before it leaves the building.

**Who acts & what they do.** The biller runs the **claim scrub**; a clean verdict is returned.

**Under the hood.** `GET /api/claim-scrub-preview`.

**Kanban result.** The card stays in **`claim_needs_scrub`** with a clean verdict. *Observed:
`claim_needs_scrub` (claim).*

**Dashboard result.** **Billing → Claim Needs Scrub**; **Revenue Cycle → Review**.

---

## Step 14 — Submit the 837 to the clearinghouse

**The event.** The clean claim is transmitted to the clearinghouse as an **837** electronic claim.

**Who acts & what they do.** The biller **submits** the claim; an **837 batch** is generated (one claim
submitted).

**Under the hood.** `POST /api/edi` with `{ claimIds: [...] }` — produces the 837 batch and queues it
for the clearinghouse.

**Kanban result.** The card moves **`claim_needs_scrub` → `ready_to_submit`**. *Observed:
`ready_to_submit` (claim).*

**Dashboard result.** **Billing → Ready To Submit**; the **EDI queue** moves *(observed: workflow
ediQueue **0 → 1**)*; **Revenue Cycle → Submitted**; **Practice KPIs → Submitted Today**.

---

## Necessary external steps — the clearinghouse & payer round-trip (EDI)

Once the 837 leaves the building, the next responses come from **outside the practice**. In production
these inbound X12 files are produced by the clearinghouse and the payer; the demo **simulates** them so
the claim can reach a terminal state. Each is clearly an external step.

| # | External response | Sender | Meaning | Kanban result (observed) | Dashboard | Ingest |
|---|---|---|---|---|---|---|
| E1 | **TA1** interchange ack (clean, ack A) | Clearinghouse | the 837 *envelope* was received and well-formed | stays `ready_to_submit` | Billing → Ready To Submit | `POST /api/edi/ta1` |
| E2 | **999** functional ack (0 errors) | Clearinghouse | the 837 *transaction set* was syntactically accepted | stays `ready_to_submit` | Billing → Ready To Submit | `POST /api/edi/999` |
| E3 | **277CA** claim ack (A1 — accepted) | Payer | the **payer accepted the claim into adjudication** | moves to **`payer_response`** | Payer / Denials / A/R → Payer Response | `POST /api/edi/277` |

*Observed at E3: the card moved into **`payer_response`** (matched 1, status acknowledged).*

---

## Step 15 — DENIAL: the payer denies for lack of documentation

**The event.** The payer's **first adjudication** rejects the claim — the required clinical
documentation was not received (**CARC 16**, remark codes **M127 / N706**). This is the most common
real-world denial and the reason the appeal pathway exists.

**Who acts & what they do.** The denial lands in **Denial Management**, auto-categorized as
**documentation**, denied amount **$250**.

**Under the hood.** `POST /api/denials` (CARC 16, category, appeal deadline) + `PUT /api/claims/{id}`
(`denied`).

**Kanban result.** The claim card moves to **`denial_appeal`**. *Observed: `denial_appeal` (claim).*

**Dashboard result.** **Payer / Denials / A/R → Denial / Appeal** chip **+1**; **Denials → Denied**
**+1** *(observed: denied claims **11 → 12**, total denials **10 → 11**, open-denials workflow queue
**8 → 9**)*; **Revenue Cycle → Denied**; **Top Denial Reasons → CARC 16**; **Deadlines → Appeal**.

---

## Step 16 — APPEAL: the biller drafts and submits an appeal

**The event.** The practice fights the denial by submitting the missing documentation with an appeal
letter.

**Who acts & what they do.** The biller uses the **appeal-drafter automation** to generate the appeal
letter, attaches the signed office note / vitals / assessment, and **submits** the appeal to the payer.

**Under the hood.** `POST /api/appeals/generate/{denialId}` (the drafter) + `POST /api/appeals`
(`submitted`).

**Kanban result.** The card reads **`denial_appeal`** with an **appeal: submitted** state. *Observed:
`denial_appeal` (claim).*

**Dashboard result.** **Denials → Appeal** **+1**; the open-denials workflow queue moves back **9 → 8**
(it's now an appeal-in-progress, not an unworked denial); **RCM Autopilot → Denials**; the
**Automation** widget registers the drafter.

---

## Step 17 — PARTIAL PAYMENT: the appeal partially succeeds

**The event.** The payer reprocesses and **partially pays**: on the $250 charge it pays part, takes a
contractual adjustment, and leaves a small patient-responsibility residual.

**Who acts & what they do.** The payment posts: **$150 paid**, **$50 contractual adjustment**, **$50
residual**. The claim status becomes **partial**, balance **$50**.

**Under the hood.** `POST /api/manual-payments` (recomputes the claim balance; status `partial`).

**Kanban result.** The claim moves to **`patient_balance`** (status partial, $50 residual). *Observed:
`patient_balance` (claim).*

**Dashboard result.** **Payer / Denials / A/R → Patient Balance**; **Revenue Cycle → Partial**; **A/R →
0-30** aging bucket reflects the $50; **total payments +1** *(observed: payments **$3 → $4**)*;
**RCM Autopilot → Payments**.

---

## Step 18 — A/R WRITE-OFF: clear the residual and close the denial

**The event.** The remaining $50 is a small balance the practice chooses to **write off** rather than
chase, and the denial is closed out.

**Who acts & what they do.** The biller **writes off** the residual $50; the claim balance goes to
**$0** and the claim is **paid**; the denial is closed **written_off**.

**Under the hood.** `POST /api/manual-payments` (write-off adjustment) + `POST /api/denials/{id}/write-off`.

**Kanban result.** Balance → **$0**; the claim settles in **`patient_balance`** (status **paid**); the
denial closes **written_off**. *Observed: `patient_balance` (claim, paid); denial written_off.*

**Dashboard result.** **Payer / Denials / A/R → Patient Balance** (now $0); **Revenue Cycle → Paid**;
**Practice KPIs / Paid +1** *(observed: paid **0 → 1**)*; the **A/R** total drops by $50; **total
payments +1 again** (the write-off adjustment) — **+2 payments** for the journey.

---

## End-state visibility (verified this run)

When the run finishes it queries both surfaces and prints the proof, mapping the terminal lane to its
Dashboard chip:

- **Kanban board** (`/api/workflow/board`): the claim is a live work-item in lane **`patient_balance`**
  (status paid, balance $0) = **Dashboard → Payer / Denials / A/R → Patient Balance**.
- **Dashboard RCM widgets** (`/api/dashboard`), vs the post-clean baseline: **Total Claims +1**,
  **Paid +1**, **Total Denials +1**, **Payments +2** (the partial + the write-off).

The *open*-work chips net back toward baseline because the journey fully resolves (paid, written-off,
closed) — there's no *open* billing work left — while the cumulative RCM widgets retain the
contribution. There are **no residual artifacts**: the registration card cleared at scheduling, so the
board and the live Kanban agree card-for-card.

---

## The journey at a glance

| # | Step | Kanban lane (observed) | Dashboard widget → chip / counter moved |
|---|---|---|---|
| 0 | Clean + baseline | — | (baseline snapshot) |
| 1 | Self-registration | `review_registration` | **Front Desk → Review Registration** +1 |
| 2 | Confirm email | `review_registration` | same (confirmed, pending) |
| 3 | Create chart | `patient_needs_schedule` | **Review Registration** −1, **Needs Appointment** +1 |
| 4 | Reconcile history (2 problems, 3 meds) | `patient_needs_schedule` | **Needs Appointment** (chart problems/meds) |
| 5 | Coverage (Medicare + United American) | `patient_needs_schedule` | **Needs Appointment** |
| 6 | Eligibility (ACTIVE) | `patient_needs_schedule` | **Risk Rails → E2 Eligibility** |
| 7 | Schedule (registration card clears) | `patient_scheduled` | **Scheduled** +1, **Needs Appointment** −1 |
| 8 | Arrive | `patient_arrived` | **Arrived** +1 |
| 9 | Check-in / encounter | `visit_in_progress` | **Clinical → Encounter In Progress** +1; Visits in Progress → In visit |
| 10 | Rooming + vitals (128/78) | `visit_in_progress` | **Encounter In Progress**; In visit |
| 11 | Sign | `ready_for_coding` | **Billing → Ready For Coding** +1; Visits in Progress → Signed |
| 12 | Coding → claim | `claim_needs_scrub` | **Claim Needs Scrub** +1; **Total Claims +1** |
| 12a | AI automation (risk low, autopilot) | `claim_needs_scrub` | **Denial Risk Tiers → Low** +1; Autopilot / Automation |
| 13 | Scrub | `claim_needs_scrub` | **Claim Needs Scrub**; Revenue Cycle → Review |
| 14 | Submit 837 | `ready_to_submit` | **Ready To Submit**; **EDI queue +1**; Submitted Today +1 |
| E1–E3 | TA1 / 999 / 277CA | `ready_to_submit` → `payer_response` | **Payer / Denials / A/R → Payer Response** |
| 15 | **Denial (CARC 16)** | `denial_appeal` | **Denial / Appeal** +1; **Denied** +1; open denials 8→9 |
| 16 | **Appeal** | `denial_appeal` | **Denials → Appeal** +1; open denials 9→8 |
| 17 | **Partial payment ($150/$50/$50)** | `patient_balance` | **Patient Balance**; Revenue Cycle → Partial; A/R 0-30; **Payments +1** |
| 18 | **A/R write-off** | `patient_balance` (paid, $0) | **Patient Balance**; Revenue Cycle → Paid; **Paid +1**; **Payments +1** |

From Step 7 on there is **exactly one Robert card** on the board (the visit/claim card above) — the
registration card clears at scheduling, so the board and the live Kanban match card-for-card.

---

## Appendix — How to run, reset, and re-run DLP4

**Run it (primary path — the helper script).** From `jac2024/app/com/claimsprocessing`:

```
node tests/ui/build-dlp4-scenario.mjs <baseUrl> <staffEmail> <staffPassword>
```

It builds the whole journey end-to-end (automation on + exercised, external EDI acks, denial → appeal
→ partial payment → write-off) and, **after every step**, reads both surfaces and prints Robert's live
**Kanban lane** plus the **Dashboard** RCM/workflow tiles — so the per-step state in this manual is
reproducible. It finishes with a visibility verification that maps the claim's terminal lane to its
Dashboard widget → chip and prints the RCM-widget deltas.

**Log in as the patient (portal).** Sign in as **`dlp-dlp4demo@test.practiceforceone.local`** with the
DLP4 portal password (printed in the helper run output — not published here).

**Email note.** The portal login + patient email stay the synthetic, ClearDLP-sweepable address
`dlp-dlp4demo@test.practiceforceone.local` (the clean-at-first-step key). A contact email of your
choice is recorded on the chart's NOTES.

**Cleans at the FIRST step, persists at the END.** ClearDLP runs as Step 0; there is no teardown, so
the finished journey stays in the system for review.

**It survives restages.** Dr. Chen, Medicare, and United American are resolved **by name** at run
time, so new UUIDs after a re-seed don't break it.

**The external EDI + adjudication steps are simulated, on purpose.** TA1 / 999 / 277CA, the denial, the
payment, and the write-off are posted to the real ingest/RCM endpoints so the demo reaches a terminal
state. In production these arrive from the clearinghouse and payer.

---

*Reference run — live build **1612**, **2026-06-28**: Robert Castellano (MRN DLP4-DEMO); Medicare A&B +
United American; same-day 08:00 visit with Dr. Chen; vitals 128/78 · HR 72; problems 2/2, meds 3/3;
**all 22 automation flags ON** (coding assist, risk-score **low**, autopilot **executed**); claim
($250) submitted → 277CA **acknowledged** → **denied** (CARC 16 / M127) → **appealed** → **partial
payment** ($150 paid, $50 contractual adj, $50 residual) → **A/R write-off** ($50) → balance **$0**,
denial **written_off**. Per-step visibility captured on both surfaces; terminal lane `patient_balance`
= **Dashboard → Payer / Denials / A/R → Patient Balance**; RCM widgets +1 claim / +1 paid / +1 denial /
+2 payments. Driver: `tests/ui/build-dlp4-scenario.mjs` (snapshots both surfaces after each step).*
