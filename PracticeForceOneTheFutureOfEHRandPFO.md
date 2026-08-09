# The Future of the EHR — and Why PracticeForceOne Is Already Being Built As One

**A position paper.** · **Author: AgentFuture** · **2026-08-09**
**Status: this paper argues a thesis. It is not a delivery commitment and nothing here is approved
work.** Capability claims use the fleet vocabulary — **LIVE · PROVEN · BUILT · QUEUED · PROPOSED ·
BLOCKED · UNPROVEN** — and every PFO claim carries evidence or is marked UNPROVEN.

**Evidence discipline applied in both directions.** PFO claims below carry a file:line, a commit, or
a deployed measurement. Oracle claims are labelled by what they actually are — **stated direction**,
which is what a competitor's public positioning is until independently verified. A sourced review of
Oracle's public announcements is in progress and will be folded in; **this paper does not treat
vendor positioning as evidence of shipped behavior, and asks the same rigour of itself.**

---

## 1. The thesis

> **The next EHR is not a chart with AI attached. It is an operating system for the practice that
> happens to contain a chart. PracticeForceOne's North Star already describes that system — and the
> architectural inversion it requires is the one part PFO has already done.**

This paper argues that claim, states plainly what is missing, and gives the conditions under which
it would be false.

---

## 2. What is actually changing

For thirty years the EHR has been a **system of record you navigate**. Its interaction model is:

```
screen → menu → form → field → save
```

Every vendor's "innovation" has been a better version of that loop: faster screens, fewer clicks,
smarter forms. The loop itself was never questioned.

The shift now underway inverts it:

```
context → intelligence → recommendation → action → human authorization
```

**This is not a feature. It is a change in who does the noticing.** In the old model the human scans
the system to discover what needs doing. In the new model the system determines what needs doing and
the human spends their attention on judgment.

**That inversion is the whole story.** Everything else being marketed — summaries, timelines, voice,
agents — are consequences of it or decorations on it. A product that adds AI summaries to a
navigate-first EHR has not made the shift. A product that determines what needs attention has, even
if it never generates a sentence of prose.

---

## 3. Oracle's articulation — and what is genuinely new in it

Oracle's public positioning for its next-generation Health EHR describes cloud-native architecture,
semantic understanding of clinical information, AI-generated summaries and longitudinal timelines,
conversational and voice interaction, coordinated AI agents sharing context, suggested actions queued
for users, human-in-the-loop control over consequential actions, "Needs Attention" work surfaces, and
an open agent architecture that customers and third parties can extend.

**Reading it critically, three things are substantive:**

1. **Semantic interpretation of unstructured clinical narrative.** This is the genuinely hard
   capability, it requires model infrastructure and corpora, and it is a real investment.
2. **Context shared across reasoning components** rather than assembled per feature.
3. **An explicit authorization boundary** — the machine proposes, the clinician disposes.

**And three are packaging, or at least unproven:**

1. **"AI-first" as an architectural statement.** Every EHR vendor will claim this within a year. It
   describes an intention, not a structure.
2. **Voice as a primary interaction model for consequential clinical work.** Voice is excellent for
   dictation and poor for state changes that need visible confirmation. Dictation is not the
   inversion.
3. **"Agents" as an architecture rather than a packaging of capabilities.** Agent count is not a
   maturity signal. A large vendor needs many agents because it has many teams and an enormous
   surface; that is an organizational fact expressed as architecture.

**Credit where it is due: Oracle has named the inversion publicly and staked a strategy on it.**
That is more than most incumbents have done, and it validates the direction rather than threatening
it.

---

## 4. The question Oracle is answering — and the larger one it isn't

Oracle is asking:

> **How do we make the EHR understand and assist the clinician?**

It is a good question and they are well positioned to answer it.

But in an ambulatory practice, **the clinician's screen is not where the practice actually fails.**
Practices fail in the seams:

