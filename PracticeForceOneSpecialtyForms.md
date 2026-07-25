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
| Why do they exist? | A **breadth/parity exercise** — 97 batch commits of CF definitions. **No directive, CF row or eCW finding asked for the individual condition forms**; they are an extrapolation of "close ECW parity". |
| Were they derived from the eCW survey? | **No.** The survey produced 269 `ECW-*` findings about *screen behaviour*; none names a condition template, and the CF→ECW crosswalk maps none of them. |
| When are they to be used? | **Today: they cannot be used clinically.** 97% have no data binding and **0% can save anything**. A provider can open one and type into it; nothing persists. |
| How does a provider know which are needed? | **They don't, and nothing tells them.** No diagnosis, problem, encounter type or care-gap routes a provider to a form. The only ways in are the launcher, the specialty board, the sidebar, or a pasted URL. |
| What do they do for a family practice? | **Nothing as-is.** 44% are referral-out specialties, 18% of the catalog is duplicated, and none can save. |

The corpus is a **catalog of authored screens**, not yet a clinical documentation system. That is a
real asset — the hard part (breadth of clinical content) exists — but it is one wiring step away
from being usable, and the wiring step is where the value is.

---

## What was measured

**Corpus size (live catalog, `GET /api/form-configurations?catalog=1`):**

