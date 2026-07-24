# PracticeForceOne MR2 Standalone RCM Checklist

> HISTORICAL RECORD (as of 2026-06-23): MR2 is a DELIVERED, historical release (delivered 2026-06-05 at build `3.1.448+build.1245.b035090b56`). This page is the retrospective standalone-RCM readiness checklist used to gate that milestone. "Current" / "MR2 build expectation" wording below means "as of the MR2 milestone," NOT present-day live state. MR3-MR6 have since shipped (MR6 delivered 2026-06-22, live build ~1953) and MR7 is the active backlog ([PracticeForceOneMR7Table.md](PracticeForceOneMR7Table.md)); live prod build is now ~2048. The 2026-06-05 dates and build/deploy figures below are preserved intact as the historical record.

Review date: 2026-06-05
Last updated: 2026-06-05 (reviewed 2026-06-23, see Review Epilog)

## Core Rule

PracticeForceOne MR2 should not depend on any external EHR for runtime RCM workflow.

External clearinghouses, payer eligibility services, ERA/835 sources, payment processors, and reference-code downloads are allowed because they are normal healthcare infrastructure, not EHR dependencies.

For MR2 completion, these services may be mock implementations. A real payer, real clearinghouse account, real ERA feed, or actual clinic billing process is not required. The mock services must still exercise the same PracticeForceOne workflow states, source identifiers, audit evidence, failure handling, and reconciliation screens expected from real services.

## Current Functionality Review - 2026-06-05 - RCM Acceptance

Standalone RCM readiness for MR2 means PracticeForceOne can represent and work the revenue-cycle state without another EHR. It does not mean production payer connectivity is live.

For the seeded MR2 pilot, RCM acceptance requires:

- a signed or completion-ready encounter can create coding/charge-review work;
- coding/charge review can create or stage a claim;
- insurance, eligibility, and authorization issues surface before submission as visible blockers or warnings;
- mock clearinghouse/claim-status evidence can move a claim through submitted, rejected/denied, paid/partially paid, and follow-up states;
- payment/ERA/manual posting can update or represent balance state;
- A/R follow-up and denial work can appear as owned PracticeForceOne work with source ids and next actions;
- every mock path is labeled as mock/non-production and cannot be mistaken for real payer submission.


## Standalone RCM Domains

| Domain | PracticeForceOne target ownership | External dependency allowed | MR2 build expectation |
| --- | --- | --- | --- |
| Charge capture | PracticeForceOne | None required | Signed encounter can create coding/charge review work |
| Coding review | PracticeForceOne | ICD-10/CPT/HCPCS code references | Staff can review ICD/CPT/HCPCS before claim creation |
| Claim draft | PracticeForceOne | Clearinghouse/payer format rules | Claim can be represented with patient, provider, payer, service, diagnosis, procedure, charge, and status |
| Claim submission | PracticeForceOne workflow | Clearinghouse connection | MR2 may stage or submit depending on approved implementation slice |
| Claim status | PracticeForceOne | Clearinghouse/payer status feed or manual update | Status is visible with owner, date, and next action |
| Eligibility | PracticeForceOne workflow | Payer eligibility service | Eligibility result or manual verification is linked to visit/insurance |
| Authorizations | PracticeForceOne | Payer portal/service/manual proof | Authorization status blocks or warns scheduling/charge workflow |
| Denials | PracticeForceOne | Payer/CARC/RARC/reference data | Denial creates actionable Kanban work |
| Payments / ERA | PracticeForceOne | ERA/835 source, payment processor | Payment/ERA is posted, imported, or manually recorded with reconciliation proof |
| A/R aging | PracticeForceOne | None required beyond claim/payment data | Aging buckets and follow-up work are visible |
| Patient statements | PracticeForceOne workflow | Statement delivery vendor optional | Statement readiness and sent status are trackable |
| Clearinghouse setup | PracticeForceOne admin | Clearinghouse vendor | Admin can maintain connection/routing settings without an EHR dependency |


## Minimum MR2 RCM Workflow

1. Signed encounter becomes ready for coding.
2. Staff reviews diagnosis/procedure coding.
3. Charge review approves billable services.
4. Claim draft is created or staged.
5. Eligibility/authorization/insurance blockers are visible.
6. Claim is submitted, staged for submission, or intentionally deferred.
7. Claim status changes create next actions.
8. Denials/rejections route to Denial / Exception.
9. Payments/ERA/manual payments update claim balance.
10. A/R aging creates follow-up work.
11. Owner dashboard shows claim, denial, and A/R bottlenecks.

For MR2 UAT, each step can be proven with seeded synthetic patients, seeded encounters, mock payer eligibility, mock clearinghouse status, mock ERA/payment, mock denial/rejection, and mock A/R aging data.


