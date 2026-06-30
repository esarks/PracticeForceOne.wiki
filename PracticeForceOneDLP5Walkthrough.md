# PracticeForceOne — DLP5 AI-Capabilities Walkthrough (Training Manual)

DLP5 runs one patient (Robert Castellano) end-to-end: clinical visit → 8 AI features → claim →
**CO-50 denial → appeal → partial payment → COB secondary bill → write-off → claim closed.**

> ## How to read this — actor + control on every step
> The automated verifier (`tests/ui/verify-dlp-dashboard-kanban-per-step.mjs`) is **API-driven** (it
> calls endpoints; it does not click). This manual instead documents **who acts and exactly what they
> click.** Every step is tagged:
>
> - **🧑 USER** — a person performs it: the step names the **page + button/form** (and role/permission).
> - **🏥 PAYER** / **⚙ AUTOMATED** — *not* a user action (a payer remittance, or a server-automated job),
>   so there is correctly **no button**; the note says how it actually happens.
>
> Where the journey's *test* endpoint differs from the real UI control, both are shown (real button first).

> **Verification.** Last clean end-to-end run: **23/23, 0 non-pass** on build **1607** (`b1mubqsam`),
> step-by-step with a Dashboard + Kanban read after each step. `Kanban/Dashboard (live)` lines are the
> raw deltas (`a->b`); cumulative counters drift run-to-run, the stable facts reproduce.
> ⚠️ **Build 1608 note:** the `create-patient` endpoint is currently returning HTTP 500 (step 3) — a
> server regression unrelated to this journey's definition, flagged to the owning lane.

---

## Persona
Robert Castellano · M · DOB 03/15/1958 (68) · Gulfport FL · **Medicare A&B** (primary) + **United
American** Medigap (secondary) · T2 diabetes (E11.9) + prostate-cancer surveillance (C61/Z85.46) ·
Dr. Chen. Vitals: BP 134/80, HR 76, wt 198. 12 AI flags enabled in MOCK mode at Step 1.

---

## Step 0 — Setup · ⚙ AUTOMATED
No user action. Harness clears prior DLP data and resolves anchors (Dr. Chen, Medicare, United
American). API `POST /api/staging/clear-dlp`, `GET /api/providers`, `GET /api/payers`.
**Kanban:** no card. **Dashboard:** none.

## Step 1 — Enable AI features · 🧑 USER
**Click:** **AI Settings** (`/ui/practice-ai-settings.html`, sidebar "AI Settings") → **"Practice
Overrides"** tab → flip the **12 flag toggle switches**. **Role:** Admin (non-admin → "Admin role
required to change AI flags").
**API:** `PUT /api/admin/ai-flags/{flag}?scope=practice` ×12.
**Kanban:** none. **Dashboard:** none.

## Step 2 — Patient self-registers · 🧑 USER (patient)
**Click:** **Patient portal** → `/portal/new-patient-intake.html` → fill the intake form → **"Create
Account"** button → on `/portal/confirm-email.html` enter the emailed code → submit. **Role:** none
(public self-service).
**API:** `POST /api/portal/auth/register`; `POST /api/portal/auth/confirm-email`.
**Kanban (live):** new card in **`review_registration`**. **Dashboard (live):** `portal-users 0->1
(pending 0->1)`; `pending_review 0->1`.

## Step 3 — Staff create the chart · 🧑 USER
**Click:** **Portal Users** (`/ui/portal-users.html`, sidebar "Portal Users", **admin-only**) → open
the pending user → **"Create Patient / Chart"** button (confirm dialog).
**API:** `PUT /api/admin/portal-users/{id}/create-patient`.
**Kanban (live):** card → **`patient_needs_schedule`**. **Dashboard (live):** portal-users `pending
1->0, active 0->1`.

## Step 4 — Coverage · 🧑 USER
**Click:** **Patients** chart (`/ui/patients.html`, sidebar "Patients") → **"+ Add Insurance"** button
(`addInsuranceBtn`, perm **`patients.edit`**) → Add-Insurance form → Save. Repeat for secondary.
**API:** `POST /api/patient-insurances` ×2 (Medicare primary, United American secondary).
**Kanban (live):** stays `patient_needs_schedule`. **Dashboard:** none.

