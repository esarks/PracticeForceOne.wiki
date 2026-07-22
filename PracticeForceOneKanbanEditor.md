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

### 2a. Card action buttons — `actions` object

The `actions` key in the lane definition controls every action button on the card face.
When `actions` is set, it replaces the hardcoded defaults; when omitted, defaults apply.

| Key | Type | What it controls |
|---|---|---|
| `next.label` | string | Override the primary button label only (API path/method kept from card builder) |
| `secondary[]` | array | Replace secondary action buttons. Each item: `{ label, href, showWhen?, hideWhen? }` |
| `backward` | object | Replace the "Back → …" button: `{ label, href }` |
| `showEvents` | boolean | Show/hide the **Events** button (default `true`) |
| `showJourney` | boolean | Show/hide the **Journey** button (default `true`; auto-hidden if no patientId) |

**`href` templates** — `{field}` placeholders are resolved from the card object at render time:
```
/ui/cf.html?formType=appointments_cf&recordId={appointmentId}&practiceId={practiceId}
```

**`showWhen` / `hideWhen`** — field name on the card; the button is shown only when that field is truthy (`showWhen`) or hidden when truthy (`hideWhen`):
```jsonc
{ "label": "Open Appointment", "href": "...", "showWhen": "appointmentId" }
{ "label": "Schedule Patient", "href": "...", "showWhen": "patientId", "hideWhen": "appointmentId" }
```

**Example — appointment lane with Modify button and no Journey:**
```jsonc
{
  "subtitleFields": ["apptWhen", "providerName", "visitReason"],
  "separator": " | ",
  "actions": {
    "secondary": [
      { "label": "Modify appointment",
        "href": "/ui/cf.html?formType=appointments_cf&recordId={appointmentId}&practiceId={practiceId}&label=Appointment&seed=/ui/form-configs/appointments-default.json",
        "showWhen": "appointmentId" }
    ],
    "backward": { "label": "Back → (Modify Appointment)",
                  "href": "/ui/cf.html?formType=appointments_cf&recordId={appointmentId}&practiceId={practiceId}&label=Appointment&seed=/ui/form-configs/appointments-default.json" },
    "showEvents": true,
    "showJourney": false
  }
}
```

---

## 3. Right panel (detail) — the section builder

The right detail panel is built from an **ordered list of sections**. Click **"Reset to full panel"** to
load today's complete layout, then **toggle / reorder / remove** sections to taste.

Each section row: a **checkbox** (show/hide), the section name, **↑ ↓** (reorder), **✕** (remove).
**+ Add section** (with the type dropdown) adds one; **Reset to full panel** restores the full default set.

### Section types
| Section type | Editable? | What it is |
|---|---|---|
| `lead` | ✅ controls | Lane label badge, patient name, priority/AI/blocker chips, primary action button. |
| `details` | ✅ rows | A titled block of `label + field` rows you define. |
| `custom` | ✅ rows | Another titled rows block (add as many as you like). |
| `gate` | dynamic | The lane's sign-off checklist / "Advance blocked" gate. |
| `nextResolution` | ✅ controls | The full next-action panel (title, subtitle, action buttons). |
| `autopilots` | dynamic | Pre-check-in / check-in / post-visit one-tap actions. |
| `whyBlocked` | dynamic | Blocker root-cause panel. |
| `why` | dynamic | The reasons list. |
| `move` | dynamic | Advance / revert buttons. |
| `scheduling` | ✅ controls | Appointment data rows + navigate button(s). |
| `technical` | dynamic | Collapsed patient/technical fields. |

- **Editable (rows)** sections — add `label + field` rows (e.g. Details → Provider / Reason / Room).
- **Editable (controls)** sections — can carry a `controls[]` array that defines each individual UI element
  (labels, chips, buttons, text inputs, data rows) — see §3a below.
- **Dynamic** sections — fixed rendering from the card / workflow / gate. Choose **whether** they show and **where**.

**No sections configured for a lane → the board renders today's exact default panel.**

---

### 3a. Control-level definitions — `controls[]` within a section

Sections that accept a `controls[]` array let you define the exact UI elements inside them.
If a section has no `controls`, it falls back to the hardcoded renderer. When `controls` is present,
the `renderControls` engine drives rendering entirely from the definition — no code, no deploy.

