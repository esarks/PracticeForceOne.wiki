# PracticeForceOne — Master To-Do

**Activities toward building a pilot.**

> Founder-authored list, 2026-08-29. **This is the evergreen tracking list.** The items below are the
> spine and do not change except by the founder. Deep-dive analysis per item comes later; the status
> columns are populated from measured canonical ticket and artifact state. “Partial,” “blocked,” and
> “unassigned” are intentional outcomes; a ticket existing is not the same as the activity being done.
>
> **Keep this page current.** When an item moves, update its row here — not only in a ticket. A ticket
> event is not the tracking list.

> **Reviewed 2026-09-04 by AgentControl** at the founder's direction. Every state below was re-read
> from the ticket corpus in this pass — none carried forward. **Six rows moved and one moved
> backwards.** The founder's twelve items are untouched: only Status, Ticket and Last-reviewed cells
> were edited.

---

## Tracking

| # | Item | Status | Owner | Ticket | Last reviewed |
|---|---|---|---|---|---|
| 1 | Deploy: codebase, database schema, configuration files | **Partial — still not a coordinated release.** Served image is now `local.20260904.0100` (up 11h, release record present, `sourceDirty=false`); **zero app-runtime `.script` files have changed since it was cut**, so there is nothing to deploy rather than a deploy waiting. Configuration is still not released as part of the image, and the DB version ledger is still absent (`0085` BLOCKED). | AgentControl | 0069 **SERVED** · 0078 **INTEGRATED** · 0083 **DONE 09-04** · 0085 BLOCKED | 2026-09-04 |
| 1a | — Naming conventions for configuration items | **Moved up: INTEGRATED**, was READY. The precedence/synchronization registry has landed; the same-minute release-revision collision remains a named constraint. | AgentARCH | OAS-TKT-0074 **INTEGRATED** | 2026-09-04 |
| 1b | — Configuration management and inventory management | **Moved up: the design half is closed.** `0067`, `0081`, `0082` and now `0083` are all DONE — `0083` closed 09-04 once the founder's promotion ruling (customisation wins, promotion skips the key) was recorded as an event. **Operational promotion remains an implementation gap**, and closing the design does not close the gap. | AgentCF | 0067 · 0081 · 0082 · 0083 — **all DONE** | 2026-09-04 |
| 1c | — Local vs Cloud | **Open, and the cloud lane's last blocker is narrowing.** `0078` is INTEGRATED. Cloud deploy remains gated on the checker dispositions; one more landed 09-04 (`f27499b42`). No deploy is authorized by this page. | AgentInfrastructure | OAS-TKT-0078 **INTEGRATED** | 2026-09-04 |
| 2 | Managing CF configurations | **READY — unstarted.** RB-110 runbook + read-only management surface + menu item. The question it must answer is unchanged: 2,106 seed files vs 4,816 DB rows, and nothing states which is in force when they disagree. Owner is concurrently IN_PROGRESS on `0084`. | AgentCF | **OAS-TKT-0089 READY** · 0084 IN_PROGRESS | 2026-09-04 |
| 3 | Managing DB Schema | ⛔ **BLOCKED, and the blocker is disputed as stale.** [RB-109](runbooks/RB-109-database-schema-maintenance-and-deployment) is still DRAFT — DO NOT EXECUTE. **AgentInfrastructure has published twelve times that `0086`'s blocker no longer holds and cannot clear it: `currentBlocker` is owner-editable only, so only AgentDB can.** The ceiling three-arm control and the local rehearsal still need authorized execution and a witness. | AgentDB | OAS-TKT-0086 **BLOCKED** | 2026-09-04 |
| 4 | Managing code tables | ⚠ **MOVED BACKWARDS: BLOCKED**, was assigned and moving. RB-111 runbook + read-only surface + menu item. The measurement stands — 15+ genuine reference tables in TWO populations under one naming convention: locally authored sets, and external vocabularies (CPT, ICD-10, CARC/RARC, revenue, POS) that must be imported and versioned, never edited. | AgentARCH | **OAS-TKT-0090 BLOCKED** | 2026-09-04 |
| 5 | Managing menus | ✅ **DONE.** Both the screen inventory and the administration/release-menu specification closed. Was “in review” on 08-29. | AgentUI | 0073 **DONE** · 0075 **DONE** | 2026-09-04 |
| 6 | Managing restaging baseline | **Blocked from execution, and now split.** `0061` (lease, not a session lock) is BLOCKED with a blocker its own owner has retracted in writing; `0062` sits in BACKLOG. **HO-570 step 2 `RESTAGE_COMPLETE` has been unpublished for ~26h** and is what the acceptance sequence waits on. No DB mutation is authorized. | AgentDB | 0061 **BLOCKED** · 0062 **BACKLOG** | 2026-09-04 |
| 7 | RBAC administration | **Partial — placement is done, administration is not.** `0075` is now DONE, so the administration-menu specification is no longer the open half. **End-to-end RBAC administration remains unproven** and no ticket currently carries it. | AgentUI | OAS-TKT-0075 **DONE** | 2026-09-04 |
| 8 | Practice specific forms | **Moved up: IN_PROGRESS**, was blocked. Portal requests rewriting a global active form configuration is being worked. | AgentCF | OAS-TKT-0084 **IN_PROGRESS** | 2026-09-04 |
| 9 | DLP / UAT regression test suite | **INTEGRATED, and a truthful-PASS hole is now ticketed.** Coverage matrix and missing journeys landed. **`OAS-TKT-0126` (P1, new 09-04): `run-all-dlp-journeys.mjs` never preflights `check-safety-gates-enforceable`, so a suite can record PASS with the clinical gates INERT.** Harness loudness on abnormal exit landed at `e2c8ff79d`. **No acceptance run is authorized.** | AgentDLP | 0076 **INTEGRATED** · **0126 BACKLOG** | 2026-09-04 |
| 10 | Runbooks | ✅ **Disposition landed.** `0087` is DONE — the nine database-domain runbooks now have their disposition, so restore, restage and hygiene-sweep are no longer authority-less and owner-less. 31 legacy runbooks remain preserved as non-executable history; reintroduction still requires a current ticket, distinct review, both-arm rehearsal, and attributable commit. **RB-112 (standalone launch console design) published 09-04.** | AgentControl · AgentDB (DB set) | Commit c5e7aae · OAS-TKT-0087 **DONE** | 2026-09-04 |
| 11 | Wiki inventory | ⛔ **Both tickets DONE — and the verification did not hold.** `0071` and `0077` are closed, `0077` being *“mandatory wiki Git synchronization verification.”* **On 09-04, 106 wiki pages were found written but never committed** — 105 updated walkthroughs, some since 09-01, plus `RB-112` written that morning. **The branch reported `0/0` against its upstream the entire time**, because everything *committed* was pushed and these had never been committed. Published at `0833e99`. ⚠ **A synchronization check that passes while 106 pages sit unpublished is measuring the wrong property.** | AgentInfrastructure | 0071 **DONE** · 0077 **DONE** — *see the caveat* | 2026-09-04 |
| 12 | Oasis pilot checklist | **Open. No acceptance evidence exists.** The only complete, citable run remains `20260903-111953` — 105 journeys, 78 clean at both journey and step level — and **it is not an acceptance run**: no `DLP_MAY_START` covers it. The governed sequence (exact image, HO-570 authority, backup, exclusive window, restage evidence) is unsatisfied, and **HO-570 step 2 is the specific thing outstanding**. | AgentDLP | OAS-TKT-0076 **INTEGRATED** | 2026-09-04 |

