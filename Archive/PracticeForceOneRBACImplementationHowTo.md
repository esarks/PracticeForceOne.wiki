# PracticeForceOne — RBAC How-To (setting up & running it in production)

**Audience:** founder / operator · **Owner:** AgentMR81 · **Updated:** 2026-06-28
**Companion docs:** [Implementation Plan](<PracticeForceOneRBACImplementationPlan.md>) (phases/design) · [Permission Matrix](<PracticeForceOneRBACMatrix.md>) (the seeded role→permission grid)

> **One-paragraph summary.** RBAC is **data-driven**: the system ships a known set of **roles**, the app's **functions** are **feature permissions**, and a **role→permission** table says which role can do what. Each UI/feature **component** declares the permission it needs. A user gets a role → the role grants permissions → the UI hides/disables what they lack and the server enforces it. **Everything is OFF by default** and controlled by four env vars, so you turn it on in safe stages.

---

## 1. The pieces (what exists)

**Seven database tables** (created + seeded at startup by `util/RbacSchema.script`):
| Table | What it holds | Today |
|---|---|---|
| `rbac_feature_permissions` | the vocabulary of **functions** (`claims.view`, `claims.create`, `payments.post`, …) | 69 seeded |
| `rbac_roles` | the **roles** (per-tenant; `org_id NULL` = system template) | 10 seeded |
| `rbac_role_permissions` | **role → permission** grants (per-tenant) | ~198 seeded |
| `application_rbac` | master **component → required permission** registry | 21 seeded |
| `rbac_applications` | the **fixed application list** for the admin grid (rows) | 21 seeded |
| `rbac_application_actions` | each app's **actions** (C/R/U/D + domain) → permission key | 64 seeded |
| `user_roles` | **user → role(s)** assignments (multi-role; per-tenant) | 0 seeded |

> The application list is **fixed/system** (you can't invent app names); **roles are creatable** and each role carries a full grid of grants across every application — the founder's model.

**Backend enforcement — two layers, one source of truth:**
- **Central gate (the keystone):** `util/RbacGate.script` runs from the universal `JacHttp.guard` choke point **before every handler**, so all endpoints are enforced in ONE place — no per-module rewrite. It looks up the required permission for `(method, path)` in `util/RbacRouteMap.script` (the route→permission registry), resolves the caller's role from their JWT, and (when enforcing) returns **403** if the role lacks it. **Fail-open** (any gate error lets the request through) and **flag-gated** (does nothing unless a flag below is on).
- **Per-handler checks:** `util/PermissionHelper.script` reads `rbac_role_permissions` (cached 60s; falls back to a hardcoded matrix if the table is empty/unreachable) and is also callable directly from a handler via `checkPermission()` / `RequestAuth.requirePermission()`.

**Endpoint:** `GET /api/me/permissions` → `{role, isAdmin, permissions[], gatingEnabled}` — what the signed-in user may do.
**Client:** `ui/public/rbac.js` (`window.AppRbac`) fetches that once and hides `[data-rbac-perm]` elements / disables `[data-rbac-op]` buttons; a `MutationObserver` auto-gates dynamically-rendered nodes.
**Admin screen:** `ui/public/rbac-admin.html` (`/ui/rbac-admin.html`, admin-only) — the founder's grid: each role × every application × Create/Read/Update/Delete (+ domain actions) checkboxes, with **Check all / Uncheck all** per role and a Save that writes grants via `POST /api/rbac/admin/role-permissions`. All-access roles (`admin`/`org_admin`/`super_admin`) show **no grid** (the settings don't apply to them).

**Operations are granular** (read / add / modify / delete per area), so a role can be read-only, or add-but-not-delete, etc. Gating is **two layers**: hide what you can't access (menus/widgets/kanban lanes) **and** disable the buttons you can't perform.

---

## 2. The four env-var switches (this is the whole control surface)

All default **OFF**. Set them on the Cloud Run service (you own deploys).

| Env var | Read at | What it does |
|---|---|---|
| **`RBAC_UI_GATING`** | `MePermissionsRoutes` (`gatingEnabled`) | Client-side **hide/disable** of menus, widgets, kanban lanes, and action buttons. **No backend denial.** Cosmetic-only — safe first step. |
| **`RBAC_SHADOW_MODE`** | `RbacGate` + `PermissionHelper.rbacShadow()` | **Log-only.** Writes `[RBAC-SHADOW] would-deny role=… permission=…` to Cloud Logging for anything that *would* be denied, but **allows it**. Use to find surprises before enforcing. |
| **`RBAC_ENFORCEMENT_ENABLED`** | `RbacGate` + `PermissionHelper.rbacEnforced()` | **The real switch.** Backend returns 403 on a missing permission — now applied **centrally to every mapped route** via the gate (not just a handful of handlers). This is the actual access control. |
| **`RBAC_KILL_SWITCH`** | `RbacGate` + `PermissionHelper.rbacEnforced()` | **Panic button.** `true` forces permissive (allow-all) even if enforcement is on — instant revert, **no redeploy**. |

