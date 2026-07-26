# DLP — "Day in the Life of a Patient" Journey Suite

**Last updated:** 2026-07-26 · **Owner:** AgentDLP1 (MR5 Pillar S) · **DLP8 owner:** AgentUI

**What it is:** a family of end-to-end, **chained** behavioral journeys that each follow ONE synthetic patient's data through the entire practice + revenue cycle — portal registration → staff review → chart → visit → clinical documentation → coding → claim → clearinghouse → remittance → patient balance → A/R — with **every scenario consuming the artifacts the previous one produced**. The journeys prove the **seams between domains** (the handoffs), not just isolated endpoints, and double as the raw material for an illustrated operations manual.

There are **four journeys** today. DLP1–3 are self-cleaning, chained, and halt-on-break; **DLP8
(added 2026-07-26) deliberately is not self-cleaning** — see its section below:

| Journey | Patient persona | Adds on top of the base | Scenarios | Identity prefix |
|---|---|---|---|---|
| **DLP** (journey 1) | **Daye** (general patient) | the base spine: registration → clinical → claim → 837 → acks → remittance → patient balance + cross-cutting threads + branch variants | **42** | `dlp-…@test.practiceforceone.local` |
| **DLP2** | **Cardia** (cardiac) | a **heart-condition visit** (CAD / chest pain, EKG + troponin, cardiac meds), **eRx processing**, a full **denial → appeal → overturn → re-adjudication** branch, and a complete **follow-up visit** (scheduling → check-in → coding → claims → A/R) | **23** | `dlp-d2…@test.practiceforceone.local` |
| **DLP3** | **Sandra Coverdale** (cardiac + COB) | everything in DLP2 **plus secondary insurance + COB (coordination-of-benefits) billing** — a secondary policy is captured and the patient-responsibility balance is billed to the secondary payer on the auto-created `-S` claim | **25** | `dlp-d3…@test.practiceforceone.local` |

| **DLP8** | *(unnamed — `dlp8-<epoch>`)* | a **thin end-to-end spine** (19 steps, portal → claims) added 2026-07-26 on founder ask, focused on the **clinical documentation lifecycle** (draft → reload → sign → content-lock → amend → version lineage) and on **measuring the absence of the inference engine** every run | **19** | `dlp8_…@test.practiceforceone.local` |

> **Why distinct patients?** Each journey seeds a *different* persona so the persisted data can be reviewed side-by-side after a run (Daye / Cardia / Sandra each carry their own full data trail: portal user, chart, encounters, eRx, claims, denials/appeals, COB secondaries, A/R).

### DLP8 — added 2026-07-26 (AgentUI)

`bin/dlp8-verify.mjs` · evidence in `bin/dlp8-results/` · run: `node bin/dlp8-verify.mjs [baseUrl]`

Two deliberate departures from the DLP1–3 contract, both founder-directed:

1. **It is NOT self-cleaning.** *"When the DLP is finished, leave the evidence in tact."* There is no
   teardown — every fixture (portal user, chart, appointment, encounter, document, claim) is left in
   place and the identities are printed at the end so a run can be inspected afterwards.
2. **It asserts an ABSENCE.** Step 8 expects the documentation-inference engine to be missing and
   reports it as a `GAP`, not a failure — so the distance between the
   [North Star](PracticeForceOneNorthStar) and the platform is *measured* on every run instead of
   assumed.

**Result on live build 1974 (2026-07-26): 13 passed, 5 failed, 1 gap** — but the headline number
misleads in both directions, so the honest reading is recorded here:

