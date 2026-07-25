# Specialty Table Classification and Migration Recommendation

**Owner:** AgentDB · **Date:** 2026-07-25 · **Measured against:** the production database (497 tables,
row counts read over JDBC) joined to every `CREATE TABLE IF NOT EXISTS` in `util/` + `server/` and to
the canonical XML.

Deliverable 6 of the founder's clinical-documentation directive: *"Inventory existing specialty
tables and classify each as canonical structured entity / optional structured extension / obsolete or
duplicative / infrastructure only,"* and produce a migration recommendation.

**Nothing here has been migrated or deleted. No production data will be moved or dropped without
explicit founder approval.** This is the inventory and the proposal.

---

## The headline

**587 tables** are creatable by route code. In production:

| | Tables | What it means |
|---|---|---|
| **Never created** | **229** | the runtime `CREATE TABLE IF NOT EXISTS` only fires on first request — these endpoints have never been called once, in production |
| **Exist but hold zero rows** | **286** | created by a call at some point; nothing ever saved |
| **Hold data** | **72** | the real operational data layer |

So of 587 designed tables, **72 (12%) carry data**. The other 88% are the cost of the
"add a route that creates its own table" reflex the documentation directive ends.

## Classification

| Bucket | Count | Rule applied | Disposition |
|---|---|---|---|
| **A — canonical structured entity** | **83** | in the canonical XML, or a core clinical/financial entity the platform calculates, validates, exchanges or trends on (patients, encounters, orders, results, medications, claims…) | keep; promote the stragglers into the canonical XML |
| **B — optional structured extension** | **252** (228 empty) | real structured shape, but only its own screen consumes it | leave in place; **do not** bind documentation templates to it |
| **C — obsolete / never used** | **186** | table absent from production — its endpoint has never been called | retire the DDL (see below) |
| **D — infrastructure only** | **66** | config, queue, log, event, cache, catalog, session — not clinical content | out of scope for the document model |

Full per-table detail: `specialty_table_classification.tsv` (table · owning module · exists ·
rows · in canonical XML · modules referencing · classification).

### The operational core (top of bucket A, by rows)

`source_record_events` 13,660 · `notification_deliveries` 6,054 · `provider_availability` 5,703 ·
`clinical_orders` 5,694 · `dynamic_forms` 5,331 · `engine_configs` 3,766 ·
`dynamic_forms_configuration` 3,121 · `ai_feature_flags` 982 · `documents` 890 ·
`portal_audit_events` 683 · `document_versions` 626 · `review_attestations` 516 · `cds_rules` 483 ·
`patient_addresses` 460 · `portal_patient_requests` 455 · `patient_alerts` 434 ·
`patient_visit_status` 427.

---

## Recommendation

### 1. Do not bind documentation templates to bucket B. (No approval needed — it is a rule, not a change.)

The 252 B tables are why the "bind the catalog to the tables that already exist" idea is wrong.
Binding ~1,821 templates to them would cement 537 non-canonical tables permanently. All clinical
documentation goes to the one canonical document entity per
[PracticeForceOne Clinical Document Contract](PracticeForceOneClinicalDocumentContract). B tables
keep serving their own screens where a structured requirement genuinely exists.

### 2. Promote two A-bucket tables into the canonical XML. (Low risk, additive.)

Only **two** tables carry real data while sitting outside the governed schema:

| Table | Rows | Owner | Why it qualifies |
|---|---|---|---|
| `patient_immunizations` | 163 | `ImmunizationsRoutes` | immunization history is exchanged (registries), drives forecasting and quality measures |
| `diagnostic_orders` | 154 | `DiagnosticOrdersRoutes` | orders drive work queues, results matching and interoperability |

Both are already-existing tables; promotion means adding them to `ClaimsProcessingDdl.xml` +
`Make.xml` + `Components.xml` and regenerating, exactly as `CLINICAL_FORM_INSTANCES` was added. **No
data moves.** ⚠️ Blocked on the toolchain gap in §5 below.

### 3. Retire the 186 never-created tables — as *code*, not as data. (Safe: there is nothing to delete.)

These 186 tables **do not exist in production**. Retiring them means deleting dead
`CREATE TABLE IF NOT EXISTS` blocks from route modules — there is no data, no table, and nothing to
roll back. It removes 186 latent schema objects that would otherwise be created by the first stray
request, each carrying a DDL-inside-a-request-path risk.

Recommended sequencing: retire only alongside the retirement or rebinding of the route that creates
them, so the two stay consistent. **Founder approval requested** for the principle; the execution is
per-module and reversible by git.

### 4. Leave the 286 empty-but-existing tables alone for now.

Empty is not proof of uselessness — some are awaiting a feature that is genuinely coming. Revisit
after the documentation system is live and it is clear which specialty screens survive. Deleting an
empty table is cheap later; deleting one someone was about to use is not.

### 5. ⛔ Founder decision needed — the generator toolchain gap

The patched JAC generator (`~/.codex/memories/claimsprocessing-local-jdk23` +
`claimsprocessing-jac23-jac.jar`) **does not exist on the current build machine**. Regenerating with
the bundled JDK-24 generator instead rewrote all 106 pre-existing `*Crud.script` files, downgrading
typed JDBC binding to string binding:

```
setTimestamp(2, …getValueTimestamp())  with Types.TIMESTAMP
   ->  setString(2, …toString())       with Types.VARCHAR
```

Those 106 regenerated files were reverted and are **not** shipped. But the consequence is real:

- **Any agent who regenerates the data layer on this machine silently regresses all 106 tables.**
- The new `CLINICAL_FORM_INSTANCESCrud` was necessarily generated this way, so it is untyped-bound
  while every other table is typed-bound. It should work (`stringtype=unspecified` on the pool), and
  the end-to-end proof tests it — but it is a known asymmetry.
- Recommendation 2 (promoting the two tables) needs regeneration, so it is **blocked** until the
  toolchain is restored.

**Ask:** restore the patched toolchain on the build machine (or bless the untyped generator output as
the new baseline after review). Until then, treat data-layer regeneration as a gated operation.

---

## Method and caveats

- Row counts are `pg_stat_user_tables.n_live_tup` — PostgreSQL's live-tuple estimate. Exact enough to
  separate empty from populated; not an exact count.
- A table is attributed to the module whose source contains its `CREATE TABLE`. A table created by
  one module and written by another is credited to the creator.
- Bucket assignment is **rule-based, not hand-reviewed per table**: canonical-XML membership and
  core-entity name matching drive A; name suffix drives D; existence and row count drive C and B.
  The buckets are a starting point for review, not a verdict — in particular, some B tables are
  arguably A once someone states a reporting requirement for them.
- Measured 2026-07-25. Re-measure before acting; the schema changes frequently.

Related: [PracticeForceOne Clinical Document Contract](PracticeForceOneClinicalDocumentContract) ·
[PracticeForceOne Specialty Forms](PracticeForceOneSpecialtyForms)
