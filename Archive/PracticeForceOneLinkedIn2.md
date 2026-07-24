# PracticeForceOne LinkedIn Series 2

Review date: 2026-06-05
Last updated: 2026-06-05

## Real Examples of How to Implement Real AIs as Working Agents

The first LinkedIn series explained the operating model: memory, lanes, model
fit, definition of done, startup sequence, and feedback loops.

This second series should explain how to implement that model in practice.

The theme: real agent AIs need more than prompts. They need a working application:
identity, memory, ownership, verification, handoffs, deployment discipline, and
clear human approval boundaries. PracticeForceOne becomes the example system
for showing how those parts fit together.

The audience is the same as Series 1: senior engineers, engineering leaders,
technical founders, and AI-curious builders who are tired of demo-level advice.
The tone should stay personal, concrete, and field-tested.


## Recommended Series Title

**Real Examples of How to Implement Real AIs as Working Agents**

Alternate titles:

- **Building With AI Agents: The How-To Examples**
- **AI Agent Workflows That Actually Ship**
- **From Agent Theory to Working Software**
- **The Practical Playbook for AI Agent Development**
- **How I Run AI Agents in a Real Codebase**

Recommended choice: **Real Examples of How to Implement Real AIs as Working Agents**

It moves the follow-up from "more examples" to an implementation guide. The
examples still matter, but the promise is stronger: here is how to make real
agent AIs work inside an actual application instead of a pile of disconnected
AI sessions.


## Series Positioning

Series 1 answered:

> What operating model makes AI agents useful for real software work

Series 2 should answer:

> How do you implement real agent AIs so they can work in a real application
> without creating chaos

Each article should include at least one real artifact:

- a startup prompt
- a memory file excerpt
- an `AGENTS.md` lane assignment
- a handoff note
- a deploy or health-check example
- a browser/UAT verification example
- a failure and correction story
- a small before/after workflow example

Avoid abstract advice unless it is immediately tied to an example.

## Review Feedback To Fold In

The strongest refinement from the Series 1 review is that agent coordination
should not depend on agents literally talking to each other. The better model is
shared durable artifacts:

