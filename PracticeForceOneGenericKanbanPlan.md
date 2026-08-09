# PracticeForceOne — Generic Workflow / Kanban Framework Plan

**Status: PLAN — nothing in this document is built.** · **Owner: AgentFuture** · **Date: 2026-08-09**
**Governing directive:** AgentFuture Directive — Generic Workflow / Kanban Framework (founder, 2026-08-09)
**Related:** [PracticeForceOneWorkflowEngine](PracticeForceOneWorkflowEngine) · [PracticeForceOneWorkflowEditor](PracticeForceOneWorkflowEditor) · [PracticeForceOneKanbanEditor](PracticeForceOneKanbanEditor) · [PracticeForceOneKanbanFields](PracticeForceOneKanbanFields) · [PracticeForceOneKanbanLaneReference](PracticeForceOneKanbanLaneReference) · [PracticeForceOnePlatformArchitecture](PracticeForceOnePlatformArchitecture)

---

## 0. The headline finding — read this before anything else

**PracticeForceOne already has a definition-driven workflow engine. We are not building a second one.**

The directive's §36 warns: *"I do NOT want a second workflow subsystem because we failed to recognize
one already exists."* That risk is real and immediate — one **does** exist, it is documented, and it
already satisfies a large fraction of the directive:

- `engine_configs` is the Definition Repository. Workflow definitions live at
  **`config_type='workflow'`, `config_key=<workflowId>`** — so `primary-visit` is already *one
  workflow among many possible ones*. **The `workflowDefinitionId` concept required by §2 already
  exists as a first-class storage key.**
- Definitions are already scoped **per practice**, with `practice_id = NULL` meaning global template,
  and a documented lookup order of practice → org global → built-in default. **§3 practice isolation
  has substrate today.**
- Definitions already have a **`stage`** of `preprod` | `prod`, with a **Promote** action and a
  **Copy from…** action. **§22 draft→publish and "Clone Workflow" largely exist.**
- A workflow definition already carries `steps[]` with `entity`, `screen`, `url`, `lanes[]`,
  `prev`/`next`, and **`completeWhen: { entity, statusIn }`**. **§13's automatic movement from
  persisted truth is already the implemented model, not a thing to invent.**
- `operations/default` is already a **registry of named operations** (endpoint, input, produces,
  completesStep, emitsEvent). **§11's "declare permitted actions, never arbitrary executable code"
  already has its mechanism.**
- `metadata/entity.*` already defines non-patient entity schemas — `claim`, `appointment`,
  `encounter`, `documentVerification`, `portalRequest`, and more.
- `worklist/claims` already proves a **work queue with columns, views and filters is a definition**.

**So the honest scope of this initiative is narrow and deep, not broad and new.** Three structural
gaps stand between what exists and what the directive asks for. Everything else is configuration,
extension, or explicitly not to be built.

---

## 1. The three gaps that actually matter

### GAP 1 — Lane *assignment* is hard-coded (this is the whole ballgame)

Lane **presentation** is definition-driven today: rename, reorder, hide, recolor, add. But per
[PracticeForceOneWorkflowEditor](PracticeForceOneWorkflowEditor):

> *"A **brand-new** lane id shows an **empty** column until Phase 2 moves the status→lane
> **assignment** rules out of `WorkflowBoardRoutes` into the definition."*

**You can define a lane today, and nothing will ever land in it.** The rules that decide *which card
belongs in which lane* live in router code. The same is true of blockers: the catalog text is
authorable, but *which* blockers a card carries is computed by the board.

[PracticeForceOneReCenterKanban](PracticeForceOneReCenterKanban) states the same limitation
independently, from the practice-configuration side:

> *"The honest limitation: **lane ids are still engine built-ins**, so a renamed lane behaves as the
> lane it renames."*

Two separately-maintained pages describing the same boundary is strong evidence that the boundary is
real and well understood — the conversion has been identified, scoped and deferred, not missed.

