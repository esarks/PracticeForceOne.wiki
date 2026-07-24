# Memory Files Are Your Secret Weapon

## Current-State Deep Dive Review - 2026-06-03

This document is part of the PracticeForceOne™ wiki-wide current-state review and modernization pass. It should be read as a living document that may be rewritten, reorganized, or corrected as the product state changes.

Current review baseline:

- Product-facing name: PracticeForceOne™. ClaimsProcessing is an implementation/repository artifact only and should not appear as the market-facing product name.
- Current product direction: standalone ambulatory clinic operations platform spanning portal intake, portal user review, patient chart, calendar/provider availability, Kanban workflow, encounter workflow, medications/RxNorm, reference-code maintenance, claims, mock payer workflows, staging controls, runtime logs, and admin maintenance.
- Release lineage (as of 2026-06-23): MR2-MR5 are historical/delivered; MR6 delivered 2026-06-22; MR7 is the active backlog. The standing premise across releases is to build the complete standalone PracticeForceOne™ solution without depending on Practice Fusion, eClinicalWorks, Epic, Cerner, or another EHR at runtime. External systems may inform import/archive planning only.
- Current deployed baseline (as of 2026-06-23): live prod build is ~2048 (most recent LIVE+VERIFIED via `GET /api/health`). The earlier `3.1.448+build.1198.64a2b1103` figure was the 2026-06-03 baseline and is now historical. (Note: the local `build-manifest.json` counter reads 1618 as of 2026-06-23 -- that is a LOCAL build counter, not the live prod build.)
- Current deployed portal/chart baseline includes Medicare Coverage help, visible portal medication Add action behavior, Reviewed actions for portal forms, and staff display of portal check-in insurance/card-file details in Patient Chart and Kanban.
- Current local, not-yet-deployed work includes portal **Use registration phone** for Best Phone fields, Patient Chart top-level **Chart Reviewed** and **Portal Forms Reviewed** actions, Patient Chart **Go to Kanban** focused patient link, and tolerant review-save parsing for empty JSON responses.
- Architecture constraint: all implementation plans must remain within JAC canonical constraints. Router endpoints belong in `server/ClaimsProcessingRouter.script`; do not introduce forbidden service/repository/entity/gateway layers.

Review status for this page: **In Deep-Dive Review** until explicitly marked **Complete Content** during the batch review pass.
## Current Content Review - 2026-06-02

This page has been reviewed for the current PracticeForceOne™ product direction and should be read with the following updates:

- PracticeForceOne™ is now positioned as an integrated clinic operations platform, not only a claims-processing or billing-only application.
- The current product scope includes patient portal intake, portal user administration, patient chart workspace, EHR/calendar workflows, provider availability, Kanban work management, coding/reference-code administration, claims, denials, payments, clearinghouse setup, staging controls, runtime logs, and administrative maintenance.
- The live application branding has moved to PracticeForceOne. Internal JAC router/source names remain implementation artifacts and should not be treated as product-facing names.
- The deployed application baseline has advanced well past the 2026-06-03 `3.1.448+build.1198.64a2b1103` figure; as of 2026-06-23 the live prod build is ~2048 (verify via `GET /api/health`). MR6 was delivered 2026-06-22 (wave-1 security + UX pillar + section-R audit), and MR7 is the active backlog. The portal/chart items described above as in-flight have since shipped; always re-check `/api/health` provenance for the current shipped content.
- Workbook description used for this review: LinkedIn article on agent memory and persistent project context.
- Rename relevance assessment: Medium - useful content, but migrate selectively after reviewing technical or campaign context.

Document-specific modernization notes:
- **LinkedIn / Campaign Content:**
  - LinkedIn content should be re-read as PracticeForceOne™ campaign material and should avoid obsolete pre-rename product naming or staging references.
  - Agent-building articles may remain founder-story content, but product mentions should align with PracticeForceOne™ and current platform scope.

Content status: **Complete Content** for the PracticeForceOne™ rename/content-modernization pass. Older implementation details that remain in this page should be treated as historical or technical context unless they match the current application state described above.

---

### Building With AI Agents â€” Article 3 of 8

---

Your AI agent forgets everything when the session ends.

This is the first problem every developer runs into when they try to do serious work with an AI assistant. Every time you start a session, you spend twenty minutes (or more) getting the agent oriented â€” the architecture, the constraints, the decisions already made, who owns what â€” and then the session ends. Tomorrow you start over.  And you truly don't want to run sessions "forever" because the context gets too large and every once in a while you need to compact or start over.

The solution isn't a smarter model. The solution is file-based continuity.

---

**The cold start problem.**

Every AI agent session starts cold. No memory of yesterday's conversation. No memory of the decision you made last week about how to structure the database schema. No memory of the architectural guardrail you added after the incident in March. No memory of who you are, what you're building, or why.

If you're using AI just to generate a function here and there, this isn't a big deal. You paste in the context each time, you get a response, you move on.

But if you're trying to run AI agents as a serious part of your development workflow â€” agents that make real decisions, own real features, coordinate with other agents â€” cold starts are crippling. The overhead of re-establishing context eats all the time you were supposed to save.

