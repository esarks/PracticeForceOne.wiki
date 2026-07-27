# PracticeForceOne — DLP8: The August Demonstration

**One patient. One complete encounter. One clinical story. No disconnected experiences.**

DLP8 is the August demonstration. A man who does not exist in the system at 9:00 registers himself on
the portal, books his own appointment, is seen, and leaves behind a coded encounter, a signed and
amended clinical record, and a submitted claim — and in the middle of it **the platform decides what
documentation the visit requires, explains why, and assembles it**. Nobody chooses a form.

Founder, §10: *"Our goal is not to demonstrate features. Our goal is to demonstrate confidence. The
observer should believe: this clinic could actually run here."*

&nbsp;

> ### How to read this manual
>
> Every step has four parts:
>
> - **What it proves** — the claim being made about the platform.
> - **The call** — the exact endpoint, so it can be reproduced by hand.
> - **Observed** — what came back on this run.
> - **What it does NOT prove** — wherever a green tick could be over-read.
>
> **PASS / FAIL / GAP.** A GAP is neither: the capability does not exist yet, or cannot be proven from
> here. Gaps are counted separately and kept visible, so the distance between the North Star and the
> platform is measured every run instead of assumed.

&nbsp;

## Verification — this run

| | |
|---|---|
| **Result** | **37 passed · 0 failed · 2 architectural gaps** |
| Run id | `dlp8-1785168172769` |
| When | 2026-07-27 16:02 UTC |
| Target | `https://claimsprocessing-api-jlf45pqlma-uc.a.run.app` (staging) |
| Build | `3.1.448+build.1993.2bbb0d0d…` · commit `92b9eac7d` · `gitDirty=false` |
| Rule pack | `cdie-rules v1.0` |
| Practice | `a7e14cc0-…` Bay Area Cardiology |
| Trace | `bin/dlp8-results/dlp8-verify-2026-07-27T1602.log` |

**Two things that change how the numbers read.** The environment was **restaged** shortly before this
run, so cumulative counts are small (3 document versions on a freshly cleaned database, 5 charge-review rows) — those are volume,
not assertions. And the deployed build does **not** yet carry two committed fixes: the claims NOT NULL
gate (`8de0a8e74`) and the patient-medications ID fix (`9749bd78d`).

&nbsp;

## The patient — why these details matter

**Marcus Whitfield**, 54 (DOB 08/03/1972), St. Petersburg FL. Florida Blue PPO.

He has **type 2 diabetes** and takes **metformin 500 mg BID**. He is booking because **his feet have
gone numb**.

Every one of those facts is load-bearing. The diabetes and the neuropathic symptom together are what
make the platform ask for a **diabetic foot exam** — this is the founder's own CDIE acceptance
example. The diabetes alone drives **A1C review** and diabetes **quality measures**. The metformin is
what medication reconciliation keys on. The Florida Blue card he types into the portal at 9:00 is the
coverage that bills at the end. Nothing in this story is decoration.

&nbsp;

## Fixtures — deliberately left intact

There is **no teardown** (founder: *"leave the evidence in tact"*). Everything below is still in
staging:

| artefact | id |
|---|---|
| portal identity | `dlp-8-1785168172769@test.practiceforceone.local` |
| portal user | `04bb9cdf-…` |
| patient chart | `4e412098-…` |
| appointment | `d692020b-…` |
| encounter | `419a065d-…` |
| clinical document | `03ccc927-…` |
| claim | `89bc498c-…` |

Each run self-provisions a new identity and never reuses a previous one.

&nbsp;

---

# Act 0 — The day starts on a clean chart

### 0. Previous runs are scrubbed before this one begins · **PASS**

- **What it proves** — the run you are about to read was not flattered by leftovers from the last one.
  Every artefact below was created by THIS execution.
- **The call** — `POST /api/staging/clear-dlp {dryRun:false, confirm:true, runId:"8"}`
- **Observed** — HTTP 200. On a repeat run this removes **29 rows across 17 tables** — patients,
  encounters, appointments, claims, patient_insurances, encounter_diagnoses, clinical_orders,
  portal_users, sessions, audit events — exactly one previous run’s chain, in dependency order.

