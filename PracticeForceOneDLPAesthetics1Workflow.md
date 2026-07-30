# PracticeForceOne — DLPAesthetics1 Workflow (Inference Proof for a Demanding Specialty)

**Owner:** AgentAesthetics · **Created:** 2026-07-29 · **Harness:** `bin/dlp-aesthetics-1.mjs`
**Status:** implemented and deployed — **PASS 49 · FAIL 1 · BLOCKED 4 · UNSUPPORTED 0**,
**25 of 25** live aesthetics rules asserted on, build **2065**.
The one FAIL is real and deliberately not softened — see [§4a](#4a-recommendation-quality--the-five-properties).

Founder, 2026-07-29: *"build a DLP that can be fully executed and that the system can support."*

This page is the workflow: what DLPAesthetics1 proves, how to run it, how to read a result, what it
deliberately refuses to claim, and the two production defects it caught on its first full run.

Companions: [DLP5 walkthrough](PracticeForceOneDLP5Walkthrough) is the operator day-in-the-life for
the AI capabilities; this is the **inference proof** for the aesthetics specialty. Architecture:
[Aesthetic Documentation](PracticeForceOneAestheticDocumentation) · rule substrate:
[Duplication Register](PracticeForceOneDuplicationRegister) (DR-1, DR-9).

---

## 1. What this proves, and why the obvious test proves nothing

Showing that the engine emits aesthetics recommendations proves nothing. **A hardcoded list emits
too.** The claim worth proving is that the engine **discriminates** — that each conclusion is a
function of a specific clinical fact, and that removing that fact removes exactly the conclusions
which depended on it and nothing else.

So DLPAesthetics1 is a **controlled experiment**, not a demo. Every case holds the encounter constant
and varies one clinical fact. Most cases come in pairs — the fact present, then the fact absent — and
every expectation is stated in **both** directions: what must appear, and what must **not**.

**Twelve of the 40 cases are controls that assert the engine stays silent**, and 13 carry an explicit "must not appear" assertion. That is not padding. A
recommendation panel that over-fires teaches clinicians to dismiss it wholesale, at which point the
real warnings are lost too. A case that produces an unwanted recommendation fails exactly as loudly
as one that misses a required recommendation.

### The bigger claim: no specialty engine exists

Aesthetics is the hardest specialty PracticeForceOne has attempted — standing-order authorisation,
lot traceability, photo consent tiers, device parameters, supervision co-signature, vascular-occlusion
protocols. If any specialty were going to need its own engine, it is this one. It does not have one.

| Shared component | What aesthetics uses |
|---|---|
| Evaluator | `CdieEvaluator`, via `/api/documentation/inference` — the same one every specialty uses |
| Rule namespace | `engine-config cdie_rule` — one namespace, no aesthetics namespace |
| Evidence vocabulary | `engine-config evidence_schema` — one vocabulary |
| Recommendation lifecycle | the canonical one |

**No aesthetics evaluator. No aesthetics endpoint. No aesthetics evidence reader. No aesthetics
persistence.** That is the point of the exercise, and the harness is the evidence for it.

---

## 2. How to run it

```bash
node bin/dlp-aesthetics-1.mjs                      # against the deployed staging service
node bin/dlp-aesthetics-1.mjs https://your-host    # against any other build
```

No setup steps. Nothing to seed. Three exit codes, and they mean different things:

| Exit | Meaning |
|---|---|
| **0** | Ran, and no case failed |
| **1** | Ran, and a rule behaved wrongly |
| **2** | **Refused to run** — a precondition was not met, so nothing was tested |

### What a run leaves behind

Two artifacts in `bin/dlp-aesthetics-results/`, both regenerable and both `.gitignore`d:

| File | Contents |
|---|---|
| `dlp-aesthetics-1-*.log` | The narrative — preflight, each case, **the documentation the engine inferred**, and every assertion |
| `dlp-aesthetics-1-payloads-*.json` | **46 verbatim inference results** across 42 cases: full request, full response, `firedRules`, `recommendations`, the assembled evidence bundle, and counts |

The log renders each case's result the way a provider's list would read:

```
engine inferred: 17 recommendations (15 actionable) from 99 rules evaluated
  - Product Lot Record            requireInventory   [ENCOUNTER]  <- AES-LOT-TRACEABILITY
      why: Every injectable is traceable to a lot
      on : {"service.category":"INJECTABLE","lot.recorded":false}
      do : POST /api/aesthetic-treatments  -> completes on inventory.lot_recorded
  - Signature blocked: treatment  blockSign          [ENCOUNTER]  <- AES-LOT-TRACEABILITY
      why: Lot number is required: a recall must be answerable from the record.
```

**The assertions are the checks; the payloads are the result being checked.** Without them a reader
takes every PASS on trust, which is the opposite of a proof — and it is how the endpoint defect in
§4a became visible at all.

### Preflight — the background it checks for you

The harness depends on state it does not own, so it verifies each piece and **names** it before
testing anything:

```
preflight
  ok    evidence_schema published — 39 fields declared
  ok    aesthetics rules published — 99 rule definitions live, 25 aesthetics
  ok    rule conditions intact — no empty-field conditions
  ok    encounter available — 6e4a5b87-…
```

This exists because every one of those failure modes accuses the wrong lane:

| If this is missing | What you would have seen before |
|---|---|
| The rule pack | All 40 cases **FAIL**, blaming the rules, when nothing was published at all |
| The evidence schema | Overrides silently do nothing, so everything reports **UNSUPPORTED** |
| An encounter | A bare fatal error — and a restage wipes encounters routinely |
| Intact conditions | Rules silently never fire; invisible from the files (see §7.1) |

**A harness whose red output accuses the wrong lane is worse than one that refuses to start.** On a
failed precondition it exits **2** and prints the command that fixes it, rather than producing 40
misleading failures. A missing encounter is **self-provisioned** — needing a human to seed state
before a proof can run is how proofs stop being run.

The condition check runs every time because that corruption hit all 74 rules at once on 2026-07-29,
is invisible from the source files, and makes a rule silently never fire. It is cheap, so it is
unconditional. Negative-tested in both directions: corrupt one live rule → refuses with exit 2;
restore → exit 0.

**It cannot contaminate a chart.** The harness uses the engine's **GET preview** mode, which
evaluates supplied evidence without persisting. It picks up an existing encounter purely as a
container; every clinical fact under test is supplied as a preview override, so cases cannot
contaminate each other or the patient.

---

## 3. How to read a result

Four states, and the distinction between them is the whole value of the harness.

| State | Meaning | Whose problem |
|---|---|---|
| **PASS** | The rule behaved as the clinical intent requires | — |
| **FAIL** | The rule is live and behaved wrongly | AgentAesthetics (rule author) |
| **BLOCKED** | The runtime **cannot evaluate** the rule's operator, so it skips the rule entirely and **the gate fails open** | AgentDLP (evaluator) |
| **UNSUPPORTED** | The engine could not be given the fact under test | AgentDLP (evidence contract) |

**BLOCKED and UNSUPPORTED are never counted as passes.** A green tick over a fact that never reached
the engine, or over a rule the runtime silently skipped, is precisely the false proof this harness
exists to prevent. That distinction is why the run reports four numbers instead of two.

---

## 4. What is exercised — 40 cases over 25 rules

| Group | Clinical intent under test | Rules |
|---|---|---|
| **A** | Cosmetic intent inferred from a typed sentence, and a sore throat producing no cosmetic packet | `AES-BOTOX-INTENT` |
| **B** | Injectable requires lot traceability; recorded lot clears it | `AES-LOT-TRACEABILITY` |
| **C** | Energy device requires a skin type; Fitzpatrick IV-VI raises pigment risk | `AES-FITZPATRICK-REQUIRED`, `AES-FITZPATRICK-PIGMENT` |
| **D** | No Good Faith Exam blocks treatment; an in-date one clears it | `AES-GFE-MISSING` |
| **E** | Filler carries vascular-occlusion disclosure; toxin does not inherit it; tear-trough is high-risk anatomy | `AES-FILLER-DISCLOSURE`, `AES-HIGH-RISK-ANATOMY` |
| **F** | Cosmetic encounters route away from the clinical chart | `AES-DOMAIN-ROUTING` |
| **G** | Care gaps stay separate from encounter obligations (founder ruling 4) | scope metadata |
| **H** | Pregnancy YES **and** UNKNOWN both block; NO clears; the screen is asked on cosmetic intent | `AES-PREGNANCY-CONTRAINDICATION`, `AES-PREGNANCY-SCREEN` |
| **I** | Isotretinoin defers resurfacing but not injectables | `AES-ISOTRETINOIN-DEFER` |
| **J** | Before-photos required by category; clears once captured | `AES-BEFORE-PHOTOS` |
| **K** | Complication opens the safety chain; occlusion is its own time-critical branch; uneventful opens nothing | `AES-COMPLICATION-CHAIN`, `-OCCLUSION` |
| **L** | Aftercare and after-photos owed on completion, not before | `AES-AFTERCARE-OWED`, `AES-AFTER-PHOTOS` |
| **M/N/O/P/Q** | Product-keyed rebooking · hair-restoration protocol · GLP-1 programme · series position · membership and package benefits | `AES-REBOOK-INTERVAL`, `AES-HAIR-RESTORATION`, `AES-GLP1-PROGRAMME`, `AES-SERIES-POSITION`, `AES-MEMBER-BENEFIT` |
| **R** | Expired product · GFE scope · media release · consent currency | **all four BLOCKED — see §6** |

The controls are the load-bearing half: an in-date GFE **clears** the block · a neurotoxin does
**not** inherit filler disclosures · a recorded Fitzpatrick **clears** the skin-type gate · a
documented `NO` **clears** the pregnancy gate · an uneventful treatment opens **no** safety chain ·
a cash patient triggers **no** member pricing · a sore throat produces **no** cosmetic packet.

---

## 4a. Recommendation quality — the five properties

Proving the engine reasons correctly is necessary and not sufficient. A correct recommendation a
provider cannot act on is still a dead end, so the harness also asserts what Broadcast V/VI demand of
every recommendation, over the 27 the aesthetics rules produce:

| Property | Result on 2065 |
|---|---|
| **Explainable** — carries `why` + `whyRule` | **27/27** ✅ |
| **Cites its evidence** — carries `whyEvidence` | **27/27** ✅ |
| **Organised** — carries `scope` | **27/27** ✅ |
| Actionable — has an executable operation | 16/27 — *reported* |
| Completable — has a completion event | 11/27 — *reported* |
| **Universal** — no specialty-specific endpoint | **FAIL** |

Actionable and completable are **reported, not asserted**. Those gaps belong to the evaluator lane and
are already tracked as BLOCKED; failing on them here would point the red at the rules rather than at
the missing operations.

**Universal is asserted, because it is this lane's entire mandate and it is checkable.** A canonical
operation that routes through a specialty-specific endpoint is a specialty fork wearing a platform
name. It caught one on the first run:

> `inventory.recordLot` — which satisfies `requireInventory` for **every** specialty — points at
> **`POST /api/aesthetic-treatments`**. So a cardiologist recording a stent lot, or a nurse recording a
> vaccine lot, is routed through an aesthetics endpoint. Worse, AES-15/16/17 **deletes** that route, so
> retiring it would break `requireInventory` platform-wide.

The correct target is the DR-16 canonical inventory endpoint; repointing at an endpoint that does not
exist yet would be strictly worse. **The harness stays red until it ships** — a green run over a
recommendation that routes into a doomed endpoint is precisely the false proof this exists to prevent.

---

## 5. Founder ruling 4 — obligations vs care gaps

Case **G1** asserts the ruling-4 split is derivable from **published metadata**, not from the UI's
opinion. Every rule carries `scope` (`ENCOUNTER` or `PATIENT`), derived from the rule's own
conditions: *a rule that tests nothing about the encounter cannot be an obligation of the encounter.*

Measured on Margaret Chen: **24 encounter obligations / 7 patient care gaps** out of an
otherwise undifferentiated list.

> ### ⚠️ Scope is a classification, never a deferral policy
>
> **`MED-OPIOID-BENZO` — concurrent opioid and benzodiazepine, an FDA boxed warning for respiratory
> depression — classifies as `PATIENT`**, because it tests only the medication list. So does cervical
> cancer screening. Any surface that demotes `PATIENT` items into a quiet care-gap tab on scope alone
> would bury a potentially lethal interaction warning.
>
> Scope answers *"is this about the visit or the person?"*. It does not answer *"may this wait?"*, and
> no field answers that yet. Seven high-salience `PATIENT` rules carry
> **`deferralPolicy: UNDECIDED`** so the caveat travels with the data. Resolving it is a clinical
> decision, not a presentation decision.

---

## 6. What is NOT proven — four safety gates fail open in production

Four rules are reported **BLOCKED**, and this is the most important line on the page:

| Rule | Operator | Consequence today |
|---|---|---|
| `AES-EXPIRED-PRODUCT` | `before` | An expired lot does **not** block administration |
| `AES-GFE-SCOPE` | `notIn` | Treating outside the standing-order scope is **not** blocked |
| `AES-MEDIA-RELEASE` | `notIn` | Marketing export without a release is **not** blocked |
| `AES-CONSENT-CURRENT` | `notContains` | A stale-modality consent is **not** caught |

These operators were ratified in **DR-9 item 3** and are implemented in the authoring evaluator, but
not in `util/CdieEvaluator.script`. **The runtime meets an operator it does not know and skips the
whole rule** — so the gate does not merely misbehave, it ceases to exist, silently.

**Owner: AgentDLP.** The cases are already written and will turn green the moment the operators ship;
nothing needs to be remembered.

---

## 7. Two production defects the first full run caught

Both were mine, and neither was visible from the files.

### 7.1 The publisher corrupted the conditions of all 74 live rules

`publish-rule-pack.mjs` detects a condition's predicate by **key name**, translating the old
authoring dialect (`{evidence, equals}`). A canonical condition is `{field, op:'equals', value}` —
it has **no key named `equals`**, so every check missed and it fell through to `{field:'',
op:'exists'}`, which resolves to nothing and is therefore **always false**.

All 74 rules published that way had conditions that could never match: **definitions present, publish
reporting success, every gate silently gone.** It very likely broke other lanes' deploy gates for
about half an hour.

**Lesson:** after any publisher change, re-read a *live* definition and diff it against the file. A
publish that reports success is not evidence that what arrived is what you wrote.

### 7.2 One fact, three places, disagreeing with itself

With the conditions repaired the pregnancy gate **still** did not fire. `contraindication.pregnancy`
was declared `"boolean|null"` in the evidence schema, while the **rule** tests `"YES"`/`"UNKNOWN"` and
the **`pregnancy_screening` module** emits a `Yes / No / Unknown / Not applicable` select. The module
and the rule agreed on tri-state strings; only the schema said boolean.

**A boolean cannot express "unconfirmed" — the exact state this gate exists to block on.** An
unresolved pregnancy status must stop a cosmetic signature; a documented `NO` must not. The schema is
now a tri-state enum.

**Lesson worth generalising:** a rule, the module that feeds it, and the schema that types the key are
**three places one fact can disagree with itself**, and all three can be authored by the same person
and still contradict.

---

## 8. Current result

```
build 2049   PASS 46   FAIL 0   BLOCKED 4   UNSUPPORTED 0
rule coverage: 25/25 live aesthetics rules asserted on
```

**Honest reading:** the harness is complete and the aesthetics rule set behaves correctly where the
runtime can evaluate it. It is **not** a complete proof — four safety gates remain unproven because
they are broken in production, and saying so is the point of reporting BLOCKED separately.

---

## 9. Maintenance

- **Adding a rule?** Add a case *and its control*. A rule asserted only in the positive direction is
  half-tested, and over-firing is the failure mode that costs clinician trust.
- **Changing the evidence schema?** Re-run. Type changes are silent until something asserts on them —
  §7.2 is exactly that failure.
- **After any publish?** Re-run, then re-read a live definition. §7.1 is exactly that failure.
- **When AgentDLP ships `before` / `notIn` / `notContains`:** re-run. The four BLOCKED cases become
  PASS with no edit, and BLOCKED drops to zero.