## Non-EHR External Services

These are allowed because they are not EHR integrations:

- mock or approved clearinghouse submission/status
- mock or approved payer eligibility
- mock or approved ERA/835 delivery
- mock or approved payment processing
- payer portals/manual verification
- ICD-10/CPT/HCPCS/RxNorm/reference-code downloads
- document storage/archive import

Every external service must have:

- configuration owner
- credential owner
- source identifier or trace id
- refresh/submission timestamp
- failure handling
- audit or evidence trail


## Cutover Guardrails

Do not claim standalone RCM readiness until:

- claim lifecycle states are defined
- payer/insurance mapping is reliable
- eligibility and authorization blockers are represented
- claim status source is defined
- denial/rejection handling exists
- payment/ERA/manual posting path is defined
- A/R aging can be calculated or represented
- every RCM card has a source id and next action
- staff training exists
- UAT evidence exists


## UAT Evidence Required

At minimum:

1. Signed encounter creates Ready For Coding.
2. Coding review creates Charge Review.
3. Charge Review creates or stages a claim.
4. Missing insurance creates Insurance Exception and blocks/warns correctly.
5. Eligibility or authorization issue is visible before submission.
6. Submitted/staged claim appears in Claim Submitted or equivalent RCM state.
7. Denial/rejection creates Denial / Exception work.
8. Payment or manual posting updates claim balance.
9. A/R aging creates follow-up work.
10. Owner dashboard shows open claim, denial, and A/R work.


## Deferred Unless Approved

- Full clearinghouse production submission.
- Full ERA auto-posting from a real payer/feed.
- Full payer-specific production edit engine.
- Full patient statement delivery integration.
- Full refund/credit-balance workflow.
- Full multi-location/multi-tax-id billing rollout.


## MR2 RCM Cutover Readiness Checklist - 2026-06-05

The seeded MR2 pilot can use mock payer infrastructure, but it still needs a
cutover-style readiness checklist so the billing workflow is not treated as a
screen-only demo.

### Domain Ownership And State

| Domain | Current owner/source | Target MR2 owner | MR2 state | Implementation/import path | Reconciliation proof | Rollback rule |
| --- | --- | --- | --- | --- | --- | --- |
| Charge capture | PracticeForceOne encounter/charge review | PracticeForceOne | PracticeForceOne owned | Signed encounter or seeded charge review creates billable work | Encounter/charge ids and service-line totals match claim draft | Return to charge review; do not submit claim |
| Coding review | PracticeForceOne coding/charge screen | PracticeForceOne | PracticeForceOne owned | Staff reviews diagnosis/procedure/modifier evidence before claim creation | Coding decision links to encounter/claim source id | Reopen coding review and preserve prior status note |
| Claim draft | PracticeForceOne claims | PracticeForceOne | PracticeForceOne owned | Claim draft or staged claim records patient, payer, provider, service, diagnosis, procedure, and charge state | Claim id, patient control number, payer, and charge totals recorded | Void draft/staged claim and return work to charge review |
| Claim submission | PracticeForceOne workflow | PracticeForceOne with mock clearinghouse | External service-backed during mock pilot | Mock clearinghouse route records batch/control evidence | Source claim id, payer control number, clearinghouse trace id, patient control number, and batch id recorded | Mark as submission exception; do not promote as real payer submission |
| Claim status | Mock clearinghouse or manual status | PracticeForceOne | External service-backed/manual during pilot | Mock 277/status response or manual update changes workflow state | Status source, received time, trace id, and claim id recorded | Reverse status with audit note or restore prior status |
| Eligibility | Mock payer or manual verification | PracticeForceOne workflow | External service-backed/manual during pilot | Mock eligibility ties result to patient insurance and visit context | Eligibility check id, payer response trace, coverage status, and patient insurance id recorded | Mark eligibility stale/failed and keep blocker visible |
| Authorizations | PracticeForceOne auth workflow or payer portal proof | PracticeForceOne | PracticeForceOne owned/manual during pilot | Authorization row or manual proof blocks/warns scheduling/charge workflow | Authorization id, payer/reference number, due date, and status recorded | Reopen auth requirement and keep scheduling/charge blocker visible |
| Denials | PracticeForceOne denial/appeal workflow | PracticeForceOne | PracticeForceOne owned | Mock denial/rejection creates denial/appeal or Kanban work | Denial id, denial code, payer reason, claim id, owner, and next action recorded | Close/reopen denial with reason; do not delete source claim evidence |
| Payments / ERA | Mock ERA/manual payment | PracticeForceOne | External service-backed/manual during pilot | Mock 835/manual payment updates or represents balance state | Payment id, remit id, ERA trace number, claim id, paid amount, and balance recorded | Reverse payment or mark unapplied with audit note |
| A/R aging | PracticeForceOne claim/payment data | PracticeForceOne | PracticeForceOne owned | Aging bucket and follow-up work derive from claim/payment status | A/R work id, claim id, balance, aging bucket, owner, and next action recorded | Clear or recalculate follow-up after claim/payment correction |
| Patient statements | PracticeForceOne statement workflow | PracticeForceOne | Manual/deferred delivery during pilot | Statement readiness and sent/held state are tracked | Statement id, patient id, balance, delivery state, and hold reason recorded | Hold/cancel statement and keep balance unchanged |
| Clearinghouse setup | PracticeForceOne admin | PracticeForceOne | Mock external service-backed during pilot | Admin maintains mock routing and future replacement notes | Clearinghouse configuration id, route, mock label, and credential owner recorded | Disable route and fall back to manual/staged submission |

