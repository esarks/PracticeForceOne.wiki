# PracticeForceOne MR2 Import Preview Specification

Review date: 2026-06-05
Last updated: 2026-06-05

## Core Rule

Major Release 2 imports are preview-first.

No source feed or file should write directly to production. Every import path must produce a reviewable preview first, then staging proof, then an approved write path.

The import preview is a safety mechanism, not just a convenience screen. It must prevent duplicate patients, wrong-patient chart links, bad insurance sequencing, medication-list corruption, and RCM cutover errors.

## Current Functionality Review - 2026-06-05 - Import Is Optional For MR2 Completion

MR2 can be completed against seeded standalone data without a real clinic export. Import preview remains required for any future historical or conversion file, but it is not a blocker for building and testing the standalone portal, chart, calendar, Kanban, encounter, and mock RCM workflow.

Current rule:

- Seeded demo/staging data proves MR2 operating behavior.
- Import-preview specifications prove how future conversion data will be handled safely.
- No import preview should imply production cutover or runtime dependency on any external EHR.
- A generated sample import file is acceptable for UAT when no real file exists.
- Imported history must be clearly labeled as imported/archive/reference unless staff explicitly accepts it into active PracticeForceOne workflow.


## Canonical Preview Flow

1. Staff uploads or selects a source file/feed.
2. PracticeForceOne identifies source type: historical export, archive package, billing company, clearinghouse report, payer report, manual CSV, portal, staff entry, or unknown.
3. PracticeForceOne parses the file into source rows without writing target records.
4. PracticeForceOne maps each source row to a proposed target domain.
5. PracticeForceOne computes match confidence and warnings.
6. Staff reviews preview rows.
7. Staff chooses action per row: create, update, link, archive, skip, or needs research.
8. Staff confirms a staging import.
9. Staging import writes audited records.
10. Staff validates staging results.
11. Production import remains disabled until explicit user approval.


## Preview Row Required Columns

Every import preview table should include:

| Column | Purpose |
| --- | --- |
| Source system | Historical export, archive, billing company, clearinghouse report, payer report, manual CSV, portal, staff entry, unknown |
| Source file/feed | File name, feed name, or export package id |
| Source record id | Original id from the source system |
| Source patient id | Original patient id when available |
| Source encounter/claim id | Original encounter/claim id when applicable |
| Domain | Patient, insurance, appointment, medication, allergy, problem, document, claim, denial, A/R |
| Proposed target id | Existing PracticeForceOne id if matched |
| Proposed action | Create, update, link, archive, skip, needs research |
| Match confidence | Exact, strong, weak, none |
| Duplicate warning | None, possible duplicate, likely duplicate, blocking duplicate |
| Required-field gaps | Missing required target fields |
| Data-quality warnings | Bad dates, malformed ids, unknown payer, unknown provider, inactive record |
| Current owner | Current source of truth |
| Target owner | Proposed MR2 source of truth |
| Reviewed by | Staff user approving the row |
| Reviewed at | Timestamp |
| Import batch id | Batch audit id |
| Notes | Staff notes / reason for skip |


## Domain Preview Requirements

### Patients

Required source fields when available:

- source patient id
- legal first name
- legal last name
- date of birth
- phone
- email
- address
- sex/gender
- last four of SSN if available and permitted
- active/inactive status

Preview warnings:

- missing date of birth
- same name and date of birth exists
- same email exists on another patient
- same phone and DOB exists
- inactive source patient
- conflicting gender/sex value
- missing required contact information

Allowed actions:

- create patient
- link to existing patient
- update existing patient
- archive only
- skip
- needs research

### Insurance

Required source fields when available:

- source patient id
- payer name
- plan type
- Medicare coverage choice
- member id
- group number
- subscriber name
- subscriber date of birth
- relationship to subscriber
- effective date
- termination date
- primary/secondary sequence

Preview warnings:

