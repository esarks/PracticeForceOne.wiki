# PracticeForceOne — Deep-Dive Architecture Structure, Directives & Maintainability Assessment

**Report Date:** October 15, 2026 (File Reference: `Architecture10132026.md`)  
**Scope:** End-to-End Codebase Structure, True Lines of Code (SLOC) & Inventory Audit, Data Layer, Configurable Forms (`CF`) Runtime, Architecture Directives (`ADR-009`, `Rulings 10–123`), Static/Runtime Verification Gates, and Three-Tier Deployment Parity (`DEV :8080` ➔ `INT :8090` ➔ `PROD practiceforceone.net`).

---

## 1. Executive Summary & Plain-English Breakdown of Top 5 Structural Risks

PracticeForceOne has achieved impressive functional breadth across Aesthetic/Cash-Pay (`ReCenter Oasis`), Medical/Behavioral (`ReCenter Medical`), Claims/Clearinghouse, and Clinical EHR workflows, guarded by **263 static verification scripts (`bin/check-*`)** (**171 enforced gates** in `pipeline/scripts/static-gates.sh`, with **169 in hard `ENFORCE` mode** and only **2 in `OBSERVE` mode**).

However, rapid feature velocity and organic growth have created **five critical structural bottlenecks**. Below is each finding translated into **plain, everyday language**, followed by its **real-world consequence** if left unaddressed:

---

