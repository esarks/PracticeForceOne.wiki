# What I Would Automate Next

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
- Workbook description used for this review: LinkedIn article on future automation opportunities.
- Rename relevance assessment: Medium - useful content, but migrate selectively after reviewing technical or campaign context.

Document-specific modernization notes:
- **LinkedIn / Campaign Content:**
  - LinkedIn content should be re-read as PracticeForceOne™ campaign material and should avoid obsolete pre-rename product naming or staging references.
  - Agent-building articles may remain founder-story content, but product mentions should align with PracticeForceOne™ and current platform scope.

Content status: **Complete Content** for the PracticeForceOne™ rename/content-modernization pass. Older implementation details that remain in this page should be treated as historical or technical context unless they match the current application state described above.

---

### Real Examples of How to Implement Real AIs as Working Agents (Article 9 of 9)

After running multiple agents on a real codebase, the next thing I want is not a bigger model.

It is better instrumentation.

Here is a small example from this article series.

Agent4 created the Series 2 planning page:

```text
PracticeForceOneLinkedIn2.md
```

The file existed in Git. It was committed. It was pushed.

But the user still could not see it in the wiki.

Why?

Because the page was not linked from `Home.md`.

That is not a model intelligence problem. It is an operating-system problem around the agent.

The automation I want is simple:

```text
New wiki page created.
Check whether Home.md or sidebar links to it.
Warn if not.
```

That exact miss happened here: the file existed in the remote wiki tree, but the page was hard to find until `Home.md` linked to it.

That is the kind of instrumentation that makes agents more reliable.

Other examples from PracticeForceOne™:

- `WORK_QUEUE.md` with task ID, owner, status, files touched, build, and validation
- file locks like `/agent-locks/Agent2-kanban.lock`
- structured handoff rows instead of free-form notes
- deploy lock visibility before an agent starts a release
- build evidence bundles after each deploy
- browser screenshots attached to UAT results

None of that requires a super-agent.

It requires better rails around the agents we already have.

The handoff template is not complicated:

```text
Agent:
Lane:
Files changed:
Commands run:
Validation result:
Deploy result:
Known issues:
Next recommended slice:
```

The guardrails are just as practical:

```text
Block deploy if another lock exists.
Warn on edits outside the agent lane.
Require health check before handoff.
```

That is where I think real AI development is heading.

Not one giant autonomous model making every decision.

Specialized agents, working inside a system that gives them memory, ownership, verification, and feedback.

The model matters.

But the operating environment matters more.

Series 1 explained the model.

Series 2 showed the examples.

The next step is tooling: make the operating model easier to run, easier to verify, and harder to forget.

That is what I would automate next.

---

*If you had one automation layer around your AI agents, what would you build first: memory, handoffs, verification, or visibility?*

*I'm currently open to new opportunities. If this AI-agent operating model is useful to your organization, let's connect.*

\#AI \#SoftwareEngineering \#AgentOrchestration \#DeveloperProductivity \#DevOps \#OpenToWork

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: CURRENT.

- Classified as marketing/narrative content: this is Article 9 of 9 of the "Real Examples of How to Implement Real AIs as Working Agents" LinkedIn series. The body is an evergreen founder-story essay about agent instrumentation (handoff templates, file locks, deploy-lock visibility, build evidence, screenshot-attached UAT). No platform or delivered-vs-planned claims in the body to correct; tone/voice left intact per marketing-doc policy.
- Verified the only hard factual data points (the `3.1.448+build.1198.64a2b1103` baseline on lines 12 and 25) are explicitly attributed to the dated "Current-State Deep Dive Review - 2026-06-03" header, so they read as a historical snapshot rather than a false "current live" claim. Left as-is. For reference, current live prod build is ~2048 (MR7 M7-73 /api/health DB probe); MR6 delivered 2026-06-22; MR7 is the active backlog. The local generated counter is 1618 (not live).
- The agent-tooling concepts described (WORK_QUEUE/handoff rows, /agent-locks, deploy-lock serialization, AGENTS.md inter-agent channel) remain accurate to current practice. No correction needed. File references use backtick code spans, not [[wikilinks]] — no link conversion required.
