# PracticeForceOne

Review date: 2026-06-23
Last updated: 2026-06-23

Status: Current product documentation hub. Live prod build is ~`build.2048` (most recent LIVE+VERIFIED reference: MR7 M7-73 `/api/health` DB probe). The local generated build counter (`BUILD_NUMBER` / `build-manifest.json`) is a separate local counter and is NOT the live prod build. Always confirm the live build via `GET /api/health` (`version` plus the `provenance` block).

## What PracticeForceOne Is

PracticeForceOne is a standalone ambulatory clinic operating platform. It connects patient access, portal review, scheduling, Patient Chart, Kanban, encounter documentation, charge review, claims, payer response, payments, denials, A/R, patient balance, staging, audit, help, UAT, and administration.

It is not a billing-only application. Historical systems may be import/archive sources, but the current operating workflow runs in PracticeForceOne.

Release state (2026-06-23): MR2-MR6 are DELIVERED (their tables and worksheets below are retrospective records). MR6 was delivered 2026-06-22 (wave-1 security + UX pillar + section-R architecture audit). The active backlog is now MR7 ([PracticeForceOneMR7Table.md](PracticeForceOneMR7Table.md)) - in flight: CORS ALLOWED_ORIGINS allowlist, raw-SQL/exception-text client-leak closure, the `/api/health` DB probe (live build ~2048), an ops/incident runbook, and a README/doc de-stale pass.

## Documentation Starting Points

| Need | Start Here | What It Contains |
| --- | --- | --- |
| Complete release contents | [PracticeForceOneMRMR2CompleteReleaseContents.md](PracticeForceOneMRMR2CompleteReleaseContents.md) | Canonical inventory for all PracticeForceOne functionality through MR2 across portal, chart, calendar, Kanban, encounter, coding, RCM, staging, help, UAT, admin, and security |
| Full feature catalog | [PracticeForceOneFullFeatures.md](PracticeForceOneFullFeatures.md) | Detailed current product capability catalog and workflow state rules |
| Customer brochure | [PracticeForceOneBrochure.md](PracticeForceOneBrochure.md) | Customer-facing product explanation and value proposition |
| One-page summary | [PracticeForceOneOnePager.md](PracticeForceOneOnePager.md) | Executive product summary |
| Training hub | [PracticeForceOneTraining.md](PracticeForceOneTraining.md) | Role-based staff training path and exercises |
| Full user guide | [PracticeForceOneFullUserGuide.md](PracticeForceOneFullUserGuide.md) | Long-form operating guide entry point |
| Workflow user guide | [PracticeForceOneWorkflowUserGuide.md](PracticeForceOneWorkflowUserGuide.md) | Patient-to-payment workflow walkthrough |
| Active backlog (current) | [PracticeForceOneMR7Table.md](PracticeForceOneMR7Table.md) | MR7 - the live To-Do (security finish, architecture remediation, launch/toolchain backlog). MR2-MR6 are delivered. |
| MR2 roadmap (historical) | [PracticeForceOneMajorRelease2.md](PracticeForceOneMajorRelease2.md) | Standalone ambulatory release state, boundaries, and evidence (retrospective) |
| Kanban lane contract | [PracticeForceOneMR2DayBoardLaneContract.md](PracticeForceOneMR2DayBoardLaneContract.md) | Source-record lane, action, and invalid-state rules |
| UAT evidence matrix | [PracticeForceOneMR2UATEvidenceMatrix.md](PracticeForceOneMR2UATEvidenceMatrix.md) | Scenario, validator, and runtime evidence coverage |

## Product Promise

Every patient. Every task. Every claim. One platform.

PracticeForceOne gives a clinic one place to answer:

- Who is trying to register.
- Who is scheduled.
- Who has arrived.
- Who still needs check-in, rooming, insurance review, or provider documentation.
- Which encounters are ready to sign.
- Which charges are ready for coding.
- Which claims, denials, payments, balances, and follow-ups need work.
- Which work is blocked, assigned, stale, or unowned.

## Current Platform Pillars

### Patient Access And Portal

- Portal registration with clinic selection, patient identity, contact details, demographics, Medicare, primary insurance, secondary insurance, card evidence, medications, allergies, and Dynamic Forms.
- Email confirmation and staff-controlled activation.
- Appointment-specific portal/iPad/kiosk check-in.
- Patient-submitted evidence remains evidence until staff review.

