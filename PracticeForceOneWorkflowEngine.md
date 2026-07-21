# PracticeForceOne — Engine Configuration Reference

> **How to learn to configure any engine on the platform.**
>
> All runtime engines (Kanban, Workflow, Menu, Forms, Search, Metadata) read their
> behavior from **`engine_configs`** — a single DB table that is the **Definition
> Repository**. Nothing is hard-coded in the runtime when a config_type is listed here.

---

## The `engine_configs` Table

| Column | Type | Meaning |
|---|---|---|
| `config_type` | VARCHAR 60 | Which engine this record drives (see catalogue below). |
| `config_key` | VARCHAR 160 | Sub-key within that engine (lane, form type, workflow id, "default", …). |
| `config_json` | TEXT (JSON) | The definition body. Parsed at read-time; the runtime never mutates it. |
| `practice_id` | UUID / NULL | Practice scope. NULL = org-level global template. |
| `org_id` | UUID | Organisation scope. |
| `stage` | VARCHAR | `preprod` (draft) · `prod` (live). |
| `version` | INT | Monotonic version (auto-incremented on PUT). |
| `updated_by` | UUID | User who last saved this record. |
| `updated_at` | TIMESTAMP | Last write time. |

**Lookup order (runtime reads):**  
practice_id + stage → org_id template → built-in defaults.

**API:**
- `GET /api/engine-configs?type=X&key=Y[&practice=UUID&stage=preprod|prod]`
- `PUT /api/engine-configs` `{ type, key, value, [practice, stage] }` (admin role)
- `POST /api/engine-configs` `{ action:copy|promote, srcPractice, srcStage, dstPractice, dstStage, configType? }`

---

## Master config_type / config_key Catalogue

### 1. `workflow` — Workflow Engine

Drives the **step rail, next-action links, Kanban column catalog, blockers, and review gates**.  
See full walkthrough: [PracticeForceOneWorkflowEditor.md](PracticeForceOneWorkflowEditor.md)

| `config_key` | Shape | What it defines |
|---|---|---|
| `lanes` | `Array<LaneDef>` | Which lanes exist, their labels, roles, board order, visibility. |
| `<workflowId>` e.g. `primary-visit` | `WorkflowDef` | Steps, transitions, completion rules, screen mappings. |
| `blockers` | `Object<blockerId, BlockerDef>` | Blocker chip labels, explanation text, fix button + root-cause bucket. |
| `review_gate` | `ReviewGateDef` | Which review types each lane requires before advancing; review labels. |

#### `workflow/lanes` — LaneDef schema
```jsonc
[
  {
    "id": "patient_arrived",       // join key — drives card assignment and panel lookup
    "title": "Patient Arrived",    // column heading
    "shortLabel": "Arrived",       // compact nav label
    "role": "front_desk",          // band: front_desk | clinical | provider | billing | denial | all
    "hidden": false,               // true = remove from board (cards stay assigned)
    "ownerRole": "front_desk",     // for workflow board ownership UI
    "description": "Check patient in"
  }
]
```

#### `workflow/<workflowId>` — WorkflowDef schema
```jsonc
{
  "id": "primary-visit",
  "label": "Patient Visit",
  "description": "Front-desk to check-out flow",
  "laneOrder": ["patient_arrived", "ready_for_intake", "ready_to_encounter"],
  "crossCuttingLanes": ["blocked_review"],
  "steps": [
    {
      "id": "arrival",
      "label": "Arrival",
      "entity": "appointment",
      "screen": "appointments_cf",
      "url": "/ui/cf.html?formType=appointments_cf&patientId={patientId}",
      "lanes": ["patient_arrived"],
      "prev": null,
      "next": "intake",
      "completeWhen": {
        "entity": "appointment",
        "statusIn": ["checked_in", "roomed", "checked_out", "completed"]
      }
    }
  ]
}
```

#### `workflow/blockers` — BlockerDef schema
```jsonc
{
  "portal_registration": {
    "label": "Portal registration pending review",
    "explanation": "Portal registration must be reviewed and linked to the chart.",
    "fix": { "label": "Review portal packet", "url": "{nextHref}" },
    "rootCause": "portal_review"
  },
  "eligibility": {
    "label": "Eligibility not cleared",
    "explanation": "Coverage or eligibility evidence is missing or not cleared for rooming.",
    "fix": { "label": "Fix insurance", "url": "{nextHref}" },
    "rootCause": "insurance_auth"
  }
}
```