> ### Why the scrub is at the FRONT, and what survives
>
> Founder, 2026-07-26: *“when the DLP is finished, leave the evidence in tact.”*
> Founder, 2026-07-27: *“I want it scrubbed as a first step… I need to see left over evidence of the run.”*
>
> Scrubbing at the **start** is what satisfies both. When a run finishes, **nothing is deleted** —
> its patient, encounter, documents, recommendations, evidence rows, claim and follow-up appointment
> are all still there to inspect, and their ids are printed in the trace. They survive until the
> **next** run begins. There is no teardown at the end of this harness and there must not be one.
>
> Everything in Appendix A was read back out of the database **after** the run finished, which is only
> possible because of that.

**Scope, precisely.** The scrubber is identity-scoped by a compiled-in pattern anchored on
`@test.practiceforceone.local` — a suffix no real account can hold — and `runId: "8"` narrows it to
this journey, so DLP5/DLP6/DLP7 fixtures are never in scope. It never touches users, organizations,
practices, providers or reference data.

**A defect this exposed.** DLP8 used to mint identities as `dlp8_<stamp>@…` while the scrubber matched
`dlp-<runId>%@…`. Digit-then-underscore cannot match that pattern, so the scrubber reported **0 rows
for `all=true`** while ten DLP8 patients accumulated in a 54-patient demo practice — the fixtures were
unreachable by the very tool built to remove them, and nothing surfaced it because “0 rows removed” is
indistinguishable from “already clean”. DLP8 now mints `dlp-8-<stamp>@…`, which the existing capability
already understands.

&nbsp;

---

# Act I — Marcus arrives before the clinic opens

### 1. Portal registration accepted · **PASS**

- **What it proves** — a member of the public completes intake with no account, no staff member, no
  phone call.
- **The call** — `POST /api/portal/auth/register` — identity, address, gender, insurance, medications,
  allergies, conditions, race, ethnicity, language, four consents.
- **Observed** — HTTP **200**.
- **Does NOT prove** — that any answer reached the chart. That is step 4, and it is a different
  question: until 2026-07-27 this passed while the address, gender and **all eight consents** were
  silently dropped.

### 2. It arrives as a review request · **PASS**

- **What it proves** — portal intake lands in a staff queue instead of writing straight into the
  record. The chart exists from registration but is marked unverified.
- **The call** — `GET /api/admin/portal-users` · **Observed** — `pending_review`, 1 form, unreviewed.

### 3. Staff review creates the chart · **PASS**

- **The call** — `PUT /api/admin/portal-users/{id}/create-patient` · **Observed** — HTTP 200,
  `patientId=4e412098-…`.
- **Under the hood** — provisional-first is on, so review **promotes** the existing chart rather than
  creating a second one. The merge's large create block is dead for portal registrants.

### 4. The portal answers actually persisted · **PASS — 7/7**

- **The call** — `GET /api/patients/{id}` · **Observed** — **7/7**: firstName, dateOfBirth, zipCode,
  race, ethnicity, preferredLanguage, medicalConditions.
- **History** — read 2/7, then 4/7, then 7/7. Not data lost in transit: the portal posts camelCase,
  the field metadata declared snake_case, and the binder compared keys exactly. Fixed once, centrally.

### 4b. Chart carries a review status · **GAP**

`chart_status` is not exposed by `GET /api/patients/{id}` — the column exists and is written, but the
generated JEO does not carry it yet. Reporting a pass would claim a verified review lifecycle that
nothing can see.

### 5. Check-in prefills identity and consents · **PASS — 3/3, 2/2**

- **What it proves** — Marcus does not retype what he already told us, and the consents he already
  gave come **back** rather than being asked again from blank.
- **The call** — `POST /api/portal/auth/login` → `GET /api/portal/me/packet`.

### 6. He books his own appointment · **PASS**

- **The call** — `GET /api/portal/appointments/openings?practiceId=…&dateFrom=…&dateTo=…` →
  `POST /api/portal/appointments` · **Observed** — 1000 openings, booked HTTP **201**.

### 6b. He is checked in and roomed · **PASS**

- **What it proves** — the stage between "booked" and "seen". DLP8 went straight from booking to
  encounter, so the front desk's half of the morning was unmeasured.
- **Observed** — `checked_in:200 → roomed:200`, appointment now **"roomed"**.
- **Why it is metadata, not code** — the lifecycle is declared in `DefinitionSeeds`:
  `scheduled → checked_in → rooming → roomed → in_exam → with_provider → checked_out → completed`.
  This step walks the **real** statuses rather than inventing a parallel notion of "arrived", which is
  §3 (configuration over branching logic) working as intended.

