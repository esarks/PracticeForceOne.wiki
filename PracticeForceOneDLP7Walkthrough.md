# PracticeForceOne — DLP7 MR7 + MR8 Verification Walkthrough (Security & Data-Integrity Journey)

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

For **every step** this manual gives you the teaching pieces **plus the live state of both surfaces and the
guarantee it proves**:

1. **The event** — what is happening in the real world at this moment.
2. **Who acts & what they do** — the concrete user action + exact screen (or a note that it's a
   security/system probe).
3. **Under the hood** — the exact API call(s), payload, and codes/dollar amounts.
4. **Asserts (MR7/MR8)** — the specific guarantee proven and the observed result.
5. **Kanban / Dashboard** — the surface deltas (read live).

> **Last verified end-to-end:** runId **`d7px-xonbo82y`**, **2026-07-03**, **20/20 steps, 0 non-pass** on
> build **1630** (`4c7316e26`) — run via the standalone `bin\dlp7-verify.ps1` (headless isolated Chrome;
> full trace saved to `bin/dlp7-results/dlp7-verify-20260703-110905.log`). Live flag modes this run — read
> live from `GET /api/admin/ai-flags?scope=global` — were **RBAC ENFORCEMENT = ON**, **MFA enforcement = OFF
> (built/dormant)**, **drug-safety screen = OFF (warn-only)**. Because RBAC was ON, the per-role probes
> verified **403-by-role is actually enforced**; MFA and drug-safety verified their dormant-but-built
> contracts. No MR7/MR8 enforcement gap was found. **7 steps moved a Dashboard surface; the card walked 6
> Kanban lanes.**

**Durability.** DLP7 is fully self-provisioning and idempotent — it mints a unique `runId`, creates its own
patient/coverage/encounter/claim, and provisions **disposable role users** (`front_desk`, `biller`,
`viewer`) idempotently (login-or-create), issuing per-role calls with **their** bearer tokens. It resolves
its anchors and tears itself down. It runs green on a freshly deployed **and** freshly restaged
environment; optional/undeployed endpoints degrade gracefully.

---

## How to read this: the two surfaces

- **The Kanban board** (`GET /api/workflow/board`) — the patient's card walking the lanes. Card:
  `Ellison-<runId>, Marcus`.
- **The Dashboard** — the same model as counters/RCM widgets. Absolute counts reflect the busy staging
  practice; the **movement** each step causes is what matters.

Most DLP7 steps are **security assertions that move nothing on the board** — that's expected; the value is
in the **Asserts** line.

---

## The patient (persona)

| Field | Value |
|---|---|
| **Name** | Marcus Ellison (`Ellison-<runId>`) |
| **Sex / DOB** | Male / 04/10/1962 |
| **Primary insurance** | Medicare A & B (captured at check-in) |
| **Provider** | Dr. Chen |
| **Diagnosis / charge** | Low back pain **M54.5** / office visit **CPT 99213** ($150) |
| **Financial close** | Billed $200 → paid $150 → contractual write-off $50 |
| **Role users provisioned** | `front_desk`, `biller`, `viewer` (disposable, for RBAC probes) |

---

## Setup (harness — not operator steps)

### S0. `uat-dlp7-reset` / `uat-dlp7-00` — fresh slate + anchors + role users + flag detection *(harness)*
- **Under the hood.** `POST /api/staging/clear-dlp {dryRun:false,confirm:true,runId}`; resolve **Dr. Chen**
  + **Medicare** payer; read `GET /api/admin/ai-flags?scope=global` to capture the three security flags;
  provision **role users** idempotently — for each of `front_desk`/`biller`/`viewer`: `POST /api/auth/login`,
  and if absent `POST /api/users {email,password,firstName,lastName,role,practiceId}` then login — caching
  each **bearer token**.
- **Asserts.** Baseline captured; flag modes detected (**RBAC ON, MFA OFF, drug-safety OFF** this run);
  three role tokens obtained.
- **Kanban / Dashboard.** No patient; no change.

---

## Phase A — Intake & the MR7 lockout

### Step 1 — Minimal registration + **M7-1 portal account-lockout**
- **The event.** Marcus registers online; then someone hammers his portal login with wrong passwords.
- **Who acts & what they do.** Portal **Start New Patient Intake** → minimal identity/contact → **Send** →
  confirm code. Then a series of failed **portal login** attempts.
