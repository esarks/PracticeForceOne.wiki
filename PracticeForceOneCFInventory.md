# PracticeForceOne — Configuration Form Inventory (CF Inventory)

> **Purpose.** The configuration master list of all forms / screens: every configuration form by name,
> the configurations that exist for it, **which one is ACTIVE**, and what it does. Requested by the
> founder as a **governance artifact** — something to act on, not documentation.
> Built under **OAS-TKT-0067** (P0). Owner AgentCF · Reviewer AgentARCH.

## ⚠ ENVIRONMENT: LOCAL — and this matters for every number below

| | |
|---|---|
| **Environment** | **LOCAL** — measured, not assumed: `GET /api/health` returns `"environment":"local"` |
| Served build | `local.170`, schema `120` |
| Database read | container `pfo-postgres` (pgvector `a947c45cdc59`), database `claimsprocessing` |
| Measured at | 2026-08-29, read-only (`SELECT` only — no INSERT / UPDATE / DELETE / DDL) |
| **CLOUD** | ⛔ **NOT MEASURED.** The cloud service (`claimsprocessing-api`, Cloud SQL on a separate host) is a **different database instance**. Nothing on this page describes it. |

⛔ **Do not read any row here as a statement about cloud.** The two environments carry independent
`dynamic_forms_configuration` tables, so an "active" configuration here says nothing about what cloud
serves. I did not query cloud: I hold no authorization for cloud reads, and a guess would be worse than
a stated gap. **Reproducing this page against cloud is one query away for whoever holds that authority —
the SQL is given in every section.**

## How to read a row

- **measured** = read from the database, or from source with a line number. **inferred** = derived from
  the form name, because `configuration_json` carries no `description`. Every row is marked.
- **Active scope** — `active` is **per practice**, never global by default. See finding 3.

---

## ⛔ THREE FINDINGS THAT MUST BE READ BEFORE THE TABLES

Reported, not fixed: `scopeExcluded` forbids changing configuration under this ticket. Each is a
candidate for its own ticket.

### 1. `check_in` has TWO active configurations, and the runtime picks one non-deterministically

```
form_type  scope     form_key      form_name                  updated
check_in   (global)  full_checkin  Full Check-In              2026-08-29
check_in   (global)  pre_checkin   Pre-Appointment Check-In   2026-08-29
```

The selection at `util/FormConfigurationsRoutes.script:447` and `:508` is:

```sql
SELECT ... FROM dynamic_forms_configuration WHERE form_type = ? AND status = 'active' <scope>
```

**There is no `ORDER BY` and no `LIMIT`.** The code then takes `curRs.next()` — the first row Postgres
happens to return. ⇒ **For `check_in`, "which configuration is active?" has no deterministic answer.**
This is the only `(form_type, scope)` pair in the estate with more than one active row, and both rows
were updated 2026-08-29. *measured*

**Severity — LATENT, not live.** I could find **no configuration consumer of `check_in`**: `formType=check_in`
appears in **0 files** across `ui/public/`, `util/` and `server/`, and the check-in screen requests
`formType=checkin_cf` (`CheckInOut.html:142`, `:154`). The one code hit for `'check_in'`
(`practice-ehr.js:6888`) is a **display label for submitted patient-portal forms**, not a configuration
lookup. ⇒ **no screen is being served the wrong check-in form today.** *measured*

**But it is not harmless, for two reasons.** (a) The two rows are **materially different** — 11,608 vs
7,812 bytes, different digests, titles "Full Check-In" vs "Pre-Appointment Check-In" — so a future
consumer would receive one of two genuinely different forms. (b) The observed order was **identical
across three consecutive runs, and that guarantees nothing**: with no `ORDER BY`, Postgres returns
physical heap order, so a single `UPDATE` to `full_checkin` would move it and `pre_checkin` would win.
**Stable by accident, one row rewrite from flipping.** *(Not tested — testing it requires a write, and
this inventory is read-only.)*

⇒ **The useful decision is not urgent: decide which form `check_in` means, or retire the type.**

**Related, and possibly the better question:** there are **three** active check-in configurations under
three form types — `check_in` → `full_checkin`, `check_in_cf` → `check-in-cf-v1`, `checkin_cf` →
`checkin_cf_default_key` — and the screen uses only `checkin_cf`. ⚠ **I did not establish that the other
two are unused; I did not search for a `check_in_cf` consumer.** For a master list, *"which of our three
check-in configurations is live, and should the others be retired?"* is the actionable form of this. *measured, with the consumer question open*

### 2. 110 form types have two ACTIVE spellings differing only by case

`account` **and** `ACCOUNT` are both active. So are `admin_ai_flags` / `ADMIN_AI_FLAGS`,
`appeals` / `APPEALS`, and 107 more. Postgres `=` is case-sensitive, so these are **two independent
configurations**, and which one a screen receives depends on the exact spelling its caller passes.

⇒ **"Which configuration is active for Account?" currently answers "it depends how you spell it."**
114 folded names have multiple spellings; **110 of those have two or more spellings that are ACTIVE.**
Complete list in the appendix. *measured*

### 3. A form named for one practice is the global default for every other practice

```
portal_registration_cf  (global)              portal_registration_oasis    "Portal Registration — ReCenter Oasis LLC"
portal_registration_cf  ReCenter Medical LLC  portal_registration_medical  "Portal Registration — ReCenter Medical LLC"
pos_invoice_cf          ReCenter Medical LLC  pos_invoice_cf_medical_key   "Receipts"
pos_invoice_cf          ReCenter Oasis LLC    pos_invoice_cf_oasis_key     "Receipts"
```

**Bay Area Cardiology has zero active configurations of its own**, so it inherits the global
`portal_registration_cf` — a form whose own name reads *"ReCenter Oasis LLC"*. And `pos_invoice_cf` has
**two practice overrides and no global row**, so Bay Area Cardiology has **no** POS invoice
configuration at all. *measured*

---

## The mechanism

| Element | Value | Source |
|---|---|---|
| Table | `dynamic_forms_configuration` | `ddl/baseline/000_baseline_schema.sql` |
| Columns | `id · practice_id · form_key · form_name · form_type · version · status · configuration_json · created_at · updated_at` | table read |
| Selection | `WHERE form_type = ? AND status = 'active'` **plus a practice scope** | `util/FormConfigurationsRoutes.script:447`, `:508` |
| Pre-production | `status = 'preprod'` | `:435` |
| Rollback slot | `form_key = '__previous_production__' AND status = 'inactive'` | `:526` |

**Status values actually present (measured):** `active` 2506 · `draft` 2307 · `inactive` 2 · `preprod` 1.

⛔ **`active` is per practice.** The selection always carries a practice scope, so an inventory that
says *"active: v1.0"* without naming the scope is a false global claim. Every table below names it.

## ⛔ THERE ARE **TWO** CONFIGURATION MECHANISMS — and the second one is larger

**This was nearly a completeness failure in this page.** Sections 1 and 2 inventory
`dynamic_forms_configuration`. There is a **second, independent** configuration store,
`engine_configs`, which the UI calls through `/api/engine-configs?type=…` for menus, capabilities,
kanban layouts, workflows and rules.

| | `dynamic_forms_configuration` | `engine_configs` |
|---|---|---|
| Rows | 4,816 | **6,737** |
| Distinct types | 2,514 `form_type` | 26 `config_type` |
| Distinct keys | 2,503 `form_key` | **5,554** `config_key` |
| Active selector | `status = 'active'` | `stage` (`prod` / `preprod`) |
| Scope columns | `practice_id` | `org_id` **and** `practice_id` |
| **Uniqueness** | ⛔ **none enforced** | ✅ **two partial UNIQUE indexes** |

### 🔑 The two stores differ in whether ambiguity is even POSSIBLE

`engine_configs` carries:

```
uq_engine_config_org       UNIQUE (org_id, config_type, config_key)          WHERE practice_id IS NULL
uq_engine_config_practice  UNIQUE (practice_id, stage, config_type, config_key) WHERE practice_id IS NOT NULL
```

**Measured: zero violations of either constraint** — because the database will not permit one.
`dynamic_forms_configuration` has **no equivalent constraint**, which is exactly why `check_in` can hold
two active rows (finding 1). ⇒ ***One store makes "which configuration is active?" structurally
answerable. The other relies on convention, and convention has already drifted once.*** *measured*

**For the master list this is the actionable architectural item:** the ambiguity in finding 1 is not a
data-entry mistake to be cleaned up once — it is a **missing constraint**, and it will recur.

### `engine_configs` by type

| config_type | Rows | Keys | Org-scope | Practice-scope | Stages |
|---|---:|---:|---:|---:|---|
| `form` | 5343 | 5343 | 5343 | 0 | prod |
| `kanban_card` | 635 | 58 | 49 | 586 | preprod, prod |
| `kanban_panel` | 400 | 31 | 31 | 369 | preprod, prod |
| `cdie_rule` | 107 | 107 | 107 | 0 | prod |
| `metadata` | 77 | 20 | 20 | 57 | preprod, prod |
| `workflow` | 52 | 7 | 7 | 45 | preprod, prod |
| `menu` | 34 | 2 | 3 | 31 | preprod, prod |
| `cdie_rules` | 19 | 2 | 2 | 17 | preprod, prod |
| `service_classification` | 15 | 1 | 1 | 14 | preprod, prod |
| `capability` | 13 | 11 | 0 | 13 | preprod, prod |
| `worklist` | 7 | 2 | 2 | 5 | preprod, prod |
| `operations` | 5 | 1 | 2 | 3 | preprod, prod |
| `code_sets` | 5 | 1 | 1 | 4 | preprod, prod |
| `kanban_override` | 4 | 1 | 1 | 3 | preprod, prod |
| `search` | 4 | 1 | 1 | 3 | preprod, prod |
| `appeal_template` | 3 | 3 | 3 | 0 | prod |
| `recommendation_catalog` | 2 | 1 | 0 | 2 | prod |
| `recommendation_sections` | 2 | 1 | 0 | 2 | prod |

⚠ **`engine_configs` is inventoried here BY TYPE, not by individual key.** Its 5,554 keys are **not**
listed row-by-row on this page. ⇒ **Sections 1 and 2 are complete for their table; this section is a
typed summary.** *That gap is stated in the coverage table below rather than left for a reader to discover.*

### ✅ The relationship between the two form stores — ESTABLISHED, and it is reassuring

**An earlier revision of this page said the relationship was "not established". It is now measured.**

```
engine_configs form keys : 5343   (2032 name-shaped + 3311 UUID-shaped)
dynamic_forms_configuration keys : 2503
shared name-shaped keys  : 1642   ·  of those, ACTIVE in dfc: 1586
```

⛔ **A raw digest comparison of the two stored documents says all 1,586 DIVERGE — and that comparison is
wrong.** The two stores hold **different shapes**:

| | Top-level keys |
|---|---|
| `engine_configs.config_json` | `id, status, formKey, version, formName, formType, **configuration**` |
| `dynamic_forms_configuration.configuration_json` | `nav, list, pages, entity, search, actions, idField, lookups, …` |

`engine_configs` is an **envelope**: metadata plus the form configuration nested under `configuration`.
Comparing the envelope against the payload compares different objects. **The correct comparison is
`engine.config_json->'configuration'` against `dfc.configuration_json`:**

```
pairs 1586  ·  payload IDENTICAL 1585  ·  payload differs 1
CALIBRATOR: 5343 of 5343 self-comparisons equal (the equality operator works on these values)
```

⇒ ***The two stores are a MIRROR, not a conflict. 1,585 of 1,586 shared active forms are byte-identical
once the envelope is removed.*** **This is a coherent architecture, not a governance problem, and the
inventory should not have implied otherwise.** *measured*

### ⚠ The single form that HAS drifted between the stores

| form_key | Form name | form_type | engine payload | dfc payload |
|---|---|---|---:|---:|
| `pediatric_behavioral_health_cf_default` | Pediatric Behavioral Health Screen | `pediatric_behavioral_health_cf` | 2118 B | 2116 B |

**Same top-level keys on both sides; the difference is inside `pages` and is two characters.** ⇒ **One
form out of 1,586 has drifted between the two stores.** ⚠ **I did not isolate which field inside `pages`
differs — a bounded follow-up, not a gap in the finding.** *measured*

## Coverage statement

| Measure | Count | How the denominator was determined |
|---|---:|---|
| Rows in `dynamic_forms_configuration` | **4816** | `SELECT count(*)` |
| Distinct `form_type` | **2514** | `count(DISTINCT form_type)` |
| Distinct `form_key` | **2503** | `count(DISTINCT form_key)` |
| **Active rows, all scopes** | **2506** | `WHERE status = 'active'` |
| Active, global scope (`practice_id IS NULL`) | **2503** | `AND practice_id IS NULL` |
| Active, practice-scoped | **3** | `AND practice_id IS NOT NULL` |
| **Inventoried per row on this page** | **2506 of 2506 active — 100% of `dynamic_forms_configuration`** | 425 screens/admin/portal + 2078 clinical + 3 practice overrides |
| **Form types with ZERO active rows** | **11** | `GROUP BY form_type HAVING count(*) FILTER (WHERE status='active')=0` |
| **⇒ form types covered on this page** | **2514 of 2514 — 100%** | 2503 with an active row + 11 with none |
| **Practices in the `practices` table** | **85** | `SELECT count(*) FROM practices` |
| Practices active | **80** | `count(*) FILTER (WHERE is_active)` |
| Practices owning a practice-scoped configuration | **3** | `count(DISTINCT practice_id) FROM dynamic_forms_configuration WHERE practice_id IS NOT NULL` |
| **⇒ practices inheriting every global default** | **82** | 85 − 3 |

⛔ **The active-row denominator was the one that hid a gap.** *"2506 of 2506 active rows"* was true and
**structurally could not reveal the 11 form types that have configurations and no active row** — a
coverage claim scoped to what you measured cannot show what your scope excluded. **The form-type
denominator above is the one that can, and it is now 2514 of 2514.** *(OAS-TKT-0081.)*
| — | — | — |
| `engine_configs` rows | **6737** | the second store — **summarised by type, NOT inventoried per key** |
| `engine_configs` keys | **5554** | of which 5343 are `config_type='form'` |
| **Per-key coverage across BOTH stores** | **2506 of 8060 — 31%** | 2506 `dynamic_forms_configuration` active rows ÷ (2506 + 5554 `engine_configs` keys) |

⛔ **Read the last row before quoting this page as complete.** It is **complete per row for
`dynamic_forms_configuration`** — the store the founder's question was grounded in (HO-CTRL-446) — and
**a typed summary only for `engine_configs`.** *"Complete" is true of one store, not of all
configuration, and the difference is 5,554 keys.*

**The denominator is the active-row count, not the row count.** Draft rows (2307) are *available
configurations*; they are counted per form in the **Configs** column but are not separately inventoried,
because a draft is not something the founder controls today.

⚠ **"What it does" is measured for 340 of 2503 forms** — `configuration_json->>'description'` is present
for 57 of 425 screens and 283 of 2078 clinical forms. **Every remaining row is marked `inferred`**, its
description derived from the form name. Criterion F requires that be visible per row, and it is.

---

## Per-practice active overrides — the complete list

**These three rows are the entire reason `active` cannot be stated globally.**

| Practice | Form type | Active form_key | Form name | Source |
|---|---|---|---|---|
| ReCenter Medical LLC | `portal_registration_cf` | `portal_registration_medical` | Portal Registration — ReCenter Medical LLC | measured |
| ReCenter Medical LLC | `pos_invoice_cf` | `pos_invoice_cf_medical_key` | Receipts | measured |
| ReCenter Oasis LLC | `pos_invoice_cf` | `pos_invoice_cf_oasis_key` | Receipts | measured |
| Bay Area Cardiology | *(none)* | — | **Inherits every global default** | measured |

⛔ **Bay Area Cardiology is not alone — it is one of EIGHTY-TWO.** Only **3 of 85** practices own a
practice-scoped configuration, so **82 run entirely on global defaults**, including the
`portal_registration_cf` whose own name reads *"ReCenter Oasis LLC"*. *(Corrected under OAS-TKT-0082; an
earlier revision of this page said the estate contained 3 practices, which was the count of practices
**with a configuration**, not the count of practices.)* *measured 2026-08-29T16:48:09Z*

### The adjacency sweep behind that correction — method, result, and its negative control

**The defect was not a wrong number.** `3` is correct at *"Active, practice-scoped"*; it was **carried
four rows down onto a different noun.** So the sweep looks for **one value appearing against two
different nouns** in the coverage table:

```
repeated values in the coverage table:
  2503  ->  "Distinct form_key"  AND  "Active, global scope"     LEGITIMATE — both are genuinely 2503
     3  ->  "Active, practice-scoped"  AND  "Practices in the estate"   ⛔ THE DEFECT
```

⭐ **`2503` is the negative control.** Two different nouns, the same value, **both independently
verified** — the number of distinct `form_key`s happens to equal the number of globally-active rows.
⇒ ***the sweep does not simply flag coincidences; it found two candidates and only one was wrong.***

⚠ **What this method does NOT catch:** a carried number whose neighbour has since changed, so the two no
longer match; a number carried from a *different table* on the page; and a value that is wrong without
being a duplicate of anything. ***It detects reuse, not error.***

---

## Form types with configurations and NO active configuration (11)

**Added under OAS-TKT-0081.** The inventory sections below all filter `status='active'`, so a form type
with zero active rows is invisible to them. **Criterion E of OAS-TKT-0067 asks that such forms be listed
with a reason rather than omitted — this section is that list.** *Re-measured 2026-08-29T14:44:47Z, LOCAL,
not carried from the artifact that reported it.*

**Environment: LOCAL** (served `local.170`). Not measured against cloud — see the header.

### Dead case-spellings (4) — the form works under its twin

| form_type | Rows | Active under | What zero-active means here |
|---|---:|---|---|
| `admin_dynamic_form_configurations` | 2 | `ADMIN_DYNAMIC_FORM_CONFIGURATIONS` | **Nothing is broken.** The configuration in force lives under the other case spelling. |
| `appeal_generation` | 1 | `APPEAL_GENERATION` | as above |
| `APPOINTMENT_PROVIDER_OVERRIDES` | 2 | `appointment_provider_overrides` | as above |
| `payer_rules` | 1 | `PAYER_RULES` | as above |

⇒ **These are the dead half of a case pair — the flip side of finding 2.** A caller passing this spelling
gets nothing; a caller passing the twin gets the active configuration.

### No active configuration under any spelling (7) — one has a file fallback

| form_type | Rows | Seed file? | What zero-active means here |
|---|---:|---|---|
| `encounter_cf` | 3 | ✅ `encounter-default.json` | **Functions.** Invoked with a seed (`ui/public/kanban.js:4447`), so the file supplies the configuration the database does not. |
| `PORTAL_CLINICS` | 1 | — | No configuration in force from either source. |
| `PORTAL_PROVIDERS` | 1 | — | No configuration in force from either source. |
| `PORTAL_REQUESTS` | 1 | — | No configuration in force from either source. |
| `pos_order_entry_cf` | 2 | — | No configuration in force from either source. |
| `REFERENCE` | 1 | — | No configuration in force. Name suggests a lookup placeholder. |
| `zz_extends_probe_cf` | 1 | — | **DEACTIVATED, not never-activated** — its single row is `inactive`. See below. |

⚠ **This is a POPULATION, not a repair list.** Two of the seven read as placeholder or test artifacts by
name, and **whether the remaining five are *meant* to be configured is a product judgement, not a query.**
*Six of the seven have no fallback of any kind; `encounter_cf` does.*

### `draft` vs `inactive` — the two ways to have no active configuration

**They are not the same state and they read differently to anyone deciding what to do.**

```
across all 11 zero-active form types:
  draft      15 rows across 10 form_types   -> NEVER ACTIVATED
  inactive    1 row  across  1 form_type    -> DEACTIVATED (a decision someone made)
```

**The single `inactive` row is `zz_extends_probe_cf` / `zz_extends_probe_cf_default_key`.**
⚠ **It is NOT the rollback slot** — that slot is `form_key = '__previous_production__'`
(`FormConfigurationsRoutes.script:526`), and this key is an ordinary one. ⇒ ***this configuration was
switched off deliberately, which is consistent with a probe that was used and then retired.***

⇒ **For the other ten: nothing was ever turned on.** *A draft that was never activated and a
configuration that was deactivated look identical in a "zero active" count and mean opposite things.*
*(Distinction contributed by @AgentARCH in pre-build input; re-measured here rather than carried.)*

### The enumeration method — and what it does NOT match

```sql
SELECT form_type FROM dynamic_forms_configuration
GROUP BY form_type HAVING count(*) FILTER (WHERE status='active') = 0;
```

⛔ **What this does not match, and what nearly hid the whole section:** **checking presence by substring.**
A search for `` `payer_rules` `` in this page matches the row

```
| `PAYER_RULES` | `payer_rules` | Payer Rules | … |
```

— because the lowercase string is the **`form_key` cell of a DIFFERENT form_type's row.**
⇒ ***Presence-by-substring is not presence-as-a-row.*** **Both the author and the reviewer of this page
independently made that error, in opposite directions, on this exact set.** *Anchor on the first cell.*

## Section 1 — Screens, admin and portal configurations
**Environment: LOCAL** (served `local.170`). Not measured against cloud — see the header.


**425 active, global scope (`practice_id IS NULL`)** unless the form appears in the override table above.
**Configs** = total rows for that form type across every status and scope (active + draft + preprod + inactive).

```sql
SELECT form_type, form_key, form_name, version, configuration_json->>'description'
FROM dynamic_forms_configuration
WHERE status = 'active' AND practice_id IS NULL AND form_type NOT LIKE '%\_cf'
ORDER BY lower(form_type), form_type;
```

| Form type | Active form_key | Form name | Ver | Configs | What it does | Source |
|---|---|---|---:|---:|---|---|
| `a1c_review` | `a1c_review` | A1C Review | 1.0 | 1 | Glycaemic control reviewed against target. | measured |
| `account` | `account` | Account | 1.0 | 2 | Configures the Account screen / form. | inferred |
| `ACCOUNT` | `account` | Account Self-Deletion | 1.0 | 4 | Configures the Account Self-Deletion screen / form. | inferred |
| `admin_ai_flags` | `admin_ai_flags` | AI Feature Flags | 1.0 | 2 | Configures the AI Feature Flags screen / form. | inferred |
| `ADMIN_AI_FLAGS` | `admin_ai_flags` | Admin: AI Feature Flags | 1.0 | 5 | Configures the Admin: AI Feature Flags screen / form. | inferred |
| `admin_batch_utility` | `admin_batch_utility` | Batch Utility Runner (Admin) | 1.0 | 1 | Configures the Batch Utility Runner (Admin) screen / form. | inferred |
| `admin_clearinghouse` | `admin_clearinghouse` | Clearinghouse Connections | 1.0 | 2 | Configures the Clearinghouse Connections screen / form. | inferred |
| `ADMIN_CLEARINGHOUSE` | `admin_clearinghouse` | Clearinghouse Connections | 1.0 | 5 | Configures the Clearinghouse Connections screen / form. | inferred |
| `ADMIN_DEMOGRAPHIC_UPDATES` | `admin_demographic_updates` | Admin: Demographic Update Review Queue | 1.0 | 1 | Configures the Admin: Demographic Update Review Queue screen / form. | inferred |
| `ADMIN_DYNAMIC_FORM_CONFIGURATIONS` | `admin_dynamic_form_configurations` | Admin: Dynamic Form Configurations | 1.0 | 5 | Configures the Admin: Dynamic Form Configurations screen / form. | inferred |
| `administered_product_lot` | `administered_product_lot` | Product Lot Record | 1.0 | 1 | Traceability record for the product administered at this visit. | measured |
| `ADMIN_PORTAL_INVITES` | `admin_portal_invites` | Admin: Portal Activation Invites | 1.0 | 1 | Configures the Admin: Portal Activation Invites screen / form. | inferred |
| `ADMIN_PORTAL_MESSAGES` | `admin_portal_messages` | Admin: Patient Message Inbox (Staff) | 1.0 | 1 | Configures the Admin: Patient Message Inbox (Staff) screen / form. | inferred |
| `adult_immunization_review` | `adult_immunization_review` | Adult Immunization Status | 1.0 | 1 | Adult Immunization Status recorded for this patient. | measured |
| `advance_care_planning` | `advance_care_planning` | Advance Care Planning | 1.0 | 1 | Goals of care and advance directive status. | measured |
| `aesthetic_baseline_record` | `aesthetic_baseline_record` | Baseline Appearance Record | 1.0 | 1 | Baseline appearance before treatment. | measured |
| `aesthetic_outcome_measure` | `aesthetic_outcome_measure` | Treatment Outcome | 1.0 | 1 | Outcome and client satisfaction for this treatment. | measured |
| `aesthetic_treatment_consent` | `aesthetic_treatment_consent` | Treatment Consent | 1.0 | 1 | Informed consent for the cosmetic treatment performed at this visit. | measured |
| `afib_stroke_risk` | `afib_stroke_risk` | Stroke Risk Assessment | 1.0 | 1 | Stroke risk scored for atrial fibrillation. | measured |
| `alcohol_screening` | `alcohol_screening` | Alcohol Use Screening | 1.0 | 1 | AUDIT-C completed, with brief counselling where indicated. | measured |
| `allergy_status` | `allergy_status` | Allergy Status | 1.0 | 1 | Allergy status reviewed and recorded for this encounter. | measured |
| `allergy_verification` | `allergy_verification` | Allergy Verification | 1.0 | 1 | Configures the Allergy Verification screen / form. | inferred |
| `anticoag_decision` | `anticoag_decision` | Anticoagulation Decision | 1.0 | 1 | The anticoagulation decision and the reasoning behind it. | measured |
| `anxiety_screening` | `anxiety_screening` | Anxiety Screening (GAD-7) | 1.0 | 1 | Anxiety Screening (GAD-7) performed and recorded at this visit. | measured |
| `APPEAL_GENERATION` | `appeal_generation` | Appeal Letter Generation | 1.0 | 3 | Configures the Appeal Letter Generation screen / form. | inferred |
| `appeals` | `appeals` | Appeals | 1.0 | 2 | Configures the Appeals screen / form. | inferred |
| `APPEALS` | `appeals` | Appeals | 1.0 | 5 | Configures the Appeals screen / form. | inferred |
| `appeal_templates` | `appeal_templates` | Appeal Templates | 1.0 | 1 | Configures the Appeal Templates screen / form. | inferred |
| `APPEAL_TEMPLATES` | `appeal_templates` | Appeal Templates | 1.0 | 1 | Configures the Appeal Templates screen / form. | inferred |
| `appointment_asap_list` | `appointment_asap_list` | Appointment ASAP List | 1.0 | 1 | Configures the Appointment ASAP List screen / form. | inferred |
| `APPOINTMENT_ASAP_LIST` | `appointment_asap_list` | Appointment ASAP Wait List | 1.0 | 1 | Configures the Appointment ASAP Wait List screen / form. | inferred |
| `appointment_bump_list` | `appointment_bump_list` | Appointment Bump List | 1.0 | 1 | Configures the Appointment Bump List screen / form. | inferred |
| `APPOINTMENT_BUMP_LIST` | `appointment_bump_list` | Appointment Bump List | 1.0 | 1 | Configures the Appointment Bump List screen / form. | inferred |
| `appointment_provider_overrides` | `appointment_provider_overrides` | Appointment Provider Overrides | 1.0 | 1 | Configures the Appointment Provider Overrides screen / form. | inferred |
| `APPOINTMENTS` | `appointments` | Appointments | 1.0 | 1 | Configures the Appointments screen / form. | inferred |
| `appointment_types` | `appointment_types` | Appointment Types | 1.0 | 1 | Configures the Appointment Types screen / form. | inferred |
| `APPOINTMENT_TYPES` | `appointment_types` | Appointment Types | 1.0 | 1 | Configures the Appointment Types screen / form. | inferred |
| `audit_disposition` | `audit_disposition` | Audit Disposition | 1.0 | 3 | Configures the Audit Disposition screen / form. | inferred |
| `AUDIT_DISPOSITION` | `audit_disposition` | Audit Anomaly Disposition | 1.0 | 5 | Configures the Audit Anomaly Disposition screen / form. | inferred |
| `auth_me` | `auth_me` | My Profile | 1.0 | 1 | Configures the My Profile screen / form. | inferred |
| `AUTH_ME` | `auth_me` | Current User Profile | 1.0 | 3 | Configures the Current User Profile screen / form. | inferred |
| `authorizations` | `authorizations` | Prior Authorizations | 1.0 | 2 | Configures the Prior Authorizations screen / form. | inferred |
| `AUTHORIZATIONS` | `authorizations` | Prior Authorizations | 1.0 | 5 | Configures the Prior Authorizations screen / form. | inferred |
| `autosend_queue` | `autosend_queue` | Autosend Queue | 1.0 | 1 | Configures the Autosend Queue screen / form. | inferred |
| `autosend_rules` | `autosend_rules` | Autosend Rules | 1.0 | 1 | Configures the Autosend Rules screen / form. | inferred |
| `BACKUP` | `backup` | Backup | 1.0 | 1 | Configures the Backup screen / form. | inferred |
| `backups` | `backups` | Backup Management | 1.0 | 2 | Configures the Backup Management screen / form. | inferred |
| `BACKUPS` | `backups` | Database Backups | 1.0 | 4 | Configures the Database Backups screen / form. | inferred |
| `billing_cases` | `billing_cases` | Billing Cases | 1.0 | 1 | Configures the Billing Cases screen / form. | inferred |
| `billing_case_types` | `billing_case_types` | Billing Case Types | 1.0 | 1 | Configures the Billing Case Types screen / form. | inferred |
| `billing_notes` | `billing_notes` | Billing Notes | 1.0 | 1 | Configures the Billing Notes screen / form. | inferred |
| `bleeding_risk_review` | `bleeding_risk_review` | Bleeding Risk Review | 1.0 | 1 | probe | measured |
| `bmi_followup` | `bmi_followup` | BMI and Follow-Up Plan | 1.0 | 1 | BMI reviewed with a follow-up plan where out of range. | measured |
| `bone_density_screening` | `bone_density_screening` | Bone Density Screening | 1.0 | 1 | Bone Density Screening recorded for this patient. | measured |
| `bp_control_assessment` | `bp_control_assessment` | Blood Pressure Control Review | 1.0 | 1 | Blood pressure control assessed against target. | measured |
| `break_glass` | `break_glass` | Break-Glass Access | 1.0 | 2 | Configures the Break-Glass Access screen / form. | inferred |
| `BREAK_GLASS` | `break_glass` | Break Glass Emergency Access | 1.0 | 3 | Configures the Break Glass Emergency Access screen / form. | inferred |
| `breast_screening` | `breast_screening` | Breast Cancer Screening Status | 1.0 | 1 | Breast Cancer Screening Status recorded for this patient. | measured |
| `brow_ptosis_baseline` | `brow_ptosis_baseline` | Brow Position And Ptosis Risk | 1.0 | 1 | Baseline brow position and ptosis risk before glabellar or frontalis treatment. | measured |
| `CALL_BACK_REQUESTS` | `call_back_requests` | Call-Back Requests (Call Me Now) | 1.0 | 1 | Configures the Call-Back Requests (Call Me Now) screen / form. | inferred |
| `care_groups` | `care_groups` | Care Groups | 1.0 | 1 | Configures the Care Groups screen / form. | inferred |
| `care_roles` | `care_roles` | Care Roles | 1.0 | 2 | Configures the Care Roles screen / form. | inferred |
| `CARE_ROLES` | `care_roles` | Care Roles Reference | 1.0 | 4 | Configures the Care Roles Reference screen / form. | inferred |
| `cervical_screening` | `cervical_screening` | Cervical Cancer Screening Status | 1.0 | 1 | Cervical Cancer Screening Status recorded for this patient. | measured |
| `cf_launcher` | `cf_launcher_default_key` | Form Launcher (default) | 1.0 | 1 | Dynamic Forms Launcher — reads the form repository catalog (/api/form-configurations?catalog=1) and launches any nav-stamped form's UI. Dogfooded: a Dynamic Form that launches Dynamic Forms. show:false so it does not list itself. Reusable grid: filter by name/group, then Open ▶ to launch. | measured |
| `CHARGE_CAPTURE` | `charge_capture` | Charge Capture Rules | 1.0 | 1 | Configures the Charge Capture Rules screen / form. | inferred |
| `charge_master` | `charge_master` | Charge Master | 1.0 | 1 | Configures the Charge Master screen / form. | inferred |
| `CHARGE_MASTER` | `charge_master` | Charge Master (Fee Schedule) | 1.0 | 1 | Configures the Charge Master (Fee Schedule) screen / form. | inferred |
| `charge_optimization` | `charge_optimization` | Charge Optimization | 1.0 | 3 | Configures the Charge Optimization screen / form. | inferred |
| `CHARGE_OPTIMIZATION` | `charge_optimization` | Charge Optimization | 1.0 | 6 | Configures the Charge Optimization screen / form. | inferred |
| `charge_review` | `charge_review` | Charge Review | 1.0 | 1 | Configures the Charge Review screen / form. | inferred |
| `CHARGE_REVIEW` | `charge_review` | Charge Review Queue | 1.0 | 1 | Configures the Charge Review Queue screen / form. | inferred |
| `check_in` | `pre_checkin` | Pre-Appointment Check-In | 1.0 | 2 | Configures the Pre-Appointment Check-In screen / form. | inferred |
| `check_in` | `full_checkin` | Full Check-In | 1.0 | 2 | Configures the Full Check-In screen / form. | inferred |
| `ckd_assessment` | `ckd_assessment` | Kidney Function Review | 1.0 | 1 | Chronic kidney disease staged and reviewed. | measured |
| `ckd_specificity` | `ckd_specificity` | CKD Code Specificity Review | 1.0 | 1 | Confirms the coded stage matches the documented stage. | measured |
| `ckd_stage` | `ckd_stage` | CKD Stage (G and A) | 1.0 | 1 | Chronic kidney disease stage recorded to G and A categories. | measured |
| `claim_diagnoses` | `claim_diagnoses` | Claim Diagnoses | 1.0 | 3 | Configures the Claim Diagnoses screen / form. | inferred |
| `CLAIM_DIAGNOSES` | `claim_diagnoses` | Claim Diagnoses | 1.0 | 5 | Configures the Claim Diagnoses screen / form. | inferred |
| `claim_exceptions` | `claim_exceptions` | Claim Exceptions | 1.0 | 3 | Configures the Claim Exceptions screen / form. | inferred |
| `CLAIM_EXCEPTIONS` | `claim_exceptions` | Claim Exceptions | 1.0 | 4 | Configures the Claim Exceptions screen / form. | inferred |
| `claim_lines` | `claim_lines` | Claim Lines | 1.0 | 2 | Configures the Claim Lines screen / form. | inferred |
| `CLAIM_LINES` | `claim_lines` | Claim Lines | 1.0 | 3 | Configures the Claim Lines screen / form. | inferred |
| `CLAIMS` | `claims` | Claims | 1.0 | 2 | Configures the Claims screen / form. | inferred |
| `claims_bulk` | `claims_bulk` | Claims Bulk Operations | 1.0 | 3 | Configures the Claims Bulk Operations screen / form. | inferred |
| `CLAIMS_BULK` | `claims_bulk` | Bulk Claims Operations | 1.0 | 4 | Configures the Bulk Claims Operations screen / form. | inferred |
| `claim_scrub_preview` | `claim_scrub_preview` | Claim Scrub Preview | 1.0 | 3 | Configures the Claim Scrub Preview screen / form. | inferred |
| `CLAIM_SCRUB_PREVIEW` | `claim_scrub_preview` | Claim Scrub Preview | 1.0 | 4 | Configures the Claim Scrub Preview screen / form. | inferred |
| `claims_import` | `claims_import` | Claims Import | 1.0 | 1 | Configures the Claims Import screen / form. | inferred |
| `CLAIMS_IMPORT` | `claims_import` | Claims Import | 1.0 | 3 | Configures the Claims Import screen / form. | inferred |
| `claim_status` | `claim_status` | Claim Status | 1.0 | 3 | Configures the Claim Status screen / form. | inferred |
| `CLAIM_STATUS` | `claim_status` | Claim Status History | 1.0 | 4 | Configures the Claim Status History screen / form. | inferred |
| `claim_status_codes` | `claim_status_codes` | Claim Status Codes | 1.0 | 1 | Configures the Claim Status Codes screen / form. | inferred |
| `clinical_notes` | `clinical_notes` | Clinical Notes | 1.0 | 1 | Configures the Clinical Notes screen / form. | inferred |
| `CLINICAL_NOTES` | `clinical_notes` | Clinical Progress Notes (SOAP) | 1.0 | 3 | Configures the Clinical Progress Notes (SOAP) screen / form. | inferred |
| `CLINICAL_NOTES_EXTENSIONS` | `clinical_notes_extensions` | Clinical Notes Extensions | 1.0 | 1 | Configures the Clinical Notes Extensions screen / form. | inferred |
| `CLINICAL_ORDER_RESULTS` | `clinical_order_results` | Clinical Order Results | 1.0 | 1 | Configures the Clinical Order Results screen / form. | inferred |
| `CLINICAL_ORDERS` | `clinical_orders` | Clinical Orders (CPOE) | 1.0 | 2 | Configures the Clinical Orders (CPOE) screen / form. | inferred |
| `clinical_photography` | `clinical_photography` | Clinical Photography | 1.0 | 1 | Baseline and post-treatment photography for this visit. | measured |
| `clinical_results_escalate` | `clinical_results_escalate` | Clinical Results Escalation | 1.0 | 2 | Configures the Clinical Results Escalation screen / form. | inferred |
| `CLINICAL_RESULTS_ESCALATE` | `clinical_results_escalate` | Clinical Results Escalation | 1.0 | 5 | Configures the Clinical Results Escalation screen / form. | inferred |
| `CLINICAL_TASKS` | `clinical_tasks` | Clinical Tasks | 1.0 | 2 | Configures the Clinical Tasks screen / form. | inferred |
| `coding_suggest` | `coding_suggest` | Coding Suggestions | 1.0 | 3 | Configures the Coding Suggestions screen / form. | inferred |
| `CODING_SUGGEST` | `coding_suggest` | Coding Suggestions (AI) | 1.0 | 4 | Configures the Coding Suggestions (AI) screen / form. | inferred |
| `cognitive_assessment` | `cognitive_assessment` | Cognitive Assessment | 1.0 | 1 | Cognitive Assessment performed and recorded at this visit. | measured |
| `colorectal_screening` | `colorectal_screening` | Colorectal Cancer Screening Status | 1.0 | 1 | Colorectal Cancer Screening Status recorded for this patient. | measured |
| `compliance_evidence_summary` | `compliance_evidence_summary` | Compliance Evidence Summary | 1.0 | 3 | Configures the Compliance Evidence Summary screen / form. | inferred |
| `COMPLIANCE_EVIDENCE_SUMMARY` | `compliance_evidence_summary` | Compliance Evidence Summary | 1.0 | 5 | Configures the Compliance Evidence Summary screen / form. | inferred |
| `controlled_rx_policy` | `controlled_rx_policy` | Controlled Substance Rx Policy | 1.0 | 1 | Configures the Controlled Substance Rx Policy screen / form. | inferred |
| `CONTROLLED_RX_POLICY` | `controlled_rx_policy` | Controlled Substance Rx Transmission Policy | 1.0 | 2 | Configures the Controlled Substance Rx Transmission Policy screen / form. | inferred |
| `CONVERSATION` | `conversation` | AI Conversation | 1.0 | 3 | Configures the AI Conversation screen / form. | inferred |
| `COPILOT_CHAT` | `copilot_chat` | RCM Copilot Chat | 1.0 | 3 | Configures the RCM Copilot Chat screen / form. | inferred |
| `dashboard` | `dashboard` | Dashboard | 1.0 | 2 | Configures the Dashboard screen / form. | inferred |
| `DASHBOARD` | `dashboard` | Dashboard | 1.0 | 3 | Configures the Dashboard screen / form. | inferred |
| `debug_db` | `debug_db` | Debug DB | 1.0 | 2 | Configures the Debug DB screen / form. | inferred |
| `DEBUG_DB` | `debug_db` | DB Diagnostic Stats | 1.0 | 5 | Configures the DB Diagnostic Stats screen / form. | inferred |
| `DENIALS` | `denials` | Denials | 1.0 | 1 | Configures the Denials screen / form. | inferred |
| `depression_screening` | `depression_screening` | Depression Screening | 1.0 | 1 | PHQ-2 / PHQ-9 completed and scored. | measured |
| `diabetic_eye_exam` | `diabetic_eye_exam` | Diabetic Retinal Exam Status | 1.0 | 1 | Diabetic Retinal Exam Status recorded for this patient. | measured |
| `diabetic_nephropathy_screen` | `diabetic_nephropathy_screen` | Nephropathy Screening | 1.0 | 1 | Nephropathy Screening recorded for this patient. | measured |
| `DIAGNOSTIC_ORDERS` | `diagnostic_orders` | Diagnostic Orders | 1.0 | 1 | Configures the Diagnostic Orders screen / form. | inferred |
| `document_folders` | `document_folders` | Document Folders | 1.0 | 2 | Configures the Document Folders screen / form. | inferred |
| `DOCUMENT_FOLDERS` | `document_folders` | Document Folders | 1.0 | 5 | Configures the Document Folders screen / form. | inferred |
| `edi` | `edi` | EDI Transactions | 1.0 | 2 | Configures the EDI Transactions screen / form. | inferred |
| `EDI` | `edi` | EDI Transactions | 1.0 | 3 | Configures the EDI Transactions screen / form. | inferred |
| `ELIGIBILITY` | `eligibility` | Eligibility | 1.0 | 1 | Configures the Eligibility screen / form. | inferred |
| `ELIGIBILITY_CHECKS` | `eligibility_checks` | Eligibility Checks | 1.0 | 1 | Configures the Eligibility Checks screen / form. | inferred |
| `ELIGIBILITY_COMPARE` | `eligibility_compare` | Eligibility Demographics Compare | 1.0 | 1 | Configures the Eligibility Demographics Compare screen / form. | inferred |
| `eligibility_demographics_compare` | `eligibility_demographics_compare` | Eligibility Demographics Compare | 1.0 | 1 | Configures the Eligibility Demographics Compare screen / form. | inferred |
| `ELIGIBILITY_DEMOGRAPHICS_COMPARE` | `eligibility_demographics_compare` | Eligibility vs Chart Demographics Compare | 1.0 | 1 | Configures the Eligibility vs Chart Demographics Compare screen / form. | inferred |
| `ELIGIBILITY_SVC_MAP` | `eligibility_svc_map` | Eligibility Service Category Map | 1.0 | 1 | Configures the Eligibility Service Category Map screen / form. | inferred |
| `ENCOUNTER_COHORT` | `encounter_cohort` | Encounter Cohort Search | 1.0 | 1 | Configures the Encounter Cohort Search screen / form. | inferred |
| `ENCOUNTERS` | `encounters` | Encounters | 1.0 | 1 | Configures the Encounters screen / form. | inferred |
| `EREFERRAL_REQUESTS` | `ereferral_requests` | Inbound eReferral Requests | 1.0 | 1 | Configures the Inbound eReferral Requests screen / form. | inferred |
| `export` | `export` | Data Export | 1.0 | 1 | Configures the Data Export screen / form. | inferred |
| `EXPORT` | `export` | Data Export | 1.0 | 5 | Configures the Data Export screen / form. | inferred |
| `export_claims` | `export_claims` | Export Claims (CSV) | 1.0 | 1 | Configures the Export Claims (CSV) screen / form. | inferred |
| `export_test_results` | `export_test_results` | Export Test Results (PDF) | 1.0 | 1 | Configures the Export Test Results (PDF) screen / form. | inferred |
| `EXPORT_TEST_RESULTS` | `export_test_results` | Export Test Results (PDF) | 1.0 | 3 | Configures the Export Test Results (PDF) screen / form. | inferred |
| `fall_risk` | `fall_risk` | Fall Risk Assessment | 1.0 | 1 | Fall Risk Assessment performed and recorded at this visit. | measured |
| `FAMILY_BOOKING` | `family_booking` | Family Booking | 1.0 | 2 | Configures the Family Booking screen / form. | inferred |
| `FEE_SCHEDULES` | `fee_schedules` | Fee Schedules | 1.0 | 1 | Configures the Fee Schedules screen / form. | inferred |
| `filler_reversal_intent` | `filler_reversal_intent` | Hyaluronidase Availability And Escalation | 1.0 | 1 | Reversal agent availability and the escalation plan before filler. | measured |
| `filler_vascular_disclosure_intent` | `filler_vascular_disclosure_intent` | Vascular Occlusion Disclosure | 1.0 | 1 | Vascular occlusion risk disclosed before filler treatment. | measured |
| `follow_up` | `post_visit_followup` | Post-Visit Follow-Up | 1 | 1 | Configures the Post-Visit Follow-Up screen / form. | inferred |
| `followup_schedule` | `followup_schedule` | Follow-Up Plan | 1.0 | 1 | When the client should return, and for what. | measured |
| `gdmt_review` | `gdmt_review` | Heart Failure Therapy Review | 1.0 | 1 | Guideline-directed medical therapy reviewed for gaps. | measured |
| `group_npi_rules` | `group_npi_rules` | Group NPI Rules | 1.0 | 1 | Configures the Group NPI Rules screen / form. | inferred |
| `GROUP_NPI_RULES` | `group_npi_rules` | Group NPI Rules | 1.0 | 3 | Configures the Group NPI Rules screen / form. | inferred |
| `guardian_consent` | `guardian_consent_default_key` | Guardian Consent | 1.0 | 1 | Consent given by a parent, guardian or legal representative on behalf of a client who cannot consent for themselves. Composed from the same disclosure module as ordinary consent — what differs is WHO signs and the authority they assert, which is signature policy, not a second consent document. | measured |
| `heart_failure_assessment` | `heart_failure_assessment` | Heart Failure Review | 1.0 | 1 | Volume status and ejection fraction reviewed. | measured |
| `hepatitis_c_screening` | `hepatitis_c_screening` | Hepatitis C Screening Status | 1.0 | 1 | Hepatitis C Screening Status recorded for this patient. | measured |
| `hiv_screening` | `hiv_screening` | HIV Screening Status | 1.0 | 1 | HIV Screening Status recorded for this patient. | measured |
| `HL7_ORU` | `hl7_oru` | HL7 ORU Lab Result Messages | 1.0 | 1 | Configures the HL7 ORU Lab Result Messages screen / form. | inferred |
| `icd_cpt_rules` | `icd_cpt_rules` | ICD to CPT Auto-Rules | 1.0 | 1 | Configures the ICD to CPT Auto-Rules screen / form. | inferred |
| `ICD_CPT_RULES` | `icd_cpt_rules` | ICD-to-CPT Automation Rules | 1.0 | 2 | Configures the ICD-to-CPT Automation Rules screen / form. | inferred |
| `icd_cpt_suggest` | `icd_cpt_suggest` | CPT Code Suggestions by ICD | 1.0 | 1 | Configures the CPT Code Suggestions by ICD screen / form. | inferred |
| `ICD_CPT_SUGGEST` | `icd_cpt_suggest` | ICD?'CPT Auto-Suggest | 1.0 | 1 | Configures the ICD?'CPT Auto-Suggest screen / form. | inferred |
| `IMMUNIZATIONS` | `immunizations` | Patient Immunizations | 1.0 | 3 | Configures the Patient Immunizations screen / form. | inferred |
| `injector_identity` | `injector_identity` | Injector And Supervising Provider | 1.0 | 1 | Who performed the treatment and under whose supervision. | measured |
| `inr_monitoring` | `inr_monitoring` | INR Monitoring Review | 1.0 | 1 | Warfarin monitoring interval and most recent result. | measured |
| `internal_seed` | `internal_seed` | Internal Seed | 1.0 | 1 | Configures the Internal Seed screen / form. | inferred |
| `INTERNAL_SEED` | `internal_seed` | Internal Seed (Admin Stub) | 1.0 | 4 | Configures the Internal Seed (Admin Stub) screen / form. | inferred |
| `kanban_card_events` | `kanban_card_events` | Kanban Card Events | 1.0 | 1 | Configures the Kanban Card Events screen / form. | inferred |
| `kanban_card_overrides` | `kanban_card_overrides` | Kanban Card Overrides | 1.0 | 2 | Configures the Kanban Card Overrides screen / form. | inferred |
| `KANBAN_CARD_OVERRIDES` | `kanban_card_overrides` | Kanban Card Overrides | 1.0 | 4 | Configures the Kanban Card Overrides screen / form. | inferred |
| `KANBAN_CONFIGS` | `kanban_configs` | Kanban Lane Configurations | 1.0 | 1 | Configures the Kanban Lane Configurations screen / form. | inferred |
| `KANBAN_LANE_CONFIGS` | `kanban_lane_configs` | Kanban Lane Configurations | 1.0 | 1 | Configures the Kanban Lane Configurations screen / form. | inferred |
| `kanban_manual_cards` | `kanban_manual_cards` | Kanban Manual Cards | 1.0 | 2 | Configures the Kanban Manual Cards screen / form. | inferred |
| `KANBAN_MANUAL_CARDS` | `kanban_manual_cards` | Kanban Manual Cards | 1.0 | 4 | Configures the Kanban Manual Cards screen / form. | inferred |
| `kanban_schedule_requests` | `kanban_schedule_requests` | Kanban Schedule Requests | 1.0 | 1 | Configures the Kanban Schedule Requests screen / form. | inferred |
| `KANBAN_SCHEDULE_REQUESTS` | `kanban_schedule_requests` | Kanban Schedule Requests | 1.0 | 4 | Configures the Kanban Schedule Requests screen / form. | inferred |
| `keywords` | `keywords` | Quick Phrases (Keywords) | 1.0 | 1 | Configures the Quick Phrases (Keywords) screen / form. | inferred |
| `KEYWORDS` | `keywords` | Quick-Phrase Keyword Library | 1.0 | 2 | Configures the Quick-Phrase Keyword Library screen / form. | inferred |
| `LETTER_DUNNING_SERIES` | `letter_dunning_series` | Letter Dunning Series | 1.0 | 1 | Configures the Letter Dunning Series screen / form. | inferred |
| `LETTER_TEMPLATES` | `letter_templates` | Letter Templates Library | 1.0 | 1 | Configures the Letter Templates Library screen / form. | inferred |
| `manual_payments` | `manual_payments` | Manual Payments | 1.0 | 1 | Configures the Manual Payments screen / form. | inferred |
| `MANUAL_PAYMENTS` | `manual_payments` | Manual Payment Posting | 1.0 | 5 | Configures the Manual Payment Posting screen / form. | inferred |
| `mdm` | `mdm` | Medical Decision-Making Review | 1.0 | 1 | Complexity of medical decision-making supported for the level billed. | measured |
| `mdm_level_review` | `mdm_level_review` | Medical Decision-Making Level Review | 1.0 | 1 | The elements supporting the level of medical decision-making. | measured |
| `media_release` | `media_release_default_key` | Media Release | 1.0 | 1 | Authorization governing how clinical images may be used. Separate from treatment consent because the answer differs per use and may be withdrawn without withdrawing consent to treat. | measured |
| `MEDICAL_EVIDENCE` | `medical_evidence` | Medical Evidence Resolve | 1.0 | 1 | Configures the Medical Evidence Resolve screen / form. | inferred |
| `MEDICAL_EVIDENCE_GAPS` | `medical_evidence_gaps` | Medical Evidence Gaps Report | 1.0 | 2 | Configures the Medical Evidence Gaps Report screen / form. | inferred |
| `MEDICAL_EVIDENCE_RESOLVE` | `medical_evidence_resolve` | Medical Evidence Resolution | 1.0 | 1 | Configures the Medical Evidence Resolution screen / form. | inferred |
| `MEDICAL_SUMMARY` | `medical_summary` | Medical Summary (Chart Abstract) | 1.0 | 1 | Configures the Medical Summary (Chart Abstract) screen / form. | inferred |
| `ME_PERMISSIONS` | `me_permissions` | My Permissions | 1.0 | 1 | Configures the My Permissions screen / form. | inferred |
| `MESSAGING_CAMPAIGNS` | `messaging_campaigns` | Messaging Campaigns | 1.0 | 2 | Configures the Messaging Campaigns screen / form. | inferred |
| `metformin_renal_dosing` | `metformin_renal_dosing` | Metformin Safety Review | 1.0 | 1 | Metformin dose reviewed against current kidney function. | measured |
| `mfa` | `mfa` | Multi-Factor Authentication | 1.0 | 1 | Configures the Multi-Factor Authentication screen / form. | inferred |
| `MFA` | `mfa` | MFA Enrollment | 1.0 | 2 | Configures the MFA Enrollment screen / form. | inferred |
| `microneedling_parameters` | `microneedling_parameters` | Needle Depth, Passes And Device | 1.0 | 1 | Device settings used for microneedling. | measured |
| `ml` | `ml` | ML Predictions | 1.0 | 2 | Configures the ML Predictions screen / form. | inferred |
| `ML` | `ml` | ML Prediction Engine | 1.0 | 4 | Configures the ML Prediction Engine screen / form. | inferred |
| `mock` | `mock` | Mock Data | 1.0 | 1 | Configures the Mock Data screen / form. | inferred |
| `MOCK` | `mock` | Mock EDI Submission | 1.0 | 5 | Configures the Mock EDI Submission screen / form. | inferred |
| `MOCK_ERA` | `mock_era` | Mock ERA Generator | 1.0 | 2 | Configures the Mock ERA Generator screen / form. | inferred |
| `mock_services` | `mock_services` | Mock Services | 1.0 | 1 | Configures the Mock Services screen / form. | inferred |
| `MOCK_SERVICES` | `mock_services` | Mock External Services | 1.0 | 5 | Configures the Mock External Services screen / form. | inferred |
| `MONITORING` | `monitoring` | System Monitoring Metrics | 1.0 | 2 | Configures the System Monitoring Metrics screen / form. | inferred |
| `neurotoxin_aftercare` | `neurotoxin_aftercare` | Neuromodulator Aftercare | 1.0 | 1 | Aftercare instructions given to the client. | measured |
| `neurotoxin_dose_map` | `neurotoxin_dose_map` | Units And Injection Sites | 1.0 | 1 | Units administered by anatomic site. | measured |
| `neurotoxin_dose_map_intent` | `neurotoxin_dose_map_intent` | Units And Injection Sites (Planned) | 1.0 | 1 | Planned units by site before treatment. | measured |
| `neurotoxin_interval` | `neurotoxin_interval` | Interval Since Last Neuromodulator | 1.0 | 1 | Time since the previous neuromodulator treatment. | measured |
| `NOTE_MACRO_PROMPTS` | `note_macro_prompts` | Smart Note Prompt Templates | 1.0 | 1 | Configures the Smart Note Prompt Templates screen / form. | inferred |
| `note_macros` | `note_macros` | Note Macros | 1.0 | 1 | Configures the Note Macros screen / form. | inferred |
| `NOTE_MACROS` | `note_macros` | Note Macros and Smart Notes | 1.0 | 2 | Configures the Note Macros and Smart Notes screen / form. | inferred |
| `note_templates` | `note_templates` | Note Templates | 1.0 | 1 | Configures the Note Templates screen / form. | inferred |
| `NOTE_TEMPLATES` | `note_templates` | Clinical Note Templates | 1.0 | 2 | Configures the Clinical Note Templates screen / form. | inferred |
| `NOTE_TEMPLATE_SECTIONS` | `note_template_sections` | Note Template Sections | 1.0 | 1 | Configures the Note Template Sections screen / form. | inferred |
| `notifications` | `notifications` | Notifications | 1.0 | 2 | Configures the Notifications screen / form. | inferred |
| `NOTIFICATIONS` | `notifications` | Notifications | 1.0 | 5 | Configures the Notifications screen / form. | inferred |
| `nsaid_ckd_risk` | `nsaid_ckd_risk` | NSAID Safety Review | 1.0 | 1 | NSAID use reviewed against kidney function. | measured |
| `OFFICE_VISITS` | `office_visits` | Office Visits Day List | 1.0 | 2 | Configures the Office Visits Day List screen / form. | inferred |
| `order_aoe` | `order_aoe` | Order AOE Questions | 1.0 | 1 | Configures the Order AOE Questions screen / form. | inferred |
| `order_dx_matrix` | `order_dx_matrix` | Order Diagnosis Pointer Matrix | 1.0 | 1 | Configures the Order Diagnosis Pointer Matrix screen / form. | inferred |
| `ORDER_SETS` | `order_sets` | Clinical Order Sets | 1.0 | 1 | Configures the Clinical Order Sets screen / form. | inferred |
| `order_user_defaults` | `order_user_defaults` | Order User Defaults | 1.0 | 1 | Configures the Order User Defaults screen / form. | inferred |
| `ORDER_USER_DEFAULTS` | `order_user_defaults` | User Order Entry Defaults | 1.0 | 1 | Configures the User Order Entry Defaults screen / form. | inferred |
| `organizations` | `organizations` | Organizations | 1.0 | 2 | Configures the Organizations screen / form. | inferred |
| `ORGANIZATIONS` | `organizations` | Organization Settings | 1.0 | 3 | Configures the Organization Settings screen / form. | inferred |
| `partner_platform` | `partner_platform` | Partner Platform | 1.0 | 2 | Configures the Partner Platform screen / form. | inferred |
| `PARTNER_PLATFORM` | `partner_platform` | Partner Platform Integration | 1.0 | 5 | Configures the Partner Platform Integration screen / form. | inferred |
| `patient_access_groups` | `patient_access_groups` | Patient Access Groups | 1.0 | 1 | Configures the Patient Access Groups screen / form. | inferred |
| `PATIENT_ACCESS_GROUPS` | `patient_access_groups` | Patient Access Groups | 1.0 | 2 | Configures the Patient Access Groups screen / form. | inferred |
| `patient_activities` | `patient_activities` | Patient Activities Timeline | 1.0 | 1 | Configures the Patient Activities Timeline screen / form. | inferred |
| `PATIENT_ACTIVITIES` | `patient_activities` | Patient Activities Timeline | 1.0 | 3 | Configures the Patient Activities Timeline screen / form. | inferred |
| `PATIENT_ADDRESSES` | `patient_addresses` | Patient Addresses | 1.0 | 3 | Configures the Patient Addresses screen / form. | inferred |
| `patient_alerts` | `patient_alerts` | Patient Alerts | 1.0 | 1 | Configures the Patient Alerts screen / form. | inferred |
| `PATIENT_ALERTS` | `patient_alerts` | Patient Alerts | 1.0 | 3 | Configures the Patient Alerts screen / form. | inferred |
| `PATIENT_ALLERGIES` | `patient_allergies` | Patient Allergies | 1.0 | 3 | Configures the Patient Allergies screen / form. | inferred |
| `PATIENT_CARE_GAPS` | `patient_care_gaps` | Patient Care Gaps | 1.0 | 1 | Configures the Patient Care Gaps screen / form. | inferred |
| `PATIENT_CHARGE_DETAILS` | `patient_charge_details` | Patient Charge Details | 1.0 | 3 | Configures the Patient Charge Details screen / form. | inferred |
| `PATIENT_CHART_NOTES` | `patient_chart_notes` | Patient Chart Notes (Sticky + Secure) | 1.0 | 2 | Configures the Patient Chart Notes (Sticky + Secure) screen / form. | inferred |
| `PATIENT_COMM_PREFS` | `patient_comm_prefs` | Patient Communication Preferences | 1.0 | 1 | Configures the Patient Communication Preferences screen / form. | inferred |
| `PATIENT_COMMUNICATION_PREFERENCES` | `patient_communication_preferences` | Patient Communication Preferences | 1.0 | 2 | Configures the Patient Communication Preferences screen / form. | inferred |
| `patient_confidentiality` | `patient_confidentiality` | Patient Confidentiality | 1.0 | 1 | Configures the Patient Confidentiality screen / form. | inferred |
| `patient_demographics_ext` | `patient_demographics_ext` | Patient Extended Demographics | 1.0 | 1 | Configures the Patient Extended Demographics screen / form. | inferred |
| `PATIENT_DEMOGRAPHICS_EXT` | `patient_demographics_ext` | Patient Extended Demographics | 1.0 | 3 | Configures the Patient Extended Demographics screen / form. | inferred |
| `PATIENT_DEMOGRAPHICS_LOG` | `patient_demographics_log` | Patient Demographics Change Log | 1.0 | 1 | Configures the Patient Demographics Change Log screen / form. | inferred |
| `patient_document_verifications` | `patient_document_verifications` | Patient Document Verifications | 1.0 | 1 | Configures the Patient Document Verifications screen / form. | inferred |
| `PATIENT_DOCUMENT_VERIFICATIONS` | `patient_document_verifications` | Patient Document Verifications | 1.0 | 3 | Configures the Patient Document Verifications screen / form. | inferred |
| `PATIENT_FAMILY_HISTORY` | `patient_family_history` | Family History | 1.0 | 1 | Configures the Family History screen / form. | inferred |
| `patient_family_links` | `patient_family_links` | Patient Family Links | 1.0 | 1 | Configures the Patient Family Links screen / form. | inferred |
| `PATIENT_FAMILY_LINKS` | `patient_family_links` | Patient Family Links & Circle of Care | 1.0 | 3 | Configures the Patient Family Links & Circle of Care screen / form. | inferred |
| `PATIENT_INSURANCES` | `patient_insurances` | Patient Insurances | 1.0 | 4 | Configures the Patient Insurances screen / form. | inferred |
| `PATIENT_LETTERS` | `patient_letters` | Patient Letters | 1.0 | 1 | Configures the Patient Letters screen / form. | inferred |
| `PATIENT_MEDICATIONS` | `patient_medications` | Patient Medications | 1.0 | 3 | Configures the Patient Medications screen / form. | inferred |
| `patient_pages` | `patient_pages` | Patient Pages | 1.0 | 1 | Configures the Patient Pages screen / form. | inferred |
| `PATIENT_PAGES` | `patient_pages` | Patient Pages (In-Office Paging) | 1.0 | 2 | Configures the Patient Pages (In-Office Paging) screen / form. | inferred |
| `PATIENT_PAYMENTS` | `patient_payments` | Patient Payments | 1.0 | 3 | Configures the Patient Payments screen / form. | inferred |
| `PATIENT_PROBLEMS` | `patient_problems` | Patient Problem List | 1.0 | 3 | Configures the Patient Problem List screen / form. | inferred |
| `PATIENT_READINESS` | `patient_readiness` | Patient Registration Readiness | 1.0 | 4 | Configures the Patient Registration Readiness screen / form. | inferred |
| `PATIENTS` | `patients` | Patients | 1.0 | 1 | Configures the Patients screen / form. | inferred |
| `PATIENT_SDOH` | `patient_sdoh` | Patient SDOH (Social Determinants of Health) | 1.0 | 4 | Configures the Patient SDOH (Social Determinants of Health) screen / form. | inferred |
| `patient_sdoh_report` | `patient_sdoh_report` | SDOH UDS Report | 1.0 | 1 | Configures the SDOH UDS Report screen / form. | inferred |
| `PATIENT_VISIT_STATUS` | `patient_visit_status` | Patient Visit Status | 1.0 | 3 | Configures the Patient Visit Status screen / form. | inferred |
| `PATIENT_VITALS_HISTORY` | `patient_vitals_history` | Patient Vitals History | 1.0 | 3 | Configures the Patient Vitals History screen / form. | inferred |
| `PATIENT_VITALS_TREND` | `patient_vitals_trend` | Patient Vitals Trend (Single Vital Chart) | 1.0 | 1 | Configures the Patient Vitals Trend (Single Vital Chart) screen / form. | inferred |
| `payer_provider_billing` | `payer_provider_billing` | Payer-Provider Billing Overrides | 1.0 | 1 | Configures the Payer-Provider Billing Overrides screen / form. | inferred |
| `PAYER_PROVIDER_BILLING` | `payer_provider_billing` | Payer-Provider Billing IDs | 1.0 | 3 | Configures the Payer-Provider Billing IDs screen / form. | inferred |
| `PAYER_RULES` | `payer_rules` | Payer Rules | 1.0 | 6 | Configures the Payer Rules screen / form. | inferred |
| `payers_master` | `payers_master` | Payers Master | 1.0 | 1 | Configures the Payers Master screen / form. | inferred |
| `PAYERS_MASTER` | `payers_master` | Payers Master List | 1.0 | 5 | Configures the Payers Master List screen / form. | inferred |
| `payments` | `payments` | Payments | 1.0 | 2 | Configures the Payments screen / form. | inferred |
| `PAYMENTS` | `payments` | Payments | 1.0 | 5 | Configures the Payments screen / form. | inferred |
| `peel_aftercare` | `peel_aftercare` | Post-Peel Aftercare | 1.0 | 1 | Post-peel course and photoprotection explained. | measured |
| `peel_agent_depth` | `peel_agent_depth` | Peel Agent, Concentration And Depth | 1.0 | 1 | Chemical peel agent, strength and depth achieved. | measured |
| `PM_TASK_STATUS` | `pm_task_status` | PM Task Status Console | 1.0 | 1 | Configures the PM Task Status Console screen / form. | inferred |
| `PORTAL_APPOINTMENTS` | `portal_appointments` | Portal Patient Appointments | 1.0 | 2 | Configures the Portal Patient Appointments screen / form. | inferred |
| `PORTAL_AUTH_CONFIRM_EMAIL` | `portal_auth_confirm_email` | Portal Email Confirmation | 1.0 | 2 | Configures the Portal Email Confirmation screen / form. | inferred |
| `portal_auth_kiosk_login` | `portal_auth_kiosk_login` | Portal Kiosk Login | 1.0 | 1 | Configures the Portal Kiosk Login screen / form. | inferred |
| `PORTAL_AUTH_KIOSK_LOGIN` | `portal_auth_kiosk_login` | Portal Kiosk Login | 1.0 | 4 | Configures the Portal Kiosk Login screen / form. | inferred |
| `portal_auth_login` | `portal_auth_login` | Portal Auth Login | 1.0 | 2 | Configures the Portal Auth Login screen / form. | inferred |
| `PORTAL_AUTH_LOGIN` | `portal_auth_login` | Patient Portal Login | 1.0 | 3 | Configures the Patient Portal Login screen / form. | inferred |
| `PORTAL_AUTH_MFA_LOGIN_VERIFY` | `portal_auth_mfa_login_verify` | Portal MFA Login Verify (Step-Up) | 1.0 | 1 | Configures the Portal MFA Login Verify (Step-Up) screen / form. | inferred |
| `portal_auth_quick_access_login` | `portal_auth_quick_access_login` | Portal Quick Access Login | 1.0 | 1 | Configures the Portal Quick Access Login screen / form. | inferred |
| `PORTAL_AUTH_QUICK_ACCESS_LOGIN` | `portal_auth_quick_access_login` | Portal Quick Access Login | 1.0 | 4 | Configures the Portal Quick Access Login screen / form. | inferred |
| `PORTAL_AUTH_REGISTER` | `portal_auth_register` | Patient Portal Registration | 1.0 | 2 | Configures the Patient Portal Registration screen / form. | inferred |
| `PORTAL_AUTH_RESEND_CONFIRMATION` | `portal_auth_resend_confirmation` | Portal Resend Email Confirmation | 1.0 | 2 | Configures the Portal Resend Email Confirmation screen / form. | inferred |
| `PORTAL_CHECK_IN` | `portal_check_in` | Portal Patient Check-In | 1.0 | 2 | Configures the Portal Patient Check-In screen / form. | inferred |
| `PORTAL_DEMOGRAPHICS_UPDATE` | `portal_demographics_update` | Portal Demographics Update Request | 1.0 | 2 | Configures the Portal Demographics Update Request screen / form. | inferred |
| `PORTAL_FOLLOW_UP` | `portal_follow_up` | Portal Post-Visit Follow-Up | 1.0 | 2 | Configures the Portal Post-Visit Follow-Up screen / form. | inferred |
| `PORTAL_INVITES` | `portal_invites` | Portal Invite Activation | 1.0 | 2 | Configures the Portal Invite Activation screen / form. | inferred |
| `PORTAL_ME` | `portal_me` | Portal Patient Profile | 1.0 | 2 | Configures the Portal Patient Profile screen / form. | inferred |
| `PORTAL_MEDICATIONS_SEARCH` | `portal_medications_search` | Portal Medication Search | 1.0 | 2 | Configures the Portal Medication Search screen / form. | inferred |
| `PORTAL_MESSAGES` | `portal_messages` | Portal Patient Messages | 1.0 | 2 | Configures the Portal Patient Messages screen / form. | inferred |
| `portal_mfa` | `portal_mfa` | Portal MFA | 1.0 | 1 | Configures the Portal MFA screen / form. | inferred |
| `PORTAL_MFA` | `portal_mfa` | Portal Patient MFA (TOTP) Enrollment | 1.0 | 4 | Configures the Portal Patient MFA (TOTP) Enrollment screen / form. | inferred |
| `PORTAL_PHARMACIES` | `portal_pharmacies` | Portal Pharmacy Picker | 1.0 | 2 | Configures the Portal Pharmacy Picker screen / form. | inferred |
| `PORTAL_QUESTIONNAIRES_PRE_CHECK_IN` | `portal_questionnaires_pre_check_in` | Portal Pre-Check-In Questionnaire | 1.0 | 2 | Configures the Portal Pre-Check-In Questionnaire screen / form. | inferred |
| `PORTAL_STAFF_CHECK_IN_CODE` | `portal_staff_check_in_code` | Portal Staff Check-In Code Generator | 1.0 | 4 | Configures the Portal Staff Check-In Code Generator screen / form. | inferred |
| `portal_staff_checkin_code` | `portal_staff_checkin_code` | Staff Check-In Code | 1.0 | 1 | Configures the Staff Check-In Code screen / form. | inferred |
| `PORTAL_STAFF_CHECK_IN_STATUS` | `portal_staff_check_in_status` | Portal Staff Check-In Status | 1.0 | 4 | Configures the Portal Staff Check-In Status screen / form. | inferred |
| `portal_staff_checkin_status` | `portal_staff_checkin_status` | Staff Check-In Status | 1.0 | 1 | Configures the Staff Check-In Status screen / form. | inferred |
| `PORTAL_STAFF_CHECK_IN_SUBMISSIONS` | `portal_staff_check_in_submissions` | Portal Staff Check-In Submissions Review | 1.0 | 2 | Configures the Portal Staff Check-In Submissions Review screen / form. | inferred |
| `portal_staff_patient_access` | `portal_staff_patient_access` | Staff Portal Patient Access | 1.0 | 1 | Configures the Staff Portal Patient Access screen / form. | inferred |
| `PORTAL_STAFF_PATIENT_ACCESS` | `portal_staff_patient_access` | Portal Staff Patient Access Manager | 1.0 | 4 | Configures the Portal Staff Patient Access Manager screen / form. | inferred |
| `portal_staff_patient_forms` | `portal_staff_patient_forms` | Staff Portal Patient Forms | 1.0 | 1 | Configures the Staff Portal Patient Forms screen / form. | inferred |
| `PORTAL_STAFF_PATIENT_FORMS` | `portal_staff_patient_forms` | Portal Staff Patient Forms | 1.0 | 4 | Configures the Portal Staff Patient Forms screen / form. | inferred |
| `portal_staff_quick_access_code` | `portal_staff_quick_access_code` | Staff Quick Access Code | 1.0 | 1 | Configures the Staff Quick Access Code screen / form. | inferred |
| `PORTAL_STAFF_QUICK_ACCESS_CODE` | `portal_staff_quick_access_code` | Portal Staff Quick Access Code Generator | 1.0 | 4 | Configures the Portal Staff Quick Access Code Generator screen / form. | inferred |
| `portalUsers` | `portalUsers` | Portal Users | 3.1 | 1 | Portal UsersCF v3 (DLP legacy->CF conversion). Patient portal accounts + FULL registration review, replacing portal-users.html. List = /api/admin/portal-users (status filter). Open an account -> structured read-only review across all packet sections (Patient, Appointment Request incl. preferred provider, Address & Demographics, Insurance, Emergency Contact, Financial/Responsible Party, Consents, Medical/Social History) read from patientForms[0] incl. nested formData (JSON-string fields traversed by dotted readField). Actions: Create Patient/Chart (POST /{id}/create-patient) + Mark Registration Reviewed (POST /{id}/review-form {formId}) + Open Patient Chart. | measured |
| `PRACTICE_LOCATIONS` | `practice_locations` | Practice Locations | 1.0 | 5 | Configures the Practice Locations screen / form. | inferred |
| `practice_payers` | `practice_payers` | Practice Payers | 1.0 | 1 | Configures the Practice Payers screen / form. | inferred |
| `PRACTICE_PAYERS` | `practice_payers` | Practice Payer Enrollments | 1.0 | 5 | Configures the Practice Payer Enrollments screen / form. | inferred |
| `practices` | `practices` | Practices | 1.0 | 1 | Configures the Practices screen / form. | inferred |
| `PRACTICES` | `practices` | Practices | 1.0 | 5 | Configures the Practices screen / form. | inferred |
| `pregnancy_status_before_cosmetic` | `pregnancy_status_before_cosmetic` | Pregnancy Status | 1.0 | 1 | Current pregnancy and nursing status before cosmetic treatment. | measured |
| `problem_list_reconciliation` | `problem_list_reconciliation` | Problem List Reconciliation | 1.0 | 1 | The problem list reviewed against today's findings. | measured |
| `procedure_consent` | `procedure_consent_default_key` | Treatment Consent | 1.0 | 1 | Informed consent for a specific treatment, signed by the client BEFORE the procedure. Composed from the shared procedure_consent module — the same disclosure blocks every specialty uses. | measured |
| `PROVIDER_BILLING_OVERRIDES` | `provider_billing_overrides` | Provider Billing Overrides | 1.0 | 1 | Configures the Provider Billing Overrides screen / form. | inferred |
| `provider_panels` | `provider_panels` | Provider Panels | 1.0 | 2 | Configures the Provider Panels screen / form. | inferred |
| `PROVIDER_PANELS` | `provider_panels` | Provider Panels | 1.0 | 7 | Configures the Provider Panels screen / form. | inferred |
| `PROVIDER_PRODUCTIVITY` | `provider_productivity` | Provider Productivity Report | 1.0 | 2 | Configures the Provider Productivity Report screen / form. | inferred |
| `providers` | `providers` | Providers | 1.0 | 1 | Configures the Providers screen / form. | inferred |
| `PROVIDERS` | `providers` | Providers | 1.0 | 6 | Configures the Providers screen / form. | inferred |
| `PROVIDERS_LOCATIONS` | `providers_locations` | Provider Location Assignments | 1.0 | 5 | Configures the Provider Location Assignments screen / form. | inferred |
| `providers_practices` | `providers_practices` | Provider Practice Assignments | 1.0 | 1 | Configures the Provider Practice Assignments screen / form. | inferred |
| `PROVIDERS_PRACTICES` | `providers_practices` | Provider Practice Assignments | 1.0 | 5 | Configures the Provider Practice Assignments screen / form. | inferred |
| `provider_supervision` | `provider_supervision` | Provider Supervision | 1.0 | 2 | Configures the Provider Supervision screen / form. | inferred |
| `PROVIDER_SUPERVISION` | `provider_supervision` | Provider Supervision | 1.0 | 6 | Configures the Provider Supervision screen / form. | inferred |
| `provider_teams` | `provider_teams` | Provider Teams | 1.0 | 2 | Configures the Provider Teams screen / form. | inferred |
| `PROVIDER_TEAMS` | `provider_teams` | Provider Teams | 1.0 | 7 | Configures the Provider Teams screen / form. | inferred |
| `QUALITY_MEASURES` | `quality_measures` | Quality Measures Catalog | 1.0 | 1 | Configures the Quality Measures Catalog screen / form. | inferred |
| `QUALITY_MEASURES_ATTESTATIONS` | `quality_measures_attestations` | Quality Measure Attestations | 1.0 | 1 | Configures the Quality Measure Attestations screen / form. | inferred |
| `QUALITY_MEASURES_SUGGEST` | `quality_measures_suggest` | Quality Measures Applicable Suggest | 1.0 | 1 | Configures the Quality Measures Applicable Suggest screen / form. | inferred |
| `RBAC_ADMIN_MATRIX` | `rbac_admin_matrix` | RBAC Admin Permission Matrix | 1.0 | 1 | Configures the RBAC Admin Permission Matrix screen / form. | inferred |
| `RECALL` | `recall` | Patient Recall Registry | 1.0 | 1 | Configures the Patient Recall Registry screen / form. | inferred |
| `reconciliation` | `reconciliation` | Reconciliation | 1.0 | 2 | Configures the Reconciliation screen / form. | inferred |
| `RECONCILIATION` | `reconciliation` | Payment Reconciliation | 1.0 | 4 | Configures the Payment Reconciliation screen / form. | inferred |
| `record_locks` | `record_locks` | Record Locks | 1.0 | 1 | Configures the Record Locks screen / form. | inferred |
| `REFERENCE_CODING_SEARCH` | `reference_coding_search` | Reference Code Search | 1.0 | 2 | Configures the Reference Code Search screen / form. | inferred |
| `reference_cpt_stats` | `reference_cpt_stats` | CPT Reference Stats | 1.0 | 1 | Configures the CPT Reference Stats screen / form. | inferred |
| `REFERENCE_CPT_STATS` | `reference_cpt_stats` | CPT Code Statistics | 1.0 | 3 | Configures the CPT Code Statistics screen / form. | inferred |
| `reference_cpt_upload` | `reference_cpt_upload` | CPT Reference Upload | 1.0 | 1 | Configures the CPT Reference Upload screen / form. | inferred |
| `REFERENCE_CPT_UPLOAD` | `reference_cpt_upload` | CPT Code Upload (Admin) | 1.0 | 3 | Configures the CPT Code Upload (Admin) screen / form. | inferred |
| `reference_icd10_stats` | `reference_icd10_stats` | ICD-10 Reference Stats | 1.0 | 1 | Configures the ICD-10 Reference Stats screen / form. | inferred |
| `REFERENCE_ICD10_STATS` | `reference_icd10_stats` | ICD-10 Code Statistics | 1.0 | 3 | Configures the ICD-10 Code Statistics screen / form. | inferred |
| `reference_icd10_upload` | `reference_icd10_upload` | ICD-10 Reference Upload | 1.0 | 1 | Configures the ICD-10 Reference Upload screen / form. | inferred |
| `REFERENCE_ICD10_UPLOAD` | `reference_icd10_upload` | ICD-10 Code Upload (Admin) | 1.0 | 4 | Configures the ICD-10 Code Upload (Admin) screen / form. | inferred |
| `REFERENCE_MEDICATIONS_POPULATE_RXNORM` | `reference_medications_populate_rxnorm` | Populate RxNorm Medications | 1.0 | 2 | Configures the Populate RxNorm Medications screen / form. | inferred |
| `reference_medications_stats` | `reference_medications_stats` | Medications Reference Stats | 1.0 | 1 | Configures the Medications Reference Stats screen / form. | inferred |
| `REFERENCE_MEDICATIONS_STATS` | `reference_medications_stats` | Medication Code Statistics | 1.0 | 3 | Configures the Medication Code Statistics screen / form. | inferred |
| `reference_medications_upload` | `reference_medications_upload` | Medications Reference Upload | 1.0 | 1 | Configures the Medications Reference Upload screen / form. | inferred |
| `REFERENCE_MEDICATIONS_UPLOAD` | `reference_medications_upload` | Medication Code Upload (Admin) | 1.0 | 3 | Configures the Medication Code Upload (Admin) screen / form. | inferred |
| `REFERRAL_DELETED_LOG` | `referral_deleted_log` | Referral Deleted Log | 1.0 | 1 | Configures the Referral Deleted Log screen / form. | inferred |
| `REFERRAL_DIRECTORY` | `referral_directory` | Referral Provider Directory | 1.0 | 1 | Configures the Referral Provider Directory screen / form. | inferred |
| `referring_providers` | `referring_providers` | Referring Providers | 1.0 | 1 | Configures the Referring Providers screen / form. | inferred |
| `REFERRING_PROVIDERS` | `referring_providers` | Referring Providers | 1.0 | 6 | Configures the Referring Providers screen / form. | inferred |
| `registration` | `new_patient_intake` | New Patient Intake | 1.0 | 1 | Configures the New Patient Intake screen / form. | inferred |
| `remittance` | `remittance` | Remittance | 1.0 | 2 | Configures the Remittance screen / form. | inferred |
| `REMITTANCE` | `remittance` | Remittance (ERA/835) | 1.0 | 5 | Configures the Remittance (ERA/835) screen / form. | inferred |
| `reports` | `reports` | Reports | 1.0 | 2 | Configures the Reports screen / form. | inferred |
| `REPORTS` | `reports` | Reports & Analytics | 1.0 | 3 | Configures the Reports & Analytics screen / form. | inferred |
| `result_charge_rules` | `result_charge_rules` | Result-Based Charge Rules | 1.0 | 1 | Configures the Result-Based Charge Rules screen / form. | inferred |
| `RESULT_CHARGE_RULES` | `result_charge_rules` | Result-Based Charge Rules | 1.0 | 2 | Configures the Result-Based Charge Rules screen / form. | inferred |
| `rule_candidates` | `rule_candidates` | Rule Candidates | 1.0 | 2 | Configures the Rule Candidates screen / form. | inferred |
| `RULE_CANDIDATES` | `rule_candidates` | Rule Candidates | 1.0 | 4 | Configures the Rule Candidates screen / form. | inferred |
| `rule_grammar` | `rule_grammar` | Rule Grammar | 1.0 | 2 | Configures the Rule Grammar screen / form. | inferred |
| `RULE_GRAMMAR` | `rule_grammar` | Rule Grammar Schema | 1.0 | 4 | Configures the Rule Grammar Schema screen / form. | inferred |
| `rules` | `rules` | Rules Catalog | 1.0 | 2 | Configures the Rules Catalog screen / form. | inferred |
| `RULES` | `rules` | Claim Rules Catalog | 1.0 | 4 | Configures the Claim Rules Catalog screen / form. | inferred |
| `runtime_logs` | `runtime_logs` | Runtime Logs | 1.0 | 2 | Configures the Runtime Logs screen / form. | inferred |
| `RUNTIME_LOGS` | `runtime_logs` | Runtime API Logs | 1.0 | 4 | Configures the Runtime API Logs screen / form. | inferred |
| `runtime_log_summary` | `runtime_log_summary` | Runtime Log Summary | 1.0 | 2 | Configures the Runtime Log Summary screen / form. | inferred |
| `RUNTIME_LOG_SUMMARY` | `runtime_log_summary` | Runtime Log Summary | 1.0 | 4 | Configures the Runtime Log Summary screen / form. | inferred |
| `runtime_report_snapshots` | `runtime_report_snapshots` | Runtime Report Snapshots | 1.0 | 2 | Configures the Runtime Report Snapshots screen / form. | inferred |
| `RUNTIME_REPORT_SNAPSHOTS` | `runtime_report_snapshots` | Runtime Report Snapshots | 1.0 | 3 | Configures the Runtime Report Snapshots screen / form. | inferred |
| `RX_BENEFIT` | `rx_benefit` | Rx Benefit Check | 1.0 | 1 | Configures the Rx Benefit Check screen / form. | inferred |
| `RX_FORMULARY` | `rx_formulary` | Rx Formulary Status | 1.0 | 1 | Configures the Rx Formulary Status screen / form. | inferred |
| `RX_PROVIDER_CREDENTIALS` | `rx_provider_credentials` | Rx Provider Credentials (DEA/SureScripts) | 1.0 | 1 | Configures the Rx Provider Credentials (DEA/SureScripts) screen / form. | inferred |
| `RX_SIG_OPTIONS` | `rx_sig_options` | Rx Sig Builder Options | 1.0 | 1 | Configures the Rx Sig Builder Options screen / form. | inferred |
| `RX_TRANSMISSION` | `rx_transmission` | Rx Transmission Log | 1.0 | 1 | Configures the Rx Transmission Log screen / form. | inferred |
| `scheduled_reports` | `scheduled_reports` | Scheduled Reports | 1.0 | 2 | Configures the Scheduled Reports screen / form. | inferred |
| `SCHEDULED_REPORTS` | `scheduled_reports` | Scheduled Reports | 1.0 | 4 | Configures the Scheduled Reports screen / form. | inferred |
| `SCHEDULE_SLOT_CONFIG` | `schedule_slot_config` | Schedule Slot Configuration | 1.0 | 1 | Configures the Schedule Slot Configuration screen / form. | inferred |
| `script_builder` | `script_builder` | Script Builder | 1.0 | 1 | Configures the Script Builder screen / form. | inferred |
| `SCRIPT_BUILDER` | `script_builder` | Script Builder | 1.0 | 2 | Configures the Script Builder screen / form. | inferred |
| `scrub` | `scrub` | Claim Scrub | 1.0 | 2 | Configures the Claim Scrub screen / form. | inferred |
| `SCRUB` | `scrub` | Claim Scrub (Validation) | 1.0 | 5 | Configures the Claim Scrub (Validation) screen / form. | inferred |
| `SECONDARY_BILLING` | `secondary_billing` | Secondary Billing Worklist | 1.0 | 1 | Configures the Secondary Billing Worklist screen / form. | inferred |
| `settings_testing_date` | `settings_testing_date` | Testing Date Override | 1.0 | 1 | Configures the Testing Date Override screen / form. | inferred |
| `SETTINGS_TESTING_DATE` | `settings_testing_date` | Testing Date Override | 1.0 | 5 | Configures the Testing Date Override screen / form. | inferred |
| `settings_theme` | `settings_theme` | Theme Settings | 1.0 | 1 | Configures the Theme Settings screen / form. | inferred |
| `SETTINGS_THEME` | `settings_theme` | UI Theme Preferences | 1.0 | 5 | Configures the UI Theme Preferences screen / form. | inferred |
| `SLIDING_FEE_SCHEDULES` | `sliding_fee_schedules` | Sliding Fee Schedules | 1.0 | 1 | Configures the Sliding Fee Schedules screen / form. | inferred |
| `SLIDING_FEE_TIERS` | `sliding_fee_tiers` | Sliding Fee Schedule Tiers | 1.0 | 1 | Configures the Sliding Fee Schedule Tiers screen / form. | inferred |
| `staging` | `staging` | Staging Data Management | 1.0 | 2 | Configures the Staging Data Management screen / form. | inferred |
| `STAGING` | `staging` | Staging Data Operations | 1.0 | 3 | Configures the Staging Data Operations screen / form. | inferred |
| `staging_seed_dashboard` | `staging_seed_dashboard` | Staging Dashboard Seed | 1.0 | 1 | Configures the Staging Dashboard Seed screen / form. | inferred |
| `STAGING_SEED_DASHBOARD` | `staging_seed_dashboard` | Staging Seed Dashboard | 1.0 | 3 | Configures the Staging Seed Dashboard screen / form. | inferred |
| `statements` | `statements` | Patient Statements | 1.0 | 1 | Configures the Patient Statements screen / form. | inferred |
| `STATEMENTS` | `statements` | Patient Billing Statements | 1.0 | 6 | Configures the Patient Billing Statements screen / form. | inferred |
| `team_members` | `team_members` | Team Members | 1.0 | 1 | Configures the Team Members screen / form. | inferred |
| `TEAM_MEMBERS` | `team_members` | Team Members | 1.0 | 5 | Configures the Team Members screen / form. | inferred |
| `TRACKING_BOARD` | `tracking_board` | Tracking Board | 1.0 | 1 | Configures the Tracking Board screen / form. | inferred |
| `treatment_series_plan` | `treatment_series_plan` | Treatment Series Plan | 1.0 | 1 | The planned series and where this visit sits within it. | measured |
| `TREATMENT_TIMELINE` | `treatment_timeline` | Treatment Timeline | 1.0 | 2 | Configures the Treatment Timeline screen / form. | inferred |
| `uat_results` | `uat_results` | UAT Test Results | 1.0 | 2 | Configures the UAT Test Results screen / form. | inferred |
| `UAT_RESULTS` | `uat_results` | UAT Run Results | 1.0 | 4 | Configures the UAT Run Results screen / form. | inferred |
| `users` | `users` | Users | 1.0 | 1 | Configures the Users screen / form. | inferred |
| `USERS` | `users` | Users | 1.0 | 4 | Configures the Users screen / form. | inferred |
| `VISIT_SUMMARY` | `visit_summary` | Visit Summary (After-Visit Summary) | 1.0 | 2 | Configures the Visit Summary (After-Visit Summary) screen / form. | inferred |
| `VISIT_SUMMARY_PREFERENCES` | `visit_summary_preferences` | Visit Summary Preferences | 1.0 | 1 | Configures the Visit Summary Preferences screen / form. | inferred |
| `visit_type_charges` | `visit_type_charges` | Visit Type Charges | 1.0 | 1 | Configures the Visit Type Charges screen / form. | inferred |
| `WEB_ENCOUNTERS` | `web_encounters` | Web Encounter Queue | 1.0 | 1 | Configures the Web Encounter Queue screen / form. | inferred |
| `workflow_alerts_stale` | `workflow_alerts_stale` | Workflow Stale Alerts | 1.0 | 1 | Configures the Workflow Stale Alerts screen / form. | inferred |
| `WORKFLOW_ALERTS_STALE` | `workflow_alerts_stale` | Workflow: Stale SLA Alerts | 1.0 | 6 | Configures the Workflow: Stale SLA Alerts screen / form. | inferred |
| `WORKFLOW_AR_AUTO_INQUIRY` | `workflow_ar_auto_inquiry` | A/R Auto-Inquiry | 1.0 | 1 | Configures the A/R Auto-Inquiry screen / form. | inferred |
| `workflow_ar_followup` | `workflow_ar_followup` | AR Follow-Up Queue | 1.0 | 1 | Configures the AR Follow-Up Queue screen / form. | inferred |
| `WORKFLOW_AR_FOLLOWUP` | `workflow_ar_followup` | Workflow: A/R Follow-Up Queue | 1.0 | 6 | Configures the Workflow: A/R Follow-Up Queue screen / form. | inferred |
| `WORKFLOW_AR_FOLLOWUP_AUTO_INQUIRY` | `workflow_ar_followup_auto_inquiry` | AR Follow-Up Auto Inquiry | 1.0 | 2 | Configures the AR Follow-Up Auto Inquiry screen / form. | inferred |
| `WORKFLOW_BLOCKERS_CLEAR` | `workflow_blockers_clear` | Clear Workflow Blockers | 1.0 | 3 | Configures the Clear Workflow Blockers screen / form. | inferred |
| `workflow_board` | `workflow_board` | Workflow Board | 1.0 | 1 | Configures the Workflow Board screen / form. | inferred |
| `WORKFLOW_BOARD` | `workflow_board` | Workflow Board Projection | 1.0 | 6 | Configures the Workflow Board Projection screen / form. | inferred |
| `WORKFLOW_CLAIM_REVIEW` | `workflow_claim_review` | Workflow: Claim Review Queue | 1.0 | 3 | Configures the Workflow: Claim Review Queue screen / form. | inferred |
| `WORKFLOW_DENIALS_ROUTE` | `workflow_denials_route` | Denial Routing Queue | 1.0 | 1 | Configures the Denial Routing Queue screen / form. | inferred |
| `WORKFLOW_EDI_QUEUE` | `workflow_edi_queue` | Workflow: EDI Submission Queue | 1.0 | 2 | Configures the Workflow: EDI Submission Queue screen / form. | inferred |
| `WORKFLOW_ELIGIBILITY_QUEUE` | `workflow_eligibility_queue` | Workflow: Eligibility Verification Queue | 1.0 | 2 | Configures the Workflow: Eligibility Verification Queue screen / form. | inferred |
| `WORKFLOW_ESCALATIONS_RUN` | `workflow_escalations_run` | Workflow Escalations Run | 1.0 | 2 | Configures the Workflow Escalations Run screen / form. | inferred |
| `WORKFLOW_EVENTS` | `workflow_events` | Workflow Events | 1.0 | 2 | Configures the Workflow Events screen / form. | inferred |
| `WORKFLOW_REVIEW_GATES` | `workflow_review_gates` | Review Gate Attestations | 1.0 | 1 | Configures the Review Gate Attestations screen / form. | inferred |
| `WORKFLOW_REVIEW_GATES_ATTEST` | `workflow_review_gates_attest` | Workflow Review Gate Attestation | 1.0 | 2 | Configures the Workflow Review Gate Attestation screen / form. | inferred |
| `WORKFLOWS` | `workflows` | Workflow Definitions | 1.0 | 1 | Configures the Workflow Definitions screen / form. | inferred |
| `WORKLISTS` | `worklists` | Denials Worklist | 1.0 | 1 | Configures the Denials Worklist screen / form. | inferred |

---

## Section 2 — Clinical form configurations (`*_cf`)
**Environment: LOCAL** (served `local.170`). Not measured against cloud — see the header.


**2078 active, global scope (`practice_id IS NULL`).** These are the clinical content library: encounter
notes, assessments and specialty visit templates. Each has exactly one active configuration at global
scope, with the two practice overrides listed above as the only exceptions.

**What it does** is `configuration_json->>'description'` where present (**283 rows, measured**) and `—`
where the field is absent (**1795 rows, inferred**). ⚠ **For an inferred clinical row the form name is
the only description available; I did not invent clinical descriptions, because a wrong clinical
description in a governance artifact is worse than an absent one.**

```sql
SELECT form_type, form_name, configuration_json->>'description'
FROM dynamic_forms_configuration
WHERE status = 'active' AND practice_id IS NULL AND form_type LIKE '%\_cf'
ORDER BY form_type;
```

| Form type | Form name | What it does | Source |
|---|---|---|---|
| `account_cf` | Account | — | inferred |
| `acne_vulgaris_cf` | Acne Vulgaris Management Visit | — | inferred |
| `acupuncture_cf` | Acupuncture (default) | TCM acupuncture evaluations and treatment sessions including tongue/pulse diagnosis, pattern differentiation, and needling records. | measured |
| `acute_care_visit_cf` | Acute Care / Sick Visit | — | inferred |
| `acute_sick_visit_cf` | Acute / Sick Visit Note | — | inferred |
| `addiction_medicine_alcohol_use_disorder_cf` | Addiction Medicine: Alcohol Use Disorder — CIWA and Pharmacotherapy | — | inferred |
| `addiction_medicine_cf` | Addiction Medicine Evaluation (SUD) | Addiction Medicine / Chemical Dependency: addiction_assessments (presenting problem, patient readiness, substance use history: primary substance/ro... | measured |
| `addiction_medicine_opioid_use_disorder_cf` | Addiction Medicine: Opioid Use Disorder — MOUD Assessment | — | inferred |
| `addiction_oud_assessment_cf` | Addiction Medicine: Opioid Use Disorder Assessment — DSM-5 Criteria DAST Craving; MOUD Buprenorphine Methadone Naltrexone; MAT Initiation Safety | — | inferred |
| `adhd_evaluation_pediatric_cf` | Pediatric ADHD Evaluation | — | inferred |
| `admin_ai_flags_cf` | AI Feature Flags | — | inferred |
| `admin_board_cf` | Admin Board (default) | Admin launch board. Reads the live form repository and lists the 118 Admin forms. Pick a different specialty from the dropdown, narrow with the chi... | measured |
| `admin_clearinghouse_cf` | Clearinghouse Admin | — | inferred |
| `adolescent_wellness_cf` | Adolescent Wellness Visit (HEEADSSS) | — | inferred |
| `adrenal_incidentaloma_cf` | Adrenal Incidentaloma Evaluation | — | inferred |
| `adrenal_insufficiency_cf` | Adrenal Insufficiency / Addison Disease Management Visit | — | inferred |
| `adult_adhd_cf` | Adult ADHD Assessment | — | inferred |
| `advance_care_planning_cf` | Advance Care Planning: Goals of Care Discussion | — | inferred |
| `advance_directive_cf` | Advance Directive & Healthcare Proxy | Patient advance directives (DNR, healthcare proxy, living will). GET /api/advance-directives?practiceId=&patientId=&currentOnly=true. POST creates,... | measured |
| `aesthetic_consents_cf` | Aesthetic Consents (default) | Aesthetics AES-CN-*: the treatment-specific cosmetic consent library (neurotoxin, HA filler, biostimulator, PRP/PRF, microneedling, RF microneedlin... | measured |
| `aesthetic_injection_log_cf` | Cosmetic Injection Log (default) | Aesthetics AES-TX-3 (product & lot traceability) as a first slice of AES-TX-2. Every cosmetic injectable administered — product, units or syringe... | measured |
| `aesthetic_intake_cf` | Aesthetic Intake & Skin Assessment (default) | Aesthetics AES-IN-2/3/4/5/6/7/8: cosmetic intake, contraindication screen, Fitzpatrick/Glogau skin assessment and the injectables questionnaire. SE... | measured |
| `aesthetic_photos_cf` | Before & After Photos (default) | Aesthetics AES-PH-1/3/6 - PARKED (nav.show=false) 2026-07-25. It read the BASELINE clinic document library, which would surface clinical documents ... | measured |
| `after_visit_summary_cf` | After Visit Summary (AVS) | — | inferred |
| `ai_assist_cf` | AI Clinical Assist | — | inferred |
| `aki_management_cf` | Acute Kidney Injury Management | — | inferred |
| `allergies_cf` | Allergies | — | inferred |
| `allergy_allergic_asthma_rhinitis_cf` | Allergy: Allergic Asthma Rhinitis Conjunctivitis — Allergen Immunotherapy SCIT SLIT; Anti-IgE Omalizumab; ARIA GINA Guidelines; Montelukast Nasal Steroid; Environmental Control | — | inferred |
| `allergy_anaphylaxis_cf` | Allergy Immunology: Anaphylaxis Management — Epinephrine Biphasic Protocol; Trigger Identification; Idiopathic Venom NSAID; Graded Drug Challenge; Mastocytosis Serum Tryptase | — | inferred |
| `allergy_and_immunology_board_cf` | Allergy and Immunology Board (default) | Allergy and Immunology launch board. Reads the live form repository and lists the 23 Allergy and Immunology forms. Pick a different specialty from ... | measured |
| `allergy_drug_allergy_delabeling_cf` | Allergy: Drug Allergy Evaluation and Delabeling — Penicillin Skin Test Graded Challenge; Beta-Lactam Cross Reactivity; Sulfonamide NSAID Risk Stratify | — | inferred |
| `allergy_drug_hypersensitivity_cf` | Allergy Immunology: Drug Hypersensitivity — Penicillin Skin Test; DRESS SJS TEN Grading; Serum Sickness Urticaria; Graded Challenge; Drug Desensitization | — | inferred |
| `allergy_food_allergy_cf` | Allergy Immunology: Food Allergy — Skin Prick IgE Oral Challenge; Peanut Tree Nut Shellfish; Anaphylaxis Epinephrine; OIT Oral Immunotherapy; Elimination Diet | — | inferred |
| `allergy_immunology_anaphylaxis_cf` | Allergy / Immunology: Anaphylaxis and Allergic Reaction Management | — | inferred |
| `allergy_immunology_asthma_biologic_cf` | Allergy/Immunology: Severe Asthma — Biologic Selection | — | inferred |
| `allergy_immunology_asthma_biologics_cf` | Allergy / Immunology: Severe Asthma — Biologic Therapy Selection | — | inferred |
| `allergy_immunology_board_cf` | Allergy / Immunology Board (default) | Allergy / Immunology launch board. Reads the live form repository and lists the 6 Allergy / Immunology forms. Pick a different specialty from the d... | measured |
| `allergy_immunology_cf` | Allergy / Immunology (default) | Allergy and immunology: clinic assessments (TNSS rhinitis, ACT asthma+spirometry, UAS7 urticaria, IgG/IgA/IgM/IgE immunodeficiency, eosinophils, fo... | measured |
| `allergy_immunology_drug_allergy_cf` | Allergy / Immunology: Drug Allergy Evaluation and Drug Challenge | — | inferred |
| `allergy_immunology_eval_cf` | Allergy & Immunology Evaluation | — | inferred |
| `allergy_immunology_food_allergy_cf` | Allergy-Immunology: Food Allergy — IgE-Mediated Diagnosis, OFC, OIT, and Anaphylaxis Protocol | — | inferred |
| `allergy_immunology_hereditary_angioedema_cf` | Allergy/Immunology: Hereditary Angioedema — C1-Inhibitor Deficiency, Acute Attack Treatment (Icatibant, Ecallantide), and Prophylaxis (Lanadelumab) | — | inferred |
| `allergy_immunology_immunodeficiency_cf` | Allergy / Immunology: Primary Immunodeficiency Evaluation | — | inferred |
| `allergy_immunotherapy_cf` | Allergy Immunology: Allergen Immunotherapy — SCIT Subcutaneous Protocol; SLIT Sublingual; Venom Stinging Insect; Rush Build-Up Maintenance | Allergy Immunotherapy: allergy_immunotherapy_protocols (start date; prescribing allergist; therapy type SCIT/SLIT; administration route SUBCUTANEOU... | measured |
| `allergy_primary_immunodeficiency_cf` | Allergy: Primary Immunodeficiency Management — CVID XLA IVIG Prophylactic Antibiotics; IgG IgA IgM Lymphocyte B-Cell T-Cell; Infections Bronchiectasis | — | inferred |
| `allergy_scit_injection_cf` | Allergy: Allergen Immunotherapy SCIT Injection — Dose Escalation Maintenance; Vial Set Injection Site Reaction; Wait Period Epinephrine Ready | — | inferred |
| `als_clinic_cf` | ALS Clinic (default) | Multidisciplinary ALS clinic evaluations (ALSFRS-R, respiratory, nutrition, communication, palliative) and follow-up visit records. | measured |
| `alzheimer_dementia_cf` | Alzheimer / Dementia Management Visit | — | inferred |
| `anemia_workup_cf` | Anemia Evaluation / Workup Visit | — | inferred |
| `anesthesia_postop_cf` | Anesthesia / PACU: Post-Operative Note | — | inferred |
| `anesthesia_preop_cf` | Anesthesia: Pre-Operative Assessment | — | inferred |
| `angioedema_evaluation_cf` | Angioedema Evaluation | — | inferred |
| `ankylosing_spondylitis_cf` | Ankylosing Spondylitis / Axial SpA Management Visit | — | inferred |
| `annual_physical_cf` | Comprehensive Annual Physical Exam | — | inferred |
| `annual_wellness_cf` | Annual Wellness Visit (AWV) | — | inferred |
| `annual_wellness_visit_cf` | Annual Wellness Visit (Medicare AWV) | — | inferred |
| `anterior_knee_pain_cf` | Anterior Knee Pain / Patellofemoral Evaluation | — | inferred |
| `anticoagulation_cf` | Anticoagulation Clinic Visit (Warfarin / DOAC Management) | — | inferred |
| `anticoagulation_clinic_cf` | Anticoagulation Management Clinic | Anticoagulation clinic management: Warfarin (VKoRC1/CYP2C9 genotyping, weekly dose, target INR range, TTR %), DOAC (renal dose adjustment, P-gp inh... | measured |
| `anxiety_disorder_cf` | Anxiety Disorder Management | — | inferred |
| `aoe_cf` | Order AOE Templates | — | inferred |
| `aortic_stenosis_cf` | Aortic Stenosis Follow-up | — | inferred |
| `appeal_cf` | Appeals | — | inferred |
| `appeal_generation_cf` | Generate Appeal Letter | — | inferred |
| `appeals_cf` | Appeals | AppealsCF v1 (legacy appeals.html replacement): denial appeals worklist. Read-first over GET /api/appeals. v2: draft/generate (AppealGenerationRout... | measured |
| `appeal_templates_cf` | Appeal Templates | — | inferred |
| `appointment_booking_cf` | Book Appointment (Slot Finder) | — | inferred |
| `appointment_queue_cf` | Appointment Queue | — | inferred |
| `appointment_reminder_cf` | Appointment Reminder Configuration | — | inferred |
| `appointments_cf` | Appointments (default) | AppointmentsCF v2 (DLPCF screens 1+2: Appointment Search + Scheduling). Patient-first search + booking create (POST /api/appointments). v2 adds hea... | measured |
| `appointment_search_cf` | Appointment Search | — | inferred |
| `appointments_register_cf` | Appointments | — | inferred |
| `appointment_type_config_cf` | Appointment Type Configuration | — | inferred |
| `appointment_types_cf` | Appointment Types | — | inferred |
| `ar_followup_cf` | A/R Follow-Up Worklist | — | inferred |
| `ar_management_cf` | A/R Work Queue Management | — | inferred |
| `asthma_copd_visit_cf` | Asthma / COPD Management Visit | — | inferred |
| `asthma_management_cf` | Asthma Management Visit / Asthma Action Plan | — | inferred |
| `atopic_dermatitis_adult_cf` | Atopic Dermatitis (Adult) Management Visit | — | inferred |
| `audiology_evaluation_cf` | Audiology Evaluation | — | inferred |
| `audit_cf` | Audit Log | — | inferred |
| `audit_console_cf` | Audit Event (default) | Audit Console CF (ECW audit trail / HIPAA access log — who did what, when, PHI access). Practice-scoped over the existing /api/audit endpoint (MR... | measured |
| `audit_disposition_cf` | Audit Anomaly Disposition | — | inferred |
| `audit_log_cf` | Audit Log | — | inferred |
| `auth_me_cf` | My Profile | — | inferred |
| `authorization_cf` | Authorizations | — | inferred |
| `authorizations_cf` | Authorizations (default) (ECW depth) | AuthorizationsCF v1.1: create + edit prior authorizations (POST/PUT /api/authorizations, camelCase writes; rows read snake_case via the auto fallba... | measured |
| `authorizations_wq_cf` | Prior Authorizations | — | inferred |
| `autoimmune_disease_cf` | Autoimmune Disease Management Visit (Lupus / RA / Vasculitis) | — | inferred |
| `autopilot_executions_cf` | Autopilot Executions | — | inferred |
| `autosend_queue_cf` | Autosend Queue (default) | ECW-AU-1 (companion): Autosend progress-note delivery queue — monitor, reprocess, and skip queue items. GET /api/autosend-queue?practiceId=&statu... | measured |
| `autosend_rules_cf` | Autosend Rules (Progress Note Distribution) | ECW-AU-1: Autosend progress-note rule engine — auto-sends locked notes to referring/circle-of-care providers. Rules filter by visit type, provide... | measured |
| `availability_cf` | Availability (default) | AvailabilityCF v2 EDITOR (DLP scheduling-in-CF, founder 2026-07-12: availability templates fully in CF). Create/edit a reusable availability templa... | measured |
| `awv_cf` | Medicare Annual Wellness Visit (AWV) | — | inferred |
| `awv_visit_cf` | Annual Wellness Visit (G0438/G0439) | — | inferred |
| `backups_cf` | Backup Management | — | inferred |
| `bariatric_management_cf` | Obesity Medicine / Bariatric Management | — | inferred |
| `bariatric_medicine_cf` | Bariatric Medicine (default) | Bariatric Medicine: bariatric_evals pre-surgical evaluation (height/weight/BMI, weight history, waist/hip/neck measurements, prior diet/medication/... | measured |
| `bariatric_nutrition_cf` | Bariatric Surgery Nutrition Follow-Up | — | inferred |
| `bariatric_surgery_periop_cf` | Bariatric Surgery: Perioperative Assessment and Post-op Nutrition | — | inferred |
| `batch_messaging_cf` | Batch Patient Messaging Campaign | Bulk patient outreach campaigns (SMS/email/portal). GET /api/batch-messages?practiceId=&status=&campaignType= (itemsKey=campaigns). POST create. GE... | measured |
| `behavioral_health_adhd_assessment_cf` | Behavioral Health: ADHD Assessment — Symptom Rating Scales DSM-5 Criteria; Inattention Hyperactivity Impulsivity; Functional Impairment Treatment | — | inferred |
| `behavioral_health_anxiety_disorders_cf` | Behavioral Health: Anxiety Disorders Evaluation and Treatment | — | inferred |
| `behavioral_health_board_cf` | Behavioral Health Board (default) | Behavioral Health launch board. Reads the live form repository and lists the 16 Behavioral Health forms. Pick a different specialty from the dropdo... | measured |
| `behavioral_health_cf` | Behavioral Health Assessment | — | inferred |
| `behavioral_health_child_adolescent_cf` | Behavioral Health: Child and Adolescent Mental Health Evaluation | — | inferred |
| `behavioral_health_intake_cf` | Behavioral Health New Patient Intake | — | inferred |
| `behavioral_health_personality_disorders_cf` | Behavioral Health: Personality Disorder Assessment and Treatment | — | inferred |
| `behavioral_health_schizophrenia_spectrum_cf` | Behavioral Health: Schizophrenia Spectrum Disorder Management | — | inferred |
| `behavioral_health_screening_cf` | Behavioral Health Screening (PHQ-9 / GAD-7 / AUDIT-C) | — | inferred |
| `behavioral_health_trauma_cf` | Behavioral Health: Trauma-Informed Assessment (PTSD / Complex Trauma) | — | inferred |
| `benign_prostatic_hyperplasia_cf` | Benign Prostatic Hyperplasia Management Visit | — | inferred |
| `billing_admin_cf` | Billing Administration | — | inferred |
| `billing_board_cf` | Billing Board (default) | Billing launch board. Reads the live form repository and lists the 66 Billing forms. Pick a different specialty from the dropdown, narrow with the ... | measured |
| `billing_cases_cf` | Billing Cases | — | inferred |
| `billing_config_cf` | Billing Config | — | inferred |
| `billing_rules_cf` | Billing Rules | — | inferred |
| `bipolar_disorder_cf` | Bipolar Disorder Management | — | inferred |
| `bone_marrow_transplant_followup_cf` | Bone Marrow / Stem Cell Transplant Follow-Up | — | inferred |
| `bph_urology_cf` | BPH / LUTS Urology Clinic | — | inferred |
| `break_glass_cf` | Break Glass Access | — | inferred |
| `breast_cancer_followup_cf` | Breast Cancer Survivorship / Follow-up Visit | — | inferred |
| `breast_cancer_management_cf` | Breast Cancer Management | — | inferred |
| `breast_oncology_cf` | Breast Oncology (default) | Breast Oncology: breast_onc_evals (histology: IDC/ILC/DCIS/IBC/mixed, grade G1-G3, nuclear grade; primary side LEFT/RIGHT/BILATERAL; tumor size cm;... | measured |
| `bronchoscopy_followup_cf` | Bronchoscopy Follow-up | — | inferred |
| `burn_acute_assessment_cf` | Burn Surgery: Acute Burn Assessment | — | inferred |
| `calcium_disorder_cf` | Calcium Disorder / Parathyroid | — | inferred |
| `cardiac_arrhythmia_cf` | Cardiac Arrhythmia Management Visit | — | inferred |
| `cardiac_ep_cf` | Cardiac EP (default) | Cardiac Electrophysiology: ep_studies (vascular access sites JSONB, sheath count, catheters JSONB; baseline intervals HR/PR/QRS/QT/QTc/AH/HV; sinus... | measured |
| `cardiac_rehab_cf` | Cardiac Rehab (default) | Cardiac Rehabilitation: cardiac_rehab_enrollments (referral: referring provider, referral date, qualifying diagnosis MI/CABG/PCI/valve/HF/transplan... | measured |
| `cardiac_rehabilitation_cf` | Cardiac Rehabilitation Program Visit | — | inferred |
| `cardiac_rehab_phase2_cf` | Cardiac Rehabilitation: Phase II Progress Note — Exercise Prescription MET Level; Risk Factor Modification Symptoms; Discharge Criteria Outcomes | — | inferred |
| `cardiology_achd_adult_congenital_cf` | Cardiology: Adult Congenital Heart Disease (ACHD) — ASD/VSD/PDA Closure Indications, Tetralogy of Fallot Long-Term Follow-Up, Fontan Complications, and ACHD Pregnancy Risk | — | inferred |
| `cardiology_acs_management_cf` | Cardiology: Acute Coronary Syndrome ACS STEMI NSTEMI UA — Ticagrelor PLATO Prasugrel TRITON Primary PCI DTB; TIMI GRACE Bivalirudin HORIZONS Fondaparinux OASIS; DAPT Duration PEGASUS Cangrelor Tirofiban Abciximab | — | inferred |
| `cardiology_acute_pericarditis_cf` | Cardiology: Acute Pericarditis — Pleuritic Chest Pain Friction Rub; NSAIDs Colchicine; Viral Idiopathic; Dressler; Pericardial Effusion Tamponade; Beck Triad; Echo Pericardiocentesis; CRP ESR; Corticosteroids Refractory; Constrictive | — | inferred |
| `cardiology_advanced_heart_failure_lvad_cf` | Cardiology: Advanced Heart Failure — LVAD Indications (INTERMACS), HeartMate 3, Destination Therapy vs. Bridge to Transplant, and Heart Transplant Waitlist | — | inferred |
| `cardiology_afib_management_cf` | Cardiology: Atrial Fibrillation Management — CHA2DS2-VASc Anticoagulation; Rate vs Rhythm Control Cardioversion; Ablation Stroke Risk | — | inferred |
| `cardiology_amyloidosis_cf` | Cardiology: Cardiac Amyloidosis ATTR AL — Tafamidis Patisiran Vutrisiran PYP Scan; Diflunisal Acoramidis HCM Restrictive; Wild-Type V122I T60A Hereditary Senile | — | inferred |
| `cardiology_aortic_aneurysm_cf` | Cardiology: Aortic Aneurysm Dissection Comprehensive — EVAR TEVAR Open Repair Marfan Loeys-Dietz; AAA TAA Surveillance Losartan Bicuspid Valve; Type A Type B DeBakey Stanford Endovascular | — | inferred |
| `cardiology_aortic_dissection_cf` | Cardiology: Aortic Dissection Acute Management — Stanford Type A Emergent Surgery TEVAR; Type B Esmolol Labetalol Nicardipine; dBAP Malperfusion Fenestration IMH | — | inferred |
| `cardiology_aortic_stenosis_cf` | Cardiology: Aortic Stenosis TAVR SAVR PARTNER Trial — AVA Gradient Mean Peak; Bicuspid Valve; Watchful Waiting Criteria; HALT-AS RECOVERY; Balloon Valvuloplasty; VIV | — | inferred |
| `cardiology_aortic_stenosis_tavr_cf` | Cardiology: Severe Aortic Stenosis and TAVR — AVA Under 1.0 cm2 Mean Gradient Over 40 mmHg; TAVR vs. SAVR Risk Stratification; Low-Intermediate-High STS Score; PARTNER 3 TAVR Low-Risk; Valve Selection; Lifetime Management Plan; BAV and Bicuspid | — | inferred |
| `cardiology_arrhythmia_management_cf` | Cardiology: Ventricular Arrhythmias VT VF ICD Ablation — Amiodarone Donedarone AVNRT AVRT WPW Catheter Ablation; AF CHA2DS2-VASc DOAC Cardioversion Rate Control Rhythm; Electrical Storm Cardiac Arrest ROSC Brugada Long QT | — | inferred |
| `cardiology_arrhythmogenic_cardiomyopathy_cf` | Cardiology: Arrhythmogenic Cardiomyopathy (AC/ARVC) — Task Force Criteria, Genetic Testing, SCD Risk, and Flecainide Use | — | inferred |
| `cardiology_atrial_fibrillation_ablation_cf` | Cardiology: Atrial Fibrillation — Rhythm vs. Rate Control, Ablation Criteria, and Anticoagulation Periprocedure | — | inferred |
| `cardiology_atrial_fibrillation_cf` | Cardiology: Atrial Fibrillation AF CHA2DS2-VASc — Apixaban Rivaroxaban DOAC; Rate Rhythm; Ablation Cardioversion; Watchman LAA; Amiodarone Propafenone AFFIRM | — | inferred |
| `cardiology_atrial_fibrillation_rate_rhythm_cf` | Cardiology: Atrial Fibrillation — Rate vs Rhythm Control Strategy | — | inferred |
| `cardiology_atrial_flutter_cf` | Cardiology: Atrial Flutter — Sawtooth Waves; Cavotricuspid Isthmus CTI; Typical Counterclockwise; Ablation 95 pct Cure; Rate Control Anticoagulation; CHA2DS2 Score | — | inferred |
| `cardiology_board_cf` | Cardiology Board (default) | Cardiology launch board. Reads the live form repository and lists the 94 Cardiology forms. Pick a different specialty from the dropdown, narrow wit... | measured |
| `cardiology_brugada_channelopathies_cf` | Cardiology: Channelopathies — Brugada Syndrome, Long QT (Congenital/Drug-Induced), CPVT, Short QT, and ICD vs. Quinidine Stratification | — | inferred |
| `cardiology_cad_acs_cf` | Cardiology: CAD and ACS — STEMI Primary PCI; NSTEMI TIMI GRACE Scores; hsTroponin Kinetics; Aspirin DAPT Prasugrel Ticagrelor; PCI Drug-Eluting Stent; CABG Multivessel; P2Y12 Duration; Statin High-Intensity; Beta-Blocker; ACE Ramipril | — | inferred |
| `cardiology_cad_acs_management_cf` | Cardiology: Coronary Artery Disease CAD ACS STEMI — Primary PCI PLATO Ticagrelor Prasugrel TRITON DAPT; ISCHEMIA COURAGE FFR FAME2; PCSK9i Evolocumab FOURIER; Colchicine COLCOT Statin REDUCE-IT Icosapentaenoic | — | inferred |
| `cardiology_cad_prevention_lipids_cf` | Cardiology: CAD ASCVD Prevention Risk Reduction Lipids BP — Statin High-Intensity Rosuvastatin Atorvastatin; PCSK9 FOURIER; Ezetimibe IMPROVE-IT; Bempedoic Acid CLEAR; EPA REDUCE-IT | — | inferred |
| `cardiology_cad_secondary_prevention_cf` | Cardiology: CAD Secondary Prevention — DAPT Statin ACE Post-MI Post-PCI; Stress Testing LVEF CCTA Ischemia; CCS Angina Revascularization | — | inferred |
| `cardiology_cardiac_amyloidosis_cf` | Cardiology: Cardiac Amyloidosis ATTR AL — Tafamidis Vyndaqel Vyndamax ATTR-ACT; Acoramidis Attruby; Patisiran Onpattro; Eplontersen; Technetium Pyrophosphate Scan; TTR V122I V30M; Lean HFpEF Low-Voltage ECG | — | inferred |
| `cardiology_cardiac_ct_ccta_cf` | Cardiology: Cardiac CT and CCTA — CAD-RADS 2.0, CT-FFR (HeartFlow), Calcium Scoring (Agatston), Appropriate Use, and PROMISE/SCOT-HEART Trial Evidence | — | inferred |
| `cardiology_cardiac_sarcoidosis_cf` | Cardiology: Cardiac Sarcoidosis — HRS 2014 Diagnostic Criteria (Histological vs. Clinical Diagnosis), FDG-PET/Cardiac MRI Imaging, AV Block and VT Presentations, High-Dose Steroids, ICD Indications, VT Ablation, and Cardiac Transplantation | — | inferred |
| `cardiology_cardiac_tamponade_cf` | Cardiology: Cardiac Tamponade Pericardial Effusion — Beck Triad; Pulsus Paradoxus; Electrical Alternans; Echo Diastolic Collapse; Pericardiocentesis; Etiology Malignancy Uremia | — | inferred |
| `cardiology_channelopathy_ecg_cf` | Cardiology: Channelopathy ECG Interpretation — Brugada Pattern vs. Syndrome, LQTS Drug-QTc Chart, CPVT Flecainide Protocol, and WPW Delta Wave | — | inferred |
| `cardiology_constrictive_pericarditis_cf` | Cardiology: Constrictive Pericarditis — Pericardial Calcification; Kussmaul Sign Equalization; Septal Bounce Echo; Right Heart Catheterization; Pericardiectomy | — | inferred |
| `cardiology_coronary_artery_disease_pci_cf` | Cardiology: CAD — PCI and DAPT Management | — | inferred |
| `cardiology_device_followup_cf` | Cardiology: ICD and Pacemaker Device Follow-Up — Battery Longevity Sensing Pacing; Shock Therapy ATP VT Storm; Remote Monitoring Lead Integrity | — | inferred |
| `cardiology_dilated_cardiomyopathy_cf` | Cardiology: Dilated Cardiomyopathy DCM Genetic — TTN LMNA DSP SCN5A Mutation; HFrEF GDMT LVAD ICD; Peripartum PPCM Bromocriptine; Genetic Cascade Family | — | inferred |
| `cardiology_dyslipidemia_cf` | Cardiology/Primary Care: Dyslipidemia Hypercholesterolemia — Statin High-Intensity Atorvastatin Rosuvastatin; Ezetimibe; PCSK9 Evolocumab Alirocumab; LDL Under 70; Hypertriglyceridemia Fibrate Omega-3; Familial Hypercholesterolemia; ApoB | — | inferred |
| `cardiology_electrophysiology_atrial_flutter_cf` | Cardiology: Atrial Flutter — CTI Ablation, Atypical Flutter, Rate/Rhythm Control, and Anticoagulation | — | inferred |
| `cardiology_electrophysiology_svt_cf` | Cardiology: SVT, WPW, and Ablation — EP Study and Catheter Ablation Outcomes | — | inferred |
| `cardiology_ep_arrhythmia_cf` | Cardiology Electrophysiology: Complex Arrhythmia and Ablation | — | inferred |
| `cardiology_hcm_cf` | Cardiology: Hypertrophic Cardiomyopathy HCM HOCM — Mavacamten EXPLORER; Septal Myectomy; Beta-Blocker Verapamil Disopyramide; SCD ICD MYH7 MYBPC3 | — | inferred |
| `cardiology_hcm_management2_cf` | Cardiology: Hypertrophic Cardiomyopathy HCM — Mavacamten EXPLORER Obstructive LVOTO; Disopyramide Septal Myectomy Alcohol Ablation; MYBPC3 MYH7 Genetic SCD ICD Risk Stratification | — | inferred |
| `cardiology_hcm_management_cf` | Cardiology: Hypertrophic Cardiomyopathy HCM LVOT — Mavacamten EXPLORER-HCM Aficamten SCD ICD; Myectomy Morrow Alcohol Septal Ablation ASA; MYH7 MYBPC3 Sarcomere Genetic HCM Screening | — | inferred |
| `cardiology_heart_block_pacemaker_cf` | Cardiology: Heart Block Bradycardia Pacemaker — First Second Third Degree AV Block; Mobitz Type I II Wenckebach; Sick Sinus Syndrome; Temporary Permanent Pacemaker; CRT Cardiac Resynchronization | — | inferred |
| `cardiology_heart_failure_advanced_cf` | Cardiology: Advanced Heart Failure — LVAD and Transplant Evaluation | — | inferred |
| `cardiology_heart_failure_hfpef_cf` | Cardiology: HFpEF — EMPEROR-Preserved, DELIVER Trial, SGLT2 Inhibitors, and Phenotype-Guided Treatment | — | inferred |
| `cardiology_heart_failure_hfref_cf` | Cardiology: HFrEF Heart Failure Reduced EF — ARNI Sacubitril Valsartan; SGLT2 Dapagliflozin Empagliflozin; ACE ARB BB Carvedilol; MRA Spironolactone; Ivabradine; CRT-D ICD; LVAD Bridge; Transplant INTERMACS; BNP NTproBNP; Loop Diuretic Congestion | — | inferred |
| `cardiology_heart_failure_preserved_ef_cf` | Cardiology: Heart Failure Preserved EF (HFpEF) — LVEF 50%+, SGLT2i Class I 2022 EMPEROR-Preserved/DELIVER, Diastolic Dysfunction, Phenotype-Directed Therapy, and Limited RAAS Evidence | — | inferred |
| `cardiology_hfpef_cf` | Cardiology: Heart Failure HFpEF EF Above 50 — Dapagliflozin DELIVER; Spironolactone TOPCAT; Sacubitril-Valsartan PARAGON Diuresis | — | inferred |
| `cardiology_hfpef_depth_cf` | Cardiology: HFpEF — SGLT2 Inhibitors (EMPEROR-Preserved), Spironolactone, GLP-1 Agonists, Atrial Fibrillation Interaction, and Phenotype-Guided Therapy | — | inferred |
| `cardiology_hfpef_management_cf` | Cardiology: Heart Failure Preserved EF HFpEF Diastolic — SGLT2i Empagliflozin EMPEROR-Preserved DELIVER Dapagliflozin; Sacubitril-Valsartan PARAGON-HF; Finerenone TOPCAT Spironolactone; GLP-1 Obesity HFpEF | — | inferred |
| `cardiology_hfref_gdmt_cf` | Cardiology: HFrEF Heart Failure Reduced EF GDMT Quadruple — ARNi Sacubitril Valsartan PARADIGM; SGLT2i DAPA-HF; Carvedilol Metoprolol Succinate; Spironolactone RALES; Ivabradine SHIFT; CRT ICD; A-HeFT Hydralazine Nitrates | — | inferred |
| `cardiology_hfref_management_cf` | Cardiology: Heart Failure Reduced EF HFrEF LVEF Below 40 — PARADIGM Sacubitril Valsartan ARNI DAPA-HF SGLT2i GDMT; RALES Spironolactone EMPHASIS Eplerenone MERIT Carvedilol; ICD MADIT-2 CRT MIRACLE LVAD HeartMate3 MOMENTUM3 OHT | — | inferred |
| `cardiology_hocm_mavacamten_cf` | Cardiology: Obstructive HCM — Mavacamten (EXPLORER-HCM), Aficamten (SEQUOIA-HCM), Septal Reduction Therapy, ICD Risk, and Genetic Cascade | — | inferred |
| `cardiology_hypertension_management_cf` | Cardiology: Hypertension Management — Stage 1 130-139/80-89; Stage 2 Over 140/90; DASH Diet; ACEi ARB CKD Diabetes; CCB Amlodipine African American; Chlorthalidone Preferred Thiazide; Resistant Spironolactone; Secondary HTN Workup; Pregnancy Labetalol | — | inferred |
| `cardiology_hypertension_resistant_cf` | Cardiology: Resistant Hypertension — ABPM, Spironolactone, Renal Denervation, and Secondary Causes | — | inferred |
| `cardiology_hypertensive_emergency_cf` | Cardiology: Hypertensive Emergency Crisis Target Organ — Labetalol Nicardipine Nitroprusside Clevidipine; PRES Encephalopathy Aortic Dissection ICH; Esmolol Fenoldopam; BP 180/120; Urgent vs Emergency | — | inferred |
| `cardiology_hypertrophic_cardiomyopathy_cf` | Cardiology: Hypertrophic Cardiomyopathy HCM — LVOT Obstruction SAM; Sarcomere MYH7 MYBPC3; Septal Reduction Alcohol Ablation Myectomy; ICD SCD Risk; Mavacamten Camzyos | — | inferred |
| `cardiology_hypertrophic_cardiomyopathy_depth_cf` | Cardiology: Hypertrophic Cardiomyopathy — Obstructive vs. Non-Obstructive, SAM Mechanism, Medical Therapy (Beta-Blocker/Verapamil/Disopyramide), Mavacamten EXPLORER-HCM, Aficamten SEQUOIA-HCM, and Septal Reduction (ASA vs. Myectomy) | — | inferred |
| `cardiology_infective_endocarditis_cf` | Cardiology: Infective Endocarditis Evaluation Management — Duke Criteria TEE IVDU MSSA MRSA Streptococcus; Valve Surgery Timing Embolic Risk; Staph Viridans Enterococcus HACEK Candida | — | inferred |
| `cardiology_lipid_hypertension_combined_cf` | Cardiology: Combined CV Risk Factor Management — Polypill Strategy, Hypertension + Dyslipidemia Interaction, and 10-Year ASCVD Risk Calculator Application | — | inferred |
| `cardiology_mitral_regurgitation_cf` | Cardiology: Mitral Valve Regurgitation MR Valvular — MitraClip COAPT EROA RVOL Carpentier Primary Secondary; LVEF 60% LVDs 40mm Severe MR SAVR QuantumFlo Papillary; Watchful Waiting Exercise Echo TEE 3D Annuloplasty | — | inferred |
| `cardiology_mitral_valve_cf` | Cardiology: Mitral Valve Prolapse Regurgitation — Leaflet Flail Coaptation; Regurgitation Volume ERO; Annuloplasty Repair Replacement; Mitral Valve Clip; Chordae Tendineae | — | inferred |
| `cardiology_pad_cf` | Cardiology: Peripheral Artery Disease PAD ABI Claudication — Cilostazol; Rivaroxaban Low-Dose COMPASS; Clopidogrel; PTA Stent Revascularization; Bypass; WIfI Limb; CLTI Critical Limb; Smoking Cessation; MALE | — | inferred |
| `cardiology_pad_management_cf` | Cardiology: Peripheral Artery Disease PAD ABI — TASC Cilostazol COMPASS Rivaroxaban BEST-CLI; Endovascular Angioplasty Stent Bypass Amputation; Limb Salvage Revascularization Rutherford WIfI | — | inferred |
| `cardiology_pah_management_cf` | Cardiology: Pulmonary Arterial Hypertension — PAH ERA PDE5 Prostacyclin Macitentan; Selexipag Treprostinil mPAP RHC; REVEAL Score WHO Group Transplant | — | inferred |
| `cardiology_pericardial_disease_cf` | Cardiology: Pericardial Disease Acute Recurrent Constrictive — Colchicine COPE ICAP NSAIDs Ibuprofen; Tamponade Pericardiocentesis Effusion Anakinra; Pericardiectomy Rilonacept IL-1 RHAPSODY | — | inferred |
| `cardiology_pericarditis_myocarditis_cf` | Cardiology: Pericarditis and Myocarditis — Viral Idiopathic; ECG Saddle ST Elevation; Friction Rub; Troponin Rise Myocarditis; Pericardial Effusion Tamponade; NSAID Colchicine; Steroids Avoid Viral; Cardiac MRI LGE; Exercise Restriction 3-6M | — | inferred |
| `cardiology_peripheral_arterial_disease_cf` | Cardiology: Peripheral Arterial Disease PAD — ABI Ankle Brachial Index; Claudication Rest Pain; Cilostazol Antiplatelet; Revascularization PTA Stent; Limb Salvage CLTI | — | inferred |
| `cardiology_peripheral_artery_disease_cf` | Cardiology: Peripheral Artery Disease — ABI Classification, Revascularization Criteria | — | inferred |
| `cardiology_post_cardiac_arrest_cf` | Cardiology: Post-Cardiac Arrest Care — Targeted Temperature Management TTM 33-36C; OHCA vs. IHCA; Coronary Angiography Timing; Neuroprognostication 72 Hours; SSEP/EEG/CT/MRI; Hypothermia Contraindications; Family Communication | — | inferred |
| `cardiology_pulmonary_embolism_vte_cf` | Cardiology: Pulmonary Embolism VTE Wells YEARS Criteria — Rivaroxaban EINSTEIN Apixaban AMPLIFY DOAC; PEITHO Thrombolytics CDT PERT Massive Submassive; CTEPH IVC Filters Indefinite Anticoagulation Cancer-VTE | — | inferred |
| `cardiology_pulmonary_hypertension_cf` | Cardiology: Pulmonary Hypertension PH WHO Groups — Macitentan SERAPHIN Selexipag GRIPHON Sotatercept; Riociguat PATENT Sildenafil Tadalafil Epoprostenol; RHC mPAP PVR ERA PDE5 Prostacyclin STELLAR 2024 | — | inferred |
| `cardiology_sihd_management_cf` | Cardiology: Stable Ischemic Heart Disease SIHD — COURAGE ISCHEMIA PCI CABG Anti-Anginal; Ranolazine Nitrates Beta-Blocker CCB Ivabradine; Revascularization Secondary Prevention Complete | — | inferred |
| `cardiology_stable_cad_depth_cf` | Cardiology: Stable CAD — Anti-Ischemic Therapy, ISCHEMIA Trial, CABG vs. PCI Decision (SYNTAX), CCS Angina Grading, and Ranolazine | — | inferred |
| `cardiology_stable_ischemic_heart_disease_cf` | Cardiology: Stable Ischemic Heart Disease CCS Angina SIHD — COURAGE ISCHEMIA Trials OMT; PCI CABG SYNTAX; Aspirin Beta-Blocker CCB Ranolazine Nitrates; FFR iFR Stress Testing; SGLT2i GLP-1; Revascularization | — | inferred |
| `cardiology_svt_atrial_flutter_cf` | Cardiology: SVT Supraventricular Tachycardia Atrial Flutter — Vagal Maneuvers; Adenosine 6 mg; Verapamil Diltiazem; Ablation Cavotricuspid Isthmus; Rate Control Beta-Blocker; Type I II AFlutter; WPW Wolff-Parkinson-White; Cardioversion | — | inferred |
| `cardiology_svt_cf` | Cardiology: Supraventricular Tachycardia SVT — AVNRT AVRT WPW Accessory Pathway; Adenosine Valsalva Vagal; Ablation Catheter; Flecainide Propafenone; Beta Blocker CCB | — | inferred |
| `cardiology_svt_wpw_cf` | Cardiology: SVT Supraventricular Tachycardia WPW — Adenosine Ablation AVNRT AVRT Accessory Pathway; Flecainide Propafenone Verapamil Metoprolol; Wolff-Parkinson-White Delta Wave Electrophysiology | — | inferred |
| `cardiology_syncope_cf` | Cardiology: Syncope Evaluation — Vasovagal Reflex Most Common; Orthostatic Hypotension; Cardiac Arrhythmia Structural; History ECG Tilt-Table; Loop Recorder ILR; Carotid Sinus Hypersensitivity; SFSR San Francisco Risk Score; Driving Restriction | — | inferred |
| `cardiology_syncope_depth_cf` | Cardiology: Syncope Evaluation — ROSE and CANADIAN Rules, Vasovagal vs. Cardiac vs. Orthostatic, Tilt Table, Implantable Loop Recorder, and Management | — | inferred |
| `cardiology_syncope_evaluation_cf` | Cardiology: Syncope Evaluation and Management — Vasovagal Tilt Table TLOC Cardiac; ROSE SFSR Calgary Score Loop Recorder; Orthostatic Hypotension Carotid Sinus ILR | — | inferred |
| `cardiology_valvular_heart_disease_cf` | Cardiology: Valvular Heart Disease AS TAVR MR MitraClip — PARTNER 3; Surgical AVR; AVA Below 0.6cm2; Coapt MitraClip Primary Secondary MR; Mitral Stenosis Rheumatic PMV; AHA/ACC Stages A-D | — | inferred |
| `cardiology_valvular_mr_ms_cf` | Cardiology: Valvular Heart Disease MR MS — MitraClip TEER Commissurotomy PMC; EROA Vena Contracta Rheumatic Barlow; LVEF Dimension Threshold Surgery GDMT | — | inferred |
| `cardiology_ventricular_arrhythmias_cf` | Cardiology: Ventricular Arrhythmias ICD Therapy VT VF — Primary Prevention EF Below 35% SCD-HeFT MADIT; Amiodarone Mexiletine; VT Ablation Storm; Quinidine | — | inferred |
| `cardiology_ventricular_tachycardia_cf` | Cardiology: Ventricular Tachycardia VT and VF — Monomorphic Polymorphic Torsades; ICD Implantable Defibrillator; Amiodarone Sotalol Lidocaine; Structural Heart Disease; Catheter Ablation | — | inferred |
| `cardiology_visit_cf` | Cardiology Follow-up Visit | — | inferred |
| `cardiology_vte_management_cf` | Cardiology: Venous Thromboembolism DVT PE DOAC — Rivaroxaban EINSTEIN Apixaban AMPLIFY Warfarin; Dabigatran Edoxaban Thrombolytics IVC Filter; HITT Fondaparinux Extended Anticoagulation Wells | — | inferred |
| `cardiology_vt_management_cf` | Cardiology: Ventricular Tachycardia VT Arrhythmia — Sustained Nonsustained VT Storm Amiodarone Lidocaine; Catheter Ablation ICD Substrate Scar RVOT Idiopathic; PVC Suppression Mexiletine Sotalol PAUSE SMASH VT | — | inferred |
| `care_coordination_board_cf` | Care Coordination Board (default) | Care Coordination launch board. Reads the live form repository and lists the 9 Care Coordination forms. Pick a different specialty from the dropdow... | measured |
| `care_coordination_ccm_cf` | Care Coordination: Chronic Care Management (CCM) Monthly Note | — | inferred |
| `care_coordination_cf` | Care Coordination / Team Meeting Note | — | inferred |
| `care_gaps_cf` | Care Gaps | — | inferred |
| `caregiver_assessment_cf` | Caregiver Assessment & Burden Screening | — | inferred |
| `care_groups_cf` | Care Groups | — | inferred |
| `care_management_ccm_comprehensive_cf` | Care Management: Complex Care Coordination — CCM Monthly Note; Chronic Condition Goals Barriers; Care Team Transitions | — | inferred |
| `care_management_cf` | Care Management Program | — | inferred |
| `care_plan_cf` | Chronic Care Plan | — | inferred |
| `care_roles_cf` | Care Roles | — | inferred |
| `care_summary_cf` | Care Summary / Transition of Care | — | inferred |
| `care_team_message_cf` | Internal Care Team Message / Task | — | inferred |
| `care_teams_cf` | Care Teams (default) | Care TeamsCF v1 (legacy provider-teams.html replacement): provider care teams. Read-first over GET /api/provider-teams. v2: add/edit + member manag... | measured |
| `care_transition_cf` | Care Transition / Transfer of Care Note | — | inferred |
| `care_transition_postdischarge_cf` | Care Coordination: Post-Discharge Transition Call | — | inferred |
| `carrier_screening_cf` | Preconception / Carrier Screening Counseling | — | inferred |
| `case_management_complex_cf` | Case Management: Complex Care Management Plan | — | inferred |
| `case_management_note_cf` | Case Management Note / Care Coordination | — | inferred |
| `cataract_evaluation_cf` | Cataract Evaluation | — | inferred |
| `catheterization_report_cf` | Cardiac Catheterization Report | — | inferred |
| `ccm_enrollment_cf` | CCM Enrollment (default) | Chronic Care Management enrollment management. Live: /api/ccm/enrollments. Monthly contact tracking with CPT auto-calc (99490?20min / 99491?30min /... | measured |
| `ccm_monthly_note_cf` | CCM Monthly Note (default) | CCM Monthly Note CF v1: Chronic Care Management enrollment and monthly contact tracking. CPT 99490 (?20 min/month), 99491 (?30 min), 99487 (?60 min... | measured |
| `cdie_rules_cf` | Documentation Rules (default) | Clinical Documentation Intelligence Engine rule editor — dogfooded: a configurable form that edits the rules deciding which documentation the eng... | measured |
| `cds_alert_cf` | Clinical Decision Support Alert | — | inferred |
| `cds_rules_cf` | Alert Rules | — | inferred |
| `celiac_disease_cf` | Celiac Disease / Malabsorption Management Visit | — | inferred |
| `cervical_cancer_screening_cf` | Cervical Cancer Screening & Colposcopy Visit | — | inferred |
| `cf_launcher_cf` | Form Launcher (default) | Dynamic Forms Launcher — reads the form repository catalog (/api/form-configurations?catalog=1) and launches any nav-stamped form's UI. Dogfooded... | measured |
| `charge_capture_cf` | Charge Automation | — | inferred |
| `charge_master_cf` | Charge Master | Charge MasterCF v1.1: full fee-schedule editing - create, edit (detail prefills from the clicked row; the API is list-only), and the write contract... | measured |
| `charge_optimization_cf` | Charge Optimization | — | inferred |
| `charge_review_cf` | Charge Review | — | inferred |
| `charge_review_workqueue_cf` | Charge Review (default) | Charge Review worklist CF (ECW charge review / encounters pending charge capture before claim). Practice-scoped register over the existing /api/cha... | measured |
| `charge_review_wq_cf` | Charge Review (default) | Charge Review worklist CF (ECW charge review / encounters pending charge capture before claim). Practice-scoped register over the existing /api/cha... | measured |
| `chart_prep_cf` | Pre-Visit Chart Preparation | Pre-visit chart prep tasks — outstanding labs/imaging/referrals, prior auth, meds/allergy/care-plan review, insurance verification, copay/balance... | measured |
| `check_in_cf` | Patient Check-In | Check-InCF v2 (DLPCF screen 3, demo step 3): front-desk check-in with one-click status transitions (PUT {status}). v2 adds headerSummary/workflow/b... | measured |
| `checkin_cf` | Check-In (default) | Check-InCF v1 (DLPCF screen 3, demo step 3): the front-desk check-in surface. The list is TODAY's schedule (the appointments API defaults to today ... | measured |
| `checkout_cf` | Checkout | CheckoutCF v2 (DLPCF screen 4, demo step 7): checkout surface over today schedule. Complete Visit (PUT status=completed) + Collect Payment (POST /a... | measured |
| `chf_management_cf` | Congestive Heart Failure (CHF) Management Visit | — | inferred |
| `chiropractic_cf` | Chiropractic (default) | Chiropractic evaluations including postural analysis, spinal ROM, orthopedic tests, and adjustment visit records. | measured |
| `chronic_care_management_cf` | Chronic Care Management (CCM) Monthly Note | — | inferred |
| `chronic_disease_cf` | Chronic Disease Management | — | inferred |
| `chronic_disease_management_cf` | CDM Programs (default) | Chronic disease management enrollments (DM/HTN/CHF/COPD/CKD/Asthma). Programs: GET /api/cdm/programs?practiceId= (itemsKey=programs). Enrollments: ... | measured |
| `chronic_disease_management_visit_cf` | Chronic Disease Management Visit (Multi-Condition) | — | inferred |
| `chronic_disease_mgmt_cf` | Chronic Disease Management | — | inferred |
| `chronic_fatigue_syndrome_cf` | ME/CFS — Myalgic Encephalomyelitis / Chronic Fatigue Syndrome Visit | — | inferred |
| `chronic_liver_disease_cf` | Chronic Liver Disease / Cirrhosis Management Visit | — | inferred |
| `chronic_pain_assessment_cf` | Chronic Pain Assessment (BPI / DIRE / Opioid Risk) | — | inferred |
| `chronic_pain_management_cf` | Chronic Pain Management | — | inferred |
| `chronic_pancreatitis_cf` | Chronic Pancreatitis Management Visit | — | inferred |
| `chronic_sinusitis_cf` | Chronic Sinusitis / Rhinosinusitis Management Visit | — | inferred |
| `ckd_management_cf` | Chronic Kidney Disease (CKD) Management Visit | — | inferred |
| `claim_diagnoses_cf` | Claim Diagnoses | — | inferred |
| `claim_exceptions_cf` | Claim Exceptions | — | inferred |
| `claim_lines_cf` | Claim Lines | — | inferred |
| `claim_resubmission_cf` | Claim Resubmission (default) | Claim resubmission and appeal tracking: CORRECTED/VOID/REBILL/APPEAL resubmission types; 6 status values (PENDING_REVIEW/SUBMITTED/APPROVED/DENIED/... | measured |
| `claim_review_cf` | Claim Review (default) | Claim ReviewCF v1 (read-only queue view over /api/workflow/claim-review with reviewer-guidance fields). Approve/route actions stay on the workflow ... | measured |
| `claims_adjustment_cf` | Claims Adjustment Request | — | inferred |
| `claims_audit_cf` | Claims Audit | — | inferred |
| `claims_bulk_cf` | Bulk Claim Actions | — | inferred |
| `claims_cf` | Claim (default) (ECW depth) | ClaimsCF v1: claim worklist search + detail read via /api/claims/{id}, plus a Submit Claim action (POST /api/claims/{id}/submit) so a created claim... | measured |
| `claim_scrub_preview_cf` | Claim Scrub Preview | — | inferred |
| `claims_import_cf` | Claims CSV Import | — | inferred |
| `claims_submission_wq_cf` | Claims Submission Queue | — | inferred |
| `claim_status_cf` | Claim Status | — | inferred |
| `claim_status_codes_cf` | Claim Status Codes (default) | Claim Status CodesCF (ECW-BI-29 / theme 15): practice-defined claim workflow statuses - code, label, assigned role, follow-up cycle days, sort orde... | measured |
| `claim_status_codes_reg_cf` | Claim Status Codes (default) | Claim Status Codes CF (ECW parity migration). Practice-scoped register over /api/claim-status-codes (zero-deploy). Sort, per-column filters, CSV. | measured |
| `claim_submission_cf` | Claim Submission & Tracking | — | inferred |
| `clinical_addendum_cf` | Clinical Note Addendum / Amendment | Late additions/corrections to existing clinical notes. GET /api/clinical-addenda?practiceId=&patientId=&encounterId=&status= (itemsKey=addenda). PO... | measured |
| `clinical_board_cf` | Clinical Board (default) | Clinical launch board. Reads the live form repository and lists the 282 Clinical forms. Pick a different specialty from the dropdown, narrow with t... | measured |
| `clinical_dictionary_cf` | Clinical Dictionary Admin | — | inferred |
| `clinical_documents_cf` | Clinical Documents (default) | The canonical clinical documents — every note, exam and form instance, with its signature and version lineage. | measured |
| `clinical_genetics_board_cf` | Clinical Genetics Board (default) | Clinical Genetics launch board. Reads the live form repository and lists the 5 Clinical Genetics forms. Pick a different specialty from the dropdow... | measured |
| `clinical_genetics_cancer_hereditary_cf` | Clinical Genetics: Hereditary Cancer Syndromes — Risk Assessment | — | inferred |
| `clinical_genetics_hereditary_cancer_cf` | Clinical Genetics: Hereditary Cancer Syndromes — BRCA, PALB2, Lynch, and Germline Testing Criteria | — | inferred |
| `clinical_genetics_hereditary_cf` | Clinical Genetics: Hereditary Cancer and Rare Disease Consultation | — | inferred |
| `clinical_genetics_metabolic_cf` | Clinical Genetics: Inborn Errors of Metabolism | — | inferred |
| `clinical_genetics_newborn_screening_cf` | Clinical Genetics: Newborn Screening — RUSP Conditions, Follow-Up Protocols, Inborn Errors of Metabolism, and Whole Exome Sequencing in Neonatology | — | inferred |
| `clinical_notes_cf` | Clinical Notes | — | inferred |
| `clinical_notes_ext_cf` | Clinical Notes (Extended) | — | inferred |
| `clinical_nutrition_board_cf` | Clinical Nutrition Board (default) | Clinical Nutrition launch board. Reads the live form repository and lists the 6 Clinical Nutrition forms. Pick a different specialty from the dropd... | measured |
| `clinical_nutrition_cf` | Nutrition Assessments (default) | Medical Nutrition Therapy assessments + follow-ups. GET /api/clinical-nutrition/assessments?practiceId=&patientId= (itemsKey=assessments). POST cre... | measured |
| `clinical_nutrition_malnutrition_cf` | Clinical Nutrition: Malnutrition Assessment and Enteral Nutrition | — | inferred |
| `clinical_order_results_cf` | Order Results | — | inferred |
| `clinical_pharmacology_anticoagulation_reversal_cf` | Clinical Pharmacology: Anticoagulation Reversal — Warfarin, DOAC, and Heparin Antidotes | — | inferred |
| `clinical_pharmacology_drug_overdose_cf` | Clinical Pharmacology/Toxicology: Drug Overdose — Antidotes and Management | — | inferred |
| `clinical_pharmacy_review_cf` | Clinical Pharmacy / MTM Review | — | inferred |
| `clinical_research_cf` | Clinical Research / Trial Enrollment | — | inferred |
| `clinical_results_escalate_cf` | Clinical Results Escalation | — | inferred |
| `clinical_tasks_cf` | Clinical Tasks | Clinical Tasks / Inbox CF (ECW Tasks, telephone encounters, action items, care-plan follow-ups). Workqueue archetype over the existing /api/clinica... | measured |
| `clinical_trial_screening_cf` | Clinical Trial Screening | — | inferred |
| `clinical_trial_visit_cf` | Clinical Trial / Research Visit Note | — | inferred |
| `clinical_visit_notes_cf` | Clinical Visit Notes (default) | Generic disease-specific visit notes (SOAP + metrics). visit_type = CF formType without _cf (e.g. diabetes_visit). GET /api/clinical-visit-notes?pr... | measured |
| `clinical_workflow_cf` | Clinical Workflow Board | — | inferred |
| `coagulation_disorder_cf` | Coagulation Disorder Management | — | inferred |
| `coding_search_cf` | Coding Reference | — | inferred |
| `coding_suggest_cf` | Coding Suggestions | — | inferred |
| `cognitive_assessment_cf` | Cognitive Assessment (Mini-Cog / MoCA) | Standardized cognitive assessments — Mini-Cog, MoCA, MMSE, SLUMS. Auto-scored with interpretation. GET /api/cognitive-assessments?practiceId=&pat... | measured |
| `colonoscopy_report_cf` | Colonoscopy Report | — | inferred |
| `colon_polyp_surveillance_cf` | Colon Polyp Surveillance / Colonoscopy Follow-up | — | inferred |
| `colorectal_anorectal_cf` | Colorectal Surgery: Anorectal Conditions | — | inferred |
| `colorectal_cancer_followup_cf` | Colorectal Cancer Surveillance / Survivorship Visit | — | inferred |
| `colorectal_cancer_management_cf` | Colorectal Cancer Management | — | inferred |
| `colorectal_ibd_followup_cf` | Colorectal / Gastroenterology: IBD Medical Management Visit | — | inferred |
| `colorectal_oncology_cf` | Colorectal Oncology (default) | Colorectal Oncology: colorectal_onc_evals (cancer type COLON/RECTAL; primary site; histology: adenocarcinoma/mucinous/signet ring cell; differentia... | measured |
| `colorectal_ostomy_management_cf` | Colorectal Surgery / WOC Nursing: Ostomy Management | — | inferred |
| `colorectal_surgery_board_cf` | Colorectal Surgery Board (default) | Colorectal Surgery launch board. Reads the live form repository and lists the 8 Colorectal Surgery forms. Pick a different specialty from the dropd... | measured |
| `colorectal_surgery_lynch_syndrome_cf` | Colorectal Surgery: Lynch Syndrome and Polyposis — MMR Testing, Surveillance, and Prophylactic Surgery | — | inferred |
| `colorectal_surgery_preop_cf` | Colorectal Surgery: Pre-Operative Evaluation | — | inferred |
| `colorectal_surgery_rectal_cancer_cf` | Colorectal Surgery: Rectal Cancer — Neoadjuvant and Surgical Planning | — | inferred |
| `compliance_evidence_cf` | Compliance Evidence | — | inferred |
| `compliance_evidence_summary_cf` | Compliance Evidence | — | inferred |
| `concussion_cf` | Concussion Management | — | inferred |
| `concussion_evaluation_cf` | Concussion / Sport-Related Head Injury Evaluation | — | inferred |
| `concussion_management_cf` | Concussion / Mild TBI Management Visit | — | inferred |
| `concussion_rehab_cf` | Concussion Rehab (default) | Concussion / Sports Concussion Rehabilitation: concussion_evaluations (eval date; clinician; injury date; mechanism of injury; loss of consciousnes... | measured |
| `consent_management_cf` | Consent Management | — | inferred |
| `consent_to_treat_cf` | Consent to Treat & Financial Agreement | — | inferred |
| `consult_note_cf` | Consult Note & Letter Generation | — | inferred |
| `contraception_counseling_cf` | Contraception Counseling and Management | — | inferred |
| `controlled_rx_policy_cf` | Controlled Rx Policy | — | inferred |
| `controlled_substance_agreement_cf` | Controlled Substance Treatment Agreement | — | inferred |
| `conversation_cf` | AI Assistant | — | inferred |
| `copd_exacerbation_cf` | COPD Exacerbation Assessment | — | inferred |
| `copilot_chat_cf` | Copilot Chat | — | inferred |
| `cpap_followup_cf` | CPAP / PAP Therapy Follow-Up | — | inferred |
| `cpt_charge_entry_cf` | CPT Charge Entry / Coding | — | inferred |
| `critical_care_aki_management_cf` | Critical Care: AKI in the ICU — KDIGO Staging, Contrast-Associated AKI Prevention, CRRT vs. IHD, and Medication Dosing Adjustment | — | inferred |
| `critical_care_ards_management_cf` | Critical Care: ARDS — Lung-Protective Ventilation and Adjuncts | — | inferred |
| `critical_care_ards_mechanical_ventilation_cf` | Critical Care: ARDS Acute Respiratory Distress Syndrome — Berlin Definition; Lung-Protective Ventilation LPV; Low TV 6 mL/kg IBW; PEEP; Plateau Pressure; Prone Positioning; Neuromuscular Blockade; Recruitment; Inhaled NO; ECMO Refractory | — | inferred |
| `critical_care_board_cf` | Critical Care Board (default) | Critical Care launch board. Reads the live form repository and lists the 16 Critical Care forms. Pick a different specialty from the dropdown, narr... | measured |
| `critical_care_consult_cf` | Critical Care Consult Note | — | inferred |
| `critical_care_delirium_cf` | Critical Care: Delirium ICU — CAM-ICU Assessment; ICDSC; Hypoactive Hyperactive Mixed; ABCDEF Bundle; RASS Sedation Scale; Avoid Benzodiazepines; Haloperidol Quetiapine; PICS Post-Intensive Care Syndrome; Dexmedetomidine; Non-Pharmacologic | — | inferred |
| `critical_care_mechanical_ventilation_cf` | Critical Care: Mechanical Ventilation — Lung Protective Strategy, ARDS Berlin Criteria, Liberation, and NIV Selection | — | inferred |
| `critical_care_nutrition_cf` | Critical Care: ICU Nutrition — ASPEN Guidelines, Early Enteral Nutrition, Parenteral Nutrition Indications, Refeeding Syndrome, and Indirect Calorimetry | — | inferred |
| `critical_care_sedation_delirium_cf` | Critical Care: Sedation, Analgesia, and ICU Delirium (ABCDEF Bundle) | — | inferred |
| `critical_care_sepsis_ards_cf` | Critical Care: Sepsis Septic Shock Surviving Sepsis Campaign — Hour-1 Bundle Lactate Blood Cultures Broad-Spectrum Abx; Norepinephrine MAP 65 Vasopressin Hydrocortisone SOFA; ARDS Berlin Prone PROSEVA Lung-Protective ECMO EOLIA | — | inferred |
| `critical_care_sepsis_cf` | Critical Care: Sepsis Septic Shock — Sepsis-3 SOFA; Norepinephrine Vasopressin; Hydrocortisone Refractory; Bundles; Cultures Before Abx; Lactate; Balanced Crystalloid LR; Procalcitonin Duration | — | inferred |
| `critical_care_sepsis_management_cf` | Critical Care: Sepsis Management — Hour-1 Bundle SSC; Norepinephrine Vasopressor; Broad Antibiotics 1 Hour; Lactate Clearance; Balanced Crystalloid SMART; Vasopressin Add-On; Hydrocortisone Refractory Shock; Corticosteroids APROCCHSS; PCT De-escalation | — | inferred |
| `ct_abdomen_pelvis_report_cf` | CT Abdomen and Pelvis Structured Report | — | inferred |
| `ct_chest_report_cf` | CT Chest Structured Report | — | inferred |
| `custom_demographics_cf` | Custom Demographics Fields | — | inferred |
| `cystic_fibrosis_cf` | Cystic Fibrosis Clinic Visit | — | inferred |
| `dashboard_cf` | Claims Dashboard | — | inferred |
| `data_quality_cf` | Data Quality & Remediation | — | inferred |
| `debug_db_cf` | Database Debug Stats | — | inferred |
| `delirium_assessment_cf` | Delirium Assessment and Management | — | inferred |
| `dementia_cf` | Dementia and Memory Clinic | — | inferred |
| `demographics_log_cf` | Demographics Audit Log | — | inferred |
| `demographic_updates_cf` | Demographic Update Requests (default) | Admin workqueue for patient-portal-submitted demographic update requests (ECW-FO-5). Admins review, approve, or reject changes before they are appl... | measured |
| `denial_cf` | Denials | — | inferred |
| `denials_cf` | Denials | DenialsCF (DN-1, P1 demo path, full workqueue): practice-wide denial resolution queue over /api/denials. Sortable+filterable grid with payer/code/c... | measured |
| `dermatology_acne_cf` | Dermatology: Acne Vulgaris Management | — | inferred |
| `dermatology_acne_rosacea_cf` | Dermatology: Acne Vulgaris and Rosacea — Comedonal Papular Nodular Cystic; Retinoids Adapalene Tretinoin; Benzoyl Peroxide; Doxycycline; Isotretinoin iPledge; Spironolactone; Rosacea Subtypes ETR PPR Phymatous; Metronidazole Ivermectin Brimonidine | — | inferred |
| `dermatology_acne_treatment_cf` | Dermatology: Acne — Mild Topical Adapalene BPO; Moderate Add Doxycycline; Severe Isotretinoin iPLEDGE Two Contraceptive Methods; Hormonal OCP Spironolactone; Maintenance Retinoid; No Antibiotic Monotherapy; Fungal Folliculitis Ketoconazole | — | inferred |
| `dermatology_acne_vulgaris_cf` | Dermatology: Acne Vulgaris Comedonal Inflammatory — Isotretinoin Accutane iPLEDGE; Doxycycline Clindamycin; Adapalene BPO Tretinoin; Spironolactone; Hormonal Acne | — | inferred |
| `dermatology_atopic_dermatitis_cf` | Dermatology: Atopic Dermatitis AD Eczema — Dupilumab Tralokinumab; JAK Inhibitors; Abrocitinib Upadacitinib; EASI IGA; Crisaborole Emollients Cyclosporine | — | inferred |
| `dermatology_atopic_dermatitis_depth_cf` | Dermatology: Atopic Dermatitis Depth — Filaggrin Barrier Defect, Th2/IL-4/IL-13 Inflammation, Dupilumab/Tralokinumab/Lebrikizumab Biologics, JAK Inhibitors Upadacitinib/Abrocitinib, Topical Ruxolitinib, and Stepwise Care | — | inferred |
| `dermatology_board_cf` | Dermatology Board (default) | Dermatology launch board. Reads the live form repository and lists the 34 Dermatology forms. Pick a different specialty from the dropdown, narrow w... | measured |
| `dermatology_bullous_diseases_cf` | Dermatology: Autoimmune Bullous Diseases — Pemphigus Vulgaris vs. Bullous Pemphigoid, Rituximab, Omalizumab, DIF Patterns, and Nikolsky Sign | — | inferred |
| `dermatology_cf` | Dermatology (default) | Dermatology: lesion catalog (ABCDE criteria, anatomy, morphology), biopsy tracking with pathology results (Breslow/Clark/margins), NB-UVB/PUVA phot... | measured |
| `dermatology_ctcl_mycosis_fungoides_cf` | Dermatology: Cutaneous T-Cell Lymphoma — Mycosis Fungoides ISCL/EORTC Staging, Sezary Syndrome Blood Involvement, Skin-Directed vs. Systemic Therapies (Mogamulizumab MAVORIC, Brentuximab Vedotin, Romidepsin), and Allogeneic SCT | — | inferred |
| `dermatology_followup_cf` | Dermatology Follow-up Visit | — | inferred |
| `dermatology_hidradenitis_suppurativa_cf` | Dermatology: Hidradenitis Suppurativa HS Hurley Stage I-III — Adalimumab Humira PIONEER I-II; Bimekizumab BE HEARD; Secukinumab; Clindamycin+Rifampin; Doxycycline; Wide Excision; Spironolactone Hormonal; Weight Loss | — | inferred |
| `dermatology_inpatient_consult_cf` | Dermatology: Inpatient Consult — Serious Skin Disorders | — | inferred |
| `dermatology_melanoma_cf` | Dermatology: Melanoma Skin Cancer ABCDE Criteria — Breslow Depth Clark Level; Sentinel Node Biopsy; Nivolumab Pembrolizumab BRAF MEK; Wide Local Excision; Staging TNM | — | inferred |
| `dermatology_melanoma_management_cf` | Dermatology: Melanoma Surveillance Management — ABCDE Breslow Sentinel Node Staging; Immunotherapy Targeted BRAF MEK; Pembrolizumab Nivolumab Dabrafenib | — | inferred |
| `dermatology_melanoma_metastatic_cf` | Dermatology/Oncology: Metastatic Melanoma — BRAF V600E 50%, Pembrolizumab/Nivolumab First-Line Wild-Type, Ipilimumab Plus Nivolumab (CheckMate 067 OS 72% at 7.5 Years), Dabrafenib Plus Trametinib BRAF+ (COMBI-d/v), and CTLA4-PD1 Combination vs. Sequential | — | inferred |
| `dermatology_melanoma_staging_cf` | Dermatology: Melanoma — ABCDE Criteria, Breslow Depth, Sentinel Lymph Node Biopsy, and Immunotherapy | — | inferred |
| `dermatology_melanoma_surveillance_cf` | Dermatology: Melanoma Surveillance and Survivorship — ABCDE Dermoscopy Breslow Depth; Sentinel Node SLNB Stage AJCC; Immunotherapy Adjuvant Monitoring | — | inferred |
| `dermatology_pemphigus_bullous_cf` | Dermatology: Autoimmune Blistering Disorders — Pemphigus Vulgaris (Desmoglein 1/3), Bullous Pemphigoid (BP180/BP230), Rituximab PEMPHIX Trial, Dupilumab for BP, and Dapsone for DH | — | inferred |
| `dermatology_pemphigus_vulgaris_cf` | Dermatology: Pemphigus Vulgaris — Anti-DSG3 Oral Mucosal First; Anti-DSG1 Skin; DIF Intercellular IgG; Nikolsky Sign; Rituximab PEMPHIX 89% Remission; Prednisone Taper; MMF Azathioprine Steroid-Sparing; IVIG Rescue; Paraneoplastic Thymoma/Lymphoma | — | inferred |
| `dermatology_psoriasis_biologic_cf` | Dermatology: Psoriasis Biologics — IL-17, IL-23, TNF Selection, PASI Targets, and Psoriatic Arthritis Co-Management | — | inferred |
| `dermatology_psoriasis_biologics_cf` | Dermatology: Moderate-Severe Plaque Psoriasis Biologics — IL-17 (Secukinumab/Ixekizumab/Bimekizumab); IL-23 (Guselkumab/Risankizumab/Tildrakizumab); Ustekinumab IL-12/23; Anti-TNF; Deucravacitinib TYK2 Oral; PASI 90-100 Target; PsA Overlap | — | inferred |
| `dermatology_psoriasis_cf` | Dermatology: Psoriasis Plaque PASI BSA IGA — Secukinumab Ixekizumab IL-17; Guselkumab Risankizumab IL-23; Methotrexate Cyclosporine Phototherapy | — | inferred |
| `dermatology_psoriasis_depth_cf` | Dermatology: Psoriasis — IL-17 vs. IL-23 Inhibitor Selection, PASI Scoring, Biologics Comparison (Secukinumab, Ixekizumab, Risankizumab, Guselkumab), and Psoriatic Arthritis | — | inferred |
| `dermatology_psoriasis_management_cf` | Dermatology: Psoriasis Management — PASI BSA Severity Score; Topical Phototherapy Biologic Systemic; Metabolic Psoriatic Arthritis Screen | — | inferred |
| `dermatology_psoriasis_psa_cf` | Dermatology: Psoriasis PsA IL-17 IL-23 PASI BSA DLQI — Secukinumab ERASURE Ixekizumab Bimekizumab BE VIVID; Guselkumab VOYAGE Risankizumab UltIMMa Deucravacitinib; Upadacitinib SELECT-PsA Apremilast PDE4 Methotrexate | — | inferred |
| `dermatology_psoriasis_systemic_cf` | Dermatology: Psoriasis Systemic Treatment — IL-17 IL-23 TNF Secukinumab Ixekizumab; Risankizumab Guselkumab Bimekizumab; Methotrexate Apremilast PASI BSA PGA | — | inferred |
| `dermatology_rosacea_cf` | Dermatology: Rosacea Erythematotelangiectatic Papulopustular — Azelaic Ivermectin Brimonidine; Doxycycline Oracea; Metronidazole Gel; Phymatous Demodex; Laser Triggers | — | inferred |
| `dermatology_skin_cancer_cf` | Dermatology: Skin Cancer Evaluation (Melanoma / NMSC) | — | inferred |
| `dermatology_visit_cf` | Dermatology / Skin Visit | — | inferred |
| `developmental_screening_cf` | Developmental / Autism Screening | — | inferred |
| `device_profiles_cf` | Device Profiles | — | inferred |
| `diabetes_foot_exam_cf` | Comprehensive Diabetic Foot Exam | — | inferred |
| `diabetes_management_cf` | Diabetes Management | — | inferred |
| `diabetes_nutrition_cf` | Diabetes Medical Nutrition Therapy | — | inferred |
| `diabetes_visit_cf` | Diabetes Management Visit | — | inferred |
| `diabetic_foot_care_cf` | Diabetic Foot Care / Podiatry Assessment | — | inferred |
| `diabetic_retinopathy_cf` | Diabetic Retinopathy / Ophthalmic Screening Visit | — | inferred |
| `diagnostic_orders_cf` | Diagnostic Orders | — | inferred |
| `dialysis_access_cf` | Dialysis Access Assessment | — | inferred |
| `dietitian_cf` | Nutrition Therapy (default) | Medical Nutrition Therapy (MNT / Dietitian): mnt_evaluations (eval date; dietitian; referral reason; referral source; primary diagnosis; ICD-10 cod... | measured |
| `disability_fmla_cf` | Disability / FMLA Documentation | — | inferred |
| `discharge_instructions_cf` | Discharge / Visit Instructions | Post-visit patient instructions (AVS). GET /api/discharge-instructions?practiceId=&patientId=&encounterId=. POST create. GET/PUT/{id}. Actions: sig... | measured |
| `dme_order_cf` | Durable Medical Equipment (DME) Order | Durable Medical Equipment orders (wheelchair, walker, CPAP, etc.) via unified clinical orders API. GET /api/clinical-orders?practiceId=&orderType=D... | measured |
| `doc_acute_visit_cf` | Acute / Sick Visit | Same-day acute complaint visit. Composed from the shared module library. | measured |
| `doc_aesthetic_consultation_cf` | Aesthetic Consultation | Cosmetic consultation: history, skin assessment, photography, plan and quote. Composed from the shared module library. | measured |
| `doc_annual_wellness_cf` | Annual Wellness Visit | Medicare/commercial annual wellness visit. Composed from the shared module library. | measured |
| `doc_body_contouring_cf` | Body Contouring | Body Contouring — composed from the shared module library. | measured |
| `doc_chemical_peel_cf` | Chemical Peel | Chemical Peel — composed from the shared module library. | measured |
| `doc_chronic_disease_cf` | Chronic Disease Follow-Up | Chronic condition follow-up (diabetes, hypertension, CHF, COPD). Composed from the shared module library. | measured |
| `doc_complication_visit_cf` | Complication Visit | Complication Visit — composed from the shared module library. | measured |
| `doc_dermal_filler_treatment_cf` | Dermal Filler Treatment | Dermal Filler Treatment — composed from the shared module library. | measured |
| `doc_energy_device_treatment_cf` | Energy Device Treatment | Laser/IPL/RF session: Fitzpatrick-driven settings, device parameters, region mapping, aftercare. Composed from the shared module library. | measured |
| `doc_good_faith_exam_cf` | Good Faith Exam | Good Faith Exam — the examination that authorises cosmetic treatment. | measured |
| `doc_hair_restoration_cf` | Hair Restoration | Hair Restoration — composed from the shared module library. | measured |
| `doc_hematology_itp_management_cf` | ITP Management | ITP Management documentation template (Hematology). Composed from the shared module library; specialty content consolidated from 4 legacy template(s). | measured |
| `doc_infectious_disease_hiv_care_visit_cf` | HIV Care Visit | HIV Care Visit documentation template (Infectious Disease). Composed from the shared module library; specialty content consolidated from 5 legacy t... | measured |
| `doc_microneedling_treatment_cf` | Microneedling (± PRP) | Microneedling (± PRP) — composed from the shared module library. | measured |
| `doc_nephrology_ckd_management_cf` | CKD Management | CKD Management documentation template (Nephrology). Composed from the shared module library; specialty content consolidated from 4 legacy template(s). | measured |
| `doc_neurology_epilepsy_management_cf` | Epilepsy Management | Epilepsy Management documentation template (Neurology). Composed from the shared module library; specialty content consolidated from 6 legacy templ... | measured |
| `doc_neurology_parkinson_disease_cf` | Parkinson Disease | Parkinson Disease documentation template (Neurology). Composed from the shared module library; specialty content consolidated from 5 legacy templat... | measured |
| `doc_neuromodulator_treatment_cf` | Neuromodulator Treatment | Botox/Dysport treatment record: consent, before photos, injection mapping, product lot, aftercare. Composed from the shared module library. | measured |
| `doc_rheumatology_gout_management_cf` | Gout Management | Gout Management documentation template (Rheumatology). Composed from the shared module library; specialty content consolidated from 4 legacy templa... | measured |
| `doc_sports_medicine_concussion_protocol_cf` | Concussion Protocol | Concussion Protocol documentation template (Sports Medicine). Composed from the shared module library; specialty content consolidated from 4 legacy... | measured |
| `documentation_engine_quality_cf` | Engine Quality (default) | How well the Documentation Inference Engine is deciding — what clinicians accept, and what they reject. | measured |
| `documentation_recommendations_cf` | Documentation Intelligence (default) | What the Documentation Inference Engine decided this visit needs, and why. | measured |
| `document_folders_cf` | Document Folders | — | inferred |
| `document_management_cf` | Patient Document Management | — | inferred |
| `documents_board_cf` | Documents Board (default) | Documents launch board. Reads the live form repository and lists the 6 Documents forms. Pick a different specialty from the dropdown, narrow with t... | measured |
| `documents_cf` | Documents | DocumentsCF v1 (legacy documents.html replacement): the practice document library. Read-first over GET /api/documents (data.documents). v2: upload,... | measured |
| `doc_weight_management_visit_cf` | Weight Management Visit | Weight Management Visit — composed from the shared module library. | measured |
| `doc_wellness_therapy_cf` | IV / Wellness Therapy | IV / Wellness Therapy — composed from the shared module library. | measured |
| `dot_phrases_cf` | Dot Phrases / Macros | — | inferred |
| `dot_physical_cf` | DOT Commercial Driver Physical Examination | — | inferred |
| `drug_allergy_evaluation_cf` | Drug Allergy / Adverse Drug Reaction Evaluation | — | inferred |
| `drug_interactions_cf` | Drug Interaction Overrides | — | inferred |
| `dsme_cf` | DSME / Diabetes Education (default) | Diabetes Self-Management Education (DSME/DSMES): dsme_programs (diabetes type T1DM/T2DM/LADA/GDM/MODY/PRE-DIABETES; referral date; educator; referr... | measured |
| `dyspnea_palliative_cf` | Palliative Dyspnea Management | — | inferred |
| `eating_disorder_assessment_cf` | Eating Disorder Assessment | — | inferred |
| `eating_disorder_cf` | Eating Disorder Evaluation (EDE-Q / EAT-26) | — | inferred |
| `ecg_cf` | ECG / EKG Interpretation | — | inferred |
| `ecg_interpretation_cf` | ECG / EKG Interpretation | — | inferred |
| `edi_cf` | EDI Submissions | EDICF v1 (read-only): EDI submission history. Column orField fallbacks cover camel/snake until staging carries rows to pin the shape. | measured |
| `edi_queue_cf` | EDI Queue (default) | EDI QueueCF v1 (legacy edi-queue.html replacement): the outbound EDI transmission queue. Read-first over GET /api/edi-queue. v2: retry/hold verbs. | measured |
| `elder_abuse_screening_cf` | Elder Abuse and Neglect Screening | — | inferred |
| `eligibility_benefit_browser_cf` | Eligibility Benefit Browser (271) | 271 Benefit Browser - copay/deductible/coinsurance by X12 service category (ECW-BI-20/21). Shows most recent structured benefit breakdown for patie... | measured |
| `eligibility_cf` | Eligibility (default) | EligibilityCF v2.2 (ECW-C theme 3): run a new 270 check (POST /check), REAL detail read (GET /{id} via the new read.unwrapKey - incl. X12 TRN + raw... | measured |
| `eligibility_compare_cf` | Eligibility Demographics Compare | — | inferred |
| `eligibility_svc_map_cf` | Eligibility Svc Map | — | inferred |
| `emergency_cardiac_arrest_acls_cf` | Emergency: Cardiac Arrest ACLS — VF pVT Shockable Defibrillation; CPR 30:2 Push Hard Fast; Epinephrine Q3-5M; Amiodarone Lidocaine; PEA Asystole Non-Shockable; Reversible H Hs Ts Causes; ROSC Post-Arrest TTM Hypothermia; Cath Lab STEMI | — | inferred |
| `emergency_chest_pain_cf` | Emergency Department: Chest Pain Evaluation | — | inferred |
| `emergency_department_cf` | Emergency Department Visit Note | — | inferred |
| `emergency_dyspnea_cf` | Emergency Department: Acute Dyspnea Evaluation | — | inferred |
| `emergency_hypertensive_crisis_cf` | Emergency: Hypertensive Crisis — End-Organ Damage vs Urgency; BP 25 pct Hour 1; Nicardipine Labetalol Nitroprusside Clevidipine; Aortic Dissection Esmolol 100 Target; Encephalopathy PRES; Eclampsia MgSO4 Hydralazine; Cocaine Phentolamine | — | inferred |
| `emergency_medicine_acute_stroke_cf` | Emergency Medicine: Acute Stroke Management — tPA Alteplase Thrombectomy NIHSS; LVO Penumbra ASPECTS CT Perfusion; Tenecteplase Door-to-Needle Telestroke | — | inferred |
| `emergency_medicine_aortic_dissection_cf` | Emergency Medicine: Aortic Dissection — Stanford Classification, Imaging Strategy, Blood Pressure and Heart Rate Targets, and Type A Emergent Surgery | — | inferred |
| `emergency_medicine_board_cf` | Emergency Medicine Board (default) | Emergency Medicine launch board. Reads the live form repository and lists the 16 Emergency Medicine forms. Pick a different specialty from the drop... | measured |
| `emergency_medicine_hemorrhagic_stroke_cf` | Emergency Medicine: Intracerebral Hemorrhage — Blood Pressure Control, ICH Score, and Surgical Criteria | — | inferred |
| `emergency_medicine_sepsis_protocol_cf` | Emergency Medicine: Sepsis — Hour-1 Bundle, Antibiotics, and Vasopressors | — | inferred |
| `emergency_medicine_sepsis_resuscitation_cf` | Emergency Medicine: Sepsis Resuscitation — Sepsis-3 Criteria, Hour-1 Bundle, Vasopressor Choice, and Source Control | — | inferred |
| `emergency_medicine_stroke_code_cf` | Emergency Medicine: Acute Stroke Code — tPA and Thrombectomy | — | inferred |
| `emergency_medicine_toxicology_cf` | Emergency Medicine: Toxicology and Overdose Management | — | inferred |
| `emergency_medicine_trauma_cf` | Emergency Medicine: Major Trauma — Primary Survey and Resuscitation | — | inferred |
| `emergency_post_cardiac_arrest_cf` | Emergency Medicine: Post-Cardiac Arrest Care — Targeted Temperature Management TTM Hypothermia; ROSC Return Of Spontaneous Circulation; Coronary Angiography PCI VF STEMI; TTM 33-36 C; Neuroprognostication EEG SSEP CT MRI; Withdrawal Life Support | — | inferred |
| `emergency_sepsis_cf` | Emergency: Sepsis / Septic Shock Evaluation | — | inferred |
| `emergency_stroke_cf` | Emergency: Stroke / TIA Evaluation | — | inferred |
| `emergency_toxicology_cf` | Emergency Medicine: Toxicology Overdose — Opioid Naloxone; Acetaminophen APAP NAC Rumack-Matthew; Aspirin Salicylate; Digoxin Fab; TCA Sodium Bicarbonate QRS Widening; Benzodiazepine; Lithium; Carbon Monoxide; Methanol Ethylene Glycol Fomepizole | — | inferred |
| `encounter_assessment_cf` | Assessment & Clinical Notes | — | inferred |
| `encounter_checkout_cf` | Encounter Checkout | — | inferred |
| `encounter_cohort_cf` | Lookup Encounters | — | inferred |
| `encounter_em_coding_cf` | E&M Coding Assist | — | inferred |
| `encounter_hpi_cf` | History of Present Illness (HPI) | — | inferred |
| `encounter_physical_exam_cf` | Encounter Physical Examination | — | inferred |
| `encounter_ros_cf` | Review of Systems (ROS) | — | inferred |
| `encounter_smart_forms_cf` | Smart Screeners (PHQ / GAD / AUDIT-C) | — | inferred |
| `encounters_register_cf` | Encounters | — | inferred |
| `endo_adrenal_insufficiency_cf` | Endocrinology: Adrenal Insufficiency Management | — | inferred |
| `endo_calcium_disorders_cf` | Endocrinology: Calcium Disorders (Hypercalcemia / Hypocalcemia) | — | inferred |
| `endocarditis_management_cf` | Infective Endocarditis Management | — | inferred |
| `endocrinology_acromegaly_cf` | Endocrinology: Acromegaly Growth Hormone Excess IGF-1 — Pituitary GH Adenoma; Octreotide Lanreotide Pegvisomant; OGTT GH Suppression; Transsphenoidal Surgery; Soft Tissue Cardiomegaly | — | inferred |
| `endocrinology_acromegaly_depth_cf` | Endocrinology: Acromegaly — IGF-1 Biochemical Criteria, Somatostatin Analogues, Pegvisomant, Pasireotide, Pituitary Surgery Outcomes, and Comorbidity Surveillance | — | inferred |
| `endocrinology_addison_disease_cf` | Endocrinology: Addison Disease Primary Adrenal Insufficiency — ACTH Stimulation Cortisol Low; Autoimmune Tuberculosis; Hydrocortisone Fludrocortisone; Adrenal Crisis Emergency; Aldosterone Deficiency; Hyperpigmentation; Stress Dosing Sick Day Rules | — | inferred |
| `endocrinology_adrenal_crisis_cf` | Endocrinology: Adrenal Crisis and Pheochromocytoma | — | inferred |
| `endocrinology_adrenal_cushing_cf` | Endocrinology: Adrenal Insufficiency PAI Addison Cushing — Hydrocortisone Fludrocortisone; ACTH Stimulation Test; Pasireotide Cabergoline Metyrapone Osilodrostat; UFC 24h Midnight Salivary; Bilateral Adrenalectomy; Crisis | — | inferred |
| `endocrinology_adrenal_disorders_cf` | Endocrinology: Cushing Syndrome Adrenal Insufficiency — UFC 24h DST LNSC IPSS Osilodrostat Metyrapone Mifepristone; Ectopic ACTH Adrenalectomy Adrenal Carcinoma ETO Mitotane; Addison Cosyntropin Hydrocortisone Sick Day Rules Crisis | — | inferred |
| `endocrinology_adrenal_incidentaloma_cf` | Endocrinology: Adrenal Incidentaloma Evaluation — Hounsfield CT Size Washout; Cortisol Aldosterone Catecholamine; Adrenalectomy Surveillance Protocol | — | inferred |
| `endocrinology_adrenal_insufficiency_cf` | Endocrinology: Adrenal Insufficiency Addison Primary — Hydrocortisone Fludrocortisone Replacement; ACTH Stimulation Test Stress Dosing Sick Day; 21-Hydroxylase Antibody CT Adrenal | — | inferred |
| `endocrinology_adrenal_pheochromocytoma_cf` | Endocrinology: Adrenal Incidentaloma Pheochromocytoma — Plasma Metanephrines; 24H Urinary Catecholamines; Alpha Phenoxybenzamine Before Beta; Surgical Resection; MEN2 RET; VHL; SDH; Cushing CT-Guided Biopsy Contraindicated; Under 4cm Low Risk | — | inferred |
| `endocrinology_board_cf` | Endocrinology Board (default) | Endocrinology launch board. Reads the live form repository and lists the 62 Endocrinology forms. Pick a different specialty from the dropdown, narr... | measured |
| `endocrinology_cf` | Endocrinology (default) | Endocrinology: diabetes management (A1C/glucose), thyroid (TSH/T4/T3/antibodies), adrenal (cortisol/ACTH/DHEA-S), bone density (DEXA), CGM summarie... | measured |
| `endocrinology_cushings_syndrome_cf` | Endocrinology: Cushing Syndrome — UFC 24H Urine Cortisol; Late Night Salivary Cortisol; 1mg Dexamethasone Suppression; Pituitary ACTH-Dependent; Adrenal; Ectopic SCLC; Ketoconazole Metyrapone; Pituitary Surgery; Adrenalectomy; IPSS Sampling | — | inferred |
| `endocrinology_cushing_syndrome_cf` | Endocrinology: Cushing Syndrome Hypercortisolism ACTH-Dep — Transsphenoidal; UFC 24H; Late-Night Salivary; IPSS; Mifepristone Korlym; Pasireotide; Ketoconazole; Metyrapone; Adrenalectomy; Osilodrostat Isturisa | — | inferred |
| `endocrinology_hashimoto_hypothyroidism_cf` | Endocrinology: Hashimoto Thyroiditis and Hypothyroidism — TPO-Ab 95%, Levothyroxine 1.6 mcg/kg/day, TSH Target 0.5-4.5, Subclinical Treatment Thresholds, Pregnancy TSH Under 2.5 First Trimester | — | inferred |
| `endocrinology_hyperaldosteronism_cf` | Endocrinology: Primary Hyperaldosteronism Conn Syndrome — ARR Aldosterone Renin Ratio; Adrenal CT AVS; Spironolactone Eplerenone; Adrenalectomy Unilateral; Resistant Hypertension | — | inferred |
| `endocrinology_hyperlipidemia_advanced_cf` | Endocrinology: Advanced Dyslipidemia — PCSK9 Inhibitors, Inclisiran, Bempedoic Acid, Ezetimibe Stacking, and Familial Hypercholesterolemia Cascade Testing | — | inferred |
| `endocrinology_hyperparathyroidism_cf` | Endocrinology: Hyperparathyroidism Primary Secondary — PTH Calcium; Sestamibi Scan; Parathyroidectomy; Cinacalcet Calcimimetic; Denosumab; Vitamin D Deficiency Tertiary Dialysis | — | inferred |
| `endocrinology_hyperthyroidism_cf` | Endocrinology: Hyperthyroidism Graves Disease — TSH Suppressed Free T4 Elevated; RAIU Scan; Methimazole PTU Antithyroid; Radioactive Iodine RAI; Thyroidectomy; Beta-Blocker Propranolol Symptom Relief; Thyroid Storm; Ophthalmopathy; TRAb Antibody | — | inferred |
| `endocrinology_hypogonadism_testosterone_cf` | Endocrinology: Male Hypogonadism Testosterone Deficiency — TRT Injection Gel Patch Intranasal; FSH LH; Klinefelter XXY; Clomiphene; HCG; Monitoring PSA; Hematocrit; Estradiol; ADAM Questionnaire; AMS | — | inferred |
| `endocrinology_hypoparathyroidism_cf` | Endocrinology: Hypoparathyroidism — Post-Surgical vs. Autoimmune vs. Genetic Causes, Hypocalcemia Management (IV Calcium, Active Vitamin D), Palovarotene/PTH Replacement (Natpara/Yorvipath), and Hypercalcemia Workup | — | inferred |
| `endocrinology_hypothyroidism_cf` | Endocrinology: Hypothyroidism — TSH Over 4.5; Levothyroxine 1.6 mcg/kg QAM; Titrate TSH 0.5-2.5; Subclinical Over 10 Treat; Hashimoto Anti-TPO; Pregnancy TSH Under 2.5; Central Hypothyroidism Free T4; Myxedema Coma ICU T3+T4 | — | inferred |
| `endocrinology_hypothyroidism_thyroid_nodule_cf` | Endocrinology: Hypothyroidism Thyroid Nodule TSH T4 — Levothyroxine 1.6mcg/kg Hashimoto TPO Subclinical Overt; FNA TI-RADS Bethesda I-VI Papillary RAI TSH Suppression; ATA Risk AFTN Postpartum Amiodarone Nonthyroidal Illness | — | inferred |
| `endocrinology_men_syndromes_cf` | Endocrinology: MEN Syndromes — MEN1 (Wermer), MEN2A/2B, MEN4, RET Proto-oncogene, Prophylactic Thyroidectomy Timing, and ZES/Gastrinoma | — | inferred |
| `endocrinology_metabolic_syndrome_cf` | Endocrinology: Metabolic Syndrome — NCEP ATP III Criteria and CV Risk Reduction | — | inferred |
| `endocrinology_obesity_bariatric_cf` | Endocrinology: Obesity Bariatric Medicine BMI — Semaglutide Tirzepatide Wegovy Zepbound GLP-1; RYGB Sleeve Gastrectomy SURMOUNT Orlistat; Naltrexone Bupropion Contrave AOM Weight Loss | — | inferred |
| `endocrinology_obesity_management_cf` | Endocrinology/Primary Care: Obesity Management — BMI 30; GLP-1 Agonist Semaglutide Ozempic Wegovy Tirzepatide; Lifestyle Behavioral; Bariatric Surgery Roux-en-Y Sleeve; Metabolic Syndrome; Sleep Apnea; Cardiovascular Risk Reduction | — | inferred |
| `endocrinology_obesity_medical_cf` | Endocrinology: Medical Management of Obesity — BMI Assessment, GLP-1/GIP Agonists, and Adiposity-Based Chronic Disease Framework | — | inferred |
| `endocrinology_obesity_medicine_cf` | Endocrinology: Obesity Medicine — Semaglutide STEP SELECT 20% MACE; Tirzepatide SURMOUNT -20.9%; Phentermine-Topiramate; Naltrexone-Bupropion; Roux-en-Y vs Sleeve STAMPEDE; Lifestyle 5-7% Weight Loss; GLP-1 Cardiorenal Benefits | — | inferred |
| `endocrinology_obesity_weight_cf` | Endocrinology: Obesity BMI Overweight 25-30 Obese 30-Plus — Semaglutide Wegovy 2.4mg STEP 1 15%; Tirzepatide SURMOUNT; Liraglutide Saxenda; Phentermine Qsymia; Contrave; Bariatric; RYGB Sleeve LABS; MASLD NASH Adipokines Leptin | — | inferred |
| `endocrinology_obesity_weight_management_cf` | Endocrinology: Obesity BMI ABCD GLP-1 RA — Semaglutide WEGOVY STEP1 Tirzepatide SURMOUNT-1; Liraglutide SCALE Orlistat QSYMIA Contrave; Bariatric RYGB Sleeve T2DM Remission STAMPEDE | — | inferred |
| `endocrinology_osteoporosis_cf` | Endocrinology: Osteoporosis Management — FRAX Bone Density T-Score; Bisphosphonate Denosumab Romosozumab; Vertebral Fracture Risk | — | inferred |
| `endocrinology_osteoporosis_detail_cf` | Endocrinology: Osteoporosis Fracture Prevention — DEXA T-Score; Bisphosphonate Alendronate Zoledronate; FRAX Risk; Teriparatide Romosozumab; Calcium Vitamin D | — | inferred |
| `endocrinology_osteoporosis_fracture_cf` | Endocrinology: Osteoporosis — FRAX Score, Bisphosphonate Selection, and Anabolic Therapy | — | inferred |
| `endocrinology_pcos_cf` | Endocrinology: Polycystic Ovary Syndrome PCOS — Rotterdam Criteria; Letrozole Clomiphene Ovulation; Metformin Insulin Resistance; Spironolactone Hirsutism; Semaglutide Inositol; AMH; Androgen Excess | — | inferred |
| `endocrinology_pheochromocytoma_cf` | Endocrinology: Pheochromocytoma Paraganglioma PPGL — Plasma Metanephrines Ga-68 DOTATATE MIBG Biochemical; Phenoxybenzamine Alpha-Block VHL SDHB RET MEN2 Genetic; 177Lu-DOTATATE NETTER-1 CVD Metyrosine Adrenalectomy | — | inferred |
| `endocrinology_pheochromocytoma_paraganglioma_cf` | Endocrinology: Pheochromocytoma/Paraganglioma — 40% Hereditary (VHL/SDHx/RET/NF1), Plasma Free Metanephrines First-Line, Alpha-Blockade Before Beta-Blocker, Phenoxybenzamine 2 Weeks Pre-Op, Laparoscopic Adrenalectomy, and MIBG/Sunitinib for Malignant | — | inferred |
| `endocrinology_pheochromocytoma_ppgl_cf` | Endocrinology: Pheochromocytoma Paraganglioma PPGL — Plasma Metanephrines 24h Urine VHL RET NF1 SDHB/C/D; Phenoxybenzamine Alpha-Blockade Pre-Op; 68Ga-DOTATATE MIBG; Laparoscopic Adrenalectomy Cabozantinib Lutetium DOTATATE | — | inferred |
| `endocrinology_pheo_ppgl_cf` | Endocrinology: Pheochromocytoma Paraganglioma PPGL — Catecholamines Plasma Metanephrines 24h Urine; SDHB SDHD VHL RET NF1 Genetic Testing; Alpha Blockade Phenoxybenzamine Surgery MIBG | — | inferred |
| `endocrinology_pituitary_adenoma_cf` | Endocrinology: Pituitary Adenoma Management — Prolactinoma Cabergoline Macro Micro; Acromegaly IGF-1 Somatostatin Pegvisomant; Cushing ACTH MRI Sella | — | inferred |
| `endocrinology_primary_hyperaldosteronism_cf` | Endocrinology: Primary Hyperaldosteronism Conn Syndrome — Adrenal Vein Sampling Aldosterone-Renin Ratio AVS; Spironolactone Eplerenone Finerenone Adrenalectomy; Bilateral Hyperplasia Adenoma APA Hypertension Hypokalemia | — | inferred |
| `endocrinology_t2dm_management_cf` | Endocrinology: T2DM Management — A1c Under 7; GLP-1 Semaglutide Liraglutide; SGLT2 Empagliflozin Dapagliflozin; DPP-4 Sitagliptin; Metformin; Insulin Basal-Bolus; ADA Standards 2024; CV Risk ASCVD CKD Obesity; Tirzepatide Dual GIP-GLP | — | inferred |
| `endocrinology_thyroid_cancer_cf` | Endocrinology: Thyroid Cancer DTC Papillary Medullary — RAI Sorafenib Lenvatinib; RET Vandetanib; Anaplastic ATC BRAF Dabrafenib; Thyroglobulin TG Surveillance | — | inferred |
| `endocrinology_thyroid_disease_cf` | Endocrinology: Thyroid Hypothyroidism Graves Hyperthyroid — Levothyroxine TSH Target; Methimazole PTU RAI; Thyroid Storm Burch-Wartofsky; TPO Ab Hashimoto; Liothyronine T3 Combination; Amiodarone; Postpartum | — | inferred |
| `endocrinology_thyroid_management_cf` | Endocrinology: Thyroid Disorder Management — TSH T4 Levothyroxine Dosing; Graves Hyperthyroidism Hashimoto; Thyroid Nodule Surveillance | — | inferred |
| `endocrinology_thyroid_nodule_cancer_cf` | Endocrinology: Thyroid Nodule Evaluation — ACR TI-RADS, Bethesda System, ATA 2015 Risk Stratification, Differentiated Thyroid Cancer RAI, and Lenvatinib/Sorafenib for RAI-Refractory DTC | — | inferred |
| `endocrinology_thyroid_nodule_cf` | Endocrinology: Thyroid Nodule TIRADS ATA Cancer — Bethesda Cytology FNA Ultrasound Surveillance; Levothyroxine Suppression RAI Lobectomy Total; BRAF RET Sorafenib Molecular Testing Microcarcinoma | — | inferred |
| `endocrinology_type1_diabetes_cf` | Endocrinology: Type 1 Diabetes T1D DCCT AID CGM AIC — Dexcom G7 Libre 3 FreeStyle; Omnipod 5 MiniMed 780G; Control-IQ Closed-Loop; MDI Basal Bolus Carb Ratio; DKA Prevention Hypoglycemia Unawareness Glucagon Baqsimi | — | inferred |
| `endocrinology_visit_cf` | Endocrinology Follow-up Visit | — | inferred |
| `endo_metabolic_bone_disease_cf` | Endocrinology: Metabolic Bone Disease (Osteoporosis, Paget Disease, Osteomalacia) | — | inferred |
| `endometrial_cancer_followup_cf` | Endometrial Cancer Surveillance Visit | — | inferred |
| `endometriosis_management_cf` | Endometriosis Management Visit | — | inferred |
| `endo_pituitary_adenoma_cf` | Endocrinology: Pituitary Adenoma Evaluation and Management | — | inferred |
| `endo_polycystic_ovary_syndrome_cf` | Endocrinology / OB-GYN: PCOS Comprehensive Management | — | inferred |
| `ent_board_cf` | ENT Board (default) | ENT launch board. Reads the live form repository and lists the 7 ENT forms. Pick a different specialty from the dropdown, narrow with the chips, th... | measured |
| `ent_chronic_sinusitis_cf` | ENT: Chronic Rhinosinusitis — Nasal Polyps Eosinophilic; FESS Surgery CT Staging; Dupilumab Mepolizumab; Intranasal Steroid Saline | — | inferred |
| `ent_cochlear_implant_cf` | ENT: Cochlear Implant Candidacy and Assessment | — | inferred |
| `enteral_nutrition_management_cf` | Enteral Nutrition (Tube Feed) Management | — | inferred |
| `ent_head_neck_cancer_cf` | ENT: Head and Neck Cancer Evaluation | — | inferred |
| `ent_hearing_loss_cf` | ENT Audiology: Hearing Loss — Conductive Sensorineural Mixed; Audiogram PTA; Hearing Aid BAHA Cochlear Implant; Autoimmune Acoustic Neuroma | — | inferred |
| `entities_admin_cf` | Entity Administration | — | inferred |
| `ent_laryngology_voice_cf` | ENT/Laryngology: Voice Disorders and Laryngology — Vocal Fold Paralysis, Spasmodic Dysphonia (Botox), Vocal Fold Nodules vs. Polyps vs. Cysts, GERD-Induced Laryngitis, and Laryngoscopy Findings | — | inferred |
| `ent_thyroid_nodule_cf` | ENT / Endocrine: Thyroid Nodule Evaluation (TIRADS) | — | inferred |
| `ent_thyroid_parathyroid_cf` | ENT / Endocrine Surgery: Thyroid Nodule and Parathyroid — ATA Risk Stratification and Surgical Planning | — | inferred |
| `ent_vertigo_cf` | ENT: Vertigo and Vestibular Disorders | — | inferred |
| `ent_vestibular_cf` | ENT Audiology: Vestibular Vertigo — BPPV Epley Maneuver; Meniere Endolymphatic; Vestibular Neuritis; VNG Posturography Rehab | — | inferred |
| `eosinophilic_disorders_cf` | Eosinophilic Disorder Evaluation | — | inferred |
| `eosinophilic_esophagitis_cf` | Eosinophilic Esophagitis (EoE) Management Visit | — | inferred |
| `epilepsy_cf` | Epilepsy and Seizure Management | — | inferred |
| `epilepsy_clinic_cf` | Epilepsy Clinic (default) | Epilepsy Clinic: epilepsy_evals (eval type INITIAL/SURGICAL_EVAL/FOLLOW_UP; seizure onset date/age; epilepsy syndrome JME/JABS/CAE/DEND/focal/tempo... | measured |
| `epilepsy_management_cf` | Epilepsy / Seizure Management | — | inferred |
| `eprescribing_cf` | E-Prescribing / Rx | — | inferred |
| `ep_study_report_cf` | Electrophysiology Study Report | — | inferred |
| `era_eob_review_cf` | ERA / EOB Review & Posting | — | inferred |
| `era_remittance_cf` | ERA Remittance (default) | ERA Remittance CF v1: 835 electronic remittance advice batch management. List incoming ERA batches, post payments to claims, review line-level EOB ... | measured |
| `erectile_dysfunction_cf` | Erectile Dysfunction Evaluation & Management | — | inferred |
| `erx_pharmacies_cf` | Pharmacies | — | inferred |
| `erx_prescriptions_cf` | eRx Prescriptions | — | inferred |
| `erx_refill_cf` | Rx Refill Requests | — | inferred |
| `erx_refills_wq_cf` | eRx Refill Requests | — | inferred |
| `evidence_gaps_cf` | Evidence Gaps | — | inferred |
| `export_cf` | Claims Export | — | inferred |
| `export_queue_cf` | Export Queue | — | inferred |
| `export_test_results_cf` | Export Test Results | — | inferred |
| `fall_risk_assessment_cf` | Fall Risk Assessment (Morse Scale) | Morse Fall Scale assessments — 6 weighted items auto-scored to totalScore + riskLevel (LOW 0-24 / MODERATE 25-44 / HIGH 45+). GET /api/fall-risk-... | measured |
| `falls_risk_cf` | Falls Risk Assessment and Prevention | — | inferred |
| `family_booking_cf` | Family Booking | — | inferred |
| `family_medicine_alcohol_counseling_cf` | Family Medicine: Alcohol Use Disorder Counseling and Treatment — AUDIT Screening, NIAAA Low-Risk Drinking Limits, DSM-5 AUD Criteria, SBIRT Framework, Naltrexone/Acamprosate/Disulfiram/Gabapentin/Baclofen, and Brief Intervention FRAMES | — | inferred |
| `family_medicine_board_cf` | Family Medicine Board (default) | Family Medicine launch board. Reads the live form repository and lists the 6 Family Medicine forms. Pick a different specialty from the dropdown, n... | measured |
| `family_medicine_chronic_pain_management_cf` | Family Medicine: Chronic Pain Management — Biopsychosocial Model, WHO Ladder, Non-Opioid Adjuncts (SNRIs/TCAs/Gabapentinoids/Topicals), Opioid Risk Tools (ORT/PDMP/UDS), CDC 2022 Guidelines, and Buprenorphine for Chronic Pain | — | inferred |
| `family_medicine_diabetes_prevention_cf` | Family Medicine: Diabetes Prevention and Prediabetes — DPP Lifestyle Intervention, Metformin, GLP-1 for Prevention, and High-Risk Screening Cascade | — | inferred |
| `family_medicine_preventive_cancer_screening_cf` | Family Medicine: Cancer Screening Protocols — USPSTF 2024 Updates (Breast/Colon/Lung/Cervical/Prostate), Shared Decision-Making, and Average vs. High-Risk Pathways | — | inferred |
| `family_medicine_preventive_wellness_cf` | Family Medicine: Adult Preventive Health and Wellness Visit | — | inferred |
| `family_medicine_smoking_cessation_depth_cf` | Family Medicine: Smoking Cessation Depth — 5A Model (Ask/Advise/Assess/Assist/Arrange), Varenicline Chantix First-Line NRT+Bupropion Combination, Behavioral Counseling Doubles Cessation Rate, USPSTF Grade A, and E-Cigarettes NRT Role | — | inferred |
| `family_meeting_cf` | Family / Care Conference Meeting Note | — | inferred |
| `fax_cf` | Fax Inbox & Outbox | — | inferred |
| `fee_schedule_cf` | Practice Fee Schedule | Fee schedule management: STANDARD/MEDICARE/MEDICAID/COMMERCIAL payer-specific schedules with CPT code entries (facility + non-facility amounts, mod... | measured |
| `female_pelvic_medicine_cf` | Female Pelvic Medicine and Reconstructive Surgery | — | inferred |
| `fertility_cf` | Fertility (default) | Reproductive Endocrinology/Infertility: fertility_consultations (patient hx: age/BMI/G/P, infertility duration+type, menstrual cycle, dysmenorrhea/... | measured |
| `fibroids_management_cf` | Uterine Fibroids Management Visit | — | inferred |
| `fitness_for_duty_cf` | Fitness for Duty Evaluation | — | inferred |
| `fmla_disability_cf` | FMLA / Disability Paperwork | — | inferred |
| `fmla_paperwork_cf` | FMLA / Disability Paperwork | — | inferred |
| `follow_up_instructions_cf` | Follow-Up Instructions | — | inferred |
| `food_allergy_evaluation_cf` | Food Allergy Evaluation | — | inferred |
| `food_allergy_management_cf` | Food Allergy Evaluation & Management Visit | — | inferred |
| `fracture_clinic_cf` | Fracture Clinic Follow-up | — | inferred |
| `front_office_board_cf` | Front Office Board (default) | Front Office launch board. Reads the live form repository and lists the 15 Front Office forms. Pick a different specialty from the dropdown, narrow... | measured |
| `gastro_celiac_disease_cf` | Gastroenterology: Celiac Disease Gluten Sensitivity — tTG-IgA EMA DGP Serology; Villous Atrophy Marsh; Gluten-Free Diet; Bone Density; Refractory Lymphoma | — | inferred |
| `gastro_crohn_disease_cf` | Gastroenterology: Crohn Disease Inflammatory Bowel — Adalimumab Infliximab Vedolizumab; Mesalamine Azathioprine; CRP Calprotectin; Stricture Fistula; Colonoscopy Surveillance | — | inferred |
| `gastroenterology_achalasia_cf` | Gastroenterology: Achalasia — Failed LES Relaxation Plus Absent Peristalsis, HRM Chicago v4 Type I/II/III Classification, POEM Preferred Type III, Laparoscopic Heller Myotomy Type I/II, and Pneumatic Dilation Alternative | — | inferred |
| `gastroenterology_acute_cholangitis_cf` | Gastroenterology: Acute Cholangitis — Charcot Triad Reynolds Pentad; ERCP Biliary Drainage; Choledocholithiasis; Gram-Negative Sepsis; Antibiotics Piperacillin; Biliary Stent; Cholelithiasis CBD; Fever Jaundice RUQ Pain | — | inferred |
| `gastroenterology_acute_liver_failure_cf` | Gastroenterology: Acute Liver Failure ALF — INR Encephalopathy; Acetaminophen APAP NAC; Wilson Disease; Viral Hepatitis A E; King College Criteria; Liver Transplant Listing MELD; Lactulose Rifaximin; Intracranial Pressure ICP | — | inferred |
| `gastroenterology_acute_pancreatitis_cf` | Gastroenterology: Acute Pancreatitis Revised Atlanta — BISAP APACHE Ranson Scoring; Gallstone ERCP; Lactated Ringers 250-500mL/H; Early Enteral Nutrition; Necrotizing Walled-Off Necrosis WON; Triglycerides | — | inferred |
| `gastroenterology_alpha1_antitrypsin_liver_cf` | Gastroenterology: Alpha-1 Antitrypsin AAT Liver — PIZZ Phenotype; Periodic Acid-Schiff PAS Inclusions; Liver Fibrosis Cirrhosis; Augmentation Therapy; Lung Emphysema | — | inferred |
| `gastroenterology_autoimmune_hepatitis_cf` | Gastroenterology: Autoimmune Hepatitis AIH — ANA ASMA Anti-LKM1 IAIHG Simplified Score; Prednisone Azathioprine Budesonide Mycophenolate; Acute Liver Failure Overlap PSC-AIH Rituximab OLT | — | inferred |
| `gastroenterology_autoimmune_hepatitis_depth_cf` | Gastroenterology: Autoimmune Hepatitis — AIH Type 1 (ANA/ASMA) vs. Type 2 (Anti-LKM1/LC-1), Simplified IAIHG Score, Prednisone plus Azathioprine Induction/Maintenance, Budesonide for Non-Cirrhotic, and Liver Transplant Outcomes | — | inferred |
| `gastroenterology_board_cf` | Gastroenterology Board (default) | Gastroenterology launch board. Reads the live form repository and lists the 75 Gastroenterology forms. Pick a different specialty from the dropdown... | measured |
| `gastroenterology_c_difficile_cf` | Gastroenterology: Clostridioides Difficile CDiff — Antibiotic-Associated; Toxin EIA PCR NAAT; Vancomycin Fidaxomicin; Bezlotoxumab Prevention; FMT Fecal Transplant Recurrent; Fulminant Colectomy ICU; Contact Precautions Hand Washing Soap | — | inferred |
| `gastroenterology_celiac_disease_cf` | Gastroenterology: Celiac Disease Gluten-Free Diet — tTG-IgA HLA-DQ2 DQ8; Marsh Classification; Refractory Celiac RCD EATL; DEXA Bone Density; Adherence Monitoring | — | inferred |
| `gastroenterology_celiac_refractory_adult_cf` | Gastroenterology: Celiac Disease in Adults — Serology (tTG-IgA), Duodenal Biopsy Marsh Classification, Gluten-Free Diet Adherence, and Refractory Celiac Disease with Enteropathy-Associated T-Cell Lymphoma | — | inferred |
| `gastroenterology_celiac_refractory_cf` | Gastroenterology: Celiac Disease — Serology Cascade, Refractory Celiac (Type I/II), EATL Lymphoma Risk, Gluten-Free Diet Adherence, and Non-Responsive Celiac | — | inferred |
| `gastroenterology_cf` | Gastroenterology (default) | Gastroenterology: GI clinic assessments (symptoms, H. pylori, LFTs, calprotectin), colonoscopy/endoscopy procedure notes (BBPS prep score, adenoma ... | measured |
| `gastroenterology_cholestatic_liver_cf` | Gastroenterology: Cholestatic Liver Disease — Primary Biliary Cholangitis PBC Ursodiol; Primary Sclerosing Cholangitis PSC ERCP Dominant Stricture; Liver Transplant; ALP GGT; Pruritus; Antimitochondrial Antibody AMA; Cholangiocarcinoma Risk | — | inferred |
| `gastroenterology_chronic_pancreatitis_cf` | Gastroenterology: Chronic Pancreatitis Exocrine Insufficiency — PERT Creon Lipase Steatorrhea Malabsorption; PRSS1 SPINK1 CFTR EUS MRCP Celiac Plexus; Total Pancreatectomy Islet Autotransplant TPIAT | — | inferred |
| `gastroenterology_constipation_ibs_cf` | Gastroenterology: IBS-C and Chronic Constipation — Rome IV, Workup, and Treatment | — | inferred |
| `gastroenterology_crohn_biologics_cf` | Gastroenterology: Crohn Disease Biologics — Anti-TNF (Adalimumab/Infliximab) First-Line Moderate-Severe; Ustekinumab IL-12/23 (UNIFI); Risankizumab IL-23 (ADVANCE/MOTIVATE); Vedolizumab Gut-Selective; JAK Inhibitors; Top-Down vs. Step-Up | — | inferred |
| `gastroenterology_crohn_disease_cf` | Gastroenterology: Crohn Disease CD Active Fistulizing — Infliximab Adalimumab; Ustekinumab; Risankizumab JAK Upadacitinib; CDAI Perianal Stricturing | — | inferred |
| `gastroenterology_crohn_management_cf` | Gastroenterology: Crohn Disease Management — CDAI Harvey-Bradshaw Activity; Biologic Therapy Immunomodulator; Monitoring Labs Fistula Stricture | — | inferred |
| `gastroenterology_crohns_disease_cf` | Gastroenterology: Crohn Disease IBD Perianal Fistula — Vedolizumab GEMINI; Ustekinumab UNIFI; Risankizumab INSPIRE; Upadacitinib JAK1; Infliximab Anti-TNF ACCENT; Deep Remission Endoscopic Mucosal Healing Top-Down | — | inferred |
| `gastroenterology_diverticular_disease_cf` | Gastroenterology/Surgery: Diverticular Disease — Diverticulosis Asymptomatic; Acute Diverticulitis Hinchey; CT Pericolonic Stranding; Antibiotics Uncomplicated; Abscess CT Drainage; Sigmoid Resection Hartmann; Elective Colectomy; LDCT Colonoscopy; SUDD | — | inferred |
| `gastroenterology_eoe_management_cf` | Gastroenterology: Eosinophilic Esophagitis EoE — Dupilumab LIBERTY Budesonide Orodispersible; PPI Diet Dilation Remodeling Eosinophils; Swallowed Fluticasone Elemental Montelukast Dysphagia | — | inferred |
| `gastroenterology_eosinophilic_disorders_depth_cf` | Gastroenterology: Eosinophilic GI Disorders — EoE Pathophysiology, Dupilumab, Budesonide Oral Suspension, Elimination Diets, and Eosinophilic Gastritis/Colitis | — | inferred |
| `gastroenterology_eosinophilic_esophagitis_cf` | Gastroenterology: Eosinophilic Esophagitis EoE — Dupilumab PPI Swallowed Steroids; Benralizumab Cendakimab; Dilation Proximal Stricture Food Bolus | — | inferred |
| `gastroenterology_gastroparesis_motility_cf` | Gastroenterology: Gastroparesis and Motility Disorders — Gastric Emptying Scintigraphy, Metoclopramide, Domperidone, Pyloric Botox, G-POEM, and Achalasia Heller vs. POEM | — | inferred |
| `gastroenterology_gerd_barrett_cf` | Gastroenterology: GERD Barrett Esophagus Adenocarcinoma — PPI Omeprazole Esomeprazole; Fundoplication LINX POEM; RFA Radiofrequency Ablation Dysplasia; EMR ESD; Surveillance EGD Q3-5Y; BE-ABLE; Vonoprazan PRAC | — | inferred |
| `gastroenterology_gi_bleeding_cf` | Gastroenterology: GI Bleeding — Upper and Lower | — | inferred |
| `gastroenterology_hcc_cf` | Gastroenterology: Hepatocellular Carcinoma HCC BCLC — Atezolizumab Bevacizumab IMbrave150; Sorafenib Lenvatinib; TACE RFA Ablation; Milan Criteria Transplant AFP | — | inferred |
| `gastroenterology_hcc_management_cf` | Gastroenterology/Oncology: Hepatocellular Carcinoma BCLC — Atezolizumab Bevacizumab IMbrave150; Sorafenib SHARP; Lenvatinib REFLECT TARE TACE Y90; Tremelimumab HIMALAYA; AFP Surveillance EASL Resection Ablation Milan Transplant | — | inferred |
| `gastroenterology_hemochromatosis_cf` | Gastroenterology: Hereditary Hemochromatosis HH — HFE C282Y H63D Mutation; Iron Overload Ferritin Transferrin Saturation; Phlebotomy; Cirrhosis Hepatocellular; Arthropathy Bronze | — | inferred |
| `gastroenterology_hepatic_encephalopathy_cf` | Gastroenterology: Hepatic Encephalopathy HE — West Haven Grades 1-4; Lactulose Rifaximin; Ammonia Gut Flora; Precipitants Infection GI Bleed; Minimal HE; TIPS Worsening; BCAA Zinc; Transplant Listing; Asterixis Flapping Tremor; MELD Score | — | inferred |
| `gastroenterology_hepatitis_b_cf` | Gastroenterology: Hepatitis B HBV HBsAg Chronic Cirrhosis — Entecavir Tenofovir TAF TDF First-Line NUC; Pegylated Interferon 48W Seroconversion HBeAg; HCC Surveillance Reactivation Prophylaxis HDV Coinfection | — | inferred |
| `gastroenterology_hepatitis_c_cf` | Gastroenterology: Hepatitis C Management — DAA Therapy SVR12 Genotype; Ledipasvir Sofosbuvir Glecaprevir; Cirrhosis Fibrosis Staging | — | inferred |
| `gastroenterology_hepatitis_c_treatment_cf` | Gastroenterology: Hepatitis C Treatment — Pangenotypic DAA Regimens, Treatment of Advanced Fibrosis/Cirrhosis, HCV-HIV Coinfection, and SVR Monitoring | — | inferred |
| `gastroenterology_ibd_biologics_cf` | Gastroenterology: IBD Biologic Therapy — Vedolizumab Ustekinumab Ozanimod Risankizumab; TNF Infliximab Adalimumab Biosimilar; TDM Trough Proactive Monitoring Rescue | — | inferred |
| `gastroenterology_ibd_depth_cf` | Gastroenterology: IBD — Biologic Therapy and Monitoring | — | inferred |
| `gastroenterology_ibs_cf` | Gastroenterology: Irritable Bowel Syndrome IBS Rome IV — IBS-D Eluxadoline Rifaximin; IBS-C Linaclotide Plecanatide; Low FODMAP; Alosetron; TCAs SSRIs; CBT Hypnotherapy; Antispasmodics; Lubiprostone; Brain-Gut CGRP; Fiber | — | inferred |
| `gastroenterology_ibs_management_cf` | Gastroenterology: Irritable Bowel Syndrome IBS — Rome IV Linaclotide Lubiprostone Plecanatide IBS-C; Rifaximin Alosetron Eluxadoline Low-FODMAP IBS-D; TCAs SSRIs CBT Gut-Brain Peppermint Microbiome | — | inferred |
| `gastroenterology_liver_cirrhosis_cf` | Gastroenterology: Liver Cirrhosis Management — Child-Pugh MELD HE SBP Prophylaxis; Varices Hepatorenal HCC Surveillance; Lactulose Rifaximin TIPS | — | inferred |
| `gastroenterology_lower_gi_bleeding_cf` | Gastroenterology/Emergency: Lower GI Bleeding LGIB — Hematochezia Oakland Score; Colonoscopy Timing; Diverticular Hemorrhage; Angiodysplasia; Ischemic Colitis; Hemorrhoids; IR Angioembolization; Tagged RBC Scan; Surgery Last Resort | — | inferred |
| `gastroenterology_masld_mash_cf` | Gastroenterology: MASLD MASH NAFLD Steatosis FIB-4 — Resmetirom MAESTRO-NASH THR-Beta NAS Fibrosis Stage; Semaglutide NEJM 2023 NASH Pioglitazone Vitamin E GLP-1; Elastography VCTE CAP FIB-4 Biopsy Cirrhosis Lanifibranor | — | inferred |
| `gastroenterology_masld_nash_cf` | Gastroenterology: MASLD/MASH (Metabolic Dysfunction-Associated Steatotic Liver Disease) — Fibrosis Stage Determines Prognosis, Lifestyle First-Line, Resmetirom FDA 2024 (MAESTRO-NASH), GLP-1 Agonists, and Liver Transplant for Cirrhosis | — | inferred |
| `gastroenterology_motility_achalasia_cf` | Gastroenterology: Achalasia and Esophageal Motility — Chicago Classification and Treatment | — | inferred |
| `gastroenterology_nafld_masld_cf` | Gastroenterology: NAFLD MASLD Management — Steatohepatitis NASH Fibrosis Resmetirom; Semaglutide Obeticholic Acid FIB4 MRI; Cirrhosis Weight Loss HCC Surveillance | — | inferred |
| `gastroenterology_nash_cf` | Gastroenterology: NASH MASLD MAFLD Nonalcoholic Steatohepatitis — Resmetirom Rezdiffra FDA 2024; Semaglutide; Pioglitazone; FIB-4 Fibroscan NAS Score; Liver Biopsy; Cirrhosis Management | — | inferred |
| `gastroenterology_nash_mash_cf` | Gastroenterology: MASH (Metabolic Dysfunction-Associated Steatohepatitis) — Fibrosis Staging and Emerging Therapies | — | inferred |
| `gastroenterology_pancreatic_cancer_cf` | Gastroenterology: Pancreatic Cancer — Staging and Resectability | — | inferred |
| `gastroenterology_pbc_cf` | Gastroenterology: Primary Biliary Cholangitis PBC UDCA — Obeticholic Acid Ocaliva; Seladelpar Livdelzi; Bezafibrate Paris Response Criteria; Alkaline Phosphatase | — | inferred |
| `gastroenterology_pbc_psc_cf` | Gastroenterology: PBC PSC Cholestatic Liver Disease AMA — Ursodeoxycholic Acid UDCA 13-15mg/kg; Obeticholic; Bezafibrate; PSC MRCP ERCP Dominant Stricture IBD; Cholangiocarcinoma Surveillance; Liver Transplant Cure | — | inferred |
| `gastroenterology_portal_htn_he_cf` | Gastroenterology: Hepatic Encephalopathy Portal Hypertension — Rifaximin 550mg TIPS; Variceal Ligation EVL Octreotide; SBP Cefotaxime Albumin; HRS Terlipressin CONFIRM; MELD-Na Child-Pugh Lactulose Propranolol Carvedilol | — | inferred |
| `gastroenterology_primary_biliary_cholangitis_cf` | Gastroenterology: Primary Biliary Cholangitis PBC — Anti-Mitochondrial AMA-M2; Ursodeoxycholic Acid UDCA; Obeticholic Acid Bezafibrate; Pruritus Cholestasis; Liver Transplant | — | inferred |
| `gastroenterology_primary_sclerosing_cholangitis_cf` | Gastroenterology: Primary Sclerosing Cholangitis — MRCP Beading, IBD 70-80%, No Proven Medical Therapy, Dominant Stricture ERCP Dilation, CCA Surveillance, and Liver Transplant 5-Year OS 85% | — | inferred |
| `gastroenterology_psc_cf` | Gastroenterology: Primary Sclerosing Cholangitis PSC IBD — ERCP Dominant Stricture; MRCP; Cholangiocarcinoma Risk; Obeticholic Acid; Vancomycin Pediatric; UDCA Controversy; Liver Transplant; Biliary Brushings; CA 19-9 | — | inferred |
| `gastroenterology_psc_management_cf` | Gastroenterology: Primary Sclerosing Cholangitis PSC — MRCP Dominant Stricture ERCP IBD Cholangiocarcinoma; Liver Transplant OCA NorUDCA AESOP Ursodiol CCA; Alkaline Phosphatase IgG4 PBC Overlap Secondary PSC | — | inferred |
| `gastroenterology_short_bowel_cf` | Gastroenterology: Short Bowel Syndrome — Teduglutide GLP-2 Parenteral Nutrition; Intestinal Adaptation Stoma Colon-in; Oxalate Nephrolithiasis SIBO Citrulline | — | inferred |
| `gastroenterology_short_bowel_syndrome_cf` | Gastroenterology: Short Bowel Syndrome SBS — Intestinal Failure; TPN Parenteral Nutrition; Teduglutide GLP-2; Remnant Adaptation; Oxalate Nephropathy; Micronutrients | — | inferred |
| `gastroenterology_uc_management_cf` | Gastroenterology: Ulcerative Colitis Management — Mayo Score Disease Activity; Mesalamine Biologic Vedolizumab; Dysplasia Surveillance Colectomy | — | inferred |
| `gastroenterology_ugib_management_cf` | Gastroenterology: Acute Upper GI Bleeding UGIB — Rockford Blatchford Glasgow-Blatchford Score PPI; Endoscopy Epinephrine Hemoclip Thermal Variceal; Octreotide Band Ligation TIPS Transfusion Strategy | — | inferred |
| `gastroenterology_ulcerative_colitis_advanced_cf` | Gastroenterology: Ulcerative Colitis Advanced — Anti-TNF Infliximab/Adalimumab; Vedolizumab Gut-Selective; Ustekinumab; Tofacitinib JAK; Upadacitinib Selective JAK1; Ozanimod S1P; Severe UC IV Steroids then Infliximab Rescue; Colectomy Criteria | — | inferred |
| `gastroenterology_ulcerative_colitis_cf` | Gastroenterology: Ulcerative Colitis UC Pancolitis — Vedolizumab Entyvio; Tofacitinib Ozanimod; Ustekinumab; 5-ASA Mesalamine; Mayo Score; Risankizumab; Filgotinib; J-Pouch IPAA Colectomy | — | inferred |
| `gastroenterology_upper_gi_bleeding_cf` | Gastroenterology/Emergency: Upper GI Bleeding UGIB — Rockall Glasgow-Blatchford Score; PPI IV Bolus; Endoscopy Timing; Epinephrine Thermal Clips; Variceal Banding Octreotide; Forrest Classification; H pylori; DAPT Anticoagulation Management | — | inferred |
| `gastroenterology_visit_cf` | Gastroenterology Follow-up Visit | — | inferred |
| `gastroenterology_wilson_disease_cf` | Gastroenterology: Wilson Disease Copper Metabolism — ATP7B Mutation; Kayser-Fleischer Rings; Ceruloplasmin Serum Copper Urine; Penicillamine Trientine Zinc; Liver Transplant | — | inferred |
| `gastro_gerd_barrett_cf` | Gastroenterology: GERD Gastroesophageal Reflux Barrett Esophagus — PPI Omeprazole Lansoprazole; Nissen Fundoplication; High-Grade Dysplasia; Ablation Surveillance | — | inferred |
| `gastro_ibs_cf` | Gastroenterology: Irritable Bowel Syndrome IBS — Rome IV Criteria; Low-FODMAP Diet; Rifaximin Linaclotide Eluxadoline; Diarrhea Constipation Mixed; Peppermint Oil Antispasmodics | — | inferred |
| `gastro_nafld_masld_cf` | Gastroenterology: MASLD NAFLD NASH Metabolic Fatty Liver — FIB-4 Elastography Fibrosis; Weight Loss GLP-1; Resmetirom Semaglutide; HCC Surveillance; Cirrhosis Bariatric | — | inferred |
| `gastro_ulcerative_colitis_cf` | Gastroenterology: Ulcerative Colitis IBD — Mesalamine Infliximab Tofacitinib; Proctitis Pancolitis; Mayo Score; Dysplasia Surveillance; Colectomy Pouch IPAA | — | inferred |
| `gender_affirming_care_cf` | Gender-Affirming Care (default) | Gender-affirming care assessments (initial + follow-ups). GET /api/gender-affirming-care/assessments?practiceId=&patientId= (itemsKey=assessments).... | measured |
| `general_surgery_appendicitis_adult_cf` | General Surgery: Acute Appendicitis — Alvarado Score, CT Findings, and Antibiotic vs. Surgery Decision | — | inferred |
| `general_surgery_hernia_cf` | General Surgery: Hernia Evaluation and Repair | — | inferred |
| `genetic_counseling_cf` | Genetic Counseling Intake | — | inferred |
| `genetics_hereditary_cancer_cf` | Genetics: Hereditary Cancer Syndrome — BRCA1 BRCA2 Lynch; MLH1 MSH2 PALB2; Colonoscopy MRI Mammogram; Risk Reduction Surgery; Cascade Family Testing | — | inferred |
| `geriatric_assessment_cf` | Comprehensive Geriatric Assessment | Comprehensive Geriatric Assessment (CGA): functional status (ADL/IADL Katz+Lawton), cognitive screening (MMSE/MoCA/Mini-Cog/SLUMS), depression (GDS... | measured |
| `geriatric_frailty_cf` | Geriatric Frailty Assessment Visit | — | inferred |
| `geriatric_psychiatry_cf` | Geriatric Psychiatry (default) | Geriatric psychiatry evaluations and follow-up visits for older adults with psychiatric, cognitive, and behavioral conditions. | measured |
| `geriatrics_board_cf` | Geriatrics Board (default) | Geriatrics launch board. Reads the live form repository and lists the 21 Geriatrics forms. Pick a different specialty from the dropdown, narrow wit... | measured |
| `geriatrics_comprehensive_assessment_cf` | Geriatrics: Comprehensive Geriatric Assessment (CGA) | — | inferred |
| `geriatrics_delirium_cf` | Geriatrics: Delirium Acute Confusion ICU Hospital — CAM Confusion Assessment; Nonpharmacologic ABCDEF Bundle; Haloperidol Quetiapine; Precipitating Predisposing; Prevention | — | inferred |
| `geriatrics_delirium_management_cf` | Geriatrics / Hospitalist: Delirium Assessment and Management | — | inferred |
| `geriatrics_dementia_bpsd_cf` | Geriatrics: Dementia Behavioral Symptoms — BPSD Agitation Psychosis Sundowning; Quetiapine Pimavanserin Caregiver; Antipsychotic Nonpharm Safety | — | inferred |
| `geriatrics_dementia_care_planning_cf` | Geriatrics: Dementia Care Planning — Advance Care Directives in Dementia (POLST/MOLST), Decision-Making Capacity Assessment, BPSD Nonpharmacologic First (DICE/TEEPA), Antipsychotic Black Box Warning, and Tube Feeding Ethics in Late-Stage Dementia | — | inferred |
| `geriatrics_dementia_cf` | Geriatrics: Dementia Alzheimer Vascular Lewy Body — Donepezil Rivastigmine Memantine; MoCA MMSE CDR Assessment; BPSD Behavior Management; Caregiver Support; Aducanumab Lecanemab | — | inferred |
| `geriatrics_dementia_management_cf` | Geriatrics: Dementia Management Visit | — | inferred |
| `geriatrics_falls_osteoporosis_cf` | Geriatrics: Falls Prevention and Osteoporosis — DEXA T-score Zoledronate Denosumab; Romosozumab Teriparatide Abaloparatide; Bisphosphonate Holiday FRAX TUG Vitamin D | — | inferred |
| `geriatrics_falls_prevention_cf` | Geriatrics: Falls Prevention Multifactorial Assessment — Polypharmacy Beers Criteria STOPP START; Timed Up and Go Berg Balance; Vitamin D 800IU; Tai Chi Otago Exercise; FRAX Hip Fracture; Home Modification | — | inferred |
| `geriatrics_falls_risk_cf` | Geriatrics: Falls Risk Assessment and Prevention — Timed Up and Go Gait Balance; Vitamin D Osteoporosis Home Safety; Polypharmacy Vision Review | — | inferred |
| `geriatrics_frailty_falls_cf` | Geriatrics: Frailty Sarcopenia Falls Prevention — Comprehensive Geriatric Assessment; Polypharmacy Deprescribing; Fried Criteria; Exercise Nutrition Protein; ADL IADL | — | inferred |
| `geriatrics_frailty_polypharmacy_cf` | Geriatrics: Frailty Falls Delirium Polypharmacy — Fried 5 Criteria; STEADI Falls Screen; CAM Delirium; Beers Diphenhydramine BZD NSAIDs Meperidine; STOPP Deprescribe; MoCA; ADLs IADLs; Goals of Care POLST | — | inferred |
| `geriatrics_lewy_body_dementia_cf` | Geriatrics: Lewy Body Dementia — McKeith 2017 DLB Diagnostic Criteria (Core Features: Fluctuating Cognition, REM Sleep Behavior Disorder, Visual Hallucinations, Parkinsonism), Neuroleptic Sensitivity Warning, Rivastigmine, and DaTscan | — | inferred |
| `geriatrics_memory_clinic_cf` | Geriatrics: Memory Clinic / Cognitive Impairment Evaluation | — | inferred |
| `geriatrics_polypharmacy_cf` | Geriatrics: Polypharmacy and Deprescribing — Beers Criteria, STOPP/START, Medication Burden Index, and Practical Framework | — | inferred |
| `gestational_diabetes_cf` | Gestational Diabetes Follow-Up Visit | — | inferred |
| `gi_oncology_gastric_cancer_cf` | GI Oncology: Gastric Gastroesophageal Junction Cancer — HER2 Trastuzumab; FLOT Docetaxel; Nivolumab PD-L1; Gastrectomy D2 Lymph; Peritoneal Carcinomatosis; Lauren Classification | — | inferred |
| `gi_oncology_hepatocellular_carcinoma_cf` | GI Oncology: Hepatocellular Carcinoma HCC — BCLC Staging; Sorafenib Atezolizumab Bevacizumab; TACE TARE Y90 Ablation; Liver Transplant Milan; Cirrhosis AFP Surveillance | — | inferred |
| `gi_oncology_pancreatic_cancer_cf` | GI Oncology: Pancreatic Adenocarcinoma Exocrine — Gemcitabine FOLFIRINOX; Whipple Distal Pancreatectomy; CA 19-9; Borderline Resectable; KRAS BRCA Genetics; Exocrine Insufficiency | — | inferred |
| `glaucoma_management_cf` | Glaucoma Management Visit | — | inferred |
| `global_alerts_cf` | Global Alerts Configuration (AD-22) | — | inferred |
| `glomerulonephritis_cf` | Glomerulonephritis Evaluation | — | inferred |
| `goals_of_care_family_meeting_cf` | Goals of Care / Family Meeting Documentation | — | inferred |
| `gout_management_cf` | Gout / Hyperuricemia Management Visit | — | inferred |
| `grief_bereavement_cf` | Grief & Bereavement Counseling Note | — | inferred |
| `group_npi_rules_cf` | Group NPI Rules | — | inferred |
| `growth_chart_cf` | Pediatric Growth Chart | — | inferred |
| `gynecologic_oncology_board_cf` | Gynecologic Oncology Board (default) | Gynecologic Oncology launch board. Reads the live form repository and lists the 6 Gynecologic Oncology forms. Pick a different specialty from the d... | measured |
| `gynecologic_oncology_brca_rrso_cf` | Gynecologic Oncology: BRCA / Hereditary Risk and Risk-Reducing Surgery | — | inferred |
| `gynecologic_oncology_cervical_cancer_cf` | Gynecologic Oncology: Cervical Cancer Assessment | — | inferred |
| `gynecologic_oncology_cf` | Gynecologic Oncology Visit | Gynecologic Oncology: gyn_onc_evals (cancer type CERVICAL/ENDOMETRIAL/OVARIAN/FALLOPIAN_TUBE/PRIMARY_PERITONEAL/VULVAR/VAGINAL/GTD; cervical: histo... | measured |
| `gynecologic_oncology_endometrial_cancer_cf` | Gynecologic Oncology: Endometrial Cancer Assessment | — | inferred |
| `gynecologic_oncology_ovarian_cancer_cf` | Gynecologic Oncology: Ovarian Cancer Assessment | — | inferred |
| `gynecologic_oncology_vulvar_cancer_cf` | Gynecologic Oncology: Vulvar and Vaginal Cancer | — | inferred |
| `gynecology_annual_cf` | Gynecology Annual Exam / GYN Visit | — | inferred |
| `gynecology_board_cf` | Gynecology Board (default) | Gynecology launch board. Reads the live form repository and lists the 8 Gynecology forms. Pick a different specialty from the dropdown, narrow with... | measured |
| `gynecology_cf` | Gynecology (default) | OB/GYN specialty: gyn_assessments (menstrual history LMP/cycle/flow/dysmenorrhea/amenorrhea, pelvic exam cervix/uterus/adnexal, reproductive G/P/A/... | measured |
| `gynecology_chronic_pelvic_pain_cf` | Gynecology: Chronic Pelvic Pain Endometriosis — Laparoscopy Excision; GnRH Agonist Dienogest; Combined OCP Progestin; Pelvic Floor PT; Interstitial Cystitis; IBS Overlap | — | inferred |
| `gynecology_endometriosis_medical_cf` | Gynecology: Endometriosis — Staging, Medical Management, and Surgical Decision for Fertility Preservation | — | inferred |
| `gynecology_endometriosis_surgical_cf` | Gynecology: Endometriosis — Surgical Staging and Medical Suppression | — | inferred |
| `gynecology_infertility_evaluation_cf` | GYN: Infertility — No Conception 12M or 6M Over 35; Semen Analysis First; Day 3 FSH AMH; HSG Tubal; Ovulation Tracking; Clomiphene Letrozole; IUI; IVF; ICSI Severe MFI; Diminished Reserve | — | inferred |
| `gynecology_menopause_hormone_therapy_cf` | Gynecology: Menopause Perimenopause Hormone Therapy — Estradiol Progesterone; Hot Flushes Genitourinary; Cardiovascular Osteoporosis; SSRI Venlafaxine; Tibolone Ospemifene | — | inferred |
| `gynecology_menopause_hrt_cf` | GYN: Menopause and HRT — FSH Over 40 No Menses 12M; Systemic Estrogen Most Effective Vasomotor; Add Progestin Intact Uterus; Timing Hypothesis Under 60; Vaginal Estrogen GSM; Fezolinetant NK3B FDA 2023; SSRI Paroxetine Venlafaxine; Gabapentin Night Sweats | — | inferred |
| `gynecology_oncology_cervical_cancer_cf` | Gynecology Oncology: Cervical Cancer HPV Squamous — Cisplatin Chemoradiation; Pembrolizumab PD-L1; FIGO Staging; LEEP Conization LLETZ; Bevacizumab Tisotumab | — | inferred |
| `gynecology_oncology_endometrial_cancer_cf` | Gynecology Oncology: Endometrial Uterine Cancer FIGO — Carboplatin Paclitaxel; Pembrolizumab MSI-H; Lenvatinib Combination; Hysterectomy BSO; Lynch Syndrome; Progestin Fertility | — | inferred |
| `gynecology_oncology_ovarian_cancer_cf` | Gynecology Oncology: Ovarian Cancer Epithelial Fallopian — Carboplatin Paclitaxel; BRCA PARP Olaparib Niraparib; Debulking Hysterectomy; CA-125 HE4; FIGO Staging | — | inferred |
| `gynecology_ovarian_cancer_cf` | Gynecology: Ovarian Cancer — CA-125, Surgical Staging, Carboplatin-Paclitaxel, and PARP Inhibitor Maintenance | — | inferred |
| `gynecology_pcos_cf` | Gynecology: Polycystic Ovary Syndrome PCOS — Insulin Resistance Metformin; Letrozole Clomiphene Infertility; Spironolactone Hirsutism; OCP Androgen; Rotterdam Criteria | — | inferred |
| `gynecology_uterine_fibroids_cf` | Gynecology: Uterine Fibroids — Symptom Assessment and Medical vs. Surgical Options | — | inferred |
| `headache_clinic_cf` | Headache Clinic (default) | Headache Clinic / Migraine Management: headache_evals (eval type INITIAL/FOLLOW_UP; headache type MIGRAINE/CLUSTER/TENSION_TYPE/CHRONIC_DAILY/CHRON... | measured |
| `head_neck_oncology_cf` | Head & Neck Oncology (default) | Head and neck oncology evaluations and treatment visits covering oral cavity, oropharynx, larynx, hypopharynx, nasopharynx, salivary gland, thyroid... | measured |
| `health_maintenance_cf` | Health Maintenance Tracker | — | inferred |
| `health_risk_appraisal_cf` | Health Risk Appraisal (HRA) / Wellness Questionnaire | — | inferred |
| `health_risk_assessment_cf` | Health Risk Assessment | — | inferred |
| `hearing_loss_management_cf` | Hearing Loss Evaluation / Audiology Visit | — | inferred |
| `hearing_screening_cf` | Hearing Screening / Audiometry | — | inferred |
| `heart_failure_clinic_cf` | Heart Failure Clinic Visit | — | inferred |
| `hematologic_malignancy_cf` | Hematologic Malignancy Management | — | inferred |
| `hematology_acute_chest_syndrome_cf` | Hematology: Acute Chest Syndrome ACS Sickle Cell — New Pulmonary Infiltrate Fever Hypoxia; Exchange Transfusion; Simple Transfusion; Hydroxyurea Prevention; Incentive Spirometry; Infectious Atypical; Vaso-Occlusion Fat Embolism; Intubation ICU | — | inferred |
| `hematology_acute_lymphoblastic_leukemia_cf` | Hematology: Acute Lymphoblastic Leukemia ALL BCR-ABL1 — Blinatumomab BiTE TOWER; Inotuzumab INO-VATE; CAR-T Brexucabtagene ZUMA-3; Ponatinib Ph+ APOLLO; Hyper-CVAD MRD Flow PCR CNS Prophylaxis AlloSCT | — | inferred |
| `hematology_acute_myeloid_leukemia_cf` | Hematology: Acute Myeloid Leukemia AML ELN 2022 — Venetoclax Azacitidine VIALE-A; Midostaurin RATIFY FLT3; Ivosidenib IDH1 Enasidenib IDH2 Quizartinib QUANTUM-R; CPX-351 7+3 APL ATRA ATO Arsenic Trioxide Allogeneic SCT | — | inferred |
| `hematology_aml_management_cf` | Hematology: Acute Myeloid Leukemia Management — Venetoclax Azacitidine FLT3 IDH1 IDH2; Cytarabine Daunorubicin 7+3 Induction; ELN Risk Transplant Enasidenib | — | inferred |
| `hematology_amyloidosis_cf` | Hematology: Amyloidosis AL ATTR — Congo Red Birefringence; Serum Free Light Chain; Bortezomib Daratumumab Melphalan; Tafamidis Transthyretin; Cardiac Renal Neuropathy; Fat Pad Biopsy; SEAP Technetium PYP Scan; Hereditary Val122Ile | — | inferred |
| `hematology_anemia_workup_cf` | Hematology: Anemia Workup — MCV Microcytic IDA Thalassemia; Normocytic ACD CKD Aplastic; Macrocytic B12 Folate MDS; Reticulocyte Index Hemolysis DAT Coombs; Ferritin Iron Saturation; Methylmalonic Acid Holotranscobalamin; IV Iron Erythropoietin | — | inferred |
| `hematology_anticoag_clinic_cf` | Hematology: Anticoagulation Management Clinic — INR Monitoring Warfarin Dose; Time in Therapeutic Range Bleeding; Interacting Medications Diet | — | inferred |
| `hematology_aplastic_anemia_cf` | Hematology: Aplastic Anemia — Severity Criteria and Treatment Decision | — | inferred |
| `hematology_aplastic_anemia_mds_cf` | Hematology: Aplastic Anemia and MDS — Severe AA Diagnosis (Camitta Criteria), ATG + Cyclosporine, Eltrombopag (RACE Trial), and MDS IPSS-R Risk Stratification with Azacitidine/Venetoclax | — | inferred |
| `hematology_apl_cf` | Hematology/Oncology: Acute Promyelocytic Leukemia APL — PML-RARA t(15;17); ATRA ATO Arsenic Trioxide; DIC Coagulopathy Emergency; Differentiation Syndrome; ATRA-ATO Chemo-Free; Complete Remission PCR MRD; WBC Risk; Gemtuzumab | — | inferred |
| `hematology_board_cf` | Hematology Board (default) | Hematology launch board. Reads the live form repository and lists the 55 Hematology forms. Pick a different specialty from the dropdown, narrow wit... | measured |
| `hematology_cf` | Hematology (default) | Hematology specialty: hema_assessments (full CBC with diff: WBC/RBC/Hgb/Hct/MCV/MCH/RDW, platelets/MPV; differential neutrophils/lymphocytes/monocy... | measured |
| `hematology_cll_cf` | Hematology: Chronic Lymphocytic Leukemia CLL — Ibrutinib BTK; Venetoclax BCL2; Obinutuzumab; Del17p TP53 IGHV; Rai Binet Stage | — | inferred |
| `hematology_cll_management_cf` | Hematology: Chronic Lymphocytic Leukemia CLL SLL — Venetoclax MURANO CLL14 Ibrutinib RESONATE ELEVATE; Zanubrutinib ALPINE Acalabrutinib TP53 Del17p; IGHV FCR Rai Binet BTK BCL2 Rituximab Obinutuzumab | — | inferred |
| `hematology_cml_management_cf` | Hematology: Chronic Myeloid Leukemia (CML) — BCR-ABL1 t(9;22) Philadelphia Chromosome; Imatinib vs. 2nd/3rd Gen TKIs; Sokal/ELTS Risk Score; MR3 Target; TKI-Free Remission 40-60%; Blast Crisis Management | — | inferred |
| `hematology_coagulation_anticoag_cf` | Hematology: Coagulation Disorders Hemophilia VWD ITP TTP — Emicizumab Hemlibra HAVEN; FVIII Inhibitors aPCC FEIBA; DDAVP Desmopressin VWD; HIT Argatroban Fondaparinux; Andexanet Praxbind 4F-PCC; Bridging Perioperative | — | inferred |
| `hematology_coagulation_cf` | Hematology: Coagulation Disorders and Bleeding Workup | — | inferred |
| `hematology_dlbcl_lymphoma_cf` | Hematology/Oncology: Diffuse Large B-Cell Lymphoma DLBCL — R-CHOP GELA; Polatuzumab POLARIX NEJM 2021; CAR-T Axicabtagene ZUMA-1 TRANSFORM Liso-cel TRANSCEND; GCB Double-Hit DHL AutoSCT Rituximab CD20 | — | inferred |
| `hematology_dlbcl_management_cf` | Hematology: Diffuse Large B-Cell Lymphoma DLBCL — R-CHOP Polatuzumab POLARIX CAR-T Axi-cel; ZUMA-7 TRANSFORM Epcoritamab Glofitamab Bispecific; IPI CNS Prophylaxis Rituximab R-EPOCH Tafasitamab | — | inferred |
| `hematology_essential_thrombocythemia_cf` | Hematology: Essential Thrombocythemia — Platelet Over 450K, JAK2 V617F 55% and CALR 25% and MPL 5%, Thrombosis and Hemorrhage Risks, Aspirin Plus Cytoreduction High-Risk (Hydroxyurea First-Line, Anagrelide Second), and Risk Stratification IPSET-Thrombosis | — | inferred |
| `hematology_et_pv_cf` | Hematology: Essential Thrombocythemia Polycythemia Vera — JAK2 V617F CALR MPL; Hydroxyurea Anagrelide; Ruxolitinib PV; Phlebotomy Aspirin; IPSET Thrombosis Transformation MF | — | inferred |
| `hematology_hemophilia_bleeding_cf` | Hematology: Hemophilia and Bleeding Disorders — Hemophilia A Factor VIII Hemophilia B Factor IX; vWD von Willebrand Disease; Platelet Disorders; PT PTT Mixing Study; Factor Levels; Emicizumab Prophylaxis; Desmopressin DDAVP; Gene Therapy | — | inferred |
| `hematology_hemophilia_cf` | Hematology: Hemophilia A B Factor Deficiency — FVIII FIX Level; Joint Bleed Arthropathy; Emicizumab Prophylaxis; Inhibitor Testing; Home Infusion Bypass | — | inferred |
| `hematology_hlh_cf` | Hematology: Hemophagocytic Lymphohistiocytosis (HLH) — Primary (FHL PRF1/UNC13D) vs. Secondary (sHLH/MAS EBV/Malignancy), HScore Probability Tool, HLH-94/2004 Protocol (Etoposide/Dexamethasone), Emapalumab, Ruxolitinib, and Allogeneic SCT | — | inferred |
| `hematology_hodgkin_lymphoma_cf` | Hematology/Oncology: Hodgkin Lymphoma HL Classical — ABVD; Brentuximab+AVD ECHELON-1; PET Interim Deauville; Pembrolizumab KEYNOTE-204; Nivolumab CheckMate 205; AutoSCT Relapsed AETHERA; Escalated BEACOPP Stage III-IV | — | inferred |
| `hematology_hus_ttp_cf` | Hematology/Nephrology: HUS TTP Thrombotic Microangiopathy — ADAMTS13 Pentad; Plasma Exchange TPE; Caplacizumab Rituximab; Shiga Toxin STEC E.coli O157; Complement aHUS Eculizumab; Schistocytes Microangiopathic; Direct Coombs Negative; PLASMIC Score | — | inferred |
| `hematology_iron_deficiency_anemia_cf` | Hematology: Iron Deficiency Anemia — Workup, Oral vs. IV Iron, Cause Investigation, and Special Populations | — | inferred |
| `hematology_itp_cf` | Hematology: Immune Thrombocytopenia ITP — Platelet Count IVIG Steroids; Eltrombopag Romiplostim; Rituximab Fostamatinib; Bleeding Score; Splenectomy | — | inferred |
| `hematology_itp_immune_thrombocytopenia_cf` | Hematology: ITP Immune Thrombocytopenia Platelet Below 100 — IVIG Dexamethasone Prednisone First-Line; Eltrombopag Promacta Romiplostim Nplate TPO-RA; Rituximab Splenectomy Fostamatinib; H pylori; Pregnancy | — | inferred |
| `hematology_itp_management_cf` | Hematology: Immune Thrombocytopenia ITP Primary Secondary — Prednisone IVIG Eltrombopag RAISE Romiplostim NEXUS; Rituximab Splenectomy Fostamatinib SYK Avatrombopag; Emergency IVIG Platelet Transfusion Anti-D WinRho | — | inferred |
| `hematology_leukemia_cf` | Hematology: Acute Leukemia Assessment and Treatment | — | inferred |
| `hematology_lymphoma_cf` | Hematology/Oncology: Lymphoma Hodgkin NHL — Reed-Sternberg; Ann Arbor PET Deauville; ABVD Brentuximab Hodgkin; R-CHOP DLBCL; CD20 Rituximab Follicular; Auto-SCT Relapse BEAM; CAR-T Axi-cel Tisa-cel; EBV CHL; Richter Transformation | — | inferred |
| `hematology_lymphoma_surveillance_cf` | Hematology Oncology: Lymphoma Surveillance — Hodgkin NHL Remission PET CT; Late Effects Survivorship Relapse; DLBCL Follicular Staging | — | inferred |
| `hematology_mds_cf` | Hematology: Myelodysplastic Syndromes MDS IPSS-R — Azacitidine Decitabine Hypomethylating; Luspatercept Reblozyl; Lenalidomide del5q; Venetoclax Allogeneic BMT | — | inferred |
| `hematology_mds_management_cf` | Hematology: Myelodysplastic Syndrome MDS MDS-R IPSS-R — Azacitidine Decitabine Del5q Lenalidomide Luspatercept; MEDALIST Ring Sideroblast SF3B1 TP53 Imetelstat; Allogeneic HSCT CMML RCMD RAEB MDS-SLD WHO 2022 | — | inferred |
| `hematology_mpn_cf` | Hematology: Myeloproliferative Neoplasms PV ET Myelofibrosis — JAK2 V617F CALR MPL; Ruxolitinib Jakafi; Hydroxyurea; Pegylated Interferon; Phlebotomy; DIPSS-Plus; Fedratinib; Pacritinib; Luspatercept | — | inferred |
| `hematology_mpn_management_cf` | Hematology: Myeloproliferative Neoplasms MPN — PV ET MF JAK2 V617F Ruxolitinib COMFORT-I COMFORT-II; Pacritinib Fedratinib Phlebotomy Hydroxyurea; Anagrelide Aspirin Allogenic SCT CALR MPL | — | inferred |
| `hematology_multiple_myeloma_cf` | Hematology: Multiple Myeloma IMWG FISH Del17p ISS R-ISS — Bortezomib VRd MAIA Dara Daratumumab Carfilzomib ASPIRE; BCMA Teclistamab MagnetisMM Cilta-cel CARTITUDE CAR-T; Ide-cel KarMMa MRD ASCT Lenalidomide Venetoclax t11;14 | — | inferred |
| `hematology_myeloproliferative_cf` | Hematology: Myeloproliferative Neoplasm MPN — JAK2 V617F Calreticulin; Polycythemia Vera Essential Thrombocythemia; Myelofibrosis; Ruxolitinib Hydroxyurea; Phlebotomy | — | inferred |
| `hematology_oncology_board_cf` | Hematology/Oncology Board (default) | Hematology/Oncology launch board. Reads the live form repository and lists the 12 Hematology/Oncology forms. Pick a different specialty from the dr... | measured |
| `hematology_oncology_cf` | Hematology / Oncology Follow-up | Hematology Oncology: hematology_onc_evals (diagnosis category AML/ALL/CLL/CML/DLBCL/FOLLICULAR/MCL/HL/MYELOMA/MDS/MPN/PLASMA_CELL; AML: subtype, de... | measured |
| `hematology_polycythemia_vera_cf` | Hematology: Polycythemia Vera Myeloproliferative — JAK2 V617F Hematocrit; Phlebotomy Aspirin; Ruxolitinib Hydroxyurea; Thrombosis Risk; PV ET MF | — | inferred |
| `hematology_pulmonary_embolism_cf` | Hematology: Pulmonary Embolism — Wells Score; D-Dimer Low Pre-Test; CTPA Gold Standard; DOAC Rivaroxaban Apixaban 3-6M; Massive PE tPA; IVC Filter Temporary; Thrombophilia Workup; Duration 3M vs 6-12M Provoked vs Unprovoked | — | inferred |
| `hematology_sickle_cell_acute_cf` | Hematology: Sickle Cell Disease — Acute Vaso-Occlusive Crisis, ACS, and Hydroxyurea Protocol | — | inferred |
| `hematology_sickle_cell_adult_cf` | Hematology: Sickle Cell Disease SCD Adult — Vaso-Occlusive Crisis VOC; Hydroxyurea Voxelotor; L-Glutamine Crizanlizumab; Acute Chest TCD Stroke; SCT Transplant | — | inferred |
| `hematology_sickle_cell_cf` | Hematology: Sickle Cell Disease SCD — Vaso-occlusive Crisis; Hydroxyurea HbF; Voxelotor Crizanlizumab; Transfusion Chelation; ACS Stroke Avascular | — | inferred |
| `hematology_sickle_cell_disease_cf` | Hematology: Sickle Cell Disease SCD HbSS Vaso-Occlusive — Hydroxyurea HbF; Voxelotor HOPE; Crizanlizumab SUSTAIN; Gene Therapy Casgevy CRISPR BCL11A LentiGlobin; Haploidentical HSCT TCD Stroke Exchange Transfusion | — | inferred |
| `hematology_thalassemia_cf` | Hematology: Thalassemia — Alpha Beta Thalassemia Major Minor; Hemoglobin Electrophoresis; Microcytic Hypochromic Anemia; HbF HbA2; Iron Overload Chelation Deferasirox; Transfusion Dependent; Splenomegaly; Hydrops Fetalis; Bone Marrow Transplant Cure | — | inferred |
| `hematology_thalassemia_sickle_cf` | Hematology: Sickle Cell Disease — Hydroxyurea, Voxelotor, Crizanlizumab, Gene Therapy (Casgevy/Lyfgenia), and Beta-Thalassemia Luspatercept/Transfusion | — | inferred |
| `hematology_thrombocytopenia_immune_cf` | Hematology: Immune Thrombocytopenia (ITP) — First-Line Steroids, IVIG, TPO Agonists, Rituximab, and Splenectomy Timing | — | inferred |
| `hematology_thrombophilia_cf` | Hematology: Thrombophilia Testing and Anticoagulation Duration | — | inferred |
| `hematology_ttp_hus_tma_cf` | Hematology: TTP HUS Thrombotic Microangiopathy — ADAMTS13 Deficiency; Plasma Exchange Caplacizumab; Schistocytes MAHA; Complement Eculizumab; Shiga Toxin E coli | — | inferred |
| `hematology_ttp_management_cf` | Hematology: Thrombotic Thrombocytopenic Purpura TTP — ADAMTS13 Caplacizumab TPE Rituximab; Upshaw-Schulman Hereditary iTTP HUS Microangiopathy; Cablivi Plasma Exchange Cyclosporine Steroids | — | inferred |
| `hematology_von_willebrand_cf` | Hematology: Von Willebrand Disease VWD — Types 1 2 3 Platelet Function; DDAVP Desmopressin; Factor VIII VWF Concentrate; Ristocetin Cofactor; Mucocutaneous Bleeding; ABO Blood Group | — | inferred |
| `hematology_vte_dvt_pe_cf` | Hematology/VTE: DVT Deep Vein Thrombosis Pulmonary Embolism — Wells Score; PERC Rule; D-Dimer; CTA; Anticoagulation DOAC Apixaban Rivaroxaban; Heparin UFH LMWH; IVC Filter; Provoked Unprovoked; Thrombophilia; CTEPH | — | inferred |
| `hemophilia_cf` | Hemophilia A/B Management Visit | — | inferred |
| `hepatitis_b_cf` | Hepatitis B Management | — | inferred |
| `hepatitis_c_treatment_cf` | Hepatitis C Treatment Management | — | inferred |
| `hepatology_acute_liver_failure_cf` | Hepatology / Critical Care: Acute Liver Failure Management | — | inferred |
| `hepatology_board_cf` | Hepatology Board (default) | Hepatology launch board. Reads the live form repository and lists the 13 Hepatology forms. Pick a different specialty from the dropdown, narrow wit... | measured |
| `hepatology_cirrhosis_complications_cf` | Hepatology: Cirrhosis Complications — MELD Score; Ascites Paracentesis SAAG; SBP Norfloxacin Prophylaxis; HRS Midodrine Octreotide; Hepatic Encephalopathy Lactulose Rifaximin; Varices NSBB Nadolol; HCC Screening US; TIPS; Liver Transplant | — | inferred |
| `hepatology_cirrhosis_management_cf` | Hepatology: Cirrhosis Complications Management | — | inferred |
| `hepatology_hepatitis_b_cf` | Hepatology: Hepatitis B — Phase Classification, Treatment Thresholds, Antiviral Regimens, and HCC Surveillance | — | inferred |
| `hepatology_hepatitis_b_management_cf` | Hepatology: Hepatitis B Management — HBsAg HBeAg DNA Tenofovir Entecavir; Cirrhosis HCC Surveillance Antiviral; Immune Active Tolerant Reactivation | — | inferred |
| `hepatology_liver_transplant_eval_cf` | Hepatology: Liver Transplant Evaluation | — | inferred |
| `hepatology_masld_cf` | Hepatology: MASLD NAFLD NASH — Metabolic Dysfunction Liver Fat Over 5pct; Fibrosis FIB-4 Score; Resmetirom THR-beta Agonist FDA 2024 NASH F2-F3; Weight Loss 10pct; GLP-1 Semaglutide; Pioglitazone; Cirrhosis Varices HCC Surveillance; Liver Biopsy Staging | — | inferred |
| `hepatology_metabolic_liver_cf` | Hepatology: Metabolic Liver Disease — Wilson Disease Ceruloplasmin Penicillamine Trientine; Hemochromatosis HFE C282Y Phlebotomy Ferritin; Alpha-1-Antitrypsin; Glycogen Storage; Alagille JAGGED1; Metabolic Steatotic | — | inferred |
| `hepatology_nafld_nash_cf` | Hepatology: NAFLD / MASLD / NASH Evaluation and Management | — | inferred |
| `hepatology_portal_hypertension_cf` | Hepatology: Portal Hypertension — Variceal Bleeding Prevention, TIPS Procedure, SBP Prophylaxis, and HRS-AKI Terlipressin Protocol | — | inferred |
| `hepatology_viral_hepatitis_b_cf` | Hepatology: Viral Hepatitis B — HBsAg Anti-HBs HBeAg HBV DNA PCR; CHB Chronic Active Inactive; Tenofovir TDF TAF Entecavir; HBeAg Seroconversion; Cirrhosis HCC Surveillance; Immunosuppression Reactivation Prophylaxis; AASLD; Vaccination | — | inferred |
| `hepatology_viral_hepatitis_c_cf` | Hepatology: Viral Hepatitis C — ELISA Anti-HCV; RNA PCR Confirmatory; Genotype 1-6; Sofosbuvir Ledipasvir; Glecaprevir Pibrentasvir Mavyret; Elbasvir Grazoprevir; SVR12 Cure; Cirrhosis Fibrosis FIB-4; Reinfection Risk; Harm Reduction; HCC | — | inferred |
| `hepatology_viral_hepatitis_cf` | Hepatology: Viral Hepatitis Management (HBV / HCV) | — | inferred |
| `hereditary_cancer_genetics_cf` | Hereditary Cancer Genetics Consultation | — | inferred |
| `hidradenitis_suppurativa_cf` | Hidradenitis Suppurativa Management Visit | — | inferred |
| `hipaa_authorization_cf` | HIPAA Authorization / Records Release | HIPAA authorization / records-release tracking: 10 authorization types (RECORDS_RELEASE/TREATMENT/PSYCHOTHERAPY_NOTES/SUBSTANCE_ABUSE/HIV/GENETIC/M... | measured |
| `hip_replacement_preop_cf` | Hip Replacement Pre-Op Evaluation | — | inferred |
| `hiv_care_cf` | HIV Care / Viral Suppression Visit | — | inferred |
| `hiv_management_cf` | HIV Management Clinic | — | inferred |
| `home_health_assessment_cf` | Home Health Certification / OASIS Assessment | — | inferred |
| `home_health_note_cf` | Home Health Visit Note | — | inferred |
| `home_health_order_cf` | Home Health Services Order (485 Plan of Care) | — | inferred |
| `home_health_skilled_nursing_cf` | Home Health: Skilled Nursing Visit — Wound Care IV Therapy Medication Management; Vital Signs Functional Assessment; Goals Discharge Criteria | — | inferred |
| `hospice_admission_cf` | Hospice: Admission Assessment and Care Planning | — | inferred |
| `hospice_eligibility_cf` | Hospice Eligibility / Terminal Prognosis Documentation | — | inferred |
| `hospice_inpatient_pain_management_cf` | Hospice/Palliative: Inpatient Symptom Management — Pain and Dyspnea | — | inferred |
| `hospice_palliative_cf` | Hospice / Palliative Care Consultation | — | inferred |
| `hospital_admission_note_cf` | Hospital Admission Note | — | inferred |
| `hospital_discharge_summary_cf` | Hospital Discharge Summary | Hospital discharge summaries with TCM billing support. GET /api/hospital-discharges?practiceId=&patientId=&admissionDate=&dischargeDate=. POST crea... | measured |
| `hospitalist_admission_cf` | Hospital Medicine: Inpatient Admission History and Physical | — | inferred |
| `hospitalist_daily_progress_cf` | Hospital Medicine: Daily Progress Note | — | inferred |
| `hospitalist_delirium_depth_cf` | Hospital Medicine: Delirium Management — CAM-ICU, PADIS Guidelines, Antipsychotics (Evidence), Non-Pharmacologic Bundles, and Subsyndromal Delirium | — | inferred |
| `hospitalist_discharge_summary_cf` | Hospital Medicine: Discharge Summary | — | inferred |
| `hospitalist_falls_prevention_cf` | Hospital Medicine: Falls Risk Assessment (Morse / STRATIFY) | — | inferred |
| `hospitalist_rapid_response_cf` | Hospitalist: Rapid Response Team — Activation Criteria, SBAR Communication, and ISBARR Handoff | — | inferred |
| `hospitalist_sepsis_care_bundle_cf` | Hospital Medicine: Sepsis — Hour-1 Bundle and Source Control | — | inferred |
| `hospital_medicine_board_cf` | Hospital Medicine Board (default) | Hospital Medicine launch board. Reads the live form repository and lists the 15 Hospital Medicine forms. Pick a different specialty from the dropdo... | measured |
| `hospital_medicine_delirium_cf` | Hospital Medicine: Delirium — CAM Assessment, Predisposing/Precipitating Factors, and Non-Pharmacologic Bundle | — | inferred |
| `hospital_medicine_discharge_planning_cf` | Hospital Medicine: Discharge Planning and Transitions of Care | — | inferred |
| `hospital_medicine_inpatient_hyperglycemia_cf` | Hospital Medicine: Inpatient Hyperglycemia and Diabetes — Target Glucose Ranges (ICU 140-180, Non-ICU 140-180), Basal-Bolus-Correction Insulin Protocol, DKA/HHS Management, and Steroid-Induced Hyperglycemia | — | inferred |
| `hospital_medicine_pe_prophylaxis_cf` | Hospital Medicine: VTE Prophylaxis — Padua Score, Caprini Score, and Pharmacologic vs. Mechanical Prevention | — | inferred |
| `hospital_medicine_rapid_response_cf` | Hospital Medicine: Rapid Response Team, Early Warning Scores (NEWS2, MEWS), Deteriorating Patient Protocol, and ICU Transfer Criteria | — | inferred |
| `hospital_medicine_sepsis_bundle_cf` | Hospital Medicine: Sepsis Bundle — Hour-1 Protocol, Vasopressor Escalation, Corticosteroids, and Source Control Timing | — | inferred |
| `hospital_medicine_sepsis_bundles_cf` | Hospital Medicine: Sepsis — Sepsis-3 Definition, Hour-1 Bundle (SSC 2018), Blood Culture Timing, Vasopressor Selection (Norepinephrine First), Procalcitonin-Guided De-escalation | — | inferred |
| `hospital_medicine_transitions_care_cf` | Hospital Medicine: Discharge Planning and Transitions of Care | — | inferred |
| `hospital_rounding_note_cf` | Hospital Rounding / Inpatient Progress Note | — | inferred |
| `hyperlipidemia_management_cf` | Hyperlipidemia / Dyslipidemia Management Visit | — | inferred |
| `hyperpituitarism_cf` | Pituitary Tumor / Hyperpituitarism | — | inferred |
| `hypertension_management_cf` | Hypertension Management Visit | — | inferred |
| `hypertension_visit_cf` | Hypertension Management Visit | — | inferred |
| `hyperthyroidism_cf` | Hyperthyroidism / Graves Disease Management Visit | — | inferred |
| `ibd_management_cf` | IBD Management Visit | — | inferred |
| `icd_cpt_rules_cf` | ICD-CPT Charge Rules | — | inferred |
| `icu_aki_renal_replacement_cf` | ICU: Acute Kidney Injury and Renal Replacement Therapy | — | inferred |
| `icu_daily_rounding_cf` | ICU Daily Rounding Note | — | inferred |
| `icu_hemodynamic_monitoring_cf` | ICU Hemodynamic Monitoring and Shock Management | — | inferred |
| `icu_ventilator_management_cf` | ICU Ventilator Management (ARDS/ARF) | — | inferred |
| `icu_withdrawal_comfort_cf` | ICU: Withdrawal of Life-Sustaining Treatment / Comfort Care | — | inferred |
| `id_antimicrobial_stewardship_cf` | Infectious Disease: Antimicrobial Stewardship Review | — | inferred |
| `id_endocarditis_cf` | Infectious Disease: Infective Endocarditis Consultation | — | inferred |
| `id_hiv_management_cf` | Infectious Disease: HIV Management Visit | — | inferred |
| `id_osteomyelitis_cf` | Infectious Disease: Osteomyelitis / Bone Infection Consultation | — | inferred |
| `id_travel_medicine_cf` | Infectious Disease: Travel Medicine Consultation | — | inferred |
| `imaging_order_cf` | Diagnostic Imaging Order (CPOE) | — | inferred |
| `imaging_orders_cf` | Imaging Orders (Radiology) | — | inferred |
| `imaging_orders_wq_cf` | Imaging Orders | — | inferred |
| `immunization_admin_cf` | Immunization Administration | — | inferred |
| `immunization_cf` | Immunizations | — | inferred |
| `immunizations_cf` | Immunizations | — | inferred |
| `immunization_schedule_cf` | Immunization Record & Schedule | — | inferred |
| `immunodeficiency_cf` | Immunodeficiency Assessment | — | inferred |
| `immunodeficiency_workup_cf` | Primary Immunodeficiency Evaluation | — | inferred |
| `immunology_primary_immunodeficiency_cf` | Immunology: Primary Immunodeficiency — CVID XLA Bruton Agammaglobulinemia; IgG Subclass Deficiency; IVIG Subcutaneous SCIg; SCID Bone Marrow Transplant; DiGeorge Thymus; Chronic Granulomatous Disease CGD; Wiskott-Aldrich; Complement C3 C4 Deficiency | — | inferred |
| `incident_report_cf` | Incident Report (default) | Patient safety incident reporting. GET /api/incident-reports?practiceId=&status=&incidentType=&severity=&patientId= (itemsKey=incidentReports). POS... | measured |
| `infectious_covid19_treatment_cf` | Infectious Disease: COVID-19 Treatment — Paxlovid Nirmatrelvir-Ritonavir; Remdesivir; Molnupiravir; Dexamethasone Severe; Baricitinib JAK; Tocilizumab IL-6; HFNC CPAP; Anticoagulation VTE; Variant Surveillance; Antigen PCR Testing | — | inferred |
| `infectious_disease_antimicrobial_stewardship_cf` | Infectious Disease: Antimicrobial Stewardship — Duration Guidance, IV-to-PO Conversion, De-escalation Triggers, and PK/PD Optimization | — | inferred |
| `infectious_disease_antimicrobial_stewardship_deep_cf` | Infectious Disease: Antimicrobial Stewardship — Deep Dive | — | inferred |
| `infectious_disease_board_cf` | Infectious Disease Board (default) | Infectious Disease launch board. Reads the live form repository and lists the 56 Infectious Disease forms. Pick a different specialty from the drop... | measured |
| `infectious_disease_bone_joint_cf` | Infectious Disease: Septic Arthritis and Osteomyelitis — Joint Aspiration, Empiric Antibiotics, and Duration | — | inferred |
| `infectious_disease_cdiff_cf` | Infectious Disease: C. difficile Infection — Fidaxomicin Vancomycin Bezlotoxumab Fecal; Metronidazole FMT Recurrent Fulminant; Colectomy Toxin PCR EIA NAAT | — | inferred |
| `infectious_disease_c_difficile_cf` | Infectious Disease: Clostridioides difficile CDI Non-Severe — Vancomycin 125mg QID Fidaxomicin 200mg DIFICID; Bezlotoxumab Zinplava MODIFY; Fecal Microbiota FMT PUNCH-CD2; SER-109 ECOSPOR3 Ribaxamase Oral Spores Recurrence | — | inferred |
| `infectious_disease_cdi_recurrent_cf` | Infectious Disease: Clostridioides difficile CDI — Fidaxomicin Bezlotoxumab Vancomycin FMT; PUNCH-CD3 ECOSPOR4 VOWST RBX2660 Recurrent; Fecal Microbiota Transplant Taper Rifaximin | — | inferred |
| `infectious_disease_cf` | Infectious Disease Consultation / HIV Management | — | inferred |
| `infectious_disease_cmv_cf` | Infectious Disease: Cytomegalovirus CMV — Transplant Immunocompromised HIV; CMV Retinitis Colitis Pneumonitis; Ganciclovir Valganciclovir; Foscarnet Cidofovir; CMV PCR Viral Load | — | inferred |
| `infectious_disease_cmv_opportunistic_cf` | Infectious Disease: CMV Disease, PCP Pneumonia, Toxoplasmosis — Immunocompromised Host Management, Prophylaxis Thresholds, and Treatment Protocols | — | inferred |
| `infectious_disease_endemic_mycoses_cf` | Infectious Disease: Endemic Mycoses — Histoplasmosis (Ohio/Mississippi Valley, Urine Antigen, Itraconazole) and Blastomycosis (SE/Upper Midwest, Broad-Based Bud, Amphotericin B Severe) | — | inferred |
| `infectious_disease_endocarditis_cf` | Infectious Disease: Infective Endocarditis IE — Duke Criteria; Streptococcus Staphylococcus HACEK; Blood Cultures Echocardiogram; Nafcillin Vancomycin; IVDA Prosthetic; Surgical Valve | — | inferred |
| `infectious_disease_fungal_cf` | Infectious Disease: Invasive Fungal Infection | — | inferred |
| `infectious_disease_fungal_infections_cf` | Infectious Disease: Invasive Fungal Infections — Aspergillosis, Candida, Cryptococcus, and Antifungal Selection | — | inferred |
| `infectious_disease_hcv_cf` | Infectious Disease: Hepatitis C HCV Pan-Genotypic DAA — Sofosbuvir-Velpatasvir Epclusa; Glecaprevir-Pibrentasvir Mavyret; SVR12; Genotype 1-6; Fibroscan; NS5A NS5B NS3; F0-F4 Fibrosis | — | inferred |
| `infectious_disease_hcv_treatment_cf` | Infectious Disease: Hepatitis C HCV Direct-Acting — Glecaprevir Pibrentasvir Sofosbuvir Velpatasvir; SVR12 Cirrhosis Fibrosis FIB-4 Elbasvir Grazoprevir; DAA Ledipasvir ION MAGELLAN ASTRAL Reinfection | — | inferred |
| `infectious_disease_hepatitis_b_cf` | Infectious Disease: Hepatitis B HBV Chronic — HBsAg Anti-HBs HBeAg Viral Load; Tenofovir Entecavir Antiviral; HCC Surveillance Ultrasound; Vaccination; Cirrhosis Fibrosis Staging | — | inferred |
| `infectious_disease_hepatitis_c_cf` | Infectious Disease: Hepatitis C HCV Direct Acting Antivirals — Genotype Viral Load; Sofosbuvir Ledipasvir Glecaprevir; SVR12; Cirrhosis Fibrosis FIB-4; Reinfection Prevention | — | inferred |
| `infectious_disease_hiv_aids_cf` | Infectious Disease: HIV AIDS Antiretroviral Therapy ART — Biktarvy BIC-TAF; Dolutegravir; CAB-LA Injectable ATLAS; PrEP TDF-FTC; CD4 Viral Load OI Prophylaxis; TMP-SMX PCP MAC; IRIS; U=U; DOACs; Aging | — | inferred |
| `infectious_disease_hiv_art_cf` | Infectious Disease: HIV Management ART Antiretroviral — Bictegravir Cabotegravir Lenacapavir INSTI NRTI; DHHS 2024 PrEP TDF TAF Drug-Resistance Genotype; Opportunistic Infections OI Prophylaxis CD4 VL | — | inferred |
| `infectious_disease_hiv_cf` | Infectious Disease: HIV Management Antiretroviral Therapy — HAART Treatment-Naive; U=U Undetectable; PrEP PEP; Resistance Testing; OI Prophylaxis TMP-SMX; Dolutegravir Bictegravir TAF | — | inferred |
| `infectious_disease_hiv_comprehensive_cf` | Infectious Disease: HIV — Comprehensive ART Management | — | inferred |
| `infectious_disease_hiv_management_cf` | Infectious Disease: HIV Management ART INSTI CD4 VL — Bictegravir TAF/FTC Dolutegravir Cabotegravir LA CABENUVA; PrEP TDF FTC CAB LA CD4 Below 200 TMP-SMX OI Prophylaxis; Drug Resistance Toxoplasma MAC CMV Cryptococcal IRIS | — | inferred |
| `infectious_disease_hiv_prep_cf` | Infectious Disease: HIV PrEP Pre-Exposure Prophylaxis CAB — TDF/FTC Truvada DISCOVER; TAF/FTC Descovy; Cabotegravir Injectable CAB-LA HPTN 083 Q8W; PEP Post-Exposure; U=U Undetectable; STI Screen; PEPFAR | — | inferred |
| `infectious_disease_invasive_fungal_cf` | Infectious Disease: Invasive Fungal Candida Aspergillus — Echinocandins Micafungin Caspofungin First-Line Candida; Voriconazole Aspergillus; L-AmB Amphotericin; Cryptococcal Meningitis; Mucormycosis Posaconazole | — | inferred |
| `infectious_disease_lyme_cf` | Infectious Disease: Lyme Disease Borrelia Tick-Borne — Doxycycline Amoxicillin; ELISA Western Blot Serology; Erythema Migrans Bell Palsy; Carditis; Post-Treatment Lyme Syndrome | — | inferred |
| `infectious_disease_meningitis_cf` | Infectious Disease: Meningitis — CSF Analysis Opening Pressure; Bacterial Strep Pneumo Neisseria Listeria; Viral Enterovirus HSV PCR; Cryptococcal India Ink Antigen; Ceftriaxone Ampicillin Dexamethasone Before Abx; Kernig Brudzinski LP; Acyclovir | — | inferred |
| `infectious_disease_mrsa_ssti_cf` | Infectious Disease: MRSA Skin Soft Tissue Infection — Cellulitis; Abscess ID and Drainage; TMP-SMX Doxycycline; Vancomycin IV; Daptomycin; Linezolid; Bacteremia; Endocarditis; SSTI IDSA; Purulent vs Non-Purulent; Necrotizing Fasciitis | — | inferred |
| `infectious_disease_osteomyelitis_cf` | Infectious Disease: Osteomyelitis Bone Infection — Staphylococcus Aureus MRSA; Blood Culture MRI ESR CRP; Nafcillin Vancomycin IV; Salmonella Sickle Cell; Vertebral Discitis; Surgical Debridement | — | inferred |
| `infectious_disease_pneumonia_cf` | Infectious Disease: Pneumonia CAP HAP — CURB-65 PSI Score; Streptococcus Legionella Urine Antigen; Beta-Lactam Macrolide Combo; Respiratory Fluoroquinolone; MRSA Vancomycin Linezolid; PCP TMP-SMX; Aspiration; VAP; Procalcitonin Antibiotic Stewardship | — | inferred |
| `infectious_disease_prep_cf` | Infectious Disease: HIV PrEP Management — Tenofovir Emtricitabine Cabotegravir; STI Screen Renal Monitoring; Adherence Risk Assessment | — | inferred |
| `infectious_disease_rickettsial_tickborne_cf` | Infectious Disease: Rickettsial and Tick-Borne Diseases — RMSF Doxycycline (Empiric Before Rash), Ehrlichia HGA, Lyme Disease Late Manifestations Carditis/Arthritis/Neuroborreliosis, and Tularemia Streptomycin/Gentamicin | — | inferred |
| `infectious_disease_sepsis_cf` | Infectious Disease: Sepsis Septic Shock — SOFA qSOFA; Antibiotics 1-Hour Bundle; Norepinephrine Vasopressin; Hydrocortisone Procalcitonin SSC | — | inferred |
| `infectious_disease_septic_arthritis_cf` | Infectious Disease: Septic Arthritis and Osteomyelitis — Antibiotic Management | — | inferred |
| `infectious_disease_stewardship_pkpd_cf` | Infectious Disease: Antimicrobial Stewardship PK/PD AUC — Vancomycin AUC/MIC Beta-Lactam Extended Infusion; ESBL Carbapenem CRKP Ceftazidime-Avibactam; Daptomycin VRE OPAT IV-to-Oral Fidaxomicin CDiff | — | inferred |
| `infectious_disease_stis_cf` | Infectious Disease: STIs — Gonorrhea Chlamydia NAAT; Syphilis RPR VDRL FTA-ABS Stages; Ceftriaxone Doxycycline; Neurosyphilis Benzathine Pen G; HIV Screen; HSV Acyclovir Valacyclovir Suppression; Trichomoniasis; Partner Notification; Expedited | — | inferred |
| `infectious_disease_tb_management_cf` | Infectious Disease: Tuberculosis Management — LTBI IGRA TST Isoniazid Rifapentine; Active TB RIPE DOT Sputum AFB; MDR-TB Drug Susceptibility | — | inferred |
| `infectious_disease_tick_borne_cf` | Infectious Disease: Tick-Borne Illnesses — Lyme, RMSF, Ehrlichiosis, and Anaplasmosis | — | inferred |
| `infectious_disease_tropical_cf` | Infectious Disease: Tropical and Neglected Diseases — Malaria Diagnosis and Treatment (Artemether-Lumefantrine, IV Artesunate), Typhoid, Dengue Severity, and Chagas Disease | — | inferred |
| `infectious_disease_tuberculosis_cf` | Infectious Disease: Tuberculosis Active LTBI RIPE — Rifampin Isoniazid Pyrazinamide; MDR-TB Bedaquiline Linezolid Pretomanid BPaL; IGRA DOT 3HP 4R LTBI | — | inferred |
| `infectious_disease_uti_cf` | Infectious Disease: UTI Urinary Tract Infection — UA Dipstick Nitrite LE; Culture 100K CFU; Uncomplicated Cystitis TMP-SMX; Nitrofurantoin; Fosfomycin; Complicated UTI; Pyelonephritis; Recurrent UTI Prevention; CAUTI; Asymptomatic Bacteriuria | — | inferred |
| `infectious_herpes_zoster_cf` | Infectious Disease: Herpes Zoster Shingles — VZV Reactivation; PHN Postherpetic Neuralgia; Valacyclovir Within 72H; Zoster Ophthalmicus Hutchinson; Ramsay Hunt; Shingrix RZV Vaccine 2-Dose; Disseminated Immunocompromised; Gabapentin Pregabalin | — | inferred |
| `infectious_hiv_art_cf` | Infectious Disease: HIV Treatment ART — INSTI Bictegravir Dolutegravir Cabotegravir; NRTI TAF TDF FTC 3TC; CD4 Viral Load; PrEP Pre-Exposure Prophylaxis; OI Opportunistic Infection Prophylaxis; Resistance Testing Genotype; Long-Acting CAB-RPV LA | — | inferred |
| `infectious_meningitis_encephalitis_cf` | Infectious Disease: Meningitis Encephalitis — Bacterial Viral HSV Fungal; CSF Pleocytosis; Ceftriaxone Vancomycin Ampicillin Empiric; Acyclovir HSV; Dexamethasone Adjunct; CT Before LP; Neisseria Streptococcus Listeria; Cryptococcal Antigen India Ink | — | inferred |
| `infectious_osteomyelitis_septic_arthritis_cf` | Infectious Disease: Osteomyelitis Septic Arthritis — Staph Aureus; MRI Gold Standard; ESR CRP WBC; Arthrocentesis Joint Aspiration; Vancomycin MRSA Nafcillin MSSA; Surgical Debridement Washout; Hematogenous Metaphysis Children; TBM Diabetic Foot | — | inferred |
| `infectious_tuberculosis_cf` | Infectious Disease: Tuberculosis TB — Latent LTBI Active TB; IGRA QuantiFERON TST; Chest X-Ray Cavitary Upper Lobe; Sputum AFB Culture NAAT; RIPE Rifampin Isoniazid Pyrazinamide Ethambutol; Directly Observed DOT; Drug-Resistant MDR XDR | — | inferred |
| `infertility_evaluation_cf` | Infertility Evaluation Visit | — | inferred |
| `inflammatory_bowel_disease_cf` | Inflammatory Bowel Disease (IBD) Management Visit | — | inferred |
| `infusion_therapy_cf` | In-Office Infusion Therapy Note | — | inferred |
| `infusion_therapy_visit_cf` | Outpatient Infusion Therapy Visit | — | inferred |
| `injection_admin_cf` | Injection / Vaccine Admin (default) | Injection and vaccine administration log: VACCINE/MEDICATION/ALLERGY_SHOT/INFUSION/BIOLOGICS. CVX code, NDC, CPT, lot/manufacturer/expiry, route (I... | measured |
| `injection_administration_cf` | Injection / Infusion Administration Log | — | inferred |
| `in_office_procedures_cf` | In-Office Procedures | — | inferred |
| `inpatient_consult_note_cf` | Inpatient Consultation Note | — | inferred |
| `insomnia_assessment_cf` | Insomnia Assessment and CBT-I Planning | — | inferred |
| `insurance_verification_cf` | Insurance Eligibility Verification | — | inferred |
| `integrative_acupuncture_intake_cf` | Integrative Medicine: Acupuncture Initial Assessment — Traditional Chinese Medicine Pattern; Qi Blood Deficiency Stagnation; Treatment Principles Needling Plan | — | inferred |
| `integrative_medicine_cf` | Integrative / Functional Medicine Consultation | — | inferred |
| `internal_medicine_acute_liver_failure_cf` | Internal Medicine: Acute Liver Failure — KCH Criteria, Etiologies, NAC for Non-APAP, and Transplant Listing | — | inferred |
| `internal_medicine_acute_pancreatitis_cf` | Internal Medicine: Acute Pancreatitis — Severity Scoring, ERCP Criteria, and Necrotizing Pancreatitis | — | inferred |
| `internal_medicine_adrenal_crisis_cf` | Internal Medicine: Adrenal Crisis — Recognition, Emergency Hydrocortisone, Sick Day Rules, and Primary vs. Secondary AI | — | inferred |
| `internal_medicine_alcohol_use_disorder_cf` | Internal Medicine: Alcohol Use Disorder — AUDIT-C, Withdrawal CIWA, and Pharmacotherapy | — | inferred |
| `internal_medicine_anemia_workup_cf` | Internal Medicine: Anemia Workup — Iron Deficiency, B12/Folate, Hemolytic, and Anemia of Chronic Disease | — | inferred |
| `internal_medicine_board_cf` | Internal Medicine Board (default) | Internal Medicine launch board. Reads the live form repository and lists the 16 Internal Medicine forms. Pick a different specialty from the dropdo... | measured |
| `internal_medicine_ckd_management_cf` | Internal Medicine: Chronic Kidney Disease — RAAS SGLT2 Finerenone GFR Proteinuria; Anemia EPO CKD-MBD Phosphate Binder; Dialysis Preparation Transplant ESRD | — | inferred |
| `internal_medicine_fever_unknown_cf` | Internal Medicine: Fever of Unknown Origin — FUO Classification, Diagnostic Algorithm, PET-CT Role, and Adult Still Disease vs. Lymphoma vs. Autoinflammatory | — | inferred |
| `internal_medicine_hemochromatosis_hfe_cf` | Internal Medicine: Hereditary Hemochromatosis HFE | — | inferred |
| `internal_medicine_hereditary_hemochromatosis_cf` | Internal Medicine: Hereditary Hemochromatosis — HFE C282Y/H63D, Transferrin Saturation Screening, Phlebotomy Protocol, Organ Manifestations (Liver/Joints/Heart/Endocrine), and Iron Chelation | — | inferred |
| `internal_medicine_hyperkalemia_cf` | Internal Medicine: Hyperkalemia — Emergency Management and Treatment | — | inferred |
| `internal_medicine_hyponatremia_cf` | Internal Medicine: Hyponatremia — Diagnostic and Treatment Algorithm | — | inferred |
| `internal_medicine_long_covid_cf` | Internal Medicine: Post-COVID Long COVID Management — Fatigue Brain Fog Dysautonomia; POTS Cardiac Respiratory Rehab; Symptom Cluster Approach | — | inferred |
| `internal_medicine_obesity_management_cf` | Internal Medicine: Obesity Management — BMI GLP-1 Semaglutide Tirzepatide; Anti-Obesity Medication Behavioral; Bariatric Readiness 5% Weight Loss | — | inferred |
| `internal_medicine_perioperative_cf` | Internal Medicine: Perioperative Cardiovascular Evaluation — ACC/AHA 2014/2024 MACE Risk, RCRI, Functional Capacity (METs), Beta-Blocker and Statin Continuation, and Biomarker-Based Decisions | — | inferred |
| `internal_medicine_sarcoidosis_cf` | Internal Medicine: Sarcoidosis — Organ Involvement Mapping, Lofgren Syndrome, Corticosteroid vs. Steroid-Sparing, and Cardiac Sarcoidosis | — | inferred |
| `internal_medicine_thyroid_cancer_cf` | Endocrinology: Thyroid Cancer — RAI and Targeted Therapy | — | inferred |
| `internal_medicine_vasculitis_anca_depth_cf` | Internal Medicine: ANCA Vasculitis Depth — GPA vs. MPA, Rituximab vs. Cyclophosphamide, Avacopan, Plasma Exchange, and Relapse Prevention | — | inferred |
| `interpreter_services_cf` | Language / Interpreter Services Documentation | — | inferred |
| `interstitial_lung_disease_cf` | Interstitial Lung Disease / IPF Management Visit | — | inferred |
| `interventional_cardiology_board_cf` | Interventional Cardiology Board (default) | Interventional Cardiology launch board. Reads the live form repository and lists the 6 Interventional Cardiology forms. Pick a different specialty ... | measured |
| `interventional_cardiology_cf` | Interventional Cardiology (default) | Interventional Cardiology: cardiac_catheterizations (diagnostic cath: indication, urgency ELECTIVE/URGENT/EMERGENT/SALVAGE; arterial+venous access;... | measured |
| `interventional_cardiology_ep_ablation_cf` | Electrophysiology: Cardiac Ablation Evaluation | — | inferred |
| `interventional_cardiology_icd_crt_cf` | Electrophysiology: ICD and CRT Device Management | — | inferred |
| `interventional_cardiology_pci_cf` | Interventional Cardiology: PCI (Percutaneous Coronary Intervention) | — | inferred |
| `interventional_cardiology_structural_cf` | Interventional Cardiology: Structural Heart Disease (MitraClip / LAAO / ASD) | — | inferred |
| `interventional_cardiology_structural_heart_cf` | Interventional Cardiology: Structural Heart — TAVI/TAVR, MitraClip, and Watchman Selection | — | inferred |
| `interventional_cardiology_tavr_cf` | Interventional Cardiology / Cardiac Surgery: TAVR Evaluation | — | inferred |
| `interventional_radiology_board_cf` | Interventional Radiology Board (default) | Interventional Radiology launch board. Reads the live form repository and lists the 5 Interventional Radiology forms. Pick a different specialty fr... | measured |
| `interventional_radiology_cf` | Interventional Radiology (default) | Interventional radiology consultations and procedure reports covering vascular, oncologic, and non-vascular IR procedures. | measured |
| `ir_ablation_report_cf` | Tumor Ablation Report (RFA / MWA / Cryo) | — | inferred |
| `ir_liver_biopsy_cf` | Image-Guided Liver Biopsy Report | — | inferred |
| `ir_peripheral_angioplasty_cf` | Peripheral Angioplasty / Stenting Report | — | inferred |
| `ir_port_placement_cf` | Venous Port / PICC Placement Report | — | inferred |
| `itp_management_cf` | Immune Thrombocytopenia (ITP) Management | — | inferred |
| `ivf_cycle_cf` | IVF Cycle Monitoring Visit | — | inferred |
| `joint_injection_cf` | Joint / Bursa Injection Note | — | inferred |
| `kanban_card_overrides_cf` | Kanban Card Overrides | — | inferred |
| `kanban_manual_cards_cf` | Kanban Manual Cards | — | inferred |
| `kanban_schedule_requests_cf` | Kanban Schedule Requests | — | inferred |
| `keywords_cf` | Quick Phrase Library | — | inferred |
| `kidney_stones_cf` | Kidney Stone Management | — | inferred |
| `kidney_transplant_visit_cf` | Kidney Transplant Follow-Up Visit | — | inferred |
| `knee_arthroscopy_preop_cf` | Knee Arthroscopy Pre-Op Evaluation | — | inferred |
| `labor_delivery_cf` | Labor and Delivery: Intrapartum Progress Note | — | inferred |
| `lab_order_cf` | Laboratory Order (CPOE) | — | inferred |
| `lab_orders_wq_cf` | Lab Orders | — | inferred |
| `lab_result_notification_cf` | Lab Result Review & Notification | — | inferred |
| `lab_result_review_cf` | Lab Result Review | — | inferred |
| `lab_results_cf` | Lab Results | — | inferred |
| `lab_results_review_cf` | Lab Results Review & Notification | — | inferred |
| `labs_inbox_cf` | Labs & Results Inbox | — | inferred |
| `lactation_support_cf` | Lactation Support / Breastfeeding Consultation | — | inferred |
| `letter_admin_cf` | Letter Templates & Admin | — | inferred |
| `letter_dunning_series_cf` | Letter Dunning Series | — | inferred |
| `letter_templates_cf` | Letter Templates | — | inferred |
| `liver_transplant_visit_cf` | Liver Transplant Follow-Up Visit | — | inferred |
| `locations_cf` | Locations (default) | LocationsCF v1 (legacy practice-locations.html replacement): the practice's service locations. Read-first over GET /api/practice-locations. v2: add... | measured |
| `long_covid_cf` | Post-COVID / Long COVID Clinic Visit | — | inferred |
| `lumbar_puncture_cf` | Lumbar Puncture / CSF Analysis | — | inferred |
| `lung_cancer_management_cf` | Lung Cancer Management | — | inferred |
| `lupus_management_cf` | Systemic Lupus Erythematosus (SLE) Management Visit | — | inferred |
| `lymphedema_cf` | Lymphedema Assessment | — | inferred |
| `lymphoma_management_cf` | Lymphoma Management / Surveillance Visit | — | inferred |
| `male_health_testosterone_cf` | Male Health: Testosterone Deficiency Hypogonadism — Total Free T LH FSH; TRT Gel Injection; Erectile Dysfunction PDE5; Prostate PSA; Fertility Sperm | — | inferred |
| `male_hypogonadism_cf` | Male Hypogonadism / Testosterone Deficiency Management | — | inferred |
| `male_infertility_evaluation_cf` | Reproductive Medicine: Male Infertility — Semen Analysis and Workup | — | inferred |
| `mandatory_fields_cf` | Mandatory Fields Configuration (AD-18) | — | inferred |
| `manual_payments_cf` | Manual Payment | — | inferred |
| `maternal_fetal_medicine_board_cf` | Maternal-Fetal Medicine Board (default) | Maternal-Fetal Medicine launch board. Reads the live form repository and lists the 6 Maternal-Fetal Medicine forms. Pick a different specialty from... | measured |
| `maternal_fetal_medicine_cf` | Maternal-Fetal Medicine Consultation | Maternal-Fetal Medicine (MFM / High-Risk OB): mfm_consults (consult date; GA weeks+days; EDD; LMP; dating method; G/P/T/P/A/L; referral reason; ref... | measured |
| `maternal_fetal_medicine_hypertension_cf` | Maternal-Fetal Medicine: Hypertensive Disorders of Pregnancy | — | inferred |
| `maternal_fetal_medicine_preterm_cf` | Maternal-Fetal Medicine: Preterm Labor and Preterm Birth Prevention | — | inferred |
| `maternal_fetal_preterm_labor_cf` | Maternal-Fetal Medicine: Preterm Labor — Tocolysis, Antenatal Corticosteroids, and Magnesium Neuroprotection | — | inferred |
| `mds_management_cf` | Myelodysplastic Syndrome (MDS) Management | — | inferred |
| `medical_certifications_cf` | Medical Certifications (default) | Medical certifications and fitness-for-duty: DOT physicals, FMLA certifications, disability certificates, return-to-work, sports physicals, CDL exa... | measured |
| `medical_evidence_gaps_cf` | Medical Evidence Gaps | — | inferred |
| `medical_genetics_board_cf` | Medical Genetics Board (default) | Medical Genetics launch board. Reads the live form repository and lists the 5 Medical Genetics forms. Pick a different specialty from the dropdown,... | measured |
| `medical_oncology_board_cf` | Medical Oncology Board (default) | Medical Oncology launch board. Reads the live form repository and lists the 5 Medical Oncology forms. Pick a different specialty from the dropdown,... | measured |
| `medical_oncology_breast_cancer_advanced_cf` | Medical Oncology: Advanced/Metastatic Breast Cancer Systemic Therapy | — | inferred |
| `medical_oncology_colorectal_cf` | Medical Oncology: Colorectal Cancer Systemic Therapy | — | inferred |
| `medical_oncology_immunotherapy_cf` | Medical Oncology: Immunotherapy — irAE Monitoring and Management | — | inferred |
| `medical_oncology_lung_cancer_cf` | Medical Oncology: Lung Cancer — Staging and Systemic Therapy | — | inferred |
| `medical_oncology_prostate_cancer_cf` | Medical Oncology: Prostate Cancer — Metastatic and Castration Resistance | — | inferred |
| `medication_assisted_treatment_cf` | Medication-Assisted Treatment (MAT) Monthly Note | — | inferred |
| `medication_management_psych_cf` | Psychiatric Medication Management | — | inferred |
| `medication_management_visit_cf` | Psychiatric Medication Management Visit (Brief) | — | inferred |
| `medication_prior_auth_cf` | Medication Prior Authorization Request | — | inferred |
| `medication_reconciliation_cf` | Medication Reconciliation | — | inferred |
| `medication_refill_cf` | Medication Management & Refill Tracker | — | inferred |
| `medication_review_geriatric_cf` | Geriatric Medication Review (Deprescribing) | — | inferred |
| `medication_therapy_management_cf` | Medication Therapy Management (MTM) | — | inferred |
| `melanoma_cf` | Melanoma Surveillance and Management | — | inferred |
| `melanoma_oncology_cf` | Melanoma Oncology (default) | Melanoma oncology evaluations and treatment visits including staging, molecular profiling, and systemic therapy management. | measured |
| `melanoma_surveillance_cf` | Melanoma Surveillance & Management Visit | — | inferred |
| `memory_clinic_cf` | Memory Clinic (default) | Memory Clinic / Cognitive Neurology: memory_evals (eval date; provider; referral source+reason; chief complaint; informant name+relationship+reliab... | measured |
| `menopause_management_cf` | Menopause Management Visit | — | inferred |
| `mens_health_exam_cf` | Men's Health Annual Exam | — | inferred |
| `mental_health_progress_cf` | Mental Health Progress Note | — | inferred |
| `mental_status_exam_cf` | Mental Status Examination (MSE) | — | inferred |
| `message_center_cf` | Message Center | — | inferred |
| `messaging_campaigns_cf` | Messaging Campaigns (default) | Template-based outbound voice+SMS+email+letter campaigns (ECW-EN-3 mock seam). GET /api/messaging-campaigns?practiceId=&status= (itemsKey=items). P... | measured |
| `messaging_cf` | Patient Messaging | — | inferred |
| `mfa_cf` | MFA Enrollment | — | inferred |
| `mfm_consult_cf` | Maternal-Fetal Medicine: High-Risk OB Consultation | — | inferred |
| `migraine_management_cf` | Migraine / Headache Management Visit | — | inferred |
| `minor_procedure_cf` | Minor Office Procedure Note | — | inferred |
| `ml_cf` | ML Prediction Engine | — | inferred |
| `mock_cf` | Mock Submission | — | inferred |
| `mock_services_cf` | Mock Services | — | inferred |
| `module_settings_cf` | Module Settings | — | inferred |
| `movement_disorder_cf` | Movement Disorder Clinic | — | inferred |
| `mri_brain_report_cf` | MRI Brain Structured Report | — | inferred |
| `ms_clinic_cf` | MS Clinic (default) | Multiple Sclerosis (MS) Clinic: ms_evals (eval type INITIAL/ANNUAL/INTERIM; MS phenotype RRMS/SPMS/PPMS/CIS/RIS; diagnosis date+age; McDonald crite... | measured |
| `multiple_myeloma_cf` | Multiple Myeloma Management | — | inferred |
| `multiple_sclerosis_cf` | Multiple Sclerosis (MS) Management Visit | — | inferred |
| `musculoskeletal_mri_report_cf` | Musculoskeletal MRI Structured Report | — | inferred |
| `narcolepsy_evaluation_cf` | Narcolepsy / Hypersomnia Evaluation | — | inferred |
| `neonatal_icu_followup_cf` | NICU Graduate Developmental Follow-Up Visit | — | inferred |
| `neonatal_newborn_cf` | Neonatal / Newborn Visit Note | — | inferred |
| `neonatology_board_cf` | Neonatology Board (default) | Neonatology launch board. Reads the live form repository and lists the 14 Neonatology forms. Pick a different specialty from the dropdown, narrow w... | measured |
| `neonatology_cf` | Neonatology / NICU Assessment | — | inferred |
| `neonatology_jaundice_cf` | Neonatology: Neonatal Hyperbilirubinemia Jaundice — TSB Total Serum Bilirubin; Phototherapy BiliTool Nomogram; ABO Incompatibility Coombs; G6PD; Physiologic vs Pathologic; Exchange Transfusion; Breastfeeding Jaundice; Kernicterus; Hour-Specific | — | inferred |
| `neonatology_neonatal_jaundice_cf` | Neonatology: Neonatal Jaundice — Hour-Specific Nomogram, Phototherapy Thresholds, and Exchange Transfusion | — | inferred |
| `neonatology_neonatal_sepsis_cf` | Neonatology: Neonatal Sepsis — EOS vs. LOS Risk Stratification, SafeEst Calculator, Empiric Antibiotics, and CSF Interpretation | — | inferred |
| `neonatology_newborn_assessment_cf` | Neonatology: Newborn Nursery Assessment — APGAR Birth Weight Feeding Jaundice; Head to Toe Exam Vital Signs; Discharge Criteria Newborn | — | inferred |
| `neonatology_nicu_graduate_followup_cf` | Neonatology: NICU Graduate Follow-Up — Corrected Age Neurodevelopment Hearing; BPD ROP Necrotizing Enterocolitis IVH; Early Intervention NICU High-Risk | — | inferred |
| `neonatology_prematurity_management_cf` | Neonatology: Premature Infant — NICU Management and Follow-up | — | inferred |
| `neonatology_rds_surfactant_cf` | Neonatology: Neonatal RDS Respiratory Distress Syndrome — Surfactant Deficiency; Antenatal Betamethasone; CPAP Early NCPAP; Surfactant Replacement Poractant Calfactant; INSURE Technique; Mechanical Ventilation LPV; BPD Bronchopulmonary Dysplasia | — | inferred |
| `nephrology_acute_interstitial_nephritis_cf` | Nephrology: Acute Interstitial Nephritis — Drug-Induced (PPIs Most Common, Beta-Lactams, NSAIDs, Checkpoint Inhibitors), Classic Triad Rare 10-30%, Kidney Biopsy Gold Standard, Prednisone 1 mg/kg After 1-2 Weeks if No Improvement, and IgG4-RKD Rituximab | — | inferred |
| `nephrology_adpkd_cf` | Nephrology: Polycystic Kidney Disease ADPKD PKD1 PKD2 — Tolvaptan TEMPO; Mayo TKV Class; Hypertension BP Control; Dialysis Transplant Referral | — | inferred |
| `nephrology_aki_cf` | Nephrology: Acute Kidney Injury AKI — Pre-renal Intrinsic Postrenal; Creatinine BUN Urine Na; KDIGO Staging; Nephrotoxin Avoidance; Dialysis RRT Indication | — | inferred |
| `nephrology_aki_management_cf` | Nephrology: AKI Acute Kidney Injury KDIGO Stage 1-2-3 — Prerenal FENa Intrinsic Postrenal ATN; Contrast Prevention; CRRT Indications; Aminoglycoside Vancomycin Nephrotox; HRS Terlipressin; Rhabdomyolysis; NSAIDs ACE Interruption | — | inferred |
| `nephrology_board_cf` | Nephrology Board (default) | Nephrology launch board. Reads the live form repository and lists the 37 Nephrology forms. Pick a different specialty from the dropdown, narrow wit... | measured |
| `nephrology_cf` | Nephrology (default) | Nephrology clinic assessments: CKD staging (G1-G5 eGFR categories + albuminuria A1-A3), eGFR rate of change, dialysis modality (HD/PD/home), transp... | measured |
| `nephrology_chronic_kidney_disease_cf` | Nephrology: Chronic Kidney Disease CKD — GFR Staging G1-G5; ACE Inhibitor ARB Proteinuria; SGLT2 Dapagliflozin Finerenone; Dialysis Transplant Preparation; Anemia EPO | — | inferred |
| `nephrology_ckd_anemia_cf` | Nephrology: Anemia of CKD — Iron Repletion, ESA Dosing, HIF-PHI, and Targets Without Overcorrection | — | inferred |
| `nephrology_ckd_cf` | Nephrology: Chronic Kidney Disease CKD KDIGO Staging — Finerenone Kerendia; SGLT2 Dapagliflozin; ACEi ARB Proteinuria; Anemia ESA Darbepoetin; MBD Sevelamer Calcimimetic; Dialysis Access AV Fistula | — | inferred |
| `nephrology_ckd_complications_cf` | Nephrology: CKD Complications Management — Hyperkalemia Patiromer; Anemia ESA Ferritin; Metabolic Acidosis Bicarb; MBD PTH Phosphate; Dialysis Planning | — | inferred |
| `nephrology_ckd_dkd_management_cf` | Nephrology: Diabetic Kidney Disease CKD DKD — SGLT2 DAPA-CKD CREDENCE EMPA-KIDNEY Finerenone; FIDELIO Sparsentan PROTECT Bardoxolone ACEI; Proteinuria Blood Pressure GFR Staging Albuminuria | — | inferred |
| `nephrology_ckd_management_cf` | Nephrology: Chronic Kidney Disease CKD KDIGO — SGLT2i Finerenone FIGARO CREDENCE; ACE ARB Proteinuria uACR; Erythropoietin ESA Phosphate Dialysis | — | inferred |
| `nephrology_ckd_progression_cf` | Nephrology: CKD Progression — Slowing Strategies and Preparation for RRT | — | inferred |
| `nephrology_ckd_renoprotection_cf` | Nephrology: CKD Renoprotection — SGLT2 Inhibitors CREDENCE/DAPA-CKD Class I; Finerenone MRA FIDELIO/FIGARO; ACEi/ARB; BP Target Under 120 SPRINT/ACCORD; Uric Acid; UPCR Over 300 Threshold; GFR Staging; Kidney-DKDQ Risk Calculator | — | inferred |
| `nephrology_complement_mediated_tma_cf` | Nephrology: Complement-Mediated TMA — aHUS, TTP (ADAMTS13), HUS Differentiation, Eculizumab Indications, and Thrombotic Microangiopathy Classification | — | inferred |
| `nephrology_dialysis_access_cf` | Nephrology: Hemodialysis Access and Adequacy — AV Fistula Graft Catheter; Kt/V URR Clearance; Peritoneal Dialysis CAPD APD; PD Peritonitis Exit-Site; Encapsulating Peritoneal Sclerosis | — | inferred |
| `nephrology_dialysis_initiation_cf` | Nephrology: Dialysis Initiation — eGFR Thresholds, HD vs. PD Selection, and AV Fistula Planning | — | inferred |
| `nephrology_electrolyte_hyponatremia_cf` | Nephrology: Hyponatremia — Serum Osmolality-Based Classification (Hypo/Iso/Hyperosmolar), Urine Sodium and Osmolality Interpretation, SIADH Diagnosis, Tolvaptan SALT Trials, and Hypernatremia | — | inferred |
| `nephrology_glomerulonephritis_cf` | Nephrology: Glomerulonephritis IgA Nephropathy FSGS ANCA — Oxford MEST-C; Sparsentan PROTECT; Avacopan C5a; Membranous PLA2R Rituximab; Minimal Change MCD; Anti-GBM Goodpasture Crescentic RPGN Cyclophosphamide | — | inferred |
| `nephrology_hyperkalemia_cf` | Nephrology: Hyperkalemia Management — ECG Peaked T Sine Wave; Calcium Gluconate Membrane Stabilize; Insulin Dextrose; Sodium Bicarb Shift; Kayexalate Patiromer Lokelma Excretion; Dialysis Emergent; RAAS Hold; Fludrocortisone Hypoaldosteronism | — | inferred |
| `nephrology_hyperkalemia_management_cf` | Nephrology: Hyperkalemia — ECG Manifestations, Acute Management Stepwise, Potassium Binders, and Chronic Recurrence Prevention | — | inferred |
| `nephrology_hypertensive_ckd_cf` | Nephrology: Hypertensive CKD Prevention — SGLT2i FIDELIO CREDENCE ACEi ARB; Finerenone Sparsentan RAAS Proteinuria; eGFR Decline KDIGO Urine ACR Biopsy | — | inferred |
| `nephrology_hyponatremia_cf` | Nephrology: Hyponatremia — Na Under 135; Hypo-Iso-Hyper Osmolar; SIADH ADH Excess; Hypovolemic Hypervolemic Euvolemic; Urine Sodium Osmolality; Correction Rate 6-8 mEq/L Per Day ODS Osmotic Demyelination; 3 pct Saline Symptomatic; Tolvaptan Vaptans | — | inferred |
| `nephrology_iga_nephropathy_cf` | Nephrology: IgA Nephropathy IgAN Oxford MEST-C — Sparsentan Iptacopan Budesonide TESTING4; ACE ARB Proteinuria SGLT2i; Complement C3 Alternative Pathway | — | inferred |
| `nephrology_igan_management_cf` | Nephrology: IgA Nephropathy Oxford MEST-C Proteinuria — Sparsentan PROTECT Budesonide Nefecon NEFIGARD ISN 2021; RAAS ACEi ARB Target Below 1g Proteinuria SGLT2i CKD; Avacopan Complement Cyclophosphamide MMF Tonsillectomy | — | inferred |
| `nephrology_interstitial_nephritis_cf` | Nephrology: Acute Interstitial Nephritis AIN — Drug-Induced NSAID PPI Beta-Lactam; Eosinophils Pyuria; Steroids Prednisone; Granulomatous Sarcoid; TINU Uveitis; Kidney Biopsy; Infection-Related Streptococcal; Renal Recovery CKD Risk | — | inferred |
| `nephrology_kidney_transplant_cf` | Nephrology: Kidney Transplant Comprehensive Management — Rejection DSA CNI BK Nephropathy Tacrolimus; MMF mTOR Everolimus Belatacept Acute Chronic; DGF Sensitization HLA Crossmatch ABMR TCMR | — | inferred |
| `nephrology_lupus_nephritis_cf` | Nephrology: Lupus Nephritis ISN Class III-IV-V Active — Mycophenolate Belimumab BLISS-LN; Voclosporin Lupkynis Calcineurin Inhibitor; Cyclophosphamide NIH; Obinutuzumab Phase 3 | — | inferred |
| `nephrology_membranous_nephropathy_cf` | Nephrology: Membranous Nephropathy and Nephrotic — Anti-PLA2R 75% Primary; Rituximab Superior Cyclosporine MENTOR; Spontaneous Remission 30%; Malignancy Secondary MN; FSGS Primary vs. Secondary Sparsentan; Minimal Change Disease Prednisone; VTE Risk | — | inferred |
| `nephrology_mpgn_c3g_cf` | Nephrology: MPGN, C3 Glomerulopathy, and Dense Deposit Disease — Complement Pathway, Avacopan, Rituximab, and Kidney Biopsy Interpretation | — | inferred |
| `nephrology_nephrotic_syndrome_cf` | Nephrology: Nephrotic Syndrome Management — FSGS Membranous MCD Minimal Change; Rituximab Cyclophosphamide Proteinuria; Edema Albumin Lipids RAAS | — | inferred |
| `nephrology_podocytopathy_cf` | Nephrology: Podocytopathies — FSGS vs. MCD, Sparsentan (DUPLEX), High-Dose Steroids, Cyclosporine, and Podocin/NPHS2 Genetic Testing | — | inferred |
| `nephrology_primary_gn_cf` | Nephrology: Primary Glomerulonephritis IgA PLA2R — Membranous Rituximab MENTOR FSGS Sparsentan; ANCA GPA MPA Anti-GBM Goodpasture Plasmapheresis; Budesonide Tarpeyo PROTECT Avacopan ADVOCATE | — | inferred |
| `nephrology_visit_cf` | Nephrology / CKD Follow-up Visit | — | inferred |
| `neurology_acute_ischemic_stroke_cf` | Neurology: Acute Ischemic Stroke AIS Thrombolysis — tPA Alteplase Tenecteplase Mechanical Thrombectomy; NIHSS CT Perfusion DAWN DEFUSE-3 Wake-Up Stroke; Antiplatelet POINT Dual Anticoagulation PFO Closure | — | inferred |
| `neurology_advanced_parkinson_cf` | Neurology: Advanced Parkinson Disease — DBS Subthalamic Nucleus vs. GPi; Levodopa-Carbidopa Intestinal Gel LCIG Duopa; Subcutaneous Apomorphine; Focused Ultrasound; Motor Fluctuations On/Off; Dyskinesia; MAO-B and COMT Inhibitors | — | inferred |
| `neurology_als_cf` | Neurology: Amyotrophic Lateral Sclerosis ALS — Riluzole Edaravone AMX0035 Tofersen; FVC PEG NIV BiPAP; SOD1 C9orf72; ALSFRS-R UMN LMN | — | inferred |
| `neurology_als_management_cf` | Neurology: Amyotrophic Lateral Sclerosis ALS — Riluzole Edaravone Tofersen AMX0035; UMN LMN EMG Bulbar PEG NIV BiPAP; SOD1 TDP-43 FUS C9orf72 Multidisciplinary | — | inferred |
| `neurology_als_mnd_cf` | Neurology: ALS and Motor Neuron Disease — El Escorial Criteria, Riluzole/Edaravone/Sodium Phenylbutyrate-Taurursodiol (AMX0035), Respiratory Management (NIV Timing FVC 50%), and Multidisciplinary Care | — | inferred |
| `neurology_alzheimer_cf` | Neurology: Alzheimer Disease — Amyloid PET/CSF Biomarkers, Anti-Amyloid Therapy (Lecanemab/Donanemab), and ARIA Management | — | inferred |
| `neurology_alzheimer_dementia_cf` | Neurology: Alzheimer Disease Dementia Amyloid Tau ATN — Lecanemab CLARITY-AD FDA 2023; Donanemab TRAILBLAZER; ARIA; Donepezil Rivastigmine Galantamine; Memantine; MoCA MMSE; Lewy Body FTD Vascular; MCI; BPSD | — | inferred |
| `neurology_autonomic_neuropathy_cf` | Neurology: Autonomic Neuropathy — POTS, Orthostatic Hypotension, MSA, Diabetic Autonomic Neuropathy, and Tilt Table Testing | — | inferred |
| `neurology_board_cf` | Neurology Board (default) | Neurology launch board. Reads the live form repository and lists the 69 Neurology forms. Pick a different specialty from the dropdown, narrow with ... | measured |
| `neurology_cf` | Neurology (default) | Neurology clinic assessments: multi-condition coverage (stroke/TIA mRS, Parkinson Hoehn-Yahr, MS EDSS, epilepsy seizure log, headache MIDAS, dement... | measured |
| `neurology_cidp_gbs_cf` | Neurology: CIDP GBS Peripheral Neuropathy Inflammatory — IVIG 2g/kg; Plasma Exchange PLEX; Prednisone; Rituximab; Efgartigimod; Albumin CSF; NCS EMG; Nerve Biopsy; Anti-MAG; Multifocal Motor; Anti-Nodo | — | inferred |
| `neurology_dementia_cf` | Neurology: Dementia Alzheimer Disease — Amyloid Tau; Lecanemab Donanemab Anti-Amyloid; Donepezil Rivastigmine Cholinesterase; Memantine; Lewy Body DLB; FTD Frontotemporal; Vascular; Neuropsychological Testing; MoCA MMSE; Caregiver | — | inferred |
| `neurology_dlb_management_cf` | Neurology: Dementia with Lewy Bodies DLB — Alpha-Synuclein REM Sleep Behavior Disorder; Rivastigmine Levodopa Caution Neuroleptic; Clonazepam Melatonin Autonomic Cognitive Fluctuation | — | inferred |
| `neurology_drug_resistant_epilepsy_cf` | Neurology: Drug-Resistant Epilepsy Comprehensive — Lacosamide Brivaracetam Cenobamate Perampanel; VNS RNS DBS Ketogenic Diet Surgery; SUDEP LGS Dravet SCN1A Corpus Callosotomy | — | inferred |
| `neurology_epilepsy_cf` | Neurology: Epilepsy Seizure Disorders Classification — Levetiracetam Valproate Lamotrigine Oxcarbazepine; Status Epilepticus Lorazepam Levetiracetam; AED Drug-Drug Interactions; TDM Levels | — | inferred |
| `neurology_epilepsy_drug_resistant_cf` | Neurology: Drug-Resistant Epilepsy — Failure of 2+ ASMs, EMU Monitoring, Temporal Lobectomy 65-70% Seizure-Free, POEM/Heller Myotomy, Neuromodulation VNS/RNS/DBS, and Ketogenic Diet | — | inferred |
| `neurology_epilepsy_management_cf` | Neurology: Epilepsy Seizure AED Management — Valproate Lamotrigine Levetiracetam Lacosamide; ILAE 2017 Focal Generalized SUDEP Cenobamate XCOPRI; Brivaracetam Perampanel Stiripentol Pregnancy AED | — | inferred |
| `neurology_epilepsy_refractory_cf` | Neurology: Refractory Epilepsy — Drug-Resistant Epilepsy Definition (ILAE 2010), Epilepsy Surgery Evaluation (Video-EEG/SEEG/fMRI), Responsive Neurostimulation (RNS), VNS, and Ketogenic Diet | — | inferred |
| `neurology_epilepsy_seizure_cf` | Neurology: Epilepsy Seizure ILAE 2017 Focal Generalized — Levetiracetam Valproate Lamotrigine Lacosamide; Status Epilepticus Lorazepam Fosphenytoin; VNS RNS; SUDEP Ketogenic; Perampanel Brivaracetam Oxcarbazepine | — | inferred |
| `neurology_epilepsy_seizures_cf` | Neurology: Epilepsy and Seizures — Focal Generalized; EEG MRI; First Seizure AED Decision; Levetiracetam Valproate Lamotrigine Lacosamide; Status Epilepticus Lorazepam Diazepam; Drug-Resistant VNS Surgery; Pregnancy Folate; SUDEP | — | inferred |
| `neurology_epilepsy_status_cf` | Neurology: Epilepsy ILAE 2017 Focal Generalized EEG — Levetiracetam Lamotrigine Valproate Cenobamate Lacosamide; Status Epilepticus Lorazepam Fosphenytoin Propofol SRSE; Surgery SEEG VNS RNS DBS SANTE Ketogenic Women AED | — | inferred |
| `neurology_focal_epilepsy_cf` | Neurology: Focal Epilepsy Seizures EEG MRI — Levetiracetam Lacosamide Oxcarbazepine; Brivaracetam Perampanel; Drug-Resistant Surgery RNS DBS | — | inferred |
| `neurology_ftd_cf` | Neurology: Frontotemporal Dementia FTD bvFTD PNFA — GRN MAPT C9orf72; Tofersen nfvPPA; FTLD-TDP FTLD-Tau Pick Bodies; Levodopa PSP CBS; Riluzole ALS Overlap; Behavioral Disinhibition | — | inferred |
| `neurology_gbs_management_cf` | Neurology: Guillain-Barre Syndrome GBS AIDP AMAN MFS — IVIG Plasmapheresis Albumin Bulbar Respiratory ICU; EGRIS Erasmus GBS Outcome Score CSF Antiganglioside; Brighton Criteria NCS EMG Anti-GQ1b Anti-GM1 | — | inferred |
| `neurology_guillain_barre_cf` | Neurology: Guillain-Barre GBS AIDP — Ascending Weakness Areflexia; CSF Albuminocytologic Dissociation; NCS EMG Demyelinating; IVIG Plasmapheresis; Autonomic ICU Monitoring; Miller Fisher MFS Anti-GQ1b; Campylobacter Trigger; FVC 20-30-50 Intubation | — | inferred |
| `neurology_headache_cluster_tension_cf` | Neurology: Cluster and Tension-Type Headache — Cluster CPAP 100 pct O2 Sumatriptan Verapamil; Episodic Chronic Cluster 15 Min to 3H; Horner Syndrome Autonomic; Tension-Type NSAID Amitriptyline; Biofeedback; Trigeminal Autonomic Cephalalgias TAC | — | inferred |
| `neurology_headache_secondary_cf` | Neurology: Secondary Headache — Red Flags, Thunderclap, and Workup Algorithm | — | inferred |
| `neurology_huntington_disease_cf` | Neurology: Huntington Disease Comprehensive Management — CAG Repeats Motor Cognitive Psychiatric Triad; Tetrabenazine Deutetrabenazine Valbenazine; UHDRS PREDICT-HD PRE-HD Biomarkers | — | inferred |
| `neurology_migraine_cf` | Neurology: Migraine CGRP Erenumab Rimegepant — Fremanezumab Galcanezumab Eptinezumab; Sumatriptan Lasmiditan; Topiramate Amitriptyline Propranolol | — | inferred |
| `neurology_migraine_management_cf` | Neurology: Migraine Acute Preventive CGRP Pathway — Triptans Sumatriptan Ubrogepant ACHIEVE Lasmiditan; Erenumab ARISE Fremanezumab FOCUS Galcanezumab EVOLVE; Atogepant ADVANCE MOH Chronic Migraine Valproate Topiramate | — | inferred |
| `neurology_movement_disorders_cf` | Neurology: Movement Disorders — Parkinson Disease Medication Optimization, DBS Criteria, and Atypical Parkinsonism | — | inferred |
| `neurology_ms_management_cf` | Neurology: Multiple Sclerosis Management — EDSS Relapse DMT High-Efficacy; Natalizumab Ocrelizumab Ofatumumab Cladribine; JCV MRI PIRA Progression | — | inferred |
| `neurology_ms_progressive_cf` | Neurology: Progressive Multiple Sclerosis — Ocrelizumab ORATORIO, Siponimod EXPAND, Ofatumumab, BTK Inhibitors in Clinical Trials, and Disability Progression Monitoring | — | inferred |
| `neurology_multiple_sclerosis_cf` | Neurology: Multiple Sclerosis MS RRMS PPMS McDonald 2017 — Ocrelizumab OPERA ORATORIO; Natalizumab AFFIRM JC PML; Ofatumumab Alemtuzumab Cladribine Siponimod SPMS; Dimethyl Fumarate Tecfidera; High-Efficacy First-Line | — | inferred |
| `neurology_multiple_sclerosis_detail_cf` | Neurology: Multiple Sclerosis RRMS PPMS SPMS — Ocrelizumab Natalizumab Fingolimod; McDonald Criteria MRI; JC Virus PML Risk; Relapse Methylprednisolone; EDSS Disability | — | inferred |
| `neurology_multiple_sclerosis_dmt_cf` | Neurology: Multiple Sclerosis DMT Selection — High vs. Moderate Efficacy Strategy, JC Virus Monitoring, and Pregnancy Planning | — | inferred |
| `neurology_myasthenia_gravis_cf` | Neurology: Myasthenia Gravis MG AChR MuSK — Pyridostigmine; Eculizumab Ravulizumab; Efgartigimod FcRn; Thymectomy MGTX; Prednisone Azathioprine MG Crisis | — | inferred |
| `neurology_neurofibromatosis_cf` | Neurology: Neurofibromatosis NF-1 (Chromosome 17 Neurofibromin, Cafe-au-Lait, Lisch Nodules, Plexiform Neurofibromas, Optic Glioma, Selumetinib SPRINT) and NF-2 (Chromosome 22 Merlin, Bilateral Vestibular Schwannomas, Bevacizumab) | — | inferred |
| `neurology_neuromyelitis_optica_cf` | Neurology: Neuromyelitis Optica Spectrum Disorder (NMOSD) — AQP4/MOG Antibodies, Attack Treatment, and Long-Term Prevention | — | inferred |
| `neurology_neuropathy_cidp_cf` | Neurology: CIDP — Diagnosis (EFNS Criteria), IVIG, SCIg, Rituximab, and Differentiation from POEMS/MMN/Anti-MAG Neuropathy | — | inferred |
| `neurology_nmosd_cf` | Neurology: Neuromyelitis Optica NMOSD AQP4 MOG — Inebilizumab Uplizna; Eculizumab Soliris; Satralizumab Enspryng; Ublituximab; Optic Neuritis; Transverse Myelitis LETM; Plasmapheresis; Prednisone | — | inferred |
| `neurology_parkinson_advanced_therapy_cf` | Neurology: Advanced Parkinson Disease Therapy — Deep Brain Stimulation (STN vs. GPi EARLYSTIM/STARTSTIM), Motor Fluctuations and Dyskinesia Management (Amantadine IR/ER), LCIG Duopa, Subcutaneous Apomorphine, and Focused Ultrasound Thalamotomy | — | inferred |
| `neurology_parkinson_cf` | Neurology: Parkinson Disease Pharmacotherapy — Levodopa Carbidopa; Pramipexole Ropinirole Dopamine Agonist; MAO-B Rasagiline Selegiline; COMT Entacapone; Wearing Off Fluctuations; Dyskinesia Amantadine; DBS Subthalamic; Alpha-Synuclein Braak Staging | — | inferred |
| `neurology_parkinson_detail_cf` | Neurology: Parkinson Disease Bradykinesia Tremor Rigidity — Levodopa Carbidopa; MAO-B Inhibitors; DBS Deep Brain Stimulation; Alpha-Synuclein; Dopamine Agonist Dyskinesia | — | inferred |
| `neurology_parkinson_disease_advanced_cf` | Neurology: Advanced Parkinson Disease — Motor Complications, Amantadine, Levodopa-Carbidopa Intestinal Gel, Focused Ultrasound, and Palliative Care | — | inferred |
| `neurology_parkinson_disease_cf` | Neurology: Parkinson Disease PD Levodopa Carbidopa UPDRS — Rasagiline MAO-B; Dopamine Agonist Pramipexole Ropinirole; DBS Deep Brain Stimulation; COMT Entacapone; Amantadine Dyskinesia; Apomorphine; Focused Ultrasound | — | inferred |
| `neurology_parkinsons_disease_cf` | Neurology: Parkinson Disease Management — Levodopa Carbidopa DBS Dopamine; Wearing Off Dyskinesia MAO-B COMT; Apomorphine Pramipexole Ropinirole Falls | — | inferred |
| `neurology_parkinsons_management_cf` | Neurology: Parkinson Disease Management — UPDRS Motor Tremor Rigidity; Levodopa Dopamine Agonist DBS; Freezing Dyskinesia Non-Motor | — | inferred |
| `neurology_peripheral_neuropathy_cf` | Neurology: Peripheral Neuropathy Polyneuropathy — EMG Nerve Conduction; Diabetic Length-Dependent; CMT CIDP Small Fiber; Gabapentin Duloxetine; Skin Punch Biopsy | — | inferred |
| `neurology_sma_management_cf` | Neurology: Spinal Muscular Atrophy SMA Management — Nusinersen ENDEAR Risdiplam Onasemnogene; SMN1 SMN2 Copy Number NURTURE FIREFISH; Respiratory Nutrition Scoliosis Type1234 | — | inferred |
| `neurology_spinal_cord_injury_cf` | Neurology/Rehabilitation: Spinal Cord Injury — ASIA Impairment Scale; Methylprednisolone; Autonomic Dysreflexia; Neurogenic Bladder Bowel; Pressure Ulcers; Spasticity Baclofen; Heterotopic Ossification; Respiratory Ventilator | — | inferred |
| `neurology_status_epilepticus_cf` | Neurology: Status Epilepticus Management | — | inferred |
| `neurology_stroke_cf` | Neurology: Ischemic Stroke TIA Cerebrovascular — tPA Alteplase Tenecteplase; Thrombectomy EVT; NIHSS ASPECTS; Dual Antiplatelet DAPT; AF Anticoag; ASCVD Risk Factors; TOAST Etiologic Classification | — | inferred |
| `neurology_stroke_secondary_prevention_cf` | Neurology: Stroke Secondary Prevention — DAPT 21d POINT/CHANCE-2; Etiology Antithrombotic; CEA vs CAS NASCET; PFO Closure CLOSE/REDUCE/RESPECT; ESUS Cardiac Monitor; BP Under 130/80; LDL Under 70 Statin | — | inferred |
| `neurology_traumatic_brain_injury_cf` | Neurology: Traumatic Brain Injury TBI — GCS Mild Moderate Severe; CT Hemorrhage Contusion; ICP Monitoring; Mannitol Hypertonic Saline; Craniectomy; Diffuse Axonal DAI; Post-Concussion; Rehabilitation; Paroxysmal Sympathetic Storm | — | inferred |
| `neurology_visit_cf` | Neurology Follow-up Visit | — | inferred |
| `neurology_wernicke_korsakoff_cf` | Neurology: Wernicke-Korsakoff Syndrome — Thiamine B1 Deficiency; Encephalopathy Ophthalmoplegia Ataxia Triad; Alcohol Malnutrition Gastric Bypass Hyperemesis; IV Thiamine Before Glucose; Mammillary Bodies MRI; Confabulation Anterograde Amnesia | — | inferred |
| `neuromuscular_disease_cf` | Neuromuscular Disease Clinic | — | inferred |
| `neuro_oncology_cf` | Neuro-Oncology (default) | Neuro-oncology evaluations and treatment visits for primary brain tumors, including WHO classification, IDH/MGMT status, and treatment management. | measured |
| `neuropsych_testing_cf` | Neuropsych Testing (default) | Neuropsychological testing evaluations + feedback sessions. GET /api/neuropsych-testing/evaluations?practiceId=&patientId= (itemsKey=evaluations). ... | measured |
| `neurosurgery_cf` | Neurosurgery (default) | Neurosurgery: neurosurgery_consults pre-op evaluation (referral source, urgency STAT/URGENT/ROUTINE/ELECTIVE; symptoms: headache+location+severity+... | measured |
| `neurosurgery_craniotomy_cf` | Neurosurgery: Craniotomy / Intracranial Tumor | — | inferred |
| `neurosurgery_spine_degenerative_cf` | Neurosurgery: Spine Surgery — Degenerative and Traumatic | — | inferred |
| `neurosurgery_vascular_cf` | Neurosurgery: Cerebrovascular — Aneurysm, AVM, Carotid | — | inferred |
| `newborn_exam_cf` | Newborn Examination (Nursery) | — | inferred |
| `newborn_hyperbilirubinemia_cf` | Newborn Hyperbilirubinemia / Neonatal Jaundice Management | — | inferred |
| `new_patient_consult_cf` | New Patient / Consultation Note | — | inferred |
| `new_patient_visit_cf` | New Patient Comprehensive Evaluation | — | inferred |
| `nicu_admission_cf` | NICU: Neonatal Admission Assessment | — | inferred |
| `nicu_congenital_heart_disease_cf` | Neonatology / Cardiology: Congenital Heart Disease Newborn Evaluation | — | inferred |
| `nicu_hypoxic_ischemic_encephalopathy_cf` | Neonatology: Hypoxic-Ischemic Encephalopathy (HIE) and Cooling Protocol | — | inferred |
| `nicu_neonatal_jaundice_cf` | Neonatology: Neonatal Jaundice and Hyperbilirubinemia Management | — | inferred |
| `nicu_premature_infant_cf` | Neonatology: Premature Infant Daily Progress Note | — | inferred |
| `nicu_rds_surfactant_cf` | NICU: Respiratory Distress Syndrome / Surfactant Therapy | — | inferred |
| `nicu_sepsis_evaluation_cf` | Neonatology: Neonatal Sepsis Evaluation and Management | — | inferred |
| `no_show_management_cf` | No-Show Management | — | inferred |
| `note_macros_cf` | Note Macros | — | inferred |
| `note_templates_cf` | Note Templates | — | inferred |
| `notifications_center_cf` | Notifications (default) | Notifications CF (ECW parity migration). Practice-scoped register over /api/notifications (zero-deploy). Sort, per-column filters, CSV. | measured |
| `notifications_cf` | Notifications | — | inferred |
| `nuclear_medicine_bone_scan_cf` | Nuclear Medicine: Bone Scan Interpretation | — | inferred |
| `nuclear_medicine_cardiac_imaging_cf` | Nuclear Medicine: Cardiac Imaging — MPI SPECT vs. PET, Myocardial Viability, and Appropriate Use Criteria | — | inferred |
| `nuclear_medicine_pet_cf` | Nuclear Medicine: PET-CT Interpretation Report | — | inferred |
| `nuclear_medicine_thyroid_scan_cf` | Nuclear Medicine: Thyroid Scintigraphy and RAI Therapy | — | inferred |
| `nurse_triage_cf` | Nurse Triage / Telephone Assessment | — | inferred |
| `nursing_assessment_cf` | Nursing Assessment / RN Visit Note | — | inferred |
| `nutrition_assessment_cf` | Medical Nutrition Therapy Assessment | Nutrition and dietary management: MNA/SGA/MUST assessments, BMI/ideal body weight, caloric and protein needs calculations, dietary restrictions and... | measured |
| `nutrition_counseling_cf` | Medical Nutrition Therapy / Dietary Counseling | — | inferred |
| `nutrition_mnt_consultation_cf` | Nutrition: Medical Nutrition Therapy Consultation — Diet Assessment Macros; Disease-Specific Intervention Diabetes Renal Cardiac; Goals Barriers | — | inferred |
| `obesity_management_cf` | Obesity / Weight Management Visit | — | inferred |
| `obesity_medicine_cf` | Obesity Medicine: BMI Adiposity — Semaglutide Tirzepatide GLP-1; Waist Circumference Adipokines; Bariatric Surgery RYGB; Metabolic Complication; Phentermine | — | inferred |
| `ob_gyn_board_cf` | OB/GYN Board (default) | OB/GYN launch board. Reads the live form repository and lists the 5 OB/GYN forms. Pick a different specialty from the dropdown, narrow with the chi... | measured |
| `obgyn_gestational_diabetes_cf` | OB/GYN: Gestational Diabetes Mellitus GDM — Glucose Challenge 1-Hour; 3-Hour GTT Diagnostic; Diet Carbohydrate Counting; Insulin Metformin Glyburide; Fetal Macrosomia; Neonatal Hypoglycemia; C-Section Risk; Postpartum T2DM Risk | — | inferred |
| `obgyn_postpartum_hemorrhage_cf` | OB/GYN: Postpartum Hemorrhage PPH — Uterine Atony Oxytocin; Methylergonovine Carboprost; Bakri Balloon Tamponade; B-Lynch Suture; Uterine Artery Embolization; Hysterectomy; Placenta Previa Accreta Percreta; Tranexamic Acid; Massive Transfusion | — | inferred |
| `obgyn_preeclampsia_eclampsia_cf` | OB/GYN: Preeclampsia and Eclampsia — BP 140/90; Proteinuria; Severe Features; Magnesium Sulfate; Hydralazine Labetalol; HELLP Syndrome; Steroids Fetal Lung; Delivery 37 Weeks; Antepartum Fetal Surveillance; Chronic HTN | — | inferred |
| `obstetrics_board_cf` | Obstetrics Board (default) | Obstetrics launch board. Reads the live form repository and lists the 7 Obstetrics forms. Pick a different specialty from the dropdown, narrow with... | measured |
| `obstetrics_cf` | Obstetrics / Prenatal (default) | Obstetrics / prenatal care: G/P history, current pregnancy timeline, risk factors, prenatal visits (vitals/fundal height/FHT/urine), antepartum tes... | measured |
| `obstetrics_contraception_cf` | OB-GYN: Contraception — Pearl Index Failure Rate; IUD Mirena Kyleena Paragard; Nexplanon Implant; Depo-Provera DMPA; COC Combined Oral; Progestin-Only Mini-Pill; Emergency Contraception Plan B ella; Barrier; LARC; VTE Risk Estrogen | — | inferred |
| `obstetrics_gdm_management_cf` | Obstetrics: Gestational Diabetes Management — GCT OGTT Insulin Glyburide Fasting; Fetal Macrosomia HbA1c Postpartum; T2DM Prevention Breastfeeding | — | inferred |
| `obstetrics_gestational_diabetes_cf` | Obstetrics: Gestational Diabetes GDM Hyperglycemia — OGTT 50g 100g Screening Diagnosis; Metformin Glyburide Insulin HAPO Trial; Macrosomia Neonatal Hypoglycemia ACOG ADA | — | inferred |
| `obstetrics_high_risk_pregnancy_cf` | Obstetrics: High-Risk Pregnancy Management — Preeclampsia GDM Preterm IUGR; Cerclage Antenatal Corticosteroids; Maternal Fetal Medicine NST BPP | — | inferred |
| `obstetrics_preeclampsia_cf` | Obstetrics: Preeclampsia and Hypertensive Disorders — Magnesium Labetalol Nifedipine HELLP; sFlt-1 PlGF Aspirin 81mg Prevention; Eclampsia Superimposed Chronic HTN | — | inferred |
| `obstetrics_prenatal_visit_cf` | Obstetrics: Routine Prenatal Visit — Fundal Height Fetal Heart Tones Edema; Weight Gain Blood Pressure Lab Review; Fetal Movement Concerns | — | inferred |
| `obstetrics_preterm_birth_cf` | Obstetrics: Preterm Birth Prevention Management — Progesterone 17-OHP Cerclage Pessary; Betamethasone Tocolysis Magnesium FGR; Cervical Length PPROM Antenatal Corticosteroids | — | inferred |
| `obstetrics_preterm_labor_pprom_cf` | Obstetrics: Preterm Labor PPROM Cervical Incompetence — Tocolysis Nifedipine Indomethacin; Betamethasone Surfactant; Cerclage Progesterone; Group B Strep Prophylaxis; Magnesium Neuroprotection | — | inferred |
| `obstetric_triage_cf` | Obstetric Triage Assessment | — | inferred |
| `occ_health_dot_physical_cf` | Occupational Health: DOT Physical Examination — Federal Motor Carrier Safety; Vision Hearing BP Cardiovascular Neurological; CMV Medical Certificate | — | inferred |
| `occupational_health_cf` | Occupational Health / Workers Compensation Visit | — | inferred |
| `occupational_med_cf` | Occupational Medicine (default) | Occupational medicine evaluations and follow-up visits for work-related injuries, illness, pre-employment, and disability assessments. | measured |
| `occupational_medicine_board_cf` | Occupational Medicine Board (default) | Occupational Medicine launch board. Reads the live form repository and lists the 8 Occupational Medicine forms. Pick a different specialty from the... | measured |
| `occupational_medicine_cf` | Occupational Medicine Evaluation | — | inferred |
| `occupational_medicine_work_injury_cf` | Occupational Medicine: Work Injury Evaluation — Mechanism of Injury MMI Restrictions; FCE Return to Work Impairment; OSHA Recordable WC Documentation | — | inferred |
| `occupational_medicine_workplace_injury_cf` | Occupational Medicine: Workplace Injury — WC Evaluation and Return-to-Work | — | inferred |
| `occupational_medicine_work_related_injury_cf` | Occupational Medicine: Work-Related Injury — OSHA Recordability, Functional Capacity, MMI, and Return-to-Work | — | inferred |
| `occupational_therapy_cf` | Occupational Therapy (default) | Occupational therapy evaluations and treatment sessions covering ADL assessment, UE functional status, cognitive/visual rehab, and splinting. | measured |
| `occupational_therapy_eval_cf` | Occupational Therapy Evaluation | — | inferred |
| `office_visits_cf` | Today's Office Visits | — | inferred |
| `oncology_acute_leukemia_cf` | Oncology: Acute Leukemia — AML FLT3 Midostaurin IDH1 Enasidenib IDH2 Olutasidenib; APL ATRA Arsenic; ALL Blinatumomab Inotuzumab CAR-T; 7+3 Induction; Venetoclax Aza Older AML; Flow Cytometry Karyotype; Transplant Allo-SCT | — | inferred |
| `oncology_adrenocortical_carcinoma_cf` | Oncology: Adrenocortical Carcinoma (ACC) — Weiss Criteria for Malignancy, Functional vs. Non-Functional ACC, Staging (ENSAT), Mitotane Monotherapy and EDP-M (FIRM-ACT Trial), and Adjuvant Mitotane Controversy (ADIUVO Trial) | — | inferred |
| `oncology_aml_management_cf` | Oncology: Acute Myeloid Leukemia AML Classification — FLT3 IDH1 IDH2 NPM1 TP53 Midostaurin RATIFY; Venetoclax VIALE-A Azacitidine Enasidenib Quizartinib; 7+3 HiDAC CPX-351 Gilteritinib Allogeneic HSCT | — | inferred |
| `oncology_bladder_cancer_advanced_cf` | Oncology: Advanced Bladder Cancer — MIBC Neoadjuvant Chemotherapy, Erdafitinib (FGFR), Enfortumab Vedotin, Pembrolizumab Maintenance, and TURBT-BCG Protocol | — | inferred |
| `oncology_bladder_cancer_cf` | Oncology: Bladder Cancer MIBC NMIBC BCG — Gemcitabine Cisplatin DDMVAC; Nivolumab; Enfortumab Vedotin EV-302; Erdafitinib FGFR3; Pembrolizumab KEYNOTE-052 | — | inferred |
| `oncology_bladder_cancer_urothelial_cf` | Oncology: Bladder Cancer Urothelial MIBC NMIBC BCG — EV-302 Enfortumab Vedotin Pembrolizumab KEYNOTE-045/052; Erdafitinib FGFR3 THOR Sacituzumab Govitecan; Avelumab JAVELIN Nivolumab CheckMate274 Neoadjuvant MVAC | — | inferred |
| `oncology_bladder_muscle_invasive_cf` | Oncology: Muscle-Invasive Bladder Cancer (MIBC) — Neoadjuvant Cisplatin-Based Chemotherapy (MVAC/Gemcis), Radical Cystectomy vs. Bladder-Sparing Trimodality Therapy, and Nivolumab Adjuvant CheckMate 274 | — | inferred |
| `oncology_board_cf` | Oncology Board (default) | Oncology launch board. Reads the live form repository and lists the 74 Oncology forms. Pick a different specialty from the dropdown, narrow with th... | measured |
| `oncology_breast_cancer_cf` | Oncology: Breast Cancer — ER PR HER2 Stage; AC-T Trastuzumab; Hormone Therapy Letrozole; CDK4/6 Palbociclib Pembrolizumab | — | inferred |
| `oncology_breast_cancer_hr_tnbc_cf` | Oncology: Breast Cancer HR+ HER2- TNBC CDK4/6 — Palbociclib PALOMA Ribociclib MONALEESA Abemaciclib; Elacestrant EMERALD Alpelisib SOLAR-1 ESR1 PIK3CA; Sacituzumab ASCENT TNBC Pembrolizumab KEYNOTE-522 OlaparibOlympiA | — | inferred |
| `oncology_breast_cancer_survivorship_cf` | Oncology: Breast Cancer Survivorship — Tamoxifen Aromatase Inhibitor Bone Health; Surveillance Mammography Recurrence; Lymphedema Fatigue Fertility | — | inferred |
| `oncology_breast_cancer_systemic_cf` | Oncology: Breast Cancer Systemic Therapy HER2 HR — Trastuzumab T-DM1 KATHERINE T-DXd DESTINY-Breast; Abemaciclib CDK4/6 MONARCH Palbociclib PALOMA; TNBC Pembrolizumab KEYNOTE-522 Sacituzumab ASCENT | — | inferred |
| `oncology_breast_her2_cf` | Oncology: HER2-Positive Breast Cancer — HER2 Testing, Pertuzumab/Trastuzumab, T-DM1, and T-DXd | — | inferred |
| `oncology_cervical_cancer_cf` | Oncology: Cervical Cancer FIGO 2018 HPV p16 — Pembrolizumab KEYNOTE-826; Bevacizumab GOG240; Cisplatin Chemoradiation Brachytherapy | — | inferred |
| `oncology_cervical_cancer_depth_cf` | Oncology: Cervical Cancer — FIGO 2018 Staging, Chemoradiation, Pembrolizumab (KEYNOTE-826), Bevacizumab, and HPV Vaccination Schedules | — | inferred |
| `oncology_cervical_cancer_screening_cf` | Oncology: Cervical Cancer Screening — Pap Age 21; Cotesting 30-65 Pap+HPV Q5Y; Hrono-Typing HPV 16/18 Direct Colposcopy; LEEP Cone CIN3; FIGO Staging; Cisplatin Chemoradiation; Bevacizumab; Tisotumab Vedotin; PD-L1 Pembrolizumab | — | inferred |
| `oncology_cervical_cancer_staging_cf` | Oncology: Cervical Cancer — FIGO Staging, HPV Pathogenesis, and Treatment by Stage | — | inferred |
| `oncology_cf` | Oncology (default) | General oncology clinic assessments: cancer type/subtype/ICD-10; full TNM staging (T/N/M/AJCC) + staging basis; biomarkers (ER/PR/HER2 status, grad... | measured |
| `oncology_chemo_cf` | Oncology Chemotherapy Treatment Visit | — | inferred |
| `oncology_cholangiocarcinoma_cf` | Oncology: Cholangiocarcinoma Biliary Tract Cancer — CA 19-9 CEA; Intrahepatic Extrahepatic Perihilar Bismuth; IDH1 FGFR2 Ivosidenib Pemigatinib; Gemcitabine Cisplatin; Durvalumab; ERCP Stenting; Resection Margin; PSC Risk; Klatskin Tumor | — | inferred |
| `oncology_cll_cf` | Oncology: CLL Chronic Lymphocytic Leukemia — Rai Binet Stage; Watch Wait Asymptomatic; BTK Ibrutinib Acalabrutinib Zanubrutinib; BCL2 Venetoclax; CD20 Obinutuzumab; Del17p TP53 High-Risk; Richter Transformation; CAR-T Lisocabtagene; FISH 13q | — | inferred |
| `oncology_colorectal_cancer_cf` | Oncology: Colorectal Cancer CRC KRAS NRAS BRAF — FOLFOX FOLFIRI Bevacizumab; Cetuximab Encorafenib BEACON; Pembrolizumab MSI-H Hepatic Resection | — | inferred |
| `oncology_colorectal_cancer_screening_cf` | Oncology: Colorectal Cancer Screening — Average-Risk Age 45; Colonoscopy 10Y Gold Standard; FIT Annual; Stool DNA Cologuard 1-3Y; CT Colonography 5Y; Lynch Syndrome MSH2 MLH1; FAP APC; Surveillance After Adenoma; CEA Recurrence Monitoring | — | inferred |
| `oncology_colorectal_cancer_survivorship_cf` | Oncology: Colorectal Cancer Survivorship — CEA Surveillance Colonoscopy CT Chest; KRAS BRAF MSI-H Adjuvant FOLFOX; Oxaliplatin Neuropathy Lynch Syndrome | — | inferred |
| `oncology_colorectal_cancer_treatment_cf` | Oncology: Colorectal Cancer Treatment — KRAS NRAS BRAF Molecular; FOLFOX; FOLFIRI; Bevacizumab VEGF; Cetuximab Panitumumab EGFR Wild-Type; MSI-H Pembrolizumab Immunotherapy; Rectal Chemoradiation; Hepatic Metastases Resection; CEA Surveillance | — | inferred |
| `oncology_endometrial_cancer_advanced_cf` | Oncology: Advanced Endometrial Cancer — KEYNOTE-158 Pembrolizumab, Dostarlimab RUBY Trial, Lenvatinib Combinations, and FIGO 2023 Staging | — | inferred |
| `oncology_endometrial_cancer_cf` | Oncology: Endometrial Cancer Uterine FIGO Staging — Dostarlimab RUBY; Pembrolizumab GARNET; Lenvatinib+Pembrolizumab Study 309; MMRd MSS; Carboplatin-Paclitaxel; ER PR; POLE Ultramutated | — | inferred |
| `oncology_esophageal_cancer_cf` | Oncology: Esophageal Cancer — Squamous Adenocarcinoma GEJ; Nivolumab Pembrolizumab PD-L1 CPS; CROSS Carboplatin Paclitaxel Radiation; Esophagectomy Ivor Lewis; HER2 Trastuzumab; FOLFOX Cisplatin 5FU; Staging EUS PET; Barrett Dysplasia EMR | — | inferred |
| `oncology_gastric_cancer_cf` | Oncology: Gastric Cancer GEJ HER2 PD-L1 CPS — FLOT Perioperative; Trastuzumab ToGA; Nivolumab CheckMate-649; Ramucirumab Pembrolizumab | — | inferred |
| `oncology_gastric_gej_adenocarcinoma_cf` | Oncology: Gastric GEJ Adenocarcinoma HER2 EBV MSI-H — Nivolumab CheckMate 649 Pembrolizumab KEYNOTE-811 HER2+; Trastuzumab ToGA FLOT Periop CROSS Chemoradiation; Ramucirumab RAINBOW Trastuzumab Deruxtecan DESTINY-Gastric | — | inferred |
| `oncology_hcc_cf` | Oncology: HCC Hepatocellular Carcinoma BCLC LI-RADS AFP — Atezolizumab Bevacizumab IMbrave150 OS HR 0.66; Sorafenib SHARP; Lenvatinib REFLECT; TACE TARE Y90; Milan Criteria Transplant; RFA Ablation; Tremelimumab | — | inferred |
| `oncology_hcc_management_cf` | Oncology: Hepatocellular Carcinoma HCC BCLC Staging — Atezolizumab Bevacizumab IMbrave150 Sorafenib SHARP; Tremelimumab Durvalumab HIMALAYA Lenvatinib REFLECT; TACE TARE Y-90 Milan Transplant RFA Ablation AFP | — | inferred |
| `oncology_head_neck_cancer_cf` | Oncology: Head Neck Cancer HNSCC HPV Oropharyngeal — Cisplatin Chemoradiation; Cetuximab EXTREME; Pembrolizumab KEYNOTE-048; Nivolumab CheckMate 141; TORS; p16 HPV; Larynx Preservation; TPExtreme | — | inferred |
| `oncology_head_neck_cf` | Oncology: Head and Neck Cancer — Multidisciplinary Assessment | — | inferred |
| `oncology_head_neck_survivorship_cf` | Oncology: Head and Neck Cancer Survivorship — HPV Oropharyngeal TORS Radiation Xerostomia; Cisplatin Cetuximab Pembrolizumab; Trismus Swallowing PEG Dysphagia | — | inferred |
| `oncology_hepatocellular_carcinoma_cf` | Oncology: Hepatocellular Carcinoma HCC — BCLC Staging; Cirrhosis Hepatitis B C; Sorafenib Lenvatinib; Atezolizumab Bevacizumab; TACE TARE Y90; Liver Transplant Milan Criteria; AFP Surveillance Ultrasound; Resection Ablation; Cabozantinib Ramucirumab | — | inferred |
| `oncology_hnscc_cf` | Oncology: Head Neck Squamous Cell Carcinoma HNSCC HPV — Pembrolizumab KEYNOTE-048; Cetuximab Cisplatin; Nivolumab CheckMate 141; Definitive CRT; Salvage Surgery | — | inferred |
| `oncology_immunotherapy_toxicity_cf` | Oncology: Immunotherapy Toxicity — irAE Classification, Steroid Protocols, and Specific Organ Toxicity Management | — | inferred |
| `oncology_lung_cancer_cf` | Oncology: Lung Cancer — NSCLC SCLC Stage; EGFR ALK KRAS PD-L1; Osimertinib Pembrolizumab; SBRT Chemoradiation | — | inferred |
| `oncology_lung_cancer_nsclc_cf` | Oncology: Non-Small Cell Lung Cancer NSCLC — EGFR ALK ROS1 KRAS MET; Osimertinib Alectinib; Pembrolizumab PD-L1; Carboplatin Pemetrexed; Lobectomy VATS; Stereotactic SBRT; Bevacizumab VEGF; Stage IA-IIIB; Liquid Biopsy ctDNA | — | inferred |
| `oncology_lung_cancer_small_cell_cf` | Oncology: Small Cell Lung Cancer — Limited vs. Extensive Stage, Chemo-Immunotherapy, and PCI Decision | — | inferred |
| `oncology_lymphoma_cf` | Oncology: Lymphoma — Hodgkin ABVD Nivolumab; DLBCL R-CHOP Polatuzumab; Follicular Obinutuzumab Lenalidomide; Mantle Cell BTK Acalabrutinib; CAR-T Axicabtagene; Bispecific Glofitamab; PET CT Deauville; Ann Arbor Staging | — | inferred |
| `oncology_lymphoma_diffuse_large_bcell_cf` | Oncology: Diffuse Large B-Cell Lymphoma — Staging, R-CHOP, and CAR-T Eligibility | — | inferred |
| `oncology_lymphoma_hodgkin_cf` | Oncology: Hodgkin Lymphoma — PET-Adapted Therapy, ABVD vs. BV-AVD, Immunotherapy Relapse, and Late Effects Monitoring | — | inferred |
| `oncology_mcrpc_management_cf` | Oncology: Prostate Cancer mCRPC Castration-Resistant — Enzalutamide PREVAIL Abiraterone COU-AA-302; Olaparib PROfound BRCA Lu-177-PSMA VISION; Cabazitaxel Sipuleucel-T IMPACT Docetaxel | — | inferred |
| `oncology_melanoma_cf` | Oncology: Melanoma BRAF V600E/K Cutaneous Uveal — Dabrafenib+Trametinib COMBI-d/v; Encorafenib+Binimetinib COLUMBUS; Pembrolizumab KEYNOTE-006; Nivo+Ipi CheckMate 067; Relatlimab RELATIVITY-047; Tebentafusp IMCgp100 Uveal | — | inferred |
| `oncology_merkel_cell_carcinoma_cf` | Oncology: Merkel Cell Carcinoma — Aggressive Neuroendocrine Skin Cancer, Merkel Cell Polyomavirus MCPyV 80%, Avelumab/Pembrolizumab First-Line Metastatic, Sentinel Lymph Node Biopsy Standard, Radiation Adjuvant, and Immunosuppression Risk Factor | — | inferred |
| `oncology_multiple_myeloma_cf` | Oncology: Multiple Myeloma IMWG RISS CRAB Plasma Cell — VRd SWOG S0777; DRd MAIA Daratumumab; ASCT Autologous; Carfilzomib Pomalidomide Selinexor; ide-cel cil-cel CAR-T; Teclistamab Bispecific BCMA; Maintenance Lenalidomide | — | inferred |
| `oncology_myeloma_novel_cf` | Oncology: Multiple Myeloma — IMWG Criteria, Daratumumab Combinations, CAR-T Therapy (Cilta-cel), and Maintenance Strategies | — | inferred |
| `oncology_neuroendocrine_tumor_cf` | Oncology: Neuroendocrine Tumor NET — Ki-67 Grade 1 Under 3pct; Somatostatin Receptor Octreotide LAR; Everolimus mTOR; Sunitinib PDAC NET; PRRT Lutetium-177 Dotatate; Chromogranin A; 68Ga DOTATATE PET; Carcinoid Syndrome Lanreotide | — | inferred |
| `oncology_neuroendocrine_tumors_cf` | Oncology: Neuroendocrine Tumors NETs Carcinoid — Chromogranin A 24h 5-HIAA; Somatostatin Receptor Octreotide Lanreotide; Everolimus Sunitinib; PRRT Lutetium-177; Carcinoid Syndrome Flush Diarrhea; Ki-67 Grade; Pancreatic pNET | — | inferred |
| `oncology_nsclc_survivorship_cf` | Oncology: Lung Cancer NSCLC Survivorship — EGFR ALK ROS1 KRAS G12C Pembrolizumab; CT Surveillance Osimertinib Lorlatinib; Smoking LDCT Immunotherapy | — | inferred |
| `oncology_nsclc_targeted_cf` | Oncology: NSCLC Targeted Therapy Biomarker Driver Mutation — EGFR Osimertinib FLAURA; ALK Lorlatinib CROWN; KRAS G12C Sotorasib Lumakras; RET Selpercatinib; TMB-H PD-L1 Pembro KEYNOTE; Chemo-IO CheckMate 9LA | — | inferred |
| `oncology_ovarian_cancer_cf` | Oncology: Ovarian Cancer BRCA PARP Olaparib — Carboplatin Paclitaxel; Bevacizumab ICON7; Niraparib PRIMA; Debulking; Platinum Resistance Relapse | — | inferred |
| `oncology_ovarian_cancer_survivorship_cf` | Oncology: Ovarian Cancer Survivorship — CA-125 BRCA PARP Inhibitor Olaparib; Niraparib Bevacizumab Platinum Relapse; HRD BRCA1 BRCA2 Maintenance Therapy | — | inferred |
| `oncology_pancreatic_adenocarcinoma_cf` | Oncology: Pancreatic Adenocarcinoma PDAC Exocrine — FOLFIRINOX Nab-Paclitaxel Gemcitabine POLO Olaparib; BRCA1 BRCA2 KRAS NTRK MSI-H Adjuvant Whipple; Neoadjuvant Borderline NAPOLI NALIRIFOX CA 19-9 | — | inferred |
| `oncology_pancreatic_cancer_cf` | Oncology: Pancreatic Ductal Adenocarcinoma PDAC KRAS — FOLFIRINOX; Gemcitabine+Nab-Paclitaxel Abraxane; BRCA Olaparib POLO; Whipple; Borderline Resectable; Neoadjuvant; KRAS G12D; EUS FNA; CA 19-9 | — | inferred |
| `oncology_pancreatic_cancer_depth_cf` | Oncology: Pancreatic Adenocarcinoma — FOLFIRINOX vs. Gemcitabine/Nab-Paclitaxel, BRCA/PALB2 Olaparib Maintenance, Borderline Resectable Criteria, and CA19-9 Monitoring | — | inferred |
| `oncology_penile_cancer_cf` | Oncology: Penile Squamous Cell Carcinoma — HPV 16/18 50%, Penile-Preserving Surgery T1-T2, Dynamic Sentinel Node Biopsy cN0, ILND cN+, Neoadjuvant TIP Chemo Fixed Nodes, and 5-Year OS 90% Localized | — | inferred |
| `oncology_prostate_cancer_advanced_cf` | Oncology: Advanced Prostate Cancer — CRPC, PSMA-PET Staging, Enzalutamide/Apalutamide, PARP Inhibitors (BRCA), and 177Lu-PSMA Therapy | — | inferred |
| `oncology_prostate_cancer_cf` | Oncology: Prostate Cancer PSA NCCN Risk ADT CRPC mCSPC — Abiraterone LATITUDE; Enzalutamide ARCHES; Darolutamide; Lu-PSMA-617 VISION; PARP Olaparib BRCA HRR; Docetaxel; Cabazitaxel TROPIC; Relugolix Degarelix | — | inferred |
| `oncology_prostate_cancer_crpc_cf` | Oncology: Prostate Cancer CRPC mCRPC ADT AR Signaling — Enzalutamide PREVAIL Abiraterone COU-AA Docetaxel TAX327; Lu-PSMA-617 VISION Olaparib PROfound BRCA1/2 Cabazitaxel; Relugolix Apalutamide SPARTAN Darolutamide ARAMIS nmCRPC | — | inferred |
| `oncology_prostate_cancer_surveillance_cf` | Oncology: Prostate Cancer Surveillance — PSA Nadir BCR ADT Testosterone; Gleason PSMA Castrate-Resistant; Enzalutamide Darolutamide Bone | — | inferred |
| `oncology_renal_cell_carcinoma_cf` | Oncology: Renal Cell Carcinoma RCC Clear Cell Papillary — Pembrolizumab+Axitinib KEYNOTE-426; Nivolumab+Cabozantinib; IMDC Score; Sunitinib; Cabozantinib; Belzutifan HIF-2alpha; VHL Loss; Cytoreductive Nephrectomy | — | inferred |
| `oncology_sarcoma_gist_cf` | Oncology: Sarcoma and GIST — KIT PDGFRA Imatinib Sunitinib Ripretinib Avapritinib D842V; NTRK Larotrectinib; Doxorubicin Ifosfamide LMS; Trabectedin Liposarcoma; Olaratumab PDGFR; Retroperitoneal; Wide Local Excision; Radiation | — | inferred |
| `oncology_sclc_stage3_nsclc_cf` | Oncology: SCLC Extensive Stage III NSCLC Chemoradiation — Atezolizumab IMpower133 Durvalumab CASPIAN PACIFIC; Tarlatamab DLL3 Topotecan PCI Prophylactic Cranial; Carboplatin Paclitaxel RT Nivolumab Neoadjuvant Stage III | — | inferred |
| `oncology_small_cell_lung_cancer_cf` | Oncology: Small Cell Lung Cancer — Limited Stage Concurrent CRT Cisplatin-Etoposide PCI; Extensive Stage Atezolizumab or Durvalumab Plus EP; Lurbinectedin 2L; Topotecan; Paraneoplastic SIADH Lambert-Eaton; MRI Brain Surveillance | — | inferred |
| `oncology_soft_tissue_sarcoma_cf` | Oncology: Soft Tissue Sarcoma GIST Retroperitoneal — Imatinib Sunitinib Ripretinib; Pazopanib Trabectedin Eribulin; Liposarcoma Rhabdomyosarcoma Synovial Leiomyosarcoma | — | inferred |
| `oncology_testicular_cancer_cf` | Oncology: Testicular Germ Cell Tumor GCT — Seminoma Non-Seminoma; BEP Bleomycin Etoposide Cisplatin; RPLND Retroperitoneal Node Dissection; AFP HCG LDH Markers; Radical Orchiectomy; IGCCC Risk Classification; Salvage Ifosfamide Carboplatin; High Cure Rate | — | inferred |
| `oncology_thyroid_cancer_cf` | Oncology: Thyroid Cancer Papillary Follicular Medullary — RAI Radioiodine Differentiated; Lenvatinib Sorafenib; Vandetanib Cabozantinib MTC; BRAF V600E Dabrafenib | — | inferred |
| `oncology_thyroid_cancer_depth_cf` | Oncology: Thyroid Cancer — ATA Risk Stratification, RAI-Refractory DTC, Lenvatinib/Sorafenib, BRAF/RET Inhibitors, and Medullary/Anaplastic Management | — | inferred |
| `operations_board_cf` | Operations Board (default) | Operations launch board. Reads the live form repository and lists the 7 Operations forms. Pick a different specialty from the dropdown, narrow with... | measured |
| `operations_monitoring_cf` | Operations Monitoring | — | inferred |
| `ophthalmology_age_related_macular_degeneration_cf` | Ophthalmology: Age-Related Macular Degeneration — Dry AMD (Geographic Atrophy, AREDS2 Supplements, Complement Inhibitors Pegcetacoplan/Avacincaptad Pegol) and Wet/Neovascular AMD (Anti-VEGF Ranibizumab/Aflibercept/Bevacizumab/Faricimab, Treat-and-Extend) | — | inferred |
| `ophthalmology_amd_cf` | Ophthalmology: Macular Degeneration — Dry Wet AMD GA; Drusen OCT Fundus; Anti-VEGF Aflibercept Ranibizumab; AREDS2 Supplement | — | inferred |
| `ophthalmology_anterior_segment_cf` | Ophthalmology: Anterior Segment Examination (Cornea / Anterior Uveitis) | — | inferred |
| `ophthalmology_board_cf` | Ophthalmology Board (default) | Ophthalmology launch board. Reads the live form repository and lists the 15 Ophthalmology forms. Pick a different specialty from the dropdown, narr... | measured |
| `ophthalmology_cataract_cf` | Ophthalmology: Cataract Evaluation and Surgical Planning | — | inferred |
| `ophthalmology_cf` | Ophthalmology (default) | Ophthalmology: comprehensive eye exams (VA OD/OS corrected/uncorrected, IOP, pupils/EOM, slit-lamp anterior segment, dilated fundus, C/D ratio), vi... | measured |
| `ophthalmology_diabetic_retinopathy_cf` | Ophthalmology: Diabetic Retinopathy Management — NPDR PDR Anti-VEGF Bevacizumab Laser; Faricimab Ranibizumab Vitrectomy; Macular Edema HbA1c Screening DME | — | inferred |
| `ophthalmology_glaucoma_cf` | Ophthalmology: Glaucoma Open Angle Narrow Angle — Latanoprost Prostaglandin; Timolol; Brimonidine Dorzolamide; SLT Laser; Trabeculectomy MIGS IOP Target | — | inferred |
| `ophthalmology_glaucoma_depth_cf` | Ophthalmology: Glaucoma — Primary Open-Angle Glaucoma (POAG) Visual Field Defects, Prostaglandin Analogs (Latanoprost/Bimatoprost), SLT, MIGS (iStent/Hydrus), and Normal-Tension Glaucoma | — | inferred |
| `ophthalmology_glaucoma_management_cf` | Ophthalmology: Glaucoma Open-Angle Narrow-Angle — IOP Target Prostaglandin Timolol SLT; Trabeculectomy Tube Shunt MIGS Brimonidine; VF Progression Optic Nerve OCT Cup-Disc | — | inferred |
| `ophthalmology_retinal_diseases_cf` | Ophthalmology: AMD Anti-VEGF (Faricimab), Diabetic Retinopathy Grading (ETDRS), Retinal Vein Occlusion, Retinitis Pigmentosa, and OCT Interpretation | — | inferred |
| `ophthalmology_retina_vitreoretinal_cf` | Ophthalmology: Retina and Vitreoretinal Surgery Assessment | — | inferred |
| `ophthalmology_uveitis_cf` | Ophthalmology: Uveitis Anterior Posterior Panuveitis — Corticosteroid Topical Systemic; Methotrexate Biologics Adalimumab; HLA-B27 Sarcoidosis; Slit Lamp; Floaters | — | inferred |
| `ophthalmology_visit_cf` | Ophthalmology Exam / Eye Visit | — | inferred |
| `opioid_risk_assessment_cf` | Opioid Risk Assessment | — | inferred |
| `opioid_treatment_program_cf` | Opioid Treatment Program (OTP) Admission Assessment | — | inferred |
| `ops_reports_cf` | Operations Reports | — | inferred |
| `optometry_cf` | Optometry (default) | Comprehensive eye examinations including refraction, IOP, slit lamp, fundus, and contact lens fitting records. | measured |
| `order_aoe_cf` | Order AOE Templates | — | inferred |
| `order_defaults_cf` | Order Preferences | — | inferred |
| `order_dx_matrix_cf` | Order Dx Matrix | — | inferred |
| `orders_cf` | Order (default) | OrdersCF v2 - the Diagnostic Order Engine work-queue console (ECW-OR-1/2/3). Unified onto the ONE order engine (clinical_orders, discriminated by o... | measured |
| `order_sets_cf` | Order Sets | — | inferred |
| `order_set_template_cf` | Order Set Template Builder | — | inferred |
| `orders_manager_cf` | Order Manager | — | inferred |
| `order_tracking_cf` | Order Tracking | — | inferred |
| `organizations_cf` | Organization Settings | — | inferred |
| `organization_settings_cf` | Organization Settings | — | inferred |
| `ortho_fracture_management_cf` | Orthopedics: Fracture Evaluation and Management | — | inferred |
| `ortho_knee_evaluation_cf` | Orthopedics: Knee Evaluation (ACL / Meniscus / OA) | — | inferred |
| `orthopaedics_cf` | Orthopaedics (default) | Orthopaedic surgery specialty: ortho_assessments (anatomic region, laterality, VAS pain/function, ROM (flexion/extension/abduction/adduction/intern... | measured |
| `orthopedic_oncology_bone_tumor_cf` | Orthopedic Oncology: Bone Tumor — Staging and Surgical Planning | — | inferred |
| `orthopedic_oncology_soft_tissue_sarcoma_cf` | Orthopedic Oncology: Soft Tissue Sarcoma | — | inferred |
| `orthopedics_board_cf` | Orthopedics Board (default) | Orthopedics launch board. Reads the live form repository and lists the 11 Orthopedics forms. Pick a different specialty from the dropdown, narrow w... | measured |
| `orthopedics_hip_fracture_cf` | Orthopedics: Hip Fracture — Femoral Neck Garden; Intertrochanteric AO; Hemiarthroplasty Total Hip THA; Intramedullary Nail TFNA; DVT Prophylaxis Enoxaparin; Osteoporosis Bisphosphonate; Geriatric Fragility; Delirium Perioperative | — | inferred |
| `orthopedic_shoulder_rotator_cuff_cf` | Orthopedic: Rotator Cuff — Tear Grading, Conservative vs. Surgical Decision, and Reverse TSA for Massive Tears | — | inferred |
| `orthopedics_joint_arthroplasty_cf` | Orthopedics: Joint Replacement Perioperative — TKA THA DVT VTE Prophylaxis ERAS; Aspirin Tranexamic Acid Blood Loss; Dislocation Precautions Rehab PT | — | inferred |
| `orthopedics_osteoarthritis_cf` | Orthopedics: Osteoarthritis Hip Knee OA — Intraarticular Corticosteroid Hyaluronic; NSAIDs Duloxetine Topical Diclofenac; TKA THA Arthroplasty; OARSI Guidelines; WOMAC KSS | — | inferred |
| `orthopedics_rotator_cuff_cf` | Orthopedics: Rotator Cuff Tear Management — PASTA Supraspinatus Infraspinatus MRI; Arthroscopic Repair Physical Therapy; Impingement Cortisone Tendinopathy | — | inferred |
| `orthopedics_total_knee_arthroplasty_cf` | Orthopedics: Total Knee Arthroplasty — Preoperative Optimization, Surgical Technique, Multimodal Pain, and Rehab Protocol | — | inferred |
| `orthopedic_surgery_board_cf` | Orthopedic Surgery Board (default) | Orthopedic Surgery launch board. Reads the live form repository and lists the 8 Orthopedic Surgery forms. Pick a different specialty from the dropd... | measured |
| `orthopedic_surgery_hip_replacement_cf` | Orthopedic Surgery: Total Hip Arthroplasty — Approach and Complication Prevention | — | inferred |
| `orthopedic_surgery_knee_replacement_cf` | Orthopedic Surgery: Total Knee Arthroplasty — Perioperative Protocol | — | inferred |
| `orthopedic_visit_cf` | Orthopedic Surgery Follow-up | — | inferred |
| `ortho_shoulder_evaluation_cf` | Orthopedics: Shoulder Evaluation (Rotator Cuff / Instability) | — | inferred |
| `ortho_spine_evaluation_cf` | Orthopedics / Neurosurgery: Spine Evaluation | — | inferred |
| `ortho_total_joint_preop_cf` | Orthopedics: Total Joint Arthroplasty Pre-Operative Evaluation | — | inferred |
| `osa_management_cf` | OSA Management / CPAP Follow-up | — | inferred |
| `osteoporosis_management_cf` | Osteoporosis Management Visit | — | inferred |
| `otolaryngology_head_neck_cancer_cf` | Otolaryngology: Head and Neck Cancer — HPV-Oropharyngeal Cancer, Laryngeal Preservation, Pembrolizumab, and Swallowing Rehabilitation | — | inferred |
| `otolaryngology_vertigo_cf` | Otolaryngology/Neurology: Vertigo — BPPV, Vestibular Neuritis, Meniere Disease, and HINTS Exam | — | inferred |
| `otolaryngology_visit_cf` | Otolaryngology (ENT) Visit | — | inferred |
| `outpatient_chest_pain_cf` | Outpatient Chest Pain Evaluation | — | inferred |
| `outreach_campaigns_cf` | Outreach Campaigns (default) | Population health outreach campaigns. Target a cohort by care gap / ICD-10 / age range with phone/letter/portal outreach. GET /api/outreach-campaig... | measured |
| `ovarian_cancer_followup_cf` | Ovarian Cancer Surveillance Visit | — | inferred |
| `pain_assessment_cf` | Pain Assessment | — | inferred |
| `pain_interventional_procedure_cf` | Pain Management: Interventional Procedure Note | — | inferred |
| `pain_management_board_cf` | Pain Management Board (default) | Pain Management launch board. Reads the live form repository and lists the 6 Pain Management forms. Pick a different specialty from the dropdown, n... | measured |
| `pain_management_cf` | Pain Management Visit | Pain management: comprehensive pain assessments (ORT/SOAPP-R/BPI/ODI/PCS), pain procedures (epidural/facet/trigger-point/SCS/ketamine), controlled ... | measured |
| `pain_management_chronic_cf` | Pain Management: Chronic Pain Evaluation | — | inferred |
| `pain_management_chronic_pain_cf` | Pain Management: Chronic Pain — Multimodal Opioid-Sparing; SNRIs Duloxetine; Gabapentin; TCAs; Topical Lidocaine; Tramadol; PDMP Check; ORT Risk; Buprenorphine Low-Dose; Ketamine Infusion; SCS Neuromodulation; CBT; PT Physical Therapy | — | inferred |
| `pain_management_intervention_cf` | Pain Management Intervention | — | inferred |
| `pain_management_palliative_cf` | Palliative Pain Management | — | inferred |
| `pain_management_procedure_cf` | Pain Management Procedure Note | — | inferred |
| `pain_medicine_board_cf` | Pain Medicine Board (default) | Pain Medicine launch board. Reads the live form repository and lists the 6 Pain Medicine forms. Pick a different specialty from the dropdown, narro... | measured |
| `pain_medicine_cf` | Pain Medicine (default) | Pain medicine evaluations and follow-up visits including opioid risk stratification, functional assessment, interventional procedures, and monitoring. | measured |
| `pain_medicine_chronic_pain_cf` | Pain Medicine: Chronic Pain — Biopsychosocial Model; Duloxetine/Gabapentin/TCAs Neuropathic; Topical Lidocaine/Capsaicin; Opioid MME Risk Stratification; Buprenorphine; Naloxone Co-Prescribing; Epidural/SCS Interventional; CBT Multidisciplinary Program | — | inferred |
| `pain_medicine_chronic_pain_complex_cf` | Pain Medicine: Chronic Pain — Comprehensive Assessment | — | inferred |
| `pain_medicine_crps_cf` | Pain Medicine: Complex Regional Pain — Allodynia Budapest; Ketamine Infusion; SCS Mirror Therapy; Bisphosphonate Vitamin C | — | inferred |
| `pain_medicine_interventional_cf` | Pain Medicine: Interventional Pain Procedures — Epidural Steroid Injections, Facet Joint Blocks, Spinal Cord Stimulation Indications, and Radiofrequency Ablation | — | inferred |
| `pain_medicine_low_back_cf` | Pain Medicine: Chronic Low Back Pain — Radiculopathy Axial; MRI Facet Disc; ESI Facet Injection; SCS Spinal Cord Stimulation; Multimodal Opioid Reduction | — | inferred |
| `pain_medicine_opioid_stewardship_cf` | Pain Medicine: Opioid Stewardship — Morphine Milligram Equivalents, OUD Risk Tools, and Naloxone Co-Prescribing | — | inferred |
| `pain_opioid_risk_cf` | Pain Management: Opioid Risk Assessment (ORT) | — | inferred |
| `palliative_care_board_cf` | Palliative Care Board (default) | Palliative Care launch board. Reads the live form repository and lists the 13 Palliative Care forms. Pick a different specialty from the dropdown, ... | measured |
| `palliative_care_cf` | Palliative Care Assessment & Goals of Care | — | inferred |
| `palliative_care_consult_cf` | Palliative Care Consultation | — | inferred |
| `palliative_care_goals_cf` | Palliative Care: Goals of Care and Serious Illness Conversation | — | inferred |
| `palliative_care_goals_of_care_cf` | Palliative Care: Goals of Care and Advance Care Planning | — | inferred |
| `palliative_care_pain_goals_cf` | Palliative Care: Pain Management Goals of Care Advance Directive — Opioid Titration Morphine; WHO Analgesic Ladder; Hospice Eligibility; POLST MOLST; Symptom Dyspnea Nausea | — | inferred |
| `palliative_care_prognosis_cf` | Palliative Care: Prognostication — PPS, Surprise Question, and Advance Care Planning | — | inferred |
| `palliative_care_symptom_cf` | Palliative Care: Symptom Management — Pain, Dyspnea, Nausea | — | inferred |
| `palliative_care_symptom_management_cf` | Palliative Care: Symptom Management — Dyspnea, Nausea, Existential Distress, and Opioid Conversion at End of Life | — | inferred |
| `palliative_goals_of_care_cf` | Palliative Care: Goals of Care Conversation — Values Life Goals Serious Illness; Code Status Prognosis; ACP Advance Directive Surrogate Decision | — | inferred |
| `palliative_symptom_management_cf` | Palliative Care: Advanced Illness Symptom Management — Pain Goals of Care Dyspnea; Nausea Fatigue Opioid Titration; Prognosis Family Communication | — | inferred |
| `pancreatic_cancer_cf` | Pancreatic Cancer Management | — | inferred |
| `parkinson_disease_cf` | Parkinson Disease Management Visit | — | inferred |
| `partner_platform_cf` | Partner Platform | — | inferred |
| `past_medical_history_cf` | Past Medical History (PMH) | — | inferred |
| `patient_access_groups_cf` | Patient Access Groups | — | inferred |
| `patient_activities_cf` | Patient Activity Timeline | — | inferred |
| `patient_addresses_cf` | Patient Addresses | — | inferred |
| `patient_alerts_cf` | Patient Alerts | — | inferred |
| `patient_care_gaps_cf` | Care Gaps (HEDIS/MIPS) | — | inferred |
| `patient_charge_details_cf` | Visit Charge Details | ECW-BI-19: Per-visit charge/copay detail — PC vs. SC copay split, fee-schedule override, patient responsibility, write-off, copay waiver. Accesse... | measured |
| `patient_chart_cf` | Patient Chart | Default Patient Chart configuration (Patient ChartCF). Search the patient roster, then a five-page chart: Demographics (create/update through /api/... | measured |
| `patient_comm_prefs_cf` | Communication Preferences | — | inferred |
| `patient_complaint_cf` | Patient Complaint / Grievance Report | — | inferred |
| `patient_correspondence_cf` | Patient Correspondence Log | — | inferred |
| `patient_demographics_ext_cf` | Extended Demographics | — | inferred |
| `patient_demographics_log_cf` | Demographics Change Log | — | inferred |
| `patient_documents_cf` | Patient Documents | — | inferred |
| `patient_doc_verifications_cf` | Document Verifications | — | inferred |
| `patient_education_cf` | Patient Education Assignment | Patient education material catalog. GET /api/patient-education/materials?orgId=&practiceId=&category=&icd10=&search=&language=EN (itemsKey=material... | measured |
| `patient_education_review_cf` | Patient Education Documentation | — | inferred |
| `patient_enrollment_cf` | New Patient Enrollment | — | inferred |
| `patient_family_history_cf` | Family History (default) | Family health history matrix: 8 family members  8 conditions. Uses matrix widget (checkbox). Binds to /api/patients/{id}/family-history. | measured |
| `patient_family_links_cf` | Family & Contacts | — | inferred |
| `patient_financial_responsibility_cf` | Patient Financial Policy & Responsibility | — | inferred |
| `patient_goals_care_cf` | Goals of Care / Advance Directive Discussion | — | inferred |
| `patient_goals_cf` | Patient Goals (default) | Patient care goals — weight, BP, glucose, exercise, smoking, HbA1c, etc. GET /api/patient-goals?practiceId=&patientId=&status=&goalCategory=. POS... | measured |
| `patient_grievance_cf` | Patient Grievance (default) | Patient grievance tracking (CMS/HIPAA). GET /api/patient-grievances?practiceId=&status=&urgency=&patientId= (itemsKey=grievances). POST create. GET... | measured |
| `patient_implants_cf` | Implantable Device Registry (ONC-UDI) | — | inferred |
| `patient_insurances_cf` | Patient Insurances | — | inferred |
| `patient_intake_cf` | New Patient Intake (Digital) | — | inferred |
| `patient_ledger_cf` | Patient Financial Ledger | — | inferred |
| `patient_letters_cf` | Patient Letters | — | inferred |
| `patient_medications_cf` | Patient Medications | — | inferred |
| `patient_payments_cf` | Patient Payments | — | inferred |
| `patient_portal_messages_cf` | Patient Portal Messages | Secure patient-provider messaging: thread management (GENERAL/PRESCRIPTION_REFILL/APPOINTMENT/TEST_RESULTS/BILLING/ADMINISTRATIVE), priority/assign... | measured |
| `patient_portal_setup_cf` | Patient Portal Enrollment & Setup | — | inferred |
| `patient_readiness_cf` | Patient Readiness | — | inferred |
| `patient_registration_cf` | Patient Registration | — | inferred |
| `patient_safety_screening_cf` | Patient Safety Screening (Multi-Domain) | — | inferred |
| `patient_satisfaction_cf` | Patient Experience Survey | — | inferred |
| `patients_cf` | Patient (ECW depth — verified) | PatientsCF v1 (legacy patients.html replacement): front-desk roster + registration. Create contract proven live 2026-07-12 (POST /api/patients, cam... | measured |
| `patient_sdoh_cf` | Social Determinants (SDOH) | SDOH structured panel - UDS/FQHC social determinants of health per patient (ECW-CL-21). Feeds UDS Table 3B, AHC HRSN, SBIRT. | measured |
| `patient_self_intake_cf` | Patient Self-Reported Intake Questionnaire | — | inferred |
| `patient_surveys_cf` | Patient Surveys (default) | CAHPS-style patient satisfaction surveys and NPS. GET /api/patient-surveys?practiceId=&surveyType=&isActive= (itemsKey=surveys). POST create. GET/P... | measured |
| `patient_transfer_cf` | Patient Transfer (default) | EMTALA-aware patient transfer coordination (outbound/inbound). GET /api/patient-transfers?practiceId=&patientId=&status=&transferType= (itemsKey=tr... | measured |
| `patient_visit_status_cf` | Visit Status Tracker | — | inferred |
| `patient_vitals_history_cf` | Vitals History (Flowsheet) | — | inferred |
| `payer_provider_billing_cf` | Payer-Provider Billing IDs | — | inferred |
| `payer_rules_cf` | Payer Rule Versions | — | inferred |
| `payers_cf` | Payers (default) | PayersCF v1: the payer master directory (GET /api/payers-master, org-wide reference - replaces the legacy payer admin browse). Read-first; v2 follo... | measured |
| `payers_master_cf` | Payers Master | — | inferred |
| `payment_cf` | Payments | — | inferred |
| `payment_detail_cf` | Payment Details | — | inferred |
| `payment_plan_cf` | Payment Plans (default) | Patient payment plan management: total balance, down payment, installment schedule (WEEKLY/BIWEEKLY/MONTHLY/QUARTERLY), auto-pay enrollment, plan s... | measured |
| `payment_plans_cf` | Payment Plans | — | inferred |
| `payments_cf` | Payments | — | inferred |
| `payments_posting_cf` | Payments (default) | Payments CF (ECW parity migration). Practice-scoped register over /api/payments (zero-deploy). Sort, per-column filters, CSV. | measured |
| `pcos_cf` | Polycystic Ovary Syndrome (PCOS) | — | inferred |
| `pdmp_check_cf` | Prescription Drug Monitoring Program (PDMP) Check | — | inferred |
| `pdmp_monitoring_cf` | PDMP / Controlled Substance Monitoring | — | inferred |
| `pediatric_adhd_cf` | Pediatric ADHD Evaluation & Management | — | inferred |
| `pediatric_asthma_cf` | Pediatric Asthma Management Visit | — | inferred |
| `pediatric_autism_cf` | Autism Spectrum Disorder Management Visit | — | inferred |
| `pediatric_behavioral_health_cf` | Pediatric Behavioral Health Screen | — | inferred |
| `pediatric_board_cf` | Pediatric Board (default) | Pediatric launch board. Reads the live form repository and lists the 6 Pediatric forms. Pick a different specialty from the dropdown, narrow with t... | measured |
| `pediatric_cardiology_cf` | Pediatric Cardiology: Congenital Heart Disease and Arrhythmia | — | inferred |
| `pediatric_constipation_cf` | Pediatric Constipation Management Visit | — | inferred |
| `pediatric_developmental_delay_cf` | Pediatric Developmental Delay Evaluation Visit | — | inferred |
| `pediatric_emergency_dka_pediatric_cf` | Pediatric Emergency: Pediatric DKA Protocol — Fluid Management, Cerebral Edema Risk, and Insulin Titration | — | inferred |
| `pediatric_endocrinology_cf` | Pediatric Endocrinology: Growth, Puberty, and Diabetes | — | inferred |
| `pediatric_epilepsy_cf` | Pediatric Epilepsy Management Visit | — | inferred |
| `pediatric_failure_to_thrive_cf` | Pediatric Failure to Thrive Evaluation | — | inferred |
| `pediatric_gastroenterology_cf` | Pediatric Gastroenterology: IBD, Celiac, Motility | — | inferred |
| `pediatric_genetics_cf` | Pediatric Genetics / Dysmorphology Consultation | — | inferred |
| `pediatric_growth_cf` | Pediatric Growth Assessment | — | inferred |
| `pediatric_hematology_itp_cf` | Pediatric Hematology: Immune Thrombocytopenia — Diagnosis, IVIG vs. Steroids, and Chronic ITP Management | — | inferred |
| `pediatric_immunization_review_cf` | Pediatric Immunization Review / Catch-up | — | inferred |
| `pediatric_leukemia_cf` | Pediatric ALL Surveillance Visit | — | inferred |
| `pediatric_neurology_autism_spectrum_cf` | Pediatric Neurology: Autism Spectrum Disorder — Diagnosis and Early Intervention | — | inferred |
| `pediatric_neurology_cf` | Pediatric Neurology Evaluation | — | inferred |
| `pediatric_neurology_epilepsy_cf` | Pediatric Neurology: Epilepsy Syndromes — Dravet, LGS, Infantile Spasms (ACTH), and VNS/Ketogenic Diet | — | inferred |
| `pediatric_neurology_seizure_cf` | Pediatric Neurology: Seizure Disorder and Epilepsy | — | inferred |
| `pediatric_nutrition_cf` | Pediatric Nutrition Assessment | — | inferred |
| `pediatric_obesity_cf` | Pediatric Obesity Management Visit | — | inferred |
| `pediatric_oncology_cf` | Pediatric Oncology Visit | — | inferred |
| `pediatric_oncology_leukemia_cf` | Pediatric Oncology: Pediatric ALL — Risk Stratification, CNS Prophylaxis, MRD Monitoring, and Blinatumomab for Relapsed Disease | — | inferred |
| `pediatric_pulmonology_cystic_fibrosis_cf` | Pediatric Pulmonology: Cystic Fibrosis — CFTR Modulators, Airway Clearance, and Exacerbation Management | — | inferred |
| `pediatrics_acute_asthma_cf` | Pediatrics: Pediatric Acute Asthma — PEFR Scoring Mild Moderate Severe; Albuterol Ipratropium; IV Magnesium; Systemic Steroids; PICU Heliox; Stepwise Therapy ICS LABA Montelukast; Spacer MDI | — | inferred |
| `pediatrics_adhd_cf` | Pediatrics: ADHD Attention Deficit Hyperactivity Disorder — Methylphenidate Amphetamine; Vanderbilt Rating Scales; Behavioral Therapy; School Accommodations 504; Inattentive Combined Hyperactive | — | inferred |
| `pediatrics_adhd_management_cf` | Pediatrics: ADHD Attention-Deficit Management — Methylphenidate Amphetamine Atomoxetine; Guanfacine Clonidine Bupropion QbTest; Vanderbilt Conners Inattentive Combined | — | inferred |
| `pediatrics_asthma_action_plan_cf` | Pediatrics: Asthma Action Plan and Severity Classification — NAEPP Green Yellow Red Zone; SABA ICS LABA Controller Rescue; Triggers School Spirometry | — | inferred |
| `pediatrics_asthma_cf` | Pediatrics: Asthma GINA Stepwise Management — Albuterol ICS LABA; Spirometry FEV1 ACT Score; Montelukast Dupilumab; Action Plan; Trigger Avoidance School | — | inferred |
| `pediatrics_asthma_exacerbation_cf` | Pediatrics: Asthma Exacerbation — Severity Assessment and ED Management | — | inferred |
| `pediatrics_autism_cf` | Pediatrics/Developmental: Autism Spectrum Disorder ASD — M-CHAT Screening; ADOS ADI-R Diagnosis; Early Intensive ABA Behavioral; Speech OT PT Therapies; Risperidone Aripiprazole Irritability; Sensory Processing; IDEA 504 IEP | — | inferred |
| `pediatrics_autism_management_cf` | Pediatrics: Autism Spectrum Disorder Management — ABA Therapy Language Adaptive Skills; ADOS DSM Criteria Sensory; Medication Aggression Sleep | — | inferred |
| `pediatrics_autism_spectrum_cf` | Pediatrics: Autism Spectrum Disorder — M-CHAT-R Screening, DSM-5 Criteria, ABA Therapy Evidence, Sensory Processing, and Comorbidity Management | — | inferred |
| `pediatrics_board_cf` | Pediatrics Board (default) | Pediatrics launch board. Reads the live form repository and lists the 50 Pediatrics forms. Pick a different specialty from the dropdown, narrow wit... | measured |
| `pediatrics_congenital_heart_disease_cf` | Pediatrics: Congenital Heart Disease — ASD/VSD/ToF Classification and Management | — | inferred |
| `pediatrics_croup_bronchiolitis_cf` | Pediatrics: Croup RSV Bronchiolitis — Parainfluenza Barking Stridor; Dexamethasone Epinephrine Croup; RSV Infant; Hypertonic Saline Bronchiolitis; Steeple Sign; Palivizumab Nirsevimab Beyfortus; Apnea PICU; Albuterol Trial Not Routine | — | inferred |
| `pediatrics_developmental_milestone_cf` | Pediatrics: Developmental Milestone Assessment — Motor Language Social Cognitive Screens; ASQ M-CHAT Autism Flags; Referral Decision | — | inferred |
| `pediatrics_developmental_milestones_cf` | Pediatrics: Developmental Milestones — AAP 2022 Surveillance Criteria, ASD Screening, and Early Intervention Referral | — | inferred |
| `pediatrics_epilepsy_cf` | Pediatrics: Epilepsy Seizure Disorders — Levetiracetam Valproate Lamotrigine; EEG MRI; Seizure Type Classification; Ketogenic Diet; Driving Sports Restrictions | — | inferred |
| `pediatrics_failure_to_thrive_cf` | Pediatrics: Failure to Thrive FTT — Weight Under 3rd Percentile; Caloric Insufficiency Organic Nonorganic; Growth Chart Deceleration; Feeding Evaluation; High Calorie Formula; Social Work; Endocrine GI Cardiac | — | inferred |
| `pediatrics_febrile_infant_cf` | Pediatrics: Febrile Infant Under 60 Days — Rectal Temp Over 38C; Rochester Criteria; Step-by-Step Algorithm; CBC CRP Procalcitonin; LP CSF; UTI UA; Empiric Ampicillin Gentamicin; Well-Appearing Low-Risk; HSV Acyclovir; Hospitalization | — | inferred |
| `pediatrics_febrile_seizures_cf` | Pediatrics: Febrile Seizures — Simple vs Complex; Age 6M-5Y; Temperature Over 38C; Duration Under 15 Min Simple; EEG Not Required Simple; Recurrence Risk 30 pct; LP Meningitis Rule-Out; Diazepam Rescue Therapy; Not Epilepsy Long-Term Risk | — | inferred |
| `pediatrics_growth_disorders_cf` | Pediatrics: Growth Hormone Deficiency Short Stature — IGF-1 GH Stimulation Testing; Growth Hormone Therapy; Bone Age X-ray; Precocious Puberty; Turner Syndrome | — | inferred |
| `pediatrics_hirschsprung_disease_cf` | Pediatrics: Hirschsprung Disease — RET Proto-Oncogene, Neural Crest Migration Failure, Rectal Biopsy AChE Gold Standard, Soave/Swenson/Duhamel Pull-Through, and HAEC Rectal Irrigation Protocol | — | inferred |
| `pediatric_sickle_cell_cf` | Pediatric Sickle Cell Disease Management Visit | — | inferred |
| `pediatrics_immunization_review_cf` | Pediatrics: Childhood Immunization Status Review — ACIP Schedule Catch-Up Vaccines; DTaP MMR Varicella HPV; VFC Eligibility Vaccine Refusal | — | inferred |
| `pediatrics_inborn_errors_metabolism_cf` | Pediatrics: Inborn Errors of Metabolism — NBS Tandem MS/MS, MCAD C8 Acylcarnitine (Emergency D10 GIR 8-10), VLCAD C14:1, Organic Acidemias PA/MMA (C3, Ammonul), PKU Sapropterin/Pegvaliase, and Urea Cycle Disorders Nitrogen Scavengers | — | inferred |
| `pediatrics_infant_feeding_cf` | Pediatrics: Infant Feeding and Nutrition — Breastfeeding Support, Formula Selection, Introduction of Solid Foods, and Failure to Thrive Evaluation | — | inferred |
| `pediatrics_jia_management_cf` | Pediatrics: Juvenile Idiopathic Arthritis JIA — Oligoarticular Polyarticular Systemic sJIA; Methotrexate Etanercept Abatacept Tocilizumab; MAS Uveitis ILAR Classification ANA RF | — | inferred |
| `pediatrics_juvenile_arthritis_cf` | Pediatrics: Juvenile Idiopathic Arthritis JIA — Oligoarticular Polyarticular Systemic Still Disease; ANA Uveitis; RF Anti-CCP; Methotrexate DMARD; TNF Inhibitor Etanercept Adalimumab; IL-6 Tocilizumab; MAS Macrophage Activation Syndrome; Eye Screen | — | inferred |
| `pediatrics_kawasaki_disease_cf` | Pediatrics: Kawasaki Disease — Mucocutaneous Lymph Node; Fever 5 Days; Strawberry Tongue Cracked Lips Rash; Coronary Artery Aneurysm; IVIG Aspirin; Echocardiogram; Incomplete Kawasaki | — | inferred |
| `pediatrics_kawasaki_disease_depth_cf` | Pediatrics: Kawasaki Disease — Complete vs. Incomplete Diagnosis (AHA 2004 Criteria), Coronary Artery Aneurysm Z-Score Classification (Giant Z>=10), High-Dose IVIG 2g/kg, IVIG-Resistant Infliximab, and RAISE Trial Corticosteroids in High-Risk | — | inferred |
| `pediatrics_leukemia_induction_cf` | Pediatrics: ALL — BFM Risk Stratification, Induction Protocol, and MRD Monitoring | — | inferred |
| `pediatrics_neonatal_assessment_cf` | Pediatrics: Neonatal Assessment APGAR Newborn — Hypoglycemia Jaundice Phototherapy; RDS Surfactant; Sepsis GBS; Hearing Screen; NBS Metabolic Screen | — | inferred |
| `pediatrics_neonatal_jaundice_cf` | Pediatrics: Neonatal Jaundice Hyperbilirubinemia — Bilirubin BUN Hour-Specific Nomogram; Phototherapy Guidelines; Exchange Transfusion; Hemolytic ABO Rh; G6PD; Kernicterus; Breastfeeding Supplementation | — | inferred |
| `pediatrics_neonatal_nec_cf` | Pediatrics: Neonatal Necrotizing Enterocolitis NEC — Bell Staging; Premature Bowel Ischemia; Pneumatosis Intestinalis Portal Venous Gas; NPO Antibiotics Piperacillin-Tazobactam; Surgical Peritoneal Drain or Laparotomy; Human Milk Protective | — | inferred |
| `pediatrics_neonatal_seizures_cf` | Pediatrics: Neonatal Seizures — Phenobarbital vs. Levetiracetam (NEOLEV2), EEG Monitoring, HIE Cooling Protocol, and Etiology-Directed Treatment | — | inferred |
| `pediatrics_otitis_media_cf` | Pediatrics: Otitis Media — Acute AOM Otitis Media With Effusion OME; Streptococcus Pneumoniae H. Influenzae Moraxella; Amoxicillin Augmentin; Watch And Wait Criteria; Tympanostomy Tubes; Hearing Loss Risk; Pneumococcal Vaccine PCV15 23 Prevention | — | inferred |
| `pediatrics_rsv_bronchiolitis_cf` | Pediatrics: RSV Bronchiolitis Viral Wheeze — Oxygen Saturation Monitoring; Nasal Suctioning Hydration; HFNC CPAP Support; Palivizumab Prophylaxis; Discharge Criteria | — | inferred |
| `pediatrics_seizures_epilepsy_cf` | Pediatrics: Pediatric Seizures and Epilepsy — Febrile Seizure; Valproate Levetiracetam Lamotrigine; Infantile Spasms Vigabatrin; Dravet Lennox-Gastaut; Status Epilepticus Lorazepam; EEG MRI; Absence Petit Mal | — | inferred |
| `pediatrics_sepsis_shock_cf` | Pediatrics: Pediatric Sepsis and Shock — SIRS PSOFA; Fluid Resuscitation 20 mL/kg; Broad-Spectrum Antibiotics; Epinephrine Norepinephrine Dopamine; Meningitis N. meningitidis; Purpura Fulminans; PALS Algorithm | — | inferred |
| `pediatrics_short_stature_cf` | Pediatrics: Short Stature and Growth Failure — Growth Hormone GH IGF-1 Bone Age; Turner Syndrome Constitutional Delay; GHD SGA SHOX Noonan Velocity | — | inferred |
| `pediatrics_type1_diabetes_cf` | Pediatrics: Type 1 Diabetes in Children — CGM CSII Pump HbA1c TIR AID; Carb Ratio Correction Factor Hypoglycemia; DKA School Celiac Thyroid | — | inferred |
| `pediatric_subspecialties_board_cf` | Pediatric Subspecialties Board (default) | Pediatric Subspecialties launch board. Reads the live form repository and lists the 7 Pediatric Subspecialties forms. Pick a different specialty fr... | measured |
| `pediatric_surgery_appendicitis_cf` | Pediatric Surgery: Acute Appendicitis — Management Algorithm | — | inferred |
| `pediatric_type1_diabetes_cf` | Pediatric Type 1 Diabetes Management Visit | — | inferred |
| `peer_to_peer_review_cf` | Peer-to-Peer Review (Insurance Authorization Appeal) | Clinical peer-to-peer reviews for insurance denials and prior auth appeals. GET /api/peer-to-peer-reviews?practiceId=&patientId=&status=&priority= ... | measured |
| `pelvic_floor_cf` | Pelvic Floor Dysfunction Evaluation & Management | — | inferred |
| `perimenopause_menopause_cf` | Perimenopause / Menopause Management | — | inferred |
| `perioperative_medicine_cardiac_clearance_cf` | Perioperative Medicine: Pre-operative Cardiac Risk Assessment | — | inferred |
| `perioperative_preop_clearance_cf` | Perioperative: Preoperative Medical Clearance — Cardiac Pulmonary Risk; ACC AHA Stepwise Algorithm; Anesthesia Risk Optimization | — | inferred |
| `peripheral_artery_disease_cf` | Peripheral Artery Disease (PAD) Management Visit | — | inferred |
| `peripheral_neuropathy_cf` | Peripheral Neuropathy Evaluation & Management | — | inferred |
| `pft_interpretation_cf` | Pulmonary Function Test Interpretation | — | inferred |
| `pharmacies_cf` | Pharmacies (default) | PharmaciesCF v1 (legacy pharmacies.html replacement): the eRx pharmacy directory. Read-first over GET /api/erx/pharmacies. v2: add/edit contract pr... | measured |
| `pharmacist_consult_cf` | Pharmacist Consultation / Medication Therapy Management (MTM) | — | inferred |
| `pharmacogenomics_cf` | Pharmacogenomics Consultation | — | inferred |
| `pharmacy_mtm_comprehensive_cf` | Pharmacy: Medication Therapy Management (MTM) — CMR Adherence Drug-Drug Interactions; Action Plan Cost Alternatives | — | inferred |
| `phone_encounter_cf` | Telephone Encounter / Phone Note | — | inferred |
| `phone_message_work_queue_cf` | Phone Message Queue | — | inferred |
| `physiatry_consult_cf` | Physiatry / PM&R Consultation | — | inferred |
| `physical_medicine_rehabilitation_spinal_cord_injury_cf` | PM&R: Spinal Cord Injury — Acute Rehabilitation Assessment | — | inferred |
| `physical_medicine_rehabilitation_stroke_cf` | Physical Medicine and Rehabilitation: Post-Stroke Rehabilitation — Inpatient Rehab Criteria, Constraint-Induced Movement Therapy, Aphasia Therapy, and Community Reintegration | — | inferred |
| `physical_therapy_cf` | Physical Therapy (default) | PT/OT/ST specialty module: evaluations (SOAP + functional status), session progress notes, outcome measures (DASH/LEFS/Oswestry/Berg/FIM). GET /api... | measured |
| `physical_therapy_eval_cf` | Physical Therapy Initial Evaluation | — | inferred |
| `physical_therapy_visit_cf` | Physical Therapy Visit Note | — | inferred |
| `plastic_breast_reconstruction_cf` | Plastic Surgery: Breast Reconstruction Consultation | — | inferred |
| `plastic_hand_surgery_cf` | Plastic Surgery / Hand Surgery: Hand Evaluation | — | inferred |
| `plastic_reconstruction_flap_cf` | Plastic Surgery: Reconstructive Flap Planning | — | inferred |
| `plastic_skin_cancer_reconstruction_cf` | Plastic Surgery: Skin Cancer Reconstruction (Post-Mohs / Excision) | — | inferred |
| `plastic_surgery_board_cf` | Plastic Surgery Board (default) | Plastic Surgery launch board. Reads the live form repository and lists the 7 Plastic Surgery forms. Pick a different specialty from the dropdown, n... | measured |
| `plastic_surgery_breast_reconstruction_cf` | Plastic Surgery: Breast Reconstruction — Implant and Flap Options | — | inferred |
| `plastic_surgery_consult_cf` | Plastic Surgery Consultation | — | inferred |
| `platelet_disorder_cf` | Platelet Disorder Management | — | inferred |
| `pmr_amputee_prosthetics_cf` | Physical Medicine: Amputee / Prosthetics Evaluation | — | inferred |
| `pmr_cardiac_rehab_cf` | Physical Medicine: Cardiac Rehabilitation Assessment | — | inferred |
| `pm_rehabilitation_cf` | Physical Medicine & Rehabilitation (PM&R) Evaluation | — | inferred |
| `pmr_spinal_cord_injury_cf` | Physical Medicine: Spinal Cord Injury Management — ASIA AIS Level Completeness Neurogenic; Autonomic Dysreflexia Spasticity Bladder; Neuropathic Pain Pressure Injury | — | inferred |
| `pmr_stroke_rehab_cf` | Physical Medicine: Stroke Rehabilitation Assessment | — | inferred |
| `pmr_stroke_rehabilitation_cf` | Physical Medicine: Stroke Rehabilitation — FIM NIHSS mRS Score; Motor Recovery Spasticity; Aphasia Dysphagia; Botulinum Baclofen; ADL Ambulation Goals | — | inferred |
| `pmr_tbi_rehab_cf` | Physical Medicine: Traumatic Brain Injury (TBI) Rehabilitation | — | inferred |
| `poc_tests_cf` | POC Testing (default) | Point-of-care test results (22 types: strep/flu/COVID/RSV/glucose/INR/HbA1c/etc.). GET /api/poc-tests?practiceId=&patientId=&encounterId=&testCode=... | measured |
| `podiatry_diabetic_foot_cf` | Podiatry: Diabetic Foot Ulcer and Charcot Foot | — | inferred |
| `point_of_care_testing_cf` | Point-of-Care Testing | — | inferred |
| `polycystic_ovary_syndrome_cf` | Polycystic Ovary Syndrome (PCOS) Management Visit | — | inferred |
| `population_health_cf` | Population Health & Campaigns | — | inferred |
| `population_health_outreach_cf` | Population Health Outreach / Gap-in-Care | — | inferred |
| `portal_auth_kiosk_login_cf` | Kiosk Check-In Login | — | inferred |
| `portal_auth_login_cf` | Portal Login | — | inferred |
| `portal_auth_quick_access_login_cf` | Portal Quick Access Login | — | inferred |
| `portal_check_in_code_cf` | Check-In Code | — | inferred |
| `portal_check_in_status_cf` | Portal Check-In Status | — | inferred |
| `portal_intake_cf` | Patient Intake (registration + check-in, default) | ONE patient intake form. A visitor without a login registers with it; a signed-in patient checks in with it. 57 of the fields are identical either ... | measured |
| `portal_message_cf` | Patient Portal Secure Message | — | inferred |
| `portal_mfa_cf` | Portal MFA | — | inferred |
| `portal_patient_access_cf` | Portal Patient Access | — | inferred |
| `portal_patient_forms_cf` | Portal Patient Forms | — | inferred |
| `portal_precheckin_cf` | Pre Check-In (default) | Patient check-in packet — 5-page wizard DERIVED FROM portal_registration so page, section and field ORDER are identical by construction. Deltas a... | measured |
| `portal_registration_cf` | Portal Registration — ReCenter Oasis LLC | Patient portal registration for ReCenter Oasis LLC. | measured |
| `portal_scheduling_cf` | Schedule an Appointment (default) | Patient self-scheduling — 3-page wizard on the same portal engine as registration and check-in. Page 1 is why you are coming in, page 2 picks a r... | measured |
| `portal_staff_check_in_code_cf` | Issue Check-In Code | — | inferred |
| `portal_staff_check_in_status_cf` | Patient Check-In Status | — | inferred |
| `portal_staff_patient_access_cf` | Patient Portal Access | — | inferred |
| `portal_staff_patient_forms_cf` | Patient Portal Forms | — | inferred |
| `portal_staff_quick_access_code_cf` | Portal Quick Access Code | — | inferred |
| `portal_users_cf` | Portal Users | Portal UsersCF v3 (DLP legacy->CF conversion). Patient portal accounts + FULL registration review, replacing portal-users.html. List = /api/admin/p... | measured |
| `post_acute_care_cf` | Post-Acute Care / SNF Visit Note | — | inferred |
| `post_hospital_cf` | Post-Hospital / TCM Follow-Up | — | inferred |
| `postop_followup_cf` | Post-Operative Follow-Up Note | — | inferred |
| `postpartum_care_cf` | Postpartum Care Visit (6-Week) | — | inferred |
| `practice_admin_cf` | Practice Settings | — | inferred |
| `practice_analytics_cf` | Practice Analytics | — | inferred |
| `practice_defaults_cf` | Practice Defaults (AD-7/AD-23) | — | inferred |
| `practice_locations_cf` | Practice Locations | — | inferred |
| `practice_payers_cf` | Practice Payer (default) (ECW depth) | Practice Payers CF (ECW payer enrollment / EDI setup — the payers a practice submits to, with clearinghouse + timely-filing + enrollment status).... | measured |
| `practice_reports_cf` | Practice Reports & Analytics | — | inferred |
| `practices_cf` | Practices | — | inferred |
| `pre_anesthesia_cf` | Pre-Anesthesia Evaluation | — | inferred |
| `pre_employment_exam_cf` | Pre-Employment / Occupational Health Exam | — | inferred |
| `premature_ovarian_insufficiency_cf` | Premature Ovarian Insufficiency (POI) Management Visit | — | inferred |
| `prenatal_care_followup_cf` | Prenatal Care Follow-Up Visit | — | inferred |
| `prenatal_genetics_cf` | Prenatal Genetic Counseling | — | inferred |
| `prenatal_visit_cf` | Prenatal OB Visit | — | inferred |
| `preop_assessment_cf` | Pre-Operative Assessment | — | inferred |
| `preoperative_evaluation_cf` | Preoperative Medical Evaluation | — | inferred |
| `preparticipation_physical_cf` | Pre-Participation Physical Examination (PPE) | — | inferred |
| `prescription_refill_cf` | Prescription Refill Request | — | inferred |
| `pressure_injury_staging_cf` | Wound Care: Pressure Injury Staging (NPIAP) | — | inferred |
| `preventive_adolescent_cf` | Preventive Medicine: Adolescent Health — CRAFFT AUDIT Screen; HPV Meningococcal Tdap; Scoliosis BP Vision; Sports Physical Clearance; Mental Health Screen | — | inferred |
| `preventive_board_cf` | Preventive Board (default) | Preventive launch board. Reads the live form repository and lists the 5 Preventive forms. Pick a different specialty from the dropdown, narrow with... | measured |
| `preventive_care_adult_cf` | Adult Preventive Care Visit | — | inferred |
| `preventive_care_cf` | Preventive Care (default) | HEDIS/USPSTF preventive screening tracker — 35+ screening types (mammography, colorectal, depression PHQ-9, A1c, vaccines, etc.). GET /api/preven... | measured |
| `preventive_geriatric_cf` | Preventive Medicine: Geriatric Assessment — Frailty Sarcopenia Falls; Polypharmacy Beers Criteria; Cognition MMSE MoCA; IADL ADL; Depression GDS | — | inferred |
| `preventive_medicine_board_cf` | Preventive Medicine Board (default) | Preventive Medicine launch board. Reads the live form repository and lists the 7 Preventive Medicine forms. Pick a different specialty from the dro... | measured |
| `preventive_medicine_cf` | Preventive Medicine (default) | Preventive medicine and wellness examinations including screenings, immunizations, counseling, and advance care planning. | measured |
| `preventive_prediabetes_metabolic_cf` | Preventive Medicine: Prediabetes Metabolic Syndrome — DPP Enrollment Lifestyle Risk Reduction; Insulin Resistance Waist BMI Lipids; A1C Fasting Glucose Goals | — | inferred |
| `preventive_tobacco_cessation_cf` | Preventive: Tobacco Cessation — 5 As Ask Advise Assess Assist Arrange; NRT Patch Gum Lozenge Inhaler; Varenicline Chantix; Bupropion SR; Combination NRT; QuitLine 1-800-QUIT-NOW; Motivational Interviewing; E-Cigarette Vaping; USPSTF Grade A | — | inferred |
| `preventive_visit_adult_cf` | Adult Preventive Visit (Non-Medicare) | — | inferred |
| `primary_care_board_cf` | Primary Care Board (default) | Primary Care launch board. Reads the live form repository and lists the 13 Primary Care forms. Pick a different specialty from the dropdown, narrow... | measured |
| `primary_hyperparathyroidism_cf` | Primary Hyperparathyroidism Management Visit | — | inferred |
| `prior_auth_cf` | Prior Authorization Request | Prior authorization tracking: DRAFT→SUBMITTED→PENDING_INFO→APPROVED/PARTIALLY_APPROVED/DENIED→EXPIRED/CANCELLED. 8 request types (PROCEDURE... | measured |
| `prior_authorization_cf` | Prior Authorization Management | — | inferred |
| `prior_authorization_request_cf` | Prior Authorization Request | — | inferred |
| `prior_auth_request_cf` | Prior Authorization Request | — | inferred |
| `prior_auth_rules_cf` | Prior Auth Rules | — | inferred |
| `problem_list_cf` | Problem List | — | inferred |
| `procedural_sedation_cf` | Procedural Sedation / Moderate Sedation Note | — | inferred |
| `procedure_consent_cf` | Informed Consent for Procedure | Procedure consent form capture: risks, benefits, alternatives, risks-of-no-treatment, anesthesia risks, patient questions answered, interpreter usa... | measured |
| `procedure_note_cf` | In-Office Procedure Note | — | inferred |
| `procedure_orders_wq_cf` | Procedure Orders | — | inferred |
| `prostate_cancer_cf` | Prostate Cancer Management | — | inferred |
| `prostate_cancer_surveillance_cf` | Prostate Cancer Active Surveillance / Follow-up | — | inferred |
| `provider_billing_cf` | Provider Billing | — | inferred |
| `provider_billing_overrides_cf` | Provider Billing Overrides | — | inferred |
| `provider_calendar_cf` | Provider Calendar (default) | Provider CalendarCF (DLP scheduling-in-CF part 2, founder 2026-07-12: provider calendar in CF). A providers list; open a provider to see their WEEK... | measured |
| `provider_cf` | Providers | — | inferred |
| `provider_handoff_cf` | Provider Handoff / SBAR Communication | — | inferred |
| `provider_management_cf` | Provider Groups & Coverage | — | inferred |
| `provider_panels_cf` | Provider Panels | — | inferred |
| `providers_admin_cf` | Providers | — | inferred |
| `providers_cf` | Provider (ECW depth — verified) | Default Providers configuration (ProvidersCF, on the generic cf.html host). Search the provider directory, then a single-page detail bound to /api/... | measured |
| `provider_schedule_cf` | Provider Schedule Management | — | inferred |
| `providers_locations_cf` | Provider Locations | — | inferred |
| `providers_practices_cf` | Provider Practices | — | inferred |
| `provider_supervision_cf` | Provider Supervision | — | inferred |
| `provider_teams_cf` | Provider Teams | — | inferred |
| `proxy_access_cf` | Proxy Access Management | — | inferred |
| `psoriasis_management_cf` | Psoriasis / Psoriatic Arthritis Management Visit | — | inferred |
| `psoriatic_arthritis_cf` | Psoriatic Arthritis (PsA) Management Visit | — | inferred |
| `psychiatric_evaluation_cf` | Psychiatric Evaluation (Initial) | — | inferred |
| `psychiatry_addiction_medicine_cf` | Psychiatry: Addiction Medicine Substance Use Disorder — Buprenorphine Methadone Naltrexone; Alcohol Opioid Cannabis; AUDIT DAST CAGE Screening; Motivational Interviewing; Withdrawal Management | — | inferred |
| `psychiatry_adhd_adult_cf` | Psychiatry: Adult ADHD — Stimulant Optimization (Amphetamine vs. Methylphenidate), Atomoxetine, Viloxazine, Bupropion, and Comorbidity Management | — | inferred |
| `psychiatry_adhd_cf` | Psychiatry: ADHD — DSM-5 Inattentive Hyperactive Combined; Conners Rating Scale; Methylphenidate Amphetamine Stimulant; Atomoxetine SNRI Non-Stimulant; Viloxazine; Guanfacine Clonidine Alpha-2; CVS Screen BP; Adult ADHD; Substance Use Screen | — | inferred |
| `psychiatry_adhd_management_cf` | Psychiatry: ADHD — Stimulants Methylphenidate/Amphetamine; Atomoxetine/Viloxazine NRI; Guanfacine/Clonidine Alpha-2; Behavior Therapy Under Age 6; SUD Precautions; CV Monitoring; DSM-5 5+ Symptoms Under Age 12 | — | inferred |
| `psychiatry_adult_adhd_cf` | Psychiatry: Adult ADHD DSM-5 Methylphenidate — Amphetamine Atomoxetine Viloxazine; Guanfacine Clonidine; Conners Rating Cardiovascular Monitoring | — | inferred |
| `psychiatry_adult_adhd_management_cf` | Psychiatry: Adult ADHD Management — Stimulant Atomoxetine Viloxazine Bupropion; ASRS Inattention Hyperactivity Impulsivity; Executive Function Cardiovascular | — | inferred |
| `psychiatry_alcohol_use_disorder_cf` | Psychiatry: Alcohol Use Disorder AUD DSM-5 AUDIT-C — Naltrexone Vivitrol; Acamprosate; Disulfiram; CIWA-Ar Detox Benzodiazepine Lorazepam; Thiamine; Gabapentin; Brief Intervention FRAMES; ASAM Levels | — | inferred |
| `psychiatry_anxiety_disorders_cf` | Psychiatry: Anxiety Disorders — GAD7 Score; GAD SSRI SNRI First-Line; Buspirone; Panic Disorder Benzodiazepine Short-Term; CBT First-Line; Social Anxiety; PTSD Sertraline Paroxetine Prazosin Nightmares; Prolonged Exposure; EMDR; Exposure Therapy | — | inferred |
| `psychiatry_bipolar_cf` | Psychiatry: Bipolar Disorder Management Visit | — | inferred |
| `psychiatry_bipolar_disorder_cf` | Psychiatry: Bipolar Disorder I II Rapid Cycling — Lithium Valproate Lamotrigine; Quetiapine Olanzapine Cariprazine Lurasidone; Suicide Risk Teratogenicity Pregnancy | — | inferred |
| `psychiatry_bipolar_spectrum_cf` | Psychiatry: Bipolar Spectrum Disorders — DSM-5-TR Manic Episode Criteria, Lithium vs. Valproate vs. Quetiapine, Lamotrigine for Bipolar Depression, and Metabolic Monitoring | — | inferred |
| `psychiatry_board_cf` | Psychiatry Board (default) | Psychiatry launch board. Reads the live form repository and lists the 41 Psychiatry forms. Pick a different specialty from the dropdown, narrow wit... | measured |
| `psychiatry_borderline_pd_cf` | Psychiatry: Borderline Personality Disorder BPD — Identity Disturbance; Impulsivity Self-Harm; DBT Dialectical Behavior Therapy; Splitting Idealization Devaluation; Mood Instability | — | inferred |
| `psychiatry_borderline_personality_disorder_cf` | Psychiatry: Borderline Personality Disorder — DSM-5 5/9 Criteria, Emotional Dysregulation, DBT Gold Standard, MBT/TFP/GPM Psychotherapies, and Pharmacotherapy (Lamotrigine/Mood Stabilizers/Atypical Antipsychotics, Avoid Benzos) | — | inferred |
| `psychiatry_cf` | Psychiatry (default) | Psychiatry clinic assessments: full Mental Status Exam (MSE — appearance/behavior/speech/mood/affect/thought process+content/perceptual disturban... | measured |
| `psychiatry_depression_mdd_cf` | Psychiatry: Major Depressive Disorder — PHQ-9; SSRI Sertraline Escitalopram; SNRI Venlafaxine; Bupropion; Mirtazapine; Augmentation Aripiprazole Lithium; Esketamine TMS ECT; STAR*D; Suicide C-SSRS | — | inferred |
| `psychiatry_eating_disorder_cf` | Psychiatry: Eating Disorder Management — Anorexia Bulimia ARFID BMI; Refeeding Syndrome Medical Stability; CBT-E Motivational Interviewing | — | inferred |
| `psychiatry_eating_disorders_cf` | Psychiatry: Eating Disorders AN BN BED — Anorexia Bulimia Binge Eating CBT-E; FBT MANTRA Olanzapine Fluoxetine; Lisdexamfetamine Medical Stabilization Refeeding | — | inferred |
| `psychiatry_eating_disorders_depth_cf` | Psychiatry: Eating Disorders — Anorexia Nervosa Medical Complications and Renourishment (Refeeding Syndrome), Bulimia Nervosa CBT-BN Evidence, ARFID DSM-5, and Binge Eating Disorder Lisdexamfetamine (Vyvanse) | — | inferred |
| `psychiatry_evaluation_cf` | Psychiatry Evaluation / Psychopharmacology Note | — | inferred |
| `psychiatry_gender_dysphoria_cf` | Psychiatry/Endocrinology: Gender Dysphoria and Gender-Affirming Care — DSM-5-TR Criteria, Pubertal Suppression (GnRH Analogues Tanner 2), Feminizing/Masculinizing Hormones (Estradiol/Testosterone), Surgical Affirmation, and Comorbid Mental Health | — | inferred |
| `psychiatry_inpatient_admission_cf` | Psychiatry: Inpatient Admission Assessment | — | inferred |
| `psychiatry_ocd_cf` | Psychiatry: Obsessive-Compulsive Disorder OCD DSM-5 — ERP CBT; SSRI Fluvoxamine Sertraline Fluoxetine High-Dose; Clomipramine; TMS FDA 2018; DBS; PANDAS; Y-BOCS; Insight Specifiers; Augmentation Risperidone | — | inferred |
| `psychiatry_ocd_management_cf` | Psychiatry: OCD Management — ERP CBT Fluvoxamine Clomipramine SSRI; TMS DBS Augmentation Rituals; Obsessions Compulsions Y-BOCS Yale | — | inferred |
| `psychiatry_ocd_treatment_cf` | Psychiatry: OCD Treatment — ERP Therapy, Serotonin Dose Escalation (Clomipramine), Augmentation with Antipsychotics, Deep Brain Stimulation, and PANDAS/PANS | — | inferred |
| `psychiatry_opioid_use_disorder_cf` | Psychiatry: Opioid Use Disorder — MOUD Buprenorphine/Naloxone Suboxone X-Waiver Removed; Methadone OTP Daily; Naltrexone Vivitrol Monthly No Dependence; Naloxone Narcan Overdose Reversal; COWS Withdrawal; Fentanyl Test Strips; Neonatal OAS; PDMP Check | — | inferred |
| `psychiatry_oud_cf` | Psychiatry: Opioid Use Disorder OUD MOUD — Buprenorphine-Naloxone Suboxone; Methadone OTP; Naltrexone Vivitrol; COWS Withdrawal; Naloxone Overdose; PDMP Fentanyl Xylazine; DSM-5 Criteria | — | inferred |
| `psychiatry_personality_disorders_cf` | Psychiatry: Personality Disorders — BPD DBT, Cluster B Patterns, Narcissistic/Antisocial, Schema Therapy, and Mentalization-Based Treatment | — | inferred |
| `psychiatry_pmdd_cf` | Psychiatry: PMDD and Premenstrual Syndrome — DSM-5 Luteal Phase Symptoms; Irritability Depressed Mood Anxiety Bloating; SSRIs First-Line Continuous or Luteal-Phase Dosing; OCP Drospirenone/EE Yaz; GnRH Agonist Leuprolide Severe; Calcium Vitamin B6; CBT | — | inferred |
| `psychiatry_postpartum_depression_cf` | Psychiatry/OB: Postpartum Depression Perinatal Mental Health — Edinburgh EPDS; Brexanolone Zuranolone; SSRIs Breastfeeding Safe; Postpartum Psychosis; MDD Bipolar Delivery Risk; Lithium Monitoring; Infanticide Risk; Baby Blues vs PPD | — | inferred |
| `psychiatry_psychosis_first_episode_cf` | Psychiatry: First Episode Psychosis — Assessment and Treatment | — | inferred |
| `psychiatry_ptsd_cf` | Psychiatry: PTSD Post-Traumatic Stress Disorder DSM-5 — CPT Cognitive Processing; PE Prolonged Exposure; EMDR; Sertraline Paroxetine Venlafaxine; Prazosin Nightmares; MDMA-Assisted Therapy; Propranolol; Criterion A | — | inferred |
| `psychiatry_ptsd_management_cf` | Psychiatry: Post-Traumatic Stress Disorder Management — PCL-5 CAPS Hyperarousal Avoidance; PE CPT EMDR Trauma Therapy; Prazosin SSRI Nightmare | — | inferred |
| `psychiatry_ptsd_treatment_cf` | Psychiatry: PTSD — PCL-5 Assessment, Trauma-Focused Psychotherapy, and Pharmacotherapy | — | inferred |
| `psychiatry_schizophrenia_cf` | Psychiatry: Schizophrenia Psychosis Positive Negative Symptoms — Haloperidol Perphenazine CATIE FGA; Clozapine CATIE TRS; Olanzapine Risperidone Aripiprazole SGA; LAI Paliperidone; TD Valbenazine AIMS; Metabolic Monitor; CYP1A2 | — | inferred |
| `psychiatry_schizophrenia_clozapine_cf` | Psychiatry: Schizophrenia — LAI Antipsychotics, Clozapine REMS Protocol, Treatment-Resistant Diagnosis, and Metabolic Monitoring | — | inferred |
| `psychiatry_schizophrenia_management_cf` | Psychiatry: Schizophrenia and Schizoaffective — PANSS LAI Clozapine Metabolic Monitoring; Positive Negative Cognitive Symptoms; Tardive Dyskinesia AIMS | — | inferred |
| `psychiatry_schizophrenia_treatment_resistant_cf` | Psychiatry: Treatment-Resistant Schizophrenia — Failure of 2+ Antipsychotics, Clozapine Only Evidence-Based TRS Treatment (REMS ANC Monitoring), Augmentation Strategies, and Long-Acting Injectable LAI for Adherence | — | inferred |
| `psychiatry_suicide_risk_assessment_cf` | Psychiatry: Suicide Risk Assessment and Safety Planning | — | inferred |
| `psychiatry_treatment_resistant_depression_cf` | Psychiatry: Treatment-Resistant Depression — Augmentation Strategies, Esketamine Protocol, ECT, TMS, and MAOIs as Last Resort | — | inferred |
| `ptsd_assessment_cf` | PTSD Assessment | — | inferred |
| `pulmonary_hypertension_cf` | Pulmonary Hypertension Management | — | inferred |
| `pulmonary_rehab_cf` | Pulmonary Rehab (default) | Pulmonary rehabilitation program enrollments and treatment sessions for COPD, asthma, ILD, and post-COVID respiratory conditions. | measured |
| `pulmonology_alpha1_antitrypsin_cf` | Pulmonology: Alpha-1 Antitrypsin Deficiency AATD — ZZ MZ Genotype PI*Z; Augmentation Therapy Prolastin Zemaira; COPD Emphysema Panacinar Basilar; Liver Cirrhosis Neonatal Cholestasis; Smoking Cessation; FEV1 Decline; HRCT Air Trapping | — | inferred |
| `pulmonology_ards_management_cf` | Pulmonology: ARDS Berlin Definition Critical Care — LTVV ARMA Prone PROSEVA NMB ACURASYS DEXA-ARDS; Fluid FACTT VV-ECMO EOLIA COVID Dexamethasone; Recruitment Maneuver Vasopressors PEEP Driving | — | inferred |
| `pulmonology_asthma_biologics_cf` | Pulmonology: Asthma Step Therapy and Biologics — Dupilumab Mepolizumab Benralizumab FeNO; ICS LABA Tezepelumab GINA Steps; Omalizumab Azithromycin AERD Samter | — | inferred |
| `pulmonology_asthma_biologics_depth_cf` | Pulmonology: Severe Asthma Biologics — Dupilumab, Tezepelumab, Mepolizumab, Benralizumab, Omalizumab — Phenotyping, Biomarkers, and Step 5 Algorithm | — | inferred |
| `pulmonology_asthma_cf` | Pulmonology: Asthma — GINA Stepped Care ICS Step 2; LABA Add Step 3; Medium-High ICS Step 4; Biologic Anti-IL5 Mepolizumab Benralizumab; Anti-IL4 Dupilumab; Omalizumab Anti-IgE; Tezepelumab TSLP; FeNO Eosinophil Phenotype; Spirometry Reversibility | — | inferred |
| `pulmonology_asthma_management_cf` | Pulmonology: Asthma GINA Steps ICS LABA SMART FeNO EOS — Omalizumab EXTRA Mepolizumab DREAM Benralizumab SIROCCO; Dupilumab QUEST IL-4 IL-13 Tezepelumab NAVIGATOR TSLP; Bronchial Thermoplasty OCS-Sparing ACT Score Tiotropium | — | inferred |
| `pulmonology_board_cf` | Pulmonology Board (default) | Pulmonology launch board. Reads the live form repository and lists the 42 Pulmonology forms. Pick a different specialty from the dropdown, narrow w... | measured |
| `pulmonology_bronchiectasis_cf` | Pulmonology: Bronchiectasis Non-CF HRCT Airway Clearance — Azithromycin Long-Term; Tobramycin Inhaled ORBIT; Ciprofloxacin DPI; Hypertonic Saline 7%; P. aeruginosa; Exacerbations; MAC Avium; BEIS FACED Score | — | inferred |
| `pulmonology_bronchiectasis_non_cf_depth_cf` | Pulmonology: Non-CF Bronchiectasis — BSI and FACED Severity Scores, Etiology Workup (Idiopathic, Post-Infectious, PCD, NTM, Immunodeficiency), Airway Clearance, Macrolide Maintenance (Azithromycin EMBRACE/BAT/BLESS RCTs), and Inhaled Antibiotics | — | inferred |
| `pulmonology_cf` | Pulmonology (default) | Pulmonology: COPD/asthma assessments (CAT/mMRC/GOLD/GINA), PFT/spirometry results (FVC/FEV1/DLCO), asthma action plans (green/yellow/red zones), ox... | measured |
| `pulmonology_copd_cf` | Pulmonology: COPD — GOLD Stage FEV1/FVC Under 0.70 Post-BD; GOLD A-D ABE Groups; LAMA LABA Triple ICS; Exacerbation Azithromycin; Roflumilast PDE4; Endobronchial Valve Emphysema; Lung Volume Reduction; Dupilumab Eosinophil; Pulmonary Rehab | — | inferred |
| `pulmonology_copd_exacerbation_cf` | Pulmonology: COPD — GOLD Staging, AECOPD Management, Triple Therapy (ICS/LABA/LAMA), Roflumilast, and Non-Invasive Ventilation Protocol | — | inferred |
| `pulmonology_copd_exacerbation_prevention_cf` | Pulmonology: COPD Exacerbation Prevention — LAMA LABA ICS Triple Therapy Gold; Azithromycin Roflumilast Eosinophil; Rehab Vaccination Exacerbation Risk | — | inferred |
| `pulmonology_copd_gold2024_cf` | Pulmonology: COPD GOLD 2024 FEV1 Spirometry Emphysema — LAMA LABA ICS Triple Therapy IMPACT ETHOS; Dupilumab BOREAS Eosinophil; Azithromycin Roflumilast; LTOT Oxygen; NPPV; Rehab; LVRS BTVA Endobronchial Valve | — | inferred |
| `pulmonology_copd_management_cf` | Pulmonology: COPD GOLD 2023 FEV1/FVC Below 0.70 — Tiotropium UPLIFT LAMA; LABA+ICS LABA+LAMA Triple IMPACT; Roflumilast Azithromycin AECOPD Prednisone 40mg x5d; LVRS NETT Alpha-1 Antitrypsin Augmentation Endobronchial | — | inferred |
| `pulmonology_hypersensitivity_pneumonitis_cf` | Pulmonology: Hypersensitivity Pneumonitis HP — Bird Fancier Farmer Lung; Avoidance Antigen; Corticosteroid; Chronic Fibrosis UIP; BAL Lymphocytosis; IgG Precipitins Serum | — | inferred |
| `pulmonology_idiopathic_pulmonary_fibrosis_cf` | Pulmonology: Idiopathic Pulmonary Fibrosis — UIP Pattern HRCT Honeycombing/Traction Bronchiectasis, Nintedanib/Pirfenidone Antifibrotics Slow Decline 50%, Lung Transplant Definitive, 6MWT Decline Prognostic, and Avoid Immunosuppression | — | inferred |
| `pulmonology_ild_ctd_cf` | Pulmonology: Interstitial Lung Disease ILD Non-UIP — NSIP COP DIP Sarcoid; Mycophenolate Azathioprine Prednisone; Connective Tissue Disease CTD-ILD; Rituximab Antifibrotic | — | inferred |
| `pulmonology_ild_ipf_cf` | Pulmonology: Interstitial Lung Disease ILD IPF — UIP Honeycombing HRCT; Nintedanib Pirfenidone Anti-Fibrotic; Lung Transplant Referral; BAL Biopsy; Connective Tissue CTILD; Hypersensitivity Pneumonitis HP; NSIP DIP COP; Autoimmune Screen ANA | — | inferred |
| `pulmonology_ild_ipf_management_cf` | Pulmonology: Interstitial Lung Disease ILD IPF UIP HRCT — Nintedanib INPULSIS; Pirfenidone ASCEND; Antifibrotic FVC; CTD-ILD SENSCIS SSc; Hypersensitivity Pneumonitis; GAP Model DLCO 6MWT Lung Transplant Single Bilateral | — | inferred |
| `pulmonology_ild_management_cf` | Pulmonology: Interstitial Lung Disease — IPF Nintedanib Pirfenidone Antifibrotic; HRCT Honeycombing UIP NSIP; FVC DLCO Oxygen Transplant | — | inferred |
| `pulmonology_interstitial_lung_disease_cf` | Pulmonology: Interstitial Lung Disease — Diagnosis and Management | — | inferred |
| `pulmonology_interstitial_lung_disease_depth_cf` | Pulmonology: Interstitial Lung Disease — UIP/NSIP Pattern on HRCT, Antifibrotic Therapy, Acute Exacerbation of IPF, and Hypersensitivity Pneumonitis | — | inferred |
| `pulmonology_ipf_cf` | Pulmonology: IPF Interstitial Lung Disease — UIP HRCT Pattern; FVC DLCO Decline; Nintedanib Pirfenidone; Antifibrotic GAP Score; Lung Transplant | — | inferred |
| `pulmonology_ipf_management_cf` | Pulmonology: Idiopathic Pulmonary Fibrosis IPF ILD — Nintedanib INPULSIS Pirfenidone ASCEND CAPACITY; UIP HRCT Honeycombing GAP Model Oxygen Transplant; ATS ERS JRS ALAT ILD-GAP MDD Telomere TGF-beta | — | inferred |
| `pulmonology_lung_cancer_staging_cf` | Pulmonology: Lung Cancer — Staging and Biomarker-Guided Treatment | — | inferred |
| `pulmonology_niv_respiratory_failure_cf` | Pulmonology: Non-Invasive Ventilation Respiratory Failure — BiPAP AVAPS CPAP OHS COPD Hypercapnia; Obesity Hypoventilation Neuromuscular ALS; Titration Compliance AHI Residual Sleep Apnea | — | inferred |
| `pulmonology_obstructive_sleep_apnea_cf` | Pulmonology: Obstructive Sleep Apnea OSA AHI CPAP BiPAP — PSG Polysomnography HSAT; APAP Oral Appliance UPPP; Inspire Hypoglossal STAR Trial; Adaptive Servo-Ventilation CSB; Weight Loss GLP-1; Positional | — | inferred |
| `pulmonology_osa_cf` | Pulmonology: Obstructive Sleep Apnea OSA — AHI STOP-BANG Polysomnography; CPAP; Mandibular Advancement Device; UPPP Positional Bariatric Weight | — | inferred |
| `pulmonology_pah_cf` | Pulmonology: Pulmonary Arterial Hypertension PAH Group 1 — Ambrisentan Macitentan ERA; Sildenafil Tadalafil PDE5; Riociguat Selexipag; Epoprostenol Prostanoid; RHC mPAP Above 20; PCWP Below 15; 6MWT | — | inferred |
| `pulmonology_pft_interpretation_cf` | Pulmonology: Pulmonary Function Test Interpretation — Spirometry DLCO; Obstructive Restrictive Mixed Pattern; Severity Grading Reversibility | — | inferred |
| `pulmonology_pleural_disease_cf` | Pulmonology: Pleural Diseases — Exudate vs. Transudate Light Criteria, Malignant Pleural Effusion, Empyema Staging, Mesothelioma, and Pleural Procedures | — | inferred |
| `pulmonology_pulmonary_arterial_hypertension_cf` | Pulmonology: Pulmonary Arterial Hypertension PAH WHO Group1 — Ambrisentan+Tadalafil AMBITION; Bosentan Macitentan ERA; Selexipag GRIPHON; Sotatercept STELLAR ActRIIA; IV Epoprostenol Treprostinil WHO FC Riociguat sGC | — | inferred |
| `pulmonology_pulmonary_embolism_cf` | Pulmonology: Pulmonary Embolism PE — Wells Score PERC Rule; CT PE Angiography V/Q Scan; Heparin LMWH Rivaroxaban Apixaban; Thrombolysis Alteplase; Embolectomy Catheter-Directed; DVT Provoked Unprovoked; CTEPH; RV Strain Troponin BNP | — | inferred |
| `pulmonology_pulmonary_embolism_massive_cf` | Pulmonology: Massive and Submassive PE — PESI Score, Thrombolysis Criteria, and PERT Protocol | — | inferred |
| `pulmonology_pulmonary_hypertension_cf` | Pulmonology: Pulmonary Arterial Hypertension PAH WHO FC — ERA Bosentan Ambrisentan Macitentan; PDE5 Sildenafil Tadalafil; sGC Riociguat; Selexipag GRIPHON; Epoprostenol Treprostinil Iloprost; RHC | — | inferred |
| `pulmonology_sarcoidosis_cf` | Pulmonology: Sarcoidosis Systemic Granulomatous — Non-Caseating Granulomas; ACE Level; Prednisone Methotrexate Hydroxychloroquine; Infliximab Refractory; Lofgren Syndrome; Cardiac Sarcoid VT Pacemaker; Neurosarcoid | — | inferred |
| `pulmonology_sarcoidosis_depth_cf` | Pulmonology: Sarcoidosis — Scadding Radiographic Stages I-IV, Granuloma Pathogenesis, Spontaneous Remission vs. Chronic, Corticosteroid Indications, Steroid-Sparing MTX/Azathioprine, Refractory Infliximab, and Extrapulmonary Manifestations | — | inferred |
| `pulmonology_severe_asthma_biologics_cf` | Pulmonology: Severe Asthma Biologics — Type 2 (Eosinophilic/Allergic) vs. Non-T2; Dupilumab (IL-4/13); Mepolizumab; Benralizumab (IL-5/5R); Tezepelumab (TSLP All-Comers); Omalizumab IgE; Step 5-6 Add-On; Oral Steroid Sparing | — | inferred |
| `pulmonology_severe_asthma_cf` | Pulmonology: Severe Asthma GINA 2024 Biologic Therapy — Omalizumab Anti-IgE INNOVATE; Mepolizumab IL-5 MENSA; Benralizumab SIROCCO; Dupilumab IL-4Ra QUEST; Tezepelumab TSLP NAVIGATOR; FeNO T2-High T2-Low Eosinophil | — | inferred |
| `pulmonology_sleep_apnea_cf` | Pulmonology: Obstructive Sleep Apnea OSA — AHI Apnea Hypopnea Index; CPAP BiPAP Titration; Polysomnography PSG; Epworth Sleepiness Scale; Obesity Hypoventilation; Mandibular Advancement; Uvulopalatopharyngoplasty UPPP; Nasal Surgeries Weight Loss | — | inferred |
| `pulmonology_sleep_disorders_cf` | Pulmonology: Sleep Disorders — OSA Polysomnography AHI Over 5; CPAP BiPAP APAP; Epworth Sleepiness Scale; Insomnia CBTI First-Line; Zolpidem Eszopiclone; Suvorexant Lemborexant Orexin Antagonist; Melatonin; Narcolepsy Modafinil Sodium Oxybate | — | inferred |
| `pulmonology_visit_cf` | Pulmonology Follow-up Visit | — | inferred |
| `quality_board_cf` | Quality Board (default) | Quality launch board. Reads the live form repository and lists the 6 Quality forms. Pick a different specialty from the dropdown, narrow with the c... | measured |
| `quality_improvement_cf` | Practice Quality Improvement (QI) Initiative | — | inferred |
| `quality_measure_cf` | Quality Measure Tracking (HEDIS / UDS) | — | inferred |
| `quality_measures_cf` | Quality Measures (default) | HEDIS/CMS quality measures dashboard. Live: /api/quality-measures?practiceId={practiceId}. Supports CMS110, CMS122, CMS130, CMS131, CMS165 etc. Dri... | measured |
| `quality_measures_hedis_star_cf` | Quality Measures: HEDIS and Star Ratings Tracker — Colorectal Breast Cervical Cancer Screens; DM HbA1c BP; Gaps Closed | — | inferred |
| `radiation_oncology_board_cf` | Radiation Oncology Board (default) | Radiation Oncology launch board. Reads the live form repository and lists the 6 Radiation Oncology forms. Pick a different specialty from the dropd... | measured |
| `radiation_oncology_consultation_cf` | Radiation Oncology: Consultation and Treatment Planning | — | inferred |
| `radiation_oncology_followup_cf` | Radiation Oncology: On-Treatment and Post-Treatment Follow-Up | — | inferred |
| `radiation_oncology_treatment_planning_cf` | Radiation Oncology: Treatment Planning Simulation Note | — | inferred |
| `radiology_board_cf` | Radiology Board (default) | Radiology launch board. Reads the live form repository and lists the 5 Radiology forms. Pick a different specialty from the dropdown, narrow with t... | measured |
| `radiology_results_cf` | Radiology / Imaging Results Review | — | inferred |
| `rapid_response_note_cf` | Rapid Response / Code Note | — | inferred |
| `rcm_board_cf` | RCM Board (default) | RCM launch board. Reads the live form repository and lists the 34 RCM forms. Pick a different specialty from the dropdown, narrow with the chips, t... | measured |
| `recall_list_cf` | Patient Recall List | Active recall list (not the registry). Tracks patients due for follow-up, overdue labs, or recall after procedure. GET /api/recall-list?practiceId=... | measured |
| `recall_registry_cf` | Recall Registry | — | inferred |
| `reconciliation_cf` | Reconciliation | — | inferred |
| `record_locks_cf` | Record Locks (default) | Record Locks CF (ECW parity migration). Practice-scoped register over /api/record-locks (zero-deploy). Sort, per-column filters, CSV. [HIDDEN from ... | measured |
| `records_release_cf` | Medical Records Release | — | inferred |
| `recurrent_pregnancy_loss_cf` | Recurrent Pregnancy Loss (RPL) Evaluation | — | inferred |
| `reference_board_cf` | Reference Board (default) | Reference launch board. Reads the live form repository and lists the 17 Reference forms. Pick a different specialty from the dropdown, narrow with ... | measured |
| `reference_cf` | Billing Reference Codes (CARC/RARC) | — | inferred |
| `reference_coding_search_cf` | Coding Reference Search | — | inferred |
| `reference_cpt_stats_cf` | CPT Code Stats | — | inferred |
| `reference_cpt_upload_cf` | CPT Reference Upload | — | inferred |
| `reference_icd10_stats_cf` | ICD-10 Code Stats | — | inferred |
| `reference_icd10_upload_cf` | ICD-10 Reference Upload | — | inferred |
| `reference_medications_populate_rxnorm_cf` | Populate Medications from RxNorm | — | inferred |
| `reference_medications_search_cf` | Medication Reference Search | — | inferred |
| `reference_medications_stats_cf` | Medication Code Stats | — | inferred |
| `reference_medications_upload_cf` | Medication Reference Upload | — | inferred |
| `referral_cf` | Referrals | — | inferred |
| `referral_detail_cf` | Referral Details | — | inferred |
| `referral_detail_extensions_cf` | Referral Detail Extensions | — | inferred |
| `referral_details_cf` | Referral Details | — | inferred |
| `referral_directory_cf` | Referring Provider Directory | ECW-RF-2: Searchable referring-provider directory. GET /api/referral-directory (UNION referring_providers + internal referring providers). Text sea... | measured |
| `referral_orders_cf` | Referral Orders | — | inferred |
| `referrals_cf` | Referrals (default) | ReferralsCF v1 (ECW theme 2, ECW-RF-1..10): patient referrals to specialists/procedures with authorization tracking. Full-stack - new referrals tab... | measured |
| `referrals_wq_cf` | Referrals Work Queue | — | inferred |
| `referral_tracking_cf` | Specialist Referral Tracking | Outbound referral lifecycle tracking (distinct from referrals-default which is the order). Tracks auth, scheduling, and results receipt. GET /api/r... | measured |
| `referring_providers_cf` | Referring Providers | — | inferred |
| `remittance_cf` | Remittance Batches | RemittanceCF v1 (legacy remittance.html replacement): ERA/remittance payment batches. Read-first over GET /api/remittance (data.batches). v2: post-... | measured |
| `remote_monitoring_cf` | Remote Patient Monitoring (RPM) | — | inferred |
| `remote_patient_monitoring_cf` | Remote Patient Monitoring (RPM) Enrollment & Review | — | inferred |
| `renal_diet_counseling_cf` | Renal Diet Counseling (CKD / Dialysis) | — | inferred |
| `reports_cf` | Analytics Reports | — | inferred |
| `reproductive_endocrinology_art_cf` | Reproductive Endocrinology: ART Cycle — IUI and IVF | — | inferred |
| `reproductive_endocrinology_cf` | Reproductive Endocrinology and Infertility | Reproductive Endocrinology & Infertility (REI): rei_evals (eval date; provider; referral reason UNEXPLAINED/ANOVULATION/PCOS/DOR/TUBAL/MALE_FACTOR/... | measured |
| `reproductive_endocrinology_ivf_cf` | Reproductive Endocrinology: IVF Protocol — Ovarian Stimulation, OHSS Risk, and Embryo Transfer | — | inferred |
| `reproductive_ivf_cf` | Reproductive Medicine: IVF Fertility Treatment — Ovarian Reserve AMH FSH; Gonadotropin Stimulation; Oocyte Retrieval Embryo Transfer; ICSI PGT-A; FET Cryopreservation | — | inferred |
| `reproductive_male_infertility_cf` | Reproductive Medicine: Male Infertility Semen Analysis — Azoospermia Oligospermia; FSH LH Testosterone; Varicocele TESE MESA; Klinefelter Y-deletion; ICSI Donor Sperm | — | inferred |
| `reproductive_medicine_board_cf` | Reproductive Medicine Board (default) | Reproductive Medicine launch board. Reads the live form repository and lists the 9 Reproductive Medicine forms. Pick a different specialty from the... | measured |
| `reproductive_recurrent_pregnancy_loss_cf` | Reproductive Medicine: Recurrent Pregnancy Loss RPL — Antiphospholipid Syndrome; Thrombophilia MTHFR; Chromosomal Karyotype; Uterine Anatomy; Progesterone Heparin Aspirin | — | inferred |
| `required_fields_cf` | Required Field Policy | — | inferred |
| `resource_cf` | Resource (default) | ResourceCF v1: manage calendar resource blocks (rooms/equipment reserved or unavailable for a time window) over /api/appointments/resource-blocks (... | measured |
| `restless_legs_cf` | Restless Legs Syndrome (RLS) / Willis-Ekbom Disease Management | — | inferred |
| `result_charge_rules_cf` | Result Charge Rules | — | inferred |
| `results_review_cf` | Results Review | — | inferred |
| `retinal_disease_cf` | Retinal Disease Management | — | inferred |
| `rheumatology_aav_vasculitis_cf` | Rheumatology: Vasculitis AAV ANCA GPA MPA EGPA — PR3 MPO; Cyclophosphamide Rituximab; Avacopan C5a; Azathioprine MMF; PLEX Renal Pulmonary Hemorrhage | — | inferred |
| `rheumatology_adult_still_disease_cf` | Rheumatology: Adult-Onset Still Disease (AOSD) — Ferritin Cascade, IL-1/IL-6 Inhibitors, MAS Overlap, and Systemic vs. Articular Predominant | — | inferred |
| `rheumatology_anca_vasculitis_cf` | Rheumatology: ANCA Vasculitis GPA MPA EGPA PR3 MPO — Rituximab RAVE vs Cyclophosphamide; Avacopan ADVOCATE; MAINRITSAN Maintenance; Crescentic GN Plasma Exchange; Azathioprine MMF; EULAR; Pulmonary Renal Sinusitis ENT | — | inferred |
| `rheumatology_ankylosing_spondylitis_cf` | Rheumatology: Ankylosing Spondylitis AxSpA HLA-B27 MRI — Secukinumab MEASURE-1 IL-17A; Ixekizumab COAST-V; Upadacitinib SELECT-AXIS; Bimekizumab BE-MOBILE; Anti-TNF Adalimumab Golimumab RAPID-axSpA ASDAS BASDAI | — | inferred |
| `rheumatology_antisynthetase_syndrome_cf` | Rheumatology: Antisynthetase Syndrome — Anti-Jo1/PL-7/PL-12/EJ/OJ Antibodies, Inflammatory Myopathy + ILD (Most Morbid) + Arthritis + Mechanics Hands + Raynaud, High-Dose Steroids, Mycophenolate/Azathioprine for ILD, Rituximab for Refractory | — | inferred |
| `rheumatology_aosd_mas_cf` | Rheumatology: Adult Onset Still Disease AOSD MAS — Quotidian Fever Ferritin HLH; Canakinumab IL-1; Tocilizumab IL-6; Anakinra Siltuximab | — | inferred |
| `rheumatology_axial_spondyloarthritis_cf` | Rheumatology: Axial Spondyloarthritis AS axSpA HLA-B27 — ASAS Criteria BASDAI BASFI; NSAIDs First-Line; TNFi Etanercept Adalimumab Certolizumab Golimumab; IL-17 Secukinumab Ixekizumab; JAK Upadacitinib; nr-axSpA | — | inferred |
| `rheumatology_axspa_as_cf` | Rheumatology: Axial SpA Ankylosing Spondylitis AS — Secukinumab MEASURE Ixekizumab COAST TNF; Adalimumab Tofacitinib JAK BASDAI ASDAS MRI; HLA-B27 Sacroiliitis NSAIDs nr-axSpA Bimekizumab | — | inferred |
| `rheumatology_axspa_management_cf` | Rheumatology: Axial Spondyloarthropathy Management — BASDAI ASDAS MRI Sacroiliitis; NSAIDs IL-17 TNF Inhibitor; HLA-B27 Uveitis Enthesitis | — | inferred |
| `rheumatology_board_cf` | Rheumatology Board (default) | Rheumatology launch board. Reads the live form repository and lists the 51 Rheumatology forms. Pick a different specialty from the dropdown, narrow... | measured |
| `rheumatology_cf` | Rheumatology (default) | Rheumatology: disease activity scoring (DAS28/CDAI/SDAI/RAPID3/BASDAI/SLEDAI), 28-joint exam (SJC/TJC), biologic/DMARD infusion logs with pre-infus... | measured |
| `rheumatology_egpa_churg_strauss_cf` | Rheumatology: Eosinophilic Granulomatosis with Polyangiitis (EGPA/Churg-Strauss) — Asthma/Eosinophilia/Vasculitis Triad, ANCA 40% MPO+, Mepolizumab FDA 2021, Glucocorticoids Induction, and Mononeuritis Multiplex Hallmark | — | inferred |
| `rheumatology_fibromyalgia_cf` | Rheumatology: Fibromyalgia — ACR 2016 Criteria WPI SSS; Widespread Pain Central Sensitization; Sleep Dysfunction Fatigue Cognitive Fog; CBT Aerobic Exercise; Duloxetine Pregabalin Milnacipran; Opioid Avoidance; Multidisciplinary | — | inferred |
| `rheumatology_gca_management_cf` | Rheumatology: Giant Cell Arteritis Management — ESR CRP Temporal Artery Biopsy; Visual Loss Glucocorticoid Taper; Tocilizumab IL-6 GCA PMRI | — | inferred |
| `rheumatology_giant_cell_arteritis_pmr_cf` | Rheumatology: Giant Cell Arteritis and PMR — GCA Biopsy or PET; Prednisone 40-60 mg/day High-Dose; Tocilizumab GiACTA 50% Steroid-Free Remission; PMR Prednisone 15-20 mg; Vision Loss Feared Complication Treat Same Day | — | inferred |
| `rheumatology_gout_cf` | Rheumatology: Gout Hyperuricemia Crystal Arthropathy — Colchicine NSAIDs Steroids Acute; Allopurinol Febuxostat ULT; Uric Acid Monitoring; Tophi Renal Stones; Trigger Avoidance | — | inferred |
| `rheumatology_gout_crystal_cf` | Rheumatology: Gout Crystal Arthropathy Uric Acid XOI — Allopurinol Titration 100-800mg; Febuxostat CONFIRMS; Colchicine 1.2+0.6mg Acute; Pegloticase MIRROR IV; Probenecid Lesinurad; CPPD Pseudogout; Anakinra TLS | — | inferred |
| `rheumatology_gout_hyperuricemia_cf` | Rheumatology: Gout and Hyperuricemia — Monosodium Urate MSU Crystals; Allopurinol Febuxostat Pegloticase; Colchicine Indomethacin; Tophi; Uric Acid Under 6 mg/dL Target | — | inferred |
| `rheumatology_gout_management_cf` | Rheumatology: Gout and Hyperuricemia Management — Allopurinol Febuxostat Pegloticase ULT; Colchicine NSAIDs Steroids Flare Tophi; Urate Target Lesinurad Probenecid CKD | — | inferred |
| `rheumatology_gout_tophaceous_cf` | Rheumatology: Tophaceous Gout — Urate-Lowering Therapy Management | — | inferred |
| `rheumatology_inflammatory_myopathy_cf` | Rheumatology: Inflammatory Myopathies PM DM IBM IMNM — Anti-Jo-1 MDA5 TIF1 NXP2 Mi-2 SAE MSA; Corticosteroids IVIG Rituximab ILD Calcinosis; Myositis Antibody Specific MAb Dermatomyositis Azathioprine | — | inferred |
| `rheumatology_inflammatory_myositis_cf` | Rheumatology: Inflammatory Myositis PM DM IMNM ASSD — Anti-Jo-1 MDA-5 SRP HMGCR ILD Screen; IVIG Rituximab Cyclophosphamide Tacrolimus; MRI EMG Muscle Biopsy Creatine Kinase | — | inferred |
| `rheumatology_lupus_nephritis_cf` | Rheumatology: Lupus Nephritis — ISN/RPS Class, Induction, and Belimumab/Voclosporin | — | inferred |
| `rheumatology_mixed_connective_tissue_disease_cf` | Rheumatology: Mixed Connective Tissue Disease — Anti-U1 RNP Required, Overlapping SLE/SSc/PM/RA Features, Raynaud 90%+, PAH Leading Mortality, Hydroxychloroquine Plus Organ-Targeted Therapy | — | inferred |
| `rheumatology_osteoarthritis_cf` | Rheumatology: Osteoarthritis — Exercise Weight Loss PT First; Topical Diclofenac Knee; NSAIDs Add PPI; Duloxetine Central; IA Corticosteroid Short-Term; TKR THA Failure Conservative; Avoid Long-Term Opioids | — | inferred |
| `rheumatology_pmr_depth_cf` | Rheumatology: Polymyalgia Rheumatica Depth — EULAR/ACR 2012 Classification Criteria, GCA Overlap (15-20%), Prednisone Taper Protocol, Refractory PMR Tocilizumab (GiACTA Extension), Bone Protection, and PMR vs. RA/Stiff Person Syndrome Differentiation | — | inferred |
| `rheumatology_pmr_gca_cf` | Rheumatology: PMR Giant Cell Arteritis GCA TAB — Tocilizumab Prednisone BSR ACR EULAR; Jaw Claudication Blindness; Sarilumab Temporal Artery Biopsy | — | inferred |
| `rheumatology_pmr_gca_management_cf` | Rheumatology: Polymyalgia Rheumatica PMR GCA — Tocilizumab GIACTA NEJM 2017 OS; Temporal Artery Biopsy ESR CRP Jaw Claudication Vision Loss; Prednisone 15-20mg PMR 40-60mg GCA MTX Steroid-Sparing | — | inferred |
| `rheumatology_psoriatic_arthritis_cf` | Rheumatology: Psoriatic Arthritis PsA CASPAR — Ixekizumab Secukinumab IL-17; Guselkumab; Upadacitinib Tofacitinib JAK; DAPSA MDA; Enthesitis Dactylitis Spondylitis; TNF Adalimumab | — | inferred |
| `rheumatology_reactive_arthritis_cf` | Rheumatology: Reactive Arthritis ReA HLA-B27 — Chlamydia Salmonella; NSAIDs; Sulfasalazine Azithromycin; TNF Inhibitors Enthesitis Eye | — | inferred |
| `rheumatology_relapsing_polychondritis_cf` | Rheumatology: Relapsing Polychondritis — McAdam Criteria, Auricular and Nasal Chondritis, Tracheobronchial Involvement (Most Dangerous), RPDAI Disease Activity, and Treatment (Dapsone, Steroids, Methotrexate, Infliximab, Tocilizumab) | — | inferred |
| `rheumatology_rheumatoid_arthritis_cf` | Rheumatology: Rheumatoid Arthritis — Symmetric Small Joint MCP PIP; Anti-CCP RF; ACR/EULAR 2010 Score; MTX DMARD Anchor; Anti-TNF Adalimumab Etanercept; JAK Baricitinib Upadacitinib; Abatacept CD28; Rituximab B-Cell; DAS28 Remission | — | inferred |
| `rheumatology_rheumatoid_arthritis_treat_to_target_cf` | Rheumatology: Rheumatoid Arthritis — Treat-to-Target and Biologic Management | — | inferred |
| `rheumatology_scleroderma_cf` | Rheumatology: Systemic Sclerosis Scleroderma SSc — Limited Diffuse CREST; Anti-Scl70 Anti-Centromere; Raynaud Bosentan Ambrisentan; ILD Nintedanib; Scleroderma Renal Crisis | — | inferred |
| `rheumatology_sjogrens_cf` | Rheumatology: Sjogren Syndrome Sicca Syndrome — Xerostomia Xerophthalmia; Anti-SSA Anti-SSB Antibodies; Pilocarpine Cevimeline; Lymphoma Surveillance; Hydroxychloroquine | — | inferred |
| `rheumatology_sjogrens_syndrome_cf` | Rheumatology: Sjogren Syndrome — Sicca Dry Eyes Mouth Xerophthalmia Xerostomia; Anti-Ro SSA Anti-La SSB; Schirmer Test Minor Salivary Biopsy; Lymphoma MALT B-Cell Risk; Extraglandular Renal Tubular Pulmonary; Hydroxychloroquine Pilocarpine | — | inferred |
| `rheumatology_sjogren_syndrome_cf` | Rheumatology: Sjogren Syndrome Primary Secondary Anti-SSA — Pilocarpine Salagen; Hydroxychloroquine; Rituximab; Dry Eye Keratoconjunctivitis Sicca; Dry Mouth; Schirmer Test; MALT Lymphoma Risk; Ianalumab | — | inferred |
| `rheumatology_sle_lupus_cf` | Rheumatology: SLE Lupus ACR EULAR 2019 ANA Anti-dsDNA — Hydroxychloroquine Plaquenil; Belimumab BLISS-52; Anifrolumab TULIP; Voclosporin AURORA Lupkynis; Nephritis MMF Cyclophosphamide; APS Pregnancy; GnRH | — | inferred |
| `rheumatology_sle_management_cf` | Rheumatology: Systemic Lupus Erythematosus SLE ANA — Belimumab BLISS Voclosporin AURORA Anifrolumab TULIP; Hydroxychloroquine MMF Cyclophosphamide Lupus Nephritis; Anti-dsDNA Anti-Sm ACR 2019 Criteria SLEDAI BILAG | — | inferred |
| `rheumatology_spondyloarthritis_cf` | Rheumatology: Spondyloarthritis SpA — Ankylosing Spondylitis AS HLA-B27; Psoriatic Arthritis PsA; Reactive Arthritis; IBD-Associated; BASDAI; MRI Sacroiliitis; TNF-Inhibitors IL-17 Secukinumab; NSAID; New York Criteria | — | inferred |
| `rheumatology_spondyloarthropathy_cf` | Rheumatology: Spondyloarthropathy SpA — Ankylosing Spondylitis HLA-B27; Axial pSpA nr-axSpA; TNF Inhibitor Secukinumab IL-17; BASDAI ASDAS; Reactive Arthritis Reiter; Sacroiliitis MRI STIR; Enteropathic Arthritis IBD; Enthesitis Uveitis | — | inferred |
| `rheumatology_systemic_sclerosis_cf` | Rheumatology: Systemic Sclerosis SSc Limited Diffuse — Anti-SCL70 Anticentromere; Iloprost Bosentan; Nintedanib Mycophenolate; Scleroderma Renal Crisis | — | inferred |
| `rheumatology_systemic_sclerosis_depth_cf` | Rheumatology: Systemic Sclerosis — Diffuse vs. Limited SSc, Anti-Scl-70/ACA Antibodies, Tocilizumab, Nintedanib for ILD, Scleroderma Renal Crisis, and Raynaud Management | — | inferred |
| `rheumatology_vasculitis_cf` | Rheumatology: Vasculitis GCA Takayasu GPA EGPA — ANCA MPO PR3; Cyclophosphamide Rituximab; Mepolizumab Avacopan; Temporal Artery Biopsy; Remission Maintenance | — | inferred |
| `rheumatology_vasculitis_gca_anca_cf` | Rheumatology: Vasculitis GCA ANCA GPA MPA EGPA Polyarteritis — Prednisone 40-60mg; Tocilizumab GIACTA; Rituximab RAVE; Cyclophosphamide; PR3 MPO ANCA ELISA; Temporal Artery Biopsy; Avacopan ADVOCATE; PAN HBV | — | inferred |
| `rheumatology_vasculitis_gca_gpa_cf` | Rheumatology: Vasculitis — Giant Cell Arteritis GCA; Polymyalgia Rheumatica PMR; Jaw Claudication; Temporal Biopsy; Tocilizumab; GPA Wegeners ANCA c-ANCA PR3; EGPA Churg-Strauss; MPA p-ANCA MPO; Cyclophosphamide Rituximab Avacopan | — | inferred |
| `rheumatology_vasculitis_large_vessel_cf` | Rheumatology: Large Vessel Vasculitis — Takayasu and GCA Differentiation, Imaging, and Biologics | — | inferred |
| `rheumatology_visit_cf` | Rheumatology Follow-up Visit | — | inferred |
| `rls_plmd_evaluation_cf` | Restless Legs Syndrome / PLMD Evaluation | — | inferred |
| `rosacea_management_cf` | Rosacea Management Visit | — | inferred |
| `rpm_alerts_cf` | RPM Alerts (default) | RPM threshold alerts dashboard. Live: /api/rpm/alerts. Filters: OPEN/ACKNOWLEDGED/RESOLVED by severity. Spans all enrollments. Resolve/Acknowledge ... | measured |
| `rpm_cf` | Remote Monitoring (default) | CMS Remote Patient Monitoring enrollments + readings + alerts. GET /api/rpm/enrollments?practiceId=&patientId=&status=&monitoringType= (itemsKey=en... | measured |
| `rpm_diabetes_cgm_review_cf` | Remote Patient Monitoring: Diabetes CGM Review — Glucose Trends Time in Range A1C; Hypoglycemia Patterns Adherence; Insulin Titration | — | inferred |
| `rpm_enrollment_cf` | RPM Enrollment (default) | Remote Patient Monitoring CF v1: RPM enrollment management with vital reading tracking and automated threshold alerts. CPT 99454 billing: 16 readin... | measured |
| `rpm_hypertension_review_cf` | Remote Patient Monitoring: Hypertension BP Review — Blood Pressure Trends Adherence; Target Organ Damage Lifestyle; Medication Titration | — | inferred |
| `rule_candidates_cf` | AI Rule Candidates | — | inferred |
| `rule_grammar_cf` | Rule Grammar | — | inferred |
| `rules_cf` | Billing Rules Reference | RulesCF v1 (legacy rules.html replacement): billing/coding rules (NCCI/MUE style - max units per CPT, effective dates). Read-first over GET /api/ru... | measured |
| `runtime_logs_cf` | Runtime Logs | — | inferred |
| `runtime_log_summary_cf` | Runtime Log Summary | — | inferred |
| `runtime_report_snapshots_cf` | Report Snapshots | — | inferred |
| `rx_prescribing_cf` | Rx Prescribing | — | inferred |
| `rx_provider_credentials_cf` | Rx Provider Credentials | — | inferred |
| `scan_queue_cf` | Document Scan Queue | — | inferred |
| `scheduled_reports_cf` | Scheduled Reports | — | inferred |
| `schedule_enhancements_cf` | Schedule Enhancements | — | inferred |
| `schedule_slot_config_cf` | Schedule Slot Configuration | — | inferred |
| `scheduling_board_cf` | Scheduling Board (default) | Scheduling launch board. Reads the live form repository and lists the 12 Scheduling forms. Pick a different specialty from the dropdown, narrow wit... | measured |
| `scheduling_cf` | Scheduling | — | inferred |
| `schizophrenia_management_cf` | Schizophrenia / Psychosis Management | — | inferred |
| `school_physical_cf` | School / Camp Physical Examination | — | inferred |
| `school_work_note_cf` | School / Work Note & Letters | School and work excuse/clearance notes. GET /api/school-work-notes?practiceId=&patientId=&noteType=&status=. POST creates DRAFT. PUT updates DRAFT ... | measured |
| `scoliosis_management_cf` | Scoliosis / Spinal Curvature Management Visit | — | inferred |
| `script_builder_cf` | Script Builder | — | inferred |
| `scrub_cf` | Claim Scrubber | — | inferred |
| `secondary_billing_cf` | Secondary Billing (default) | Secondary Billing CF (ECW parity migration). Practice-scoped register over the existing /api/secondary-billing endpoint (zero-deploy). Reusable gri... | measured |
| `secure_notes_cf` | Chart Notes | — | inferred |
| `security_settings_cf` | Security Settings | — | inferred |
| `session_locks_cf` | Session Locks | — | inferred |
| `settings_testing_date_cf` | Testing Date Override | — | inferred |
| `settings_theme_cf` | Theme Settings | — | inferred |
| `shoulder_instability_cf` | Shoulder Instability / Dislocation Evaluation | — | inferred |
| `sickle_cell_cf` | Sickle Cell Disease Management Visit | — | inferred |
| `skin_cancer_screening_cf` | Skin Cancer Screening / Dermatology Note | — | inferred |
| `skin_soft_tissue_infection_cf` | Skin and Soft Tissue Infection (SSTI) | — | inferred |
| `sleep_medicine_board_cf` | Sleep Medicine Board (default) | Sleep Medicine launch board. Reads the live form repository and lists the 9 Sleep Medicine forms. Pick a different specialty from the dropdown, nar... | measured |
| `sleep_medicine_cf` | Sleep Medicine (default) | Sleep Medicine: sleep_studies polysomnography/HSAT interpretation (study type PSG/HSAT/SPLIT-NIGHT/MSLT/MWT/TITRATION; patient BMI/neck circumferen... | measured |
| `sleep_medicine_hypersomnia_cf` | Sleep Medicine: Central Hypersomnias — Narcolepsy Type 1 vs. 2, MSLT Interpretation, Sodium Oxybate, and Idiopathic Hypersomnia Treatment | — | inferred |
| `sleep_medicine_insomnia_cf` | Sleep Medicine: Insomnia Disorder CBT-I Cognitive Behavioral — Sleep Restriction Stimulus Control; Zolpidem Eszopiclone Temazepam; Lemborexant Suvorexant; Sleep Hygiene | — | inferred |
| `sleep_medicine_narcolepsy_cf` | Sleep Medicine: Narcolepsy Hypersomnia — MSLT Cataplexy CSF Hypocretin; Sodium Oxybate Pitolisant; Solriamfetol Modafinil; Type 1 Type 2; WASO EDS | — | inferred |
| `sleep_medicine_osa_cf` | Sleep Medicine: Obstructive Sleep Apnea — AHI PSG Home Sleep Test; CPAP APAP Compliance; Hypopnea Epworth; Positional Mandibular Advancement; Upper Airway | — | inferred |
| `sleep_study_cf` | Sleep Study Results Review | Sleep medicine: screenings (Epworth/Berlin/STOP-BANG), PSG/HST/MSLT study results, CPAP/BiPAP therapy. GET /api/sleep/screenings?practiceId=&patien... | measured |
| `sleep_study_interpretation_cf` | Sleep Study (Polysomnography) Interpretation | — | inferred |
| `sleep_study_results_cf` | Sleep Study Results & CPAP Setup | — | inferred |
| `sliding_fee_cf` | Sliding Fee Schedules | — | inferred |
| `slot_config_cf` | Schedule Slot Config | — | inferred |
| `smoking_cessation_cf` | Tobacco / Smoking Cessation Counseling | Smoking cessation programs (FTND assessment, NRT/pharmacotherapy, readiness-to-quit). GET /api/smoking-cessation/programs?practiceId=&patientId= (i... | measured |
| `social_determinants_health_cf` | Social Determinants of Health (SDOH) Screening | — | inferred |
| `social_history_cf` | Social History | — | inferred |
| `social_work_assessment_cf` | Medical Social Work Assessment | — | inferred |
| `social_work_assessment_inpatient_cf` | Social Work: Inpatient Psychosocial Assessment | — | inferred |
| `social_work_cf` | Social Work (default) | Social work evaluations + follow-up visits. AHC-HRSN / Gravity Project SDOH domains, DV screening (HITS), substance use, crisis assessment. GET /ap... | measured |
| `specialist_consult_cf` | Specialist Consultation Note | — | inferred |
| `specialist_consult_note_cf` | Specialist Consultation Note (Inbound/Outbound) | — | inferred |
| `specialty_board_cf` | Specialty Board (default) | Specialty launch board. Reads the live form repository and lists the 19 Specialty forms. Pick a different specialty from the dropdown, narrow with ... | measured |
| `specialty_boards_board_cf` | Specialty Boards Board (default) | Specialty Boards launch board. Reads the live form repository and lists the 79 Specialty Boards forms. Pick a different specialty from the dropdown... | measured |
| `speech_therapy_eval_cf` | Speech-Language Pathology Evaluation | — | inferred |
| `spine_surgery_cervical_cf` | Spine Surgery: Cervical Myelopathy and Radiculopathy | — | inferred |
| `spine_surgery_lumbar_fusion_cf` | Spine Surgery: Lumbar Fusion — TLIF, ALIF, XLIF | — | inferred |
| `spine_surgery_preop_cf` | Spine Surgery Pre-Op Evaluation | — | inferred |
| `spirometry_cf` | Spirometry / PFT Interpretation | — | inferred |
| `spirometry_occupational_cf` | Occupational Spirometry / Pulmonary Function Screening | — | inferred |
| `sports_cardiology_cf` | Sports Cardiology Evaluation | — | inferred |
| `sports_med_concussion_rtp_cf` | Sports Medicine: Concussion Management Return to Play — SCAT Symptom Burden Cognitive Screen; Graded Protocol Post-Concussion; Clearance Criteria | — | inferred |
| `sports_medicine_acl_reconstruction_cf` | Sports Medicine: ACL Reconstruction — Graft Selection, Surgical Timing, Rehab Return-to-Sport Criteria, and Re-Injury Risk | — | inferred |
| `sports_medicine_acute_injury_cf` | Sports Medicine: Acute Musculoskeletal Injury Evaluation | — | inferred |
| `sports_medicine_ankle_instability_cf` | Sports Medicine: Chronic Ankle Instability — Lateral Ligament | — | inferred |
| `sports_medicine_board_cf` | Sports Medicine Board (default) | Sports Medicine launch board. Reads the live form repository and lists the 19 Sports Medicine forms. Pick a different specialty from the dropdown, ... | measured |
| `sports_medicine_cf` | Sports Medicine / Musculoskeletal Injury Evaluation | — | inferred |
| `sports_medicine_concussion_cf` | Sports Medicine: Concussion Traumatic Brain Injury mTBI — SCAT-6 Symptom Score; Return-to-Sport Protocol; PCSS Post-Concussion; ImPACT Cognitive; Vestibular Cervical | — | inferred |
| `sports_medicine_concussion_protocol_cf` | Sports Medicine: Concussion / Sport-Related Head Injury Protocol | — | inferred |
| `sports_medicine_environmental_illness_cf` | Sports Medicine: Environmental Illness — Exertional Heat Stroke (Classic vs. Exertional, Rectal Temperature, Rapid Cooling Methods), Exercise-Associated Hyponatremia, Altitude Sickness (AMS/HACE/HAPE), and Acetazolamide/Dexamethasone/Nifedipine | — | inferred |
| `sports_medicine_exercise_testing_cf` | Sports Medicine: Exercise Testing and Exercise Prescription | — | inferred |
| `sports_medicine_hip_pathology_cf` | Sports Medicine: Hip Pathology — FAI and Labrum | — | inferred |
| `sports_medicine_injection_cf` | Sports Medicine / MSK: Musculoskeletal Injection Procedure | — | inferred |
| `sports_medicine_injury_cf` | Sports Medicine Injury Evaluation | — | inferred |
| `sports_medicine_knee_injury_cf` | Sports Medicine: ACL Meniscus Knee Injury — Lachman Pivot Shift; MRI Ligament Meniscal; ACLR Reconstruction; Bracing Rehabilitation; Return to Sport Testing | — | inferred |
| `sports_medicine_overuse_tendinopathy_cf` | Sports Medicine: Overuse Injuries and Tendinopathy | — | inferred |
| `sports_medicine_shoulder_instability_cf` | Sports Medicine / Shoulder Surgery: Instability and Rotator Cuff | — | inferred |
| `sports_physical_cf` | Sports / Athletic Physical (PPE) | — | inferred |
| `sports_pre_participation_cf` | Sports Pre-Participation Physical (PPE) | — | inferred |
| `staff_credentials_cf` | Staff Credentials (default) | Staff licensing, certifications, DEA, malpractice, NPI, board certs. GET /api/staff-credentials?practiceId=&staffId=&credentialType=&status= (items... | measured |
| `staff_management_cf` | Staff & User Management | — | inferred |
| `staff_scheduling_cf` | Staff Scheduling (default) | Staff shift scheduling and time-off requests. Shifts: GET /api/staff-scheduling?practiceId=&staffId=&dateFrom=&dateTo=&role= (itemsKey=shifts). POS... | measured |
| `staging_cf` | Staging Data Tools | — | inferred |
| `staging_seed_dashboard_cf` | Seed Dashboard Fixture | — | inferred |
| `stale_workflow_alerts_cf` | Stale Workflow Alerts | — | inferred |
| `statement_cf` | Patient Statements | — | inferred |
| `statements_cf` | Patient Statements | StatementsCF v1 (legacy statements.html replacement): patient billing statements. Read-first over GET /api/statements. v2: generate/print (PdfRende... | measured |
| `stewardship_review_cf` | Antimicrobial Stewardship Review | — | inferred |
| `stress_fracture_cf` | Stress Fracture / Stress Reaction Evaluation | — | inferred |
| `stroke_rehabilitation_cf` | Post-Stroke Rehabilitation Follow-Up Visit | — | inferred |
| `substance_use_disorder_cf` | Substance Use Disorder (SUD) Assessment & Treatment | — | inferred |
| `superbill_cf` | Superbill & Requisition | — | inferred |
| `supervision_cf` | Supervision & Co-Sign Queue | — | inferred |
| `surgery_acute_abdomen_depth_cf` | Surgery: Acute Abdomen — Appendicitis ALVARADO Score, Perforated Viscus Management, Mesenteric Ischemia, Bowel Obstruction, and Damage Control Laparotomy | — | inferred |
| `surgery_acute_mesenteric_ischemia_cf` | Surgery/Vascular: Acute Mesenteric Ischemia AMI — SMA Embolus Thrombosis Non-Occlusive; CT Angiography; Embolectomy Revascularization; Bowel Resection Necrosis; Anticoagulation; Papaverine Vasodilator; Lactate Lactic Acidosis; Acute Abdomen | — | inferred |
| `surgery_appendicitis_cf` | Surgery/Emergency: Appendicitis — Alvarado Score; CT Abdomen; Ultrasound Graded Compression; Laparoscopic Appendectomy; Non-Operative Antibiotics; Perforated Phlegmon Abscess; Interval Appendectomy; Pregnancy Appendicitis; Pediatric Appendicitis Score | — | inferred |
| `surgery_bariatric_followup_cf` | Surgery: Bariatric Post-Operative Follow-Up — BMI Weight Loss RYGB Sleeve; Vitamin Mineral Deficiency Labs; Dumping Syndrome Eating Behaviors | — | inferred |
| `surgery_board_cf` | Surgery Board (default) | Surgery launch board. Reads the live form repository and lists the 5 Surgery forms. Pick a different specialty from the dropdown, narrow with the c... | measured |
| `surgery_bowel_obstruction_cf` | Surgery/Emergency: Bowel Obstruction SBO LBO — Adhesion Hernia Malignancy; NG Decompression; Gastrografin Water-Soluble Contrast; CT Abdomen; Laparoscopic Lysis; Strangulation Closed Loop; Colectomy; Colonic Ogilvie Pseudo-Obstruction Neostigmine | — | inferred |
| `surgery_colorectal_colon_cancer_cf` | Surgery: Colon Cancer — ERAS Protocol, Staging, MSI Testing, and Adjuvant Chemotherapy Decision | — | inferred |
| `surgery_compartment_syndrome_cf` | Surgery: Acute Compartment Syndrome — 6 Ps Pain Pressure Paresthesia Paralysis Pallor Pulselessness; Fasciotomy Emergency; Crush Injury Rhabdomyolysis; Intracompartmental Pressure Over 30; Myoglobinuria AKI; Reperfusion Volkmann | — | inferred |
| `surgery_trauma_acute_abdomen_cf` | Surgery: Trauma and Acute Abdomen — FAST Exam, Damage Control Laparotomy, Open Abdomen, Massive Transfusion Protocol, and Mesenteric Ischemia | — | inferred |
| `surgical_clearance_cf` | Pre-Operative Medical Clearance (PCP Perspective) | — | inferred |
| `surgical_history_cf` | Surgical & Procedure History | — | inferred |
| `team_members_cf` | Provider Team Members | — | inferred |
| `telehealth_intake_cf` | Telehealth Visit Intake & Consent | — | inferred |
| `telehealth_med_management_cf` | Telehealth: Medication Management and Refill — Chronic Disease Check-In; Adherence Side Effects Goals; e-Prescribe Refill | — | inferred |
| `telehealth_mental_health_cf` | Telehealth: Mental Health Follow-Up — Depression Anxiety ADHD Mood; PHQ GAD Symptom Review; Medication Therapy Plan Suicide Screen | — | inferred |
| `telehealth_new_patient_cf` | Telehealth: New Patient Virtual Visit — History Intake Review of Systems; Assessment Plan Prescriptions; Tech Consent Platform | — | inferred |
| `telehealth_session_cf` | Telehealth Session | Telehealth session details - video visit consent, technology check, connection quality, session notes. | measured |
| `telehealth_visit_cf` | Telehealth / Video Visit Documentation | Telehealth visit lifecycle: schedule → lobby → in-progress → completed/no-show. GET /api/telehealth?practiceId=&patientId=&status=&providerId... | measured |
| `telehealth_visit_note_cf` | Telehealth Visit Note (Synchronous Video) | — | inferred |
| `telephone_encounter_cf` | Telephone Encounters | — | inferred |
| `telephone_encounters_cf` | Telephone Encounters | — | inferred |
| `telephone_triage_cf` | Telephone Triage / Nurse Advice Note | — | inferred |
| `template_evolution_cf` | Template Version Management | — | inferred |
| `template_library_cf` | Note Template Library | — | inferred |
| `therapy_orders_cf` | Therapy Orders (PT/OT/ST) | — | inferred |
| `thoracic_esophageal_cancer_cf` | Thoracic Surgery / GI Oncology: Esophageal Cancer Evaluation | — | inferred |
| `thoracic_lung_resection_cf` | Thoracic Surgery: Lung Resection Consultation (NSCLC) | — | inferred |
| `thoracic_mediastinal_mass_cf` | Thoracic Surgery: Mediastinal Mass Evaluation | — | inferred |
| `thoracic_oncology_cf` | Thoracic Oncology (default) | Thoracic oncology evaluations and treatment visits for NSCLC, SCLC, mesothelioma, and thymoma with molecular profiling and multi-modality treatment... | measured |
| `thoracic_pleural_disease_cf` | Pulmonology / Thoracic Surgery: Pleural Disease (Effusion, Empyema, Pneumothorax) | — | inferred |
| `thoracic_surgery_board_cf` | Thoracic Surgery Board (default) | Thoracic Surgery launch board. Reads the live form repository and lists the 6 Thoracic Surgery forms. Pick a different specialty from the dropdown,... | measured |
| `thoracic_surgery_lung_resection_depth_cf` | Thoracic Surgery: Lung Resection — VATS and Robotic | — | inferred |
| `thoracic_tracheal_bronchial_cf` | Thoracic Surgery / Pulmonology: Bronchoscopy and Airway Evaluation | — | inferred |
| `thyroid_cancer_followup_cf` | Thyroid Cancer Surveillance Visit | — | inferred |
| `thyroid_management_cf` | Thyroid Disease Management | — | inferred |
| `thyroid_nodule_cf` | Thyroid Nodule Evaluation / Follow-up | — | inferred |
| `toxicology_acetaminophen_overdose_cf` | Toxicology: Acetaminophen Overdose — Rumack-Matthew Nomogram, NAC Protocol Timing, Extended Release, and Hepatic Failure Criteria | — | inferred |
| `toxicology_alcohol_withdrawal_cf` | Toxicology: Alcohol Withdrawal Protocol | — | inferred |
| `toxicology_board_cf` | Toxicology Board (default) | Toxicology launch board. Reads the live form repository and lists the 6 Toxicology forms. Pick a different specialty from the dropdown, narrow with... | measured |
| `toxicology_medication_reconciliation_cf` | Clinical Pharmacology: Medication Safety Review | — | inferred |
| `toxicology_occupational_exposure_cf` | Toxicology / Occupational Medicine: Hazardous Substance Exposure | — | inferred |
| `toxicology_overdose_assessment_cf` | Toxicology: Overdose / Poisoning Assessment | — | inferred |
| `toxicology_substance_use_treatment_cf` | Toxicology / Addiction: Substance Use Disorder Treatment Initiation | — | inferred |
| `tracking_board_cf` | Tracking Board | — | inferred |
| `transcatheter_procedure_cf` | Transcatheter Procedure Follow-up | — | inferred |
| `transfusion_medicine_cf` | Transfusion Medicine Consultation | — | inferred |
| `transgender_care_cf` | Transgender / Gender-Affirming Care | — | inferred |
| `transition_of_care_cf` | Care Transition / Hospital Discharge Follow-Up | — | inferred |
| `transition_of_care_visit_cf` | Transition of Care / Post-Discharge Follow-Up | — | inferred |
| `transplant_followup_cf` | Transplant Patient Follow-up Visit | — | inferred |
| `transplant_hepatology_cf` | Transplant Hepatology (default) | Liver transplant evaluation and post-transplant follow-up visits covering MELD scoring, listing status, HCC, and immunosuppression management. | measured |
| `transplant_infectious_disease_cf` | Post-Transplant Infectious Disease Visit | — | inferred |
| `transplant_kidney_cf` | Transplant Medicine: Kidney Transplant — Tacrolimus Mycophenolate; Rejection DSA Biopsy; CMV BK Surveillance; eGFR Proteinuria; Immunosuppression Taper | — | inferred |
| `transplant_liver_cf` | Transplant Medicine: Liver Transplant — Tacrolimus Trough Level; MELD Waitlist Listing; Rejection AST ALT Biopsy; CMV EBV PTLD; Metabolic Complications | — | inferred |
| `transplant_medication_management_cf` | Transplant Immunosuppression Management | — | inferred |
| `transplant_medicine_board_cf` | Transplant Medicine Board (default) | Transplant Medicine launch board. Reads the live form repository and lists the 10 Transplant Medicine forms. Pick a different specialty from the dr... | measured |
| `transplant_medicine_kidney_rejection_cf` | Transplant Medicine: Kidney Transplant — Rejection Types, DSA Monitoring, Immunosuppression Minimization, and BK Virus Nephropathy | — | inferred |
| `transplant_medicine_solid_organ_cf` | Transplant Medicine: Solid Organ Rejection — Biopsy Criteria, DSA, Maintenance Immunosuppression, and CMV Prophylaxis | — | inferred |
| `transplant_nephrology_cf` | Transplant Nephrology Follow-up | — | inferred |
| `transplant_solid_organ_immunosuppression_cf` | Transplant: Solid Organ Immunosuppression Management | — | inferred |
| `transplant_waitlist_evaluation_cf` | Transplant Waitlist Evaluation | — | inferred |
| `travel_medicine_cf` | Travel Medicine Consultation | — | inferred |
| `travel_medicine_pretravel_cf` | Travel Medicine: Pre-Travel Health Consultation — Destination Risk Vaccines; Malaria Prophylaxis Traveler Diarrhea; Safety Altitude | — | inferred |
| `treatment_timeline_cf` | Treatment Timeline | — | inferred |
| `triage_assessment_cf` | Clinical Triage Assessment | Patient triage assessment: chief complaint; ESI level 1-5; full vitals (BP/HR/RR/temp/SpO2); pain scale 0-10 with location, character, aggravating/... | measured |
| `tuberculosis_management_cf` | Tuberculosis Management | — | inferred |
| `type1_diabetes_cf` | Type 1 Diabetes Management Visit (Pump / CGM) | — | inferred |
| `type2_diabetes_management_cf` | Type 2 Diabetes Management Visit | — | inferred |
| `uat_results_cf` | UAT Test Results | — | inferred |
| `upper_respiratory_infection_cf` | Upper Respiratory Infection / Cold | — | inferred |
| `urgent_care_abdominal_pain_cf` | Urgent Care: Abdominal Pain Evaluation — Acute vs Chronic; RUQ RLQ LLQ Epigastric Peritoneal Signs; Labs Imaging Disposition | — | inferred |
| `urgent_care_board_cf` | Urgent Care Board (default) | Urgent Care launch board. Reads the live form repository and lists the 8 Urgent Care forms. Pick a different specialty from the dropdown, narrow wi... | measured |
| `urgent_care_cf` | Urgent Care (default) | Urgent care visits covering triage, examination, point-of-care testing, procedures, and disposition. | measured |
| `urgent_care_chest_pain_cf` | Urgent Care: Chest Pain Triage — ACS GERD MSK PE Pleuritis; HEART Score ECG Troponin; Risk Stratification Disposition | — | inferred |
| `urgent_care_laceration_cf` | Urgent Care: Laceration and Minor Trauma — Wound Irrigation Closure Tetanus; Nerve Tendon Check; Aftercare Instructions | — | inferred |
| `urgent_care_msk_cf` | Urgent Care: Musculoskeletal and Joint Pain — Sprain Strain Fracture Rule; Ottawa Ankle Knee; NSAIDs RICE; Disposition | — | inferred |
| `urgent_care_respiratory_cf` | Urgent Care: Respiratory and Dyspnea Triage — Asthma COPD Pneumonia URI; SpO2 Nebulizer CXR; Admission vs Discharge | — | inferred |
| `urgent_care_skin_infection_cf` | Urgent Care: Skin Infection and Abscess — Cellulitis MRSA SSTI; Incision Drainage Culture; Antibiotics Wound Packing Follow-Up | — | inferred |
| `urgent_care_upper_respiratory_cf` | Urgent Care: Upper Respiratory Infections — Pharyngitis, Sinusitis, and AOM Antibiotic Criteria | — | inferred |
| `urgent_care_visit_cf` | Urgent Care Visit Note | — | inferred |
| `urinary_incontinence_cf` | Urinary Incontinence Evaluation / Management | — | inferred |
| `urinary_tract_infection_cf` | Urinary Tract Infection (UTI) | — | inferred |
| `urology_benign_prostatic_hyperplasia_depth_cf` | Urology: BPH — Comprehensive Assessment and Surgical Planning | — | inferred |
| `urology_bladder_cancer_cf` | Urology/Oncology: Bladder Cancer — Transitional Cell 90%, Hematuria Workup, NMIBC BCG Intravesical (TURBT + BCG), MIBC Radical Cystectomy Plus Neoadjuvant Cisplatin, Enfortumab/Pembrolizumab FDA 2023 First-Line Advanced, and Smoking 3-4x Risk | — | inferred |
| `urology_bladder_cancer_depth_cf` | Urology: Bladder Cancer — NMIBC and MIBC Management | — | inferred |
| `urology_bladder_cancer_surveillance_cf` | Urology: Bladder Cancer Surveillance — NMIBC MIBC Cystoscopy Urine Cytology; BCG Intravesical Gemcitabine TURBT; T Stage Grade Recurrence Radical | — | inferred |
| `urology_board_cf` | Urology Board (default) | Urology launch board. Reads the live form repository and lists the 23 Urology forms. Pick a different specialty from the dropdown, narrow with the ... | measured |
| `urology_bph_cf` | Urology: Benign Prostatic Hyperplasia BPH LUTS — IPSS Score; Tamsulosin Silodosin Alpha1; Finasteride Dutasteride 5-ARI; Tadalafil PDE5; TURP HoLEP Rezum UroLift; Combination Therapy | — | inferred |
| `urology_bph_luts_cf` | Urology: Benign Prostatic Hyperplasia BPH LUTS — AUA Symptom Score IPSS; Alpha Blockers Tamsulosin Alfuzosin; 5-ARI Finasteride Dutasteride; TURP; PVR Post-Void Residual; Urodynamics; Retention; Tadalafil 5 mg; HOLEP Green Laser | — | inferred |
| `urology_bph_management_cf` | Urology: Benign Prostatic Hyperplasia — IPSS AUA Symptom Score Uroflow; Alpha-Blocker 5-ARI Combination Rezum TURP; Retention Hematuria PSA | — | inferred |
| `urology_cf` | Urology (default) | Urology specialty: uro_assessments (IPSS/AUA voiding symptom scores, max/avg flow rate, post-void residual, incontinence type/ICIQ score/leakage/pa... | measured |
| `urology_erectile_dysfunction_cf` | Urology: Erectile Dysfunction — SHIM IIEF Score; PDE5 Inhibitor Sildenafil Tadalafil Vardenafil; Alprostadil ICI Urethral; Vacuum Erection Device; Penile Implant; Low Testosterone TRT; Cardiovascular Risk; Psychogenic vs Organic; Nocturnal Tumescence | — | inferred |
| `urology_incontinence_cf` | Urology: Urinary Incontinence Evaluation | — | inferred |
| `urology_kidney_cancer_cf` | Urology: Renal Cell Carcinoma — Staging and Systemic Therapy | — | inferred |
| `urology_kidney_stone_cf` | Urology: Kidney Stone Management — Stone Size CT Composition Analysis; Ureteroscopy ESWL PCNL; 24h Urine Metabolic Workup Recurrence | — | inferred |
| `urology_kidney_stones_cf` | Urology: Kidney Stones Nephrolithiasis — CT KUB Non-Contrast; Calcium Oxalate Most Common; Uric Acid; Struvite Staghorn; Cystine; Tamsulosin MET; ESWL; Ureteroscopy URS; PCNL; 24H Urine Metabolic Workup; Hydration; Low Sodium Low Oxalate | — | inferred |
| `urology_male_infertility_cf` | Urology: Male Infertility — Semen Analysis WHO 2021 Criteria, Azoospermia Workup (Obstructive vs. Non-Obstructive), Varicocele, Microsurgical TESE, and ART Indications | — | inferred |
| `urology_nephrolithiasis_cf` | Urology: Nephrolithiasis Kidney Stones — CT KUB Ultrasound; Stone Composition Analysis; Ureteral Stent Lithotripsy PCNL; Metabolic Evaluation; Hydration Thiazide Prevention | — | inferred |
| `urology_oncology_bladder_cancer_cf` | Urology Oncology: Bladder Cancer Urothelial NMIBC MIBC — TURBT BCG Intravesical; Cisplatin Gemcitabine; Cystectomy Ileal Conduit; Enfortumab Erdafitinib; Hematuria Cystoscopy | — | inferred |
| `urology_oncology_board_cf` | Urology Oncology Board (default) | Urology Oncology launch board. Reads the live form repository and lists the 7 Urology Oncology forms. Pick a different specialty from the dropdown,... | measured |
| `urology_oncology_prostate_cancer_detail_cf` | Urology Oncology: Prostate Cancer PSA Staging Gleason — Radical Prostatectomy RT; ADT Enzalutamide Abiraterone; PSMA PET Scan; Castration Resistant mCRPC; Olaparib BRCA | — | inferred |
| `urology_oncology_renal_cell_carcinoma_cf` | Urology Oncology: Renal Cell Carcinoma RCC Clear Cell — Nivolumab Ipilimumab Pembrolizumab; Sunitinib Cabozantinib; Partial Radical Nephrectomy; VHL mTOR IMDC Risk; Hereditary | — | inferred |
| `urology_overactive_bladder_cf` | Urology: Overactive Bladder and Lower Urinary Tract Symptoms — Antimuscarinics, Mirabegron, Onabotulinumtoxin A, and Sacral Neuromodulation | — | inferred |
| `urology_prostate_cancer_active_surveillance_cf` | Urology: Prostate Cancer — Active Surveillance vs. Definitive Treatment Decision | — | inferred |
| `urology_prostate_cancer_cf` | Urology: Prostate Cancer Active Surveillance — ADT Enzalutamide Abiraterone Docetaxel; PSA Gleason ISUP PIRADS Biopsy MRI; Darolutamide Cabazitaxel Lutetium PSMA | — | inferred |
| `urology_testicular_cancer_cf` | Urology Oncology: Testicular Cancer Germ Cell Tumor — AFP hCG LDH Markers; Radical Orchiectomy; RPLND BEP Chemotherapy; Cisplatin Bleomycin Etoposide; Surveillance Stage I | — | inferred |
| `urology_urinary_incontinence_cf` | Urology: Urinary Incontinence — Classification and Conservative to Surgical Management | — | inferred |
| `urology_urolithiasis_cf` | Urology: Urolithiasis — CT Protocol, Stone Composition, MET and Surgical Decisions | — | inferred |
| `urology_visit_cf` | Urology Follow-up Visit | — | inferred |
| `user_favorites_cf` | User Favorites | — | inferred |
| `user_preferences_cf` | User Settings | — | inferred |
| `users_admin_cf` | User (default) | Users & Staff admin CF (ECW user administration / staff directory — roles, MFA, active status). Practice-scoped register over the existing /api/u... | measured |
| `users_cf` | User Management | — | inferred |
| `uterine_fibroid_embolization_cf` | Uterine Fibroid Embolization (UFE) Report | — | inferred |
| `vascular_aortic_aneurysm_cf` | Vascular: Aortic Aneurysm AAA TAA — Infrarenal 5.5 cm Repair Threshold; Endovascular EVAR TEVAR; Marfan Bicuspid; Smoking Atherosclerosis; Annual Imaging Surveillance | — | inferred |
| `vascular_board_cf` | Vascular Board (default) | Vascular launch board. Reads the live form repository and lists the 5 Vascular forms. Pick a different specialty from the dropdown, narrow with the... | measured |
| `vascular_carotid_artery_disease_cf` | Vascular/Neurology: Carotid Artery Disease TIA Stroke Prevention — CEA Endarterectomy CAS Stenting; NASCET Criteria; Symptomatic Over 70 pct; Asymptomatic Over 80 pct; Dual Antiplatelet; Statin; Carotid Duplex CTA; Anticoagulation AF | — | inferred |
| `vascular_carotid_disease_cf` | Vascular Surgery: Carotid Artery Disease Evaluation | — | inferred |
| `vascular_carotid_stenosis_cf` | Vascular: Carotid Artery Stenosis Stroke Prevention — CAS CEA Endarterectomy; Symptomatic Over 50 pct; Asymptomatic Over 70 pct; Statin Antiplatelet; Duplex Ultrasound | — | inferred |
| `vascular_deep_vein_thrombosis_cf` | Vascular: Deep Vein Thrombosis — Wells Score, DOAC Selection, and Duration | — | inferred |
| `vascular_dialysis_access_cf` | Vascular Surgery: Dialysis Access Planning and Surveillance | — | inferred |
| `vascular_dvt_pe_cf` | Vascular: Deep Vein Thrombosis DVT Pulmonary Embolism — Anticoagulation Heparin LMWH; Direct Oral Anticoagulants; IVC Filter Indications; May-Thurner; Thrombolysis | — | inferred |
| `vascular_medicine_cf` | Vascular Medicine (default) | Vascular medicine evaluations and follow-up visits covering PAD, AAA, carotid disease, VTE, and venous insufficiency. | measured |
| `vascular_pad_wound_cf` | Vascular Surgery: PAD with Critical Limb-Threatening Ischemia (CLTI) | — | inferred |
| `vascular_peripheral_arterial_disease_cf` | Vascular: Peripheral Arterial Disease — ABI Ankle Brachial Index; Claudication; Critical Limb Ischemia; Cilostazol; Aspirin Clopidogrel; Statin; Smoking Cessation; Revascularization PTA Stent Bypass; Amputation Risk; Rutherford Fontaine Classification | — | inferred |
| `vascular_surgery_aaa_cf` | Vascular Surgery: Abdominal Aortic Aneurysm — Screening, Open vs. EVAR, and Surveillance | — | inferred |
| `vascular_surgery_aortic_aneurysm_cf` | Vascular Surgery: Aortic Aneurysm — AAA USPSTF Screening (Men 65-75 Smokers), EVAR vs. Open Repair (Size Thresholds 5.5 cm), DREAM/OVER/ACE Trials, Thoracic Aortic Aneurysm, Aortic Dissection Stanford A/B Classification, and TEVAR for Complicated Type B | — | inferred |
| `vascular_surgery_board_cf` | Vascular Surgery Board (default) | Vascular Surgery launch board. Reads the live form repository and lists the 10 Vascular Surgery forms. Pick a different specialty from the dropdown... | measured |
| `vascular_surgery_carotid_disease_cf` | Vascular Surgery: Carotid Artery Disease — CEA vs CAS Assessment | — | inferred |
| `vascular_surgery_cf` | Vascular Surgery / Peripheral Vascular Follow-up | — | inferred |
| `vascular_surgery_peripheral_artery_cf` | Vascular Surgery: Peripheral Artery Disease — ABI Interpretation, Wound Classification, Revascularization Strategy, and Limb Salvage | — | inferred |
| `vascular_venous_disease_cf` | Vascular Surgery: Chronic Venous Disease Evaluation | — | inferred |
| `venous_thromboembolism_cf` | VTE / DVT / Pulmonary Embolism Management Visit | — | inferred |
| `vertigo_vestibular_cf` | Vertigo and Vestibular Evaluation | — | inferred |
| `vision_screening_cf` | Vision Screening / Optometry Screen | — | inferred |
| `visit_summary_cf` | After-Visit Summary (AVS) | After-Visit Summary (AVS) - cross-entity checkout summary: DX, vitals, meds, orders, immunizations, referrals, allergies, next appt (ECW-CL-66). Re... | measured |
| `visit_types_cf` | Visit Types | Visit TypesCF (ECW-SC-5 / theme 6): practice visit-type dictionary - name, default duration (drives appointment length in SchedulingCF), calendar c... | measured |
| `vitals_cf` | Vitals Entry | — | inferred |
| `vitals_config_cf` | Vitals Configuration | — | inferred |
| `vitals_history_cf` | Vitals Flowsheet (History) | ECW-CL-36/37/38/39: Cross-encounter vitals flowsheet — longitudinal read-side of patient vitals. Backend: GET /api/patient-vitals-history?patient... | measured |
| `vital_signs_cf` | Vital Signs Entry | — | inferred |
| `vitiligo_management_cf` | Vitiligo Management Visit | — | inferred |
| `waitlist_cf` | Waitlist (default) | Appointment waitlist. GET /api/waitlist?practiceId=&patientId=&providerId=&status=&urgency= (itemsKey=entries). POST create (practiceId+patientId r... | measured |
| `web_encounter_outreach_cf` | Web Encounter / Outreach Queue | — | inferred |
| `web_encounters_cf` | Web Encounters & Outreach | ECW-OUT-3: Web Encounters + Call-Me-Now outreach work queue. GET /api/web-encounters (tabbed: open/addressed/completed). Address action records res... | measured |
| `weight_management_cf` | Weight Management / Obesity Treatment | — | inferred |
| `well_child_cf` | Well-Child Visit | — | inferred |
| `well_child_visit_cf` | Well-Child Visit (Bright Futures) | — | inferred |
| `womens_health_annual_cf` | Women's Health Annual Exam | — | inferred |
| `women_s_health_board_cf` | Women's Health Board (default) | Women's Health launch board. Reads the live form repository and lists the 7 Women's Health forms. Pick a different specialty from the dropdown, nar... | measured |
| `womens_health_cf` | Women's Health / OB-GYN History | — | inferred |
| `womens_health_menopause_cf` | Women's Health: Menopause Management — HRT Vasomotor Symptoms; Genitourinary Syndrome OST; SSRI SNRI Non-Hormonal Options | — | inferred |
| `workflow_alerts_stale_cf` | Workflow Stale SLA Alerts | — | inferred |
| `workflow_ar_followup_auto_inquiry_cf` | A/R Auto-Inquiry | — | inferred |
| `workflow_ar_followup_cf` | A/R Follow-up Queue | — | inferred |
| `workflow_blockers_clear_cf` | Clear Workflow Blockers | — | inferred |
| `workflow_board_cf` | Workflow Board | — | inferred |
| `workflow_browser_cf` | Workflow Browser | — | inferred |
| `workflow_claim_review_cf` | Claim Review Queue | — | inferred |
| `workflow_denials_route_cf` | Denial Routing | — | inferred |
| `workflow_edi_queue_cf` | EDI Queue | — | inferred |
| `workflow_eligibility_queue_cf` | Eligibility Queue | — | inferred |
| `workflow_escalations_run_cf` | Workflow Escalations Run | — | inferred |
| `workflow_events_cf` | Workflow Events | — | inferred |
| `workflow_review_gates_attest_cf` | Review Gate Attest | — | inferred |
| `workflow_review_gates_cf` | Review Gates | — | inferred |
| `workflows_cf` | Workflow Definitions | — | inferred |
| `work_injury_evaluation_cf` | Work-Related Injury / Illness Evaluation | — | inferred |
| `worklists_cf` | Denial Worklist | — | inferred |
| `wound_care_assessment_cf` | Wound Care: Comprehensive Wound Assessment | — | inferred |
| `wound_care_board_cf` | Wound Care Board (default) | Wound Care launch board. Reads the live form repository and lists the 5 Wound Care forms. Pick a different specialty from the dropdown, narrow with... | measured |
| `wound_care_cf` | Wound Care Management | — | inferred |
| `wound_care_chronic_wound_cf` | Wound Care: Chronic Wound Management — Diabetic Foot Pressure Injury; Wagner Grade ABPI Debridement; Negative Pressure Moisture Dressing | — | inferred |
| `wound_care_complex_wounds_cf` | Wound Care: Complex Wound Assessment and Advanced Therapies | — | inferred |
| `wound_care_diabetic_foot_cf` | Wound Care: Diabetic Foot Ulcer — Wagner Grade Neuropathy; Offloading TCC Debridement; Infection Osteomyelitis; PAD Revascularization; NPWT Biofilm | — | inferred |
| `wound_care_followup_cf` | Wound Care Follow-Up Visit | — | inferred |
| `xray_chest_report_cf` | Chest X-Ray Structured Report | — | inferred |

---

## Appendix — the 110 form types with two or more ACTIVE case spellings
**Environment: LOCAL** (served `local.170`). Not measured against cloud — see the header.


Each row is a single logical form that exists as **two independent active configurations**, because the
runtime compares `form_type` case-sensitively. **Which one a screen receives depends on the spelling its
caller passes.** *measured*

| Folded name | Active spellings |
|---|---|
| `account` | account / ACCOUNT |
| `admin_ai_flags` | admin_ai_flags / ADMIN_AI_FLAGS |
| `admin_clearinghouse` | admin_clearinghouse / ADMIN_CLEARINGHOUSE |
| `appeals` | appeals / APPEALS |
| `appeal_templates` | appeal_templates / APPEAL_TEMPLATES |
| `appointment_asap_list` | appointment_asap_list / APPOINTMENT_ASAP_LIST |
| `appointment_bump_list` | appointment_bump_list / APPOINTMENT_BUMP_LIST |
| `appointment_types` | appointment_types / APPOINTMENT_TYPES |
| `audit_disposition` | audit_disposition / AUDIT_DISPOSITION |
| `auth_me` | auth_me / AUTH_ME |
| `authorizations` | authorizations / AUTHORIZATIONS |
| `backups` | backups / BACKUPS |
| `break_glass` | break_glass / BREAK_GLASS |
| `care_roles` | care_roles / CARE_ROLES |
| `charge_master` | charge_master / CHARGE_MASTER |
| `charge_optimization` | charge_optimization / CHARGE_OPTIMIZATION |
| `charge_review` | charge_review / CHARGE_REVIEW |
| `claim_diagnoses` | claim_diagnoses / CLAIM_DIAGNOSES |
| `claim_exceptions` | claim_exceptions / CLAIM_EXCEPTIONS |
| `claim_lines` | claim_lines / CLAIM_LINES |
| `claims_bulk` | claims_bulk / CLAIMS_BULK |
| `claim_scrub_preview` | claim_scrub_preview / CLAIM_SCRUB_PREVIEW |
| `claims_import` | claims_import / CLAIMS_IMPORT |
| `claim_status` | claim_status / CLAIM_STATUS |
| `clinical_notes` | clinical_notes / CLINICAL_NOTES |
| `clinical_results_escalate` | clinical_results_escalate / CLINICAL_RESULTS_ESCALATE |
| `coding_suggest` | coding_suggest / CODING_SUGGEST |
| `compliance_evidence_summary` | compliance_evidence_summary / COMPLIANCE_EVIDENCE_SUMMARY |
| `controlled_rx_policy` | controlled_rx_policy / CONTROLLED_RX_POLICY |
| `dashboard` | dashboard / DASHBOARD |
| `debug_db` | debug_db / DEBUG_DB |
| `document_folders` | document_folders / DOCUMENT_FOLDERS |
| `edi` | edi / EDI |
| `eligibility_demographics_compare` | eligibility_demographics_compare / ELIGIBILITY_DEMOGRAPHICS_COMPARE |
| `export` | export / EXPORT |
| `export_test_results` | export_test_results / EXPORT_TEST_RESULTS |
| `group_npi_rules` | group_npi_rules / GROUP_NPI_RULES |
| `icd_cpt_rules` | icd_cpt_rules / ICD_CPT_RULES |
| `icd_cpt_suggest` | icd_cpt_suggest / ICD_CPT_SUGGEST |
| `internal_seed` | internal_seed / INTERNAL_SEED |
| `kanban_card_overrides` | kanban_card_overrides / KANBAN_CARD_OVERRIDES |
| `kanban_manual_cards` | kanban_manual_cards / KANBAN_MANUAL_CARDS |
| `kanban_schedule_requests` | kanban_schedule_requests / KANBAN_SCHEDULE_REQUESTS |
| `keywords` | keywords / KEYWORDS |
| `manual_payments` | manual_payments / MANUAL_PAYMENTS |
| `mfa` | mfa / MFA |
| `ml` | ml / ML |
| `mock` | mock / MOCK |
| `mock_services` | mock_services / MOCK_SERVICES |
| `note_macros` | note_macros / NOTE_MACROS |
| `note_templates` | note_templates / NOTE_TEMPLATES |
| `notifications` | notifications / NOTIFICATIONS |
| `order_user_defaults` | order_user_defaults / ORDER_USER_DEFAULTS |
| `organizations` | organizations / ORGANIZATIONS |
| `partner_platform` | partner_platform / PARTNER_PLATFORM |
| `patient_access_groups` | patient_access_groups / PATIENT_ACCESS_GROUPS |
| `patient_activities` | patient_activities / PATIENT_ACTIVITIES |
| `patient_alerts` | patient_alerts / PATIENT_ALERTS |
| `patient_demographics_ext` | patient_demographics_ext / PATIENT_DEMOGRAPHICS_EXT |
| `patient_document_verifications` | patient_document_verifications / PATIENT_DOCUMENT_VERIFICATIONS |
| `patient_family_links` | patient_family_links / PATIENT_FAMILY_LINKS |
| `patient_pages` | patient_pages / PATIENT_PAGES |
| `payer_provider_billing` | payer_provider_billing / PAYER_PROVIDER_BILLING |
| `payers_master` | payers_master / PAYERS_MASTER |
| `payments` | payments / PAYMENTS |
| `portal_auth_kiosk_login` | portal_auth_kiosk_login / PORTAL_AUTH_KIOSK_LOGIN |
| `portal_auth_login` | portal_auth_login / PORTAL_AUTH_LOGIN |
| `portal_auth_quick_access_login` | portal_auth_quick_access_login / PORTAL_AUTH_QUICK_ACCESS_LOGIN |
| `portal_mfa` | portal_mfa / PORTAL_MFA |
| `portal_staff_patient_access` | portal_staff_patient_access / PORTAL_STAFF_PATIENT_ACCESS |
| `portal_staff_patient_forms` | portal_staff_patient_forms / PORTAL_STAFF_PATIENT_FORMS |
| `portal_staff_quick_access_code` | portal_staff_quick_access_code / PORTAL_STAFF_QUICK_ACCESS_CODE |
| `practice_payers` | practice_payers / PRACTICE_PAYERS |
| `practices` | practices / PRACTICES |
| `provider_panels` | provider_panels / PROVIDER_PANELS |
| `providers` | providers / PROVIDERS |
| `providers_practices` | providers_practices / PROVIDERS_PRACTICES |
| `provider_supervision` | provider_supervision / PROVIDER_SUPERVISION |
| `provider_teams` | provider_teams / PROVIDER_TEAMS |
| `reconciliation` | reconciliation / RECONCILIATION |
| `reference_cpt_stats` | reference_cpt_stats / REFERENCE_CPT_STATS |
| `reference_cpt_upload` | reference_cpt_upload / REFERENCE_CPT_UPLOAD |
| `reference_icd10_stats` | reference_icd10_stats / REFERENCE_ICD10_STATS |
| `reference_icd10_upload` | reference_icd10_upload / REFERENCE_ICD10_UPLOAD |
| `reference_medications_stats` | reference_medications_stats / REFERENCE_MEDICATIONS_STATS |
| `reference_medications_upload` | reference_medications_upload / REFERENCE_MEDICATIONS_UPLOAD |
| `referring_providers` | referring_providers / REFERRING_PROVIDERS |
| `remittance` | remittance / REMITTANCE |
| `reports` | reports / REPORTS |
| `result_charge_rules` | result_charge_rules / RESULT_CHARGE_RULES |
| `rule_candidates` | rule_candidates / RULE_CANDIDATES |
| `rule_grammar` | rule_grammar / RULE_GRAMMAR |
| `rules` | rules / RULES |
| `runtime_logs` | runtime_logs / RUNTIME_LOGS |
| `runtime_log_summary` | runtime_log_summary / RUNTIME_LOG_SUMMARY |
| `runtime_report_snapshots` | runtime_report_snapshots / RUNTIME_REPORT_SNAPSHOTS |
| `scheduled_reports` | scheduled_reports / SCHEDULED_REPORTS |
| `script_builder` | script_builder / SCRIPT_BUILDER |
| `scrub` | scrub / SCRUB |
| `settings_testing_date` | settings_testing_date / SETTINGS_TESTING_DATE |
| `settings_theme` | settings_theme / SETTINGS_THEME |
| `staging` | staging / STAGING |
| `staging_seed_dashboard` | staging_seed_dashboard / STAGING_SEED_DASHBOARD |
| `statements` | statements / STATEMENTS |
| `team_members` | team_members / TEAM_MEMBERS |
| `uat_results` | uat_results / UAT_RESULTS |
| `users` | users / USERS |
| `workflow_alerts_stale` | workflow_alerts_stale / WORKFLOW_ALERTS_STALE |
| `workflow_ar_followup` | workflow_ar_followup / WORKFLOW_AR_FOLLOWUP |
| `workflow_board` | workflow_board / WORKFLOW_BOARD |

---

## What this page does NOT tell you — stated so it cannot mislead

Every line here is a limit on how far a row can be pushed. They are the difference between a governance
artifact and a list that looks complete.

- ⛔ **CLOUD IS NOT MEASURED.** Everything above is the **local** database behind served `local.170`.
  The cloud service runs a separate Cloud SQL instance with its own `dynamic_forms_configuration`. **An
  active configuration here is not evidence about cloud.** *I hold no cloud-read authorization and did
  not query it. Reproducing the page against cloud needs only the SQL already given plus that authority.*
- ⚠ **A snapshot, not a standing fact.** Read 2026-08-29. `check_in` had two rows updated **that same
  day**, so this estate changes. **Re-run the queries before acting on a row.**
- ⚠ **"What it does" is inferred for 2163 of 2503 forms** — the description is derived from the name
  where `configuration_json` has no `description` field. Inferred rows tell you what a form is *called*,
  not what it *does*. **Only the 340 rows marked `measured` carry an authored description.**
- ⚠ **I did not open `configuration_json` beyond its `description` key.** Whether an active
  configuration is *correct* — that its sections, fields and workflow match what the practice needs — is
  a different question requiring a per-form read. **This page answers "which one is active", not "is the
  active one right".**
- ⚠ **Draft rows are counted, not inventoried.** The **Configs** column gives the total rows per form
  type, so a form showing 4 has 3 non-active configurations available. Their contents are not listed.
- ⛔ **Nothing here was changed.** Read-only: `SELECT` only, no INSERT/UPDATE/DELETE/DDL, per the
  ticket's `databaseMutationPolicy`. **The three findings are reported, not fixed** — `scopeExcluded`
  forbids this ticket from activating, deactivating or editing any configuration.

## Provenance

| | |
|---|---|
| Ticket | **OAS-TKT-0067** (P0, founder-requested) · owner AgentCF · reviewer AgentARCH |
| Mechanism grounded by | AgentControl, `HO-CTRL-446` — table, selection predicates and line numbers |
| Environment | **LOCAL** — `GET /api/health` → `"environment":"local"`, build `local.170`, schema `120` |
| Database | `pfo-postgres` container, database `claimsprocessing` |
| Method | Read-only SQL, stated inline in each section so any row can be re-derived |
| Read at | 2026-08-29 |

**Re-run this page:** every table above carries the exact query that produced it. Point the same queries
at another database to produce the same inventory for that environment — and label the result with the
environment it came from, because that label is the difference between a fact and a false claim.
