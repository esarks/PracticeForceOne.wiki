# PracticeForceOne MR2 Legacy Archive And Import Checklist

Review date: 2026-06-05
Last updated: 2026-06-05

## Core Rule

PracticeForceOne MR2 is a standalone ambulatory platform.

Legacy systems may provide historical files, archive packages, or one-time conversion data. They must not remain the active runtime owner for scheduling, portal registration, patient chart, encounter documentation, medication reconciliation, Kanban workflow, coding, claim work, denial work, payment work, A/R work, reporting, or staff accountability.


## Allowed Historical Inputs

These inputs are allowed because they are import/archive sources, not runtime EHR integrations:

- patient demographics exports
- insurance exports
- future appointment exports
- medication, allergy, and problem exports
- document/archive packages
- historical encounter documents
- open claim, denial, payment, and A/R reports
- clearinghouse status files
- payer eligibility or authorization reports
- manually prepared CSVs from practice staff or billing staff

Every accepted input must be previewed, matched, approved, and written through PracticeForceOne-controlled staging/import rules.

## Current Functionality Review - 2026-06-05 - Archive Is Support, Not Runtime

MR2 does not need live legacy-system access to be complete. Archive/import planning exists so a future clinic can preserve history safely, not so PracticeForceOne depends on another EHR.

Current archive posture:

- Seeded standalone workflows are enough for MR2 implementation and UAT.
- Future external-system exports can be previewed, archived, or converted when available.
- Imported encounter notes and historical documents should be visible as archive/history, not newly authored PracticeForceOne encounters.
- Open RCM reports can become active PracticeForceOne work only after preview approval; otherwise they remain imported reference evidence.


## Not Allowed As MR2 Runtime Design

Do not design MR2 around any of these assumptions:

- staff must open another EHR to complete daily scheduling
- staff must open another EHR to know the active chart state
- provider documentation is authored in another EHR as the MR2 pilot workflow
- coding or charge review is owned by another EHR
- claim, denial, payment, or A/R work is invisible in PracticeForceOne
- Kanban cards depend on live EHR state from another product
- PracticeForceOne cannot operate when legacy EHR access is unavailable

External non-EHR infrastructure such as clearinghouses, payer services, reference-code downloads, payment processors, document storage, and email/SMS delivery remains allowed when PracticeForceOne owns the workflow state and audit trail.


## Source Label Requirements

Imported or archived records should carry source context:

- source type: export, archive, clearinghouse report, payer report, billing-company file, staff CSV, portal, staff entry
- source system or source organization when known
- source file or package id
- source record id when available
- import batch id
- imported at
- imported by
- target practice id
- target patient id when linked
- review status
- active workflow owner

The UI should make the difference clear:

- Active PracticeForceOne record
- Imported history
- Archive document
- Needs review
- Read-only reference
- Staged work item


## Domain Checklist

| Domain | Allowed legacy/archive use | PracticeForceOne MR2 target |
| --- | --- | --- |
| Patients | Import demographics or archive patient roster | PracticeForceOne owns active patient chart |
| Insurance | Import primary/secondary/Medicare rows | PracticeForceOne owns active insurance review and promotion |
| Appointments | Import future appointments or manually recreate schedule | PracticeForceOne owns active calendar and appointment state |
| Medications | Import medication history | PracticeForceOne owns reconciliation state |
| Allergies/problems | Import current or historical lists | PracticeForceOne owns reviewed active chart state |
| Documents | Import/link historical documents | PracticeForceOne owns document visibility and archive labels |
| Encounters | Import historical notes as documents/archive | PracticeForceOne owns new encounter documentation |
| Claims | Import open claim list or historical claim report | PracticeForceOne owns active claim workflow when in scope |
| Denials | Import denial queue/report | PracticeForceOne owns active denial follow-up when in scope |
| Payments/ERA | Import reports or files | PracticeForceOne owns payment visibility/posting workflow when in scope |
| A/R | Import aging report | PracticeForceOne owns follow-up work and dashboard visibility |


## Cutover Questions

These are the required decisions before production use:

1. Which files or reports are available for pilot import
2. Which domains are active day-one scope versus archive-only
3. Which domains should be manually recreated instead of imported
4. Which active RCM functions are native day-one scope versus explicitly deferred
5. Which historical documents must be visible inside the chart before go-live
6. Which imported rows require staff review before becoming active
7. Which records should remain read-only archive references
8. What rollback evidence must remain after staging reset or production rollback


## UAT Evidence Required

At minimum:

1. Preview a patient/insurance/appointment import without writing records.
2. Match an imported patient to an existing PracticeForceOne patient.
3. Create a new PracticeForceOne patient from an approved preview row.
4. Import or link a historical document as archive-only.
5. Import a future appointment as scheduled without implying arrival.
6. Import medication history as needs-review, not reconciled.
7. Import or stage open RCM work without hiding source and owner.
8. Roll back a create-only staging batch.
9. Verify archived records do not appear as newly authored PracticeForceOne encounters.
10. Verify staff can work the pilot day without opening another EHR.

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: CURRENT.

- Classified as a reference doc: evergreen import/archive policy and a cutover/UAT checklist for MR2's standalone-platform stance. It carries no live build numbers, no MR ship-state claims, no deploy/tooling-path claims, and no [[wikilinks]] -- so nothing here drifted against current truth (live prod ~build 2048; MR2-MR6 delivered; MR7 active).
- No body edits warranted: the standalone-EHR core rule, allowed-inputs list, source-label requirements, domain checklist, and cutover/UAT evidence items remain accurate guidance.
- Left the "Review date / Last updated: 2026-06-05" header and the "Current Functionality Review - 2026-06-05" section heading as-is (did not re-verify the underlying archive/import implementation against code this pass, so I did not restamp those internal dates to 2026-06-23).
