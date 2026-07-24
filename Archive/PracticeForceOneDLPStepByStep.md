# PracticeForceOne™ — DLP Journeys, Step by Step (what you see on screen)

> **Companion pages:** [PracticeForceOneWorkflowProof.md](<PracticeForceOneWorkflowProof.md>) (§7 dashboard + kanban witness — the generic walkthrough this page expands per-step) · [PracticeForceOneDashboardOperatorGuide.md](<PracticeForceOneDashboardOperatorGuide.md>) · [PracticeForceOneMR5ScenariosInventory.md](<PracticeForceOneMR5ScenariosInventory.md>) · [runbooks/RB-553-run-dlp-chain.md](<runbooks/RB-553-run-dlp-chain.md>) · [runbooks/RB-554-uat-dlp-artifacts-report.md](<runbooks/RB-554-uat-dlp-artifacts-report.md>)

## What this is

This is the per-step visual companion to the generic Day-in-the-Life (DLP) walkthrough in [PracticeForceOneWorkflowProof.md](<PracticeForceOneWorkflowProof.md>) §7. For **every step of every DLP journey, run individually**, it tells you exactly what the system shows on screen — the HTTP status, the message/payload, and the data or state that visibly changes.

There are **three Day-in-the-Life journeys**, each a different patient who threads the whole revenue cycle end to end:

| Journey | Patient | Steps | Theme |
|---------|---------|-------|-------|
| **DLP** | **Daye Inthelife** | 42 | Full spine: portal registration → visit → claim → clearinghouse → payment → closure, plus tenant-isolation, honesty-probe, audit-trail and alternate-path branches (denial/appeal, no-show, COB capture, A/R aging, refill). |
| **DLP2** | **Cardia Hartwell** | 23 | Cardiac visit with the full **denial → appeal → overturn → re-adjudicated-to-paid** lifecycle, then a follow-up visit cycle. |
| **DLP3** | **Sandra Coverdale** | 25 | Medicare + Medigap patient: the DLP2 cardiac lifecycle **plus Coordination of Benefits (COB)** — primary pays, patient responsibility flows to a secondary claim that is billed and paid. |

### Latest certified pass counts

- **DLP — 42 / 42**
- **DLP2 — 23 / 23**
- **DLP3 — 25 / 25**

These are the certified counts from builds **1593-1598**. They are honest historical results, not a live reading: a fresh run after a reseed re-certifies the counts. Always re-run the chain to re-certify against the current build.

> **Drift note (2026-06-23):** the live scenario source (`ui/public/uat-tests.js`) has since GROWN past the step counts documented on this page. The DLP "v2" work added per-kanban-lane steps so that all three journeys touch all 22 kanban lanes (e.g. DLP `b03c`, `b04x`, `c00`, `c01a/b/c/d`, `b05`, `d04b`, `d06b`, `d07a`, `e00b`, `h07`, `h08`; DLP2 `14`, `20`, `21`; DLP3 `20`, `21`). As of 2026-06-23 the file defines ~54 DLP + ~24 DLP2 + ~26 DLP3 runnable steps (excluding the `*-reset` helper). The per-step blocks below remain accurate for the steps they cover (the 42/23/25 spine), but are **not** a complete current inventory of the expanded journeys. Re-run the chain to enumerate and certify the current step set; see [PracticeForceOneMR5ScenariosInventory.md](<PracticeForceOneMR5ScenariosInventory.md>) for the live scenario list.

## How to run a single step yourself

1. Open the staging console at **`/ui/staging.html`**.
2. Scroll to the **"UAT Tests"** section.
3. Pick the journey category — **DLP**, **DLP2**, or **DLP3**.
4. Select **one** scenario from the list.
5. Click **Run**.

The runner shows **GREEN** (pass) or **RED** (fail), the **assertion text** it checked, and a **visible browser pass** (screenshots) for steps that drive the UI.

> **Heads-up on dependencies:** these journeys are *chains*. Each step writes artifacts to a shared **ledger** (run id, patient id, claim id, etc.) that later steps read. Running a step in true isolation may fail or skip simply because its prerequisites have not been created yet. Each step block below has a **Needs:** line — if it lists a prior step, run that step (or the whole chain up to it) first. Steps marked **Needs: none** are safe to run cold.

> **Reading the 🖥️ On screen line:** for happy-path steps a `200`/`201` is the pass. Several steps are **guards / negative probes** that *expect* a `400`/`401`/`403`/`409` — for those, the 4xx **is the correct response** and turns the step GREEN. Each block calls out which it is.

---

## Journey 1 — DLP ("Daye Inthelife") — 42 steps

### Phase A — Portal registration & account activation

1. **`uat-dlp-reset` — DLP-RESET: clear all DLP test data (surgical)**
   - **Does:** POST `/api/staging/clear-dlp` with `dryRun:false, confirm:true, all:true`.
   - **🖥️ On screen:** HTTP 200; returns `totalRows` removed; assertion `"ClearDLP all=true removed {totalRows} row(s); ledger cleared"`.
   - **✅ Green when:** response ok and the local ledger is reset.
   - **Needs:** none (manual reset; precedes everything).

2. **`uat-dlp-s00` — ClearDLP guard (refusals, dryRun, confirm, control intact, idempotent)**
   - **Does:** probes ClearDLP safeguards — call with no params, then `dryRun:false` only, then a `runId` dryRun, then a confirmed delete; verifies a control patient survives and a re-run is idempotent.
   - **🖥️ On screen:** HTTP 404 SKIPPED if clear-dlp isn't deployed; otherwise HTTP 400 on the guard checks and HTTP 200 on dryRun/delete; assertion `"guards 400d; dryRun exact (no delete); confirm removed thread; control intact"`. The 400s here are the **correct** response.
   - **✅ Green when:** unsafe params are rejected, dryRun matches exactly, confirmed delete removes only the thread, control untouched.
   - **Needs:** manual setup (creates test patients to validate isolation).

3. **`uat-dlp-a00` — Chain start: ClearDLP fresh slate + baseline + seed ledger**
   - **Does:** POST `/api/staging/clear-dlp` (dryRun confirm); verifies baseline empty; seeds ledger with runId, email, practiceId, providerId.
   - **🖥️ On screen:** HTTP 200; assertion `"fresh slate (runId={runId}); ledger seeded (email={email})"`.
   - **✅ Green when:** baseline `totalRows === 0` and ledger populated.
   - **Needs:** `uat-dlp-reset`.

4. **`uat-dlp-a01` — Portal self-registration (inline code; login refused pre-confirm)**
   - **Does:** POST `/api/portal/auth/register` (Daye, DOB 1990-01-15, new_patient intake, current meds, Hypertension history, allergies); then attempts POST `/api/portal/auth/login` before confirmation.
   - **🖥️ On screen:** HTTP 201 register returning inline `verificationCode` + `user.id` (portalUserId); the pre-confirm login returns **no token**; assertion `"portalUser={id}; inline code; pre-confirm login refused {status}"`.
   - **✅ Green when:** portalUserId set, verificationCode returned, login token absent pre-confirm.
   - **Needs:** `uat-dlp-a00`.

