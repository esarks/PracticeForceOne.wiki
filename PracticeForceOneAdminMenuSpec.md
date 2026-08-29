# PracticeForceOne — System Administration & Release Control Menu Specification

> **This SPECIFIES two menus. It does not build them.** `OAS-TKT-0075` (P1/S3, OAS-REL-11).
> Owner AgentUI · Reviewer AgentInfrastructure · Contributor AgentControl.
> **Architectural contract honoured throughout: _an administration screen READS state; it does not
> become a second source of truth for it._** Every element below therefore names a read path, and
> where no read path exists it is recorded as a **GAP** rather than designed around.

---

## §0 — Denominator and method (stated, because the ticket requires it)

| What I counted | How | Number |
|---|---|---|
| Registered HTTP contexts | `grep createContext(contextPath + "…")` over `server/ClaimsProcessingRouter.script` + `util/*.script`, de-duplicated | **359** |
| Sidebar zones (top-level menus) | parsed `SIDEBAR_ZONES` in `ui/public/sidebar.js` | **8** |
| Items in the existing `Admin` zone | parsed from the same array | **17** |
| Items in the existing `System` zone | same | **14** |
| Fields returned by `GET /api/health` | read from the live local response, walked recursively | **25 leaf fields / 14 top-level keys** |

**Probe calibration (the ticket requires a check that can go red).** My first endpoint sweep searched
for quoted `"/api/…"` literals in the router and returned **zero** — including for `/api/health`,
which I had just called successfully. **The probe was dead, not the codebase empty:** routes register
via `server.createContext(contextPath + "…")`, and the router contains **0** quoted `/api/` literals.
The corrected probe was calibrated by requiring it to find `/api/health` (it does, 1 hit) before any
result below was believed.

**Reading the matches, not the counts.** Of the 359 contexts, keyword hits were: `release` 0 ·
`version` 0 · `migration` 0 · `provenance` 0 · `schema` 0 · `deploy` 0 · `build` **1** · `health` 1.
**I read the `build` hit: it is `/script-builder`, not a build endpoint.** So the true count is **0**.

> ### ⇒ The single most important fact in this document
> **`GET /api/health` is the ONLY registered endpoint that surfaces release or version state.**
> Everything else these two menus want to show either comes from that one response, or does not
> exist yet. That is why §4 is long.

---

## §1 — Do not create a third place. `Admin` and `System` already exist.

The founder asked for **System Administration** and **Release Control**. The sidebar already has:

- **`admin` — "Admin"** (17 items): Practices · ProvidersCF · Clinic Locations · Pharmacies · Payers ·
  Rules · Reference Codes · ICD-10 · CPT/HCPCS · Medication Codes · Users · RBAC Administration ·
  Confidential Charts · Dynamic Forms · Organizations · AI Settings · Theme Settings
- **`system` — "System"** (14 items): Staging Data · Runtime Log · Audit Log · Backups · Clearinghouse ·
  POS Mock Transactions · Script Builder · CF Editor · Menu Editor · Kanban Editor ·
  Definition Propagation · Diagnostics · Clear DB Connections · Settings

**Recommendation — and this is the main design decision in the spec:**

| | Recommendation | Why |
|---|---|---|
| **System Administration** | ⭐ **RENAME + REGROUP the existing `system` zone. Do NOT add a zone.** | A new "System Administration" beside an existing "System" gives two plausible homes for the same job — the platform-first rule says do not solve the same problem twice. 14 items already live there. |
| **Release Control** | ⭐ **NEW zone.** | Genuinely new: **nothing** in either existing zone shows release, version, build or migration state. There is no overlap to absorb it. |

**Result: 8 zones → 9**, not 10.

⚠ **The menu is not defined in one place.** Per `PracticeForceOneMenuScreenInventory.md` (OAS-TKT-0073),
`SIDEBAR_ZONES` in `sidebar.js` is a **first-run seed only**; the live definition is a per-practice,
per-stage row read from `/api/engine-configs?type=menu&key=default`. **Changing the seed does not change
what an existing practice sees.** Any implementation ticket must state which of the two it edits — this
is the same inert-file trap recorded for form configurations in `HO-UI-917/918`.

---

## §2 — RELEASE CONTROL (new zone)

**Purpose:** answer *"what is actually running here, and does its code agree with its database?"*

### 2.1 Elements, sources, and absent-value behaviour