The fix is simple. It just requires you to treat context as a first-class artifact that lives in files, not in your head or in the chat history.

---

**The file system that runs my agents.**

Here's the exact structure I use. Each file has a job.

**`SOUL.md`** â€” identity and values. This is who the agent is. Not "you are a helpful AI assistant." Something more specific: the operating principles, the things the agent cares about, the voice it uses. Agents that know who they are behave more consistently than agents that have to infer it from context.

**`USER.md`** â€” who they're helping. The human's role, priorities, working style, what they care about, how they like to communicate. An agent that understands you doesn't need to be told the same preferences twice.

**`memory/YYYY-MM-DD.md`** â€” daily logs. Raw notes of what happened in each session: decisions made, blockers hit, things tried, things abandoned. These are the equivalent of a developer's daily standup notes. They're not curated â€” they're just written down before the session ends.

**`MEMORY.md`** â€” long-term curated memory. This is the distilled version. Every few days, the agent reviews the daily logs and promotes what matters. Significant decisions. Lessons learned. Things that would otherwise be re-derived from scratch. Think of it as the difference between a journal and a reference document.

**`AGENTS.md`** â€” the coordination hub. Active agent lanes, current handoff state, what each agent is working on, what files they own, what happened in the last deploy. Every agent reads this at startup. Every agent updates it after meaningful progress.

**I use Visual Code projects to maintain my file structure and all the memory files and the code.**

---

**How an agent wakes up.**

The startup sequence is not optional, and it's not long. Here's the order:

1. Read `SOUL.md` â€” establish identity.
2. Read `USER.md` â€” understand who you're helping.
3. Read `memory/YYYY-MM-DD.md` for today and yesterday â€” get recent context.
4. Read `MEMORY.md` if in a direct session with the human â€” load long-term memory.
5. Read `AGENTS.md` â€” understand the current coordination state.

Then, and only then, look at the code.

The rule is: don't ask permission, just do it. The startup reads happen every session, automatically. They take two minutes and they save hours of re-orientation.

---

**What this looks like in practice.**

An agent that did work yesterday on the Kanban workflow wakes up today and knows: the live build is 950, the lane resequencing is in progress, the Open Intake action was updated last session, and the next slice is to rename the intake/provider lanes to match the clinic flow the user clarified. It knows which files it owns and which files it should not touch. It knows the deploy command. It knows the health check URL.

None of that was re-explained. It was read from files.

The agent also knows it's Agent2, because when you launch it in the CLI, you tell it "you are Agent2."

---

**The discipline that makes it work.**

The hardest part is not setting up the files. It's maintaining them.

The rule I follow: if you want to remember something across sessions, write it to a file before the session ends. "Mental notes" don't survive session restarts. Files do. Decisions that don't get written down get re-made â€” badly, because they're being made without the context that justified the original decision.

This is also why the daily memory files exist separately from the long-term memory. You're not curating in the moment â€” you're logging. Curation happens periodically, when there's enough material to know what's worth keeping.

---

**Start with one agent, one file.**

You don't need a full memory system on day one. Start with one agent and one file â€” a simple context md(s) that the agent reads at the start of each session. Put in it: what you're building, the key decisions, the current state. Update it before you close the session.

That one habit will do more for your AI productivity than any model upgrade.

---

*Do you have a system for agent memory and context? What's working, what isn't? Comment below â€” this problem is universal and the solutions are still evolving.*

**Next â€” Article 4: Agent Lanes.**
Four agents, one codebase, no merge disasters. The ownership model that keeps them from stepping on each other.

---

*I'm currently open to new opportunities â€” particularly where AI-orchestrated development and engineering leadership intersect. Let's connect.*

\#AI \#SoftwareEngineering \#AgentOrchestration \#Claude \#Codex \#BuildingInPublic \#DeveloperProductivity \#OpenToWork

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as a marketing/narrative doc (LinkedIn article, Article 3 of 8, "Memory Files Are Your Secret Weapon"). The article prose on agent memory files is evergreen and was left intact, including the in-story illustrative "live build is 950" example in the "What this looks like in practice" section (narrative, not a current-state claim).
- Corrected stale hard facts in the pre-existing review-metadata header blocks: the deployed baseline `3.1.448+build.1198.64a2b1103` (2026-06-03) is now historical -- live prod build is ~2048 as of 2026-06-23 (verify via GET /api/health). Noted that the local build-manifest counter (1618) is a LOCAL counter, not the live prod build.
- Updated release-state framing: MR2-MR5 historical/delivered, MR6 delivered 2026-06-22, MR7 active backlog; flagged that the portal/chart items previously listed as "local, not-yet-deployed" have since shipped.
- Flag for founder: this LinkedIn article carries verbose dated review-metadata headers (2026-06-02 / 2026-06-03 blocks) that read awkwardly atop campaign copy; consider trimming them to a single short "last verified" line before any external publication. The "live build is 950" figure in the body is intentionally illustrative and was not changed.