- **Under the hood.** `POST /api/portal/auth/register {…minimal…}` + `POST /api/portal/auth/confirm-email`;
  then up to 7× `POST /api/portal/auth/login { email, password:"wrong-N" }`.
- **Asserts (M7-1).** A wrong-password streak must trip **HTTP 423 LOCKED** (before the password check) —
  observed: portal login **locked (423)** within the attempt window. *(If 423 never appeared, the step
  fails with an "M7-1 GAP" message.)*
- **Kanban.** card in **`review_registration`**. **Dashboard.** portal-users **+1** (pending +1).

### Step 2 — Staff review → create the chart
- **Who acts & what they do.** **Portal Users** → **Create Patient / Chart**.
- **Under the hood.** `PUT /api/admin/portal-users/{portalUserId}/create-patient {status:"active"}`.
- **Kanban.** advances to **`patient_needs_schedule`**. **Dashboard.** portal-users pending 1→0, active +1.

---

## Phase B — RBAC enforcement & data-integrity

### Step 3 — **M8-21 RBAC Phase-3: read-vs-write enforcement**
- **The event.** Prove the central RBAC gate denies writes by role and never blocks reads.
- **Who acts & what they do.** *(Security probe)* — issue calls as the **front_desk** and **biller** role
  users.
- **Under the hood.**
  - `GET /api/patients?practiceId=` as **front_desk** → must be **200** (reads ungated).
  - `POST /api/manual-payments {}` as **front_desk** → **403 when RBAC ON**, not-403 when OFF.
  - `POST /api/manual-payments {}` as **biller** → must **never 403** (biller holds `payments.post`).
- **Asserts (M8-21).** RBAC is **ON** this run → front_desk **denied (403)** on manual-payments, biller
  **allowed**, reads **200**. *(If RBAC were OFF, it asserts no spurious 403.)*
- **Kanban / Dashboard.** No change (security assertion).

### Step 4 — Check-in coverage + **M8-22 field-integrity round-trip**
- **Who acts & what they do.** Front desk marks **Arrived → Checked-in**; records **Medicare A & B** on the
  **Insurance** tab.
- **Under the hood.** `PUT /api/appointments/{id}` arrived→checked_in; `POST /api/patient-insurances
  { …, subscriberId:"DLP7MBI<rr>", … }` → **201**; then `GET /api/patient-insurances/{id}` and compare.
- **Asserts (M8-22).** The `subscriberId` **round-trips byte-identical** — a guard so a future
  field-encryption/blind-index flip that broke equality or round-trip is caught here.
- **Kanban / Dashboard.** No change.

### Step 5 — **M7-11 write-reply honesty + M7-13 error sanitization**
- **The event.** Force a write that cannot persist and inspect the response.
- **Who acts & what they do.** *(Data-layer probe)* — attempt to save an insurance policy against a
  **non-existent payer**.
- **Under the hood.** `POST /api/patient-insurances { patientId, payerId:"00000000-0000-0000-0000-000000000000", … }`.
- **Asserts.** **M7-11:** the write must return a **4xx/5xx, not a false 2xx** (a swallowed generated-CRUD
  write would echo 201 with no row). **M7-13:** the error body must contain **no** `ERROR:` / `SQLState` /
  `SQLException` / `violates … constraint` / `relation "…"` / stacktrace — verified sanitized.
- **Kanban / Dashboard.** No change.

### Step 6 — Validate eligibility
- **Under the hood.** `POST /api/eligibility/check { patientId, patientInsuranceId, serviceType:"30", … }` →
  Medicare **ACTIVE**.
- **Kanban / Dashboard.** No change.

### Step 7 — Prior authorization + **M8-21 authorizations.manage RBAC**
- **Who acts & what they do.** *(Probe + action)* — attempt the auth write as **front_desk**, then create +
  approve as admin.
- **Under the hood.** `POST /api/authorizations?practiceId=` as **front_desk** → **403 when RBAC ON**; then
  admin `POST /api/authorizations {auth_type:"prior_auth", cpt_codes:["20610"], diagnosis_codes:["M54.5"], status:"pending"}` → `PUT /api/authorizations/{id} {status:"approved"}`.
- **Asserts (M8-21).** `authorizations.manage` enforced — front_desk **denied (403)** with RBAC ON; admin
  creates + approves.
