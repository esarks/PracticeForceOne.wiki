# PracticeForceOne Clinical Deep Dive

Review date: 2026-06-23
Last updated: 2026-06-23

## Purpose

This page is the deep dive for PracticeForceOne Clinical. It was first written as the MR2 clinical-surface snapshot; the clinical, portal, scheduling, Kanban, encounter, charge-review, and RCM handoff surface described here has since been extended and hardened through the MR3-MR6 releases (MR6 delivered 2026-06-22), with MR7 the active backlog. It describes that surface without framing the product as a clone of another system.

## Product Thesis

PracticeForceOne Clinical is an ambulatory operations layer that connects patient intake, clinic workflow, encounter completion, charge review, and billing. Its advantage is the continuous patient-to-payment workflow:

1. Patient submits registration and check-in data.
2. Clinic reviews the evidence and schedules or modifies the appointment.
3. Kanban shows the real state of the operating day.
4. Patient Chart gives staff and providers portal, insurance, medication, allergy, and encounter context.
5. Encounter completion creates charge-review work.
6. Charge Review creates clean billing work.
7. The existing RCM platform handles claims, denials, payments, statements, and reporting.

## Clinical Surface (MR2 baseline; extended through MR6)

The table below records the MR2 clinical-surface baseline. Subsequent releases extended it: MR6 (delivered 2026-06-22, prod build ~1953) added wave-1 security (staff account-lockout, auth/tenancy middleware, security headers) and the launch-readiness UX pillar (sticky patient context, sidebar persistence, Kanban card "Events" view, Encounters list, encounter->appointment attach, configurable field-hint highlight). MR7 (active) continues hardening (CORS allowlist, raw-SQL/error-text client-leak closure, /api/health DB probe).

| Surface | Current behavior |
| --- | --- |
| Patient Portal | Registration, check-in, Medicare, primary/secondary insurance, card images, medication entry, allergy intake, Dynamic Forms, and patient-facing guidance |
| Portal Users | Staff review of portal users, registration submissions, form packets, card evidence, activation/linking, and clinic handoff |
| Patient Chart | Identity, portal packets, submitted forms, insurance evidence, medications, allergies, clinical follow-up, encounter context, and return-to-Kanban support |
| Calendar | Appointment creation and modification, provider openings, scheduling context, and Kanban handoff |
| Kanban | Source-record day board for registration review, scheduled work, arrival, rooming, provider workflow, ready-to-sign, charge review, billing, blocked work, and clinical follow-up |
| Encounter | Appointment-linked workspace with portal context, save/sign behavior, and charge-review handoff |
| Charge Review | CPT/HCPCS search, coding review, charge approval/return/hold, and claim handoff |
| Clinical follow-up | Care-plan-lite tasks created from Patient Chart and worked from Kanban |
| RCM | Eligibility, authorizations, claims, EDI, denials, appeals, payments, statements, ERA, A/R, reporting, and AI-assisted revenue work |

## Workflow Design

PracticeForceOne Clinical is designed around source-record state:

1. Portal submissions create reviewable evidence.
2. Review Registration remains distinct from Patient Arrived.
3. Portal check-in updates the existing appointment/patient workflow instead of creating duplicate cards.
4. Kanban lane placement derives from patient, appointment, encounter, charge, claim, and task state.
5. Encounter save/sign must preserve patient, appointment, provider, encounter, and practice context.
6. Charge review and billing are downstream of completed clinical work.

## User Roles

| Role | Main work |
| --- | --- |
| Front desk | Registration review, insurance evidence, scheduling, arrival, appointment modification, and portal check-in review |
| Clinical staff | Rooming, medication/allergy review, intake packet review, and clinical follow-up tasks |
| Provider | Chart review, encounter documentation, signing, and clinical follow-up |
| Coder/biller | Charge review, coding, claim creation, denial/payment/statement work, and revenue follow-up |
| Manager/owner | Blocked work, day-board state, operating risk, RCM performance, and training readiness |
| Patient | Portal registration, check-in, evidence upload, medication entry, and practice-facing forms |

## Clinical Boundaries

MR2 delivers an ambulatory workflow pilot, not full clinical system depth. The following remain future depth:

1. Structured vitals and flowsheets.
2. Longitudinal problems.
3. Structured allergies.
4. Longitudinal medication reconciliation history.
5. Immutable note versioning and amendments.
6. Orders/results with lab and imaging integrations.
7. Native e-prescribing and controlled-substance workflows.
8. Certification-grade interoperability export.
9. Full clinical decision support.

## Runtime Proof Boundary

Static MR2 evidence is present. Runtime closure still requires credentialed browser/API proof for:

1. Portal registration to Review Registration.
2. Portal check-in to existing Kanban card.
3. Insurance card image preview and recall.
4. Insurance edit save and Other payer behavior.
5. Patient Arrived lane movement and focus.
6. Encounter open, save, sign, and return.
7. CPT/HCPCS dynamic multi-match search with populated staging data.
8. End-to-end encounter-to-billing completion.

## Related Documents

- [PracticeForceOneEHR](<PracticeForceOneEHR.md>)
- [PracticeForceOnePracticeEHRBuildPlan](<PracticeForceOnePracticeEHRBuildPlan.md>)
- [PracticeForceOnePracticeEHRCapabilities](<PracticeForceOnePracticeEHRCapabilities.md>)
- [PracticeForceOneWorkflowDescription](<PracticeForceOneWorkflowDescription.md>)
- [PracticeForceOneFullFeatures](<PracticeForceOneFullFeatures.md>)

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Verified against current truth: this is a reference/narrative description of the clinical surface; the clinical, portal, scheduling, Kanban, encounter, charge-review and RCM-handoff content remains substantively accurate. Confirmed the platform framing (Cloud Run + Cloud SQL Postgres, hermetic Cloud Build deploy) is not contradicted here. Confirmed MR6 DELIVERED (2026-06-22, prod build ~1953) and MR7 active against PracticeForceOneMR6Table.md / PracticeForceOneMR7Table.md.
- Corrected: refreshed the Review/Last-updated dates to 2026-06-23; reframed the stale "current deep dive through MR2" purpose and the "Current MR2 Clinical Surface" heading to note the surface is the MR2 baseline since extended/hardened through MR3-MR6 (delivered) with MR7 active, and added a short MR6/MR7 extension note above the surface table; converted the five Related-Documents wikilinks from [Page](Page) to the relative [Page](<Page.md>) convention (all five targets verified to exist).
- Flagged: no specific live build number was fabricated; build references are stated as approximate (~1953). The MR2 "Clinical Boundaries" / "Runtime Proof Boundary" sections were left as the MR2 retrospective record and not re-verified item-by-item against current runtime state; if the founder wants this page promoted to a full current-surface deep dive (rather than an MR2 baseline + extension note), those two sections should be re-walked against the live app.
