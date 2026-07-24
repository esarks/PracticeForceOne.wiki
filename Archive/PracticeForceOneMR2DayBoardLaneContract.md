# PracticeForceOne MR2 Day Board Lane Contract

Review date: 2026-06-05
Last updated: 2026-06-05

## Agent2 MR2 Execution Plan - 2026-06-05

This plan is documentation-only and assumes the app workspace remains dirty until
the current portal, insurance, staging, and generated-router changes are resolved
or explicitly handed off.

### Planning Inputs Read

- App coordination: `AGENTS.md`
- App task queue: `CurrentTasksPlan.md`
- Standalone directive: [PracticeForceOneMR2StandaloneSolutionPlan.md](PracticeForceOneMR2StandaloneSolutionPlan.md)
- Roadmap: [PracticeForceOneMajorRelease2.md](PracticeForceOneMajorRelease2.md)
- Source ownership: [PracticeForceOneMR2SourceOfTruthWorksheet.md](PracticeForceOneMR2SourceOfTruthWorksheet.md)
- Pilot assumptions: [PracticeForceOneMR2PilotScopeWorksheet.md](PracticeForceOneMR2PilotScopeWorksheet.md)
- UAT proof: [PracticeForceOneMR2UATEvidenceMatrix.md](PracticeForceOneMR2UATEvidenceMatrix.md)
- RCM boundary: [PracticeForceOneMR2StandaloneRCMChecklist.md](PracticeForceOneMR2StandaloneRCMChecklist.md)
- Existing Kanban product guide: [PracticeForceOneKanban.md](PracticeForceOneKanban.md)

### Day-One Visible Lane Set

Agent2 should implement the first MR2 Kanban slice as a front-desk and clinical
day-board, stopping before provider documentation, coding, and RCM until
Agent1/Agent3 finalize source ownership for those domains.

Day-one visible lanes:

1. Patient Needs Scheduling
2. Patient Scheduled
3. Needs Pre-Check-In
4. Review Registration
5. Insurance Exception
6. Patient Arrived
7. Ready For Rooming
8. Rooming In Progress
9. Ready For Provider

Documentation, coding, claim, denial, A/R, and payment lanes remain planned but
should be implemented as later slices after encounter template, coding, and mock
RCM ownership rules are confirmed.

### Source-Record Rules

Every day-one card must be computed from one authoritative source record plus
optional context records. The lane is not manually chosen.

| Lane | Authoritative source | Context records | Agent2 source-record rule |
| --- | --- | --- | --- |
| Patient Needs Scheduling | Scheduling request | Patient, portal appointment request, follow-up task | Show only explicit requests. Do not infer from every patient without an appointment. Suppress when a future active appointment exists inside the selected horizon. |
| Patient Scheduled | Appointment | Patient, provider, portal check-in status | Show scheduled-like appointment statuses on the board date. Scheduling must not imply arrival or check-in. |
| Needs Pre-Check-In | Appointment | Portal check-in submission/status, Dynamic Forms config | Show scheduled appointment when an appointment-specific check-in packet is required and not complete. This is advisory and must not prevent manual arrival. |
| Review Registration | Portal user / establishment request | Dynamic Form packet, matched patient relationship | Show unlinked or pending registration review work until staff creates or links the chart. Never create/activate a chart from Kanban. |
| Insurance Exception | Appointment or insurance/eligibility blocker | Patient insurance, eligibility check, authorization/referral, portal packet insurance | Show missing coverage, failed eligibility, unresolved Medicare/primary/secondary promotion, auth/referral/copy issue, or staff-marked blocker. The card must state whether the blocker prevents rooming or is warning-only. |
| Patient Arrived | Appointment | Patient, insurance/copay/pre-check-in context | Show only after staff marks arrival. Arrival must remain separate from check-in, rooming, and provider-ready. |
| Ready For Rooming | Appointment / encounter container | Portal packet, room, intake requirements | Show after check-in when rooming has not started. Starting rooming may create or open the encounter container, but must not mark provider-ready. |
| Rooming In Progress | Appointment / encounter | Vitals, room assignment, meds/allergies/chief complaint review | Show while intake is incomplete. Completing intake moves to Ready For Provider. |
| Ready For Provider | Appointment / encounter | Provider, room, intake completion evidence | Show only after intake is complete or an explicit provider-ready source status exists. |

