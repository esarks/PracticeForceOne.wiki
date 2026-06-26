# Shipping Real Software With AI Agents â€” What "Done" Looks Like

## Current-State Deep Dive Review - 2026-06-03

This document is part of the PracticeForceOne™ wiki-wide current-state review and modernization pass. It should be read as a living document that may be rewritten, reorganized, or corrected as the product state changes.

Current review baseline:

- Product-facing name: PracticeForceOne™. ClaimsProcessing is an implementation/repository artifact only and should not appear as the market-facing product name.
- Current product direction: standalone ambulatory clinic operations platform spanning portal intake, portal user review, patient chart, calendar/provider availability, Kanban workflow, encounter workflow, medications/RxNorm, reference-code maintenance, claims, mock payer workflows, staging controls, runtime logs, and admin maintenance.
- Major Release 2 premise: build the complete standalone PracticeForceOne™ solution without depending on Practice Fusion, eClinicalWorks, Epic, Cerner, or another EHR at runtime. External systems may inform import/archive planning only.
- Deployed baseline as of this header (2026-06-03) from the agent handoff log: `3.1.448+build.1198.64a2b1103`. (Historical: live prod has since advanced; the live build is the source of truth at `/api/health` -- ~2048 as of 2026-06-23.)
- Current deployed portal/chart baseline includes Medicare Coverage help, visible portal medication Add action behavior, Reviewed actions for portal forms, and staff display of portal check-in insurance/card-file details in Patient Chart and Kanban.
- Current local, not-yet-deployed work includes portal **Use registration phone** for Best Phone fields, Patient Chart top-level **Chart Reviewed** and **Portal Forms Reviewed** actions, Patient Chart **Go to Kanban** focused patient link, and tolerant review-save parsing for empty JSON responses.
- Architecture constraint: all implementation plans must remain within JAC canonical constraints. Router endpoints belong in `server/ClaimsProcessingRouter.script`; do not introduce forbidden service/repository/entity/gateway layers.

Review status for this page: **In Deep-Dive Review** until explicitly marked **Complete Content** during the batch review pass.
## Current Content Review - 2026-06-02

This page has been reviewed for the current PracticeForceOne™ product direction and should be read with the following updates:

- PracticeForceOne™ is now positioned as an integrated clinic operations platform, not only a claims-processing or billing-only application.
- The current product scope includes patient portal intake, portal user administration, patient chart workspace, EHR/calendar workflows, provider availability, Kanban work management, coding/reference-code administration, claims, denials, payments, clearinghouse setup, staging controls, runtime logs, and administrative maintenance.
- The live application branding has moved to PracticeForceOne. Internal JAC router/source names remain implementation artifacts and should not be treated as product-facing names.
- The deployed application baseline recorded in this header (2026-06-03) from the agent handoff log was `3.1.448+build.1198.64a2b1103`. (Historical: live prod has since advanced to ~build 2048 as of 2026-06-23; `/api/health` is the live source of truth.) Portal Medicare guidance, portal medication-row visibility, portal-form review actions, and portal check-in insurance/card-file review visibility are now deployed; post-1198 local work is limited to the explicitly listed local items in the current-state preface.
- Workbook description used for this review: LinkedIn article on scoping work for Codex and agent execution.
- Rename relevance assessment: Medium - useful content, but migrate selectively after reviewing technical or campaign context.

Document-specific modernization notes:
- **LinkedIn / Campaign Content:**
  - LinkedIn content should be re-read as PracticeForceOne™ campaign material and should avoid obsolete pre-rename product naming or staging references.
  - Agent-building articles may remain founder-story content, but product mentions should align with PracticeForceOne™ and current platform scope.

Content status: **Complete Content** for the PracticeForceOne™ rename/content-modernization pass. Older implementation details that remain in this page should be treated as historical or technical context unless they match the current application state described above.

---

### Building With AI Agents â€” Article 6 of 8

---

Generating code is easy.

A capable AI agent can produce hundreds of lines in minutes. The danger is mistaking that for progress.

Generating code is not shipping software. That distance is where most AI development experiments stall.

**The pile problem.**

Agents without a clear "done" accumulate a pile. Coded but not compiled. Compiled but not deployed. Deployed but not verified. Three sessions of "let's get more done" and you have a collection of changes where you genuinely don't know what's working.

**What "done" means in PracticeForceOne.**

Three components, in order:

**1. The build number increments.** Every deploy updates `BUILD_NUMBER`. Committed. Visible at `/api/health`. The live baseline is a fact, not an estimate. When the number changes, something real happened.

**2. The health check passes.** `/api/health` returns the expected version string. Agents do not declare victory before checking this. It proves the application started â€” the precondition for proving anything else.

**3. Focused validations run and pass.** After every deploy, workflow validations are recorded in `CurrentTasksPlan.md` with build number and timestamp. An auditable record. If a later deploy introduces a regression, you know exactly when.

**The canonical deploy command.**

One path. Today that path is a hermetic Cloud Build pipeline (`cloudbuild-deploy.yaml`): build the JAC data layer and router inside a Linux container, deploy a no-traffic candidate, run the gate, and promote to 100% only on green. (The earlier single-command PC path, `bin/ci-deploy.ps1`, is now retained as break-glass only.) No flags, no alternate paths, no concurrent deploys.

Multiple deploy paths mean multiple places where state can diverge. The single command eliminates that. When the pipeline exits clean, the deploy happened. When it doesn't, it didn't.

**What agents are never authorized to do without explicit approval:**
- Stop Cloud SQL
- Delete Artifact Registry images
- Change Cloud Run scale caps
- Force-push to main
- Run deploys concurrently

The blast radius of these actions is large enough that confirming first is always worth it.

**The mindset shift.**

Agents don't ship features. Agents ship increments. Each increment: compiled, deployed, health-checked, validated. An agent that produces verifiable increments is doing its job. An agent that produces a pile of untested code is creating work, not reducing it.  And the increments are clearly defined in the documented Build Plan md file.

---

*What's your definition of done for AI-generated features?*

**Next â€” Article 7: The Feedback Loop Is the Product.**
The bottleneck is almost never the model. It's how fast you find out whether it worked.

---

*I'm currently open to new opportunities. Thirty years of software engineering, now running AI agents at scale on a real RCM codebase â€” let's connect.*

\#AI \#SoftwareEngineering \#CICD \#AgentOrchestration \#Claude \#Codex \#BuildingInPublic \#RCM \#OpenToWork

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as marketing/narrative (LinkedIn article, Article 6 of 8); the core "what done looks like" thesis (build number increments, health check passes, focused validations recorded) remains evergreen and was left intact.
- Corrected the one hard factual error in the body: the canonical deploy is now the hermetic Cloud Build pipeline (cloudbuild-deploy.yaml) since the 2026-06-14 cutover; bin/ci-deploy.ps1 is retained as break-glass only, not the single live path.
- Re-stamped the two stale "current deployed baseline 3.1.448+build.1198.64a2b1103 (2026-06-03)" header claims as historical-as-of-that-date; live prod has since advanced (~build 2048 as of 2026-06-23, with /api/health as the live source of truth). Did not fabricate a new exact version+commit string.
- Flag: the existing in-doc header dates (2026-06-03 / 2026-06-02) and the "Complete Content" status line were left as-is since they record prior review passes; only factual drift was corrected, not the historical review metadata.
