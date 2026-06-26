# Definition of Done

## Current-State Deep Dive Review - 2026-06-03

This document is part of the PracticeForceOne™ wiki-wide current-state review and modernization pass. It should be read as a living document that may be rewritten, reorganized, or corrected as the product state changes.

Current review baseline:

- Product-facing name: PracticeForceOne™. ClaimsProcessing is an implementation/repository artifact only and should not appear as the market-facing product name.
- Current product direction: standalone ambulatory clinic operations platform spanning portal intake, portal user review, patient chart, calendar/provider availability, Kanban workflow, encounter workflow, medications/RxNorm, reference-code maintenance, claims, mock payer workflows, staging controls, runtime logs, and admin maintenance.
- Major Release 2 premise: build the complete standalone PracticeForceOne™ solution without depending on Practice Fusion, eClinicalWorks, Epic, Cerner, or another EHR at runtime. External systems may inform import/archive planning only.
- Current deployed baseline (as of 2026-06-23): live prod build is ~2048 (most recent LIVE+VERIFIED: MR7 M7-73 /api/health DB probe). The earlier `3.1.448+build.1198.64a2b1103` (2026-06-03) reference is historical. (Note: the local generated build counter BUILD_NUMBER/build-manifest.json is 1618 as of 2026-06-23 -- that is a LOCAL counter, not the live prod build.)
- Current deployed portal/chart baseline includes Medicare Coverage help, visible portal medication Add action behavior, Reviewed actions for portal forms, and staff display of portal check-in insurance/card-file details in Patient Chart and Kanban.
- Current local, not-yet-deployed work includes portal **Use registration phone** for Best Phone fields, Patient Chart top-level **Chart Reviewed** and **Portal Forms Reviewed** actions, Patient Chart **Go to Kanban** focused patient link, and tolerant review-save parsing for empty JSON responses.
- Architecture constraint: all implementation plans must remain within JAC canonical constraints. Router endpoints belong in `server/ClaimsProcessingRouter.script`; do not introduce forbidden service/repository/entity/gateway layers.

Review status for this page: **In Deep-Dive Review** until explicitly marked **Complete Content** during the batch review pass.
## Current Content Review - 2026-06-02

This page has been reviewed for the current PracticeForceOne™ product direction and should be read with the following updates:

- PracticeForceOne™ is now positioned as an integrated clinic operations platform, not only a claims-processing or billing-only application.
- The current product scope includes patient portal intake, portal user administration, patient chart workspace, EHR/calendar workflows, provider availability, Kanban work management, coding/reference-code administration, claims, denials, payments, clearinghouse setup, staging controls, runtime logs, and administrative maintenance.
- The live application branding has moved to PracticeForceOne. Internal JAC router/source names remain implementation artifacts and should not be treated as product-facing names.
- As of 2026-06-23 the live prod baseline is ~2048 (MR7 M7-73 /api/health DB probe, LIVE+VERIFIED). The `3.1.448+build.1198.64a2b1103` (2026-06-03) reference above is historical. MR6 was DELIVERED 2026-06-22 (wave-1 security + UX pillar + section-R audit, live build ~1953); MR7 is the current active backlog. Portal Medicare guidance, portal medication-row visibility, portal-form review actions, and portal check-in insurance/card-file review visibility are deployed.
- Workbook description used for this review: LinkedIn article on definition of done for agent-built software work.
- Rename relevance assessment: Medium - useful content, but migrate selectively after reviewing technical or campaign context.

Document-specific modernization notes:
- **LinkedIn / Campaign Content:**
  - LinkedIn content should be re-read as PracticeForceOne™ campaign material and should avoid obsolete pre-rename product naming or staging references.
  - Agent-building articles may remain founder-story content, but product mentions should align with PracticeForceOne™ and current platform scope.

Content status: **Complete Content** for the PracticeForceOne™ rename/content-modernization pass. Older implementation details that remain in this page should be treated as historical or technical context unless they match the current application state described above.