### Card Identity Contract For First Slice

Agent2 should harden the current card object before adding more lanes. Each
day-one card should include these fields in the computed card payload or local
computed object:

- `cardId`
- `lane`
- `sourceType`
- `sourceId`
- `practiceId`
- `patientId` when available
- `portalUserId` when portal-backed
- `appointmentId` when appointment-backed
- `encounterId` when encounter-backed
- `patientName` or portal registrant name
- `dateOfBirth` when available
- `businessDate`
- `providerId` and provider display name when available
- `sourceOwnership`: `practiceforceone_active`, `mock_external_evidence`,
 `imported_snapshot`, `archive_reference`, `manual_pilot`, or `deferred`
- `blockedReason`
- `nextAction`

The board should never focus by patient name alone when appointment, portal,
encounter, or scheduling-request identifiers exist.

### First Implementable Code Slice

Recommended first Agent2 code slice: **MR2-A2-002A - Kanban source-record
contract hardening for day-one lanes**.

Scope:

- Keep the existing client-computed board.
- Add or harden a normalized card identity/source marker helper in
 `ui/public/kanban.js`.
- Rename or alias the current `patient_needs_schedule` display text to
 "Patient Needs Scheduling" if product copy needs exact MR2 alignment.
- Add `Needs Pre-Check-In` as a distinct lane only when current portal
 check-in status data can support it without duplicate scheduled cards.
- Keep Review Registration derived from portal user / establishment requests,
 not manual card creation.
- Add explicit insurance blocker metadata for appointment-backed cards before
 rooming.
- Add invalid-transition guards in the static test before changing actions:
 scheduled does not jump to provider-ready, arrived does not imply rooming,
 check-in does not imply provider-ready, and registration review does not
 create a chart.

Owned app files for that slice:

- `ui/public/kanban.js`
- `ui/public/kanban.html`
- `tests/ui/verify-kanban-static.mjs`

Possible later app files, only if the first slice requires integration proof:

- `tests/ui/browser-smoke.mjs` or the existing UAT browser scenario file for
 Kanban runtime proof
- `ui/public/help/page-help-content.js` for Kanban how-to updates
- `PracticeForceOneKanban.md` for post-implementation documentation

Do not touch in the first slice unless a route is strictly required:

- `server/ClaimsProcessingRouter.script`
- generated classes under `classes/`
- staging seed files
- portal, patient chart, insurance, medication, or RCM implementation files

### Verification For First Code Slice

Static verification:

- `node --check ui/public/kanban.js`
- `node --check tests/ui/verify-kanban-static.mjs`
- `node tests/ui/verify-kanban-static.mjs`
- `git diff --check -- ui/public/kanban.js ui/public/kanban.html tests/ui/verify-kanban-static.mjs`

JAC verification if no router changes:

- No router compile required for UI/test-only work.
- Run `powershell -NoProfile -ExecutionPolicy Bypass -File bin\check-jac-compliance.ps1`
 before handoff if the workspace is stable enough.

Runtime/UAT proof after implementation:

- Portal registration produces one Review Registration card and no duplicate
 manual/server-backed card.
- Scheduling request opens Calendar with patient context and returns to the
 exact Patient Scheduled appointment card.
- Patient Scheduled -> Patient Arrived stays on Kanban and does not mark
 check-in, rooming, or provider-ready.
- Patient Arrived -> Ready For Rooming remains separate from Rooming In
 Progress.
- Insurance Exception card stays visible until resolved or explicitly waived.