| Step | Reality |
|---|---|
| 4 — answers persisted to chart | **False failure — bug in the test.** The API returns snake_case (`first_name`, `preferred_language`); the assertion used camelCase. `race`/`ethnicity` matched only because they are single words, which is exactly why it scored 2/7 and not 0/7. The merge works. |
| 6 — patient self-books a slot | **Real defect.** 1000 openings offered, booking returns HTTP 400. AgentUI lane. |
| 7 · 16 · 17 — encounter, claim, claim-retrieval | **Cascades, never exercised.** Fixture line shows `appt=` and `encounter=` empty — step 6 produced no appointment, so these three never ran. HTTP 0 on 17 is a malformed URL from an empty claim id. |
| 18 — tenant isolation | **False PASS.** It reports "cross-practice read HTTP 200" *as passing*. Without a second-org token the step cannot fail, and a step that cannot fail is not a test. Should be `GAP`. The underlying question — can one practice read another's clinical document? — is **open**. |
| 14 — version lineage | Passes, but reports "33 versions" for a document created seconds earlier — almost certainly counting chart-wide versions rather than this document's lineage. **Passing for the wrong reason.** |

So: **one real defect, one test bug, three steps that never ran, one false pass.** The portal→claims
chain is not proven broken — it is *unproven*, which is worse, because fixing step 6 may reveal
three more failures behind it.

**What DLP8 does prove solidly today:** the clinical documentation lifecycle (steps 9–14 — draft →
reload → sign → HTTP 409 on post-signature edit → amendment as version 2 → lineage retrievable) and
that the inference engine does not exist (step 8).

---

## Two ways to run a journey

The journeys exist on **two execution surfaces** that mirror the same chain logic:

1. **In-app Testing Console** (the web app) — `ui/public/uat-tests.js`, reachable in `staging.html` via the **Testing** section. Filter by **"DLP Journey" / "DLP2 Journey" / "DLP3 Journey"**, select-all, **Run** → each scenario drives a controlled browser window to its relevant `/ui/` page and captures a screenshot. This is the surface the founder reviews; it produces the visible browser + screenshots.
2. **PowerShell characterization journey** (the deploy gate) — `bin/uat-characterize.ps1` **`journey`** domain. This is the **source of truth** the pre-deploy gate runs from the command line against the deployed app's real HTTP APIs (DLP journey 1 only; DLP2/DLP3 are in-app).

Both surfaces:
- **Self-clean** via **ClearDLP** at chain start (no full restage) — safe to run all day on the shared instance.
- **Chain** scenarios in order, sharing an in-memory **ledger** (`portalUserId → patientId → insuranceId → appointmentId → encounterId → orderId → resultId → noteId → chargeReviewId → claimId → ediFileId → eraBatchId → secondaryClaimId …`). No scenario re-seeds what an upstream one produced.
- **Halt-on-break:** if a scenario fails, the chain stops and downstream scenarios report **`SKIPPED-UPSTREAM`** (not a false failure).
- **Mock external legs** through the sanctioned mock lane (mock clearinghouse 999/277/835, mock eligibility, mock pharmacy) — no real external dependencies.

---

## Journey 1 — DLP (patient: **Daye**) — 42 scenarios

