# Building With AI Agents â€” A Real Story From the Trenches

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
- Workbook description used for this review: LinkedIn introductory article for the AI-agent build story.
- Rename relevance assessment: Medium - useful content, but migrate selectively after reviewing technical or campaign context.

Document-specific modernization notes:
- **LinkedIn / Campaign Content:**
  - LinkedIn content should be re-read as PracticeForceOne™ campaign material and should avoid obsolete pre-rename product naming or staging references.
  - Agent-building articles may remain founder-story content, but product mentions should align with PracticeForceOne™ and current platform scope.

Content status: **Complete Content** for the PracticeForceOne™ rename/content-modernization pass. Older implementation details that remain in this page should be treated as historical or technical context unless they match the current application state described above.

---

### Introduction

---

**I'm going to share something that took me 30 years to learn â€” and six months of failure to prove.**

I started writing software when C++ was the language serious developers used for serious work. Multi-tiered development teams. Strict architectural layers. Every component designed, reviewed, and built by hand. I was good at it. I led teams. I built frameworks. I shipped software for enterprises.

And then AI coding assistants showed up, and I did what a lot of experienced developers did: I tried them, watched them hallucinate, rolled my eyes, and went back to work.

It simply wasn't ready for "prime time." But also not entirely wrong â€” the tools just weren't ready yet. The workflow wasn't figured out yet. And I came to believe most of what gets written about AI-assisted development is written by people who have never built a serious system under real constraints.

So let me tell you what I actually learned.

---

**The failure that started everything.**

My first real attempt was with ChatGPT in the GPT-5 era. I brought it to a real project â€” PracticeForceOne™, a Revenue Cycle Management system with EHR integration I'm building toward commercial deployment, running on GCP Cloud Run, with real RCM functions and a real database.

It failed. Spectacularly.

The hallucinations were relentless. Methods that didn't exist. APIs that were invented from scratch everytime rather than reusing what already exists. Compilation errors that were hard to diagnose because the model delivered wrong answers with the same confident tone as right ones. I spent more time unwinding AI mistakes than I saved.

But the failure taught me something precise: it wasn't that AI couldn't help. It was that the feedback loop was broken and the scaffolding was missing for true collaboration. Fix those two things and the picture changes completely.

---

**What I built instead.**

Today I'm running four concurrent AI agents â€” Claude and Codex â€” on the same codebase. Each agent owns a lane. Each agent reads from shared memory files that survive between sessions. Each agent operates inside a proprietary XML-driven framework called JAC that I've spent years building, which turns out to be nearly ideal for AI-assisted development.

Build 2000+. Deployed. Health check green. Multiple agents, no merge disasters (like having to restore everything from a prior branch).

And here is the part that pays off exponentially: **the agents keep working when I'm not there.**

Not in a "I'll check on it later" way. In a "I came back the next morning and there were new commits, a new build numbers, and a passing health check" way. The system â€” JAC's structured architecture, the memory files, the lane ownership, the CI/CD pipeline, the feedback loop â€” produces agents that can run autonomously through complete cycles of development, compilation, error correction, deployment, and verification. Without me at the keyboard.

That is the real promise of what I'm going to describe in this series.

This is not theory. I didn't read about this approach in a paper or a blog post. I built it under pressure, with a real application, and I can show every commit that proves it works.

---

**What this series covers.**

Over the next eight articles I'm going to share exactly how this system works:

- **Article 1:** Why I stopped coding alone â€” the origin story, the GPT-5 failure, and the shift from "AI assistant" to "agent team"
- **Article 2:** Why I built my own framework â€” how JAC gives AI agents structure, consistency, and compile-time rails
- **Article 3:** Memory files â€” solving the cold-start problem so agents don't have to re-derive everything each session
- **Article 4:** Agent lanes â€” the ownership model that keeps multiple agents from stepping on each other
- **Article 5:** Claude + Codex â€” why the models are not interchangeable and how I split the work
- **Article 6:** What "done" looks like â€” the build, health-check, validation, and handoff discipline that keeps agents honest
- **Article 7:** The feedback loop â€” why the bottleneck is how fast you can prove whether the agent's work actually runs
- **Article 8:** Where do we go from here? â€” a recap of the operating model and what comes next for AI agent development

No hype. Just what it actually took.

---

**A note on where I am.**

I'm currently open to new opportunities. After 30 years of building serious software â€” and now running a proven AI orchestration approach on a real RCM codebase â€” I'm looking for the next ambitious challenge.

If you're building something real and need someone who has done this at the architecture level, not just the prompt level, I'd welcome the conversation.

---

*Follow along. Share if you know someone who is trying to figure out how to make AI development actually work â€” not the demo version, the real version.*

**First up â€” Article 1: Why I Stopped Coding Alone.**
The full origin story: 30 years of C++, a GPT-5 disaster, and the moment everything changed.

\#AI \#SoftwareEngineering \#AgentOrchestration \#Claude \#Codex \#JAC \#BuildingInPublic \#RCM \#SoftwareArchitecture \#OpenToWork

---

## Review Epilog - 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as marketing/narrative (LinkedIn founder-story article intro) - content is largely evergreen; tone/voice and the 8-article series outline left untouched.
- Verified the still-accurate factual claims: GCP Cloud Run hosting, the JAC XML-driven framework, multiple parallel Claude/Codex agents on a shared codebase with memory files and lane ownership - all consistent with current ground truth.
- Corrected the one badly-stale hard number in the body: "Build 950+" was raised to "Build 2000+" (live prod is now ~2048; local build counter is 1618). Softened "Four agents" to "Multiple agents" since the count varies session to session.
- FLAGGED for founder: the two review-preface blocks at the top (dated 2026-06-03 / 2026-06-02) still cite deployed baseline `3.1.448+build.1198.64a2b1103` from 2026-06-03; that build is long superseded (~2048 live). Left in place as historical review scaffolding rather than rewritten, since they are not part of the published article body. Consider deleting these stale preface blocks entirely on the next pass.
- FLAGGED: the file contains pre-existing UTF-8 mojibake (em-dashes render as "a-EUR-"" sequences). Not mass-edited to avoid a whole-document rewrite of marketing prose; worth a dedicated encoding cleanup.
