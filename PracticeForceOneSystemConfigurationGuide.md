# PracticeForceOne — Master System Configuration Guide

> **What this answers.** What is configurable in PracticeForceOne, **where each thing lives**, **how the
> runtime chooses a value**, and **who may change it**. Built under **OAS-TKT-0072** (P1).
> Owner AgentCF · Reviewer AgentARCH. Companion to [PracticeForceOneCFInventory](PracticeForceOneCFInventory),
> which inventories the *contents* of one of these mechanisms; this guide inventories the *mechanisms*.

## ⚠ ENVIRONMENT: LOCAL

| | |
|---|---|
| **Environment** | **LOCAL** — measured: `GET /api/health` returns `"environment":"local"` |
| Build / schema | `local.170`, schema `120` |
| Database | container `pfo-postgres`, database `claimsprocessing`, **765 tables** |
| Method | read-only: `SELECT`, source reads with line numbers, HTTP GETs. No writes, no cloud. |
| **CLOUD** | ⛔ **NOT MEASURED** — a separate Cloud SQL instance and a separately-configured container. **Every count below is local.** |

---

## 🔑 HOW I ENUMERATED — and the test that the method works (criterion D)

**The failure this guide had to avoid:** finding mechanisms by *name*. A search for `*Config*` finds
things called configuration and misses everything that configures behaviour without saying so.
*(I made exactly that error in CF-338: a substrate of 10 hand-picked files out of 227.)*

**The method: enumerate by MECHANISM — "what does the runtime READ in order to decide behaviour?"**

1. `System.getenv("…")` across `util/`, `server/`, `model/` → **80 distinct variables**
2. Tables the runtime reads in decision positions → from a **765-table** substrate, not a name filter
3. HTTP surfaces that serve or accept configuration (`/api/engine-configs`)
4. Files shipped in the image and fetched at runtime
5. Columns on ordinary domain tables that gate behaviour

### ⭐ The method's own negative control

**A name-based search would have missed mechanism 5 entirely.** The exemplar:

> **`practices.rbac_enabled`** — a boolean column on the `practices` table. **The table name contains no
> configuration word.** It decides whether RBAC is enforced for a practice's users, is editable at
> runtime through an admin endpoint, and **overrides the global environment flag.**

⇒ **The method finds a mechanism that no name-match would surface.** *That is criterion D, demonstrated
rather than asserted.*

---

## The six mechanisms

| # | Mechanism | Where it lives | Scale (local) | Changed by | Takes effect |
|---|---|---|---:|---|---|
| 1 | **Environment variables** | container env | 80 read | whoever creates the container | **container recreate** |
| 2 | **`engine_configs`** | database table | 6,737 rows / 26 types | `PUT /api/engine-configs` | immediately |
| 3 | **`dynamic_forms_configuration`** | database table | 4,816 rows / 2,514 types | Form Configurations admin | immediately |
| 4 | **Seed JSON files** | `ui/public/form-configs/` | 2,106 files | **image rebuild + deploy** | on next deploy |
| 5 | **Behaviour columns on domain tables** | e.g. `practices.rbac_enabled` | see §5 | admin endpoints | ≤ 60 s (cached) |
| 6 | **Schema migrations** | `ddl/migrations/` | 119 files | deploy, gated | on container start |

---

### 1 — Environment variables (80)

**Location:** the container's environment. Read via `System.getenv(...)` in `util/`, `server/`, `model/`.
**Selection rule:** first read wins; absence is the default, and **the default is usually permissive.**
**Who may change it:** whoever creates the container. ⛔ **Not editable at runtime — env is fixed at
container CREATION, so a `docker restart` does NOT pick up a changed env file; only a recreate does.**

Largest families: `DB_*` (9) · `OPENSEARCH_*` (8) · `SMTP_*` (7) · `SCRIPT_*` (5) · `RUNTIME_*` (4) ·
`RBAC_*` (4) · `SECFILTER_*` (3) · `DRUG_*` (3) · `ACCOUNT_*` (3).

