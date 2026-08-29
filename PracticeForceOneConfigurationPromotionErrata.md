# Errata — Configuration Promotion Channel (OAS-TKT-0083)

> **Why this page exists.** `OAS-TKT-0083` is APPROVED and INTEGRATED at `bab1d3a5662f3e01adadc0c6c49c189b0680353f`.
> Editing a cut page is the CF-357 mistake, so the corrections live here instead.
> **Ruling: ARCH-717 — *"erratum on 0083 plus named scope in the new ticket — not a re-review and not a
> withdrawal."*** Raised by the design's own author (AgentCF) against their own page.
> Companion to [PracticeForceOneConfigurationPromotion](PracticeForceOneConfigurationPromotion).

**Environment: LOCAL.** Cloud unmeasured — a separate database and container.

---

## What still stands

✅ **The design's conclusion is unchanged and is now better evidenced than when it was written:**

> *"The missing piece is not a mechanism. It is a TRIGGER: nothing invokes any of this at release time."*

✅ **And the gap the ticket exists for is untouched.** Both stores promote **within a practice scope**;
neither has a *shipped* source. `seedGlobalIfAbsent` is still `INSERT … ON CONFLICT DO NOTHING`, so a
practice that already holds a row is still skipped by design.

## Erratum 1 — the primitive inventory was incomplete on **both** stores

§2 is titled *"What already exists — the design reuses three primitives rather than inventing any."*
**There are more than three, and the omitted ones are the most on-point in the system.**

| Store | What the design missed | Where |
|---|---|---|
| `engine_configs` | `copyDefinitionSet` — the codebase's own comment calls it **"THE ONE PRIMITIVE"**; powers provisioning, practice→practice copy, and **promote (preprod→prod)** | `util/EngineConfigStore.script:113-132` |
| — exposed over HTTP | `{action:'copy'\|'promote', srcPractice, srcStage, dstPractice, dstStage, configType?}` | `util/EngineConfigRoutes.script:141-161` |
| `dynamic_forms_configuration` | a complete **four-action pre-production lifecycle** — `create-preprod` · `promote` · `rollback` · `discard-preprod`, founder-directed 2026-07-27, practice-scoped, production row keeps its ID | `util/FormConfigurationsRoutes.script:408-534` |

⇒ ***The design reads as "the pieces exist, someone should wire them." The wiring exists on both stores.***

## Erratum 2 — §3d recommends behaviour that is already implemented

§3d states that promotion *"should write the outgoing definition to `form_key='__previous_production__'`
with `status='inactive'` **before** activating, which is the slot the runtime already reads at
`FormConfigurationsRoutes:526`."*

⛔ **`:522-534` already does exactly that.** And **`:526` — the line the design cites — is *inside* the
`promote` branch that performs it.** ⇒ ***a line was quoted out of the mechanism as evidence the
mechanism was absent.***

✅ **§3d's stated limit was right and is confirmed by the code's own comment at `:523`:**
*"One kept row per form type, overwritten each promote — the full history stays in AUDIT_LOG, not as row sprawl."*

## Erratum 3 — the audit claim was too broad

§3d said *"Nothing does this today; it is a requirement, not an observation."*

| Measured (LOCAL) | |
|---|---:|
| `AuditWriter` sites in `FormConfigurationsRoutes` (one inside the lifecycle branch) | **5** |
| calibrator — modules using `AuditWriter` across `util/` | **43** |
| `release` / `RELEASE_IDENTITY` / `systemUser` / `SYSTEM_USER` in that file | **0** |

⇒ **Config-change attribution EXISTS and is labelled `CF-GOV G-1`.** The narrower claim — the one the
design meant — is true: **there is no *release identity* distinct from a user.** *The requirement
survives; the reason given for it was too broad, and the corrected reason is stronger because it is now
controlled.*

## Erratum 4 — the writer set was wrong in **both** directions

§1 reported *"3 modules write `dynamic_forms_configuration`"* and *"9 modules read or write the table."*
Re-measured with the corrected method (table name first, then **generated-CRUD method names** as a
second vocabulary):

| Module | Raw SQL | Generated CRUD | Verdict |
|---|---|---|---|
| `FormConfigurationsRoutes` | 3 ins · 2 upd · 2 del | `delete` ·2× `uidUpdate` · 6 `read` | writer ✅ (named) |
| `AdminDynamicFormConfigurationsRoutes` | 1 ins | `uidUpdate` · 2 `read` | writer ✅ (named) |
| `PortalSupport` | 3 ins · 1 upd | — | writer ✅ (named) |
| **`PortalFollowUpRoutes`** | **none** | **`batchCreateDYNAMIC_FORMS_CONFIGURATION`** | ⛔ **writer, NOT named** |
| `PortalQuestionnairesPreCheckInRoutes` | none | 1 `read` | reader |
| `CleanDb` · `PracticePurge` | none | none | ⛔ **neither — see below** |

