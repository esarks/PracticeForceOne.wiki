# Why I Stopped Coding Alone (And Started Running an AI Agent Team)

## Current-State Deep Dive Review - 2026-06-03

This document is part of the PracticeForceOne™ wiki-wide current-state review and modernization pass. It should be read as a living document that may be rewritten, reorganized, or corrected as the product state changes.

Current review baseline:

- Product-facing name: PracticeForceOne™. ClaimsProcessing is an implementation/repository artifact only and should not appear as the market-facing product name.
- Current product direction: standalone ambulatory clinic operations platform spanning portal intake, portal user review, patient chart, calendar/provider availability, Kanban workflow, encounter workflow, medications/RxNorm, reference-code maintenance, claims, mock payer workflows, staging controls, runtime logs, and admin maintenance.
- Standalone-platform premise (originated in MR2; carried through MR6, delivered 2026-06-22; MR7 is the active backlog): build the complete standalone PracticeForceOne™ solution without depending on Practice Fusion, eClinicalWorks, Epic, Cerner, or another EHR at runtime. External systems may inform import/archive planning only.
- Current deployed baseline (as of 2026-06-23): live prod build is ~2048 (confirm via `GET /api/health` -> version `<version>+build.<number>.<commit>` plus the provenance block). The older `build.1198` (2026-06-03) reference below is historical. The local generated build counter (build-manifest.json) is 1618 and is NOT the live prod build.
- Current deployed portal/chart baseline includes Medicare Coverage help, visible portal medication Add action behavior, Reviewed actions for portal forms, and staff display of portal check-in insurance/card-file details in Patient Chart and Kanban.
- Current local, not-yet-deployed work includes portal **Use registration phone** for Best Phone fields, Patient Chart top-level **Chart Reviewed** and **Portal Forms Reviewed** actions, Patient Chart **Go to Kanban** focused patient link, and tolerant review-save parsing for empty JSON responses.
- Architecture constraint: all implementation plans must remain within JAC canonical constraints. Router endpoints belong in `server/ClaimsProcessingRouter.script`; do not introduce forbidden service/repository/entity/gateway layers.

Review status for this page: **In Deep-Dive Review** until explicitly marked **Complete Content** during the batch review pass.
## Current Content Review - 2026-06-02

This page has been reviewed for the current PracticeForceOne™ product direction and should be read with the following updates:

- PracticeForceOne™ is now positioned as an integrated clinic operations platform, not only a claims-processing or billing-only application.
- The current product scope includes patient portal intake, portal user administration, patient chart workspace, EHR/calendar workflows, provider availability, Kanban work management, coding/reference-code administration, claims, denials, payments, clearinghouse setup, staging controls, runtime logs, and administrative maintenance.
- The live application branding has moved to PracticeForceOne. Internal JAC router/source names remain implementation artifacts and should not be treated as product-facing names.
- The live deployed baseline has advanced well beyond the 2026-06-03 `build.1198` reference; as of 2026-06-23 live prod build is ~2048 (always confirm via `GET /api/health`). Portal Medicare guidance, portal medication-row visibility, portal-form review actions, and portal check-in insurance/card-file review visibility shipped long ago. Note: the canonical deploy since the 2026-06-14 cutover is the hermetic Cloud Build pipeline (`app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml`); the legacy PC path (`bin/ci-deploy.ps1` / `enqueue-deploy.ps1`) is now BREAK-GLASS ONLY.
- Workbook description used for this review: LinkedIn article on the minimum viable AI agent concept.
- Rename relevance assessment: Medium - useful content, but migrate selectively after reviewing technical or campaign context.

Document-specific modernization notes:
- **LinkedIn / Campaign Content:**
  - LinkedIn content should be re-read as PracticeForceOne™ campaign material and should avoid obsolete pre-rename product naming or staging references.
  - Agent-building articles may remain founder-story content, but product mentions should align with PracticeForceOne™ and current platform scope.

Content status: **Complete Content** for the PracticeForceOne™ rename/content-modernization pass. Older implementation details that remain in this page should be treated as historical or technical context unless they match the current application state described above.

---

### Building With AI Agents â€” Article 1 of 8

---

I've been writing software for 30 years.

For a lot of those years, I was hammering out C++ on multi-tiered development teams. The kind of work where you knew every layer â€” the low-level memory management, the middleware, the UI, the database â€” and where being productive meant holding a huge amount of context in your head at once. I loved that work. I was good at it. And I was the bottleneck.

Every feature, every bug fix, every architecture decision flowed through me. I got faster over the decades, but the ceiling was always the same: one person, one keyboard, one context window.

There are a lot of seasoned professionals who know exactly what I'm describing. You built real systems. You led real teams. You know the difference between code that looks right and code that actually works under load. And you're probably skeptical â€” reasonably â€” about whether AI tools can actually help someone with that background, or whether they're just going to generate plausible-looking garbage that you have to fix.

Here's my honest answer: I can develop faster with AI assistance than doing it all myself. That's not a claim I make lightly, and it didn't come easily. It came through failure, iteration, and a real target application built to commercial standards as a proving ground. This series is that success story â€” what I tried, what failed, what works, and exactly how I built a system that actually delivers.

I didn't get here in a straight line. I got here through a disaster.

---

**It started with ChatGPT.**

Like a lot of developers, I jumped in early. GPT-5 was generating excitement and I wanted to see what it could do with real code.

The answer: not much. At least not reliably.

The hallucinations were relentless. Code that looked completely plausible but called methods that didn't exist. APIs invented from scratch rather than reusing existing APIs. Class names close enough to real ones that you'd spend twenty minutes convinced it was your environment before you realized the model had just made them up. Compilation failures that were hard to diagnose because the model delivered everything with the same confident tone â€” whether it was right or completely fabricated.  And worse, the AI had no real interaction with a filesystem or git repository, so it often made assumnptions rather than confirm through actual codebase state.

