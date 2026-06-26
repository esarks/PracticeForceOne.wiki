# PracticeForceOne Workflow Inventory

Review date: 2026-06-23
Last updated: 2026-06-23

Status: Current workflow inventory for the PracticeForceOne patient-to-payment platform. The workflow families below are evergreen; the MR/MR2 release era is delivered. As of 2026-06-23 the delivered baseline runs through MR6 (delivered 2026-06-22) and MR7 is the active backlog ([PracticeForceOneMR7Table.md](PracticeForceOneMR7Table.md)).

Canonical sources:

- [PracticeForceOneFullFeatures.md](PracticeForceOneFullFeatures.md)
- [PracticeForceOneMRMR2CompleteReleaseContents.md](PracticeForceOneMRMR2CompleteReleaseContents.md)
- [PracticeForceOneWorkflowUserGuide.md](PracticeForceOneWorkflowUserGuide.md)
- [PracticeForceOneKanban.md](PracticeForceOneKanban.md)

## Inventory Purpose

This page lists the major workflows PracticeForceOne currently owns or represents. It should be read as a workflow inventory, not a historical route/API count.

PracticeForceOne is a standalone ambulatory operating platform. The inventory starts at patient access and ends at payment, denial, A/R, or patient-balance follow-up.

## Workflow Families

| Workflow Family | Current Scope | Primary Surfaces |
| --- | --- | --- |
| Patient access | Portal registration, email confirmation, clinic selection, patient identity, demographics, contact information | Patient Portal, Portal Users |
| Portal check-in | Appointment-specific check-in, kiosk/iPad code flow, visit reason, symptoms, forms, Medicare, insurance, medications, allergies | Patient Portal, Portal Users, Patient Chart, Kanban |
| Portal review | Staff review of registrations, submitted forms, check-ins, insurance/card evidence, medication evidence, chart creation/linking | Portal Users, Patient Chart, Kanban |
| Patient Chart | Demographics, insurance, Medicare, card evidence, forms, medications, allergies, problems, documents, encounters, follow-up | Patient Chart |
| Medicare and insurance | Medicare ID/card, primary/secondary insurance, payer Other, Use Medicare, subscriber fields, verification | Portal, Portal Users, Patient Chart, Kanban, Claims |
| Medication reconciliation | Portal medication rows, Patient Chart medication add/edit, Encounter medication review, source/status boundaries | Portal, Patient Chart, Encounter |
| Scheduling | Provider availability, full-day slots, openings, appointment create/modify, Kanban return focus | Calendar, Kanban |
| Kanban command center | Source-record board from scheduling through RCM follow-up, owner views, blocked summaries, right-pane actions | Kanban |
| Rooming and intake | Check-in, Ready For Rooming, rooming/intake in progress, medication/allergy/form review | Kanban, Patient Chart, Encounter |
| Provider encounter | Provider documentation, save draft, ready-to-sign, sign, undo-sign, correction/supersession | Encounter, Kanban |
| Clinical follow-up | Care-plan-lite, order follow-up, result review, procedure readiness, task complete/cancel | Patient Chart, Kanban |
| Coding and Charge Review | ICD/CPT/HCPCS search, description matching, multiple results, NCCI, MUE, charge optimization | Charge Review, Encounter, Kanban |
| Claims | Claim draft/review, scrub, ready-to-submit, submission state, claim-line context | Claims, Claim Review, Kanban |
| Payer response | Mock clearinghouse, mock payer, accepted/rejected/pending/paid/denied response states | EDI, Claims, Kanban |
| Payments and ERA | Payment posting, ERA review, adjustments, patient responsibility, secondary billing context | Payments, Remittance, Claims |
| Denials and appeals | Denial reason, CARC/RARC context, appeal action, owner, age, amount, worklist routing | Denials, Appeals, Kanban |
| A/R and patient balance | A/R follow-up, patient responsibility, statement/payment follow-up | A/R, Patient Balance, Kanban |
| Staging and import | Seeded demo practice, reference-code population, import preview, promote, clear/reset | Staging |
| Evidence and UAT | Scenario catalog, static validators, runtime wrapper, release evidence, blocked credential evidence | UAT, Staging, Runtime Logs |
| Admin and security | Organizations, practices, users, providers, payers, settings, audit, runtime logs, tenant isolation | Admin, Audit, Runtime Logs |

## Patient-To-Payment Flow

