# PracticeForceOne Clinical Capabilities

Review date: 2026-06-05
Last updated: 2026-06-05

## Purpose

This page is the capability reference for the PracticeForceOne clinical platform as captured at the MR2 baseline. It describes what the product does across patient access, scheduling, charting, encounter, Kanban, clinical follow-up, and RCM handoff. The clinical-capability surface described here remains accurate; note that as of 2026-06-23 the release line has advanced well beyond MR2 (MR3-MR6 delivered, MR7 active), so the "through MR2" scoping below is a historical baseline, not the live release state. Later releases (MR6 wave-1 security + UX pillar) hardened these surfaces but did not retire the capabilities listed here.

## Capability Map

| Capability area | Current PracticeForceOne behavior through MR2 |
| --- | --- |
| Patient registration | Portal registration captures patient identity, demographics, Medicare information, primary and secondary insurance, card images, medications, allergies, and intake responses for staff review |
| Portal users | Submitted registration creates a portal user and a clinic-side review item; staff can open the portal user record and review submitted evidence |
| Portal check-in | Existing portal users can complete check-in, update insurance and medication information, and submit evidence for clinic review before the visit |
| Insurance evidence | Insurance card files are sent from portal workflow to the EHR evidence surface, stored as named evidence, and recalled for staff review |
| Medicare support | Medicare capture includes the MBI guidance text, Medicare ID, and Use Medicare behavior for primary insurance seeding |
| Medication intake | Medication search supports dynamic matching; Add medication remains disabled until required medication information is entered |
| Patient Chart | The chart consolidates patient identity, portal forms, insurance evidence, medication and allergy context, encounter context, and follow-up items |
| Insurance editing | Staff can edit insurance from Patient Chart, select payer including Other, enter payer details, and save back to patient insurance records |
| Calendar | Staff can create and modify appointments, use provider openings, and move appointments into clinic workflow |
| Kanban | The board is the operating command center for registration review, scheduling, arrival, rooming, provider encounter, ready-to-sign, charge review, billing, blocked work, and follow-up |
| Arrival and rooming | Patient Arrived and downstream workflow actions move cards by source state rather than by disconnected labels |
| Encounter | Encounter workspace opens with patient and appointment context, imports portal packet details into note context, supports save/sign, and returns to Kanban |
| Charge review | Signed encounter work can move to Charge Review; CPT/HCPCS search supports description-based dynamic selection |
| Claims lifecycle | Existing RCM workflows handle claim creation, submission, status, denials, payments, statements, ERA/payment posting, and reporting |
| Clinical tasks | Care-plan-lite follow-up tasks can be created from Patient Chart and worked from Kanban |
| Admin | Multi-practice onboarding, practice users, settings, and help/training surfaces support the operational build |
| Evidence | MR2 static suite, UAT catalog, release evidence package, and wiki docs provide release traceability |

## Clinical Chart Capabilities

PracticeForceOne currently supports a practical ambulatory charting layer rather than a full certified EHR:

1. Patient banner and identity context.
2. Portal registration and check-in evidence review.
3. Insurance records and card evidence.
4. Medication and allergy intake context.
5. Encounter access from appointment and Kanban workflow.
6. Portal form import into encounter context.
7. Clinical follow-up task list.
8. Chart-to-charge handoff through encounter signing.

Planned depth beyond MR2 includes richer vitals, problems, longitudinal flowsheets, note amendment history, orders/results, e-prescribing integration, and formal interoperability export.

## Front Desk And Operations Capabilities

| Workflow | Current support |
| --- | --- |
| Register patient | Portal registration and Review Registration queue |
| Schedule appointment | Calendar and appointment modification |
| Check in patient | Portal check-in and Kanban workflow |
| Arrive patient | Patient Arrived action from the card right pane |
| Room patient | Rooming and intake lane sequence |
| Start provider encounter | Provider encounter workspace from Kanban |
| Sign encounter | Ready-to-sign encounter state and charge-review handoff |
| Resolve blocked work | Owner/admin views and blocked-work summaries |
| Complete billing | Existing claim, denial, payment, statement, and reporting workflows |

## RCM Capabilities

The clinical build sits on top of the existing RCM engine:

1. Eligibility and insurance workflow foundations.
2. Claim creation and claim line management.
3. Claim submission and status tracking.
4. Denials and appeal workflows, including AI-assisted reason support.
5. Payments, ERA handling, and patient statements.
6. Charge review, coding support, NCCI/MUE-style charge optimization concepts, and chart-to-cash traceability.
7. Operational reporting and owner visibility.

## Current Boundaries

These areas are not complete clinical production depth as of MR2:

| Area | Current boundary |
| --- | --- |
| e-prescribing | Medication capture and reconciliation exist; native eRx/EPCS is not implemented |
| Labs and imaging | Lightweight order/result tracking is scoped; full lab/imaging network integration is not implemented |
| Vitals/problems/flowsheets | Design exists; full longitudinal clinical data depth remains a future slice |
| Interoperability | FHIR/C-CDA/EHI export readiness is planned; full certification-grade coverage is not complete |
| Telehealth | Visit type support may exist in scheduling context; full video integration is not implemented |
| Runtime UAT | Static MR2 evidence passes; credentialed runtime proof remains required for full closure |

## Related Documents

- [PracticeForceOneFullFeatures](<PracticeForceOneFullFeatures.md>)
- [PracticeForceOnePracticeEHRBuildPlan](<PracticeForceOnePracticeEHRBuildPlan.md>)
- [PracticeForceOnePracticeEHRClinicalDataDepth](<PracticeForceOnePracticeEHRClinicalDataDepth.md>)
- [PracticeForceOnePracticeEHRFeatureImplementationChecklist](<PracticeForceOnePracticeEHRFeatureImplementationChecklist.md>)

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Verified this is a reference doc (clinical capability map) anchored to the MR2 baseline; the capability descriptions (portal registration/check-in, insurance evidence, chart, encounter, Kanban, RCM handoff, clinical follow-up) remain substantively accurate and consistent with the sibling ClinicalDataDepth page.
- Corrected the Related Documents links from bare wikilink-style `[Page](Page)` to relative `[Page](<Page.md>)` form, and clarified in the Purpose that "through MR2" is a historical baseline: as of 2026-06-23 MR3-MR6 are delivered and MR7 is active, so this is not the live release ceiling.
- Left the "Planned depth beyond MR2" and "Current Boundaries" sections (eRx/EPCS, full labs/imaging, longitudinal vitals/problems/flowsheets, FHIR/C-CDA/EHI certification, telehealth video) intact — ground truth shows MR7 is closing security/raw-SQL and ops items, not clinical-depth features, so these boundaries still hold.
- Left the header `Review date` / `Last updated: 2026-06-05` unchanged since the full clinical-claim set was not re-verified line by line; flagging that these dates predate MR3-MR6 if the founder wants them refreshed after a deeper clinical re-verification.