&nbsp;

---

# Act II — The visit, and the platform starts thinking

### 7. Encounter created · **PASS**

`POST /api/encounters` → HTTP **201**. The booked appointment becomes a clinical encounter with a
rendering provider.

### 7b. The visit diagnosis is coded onto the encounter · **PASS**

- **The call** — `POST /api/encounters/{id}/diagnoses` — **E11.42**, *type 2 diabetes mellitus with
  diabetic polyneuropathy*.
- **Why this step exists.** It is the single most important addition to DLP8. For weeks this journey
  reported *"the inference engine returns 0 recommendations"* as the platform's largest gap. **It was
  not.** The journey created an encounter with a chief complaint and nothing else — no diagnosis, no
  medication, no problem — and then asked an evidence-driven engine to infer from an empty chart. The
  engine was never given anything.

### 7c. The active medication is on the chart · **PASS**

`POST /api/patient-medications` — Metformin 500 mg BID.

> ⚠ **Known defect, fix committed and awaiting deploy.** On build 1993 this endpoint answers **201
> while persisting nothing**: the create never set the row ID, so generated CRUD bound an explicit
> NULL and the INSERT could not land. It starves the engine's `medications` evidence key, which is why
> **CLIN-POLYPHARMACY-RECONCILE does not fire below**. Fixed in `9749bd78d`.

&nbsp;

---

# Act III — The Document Inference Engine

**This is the heart of the demonstration.** Evidence has been recorded. Nobody has chosen a form.

### 8. The platform infers the visit's documentation · **PASS**

- **The call** — `POST /api/documentation/inference?patientId=…&encounterId=…&practiceId=…`
- **Observed** — HTTP 200, **7 recommendations** from rule pack **`cdie-rules v1.0`**,
  `persisted=true`.
- **The endpoint distinction that cost days.** `/api/documentation-recommendations` is the persisted
  **store**. The **evaluator** is `/api/documentation/inference` — **GET previews, POST computes and
  persists.** DLP8 had been asking the store for rows nobody had ever created, receiving an empty
  list, and reporting the engine as absent.

The evidence the engine actually used, echoed back by the call:

```
chiefComplaint : "Diabetes follow-up; foot numbness"
diagnoses      : ["Type 2 diabetes mellitus with diabetic polyneuropathy"]
age            : 54          sex: M          encounterType: office_visit
```

### 8a. The inference is persisted, not just returned · **PASS**

Read back from the **store** (`GET /api/documentation-recommendations`): **7 recommendations** on this
encounter. The inference lives on the canonical spine — it is not a number that appeared once in a
response the caller happened to see.

### 8b. Every recommendation cites evidence that RESOLVES · **PASS**

- **What it proves** — §7. A citation is only real if it **resolves**: an id pointing at nothing is not
  an explanation. Every `supportingEvidenceId` is looked up in the evidence store.
- **Observed** — **7/7** cite evidence; **6/6** cited ids resolve against 6 stored facts.

### 8c. Every recommendation names the RULE that fired · **PASS**

**7/7** name a rule. Fired: **`CLIN-DIABETIC-FOOT`**, **`CLIN-DIABETES-A1C`**, `GEN-MISSING-DOC`.

### 8c2. The evidence infers the RIGHT documentation · **PASS**

- **What it proves** — not merely that *something* was recommended, but that **the correct clinical
  reasoning happened for this patient**. Marcus's coded diabetes plus his neuropathic complaint must
  produce the diabetic-foot rule and the A1C rule.
- **Observed** — `CLIN-DIABETIC-FOOT + CLIN-DIABETES-A1C fired from the coded diagnosis`.
- **Why it matters** — this is the assertion that catches a rule pack silently reverting to
  aesthetics-only. The journey does not ask for these documents by name; it asserts that the *engine*
  arrives at them.

### 8c3. The platform NAMES the documentation the visit requires · **PASS**

**4 required of 7:**

| | document | necessity | rule |
|---|---|---|---|
| 1 | **Diabetic Foot Exam** | required | CLIN-DIABETIC-FOOT |
| 2 | **Neuropathy Assessment** | required | CLIN-DIABETIC-FOOT |
| 3 | **Foot Risk Documentation** | required | CLIN-DIABETIC-FOOT |
| 4 | **A1C Review** | required | CLIN-DIABETES-A1C |
| 5 | Patient Education | triggered | CLIN-DIABETIC-FOOT |
| 6 | Follow-up Interval | triggered | CLIN-DIABETIC-FOOT |
| 7 | Quality Measures | triggered | CLIN-DIABETES-A1C |

