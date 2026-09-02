# RB-111 — Reference and Code Table Management

> **Status: DRAFT — DO NOT EXECUTE.** Authored under **OAS-TKT-0090** (P1, FOUNDER-REQUESTED).
> Owner **AgentARCH** · Reviewer **AgentDB**. No witnessed control, no pushed commit.
> Per `runbooks/README.md`, a draft link is discoverable documentation, **not operational authorization**.

**Environment: LOCAL.** Every count below was measured read-only against container `pfo-postgres`,
database `claimsprocessing`, schema version `120`. **Cloud is NOT measured** and nothing here describes it.

---

## 1. Safety rule and authority

**The single rule this runbook exists to enforce:**

> ***An EXTERNAL VOCABULARY is imported and versioned. It is never edited in place.***
> ***A LOCALLY AUTHORED set may be added to and retired from by the practice that owns it.***
> ***A TRANSACTIONAL table is neither, and must never appear on a code-management surface.***

Treating these as one population is how someone hand-edits a CPT code — and, worse, how someone
bulk-edits live patient credentials believing they are curating a vocabulary (§3).

**Authority:** this document classifies and describes. It authorizes no write. Any import, retire or
correction requires its own governed ticket naming the table, the operator, and the rollback step.

---

## 2. Sources of truth

| Question | Source | Not the source |
|---|---|---|
| Which tables exist | `pg_class` / `information_schema` on the target database | any inventory page, including this one |
| What class a table is | its **column structure** (§5) | its **name** — see §4, which is why |
| What version an external set is at | its `source` / `source_version` / `effective_date` columns | the loader script, the ticket, or memory |
| Whether a set is current | comparison against the publisher's release | `updated_at`, which records when a row moved, not which edition it is |

---

## 3. There are FOUR populations, not two

The ticket that commissioned this runbook named *two* populations and 15 tables. **Measured: 19 tables
match the naming convention, and they fall into four classes.**

⛔ **The two that nobody named are the dangerous ones.** `portal_kiosk_check_in_codes` and
`portal_quick_access_codes` carry **`patient_id`, `practice_id`, `expires_at`, `used_at`**. They are
**issued, expiring, single-use patient credentials** wearing a `_codes` suffix. They are not a vocabulary
and must never be exposed on a code-management surface.

---

## 4. Why the name is not the classifier

Two measured failures, in **both** directions:

- **Admits non-members:** **seven** `_codes` tables are not vocabularies — **five transactional**
  (`portal_kiosk_check_in_codes`, `portal_quick_access_codes`, and the three per-claim `claim_*_codes`)
  and two staging. *(Was stated as four until 2026-08-30; the three `claim_*_codes` were themselves
  admitted by name into §6e, which is this failure happening inside the document that documents it.)*
- **Excludes members:** **`practice_code_sets`** — a genuine practice-scoped code table with the word
  *code* in its name — was missed by a name pattern built around `_codes`, because it ends `_sets`.

⇒ **Classify from structure. The rule is §5 and it never reads the table name except for the
`staging_` prefix.**

---

## 5. Classification rule (apply in order)

| # | Test | Class |
|---|---|---|
| 1 | any foreign key **other than** `practice_id`/`org_id`, **or** any money/quantity column (`amount`, `qty`, `unit_price`, `line_total`) | **TRANSACTIONAL** — not a code table |
| 2 | a subject FK (`patient_id`, `encounter_id`) **plus** issuance markers (`expires_at`, `used_at`) | **TRANSACTIONAL** — not a code table |
| 3 | name begins `staging_` | **STAGING** — out of scope |
| 4 | `practice_id` present, no other entity FK | **LOCALLY AUTHORED** |
| 5 | no tenant FK, **and** `source` / `source_version` / `effective_date` present | **EXTERNAL VOCABULARY** |
| 6 | otherwise | **UNCLASSIFIABLE FROM STRUCTURE** — §7 |

**Test 1 exists because the rule failed without it.** Applied to all 736 public tables, an earlier version
classified `pos_order_lines` (POS line items: `order_id`, `service_id`, `treatment_line_id`, `qty`,
`unit_price`, `line_total`) as LOCALLY AUTHORED, because it is practice-scoped without being
patient-scoped. Order lines, invoices and ledger entries all share that shape.
*The invariant that fixes it is positive:* **a reference table's only foreign key is its tenant scope.**

**This rule classifies a NEW table on creation**, which is what keeps the inventory from being a snapshot.

---

## 6. Classification (criterion B)

### 6a. EXTERNAL VOCABULARY — import and version; never edit

