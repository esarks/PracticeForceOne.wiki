# PracticeForceOne Clinical Data Depth

Review date: 2026-06-23
Last updated: 2026-06-23

> Status note (2026-06-23): MR2-MR6 are all DELIVERED; MR7 is the active backlog
> ([PracticeForceOneMR7Table](<PracticeForceOneMR7Table.md>)). Since this page was
> first written (through MR2), the MR4 clinical-domain work shipped the structured
> longitudinal vitals/problems/allergies/medications tables that the lower sections
> originally listed as "still needed." Those rows are corrected below; note versions,
> amendments, orders/results, flowsheets, and FHIR/C-CDA interoperability remain
> genuinely future depth.

## Purpose

This page describes the clinical data depth currently present and the planned data depth still needed. It separates working PracticeForceOne behavior from future clinical record depth so the product docs do not overstate what has shipped.

## Current Clinical Data

| Data area | Current depth |
| --- | --- |
| Patient identity | Patient demographic and portal registration data are captured and displayed in clinic review and chart surfaces |
| Insurance | Medicare, primary insurance, secondary insurance, payer, plan, plan type, member ID, subscriber details, and card evidence are captured and reviewed |
| Portal forms | Registration and check-in submissions are retained as portal forms/evidence for staff review |
| Medications | Patient-reported medications can be searched, entered with dose/frequency, added only after required data is present, and reviewed from chart/check-in context |
| Allergies | Allergy intake is part of the portal/check-in clinical packet and can be reviewed by staff |
| Encounters | Appointment-linked encounters carry patient, provider, appointment, and practice context; notes can be saved and signed into billing workflow |
| Clinical follow-up | Care-plan-lite tasks are stored in `clinical_tasks`, shown in Patient Chart/Kanban context, and can be resolved |
| Charge context | Signed encounter state feeds charge review and claim workflow |

## Data Safety Rules (MR2 baseline)

1. Portal-submitted data is evidence for staff review until accepted into trusted chart context.
2. Card images and file names must both resolve to stored evidence; a file name without recallable content is incomplete.
3. Medication additions require medication details before the Add medication action is enabled.
4. Insurance save actions must persist and close only after a successful backend save.
5. Encounter save/sign must never lose patient or appointment context.
6. Duplicate portal evidence should be suppressed or grouped so the chart does not show repeated identical Portal Insurance Evidence rows.
7. Signed clinical work must feed billing through explicit charge-review state.

## Longitudinal Clinical Depth -- Shipped In MR4

The MR4 clinical-domain work landed structured longitudinal tables (see
`jac2024/app/com/claimsprocessing/util/ClinicalDataSchema.script` and the
read endpoints in `util/PatientRoutes.script`). These areas are no longer future work:

| Data area | Shipped depth |
| --- | --- |
| Vitals | `encounter_vitals`: structured height, weight, BMI, blood pressure, temperature, heart rate, respiratory rate, oxygen saturation, pain score, taken_at timestamp, and source encounter, practice/patient tenant-scoped |
| Problems | `patient_problems`: longitudinal problem list with diagnosis code, status, onset, resolution, severity, notes, and optional source encounter |
| Allergies | `patient_allergies`: structured substance, substance code, reaction, severity, type, status, onset, and optional source encounter |
| Medications | `patient_medications`: longitudinal list with RxNorm/NDC columns, status, source, dose, route, frequency, quantity, refills, start/end dates |

## Longitudinal Clinical Depth Still Needed

The following data areas remain future depth work:

| Data area | Required future depth |
| --- | --- |
| Medication reconciliation | Reconciliation history layered on the shipped `patient_medications` table |
| Note versions | Draft and signed note versions with immutable signed snapshots |
| Amendments | Additive signed amendments with reason, signer, timestamp, and audit trail |
| Orders/results | Lightweight order/result tracking should grow into structured lab/imaging order, result, abnormal flag, correction, and portal-release workflows |
| Flowsheets | Longitudinal clinical measurements and result trends |
| Interoperability | FHIR/C-CDA/EHI-ready mapping for USCDI clinical data |

## Recommended Data Model Direction

| Entity | Direction |
| --- | --- |
| `encounters` | Keep as the visit anchor for appointment-linked clinical work |
| `clinical_tasks` | Keep for care-plan-lite and follow-up task lifecycle |
| Vitals | Add encounter-scoped rows with patient/practice tenant scope |
| Problems/allergies/medications | Add patient-scoped longitudinal tables with optional source encounter |
| Note versions | Add version records rather than mutating signed note text |
| Amendments | Add separate amendment records linked to signed note and encounter |
| Portal evidence | Keep staged evidence and acceptance state distinct from trusted chart facts |

## Verification Requirements For Future Data Work

1. Tenant scope must be proven for every clinical endpoint.
2. PHI access must be audited.
3. Signed-note mutation must be blocked.
4. Portal-to-chart acceptance must be explicit.
5. Static validators must assert UI controls, endpoint contracts, and evidence flows.
6. Runtime UAT must cover entry, edit, save, recall, and Kanban/chart handoff behavior.

## Related Documents

- [PracticeForceOnePracticeEHRCapabilities](<PracticeForceOnePracticeEHRCapabilities.md>)
- [PracticeForceOnePracticeEHRBuildPlan](<PracticeForceOnePracticeEHRBuildPlan.md>)
- [PracticeForceOneMRMR2CompleteReleaseContents](<PracticeForceOneMRMR2CompleteReleaseContents.md>)
- [PracticeForceOneFullUserGuide](<PracticeForceOneFullUserGuide.md>)

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Verified against repo evidence: `util/ClinicalDataSchema.script` defines structured `encounter_vitals`, `patient_problems`, `patient_allergies`, and `patient_medications` tables with the exact columns this page had listed under "still needed," and `util/PatientRoutes.script` exposes read endpoints over them — so that depth shipped in the MR4 clinical-domain work and is no longer future.
- Corrected drift: refreshed the header dates (2026-06-05 -> 2026-06-23), added an MR-state status note (MR2-MR6 delivered, MR7 active), retitled the MR2-scoped sections, split the longitudinal table into a "Shipped In MR4" section (vitals/problems/allergies/medications) and a trimmed "Still Needed" section (med reconciliation, note versions, amendments, orders/results, flowsheets, FHIR/C-CDA), and converted the four bare `[[wikilink]]`-style related-document links to relative `[Page](<Page.md>)` form.
- Flag for founder: note versions and amendments remain DDL-absent in `ClinicalDataSchema.script` (no `note_versions`/`amendments` tables found), consistent with leaving them in "still needed." No build numbers were stamped on this reference page.