**Admin roles** (`admin`, `org_admin`, `super_admin`) always pass, regardless of these flags.

**Per-practice on/off (no env var needed).** Beyond the global switches, **each practice can turn RBAC on independently** — go to the **Practices** menu and use the **RBAC: On/Off** toggle on a practice row (admin-only). A practice with RBAC on enforces it for its users *even while the global `RBAC_ENFORCEMENT_ENABLED` is off* — so you can pilot RBAC on one clinic before flipping it org-wide. Governing rule for a user who belongs to several practices: RBAC applies to them if **any** of their practices has it on. (Stored on `practices.rbac_enabled`; resolved + cached ~60s; the global kill-switch still overrides everything.) *Note: this is the per-practice **on/off**; giving each practice its own **different permission matrix** is the remaining per-practice item.*

**What the central gate covers:** every `/api/*` route whose `(method, path)` matches a rule in `RbacRouteMap` — the core RCM resources (claims, patients, payments/remittance, denials/appeals, eligibility, EDI, reports, payers, providers, practices, users, statements, charge-master, medical-evidence, AR-follow-up, dashboard, workflow board, appointments, AI). **Deliberately exempt** (own auth model / machine-to-machine / infra): auth, `/me`, patient & staff **portal**, **FHIR**, clinical orders/eRx, admin/mock/staging/debug, reference data, health. Exempt + unmapped routes are **not denied** by the gate (staged-rollout choice) — they keep whatever auth they already had.

---

## 3. The production rollout — do it in THIS order

> Each step is reversible and independently safe. Don't skip to enforcement.

**Step 0 — Coverage check (do this first, always).**
When enforcement turns on, any `users.role` value **not** in `rbac_roles` is denied everything. Confirm every role is mapped:
```sql
SELECT DISTINCT role, count(*) FROM users GROUP BY role ORDER BY 2 DESC;
-- every role returned must exist in rbac_roles.role_key (as itself or an alias)
SELECT u.role FROM (SELECT DISTINCT role FROM users) u
  LEFT JOIN rbac_roles r ON r.role_key = u.role
  WHERE r.role_key IS NULL;   -- this must return ZERO rows before enforcing
```
If any role is unmapped: add it (see §4) or alias it, then re-check.