I spent more time chasing down AI-invented imports than I saved. It felt like pair programming with a very enthusiastic junior who had never actually run the code and didn't know they didn't know things.

I walked away from that experiment with a clear bar: any AI tool I committed to had to actually compile, actually run, and â€” critically â€” actually know when it didn't know something. That bar is higher than it sounds.

---

**Then I tried Claude and Codex. And something was different.**

Not perfect. Not magic. But different enough to matter.

The code compiled. When it didn't, the error messages were useful. When the model was uncertain, it said so rather than confidently generating garbage. That honesty â€” that epistemic humility â€” turned out to be worth more than raw capability. I could work with a tool that told me it wasn't sure. I couldn't work with one that was always sure and frequently wrong.

But I noticed something else quickly: even a capable, honest AI agent still hits a wall when it has to hold too much context. One agent doing everything â€” architecture decisions, feature implementation, bug fixes, documentation, CI/CD coordination â€” runs into context window limits and session continuity problems. Every new session started cold. Decisions made yesterday had to be re-explained today.

That's when the model shifted in my head. Not "how do I use AI to code faster?" but "how do I build a team of AI agents that can work in parallel without stepping on each other?"

---

**The application that became the proving ground.**

PracticeForceOne™ is a Revenue Cycle Management system with EHR integration â€” my first experimental target application, the one I'm building toward commercial deployment. It runs on GCP Cloud Run. It handles the backend Revenue Cycle Management when integrated with a capable EHR.  Maybe if this is successful, it will go somewhere.  For now it's a serious experimental basis for fine-tuning my "AI delivery team."

It's not a toy project and it's not a demo. It has real schemas, real RCM functions, real EHR integration points, and a real CI/CD pipeline. The difference between this and a tutorial project is that every feature is being built to the standard it would need to meet in a commercial system. If AI-assisted development was going to work for me, it had to work here â€” at that standard.

And it does â€” at build 950+, with four concurrent agents each owning a lane:

- **Agent1** owns Calendar and provider scheduling.
- **Agent2** owns the Kanban workflow command center.
- **Agent3** owns the Script Builder tool.
- **Agent4** owns cross-cutting concerns and content â€” including this article series.

Each agent knows who it is. Each agent knows what it owns. Each agent has access to the same memory files so context survives between sessions. And each agent operates under a discipline that was hard-won from the GPT-5 failure: small increments, compile immediately, auto-deploy, verify live.

---

**Why version tracking matters.**

When I say "build 950," that's not just a number. It's proof.

Every deploy increments the build counter. Every deploy must create live automatede testing and health check. Agents don't declare victory when the code looks right â€” they declare victory when the build number increments and `/api/health` returns clean. That number is the difference between "we think this works" and "we know this works."

That discipline â€” concrete, verifiable, incremental proof â€” is what separates productive AI-assisted development from the experience most people have when they first try it and give up.

---

**The shift that changed everything.**

I'm not a faster coder now. I'm an architect with a team.

The mental shift from "me using AI to write code" to "me directing agents who work in parallel lanes" is the most significant productivity change I've experienced in 30 years. It took failure, iteration, and a real application as a proving ground to get here.

The next seven articles in this series go deep on each part of that system: the JAC architecture, memory files, lane ownership, Claude vs Codex, the deploy discipline, the startup sequence, and the feedback loop that makes all of it work.

Follow along if you're building something real and want to see how this actually works â€” not the demo version, the real version.

---

*What's your experience been with AI coding assistants? The good, the bad, and the hallucinated? Drop it in the comments â€” I'd genuinely like to know where you are in this journey.*

**Next â€” Article 2: Why I Built My Own Framework (And Why the AI Loves It).**
Before the agents, there was JAC â€” a proprietary XML-driven architecture built before 4GL tools existed. It turns out it's also the perfect foundation for AI-assisted development.

---

*I'm currently open to new opportunities â€” particularly roles where I can bring this kind of AI-orchestrated development approach to ambitious engineering challenges. If that sounds interesting, let's connect.*

\#AI \#SoftwareEngineering \#AgentOrchestration \#Claude \#Codex \#BuildingInPublic \#RCM \#ProductDevelopment \#OpenToWork

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as marketing/narrative (LinkedIn founder-story article, Article 1 of 8). The article body is evergreen story voice and was left intact, including the historical "build 950+ / four agents in parallel lanes" snapshot — that is a moment-in-time narrative anchor, not a current-state claim. Platform claim "runs on GCP Cloud Run" is correct.
- Corrected the two stale "Current-State Review" preface blocks: the cited `3.1.448+build.1198.64a2b1103` / 2026-06-03 "current deployed baseline" is historical — live prod build is now ~2048 (confirm via `GET /api/health`); noted the local build-manifest counter (1618) is NOT the live build; added that the canonical deploy since the 2026-06-14 cutover is the hermetic Cloud Build pipeline (`pipeline/cloudbuild-deploy.yaml`) and the legacy `bin/ci-deploy.ps1` PC path is now break-glass only.
- Reframed the "Major Release 2 premise" line as the standalone-platform premise originated in MR2 and carried through MR6 (delivered 2026-06-22) into MR7 (active backlog), so the doc no longer presents a delivered release as the current frontier.
- FLAG for founder: the doc body still contains mojibake (Windows-1252 em-dashes / smart quotes rendered as "â€”", "â€"") from an earlier encoding round-trip; left in place to avoid touching the marketing prose, but a clean ASCII pass would improve it. Also could not independently verify that `build.1198` was ever a live prod revision (it predates current /api/health evidence) — treated as historical.