### Finding 1: One Giant 45,000-Line Browser File Controls Every Screen (`cf-runtime.js`)
- **Technical Summary**: A 45,030-line (40,833 true SLOC / 3.75 MB) single-file frontend runtime ([`cf-runtime.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/cf-runtime.js)) mixes generic form-rendering mechanics with ~15,000 lines of hardcoded clinical questionnaires (74 assessment scales), dropdown word lists, and last-minute screen patches.
- **In Plain English**:
  > Imagine building a hospital where the architectural blueprints, the furniture catalog, the medical questionnaires, and the electrical wiring for every room are all stapled into a single 1,000-page binder. Even though the system is supposed to load screen layouts from the database, about a third of that giant browser file consists of medical questionnaires, dropdown choices, and special screen rules typed directly into the code.
- **Real-World Consequences**:
  1. **Fix One Screen, Break Another**: Because Check-In, Checkout, Clinical Encounter, and POS Order Entry all share this one massive file, a small tweak for one screen can accidentally break a completely different workflow.
  2. **"What You See in the Editor Isn't What You Get"**: Administrators can edit a form in the Form Editor (`CF Editor`), save it to the database, and still see unexpected tabs or fields appear on screen because `cf-runtime.js` silently injects or renames them in the browser after the database layout loads.
  3. **Slower Page Loads & Harder Debugging**: Every browser tab has to parse nearly 4 megabytes of JavaScript before rendering a form, and engineers must hunt through 45,000 lines of code to trace a single button click.

---

### Finding 2: Three Competing Places Store Form Layouts — and One "Reset" Button Wipes Out Practice Customizations
- **Technical Summary**: Split-brain form configuration storage (`dynamic_forms_configuration` vs `engine_configs` vs on-disk JSON seed files) paired with a practice-blind `set-default` action in [`FormConfigurationsRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/FormConfigurationsRoutes.script#L604-L630) that demotes sibling practice configs (`recenter_oasis`, `recenter_medical`) to `draft` whenever a global baseline default is set.
- **In Plain English**:
  > Screen layouts are currently stored in **three different places at once**: an older database table (`dynamic_forms_configuration`), a newer database table (`engine_configs`), and backup JSON files on disk. Worse, the "Make Default" command in the backend does not check *which clinic/practice* a form belongs to. When anyone (or any automated test) marks the generic default Encounter form as active, the system blindly switches off the customized Encounter forms for **ReCenter Oasis** and **ReCenter Medical** across the entire database.
- **Real-World Consequences**:
  1. **Sudden Disappearance of Custom Tabs in Production**: This is the exact bug that caused the **"Encounter Work" tab to vanish in Production**—setting the generic baseline form to active silently turned off ReCenter Oasis's custom form and reverted live users to an older layout.
  2. **Changes Get Overwritten**: If an engineer updates a form in the database but forgets to update the matching JSON file on disk (or vice versa), the next server restart or deployment can overwrite the live screen with an outdated version.

---

### Finding 3: Automated Deployment Tests Run Directly Against the Live Production Database
- **Technical Summary**: Production database pollution by Cloud Build canary gates (`cloud-deploy.ps1`), where pre-cutover UAT tests execute writes against live PROD Cloud SQL (`34.57.207.175`), mutating active form configurations and inserting synthetic test patients, encounters, and users.
- **In Plain English**:
  > When deploying a new version to Production (`practiceforceone.net`), Google Cloud Build spins up a temporary "test container" and runs automated quality checks before sending live user traffic to it. However, that temporary test container is connected to the **real Production database**. That means the automated test robot is clicking buttons, creating fake test patients, and resetting form settings inside the live clinic database during every deployment.
- **Real-World Consequences**:
  1. **Automated Tests Break Live Clinic Settings**: At `23:13 UTC` during the Cloud Build deployment, an automated test tested the "Set Default Form" feature—and because it was wired to the live Production database, it switched off the real clinic's Encounter layout in Production.
  2. **Fake Test Data Pollutes Production**: Automated deployments leave behind synthetic test records (`uatcf-*` configs, test patients, test visits) in the Production database that have to be cleaned up afterward.

---

### Finding 4: Hundreds of Older Backend Endpoints Bypass the Newer Multi-Clinic Security Rules
- **Technical Summary**: Practice-isolation debt baselines (`ADR-009` / `Ruling 10`): while static ratchets block *new* violations, **317** request-body practice writes, **514** raw `INSERT`s without practice refusal checks, **584** request-path `CREATE TABLE` DDL statements, and **92 of 96** organization-only `audit_log` writes remain grandfathered in older routes.
- **In Plain English**:
  > The architecture rules require every database read, write, and audit log entry to be strictly locked to the logged-in staff member's current clinic (`practice_id`), based on their secure login session—not based on whatever clinic ID the browser sends in a form submission. Because it would have taken months to rewrite all 600 backend files at once, the team put "freeze counters" (ratchets) in place: *new* code must follow the strict rules, while *older* code was given a temporary pass. Right now, hundreds of older endpoints are still running on that temporary pass.
- **Real-World Consequences**:
  1. **Cross-Clinic Data Leakage Risk**: In the grandfathered endpoints, a request that passes a different `practiceId` in the browser payload could read or write records belonging to a sibling practice within the same organization.
  2. **Database Slowdowns Under Load**: 584 places in the backend still run `CREATE TABLE IF NOT EXISTS` every time a user clicks a button or loads a page, which takes out unnecessary database locks during busy clinic hours.
  3. **Incomplete Audit Trails**: 92 out of 96 audit log writers record *which organization* a user belongs to, but not *which specific clinic practice* they were working in when they viewed or changed a patient record.

---

### Finding 5: 84.5% of Database Tables Bypass the Standard Data Layer and Use Hand-Typed SQL
- **Technical Summary**: Generated data-layer coverage deficit: only **118 of 763 PostgreSQL tables (15.5%)** exist in the generated JAC/JEO layer (`data/*.script`), leaving **645 tables (84.5%)** accessed through **7,631 hand-written `prepareStatement` SQL calls** across `util/*.script`.
- **In Plain English**:
  > The platform originally used a code generator (`JAC/JEO`) to automatically create safe, standardized database access code for every table. Over time, as the database grew from ~120 tables to **763 tables**, engineers stopped running the generator for new tables and instead wrote over **7,600 raw SQL queries by hand** directly inside web route files.
- **Real-World Consequences**:
  1. **No Single Choke Point for Security or Rules**: When 84.5% of tables are queried via hand-typed SQL scattered across 600 files, you cannot enforce clinic isolation, signed-note locking, or audit logging in one central place—you have to hunt down thousands of individual SQL queries.
  2. **High Maintenance Cost for Schema Changes**: Renaming a column or changing a table structure requires searching and updating dozens of hand-written SQL strings across the codebase instead of regenerating one data object.

---

## 2. True Lines of Code (SLOC) & Comprehensive System Inventory

To give an accurate picture of the true size of PracticeForceOne, it is essential to separate:
1. **True Hand-Written Application SLOC** (executable source lines excluding blank lines, comments, auto-generated boilerplate, and JSON data files),
2. **Quality Gates, Automated Tests & DevOps Tooling SLOC**,
3. **Auto-Generated JEO CRUD Boilerplate** (which inflates raw line counts by >670,000 lines), and
4. **Declarative JSON Configurations & Markdown Documentation**.

### 2.1 Master Source Code Inventory (True SLOC vs. Raw Lines)

| Codebase Layer / Category | Files | Raw Lines | Blank Lines | Comment Lines | **True SLOC (Executable Code)** | Disk Size | Nature of Code |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | :--- |
| **1A. Backend Routes, Services & Rules** (`util/*.script`, `util/rules/`, root `*.script`) | 601 | 283,843 | 15,381 | 34,645 | **233,817** | 19.84 MB | Hand-Written Backend |
| **1B. Backend Core Modules** (`server/`, `business/`, `edi/`, `fhir/`, `ai/`, `model/`) | 86 | 56,911 | 3,970 | 9,867 | **43,074** | 3.56 MB | Hand-Written Backend |
| **1C. Frontend Production JavaScript** (`ui/public/**/*.js` excl. `uat-tests.js`) | 95 | 153,795 | 9,203 | 10,365 | **134,227** | 9.20 MB | Hand-Written Frontend |
| **1D. Frontend HTML Views & Modals** (`ui/public/**/*.html`) | 152 | 75,895 | 3,797 | 770 | **71,328** | 3.65 MB | Hand-Written Frontend |
| **1E. Frontend CSS Stylesheets** (`ui/public/**/*.css`) | 22 | 12,382 | 1,508 | 1,348 | **9,526** | 0.39 MB | Hand-Written Frontend |
| **1F. Database DDL & Schema Migrations** (`ddl/*.sql`, `db/*.sql`, `sql/*.sql`) | 200 | 77,586 | 13,403 | 16,831 | **47,352** | 2.66 MB | Hand-Written SQL Schema |
| **SUBTOTAL — Hand-Written Product & Schema** | **1,156** | **660,412** | **47,262** | **73,826** | **539,324** | **39.30 MB** | **Core Application** |
| **2A. Static Architecture & Security Checkers** (`bin/check-*`) | 263 | 46,199 | 3,548 | 15,316 | **27,335** | 2.66 MB | Governance & QA Gates |
| **2B. In-Browser UAT Test Harness** (`ui/public/uat-tests.js`) | 1 | 17,020 | 1,309 | 714 | **14,997** | 1.05 MB | Automated UAT Suite |
| **2C. Playwright E2E, Node Verification & DLP Scripts** (`tests/`, `e2e/`, `scripts/`, `tools/`) | 186 | 30,244 | 2,740 | 3,312 | **24,192** | 1.80 MB | Automated E2E & QA |
| **2D. DevOps, Seed, Sync & Pipeline Tooling** (`bin/*` non-check, `pipeline/`) | 845 | 169,669 | 14,350 | 37,594 | **117,725** | 10.13 MB | DevOps & Data Tooling |
| **SUBTOTAL — QA Gates, Tests & DevOps Tooling** | **1,295** | **263,132** | **21,947** | **56,936** | **184,249** | **15.64 MB** | **Engineering Harness** |
| **3A. Auto-Generated JEO CRUD Layer** (`data/*.script`) | 266 | 673,816 | 20,505 | 144,134 | **509,177** | 31.43 MB | **Machine-Generated Code** |
| **4A. Declarative Form & Platform JSON Seeds** (`form-configs/`, `definitions/`, `config/`) | 2,157 | 349,166 | 2,107 | 0 | **347,059** | 15.16 MB | Declarative JSON Data |
| **4B. Training Portal & DLP Clinical Scripts** (`training/` + `TestScriptDLP01-66.md`) | 66 | 45,519 | 7,799 | 0 | **37,720** | 2.81 MB | Training Assets |
| **4C. Architecture, Governance & Wiki Docs** (`*.md` across repo & wiki) | 3,191 | 765,619 | 178,144 | 0 | **587,475** | 56.62 MB | Markdown Documentation |
| **GRAND TOTAL — Repository Tracked Files** | **8,131** | **2,757,664** | **277,764** | **274,896** | **2,205,004** | **160.96 MB** | **All Tracked Assets** |

---

### 2.2 Assessment of "True Functional Logic SLOC" vs. Headline Line Counts

At first glance, the repository appears to contain **2.76 million lines** across **8,131 files**. When stripped down to what engineers actually read, write, and maintain as executable product code:

1. **Raw Total Across Repository**: `2,757,664 lines`
2. **Minus Markdown Docs, Wiki & DLP Scripts**: `-811,138 lines`
3. **Minus Declarative JSON Seed Files**: `-349,166 lines`
4. **Minus Machine-Generated JEO Boilerplate (`data/*.script`)**: `-673,816 lines`
5. **Minus DevOps, Migration Scripts, Checkers & Test Suites**: `-263,132 lines`
6. **Minus Comments (`73,826`) and Blank Lines (`47,262`) in Product Code**: `-121,088 lines`
7. **= Hand-Written Product & Schema True SLOC**: **`539,324 SLOC`**
   - **Backend Java/JACL Logic**: `276,891 SLOC` (across 687 files and 6,962 methods)
   - **Frontend JS Logic**: `134,227 SLOC` (across 95 files; note that ~15,000 lines inside `cf-runtime.js` are embedded static clinical scales and smart-fill dictionaries, leaving **~119,000 SLOC** of pure frontend control logic)
   - **Frontend HTML & CSS**: `80,854 SLOC` (across 174 files)
   - **SQL DDL & Schema Definitions**: `47,352 SLOC` (across 200 SQL files)
   - **True Core Executable Logic (Backend + Frontend JS excluding embedded static dictionaries)**: **`~396,000 SLOC`**

> **Key Takeaway on Code Volume**: A ~396,000-SLOC core application is a substantial enterprise EHR/PM/RCM platform, but it is **5.5x smaller** than the 2.2M SLOC headline figure suggests. Furthermore, roughly **35% of the backend SLOC** consists of repetitive `prepareStatement` / `ResultSet` plumbing (`7,631` manual SQL call sites) that would shrink by 80,000+ lines if routed through the shared `Query` / `Write` platform helpers.

---

### 2.3 Database, API, Configuration & Operational Inventory Counts

| Inventory Dimension | Exact Count | Details & Architectural Notes |
| :--- | ---: | :--- |
| **PostgreSQL Schema Version** | **v138** | Identical across `DEV`, `INT`, and `PROD` |
| **PostgreSQL Base Tables (`public`)** | **763 tables** | Only **36 tables** currently hold live operational/seed rows (`~48,827 total rows`); ~727 tables are empty domain/ancillary tables |
| **PostgreSQL Views (`public`)** | **29 views** | Used for reporting, worklists, and legacy JEO read projections |
| **Total Database Columns (`public`)** | **30,153 columns** | Average of **39.5 columns per table** |
| **Database Indexes (`public`)** | **1,801 indexes** | Primary keys, unique constraints, tenant indexes, and foreign-key indexes |
| **Foreign Key Constraints (`public`)** | **557 FKs** | Referential integrity constraints in `public` schema |
| **Database Triggers (`public`)** | **43 triggers (55 bindings)** | Includes append-only / delete-prevention guards (`Ruling 84`) |
| **Database SQL Functions (`public`)** | **415 functions** | Stored functions and trigger procedures |
| **Generated JEO Entities (`data/`)** | **125 entities (266 `.script` files)** | **118 tables + 7 views** (`15.5%` of the 763 tables); exposes **43,425 generated methods** |
| **Hand-Written Backend Route/Util Files** | **601 `.script` files** | Contains **6,962 Java/JACL methods** and **7,631 direct SQL calls** (`prepareStatement`/`executeQuery`/`executeUpdate`) |
| **Unique `/api/*` Endpoint Paths** | **1,384 API paths** | Registered through `ClaimsProcessingServer.script` and `RegisterExtraRoutes.script` |
| **Configurable Form Rows (`dynamic_forms_configuration`)** | **2,563 rows** | Covers **2,432 distinct `form_type`s** (`2,560 active`, `33.23 MB` of JSON in DB) |
| **Unified Engine Config Rows (`engine_configs`)** | **4,690 rows** | Across **29 `config_type`s** (`4,190 form`, `151 kanban_card`, `107 cdie_rule`, `96 kanban_panel`, `24 workflow`, `12 menu`, etc.; `26.2 MB` JSON) |
| **Clinical Assessment Scales in `cf-runtime.js`** | **74 scales** | Hardcoded in `CF_CLINICAL_SCALE_DEFINITIONS` inside `cf-runtime.js` |
| **Static Gate Scripts (`bin/check-*`)** | **263 scripts** | **171** wired into `pipeline/scripts/static-gates.sh` (`169 ENFORCE`, `2 OBSERVE`) |
| **DLP Clinical Training Scenarios** | **66 scenarios** | `TestScriptDLP01.md` through `TestScriptDLP66.md` (`45,519 lines`) |
| **Unignored SQL Backup Dumps in App Tree** | **8 dump files (`1.92 GB`)** | Stored in `jac2024/app/com/claimsprocessing/.backups/` (`745 MB`) and `exports/` (`1,173 MB`) — **should be moved out of the app tree immediately** |

---

### 2.4 Monolith Hotspots (Top Files Exceeding Maintainability Thresholds)

| Layer | File | Raw Lines | True SLOC | Size | Primary Maintainability Risk |
| :--- | :--- | ---: | ---: | ---: | :--- |
| **Frontend CF Engine** | [`ui/public/js/cf-runtime.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/cf-runtime.js) | 45,030 | 40,833 | 3.75 MB | Single-file god module combining renderer, binder, 74 clinical scales, smart-fill dictionaries, and form-specific DOM splices |
| **Frontend UAT Suite** | `ui/public/uat-tests.js` | 17,020 | 14,997 | 1.05 MB | Monolithic in-browser test suite; runs destructive writes against live DB when triggered in Cloud Build |
| **Frontend Kanban** | [`ui/public/kanban.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/kanban.js) | 16,330 | 14,412 | 909 KB | Mixes lane state machine, card rendering, drawer modals, and practice-specific rules |
| **Frontend Dashboard** | `ui/public/dashboard.js` | 8,900 | 7,890 | 577 KB | High coupling between role widgets, chart rendering, and inline fetch orchestration |
| **Frontend Action Center** | `ui/public/action-center.js` | 7,521 | 6,640 | 436 KB | Contains 1 remaining `OBSERVE` violation for hardcoded domain logic (`check-action-center-config-driven.mjs`) |
| **Backend Route Wiring** | [`util/RegisterExtraRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/RegisterExtraRoutes.script) | 3,848 | 3,410 | 219 KB | Central procedural route-registration bottleneck alongside `ClaimsProcessingServer.script` (3,039 LOC) |
| **Backend Interop** | `util/InterOpPulseRoutes.script` | 2,718 | 2,390 | 149 KB | Large single-file route handler combining transport, parsing, and persistence |
| **Backend Encounter** | [`util/EncounterNoteRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/EncounterNoteRoutes.script) | 2,213 | 1,965 | 140 KB | Contains inline schema auto-healing (`ensureEncounterNotesColumns`) and multi-table clinical orchestration |

---

## 3. Architecture Directives & Governance Compliance Assessment

PracticeForceOne's target architecture is governed by **`ADR-009` (Practice-Scoped Multi-Tenancy)**, **`Rulings 10–123`**, and the **Zero-Exception Gate Policy** ([`pipeline/scripts/static-gates.sh`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/pipeline/scripts/static-gates.sh)).

### 3.1 Directive Compliance Matrix

| Directive / Ruling | Architectural Mandate | Enforcement Gate(s) | Current Status | Remaining Debt / Gap |
| :--- | :--- | :--- | :--- | :--- |
| **ADR-009 / Ruling 10** | Session-derived `practice_id` (`PracticeScope` / `TenantContext`); never trust request-body `practiceId` on writes | `check-write-practice-ownership.mjs`, `check-phi-single-read-scope.mjs`, `check-body-practice-writes.mjs` | **Ratcheted (`ENFORCE`)** | **18 files** in `write-practice-ownership`, **19 files** in `phi-single-read-scope`, and **317 legacy sites** in `body-practice-writes` remain grandfathered |
| **Ruling 10-BIS** | Every `audit_log` write must stamp `practice_id` (`staff_session_practice`) in addition to `org_id` | `check-audit-log-practice-column.mjs` (`ENFORCE` ratchet) | **Partial (4.2% compliant)** | Only **4 of 96** `audit_log` write sites stamp `practice_id`; **92 sites** remain org-only in the baseline |
| **Ruling 12D (Signed-Note Lock)** | Once `encounter_notes.signed_at` is set, all clinical mutations on the encounter and its child records must be refused with `409 ENCOUNTER_SIGNED` | `check-signed-encounter-write-guard.mjs` (`ENFORCE` ratchet) | **Partial** | `EncounterNoteRoutes.script` & `PatientVitalsRoutes.script` enforce the lock, but **9 clinical child-entity routes** (e.g., `TreatmentLineRoutes.script:636` `append-to-note`) still bypass `signed_at` checks |
| **Ruling 84 (Append-Only Ledger & Clinical Records)** | PostgreSQL triggers must block `DELETE` (and `TRUNCATE`) on `encounters`, `encounter_notes`, and `inventory_transaction` | `check-append-only-triggers.mjs`, `check-fk-restrict-error-handling.mjs` | **Partial** | `BEFORE DELETE` triggers exist (`prevent_clinical_record_delete`), but **`BEFORE TRUNCATE` triggers are missing** on all 3 tables, and **11 route files** lack SQLSTATE `23001` (`restrict_violation`) error translation |
| **Ruling 117 / 123 (Canonical Query & Write Platform)** | All new data access must route through `Query.script` and `Write.script` (mandatory practice refusal + automatic audit logging) | `check-raw-insert-without-practice.mjs` (`ENFORCE` ratchet) | **Early Adoption** | `Query.script` and `Write.script` are live, but **514 raw `INSERT` sites** across legacy routes still bypass `Write.script` |
| **Zero Request-Path DDL** | Schema changes belong exclusively in `ddl/*.sql` migrations (currently v138); runtime routes must never execute `CREATE/ALTER TABLE` | `check-no-request-path-ddl.mjs` (`ENFORCE` ratchet) | **Debt Frozen** | **584 request-path DDL statements** (`CREATE TABLE IF NOT EXISTS`, `ALTER TABLE`) remain embedded inside `util/*Routes.script` |
| **100% Config-Driven UI** | Zero hardcoded domain options, card layouts, or clinical forms in JS; `engine_configs` / `dynamic_forms_configuration` is the single source of truth | `check-action-center-config-driven.mjs`, `check-demo-shortcuts.mjs` | **`OBSERVE` Mode (2 violations)** | `action-center.js` (1 violation) and `ai/demo-data-generator.js` (1 violation) prevent promoting the final 2 `OBSERVE` gates to `ENFORCE` |

---

## 4. Deep-Dive Structural Findings

### 4.1 Configurable Forms (`CF`) Architecture & The "Split-Brain" Configuration Store
The Configurable Forms platform is the centerpiece of PracticeForceOne's UI, rendering **2,432 distinct form types** (`2,563` configuration rows in `dynamic_forms_configuration`). However, three architectural anti-patterns currently undermine its reliability:

1. **Dual-Table Split-Brain (`dynamic_forms_configuration` vs. `engine_configs`)**:
   - As documented in [`FormConfigurationsRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/FormConfigurationsRoutes.script#L17-L23), a "Phase 1 convergence" mirrors writes into `engine_configs` (`config_type = 'form'`, global org `00000000-0000-0000-0000-000000000000`), while reads still come from `dynamic_forms_configuration` (scoped by `practice_id`).
   - Meanwhile, on-disk JSON seed files reside in **two separate directories**: `ui/public/form-configs/*.json` (baseline seeds) and `docs/platform/definitions/*.json` (practice-specific seeds like `recenter-oasis.encounter_cf.json` and `recenter-medical.encounter_cf.json`).
   - When an engineer updates only one practice's seed or updates the database without updating all practice variants (`recenter_oasis`, `recenter_medical`, and `default_baseline`), practices drift out of parity.

2. **Practice-Blind `set-default` Mutation (Root Cause of the PROD `Encounter Work` Regression)**:
   - In [`FormConfigurationsRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/FormConfigurationsRoutes.script#L604-L630), `POST /api/form-configurations` with `action: "set-default"` executes:
     ```sql
     UPDATE DYNAMIC_FORMS_CONFIGURATION SET STATUS = 'draft', UPDATED_AT = NOW()
     WHERE LOWER(FORM_TYPE) = LOWER(?) AND ID <> ? AND LOWER(COALESCE(STATUS,'')) = 'active'
     ```
   - Because this `UPDATE` omits `AND COALESCE(PRACTICE_ID::text, '') = COALESCE(?::text, '')`, activating `encounter_cf_default_baseline` (`practice_id IS NULL`) **demotes every practice-specific active configuration (`encounter_cf_recenter_oasis` and `encounter_cf_recenter_medical`) to `draft` across the entire database**.

3. **Hardcoded Runtime Overrides in `cf-runtime.js`**:
   - Even though forms are stored as declarative JSON (`pfo-cf-v1`), [`cf-runtime.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/cf-runtime.js) performs dozens of runtime mutations after fetching the JSON config:
     - Dynamically splicing tabs and sections (e.g., renaming `Documentation` to `Encounter Work`, injecting `Since I last saw this patient`, injecting `Cosmetic Consultation`, or synthesizing `treatment_plan_rows`).
     - Embedding **74 full clinical assessment scales** (`CF_CLINICAL_SCALE_DEFINITIONS`) and hundreds of lines of `SMART_FILL_OPTIONS_BY_KEY` directly in JavaScript.
   - **Consequence**: What an administrator sees in `CF Editor` (`dynamic_forms_configuration`) is not the complete form; browser runtime code silently rewrites the schema in memory.

---

### 4.2 Three-Tier Deployment & Production Database Contamination Risks
While the `DEV (:8080) ➔ INT (:8090) ➔ PROD (practiceforceone.net)` container promotion pipeline (`pfo-int.ps1` and `cloud-deploy.ps1`) is well-structured, our root-cause investigation of the recent PROD incidents exposed three operational hazards:

1. **Cloud Build Canary UAT Mutates Live PROD Cloud SQL**:
   - During `cloud-deploy.ps1`, Cloud Build deploys the candidate revision at `0%` traffic (`--no-traffic --tag canary`) and runs headless UAT verification against the canary URL before cutting over `100%` traffic.
   - However, the canary Cloud Run revision is connected to **live PROD Cloud SQL (`34.57.207.175:5432/claimsprocessing`)**.
   - During Cloud Build `f4e53e08-abbf-4aa0-84b5-e1ef01c8848a` at `23:13:48 UTC`, the UAT suite called `POST /api/form-configurations` (`action: "set-default"`, `id: "encounter_cf_default_baseline"`), which overwrote the active `encounter_cf` configurations in PROD and left behind `uatcf-*` rows in `engine_configs`.

2. **`copy-db-local-to-cloud.mjs` Overwrites Active PROD User Sessions**:
   - [`bin/copy-db-local-to-cloud.mjs`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/bin/copy-db-local-to-cloud.mjs) performs a `pg_dump --clean --if-exists` from local `DEV` and restores all 763 tables into Cloud SQL.
   - Because `user_sessions` is included in the restore without preserving existing PROD rows, every full DB sync invalidates all active browser `pfo_session_token`s in PROD.
   - When paired with frontend code that did not redirect to `/ui/login.html` on `401 SESSION_EXPIRED`, users stayed on screens with broken `F2` shortcuts and empty user dropdowns.

3. **Cloud SQL Lock Contention During `pg_restore --clean`**:
   - Active Cloud Run instances hold pooled JDBC connections (`idle in transaction`) on tables like `engine_configs` and `user_sessions`. Running `pg_restore --clean` without first terminating non-self backend connections on Cloud SQL causes `DROP TABLE` / `CREATE INDEX` statements to stall on lock waits.

---

## 5. What Should Be Addressed Now — Prioritized Action Plan

### Tier 1: Address Immediately (Operational Stability & Zero-Regression Parity)

#### 1.1 Fix Practice-Blind `set-default` in `FormConfigurationsRoutes.script`
- **File**: [`jac2024/app/com/claimsprocessing/util/FormConfigurationsRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/FormConfigurationsRoutes.script#L604-L630)
- **Action**:
  - Look up the target configuration's `PRACTICE_ID` before demoting sibling rows.
  - Scope the demotion query by tenant:
    ```sql
    UPDATE DYNAMIC_FORMS_CONFIGURATION
       SET STATUS = 'draft', UPDATED_AT = NOW()
     WHERE LOWER(FORM_TYPE) = LOWER(?)
       AND ID <> ?
       AND LOWER(COALESCE(STATUS, '')) = 'active'
       AND COALESCE(PRACTICE_ID::text, '') = COALESCE(?::text, '')
    ```
  - **Impact**: Permanently prevents setting a global baseline default (or updating one practice's default) from knocking `recenter_oasis` or `recenter_medical` configurations into `draft`.

#### 1.2 Make `copy-db-local-to-cloud.mjs` Session-Safe & Lock-Resilient
- **File**: [`jac2024/app/com/claimsprocessing/bin/copy-db-local-to-cloud.mjs`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/bin/copy-db-local-to-cloud.mjs)
- **Action**:
  1. Before running `pg_restore`, export active non-expired rows from PROD `user_sessions` (`expires_at > NOW()`) to a temporary table or file, and upsert them back immediately after restore so logged-in PROD users are never kicked out during a DB sync.
  2. Before `pg_restore`, run `pg_terminate_backend(pid)` on Cloud SQL for any `idle in transaction` connections older than 5 seconds so `DROP/CREATE` never hangs on Cloud Run connection pool locks.

#### 1.3 Enforce Global `401 SESSION_EXPIRED` Redirect to `/ui/login.html`
- **Files**: [`ui/public/js/cf-runtime.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/cf-runtime.js), [`ui/public/sidebar.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/sidebar.js)
- **Action**:
  - Install a global `window.fetch` wrapper (or central response interceptor) across all `/ui/*` pages that detects HTTP `401` (`SESSION_EXPIRED` / `UNAUTHENTICATED`), clears stale `localStorage.pfo_session_token`, and redirects cleanly to `/ui/login.html?returnUrl=...` instead of rendering empty dropdowns or falling back to stale local caches.

#### 1.4 Isolate Cloud Build Canary UAT Writes & Purge Test Residue
- **Files**: [`jac2024/app/com/claimsprocessing/cloud-deploy.ps1`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/cloud-deploy.ps1), `pipeline/cloudbuild.yaml`, and `jac2024/app/com/claimsprocessing/.backups/`
- **Action**:
  - Add a mandatory post-UAT cleanup step (or dedicated UAT practice scope) so synthetic test artifacts (`uatcf-*` configs in `engine_configs`, synthetic test encounters/patients) are automatically purged before traffic cutover, and never mutate global/Oasis/Medical active form pointers.
  - Move the **8 unignored SQL dump files (`1.92 GB`)** out of `jac2024/app/com/claimsprocessing/.backups/` and `exports/` into external archive storage so workspace searches, backups, and Docker context scans stay fast.

---

### Tier 2: Address This Week (Clinical Safety & Architecture Directive Closure)

#### 2.1 Close the 9 Remaining `Ruling 12D` Signed-Encounter Mutation Gaps
- **Files**: [`util/TreatmentLineRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/TreatmentLineRoutes.script#L636) and the 8 remaining files in `bin/check-signed-encounter-write-guard.mjs`.
- **Action**:
  - Call a shared `EncounterSignLock.requireUnsigned(conn, encounterId)` helper before any `INSERT`/`UPDATE`/`DELETE` on clinical child tables (`treatment_lines`, `encounter_diagnoses`, `encounter_procedures`, `encounter_orders`, `encounter_consents`, `encounter_amendments`), returning HTTP `409 Conflict` (`ENCOUNTER_SIGNED`) when `signed_at IS NOT NULL`.

#### 2.2 Complete `Ruling 84` (`BEFORE TRUNCATE` Triggers + SQLSTATE `23001` Handling)
- **Files**: New migration `ddl/139_ruling84_truncate_guards.sql` + 11 route files flagged by `check-fk-restrict-error-handling.mjs`.
- **Action**:
  - Add `BEFORE TRUNCATE` triggers calling `prevent_clinical_record_delete()` on `encounters`, `encounter_notes`, and `inventory_transaction`.
  - Add a shared SQL exception translator in `AuthMiddleware.script` / `Write.script` that maps PostgreSQL SQLSTATE `23001` (`restrict_violation`) and `23503` (`foreign_key_violation`) to structured HTTP `409`/`422` JSON responses.

#### 2.3 Stamp `practice_id` on All `audit_log` Writes (`Ruling 10-BIS`)
- **Files**: Centralize through `Write.script` / `AuditLogger.script` across the 92 legacy write sites in `bin/check-audit-log-practice-column.mjs`.
- **Action**:
  - Populate `practice_id` from `PracticeScope.resolve(exchange)` on every `audit_log` insertion so compliance officers can filter audit trails by individual practice (`ReCenter Oasis` vs. `ReCenter Medical`) without cross-practice leakage.

#### 2.4 Close the Final 2 `OBSERVE` Gates to Reach 100% `ENFORCE` (171/171)
- **Files**: `ui/public/action-center.js` and `ai/demo-data-generator.js`.
- **Action**:
  - Move the remaining hardcoded config block in `action-center.js` to `engine_configs` (`config_type = 'operations'`) and remove the demo shortcut in `ai/demo-data-generator.js`, then flip both gates from `OBSERVE` to `ENFORCE` in [`pipeline/scripts/static-gates.sh`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/pipeline/scripts/static-gates.sh).

---

### Tier 3: Medium-Term Structural Refactoring (Next 2–4 Sprints)

#### 3.1 Decompose `cf-runtime.js` (45,030 LOC ➔ Modular ES Architecture)
- **Action**:
  1. **Extract Clinical Scales (`~8,500 LOC`)**: Move the 74 `CF_CLINICAL_SCALE_DEFINITIONS` into `engine_configs` (`config_type = 'clinical_scale'`) or a lazy-loaded `/ui/js/cf-clinical-scales.js` module.
  2. **Extract Smart-Fill Dictionaries (`~4,500 LOC`)**: Move `SMART_FILL_OPTIONS_BY_KEY` into `engine_configs` (`config_type = 'field_catalog'`) or `/ui/js/cf-smart-fill-catalog.js`.
  3. **Eliminate Runtime Tab/Field Splices (`~4,000 LOC`)**: Persist all form structure directly in `dynamic_forms_configuration` JSON so `cf-runtime.js` becomes a pure, deterministic schema renderer (~25,000 LOC reduction).

#### 3.2 Complete Form Store Convergence (`dynamic_forms_configuration` ➔ `engine_configs` + Inheritance)
- **Action**:
  - Complete Phase 2 of the `engine_configs` convergence so `form` configurations live in a single authoritative table with `practice_id` scoping and **`extends: "encounter_cf_default_baseline"` delta inheritance**.
  - Practices (`recenter_oasis`, `recenter_medical`) should only store their practice-specific overrides (or inherit structural tab renames like `Encounter Work` automatically from the base template unless explicitly overridden).

#### 3.3 Burn Down Security Ratchet Baselines & Request-Path DDL
- **Action**:
  - Prioritize burning down the **19 files** in `check-phi-single-read-scope.mjs`, **18 files** in `check-write-practice-ownership.mjs`, and **34 entries** in `check-authorization-parity.mjs`.
  - Extract the **584 request-path `CREATE TABLE IF NOT EXISTS` helpers** (`ensure*Table` / `ensure*Columns`) out of request handlers into startup/migration scripts so production HTTP requests execute zero DDL statements.


---

## 6. Configurable Forms (`CF`) & Multi-Practice Behavior Architecture — Current State & Migration to a Versioned Hierarchical Tree

Today, PracticeForceOne operates primarily around **ReCenter Oasis** (with **ReCenter Medical** as a secondary practice). As we onboard additional practices, each clinic will demand:
1. **Strict Isolation**: Updating Oasis or a base template must never unexpectedly break another live clinic.
2. **Maximum Configurability**: Screens, terminology, clinical workflows, screening blockers, and business rules should be driven by configuration rather than code changes.
3. **Cross-Tree Adoption & Versioned Publishing**: If Oasis perfects a new Cash-Pay POS workflow or Injectable Safety Check (`v2.3.0`), a Medical or Behavioral Health practice on a completely different configuration tree should be able to adopt that capability (or upgrade to a published version) purely through configuration.

Below is an honest assessment of **what exists today**, **what is truly configurable vs. hardcoded**, **how even business/clinical rules can be made configurable**, and the **target architecture for a Versioned Hierarchical Configuration & Behavior Tree**.

---

### 6.1 Current State Assessment: What Exists Today in `cf-runtime.js` & `EngineConfigStore`

Our inspection of [`cf-runtime.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/cf-runtime.js) (lines 1214–1650) and [`EngineConfigStore.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/EngineConfigStore.script) shows that **six important building blocks already exist in the codebase**, but they are currently disconnected and lack versioning or cross-practice hierarchy:

1. **Per-Practice × Stage Slot (`EngineConfigStore.script:78-132`)**:
   - `engine_configs` supports `(practice_id, stage, config_type, config_key)` where `stage` is `'preprod'` or `'prod'`.
   - Provisioning a new practice uses `copyDefinitionSet(TEMPLATE_PRACTICE, 'prod', newPracticeId, 'prod')`.
   - **Current Limitation (Copy-by-Value Severance)**: `copyDefinitionSet` copies all **4,190 rows by value** into the new practice. Once cloned, the new practice is completely severed from the template—future improvements to Oasis or the template cannot propagate without overwriting the clinic's local customizations.
2. **Same-Practice Definition Inheritance (`extends: "<formType>"` in `cf-runtime.js:1342-1440`)**:
   - A form config can declare `"extends": "encounter_cf"` and specify only its delta (overriding fields by ID, inserting sections with `before`/`after: "<siblingId>"`, or removing items with `{"id": "x", "remove": true}`).
   - **Current Limitation**: `loadBaseConfig(formType)` only looks up another `formType` within the *current* session scope—it cannot inherit from a parent practice tree, a specialty blueprint, or a pinned semantic version.
3. **Reusable Clinical Modules (`cf_modules` in `cf-runtime.js:1224-1247`)**:
   - Forms can declare `"modules": ["hpi", "vitals", "ros"]`, which expand at load time from `engine_configs` (`config_type = 'cf_modules'`).
4. **Canonical Field Catalog (`$field`) & Value Sets (`valueSet`) (`cf-runtime.js:1249-1340`)**:
   - Fields can reference `{"$field": "chiefComplaint"}` (`config_type = 'field_catalog'`) and `"valueSet": "phq9_scale"` (`config_type = 'value_set'`) so data meaning stays standardized even when a clinic customizes field labels or layout.
5. **Terminology Engine (`formType = 'terminology'` in `cf-runtime.js:1585-1630`)**:
   - A practice can publish `terms: {"Patient": "Client", "Claim": "Invoice", "Provider": "Injector"}` and rewrite labels across all CF screens without code changes.
6. **Screen Archetypes (`workqueue` and `register` in `cf-runtime.js:1472-1583`)**:
   - Compact ~15-line JSON descriptors that expand into full searchable, filterable grids with status lifecycle buttons.

---

### 6.2 Truth Table: What Is Configurable Today vs. What Is Hardcoded in Code

| Capability Layer | Status Today | What Can Be Changed via Config Today | What Is Hardcoded in Code Today (Cannot Be Modified Without Code Changes) |
| :--- | :--- | :--- | :--- |
| **1. Form Layout, Pages, Sections & Fields** | **~85% Configurable** | Page tabs, section grids (1–4 columns), field order (`before`/`after`), field types, labels, help text, placeholders, `readOnly`, `required`, `requiredIf`, regex `pattern`, `showIf` visibility, and `roles` access. | **`encounter_cf` & `checkin_cf` Runtime Splices**: `cf-runtime.js` contains **56 hardcoded `'encounter_cf'` branches** and **16 `'checkin_cf'` branches** that inject or rearrange sections in memory after loading JSON. |
| **2. Dropdowns, Smart-Fill & Clinical Scales** | **~40% Configurable** | Explicit `choices`/`options` on a field or named `valueSet` in `engine_configs`. | **74 Clinical Assessment Scales** (`CF_CLINICAL_SCALE_DEFINITIONS`) and **Smart-Fill Dictionaries** (`SMART_FILL_OPTIONS_BY_KEY`)—roughly **15,000 lines**—are hardcoded inside `cf-runtime.js`. |
| **3. Specialized Composite Widgets (Encounter, Checkout, POS)** | **~20% Configurable** | Surrounding page/tab container and basic field bindings. | **Hardcoded Widget Renderers in `cf-runtime.js`**:<br>• **Provider Engine Cards 1–3** (`L33675–34550`): Outstanding/Resolved docs, Care Gaps, Sign Readiness.<br>• **Prior Context** (`L43377`): *"Since I last saw this patient"* 4-panel summary.<br>• **Patient Checkout & POS Register** (`L43521–45030`): Tender types, membership/promo discounts, encounter badge rules. |
| **4. Calculated Fields & Formulas** | **Hardcoded Whitelist** | A field can reference a named formula string (e.g., `formula: "bmi"`). | **`FORMULAS` Map (`cf-runtime.js:29686`)**: Only a small set of hardcoded JS functions exist in code; practices cannot define custom pricing, dosage, or score formulas in JSON. |
| **5. Navigation & Menus** | **95% Configurable** | Sidebar zones and links are stored in `engine_configs` (`config_type = 'menu'`). | Fallback menu constants in `sidebar.js` and `MenuRoutes.script`. |
| **6. Kanban Board, Cards & Drawers** | **70% Configurable** | Card field badges (`kanban_card`), side-drawer panels (`kanban_panel`), and lane definitions (`workflow`). | [`kanban.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/kanban.js) (16,330 LOC) hardcodes lane quarantine behavior (`Intake Incomplete`), rooming modals, and timer thresholds. |
| **7. Clinical Documentation & Screening Rules** | **65% Configurable** | `cdie_rule` (113 rows) and `screening_rule` (14 rows) in `engine_configs` define documentation prompts and check-in blockers (`REG-SCR-01`). | Backend route handlers (`EncounterNoteRoutes`, `CheckInRoutes`, `CheckoutRoutes`, `TreatmentLineRoutes`) hardcode *when* rules are evaluated and *what* database side-effects occur on state transitions. |

---

### 6.3 Can Rules & Business Behavior Be Made Configurable? Yes — Via a 3-Tier Behavior Architecture

You raised a central architectural question:
> *"I doubt everything (e.g. rules behavior) can be configurable. Unless you can think of a way for it to be."*

While arbitrary imperative code (like raw SQL queries or third-party TCP socket protocols) should never be written inside JSON configs, **95%+ of practice-specific business and clinical behavior CAN be made configurable** if we separate behavior into **three clean layers**:

```mermaid
flowchart TD
    subgraph L1["Layer 1: Immutable Platform Invariants (Hardcoded by Design — Never Overridable)"]
        I1["HIPAA Practice Isolation (ADR-009)"]
        I2["Signed-Encounter Immutability (Ruling 12D)"]
        I3["Append-Only Clinical & Inventory Ledgers (Ruling 84)"]
        I4["Double-Entry Financial Integrity"]
    end

    subgraph L2["Layer 2: Declarative Policy & Rule Engine (100% Configurable in JSON)"]
        P1["Practice Policy Knobs (behavior_policy)\ne.g. billingMode, inventoryDepletionTrigger, gfeValidityDays"]
        P2["Event-Condition-Action Rules (JSONLogic)\ne.g. beforeCheckIn, beforeEncounterSign, beforeCheckout"]
        P3["Declarative Formulas & Scoring Expressions\ne.g. dosage math, package discounts, clinical scale scoring"]
    end

    subgraph L3["Layer 3: Pluggable Strategy Registry (Code Plugins Wired by Config)"]
        S1["Payment Tender Strategies\n['stripe_card', 'oasis_wallet', 'carecredit']"]
        S2["Clinical / Clearinghouse Integrations\n['x12_270_eligibility', 'pdmp_check', 'alle_loyalty']"]
    end

    L1 --> L2 --> L3
```

1. **Layer 1 — Immutable Platform Invariants (Hardcoded on Purpose)**:
   - Multi-tenant security (`PracticeScope`), signed-note locks (`Ruling 12D`), append-only audit/ledger triggers (`Ruling 84`), and accounting balance checks remain strictly enforced in platform code. No practice wants or is allowed to turn off HIPAA isolation or tamper with signed medical records.
2. **Layer 2 — Declarative Policy Parameters & JSONLogic Rule Engine (100% Configurable)**:
   - **A. Typed Policy Parameters (`config_type = 'behavior_policy'`)**:
     Most hardcoded `if/else` differences between an Aesthetic MedSpa (Oasis) and an Insurance Medical Clinic boil down to **15–25 policy switches**. By moving these switches into a structured `behavior_policy` config, backend routes stop guessing and simply read the practice's policy:
     ```json
     {
       "billingMode": "cash_pay_only",
       "terminologyPack": "oasis_client",
       "checkin": {
         "quarantineLaneOnBlocker": "intake_incomplete",
         "requirePhotoId": true,
         "requirePaymentMethodOnFile": true
       },
       "clinical": {
         "requireGoodFaithExam": true,
         "goodFaithExamValidityDays": 365,
         "requireLotAndExpiryForCategories": ["neurotoxin", "dermal_filler"],
         "inventoryDepletionTrigger": "on_encounter_sign"
       },
       "checkout": {
         "requireSignedEncounterBeforeCheckout": false,
         "allowSplitTender": true,
         "enableMembershipDiscounts": true
       }
     }
     ```
   - **B. Event-Condition-Action (ECA) Rules via `JSONLogic` (`config_type = 'lifecycle_rules'`)**:
     Instead of hardcoding validation rules in Java/JACL or JavaScript, both the browser (`cf-runtime.js`) and the backend (`Write.script` / lifecycle hooks) can run a lightweight, deterministic **JSONLogic evaluator** (~150 lines of code, zero `eval()` security risk) at standard lifecycle checkpoints (`beforeCheckIn`, `onRooming`, `beforeEncounterSign`, `beforeCheckout`, `onOrderSubmit`):
     ```json
     {
       "ruleId": "oasis.neurotoxin.lot_required_on_sign",
       "hook": "encounter.before_sign",
       "when": {
         "and": [
           { "==": [{ "var": "encounter.serviceCategory" }, "neurotoxin"] },
           { "or": [
               { "missing": ["treatment.lotNumber"] },
               { "missing": ["treatment.expirationDate"] }
           ]}
         ]
       },
       "then": {
         "effect": "block",
         "errorCode": "LOT_EXPIRY_REQUIRED",
         "message": "Lot number and expiration date must be recorded before signing a neurotoxin treatment."
       }
     }
     ```
     Because `JSONLogic` is pure JSON data, **rules become versionable, diffable, and inheritable across configuration trees just like forms!**
3. **Layer 3 — Pluggable Strategy Registry (Code Capabilities Activated by Config)**:
   - When a behavior requires external API calls or complex domain algorithms (e.g., Stripe terminal, CareCredit financing, X12 837P claim scrubbing, State PDMP narcotics check), engineers build it once as a self-contained **Named Strategy Plugin** registered in code, and a practice activates or orders it purely via configuration (`"checkout.tenders": ["card_on_file", "oasis_membership_wallet", "gift_card"]`).

---

### 6.4 Target Architecture: Versioned Hierarchical Configuration Tree & Cross-Tree Capability Packs

To let practices share baselines, stay isolated until they choose to upgrade, and **cherry-pick behaviors from another tree** (for example, a Primary Care Medical clinic adopting Oasis's Aesthetic Injectables & Cash-Pay POS workflow), we should evolve `engine_configs` from flat per-practice copies into a **Versioned Hierarchical Tree with Composable Feature Packs (Mixins)**.

#### 1. How the Hierarchy & Cross-Tree Adoption Works

```mermaid
flowchart TD
    Root["@pfo/core-platform @ v1.0.0\n(Universal Field Catalog, Base Archetypes, Core Safety Rules)"]

    subgraph Trees["Published Specialty Blueprint Trees (Immutable SemVer Releases)"]
        OasisTree["@pfo/tree-aesthetic-oasis @ v2.3.0\n(Cash-Pay Intake, GFE, 16 Aesthetic CFs, POS Register, Client Terms)"]
        MedTree["@pfo/tree-medical-primary @ v1.4.0\n(Insurance Intake, SOAP/ROS, ICD-10/CPT, 837P Claims, Rx)"]
        BHTree["@pfo/tree-behavioral-health @ v1.2.0\n(PHQ-9/GAD-7 Longitudinal, Therapy Note, Treatment Plan)"]
    end

    subgraph Packs["Published Cross-Tree Feature Packs / Mixins (Vertical Slices: Forms + Rules + Policies)"]
        PackInject["@pfo/pack-aesthetic-injectables @ v2.3.0\n(Botox/Filler CFs + Lot/Expiry Sign Rule + GFE 365d Rule)"]
        PackPOS["@pfo/pack-cashpay-pos @ v2.1.0\n(POS Order Entry CF + Split Tender + Membership Wallet)"]
        PackGLP1["@pfo/pack-medical-weightloss @ v1.1.0\n(GLP-1 Titration CF + Lab Screening Rule + Body Comp Chart)"]
    end

    subgraph Practices["Live Practice Configurations (Pinned Version + Thin Delta Overlay)"]
        P_Oasis["Practice: ReCenter Oasis\nextends: @pfo/tree-aesthetic-oasis@2.3.0\ndelta: Oasis Logo, Miami Tax Rate, Custom Promo Codes"]
        P_NewMedSpa["Practice: Beverly Hills MedSpa\nextends: @pfo/tree-aesthetic-oasis@2.2.0 (Pinned)\ndelta: Custom Consent Wording, California GFE=NP/PA Rule"]
        P_HybridClinic["Practice: Integrative Health Clinic\nextends: @pfo/tree-medical-primary@1.4.0\nmixins: [\n  @pfo/pack-aesthetic-injectables@2.3.0,\n  @pfo/pack-cashpay-pos@2.1.0\n]\ndelta: Local Providers & Fee Schedule"]
    end

    Root --> OasisTree
    Root --> MedTree
    Root --> BHTree

    OasisTree -. "Published as Reusable Packs" .-> PackInject
    OasisTree -. "Published as Reusable Packs" .-> PackPOS
    MedTree -. "Published as Reusable Pack" .-> PackGLP1

    OasisTree ==> P_Oasis
    OasisTree ==> P_NewMedSpa
    MedTree ==> P_HybridClinic
    PackInject ==> P_HybridClinic
    PackPOS ==> P_HybridClinic
```

#### 2. The Four Building Blocks of the Hierarchical Model

1. **Immutable Versioned Releases (`blueprint_releases` table)**:
   - Instead of mutating a mutable `TEMPLATE_PRACTICE` row in-place, any configuration tree or feature pack is published as an **immutable semantic version** (e.g., `@pfo/tree-aesthetic-oasis@2.3.0` or `@pfo/pack-aesthetic-injectables@2.3.0`) containing a content-addressed SHA-256 snapshot of its forms, modules, value sets, CDIE/lifecycle rules, menus, and `behavior_policy`.
   - Once `v2.3.0` is published, its JSON snapshot never changes.

2. **Practice Manifest (`practice_config_manifest`)**:
   - Each practice (per stage: `preprod` and `prod`) has a tiny, explicit manifest that declares:
     ```json
     {
       "practiceId": "abdfaad9-825f-46ac-a29f-7b6a15ad4e5a",
       "stage": "prod",
       "baseTree": "@pfo/tree-medical-primary@1.4.0",
       "mixins": [
         "@pfo/pack-aesthetic-injectables@2.3.0",
         "@pfo/pack-cashpay-pos@2.1.0"
       ],
       "localDeltaVersion": 12
     }
     ```
   - **Why `mixins` solves Cross-Tree Adoption**: A Primary Care clinic stays on `@pfo/tree-medical-primary@1.4.0` for its core EHR, but by adding `@pfo/pack-aesthetic-injectables@2.3.0` to its `mixins` array, it automatically gains the Neuromodulator/Filler forms, the facial landmark widget, the lot-number sign-off rule, and the Good Faith Exam screening rule—all as a single versioned unit!

3. **Deterministic 4-Layer Resolution Order (With Compiled Cache)**:
   - When resolving any configuration `(practiceId, stage, config_type, config_key)`, the backend resolver merges in deterministic order using the existing ID-based `mergeConfig` semantics (`before`/`after` anchors, `remove: true`, field-level overrides):
     $$\text{Effective Config} = \text{Core } \oplus \text{ BaseTree@ver } \oplus \text{ Mixin}_1\text{@ver } \oplus \dots \oplus \text{ Mixin}_n\text{@ver } \oplus \text{ PracticeLocalDelta}$$
   - The merged result is cached in an `effective_engine_configs` materialized table (keyed by `(practice_id, stage, config_type, config_key, manifest_hash)`) so runtime reads remain a **single indexed `SELECT` (< 1 ms)** with zero runtime merge penalty.

4. **Thin Practice Delta Storage (Instead of 4,190 Cloned Rows)**:
   - When a practice admin edits a form or rule in `CF Editor`, the system saves **only the diff (delta)** against the practice's subscribed `baseTree + mixins` into `engine_configs` for that `practice_id`.
   - If the practice has only customized 3 forms and 1 policy setting, it has **4 delta rows** in `engine_configs`—not 4,190 duplicated rows.

---

### 6.5 Phased Migration Roadmap: From Today's Flat Clones to the Versioned Tree

We can migrate from today's Oasis-centric setup to the Versioned Hierarchical Tree in **four safe, incremental phases** without disrupting live operations:

| Phase | Milestone | Concrete Engineering Deliverables |
| :--- | :--- | :--- |
| **Phase 1: Clean Separation of Data from `cf-runtime.js`** *(1–2 Weeks)* | Make `dynamic_forms_configuration` / `engine_configs` 100% authoritative (zero hidden JS splices). | 1. Extract the **74 clinical scales** (`CF_CLINICAL_SCALE_DEFINITIONS`) and **smart-fill dictionaries** (`SMART_FILL_OPTIONS_BY_KEY`) out of `cf-runtime.js` into `engine_configs` (`clinical_scale` and `field_catalog`).<br>2. Move the hardcoded `encounter_cf` and `checkin_cf` section/tab splices out of `cf-runtime.js` into the JSON definitions themselves.<br>3. Parameterize composite widgets (`posRegister`, `patientCheckout`, `priorContext`) via widget config props (`widgetConfig: {...}`) instead of hardcoded Oasis rules. |
| **Phase 2: Introduce `behavior_policy` & JSONLogic Lifecycle Rules** *(2 Weeks)* | Make practice business rules & workflow gates configurable without code edits. | 1. Create `config_type = 'behavior_policy'` in `engine_configs` for the ~20 core clinic policy switches (billing mode, GFE validity, lot tracking enforcement, inventory depletion trigger, check-in blocker lane).<br>2. Add a lightweight `JSONLogic` evaluator to `cf-runtime.js` and backend `LifecycleRuleEngine.script` so `beforeCheckIn`, `beforeEncounterSign`, and `beforeCheckout` rules execute declaratively from config. |
| **Phase 3: Versioned Blueprint Releases & Delta Storage** *(2 Weeks)* | Replace copy-by-value cloning (`copyDefinitionSet`) with versioned trees and thin practice deltas. | 1. Add `blueprint_releases` (`pack_id`, `version`, `pack_type` = `'tree'` \| `'mixin'`, `snapshot_json`, `sha256`) and `practice_config_manifest` (`practice_id`, `stage`, `base_tree`, `mixins_json`).<br>2. Extract **Oasis** into `@pfo/tree-aesthetic-oasis@2.3.0` + reusable Feature Packs (`@pfo/pack-aesthetic-injectables@2.3.0`, `@pfo/pack-cashpay-pos@2.3.0`), and **ReCenter Medical** into `@pfo/tree-medical-primary@1.4.0`.<br>3. Convert per-practice rows into thin delta overlays compiled into `effective_engine_configs`. |
| **Phase 4: Admin Blueprint & Version Manager UI** *(1–2 Weeks)* | Self-service publishing, cross-tree pack adoption, preview diffing, and 1-click upgrades/rollbacks. | 1. **"Publish Release" workflow**: Capture changes made in Oasis `prod` and publish `@pfo/tree-aesthetic-oasis@2.4.0` or `@pfo/pack-aesthetic-injectables@2.4.0`.<br>2. **"Adopt Pack / Upgrade Version" UI**: Allow any practice to check a box to adopt a Feature Pack or upgrade from `v2.3.0` ➔ `v2.4.0` in `preprod`, inspect a 3-way conflict report against their local delta, test in `preprod`, and promote to `prod` with 1-click rollback safety. |

---

### 6.6 Execution Record (DEV — October 15, 2026): Complete 4-Phase Implementation of the Configurable Versioned Tree Architecture

Following the 4-phase architecture roadmap in Sections 6.4 and 6.5, **Stage 1 (`OasisBaseline` Isolation)** and **all four phases (Phases 1–4) of the Versioned Hierarchical Configuration Tree** have been implemented, compiled, and verified end-to-end in the **DEV** environment (`pfo-postgres` / `claimsprocessing` and `pfo-app` on `http://127.0.0.1:8080`).

#### 1. Stage 1 — Zero-Destruction Consolidation into Universal `OasisBaseline`

To establish a single, clean, conflict-free foundation before introducing versioned configuration trees, all form and engine configurations in DEV were consolidated into **`OasisBaseline`** while preserving 100% of prior rows in immutable archive tables:

| Table / Artifact | Pre-Migration State | Archive Preservation Table (Zero Data Loss) | Post-Consolidation `OasisBaseline` State |
| :--- | :--- | :--- | :--- |
| **`dynamic_forms_configuration`** | `2,563` rows across competing global baselines (`1.0.0`, `2.0.0`, `2.1.0`), `recenter_oasis` overrides (`7` rows), `recenter_medical` overrides (`12` rows), and `106` `draft` rows. | `dynamic_forms_configuration_archive_pre_oasisbaseline` (**`2,563` rows preserved verbatim**) | **`2,433` active `OasisBaseline` rows** across **`2,432` distinct `form_type`s** (`check_in` retains both `pre_checkin` and `full_checkin` stages). ReCenter Oasis (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`) definitions won wherever an Oasis-specific override existed (including the 7-page `portal_intake_cf`). All rows stamped `version = 'OasisBaseline'`, `status = 'active'`, `practice_id = NULL`, and `"baseline": "OasisBaseline"`. |
| **`engine_configs`** | `4,694` rows across `preprod`/`prod` stages and duplicated practice clones (`TEMPLATE_PRACTICE`, `recenter_oasis`, `recenter_medical`). | `engine_configs_archive_pre_oasisbaseline` (**`4,694` rows preserved verbatim**) | **`2,715` total `OasisBaseline` rows** across **`34` `config_type`s**, with `form = 2,433` in exact 1:1 parity with `dynamic_forms_configuration`. All baseline rows scoped to `org_id = '00000000-0000-0000-0000-000000000000'`, `practice_id = NULL`, `stage = 'prod'`, `"baseline": "OasisBaseline"`. |

---

#### 2. Phase 1 — De-Hardcoding [`cf-runtime.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/cf-runtime.js) & Dynamic Engine Catalogs

All hardcoded clinical dictionaries, specialty blueprints, smart-fill options, and form splices previously embedded inside [`cf-runtime.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/cf-runtime.js) have been extracted into `engine_configs` under `OasisBaseline`, and the ~89.5 KB of hardcoded literals (`STREAMLINED_AESTHETIC_BLUEPRINTS`, `CLINICAL_TEXTBOOK_HELP_DICT`, `CLINICAL_FIELD_RADIOS`, `CLINICAL_FIELD_CHECKBOXES`, and the `users_cf` in-memory splice) have been physically removed from `cf-runtime.js`:

| `engine_configs` `config_type` | Key | Extracted Contents & Purpose | Runtime Integration in [`cf-runtime.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/cf-runtime.js) & Backend |
| :--- | :--- | :--- | :--- |
| **`behavior_policy`** | `default` | Declarative practice governance toggles for `encounterSign` (`requireProviderRole`, `lockVitalsOnSign`, `requireLotAndExpirationOnInjectables`, `depleteInventoryOnSign`, `autoGenerateSuperbillDraft`), `portalIntake` (`require7PageComplete`, `allowMononymWithDot`, `quarantineLaneOnScreeningBlocker`, `requireFourConsentsSigned`, `requireNkdaOrAllergenRow`), `checkIn`, `checkout`, and `clinicalForms`. | Loaded via `loadBehaviorAndSmartCatalogs()` into `BEHAVIOR_POLICY` (accessible via `CFForm.getPolicyValue(section, key, fallback)` and backend `EngineConfigStore.getBehaviorPolicy(conn, practiceId, stage)`). |
| **`lifecycle_rules`** | `default` | Declarative **Event-Condition-Action (ECA)** rules using safe **`JSONLogic`** predicates across 4 clinical lifecycle hooks: `portal_intake_submit` (`quarantine_incomplete_safety_or_screening`, `verify_nkda_or_documented_allergy`), `checkin_complete` (`clear_reg_scr_01_on_front_desk_checkin`), `encounter_sign` (`lock_encounter_artifacts_on_provider_sign`), and `checkout_complete` (`preserve_balance_on_declined_tender`). | Evaluated client-side via `CFForm.evaluateJsonLogic(rule, ctx)` / `CFForm.evaluateLifecycleRules(triggerName, contextData)` and server-side via `EngineConfigStore.evaluateLifecycleTrigger(conn, practiceId, stage, triggerName, contextData)` (`POST /api/engine-configs` `action: "evaluate-rules"`). |
| **`clinical_smart_fill_catalog`** (`smart_fill_catalog` + `clinical_help_catalog`) | `default` | **97** `radiosByField` clinical quick-select sets (`CLINICAL_FIELD_RADIOS`), **19** `checkboxesByField` multi-select sets (`CLINICAL_FIELD_CHECKBOXES`), `regionScale` anatomical severity grades (`0 - None` through `4 - Extreme`), **9** `quotePackages` standard aesthetic packages, and **70** clinical textbook help definitions (`CLINICAL_TEXTBOOK_HELP_DICT`). | Hardcoded literals removed from `cf-runtime.js`; dynamically populated into `CLINICAL_FIELD_RADIOS`, `CLINICAL_FIELD_CHECKBOXES`, `CLINICAL_TEXTBOOK_HELP_DICT`, and `SMART_FILL_CATALOG` on runtime initialization. |
| **`clinical_scale_catalog`** (`clinical_scale`) | `default` | **322** standardized clinical instruments & scales (e.g., Fitzpatrick, Glogau, Merz Aesthetics, PHQ-9, GAD-7, Barthel Index, Norton Scale, Burn TBSA, Aesthetic Satisfaction). | Loaded into `CLINICAL_SCALE_CATALOG` and checked first at the top of `renderField(page, field, disabled)` (`__declScaleSync`) so any scale with `renderMode: "declarative"` and `fields: [...]` renders directly from `engine_configs`. |
| **`aesthetic_blueprint`** | `default` | **16** streamlined aesthetic clinical form blueprints (`STREAMLINED_AESTHETIC_BLUEPRINTS`: Botox/Dysport, Dermal Filler, Biostimulator, Chemical Peel, Laser/IPL, Microneedling, PDO Thread Lift, Kybella, Hair Restoration, Sclerotherapy, Body Contouring, Hydrafacial, IV Therapy, Weight Management, Aesthetic Consultation, Adverse Event). | Hardcoded literal removed from `cf-runtime.js`; dynamically populated into `STREAMLINED_AESTHETIC_BLUEPRINTS` on runtime initialization. |
| **Declarative `users_cf` Migration** | `users_cf` | Removed the 60-line hardcoded `users_cf` in-memory splice from `loadConfigs()` in [`cf-runtime.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/cf-runtime.js) and persisted the `pin` field definition, all 10 canonical RBAC roles, and the `Delete`/`Deactivate` action controls directly into the stored `users_cf` `OasisBaseline` configuration in `dynamic_forms_configuration` and `engine_configs`. | `users_cf` now renders 100% from its stored database configuration without in-memory JavaScript mutation. |

---

#### 3. Phase 2 — End-to-End Declarative `behavior_policy` & `lifecycle_rules` Enforcement

Both the frontend ([`cf-runtime.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/cf-runtime.js)) and backend ([`EngineConfigStore.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/EngineConfigStore.script) & [`EngineConfigRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/EngineConfigRoutes.script)) execute a deterministic `JSONLogic` evaluator supporting both `{ "when": ..., "effects": [...] }` and `{ "condition": ..., "action": {...} }` rule schemas and both nested (`safety.nkda`) and flat variable resolution:
- **Server-Side Endpoint**: `POST /api/engine-configs` with `{ "action": "evaluate-rules", "practice": "<uuid>", "stage": "prod|preprod", "trigger": "portal_intake_submit | checkin_complete | encounter_sign | checkout_complete", "context": { ... } }` evaluates the practice's compiled `lifecycle_rules` and returns `{ "allowed": true|false, "blockers": [...], "warnings": [...], "actions": [...], "behaviorPolicy": {...} }`.
- **Verified Live in DEV**:
  - Calling `evaluate-rules` for `portal_intake_submit` with `{"safety": {"nkda": false, "allergyRowCount": 0}}` returns `allowed: false` with blocker `verify_nkda_or_documented_allergy`.
  - Calling `evaluate-rules` with `{"safety": {"nkda": true, "allergyRowCount": 0}}` returns `allowed: true` (`0` blockers).

---

#### 4. Phase 3 — Content-Addressed Versioned Blueprint Trees, Feature Pack Mixins, Practice Deltas & Materialized `effective_engine_configs`

The full 4-layer hierarchical storage and compilation engine is live across **DEV (`:8080`)**, **INT (`:8090`)**, and **PROD (`practiceforceone.net`)** and wired into [`EngineConfigStore.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/EngineConfigStore.script):

| Database Object | Type | Purpose & Verified State (`DEV = INT = PROD`) |
| :--- | :--- | :--- |
| **`blueprint_releases`** | Table | Registry of immutable semantic-versioned base configuration trees (`pack_type = 'tree'`) and cross-tree feature packs (`pack_type = 'mixin'`), storing `release_tag`, `blueprint_name`, `version`, `parent_blueprint`, `sha256_checksum`, and `manifest_json`. |
| **`blueprint_release_items`** | Table | Content-addressed per-item snapshot store (`release_tag`, `config_type`, `config_key`, `config_json`, `item_sha256`).<br>• **`OasisBaseline@1.0.0`** (`tree`): **`2,716` items** — Canonical Cash-Pay & Medical Aesthetics Base Tree (`billsInsurance = false`, 7-page `portal_intake_cf`, aesthetic blueprint, POS checkout)<br>• **`@pfo/tree-medical-primary@1.0.0`** (`tree`): **`2,716` items** — Canonical Primary Care & Insurance-Billing Base Tree (`billsInsurance = true`, EDI 837P/835, ICD-10 enforcement, auto-superbill draft)<br>• **`@pfo/pack-aesthetic-injectables@1.0.0`** (`mixin`): **`3` items** (`aesthetic_blueprint/default`, `clinical_smart_fill_catalog/default`, `behavior_policy/default`)<br>• **`@pfo/pack-cashpay-pos@1.0.0`** (`mixin`): **`4` items** (`capability/bills_insurance` = `false`, `behavior_policy/default`, `form/pos_cf`, `form/checkout_cf`)<br>• **`@pfo/pack-medical-insurance@1.0.0`** (`mixin`): **`2` items** (`capability/bills_insurance` = `true`, `behavior_policy/default` with `encounterSign.autoGenerateSuperbillDraft = true` and `requireDiagnosisCodeOnSign = true`) |
| **`practice_config_manifest`** | Table | Per-practice, per-stage (`preprod`, `prod`) version pin (`base_blueprint`, `pinned_version`, `mixins_json`, `overrides_json`).<br>• **ReCenter Oasis (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)**: Pinned to `OasisBaseline@1.0.0` + `["@pfo/pack-aesthetic-injectables@1.0.0", "@pfo/pack-cashpay-pos@1.0.0"]`.<br>• **ReCenter Medical (`abdfaad9-deb5-463d-a9f9-b9ac6e0e1078`)**: Pinned to `@pfo/tree-medical-primary@1.0.0` + `["@pfo/pack-medical-insurance@1.0.0"]`. |
| **`practice_config_deltas`** | Table | Thin per-practice delta store (`practice_id`, `stage`, `config_type`, `config_key`, `delta_op` in `'merge' \| 'replace' \| 'delete'`, `delta_json`, `base_release_tag`). Guarded by `trg_minimize_practice_config_delta` (`jsonb_compute_minimal_delta`) so only modified leaf keys are persisted. |
| **`effective_engine_configs`** | Materialized Table | Pre-compiled effective configuration cache (`practice_id`, `stage`, `config_type`, `config_key`, `config_json`, `resolved_from`, `manifest_hash`). Holds **`2,716` compiled rows per `(practice_id, stage)`**, serving runtime reads in **< 1 ms** via a single indexed lookup. |
| **`jsonb_deep_merge(base, overlay)`** | SQL Function | Recursive JSONB object merger supporting declarative key deletion (`"__delete__": true`) while replacing arrays atomically. |
| **`compile_practice_effective_configs(practice_id, stage)`** | SQL Function | Deterministic 4-layer compiler (`BaseTree@ver ➔ Mixin_1@ver ... Mixin_n@ver ➔ PracticeLocalDeltas ➔ ManifestOverrides`) that populates `effective_engine_configs` AND materializes only modified `form` deltas into `dynamic_forms_configuration`. |
| **`adopt_practice_blueprint_manifest(...)`** | SQL Function | Atomically upserts `practice_config_manifest` for `(practice_id, stage)` and invokes `compile_practice_effective_configs(practice_id, stage)` in a single transaction. |
| **`publish_blueprint_release(...)`** | SQL Function | Captures all effective configurations of a source practice/stage (or baseline), writes immutable content-addressed rows into `blueprint_release_items`, computes the Merkle-style SHA-256 tree hash, and registers the new release in `blueprint_releases`. |
| **`diff_blueprint_releases(from_tag, to_tag, practice_id, stage)`** | SQL Function | Performs a 3-way structural comparison between two releases (`added`, `removed`, `modified`, `unchangedCount`) and flags `hasLocalPracticeConflict = true` on any key where the target practice has a local delta in `practice_config_deltas`. |

---

#### 5. Phase 4 — Practice Config & Blueprints Navigation & Admin UI (`sidebar.js`, `cf-editor.html`, `cf.html`)

1. **Dedicated Sidebar Menu Item (`Practice Config & Blueprints`)**:
   - Added **`Practice Config & Blueprints`** (`/ui/cf-editor.html?mode=policy`) to both the **`Admin`** zone (immediately following *Practice Configuration CF*) and the **`System`** zone (immediately following *CF Editor*) in [`sidebar.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/sidebar.js) and `engine_configs` (`type='menu'`, `key='default'`).
   - Also consolidated **`RiskLens™ (Data Protection & DLP)`** (`/ui/cf.html?formType=risklens_cf`) into a single sidebar menu item with interactive in-app Data Protection Rule cards inside [`pfo-risklens-dashboard.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/pfo-risklens-dashboard.js).
2. **Practice Blueprint Tree & Mixin Subscription Manager (`#edPolicyPane` in `cf-editor.html` & `cf-editor.js`)**:
   - Allows administrators to select any practice and stage (`prod` / `preprod`), choose its **Base Configuration Tree** (`OasisBaseline@1.0.0` or `@pfo/tree-medical-primary@1.0.0`), check/uncheck **Feature-Pack Mixins** (`@pfo/pack-medical-insurance@1.0.0`, `@pfo/pack-aesthetic-injectables@1.0.0`, `@pfo/pack-cashpay-pos@1.0.0`), and click **⚡ Apply & Compile Practice Manifest**.
3. **Blueprint & Version Manager Modal (`cf.html` & `cf-runtime.js`)**:
   - Surfaced via the **`🌿 Blueprints & Versions`** toolbar button in [`cf.html`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/cf.html) (`CFForm.openBlueprintVersionManager()`), providing 3-way release diffing (`GET /api/engine-configs?type=blueprint_diff`) and one-click semantic version publishing (`POST /api/engine-configs` `action: "publish-release"`).

---

### 6.7 Resolution of All Engineering Gaps & Three-Tier Promotion (`100% Complete`)

All four engineering items in Section 6.7 (**GAP-1**, **GAP-2**, **GAP-3**, and **GAP-4**) are **100% implemented, verified, and promoted across DEV (`:8080`), INT (`:8090`), and PROD (`practiceforceone.net`)**:

| Item ID | Category | Implemented Solution & Verified State | Status |
| :--- | :--- | :--- | :--- |
| **GAP-2** | **Declarative CF Conversion of Legacy Built-In Composite Scale HTML Renderers** | • Extracted **4,599 structured sub-fields** (`id`, `label`, `inputType`, `options`, `placeholder`, `min`, `max`, `step`, `rows`, `section`, and `scoring`) across all **258** composite clinical scales & specialty assessments into `engine_configs` (`clinical_scale` / `clinical_scale_catalog`), `blueprint_release_items` (`OasisBaseline@1.0.0` & `@pfo/tree-medical-primary@1.0.0`), and `effective_engine_configs`.<br>• Upgraded `renderField`, `__declScaleSync`, and `setFieldValue` in [`cf-runtime.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/cf-runtime.js) to render, score, sync, and hydrate all 258 scales 100% declaratively.<br>• Physically removed all **258** hardcoded `if (field.type === '...')` HTML blocks, **256** `setFieldValue` branches, and **258** `__*Sync` function bodies from `cf-runtime.js` — **eliminating 15,514 lines (~1.84 MB) of hardcoded JS boilerplate** while preserving ARCH Ruling 32 pinned instrument constants. | ✅ **100% Complete (`DEV = INT = PROD`)** |
| **GAP-3** | **Visual `JSONLogic` Rule & `behavior_policy` Builder inside `cf-editor.html`** | • Added the **`Practice Config & Blueprints`** sidebar menu item (`/ui/cf-editor.html?mode=policy`), the **`⚖️ Policy & Rules`** toolbar button, and the interactive **`#edPolicyPane`** mode tab inside [`cf-editor.html`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/cf-editor.html) and [`cf-editor.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/cf-editor.js).<br>• Provides a Practice Blueprint Tree & Feature-Pack Mixin selector, point-and-click toggle switches for all 5 `behavior_policy` domains (`encounterSign`, `portalIntake`, `checkIn`, `checkout`, `clinicalForms`), a visual `AND`/`OR` `JSONLogic` condition & effect builder across all 4 lifecycle triggers (`portal_intake_submit`, `checkin_complete`, `encounter_sign`, `checkout_complete`), and a **▶ Live Rule Evaluator Sandbox** (`POST /api/engine-configs` `action: "evaluate-rules"`). | ✅ **100% Complete (`DEV = INT = PROD`)** |
| **GAP-4** | **Granular JSON-Patch Diffing on Form & Policy Save** | • Installed recursive SQL functions `jsonb_compute_minimal_delta(base, target)`, `resolve_practice_base_plus_mixins(...)`, `upsert_practice_minimal_delta(...)`, and the `BEFORE INSERT OR UPDATE` trigger `trg_minimize_practice_config_delta` on `practice_config_deltas`, plus wired [`EngineConfigStore.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/EngineConfigStore.script) and [`FormConfigurationsRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/FormConfigurationsRoutes.script).<br>• Added the **`🧩 Blueprint Delta`** tab (`#edDeltaPane`) in `cf-editor.html` to inspect the exact minimal JSON-patch overlay vs. the practice's base tree + mixins.<br>• Verified live: saving a full `behavior_policy` object with 1 modified property stores **only** `{"checkIn": {"targetReadyLane": "Custom Ready Lane 99"}}` in `practice_config_deltas`. | ✅ **100% Complete (`DEV = INT = PROD`)** |
| **GAP-1** | **Three-Tier Environment Promotion (`DEV ➔ INT ➔ PROD`)** | • **DEV (`:8080` / `claimsprocessing`)**: 100% verified via `verify_dev_oasis_baseline.mjs`.<br>• **INT (`:8090` / `claimsprocessing_int`)**: Staged via `pfo-int.ps1 stage -CopyDb` and 100% verified.<br>• **PROD (`practiceforceone.net` / Cloud Run + Cloud SQL)**: Promoted via Cloud Build `b80bc7b5-5fcd-4872-ace8-5d7f550227f4` (`cloud-deploy.ps1`) and synchronized via `copy-db-local-to-cloud.mjs --apply`. | ✅ **100% Complete (`DEV = INT = PROD`)** |

---

### 6.8 Operator & Architect Guide: How the Configuration Tree Works & How to Create Tree Variants

This section provides the canonical reference for understanding the **4-Layer Versioned Configuration Tree** at runtime and step-by-step instructions for creating, customizing, and publishing **new Base Tree variants** (`pack_type = 'tree'`) and **reusable Feature-Pack Mixins** (`pack_type = 'mixin'`).

---

#### 1. How the 4-Layer Configuration Tree Works

Instead of cloning thousands of rows per clinic, PracticeForceOne resolves every practice's configuration (`form`, `behavior_policy`, `lifecycle_rules`, `clinical_scale`, `clinical_smart_fill_catalog`, `aesthetic_blueprint`, `kanban_lane`, `menu`, `workflow`, `capability`, etc.) by compiling four ordered layers into a materialized lookup table (`effective_engine_configs`):

```mermaid
flowchart LR
    L1["Layer 1: Base Tree<br/>(pack_type = 'tree')<br/>e.g. OasisBaseline@1.0.0<br/>or @pfo/tree-medical-primary@1.0.0<br/>(2,716 items)"] --> M1("jsonb_deep_merge")
    L2["Layer 2: Feature-Pack Mixins<br/>(pack_type = 'mixin')<br/>e.g. @pfo/pack-aesthetic-injectables@1.0.0<br/>@pfo/pack-medical-insurance@1.0.0"] --> M1
    M1 --> M2("jsonb_deep_merge")
    L3["Layer 3: Thin Practice Deltas<br/>(practice_config_deltas)<br/>Minimal leaf-key JSON patch<br/>via jsonb_compute_minimal_delta"] --> M2
    M2 --> M3("jsonb_deep_merge")
    L4["Layer 4: Manifest Overrides<br/>(practice_config_manifest.overrides_json)<br/>Emergency/stage pin overrides"] --> M3
    M3 --> EFF["Materialized Cache<br/>(effective_engine_configs)<br/>2,716 compiled rows per practice×stage<br/>Served in < 1 ms"]
```

##### The Four Resolution Layers in Detail

| Layer | Database Table(s) | Granularity & Mutability | How It Works |
| :--- | :--- | :--- | :--- |
| **Layer 1: Base Configuration Tree** (`pack_type = 'tree'`) | `blueprint_releases` + `blueprint_release_items` | **Immutable**, semantic-versioned, content-addressed (`sha256_checksum`). Contains all **`2,716`** configurations across **`34` `config_type`s** (`2,433` forms + `283` engine/catalog/policy configs). | Defines the foundational archetype for a clinic. Every practice subscribes to exactly one `base_blueprint` + `pinned_version` per stage (`preprod` or `prod`) in `practice_config_manifest`.<br>• **`OasisBaseline@1.0.0`**: Cash-Pay & Medical Aesthetics (`billsInsurance = false`, 7-page `portal_intake_cf`, 16-lane cash-pay Kanban, POS & Membership checkout, Good Faith Exam & injectable lot governance).<br>• **`@pfo/tree-medical-primary@1.0.0`**: Primary Care & Insurance-Billing (`billsInsurance = true`, EDI 837P/835 claims pipeline, 23-lane medical Kanban, ICD-10 enforcement on sign, automatic superbill draft generation). |
| **Layer 2: Feature-Pack Mixins** (`pack_type = 'mixin'`) | `blueprint_releases` + `blueprint_release_items` (`practice_config_manifest.mixins_json`) | **Immutable**, semantic-versioned, composable bundles (`2–10` items each). Applied in the array order listed in `mixins_json`. | Allows a practice on one Base Tree to adopt capabilities from another domain without switching trees:<br>• **`@pfo/pack-aesthetic-injectables@1.0.0`** (`3` items): Adds `aesthetic_blueprint/default` (16 injectable/device blueprints), `clinical_smart_fill_catalog/default`, and injectable lot/expiration sign-off rules.<br>• **`@pfo/pack-cashpay-pos@1.0.0`** (`4` items): Adds POS & self-pay checkout forms and cash-pay policies.<br>• **`@pfo/pack-medical-insurance@1.0.0`** (`2` items): Enables `capability/bills_insurance = true` and `behavior_policy` superbill/ICD-10 gates. |
| **Layer 3: Thin Practice Deltas** | `practice_config_deltas` | **Mutable per `(practice_id, stage)`**. Automatically minimized via `trg_minimize_practice_config_delta` (`jsonb_compute_minimal_delta`). | When a clinic customizes a form, policy switch, or lifecycle rule in `CF Editor`, the database compares the submitted JSON against `resolve_practice_base_plus_mixins(practice_id, stage, config_type, config_key)` and stores **only the changed leaf keys** (`delta_op = 'merge' \| 'replace' \| 'delete'`). Removing a key uses the declarative tombstone `"__delete__": true`. If a clinic edits 1 property inside `behavior_policy`, only that 1 property (`~45 bytes`) is stored in `practice_config_deltas`. |
| **Layer 4: Materialized Effective Cache** | `effective_engine_configs` (+ `dynamic_forms_configuration` sync) | **Pre-compiled**, indexed by `(practice_id, stage, config_type, config_key)` with `resolved_from` lineage and `manifest_hash`. | Calling `compile_practice_effective_configs(practice_id, stage)` folds `Layer 1 ➔ Layer 2 ➔ Layer 3 ➔ Layer 4` via `jsonb_deep_merge(base, overlay)` and writes all `2,716` effective rows. Runtime reads (`EngineConfigStore.getConfigWithFallback`) query `effective_engine_configs` in **< 1 ms** with zero runtime merge overhead. |

---

#### 2. Decision Guide: When to Use a Practice Delta vs. Feature-Pack Mixin vs. New Base Tree Variant

Before creating a new tree variant, choose the lightest-weight mechanism that matches your scope:

| Scenario | Recommended Mechanism | Why |
| :--- | :--- | :--- |
| **Single-clinic tweak** (e.g., changing a clinic's check-in ready lane name, adding 1 custom consent paragraph, or toggling a single `behavior_policy` switch) | **Layer 3: Thin Practice Delta** (`practice_config_deltas`) | Stored automatically when editing in `CF Editor` (`/ui/cf-editor.html?mode=policy`). Keeps the clinic subscribed to upstream upgrades of its Base Tree. |
| **Cross-specialty add-on shared by multiple clinics** (e.g., adding GLP-1 Weight Management, IV Hydration, or Aesthetic Injectables to Primary Care or OB/GYN clinics) | **Layer 2: Feature-Pack Mixin** (`pack_type = 'mixin'`, e.g., `@pfo/pack-glp1-metabolic@1.0.0`) | Contains only the 3–15 forms, smart-fill catalogs, and `behavior_policy` toggles for that service line. Any clinic on *any* Base Tree can check a box to adopt it. |
| **New specialty clinic archetype** (e.g., Multi-Specialty Surgical Center, Hybrid Medical + Cosmetic Dermatology, Behavioral Health, or Urgent Care) | **Layer 1: New Base Tree Variant** (`pack_type = 'tree'`, e.g., `@pfo/tree-dermatology-hybrid@1.0.0`) | Snapshot of all `2,716` items tailored as a complete foundational starting point for all clinics of that archetype. |

---

#### 3. How to Create & Publish a New Configuration Tree Variant (Step-by-Step)

There are **three ways** to create a new Base Tree variant (`pack_type = 'tree'`):
- **Method A (No-Code Admin UI)**: Customize a staging practice in **`Practice Config & Blueprints`** and click **Publish Immutable Release** in **`🌿 Blueprints & Versions`**.
- **Method B (REST API)**: Call `POST /api/engine-configs` with `action: "publish-release"`.
- **Method C (SQL / Migration Script)**: Clone a parent tree in `blueprint_release_items`, apply `jsonb_deep_merge` overrides, and register in `blueprint_releases`.

---

##### Method A: Creating a Tree Variant via the Admin UI (Recommended for Product & Clinical Architects)

1. **Open Practice Config & Blueprints**:
   - In the left navigation sidebar, click **Admin ➔ Practice Config & Blueprints** (or **System ➔ Practice Config & Blueprints**, which opens `/ui/cf-editor.html?mode=policy`).
2. **Select Your Source Practice & Stage (`preprod`)**:
   - In the top **🌳 Practice Blueprint Tree & Feature-Pack Mixin Subscription** banner, select the practice you want to use as your authoring sandbox and set **Stage = `preprod` (Staging)**.
   - Select the closest parent **Base Configuration Tree** (e.g., `OasisBaseline@1.0.0` or `@pfo/tree-medical-primary@1.0.0`) and check any **Feature-Pack Mixins** you want baked into your new tree variant.
   - Click **⚡ Apply & Compile Practice Manifest**.
3. **Author Your Variant's Customizations**:
   - **Behavior Policies**: Toggle any of the 20+ governance switches across `encounterSign`, `portalIntake`, `checkIn`, `checkout`, and `clinicalForms`, then click **💾 Save Policy & Rules**.
   - **Lifecycle Rules (`JSONLogic`)**: Add or modify declarative `before/after` rules across `portal_intake_submit`, `checkin_complete`, `encounter_sign`, and `checkout_complete`. Test them immediately using the **▶ Live Rule Evaluator Sandbox**.
   - **Forms & Clinical Scales**: Switch to the **🎨 Visual Designer** or **`{ } Raw JSON`** tab in `CF Editor` to customize any form (`encounter_cf`, `portal_intake_cf`, etc.) and save.
   - **Verify Your Deltas**: Click the **`🧩 Blueprint Delta`** tab (`#edDeltaPane`) in `cf-editor.html` to inspect the exact minimal JSON-patch diffs recorded against the parent tree.
4. **Publish the New Tree Variant (`🌿 Blueprints & Versions`)**:
   - Open any Configurable Form view (`/ui/cf.html`) and click **`🌿 Blueprints & Versions`** in the top toolbar (`CFForm.openBlueprintVersionManager()`).
   - Under **Publish New Immutable Release**, enter:
     - **Blueprint / Pack ID**: e.g., `@pfo/tree-dermatology-hybrid`
     - **Semantic Version**: e.g., `1.0.0`
     - **Release Kind**: `tree` (Full Base Configuration Tree)
     - **Release Notes**: Summary of what distinguishes this tree variant.
   - Click **🚀 Publish Immutable Release**.
   - **What Happens Automatically**: The database executes `publish_blueprint_release(...)`, snapshots all `2,716` compiled items from your practice/stage into `blueprint_release_items` with per-item SHA-256 hashes, computes the overall Merkle SHA-256 checksum in `blueprint_releases`, and makes `@pfo/tree-dermatology-hybrid@1.0.0` immediately selectable in the **Base Configuration Tree** dropdown for all practices!

---

##### Method B: Creating, Diffing & Adopting a Tree Variant via the REST API

All configuration tree lifecycle operations are exposed on `/api/engine-configs`:

1. **Publish a New Tree Variant from a Practice's Compiled State**:
   ```bash
   curl -X POST http://127.0.0.1:8080/api/engine-configs \
     -H "Content-Type: application/json" \
     -d '{
       "action": "publish-release",
       "packId": "@pfo/tree-dermatology-hybrid",
       "version": "1.0.0",
       "packType": "tree",
       "parentTag": "@pfo/tree-medical-primary@1.0.0",
       "summary": "Hybrid Medical + Cosmetic Dermatology Tree (Insurance + Cash-Pay Injectables)",
       "sourcePractice": "abdfaad9-deb5-463d-a9f9-b9ac6e0e1078",
       "sourceStage": "preprod"
     }'
   ```

2. **Run a 3-Way Structural Diff Between Two Tree Variants (With Practice Conflict Detection)**:
   ```bash
   curl "http://127.0.0.1:8080/api/engine-configs?type=blueprint_diff&from=OasisBaseline@1.0.0&to=@pfo/tree-medical-primary@1.0.0&practice=abdfaad9-deb5-463d-a9f9-b9ac6e0e1078&stage=prod"
   ```
   Returns:
   - `added`: Keys present in `to` but not `from`.
   - `removed`: Keys present in `from` but not `to`.
   - `modified`: Keys whose `item_sha256` changed between `from` and `to`, with `"hasLocalPracticeConflict": true` if the target practice also has a local delta on that `(config_type, config_key)`.
   - `unchangedCount`: Number of identical items across both trees.

3. **Pin / Adopt the New Tree Variant on a Target Practice**:
   ```bash
   curl -X POST http://127.0.0.1:8080/api/engine-configs \
     -H "Content-Type: application/json" \
     -d '{
       "action": "adopt-blueprint",
       "practice": "abdfaad9-deb5-463d-a9f9-b9ac6e0e1078",
       "stage": "prod",
       "baseTree": "@pfo/tree-dermatology-hybrid@1.0.0",
       "mixins": [
         "@pfo/pack-medical-insurance@1.0.0",
         "@pfo/pack-aesthetic-injectables@1.0.0"
       ]
     }'
   ```

---

##### Method C: Creating a Tree Variant or Feature-Pack Mixin via SQL (Repeatable Seed / Migration Pattern)

When codifying a canonical tree variant or feature-pack mixin in a database migration (`ddl/migrations/*.sql`), you can either call `publish_blueprint_release(...)` directly or clone a parent tree in `blueprint_release_items` and layer targeted `jsonb_deep_merge` overrides:

###### Pattern 1 — One-Line SQL Snapshot from an Existing Practice (`publish_blueprint_release`)
```sql
SELECT publish_blueprint_release(
    '@pfo/tree-urgent-care',                -- p_blueprint_name
    '1.0.0',                                -- p_version
    'tree',                                 -- p_pack_type ('tree' or 'mixin')
    '@pfo/tree-medical-primary@1.0.0',      -- p_parent_tag
    'Urgent Care walk-in & occupational medicine base tree',
    'abdfaad9-deb5-463d-a9f9-b9ac6e0e1078'::uuid, -- p_source_practice_id
    'preprod',                              -- p_source_stage
    'system-architect'                      -- p_published_by
);
```

###### Pattern 2 — Cloning a Parent Base Tree & Applying Targeted Overrides in SQL
This is the exact pattern used to construct `@pfo/tree-medical-primary@1.0.0` from `OasisBaseline@1.0.0`:
```sql
-- 1. Register the new Base Tree release header
INSERT INTO blueprint_releases (
    release_tag, blueprint_name, version, pack_type, parent_blueprint,
    sha256_checksum, manifest_json, release_notes, published_by
) VALUES (
    '@pfo/tree-dermatology-hybrid@1.0.0',
    '@pfo/tree-dermatology-hybrid',
    '1.0.0',
    'tree',
    '@pfo/tree-medical-primary@1.0.0',
    encode(sha256('@pfo/tree-dermatology-hybrid@1.0.0'::bytea), 'hex'),
    '{"archetype": "dermatology_hybrid", "billsInsurance": true, "supportsAesthetics": true}'::jsonb,
    'Hybrid Dermatology Tree combining medical ICD-10/837P claims with cosmetic procedures',
    'system-architect'
) ON CONFLICT (release_tag) DO NOTHING;

-- 2. Clone all 2,716 items from the parent tree
INSERT INTO blueprint_release_items (release_tag, config_type, config_key, config_json, item_sha256)
SELECT
    '@pfo/tree-dermatology-hybrid@1.0.0',
    config_type,
    config_key,
    config_json,
    item_sha256
FROM blueprint_release_items
WHERE release_tag = '@pfo/tree-medical-primary@1.0.0'
ON CONFLICT (release_tag, config_type, config_key) DO NOTHING;

-- 3. Layer specialty-specific overrides using jsonb_deep_merge
UPDATE blueprint_release_items
SET config_json = jsonb_deep_merge(
        config_json,
        '{
          "encounterSign": {
            "requireDiagnosisCodeOnSign": true,
            "requireLotAndExpirationOnInjectables": true,
            "autoGenerateSuperbillDraft": true
          }
        }'::jsonb
    ),
    item_sha256 = encode(sha256(jsonb_deep_merge(
        config_json,
        '{"encounterSign":{"requireDiagnosisCodeOnSign":true,"requireLotAndExpirationOnInjectables":true,"autoGenerateSuperbillDraft":true}}'::jsonb
    )::text::bytea), 'hex')
WHERE release_tag = '@pfo/tree-dermatology-hybrid@1.0.0'
  AND config_type = 'behavior_policy'
  AND config_key = 'default';

-- 4. Adopt and compile for a target practice + stage
SELECT adopt_practice_blueprint_manifest(
    'abdfaad9-deb5-463d-a9f9-b9ac6e0e1078'::uuid,
    'prod',
    '@pfo/tree-dermatology-hybrid',
    '1.0.0',
    '["@pfo/pack-medical-insurance@1.0.0", "@pfo/pack-aesthetic-injectables@1.0.0"]'::jsonb,
    '{}'::jsonb,
    'system-architect'
);
```

###### Pattern 3 — Creating a Reusable Feature-Pack Mixin (`pack_type = 'mixin'`)
Unlike a full Base Tree (`2,716` items), a **Feature-Pack Mixin** only inserts the specific `(config_type, config_key)` items it overrides or introduces:
```sql
-- 1. Register the Feature-Pack Mixin header (pack_type = 'mixin')
INSERT INTO blueprint_releases (
    release_tag, blueprint_name, version, pack_type, parent_blueprint,
    sha256_checksum, manifest_json, release_notes, published_by
) VALUES (
    '@pfo/pack-glp1-metabolic@1.0.0',
    '@pfo/pack-glp1-metabolic',
    '1.0.0',
    'mixin',
    'OasisBaseline@1.0.0',
    encode(sha256('@pfo/pack-glp1-metabolic@1.0.0'::bytea), 'hex'),
    '{"domain": "metabolic_wellness", "itemCount": 2}'::jsonb,
    'Composable GLP-1 & Metabolic Weight Management feature pack',
    'system-architect'
) ON CONFLICT (release_tag) DO NOTHING;

-- 2. Insert ONLY the partial overlay items governed by this mixin
INSERT INTO blueprint_release_items (release_tag, config_type, config_key, config_json, item_sha256)
VALUES (
    '@pfo/pack-glp1-metabolic@1.0.0',
    'behavior_policy',
    'default',
    '{"clinicalForms": {"requireBaselineWeightAndBmiOnGlp1": true, "requireLabPanelWithin90Days": true}}'::jsonb,
    encode(sha256('{"clinicalForms": {"requireBaselineWeightAndBmiOnGlp1": true, "requireLabPanelWithin90Days": true}}'::bytea), 'hex')
) ON CONFLICT (release_tag, config_type, config_key) DO UPDATE
  SET config_json = EXCLUDED.config_json,
      item_sha256 = EXCLUDED.item_sha256;
```
Once registered in `blueprint_releases` with `pack_type = 'mixin'`, the new mixin automatically appears in the **Feature-Pack Mixins** checklist inside **Admin ➔ Practice Config & Blueprints** (`/ui/cf-editor.html?mode=policy`) so any clinic can subscribe to it with a single click.
