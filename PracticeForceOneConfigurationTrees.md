# PracticeForceOne — Configuration Trees, Feature-Pack Mixins & Tree Variants Guide

> **Last Updated:** October 15, 2026 · **Status:** Live across **DEV (`:8080`)**, **INT (`:8090`)**, and **PROD (`practiceforceone.net`)**
> **Navigation:** **Admin → Practice Config & Blueprints** (or **System → Practice Config & Blueprints**, `/ui/cf-editor.html?mode=policy`) and **🌿 Blueprints & Versions** (`/ui/cf.html`)
> **Companion Specification:** [Architecture10132026](Architecture10132026) (§6.4–§6.8) · [PracticeForceOnePracticeConfiguration](PracticeForceOnePracticeConfiguration) · [PracticeForceOneSystemConfigurationGuide](PracticeForceOneSystemConfigurationGuide)

---

## 1. Overview: Why Configuration Trees?

PracticeForceOne drives over **2,716** operational artifacts per clinic — including **2,433 Configurable Forms (`form`)**, **322 declarative clinical scales (`clinical_scale` / `clinical_scale_catalog`)**, **16 streamlined aesthetic blueprints (`aesthetic_blueprint`)**, **clinical smart-fill & textbook help catalogs (`clinical_smart_fill_catalog`)**, **declarative governance policies (`behavior_policy`)**, **JSONLogic lifecycle gates (`lifecycle_rules`)**, **Kanban lane topologies (`kanban_lane`)**, **sidebar menus (`menu`)**, and **practice capabilities (`capability`)**.

Historically, creating a new clinic required either:
- **Flat row-by-row cloning (`copyDefinitionSet`)**, which duplicated thousands of rows per practice and severed the link to upstream platform improvements; or
- **Single-inheritance tree locking**, where a Primary Care clinic could not adopt Aesthetic Injectable forms without switching its entire base tree.

The **4-Layer Versioned Configuration Tree Architecture** solves both problems by combining **Immutable Base Configuration Trees (`pack_type = 'tree'`)**, **Composable Cross-Tree Feature-Pack Mixins (`pack_type = 'mixin'`)**, and **Thin Leaf-Key Practice Deltas (`practice_config_deltas`)** compiled into a **Materialized `< 1 ms` Runtime Cache (`effective_engine_configs`)**.

---

## 2. How the 4-Layer Configuration Tree Works

Every practice and stage (`preprod` or `prod`) has a **Practice Config Manifest** (`practice_config_manifest`) that pins its subscribed Base Tree and ordered Feature-Pack Mixins. Whenever a manifest or practice delta changes, `compile_practice_effective_configs(practice_id, stage)` deterministically folds all four layers using `jsonb_deep_merge`:

$$\text{Effective Config} = \text{Layer 1: Base Tree (\texttt{tree})} \;\oplus\; \text{Layer 2: Feature-Pack Mixins (\texttt{mixin})} \;\oplus\; \text{Layer 3: Thin Practice Deltas} \;\oplus\; \text{Layer 4: Manifest Overrides}$$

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

### Layer-by-Layer Breakdown