#### `workflow/review_gate` — ReviewGateDef schema
```jsonc
{
  "lanes": {
    "review_registration": ["registration", "chart"],
    "patient_arrived":     ["check_in"],
    "insurance_exception": ["insurance"]
  },
  "labels": {
    "registration": "Registration",
    "chart": "Chart",
    "check_in": "Check-in",
    "insurance": "Insurance"
  }
}
```

---

### 2. `kanban_card` — Kanban Card Face

Drives the **card face** in each Kanban column (patient name, subtitle, extra field rows, chips).  
One record per practice×stage; key is always `default`.

| `config_key` | Shape | What it defines |
|---|---|---|
| `default` | `Object<laneId, CardLaneDef>` | Per-lane card subtitle template + extra field rows. |

#### CardLaneDef schema
```jsonc
{
  "patient_arrived": {
    "subtitle": "{appointmentWhen}",       // field-token template rendered as the card subtitle line
    "extraFields": [                       // grid rows below the subtitle
      { "label": "Provider", "field": "providerName" },
      { "label": "Visit",    "field": "appointmentTypeName" }
    ]
  },
  "ready_to_submit": {
    "subtitle": "Claim #{claimNumber} — {payerName}",
    "extraFields": [
      { "label": "Total", "field": "totalCharge" }
    ]
  }
}
```

**Field tokens:** `{field}` in `subtitle` is replaced with the card data value at render time.  
A lane id with no entry uses the card built-in `title` property from the server.

---

### 3. `kanban_panel` — Kanban Right Panel

Drives the **right-panel that opens when a card is selected**. The panel is composed of **sections**.
Each section has a `type` (which renderer handles it) and — for full control-level configurability —
an explicit `controls` array that defines every UI element inside the section.

One record per practice×stage; key is always `default`.

| `config_key` | Shape | What it defines |
|---|---|---|
| `default` | `Object<laneId, PanelLaneDef>` | Per-lane panel: which sections appear, in what order, with what controls. |

#### PanelLaneDef schema
```jsonc
{
  "patient_arrived": {
    "sections": [
      { "type": "lead",          "controls": [...] },
      { "type": "nextResolution","title": "...", "controls": [...] },
      { "type": "details",       "title": "...", "rows": [...] },
      { "type": "gate",          "enabled": true },
      { "type": "autopilots",    "enabled": true },
      { "type": "why",           "title": "Why it's here" },
      { "type": "move",          "enabled": true },
      { "type": "scheduling",    "title": "...", "controls": [...] },
      { "type": "technical",     "enabled": true }
    ]
  }
}
```

#### Section types and their control-level definitions

---

##### Section type: `lead`
The **colored header** at the top of the panel — lane badge, patient name, subtitle, chip row.

```jsonc
{
  "type": "lead",
  "controls": [
    { "kind": "lane-badge" },
    { "kind": "h3",       "field": "patientName" },
    { "kind": "subtitle", "field": "title" },
    { "kind": "chip-row", "items": [
      { "kind": "chip",          "field": "priority" },
      { "kind": "chip-if",       "condition": "isDueNow", "label": "due now", "class": "blocker" },
      { "kind": "chip-if",       "condition": "isStale",  "label": "stale",   "class": "blocker" },
      { "kind": "chip-blockers", "field": "blockers",                          "class": "blocker" }
    ]}
  ]
}
```

---

##### Section type: `nextResolution`
The **primary call-to-action block** — what happens next, and the main button.

Standard advance CTA:
```jsonc
{
  "type": "nextResolution",
  "title": "Next Resolution",
  "controls": [
    { "kind": "label",         "text": "Next Resolution",   "class": "kanban-next-resolution-label" },
    { "kind": "strong",        "field": "nextAction.label", "class": "kanban-next-resolution-action" },
    { "kind": "reason",        "field": "reasons[0]",  "prefix": "Why: ", "class": "kanban-next-resolution-why" },
    { "kind": "action-button", "action": "advance" }
  ]
}
```

Room-entry variant (e.g. Ready for Rooming lane):
```jsonc
{
  "type": "nextResolution",
  "title": "Send to Room",
  "controls": [
    { "kind": "label",         "text": "Send to Room" },
    { "kind": "text-input",    "placeholder": "Room # (e.g. 3, B12)", "field": "roomNumber", "action": "room", "maxlength": 20 },
    { "kind": "action-button", "action": "room", "label": "Send to Room" }
  ]
}
```

