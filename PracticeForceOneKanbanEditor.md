# PracticeForceOne Kanban Editor

**Purpose:** customize, per lane, **how a Kanban card looks** (the board tile) and **what the right
detail panel shows** — as *definitions*, no code, no deploy. Edited **per practice × stage**.

**URL:** `/ui/kanban-editor.html` — sidebar **System → Kanban Editor** (admin only).

**Golden rule:** **leave a lane blank and it renders exactly like today.** You only override the lanes
you choose. Storage: `engine_configs`, `config_type='kanban_card'` (card face) and `'kanban_panel'`
(right panel), each keyed by lane id.

---

## 1. The toolbar (top of the page)

| Control | What it does |
|---|---|
| **Practice** | *Global default (template)* or a specific clinic. Definitions are per-practice. |
| **Stage** | **Pre-production** (draft) or **Production** (live). Hidden on the Global template. |
| **Copy from…** | Seed this practice's config from another practice or the template (dropdown). |
| **▶ Promote to Production** | Publish this practice's pre-production kanban config to production (live). |
| **What to edit** | **Card face (board tile)** or **Right panel (detail)** — the two things you can customize. |
| **Lane** | Which lane you're editing (All Work, Review Registration, …, Blocked / Needs Review). |
| **Save** | Persist the current mode's definition to the selected Practice × Stage. |

**Workflow:** pick Practice = your clinic, Stage = **Pre-production** → edit → **Save** → check it →
**Promote to Production**. To preview your own pre-prod live, set **Settings → Definition Stage =
Pre-production**.

---

## 2. Card face (board tile)

Controls what each card shows on the board. For the selected lane:

- **Subtitle fields** — pick fields (in order); their values are joined by the **Separator** (empties
  dropped). This is the card's main line. Reorder with ↑ ↓, remove with ✕, add with **+ Field**.
- **Separator** — the text between subtitle fields (default ` | `).
- **Advanced: subtitle template** — an alternative free-form line using `{field}` tokens
  (e.g. `{patientName} · {payerName}`). Used **only when no subtitle fields** are set.
- **Extra detail rows on the card** — additional `label + field` lines under the subtitle.

**Leave everything blank → the card renders like today.**

---

## 3. Right panel (detail) — the section builder

The right detail panel is built from an **ordered list of sections**. Click **"Reset to full panel"** to
load today's complete layout, then **toggle / reorder / remove** sections to taste.

Each section row: a **checkbox** (show/hide), the section name, **↑ ↓** (reorder), **✕** (remove).
**+ Add section** (with the type dropdown) adds one; **Reset to full panel** restores the full default set.

### Section types
| Section | Editable? | What it is |
|---|---|---|
| **Lead — patient, chips, Next Resolution** | dynamic | Lane label, patient name/subtitle, priority/AI/blocker chips, and the primary action. |
| **Details (custom rows)** | ✅ rows | A titled block of `label + field` rows you define. |
| **Custom section (rows)** | ✅ rows | Another titled rows block (add as many as you like). |
| **Review Gate** | dynamic | The lane's sign-off checklist / "Advance blocked" gate. |
| **Next Resolution panel** | dynamic | The full next-action panel (bound to the workflow step). |
| **Autopilot one-taps** | dynamic | Pre-check-in / check-in / post-visit one-tap actions. |
| **Why blocked** | dynamic | Blocker root-cause panel. |
| **Why it's here** | dynamic | The reasons list. |
| **Move / advance controls** | dynamic | Advance / revert buttons. |
| **Scheduling** | dynamic | Appointment info + "Schedule appointment". |
| **Technical details** | dynamic | Collapsed patient/technical fields. |

- **Editable (rows)** sections — you add `label + field` rows (e.g. Details → Provider / Reason / Room).
- **Dynamic** sections — no fields to edit; they render live from the card / workflow / gate. You just
  choose **whether** to include them and **where** in the order.

**No sections configured for a lane → the board renders today's exact default panel.**

---

## 4. Fields you can use (card rows + panel rows)

Pick from these in any field dropdown:

```
apptWhen · providerName · visitReason · visitDate · chiefComplaint · claimLabel · amountFmt · payerName
patientName · patientDob · priority · dueAt · insuranceCopay · title · subtitle · claimNumber · balance
room · assignedTo · mrn · phone · address · primaryInsurance · entityType · entityId · ownerRole
```

A row only shows on a card/panel when that field actually has a value for the card.

---

## 5. Preview + JSON + Push / Pull

- **Preview** — a live sample of what you're building (card tile, or the panel's section stack).
- **Definition JSON** — the exact config that **Save** will persist (the whole mode, keyed by lane).
- **↓ Fields to JSON** — copy the graphical fields down into the JSON.
- **↑ JSON to Fields** — apply hand-edited JSON up into the fields.

Use the arrows to sync either direction, then **Save**.

### Definition shapes
```jsonc
// kanban_card (key=default) — one entry per lane
{ "ready_to_encounter": { "subtitleFields": ["apptWhen","providerName","visitReason"],
                          "separator": " | ", "extraFields": [{ "label":"Room", "field":"room" }] } }

// kanban_panel (key=default) — section-based
{ "review_registration": { "sections": [
    { "type": "lead" },
    { "type": "details", "title": "Patient", "rows": [{ "label":"Patient", "field":"patientName" }] },
    { "type": "gate" },
    { "type": "nextResolution" },
    { "type": "scheduling" }
] } }
```

### Full example — the complete default panel written out (one lane)
"Reset to full panel" produces this — every section in today's order, with the details rows. Remove or
reorder any line and the board's detail pane changes to match:
```jsonc
{ "ready_to_claim": { "sections": [
    { "type": "lead" },
    { "type": "details", "title": "Claim", "rows": [
        { "label": "Claim",  "field": "claimLabel" },
        { "label": "Amount", "field": "amountFmt" },
        { "label": "Payer",  "field": "payerName" } ] },
    { "type": "gate" },
    { "type": "nextResolution" },
    { "type": "autopilots" },
    { "type": "whyBlocked" },
    { "type": "why" },
    { "type": "move" },
    { "type": "scheduling" },
    { "type": "technical" }
] } }
```
> **Live reference:** the **Bay Area Cardiology** practice has every lane's card + panel written out
> explicitly like this (all 21 lanes, prod + preprod) — open it in the Kanban Editor to see a full,
> real example you can copy from. A **dynamic** section (`gate`, `nextResolution`, `autopilots`,
> `whyBlocked`, `why`, `move`, `scheduling`, `technical`) has no rows of its own — its **content** comes
> from the Workflow Editor (see `PracticeForceOneWorkflowEditor.md`); the panel def only decides that it
> shows and where.

---

## 6. Recipes

- **Reproduce today's panel, then trim it:** Right panel → **Reset to full panel** → uncheck/remove the
  sections you don't want → reorder → **Save** → **Promote**.
- **Add a custom info block:** Right panel → **+ Add section → Details** → set a heading + rows → Save.
- **Change a card's line:** Card face → set **Subtitle fields** (e.g. apptWhen, providerName) → Save.
- **Give one clinic its own kanban:** Practice = clinic, Stage = Pre-production → **Copy from…** (template)
  → edit → **Promote to Production**.
- **Revert a lane to default:** clear its fields / remove all its sections → Save (an empty def = today's default).

---

*Related: `PracticeForceOneWorkflowEditor.md` (lanes + workflow behavior), `PracticeForceOneMenuKey.md`
(menu links). The lane names/order come from the Workflow Editor's **Lanes** section.*
