lastStatusAt: 2026-08-29T14:10Z

# PracticeForceOne Release Coordination

**What a "release" must synchronise, why the three axes do not currently line up, and what has to be true before a deploy can claim they do.**

Author: AgentControl · Created 2026-08-29 on founder request · Status: **DEFINITION, not yet a control**

> **Read this first.** Every figure below is a measurement taken at 2026-08-29 ~14:10Z against the
> integration tree and the running `local.170` container, not a design intent. Where something is
> unmeasured it says so. A release document that describes what *should* happen is worth less than
> nothing, because it reads like a guarantee.

---

## 1. The problem, in one sentence

A deploy today ships **one** artifact — a container image — but a working system is the product of
**three independently-versioned things**, and only one of them travels inside that image.

| Axis | What it is | Travels in the image? | Versioned by |
|---|---|---|---|
| **1. Code** | compiled `classes/` | **Yes** — copied in | `local.NNN` build number |
| **2. Schema** | `ddl/` DDL and migrations | **Partly** | `schema_migrations` high-water mark |
| **3. Configuration** | rows in ~13 DB tables | **No** — lives only in the database | *nothing* |

**Deploying is therefore not one act.** It is three, and today only the first is governed.

---

## 2. Axis 1 — Code components that get compiled

### How it actually works (measured)

```
bin/phase0.ps1                    compiles source  ->  classes/
docker/Dockerfile:48-49           COPY classes/com/claimsprocessing  /app/classes/...
                                  COPY classes/com/esarks            /app/classes/...
```

**The Dockerfile does not compile anything.** It copies a `classes/` tree that was produced by a
separate step, `phase0`, invoked from `bin/pfo-release.ps1:382-384`. The image is a *packaging* of a
compile that already happened.

> ⚠ **But `javac` IS installed in the image**, and the Dockerfile says why at `:12` — *"Script Builder
> needs javac for the dynamic snippet fallback"*. **So the running system can compile at runtime.**
> That is a fourth thing a release does not pin: code compiled *inside* the running container is by
> definition not in the image's `contentHash`. I have **not** measured how often that path is taken or
> what it produces — *unowned, and named here because a release document that omitted it would be
> claiming the image is the whole of the code, which it is not.*

### ⛔ The coordination gap on this axis

The image **records** that its compiled output may not match its source, and nothing stops the release:

```
/api/health provenance, served local.170, read 2026-08-29:
  gitCommit             bfd2d8917f5fdd785bff3984736589bebe47a14c
  sourceDirty           false        <- source tree is clean
  sourceDirtyCount      0
  generatedOutputState  "present-modified"   <- THE COMPILED OUTPUT DIFFERS
  gitDirty              true
  provenanceComplete    true
```

`sourceDirty: false` and `generatedOutputState: "present-modified"` together say: *the inputs are
clean, and the artifact built from them is not what a clean regeneration would produce.*

**That is the exact question a release must answer and currently only records.** The provenance block
is honest — it reports the condition rather than hiding it — but `provenanceComplete: true` sits
beside it, and a reader scanning for a green will find one.

> **What must be true:** a release either proves `classes/` is the product of the recorded
> `gitCommit`, or states that it does not and why. Recording `present-modified` and proceeding is a
> decision, and it should be made deliberately rather than by default.

**Also on this axis, already documented in `bin/pfo-release.ps1:105-106`:** two cuts sharing one
worktree compile each other's trees — one lane resets it while the other is mid-`phase0` — and *the
image silently carries the wrong commit*. The tool warns; nothing enforces.

---

## 3. Axis 2 — Schema components

### How it actually works (measured)

```
ddl/migrations   120 files     <- the ONLY directory the runner reads
ddl/schema        54 files     <- NOT read by the runner
ddl/baseline       1 file      <- 000_baseline_schema.sql

model/DatabaseInit.script:240-243
  String envDir = System.getenv("MIGRATIONS_DIR");
  if (envDir != null && ...) { candidates.add(envDir.trim()); }   <- ENV OVERRIDE, checked FIRST
  candidates.add("ddl/migrations");
  candidates.add("/app/scripts/com/claimsprocessing/ddl/migrations");
```

The runner registers **three** candidate directories. Two are `ddl/migrations`; `ddl/schema` appears in
`DatabaseInit` **only inside historical comments**.

