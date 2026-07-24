# Using Claude for Product Judgment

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

### Real Examples of How to Implement Real AIs as Working Agents (Article 7 of 9)

The hardest AI coding problems are often not coding problems.

They are product model problems wearing code-shaped clothing.

PracticeForceOne™ gave me a clean example.

There is a Kanban lane called Patient Needs Schedule.

The first technical interpretation was obvious:

```text
Show every patient who does not have a future appointment.
```

That is easy to implement.

It is also wrong.

Why?

Because the lane would become a dumping ground. Every patient without a future appointment is not necessarily active scheduling work. Some patients are inactive. Some are not due. Some do not need anything right now.

The lane would be full, but not useful.

The better model was:

```text
Only show explicit scheduling-request cards.
```

The coordination note says it more directly:

```text
This lane must not auto-fill with every active patient
who lacks an appointment.
```

That means a user searches for a patient and creates a scheduling request. The lane represents intent. It is a work queue, not a database absence report.

That is a product judgment.

The code can compile either way. The tests can even pass either way if the test is shaped around the wrong model.

This is where I use Claude.

Claude is useful when the question is:

- What should this workflow mean?
- Does this match how a clinic actually works?
- Is the software modeling work, or just data?
- What will users see as noise?

The same thing happened with the clinical lane sequence.

The workflow needed to read like a real clinic:

```text
Patient Scheduled
Patient Arrived / Checked In
Ready for Rooming
Rooming / Intake in Progress
Ready for Provider
Provider Encounter in Progress
Ready to Sign
Ready for Coding
```

That is not just label editing.

It is aligning the software with the real-world workflow.

The lesson: use the reasoning model before the execution model when meaning is unclear.

If the product model is wrong, faster implementation only gets you to the wrong place sooner.

---

### Which model? I learned this one the hard way.

The method matters more than the model. But the model still matters.

I worked the field. For a while I settled on **Claude Fable 5**. It fit the way I run an agent team, and I finally felt locked in — the reasoning was sharp enough that I trusted it with product judgment, not just code.

Then it was pulled out from under me. The model I had standardized on simply went away.

That taught me something an operating model has to survive: **vendors deprecate models.** If your whole workflow is welded to one model name, you are one announcement away from a rebuild.

So today I run on **Claude Code with Opus, exclusively.** It is the daily driver for the whole agent team — the reasoning model *and* the execution model, in one place.

I also gave **Codex** a serious run, and I backed away from it. But I will be fair: it is a very strong contender. I would not argue with anyone who chose it.

The point is not brand loyalty. It is that the durable asset is the governance — the agent contracts, the task tables, the characterization gates. The model underneath is a component you should be able to swap when the market yanks one away from you. Build for that, and a deprecation becomes a config change instead of a crisis.

---

*Where in your product are you treating a data condition like a work queue? That may be where AI needs product judgment before code.*

*I'm currently open to new opportunities. If this AI-agent operating model is useful to your organization, let's connect.*

\#AI \#Claude \#SoftwareEngineering \#ProductManagement \#AgentOrchestration \#OpenToWork

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: CURRENT.

- Classified as marketing/narrative content (LinkedIn article, Article 7 of 9, "Using Claude for Product Judgment"). The article body is evergreen founder-story content (Kanban "Patient Needs Schedule" product-judgment example, clinical lane sequence, model-selection lesson) and contains no platform/build/MR claims that contradict current truth; left the prose unchanged per marketing-doc policy.
- Verified the body's platform-direction statements still align with current truth: PracticeForceOne is the market-facing name, ClaimsProcessing is an implementation artifact, and the standalone ambulatory-clinic-operations positioning holds. No hard factual errors found in the body.
- FLAG for founder: the review-preface headers at the top of this page are dated 2026-06-02 / 2026-06-03 and cite deployed baseline 3.1.448+build.1198.64a2b1103 (deployed 2026-06-03). That is a historical, correctly-dated snapshot, so it was left in place, but it is now well behind live prod (~build 2048, MR7 M7-73 /api/health DB probe). Local generated build counter is currently 1618 (NOT the live build). If these prefaces are meant to reflect the live deployed state rather than a point-in-time review note, they should be refreshed; left untouched to avoid rewriting marketing-page narrative.
