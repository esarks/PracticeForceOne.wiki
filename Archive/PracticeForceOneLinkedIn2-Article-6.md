# How I Scope Work for Codex

## Current-State Deep Dive Review - 2026-06-03

This document is part of the PracticeForceOne™ wiki-wide current-state review and modernization pass. It should be read as a living document that may be rewritten, reorganized, or corrected as the product state changes.

Current review baseline:

- Product-facing name: PracticeForceOne™. ClaimsProcessing is an implementation/repository artifact only and should not appear as the market-facing product name.
- Current product direction: standalone ambulatory clinic operations platform spanning portal intake, portal user review, patient chart, calendar/provider availability, Kanban workflow, encounter workflow, medications/RxNorm, reference-code maintenance, claims, mock payer workflows, staging controls, runtime logs, and admin maintenance.
- Major Release 2 premise: build the complete standalone PracticeForceOne™ solution without depending on Practice Fusion, eClinicalWorks, Epic, Cerner, or another EHR at runtime. External systems may inform import/archive planning only.
- Deployed baseline as of this preface (2026-06-03): `3.1.448+build.1198.64a2b1103`. NOTE (2026-06-23): superseded -- MR6 delivered 2026-06-22 and MR7 is the active backlog; live prod build has advanced to ~2048. The 1198 figure is a historical snapshot, not the current live build.
- Current deployed portal/chart baseline includes Medicare Coverage help, visible portal medication Add action behavior, Reviewed actions for portal forms, and staff display of portal check-in insurance/card-file details in Patient Chart and Kanban.
- Current local, not-yet-deployed work includes portal **Use registration phone** for Best Phone fields, Patient Chart top-level **Chart Reviewed** and **Portal Forms Reviewed** actions, Patient Chart **Go to Kanban** focused patient link, and tolerant review-save parsing for empty JSON responses.
- Architecture constraint: all implementation plans must remain within JAC canonical constraints. Router endpoints belong in `server/ClaimsProcessingRouter.script`; do not introduce forbidden service/repository/entity/gateway layers.

Review status for this page: **In Deep-Dive Review** until explicitly marked **Complete Content** during the batch review pass.
## Current Content Review - 2026-06-02

This page has been reviewed for the current PracticeForceOne™ product direction and should be read with the following updates:

- PracticeForceOne™ is now positioned as an integrated clinic operations platform, not only a claims-processing or billing-only application.
- The current product scope includes patient portal intake, portal user administration, patient chart workspace, EHR/calendar workflows, provider availability, Kanban work management, coding/reference-code administration, claims, denials, payments, clearinghouse setup, staging controls, runtime logs, and administrative maintenance.
- The live application branding has moved to PracticeForceOne. Internal JAC router/source names remain implementation artifacts and should not be treated as product-facing names.
- The deployed baseline confirmed at the time of this preface (2026-06-03) was `3.1.448+build.1198.64a2b1103`. NOTE (2026-06-23): this is now historical -- live prod build has advanced to ~2048 (MR6 delivered 2026-06-22, MR7 active). Portal Medicare guidance, portal medication-row visibility, portal-form review actions, and portal check-in insurance/card-file review visibility were deployed in that earlier window.
- Workbook description used for this review: LinkedIn article on scoping work for Codex and agent execution.
- Rename relevance assessment: Medium - useful content, but migrate selectively after reviewing technical or campaign context.

Document-specific modernization notes:
- **LinkedIn / Campaign Content:**
  - LinkedIn content should be re-read as PracticeForceOne™ campaign material and should avoid obsolete pre-rename product naming or staging references.
  - Agent-building articles may remain founder-story content, but product mentions should align with PracticeForceOne™ and current platform scope.

Content status: **Complete Content** for the PracticeForceOne™ rename/content-modernization pass. Older implementation details that remain in this page should be treated as historical or technical context unless they match the current application state described above.

---

### Real Examples of How to Implement Real AIs as Working Agents (Article 6 of 9)

A vague AI task creates vague AI work.

A bounded task creates an increment.

That is the difference between using Codex as a chat assistant and using Codex as a working agent.

In PracticeForceOne™, Codex is strongest when the task has sharp edges:

- owned files
- forbidden files
- expected behavior
- verification commands
- a clear stop condition

Here is the shape of a real task I would give Codex:

```text
Own:
- ui/public/kanban.js
- tests/ui/verify-kanban-static.mjs

Do not edit:
- Calendar files
- Script Builder files

Goal:
Add a static guard for the new Kanban lane labels.

Verify:
node --check ui/public/kanban.js
node tests/ui/verify-kanban-static.mjs
```

That is small on purpose.

It tells the agent where to work. It tells the agent where not to work. It defines the behavior. It defines the proof.

The "do not edit" section matters.

In this project, Agent1 owns Calendar, Agent2 owns Kanban, Agent3 owns Script Builder, and Agent4 owns wiki content. If a Codex task crosses those boundaries casually, it can create coordination problems even if the code is good.

Boundaries are not there to slow the agent down.

They are there so the agent can move quickly without creating cleanup work.

The verification commands matter too.

Codex should not decide that the work is complete because the diff looks reasonable. It should run the checks that match the slice.

For a Kanban static change, that might be:

```text
node --check ui/public/kanban.js
node tests/ui/verify-kanban-static.mjs
```

Those are real verification commands from the Kanban work. One memory note records:

```text
Verification passed:
node --check ui/public/kanban.js
node tests/ui/verify-kanban-static.mjs 54/54
```

For a router change, the proof would be different.

The pattern is the same: bounded task, bounded files, bounded verification.

That is where Codex shines.

I do not send Codex ambiguity if I can avoid it. I send it a well-shaped increment.

The better the boundary, the better the result.

---

*When you give an AI coding task, do you specify what files it owns and what verification proves success?*

*I'm currently open to new opportunities. If this AI-agent operating model is useful to your organization, let's connect.*

\#AI \#Codex \#SoftwareEngineering \#AgentOrchestration \#DeveloperProductivity \#OpenToWork

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as marketing/narrative (LinkedIn article, Article 6 of 9, on scoping bounded tasks for Codex agents). The article body (lines 38+) is evergreen founder-story content with no platform/factual errors; tone and voice left unchanged.
- Corrected the two stale "current deployed baseline" claims in the 2026-06-02/06-03 review prefaces that cited `3.1.448+build.1198.64a2b1103` as the live build: annotated both as historical 2026-06-03 snapshots and noted live prod has since advanced to ~2048 (MR6 delivered 2026-06-22, MR7 the active backlog). Did not rewrite the prose.
- Note: build 1198 was the verified live build at the time of the original preface; the local generated counter is now 1618 (2026-06-23) and live prod is ~2048 per the M7-73 /api/health probe. No fabricated numbers introduced.
