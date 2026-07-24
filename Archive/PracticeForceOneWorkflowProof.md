# PracticeForceOne™ — End-to-End Workflow Proof (Registration → Payment → Denial Management)

This document is the evidence-backed proof that PracticeForceOne runs the **full
revenue cycle** — registration → scheduling → check-in → rooming → encounter →
orders/results/eRx → coding → claim/837 → clearinghouse → ERA/payment → patient
balance → denial → appeal — as one connected system. The proof mechanism is the
**DLP (Day-in-the-Life-of-a-Patient) chain**: a single synthetic patient is
driven through every seam and each seam is asserted (HTTP contract + persisted DB
artifact + tenant-isolation probe). The **dashboard is the witness** — every step
leaves real, countable DB state that a dashboard tile reflects.

---

## 1. Top-line verdict (honest, up front)

**Proven green — on build 1601 (`769faf50f`):**

- **Pre-enqueue characterization gate: 197/197 GREEN** on build 1601 (all domains:
  scheduling, clinical, rcm, platform, portal, admin, security, fhir, e2e, **journey**).
- **PowerShell DLP spine (`bin/uat-characterize.ps1 journey`): 41/41 GREEN ×2
  consecutively** (run-ids `v1589-b-175125`, `v1589-c-*`), with ClearDLP teardown
  proven idempotent.
- **In-app DLP journeys (headless CDP, `tests/ui/dlp-inapp-smoke.mjs`):**
  - **DLP (patient "Daye"): 42/42 GREEN** (full spine A–G + threads I01–I04 +
    branches H01–H06 + G04 teardown), run against build 1593.
  - **DLP2 (patient "Cardia"): 23/23 GREEN** (cardiac + eRx + denial/appeal + follow-up).
  - **DLP3 (patient "Sandra"): 25/25 GREEN** (DLP2 + secondary insurance + COB billing,
    verified on build 1597/1598).
- Every mutating phase A01→G04 leaves a persisted, readable DB artifact; tenant
  isolation (org-B 404/403) is asserted after each artifact (I01); the chain is
  self-cleaning and repeatable (G04 / I04).

**What is MOCK (a stand-in for an external partner — not real-vendor integration):**

- **Eligibility 270/271** — `MockServicesRoutes` returns a synthetic 271 (status
  ACTIVE, copay $25.00). (DLP-B02, DLP-H02)
- **Clearinghouse 999 / TA1 / 276 / 277** — `MockServicesRoutes` generates the
  acknowledgments and status responses; webhook delivery is mocked. (DLP-F01, DLP-F02)
- **Payer remittance 835 / ERA** — `MockEraRoutes` builds a synthetic 835 keyed to
  the exact claim with benefit-correct amounts. (DLP-F03, DLP-G01, DLP-H01, DLP-H04)
- **Pharmacy (eRx transmit + refill)** — `MockErxPharmacyService`; no real NCPDP. (DLP-D05, DLP-H06)
- **Notification transport** — in-app rows persist, but no real SMS/email is sent. (DLP-B04, DLP-D04)
- **Denial reasoner** — runs in **mock LLM mode** (not real Claude). (DLP-H01)

The X12 837 generation, the scrub rules engine, ERA auto-posting math, and all CRUD
persistence are **real** — only the external transports above are mocked.

**Gaps / not-yet-proven / known limits:**

- **DLP-D06 ICD-10 vocabulary validation: NOT ENFORCED.** Junk diagnosis codes are
  accepted (no GET-list path, 405). Semantic-only; no financial impact. Documented gap.
- **DLP-D05 EPCS/DEA: no seeded DEA credential on the instance.** The scenario proves
  the Schedule-II **409 EPCS_REQUIRED block**; the non-controlled success path is
  best-effort; the real EPCS vendor gate is unfilled (vendor-gated future work, now
  tracked in MR7 — M7-26 credentialing / the M6-5..M6-8 real-integration rows).
- **MR4-PORTAL-CHECKIN-REVIEW-POST-DEAD (Low-Med):** the staff "review-check-in" POST
  is shadowed by an unconditional 405; A06 uses the registration-import path instead.
  Workaround in use, not blocking the chain.
- **MR4-PATIENT-CREATE-500-LEAKS-SQL (Low-Med):** `POST /api/patients` 500 leaks the
  raw INSERT in its error body; the happy path (A04) works. Informational, not blocking.
- **Real-vendor integration is future / vendor-gated** (NOT delivered in MR6 — MR6
  shipped wave-1 security + the UX pillar + the section-R audit; the real-integration
  rows M6-5..M6-8 stayed vendor-gated and are now carried in MR7). It is not proven
  here. The mocks prove the **seams** (contract + persisted artifact), not partner
  certification.
- **Freshness caveat:** the green counts below are a **historical certified record at
  build 1601** (`769faf50f`), captured before a founder reseed; they are NOT the live
  prod build. Live prod has since advanced well past this (current live build is in the
  ~2048 range — confirm via `GET /api/health`). As of 2026-06-23 the pre-enqueue gate
  reads **196/197 RED on a known portal self-registration TEST-DATA drift** (the fixed
  `uat-portal-fixed` account drifted to DB status `active`) — a test-fixture issue, NOT
  a code regression; live prod is safe. Re-run the spine (§5) to re-certify the journey
  against current live data.

---

## 2. How the proof works

The DLP chain is a deterministic, self-cleaning integration journey that drives one
synthetic patient through every revenue-cycle seam and asserts each one three ways:
the **HTTP contract** (status + body), the **persisted DB artifact** (a specific
table/row/field that proves the write stuck on read-back), and a **tenant-isolation
probe** (an org-B token must 404/403 on the new artifact).

**Two equivalent runners:**

- **PowerShell spine (the canonical proof):** `bin/uat-characterize.ps1 journey`
  drives the API directly; this is the gate that runs in pre-enqueue and ships
  per-scenario transcripts. Runbook: **RB-553 (run the DLP chain)**.
- **In-app runner:** the Testing Console (`/ui/testing.html`) drives a real browser
  via `window.UatTestRunner` / `tests/ui/dlp-inapp-smoke.mjs`, capturing screenshots
  per scenario.

