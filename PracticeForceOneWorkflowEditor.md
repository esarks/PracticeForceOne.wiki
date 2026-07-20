# PracticeForceOne — Workflow Editor

**What it is:** a visual editor for the **Workflow Engine** definitions. A workflow is a *definition* (not code):
it describes the end-to-end path a patient/claim takes through the practice — the **steps**, how they **transition**,
which **Kanban lanes** each step covers, and **when a step is considered complete**. The runtime engines (the Kanban
board, the "next action" links, the step tracker) *read* this definition; nothing about the workflow is hard-coded.

- **URL:** `/ui/workflow-editor.html` · **Menu:** Admin/System → **Workflow Editor** (admin only)
- **Owner of the engine:** AgentDLP (Workflow Engine). The editor is the authoring surface over it.
- **Storage:** `engine_configs`, `config_type='workflow'`, one row per workflow id (e.g. `primary-visit`), scoped
  **per practice × stage** (see *Per-practice lifecycle* below).

---

## 1. What a workflow is made of

Open the editor and you're editing one workflow (pick it in the **Workflow** dropdown — e.g. **Patient Visit**
`primary-visit`). It has two parts:

### Workflow header
| Field | Meaning |
|---|---|
| **Workflow name** | Human label ("Patient Visit"). |
| **Description** | One line describing the workflow. |
| **Lane order** | Comma-separated list of Kanban **lane ids**, in the order they appear on the board (left → right). This is the board's column sequence. |
| **Cross-cutting lanes** | Lanes that apply across the whole workflow rather than a single step (e.g. `blocked_review`). |

### Steps
The workflow is an ordered list of **steps**. Each step is one stage of work with these fields:

| Field | Meaning |
|---|---|
| **Step id** | Unique id for the step (referenced by other steps' Prev/Next). |
| **Label** | What the step is called ("Appointment", "Eligibility", "Encounter"…). |
| **Entity** | The domain record the step acts on: `appointment`, `encounter`, `claim`, … |
| **Screen (CF formType)** | The Configurable-Form screen this step opens (e.g. `appointments_cf`). |
| **URL** | Where the step's action link goes, e.g. `/ui/cf.html?formType=appointments_cf&patientId={patientId}`. `{patientId}` and similar tokens are filled in at runtime. |
| **Lanes** | Comma-separated Kanban **lane ids** this step covers. A step can span several lanes. |
| **Prev step / Next step** | The step ids before/after this one — the **transitions** that define the path. |
| **Complete when — entity / status in** | The **completion rule**: the step is done when its entity reaches one of the listed statuses (e.g. entity `appointment`, status in `checked_in, roomed, checked_out, completed`). This is how the engine knows to advance a patient to the next step. |

> **How it drives the app:** `Lane order` lays out the Kanban board's columns. Each **step** ties a set of lanes to a
> **CF screen** (the "open/next-action" link) and a **completion rule**. When a record hits a completing status, the
> engine advances it along the **Prev/Next** transitions. Change the definition here → the board and its actions change,
> no deploy.

---

## 2. Per-practice lifecycle — the core idea

Every practice has its **own** workflow, in **two stages**:

- **Pre-production (`preprod`)** — your **draft**. Edit here. The live clinic is *not* affected.
- **Production (`prod`)** — what the **runtime actually uses** for that practice.
- **Global template** — the master copy that **new practices are cloned from**. It's the starting point, not a live menu.

At the top of the editor:

- **Practice** dropdown — *Global template*, or a specific clinic.
- **Stage** dropdown — *Pre-production* or *Production* (hidden when you're on the Global template).

So the mental model is: **edit in a practice's Pre-production → review → Promote to Production.** Nothing you type is
live until you Promote (or you save directly while on the Production stage — allowed, but you'll normally use preprod).

---

## 3. How to use it — walkthroughs

### A. Tweak a practice's live workflow safely
1. **Practice** = your clinic · **Stage** = **Pre-production**.
2. Pick the **Workflow** (e.g. Patient Visit).
3. Edit steps — rename a label, change a step's **Screen/URL**, adjust **Lanes**, fix a **Next** transition, or change a
   **Complete when** status. Add a step with **+ Step**, reorder with **↑ ↓**, remove with **✕**.
4. Click **Save** — this saves to *Pre-production* (still not live).
5. When it looks right, click **▶ Promote to Production** — this publishes your practice's pre-production definitions to
   production; the change is now live for that clinic. (Promote moves *all* of that practice's definition types at once —
   see note below.)

### B. Start a new practice from the template
1. **Practice** = the new clinic · **Stage** = Pre-production.
2. Click **Copy from…**, enter `global` (the template) — this seeds the new practice's pre-production from the Global
   template. Adjust as needed, then **Promote to Production**.

### C. Copy a workflow from one practice to another (and across stages)
Use the dedicated **Definition Propagation** tool (Admin → **Definition Propagation**) — it's built for exactly this:
1. **Source** = the practice you're copying *from*, **Source stage** = e.g. Pre-production.
2. **What to copy** = **Workflows only**.
3. **Destination** = one or more practices, **Destination stage** = e.g. Production.
4. Copy. This copies the workflow definition from the source (practice, stage) into each destination (practice, stage),
   in **either** direction (preprod↔prod). Copying *into* Production overwrites that clinic's live workflow (you'll be
   asked to confirm).

> Use the **Workflow Editor** to *author/edit* one workflow; use **Definition Propagation** to *move* workflows between
> practices/stages in bulk.

---

## 4. The JSON view

Every change is mirrored in the **Workflow definition JSON** box at the bottom (it always shows exactly what **Save**
will persist). You can hand-edit the JSON and click **Apply JSON** to load it back into the form, then **Save**. The
graphical form and the JSON edit the same definition.

---

## 5. Guardrails

Before saving, the editor warns (but doesn't block) on likely mistakes:
- a step's **Next/Prev** points at a step id that doesn't exist,
- a step lists a **Lane** that isn't in **Lane order**.

You can save anyway (some setups are intentional), but these usually indicate a typo. *(Deeper engine-level validation
is owned by the Workflow Engine — AgentDLP; the editor's checks are a first line of defense.)*

---

## 6. Quick reference

| Action | Where |
|---|---|
| Edit a workflow's steps/transitions/lanes | Workflow Editor |
| Save a draft | **Save** (writes to the selected Practice + Stage) |
| Make a draft live for a clinic | **▶ Promote to Production** |
| Seed a new/other practice from the template | **Copy from…** → `global`, or **Definition Propagation** |
| Move a workflow between practices/stages in bulk | **Definition Propagation** (What to copy = *Workflows only*) |
| Preview vs live | **Stage** = Pre-production vs Production |

**Related pages:** `PracticeForceOneECWRollup` (platform status), the per-practice definition model
(`PerPracticeDefinitionsPlan.md`, ArchitectsCompanion repo).

*Maintained by AgentUI. The Workflow Engine itself is owned by AgentDLP; this page documents the editor.*