- payer not found in payer catalog
- missing member id
- duplicate primary coverage
- secondary coverage without primary coverage
- Medicare Advantage entered as original Medicare
- Medigap entered without original Medicare context
- expired coverage
- subscriber DOB missing

Allowed actions:

- create primary insurance
- create secondary insurance
- update existing coverage
- link to payer catalog
- skip
- needs research

### Future Appointments

Required source fields when available:

- source appointment id
- source patient id
- provider
- clinic/location
- appointment date
- start time
- duration/end time
- visit type
- appointment status
- room/resource if available

Preview warnings:

- patient not matched
- provider not matched
- date/time missing
- appointment overlaps existing appointment
- provider unavailable
- status unknown
- location missing

Allowed actions:

- create appointment
- link to existing appointment
- update appointment
- skip
- needs research

### Medications

Required source fields when available:

- source medication id
- source patient id
- medication name
- RxNorm code if available
- dose
- frequency
- sig
- start date
- stop date
- active/inactive status
- source: historical export, archive, portal, staff, encounter, manual CSV

Preview warnings:

- medication not found in RxNorm catalog
- duplicate medication by name/dose/frequency
- active status unknown
- dose missing
- frequency missing
- source is patient-reported but not reviewed

Allowed actions:

- create medication history row
- link to existing medication row
- mark needs reconciliation
- archive only
- skip

### Allergies

Required source fields when available:

- source allergy id
- source patient id
- allergen
- reaction
- severity
- onset date
- active/inactive status

Preview warnings:

- allergy with no allergen
- duplicate allergy
- severity missing
- reaction missing
- inactive allergy being imported as active

Allowed actions:

- create active allergy
- create inactive allergy
- link to existing allergy
- needs clinical review
- skip

### Problems / Diagnoses

Required source fields when available:

- source problem id
- source patient id
- diagnosis/problem text
- ICD-10 code if available
- active/inactive status
- onset date
- resolved date

Preview warnings:

- ICD code not found
- active status unknown
- duplicate problem
- historical diagnosis being imported as active problem

Allowed actions:

- create active problem
- create historical diagnosis/document note
- link to existing problem
- needs clinical review
- skip

### Documents / Historical Chart

Required source fields when available:

- source document id
- source patient id
- document type
- document date
- title
- file name
- file format
- linked encounter if available

Preview warnings:

- patient not matched
- missing document date
- unsupported file type
- duplicate document name/date
- PHI document without clear patient link

Allowed actions:

- archive as chart document
- link to encounter
- skip
- needs research

### Claims, Denials, Payments, A/R

Required source fields when available:

- source claim id
- source patient id
- payer
- service date
- claim status
- billed amount
- allowed amount
- paid amount
- patient responsibility
- denial code/reason
- aging bucket
- follow-up notes

Preview warnings:

- patient not matched
- payer not found
- claim already exists
- claim status unknown
- open denial without denial code
- A/R amount mismatch
- payment without claim match

Allowed actions:

- create workflow item only
- create claim/denial/payment record
- link to existing claim
- archive/read-only reference
- skip
- needs research


## Batch-Level Requirements

Each import batch should track:

- batch id
- uploaded by
- uploaded at
- source system
- source file/feed name
- target practice
- row count
- warning count
- blocking error count
- approved row count
- skipped row count
- staging import status
- production import status
- rollback availability


## Batch Lifecycle

Import batches must move through explicit states:

| State | Meaning | Allowed next states |
| --- | --- | --- |
| `draft` | Source selected or uploaded, parsing not complete | `parsed`, `cancelled` |
| `parsed` | Source rows parsed, no target writes | `preview_ready`, `cancelled` |
| `preview_ready` | Match confidence and warnings calculated | `under_review`, `cancelled` |
| `under_review` | Staff is approving row actions | `approved_for_staging`, `cancelled` |
| `approved_for_staging` | Approved for staging apply only | `staging_applied`, `cancelled` |
| `staging_applied` | Staging writes completed | `staging_verified`, `rolled_back` |
| `staging_verified` | Staging results validated | `approved_for_production`, `rolled_back` |
| `approved_for_production` | User explicitly approved production apply | `production_applied`, `cancelled` |
| `production_applied` | Production writes completed | `production_verified`, `rollback_requested` |
| `production_verified` | Production proof complete | terminal |
| `rolled_back` | Staging or production import rows removed or reversed | terminal |
| `cancelled` | Batch abandoned before apply | terminal |

