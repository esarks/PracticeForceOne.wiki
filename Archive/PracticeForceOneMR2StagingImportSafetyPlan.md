# PracticeForceOne MR2 Staging And Import Safety Plan

> HISTORICAL / REFERENCE RECORD (as of 2026-06-23): MR2 is a DELIVERED, historical release
> (standalone-ambulatory milestone delivered 2026-06-05). The platform has since shipped MR3,
> MR4, MR5, and MR6 (DELIVERED 2026-06-22, live build ~1953); the active backlog is now MR7
> ([PracticeForceOneMR7Table.md](<PracticeForceOneMR7Table.md>)), and live prod build is ~2048.
> The staging/import/clear/rollback safety rules below remain the standing reference contract for
> any conversion or staging-reset work. The dated "2026-06-05" review/Agent3 sections and the
> build `1195` baseline are preserved as the MR2-era record. Note: the canonical deploy is now the
> hermetic Cloud Build pipeline (app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml);
> `bin/ci-deploy.ps1` / `enqueue-deploy.ps1` are BREAK-GLASS ONLY.

Review date: 2026-06-05
Last updated: 2026-06-05

## Core Rule

MR2 conversion data must be previewed before it is imported.

No historical, archive, billing-company, clearinghouse, payer, or manual conversion file should write directly to production during startup. The safe path is:

