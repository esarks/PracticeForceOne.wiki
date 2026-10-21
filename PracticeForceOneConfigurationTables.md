# PracticeForceOne — Configuration Management Data Set

**What belongs in a configuration set, what does not, and why — for BOTH the medical and Oasis
(aesthetics) practices.**

*Compiled 2026-09-04 by AgentDB. Every table below was classified by **measuring its structure**, not by
reading its name. Row counts are `local / cloud` at time of writing.*

---

## The rule this document is built on

⛔ **A table's NAME is not its classification. What it REFERENCES is.**

This is not a stylistic preference — it is a defect this estate has already produced. `clinical_consent`
reads like policy; it carries a `patient_id`, so each row is **one patient's signed consent**. When it was
put on a config-carry list, production's foreign key refused the insert because the source's test patients
do not exist there. **The database caught a misclassification a name-based rule never would.**

So every table here was tested for `patient_id`, `encounter_id`, `portal_user_id`, `user_id`,
`provider_id`, `staff_id`. **A table carrying any of them is a record about a person and is excluded**,
whatever it is called.

⚠ **The rule has one known blind spot, stated rather than hidden:** the *entity* tables themselves —
`patients`, `users`, `providers`, `practices`, `organizations` — have `id`, not `patient_id`, so a purely
structural test passes them. They are excluded here by inspection. Any future automation of this list must
handle that case explicitly.

**Measured scope:** 745 tables · 512 person-scoped (excluded by structure) · 233 candidates · 92 populated
on at least one side.

---

## 1 · Industry code sets — reference data, near-static

Standard code sets. Large, slow-moving, identical on both sites, and **not authored here** — they are
loaded from external sources. Retain for reproducibility; version them by source release, not by edit.

| table | local / cloud | notes |
|---|---|---|
| `icd10_codes` | 46,876 / 46,876 | diagnosis codes |
| `medication_codes` | 30,125 / 30,125 | RxNorm |
| `cpt_codes` | 16,939 / 16,939 | procedure codes |
| `claim_status_codes` | 638 / 639 | ⚠ **differs by 1** |
| `payers_master` | 21 / 21 | |
| `carc_codes` | 17 / 17 | claim adjustment reason |
| `rarc_codes` | 17 / 17 | remittance advice remark |
| `modifier_codes` | 15 / 15 | |
| `place_of_service_codes` | 10 / 10 | |
| `adjustment_group_codes` | 5 / 5 | |

---

## 2 · CF forms — the clinical form definitions

**`dynamic_forms_configuration` is the CF forms data set.** It is the single largest piece of authored
configuration in the estate and the one most likely to be lost.

| | |
|---|---|
| rows | **4,816 / 4,815** |
| distinct `form_key` | **2,503 / 2,502** |
| of those, CF forms | **2,184** |
| practices carrying forms | 3 / 3 |
| columns | `practice_id, form_key, form_name, form_type, version, status, configuration_json` |
| status values | `active`, `draft`, `inactive`, `preprod` |
| person columns | **none** — safe to carry |

It is **practice-scoped and versioned**, with a lifecycle already expressed in `status`. Covers both
domains: medical CF keys (`acute_sick_visit_cf`, `addiction_medicine_cf`, `adhd_evaluation_pediatric_cf`,
`a1c_review`) and administrative surfaces (`admin_ai_flags_cf`, `admin_clearinghouse`) sit alongside the
Oasis clinical forms.

⚠ **`dynamic_forms` is NOT this table.** It carries `encounter_id`, `patient_id` and `portal_user_id` — it
holds **instances**, not definitions. The names differ by one word and the contents differ by kind.

**Excluded, all person-scoped:** `clinical_form_instances`, `form_submissions`,
`check_in_questionnaire_responses`, `patient_self_intakes`, `aesthetic_intakes`,
`portal_check_in_questionnaires`, `procedure_consent_forms`.

---

## 3 · Engine and platform configuration — the metadata that IS the platform

Per the platform architecture, applications are assembled from definitions by generic runtime engines.
**These tables are those definitions.** Losing them does not lose data; it loses the application.

| table | local / cloud | notes |
|---|---|---|
| `engine_configs` | 6,739 / 6,717 | menus, dashboards, screens |
| `engine_config_versions` | 6,769 / 6,717 | **append-only, TRUNCATE-guarded** |
| `practice_code_sets` | 14,704 / 14,704 | per-practice code selections |
| `ai_feature_flags` | 1,008 / 996 | |
| `cds_rules` | 770 / 771 | clinical decision support |
| `charge_master` | 179 / 311 | ⚠ **cloud has more** |
| `appointment_types` | 30 / 214 | ⚠ **cloud has far more** |
| `auth_required_rules` | 20 / 20 | prior-auth triggers |
| `scheduled_reports` | 12 / 12 | |
| `erx_pharmacies` | 6 / 9 | |
| `care_roles` | 6 / 6 | |
| `external_interfaces` | 2 / 2 | |
| `coverage_rules` | 0 / 1 | |
| `payer_rules` | 0 / 1 | |
| `provider_availability_templates` | 0 / 1 | |

