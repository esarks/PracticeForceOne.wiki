# The Minimum Viable Agent

## Current-State Deep Dive Review - 2026-06-03

This document is part of the PracticeForceOne™ wiki-wide current-state review and modernization pass. It should be read as a living document that may be rewritten, reorganized, or corrected as the product state changes.

Current review baseline:

- Product-facing name: PracticeForceOne™. ClaimsProcessing is an implementation/repository artifact only and should not appear as the market-facing product name.
- Current product direction: standalone ambulatory clinic operations platform spanning portal intake, portal user review, patient chart, calendar/provider availability, Kanban workflow, encounter workflow, medications/RxNorm, reference-code maintenance, claims, mock payer workflows, staging controls, runtime logs, and admin maintenance.
- Major Release 2 premise: build the complete standalone PracticeForceOne™ solution without depending on Practice Fusion, eClinicalWorks, Epic, Cerner, or another EHR at runtime. External systems may inform import/archive planning only.
- Current deployed baseline (per /api/health, 2026-06-23): live prod build ~2048 (MR7 M7-73 /api/health DB probe, LIVE+VERIFIED). The earlier `3.1.448+build.1198.64a2b1103` (2026-06-03) is historical. Note: local generated counter BUILD_NUMBER is 1618 and is NOT the live prod build.
- Current deployed portal/chart baseline includes Medicare Coverage help, visible portal medication Add action behavior, Reviewed actions for portal forms, and staff display of portal check-in insurance/card-file details in Patient Chart and Kanban.
- Current local, not-yet-deployed work includes portal **Use registration phone** for Best Phone fields, Patient Chart top-level **Chart Reviewed** and **Portal Forms Reviewed** actions, Patient Chart **Go to Kanban** focused patient link, and tolerant review-save parsing for empty JSON responses.
- Architecture constraint: all implementation plans must remain within JAC canonical constraints. Router endpoints belong in `server/ClaimsProcessingRouter.script`; do not introduce forbidden service/repository/entity/gateway layers.

Review status for this page: **In Deep-Dive Review** until explicitly marked **Complete Content** during the batch review pass.
## Current Content Review - 2026-06-02

This page has been reviewed for the current PracticeForceOne™ product direction and should be read with the following updates:

- PracticeForceOne™ is now positioned as an integrated clinic operations platform, not only a claims-processing or billing-only application.
- The current product scope includes patient portal intake, portal user administration, patient chart workspace, EHR/calendar workflows, provider availability, Kanban work management, coding/reference-code administration, claims, denials, payments, clearinghouse setup, staging controls, runtime logs, and administrative maintenance.
- The live application branding has moved to PracticeForceOne. Internal JAC router/source names remain implementation artifacts and should not be treated as product-facing names.
- The latest confirmed deployed application baseline (per /api/health, 2026-06-23) is live prod build ~2048 (MR7 M7-73 /api/health DB probe). The earlier `3.1.448+build.1198.64a2b1103` (2026-06-03) is historical. MR6 (wave-1 security + UX pillar + section-R audit) was DELIVERED 2026-06-22 at live build ~1953; MR7 is the active backlog. Portal Medicare guidance, portal medication-row visibility, portal-form review actions, and portal check-in insurance/card-file review visibility are long since deployed.
- Workbook description used for this review: LinkedIn article on the minimum viable AI agent concept.
- Rename relevance assessment: Medium - useful content, but migrate selectively after reviewing technical or campaign context.

Document-specific modernization notes:
- **LinkedIn / Campaign Content:**
  - LinkedIn content should be re-read as PracticeForceOne™ campaign material and should avoid obsolete pre-rename product naming or staging references.
  - Agent-building articles may remain founder-story content, but product mentions should align with PracticeForceOne™ and current platform scope.

Content status: **Complete Content** for the PracticeForceOne™ rename/content-modernization pass. Older implementation details that remain in this page should be treated as historical or technical context unless they match the current application state described above.

---

### Real Examples of How to Implement Real AIs as Working Agents (Article 1 of 9)

The first implementation step is not writing code.

It is turning a model into an agent.

A model can answer questions. An agent needs identity, a working directory, context, ownership, permissions, and handoff rules.

Here is the concrete example from PracticeForceOne™: Agent1, launched first as a Claude Code coordinator.

Agent1 is not just "another AI session." Agent1 is the orchestrating agent:

```text
Agent1: Claude Code coordinator.
Owns build plan, ownership table,
deploy ordering, UX coordination, and handoffs.
```

That lane matters because Agent1 owns the connective tissue: boundaries, deploy order, UX coordination, handoffs, and what execution agents should do next. Kanban here means product work for coordinating clinical/RCM workflows, not agent coordination.

Start in the real folder:

```powershell
cd C:\Users\ptm\OneDrive\Documents\GitHub\ArchitectsCompanion\jac2024\app\com\claimsprocessing
claude --dangerously-skip-permissions
```

Codex still matters. I use it as a bounded execution agent:

```powershell
codex -- --ask-for-approval never
```

For orchestration, I give Claude Code the edge: subagents, hooks, MCP, long-form reasoning, shared context, and manager behavior.

This could be the initial `AGENTS.md` file. It does not need to be huge; it naturally becomes more contextual as work is performed:

```text
# AGENTS.md

Startup:
1. Read SOUL.md.
2. Read USER.md.
3. Read memory/today and yesterday.
4. Read coordination docs.
5. Check git status in app and wiki.

Rules:
- Use your assigned agent name.
- Stay in your lane.
- Do not revert another agent's work.
- Validate before commit.
- Push completed work.

Handoff:
Agent, lane, files, commands,
validation, commit/build, gaps, next step.
```

That is safer than giving an AI full autonomy with no lane, no lock, and no proof â€” because here autonomy is bounded by folder, coordination files, lane ownership, deploy locks, Git, and CI/CD.

Agent1 can now answer practical questions before acting:

- Am I coordinating or implementing?
- Which files are already owned?
- Is a deploy in progress?
- What build is live?
- Which docs need updates?
- What proof is required before handoff?

Without this, "Agent1" would just be a chat label.

With it, Agent1 becomes a working role inside the software delivery system.

That is the minimum viable agent: identity, folder, memory, lane, autonomy, and handoff rules.

Not a bigger prompt. A repeatable launch procedure.

---

*What does your AI agent know before it starts working: who it is, where it is, what it owns, and what it must not touch?*

*If you want the starter AGENTS.md template or want me to continue this series, leave a comment.*

*I'm currently open to new opportunities. If this AI-agent operating model is useful to your organization, let's connect.*

\#AI \#SoftwareEngineering \#AgentOrchestration \#DeveloperProductivity \#BuildingInPublic \#OpenToWork

---

## Review Epilog - 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as marketing/narrative (LinkedIn "minimum viable agent" article, evergreen founder-story content). The article body (Agent1 orchestration model, AGENTS.md template, launch procedure) is evergreen and was left untouched.
- Corrected stale verifiable build claims in the two review prefaces: the cited deployed baseline `3.1.448+build.1198.64a2b1103` (2026-06-03) is historical; live prod is now ~2048 (MR7 M7-73 /api/health DB probe). Noted MR6 DELIVERED 2026-06-22 (~1953) and MR7 as the active backlog, and clarified the local generated counter (BUILD_NUMBER 1618) is not the live prod build.
- Left in place (not load-bearing factual errors, marketing tone preserved): two mojibake artifacts (the em-dash on the "safer than giving an AI" line, and the leading-backslash hashtag escapes) and the older "In Deep-Dive Review" / "Complete Content" review-status labels from the prior June 2-3 pass.
