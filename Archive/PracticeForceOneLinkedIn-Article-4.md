# Agent Lanes â€” How to Stop Your AI Agents From Stepping on Each Other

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
- Workbook description used for this review: LinkedIn article on practical AI-agent handoff patterns.
- Rename relevance assessment: Medium - useful content, but migrate selectively after reviewing technical or campaign context.

Document-specific modernization notes:
- **LinkedIn / Campaign Content:**
  - LinkedIn content should be re-read as PracticeForceOne™ campaign material and should avoid obsolete pre-rename product naming or staging references.
  - Agent-building articles may remain founder-story content, but product mentions should align with PracticeForceOne™ and current platform scope.

Content status: **Complete Content** for the PracticeForceOne™ rename/content-modernization pass. Older implementation details that remain in this page should be treated as historical or technical context unless they match the current application state described above.

---

### Building With AI Agents â€” Article 4 of 8

---

Two AI agents editing the same file at the same time is a bad thing.

It produces merge conflicts, inconsistent behavior, and â€” worst of all â€” a situation where neither agent knows whether the file they're looking at reflects their work, the other agent's work, or some confused combination of both. I learned this early, and it shaped the entire coordination model I use now.

The key insight: multi-agent productivity comes from ownership, not collaboration.

---

**The collaboration trap.**

When most people think about running multiple AI agents, they imagine something like a team meeting â€” agents bouncing ideas, reviewing each other's work, collaborating in real time. That sounds productive. In practice, it's a disaster.

Agents that collaborate on the same artifact â€” same file, same module, same feature â€” spend most of their energy reconciling their differing views of the current state. One agent made a change. The other agent doesn't know about it. They both write to the same file. Now you have a mess that neither agent fully understands and that you have to manually untangle.

The fix is not better collaboration tools. The fix is clearer ownership.

---

**The lane model.**

Each agent owns a lane. Not a task â€” a lane. A lane is a defined area of the codebase that one agent is responsible for, end to end.

In PracticeForceOne™, the lanes look like this:

- **Agent1** owns Calendar, provider scheduling, and resource calendar blocks. Agent1's territory: the calendar HTML files, Calendar router endpoints, calendar data layer.
- **Agent2** owns the Kanban workflow command center. Agent2's territory: `kanban.js`, `kanban.html`, Kanban router endpoints, workflow state machine.
- **Agent3** owns the Script Builder. Agent3's territory: `script-builder.js`, `script-builder.html`, script execution endpoints.
- **Agent4** owns cross-cutting concerns and content. Agent4's territory: wiki documentation, this article series, coordination docs.

These are not suggestions. They are ownership boundaries. An agent does not edit files outside its lane without explicitly clearing it first.

---

**AGENTS.md as the coordination surface.**

The coordination mechanism is a single file: `AGENTS.md`. Every agent reads it at startup. Every agent updates it after meaningful progress.

Each agent has a handoff section that documents:
- The current live baseline (which build is deployed, what's healthy)
- What the agent is actively working on
- What files the agent owns and which other agents should avoid
- What the agent found, decided, or shipped in the last session
- What the recommended next slice of work is

Here's a real example from Agent3's handoff section in the live codebase:

> *The remaining issue is server/JAC runtime behavior, not the browser textarea. Local JAC tests show explicit Java stdout works when code is inside a JAC code block. Agent3's next slice: update the starter template, update PracticeForceOneScriptBuilder.md, verify, deploy, record the result.*
>
> *Agent1 and Agent2 should avoid editing these files while Agent3 owns this fix: `ui/public/script-builder.js`, `ui/public/script-builder.html`, `server/PracticeForceOneRouter.script`.*

That last paragraph is the coordination rule in action: explicit file-level ownership, written in the shared document, visible to every agent at startup.

---

**What happens when lanes need to overlap.**

Sometimes one agent genuinely needs to touch a file owned by another. The process is:

1. Add a coordination note to `AGENTS.md` before making any edits.
2. Describe what you need to change and why.
3. Make the minimal scoped change.
4. Update the handoff section to document what was touched.

This sounds like overhead. It takes about two minutes. It has saved hours of debugging agent-conflict messes.

The alternative â€” just editing the file and hoping the other agent figures it out â€” produces exactly the kind of confused state that makes multi-agent development feel chaotic. The coordination note is what keeps the system legible.

---

**The deploy discipline.**

One more rule that took me a while to learn: agents do not deploy concurrently.

There is one canonical deploy path, run one deploy at a time. (At the time of writing that path was the PC script `bin/ci-deploy.ps1`; the project has since moved to a hermetic Cloud Build pipeline as the canonical deploy, with the old PC script kept as break-glass only. The discipline below is the same regardless of which path is canonical.) No flags, no alternate paths. One deploy at a time. This is not a technical limitation â€” it's a discipline. Concurrent deploys produce confusing build states. You end up not knowing which agent's changes are live, which are pending, and which got stomped.

Build number tracking only works if you can attribute each build number to a specific set of changes. The rule: check that no other deploy is in progress (via a lock file in the filesystem), run the script, wait for it to finish, verify the health check, update the coordination doc.

---

**The payoff.**

Four agents. One codebase. Build 950+. No merge disaster.

The lane model is not complicated. It doesn't require special tooling or a new coordination platform. It requires clarity about who owns what, a shared document that everyone reads and updates, and the discipline to follow the rules even when it feels like friction.

The friction is not a bug. The friction is what keeps four agents from turning a codebase into a conflict zone.

---

*How are you handling multi-agent coordination in your workflow? I'd genuinely like to see other approaches â€” drop them in the comments.*

**Next â€” Article 5: Claude + Codex â€” Different Strengths, Same Codebase.**
They're not interchangeable. Using each for what it's actually good at is the whole game.

---

*I'm currently open to new opportunities â€” if you're building AI-driven systems and need someone who has done this in a real codebase, let's talk.*

\#AI \#SoftwareEngineering \#AgentOrchestration \#MultiAgentSystems \#Claude \#Codex \#BuildingInPublic \#OpenToWork

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as marketing/narrative content (LinkedIn article 4 of 8 on multi-agent coordination); the lane model, AGENTS.md coordination surface, and deploy-discipline narrative are evergreen and left intact.
- Corrected the one hard factual claim that asserted `bin/ci-deploy.ps1` as the single current canonical deploy command: canonical deploy is now the hermetic Cloud Build pipeline (app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml) and the PC script is break-glass only. Reframed in place as point-in-time, preserving the article's discipline point.
- Left "Build 950+" as a narrative lower-bound (live prod is ~build 2048, so still true) and left the in-body review-preface stamps from earlier passes (deployed baseline 3.1.448+build.1198, dated 2026-06-03; product-direction notes) as dated historical preface rather than rewriting prose. Pre-existing mojibake (â€" / â€™) was left untouched to avoid a non-surgical rewrite. FLAG for founder: the two review prefaces at the top (dated 2026-06-02 / 2026-06-03) carry a stale "live baseline" build that no longer reflects prod; consider trimming those prefaces from the published article.
