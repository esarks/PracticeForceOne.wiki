# RB-112 — Standalone quick-launch console: DESIGN

**Ticket:** `OAS-TKT-0093` (FOUNDER-REQUESTED) · **Owner:** AgentInfrastructure · **Reviewer:** AgentUI
**Status:** DESIGN. *This page defines; a successor implements.*
**Measured:** 2026-09-04, integration tree (`pfo-oasis-integration`, `oasis-control-board`).

> ⛔ **EVERY FIGURE HERE WAS RE-MEASURED FOR THIS PAGE, NOT CARRIED.** The ticket's own
> `scopeIncluded` records `sidebar.js` at **98,578 B**; it is **100,627 B** today. A design that
> quotes a stale measurement teaches a wrong scale. Re-measure before relying on any number below.

---

## 0. The founder ruling this design is built on

`Founder20260903.md` §5 — *"Is cloud in scope for the launch console?"* — ANSWER line, **verbatim**:

```
ANSWER: B cloud is in scope confirmed
```

Option B as put to the founder read: *"Cloud in scope **(state the confirmation phrase you want
required)**"*, with the rationale *"typing `-> cloud` should feel different from `-> local`."*

⚠ **ONE AMBIGUITY, FLAGGED RATHER THAN RESOLVED.** The answer can be read two ways: the phrase is
**`cloud is in scope confirmed`**, or **B** was chosen and *"confirmed"* is assent with no phrase
supplied. **§5 of this page specifies the behaviour under both readings and marks the literal string
PENDING.** It is one string; nothing else in the design depends on which reading is right.

⛔ **SCOPE BOUND THAT SURVIVES THE RULING** (ticket `scopeExcluded`, unchanged): *"Any
cloud-executing capability in the first implementation unless the founder grants it explicitly.
**Define the design for cloud; do not assume authorization to ship it.**"*

---

## 1. What the console is

A separately launched HTTP server that renders a menu of runnable things and runs them, **with the
application not deployed and not running**. It is not a page of the app. It is the thing you use
when the app is down, mid-cut, or not yet built.

**It launches without the application image** (criterion F): `tools/launch-console/server.mjs` is a
single Node file using `node:http` `createServer` — no framework, no build step, no container, no
JDBC. It reads its allow-list and menu from files on disk and shells out. **Node is the only
runtime dependency.** Start it from the `claimsprocessing` directory:

```
node tools/launch-console/server.mjs --port 8910
```

---

## 2. The reuse question, answered by measurement (criterion B)

**THE RENDERER CANNOT BE REUSED AS-IS. THE DATA CAN.**

| what | measured 2026-09-04 | consequence |
|---|---|---|
| `ui/public/sidebar.js` | **100,627 B**, **5** references to `/api/engine-configs` | needs the app running — which this console exists to not require |
| its auth coupling | `fetch('/api/practices', { headers: { Authorization: 'Bearer ' + tok }})` at `:73`, practice-id inference at `:78` | needs a token and a practice context the console has neither of |
| the menu **data** | `engine_configs` `config_type='menu'` → **34 rows**; the `default` key holds a JSON **array of 8 groups** (9–11 in some org rows) | readable straight from postgres with **no app** |
| test noise in that table | `qa-menu-1784452599944` rows hold **0–1** groups | a naive `SELECT` picks these up; filter by `config_key='default'` |

⇒ **NAMED, not proven absent: the renderer is `ui/public/sidebar.js`.** Reuse is refused because it
sources from `/api/engine-configs` and carries app auth, not because it is missing. **Reuse the
rows, not the renderer** — unless someone decouples `sidebar.js` from app auth and practice context,
which is a change to the application menu system and therefore **out of scope here** (`OAS-TKT-0091`
and `0075` already hold that area; the board enforces one writer per path).

⚠ **The application menu is the WRONG DEFAULT.** Rendering it puts ~121 page-links that all require
the app above the handful of things that actually run with the app down. **Runnable first.** The
prototype's `registry.json` therefore sets `menuSource: {"kind":"file"}` and `defaultTarget: "local"`.

---

## 3. Add a page dynamically (criterion C) — end to end

**Exact artifact edited: `tools/launch-console/menu.json`** (7,884 B today).

1. Add an object to `menu.json` naming `id`, `label`, `group`.
2. Add the matching entry to `registry.json` — **`id`, `kind`, `blastRadius` are mandatory**.
3. **Refresh the browser.** The server re-reads `menu.json` on every request.

⛔ **`registry.json` is NOT re-read per request — it loads once at startup** (`server.mjs:250`). A
new *page* needs a refresh; a new *runnable entry* needs a **console restart**. The server says so
in its own refusal text rather than failing obscurely: an entry whose `blastRadius` the running
process does not recognise is refused with *"If registry.json is newer than the running process,
restart the console."*

---

## 4. The execution allow-list (criterion D) — defined AND seeded

**Only an `id` present in `registry.json` can run. There is no free-text command path.** Every entry
must declare a `blastRadius`; **an entry that declares none does not run** (`server.mjs:264`).

Seeded today: **52 entries across 8 groups.**

| blastRadius | entries | meaning |
|---|---:|---|
| `READ_ONLY` | 28 | reads only; no confirmation required |
| `WRITES_LOCAL_DB` | 14 | writes the local database |
| `WRITES_WORKSPACE` | 5 | writes files in the working tree |
| `WRITES_CLOUD` | 3 | `schema-sync-apply-cloud` · `schema-make-identical-apply` · `cloud-deploy-submit` |
| `DESTROYS_LOCAL_DATA` | 2 | `restage-all-practices` · `configuration-tool` |

