# Where Do We Go From Here? (Article 8 of 8)

## Current-State Deep Dive Review - 2026-06-03

This document is part of the PracticeForceOne™ wiki-wide current-state review and modernization pass. It should be read as a living document that may be rewritten, reorganized, or corrected as the product state changes.

Current review baseline:

- Product-facing name: PracticeForceOne™. ClaimsProcessing is an implementation/repository artifact only and should not appear as the market-facing product name.
- Current product direction: standalone ambulatory clinic operations platform spanning portal intake, portal user review, patient chart, calendar/provider availability, Kanban workflow, encounter workflow, medications/RxNorm, reference-code maintenance, claims, mock payer workflows, staging controls, runtime logs, and admin maintenance.
- Major Release 2 premise: build the complete standalone PracticeForceOne™ solution without depending on Practice Fusion, eClinicalWorks, Epic, Cerner, or another EHR at runtime. External systems may inform import/archive planning only.
- Current deployed baseline (as of 2026-06-23): live prod is at build ~2048 (most recent LIVE+VERIFIED: MR7 M7-73 /api/health DB probe). The earlier-cited `3.1.448+build.1198.64a2b1103` (2026-06-03) is historical. Source of truth is GET /api/health (`<version>+build.<number>.<commit>` plus provenance block).
- Current deployed portal/chart baseline includes Medicare Coverage help, visible portal medication Add action behavior, Reviewed actions for portal forms, and staff display of portal check-in insurance/card-file details in Patient Chart and Kanban.
- Current local, not-yet-deployed work includes portal **Use registration phone** for Best Phone fields, Patient Chart top-level **Chart Reviewed** and **Portal Forms Reviewed** actions, Patient Chart **Go to Kanban** focused patient link, and tolerant review-save parsing for empty JSON responses.
- Architecture constraint: all implementation plans must remain within JAC canonical constraints. Router endpoints belong in `server/ClaimsProcessingRouter.script`; do not introduce forbidden service/repository/entity/gateway layers.

Review status for this page: **In Deep-Dive Review** until explicitly marked **Complete Content** during the batch review pass.
## Current Content Review - 2026-06-02

This page has been reviewed for the current PracticeForceOne™ product direction and should be read with the following updates:

- PracticeForceOne™ is now positioned as an integrated clinic operations platform, not only a claims-processing or billing-only application.
- The current product scope includes patient portal intake, portal user administration, patient chart workspace, EHR/calendar workflows, provider availability, Kanban work management, coding/reference-code administration, claims, denials, payments, clearinghouse setup, staging controls, runtime logs, and administrative maintenance.
- The live application branding has moved to PracticeForceOne. Internal JAC router/source names remain implementation artifacts and should not be treated as product-facing names.
- As of 2026-06-23 the live prod baseline is build ~2048 (verify via GET /api/health). The earlier `3.1.448+build.1198.64a2b1103` (2026-06-03) reference is historical. Portal Medicare guidance, portal medication-row visibility, portal-form review actions, and portal check-in insurance/card-file review visibility shipped long ago. MR6 was DELIVERED 2026-06-22 (live build ~1953) and MR7 is the active backlog.
- Workbook description used for this review: LinkedIn article on browser UAT for agent-built software.
- Rename relevance assessment: Medium - useful content, but migrate selectively after reviewing technical or campaign context.

Document-specific modernization notes:
- **LinkedIn / Campaign Content:**
  - LinkedIn content should be re-read as PracticeForceOne™ campaign material and should avoid obsolete pre-rename product naming or staging references.
  - Agent-building articles may remain founder-story content, but product mentions should align with PracticeForceOne™ and current platform scope.

Content status: **Complete Content** for the PracticeForceOne™ rename/content-modernization pass. Older implementation details that remain in this page should be treated as historical or technical context unless they match the current application state described above.

---

### Building With AI Agents - Article 8 of 8

---

This series started with a failure.

I tried using AI to build real software, and it did not work. Not at first. The model hallucinated. The workflow was too slow. The feedback loop was broken. I spent more time unwinding mistakes than I saved.

That failure was useful because it clarified the real problem.

The question was never just, "Can an AI model write code?"

Of course it can.

The better question is: can you build a system around AI agents that turns their output into verified, deployed software without creating chaos?

That is what this series has been about.

**What we covered.**

Article 1 was the origin story: why I stopped coding alone.

After 30 years building software, I had become very good at holding architecture, product logic, implementation detail, and delivery discipline in my head. But I was still one person, one keyboard, one context window. The shift was realizing AI was not just a coding assistant. It could become a team, if the operating model was strong enough.

Article 2 was about JAC, the framework underneath PracticeForceOne.

JAC matters because structure matters. Generated architecture, XML specifications, compile-time checks, repeatable patterns - those things give agents rails. The more consistent the codebase, the less room there is for an agent to invent a pattern that almost fits but does not actually work.

