# PracticeForceOne — DLP5 AI-Capabilities Walkthrough (Training Manual)

**What this is.** DLP5 is the AI-capabilities + full-financial-close journey for one patient (Robert
Castellano): clinical visit → AI features (coding, risk, Copilot, appeal, autopilot, rule discovery,
summary) → claim → **CO-50 denial → appeal → partial payment → COB secondary bill → write-off → claim
closed**.

> ## ⚠️ Read this first — automated test vs. real UI
> The automated verifier (`tests/ui/verify-dlp-dashboard-kanban-per-step.mjs`) drives this journey by
> **calling the API directly** — it does **not** click buttons. This manual therefore lists, for each
> step, the **real UI click-path** a human would take (page URL + exact button + role/permission).
>
> **Some journey steps do not correspond to a real staff button**, and a few call a *different*
> endpoint than the production UI. Those are marked **⚙ Automation / simulated** with how it actually
> happens in production. The honest list:
> | DLP5 step | Journey calls | Real production action |
> |---|---|---|
> | 8 AI coding | `POST /api/coding/suggest` *(test-only)* | **"Suggest Codes"** on Charge Review → `/api/charge-review/{id}/suggest-codes` |
> | 11 denial-risk | `POST /api/ml/predict` *(test-only)* | automated pre-submission scoring (AI Features risk panel) |
> | 13 submit 837 | `POST /api/edi` *(test/staging shortcut)* | **"Submit"/"Submit to Clearinghouse"** on Claims → `/api/claims/{id}/submit` |
> | 14 denial / 18 payment | `POST /api/era` (synthetic 835) | a real 835 **arrives automatically via the clearinghouse ERA feed**; manual fallback = **"Import ERA (835)"** on Remittance |
> | 15 appeal draft | `POST /api/appeal-generation` *(test-only)* | **"✨ Generate with Claude AI"** on Appeals → `/api/denials/{id}/draft-appeal` |
> | 16 autopilot | `POST /api/autopilot-executions` (+`/reverse`) | ledger write is fire-and-forget telemetry from the autopilot engine; `/reverse` is test-only |
> | 17 rule discovery | `POST /api/rule-candidates/discover` *(test/backend)* | automated self-tuning; candidates land on a human review queue, never auto-applied |

> **Last verified end-to-end:** live build **1607** (`3.1.448+build.1607.734303b9e`), 2026-06-30 —
> **23/23 steps passed, 0 non-pass** (run `b1mubqsam`), step-by-step with a Dashboard + Kanban read after
> every step. `Kanban (live)` / `Dashboard (live)` lines are raw deltas (`a->b`); cumulative automation
> counters drift run-to-run, the stable facts (claims rebucketing, lane moves, +1 deltas) reproduce.

---

## The patient (persona)

| Field | Value |
|---|---|
| Name | Robert Castellano |
| Sex / Language | Male / English |
| DOB | 03/15/1958 (Medicare-age, 68) |
| Address | 1605 Royal Palm Drive S Apt C, Gulfport, FL 33707 |
| Primary insurance | Medicare Part A & B |
| Secondary insurance | United American (Medigap) |
| Visit reason | Diabetes follow-up + prostate-cancer surveillance |
| Provider | Dr. Chen |

History: Type 2 diabetes (E11.9); prostate cancer (C61 / Z85.46, s/p radiation, surveillance); meds
Tresiba, Ozempic, Rosuvastatin. Vitals this visit: BP 134/80, HR 76, temp 98.2°F, wt 198 lb, ht 70 in.

**12 AI flags enabled (MOCK mode)** at Step 1: `COPILOT_ENABLED(+_MOCK)`, `CODING_ASSIST_ENABLED(+_MOCK)`,
`RISK_SCORING_ENABLED(+_MOCK)`, `APPEAL_DRAFTER_ENABLED(+_MOCK)`, `LLM_REASONER_ENABLED(+_MOCK)`,
`SELF_TUNING_RULES_ENABLED`, `DENIAL_AUTOPILOT_ENABLED`.

---

## Step 0 — Pre-journey setup *(⚙ automation)*

**Event.** A run begins; the slate is cleared and runtime anchors (Dr. Chen, Medicare, United American)
are resolved by name.
**UI click-path.** None — this is harness setup. (The human equivalent of "clear data" is the Staging
tools page; staff never run this in production.)
**API:** `POST /api/staging/clear-dlp`; `GET /api/providers`; `GET /api/payers`.
**Kanban:** no card. **Dashboard:** no change.

---

## Step 1 — Admin enables AI features