**Self-cleaning:** every artifact is tagged to a run-id (synthetic patient email
pattern `dlp-<runId>@test.practiceforceone.local`). The **ClearDLP** endpoint
(`POST /api/staging/clear-dlp`, `util/StagingRoutes.script`, build 1589+) deletes the
thread in FK order and leaves baseline data (org, practice, providers, reference
codes, `payers_master`) and any bystander control patient untouched. A second full
run therefore starts clean — proving repeatability, not residue.

**Artifact locations:**

- Per-scenario results: `jac2024/app/com/claimsprocessing/tests/uat/results/<timestamp>/`
  (`report.md`, `report.html`, per-scenario request/response `.json`).
- Run artifacts (transcripts + screenshots): `jac2024/app/com/claimsprocessing/build/dlp-artifacts/<run-id>/`
  (`<scenario-id>.png`, `<scenario-id>.caption.txt`, `manifest.json`, `report.html`).
- Report assembly: `bin/generate-dlp-report.ps1` (RB-554).
- Canonical scenario spec: [PracticeForceOneMR5ScenariosInventory.md](<PracticeForceOneMR5ScenariosInventory.md>).
- Background: [PracticeForceOneDLP.md](<PracticeForceOneDLP.md>), runbook
  [runbooks/RB-553-run-dlp-chain.md](<runbooks/RB-553-run-dlp-chain.md>).

**Latest certified pass counts (cite these):**

| Runner | Result | Build |
|---|---|---|
| Pre-enqueue characterization gate | **197/197 GREEN** | 1601 (`769faf50f`) |
| PowerShell DLP spine (`journey`) | **41/41 GREEN ×2** | 1589 spine, gated on 1601 |
| In-app DLP (Daye) | **42/42 GREEN** | 1593 |
| In-app DLP2 (Cardia) | **23/23 GREEN** | 1595/1597 |
| In-app DLP3 (Sandra) | **25/25 GREEN** | 1597/1598 |

(Two transient reds seen in one gate session — DLP-I02 and DLP-G04 — were infra
client-timeouts on different scenarios each time; a clean re-run passed. Zero new
500s; zero STRICT-mode throws since the J9.3 flip on build 1593.)

---

## 3. The proof, phase by phase

Each row: **scenario ID · asserted pass criteria · endpoint(s) · DB artifact (the
persistence proof) · real vs mock · dashboard witness · status**. All status rows
are green as of build 1601 unless noted.

### Phase A — Registration & Onboarding

| Step / role | Scenario · assertion | Endpoint(s) | DB artifact (persistence) | Real / Mock | Dashboard witness | Status |
|---|---|---|---|---|---|---|
| A01 Portal self-registration / Patient | **DLP-A01** — register 200 + inline verification code (`@test.` route); account unconfirmed; **login refused before confirmation** | `POST /api/auth/register`; `POST /api/auth/confirm-email` | `users` row; `email_confirmed=false`→`true`; `is_active=false` | Real (inline `@test.` verify) | Login 401 ACCOUNT_PENDING then 200 JWT | ✅ executed ×2 (`a-phase-231225`, `a-phase-2nd-231336`) |
| A02 Email confirmation → pending review / Patient | **DLP-A02** — confirm 200, `emailConfirmed` flips on read-back; login still **403 ACCOUNT_PENDING_REVIEW** | `POST /api/auth/confirm-email` | `users.email_confirmed=true`; `users.is_active=false` | Real | Login → 403 ACCOUNT_PENDING_REVIEW | ✅ green |
| A03 Surfaces on staff Kanban / Staff | **DLP-A03** — registration appears in staff review lane within one refresh; **org-B sees nothing** | `GET /api/admin/portal-users?status=pending_review` | `portal_users` row; `status='pending_review'`; `org_id` scoped to A | Real | Review lane card count +1; org-B 0 cards | ✅ green (org-B isolation passing) |
| A04 Staff review → create patient + chart link / Admin | **DLP-A04** — create-patient yields a scoped PATIENT row, portal user linked to chart, account→active; **duplicate-create rejected** | `PUT /api/admin/portal-users/{id}/create-patient` → cascades `POST /api/patients` | `patients` new row (org/practice scoped); `portal_users.status='active'`, `patient_id` linked; 2nd PUT returns existing id (no dup) | Real (`batchCreatePATIENTS`) | Patient card in chart access; review card "approved" | ✅ idempotency proven |
| A05 Portal access goes live / Patient | **DLP-A05** — login 200 + JWT; `/portal/me` returns linked chart; **patient-B token sees none of it** | `POST /api/auth/login`; `GET /api/portal/me` | `portal_users.patient_id` resolves to PATIENTS.id; org-B JWT 404 on reads | Real | Portal dashboard renders identity | ✅ isolation confirmed |
| A06 Pre-visit intake (dynamic forms) / Patient+Staff | **DLP-A06** — patient submits intake (meds/history); staff approves; **approved answers land in chart** (med list round-trips) | `POST /api/portal/questionnaires`; `PUT .../create-patient` (imports meds); chart read-back | `dynamic_forms` submission; `patient_medications` rows `source='registration_intake'`, `status='active'`; "Metformin 500mg" round-trips exactly | Real | Submitted forms in portal; chart shows imported meds | ✅ green (note: `MR4-PORTAL-CHECKIN-REVIEW-POST-DEAD` 405 — import path via A04 used instead) |

### Phase B — Coverage & Scheduling