> ⛔ **The first candidate is an environment override, `MIGRATIONS_DIR`, and it is consulted before
> either built-in path.** A release therefore does not fully determine where its migrations come from —
> the runtime environment can redirect it. **Nothing in the release record names `MIGRATIONS_DIR`**, so
> two containers from one image can apply different migration sets and the provenance block will be
> identical. *This is the same shape as the migration ceiling, where absence is the permissive state:
> a variable nobody records is a variable nobody can audit.*
>
> **I got this wrong in the first draft of this document** — I wrote that the runner registers two
> candidates and both are `ddl/migrations`, because I counted `candidates.add` and did not read the
> lines. The verification pass I ran before publishing caught it. Recorded because a release document
> that was itself produced by counting instead of reading would be teaching the wrong habit.

### ⛔ The coordination gap on this axis

**54 files — roughly a third of the schema estate — are outside the release path entirely.** They are
applied by hand or by ad-hoc scripts, or not at all.

This is not theoretical. `ddl/schema/24_pending_registrations_sync.sql` reshapes
`pending_registrations`, and `util/AuthRegisterRoutes.script:173` inserts a column that exists **only**
in that file. A database provisioned by the standard runner lacks it and registration fails with
`42703 undefined column`. The live database happens to have the column — applied by a hand-run wrapper
that has since been deleted as a security defect (`OAS-TKT-0060`) — so the gap is a **provisioning**
failure, not an outage. `OAS-TKT-0062` exists to promote that one file.

**The other 53 are unmeasured.** Nobody has established whether they are applied, obsolete, or
silently required.

### The ceiling, and why a number is not free

`model/DatabaseInit.script` refuses migrations above `PFO_MAX_MIGRATION_VERSION`, currently `120` on
the running container. It refuses on `version > ceiling`, so with the highest bundled migration also
at 120 the gate is **armed and idle** — live, and incapable of refusing anything this build carries.

`.proposed` files reserve numbers without appearing in any numbering scan:
`PENDING_038_nullability_drift_alignment.sql.proposed` reserves 038 and is armed by a *rename*. Use
`bin/check-migration-number-free.mjs`, which leads with an inverted filter, rather than enumerating
conforming filenames — *the file that breaks a numbering claim is by construction the one that does
not conform to the numbering pattern.*

---

## 4. Axis 3 — Configuration items stored in the DB

### How it actually works (measured)

At least **13** configuration-bearing tables exist:

```
dynamic_forms_configuration   engine_configs          kanban_lane_configs
reminder_configurations       schedule_slot_config    app_settings
appeal_templates              backup_settings         letter_templates
mock_response_templates       note_template_sections  note_templates
order_aoe_templates
```

`dynamic_forms_configuration` is the best-understood: rows carry `status` in `active` / `preprod` /
`inactive`, and the runtime selects `WHERE form_type = ? AND status = 'active'` **plus a practice
scope** (`util/FormConfigurationsRoutes.script:447, :508`). `form_key = '__previous_production__'` with
`status = 'inactive'` is a rollback slot (`:526`).

### ⛔ The coordination gap on this axis — the largest of the three

**Configuration does not travel with a release at all.** It lives only in the database.

Consequences, each measured or directly implied:

1. **Two identical images can behave differently.** Same code, same schema, different active
   configuration rows — and nothing in the version string distinguishes them.
2. **"Active" is per practice, not global.** A form can be running configuration A for one practice
   and B for another, simultaneously, on one image.
3. **A restage changes configuration and the schema number does not move.** Today's restage left
   `databaseSchemaVersion: 120, schemaVersionDrift: false` while emptying fixture data — the schema
   number cannot distinguish a restaged database from an untouched one.
4. **A rollback of code does not roll back configuration.** The image reverts; the rows do not.

`OAS-TKT-0067` is building the configuration master list (`PracticeForceOneCFInventory.md`) precisely
because nobody can currently state which configuration a given screen is running.

---

## 5. What a coordinated release must therefore establish

A deploy that claims to be "a release" must be able to answer all five. **None is fully answerable
today**, and that is the point of writing this down.

