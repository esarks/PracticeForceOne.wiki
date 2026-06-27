# PracticeForceOne — RBAC Implementation Plan (DRAFT v2 — founder decisions folded in)

**For:** founder · **From:** AgentMR81 · **Date:** 2026-06-27 · **Status:** 🟢 APPROVED — D1–D3 + C-a/C-b locked (founder "yes"); **Phase 1 in progress**
**Replaces:** the hardcoded matrix in [PracticeForceOneRBACMatrix](<PracticeForceOneRBACMatrix.md>) (its role→permission table = the **seed data** for the system-default roles below) · **MR8 item:** expands **M8-21**.

> **The core idea (your model).** Roles are just **bundles**. The real control is the **feature-permission tag on each functional component** — *"the app's permission is where the magic is."* A master **ApplicationRBAC** table lists every functional component (Calendar, a widget, a kanban card, a menu item) and the feature permission(s) it requires. An admin manages roles and these tags **in the app**. Everything is **tenant-scoped** — a user gets a role, the role defines its feature permissions, and the UI shows only the components those permissions cover.

---

## Decisions (your answers — locked)

- **D1 — Admins can create roles. ✅** Roles are creatable/editable; the controlled, meaningful layer is the **feature permission**, tagged onto components. Roles simply bundle feature permissions.
- **D2 — Tenant-scoped, not cross-tenant. ✅** A user is assigned a role; the role defines its feature permissions; all of it carries `org_id` and never crosses tenants. (Tenant *data* isolation via `practice_id`/`org_id` is separate and already exists — RBAC here is purely **feature gating**.)
- **D3 — Master ApplicationRBAC table, app-managed. ✅** Each functional component (by name) is tagged with its required feature permission(s) in one master table, exposed and editable **inside the app** — not declared in code.

