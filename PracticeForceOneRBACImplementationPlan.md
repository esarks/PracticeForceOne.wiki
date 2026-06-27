# PracticeForceOne — RBAC Implementation Plan (DRAFT for founder review)

**For:** founder · **From:** AgentMR81 · **Date:** 2026-06-27 · **Status:** 🟡 DRAFT — awaiting your review + 3 decisions
**Replaces:** the hardcoded approach in [PracticeForceOneRBACMatrix](<PracticeForceOneRBACMatrix.md>) (that page's role→permission table becomes the **seed data** for the tables below) · **MR8 item:** expands **M8-21**.

> **Read this first (plain English).** Today the app decides "can this person do X?" with a list **baked into the code** (`PermissionHelper`). You want it **data-driven**: the system ships a known set of **roles**, the app's **functions** are real records, and an admin **configures** which roles get which functions — and the UI **hides** anything a person can't do (menus, dashboard widgets, AND kanban cards). Nothing is "made up" in code anymore. This page is the build plan + the 3 decisions I need from you before I start.

---

## 1. The model (what gets built)

Three database tables, one read-endpoint, and UI gating on three surfaces.

### Tables
| Table | Plain English | Key columns (proposed) |
|---|---|---|
| **`rbac_permissions`** | The **functions** of the app. One row per thing a user can do. | `permission_key` (e.g. `claims.submit`), `label`, `module` (claims/payments/…), `description`, `is_system` |
| **`rbac_roles`** | The **known roles** the system provides. A role must exist here to mean anything. | `role_key` (e.g. `biller`), `label`, `description`, `is_system`, *(maybe)* `org_id` |
| **`rbac_role_permissions`** | The **configurable mapping** — which roles get which functions. The only "made up" part, and it's *configured*, not coded. | `role_key`, `permission_key`, *(maybe)* `org_id` |

- **Permissions** are **seeded from the app's functions** (the ~40 `PermissionHelper` keys today) and grow as features declare new ones. A feature declaring a key is how a function "registers" itself.
- **Roles** are **seeded** with the known set: `admin`/`org_admin` (all-access, special), `practice_admin`, `biller`, `front_desk`, `provider`, `viewer`, `auditor`, `staff`.
- **Mapping** is **seeded** from the matrix on the [RBAC matrix page](<PracticeForceOneRBACMatrix.md>), then editable by an admin (Phase 4).

### Read endpoint
`GET /api/me/permissions` (extends the existing `AuthMeRoutes`) → returns the signed-in user's allowed function keys:
```json
{ "role": "biller", "isAdmin": false, "permissions": ["claims.view","claims.submit","payments.post", ...] }
```
The whole UI gates off this one list (fetched once per session).

### UI gating (the three surfaces — menus, widgets, kanban)
Each UI element **declares the permission key it needs** (in code, next to the feature), and a tiny client helper `can("claims.submit")` hides it if the key isn't in the user's list:
- **Menu items** — a nav entry with no permitted function disappears.
- **Dashboard widgets** — each widget declares its key (e.g. the A/R widget needs `payments.view`); hidden if not allowed.
- **Kanban cards / lanes** — each lane or card-action declares its key (e.g. the "Denials" lane needs `denials.work`); hidden if not allowed.

**Security note:** hiding is UX only. The backend still returns 403 via `checkPermission` (defense in depth) — a hidden button is not a security boundary, the server check is.

---

## 2. The 3 decisions I need from you (these set the database schema)

> Mark each ☑, or tell me the change. I can't start Phase 1 until these are locked, because they decide table columns.

**D1 — Custom roles?**
Can an admin create *new* roles, or only use the system-seeded set?
- ☐ **(Recommended)** System-seeded roles only to start; an admin can **clone** a seeded role into a custom one, but can't free-type arbitrary strings into `users.role`. *(Adds `is_system` + lets us validate `users.role` against `rbac_roles`.)*
- ☐ Free custom roles allowed from day one.
- ☐ No custom roles ever — fixed system set.

**D2 — Per-tenant configuration?**
Is the role→function mapping the **same everywhere**, or can each **org/practice** customize it?
- ☐ **(Recommended to start)** **Global** mapping (one config for all) — simplest, ship fastest. Add per-org overrides later if a customer needs it.
- ☐ **Per-org** from day one (mapping table carries `org_id`; an org can differ).
- ☐ Per-**practice** (finer-grained; more complex).

**D3 — Where does each menu/widget/card declare its required permission?**
- ☐ **(Recommended)** **In code**, next to the feature (the function "configures itself" — matches what you described). The role→permission *mapping* stays the configurable data.
- ☐ In a table too (fully configurable which UI element needs which key) — more flexible, more moving parts.

*(My recommended defaults — D1 seeded+clone, D2 global, D3 code-declared — get us shippable fastest and keep every later option open. Nothing here blocks adding per-org or fully-configurable UI mapping afterward.)*

---

## 3. Phased build (each phase ships on its own; enforcement stays OFF until Phase 5)

| Phase | Deliverable | What you'll see | Risk |
|---|---|---|---|
| **1 — Data + table-driven backend** | The 3 tables + seed (roles, permissions, mapping from the matrix). `PermissionHelper.permissionsForRole()` reads the table (cached like `AiFlagCache`), with the hardcoded matrix as fallback if the table is empty. Enforcement still flag-OFF. | Nothing visible yet; identical behavior. Foundation in place. | Low — backward-compatible |
| **2 — my-permissions + menu gating** | `GET /api/me/permissions` + client `can()` helper + **menu** items gate off it (behind a `RBAC_UI_GATING` flag). | Menu hides functions a role can't do (when the flag's on). | Low |
| **3 — Dashboard widgets + Kanban cards** | Each dashboard widget and kanban lane/card-action declares its permission key; hidden when not allowed. | The two surfaces you named respect the role. | Medium — touches dashboard + kanban |
| **4 — Admin config screen** | A screen to view/edit roles, permissions, and the role→permission mapping live (and clone roles, per D1). | You can re-map a role without a deploy. | Medium |
| **5 — Cutover** | Run **shadow mode** (already built — logs would-be denials without enforcing) to catch surprises, confirm every prod `users.role` is mapped, then flip `RBAC_ENFORCEMENT_ENABLED=true`. Kill-switch (`RBAC_KILL_SWITCH`, already built) is the panic button. | Enforcement live, safely. | The real cutover — gated on your go |