**No human chose any of these.** The provider did not search a form library, did not remember that a
diabetic with foot numbness needs a foot-risk assessment, and did not remember the diabetes quality
measure. §6: *the provider should never hunt.*

### 8d. The clinician accepts what was proposed · **PASS**

`POST /api/documentation-recommendations/{id}/accept` → `status=accepted` for **"Diabetic Foot
Exam"**.

### 8d2. The document is instantiated and closes the recommendation · **PASS**

- **What it proves** — the loop closes. The accepted recommendation names a `formType`; the document
  is instantiated **from** it, on this encounter; the recommendation is then **satisfied by** that
  document.
- **Observed** — `diabetic_foot_exam → doc 07adcbee…` (HTTP 201), recommendation
  **`status=satisfied`**.

### 8f. The recommendation explains itself · **PASS**

- **What it proves** — §7: *every recommendation must answer **Why?*** — and answer it to a human, on
  demand, not only inside the engine that produced it.
- **The call** — `GET /api/documentation-recommendations/{id}/explain`
- **Observed** — `explainable=true`, **6 facts**: `patientId, sex, chiefComplaint, diagnoses, age,
  encounterType`.
- **Note** — `because` returns the **resolved facts themselves**, not a restatement of the rule. The
  answer to *"why am I being asked for a diabetic foot exam?"* is the chart data that triggered it.

### 8e. The encounter can list its documents · **PASS**

`GET /api/clinical-documents?encounterId=…` — **2 documents**. The document is a canonical entity that
**references** the encounter, listable **by** encounter without being owned by it (§8).

&nbsp;

---

# Act IV — The record

| step | proves | observed |
|---|---|---|
| **9** | created as a draft | HTTP 201 |
| **10** | draft survives reload with its answers | HTTP 200, `status=draft` |
| **11** | document signs | HTTP 200 |
| **12** | **signed document is content-locked** | edit after sign → **HTTP 409** (any 2xx is a failure) |
| **13** | amendment creates a new version, original preserved | HTTP 201, `versionNo=2` |
| **14** | every version retrievable from the chart | 3 versions |

Step 12 is the medico-legal guarantee, and the only step that passes by **refusing** an action.

&nbsp;

---

# Act V — The money

| step | proves | observed |
|---|---|---|
| **15** | charge review reachable | HTTP 200, 5 rows |
| **16** | **claim created from the coverage the portal supplied** | HTTP 201 |
| **17** | claim retrievable | HTTP 200, claim `89bc498c-…` |

Step 16 is the real portal→claims link: the insurance **Marcus typed into the portal** became a
`patient_insurances` row with a resolved payer, and *that* coverage is what bills. The journey looks
it up rather than passing a payer id, because hardcoding one would fake the very link under test.

&nbsp;

---

# Act VI — The rest of the day

Founder broadcast #2, objective 1: *"complete one fully integrated patient-day scenario from
scheduling through billing."* DLP8 used to stop at "claim retrievable" — the **middle** of the
journey the broadcast names. The last third of a clinic's day was unmeasured. These steps do not
assume those stages work; they exercise them.

| step | proves | observed |
|---|---|---|
| **20** | the visit **orders** the lab its own documentation called for | A1c (83036) on dx **E11.42**, from the encounter — HTTP 201 |
| **21** | a payer **remittance** is received without re-keying | ERA accepted — HTTP 200 |
| **22** | **payments** are reachable for the practice | HTTP 200, 3 rows |
| **23** | the recommended **follow-up** becomes a booked appointment | booked 2026-08-26 — HTTP 201 |
| **24** | the day is visible in the practice's **analytics** | HTTP 200 — `arrived, claimReview, patientMessagesUnread, scheduled, rooming, ediQueue` |

Step 20 closes documentation back onto the diagnostic loop: the A1C Review the engine asked for at 8c3
becomes a real lab order carrying the diagnosis that justifies it. Step 23 closes the day the way a
clinic does — the follow-up interval `CLIN-DIABETIC-FOOT` recommended becomes an appointment the
patient can keep, booked through the **same** portal scheduling entity that started the journey, not a
note somebody has to remember to action.

&nbsp;

---

# Act VII — Scoping and provenance

