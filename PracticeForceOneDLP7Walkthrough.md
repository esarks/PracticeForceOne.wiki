# PracticeForceOne — DLP7 MR7 + MR8 Verification Walkthrough (Security & Data-Integrity Journey)

**Last reviewed: 2026-07-24**

**What this is.** A complete, teachable, step-by-step walk through **one patient's journey** whose purpose
is to **prove the system delivers the targeted goals of Major Release 7 (MR7) and Major Release 8 (MR8)**.
Where DLP4/5/6 are happy-path clinical journeys, DLP7 runs the same revenue-cycle backbone **and asserts,
at each step, the security and data-integrity guarantees** those releases target: portal account-lockout,
RBAC per-role enforcement, generated-CRUD write-reply honesty, error sanitization, atomic encounter-sign,
durable audit logging, eRx drug-safety, field-integrity, MFA step-up, break-glass accountability, and the
health DB probe. Patient: **Marcus Ellison**.

Every flag-gated assertion **auto-detects the live platform flag** (`RBAC_ENFORCEMENT_ENABLED`,
`MFA_LOGIN_ENFORCEMENT_ENABLED`, `DRUG_INTERACTION_CHECK_ENABLED`) via
`GET /api/admin/ai-flags?scope=global` and asserts the **correct behavior for whichever mode is live** — so
DLP7 stays green whether or not the founder has flipped a switch, and a genuine **enforcement gap fails
loudly** (that is the point).

For **every step** this manual now gives you **six** teaching pieces:

1. **The event** — what is happening in the real world at this moment.
2. **What is being tested & why** — the exact MR7/MR8 guarantee, the failure mode it protects against, and
   what a regression would look like in the wild.
3. **Try it yourself** — a click-by-click UI path (screen → tab → button → field values) you can follow in
   the deployed app, plus a DevTools/PowerShell recipe where the probe has no UI surface.
4. **Under the hood** — the exact API call(s), request payload, and codes/dollar amounts.
5. **Pass / fail criteria** — precisely what output proves the guarantee, and precisely what output would
   expose a problem.
6. **Kanban / Dashboard** — the surface deltas observed live during the pinned run.

> **Last verified end-to-end:** patient **`Ellison-d7px-ngwwzww7`**, **2026-07-07 01:12 UTC**, **20/20
> steps, 0 non-pass** on build **1681** (`f6cc54498`, health-verified before and after the run) via
> `bin\dlp7-verify.ps1` — trace `bin/dlp7-results/dlp7-verify-20260706-211246.log`. **This run certifies
> the founder demo-night build**: everything shipped across builds 1671–1681 (the encounter overhaul —
> in-place med/order/diagnosis edit + chart-wide med lists, the check-in-review repair + insurance
> promotion, the kanban↔encounter practice-context fixes, direct eRx send from the board, encounter
> auto-resume, the billing-page navigation) held under the full journey: portal registration → approval →
> scheduling → visit → coding → claim (+1 draft) → EDI → ERA payment + denial automation (draft→partial,
> ediQueue +1, erasProcessed +2, denials +1) → patient balance → symmetric teardown (claims/denials/
> portal-users all returned to baseline). Live flag modes this run: **RBAC ENFORCEMENT = ON**, **portal
> MFA = LIVE (enforced-when-enrolled, M7-18)**, staff `MFA_LOGIN_ENFORCEMENT` still founder-window;
> drug-safety auto-detected per flag. Dashboard note: 5 steps moved a dashboard surface this run (the
> in-memory automation counters reset with the freshly promoted revision — environmental, not a
> regression; see the 1669 certification for the same pattern).
>
> **Prior milestone run:** runId `d7px`, 2026-07-05, 20/20 on build **1659** through the
> screenshot-capturing headless-browser harness — the illustrated companion
> **`PracticeForceOneDLP7Walkthrough.docx`** (in this wiki repo) carries 45 live screenshots of that run
> (per step: the Kanban board with Marcus's card outlined red + the functional screen — plus the patient
> portal for Step 1, the RBAC Admin matrix, the Audit page, Settings/MFA, and the literal `/api/health`
> JSON). **That run found and fixed two real M8-21 enforcement gaps**: `POST /encounters/{id}/sign`
> (clinical.sign) and `POST /erx/prescriptions` (erx.prescribe) were served from self-mounting route
> contexts that bypass the central RBAC gate, so *any* role could sign an encounter or transmit a
> prescription. Both were fixed (internal flag-gated `checkPermission`, mirroring AuthorizationsRoutes)
> and verified live: front_desk/viewer get 403 on those writes, 200 on reads. A systematic audit of every
> self-mounting context was handed to the MR8 owner — and independently re-confirmed on 2026-07-06: the
> central `JacHttp.guard` covers only static/fallback contexts, so per-route enforcement (as these fixes
> did) is the correct pattern; see the M7-15 SecurityFilter readiness assessment. (Earlier baselines:
> 20/20 on builds 1664 and 1669 — see `dlp7-certification-build1669-20260706.md` — and 1630 `4c7316e26`.)

**Durability.** DLP7 is fully self-provisioning and idempotent — it mints a unique `runId`, creates its own
patient/coverage/encounter/claim, and provisions **disposable role users** (`front_desk`, `biller`,
`viewer`) idempotently (login-or-create), issuing per-role calls with **their** bearer tokens. It resolves
its anchors and tears itself down. It runs green on a freshly deployed **and** freshly restaged
environment; optional/undeployed endpoints degrade gracefully.

---

## Three ways to run DLP7

