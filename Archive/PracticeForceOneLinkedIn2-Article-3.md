# Agent Memory

## Current-State Deep Dive Review - 2026-06-03

This document is part of the PracticeForceOne™ wiki-wide current-state review and modernization pass. It should be read as a living document that may be rewritten, reorganized, or corrected as the product state changes.

Current review baseline:

- Product-facing name: PracticeForceOne™. ClaimsProcessing is an implementation/repository artifact only and should not appear as the market-facing product name.
- Current product direction: standalone ambulatory clinic operations platform spanning portal intake, portal user review, patient chart, calendar/provider availability, Kanban workflow, encounter workflow, medications/RxNorm, reference-code maintenance, claims, mock payer workflows, staging controls, runtime logs, and admin maintenance.
- Major Release 2 premise: build the complete standalone PracticeForceOne™ solution without depending on Practice Fusion, eClinicalWorks, Epic, Cerner, or another EHR at runtime. External systems may inform import/archive planning only.
- Current deployed baseline from the agent handoff log: `3.1.448+build.1198.64a2b1103`, deployed on 2026-06-03.
- Current deployed portal/chart baseline includes Medicare Coverage help, visible portal medication Add action behavior, Reviewed actions for portal forms, and staff display of portal check-in insurance/card-file details in Patient Chart and Kanban.
- Current local, not-yet-deployed work includes portal **Use registration phone** for Best Phone fields, Patient Chart top-level **Chart Reviewed** and **Portal Forms Reviewed** actions, Patient Chart **Go to Kanban** focused patient link, and tolerant review-save parsing for empty JSON responses.
- Architecture constraint: all implementation plans must remain within JAC canonical constraints. Router endpoints belong in `server/ClaimsProcessingRouter.script`; do not introduce forbidden service/repository/entity/gateway layers.

Review status for this page: **In Deep-Dive Review** until explicitly marked **Complete Content** during the batch review pass.
## Current Content Review - 2026-06-02

This page has been reviewed for the current PracticeForceOne™ product direction and should be read with the following updates:

- PracticeForceOne™ is now positioned as an integrated clinic operations platform, not only a claims-processing or billing-only application.
- The current product scope includes patient portal intake, portal user administration, patient chart workspace, EHR/calendar workflows, provider availability, Kanban work management, coding/reference-code administration, claims, denials, payments, clearinghouse setup, staging controls, runtime logs, and administrative maintenance.
- The live application branding has moved to PracticeForceOne. Internal JAC router/source names remain implementation artifacts and should not be treated as product-facing names.
- The latest confirmed deployed application baseline from the agent handoff log is `3.1.448+build.1198.64a2b1103`, deployed on 2026-06-03. Portal Medicare guidance, portal medication-row visibility, portal-form review actions, and portal check-in insurance/card-file review visibility are now deployed; post-1198 local work is limited to the explicitly listed local items in the current-state preface.
- Workbook description used for this review: LinkedIn article on agent memory and persistent project context.
- Rename relevance assessment: Medium - useful content, but migrate selectively after reviewing technical or campaign context.

Document-specific modernization notes:
- **LinkedIn / Campaign Content:**
  - LinkedIn content should be re-read as PracticeForceOne™ campaign material and should avoid obsolete pre-rename product naming or staging references.
  - Agent-building articles may remain founder-story content, but product mentions should align with PracticeForceOne™ and current platform scope.

Content status: **Complete Content** for the PracticeForceOne™ rename/content-modernization pass. Older implementation details that remain in this page should be treated as historical or technical context unless they match the current application state described above.

---

### Real Examples of How to Implement Real AIs as Working Agents (Article 3 of 9)

If your agent cannot remember yesterday, you do not have an agent.

You have a recurring onboarding problem.

Every AI session starts cold unless context lives somewhere durable. Chat history is not enough. "The agent should know" is not a strategy.

In PracticeForceOne™, memory is file-based.

There are daily notes:

```text
memory/YYYY-MM-DD.md
```

And there is long-term curated memory:

```text
MEMORY.md
```

The daily files are raw continuity. What happened today? What was fixed? What failed? What did the user correct? What should the next session know?

Here is the shape of a real Agent4 memory note:

```text
2026-05-23
- Agent4 resumed the LinkedIn article lane in the wiki.
- Confirmed Agent4 owns only the LinkedIn article series...
- Updated individual wiki article files...
```

That is not glamorous. It is useful.

Because the next session does not have to ask, "Where did we leave off?"

It reads the note and continues.

The May 22 memory file is denser. It captures builds, Kanban fixes, Script Builder verification, Calendar handoffs, UAT failures, and live build numbers.

One real entry looked like this:

```text
Agent3 found the remaining Script Builder output issue was the JAC
invocation shape: the router runs scripts with -method execute, so a
top-level code block can compile but not emit during the invoked method.
Updated runtime materialization to wrap snippets, code blocks, and plain
text into a temporary class named after Script Name with public execute();
full-class scripts are left intact. Static verification passes 31/31 and
compile-router produced a fresh class. Live run verification is pending deploy.
```

That note preserves the bug, the fix, the verification, and the remaining risk.

That is the point: daily memory is allowed to be messy. It is a work log.

Long-term memory should be different. It should be curated. Decisions that still matter. Lessons learned. Patterns that should survive beyond a single day.

Example `MEMORY.md` entry:

```text
- Stay inside canonical JAC constraints: router-only endpoints, generated
  CRUD/model patterns, no new service/repository layers, no non-JAC SQL.
```

That belongs in long-term memory because it changes every implementation.

Write the raw log first. Curate later.

The rule I use is simple:

If I want a future agent to know something, I write it to a file.

Mental notes do not survive session restarts. Files do.

That is agent memory in practice.

Not magic. Not consciousness. Just disciplined continuity.

---

*What does your agent know from yesterday without asking you? That answer tells you whether you have memory or just repeated onboarding.*

*I'm currently open to new opportunities. If this AI-agent operating model is useful to your organization, let's connect.*

\#AI \#SoftwareEngineering \#AgentOrchestration \#DeveloperProductivity \#BuildingInPublic \#OpenToWork

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: CURRENT.

- Classified as marketing/narrative content: LinkedIn article 3 of 9 on file-based agent memory. The article body is evergreen founder-story content with no live build numbers, platform claims, MR status, or wikilinks to correct; tone/voice preserved per review policy.
- Verified the memory model the article describes still holds: agents keep raw daily continuity plus a curated long-term MEMORY.md (the topic-file memory index confirmed under the project's memory/ folder), and the "stay inside canonical JAC constraints (router-only endpoints, generated CRUD, no new service/repository layers, no non-JAC SQL)" rule the article quotes is still the enforced standard.
- Flag for founder: the two dated review-preface blocks at the top of the page (dated 2026-06-02 / 2026-06-03) cite the historical baseline 3.1.448+build.1198.64a2b1103 and a then-in-progress local-work list. These are retrospective, self-dated review records and were left intact as history; live prod has since advanced (MR6 delivered ~build 1953; MR7 active, M7-73 /api/health DB probe live ~build 2048). No body edit needed.