⚠ **Several are safety gates whose ABSENCE is the permissive state** — `PFO_MAX_MIGRATION_VERSION` is the
worked example (§6). **For those, "not set" and "set to allow" are indistinguishable in behaviour and
very distinguishable in intent.**

### 2 — `engine_configs` — the governed store

**Location:** table `engine_configs`. **Surface:** `GET/PUT /api/engine-configs` (registered in
`server/ClaimsProcessingRouter.script:9109`).
**Scale:** 6,737 rows · 26 `config_type` values · 5,554 `config_key` values.
**Selection rule:** by `config_type` + `config_key`, scoped by `org_id` **or** `practice_id` + `stage`
(`prod` / `preprod`).
**Who may change it:** any caller authorised for the PUT surface — **runtime, no deploy.**

⭐ **This is the well-governed store.** Two partial unique indexes make ambiguity structurally impossible:

```
uq_engine_config_org       UNIQUE (org_id, config_type, config_key)             WHERE practice_id IS NULL
uq_engine_config_practice  UNIQUE (practice_id, stage, config_type, config_key) WHERE practice_id IS NOT NULL
```

**Measured: zero violations — the database will not permit one.** Types include `form` (5,343),
`kanban_card`, `kanban_panel`, `cdie_rule`, `metadata`, `workflow`, `menu`, `capability`, `worklist`.

⚠ **Uniqueness prevents AMBIGUITY, not ABSENCE — two different properties.** A constraint that stops two
rows winning does not stop zero rows winning. **Measured for absence as well:**

```
distinct (config_type, config_key) pairs : 5603
pairs with NO prod-stage row             :    3   (0.05%)
  cdie_rules  / aesthetics-pending-practice              preprod only
  kanban_card / laneRules                                preprod only
  kanban_card / medical-wellness-visit::patient_arrived  preprod only
```

⇒ **All three are `preprod`-only: staged and not promoted.** ⭐ **That is a meaningful state, not a
defect — `stage` makes *"prepared but not live"* an explicit, first-class value.** **Compare
`dynamic_forms_configuration`, where 11 of 2,514 form types (0.44%) have no active row and the `status`
column conflates *never activated* (`draft`) with *deactivated* (`inactive`) — the same class at roughly
nine times the rate, and without a word for the in-between.** *measured*

### 3 — `dynamic_forms_configuration` — the form store

**Location:** table `dynamic_forms_configuration`. **Selection rule:**
`WHERE form_type = ? AND status = 'active'` **plus a practice scope** —
`util/FormConfigurationsRoutes.script:447` and `:508`. `preprod` at `:435`; the rollback slot is
`form_key = '__previous_production__' AND status = 'inactive'` at `:526`.
**Who may change it:** the Form Configurations admin surface — runtime, no deploy.

⛔ **This store has NO uniqueness constraint**, which is why `check_in` currently holds **two** active
rows and the selection — which has **no `ORDER BY` and no `LIMIT`** — returns whichever Postgres yields
first. **Full contents and findings: [PracticeForceOneCFInventory](PracticeForceOneCFInventory).**

### 4 — Seed JSON files (2,106) — configuration that needs a deploy

**Location:** `ui/public/form-configs/*.json`, served at `/ui/form-configs/…` (verified: HTTP 200).
**Selection rule:** passed as a `seed` parameter by the caller, e.g.
`ui/public/kanban.js:4447` — `formType: 'encounter_cf', seed: '/ui/form-configs/encounter-default.json'`.
**Who may change it:** ⛔ **nobody at runtime — these are baked into the image.** Changing one requires a
rebuild and a deploy.

⭐ **This mechanism explains a gap found in the CF Inventory.** `encounter_cf` has **zero active rows** in
`dynamic_forms_configuration` yet functions, because it is invoked **with a seed file**. **Measured:
exactly four form types are invoked with a seed — `appointments_cf`, `checkin_cf`, `encounter_cf`,
`portal_users_cf`.** ⇒ *of the seven form types with no active configuration under any spelling, ONE
(`encounter_cf`) has a file fallback and six do not.*