| How | What you do | What you get |
|---|---|---|
| **Automated (recommended)** | From the claimsprocessing folder: `bin\dlp7-verify.ps1` | Headless isolated Chrome drives all 20 steps, prints the per-step Dashboard+Kanban trace, saves it to `bin/dlp7-results/dlp7-verify-<timestamp>.log`, exits 0 = PASS / 1 = FAILED / 2 = could-not-run. Your own browser is never touched. |
| **From inside the app** | Log in as the harness admin → sidebar **Testing** → find the **DLP7** journey group in the scenario catalog → run the chain top-to-bottom (RESET → 00 → 01 … → teardown) | Same 20 steps, executed in *your* browser tab; per-step detail strings appear in the results panel and persist to run history. |
| **Manually, screen by screen** | Follow every **Try it yourself** block below | You personally reproduce each security probe and see the pass/fail evidence with your own eyes. This is the mode this document is written for. |

**Prerequisites for manual mode.** An admin login on the staging deployment
(`https://claimsprocessing-api-jlf45pqlma-uc.a.run.app/ui/login.html`), plus two browser windows: one on the
**Kanban board** and one on the **Dashboard**, so you can watch the card and the counters move after each
step. For the API-only probes you'll use the browser **DevTools console** (F12 → Console) or PowerShell —
each such step includes a paste-ready snippet.

> **A note on the DevTools snippets.** The staff app stores its bearer token in `localStorage`. In any
> logged-in app tab, `localStorage.getItem('token')` (or the session copy the app keeps) authenticates you
> as *yourself*. The snippets below use `fetch(...)` with and without that header to demonstrate
> authenticated vs unauthenticated behavior.

---

## How to read this: the two surfaces

- **The Kanban board** (`GET /api/workflow/board`) — the patient's card walking the lanes. Card:
  `Ellison-<runId>, Marcus`.
- **The Dashboard** — the same model as counters/RCM widgets. Absolute counts reflect the busy staging
  practice; the **movement** each step causes is what matters.

Most DLP7 steps are **security assertions that move nothing on the board** — that's expected; the value is
in the **Pass/fail** line.

---

## The patient (persona)

| Field | Value |
|---|---|
| **Name** | Marcus Ellison (`Ellison-<runId>`) |
| **Sex / DOB / Phone** | Male / 04/10/1962 / (727) 555-0177 |
| **Portal account** | `dlp-<runId>@test.practiceforceone.local` / `Dlp7Sec#2026` |
| **Primary insurance** | Medicare A & B, subscriber ID `DLP7MBI<rr>`, group `MCRAB` (captured at check-in) |
| **Provider** | Dr. Chen |
| **Reason for visit** | Low back pain — verification visit |
| **Diagnosis / charge** | Low back pain **M54.5** / office visit **CPT 99213** ($150) |
| **Prescription** | Meloxicam 15 mg tablet (RxNorm 858777), 1 tab PO daily, #30 |
| **Financial close** | 835 billed $200 → Medicare paid **$150** → contractual write-off **$50** |
| **Role users provisioned** | `dlp7-frontdesk@`, `dlp7-biller@`, `dlp7-viewer@esarks.com` (disposable, for RBAC probes) |

---

## Setup (harness — not operator steps)

### S0. `uat-dlp7-reset` / `uat-dlp7-00` — fresh slate + anchors + role users + flag detection *(harness)*

- **The event.** The harness wipes any previous DLP run, mints this run's identity, resolves its anchors,
  detects the live security-flag modes, and provisions the disposable role users it will impersonate later.
- **What is being tested & why.** Nothing asserted yet — but this step decides **which mode every flag-gated
  assertion will check**. If the founder flips `RBAC_ENFORCEMENT_ENABLED` tomorrow, DLP7 does not go red; it
  starts asserting the *enforced* contract instead of the *dormant* one. That's what makes it a regression
  tripwire rather than a snapshot.
- **Try it yourself.** You can see the same flag readout the harness sees: log in as admin, open DevTools
  Console and paste:
  ```js
  fetch('/api/admin/ai-flags?scope=global', { headers: { Authorization: 'Bearer ' + localStorage.getItem('token') } })
    .then(r => r.json()).then(j => console.table((j.platformFlags || j.data?.platformFlags || [])
      .filter(f => /RBAC_ENFORCEMENT|MFA_LOGIN_ENFORCEMENT|DRUG_INTERACTION/.test(f.flagName))));
  ```
  On the pinned run this printed `RBAC_ENFORCEMENT_ENABLED = true`, `MFA_LOGIN_ENFORCEMENT_ENABLED = false`
  (drug-interaction flag absent ⇒ OFF).
- **Under the hood.** `POST /api/staging/clear-dlp {dryRun:false, confirm:true, runId}`; resolve **Dr. Chen**
  (`GET /api/providers?practiceId=`) + **Medicare** payer (`GET /api/payers-master`); read
  `GET /api/admin/ai-flags?scope=global`; for each of `front_desk`/`biller`/`viewer`: `POST /api/auth/login`,
  and if absent `POST /api/users {email, password, firstName, lastName, role, practiceId}` then login —
  caching each **bearer token**.
- **Pass / fail.** Passes when anchors resolve, flags are captured, and three role tokens are obtained.
- **Kanban / Dashboard.** No patient; no change. (Board baseline this run: 41 cards.)

---

## Phase A — Intake & the MR7 lockout

### Step 1 — Minimal registration + **M7-1 portal account-lockout**

- **The event.** Marcus registers online with the bare minimum; then an attacker (simulated) hammers his
  brand-new portal account with wrong passwords.