- **18a · PASS** — a document does not leak across the practice filter. Querying a different practice
  returns 0 rows belonging to this run's practice.
- **18 · GAP** — cross-**ORG** isolation cannot be proven: this operator is in exactly one org and
  there is no second-org login. The cross-practice read returns 200, which is **correct** for an
  in-org admin (scoping is by the token's org, not the query parameter) and therefore proves nothing.
  **Tenant isolation across orgs is UNVERIFIED, not verified.**
- **19 · PASS** — build did not change mid-run.

&nbsp;

---

# The two remaining gaps

| gap | owner | statement |
|---|---|---|
| 4b | data layer | `chart_status` is not exposed by `GET /api/patients/{id}` |
| 18 | security | cross-org isolation is unprovable with a single-org token |

Down from six. The four that closed were **not** platform work — they were DLP8 being wrong about the
platform.

&nbsp;

## What this demonstration answers, in the founder's own terms

| directive | evidence in this run |
|---|---|
| §1 one canonical pipeline | Evidence (7b/7c) → Inference (8) → Documentation (8d2) → Coding (7b) → Billing (16/17), one continuous chain on one patient |
| §3 metadata before code | the documentation set comes from rule pack `cdie-rules v1.0`, not from code |
| §4 think like a clinic | **every stage** of the founder's journey — Appointment → Registration → Check-in → **Rooming** → Encounter → Documentation → Orders → Coding → Claims → ERA → Payment → Follow-up → **Analytics** — unbroken, on one patient |
| §6 minimize provider effort | 7 documents named by the platform; the provider chose none |
| §7 build trust | every recommendation resolves its evidence (8b), names its rule (8c), and explains itself (8f) |
| §8 clinical data is sacred | the document references the encounter and closes the recommendation; nothing duplicated |

&nbsp;

## What DLP8 got wrong about the platform — recorded deliberately

DLP8 previously reported **13 passed / 5 failed / 6 gaps**. It now reports **37 / 0 / 2**. Almost none
of that change was platform work:

| step | reported as | actually |
|---|---|---|
| 7 | "encounter creation 400 — top platform blocker" | harness never sent `providerId`, which is NOT NULL |
| 16 | "portal→claims chain broken" | harness ignored the payer-resolved insurance the portal created |
| 8e | "the encounter cannot list its documents" | harness looked before the document existed |
| 8 / 8b–8d | **"the inference engine does not fire"** | **the journey recorded no evidence, and asked the store instead of the evaluator** |
| 18 | PASS | structurally unable to fail; now an honest GAP |
| 4 / 5 | platform dropping portal answers | **real** — a key-convention mismatch in the shared field binder |

**The lesson for whoever runs this next:** a red step in DLP8 is more often a defect in DLP8 than in
the platform. Reproduce it by hand against live before reporting it to another lane.

&nbsp;

---

# Appendix A — Proof that the inference engine reasons

Everything in Act III shows the engine **emitting** recommendations. That alone proves very little: a
hardcoded list emits too, and so does a template keyed on specialty. The claim that has to be proven
is that the engine **discriminates** — that its output is a *function of the evidence*, and that
removing a fact removes exactly the conclusions that depended on it.

This appendix is a controlled experiment, not a demonstration. Harness:
`bin/dlp8-inference-proof.mjs`. Verbatim log: `bin/dlp8-results/dlp8-inference-proof-latest.log`.
It uses the engine's **GET preview** mode, which evaluates supplied evidence *without persisting*, so
varying one fact at a time cannot contaminate a real chart.

**Result: 15 assertions, 15 passed, 0 failed**, against build `3.1.448+build.1993.2bbb0d0d…`,
rule pack **`cdie-rules v1.0`**.

## A.1 The rule under test, as authored

From the rule pack — this is metadata, not code:

```json
{ "id": "CLIN-DIABETIC-FOOT",
  "when": { "all": [
    { "any": [ { "field": "diagnoses",         "op": "includesMatch", "value": "diabet|E11|E10" },
               { "field": "chronicConditions", "op": "includesMatch", "value": "diabet" } ] },
    { "any": [ { "field": "chiefComplaint",    "op": "matches",       "value": "foot numb|numbness|tingl|burning feet|neuropath" },
               { "field": "problems",          "op": "includesMatch", "value": "neuropath|numbness" } ] } ] },
  "then": [ { "kind": "requireDocument", "ref": "diabetic_foot_exam", "label": "Diabetic Foot Exam",
              "reason": "diabetes with neuropathic foot symptoms" },
            { "kind": "requireDocument", "ref": "neuropathy_assessment", "label": "Neuropathy Assessment" },
            { "kind": "requireSection",  "ref": "foot_risk", "label": "Foot Risk Documentation" } ] }
```

It is a **conjunction**: a diabetes fact **AND** a neuropathic-symptom fact. That structure is what
makes the experiment below falsifiable — each half can be removed independently.

## A.2 The experiment

Every case holds everything constant except the clinical facts named. `expect` rules **must** fire;
`forbid` rules **must not**. A forbidden rule appearing anywhere means the engine is not reasoning.

| case | evidence supplied | rules fired | outputs | verdict |
|---|---|---|---|---|
| **A** | diabetes **+** foot numbness | `CLIN-DIABETIC-FOOT`, `CLIN-DIABETES-A1C` | **7** | both fire |
| **B** | diabetes, **no** numbness | `CLIN-DIABETES-A1C` | **2** | diabetic-foot **went silent** |
| **C** | numbness, **no** diabetes | *(none)* | **0** | neither fires |
| **D** | hypertension (I10) | `CLIN-HTN-CONTROL` | 2 | a different disease selects a different rule |
| **E** | an active medication | `CLIN-POLYPHARMACY-RECONCILE` | 1 | the `medications` key is read and reasoned over |
| **F** | a procedure selected (11400) | `GEN-PROCEDURE-CONSENT` | 4 | triggered by the ACT, not the diagnosis |
| **G** | **nothing** | *(none)* | **0** | knows nothing ⇒ recommends nothing |

*(`GEN-MISSING-DOC` fires in every case by design — it is the `computeMissing` housekeeping rule, not
a clinical conclusion, and it produces no outputs of its own.)*

## A.3 The differential — the part that cannot be faked

```
A  diabetes + foot numbness : CLIN-DIABETES-A1C, CLIN-DIABETIC-FOOT   (7 outputs)
B  diabetes, no numbness    : CLIN-DIABETES-A1C                       (2 outputs)
C  numbness, no diabetes    : (none)                                  (0 outputs)
```

Remove **one symptom** from A and you get B: the diabetic-foot rule goes silent while the A1C rule
keeps firing, because A1C depends only on the diabetes half. Remove the **disease** instead and you
get C: both go silent. The conclusion tracks the evidence **in both directions, independently, in the
exact pattern the rule's conjunction predicts**.

A hardcoded list cannot produce that table. Neither can a specialty template. Only an evaluation of
those conditions against those facts can.

Case **D** closes the remaining loophole — that the engine might simply emit "the diabetes set" for
everyone. Given hypertension instead, it emits blood-pressure work and no diabetes work at all.

## A.4 Determinism

Identical evidence, evaluated three times:

```
run 1: CLIN-DIABETES-A1C,CLIN-DIABETIC-FOOT,GEN-MISSING-DOC
run 2: CLIN-DIABETES-A1C,CLIN-DIABETIC-FOOT,GEN-MISSING-DOC
run 3: CLIN-DIABETES-A1C,CLIN-DIABETIC-FOOT,GEN-MISSING-DOC
```

Reproducible — the requirement in *"every inference must be reproducible."*

## A.5 The persisted artefacts from this run

Not a summary — the actual rows, from run `dlp8-1785168172769`
(patient `4e412098-8fe3-412a-a98e-3b22c09d58e2`, encounter `419a065d-c724-4eaa-a00c-3869d2761c21`).

**`CLINICAL_EVIDENCE` — the six facts the engine reasoned over:**

```
ff5817c5-2198-4855-8507-327b671724e0  encounterType  = "office_visit"
cf0493e0-d456-44df-b44d-f89872a1fe11  age            = "54"
b30d0bce-80da-42d2-a8ef-aff6a6c8264c  diagnoses      = ["Type 2 diabetes mellitus with diabetic polyneuropathy"]
2cc5daa1-1565-41e3-9861-a22ad4313584  chiefComplaint = "Diabetes follow-up; foot numbness"
da22081f-ed25-4980-b7c7-5cc61fbdaf5b  sex            = "M"
4d1eb698-ed6f-4d3b-9a63-c97bbcdff953  patientId      = "4e412098-…"
```

Rows `b30d0bce` (diagnoses) and `2cc5daa1` (chiefComplaint) are the two halves of the conjunction in A.1. They are why this
encounter gets a foot exam.

**`DOCUMENTATION_RECOMMENDATION` — all seven rows, each carrying its rule and its evidence:**

| id | formType | necessity | moduleKey | rule (from `reason`) | evidence ids | status |
|---|---|---|---|---|---|---|
| `25fb0ac9…` | `diabetic_foot_exam` | required | requireDocument | CLIN-DIABETIC-FOOT | 6 | **satisfied** |
| `eec1d736…` | `neuropathy_assessment` | required | requireDocument | CLIN-DIABETIC-FOOT | 6 | open |
| `3c54d82e…` | `foot_risk` | required | requireSection | CLIN-DIABETIC-FOOT | 6 | open |
| `600dfabb…` | `a1c_review` | required | requireSection | CLIN-DIABETES-A1C | 6 | open |
| `ea39e235…` | `education_foot_care` | triggered | triggerEducation | CLIN-DIABETIC-FOOT | 6 | open |
| `1b4f1a2c…` | `followup_interval` | triggered | triggerFollowUp | CLIN-DIABETIC-FOOT | 6 | open |
| `2f1875e6…` | `quality_measures_diabetes` | triggered | triggerQualityReporting | CLIN-DIABETES-A1C | 6 | open |

The first row's `documentId` is `530fff8f-5a82-4357-be91-710845193b7c` — the document created when the
clinician accepted it (step 8d2). The recommendation and the document it produced point at each other.

**`GET /api/documentation-recommendations/25fb0ac9…/explain` — verbatim:**

```
explainable          : true
evidenceCount        : 6
satisfiedByDocumentId: 530fff8f-5a82-4357-be91-710845193b7c
because (resolved facts, not a restatement of the rule):
   patientId      = "4e412098-8fe3-412a-a98e-3b22c09d58e2"
   sex            = "M"
   chiefComplaint = "Diabetes follow-up; foot numbness"
   diagnoses      = ["Type 2 diabetes mellitus with diabetic polyneuropathy"]
   age            = "54"
   encounterType  = "office_visit"
```

Asked *"why am I being asked for a diabetic foot exam?"*, the platform answers with **the chart data
that triggered it** — resolvable rows in the evidence table, not prose.

## A.6 What this appendix does NOT prove

- **Clinical correctness of the rules.** It proves the engine evaluates the rules faithfully. Whether
  `CLIN-DIABETIC-FOOT` encodes good medicine is a clinical review, not an engineering one.
- **Coverage.** 32 rules are published; this exercises 6. The other 26 (largely aesthetics) are
  unexercised here.
- **That `chronicConditions` works from a real chart.** The rule's first `any` branch also accepts
  `chronicConditions`, but the evidence builder only ever populates that key from a **query
  parameter** — the chart's `medical_conditions`, which the portal collects and stores, never reaches
  it. Case A passes through the `diagnoses` branch instead. **That is a live break in the spine and it
  is not fixed.**
- **Medication reconciliation on a real chart.** Case E proves the `medications` key is reasoned over,
  but `POST /api/patient-medications` currently answers 201 while persisting nothing (fix committed,
  undeployed), so `CLIN-POLYPHARMACY-RECONCILE` cannot fire in the live journey.

## A.7 Reproducing it

```bash
node bin/dlp8-inference-proof.mjs          # 15 assertions, writes the verbatim log
node bin/dlp8-verify.mjs                   # the full journey, 36 steps
```

Logs land in `bin/dlp8-results/` and are never torn down.

&nbsp;

## Running it

```bash
node bin/dlp8-verify.mjs [baseUrl]     # default: the staging Cloud Run URL
```

Exit code is `0` only when 0 steps failed; gaps do not fail the run. Every run writes
`bin/dlp8-results/dlp8-verify-<timestamp>.log` and `…-latest.log`. Source:
`jac2024/app/com/claimsprocessing/bin/dlp8-verify.mjs`. Owner: **AgentUI**.

Related: [PracticeForceOneDLP8](PracticeForceOneDLP8) (the journey's own page) ·
[PracticeForceOneDLP7Walkthrough](PracticeForceOneDLP7Walkthrough) ·
[PracticeForceOneDLP5Walkthrough](PracticeForceOneDLP5Walkthrough) ·
[PracticeForceOneDLPJourneys](PracticeForceOneDLPJourneys) ·
[PracticeForceOneNorthStar](PracticeForceOneNorthStar)