```text
source file/feed
 -> parse
 -> preview
 -> staff review
 -> staging write
 -> staging validation
 -> approved production write

Production import remains blocked until the user explicitly approves the cutover scope.

## Current Functionality Review - 2026-06-05 - Staging Clear Versus Import Rollback

This document covers two related but different operations:

- **Import rollback** removes rows created by a specific import batch and should preserve unrelated operational configuration.
- **Clear staged test data** resets the synthetic/demo environment and should remove staged patients, portal users, staff users created only for staging, appointments, encounters, Kanban cards/workflow requests, portal forms, check-in packets, insurance rows, medications, authorizations, claims, denials, payments, and generated test artifacts according to the selected clear scope.

Preservation rules must be explicit, not accidental. Runtime logs, audit logs, clearinghouse setup, payer configuration, and retained rules may be preserved when the clear mode says to preserve them. If a clear mode claims to clear all staged users or portal users, it must delete dependent rows first so foreign keys do not leave those users behind.

For MR2 UAT, every staging clear/reset scenario should prove both sides:

- staged clinical/portal/Kanban/RCM data is actually removed;
- intentional retained configuration remains available after the clear.


## Safety Objectives

The staging/import workflow must prevent:

- duplicate patient charts
- wrong-patient chart links
- wrong-practice imports
- insurance priority corruption
- payer catalog pollution
- medication-list corruption
- appointment/provider/location drift
- encounter history being mistaken for newly authored notes
- claim, denial, payment, or A/R records overwriting PracticeForceOne-owned workflow state or approved archive metadata
- irreversible clears of retained configuration
- accidental deletion of runtime logs, rules, clearinghouse setup, or payer configuration that should survive staging resets


## Import Batch Requirements

Every import attempt should have a batch record or equivalent audit grouping with:

- import batch id
- practice id
- source system
- source file/feed name
- uploaded by
- uploaded at
- environment: preview, staging, production
- status: parsed, previewed, approved, imported, failed, rolled back, cancelled
- row counts by domain
- warning counts by severity
- created/updated/linked/archived/skipped counts
- rollback status
- notes

If implementation uses existing tables initially, the same fields still need to be represented in logs, metadata, or staging records.


## Preview-First Rules

Every preview row must be reviewable before write.

Required preview decisions:

- create
- update
- link
- archive
- skip
- needs research

Blocking preview conditions:

- missing practice id
- patient match conflict
- duplicate active patient risk
- insurance row without matched patient
- appointment row without matched patient or provider
- medication row without matched patient
- claim/denial/A/R row without clear source-of-truth owner
- any record whose target practice differs from the selected/import practice


## Staging Write Rules

Staging writes must:

- be scoped to one selected practice
- preserve source ids
- preserve source system
- preserve import batch id
- preserve source-of-truth ownership
- mark imported records as imported/conversion-sourced where the target model supports it
- leave existing active records untouched unless the preview action was explicitly update/link
- audit staff approval
- support rollback by batch where feasible

Staging writes must not:

- infer clinical review from imported data
- mark patient-submitted data as provider-reviewed
- mark historical encounters as newly signed PracticeForceOne notes
- mark appointments arrived, checked in, roomed, or provider-ready
- submit claims
- post payments
- change clearinghouse settings
- remove payer rules
- overwrite live practice configuration


## Domain-Specific Safety Rules

### Patients

- Duplicate detection must run before patient creation.
- Match confidence must be visible.
- Strong matching should require at least name plus date of birth, or a preserved external patient id.
- Email or phone alone is not enough for automatic linking.
- Any conflicting DOB must block automatic linking.

### Insurance

- Medicare choice, primary insurance, and secondary insurance must remain distinct.
- Primary/secondary priority must be preserved.
- Unknown payer names should be flagged for catalog review.
- Payer shell creation, if allowed, must be conservative and inactive-electronic until reviewed.
- Duplicate active coverage must be blocked or explicitly reviewed.

### Appointments

- Future appointments should import as scheduled-like states only.
- Appointment import must not imply arrival.
- Provider and location match must be visible.
- Overlaps should warn or block according to pilot policy.
- Appointment id/source id must support exact Kanban focus after import.

### Medications

- Imported medications should preserve source and reconciliation status.
- Patient-reported and imported medications must not be treated as provider-reconciled unless reviewed.
- Duplicate suppression should consider patient, practice, medication name, dose, frequency, and active status.

### Allergies And Problems

- Imported allergies and problems should support active, inactive, historical, and needs-review states.
- Missing reaction/severity should warn, not silently discard.
- Historical diagnoses should not automatically become active problems.

### Documents And Historical Encounters

- Historical notes should import as archive/document references unless specifically converted into structured chart history.
- Imported historical notes must not look like newly authored PracticeForceOne encounters.
- Document source, date, author, and source system should remain visible.

### Claims, Denials, Payments, And A/R

- Imported/archive claim status must be labeled as imported history, staged work, or active PracticeForceOne-owned claim workflow.
- Claim import must not submit claims or alter active workflow state unless the preview action explicitly approves that PracticeForceOne state change.
- Denial import should create actionable PracticeForceOne work or read-only archive history according to the approved preview action.
- Payment/ERA import should distinguish read-only reflection from active PracticeForceOne posting.
- A/R aging must preserve source aging date and bucket definitions.


## Clear / Reset Rules

Staging clear must distinguish imported conversion data from retained operational configuration.

Safe to clear by import batch or selected practice when approved:

- imported patients created only for MR2 staging
- imported patient insurance rows
- imported future appointments
- imported medication/allergy/problem rows
- imported document/archive references
- imported claim/denial/A/R staging records
- imported workflow cards derived from the batch

Do not clear unless explicitly selected and confirmed:

- practice row
- provider master records not created by the import batch
- payer master catalog
- payer rules
- clearinghouse setup
- runtime logs
- audit logs
- staff users
- portal users not created by the import batch
- source-of-truth worksheets or import metadata

Clear order should remove dependent records before parent records:

```text
workflow cards / imported tasks
 -> claim/denial/A/R staging rows
 -> appointments
 -> medications/allergies/problems
 -> documents/archive links
 -> insurance
 -> patient relationships
 -> patients
 -> import batch metadata last only if full rollback is approved

Audit metadata should normally remain even after rollback so the team can prove what happened.


## Rollback Requirements

Rollback must answer:

- Which batch is being rolled back
- Which practice is affected
- Which rows were created by the batch
- Which rows were updated or linked by the batch
- Which rows cannot be automatically rolled back
- Which archive/source records are unaffected
- Who approved rollback
- What evidence remains after rollback

Automatic rollback is safest for create-only staging imports. Updates and links may require a manual reversal plan.


## Historical Portal Repair Safety

Portal users and registration packets created before build `1195` should be treated as repair candidates, not as normal imports.

Repair preview must show:

- portal user id
- portal user status
- active chart relationship count
- linked patient id and practice id
- registration Dynamic Form id
- submitted patient demographics
- submitted Medicare, primary insurance, and secondary insurance
- existing canonical patient insurance rows
- proposed insurance promotion count
- existing server-backed Kanban review or scheduling card
- possible local/manual duplicate Kanban card
- proposed repair action

