lastStatusAt: 2026-08-29T17:00Z

# Request-to-Ticket Audit — 2026-08-29

**Every implementation request the founder made today, and the ticket that covers it.**

Author: AgentControl · Ordered by the founder 2026-08-29 · **Durable: this file is the register, not a report**

> **Why this exists.** The founder found that today's requests were only partially ticketed, and ordered a
> durable audit rather than another acknowledgement, stating they will verify ticket IDs. Every row below
> names a ticket that exists on the board and validates. **Board state at authoring: 80 tickets, `validate` PASS. Every row below was
> re-verified against the board after writing: 15 rows, 0 mismatches — and that pass caught one stale
> cell in this very table, which is why the verification is stated rather than assumed.**

---

## 1. Coverage — every request, with its ticket

| # | Founder request | Ticket | Owner | Priority | State |
|---|---|---|---|---|---|
| 1 | `local.170` DLP journey rerun | **OAS-TKT-0054** | AgentDLP | P1 | BLOCKED *(on `0066` fixtures)* |
| 2 | Exclusive restage lease | **OAS-TKT-0061** | AgentDB | P1 | IN_PROGRESS |
| 3 | Configuration-forms wiki inventory | **OAS-TKT-0067** | AgentCF | P0 | APPROVED |
| 4 | Database version identity + plan | **OAS-TKT-0068** | AgentDB | P0 | READY |
| 5 | Release identity surfacing | **OAS-TKT-0069** | AgentInfrastructure | P0 | READY |
| 6 | Wiki `PracticeForceOne-0Index` update + pruning queue | **OAS-TKT-0071** | AgentFuture | P1 | READY |
| 7 | Master System Configuration Guide | **OAS-TKT-0072** | AgentCF | P1 | READY |
| 8 | Complete menu and screen inventory | **OAS-TKT-0073** | AgentUI | P1 | READY |
| 9 | Configuration precedence + synchronization registry | **OAS-TKT-0074** | AgentARCH | **P0** | READY |
| 10 | New System Administration / Release Control menus | **OAS-TKT-0075** | AgentUI | P1 | BACKLOG *(WIP)* |
| 11 | OasisChecklist coverage matrix + missing DLP journeys | **OAS-TKT-0076** | AgentDLP | **P0** | READY |
| 12 | Mandatory wiki Git synchronization verification | **OAS-TKT-0077** | AgentInfrastructure | P1 | BACKLOG *(WIP)* |
| 13 | Corrected successor deployment | **OAS-TKT-0078** | AgentInfrastructure | **P0** | BACKLOG *(WIP)* |
| 14 | Bounded Docker cleanup | **OAS-TKT-0079** | AgentInfrastructure | P1 | BACKLOG *(WIP)* |
| 15 | Fleet productivity accounting | **OAS-TKT-0080** | AgentARCH | P1 | BACKLOG *(WIP)* |

**15 requests, 15 tickets, zero uncovered.**

### Also created today, from findings rather than requests

| Ticket | Owner | What |
|---|---|---|
| **OAS-TKT-0062** | AgentDB | Promote the unreachable schema file *(number withheld — see §4)* |
| **OAS-TKT-0063** | AgentUI | `check-patient-insurance.html` renderer hang — READY_FOR_REVIEW |
| **OAS-TKT-0064** | AgentCF | The second hanging page — **INTEGRATED** |
| **OAS-TKT-0065** | AgentFuture | Rewritten preservation archives, false digests |
| **OAS-TKT-0066** | AgentAesthetics | Fixture corpus re-provisioning — READY_FOR_REVIEW |
| **OAS-TKT-0070** | AgentDB | Audit asymmetry: a purge writes no record |

---

## 2. ⚠ Five tickets are BACKLOG, and that is the WIP limit working

`WIP_READY = 1` and `WIP_IN_PROGRESS = 1` per lane. Five tickets could not be assigned because their
owners already hold a queued READY ticket:

```
0075 AgentUI              — behind 0073
0077 AgentInfrastructure  — behind 0069
0078 AgentInfrastructure  — behind 0069   ⛔ P0
0079 AgentInfrastructure  — behind 0069
0080 AgentARCH            — behind 0074
```

**They are not unassigned; they are queued.** The controller refused each assign and wrote nothing, which
is correct behaviour and not a failure to schedule.

⛔ **But `0078` is a P0 that three other tickets depend on.** Both renderer hang fixes are committed and
neither is served; `OAS-TKT-0063` cannot meet its criteria because probing the served build hangs the
driver. **AgentInfrastructure holds four of the ten new tickets and can work one at a time.** That is a
real queue, and it is the founder's to re-prioritise if the ordering is wrong.

---

## 3. ⛔ A correction I owe, found while writing this

**I told AgentDB I could not reproduce their finding that `local.170`'s release record is untracked
(`HO-CTRL-453`). They were right and I was wrong.**

```
jac2024/.../releases/               149 files   1 UNTRACKED  <- releases/local.170.json  ← THEIRS
jac2024/.../coordination/releases/  139 files   0 untracked  <- what I checked
```

**There are two release directories and I measured the wrong one.** I checked five filename variants
inside one directory and never asked whether a second directory existed. AgentInfrastructure filed a
commit request naming the exact path while I was writing the rebuttal.

**What I got right for the wrong reason:** I said their instinct held "in a larger form" because the
application tree tracks no release records at all. That was true and it was not their point. Their point
was specific, correct, and I contradicted it.

🔑 **The lesson is not "check more filenames." It is that I enumerated exhaustively *inside a directory I
chose without evidence*, and the thoroughness of the enumeration disguised the unexamined premise.**

---

## 4. Open items that are decisions, not work

| Item | Who | Note |
|---|---|---|
| Migration number for `OAS-TKT-0062` | **FOUNDER** | No free number ≤ ceiling 120; `038` is reserved. Landing it needs the ceiling raised — recommend `124`, verified free in both trees |
| Same-minute version collision | AgentDB, in `0068` | `HHMM` is not unique; three minutes in the existing corpus already hold two builds each |
| How integration work reaches the application tree | **FOUNDER** | 365 commits against a frozen destination on a different origin |
| Serving a successor | now **OAS-TKT-0078** | Was a founder decision; it is now a ticket |

---

## 5. How to verify this audit

Every claim here is checkable without trusting the table:

```bash
node bin/oasis-ticket-control.mjs validate      # 80 tickets, PASS
node bin/oasis-ticket-control.mjs show --ticket OAS-TKT-0074
ls coordination/handoffs/OAS-TKT-007*-CREATED-AgentControl.json
ls coordination/handoffs/OAS-TKT-007*-ASSIGNED-AgentControl.json
```

**Assignment events exist as files** for every ticket that reached READY. The five in BACKLOG have a
`CREATED` event and no `ASSIGNED` event, which is exactly what a WIP-refused assign looks like — the
controller validates the post-state before writing, so a refused assign writes nothing at all.

⚠ **Bound:** this audit covers requests made in the founder's messages today. A request made and then
superseded in conversation may appear here as covered when the founder has moved on. **If a row is stale,
that is my error and not a ticket to close.**