**Event.** The practice turns on every AI capability in MOCK mode (no live-LLM cost).
**UI click-path.** **AI Settings** page (`/ui/practice-ai-settings.html`, sidebar **"AI Settings"**) →
**"Practice Overrides"** tab → flip each flag's **toggle switch** (12 of them). **Requires Admin** (a
non-admin gets *"Admin role required to change AI flags"*).
**API:** `PUT /api/admin/ai-flags/{flag}?scope=practice` ×12; `GET /api/admin/ai-flags` (page load).
**Kanban:** no card. **Dashboard:** no change (flag state isn't a board surface).

---

## Step 2 — Robert self-registers (patient portal)

**Event.** Robert establishes care online.
**UI click-path.** **Patient portal** (`/portal/register.html` → full intake `/portal/new-patient-intake.html`)
→ fills the intake form → **"Create Account"** button → redirected to **confirm-email** page → enters
the emailed code. **No staff role** — public patient self-service.
**API:** `POST /api/portal/auth/register`; `POST /api/portal/auth/confirm-email`.
**Kanban (live):** new card **"Castellano, Robert"** in **`review_registration`**.
**Dashboard (live):** `portal-users 0->1 (pending 0->1)`; front-desk `pending_review 0->1`.

---

## Step 3 — Staff create the chart

**Event.** A front-desk admin reviews the pending registration.
**UI click-path.** **Portal Users** page (`/ui/portal-users.html`, sidebar **"Portal Users"**, **admin-only**)
→ open the pending user → **"Create Patient / Chart"** button (confirm dialog). Creates the `patients`
chart, links the portal user, queues a schedule request.
**API:** `PUT /api/admin/portal-users/{id}/create-patient`.
**Kanban (live):** card → **`patient_needs_schedule`** (this schedule-request card lingers there for the
rest of the journey).
**Dashboard (live):** portal-users `pending 1->0, active 0->1`; `pending_review 1->0`.

---

## Step 4 — Coverage captured (Medicare + United American)

**Event.** The chart has no coverage on file.
**UI click-path.** **Patients** page / patient chart (`/ui/patients.html`, sidebar **"Patients"**) →
**"+ Add Insurance"** button (`addInsuranceBtn`, perm **`patients.edit`**) → Add-Insurance modal → Save.
Repeat for secondary. *(Card-driven variants exist: "Add Primary/Secondary/Tertiary Insurance From Card".)*
**API:** `POST /api/patient-insurances` ×2 (primary Medicare, secondary United American).
**Kanban (live):** stays `patient_needs_schedule`. **Dashboard (live):** no counted change.

---

## Step 5 — Eligibility verification

**Event.** Confirm Medicare is active before scheduling.
**UI click-path.** **Verify Insurance** screen (`/ui/verify-insurance.html`) → **"Run eligibility"**
button (`runEligibilityBtn`). *(Also reachable from the Kanban Check-in Autopilot "Verify insurance /
Run eligibility" button, and from the **Eligibility Queue** page, sidebar **"Eligibility Queue"**, perm
**`eligibility.view`** — which also has **"Run Batch Verification"**.)*
**API:** `POST /api/eligibility/check` (serviceType 30).
**Kanban (live):** stays `patient_needs_schedule`. **Dashboard (live):** no counted change.

---

## Step 6 — Same-day visit: book → arrive → check-in → encounter

**Event.** Robert is seen the same day.
**UI click-path (multiple controls):**
- **Book:** **Calendar** (`/ui/practice-ehr-calendar.html`, sidebar **"Calendar"**, perm `calendar.view`)
  → new-appointment modal → **Save**.
- **Arrive:** **Kanban** *Patient Scheduled* card → **"Patient arrived"** action.
- **Check-in:** **Kanban** *Patient Arrived* card → **"Check in patient"** action.
- **Encounter:** **New Encounter** page (`/ui/practice-ehr-encounter.html`, sidebar **"New Encounter"**)
  → **"Create"** button (`encounterSubmitBtn`).
**API:** `POST /api/appointments`; `PUT /api/appointments/{id}` (`arrived`, then `checked_in`);
`POST /api/encounters`.
**Kanban (live):** card progresses toward `visit_in_progress`.
**Dashboard (live):** `workflow-events` newest = `appointment.status_changed` ×2 + `staging.promote_completed`.

---

## Step 7 — Rooming / vitals

**Event.** The MA rooms Robert and records vitals.
**UI click-path.** Lane progression is via **Kanban** card actions (lanes *Rooming/Intake In Progress →
Ready For Provider → Visit In Progress*). Vitals: **Encounter workspace**
(`/ui/practice-ehr-encounter.html`) → **"Save Vitals"** button.
**API:** `PUT /api/appointments/{id}` (`rooming_in_progress`/`intake_complete`/`in_progress`);
`POST /api/encounters/{id}/vitals` (BP 134/80, HR 76, wt 198).
**Kanban (live):** **`visit_in_progress`** (+ lingering `patient_needs_schedule`).
**Dashboard (live):** `workflow-events` = `appointment.status_changed` ×3.

---

## Step 8 — AI coding suggestions  *(⚙ endpoint mismatch)*

**Event.** Before signing, the AI proposes CPT/ICD + compliance checks.
**UI click-path (production).** **Charge Review** page (`/ui/practice-ehr-charge-review.html`, sidebar
**"Charge Review"**) → **"Suggest Codes"** button → review → **"Accept"**. *(This calls
`POST /api/charge-review/{id}/suggest-codes` — the real AI-coding action.)*
**API the journey calls:** `POST /api/coding/suggest` — **test-only; no production button.** (It returns
CPT 99214 + E11.9/C61/Z85.46 with NCCI/MUE hints in mock.)
**Kanban (live):** no lane change (`visit_in_progress`). **Dashboard (live):** no counted change.

---

## Step 9 — Provider signs the note → charge review

**Event.** Documentation complete; the visit can't bill until signed.
**UI click-path.** **Encounter workspace** (`/ui/practice-ehr-encounter.html`) → **"Save Note"** button
→ **"Sign"** / **"Sign Encounter"** button (`encounterSignBtn`; UI gate requires chief complaint + note
body). Signing opens a charge review. *(`ready_to_sign` is a Kanban lane state, not a discrete button.)*
**API:** `PUT /api/encounters/{id}/note`; `PUT /api/encounters/{id}` (`ready_to_sign`);
`POST /api/encounters/{id}/sign`.
**Kanban (live):** **`ready_for_coding`**. **Dashboard (live):** no snapshot change (lane move).

---

## Step 10 — Charge approved → billable claim ($200)

**Event.** A signed charge review awaits the coder.
**UI click-path.** **Charge Review** page (`/ui/practice-ehr-charge-review.html`) → **"Approve & Create
Claim"** button (validates charge lines first).
**API:** `POST /api/charge-review/{id}/approve`.
**Kanban (live):** **`claim_needs_scrub`**. **Dashboard (live):** `claims 85->86 [draft 59->60]`.

---

## Step 11 — AI denial-risk scoring  *(⚙ automation)*

**Event.** Pre-submission, score the claim's denial risk.
**UI click-path.** **No staff button** — production risk scoring is **automated** (the **AI Features**
risk panel reads `/api/workflow/claim-review`). The journey's `POST /api/ml/predict` is **test/staging
only** (the Staging tools use a path-param variant).
**API the journey calls:** `GET /api/ml/status`; `POST /api/ml/predict` (`{claimId}`).
**Kanban (live):** `claim_needs_scrub`. **Dashboard (live):** no counted change (writes the claim's risk tier).

---

## Step 12 — Biller asks the Copilot

**Event.** The biller wants the AI assistant's read before submitting.
**UI click-path.** **AI Features** page (`/ui/ai-features.html`) → chat box (*"Ask a question about your
claims data…"*) → **"Send"** button (`chatSendBtn`).
**API:** `POST /api/copilot/chat`.
**Kanban (live):** `claim_needs_scrub` (read-only advisor). **Dashboard (live):** no counted change.

---

## Step 13 — Submit the claim (837)  *(⚙ endpoint mismatch)*

**Event.** Risk reviewed; submit to the clearinghouse.
**UI click-path (production).** **Claims** page (`/ui/claims.html`, sidebar **"Claims"**, perm
`claims.view`) → per-claim **"Submit"** button, or bulk **"Submit to Clearinghouse"**. *(These call
`/api/claims/{id}/submit` / `/api/claims/bulk/submit`; the server builds the 837. **EDI Queue** is the
monitoring board.)*
**API the journey calls:** `POST /api/edi` — **test/staging shortcut; no normal-page button.**
**Kanban (live):** **`ready_to_submit`**. **Dashboard (live):** `draft 60->59, ready_to_submit 0->1`;
`workflow-summary ediQueue 0->1`.

---

## Step 14 — DENIAL: CO-50 non-covered  *(⚙ simulated payer event)*

**Event.** The payer adjudicates and **denies CO-50** (non-covered, full $200).
**UI click-path.** **No staff action** — a real 835/denial **arrives automatically via the clearinghouse
ERA feed**. The manual fallback is **Remittance** page (`/ui/remittance.html`, sidebar **"Remittance"**,
perm `payments.view`) → **"Import ERA (835)"** → **"Import & Parse"** (perm `payments.post`). DLP5 posts
a synthetic `.835` to simulate the payer. The denial then appears on **Denials** (`/ui/denials.html`,
sidebar **"Denials"**, perm `denials.view`).
**API the journey calls:** `POST /api/era` (CARC 50 835); `GET /api/denials`.
**Kanban (live):** **`denial_appeal`**.
**Dashboard (live):** `denied 11->12, ready_to_submit 1->0`; `denials 8->9, ediQueue 1->0`;
`automation-activity era.denials 82->83, erasProcessed 0->1`; `workflow-events auto_era_denial`;
denials total `10->11`.

---

## Step 15 — AI appeal letter  *(⚙ endpoint mismatch)*

**Event.** The CO-50 needs a medical-necessity appeal.
**UI click-path (production).** **Appeals** page (`/ui/appeals.html`, sidebar **"Appeals"**, perm
`denials.view`) → New Appeal modal → **"✨ Generate with Claude AI"** button (`generateLetterBtn`, perm
**`ai.appeal.generate`**) → calls `/api/denials/{denialId}/draft-appeal?preview=true`. *(The Denials page
has a similarly-named "Generate with AI" that calls a different endpoint, `/generate-appeal`.)*
**API the journey calls:** `POST /api/appeal-generation` (**test-only**) with fallback to
`POST /api/denials/{id}/draft-appeal` (the real one).
**Kanban (live):** `denial_appeal`. **Dashboard (live):** no snapshot change.

---

## Step 16 — Denial autopilot (record + hard-stop + reversal)  *(⚙ automation/telemetry)*

**Event.** Demonstrate the autopilot's record / hard-stop-gate / reversibility.
**UI click-path.** **No dedicated button.** The executions-ledger write is **fire-and-forget telemetry**
from the client autopilot engine when staff use **Kanban autopilot actions**; the server independently
enforces the hard stop / risk pass. The `/reverse` call is **test-only** (Kanban's "Undo arrival/check-in"
reverse appointment status, not the ledger).
**API the journey calls:** `POST /api/autopilot-executions` (record + hard-stop), `…/{id}/reverse`.
**Kanban (live):** `denial_appeal` (advisory metadata, no lane move). **Dashboard (live):** Autopilot
ledger entries; no counted board change.

---

## Step 17 — Self-tuning rule discovery  *(⚙ automation)*

**Event.** The new denial feeds the self-tuning engine.
**UI click-path.** **No staff button** — discovery is **automated/backend**; candidates land on a human
review queue and are **never auto-applied**.
**API the journey calls:** `POST /api/rule-candidates/discover`; `GET /api/rule-candidates`.
**Kanban (live):** `denial_appeal`. **Dashboard (live):** no counted change.

---

## Step 18 — Appeal filed → partial overturn → PAYMENT + COB secondary

**Event.** The biller files the appeal; the payer partially overturns and pays; the Medigap secondary is
auto-billed for the balance.
**UI click-path (production, multi-control):**
- **File appeal:** **Denials** page → **"+ Create New Appeal"** / row **"Appeal"** (perm
  `denials.appeal`) → **"Submit Appeal"**; or **Appeals** page **"+ New Appeal" → "Submit Appeal"**.
- **Review / finalize:** **AI Features** page → appeal row **"Approve"**, then **"Edit" → "Save Changes"**.
- **Resolve denial:** **Denials** detail modal → **"Resolve"** (perm `denials.work`).
- **Payment:** the corrected paying 835 **arrives via the ERA feed** (simulated here, as in Step 14).
**API the journey calls:** `POST /api/appeals` → `/review` → `/final` → `PUT /status` (overturned) →
`POST /api/denials/{id}/resolve` (partial) → `POST /api/era` (paying 835, $150). *(Note: the journey uses
`POST` for `/review`/`/final` where the UI uses `PUT` — same lifecycle, different verb.)*
**Kanban (live):** new **`ready_to_submit`** (auto-generated secondary claim) + **`patient_balance`** card.
**Dashboard (live):** `claims 86->87 [denied 12->11, partial 5->6, ready 1->2]`; `denials 9->8,
ediQueue 0->1`; `automation-activity appealsGenerated 160->161, era.payments 172->173, erasProcessed
1->2, secondaryClaims 30->31`; `workflow-events auto_era_payment, auto_secondary_claim, auto_appeal_generated`.

---

## Step 19 — Residual written off → claim closed

**Event.** The $50 the payer still won't cover is written off.
**UI click-path.** **Denials** detail modal (`/ui/denials.html`) → **"Write Off"** action
(`detailWriteOffBtn`, confirm *"Write off this denial? This action cannot be undone."*, perm
**`denials.writeoff`**). *(Bulk equivalent "Write Off Selected" hits `/api/denials/bulk/write-off`.)*
**API:** `POST /api/denials/{denialId}/write-off`.
**Kanban (live):** no lane move (denial → `written_off`). **Dashboard (live):** no snapshot change.

---

## Step 20 — AI capabilities summary

**Event.** Recap of everything exercised, incl. the financial close.
**UI click-path.** Read-only recap (no button); flag state confirmed on **AI Settings**.
**API:** `GET /api/admin/ai-flags`.
**Kanban (live):** no change. **Dashboard (live):** no change.

---

## Teardown — ClearDLP *(⚙ automation)*

`POST /api/staging/clear-dlp` removes the run. **Dashboard (live):** `claims 87->85 [partial 6->5,
ready 2->1]`; `ediQueue 1->0`; `erasProcessed 2->0`; `denials 11->10`; `portal-users 1->0`. **Kanban:** no card.

---

## The journey at a glance

`U` = real user button · `⚙` = automation/simulated (no staff button, or different endpoint than the live UI).

| # | Step | Type | Real UI control (page) | Kanban (live) |
|---|---|---|---|---|
| 1 | Enable 12 AI flags | U | toggles on **AI Settings** (admin) | — |
| 2 | Portal self-registration | U | **"Create Account"** (patient portal) | `review_registration` |
| 3 | Create patient chart | U | **"Create Patient / Chart"** (Portal Users, admin) | `patient_needs_schedule` |
| 4 | Coverage (Medicare + United American) | U | **"+ Add Insurance"** (Patients, `patients.edit`) | `patient_needs_schedule` |
| 5 | Eligibility | U | **"Run eligibility"** (Verify Insurance / Eligibility Queue) | `patient_needs_schedule` |
| 6 | Book → arrive → check-in → encounter | U | Calendar **Save** + Kanban **Arrived/Check-in** + **Create** encounter | → visit lanes |
| 7 | Rooming + vitals | U | Kanban lane actions + **"Save Vitals"** | `visit_in_progress` |
| 8 | AI coding | ⚙ | real: **"Suggest Codes"** (Charge Review, diff. endpoint) | `visit_in_progress` |
| 9 | Sign note → charge review | U | **"Save Note"** + **"Sign"** (Encounter) | `ready_for_coding` |
| 10 | Charge → claim ($200) | U | **"Approve & Create Claim"** (Charge Review) | `claim_needs_scrub` |
| 11 | Denial-risk scoring | ⚙ | automated (AI Features risk panel) | `claim_needs_scrub` |
| 12 | Copilot chat | U | **"Send"** (AI Features) | `claim_needs_scrub` |
| 13 | Submit 837 | ⚙ | real: **"Submit"/"Submit to Clearinghouse"** (Claims, diff. endpoint) | `ready_to_submit` |
| 14 | CO-50 denial | ⚙ | simulated payer; real: ERA feed / **"Import ERA (835)"** (Remittance) | `denial_appeal` |
| 15 | AI appeal letter | ⚙ | real: **"✨ Generate with Claude AI"** (Appeals, diff. endpoint) | `denial_appeal` |
| 16 | Denial autopilot | ⚙ | telemetry from autopilot engine; `/reverse` test-only | `denial_appeal` |
| 17 | Rule discovery | ⚙ | automated backend; candidates → human review queue | `denial_appeal` |
| 18 | Appeal → payment + COB secondary | U/⚙ | Denials/Appeals/AI-Features buttons; **payment via ERA feed** | `ready_to_submit` + `patient_balance` |
| 19 | Write-off | U | **"Write Off"** (Denials detail, `denials.writeoff`) | (denial → written_off) |
| 20 | AI summary | U | read-only recap | — |

---

## Appendix — How to run

```
node tests/ui/verify-dlp-dashboard-kanban-per-step.mjs \
  https://claimsprocessing-api-jlf45pqlma-uc.a.run.app ptm@esarks.com password dlp5
```
Runs each scenario (reset, 00–20, teardown) and reads the Kanban DOM + dashboard endpoints after every
step. In-app: **Staging → UAT Tests → DLP5 Journey**. The runner is **API-driven** — it asserts the
journey logic and the resulting board/dashboard state; it does not exercise the HTML controls listed
above. To click through the journey as a human, follow the **Real UI control** column.

*Reference build — live **1607** (`734303b9e`), 2026-06-30, run `b1mubqsam`: 23/23 passed, 0 non-pass.*
