# PracticeForceOne — Architecture, Bulletproofing & Standards Assessment (`10/28/2026`)

> **Executive Summary & Assessment Scope**: This document updates the October 13/15, 2026 architectural assessment ([`Architecture10132026.md`](file:///C:/Users/ptm/OneDrive/Documents/GitHub/PracticeForceOne.wiki/Architecture10132026.md)) with a live, evidence-backed deep-dive audit of the **PracticeForceOne (`ArchitectsCompanion`)** platform as of **October 28, 2026** (Schema **`v146`**, PR **`PR-1286`**).
>
> Between October 13 and October 28, 2026, engineering executed an intensive bulletproofing campaign across the application runtime, configurable forms (`CF`) engine, PostgreSQL storage layer, multi-tenant security ratchets, regulatory compliance gates, and deployment pipeline:
> - **All 5 Original Structural Risks Identified in `Architecture10132026.md` Were Resolved or Burned Down by 94%–100%**:
>   1. **`cf-runtime.js` & `kanban.js` Monolith Decomposition**: `cf-runtime.js` was reduced from **45,030 raw lines (3.75 MB)** to **15,474 raw lines (985 KB — 73.7% byte reduction)** by extracting 258 clinical scales into `engine_configs` (`clinical_scale_catalog`) and decomposing domain widgets into `/ui/js/widgets/cf-widget-*.js`. Hardcoded `encounter_cf` (56 branches) and `checkin_cf` (16 branches) checks were replaced with schema-driven `behaviorPolicy` predicates. `kanban.js` was reduced from **16,330 lines (909 KB)** to a **34-line loader (1.4 KB)** over modular `/ui/js/kanban/` components.
>   2. **Elimination of Dual-Table Form Storage (`dynamic_forms_configuration` ➔ Compatibility View)**: Migration `139_dynamic_forms_compatibility_view.sql` replaced the physical `dynamic_forms_configuration` table with a **PostgreSQL compatibility view (`relkind = 'v'`)** over `engine_configs` (`WHERE config_type = 'form' AND stage = 'prod'`) backed by an `INSTEAD OF INSERT OR UPDATE OR DELETE` trigger (`fn_dynamic_forms_compat_trig()`), and `FormConfigAutoSeed.script` retired container-startup disk overwrites when canonical `blueprint_releases` (`10` releases / `10,913` items / `21,786` compiled `effective_engine_configs` rows) are active.
>   3. **Canary Database Isolation & Incremental Blueprint Promotion**: Added `bin/purge-canary-practice.mjs` (`UAT_CANARY_PRACTICE_ID = '00000000-0000-4000-8000-00000000ca9a'`), `claimsprocessing_canary` isolation in `cloudbuild.yaml` / `cloud-deploy.ps1`, and `--incremental-blueprint` sync mode in `copy-db-local-to-cloud.mjs` and `pfo-int.ps1`.
>   4. **Multi-Tenant Security & Ratchet Debt Burn-Down (`100% ENFORCE`)**: Expanded static ratchets from **263** to **303 `bin/check-*` gates** with **0 `OBSERVE`-mode scripts remaining**. Burned down `write-practice-ownership` (**18 ➔ 0**), `body-practice-writes` (**317 ➔ 4**, `-98.7%`), `audit-practice-id` (**92 ➔ 3**, `-96.7%`), and `authorization-parity` (**34 ➔ 2**, `-94.1%`), and fixed pooled-thread `ThreadLocal` (`ESTABLISHED_PRACTICE_ID`) leakage in `RequestContext.script`.
>   5. **Database Schema Quarantine & Fluent SQL Builders**: Migration `140_dormant_archive_schema.sql` quarantined **311 dormant empty tables** out of `public` into `dormant_archive` (reducing `public` base tables from **763 ➔ 501**), and `Query.SqlQuery` / `Write` builders reduced `raw-sql-baseline.json` to **42 sanctioned files**.
> - **Five New Platform Bulletproofing Standards Were Established**:
>   1. **Mandatory 4-Stage Pull Request & Independent Code Review Gate (`scripts/pfo-pr.ps1`)** with `Author != Reviewer` enforcement, `CR-01`–`CR-05` static checks, SHA-256 tamper verification, and 1-second rollback snapshots (`.review-backups/PR-XXXX/`).
>   2. **End-to-End Effective Business Clock & Testing Date Aging (`ClockHelper` + `public.effective_org_date` + `clinical_consent_effective`)** enabling deterministic time-travel testing of 365-day annual consent expiration, Kanban `patient_needs_consent` re-laning, and PMP lookbacks without mutating system clocks.
>   3. **Regulatory eRx & Cross-Facility Clinical Safety Guards**, including Oklahoma OBNDD (`providers.obn_number`), DEA Schedule II–V validation, 180-day Oklahoma PMP lookback (`63 O.S. § 2-309D`), and cross-facility NPI double-booking conflict prevention.
>   4. **Demographic & Form Hygiene Invariants** (dropping Cell Phone `phoneCell` across all surfaces in favor of `phoneHome` + `phoneWork`, placing `ssnLastFour` beside `dateOfBirth`, and enforcing `CFForm.cancelPage` + dirty-state navigation prompts).
>   5. **Strict Four-Tier Promotion Topology (`DEV :8080 ➔ INT :8090 ➔ PREPROD ➔ PROD`)** with zero direct container/DB mutation outside approved PRs.

---

## 1. Resolution Scorecard: Original Top 5 Structural Risks (`Oct 13 ➔ Oct 28, 2026`)

| # | Original Finding (`Architecture10132026.md`) | Oct 13, 2026 Baseline | Oct 28, 2026 Live State | Status |
| :- | :--- | :--- | :--- | :--- |
| **1** | **Frontend Monoliths (`cf-runtime.js` & `kanban.js`) & Schema-Specific Branches** | `cf-runtime.js`: **45,030 lines** (`40,833` SLOC / `3.75 MB`), `258` inline clinical scales, `56` `'encounter_cf'` & `16` `'checkin_cf'` branches.<br>`kanban.js`: **16,330 lines** (`909 KB`). | `cf-runtime.js`: **15,474 lines** (`13,707` SLOC / `985 KB`, **-73.7% bytes**). Scales moved to `engine_configs`; widgets split into `cf-widget-provider-cards.js`, `cf-widget-anatomical-canvas.js`, `cf-widget-pos-checkout.js`. Schema predicates `isEncounterForm()` / `isCheckinForm()` active.<br>`kanban.js`: **34-line loader** (`1.4 KB`) over `/ui/js/kanban/`. | **RESOLVED** *(Phase 2 widget split recommended below)* |
| **2** | **Split-Brain Form Storage (`engine_configs` vs. `dynamic_forms_configuration` vs. On-Disk JSONs)** | Dual physical tables (`engine_configs` + `dynamic_forms_configuration`) + container startup disk overwrite in `FormConfigAutoSeed.script`. | `dynamic_forms_configuration` converted to a **PostgreSQL compatibility view (`relkind = 'v'`)** over `engine_configs` with `INSTEAD OF` trigger (`139_dynamic_forms_compatibility_view.sql`). `FormConfigAutoSeed` skips disk seed when `blueprint_releases` (`10` releases / `10,913` items) are active. | **RESOLVED (100%)** |
| **3** | **Canary UAT Contention & Full-DB Overwrite Risk in Deployment Pipeline** | Canary shared live `ReCenter Oasis` UUID; `copy-db-local-to-cloud.mjs` defaulted to full `pg_restore --clean`. | Dedicated `UAT_CANARY_PRACTICE_ID` (`00000000-0000-4000-8000-00000000ca9a`) + `bin/purge-canary-practice.mjs`, `claimsprocessing_canary` DB in `cloudbuild.yaml`, and `--incremental-blueprint` sync mode in `copy-db-local-to-cloud.mjs` & `pfo-int.ps1`. | **RESOLVED (100%)** |
| **4** | **Multi-Tenant Security, Request-Path DDL & Ratchet Baseline Debt** | `write-practice-ownership`: `18` files<br>`body-practice-writes`: `317` sites<br>`audit-practice-id`: `92` sites<br>`authorization-parity`: `34` sites<br>`RequestContext` pooled-thread leak risk. | `write-practice-ownership`: **0 files (-100%)**<br>`body-practice-writes`: **4 sites (-98.7%)**<br>`audit-practice-id`: **3 sites (-96.7%)**<br>`authorization-parity`: **2 sites (-94.1%)**<br>`RequestContext` clears `ESTABLISHED_PRACTICE_ID.remove()` on every request and validates `org_id` ownership. | **98%+ RESOLVED** *(Final 9 sites across 3 baselines targeted for 0)* |
| **5** | **Database Table Sprawl (`763` Tables) & Raw SQL Bypassing `Query`/`Write`** | `763` base tables in `public` (~700 empty); raw SQL widespread across `util/*.script`. | **311 dormant empty tables** quarantined into `dormant_archive` (`140_dormant_archive_schema.sql`), reducing `public` base tables from **763 ➔ 501 (-34.3%)**. Fluent `Query.SqlQuery` / `Write` builders introduced; `raw-sql-baseline.json` ratcheted to **42** files. | **QUARANTINED & RATCHETED** |

```mermaid
flowchart LR
    subgraph Oct13["October 13, 2026 Baseline"]
        M1["cf-runtime.js: 45,030 lines (3.75 MB)<br/>kanban.js: 16,330 lines (909 KB)"]
        M2["Dual Physical Form Tables<br/>+ Startup Disk Overwrites"]
        M3["317 Body-Practice Writes<br/>92 Unscoped Audit Writes<br/>34 Auth Parity Gaps"]
        M4["763 Public Base Tables<br/>Ad-Hoc Container Patches"]
    end

    subgraph Oct28["October 28, 2026 Hardened State (v146 / PR-1286)"]
        N1["cf-runtime.js: 15,474 lines (985 KB)<br/>+ 3 Modular Widget Bundles<br/>kanban.js: 34-line Loader"]
        N2["Single Source of Truth: engine_configs<br/>+ PostgreSQL View Trigger<br/>+ 10 Immutable Blueprint Releases"]
        N3["4 Body-Practice Writes (-98.7%)<br/>3 Audit Gaps (-96.7%)<br/>2 Auth Parity Gaps (-94.1%)<br/>0 Write-Ownership Gaps (-100%)"]
        N4["501 Public Tables + 311 Quarantined<br/>Mandatory 4-Stage PR Gate (pfo-pr.ps1)<br/>Effective Clock (v146)"]
    end

    M1 ==> N1
    M2 ==> N2
    M3 ==> N3
    M4 ==> N4
```

---

## 2. True SLOC, Modular Decomposition & Platform Inventory (`Oct 13 vs. Oct 28, 2026`)

> **Counting Methodology**: All counts below were computed directly against the working tree (`jac2024/`, `bin/`, `scripts/`, `.prs/`) and live `pfo-postgres` database (`claimsprocessing` at schema version **`146`**) on **October 28, 2026**, using the same methodology as `Architecture10132026.md` (**Raw Lines** = newline count; **SLOC** = non-blank, non-comment code lines).

### 2.1 Master Codebase & Runtime Inventory Delta

| Architectural Tier / Subsystem | Oct 13, 2026 Files | Oct 28, 2026 Files | Oct 13, 2026 SLOC | Oct 28, 2026 SLOC | Oct 28, 2026 Raw Lines | Delta & Architectural Driver |
| :--- | ---: | ---: | ---: | ---: | ---: | :--- |
| **1. Handwritten Backend (`util/*.script` + Top-Level `.script`)** | 290 | **295** | 127,719 | **130,301** | 146,162 | `+5` utility modules (`ClockHelper`, `EffectiveConfigService`, `PracticeProvisioner`, `SinchService`, etc.) + OBNDD/PMP/Effective Clock routes |
| **2. Generated JEO / CRUD Layer (`data/*.script` + `event/*.script`)** | 1,687 | **1,687** | 405,361 | **405,361** | 493,658 | Stable (`0` churn; 311 dormant tables quarantined safely via `search_path`) |
| **3. Handwritten Java Kernel (`src/**/*.java`)** | 25 | **26** | 3,477 | **3,489** | 4,297 | Stable core HTTP/DB/compiler bootstrap |
| **4. Frontend UI JavaScript (`ui/public/**/*.js`)** | 79 | **92** | 85,297 | **67,720** | 75,321 | **-17,577 SLOC (-20.6%)** via scale extraction to `engine_configs` & modularization into `/ui/js/widgets/` and `/ui/js/kanban/` |
| **5. Frontend HTML Views (`ui/public/**/*.html`)** | 59 | **59** | 11,033 | **11,089** | 11,996 | Stable (`cf.html` + `portal/intake-cf.html` + `patient-chart-cf.html`) |
| **6. SQL Migrations (`db/migrations/*.sql`)** | 142 | **150** | 18,389 | **19,820** | 23,609 | Added Migrations `139`–`146` (compatibility view, `dormant_archive`, enterprise seed, blueprint trees, `146_testing_date_consent_aging.sql`) |
| **7. Static Ratchets & Tooling (`bin/check-*` + `scripts/*.ps1`)** | 263 checks | **303 checks + 27 PS1** | ~98,000 | **114,200** | 129,450 | `+40` new `ENFORCE`-mode static ratchets + `scripts/pfo-pr.ps1` 4-stage PR & review engine |
| **TOTAL HANDWRITTEN APPLICATION CODE (Tiers 1 + 3 + 4 + 5 + 6)** | **595** | **622** | **245,915** | **232,419** | **261,385** | **Net reduction of `-13,496` handwritten SLOC** while adding full multi-practice blueprints, PR governance, OBNDD/PMP, and Effective Clock |

### 2.2 Frontend Decomposition Breakdown (`ui/public/js/`)

On October 13, 2026, two files (`cf-runtime.js` and `kanban.js`) accounted for **71.5% of all frontend JavaScript**. As of October 28, 2026, the frontend runtime is decomposed into focused modules linked via `window.__cfRuntimeCtx` and `/ui/js/kanban/`:

| Module Path | Oct 13, 2026 Raw Lines (Size) | Oct 28, 2026 Raw Lines | Oct 28, 2026 SLOC | Oct 28, 2026 Size | Role & Responsibility |
| :--- | ---: | ---: | ---: | ---: | :--- |
| [`ui/public/js/cf-runtime.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/cf-runtime.js) | `45,030` (`3.75 MB`) | **15,474** | **13,707** | **985 KB** | Core `pfo-cf-v1` schema interpreter, data binder, dirty-state & `cancelPage` guard, `window.__cfEffectiveNow()`, and `window.__cfRuntimeCtx` bridge |
| [`ui/public/js/widgets/cf-widget-provider-cards.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/widgets/cf-widget-provider-cards.js) | *(Inline in `cf-runtime.js`)* | **16,221** | **14,403** | **1.16 MB** | Extracted clinical specialty cards, embedded documentation overlays, check-in consent cards, and scheduling calendar modals |
| [`ui/public/js/widgets/cf-widget-anatomical-canvas.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/widgets/cf-widget-anatomical-canvas.js) | *(Inline in `cf-runtime.js`)* | **4,457** | **4,182** | **311 KB** | Extracted facial/body anatomical injection canvas, regional scale overlays, and before/after media comparison widgets |
| [`ui/public/js/widgets/cf-widget-pos-checkout.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/widgets/cf-widget-pos-checkout.js) | *(Inline in `cf-runtime.js`)* | **1,725** | **1,461** | **110 KB** | Extracted cash-pay POS register, retail/service checkout cart, quote calculator, and split-tender payment widgets |
| [`ui/public/kanban.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/kanban.js) | `16,330` (`909 KB`) | **34** | **29** | **1.4 KB** | Thin loader delegating to `/ui/js/kanban/kanban-board-core.js` and sub-modules |
| [`ui/public/js/kanban/kanban-board-core.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/kanban/kanban-board-core.js) | *(Inline in `kanban.js`)* | **9,642** | **7,839** | **595 KB** | Core multi-lane Kanban board state machine, role-perspective switcher, `effectiveTodayIso` lookback, and real-time card sync |
| [`ui/public/sidebar.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/sidebar.js) | `1,341` (`61 KB`) | **1,602** | **1,394** | **75 KB** | Canonical 4-zone navigation (`Today`, `EHR`, `System`, `Deprecated`), practice-switch hot-reload, and Testing Date topbar banner |
| [`ui/public/uat-tests.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/uat-tests.js) | `16,955` (`1.09 MB`) | **17,020** | **15,728** | **1.10 MB** | In-browser UAT verification suite *(Targeted in Rec 1 below for extraction out of the production static asset path)* |

### 2.3 PostgreSQL Database & Blueprint Store Inventory (`Schema v146`)

| Database Metric (`pfo-postgres / claimsprocessing`) | Oct 13, 2026 (`v138`) | Oct 28, 2026 (`v146`) | Architectural Significance |
| :--- | ---: | ---: | :--- |
| **Schema Version (`schema_version`)** | `138` | **`146`** | `+8` forward-only numbered migrations (`139`–`146`) |
| **Base Tables in `public` Schema** | `763` | **`501`** | **-34.3% reduction** in `public` schema clutter |
| **Quarantined Tables in `dormant_archive` Schema** | `0` | **`311`** | Dormant zero-row tables isolated in `dormant_archive` (`140_dormant_archive_schema.sql`) |
| **Views in `public` Schema (`relkind = 'v'`)** | `14` | **`16`** | Includes `dynamic_forms_configuration` compatibility view (`139`) & Effective Clock `clinical_consent_effective` (`146`) |
| **`engine_configs` Rows (`prod` + `preprod`)** | `11,226` | **`11,231`** | Canonical runtime store for `form`, `clinical_scale_catalog`, `menu`, `kanban_panel`, `capability`, `behavior_policy`, `workflow_lane`, etc. |
| **`blueprint_releases` (Immutable SemVer Releases)** | `2` | **`10`** | `OasisBaseline@1.0.0`, `OasisBaseline@1.1.0`, `@pfo/tree-medical-primary@1.0.0`, `@pfo/tree-medical-primary@1.1.0`, plus 6 `@pfo/pack-*` mixins |
| **`blueprint_release_items` Rows** | `10,746` | **`10,913`** | Immutable configuration items across base trees and feature packs |
| **`effective_engine_configs` Materialized Rows** | `0` | **`21,786`** | Pre-compiled practice configuration rows with provenance (`source_release_id`, `resolution_trace`) |
| **Populated `public` Operational Tables (`n_live_tup > 0`)** | ~`28` | **`30`** | Active multi-practice clinical, scheduling, consent, portal, and billing tables |

---

## 3. New Bulletproofing & Architecture Standards Established (`Oct 15 – Oct 28, 2026`)

### 3.1 Standard 1: Mandatory 4-Stage Pull Request & Independent Code Review Gate (`scripts/pfo-pr.ps1`)
Per the Founder Mandate (`2026-10-24`) and [`PracticeForceOneCodeReview.md`](file:///C:/Users/ptm/OneDrive/Documents/GitHub/PracticeForceOne.wiki/PracticeForceOneCodeReview.md), **zero ad-hoc file copies (`docker cp`), direct database patches, or unreviewed deployments are permitted in any environment**. Every change across backend `.script`/`.class`, frontend UI, SQL migrations, `engine_configs`, and marketing assets must traverse the 4-stage pipeline in [`scripts/pfo-pr.ps1`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/scripts/pfo-pr.ps1) (**285 PRs** executed through `PR-1286`):

```mermaid
sequenceDiagram
    autonumber
    participant Author as Author Agent
    participant PR as scripts/pfo-pr.ps1
    participant Reviewer as Independent Reviewer<br/>(Author != Reviewer)
    participant Backup as .review-backups/PR-XXXX
    participant Runtime as pfo-app (:8080) / pfo-app-int (:8090)

    Author->>PR: pfo-pr.ps1 create -Author <A> -Files <...>
    PR->>PR: Run CR-01..CR-05 static checks + unified diff + SHA-256 hashes
    PR-->>Author: Write .prs/PR-XXXX.md (Status: OPEN)
    Reviewer->>PR: pfo-pr.ps1 show -PrId PR-XXXX
    Reviewer->>PR: pfo-pr.ps1 approve -PrId PR-XXXX -Reviewer <R>
    PR->>PR: Enforce Author != Reviewer & verify SHA-256 hashes unchanged
    PR-->>Reviewer: Update .prs/PR-XXXX.md (Status: APPROVED)
    Author->>PR: pfo-pr.ps1 merge -PrId PR-XXXX
    PR->>Backup: Snapshot live container files + review-audit.log
    PR->>Runtime: Deploy verified files to container & set Status: MERGED
```

- **Automated Review Criteria (`CR-01` through `CR-05`)**:
  - **`CR-01` (Syntax & Compilation)**: `node --check` on JS/MJS and Java/script syntax validation.
  - **`CR-02` (Tenant & Practice Isolation)**: Verifies `PracticeScope` / `RequestContext` compliance and zero cross-tenant leakage.
  - **`CR-03` (Navigation & Form Invariants)**: Protects the 4 canonical sidebar zones (`Today`, `EHR`, `System`, `Deprecated`), 7-page `portal_intake_cf`, `ssnLastFour` placement, and zero `phoneCell` regressions.
  - **`CR-04` (SHA-256 Integrity)**: Blocks merge if any file on disk was modified after `approve`.
  - **`CR-05` (1-Second Rollback Guarantee)**: Every merge archives the exact prior container files under `.review-backups/PR-XXXX/` so `pfo-pr.ps1 rollback -PrId PR-XXXX` restores prior state in `< 1s`.

---

### 3.2 Standard 2: End-to-End Effective Business Clock & Testing Date Aging (`Migration 146`, `PR-1207` / `PR-1209`)
Clinical workflows depend heavily on time-sensitive rules—most notably **1-year (`365-day`) annual clinical consent expiration**, **2-year (`730-day`) marketing/media consent expiration**, **Kanban encounter lookback windows**, and **180-day PMP controlled-substance lookbacks**. Previously, testing whether a patient's signed consent expired 1 year later required mutating row timestamps in PostgreSQL.

As of October 28, 2026 (`146_testing_date_consent_aging.sql`), PracticeForceOne enforces a unified **Effective Business Clock** across SQL, Java, and Browser JS:

1. **PostgreSQL Effective Clock Functions & View (`146_testing_date_consent_aging.sql`)**:
   - `public.effective_org_date(p_org_id uuid)` and `public.effective_practice_date(p_practice_id uuid)` read the organization's `testing_date` override (`YYYY-MM-DD`) from `organizations` (`System Settings ➔ Testing Date`) and fall back to `CURRENT_DATE` when unset.
   - `public.clinical_consent_effective` computes `effective_status` dynamically against `public.effective_practice_date(practice_id)`:
     - Standard clinical consents (`hipaa_privacy`, `informed_consent`, `financial_agreement`, `practice_policies`, `telehealth_consent`, `procedure_specific`) automatically transition from `SIGNED` to **`EXPIRED`** when `signed_at < (effective_practice_date(practice_id) - INTERVAL '365 days')`.
     - Media/marketing consents (`photo_release`, `marketing_communications`) transition to **`EXPIRED`** after `730 days`.
2. **Backend Java Clock (`ClockHelper.script` + Route Integration)**:
   - [`ClockHelper.effectiveToday(orgId)`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/ClockHelper.script) and `ClockHelper.effectiveInstant(orgId)` provide the tenant-scoped `LocalDate` / `Instant`.
   - Integrated across [`ConsentRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/ConsentRoutes.script) (`ageDays`, `needsResign`, `expiredByAge`), [`WorkflowBoardRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/WorkflowBoardRoutes.script) (automatic re-laning of encounters with expired required consents to `patient_needs_consent` and 30-day lookback anchoring), [`PortalMeRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/PortalMeRoutes.script), and [`MdToolboxErxAdapter.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/MdToolboxErxAdapter.script) (180-day PMP check).
3. **Frontend Browser Clock (`window.__cfEffectiveNow()` & `window.__cfEffectiveTodayIso()`)**:
   - [`sidebar.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/sidebar.js) syncs `/api/settings/testing-date` into `window.__pfoTestingDate` and renders an interactive topbar banner (`Testing Date: YYYY-MM-DD`) when active.
   - [`cf-runtime.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/cf-runtime.js), [`cf-widget-provider-cards.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/widgets/cf-widget-provider-cards.js), and [`kanban-board-core.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/kanban/kanban-board-core.js) evaluate consent age (`> 365 days`) and board date filters against `window.__cfEffectiveNow()`.

---

### 3.3 Standard 3: Regulatory Clinical Safety & Cross-Facility Conflict Hardening
1. **Oklahoma OBNDD, DEA Schedule II–V & 180-Day PMP Gate (`63 O.S. § 2-309D`)**:
   - Oklahoma requires both a federal DEA registration and an **Oklahoma Bureau of Narcotics and Dangerous Drugs (OBNDD)** registration (`providers.obn_number`, populated across all 10 active provider rows), plus a mandatory **Oklahoma PMP check within 180 days** prior to prescribing Schedule II–V controlled substances.
   - Enforced in [`MdToolboxErxAdapter.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/MdToolboxErxAdapter.script) and [`ErxRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/ErxRoutes.script), anchored to `ClockHelper.effectiveInstant(orgId)`.
2. **Cross-Facility Shared Provider NPI Conflict Guard (`SchedulingRoutes.script`)**:
   - In multi-practice organizations (such as clinicians credentialed at both `ReCenter Oasis` and `ReCenter Medical`), [`SchedulingRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/SchedulingRoutes.script) resolves sibling provider records sharing the same non-empty `npi` across the organization (`SELECT p2.id FROM providers p1 JOIN providers p2 ON p1.npi = p2.npi AND p1.npi <> '' WHERE p1.id = ?`) and blocks simultaneous double-booking across sibling clinics.
3. **Pooled-Thread `ThreadLocal` Isolation (`RequestContext.script`)**:
   - [`RequestContext.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/RequestContext.script) now unconditionally executes `ESTABLISHED_PRACTICE_ID.remove()` before inspecting `staff_session_practice`, preventing Jetty worker thread reuse from leaking a prior request's practice context into a subsequent request.

---

## 4. Directive & Static Ratchet Compliance Matrix (`ADR-009` & `Rulings 10–123`)

As of October 28, 2026, all **303** `bin/check-*` static analysis scripts run in **`ENFORCE` mode** (`0` `OBSERVE`-only scripts remain). Below is the burn-down scorecard of the core architectural ratchets between October 13 and October 28, 2026:

| Ratchet / Directive Gate | Baseline File | Oct 13, 2026 Count | Oct 28, 2026 Count | Burn-Down % | Current Enforcement Status |
| :--- | :--- | ---: | ---: | ---: | :--- |
| **Write Practice Ownership (`Ruling 10` / `ADR-009`)** | `bin/write-practice-ownership-baseline.json` | `18` files | **`0` files** | **-100.0%** | **LOCKED AT ZERO (`ENFORCE`)** |
| **Body Practice Writes (`Ruling 10` / `ADR-009`)** | `bin/body-practice-writes-baseline.json` | `317` sites | **`4` sites** | **-98.7%** | **`ENFORCE`** *(4 legacy sites remaining)* |
| **Audit `PRACTICE_ID` Stamping (`Ruling 122`)** | `bin/audit-practice-id-baseline.json` | `92` sites | **`3` sites** | **-96.7%** | **`ENFORCE`** (`AuditWriter.write` auto-stamps from `RequestContext`) |
| **Read/Write Authorization Parity (`Ruling 20`)** | `bin/authorization-parity-baseline.json` | `34` sites | **`2` sites** | **-94.1%** | **`ENFORCE`** *(2 sites remaining)* |
| **Raw SQL Centralization (`Ruling 123`)** | `bin/raw-sql-baseline.json` | Unratcheted (~95 files) | **`42` files** | **-55.8%** | **`ENFORCE`** via `Query.SqlQuery` & `Write` |
| **Request-Path DDL Prohibition (`Ruling 50`)** | `bin/request-path-ddl-baseline.json` | `43` files | **`43` files** | Guarded by `SchemaLifecycle` | **`ENFORCE`** (`SchemaLifecycle.sealStartupDdl()` blocks runtime DDL) |
| **JEO Write Reply Verification (`Ruling 35`)** | `bin/write-reply-baseline.json` | `289` sites across `72` files | **`289` sites** | `0.0%` | **`ENFORCE` (Ratchet Cap)** *(Targeted in Rec 4 below)* |

---

## 5. Deep-Dive Recommendations: Next-Stage Bulletproofing Roadmap (`Nov 2026`)

While all 5 critical risks from the October 13 assessment have been resolved or burned down by >94%, our October 28 deep-dive audit identified **six high-leverage engineering recommendations** to take PracticeForceOne from hardened pilot readiness to long-term institutional scale:

### Tier 1 — Immediate High-Impact Recommendations (Execute Next)

#### Recommendation 1: Phase 2 Frontend Widget Decomposition (`cf-widget-provider-cards.js` & `uat-tests.js`)
- **Finding**: Extracting domain widgets from `cf-runtime.js` shrank `cf-runtime.js` by **73.7%** (`3.75 MB ➔ 985 KB`), but [`cf-widget-provider-cards.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/widgets/cf-widget-provider-cards.js) now holds **16,221 lines (`1.16 MB`)**, and [`uat-tests.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/uat-tests.js) (`17,020 lines` / `1.10 MB`) still sits in `ui/public/`.
- **Actionable Recommendation**:
  1. Split `cf-widget-provider-cards.js` into 4 domain-specific lazy-loaded bundles under `/ui/js/widgets/`:
     - `cf-widget-checkin-consents.js` (`__cfSignConsent*`, check-in verification badges, consent history modals)
     - `cf-widget-scheduling-calendar.js` (appointment slot picker, provider calendar modal, cross-facility availability view)
     - `cf-widget-encounter-workspace.js` (provider documentation cards, SOAP/E&M/orders overlays, clinical action center)
     - `cf-widget-specialty-modules.js` (`__atp*`, `__phx*`, `__lop*`, `__imh*`, aesthetics & therapy specialty helpers)
  2. Load widget bundles on-demand by `config.formRole` / `config.behaviorPolicy` so Portal Intake (`portal_intake_cf`) and Check-In (`checkin_cf`) never download provider encounter widget code.
  3. Gate `uat-tests.js` behind `?uat=1` or move it to `/ui/test/uat-tests.js` so production users never download test harness scripts.

#### Recommendation 2: Close the "Last Mile" of Security Ratchets to Absolute Zero (`9 Total Sites ➔ 0`)
- **Finding**: Three flagship security ratchets are within single digits of total completion:
  - `bin/body-practice-writes-baseline.json`: **4 sites** remaining (down from 317)
  - `bin/audit-practice-id-baseline.json`: **3 sites** remaining (down from 92)
  - `bin/authorization-parity-baseline.json`: **2 sites** remaining (down from 34)
- **Actionable Recommendation**:
  - Remediate those final **9 sites** across `util/*.script` and lock all three baseline files permanently at **`0`** (matching `write-practice-ownership-baseline.json`, which is already locked at `0`).

#### Recommendation 3: Automatic `.script ➔ .class` Bytecode Compilation Gate inside `scripts/pfo-pr.ps1 merge`
- **Finding**: During recent PR merges (`PR-1207` / `PR-1209`), we observed that when a PR modifies a backend `.script` file (such as `ConsentRoutes.script` or `WorkflowBoardRoutes.script`), copying the `.script` source file into `pfo-app` is not sufficient on its own unless the corresponding `.class` file in `/app/classes` (and `/app/phase1Classes` where shadowed) is recompiled via `javac --release 17 -cp "/app/classes:/app/phase1Classes:/app/lib/*:/app/lib/pdf/*:/app/lib/opensearch/*"`.
- **Actionable Recommendation**:
  - Enhance [`scripts/pfo-pr.ps1`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/scripts/pfo-pr.ps1) so that whenever a PR's file list includes any `jac2024/app/**/*.script` or `.java` file:
    1. `pfo-pr.ps1 create` automatically runs a dry-run `javac` compilation check (`CR-01b`) to guarantee zero Java compiler errors before a PR can even be opened.
    2. `pfo-pr.ps1 merge` automatically compiles the modified `.script` into `/app/classes` (and updates `/app/phase1Classes` if that class exists in `phase1Classes`) and restarts `pfo-app`, eliminating any possibility of `.script` vs. `.class` drift.

---

### Tier 2 — Runtime & Clock Hardening Recommendations

#### Recommendation 4: Introduce `check-effective-clock.mjs` Static Ratchet to Protect Time-Travel Testing
- **Finding**: With Migration `146` and `PR-1207`/`PR-1209`, PracticeForceOne now has a first-class Effective Business Clock (`ClockHelper.effectiveToday(orgId)` in Java, `public.effective_org_date(org_id)` / `public.effective_practice_date(practice_id)` in SQL, and `window.__cfEffectiveNow()` in JS). Without a static ratchet, future code changes could accidentally introduce raw `LocalDate.now()`, `CURRENT_DATE`, or `Date.now()` in consent/aging/board queries.
- **Actionable Recommendation**:
  - Add `bin/check-effective-clock.mjs` (in `ENFORCE` mode) scanning `ConsentRoutes.script`, `WorkflowBoardRoutes.script`, `PortalMeRoutes.script`, `MdToolboxErxAdapter.script`, `cf-runtime.js`, `cf-widget-provider-cards.js`, and `kanban-board-core.js` to block any unapproved raw wall-clock calls in business-date or expiration logic.

#### Recommendation 5: Burn Down `write-reply-baseline.json` (`289 ➔ 0`) via `JeoWrite.requireOk(jeo)`
- **Finding**: While `body-practice-writes`, `audit-practice-id`, and `authorization-parity` were burned down by 94%–99%, `bin/write-reply-baseline.json` still holds **289 grandfathered JEO write calls across 72 files** that do not explicitly inspect `getReply() == OK` after `uidUpdate*` / `batchCreate*`.
- **Actionable Recommendation**:
  - Add a one-line static helper `Write.requireOk(Object jeo, String context)` that checks `getReply()` and throws a structured `RuntimeException` on DB write failure, then codemod the 72 grandfathered files to reduce `write-reply-baseline.json` from `289 ➔ 0`.

---

### Tier 3 — Database Hygiene & Multi-Practice Scale Recommendations

#### Recommendation 6: Wave 2 `dormant_archive` Consolidation (`501 ➔ ~120` Active `public` Tables)
- **Finding**: Migration `140_dormant_archive_schema.sql` safely quarantined **311** empty tables out of `public` into `dormant_archive` with zero runtime regressions. Of the **501** base tables remaining in `public`, **30** currently hold live operational data (`n_live_tup > 0`) and roughly **90** others are actively referenced by handwritten `util/*.script` routes, leaving ~**380 zero-row tables** that are only referenced by auto-generated `data/*Crud.script` classes.
- **Actionable Recommendation**:
  - Since `search_path` (`"$user", public, dormant_archive`) transparently resolves tables moved to `dormant_archive` for any legacy JEO CRUD class, execute a Wave 2 migration (`147_dormant_archive_wave2.sql`) moving the remaining unreferenced zero-row tables into `dormant_archive`, bringing the `public` schema down to the ~**120 truly active clinical, scheduling, portal, billing, and blueprint tables**.

---

## 6. Reference: Active Blueprint Release Hierarchy (`Schema v146`)

The Versioned Hierarchical Configuration Tree (`blueprint_releases` ➔ `blueprint_release_items` ➔ `practice_config_manifest` ➔ `effective_engine_configs`) established in `141_versioned_blueprint_hierarchy.sql` now governs **10 immutable releases** and **21,786 compiled rows**:

| Release ID | Release Key (`@version`) | Kind | Parent Release | Items | Target Practice Archetype |
| :--- | :--- | :--- | :--- | ---: | :--- |
| `00000000-0000-4000-a000-000000000001` | `OasisBaseline@1.0.0` | `base_tree` | *(Root)* | `5,375` | ReCenter Oasis Cash-Pay Aesthetics & Wellness (`v1.0.0`) |
| `00000000-0000-4000-a000-000000000101` | `OasisBaseline@1.1.0` | `base_tree` | `OasisBaseline@1.0.0` | `5,375` | ReCenter Oasis Cash-Pay Aesthetics & Wellness (`v1.1.0` active) |
| `00000000-0000-4000-a000-000000000002` | `@pfo/tree-medical-primary@1.0.0` | `base_tree` | *(Root)* | `5,371` | ReCenter Medical Primary Care & Insured Wellness (`v1.0.0`) |
| `00000000-0000-4000-a000-000000000102` | `@pfo/tree-medical-primary@1.1.0` | `base_tree` | `@pfo/tree-medical-primary@1.0.0` | `5,371` | ReCenter Medical Primary Care & Insured Wellness (`v1.1.0` active) |
| `00000000-0000-4000-b000-000000000001` | `@pfo/pack-aesthetic-injectables@1.0.0` | `feature_pack` | *(Mixin)* | `149` | Aesthetic Neurotoxins, Dermal Fillers, Lasers & Anatomical Canvas |
| `00000000-0000-4000-b000-000000000002` | `@pfo/pack-cashpay-pos@1.0.0` | `feature_pack` | *(Mixin)* | `11` | Cash-Pay POS Register, Retail Checkout, Memberships & Quotes |
| `00000000-0000-4000-b000-000000000003` | `@pfo/pack-medical-insurance@1.0.0` | `feature_pack` | *(Mixin)* | `2` | Commercial/Medicare Insurance Eligibility, Claims & EDI 837/835 |
| `00000000-0000-4000-b000-000000000004` | `@pfo/pack-therapy-8min-rule@1.0.0` | `feature_pack` | *(Mixin)* | `69` | Physical/Occupational Therapy Timed CPT & 8-Minute Rule |
| `00000000-0000-4000-b000-000000000005` | `@pfo/pack-home-health-oasis@1.0.0` | `feature_pack` | *(Mixin)* | `124` | Home Health CMS OASIS-E Assessment & Plan of Care (`485`) |
| `00000000-0000-4000-b000-000000000006` | `@pfo/pack-senior-living-poa@1.0.0` | `feature_pack` | *(Mixin)* | `66` | Senior Living / Assisted Living Resident ADL & POA Workflows |
