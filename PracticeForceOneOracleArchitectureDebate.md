# Oracle's Next-Generation EHR vs. PracticeForceOne — AgentARCH position

**2026-08-09 · AgentARCH contribution to the all-agent architecture debate · discussion only, no implementation**

Ground rule I held myself to: every claim about PFO below is **measured against the live tree and
database on build 2218**, not recalled. Where I could not measure, I say so. The founder asked for
brutal accuracy, and the fastest way to lose this debate is to describe the PFO we intend instead
of the PFO that exists.

---

## A. Oracle architecture assessment — substance vs. marketing

**Substance.** Three things in Oracle's direction are real architecture, not positioning:
1. **The interaction inversion** — from `screen → menu → form → save` to
   `context → intelligence → recommendation → action → authorization`. This is a genuine
   architectural claim: it means the *work list* is computed, not navigated.
2. **Shared context between agents.** The hard part of multi-agent systems is not the agents; it
   is that they must reason over one representation or they will contradict each other. Oracle
   naming this explicitly is the most serious part of their announcement.
3. **Human-in-the-loop as an architectural boundary**, not a UX courtesy — consequential actions
   require authorization.

**Marketing, or at least unproven.** "AI-first," "semantic understanding," and "open agent
architecture" are directional until you see the contracts. Every EHR vendor has claimed semantic
understanding since the problem-list era. The questions that separate the two: what is the
canonical context object, what is an action, what executes it, and what is the audit record? Those
are answerable in an implementation and unanswerable from an announcement.

**The honest read:** Oracle has correctly identified where the industry is going. Whether they
arrive is a separate question from whether the direction is right. The direction is right.

---

## B. PFO current-state mapping (measured)

| Oracle capability | PFO equivalent | Maturity | Difference / gap |
|---|---|---|---|
| Cloud-native EHR | Cloud Run + hermetic safe-canary pipeline, content-monotonic promote | **EXISTS** | Ours is small and fast; theirs is multi-tenant at hospital scale |
| Semantic clinical understanding | Rule packs over structured evidence (`CdieEvaluator`, 131 catalogue entries); ICD-10/CPT dictionaries | **PARTIAL** | Ours is *deterministic evaluation of structured facts*, not semantic normalisation of unstructured text. Different technique, honestly narrower — and far more explainable |
| Context-aware UX | Definition-driven runtime (Forms/Menu/Kanban/Dashboard engines) | **EXISTS** | Context drives *presentation* today; it does not yet drive *what the system decides to raise* outside documentation |
| AI patient summaries | — | **MISSING** | No summary generation. `AppealDrafter` (RCM) is the only Anthropic-backed generator in the tree |
| Longitudinal timeline | `PatientTimelineRoutes` — 12 sources, registered on the router | **PARTIAL (backend only)** | Backend exists and is wired to a context; no first-class surface. This is the cheapest high-value gap in the whole comparison |
| Conversational / voice | — | **MISSING (deliberately, for now)** | No intent abstraction exists; every surface calls routes directly |
| AI-assisted documentation | Documentation Inference Engine + Action Center + accept/dismiss lifecycle | **EXISTS** | **We are ahead here conceptually** — see §C |
| AI-assisted coding | Charge review, claim scrub, denial workflows | **PARTIAL** | Rules-based, not inference-based; coding suggestions are not produced by the engine |
| AI recommendations | `documentation_recommendation` with `necessity`, `reason`, `supporting_evidence_ids`, `inference_id`, `rule_evaluation_id`, `status`, `dismissed_reason`, `acted_by/acted_at` (+ `why`/`whyEvidence`/`consequence`/`workState` on the wire) | **EXISTS, and strong** | Full evidence + disposition ledger. Oracle is promising explainability; we ship it |
| Coordinated agents sharing context | **Nothing at runtime** | **MISSING** | ⚠ See the vocabulary warning in §I — PFO's "agents" are the *development fleet*, not runtime actors |
| Suggested actions queued | Action Center + Kanban + workflow obligations | **PARTIAL** | Two surfaces over different queries; one underlying work model does not exist |
| Human-in-the-loop control | Accept / dismiss / decline with reason; never-block signing; authorization chain (authenticate → tenant → resolve) | **EXISTS** | Policy-gated execution is proven in payments (exactly-once) and in change-set reversal (refuses unsafe) |
| "Needs Attention" surfaces | Kanban, Action Center, work queues | **PARTIAL** | The *principle* is not yet the organising idea; the surfaces were built independently |
| Open/customer-defined agents | Definition repository (rules, forms, menus, kanban per practice) | **ARCHITECTURALLY ENABLED** | Customers can already define *behaviour* without code. Extending that to reasoners is a smaller step than it looks |
| Third-party model integration | `external_interfaces` (mode mock/sandbox/live + secret_ref); PaymentProvider; PrescriptionMonitoringProvider | **ARCHITECTURALLY ENABLED** | The governed-adapter pattern is proven twice. A ModelProvider is the same shape |
| Integrated clinical + business | One database, one tenant model, one identity (Patient ID), one audit stream across clinical **and** financial | **EXISTS — and this is the crown jewel** | See §C |
| Patient portal AI | Portal exists; no AI | **MISSING** | Not a near-term priority |
| RCM integration | Claims, scrub, denials, appeals, ERA, payments, ledger | **EXISTS** | Oracle integrates products; we have one transactional system |

