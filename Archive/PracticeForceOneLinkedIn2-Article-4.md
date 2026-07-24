# A Real Agent Handoff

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

### Real Examples of How to Implement Real AIs as Working Agents (Article 4 of 9)

A good AI handoff does not say, "fixed some stuff."

That is not enough for the next agent. It is not enough for the human. It is not enough for the project.

A real handoff says what happened, what changed, what is still risky, and who owns the next move.

Here is a real PracticeForceOne™ example.

The user reported a Kanban-to-Calendar defect:

```text
Schedule Patient opened Calendar with "Patient not defined."
```

That looks like a small routing bug. It was actually a cross-lane workflow problem.

Kanban was owned by Agent2. Calendar hardening was owned by Agent1. The handoff had to preserve that boundary.

The coordination note captured the split:

```text
Agent2 should harden Kanban Schedule Patient URL generation
so it never sends patientName=undefined...

Agent1 should harden Calendar to sanitize URL context...
and render all warnings through dismissible alerts.
```

That is the key.

The handoff did not just describe the symptom. It assigned responsibility.

Then the product model changed.

The first instinct for "Patient Needs Schedule" was to fill the lane with every patient who did not have a future appointment. Technically easy. Product wrong.

That would turn the lane into noise.

The corrected model was explicit scheduling requests: a user searches for a patient and creates a scheduling-request card. The lane represents intent, not every possible absence of an appointment.

That correction also became part of the handoff.

So the next agent did not just know there was a bug. It knew the product rule:

```text
This lane must not auto-fill with every active patient
who lacks an appointment.

Patient Needs Schedule contains explicit scheduling-request cards.
```

That is what makes the handoff valuable.

It carries the technical issue and the product decision forward.

The pattern I use:

- symptom
- owner
- affected lane/module
- product rule
- next concrete action
- verification expectation

Without that, the next agent starts by reconstructing context.

With it, the next agent starts by continuing the work.

That is the difference between a chat transcript and an operating model.

---

*What does your AI handoff include today: a summary, an owner, a next action, or just a hope that the next session figures it out?*

*I'm currently open to new opportunities. If this AI-agent operating model is useful to your organization, let's connect.*

\#AI \#SoftwareEngineering \#AgentOrchestration \#DeveloperProductivity \#BuildingInPublic \#OpenToWork

Series Introduction
https://www.linkedin.com/pulse/real-examples-how-implement-ais-working-agents-paul-marshall-nhl5e/

Article 1
https://www.linkedin.com/pulse/real-examples-how-implement-ais-working-agents-article-paul-marshall-ii2re/

Article 2
https://www.linkedin.com/pulse/real-examples-how-implement-ais-working-agents-article-paul-marshall-vyrke/

Article 3
https://www.linkedin.com/pulse/real-examples-how-implement-ais-working-agents-article-paul-marshall-sw2we/

Prior Series Introduction

https://www.linkedin.com/pulse/building-ai-agents-real-story-from-trenches-paul-marshall-uw7be/?trackingId=nOzeEC0OR16s60lhP3AacA%3D%3D

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: NEEDS FOUNDER REVIEW.

- Classified as marketing/narrative content (LinkedIn Article 4 of 9 on AI-agent handoff patterns). The article body is evergreen founder-story content and is accurate against current truth: PracticeForceOne is the market-facing name, ClaimsProcessing is an implementation/repo artifact, and the JAC canonical constraint (router endpoints live in server/ClaimsProcessingRouter.script; no service/repository/entity/gateway layers) still holds.
- No body edits warranted; tone/voice preserved. No [[wikilinks]] present; no retired-tooling-as-current claims in the body.
- FLAGGED: the two dated review-baseline headers (2026-06-02 / 2026-06-03) cite deployed build `3.1.448+build.1198.64a2b1103` as the "current deployed baseline." That is a stale historical snapshot — live prod is now ~build 2048 (MR7 M7-73 /api/health DB probe), with MR6 delivered 2026-06-22. These appear to be point-in-time review stamps rather than live-state claims, so they were left in place rather than rewritten; founder should decide whether to prune or restamp these baseline headers.