---

## 4 · Oasis / aesthetics clinical configuration

The service catalogue and the requirements that make the consent and photograph gates enforceable.
**Without these rows the gates are installed and inert** — they have nothing to refuse against.

| table | local / cloud | notes |
|---|---|---|
| `clinical_service` | 4 / 4 | the service catalogue |
| `clinical_service_consent_requirement` | 10 / 10 | which consents a service demands |
| `clinical_service_photo_requirement` | 10 / 10 | which photographs, and whether they gate |
| `clinical_service_price` | 0 / 0 | defined, unpopulated |
| `clinical_service_treatment_area` | 0 / 0 | defined, unpopulated |
| `inventory_product` | 3 / 0 | product catalogue — ⚠ **absent in cloud** |
| `inventory_location` | 1 / 0 | ⚠ **absent in cloud** |

⚠ `inventory_lot` and `inventory_balance` are **transactional**, not configuration — stock movements, not
catalogue. Excluded.

---

## 5 · RBAC — authorisation configuration

Enforcement is ON in production. These tables define what enforcement *means*.

| table | local / cloud |
|---|---|
| `rbac_role_permissions` | 234 / 234 |
| `rbac_application_actions` | 73 / 73 |
| `rbac_feature_permissions` | 73 / 73 |
| `rbac_applications` | 25 / 25 |
| `application_rbac` | 21 / 21 |
| `rbac_roles` | 10 / 10 |

---

## Explicitly EXCLUDED, and why

**Person-scoped (512 tables)** — anything carrying `patient_id`, `encounter_id`, `user_id`,
`portal_user_id`, `provider_id` or `staff_id`. Clinical records, not settings.

**Entity tables** — `patients`, `users`, `portal_users`, `providers`, `practices`, `organizations`. They
pass the structural test on a technicality and are excluded by inspection. ⚠ **Tenancy caveat:**
`practices` is 5 local / 49 cloud and the UUIDs are mostly *different sets* — only 2 are shared. Config
keyed to a practice that does not exist on the target creates rows pointing at nothing, and
`clinical_service` has **no foreign keys**, so nothing in the database would stop it.

**`staging_*` (≈25 tables, incl. `staging_reference_codes` at 93,967 rows)** — seed and bulk-load
fixtures. They mirror configuration without being it; carrying them would propagate a fixture as though it
were policy.

**Transactional** — `claim_lines`, `payments`, `denials`, `appeals`, `remittance_batches`,
`notification_deliveries`, `autopilot_executions`, `erx_messages`, `partner_callback_queue`,
`document_versions`, `claim_status_history`, `patient_number_registry`.

**Infrastructure** — `schema_migrations` (the ledger; managed by the migration tooling, not carried).

---

## Differences worth a decision

Measured 2026-09-04. Each is a real divergence in configuration between the two sites:

| table | local | cloud | reading |
|---|---|---|---|
| `appointment_types` | 30 | **214** | cloud is authoritative |
| `charge_master` | 179 | **311** | cloud is authoritative |
| `engine_configs` | **6,739** | 6,717 | local ahead by 22 |
| `engine_config_versions` | **6,769** | 6,717 | local ahead by 52 |
| `ai_feature_flags` | **1,008** | 996 | local ahead by 12 |
| `inventory_product` / `inventory_location` | 3 / 1 | **0 / 0** | absent in cloud |
| `cds_rules` | 770 | **771** | cloud ahead by 1 |
| `claim_status_codes` | 638 | **639** | cloud ahead by 1 |

⚠ **Neither site dominates.** A configuration sync must be decided per table, in a direction, by someone
who knows which side is authoritative. There is no safe "make them match" here.

---

## How to carry this set

`bin/config-sync.mjs` implements the safe subset. It **refuses** unless the practice *and* its
organization exist on both sides by the same id; it **seeds, never merges** (refusing if the target
already holds rows for that practice); and before anything moves it **asks the schema** whether each
allowlisted table references a person — a structural guard, so it keeps working as tables change.