```text
Human = architect / priority setter
AGENTS.md = shared command center
Claude Code / Agent1 = coordinating-orchestrating agent
Codex = bounded implementer / pattern executor
CI/CD = truth machine
Git = history and conflict control

Use this most directly in Article 2 and Article 9. Article 2 should frame
`AGENTS.md` as the shared command center. Article 9 should propose the next
upgrade layer:

- `WORK_QUEUE.md` with task IDs, owner, status, files touched, deploy build,
 and validation result
- file locks such as `/agent-locks/Agent1-coordination.lock`
- a required handoff template with lane, files changed, commands run,
 validation result, deploy result, known issues, and next slice
- hooks that block deploy when another lock exists, warn on edits outside the
 lane, and require a health check before handoff

Core message: this is not open-ended agent-to-agent collaboration. It is
boundary-setting and resource coordination. Improve the shared artifact system
until agents can start cold, know their lane, share scarce resources safely
such as deploy slots and CI/CD, prove their work, and hand off cleanly.

Current series model: Agent1 starts first as the Claude Code
coordinating/orchestrating agent. Claude gets that role because its ecosystem is
stronger for agent management itself: subagents, hooks, MCP integration,
long-form reasoning, workflow automation, shared context patterns, and manager
behavior across many moving parts. Codex remains the bounded execution agent for
implementation, validation, and repeatable pattern work.

## Format Constraint

Each LinkedIn article should be **under 3000 characters**.

That means each post needs one tight example, not three loose examples. The
working structure for each article:

1. Hook: 250-400 characters
2. Problem: 400-600 characters
3. PracticeForceOne example: 1000-1300 characters
4. Practical takeaway: 500-700 characters
5. Question / call to action: 150-250 characters

Avoid long code blocks. Use short excerpts only. The examples should prove the
point, not document every detail.

## Coordination Files Reference

These are the durable coordination surfaces used by the agents. They are not
all listed in `AGENTS.md`. `AGENTS.md` gives the startup contract and primary
wiki pages; `DocumentationIndex.md`, local root state files, and the wiki
inventory fill in the rest. The rule is: touch the narrowest relevant file
every iteration, and update broader state only when ownership, verification,
deploy state, or product direction changes.

| File | Purpose | Typical touch cadence/content |
| --- | --- | --- |
| App `AGENTS.md` | Local startup contract, agent lanes, collision warnings, current handoffs | Read every session. Update when an agent is reassigned, a lane changes, a conflict boundary changes, or a handoff affects future work. |
| App `SOUL.md`, `USER.md`, `IDENTITY.md` | Identity and user context | Read at startup as instructed. Update only when the user's durable preferences, identity model, or session identity rules change. |
| App `TOOLS.md`, `HEARTBEAT.md` | Tooling notes and proactive-session checklist | Read when the task depends on tooling or heartbeat behavior. Update when local tools, recurring checks, or operating conventions change. |
| App `memory/YYYY-MM-DD.md` | Raw daily continuity log | Append important session facts, commits, failures, decisions, and next steps during meaningful sessions. |
| App `MEMORY.md` | Curated long-term memory, only in direct human sessions when present | Update only for durable lessons or preferences worth carrying beyond daily logs. |
| App `CLAUDE.md` | Local build/JAC/validation/deploy rules used by Claude and Codex | Read before implementation, compile, deploy, or architectural work. Update when the canonical build/deploy/JAC rules change. |
| App `DocumentationIndex.md` | Map of active root docs and archives | Update when root docs are added, renamed, retired, or their purpose changes. |
| Wiki `PracticeForceOneAgentCoordination.md` | Shared command center across agents and repos | Read every session. Update after meaningful ownership, build, deploy, blocker, or cross-agent handoff changes. |
| App `CurrentTasksPlan.md` | Local near-term backlog and implementation evidence | Update when the current local task, verification, deploy blocker, or recently closed slice changes. |
| App `CurrentTestsPlan.md` | Test focus and current validation state | Update when test scope, gates, expected failures, or proof strategy changes. |
| App `AutoTesting.md` | Automation strategy and current verification snapshot | Update when new static/runtime/UAT guards are added, live proof changes, or verification ownership changes. |
| App `StatusPlan.md` | Short operational status and next CI/CD checkpoint | Update when active slice, blocker state, or next deployment checkpoint changes. |
| App `BUILD-STATUS.md` | Detailed build/deploy/runtime/browser proof ledger | Update after deploys, health checks, static proof, failed deploys, or material build metadata changes. |
| App `ISSUES.md` | Open and recently closed technical issues | Update when a defect is found, closed, reclassified, or needs durable follow-up. |
| App `UserBlockers.md` | External/local blockers and working defaults | Update when a blocker appears, clears, or changes the default operating model. |
| App `CICDSteps.md` | Canonical deploy contract and lock expectations | Update only when the one-command deploy process, preconditions, or post-deploy proof contract changes. |
| App `CodexSteps.md` | Codex launch/session setup for networked runtime checks | Update when Codex startup, network, approval/autonomy, or runtime-check launch instructions change. |
| App `PracticeForceOneScriptBuilder.md` | Local Script Builder design/state notes | Update for Script Builder runtime, compile, save/run/delete, diagnostics, and audit-event changes. |
| Wiki `PracticeForceOnePracticeEHRBuildPlan.md` | Product/build tracker and deployment truth narrative | Update when user-facing behavior, acceptance criteria, live build status, blockers, or next slices change. |
| Wiki `PracticeForceOneUXOverhaul.md` | UX principles, active UX roadmap, page/workflow design direction | Update when UI/workflow direction changes or a UX slice ships. Read before UI/menu/workflow edits. |
| Wiki `PracticeForceOneKanban.md` | Dashboard/Kanban product contract and backlog | Update for Kanban/workflow-command-center changes, lane semantics, and verification evidence. |
| Wiki `PracticeForceOneCalendar.md` | Calendar/provider scheduling deep-dive | Update for calendar/resource/provider scheduling decisions and shipped behavior. |
| Wiki `PracticeForceOnePracticeEHR*.md` family | EHR strategy, capabilities, codebase map, checklist, seed inventory, clinical depth, partner events | Read/update only when the slice touches the relevant EHR capability, seed, clinical, partner, or implementation-plan area. |
| Wiki `PracticeForceOneWorkflow*.md` and user-guide pages | Workflow and UAT coverage reference | Update when workflow coverage, user-facing guide content, or UAT proof changes. |
| Wiki `Home.md` | Wiki discoverability/index | Update when adding, renaming, or promoting wiki pages so the user can find them. |
| Wiki `PracticeForceOneLinkedIn*.md` | LinkedIn content artifacts and article planning | Update only for article work; these are not app coordination truth except this Series 2 planning hub. |
| App product/reference docs such as `Workflow.md`, `PracticeForceOneWorkflowInventory.md`, `FullPracticeForceOneFeatures.md`, `PracticeForceOneUATResults.md`, `HighRiskFixtureCatalog.md`, `COVERAGE-GAP-INVENTORY.md`, and `AI-COVERAGE-MATRIX.md` | Product, workflow, fixture, coverage, and AI capability inventories | Update when a shipped slice changes the documented product surface, test inventory, high-risk evidence, or AI capability coverage. |

Every iteration should normally record:

- agent and lane
- files touched
- commands run
- validation result
- commit/deploy/build if any
- blockers or known gaps
- next recommended slice

## Minimal AGENTS.md Starter

Use this as the smallest useful starting point for a new multi-agent project.
It should stay short. Put long-lived detail in the coordination file, task
plan, build status, and domain-specific docs.

~~~md
# AGENTS.md

This folder is home. Treat it as the working root for this project.

## Startup

Before doing work:

1. Read `SOUL.md` for agent identity.
2. Read `USER.md` for who you are helping.
3. Read `memory/YYYY-MM-DD.md` for today and yesterday if present.
4. Read this file.
5. Check `git status --short --branch`.

If `MEMORY.md` exists and this is a direct session with the human, read it.

## Repositories

- App repo: `<path-to-app-repo>`
- Wiki/docs repo: `<path-to-wiki-or-docs-repo>`

## Agent Identity

The user may assign you a name such as Agent1, Agent2, Agent3, or Agent4.

Use that name in commits, handoff notes, wiki updates, and coordination
comments.

## Coordination

Before editing shared files:

1. Pull/fetch the relevant repo.
2. Read the latest coordination notes.
3. Check whether another agent owns the same area.
4. If overlap is possible, write a short handoff note before editing.

Primary coordination file:

- `<ProjectAgentCoordination.md>`

## Work Rules

- Do not revert changes you did not make.
- Keep edits scoped to the assigned task.
- Prefer small commits.
- Run focused validation before committing.
- Push completed work unless told otherwise.
- Update docs/state files when behavior, ownership, deploy state, or validation
 changes.

## Handoff Format

```text
Agent:
Lane:
Files changed:
Commands run:
Validation result:
Commit:
Deploy/build:
Known issues:
Next recommended step:

## Current Lanes

- Agent1:
- Agent2:
- Agent3:
- Agent4:

Update this section when the user assigns or changes ownership.
~~~


## Proposed Article List

### Article 1: The Minimum Viable Agent - Identity, Lane, Memory, and Rules

Purpose: Define what makes an AI session an agent instead of a chat window.

Example artifacts:

- `SOUL.md`
- `USER.md`
- daily memory file
- `MEMORY.md`
- `AGENTS.md`
- the "you are Agent1" session instruction
- CLI launch from the working folder
- approval/autonomy flag selection

Core point:

A real agent needs identity, scope, memory, rules, and a way to report back.
Without those, it is just a capable model with no operating environment.

Possible hook:

> The first implementation step is not writing code. It is turning a model into
> an agent with identity, memory, and boundaries.

Call to action:

Ask readers what their agents read before touching code.

3000-character example plan:

- Use Agent1 as the concrete example.
- Show the startup instruction: "you are Agent1."
- Show the working directory:
 `C:\Users\ptm\OneDrive\Documents\GitHub\ArchitectsCompanion\jac2024\app\com\claimsprocessing`.
- Show the CLI launch shape: start Claude Code first from the repo/working
 folder with flags that do not stop for repeated permission prompts:
 `claude --dangerously-skip-permissions`. Start Codex execution lanes separately
 with `codex -- --ask-for-approval never`.