## Step 5 — Eligibility · 🧑 USER
**Click (any of):** **Verify Insurance** screen (`/ui/verify-insurance.html`) → **"Run eligibility"**
button; **or** the Kanban **Check-in Autopilot → "Verify insurance / Run eligibility"** button; **or**
the `patient_needs_schedule` card → **"Verify insurance"** action; **or** **Eligibility Queue**
(`/ui/eligibility-queue.html`, perm `eligibility.view`) → **"Run Batch Verification"**.
**API:** `POST /api/eligibility/check`.
**Kanban (live):** stays `patient_needs_schedule`. **Dashboard:** none.

## Step 6 — Visit: book → arrive → check-in → encounter · 🧑 USER
**Click (sequence):**
- **Book:** **Calendar** (`/ui/practice-ehr-calendar.html`, "Calendar", perm `calendar.view`) →
  new-appointment modal → **Save**.
- **Arrive:** **Kanban** *Patient Scheduled* card → **"Patient arrived"** action.
- **Check-in:** **Kanban** *Patient Arrived* card → **"Check in patient"** action.
- **Encounter:** **New Encounter** (`/ui/practice-ehr-encounter.html`, "New Encounter") → **"Create"**
  button.
**API:** `POST /api/appointments`; `PUT /api/appointments/{id}` (`arrived`, `checked_in`);
`POST /api/encounters`.
**Kanban (live):** advances toward `visit_in_progress`. **Dashboard (live):** `workflow-events`:
`appointment.status_changed` ×2 + `staging.promote_completed`.

## Step 7 — Rooming / vitals · 🧑 USER
**Click:** **Kanban** card lane actions (Rooming → Ready for Provider → Visit in Progress) + **Encounter
workspace → "Save Vitals"** button (BP 134/80, HR 76, wt 198).
**API:** `PUT /api/appointments/{id}` (rooming_in_progress/intake_complete/in_progress);
`POST /api/encounters/{id}/vitals`.
**Kanban (live):** **`visit_in_progress`**. **Dashboard (live):** `workflow-events`:
`appointment.status_changed` ×3.