**Control kinds**

| `kind` | What it renders | Key fields |
|---|---|---|
| `lane-badge` | Colored lane label chip in the header | `field` (field path on card) |
| `h3` | Section heading `<h3>` | `field` or `text` (literal) |
| `subtitle` | Secondary `<p>` line | `field` or `text` |
| `chip-row` | A horizontal row of chips | `items[]` (see chip item kinds below) |
| `label` | Inline styled span | `field` or `text`; optional `class` |
| `strong` | Bold inline text | `field` or `text` |
| `reason` | Italic reason/subtitle line | `field` or `text` |
| `action-button` | Primary action button | `action`: `advance` (next step) or `room` (save room number) |
| `text-input` | Room number / free-text input | `id`, `placeholder` |
| `data-row` | Label + value row | `label`, `field` |
| `navigate-button` | Link/button to another screen | `label`, `href`, optional `class` |

**Chip item kinds** (inside `chip-row.items[]`)

| `kind` | What it renders |
|---|---|
| `chip` | Always-visible chip — `label` (literal) or `field` (card field path) |
| `chip-if` | Conditional chip — shown only if `field` is truthy |
| `chip-blockers` | Expands into one chip per blocker code on the card |

**Field path syntax** — `field` values are dot-notation paths on the card object
(`nextAction.label`, `providerName`) or array index (`reasons[0]`). A missing or empty value
suppresses the control silently.

**Example — `nextResolution` section with full controls:**

```jsonc
{
  "type": "nextResolution",
  "controls": [
    { "kind": "lane-badge",    "field": "lane" },
    { "kind": "h3",            "field": "nextAction.label" },
    { "kind": "subtitle",      "field": "subtitle" },
    { "kind": "chip-row", "items": [
        { "kind": "chip",          "label": "Priority",  "field": "priority" },
        { "kind": "chip-if",       "field": "aiFlag" },
        { "kind": "chip-blockers" }
    ]},
    { "kind": "label",         "text": "Next Resolution" },
    { "kind": "reason",        "field": "reasons[0]" },
    { "kind": "action-button", "action": "advance" }
  ]
}
```

**Example — `scheduling` section with data rows and a navigate button:**

```jsonc
{
  "type": "scheduling",
  "controls": [
    { "kind": "data-row",       "label": "Next appt",  "field": "apptWhen" },
    { "kind": "data-row",       "label": "Provider",   "field": "providerName" },
    { "kind": "navigate-button","label": "Schedule",   "href": "/ui/cf.html?formType=appointments_cf&patientId={patientId}" }
  ]
}
```

**Example — `lead` section with room-number capture (used in the Rooming lane):**

```jsonc
{
  "type": "lead",
  "controls": [
    { "kind": "lane-badge",    "field": "lane" },
    { "kind": "h3",            "field": "patientName" },
    { "kind": "chip-row", "items": [{ "kind": "chip-if", "field": "priority" }] },
    { "kind": "label",         "text": "Room" },
    { "kind": "text-input",    "id": "kanbanRoomNumberEdit", "placeholder": "Room #" },
    { "kind": "action-button", "action": "room" }
  ]
}
```

---

## 4. Fields you can use (card rows + panel rows)

Pick from these in any field dropdown. A row only shows on a card/panel when that field actually has a value for the card.

