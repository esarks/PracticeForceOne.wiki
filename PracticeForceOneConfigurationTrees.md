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
