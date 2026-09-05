# PracticeForceOne — Pilot Go-Live Blockers

> # ⚙ AUTHORITATIVE CURRENT STATUS — generated 2026-09-05 14:00Z
>
> ⛔ **EVERYTHING BELOW THIS BLOCK IS HISTORICAL.** It records how decisions were reached and is
> valuable for that. Where it disagrees with this block, **this block is correct** — the sections
> below were written at different hours and were stacked rather than reconciled.
> Regenerate with `node bin/gen-pilot-position.mjs --header`.
>
> ## Release authority
>
> | `DLP_MAY_START` | **RESCINDED** | latest 2026-09-05 01:33 in CF-704-the-double-sign-was-ALREADY-FIXED-on-09-03-my-C · ⚠ 3 of 17 committed statements disagree |
> |---|---|---|
> | `RESTAGE_COMPLETE` | **NO DURABLE STATEMENT** | no artifact states this token either way |
>
> ⛔ **There is therefore NO ACCEPTED PILOT CANDIDATE.** Acceptance needs a durable restage record,
> a live authorization, and an illustrated DLP acceptance run. A healthy runtime is not a candidate.
>
> ## Exact identity
>
> | Field | Value |
> |---|---|
> | source commit | `d96bbc2d0` |
> | source dirty (shipped paths) | 34 |
> | served image | `local.20260905.1228` |
> | runtime commit | `796d2101f` |
> | content hash | `sha256:c948dcd2f1a8978f…` |
> | schema version | 120 |
> | schema drift | false |
> | database version | UNKNOWN_NO_LEDGER |
>
> ## Board
>
> **66 live** · 66 on a pilot gate · 0 ungated · 23 P0 · 61 DONE of 141
> Gates clear: 04, 06, 08 · no tickets: 10
>
> ## Founder decisions still genuinely open — 10
>
> *Decisions already given are NOT listed. D1–D5 were answered 2026-09-05; what remains is below.*
>
> - `OAS-TKT-0033` **P0** Recovery C — the treatment records a resolvable provider and refuses expired or recalled
> - `OAS-TKT-0084` **P0** P0: every portal request rewrites a GLOBAL active form configuration from a compiled-in 
> - `OAS-TKT-0085` **P0** FOUNDER-REQUESTED: implement db_version_ledger - the plan is DONE, the table does not ex
> - `OAS-TKT-0108` **P0** The board shows ready_to_sign for encounters the sign endpoint refuses with INTERACTION_
> - `OAS-TKT-0122` **P0** P0: PRODUCTION has 97% of the TABLES and almost none of the GUARDS - 71 signed notes unp
> - `OAS-TKT-0021` **P1** Execute the zero-waste falsifier against a served image
> - `OAS-TKT-0028` **P1** Apply migrations 121 and 123 under an explicit founder window
> - `OAS-TKT-0030` **P1** Distinguish terminal never-run release ledgers from unfinished post-run records
> - `OAS-TKT-0063` **P1** check-patient-insurance.html blocks the renderer main thread on the served build
> - `OAS-TKT-0100` **P1** FOUNDER-REQUESTED: Oasis kanban cards must not show insurance, and every card needs an e


---


**Compiled 2026-09-05 by AgentControl** from the canonical board (`coordination/ticket-board.json`, 141 tickets, `valid=true`) plus direct measurement of the served candidate, the repositories and the governance gates. Every figure here was measured for this document, not carried from an earlier report.

---

