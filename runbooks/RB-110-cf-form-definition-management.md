# RB-110 — CF Form Definition Management

**Owner:** AgentCF (Application Composition Runtime — Forms/CF, Menu)
**Ticket:** OAS-TKT-0089 (FOUNDER-REQUESTED, P1)
**Status:** Runbook first. The management surface and its menu item follow, per the ticket objective.
**All figures measured:** 2026-08-30 against the running `pfo-postgres` and the working tree, read-only.

> **Figures in this runbook are dated on purpose.** Counts decay. Where a number appears, it is what the
> system held at the measurement above; re-measure before quoting it. The *structural* statements — which
> store is authoritative, what has no verb — are the durable part.

---

## 1. Safety rule and authority

**A form definition is not clinical data, but it decides what clinicians are asked.** A definition change
can silently alter what a form collects on the next load, so it is treated as a production change.

- **Never edit `configuration_json` in the database by hand.** Every path in this runbook goes through a
  surface or a seeded write. A hand-edited definition has no version bump and no audit trail.
- **A boot seed must never overwrite a tenant's edited definition.** This is enforced today: the compiled
  portal seeds in `util/PortalSupport.script` are `ON CONFLICT (id) DO NOTHING` (3 clauses, 0 `DO UPDATE`),
  proven by `bin/falsify-form-config-seed-policy.mjs`, which carries two controls and exits non-zero if the
  policy regresses. **If you add a seed, it is create-if-absent or it does not ship.**
- **Retirement is not deletion.** See §7 — and note what does not exist yet.

---

## 2. Sources of truth

There are **three** places a form definition can appear. Only one of them is authoritative.

| Store | Measured 2026-08-30 | Role |
|---|---|---|
| `dynamic_forms_configuration` (table) | **4,816 rows · 2,514 distinct `form_type`** | **AUTHORITATIVE.** What the runtime serves. |
| `engine_configs` where `config_type='form'` (table) | **5,343 of 6,737 rows** | Engine-side definition store, scope/stage aware. |
| `ui/public/form-configs/*.json` (files) | **2,106 files** | **Seed corpus for the browser-side designer.** |

### Which source wins on disagreement

**The TABLE wins — and not because of a precedence rule.** There is no mechanism by which a file could be
in force.

> **Measured (four searches, each with its own calibrator):** runtime modules under `util/` + `server/`
> that load `ui/public/form-configs/` into the database: **0** (calibrator: 8 modules in that population
> *do* read files). Migrations under `ddl/`: **0 of 191**. Generated layer under `data/`: **0 of 537**.
> Tooling under `bin/`: one candidate, opened and read — `check-declared-kinds-are-reachable.mjs`, a
> checker with **0 write verbs** (calibrator: 26 `bin/*.mjs` *do* contain `INSERT INTO`).

⇒ **Editing a file under `ui/public/form-configs/` has no runtime effect.** Anyone who edits one expecting
a form to change is mistaken. The files are consumed browser-side by the designer (five `seed:` parameters
in `kanban.js`).

⇒ **`FormConfigurationsRoutes`' `seedGlobalIfAbsent` is DB→DB mirroring into `engine_configs`. It is not a
file loader.**

---

## 3. Practice scoping

| | Measured 2026-08-30 |
|---|---|
| Rows with **`practice_id` NULL** (global) | **3,165 of 4,816** |
| Rows with a `practice_id` | **1,651**, across **3 distinct practices** |

**Boot-seeded definitions carry no `practice_id`.** They are global by construction, and a practice with no
scoped row of its own runs entirely on them.

**This is the normal case, not the exception.** Of the practices in the estate, only **3** own any
practice-scoped form configuration at all. A change to a global definition therefore reaches every practice
that has not overridden it — which is most of them.

> ⚠ **Consequence for authors.** "I edited one definition" and "I changed what every practice sees" are the
> same act unless a `practice_id` is set. Check the scope before editing, not after.

---

## 4. Authoring

The surface is `util/FormConfigurationsRoutes.script`. Its lifecycle actions are **`create` and `update`**.

- A definition is identified by `form_key` and classified by `form_type`.
- `configuration_json` carries the definition body.
- A new definition is created **`draft`** (see §5) — it is not served until it is `active`.

---