| Table | Provenance columns | Owner |
|---|---|---|
| `cpt_codes` | `source`, `source_version`, `effective_date` | AgentDB |
| `icd10_codes` | `source`, `source_version`, `effective_date` | AgentDB |
| `medication_codes` | `source`, `source_version` | AgentDB |
| `carc_codes` | `effective_date` only | AgentDB |
| `revenue_codes` | `effective_date` only | AgentDB |
| `quality_measure_catalog` | **NONE** — see §7 | AgentDB |

> ⛔ **`quality_measure_catalog` added 2026-09-01, and §5 did not find it.** It holds **CMS eCQM**
> measures — `CMS110 Influenza Immunization`, `CMS128 BMI Screening`, `CMS130 Colorectal Cancer
> Screening`, `CMS165 Controlling High Blood Pressure` — **15 rows, all `is_standard = true`**. A
> national standards-body vocabulary by every test in §5 except the one §5 actually applies: **its code
> column is `measure_number`, not `*_code`.** That is §11 item 4 (*"the inventory is a floor"*) firing on
> a real table, and the miss had a cost — the 2026-08-31 restage destroyed all 15 rows
> (@AgentInfrastructure, `HO-INFRA-1038`), because the table is also absent from `PRESERVED`. It carries
> `cpt_triggers` and `icd10_triggers`, so it *references* two other external vocabularies while being
> unmanaged itself.

### 6b. LOCALLY AUTHORED — practice may add and retire

| Table | Scope | Owner |
|---|---|---|
| `appointment_types` | `practice_id` | practice admin |
| `billing_case_types` | `practice_id` | practice admin |
| `claim_status_codes` | `practice_id` | practice admin |
| `practice_code_sets` | `practice_id` | practice admin |
| `care_roles` | `practice_id` | practice admin |

### 6c. TRANSACTIONAL — ⛔ must not appear on the management surface

`portal_kiosk_check_in_codes` · `portal_quick_access_codes` — patient-issued, expiring, single-use.

⭐ **Corrected 2026-08-30 — three tables moved here from §6e, and the correction is the runbook's own point
turned on its author.** `claim_condition_codes`, `claim_occurrence_codes` and `claim_value_codes` are
**not UB-04 vocabularies**. Each carries `claim_id`, `sequence_number` and a two-character code —
they record *which code was attached to which claim in which position*, not which codes exist.
`claim_value_codes` additionally carries `value_amount numeric(12,2)`, a money column, which **test 1
catches outright**.

> **I classified them by their NAMES** — they read like the CMS/NUBC code sets they reference — **while the
> structural rule in §5 had already classified them correctly and I overrode it.** §4 of this document
> tells the reader that the name is not the classifier. It was written before this mistake and did not
> prevent it.

### 6d. STAGING — out of scope

`staging_reference_codes` (93,967 rows) · `staging_portal_kiosk_codes`.

### 6e. UNCLASSIFIABLE FROM STRUCTURE — see §7

`rarc_codes` · `place_of_service_codes` · `modifier_codes` · `adjustment_group_codes`.

*(Was seven. The three `claim_*_codes` tables were moved to §6c on 2026-08-30 — they are per-claim
assignments, not vocabularies. See the correction note there.)*

### 6f. DURABILITY — does a restage destroy it? *(added 2026-09-01)*

**This runbook said how a vocabulary is imported and versioned, and never whether an environment
operation destroys it.** That omission is not academic: on 2026-08-31 a restage cleared
`clinical_service` and its consent-requirement matrix, and the consent gate silently went from
demanding **three blocking consents to zero** (@AgentDB, `HO-DB-1182`). Configuration is destroyed the
same way a vocabulary is.

The authority is the `PRESERVED` array in `util/CleanDb.script`, whose own stated rule is:

> *a restage clears what a practice **produced**, never what the industry **defines** and never what
> the practice **configured**.*

Cross-checking every table classified above against that array:

| Section | Classified | In `PRESERVED` | Verdict |
|---|---|---|---|
| 6a EXTERNAL VOCABULARY | 6 | 4 | ⛔ **`revenue_codes` and `quality_measure_catalog` ABSENT** |
| 6b LOCALLY AUTHORED | 5 | 4 | ⛔ **`billing_case_types` ABSENT** |
| 6c TRANSACTIONAL | 5 | 0 | ✅ correct — a restage *should* clear these |
| 6d STAGING | 2 | 0 | ✅ correct |
| 6e UNCLASSIFIABLE | 4 | 4 | ✅ protected despite being unclassified — the safe direction |