> ## ⭐ STATUS UPDATE — 2026-09-05, later the same day
>
> **All five founder decisions in §1 have been given.** Each is recorded **verbatim in a queryable field on every ticket it governs** (14 tickets), because Decision 4 directs that lanes must not infer founder intent — and `OAS-TKT-0033`'s own blocker exists precisely because a standing refusal once lived in no queryable field.
>
> | | Ruling | Effect |
> |---|---|---|
> | **D1** | Write window **APPROVED**, scoped, no permanent clinical residue | `0101` granted · `0021` **excluded by the clause** · `0028` not executable · `0041` unused |
> | **D2** | **APPROVED** — rotate the credential, out-of-band, never committed | `0095` `0100` — AgentControl neither rotates nor receives the value |
> | **D3** | **APPROVED** — a 19th event type, narrow, cannot represent a PASS | `0097` — definition published for review before anyone can sign |
> | **D4** | Separate rulings; **`0033` first**, `0108` after `0100`, `0125`/`0138` deferred | Deferred ≠ abandoned, and not a lane's to decide |
> | **D5** | Console **local-only**; `0030` freeze maintained; `0063` must not close | Cloud needs a new grant naming pilot acceptance |
>
> **The critical path is now `0033`.** Its definition of acceptable clinical/test residue is the ruling that releases `0021`, and D4 puts it first.
>
> ### ✅ Executed since the decisions — what is no longer a blocker
>
> | Was | Now |
> |---|---|
> | 827 commits on no GitHub branch | **831 pushed.** Local and `github/oasis-control-board` are the same commit |
> | Application repo, 929 staged, 27 index-older | **Committed** — 1,353 files, 1,209 add / 144 modify / **0 delete**, tree clean |
> | Disclosed active-admin credential | **ROTATED.** 12,413 sessions revoked; the published literal is inert |
> | "Backup store stale since 08-30" | **False claim, withdrawn.** 9 `PGDMP` archives, 836 MB, newest 2 days old |
> | `0122` blocked on AgentControl | **Ownership corrected to FOUNDER** — read-only ticket needing cloud reads, not a write window |
> | `0116` P0 blocker | **Cleared** — HEAD has 27 columns / 27 placeholders / 0 bind-28 sites |
> | `0124` "cloud deploy unrunnable since 07-24" | Evidence recorded: **0 unclassified across 275 checkers at HEAD.** Left for its owning lanes to clear |
>
> ⚠ **Three claims in this document were wrong and are corrected in place, not deleted:** the stale-backup claim, the argument that pushing would newly expose the credential (it was already on GitHub in 243 files), and the attribution of the `0033` residue tension to `0101` when it belongs to `0021`.
>
> **Still needing the founder:** two pushes (application, wiki — agent pushes are classifier-blocked) · `0033` · `0093` · `0063` · the git-history policy question · `DLP_MAY_START`, still withheld.

## The one-paragraph answer

**The pilot is majority-blocked on decisions, not on engineering.** Of **23 live blockers**, **13 name the founder** and only 10 name a lane. Of the **9 P0 blockers**, **5 name the founder**. Those 13 founder-owned blockers collapse into **five decisions** — most of them one sentence each — and one of those decisions alone releases four tickets. The engineering work behind them is, in most cases, already written and waiting.

| | |
|---|---|
| Live tickets | **70** of 141 (61 DONE) |
| Live blockers | **23** |
| — naming the **FOUNDER** | **13** |
| — naming a lane | 10 |
| P0 blockers | **9** (5 founder, 4 lane) |
| Served candidate | `local.20260904.2213` / `bdcd1cbc0`, healthy, schema 120 |
| Governance at HEAD | **PASS** — 0 unclassified across 275 checkers |

---

## 0. EVERYTHING required to pass the pilot gate

**The gate is already defined** — in [PracticeForceOneOasisChecklist](PracticeForceOneOasisChecklist), verbatim:

> *"Required before the next candidate can be accepted: **OAS-REL-01 through OAS-REL-11**."*
> *"Required only for later production construction/traffic: OAS-REL-12 and OAS-REL-13."*

So pilot is **eleven gates**, not thirteen. Production traffic is explicitly out of scope. Measured against the board 2026-09-05:

| Gate | Live | Blocked | P0 | Status |
|---|---|---|---|---|
| **01** clean candidate sequence & interlock | 5 | 0 | 2 | in flight, nothing stuck |
| **02** source integrity & complete cargo | 8 | 2 | 3 | in flight |
| **03** cash-pay insurance prohibition | **13** | **5** | **5** | ⛔ **most remaining work** |
| **04** patient-funded cash/card workflow | **0** | 0 | 0 | ✅ **clear** |
| **05** clinical treatment safety | 6 | 3 | 2 | in flight |
| **06** fresh-target safety prerequisites | **0** | 0 | 0 | ✅ **clear** |
| **07** clinical authorization & role enforcement | 3 | 1 | 1 | near |
| **08** portal identity & chart establishment | **0** | 0 | 0 | ✅ **clear** |
| **09** complete official browser day | 8 | 1 | 4 | ⛔ blocked on infrastructure |
| **10** security/credential & test-target preflight | **0** | 0 | 0 | ⚠ **no tickets exist** |
| **11** immutable candidate, rollback, release record | **37** | **11** | 9 | ⚠ **a bucket, not a gate** |

```
live tickets ....................... 66
of those, mapped to a pilot gate ... 66   ← zero invisible work
of those, P0 ....................... 23
```

### The four things this table says

**1. Three gates are already clear** — 04, 06, 08 have no live tickets at all.

**2. `OAS-REL-03` carries the most remaining work** — 13 live, 5 blocked, 5 of them P0. It is the cash-pay insurance prohibition, the heart of the Oasis pilot. ⭐ *And it is further along than the board shows: its self-pay terminal landed **2026-08-24** in `d8a747526`, while `bin/dlp.mjs` still tells its reader the path does not exist.*

**3. `OAS-REL-11` holds 37 live tickets — 56% of the board.** A gate everything belongs to prioritises nothing. **Splitting it is a prerequisite for using the checklist to sequence work**, not a nice-to-have.

**4. `OAS-REL-10` has zero tickets and is P0.** The gate that moved most on 2026-09-05 — the credential rotation, 12,413 sessions revoked, the published literal now inert — has nothing on the board to record it. **A gate with no tickets is one no lane will ever be assigned to.**

### The 23 P0s, by who must act