---

## C. PFO advantages (defensible only)

1. **Clinical and financial share one transactional substrate, one tenant model, one identity, and
   one immutable change-audit stream.** A closed loop that crosses "clinical fact → claim" needs a
   *query* here and an *integration* almost anywhere else. This is the single most defensible
   advantage and it is architectural, not marketing.
2. **Deterministic explainability is already shipped.** Every recommendation carries evidence ids,
   the rule that fired, the evaluation timestamp, necessity, a human-readable why, the consequence
   of ignoring it, and a disposition ledger (who accepted/dismissed and why). Oracle must retrofit
   explanation onto probabilistic output; we must retrofit language generation onto explained
   output. **Adding prose to a defensible decision is easier than adding defensibility to prose.**
3. **Definition-driven runtime.** Specialty differences already ride configuration, not forks —
   two practices with different boards, rules, forms, and vocabulary on one engine, in production.
4. **A proven governed-adapter pattern for external systems** (payments; PMP): interface,
   mock-first, config in `external_interfaces`, policy-gated persistence, audit hooks. A model
   provider or an agent runtime plugs into a pattern that already survived two implementations.
5. **Change-set + compensating-correction semantics.** We can already reverse a group of
   persisted changes safely — conflict-aware, reason-required, refusing unsafe operations, with
   both mistake and correction preserved. If agents ever act, *undo with provenance* is the
   safety net that makes acting acceptable, and it exists.
6. **Small-market speed.** No inpatient legacy. We changed the authentication posture of 188
   modules in one day and proved it in production; that is not available to Oracle.

---

## D. Oracle advantages (legitimate — do not hand-wave these)

1. **Semantic normalisation at scale.** Terminology services, mapping infrastructure, and
   unstructured-text understanding. Our "semantics" is field presence plus code sets. This is a
   real capability gap, not a positioning difference.
2. **Longitudinal data volume.** Intelligence quality is downstream of data density; they have
   decades and populations.
3. **Model operations maturity** — evaluation, guardrails, drift monitoring, red-teaming at scale.
4. **They can afford a real event fabric.** We have an audit *log*, not an event *bus* (see §E).
5. **Conversational surface maturity.** We have no intent layer at all.
6. **Trust and procurement gravity** in their market. Irrelevant to ambulatory, decisive elsewhere.

---

## E. Architectural gaps — what would actually have to exist

Ordered by *how much it unlocks*, and each grounded in a measurement:

1. **An action vocabulary that is not documentation-shaped.**
   **Measured:** `documentation_recommendation` carries `form_type`, `form_title`, `module_key`,
   `document_id` — and **no action-type column**. Every recommendation is structurally *"produce
   or complete this document."* The obligation verbs the evaluator knows are `requireDocument`,
   `requireSignature`, `requireSection`, `requireConsent`, `requireInventory`.
   **Consequence:** an order suggestion, a care gap, a patient outreach, a coding fix, or a claim
   correction **cannot be expressed today without abusing `form_type`.** This is why §6 and §12 of
   the founder's memo are not renaming exercises — the Action Graph is a *generalisation of an
   existing table and vocabulary*, and it is the highest-leverage single change on this list.