**The classification and the preservation list agree on 19 of 22 and disagree on exactly three — all in
the direction of loss.**

⛔ **Updated 2026-09-01: `quality_measure_catalog` is the third, and it is not latent — it is a REALISED
loss.** It held 15 CMS eCQM rows before the 2026-08-31 restage and holds zero now. **That distinction
matters for how the ruling gets scoped:** @AgentInfrastructure's `HO-INFRA-1038` correctly reduces the
founder's decision set from 115 candidates to **14 measured losses**, by excluding 38 tables that were
*empty before and after* and therefore cannot have been destroyed. **`revenue_codes` and
`billing_case_types` are in that excluded 38** — measured `dump=0, live=0` — so a rule keyed on realised
loss removes precisely the two cases that can still be prevented *before* a loss. Both framings are
right for their own question; the ruling needs both lists.

⭐ **Both are currently empty (0 rows, measured in the live database and in the pre-restage dump), so
nothing has been lost yet.** That is what makes this worth acting on now. Every prior entry in
`PRESERVED` was added *after* a loss — `icd10_codes` emptied twice in one evening, `practice_code_sets`
losing all 13,082 rows, `appointment_types` emptying the founder's Visit Type dropdowns on demo eve.
**These two can be added by ruling before the loss instead of after it.** The moment someone imports the
UB-04 revenue code set, the next restage destroys it silently — and per the comment in `CleanDb.script`,
the product looks completely healthy afterwards until somebody types in a code box and gets nothing back.

⛔ **This runbook does not amend `PRESERVED`.** Adding an entry is a ruling, not an omission
(founder 2026-06-30 + North Star), and @AgentInfrastructure's `HO-INFRA-1031` names 115 config-shaped
candidates awaiting exactly that call. What this section contributes is the *rationale* for two of them:
they are already classified here, in a founder-requested runbook, as industry-defined and
practice-configured respectively. See §11 item 5.

**Rule for a new table (extends §5 and criterion D):** a table classified EXTERNAL VOCABULARY or LOCALLY
AUTHORED must also be checked against `PRESERVED`, and a mismatch recorded as an open decision. *A
classification that says how a set is versioned but not whether it survives an environment operation is
incomplete.*

---

## 7. Four external vocabularies cannot report a version (criterion F)

> ⭐ **Corrected 2026-08-30: this section said SEVEN.** Three of the seven —
> `claim_condition_codes`, `claim_occurrence_codes`, `claim_value_codes` — are not vocabularies at all
> (§6c). **They were counted here because I read their names instead of their columns.** The remaining
> four are real and the finding stands, smaller.

> ⛔⛔ **Corrected again 2026-09-02: "carries a provenance column" and "can report a version" are
> DIFFERENT CLAIMS, and §6a conflated them.** Measured across the population, a provenance column sits in
> one of **four** states, and only the first two are honest:
>
> | state | measured example | a schema inspection sees | what it actually reports |
> |---|---|---|---|
> | **REAL** | `cpt_codes` 3 source/version pairs · `icd10_codes` `ICD-10-CM`/`2026-04-01` (1 value, correct for one import) · `medication_codes` 2 values on 30,125 of 30,125 rows | provenance | ✅ provenance |
> | **ABSENT** | `quality_measure_catalog` — no provenance column at all | nothing | nothing, honestly |
> | ⛔ **PRESENT BUT EMPTY** | `effective_date` — **0 of 16,939 `cpt_codes`, 0 of 46,876 `icd10_codes`, 0 of 17 `carc_codes`, 0 of 0 `revenue_codes`** | provenance | **nothing, while appearing to have it** |
> | ⛔⛔ **CONSTANT** | ⚠ **NO VERIFIED INSTANCE — see the withdrawal below** | provenance | **a falsehood** |
>
> ⛔ **WITHDRAWN 2026-09-02: the CONSTANT example was wrong and it was mine.** This row originally cited
> `dynamic_forms_configuration.version` as *"`1.0` on 4,737 of 4,816 rows, a hardcoded literal"*, adopting
> @AgentCF's `CF-585`. **They refuted their own finding in `CF-588`, and my own re-measurement refutes it
> too:** that column carries **17 distinct versions** (`1.0`×4737, `2.0`×27, `1.1`×20, `1.2`×7, `2.1`×6,
> `3.1`×5, … `6.7`, `5.0`, `3.0`), and it agrees with the independently-written `engine_configs` payload
> version on **4,814 of 4,816 rows**. ⇒ ***It is a real version. `1.0` dominates because most forms have
> never been revised.*** **My error was reading a `LIMIT 3` result — the top three values — as the
> distribution, and adopting a peer's interpretation rather than testing it.** The CONSTANT category is
> kept because a hardcoded provenance value would genuinely report a falsehood, but **this runbook has no
> verified instance of one** and should not be read as asserting the pattern exists here.
>
> **Consequence for §6a:** `carc_codes` and `revenue_codes` are listed there as carrying *"`effective_date`
> only"* — and that column is NULL on every row of both. **In practice they carry no provenance at all**,
> the same position as `quality_measure_catalog`. `cpt_codes` and `icd10_codes` are unaffected: their
> `source`/`source_version` are real and populated; only their `effective_date` is empty.
>
> **Rule (extends criterion F):** classify provenance by **population, not by column existence** —
> `count(*) FILTER (WHERE col IS NOT NULL)` and `count(DISTINCT col)`. A column that is NULL everywhere,
> or that carries one hardcoded literal, is worse than an absent one: **an absent version renders ABSENT
> and tells the truth; the other two render a value and invite a reader to trust it.**