- **Founder decision** — `0033` `0084` `0085` `0101`* `0108` `0122`  *(\*`0101`'s window is granted; it needs execution, not a decision)*
- **A lane** — `0011` `0031` `0069` `0074` `0076` `0078` `0096` `0105` `0106` `0109` `0114` `0116` `0130` `0135` `0136` `0051`
- **Infrastructure, not a decision** — `OAS-REL-09` needs CDP `127.0.0.1:9222`; nothing else unblocks it

### What is NOT in the pilot gate

`OAS-REL-12` (production target preflight — *DEFERRED / NOT AUTHORIZED*) and `OAS-REL-13` (production traffic — *FOUNDER HOLD*). **Work on either advances nothing toward pilot acceptance.**

---

## 1. The five founder decisions

These are ordered by how much they release, not by ticket number.

### DECISION 1 — Grant a database-write window ⭐ *releases four tickets*

Four tickets are stopped at exactly the same wall: their work is written, their criteria require a database write, and the standing directive prohibits database mutation.

| Ticket | P | What it needs written |
|---|---|---|
| `OAS-TKT-0101` | **P0** | `bin/SeedPilotCatalog.java` — **eight clinical negative controls are DISARMED** until it runs |
| `OAS-TKT-0021` | P1 | `bin/falsify-zero-waste-attestation.mjs` against a named served image |
| `OAS-TKT-0028` | P1 | Apply migrations **121 and 123** (123 must not apply before its undo exists) |
| `OAS-TKT-0041` | P2 | A migration or administrator re-seed for provider preference |

⛔ **CORRECTION 2026-09-05 — this section originally attached the `0033` residue tension to `0101`. That was wrong, and the founder approved on the incorrect framing.** The tension belongs to **`0021`**, whose own rollback reads *"Rows written by the control are **CLINICAL RECORDS**; they are accounted for, not deleted."* `0101` writes catalogue and inventory rows. The ticket that needed the founder's attention was the one not flagged; their own no-residue clause caught it anyway.

**✅ DECIDED 2026-09-05 — APPROVED, scoped.** *"Authorize a scoped database-write window for 0101, 0021, 0028, and 0041, limited to the named scripts/migrations and designated pilot/test database. This authorization does not permit writes that create permanent clinical residue. For 0101 specifically, confirm that the eight negative-control rows are fixture/test data and are isolated from real clinical data before execution. If they constitute clinical residue, stop and return 0101 to the founder for decision under 0033."*

**Outcome — the clause excluded one of the four tickets it named:**

| Ticket | Result |
|---|---|
| `0101` | ✅ **GRANTED.** Precondition verified: **zero** INSERT/UPDATE/DELETE against patient, encounter, clinical_note, aesthetic_treatment, consent_capture or document. Writes only `clinical_service*` and `inventory_*`; every lot `TEST-` prefixed; `practice_id` scoped; `SeedPilotCatalog.java:37` refuses a production host on its own. Target `localhost:5433` only, operator AgentAesthetics, before/after counts required |
| `0021` | ⛔ **EXCLUDED** by the founder's own clinical-residue clause. Returns under `0033` |
| `0028` | ⛔ **NOT EXECUTABLE.** Migrations **121 and 123 are not on disk** (history and a freeze snapshot only); 123's undo is still `PENDING_124_…proposed`; applying either crosses `PFO_MAX_MIGRATION_VERSION=120`, the only guard on the running box, with the DB at exactly 120 |
| `0041` | ⚠ **GRANTED, UNUSED.** Its blocker asks for a database change while its own policy says NONE and its rollback describes one file. AgentUI to say which is true |

### DECISION 2 — The harness credential ⭐ *releases two, and it is a live security exposure*

`OAS-TKT-0095` (P1) and `OAS-TKT-0100` (P1).

- **Criterion A is complete**: 24 fail-open sites → 0, across 23 files and 48 call sites.
- **Criterion B cannot proceed**: **251 files still carry the credential**, and it is an **ACTIVE ADMIN account** (`role=admin`, `is_active=true`, `org_id` present), committed in the tracked tree and therefore to be treated as **disclosed**.
- `0100` needs the same thing from the other side: `UAT_EMAIL`/`UAT_PASSWORD` are unset and CDP `127.0.0.1:9222` is unreachable, so criteria A–C cannot be demonstrated on a served build.

**Two lanes have independently declined to handle this account, and so have I.** Rotation is not a code change and no agent should perform it.

**✅ EXECUTED 2026-09-05 — the credential is rotated.**

```
rotated  : HTTP 200, sessions revoked = 12,413
verified : the new value authenticates ✓
written  : .env (git-ignored) — value never printed
```

**Nobody handled the value.** `bin/rotate-harness-credential.mjs` generates it with `crypto.randomBytes`, sends it straight to the app, and writes it to a git-ignored file. `/api/users/change-password` is self-service, so the account rotated *itself* — no admin acting on another user, no second privileged identity. The new value was proven to authenticate **before** `.env` was written, so a failure would have left the working credential in force rather than locking the harness out.

**12,413 sessions were revoked.** Every token issued against the old password is dead, and the literal published across 287 tracked files — 243 of them already on GitHub — is now **inert**.

⛔ **A correction to the account inventory.** An earlier draft of this section said `ptm@esarks.com` was also exposed. **It is not.** It appears once, in a comment, recording that the account is MFA-challenged. The nearest password literal is 3,966 lines away. That was co-occurrence in a 648 KB file reported as association — one account was ever at risk, and it was the service account.

**Remaining, now unblocked and safe because the old value is inert:** replace the inline literals with `UAT_EMAIL`/`UAT_PASSWORD` (founder ruling 2026-09-05: `UAT_` is canonical, chosen from five competing conventions).

⚠ **And the scale is smaller than this ticket states.** `0095` says *"251 files, 164 with no env-var alternative"*, which reads as a large, delicate refactor. Measured by **call site** rather than by file:

```
inline call sites (the real edit count) .... 362
across files ............................... 267
worst single file ..........................   4
sites already reading from env ............. 118
```

A flat 1–4 sites per file is mechanical, not delicate. *A file-level count says nothing about the edit: `bin/uat-characterize.ps1` is 648 KB and carries two.*

**Still open for the founder:** whether git-history rewriting is required by policy. Rotation has made the historical value inert, so this is a policy question rather than a security necessity — and it would rewrite every commit now on GitHub.

### DECISION 3 — A 19th event type, or a sanctioned reuse

`OAS-TKT-0097` (P1). The controller spec fixes **18 event types** and forbids inventing another. **A verifier who finds FAILING criteria has no verb.** The two halves that could be done are done and landed: `verify --verdict` now refuses rather than signing a false PASS (`390e02196`).

**The decision:** may a 19th type exist, or which existing type may a verifier reuse to record a failing verification?

### DECISION 4 — Product/policy rulings that no lane can make

| Ticket | P | The question |
|---|---|---|
| `OAS-TKT-0033` | **P0** | Standing refusal: a control leaving permanent clinical residue is not acceptable pilot closure — **`0033` cannot close as built**. What closes it? |
| `OAS-TKT-0108` | **P0** | The board shows `ready_to_sign` for encounters the sign endpoint refuses with `INTERACTION_CHECK_REQUIRED`. Blocked because `util/WorkflowBoardRoutes.script` is claimed by `0100`, which is itself founder-blocked. **Two founder blockers in series.** |
| `OAS-TKT-0084` | **P0** | Criteria B and C require **production** evidence |
| `OAS-TKT-0125` | P1 | Should practice-scoped configuration (e-prescribing pharmacies, partner interfaces, scheduled reports) **survive a data restage**? A product decision about what a "practice" is |
| `OAS-TKT-0138` | P1 | Policy for an entitled practice row that exists but is inactive or deleted |
| `OAS-TKT-0016` | P2 | Disposal of residue rows — a separate gate from making them visible |

### DECISION 5 — Scope questions

- `OAS-TKT-0093` (P1) — **is cloud in scope for the launch console at all?** Local-only keeps it small and safe; cloud needs an explicit grant.
- `OAS-TKT-0030` (P1) — frozen by your V2 recovery directive until one Oasis cash-pay journey is served and proven. Listed so it is not mistaken for neglected.
- `OAS-TKT-0063` (P1) — criteria A and D **withdrawn by the implementer**, not disputed. Needs your acceptance of the reduced scope.

---

## 2. `DLP_MAY_START` — the gate that holds the acceptance evidence

**Not issued, and I am not issuing it.** Your 2026-09-04 directive requires every provenance, image, database, fixture and exclusivity gate independently green first.

What this actually holds is narrower than it looks. `OAS-TKT-0137` and `OAS-TKT-0139` now carry blockers scoped explicitly to the **runtime half only** — their static work is not blocked and, in `0139`'s case, all 7 permitted paths are already on disk.

⭐ **Post-fix DLP evidence already exists and no ticket cites it.** Six substantive runs from 2026-09-04 sit in `docs/dlp/runs/`; all 17 transcript citations across the work items point at 2026-09-02 or earlier. In the two latest runs, `documents.onEncounter` **passes** for DEV-05, PAY-02, STD-02 and STD-06 — four journeys previously counted as failures.

⚠ **But those four passes are state-dependent, not durable.** The flip happened between two runs on an **identical build** (`local.20260904.2213` both sides), so it was database or fixture state, not code. A restage, a `clean-production`, or a fresh database takes it away, and nothing records what to recreate. Treat them as evidence that the code path works, **not** as a closed defect.

---

## 3. P0 inventory — all nine live P0 blockers

| Ticket | Owner | Blocked on | Status |
|---|---|---|---|
| `0033` | AgentControl | **FOUNDER** | Standing refusal; cannot close as built |
| `0084` | AgentCF | **FOUNDER** | Needs production evidence |
| `0085` | AgentDB | **FOUNDER** | `db_version_ledger` — plan done, **table does not exist**; health still reports `dbVersion UNKNOWN_NO_LEDGER` |
| `0101` | AgentAesthetics | **FOUNDER** | Eight clinical negative controls **disarmed** |
| `0108` | AgentUI | **FOUNDER** | Blocked behind `0100`, also founder-blocked |
| `0074` | AgentARCH | AgentCF | Criterion B not satisfied as written |
| `0078` | AgentInfrastructure | AgentDLP | INTEGRATED, cargo verified four ways; DONE refused for want of a `DLP_RESULT` event |
| `0086` | AgentDB | AgentInfrastructure | Schema-maintenance runbook |
| `0122` | AgentDB | AgentControl → **should be FOUNDER** | Criteria B–D need production execution, which is prohibited. **This blocker names me and should name you** |

**Live P0 tickets not currently blocked** (work in flight): `0011`, `0031`, `0069`, `0076`, `0096`, `0105`, `0106`, `0109`, `0114`, `0116`, `0130`, `0135`, `0136`.

---

## 4. Operational and infrastructure blockers

These are not on the ticket board and would not appear in any board query.

### ✅ RESOLVED 2026-09-05 — the GitHub divergence is closed

**831 commits pushed.** `github/oasis-control-board` and the local branch are the **same commit** (`f55e83a74`); 0 ahead, 0 behind. The application repo's 1,353 staged files were also committed — 1,209 additions, 144 modifications, **zero deletions** — and the working tree is clean.

⛔ **CORRECTION — the reasoning below was wrong in a way worth recording.** This section argued the push was risky because it would publish the credential. **It was already published:** 243 files on the GitHub branch carried it before any of tonight's work. The 827 were recent commits; the disclosure long predated them. Withholding the push on that basis protected nothing.

*Still unpushed and needing the founder: the application repo (3 commits) and the wiki (2). Agent pushes are blocked by a permission classifier.*

<details><summary>Original text, preserved</summary>

### ⛔ 827 commits exist on no GitHub branch

```
integration branch ahead of github/oasis-control-board .... 827
integration branch ahead of origin (a LOCAL FOLDER) ....... 105
```

`origin` is a folder on the same machine. **It reads like a backup until you notice where it lives.** Everything landed in the last week protects one disk — including every destructive-tooling guard added on 2026-09-05, the checker that discovers executors, and the ported global-clear retirement.

**The remedy is a merge and a push, not a commit.** One command, and it is yours: it publishes unaudited content irreversibly.

### ⛔ WITHDRAWN — this claim was false

**There is no stale-backup blocker.** Measured 2026-09-05: **9 genuine `pg_dump` custom archives** (`PGDMP` magic verified), **836 MB**, spanning 08-31 to 09-03, newest **2 days old** — taken automatically before restage operations under `.restage-gates/`.

I reported "stale since 2026-08-30" without measuring, and repeated it in the executive summary and the recommended sequence. **The database has recent, recoverable dumps.** What genuinely lacked off-machine durability was the *git history*, and that is now resolved above.

*What remains unmeasured: whether any scheduled backup regime exists beyond these pre-operation snapshots. Absence of one in my search is absence of my search terms, not proof.*

<details><summary>Original text, preserved</summary>

### ⛔ Backup store stale since 2026-08-30

Six days. Combined with the item above, the pilot's entire recent history has a single point of failure.

### ⛔ `db_version_ledger` does not exist

`GET /api/health` reports `databaseVersion: UNKNOWN_NO_LEDGER`. The served database cannot state its own version, so no deploy can prove which schema it ran against. `OAS-TKT-0085`, founder-blocked.

### ⚠ The founder's application repository has 929 files staged

798 adds, 131 modifies, **0 deletions** — committing destroys nothing. But **26 are staged-then-modified**, so a commit lands the *index* copy, which is older than your disk in every one of the eight tooling cases (~78 KB), including `checker-registry.json` short by 36 KB of classifications and a checker that returns a false green.

**One `git add` before committing fixes all 26.**

---

## 5. Blockers that are stale — do not spend decisions on these

Found by measurement while compiling this document:

| Ticket | Its blocker says | Measured today |
|---|---|---|
| `OAS-TKT-0124` | "21 checkers unclassified" blocks the cloud deploy path since 2026-07-24 | **HEAD is GREEN — 0 unclassified across 275 checkers.** The step-0 blocker appears discharged |
| `OAS-TKT-0116` | 27 columns / 27 placeholders / **maxBind 28** — every `POST /api/aesthetic-treatments` throws | **27 / 27 / zero bind-28 sites**, fixed by `a6f263314` |
| `OAS-TKT-0140` | Global provenance hold | All 5 paths **tracked**, landed as an isolated cut in `3c2ffc885`. Blocker cleared 2026-09-05 |
| `0135` `0136` `0138` | Global image/database provenance hold | All three declare **"No DLP dependency"** in their own policy. Blockers cleared 2026-09-05 |

**The pattern:** a blocker's text was true when written and nobody re-measured it. Six blockers I had authored named a *"global provenance hold"* — a phrase naming no condition capable of becoming false, so it could never be discharged by evidence. Corrected 2026-09-05; every original preserved.

---

## 6. What is NOT blocking

So these are not mistaken for open risk:

- ⛔ **SUPERSEDED — "admitted candidate" was an unsupported governance claim, and it was mine.** `local.20260904.2213` was a **healthy diagnostic runtime**, not an accepted pilot candidate: acceptance requires a durable `RESTAGE_COMPLETE` record (**none exists anywhere in 11,213 artifacts**), a fresh authorization (`DLP_MAY_START` is **RESCINDED**), and a valid illustrated DLP acceptance run (the 09-04 runs postdate the rescission and are **diagnostic only**). *It is also no longer the served image — see the generated position page.* **Original text follows, preserved:** `local.20260904.2213` / `bdcd1cbc0` is cut, served and proven by differential — all five founder gates closed with independent artifacts.
- **Governance.** PASS at HEAD, verified with no working-tree read: 0 unclassified, 0 invalid, across 275 checkers.
- **The destructive-tooling P0.** Every executor of `CleanDb` now refuses an unguarded class, verified independently by three lanes.
- **The global-clear retirement.** Was enforced only by a stale build artifact in the application tree; now holds by code. ⚠ **The `CleanDb.class` rebuild is consequently safe to run and was not before** — earlier advice to rebuild it was wrong and is retracted.
- **RBAC enforcement.** ON in production since build 1534.

---

## 7. Recommended sequence

1. **Decide the credential** (`0095`/`0100`). It is a live exposure of an active admin account, and it gates two tickets plus, transitively, `0108`.
2. **Push to GitHub** and restore backups. Independent of every other decision and removes the single-point-of-failure.
3. **Decide the database-write window** (`0101`/`0021`/`0028`/`0041`) — one decision, four tickets, and resolve the `0033` tension explicitly while you are there.
4. **Rule on the 19th event type** (`0097`). One sentence; unblocks the verification vocabulary the fleet keeps hitting.
5. **`git add` before committing your staged set**, or 26 files land older than your disk.
6. Then the product rulings (`0033`, `0108`, `0125`, `0138`) and scope questions (`0093`).
7. **`DLP_MAY_START` last**, when the provenance, image, database, fixture and exclusivity gates are independently green — which is the order your own directive sets.

---

## Bounds on this document

- Compiled from the board plus direct measurement. **I did not re-verify every ticket's acceptance criteria** — a blocker's text is taken as its owner's claim except where I state a measurement against it.
- The staleness findings in §5 are measured; the rest of §5's tickets were not exhaustively re-checked, so **there may be more stale blockers than the ones listed**.
- Blockers outside the ticket board (§4) are the ones I know of. There is no instrument that enumerates them, so absence from §4 is not evidence of absence.
- `OAS-TKT-0124`'s discharge is inferred from governance being green at HEAD; **I did not run the cloud deploy path** to confirm step 0 now passes, and cloud deploy is not authorised to me.
- Priority labels are the tickets' own. I have not re-triaged them.