| Layer | Database Table(s) | Scope & Mutability | Description & Canonical Releases |
| :--- | :--- | :--- | :--- |
| **Layer 1: Base Configuration Tree** (`pack_type = 'tree'`) | `blueprint_releases` + `blueprint_release_items` | **Immutable**, content-addressed (`sha256_checksum`), semantic-versioned (`2,716` items across `34` `config_type`s). | Defines the complete foundational clinic archetype:<br>• **`OasisBaseline@1.0.0`**: Cash-Pay & Medical Aesthetics (`billsInsurance = false`, 7-page `portal_intake_cf`, 16-lane cash-pay Kanban, POS & Membership checkout, Good Faith Exam & injectable lot governance).<br>• **`@pfo/tree-medical-primary@1.0.0`**: Primary Care & Insurance-Billing (`billsInsurance = true`, EDI 837P/835 claims pipeline, 23-lane medical Kanban, ICD-10 enforcement on sign, automatic superbill draft generation). |
| **Layer 2: Feature-Pack Mixins** (`pack_type = 'mixin'`) | `blueprint_releases` + `blueprint_release_items` (`practice_config_manifest.mixins_json`) | **Immutable**, composable bundles (`2–15` items each) layered in array order. | Cross-tree add-on packs that any practice can subscribe to:<br>• **`@pfo/pack-aesthetic-injectables@1.0.0`** (`3` items): `aesthetic_blueprint/default`, `clinical_smart_fill_catalog/default`, and injectable lot/expiration sign-off policy.<br>• **`@pfo/pack-cashpay-pos@1.0.0`** (`4` items): POS & self-pay checkout forms and cash-pay policies.<br>• **`@pfo/pack-medical-insurance@1.0.0`** (`2` items): `capability/bills_insurance = true` and `behavior_policy` superbill/ICD-10 gates. |
| **Layer 3: Thin Practice Deltas** | `practice_config_deltas` | **Mutable per `(practice_id, stage)`**. Automatically minimized via `trg_minimize_practice_config_delta`. | Stores **only the modified leaf properties** (`delta_op = 'merge' \| 'replace' \| 'delete'`) compared against `resolve_practice_base_plus_mixins(practice_id, stage, config_type, config_key)`. Supports declarative key deletion via `"__delete__": true`. Editing 1 toggle inside `behavior_policy` stores only that 1 property (`~45 bytes`) rather than duplicating the entire file. |
| **Layer 4: Materialized Effective Cache** | `effective_engine_configs` (+ `dynamic_forms_configuration` sync) | **Pre-compiled**, indexed by `(practice_id, stage, config_type, config_key)` with `resolved_from` lineage. | Populated by `compile_practice_effective_configs(practice_id, stage)`. Runtime reads (`EngineConfigStore.getConfigWithFallback`) execute a single indexed lookup in **< 1 ms** with zero runtime merge penalty. |

---

## 3. When to Use a Practice Delta vs. Feature-Pack Mixin vs. New Tree Variant

