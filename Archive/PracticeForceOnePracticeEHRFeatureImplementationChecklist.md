# PracticeForceOne Clinical Feature Implementation Checklist

Review date: 2026-06-05
Last updated: 2026-06-05

> NOTE (2026-06-23 truth-pass): This checklist is an MR2-era snapshot. As of 2026-06-23, MR2 through MR6 are all DELIVERED (MR6 delivered 2026-06-22, live build ~1953) and MR7 is the active backlog (see [PracticeForceOneMR7Table](<PracticeForceOneMR7Table.md>)). Many rows below marked "Partial / Runtime pending" reflect MR2-vintage state and have since advanced through later MRs; treat the per-row statuses as historical-as-of-MR2 unless re-verified. The body has not been re-scored row-by-row in this pass.

## Purpose

This checklist tracks clinical, portal, calendar, Kanban, encounter, and RCM-handoff functionality delivered up to and including MR2. It is current-state documentation, not an aspirational market matrix.

Status values:

| Status | Meaning |
| --- | --- |
| Done | Implemented and part of the current product surface |
| Partial | Implemented foundation exists but workflow depth or runtime proof still needs work |
| Static verified | Covered by non-credentialed static evidence |
| Runtime pending | Needs credentialed browser/API UAT |
| Future | Outside the current MR2 delivery boundary |

## Patient Access And Portal

| Feature | Current status | Notes |
| --- | --- | --- |
| Portal registration | Partial, runtime pending | Creates portal user and Review Registration work; credentialed end-to-end proof remains required |
| Portal check-in | Partial, runtime pending | Existing users can submit check-in packet; duplicate-card prevention and review notification behavior require runtime proof |
| Medicare capture | Done | Medicare ID/MBI guidance and Use Medicare behavior are part of the MR2 workflow |
| Primary/secondary insurance capture | Partial | Payer, plan, plan type, member ID, subscriber details, and evidence flow are supported; save/edit behavior is under active hardening |
| Insurance card images | Partial, runtime pending | Portal sends images to EHR evidence; staff preview and recall must be proven in runtime |
| Medication entry | Done | Search, dose/frequency entry, and disabled Add medication until required data exists |
| Allergy entry | Partial | Intake and review context exists; deeper structured allergy table is future work |
| Dynamic forms | Partial | Forms flow into portal packet/review surfaces; broader template administration is future work |

## Front Desk, Calendar, And Kanban

| Feature | Current status | Notes |
| --- | --- | --- |
| Appointment creation | Done | Calendar supports appointment creation |
| Appointment modification | Done | Modify appointment path exists and should preserve expected workflow state |
| Provider openings | Static verified | Provider openings and scheduling contract are covered by static evidence |
| Patient arrival | Partial, runtime pending | Patient Arrived button must move card to Patient Arrived lane and focus it |
| Registration review | Partial | Review Registration right-pane workflow exists; arrival and appointment-link actions are being hardened |
| Kanban state lanes | Static verified | Lanes are state-driven across registration, scheduled, arrival, rooming, encounter, sign, charge, billing, blocked work, and follow-up |
| Duplicate-card suppression | Partial, runtime pending | Check-in must update existing workflow card rather than create duplicates |
| Right-pane action labels | Done | Action text is being normalized, including Remove this card wording |

## Patient Chart And Encounter

| Feature | Current status | Notes |
| --- | --- | --- |
| Patient Chart summary | Partial | Shows identity, portal packets/evidence, insurance, medication/allergy context, and follow-up items |
| Insurance edit dialog | Partial, runtime pending | Save, Other payer, and dialog-close behavior are under active runtime hardening |
| Medication modification | Partial, runtime pending | Existing medication edit behavior needs runtime proof and hardening |
| Portal evidence display | Partial, runtime pending | Duplicate evidence rows and image recall need runtime proof |
| Encounter open from Kanban | Done | Ready-to-sign cards also require Open Encounter action |
| Encounter save | Partial, runtime pending | Save-before-return must retain selected patient and encounter context |
| Encounter sign | Partial | Signing routes work to charge review; full browser/API proof remains |
| Return to Kanban | Static verified | Context-preserving return behavior is statically covered |

