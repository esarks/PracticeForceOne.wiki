# PracticeForceOne UAT Coverage Proof

Review date: 2026-06-05
Last updated: 2026-06-05

## Purpose

This page records the MR2-era proof posture for PracticeForceOne workflow coverage. It distinguishes static evidence that has passed from credentialed runtime proof. It is preserved as a retrospective MR2 record; for current release state see the MR7 table.

> Current-state note (2026-06-23): The "Pending credentials/runtime execution" verdict below is the MR2 snapshot and is no longer the live posture. MR2 through MR6 are delivered (MR6 delivered 2026-06-22); MR7 is the active backlog. Credentialed runtime proof is now routine: the hermetic Cloud Build deploy (app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml) runs the uat-characterize gate on every promote, and the DLP (Day-in-the-Life) v2 headless-Chrome journeys exercise all 22 kanban lanes (harness in tests/ui). The "Runtime Proof Still Required" table is retained as the original MR2 acceptance checklist, not as an open gap list.

## Current Verdict

| Area | Verdict |
| --- | --- |
| Core RCM UAT catalog | Proven by existing scenario families and prior runs |
| MR2 non-credentialed static suite | Proven |
| MR2 release evidence package | Proven |
| MR2 help coverage | Proven |
| MR2 UAT catalog registration | Proven |
| Credentialed browser/API UAT | Pending credentials/runtime execution |

## Static Evidence Proven

The MR2 static evidence covers:

1. Portal registration to chart and insurance review contracts.
2. Portal insurance card evidence handling.
3. Medication reconciliation wording and controls.
4. Scheduling/provider calendar behavior.
5. Patient Chart and Encounter pilot behavior.
6. Care-plan-lite clinical follow-up tasks.
7. Owner dashboard and blocked work.
8. Mock payer full cycle.
9. Import preview safety.
10. Multi-practice onboarding.
11. Release evidence export and validation.
12. Help coverage.
13. UAT catalog presence.

## Runtime Proof Still Required

| Runtime proof | Required observations |
| --- | --- |
| Portal registration | Registration creates one portal user, one Review Registration card, and recallable card evidence |
| Registration review | Review Registration right pane opens correct review workflow and supports Patient Arrived when appropriate |
| Portal check-in | Submitted check-in updates the existing patient/appointment card and tells staff to review check-in |
| Kanban state movement | Patient Arrived, rooming, provider, sign, charge, and billing actions move the same card to the correct lane and focus the board |
| Patient Chart insurance | Add/edit/save insurance persists, closes the dialog, supports Other payer, and prevents duplicate evidence rows |
| Evidence preview | Clicking card image/file name opens a working preview rather than a blank tab or failed fetch |
| Medication edit | Existing medications can be modified after entry |
| Encounter | Open Encounter appears where needed, save retains patient context, sign creates billing handoff, and return to Kanban preserves focus |
| Charge Review | CPT/HCPCS search returns multiple description matches from staging seed data |
| Billing | Approved charge proceeds through claim, payment/denial, statement, and completion workflows |
| Clinical follow-up | Create and resolve care-plan-lite task from chart and Kanban |

## RCM Coverage Status

Core RCM remains covered by the established UAT families:

| Area | Status |
| --- | --- |
| Patient, insurance, provider, practice, organization, and user setup | Proven by catalog scenarios |
| Eligibility and authorization | Proven by catalog scenarios, with some edge cases remaining as gap-fill scenarios |
| Claim creation, diagnoses, charge capture, and bulk claims | Proven by catalog scenarios |
| Scrub, exceptions, EDI, acknowledgments, and clearinghouse visibility | Proven by catalog scenarios |
| Payment, ERA, secondary billing, and statements | Proven by catalog scenarios |
| Denials, appeals, worklists, AI reasoner, appeal drafter, and copilot | Proven by catalog scenarios plus AI/static validators |
| Audit, reporting, reference data, and scheduled reports | Proven by catalog scenarios |

## Evidence Maintenance Rule

When a user-reported runtime defect is fixed, update this proof page only after the behavior has either:

1. A passing focused static validator plus a clear runtime-pending note, or
2. A passing credentialed browser/API run showing the user workflow works end to end.

## Related Documents

- [PracticeForceOneWorkflowUATCoverage](<PracticeForceOneWorkflowUATCoverage.md>)
- [PracticeForceOneMR2UATEvidenceMatrix](<PracticeForceOneMR2UATEvidenceMatrix.md>)
- [PracticeForceOneMRMR2CompleteReleaseContents](<PracticeForceOneMRMR2CompleteReleaseContents.md>)
- [PracticeForceOneFullUserGuide](<PracticeForceOneFullUserGuide.md>)

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Verified this is an MR2-era proof posture / UAT coverage record (reference doc). The scenario inventories and acceptance checklists are evergreen for MR2 and were left intact.
- Confirmed all four Related Documents targets exist in ArchitectsCompanion.wiki/ (PracticeForceOneWorkflowUATCoverage.md, PracticeForceOneMR2UATEvidenceMatrix.md, PracticeForceOneMRMR2CompleteReleaseContents.md, PracticeForceOneFullUserGuide.md); converted the four bare wiki-style links to relative [Page](<Page.md>) form.
- Corrected the framing: the doc was frozen at "through MR2" / "Pending credentials/runtime execution" (dated 2026-06-05). Added a current-state note that MR2-MR6 are delivered (MR6 delivered 2026-06-22), MR7 is active, and credentialed runtime proof is now routine via the hermetic Cloud Build uat-characterize gate and the DLP v2 headless-Chrome journeys covering all 22 kanban lanes.
- Left the original "Review date" / "Last updated" header fields at 2026-06-05 (those record the MR2 authoring date; the new content-state note carries the 2026-06-23 stamp rather than overwriting historical authorship).
