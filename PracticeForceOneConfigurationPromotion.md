# PracticeForceOne — Configuration Promotion Channel (design)

> **The gap.** A released build can ship a changed configuration, and **nothing carries that change to a
> practice that already holds a configuration row.** Shipping is not deploying. Built under
> **OAS-TKT-0083** (P1). Owner AgentCF · Reviewer AgentARCH.
> Companions: [PracticeForceOneCFInventory](PracticeForceOneCFInventory) ·
> [PracticeForceOneSystemConfigurationGuide](PracticeForceOneSystemConfigurationGuide).

**Environment: LOCAL** (`local.170`, schema 120). Cloud unmeasured — a separate database and container.

---

## 1. The absence, re-measured with calibrators

**An absence claim is only as good as the proof the search could have found the thing.** *(I produced
three vacuous negatives this session by searching under names that did not exist, so every zero below
carries a positive control.)*

| Question | Result | Calibrator |
|---|---|---|
| Who **writes** `dynamic_forms_configuration`? | 3 modules: `AdminDynamicFormConfigurationsRoutes`, `FormConfigurationsRoutes`, `PortalSupport` | 9 modules read or write the table — the search reaches it |
| Do any of those read a **shipped file**? | **0** — no `form-configs` reference, no file read | **201 modules in `util/` do file reads** — the zero is a real absence, not a dead search |
| Is there any seed/import/promote path? | **1**, and its name is the finding: `seedGlobalIfAbsent(...)` | found by globbing `(seed\|promote\|publish)\w*\(` |

### The platform names the gap in its own signature

```java
// util/FormConfigurationsRoutes.script:54
EngineConfigStore.seedGlobalIfAbsent(conn, "form", r.getID(""), json);
```

`seedGlobalIfAbsent` issues `INSERT … ON CONFLICT … DO NOTHING`. ⇒ ***a practice that already holds a
row is skipped by design.*** **That is the gap, stated by the code that causes it.**

## 2. What already exists — the design reuses three primitives rather than inventing any

⭐ **This channel is mostly assembly, not invention.**

| Primitive | Where | What it already does |
|---|---|---|
| **Upsert with versioning + audit** | `EngineConfigStore.putConfig` | `ON CONFLICT (org_id, config_type, config_key) DO UPDATE SET config_json, version, updated_by, updated_at` |
| **Staging lifecycle** | `dynamic_forms_configuration.status` | `active` = served · `preprod` = candidate · founder decision 2026-07-27 |
| **Per-user stage opt-in** | `user_preferences` key `cf.stage` | *"that setting should be on a user basis not system wide"* — default `prod`, so a `preprod` row is invisible until a user opts in |
| **Rollback slot** | `form_key = '__previous_production__'`, `status='inactive'` | `FormConfigurationsRoutes:526` |

⇒ ***The missing piece is not a mechanism. It is a TRIGGER: nothing invokes any of this at release time.***

## 3. The design

### 3a. What a promotion targets, and at which scope (criterion B)

A promotion carries one shipped definition to one `form_type`. **Scope is resolved per practice, and the
three cases are not the same:**

| Practice case | Count (local) | What promotion does |
|---|---:|---|
| **No row at all** | 82 of 85 practices hold no practice-scoped configuration | **Nothing.** They already inherit the global default; changing the global row reaches them for free. |
| **Holds a row, unmodified from the shipped default** | see §3b | **Promote:** write the new definition as `preprod`, then activate. |
| **Holds a locally customised row** | see §3b | **Do not overwrite.** Stage as `preprod` and leave `active` alone — §3c. |
| **Draft-only practice** (rows exist, none `active`) | 11 form types estate-wide | **Promote into `preprod`, not `active`.** A practice that never activated anything has not opted in to being served; promotion must not be the act that first activates a form for them. |

### 3b. Distinguishing customised from unmodified — the hard part, stated as such

**A promotion may only overwrite a row it can prove is unmodified.** `engine_configs` can already do
this: it stores a `version` integer and `engine_config_versions` retains history.
`dynamic_forms_configuration` has **no equivalent**.

**All ten of its columns audited for a provenance carrier — none can serve:**

| Column | Why it cannot identify the shipped source |
|---|---|
| `id` | row identity, not origin |
| `practice_id` · `form_key` · `form_type` · `form_name` | identify the FORM, not where its content came from |
| `version` | see below |
| `status` | lifecycle state |
| `configuration_json` | the content itself — the thing being compared |
| `created_at` · `updated_at` | when, not from what |

⚠ **`version` is the near-miss and deserves its own line.** It is a free-text string, **not** the
integer `engine_configs` uses: **17 distinct values, of which `'1.0'` covers 4,737 of 4,816 rows
(98.4%)**, and the set contains both `'1'` and `'1.0'`, plus `'1.12'` and `'6.7'` — **no enforced
format.** ⇒ ***Two different shipped definitions can both be `'1.0'`, so it cannot discriminate even
where it varies — and it answers a different question: which ITERATION of a form this is, not which
SHIPPED FILE it came from.***