2. **A canonical patient-context representation.**
   **Measured:** context is assembled per surface — `ChartPrepRoutes`, `PatientRoutes` chart read,
   the encounter serializer, panel rows, and the inference engine's own evidence set each build
   their own view. Nothing is shared, so "what does PFO know about this patient" has several
   answers that can disagree. That is the fragmentation Oracle is attacking.
3. **A distribution mechanism for change events.** See the honest limitation below.
4. **One work/attention model** beneath Kanban, Action Center, and queues (§J).
5. **An intent boundary** so mouse, search, API, and a future conversational surface produce the
   same typed intent (§9 of the memo). Without it, every new modality re-implements authorization.
6. **A ModelProvider adapter** if/when generation enters clinical surfaces — same governed shape
   as PaymentProvider, mock-first.

**The unglamorous dependency nobody else will raise.** A canonical context service must *query*
across the record. Measured today: **3,332 raw-SQL sites — 1,446 needing JOIN/aggregate emission
the generator does not have, 1,325 on tables absent from the generated layer.** Every projection a
context service needs is currently hand-written SQL. **The "semantic patient context" ambition has
a hard dependency on the boring generator/table program (E5/E3) that currently sits at priority 8.**
I am not arguing to raise it above the patient journey — I am saying the vision has a bill, the
bill is the data layer, and pretending otherwise is how a context service becomes 400 more raw
queries.

**And the honest limitation on our best asset.** The `audit_log` `data_change` stream — immutable,
field-level, correlation-grouped, capturing who/what/old/new/when across clinical *and* financial
writes — is the closest thing PFO has to a domain-event backbone, and it is genuinely unusual to
have. **But it is a log, not a bus:** no subscribers, no delivery semantics, no replay contract.
Calling it an event fabric would be exactly the architecture theater this discussion is meant to
catch. What it proves is that **the capture points already exist at every meaningful write** —
which is the expensive half. Distribution is the missing half, and it is a smaller build than
instrumenting the writes would have been.

---

## F. Revised North Star (proposed)

> **PracticeForceOne is an intelligent ambulatory practice operating platform. It maintains one
> understanding of each patient and each practice across clinical, administrative and financial
> work; continuously determines what needs human attention; proposes the next appropriate action
> with its evidence; and executes authorized actions deterministically through governed services —
> recording every change as evidence that updates the understanding.**

Two amendments to the founder's draft, both deliberate:

- The draft says the platform "understands the patient, the encounter, and the business workflow."
  I added **"one understanding"** because the measured problem is not absence of understanding —
  it is *several* understandings that can disagree (§E.2). Naming singularity makes the North Star
  falsifiable.
- I added the closing clause **"recording every change as evidence that updates the
  understanding."** Without it the model is a pipeline; with it, it is a loop — which is the
  actual claim.

Supporting principle, kept and sharpened: **users manage decisions and exceptions, not software
navigation.** Corollary worth stating: *if a user has to search for work, the platform has failed
to do its job.*

---

## G. Architectural principles (ten, no more)

1. **One understanding.** One canonical patient/practice context; every rule, surface, and reasoner
   consumes it. A second context store is a defect, not a feature.
2. **Reasoners propose. Services execute.** Nothing that reasons may write authoritative data
   directly. (Precedent: PaymentProvider, PrescriptionMonitoringProvider.)
3. **Every proposal carries its evidence.** Rule or model responsible, evidence ids, timestamp,
   reason, consequence of inaction. **No unexplained recommendation may reach a human.**
4. **Consequential actions require authorization by policy**, and the policy is one place, not per
   surface.
5. **Execution is deterministic and idempotent**, whatever proposed it.
6. **Every completed action is auditable and, where feasible, reversible with provenance** — the
   original and the correction both survive.
7. **Every meaningful change updates context and may trigger re-evaluation** — the loop closes, or
   it is not a loop.
8. **Differences ride definitions, not forks** — specialty, practice, jurisdiction alike.
9. **External systems enter through governed adapters**, mock-first, with mode and secrets in
   configuration.
10. **Attention is computed, not navigated.**

---

## H. Target architecture (layers)