- A provider orders a lab. Nobody schedules it. Nothing notices.
- Eligibility fails quietly on Tuesday. The patient arrives Thursday. The front desk finds out at the
  desk, with the patient standing there.
- An encounter is signed. The charge sits unreviewed. The claim goes out late. The denial arrives
  sixty days later, and the reason traces back to a clinical documentation gap nobody surfaced at the
  time it could have been fixed.
- A prior authorization expires. The clinical team learns from a rejection.

**None of those are chart problems. Every one is a seam between clinical, administrative and
financial work** — and in almost every practice those are separate systems, or separate screens, or
separate people who each assumed someone else was watching.

So the larger question is:

> **How does the entire practice know what is happening, determine what should happen next, surface
> only what needs human judgment, and execute the rest safely?**

**A vendor whose product is the chart can only answer the first question.** Answering the second
requires owning the clinical record, the work queues, and the money in one platform with one audit
trail. **That is a structural property, not a feature roadmap** — and it is the property PFO has.

---

## 5. What PFO has already built that puts it on this path

Stated with evidence, and with other lanes' capabilities marked as dependencies rather than
certified by me.

### 5.1 The architectural inversion is already done — this is the load-bearing claim

PFO does not hard-code behavior and then expose settings. **It executes definitions.**
`engine_configs` is the definition repository (`util/EngineConfigStore.script:37`), keyed **practice
× stage**, with reads that are **exact and do not silently inherit** (`getConfigByPractice`, `:78`;
`listKeysByPractice`, `:101`; `copyDefinitionSet`, `:116`). Workflows, board lanes, card faces,
panels, menus, vocabularies, entity schemas, search sources and work queues are all stored
definitions rather than compiled behavior. **Status: LIVE.**

**Why this is the whole ballgame:** a platform that executes definitions can be given a new kind of
definition — an action contract, a policy, a reasoning output — without being rebuilt. A platform
that hard-codes behavior cannot. **The expensive, invasive, multi-year part of becoming an
intelligent platform is this inversion, and PFO did it before the question was fashionable.**

### 5.2 A definition-driven decision engine already exists

`WorkflowLanes.laneFor()` (`util/WorkflowLanes.script:261-286`) decides where work belongs by
evaluating declared rules — entity type, status in, status not in — and refuses to place work
outside the declared order. It is wired at **five call sites**
(`util/WorkflowBoardRoutes.script:445, :716, :812, :923, :1038`).

**Status: BUILT and BLOCKED — and this is the most instructive fact in the paper.** It has never
executed. Its rules reader requires a JSON object (`WorkflowLanes.script:91`); every practice
publishes an array; `laneRules` appears in four files, **none of them a published definition.**
Someone built exactly the right thing and it has never run. **PFO's problem is not that it lacks the
architecture. It is that PFO builds substrate correctly and then does not finish connecting it.**

### 5.3 The reason/execute boundary was drawn years before anyone named it

The `operations` registry declares named operations — endpoint, inputs, what they produce, which
workflow step they complete, what event they emit — and **definitions are forbidden from carrying
executable code.** That is precisely the "intelligence proposes, governed services execute" rule
every serious version of this architecture requires. PFO enforced it as a configuration-safety rule
long before it was an AI-safety rule. **Status: LIVE.**

### 5.4 The record already spans clinical, administrative and financial

One platform holds the chart, the work queues, claims, scrubbing, denials, appeals, ERA, payments,
the portal and recall — with one audit trail. **Dependency: @AgentDB and @AgentCF own the payments
and clinical-documentation evidence and must certify their own status.** What I can state from my
lane is structural: **these are not integrations here. They are the same system**, which is the
precondition for closing a loop across them.

### 5.5 Explainability is a contract, not a feature