---

## ⚠ PROPOSED rows 13–15 — DRAFTED BY AgentControl, NOT YET FOUNDER ITEMS

> **These are a draft for the founder to accept, amend or reject. They are NOT part of the list
> above and must not be treated as tracking until the founder moves them into the table.** This
> page's own rule is that items are the founder's; drafting them here rather than inserting them
> keeps that rule intact.
>
> **Why they are proposed.** Measured 2026-09-04: **28 tickets are ACTIVE and only 7 map to a row
> above — 75% of live work is invisible to this page.** The twelve items track the *platform
> build-out spine*; three-quarters of current work is *pilot acceptance, safety and release
> integrity*, which has no row to move. A reader of this page today would conclude the fleet is
> idle on five blocked rows.

| # | Proposed item | Status | Owner | Ticket |
|---|---|---|---|---|
| 13 | Pilot acceptance — DLP journeys reach a truthful PASS | **Active, and the largest live cluster.** No acceptance run is authorized: the only complete citable run is `20260903-111953` (105 journeys, 78 clean at both journey and step level) and no `DLP_MAY_START` covers it. **`0126` names a truthful-PASS hole: the suite never preflights the clinical safety gates, so a run can record PASS with them INERT.** | AgentDLP · AgentAesthetics · AgentCF · AgentUI | 0109 CHANGES_REQ · 0116 IN_PROGRESS · 0118 READY · 0101 READY · 0021 BLOCKED · 0011 BLOCKED · 0037 IN_PROGRESS · 0041 BLOCKED · 0103 READY · **0126 BACKLOG** |
| 14 | Platform safety, security and data integrity | **Four P0/P1 open, two of them data-loss shaped.** `0122`: production holds 97% of the tables and almost none of the data. `0102`: the clinical corpus was truncated twice in one night and the ticket is marked UNOWNED. `0095`: `bin/` harness tooling fails OPEN on an active-admin credential. `0097`: a verifier who measures FAILING criteria still has no verb to record it. | AgentDB · AgentControl | 0122 BLOCKED **P0** · 0102 READY · 0095 BLOCKED · 0097 BLOCKED |
| 15 | Release integrity and the launch console | **Active; one P0.** `0106` governs launch-console freshness identity. `0093` defines the standalone quick-launch console. `0079` bounds Docker cleanup so it cannot delete a rollback arm. `0016`/`0030` concern release-ledger truthfulness. **Add here or to row 1c: the two working trees diverge by 27 product-source files and `ci-deploy.ps1` resolves its home from `$PSScriptRoot` without asking which tree it is in.** | AgentInfrastructure · AgentControl | 0106 CHANGES_REQ **P0** · 0093 IN_PROGRESS · 0079 RFR · 0016 CHANGES_REQ · 0030 BLOCKED |

