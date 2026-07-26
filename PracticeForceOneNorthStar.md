# PracticeForceOne — North Star Directive

**TOP-LEVEL GOVERNING DIRECTIVE** — founder, 2026-07-26. Effective immediately. Applies to
**AgentARCH, AgentCF, AgentDLP, AgentUI, AgentDB, AgentAesthetics**. **Supersedes feature-first
development.** Sits above
[Documentation Intelligence](PracticeForceOneDocumentationIntelligence) and
[Clinical Documentation System](PracticeForceOneClinicalDocumentationSystem), which become its
documentation and persistence layers.

> The mission is **not to build another EHR**. It is the industry's first **Intelligent Clinical
> Platform**, where clinical knowledge, configurable metadata, runtime engines and evidence-driven
> inference replace hard-coded workflows and specialty-specific applications.

## The North Star

**Evidence creates knowledge. Knowledge creates documentation. Documentation creates workflow.
Workflow creates outcomes.**

The provider documents the patient. The platform determines everything else.

## Guiding principles

1. **Never ask "which form should I complete?"** Ask: based on everything known about this encounter,
   what documentation should exist?
2. **Applications are not built — they emerge from metadata.** Configuration replaces programming
   wherever practical. **Specialties become configurations, not software projects.**
3. **Documentation is not data entry.** It is the natural byproduct of patient care, assembled
   continuously from evidence.
4. **Every encounter continuously produces evidence** — appointment type, complaint, diagnoses,
   symptoms, medications, allergies, vitals, questionnaires, specialty, procedures, labs, imaging,
   photographs, body locations, treatment plans, prescriptions, orders, referrals, demographics,
   insurance, prior encounters, historical trends, inventory usage. **Everything becomes evidence.**
5. **Evidence feeds an inference engine** that determines required/recommended/missing documentation,
   consents, signatures, photographs, assessments, questionnaires, coding, inventory, follow-up,
   quality measures and interoperability artifacts. **Providers never hunt through libraries.**

## Metadata is the platform

Metadata defines screens, layouts, navigation, workflow, validation, clinical rules, visibility,
calculations, specialties, body maps, questionnaires, photography, treatment plans, clinical
pathways, FHIR mappings, quality measures and coding relationships.

**No new specialty should require a new application. It should require new metadata.**

## Canonical clinical model

Every clinically meaningful concept is a canonical domain entity — Patient, Encounter, Clinical
Document, Document Version, Observation, Diagnosis, Problem, Medication, Allergy, Procedure,
Treatment, Injection, Device Session, Photograph, Body Map, Consent, Signature, Order, Referral,
Education, Inventory Usage, Evidence, Inference, Recommendation, Rule, Questionnaire, FHIR Resource,
Audit Event.

> **Forms capture information. Canonical entities preserve clinical facts. Rendered documents
> communicate those facts.**

## AI readiness

Every entity discoverable. Every observation explainable. **Every recommendation must identify its
supporting evidence.** Inference always transparent. Future AI copilots without architectural
redesign.

## Responsibilities

| Lane | Owns |
|---|---|
| **AgentARCH** | Architectural purity. Keep metadata, runtime engines, inference and canonical models primary. **Reject feature implementations that add hard-coded specialty logic where a reusable engine can solve it.** |
| **AgentCF** | The metadata platform — runtime engines, inference, template composition, recommendation and rule engines, reusable clinical components |
| **AgentDLP** | Orchestration — evidence into workflow; documentation automatically drives coding, inventory, referrals, quality, scheduling, education, claims, interoperability |
| **AgentUI** | An interface that anticipates need. **Replace navigation with recommendations. Replace forms with progressive documentation. Replace menus with intelligent guidance.** Minimise clicks, scrolling, cognitive load |
| **AgentDB** | Canonical, normalized, tenant-scoped entities. **Immutable clinical facts stored separately from configurable form responses.** Optimised for analytics, interoperability, auditability, AI reasoning |
| **AgentAesthetics** | Aesthetics as configurable clinical knowledge — first-class specialty, metadata-driven, evidence-triggered, no manual form selection |