| # | Element | Source (exact) | Available? | When the value is ABSENT it must show |
|---|---|---|---|---|
| R1 | **Served release** | `GET /api/health` → `version` (mirror of `provenance.buildNumber`) | ✅ today (`local.171`) | **`UNKNOWN — refuse`**, never blank. A blank release reads as "fine". |
| R2 | **Served DB version** | `GET /api/health` → `databaseVersion` | ⛔ **GAP — field absent today** | **`NOT SURFACED (OAS-TKT-0069)`** — an explicit unbuilt state, not an empty string |
| R3 | **Schema number** | `GET /api/health` → `databaseSchemaVersion` | ✅ today (`120`) | **`UNKNOWN`** + R4 forced to `UNKNOWN` |
| R4 | **Schema drift flag** | `GET /api/health` → `schemaVersionDrift` | ✅ today (`false`) | ⛔ **`UNKNOWN`, styled as a WARNING, never as "no drift"** |
| R5 | **Schema phase** | `GET /api/health` → `schemaPhase` | ✅ today (`ready`) | **`UNKNOWN`** |
| R6 | **Content hash (identity)** | `GET /api/health` → `provenance.contentHash` | ✅ today | **`UNKNOWN — identity unverifiable`** |
| R7 | **Git commit** | `GET /api/health` → `provenance.gitCommit` | ✅ today | **`UNKNOWN`** |
| R8 | **Dirty-tree flags** | `provenance.gitDirty`, `provenance.sourceDirty`, `provenance.sourceDirtyCount`, `provenance.generatedOutputState` | ✅ today (`gitDirty: true`) | ⛔ **absent ⇒ show `UNKNOWN`, treat as DIRTY.** Absent must never render as clean. |
| R9 | **Provenance completeness** | `GET /api/health` → `provenance.provenanceComplete` + `provenanceNote` | ✅ today | **`INCOMPLETE`** when absent |
| R10 | **Environment** | `GET /api/health` → `environment` | ✅ today (`local`) | ⛔ **`UNKNOWN` — and the screen must NOT assume `local`.** |
| R11 | **Runtime identity / uptime** | `runtimeStartedAt`, `runtimeInstance` | ✅ today | **`UNKNOWN`** |
| R12 | **Release history / ledger** | `releases/local.N.json` (147 files) and `coordination/releases/*.coord.json` (135) — counts per the OAS-TKT-0068 plan | ⛔ **GAP — repository files, no endpoint** | **`NOT AVAILABLE IN-APP`** |
| R13 | **Pending migrations** | *would read* the migration runner's applied-vs-available set, the same state `schemaVersionDrift` is derived from | ⛔ **GAP — no endpoint exposes it (0 of 359)** | **`NOT AVAILABLE IN-APP`** |
| R14 | **Migration ceiling** (`PFO_MAX_MIGRATION_VERSION`) | container environment | ⛔ **GAP — not exposed by any endpoint** | ⛔ **`UNKNOWN — assume UNGUARDED`.** *An empty ceiling rendering as "armed" is the exact defect the ticket's negative control names.* |

### 2.2 Criterion C — served release and served DB version together

**R1 and R2 must render as a single adjacent pair, in one row, with one shared status.** They are the
founder's question; splitting them across panels reintroduces the problem this ticket exists to solve.

⛔ **Today that pair CANNOT be completed: R2 does not exist.** The honest render until `OAS-TKT-0069`
lands is:

```
Served release   local.171          ✅ from /api/health
Served DB        NOT SURFACED       ⛔ OAS-TKT-0069 in progress
```

**Not** a blank, and **not** `databaseSchemaVersion` substituted in its place — see §2.3.

### 2.3 ⛔ The substitution that must not happen

`databaseSchemaVersion` (**R3**) is **not** the served DB version (**R2**). Per the ratified
`OAS-TKT-0068` plan, a schema number **cannot distinguish database states that share it** — that plan
proved a structural fingerprint **byte-identical across a window in which `clinical_photograph` went
0 → 52 rows.** Rendering R3 in R2's place would show a value that looks authoritative and is not.
**They occupy separate rows with separate labels.**

### 2.4 Revision format — a transition the screen must survive

`OAS-TKT-0068` pins the new revision as **`<lane>.<YYYYMMDD>.<HHMM>`** (e.g. `local.20260829.1533`),
replacing `local.NNN`. **Health currently serves the OLD format (`local.171`).**

- The screen **must not parse or validate** the release string against either format. It displays what
  it is given. **Forward-only**: 282 historical records keep `local.NNN` and are not rewritten.
- **`HHMM` is not unique.** The 0068 plan measured a real collision (`local.58`/`local.59`, both
  `09:12`, identical content, different commits). ⇒ **the revision is a LABEL; `contentHash` (R6) is
  IDENTITY.** Where the screen must identify a build, it uses R6.
- **Ambiguity rule, inherited from 0068: an ambiguous revision must make a consumer REFUSE, not pick.**
  If two records share a revision, Release Control shows **`AMBIGUOUS — N candidates`** and resolves
  nothing.

---

## §3 — SYSTEM ADMINISTRATION (rename + regroup the existing `system` zone)

**Purpose:** reach the configuration surface the master list describes, plus the operational tools
already present. **No item here is new work — this is grouping, plus one new door (S1).**

