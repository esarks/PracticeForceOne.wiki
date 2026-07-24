# PracticeForceOne MR2 Standalone Solution Plan

Review date: 2026-06-05
Last updated: 2026-06-05

> Status note (2026-06-23): MR2 is HISTORICAL / DELIVERED. This page is the
> retrospective record of the MR2 standalone directive and scope. The active
> backlog is now MR7 (see [PracticeForceOneMR7Table.md](<PracticeForceOneMR7Table.md>));
> MR2-MR6 are delivered. The text below is preserved as the original directive.

## Directive

Build PracticeForceOne as the primary system, not as a wrapper around another EHR.

Major Release 2 should treat other EHRs only as optional historical data sources during migration. They are not runtime dependencies, not required integrations, and not sources of workflow ownership.

The target product owns:

- patient portal
- patient registration
- patient chart
- provider calendar
- check-in
- Dynamic Forms
- medications/allergies/problems
- encounter documentation
- coding and charge review
- claims
- clearinghouse configuration
- payments and ERA reflection/posting
- denials and appeals
- A/R follow-up
- patient statements
- Kanban workflow board
- owner/admin reports
- audit, staging, rollback, and release evidence

## Current Functionality Review - 2026-06-05 - Completion Without A Real Clinic

MR2 completion should be judged against a seeded standalone workflow with mock external services. A real clinic, production clearinghouse, real payer account, or live legacy EHR export is not required to finish the MR2 implementation target.

The seeded standalone proof must show:

- portal registration and check-in can generate staff-review work;
- staff can create/link a chart without duplicate patient records;
- Calendar can schedule a patient without implying arrival/check-in/provider-ready state;
- Kanban can route the day-board flow from scheduling through provider-ready and into RCM work;
- Encounter/coding/charge review can create billable work;
- mock payer/clearinghouse/payment/denial/A/R states can be represented as PracticeForceOne-owned workflow;
- staging clear/reset and import rollback rules are explicit and testable;
- help/how-to and UAT evidence match the implemented workflow.


## Non-Integration Rule

MR2 does not require an external EHR to operate.

Allowed:

- one-time import from a CSV, export, archive package, or manual file
- archive links for historical records
- clearinghouse/payer integrations that are normal RCM infrastructure
- pharmacy, lab, imaging, or referral integrations only if explicitly approved later

Not allowed as MR2 assumptions:

- another EHR remains the billing source of truth
- another EHR remains the patient chart source of truth
- another EHR remains the appointment source of truth
- another EHR remains the portal source of truth
- another EHR is required for claim, denial, payment, or A/R operations
- staff must open another EHR to know what is stuck today

If a current customer still has legacy data elsewhere, PracticeForceOne should import, archive, or manually recreate what is needed for pilot, then operate independently.


## Standalone Product Domains

| Domain | PracticeForceOne target behavior | MR2 readiness requirement |
| --- | --- | --- |
| Patient Portal | Own login, registration, check-in, forms, verification, kiosk code, patient instructions | Patient can register/check in without another EHR |
| Portal Users | Staff review, activate, create/link chart, view forms, repair old registrations | Staff can complete registration review and chart creation |
| Patient Chart | Own demographics, insurance, forms, medications, allergies, problems, documents, history | Chart can be opened and maintained without external chart |
| Provider Calendar | Own provider availability, appointments, rooms, statuses, schedule handoff | Calendar can schedule and update appointments independently |
| Kanban | Own operational workflow board and exact-card focus | Staff can work day-board from registration through RCM |
| Dynamic Forms | Own configurable forms and submitted documents | Forms persist under Portal User and Patient Chart |
| Encounter | Own note templates, drafts, provider review, signing, coding handoff | Provider can document pilot visits without external note system |
| Medication Reconciliation | Own medication rows, source, dose, frequency, status, review state | Portal/imported/staff-entered meds can be reconciled |
| Insurance | Own Medicare, primary, secondary, subscriber, payer, eligibility context | Insurance is visible in chart and workflow exceptions |
| Coding/Charge Review | Own coding readiness, charge review, corrections, approval | Signed encounter can become coding/charge-review work |
| Claims | Own claim draft/status lifecycle or explicitly deferred until native RCM slice | Claim work is represented without external EHR dependency |
| Clearinghouse | Own setup when native claim submission is in scope | No hidden dependency on another EHR's clearinghouse setup |
| Payments/ERA | Own payment visibility/posting when native RCM slice is in scope | Payment data reconciles to PracticeForceOne claim records |
| Denials/Appeals | Own denial work queue, appeal drafting, resolution state | Denials are actionable and audited |
| A/R Follow-Up | Own aging work items and follow-up notes | Owner can see stale balances and assigned work |
| Patient Statements | Own statement generation or explicitly deferred native statement scope | Patient balances have clear ownership |
| Reports | Own owner dashboard and bottleneck reporting | Mark/Angelie can answer what is stuck today in PracticeForceOne |
| Staging | Own seed, import preview, clear/reset, rollback, UAT evidence | Staging can prove and reset MR2 workflows safely |
| Audit/HIPAA | Own audit evidence, tenant scoping, release gates | Every critical state change has traceable proof |


## Implementation Tracks

### Track 1: Portal And Registration

Deliver:

- clinic dropdown
- required email
- patient demographic entry
- new patient registration form
- email verification and resend
- staff review in Portal Users
- Create Patient / Chart
- primary and secondary insurance promotion
- medication row capture and promotion
- duplicate portal user suppression
- historical portal repair mode