⚠ Its allowlist is currently the §4 Oasis tables only. **§1, §2, §3 and §5 are documented here but not yet
carried by any tool.** `dynamic_forms_configuration` — 4,816 rows of authored clinical forms — is the
largest gap and the most valuable thing in this document.

### ⛔ AND CARRYING IT IS BLOCKED ON A SCHEMA QUESTION, NOT A TOOLING ONE

**`dynamic_forms_configuration` has no derivable natural key.** Measured 2026-09-04 against every
candidate combination:

| candidate key | result |
|---|---|
| `(practice_id, form_key)` | not unique |
| `(practice_id, form_key, version)` | **710 collisions** |
| `(practice_id, form_key, status)` | **454 collisions** |
| `(practice_id, form_key, version, status)` | **454 collisions** |
| `(practice_id, form_key, form_name, version, status)` | **255 collisions** |
| every substantive column | **4,816 / 4,816 — 0 exact duplicates** |

✅ **There is no corruption.** Every one of the 4,816 rows is substantively distinct; nothing is a
duplicate record. ⛔ **But 260 key groups hold *different* `configuration_json` under one
`(practice_id, form_key, status)`** — e.g. `provider_panels` has 9 rows and 9 distinct payloads. Since
the surrogate `id` differs between sites (see the surrogate-key finding above), **a carry tool has no way
to decide which local row corresponds to which cloud row.**

⇒ **This needs a schema decision before any carry is built:** either a unique constraint that actually
identifies a form definition, or an explicit rule for which row wins. **Writing the carry tool first would
just encode a guess.**

⭐ **Contrast `engine_configs`, which does this correctly** — and which I nearly misreported. On
`(org_id, practice_id, config_type, config_key)` it shows 499 collisions and looks defective. **Adding
`stage` gives 6,739 / 6,739 unique.** It is well-keyed; the missing column was mine. **`stage` is the
pattern `dynamic_forms_configuration` lacks.** ⚠ *A uniqueness test is only as good as the columns it
includes, and an incomplete key makes healthy data look corrupt.*

---

## What this document does not do

- ~~**It does not compare CONTENTS**, only counts.~~ ✅ **RESOLVED 2026-09-04 — see the next section.**
  This page originally warned that two sites could hold 234 `rbac_role_permissions` rows saying different
  things. That has now been measured rather than left open, and the answer is that they do not.
- **It does not establish authority.** Where the sites differ, it reports the difference; it does not
  claim which is right.
- **It is a point-in-time measurement**, 2026-09-04. Counts drift. Re-measure before acting.

---

## ✅ CONTENTS COMPARED — the count blind spot is closed, and it was EMPTY

`bin/config-content-drift.mjs` hashes every column's value multiset **and** the whole-row multiset on
both sites, excluding (and naming) volatile timestamp columns. Result across all 39 tables:

| verdict | count | meaning |
|---|---|---|
| **identical** | **20** | content-verified equal, not merely count-equal |
| **surrogate keys only** | **4** | same configuration, different primary keys — *not drift* |
| **DIFFER** | **15** | genuinely different configuration |

⭐ **`SILENT CONTENT DRIFT: 0`.** The 15 tables that differ in content are **exactly** the 15 that differ
in count, and every count-equal table is either identical or keys-only. **No table quietly holds the same
number of rows saying different things.** That was the sharpest unmeasured risk on this page and it is now
measured. `rbac_role_permissions` — the one the original warning named — is **content-identical**.

⚠ **Verified by control.** Run against itself (`--source local --target local`) the tool reports 39/39
identical, so the hashes are deterministic and the findings are not artefacts. That control vouches for
the *no-false-alarm* direction only; detection is evidenced by the known 3-vs-0 `inventory_product` case.

### ⛔ The finding that matters most for any future carry tool: THE TWO SITES MINTED THEIR OWN KEYS

`rbac_roles` holds the **same 10 roles** on both sites — same `role_key`, same `label`, same
`description` — and a **completely different UUID on every row**:

| role_key | local id | cloud id |
|---|---|---|
| `admin` | `67e02bf1…` | `fca587db…` |
| `provider` | `1f3a396c…` | `ed220d5f…` |
| `super_admin` | `b2cdc293…` | `a0238e84…` |

Four tables are in this state: `rbac_roles`, `rbac_application_actions`, `auth_required_rules`,
`scheduled_reports`.

🔑 ***Any configuration carry keyed on `id` will not match rows across these two sites.* Carry on the
business key.** RBAC already survives this by construction — `rbac_role_permissions` joins on
**`role_key`, not `role_id`**, which is precisely why it compares identical while `rbac_roles.id` differs
on every single row. **That is the pattern any new config-carrying tool should copy**, and it is a
concrete argument for natural keys in configuration tables.