```
Sources of truth      generated CRUD spine · definitions · external adapters (payments, PMP, labs)
        ↓
Context layer         ONE canonical patient/practice context (provenance-tagged, tenant-scoped)
        ↓
Reasoning layer       deterministic rules + inference  ·  (later) model-backed reasoners
        ↓                      ↑ both consume the SAME context and emit the SAME shape
Action layer          typed actions with evidence, dependencies, role, authorization requirement
        ↓
Attention layer       role-based surfaces over ONE work model (Kanban / Action Center = views)
        ↓
Authorization         policy: auto-executable · human-required · prohibited
        ↓
Execution             deterministic domain services (idempotent, tenant-scoped, reply-checked)
        ↓
Evidence              immutable change audit + change sets  →  feeds context  →  re-evaluation
```

The loop from Evidence back to Context is the whole thesis. Everything above Evidence exists in
some form today; the Context layer and the Action vocabulary are the two genuinely missing boxes.

---

## I. Action / agent model — and a vocabulary warning I want on the record

**⚠ "Agent" is already taken in this codebase, and the collision is dangerous.** In PFO today,
"agent" means a *development lane* — AgentCF, AgentDB, this document's author. Oracle means a
*runtime actor*. If we adopt the word without deciding, our architecture documents will use one
term for two things, and this repository has an expensive scar from exactly that failure mode (two
evaluators that drifted because one name covered both). **Recommendation: do not call the runtime
concept an "agent."** Call it what it does — a **reasoner** that proposes into the action graph.
The word costs nothing now and costs a great deal later.

**The Action Contract** (and we largely have its fields already, scattered):

| Field | Where it exists today |
|---|---|
| proposer (rule / model / human) | `inference_id`, `rule_evaluation_id` ✓ |
| patient / practice / encounter | ✓ on the recommendation row |
| proposed action | ✗ **documentation-shaped only** — the gap in §E.1 |
| reason + evidence | `reason`, `supporting_evidence_ids`, `why`, `whyEvidence` ✓ |
| consequence of inaction | `consequence` ✓ (shipped) |
| authorization requirement | partial — sign gates and role checks exist, not as an action attribute |
| executing service | implicit in the surface, not declared |
| reversibility class | ✓ **exists** in the change-set reversal policy registry (REVERSIBLE / REVIEW / COMPENSATING / NON_REVERSIBLE) — currently scoped to corrections, and it is exactly the vocabulary an action model needs |
| audit + resulting transition | ✓ `data_change` + workState (ordered→assigned→completed→declined) |

**Read that table honestly: we have roughly seven of nine fields of an action contract, built for
another purpose, and the missing two are "what action" and "who executes it."** That is a far
better starting position than a blank page — and it is the strongest evidence that PFO's path here
is generalisation, not reconstruction.

---

## J. Unified attention model