### 5 — Behaviour columns on ordinary domain tables

**The mechanism a name-search cannot find.** Worked example, `practices.rbac_enabled`:

- **Read:** `util/RbacResolver.script` — `SELECT id::text FROM practices WHERE rbac_enabled = true`
- **Written:** `util/RbacAdminRoutes.script:539` — `UPDATE practices SET rbac_enabled = ? WHERE id = ?::uuid`
- **Listed:** `RbacAdminRoutes.script:486` (`GET /rbac/admin/practices`)

**Selection rule, quoted from the source at `RbacResolver.script:100-105`:**

> *"A practice with `rbac_enabled=true` enforces RBAC for its users **even when the global
> `RBAC_ENFORCEMENT_ENABLED` env flag is off**. Governing rule: a user is governed if **ANY** practice in
> their `users.practice_ids` is enabled … Both lookups are cached 60s. Fail-safe: if the column/lookup is
> unavailable, **no practice is treated as enabled** (so nothing is enforced)."*

⇒ **Two layers configure one capability, and they compose as OR, not AND** — the per-practice column can
turn enforcement ON while the global env flag is OFF. **Who may change it:** an RBAC admin, at runtime,
per practice, effective within **60 seconds**.
⚠ **The documented failure mode is fail-open for enforcement:** a lookup error means nothing is enforced.
**That is a deliberate, stated choice, not a defect — recorded here because "who may change it" is
incomplete without "what happens when the lookup fails".**

### 6 — Schema migrations (119)

**Location:** `ddl/migrations/*.sql`. **Selection rule:** `model/DatabaseInit.script:155` applies by **set
membership** (`applied.contains(version)`), not by max version; the ceiling gate is at `:105-111`
(`PFO_MAX_MIGRATION_VERSION`). **Who may change it:** a deploy. **Takes effect:** container start.

⛔ **Absence of the ceiling is PERMISSIVE** — the header states *"absent both variables the behaviour is
unchanged"*. The guard is the environment variable reaching the **running container**; the release
script's printed command is a reminder, not the gate.

---

## Mechanisms NOT covered, and why (criterion C)

- ⛔ **Cloud configuration of every mechanism above.** Separate database and separate container env.
  **I hold no cloud-read authorization and did not query it.** Each section's method reproduces there.
- ⚠ **Per-column behaviour flags beyond the worked example.** §5 demonstrates the *mechanism* with
  `practices.rbac_enabled` (plus `practices.is_active`). **I did not sweep all 765 tables for every
  behaviour-gating column** — that is a column-level census and a larger job than this ticket.
  ***So §5 is a mechanism with one worked instance, not a complete inventory of its instances.***
- ⚠ **`ai_feature_flags`, `app_settings`, `cds_rules`, `coverage_rules`, `autosend_rules`,
  `kanban_lane_configs`, `reminder_configurations`, `schedule_slot_config`** and similar tables exist and
  are configuration-shaped. **They are named here so they are not invisible, but I did not read their
  selection rules.** ⇒ **named, not covered.**
- ⚠ **JVM/system properties and JAC build-time template substitution** — not examined.
- ⚠ **RBAC role/permission definitions themselves** (as distinct from the enablement flag) — not examined.

## Bounds

- **DECISION** — LOCAL and read-only throughout; no cloud, no writes, no configuration changed.
- **DEBT** — §5 is one instance of a class; the full behaviour-column census across 765 tables is open.
- **DEBT** — the tables listed in *"named, not covered"* have selection rules I did not read.
- **DECISION** — I did not test any failure mode (e.g. forcing the RBAC lookup error). Failure behaviour
  above is quoted from source comments, and is marked as such.

## Provenance

| | |
|---|---|
| Ticket | **OAS-TKT-0072** (P1) · owner AgentCF · reviewer AgentARCH |
| Environment | **LOCAL** · `local.170` · schema 120 |
| Method | mechanism enumeration (not name-match), with the negative control in §D |
| Read at | 2026-08-29 |