| Goal | Recommended Mechanism | Why |
| :--- | :--- | :--- |
| **Customize a single clinic** (e.g., change check-in target ready lane, toggle a `behavior_policy` switch, or adjust fields on one clinic's form) | **Layer 3: Thin Practice Delta** (`practice_config_deltas`) | Saved automatically when editing in `CF Editor`. Preserves clean inheritance when the clinic upgrades its Base Tree version. |
| **Package an optional service line across multiple clinics** (e.g., adding GLP-1 Weight Management, IV Hydration, or Aesthetic Injectables to Primary Care clinics) | **Layer 2: Feature-Pack Mixin** (`pack_type = 'mixin'`, e.g., `@pfo/pack-glp1-metabolic@1.0.0`) | Bundles only the 2–15 items for that domain. Any practice on *any* Base Tree can check a box to adopt it. |
| **Define a new clinic archetype** (e.g., Hybrid Medical + Cosmetic Dermatology, Urgent Care, Behavioral Health, or Ambulatory Surgery) | **Layer 1: New Base Tree Variant** (`pack_type = 'tree'`, e.g., `@pfo/tree-dermatology-hybrid@1.0.0`) | Provides a complete, self-contained `2,716`-item starting baseline tailored to that specialty archetype. |

---

## 4. How to Create & Publish Tree Variants (Step-by-Step)

You can create and publish new Base Tree variants (`pack_type = 'tree'`) or Feature-Pack Mixins (`pack_type = 'mixin'`) using the **Admin UI**, the **REST API**, or **SQL Migration Scripts**.

---

### Method A: Creating a Tree Variant in the Admin UI (No-Code Workflow)

1. **Navigate to Practice Config & Blueprints**:
   - Open the left sidebar and click **Admin → Practice Config & Blueprints** (or **System → Practice Config & Blueprints**, `/ui/cf-editor.html?mode=policy`).
2. **Pin Your Starting Parent Tree in `preprod`**:
   - In the top **🌳 Practice Blueprint Tree & Feature-Pack Mixin Subscription** card, select your authoring practice and set **Stage = `preprod` (Staging)**.
   - Choose the closest existing **Base Configuration Tree** (`OasisBaseline@1.0.0` or `@pfo/tree-medical-primary@1.0.0`) and check any **Feature-Pack Mixins** you want pre-folded into your new variant.
   - Click **⚡ Apply & Compile Practice Manifest**.
3. **Customize Policies, Rules, Catalogs & Forms**:
   - **Behavior Policies**: Toggle any of the governance switches across `encounterSign`, `portalIntake`, `checkIn`, `checkout`, and `clinicalForms`, then click **💾 Save Policy & Rules**.
   - **Lifecycle Rules (`JSONLogic`)**: Add or edit declarative rules across `portal_intake_submit`, `checkin_complete`, `encounter_sign`, and `checkout_complete`, and verify them with the **▶ Live Rule Evaluator Sandbox**.
   - **Forms & Clinical Scales**: Use the **🎨 Visual Designer** or **`{ } Raw JSON`** tabs in `CF Editor` to modify forms or scale definitions.
   - **Inspect Minimal Deltas**: Switch to the **`🧩 Blueprint Delta`** tab (`#edDeltaPane`) to review the exact leaf-level JSON patch you authored against the parent tree.
4. **Publish as an Immutable Tree Release (`🌿 Blueprints & Versions`)**:
   - Open `/ui/cf.html` and click **`🌿 Blueprints & Versions`** in the top toolbar (`CFForm.openBlueprintVersionManager()`).
   - Under **Publish New Immutable Release**, enter:
     - **Blueprint / Pack ID**: e.g., `@pfo/tree-dermatology-hybrid`
     - **Semantic Version**: e.g., `1.0.0`
     - **Release Kind**: `tree`
     - **Release Notes**: Description of the variant's clinical & billing profile.
   - Click **🚀 Publish Immutable Release**.
   - The system snapshots all `2,716` compiled items into `blueprint_release_items`, records the Merkle SHA-256 checksum in `blueprint_releases`, and immediately lists `@pfo/tree-dermatology-hybrid@1.0.0` in the **Base Configuration Tree** selector for all practices.

---

### Method B: Creating, Diffing & Adopting Tree Variants via the REST API

1. **Publish a New Tree Variant from a Practice Stage (`action: "publish-release"`)**:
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

2. **Compare Any Two Tree Variants with 3-Way Practice Conflict Detection (`type=blueprint_diff`)**:
   ```bash
   curl "http://127.0.0.1:8080/api/engine-configs?type=blueprint_diff&from=OasisBaseline@1.0.0&to=@pfo/tree-medical-primary@1.0.0&practice=abdfaad9-deb5-463d-a9f9-b9ac6e0e1078&stage=prod"
   ```
   Returns `added`, `removed`, `modified` (with `hasLocalPracticeConflict: true|false` per key), and `unchangedCount`.

3. **Adopt & Compile a Tree Variant + Mixins for a Practice (`action: "adopt-blueprint"`)**:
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

### Method C: Creating a Tree Variant or Feature-Pack Mixin via SQL

#### 1. Snapshot an Existing Practice Stage into a New Tree (`publish_blueprint_release`)
```sql
SELECT publish_blueprint_release(
    '@pfo/tree-urgent-care',                        -- p_blueprint_name
    '1.0.0',                                        -- p_version
    'tree',                                         -- p_pack_type ('tree' or 'mixin')
    '@pfo/tree-medical-primary@1.0.0',              -- p_parent_tag
    'Urgent Care walk-in & occupational medicine base tree',
    'abdfaad9-deb5-463d-a9f9-b9ac6e0e1078'::uuid,   -- p_source_practice_id
    'preprod',                                      -- p_source_stage
    'system-architect'                              -- p_published_by
);
```

#### 2. Clone a Parent Tree & Apply Targeted `jsonb_deep_merge` Overrides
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

#### 3. Create a Reusable Feature-Pack Mixin (`pack_type = 'mixin'`)
```sql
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

---

## 5. Key SQL Helper Functions Reference

| SQL Function | Signature | Purpose |
| :--- | :--- | :--- |
| **`jsonb_deep_merge`** | `(p_base jsonb, p_overlay jsonb) RETURNS jsonb` | Recursively merges two JSONB objects; deletes keys marked `{"__delete__": true}` and replaces arrays atomically. |
| **`jsonb_compute_minimal_delta`** | `(p_base jsonb, p_target jsonb) RETURNS jsonb` | Computes the minimal recursive leaf-key diff between `p_base` and `p_target`, emitting `"__delete__": true` for removed keys and `NULL` when identical. |
| **`resolve_practice_base_plus_mixins`** | `(p_practice_id uuid, p_stage text, p_config_type text, p_config_key text) RETURNS jsonb` | Returns the merged `BaseTree ⊕ Mixins` JSONB for a single key prior to applying local practice deltas. |
| **`upsert_practice_minimal_delta`** | `(p_practice_id uuid, p_stage text, p_config_type text, p_config_key text, p_full_or_partial_json jsonb, p_author text)` | Minimizes a submitted payload against `BaseTree ⊕ Mixins`, stores only the minimal diff in `practice_config_deltas` (or deletes the delta row if identical to base), and recompiles `effective_engine_configs`. |
| **`compile_practice_effective_configs`** | `(p_practice_id uuid, p_stage text) RETURNS integer` | Deterministically compiles `BaseTree ⊕ Mixins ⊕ PracticeDeltas ⊕ ManifestOverrides` into `effective_engine_configs` (`2,716` rows) and syncs modified `form` deltas into `dynamic_forms_configuration`. |
| **`adopt_practice_blueprint_manifest`** | `(p_practice_id uuid, p_stage text, p_base_blueprint text, p_pinned_version text, p_mixins jsonb, p_overrides jsonb, p_updated_by text) RETURNS jsonb` | Upserts `practice_config_manifest` and triggers `compile_practice_effective_configs` atomically. |
| **`publish_blueprint_release`** | `(p_blueprint_name text, p_version text, p_pack_type text, p_parent_tag text, p_notes text, p_source_practice_id uuid, p_source_stage text, p_published_by text) RETURNS text` | Snapshots all effective configs of a practice/stage into a new immutable `blueprint_releases` + `blueprint_release_items` release with SHA-256 verification. |
| **`diff_blueprint_releases`** | `(p_from_tag text, p_to_tag text, p_practice_id uuid, p_stage text) RETURNS jsonb` | Performs a 3-way structural comparison between two releases and flags `hasLocalPracticeConflict` where the practice holds a local delta. |

---

## 6. The Four-Step Release & Three-Tier Promotion Pipeline (`System` Menu)

In the **System** navigation zone, four numbered pipeline menu items (**`1. Sync Git`**, **`2. Compile Locally`**, **`3. Local Deploy (Docker)`**, and **`4. Cloud Deploy`**) link directly to the **Three-Tier Deployment Pipeline CF** (`/ui/cf.html?formType=deploy_pipeline_cf&step=1..4`, backed by `/ui/deploy.html` and live `/api/health` provenance). Together, they govern how **application code**, **compiled Java/script routers**, and **Versioned Configuration Trees (`OasisBaseline` & `@pfo/tree-medical-primary`)** are promoted safely across **DEV (`:8080`) ➔ INT (`:8090`) ➔ PROD (`practiceforceone.net`)**:

```mermaid
flowchart LR
    S1["1. Sync Git\n(git status / commit / push)\nPins exact Git commit SHA"] --> S2["2. Compile Locally\n(check-jac-architecture,\nphase0, compile-router,\ncompile-tests)"]
    S2 --> S3["3. Local Deploy (Docker)\n(pfo-release.ps1 ➔ DEV :8080\n& pfo-int.ps1 stage -CopyDb\n➔ INT :8090)"]
    S3 --> S4["4. Cloud Deploy\n(cloud-deploy.ps1 +\ncopy-db-local-to-cloud.mjs\n➔ PROD practiceforceone.net)"]
```

| Menu Item | Route & Target Anchor | Scope Tag | What It Does & How It Promotes Practice Trees |
| :--- | :--- | :--- | :--- |
| **`1. Sync Git`** | `/ui/cf.html?formType=deploy_pipeline_cf&step=1` (`#step1`) | `GIT` | **Source Control & Provenance Lock**: Displays the live Git commit SHA currently served by `/api/health` (`provenance.gitCommit`) and guides committing/pushing all outstanding code, JSON seed configs, and SQL migrations (`git status`, `git add -A`, `git commit`, `git push`) so every release is cut from a known, immutable Git commit. |
| **`2. Compile Locally`** | `/ui/cf.html?formType=deploy_pipeline_cf&step=2` (`#step2`) | `LOCAL` | **Architecture Guard & Router Compilation**: Runs the four local build gates in `jac2024\app\com\claimsprocessing`:<br>1. `bin\check-jac-architecture.ps1` (enforces architectural boundaries)<br>2. `bin\phase0.ps1` (generates schema/metadata artifacts)<br>3. `bin\compile-router.bat` (compiles the ~9.9k-line Java/script API router, including `EngineConfigStore` and `FormConfigurationsRoutes`)<br>4. `bin\compile-tests.ps1` (compiles verification suites). |
| **`3. Local Deploy (Docker)`** | `/ui/cf.html?formType=deploy_pipeline_cf&step=3` (`#step3`) | `LOCAL` | **Local DEV (`:8080`) & INT (`:8090`) Container Cut**: Executes `bin\pfo-release.ps1` to package the compiled application into the local Docker image, write a release provenance stamp (`provenance.buildNumber`), and serve it on **DEV (`http://127.0.0.1:8080`, `pfo-app`)**. Before promoting to Cloud, staging **INT (`http://127.0.0.1:8090`, `pfo-app-int`)** via `bin\pfo-int.ps1 stage -CopyDb` copies both the container and the PostgreSQL database (`claimsprocessing` ➔ `claimsprocessing_int`), including all `blueprint_releases`, `practice_config_manifest`, `practice_config_deltas`, and `effective_engine_configs` rows for **ReCenter Oasis** and **ReCenter Medical**. |
| **`4. Cloud Deploy`** | `/ui/cf.html?formType=deploy_pipeline_cf&step=4` (`#step4`) | `PRODUCTION` | **Production Cloud Run & Cloud SQL Promotion (`practiceforceone.net`)**: Executed **only after Step 3 and INT (`:8090`) certification pass**. Runs `bin\cloud-deploy.ps1` (or `bin\ci-deploy.ps1`) to build and deploy the production container to Google Cloud Run (`claimsprocessing-api`), paired with `node bin/copy-db-local-to-cloud.mjs --apply` to synchronize all **763 PostgreSQL tables (Schema v138)** — guaranteeing 100% row-for-row parity (`DEV = INT = PROD`) for both the **Oasis Cash Tree** and **Medical Insurance Tree**. |

---

## 7. How `System & User Preferences` (`system_settings_cf` / `settings.html`) Fits In — and What Doesn't

When opening **System → Settings** (`/ui/cf.html?formType=system_settings_cf`, which embeds `/ui/settings.html`), the page contains several distinct controls that have very different relationships to the **Two-Practice Version Tree Architecture**:

### A. What Directly Fits In: `Definition Stage` (`My stage: Production (live)` vs. `Pre-production (preview)`)
- **The Per-User Preview Switch for the 4-Layer Tree**:
  - In the database, every practice (**ReCenter Oasis** and **ReCenter Medical**) maintains **two parallel manifests** in `practice_config_manifest` and **two compiled sets of `2,716` rows** in `effective_engine_configs`:
    1. `stage = 'prod'` (**Production (live)**) — what all clinic staff see by default.
    2. `stage = 'preprod'` (**Pre-production (preview)**) — the sandbox stage where an architect or admin tests a new Base Tree version, toggles a Feature-Pack Mixin, or edits form/policy deltas in `practice_config_deltas`.
  - **How You Use It**:
    1. In **Practice Config & Blueprints** (`/ui/cf-editor.html?mode=policy`), you apply a new tree, mixin, or policy change to **Stage = `preprod`** for **ReCenter Medical** or **ReCenter Oasis**.
    2. In **Settings → Definition Stage**, you change **My stage** from `Production (live)` to `Pre-production (preview)` and click **Save Definition Stage**.
    3. Because `My stage` is a **per-user attribute** (stored on your user profile and in `localStorage['pfo.stage']`), **only your session** switches to reading `(practice_id, 'preprod')` from `effective_engine_configs`. You can click through the live Kanban board, Check-In, Encounter, and Checkout as if the changes were live, while regular clinic staff remain undisturbed on `prod`.
    4. Once verified, you promote `preprod ➔ prod` in Practice Configuration and switch **My stage** back to `Production (live)`.

### B. What Fits as Personal Operational Defaults: `Board Preferences`, `Profile`, & `MFA`
- **`Board Preferences`** (Default Business Date = *Today* vs. *Specific date*, and Default Appointment Horizon = *30 days*): Per-user/browser operational defaults for the Kanban and Dashboard filters (`kanban.html` / `dashboard.html`). They do not alter the practice's configuration tree.
- **`Profile` & `Two-Factor Authentication (MFA)`**: Per-user identity and TOTP authenticator enrollment for the signed-in account (`ptm@esarks.com`).

### C. What Does NOT Fit In (Legacy / Redundant Chrome on `system_settings_cf`)
1. **`Theme & Look and Feel` Card (`Light Clinical`, `Midnight Obsidian`, etc. + `Advanced Branding` button)**:
   - **Why it doesn't belong here**: Per Founder UI governance, the color theme switcher belongs **exclusively at the bottom of the left-hand sidebar menu** (`sidebar.js`), not on interior application surfaces. Furthermore, color themes are purely a client-side CSS skin (`localStorage['pfo_theme']`) and are NOT part of the Oasis Cash Tree or Medical Insurance Tree.
2. **Stacked Double Header (`System & User Preferences` outer CF header + `System & User Preferences CF` navy banner + inner `Settings` header)**:
   - Because `system_settings_cf` wraps `settings.html` inside `PfoSystemStudio`'s iframe, the inner `settings.html` page repeats `Settings [?] SET-001 ... Signed in as ptm@esarks.com` underneath the outer CF page header.

---

## 8. How to Modify ReCenter Medical to Create Specific Kanban Customizations

In PracticeForceOne, the Kanban board for **ReCenter Medical** (`practice_id = 'abdfaad9-deb5-463d-a9f9-b9ac6e0e1078'`, subscribed to `@pfo/tree-medical-primary`) is driven by **five declarative configuration keys** in `effective_engine_configs` (and `dynamic_forms_configuration`). Because all five are scoped per `practice_id × stage`, you can modify ReCenter Medical's Kanban board without touching **ReCenter Oasis**.

### A. The 5 Declarative Layers That Control ReCenter Medical's Kanban

```mermaid
flowchart TD
    Manifest["ReCenter Medical Manifest (practice_config_manifest)\nbase_blueprint = '@pfo/tree-medical-primary'\nmixins = ['@pfo/pack-medical-insurance@1.0.0']"]

    Lanes["1. Lane Topology & Order\nconfig_type = 'workflow'\nkeys: 'lanes', 'primary-visit'\n(23 Medical & RCM Lanes)"]
    Cards["2. Card Face Layout & Chips\nconfig_type = 'kanban_card'\nkeys: 'default', '<lane_key>'\n(Payer, Copay, ICD-10, Prior Auth badges)"]
    Panels["3. Right-Hand Work Drawer Actions\nconfig_type = 'kanban_panel'\nkeys: 'default', '<lane_key>'\n(270/271 Eligibility, Scrub 837P, Post 835)"]
    Blockers["4. Blocker Catalog & Transition Gates\nconfig_type = 'workflow' ('blockers', 'review_gate')\n+ 'behavior_policy' & 'lifecycle_rules'"]
    Templates["5. Role View Templates & Toolbar Defaults\nform_type = 'kanban_cf'\n(Front Desk, Rooming, Provider, RCM Billing views)"]

    Manifest --> Lanes
    Manifest --> Cards
    Manifest --> Panels
    Manifest --> Blockers
    Manifest --> Templates
```

| Kanban Element to Customize | `config_type` & `config_key` | UI Editor Surface | Medical-Specific Examples |
| :--- | :--- | :--- | :--- |
| **1. Lanes, Titles, Subtitles & SLA Timers** | `workflow` / `lanes`<br>`workflow` / `primary-visit` | **System → Kanban Editor** (`/ui/cf.html?formType=kanban_editor_cf` or `/ui/kanban-editor.html`) | Customize descriptions, SLA stale timers (`staleAfterMinutes`), or visibility for Medical-only lanes (`prior_auth_pending`, `insurance_exception`, `ready_for_coding`, `charge_review`, `claim_needs_scrub`, `claim_submitted`, `claim_in_adjudication`, `denial_appeal`, `ar_follow_up`). |
| **2. Card Face Fields & Badges** | `kanban_card` / `default`<br>`kanban_card` / `<lane_key>` (e.g., `charge_review`, `claim_needs_scrub`) | **System → Kanban Editor** (*Card Face* tab) | Show **Primary Payer**, **Eligibility Status (`271 Verified`)**, **Prior Auth #**, **Copay Due**, and **ICD-10 / CPT Summary** on cards in Medical lanes instead of cosmetic package/lot chips. |
| **3. Right-Hand Action Panel (Click-Card Drawer)** | `kanban_panel` / `default`<br>`kanban_panel` / `<lane_key>` (e.g., `ready_for_coding`, `denial_appeal`) | **System → Kanban Editor** (*Work Panel* tab) | Configure the primary CTA buttons that appear in the right-hand drawer when staff click a card in that lane (e.g., *Run 270/271 Eligibility*, *Attach Prior Auth*, *Generate Superbill*, *Scrub & Submit 837P Claim*). |
| **4. Blocker Badges & Automated Lane Routing Rules** | `workflow` / `blockers`<br>`workflow` / `review_gate`<br>`behavior_policy` / `default`<br>`lifecycle_rules` / `default` | **System → Kanban Editor** (*Blockers & Gates*) & **System → Practice Config & Blueprints** (`/ui/cf-editor.html?mode=policy`) | Require ICD-10 diagnosis code before leaving *Treatment / Provider Sign* (`requireDiagnosisCodeOnSign = true`), auto-generate superbill drafts (`autoGenerateSuperbillDraft = true`), or hold cards with `INS-ELIG-01` in *Insurance Exception*. |
| **5. Saved Board Templates (Role Views)** | `form` / `kanban_cf` | **Today → Kanban** (`/ui/kanban.html`) → click **`!`** (*Configure Kanban CF* drawer) | Create role-focused board templates for ReCenter Medical staff (e.g., *RCM & Claims Team View* showing only `ready_for_coding` through `ar_follow_up`, or *Medical Front Desk View* showing `review_registration` through `ready_for_checkout`). |

---

### B. Step-by-Step Workflow: Modifying ReCenter Medical's Kanban Safely

#### Step 1 — Switch Your Session to `Pre-production` (So Live Staff Are Unaffected)
1. Go to **System → Settings** (`/ui/cf.html?formType=system_settings_cf`).
2. Under **Definition Stage**, set **My stage** to **`Pre-production (preview)`** and click **Save Definition Stage**.
3. In the top-right **Practice / Clinic** selector, choose **`ReCenter Medical, Yukon OK`** (confirming the blue **`Medical & Insurance • Tree-Medical`** badge is displayed).

#### Step 2 — Edit Lanes, Card Faces, or Right-Hand Panels in `Kanban Editor`
1. Open **System → Kanban Editor** (`/ui/cf.html?formType=kanban_editor_cf`).
2. Verify the top selectors are set to:
   - **Practice**: `ReCenter Medical, Yukon OK` (`abdfaad9-deb5-463d-a9f9-b9ac6e0e1078`)
   - **Stage**: `Pre-production (preprod)`
3. Make your targeted modifications:
   - **To rename a lane, change its description, or adjust its SLA timer**: Select the lane under `workflow / lanes` (e.g., `charge_review` or `claim_needs_scrub`), edit `title`, `description`, or `staleAfterMinutes`, and click **Save**.
   - **To change what appears on a card in a specific lane**: Select `kanban_card / <lane_key>` (e.g., `kanban_card / ready_for_coding`) and toggle or reorder the card fields/badges.
   - **To change the action buttons in the right-hand drawer for a lane**: Select `kanban_panel / <lane_key>` and add/reorder the workflow action buttons for that lane.
   - **To add or modify a Medical blocker**: Select `workflow / blockers` (or open **System → Practice Config & Blueprints** for `behavior_policy` / `lifecycle_rules`) and define the blocker code, label, and resolution gate.

#### Step 3 — (Optional) Create or Edit Role Templates via the `!` Button on `Kanban CF`
1. Navigate to **Today → Kanban** (`/ui/kanban.html`) with **Clinic: ReCenter Medical, Yukon OK** selected.
2. Click the **`!`** icon right next to **`Kanban CF ? !`** in the top header to open the **Configure Kanban CF** drawer.
3. Under **Templates**, add or customize a Medical role view (for example, **"RCM & Claims Scrubbing"** with visible lanes `["ready_for_coding", "charge_review", "claim_needs_scrub", "ready_to_submit", "claim_submitted", "claim_in_adjudication", "denial_appeal", "ar_follow_up"]`), and click **Save Configuration**.

#### Step 4 — Verify the Minimal Delta & Promote to `Production` (and `@pfo/tree-medical-primary`)
1. When you save in `preprod`, `upsert_practice_minimal_delta` stores **only the changed leaf properties** for ReCenter Medical in `practice_config_deltas` and compiles ReCenter Medical's `preprod` cache in `effective_engine_configs`.
2. Test the live board on `/ui/kanban.html` (while your account is in `Pre-production` stage).
3. Once verified:
   - Click **▶ Promote to Production** in Kanban Editor (or run `adopt_practice_blueprint_manifest` / `compile_practice_effective_configs` for `'prod'`) so all ReCenter Medical staff see the updated Kanban board.
   - If the Kanban improvement should become the new standard for **all** Medical & Insurance clinics on the platform, open **`🌿 Blueprints & Versions`** and publish **`@pfo/tree-medical-primary@1.2.0`** (or a mixin such as **`@pfo/pack-rcm-kanban@1.0.0`**).

---

### C. Direct SQL / API Shortcut for Scripted Kanban Customizations on ReCenter Medical

You can also apply a minimal Kanban delta to **ReCenter Medical** directly via `upsert_practice_minimal_delta` (which automatically minimizes the diff against `@pfo/tree-medical-primary` and recompiles `effective_engine_configs` in `< 10 ms`):

```sql
-- Example: Customize the 'charge_review' right-hand work panel for ReCenter Medical in preprod
SELECT upsert_practice_minimal_delta(
    'abdfaad9-deb5-463d-a9f9-b9ac6e0e1078'::uuid,   -- ReCenter Medical practice_id
    'preprod',                                      -- Stage ('preprod' first, then 'prod')
    'kanban_panel',                                 -- config_type ('workflow', 'kanban_card', 'kanban_panel')
    'charge_review',                                -- config_key (lane key or 'lanes' / 'blockers')
    '{
      "title": "Medical Coding & Superbill Charge Review",
      "primaryActions": [
        {"id": "verify_icd10_cpt", "label": "Verify ICD-10 & CPT Pointers", "style": "primary"},
        {"id": "run_claim_scrubber", "label": "Run 837P Claim Scrubber", "style": "secondary"},
        {"id": "advance_to_scrub", "label": "Approve & Move to Claim Scrub", "targetLane": "claim_needs_scrub"}
      ]
    }'::jsonb,
    'system-architect'
);
```



