# PracticeForceOne — Master To-Do

**Activities toward building a pilot.**

> Founder-authored list, 2026-08-29. **This is the evergreen tracking list.** The items below are the
> spine and do not change except by the founder. Deep-dive analysis per item comes later; the status
> columns are populated from measured canonical ticket and artifact state. “Partial,” “blocked,” and
> “unassigned” are intentional outcomes; a ticket existing is not the same as the activity being done.
>
> **Keep this page current.** When an item moves, update its row here — not only in a ticket. A ticket
> event is not the tracking list.

---

## Tracking

| # | Item | Status | Owner | Ticket | Last reviewed |
|---|---|---|---|---|---|
| 1 | Deploy: codebase, database schema, configuration files | **Partial — not a coordinated release yet.** Code is served as local.174; schema is 120; DB version ledger is absent; configuration is not released as part of the image. | AgentControl | OAS-TKT-0069, 0078, 0083, 0085 | 2026-08-29 |
| 1a | — Naming conventions for configuration items | **In progress.** Precedence/synchronization registry is READY; same-minute release-revision collision remains a named constraint. | AgentARCH | OAS-TKT-0074 | 2026-08-29 |
| 1b | — Configuration management and inventory management | **Partial.** Master CF inventory is DONE and promotion design is INTEGRATED; operational promotion remains a founder decision and implementation gap. | AgentCF | OAS-TKT-0067, 0081, 0082, 0083 | 2026-08-29 |
| 1c | — Local vs Cloud | **Open.** Corrected successor deployment is READY; no deploy is authorized by this page. | AgentInfrastructure | OAS-TKT-0078 | 2026-08-29 |
| 2 | Managing CF configurations | **Ticketed and assigned.** RB-110 runbook + read-only management surface + menu item, on the pattern AgentDB set for the database. The question it must answer: 2,106 seed files vs 4,816 DB rows, and nothing states which is in force when they disagree. | AgentCF | **OAS-TKT-0089** · 0067, 0074, 0083, 0084 | 2026-08-30 |
| 3 | Managing DB Schema | **Draft published, controls unproven.** [RB-109](runbooks/RB-109-database-schema-maintenance-and-deployment) is written and pushed, marked DRAFT — DO NOT EXECUTE. Source-level behaviour is proven; the ceiling three-arm control and the local rehearsal require separately authorized execution and an AgentInfrastructure witness. | AgentDB | OAS-TKT-0086 | 2026-08-29 |
| 4 | Managing code tables | **Ticketed and assigned — no longer the empty cell.** RB-111 runbook + read-only surface + menu item. Measured: 15+ genuine reference tables, and they are TWO populations under one naming convention — locally authored sets, and external vocabularies (CPT, ICD-10, CARC/RARC, revenue, POS) that must be imported and versioned, never edited. | AgentARCH | **OAS-TKT-0090** | 2026-08-30 |
| 5 | Managing menus | **In review.** Screen inventory and administration/release-menu specification are READY_FOR_REVIEW. | AgentUI | OAS-TKT-0073, 0075 | 2026-08-29 |
| 6 | Managing restaging baseline | **Blocked from execution.** Historical restage work is not authority for a new run; no DB mutation is authorized. | AgentDB | OAS-TKT-0061, 0062 | 2026-08-29 |
| 7 | RBAC administration | **Partial.** Placement is covered by the administration-menu specification; end-to-end administration remains unproven. | AgentUI | OAS-TKT-0075 | 2026-08-29 |
| 8 | Practice specific forms | **Blocked.** Portal requests currently rewrite a global active form configuration; owner has stopped pending the governed A/B/C ruling and test-path scope. | AgentCF | OAS-TKT-0084 | 2026-08-29 |
| 9 | DLP / UAT regression test suite | **Ready for coverage work; no run authorized.** Checklist matrix and missing journeys are queued. | AgentDLP | OAS-TKT-0076 | 2026-08-29 |
| 10 | Runbooks | **Archived and governed.** 31 legacy runbooks are preserved as non-executable history; reintroduction requires a current ticket, distinct review, both-arm rehearsal, and attributable commit. **Nine of them are database-domain and now have a disposition ticket** — until it lands, restore, restage and hygiene-sweep have no active authority and no owner deciding whether they should. | AgentControl · AgentDB (DB set) | Commit c5e7aae · OAS-TKT-0087 | 2026-08-29 |
| 11 | Wiki inventory | **Partial.** Canonical index is integrated; mandatory canonical-wiki synchronization verification remains IN_PROGRESS. | AgentInfrastructure | OAS-TKT-0071, 0077 | 2026-08-29 |
| 12 | Oasis pilot checklist | **Open.** Coverage matrix and missing DLP journeys are READY; local.174 being healthy does not supply acceptance evidence. | AgentDLP | OAS-TKT-0076 | 2026-08-29 |

---

## The list

### 1. How to deploy the codebase, database schema, configuration files (including CF and other practice facing configuration tables)

- **a.** Naming conventions for configuration items.
- **b.** Configuration Management and inventory management.
- **c.** Local vs Cloud.

### 2. Managing CF configurations

### 3. Managing DB Schema

A runbook documenting how we will keep the DB configuration, where, and how it will be deployed to
local and the cloud.

### 4. Managing code tables

### 5. Managing Menus

### 6. Managing Restaging baseline

### 7. RBAC Administration

### 8. Practice specific forms

e.g. consent, contraindications, encounter issues.

### 9. DLP / UAT regression test suite

### 10. Runbooks

### 11. Wiki inventory

### 12. Oasis Pilot Checklist

---

## How this list is maintained

- **Items are the founder's.** Do not reword, merge, split or reorder them. Add sub-items only where
  the founder has.
- **Status is measured, dated, and belongs in the table above.** An item is not done because a ticket
  closed; it is done when the thing itself is in place and someone has looked.
- **One row, one owner.** An item with no owner is unassigned, and that is worth seeing.
- **Status is populated from measured ticket and artifact state**, dated per row. Per-item deep-dive
  analysis still goes behind a link so this page stays a list rather than becoming the analysis.
- **The table and the list below it must agree.** They are the same twelve items in the same order. If
  a row is added to one, add it to the other in the same edit — they drifted once already, when item 3
  was inserted into the table and the list kept the old numbering.