Proof:

- portal registration creates review work
- staff creates chart
- forms attach to Portal User and Patient Chart
- insurance rows appear in canonical chart insurance
- duplicate Kanban cards are not created

### Track 2: Patient Chart

Deliver:

- demographics
- portal documents/forms
- insurance
- medications/allergies/problems
- chart history
- documents
- Kanban navigation
- encounter launch

Proof:

- staff can open the correct chart from Portal Users and Kanban
- patient-submitted data is visibly patient-submitted until reviewed
- chart never opens the wrong patient

### Track 3: Calendar And Check-In

Deliver:

- provider/location setup
- availability templates
- appointment creation/reschedule/cancel
- appointment status lifecycle
- kiosk six-digit check-in code plus birthdate
- check-in questionnaire from portal
- appointment-specific check-in state

Proof:

- scheduling does not imply arrival
- arrival does not imply rooming/provider-ready
- check-in packet links to appointment and chart

### Track 4: Kanban Operating Board

Deliver:

- Patient Needs Scheduling
- Patient Scheduled
- Review Registration
- Insurance Exception
- Patient Arrived
- Ready For Rooming
- Rooming In Progress
- Ready For Provider
- Encounter In Progress
- Provider Documentation Incomplete
- Ready For Coding
- Charge Review
- Claim/Denial/A/R lanes
- assigned-to filter
- exact-card focus
- source-record identity

Proof:

- every card has a source record and next action
- duplicate local/server-backed cards are suppressed
- invalid transitions are blocked

### Track 5: Encounter And Documentation

Deliver:

- pilot visit templates
- patient-submitted form review
- provider note drafts
- signed/completed note state
- coding handoff
- chart document linkage

Proof:

- unsigned note cannot become coding-ready
- patient-submitted data is not provider-signed until reviewed
- signed encounter creates coding/charge-review work

### Track 6: Native RCM

Deliver:

- claim draft lifecycle
- coding/charge review
- claim validation/scrub state
- claim submission readiness
- clearinghouse setup owned by PracticeForceOne when submission is in scope
- denial/exception work
- payment/ERA visibility or posting
- A/R follow-up
- patient statements when in scope

Proof:

- claim/denial/payment/A/R work does not require another EHR
- each RCM card states owner, source, next action, and status
- owner dashboard shows RCM bottlenecks

### Track 7: Staging, Import, Rollback

Deliver:

- import preview only
- batch id
- duplicate detection
- safe apply to staging
- rollback by batch
- historical portal repair
- clear/reset that preserves configuration

Proof:

- no direct production writes from import
- rollback preserves audit/config/runtime logs
- stale portal records can be repaired without data loss

### Track 8: Reports, Help, UAT, Deploy

Deliver:

- owner dashboard
- page help
- staff how-to docs
- runtime UAT matrix
- deploy evidence record

Proof:

- every implemented workflow has a UAT scenario
- every deploy uses the canonical JAC CI/CD path (since the 2026-06-14 cutover this is the hermetic Cloud Build pipeline app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml; the legacy PC ci-deploy.ps1/enqueue-deploy.ps1 path is break-glass only)
- live health and static markers are recorded


## Immediate Backlog Changes

Remove or downgrade:

- retained legacy-backend dependency assumptions
- conversion/import as the primary release thesis
- any statement that another EHR must remain the owner of billing, chart, portal, or scheduling

Keep:

- import preview safety
- archive/history access as optional migration support
- source-of-truth language, but target owner should default to PracticeForceOne unless explicitly deferred
- JAC canonical constraints

Add:

- native RCM ownership path
- native encounter/coding/claim flow
- standalone staff training
- standalone UAT path from portal registration to claim/denial/A/R follow-up


## Standalone Definition Of Done

MR2 standalone is ready when:

1. A patient can register through the portal.
2. Staff can review the portal user and create/link the patient chart.
3. Portal forms and insurance are visible in Portal Users and Patient Chart.
4. Staff can schedule the patient in PracticeForceOne Calendar.
5. Kanban shows the patient through the operational workflow.
6. Check-in and rooming are distinct states.
7. Provider can document and sign a pilot encounter.
8. Signed encounter can move to coding/charge review.
9. RCM work is native or explicitly deferred by PracticeForceOne, not delegated to another EHR.
10. Owner dashboard shows stuck work across intake, scheduling, clinical, coding, claim, denial, and A/R.
11. Staging can seed, test, reset, and verify the workflow.
12. UAT proof exists for the complete path.
13. Deployment evidence is recorded after canonical deploy.

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as a reference / directive plan (MR2 standalone scope, tracks, definition of done); evergreen prose with no live build numbers to drift. Verified directive still matches the standalone-product direction in current truth (PracticeForceOne owns portal/chart/calendar/Kanban/RCM; no runtime EHR dependency).
- Added a status note at the top clarifying MR2 is HISTORICAL / DELIVERED and pointing to the now-active MR7 backlog (MR2-MR6 delivered); fixed the bare [[wikilink]]-style reference style to use a relative markdown link.
- Corrected the deploy line: "canonical JAC CI/CD" now names the canonical hermetic Cloud Build pipeline (cloudbuild-deploy.yaml) post the 2026-06-14 cutover and notes the legacy PC ci-deploy.ps1/enqueue-deploy.ps1 path is break-glass only.
- Left the original directive body, "Review date"/"Last updated: 2026-06-05" header fields, and the Track/Domain tables intact (they are the historical record, not a current-state claim).