Allowed repair actions:

- promote missing primary insurance
- promote missing secondary insurance
- skip because insurance already exists
- mark needs payer review
- reset stale patient link
- route to existing Kanban card
- tombstone duplicate local/manual Kanban card where safe
- needs research

Repair must not:

- create a patient chart without staff action
- activate a portal account without clinic review
- delete portal forms
- delete patient chart rows
- create duplicate Kanban cards
- silently discard submitted insurance

Repair evidence must include before/after portal user status, patient id, patient insurance rows, Kanban card identity, actor, timestamp, and any rows skipped.


## Promotion Guardrails

Promotion from staging to production is blocked until:

1. Source-of-truth worksheet is reviewed for the domains being imported.
2. Pilot provider/location scope is confirmed.
3. Import preview has no unresolved blocking warnings.
4. Duplicate patient review is complete.
5. Native RCM ownership or explicit deferral is documented for billing/claims/RCM domains.
6. Staging import has been validated.
7. UAT evidence exists for the imported domains.
8. Staff training/cutover notes are drafted.
9. User explicitly approves production import.


## Required UAT Evidence

Before production import, staging must prove:

- patient import with duplicate detection
- primary and secondary insurance import
- future appointment import and Kanban Patient Scheduled visibility
- medication import with reconciliation status
- allergy/problem import with needs-review status
- document/archive link import
- claim/denial/A/R import or explicit archive/deferred representation
- rollback of a create-only batch
- clear/reset preserving retained configuration
- audit trail for import approval


## Open Decisions

- Will MR2 implementation create a dedicated import batch table or use existing staging metadata first
- Which imported domains can be automatically rolled back
- Which domains require manual rollback notes only
- Should production import be allowed at all during MR2, or only staging proof
- Who approves import rows: admin, provider, billing manager, or role-specific reviewers
- What historical/archive/billing/clearinghouse/payer/manual source files are available
- How long should import metadata and source files be retained


## Agent3 MR2 Staging, UAT Data, And Release Evidence Plan - 2026-06-05

MR2 staging should assume there may be no live clinic data. The first staging
path should therefore use deterministic seeded data and generated/mock source
files that exercise the same safety rules required for a real conversion.

### Seeded MR2 Demo Data Contract

The MR2 demo/staging packet should include:

- one seeded PracticeForceOne MR2 demo practice
- one seeded location with timezone, rooms, and place-of-service context
- one or two seeded providers with availability templates
- active patients covering new-patient, established follow-up, Medicare,
 primary insurance, secondary insurance, and missing-insurance cases
- future appointments covering scheduled, arrival, rooming, provider-ready, and
 check-in states without implying clinical completion
- patient-submitted portal form data that remains reviewable until staff action
- medication/allergy/problem rows with patient-reported, imported, and reviewed
 statuses where supported
- RCM rows or workflow representations for claim draft, submitted claim, denial,
 manual/ERA payment, and A/R follow-up
- generated import-preview sample files for patients, insurance, appointments,
 documents, and RCM history when no real archive files are available

The staging seed must preserve source identifiers and mock trace identifiers so
UAT evidence can reference stable patient, appointment, encounter, claim,
denial, payment, ERA, and import batch ids.

### Staging Implementation Slices

1. **MR2-A3-STAGE-001: Seed inventory guard.**
 Add a static validator that confirms the staging seed JSON contains the MR2
 demo practice packet and that app/public seed copies remain parseable and in
 sync for the MR2-owned domains.
2. **MR2-A3-STAGE-002: Import-preview sample files.**
 Add generated sample source files for patients, insurance, appointments,
 documents, claims, denials, payments, and A/R. These should be preview-only
 inputs until an approved apply path exists.
3. **MR2-A3-STAGE-003: Rollback/clear evidence guard.**
 Extend staging clear/reset proof so imported MR2 demo data can be cleared
 without deleting practice configuration, provider master rows, payer catalog,
 clearinghouse setup, runtime logs, audit logs, or UAT evidence.
4. **MR2-A3-STAGE-004: Portal repair runtime proof.**
 Prove older portal packets can be reviewed for missing insurance promotion
 and duplicate Kanban prevention without auto-activating charts or deleting
 submitted Dynamic Forms.