**How a component registers (your clarification — locked):** every functional component carries a **unique application name baked into the feature itself** (e.g. the Calendar self-identifies as a fixed key like `calendar`). That baked-in name is what **surfaces in the master ApplicationRBAC table**, where an admin sets the feature permission(s) required to run it. So **code owns the component name (stable, can't be made up); the in-app table owns the name → required-permission mapping (configurable without a deploy).** New components appear in the table automatically as features ship their baked-in name; the admin then tags the required permission.

**2 small confirms — ✅ founder "yes" (both locked):**
- **C-a — The component *names* are one app-wide set** (baked into the features — same app for every tenant). Open only: is the **name → required-permission** tag a single app-wide default, or **per-tenant editable** (each tenant's admin can change what a component requires)? Default I'll build: **app-wide default, with an optional per-tenant override** so a tenant can tighten/loosen without affecting others. *(role→permission and user→role are per-tenant regardless.)*
- **C-b — New tenants start from a system-default role set** (the seeded `biller`/`front_desk`/`provider`/`auditor`/… as templates), which a tenant admin can then clone/extend/rename. Admin/org-admin stay all-access.

---

## The model (4 tables + endpoint + app-managed config)

### Tables
| Table | Plain English | Key columns (proposed) |
|---|---|---|
| **`rbac_feature_permissions`** | The **feature permissions** — the controlled vocabulary, "the magic." The atomic units that allow an action. | `permission_key` (e.g. `calendar.view`, `claims.submit`), `label`, `module`, `description`, `is_system` |
| **`application_rbac` (master)** | **The component registry.** Each functional component by name → the feature permission(s) it requires. **Managed in the app.** | `component_key` (e.g. `widget.ar_aging`, `kanban.lane.denials`, `menu.claims`, `calendar`), `component_type` (menu / widget / kanban_card / kanban_lane / calendar / endpoint), `display_name`, `required_permission_key`, `description`, `is_system` |
| **`rbac_roles`** | **Roles** (bundles). Admin-creatable, **per tenant**. | `id`, `org_id` (NULL = system template), `role_key`, `label`, `description`, `is_system` |
| **`rbac_role_permissions`** | **Role → feature permissions.** Per tenant; admin-managed. | `role_id`, `permission_key`, `org_id` |

*(A component needing more than one permission gets multiple `application_rbac` rows, or a child table — detail for build time. `users.role` stays the assignment point, validated against `rbac_roles`.)*

### Resolution at runtime
```
user ──assigned──▶ role (tenant-scoped)
role ──grants────▶ {feature permissions}
component ──requires──▶ {feature permissions}   (from the master ApplicationRBAC table)
SHOW / ALLOW component  ⇔  role's permissions ⊇ component's required permissions
```

### Read endpoint
`GET /api/me/permissions` (extends `AuthMeRoutes`) → the user's role + the set of feature-permission keys it grants. The whole UI gates off this one list against the master ApplicationRBAC table.

### The three gated surfaces (menus, dashboard widgets, kanban — per your follow-ups)
Each is just a `component_key` in the master table; the client shows it only if the user's permissions cover its required permission(s). **Backend still enforces** the matching permission via `checkPermission` (a hidden widget is UX; the 403 is the real security boundary).

---

## Phased build (each phase ships on its own; enforcement stays OFF until Phase 5)

| Phase | Deliverable | Risk |
|---|---|---|
| **1 — Schema + seed** | The 4 tables. Seed: feature permissions (from today's `PermissionHelper` keys), system-default roles + their feature-permission bundles (from the matrix page), and the **master ApplicationRBAC registry** populated with the known components (calendar, each dashboard widget, each kanban lane/card, menu items). Enforcement flag-OFF. | low |
| **2 — Table-driven backend + endpoint** | `PermissionHelper` reads `rbac_role_permissions` (cached, like `AiFlagCache`; matrix as fallback). `GET /api/me/permissions`. A resolver: *does this user satisfy component X?* | low |
| **3 — UI gating (menus + dashboard widgets + kanban cards/lanes + calendar)** | Each surface reads the master ApplicationRBAC registry + the user's permissions and hides what isn't covered (behind an `RBAC_UI_GATING` flag). | medium — the bulk; touches dashboard + kanban + nav |
| **4 — Admin config IN THE APP** | Screens to: create/edit **roles**, set **role→feature-permission** bundles, and edit the **master ApplicationRBAC** component→permission tags. This is the "managed in the app" core of D3. | medium |
| **5 — Cutover** | Shadow mode (already built — logs would-be denials without enforcing) → confirm every tenant's `users.role` is mapped → flip `RBAC_ENFORCEMENT_ENABLED=true`. Kill-switch (`RBAC_KILL_SWITCH`, already built) is the panic button. | the real cutover — your go |

**Reused, already shipped:** the feature-permission keys (`PermissionHelper`), the seed matrix, the **kill-switch** + **shadow mode** (`2eb55660a` / `009db4643`). Phase 5's safety rails exist today.

---

## Honesty on scope
MR-sized, not one PR. Phases 1–2 are the quick foundation (days). **Phase 3 is the bulk** — threading the component registry through every menu item, dashboard widget, kanban lane/card, and the calendar. Phase 4 is real admin UI. Phase 5 is the careful cutover. I ship phase by phase, each committed + compiling + flag-OFF, and show you each before the next. Deploys stay yours; nothing changes in prod until you flip it on.

**Pre-cutover risk:** when enforcement flips on, any `users.role` not in `rbac_roles` is denied everything. Phase 5 runs the coverage check + shadow burn-in first.

---

## To start
1. Confirm **C-a** and **C-b** above (or "go").
2. Confirm this v2 matches your intent (esp. the master ApplicationRBAC component table as the centerpiece, and menus + dashboard widgets + kanban as the gated surfaces).

Then I build **Phase 1** (4 tables + seed, flag-OFF) and report back before Phase 2.

---

*Tracked under MR8 M8-21. Carries forward the [RBAC matrix](<PracticeForceOneRBACMatrix.md>) as Phase-1 seed; reuses the shipped kill-switch + shadow mode.*