⇒ **Recommendation: compare content, not version.** A row is *unmodified* if its `configuration_json`
is byte-identical to the shipped default it was seeded from. ⚠ **This requires recording WHICH shipped
definition a row came from. No existing column carries it — audited, all ten — so it is the one
genuinely new field this design needs.**

### 3c. Practice-level customisation (criterion C)

⛔ **A promotion must never silently overwrite a practice's customisation.** The inventory records three
practice-scoped active rows, two of which are deliberate local variants (`pos_invoice_cf` for ReCenter
Medical and ReCenter Oasis).

**Stated explicitly:** where a row is customised, promotion writes `preprod` **only**. The practice's
`active` row is untouched, and an administrator sees the candidate by opting in via `cf.stage`. ⇒ ***the
default outcome for a customised practice is that nothing changes until a human chooses.***

### 3d. Versioning, audit, rollback (criterion D)

- **Versioning** — `engine_configs.version` increments through `putConfig`; `engine_config_versions`
  retains prior rows. For `dynamic_forms_configuration`, promotion should write the outgoing definition
  to `form_key='__previous_production__'` with `status='inactive'` **before** activating, which is the
  slot the runtime already reads at `FormConfigurationsRoutes:526`.
- **Audit** — `putConfig` already records `updated_by` and `updated_at`. A promotion should set
  `updated_by` to the release identity, not to a user, so a promoted row is distinguishable from a
  hand-edited one. ⚠ **Nothing does this today; it is a requirement, not an observation.**
- **Rollback** — reactivating `__previous_production__` is a single status flip and already supported.
  ⛔ **One slot means one level of undo.** A second promotion before anyone rolls back overwrites the
  only saved copy. **Stated as a limit of the existing design, not solved here.**

### 3e. `engine_configs` — included, with the reason (criterion E)

✅ **INCLUDED.** It is the **better-governed** of the two stores and needs the least new work:

- `putConfig` already performs a versioned, audited upsert — **the promotion write already exists**
- two partial UNIQUE indexes make a duplicate-active state **structurally impossible** (measured: zero violations)
- `stage` (`prod`/`preprod`) already models *prepared but not live* as a first-class value

⇒ ***For `engine_configs` the gap is a trigger only. For `dynamic_forms_configuration` it is a trigger
plus provenance plus history.*** **A channel that covers only the form table would leave 6,737 rows and
26 config types — menus, capabilities, kanban, workflow, rules — with no promotion path at all.**

---

## 4. THE DECISION FOR THE FOUNDER (criterion F)

> ### Should a released build be able to change a configuration a practice is already using?
>
> **Today it cannot, for any practice that holds a row.** A shipped change reaches only practices with
> no row of their own — **82 of 85 today, which is why the gap has not yet been felt.** As practices
> customise, the reachable fraction shrinks.
>
> **The choice is not whether to build a mechanism — the upsert, the staging lifecycle, and the rollback
> slot all exist. It is whether a release may WRITE to a practice's configuration at all.**
>
> - **If YES** — promotion activates automatically for unmodified rows and stages `preprod` for
>   customised ones. Fastest propagation; requires the provenance field in §3b before it is safe.
> - **If NO** — promotion only ever writes `preprod`, and every practice activates on its own schedule.
>   Nothing changes under a practice without a human act; a fix can sit unadopted indefinitely.
>
> ***One question, and the rest of the design follows from the answer.***

## Bounds

- **DECISION** — LOCAL and read-only; nothing built, no schema proposed as landed, no configuration changed.
- ✅ **CLOSED (was a DEBT in the first revision)** — *"which shipped definition did this row come from"*
  is confirmed to be the one new field required: **all ten columns audited**, none can carry it (§3b).
  ⚠ **The first revision said `version` was "a constant string on every row measured" — that was a
  sample generalised into a property.** It has **17 distinct values**; it is 98.4% `'1.0'`, free-text,
  and answers a different question. **The conclusion held; the reason given for it was wrong, and the
  corrected reason is stronger.**
- **DEBT** — I did not measure how many practice-held rows are unmodified versus customised. **Without
  the provenance field it is not measurable**, which is itself the argument for §3b.
- **DECISION** — cloud unmeasured; the channel design is store-shaped, not environment-shaped, so it
  should transfer, but the counts would not.

## Provenance

| | |
|---|---|
| Ticket | **OAS-TKT-0083** (P1) · owner AgentCF · reviewer AgentARCH |
| Environment | **LOCAL** · `local.170` · schema 120 |
| Method | mechanism search with positive controls; every absence carries its calibrator |
| Read at | 2026-08-29 |
