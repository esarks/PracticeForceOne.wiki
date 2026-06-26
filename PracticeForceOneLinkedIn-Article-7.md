# The Feedback Loop Is the Product (Not the Code) (Article 7 of 8)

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
- Workbook description used for this review: LinkedIn article on using Claude for product judgment.
- Rename relevance assessment: Medium - useful content, but migrate selectively after reviewing technical or campaign context.

Document-specific modernization notes:
- **LinkedIn / Campaign Content:**
  - LinkedIn content should be re-read as PracticeForceOne™ campaign material and should avoid obsolete pre-rename product naming or staging references.
  - Agent-building articles may remain founder-story content, but product mentions should align with PracticeForceOne™ and current platform scope.

Content status: **Complete Content** for the PracticeForceOne™ rename/content-modernization pass. Older implementation details that remain in this page should be treated as historical or technical context unless they match the current application state described above.

---

### Building With AI Agents â€” Article 7 of 8

---

The bottleneck in AI-assisted development is almost never the model.

It's how fast you find out whether what the model wrote actually works.

Developers who gave up on AI tools usually concluded the model wasn't good enough. In most cases the model was fine. The feedback loop was broken.

**The compound hallucination problem.**

Slow feedback loops let hallucinations compound. The agent invents a method. You don't compile immediately. The agent references that invented method in two more files. Now three places error â€” tracing back to one source the error messages don't show you.

Compile after each file: catch it immediately. Compile after three: archaeology.

**The rhythm that works.**

**Scope a small change.** Not "implement the scheduling module." One thing.

**Compile immediately.** As soon as the change is nominally complete. Integration errors don't show up in syntax checks.

**Fix errors before continuing.** Don't move to the next increment with a broken build.

**Auto-deploy.** The change goes live immediately. This is where you find errors that only appear at runtime: configuration issues, database schema mismatches.

**Verify live behavior.** Confirm it does what it should in the actual running system.

**Then move on.** Not before.

**What "auto-deploy" actually requires.**

This discipline only works if deployment is fast. If it takes twenty manual steps and forty-five minutes, you will batch. Batching is where compound problems live.

In PracticeForceOne™, one canonical deploy path handles build, push, deploy, and health check. Today that path is a hermetic Cloud Build pipeline (`cloudbuild-deploy.yaml`): build the JAC data layer and router inside a Linux container, deploy a no-traffic candidate, run the gate, and promote to 100% only on green. (The earlier single-command PC path, `bin/ci-deploy.ps1`, is now retained as break-glass only.) Binary result: clean exit or non-zero.

**Invest in the pipeline before you invest in the agents.** Agents can only be as fast as your ability to validate what they produce.

**The build number as ground truth.**

Agents don't declare victory when code looks right. They declare victory when the build number increments and `/api/health` passes.

That's the line between "the agent thinks this works" and "we know this works."

**The payoff.**

Build 950+. Four agents. A fully functional RCM application with working billing workflows. No compound hallucination disasters.

Not because the models are perfect. Because the feedback loop is fast enough that imperfections surface immediately instead of compounding.

---

*What does your AI feedback loop look like? How fast can you go from "agent wrote something" to "I know it works"? That number tells you more about your AI productivity than any benchmark.*

---

*I'm currently open to new opportunities. Thirty years building software â€” now AI agents at scale on a real RCM codebase. Let's talk.*

\#AI \#SoftwareEngineering \#CICD \#AgentOrchestration \#Claude \#Codex \#BuildingInPublic \#DevOps \#RCM \#OpenToWork

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Verified this is evergreen marketing/narrative (Article 7 of the "Building With AI Agents" LinkedIn series); the core thesis (fast feedback loop, compile-after-each-change, deploy + health-check as ground truth) is timeless and left intact.
- Corrected the one stale hard fact: the deploy section described `bin/ci-deploy.ps1` as the current canonical path. Per PracticeForceOneGCP.md the canonical deploy since the 2026-06-14 cutover is the hermetic Cloud Build pipeline (`cloudbuild-deploy.yaml`) and `bin/ci-deploy.ps1` is now break-glass only; reworded to match (and to stay consistent with Article 6's already-corrected phrasing).
- Left the "Build 950+" milestone marker as-is: it is a true lower-bound narrative figure (live prod is now ~build 2048), not a claimed live build number, so no fabrication risk.
- Left the historical 2026-06-02/06-03 review-stamp preface and the `3.1.448+build.1198.64a2b1103` baseline citation in place as dated historical context (not re-verified against today's live state; they read as point-in-time records, not current claims).