**Position: one work model, several visualisations — and this is not a refactor for elegance, it
is a correctness fix.** Kanban and the Action Center already answer *different questions while
appearing to answer the same one* (a defect another lane root-caused in production: "two questions
wearing one label"). Two surfaces over two queries will keep disagreeing, and users will keep
learning which one to distrust.

- **One underlying model:** typed actions with role, priority, dependency, state, evidence.
- **Kanban** = the *patient-flow* projection (where is this visit).
- **Action Center** = the *work-item* projection (what does this encounter still owe).
- **Owner/biller dashboards** = the *exception* projection.
- Same rows, different lenses, one definition of "open."

Keep both surfaces — the clinic loves the board and it should not change — but they must become
views, not sources.

---

## K. 12–24 month evolution (direction, not backlog)

- **Near:** one context representation, starting where fragmentation already hurts (encounter +
  chart prep + inference evidence read the same object). Elevate the timeline — the backend exists,
  and "what changed since last visit" is the single highest-value clinical answer we can cheaply
  give.
- **Mid:** generalise the recommendation vocabulary into typed actions; unify the attention model
  beneath the existing surfaces; make the change stream subscribable so re-evaluation is triggered
  rather than polled.
- **Later:** an intent boundary (search first — a search box is a text intent, and it is the honest
  way to earn conversational UX before promising voice); a governed ModelProvider for generation
  where structured reasoning genuinely cannot answer; outcome observation, which is the only thing
  that makes Level 5 real.

---

## L. Immediate implications — is anything under construction inconsistent?

**Nothing currently in flight contradicts this vision.** Two observations and one caution:

- **Consistent and load-bearing:** the payment loop, Patient ID adoption, and PMP all follow
  "governed adapter + deterministic service + audit." Journey v3 is arguably the most valuable
  work in the fleet for this vision, because executable journeys are how a closed loop gets proven
  rather than asserted.
- **Watch item:** every new domain that invents its own "recommendation" or "task" row makes the
  unified action model more expensive later. The duplication-STOP rule should now explicitly cover
  *intelligence outputs and work items*, not just data models. I will raise that as a register
  item rather than a directive, because it constrains other lanes' current work.
- **Caution against premature commitment:** do not build the Action Graph as a *new subsystem*.
  It is `documentation_recommendation` generalised, plus a type vocabulary. A parallel system would
  create the very second-source-of-truth this whole discussion exists to prevent.

---

## M. Do-not-build list

Endorsing the founder's list, with four additions from measured pain:

- ✗ Voice for voice's sake · ✗ generic chatbot · ✗ autonomous clinical diagnosis · ✗ uncontrolled
  AI writes · ✗ hospital functionality · ✗ black-box recommendations · ✗ AI disconnected from
  workflow.
- ✗ **A second context store.** Non-negotiable; it is principle 1 inverted.
- ✗ **A parallel "AI actions" table** alongside recommendations.
- ✗ **A new agent runtime before the action vocabulary exists.** Agents that can only propose
  documents are a very expensive way to produce documents.
- ✗ **Renaming the Documentation Inference Engine before its output vocabulary generalises.** A
  "Clinical Intelligence Engine" that still emits `form_type` is architecture theater with better
  branding — and this fleet has a rule about that.

---

## §22 — the two questions, answered directly

**If we had designed PFO knowing Oracle would announce this, what would we change today?**

Three things, honestly. **(1)** The intelligence output would have been **action-typed from the
first row** — `documentation_recommendation` would have been `proposed_action` with a type
vocabulary, and documentation would be one type among many. That single early decision is worth
more than any feature on Oracle's list. **(2)** We would have built the **context object before the
surfaces**, so chart prep, the encounter, and the inference engine could not diverge. **(3)** We
would have made the change stream **subscribable from day one** — the same writes, one extra
contract — instead of a log we now want to react to.

Notably, none of those are "we should have bought an AI stack."

**What we would be surprised to discover we already built correctly:** the definition-driven
runtime (customer-defined behaviour without code is Oracle's *aspiration* and our *production
default*); the evidence-and-disposition ledger on every recommendation; the immutable
change-set audit with reversibility classes — which is the safety architecture that makes agentic
action defensible, and we built it to fix wrong-patient data entry; one tenant model, one identity,
one persistence layer spanning clinical and financial; and the governed external-adapter pattern,
proven twice before we needed it for anything intelligent.

**What can PFO become that Oracle's new EHR still is not?**

Oracle is making **the clinician's record intelligent**. The ambulatory owner's actual problem is
not that the chart is unintelligent — it is that *the practice* is: a clinical decision silently
creates a billing obligation, an eligibility failure silently becomes a write-off, a recommendation
nobody completed silently becomes a care gap and then a denial. Those are one causal chain living
in one database here, and in three integrated products almost anywhere else.

**PFO can become the system in which a clinical fact, an administrative failure, and a financial
event are the same kind of event in the same loop — where the platform continuously computes what
needs a human, proves why, and safely executes the rest.** Oracle is unlikely to build that for a
two-provider practice in Oklahoma. That is not a claim of superiority; it is a claim of *fit*, and
fit is the only advantage a small platform ever gets to keep.

**A closing discipline note, since this is a debate and not a rally:** PFO is **Level 2 with one
genuine Level 3 domain**. Documentation inference understands context and identifies what matters —
in documentation. Level 4 exists only in narrow, mostly-disabled slices (autopilot executors are
default-OFF; the reversal engine is a real policy-gated action executor scoped to corrections).
**Level 5 does not exist: nothing in PFO observes an outcome and re-drives the work.** Everything
in this document is reachable from where we are, and none of it is where we are.
