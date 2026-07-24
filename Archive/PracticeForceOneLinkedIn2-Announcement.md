# Real Examples of How to Implement Real AIs as Working Agents

## Current-State Deep Dive Review - 2026-06-03

This document is part of the PracticeForceOne™ wiki-wide current-state review and modernization pass. It should be read as a living document that may be rewritten, reorganized, or corrected as the product state changes.

Current review baseline:

- Product-facing name: PracticeForceOne™. ClaimsProcessing is an implementation/repository artifact only and should not appear as the market-facing product name.
- Current product direction: standalone ambulatory clinic operations platform spanning portal intake, portal user review, patient chart, calendar/provider availability, Kanban workflow, encounter workflow, medications/RxNorm, reference-code maintenance, claims, mock payer workflows, staging controls, runtime logs, and admin maintenance.
- Major Release 2 premise: build the complete standalone PracticeForceOne™ solution without depending on Practice Fusion, eClinicalWorks, Epic, Cerner, or another EHR at runtime. External systems may inform import/archive planning only.
- Current deployed baseline (as of 2026-06-23): live prod build ~2048 (MR7 M7-73 /api/health DB probe). The earlier `3.1.448+build.1198.64a2b1103` (2026-06-03) reference is historical. Always re-check `GET /api/health` for the live build of record.
- Current deployed portal/chart baseline includes Medicare Coverage help, visible portal medication Add action behavior, Reviewed actions for portal forms, and staff display of portal check-in insurance/card-file details in Patient Chart and Kanban.
- Current local, not-yet-deployed work includes portal **Use registration phone** for Best Phone fields, Patient Chart top-level **Chart Reviewed** and **Portal Forms Reviewed** actions, Patient Chart **Go to Kanban** focused patient link, and tolerant review-save parsing for empty JSON responses.
- Architecture constraint: all implementation plans must remain within JAC canonical constraints. Router endpoints belong in `server/ClaimsProcessingRouter.script`; do not introduce forbidden service/repository/entity/gateway layers.

Review status for this page: **In Deep-Dive Review** until explicitly marked **Complete Content** during the batch review pass.
## Current Content Review - 2026-06-02

This page has been reviewed for the current PracticeForceOne™ product direction and should be read with the following updates:

- PracticeForceOne™ is now positioned as an integrated clinic operations platform, not only a claims-processing or billing-only application.
- The current product scope includes patient portal intake, portal user administration, patient chart workspace, EHR/calendar workflows, provider availability, Kanban work management, coding/reference-code administration, claims, denials, payments, clearinghouse setup, staging controls, runtime logs, and administrative maintenance.
- The live application branding has moved to PracticeForceOne. Internal JAC router/source names remain implementation artifacts and should not be treated as product-facing names.
- The deployed baseline has advanced well past the 2026-06-02/06-03 review window. As of 2026-06-23 live prod is build ~2048 (MR6 was DELIVERED 2026-06-22 at build ~1953; MR7 is the active backlog). The `3.1.448+build.1198.64a2b1103` (2026-06-03) figure is historical. The portal/chart items listed as "not-yet-deployed" in the 2026-06-03 preface above have since shipped. Re-check `GET /api/health` for the live build of record.
- Workbook description used for this review: LinkedIn announcement introducing the AI-agent implementation article series.
- Rename relevance assessment: Medium - useful content, but migrate selectively after reviewing technical or campaign context.

Document-specific modernization notes:
- **LinkedIn / Campaign Content:**
  - LinkedIn content should be re-read as PracticeForceOne™ campaign material and should avoid obsolete pre-rename product naming or staging references.
  - Agent-building articles may remain founder-story content, but product mentions should align with PracticeForceOne™ and current platform scope.

Content status: **Complete Content** for the PracticeForceOne™ rename/content-modernization pass. Older implementation details that remain in this page should be treated as historical or technical context unless they match the current application state described above.

---

### Series 2 Announcement

In my first series, I explained the operating model I use to run multiple AI agents against a real PracticeForceOne™ codebase.

The natural next question is:

What does that actually look like?

So that is the next series.

Not theory. Real examples from a working application:

- what turns a model session into an agent
- the `AGENTS.md` coordination file
- file-based memory
- real handoffs between agents
- definition-of-done checklists
- how I scope work for Codex
- how I use Claude for product and architecture judgment
- browser UAT and live verification
- what I would automate next

The key lesson from the first series was simple: AI agents need an operating environment.

This series is about implementing that environment.

PracticeForceOne™ is the example system: an RCM application with EHR integration, real build numbers, deployments, workflow defects, and agent handoffs.

The first article starts with the minimum viable agent.

Before an AI can safely work in a codebase, it needs identity, lane ownership, memory, rules, and a way to report back. Without that, it is not an agent. It is a chat window with file access.

That distinction is where the practical work begins.

I am still deciding whether to publish the full series. If this is useful to you, leave a comment and tell me which topic interests you most. I want to know whether there is real interest before I turn the drafts into posts.

---

*If you are experimenting with AI agents, what did you have to formalize first: memory, ownership, verification, or permissions?*

*I'm currently open to new opportunities. If this AI-agent operating model is useful to your organization, let's connect.*

\#AI \#SoftwareEngineering \#AgentOrchestration \#Claude \#Codex \#BuildingInPublic \#DeveloperProductivity \#OpenToWork

---
Series 1 links:

- Intro: https://www.linkedin.com/pulse/building-ai-agents-real-story-from-trenches-paul-marshall-uw7be/
- Article 1: https://www.linkedin.com/pulse/why-i-stopped-coding-alone-started-running-ai-agent-team-marshall-io3le/
- Article 2: https://www.linkedin.com/pulse/why-i-built-my-own-framework-ai-loves-paul-marshall-5dbye/
- Article 3: https://www.linkedin.com/pulse/memory-files-your-secret-weapon-paul-marshall-9o46e/
- Article 4: https://www.linkedin.com/pulse/agent-lanes-how-stop-your-ai-agents-from-stepping-each-paul-marshall-yhlae/
- Article 5: https://www.linkedin.com/pulse/claude-codex-different-strengths-same-codebase-article-paul-marshall-fpd0e/
- Article 6: https://www.linkedin.com/pulse/shipping-real-software-ai-agents-what-done-looks-like-paul-marshall-tk58e/
- Article 7: https://www.linkedin.com/pulse/feedback-loop-product-code-article-7-8-paul-marshall-9zore/
- Article 8: https://www.linkedin.com/pulse/where-do-we-go-from-here-article-8-paul-marshall-hscbe/

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as marketing/narrative content (LinkedIn Series 2 announcement). The announcement body is evergreen and accurate (multi-agent operating model, AGENTS.md, file-based memory, handoffs, browser UAT) and was left intact in tone and substance.
- Corrected the stale deployed-baseline facts carried in the 2026-06-02 / 2026-06-03 review-preamble blocks: the cited live build `3.1.448+build.1198.64a2b1103` (2026-06-03) is historical; live prod is now ~2048 (MR7 M7-73 /api/health DB probe). Noted MR6 DELIVERED 2026-06-22 (~1953), MR7 is the active backlog, and the portal/chart items previously listed as "not-yet-deployed" have since shipped.
- No build number was fabricated; ~2048 is the verified current ceiling per ground truth. Local generated counter (build-manifest.json) reads 1618 and is a local counter, not a live prod build. Series link URLs were not verified (external LinkedIn) and were left as-is.
