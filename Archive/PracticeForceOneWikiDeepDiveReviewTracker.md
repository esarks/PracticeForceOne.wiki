# PracticeForceOne Wiki Deep-Dive Review Tracker

Review date: 2026-06-05 (original MR2-era pass)
Last updated: 2026-06-23 (truth-pass header reconciliation)

> NOTE (2026-06-23): This tracker was authored during the MR2 review pass and its
> Progress Log below is a RETROSPECTIVE record of that 2026-06-05 work -- it is
> preserved as history, not rewritten. The product has since advanced well past
> MR2: MR2-MR6 are DELIVERED and MR7 is the ACTIVE backlog
> ([PracticeForceOneMR7Table.md](<PracticeForceOneMR7Table.md>)). The build
> numbers and "current local not-yet-deployed work" cited below are MR2-era and
> are NOT the current live state. For live truth check
> `GET /api/health` (version `<version>+build.<number>.<commit>` plus provenance);
> the live prod build is ~2048 (M7-73 /api/health DB probe).

## Purpose

This tracker controlled the long-running deep-dive review of every PracticeForceOne wiki document during the MR2 pass. Each document had a current-state review preface added. The intended next pass was substantive: confirm, rewrite, or retire content so it matches the current product state.

## Review Baseline (as of the original 2026-06-05 MR2 pass -- historical)

- PracticeForceOne is the product-facing name (still current).
- Major Release 2 was, at the time, a standalone PracticeForceOne build with mock payer/clearinghouse infrastructure until real integrations were approved. (MR2 is now DELIVERED/historical; MR6 delivered 2026-06-22; MR7 is the active backlog.)
- Deployed baseline AT THE TIME: 3.1.448+build.1245.b035090b56, deployed 2026-06-05. (Stale -- live prod is now ~build 2048; see the note above.)
- Canonical full product inventory: [PracticeForceOneMRMR2CompleteReleaseContents.md](<PracticeForceOneMRMR2CompleteReleaseContents.md>).
- The portal/chart baseline and "current local not-yet-deployed work" bullets below described MR2-era increments that have since shipped; they are retained only as a record of the 2026-06-05 state.
- Then-deployed portal/chart baseline included Medicare Coverage help, visible portal medication Add action behavior, Reviewed actions for portal forms, and staff display of portal check-in insurance/card-file details in Patient Chart and Kanban.
- Then-local not-yet-deployed work: portal **Use registration phone** action for Best Phone fields, Patient Chart top-level **Chart Reviewed** and **Portal Forms Reviewed** actions, Patient Chart **Go to Kanban** focused patient link, and tolerant review-save parsing for empty JSON responses.
- All implementation plans must preserve JAC canonical architecture (still current).

## Progress Log

### 2026-06-05 Batch 1

- Corrected stale current-state baseline language across all `PracticeForceOne*.md` wiki pages to deployed build `1198`.
- Reclassified portal Medicare help, portal medication Add visibility, portal-form Reviewed actions, and portal check-in insurance/card-file review display as deployed build `1198` behavior.
- Reclassified portal registration-phone copy, Patient Chart top review actions, Patient Chart **Go to Kanban**, and empty-response review-save parsing as local post-1198 work pending deploy.
- Added substantive current-state correction sections to [PracticeForceOnePortal.md](PracticeForceOnePortal.md), [PracticeForceOneKanban.md](PracticeForceOneKanban.md), and [PracticeForceOneCalendar.md](PracticeForceOneCalendar.md).
- Updated [PracticeForceOneFullUserGuide.md](PracticeForceOneFullUserGuide.md), [PracticeForceOneMajorRelease2.md](PracticeForceOneMajorRelease2.md), and [PracticeForceOneMR2ImplementationBacklog.md](PracticeForceOneMR2ImplementationBacklog.md) so their training/startup baselines match the current product state.
- Normalized Markdown trailing whitespace and extra blank EOFs introduced by the baseline correction pass.
- Validation: `rg` found no remaining old baseline or old local-Medicare deployment language in `PracticeForceOne*.md`; `git diff --check -- "*.md"` passed.

### 2026-06-05 Batch 2

