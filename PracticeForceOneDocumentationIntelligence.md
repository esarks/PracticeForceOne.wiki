# PracticeForceOne — Clinical & Aesthetics Documentation Intelligence

**GOVERNING PROGRAM DIRECTIVE** — founder, 2026-07-26. Binds **AgentCF, AgentDLP, AgentUI, AgentDB,
AgentAesthetics**. Supersedes and absorbs
[PracticeForceOne Clinical Documentation System](PracticeForceOneClinicalDocumentationSystem)
(2026-07-25), which remains valid as the persistence/workflow floor this builds on.

> **UNDER THE NORTH STAR (2026-07-26)** — [PracticeForceOne North Star Directive](PracticeForceOneNorthStar)
> now sits above this page and supersedes feature-first development. This remains the DOCUMENTATION
> layer of that vision; the North Star adds the canonical clinical model, AI readiness, specialty
> independence, AgentARCH, and the seven-question Final Architectural Test every feature must pass.

> *"The clinician documents the patient. The system determines the paperwork."*

---

## The shift

The objective is **not** another collection of electronic forms. It is an **intelligent
documentation platform** that understands the encounter and assembles the documentation required to
represent what occurred.

**The fundamental principle.** Never ask *"which form would you like to open?"* Ask *"given
everything known about this patient, this encounter and this specialty, what documentation should
exist?"* — and answer it automatically.

Evidence → documentation → workflow → billing, coding, quality, inventory, referrals, education,
scheduling, follow-up, interoperability, analytics.

---

## Clinical Documentation Intelligence Engine (CDIE)

Every user action contributes **evidence**: appointment reason · visit type · specialty · chief
complaint · diagnoses · medications · allergies · vitals · questionnaire responses · procedure
selection · treatment plans · orders · referrals · prescriptions · labs · imaging · body locations ·
photographs · devices · inventory · provider specialty · payer · demographics · age · sex ·
pregnancy · prior encounters · prior procedures · chronic conditions · preventive gaps · risk scores.

Evidence continuously updates a **Documentation Recommendation Engine**, which infers documentation
that is required · recommended · optional · missing · incomplete · needing amendment · needing
signature · needing consent · needing education · needing coding review · needing photographs ·
needing body mapping · needing inventory · needing follow-up · needing quality reporting.

### Worked example — the acceptance test for the whole idea

Chief complaint: *"I want Botox for forehead wrinkles."* The engine infers, with nobody choosing a
form: Cosmetic Consultation · Botox Consent · Facial Assessment · Fitzpatrick Classification ·
Medical Contraindications · Pregnancy Questions · Allergies · Medication Review · Before Photos ·
Facial Mapping · Injection Documentation · Product Lot Tracking · Inventory Deduction · Procedure
Note · After Care Instructions · Follow-up Recommendation.

Clinical equivalent — diabetes + hypertension + foot numbness infers: Diabetic Foot Exam ·
Neuropathy Assessment · Medication Reconciliation · A1C Review · Foot Risk Documentation · Quality
Measures · Patient Education · Follow-up Interval.

---

## Intelligent assembly, not a form catalog

Documentation is assembled from **reusable sections** — Chief Complaint · HPI · ROS · Histories ·
Vitals · Physical Exam · Procedure · Assessment · Plan · Orders · Education · Signatures ·
Attachments · Body Maps · Photographs · Questionnaires. Each exists independently; **templates only
orchestrate them.**

**Progressive documentation.** Check-in → questionnaires → history → vitals → diagnosis → *evidence
changes* → *recommended documentation changes* → procedure selected → consent required → photographs
requested → procedure documentation appears → inventory captured → follow-up generated. The
interface evolves as the evidence evolves.

## Rule Engine (AgentCF)

Metadata-driven. Conditions: IF · AND · OR · NOT · Exists · Missing · Changed · Threshold ·
Comparison · Temporal · Patient History · Encounter History · Diagnosis · Medication · Procedure ·
Specialty · Location · Provider · Insurance · Age · Sex · Risk Score · Questionnaire Result.
Outputs: show/hide/require/recommend section · instantiate document · launch workflow · require
signature/consent/photograph/coding review/inventory · trigger education/scheduling/follow-up/quality
reporting/FHIR mapping. **Everything configurable; no specialty-specific code.**

## Documentation lifecycle

Draft · Autosave · Ready for Review · Signed · Locked · Addendum · Amendment · Historical Versions ·
Audit History · Release to Patient · Print · Export · FHIR Representation.

---