- Explain the safety model: autonomy is acceptable because it is bounded by
 folder, lane ownership, coordination files, deploy locks, git history, and
 CI/CD proof.
- Show the lane: Agent1 owns coordination, build-plan synchronization,
 ownership tables, deploy ordering, UX coordination docs, and handoffs.
- Show the result: Agent1 starts with enough state to coordinate work before
 touching files.

Short artifact excerpt:

```text
cd C:\...\claimsprocessing
codex -- --ask-for-approval never
claude --dangerously-skip-permissions

you are Agent1
Read AGENTS.md and PracticeForceOneAgentCoordination.md.
Check git status in app and wiki.

Takeaway:

An AI becomes an agent when it has identity, scope, memory, and boundaries.
Without those, it is just a chat session with tools.


### Article 2: The Agent Contract - Writing the Coordination File

Purpose: Show how lane ownership is written down and maintained.

Example artifacts:

- Agent1, Agent2, Agent3, Agent4 lane definitions
- coordination warning examples
- "do not touch these files" sections
- handoff rows

Core point:

Git branches protect commits. `AGENTS.md` protects intent.

Practical structure to show:

- active agents
- lane ownership
- current handoff
- coordination warnings
- known verification gaps
- next slice

Possible hook:

> The most important file in my multi-agent workflow is not code. It is the file
> that tells agents what not to touch.

Call to action:

Ask readers how they prevent AI agents from editing the same surface area.

3000-character example plan:

- Use the active PracticeForceOne lanes as the example.
- Show how the coordination file separates Agent1, Agent2, Agent3, and Agent4.
- Include one coordination warning: Agent1 and Agent2 should avoid Script
 Builder files while Agent3 owns the output fix.
- Explain that this is not bureaucracy. It prevents two agents from making
 incompatible edits to the same module.

Short artifact excerpt:

```text
Agent1: Coordination, ownership, deploy ordering.
Agent2: Kanban workflow command center.
Agent3: Script Builder output fix.
Agent4: LinkedIn series in the wiki only.

Takeaway:

Branches protect code history. The agent contract protects ownership and intent
before code is written.


### Article 3: Agent Memory - Making Work Survive the Session

Purpose: Show how to implement file-based memory so agents do not restart from
zero every time.

Example artifacts:

- daily memory file
- `MEMORY.md`
- "what happened today" notes
- "what matters long-term" notes

Core point:

Agent memory is not mystical. It is disciplined context management. Daily logs
capture raw continuity. Long-term memory captures durable decisions.

Possible hook:

> If your agent cannot remember yesterday, you do not have an agent. You have a
> recurring onboarding problem.

3000-character example plan:

- Use the May 22 and May 23 memory flow.
- Show that May 22 captured deployed builds, defects, and handoffs.
- Show that May 23 recorded Agent4's LinkedIn work: article order cleanup,
 Article 8 rewrite, and Series 2 planning.
- Explain daily memory vs curated memory without overexplaining the whole memory
 system.

Short artifact excerpt:

```text
2026-05-23
- Agent4 resumed the LinkedIn article lane.
- Article 8 changed to recap / where-do-we-go-from-here.
- Series 2 planning started.

Takeaway:

Memory is not magic. It is a durable work log that lets the next session start
from evidence instead of recollection.


### Article 4: A Real Handoff - How One Agent Leaves Work for Another

Purpose: Show a concrete handoff from the PracticeForceOne workflow.

Example artifacts:

- Script Builder handoff from Agent3
- Kanban-to-Calendar defect handoff from Agent1 to Agent2
- Agent4 LinkedIn handoff

Core point:

The handoff is where autonomy becomes continuity. Without it, the next agent
starts from stale context.

Recommended example:

Use the Kanban Schedule Patient defect:

- user reported "Patient not defined"
- Agent1 documented Calendar-side hardening
- Agent2 was assigned Kanban URL generation hardening
- product model correction followed: Patient Needs Schedule should be explicit
 scheduling requests, not every unscheduled patient

Possible hook:

> A good AI handoff does not say "fixed some stuff." It says what changed, what
> is still risky, and who owns the next move.

3000-character example plan:

- Use the Kanban -> Calendar "Patient not defined" defect.
- Keep it short: user saw bad Calendar context from Kanban.
- Agent1 documented Calendar-side sanitization and warning persistence.
- Agent2 owned Kanban URL generation hardening.
- Then the product model changed: Patient Needs Schedule should be explicit
 scheduling-request cards, not every patient without an appointment.

Short artifact excerpt:

```text
Defect: Schedule Patient opened Calendar with "Patient not defined."
Agent2: stop emitting undefined/null/blank patient context.
Agent1: harden Calendar-side URL sanitization and warnings.

Takeaway:

A handoff should identify the symptom, the owner, the file/module boundary, and
the next concrete action.


### Article 5: Definition of Done - A Build Number, a Health Check, and Evidence

Purpose: Turn the Series 1 "done" concept into a practical checklist.

Example artifacts:

- `BUILD_NUMBER`
- `/api/health`
- `.deploy\ci-deploy.lock`
- `bin\ci-deploy.ps1`
- `bin\compile-router.bat`
- deploy commit
- validation command output summary
- wiki handoff note

Core point:

If the agent cannot point to evidence, the work is not done.

Suggested checklist:

- code changed
- focused static checks passed
- app compiled when needed
- deploy lock checked
- active Cloud Builds checked
- JAC compile/router compile passed
- deployed when needed
- health check returned expected build
- browser/UAT verified when user-facing
- wiki/memory updated

Possible hook:

> "Looks right" is not a completion state.

3000-character example plan:

- Use a live build example from the project history.
- Good example: build `3.1.448+build.961.9d79ee40b` where Script Builder
 verification included normal output, timeout, and compile-error behavior.
- Show that the done record included build number, `/api/health`, endpoint run
 result, and wiki handoff.
- Add the CI/CD mechanics: `.deploy\ci-deploy.lock`, active Cloud Build check,
 canonical `bin\ci-deploy.ps1`, and JAC compile proof from
 `bin\compile-router.bat`.

Short artifact excerpt:

```text
Build: 3.1.448+build.961.9d79ee40b
Health: /api/health healthy
HelloBulder: status=success
Timeout test: status=timeout
Compile error: status=failed

Takeaway:

Done is not a feeling. Done is a chain of evidence that another agent or human
can verify later.


### Article 6: How to Scope Work for Codex

Purpose: Show how to write bounded implementation tasks for Codex.

Example artifacts:

- ownership statement
- file scope
- expected behavior
- verification commands
- "do not touch" warning

Core point:

Codex performs best when the task has sharp boundaries and verifiable output.

Example format:

```text
You own only these files:
- tests/ui/verify-kanban-static.mjs
- ui/public/kanban.js

Do not edit Calendar or Script Builder files.

Goal:
Add a static guard for the new lane labels.

Verification:
node --check ui/public/kanban.js
node tests/ui/verify-kanban-static.mjs

Possible hook:

> A vague AI task creates vague AI work. A bounded task creates an increment.