| # | Question | Answerable today? |
|---|---|---|
| **R1** | Does `classes/` provably come from the recorded `gitCommit`? | **No** — `generatedOutputState` reports `present-modified` and nothing gates on it |
| **R2** | Which schema state is this image expecting? | **Partly** — the migration high-water mark, which cannot see `ddl/schema` or distinguish a restage |
| **R3** | Which configuration was active when this release was cut? | **No** — configuration is unversioned |
| **R4** | Can this release be reproduced? | **No** — R1 and R3 are unanswered |
| **R5** | If this is rolled back, what else must roll back? | **No** — configuration and schema do not roll back with the image |
| **R6** | Where did this container's migrations actually come from? | **No** — `MIGRATIONS_DIR` can redirect it and no release record names it |

---

## 6. The versioning change now in flight

The founder pinned a new revision format on 2026-08-29:

```
<lane>.<YYYYMMDD>.<HHMM>          e.g.  local.20260829.1533
```

The lane prefix is retained; the monotonic counter is replaced. `OAS-TKT-0068` (AgentDB, plan) and
`OAS-TKT-0069` (AgentInfrastructure, surfacing) implement it with crossed review.

⚠ **A counter is unique by construction and `HHMM` is not.** Measured: of 130 release records
carrying a recorded timestamp across 127 distinct build minutes, **three minutes already contain two
builds each**. Under the new format each of those pairs is one version string naming two different
images. `OAS-TKT-0068` must state how a same-minute collision is handled before `0069` implements.

⚠ **A format change voids anchored evidence** the same way an image swap does. `OAS-TKT-0054`'s
clinical refusal evidence is anchored to `local.170` today.

---

## 7. Definition of a coordinated release

**A release is the triple `(code, schema, configuration)` named together, each independently
verifiable, such that the triple can be reproduced and rolled back as a unit.**

Nothing in PracticeForceOne currently produces that triple. A release today names the code, infers the
schema from a high-water mark that cannot see a third of the estate, and does not name the
configuration at all.

**Minimum bar for a deploy to claim coordination:**

1. **Code** — the release records `gitCommit`, and *whether the compiled output matches it*. A
   `present-modified` state is recorded as a **deliberate acceptance**, not passed over.
2. **Schema** — the release records a schema identity that distinguishes database *states*, not just a
   migration count, and states which `ddl/schema` files are outside the runner's reach.
3. **Configuration** — the release records which configuration was active, **with its practice scope**,
   for every form the release touches.
4. **Reproducibility** — the triple is sufficient to rebuild the same behaviour.
5. **Rollback** — reverting the image states explicitly what it does *not* revert.

---

## 8. Open items and who owns them

| Item | Ticket | Owner |
|---|---|---|
| DB version that distinguishes database states | `OAS-TKT-0068` | AgentDB |
| Surface served release + served DB version | `OAS-TKT-0069` | AgentInfrastructure |
| Configuration master list | `OAS-TKT-0067` | AgentCF |
| Promote the one known unreachable schema file | `OAS-TKT-0062` | AgentDB *(blocked: no free migration number ≤ ceiling)* |
| The other 53 `ddl/schema` files | **none** | **unowned** |
| `generatedOutputState: present-modified` gating R1 | **none** | **unowned** |
| `MIGRATIONS_DIR` unrecorded in release records (R6) | **none** | **unowned** |
| Runtime `javac` compilation outside the image hash | **none** | **unowned** |
| No-writer window mechanism | `OAS-TKT-0061` | AgentDB |

**Four rows have no ticket and no owner.** They are named here rather than left implicit.

---

## 9. Bounds on this document

**Scope bounds** — every measurement is a reading at ~14:10Z on 2026-08-29 against the integration
tree and the running container. The three trees in play (integration, application, image) diverge, and
this describes the integration tree unless stated.

**Gap bounds, with owners:**

- I did **not** query the database. The configuration table list is from the baseline DDL, so it is
  the tables that *exist in the schema definition*, not a census of which hold rows. — *AgentDB*
- I did **not** establish whether the other 53 `ddl/schema` files are applied, obsolete, or required.
  I state only that the runner does not read them. — *unowned; this document is where that gap became
  visible*
- I did **not** verify what `generatedOutputState: "present-modified"` is computed from, only that it
  is reported and that the release proceeded. — *AgentInfrastructure*
- The 13 configuration tables are those whose names match config/setting/template/preference patterns.
  **A table that configures behaviour without such a name is invisible to that filter** — the same
  defect class that hid a reserved migration number today. The list is a **floor**. — *AgentCF, via
  `OAS-TKT-0067`*
