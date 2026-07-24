# PracticeForceOne Clinical Platform Scope

Review date: 2026-06-23
Last updated: 2026-06-23

## Purpose

This document defines the PracticeForceOne clinical platform scope and the path from the current ambulatory clinical layer to deeper EHR functionality. It describes PracticeForceOne itself, not a competitor comparison.

The "through MR2" snapshot below records the scope baseline established when this scope doc was first written. Release history has since advanced: MR2-MR5 are historical/delivered, MR6 was DELIVERED 2026-06-22 (wave-1 security + UX pillar + section-R audit), and MR7 is the active backlog (see [PracticeForceOneMR7Table](<PracticeForceOneMR7Table.md>)). The ambulatory clinical layer described here remains the current baseline; the "Clinical Depth Still Needed" table remains the forward map.

## Current Position Through MR2

PracticeForceOne is no longer only an RCM platform. Through MR2 it includes a working ambulatory clinical operations layer:

| Area | Current scope |
| --- | --- |
| Patient Portal | Registration, check-in, Medicare capture, insurance intake, card evidence, medication entry, allergy intake, and Dynamic Forms |
| Portal Users | Clinic-side review of portal users, registration submissions, submitted forms, and card evidence |
| Patient Chart | Portal packets, insurance evidence, medications, allergies, clinical follow-up tasks, encounter context, and Kanban return |
| Calendar | Appointment creation/modification, provider openings, scheduling context, and appointment-to-Kanban handoff |
| Kanban | Daily command center for registration review, scheduling, arrival, rooming, provider work, encounter signature, charge review, billing, blocked work, and follow-up |
| Encounter | Appointment-linked encounter workspace with save, sign, portal packet context, and charge-review handoff |
| Charge Review | CPT/HCPCS search, coding review, charge approval/return/hold, and claim handoff |
| RCM | Eligibility, authorization, claims, EDI, denials, appeals, payments, statements, ERA, A/R, reporting, and AI-assisted revenue workflows |
| Clinical follow-up | Care-plan-lite task creation, Kanban display, and task resolution |
| Evidence | MR2 static suite, release evidence package, UAT catalog, help coverage, and training/wiki documentation |

## What PracticeForceOne Already Provides

PracticeForceOne has the foundation needed for an ambulatory operations product:

1. Multi-tenant organization and practice model.
2. Patient, provider, payer, insurance, claim, payment, denial, appeal, document, and audit primitives.
3. Patient portal and portal user workflows.
4. Calendar and Kanban operating surfaces.
5. Encounter-to-charge-review pilot.
6. Coding, claim, denial, payment, statement, ERA, and reporting workflows.
7. AI-assisted administrative and revenue workflows with human review.
8. Static and UAT validation discipline.
9. JAC architecture and tenant-scoped API patterns.

## Ambulatory Clinical Scope

Current PracticeForceOne clinical scope is focused on patient-to-payment workflow:

1. Register the patient.
2. Capture insurance, Medicare, medications, allergies, and card evidence.
3. Review portal evidence in the clinic.
4. Schedule and modify appointments.
5. Check in the patient.
6. Work the patient through Kanban.
7. Open and complete encounter documentation.
8. Sign the encounter.
9. Review coding and charges.
10. Create and work claims.
11. Post payment, handle denial/appeal, statement, and close billing work.

This is a practical ambulatory workflow layer. It is not yet a full certified clinical system of record.

## Clinical Depth Still Needed

| Area | Post-MR2 depth |
| --- | --- |
| Structured vitals | Capture, trend, chart summary display, and encounter source |
| Problems | Longitudinal active/resolved problem list with diagnosis mapping |
| Allergies | Structured allergy/intolerance list with reaction, severity, and status |
| Medications | Longitudinal medication list with reconciliation history and e-prescribing-ready fields |
| Notes | Immutable signed notes, version history, amendments, and audit |
| Orders/results | Lab/imaging/order status, structured results, abnormal flags, result review, and portal release |
| Interoperability | FHIR/C-CDA/EHI-ready export and source-system reconciliation |
| Patient engagement | Secure messaging, results/documents release, statements/payment, and future refill/request workflows |
| Clinical governance | Clinical safety review for AI suggestions and decision-support boundaries |

## Scope Boundaries

MR2 intentionally does not claim:

1. Native e-prescribing or controlled-substance prescribing.
2. Full lab or imaging network integration.
3. Full inpatient workflows.
4. Certified EHR parity.
5. Full clinical decision support.
6. Broad specialty module depth.
7. Production interoperability certification.

## Strategic Direction

The near-term product identity is:

> PracticeForceOne is a clinical operations and revenue command center for ambulatory practices.

The value is not only charting. The value is the continuous workflow from patient intake to clean billing:

1. Fewer lost documents and card images.
2. Fewer duplicate work cards.
3. Better registration and check-in review.
4. Better handoffs from front desk to rooming to provider to billing.
5. Earlier visibility into missing documentation, insurance gaps, and coding issues.
6. Traceable billing outcomes from clinical source work.

## Architecture Rule

Clinical expansion must preserve JAC architecture:

1. Tenant-scoped APIs.
2. Prepared statements and approved router patterns.
3. Explicit audit coverage for PHI access and mutation.
4. Static validators and UAT scenarios for each behavior.
5. No direct UI-only state for source-of-truth workflow decisions.

## Related Documents

- [PracticeForceOneFullFeatures](<PracticeForceOneFullFeatures.md>)
- [PracticeForceOnePracticeEHRBuildPlan](<PracticeForceOnePracticeEHRBuildPlan.md>)
- [PracticeForceOneWorkflowDescription](<PracticeForceOneWorkflowDescription.md>)
- [PracticeForceOneMRMR2CompleteReleaseContents](<PracticeForceOneMRMR2CompleteReleaseContents.md>)
- [PracticeForceOneMR7Table](<PracticeForceOneMR7Table.md>)

---

## Review Epilog - 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classification: reference (clinical platform scope / forward EHR-depth map). Verified that all four linked sibling docs exist in ArchitectsCompanion.wiki/, that the ambulatory clinical scope described (portal -> kanban -> encounter -> charge review -> RCM) matches the current product, and that the JAC architecture rule (tenant-scoped APIs, prepared/approved router patterns, PHI audit) is still in force.
- Corrected the stale "through MR2" framing: added a release-history note that MR2-MR5 are historical/delivered, MR6 was DELIVERED 2026-06-22, and MR7 is the active backlog; refreshed Review date / Last updated from 2026-06-05 to 2026-06-23; converted the legacy bare wiki links to relative [Page](<Page.md>) form and added a link to PracticeForceOneMR7Table.
- No fabricated build numbers introduced; the doc carries no build/gate stamps to verify. The "Current Position Through MR2" and "Clinical Depth Still Needed" tables were left intact as the scope baseline / forward map per founder convention (no substantive content removed).