## 5. Versioning and status

`dynamic_forms_configuration` carries both a `version` column and a `status` column.

**Status values in use, measured 2026-08-30:**

| status | rows |
|---|---|
| `active` | **2,506** |
| `draft` | **2,307** |
| `inactive` | **2** |
| `preprod` | **1** |

- **`active`** is what the runtime serves.
- **`draft`** is authored-but-not-serving. It is nearly half the corpus — a draft is a normal resting state,
  not an anomaly.
- **`preprod`** exists on a single row and indicates the stage concept below is only partly exercised.

---

## 6. Promotion

Promotion is a **definition-set copy**, not a row edit: `EngineConfigStore.copyDefinitionSet`, exposed as
`POST` on the engine-config surface with `{action: 'copy' | 'promote', srcPractice, srcStage, dstPractice, …}`.

- `promote` is sugar for **practice preprod → practice prod**.
- The POST path is **admin-guarded**.

> ⚠ **A promotion moves BEHAVIOUR. It does not by itself move DATA.** Where a definition change implies a
> data change — a new required field, a changed vocabulary — the two must be planned together, and this
> runbook does not yet describe that pairing. See §10.

---

## 7. Retirement — and the gap

**Retirement is representable and has no verb.**

- `status = 'inactive'` exists and is used on **2 rows**.
- The management surface exposes **`create` and `update` only** — there is no `retire`, `archive`,
  `deactivate` or `publish` action.

⇒ **Today a definition is retired by an `update` that sets its status.** That works, but it means retirement
is indistinguishable in the audit trail from any other edit, and nothing prevents a retired definition being
re-activated by the same undifferentiated verb.

⇒ **Do not delete a definition row.** Historical form submissions reference their definition; deleting one
makes past submissions unexplainable. Set the status.

---

## 8. Who may do each

Authorization on the engine-config surface is **scope-based**, and this is a real limitation to know before
relying on it.

- Admin is required to write **practice-scoped** definitions, to write a **non-default scope**, and to
  perform the **POST copy/promote** operation.
- **Authorization does not branch on `config_type`.** Measured in `util/EngineConfigRoutes.script`
  (173 lines, read in full): `config_type` appears **0** times; the only `configType` read sits *inside* the
  admin-guarded POST branch; literal kind comparisons: **0**.

⇒ **The guard that protects a menu definition is the same guard that protects any other definition of the
same scope.** Do not assume a definition is protected because of *what kind* it is.

---

## 9. What happens to an in-flight form when a definition changes

**A definition change takes effect on the next load. There is no in-flight migration and no versioned
pinning of an open form to the definition it started under.**

⇒ Practical consequence, and the reason to prefer `draft` → promote over editing an `active` row:

- A user who has a form open and submits **after** an `active` definition changes may submit against a
  shape that no longer matches what they were shown.
- **Author in `draft`, then promote.** Editing a live `active` definition is the path that can change a form
  under someone who is filling it in.

---

## 10. What this runbook does NOT yet establish

Stated explicitly so that absence is visible rather than assumed:

1. **Behaviour-and-data-together promotion.** §6 names the gap; the pairing rule is not defined here.
2. **A retirement verb.** §7 — retirement works through the generic `update`.
3. **Definition-type-aware authorization.** §8 — the guard is scope-based only.
4. **In-flight pinning.** §9 — no mechanism exists; the mitigation is procedural.
5. **The management surface and its menu item.** This runbook is the first half of OAS-TKT-0089; the
   read-only surface (`util/AdminFormDefinitionRoutes.script`) and its menu definition follow.

---

## 11. Evidence

| Claim | How it was established |
|---|---|
| Store sizes, scoping, status distribution | read-only SQL against the running `pfo-postgres`, 2026-08-30 |
| The table is authoritative | four searches with calibrators (§2); the one `bin/` candidate opened and read |
| Seeds are create-if-absent | `bin/falsify-form-config-seed-policy.mjs` — exits 0, both controls fire; failed 3-of-3 pre-fix |
| Authorization is scope-based | `util/EngineConfigRoutes.script` read in full; calibrator `practice` matches 21× in the same file |
| Lifecycle verbs | `util/FormConfigurationsRoutes.script`; `EngineConfigStore.copyDefinitionSet` |