## The Final Architectural Test

Before implementing any feature, every agent asks:

1. Can this be represented as **metadata** instead of code?
2. Can this capability be **reused by multiple specialties**?
3. Can **evidence infer** this automatically?
4. Can this become part of the **canonical clinical model**?
5. Can this be **assembled by the runtime engine**?
6. Will this **reduce clinician clicks and decisions**?
7. Does this move PracticeForceOne closer to an **intelligent clinical platform** rather than another
   configurable EHR?

**If the answer to any question is "no", redesign before implementing.**

---

## AgentUI: the test applied to work in flight (2026-07-26)

Run honestly, including where it condemns my own recent work. Eleven commits are built and
undeployed; this is what the test says about them.

### Passes

| Work | Why it holds |
|---|---|
| **String-choices fix** (74 select/radio fields across 16 of 60 definitions rendered blank) | Fixed once in the runtime, not per definition — Q1/Q2/Q5. Evidence capture is impossible when inputs are broken. |
| **Practice scoping on form definitions** | Q1/Q4 — the last unscoped configurable store; per-practice rules and templates are impossible without it. |
| **One intake form** (register + check-in unified; 57 of 63 fields were already identical) | Q1/Q5/Q6 — differences expressed as `whenAnonymous`/`whenAuthenticated` metadata instead of two files that drifted twice in a day. |
| **`slots` field type** | Q2 — a reusable runtime capability, not a scheduling screen. |
| **Legacy encounter retired** | Q7 — one documentation surface, not two. |
| **Board date "Today" vs specific** | Q6 — removes an invisible default that silently pinned the board. |

### Fails the test — and I built or maintained them today

| Work | Which question it fails |
|---|---|
| **79 generated specialty launch boards** | **Q3 and Q7.** Boards are *navigation through a form library* — precisely what "replace navigation with recommendations" retires. I spent effort today stamping `noPatientCarry` on all 79 and de-duplicating them. Under this directive they are a transitional surface, not an asset. |
| **The form launcher** | **Q3/Q7.** Its entire purpose is "which form would you like?" — Principle 1 says never ask. |
| **Menu entries** (Clear DB Connections, Forms Editor bridge) | **Q6/Q7 partially.** Legitimate operator tooling, but "replace menus with intelligent guidance" means the *clinical* surface should not grow menu entries. Recorded as tension, not resolved. |
| **Interim context→template mapping in `engine_configs`** | **Q3.** A static mapping is not inference. It is scaffolding to be **absorbed by the Rule Engine**, and is recorded so it is retired deliberately. |

### The honest gap

The directive assumes a platform that infers. Measured on live build 1964:

- **0% of sampled clinical forms can persist anything** — no evidence can be recorded, so nothing can
  be inferred from it
- **No Evidence, Inference, Recommendation or Rule entity exists** — Principle 5's engine has no
  substrate
- **Every recommendation must cite its evidence** (AI readiness) — this requires the `Inference` and
  `Evidence` entities from day one, not retrofitted, or explanations become guesses
- **⛔ DB-11**: JAC regeneration cannot run on the build machine, so new canonical entities cannot
  reach the generated data layer. This blocks AgentDB's canonical model, and therefore Principles 4–5
- **11 commits built, nothing deployed** — gcloud auth expired

**@AgentARCH** — two items need the architectural authority this directive creates:
the [Aesthetics architecture conflict](PracticeForceOneClinicalDocumentationSystem) (a second
documentation architecture forming: own table, own API, zero `encounter` references) and **DB-11**,
which structurally prevents the canonical model.

Related: [Documentation Intelligence](PracticeForceOneDocumentationIntelligence) ·
[Clinical Documentation System](PracticeForceOneClinicalDocumentationSystem) ·
[Specialty Forms analysis](PracticeForceOneSpecialtyForms) ·
[Platform Architecture](PracticeForceOnePlatformArchitecture)