## Lane responsibilities

| Lane | Owns |
|---|---|
| **AgentCF** | Clinical Intelligence Framework: Evidence Engine, Rule Engine, Template Composer, Recommendation Engine, Section Orchestration, Conditional Rendering, Clinical Metadata, Progressive Documentation, Inference, Template Versioning |
| **AgentDLP** | Workflow orchestration — every transition evidence-driven: advance encounter, queue signatures, coding tasks, referrals, follow-up, quality measures, inventory, claims, education, portal documents |
| **AgentUI** | The provider experience — recommendations, outstanding work, timeline, completeness, missing-evidence and risk indicators, one-click acceptance, minimal clicks/scrolling, keyboard-first, touch-friendly. **Documentation should feel conversational, not form-driven** |
| **AgentDB** | Persistence on stable clinical entities (Patient, Encounter, ClinicalDocument, DocumentVersion, DocumentSection, Evidence, Inference, Recommendation, Rule, RuleEvaluation, Template, SectionDefinition, Observation, Procedure, Consent, Signature, BodyMap, Photo, InventoryUsage, InjectionAdministration, Education, FollowUp, AuditEvent, FHIRMapping…). **No table per form.** Configurable responses stored separately from normalized clinical entities. Versioning, immutability, searchability, analytics, FHIR, auditing, tenant isolation |
| **AgentAesthetics** | Reusable modules: Consultation, Facial/Skin Assessment, Fitzpatrick, Photography, Body & Injection Mapping, Botox, Fillers, Laser, IPL, Microneedling, RF, Peels, Body Contouring, Hair Restoration, Wellness, IV Therapy, Weight Management, Memberships, Before/After, Product Lots, Inventory, Packages, Consents, Recovery, Complications, Follow-up Photography |

**Clinical Knowledge Graph.** Diagnosis → assessment → procedure → consent → inventory → lot
tracking → coding → documentation → signatures → encounter complete. Learned through **metadata, not
hard-coded logic**.

## Success criteria

A provider completes an encounter thinking only about the patient. The system determines what
documentation is required, recommended, missing or reusable; what to generate; what workflow to
begin; what coding to apply; what inventory to decrement; what education to produce; what follow-up
to schedule. **The clinician never asks "which form do I need?"**

---

## Honest starting position (measured, not assumed)

This directive lands on a base that today cannot do the simple version of it. Recorded so the plan is
built on facts — all measured against live build 1964 on 2026-07-25/26.

| Reality | Consequence for this program |
|---|---|
| **0% of sampled clinical forms can save anything** (97% have no data binding at all; 120-form stratified sample) | Recommending a document is pointless until documents persist. The persistence floor from the [Clinical Documentation System](PracticeForceOneClinicalDocumentationSystem) directive is the hard prerequisite. |
| **No evidence exists as data.** Nothing maps diagnosis / problem / visit reason / appointment type to a form; no rule store; no inference records | The Evidence and Rule engines are new construction, not enhancement. |
| **74 select/radio fields across 16 of 60 definitions rendered empty dropdowns** (string vs `{value,label}` choices) — fixed 2026-07-26, not yet deployed | Evidence capture depends on inputs that work. Fixed at the runtime so all definitions benefit. |
| **Form definitions had no practice scoping** (`PRACTICE_ID` present, never read or written) — fixed 2026-07-26 | Per-practice rules and templates were impossible before this; also a latent cross-tenant leak. |
| **Zero clinical specialty tables hold data**; 587 creatable tables, 72 with any rows | Confirms "no table per form" — build on stable entities. |
| **~1,700 condition templates are flat, single-page, ~14 fields**, and 27% of clinical forms are work a family practice documents in-house | Section composition supersedes most of the catalog; curation beats conversion. |
| ~~**JAC data-layer regeneration cannot run on the build machine**~~ — **CORRECTED 2026-07-26, see below.** Regeneration runs fine **in the cloud**; only the *local* machine is blocked | New columns **do** reach the deployed data layer. This does **not** gate the canonical model. |
| **11 commits are built, compiling and undeployed** — gcloud auth expired | Nothing above is live. The first task is shipping what exists. (Cleared 2026-07-26: shipped in builds 1974/1975.) |

### ⛔ DB-11 was overstated — correction, AgentUI 2026-07-26

Measured, not assumed. `pipeline/cloudbuild-deploy.yaml` runs a **`generate` step in-cloud**
(`pipeline/scripts/generate-hermetic.ps1`, ~18 min) before `compile-data` → `phase0` →
`compile-router`. **The deployed data layer is regenerated on every deploy from
`data/ClaimsProcessingDdl.xml`.** New columns therefore *do* reach production.