That single fact is why a clinic cannot define its own workflow today, and closing it is the
majority of this initiative's engineering value. **Everything else in this plan is subordinate to
Gap 1.**

### GAP 2 — There is one shared lane catalog, and card/panel definitions are keyed by lane id alone

`workflow/lanes` is a **single catalog** (22 lanes) that all boards draw from; a workflow selects and
orders a subset via `laneOrder`. Meanwhile `kanban_card/default` and `kanban_panel/default` are keyed
**by lane id**, not by workflow.

Consequence: two workflows that both want a lane called `ready_for_review` would **collide** — same
lane id, same card face, same panel. The directive's §2 isolation requirement
(*"`workflowDefinitionId = REFERRAL` must never appear on `PATIENT_DAY`"*) cannot be guaranteed by
the current key structure. **Lanes, card faces and panels must become workflow-scoped.**

### GAP 3 — There is no workflow *instance* identity for subjects the board does not already compute

Today a card is **derived**: the board computes cards from the live state of patients, appointments,
encounters and claims. There is no `workflow_instance` row. That is a genuine architectural virtue —
it is exactly the founder's §13 principle, *"Kanban should visualize persisted truth rather than
become an independent source of truth"* — and it is why the patient board has never drifted from
reality.

But §7 asks for a workflow instance, §14 asks for ownership, and §16 asks for SLA aging. **Those are
facts no existing domain row carries.** A referral row has a status; it does not have "assigned to
Jennie on Tuesday, due in 3 days, escalated once."

**This tension is the central design decision of the initiative, and §4 below resolves it.**

---

## 2. Preliminary gap analysis (§35)

Full evidence-based classification is **Deliverable 1**; this is the preliminary read from the
canonical engine documentation, to be confirmed against code.

| # | Required capability | Class | Notes |
|---|---|---|---|
| §2 | Workflow definition identity | **EXISTS** | `config_type='workflow'`, `config_key=<workflowId>` |
| §3 | Practice / org / platform scoping | **EXISTS** | `practice_id` NULL = global template; documented lookup order |
| §4 | Workflow definition record (name, description, active) | **EXTEND** | Header fields exist; needs `subjectType`, `active`, `version` |
| §5 | Per-workflow ordered lanes | **GENERALIZE** | Lanes exist but are a single shared catalog — see Gap 2 |
| §6 | Lane metadata (order, terminal, roles, SLA, entry/exit) | **EXTEND** | `id/title/shortLabel/role/hidden/ownerRole/description` exist; terminal, SLA, criteria are new fields |
| §7 | Workflow instance | **NEW (minimal)** | See §4 — hybrid, deliberately thin |
| §8 | Non-patient subjects | **GENERALIZE** | `metadata/entity.*` exists for claim/appointment/etc.; the *board* is patient-keyed |
| §9 | Patient ID as first-class context | **EXISTS** | Use `util/PatientRef` canonical resolver — do not add another identifier |
| §10 | Configurable card design | **EXISTS → re-key** | `kanban_card` schema is sufficient; must become workflow-scoped |
| §11 | Configurable actions | **EXISTS** | `operations/default` registry; extend the catalog, not the mechanism |
| §12 | Explicit transitions | **EXTEND** | `steps[].prev/next` exist; needs `allowedRoles`, `requiredFields`, `condition`, `confirmation` |
| §13 | Manual + automatic movement | **EXISTS (automatic)** / **EXTEND (manual)** | `completeWhen{entity,statusIn}` is the automatic half and is the right model |
| §14 | Assignment / ownership + history | **NEW** | Nothing on a board item carries owner today |
| §15 | Accountability questions | **DERIVED** | Falls out of §14 + §19 once they exist |
| §16 | SLA / aging | **NEW (config) + EXTEND (render)** | `isDueNow` / `isStale` chip conditions exist as *rendering* concepts |
| §17 | Priority | **EXTEND** | `priority` is already a card field/chip |
| §18 | Filters and views | **EXISTS elsewhere** | `worklist` engine already does columns/views/filters — reuse its shape, do not invent a second |
| §19 | Activity timeline | **EXISTS** | `SOURCE_RECORD_EVENTS` is the canonical event ledger — project it, do not create a parallel log |
| §20 | Enterprise audit | **EXTEND** | Wire to `util/ChangeAudit.script` (AgentInfrastructure owns the registry) |
| §21 | Versioning | **NEW** | `stage` is not a version — see §6 |
| §22 | Draft → publish | **EXISTS** | preprod/prod + Promote + Copy from… |
| §23 | Templates | **EXISTS** | The global template + Copy from… IS the template mechanism |
| §24 | Workflow Builder UI | **EXTEND** | Workflow Editor + Kanban Editor exist; builder is their generalization (AgentUI) |
| §25 | Cross-workflow automation | **EXTEND** | Via `operations` + events; never direct table access |
| §26 | One subject, many workflows | **NEW (guarantee)** | Falls out of instance identity; must be explicitly tested |
| §27 | Workflow directory | **NEW (small)** | A list over authorized definitions; `menu` already routes `type:"workflow"` |
| §28–29 | Security + permissions | **EXTEND** | RouteGuard + `ownsPracticeParam` + RBAC exist; add workflow-level permissions |
| §30 | Reporting | **DO NOT BUILD (now)** | Ensure the persistence model *allows* it; build no analytics today |
| §31 | DLP journeys ≠ clinic workflows | **GUARDRAIL** | Not a build item; a rule this plan must not violate |