Direct jumps from `preview_ready` to production apply are not allowed.


## Write-Order Rules

When a staging apply is approved, writes should occur in dependency order:

1. Import batch audit row.
2. Source row records and row decisions.
3. Provider/practice/location reference links.
4. Patient rows or patient links.
5. Patient identifiers/external ids.
6. Insurance payer links or approved payer shells.
7. Patient insurance rows.
8. Appointments.
9. Medications, allergies, and problems with review status.
10. Documents/archive links.
11. Encounter/claim/denial/A/R workflow items only after source ownership is clear.
12. Kanban/workflow cards derived from source records.

Rows with unresolved required references stay in
eeds research` and must not be written.


## Rollback Rules

Rollback must be batch-scoped and conservative.

Allowed rollback targets:

- rows created by the import batch
- links created by the import batch
- workflow cards created from batch-owned source rows
- payer shells created by the batch when no patient insurance still references them
- document/archive links created by the batch

Never remove during rollback:

- practices
- users
- clearinghouse setup
- payer rules
- manually created production patients
- manually edited patient chart rows that existed before the batch
- runtime logs
- audit logs
- source-of-truth evidence rows

Rollback must report:

- rows removed by table
- rows left in place because they were edited after import
- retained configuration skipped
- warnings that require manual review
- actor and timestamp


## Historical Portal Repair Mode

Portal registrations created before build `1195` are repair candidates because insurance promotion and duplicate Kanban prevention were added later.

Repair preview should show:

- portal user id
- portal registration form id
- linked patient id, if any
- active chart relationship status
- submitted primary insurance
- submitted secondary insurance
- existing canonical patient insurance rows
- proposed insurance promotion action
- existing server-backed Kanban card status
- local/manual duplicate card risk
- proposed repair action

Allowed repair actions:

- promote missing primary insurance
- promote missing secondary insurance
- skip because canonical insurance already exists
- open staff review because payer/member data is incomplete
- route to existing Kanban card
- remove or tombstone duplicate local/manual card when safe
- needs research

Repair must use the same canonical promotion and duplicate-detection rules as the live Create Patient / Chart path.


## Agent Handoff

Agent1 owns this spec until initial import-preview requirements are stable.

Agent3 should take over when implementation moves to staging/import safety:

- upload/parse safety
- preview persistence
- staging import write order
- rollback strategy
- clear/reset dependency order
- audit evidence
- runtime verification

Agent2 should consume only the resulting source records/workflow states needed for Kanban. Agent2 should not infer import source-of-truth rules independently.

---

## Review Epilog -- 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: CURRENT.

- Classified as a reference document (technical import-preview specification, MR2 historical/delivered). Verified the spec carries no live-state claims that drift: no build/gate/MR status to update, no platform claim (no GKE/VM assertion), no retired tooling references (ci-deploy.ps1, pfo-wiki-sync, legacy sync), and no [[wikilinks]] to convert.
- The `build 1195` reference in "Historical Portal Repair Mode" is a deliberate historical threshold (the point before insurance promotion + duplicate-Kanban prevention shipped), cross-referenced consistently in PracticeForceOneMR2StagingImportSafetyPlan.md and PracticeForceOneMR2SourceOfTruthWorksheet.md; left as-is, not a live-build claim.
- Original "Review date / Last updated: 2026-06-05" header left unchanged; this pass found no content drift requiring a re-stamp of those fields.