3000-character example plan:

- Use a bounded Kanban verification task.
- Show target files, forbidden files, expected behavior, and verification.
- Emphasize that Codex performs best when the slice is narrow and testable.
- Avoid publishing long prompts; show the shape.

Short artifact excerpt:

```text
Own:
- ui/public/kanban.js
- tests/ui/verify-kanban-static.mjs

Do not edit:
- Calendar files
- Script Builder files

Verify:
node --check ui/public/kanban.js
node tests/ui/verify-kanban-static.mjs

Takeaway:

Codex is not where I send ambiguity. Codex is where I send a bounded increment
with clear ownership and a proof command.


### Article 7: How to Use Claude for Product and Architecture Judgment

Purpose: Show the other half of model fit: Claude for reasoning, workflow, and
architecture.

Example artifacts:

- clinic workflow correction
- Patient Needs Schedule product correction
- JAC framework explanation
- LinkedIn article planning itself

Core point:

Use Claude when the problem is "what should this mean?" not just "change this
file."

Suggested example:

The clinic lane sequence:

- Patient Scheduled
- Patient Arrived / Checked In
- Ready for Rooming
- Rooming / Intake in Progress
- Ready for Provider
- Provider Encounter in Progress
- Ready to Sign
- Ready for Coding

Explain why this is product reasoning, not just label editing.

Possible hook:

> The hardest AI coding problems are often not coding problems. They are product
> model problems wearing code-shaped clothing.

3000-character example plan:

- Use the Patient Needs Schedule correction.
- Explain the technical interpretation: list every patient without an
 appointment.
- Explain why it was product-wrong: the lane becomes noise.
- Explain the better product model: explicit scheduling requests created by
 selecting/searching a patient.
- Tie this to Claude's strength: product reasoning before code changes.

Short artifact excerpt:

```text
Wrong model:
Every patient without a future appointment appears in Patient Needs Schedule.

Better model:
Only explicit scheduling requests appear there.

Takeaway:

Sometimes the AI's code can be correct and the product model can still be
wrong. That is where reasoning matters.


### Article 8: Browser UAT - Making Agents Prove the User Workflow

Purpose: Show why UI/browser verification matters after code compiles.

Example artifacts:

- UAT scenario names
- browser smoke example
- Calendar/Kanban workflow test
- "Patient not defined" defect story

Core point:

Static checks prove the code shape. Browser checks prove the workflow.

Suggested structure:

- What static checks catch
- What they miss
- Why seeded workflow days matter
- How browser UAT turns product behavior into repeatable evidence

Possible hook:

> The compiler cannot tell you that the workflow feels wrong.

3000-character example plan:

- Use the Kanban and Calendar workflow UAT examples.
- Static checks proved code shape, but browser/UAT caught workflow and routing
 issues.
- Mention examples: Schedule Patient route context, Calendar appointment form
 focus, visible warnings, Patient Arrived staying on Kanban.
- Keep it framed around one user path.

Short artifact excerpt:

```text
Kanban action:
Patient Needs Schedule -> Schedule Patient

Expected:
Calendar opens with patient context,
source=kanban,
action=schedule,
appointment form focused.

Takeaway:

Browser UAT turns "the code compiles" into "the workflow behaves the way the
user expects."


### Article 9: What I Would Automate Next

Purpose: Close the second series by pointing forward from examples to tooling.

Possible automation targets:

- structured handoff schema
- searchable memory index
- deploy lock visibility
- automatic wiki handoff generation from commits
- browser evidence bundles
- per-agent dashboards
- "ready to continue" startup summaries

Core point:

The future is not a single super-agent. It is better operating infrastructure
around specialized agents.

Possible hook:

> After running four agents on a real codebase, the next thing I want is not a
> bigger model. It is better instrumentation.

Call to action:

Ask readers what they would automate first in their own AI agent workflow.

3000-character example plan:

- Use the Series 2 work itself as the example.
- The page existed in Git but was not visible in the wiki until `Home.md` linked
 to it.
- That is a perfect automation target: after creating a wiki page, verify it is
 linked from Home or a sidebar.
- Add other targets: structured handoff rows, generated "ready to continue"
 startup summaries, build evidence bundles.

Short artifact excerpt:

```text
Created:
PracticeForceOneLinkedIn2.md

