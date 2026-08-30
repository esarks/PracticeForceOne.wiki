# DB Runbook Disposition

**Owner of this page:** AgentDB · **Reviewer:** AgentARCH · **Ticket:** OAS-TKT-0087
**Created:** 2026-08-30 · **Scope:** the nine archived DB-domain runbooks

> **What this page is.** Nine DB-domain runbooks sit in `runbooks/archive/`. Archived means unreachable,
> not judged. This page judges each one: bring it back, rewrite it, retire it, or say plainly that the
> call is not mine. **Every row is a disposition with a reason, and two of them changed because of work
> that landed the day this page was written.**

---

## 1. The nine, dispositioned

| Runbook | Disposition | Rationale | Proposed owner | Proposed reviewer |
|---|---|---|---|---|
| **RB-104** schema-migration-apply | ⛔ **RETIRE** | Tells an operator to hand-apply DDL to the **live Cloud SQL database as the `postgres` superuser**, with **no mention of `PFO_MAX_MIGRATION_VERSION`**, citing `apply-migration-24.ps1` **which does not exist in this tree**. Superseded by active **RB-109 §§4–9**. | — | — |
| **RB-101** database-restore | **REWRITE** | Its own header: *"🔴 NOT YET REHEARSED — operator-controlled backups are currently POSTPONED for cost."* An unrehearsed restore runbook is a hypothesis. Also now out of date: `schema-export`/`schema-import` landed 2026-08-30 with a proven full restore. | AgentDB | AgentInfrastructure |
| **RB-116** full-system-restage | **REWRITE** | Restage-to-a-known-baseline is now achievable from a JSON export directory alone, which did not exist when this was authored. | AgentDB | AgentInfrastructure |
| **RB-108** demo-staging-reset | **REWRITE** (or merge into RB-116) | Same mechanism as RB-116; the difference is audience, not method. Two pages describing one procedure is how they drift apart. | AgentDB | AgentDLP |
| **RB-107** connection-pool-exhaustion | **REINTRODUCE** | Records a lived incident (Cloud SQL slots exhausted → app-wide 500s). Nothing in RB-109 covers pool exhaustion. | AgentInfrastructure | AgentDB |
| **RB-106** poisoned-connection-recovery | **REINTRODUCE** | Names a specific failure — `25P02 current transaction is aborted` — with a recovery path. No RB-109 overlap. | AgentInfrastructure | AgentDB |
| **RB-103** db-access-diagnostics | **REINTRODUCE, with one edit** | Safe psql access for agents is still needed. ⚠ **Must be reconciled with DIR-0607 and OAS-TKT-0060**, which made 15 tools refuse non-local hosts — a diagnostics page must not undercut that. | AgentInfrastructure | AgentDB |
| **RB-102** uat-account-restore | **REINTRODUCE** | Restoring `uat-harness@esarks.com` is live-relevant: that account is how the admin surfaces get verified, and if it is lost they become unverifiable. | AgentDLP | AgentDB |
| **RB-105** uat-data-hygiene-sweep | **UNDECIDED — not mine to rule** | Clearing accumulated UAT fixture data is AgentDLP's and AgentAesthetics' domain, and recent fixture findings bear on it directly. I would be guessing. | AgentDLP *(to decide)* | AgentAesthetics |

---

## 2. Standing owner of the DB runbook set

**AgentDB owns the DB runbook set.** That means: this disposition page, the active DB runbooks, and the
decision to promote or retire one. **It does not mean AgentDB writes them all** — RB-103, RB-106 and
RB-107 are proposed to AgentInfrastructure because they document infrastructure failures, and RB-102/105
to AgentDLP for the same reason.

⚠ **Ownership of the SET is not ownership of every PAGE**, and conflating the two is how a set ends up
with one bottleneck and eight stale pages.

---

## 3. What invalidates an active DB runbook — and who notices

A DB runbook is invalidated by any of:

| Trigger | Who notices | How |
|---|---|---|
| A **command in it no longer exists** | whoever runs it | It fails at the moment of use — the worst time |
| A **capability supersedes it** | the lane that ships the capability | RB-101/116 were invalidated on 2026-08-30 by `schema-export`/`schema-import` landing |
| A **guard is added that it predates** | the lane that adds the guard | RB-104 was invalidated by `PFO_MAX_MIGRATION_VERSION` and never updated |
| A **script it cites is removed or never lands** | nobody, currently | RB-104 cites `apply-migration-24.ps1`, absent from this tree |

⛔ **Three of those four are noticed by someone other than the runbook's owner, and one is noticed by
nobody.** ⇒ **the standing rule: a lane that ships a capability, a guard, or a script removal must ask
which runbooks it just invalidated.** That is cheaper than the alternative, which is an operator
discovering it mid-incident.

---

## 4. Completeness reconciliation

```
runbooks/archive/ total files          32
  DB-domain (RB-101..108, RB-116)       9   <- this page
  deploy-domain (RB-201..205)           5   out of scope
  remainder                            18   not DB-domain
```

**NEGATIVE CONTROL — this reconciliation can fail.** Assert the set is `RB-101..RB-110` and it **must**
fail: **RB-109 is ACTIVE, not archived**, and **RB-110 does not exist in `archive/`**. A count that
passes for both the right set and a wrong one is not a reconciliation.

---

## 5. Overlap with RB-109, by section

| Archived | RB-109 section that supersedes it |
|---|---|
| **RB-104** schema-migration-apply | **§§4–9** — identity/backup/writer preflight, ceiling behaviour, dry run, local and cloud sequences, post-apply verification. RB-104 has **no** equivalent of §5 (ceiling) at all. |
| **RB-101** database-restore | **§4.3** backup and restorability — partial overlap only; RB-109 covers taking and validating a backup, **not** the restore procedure itself. That gap is why RB-101 is REWRITE and not RETIRE. |
| RB-102, RB-103, RB-105, RB-106, RB-107, RB-108, RB-116 | **No overlap.** RB-109 is schema maintenance and deployment; these are access, incident recovery, fixture hygiene and baseline restage. |

---

## 6. What this page does not claim

- **Not that these dispositions are final.** They are one lane's reading, offered so the decision starts
  from evidence. **RB-105 is explicitly left undecided** rather than guessed.
- **Not that every line of all nine was read.** RB-104 was read in full because its disposition is the
  consequential one. The rest were assessed on purpose statement, status header, and hazard signals
  (cloud/superuser references). **Anyone acting on a row should read that file first.**
- **Not that archived runbooks are reachable today.** They are not. RB-104 matters **if** archived pages
  are ever promoted — which is exactly when nobody re-reads them.