5. **MR2-A3-STAGE-005: Release evidence package.**
 Package the MR2 UAT run using existing release-evidence scripts and record
 static proof, runtime proof, negative proof, source ids, and unresolved gaps.

### First Staging Code Slice

Recommended first staging code slice after Agent3's RCM evidence guard:

**MR2-A3-STAGE-001: MR2 seeded demo packet static guard.**

Owned files:

- `tests/ui/verify-mr2-staging-seed-static.mjs`
- `stage/staging-seed-data.json`
- `ui/public/stage/staging-seed-data.json`
- `tests/uat/scenarios/mr2-staging-seed-standalone-rcm.json`
- `PracticeForceOneMR2StagingImportSafetyPlan.md` for the evidence note
- `PracticeForceOneMR2UATEvidenceMatrix.md` for the scenario row

Verification:

- `node --check tests/ui/verify-mr2-staging-seed-static.mjs`
- `node tests/ui/verify-mr2-staging-seed-static.mjs`
- JSON parse check for `stage/staging-seed-data.json`
- JSON parse check for `ui/public/stage/staging-seed-data.json`
- `git diff --check -- stage/staging-seed-data.json ui/public/stage/staging-seed-data.json tests/ui/verify-mr2-staging-seed-static.mjs tests/uat/scenarios/mr2-staging-seed-standalone-rcm.json`

Do not implement production import or deploy in this slice.

### Release Evidence Ownership

Agent3 owns the MR2 evidence package shape:

- UAT scenario id
- build or local commit used for proof
- environment and base URL
- practice id/name
- user role
- source ids and mock trace ids
- setup data
- exact steps
- expected result
- actual result
- data proof
- negative proof
- evidence artifact path
- result and follow-up issue

Existing scripts to reuse before adding new tooling:

- `bin/package-uat-evidence.ps1`
- `bin/export-uat-release-evidence.ps1`
- `bin/validate-uat-evidence-package.ps1`
- `bin/validate-uat-release-handoff.ps1`
- `tests/uat/run-uat.mjs`

Every MR2 release-evidence note should explicitly state whether the proof used
mock payer infrastructure, generated staging data, local runtime, deployed
staging, or production-like staging. Mock proof is valid for MR2 completion, but
it must not be presented as production payer connectivity.

### MR2-A3-STAGE-002 Static Evidence - 2026-06-05

Agent3 added staging seed/mock RCM evidence validation:

- `tests/uat/scenarios/mr2-staging-seed-standalone-rcm.json`
- `tests/ui/verify-mr2-staging-seed-static.mjs`
- `bin/validate-mr2-staging-seed-evidence.ps1`

The proof validates existing root/public staging seed JSON, MR2 standalone demo
pilot metadata, selected Promote practice/provider/location scope, Needs
Pre-Check-In and Insurance Exception fixtures, mock payer stack rows, RCM mock
evidence artifacts, and explicit reset/preservation controls. No seed data,
router code, runtime behavior, production import, app deploy, or live payer
connectivity was changed by this slice.

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as a reference doc (staging/import/clear/rollback safety contract + Agent3 MR2 staging evidence plan); the safety rules are evergreen and were preserved verbatim.
- Verified MR2 is a DELIVERED historical release (standalone-ambulatory milestone 2026-06-05); confirmed against sibling [PracticeForceOneMR2ImplementationBacklog.md](<PracticeForceOneMR2ImplementationBacklog.md>) and current MR state (MR3-MR6 shipped, MR6 delivered 2026-06-22 build ~1953, MR7 active, live prod ~2048).
- Confirmed the referenced static guard `tests/ui/verify-mr2-staging-seed-static.mjs` exists in the repo (jac2024/app/com/claimsprocessing/tests/ui/).
- Added a historical/reference framing note to the top so the dated 2026-06-05 review/Agent3 sections and the build `1195` baseline read as the MR2-era record, and noted the deploy path is now hermetic Cloud Build (legacy `bin/ci-deploy.ps1`/`enqueue-deploy.ps1` are break-glass only).
- Left the Review date / Last updated header fields at 2026-06-05 (the MR2-era body content was not re-verified line-by-line, only the status/build/deploy claims).
- Flag: the doc has two unterminated ```text code fences (the "source file/feed" flow block and the "Clear order" block) -- pre-existing markdown rendering defects, left untouched to stay within a surgical truth-pass; a formatting fix-up could close them.
