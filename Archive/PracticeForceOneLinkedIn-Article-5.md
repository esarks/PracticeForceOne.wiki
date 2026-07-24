# Claude + Codex â€” Different Strengths, Same Codebase (Article 5 of 8)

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
- Workbook description used for this review: LinkedIn article on definition of done for agent-built software work.
- Rename relevance assessment: Medium - useful content, but migrate selectively after reviewing technical or campaign context.

Document-specific modernization notes:
- **LinkedIn / Campaign Content:**
  - LinkedIn content should be re-read as PracticeForceOne™ campaign material and should avoid obsolete pre-rename product naming or staging references.
  - Agent-building articles may remain founder-story content, but product mentions should align with PracticeForceOne™ and current platform scope.

Content status: **Complete Content** for the PracticeForceOne™ rename/content-modernization pass. Older implementation details that remain in this page should be treated as historical or technical context unless they match the current application state described above.

---

### Building With AI Agents â€” Article 5 of 8

---

Claude and Codex are not interchangeable.

This is the thing most people don't realize when they first start working with multiple AI models. They treat them as alternatives â€” pick one, use it for everything. Or they switch between them based on availability or habit rather than fit.

The models have genuinely different strengths. Using each one for what it's actually good at is the whole game.

---

**Before anything else: how you launch them.**

Before memory files, before lane assignments, before any code â€” there is a step that most people skip and then wonder why their agent keeps stopping to ask for permission.

Launch Claude with:
```
claude --dangerously-skip-permissions
```

Launch Codex with:
```
codex -- --ask-for-approval never
```

These flags tell each tool it is operating as a trusted autonomous agent â€” not a cautious interactive assistant that needs to confirm every file read and every command execution. Without them, the agent interrupts constantly. Every prompt breaks the flow, resets the context, and costs you the efficiency you were trying to gain.

The name `--dangerously-skip-permissions` sounds alarming. In a controlled development environment where you own the machine and the repository, it isn't. What it means is: I trust this agent to operate in my workspace. That trust is exactly what autonomous agent work requires.

---

**What Claude is good at.**

Claude excels at reasoning tasks â€” the work that requires holding multiple constraints in mind simultaneously and making a judgment call that accounts for all of them.

*Architecture decisions.* "We have four options for structuring the encounter workflow. Here are the tradeoffs. Which fits our data model and compliance requirements?" Claude works through that well. It understands downstream implications of structural choices. It asks the right clarifying questions. It tells you when the answer depends on a constraint you haven't specified.

*Product logic.* "The clinic sequence should feel like an actual clinic workflow, not a software workflow. What does that mean for the lane order in the Kanban?" Claude translates user-facing concepts into implementation direction without losing the human context.

*Writing and documentation.* This article series is being drafted by Claude, from outlines that Claude also produced. Claude understands audience, tone, and structure in a way that translates well to technical writing for humans.

*Cross-file analysis.* "Here are five files that all touch the same data layer. Is there a consistency problem?" Claude can hold the full picture and identify tensions across a system rather than just within a file.

---

**What Codex is good at.**

Codex excels at deterministic execution â€” taking a well-specified task and producing correct code at scale, consistently, without drifting off on its own interpretation.

*Pattern completion.* Given an existing pattern in the codebase, Codex can replicate it across many new instances without introducing variation. Enormously useful for generated code, data layer operations, and anything that follows a strict template.

*Refactoring at scale.* Rename a field across forty files. Update a method signature everywhere it's used. Apply a consistent change to every endpoint that follows the same shape. Codex handles this with less error than a human doing find-and-replace.

*Staying in a lane for long sequences.* When the task is "implement these twelve similar operations all following this pattern," Codex works through the list without losing focus or getting creative in ways that break the pattern.

---

**The PracticeForceOne™ division of labor.**

In practice: Claude holds the product vision and coordinates. Codex executes implementation slices.

A real example: the JAC generator root-cause fix. JAC is the underlying code generation framework. A class of bugs traced back to generated `uidUpdate*` methods that emitted "SET every column" regardless of which fields had actually changed â€” the dirty flag was never consulted.

Understanding that root cause â€” tracing through the generator source, identifying the pattern, designing a fix that wouldn't break the 52 existing test cases â€” that was reasoning work. Claude.

Executing the fix across the generated files, verifying the pattern was applied consistently, making sure nothing was missed â€” that was pattern-completion work. Codex.

Neither model was wrong for the task. They were right for different parts of it.

---

**How they share context.**

Claude and Codex don't share a session. But they share context through the same coordination files.

Both agents read `AGENTS.md` at startup. Both agents see the same handoff notes, the same live baseline, the same file ownership boundaries. A handoff section written by Claude after an architectural session becomes the input that Codex reads before the implementation session.

This is the memory file system doing exactly what it's designed to do: context that survives not just across sessions, but across models.

---

**The honest answer on which is better.**

Neither. They're different.

The question isn't "which model should I use?" The question is "which model should I use for this specific kind of task?" Getting that match right is what separates a productive multi-model workflow from an expensive way to get inconsistent results.

If I had to put it in a sentence: use Claude to figure out what to do and why. Use Codex to do it at scale without variation.

---

*Are you mixing models in your AI development workflow? What split are you running and what's driving those choices? I'd like to compare notes.*

**Next â€” Article 6: Shipping Real Software With AI Agents.**
Generating code is easy. Shipping software is hard. Here's the deploy discipline and definition of done that keeps four agents honest.

---

*I'm currently open to new opportunities â€” engineering leadership, AI architecture, or anywhere I can bring 30 years of hard-won experience to bear on something ambitious. Let's connect.*

\#AI \#Claude \#Codex \#SoftwareEngineering \#AgentOrchestration \#BuildingInPublic \#DeveloperProductivity \#OpenToWork

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: CURRENT.

- Classified as marketing/narrative: LinkedIn Article 5 of 8 on Claude vs Codex division of labor. Body content is evergreen (model-strengths narrative, launch flags, AGENTS.md coordination, the JAC uidUpdate root-cause anecdote) and contains no live build/platform/MR claims to correct; left prose untouched per marketing-doc policy.
- The dated review prefaces (2026-06-02 / 2026-06-03) cite deployed baseline `3.1.448+build.1198.64a2b1103`. These are timestamped historical review snapshots, not current-state assertions in the article body, so they were left intact as a record. For reference, live prod has since advanced to ~build 2048 (MR7 M7-73 /api/health DB probe); MR6 delivered 2026-06-22, MR7 is the active backlog. PracticeForceOne runs on Google Cloud Run + Cloud SQL (no Kubernetes), deployed via hermetic Cloud Build.
- No flags for the founder.