### Do Not Promote Beyond Mock UAT Blockers

Do not promote MR2 RCM beyond seeded/mock UAT if any of these blockers exist:

- missing seed/export
- unresolved mock clearinghouse owner
- unverified payer mapping
- duplicate claim identifiers
- missing payment posting owner
- unreconciled A/R totals
- missing rollback path

### Source Record Identifier Requirements

Imported, mirrored, or external-service-backed RCM work must record enough
identity to return to the correct PracticeForceOne context:

- source system
- source claim id
- payer control number
- clearinghouse trace id
- patient control number
- remit id
- denial code
- batch id

Kanban RCM cards must open the correct PracticeForceOne claim, denial, payment,
or A/R context and display external trace ids when the work is backed by mock or
future approved external infrastructure.

### Owner/Admin Report Requirements

MR2 owner/admin RCM reporting must expose these minimum summaries from
PracticeForceOne source records:

- open claims by owner
- denials by payer/reason
- unreconciled payments
- A/R by aging bucket
- clearinghouse exceptions

These reports are readiness and work-management views. They do not replace
claim/payment reconciliation proof, and they must not imply real payer
connectivity while the MR2 pilot remains mock-backed.


## Agent3 MR2 Mock RCM Execution Plan - 2026-06-05

MR2 can complete without a real clinic by proving the RCM path against a seeded
PracticeForceOne demo practice and deterministic mock payer infrastructure.
The mock stack must be labeled as mock infrastructure everywhere evidence is
recorded, but it should use the same PracticeForceOne-owned workflow surfaces
that a real payer or clearinghouse would later feed.

### Mock RCM Integration Model

| Mock integration | PracticeForceOne-owned workflow proof | Existing app surface to reuse first |
| --- | --- | --- |
| Mock eligibility payer | 270/271 request and response tied to patient insurance and visit context | `util/mock/MockEligibilityService.script`, `/ui/eligibility.html`, `/ui/eligibility-queue.html`, `tests/uat/scenarios/eligibility-check.json` |
| Mock clearinghouse | 837 submission evidence, batch/control number, 999/277 status path | `util/mock/MockClearinghouseService.script`, `/ui/edi.html`, `/ui/edi-queue.html`, `tests/uat/scenarios/clearinghouse.json`, `tests/uat/scenarios/edi-submissions-management.json` |
| Mock claim status payer | 276/277 claim status updates driving submitted/rejected/paid style states | `util/mock/MockClaimStatusService.script`, `edi/parsers/EDI277Parser.script`, `bin/validate-edi-acknowledgment-runtime.ps1` |
| Mock ERA/payment payer | 835 import/manual payment proof updating PracticeForceOne claim balance | `edi/generators/Edi835Generator.script`, `edi/parsers/EDI835Parser.script`, `/ui/payments.html`, `tests/uat/scenarios/staging-seed-era-posting.json`, `tests/uat/scenarios/manual-payment-posting.json` |
| Mock denial payer | Denial/rejection creates Denial/Appeal or Kanban RCM work with CARC/RARC evidence | `/ui/denials.html`, `/ui/appeals.html`, `tests/uat/scenarios/denial-appeal.json`, `tests/uat/scenarios/workflow-edi-rejection.json` |
| Mock A/R aging | Submitted/partial/unpaid claim appears in A/R follow-up with assigned next action | `/ui/ar-followup.html`, `tests/uat/scenarios/full-revenue-cycle.json` |

### Agent3 Build Sequence

1. **RCM evidence inventory slice**: add a static/evidence guard that proves
 the MR2 mock stack has a complete eligibility -> claim -> clearinghouse ->
 status -> denial/payment -> A/R path using existing files and scenarios.
 This slice is included in the current MR2 release inventory through build `3.1.448+build.1245.b035090b56`; earlier build references in this checklist are historical provenance.