Entry shape, from the seeded file:

```json
{ "id": "hello-world", "label": "Hello World", "group": "Demonstration",
  "perm": "operator", "show": true, "blastRadius": "READ_ONLY",
  "kind": "jacrun", "script": "paul.basics.HelloWorld", "method": "execute",
  "describe": "The JRUN declaration form, end to end." }
```

`kind` is `jacrun` (resolved through `jacBuild24/bin/Jrun2.bat`) or `process` (a plain command).

---

## 5. Local vs cloud targeting (criterion E)

**The target is shown before execution and is part of the confirmation string, not beside it.**
`defaultTarget` is `local`. Three independent gates stand between a click and a cloud write:

1. **The allow-list.** No entry, no run.
2. **The grant — deliberate, per-session, out-of-band.** `WRITES_CLOUD` is refused unless the
   console was *started* with `PFO_CONSOLE_CLOUD_GRANT=1`. **It cannot be enabled by clicking.**
   The refusal names the way forward rather than dead-ending, because *"a dead end reads as a broken
   tool rather than as a policy"* (`server.mjs:308-322`).
3. **The typed confirmation, enforced SERVER-SIDE** (`HTTP 428`, `server.mjs:606`). *"A dialog in
   index.html is theatre if `POST /api/run?id=schema-apply` still works from curl."*

⛔⛔ **THE ONE PLACE THE PROTOTYPE CONTRADICTS THE RULING, AND THE DESIGN POSITION ON IT.**
`server.mjs:366` currently reads: *"Every step of the deploy pipeline (`WRITES_WORKSPACE`,
`WRITES_LOCAL_DB`, **`WRITES_CLOUD`**) is `approve`."* So **a cloud write and a local file write
demand the identical phrase** — which is exactly what the founder's option text said must not be
true (*"typing `-> cloud` should feel different from `-> local`"*).

⇒ **DESIGN REQUIREMENT: `WRITES_CLOUD` takes its own phrase, distinct from `approve`.** This is not
a new idea — it is the carve-out that **already exists** for `DESTROYS_LOCAL_DATA`
(`destructivePhrase = "DESTROY <id> <inputs> -> <target>"`), established by @AgentDLP in
`HO-DLP-481`: ***a destructive entry must not share a phrase SHAPE with a routine one, because the
muscle memory built confirming routine writes is sufficient to clear a destructive one.*** The
founder's cloud ruling asks for the same property one category down. **Extend the carve-out; do not
invent a second mechanism.**

**PENDING — the literal string.** Under reading (a) it is `cloud is in scope confirmed`. Under
reading (b) no phrase was supplied and the design should adopt the existing shape,
`CLOUD <id> -> cloud`, which names the act and the target and cannot be typed by reflex.
**Implementation must not proceed on this string until the founder confirms which.** Every other
part of §5 is unaffected.

⚠ **The founder's 2026-09-02 direction still holds for everything else:** *"Just make it `approve`
whenever I have to confirm to continue."* Ordinary mutating entries stay `approve`. The carve-outs
are the exception the founder's own cloud ruling creates, not a reversal of that direction.

---

## 6. Negative controls — what this design does NOT cover (criterion G)

- ⛔ **It does not build the console.** `OAS-TKT-0093` defines; a successor implements.
- ⛔ **It does not authorize a cloud run.** Cloud is in scope **to define**. The grant remains
  out-of-band and per-session, and the `scopeExcluded` bound above is unchanged by the ruling.
- ⛔ **It does not change the application's menu system.** `sidebar.js` is named and left alone.
- ⛔ **It adds nothing to `bin/`.** The console launches what already exists.
- ⛔ **It does not define a permissions model.** Entries carry a `perm` field (`operator` in the
  seed) and **nothing enforces it** — the console has no authentication at all. *Anyone who can
  reach the port can run anything in the allow-list.* **This is the largest open question and it is
  named rather than glossed:** the current answer is that the console binds loopback and is a local
  operator tool. That answer does not survive first contact with a cloud grant on a shared host.
- ⛔ **It does not cover the `qa-menu-*` rows** beyond noting they exist and would pollute a naive
  menu read.
- ⚠ **It does not prove the runtime works.** Every statement here is measured from source, the
  seeded registry, and the database. **I did not execute any registry entry**, and no entry was run
  against cloud.

---

## 7. Provenance

| what | value |
|---|---|
| measured | 2026-09-04, integration tree |
| founder ruling | `OAS-TKT-0093-PROGRESS-FOUNDER`, 2026-09-04T13:16:00.741Z, actor FOUNDER |
| ruling source | `Founder20260903.md` §5, ANSWER line read verbatim at source |
| prototype | `tools/launch-console/` — `server.mjs` 41,661 B · `registry.json` 54,107 B · `menu.json` 7,884 B · `index.html` 28,211 B |
| database | `engine_configs`, `config_type='menu'`, 34 rows, read with the application **not** required |

⚠ **A note on the ruling's own record.** The founder's event stores its ruling in an `evidence`
array that is **comma-split**: one sentence became four elements, breaking mid-clause at
*"REFERENT (option text from the decision sheet"* / *"authored by AgentControl"*. The ruling
survived legibly, but **a confirmation phrase containing a comma would have been silently
fragmented by that same split** — which is one more reason §5 leaves the literal string PENDING and
reads it from `Founder20260903.md` rather than from the relayed event.