**Step 1 — Turn on UI gating, eyeball it.**
`RBAC_UI_GATING=true`. This only hides/disables in the browser — no one is denied at the server. **Verify visually** (this is the part automated tests can't cover here): log in as a `front_desk` user and confirm the Payments/Denials menus, the A/R widget, and the billing kanban lanes disappear, and that a `biller` keeps the full board. If a menu/widget is wrong, fix its tag (§5) — no enforcement risk yet.

**Step 2 — Shadow mode, watch the logs.**
`RBAC_SHADOW_MODE=true`. Now exercise the app (or let staff use it for a day) and grep Cloud Logging for `[RBAC-SHADOW] would-deny`. Each line is something that *would* be blocked once you enforce. If a **legitimate** user/action shows up, fix the role's grants (§4) before enforcing.

**Step 3 — Enforce.**
When shadow mode is quiet for the real workflows: `RBAC_ENFORCEMENT_ENABLED=true`. Backend now returns 403 on missing permissions. **Leave `RBAC_KILL_SWITCH` unset** (ready as the panic button).

**Step 4 — If anything locks out a legitimate user.**
Set `RBAC_KILL_SWITCH=true` immediately — it reverts to allow-all with no redeploy. Fix the grants, remove the kill-switch, re-enforce.

**Recommended steady state:** `RBAC_UI_GATING=true` + `RBAC_ENFORCEMENT_ENABLED=true`, shadow off, kill-switch unset.

---

## 4. Managing roles & permissions

**It's all point-and-click now** at `/ui/rbac-admin.html` (admin-only). Changes take effect within ~60s (the cache TTL).
- **Edit a role's grants:** tick the Create/Read/Update/Delete boxes per application for each role (or **Check all / Uncheck all**), then Save.
- **Create a custom role:** **+ New role** → key + display name; it appears in the grid immediately. Delete a custom role with its **Delete role** button (system roles can't be deleted).
- **Assign roles to users:** the **Users & role assignments** section — search a user, tick one or more roles, Save. A user's effective access is the **union** of all their roles; the first checked role becomes their primary (login) role.

The SQL below remains the fastest path for **bulk/scripted** changes.

**See the current grid for a role:**
```sql
SELECT permission_key FROM rbac_role_permissions WHERE role_key='biller' AND org_id IS NULL ORDER BY 1;
```
**Grant a permission to a role (system-wide default):**
```sql
INSERT INTO rbac_role_permissions (org_id, role_key, permission_key)
VALUES (NULL, 'front_desk', 'payments.post')
ON CONFLICT (role_key, permission_key) WHERE org_id IS NULL DO NOTHING;
```
**Revoke:**
```sql
DELETE FROM rbac_role_permissions WHERE org_id IS NULL AND role_key='front_desk' AND permission_key='payments.post';
```
**Create a new role** (admins can; D1 decision):
```sql
INSERT INTO rbac_roles (org_id, role_key, label, description, is_system)
VALUES (NULL, 'collections', 'Collections Specialist', 'A/R + statements only', false);
-- then grant it permissions as above
```
**Per-tenant override:** set `org_id = '<the org uuid>'` instead of NULL on the rows. A tenant's `org_id` rows take effect for that tenant; the `NULL` rows are the system default. (Today the resolver reads the `NULL` defaults; per-tenant override resolution lands with Phase 4.)
**Add a new feature permission:**
```sql
INSERT INTO rbac_feature_permissions (permission_key, label, module)
VALUES ('reports.schedule', 'Schedule reports', 'reports') ON CONFLICT DO NOTHING;
```

The seeded baseline (10 roles + the full grid) is documented in the [Permission Matrix](<PracticeForceOneRBACMatrix.md>).

---

## 5. Tagging components (menus / widgets / kanban / buttons)

A component "asks for" a permission by a baked-in tag in its markup; `rbac.js` enforces visibility/enablement when gating is on.

- **Visibility (layer 1):** add `data-rbac-perm="claims.view"` to the element (menu item, widget `<article>`, kanban lane). It's **hidden** if the user lacks it.
- **Action button (layer 2):** add `data-rbac-op="claims.create"` to the button. It's **disabled** (greyed, tooltip) if the user lacks it.
- Dynamically-rendered surfaces should call `window.AppRbac.applyGating(container)` after they paint (the sidebar, dashboard, and kanban already do).

Already tagged: the sidebar menu (38 items), dashboard widgets (11), kanban RCM lanes, and action buttons across **claims, payments, denials, users, patients, providers, eligibility, edi, appeals, remittance, claim-review, ar-followup, charge-master, medical-evidence, statements, practice-locations**. The master list of component→permission also lives in `application_rbac` (for the admin screen + server-side component checks).

> Note: with the **central gate** now enforcing the backend, button tags are the *cosmetic* layer (grey out what you can't do); even an untagged button is still blocked at the server when its route is mapped. UI tags and the gate are independent — either can ship first.

---

## 6. Current state (2026-06-28)

| Phase | What | Live? |
|---|---|---|
| 1 | 7 tables + seed | ✅ live (DB verified: feature/roles/grants/components 69/10/~198/21 + apps/actions 21/64) |
| 2 | table-driven `PermissionHelper` + `/api/me/permissions` | ✅ live |
| 3 | UI gating (menus/widgets/kanban/buttons + dynamic MutationObserver) | 🔵 committed; deploys with your next release; behind `RBAC_UI_GATING` |
| 4 | in-app admin screen — role × app × CRUD grid, Check/Uncheck all, **create/delete role**, **user→role assignment (multi-role union)** | 🔵 committed (`/ui/rbac-admin.html`) |
| **Keystone** | **central route→permission gate (`RbacGate`/`RbacRouteMap`) at `JacHttp.guard`** + multi-role union (`RbacResolver`) | 🔵 committed; behind `RBAC_ENFORCEMENT_ENABLED`/`RBAC_SHADOW_MODE` |
| 5 | enforcement cutover | ⬜ not flipped — `RBAC_ENFORCEMENT_ENABLED` is OFF |

**So right now:** the data + endpoint + UI tags + admin grid (create/delete role + user assignment) + the central enforcement gate are all in, but **nothing is hidden or denied** until you set the flags per §3. Enforcement is entirely your call.

**Still open (tracked):** per-practice **differing grants** — each practice can now turn RBAC on/off (done), but every practice still shares the one system-default permission matrix. Giving a practice its *own* grants needs the practice dimension wired into `rbac_role_permissions` resolution. Does not block turning enforcement (global or per-practice) on with the shared matrix.

---

## 7. Troubleshooting

| Symptom | Cause / fix |
|---|---|
| A legit user is denied / locked out after enforcing | `RBAC_KILL_SWITCH=true` (instant revert), then fix the role's grants (§4), remove it, re-enforce |
| A whole role sees nothing | the role isn't in `rbac_roles`/`rbac_role_permissions` (Step 0 coverage) — add/alias it |
| A menu/widget/lane wrongly hidden | wrong `data-rbac-perm` tag (§5) or wrong grant (§4) |
| Changes to grants don't take effect | wait ~60s (PermissionHelper cache TTL) |
| Empty zone headers in the sidebar when a whole zone is gated out | known Phase-3 cosmetic; lane/menu items hide but the zone header can remain — refinement pending |
| Need to see exactly what a user can do | call `GET /api/me/permissions` with their token |

---

*Built under MR8 M8-21. The control surface is just the four env vars in §2; the rollout in §3 is the safe path; role/permission management is §4 (SQL today, admin screen at Phase 4).*