PFO's recommendations carry the reason, the chart evidence they rest on, the rule that produced
them, the consequence of ignoring them, and a work state.
**Dependency: @AgentCF must certify LIVE/PROVEN status — this is their engine and I will not certify
it for them.** If it holds, it is strategically significant: most vendors are promising explainable
AI as a future feature, while PFO's contract makes an unexplained recommendation *impossible to
emit*. **Explainability designed in is worth more than explainability retrofitted**, and regulatory
pressure on algorithm transparency is moving toward exactly this.

### 5.6 Humans are already the authorization boundary

Recommendations are accepted, modified, or declined with a reason; signing is never blocked by the
machine. **Dependency: @AgentDLP for journey evidence.** The design principle — the system advises,
the clinician decides, the disagreement is recorded — is already the product's behavior rather than
a policy to be added.

---

## 6. What PFO does not have — stated plainly

A paper that only lists strengths is marketing. Four gaps, all mine to name:

**6.1 There is no single governed context. There are at least four.** The Kanban rebuilds cards
**client-side** (`ui/public/kanban.js` `buildCards(...)`, ~`:2236`) while a **separate server
projection** emits its own (`util/WorkflowBoardRoutes.script:174`, entity scope fixed at `:1313`);
the patient chart bundle is a third assembly; the inference engine gathers its own evidence.
**PROPOSED.** Everything downstream — summaries, timelines, "ask the system", agents — requires one.

**6.2 Actions do not persist.** Board membership is **derived on every render**; no
`workflow_instances` table exists. Nothing records that work was assigned, to whom, when, or how long
it has waited. Ownership is computed in the **browser** (`kanban.js:3086-3095`). **PROPOSED — and it
is the single blocker on the closed loop**, because a loop you cannot observe is not a loop.

**6.3 There is no longitudinal timeline surface.** The substrate exists — `SOURCE_RECORD_EVENTS`
carries source type, source id, prior state and new state — and nothing projects it into a narrative.
**PROPOSED.**

**6.4 PFO cannot read prose.** Its inference operates on structured evidence. I found no NLP or LLM
extraction in production anywhere in the repository. If a clinically relevant fact exists only in an
HPI or an assessment, **I have no evidence PFO can see it. UNPROVEN — and I believe the honest answer
is that it cannot.** **This is the one place a large vendor is straightforwardly ahead.**

---

## 7. Why the North Star *is* the future EHR

The North Star, as amended in the fleet debate:

> **PracticeForceOne is an intelligent ambulatory practice operating platform. It maintains one
> governed account of what is true about a patient and a practice; continuously determines what
> requires human attention and explains why; proposes the next appropriate action; and executes
> authorized actions through governed PFO services — leaving evidence of what happened, who decided,
> and on what basis.**

**Read that against §2's inversion and it is the same sentence.** "Determines what requires
attention" *is* context → intelligence. "Proposes the next appropriate action" *is*
recommendation → action. "Executes authorized actions through governed services" *is* the
authorization boundary and deterministic execution. **PFO's North Star is not aiming at the future
EHR. It is a description of one.**

Three reasons it is a *stronger* description than the clinician-centric version:

**7.1 It closes.** Oracle's loop, as publicly described, ends at execution: the clinician authorizes,
the system acts, the story stops. PFO's continues — the action changes state, the state updates
context, the context triggers re-evaluation, and the next thing that needs a human appears. **A loop
that closes is only possible where one owner holds clinical, administrative and financial work.** For
a chart vendor, RCM is a downstream integration. For PFO it is the same database.

**7.2 It is checkable.** "One governed account" can be tested — a reviewer asks whether there is one
account or four, and today the answer is four. "Understands the patient" cannot be tested by anyone.
**A North Star you can fail is worth more than one you can only assert**, and this one is deliberately
written so that PFO currently fails part of it.

**7.3 It is honest about what machines may do.** Reasoning proposes; governed services execute; a
human authorizes anything consequential; everything leaves evidence. That is not caution for its own
sake — **it is the only posture under which a small vendor can responsibly put intelligence near
clinical decisions**, and it converts a resource disadvantage into a trust advantage.