---

##### Section type: `details`
A **label : value grid** of arbitrary field rows.

```jsonc
{
  "type": "details",
  "title": "Appointment Details",
  "rows": [
    { "label": "Appointment Time", "field": "appointmentWhen" },
    { "label": "Visit Type",       "field": "appointmentTypeName" },
    { "label": "Provider",         "field": "providerName" },
    { "label": "Room",             "field": "roomNumber" },
    { "label": "Insurance",        "field": "patientInsurance" },
    { "label": "Copay",            "field": "insuranceCopay" }
  ]
}
```

---

##### Section type: `scheduling`
The **scheduling action block** — shows appointment time and a "Schedule appointment" button.

```jsonc
{
  "type": "scheduling",
  "title": "Scheduling",
  "controls": [
    { "kind": "data-row",        "label": "Appointment / visit", "field": "appointmentWhen" },
    { "kind": "navigate-button", "href": "/ui/cf.html?formType=appointments_cf&new=1",
                                 "label": "Schedule appointment", "class": "btn btn-secondary" }
  ]
}
```

---

##### Section type: `gate`
The **review gate checklist** (Registration / Chart / Check-in / Insurance reviews).  
Content comes from `workflow/review_gate`; no controls needed here.

```jsonc
{ "type": "gate", "enabled": true }
```

---

##### Section type: `autopilots`
The **autopilot one-tap buttons** (pre-check-in automation, etc.).  
Content comes from the autopilot engine; no controls needed here.

```jsonc
{ "type": "autopilots", "enabled": true }
```

---

##### Section type: `whyBlocked`
The **blocker explanation rows** (label / explanation / fix button).  
Content comes from `workflow/blockers` joined to the card current blockers.

```jsonc
{ "type": "whyBlocked", "enabled": true }
```

---

##### Section type: `why`
The **"Why it's here" narrative** — a summary sentence about why this card is in this lane.

```jsonc
{ "type": "why", "title": "Why it's here" }
```

---

##### Section type: `move`
The **Advance / Revert controls** — move the card forward or backward a lane.

```jsonc
{ "type": "move", "enabled": true }
```

---

##### Section type: `technical`
**Debug / system details** — timestamps, IDs, raw status. Admin / developer use.

```jsonc
{ "type": "technical", "enabled": true }
```

---

#### Control kind reference

| `kind` | Where used | Required fields | Optional fields |
|---|---|---|---|
| `lane-badge` | `lead` | — | — |
| `h3` | `lead` | `field` | `class` |
| `subtitle` | `lead` | `field` | `class` |
| `chip-row` | `lead` | `items[]` | — |
| `chip` | inside `chip-row.items` | `field` | `class` |
| `chip-if` | inside `chip-row.items` | `condition`, `label` | `class` |
| `chip-blockers` | inside `chip-row.items` | `field` | `class` |
| `label` | `nextResolution`, `scheduling` | `text` | `class` |
| `strong` | `nextResolution` | `field` | `class` |
| `reason` | `nextResolution` | `field` | `prefix`, `class` |
| `action-button` | `nextResolution` | `action` | `label` |
| `text-input` | `nextResolution` | `placeholder`, `field`, `action` | `maxlength` |
| `data-row` | `scheduling` | `label`, `field` | — |
| `navigate-button` | `scheduling` | `href`, `label` | `class` |

**`action` values:** `advance` (default primary CTA) · `room` (send-to-room action) · any custom action id.  
**`condition` values:** `isDueNow` · `isStale` (evaluated from card data at render time).  
**`field` paths:** dot notation (`nextAction.label`) and array index (`reasons[0]`) are supported.

---

### 4. `menu` — Navigation Engine

Drives the **sidebar navigation menu** for each practice. Replaces the 108-entry static `sidebar.js`.

| `config_key` | Shape | What it defines |
|---|---|---|
| `default` | `MenuDef` | Navigation zones, each with a list of items. |