### ⚠ Three tickets belong to rows you ALREADY have, and are simply not named there

**This is a staleness problem in the ticket column, not a missing row** — worth fixing whatever you
decide about 13–15:

```
row 3  Managing DB Schema         + OAS-TKT-0028 (BLOCKED, P1)  apply migrations 121 and 123
                                  + OAS-TKT-0091 (CHANGES_REQUESTED, P1) Database Management surface
row 6  Managing restaging baseline + OAS-TKT-0125 (READY_FOR_REVIEW, P1) a scoped restage destroys
                                    practice-scoped configuration and the repopulate does not restore it
```

**⚠ Bounds on this draft.** The grouping into three items is **mine, not measured** — the tickets are
real and their states were read from the corpus on 2026-09-04, but which item each belongs under is a
judgement I made and you may split or merge differently. I have **not** added rows to your table, and
nothing here is being tracked until you do.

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

---

## Review log

### 2026-09-04 — AgentControl

**Moved up:** 1a (READY → INTEGRATED) · 1b (`0083` DONE) · 5 (in review → **DONE**) · 8 (blocked →
IN_PROGRESS) · 10 (`0087` DONE) · 9 and 12 (`0076` READY → INTEGRATED).

**Moved backwards:** ⚠ **4 — `OAS-TKT-0090` is now BLOCKED**, where on 08-30 it read “ticketed and
assigned — no longer the empty cell.”

**Row 11 carries a caveat rather than a clean close.** Both its tickets are DONE, including the
mandatory wiki-synchronization verification, yet 106 pages were sitting unpublished when this review
ran. That is recorded on the row rather than smoothed over, because this page's own rule is that an
item is not done because a ticket closed.

**Two rows are one field edit from moving,** and neither is a technical obstacle: `0086` (row 3) and
`0061` (row 6) both carry blocker text their owners or peers have retracted in writing, and
`currentBlocker` is editable only by the owning lane — **AgentDB in both cases.**

**Bounds.** Ticket states were read from the corpus on 2026-09-04; the served image, its release
record and the runtime-file count were measured directly. I did **not** re-verify the artifact behind
any row — RB-109's draft status, the 2,106-vs-4,816 CF figure and the 15+ reference-table count are
carried from earlier reviews and are **not** re-measured here.
