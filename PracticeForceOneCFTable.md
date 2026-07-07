# PracticeForceOneCFTable — Configurable Forms (CF) Mission — MASTER DOCUMENT

> **THIS IS THE MASTER CF DOCUMENT** — the single source of truth for Configurable Forms status, backlog, and decisions. Every other CF page is a satellite of this table:
>
> | Document | Role |
> |---|---|
> | **[PracticeForceOneCFTable](<PracticeForceOneCFTable.md>)** (this page) | **Master** — mission, backlog rows (CF-n), statuses, founder gates, north star (CF-24) |
> | [PracticeForceOneAgentCFDemoScript](<PracticeForceOneAgentCFDemoScript.md>) | CF-13 founder demonstration script (edit JSON → live UI change, zero deploy) |
> | [PracticeForceOneAgentCFConversionPattern](<PracticeForceOneAgentCFConversionPattern.md>) | The SOP + pfo-cf-v1 contract reference for converting any screen to a Configurable Form |
> | [PracticeForceOneCRTable](<PracticeForceOneCRTable.md>) | **Sibling lane, not CF** — practice-authored patient-facing forms (AgentMR9's scoping, owner TBD); scope split below |
> | `ui/form-configs/encounter-default.json` (app repo) | The live reference definition itself — the Encounter form as JSON |
>
> New CF pages must be added to this map when created; status changes land HERE first.

**Opened:** 2026-07-07 · **Status:** ACTIVE — **EncounterCF DEPLOYED + PROVEN on live build 1695 (2026-07-07): API 3/3 + UI 12/12 green incl. the zero-deploy JSON-edit acceptance; awaiting founder demo walkthrough (CF-13) to become the accepted reference implementation** · **Owner:** **AgentCF** · **Coordinates with: AgentECW + AgentCerner** (founder direction 2026-07-07) — reference-screen lanes are the design input for entity form definitions: for each entity (Providers, Encounters, Patients, …), pull the matching screens — eCW from AgentECW's [collection](<PracticeForceOneECWTable.md>) (457 desktop PNGs + 15 PDFs + INDEX.md in `Downloads\ecw`), Cerner/Oracle Health from **AgentCerner** — to derive field inventory, grouping/sections, and search→detail flow before authoring the JSON definition. Where the two references disagree on layout, present both options to the founder as competing CF configurations (the whole point of CF: both can exist as selectable configs).

**Mission (founder direction, 2026-07-07):** every form in the system becomes **configurable** — Providers, Encounters, Patients, and eventually all entity screens come from configurable JSON definitions instead of hand-coded HTML pages. **North star (founder, 2026-07-07): "the most comprehensive configuration UI known to man"** — the end state is that *every* aspect of a screen is definition-driven (fields, placement, pages, actions, validation, conditional logic, lookups, bindings, role visibility, labels), with competing configurations selectable side-by-side. The canonical screen shape is **front-facing search → configurable detail form**. Each definition is **based on a fundamental data table or view** (fields bind to columns; search binds to a searchable projection). New forms can be created on the fly — a new JSON definition yields a working search+detail screen with **no code deploy**. Delivery order: **build one new example form first to demonstrate the capability end-to-end, then expand to all forms in the system.**

> **How to read this:** §0 is ground truth (what already exists — build on it, don't fork it). §1 is the entity-form platform (contract + runtime). §2 is the **example form** — the first proof, everything before it is scoped to what the example needs. §3 is the builder UX, §4 the expansion waves to all forms, §5 the existing questionnaire flavor's convergence, §6 security/compliance, §7 the founder's ⛔ queue, §8 lane working rules. Row IDs are **CF-n**; statuses move ☐ → 🔨 in-progress → ✅ code-complete `<sha>` → 🏁 deployed+proven (build #). Sibling backlogs: [MR9 (live)](<PracticeForceOneMR9Table.md>), [Dashboard](<PracticeForceOneDashboardTable.md>).

> **⚠ Scope split vs the [CR Table](<PracticeForceOneCRTable.md>)** (opened the same day via AgentMR9, MR9 row M9-28, owner TBD): **CR = practice-authored patient-facing forms** — questionnaires, consents, screeners, delivery triggers, scoring, answer→chart mapping (`DYNAMIC_FORMS` answer blobs). **CF (this table) = system entity screens** — Providers/Encounters/Patients search→detail forms bound to fundamental tables/views through generated CRUD. The two share the definition store, renderer, builder, and the tenancy fix: **CR-1 (tenant-scope the configuration store — `practice_id` exists but is unused; configs are effectively GLOBAL today) is a shared prerequisite** and should land once, not twice. Coordinate via `AGENTS.md`; if the founder assigns both lanes to one owner, CR-2 (publish lifecycle) and CR-3 (builder UX) merge with CF-1/CF-20.

---

## §0 — Ground truth: what already exists (reuse, don't rebuild)

| Asset | What it is | Where |
|---|---|---|
| **Definitions table** | `DYNAMIC_FORMS_CONFIGURATION` — `form_key`, `form_name`, `form_type`, `version`, `status` (draft/active), `configuration_json` (`sections[] → questions[]` — **the original portal JSON definition format; founder-confirmed 2026-07-07 as the model to extend**); generated JEO/CRUD; active-singleton per `form_key`. ⚠ `practice_id` column exists but is **unused** — configs are effectively GLOBAL today (fix = shared prereq [CR-1](<PracticeForceOneCRTable.md>)) | `data/DYNAMIC_FORMS_CONFIGURATION*.script`, DDL in `data/ClaimsProcessingDdl.xml` |
| **Submissions table** | `DYNAMIC_FORMS` — `FORM_DATA_JSON`, `form_key`, `portal_user_id`, `practice_id`, `source_table`/`source_id` linkage, review status (the questionnaire flavor's store) | `data/DYNAMIC_FORMS*.script` |
| **Admin API + console** | `/api/admin/dynamic-form-configurations` GET/PUT (admin-RBAC'd, validates, deactivates prior active on publish) + raw-JSON editor UI | `util/AdminDynamicFormConfigurationsRoutes.script`, `ui/public/dynamic-forms.html/.js` |
| **JSON form renderer** | Portal's schema-driven renderer: `text`, `textarea`, `radio`, `checkbox`, `select`, `file`, `tel`, `heading`, `address-block`, `medication_list`; required-field validation, sections, instructions | `ui/public/portal/portal.js` (~line 1900) |
| **Generated data layer** | Every fundamental table already has a generated JEO + Crud class (PROVIDERS, PATIENTS, ENCOUNTERS, …) with `setWhereClause`/read/create/update — the natural binding target for entity definitions | `data/*.script` (regenerate from XML, never hand-edit) |
| **Live questionnaire consumers** | Portal registration/check-in/follow-up packets + staff submission review (kanban, patient-forms) + [Portal Pages iPad wizard](<PracticeForceOneMR9Table.md>) | `util/Portal*Routes.script`, `AdminPortalUsersRoutes` |

**The gap in one sentence:** the configurable machinery exists only for portal questionnaires (self-contained answer blobs); entity screens (Providers/Patients/Encounters/…) are hand-coded page-per-entity HTML+JS with hand-coded fetch/save — nothing binds a JSON definition to a data table/view yet.

## §1 — Entity-form platform (contract + runtime; scope each row to what §2's example needs first)

| CF | Item | Notes / gate |
|---|---|---|
| **CF-1** | ☐ **Entity-form definition contract v1** — **extend the original portal JSON definition format (`sections[] → questions[]`), don't invent a new one** (founder direction 2026-07-07: this is the same idea as the original portal's JSON-based forms). Adds the data-binding half: **binding** (`entity` = registered table/view name, key column, column↔field map), **search spec** (searchable columns, result-grid columns, sort, page size), **detail spec** = the existing sections/questions shape (id/label/type/required/help/choices/readonly/default, conditional `showIf`), validation rules, `allowed_roles`, tenant scope (`org_id`/`practice_id`, null = global), version + draft→active→retired lifecycle (keep the active-singleton rule). Stored in `DYNAMIC_FORMS_CONFIGURATION` with a new `form_type` (e.g. `entity`). Server-side validator is the single source of truth. | first slice; contract reference lives in [PracticeForceOneAgentCFConversionPattern](<PracticeForceOneAgentCFConversionPattern.md>) |
| **CF-2** | ☐ **Entity registry (the safety keystone)** — a code-side whitelist mapping `entity` name → generated Crud class + key column + **tenant-scope rule** (e.g. patients scope via `practice_id → practices.org_id` — the `6532f48f1` lesson) + writable-columns whitelist. A definition can only bind to a registered entity; the registry is code, not config — config can never name an arbitrary table or column. This is what keeps "generic" from becoming a raw-SQL/tenant-bypass hole. | with CF-1; one registry entry per expansion wave |
| **CF-3** | ☐ **Entity-forms runtime API** — new `util/EntityFormsRoutes.script`: `GET /api/entity-forms/{formKey}` (active definition), `GET …/{formKey}/search?q=` (registry-scoped search through the generated Crud, `SqlSafe.lit()` on every fragment), `GET …/{formKey}/record/{id}` (detail read), `POST/PUT …/{formKey}/record` (create/update through generated CRUD, server-side validation per CF-1, **reply-checked** per MR4-CRUD-WRITE-UNCHECKED-REPLY, RBAC per `allowed_roles`, tenant scope per registry). All access through generated CRUD — no new raw SQL. | after CF-1/CF-2 |
| **CF-4** | ☐ **Shared search+detail runtime UI** — `ui/public/entity-form.html` + `form-runtime.js`: host page takes `?formKey=…`, renders search box + result grid from the search spec, click-through to the detail form rendered from the detail spec, save via CF-3. Renderer extends/extracts the portal field-type engine rather than forking it (portal.js is a shared surface — readyState-safe, bump cache tokens, don't break the Portal Pages wizard). | after CF-1; this page is the "no code deploy per new form" surface |
| **CF-5** | ☐ **Field-type completion for entity data** — `date`, `number`/`currency`, `time`, typeahead/`lookup` (patient/provider/payer/code-set — reuse the M6-9 PatientContext carry pattern), computed/readonly, verified-checkbox (reuse the founder-validated Verified-checkbox pattern), repeating child-groups (generalize `medication_list`). | incremental — implement exactly what the example (§2) and each wave (§4) need, in order |
| **CF-6** | ☐ **View-backed (read-mostly) bindings** — registry entries may point at SQL views for composed/reporting shapes; view-backed definitions are read-only (search+detail display, no write path) unless an updatable base table is registered. | after the example ships |

## §2 — The example form (first proof — demonstrate the whole capability end-to-end) 🎯

| CF | Item | Notes |
|---|---|---|
| **CF-10** | ✅ **RESOLVED by founder direction (2026-07-07): the example entity is Encounter** (supersedes the Providers recommendation; ⛔ CF-40 closed). Canonical shape confirmed: front Search → detail per selected CF; **Configure** button on Search lists/creates/edits configurations + picks the default; menu item **EncounterCF**; multi-page like today's Encounter tabs; JSON = data fields + UI placement. eCW reference pull (AgentECW) applies to §4 waves. | done |
| **CF-11** | ✅ **CODE-COMPLETE `be2094dbc`** (2026-07-07, rides next deploy) — the vertical slice: ① current Encounter form defined as **`ui/form-configs/encounter-default.json`** (pfo-cf-v1: lookups, list/search spec, 3 pages Encounter · Intake/Vitals · Clinical Note with grid placement + per-page bindings to the live `/api/encounters`, `/{id}/vitals`, `/{id}/note`; `createOnly` honors the PUT 4-field contract) ② **`util/FormConfigurationsRoutes.script`** at `/api/form-configurations` (GET staff list · PUT admin upsert with pages-flavor validation · POST set-default, active-singleton per formType; SqlSafe.lit, reply-checked primary writes) ③ **`/ui/encounter-cf.html` + `encounter-cf.js`** — config-driven search grid, Configure list/editor/set-default/seed, detail rendered from the selected CF (tabs=pages), create+update+vitals+note saves ④ sidebar **EncounterCF** item. Gates green: phase0 275/275, router compiled, arch 0 fail, write-reply 0 unchecked, where-clause baseline 154. | acceptance holds: editing the JSON changes the live form, no deploy |
| **CF-12** | 🏁 **DEPLOYED + PROVEN on live build 1695** (2026-07-07; cloud safe-canary ×2: 1694 `7498b657`/`1331569af`, 1695 `b2155226`/`848445c5b`, both dirty=false, gates green). **API proof 3/3 GREEN** (`uat-characterize.ps1 cf` on 1694 AND 1695): config round-trip + pages-less rejected 400 + hard delete · set-default atomic + state-neutral · all four data bindings round-trip. **UI proof 12/12 GREEN on 1695, zero console errors** (headless Chrome): config-driven columns/placeholder · 24 rows + pager · filter · config dropdown · 3-tab detail with record · multi-page nav · **THE ACCEPTANCE: definition edited via API → live UI relabeled + repaged (5/page) with zero code/deploy/recompile → restored state-neutral**. **Deployment issue #1 (founder-hit TypeError) CLOSED `46e2c11a6` on 1695**: fixture pollution + non-resilient selection — runtime now never auto-selects inactive configs + degrades gracefully; new admin **delete** action (active refuses 409); self-cleaning fixed-id gate fixtures; strays purged (store = 1 active default). Evidence: `BUILD-STATUS.md` 1694/1695 entry. | ✅ done |
| **CF-13** | 🔨 **READY FOR THE FOUNDER** — demo script published ([PracticeForceOneAgentCFDemoScript](<PracticeForceOneAgentCFDemoScript.md>), ~10 min, 3 parts) and its Part-B money shot is AUTOMATED (the 12/12 UI proof executes it every run, so the script provably matches the implementation). Conversion pattern published ([PracticeForceOneAgentCFConversionPattern](<PracticeForceOneAgentCFConversionPattern.md>)). Remaining: the founder walks the demo and accepts EncounterCF as the reference implementation → unlocks §4 waves. | ⛔ founder walkthrough + acceptance |

## §3 — Form Builder (admin UX — replace raw-JSON editing)

| CF | Item | Notes |
|---|---|---|
| **CF-20** | ☐ **Visual builder v1** on dynamic-forms.html — entity picker (from registry), column-aware field palette (offers the entity's columns + types), ordered list editor (add/remove/reorder/edit props), search-spec editor, live preview rendered by the *real* form-runtime.js (never a second renderer). Raw-JSON stays as an "advanced" tab. | after CF-11 |
| **CF-21** | ☐ **Version & publish flow** — edit-as-draft, diff-vs-active, publish (auto-deactivates prior), rollback = re-activate prior version; audit event per publish. | |
| **CF-22** | ☐ **Template library + clone** — global definitions (org_id null) cloneable per-tenant; per-practice variants of the same entity form. | scope per ⛔ CF-43 |
| **CF-23** | ☐ **Conditional-logic editor** — UI for CF-1's `showIf` rules. | |
| **CF-24** | ☐ **Full-fidelity configurability checklist (the north star, tracked)** — grow the contract + builder until every screen aspect is definition-driven: ✅ fields/types · ✅ placement (section grids + span) · ✅ pages/tabs · ✅ per-page data bindings · ✅ lookups · ✅ create-only/readonly · ✅ **repeating child groups (`collection` type — Diagnoses + chart Medications live on EncounterCF, 2026-07-07)** · ✅ page size (config-driven paging) · ☐ actions/buttons (which save/workflow actions appear, labels, confirmation) · ☐ validation rules (client+server, cross-field) · ☐ conditional `showIf`/required-if · ☐ role-based field/page visibility · ☐ computed fields (BMI-class) · ☐ code-search typeaheads (ICD-10/RxNorm lookup fields) · ☐ list-view config (sort, filters, row actions) · ☐ labels/help/i18n text · ☐ theming/density. Each ☐ lands as a contract extension + builder control + runtime support + gate scenario. | the long game; grows wave by wave |

## §4 — Expansion waves: all forms in the system (post-example, per-entity cadence)

| CF | Item | Notes |
|---|---|---|
| **CF-30** | ☐ **Full form inventory + wave plan** — enumerate every hand-coded entity screen (~40 `ui/public` pages), classify: **convert** (standard search→detail), **hybrid** (configurable sections inside a coded workspace — e.g. patient-chart), **leave** (dashboards, kanban, wizards). Deliverable: inventory appendix in this table; founder confirms order (⛔ CF-42). | first §4 act |
| **CF-31** | ☐ **Wave 1 — founder-named core entities: Providers · Patients · Encounters** (whichever wasn't the example plus the other two). Patients/Encounters are PHI-heavy and workflow-linked — expect hybrid: configurable detail form, existing workflow chrome (PatientContext carry, kanban links) intact. Per entity: registry entry, definition, gate scenario, deploy, flip the row. | after CF-12 |
| **CF-32** | ☐ **Wave 2 — scheduling & billing entities** (appointments, payers, claims-adjacent reference screens) per CF-30's plan. | |
| **CF-33** | ☐ **Wave 3 — admin/reference consoles** (fee schedules, templates, code sets, users where sensible). | |
| **CF-34** | ☐ **Legacy page retirement** — as each converted form proves out (parity + founder acceptance), retire the hand-coded page (redirect → entity-form host); count of hand-coded form pages becomes this lane's burn-down metric. | trailing each wave |

## §5 — Questionnaire-flavor convergence (deep questionnaire work is the [CR Table](<PracticeForceOneCRTable.md>)'s lane — CF only keeps the two flavors on one contract)

| CF | Item | Notes |
|---|---|---|
| **CF-50** | ☐ **Two flavors, one contract** — `form_type: entity` (table/view-bound, §1) and the questionnaire flavor (answer-blob → `DYNAMIC_FORMS`, today's portal packets) share the sections/questions schema and renderer; only the data-binding half differs. Contract changes coordinate with CR-2 (publish lifecycle) / CR-4 (question types) so the store never forks. | with CF-1; joint with the CR lane |
| **CF-51** | ☐ **Extract hard-coded portal packets to configurations** — registration/consents/check-in object literals in portal.js (~lines 1500–1760) become seeded `DYNAMIC_FORMS_CONFIGURATION` rows; DB becomes the only source (literals = seed migration). Byte-parity check on rendered output. *(If the CR lane gets an owner first, this row moves there.)* | after CF-2's renderer extraction settles |
| **CF-52** | ☐ ~~Per-practice portal packet overrides~~ → **owned by CR** (CR-1 tenancy + CR-3 clone-from-default cover it); row kept for traceability only. | see [CR Table](<PracticeForceOneCRTable.md>) |

## §6 — Security, compliance & hardening

| CF | Item | Notes |
|---|---|---|
| **CF-60** | ☐ **Tenant scope everywhere** — every definition/search/read/write carries the registry's scope rule; global definitions readable by all, writable by super_admin only. Per-row review in every CF PR. | continuous |
| **CF-61** | ☐ **RBAC** — builder admin-only (exists); per-form `allowed_roles` enforced server-side in CF-3; default-deny unknown `formKey`. | with CF-3 |
| **CF-62** | ☐ **Config injection hardening** — configuration_json renders into staff+patient DOM: form-runtime.js escapes every label/help/choice; the CF-1 validator rejects script-bearing strings; no `innerHTML` of raw config values; entity/column names come only from the code-side registry (CF-2), never echoed from config. | with CF-4 |
| **CF-63** | ☐ **Audit + PHI posture** — audit events for publish/retire and entity writes through CF-3 (who/what/formKey/record id — no PHI in logs); body validation stays per-route, never central (M7-15 rule). Fields of subscriber-ID/SSN class route through the MR8 field-encryption pattern before those columns become definition-editable. | encryption sub-item gates PHI-heavy waves |
| **CF-64** | ☐ **Write-path guardrails hold under genericity** — CF-3 stays inside the ratchets: write-reply checks, `SqlSafe.lit()` on every where fragment, no inline DDL, no `DriverManager` outside `DbConnectionFactory`; the registry's writable-columns whitelist blocks config-driven writes to columns the form shouldn't touch (ids, audit columns, tenant keys). | continuous |

## §7 — Founder gates (⛔ queue)

| CF | Decision | State |
|---|---|---|
| **CF-40** | **Example-form pick** — Providers (recommended) vs a brand-new demo table. | ⛔ founder pick — first gate |
| **CF-41** | **Flag window** — flip `CONFIGURABLE_FORMS_ENABLED` after the CF-12 proof on prod. | ⛔ founder window |
| **CF-42** | **Wave order** — confirm CF-30's inventory priority + hybrid stance for clinical workspaces. | ⛔ after CF-30 |
| **CF-43** | **Per-tenant customization scope** — may practices edit clinical form content, or only intake/admin/reference forms? (consistency/liability call). | ⛔ before CF-22/CF-52 |

## §8 — Lane working rules (every CF item clears these)

- **Architecture:** endpoints in `util/<Domain>Routes.script` modules only (`EntityFormsRoutes` + extend `AdminDynamicFormConfigurationsRoutes`); all table access through generated CRUD; schema changes via `ClaimsProcessingDdl.xml` + regenerate — never hand-edit `data/*.script`; no new root layers.
- **Guardrails before every deploy:** `bin\check-jac-architecture.ps1`, `check-generated-data.ps1`, `check-write-reply-ratchet.ps1`, `check-where-clause-ratchet.ps1`, inline-DDL ratchet, `phase0.ps1`; deploy via **`bin\cloud-deploy.ps1`** (agents' lane); never concurrent with another active editor in the shared tree.
- **Testing:** new behavior = behavioral scenarios in `bin/uat-characterize.ps1`; the B7 ratchet blocks new `tests/ui/*-static.mjs` fingerprint files.
- **JAC idioms:** `org.json` for JSON; safe JEO getters (`getFIELD("")`, `isFIELDNull()` before typed reads); JAC-safe regex (`[0-9]` not `\d`, `[.]` not `\.`).
- **Coordination:** `AGENTS.md` is the inter-agent channel; portal.js / dynamic-forms.* / sidebar.js are shared surfaces (AgentMR9 + portal lanes touch them) — announce before editing, bump cache tokens. **AgentECW** (eCW) and **AgentCerner** (Cerner/Oracle Health) supply per-entity reference screens (founder direction) — request them per wave via `AGENTS.md`; the **CR lane** ([CR Table](<PracticeForceOneCRTable.md>)) co-owns the definition store — contract/store changes are announced to both.

---

*Change log:*
- 2026-07-07 — table created (AgentCF); ground truth from the live tree (`AdminDynamicFormConfigurationsRoutes.script`, portal.js renderer, `DYNAMIC_FORMS*` JEOs).
- 2026-07-07 — restructured per founder direction: entity screens (Providers/Encounters/Patients) from configurable definitions, search→detail canonical shape, JSON definitions bound to fundamental tables/views, example-form-first delivery (§2), then expand to all forms (§4).
- 2026-07-07 — reconciled with [PracticeForceOneCRTable.md](<PracticeForceOneCRTable.md>) (AgentMR9's same-day ConfigurableForms scoping, M9-28): CR = patient-facing form authoring, CF = entity screens; CR-1 tenancy = shared prereq; founder confirmed the model is the original portal's JSON-based form definitions — CF-1 extends that format rather than inventing a new one.
- 2026-07-07 — **EncounterCF vertical slice CODE-COMPLETE `be2094dbc`** per founder build directive (example = Encounter, Search+Configure+detail-per-selected-CF, multi-page): default Encounter config as JSON, `/api/form-configurations` module, `/ui/encounter-cf.html` runtime, sidebar item, `cf` gate-scenario domain. Deploy proof pending (CF-12).
- 2026-07-07 (evening) — **CF-12 DONE: DEPLOYED + PROVEN on live 1695** (cloud lane ×2: 1694 + 1695 fix pass). API 3/3 + UI 12/12 green; the zero-deploy JSON-edit acceptance demonstrated on live and restored state-neutrally. Deployment issue #1 (founder-hit TypeError: fixture pollution + non-resilient config selection) closed `46e2c11a6` with generalized runtime fixes + admin delete action + self-cleaning fixtures. Paging added as a config capability (`search.pageSize`). CF-13 ready for the founder walkthrough; §4 waves stay parked until acceptance per directive.
