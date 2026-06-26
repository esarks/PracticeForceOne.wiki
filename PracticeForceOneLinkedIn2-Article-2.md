# The Agent Contract

## Current-State Deep Dive Review - 2026-06-03

This document is part of the PracticeForceOne™ wiki-wide current-state review and modernization pass. It should be read as a living document that may be rewritten, reorganized, or corrected as the product state changes.

Current review baseline:

- Product-facing name: PracticeForceOne™. ClaimsProcessing is an implementation/repository artifact only and should not appear as the market-facing product name.
- Current product direction: standalone ambulatory clinic operations platform spanning portal intake, portal user review, patient chart, calendar/provider availability, Kanban workflow, encounter workflow, medications/RxNorm, reference-code maintenance, claims, mock payer workflows, staging controls, runtime logs, and admin maintenance.
- Major Release 2 premise: build the complete standalone PracticeForceOne™ solution without depending on Practice Fusion, eClinicalWorks, Epic, Cerner, or another EHR at runtime. External systems may inform import/archive planning only.
- Current deployed baseline (per /api/health, 2026-06-23): live prod build ~2048 (MR7 M7-73 /api/health DB probe, LIVE+VERIFIED). The earlier `3.1.448+build.1198.64a2b1103` (2026-06-03) is historical. Note: the local generated counter BUILD_NUMBER is 1618 and is NOT the live prod build.
- Current deployed portal/chart baseline includes Medicare Coverage help, visible portal medication Add action behavior, Reviewed actions for portal forms, and staff display of portal check-in insurance/card-file details in Patient Chart and Kanban.
- Current local, not-yet-deployed work includes portal **Use registration phone** for Best Phone fields, Patient Chart top-level **Chart Reviewed** and **Portal Forms Reviewed** actions, Patient Chart **Go to Kanban** focused patient link, and tolerant review-save parsing for empty JSON responses.
- Architecture constraint: all implementation plans must remain within JAC canonical constraints. Router endpoints belong in `server/ClaimsProcessingRouter.script`; do not introduce forbidden service/repository/entity/gateway layers.

Review status for this page: **In Deep-Dive Review** until explicitly marked **Complete Content** during the batch review pass.
## Current Content Review - 2026-06-02

This page has been reviewed for the current PracticeForceOne™ product direction and should be read with the following updates:

- PracticeForceOne™ is now positioned as an integrated clinic operations platform, not only a claims-processing or billing-only application.
- The current product scope includes patient portal intake, portal user administration, patient chart workspace, EHR/calendar workflows, provider availability, Kanban work management, coding/reference-code administration, claims, denials, payments, clearinghouse setup, staging controls, runtime logs, and administrative maintenance.
- The live application branding has moved to PracticeForceOne. Internal JAC router/source names remain implementation artifacts and should not be treated as product-facing names.
- The latest confirmed deployed application baseline (per /api/health, 2026-06-23) is live prod build ~2048 (MR7 M7-73 /api/health DB probe). The earlier `3.1.448+build.1198.64a2b1103` (2026-06-03) is historical. MR6 was DELIVERED 2026-06-22 (live build ~1953) and MR7 is the active backlog. Portal Medicare guidance, portal medication-row visibility, portal-form review actions, and portal check-in insurance/card-file review visibility shipped in earlier releases.
- Workbook description used for this review: LinkedIn article on defining an agent contract and reliable working boundaries.
- Rename relevance assessment: Medium - useful content, but migrate selectively after reviewing technical or campaign context.

Document-specific modernization notes:
- **LinkedIn / Campaign Content:**
  - LinkedIn content should be re-read as PracticeForceOne™ campaign material and should avoid obsolete pre-rename product naming or staging references.
  - Agent-building articles may remain founder-story content, but product mentions should align with PracticeForceOne™ and current platform scope.

Content status: **Complete Content** for the PracticeForceOne™ rename/content-modernization pass. Older implementation details that remain in this page should be treated as historical or technical context unless they match the current application state described above.

---

### Real Examples of How to Implement Real AIs as Working Agents (Article 2 of 9)

The most important file in my multi-agent workflow is not code.

It is the file that tells agents what not to touch.

In PracticeForceOne™, that file is `AGENTS.md`.

Git branches protect history. `AGENTS.md` protects intent.

The agents are not openly collaborating agent-to-agent in the way humans might imagine.

Most of the work is boundary-setting.

They coordinate through shared artifacts, shared resources, and shared delivery rules:

```text
Human = architect
AGENTS.md = shared command center
Claude / Agent1 = coordinator-orchestrator
Codex = bounded implementer / pattern executor
CI/CD = truth machine
Git = history and conflict control
```

The goal is not to make agents talk more. The goal is to make it safe for each one to work: lanes, protected files, build status, deploy locks, and CI/CD truth.

Four competent agents can still create chaos if they believe they own the same surface area.

So the coordination file makes ownership explicit:

```text
Agent1: coordination docs, ownership table, deploy ordering...
Agent2: Dashboard Kanban / Workflow Command Center...
Agent3: Script Builder run-output investigation and fix.
Agent4: LinkedIn article series...
```

That tells each agent where it can move quickly and where it needs coordination before touching anything.

The file also records active warnings. While Agent3 owned Script Builder, others were told to avoid:

```text
Agent1 and Agent2 should avoid editing Script Builder files
while Agent3 owns the output fix...
ui/public/script-builder.js
ui/public/script-builder.html
server/PracticeForceOneRouter.script
```

That prevented overlap.

Every iteration has a short paper trail:

```text
AGENTS.md: local lanes and warnings
PracticeForceOneAgentCoordination.md: shared command center
BuildPlan / UX / Kanban / Calendar docs: product state
CurrentTasksPlan.md: local task and proof
AutoTesting.md: what checks apply
memory/YYYY-MM-DD.md: raw continuity
```

Agents do not update every file every time. They touch the narrowest relevant state file, then record:

```text
Agent:
Lane:
Files touched:
Commands run:
Validation:
Commit/deploy:
Known gaps:
Next slice:
```

Without that contract, every new session has to infer ownership from the repository. That is a bad bet. Repositories show what exists, not always who is actively working where.

The agent contract turns hidden coordination into readable state.

That is what makes parallel agent work possible.

---

*How do your agents know what not to touch? If that rule lives only in your head, the next session is already at risk.*

*I'm currently open to new opportunities. If this AI-agent operating model is useful to your organization, let's connect.*

\#AI \#SoftwareEngineering \#AgentOrchestration \#MultiAgentSystems \#DeveloperProductivity \#OpenToWork

---

## Review Epilog - 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as marketing/narrative (LinkedIn article, "Article 2 of 9", on defining an agent contract via AGENTS.md). The article body (the agent-contract narrative, AGENTS.md / PracticeForceOneAgentCoordination.md references) is evergreen and accurate to the current shared-tree, multi-agent working model, so the prose was left untouched.
- Corrected the two stale verifiable build claims in the review prefaces: the cited deployed baseline `3.1.448+build.1198.64a2b1103` (2026-06-03) is historical; live prod is now ~2048 (MR7 M7-73 /api/health DB probe, LIVE+VERIFIED). Noted MR6 DELIVERED 2026-06-22 (~1953) and MR7 as the active backlog, and clarified the local generated counter (BUILD_NUMBER 1618) is not the live prod build.
- No founder action required.
