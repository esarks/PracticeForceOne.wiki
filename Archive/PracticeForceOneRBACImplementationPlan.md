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
| **1 — Schema + seed** ✅ **DONE (`b31438c89`)** | The 4 tables + idempotent seed, wired into startup, enforcement flag-OFF. **Exactly what it created is in Appendix A below.** | low |
| **2 — Table-driven backend + endpoint** ✅ **DONE (`72424fc4b`)** | `PermissionHelper` reads `rbac_role_permissions` (cached 60s; hardcoded matrix kept as fallback). `GET /api/me/permissions` returns `{role, isAdmin, permissions[]}`. *(Component-coverage resolution — does the user's set cover a component's required permission — happens in Phase 3 where each component/button checks its key.)* | low |
| **3 — UI gating (menus + dashboard widgets + kanban cards/lanes + calendar)** | Each surface reads the master ApplicationRBAC registry + the user's permissions and hides what isn't covered (behind an `RBAC_UI_GATING` flag). | medium — the bulk; touches dashboard + kanban + nav |
| **4 — Admin config IN THE APP** 🔵 **grid built (`22a171432`)** | The **admin grid screen** (`/ui/rbac-admin.html`): roles down, applications across with **Read/Create/Update/Delete** checkboxes (+ an "Other actions" column for Submit/Post/Void/Appeal/Write-off/Invite), Save per role → `POST /api/rbac/admin/role-permissions` (validated, transactional, audited). Backed by the new `rbac_applications` / `rbac_application_actions` registries + `user_roles` (multi-role). **Left:** create-role UI + user→roles assignment UI. | medium |
| **5 — Cutover** | Shadow mode (already built — logs would-be denials without enforcing) → confirm every tenant's `users.role` is mapped → flip `RBAC_ENFORCEMENT_ENABLED=true`. Kill-switch (`RBAC_KILL_SWITCH`, already built) is the panic button. | the real cutover — your go |

**Reused, already shipped:** the feature-permission keys (`PermissionHelper`), the seed matrix, the **kill-switch** + **shadow mode** (`2eb55660a` / `009db4643`). Phase 5's safety rails exist today.

---

## Honesty on scope
MR-sized, not one PR. Phases 1–2 are the quick foundation (days). **Phase 3 is the bulk** — threading the component registry through every menu item, dashboard widget, kanban lane/card, and the calendar. Phase 4 is real admin UI. Phase 5 is the careful cutover. I ship phase by phase, each committed + compiling + flag-OFF, and show you each before the next. Deploys stay yours; nothing changes in prod until you flip it on.

**Pre-cutover risk:** when enforcement flips on, any `users.role` not in `rbac_roles` is denied everything. Phase 5 runs the coverage check + shadow burn-in first.

---

## Status / what's next
- **Phase 1 ✅ live** (`b31438c89` + normalize `7411cbe5b`) — deployed build 1603; DB verified seeded (59 permissions, 10 roles, 164 mappings, 21 components).
- **Phase 2 ✅ committed (`72424fc4b`)** — table-driven `PermissionHelper` + `GET /api/me/permissions`. Ships on your next deploy; still flag-OFF/backward-compatible (the table read only fires when enforcement/shadow is on; the endpoint is read-only).
- **Phase 3 (in progress)** — UI gating. **Foundation committed (`845527426`):** the endpoint now returns `gatingEnabled` (from `RBAC_UI_GATING`, default OFF) and a shared client helper `ui/rbac.js` (`window.AppRbac`) fetches it once and exposes `can(key)` + auto-gating. **Wiring mechanism (verified against the real UI):**
  - **Menus** (`sidebar.js` `SIDEBAR_ZONES`): each item gets a permission key → hidden if `!can()`.
  - **Dashboard widgets** (`dashboard.html` `<article class="event-widget">`): tag each with `data-rbac-perm="..."` → hidden if `!can()`.
  - **Kanban lanes/cards** (`kanban.js`): gate lane render + card action buttons by their permission.
  - **Action buttons** (per page): tag with `data-rbac-op="claims.create"` etc. → **disabled** if `!can()` (layer 2). (There's already a `denials.js` `hasPermission()` pattern I'll converge onto the endpoint.)
  - **Safe by default:** with `RBAC_UI_GATING` off (or admin role), `can()` returns true for everything and nothing hides/disables — zero UI change until you flip it.
  - **Sidebar ✅ DONE (`036e6ca60`)** — 38 menu items gated (layer 1).
  - **Dashboard widgets ✅ DONE (`2f256c52f`)** — 11 module widgets gated (layer 1).
  - **Kanban lanes ✅ DONE (`1a07d493e`)** — RCM lanes gated (hiding a lane hides its cards); clinical/front-desk lanes stay under kanban's role-view (layer 1).
  - **Action buttons ✅ DEMONSTRATED (`863245ab5`)** — `claims.html` New Claim/Add Diagnosis/Add Line/Save Draft/Export gated by operation (layer 2). **All 4 surface types now wired end-to-end.**
  - **Remaining in Phase 3:** mechanically extend `data-rbac-op` to the other pages' action buttons (same pattern), and add an `applyGating()` call where buttons render dynamically (e.g. modals).
  - ⚠️ **Visual check needed on the first `RBAC_UI_GATING=true` flip** — the UI gating can't be browser-tested from here; first flip should be eyeballed (and shadow mode / kill-switch are there as safety).