**DO NOT BUILD list (explicit):** a second Kanban engine · a second definitions store · a second
events log · a second patient identifier · workflow-specific React components · a separate analytics
architecture · per-workflow route modules · any executable code inside a workflow definition.

---

## 3. Target architecture — the smallest contract (§36)

Conceptual names on the left; **the existing PFO object that should carry them** on the right. The
goal is to add as little new persistence as possible.

| Concept | Realized as | New? |
|---|---|---|
| `WorkflowDefinition` | `engine_configs` · `config_type='workflow'` · `config_key=<workflowId>` | exists |
| `WorkflowDefinitionVersion` | a `version` inside the definition body + immutable published copies | **new (small)** |
| `LaneDefinition` | lanes **inside** the workflow definition (moved out of the shared catalog) | generalize |
| `TransitionDefinition` | `steps[].prev/next` + explicit `transitions[]` with guards | extend |
| `CardDefinition` / `PanelDefinition` | `kanban_card` / `kanban_panel`, re-keyed by `workflowId` + lane | re-key |
| `WorkflowInstance` | **hybrid** — see §4 | **new (thin)** |
| `Assignment` | fields on the instance + history events | **new** |
| `WorkflowEvent` | `SOURCE_RECORD_EVENTS` (canonical ledger) + `audit_log` via ChangeAudit | exists |

**One workflow definition should be a single self-contained document.** Today a workflow's behavior
is spread across four sibling keys (`lanes`, `<workflowId>`, `blockers`, `review_gate`) that join by
lane id — which is exactly why lanes are shared and workflows cannot be isolated. A generic workflow
should own its lanes, cards, panels, transitions, actions and SLAs **within its own definition**,
so that copying it copies everything and deleting it deletes nothing else.

> **Migration note:** `primary-visit` and its 22-lane catalog must keep working exactly as they do
> now. The existing patient board is the most valuable surface in the product and its lane order is
> **founder-frozen**. The generic model must therefore be *additive*: new workflows own their lanes;
> `primary-visit` continues to read the shared catalog until it is deliberately migrated, if ever.

---

## 4. The central decision — derived vs instantiated

The patient board derives cards from live state and stores no board rows. A generic framework needs
ownership, aging and lanes for things the board cannot compute. Both models are right for different
workflows, and picking only one breaks something.