| Step / role | Scenario · assertion | Endpoint(s) | DB artifact | Real / Mock | Dashboard witness | Status |
|---|---|---|---|---|---|---|
| B01 Insurance capture / Staff | **DLP-B01** — insurance row vs a `payers_master` payer; member/group round-trip exact; patient sees coverage in portal | `POST /api/patient-insurances` | `patient_insurances` row (org+patient scoped); `payer_id` FK, `subscriber_id`, `group_number`, `priority=1`, `copay`/`deductible`/`coinsurance_percent` exact on GET | Real (payer FK to PAYERS_MASTER) | Patient card "Primary: [Payer]" | ✅ round-trips exact |
| B02 Eligibility verification / Staff·System | **DLP-B02** — eligibility runs (mock ACTIVE, copay $X); persisted with CHECKED_AT; **this copay is what Phase C collects** | `POST /api/eligibility-checks` | `eligibility_checks` row; `status='verified'`, `coverage_active=true`, `checked_at=NOW()`, `copay_amount=25.00` | **Mock** (`MockServicesRoutes` 270→synthetic 271, copay $25.00) | Eligibility panel "Verified, Copay $25.00" | ✅ copay carried forward |
| B03 Appointment booking / Staff | **DLP-B03** — appointment created; temporal validation (end-before-start 400, double-book 409 flag-ON); patient sees it in portal | `POST /api/appointments` | `appointments` row (org+practice scoped); `status='scheduled'`, `start_time`/`end_time`, `created_at` | Real (`batchCreateAPPOINTMENTS`) | Staff calendar + portal upcoming | ✅ green (legacy flag-OFF → pinned 201; flag-ON not yet exercised) |
| B04 Reminder artifact / System | **DLP-B04** — reminder row exists (delivery pending OK — mocked transport); reschedule round-trip updates it | implicit on create; `GET /api/notifications`; `PUT /api/appointments/{id}` | `notification_deliveries` row; `status='pending'`, `delivery_status='queued'`; updated (not duplicated) on reschedule | **Mock transport** (`MockServicesRoutes`; no real SMS/email) | Notifications feed "1 pending reminder" | ✅ persists through reschedule |

### Phase C — Visit Day: Front Desk

| Step / role | Scenario · assertion | Endpoint(s) | DB artifact | Real / Mock | Dashboard witness | Status |
|---|---|---|---|---|---|---|
| C01 Check-in (+ pre-check-in questionnaire) / Patient·Staff | **DLP-C01** — check-in flips appointment→`checked_in`; **encounter created with CHECK_IN_TIME**; pre-check-in questionnaire linked | `PUT /api/appointments/{id}` (`uidUpdateAPPOINTMENTS`); encounter-create cascade; `GET /api/encounters` | `appointments.status='checked_in'`; `encounters` new row, `check_in_time=NOW()`, `appointment_id` link; `portal_check_in_questionnaires` row if submitted | Real (`uidUpdateAPPOINTMENTS` + `batchCreateENCOUNTERS`) | Card "Scheduled"→"In Progress"; encounter shows check-in time | ✅ CHECK_IN_TIME persists |
| C02 Copay at time of service / Staff | **DLP-C02** — manual payment for exactly the B02 copay, linked to patient; **balance math reflects it in G02** | `POST /api/patient-payments` | `patient_payments` row (org+practice scoped); `amount=25.00`, `payment_type='copay'`, `paid_at=NOW()`, `encounter_id` | Real — endpoint shipped build **1589** (`DLP-GAP-NO-PATIENT-PAYMENT-API` RESOLVED) | Account "$25.00 paid at TOS"; ledger reduced | ✅ fixed on 1589; no longer pinned |

### Phase D — Clinical

| Step / role | Scenario · assertion | Endpoint(s) | DB artifact | Real / Mock | Dashboard witness | Status |
|---|---|---|---|---|---|---|
| D01 Rooming + vitals / MA | **DLP-D01** — vitals round-trip; **out-of-range rejected 400** (flag-ON) then valid set accepted; encounter→`ready_for_provider` | `POST /api/encounter-vitals` | `encounter_vitals` rows; `systolic_bp=120`, `diastolic_bp=80`, `heart_rate=72` exact; 400 if bounds violated | Real (`batchCreateENCOUNTER_VITALS`) | Rooming panel shows vitals / "Out of Range" alert | ✅ range validation proven |
| D02 Problems / allergies / med reconciliation / MA·Provider | **DLP-D02** — problem + allergy created; A06 intake meds reconciled (status flip persists — A.1.a tripwire) | `POST /api/patient-problems`; `POST /api/patient-allergies`; `PUT /api/patients/{id}/medications` | `patient_problems` (e.g. `I10`); `patient_allergies` (Penicillin/severe); `patient_medications` `active`→`reconciled` persists on read-back | Real (creates CRUD; `uidUpdatePATIENT_MEDICATIONS` dirty-flag, A.1.a fix build 1580) | Problem/allergy list; meds panel "reconciled" ✓ | ✅ A.1.a confirmed 1580+ |
| D03 CPOE lab order / Provider | **DLP-D03** — order created with dueAt; appears in pending orders; **org-B cannot read it** | `POST /api/clinical-orders`; `GET /api/clinical-orders?status=pending` | `clinical_orders` row (org+practice scoped); `order_code` (e.g. 93000), `due_at`, `status='signed'`; org-B GET 404/empty | Real (`batchCreateCLINICAL_ORDERS`) | Provider inbox "1 pending lab order" | ✅ org-B isolation proven |
| D04 Result → acknowledge → patient release / System·Provider·Patient | **DLP-D04** — result ingested (abnormal); unacked-critical escalation fires (event + notification); provider acks; **patient sees result only after ack/release** | `POST /api/clinical-order-results`; `.../{id}/acknowledge`; `.../{id}/release`; `GET /api/portal/clinical-order-results` | `clinical_order_results` row; `severity='abnormal'`; `acknowledged_at` (first-ack-wins); `released_to_patient_at` (abnormal 409 until ack); escalation EVENT + `notification_deliveries` (in_app) | Real ingest+escalation; notifications mocked (in_app, no SMS) | Provider inbox critical result → "Released"; portal shows only post-release | ✅ green (`MR4-NOTIFICATION-CHANNEL-NULL` fixed 1580) |
| D05 eRx (mock pharmacy) / Provider | **DLP-D05** — Rx transmitted to mock pharmacy; **controlled-substance blocked 409 EPCS_REQUIRED**; refill-request round-trip queues | `POST /api/prescriptions` | `erx_prescriptions` row (org+practice scoped); `status='pending'`→`'transmitted'`; `rx_number`; Schedule-II → 409 EPCS_REQUIRED | **Mock** (`MockErxPharmacyService`; no NCPDP) | eRx "pending pharmacy response"; refill triage queue | ✅ EPCS block shown; non-controlled best-effort (no seeded DEA) |
| D06 Diagnoses coded / Provider | **DLP-D06** — ICD-10 from reference codes attached to encounter; vocabulary validation rejects junk 400 | `POST /api/encounter-diagnoses` | `encounter_diagnoses` rows; `diagnosis_code='I10'` etc. | Real (`batchCreateENCOUNTER_DIAGNOSES`) | Chart "Diagnoses: Hypertension (I10)…" | ✅ diagnoses link; ⚠ **junk-code validation NOT enforced** (gap; no GET-list, 405) |
| D07 Documentation + sign (clinical→billing seam) / Provider | **DLP-D07** — SOAP persisted; **empty-sign rejected 422** (E9 gate); signed→note immutable (edit 409), version row written, encounter+appointment→`checked_out`, **charge_review_queue row created** | `POST /api/encounter-notes`; `PUT /api/encounter-notes/{id}/sign` | `encounter_notes` row; `signed_at`/`signed_by` set; edit→409 SIGNED_NOTE_LOCKED; version row; **`charge_review_queue` row** (the handoff); cascades to `checked_out` | Real (`uidUpdateENCOUNTER_NOTES`, A.1.a) | Note "signed + locked"; billing queue "Charge Review" card | ✅ immutability proven (E7 green 1579); charge-review seam confirmed |