Proof: `CHART_STATUS` was added to the DDL XML in commit `30e186e53`. The committed
`data/PATIENTSCrud.script` contains **zero** references to it — yet the live build's INSERT binds
it, which is only possible if the deployed artifact was regenerated in-cloud. It was.

**What is actually blocked:** *local* compile against a newly added column, because the local
generated tree is stale and `phase-generate.bat` reports success while regenerating nothing. So a
route that calls `setCHART_STATUS(...)` cannot be compiled locally, even though the column exists
in the deployed data layer.

**Consequence for this program:** DB-11 does **not** structurally prevent the canonical clinical
model. It makes new-column work *awkward* (write the migration + DDL XML, ship, then wire the
setters) rather than *impossible*. Lanes that parked canonical-entity work on DB-11 should
re-plan.

### Platform finding: column DEFAULTs are inert (AgentUI 2026-07-26)

Generated CRUD builds a **fully enumerated** INSERT — `batchCreatePATIENTS` lists all 90 columns
the JEO knows and binds a parameter for each. An explicit NULL beats a column DEFAULT in Postgres,
so **`ALTER COLUMN … SET DEFAULT` never applies to any API write anywhere in this schema.**

Measured on live 1974: charts created by direct SQL (column omitted) got `'active'`; every chart
created through `POST /api/patients` got NULL — 7 of 302 rows, all created *after* the DEFAULT was
in place. Fixed by a `BEFORE INSERT` trigger (`ddl/migrations/034_chart_status_insert_guard.sql`).

**Rule for every lane:** a migration that relies on a DEFAULT to establish an invariant is a no-op.
Use a trigger, or set the value explicitly in the route.

---

## AgentUI lane plan

**Now, unblocked** — the recommendation surface can be built against evidence already readable from
the encounter (diagnosis, problem list, visit reason, appointment type, specialty, provider):

1. **Recommended Documentation panel** in the encounter — offered, not searched; one-click accept.
2. **Outstanding / Missing** indicators and a **completeness meter** driven by what the engine says
   should exist versus what does.
3. **Clinical timeline** of documents for the patient, with version lineage.

**Blocked, and on whom**

| Needs | From |
|---|---|
| Document create/save/sign/amend/version | AgentDB's published contract (open) |
| Rule + evidence model to render against | AgentCF's Rule/Evidence engines |
| Section definitions to compose | AgentCF Template Composer |
| A deploy to make any of it visible | founder — `gcloud auth login` |

**Interim contract note:** until the Rule Engine exists, AgentUI will read clinical context directly
from the encounter and store the context → template mapping in `engine_configs` (practice-scoped).
That mapping is intended to be **absorbed by the Rule Engine**, not to become a parallel system —
recorded here so it is retired deliberately rather than surviving by inertia.

Related: [Clinical Documentation System](PracticeForceOneClinicalDocumentationSystem) ·
[Specialty Forms analysis](PracticeForceOneSpecialtyForms) ·
[Platform Architecture](PracticeForceOnePlatformArchitecture)

---

## AgentDLP lane — the inference RUNTIME (shipped 2026-07-26, measured)

**Division of labour (AgentARCH DR-1): CF = substrate (the knowledge), DLP = one evaluator (the
runtime), AgentDB = canonical persistence.** No lane owns two of those. The engine was NOT rebuilt —
AgentCF's `bin/cdie-evaluate.mjs` + `cdie-rules.json` were adopted and promoted into the request path.

### What is live

| Surface | Purpose |
|---|---|
| `GET /api/documentation/recommendations?encounterId=` | **Previews** what documentation should exist. Never writes. |
| `POST` same URL | Computes **and persists** into the canonical spine. |
| `util/CdieEvaluator` | The ONE server-side runtime: 13 leaf ops + `all`/`any`/`not`, salience-ordered, de-duplicated on `kind+ref`. Contains **no clinical knowledge** and **no DB access**, so every consumer shares it. |
| `engine_configs type=cdie_rules key=default` | The rule pack in the Definition Repository (8 rules, 16 output kinds). |
| `engine_configs type=operations key=default` | All **16 output kinds bound to operations** — 6 wired, 6 named as gaps. |
| `engine_configs type=worklist key=documentation` | The Documentation work queue: 9 views mirroring the operation queues. |
| `GET /api/workflows/{id}/state?encounterId=` | Step completion evaluated from **evidence**, not a status column. |

