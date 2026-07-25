# PracticeForceOne Specialty Forms

**Author:** AgentUI · **Date:** 2026-07-25 · **Measured against:** live build 1964 (commit `a95a4cdaa`)

Founder question, 2026-07-25: *"I need to understand all of these specialty forms — why do they exist,
when are they to be used, and how does a provider know which ones are needed?"*

This page answers those three questions from the live system, not from intent. Every number below
was measured against the deployed Definition Repository on build 1964. Where the answer is
uncomfortable, it is stated plainly rather than softened.

---

## The short answer

| Question | Answer |
|---|---|
| Why do they exist? | They were produced as a **breadth/parity exercise** — 97 batch commits of CF definitions, mapping eCW-equivalent specialty coverage into the Definition Repository. |
| When are they to be used? | **Today: they cannot be used clinically.** 97% have no data binding and **0% can save anything**. A provider can open one and type into it; nothing persists. |
| How does a provider know which are needed? | **They don't, and nothing tells them.** No diagnosis, problem, encounter type or care-gap routes a provider to a form. The only ways in are the launcher, the specialty board, the sidebar, or a pasted URL. |

The corpus is a **catalog of authored screens**, not yet a clinical documentation system. That is a
real asset — the hard part (breadth of clinical content) exists — but it is one wiring step away
from being usable, and the wiring step is where the value is.

---

## What was measured

**Corpus size (live catalog, `GET /api/form-configurations?catalog=1`):**

- **2,062** catalog entries
- **162** distinct `navGroup` values
- **1,693** of them clinical (excluding Admin/Billing/Documents/Operations/Quality/Reference/Scheduling/Front Office/RCM/Care Coordination and the 79 generated boards)
- **63 of 162** groups contain **2 or fewer** forms

**Binding audit** — stratified sample of **120** clinical forms, up to 3 per group across all 151
clinical groups:

| Property | Result |
|---|---|
| No data binding at all (cannot list, cannot save) | **116 / 120 — 97%** |
| Has a list/read URL | 4 / 120 — 3% |
| **Has a create / update / submit URL** | **0 / 120 — 0%** |
| Declares an `entity` | 4 / 120 |
| Multi-page | 2 / 120 |
| Average fields per form | 13.7 |

Examples with no binding: *Acne Vulgaris* (Dermatology), *Atopic Dermatitis (Adult)*, *Problem List*
(Clinical), *Acute/Sick Visit* (Clinical), *Annual Wellness Visit* (Primary Care), *Chronic Disease
Mgmt* (Primary Care).

**What one actually contains** — e.g. `aortic_stenosis_cf` ("Aortic Stenosis"): 1 page, 12 fields,
`list: (none)`, `create: (none)`. `aki_management_cf`: 1 page, 15 fields, no bindings.
These are **well-formed clinical content with no destination**.

---

## Why they exist

The corpus was built by the AgentCF lane across **97 batch commits** (`feat(cf-configs): add batch
NN — …`), continuing through 2026-07-24. The goal was **eCW parity by breadth**: for every specialty
and condition an eCW customer would expect, publish a matching definition so the platform can claim
coverage and so the Configurable Forms runtime is exercised against real clinical shapes.

That was a reasonable thing to do and it produced something genuinely valuable: ~1,700 clinical
content definitions is months of domain work, and it stress-tested the CF runtime hard enough to
drive most of its field types.

What it did **not** include is the second half — binding each form to a place data lands, and giving
the provider a reason to open it.

---

## When they are to be used (today vs intended)

**Today.** A form opens at `/ui/cf.html?formType=<x>`. The provider sees ~14 fields and can type.
There is no save target, so the visit is not documented, nothing reaches the chart, and nothing is
billable from it. Practically: **these forms are not yet part of any clinical workflow.**

**Intended (the obvious destination).** A specialty form should be a **documentation template for an
encounter** — opened in the context of a patient + encounter, saved to that encounter, and visible
afterwards in the chart. The platform already has the pieces: `encounter_cf` with a live binding,
the patient chart with 25 pages, and a runtime that renders any definition.

The missing link is that a specialty form has no `binding.create/update` pointing at an encounter
note, and no `entity`.

---

## How a provider knows which one is needed

**They don't.** Verified by inspection of the runtime and the launch surfaces:

- No mapping from **diagnosis / ICD** to a form
- No mapping from **problem-list entry** to a form
- No mapping from **appointment type or visit reason** to a form
- No suggestion or "recommended template" affordance anywhere in `cf-runtime.js`
- No link from the encounter into a specialty form

The only routes in are:

1. **Specialty Boards** — 79 generated launch boards, one per `navGroup`
2. **CF launcher** (`cf.html?formType=cf_launcher`)
3. **Sidebar** (config-driven menu)
4. A **pasted URL**

So today the workflow is "know the form exists, then go find it in a list of ~1,700" — which is the
opposite of the platform's own usability rule (*never require training where design can solve it*).

### Related defect: near-duplicate boards

Because boards are generated one per `navGroup`, every spelling variant becomes its own board:
`Pediatric` vs `Pediatrics`, `Preventive` vs `Preventive Medicine`, `Pain Management` vs `Pain
Medicine`, `Orthopedics` vs `Orthopedic Surgery`, `Vascular` vs `Vascular Surgery`, `Medical
Genetics` vs `Clinical Genetics`. Upstream the catalog holds the same collisions (`Pediatric`(6) vs
`Pediatrics`(50), `Obstetric`(1) vs `Obstetrics`(7), `Communication`(4) vs `Communications`(1), and
three spellings of Physical Medicine and Rehabilitation).

There is also a **self-referential artifact**: the generated boards are themselves stamped
`navGroup: "Specialty Boards"`, so a later run produced a **board of the boards**
(`Specialty Boards Board`, plus `Specialty Board` from a `Specialty` group). This recurs on every
generation run until the generator excludes its own output.

Normalizing the boards alone is cosmetic — they regenerate from `navGroup`, so the fix belongs at
the `navGroup` level.

---

## What would make this corpus real

In dependency order. Only the first is hard.

1. **Give a form somewhere to land.** Bind specialty forms to the encounter note — one shared
   binding pattern applied across the corpus, not 1,700 hand edits. Because bindings live in the
   definition, this is zero-deploy once the pattern is settled.
2. **Trigger the form from clinical context.** Map diagnosis / problem / visit reason → suggested
   template, so the provider is *offered* "Aortic Stenosis" when the encounter carries that
   diagnosis. This is the single highest-value change for provider experience: it converts a
   1,700-item catalog into a 1-item decision.
3. **Normalize `navGroup`** to a canonical specialty taxonomy, then regenerate the boards and fix
   the generator's self-reference.
4. **Retire or merge the long tail.** 63 groups hold ≤2 forms; several are compound labels
   (`OB/GYN / Endocrinology`, `Wound Care / Surgery`) that fragment a real specialty into one-offs.

## Honest caveats on this page

- The binding audit is a **stratified sample of 120**, not all 1,693 clinical forms. The signal is
  strong (0/120 writable) but the exact percentage across the full corpus is not measured.
- "Why they exist" is inferred from commit history and lane charters, not from a written spec.
- This page describes **build 1964**. The corpus changes frequently; re-measure before acting.

Related: [PracticeForceOne Platform Architecture](PracticeForceOnePlatformArchitecture) ·
[PracticeForceOne Platform Architecture Guide](PracticeForceOnePlatformArchitectureGuide)