- **What is being tested & why.** **M7-1**: the portal login must **lock the account (HTTP 423)** after a
  short streak of failed attempts, and the lock must fire **before** the password check so it can't be used
  as a password oracle. The failure mode this protects against is **credential stuffing / brute force** on
  patient portal accounts — the most exposed login surface the product has. A regression would look like:
  7 wrong passwords in a row and every response is still `401 Unauthorized` (meaning an attacker gets
  unlimited guesses).
- **Try it yourself.**
  1. Open the **patient portal** login page (the `/portal` entry point of the deployed app).
  2. In the **Clinic** dropdown pick the staging practice, then click **"Start New Patient Intake."**
  3. Fill only the identity block — First name `Marcus`, Last name `Ellison-test`, DOB `04/10/1962`, sex
     `Male`, phone `(727) 555-0177`, an email you control, a password — check **"I need an appointment"**
     and give a reason. Leave insurance/history/meds **empty** (that's the point — deferred intake). Click
     **"Send New Patient Intake."**
  4. Enter the emailed 6-digit confirmation code on the confirm screen.
  5. Now the probe: on the portal **login** form, enter that email with a **wrong password** and submit.
     Repeat. On the pinned run the streak went `401, 401, 401, 401, 423` — by the 5th attempt the portal
     answered **"account locked"** and kept answering locked even for the *correct* password until the
     lockout window expires.
- **Under the hood.** `POST /api/portal/auth/register {…minimal identity/contact only…}` →
  `POST /api/portal/auth/confirm-email {email, code}`; then up to 7×
  `POST /api/portal/auth/login { email, password: "wrong-N" }`.
- **Pass / fail.** **Pass:** a `423` appears somewhere in the attempt streak. **Fail (M7-1 GAP):** all 7
  attempts return `401` — the step fails with *"portal lockout never returned 423 after 7 wrong logins"*
  and lists the observed statuses so you can see exactly how far the streak got.
- **Kanban.** Card **`Ellison-<runId>, Marcus`** appears in **`review_registration`** (board 41→42).
  **Dashboard.** portal-users **2→3** (pending **0→1**), **pending_review 0→1**.

### Step 2 — Staff review → create the chart

- **The event.** The front desk admits Marcus as a patient.
- **What is being tested & why.** The registration-to-chart handoff — the pipeline that turns a portal
  packet into a `patients` row. Not an MR7/MR8 assertion per se, but every later probe needs a real
  `patientId`, and this step re-proves the handoff works on every build.
- **Try it yourself.** In the staff app sidebar open **Portal Users**. Marcus's registration shows as
  **pending**. Open it, review the (deliberately sparse) packet, and click **"Create Patient / Chart."**
  The row flips to **active** and now carries a linked patient chart.
- **Under the hood.** `PUT /api/admin/portal-users/{portalUserId}/create-patient {status:"active"}` —
  retried up to 8× on transient read-after-write lag, with a recovery read of
  `GET /api/admin/portal-users/{id}` if the response body lags the write.
- **Pass / fail.** **Pass:** a `patientId` comes back (from the response or the recovery read). **Fail:**
  no patient id after 8 retries.
- **Kanban.** Card advances to **`patient_needs_schedule`**. **Dashboard.** portal-users pending **1→0**,
  **active 2→3**, pending_review **1→0**.

---

## Phase B — RBAC enforcement & data-integrity

### Step 3 — **M8-21 RBAC Phase-3: read-vs-write enforcement**

- **The event.** Prove the central RBAC gate denies **writes** by role and never blocks **reads**.
- **What is being tested & why.** **M8-21** put a permission gate in front of the write endpoints
  (`payments.post`, `authorizations.manage`, `clinical.sign`, `erx.prescribe`, …). This step tests the gate
  **from three directions at once**, because each direction has its own failure mode:
  1. *Reads must stay open* — an over-eager gate that 403s a front-desk user's patient list breaks the
     practice on day one.
  2. *A role **without** the permission must be denied the write* — the actual security guarantee. With
     RBAC ON, `front_desk` posting a manual payment must get **403**. If it doesn't, the release's central
     promise is silently broken (an **enforcement gap**).
  3. *A role **with** the permission must never be denied* — a matrix error (biller missing
     `payments.post`) would block real work; the step fails on any biller 403.
- **Try it yourself.**
  1. To see the permission matrix itself, open **RBAC Admin** (`rbac-admin.html`) — roles down the side,
     operations across; confirm `front_desk` lacks `payments.post` and `biller` has it.
  2. Create a throwaway front-desk login: **Users → Add User**, role **Front Desk**, any email/password.
     Log in as that user in a private window.
  3. As front-desk: open **Patients** — the list loads normally (**reads ungated**). Now open **Payments**
     and try to post a manual payment — the app surfaces a **permission denied** error (the API answered
     403).
  4. Repeat the payment as a **biller** user — it is accepted (validation errors aside), never 403.
  5. No-UI variant (DevTools, as the front-desk user):
     ```js
     fetch('/api/manual-payments', { method:'POST', headers:{ 'Content-Type':'application/json',
       Authorization:'Bearer ' + localStorage.getItem('token') }, body:'{}' }).then(r => console.log(r.status));
     ```
     Expect **403** with RBAC ON.
- **Under the hood.** As **front_desk**: `GET /api/patients?practiceId=` (must be 200) and
  `POST /api/manual-payments {}` (must be 403 when RBAC ON, must *not* be 403 when OFF). As **biller**:
  `POST /api/manual-payments {}` (must never be 403).
- **Pass / fail.** This run (RBAC **ON**): front_desk read **200** ✓, front_desk write **403** ✓, biller
  write not-403 ✓. **Fail signatures:** front_desk write ≠ 403 with RBAC ON → *"M8-21 ENFORCEMENT GAP"*;
  front_desk write = 403 with RBAC OFF → *"gate misfiring while dormant"*; biller 403 → *"M8-21 MATRIX
  GAP"*.
- **Kanban / Dashboard.** No change (security assertion).

### Step 4 — Check-in coverage + **M8-22 field-integrity round-trip**

- **The event.** Marcus arrives; the front desk collects the coverage deferred at registration.
- **What is being tested & why.** **M8-22** tracks the sensitive-field storage path
  (`patient_insurances.subscriber_id` is the pilot field for any future encryption/blind-index work). The
  probe is a **write-then-read-back equality check**: store a known subscriber ID, immediately read the
  policy back, and compare **byte-for-byte**. Why this matters: if a field-level encryption flip ever
  half-lands (encrypts on write, fails to decrypt on read — or normalizes/truncates the value), billing
  breaks *silently*: claims would go out with a mangled member ID and deny weeks later. This step converts
  that silent failure into an immediate red step.
- **Try it yourself.**
  1. In **Scheduling**, book Marcus with **Dr. Chen** (Office Visit, today 9:00–9:30), then set the
     appointment **Arrived** → **Checked-in**.
  2. Open **Patients** → Marcus → **Insurance** tab → **Add Insurance**: Payer **Medicare**, priority
     **Primary**, plan name `Medicare A & B`, plan type `Medicare`, **Subscriber ID** — enter a distinctive
     value you'll recognize, e.g. `DLP7MBI-TEST` — group `MCRAB`. **Save.**
  3. Reopen the saved policy and inspect the Subscriber ID field character-by-character. It must be
     **exactly** what you typed — no case change, no trimming, no substitution.
- **Under the hood.** `POST /api/appointments {…}` → `PUT /api/appointments/{id}` arrived → checked_in;
  `POST /api/patient-insurances { patientId, payerId:<medicare>, priority:"primary", planName:"Medicare A & B",
  planType:"Medicare", subscriberId:"DLP7MBI<rr>", groupNumber:"MCRAB" }` → **201**; then
  `GET /api/patient-insurances/{id}` and string-compare `subscriberId`.
- **Pass / fail.** **Pass:** create returns **201** and the read-back subscriber ID is **byte-identical**
  (this run: `byte-identical`). **Fail (M8-22 GAP):** any mismatch — the step prints both values
  (`sent → received`) so the corruption is visible.
- **Kanban / Dashboard.** Lane unchanged; workflow-events logged the two `appointment.status_changed`
  events.

### Step 5 — **M7-11 write-reply honesty + M7-13 error sanitization**

- **The event.** Deliberately force a write that **cannot** persist, then inspect exactly what the API says
  about it.
- **What is being tested & why.** Two MR7 guarantees on the same request:
  - **M7-11 (write-reply honesty).** The generated-CRUD layer historically **swallowed SQL exceptions into
    the reply object** — a route could answer `201 Created` while the row was never written. MR7 mandated
    reply-checking after every primary write. The probe: save an insurance policy against payer id
    `00000000-…-0000` (no such payer → the FK insert *must* fail). If the API answers **2xx anyway**, the
    write was swallowed — the worst kind of data-loss bug because the UI shows success.
  - **M7-13 (error sanitization).** When it correctly rejects, the error body must be a **sanitized**
    message — no `SQLState`, no `SQLException`, no `violates foreign key constraint`, no `relation "…"`,
    no stack trace. Raw driver errors leak **schema names and bound values** (PHI!) to any API caller.
- **Try it yourself.** No UI path (the payer dropdown only offers real payers — good). DevTools, logged in
  as any staff user:
  ```js
  fetch('/api/patient-insurances', { method:'POST', headers:{ 'Content-Type':'application/json',
    Authorization:'Bearer ' + localStorage.getItem('token') },
    body: JSON.stringify({ patientId:'<marcus-patient-id>', payerId:'00000000-0000-0000-0000-000000000000',
      priority:'primary', planName:'probe', planType:'Commercial', subscriberId:'DLP7BAD' })
  }).then(async r => console.log(r.status, await r.text()));
  ```
  Expect a **4xx/5xx** status and a short clean error message. Read the body carefully — you should see
  **no SQL, no table names, no stack frames**.
- **Under the hood.** `POST /api/patient-insurances { patientId, payerId:"00000000-0000-0000-0000-000000000000", … }`;
  the response body is scanned with a leak detector for `ERROR:` / `SQLState` / `SQLException` /
  `violates … constraint` / `relation "…"` / stacktrace signatures.
- **Pass / fail.** **Pass:** non-2xx status **and** a clean body (this run: *"correctly rejected, no false
  2xx; error body sanitized"*). **Fail signatures:** a 200/201 → *"M7-11 GAP: FALSE 2xx (write-reply not
  checked)"*; any leak-pattern hit → *"M7-13 GAP: error body leaks SQL/schema/stacktrace"* with the first
  160 chars quoted as evidence.
- **Kanban / Dashboard.** No change.

### Step 6 — Validate eligibility

- **The event.** Confirm Medicare is active before the visit.
- **What is being tested & why.** The eligibility pipeline stays wired end-to-end (insurance policy →
  `eligibility_checks` row). A supporting step — it also gives Step 15's claim a verified coverage to bill.
- **Try it yourself.** Open **Verify Insurance** (or Patients → Marcus → Insurance tab → the per-policy
  **Verify Insurance** button). Run the check against the primary Medicare policy — the button reports
  **✓ Verified** and a check record is stored.
- **Under the hood.** `POST /api/eligibility/check { patientId, patientInsuranceId, serviceType:"30",
  copay:"0.00", coverageActive:true }` → `eligibilityCheckId` (Medicare **ACTIVE**).
- **Pass / fail.** **Pass:** a check id returns with active coverage. (Degrades gracefully if gated.)
- **Kanban / Dashboard.** No change.

### Step 7 — Prior authorization + **M8-21 `authorizations.manage` RBAC**

- **The event.** A procedure-class prior auth is requested and approved — but first, someone without
  authorization rights tries to create it.
- **What is being tested & why.** Same M8-21 gate as Step 3, but on a **different permission on a different
  domain** (`authorizations.manage`). Testing one gated endpoint proves the gate exists; testing several
  proves the **permission matrix is actually wired per-operation**, not just at one choke point. Failure
  mode: front_desk creating/approving prior auths would let unauthorized staff fabricate payer approvals.
- **Try it yourself.**
  1. As your throwaway **front-desk** user: open **Authorizations** → try to create a prior auth for
     Marcus. The app surfaces **permission denied** (API 403).
  2. As **admin**: **Authorizations → New**: patient Marcus, payer Medicare, type **Prior Auth**, service
     type **procedure**, CPT `20610`, diagnosis `M54.5`, units 1, start today / end +90 days → **Save**
     (status **pending**). Then edit it: status **Approved**, approved units 1, authorization number
     `PA7<RUNID>` → **Save**.
  3. Reopen and confirm status shows **approved** with the auth number.
- **Under the hood.** As **front_desk**: `POST /api/authorizations?practiceId=` (expect 403 with RBAC ON).
  As admin: `POST /api/authorizations { patient_id, practice_id, payer_id, auth_type:"prior_auth",
  service_type:"procedure", requested_units:1, status:"pending", cpt_codes:["20610"],
  diagnosis_codes:["M54.5"], start_date, end_date, notes }` →
  `PUT /api/authorizations/{id} { status:"approved", approved_units:1, authorization_number:"PA7…" }`.
- **Pass / fail.** **Pass** (this run): front_desk **403** ✓, admin create + approve ✓. **Fail:** front_desk
  ≠ 403 with RBAC ON → *"M8-21 GAP"*.
- **Kanban / Dashboard.** No change.

---

## Phase C — Clinical, atomicity & audit

### Step 8 — Rooming / vitals + open the encounter

- **The event.** The MA rooms Marcus, records vitals, and the visit opens.
- **What is being tested & why.** Clinical-visit plumbing (appointment → encounter → vitals) that Step 9's
  atomicity probe depends on.
- **Try it yourself.** From the schedule set the appointment to **Rooming**; open the encounter for the
  visit; in the **Vitals** panel record BP **128/78**, HR **72**, temp **98.6**, weight **180**, height
  **70**; the appointment moves to **In Progress**.
- **Under the hood.** `PUT /api/appointments/{id} {status:"rooming_in_progress"}` →
  `POST /api/encounters { practiceId, patientId, providerId, appointmentId, encounterDate,
  encounterType:"office_visit", chiefComplaint:"DLP7 MR7/MR8 verification visit" }` → link `encounterId`
  onto the appointment → `POST /api/encounters/{id}/vitals {…}` →
  `PUT /api/appointments/{id} {status:"in_progress"}`.
- **Pass / fail.** **Pass:** encounter id returned, vitals stored.
- **Kanban.** A **`visit_in_progress`** card appears (board 42→43). **Dashboard.** workflow-events →
  `appointment.status_changed` ×3.

### Step 9 — **M8-21 `clinical.sign` RBAC + M7-12 atomic sign**

- **The event.** The provider documents and signs the visit — but first a read-only user tries to sign it.
- **What is being tested & why.** Two guarantees on the single most consequential clinical write:
  - **M8-21 (`clinical.sign`).** Signing an encounter is a legal attestation. A **viewer** role attempting
    `POST /encounters/{id}/sign` must get **403** when RBAC is ON. Failure mode: anyone with a login could
    attest clinical documentation under the provider's name.
  - **M7-12 (atomic sign).** Historically, sign was a **multi-write sequence** (flip encounter status,
    create the charge-review work item) with no transaction — a crash in the middle left a signed note
    with **no billing work item** (silent lost revenue) or vice-versa. MR7 made it all-or-nothing. The
    probe checks **both halves after the fact**: the sign response must return a `chargeReviewId` **and**
    a fresh `GET /api/encounters/{id}` must show the status advanced out of `draft`/`ready_to_sign`. If
    either half is missing, the write was partial — exactly the bug M7-12 exists to prevent.
- **Try it yourself.**
  1. In the encounter, write the note — Subjective `DLP7 verification`, Objective `BP 128/78`, Assessment
     `Low back pain (M54.5).`, Plan `Conservative care.` — and in **Diagnoses** add **M54.5** (primary).
  2. Mark the encounter **Ready to Sign**.
  3. In a private window as a **viewer**-role user, open the same encounter and press **Sign** — permission
     denied (403).
  4. Back as the provider/admin, press **Sign**. Two things must now be simultaneously true: a **charge
     review** item for this visit exists in **Charge Review**, *and* the encounter header no longer says
     draft/ready-to-sign. Finding either without the other = the atomicity bug.
- **Under the hood.** `PUT /api/encounters/{id}/note {…}` → `POST /api/encounters/{id}/diagnoses
  { code:"M54.5", primary:true }` → `PUT /api/encounters/{id} {status:"ready_to_sign"}` →
  `POST /api/encounters/{id}/sign {}` as **viewer** (expect 403) → as admin (retried up to 6× on transient
  503) → `GET /api/encounters/{id}` to confirm the status advanced.
- **Pass / fail.** **Pass** (this run): viewer **403** ✓; sign returned `chargeReviewId` ✓; encounter
  status advanced ✓ (*atomic*). **Fail signatures:** viewer ≠ 403 with RBAC ON → *"M8-21 GAP"*; charge
  review returned but status stuck in draft/ready_to_sign → *"M7-12 GAP: … non-atomic"*.
- **Kanban.** Card advances to **`ready_for_coding`**. **Dashboard.** No change.

### Step 10 — **M8-23 durable audit read-back + unauthenticated 401**

- **The event.** Confirm the audit trail is durable **and** access-controlled.
- **What is being tested & why.** **M8-23** made the audit log a durable, queryable table. Two failure
  modes, probed together: (1) the log silently stops recording (an audit trail you *believe* exists but
  is empty is worse than none — you discover it during an incident); (2) the audit **read** endpoint is
  reachable without credentials (the audit log narrates PHI access — it must itself be protected).
- **Try it yourself.**
  1. Open **Audit** in the sidebar — recent events list with the security summary tiles at top. After the
     morning's steps you should see fresh rows (logins, the sign, the RBAC denials).
  2. Now the negative probe — a **logged-out** read. In a private window (no login), DevTools:
     ```js
     fetch('/api/audit?limit=5').then(r => console.log(r.status));  // expect 401
     ```
- **Under the hood.** `GET /api/audit?limit=25` with the admin token (expect 200 + rows);
  `GET /api/audit?limit=5` with **no** Authorization header (expect 401/403).
- **Pass / fail.** **Pass** (this run): authenticated read returned recent events ✓; unauthenticated read
  rejected **401** ✓. **Fail signatures:** empty/erroring authenticated read → durable-log regression;
  unauthenticated 200 → audit exposure.
- **Kanban / Dashboard.** No change.

### Step 11 — Coding → billable claim

- **The event.** The coder posts the E/M charge and approves it into a claim.
- **What is being tested & why.** The charge-review → claim pipeline — and it mints the `claimId` that
  Step 15's money-path honesty probe needs.
- **Try it yourself.** Open **Charge Review**; Marcus's visit is waiting. Set the charge line: CPT
  **99213**, units 1, amount **$150.00**, diagnosis pointer **1** (→ M54.5). Click **Approve** — the app
  reports the new claim number.
- **Under the hood.** Poll `GET /api/charge-review?practiceId=` until the item lands, then
  `PUT /api/charge-review/{id} { charges:[{ procedureCode:"99213", units:1, chargeAmount:"150.00",
  diagnosisPointers:"1" }] }` → `POST /api/charge-review/{id}/approve {}` → `claimId`, `claimNumber`.
- **Pass / fail.** **Pass:** approve returns a claim id + number.
- **Kanban.** Card advances to **`claim_needs_scrub`**. **Dashboard.** claims **32→33**, **draft 4→5**.

---

## Phase D — eRx safety, break-glass & MFA

### Step 12 — **M8-54 eRx drug-safety + `erx.prescribe` RBAC**

- **The event.** The provider prescribes an NSAID — after a front-desk user is caught trying to.
- **What is being tested & why.**
  - **M8-21 (`erx.prescribe`).** Prescribing is a provider act; a front-desk user POSTing a prescription
    must get 403 with RBAC ON.
  - **M8-54 (drug-safety screen).** The interaction screen has **two contractual modes**, and DLP7 asserts
    whichever is live: with `DRUG_INTERACTION_CHECK_ENABLED` **OFF** (this run), the draft may carry
    warn-only safety alerts but **transmit must succeed**; with it **ON**, transmit of a flagged drug must
    be **BLOCKED** without an `overrideReason`, and **succeed with** a documented override. Failure modes:
    flag ON but transmit sails through (safety screen not enforcing), or override refused (providers
    unable to prescribe clinically-justified drugs — an availability bug with patient impact).
- **Try it yourself.**
  1. As the **front-desk** user, open the encounter's **Order Medications (eRx)** panel and try to add an
     order — permission denied.
  2. As the provider/admin: compose **Meloxicam 15 mg tablet**, sig `1 tab PO daily`, quantity 30, days
     supply 30, pick the mock pharmacy → **Add to Order** → **Send Order to Pharmacy**. With the flag OFF
     the transmit succeeds (status `transmitted`). Note any warn-only interaction alerts shown on the
     draft.
  3. *(If the founder flips the flag ON, repeat: the send is refused until you supply an override reason
     in the safety dialog — then it goes through and the override reason is stored.)*
- **Under the hood.** `GET /api/erx/pharmacies?practiceId=&q=mock` (auto-seeds the mock pharmacy);
  front_desk `POST /api/erx/prescriptions {draft:true,…}` (expect 403 with RBAC ON); admin draft with
  `{ medicationName:"Meloxicam 15 mg tablet", rxnormCode:"858777", sigText:"1 tab PO daily", quantity:"30",
  daysSupply:30, pharmacyId }` → `POST /api/erx/prescriptions/{id}/transmit { pharmacyId }` (and, flag-ON
  path, retry with `overrideReason`).
- **Pass / fail.** **Pass** (this run, flag OFF): front_desk **403** ✓; draft warn-only; **transmit
  succeeded** ✓. **Fail signatures:** flag OFF + transmit fails → prescribing broken; flag ON + blocked +
  override still refused → *"M8-54 GAP"*.
- **Kanban / Dashboard.** No change.

### Step 13 — **M8-23 break-glass emergency access is durably audited**

- **The event.** A clinician declares emergency ("break-glass") access to Marcus's chart.
- **What is being tested & why.** Break-glass is the deliberate escape hatch around access controls for
  emergencies — tolerable **only if every use is durably recorded for after-the-fact review**. The probe
  declares an access and then **immediately queries the audit log for it**. Failure mode: break-glass
  works but leaves no trace — unaccountable PHI access, an HIPAA-serious regression.
- **Try it yourself.**
  1. DevTools (any staff login):
     ```js
     fetch('/api/break-glass', { method:'POST', headers:{ 'Content-Type':'application/json',
       Authorization:'Bearer ' + localStorage.getItem('token') },
       body: JSON.stringify({ reason:'Manual DLP7 verification: emergency access accountability test',
         patientId:'<marcus-patient-id>' }) }).then(r => console.log(r.status));
     ```
     (The reason must be ≥ 10 characters — accountability requires a stated justification.)
  2. Open **Audit** — the security summary's **Break-glass Review** tile flips to *review required* and
     the event appears in the list (filter `resourceType=break_glass`). That tile existing at all is the
     M8-23 design: break-glass uses are surfaced for review, not buried.
- **Under the hood.** `POST /api/break-glass { reason:"…", patientId }` → wait ~700 ms →
  `GET /api/audit?resourceType=break_glass&limit=25` and match the access.
- **Pass / fail.** **Pass** (this run): declared + found in the audit query ✓. Degrades gracefully if the
  endpoint is gated/undeployed (reports, doesn't hard-fail).
- **Kanban / Dashboard.** No change.

### Step 14 — **M7-18 MFA enroll/verify + login step-up contract (dormant-safe)**

- **The event.** A user enrolls in MFA; then we check what a password-only login gets them.
- **What is being tested & why.** **M7-18** shipped TOTP MFA behind `MFA_LOGIN_ENFORCEMENT_ENABLED`. The
  contract has two modes and DLP7 asserts the live one: **OFF** — enrollment works end-to-end
  (secret issued, TOTP code verifies) but a password-only login still returns a **direct token** (feature
  *built but dormant*, so flipping the flag later is a config change, not a development project). **ON** —
  a password-only login for an enrolled user must return **`mfaRequired` and no token** (the step-up).
  Failure mode when ON: an enrolled user's password alone still yields a token → MFA is decorative.
  *Status update (2026-07-06, build 1665+):* the **patient-portal half of M7-18 is LIVE in
  enforced-when-enrolled mode** (portal TOTP enroll/verify/step-up + recovery codes, lifecycle validated
  14/14); the **staff-side flag** this step auto-detects remains a founder-window flip, and DLP7 asserts
  whichever mode it finds. MFA secrets are stored **encrypted at rest** (M8-22, verified by direct DB
  read on 2026-07-06 — all enrollments since 07-05 carry `enc:v1:` ciphertext).
- **Try it yourself.**
  1. As any user: **Settings → Two-Factor Authentication (MFA) → "Set Up MFA."** The enroll panel shows
     the QR/secret; scan it with Google Authenticator/Authy/1Password and enter the 6-digit code to
     verify.
  2. Log out, log back in with just the password. With enforcement **OFF** you land straight in the app.
     *(With enforcement ON you'd be routed to a code prompt instead — that's the step-up contract.)*
- **Under the hood.** On a disposable user (`dlp7-mfa@esarks.com`): `POST /api/auth/mfa/enroll {}` →
  `secret`; the harness computes a real **TOTP in-browser via WebCrypto (HMAC-SHA1)**;
  `POST /api/auth/mfa/verify { code }`; then a probe `POST /api/auth/login { email, password }` and
  inspect for `mfaRequired`/`token`.
- **Pass / fail.** **Pass** (this run, enforcement OFF): enroll + verify **OK**; password-only login →
  direct token (*dormant, built*) ✓. **Fail signature (enforcement ON):** enrolled user + password-only
  login returns a token → *"M7-18 GAP: … no step-up"*.
- **Kanban / Dashboard.** No change.

---

## Phase E — Financial close & health

### Step 15 — Financial close + **M7-11 write-reply honesty on the money path**

- **The event.** Submit the claim, adjudicate, pay, write off — and then **prove the payment actually
  landed in the database**, not just in the API's replies.
- **What is being tested & why.** This is M7-11 tested where it hurts most: **the money path**. Every write
  in this sequence (837 batch, two 835 postings, denial resolve, write-off) goes through generated CRUD —
  the exact layer that used to swallow SQL failures. The probe's design: drive the whole cycle, then make
  a **final independent read** of the claim and check `total_paid`. If any write in the chain had been
  silently swallowed, the $150 would be missing from that read — so one assertion at the end catches a
  swallow **anywhere** in the chain. Failure mode: books that say "paid" in the UI while the ledger row
  never changed.
- **Try it yourself.**
  1. **EDI Submissions:** submit an 837P batch containing Marcus's claim — batch id + submitted count 1.
  2. **Remittance:** post the denial-style 835 (CO-50 contractual). The claim lands on the **Denials**
     worklist. *(Kanban: the card takes the `denial_appeal` detour.)*
  3. **Denials:** open the item → **Resolve** as `partial` ("Medicare paid allowed amount; $50 contractual
     to write off").
  4. **Remittance:** post the paying 835 — **billed $200 / paid $150 / patient responsibility $0**.
  5. **Denials:** click **Write Off** on the $50 residual.
  6. **The honesty check:** open the claim (Claims → Marcus's claim) and read the payment fields
     yourself: status **partial**, **total paid = $150.00**. That number coming back from a fresh read —
     not from a success toast — is the M7-11 proof.
- **Under the hood.** `POST /api/edi { claimIds:[claimId] }` → `POST /api/era {…, eraContent:"<835 CO-50>",
  totalAmount:"0" }` → find `denialId` via `GET /api/denials?practiceId=` →
  `POST /api/denials/{id}/resolve { resolution:"partial" }` → `POST /api/era {…, "<835 billed 200 / paid
  150 / ptResp 0>", totalAmount:"150.00" }` → `POST /api/denials/{id}/write-off {}` → **verify**
  `GET /api/claims/{claimId}` → `total_paid`.
- **Pass / fail.** **Pass** (this run): `total_paid = 150` on the final read ✓ — close: **$150 paid + $50
  write-off = $200**. **Fail signature:** any other value → *"M7-11 GAP: after paying 835 the claim
  total_paid did not reflect $150 (write swallowed?)"*.
- **Kanban.** Card lands on **`patient_balance`** (plus the auto-secondary `patient_needs_schedule` card).
  **Dashboard.** claims **draft 5→4, partial 6→7**; workflow-summary `{ ediQueue 1→2 }`;
  automation-activity `{ era.denials 16→17, era.payments 16→17, erasProcessed 0→2 }`; **denials 11→12**;
  workflow-events → `auto_era_payment`, `auto_era_denial`.

### Step 16 — **M7-73 `/api/health` DB probe**

- **The event.** The ops-facing health endpoint is checked for its database probe.
- **What is being tested & why.** **M7-73** made `/api/health` actually **touch the database** and report
  `db` + `dbResponseMs`. A health endpoint that only proves "the JVM is up" green-lights a deploy whose DB
  connectivity is broken; the probe makes the monitoring surface honest. It also carries the `provenance`
  block (build number + git commit) that identifies exactly what's deployed.
- **Try it yourself.** No login needed — browse to
  `https://claimsprocessing-api-jlf45pqlma-uc.a.run.app/api/health` and read the JSON: `status:"healthy"`,
  **`db:"healthy"`, `dbResponseMs:<n>`**, and `provenance.buildNumber` (this run: **1630**).
- **Under the hood.** `GET /api/health`.
- **Pass / fail.** **Pass:** 200 with the `db`/`dbResponseMs` fields present. **Fail (M7-73 GAP):** fields
  missing or non-200.
- **Kanban / Dashboard.** No change.

### Step 17 / teardown — summary + cleanup

- **17 summary** *(recap, this run):* `DLP7 MR7/MR8 verification on Marcus Ellison — M7-1 portal lockout:
  423 · M8-21 RBAC: enforced 403-by-role · M7-11/M7-13 write-honesty+sanitization: verified · M7-12 atomic
  sign: verified · M8-23 audit: read-back + 401 · M8-54 drug-safety: OFF (warn-only) · M7-18 MFA:
  built/dormant · M7-73 health DB probe: verified · financial close: paid $150 + write-off $50`.
- **teardown** *(harness):* `POST /api/staging/clear-dlp {confirm, runId}` — sweeps the run's
  `dlp-<runId>@…` identity and cascades; the Dashboard counters and the board return to baseline
  (this run: claims 33→32, partial 7→6, denials 12→11, portal-users 3→2, board back to 41 cards). The
  disposable role users are idempotent and stay for reuse.

---

## Run summary (runId `d7px-xonbo82y`, build 1630 `4c7316e26`, 2026-07-03)

- **20 steps, 0 non-pass.** 7 steps moved a Dashboard surface; the patient walked 6 Kanban lanes. **No
  MR7/MR8 enforcement gap found.** Trace: `bin/dlp7-results/dlp7-verify-20260703-110905.log`.
- **MR7 verified:** portal lockout (423), write-reply honesty (both the forced-failure probe and the
  money-path `total_paid` read-back), error sanitization, atomic encounter-sign, `/api/health` DB probe,
  MFA (built/dormant).
- **MR8 verified:** RBAC Phase-3 **enforced 403-by-role** across three permissions (`payments.post`,
  `authorizations.manage`, `clinical.sign`, plus `erx.prescribe`) with reads ungated and the biller
  matrix-check green; durable audit read-back + unauthenticated 401; eRx drug-safety (warn-only, flag
  OFF); break-glass durably audited; `subscriber_id` field-integrity round-trip.
- **Live flag modes this run:** RBAC **ON** · MFA **OFF** · drug-safety **OFF** — each assertion checked
  the correct behavior for the live mode, so DLP7 is green today and will stay green (and catch
  regressions) whichever way the switches are set.
- **Card walk:** `review_registration` → `patient_needs_schedule` → `visit_in_progress` →
  `ready_for_coding` → `claim_needs_scrub` → `patient_balance` → (teardown clears).

*Companion: `PracticeForceOneDLP6Walkthrough.md` (prior-auth procedure journey),
`PracticeForceOneDLP5Walkthrough.md` (AI capabilities), `PracticeForceOneDLPCF13Walkthrough.md` (DLP4 clinical
base). Daily-operations reference: app repo `jac2024/app/com/claimsprocessing/Workflow.md`.*

## Review Epilog — 2026-07-24

- Last verified 20/20 on build 1681; live build is now **1943** (gate 251/251 GREEN). All 20 security steps and API patterns remain accurate; re-certify on demand via `bin\dlp7-verify.ps1`.
- Platform framing updated: PracticeForceOne is a **configurable healthcare app platform** (not an EHR) — runtime engines execute definitions.
- MR status: MR2–MR7 DELIVERED; MR8/MR9/MR10 active. RBAC enforcement is ON in production (build 1534+). MFA (M7-18) is live in enforced-when-enrolled mode for the patient portal.
- Auth note for programmatic calls: use uat-harness@esarks.com (no MFA) for harness runs; ptm@esarks.com has MFA enrolled.