- **Kanban / Dashboard.** No change.

---

## Phase C — Clinical, atomicity & audit

### Step 8 — Rooming / vitals + open the encounter
- **Under the hood.** `PUT /api/appointments/{id} {status:"rooming_in_progress"}`; `POST /api/encounters {…}`;
  `POST /api/encounters/{id}/vitals {…}`; `PUT /api/appointments/{id} {status:"in_progress"}`.
- **Kanban.** **`visit_in_progress`** card appears. **Dashboard.** No change.

### Step 9 — **M8-21 clinical.sign RBAC + M7-12 atomic sign**
- **The event.** A non-provider tries to sign; then the provider signs.
- **Who acts & what they do.** Provider writes **S/O/A/P**, adds **M54.5**, clicks **Sign**; a **viewer**
  first attempts the sign.
- **Under the hood.** `PUT /api/encounters/{id}/note {…}`; `POST /api/encounters/{id}/diagnoses {code:"M54.5", primary:true}`; `PUT /api/encounters/{id} {status:"ready_to_sign"}`; `POST /api/encounters/{id}/sign {}`
  as **viewer**, then as admin.
- **Asserts.** **M8-21:** `POST /encounters/{id}/sign` needs `clinical.sign` → **viewer 403 when RBAC ON**.
  **M7-12 (atomicity):** the successful sign returns a **`chargeReviewId`** *and* the encounter status
  **advanced out of draft/ready_to_sign** — all-or-nothing, no partial state.
- **Kanban.** advances to **`ready_for_coding`**. **Dashboard.** No change.

### Step 10 — **M8-23 durable audit read-back + unauthenticated 401**
- **The event.** Confirm the audit trail is durable and access-controlled.
- **Under the hood.** `GET /api/audit?limit=25` (authenticated) → rows; `GET /api/audit?limit=5` **with no
  token** → must be **401/403**.
- **Asserts (M8-23).** The durable audit log is **readable** (recent events present) and an
  **unauthenticated** read is **rejected (401)**.
- **Kanban / Dashboard.** No change.

### Step 11 — Coding → billable claim
- **Under the hood.** `PUT /api/charge-review/{id} {charges:[{procedureCode:"99213", units:1, chargeAmount:"150.00", diagnosisPointers:"1"}]}` → `POST /api/charge-review/{id}/approve` → `claimId`, `claimNumber`.
- **Kanban.** advances to **`claim_needs_scrub`**. **Dashboard.** claims **32→33**, **draft 4→5**.

---

## Phase D — eRx safety, break-glass & MFA

### Step 12 — **M8-54 eRx drug-safety + erx.prescribe RBAC**
- **The event.** Prescribe an NSAID and exercise the drug-safety screen and the prescribe permission.
- **Who acts & what they do.** In **Order Medications (eRx)**: a **front_desk** user attempts the prescribe
  (should be denied), then the provider drafts and transmits.
- **Under the hood.** `GET /api/erx/pharmacies` (auto-seeds mock pharmacies); `POST /api/erx/prescriptions
  {draft:true, medicationName:"Meloxicam 15 mg", …}` as **front_desk** → **403 when RBAC ON**; then admin
  draft → `POST /api/erx/prescriptions/{id}/transmit {pharmacyId}`.
- **Asserts (M8-54 + M8-21).** `erx.prescribe` enforced — front_desk **denied** with RBAC ON. Drug-safety
  is **OFF** this run → the draft is **warn-only** and the **transmit succeeds**. *(When
  `DRUG_INTERACTION_CHECK_ENABLED` is ON, DLP7 instead asserts transmit is **blocked** without an
  `overrideReason` and **succeeds with** one.)*
- **Kanban / Dashboard.** No change.

### Step 13 — **M8-23 break-glass emergency access is durably audited**
- **The event.** Declare emergency ("break-glass") access and confirm it's logged.
- **Under the hood.** `POST /api/break-glass { reason:"…≥10 chars…", patientId }`; then `GET /api/audit?resourceType=break_glass&limit=25`.
- **Asserts (M8-23).** Break-glass is **accepted and durably audited** (the access appears in the audit
  query). *(If the endpoint is undeployed, the step degrades gracefully.)*
- **Kanban / Dashboard.** No change.