### Phase E — Coding & Claim

| Step / role | Scenario · assertion | Endpoint(s) | DB artifact | Real / Mock | Dashboard witness | Status |
|---|---|---|---|---|---|---|
| E01 Charge review → claim creation / Biller | **DLP-E01** — charge-review carries the right encounter; E/M + procedure charges attached; approval **creates the claim with lines + diagnosis linkage matching D06** | `GET /api/charge-review/{id}`; `POST /api/charge-review/{id}/approve` | `claims` row (`encounter_id` back-link, `claim_number`, `total_charge`, `status` draft→pending); `claim_lines` per code (99213, 93000); `claim_diagnoses` linking ICD-10 from D06 | Real (`batchCreateCLAIMS` + `..._LINES` + `..._DIAGNOSES`) | Charge-review "Approved"; new claim in Billing Worklist | ✅ no dup claims on 2nd run |
| E02 Scrub / pre-submission validation / Biller·System | **DLP-E02** — server-authoritative scrub returns risk verdict; medical-necessity vs payer rules; **a broken clone fails scrub (negative probe), the real claim passes** | `GET /api/claim-scrub-preview?claimId=...` | scrub verdict JSON (`status:'clean'`); malformed clone → `status:'failed'` | Real rules engine (PayerRulesRoutes; payer contracts may be mocked) | Scrub panel "Clean" / "Errors: Fix required" | ✅ negative probe proven |
| E03 Claim submission (837) / Biller | **DLP-E03** — claim→`submitted`; 837 generated and queued through mock clearinghouse lane; status-history row written | `POST /api/edi` | `claims.status='submitted'`; `edi_files` 837 batch row (`file_content` X12, `format='x12_837'`, status pending→sent); `claim_status_history` row; batch control number | Real EDI generation; **mock clearinghouse** (`MockServicesRoutes`) | Claim "Submitted"; EDI file in EDI Worklist | ✅ 837 persists; history accurate |

### Phase F — Clearinghouse & Payer (mock lane)

| Step / role | Scenario · assertion | Endpoint(s) | DB artifact | Real / Mock | Dashboard witness | Status |
|---|---|---|---|---|---|---|
| F01 Clearinghouse acknowledgments / Mock CH | **DLP-F01** — 999/TA1 accepted via webhook → claim acked; **a rejected-999 clone routes to the exception queue** (negative probe) | `POST /api/edi/webhook/ta1`; `POST /api/claim-exceptions` | `edi_files.status='acknowledged'`; `claim_status_history` TA1 row; rejected clone → `claim_exceptions` row (`exception_code` IK3/IK4), status `rejected` | **Mock** (`MockServicesRoutes` TA1 accept/reject variants) | "TA1 Received" + control numbers; rejects in Exception Queue | ✅ **fixed build 1592** (silent-skip), 41/41 green thereafter |
| F02 Claim status cycle (276/277) / System | **DLP-F02** — status inquiry generates 276; mock 277 transitions claim through payer-in-process; status history accumulates in order | `POST /api/workflows/ar-followup-auto-inquiry`; `POST /api/edi/webhook/277` | `claim_status_history` ordered rows: submitted→processing→pending_payer→acknowledged (chronological, no reorder) | **Mock 277** (MockEraRoutes / inline) | Claim "Status Timeline" timestamped | ✅ status history accumulates |
| F03 Remittance arrives (835/ERA) / Mock payer | **DLP-F03** — MockEra generates an 835 for **this exact claim** (paid, contractual adj, patient-resp per B02 benefit); remittance batch created | `POST /api/era` (or `/api/mock-era`, `POST /api/edi/webhook/835`) | `remittance_batches` row (`check_number`, `total_amount`, `received_date`, `raw_835`); `remittance_details` per-claim (paid/adjustment/patient_responsibility) | **Mock 835** (`MockEraRoutes`, benefit-correct amounts) | ERA Worklist "1 batch received, 1 claim pending posting" | ✅ exact-claim 835 verified |

### Phase G — Payment, Balance & Closure

