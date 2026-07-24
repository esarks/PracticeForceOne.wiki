# PracticeForceOne Workflow UAT Coverage Matrix

Review date: 2026-06-23
Last updated: 2026-06-23

## Purpose

This matrix maps the MR2-era PracticeForceOne workflows to available static evidence, UAT scenario coverage, and remaining credentialed runtime proof. MR2 is a DELIVERED historical baseline (MR2-MR6 are all delivered; MR7 is the current active backlog -- see [PracticeForceOneMR7Table](<PracticeForceOneMR7Table.md>)). This page is retained as the MR2 closure record; the "runtime pending" notes below reflect the MR2 proof state at the time and may have been superseded by later MR3-MR6 runtime UAT and DLP journey coverage.

## Coverage Summary

| Workflow area | Current evidence | Remaining proof |
| --- | --- | --- |
| MR2 static suite | Static verified | None for static gate |
| UAT catalog registration | Static verified | Runtime scenario execution with credentials |
| Portal registration | Static contract present | Browser/API proof from submission to Review Registration |
| Portal check-in | Static contract present | Browser/API proof that check-in updates the existing Kanban card |
| Insurance evidence | Static contract present | Runtime save, image recall, and duplicate-evidence suppression proof |
| Calendar scheduling | Static verified | Runtime appointment create/modify workflow |
| Kanban state flow | Static verified | Runtime right-pane action proof for each lane |
| Patient Chart | Static verified | Runtime edit/save and evidence preview proof |
| Encounter | Static verified | Runtime save/sign/return proof with patient context |
| Charge Review | Static contract present | Runtime CPT/HCPCS search with seeded staging codes |
| RCM lifecycle | Existing UAT coverage | End-to-end clinical-to-billing runtime proof |
| Clinical follow-up | Static verified | Runtime task create/resolve proof |
| Multi-practice onboarding | Static verified | Credentialed admin workflow proof |

## MR2 Scenario Families

| Scenario family | What it proves |
| --- | --- |
| Portal registration chart/insurance | Portal-submitted patient, insurance, Medicare, medication, allergy, and evidence data reaches staff review and chart surfaces |
| Portal insurance card evidence | Card images move from portal to EHR evidence and can be recalled |
| Medication reconciliation | Medication intake and chart reconciliation language/control behavior |
| Scheduling/provider calendar | Provider openings, appointment create/modify, and calendar-to-Kanban handoff |
| Patient Chart/Encounter pilot | Portal packet review, chart review, encounter save/sign, and Kanban return context |
| Care-plan-lite follow-up | Clinical task create, Kanban display, and resolution |
| Owner dashboard/blocked work | Blocked-work visibility and Kanban metrics |
| Mock payer full cycle | RCM cycle in a standalone testable configuration |
| Import preview safety | Staging/import safety and no accidental production mutation |
| Multi-practice onboarding | Practice onboarding and tenant isolation evidence |
| Release evidence package | Scenario, validator, readiness, and catalog completeness |

## Workflow-To-Proof Matrix

| Workflow outcome | Evidence path |
| --- | --- |
| Patient submits portal registration | Portal registration scenario family; runtime pending |
| Review Registration card appears | Portal registration chart/insurance static evidence; runtime pending |
| Portal user is created | Portal registration scenario family; runtime pending |
| Medicare can seed primary insurance | Portal insurance and chart insurance evidence; runtime pending |
| Primary payer supports Other | Patient Chart insurance runtime proof pending |
| Card images can be previewed | Portal card evidence static contract; runtime pending |
| Portal check-in notifies clinic | Portal check-in runtime proof pending |
| Check-in avoids duplicate Kanban cards | Kanban runtime proof pending |
| Patient Arrived action moves lane and focuses board | Kanban runtime proof pending |
| Appointment modify preserves workflow state | Scheduling/provider calendar runtime proof pending |
| Ready-to-sign card opens encounter | Patient Chart/Encounter pilot evidence; runtime pending |
| Encounter saves with patient context | Patient Chart/Encounter pilot evidence; runtime pending |
| Signed encounter reaches Charge Review | Patient Chart/Encounter pilot plus charge review runtime proof pending |
| CPT/HCPCS description search returns multiple matches | Charge Review runtime proof pending with staging code data |
| Claim lifecycle completes | Existing RCM UAT plus end-to-end runtime proof pending |
| Clinical follow-up task resolves | Care-plan-lite static proof; runtime pending |

## RCM UAT Families Already Covered

Existing PracticeForceOne RCM UAT coverage remains part of the product:

1. Patient and insurance create/edit/negative paths.
2. Eligibility 270/271.
3. Prior authorization lifecycle.
4. Claim create, diagnosis management, charge capture, bulk claims.
5. Scrub and claim exceptions.
6. EDI submission, acknowledgments, and clearinghouse visibility.
7. Payment posting and ERA.
8. Denials, worklists, appeals, and AI-assisted denial/appeal support.
9. Secondary billing and statements.
10. Charge optimization and coding assistance.
11. Audit, reference data, reporting, and scheduled reports.
12. AI feature flags, copilot, appeal drafter, risk scoring, coding assistant, and rule candidates.
13. Practice, organization, provider, user, and admin lifecycle.

## Runtime UAT Command Pattern

Credentialed runtime UAT requires `UAT_PASSWORD` and the target deployment URL. Optional values include `UAT_EMAIL` and `UAT_PRACTICE_ID`. Run from the app directory `jac2024/app/com/claimsprocessing/`; the harness defaults to the MFA-off service account `uat-harness@esarks.com` (do NOT use the founder account, which is MFA-enrolled and will stall every browser scenario at the TOTP step).

```powershell
$env:UAT_PASSWORD = "<credential>"
$env:UAT_SCENARIO = "all"
node tests\uat\run-uat.mjs https://claimsprocessing-api-jlf45pqlma-uc.a.run.app
```

## Closure Rule

A workflow is MR2-closed only when:

1. The static contract passes.
2. The relevant UAT scenario is registered in the catalog.
3. Runtime browser/API proof passes when credentials are available.
4. The wiki and help docs describe the same behavior as the live UI.

---

## Review Epilog -- 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as a reference doc (UAT coverage matrix / closure record). Confirmed the runtime harness (`tests/uat/run-uat.mjs`) and Cloud Run target URL still exist in the repo under `jac2024/app/com/claimsprocessing/`; the matrix and scenario-family content remain a valid MR2-era inventory.
- Corrected the framing: MR2 is no longer "current scope" -- MR2 through MR6 are delivered and MR7 is the active backlog, so the Purpose now labels this as the MR2 historical closure record and links to PracticeForceOneMR7Table. Refreshed the Review date / Last updated to 2026-06-23 (content re-verified). Clarified the runtime command pattern (run from the claimsprocessing app dir; harness defaults to the MFA-off `uat-harness@esarks.com` account, not the founder account).
- The per-row "runtime pending" notes are preserved as the MR2-era proof state; many were likely superseded by later MR3-MR6 runtime UAT and DLP v2 journeys, but no per-row re-verification was performed in this pass -- left intact rather than fabricate updated statuses.