- Deep-reviewed [PracticeForceOneHowToSchedule.md](PracticeForceOneHowToSchedule.md) for current Calendar labels, waitlist **Use Slot** behavior, scheduled-state safety, Provider Calendar/Availability Template ownership, and Kanban handoff rules.
- Marked [PracticeForceOneHowToScheduling.md](PracticeForceOneHowToScheduling.md) as a deliberate redirect/stub to the maintained scheduling guide.
- Reframed [PracticeForceOneWorkflowUserGuide.md](PracticeForceOneWorkflowUserGuide.md) from a claims-only guide into the RCM portion of the current portal-to-payment workflow.
- Reframed [PracticeForceOneEHR.md](PracticeForceOneEHR.md) so the standalone MR2 build is the current recommendation and layer-on-EHR is only a possible future commercial alternative.
- Updated [PracticeForceOnePracticeEHR.md](PracticeForceOnePracticeEHR.md) with the current deployed portal/chart/calendar/Kanban implementation state and seeded standalone MR2 direction.
- Corrected [PracticeForceOneMR2DayBoardLaneContract.md](PracticeForceOneMR2DayBoardLaneContract.md) card identity formatting and [PracticeForceOneMR2SourceOfTruthWorksheet.md](PracticeForceOneMR2SourceOfTruthWorksheet.md) so no real clinic/legacy export is treated as an MR2 implementation blocker.
- Validation: focused contradiction search and `git diff --check` passed for the Batch 2 documents.

### 2026-06-05 Batch 3

- Reviewed [PracticeForceOneMR2PilotScopeWorksheet.md](PracticeForceOneMR2PilotScopeWorksheet.md); confirmed it already aligns to a seeded synthetic pilot with no real-clinic dependency.
- Updated [PracticeForceOneMR2UATEvidenceMatrix.md](PracticeForceOneMR2UATEvidenceMatrix.md) to add the deployed portal/chart baseline, exact post-1198 local work, and priority standalone MR2 evidence paths.
- Updated [PracticeForceOneMR2StagingImportSafetyPlan.md](PracticeForceOneMR2StagingImportSafetyPlan.md) to distinguish import rollback from staging **clear staged test data**, including clear/removal proof for staged users, portal users, Kanban cards, encounters, rules/cards created for staging, and staged RCM artifacts while preserving explicitly retained runtime/audit/clearinghouse configuration.
- Updated [PracticeForceOneMR2StandaloneRCMChecklist.md](PracticeForceOneMR2StandaloneRCMChecklist.md) to define MR2 RCM acceptance around mock-backed workflow proof, not production payer connectivity.
- Validation: focused contradiction search and `git diff --check` passed for Batch 3 MR2 evidence/safety/RCM documents.

### 2026-06-05 Batch 4

- Updated [PracticeForceOneMR2ImportPreviewSpec.md](PracticeForceOneMR2ImportPreviewSpec.md) so import preview remains required for future conversion files, but is no longer described as an MR2 blocker when seeded standalone data is available.
- Updated [PracticeForceOneMR2LegacyArchiveChecklist.md](PracticeForceOneMR2LegacyArchiveChecklist.md) so legacy archive support is framed as future conversion/history support, not a runtime dependency for MR2.
- Updated [PracticeForceOneMR2StandaloneSolutionPlan.md](PracticeForceOneMR2StandaloneSolutionPlan.md) with explicit completion criteria for a no-real-clinic MR2 build using seeded data and mock external services.
- Updated [PracticeForceOneMR2ImplementationBacklog.md](PracticeForceOneMR2ImplementationBacklog.md) with `MR2-A1-007` for the local post-1198 patient-chart/portal review and navigation slice that still needs deploy/runtime proof.
- Validation: focused contradiction search and `git diff --check` passed for Batch 4 MR2 import/archive/standalone/backlog documents.

## Status Definitions

- **Preface Added:** current-state review intro has been added, but the full document has not yet been deeply reconciled.
- **Complete Content:** document has current-state review coverage and should be maintained against the canonical inventory.
- **Complete Content:** document has been deeply reviewed against the current product state and updated as needed.
- **Retire Candidate:** document may be obsolete, duplicate, or better merged elsewhere.

## Review Queue