| Step / role | Scenario · assertion | Endpoint(s) | DB artifact | Real / Mock | Dashboard witness | Status |
|---|---|---|---|---|---|---|
| G01 ERA auto-posting (exact money math) / System | **DLP-G01** — posting writes payment + adjustment rows; **arithmetic exact** (paid + adjustment + patient-resp = billed); claim→`paid`; **re-posting same ERA is idempotent** (no double-post) | `POST /api/era` (auto-post) or `POST /api/remittance-batches/{id}/post` | `payments` rows (`paid_amount`, `adjusted_amount`, `patient_responsibility`, `status='posted'`); billed 200 = paid 150 + patient-resp 50; `claim_status_history` `paid`; 2nd post → `paymentsPosted=0` | Real auto-post (`batchCreatePAYMENTS`); mock 835 source | A/R dashboard payment; claim "Paid"; ledger $150 posted | ✅ math verified (`validate-rcm-financial-numeric`); idempotency proven |
| G02 Patient balance → statement → payment / System·Patient | **DLP-G02** — patient-resp computed NET of C02 copay; statement generated; **patient sees correct balance in portal**; payment clears it → balance zero | `GET /api/statements?patientId=...`; `POST /api/patient-payments`; `GET /api/portal/balance` | `patient_statements` row (`total_due` = patient-resp − payments); 50 − 25 copay = 25; statement-clearing `patient_payments` row; `total_due=0` after | Real (`/api/patient-payments` build 1589; statement logic real) | Portal "My Balance" $25→$0; statement line items + payments | ✅ green (1589+); balance math exact |
| G03 Journey audit-trail completeness / Auditor | **DLP-G03** — every mutating step A01→G02 left an audit/event row; PHI-access flags present; **journey reconstructable from `audit_log` alone** | `GET /api/audit?resourceId=<patientId>`; `GET /api/audit?eventType=...` | `audit_log` rows per step (NOT deleted by ClearDLP — permanent): auth_registration, confirm_email, chart_created, eligibility_check, appointment_check_in, note_signed, claim_created, payment_posted; PHI read actions logged | Real (CRUD auto-audits; raw-SQL paths explicit inserts) | Audit report timeline; compliance export | ✅ all 8 event types per run (41/41 ×2 on 1589) |
| G04 Thread cleanup (self-cleaning chain) / Harness | **DLP-G04** — run-id-tagged artifacts removed per RB-105; **a second full run starts clean** (repeatability) | `POST /api/staging/clear-dlp` (`{dryRun:false,confirm:true,runId}`) | FK-ordered delete (payments→claim_lines→claims→…→users); dry-run re-check returns count=0; baseline + bystander control untouched | Real (ClearDLP live; identity guards compiled in) | Staging "ClearDLP completed: 1 patient, 10 appts, 1 claim, 0 errors" | ✅ executed ×2; idempotent; repeatable (S0) |

### Branch variants (alternate outcomes) — Phase H

| Step / role | Scenario · assertion | Endpoint(s) | DB artifact | Real / Mock | Dashboard witness | Status |
|---|---|---|---|---|---|---|
| H01 Denial → reasoner → appeal → overturn / own thread | **DLP-H01** — mock 835 with denial code → denial worklist → reasoner cause analysis (mock LLM) → appeal drafted + submitted → outcome recorded; **money never posts wrong** | denial 835 (PLB seg); `POST /api/denials`; `GET /api/denials?status=pending_review`; `POST /api/appeal-generation` | `denials` row (`denial_code`, `appeal_deadline`, `status='pending_review'`); `denial_reason_analysis` (mock LLM); `appeals` row `status='submitted'`; overturn → `denial.status='overturned'`, re-adjudicated | Denial ingest real; **reasoner mock LLM**; appeal CRUD real; re-adjudication simulated | Denials worklist "1 pending appeal" → "Appealed" | ✅ green (1589 spine); COB secondary path in DLP2 |
| H02 Eligibility failure caught up front / own thread | **DLP-H02** — inactive coverage surfaces at/before check-in, not as a downstream denial; front desk offers self-pay/reschedule | B02 mock returns `status:'inactive'`; `GET /api/eligibility-checks/{id}` | `eligibility_checks.coverage_active=false`; no claim created; appointment hold/reschedule | **Mock eligibility** | Front-desk "Coverage Inactive" banner; appointment hold | ✅ green (1589); visit flow halted appropriately |
| H03 No-show → reschedule → recovery / own thread | **DLP-H03** — no-show flips status + policy artifacts; rebooking carries same patient/insurance without re-entry | `PUT /api/appointments/{id}` (`no_show`); `POST /api/appointments` | first `appointments.status='no_show'`, no encounter; 2nd row same patient/provider; no dup insurance/patient | Real | "No-Show" then new appointment; A/R "0 charges" for no-show | ✅ green (1589); no duplication |
| H04 Secondary insurance (COB) / own thread (DLP3) | **DLP-H04** — primary 835 posts → secondary claim with correct COB amounts → secondary remittance posts; combined math exact | B01 priority=2; `POST /api/secondary-billing`; secondary 835; `POST /api/era` | two `claims` (primary paid 150 + secondary `-S` suffix); `COB_amount=patient_resp_from_primary=50`; secondary pays 40; 190 paid + 10 resp = 200 billed | Real secondary-billing; **mock secondary 835** | Claims list primary + `-S`; A/R "1 pending secondary"→"paid" | ✅ DLP3 25/25 on 1597+; **`RCM-SECONDARY-BILLING-NOT-IDEMPOTENT-500` fixed 1601** |
| H05 A/R aging → automated follow-up / own thread | **DLP-H05** — aged claim enters A/R follow-up queue; scheduler auto-inquiry fires (`scheduler_276_run` audit event proves it — the RESOURCE_ID fix un-silenced) | `POST /api/workflows/ar-followup-auto-inquiry`; `GET /api/audit?eventType=scheduler_276_run` | `claims` past aging threshold; `claim_status_history` `pending_followup`; `audit_log` `scheduler_276_run` (no longer silent 500) | Real scheduler; 276 queued | A/R "Aging Summary 90+ days"; Auto-Inquiry counter | ✅ green (RESOURCE_ID fix build 1582) |
| H06 Refill request loop / own thread | **DLP-H06** — pharmacy refill request → staff triage → approval → second Rx transmitted | mock pharmacy queues; `GET /api/erx-refill-requests?status=pending`; `POST /api/erx-refill-requests/{id}/approve` | `erx_refill_requests` row; approval → new `erx_prescriptions` row with `original_rx_id` lineage | Refill from mock pharmacy; approval real; transmit mocked | eRx "1 pending refill" → transmit confirmation | ✅ green (1589); round-trip confirmed |

### Cross-cutting assertions (woven through every phase) — Phase I