| Phase | Scenarios | What it proves |
|---|---|---|
| **Framework** | RESET, S00, A00 | DLP-RESET (manual surgical clear) · DLP-S00 ClearDLP guard (refusals, dryRun, confirm, control-patient intact, idempotent) · DLP-A00 chain start (fresh slate + baseline-0 + seed ledger) |
| **A — Registration & Onboarding** | A01–A06 | A01 portal self-registration (inline code; login refused pre-confirm) · A02 email confirm; login still gated 403 `ACCOUNT_PENDING_REVIEW` · A03 registration surfaces on the staff review queue · A04 staff review → create patient + chart link (duplicate idempotent) · A05 portal access live (login 200 + `/portal/me` resolves chart) · A06 intake meds land in chart + pre-check-in submitted & staff-visible |
| **B — Coverage & Scheduling** | B01–B04 | B01 primary insurance captured (member/group round-trip) · B02 eligibility (mock) ACTIVE + copay captured/persisted · B03 validated appointment booking (temporal validation; patient sees it) · B04 reschedule round-trip |
| **C — Visit Day, Front Desk** | C01–C02 | C01 check-in → encounter created · **C02 copay at time of service recorded via the patient-payment API** (carried for G02 net math) |
| **D — Clinical** | D01–D07 | D01 rooming + vitals (out-of-range probe then valid persist) · D02 problems/allergies/med-reconciliation (A06 intake med reconciled) · D03 CPOE lab order · D04 result return → acknowledge · D05 eRx (controlled-substance **EPCS block** 409; non-controlled best-effort) · D06 diagnoses coded (ICD-10; junk-code auto-detect) · **D07 documentation + sign → charge-review handoff** (the clinical→billing keystone; note immutable) |
| **E — Coding & Claim** | E01–E03 | E01 charge review → billable claim · E02 server-authoritative scrub (bogus claim isolated) · E03 claim submission (837 batch generated) |
| **F — Clearinghouse & Payer (mock lane)** | F01–F03 | F01 TA1 + clean 999 acks; **rejected-999 clone routes to the exception queue** · F02 276/277 status cycle (history accumulates) · F03 835/ERA remittance posts a payment to THIS claim |
| **G — Payment Closure** | G01–G03 | G01 ERA posting exact-money + idempotent re-post (same TRN → 409; no orphan batch) · **G02 patient balance → statement → patient-responsibility cleared via recorded payment** · G03 journey audit-trail completeness |
| **I — Cross-cutting threads** | I01–I04 | I01 tenant isolation (org-B negative probe runs in the PowerShell gate) · I02 portal visibility (patient sees own chart; unauth blocked) · **I03 honesty probe** (a forced write failure SURFACES as an error, never a silent skip — the J9 contract inside the journey) · I04 no-duplicate guarantee (exactly one patient/claim/encounter per run-id) |
| **H — Branch variants** | H01–H06 | H01 denial → worklist → appeal draft → submission · H02 eligibility failure caught up front (INACTIVE coverage) · H03 no-show → reschedule → recovery · H04 secondary insurance (COB) captured · H05 A/R aging → automated follow-up surface · H06 refill request loop → triage queue |
| **Teardown** | G04 | DLP-G04 self-cleaning teardown: ClearDLP removes the run; a fresh dryRun returns zero (repeatable) |

---

## Journey 2 — DLP2 (patient: **Cardia**) — 23 scenarios

A cardiac day-in-the-life that extends the base with eRx, a denial/appeal branch, and a follow-up visit. In-app only.

| # | Scenario | What it proves |
|---|---|---|
| RESET | DLP2-RESET | surgical clear of all DLP test data |
| 00 | chain start | fresh slate + seed the cardiac-thread ledger |
| 01 | registration | portal self-registration + email confirmation |
| 02 | review + scheduling | staff creates the chart + books the cardiology visit |
| 03 | no-show + reschedule | first appt `no_show`, rebooked |
| 04 | patient show | arrives for the rescheduled visit (checked in) |
| 05 | portal check-in | portal pre-check-in submitted + encounter created |
| 06 | eligibility with copay | primary insurance + mock eligibility ACTIVE + copay captured |
| 07 | copay collection | TOS patient payment recorded |
| 08 | heart-condition visit | cardiac vitals + problems + EKG/troponin orders + meds |
| 08b | **eRx processing** | cardiac prescription transmitted; controlled-substance EPCS gate |
| 09 | coding + charges | cardiac diagnoses + sign note → charge review → claim |
| 10 | mock clearinghouse | 837 submitted; TA1 + clean 999 acks accepted |
| 11 | denial | payer denies the claim (CARC 50) → denial worklist |
| 12 | denial response | appeal submitted → denial appealed; appeal in review |
| 13 | denial approval | appeal overturned → denial resolved → **claim re-adjudicated to paid** |
| 14 | A/R review | the resolved claim is reachable on the A/R / claim-review surface |
| 15 | **follow-up scheduling** | book the cardiology follow-up visit |
| 16 | follow-up check-in | patient arrives + follow-up encounter created |
| 17 | follow-up visit + coding | BP-recheck note + dx → charge review → claim |
| 18 | follow-up claims processing | 837 + acks + paid 835 → follow-up claim paid |
| 19 | follow-up A/R review | initial + follow-up claims both resolved on the A/R surface |
| teardown | DLP2-teardown | ClearDLP removes the run; fresh dryRun = 0 |