- **2,062** catalog entries
- **1,983** excluding the 79 generated specialty boards
- **162** distinct `navGroup` values
- **~1,690** of them clinical — precisely **1,693** excluding Admin/Billing/Documents/Operations/
  Quality/Reference/Scheduling/Front Office/RCM/Care Coordination + boards, or **1,684** if
  Settings/User Settings/Communication(s) are also treated as non-clinical. Both figures appear
  below because two passes used slightly different exclusion lists; the difference (9 forms) does
  not move any conclusion.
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
NN — …`), continuing through 2026-07-24. The working goal was **eCW parity by breadth**: for every
specialty and condition an eCW customer might expect, publish a matching definition so the platform
can claim coverage and so the Configurable Forms runtime is exercised against real clinical shapes.

**That goal was the lane's own interpretation, not the directive** — see
[How was it decided](#how-was-it-decided-that-these-forms-were-needed) and
[the eCW-survey traceability check](#how-was-it-decided-these-should-be-included-from-the-ecw-survey)
below. The directive said "close ECW parity" against a 269-finding, 250-screen survey; "every
condition an EHR might have" was added on top of it.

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

**Fixed 2026-07-25 (founder: "specialty board should not default the patient"):** every board also
inherited the fleet-wide carried patient, so opening one pre-filled its search box with the current
patient's name and the board looked empty. `noPatientCarry: true` is now stamped on all **79**
generated boards (zero-deploy) and set by `bin/build-specialty-board.mjs` for future ones — the same
rule Providers / Payers / Visit Types already used. Boards were matched on the `generatedBy`
provenance marker, never the `_board_cf` suffix, so the three real pre-existing screens
(`tracking_board_cf`, `workflow_board_cf` ×2) were correctly left alone. **Config change confirmed
via the API; on-screen behaviour not yet re-verified.**

---

## How was it decided that these forms were needed?

Founder question, 2026-07-25. Answered from the written record — directives in
[PracticeForceOneCFTable](PracticeForceOneCFTable) and `AGENTS.md` — not from recollection.

**What was actually directed:**

| Date | Directive (paraphrased from the record) |
|---|---|
| 2026-07-08 | **Standing policy:** ALL future UI ships as Configurable Forms — new screens are `pfo-cf-v1` JSON definitions, never hand-coded pages. |
| 2026-07-09 | **Platform mandate:** "the runtime is now the product." P1 = execute the ECW program; every slice a reusable capability. |
| 2026-07-10 | **Governing:** success is ONE question — *"can a real clinic successfully complete an entire patient visit?"* **Workflow over features. Demonstration over infrastructure.** Anything that does not improve the August demonstration is deferred unless required infrastructure. |
| 2026-07-16 | ECW rollup numbers unacceptable — make **ECW parity** a priority now. |
| 2026-07-18 | AgentCF scope narrowed to building **ECW migration definitions** into the repo as fast as possible. |

**What the mandate actually sized.** The ECW parity target was **screen-level: 250/250 COMPLETE**.
The CF master table records **"540+ CF definitions LIVE"** as of build 1943.

**What exists.** The live catalog holds **2,062 entries** (1,983 excluding generated boards; 1,684
clinical).

So roughly **1,400 entries exist beyond the last figure the master table records, and ~1,700 clinical
forms against a 250-screen parity mandate.** Searching the directives, the CF table and the ECW
ledger, **no requirement names the individual condition forms** — there is no row calling for
"Aortic Stenosis", "Ankylosing Spondylitis" or "Adult-Onset Still Disease". They were produced as
**lane-generated breadth** under a "maximize ECW parity per hour" reading of the parity directive,
in 97 batch commits.

Two honest observations about that:

1. It runs against the 2026-07-10 governing rule it was working under — *workflow over features,
   defer anything that does not improve the demonstration*. A condition template that cannot save
   does not move the demo path.
2. **Nobody decided these specific forms were needed.** The decision that was made was
   "CF is the architecture" + "close ECW parity"; the condition-level corpus is an extrapolation of
   that, not an instruction. This page exists because that extrapolation was never written down.

---

## How was it decided these should be included, from the eCW survey?

Founder question, 2026-07-25. Checked against the survey artefacts themselves.

**Short answer: they were not. The eCW survey did not ask for them, and nothing traces them back to it.**

The eCW survey (AgentECW: 457 desktop screenshots + 15 PDFs, `Downloads\ecw`, INDEX.md) produced a
ledger of **269 distinct `ECW-*` findings** across 20 ID families — `ECW-AD` admin, `ECW-BI`
billing, `ECW-CL` clinical, `ECW-DOC` documents, `ECW-FO` front office, `ECW-GL` global chrome,
`ECW-LB` labs, `ECW-OR` orders, `ECW-PT` portal, `ECW-RX` prescriptions, `ECW-SC` scheduling,
`ECW-SEC` security, and so on.

**Those findings are about how eCW's screens behave, not about clinical conditions.** Representative
`ECW-CL` rows:

| Row | Finding |
|---|---|
| ECW-CL-1 | clinical · Encounters window |
| ECW-CL-2 | clinical · Right Chart Panel |
| ECW-CL-3 | clinical · progress note anatomy |
| ECW-CL-4 | clinical · HPI capture |
| ECW-CL-5 | clinical · Medication Reconciliation |
| ECW-CL-6 | clinical · structured histories |
| ECW-CL-7 | clinical · Vitals |

**Three checks, all negative:**

1. **No ECW finding names a condition template.** Searching the ECW ledger and the clinical matrix
   for *aortic stenosis*, *ankylosing spondylitis*, *gout management*, *epilepsy*, *melanoma*,
   *Parkinson disease*, *glomerulonephritis*, *adult-onset Still disease* returns **zero hits in
   every ECW wiki page**.
2. **The CF→ECW crosswalk does not map them.** `PracticeForceOneCFtoECWCrosswalk` — created under
   founder directive 2026-07-16 precisely so CF work could be credited against ECW findings — lists
   platform screens (EncounterCF → CL-3/4/5/9, Patient ChartCF → CL-2/FO-1/FO-16). **No condition
   template appears in the crosswalk**, meaning none of them closes an ECW finding.
3. **The scale does not match.** 269 survey findings and a 250-screen parity target versus ~1,700
   clinical definitions.

**What the survey actually implied for clinical documentation** was depth in *one* place: the
progress note (`ECW-CL-3`, `CL-4` HPI, `CL-9` assessment/plan) — eCW's own model, where a physician
documents inside the note and uses templates *within* it, rather than navigating to a separate
per-disease screen.

So the condition corpus is best described as an **extrapolation from the parity directive rather
than a finding of the survey**: "close ECW parity" was read as "cover every specialty and condition
an EHR might have," when the survey itself had enumerated 269 specific screen behaviours. The
survey's own answer to "what clinical documentation does eCW have" was *the progress note and its
structures* — which is also, not coincidentally, where these forms would have to bind to become
useful.

---

## What real purpose do they satisfy at a production family practice?

Classifying the 1,684 clinical forms by whether a **family practice documents that work in-house**
or **refers it out** (the specialist documents it in their own system):

| Category | Forms | Share of clinical |
|---|---|---|
| Family-practice documentable (Family Medicine, Primary Care, Pediatrics, Preventive, Geriatrics, Behavioral Health, Clinical, Women's Health, OB/GYN, Urgent Care, Sports/Occupational Med) | **463** | **27%** |
| Referral-out specialties (Oncology families, Cardiology/EP, Nephrology, Rheumatology, GI, Pulmonology, ID, the surgical specialties, Neonatology, Critical Care, Radiology, Transplant…) | **741** | **44%** |
| Unclassified / mixed (Dermatology, Allergy & Immunology, Emergency Medicine, Addiction Medicine, compound labels…) | 480 | 29% |

**About three of every four clinical forms describe work a family practice does not document.** A
family physician refers a suspected ankylosing spondylitis to rheumatology; the rheumatologist
documents it in their own record. A melanoma-oncology template has no user in a family clinic.

**And the relevant quarter is itself duplicated.** Within the 463 family-relevant forms:
*Annual Wellness Visit* appears twice, *After Visit Summary* and *After-Visit Summary* both exist,
as do *Acute Care Visit* / *Acute/Sick Visit* and *Adult Preventive Care* / *Adult Preventive
Visit*.

Corpus-wide (excluding boards): **256 labels collide after normalization, accounting for 354
redundant entries — 18% of the catalog.** The worst are not cross-specialty legitimacy but plain
duplication:

| Count | Label | Groups |
|---|---|---|
| 6× | Bladder Cancer | Oncology, Urology Oncology, Urology |
| 5× | Epilepsy | **Neurology (all five in one group)** |
| 5× | Prostate Cancer | Medical Oncology, Oncology, Urology, Urology Oncology |
| 5× | Parkinson Disease | Neurology |
| 4× | Hepatitis B | Gastroenterology, Infectious Disease, Hepatology |
| 4× | Gestational Diabetes | OB/GYN / Endocrinology, OB/GYN, Obstetrics |

**The fair answer to "what real purpose."** Two things it genuinely bought, and one it did not:

- **It matured the runtime.** Authoring ~1,700 clinical shapes forced the CF engine through most of
  its field types and layouts. Under "the runtime is the product," that was real value — and the
  runtime is in good shape as a result.
- **It is a content head-start.** The domain content is written. If ~40 family-practice
  presentations were curated out of it, bound to the encounter and triggered by diagnosis, that is
  a genuine accelerator.
- **It does not currently serve a production family practice at all.** 0% can save; 73% describe
  another specialty's work; 18% are duplicates. A family clinic going live tomorrow would use
  none of it as-is.

**Implication for sequencing.** Curating ~40 bound, triggered family-practice templates would serve
a production family clinic better than 1,700 unbound ones — and would take a fraction of the effort
already spent. Breadth is not the constraint; wiring and curation are.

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

- The binding audit is a **stratified sample of 120**, not all ~1,690 clinical forms. The signal is
  strong (0/120 writable, 116/120 with no binding at all) but the exact full-corpus percentage is
  not measured.
- **"Why they exist" is now sourced, but partly by absence.** The directives are quoted from the CF
  master table and `AGENTS.md`; the claim that nothing asked for the individual condition forms
  rests on *searching* the directives, the CF table, the ECW ledger and the CF→ECW crosswalk and
  finding no such row. Absence of a record is not proof that no verbal decision was made — if one
  was, it is not written down anywhere I can find, which is itself the point.
- The **family-practice / referral-out split is my clinical classification** of 162 `navGroup`
  values, not a clinician's. The 27/44/29 split would shift somewhat under a different assignment;
  the "majority is referral-out" conclusion is robust to reasonable reassignment, the exact
  percentages are not.
- Duplicate detection normalizes case and punctuation, so it counts *near*-identical labels. Some of
  the 256 collisions are legitimate cross-specialty entries (a shared "Prostate Cancer" in Urology
  and Oncology); the five `Epilepsy` forms inside a single Neurology group are not.
- This page describes **build 1964**. The corpus changes frequently; re-measure before acting.

Related: [PracticeForceOne Platform Architecture](PracticeForceOnePlatformArchitecture) ·
[PracticeForceOne Platform Architecture Guide](PracticeForceOnePlatformArchitectureGuide)
