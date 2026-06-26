# PracticeForceOne MR5 Scenarios Inventory — "Day in the Life of a Patient" (DLP)

**Date:** 2026-06-12 · **Author:** Agent1 · **Founder-directed NEW MR5 SCOPE:** a chained scenario suite that follows **one synthetic patient's data end-to-end** — registration → staff Kanban pickup → chart creation → visit → clinical documentation → claim → clearinghouse → payment posted — with every scenario consuming the artifacts the previous one produced. Tracked in [PracticeForceOneMR5Table](<PracticeForceOneMR5Table.md>) (Pillar S).

**Why this differs from today's 141-scenario suite:** the existing suite is *domain-siloed* — each scenario seeds its own fixtures and proves one contract. DLP proves the **seams**: that the handoffs between domains (registration→Kanban, sign→charge-review, claim→835→posting) actually carry one real patient's data without loss, duplication, or leakage. The three existing e2e scenarios (charge→claim→payment) are the seed of this idea; DLP is the full spine.

## Execution model

- **FOUNDING ASSUMPTION (founder-directed, revised 2026-06-12): every chain run begins FRESH — achieved by the surgical ClearDLP capability, not a full restage.** The chain's first step, **DLP-A00**, invokes `POST /api/staging/clear-dlp` (MR5 row S0): a staging-lane endpoint that deletes **only this chain's test data** — rows traceable to DLP thread identities (`dlp-%@test.practiceforceone.local` / run-id tags), walked in FK order, with a dry-run-default + confirm + protected-identity guard (it can never touch real/UAT accounts or shared reference data; every invocation audited). A00 then verifies the baseline manifest (DLP-artifact counts = 0; seeded reference/org rows present) and the chain begins. Consequences hold as before: **exact-count assertions**, clean queues for the Kanban pickup, zero-ledger money math for the thread patient, determinism by construction — fresh-equivalent in seconds, repeatable all day on the shared instance. A full restage (RB-108 lane) remains the *fallback* for a corrupted baseline, not the per-run requirement. DLP-G04 closes the loop by running ClearDLP as teardown.
- **REQUIREMENT (founder-directed): every scenario leaves operations-manual-grade artifacts.** Each DLP scenario must persist, into a run-output folder (`build/dlp-artifacts/<run-id>/`), artifacts named by its scenario ID: **(a) screenshots of the relevant UI screens at the scenario's key moments** (e.g. `DLP-A03-kanban-card.png`, `DLP-D07-sign-confirmation.png`, `DLP-G02-portal-balance.png` — captured via the browser/UI harness driving the same flows the API assertions prove), **(b)** the request/response transcripts and assertion results (`DLP-*.json`), and **(c)** a per-scenario one-line caption file describing what the screenshot shows. Purpose: the artifact set from one green spine run is the raw material for an **operations manual / "Day in the Life" user guide with real screenshots** — assembled chapter-per-phase (the EPI training-manual heritage applied to PFO; feeds [PracticeForceOneFullUserGuide](<PracticeForceOneFullUserGuide.md>) and [PracticeForceOneTraining](<PracticeForceOneTraining.md>)). Screenshots use the synthetic thread patient only — publishable by construction, zero PHI.
- **The thread patient:** one synthetic identity created in DLP-A01 (e.g. `dlp-<runid>@test.practiceforceone.local`, name "Daye Inthelife", DOB fixed, `@test.` email so verification codes return inline). Every subsequent scenario reads its inputs from the **artifact ledger** the chain accumulates — no scenario re-seeds what a prior scenario produced.
- **Artifact ledger** (the chain's shared context): `portalUserId → patientId → insuranceId → eligibilityCheckId → appointmentId → encounterId → orderId → resultId → rxId → noteId → chargeReviewId → claimId → ediFileId → ackIds → eraBatchId → paymentIds → statementId (+ branch: denialId → appealId)`.
- **Chain semantics:** scenarios run in order; a failure **halts the chain** (downstream scenarios report SKIPPED-UPSTREAM, not false-RED) — but each scenario's assertions are hard, never pins.
- **External legs are mocked** through the existing sanctioned mock lane (mock clearinghouse webhooks, MockEra 835 generation, mock eligibility, mock pharmacy) — the same plumbing the rcm suite already uses, so DLP needs no new external dependencies.
- **Suite placement:** new domain `journey` in `uat-characterize.ps1` (B7-compliant behavioral scenarios — the founder-directed "normal testing structure"), runnable alone (`journey`) or with `all`. **Because ClearDLP is identity-scoped, the journey domain runs safely on the SHARED live build/UAT instance today** — no dedicated environment needed (the earlier full-restage approach would have required one; ClearDLP removes that dependency). Cleanup: DLP-G04 teardown via ClearDLP; run-id tagging throughout as the deletion key and the RB-105 hygiene guarantee.

---

## Phase A — Registration & Onboarding (portal → Kanban → chart)

| ID | Scenario | Actor | Consumes | Proves (hard assertions) | Produces |
|---|---|---|---|---|---|
| DLP-A01 | Portal self-registration | Patient | — | Register returns 200 + inline verification code (`@test.` route); account state = unconfirmed; **login correctly refused before confirmation** | portal registration (pending), thread identity |
| DLP-A02 | Email confirmation → pending review | Patient | A01 code | Confirm-email 200, `emailConfirmed` flips in DB read-back; login still gated **403 ACCOUNT_PENDING_REVIEW** (clinic-activation gate holds) | confirmed portal account (pending review) |
| DLP-A03 | **Registration surfaces on the staff Kanban** | Staff | A02 | The new registration appears as a work item in the staff queue (Kanban/portal-users review lane) within one refresh; card carries the registrant's identity; **org-B staff sees nothing** | Kanban card / review-queue entry |
| DLP-A04 | Staff review → create patient + chart link | Staff (admin) | A03 | From the review item: create-patient flow produces a PATIENT row (org/practice-scoped), portal user **linked to the chart** (relationship row active), establishment request approved, portal account → active; duplicate-create attempt is rejected | `patientId`, active portal↔chart link |
| DLP-A05 | Patient portal access goes live | Patient | A04 | Portal login 200 + JWT; `/portal/me` returns the linked chart identity; **patient-B token cannot see any of it** (isolation probe) | authenticated portal session |
| DLP-A06 | Pre-visit intake via dynamic forms | Patient + Staff | A05 | Patient submits the intake/registration form (meds, history); staff sees the submission, approves; **approved answers land in the chart** (med list read-back matches the form) | intake submission (approved), seeded med list |

## Phase B — Coverage & Scheduling

| ID | Scenario | Actor | Consumes | Proves | Produces |
|---|---|---|---|---|---|
| DLP-B01 | Insurance capture | Staff | A04 patientId | Insurance row created against a payers_master payer; member/group persisted exactly (round-trip); patient sees coverage summary in portal | `insuranceId` (primary) |
| DLP-B02 | Eligibility verification (mock payer) | Staff/system | B01 | Eligibility check runs (mock: ACTIVE, copay $X, deductible state); result persisted with CHECKED_AT; **the copay value captured here is the one Phase C collects** | `eligibilityCheckId`, copay amount |
| DLP-B03 | Appointment booking (validated) | Staff | A04, B02 | Appointment created for thread patient; temporal validation enforced (end-before-start 400, double-book 409 — flag-ON contract); patient sees it in portal appointments | `appointmentId` |
| DLP-B04 | Reminder artifact | System | B03 | A notification/reminder row exists for the appointment (delivery pending acceptable — mocked transport); reschedule round-trip updates it | reminder/notification row |

## Phase C — Visit Day: Front Desk

| ID | Scenario | Actor | Consumes | Proves | Produces |
|---|---|---|---|---|---|
| DLP-C01 | Check-in (+ pre-check-in questionnaire) | Patient/Staff | B03 | Check-in flips appointment → checked_in; **encounter created with CHECK_IN_TIME**; pre-check-in questionnaire submission linked to the appointment | `encounterId` |
| DLP-C02 | Copay collection at time of service | Staff | B02 copay, C01 | Manual payment recorded for exactly the B02 copay amount, linked to patient; **balance math reflects it later in G02** | TOS payment row |

## Phase D — Clinical

| ID | Scenario | Actor | Consumes | Proves | Produces |
|---|---|---|---|---|---|
| DLP-D01 | Rooming + vitals | MA | C01 | Vitals persisted (round-trip); **out-of-range vitals rejected 400** (flag-ON range validation) then valid set accepted; encounter status → ready_for_provider | vitals rows |
| DLP-D02 | Problems / allergies / med reconciliation | MA/Provider | A06 med list, C01 | Problem + allergy created; the A06 intake meds are reconciled (status flip persists on read-back — the A.1.a tripwire applied to the thread patient) | problem/allergy/med rows |
| DLP-D03 | CPOE lab order | Provider | C01 | Order created with dueAt; appears in pending orders; **org-B cannot read it** | `orderId` |
| DLP-D04 | Result return → acknowledge → patient release | System/Provider/Patient | D03 | Result ingested (abnormal severity); unacknowledged-critical escalation fires (event + notification); provider acknowledges; release gate honored — **patient sees the result in the portal only after ack/release** | `resultId`, escalation event |
| DLP-D05 | eRx (mock pharmacy) | Provider | C01, D02 | Prescription transmitted to mock pharmacy; **controlled-substance attempt blocked 409 EPCS_REQUIRED**; refill-request round-trip queues correctly | `rxId` |
| DLP-D06 | Diagnoses coded | Provider | C01 | ICD-10 diagnoses (from reference codes) attached to the encounter; vocabulary validation rejects junk codes 400 | encounter diagnoses |
| DLP-D07 | Documentation + sign (the clinical→billing seam) | Provider | D01–D06 | SOAP note persisted; **empty-sign rejected 422** (E9 gate, flag-ON); signed WITH content → note immutable (edit attempt 409), note version row written, encounter + appointment → checked_out, **charge_review_queue row created** — the handoff artifact | `noteId`, `chargeReviewId` |

## Phase E — Coding & Claim

| ID | Scenario | Actor | Consumes | Proves | Produces |
|---|---|---|---|---|---|
| DLP-E01 | Charge review → claim creation | Biller | D07 chargeReviewId | The charge-review item carries the right encounter; E/M + procedure charges attached (coding-suggest may propose; biller confirms); approval **creates the claim with lines + diagnosis linkage matching D06** | `claimId`, claim lines |
| DLP-E02 | Scrub / pre-submission validation | Biller/system | E01 | Server-authoritative scrub returns its risk verdict; medical-necessity check against payer rules evaluated; a deliberately-broken clone fails scrub (negative probe), the real claim passes | scrubbed claim (clean) |
| DLP-E03 | Claim submission (837) | Biller | E02 | Claim → submitted; 837 artifact generated and queued/sent through the mock clearinghouse lane; status history row written | `ediFileId`, submitted status |

## Phase F — Clearinghouse & Payer (mock lane)

| ID | Scenario | Actor | Consumes | Proves | Produces |
|---|---|---|---|---|---|
| DLP-F01 | Clearinghouse acknowledgments | Mock CH | E03 | 999/TA1 accepted processed via webhook → claim acked; **a rejected-999 clone routes to the exception queue** (negative probe) | ack records |
| DLP-F02 | Claim status cycle (276/277) | System | F01 | Status inquiry generates 276; mock 277 response transitions claim through payer-in-process; status history accumulates in order | 277 status rows |
| DLP-F03 | Remittance arrives (835/ERA) | Mock payer | F02 | MockEra generates an 835 for **this exact claim** (paid amount, contractual adjustment, patient responsibility per the B02 benefit shape); remittance batch created | `eraBatchId` |

## Phase G — Payment, Balance & Closure

| ID | Scenario | Actor | Consumes | Proves | Produces |
|---|---|---|---|---|---|
| DLP-G01 | ERA auto-posting (exact money math) | System | F03 | Posting writes payment + adjustment rows; **arithmetic exact** (paid + adjustment + patient-resp = billed; the rcm financial-numeric contract applied to the thread claim); claim → paid; **re-posting the same ERA is idempotent** (no double-post) | payment rows, paid claim |
| DLP-G02 | Patient balance → statement → payment | System/Patient | G01, C02 | Patient responsibility computed NET of the C02 copay; statement generated; **patient sees the correct balance in the portal**; portal/manual payment clears it → balance zero | `statementId`, zero balance |
| DLP-G03 | Journey audit-trail completeness | Auditor | ALL | For the thread patient: every mutating step A01→G02 left its audit/event row (registration, activation, chart link, eligibility, check-in, sign, claim, posting); PHI-access flags present; **the journey is reconstructable from audit_log alone** | audit completeness report |
| DLP-G04 | Thread cleanup (self-cleaning chain) | Harness | ALL | Run-id-tagged artifacts removed/closed per RB-105 rules; a second full chain run starts clean (proves repeatability) | clean slate |

## Phase H — Branch variants (same chain, alternate weather)

Run as independent chains (own thread patient each) or as forks after the noted step:

| ID | Branch | Forks after | Proves |
|---|---|---|---|
| DLP-H01 | **Denial → reasoner → appeal → overturn** | E03 (denied 835 variant) | Mock 835 carries a denial code → denial worklist entry → denial reasoner produces cause analysis (mock LLM mode) → appeal drafted + submitted → outcome recorded; the money never posts wrong |
| DLP-H02 | Eligibility failure caught up front | B02 (INACTIVE mock) | Inactive coverage surfaces at/before check-in, not as a downstream denial; front-desk workflow offers self-pay/reschedule path |
| DLP-H03 | No-show → reschedule → recovery | B03 | No-show flips status + policy artifacts; rebooking carries the same patient/insurance without re-entry |
| DLP-H04 | Secondary insurance (COB) | B01 (+ secondary) | Primary 835 posts → secondary claim generated with correct COB amounts → secondary remittance posts; combined math exact |
| DLP-H05 | A/R aging → automated follow-up | F02 (no 277 response) | Aged claim enters the A/R follow-up queue; scheduler's auto-inquiry fires (scheduler_276_run audit event proves it — the very event the RESOURCE_ID fix un-silenced) |
| DLP-H06 | Refill request loop (post-visit) | D05 | Pharmacy refill request → staff triage queue → approval → second rx transmitted |

## Phase I — Cross-cutting assertions (woven through, not standalone)

| ID | Assertion thread | Where it fires |
|---|---|---|
| DLP-I01 | **Tenant isolation at every artifact**: after each phase, org-B tokens probe the newest artifact (patient, encounter, claim, payment) and must 404/403 | end of every phase |
| DLP-I02 | **Portal visibility ledger**: after each phase, assert exactly what the patient can and cannot see (e.g. result invisible before D04 release; balance correct after G01) | A05, D04, G02 |
| DLP-I03 | **STRICT-mode honesty probe**: one forced DB failure injected mid-chain (scratch constraint) must surface as an error, never a silent skip — the J9 contract proven inside the journey | once per run, rotating phase |
| DLP-I04 | **No-duplicate guarantee**: at chain end, exactly one patient, one encounter, one claim, one posting for the run-id — the seams created no copies | G03/G04 |

---

## Inventory summary

**32 scenarios**: 22 spine (A:6 · B:4 · C:2 · D:7 · E:3 · F:3 · G:4 — minus the 3 that are cross-phase seams counted once) + 6 branch variants + 4 cross-cutting threads. Spine target runtime: comparable to one current domain (~10–15 min) since the chain reuses rather than re-seeds.

## Implementation notes (for the MR5 row)

1. **Home:** new `journey` domain in `bin/uat-characterize.ps1` with a shared artifact-ledger context and halt-on-break semantics (SKIPPED-UPSTREAM reporting). The existing e2e trio retires INTO the spine (B7 ratchet-friendly: behavioral scenarios replacing/absorbing, never adding fingerprints).
2. **Build order:** A→G spine first (it exercises every seam), then H01 (denial — highest business value), then remaining branches; I-threads woven in from day one.
3. **Ownership (founder 2026-06-13): ALL Pillar S rows are owned by AgentDLP1 for now** — the four-lane split (DLP2 front-of-house, DLP3 clinical/claim, DLP4 money/certification) is documented in AGENTS.md and will be re-applied when the founder launches the additional agents. Each phase lands behind the standard gate.
4. **Reality note:** any spine step that today requires a UI-only action (if any surface lacks an API) becomes a named gap — DLP doubles as an API-completeness audit of the patient journey.
5. **Feeds:** the demo script (RB-603) — the spine IS the demo; the pilot implementation runbook (RB-601/MR5 Q3) — the spine is also the acceptance test for a freshly onboarded clinic tenant (run it against their practice with a test patient).

---

## Additional in-app journeys — DLP2 & DLP3 (founder-requested, 2026-06-14)

> **Naming note:** these are *additional patient journeys* run from the in-app Testing Console (Staging),
> NOT the old "DLP2/DLP3/DLP4" agent-lane split in Implementation note 3 (that split is parked). Each is its own
> chained journey with its own ledger, identity, category, and a distinct review patient. All verified green
> in-browser (build 1599) via `tests/ui/dlp-inapp-smoke.mjs`; all data persists for review (run with `persist`).

### DLP2 Journey — "Heart Condition + Appeal" — patient **Cardia Hartwell** (23 scenarios)
Registration → registration-review+scheduling → no-show+reschedule → patient show → portal check-in →
eligibility+copay → copay collection → **heart-condition visit** (cardiac vitals, CAD I25.10 / chest-pain R07.9,
EKG 93000 + troponin 84484) → **eRx processing** (metoprolol transmitted to the mock NCPDP pharmacy; Schedule-II
EPCS gate) → coding+charges → mock clearinghouse (837/TA1/999) → **denial → appeal response → overturn → claim
paid** → A/R review → **follow-up visit cycle** (schedule → check-in → BP-recheck coding → 837/paid claim → A/R) →
teardown. Category `DLP2 Journey`; ids `uat-dlp2-*`.

### DLP3 Journey — "Secondary Insurance + COB" — patient **Sandra Coverdale** (25 scenarios)
Everything in DLP2 **plus**: eligibility captures a **secondary (Medigap, distinct payer) policy**; after the primary
is overturned/paid leaving patient responsibility, **secondary (COB) billing** — the auto-created `<primary>-S`
secondary claim (priority 2) is found and the $40 patient-responsibility is billed/paid to the secondary payer;
A/R review reflects primary + secondary + follow-up. Category `DLP3 Journey`; ids `uat-dlp3-*`.

**Bugs surfaced + handled:** DLP-F01 (rejected-999 → exception-queue routing), `RCM-SECONDARY-BILLING-NOT-IDEMPOTENT-500`
(HIGH — the secondary-billing 500 + connection-pool poisoning → auth lockout; defensive rollback shipped, idempotency
left to RCM owner). Export-to-Word/PDF of any run's results+screenshots: see [PracticeForceOneDLPExport](<PracticeForceOneDLPExport.md>).

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: CURRENT.

- Classified as a reference / UAT-scenario inventory (the MR5 "Day in the Life" DLP spine + branch + cross-cutting catalogue). MR5 is historical/delivered, so this is a retrospective design record rather than a live status tracker; its scenario definitions, artifact-ledger model, and phase tables remain accurate.
- Verified the build/date references are point-in-time verification stamps, not "live now" claims (DLP2/DLP3 in-app smoke green at build 1599 on 2026-06-14); left as-is. For context, DLP journeys have since advanced (v2 work through "batch14") and live prod is now ~2048 — but that does not change this retrospective record.
- Confirmed all cross-referenced wiki pages exist and use correct relative-link form: [PracticeForceOneMR5Table](<PracticeForceOneMR5Table.md>), [PracticeForceOneFullUserGuide](<PracticeForceOneFullUserGuide.md>), [PracticeForceOneTraining](<PracticeForceOneTraining.md>), [PracticeForceOneDLPExport](<PracticeForceOneDLPExport.md>). Fixed the one bare-backtick reference to DLPExport (final line) into a proper relative markdown link.
- No build numbers were fabricated; no platform/MR-status drift found in the body.