---

## Journey 3 — DLP3 (patient: **Sandra Coverdale**) — 25 scenarios

Identical to DLP2 **plus secondary insurance + COB billing**. In-app only. The two extra `COB` scenarios slot in after the denial branch.

| # | Scenario | What it proves |
|---|---|---|
| RESET | DLP3-RESET | surgical clear of all DLP test data |
| 00 | chain start | fresh slate + seed the **COB** cardiac-thread ledger |
| 01–05 | registration → portal check-in | (same as DLP2: register, review+schedule, no-show+reschedule, show, portal check-in) |
| 06 | **eligibility PRIMARY + SECONDARY** | both policies captured + copay (the COB setup) |
| 07 | copay collection | TOS patient payment recorded |
| 08 | heart-condition visit | cardiac vitals + problems + EKG/troponin orders |
| 08b | eRx processing | cardiac prescription transmitted; controlled-substance EPCS gate |
| 09 | coding + charges | cardiac diagnoses + sign note → charge review → claim |
| 10 | mock clearinghouse | 837 submitted; TA1 + clean 999 acks accepted |
| 11 | denial | payer denies the claim (CARC 50) → denial worklist |
| 12 | denial response | appeal submitted → denial appealed; appeal in review |
| 13 | denial approval | appeal overturned → denial resolved → claim re-adjudicated to paid |
| **COB1** | **secondary billing** | the secondary (COB) claim is present for the primary (the system **auto-creates** the `-S` claim, priority 2, when the primary adjudicates with patient responsibility) |
| **COB2** | **secondary billing** | submit + pay the secondary claim (**patient-responsibility billed to the COB payer**) |
| 14 | A/R review | primary + secondary (COB) claims reachable on the A/R surface |
| 15 | follow-up scheduling | book the cardiology follow-up visit |
| 16 | follow-up check-in | patient arrives + follow-up encounter created |
| 17 | follow-up visit + coding | BP-recheck note + dx → charge review → claim |
| 18 | follow-up claims processing | 837 + acks + paid 835 → follow-up claim paid |
| 19 | follow-up A/R review | primary + secondary + follow-up all resolved |
| teardown | DLP3-teardown | ClearDLP removes the run; fresh dryRun = 0 |

---

## Chain mechanics

- **ClearDLP** (`POST /api/staging/clear-dlp`, `util/StagingRoutes.script`) is **surgical**: it deletes **only** rows whose identity matches the `dlp-…@test.practiceforceone.local` pattern (incl. the `dlp-d2…` / `dlp-d3…` sub-prefixes), walked in foreign-key order across ~60 tables. It can **never** touch real patients, staff/admin users (e.g. `ptm@esarks.com` is guard-excluded), orgs, practices, providers, or reference data — those identity guards are compiled in. Every invocation is audited.
  - **PREVIEW (default):** `{ }` → dryRun all DLP identities · `{ "runId": "<id>" }` → dryRun that run.
  - **DELETE:** `{ "dryRun": false, "confirm": true, "runId": "<id>" }` or `{ "dryRun": false, "confirm": true, "all": true }`.
- **Evidence screens:** in-app, each scenario drives a controlled browser window to its relevant `/ui/` page and captures a screenshot via the shared UAT capture. Decorative evidence-page load noise is **not** a scenario failure — each runner clears benign page-level JS errors before the browser-health check, so only real workflow errors fail (the workflow fns are pure-API).
- **Anti-freeze:** in-app fetch/raw calls carry a **30s timeout** and screenshot capture is bounded to **15s** — a hung call/capture fails that one scenario (the chain breaks cleanly) instead of freezing the whole batch.

---

## How to run