### Step 14 — **M7-18 MFA enroll/verify + step-up contract (dormant-safe)**
- **The event.** Enroll a disposable user in MFA and check the login step-up contract.
- **Under the hood.** On a disposable `viewer`: `POST /api/auth/mfa/enroll {}` → `secret`; compute a
  **WebCrypto TOTP**; `POST /api/auth/mfa/verify {code}`; then `POST /api/auth/login` password-only.
- **Asserts (M7-18).** MFA enforcement is **OFF** this run → the enrolled user still gets a **direct token**
  (feature **built but dormant**). *(When enforcement is ON, DLP7 asserts a password-only login returns
  `mfaRequired` / no token — the step-up contract.)*
- **Kanban / Dashboard.** No change.

---

## Phase E — Financial close & health

### Step 15 — Financial close + **M7-11 write-reply honesty on the money path**
- **The event.** Submit, adjudicate, pay, and write off — and prove the money actually posted.
- **Under the hood.** `POST /api/edi {claimIds:[claimId]}`; `POST /api/era` (denial 835, CO-50) → find
  `denialId`; `POST /api/denials/{id}/resolve {resolution:"partial"}`; `POST /api/era` (paying 835, **$200
  billed / $150 paid**); `POST /api/denials/{id}/write-off {}`; verify `GET /api/claims/{claimId}`.
- **Asserts (M7-11).** After the paying 835, the claim's **`total_paid` reflects $150** — proving the
  money-path writes are **reply-checked** (not a swallowed no-op). Close: **$150 paid + $50 write-off =
  $200**.
- **Kanban.** **`patient_balance`** card. **Dashboard.** **partial 6→7**; workflow-summary `{ ediQueue 1→2 }`;
  automation-activity `{ era.denials +1, era.payments +1, erasProcessed +2 }`; denials +1.

### Step 16 — **M7-73 /api/health DB probe**
- **Under the hood.** `GET /api/health`.
- **Asserts (M7-73).** Response is **200** and exposes the **DB probe** (`db:"healthy"`, `dbResponseMs`).
- **Kanban / Dashboard.** No change.

### Step 17 / teardown — summary + cleanup
- **17 summary** *(recap):* `DLP7 MR7/MR8 verification on Marcus Ellison — M7-1 lockout 423 · M8-21 RBAC
  enforced 403-by-role · M7-11/M7-13 write-honesty+sanitization · M7-12 atomic sign · M8-23 audit
  read-back+401 · M8-54 drug-safety (OFF, warn-only) · M7-18 MFA (built/dormant) · M7-73 health DB probe ·
  financial close paid $150 + write-off $50`.
- **teardown** *(harness):* `POST /api/staging/clear-dlp {confirm,runId}` — sweeps the run's `dlp-<runId>@…`
  identity (board returns to baseline).

---

## Run summary (runId `d7px-xonbo82y`, build 1630 `4c7316e26`, 2026-07-03)

- **20 steps, 0 non-pass.** 7 steps moved a Dashboard surface; the patient walked 6 Kanban lanes. **No
  MR7/MR8 enforcement gap found.** Trace: `bin/dlp7-results/dlp7-verify-20260703-110905.log`.
- **MR7 verified:** portal lockout (423), write-reply honesty, error sanitization, atomic encounter-sign,
  `/api/health` DB probe, MFA (built/dormant).
- **MR8 verified:** RBAC Phase-3 **enforced 403-by-role** (RBAC ON), durable audit read-back +
  unauthenticated 401, eRx drug-safety (warn-only, flag OFF), break-glass audited, field-integrity
  round-trip.
- **Live flag modes this run:** RBAC **ON** · MFA **OFF** · drug-safety **OFF** — each assertion checked the
  correct behavior for the live mode, so DLP7 is green today and will stay green (and catch regressions)
  whichever way the switches are set.
- **Card walk:** `review_registration` → `patient_needs_schedule` → `visit_in_progress` →
  `ready_for_coding` → `claim_needs_scrub` → `patient_balance` → (teardown clears).

*Companion: `PracticeForceOneDLP6Walkthrough.md` (prior-auth procedure journey),
`PracticeForceOneDLP5Walkthrough.md` (AI capabilities), `PracticeForceOneDLPWalkthrough.md` (DLP4 clinical
base). Daily-operations reference: app repo `jac2024/app/com/claimsprocessing/Workflow.md`.*
