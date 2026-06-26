# PracticeForceOne One-Pager

Review date: 2026-06-23
Last updated: 2026-06-23

Status: Current executive one-page summary. Live prod build is the value returned by `GET /api/health` (`<version>+build.<number>.<commit>`); most recent verified live build is ~2048 (MR7 M7-73 /api/health DB probe). MR6 delivered 2026-06-22; MR7 is the active backlog.

## PracticeForceOne

Every patient. Every task. Every claim. One platform.

PracticeForceOne is a standalone ambulatory clinic operating platform that connects patient access, portal review, scheduling, Patient Chart, Kanban, encounter workflow, coding, claims, denials, payments, A/R, patient balances, follow-up, management oversight, staging, audit, and administration.

## Who It Helps

| Audience | Value |
| --- | --- |
| Practice owner | Sees what is stuck today across patient flow and revenue cycle |
| Practice manager | Tracks blocked, stale, assigned, unassigned, and high-risk work |
| Front desk | Reviews registrations, schedules patients, marks arrival, resolves insurance exceptions |
| Clinical staff | Reviews check-in packets, rooms patients, reconciles medications, completes follow-up |
| Provider | Opens encounters, documents visits, signs notes, hands work to coding |
| Coder/biller | Searches CPT/HCPCS, reviews charges, scrubs claims, works denials and A/R |
| Administrator | Manages practices, users, payers, reference data, staging, audit, runtime logs, and settings |

## Core Modules

- Patient Portal: registration, email confirmation, kiosk/iPad check-in, forms, medication/allergy capture, Medicare and insurance card evidence.
- Portal Users: staff review, Review Registration, create/link chart, submitted evidence, medication evidence, card images, and duplicate prevention.
- Patient Chart: demographics, insurance, documents, portal forms, medications, allergies, problems, encounters, clinical follow-up, and review status.
- Calendar: provider availability, full-day slots, provider openings, create/modify appointment, and Kanban return focus.
- Kanban: source-record operating board from Patient Needs Appointment through Patient Balance Needed.
- Encounter: rooming, provider documentation, ready-to-sign, sign, undo-sign, corrected/superseded, and coding handoff.
- Charge Review: CPT/HCPCS search by code/description, multiple matches, NCCI, MUE, charge optimization, and ready-to-claim.
- RCM: claims, scrub, ready-to-submit, payer response, payments/ERA, denials/appeals, A/R, and patient balance.
- Admin/Ops: organizations, practices, users, providers, payers, reference data, clearinghouse, staging, UAT, audit, runtime logs, help, and security.

## Key Differentiators

- One command center for patient flow and revenue-cycle work.
- Source-record Kanban cards with clear next actions.
- Patient-submitted portal data is visible without bypassing staff review.
- Scheduling, arrival, check-in, rooming, provider documentation, signing, and coding remain distinct states.
- Medicare, primary, secondary, payer Other, Use Medicare, and card images are part of the insurance workflow.
- Medication and CPT/HCPCS search are dynamic, description-aware, and return multiple matches.
- Mock payer and staging workflows make demos, training, and UAT repeatable.
- AI-assisted coding, denial, appeal, and charge optimization features are governed by feature flags, audit, human review, and PHI controls.

## Current Release Status

The MR2 release inventory (historical/delivered) is documented in [PracticeForceOneMRMR2CompleteReleaseContents.md](<PracticeForceOneMRMR2CompleteReleaseContents.md>). MR3-MR6 are also delivered (MR6 delivered 2026-06-22: wave-1 security + UX pillar + section-R audit). MR7 is the active backlog ([PracticeForceOneMR7Table.md](<PracticeForceOneMR7Table.md>)). The full capability catalog is documented in [PracticeForceOneFullFeatures.md](<PracticeForceOneFullFeatures.md>).

Non-credentialed MR gates are complete for the delivered scope. Credentialed browser/API runtime UAT remains the final evidence boundary; deploys promote through a hermetic Cloud Build candidate that must pass the uat-characterize gate before going to 100% traffic.

Production payer connectivity, real-clinic cutover, full enterprise CPOE, e-prescribing, lab/imaging interfaces, surgical scheduling parity, hospital workflow parity, and broad external EHR integration remain future approval decisions.

---

## Review Epilog -- 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Verified the platform/module/differentiator narrative is accurate and evergreen; preserved prose and tone (this is a marketing one-pager).
- Corrected the stale build stamp (`3.1.448+build.1245.b035090b56`, deployed 2026-06-05) to point at the live source of truth (`GET /api/health`); current verified live build is ~2048.
- Corrected the release-status framing: MR2 (and MR3-MR5) are historical/delivered, MR6 delivered 2026-06-22, MR7 is the active backlog; replaced the "MR2 gates complete" boundary line with the current hermetic Cloud Build + uat-characterize promote gate, and added a relative link to PracticeForceOneMR7Table.md.
- Refreshed Review date / Last updated to 2026-06-23 (content re-verified).