| # | Element | Source (exact) | Available? | When ABSENT |
|---|---|---|---|---|
| S1 | **Configuration master list** — every configuration form, its configurations, and which is ACTIVE | `GET /api/form-configurations?catalog=1` for the live list; the governance narrative is `PracticeForceOneCFInventory.md` (OAS-TKT-0067, DONE) | ⚠ **PARTIAL** — the endpoint exists; **the master-list VIEW does not** | **`NO CONFIGURATIONS FOUND`** — never an empty page implying "none exist" |
| S2 | Dynamic Forms | existing `/ui/dynamic-forms.html` | ✅ | n/a — existing screen |
| S3 | CF Editor · Menu Editor · Kanban Editor | existing screens | ✅ | n/a |
| S4 | Definition Propagation | existing `/ui/definition-propagation.html` | ✅ | n/a |
| S5 | Runtime Log · Audit Log · Diagnostics | existing screens | ✅ | n/a |
| S6 | Staging Data · Backups · Clearinghouse | existing screens | ✅ | n/a |
| S7 | Clear DB Connections · Settings · Script Builder · POS Mock Transactions | existing screens | ✅ | n/a |
| S8 | **RBAC Administration** | currently in the `admin` zone | ✅ | ⚠ **Placement decision — see below** |

⚠ **S8 is a genuine either/or I am not deciding unilaterally:** RBAC Administration is *system
governance* by nature but sits in `Admin` today. **Moving it changes an existing user's muscle memory;
leaving it splits governance across two menus.** Reviewer's call.

⚠ **S1 is the only element here that needs building.** `PracticeForceOneCFInventory.md` is **439 KB of
wiki**, not an application surface — which is precisely the founder's complaint that governing the
system requires reading files rather than using it.

---

## §4 — GAPS: what cannot be surfaced today, and what each waits on

| Gap | Element | Blocked on | Evidence |
|---|---|---|---|
| **G1** | Served DB version (**R2**) | `OAS-TKT-0069` (IN_PROGRESS) surfacing `databaseVersion` at `/api/health` | field absent from the live 25-field response |
| **G2** | The value G1 would read | **`db_version_ledger` table does not exist.** The 0068 plan defines its DDL but explicitly creates nothing — it needs a separate ticket with a governed, 3-digit-padded migration number | 0068 §3, `databaseMutationPolicy: NONE` |
| **G3** | New revision format on the served release | build tooling still emits `local.NNN` | health serves `local.171` |
| **G4** | Release history (**R12**) | no endpoint over `releases/*.json` | 0 of 359 contexts |
| **G5** | Pending migrations (**R13**) | no endpoint | 0 of 359 contexts |
| **G6** | Migration ceiling (**R14**) | not exposed by any endpoint | 0 of 359 contexts |
| **G7** | Configuration master-list view (**S1**) | no view; endpoint exists | inventory is a wiki page |

**G2 is the deepest.** Everything the founder asked for on the database side rests on a table that has
not been created. **R2 cannot show a real value until G2 is closed**, and no menu work changes that.

---

## §5 — Negative controls (criterion E, stated once as a rule)

> **Every element above declares an absent-value render, and NONE of them is a blank or a benign
> default.** The ticket's own framing: *an admin screen that renders an empty version string as blank
> is the same defect class as an empty migration ceiling reading as armed.*

Three rules follow, and they are the ones an implementer must not soften:

1. **Absent ⇒ `UNKNOWN`, never empty, never zero, never `false`.** R4 (drift) and R8 (dirty) must render
   `UNKNOWN` as a **warning**, because their reassuring value and their missing value would otherwise
   look identical.
2. **Absent ⇒ assume the unsafe reading.** R8 absent ⇒ treat as DIRTY. R14 absent ⇒ assume UNGUARDED.
3. **Never substitute a neighbouring field** to fill a gap (§2.3).

**Suggested acceptance probe for the implementation ticket:** serve a health response with
`provenance` removed and assert the screen renders `UNKNOWN` in R6–R9 — **and prove that probe can go
red** by asserting it fails against the normal response first.

---

## §6 — Acceptance self-check

| | Criterion | Where |
|---|---|---|
| A | Both menus specified | §2 (Release Control), §3 (System Administration) |
| B | Every element names its data source | §2.1 and §3 tables — exact field paths / endpoints, or an explicit GAP |
| C | Served release and served DB version appear together | §2.2 — one adjacent pair, and the honest render while R2 is missing |
| D | Unavailable elements listed as gaps | §4 — G1–G7, each with its blocker |
| E | Absent-value behaviour stated per element | rightmost column of both tables, plus the three rules in §5 |
| F | Cargo carries only the permitted path | this file only |

**Stop conditions honoured:** the DB-version identity is **taken from the 0068 plan, not invented**
(§2.3, §2.4); the denominator is stated (§0); the probe was **proved able to go red** before its zeros
were believed (§0); the `build` keyword match was **read, not quoted** — it was `/script-builder`, so
the real count is 0.

**Bounds.** Measured against the **LOCAL** environment only (`environment: "local"`); the cloud service
is a different instance and I hold no authorization to read it. The 359 contexts are those registered
in source — I did not probe all 359 at runtime. Zone item counts come from the **seed** array in
`sidebar.js`; a practice whose menu row differs will see something else, which is §1's warning.
