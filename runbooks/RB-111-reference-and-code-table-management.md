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

---

## 7. Four external vocabularies cannot report a version (criterion F)

> ⭐ **Corrected 2026-08-30: this section said SEVEN.** Three of the seven —
> `claim_condition_codes`, `claim_occurrence_codes`, `claim_value_codes` — are not vocabularies at all
> (§6c). **They were counted here because I read their names instead of their columns.** The remaining
> four are real and the finding stands, smaller.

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

---

## 12. Evidence

All counts measured read-only on `pfo-postgres` / `claimsprocessing`, schema `120`, via `pg_class` and
`information_schema`. **No reference or code table was written to** (OAS-TKT-0090 criterion J).
Supporting artifacts: `agentarch-741` (inventory, four populations, criterion F) and `agentarch-742`
(the structural rule, its false positive, and the refinement).