---

## ⛔ A RESTAGE DELETES PART OF THIS SET — `OAS-TKT-0125`

**Measured 2026-09-04, hours after this page was written.** A scoped practice purge removes
**configuration**, not only clinical data, and the repopulate does not restore all of it.

| table | purged | restored? |
|---|---|---|
| `clinical_service_consent_requirement` | 10 | ✅ |
| `clinical_service_photo_requirement` | 10 | ✅ |
| `scheduled_reports` | 6 | ✅ |
| **`erx_pharmacies`** | 3 | ⛔ **LOST** |
| **`external_interfaces`** | 1 | ⛔ **LOST** |

**The purge is not the defect.** It is practice-scoped and it *recorded exactly what it did* — which is
the only reason this was diagnosable. The defect is that **the two halves of a restage disagree about
what configuration is**: the populate does not know about every table the purge removes, so the
operation is lossy in a direction nobody was measuring.

⚠ **The loss is silent and cumulative.** Nothing fails. `erx_pharmacies` governs e-prescribing
destinations and `external_interfaces` governs partner connectivity — a practice that loses both keeps
working until someone tries to prescribe or exchange data. Every restage does it again.

⚠ **Production is currently the only surviving copy** — cloud was not purged and still holds
`erx_pharmacies` 3 and `external_interfaces` 2 for that practice. **That is backwards**, and it is the
sharpest argument for treating this set as a managed artefact rather than something that happens to
exist in a database.

✅ **What is structurally safe, and why.** `clinical_service` and the three `inventory_*` tables are
**pinned by referential integrity** from records the purge retains — 11 foreign keys point at
`clinical_service`, including `clinical_treatment_line` and `encounters`. **You cannot delete a service
a retained treatment line still references.** That protection is enforced by the database, not by the
purge remembering to spare it, which is the strongest form it could take.

**Open question, and it is a product decision rather than a technical one:** *should* practice-scoped
configuration survive a data restage? That turns on what a "practice" is — see `OAS-TKT-0125`.

---

## Re-measuring: `bin/config-drift.mjs` (counts) and `bin/config-content-drift.mjs` (contents)

```
node bin/config-drift.mjs         --source local --target cloud-claimsprocessing   # fast, counts
node bin/config-content-drift.mjs --source local --target cloud-claimsprocessing   # slower, contents
node bin/config-content-drift.mjs --source local --target cloud-claimsprocessing --detail   # WHICH ROWS
node bin/config-content-drift.mjs --source local --target cloud-claimsprocessing --table rbac_roles
```

**`--detail` is the one that makes the authority question answerable.** *"Which side of these 15 tables is
right?"* cannot be answered about a table; it can be answered about rows. It derives a business key, **tests
it for uniqueness on both sides before using it**, and lists the rows that are source-only, target-only, or
present on both with different values. Where no candidate key is unique it says so rather than pairing rows
on a key that does not identify them. Keys it derives today: `cds_rules`→`rule_key` ·
`charge_master`→`(practice_id, cpt_code)` · `appointment_types`→`(practice_id, name)` ·
`erx_pharmacies`→`(practice_id, ncpdp_id)` · `external_interfaces`→`(practice_id, adapter_key)` ·
`inventory_product`→`sku` · `ai_feature_flags`→`(practice_id, flag_name)`.

⚠ **Requires cloud credentials.** The tools fetch the cloud password from `gcloud` at use time and never
store it, so an expired session stops every cloud comparison until `gcloud auth login` is re-run.

Both tools also take `--source-database` / `--target-database`, so two databases on one instance can be
compared — the only way to exercise them against a differing pair with no cloud access.

Run the count check routinely and the content check before any carry or reconciliation. **Both are
read-only and neither has an `--apply`.** The content check names the differing COLUMNS, which is what
turns "these disagree" into a question a human can answer.

Read-only. Reports every table in this document with its counts on both sides, the drift, and the
**direction** — and has **no `--apply`, deliberately**, because neither site is authoritative and a tool
that guessed would destroy configuration in whichever direction it chose.

It also **re-asserts the structural guard at run time** rather than trusting this page: if any table in
the set has since acquired a `patient_id`/`encounter_id`/`user_id`, it says so loudly. The list above was
correct when written; tables change.

⚠ **This is not hypothetical.** Within an hour of this page being written the tool already showed
movement: `appointment_types` 214 → **215**, `erx_pharmacies` local 6 → **3**, `external_interfaces`
2/2 → **1/3**. **Current standing: 39 tables measured, 15 drifted.** Quote the tool, not this table.