- Enforcement isn't ON until **Phase 5** with your go (shadow-mode burn-in first, kill-switch ready).

---

## Appendix A — Exactly what Phase 1 created (so you know what to expect)

### The 10 system roles (seeded; admins can add more per tenant)
`admin` · `org_admin` · `super_admin` *(these three = full access, handled in code)* · `practice_admin` · `biller` · `staff` · `front_desk` · `provider` · `viewer` · `auditor`

### The ~45 feature permissions (the vocabulary), by module
- **Claims:** view, create, edit, delete, submit
- **Patients:** view, create, edit, delete
- **Payments:** view, post, adjust, void
- **Denials:** view, work, appeal, writeoff
- **Reports:** view, export · **Eligibility:** check, view
- **Reference:** payers.view/**create/edit/delete**, providers.view/**create/edit/delete** · **Practices:** view/**create/edit/delete**
- **Users:** view/**create/edit/delete**, invite · **Organization:** settings, billing
- **AI:** appeal.generate, conversation, predictions.view · **Audit:** view
- **EDI:** view, submit, manage
- **Calendar:** view/**create/edit/delete** · **Dashboard:** view · **Kanban:** view, work

> **Operation-level granularity (per your call).** Every entity area is split into independent **read / add / modify / delete** operations (plus domain actions like `submit`, `post`, `void`, `work`, `appeal`, `writeoff`, `invite`). So a role can be **read-only** on any function, or **add+edit but not delete**, etc. — each operation is granted separately. *(Payments use the domain verbs post/adjust/void = add/modify/delete; Denials use work/appeal/writeoff since denials aren't user-created.)*

> **Two gating layers (both enforced):** (1) **access** — hide the menu/widget/card/screen if you lack its `view`; (2) **operation** — disable the Add/Save/Delete/Submit **buttons** inside it unless you hold that specific permission, with the server returning 403 either way. Layer 1 ships in Phase 3; layer 2 (per-button) ships in Phase 3 as each screen's buttons declare their operation key.

### Who-can-do-what (the seeded role → permission matrix, plain English)
| Role | What they get |
|---|---|
| **admin / org_admin / super_admin** | **Everything** (code short-circuit) |
| **practice_admin** | Everything a biller can **+** delete claims, void payments, write-off denials, manage payers/providers/practices, view+invite users, manage EDI, all AI, view audit, manage calendar |
| **biller / staff** | View/create/edit/**submit** claims · view/post/adjust payments · work+appeal denials · eligibility · view+export reports · view reference · view/create/edit patients · view+submit EDI · generate AI appeals · dashboard + kanban (work) + calendar. **No** delete/void/writeoff/manage/audit |
| **front_desk** | View/create/edit patients · eligibility · view claims · view reference · dashboard · kanban (view) · **manage calendar**. No money actions |
| **provider** | View patients/claims/denials/eligibility · view reports · AI chat · dashboard · kanban (view) · calendar. Read-mostly |
| **viewer** | View-only across claims/payments/denials/eligibility/reports/reference/patients/users/EDI · dashboard · kanban · calendar |
| **auditor** | Everything viewer gets **+ view audit log** |

### The master ApplicationRBAC registry (representative seed — Phase 3 fills in the rest)
Each component's **baked-in name → the permission it requires**:
- **Menus:** Dashboard→`dashboard.view`, Claims→`claims.view`, Patients→`patients.view`, Payments→`payments.view`, Denials→`denials.view`, Reports→`reports.view`, Eligibility→`eligibility.view`, EDI→`edi.view`, Users→`users.view`, Audit Log→`audit.view`, Calendar→`calendar.view`, Workflow Board→`kanban.view`
- **Calendar component:** `calendar`→`calendar.view`
- **Dashboard widgets:** A/R Aging→`payments.view`, Denials Summary→`denials.view`, Claims Status→`claims.view`, Eligibility Queue→`eligibility.view`
- **Kanban lanes:** Claims Review→`claims.view`, Denials→`denials.work`, Eligibility→`eligibility.view`, Payments→`payments.view`

> **What you'll see at the end (Phase 3+):** a **biller** keeps the full board; a **front-desk** user loses the Payments menu, the A/R widget, and the Payments/Denials kanban lanes; a **viewer** sees everything read-only with no action buttons; an **auditor** additionally gets the Audit Log menu. The **admin config screen** (Phase 4) lets you change any of this — add a role, tick/untick a permission, or retag what a widget requires — without a deploy.

---

*Tracked under MR8 M8-21. Carries forward the [RBAC matrix](<PracticeForceOneRBACMatrix.md>) as Phase-1 seed; reuses the shipped kill-switch + shadow mode.*