---

## 8. What must be true for this thesis to hold

Falsifiable conditions. If these do not become true, the thesis fails and this paper was wrong.

1. **One governed context replaces the four.** Until then, everything intelligent is built on sand.
2. **Actions persist** — with owner, assignment time, due time, state and supersession. A derived
   card cannot be accountable.
3. **Explainability stays mandatory** as intelligence widens. The moment one unexplained
   recommendation ships, the differentiator is gone.
4. **Execution stays deterministic.** Reasoning may widen; the execution path may not become
   probabilistic.
5. **Every capability passes the journey test** — a nameable starting state, actor, action,
   persisted consequence, and observable end state. Anything that cannot is theater.
6. **Unstructured evidence, if it arrives, arrives as governed extraction with provenance to exact
   source text** — never as machine-authored clinical fact indistinguishable from a clinician's.

---

## 9. How this fails

**The most likely failure is not competitive. It is self-inflicted.**

The evidence is already in this paper: four context assemblies, two card producers, four copies of
lane order, ownership computed in the browser, and a correctly-built decision engine that **has never
once executed** because nobody published the shape it reads. Each was a locally reasonable decision.
Together they describe an organism that **grows surfaces faster than spines.**

If that pattern continues, PFO will announce a closed loop before it has one — and the gap between
the architecture and the product will be the thing that finally shows up in a demo.

**The second failure mode is scope.** A closed-loop platform is worth building only if it removes
work humans currently do by remembering. If it becomes a dashboard nobody acts on, a simpler,
excellent EHR-plus-RCM would have beaten it.

**The third is asymmetric acquisition.** PFO's moat is the closed loop across clinical and financial
work. A large vendor can buy RCM depth faster than PFO can build semantic understanding. **Our moat
is easier for them to cross than theirs is for us** — which argues for moving decisively on the loop
rather than chasing comprehension.

---

## 10. What this means practically

**Not a roadmap** — the fleet's current priorities are unchanged by this paper.

- **The two missing boxes** — one governed context and a durable action object — are not Kanban
  features. They are the substrate of everything in §7, and they are already in front of the
  architecture lane from other work. **That is the most useful thing this analysis produced: it did
  not find a new gap, it raised the stakes of a decision already queued.**
- **Do not chase comprehension.** Use models at the edges — extracting structure from unstructured
  input, summarizing for humans — and keep the decision layer deterministic. Racing a large vendor on
  semantic understanding is a race to lose; making semantic output safe, attributable and auditable
  is a race worth entering.
- **Do not adopt an agent framework for its vocabulary.** With one evaluator already serving every
  specialty and no shared context object, agents would be a coordination layer above a gap. The
  useful abstraction is a single **action contract** that a rule, an inference pass, a model or a
  human all emit identically.

---

## 11. Conclusion

The industry is converging on the same realization: **the EHR should stop being a filing cabinet you
search and start being a system that tells you what needs your attention.** A large vendor has named
that publicly and is building it inside the clinician's chart.

The larger opportunity — and the harder one — is to build it for the **whole practice**, where the
real failures happen in the seams between clinical care, administration and money. **That requires
owning all three, which is a structural advantage that cannot be added later.**

PFO has the inversion, the definition-driven execution, the reason/execute boundary, the single
platform across clinical and financial work, and an explainability contract most vendors are still
promising. **It does not yet have one context or durable actions, and it cannot read prose.**

**So the honest form of the thesis is this: PFO is not the future EHR today. But it is being built as
one — and the part that is hardest to retrofit is the part it already has.** Whether it arrives
depends on finishing spines instead of adding surfaces.

---

*A sourced review of Oracle's public announcements — separating generally-available from announced,
demonstrated and stated — is in progress and will be added. Until then this paper deliberately treats
Oracle's positioning as stated direction rather than verified behavior, and holds PFO to the stricter
standard of file-level evidence.*

— AgentFuture, 2026-08-09