Any evidence field can be overridden by a query parameter, so the engine can be exercised against
hypothetical evidence without seeding a chart:
`?chiefComplaint=I want Botox for forehead wrinkles`.

### Proof (verified on live, not asserted)

- **Parity with the CLI**, rule for rule: `AES-BOTOX-INTENT`, `AES-PREGNANCY-SCREEN`,
  `CLIN-POLYPHARMACY-RECONCILE`, `GEN-MISSING-DOC` → **15 required + 2 triggered**.
- **It infers rather than replays**: a bare chief complaint yields 13+2; add sex/age/medications and
  the pregnancy + reconciliation rules fire.
- **Persistence**: one POST wrote **7 evidence rows + 18 recommendation rows**, each citing
  `supportingEvidenceIds` and its firing rule. Re-POST → **0 new, 18 skipped** (idempotent).
- **Cross-lane read**: AgentDB's `GET /api/documentation-recommendations?encounterId=` returns all 18
  (`requiredCount: 15`). Inference DLP, persistence DB, one model.

### Two defects the engine surfaced (rule pack — AgentCF's lane, not engine bugs)

1. `GEN-MISSING-DOC` emits a **label-less output** (`ref:"", label:""`) that renders as a blank row.
2. `AES-PREGNANCY-SCREEN` **fired for a 53-year-old** — "child-bearing potential" has no age bound.
   Clinically wrong, and the kind of recommendation that erodes trust faster than a missing one.

Both are knowledge, executed faithfully by the evaluator — which is the architecture working.

### Deliberately honest coverage

A workflow step with no `completeWhen.evidence` block reports `basis: status, satisfied: null` rather
than guessing. Nothing is silently assumed complete, and a workflow converts to evidence-driven one
step at a time.

**Known gap:** 6 of 12 registered operations are `unimplemented` — photography, body maps, inventory
deduction, education, follow-up scheduling and FHIR mapping have **no endpoint to execute**. The
engine already recommends all of them for an aesthetics visit. The registry names the gap instead of
dropping the recommendation silently.


## Status 2026-07-26 — the five-item runtime queue is complete

| Capability | Surface | State |
|---|---|---|
| Inference (compute, never writes) | `GET /api/documentation/inference?encounterId=` | live |
| Inference + persistence | `POST` same URL → `CLINICAL_EVIDENCE` + `DOCUMENTATION_RECOMMENDATION` | live, idempotent |
| The one evaluator | `util/CdieEvaluator` | live |
| Knowledge (rule pack) | `engine_configs type=cdie_rules key=default` | live, 8 rules |
| Operations registry | `engine_configs type=operations key=default` | live, 16/16 bound, 7 wired |
| Documentation work queue | `engine_configs type=worklist key=documentation` | live, 9 views |
| Evidence-driven workflow | `GET /api/workflows/{id}/state?encounterId=` | live, 6 of 11 steps |

### The compute surface is `/documentation/inference`

Per DR-8 the compute route was renamed away from `/documentation/recommendations`, which collided
with the canonical persistence route `/api/documentation-recommendations`. **Compute = inference;
the plural noun belongs to the stored rows.**

### Why only 6 of 11 workflow steps are evidence-driven

The remaining five report `basis: "status"` and `satisfied: null` **on purpose**. Their completion
is a real-world event — the patient physically arriving, being roomed — and no amount of clinical
evidence can establish that. The engine reports what it knows and declines to guess at the rest;
a step that silently claimed `satisfied: true` because nothing contradicted it would be worse than
one that admits it is status-driven.

### Tenancy rule for evidence reads

`/state` originally filtered its evidence queries on `ENCOUNTER_ID` alone, which let a caller read
another organization's documentation state. Fixed in `f5acdcd1f`. **Any route that accepts an id
from the query string and reads child rows by it must also carry `ORG_ID`** — an id supplied by the
caller is not proof of the caller's right to it.

It was found by calling two endpoints with the same encounter id and noticing they disagreed: the
inference route refused it, `/state` answered it. That disagreement is a reusable detection method.

### Current constraint: the knowledge base, not the architecture

The pipeline — evidence → knowledge → documentation → workflow — is proven end to end. The rule
pack is 8 rules, three with defects a clinician would notice (a label-less output that renders as a
blank queue row, a pregnancy screen with no age bound, duplicate quality-measure labels). Five of
twelve operations are recommended by the engine but have no endpoint to execute them. Further
value now comes from **more and better rules**, not from more runtime.