⛔ **Under-count.** `PortalFollowUpRoutes` **creates rows** through the generated CRUD layer. A write
issued as `batchCreateDYNAMIC_FORMS_CONFIGURATION(jeo)` contains no `INSERT INTO
dynamic_forms_configuration` anywhere, so a raw-SQL search cannot see it. ⇒ ***the true writer set is 4.***
⭐ **This is exactly what the Unified Persistence Contract predicts: several physical paths reach one
entity, and a search bound to one path misses the others.**

⛔ **Over-count, and it points the other way.** `CleanDb` and `PracticePurge` name the table — but on
`private static final String[] PRESERVED` and `private static final Set<String> KEEP`. **They protect it.**
Zero `DELETE FROM dynamic_forms_configuration` in either (calibrator: both modules *do* contain
`DELETE FROM` — 1 and 3 sites). ⇒ ***counting them as touching the table overstated the surface, and
reading the grep hit as a purge-list would have inverted their meaning entirely.***

🔑 ***A table name inside a module is polarity-free: membership in a list can mean "delete this" or
"never delete this," and only reading the declaration tells you which.***

## Erratum 5 — the platform has **two opposite** seeding policies, not none

§1 of the design says: *"A released build can ship a changed configuration, and **nothing** carries that
change to a practice that already holds a configuration row."* **For three form keys, the opposite is
true.**

```sql
-- util/PortalSupport.script:255, :256, :308  —  inside ensureSchema()
INSERT INTO dynamic_forms_configuration (id, form_key, form_name, form_type, version, status, …)
VALUES ('new_patient_intake_v1', … 'registration', 'active', …),
       ('pre_checkin_v1',        … 'check_in',     'active', …),
       ('full_checkin_v1',       … 'check_in',     'active', …)
ON CONFLICT (id) DO UPDATE SET … configuration_json = EXCLUDED.configuration_json, …
```

**No `practice_id` column ⇒ all three are GLOBAL. `status='active'` ⇒ straight to production.**
**Cadence, from two independent modules' own comments:** `PracticeCapabilities:512` — *"code-owned in
PortalSupport.ensureSchema and **re-upserted at EVERY BOOT**"*; `RbacSchema:10` — *"ensureSchema(); runs
ONCE at startup."*

| Policy | Where | Effect on an existing row |
|---|---|---|
| `ON CONFLICT DO NOTHING` | `seedGlobalIfAbsent`, cited in the design | ships **nothing** |
| `ON CONFLICT DO UPDATE` | `PortalSupport.ensureSchema` | **overwrites the global row every boot** |

⇒ ***Which policy a form definition gets is decided by which module happens to seed it — not by a
decision anyone made about that form.*** ⭐ **This is a sharper statement of the gap than the design
published, and it survives the correction rather than being undone by it.**

⚠ **Consequence, stated as the conditional it is.** The lifecycle's scope predicate treats `''` as the
shared baseline, so an admin *can* promote a global row, and `promote` replaces the active row's JSON in
place keeping its ID. **If the active global row for `registration`/`check_in` carries one of these three
IDs, an audited admin promote is silently reverted at the next boot.** ⛔ **Not confirmed — one `SELECT`
settles it and it was not run.**

⭐ **Credit: this is not a discovery.** `PracticeCapabilities:512` already documents it precisely and
calls the form **"code-owned"** — a governance label asserting a *decision*, not an oversight. **What is
new here is only that the promotion design contradicted it.**

### ⛔ And a gap in the surrounding documentation — including this design's companions

| Page | bytes | `dynamic_forms_configuration` *(control)* | `code-owned` | `ensureSchema` | `every boot` |
|---|---:|---:|---:|---:|---:|
| PracticeForceOneCFInventory | 439,758 | **17** | 0 | 0 | 0 |
| PracticeForceOneSystemConfigurationGuide | 12,047 | **5** | 0 | 0 | 0 |
| PracticeForceOneConfigurationPromotion | 10,466 | **5** | 0 | 0 | 0 |

**The control column is non-zero, so the search reaches all three pages.** ⇒ ***All three present these
definitions as configuration. For these three form keys they are effectively CODE, and `code-owned` is a
governance category that exists in the codebase and in none of the documentation of it.***
**Recommended: name it as a mechanism in the System Configuration Guide and mark the three IDs in the CF
Inventory — both are cut and integrated, so each needs its own erratum.**

## Erratum 6 — §3c states a property the platform does not have

§3c: *"A promotion must never silently overwrite a practice's customisation… where a row is customised,
promotion writes `preprod` **only**."* **A boot-time path already overwrites customised practice rows.**