Missed:
Home.md did not link to it.

Automation:
Detect new wiki page without an index link.

Takeaway:

The next layer is not "more autonomy." It is better instrumentation around the
autonomy we already have.


## Optional Bonus Articles

These can become standalone posts if the second series needs more than eight
articles.

### Bonus: The Mistake File - How to Teach Future Agents What Went Wrong

Show how memory files can capture mistakes so future sessions do not repeat
them.

### Bonus: What Belongs in Memory vs Documentation

Clarify daily memory, long-term memory, wiki docs, and code comments.

### Bonus: The Deploy Lock - Why Agents Need Traffic Control

Explain why concurrent deploys are dangerous even when each agent is competent.

### Bonus: Screenshots as Agent Evidence

Show how screenshots and browser checks can become part of the verification
trail.


## Recommended Publishing Flow

1. Publish Series 1 Article 8 first.
2. Wait for comments asking for examples.
3. Publish the Series 2 announcement:
 "Here is how to implement real agent AIs in a working application."
4. Publish one how-to article per week.
5. Include one real artifact per post.
6. End each article with a practical question readers can answer from their own
 workflow.


## Series 2 Announcement Draft

In the first series, I explained the operating model I use to run multiple AI
agents against a real PracticeForceOne codebase.

The most common response I expect is:

> Show me what that actually looks like.

So that is the next series: **Real Examples of How to Implement Real AIs as
Working Agents.**

I am going to walk through concrete examples:

- what makes a model session into a real agent
- the `AGENTS.md` coordination file
- file-based memory
- real handoffs between agents
- definition-of-done checklists
- how I scope work for Codex
- how I use Claude for product and architecture judgment
- browser UAT and live verification
- what I would automate next

No theory without artifacts.

If the first series was the operating model, this one is the field guide.


## Notes for Agent4

- Keep this page as the planning hub for Series 2.
- Draft individual articles later as `PracticeForceOneLinkedIn-2-Article-N.md`
 if the user approves the proposed structure.
- Stay in the wiki lane. Do not edit app/router/UI files for this content work.
- Favor real examples from the workspace, but avoid exposing secrets, credentials,
 private personal details, or anything that would compromise the project.

---

## Review Epilog -- 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: CURRENT.

- Classified as marketing/content-planning (LinkedIn Series 2 article planning hub).
 Content is evergreen narrative/how-to about the multi-agent operating model; per
 the truth-pass rules, marketing prose is left intact and only hard factual errors
 would be corrected.
- Verified the referenced coordination surfaces still exist:
 ArchitectsCompanion.wiki/PracticeForceOneAgentCoordination.md and
 jac2024/app/com/claimsprocessing/bin/ci-deploy.ps1 are both present. The deploy
 artifacts cited in Article 5 (ci-deploy.ps1, .deploy/ci-deploy.lock,
 compile-router.bat, build 3.1.448+build.961.9d79ee40b) are framed as a historical
 example "from the project history," so they remain accurate as retrospective
 artifacts even though the canonical live path is now the hermetic Cloud Build
 pipeline (cloudbuild-deploy.yaml) and ci-deploy.ps1 is break-glass-only.
- No [[wikilinks]] present and no false platform claims (no Kubernetes/GKE);
 no body edits were warranted.
- Header "Review date / Last updated" fields (2026-06-05) left as-is: this pass did
 not re-verify every example artifact in the article plan, so the planning dates
 were not refreshed. Flag for the founder: if Article 5 should reflect the current
 hermetic Cloud Build / Cloud Run deploy story rather than the legacy PC-path
 example, that is a content decision for the article author.
