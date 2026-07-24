# PracticeForceOne UAT Seed Inventory

Review date: 2026-06-05
Last updated: 2026-06-05

## Purpose

This page defines the staging/UAT seed expectations needed to prove PracticeForceOne functionality through MR2. It is focused on deterministic test data for portal, scheduling, Kanban, chart, encounter, charge review, clinical follow-up, and RCM workflows.

## Seed Families Required For MR2

| Seed family | Required data |
| --- | --- |
| Organization/practice | At least one organization, multiple practices, admin users, staff users, providers, and practice settings |
| Patients | New patient, established patient, Medicare patient, commercial patient, secondary-coverage patient, patient with prior claim history |
| Portal users | Invited/registered user, submitted registration user, check-in-ready user, check-in-submitted user |
| Insurance | Medicare, commercial primary, secondary payer, Other payer case, inactive/terminated coverage case |
| Evidence files | Front/back insurance cards and Medicare card examples stored so preview and recall can be tested |
| Medications | Searchable medication reference rows and patient-entered medication examples with dose/frequency |
| Allergies | Patient-reported allergy examples for portal/check-in review |
| Calendar | Providers, appointment types, provider openings, scheduled appointment, modified appointment, resource/location context |
| Kanban | Cards seeded or derivable for Review Registration, Patient Scheduled, Patient Arrived, Rooming, Provider Encounter, Ready to Sign, Charge Review, Billing, Blocked Work, and Clinical Follow-Up |
| Encounter | Appointment-linked draft encounter, saved encounter, ready-to-sign encounter, signed encounter, and returned/correction example |
| Charge Review | Signed encounter with ICD/CPT context, returned charge, approved charge, and CPT/HCPCS reference data |
| RCM | Claims, claim lines, eligibility checks, authorizations, denials, payments, statements, ERA/remittance, and reporting examples |
| Clinical tasks | Open, completed, and canceled care-plan-lite follow-up tasks |
| Admin/onboarding | Multi-practice onboarding seed and role-based access examples |

## Critical Staging Data Requirements

1. CPT/HCPCS reference data must be populated in staging so Charge Review search returns multiple matches.
2. Medication reference data must support dynamic contains-style search wherever medicines are added.
3. Portal card evidence must include stored content, not only file names.
4. Portal check-in data must be linked to an existing appointment/patient workflow so duplicate-card prevention can be tested.
5. Patient names should be displayed consistently in clinic workflow, using the expected display convention for each surface.
6. Seed records must avoid real PHI.
7. Dates should be deterministic or refreshed so Kanban and Calendar tests do not age out.

## Scenario Seed Matrix

| Scenario | Purpose | Required seeds |
| --- | --- | --- |
| New patient registration | Prove portal registration to Review Registration | Portal user, demographics, Medicare, primary insurance, evidence images, medications, allergies |
| Registration review to arrival | Prove clinic review and Patient Arrived transition | Review Registration card, linked patient, optional appointment |
| Existing patient check-in | Prove check-in updates existing workflow | Portal user, appointment, existing patient chart, card evidence |
| Insurance edit | Prove save, Other payer, Medicare seed, and duplicate evidence suppression | Patient with Medicare and commercial/Other payer cases |
| Medication edit | Prove add and modify medication | Medication reference rows and existing patient medication |
| Encounter completion | Prove open, save, sign, return to Kanban | Appointment, patient, provider, encounter, portal packet |
| Charge review search | Prove dynamic CPT/HCPCS multi-match search | CPT/HCPCS staging table populated with office, evaluation, procedure, and HCPCS examples |
| Claim lifecycle | Prove billing completion | Approved charge, claim, payer, eligibility, payment/denial path |
| Clinical follow-up | Prove task create and resolve | Patient, provider, open clinical task |
| Multi-practice onboarding | Prove tenant-scoped admin workflow | Second practice and role-scoped users |

## Seed Validation Checklist

| Check | Expected result |
| --- | --- |
| Portal evidence content exists | Image preview succeeds from Portal Users, Patient Chart, and check-in review surfaces |
| CPT/HCPCS data exists | Search for words inside descriptions returns multiple choices |
| Medication data exists | Search by partial word returns multiple choices |
| Appointment linkage exists | Kanban cards can open appointment, chart, and encounter context |
| No duplicate active cards | Portal check-in updates the expected card instead of creating a duplicate |
| Tenant isolation holds | Same seed codes in different practices do not cross-display |
| RCM path completes | Approved charge can continue into claim/payment/denial workflow |

## Related Documents

- [PracticeForceOneWorkflowUATCoverage](<PracticeForceOneWorkflowUATCoverage.md>)
- [PracticeForceOneWorkflowUATCoverageProof](<PracticeForceOneWorkflowUATCoverageProof.md>)
- [PracticeForceOneMR2UATEvidenceMatrix](<PracticeForceOneMR2UATEvidenceMatrix.md>)
- [PracticeForceOnePracticeEHRBuildPlan](<PracticeForceOnePracticeEHRBuildPlan.md>)

---

## Review Epilog -- 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as a reference doc (UAT seed-data inventory / test-data spec). The seed-family, scenario-matrix, and validation-checklist content is evergreen and still accurate as a reference; no factual drift found in the seed expectations themselves.
- This page is scoped "through MR2"; MR2 is historical/DELIVERED (as are MR3-MR6; MR6 delivered 2026-06-22). The doc remains a valid retrospective seed spec and was not rescoped.
- Corrected the four "Related Documents" links from old bare-target wikilink style (e.g. `[Page](Page)`) to the canonical relative-markdown form `[Page](<Page.md>)`; all four targets were confirmed to exist in ArchitectsCompanion.wiki/.
- Left the "Review date: 2026-06-05 / Last updated: 2026-06-05" header fields unchanged since the body content was re-verified (not rewritten); the dated review is recorded here in the epilog instead.