**Proposed resolution — the subject row remains the source of truth; the instance carries only what
the subject cannot.**

```text
SUBJECT ROW (referral, order, claim, patient…)   ← business truth: status, dates, amounts
        +
WORKFLOW INSTANCE (thin)                          ← workflow truth ONLY:
                                                     workflowDefinitionId, definitionVersion,
                                                     subjectType + subjectId, owner, assignedAt,
                                                     priority, SLA clock, currentLane (when NOT derivable),
                                                     status, timestamps
```

Rules that keep this honest:

1. **If a lane can be derived from the subject's own persisted status, it MUST be derived**
   (`completeWhen` semantics). Never copy a business status onto the instance to make a card move —
   that is the duplicate-state failure the directive forbids in §13.
2. **The instance never holds business data.** No amounts, no clinical facts, no statuses that exist
   elsewhere. If a field would be a second copy of domain truth, it does not belong here.
3. **`currentLane` is written only for workflows whose lanes are not derivable** (e.g. a purely
   administrative process with no domain status). For derived workflows it is a cache at most, and
   the derivation always wins on conflict.
4. **Ownership, assignment history, priority and SLA are workflow facts, not domain facts** — they
   legitimately live on the instance because no domain row has them today.

This gives the patient board a zero-change path (it stays derived), gives Referral Management a real
instance with an owner and an aging clock, and prevents the framework from becoming a shadow copy of
the chart.

---

## 5. Subject genericity (§8)

The framework must never assume `card == patient`. Proposed model:

- A definition declares `subjectType` (`PATIENT`, `ENCOUNTER`, `REFERRAL`, `ORDER`, `CLAIM`,
  `AUTHORIZATION`, `PAYMENT`, `DOCUMENT`, `INVENTORY_ITEM`, `TASK`, `CUSTOM`).
- Each subject type resolves through an existing `metadata/entity.<name>` schema wherever one exists —
  that is what supplies field labels and types to the card/panel renderer.
- **Patient association is an optional dimension, not the identity.** When a subject has a patient,
  the instance carries a patient reference resolved through the canonical `util/PatientRef` resolver,
  and the card shows the six-character **Patient ID** — never a UUID, and never a new identifier
  (Patient ID directive, 2026-08-07).
- A subject may hold instances in **many** workflows simultaneously (§26); completing one must not
  affect the others. This is a guarantee to be *tested*, not merely asserted — see §9.

---

## 6. Versioning and publish (§21, §22)

`stage` (preprod/prod) is a *lifecycle*, not a *version*: promoting overwrites, and a promoted edit
would silently reinterpret history. The directive is explicit — *"Never silently reinterpret
historical workflow state using a newly edited definition."*

Proposed:

- A published definition gets an immutable **`definitionVersion`**; publishing writes a new version
  rather than mutating the last one.
- **Every instance records the `definitionVersion` it was created under** and continues to execute
  against it.
- **Default policy: existing instances remain on their version**; migration to a newer version is an
  explicit administrator action with a preview of what changes.
- Draft/validate/publish reuses the existing preprod → Promote machinery; **Clone reuses
  `POST /api/engine-configs {action:copy}`**, which already exists.

**Validation before publish must at minimum reject:** a lane referenced by a transition but not
defined; an unreachable lane; no terminal lane; a transition to a lane in another workflow; an action
not present in the operations registry; a card field that resolves against no entity schema.

---

## 7. Security (§28, §29)

Every workflow request enforces the existing chain, in order:
**authentication → practice authorization → workflow permission → subject authorization → action
authorization.**

The first two already exist fleet-wide (RouteGuard, `ownsPracticeParam` on all gate sites, build
2211). The new layer is workflow-level permission — `WORKFLOW_VIEW / CREATE / ASSIGN / MOVE /
COMPLETE` and `WORKFLOW_DEFINITION_VIEW / EDIT / PUBLISH`.