## Step 8 — AI coding suggestions · 🧑 USER
**Click:** **Charge Review** (`/ui/practice-ehr-charge-review.html`, sidebar "Charge Review") →
**"Suggest Codes"** button → review → **"Accept"**. (Returns CPT 99214 + E11.9/C61/Z85.46 + NCCI/MUE.)
**API:** real button → `POST /api/charge-review/{id}/suggest-codes`. *(The verifier's `POST
/api/coding/suggest` is a test-only path with no button.)*
**Kanban (live):** `visit_in_progress`. **Dashboard:** none.

## Step 9 — Sign note → charge review · 🧑 USER
**Click:** **Encounter workspace** → **"Save Note"** button → **"Sign"** / **"Sign Encounter"** button
(`encounterSignBtn`; UI gate: chief complaint + note body required). Signing opens a charge review.
**API:** `PUT /api/encounters/{id}/note`; `PUT /api/encounters/{id}` (ready_to_sign);
`POST /api/encounters/{id}/sign`.
**Kanban (live):** **`ready_for_coding`**. **Dashboard:** none (lane move).

## Step 10 — Approve charge → claim ($200) · 🧑 USER
**Click:** **Charge Review** → **"Approve & Create Claim"** button (validates charge lines first).
**API:** `POST /api/charge-review/{id}/approve`.
**Kanban (live):** **`claim_needs_scrub`**. **Dashboard (live):** `claims 85->86 [draft 59->60]`.

## Step 11 — Denial-risk scoring · ⚙ AUTOMATED
**No user action.** Pre-submission risk is scored automatically (the AI Features risk panel reads
`/api/workflow/claim-review`). *(The verifier's `POST /api/ml/predict` is a test-only path; there is no
staff button.)*
**Kanban (live):** `claim_needs_scrub`. **Dashboard:** none (writes the claim's risk tier).

## Step 12 — Biller asks the Copilot · 🧑 USER
**Click:** **AI Features** (`/ui/ai-features.html`) → chat box ("Ask a question about your claims
data…") → **"Send"** button (`chatSendBtn`).
**API:** `POST /api/copilot/chat`.
**Kanban (live):** `claim_needs_scrub` (read-only advisor). **Dashboard:** none.

## Step 13 — Submit claim (837) · 🧑 USER
**Click:** **Claims** (`/ui/claims.html`, sidebar "Claims", perm `claims.view`) → per-claim **"Submit"**
button, or bulk **"Submit to Clearinghouse"**.
**API:** real buttons → `POST /api/claims/{id}/submit` / `/api/claims/bulk/submit` (server builds the
837). *(The verifier's `POST /api/edi` is a test/staging shortcut.)*
**Kanban (live):** **`ready_to_submit`**. **Dashboard (live):** `draft 60->59, ready_to_submit 0->1`;
`ediQueue 0->1`.

## Step 14 — Payer denies CO-50 · 🏥 PAYER
**No user action.** The payer adjudicates and returns a **CO-50** (non-covered, $200) — it arrives
**automatically via the clearinghouse ERA feed**. *(Manual fallback if needed: **Remittance**
(`/ui/remittance.html`, perm `payments.view`) → **"Import ERA (835)"** → **"Import & Parse"**. The
verifier posts a synthetic `.835` to simulate the payer.)*
**API:** `POST /api/era` (synthetic CARC 50); `GET /api/denials`.
**Kanban (live):** **`denial_appeal`**. **Dashboard (live):** `denied 11->12, ready_to_submit 1->0`;
`denials 8->9, ediQueue 1->0`; `era.denials +1, erasProcessed 0->1`; `auto_era_denial`; denials `10->11`.

## Step 15 — Generate AI appeal letter · 🧑 USER
**Click:** **Appeals** (`/ui/appeals.html`, sidebar "Appeals", perm `denials.view`) → New Appeal modal →
**"✨ Generate with Claude AI"** button (`generateLetterBtn`, perm **`ai.appeal.generate`**).
**API:** real button → `POST /api/denials/{id}/draft-appeal?preview=true`. *(The verifier's `POST
/api/appeal-generation` is a test-only path.)*
**Kanban (live):** `denial_appeal`. **Dashboard:** none.

## Step 16 — Denial autopilot (record / hard-stop / reversal) · ⚙ AUTOMATED (telemetry)
**No discrete button for the ledger.** When staff use **Kanban autopilot actions**, the client autopilot
engine writes the executions ledger **fire-and-forget**; the server independently enforces the hard-stop
/ risk gate. *(The verifier's `/reverse` call is test-only.)*
**API:** `POST /api/autopilot-executions` (+ `/{id}/reverse`).
**Kanban (live):** `denial_appeal`. **Dashboard:** Autopilot ledger entries; no counted board change.

## Step 17 — Self-tuning rule discovery · ⚙ AUTOMATED
**No user action.** A backend job mines denial history for payer-rule candidates; they land on a human
review queue and are **never auto-applied**. *(Verifier's `POST /api/rule-candidates/discover` is
test/backend.)*
**Kanban (live):** `denial_appeal`. **Dashboard:** none.

## Step 18 — Appeal → partial overturn → PAYMENT + COB secondary · 🧑 USER + 🏥 PAYER
**User clicks:** file the appeal — **Denials** → **"+ Create New Appeal"** / row **"Appeal"** (perm
`denials.appeal`) → **"Submit Appeal"**; review/finalize on **AI Features** (**"Approve"**, then
**"Edit" → "Save Changes"**); resolve on **Denials** detail → **"Resolve"** (perm `denials.work`).
**Payer (no button):** the corrected paying 835 arrives via the ERA feed (simulated here).
**API:** `POST /api/appeals` → `/review` → `/final` → `PUT /status` (overturned) →
`POST /api/denials/{id}/resolve` → `POST /api/era` ($150 paid).
**Kanban (live):** new **`ready_to_submit`** (auto-generated secondary claim) + **`patient_balance`**.
**Dashboard (live):** `claims 86->87 [denied 12->11, partial 5->6, ready 1->2]`; `denials 9->8, ediQueue
0->1`; `appealsGenerated +1, era.payments +1, erasProcessed 1->2, secondaryClaims +1`; `auto_era_payment,
auto_secondary_claim, auto_appeal_generated`.

## Step 19 — Write off residual · 🧑 USER
**Click:** **Denials** detail modal (`/ui/denials.html`) → **"Write Off"** action (`detailWriteOffBtn`,
confirm "Write off this denial? This action cannot be undone.", perm **`denials.writeoff`**).
**API:** `POST /api/denials/{id}/write-off`.
**Kanban (live):** denial → `written_off` (no lane move). **Dashboard:** none.

## Step 20 — AI summary · ⚙ AUTOMATED (read-only)
**No user action.** Reads final AI-flag state and prints the capability recap. API `GET
/api/admin/ai-flags`. **Kanban/Dashboard:** none.

## Teardown · ⚙ AUTOMATED
`POST /api/staging/clear-dlp`. **Dashboard (live):** `claims 87->85 [partial 6->5, ready 2->1]`;
`ediQueue 1->0`; `denials 11->10`; `portal-users 1->0`. **Kanban:** no card.

---

## At a glance — actor & control per step

| # | Step | Actor | Exact UI control |
|---|---|---|---|
| 1 | Enable 12 AI flags | 🧑 USER | toggles on **AI Settings** (admin) |
| 2 | Self-registration | 🧑 USER | **"Create Account"** form (portal) |
| 3 | Create chart | 🧑 USER | **"Create Patient / Chart"** (Portal Users, admin) |
| 4 | Coverage | 🧑 USER | **"+ Add Insurance"** form (Patients, `patients.edit`) |
| 5 | Eligibility | 🧑 USER | **"Run eligibility"** (Verify Insurance / Kanban autopilot / card / Eligibility Queue) |
| 6 | Book→arrive→check-in→encounter | 🧑 USER | Calendar **Save** + Kanban **Arrived/Check-in** + **Create** encounter |
| 7 | Rooming + vitals | 🧑 USER | Kanban lane actions + **"Save Vitals"** |
| 8 | AI coding | 🧑 USER | **"Suggest Codes"** (Charge Review) |
| 9 | Sign note | 🧑 USER | **"Save Note"** + **"Sign"** (Encounter) |
| 10 | Approve → claim | 🧑 USER | **"Approve & Create Claim"** (Charge Review) |
| 11 | Denial-risk | ⚙ AUTOMATED | none (automatic scoring) |
| 12 | Copilot | 🧑 USER | **"Send"** (AI Features) |
| 13 | Submit 837 | 🧑 USER | **"Submit to Clearinghouse"** (Claims) |
| 14 | CO-50 denial | 🏥 PAYER | none (ERA feed; fallback "Import ERA (835)") |
| 15 | AI appeal | 🧑 USER | **"✨ Generate with Claude AI"** (Appeals, `ai.appeal.generate`) |
| 16 | Autopilot | ⚙ AUTOMATED | none (telemetry; staff trigger via Kanban autopilot) |
| 17 | Rule discovery | ⚙ AUTOMATED | none (backend → human review queue) |
| 18 | Appeal→payment+COB | 🧑 USER + 🏥 PAYER | Denials/Appeals/AI-Features buttons; payment via ERA feed |
| 19 | Write-off | 🧑 USER | **"Write Off"** (Denials detail, `denials.writeoff`) |
| 20 | AI summary | ⚙ AUTOMATED | none (read-only recap) |

**Every 🧑 USER step maps to a concrete button/form above.** The only steps without a control are 🏥 PAYER
(the denial + paying 835, which arrive via the clearinghouse ERA feed) and ⚙ AUTOMATED (risk scoring,
autopilot telemetry, rule discovery, the read-only summary/teardown) — by design, those are not user
actions.

---

## Appendix — run it
```
node tests/ui/verify-dlp-dashboard-kanban-per-step.mjs \
  https://claimsprocessing-api-jlf45pqlma-uc.a.run.app ptm@esarks.com password dlp5
```
The runner is **API-driven** (asserts journey logic + board/dashboard state); to *click through* it as a
human, follow the **Exact UI control** column. In-app catalog: **Staging → UAT Tests → DLP5 Journey**.

*Last clean verification: build **1607** (`b1mubqsam`), 23/23, 0 non-pass. Build 1608 `create-patient`
500 flagged separately.*