### Agent2 Open Inputs

- Agent1: confirm first seeded provider/location/date range and which
 appointment types need day-board visibility.
- Agent1/Agent3: confirm which insurance blockers are hard blockers versus
 warnings.
- Agent3: confirm mock RCM source ownership labels before Agent2 implements
 claim, denial, A/R, or payment cards.
- All agents: confirm where final MR2 UAT evidence will be stored.


## Contract Principles

- Kanban lane membership must be derived from source records and workflow state, not from display-only labels.
- A scheduling action must not imply arrival.
- A portal registration action must not imply chart activation until staff creates or links the patient chart.
- Patient-submitted data remains patient-submitted until staff or provider review.
- A check-in action must not imply rooming.
- A rooming action must not imply provider-ready unless intake is complete.
- Provider documentation must not become coding-ready until signed or explicitly marked complete by an authorized provider workflow.
- Revenue-cycle cards must identify whether PracticeForceOne owns the active workflow, the work is supported by non-EHR infrastructure, or the item is archive/read-only history.
- Every card must have a visible next action or a visible blocked reason.


## MR2 Day-Board Lane Sequence

Recommended MR2 pilot sequence:

```text
Patient Needs Scheduling
 -> Patient Scheduled
 -> Needs Pre-Check-In
 -> Review Registration
 -> Insurance Exception
 -> Patient Arrived
 -> Ready For Rooming
 -> Rooming In Progress
 -> Ready For Provider
 -> Encounter In Progress
 -> Provider Documentation Incomplete
 -> Ready For Coding
 -> Charge Review
 -> Claim Submitted
 -> Denial / Exception
 -> A/R Follow-Up
 -> Payment Posted

Not every card must pass through every lane. The sequence is a visibility model, not a rigid universal state machine.


## Lane Contract Matrix

| Lane | Source record | Eligibility rule | Primary action | Secondary action | Invalid transitions | UAT proof |
| --- | --- | --- | --- | --- | --- | --- |
| Patient Needs Scheduling | Scheduling request, portal appointment request, follow-up task | Patient or portal registrant has explicit scheduling need and no active future appointment in selected horizon | Open Calendar with patient context | Dismiss/resolve scheduling request | Must not create arrived, checked-in, rooming, or provider-ready state | Search patient, create scheduling card, schedule appointment, verify card leaves lane and appointment appears in Patient Scheduled |
| Patient Scheduled | Appointment | Appointment date matches board date/horizon and status is scheduled/confirmed/booked/rescheduled/pending | Mark arrived | Open appointment/calendar | Must not imply check-in, rooming, intake complete, or provider ready | Create appointment, verify exact appointment card by id, mark arrived, verify lane change |
| Needs Pre-Check-In | Appointment plus portal/check-in status | Scheduled appointment requires pre-check-in and no completed appointment-specific questionnaire exists | Generate/send portal or kiosk code | Open Portal Users or Check-In status | Must not block emergency/manual arrival; must not mark patient arrived | Scheduled patient without pre-check-in appears; completed questionnaire removes or updates card |
| Review Registration | Portal user, establishment request, Dynamic Form | New portal registration has confirmed email or pending review and no active linked patient chart | Create/Link Patient Chart | Open registration packet | Must not activate chart without staff action; must not create duplicate chart | Submit portal registration, confirm email, verify review card, create/link chart, verify active relationship |
| Insurance Exception | Appointment, patient insurance, eligibility check, registration packet | Missing insurance, failed eligibility, coverage issue, referral/prior auth/copy dispute, or staff-marked insurance blocker | Resolve insurance issue | Open Patient Chart insurance or Portal Users packet | Must not move to rooming unless staff explicitly allows or resolves blocker | Create missing/failed insurance case, verify lane, resolve and verify return to appropriate patient-flow lane |
| Patient Arrived | Appointment | Staff marks scheduled appointment arrived; patient is physically present or checked in at front desk | Confirm check-in | Open arrival detail with insurance/copay/pre-check-in context | Must not create encounter as provider-ready unless check-in/intake rules are met | Mark scheduled patient arrived, verify Patient Arrived card stays visible, confirm check-in |
| Ready For Rooming | Appointment/encounter | Patient checked in and encounter exists or can be created, but rooming has not started | Start rooming | Assign room / open encounter | Must not become provider-ready without rooming/intake completion | Check in patient, start rooming, verify Rooming In Progress |
| Rooming In Progress | Appointment/encounter | Rooming started, vitals/intake/room assignment incomplete or in progress | Complete intake | Open encounter intake | Must not become coding-ready or documentation-incomplete | Start rooming, enter room/intake, complete intake, verify Ready For Provider |
| Ready For Provider | Appointment/encounter | Intake is complete or provider-ready status explicitly set | Open provider encounter | Reassign provider/room | Must not appear for newly scheduled or merely arrived patients | Complete intake, verify Ready For Provider, open encounter |
| Encounter In Progress | Encounter | Provider encounter opened/started and not signed | Continue encounter | Save and return to Kanban | Must not be ready-for-coding until documentation complete/signed | Start encounter, save draft, verify Encounter In Progress |
| Provider Documentation Incomplete | Encounter | Encounter exists after visit but provider note is unsigned, incomplete, or returned for correction | Open/sign encounter | Send provider reminder / assign owner | Must not produce coding-ready claim before signature/completion | Leave encounter unsigned, verify lane, sign/complete, verify Ready For Coding |
| Ready For Coding | Signed encounter, charge/coding queue | Documentation is signed/complete and coding is not complete | Open coding/charge review | Suggest ICD/CPT where available | Must not exist for unsigned/incomplete encounter | Sign encounter, verify coding card, complete coding |
| Charge Review | Charge review queue, claim draft | Coded charge requires review before claim submission | Approve charges | Return to coding/provider documentation | Must not submit claim if charges incomplete | Complete coding, review charges, approve, verify claim readiness |
| Claim Submitted | Claim | Claim submitted, staged, or queued with PracticeForceOne-owned claim status | View claim status | Open clearinghouse or payer status evidence | Must not imply payment or denial until payer response | Submit/mark claim, verify submitted state and source/evidence marker |
| Denial / Exception | Denial, rejected claim, clearinghouse edit, payer exception | Claim rejected, denied, or blocked by payer/clearinghouse/edit rule | Work denial/exception | Open appeal or claim correction | Must not hide until resolved or written off | Import/create denial, verify card, resolve/appeal, verify state change |
| A/R Follow-Up | A/R aging item, claim balance, billing follow-up task | Balance is outstanding, stale, assigned for follow-up, or imported from an approved report | Open A/R follow-up | Assign owner / record note | Must not duplicate active denial card without relationship | Create/import A/R item, add follow-up note, resolve or defer |
| Payment Posted | Payment/ERA/manual posting record | Payment posted or claim balance resolved | View payment detail | Close workflow / audit trail | Must not show as active work unless exception remains | Post payment or import ERA, verify claim leaves active lanes |


## Card Identity Requirements

Every MR2 card must carry enough identity to focus exactly after navigation:

- `cardId`
- `lane`
- `sourceTable` or source type
- `sourceId`
- `practiceId`
- `patientId` when available
- `patientName`
- `dateOfBirth` when available and safe to display
- `appointmentId` when appointment-backed
- `encounterId` when encounter-backed
- `claimId` when claim-backed
- `portalUserId` when portal-backed
- `businessDate` or relevant workflow date

The board should never focus by patient name alone when a stronger source id exists.


## Required Card Display

All patient-backed MR2 cards should show:

- patient name
- DOB
- appointment time when appointment-backed
- provider when known
- lane-specific blocker or next action
- source marker when imported, archive-backed, manually entered, or supported by non-EHR infrastructure

For portal users without an active chart, show the portal registrant name and email, but do not treat the record as a patient chart until staff links or creates the chart.


## Side Panel Contract

The side panel should show:

- Summary: patient/portal user, DOB, appointment, provider, location, current lane
- Source: appointment, portal user, encounter, claim, denial, A/R, archive import, manual entry, clearinghouse/payer evidence
- Blocker: why the card is here
- Required action: the next valid action
- Secondary actions: related navigation or assignment
- Audit context: source status, created/updated time, owner, last movement

The side panel should not hide required context behind a full chart open unless the action truly requires deeper review.


## Invalid State Guards

MR2 implementation must explicitly guard against these regressions:

- Scheduled appointment appears in Ready For Provider.
- Portal registration creates a patient chart without staff review.
- Portal registration creates duplicate patient charts.
- Portal Users creates duplicate Kanban cards for the same source-backed review or appointment request.
- Patient Arrived action creates provider-ready state.
- Check-in action skips Ready For Rooming.
- Unsigned encounter appears in Ready For Coding.
- Insurance Exception patients disappear from the board.
- Deleted local scheduling request reappears because it was not distinguished from server-backed cards.
- Claim/denial/A/R card lacks PracticeForceOne owner, source, or archive/evidence marker.


## UAT Scenarios Required Before MR2 Kanban Cutover

1. Portal registration to Review Registration card.
2. Create/Link Patient Chart from Portal Users and verify active chart relationship.
3. Portal registration insurance promotion to Patient Chart insurance rows.
4. Duplicate prevention for Portal Users Kanban cards.
5. Patient Needs Scheduling request to Calendar appointment to Patient Scheduled.
6. Patient Scheduled to Patient Arrived without premature check-in/rooming/provider-ready.
7. Patient Arrived to Ready For Rooming.
8. Ready For Rooming to Rooming In Progress to Ready For Provider.
9. Encounter In Progress to Provider Documentation Incomplete.
10. Signed encounter to Ready For Coding.
11. Coding to Charge Review.
12. Claim submitted or staged with PracticeForceOne claim status and clearinghouse/payer evidence marker when applicable.
13. Denial/Exception follow-up.
14. A/R follow-up item ownership and resolution.


## Open Decisions

- Which MR2 lanes are visible on day-one pilot versus hidden behind role filters
- Which native claim functions are active on day one, and which are explicitly deferred
- Which insurance exceptions block rooming versus only warn staff
- Which provider documentation states count as incomplete
- Which billing events are read-only imports versus actionable PracticeForceOne workflow
- Which card actions require audit log entries beyond the source record update

---

## Review Epilog -- 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: CURRENT (retrospective).

- Classified as a reference / design-contract document (Kanban day-board lane source-record contract, invariants, and UAT scenarios). The forward-looking "Agent2 should implement..." planning prose dated 2026-06-05 is left intact as a historical MR2 record: MR2 is DELIVERED, so this reads as a retrospective contract, not active work.
- Verified all referenced sibling wiki docs exist and links are already in correct relative-markdown form (no [[wikilink]] cleanup needed): MR2StandaloneSolutionPlan, MajorRelease2, MR2SourceOfTruthWorksheet, MR2PilotScopeWorksheet, MR2UATEvidenceMatrix, MR2StandaloneRCMChecklist, Kanban. Confirmed the canonical UI path jac2024/app/com/claimsprocessing/ui/public/kanban.js exists.
- No build numbers, "as of live build" claims, platform claims, or retired-tooling references appear in the body, so there was nothing to re-stamp or correct in place. The original 2026-06-05 Review/Last-updated header fields are intentionally preserved (the contract content itself was not re-authored).
- Note for context (not a doc error): the lane sequence here lists 17 design lanes; the live DLP v2 journeys now exercise 22 kanban lanes -- the difference is design-time scope vs the current shipped board and does not contradict this contract.