#### MenuDef schema
```jsonc
{
  "zones": [
    {
      "id": "today",
      "label": "Today",
      "items": [
        { "id": "dashboard",    "label": "Dashboard",        "href": "/ui/dashboard.html",                          "icon": "home" },
        { "id": "schedule",     "label": "Today's Schedule", "href": "/ui/cf.html?formType=scheduling_cf",          "icon": "calendar" },
        { "id": "kanban",       "label": "Workflow Board",   "href": "/ui/kanban.html",                             "icon": "kanban" },
        { "id": "patient-visit","label": "Patient Visit",    "type": "workflow", "workflowId": "primary-visit",     "icon": "stethoscope" }
      ]
    },
    {
      "id": "billing",
      "label": "Billing & RCM",
      "items": [
        { "id": "claims",       "label": "Claims",           "href": "/ui/claims.html",                             "icon": "file" },
        { "id": "denials",      "label": "Denials",          "href": "/ui/worklist.html?source=denials",            "icon": "alert-triangle" }
      ]
    }
  ]
}
```

| Field | Meaning |
|---|---|
| `zones[].id` | Zone identifier (unique). |
| `zones[].label` | Section heading in the sidebar. |
| `items[].id` | Nav item id (unique within the menu). |
| `items[].label` | Display text. |
| `items[].href` | Direct URL (page-type items). |
| `items[].icon` | Icon name (Feather icon set). |
| `items[].type` | `"workflow"` — open the named workflow step rail instead of a fixed URL. |
| `items[].workflowId` | Used when `type = "workflow"` — must match a `workflow/<id>` key. |

---

### 5. `form` — Configurable Forms Engine

Drives every **CF screen** (patient chart, scheduling, eligibility, encounters, …).  
Managed via the **CF Editor** (`/ui/cf-editor.html`) or the API directly.

| `config_key` | Shape | What it defines |
|---|---|---|
| `<formType>` e.g. `appointments_cf` | `FormDef` | Form layout: tabs, sections, fields, field types, validation rules. |

Form definitions are large; see [PracticeForceOneCFEditor.md](PracticeForceOneCFEditor.md) for the full schema.  
Complete list of live formTypes: `GET /api/engine-configs?type=form` (admin) — currently 57 form configs live.

---

### 6. `metadata` — Metadata Engine

Drives **vocabularies** (code tables) and **entity schemas** (what fields a domain record has).  
Seeded globally by `DefinitionSeeds.ensureCoreSeeds()`.

| `config_key` | Shape | What it defines |
|---|---|---|
| `vocab.appointment_status` | Vocab | Code → label map for appointment status codes. |
| `vocab.insurance_type` | Vocab | Insurance type codes. |
| `vocab.encounter_status` | Vocab | Encounter status codes. |
| `vocab.claim_status` | Vocab | Claim status codes. |
| `vocab.priority` | Vocab | Priority level codes (routine / urgent / stat). |
| `vocab.gender` | Vocab | Gender codes. |
| `vocab.relationship` | Vocab | Patient relationship codes. |
| `vocab.state` | Vocab | US state abbreviations. |
| `entity.patient` | EntitySchema | Patient domain fields, types, relationships. |
| `entity.appointment` | EntitySchema | Appointment domain fields and status lifecycle. |
| `entity.encounter` | EntitySchema | Encounter domain fields and status lifecycle. |
| `entity.claim` | EntitySchema | Claim domain fields, status lifecycle, RCM stages. |
| `entity.insurance` | EntitySchema | Insurance entity fields and payer relationship. |
| `entity.provider` | EntitySchema | Provider domain fields and role codes. |
| `entity.practice` | EntitySchema | Practice entity fields and settings schema. |
| `entity.order` | EntitySchema | Order domain (lab / imaging / procedure / referral) fields. |

#### Vocab schema
```jsonc
{
  "codes": [
    { "code": "checked_in",  "label": "Checked In",  "active": true },
    { "code": "checked_out", "label": "Checked Out", "active": true },
    { "code": "cancelled",   "label": "Cancelled",   "active": true }
  ]
}
```

#### EntitySchema schema (abbreviated)
```jsonc
{
  "name": "appointment",
  "label": "Appointment",
  "fields": [
    { "id": "status",          "type": "vocab",    "vocabKey": "appointment_status", "required": true },
    { "id": "patientId",       "type": "uuid",     "label": "Patient",               "required": true },
    { "id": "appointmentWhen", "type": "datetime", "label": "Appointment Time",       "required": true },
    { "id": "appointmentType", "type": "string",   "label": "Visit Type" }
  ],
  "statusLifecycle": ["scheduled", "checked_in", "roomed", "checked_out", "completed", "cancelled"]
}
```