2. **Seeded MR2 RCM data slice**: extend staging seed data with a named MR2
 demo practice RCM packet: active patient, Medicare/primary/secondary
 insurance, scheduled appointment, signed/ready-for-coding encounter proxy
 where supported, claim draft/submitted claim, denial, payment, and A/R case.
3. **Mock RCM UAT slice**: add one MR2-specific UAT scenario that runs the
 seeded/mock path and records source ids: patient id, insurance id, claim id,
 EDI batch/control number, denial id, payment/trace id, and A/R work id.
 Local post-1198 work now makes the MR2 mock RCM scenario delegate to the
 full revenue cycle runtime proof before it can pass.
4. **Kanban RCM handoff slice**: coordinate with Agent2 so denial/A/R follow-up
 cards show source record, owner, status, next action, and mock trace id.
5. **Release evidence slice**: package the MR2 RCM UAT run with static proof,
 runtime proof, negative proof, and deploy-proof placeholders. Agent3 must
 not deploy until the user explicitly approves.

### First Implementable Code Slice

Recommended first Agent3 code slice after the dirty main workspace is safe:

**MR2-A3-RCM-001: Mock RCM evidence inventory and static guard.**

Owned files:

- `tests/ui/verify-mr2-mock-rcm-static.mjs`
- `tests/uat/scenarios/mr2-standalone-mock-rcm.json`
- `bin/validate-mr2-mock-rcm-evidence.ps1`
- `PracticeForceOneMR2StandaloneRCMChecklist.md` for the evidence note
- `PracticeForceOneMR2UATEvidenceMatrix.md` for the new scenario row

Read-only dependencies during implementation:

- `util/mock/MockEligibilityService.script`
- `util/mock/MockClearinghouseService.script`
- `util/mock/MockClaimStatusService.script`
- `edi/generators/Edi835Generator.script`
- `edi/parsers/EDI835Parser.script`
- `tests/uat/scenarios/full-revenue-cycle.json`
- `tests/uat/scenarios/clearinghouse.json`
- `tests/uat/scenarios/eligibility-check.json`
- `tests/uat/scenarios/manual-payment-posting.json`
- `tests/uat/scenarios/denial-appeal.json`

Verification for the first slice:

- `node --check tests/ui/verify-mr2-mock-rcm-static.mjs`
- `node tests/ui/verify-mr2-mock-rcm-static.mjs`
- `powershell -NoProfile -ExecutionPolicy Bypass -File bin/validate-mr2-mock-rcm-evidence.ps1`
- `git diff --check -- tests/ui/verify-mr2-mock-rcm-static.mjs tests/uat/scenarios/mr2-standalone-mock-rcm.json bin/validate-mr2-mock-rcm-evidence.ps1`

Do not change router code in this first slice. It should prove the existing mock
RCM assets and define the MR2 scenario contract before any runtime changes.

### MR2-A3-RCM-001 Static Evidence - 2026-06-05

Agent3 added the mock-RCM evidence contract and validator:

- `tests/uat/scenarios/mr2-standalone-mock-rcm.json`
- `tests/ui/verify-mr2-mock-rcm-static.mjs`
- `bin/validate-mr2-mock-rcm-evidence.ps1`

The proof is static/evidence-contract only. It confirms existing mock
eligibility, clearinghouse, claim-status, ERA/payment, denial, A/R, and release
evidence assets are present and that MR2 mock payer proof is explicitly not
production payer connectivity. No runtime behavior, router code, app deploy, or
production import was changed by this slice.

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Verified this is a retrospective reference/checklist for the DELIVERED MR2 milestone (MR2 delivered 2026-06-05 at build `3.1.448+build.1245.b035090b56`, per [PracticeForceOneMajorRelease2.md](PracticeForceOneMajorRelease2.md)); MR3-MR6 have since shipped (MR6 delivered 2026-06-22, live ~1953) and MR7 is the active backlog, live prod build now ~2048.
- Confirmed the referenced first-slice assets exist in the repo (jac2024/app/com/claimsprocessing/tests/uat/scenarios/mr2-standalone-mock-rcm.json plus the static-guard mjs and PowerShell validators), so the MR2-A3-RCM-001 evidence section is accurate.
- Corrected drift: added a top-of-page HISTORICAL RECORD banner clarifying MR2 is delivered and that in-body "current"/"MR2 build expectation" wording is milestone-relative, with a forward pointer to the active MR7 backlog. Preserved the original 2026-06-05 dates and the build `1245.b035090b56` provenance intact as the historical record (did NOT restamp them to the present-day live build). The line-221 build reference was already labeled "historical provenance" and was left as-is. No stale [[wikilinks]] were present.