### In-app (Testing Console — visible browser + screenshots)
1. Open the deployed app's `staging.html`, log in, go to the **Testing** section.
2. Filter by **DLP Journey** / **DLP2 Journey** / **DLP3 Journey**, **select all**, **Run**.
3. Each scenario opens its controlled window + captures a screenshot; the console shows PASS/FAIL per step.

### In-app, headless (CDP smoke — CI verification)
```powershell
# argv: <baseUrl> <email> <password> <dlp|dlp2|dlp3|both> <persist|persistadd>
node tests\ui\dlp-inapp-smoke.mjs "https://<cloud-run-url>" "<email>" "<password>" both persist
```
- `both` runs DLP + DLP2 + DLP3. `persist` does **one** clean-slate ClearDLP up front, then runs each journey **without** reset/teardown so the three review patients (Daye/Cardia/Sandra) persist for review; `persistadd` adds without the upfront wipe. (Persist mode excludes `-reset`/`-g04`/`-teardown`, so counts show **DLP 40 · DLP2 21 · DLP3 23**.)

### PowerShell journey domain (the deploy gate — DLP journey 1)
```powershell
$env:DLP_ARTIFACTS = '1'          # turn on artifact + screenshot capture
bin\uat-characterize.ps1 journey  # or: bin\uat-characterize.ps1 all
```
Then build the illustrated report:
```powershell
node tests\ui\capture-screens.mjs                       # capture queued screenshots (headless Chrome)
bin\generate-dlp-report.ps1 build\dlp-artifacts\<run-id>  # report.md + standalone report.html (screenshots embedded)
```

---

## Patient payments — endpoint, coverage & test cases

The earlier DLP audit flagged that **no API recorded a patient payment**. **That gap is RESOLVED** — `util/PatientPaymentsRoutes.script` exposes **`POST /api/patient-payments`** (the "MR5 DLP fix", live since build **1589**; `DLP-GAP-NO-PATIENT-PAYMENT-API` closed). Because the endpoint is live, the patient-money path is now **fully test-developable** — the cases below are the payment test-case set.

### Endpoint contract — `POST /api/patient-payments`
- **Auth:** JWT required (`RequestAuth.authenticate`, `POST, OPTIONS`).
- **Required body:** `practiceId`, `patientId`, `amount`, `paymentMethod` (camelCase or snake_case both accepted).
- **Optional:** `claimId`, `paymentDate` (defaults to today), `referenceNumber`, `checkNumber`, `lastFour`, `status` (default `posted`), `notes`.
- **Tenant scope:** the practice must belong to the caller's `org_id` **and** be active, **and** the patient must belong to that practice — else **403**.
- **Responses:** **201** `{id, patientId, amount, paymentMethod, status}` (+ a best-effort `patient_payment_recorded` audit row, category `billing`) · **400** `VALIDATION` (missing required) · **401** (no/invalid token) · **403** `FORBIDDEN` (cross-tenant / inactive practice) · **405** `METHOD_NOT_ALLOWED` (non-POST) · **500** (write failure, surfaced — never a silent skip).

### Coverage today — happy paths (implemented + verified, embedded in the journeys)
| Where | What it proves |
|---|---|
| **DLP-C02 · DLP2-07 · DLP3-07** | copay at time-of-service recorded via the endpoint (201); amount carried in the ledger for downstream net math |
| **DLP-G02** | patient-responsibility balance → statement → **cleared via a recorded payment** (verified in the `journey` gate: *"balance cleared via recorded payment …"*) |

### Dedicated payment test cases (now developable — the negative/edge surface)
These exercise the endpoint contract directly (not just the happy path the spine embeds). They run as standalone API checks against the live endpoint — they do **not** require a deploy (the endpoint is already live); a live run only needs the shared instance to be quiet (not mid-reseed).