| Field | Sample value | Set on card types |
|---|---|---|
| `apptWhen` | `Today 2:30 PM` | Appointment lanes (patient_scheduled, patient_arrived, ready_for_intake, ready_to_encounter, ready_for_provider) |
| `providerName` | `Dr. Adams` | Appointment + Encounter lanes |
| `visitReason` | `Follow-up` | Appointment lanes + portal-schedule cards |
| `visitDate` | `Jul 19, 2026` | Encounter lanes (visit_in_progress, documentation_incomplete, ready_to_sign, ready_for_coding) |
| `chiefComplaint` | `Cough` | Encounter lanes |
| `claimLabel` | `Claim CLM-1042` | Claim lanes (ready_to_claim → patient_balance) |
| `amountFmt` | `$140.00` | Claim lanes |
| `payerName` | `Aetna` | Claim lanes |
| `claimNumber` | `CLM-1042` | Claim lanes |
| `balance` | `$140.00` | Claim lanes |
| `patientName` | `Doe, Jane` | All cards |
| `patientDob` | `1980-04-12` | All cards (raw date) |
| `patientDobLabel` | `DOB 1980-04-12` | patient_needs_schedule (schedule-request cards) |
| `priority` | `high` | All cards |
| `dueAt` | `Today 2:30 PM` | All cards (raw datetime) |
| `insuranceCopay` | `$25` | All cards when copay verified |
| `title` | `Jane Doe` | All cards (patient name / card title) |
| `subtitle` | `Sample subtitle` | All cards (legacy computed subtitle — use subtitleFields instead) |
| `room` | `Rm 4` | patient_arrived / ready_for_intake after room assignment |
| `roomNumber` | `Rm 4` | Same as room — alternate token name |
| `assignedTo` | `MA Chris` | All cards after staff assignment |
| `mrn` | `MRN0099` | patient_needs_schedule (schedule-request cards) |
| `phone` | `503-555-6642` | patient_needs_schedule (schedule-request cards) |
| `address` | `123 Main St, Portland, OR` | patient_needs_schedule (schedule-request cards) |
| `primaryInsurance` | `Aetna PPO` | All cards |
| `entityType` | `claim` | All cards (appointment / encounter / claim / charge_review) |
| `entityId` | `C-9001` | All cards |
| `ownerRole` | `biller` | All cards |
| `reviewTypeLabel` | `Review submitted portal check-in packet` | review_registration — Type 1: `'Review Registration'`, Type 2: `'Review submitted portal check-in packet'` |
| `registrationStatus` | `Pending email confirmation` | review_registration Type 1 (portal-registration-review cards) |
| `practiceName` | `Bay Area Cardiology` | review_registration Type 1 |
| `appointmentLinked` | `appointment linked` | review_registration Type 2 (portal-check-in-packet cards): `'appointment linked'` or `'appointment not linked'` |
| `submittedWhen` | `Jul 22, 12:23 AM` | review_registration Type 2 |
| `scheduleStatus` | `Portal registration complete` | patient_needs_schedule (portal-schedule cards) |
| `preferredTime` | `Preferred mornings` | patient_needs_schedule (portal-schedule cards) |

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
{ "ready_to_encounter": {
    "subtitleFields": ["apptWhen","providerName","visitReason"],
    "separator": " | ",
    "extraFields": [{ "label":"Room", "field":"room" }],
    "actions": {
      "secondary": [{ "label": "Modify appointment",
                      "href": "/ui/cf.html?formType=appointments_cf&recordId={appointmentId}&practiceId={practiceId}&label=Appointment&seed=/ui/form-configs/appointments-default.json",
                      "showWhen": "appointmentId" }],
      "showEvents": true,
      "showJourney": true
    }
} }

// kanban_panel (key=default) — section-based, minimal (dynamic sections, no controls)
{ "review_registration": { "sections": [
    { "type": "lead" },
    { "type": "details", "title": "Patient", "rows": [{ "label":"Patient", "field":"patientName" }] },
    { "type": "gate" },
    { "type": "nextResolution" },
    { "type": "scheduling" }
] } }

// kanban_panel — section with controls[] (fully definition-driven rendering)
{ "patient_arrived": { "sections": [
    { "type": "lead", "controls": [
        { "kind": "lane-badge", "field": "lane" },
        { "kind": "h3",         "field": "patientName" },
        { "kind": "chip-row", "items": [
            { "kind": "chip-if",       "field": "priority" },
            { "kind": "chip-blockers" }
        ]},
        { "kind": "label",       "text": "Room" },
        { "kind": "text-input",  "id": "kanbanRoomNumberEdit", "placeholder": "Room #" },
        { "kind": "action-button", "action": "room" }
    ]},
    { "type": "nextResolution", "controls": [
        { "kind": "h3",          "field": "nextAction.label" },
        { "kind": "reason",      "field": "reasons[0]" },
        { "kind": "action-button", "action": "advance" }
    ]}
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