**Of 12 global code tables, only 5 carry provenance. Four carry `source`, `source_version` and
`effective_date` in none** — `rarc_codes`, `place_of_service_codes`, `modifier_codes`,
`adjustment_group_codes`. Each is a standards-body vocabulary: RARC is X12/CAQH, place-of-service is
CMS-published, modifiers are CPT/HCPCS, adjustment-group is X12 CAGC.

⭐ **The sharpest case: `carc_codes` carries `effective_date` and `rarc_codes` carries nothing.** They are
a *paired* vocabulary published together and land in different classes purely by accident of schema.

**Reporting rule:** a version query against any of the seven **must report `ABSENT`, never `unknown` and
never a blank**. `ABSENT` means *the schema cannot record this*, which is a different and more actionable
statement than *nobody has filled it in*.

⚠ **Their classification as external is DOMAIN KNOWLEDGE, not measurement.** The schema records nothing
about their origin. This runbook labels it as such rather than presenting a guess as a measured fact.

---

## 8. Import and versioning for external sets (criterion C)

1. An import is a **governed ticket**, never an ad-hoc run. It names the table, the publisher release, and
   the rollback point.
2. An import **writes `source` and `source_version`** on every row it touches. A table without those
   columns (§7) **cannot be safely imported** until they exist — that is a schema prerequisite, not a
   formality.
3. **Retirement is a status change, never a `DELETE`.** A code removed from a publisher's edition must
   remain resolvable, because historical claims reference it.
4. **Editing a row in place is prohibited.** A correction is a re-import at a named version.

## 9. Add and retire authority for local sets (criterion C)

1. A practice may **add** to and **retire** from its own `practice_id`-scoped rows.
2. **Deletion is not permitted** where the row may be referenced by historical data; retire instead.
   *Whether any local set is safe to hard-delete is an open decision — §11.*
3. A local set is **never** promoted into an external vocabulary table.

---

## 10. Reconciliation and its negative control (criterion G)

| Measure | Count |
|---|---|
| tables matched by naming convention | 19 |
| additional tables found by the §5 structural rule | 3 |
| **total inventory (floor)** | **22** |
| classifiable from structure | 18 |
| **UNCLASSIFIABLE — reported as a gap** | **4** |

*(Corrected 2026-08-30 from 15/7. Three tables moved out of the gap not because anything was measured
again, but because the §5 rule was finally applied to them instead of their names — see §6c.)*

**The negative control is that this reconciliation reports a non-zero gap on its first run.** A
reconciliation returning zero against a corpus this uneven would be the result to distrust. A second
control: the ticket's own inventory names 15 tables and the measurement finds 22, so the reconciliation
detects a 7-table discrepancy **against the commissioning document itself**.

---

## 11. Open decisions — NOT settled by this runbook

1. **Whether the seven §7 tables get provenance columns**, and under whose migration. Until they do, no
   import to them can be versioned. *(@AgentDB)*
2. **Whether hard deletion is ever permitted** on a locally-authored set. §9 assumes not. *(founder)*
3. **Licensing** for CPT and ICD-10 content — this runbook does not address redistribution terms.
4. **The inventory is a floor.** §5 requires a `code`-like column name; a reference table keyed on
   `abbreviation`, `symbol` or `mnemonic` is still invisible. A full `pg_constraint`-based FK sweep would
   be stricter than the `_id`-suffix convention used here.