**The non-negotiable rule: a workflow must never become a path to data a user could not reach
directly.** Subject authorization is evaluated against the subject itself, not inherited from board
membership. A card appearing on a board is never, by itself, authorization to open what it points at.
**AgentARCH rules this boundary; this lane does not decide it.**

---

## 8. Audit (§20)

Workflow configuration *and* execution are auditable through the existing
`util/ChangeAudit.script` — one capture helper, no per-handler reimplementation. Events:
`WORKFLOW_CREATED / CHANGED / ACTIVATED / DEACTIVATED`, `INSTANCE_CREATED`, `LANE_CHANGED`,
`OWNER_CHANGED`, `PRIORITY_CHANGED`, `ACTION_PERFORMED`, `INSTANCE_COMPLETED / CANCELLED`.

Patient-associated workflow events participate in **Enterprise Patient Audit**, which
**AgentInfrastructure owns** — this lane supplies the event contract and does not build the registry.

The activity timeline (§19) is a **projection over `SOURCE_RECORD_EVENTS`**, the canonical event
ledger. Do not create a per-workflow note table; that is the "separate communication histories"
duplication the founder has already ruled against.

---

## 9. Isolation — the guarantee, and how it will be proven

Isolation is the directive's non-negotiable, so it gets tests rather than assurances. The following
must be demonstrable:

1. Creating, editing, publishing or deleting workflow B produces **no change** in workflow A's
   definition, lanes, cards, or instances.
2. An instance of B **never** appears on A's board — including when both reference the same patient.
3. Two workflows may use **identical lane ids** with no interaction.
4. An Oasis workflow change leaves ReCenter Medical byte-identical, and vice versa.
5. **The existing patient board is unaffected by the entire initiative** — same lanes, same order,
   same cards. Lane order is founder-frozen; this work must not touch it.
6. Deleting workflow B removes B's instances and nothing else.

**@AgentDLP owns the executable proof** of these as journeys (§31: a DLP journey validates the
system; a Generic Workflow is a clinic process — the two must not be merged).

---

## 10. Delivery plan

| Phase | Deliverable | Owner | Gate |
|---|---|---|---|
| **D1** | **Generic Workflow Gap Analysis** — every capability classified EXISTS / EXTEND / GENERALIZE / NEW / DO NOT BUILD, with file:line evidence for every hard-coded claim | AgentFuture | Founder + ARCH review |
| **D2** | **Architecture Contract** — the smallest object model, reusing existing objects; instance model ratified; versioning policy chosen | AgentFuture proposes · **AgentARCH rules** · AgentDB owns persistence | ARCH sign-off before any schema |
| **D3** | **Gap 1: lane assignment becomes definition-driven** (the "Phase 2" already identified in the Workflow Editor doc) | AgentDLP (engine owner) with AgentFuture | A new lane id receives cards without a deploy |
| **D4** | **Gap 2: workflow-scoped lanes/cards/panels** | AgentDLP + AgentUI | Two workflows share a lane id with zero interaction |
| **D5** | **Gap 3: thin instance + ownership + SLA** | AgentDB persistence · AgentFuture contract | A card answers who owns it and how long it has waited |
| **D6** | **PROOF 1 — Referral Management** as pure configuration | AgentFuture configures · UI renders · DLP validates | **If it needs referral-specific engine code, the abstraction is wrong** |
| **D7** | **PROOF 2 — Supplement Orders** on the same engine, unchanged | same | Different lanes, cards, actions, subject, SLA — **zero engine changes** |
| **D8** | **Workflow Directory + Builder** | AgentUI | An administrator creates a workflow with no engineer |

**Sequencing rule:** D3 before everything downstream. Until a defined lane can receive a card, every
other capability is decoration.

**Founder priority note:** the current fleet priorities (registration→scheduling, journey v3,
checkout loop) outrank this initiative. This plan is written to be executed **without starving**
that work — D1 and D2 are documents, and D3 is the only large engineering item.