**Already in place (reused, not rebuilt):** the permission keys (`PermissionHelper`), the seed matrix (matrix page), the **kill-switch** and **shadow mode** (committed `2eb55660a` / `009db4643`). So Phase 5's safety rails exist today.

---

## 4. Scope / honesty on the "heavy lift"

This is **MR-sized**, not a single PR — realistically Phases 1–2 are the quick wins (days), Phase 3 is the bulk (it threads a permission key through every dashboard widget and kanban lane), Phase 4 is a new admin screen, Phase 5 is the careful cutover. I'll ship phase by phase and show you each before moving on. Deploys are yours throughout; I keep each phase committed + compiling + flag-OFF so nothing changes in prod until you choose to turn it on.

**The one real pre-cutover risk (carried from the matrix page):** when enforcement flips on, any `users.role` value **not** in `rbac_roles` is denied everything. Phase 5 runs the coverage check (`SELECT DISTINCT role FROM users …`) and shadow-mode burn-in first, so we catch that before it bites.

---

## 5. What I need from you to start

1. Answer **D1 / D2 / D3** above (or just say "go with your recommended defaults").
2. Confirm this plan reflects what you want (esp. that menus + dashboard widgets + kanban cards are the three gated surfaces).

Once you sign off, I'll start **Phase 1** (tables + seed + table-driven backend, all flag-OFF) and report back before Phase 2.

---

*Tracked under MR8 M8-21. Carries forward the [RBAC matrix](<PracticeForceOneRBACMatrix.md>) (its table = the Phase-1 seed) and the already-shipped kill-switch + shadow mode.*