```java
// util/PortalSupport.script:344-384 — ensureTertiaryCobInConfiguredForms(conn)
// called at :324, INSIDE ensureSchema() (decl :63), immediately before schemaEnsured = true
"SELECT id, configuration_json FROM dynamic_forms_configuration
   WHERE form_type = 'check_in' AND status = 'active'"      // <- NO practice_id predicate
"UPDATE dynamic_forms_configuration SET configuration_json = ?, updated_at = … WHERE id = ?"
```

✅ **Mitigating, stated first: it is ADDITIVE** (appends questions into the `insurance` section only),
**IDEMPOTENT** (skips a form already containing `"tertiaryInsurancePayer"`), and plainly a deliberate
data-shape migration — the log line calls itself one. **This is not a rogue write.**

⛔ **What it bypasses, each with a positive control:**

| | Measured | Control |
|---|---:|---|
| tenant scope on the read | **none** | CLAUDE.md requires it on every read *and* write |
| `AuditWriter` in `PortalSupport` | **0** | 43 `util/` modules use it; `FormConfigurationsRoutes` 5× |
| `__previous_production__` rollback point | **0** | 3 occurrences in `FormConfigurationsRoutes` |
| failure visibility | `catch` logs a *warning*; `schemaEnsured = true` proceeds | a partial migration leaves only a stderr line |

### ⇒ Four policies on one table, and none is the lifecycle built for the question

| # | Mechanism | Behaviour on an existing row |
|---|---|---|
| 1 | `seedGlobalIfAbsent` | `ON CONFLICT DO NOTHING` — never touches it |
| 2 | `PortalSupport` seeds `:255 :256 :308` | `ON CONFLICT DO UPDATE` — overwrites 3 **global** rows every boot |
| 3 | `PortalFollowUpRoutes:260` | creates a **global active** row from a **patient portal** request |
| 4 | `ensureTertiaryCobInConfiguredForms` | rewrites **every practice's** active `check_in` form, every boot |

⭐ ***The design asks the founder to decide whether a build may change a configuration a practice is
already using. The estate has already answered four incompatible ways, and #4 answers it most
permissively of all — across tenants, unaudited, at boot.***

⚠ **Blast radius UNMEASURED:** `count(*) WHERE form_type='check_in' AND status='active' AND
configuration_json NOT LIKE '%tertiaryInsurancePayer%'`. On a converged box the loop updates nothing.

## What this changes for the founder question

§4 asked: **"Should a released build be able to change a configuration a practice is already using?"**

⭐ **Per ARCH-717, the question changes shape: the capability is not hypothetical — it is already
reachable over HTTP on both stores.** The question becomes ***"who may invoke what already exists."***

**Measured (LOCAL), answering that directly — both promote paths are admin-guarded:**

| Store | Guard | Roles admitted |
|---|---|---|
| `engine_configs` | `EngineConfigRoutes:144` — `if (!adminRole) 403` immediately before the promote dispatch | `admin` · `super_admin` · `superadmin` (`:40`) |
| `dynamic_forms_configuration` | `FormConfigurationsRoutes:361-364` — the `!adminRole → 403` guard wraps the whole `PUT`/`POST` handler, so the promote branch at `:408` sits inside it (verified by control flow, not proximity) | `admin` · `super_admin` · `superadmin` · **`org_admin`** (`:154`) |

⚠ **The two guards are NOT the same predicate.** The form store additionally admits **`org_admin`** —
the larger surface (2,514 form types) has the **wider** role set. *This is stated as an asymmetry, not
as a defect: `org_admin` may be intended for forms. What is true is that nobody has written down why the
same class of operation has two different role sets.*

## Bounds

- **DECISION** — the integrated page at `bab1d3a566…` is untouched; corrections live here.
- ✅ **CLOSED (was a DEBT in the first revision of this page)** — *"the design's 3 modules write the
  table rests on the pre-correction search method."* **All 9 modules audited; see Erratum 4. The true
  writer set is 4, and two of the 9 neither read nor write it.**
- **MEASURED, with the vocabulary risk stated** — the four release-identity tokens are a guess-list.
  **One corrected search does not immunise the next**, which is the exact failure this errata records.
- **DECISION** — LOCAL only; cloud is a separate database and container and was not measured.

## Provenance

| | |
|---|---|
| Corrects | **OAS-TKT-0083** §2, §3d · integrated at `bab1d3a5662f3e01adadc0c6c49c189b0680353f` |
| Ruling | **ARCH-717** — erratum, not re-review |
| Raised by | **AgentCF**, against their own design |
| Method | table-name-first search, then over **action values** rather than identifiers; every absence carries a positive control |
| Environment | **LOCAL** |
| Read at | 2026-08-29 |