| Step | Scenario · assertion | Mechanism | Status |
|---|---|---|---|
| I01 Tenant isolation at every artifact | **DLP-I01** — after each phase, org-B tokens probe the newest artifact (patient, encounter, claim, payment) and must **404/403** | each phase concludes with an org-B read attempt; enforced at generated-CRUD `org_id` WHERE | ✅ green in every phase |
| I02 Portal visibility ledger | **DLP-I02** — after each phase, assert exactly what the patient can/cannot see (result invisible before D04 release; balance correct after G01) | portal visibility gates per phase (A05 chart, D04 release, G02 balance) | ✅ gates proven; result hidden until release |
| I03 STRICT-mode honesty probe | **DLP-I03** — one forced DB failure mid-chain must surface as an error, never a silent skip — the J9 contract proven inside the journey | one scenario per run violates a constraint (e.g. gender='XX' CHAR(1) overflow); must return non-2xx | ✅ certified green under J9.3 STRICT (1593+) |
| I04 No-duplicate guarantee | **DLP-I04** — at chain end, exactly one patient, encounter, claim, posting for the run-id | ClearDLP dry-run post-G04 returns patient=1, encounter=1, claim=1, payment=1 | ✅ exact across two consecutive spine runs (v1589-b/c) |

---

## 4. What "proven" means here — and its limits

The DLP chain proves the revenue-cycle workflows **execute, persist, and assert
correctly end-to-end** on the cited build (1601). For each step there is: a passing
HTTP contract, a named DB artifact that survives read-back, and a tenant-isolation
probe. The chain is **self-cleaning and repeatable** (G04/I04), so two consecutive
green runs rule out residue/duplication.

Limits, stated plainly:

- **Mock transports stand in for external partners.** Eligibility (270/271),
  clearinghouse (999/TA1/276/277), payer remittance (835), pharmacy (NCPDP), and
  notification delivery are simulated by `MockServicesRoutes` / `MockEraRoutes` /
  `MockErxPharmacyService`. The mocks prove the **seams** — that PracticeForceOne
  generates the right artifact, persists it, and reacts to the response — not that a
  real vendor accepts it. **Real-vendor integration is still future, vendor-gated work
  (not delivered in MR6; tracked in MR7 — rows M6-5..M6-8 / M7-26).**
- **The denial reasoner runs in mock LLM mode** (DLP-H01) — the appeal-generation
  plumbing is real, the cause-analysis text is synthetic.
- **Two intentional semantic gaps remain:** D06 ICD-10 junk-code validation is not
  enforced, and D05 has no seeded DEA (the EPCS block is proven; the success path is
  best-effort).
- **Freshness:** the most recent certified green spine predates the founder's reseed.
  This document is current **as of build 1601**; a fresh post-reseed run (§6)
  re-confirms against live data.

This is suitable as onboarding documentation, an operational manual, and regulatory
evidence of end-to-end functionality — provided the mock/gap boundaries above are
read alongside the green verdicts.

---

## 5. Reproduce it

**PowerShell journey spine (the canonical proof — RB-553):**

```powershell
# 1. Optional environment
$env:DLP_ARTIFACTS = '1'                 # capture transcripts + screenshots
$env:DLP_RUN_ID    = 'my-run-001'        # name the run (default: timestamp)
$env:UAT_EMAIL     = 'uat-harness@esarks.com'
$env:UAT_PASSWORD  = '<secret>'          # or rely on pre-seeded defaults

# 2. Run the full chain
cd jac2024\app\com\claimsprocessing
bin\uat-characterize.ps1 journey

# 3. Optional screenshots (requires Chrome)
node tests\ui\capture-screens.mjs

# 4. Assemble the report (RB-554)
bin\generate-dlp-report.ps1 build\dlp-artifacts\my-run-001
```

Output: pass/fail per scenario in the console; artifacts under
`build\dlp-artifacts\<run-id>\`; rendered `report.html`.

**In-app Testing Console:** open `https://<app>/ui/testing.html`, filter to
"DLP Journey" / "DLP2 Journey" / "DLP3 Journey", select all scenarios, click **Run**;
a visible browser drives the app and captures screenshots.

**Fresh-run protocol (post-reseed re-certify):**

1. Clear the thread: `POST /api/staging/clear-dlp {dryRun:true}` → verify counts = 0.
2. Run the spine: `bin\uat-characterize.ps1 journey`.
3. Expect **41/41 GREEN**.
4. Repeat with a new run-id → a second consecutive GREEN confirms repeatability.

Read the artifacts in `tests/uat/results/<timestamp>/report.html` and
`build/dlp-artifacts/<run-id>/report.html`; cross-check against the canonical spec in
[PracticeForceOneMR5ScenariosInventory.md](<PracticeForceOneMR5ScenariosInventory.md>)
and the runbook [runbooks/RB-553-run-dlp-chain.md](<runbooks/RB-553-run-dlp-chain.md>).

---

## 6. How the dashboard demonstrates it

The dashboard is the **witness layer**: as the chain runs, each persisted artifact is
counted by a live, table-backed tile. The four "Act" tiles that move in lock-step
with the chain (all 🟢 Live, per the operator guide §3.2):

- **Intake** 🟢 — climbs at **Phase A** (a pending registration appears, then clears
  on A04 staff approval). Operator guide §3.2 / §3.5 "Intake (🟢)".
- **Revenue Cycle (pipeline)** 🟢 — fills as the claim is created (E01), submitted
  (E03), and moves through clearinghouse/payer status (F01–F03); empties as it pays
  (G01). Operator guide §3.2 "Revenue Cycle (pipeline) 🟢" / §3.5 "claims stuck mid-cycle".
- **A/R (aging)** 🟢 — reflects the open balance after submission and clears on
  posting (G01); the **H05** aging fork increments the Auto-Inquiry counter.
  Operator guide §3.2 / §3.5 "A/R aging (🟢)".
- **Denials** 🟢 — the **H01** denial 835 lands a row in the open-denials worklist;
  the dashboard Denials tile **deep-links to `/ui/worklist.html`**, where you work it
  (Appeal/Won/Write-off). Operator guide §3.4 "Why Denials deep-links" — click-to-work
  in-place is reserved for terminal 1-click tiles (none built yet; the Denials drawer
  prototype was removed 2026-06-16).