---

### 7. `search` — Search Engine

Drives the **global search bar** (patient name / DOB / ID quick search + advanced field filters).

| `config_key` | Shape | What it defines |
|---|---|---|
| `default` | SearchDef | Which entity types are searchable, which fields are indexed, result card shape. |

---

### 8. `worklist` — Worklist Engine

Drives **worklist views** (claims A/R, denial queue, etc.).

| `config_key` | Shape | What it defines |
|---|---|---|
| `claims` | WorklistDef | Column definitions, default filters, sort, row actions. |

---

### 9. `operations` — Business Operations Engine

The **operations definition registry** — which automated operations exist, their schedules, and triggers.

| `config_key` | Shape | What it defines |
|---|---|---|
| `default` | OperationsDef | Named operations (eligibility_check, claim_submit, …), their triggers and retry rules. |

---

## Quick Reference — All config_types

| `config_type` | `config_key` | Engine | Scope |
|---|---|---|---|
| `workflow` | `lanes` | Workflow Engine | per-practice × stage |
| `workflow` | `<workflowId>` | Workflow Engine | per-practice × stage |
| `workflow` | `blockers` | Workflow Engine | per-practice × stage |
| `workflow` | `review_gate` | Workflow Engine | per-practice × stage |
| `kanban_card` | `default` | Kanban Card Renderer | per-practice × stage |
| `kanban_panel` | `default` | Kanban Panel Renderer | per-practice × stage |
| `menu` | `default` | Navigation Engine | per-practice × stage |
| `form` | `<formType>` | Configurable Forms Engine | per-practice × stage |
| `metadata` | `vocab.<name>` | Metadata Engine | global (org template) |
| `metadata` | `entity.<name>` | Metadata Engine | global (org template) |
| `search` | `default` | Search Engine | global (org template) |
| `worklist` | `claims` | Worklist Engine | global (org template) |
| `operations` | `default` | Business Operations Engine | global (org template) |

---

## Bay Area Cardiology — Live Example in DB (preprod)

Practice `18eb2605-cb43-4565-9eaf-29488fc72e5d`.  
These four definitions are live in `engine_configs` right now — look them up in the DB or via the API:

```
GET /api/engine-configs?type=kanban_panel&key=default&practice=18eb2605-cb43-4565-9eaf-29488fc72e5d&stage=preprod
GET /api/engine-configs?type=kanban_card&key=default&practice=18eb2605-cb43-4565-9eaf-29488fc72e5d&stage=preprod
GET /api/engine-configs?type=workflow&key=lanes&practice=18eb2605-cb43-4565-9eaf-29488fc72e5d&stage=preprod
GET /api/engine-configs?type=menu&key=default&practice=18eb2605-cb43-4565-9eaf-29488fc72e5d&stage=preprod
```

What the `kanban_panel` demonstrates:
- **6 lanes** have full control-level section definitions: `patient_arrived`, `ready_for_intake`, `ready_to_encounter`, `ready_for_coding`, `ready_to_submit`, `denial_appeal`.
- Each `lead` section defines: `lane-badge + h3(patientName) + subtitle(title) + chip-row[chip(priority), chip-if(isDueNow), chip-blockers(blockers)]`
- Each `nextResolution` section defines: `label + strong(nextAction.label) + reason(reasons[0]) + action-button(advance)`
- The `ready_for_intake` lane shows a **room-entry** nextResolution: `label + text-input(roomNumber, action=room, maxlength=20) + action-button(room)` — this replaces the current hardcoded room-input special case in kanban.js
- Each `details` section has cardiology-specific rows (insurance copay for arrived, chief complaint for encounter, denial code for appeals)
- The `workflow/lanes` defines 22 cardiology lanes from registration review through patient balance collection
- The `menu` has 4 zones — Today / Clinical / Billing & RCM / Administration — with cardiology-specific nav items

**The runtime gap:** `kanban.js` `PANEL_SECTION_RENDERERS` currently maps `section.type` → hardcoded JS functions. The `controls` array in each section is not yet consumed. The next platform step is to implement a generic `renderControls(controls, card, ctx)` dispatcher in `kanban.js` so any section's controls are rendered from the definition, not from code.

---

*Last updated: 2026-07-21 — AgentDLP.*