| ID | Case | Expected |
|---|---|---|
| **PAY-01** | record copay — happy path (`paymentMethod=cash`) | 201; persisted `{id, amount, status:posted}` |
| **PAY-02** | record statement-clearing payment (`paymentMethod=card`, `lastFour`) | 201; patient balance reflects the payment |
| **PAY-03** | claim-linked payment (`claimId` set) | 201; payment associated to the claim |
| **PAY-04** | optional fields round-trip (`referenceNumber`, `checkNumber`, `notes`, `paymentDate`) | 201; fields persisted as sent |
| **PAY-05** | missing required field (no `amount` or no `paymentMethod`) | **400** `VALIDATION` |
| **PAY-06** | no auth token | **401** |
| **PAY-07** | non-POST method (GET/PUT) | **405** `METHOD_NOT_ALLOWED` |
| **PAY-08** | cross-tenant — patient/practice from another org | **403** `FORBIDDEN` |
| **PAY-09** | inactive practice | **403** `FORBIDDEN` |
| **PAY-10** | field-name parity — snake_case body accepted same as camelCase | 201 (both forms read) |
| **PAY-11** | audit trail — a recorded payment writes a `patient_payment_recorded` audit row | audit row present (category `billing`, resource `patient_payment`) |
| **PAY-12** | honesty — a forced write failure surfaces as 4xx/5xx, never a silent 2xx | non-2xx (the J9 contract; mirrors DLP-I03) |

> **Status:** the happy paths (C02/G02/DLP2-07/DLP3-07) are implemented + verified green. The dedicated **PAY-01…PAY-12** set is specified here and ready to implement as a `payments` scenario block in `bin/uat-characterize.ps1` (standalone, kept out of the gate `all` until proven green, then folded in). Live execution is held only while the instance is being reseeded.

---

## Export to Word / PDF

A run's results + screenshots can be assembled into a single Word or PDF document — see **[PracticeForceOneDLPExport](<PracticeForceOneDLPExport.md>)** (ready-to-assign tasking guide: copy-paste prompt, headless-Chrome `printToPDF` converter, in-app HTML emitter, definition of done).

---

## File map

| Thing | Location |
|---|---|
| In-app journeys (DLP/DLP2/DLP3 chains, runners, evidence screens) | `jac2024\app\com\claimsprocessing\ui\public\uat-tests.js` |
| In-app headless verifier | `jac2024\app\com\claimsprocessing\tests\ui\dlp-inapp-smoke.mjs` |
| PowerShell journey (DLP journey 1, the gate source-of-truth) | `jac2024\app\com\claimsprocessing\bin\uat-characterize.ps1` (the `journey` domain) |
| ClearDLP endpoint | `jac2024\app\com\claimsprocessing\util\StagingRoutes.script` (`POST /api/staging/clear-dlp`) |
| Patient-payment endpoint | `jac2024\app\com\claimsprocessing\util\PatientPaymentsRoutes.script` (`POST /api/patient-payments`) |
| Screenshot capture (PowerShell journey) | `jac2024\app\com\claimsprocessing\tests\ui\capture-screens.mjs` |
| Report generator | `jac2024\app\com\claimsprocessing\bin\generate-dlp-report.ps1` |
| Run artifacts + reports | `jac2024\app\com\claimsprocessing\build\dlp-artifacts\<run-id>\` |
| Scenario spec (narrative) | [PracticeForceOneMR5ScenariosInventory](<PracticeForceOneMR5ScenariosInventory.md>) |
| Status / row evidence | [PracticeForceOneMR5Table](<PracticeForceOneMR5Table.md>) |
| Export tasking guide | [PracticeForceOneDLPExport](<PracticeForceOneDLPExport.md>) |

---

## Status (last verified)

All three journeys verified **GREEN** in a real in-browser CDP run (`both persist`): **DLP 40/40 · DLP2 21/21 · DLP3 23/23**, 0 failures. The PowerShell `journey` gate runs DLP journey 1 as part of the pre-deploy characterization suite (197/197 GREEN at last gate). Three distinct review patients (Daye / Cardia / Sandra Coverdale) persist after a `persist` run, each with a full data trail (portal user, chart, encounters, eRx, claims, denials/appeals, COB secondaries, A/R).