5. **`uat-dlp-a02` — Email confirmation; login still gated 403 ACCOUNT_PENDING_REVIEW**
   - **Does:** POST `/api/portal/auth/confirm-email` (email + code); then attempts login again.
   - **🖥️ On screen:** HTTP 200 confirm; login attempt returns **HTTP 403 ACCOUNT_PENDING_REVIEW** with no token (this 403 is correct — account isn't activated yet); assertion `"confirmed; login gated 403 ({error_code})"`.
   - **✅ Green when:** confirm-email 200 and login still 403 (token absent).
   - **Needs:** `uat-dlp-a01`.

6. **`uat-dlp-a03` — Registration surfaces on staff review queue**
   - **Does:** GET `/api/admin/portal-users?q={email}` (staff review worklist).
   - **🖥️ On screen:** HTTP 200; array contains the user with status `pending_review` / `pending_confirmation`; assertion `"registration on queue (status={status})"`.
   - **✅ Green when:** user found on the worklist with a pending status.
   - **Needs:** `uat-dlp-a01`.

7. **`uat-dlp-a04` — Staff review → create patient + chart link; duplicate idempotent**
   - **Does:** PUT `/api/admin/portal-users/{portalUserId}/create-patient` (status active); GET `/api/patients/{patientId}`; re-runs the PUT to test duplicates.
   - **🖥️ On screen:** HTTP 200 returning `patient.id`; the GET reads 200; the duplicate call returns 200 with `createdPatients = 0`; assertion `"patient {patientId} created + linked; duplicate idempotent"`.
   - **✅ Green when:** patientId returned, patient readable, duplicate creates nothing new.
   - **Needs:** `uat-dlp-a03`.

8. **`uat-dlp-a05` — Portal access live: login 200 + /portal/me resolves chart**
   - **Does:** POST `/api/portal/auth/login` (post-activation), extracts JWT; GET `/api/portal/me` with the JWT; GET `/api/portal/me` with a `"none"` token.
   - **🖥️ On screen:** HTTP 200 login returning `data.data.token` (JWT); `/portal/me` 200 with a relationships array containing the patientId; the unauthenticated call returns **401** (correct); assertion `"login 200 + JWT; /portal/me resolves chart {patientId}; unauth 401"`.
   - **✅ Green when:** token issued, `/portal/me.relationships` finds patientId, unauth 401.
   - **Needs:** `uat-dlp-a04`.

9. **`uat-dlp-a06` — Intake meds land in chart + pre-check-in submitted & staff-visible**
   - **Does:** GET `/api/patients/{patientId}/medications`; GET `/api/portal/questionnaires/pre-check-in`; POST `/api/portal/check-in` (visit reason, meds, allergies); GET `/api/portal-staff/check-in-submissions?practiceId={practiceId}&patientId={patientId}`.
   - **🖥️ On screen:** HTTP 200 across all; medications JSON includes the intake med name; check-in submits 200; staff view 200 shows the submission; assertion `"intake med {med} in chart; pre-check-in submitted + staff-visible"`.
   - **✅ Green when:** intake med found, check-in 200, staff-visible query 200.
   - **Needs:** `uat-dlp-a05`.

### Phase B — Coverage & scheduling

10. **`uat-dlp-b01` — Insurance capture: primary policy created + member/group round-trip**
    - **Does:** POST `/api/patient-insurances` (primary; payer, plan, subscriberId, groupNumber); GET `/api/patient-insurances?patientId={patientId}`.
    - **🖥️ On screen:** HTTP 201 returning `id` (insuranceId); GET 200 shows the row with matching `subscriber_id`; assertion `"primary insurance {insuranceId} created; member/group round-tripped"`.
    - **✅ Green when:** insuranceId returned 201 and subscriber_id persists on read-back.
    - **Needs:** `uat-dlp-a04`.

11. **`uat-dlp-b02` — Eligibility verification (mock): ACTIVE coverage + copay captured + persisted**
    - **Does:** POST `/api/eligibility/check` (serviceType 30, copay 25.00, coverageActive true); GET `/api/eligibility?practiceId={practiceId}`.
    - **🖥️ On screen:** HTTP 200 returning `id` (eligibilityCheckId); GET 200 lists it; assertion `"eligibility {eligibilityCheckId} ACTIVE; copay $25.00 captured + persisted"`.
    - **✅ Green when:** eligibilityCheckId returned and found on read-back.
    - **Needs:** `uat-dlp-b01`.

12. **`uat-dlp-b03` — Appointment booking (validated): created; temporal validation; patient sees it**
    - **Does:** POST `/api/appointments` (2026-08-20 15:00→15:30, scheduled); attempts an invalid startAt>endAt to test temporal rules; GET `/api/portal/appointments` with the portal token.
    - **🖥️ On screen:** HTTP 201 returning `id` (appointmentId); the invalid temporal attempt returns HTTP 400 (correct) or a pinned legacy status; portal GET shows the appointmentId; assertion `"appointment {appointmentId} booked; temporal {enforced|legacy}; patient-portal-visible={true|false}"`.
    - **✅ Green when:** appointmentId 201, temporal enforced-or-pinned, patient sees it (if portal token exists).
    - **Needs:** `uat-dlp-b02` (+ portal token from a05).

13. **`uat-dlp-b04` — Reminder artifact: reschedule round-trip updates the appointment**
    - **Does:** PUT `/api/appointments/{appointmentId}` (move to 2026-08-21 16:00→16:30); GET `/api/appointments?...dateFrom=2026-08-01&dateTo=2026-08-31`.
    - **🖥️ On screen:** HTTP 200 PUT; GET 200 shows `start_at` = "2026-08-21"; assertion `"reschedule round-trip persisted (->2026-08-21); reminder surface (delivery mocked)"`.
    - **✅ Green when:** reschedule persists (start_at includes 2026-08-21).
    - **Needs:** `uat-dlp-b03`.

### Phase C — Visit day, front desk

14. **`uat-dlp-c01` — Check-in: appointment → checked_in + encounter created**
    - **Does:** PUT `/api/appointments/{appointmentId}` (status checked_in); POST `/api/encounters` (office_visit, 2026-08-21, chief complaint); verifies the appointment transitioned.
    - **🖥️ On screen:** HTTP 200 PUT; HTTP 201 encounter returning `id` (encounterId); appointment status is one of checked_in/in_progress/rooming/ready_for_provider/roomed; assertion `"appointment visit-started (status={apStatus}); encounter {encounterId} created"`.
    - **✅ Green when:** appointment in a visit-started state and encounterId returned.
    - **Needs:** `uat-dlp-b04`.

15. **`uat-dlp-c02` — Copay at time of service: recorded via patient-payment API; carried for G02 net math**
    - **Does:** POST `/api/patient-payments` (amount 25.00, card, "DLP copay at TOS").
    - **🖥️ On screen:** HTTP 201 returning `id` (copayPaymentId); assertion `"copay ${copay} recorded -> payment {copayPaymentId}; carried for G02 net math"`.
    - **✅ Green when:** copayPaymentId returned 201.
    - **Needs:** `uat-dlp-b02`, `uat-dlp-c01`.

### Phase D — Clinical (through the sign → charge-review seam)

16. **`uat-dlp-d01` — Rooming + vitals: out-of-range probe then valid vitals persist**
    - **Does:** POST `/api/encounters/{encounterId}/vitals` with absurd values (HR 9999, BP 9000/8000); then POST valid vitals (HR 72, BP 122/78, 98.6°F, RR 16, SpO2 98); GET the vitals back.
    - **🖥️ On screen:** the out-of-range probe returns HTTP 400 if enforced (correct) or a pinned legacy status; valid vitals 200; GET 200 includes "72" in the JSON; assertion `"valid vitals persisted; out-of-range {enforced|legacy}"`.
    - **✅ Green when:** valid vitals 200 and GET includes "72".
    - **Needs:** `uat-dlp-c01`.

17. **`uat-dlp-d02` — Problems / allergies / med reconciliation: created + A06 intake med reconciled**
    - **Does:** POST `/api/patients/{patientId}/problems` (Hypertension, I10, active); POST `/api/patients/{patientId}/allergies` (Penicillin, drug, hives); GET medications.
    - **🖥️ On screen:** HTTP 201 for both; GET 200 medications includes the intake med name; assertion `"problem + allergy created; intake med {med} reconciled"`.
    - **✅ Green when:** problem/allergy 201 and medications include the intake med.
    - **Needs:** `uat-dlp-a06`.

18. **`uat-dlp-d03` — CPOE lab order: created + appears in pending orders**
    - **Does:** POST `/api/clinical-orders` (lab, "DLP Lipid Panel", 80061, routine); GET `/api/clinical-orders?patientId={patientId}`.
    - **🖥️ On screen:** HTTP 201 returning `id` (orderId); GET 200 lists it; assertion `"CPOE order {orderId} created + listed"`.
    - **✅ Green when:** orderId 201 and found on GET.
    - **Needs:** `uat-dlp-c01`.

19. **`uat-dlp-d04` — Result return → acknowledge: abnormal result ingested + provider acknowledges**
    - **Does:** POST `/api/clinical-order-results` ("DLP LDL", 212 mg/dL, abnormal); POST `/api/clinical-order-results/{resultId}/acknowledge`.
    - **🖥️ On screen:** HTTP 201 returning `id` (resultId); acknowledge 200; assertion `"abnormal result {resultId} ingested + acknowledged"`.
    - **✅ Green when:** resultId 201 and acknowledge 200.
    - **Needs:** `uat-dlp-d03`.

20. **`uat-dlp-d05` — eRx: controlled-substance blocked 409 EPCS_REQUIRED; non-controlled best-effort**
    - **Does:** POST `/api/erx/prescriptions` (oxycodone 5mg, schedule II — expects block); GET `/api/erx/pharmacies?practiceId={practiceId}` to seed the network; POST non-controlled (lisinopril).
    - **🖥️ On screen:** controlled → **HTTP 409 EPCS_REQUIRED** (or non-2xx) — this block is the correct DEA-gate behavior; non-controlled → HTTP 201 (or status-dependent); assertion `"controlled-substance {blocked-409-EPCS|not-transmitted({status})} (DEA gate); non-controlled: {transmitted rx={id}|transmit HTTP {status}}"`.
    - **✅ Green when:** controlled NOT in 200–299; non-controlled transmitted (if a pharmacy is available).
    - **Needs:** `uat-dlp-c01`.

21. **`uat-dlp-d06` — Diagnoses coded: ICD-10 attached to the encounter; junk code auto-detect**
    - **Does:** POST `/api/encounters/{encounterId}/diagnoses` (I10, Essential hypertension, primary); POST a junk code (ZZZJUNK999); GET `/api/patients/{patientId}/chart`.
    - **🖥️ On screen:** HTTP 201 for I10 returning `id` (dxId); chart GET 200 includes "I10"; junk POST returns HTTP 400 if the vocabulary is enforced (correct) or a pinned status; assertion `"ICD-10 I10 attached (dx {dxId}); chart shows it={chartHasDx}; junk code {vocab-enforced|pinned}"`.
    - **✅ Green when:** dxId 201, I10 in chart, junk code rejected/pinned.
    - **Needs:** `uat-dlp-c01`.

22. **`uat-dlp-d07` — Documentation + sign (clinical→billing seam): note signed; immutable; charge_review created**
    - **Does:** PUT `/api/encounters/{encounterId}/note` (SOAP); POST `/api/encounters/{encounterId}/sign`; attempts a note edit after signing.
    - **🖥️ On screen:** HTTP 200 note PUT; sign 200 returning `chargeReviewId`; the post-sign edit returns **HTTP 409** if immutable (correct) or pinned; assertion `"note signed; charge_review {chargeReviewId} created; signed-note {locked-409|pinned}"`.
    - **✅ Green when:** chargeReviewId returned and signed note locked/pinned.
    - **Needs:** `uat-dlp-d06`.

### Phase E — Coding & claim

23. **`uat-dlp-e01` — Charge review → claim creation**
    - **Does:** GET `/api/charge-review?practiceId={practiceId}` (polls up to 5×, 1.5s) until the chargeReviewId appears; POST `/api/charge-review/{chargeReviewId}/approve`; GET `/api/claims/{claimId}`.
    - **🖥️ On screen:** charge-review poll 200; approve 200 returning `claimId` + `claimNumber`; claim GET 200; assertion `"claim {claimNumber} ({claimId}) created + readable"`.
    - **✅ Green when:** chargeReviewId visible, claimId returned, claim readable.
    - **Needs:** `uat-dlp-d07`.

24. **`uat-dlp-e02` — Scrub / pre-submission validation: server-authoritative verdict; bogus claim isolated**
    - **Does:** GET `/api/claim-scrub-preview?...&claimId={claimId}` (valid); GET with a bogus claimId (DLP_NOID).
    - **🖥️ On screen:** HTTP 200 returning a verdict-shaped JSON (risk/score/issue/clean/valid/scrub/status pattern); the bogus GET returns 200 but does **not** leak the real claimId; assertion `"server-authoritative scrub verdict on claim {claimNumber}; bogus-claim isolated"`.
    - **✅ Green when:** scrub JSON matches the verdict pattern and the bogus claim doesn't include the real claimId.
    - **Needs:** `uat-dlp-e01`.

25. **`uat-dlp-e03` — Claim submission (837): claim staged for EDI; 837 batch generated; status advances**
    - **Does:** POST `/api/edi` with `claimIds:[claimId]`; GET `/api/claims/{claimId}`.
    - **🖥️ On screen:** HTTP 200 returning `batchId` (ediFileId), `controlNumber`, `submittedCount >= 1`; claim GET 200 shows `edi_status`/status advanced; assertion `"claim {claimNumber} -> 837 batch {ediFileId} (submittedCount={submittedCount}); status={ediStatus}"`.
    - **✅ Green when:** batchId + controlNumber returned, submittedCount ≥ 1, claim status changed.
    - **Needs:** `uat-dlp-e02`.

### Phase F — Clearinghouse & payer (mock lane)

26. **`uat-dlp-f01` — Clearinghouse acks: TA1 + clean 999; rejected-999 clone routes to the exception queue**
    - **Does:** POST `/api/edi/ta1` (TA1); POST `/api/edi/999` (clean); POST `/api/edi/999` (rejected clone); polls `/api/claim-exceptions?...&claim_id={claimId}` before and after.
    - **🖥️ On screen:** TA1 200; clean 999 200; rejected-999 200 returning `exceptions_persisted`; the exception count increments; assertion `"TA1+clean 999 accepted; rejected-999 routed (+{deltaCount} rows / persisted={exceptionsPersisted})"`.
    - **✅ Green when:** TA1/999 acks 200 and the rejected-999 routes an exception (persisted ≥ 1 or count grew).
    - **Needs:** `uat-dlp-e03`.

27. **`uat-dlp-f02` — Claim status cycle (276/277): 277 transitions the claim; history accumulates**
    - **Does:** POST `/api/edi/277` (status A1 for claimNumber); polls `/api/claims/{claimId}`.
    - **🖥️ On screen:** HTTP 200 returning `matched >= 1`; claim GET 200 shows status in [acknowledged, in_process, pending, paid, denied, rejected] or billingNotes mentions "277"; assertion `"277 processed (matched={matched}); claim status={status}"`.
    - **✅ Green when:** 277 matched ≥ 1 and claim status transitioned or history updated.
    - **Needs:** `uat-dlp-f01`.

28. **`uat-dlp-f03` — Remittance arrives (835/ERA): an 835 for THIS claim posts a remittance batch + payment**
    - **Does:** POST `/api/era` (835 for claimNumber, totalAmount = paid); polls `/api/claims/{claimId}`.
    - **🖥️ On screen:** HTTP 200 returning `id` (eraBatchId); claim GET 200 shows status in [paid, partial, partially_paid] or totalPaid includes "150"; assertion `"835 (TRN {eraTrn}) posted for claim {claimNumber}: status={status}, totalPaid={totalPaid}"`.
    - **✅ Green when:** eraBatchId returned and claim shows paid / totalPaid reflects the ERA amount.
    - **Needs:** `uat-dlp-f02`.

### Phase G — Payment, balance & closure

29. **`uat-dlp-g01` — ERA posting exact-money + idempotent re-post: arithmetic exact; same TRN re-post 409; no orphan batch**
    - **Does:** verifies `(paid + patientResp) === billed`; GET `/api/claims/{claimId}` (totalPaid === paid); POST `/api/era` again with the same TRN (expects 409); GET `/api/remittance` (exactly 1 batch for the TRN).
    - **🖥️ On screen:** arithmetic verified (diff < 0.001); claim GET 200; the re-post returns **HTTP 409** (correct — idempotency guard); remittance GET 200 shows exactly 1 batch for the TRN; assertion `"exact money (billed {billed} = paid {paid} + patientResp {presp}); re-post 409; 1 batch"`.
    - **✅ Green when:** money math exact, re-post 409, exactly one batch for the TRN.
    - **Needs:** `uat-dlp-f03`.

30. **`uat-dlp-g02` — Patient balance → statement: statement generated; patient-responsibility cleared via payment**
    - **Does:** POST `/api/statements/batch` (2026-01-01→2026-12-31, minimumBalance 0); polls `/api/statements`; POST `/api/patient-payments` (amount = eraPatientResp).
    - **🖥️ On screen:** batch POST 200; statements GET 200 includes the patientId; the clearing payment POST 201 returning `id` (statementPaymentId); assertion `"statement generated (patient-resp ${eraPatientResp}); cleared via payment {statementPaymentId}"`.
    - **✅ Green when:** statement surfaces (patientId found) and the clearing payment 201.
    - **Needs:** `uat-dlp-f03`.

31. **`uat-dlp-g03` — Journey audit-trail completeness: the thread mutating steps left audit/event rows**
    - **Does:** GET `/api/audit?practiceId={practiceId}&limit=500`; inspects event types + patientId.
    - **🖥️ On screen:** HTTP 200 returning audit JSON; assertion `"audit trail reconstructable - event types present: {clear_dlp, portal, patient, claim, era, edi, encounter, payment, statement...}; patient traced={true|false}"`.
    - **✅ Green when:** audit JSON populated (not "{}"), ≥ 4 event types present, patientId present in audit.
    - **Needs:** all prior mutating steps.

### Phase I — Cross-cutting threads

32. **`uat-dlp-i01` — Tenant isolation thread: in-tenant artifacts readable (org-B negative probe runs in the PowerShell gate)**
    - **Does:** GET `/api/patients/{patientId}?practiceId={practiceId}` (in-tenant readable).
    - **🖥️ On screen:** HTTP 200; assertion `"in-tenant artifacts readable; cross-tenant org-B negative probe runs in the PowerShell gate"`. (The cross-tenant denial is asserted by the PowerShell gate, not this UI step.)
    - **✅ Green when:** in-tenant patient 200.
    - **Needs:** `uat-dlp-a04`.

33. **`uat-dlp-i02` — Portal visibility thread: the patient sees their own chart; unauth blocked**
    - **Does:** GET `/api/portal/me` with the portal token; GET `/api/portal/me` with a `"none"` token.
    - **🖥️ On screen:** `/portal/me` 200 with relationships containing the patientId; the unauth call returns **401** (correct); assertion `"patient sees own chart; unauth blocked 401"`.
    - **✅ Green when:** relationships find the patientId and unauth 401.
    - **Needs:** `uat-dlp-a05`.

34. **`uat-dlp-i03` — Honesty probe: a forced write failure SURFACES as an error (never a silent skip)**
    - **Does:** POST `/api/patients` with an invalid gender ("XX") to force a constraint violation.
    - **🖥️ On screen:** **HTTP ≥ 400** (non-2xx) — here the error is the **expected, correct** result; assertion `"forced constraint violation surfaced as HTTP {status} (not silently skipped)"`.
    - **✅ Green when:** the POST is non-2xx (error surfaces, not silently skipped).
    - **Needs:** `uat-dlp-a04`.

35. **`uat-dlp-i04` — No-duplicate guarantee: exactly one patient/claim/encounter for the run-id**
    - **Does:** POST `/api/staging/clear-dlp` with the runId (dryRun implicit); inspects `tables.patients/claims/encounters` counts.
    - **🖥️ On screen:** HTTP 200 returning `patientsMatched === 1`, claims ≤ 1, encounters ≤ 1; assertion `"exactly 1 patient / {claims} claim / {encounters} encounter for the run-id"`.
    - **✅ Green when:** patientsMatched === 1, claims ≤ 1, encounters ≤ 1.
    - **Needs:** all prior phases (full journey run).

### Phase H — Alternate-path branches

36. **`uat-dlp-h01` — Denial → worklist → appeal draft → submission**
    - **Does:** creates a branch encounter; signs + approves to a claim; POSTs an 835 denial (CO-50); checks the denials worklist; POSTs an appeal.
    - **🖥️ On screen:** the denial 835 200; denials GET 200 includes the branch claimId; appeal POST 201 returning `id` (appealId); assertion `"claim {claimNumber} denied (CO-50) -> worklist -> appeal {appealId} submitted"`.
    - **✅ Green when:** denial found on the worklist (claim_id matches) and appealId returned 201.
    - **Needs:** `uat-dlp-a04`+ (patientId, providerId, practiceId).

37. **`uat-dlp-h02` — Eligibility failure caught up front (INACTIVE coverage surfaces)**
    - **Does:** POST `/api/eligibility/check` with coverageActive false, status inactive.
    - **🖥️ On screen:** HTTP 200 whose JSON matches `/inactive|not_active|"coverageActive":false/`; assertion `"INACTIVE coverage surfaced at the eligibility check (not a downstream denial)"`.
    - **✅ Green when:** the JSON matches the coverage-inactive pattern.
    - **Needs:** `uat-dlp-b01`.

38. **`uat-dlp-h03` — No-show → reschedule → recovery (status + rebook carry the same patient)**
    - **Does:** POST a new appointment; PUT status `no_show`; POST a rebook for the same patientId.
    - **🖥️ On screen:** appt created 201; no_show PUT 200; rebook POST 201; assertion `"status flipped no_show; rebooked same patient"`.
    - **✅ Green when:** both appointments created for the same patientId.
    - **Needs:** `uat-dlp-a04`.

39. **`uat-dlp-h04` — Secondary insurance (COB): a secondary policy is captured for the thread patient**
    - **Does:** POST `/api/patient-insurances` (priority secondary, planType medigap); GET `/api/patient-insurances?patientId={patientId}`.
    - **🖥️ On screen:** HTTP 201; GET 200 includes a row with priority matching `/2|secondary/i`; assertion `"secondary (COB) policy captured for the thread patient"`.
    - **✅ Green when:** secondary policy 201 and found on read-back.
    - **Needs:** `uat-dlp-a04`.

40. **`uat-dlp-h05` — A/R aging → automated follow-up surface (aged claim status inquiry)**
    - **Does:** GET `/api/workflow/claim-review?practiceId={practiceId}` or `/api/claims?...&status=submitted`.
    - **🖥️ On screen:** HTTP 200; assertion `"A/R follow-up/claim-review surface reachable (auto-inquiry lane present)"`.
    - **✅ Green when:** the A/R surface is reachable (either endpoint 200).
    - **Needs:** `uat-dlp-e01`+ (claim exists).

41. **`uat-dlp-h06` — Refill request loop (post-visit pharmacy refill → triage queue)**
    - **Does:** GET `/api/erx/prescriptions?practiceId={practiceId}` (refill surface reachable).
    - **🖥️ On screen:** HTTP 200; assertion `"eRx/refill surface reachable (triage queue lane present)"`.
    - **✅ Green when:** the eRx prescriptions surface returns 200.
    - **Needs:** `uat-dlp-a04` (practiceId context).

### Phase G teardown (runs LAST)

42. **`uat-dlp-g04` — Thread cleanup: ClearDLP teardown removes the run; fresh dryRun returns zero (repeatable)**
    - **Does:** POST `/api/staging/clear-dlp` (dryRun:false, confirm:true, runId); a dryRun GET to verify zero; GET `/api/patients/{patientId}` to confirm the patient is gone.
    - **🖥️ On screen:** delete 200 returning `totalRows`; the fresh dryRun GET 200 returns `patientsMatched = 0`, `totalRows = 0`; the patient GET returns **404 / not-ok** (correct — it's deleted); assertion `"FULL SPINE complete + self-cleaned: removed {totalRows} rows; fresh dryRun=0; thread patient gone"`.
    - **✅ Green when:** delete 200, fresh dryRun counts === 0, thread patient unreadable.
    - **Needs:** all prior phases (end of journey).

---

## Journey 2 — DLP2 ("Cardia Hartwell") — 23 steps

### Reset & chain start

1. **`uat-dlp2-reset` — DLP2-RESET: clear all DLP test data (surgical)**
   - **Does:** POST `/api/staging/clear-dlp` with `all:true`.
   - **🖥️ On screen:** HTTP 200; assertion `"ClearDLP all=true removed {totalRows} row(s); DLP2 ledger cleared"`.
   - **✅ Green when:** response ok and the DLP2 ledger resets.
   - **Needs:** none (manual reset).

2. **`uat-dlp2-00` — Chain start: fresh slate + seed cardiac-thread ledger**
   - **Does:** POST `/api/staging/clear-dlp` (confirm); seeds ledger with runId, email, practiceId, providerId.
   - **🖥️ On screen:** HTTP 200 (or 404 SKIPPED if not deployed); assertion `"fresh slate (runId={runId}); cardiac-thread ledger seeded ({email})"`.
   - **✅ Green when:** ledger populated.
   - **Needs:** `uat-dlp2-reset`.

### Registration & scheduling

3. **`uat-dlp2-01` — Registration: portal self-registration + email confirmation**
   - **Does:** POST `/api/portal/auth/register` (Cardia Hartwell, DOB 1962-03-11, history "Coronary artery disease; hyperlipidemia"); POST `/api/portal/auth/confirm-email`; checks pre-review login is gated.
   - **🖥️ On screen:** register 201 returning verificationCode + portalUserId; confirm 200; the login attempt is **403 / gated** (correct); assertion `"portalUser {id} registered + email-confirmed; pre-review login gated {status}"`.
   - **✅ Green when:** portalUserId set, confirm 200, login gated.
   - **Needs:** `uat-dlp2-00`.

4. **`uat-dlp2-02` — Registration review + scheduling: staff creates chart + books the cardiology visit**
   - **Does:** PUT `/api/admin/portal-users/{portalUserId}/create-patient`; POST `/api/appointments` (cardiology, 2026-09-15 14:00).
   - **🖥️ On screen:** PUT 200 returning patientId; appt POST 201 returning appointmentId (firstApptId); assertion `"chart {patientId} created from review; cardiology appt {firstApptId} booked"`.
   - **✅ Green when:** patientId and appointmentId returned.
   - **Needs:** `uat-dlp2-01`.

5. **`uat-dlp2-03` — No-show + reschedule: first appt no_show, rebooked**
   - **Does:** PUT `/api/appointments/{firstApptId}` (status no_show); POST a rebook (2026-09-22 14:00).
   - **🖥️ On screen:** PUT 200; POST 201 returning the rebooked appointmentId; assertion `"appt {firstApptId} flipped no_show; rebooked {appointmentId} (2026-09-22)"`.
   - **✅ Green when:** first appt no_show and rebooked appt created.
   - **Needs:** `uat-dlp2-02`.

6. **`uat-dlp2-04` — Patient show: arrives for the rescheduled visit (checked in)**
   - **Does:** PUT `/api/appointments/{appointmentId}` (status checked_in); verifies a visit-started state.
   - **🖥️ On screen:** PUT 200; calendar GET 200 shows status in [checked_in, in_progress, rooming, ready_for_provider, roomed, arrived]; assertion `"patient arrived for the rescheduled visit (status={apStatus})"`.
   - **✅ Green when:** status is in the visit-started set.
   - **Needs:** `uat-dlp2-03`.

### Eligibility & encounter

7. **`uat-dlp2-05` — Portal check-in: portal pre-check-in submitted + encounter created**
   - **Does:** portal login (if possible); POST `/api/portal/check-in`; POST `/api/encounters`.
   - **🖥️ On screen:** login 200 if staff review passed; check-in 200; encounter POST 201 returning encounterId; assertion `"portal pre-check-in submitted{token?'':' (login gated - skipped submit)'}; encounter {encounterId} created"`.
   - **✅ Green when:** encounter 201 (and check-in posted if a portal token is available).
   - **Needs:** `uat-dlp2-04`.

8. **`uat-dlp2-06` — Eligibility with co-pay: primary insurance + mock eligibility ACTIVE + copay captured**
   - **Does:** POST `/api/patient-insurances` (primary, PPO); POST `/api/eligibility/check` (copay 40.00, coverageActive true).
   - **🖥️ On screen:** insurance 201; eligibility 200 returning eligibilityCheckId; assertion `"primary insurance {insuranceId}; eligibility ACTIVE; copay $40.00 captured"`.
   - **✅ Green when:** insuranceId and eligibilityCheckId returned.
   - **Needs:** `uat-dlp2-02` (patientId).

9. **`uat-dlp2-07` — Co-pay collection: TOS patient payment recorded**
   - **Does:** POST `/api/patient-payments` (amount 40.00).
   - **🖥️ On screen:** HTTP 201 returning copayPaymentId; assertion `"copay $40.00 collected -> payment {copayPaymentId}"`.
   - **✅ Green when:** copayPaymentId returned 201.
   - **Needs:** `uat-dlp2-06`.

### Clinical visit

10. **`uat-dlp2-08` — Heart-condition visit: cardiac vitals + problems + EKG/troponin orders + meds**
    - **Does:** POST vitals (HR 92, BP 152/94); POST problem (I25.10); POST an EKG order; POST a troponin order; POST a result + acknowledge.
    - **🖥️ On screen:** vitals 200; problem 201; EKG 201; troponin 201; result 201; acknowledge 200; assertion `"cardiac vitals + CAD problem (I25.10); EKG {ekgOrderId} + troponin {tropOrderId} ordered; troponin resulted/ack'd"`.
    - **✅ Green when:** all create 201 and the result is acknowledged.
    - **Needs:** `uat-dlp2-05` (encounterId).

11. **`uat-dlp2-08b` — eRx processing: cardiac prescription transmitted; controlled-substance EPCS gate**
    - **Does:** POST controlled (oxycodone — expects block); GET pharmacies; POST non-controlled (metoprolol).
    - **🖥️ On screen:** controlled → non-2xx (correct DEA gate); non-controlled → 201 returning rxId; assertion `"controlled-substance {epcs_status} (DEA gate); cardiac Rx {rxId} (metoprolol) transmitted to pharmacy {pharmId}"`.
    - **✅ Green when:** controlled NOT in 200–299; non-controlled rxId returned (or pharmacy unavailable updates the note).
    - **Needs:** `uat-dlp2-02` (patientId).

### Claims & denial–appeal–overturn lifecycle

12. **`uat-dlp2-09` — Coding + charges: cardiac diagnoses + sign note → charge review → claim**
    - **Does:** POST diagnoses (I25.10 primary, R07.9 secondary); PUT note; POST sign; poll charge-review; POST approve.
    - **🖥️ On screen:** diagnoses 201; note 200; sign 200 returning chargeReviewId; poll GET 200 finds it; approve 200 returning claimId + claimNumber; assertion `"cardiac dx coded (I25.10 primary + R07.9); claim {claimNumber} ({claimId}) created"`.
    - **✅ Green when:** chargeReviewId, claimId, claimNumber all returned.
    - **Needs:** `uat-dlp2-08` (encounterId).

13. **`uat-dlp2-10` — Mock clearinghouse: 837 submitted; TA1 + clean 999 acks accepted**
    - **Does:** POST `/api/edi` (claimIds); POST TA1; POST 999.
    - **🖥️ On screen:** EDI 200 returning batchId + controlNumber; TA1 200; 999 200; assertion `"claim {claimNumber} -> 837 batch {ediFileId}; TA1 + clean 999 accepted"`.
    - **✅ Green when:** all 200; batchId + controlNumber returned.
    - **Needs:** `uat-dlp2-09`.

14. **`uat-dlp2-11` — Denial: payer denies the claim (CARC 50) → denial worklist**
    - **Does:** POST an 835 denial (CO-50); polls `/api/denials?practiceId={practiceId}`.
    - **🖥️ On screen:** ERA 200; denials GET 200 includes a row with claim_id === claimId; assertion `"claim {claimNumber} denied (CO-50) -> denial {denialId} on the worklist"`. (The denial here is the intended outcome of this step, not a failure.)
    - **✅ Green when:** denial found on the worklist and denialId extracted.
    - **Needs:** `uat-dlp2-10`.

15. **`uat-dlp2-12` — Denial response: appeal submitted → denial appealed; appeal in review**
    - **Does:** POST `/api/appeals` (denialId, status submitted); POST `/api/appeals/{appealId}/review`.
    - **🖥️ On screen:** appeal POST 201 returning appealId; review POST 200 returning status; assertion `"appeal {appealId} submitted (denial status={denStatus}); moved to review ({reviewStatus})"`.
    - **✅ Green when:** appealId 201 and review 200.
    - **Needs:** `uat-dlp2-11`.

16. **`uat-dlp2-13` — Denial approval: appeal overturned → denial resolved → claim re-adjudicated to paid**
    - **Does:** POST `/api/appeals/{appealId}/final`; PUT status overturned; POST `/api/denials/{denialId}/resolve`; POST an 835 payment (160.00); poll claim.
    - **🖥️ On screen:** all POST 200; claim GET 200 shows status in [paid, partial, partially_paid] or totalPaid includes "160"; assertion `"appeal {appealId} overturned + denial resolved; claim {claimNumber} re-adjudicated (status={status}, totalPaid={totalPaid})"`.
    - **✅ Green when:** claim transitioned to paid/partial and totalPaid reflects the ERA amount.
    - **Needs:** `uat-dlp2-12`.

### Follow-up cycle

17. **`uat-dlp2-15` — Follow-up scheduling: book the cardiology follow-up visit**
    - **Does:** POST `/api/appointments` (2026-12-15 14:00).
    - **🖥️ On screen:** HTTP 201 returning fuApptId; assertion `"cardiology follow-up {fuApptId} booked (2026-12-15)"`.
    - **✅ Green when:** fuApptId returned.
    - **Needs:** `uat-dlp2-02` (patientId).

18. **`uat-dlp2-16` — Follow-up check-in: patient arrives + follow-up encounter created**
    - **Does:** PUT `/api/appointments/{fuApptId}` (checked_in); POST `/api/encounters`.
    - **🖥️ On screen:** PUT 200; POST 201 returning fuEncounterId; assertion `"checked in; follow-up encounter {fuEncounterId} created"`.
    - **✅ Green when:** fuEncounterId returned.
    - **Needs:** `uat-dlp2-15`.

19. **`uat-dlp2-17` — Follow-up visit + coding: BP-recheck note + dx → charge review → claim**
    - **Does:** POST vitals; POST diagnosis I25.10; PUT note; POST sign; poll charge-review; POST approve.
    - **🖥️ On screen:** all 201/200; approve returns fuClaimId + fuClaimNumber; assertion `"follow-up claim {fuClaimNumber} ({fuClaimId}) created"`.
    - **✅ Green when:** fuClaimId and fuClaimNumber returned.
    - **Needs:** `uat-dlp2-16`.

20. **`uat-dlp2-18` — Follow-up claims processing: 837 + acks + paid 835 → follow-up claim paid**
    - **Does:** POST EDI; POST TA1 & 999; POST an 835 payment (120.00); poll claim.
    - **🖥️ On screen:** all 200; claim GET shows status paid/partial + totalPaid "120"; assertion `"follow-up claim {fuClaimNumber} -> 837 + acks + paid 835 (status={status}, totalPaid={totalPaid})"`.
    - **✅ Green when:** claim transitioned and totalPaid reflects the ERA amount.
    - **Needs:** `uat-dlp2-17`.

21. **`uat-dlp2-19` — Follow-up A/R review: initial + follow-up claims both resolved on the A/R surface**
    - **Does:** GET `/api/workflow/claim-review?practiceId={practiceId}` or `/api/claims`.
    - **🖥️ On screen:** HTTP 200; assertion `"A/R reachable; initial (overturned) claim {claimNumber} + follow-up claim {fuClaimNumber} (status={status}) both resolved"`.
    - **✅ Green when:** the A/R surface returns 200.
    - **Needs:** `uat-dlp2-18`.

### Teardown

22. **`uat-dlp2-teardown` — ClearDLP removes the run; fresh dryRun = 0**
    - **Does:** POST `/api/staging/clear-dlp` (dryRun:false, confirm:true, runId); verifies a fresh dryRun = 0.
    - **🖥️ On screen:** delete 200 returning totalRows; fresh dryRun 200 returns `patientsMatched:0`, `totalRows:0`; assertion `"DLP2 self-cleaned: removed {totalRows} rows; fresh dryRun=0"`.
    - **✅ Green when:** delete 200 and fresh dryRun counts === 0.
    - **Needs:** all prior DLP2 phases.

23. **(Implicit final assertion) — both claims off the worklist**
    - **Does:** the chain's closing assertion (not a separately runnable scenario) — confirms both the initial and follow-up claims are off the denial worklist and in a resolved state. *(assertion-level — the source documents this as an implicit final check rather than a discrete on-screen scenario.)*
    - **🖥️ On screen:** *(assertion-level)* no distinct UI step; the resolved state is what step 21's A/R review and step 16's overturn already showed.
    - **✅ Green when:** both claims resolved / off the worklist.
    - **Needs:** `uat-dlp2-19`.

---

## Journey 3 — DLP3 ("Sandra Coverdale") — 25 steps

### Reset & chain start

1. **`uat-dlp3-reset` — DLP3-RESET: clear all DLP test data (surgical)**
   - **Does:** POST `/api/staging/clear-dlp` with `all:true`.
   - **🖥️ On screen:** HTTP 200; assertion `"ClearDLP all=true removed {totalRows} row(s); DLP3 ledger cleared"`.
   - **✅ Green when:** response ok and the DLP3 ledger resets.
   - **Needs:** none.

2. **`uat-dlp3-00` — Chain start: fresh slate + seed COB cardiac-thread ledger**
   - **Does:** POST `/api/staging/clear-dlp` (confirm); seeds the ledger.
   - **🖥️ On screen:** HTTP 200 (or 404 SKIPPED); assertion `"fresh slate (runId={runId}); COB cardiac-thread ledger seeded ({email})"`.
   - **✅ Green when:** ledger populated.
   - **Needs:** `uat-dlp3-reset`.

### Registration, eligibility & coverage (PRIMARY + SECONDARY)

3. **`uat-dlp3-01` — Registration: portal self-registration + email confirmation**
   - **Does:** POST `/api/portal/auth/register` (Sandra Coverdale, DOB 1958-07-22, history includes "Medicare + Medigap"); confirm-email; checks login gated.
   - **🖥️ On screen:** register 201; confirm 200; the login attempt is **gated** (correct); assertion `"portalUser {id} registered + email-confirmed; pre-review login gated {status}"`.
   - **✅ Green when:** portalUserId set, confirm 200, login gated.
   - **Needs:** `uat-dlp3-00`.

4. **`uat-dlp3-02` — Registration review + scheduling: staff creates chart + books the cardiology visit**
   - **Does:** PUT `/api/admin/portal-users/{portalUserId}/create-patient`; POST a cardiology appointment.
   - **🖥️ On screen:** PUT 200; appt POST 201; assertion `"chart {patientId} created from review; cardiology appt {firstApptId} booked"`.
   - **✅ Green when:** patientId and firstApptId returned.
   - **Needs:** `uat-dlp3-01`.

5. **`uat-dlp3-03` — No-show + reschedule: first appt no_show, rebooked**
   - **Does:** PUT status no_show; POST a rebook.
   - **🖥️ On screen:** PUT 200; POST 201; assertion `"appt {firstApptId} flipped no_show; rebooked {appointmentId} (2026-09-22)"`.
   - **✅ Green when:** both status changes applied.
   - **Needs:** `uat-dlp3-02`.

6. **`uat-dlp3-04` — Patient show: arrives for the rescheduled visit (checked in)**
   - **Does:** PUT appointment status checked_in; verifies a visit-started state.
   - **🖥️ On screen:** PUT 200; GET 200 shows status in the allowed visit-started set; assertion `"patient arrived for the rescheduled visit (status={apStatus})"`.
   - **✅ Green when:** status is in the visit-started set.
   - **Needs:** `uat-dlp3-03`.

7. **`uat-dlp3-05` — Portal check-in: portal pre-check-in submitted + encounter created**
   - **Does:** login; POST check-in; POST encounter.
   - **🖥️ On screen:** check-in 200; encounter 201 returning encounterId; assertion `"portal pre-check-in submitted{token?'':' (login gated - skipped)'}; encounter {encounterId} created"`.
   - **✅ Green when:** encounter 201.
   - **Needs:** `uat-dlp3-04`.

8. **`uat-dlp3-06` — Eligibility with PRIMARY + SECONDARY insurance: both policies captured + copay (COB KEY STEP)**
   - **Does:** POST primary insurance; POST secondary insurance (priority secondary, planType medigap); POST eligibility check (copay 40.00, coverageActive true).
   - **🖥️ On screen:** primary 201; secondary 201; eligibility 200; assertion `"primary {insuranceId} + secondary {secondaryInsuranceId} (COB) captured; eligibility ACTIVE; copay $40.00"`.
   - **✅ Green when:** both insuranceId and secondaryInsuranceId returned and eligibility 200.
   - **Needs:** `uat-dlp3-02` (patientId). **KEY COB step — sets up the secondary payer.**

9. **`uat-dlp3-07` — Co-pay collection: TOS patient payment recorded**
   - **Does:** POST patient-payment (amount = copay).
   - **🖥️ On screen:** HTTP 201 returning copayPaymentId; assertion `"copay $40.00 collected -> payment {copayPaymentId}"`.
   - **✅ Green when:** copayPaymentId returned.
   - **Needs:** `uat-dlp3-06`.

### Clinical visit & orders

10. **`uat-dlp3-08` — Heart-condition visit: cardiac vitals + problems + EKG/troponin orders**
    - **Does:** POST vitals (HR 92, BP 152/94); POST cardiac problem (I25.10); POST EKG/troponin orders; POST troponin result + acknowledge.
    - **🖥️ On screen:** all 201/200; assertion `"cardiac vitals + CAD problem (I25.10); EKG {ekgOrderId} + troponin {tropOrderId} ordered; troponin resulted/ack'd"`.
    - **✅ Green when:** all orders created and the result acknowledged.
    - **Needs:** `uat-dlp3-05` (encounterId).

11. **`uat-dlp3-08b` — eRx processing: cardiac prescription transmitted; controlled-substance EPCS gate**
    - **Does:** POST controlled (expects non-2xx); GET pharmacies; POST non-controlled (metoprolol).
    - **🖥️ On screen:** controlled → non-2xx (correct DEA gate); non-controlled → 201; assertion `"controlled-substance {epcs} (DEA gate); cardiac Rx {rxId} (metoprolol) transmitted to pharmacy {pharmId}"`.
    - **✅ Green when:** controlled blocked and non-controlled transmitted.
    - **Needs:** `uat-dlp3-02` (patientId).

### Claims, denial & appeal-overturn

12. **`uat-dlp3-09` — Coding + charges: cardiac diagnoses + sign note → charge review → claim**
    - **Does:** POST diagnoses (I25.10 primary, R07.9); PUT note; POST sign; poll charge-review; POST approve.
    - **🖥️ On screen:** all 201/200; approve returns claimId + claimNumber; assertion `"cardiac dx coded (I25.10 primary + R07.9); claim {claimNumber} ({claimId}) created"`.
    - **✅ Green when:** claimId and claimNumber returned.
    - **Needs:** `uat-dlp3-08`.

13. **`uat-dlp3-10` — Mock clearinghouse: 837 submitted; TA1 + clean 999 acks accepted**
    - **Does:** POST EDI; POST TA1/999.
    - **🖥️ On screen:** all 200; assertion `"claim {claimNumber} -> 837 batch {ediFileId}; TA1 + clean 999 accepted"`.
    - **✅ Green when:** batchId + controlNumber returned.
    - **Needs:** `uat-dlp3-09`.

14. **`uat-dlp3-11` — Denial: payer denies the claim (CARC 50) → denial worklist**
    - **Does:** POST an 835 denial; polls `/api/denials`.
    - **🖥️ On screen:** ERA 200; denials 200 includes the row; assertion `"claim {claimNumber} denied (CO-50) -> denial {denialId} on the worklist"`. (Denial is the intended outcome of this step.)
    - **✅ Green when:** denial found and denialId extracted.
    - **Needs:** `uat-dlp3-10`.

15. **`uat-dlp3-12` — Denial response: appeal submitted → denial appealed; appeal in review**
    - **Does:** POST appeal; POST `/api/appeals/{appealId}/review`.
    - **🖥️ On screen:** appeal POST 201; review 200; assertion `"appeal {appealId} submitted + moved to review ({status})"`.
    - **✅ Green when:** appealId returned and review 200.
    - **Needs:** `uat-dlp3-11`.

16. **`uat-dlp3-13` — Denial approval: appeal overturned → denial resolved → claim re-adjudicated to paid**
    - **Does:** POST final; PUT status overturned; POST denial resolve; POST an 835 payment (160.00); poll claim.
    - **🖥️ On screen:** all 200/201; claim GET shows status paid/partial + totalPaid "160"; assertion `"appeal {appealId} overturned + denial resolved; primary claim {claimNumber} paid (status={status}, totalPaid={totalPaid}); patient-resp $40 -> secondary"`.
    - **✅ Green when:** claim transitioned and totalPaid reflects the ERA amount.
    - **Needs:** `uat-dlp3-12`.

### COB (secondary billing) — unique to DLP3

17. **`uat-dlp3-cob1` — Secondary billing: secondary (COB) claim present for the primary (KEY STEP)**
    - **Does:** GET `/api/claims?practiceId={practiceId}` to find the "-S" / auto-created COB claim (linked via original_claim_id); if absent, POST `/api/secondary-billing` (primaryClaimId, secondaryPayerId).
    - **🖥️ On screen:** GET 200 finds a secondary claim whose claimNumber contains "-S" (or secondary-billing returns 200/201); assertion `"secondary claim {secondaryClaimNumber} ({secondaryClaimId}) present for primary {claimNumber} (priority 2, COB)"`.
    - **✅ Green when:** secondaryClaimId found or created and secondaryClaimNumber persists.
    - **Needs:** `uat-dlp3-13` (primary paid w/ patient responsibility) + `uat-dlp3-06` (secondary insurance). **KEY COB step.**

18. **`uat-dlp3-cob2` — Secondary billing: submit + pay the secondary claim (patient-responsibility billed to COB) (KEY STEP)**
    - **Does:** POST EDI with secondaryClaimId; POST TA1/999; POST an 835 payment (40.00 = patient responsibility); poll the secondary claim.
    - **🖥️ On screen:** EDI 200; 835 200; secondary claim GET shows status paid/partial + totalPaid "40"; assertion `"secondary claim {secondaryClaimNumber} submitted + 835 posted (status={status}, totalPaid={totalPaid}); $40 patient-responsibility billed to the secondary payer"`.
    - **✅ Green when:** secondary claim submitted and status transitioned to paid with $40 totalPaid.
    - **Needs:** `uat-dlp3-cob1`. **KEY — patient responsibility flows to the secondary payer.**

### A/R review (primary + secondary)

19. **`uat-dlp3-14` — A/R review: primary + secondary (COB) claims reachable on the A/R surface**
    - **Does:** GET `/api/workflow/claim-review` or `/api/claims`; GET `/api/claims/{claimId}`.
    - **🖥️ On screen:** A/R 200; claim GET 200 shows status; assertion `"A/R reachable; primary {claimNumber} (status={status}) + secondary {secondaryClaimNumber} resolved"`.
    - **✅ Green when:** the A/R surface returns 200.
    - **Needs:** `uat-dlp3-cob2`.

### Follow-up cycle

20. **`uat-dlp3-15` — Follow-up scheduling: book the cardiology follow-up visit**
    - **Does:** POST `/api/appointments` (2026-12-15 14:00).
    - **🖥️ On screen:** HTTP 201 returning fuApptId; assertion `"cardiology follow-up {fuApptId} booked (2026-12-15)"`.
    - **✅ Green when:** fuApptId returned.
    - **Needs:** `uat-dlp3-02` (patientId).

21. **`uat-dlp3-16` — Follow-up check-in: patient arrives + follow-up encounter created**
    - **Does:** PUT appointment status checked_in; POST encounter.
    - **🖥️ On screen:** PUT 200; POST 201 returning fuEncounterId; assertion `"checked in; follow-up encounter {fuEncounterId} created"`.
    - **✅ Green when:** fuEncounterId returned.
    - **Needs:** `uat-dlp3-15`.

22. **`uat-dlp3-17` — Follow-up visit + coding: BP-recheck note + dx → charge review → claim**
    - **Does:** POST vitals; POST diagnosis I25.10; PUT note; POST sign; poll charge-review; POST approve.
    - **🖥️ On screen:** all 201/200; approve returns fuClaimId + fuClaimNumber; assertion `"follow-up claim {fuClaimNumber} ({fuClaimId}) created"`.
    - **✅ Green when:** fuClaimId and fuClaimNumber returned.
    - **Needs:** `uat-dlp3-16`.

23. **`uat-dlp3-18` — Follow-up claims processing: 837 + acks + paid 835 → follow-up claim paid**
    - **Does:** POST EDI; POST TA1/999; POST an 835 payment (120.00); poll status.
    - **🖥️ On screen:** all 200; claim GET shows status paid + totalPaid "120"; assertion `"follow-up claim {fuClaimNumber} -> 837 + acks + paid 835 (status={status}, totalPaid={totalPaid})"`.
    - **✅ Green when:** claim transitioned and totalPaid reflects the ERA amount.
    - **Needs:** `uat-dlp3-17`.

24. **`uat-dlp3-19` — Follow-up A/R review: primary + secondary + follow-up all resolved**
    - **Does:** GET the A/R surface; GET the follow-up claim.
    - **🖥️ On screen:** A/R 200; claim GET shows status; assertion `"A/R reachable; primary {claimNumber} + secondary {secondaryClaimNumber} + follow-up {fuClaimNumber} (status={status}) all resolved"`.
    - **✅ Green when:** the A/R surface returns 200.
    - **Needs:** `uat-dlp3-18`.

### Teardown

25. **`uat-dlp3-teardown` — ClearDLP removes the run; fresh dryRun = 0**
    - **Does:** POST `/api/staging/clear-dlp` (dryRun:false, confirm:true, runId); verifies a fresh dryRun = 0.
    - **🖥️ On screen:** delete 200 returning totalRows; fresh dryRun 200 returns `patientsMatched:0`, `totalRows:0`; assertion `"DLP3 self-cleaned: removed {totalRows} rows; fresh dryRun=0"`.
    - **✅ Green when:** delete 200 and fresh dryRun counts === 0.
    - **Needs:** all prior DLP3 phases.

---

## See also

- [PracticeForceOneWorkflowProof.md](<PracticeForceOneWorkflowProof.md>) — §7 dashboard + kanban witness (the generic walkthrough this page expands)
- [PracticeForceOneDashboardOperatorGuide.md](<PracticeForceOneDashboardOperatorGuide.md>) — operator's view of the same data
- [PracticeForceOneMR5ScenariosInventory.md](<PracticeForceOneMR5ScenariosInventory.md>) — the full scenario inventory
- [runbooks/RB-553-run-dlp-chain.md](<runbooks/RB-553-run-dlp-chain.md>) — how to run a full DLP chain
- [runbooks/RB-554-uat-dlp-artifacts-report.md](<runbooks/RB-554-uat-dlp-artifacts-report.md>) — artifacts/evidence report after a run

---

*Authored 2026-06-16 by AgentDashboard from the in-app scenario definitions (`ui/public/uat-tests.js`). Step responses reflect the scenario assertions. Certified counts (DLP 42/42, DLP2 23/23, DLP3 25/25) are per builds 1593-1598; re-run the chain to re-certify against the current build. Note: the scenario source has since expanded past these counts (see the Drift note near the top).*

---

## Review Epilog - 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: NEEDS FOUNDER REVIEW.

- Classified as reference (a per-step UAT inventory of the DLP/DLP2/DLP3 day-in-the-life journeys). Verified the scenario source path (`jac2024/app/com/claimsprocessing/ui/public/uat-tests.js`), the certified-counts caveat (honest historical reading, not live), and the companion/See-also links (all already use relative `[Page](<Page.md>)` form - no `[[wikilinks]]` to fix).
- Verified that the per-step blocks for the documented DLP 42 / DLP2 23 / DLP3 25 spine still match the scenario ids and assertion text in the live source.
- Found drift: the live scenario file has GROWN beyond the documented step counts (DLP v2 added per-kanban-lane steps - DLP `b03c/b04x/c00/c01a-d/b05/d04b/d06b/d07a/e00b/h07/h08`, DLP2 `14/20/21`, DLP3 `20/21`; source now ~54 DLP + ~24 DLP2 + ~26 DLP3 runnable steps). Added a dated Drift note near the top and a pointer in the footer rather than re-documenting every new step in place.
- FLAG for founder: this page is now a partial inventory. If it should be the authoritative current step-by-step, it needs new per-step blocks authored for the v2 kanban-lane steps (b03c, b04x, c00, c01a-d, b05, d04b, d06b, d07a, e00b, h07, h08, dlp2-14/20/21, dlp3-20/21) and a re-certified pass count against the current build. I did not fabricate counts for the new steps.