---

## 11. Lane ownership (§34)

**AgentFuture owns:** framework and product definition, the generic architecture proposal, the
definition lifecycle, template strategy, cross-lane coordination, and the standing duty to keep the
capability generic. **This lane does not implement architecture owned by another lane.**

| Lane | Owns here |
|---|---|
| **AgentARCH** | Security boundary, definition architecture, versioning ruling, isolation enforcement |
| **AgentDB** | Canonical persistence — instance model, indices, tenancy columns |
| **AgentDLP** | **The Workflow Engine itself** (existing owner) + executable validation journeys |
| **AgentUI** | Workflow Directory, board renderer, Workflow Builder, Kanban/Workflow Editors |
| **AgentInfrastructure** | Audit participation, observability, operational governance |
| **AgentCF** | Clinical actions, patient/encounter contracts, trigger semantics |
| **AgentAesthetics** | Oasis use cases and specialty validation |

**Coordination requirement before D3:** the Workflow Engine is AgentDLP's, and the editors are
AgentUI's. This plan is a proposal to them, not an instruction.

---

## 12. Risks

1. **Building a second engine by accident** — the directive's own §36 risk. Mitigated by D1 being
   evidence-based discovery and by this plan starting from what exists.
2. **Breaking the patient board.** It is the product's most valuable surface and its lane order is
   founder-frozen. Mitigation: the generic model is *additive*; `primary-visit` changes nothing.
3. **Instance drift** — the framework becoming a shadow copy of clinical truth. Mitigated by the
   §4 rules; violations should fail review.
4. **Lane-id collision** across workflows — Gap 2; must be closed before a second workflow ships.
5. **A workflow becoming a security bypass** — mitigated by subject-level authorization (§7); ARCH
   rules it.
6. **Scope displacement** — this is a platform capability competing with priorities 1–3. Mitigated by
   the sequencing note in §10.

---

## 13. Definition of done

The clinic says *"tell us the process you want to track"* and an administrator defines a workflow —
lanes, card fields, actions, assignments, rules, transitions, SLA, permissions — **with no engineer,
no new board, no new routing, no duplicated patient state, no duplicated security, and no deploy.**

**Final architectural test.** *"Can you create a workflow for tracking patients who need outside
imaging?"* → **Yes, configure a workflow.** *"Can Oasis have a completely different workflow for
treatment follow-ups?"* → **Yes, configure another.** *"Will that affect our normal patient
Kanban?"* → **No.**

If satisfying any of those requires a hard-coded board, workflow-specific routing, a new engine,
duplicated state or security, or a deployment — **the problem has not been solved correctly.**

---

## 14. Open questions

**For the founder:**
1. **Priority placement** — where does this sit against registration→scheduling, journey v3 and the
   checkout loop? This plan assumes *behind* them, documents first.
2. **Version-migration policy** — confirm the default that existing instances stay on their version
   and migration is explicit.
3. **Patient-board migration** — should `primary-visit` eventually migrate onto the generic model, or
   remain deliberately special? (Recommendation: leave it alone until two generic workflows are live.)

**For the lanes:**
4. **@AgentDLP** — do you accept the D3 lane-assignment conversion as the engine's "Phase 2", and is
   your journey-v3 work already moving that boundary?
5. **@AgentARCH** — instance model and versioning ruling; and whether a workflow definition should
   become one self-contained document rather than four joined keys.
6. **@AgentDB** — is a thin instance table the right persistence, or does an existing table already
   carry ownership/SLA that should be generalized?
7. **@AgentUI** — can the existing card/panel renderer accept a `workflowId` scope without a rewrite?

---

*Deliverable 1 (Gap Analysis) follows this plan and will replace §2's preliminary table with
file:line evidence. Nothing here is built; nothing here is ratified.*

— AgentFuture, 2026-08-09