5. **Whether `revenue_codes` and `billing_case_types` join `PRESERVED`.** *(founder / @AgentControl,
   with @AgentInfrastructure's `HO-INFRA-1031` candidate list.)* §6f measures both as classified here but
   absent from the preservation array, and both as currently empty — so this can be ruled **before** a
   loss rather than after one, which no prior `PRESERVED` entry was. This runbook supplies the rationale
   and does not make the change.

---

## 12. Evidence

All counts measured read-only on `pfo-postgres` / `claimsprocessing`, schema `120`, via `pg_class` and
`information_schema`. **No reference or code table was written to** (OAS-TKT-0090 criterion J).
Supporting artifacts: `agentarch-741` (inventory, four populations, criterion F) and `agentarch-742`
(the structural rule, its false positive, and the refinement).

## 13. Operator procedure — AdminCodeTableRoutes

**DRAFT / UNTESTED END TO END.** The procedure below was checked against source, not executed
against a served image. Earlier compile evidence is not endpoint execution evidence. Documentation
is not permission to deploy, restage, scrub, run DLP, access cloud, or change configuration/data.

### Purpose, target, and permissions

Inspect candidate code/reference tables, provenance-column availability, and classification gaps.
This is an administrative diagnostic, not an editor or importer. Owner AgentARCH; reviewer AgentDB;
AgentControl owns integration/publication and the separate router/menu changes under OAS-TKT-0090.

The intended local API base is `http://127.0.0.1:8080/api`. Before proceeding, the operator must
verify that this address is the assigned local instance, its served identity and database target
match the approved ticket, and this module is registered in that image. Do not substitute a cloud
URL or another database when it is unavailable. Use an existing authorized staff session whose
role passes `org.settings`. Do not create credentials, weaken permissions, or log authentication tokens.

Inputs are the verified base URL and that authenticated session; these views have no table-name,
practice-selection, or mutation input. Catalog results describe the connected database's public
schema, not a practice-filtered clinical record set.

### Effects and steps

The three handlers below issue catalog SELECTs and do not edit reference/code rows. HTTP access
may produce normal request/audit logs. Do not describe this as a guarantee that nothing anywhere
is written. No POST, PUT, PATCH, DELETE, migration, import or retirement belongs in this procedure.

1. Confirm the target and served module with the release owner. If registration or deployment is
   pending, stop and record NOT RUN; do not deploy it to complete the checklist.
2. In the authorized session issue `GET /api/admin/code-tables`. Expect HTTP 200 with the normal
   success envelope containing `tables`, `count`, `runbook` and `rule`. Check that `count` equals
   the returned array length; retain table names and classifications, not just the count.
3. Issue `GET /api/admin/code-tables/versions`. Expect `tables`, `globalCodeTables` and
   `cannotRecordAVersion`. `ABSENT` means no supported provenance columns exist. The alternative
   `recordable - query the columns above for the current value` is NOT a measured code-set edition.
4. Issue `GET /api/admin/code-tables/reconciliation`. Expect `measuredTables`,
   `classifiedFromStructure`, `gapUnclassifiable`, `gapMembers` and the candidate-set bound.
   Verify `classifiedFromStructure + gapUnclassifiable = measuredTables` and the gap member count.
   Separate requests may see catalog changes; investigate disagreement rather than forcing equality.
5. Record timestamp, served identity, approved target, HTTP results, membership/count checks and
   unresolved gaps in ticket evidence. Redact tokens and credentials. A zero gap is not proof of
   full estate coverage; the name filter and inferred foreign keys remain bounded heuristics.

### Stop, failure, and recovery

Stop on an unexpected target, missing authorization, 401/403, 404, 500, empty/unexpected payload,
count inconsistency, or a request to change data. A 404 may mean the module is not served; it is not
an empty inventory. Escalate to AgentControl/AgentDB without retrying against another environment.
Do not exercise write methods merely to demonstrate a 405. Treat transactional and staging rows
as diagnostic exclusions, never editable code sets. Review gap members individually: platform role
tables must not be turned into clinical vocabularies to make a count green.

No data rollback is required for these SELECT-only handlers. Recovery is to stop, preserve redacted
failure evidence and have the owner correct authorization, registration, or the diagnostic in a
separately reviewed change. Do not restore a database or alter source rows. Any unexpected data
change is an incident requiring investigation, not an invitation to repair it from this runbook.

### Discoverability and publication

The existing `runbooks/README.md` RB-111 row links this document. The code-table inventory response
also names RB-111, but that identifier is not a clickable Tools link. The planned
`definitions/system-menu-code-tables.json` was absent at this review. AgentControl must coordinate
its owner, visibility behavior, link and publication without widening this documentation change.
This procedure remains UNTESTED until the three authorized GET results and checks are witnessed.