---

### Real Examples of How to Implement Real AIs as Working Agents (Article 5 of 9)

"Looks right" is not a completion state.

That rule matters even more with AI agents.

A capable agent can produce plausible code quickly. The danger is mistaking plausible output for shipped software.

In PracticeForceOne™, done means evidence.

One real example came from the Script Builder work.

The goal was not just "make the output window work." The goal was to prove three behaviors in the deployed system:

```text
Build: 3.1.448+build.961.9d79ee40b
HelloBulder status=success/output HelloBulder executed
Agent3TimeoutTest status=timeout
Agent3CompileErrorTest status=failed
```

That is what a useful done record looks like.

It has a build number. It has a health check. It has focused behavior checks. It records the edge cases, not just the happy path.

The Script Builder example mattered because the failure was subtle. Code could compile locally while the generated runtime script still failed in Cloud Run. Timeout handling could work but report the wrong final status.

Each fix had to be proven.

The agent was not done when the code changed.

The agent was done when the deployed endpoint returned the expected statuses.

My checklist is simple:

```text
Test-Path .deploy\ci-deploy.lock
gcloud builds list --project claimsprocessing --ongoing
cmd /c bin\compile-router.bat
bin\ci-deploy.ps1
/api/health -> expected build
```

The lock matters.

Only one agent should deploy at a time. The deploy script writes `.deploy\ci-deploy.lock` with the active process id, start time, machine, user, and working directory.

The compile matters too.

PracticeForceOne™ is built on JAC. The deploy path does not just ship files. It runs release preflight, generation, data-layer compile, architecture checks, test compile, and the JAC router compile.

The router compile is explicit:

```text
Compiling PracticeForceOneRouter
JDK 23 + patched JAC
jacBuild24 classes first
SUCCESS: Router compiled.
```

JAC generates typed runtime classes. If the wrong classpath wins, the compiler can see generator shells instead of real typed accessors. The deploy gate has to prove the right thing compiled.

Without this, agents create piles: written but not compiled, compiled but not deployed, deployed but not verified.

The build number is what turns progress into evidence.

The health check is what proves the application started.

The handoff is what lets the next agent trust the result.

That is done.

Not a feeling. A chain of proof.

---

*What evidence does your agent have to provide before you call the work done?*

*I'm currently open to new opportunities. If this AI-agent operating model is useful to your organization, let's connect.*

\#AI \#SoftwareEngineering \#CICD \#AgentOrchestration \#DeveloperProductivity \#OpenToWork

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as marketing/narrative (LinkedIn "Definition of Done" article, 5 of 9). Body prose/voice left intact per marketing-doc policy; only hard factual drift corrected.
- Corrected the two stale current-state review-header baselines: the `3.1.448+build.1198.64a2b1103` (2026-06-03) deployed baseline is now historical; live prod is ~2048 (MR7 M7-73 /api/health DB probe, LIVE+VERIFIED). Noted that the local build counter is 1618 as of 2026-06-23 and is NOT the live prod build. Added MR6 DELIVERED (2026-06-22, build ~1953) / MR7-active context.
- Left in place (illustrative founder-story content): the in-body example done-record `Build: 3.1.448+build.961.9d79ee40b` (a historical Script Builder evidence snapshot, not a current-live claim).
- FLAG for founder: the body "My checklist" describes the LEGACY PC deploy path (`bin\ci-deploy.ps1`, `.deploy\ci-deploy.lock`, "JDK 23 + patched JAC"). Since the 2026-06-14 cutover the canonical deploy is hermetic Cloud Build (cloudbuild-deploy.yaml) and that PC path is BREAK-GLASS ONLY; jacBuild24 now defaults STRICT. The narrative still reads correctly as a "chain of proof" story, so the example was not rewritten -- but if this article is re-published, the checklist should be refreshed to the Cloud Build flow.