```text
Portal or staff intake
-> Portal Users review
-> Patient Chart creation or linking
-> Calendar scheduling
-> Kanban day-board tracking
-> arrival and check-in
-> rooming and intake
-> provider encounter
-> ready-to-sign and signature
-> Charge Review and coding
-> claim/mock clearinghouse
-> payer response
-> payment, denial, A/R, or patient balance follow-up
```

## Kanban State Inventory

| Lane | Workflow Meaning |
| --- | --- |
| Patient Needs Appointment | Scheduling request exists and appointment context is missing |
| Patient Scheduled | Appointment exists and patient has not arrived |
| Needs Pre-Check-In | Appointment needs check-in packet |
| Review Registration | Portal registration needs staff review |
| Patient Arrived | Patient has arrived but has not completed downstream readiness |
| Insurance Exception | Insurance, eligibility, payer, or subscriber issue blocks progress |
| Ready For Rooming | Patient is checked in and ready for intake |
| Rooming / Intake In Progress | Intake is active |
| Ready For Provider | Provider can begin encounter |
| Provider Encounter In Progress | Provider documentation is active |
| Clinical Follow-Up | Follow-up task, order/result review, or procedure-readiness work is active |
| Provider Documentation Incomplete | Encounter documentation needs completion |
| Ready To Sign Encounter | Encounter is ready for provider signature |
| Ready For Coding | Signed/ready documentation needs coding |
| Ready To Claim | Charge work is claim-ready |
| Ready To Submit | Claim is ready to submit |
| Payer Response | Submitted claim has pending or received payer response |
| Denial / Appeal Needed | Denial or appeal work is required |
| A/R Follow-Up | Outstanding balance needs owner follow-up |
| Patient Balance Needed | Patient responsibility needs statement/payment work |

## Source-Record Rules

- Portal registration creates staff review work, not automatic chart authority.
- Portal check-in creates packet review work without duplicate active cards.
- Calendar creates and modifies appointments; it does not imply arrival, rooming, or provider-ready state.
- Kanban cards reflect source records and should not be manually dragged between invalid states.
- Encounter signing bridges provider documentation to coding.
- Charge Review bridges signed documentation to claims.
- Claims and RCM work remain first-class operational work, not only reports.

## Evidence Coverage

The MR2 release evidence baseline (retrospective record, MR2 delivered) covered:

- Ten packaged release-evidence scenario contracts.
- One readiness contract.
- Eleven validators.
- Eighteen non-credentialed static suite steps.
- Runtime UAT wrapper for registered MR2 browser/API scenarios.
- Blocked evidence output when `UAT_PASSWORD` is absent.

Credentialed browser/API runtime UAT remains the evidence boundary for each release.

Current state (2026-06-23): evidence has since advanced well past the MR2 baseline. The deploy gate now runs the hermetic Cloud Build `uat-characterize` gate (build the JAC data layer + router in a Linux container, deploy a no-traffic candidate, characterize, promote to 100% only on green) via `app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml`; the legacy PC path (`bin/ci-deploy.ps1` / `enqueue-deploy.ps1`) is BREAK-GLASS ONLY. Day-in-the-Life (DLP) v2 journeys exercise the full kanban lane set through a reusable headless-Chrome CDP harness (`tests/ui`), and the dashboard invariant deploy-gate (tile counts == kanban card counts) is green. See [PracticeForceOneMR7Table.md](PracticeForceOneMR7Table.md) and [PracticeForceOneWorkflowUATCoverageProof.md](PracticeForceOneWorkflowUATCoverageProof.md) for the current authoritative evidence.

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Verified this is a reference workflow inventory: the workflow families, patient-to-payment flow, kanban state inventory, and source-record rules are evergreen and remain accurate to the current platform; the four canonical-source links all resolve to live wiki pages.
- Corrected drift: refreshed the stale Review/Last-updated dates (2026-06-05 -> 2026-06-23); reframed the "MR/MR2 release scope" status line to note the delivered baseline now runs through MR6 (delivered 2026-06-22) with MR7 the active backlog; reframed the "Evidence Coverage" section so the MR2 evidence list reads as a delivered retrospective record and added a current-state paragraph (hermetic Cloud Build uat-characterize gate is canonical, legacy ci-deploy.ps1 path is break-glass-only, DLP v2 + dashboard invariant gate).
- Flagged for founder: the "Kanban State Inventory" table here lists 20 workflow-meaning lanes, but the canonical board count is 22 lanes (per PracticeForceOneKanban.md / DLP v2). Left the table as-is rather than fabricate lane rows; founder may want to reconcile this inventory against the canonical 22-lane board.