Article 3 was about memory files.

Every agent wakes up cold unless context lives somewhere durable. `SOUL.md`, `USER.md`, daily memory files, `MEMORY.md`, and `AGENTS.md` are how context survives. They turn a new session from "start over" into "continue."

Article 4 was about lanes.

Multi-agent development only works when ownership is explicit. Agent1 owns Calendar. Agent2 owns Kanban. Agent3 owns Script Builder. Agent4 owns this article series. Lanes make parallel work possible because each agent knows where it can move without stepping on another agent's work.

Article 5 was about model fit.

Claude and Codex are not interchangeable. Claude is better for reasoning, product judgment, architecture, and writing. Codex is better for bounded execution and consistent pattern work. The system gets stronger when the work is shaped for the model doing it.

Article 6 was about what "done" means.

AI-generated code is not done. Done means build number, health check, focused validation, and a handoff that records what changed. Without that, you are trusting vibes. With it, you have evidence.

Article 7 was about the feedback loop.

The faster you can find out whether an agent's work actually functions, the safer it becomes to delegate real work. Small change, compile, fix, deploy, health check, verify, document. That loop is what keeps mistakes cheap.

**The pattern underneath all of it.**

The recurring theme is this: AI agents need an operating environment.

Not just prompts.

Not just a better model.

Not just a bigger context window.

They need memory, ownership, architecture, verification, and a delivery loop that turns plausible output into proven behavior.

That is the difference between demo AI and production AI.

In a demo, the output is the artifact.

In a real system, the artifact is the deployed, verified increment.

**Where this goes next.**

For PracticeForceOne™, the next step is not "add more agents" just because four agents work.

The next step is tightening the operating model.

Some memory should become more structured. Some handoffs should become easier to query. Some client-side state needs to move into real APIs and tables. Some browser UAT should become more comprehensive. The deploy and validation pipeline should keep getting faster because the feedback loop is the limiting factor.

The agents also need better ways to observe the running product. Screenshots, browser checks, live endpoint verification, build metadata, and wiki handoffs are already part of the system. The next generation of this workflow should make those signals easier for agents to consume without human translation.

That is where I think serious AI development is heading: not one giant autonomous model, but coordinated agents operating inside systems designed for verification.

**What I would tell someone starting now.**

Do not start by asking, "Which model should I use?"

Start by asking:

- Where will project memory live?
- How will agents know what they own?
- What is the definition of done?
- How fast can you compile, deploy, and verify?
- What actions require human approval?
- How will the next session know what happened in this one?

Answer those questions and almost any capable model becomes more useful.

Skip those questions and even a very strong model will eventually create a mess.

**The larger shift.**

The role of the senior engineer changes in this world.

You still need judgment. Maybe more than before. You still need architecture. You still need to provide architecture guidance to the models. You still need to know when the product model is wrong even if the code compiles.

But you are no longer limited to one thread of execution.

You become the person who designs the system the agents work inside. You define the rails, the lanes, the proof, and the finish line. Then the agents can move.

That is the part that has changed how I think about software development.

I am not trying to replace engineering judgment with AI.

I am trying to multiply engineering judgment through a system that can act on it.

That is where we go from here.

---

*If you are building with AI agents, what is the next piece of your operating model: memory, lanes, verification, deployment, or something else?*

**That's the series.**
Eight articles, one lesson: the model matters, but the system around the model matters more.

Leave a comment if you'd like to see some real examples from my project.

---

*I'm currently open to new opportunities. Thirty years building software, now running AI agents at scale on a real RCM codebase. If that combination is useful to your organization, let's talk.*

\#AI \#SoftwareEngineering \#AgentOrchestration \#Claude \#Codex \#BuildingInPublic \#DeveloperProductivity \#RCM \#OpenToWork

---

## Review Epilog -- 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as marketing/narrative (LinkedIn Article 8 of 8, founder-story series). The article body (the actual published content) is evergreen and was left untouched -- tone, voice, and the Article 1-7 recap are all fine and do not assert build/ship state that drifts.
- Corrected the two stale "current deployed baseline" citations in the review-header preface: the doc cited `3.1.448+build.1198.64a2b1103` (2026-06-03) as the live baseline; live prod is now build ~2048 (MR7 M7-73 /api/health DB probe, LIVE+VERIFIED), so I marked 1198 historical and pointed to GET /api/health as source of truth. Also noted MR6 DELIVERED 2026-06-22 (~1953) and MR7 as the active backlog.
- No flags. The article body makes no platform/architecture claims that contradict ground truth (Cloud Run + Cloud SQL + Secret Manager, hermetic Cloud Build deploy). The "four agents / lanes" narrative is point-in-time story content, not a state claim, so it was preserved as-is.