| Batch | Document | Status | Action Needed | Notes |
| --- | --- | --- | --- | --- |
| 4 - Supporting product documentation | [PracticeForceOne.md](PracticeForceOne.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 4 - Supporting product documentation | [PracticeForceOneAgentCoordination.md](PracticeForceOneAgentCoordination.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 3 - Technical and infrastructure | [PracticeForceOneAI.md](PracticeForceOneAI.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 3 - Technical and infrastructure | [PracticeForceOneAIPrompts.md](PracticeForceOneAIPrompts.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneBrochure.md](PracticeForceOneBrochure.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneBusinessAnalysis.md](PracticeForceOneBusinessAnalysis.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneBusinessOpportunity.md](PracticeForceOneBusinessOpportunity.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneBusinessPlan.md](PracticeForceOneBusinessPlan.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 1 - Operating workflow and MR2 | [PracticeForceOneCalendar.md](PracticeForceOneCalendar.md) | Complete Content | Rewrite training/use-case sections to match current app behavior and portal/check-in/Kanban flow. | Batch 1 current-state correction added; deeper historical cleanup still needed |
| 3 - Technical and infrastructure | [PracticeForceOneCommercialDbSchema.md](PracticeForceOneCommercialDbSchema.md) | Preface Added | Reconcile schema claims with canonical XML/generated data and current JAC constraints. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneComparisonDeepDivetoWaystar.md](PracticeForceOneComparisonDeepDivetoWaystar.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneCompetitorComparison.md](PracticeForceOneCompetitorComparison.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 3 - Technical and infrastructure | [PracticeForceOneDbSchema.md](PracticeForceOneDbSchema.md) | Preface Added | Reconcile schema claims with canonical XML/generated data and current JAC constraints. | Pending substantive pass |
| 3 - Technical and infrastructure | [PracticeForceOneEDI.md](PracticeForceOneEDI.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 1 - Operating workflow and MR2 | [PracticeForceOneEHR.md](PracticeForceOneEHR.md) | Complete Content | Rewrite training/use-case sections to match current app behavior and portal/check-in/Kanban flow. | Batch 2 MR2 standalone correction added; full gap list still historical |
| 2 - Business, sales, and market narrative | [PracticeForceOneEpicCernerComparison.md](PracticeForceOneEpicCernerComparison.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneExecutiveSales.md](PracticeForceOneExecutiveSales.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneFounderRoadmap.md](PracticeForceOneFounderRoadmap.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 4 - Supporting product documentation | [PracticeForceOneFullFeatures.md](PracticeForceOneFullFeatures.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 1 - Operating workflow and MR2 | [PracticeForceOneFullUserGuide.md](PracticeForceOneFullUserGuide.md) | Complete Content | Rewrite training/use-case sections to match current app behavior and portal/check-in/Kanban flow. | Batch 1 baseline corrected; chapter-by-chapter reconciliation still needed |
| 1 - Operating workflow and MR2 | [PracticeForceOneFullUserGuideV1_0.md](PracticeForceOneFullUserGuideV1_0.md) | Preface Added | Rewrite training/use-case sections to match current app behavior and portal/check-in/Kanban flow. | Pending substantive pass |
| 3 - Technical and infrastructure | [PracticeForceOneGCP.md](PracticeForceOneGCP.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 3 - Technical and infrastructure | [PracticeForceOneHL7.md](PracticeForceOneHL7.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 1 - Operating workflow and MR2 | [PracticeForceOneHowToSchedule.md](PracticeForceOneHowToSchedule.md) | Complete Content | Rewrite training/use-case sections to match current app behavior and portal/check-in/Kanban flow. | Batch 2 current scheduling how-to complete |
| 1 - Operating workflow and MR2 | [PracticeForceOneHowToScheduling.md](PracticeForceOneHowToScheduling.md) | Complete Content | Rewrite training/use-case sections to match current app behavior and portal/check-in/Kanban flow. | Batch 2 marked as redirect/stub to canonical scheduling guide |
| 1 - Operating workflow and MR2 | [PracticeForceOneKanban.md](PracticeForceOneKanban.md) | Complete Content | Rewrite training/use-case sections to match current app behavior and portal/check-in/Kanban flow. | Batch 1 current-state correction added; deeper historical cleanup still needed |
| 2 - Business, sales, and market narrative | [PracticeForceOneLinkedIn.md](PracticeForceOneLinkedIn.md) | Preface Added | Review for public-facing accuracy, trademark wording, and no stale staging/internal claims. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneLinkedIn2.md](PracticeForceOneLinkedIn2.md) | Preface Added | Review for public-facing accuracy, trademark wording, and no stale staging/internal claims. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneLinkedIn2-Announcement.md](PracticeForceOneLinkedIn2-Announcement.md) | Preface Added | Review for public-facing accuracy, trademark wording, and no stale staging/internal claims. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneLinkedIn2-Article-1.md](PracticeForceOneLinkedIn2-Article-1.md) | Preface Added | Review for public-facing accuracy, trademark wording, and no stale staging/internal claims. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneLinkedIn2-Article-2.md](PracticeForceOneLinkedIn2-Article-2.md) | Preface Added | Review for public-facing accuracy, trademark wording, and no stale staging/internal claims. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneLinkedIn2-Article-3.md](PracticeForceOneLinkedIn2-Article-3.md) | Preface Added | Review for public-facing accuracy, trademark wording, and no stale staging/internal claims. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneLinkedIn2-Article-4.md](PracticeForceOneLinkedIn2-Article-4.md) | Preface Added | Review for public-facing accuracy, trademark wording, and no stale staging/internal claims. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneLinkedIn2-Article-5.md](PracticeForceOneLinkedIn2-Article-5.md) | Preface Added | Review for public-facing accuracy, trademark wording, and no stale staging/internal claims. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneLinkedIn2-Article-6.md](PracticeForceOneLinkedIn2-Article-6.md) | Preface Added | Review for public-facing accuracy, trademark wording, and no stale staging/internal claims. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneLinkedIn2-Article-7.md](PracticeForceOneLinkedIn2-Article-7.md) | Preface Added | Review for public-facing accuracy, trademark wording, and no stale staging/internal claims. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneLinkedIn2-Article-8.md](PracticeForceOneLinkedIn2-Article-8.md) | Preface Added | Review for public-facing accuracy, trademark wording, and no stale staging/internal claims. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneLinkedIn2-Article-9.md](PracticeForceOneLinkedIn2-Article-9.md) | Preface Added | Review for public-facing accuracy, trademark wording, and no stale staging/internal claims. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneLinkedIn-Article-1.md](PracticeForceOneLinkedIn-Article-1.md) | Preface Added | Review for public-facing accuracy, trademark wording, and no stale staging/internal claims. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneLinkedIn-Article-2.md](PracticeForceOneLinkedIn-Article-2.md) | Preface Added | Review for public-facing accuracy, trademark wording, and no stale staging/internal claims. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneLinkedIn-Article-3.md](PracticeForceOneLinkedIn-Article-3.md) | Preface Added | Review for public-facing accuracy, trademark wording, and no stale staging/internal claims. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneLinkedIn-Article-4.md](PracticeForceOneLinkedIn-Article-4.md) | Preface Added | Review for public-facing accuracy, trademark wording, and no stale staging/internal claims. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneLinkedIn-Article-5.md](PracticeForceOneLinkedIn-Article-5.md) | Preface Added | Review for public-facing accuracy, trademark wording, and no stale staging/internal claims. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneLinkedIn-Article-6.md](PracticeForceOneLinkedIn-Article-6.md) | Preface Added | Review for public-facing accuracy, trademark wording, and no stale staging/internal claims. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneLinkedIn-Article-7.md](PracticeForceOneLinkedIn-Article-7.md) | Preface Added | Review for public-facing accuracy, trademark wording, and no stale staging/internal claims. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneLinkedIn-Article-8.md](PracticeForceOneLinkedIn-Article-8.md) | Preface Added | Review for public-facing accuracy, trademark wording, and no stale staging/internal claims. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneLinkedIn-Article-Intro.md](PracticeForceOneLinkedIn-Article-Intro.md) | Preface Added | Review for public-facing accuracy, trademark wording, and no stale staging/internal claims. | Pending substantive pass |
| 3 - Technical and infrastructure | [PracticeForceOneLogging.md](PracticeForceOneLogging.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 1 - Operating workflow and MR2 | [PracticeForceOneMajorRelease2.md](PracticeForceOneMajorRelease2.md) | Complete Content | Reconcile against standalone MR2 execution plan and current agent responsibilities. | Pending substantive pass |
| 3 - Technical and infrastructure | [PracticeForceOneMicroservices.md](PracticeForceOneMicroservices.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 3 - Technical and infrastructure | [PracticeForceOneMocks.md](PracticeForceOneMocks.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 1 - Operating workflow and MR2 | [PracticeForceOneMR2DayBoardLaneContract.md](PracticeForceOneMR2DayBoardLaneContract.md) | Complete Content | Reconcile against standalone MR2 execution plan and current agent responsibilities. | Batch 2 source-record/card identity correction added |
| 1 - Operating workflow and MR2 | [PracticeForceOneMR2ImplementationBacklog.md](PracticeForceOneMR2ImplementationBacklog.md) | Complete Content | Reconcile against standalone MR2 execution plan and current agent responsibilities. | Batch 4 added `MR2-A1-007` for local post-1198 portal/chart review/navigation deploy proof |
| 1 - Operating workflow and MR2 | [PracticeForceOneMR2ImportPreviewSpec.md](PracticeForceOneMR2ImportPreviewSpec.md) | Complete Content | Reconcile against standalone MR2 execution plan and current agent responsibilities. | Batch 4 import optional/no-real-export correction added |
| 1 - Operating workflow and MR2 | [PracticeForceOneMR2LegacyArchiveChecklist.md](PracticeForceOneMR2LegacyArchiveChecklist.md) | Complete Content | Reconcile against standalone MR2 execution plan and current agent responsibilities. | Batch 4 archive support-not-runtime correction added |
| 1 - Operating workflow and MR2 | [PracticeForceOneMR2PilotScopeWorksheet.md](PracticeForceOneMR2PilotScopeWorksheet.md) | Complete Content | Reconcile against standalone MR2 execution plan and current agent responsibilities. | Batch 3 reviewed; seeded synthetic pilot scope is current |
| 1 - Operating workflow and MR2 | [PracticeForceOneMR2SourceOfTruthWorksheet.md](PracticeForceOneMR2SourceOfTruthWorksheet.md) | Complete Content | Reconcile against standalone MR2 execution plan and current agent responsibilities. | Batch 2 seeded standalone correction added |
| 1 - Operating workflow and MR2 | [PracticeForceOneMR2StagingImportSafetyPlan.md](PracticeForceOneMR2StagingImportSafetyPlan.md) | Complete Content | Reconcile against standalone MR2 execution plan and current agent responsibilities. | Batch 3 staging clear vs import rollback correction added |
| 1 - Operating workflow and MR2 | [PracticeForceOneMR2StandaloneRCMChecklist.md](PracticeForceOneMR2StandaloneRCMChecklist.md) | Complete Content | Reconcile against standalone MR2 execution plan and current agent responsibilities. | Batch 3 mock-backed RCM acceptance correction added |
| 1 - Operating workflow and MR2 | [PracticeForceOneMR2StandaloneSolutionPlan.md](PracticeForceOneMR2StandaloneSolutionPlan.md) | Complete Content | Reconcile against standalone MR2 execution plan and current agent responsibilities. | Batch 4 completion without real clinic correction added |
| 1 - Operating workflow and MR2 | [PracticeForceOneMR2UATEvidenceMatrix.md](PracticeForceOneMR2UATEvidenceMatrix.md) | Complete Content | Reconcile against standalone MR2 execution plan and current agent responsibilities. | Batch 3 standalone evidence priority correction added |
| 3 - Technical and infrastructure | [PracticeForceOneNginx.md](PracticeForceOneNginx.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneOnePager.md](PracticeForceOneOnePager.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 3 - Technical and infrastructure | [PracticeForceOneOpenSearch.md](PracticeForceOneOpenSearch.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 3 - Technical and infrastructure | [PracticeForceOneOrganizations.md](PracticeForceOneOrganizations.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 1 - Operating workflow and MR2 | [PracticeForceOnePortal.md](PracticeForceOnePortal.md) | Complete Content | Rewrite training/use-case sections to match current app behavior and portal/check-in/Kanban flow. | Batch 1 current-state correction added; deeper historical cleanup still needed |
| 1 - Operating workflow and MR2 | [PracticeForceOnePracticeEHR.md](PracticeForceOnePracticeEHR.md) | Complete Content | Rewrite training/use-case sections to match current app behavior and portal/check-in/Kanban flow. | Batch 2 current implementation correction added |
| 1 - Operating workflow and MR2 | [PracticeForceOnePracticeEHRBuildPlan.md](PracticeForceOnePracticeEHRBuildPlan.md) | Preface Added | Rewrite training/use-case sections to match current app behavior and portal/check-in/Kanban flow. | Pending substantive pass |
| 1 - Operating workflow and MR2 | [PracticeForceOnePracticeEHRCapabilities.md](PracticeForceOnePracticeEHRCapabilities.md) | Preface Added | Rewrite training/use-case sections to match current app behavior and portal/check-in/Kanban flow. | Pending substantive pass |
| 1 - Operating workflow and MR2 | [PracticeForceOnePracticeEHRCapabilityResearch.md](PracticeForceOnePracticeEHRCapabilityResearch.md) | Preface Added | Rewrite training/use-case sections to match current app behavior and portal/check-in/Kanban flow. | Pending substantive pass |
| 1 - Operating workflow and MR2 | [PracticeForceOnePracticeEHRClinicalDataDepth.md](PracticeForceOnePracticeEHRClinicalDataDepth.md) | Preface Added | Rewrite training/use-case sections to match current app behavior and portal/check-in/Kanban flow. | Pending substantive pass |
| 1 - Operating workflow and MR2 | [PracticeForceOnePracticeEHRCodebaseMap.md](PracticeForceOnePracticeEHRCodebaseMap.md) | Preface Added | Rewrite training/use-case sections to match current app behavior and portal/check-in/Kanban flow. | Pending substantive pass |
| 1 - Operating workflow and MR2 | [PracticeForceOnePracticeEHRFeatureImplementationChecklist.md](PracticeForceOnePracticeEHRFeatureImplementationChecklist.md) | Preface Added | Rewrite training/use-case sections to match current app behavior and portal/check-in/Kanban flow. | Pending substantive pass |
| 1 - Operating workflow and MR2 | [PracticeForceOnePracticeEHRPartnerEventLog.md](PracticeForceOnePracticeEHRPartnerEventLog.md) | Preface Added | Rewrite training/use-case sections to match current app behavior and portal/check-in/Kanban flow. | Pending substantive pass |
| 1 - Operating workflow and MR2 | [PracticeForceOnePracticeEHRUATSeedInventory.md](PracticeForceOnePracticeEHRUATSeedInventory.md) | Preface Added | Rewrite training/use-case sections to match current app behavior and portal/check-in/Kanban flow. | Pending substantive pass |
| 2 - Business, sales, and market narrative | [PracticeForceOneROICalculator.md](PracticeForceOneROICalculator.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 4 - Supporting product documentation | [PracticeForceOneUXOverhaul.md](PracticeForceOneUXOverhaul.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 4 - Supporting product documentation | [PracticeForceOneWorkflow.md](PracticeForceOneWorkflow.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 4 - Supporting product documentation | [PracticeForceOneWorkflowDescription.md](PracticeForceOneWorkflowDescription.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 4 - Supporting product documentation | [PracticeForceOneWorkflowInventory.md](PracticeForceOneWorkflowInventory.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 4 - Supporting product documentation | [PracticeForceOneWorkflowUATCoverage.md](PracticeForceOneWorkflowUATCoverage.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 4 - Supporting product documentation | [PracticeForceOneWorkflowUATCoverageProof.md](PracticeForceOneWorkflowUATCoverageProof.md) | Preface Added | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Pending substantive pass |
| 1 - Operating workflow and MR2 | [PracticeForceOneWorkflowUserGuide.md](PracticeForceOneWorkflowUserGuide.md) | Complete Content | Deep review and rewrite if current behavior, MR2 premise, or product naming is stale. | Batch 2 patient-to-cash correction added; claims walkthrough still historical |

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Verified this is a STATUS document: an MR2-era review tracker (Progress Log dated 2026-06-05) whose batch entries are a retrospective record and were preserved as history, not rewritten.
- Confirmed against ground truth and the repo that the doc's "current" framing is stale: MR2-MR6 are now DELIVERED (MR6 delivered 2026-06-22) and MR7 is the ACTIVE backlog ([PracticeForceOneMR7Table.md](<PracticeForceOneMR7Table.md>)); the cited deployed baseline build.1245 / build.1198 is far behind live prod (~build 2048, M7-73 /api/health DB probe). The local build-manifest counter is 1618 (generatedAt 2026-06-23) and is a LOCAL counter, not the live build.
- Corrected the header and Review Baseline section in place: added a 2026-06-23 reconciliation note pointing to /api/health as live-truth source and to the MR7 table; refreshed "Last updated"; reframed the MR2 standalone premise and the deployed/local-work bullets as historical (2026-06-05) rather than current; converted the inventory link to a relative `[Page](<Page.md>)` form.
- Flagged for founder: the bulk of this tracker (Status Definitions, the 80+ row Review Queue, the per-document Batch logs) was scoped to the MR2 review pass and still references the MR2 premise throughout. It was NOT row-by-row re-reconciled in this truth-pass (out of scope: that is a substantive content rewrite). Consider retiring or re-baselining this tracker for the MR6/MR7 era, or marking it explicitly closed/archival.
