# PracticeForceOne — Architecture, Bulletproofing & Standards Assessment (`10/28/2026`)

> **Executive Summary & Assessment Scope**: This document updates the October 13/15, 2026 architectural assessment ([`Architecture10132026.md`](file:///C:/Users/ptm/OneDrive/Documents/GitHub/PracticeForceOne.wiki/Architecture10132026.md)) with a live, evidence-backed deep-dive audit of the **PracticeForceOne (`ArchitectsCompanion`)** platform as of **October 28, 2026** (Schema **`v147`**, PR **`PR-1291`**).
>
> Between October 13 and October 28, 2026, engineering executed an intensive bulletproofing campaign across the application runtime, configurable forms (`CF`) engine, PostgreSQL storage layer, multi-tenant security ratchets, regulatory compliance gates, and deployment pipeline:
> - **All 5 Original Structural Risks Identified in `Architecture10132026.md` Are Now 100% Resolved**:
>   1. **`cf-runtime.js` & `kanban.js` Monolith Decomposition (Phase 1 & Phase 2 Complete)**: `cf-runtime.js` was reduced from **45,030 raw lines (3.75 MB)** to **15,476 raw lines (985 KB — 73.7% byte reduction)** by extracting 258 clinical scales into `engine_configs` (`clinical_scale_catalog`) and decomposing domain widgets into 5 balanced modules under `/ui/js/widgets/`:
>      - `cf-widget-provider-cards.js` (`4,870 lines` / `312 KB`)
>      - `cf-widget-checkin-consents.js` (`4,674 lines` / `298 KB`)
>      - `cf-widget-specialty-modules.js` (`6,702 lines` / `553 KB`)
>      - `cf-widget-anatomical-canvas.js` (`4,457 lines` / `311 KB`)
>      - `cf-widget-pos-checkout.js` (`1,725 lines` / `110 KB`)
>      Hardcoded `encounter_cf` (56 branches) and `checkin_cf` (16 branches) checks were replaced with schema-driven `behaviorPolicy` predicates. `kanban.js` was reduced from **16,330 lines (909 KB)** to a **34-line loader (1.4 KB)** over modular `/ui/js/kanban/` components.
>   2. **Elimination of Dual-Table Form Storage (`dynamic_forms_configuration` ➔ Compatibility View)**: Migration `139_dynamic_forms_compatibility_view.sql` replaced the physical `dynamic_forms_configuration` table with a **PostgreSQL compatibility view (`relkind = 'v'`)** over `engine_configs` (`WHERE config_type = 'form' AND stage = 'prod'`) backed by an `INSTEAD OF INSERT OR UPDATE OR DELETE` trigger (`fn_dynamic_forms_compat_trig()`), and `FormConfigAutoSeed.script` retired container-startup disk overwrites when canonical `blueprint_releases` (`10` releases / `10,913` items / `21,786` compiled `effective_engine_configs` rows) are active.
>   3. **Canary Database Isolation & Incremental Blueprint Promotion**: Added `bin/purge-canary-practice.mjs` (`UAT_CANARY_PRACTICE_ID = '00000000-0000-4000-8000-00000000ca9a'`), `claimsprocessing_canary` isolation in `cloudbuild.yaml` / `cloud-deploy.ps1`, and `--incremental-blueprint` sync mode in `copy-db-local-to-cloud.mjs` and `pfo-int.ps1`.
>   4. **Multi-Tenant Security & Ratchet Debt Burn-Down (`100% ENFORCE`, `0` Violations)**: Expanded static ratchets from **263** to **304 `bin/check-*` gates** with **0 `OBSERVE`-mode scripts remaining**. Burned down `write-practice-ownership` (**18 ➔ 0**), `body-practice-writes` (**317 ➔ 0**, `-100%`), `audit-practice-id` (**92 ➔ 0**, `-100%`), `authorization-parity` (**34 ➔ 0**, `-100%`, `0` revealed / `0` frozen), `request-path-ddl` (**43 ➔ 0 unguarded**), and `write-reply` (**0 unchecked writes**), and fixed pooled-thread `ThreadLocal` (`ESTABLISHED_PRACTICE_ID`) leakage in `RequestContext.script`.
>   5. **Database Schema Quarantine (Wave 1 & Wave 2) & Zero App-Route Raw SQL**: Migrations `140_dormant_archive_schema.sql` and `147_dormant_archive_wave2.sql` quarantined **317 dormant empty tables** out of `public` into `dormant_archive` (reducing `public` base tables from **763 ➔ 495**), and `Query.SqlQuery` / `Write` builders reduced `raw-sql-baseline.json` to **7 total infrastructure sites** (**0** application route files).
> - **Six New Platform Bulletproofing Standards Were Established**:
>   1. **Mandatory 4-Stage Pull Request, Auto-Bytecode Compiler & Independent Code Review Gate (`scripts/pfo-pr.ps1`)** with `Author != Reviewer` enforcement, `CR-01`–`CR-05` static checks, automatic `.script ➔ .class` `javac` compilation into `/app/classes` & `/app/phase1Classes`, SHA-256 tamper verification, and 1-second rollback snapshots (`.review-backups/PR-XXXX/`).
>   2. **End-to-End Effective Business Clock & Testing Date Aging (`ClockHelper` + `public.effective_org_date` + `clinical_consent_effective` + `bin/check-effective-clock.mjs`)** enabling deterministic time-travel testing of 365-day annual consent expiration, Kanban `patient_needs_consent` re-laning, and PMP lookbacks without mutating system clocks.
>   3. **Regulatory eRx & Cross-Facility Clinical Safety Guards**, including Oklahoma OBNDD (`providers.obn_number`), DEA Schedule II–V validation, 180-day Oklahoma PMP lookback (`63 O.S. § 2-309D`), and cross-facility NPI double-booking conflict prevention.
>   4. **Demographic & Form Hygiene Invariants** (dropping Cell Phone `phoneCell` across all surfaces in favor of `phoneHome` + `phoneWork`, placing `ssnLastFour` beside `dateOfBirth`, and enforcing `CFForm.cancelPage` + dirty-state navigation prompts).
>   5. **Strict Four-Tier Promotion Topology (`DEV :8080 ➔ INT :8090 ➔ PREPROD ➔ PROD`)** with zero direct container/DB mutation outside approved PRs.

---

## 1. Resolution Scorecard: Original Top 5 Structural Risks (`Oct 13 ➔ Oct 28, 2026`)

| # | Original Finding (`Architecture10132026.md`) | Oct 13, 2026 Baseline | Oct 28, 2026 Live State (`v147`) | Status |
| :- | :--- | :--- | :--- | :--- |
| **1** | **Frontend Monoliths (`cf-runtime.js` & `kanban.js`) & Schema-Specific Branches** | `cf-runtime.js`: **45,030 lines** (`40,833` SLOC / `3.75 MB`), `258` inline clinical scales, `56` `'encounter_cf'` & `16` `'checkin_cf'` branches.<br>`kanban.js`: **16,330 lines** (`909 KB`). | `cf-runtime.js`: **15,476 lines** (`13,709` SLOC / `985 KB`, **-73.7% bytes**). Scales moved to `engine_configs`; widgets split into **5 modular files** (`cf-widget-provider-cards.js`, `cf-widget-checkin-consents.js`, `cf-widget-specialty-modules.js`, `cf-widget-anatomical-canvas.js`, `cf-widget-pos-checkout.js`, all `< 6,750` lines).<br>`kanban.js`: **34-line loader** (`1.4 KB`) over `/ui/js/kanban/`. | **RESOLVED (100%)** |
| **2** | **Split-Brain Form Storage (`engine_configs` vs. `dynamic_forms_configuration` vs. On-Disk JSONs)** | Dual physical tables (`engine_configs` + `dynamic_forms_configuration`) + container startup disk overwrite in `FormConfigAutoSeed.script`. | `dynamic_forms_configuration` converted to a **PostgreSQL compatibility view (`relkind = 'v'`)** over `engine_configs` with `INSTEAD OF` trigger (`139_dynamic_forms_compatibility_view.sql`). `FormConfigAutoSeed` skips disk seed when `blueprint_releases` (`10` releases / `10,913` items) are active. | **RESOLVED (100%)** |
| **3** | **Canary UAT Contention & Full-DB Overwrite Risk in Deployment Pipeline** | Canary shared live `ReCenter Oasis` UUID; `copy-db-local-to-cloud.mjs` defaulted to full `pg_restore --clean`. | Dedicated `UAT_CANARY_PRACTICE_ID` (`00000000-0000-4000-8000-00000000ca9a`) + `bin/purge-canary-practice.mjs`, `claimsprocessing_canary` DB in `cloudbuild.yaml`, and `--incremental-blueprint` sync mode in `copy-db-local-to-cloud.mjs` & `pfo-int.ps1`. | **RESOLVED (100%)** |
| **4** | **Multi-Tenant Security, Request-Path DDL & Ratchet Baseline Debt** | `write-practice-ownership`: `18` files<br>`body-practice-writes`: `317` sites<br>`audit-practice-id`: `92` sites<br>`authorization-parity`: `34` sites<br>`request-path-ddl`: `43` unguarded<br>`RequestContext` pooled-thread leak risk. | `write-practice-ownership`: **0 files (-100%)**<br>`body-practice-writes`: **0 sites (-100%)**<br>`audit-practice-id`: **0 sites (-100%)**<br>`authorization-parity`: **0 sites (-100%, 0 revealed)**<br>`request-path-ddl`: **0 unguarded (-100%)**<br>`write-reply`: **0 unchecked writes**<br>`RequestContext` clears `ESTABLISHED_PRACTICE_ID.remove()` on every request. | **RESOLVED (100%)** |
| **5** | **Database Table Sprawl (`763` Tables) & Raw SQL Bypassing `Query`/`Write`** | `763` base tables in `public` (~700 empty); raw SQL widespread across `util/*.script`. | **317 dormant empty tables** quarantined into `dormant_archive` (`140` & `147`), reducing `public` base tables from **763 ➔ 495 (-35.1%)**. Fluent `Query.SqlQuery` / `Write` builders reduced `raw-sql-baseline.json` to **7 sites** (**0** app routes; only the 5 DB persistence primitives). | **RESOLVED (100%)** |

---

## 2. True SLOC, Modular Decomposition & Platform Inventory (`Oct 13 vs. Oct 28, 2026`)

### 2.1 Master Codebase & Runtime Inventory Delta

| Architectural Tier / Subsystem | Oct 13, 2026 Files | Oct 28, 2026 Files | Oct 13, 2026 SLOC | Oct 28, 2026 SLOC | Oct 28, 2026 Raw Lines | Delta & Architectural Driver |
| :--- | ---: | ---: | ---: | ---: | ---: | :--- |
| **1. Handwritten Backend (`util/*.script` + Top-Level `.script`)** | 290 | **295** | 127,719 | **130,329** | 146,194 | `+5` utility modules (`ClockHelper`, `EffectiveConfigService`, `PracticeProvisioner`, `SinchService`, etc.) + OBNDD/PMP/Effective Clock routes |
| **2. Generated JEO / CRUD Layer (`data/*.script` + `event/*.script`)** | 1,687 | **1,687** | 405,361 | **405,361** | 493,658 | Stable (`0` churn; 317 dormant tables quarantined safely via `search_path`) |
| **3. Handwritten Java Kernel (`src/**/*.java`)** | 25 | **26** | 3,477 | **3,489** | 4,297 | Stable core HTTP/DB/compiler bootstrap |
| **4. Frontend UI JavaScript (`ui/public/**/*.js`)** | 79 | **94** | 85,297 | **67,755** | 75,358 | **-17,542 SLOC (-20.6%)** via scale extraction to `engine_configs` & modularization into 5 `/ui/js/widgets/` bundles and `/ui/js/kanban/` |
| **5. Frontend HTML Views (`ui/public/**/*.html`)** | 59 | **59** | 11,033 | **11,091** | 11,998 | Stable (`cf.html` + `portal/intake-cf.html` + `patient-chart-cf.html`) |
| **6. SQL Migrations (`db/migrations/*.sql`)** | 142 | **151** | 18,389 | **19,868** | 23,662 | Added Migrations `139`–`147` (compatibility view, `dormant_archive` Waves 1–2, enterprise seed, blueprint trees, `146_testing_date_consent_aging.sql`) |
| **7. Static Ratchets & Tooling (`bin/check-*` + `scripts/*.ps1`)** | 263 checks | **304 checks + 27 PS1** | ~98,000 | **114,320** | 129,580 | `+41` new `ENFORCE`-mode static ratchets (including `check-effective-clock.mjs`) + `scripts/pfo-pr.ps1` 4-stage PR & auto-`javac` engine |
| **TOTAL HANDWRITTEN APPLICATION CODE (Tiers 1 + 3 + 4 + 5 + 6)** | **595** | **625** | **245,915** | **232,532** | **261,509** | **Net reduction of `-13,383` handwritten SLOC** while adding full multi-practice blueprints, PR governance, OBNDD/PMP, and Effective Clock |

### 2.2 Frontend Decomposition Breakdown (`ui/public/js/` — Phase 1 & Phase 2 Complete)

On October 13, 2026, two files (`cf-runtime.js` and `kanban.js`) accounted for **71.5% of all frontend JavaScript**. As of October 28, 2026, the frontend runtime is decomposed into focused modules where no widget file exceeds `6,702` lines:

| Module Path | Oct 13, 2026 Raw Lines (Size) | Oct 28, 2026 Raw Lines | Oct 28, 2026 Size | Role & Responsibility |
| :--- | ---: | ---: | ---: | :--- |
| [`ui/public/js/cf-runtime.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/cf-runtime.js) | `45,030` (`3.75 MB`) | **15,476** | **985 KB** | Core `pfo-cf-v1` schema interpreter, data binder, dirty-state & `cancelPage` guard, `window.__cfEffectiveNow()`, and `window.__cfRuntimeCtx` bridge |
| [`ui/public/js/widgets/cf-widget-provider-cards.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/widgets/cf-widget-provider-cards.js) | *(Inline in `cf-runtime.js`)* | **4,870** | **312 KB** | Provider card field renderers (`__renderProviderCardField`), signed encounter lock, clinical note addendums, forms catalog search, and signature/file-upload helpers |
| [`ui/public/js/widgets/cf-widget-checkin-consents.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/widgets/cf-widget-checkin-consents.js) | *(Inline in `cf-runtime.js`)* | **4,674** | **298 KB** | Check-in screening & blocker quarantine/resolution, check-in consent summary, scheduling slot/calendar grids, collections, and embedded clinical doc overlays |
| [`ui/public/js/widgets/cf-widget-specialty-modules.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/widgets/cf-widget-specialty-modules.js) | *(Inline in `cf-runtime.js`)* | **6,702** | **553 KB** | Documentation Inference Engine, clinical lookup/rowset syncs, specialty clinical module syncs (`__atp*`, `__phx*`, `__lop*`, `__declScaleSync`), and eRx/PMP/Weno modals |
| [`ui/public/js/widgets/cf-widget-anatomical-canvas.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/widgets/cf-widget-anatomical-canvas.js) | *(Inline in `cf-runtime.js`)* | **4,457** | **311 KB** | Extracted facial/body anatomical injection canvas, regional scale overlays, and before/after media comparison widgets |
| [`ui/public/js/widgets/cf-widget-pos-checkout.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/widgets/cf-widget-pos-checkout.js) | *(Inline in `cf-runtime.js`)* | **1,725** | **110 KB** | Extracted cash-pay POS register, retail/service checkout cart, quote calculator, and split-tender payment widgets |
| [`ui/public/kanban.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/kanban.js) | `16,330` (`909 KB`) | **34** | **1.4 KB** | Thin loader delegating to `/ui/js/kanban/kanban-board-core.js` and sub-modules |
| [`ui/public/js/kanban/kanban-board-core.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/kanban/kanban-board-core.js) | *(Inline in `kanban.js`)* | **9,642** | **595 KB** | Core multi-lane Kanban board state machine, role-perspective switcher, `__pfoTestingDateEnabled` lookback, and real-time card sync |

### 2.3 PostgreSQL Database & Blueprint Store Inventory (`Schema v147`)

| Database Metric (`pfo-postgres / claimsprocessing`) | Oct 13, 2026 (`v138`) | Oct 28, 2026 (`v147`) | Architectural Significance |
| :--- | ---: | ---: | :--- |
| **Schema Version (`schema_version`)** | `138` | **`147`** | `+9` forward-only numbered migrations (`139`–`147`) |
| **Base Tables in `public` Schema** | `763` | **`495`** | **-35.1% reduction** in `public` schema clutter; all 495 remaining tables are either populated or directly referenced by backend code/FKs |
| **Quarantined Tables in `dormant_archive` Schema** | `0` | **`317`** | Dormant zero-row unreferenced tables isolated in `dormant_archive` (`140` & `147`) |
| **Views in `public` Schema (`relkind = 'v'`)** | `14` | **`16`** | Includes `dynamic_forms_configuration` compatibility view (`139`) & Effective Clock `clinical_consent_effective` (`146`) |
| **`engine_configs` Rows (`prod` + `preprod`)** | `11,226` | **`11,231`** | Canonical runtime store for `form`, `clinical_scale_catalog`, `menu`, `kanban_panel`, `capability`, `behavior_policy`, `workflow_lane`, etc. |
| **`blueprint_releases` (Immutable SemVer Releases)** | `2` | **`10`** | `OasisBaseline@1.0.0`, `OasisBaseline@1.1.0`, `@pfo/tree-medical-primary@1.0.0`, `@pfo/tree-medical-primary@1.1.0`, plus 6 `@pfo/pack-*` mixins |
| **`blueprint_release_items` Rows** | `10,746` | **`10,913`** | Immutable configuration items across base trees and feature packs |
| **`effective_engine_configs` Materialized Rows** | `0` | **`21,786`** | Pre-compiled practice configuration rows with provenance (`source_release_id`, `resolution_trace`) |

---

## 3. Directive & Static Ratchet Compliance Matrix (`ADR-009` & `Rulings 10–123`)

As of October 28, 2026, all **304** `bin/check-*` static analysis scripts run in **`ENFORCE` mode** (`0` `OBSERVE`-only scripts remain), and **every single security, tenant-ownership, DDL, and write-reply baseline is locked at `0` violations**:

| Ratchet / Directive Gate | Baseline / Gate File | Oct 13, 2026 Count | Oct 28, 2026 Count | Burn-Down % | Current Enforcement Status |
| :--- | :--- | ---: | ---: | ---: | :--- |
| **Write Practice Ownership (`Ruling 10` / `ADR-009`)** | `bin/write-practice-ownership-baseline.json` | `18` files | **`0` files** | **-100.0%** | **LOCKED AT ZERO (`ENFORCE`)** |
| **Body Practice Writes (`Ruling 10` / `ADR-009`)** | `bin/body-practice-writes-baseline.json` | `317` sites | **`0` sites** | **-100.0%** | **LOCKED AT ZERO (`ENFORCE`)** |
| **Audit `PRACTICE_ID` Stamping (`Ruling 122`)** | `bin/audit-practice-id-baseline.json` | `92` sites | **`0` sites** (`101/101` stamped) | **-100.0%** | **LOCKED AT ZERO (`ENFORCE`)** |
| **Read/Write Authorization Parity (`Ruling 20`)** | `bin/authorization-parity-baseline.json` | `34` sites | **`0` sites** (`0` revealed) | **-100.0%** | **LOCKED AT ZERO (`ENFORCE`)** |
| **Request-Path DDL Prohibition (`Ruling 50`)** | `bin/check-request-path-ddl.mjs` | `43` unguarded | **`0` unguarded** (`65/65` guarded) | **-100.0%** | **LOCKED AT ZERO (`ENFORCE`)** |
| **JEO Write Reply Verification (`Ruling 35`)** | `bin/write-reply-baseline.json` | `289` unchecked | **`0` unchecked** (`ceiling: 0`) | **-100.0%** | **LOCKED AT ZERO (`ENFORCE`)** |
| **Raw SQL Centralization (`Ruling 123`)** | `bin/raw-sql-baseline.json` | ~`95` files | **`7` sites in `5` DB primitives** (`0` app routes) | **-100.0% in routes** | **LOCKED AT `7` (`ENFORCE`)** — Only `DbConnectionFactory`, `JacUidUpdateHelper`, `Query`, `SchemaLifecycle`, `Write` |
| **Unified Effective Clock & Testing Date Aging** | `bin/check-effective-clock.mjs` | Unchecked | **`10/10` invariants** | **100% verified** | **`ENFORCE`** across SQL view, Java `ClockHelper`, and JS `__cfEffectiveNow` |

---

## 4. Bulletproofing & Architecture Standards Established (`Oct 15 – Oct 28, 2026`)

1. **Mandatory 4-Stage Pull Request, Auto-Bytecode Compiler & Independent Code Review Gate (`scripts/pfo-pr.ps1`)**:
   - Enforces `create ➔ approve (Author != Reviewer) ➔ merge ➔ promote` across all changes.
   - **Auto-`javac` Compilation on Merge/Promote**: Whenever a PR modifies any `jac2024/app/**/*.script` file, `Deploy-PrToEnvironment` in `scripts/pfo-pr.ps1` automatically transpiles the `.script` header and invokes `javac --release 17 -cp "/app/classes:/app/phase1Classes:/app/lib/*:/app/lib/pdf/*:/app/lib/opensearch/*" -d /app/classes` inside `pfo-app` / `pfo-app-int` (and syncs `/app/phase1Classes` when shadowed), eliminating any possibility of `.script` source vs. `.class` bytecode drift.
2. **End-to-End Effective Business Clock & Testing Date Aging (`Migration 146`, `ClockHelper`, `bin/check-effective-clock.mjs`)**:
   - `public.effective_org_date(uuid)` and `public.effective_practice_date(uuid)` drive `public.clinical_consent_effective` (365-day annual clinical consent expiry & 730-day marketing consent expiry).
   - `ClockHelper.today(orgId, conn)` / `ClockHelper.now(orgId, conn)` and `window.__cfEffectiveNow()` synchronize consent aging, Kanban `patient_needs_consent` re-laning, 30-day board lookbacks, and 180-day Oklahoma PMP checks.
3. **Regulatory Clinical Safety & Multi-Facility Conflict Hardening**:
   - Oklahoma OBNDD (`providers.obn_number`), DEA Schedule II–V validation, and 180-day Oklahoma PMP lookback (`63 O.S. § 2-309D`) enforced in `MdToolboxErxAdapter.script` and `ErxRoutes.script`.
   - Cross-facility shared provider NPI conflict check in `SchedulingRoutes.script` prevents double-booking a clinician across sibling clinics in the same organization.
   - Pooled-thread `ThreadLocal` cleanup (`ESTABLISHED_PRACTICE_ID.remove()`) enforced in `RequestContext.script`.
