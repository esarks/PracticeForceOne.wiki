# Browser UAT for Agents

## Current-State Deep Dive Review - 2026-06-03

This document is part of the PracticeForceOne™ wiki-wide current-state review and modernization pass. It should be read as a living document that may be rewritten, reorganized, or corrected as the product state changes.

Current review baseline:

- Product-facing name: PracticeForceOne™. ClaimsProcessing is an implementation/repository artifact only and should not appear as the market-facing product name.
- Current product direction: standalone ambulatory clinic operations platform spanning portal intake, portal user review, patient chart, calendar/provider availability, Kanban workflow, encounter workflow, medications/RxNorm, reference-code maintenance, claims, mock payer workflows, staging controls, runtime logs, and admin maintenance.
- Major Release 2 premise: build the complete standalone PracticeForceOne™ solution without depending on Practice Fusion, eClinicalWorks, Epic, Cerner, or another EHR at runtime. External systems may inform import/archive planning only.
- Current deployed baseline (as of 2026-06-23): live prod build ~2048 (MR7 M7-73 `/api/health` DB probe). The earlier `3.1.448+build.1198.64a2b1103` (2026-06-03) baseline is historical. Live build source of truth is `GET /api/health` (`<version>+build.<number>.<commit>`).
- Current deployed portal/chart baseline includes Medicare Coverage help, visible portal medication Add action behavior, Reviewed actions for portal forms, and staff display of portal check-in insurance/card-file details in Patient Chart and Kanban.
- Current local, not-yet-deployed work includes portal **Use registration phone** for Best Phone fields, Patient Chart top-level **Chart Reviewed** and **Portal Forms Reviewed** actions, Patient Chart **Go to Kanban** focused patient link, and tolerant review-save parsing for empty JSON responses.
- Architecture constraint: all implementation plans must remain within JAC canonical constraints. Router endpoints belong in `server/ClaimsProcessingRouter.script`; do not introduce forbidden service/repository/entity/gateway layers.

Review status for this page: **In Deep-Dive Review** until explicitly marked **Complete Content** during the batch review pass.
## Current Content Review - 2026-06-02

This page has been reviewed for the current PracticeForceOne™ product direction and should be read with the following updates:

- PracticeForceOne™ is now positioned as an integrated clinic operations platform, not only a claims-processing or billing-only application.
- The current product scope includes patient portal intake, portal user administration, patient chart workspace, EHR/calendar workflows, provider availability, Kanban work management, coding/reference-code administration, claims, denials, payments, clearinghouse setup, staging controls, runtime logs, and administrative maintenance.
- The live application branding has moved to PracticeForceOne. Internal JAC router/source names remain implementation artifacts and should not be treated as product-facing names.
- The latest confirmed live application baseline (as of 2026-06-23) is prod build ~2048 (MR7 M7-73 `/api/health` DB probe); the `3.1.448+build.1198.64a2b1103` (2026-06-03) baseline is now historical. MR6 was DELIVERED 2026-06-22 (wave-1 security + UX pillar + section-R audit, live build ~1953); MR7 is the active backlog. NOTE: the local generated counter (BUILD_NUMBER / build-manifest.json = 1618) is a build-counter artifact, not the live prod build.
- Workbook description used for this review: LinkedIn article on browser UAT for agent-built software.
- Rename relevance assessment: Medium - useful content, but migrate selectively after reviewing technical or campaign context.

Document-specific modernization notes:
- **LinkedIn / Campaign Content:**
  - LinkedIn content should be re-read as PracticeForceOne™ campaign material and should avoid obsolete pre-rename product naming or staging references.
  - Agent-building articles may remain founder-story content, but product mentions should align with PracticeForceOne™ and current platform scope.

Content status: **Complete Content** for the PracticeForceOne™ rename/content-modernization pass. Older implementation details that remain in this page should be treated as historical or technical context unless they match the current application state described above.

---

### Real Examples of How to Implement Real AIs as Working Agents (Article 8 of 9)

The compiler cannot tell you that the workflow feels wrong.

Static checks are necessary. They catch syntax errors, missing markers, broken imports, and obvious regressions.

But they do not prove the user path.

PracticeForceOne™ exposed this in the Kanban-to-Calendar workflow.

The user action was simple:

```text
Patient Needs Schedule -> Schedule Patient
```

The expected behavior was not just "navigate to Calendar."

The expected behavior was:

```text
Calendar opens with patient context.
source=kanban
action=schedule
appointment form focused
warning remains visible until dismissed
```

The real coordination note said the defect plainly:

```text
launching Calendar from Kanban showed `Patient not defined`,
and the warning did not stay visible until dismissed.
```

That is browser behavior.

A static check can prove that a function exists. It can prove that route parameters are referenced. It can prove that certain strings appear in the file.

It cannot prove that the user lands on the right screen with the right context visible.

That is why browser UAT matters.

Another example: Patient Arrived.

The corrected workflow said Patient Scheduled -> Patient Arrived should stay on Kanban so the card remains in the Patient Arrived lane for front-desk check-in. It should not jump to Calendar.

That is a user experience rule.

The agent needs to prove it in the running app.

The testing pattern is:

- seed a realistic workflow day
- open the relevant screen
- trigger the user action
- verify the destination state
- verify the visible context
- verify the card or form is where the user expects it

This is not about replacing static tests.

It is about completing the proof.

Static checks prove the code shape.

Browser UAT proves the workflow.

For agentic development, that distinction is critical. Agents can generate plausible UI logic very quickly. Browser verification keeps plausibility from sneaking into production as "done."

---

*What is one workflow in your app that compiles cleanly but still needs a browser proof before you trust it?*

*I'm currently open to new opportunities. If this AI-agent operating model is useful to your organization, let's connect.*

\#AI \#SoftwareTesting \#UAT \#AgentOrchestration \#SoftwareEngineering \#OpenToWork

---

## Review Epilog -- 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as marketing/narrative (LinkedIn Article 8 of 9, "Browser UAT for Agents"). The article body is evergreen founder-story content; the Kanban-to-Calendar and Patient Arrived workflow examples were spot-checked against the codebase (kanban.js / practice-ehr.js) and remain accurate, so the prose was left untouched.
- Corrected the two dated current-state preface blocks: the "current deployed baseline" of `3.1.448+build.1198.64a2b1103` (2026-06-03) is now historical -- updated to live prod build ~2048 (MR7 M7-73 /api/health DB probe), noted MR6 DELIVERED 2026-06-22 (~1953) and MR7 as the active backlog, and flagged that the local counter (1618) is a build-counter artifact, not the live prod build.
- The doc still carries two stacked "Current Content Review" / "Deep-Dive Review" preface blocks dated 2026-06-02 and 2026-06-03 with stale review-status markers; left their narrative framing in place (only the hard build/MR facts were corrected). Founder may wish to collapse these legacy preface blocks in a future content pass.