Trust caveat (operator guide §3.3 / §3.2.4): the **Automation** tile is 🟠 volatile
(per-instance, deploy-resetting in-memory counters) — read its movement only as a
**direction hint**; the proof of "it actually happened" is always the table-backed
tile and the DB artifact, never the volatile counter. Full per-tile reference:
[PracticeForceOneDashboardOperatorGuide.md](<PracticeForceOneDashboardOperatorGuide.md>)
§3.2 (every widget) and §3.4 (why Denials deep-links to the worklist).

The witness chain therefore reads, end to end: **Intake → Revenue Cycle → A/R →
Denials** — the same arc the DLP chain drives and asserts in code.

---

## 7. A Day in the Life — the full followable walkthrough (dashboard + kanban witness at every step)

> **Per-step on-screen detail:** for the exact system response you see when you run **each individual step** of each journey (DLP / DLP2 / DLP3) — HTTP status, payload, assertion — see the companion **[PracticeForceOneDLPStepByStep.md](PracticeForceOneDLPStepByStep.md)** (all 90 steps). This §7 is the consolidated dashboard+kanban witness view; that doc is the step-by-step screen-response reference.

This is the end-to-end example you can perform by hand (or run automatically via the DLP chain, §5). For each step: **the user action → what persists → 📊 what changes on the Dashboard → 📋 what changes on the Kanban board.** Before you start, open the dashboard, select the practice, and note the baseline tile values; open `/ui/kanban.html` in a second tab. (Kanban cards move *only* when the underlying record's status changes — there's no manual drag; the board re-derives each card's lane on refresh.)

> Watch it live: run the chain (RB-553) and these exact tiles + lanes move in sequence — or do each step in the UI yourself and watch them change.

**Step 1 — Patient self-registers** (portal register + confirm email) · *DLP-A01/A02*
- **Persists:** a `portal_users`/`users` row (`email_confirmed` flips true; account still pending clinic activation).
- 📊 **Dashboard:** **Intake** +1 (registrations pending review) · **Source Coverage** "registration" lights up · the **Event Feed** shows a registration event.
- 📋 **Kanban:** a new card appears in **"Review Registration"** (lane 5) with blockers `portal_registration_pending_review` + `pending_email_confirmation`.

**Step 2 — Staff reviews → creates patient + links chart → activates** · *DLP-A03/A04*
- **Persists:** a `PATIENTS` row, an active portal↔chart link, account → active.
- 📊 **Dashboard:** **Intake** −1 (the pending item clears).
- 📋 **Kanban:** the **"Review Registration"** card clears once the B12 registration + chart attestation is done; the patient is now eligible for scheduling. *(Login before this step is correctly 403 ACCOUNT_PENDING_REVIEW.)*

**Step 3 — Insurance captured + eligibility verified** · *DLP-B01/B02*
- **Persists:** a `PATIENT_INSURANCES` row + an `ELIGIBILITY_CHECKS` row (the copay amount is captured here for Step 6).
- 📊 **Dashboard:** **Risk Rails E2** (eligibility-not-verified) does **not** flag this patient's future claim.
- 📋 **Kanban:** if eligibility fails, a card appears in **"Insurance Exception"** (lane 7) with blocker `eligibility_not_verified`; verifying it clears the blocker.

**Step 4 — Appointment booked** · *DLP-B03*
- **Persists:** an `APPOINTMENTS` row.
- 📊 **Dashboard:** **Source Coverage** "scheduling" lights.
- 📋 **Kanban:** a card appears in **"Patient Scheduled"** (lane 3) on the visit date (a "Patient Needs Appointment" request card, if any, auto-dismisses).

**Step 5 — Patient arrives + staff confirms check-in** · *DLP-C01*
- **Persists:** appointment → `checked_in` + an `ENCOUNTERS` row with `CHECK_IN_TIME`.
- 📊 **Dashboard:** **Source Coverage** "clinical" lights.
- 📋 **Kanban:** the card moves **"Patient Scheduled" → "Patient Arrived"** (lane 6) → **"Ready For Rooming"** (lane 8).

**Step 6 — Copay collected** · *DLP-C02*
- **Persists:** a `PAYMENTS` (time-of-service) row for the Step-3 copay amount.
- 📊 **Dashboard:** payment activity registers; it later nets against the patient balance (Step 12).
- 📋 **Kanban:** clears any copay-collection blocker.

**Step 7 — Rooming + vitals → ready for provider** · *DLP-D01*
- **Persists:** `ENCOUNTER_VITALS` rows (out-of-range rejected 400, then valid set accepted).
- 📋 **Kanban:** card moves **"Ready For Rooming" → "Rooming / Intake In Progress"** (lane 9) → **"Ready For Provider"** (lane 10).

**Step 8 — Provider visit: problems/allergies/med-rec, orders, results→ack, eRx, diagnoses** · *DLP-D02–D06*
- **Persists:** problem/allergy rows, `CLINICAL_ORDERS`, `CLINICAL_ORDER_RESULTS` (acknowledged), `ERX_PRESCRIPTIONS` (controlled-substance blocked 409 EPCS), encounter diagnoses.
- 📊 **Dashboard:** **Unread/notifications** gains a **critical** item if an abnormal result needs acknowledgement · **Deadlines** flags an overdue order · **Source Coverage** "clinical"/"payment(eRx)".
- 📋 **Kanban:** card sits in **"Provider Encounter In Progress"** (lane 11); an unacknowledged critical result spawns a card in **"Clinical Follow-Up"** (lane 12) with blocker `critical_result_unacknowledged`, which clears on provider ack.

**Step 9 — Provider signs the note** (the clinical→billing seam) · *DLP-D07*
- **Persists:** note immutable (edit → 409), a `CHARGE_REVIEW_QUEUE` row, encounter → `checked_out`. *(Empty sign is correctly rejected 422.)*
- 📊 **Dashboard:** **Revenue Cycle** pipeline picks up a new charge/draft · **Source Coverage** "coding".
- 📋 **Kanban:** the encounter card leaves **"Ready To Sign Encounter"** (lane 14) and **a new card appears in "Ready For Coding"** (lane 15).

**Step 10 — Coder approves the charge → claim created** · *DLP-E01*
- **Persists:** a `CLAIMS` row + claim lines (with the Step-8 diagnoses linked).
- 📊 **Dashboard:** **Revenue Cycle** pipeline (draft → ready) · **Denial Risk Tiers** scores the new claim.
- 📋 **Kanban:** card moves **"Ready For Coding" → "Ready To Claim"** (lane 16), then a claim card appears in **"Claim Needs Scrub"** (lane 17).

**Step 11 — Scrub → submit 837** · *DLP-E02/E03*
- **Persists:** claim scrubbed clean, status → `submitted`, an `EDI_FILES`/837 artifact. *(A deliberately broken claim fails scrub; submitting in scrub_error is blocked 409.)*
- 📊 **Dashboard:** **Revenue Cycle** pipeline → submitted · **Source Coverage** "edi".
- 📋 **Kanban:** card moves **"Claim Needs Scrub" → "Ready To Submit"** (lane 18) → **"Payer Response Needed"** (lane 19). A scrub error shows blocker `scrub_error`.

**Step 12 — Clearinghouse acks (999/277) then ERA/835 posts** · *DLP-F01–F03 / G01*
- **Persists:** `EDI_ACKNOWLEDGMENTS` + `CLAIM_STATUS_HISTORY`; then `PAYMENTS` + adjustment rows; claim → `paid` (arithmetic exact; re-posting the same ERA is idempotent). *(Transports are **mock** — MockServices/MockEra.)*
- 📊 **Dashboard:** **Revenue Cycle** → paid · **A/R** updates · **KPIs** (days-in-A/R, first-pass) move.
- 📋 **Kanban:** the claim card **leaves the billing lanes** once paid (a rejected 999 instead would set blocker `payer_rejection` in lane 19).

**Step 13 — Patient statement → balance to zero** · *DLP-G02*
- **Persists:** a `STATEMENTS` row; patient payment; balance → 0 (net of the Step-6 copay).
- 📊 **Dashboard:** **A/R** drops; the patient-balance figure clears.
- 📋 **Kanban:** a card in **"Patient Balance Needed"** (lane 22) clears on payment.

**Branch — Denial path** (if the 835 carries a denial instead of a payment) · *DLP-H01*
- **Persists:** a `DENIALS` row (CARC code + `appeal_deadline`), claim → `denied`.
- 📊 **Dashboard:** **Denials** tile +1 · **Top Denial Reasons** shows the CARC · **Deadlines** shows the appeal due · **Denial Risk Tiers** is validated.
- 📋 **Kanban:** the claim card moves to **"Denial / Appeal Needed"** (lane 20) with blocker `denied`.
- ✅ **Work the denial:** on the dashboard, the **Denials tile deep-links to `/ui/worklist.html`** (open denials); there you **Appeal / Won / Write-off** — the denial's status changes, the dashboard Denials count drops on Won/Write-off, and the lane-20 kanban card leaves on resolution. *(Click-to-work in-place is reserved for terminal 1-click tiles; substantive tiles like Denials deep-link — DashboardTable D2.3. The Denials drawer prototype was removed 2026-06-16.)*

**Audit (always-on)** · *DLP-G03* — every step above also wrote an `audit_log` row; the entire journey is **reconstructable from the audit trail alone** (the compliance proof).

**Teardown** · *DLP-G04* — ClearDLP removes the run's synthetic artifacts and the board/tiles return to baseline (proves the run is repeatable).

**What this demonstrates:** one patient, registration → paid (or denied → appealed), with **a durable DB artifact at every seam** and **a dashboard tile + kanban lane that visibly moves** at every step. The dashboard is the at-a-glance witness; the kanban is the work-in-flight witness; the DB artifacts are the proof. Run it via §5 to see all three move in real time.

---

*Authored 2026-06-16 by AgentDashboard, from the DLP evidence base
([PracticeForceOneMR5ScenariosInventory.md](<PracticeForceOneMR5ScenariosInventory.md>),
[PracticeForceOneDLP.md](<PracticeForceOneDLP.md>),
[runbooks/RB-553-run-dlp-chain.md](<runbooks/RB-553-run-dlp-chain.md>),
[PracticeForceOneDashboardOperatorGuide.md](<PracticeForceOneDashboardOperatorGuide.md>)).
Certified-green record captured at build 1601 (`769faf50f`) — a historical proof point,
not the live prod build (current live build is in the ~2048 range; confirm via
`GET /api/health`). Re-run the chain post-reseed (§5) to re-certify against live data.*

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Verified the document type (reference / evidence-backed workflow-proof + UAT scenario inventory). The build-1601 (`769faf50f`) green counts are a historical certified record and were left intact as run history; all relative markdown links (no `[[wikilinks]]`) and the linked sibling docs (DLP, DLPStepByStep, MR5ScenariosInventory, DashboardOperatorGuide, RB-553) were confirmed to exist. The J9.3 STRICT / J9-adoption framing is consistent with current toolchain state.
- Corrected the "Real-vendor integration is MR6" claim in three places (§1 gaps, §1 mocks paragraph, §4): MR6 was DELIVERED 2026-06-22 (wave-1 security + UX pillar + section-R audit) but did NOT ship real-vendor integration — the real-integration rows (M6-5..M6-8 / EPCS-DEA) stayed vendor-gated and are now carried forward in MR7 (e.g. M7-26). Reworded to "future / vendor-gated, tracked in MR7."
- Strengthened the freshness caveat (§1 + footer): build 1601 is a historical certified record, NOT live prod (live is ~2048 per `GET /api/health`); noted the current 196/197 RED gate is a known portal self-registration TEST-DATA drift (uat-portal-fixed -> active), not a code regression, and prod is safe.
- Flagged for founder: the per-scenario certified-green counts (197/197, 41/41, 42/42, 23/23, 25/25) at build 1601 were NOT re-run against the current ~2048 live build; per §5 the journey spine should be re-run post-reseed to re-certify before this proof is cited as current.
