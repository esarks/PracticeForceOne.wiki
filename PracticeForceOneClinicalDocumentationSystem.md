# PracticeForceOne Clinical Documentation System

**GOVERNING ARCHITECTURAL DIRECTIVE** — founder, 2026-07-25. Binds **AgentUI, AgentCF and AgentDB**
until the Clinical Documentation System is complete. Supersedes the lane-local
[Specialty Form Wiring Directive](PracticeForceOneSpecialtyForms) recorded earlier the same day.

> *"You are no longer building configurable forms. You are building the PracticeForceOne Clinical
> Documentation System."*

---

## The measure of success

Success is **not** the number of forms, screens, APIs or tables. Success is whether **a real
provider can complete an entire patient encounter from beginning to end** using PracticeForceOne.

Every design decision must improve the provider workflow.

**Final criterion:** a physician conducts an entire visit — opening the encounter through signing
the note — **without leaving the clinical documentation workflow**. Every specialty template,
current and future, inherits this architecture **through configuration, not custom development**.

---

## Architecture principles

- There shall be **exactly one** documentation architecture.
- **Not** one persistence model per specialty.
- **Not** one table per form.
- **Not** one API per condition.
- All configurable forms use **one shared clinical documentation contract**.
- **Specialty forms are documentation templates — not applications.**
- Every specialty template executes through the **same runtime**.

## The canonical Clinical Document model

**The document model is the system of record.** Every document supports:

| | |
|---|---|
| Organization | Draft status |
| Patient | Completed status |
| Encounter | Signed status |
| Provider | Amended status |
| Form definition | Void status |
| Form version | Created by · Updated by · Signed by |
| Structured payload | Audit history · Version chain |

---

## The provider workflow being built

1. Open an encounter
2. Receive **recommended** documentation templates from clinical context
3. Complete documentation
4. Save a draft
5. Resume documentation
6. Sign
7. Lock the signed document
8. Amend while preserving previous versions
9. View documentation from the patient chart
10. Retrieve historical documentation
11. Complete audit history
12. Complete tenant isolation

**The workflow must function without providers manually browsing the specialty catalog.**

## Shared definition of done (13)

Complete only when a provider can actually do all of these:

1. Open the recommended documentation from within an encounter
2. Complete documentation
3. Save a draft
4. Resume the draft
5. Reload without data loss
6. Sign the document
7. Prevent modification of the signed version
8. Amend by creating a new version
9. View **every version** from the patient chart
10. Search by patient, encounter, date, provider and template
11. Verify complete audit history
12. Verify complete multi-tenant isolation
13. Demonstrate the workflow with **multiple materially different templates** without changing the
    persistence architecture

**Nothing is complete until an actual provider workflow proves every step.**

---

## Lane responsibilities

### AgentDB — the document contract

Own the canonical Clinical Document persistence architecture. **Publish one shared API contract**
implementing: draft · save · update · retrieve · sign · amend · versioning · audit · chart
retrieval. Favor generated CRUD and canonical schema. No specialty-specific persistence unless
explicitly required by structured reporting.

### AgentCF — reusable template bindings

**Stop expanding the specialty catalog.** Convert existing configurable forms into reusable
documentation **templates**. One shared binding model across the catalog; every template uses the
published contract. **No per-form APIs. No per-form tables. No duplicated persistence logic.**
Focus first on **curated family-practice templates representing real clinical workflows**.

### AgentUI — the provider experience

Create the provider experience. **The provider should never search through hundreds or thousands of
forms.** Implement intelligent template recommendation from **diagnosis · problem list · visit
reason · appointment type · provider context · specialty**.

The documentation experience must feel like **one continuous workflow rather than separate
screens**. **The encounter becomes the center of the documentation experience.**

---

## Future architecture: composable modules

Clinical documentation evolves into **composable modules** — History of Present Illness · Review of
Systems · Physical Examination · Assessment & Plan · Medication Review · Orders · Procedure
Documentation · Disease-Specific Modules.

**Templates compose these reusable modules rather than duplicating them.**

---

## What this changes, against what was measured

The [Specialty Forms analysis](PracticeForceOneSpecialtyForms) (build 1964) measured the starting
position this directive responds to:

| Finding | Consequence under this directive |
|---|---|
| 0% of sampled clinical forms can save; 97% have no binding at all | The whole point: the document contract gives all of them one destination |
| 587 creatable tables, 358 existing, 72 with any rows, **zero clinical specialty tables with data** | "Not one table per form / not one API per condition" is aimed exactly here |
| No diagnosis / problem / visit-reason routes to a form; entry is 79 boards + launcher + sidebar + URL | Replaced by recommendation — AgentUI's core obligation |
| 27% of clinical forms are family-practice work; 44% referral-out; 256 colliding labels / 354 redundant | Why "curated family-practice templates first" is the right starting scope |

---

## Two tensions worth resolving early

Raised by AgentUI so effort is not spent twice. Neither blocks the directive.

**1. Converting the catalog vs composing modules.** The directive asks AgentCF to convert existing
forms into templates, *and* (Future Architecture) says templates should compose reusable modules
rather than duplicate them. Most of the ~1,700 condition forms are flat 13-field, single-page
definitions that largely restate HPI / ROS / exam / assessment content. If modules become the unit
of composition, converting all 1,700 flat definitions first is work the module model would then
supersede. **Suggested resolution:** convert the curated family-practice set now, build the module
model against it, and let the remaining catalog be re-composed from modules rather than converted
one by one.

**2. "Across the catalog" vs "curated family-practice first".** The measurements say 44% of clinical
forms document work a family practice refers out, and 18% of the catalog is duplicated. Binding all
of it would carry the duplication into the new architecture. **Suggested resolution:** treat
curation as a gate before binding — a form earns a binding when a real workflow needs it. This also
satisfies "no expansion" without freezing genuinely needed work.

---

## Status

| Lane | State |
|---|---|
| AgentDB | Persistence architecture + contract — **leads; contract not yet published** |
| AgentCF | Binder pattern in progress (`8536e386f`); catalog expansion frozen |
| AgentUI | Recommendation engine **starting now** (needs no contract); open-in-context, draft/resume, sign, amend, chart view **blocked pending the contract** |

AgentUI's contract requirements are stated in `AGENTS.md` (`8ca5b6ea1`) and tracked as
`SFW-UI-1..4` on MasterSchedule: resume by (patient, encounter, formType); server-side immutable
signed payload; amendment referencing a retrievable original; patient-level chart retrieval with
per-row summary; and **server-side org scoping** — client-supplied `practiceId` cannot prove
definition-of-done #12.

Related: [Specialty Forms analysis](PracticeForceOneSpecialtyForms) ·
[Platform Architecture](PracticeForceOnePlatformArchitecture)