### Portal Users

- Staff review queue for portal registrations, portal users, check-ins, submitted forms, insurance/card evidence, medications, establishment requests, and chart linking.
- Review Registration action for pending registration work.
- Create or link Patient Chart from portal registration.
- Duplicate-aware source-record handling.

### Patient Chart

- Demographics, contacts, Medicare, primary/secondary insurance, card images, portal forms, check-ins, medications, allergies, problems, documents, encounters, and clinical follow-up.
- Portal Forms Reviewed and Chart Reviewed states.
- Medication reconciliation and insurance editing.
- Return-to-Kanban focus.

### Calendar And Scheduling

- Provider availability and full-day 15-minute slots.
- Create Appointment and Save Appointment Changes workflows.
- Modify Appointment from Kanban when appointment context is missing or incorrect.
- Scheduling does not imply arrival or rooming.

### Kanban Command Center

- Source-record day board for front desk, clinical, provider, coding, billing, follow-up, blocked, and owner work.
- Lanes from Patient Needs Appointment through Patient Balance Needed.
- Right-pane actions for review, arrival, check-in, rooming, encounter, signing, coding, claims, denials, A/R, and follow-up.
- Duplicate card suppression and invalid-state protection.

### Encounter And Clinical Workflow

- Rooming, intake, provider documentation, save draft, ready-to-sign, sign, undo-sign, correction/supersession, and coding handoff.
- Portal form import into encounter notes through review workflow.
- Open Encounter from Ready To Sign Encounter.

### Coding, Claims, And Revenue Cycle

- CPT/HCPCS and ICD lookup.
- Dynamic description search with contains/all-token matching and multiple matches.
- NCCI, MUE, charge optimization, and ready-to-claim workflow.
- Claims, scrub, mock clearinghouse/payer workflow, payer response, payments/ERA, secondary billing, denials, appeals, A/R, patient balance, and reporting.

### Staging, Evidence, And Admin

- Seeded demo practice, reference-code seed/promote, import preview, clear/reset, UAT evidence, runtime logs, audit logs, organizations, practices, users, providers, payers, settings, and security controls.

## Current Release Boundary

The non-credentialed evidence is complete for the documented scope through MR6. Credentialed browser/API runtime UAT still requires `UAT_PASSWORD`. The hermetic Cloud Build deploy gate is the release source of truth; it is currently RED (196/197) only due to portal self-registration TEST-DATA drift (the fixed `uat-portal-fixed` account drifted to DB status `active`), not a code regression - live prod is safe.

Real production payer connectivity, real-clinic import/cutover, full enterprise CPOE, e-prescribing, lab/imaging interfaces, surgical scheduling parity, hospital workflow parity, and broad external EHR integration remain outside the current runtime dependency model unless explicitly approved (tracked as vendor-/founder-gated rows in the MR7 backlog).

## Architecture Constraint

Implementation plans must remain within JAC architecture. Router endpoints belong in `server/ClaimsProcessingRouter.script`; do not introduce forbidden service, repository, entity, or gateway layers.

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Verified release state against the MR tables and agent ground truth: MR2-MR6 are DELIVERED (MR6 closed 2026-06-22), and MR7 ([PracticeForceOneMR7Table.md](PracticeForceOneMR7Table.md)) is the active backlog. The doc previously framed the entire operating scope as "through MR2."
- Verified platform/deploy facts: the canonical deploy is the hermetic Cloud Build safe-canary gate (cloudbuild-deploy.yaml); the deploy gate is currently RED 196/197 only on portal self-registration test-data drift, not a code regression, and live prod is safe.
- Corrected the stale build stamp `3.1.448+build.1245.b035090b56`/2026-06-05 in the header. Live prod build is ~2048 (MR7 M7-73 /api/health DB probe, LIVE+VERIFIED); noted that the local `build-manifest.json` counter (1618) is a separate local counter, not the live build, and to confirm via `GET /api/health`.
- Refreshed the Review/Last updated dates to 2026-06-23; added an "Active backlog (current)" row pointing to the MR7 table and re-labeled the MR2 roadmap link as historical/retrospective.
- Updated the Current Release Boundary section to reflect post-MR6 / MR7-active scope and the gate-as-source-of-truth framing. Existing relative markdown links were already in the correct `[Page](Page.md)` form (no [[wikilinks]] found).
