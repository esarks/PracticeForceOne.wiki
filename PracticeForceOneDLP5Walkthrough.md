# PracticeForceOne — DLP5 AI-Capabilities Walkthrough (Verbose Training Manual)

DLP5 is the most complete single journey in PracticeForceOne. It takes **one patient (Robert
Castellano)** from a brand-new portal account all the way through the revenue cycle: a clinical visit,
**every AI feature**, claim submission, a payer **denial**, an **appeal**, a **partial payment**, an
auto-generated **secondary (Medigap) claim**, and a final **write-off** that closes the books.

&nbsp;

> ### How to read this manual
>
> Each step has four parts, written to be self-explanatory:
>
> - **Stimulus (the event)** — *what is actually happening and why*, the real-world trigger.
> - **Response (what is done)** — *exactly what the actor does, and what that accomplishes*.
> - **UI control** — a **🧑 USER** clicks a named **page + button/form** (with role/permission). Steps
>   tagged **🏥 PAYER** or **⚙ AUTOMATED** are *not* user actions; they happen by themselves (a payer
>   remittance, or a server job), so there is correctly no button and the text says how they occur.
> - **Under the hood** — the API call + the live Kanban/Dashboard movement.
>
> The automated verifier is **API-driven** (it calls endpoints; it doesn't click). Where the verifier's
> *test* endpoint differs from the real button, both are named (real button first).

&nbsp;

> ### Verification
>
> **23/23 steps, 0 non-pass** — fresh run on build **1609** (run `bpzmjihmj`), staging healthy after
> migration `028` was applied (the earlier `42703` patient-insert break is resolved). Live deltas below
> are raw `a->b` counts; cumulative counters drift run-to-run, the stable facts reproduce.

---

&nbsp;

## The patient — why these details matter

**Robert Castellano**, 68 (DOB 03/15/1958), Gulfport FL.

He's Medicare-age, so **Medicare Part A & B is primary**; he also carries a **United American Medigap**
supplement as **secondary**. That secondary is what makes the coordination-of-benefits (COB) step later
real — when Medicare leaves a balance, the system auto-bills the Medigap.

Clinically he has **Type 2 diabetes (E11.9)** and is in **prostate-cancer surveillance (C61 / Z85.46)** —
two active problems that justify the visit's coding and the later medical-necessity appeal. Vitals this
visit: BP 134/80, HR 76, weight 198.

At Step 1 the practice turns on **12 AI flags in MOCK mode**, so every AI feature runs deterministically
with no live-LLM cost.

---

&nbsp;

# Phase A — Setup, registration & chart creation

&nbsp;

## Step 0 — Clean slate · ⚙ AUTOMATED

**Stimulus.** A fresh run needs a known starting state, with no leftover Robert from a prior run.

**Response.** The harness wipes any prior DLP data and resolves the three real records the journey
attaches to **by name** — provider **Dr. Chen**, payer **Medicare**, payer **United American** — so the
journey survives a restage (it never hard-codes IDs).

**UI control.** None — this is test setup; staff never do this in production.

**Under the hood.** `POST /api/staging/clear-dlp`, `GET /api/providers`, `GET /api/payers`. Board: no card.

---

## Step 1 — Turn on the AI features · 🧑 USER

**Stimulus.** AI is off by default. Before any AI can run, an admin has to opt the practice in.

**Response.** The admin switches on all 12 AI capabilities (Copilot, coding assist, risk scoring, appeal
drafter, LLM reasoner, self-tuning rules, denial autopilot — each with its `_MOCK` twin) at **practice
scope**, in MOCK mode. This is what makes Steps 8, 11, 12, 15, 16, and 17 actually *do* something instead
of returning "feature disabled."

**UI control.** **AI Settings** page (`/ui/practice-ai-settings.html`, sidebar "AI Settings") →
**"Practice Overrides"** tab → flip the **12 toggle switches**. **Role: Admin** (a non-admin is refused
with "Admin role required to change AI flags").

**Under the hood.** `PUT /api/admin/ai-flags/{flag}?scope=practice` ×12. Board: no change (configuration).

---

## Step 2 — Robert creates his portal account and submits intake · 🧑 USER (patient)

**Stimulus.** Robert wants to be seen. As a brand-new patient he self-serves online instead of phoning
the front desk.

**Response.** On the public patient portal he fills the **new-patient intake form** — demographics,
address, **emergency contact**, Medicare + United American coverage, medical history, medications, and the
consent checkboxes — and submits it. He then proves the email is his by entering the verification code.
This creates a *portal user* and a *pending registration packet*; **no chart exists yet** — the practice
still has to review it.

**UI control.** On the **patient portal login page** (`/portal/login.html`), in the **New Patient Intake**
section, **select the practice from the Clinic dropdown** (`newPatientClinicIdentifier`), then click
**"Start New Patient Intake"** (`newPatientIntakeStartLink`). On the intake form
(`/portal/new-patient-intake.html`) fill demographics, address, emergency contact, coverage, medical
history, and consents, then click **"Send New Patient Intake"** (`submitBtn`). Confirm the emailed code on
`/portal/confirm-email.html`. **Role: none** (public self-service). *(The minimal "Create Account" on
`register.html` is the separate flow for an existing patient who just needs portal access.)*

**Under the hood.** `POST /api/portal/auth/register`; `POST /api/portal/auth/confirm-email`.
**Kanban (live):** a card **"Castellano, Robert"** appears in **`review_registration`**.
**Dashboard (live):** `portal-users 0->1 (pending 0->1)`; front-desk `pending_review 0->1`.

---

## Step 3 — Front desk reviews the request and creates the chart · 🧑 USER

**Stimulus.** A pending portal registration is sitting in the review queue; a clerk needs to vet it and
turn it into a real patient record.

**Response.** The clerk opens Robert's pending registration, confirms it's legitimate, and **creates the
patient chart** — this materializes a `patients` row, links it to his portal login, and queues a
"needs scheduling" request.

**UI control.** **Portal Users** page (`/ui/portal-users.html`, sidebar "Portal Users", **admin-only**) →
open the pending user → **"Create Patient / Chart"** button (confirm dialog).

**Under the hood.** `PUT /api/admin/portal-users/{id}/create-patient`.
**Kanban (live):** card moves **`review_registration` → `patient_needs_schedule`**.
**Dashboard (live):** portal-users `pending 1->0, active 0->1`.

---

&nbsp;

# Phase B — Coverage, eligibility & the visit

&nbsp;

## Step 4 — Establish coverage (Medicare primary + United American secondary) · 🧑 USER

**Stimulus.** A chart with no usable coverage can't be billed. Robert *typed* his insurance in the portal
intake — but typed text and card photos are evidence, not yet billable policies. This step turns that
evidence into canonical `patient_insurances` rows.

### What already happened automatically at chart creation (Step 3)

When staff created the chart, the server tried to **auto-promote** the portal coverage into
`patient_insurances` — but only under a strict rule, and with two important gaps:

- ✅ **Auto-created as a real policy** *only* for a primary/secondary/tertiary line where the patient
  typed **both a payer name and a member ID** (and it isn't self-pay). Priority, group #, plan name/type,
  subscriber name (split), DOB, and a relationship word→code map are filled in; the payer is matched in
  `payers_master` or created.
- 🖼️ **Card photos** the patient uploaded are saved as **Documents** (`document_type=insurance_card`) —
  for *every* card, **even when no policy was created**. A document is not coverage.
- ⚠️ **Medicare is never auto-promoted.** The intake captures Medicare in its **own block** (coverage
  type, member ID, card), separate from the generic "primary insurance" object — and the promoter ignores
  that block. So a Medicare-primary patient like Robert ends up with **no auto-created primary policy**,
  only a Medicare card Document.
- ⚠️ **Card-only / no-member-ID lines** are skipped entirely (no payer+member typed = no policy).

So after Step 3, Robert typically has a **Medicare card on file but no primary policy**, and the
secondary only if he typed United American's payer + member ID. The rest is left for staff to finish here.

### The "Complete Insurance From Cards" dialog — what it is and how to use it

Because of the gaps above, staff finish coverage with the **"Complete Insurance From Cards"** flow. It is
a **staff finishing tool, not an OCR import** — it does **not** read the card pixels.

**Where it is.** A blue **"Complete Insurance From Cards"** link appears on the **Kanban pre-check-in
panel** and the **Portal Users review** panel; it deep-links to **Patients → Insurance tab**
(`/ui/patients.html?...&tab=insurance`). There you see a **"Portal-submitted insurance evidence"** panel
with, per coverage, **"Add Primary / Secondary / Tertiary Insurance From Card"** buttons (plus card-image
preview links).

**How to use it (step by step):**
1. Click **"Add Primary Insurance From Card"** (or Secondary/Tertiary).
2. The insurance editor opens **pre-filled from what the patient *typed*** (member ID, group, plan,
   subscriber, relationship) and shows the **card image as a clickable preview** to eyeball.
3. **Verify the pre-filled values against the card image**, pick/confirm the payer (or **"Add Payer"** to
   create one), and fill anything blank.
4. **Save** → writes a canonical `patient_insurances` policy.

### ⚠️ Why the dialog can look "inaccurate vs. what the patient entered"

This is the confusing part — and it's pre-fill behavior, not lost data:

- **Medicare shows blank in the primary slot.** The primary pre-fill reads the generic top-level
  insurance object, **not** the Medicare block — so a Medicare-primary patient opens "Add Primary From
  Card" to empty payer/member fields even though they clearly entered Medicare (visible only as read-only
  evidence + the card image). You fill it from the evidence.
- **Payer is fuzzy-matched** (words like "insurance/health/plan" stripped) — it can pick a slightly
  different existing payer or none; always confirm the payer.
- **Relationship displays as a word, not a code.** Registration stores `spouse`/`child`; the dropdown
  expects `01`/`19`/`G8`, so it may not show selected (the server-side auto-promoter maps these, the
  dialog doesn't — re-select it).
- **Subscriber name** is split naively on the first space.
- **Card-only registrations pre-fill nothing** — the label sounds like the system read the card, but you
  must type everything from the image.

So the dialog is faithful to what the patient *typed* (where it reads the right block) but does **not**
reconcile typed text vs. the card photo, and **skips the Medicare block** — which is exactly the
"inaccurate" feeling. Staff are expected to verify against the card and correct.

**UI control.** **Patients → Insurance tab** (`/ui/patients.html`, perm **`patients.edit`**) →
**"Add Primary/Secondary/Tertiary Insurance From Card"** (or **"+ Add Insurance"** to enter manually) →
verify/confirm → **Save**.

**Under the hood.** `POST /api/patient-insurances` (one per policy; new payers via `/api/payers-master` +
`/api/practice-payers`). *(DLP5's automated Step 4 posts Medicare-primary + United-American-secondary
directly, standing in for this staff finishing step.)* Board: stays `patient_needs_schedule`.

---

## Step 5 — Verify eligibility · 🧑 USER

**Stimulus.** Before booking, the practice wants assurance Medicare is active for the date of service —
so the visit doesn't get denied for inactive coverage.

**Response.** Staff run a real-time eligibility check against the Medicare primary. A successful check
returns active coverage + benefit info, clearing the visit to be scheduled.

**UI control (any of):** **Verify Insurance** screen (`/ui/verify-insurance.html`) → **"Run eligibility"**
button; **or** the Kanban **Check-in Autopilot → "Verify insurance / Run eligibility"** button; **or** the
`patient_needs_schedule` card's **"Verify insurance"** action; **or** **Eligibility Queue**
(`/ui/eligibility-queue.html`, perm `eligibility.view`) → **"Run Batch Verification"**.

**Under the hood.** `POST /api/eligibility/check`. Board: stays `patient_needs_schedule`.

---

## Step 6 — Same-day visit: book → arrive → check in → open encounter · 🧑 USER

**Stimulus.** Eligibility is confirmed; Robert is worked in for a same-day visit with Dr. Chen.

**Response (four distinct actions).** Front desk **books** the appointment on Dr. Chen's calendar; when
Robert walks in they mark him **arrived**; they **check him in** (which is what actually creates the
clinical **encounter** — the container the provider documents into); the encounter is linked back to the
appointment. Each transition advances his Kanban card one lane.

**UI control.**
- Book → **Calendar** (`/ui/practice-ehr-calendar.html`, perm `calendar.view`) → new-appointment modal → **Save**.
- Arrive → **Kanban** *Patient Scheduled* card → **"Patient arrived"**.
- Check in → **Kanban** *Patient Arrived* card → **"Check in patient"**.
- Encounter → **New Encounter** (`/ui/practice-ehr-encounter.html`) → **"Create"** button.

**Under the hood.** `POST /api/appointments`; `PUT /api/appointments/{id}` (`arrived` → `checked_in`);
`POST /api/encounters`. **Dashboard (live):** `workflow-events`: `appointment.status_changed` ×2 +
`staging.promote_completed`.

---

## Step 7 — Rooming and vitals · 🧑 USER

**Stimulus.** Robert is roomed; a medical assistant captures objective data before the provider sees him.

**Response.** The MA records vitals (**BP 134/80, HR 76, weight 198**) into the encounter and walks the
appointment through rooming to "in progress." The vitals become part of the documentation the provider
signs and the coder bills from.

**UI control.** **Kanban** card lane actions (Rooming → Ready for Provider → Visit in Progress) +
**Encounter workspace → "Save Vitals"** button.

**Under the hood.** `PUT /api/appointments/{id}` (rooming/intake/in-progress);
`POST /api/encounters/{id}/vitals`. **Kanban (live):** **`visit_in_progress`**.

---

&nbsp;

# Phase C — Coding, claim & AI pre-submission

&nbsp;

## Step 8 — AI suggests the codes · 🧑 USER

**Stimulus.** The visit is documented; before the provider signs, the practice wants the AI to propose the
billing codes and catch compliance problems — so the claim is right the first time.

**Response.** The provider/coder asks the AI coding assistant to read the note and **suggest CPT + ICD-10
codes** — here **CPT 99214** (established patient, moderate complexity) with **E11.9 / C61 / Z85.46** —
along with NCCI/MUE edit checks. The human reviews and **accepts**; nothing is auto-billed.

**UI control.** **Charge Review** (`/ui/practice-ehr-charge-review.html`, sidebar "Charge Review") →
**"Suggest Codes"** button → review → **"Accept"**.

**Under the hood.** Real button → `POST /api/charge-review/{id}/suggest-codes`. *(The verifier exercises a
test-only `POST /api/coding/suggest` — same idea, no button.)* Board: stays `visit_in_progress`.

---

## Step 9 — Provider signs the note → charge review opens · 🧑 USER

**Stimulus.** The note is complete and coded; the provider must legally **sign** it before it can bill.

**Response.** The provider saves the SOAP note and **signs** the encounter. Signing locks the
documentation and **automatically opens a charge review** — the billing-side worklist item that turns a
clinical visit into a claim.

**UI control.** **Encounter workspace** → **"Save Note"** button → **"Sign" / "Sign Encounter"** button
(`encounterSignBtn`; the UI won't let you sign without a chief complaint + note body).

**Under the hood.** `PUT /api/encounters/{id}/note`; `PUT /api/encounters/{id}` (`ready_to_sign`);
`POST /api/encounters/{id}/sign`. **Kanban (live):** **`ready_for_coding`**.

---

## Step 10 — Coder approves the charge → a billable claim ($200) · 🧑 USER

**Stimulus.** A signed charge review is waiting; the coder verifies the charges and turns it into a claim.

**Response.** The coder reviews the charge lines and **approves**, which creates a **$200 claim** with a
claim number. This is the first real revenue-cycle object — from here it's a billing artifact, not a
clinical one.

**UI control.** **Charge Review** → **"Approve & Create Claim"** button (validates charge lines first).

**Under the hood.** `POST /api/charge-review/{id}/approve`. **Kanban (live):** **`claim_needs_scrub`**.
**Dashboard (live):** `claims 85->86 [draft 59->60]`.

---

## Step 11 — AI scores denial risk before submission · ⚙ AUTOMATED

**Stimulus.** A fresh claim is about to be submitted; the practice wants to know if it's likely to be
denied *before* it goes out, so a risky claim can be fixed first.

**Response.** The system **automatically** scores the claim's denial risk (a rule-based predictor reads
eligibility freshness, code edits, authorization, etc.) and tags it with a risk tier. **No one clicks a
button** — it runs as part of the pre-submission pipeline; the score surfaces on the AI Features panel.

**Under the hood.** Production reads `/api/workflow/claim-review`. *(The verifier calls a test-only `POST
/api/ml/predict`.)* Board: stays `claim_needs_scrub`.

---

## Step 12 — Biller asks the Copilot about the claim · 🧑 USER

**Stimulus.** The biller wants a plain-language second opinion on this specific claim before submitting.

**Response.** The biller types a question into the **Copilot** ("what's the denial risk on this claim and
what should I check?"); the tool-using assistant looks up the claim, reads the risk score and open edits,
and answers with concrete checks. It's a **read-only advisor** — it changes nothing.

**UI control.** **AI Features** page (`/ui/ai-features.html`) → chat box ("Ask a question about your claims
data…") → **"Send"** button (`chatSendBtn`).

**Under the hood.** `POST /api/copilot/chat`. Board: stays `claim_needs_scrub`.

---

&nbsp;

# Phase D — Submission, denial & appeal

&nbsp;

## Step 13 — Submit the claim to the clearinghouse (837) · 🧑 USER

**Stimulus.** The biller is satisfied; the claim goes to the payer via the clearinghouse.

**Response.** The biller **submits** the claim. The server builds the **837 EDI** transaction and queues
it to the clearinghouse; the claim leaves "draft" and enters the submitted/EDI queue awaiting the payer's
response.

**UI control.** **Claims** page (`/ui/claims.html`, sidebar "Claims", perm `claims.view`) → per-claim
**"Submit"** button, or bulk **"Submit to Clearinghouse"**.

**Under the hood.** Real buttons → `POST /api/claims/{id}/submit` / `/api/claims/bulk/submit` (server emits
the 837). *(The verifier uses a test-only `POST /api/edi` shortcut.)* **Kanban (live):**
**`ready_to_submit`**. **Dashboard (live):** `draft 60->59, ready_to_submit 0->1`; `ediQueue 0->1`.

---

## Step 14 — The payer denies it (CO-50, non-covered) · 🏥 PAYER

**Stimulus.** The payer adjudicates the claim and decides it won't pay — **CARC CO-50, "non-covered
service,"** for the full $200.

**Response.** This is **not a staff action** — the denial arrives **automatically from the clearinghouse
as an 835 remittance**, the system ingests it, books the denial, and drops it onto the **denial
worklist**. *(If a remittance ever has to be entered by hand, the fallback is **Remittance**
(`/ui/remittance.html`) → **"Import ERA (835)"** → **"Import & Parse"**; the verifier posts a synthetic
835 to simulate the payer.)*

**Under the hood.** `POST /api/era` (synthetic CARC 50); `GET /api/denials`. **Kanban (live):** card →
**`denial_appeal`**. **Dashboard (live):** `denied 11->12, ready_to_submit 1->0`; `denials 8->9, ediQueue
1->0`; `automation-activity era.denials +1, erasProcessed 0->1`; event `auto_era_denial`; denials `10->11`.

---

## Step 15 — AI drafts the appeal letter · 🧑 USER

**Stimulus.** A CO-50 denial is wrong here — the visit was medically necessary (diabetes follow-up +
cancer surveillance). The practice will appeal, and wants the AI to draft the argument.

**Response.** The biller clicks generate; the **AI appeal drafter** produces a medical-necessity letter
citing the patient's active problems. It comes back **review-required** (`humanReviewRequired: true`) — a
human must read and approve it before anything is filed; the AI never auto-submits an appeal.

**UI control.** **Appeals** page (`/ui/appeals.html`, sidebar "Appeals", perm `denials.view`) → New Appeal
modal → **"✨ Generate with Claude AI"** button (`generateLetterBtn`, perm **`ai.appeal.generate`**).

**Under the hood.** Real button → `POST /api/denials/{id}/draft-appeal?preview=true`. *(The verifier uses a
test-only `POST /api/appeal-generation`.)* Board: stays `denial_appeal`.

---

## Step 16 — Denial autopilot: record, hard-stop, reversal · ⚙ AUTOMATED (telemetry)

**Stimulus.** The practice wants the safety properties of the denial autopilot demonstrated: that it
records its reasoning, that it **cannot act autonomously past a hard stop**, and that a reversible action
can be undone.

**Response.** When staff use the Kanban autopilot actions, the client autopilot engine writes an
**executions ledger entry fire-and-forget** (reason → draft → score). A `full_auto` attempt is **blocked
by a server-enforced hard stop** (no AI files an appeal without human sign-off, regardless of confidence);
a reversible "suggest" entry can be reversed. There is **no single button** — the ledger write is
telemetry, and the server independently enforces the gate.

**Under the hood.** `POST /api/autopilot-executions` (+ `/{id}/reverse`, test-only). Board: stays
`denial_appeal`.

---

## Step 17 — Self-tuning rule discovery · ⚙ AUTOMATED

**Stimulus.** The new denial is fresh evidence; the system should *learn* from the practice's denial
history to prevent repeats.

**Response.** A **backend job** mines recent denials for payer/CARC/code patterns and writes **candidate
rules** to a review queue. Critically, candidates are **never auto-applied** — a human must approve them.
No user action; it runs server-side.

**Under the hood.** `POST /api/rule-candidates/discover`; `GET /api/rule-candidates`. Board: stays
`denial_appeal`.

---

&nbsp;

# Phase E — Payment, write-off & close

&nbsp;

## Step 18 — Appeal filed → partial overturn → payment + auto-secondary (COB) · 🧑 USER + 🏥 PAYER

**Stimulus.** The reviewed appeal is filed; the payer reconsiders and agrees to pay **part** of the
charge — which then triggers coordination-of-benefits to the Medigap secondary.

**Response (user + payer).** **User:** files the appeal, walks it through review → finalize, and resolves
the denial. **Payer (automatic):** sends a **corrected paying 835 for $150**.

The system then does something powerful on its own — because Robert has a **secondary**, it
**auto-generates a secondary (Medigap) claim** for the remaining balance and surfaces a **patient-balance**
card. So one appeal yields three effects: the denial flips to *partial-paid*, a new secondary claim
appears in `ready_to_submit`, and a patient-responsibility card is created.

**UI control (user parts).** File appeal — **Denials** → **"+ Create New Appeal"** / row **"Appeal"** (perm
`denials.appeal`) → **"Submit Appeal"**; review/finalize on **AI Features** (**"Approve"**, then **"Edit"
→ "Save Changes"**); resolve on **Denials** detail → **"Resolve"** (perm `denials.work`). **Payer part:**
the paying 835 arrives via the ERA feed (no button).

**Under the hood.** `POST /api/appeals` → `/review` → `/final` → `PUT /status` (overturned) →
`POST /api/denials/{id}/resolve` → `POST /api/era` ($150). **Kanban (live):** new **`ready_to_submit`**
(secondary claim) + **`patient_balance`**. **Dashboard (live):** `claims 86->87 [denied 12->11, partial
5->6, ready 1->2]`; `denials 9->8, ediQueue 0->1`; `appealsGenerated +1, era.payments +1, erasProcessed
1->2, secondaryClaims +1`; events `auto_era_payment, auto_secondary_claim, auto_appeal_generated`.

---

## Step 19 — Write off the residual → claim closed · 🧑 USER

**Stimulus.** After the partial recovery, a small residual remains that won't be collected; the biller
closes it out so the account doesn't sit open forever.

**Response.** The biller **writes off** the residual on the denial. This zeroes the outstanding balance and
closes the financial loop ($150 recovered + residual written off = the $200 accounted for). It's a
guarded, permissioned, irreversible action.

**UI control.** **Denials** detail modal (`/ui/denials.html`) → **"Write Off"** action (`detailWriteOffBtn`,
confirm "Write off this denial? This action cannot be undone.", perm **`denials.writeoff`**).

**Under the hood.** `POST /api/denials/{id}/write-off`. Board: denial → `written_off`.

---

## Step 20 — AI capabilities summary · ⚙ AUTOMATED (read-only)

**Stimulus.** The journey is done; the practice wants a recap of what the AI layer actually did.

**Response.** The system reads the final flag state and prints a one-line recap (flags enabled, top CPT,
risk score, Copilot session, appeal length, autopilot ledger, rule candidates, financial close). Nothing
is changed — it reads and reports.

**Under the hood.** `GET /api/admin/ai-flags`. Board: no change.

---

## Teardown · ⚙ AUTOMATED

`POST /api/staging/clear-dlp` removes the run so the next one starts clean.

**Dashboard (live):** `claims 87->85 [partial 6->5, ready 2->1]`; `ediQueue 1->0`; `denials 11->10`;
`portal-users 1->0`.

---

&nbsp;

## At a glance — actor + control

| # | Step | Actor | Exact UI control |
|---|---|---|---|
| 1 | Enable AI | 🧑 USER | AI Settings toggles (admin) |
| 2 | Portal intake | 🧑 USER | select **Clinic** dropdown → **"Start New Patient Intake"** → **"Send New Patient Intake"** (portal) |
| 3 | Create chart | 🧑 USER | **"Create Patient / Chart"** (Portal Users, admin) |
| 4 | Coverage | 🧑 USER | **"+ Add Insurance"** (Patients, `patients.edit`) |
| 5 | Eligibility | 🧑 USER | **"Run eligibility"** (Verify Insurance / Kanban autopilot / card / Eligibility Queue) |
| 6 | Book→arrive→check-in→encounter | 🧑 USER | Calendar **Save** + Kanban **Arrived/Check-in** + **Create** encounter |
| 7 | Rooming + vitals | 🧑 USER | Kanban lane actions + **"Save Vitals"** |
| 8 | AI coding | 🧑 USER | **"Suggest Codes"** (Charge Review) |
| 9 | Sign note | 🧑 USER | **"Save Note"** + **"Sign"** (Encounter) |
| 10 | Approve → claim | 🧑 USER | **"Approve & Create Claim"** (Charge Review) |
| 11 | Denial-risk | ⚙ AUTOMATED | none (auto scoring) |
| 12 | Copilot | 🧑 USER | **"Send"** (AI Features) |
| 13 | Submit 837 | 🧑 USER | **"Submit to Clearinghouse"** (Claims) |
| 14 | CO-50 denial | 🏥 PAYER | none (ERA feed; fallback "Import ERA (835)") |
| 15 | AI appeal | 🧑 USER | **"✨ Generate with Claude AI"** (Appeals) |
| 16 | Autopilot | ⚙ AUTOMATED | none (telemetry; staff trigger via Kanban autopilot) |
| 17 | Rule discovery | ⚙ AUTOMATED | none (backend → review queue) |
| 18 | Appeal→payment+COB | 🧑 USER + 🏥 PAYER | Denials/Appeals/AI-Features buttons; payment via ERA feed |
| 19 | Write-off | 🧑 USER | **"Write Off"** (Denials detail, `denials.writeoff`) |
| 20 | AI summary | ⚙ AUTOMATED | none (read-only) |

Every 🧑 USER step has a concrete button/form; only 🏥 PAYER (the denial + paying 835, via the clearinghouse
ERA feed) and ⚙ AUTOMATED (risk scoring, autopilot telemetry, rule discovery, the summary/teardown) have
no button — by design, those are not user actions.

---

&nbsp;

## Appendix — run it

```
node tests/ui/verify-dlp-dashboard-kanban-per-step.mjs \
  https://claimsprocessing-api-jlf45pqlma-uc.a.run.app ptm@esarks.com password dlp5
```

The runner is API-driven (it asserts the journey logic + the board/dashboard state). To click through it
as a human, follow the **Exact UI control** column. In-app: **Staging → UAT Tests → DLP5 Journey**.

*Last clean verification: build **1609** (run `bpzmjihmj`), 23/23, 0 non-pass — staging healthy after
migration 028.*