## Charge Review And RCM

| Feature | Current status | Notes |
| --- | --- | --- |
| Charge review queue | Partial | Signed encounter work feeds charge review |
| CPT/HCPCS search | Partial, runtime pending | Description-based multi-match search is expected; staging must seed CPT/HCPCS data |
| Claim creation | Done | Existing RCM claim workflows are present |
| Claim submission/status | Done | Existing claim lifecycle remains active |
| Denial and appeal workflows | Done | Existing denial worklists and AI reason support are part of current product |
| ERA/payments | Done | Existing payment workflows are part of the RCM platform |
| Statements | Done | Existing patient statement workflows remain active |
| Billing completion | Runtime pending | Full encounter-to-billing UAT remains credentialed runtime proof |

## Clinical Follow-Up And Care Plan Lite

| Feature | Current status | Notes |
| --- | --- | --- |
| Clinical task table | Done | `clinical_tasks` backend is implemented |
| Create follow-up task | Done | Patient Chart supports care-plan-lite task creation |
| Kanban follow-up card | Done | Follow-up tasks appear on the board |
| Resolve follow-up task | Done | Task resolution is supported |
| Runtime task proof | Runtime pending | Credentialed create/resolve proof remains |

## Future Clinical Depth

| Feature | Current status | Notes |
| --- | --- | --- |
| Structured vitals | Future | Planned in the clinical data depth roadmap |
| Longitudinal problems | Future | Planned post-MR2 |
| Structured allergies | Future | Intake exists; full structured list is future |
| Longitudinal medications | Future | Intake/reconciliation exists; full eRx-compatible list is future |
| Note versioning/amendments | Future | Required before deeper production clinical documentation |
| Orders/results | Future | Lightweight tracking exists in scope; full lab/imaging integrations are future |
| eRx/EPCS | Future | Medication capture does not imply native prescribing |
| Full interoperability export | Future | FHIR/C-CDA/EHI depth remains planned |

## Evidence And Validation

| Evidence area | Current status |
| --- | --- |
| MR2 static suite | Static verified |
| Release evidence package | Static verified |
| Help coverage | Static verified |
| UAT catalog | Static verified |
| Credentialed runtime UAT | Runtime pending |
| Wiki/training docs | Current review in progress |

## Related Documents

- [PracticeForceOneFullFeatures](<PracticeForceOneFullFeatures.md>)
- [PracticeForceOnePracticeEHRBuildPlan](<PracticeForceOnePracticeEHRBuildPlan.md>)
- [PracticeForceOnePracticeEHRClinicalDataDepth](<PracticeForceOnePracticeEHRClinicalDataDepth.md>)
- [PracticeForceOneMR2UATEvidenceMatrix](<PracticeForceOneMR2UATEvidenceMatrix.md>)
- [PracticeForceOneMR7Table](<PracticeForceOneMR7Table.md>) (current active backlog)

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as a reference/inventory doc: a feature-implementation checklist explicitly scoped "up to and including MR2." Confirmed all four originally-linked sibling docs exist (FullFeatures, BuildPlan, ClinicalDataDepth, MR2UATEvidenceMatrix).
- Added a 2026-06-23 truth-pass note clarifying this is an MR2-era snapshot: MR2-MR6 are now delivered (MR6 delivered 2026-06-22, live build ~1953) and MR7 is the active backlog; per-row "Partial / Runtime pending" statuses are historical-as-of-MR2 and have advanced through later MRs.
- Converted the four Related Documents links from bare [[wikilink]]-style references to relative [Page](<Page.md>) markdown links, and added a link to the current MR7 table.
- Did NOT re-score individual feature rows: confirming the true current runtime status of each clinical/portal/RCM feature against live build ~2048 was out of scope for a surgical pass. FLAGGED for the founder: if this checklist should reflect MR3-MR7 state rather than MR2, a dedicated re-scoring pass is needed. The "Review date / Last updated: 2026-06-05" header fields were left as-is since the body rows were not re-verified.
