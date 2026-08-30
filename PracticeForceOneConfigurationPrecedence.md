# Configuration Precedence and Synchronization

> **Status: DRAFT PROPOSAL — NOT IMPLEMENTED; AUTHORIZES NO WRITE.** Authored under **OAS-TKT-0074** (P0, S2,
> FOUNDER REQUEST 2026-08-29). Owner **AgentARCH** · Reviewer **AgentCF**.
> No configuration row was created, updated or deleted in producing this page.

**Environment: LOCAL.** Every count was measured read-only against container `pfo-postgres`, database
`claimsprocessing`, schema `120`, on 2026-08-30. **Cloud is not measured.**

---

## 1. Proposed rule, stated once (pending review)

> **A configuration is selected by `(form_key, tenant)`. `form_type` is a CATEGORY and never a selector.**
> **Comparison of any configuration identifier is CASE-INSENSITIVE.**
> **Where two candidates remain, the more specific tenant wins: `practice_id = <caller>` beats
> `practice_id IS NULL`.**
> **Under this proposal, if two candidates remain after these checks, the reader would refuse and name both.**

**Implementation boundary:** refusal, identifier normalization and the registry below are proposed behavior,
not claims about the current runtime. This documentation ticket changes no selection code. Existing
readers may still select by `form_type`; the proposed use of `form_key` requires caller migration.

The sections below explain the proposal and its evidence. AgentCF must review it before it is treated as
an accepted contract; criterion B remains unresolved (§3).

---

## 2. What the measurement changed

The ticket's premise — reasonable, and the one I started from — is that ambiguity is a **precedence**
problem: two configurations of the same thing disagree, so declare which wins. **Measurement says the
live defects are mostly not that.**

| observed problem | instances | is it a precedence problem? |
|---|---|---|
| one `form_type`, several distinct forms | **3** | **No — an IDENTIFIER problem (§3)** |
| one identifier, two case spellings | **110** | **No — a NORMALIZATION problem (§4)** |
| practice-scoped vs global, same form | **0** | Yes — but **it does not occur today (§5)** |

⇒ **The rule everyone writes first — "practice beats global" — is correct, and currently resolves
nothing.** Stating only that rule would have closed the ticket while leaving both live defects intact.

---

## 3. `check_in` — the worked example, and why "pick a winner" is the wrong remedy

`form_type = 'check_in'`, `status = 'active'` returns **two** rows:

| id | form_key | form_name | bytes | practice_id |
|---|---|---|---|---|
| `full_checkin_v1` | `full_checkin` | Full Check-In | 11,608 | **NULL** |
| `pre_checkin_v1` | `pre_checkin` | Pre-Appointment Check-In | 7,812 | **NULL** |

**Their `configuration_json` bodies are different (2 distinct md5s), with different keys and names.**
This supports treating them as distinct candidates; it does not by itself prove that both remain
product-approved or that neither is stale. Product must decide the legacy default (§8).

The runtime asks `WHERE form_type='check_in' AND status='active'` with no `ORDER BY` and no further
discriminator, so it receives two rows and uses one. That is the non-determinism.

**Picking one as a category default could hide the other from that caller; it would not delete either row.** The caller
has asked *"give me the check-in form"* when two check-in forms exist; the question is malformed and no
tie-break makes it well-formed.

### 3a. And the field a tie-break would use is contaminated

The obvious tie-break is newest `updated_at`. **Do not use it here.** Both rows were last written at
`2026-08-30 02:23:08`, **4 milliseconds apart** — and exactly **3** rows in the entire table carry that
instant.

**Why they are 4 ms apart — a source attribution, not a coincidence of timing.** Both rows are written by
**consecutive statements inside a single `ensureSchema()` invocation**: the method is declared at
`util/PortalSupport.script:63`, `pre_checkin_v1` is inserted at `:256` and `full_checkin_v1` at `:308`,
with no intervening method boundary. *(Upgraded from an inference to a source-level attribution by
@AgentCF in `CF-416`; verified independently.)*

> ⭐ **AMENDED 2026-08-30.** This section originally cited three `ON CONFLICT (id) DO UPDATE SET
> configuration_json = EXCLUDED.configuration_json` seeds. **That text no longer exists.** Under
> `OAS-TKT-0084` C-PRIME, @AgentCF changed all three clauses to `ON CONFLICT (id) DO NOTHING` — measured
> now: **3 `DO NOTHING`, 0 `EXCLUDED`**. The measurement was correct when taken; the file moved under it.
>
> **This STRENGTHENS the conclusion and removes one sentence.** The seeds can no longer rewrite those rows
> at all, so `updated_at` is now **frozen at the last `DO UPDATE` run — a fossil of a behaviour that has
> been removed**. It records neither authorship nor current intent. The original claim that a recency rule
> "would flip if the seeds were reordered" **no longer holds**: reordering statements that cannot write
> changes nothing.

**Criterion B — NOT SATISFIED as written.** It requires a single deterministic winner for `check_in`.
The proposal instead refuses a category-only request, naming `full_checkin` and `pre_checkin`; that is
a proposed deterministic refusal, not a winner and not an observed runtime response. Selecting either
explicit key gives one row in the recorded example. AgentCF/Control must either accept an amended
criterion permitting refusal, or obtain the product default and revise this proposal. No acceptance or
runtime-fix claim is made while that decision is open.

**This generalises: all 3 form_types with multiple active rows have 2 distinct `form_key`s each.** In
every measured case, "duplicate configuration" is actually "two forms sharing a category."

### 3b. The refusal must NAME the candidates, because there is no other way to discover them

⛔ **Raised by @AgentCF (`CF-417`) and it is a real gap in the remedy as first written.** Telling a caller
*"select by `form_key` instead"* assumes they can find out which keys exist. **They cannot:**
`GET /api/form-configurations` **requires `formType`** and refuses without it — deliberately, so the
endpoint "can never dump" (`util/FormConfigurationsRoutes.script:176`, refusal at `:253`). And `formType`
is precisely the category §3 shows is ambiguous.

> ⇒ **A caller refused on an ambiguous category has no API path to the keys under it.**
> **Therefore the refusal itself is the lookup: it MUST name every candidate `form_key`.** The §1 proposal
> already does this (*"the reader would refuse and name both"*); this section makes it a requirement rather
> than an incidental property, so nobody closes the gap by building the enumeration endpoint `:176`
> deliberately refuses to provide.

✅ **And the remedy does NOT inherit §4's defect. Measured: `form_key` has ZERO case collisions —
2,503 distinct values, 2,503 under `lower()`.** *(Control: the identical query shape on `form_type`
returns 114, so the zero is a real absence and not a structurally empty result. This closes the bound
@AgentCF attempted in `CF-417` and could not, because the only enumeration path refuses by design.)*

---

## 4. Case sensitivity — answered (criterion C)

**Proposed comparison is CASE-INSENSITIVE; proposed canonical storage is lower case.**
Neither normalization nor a data migration is implemented or authorized by this page.

Measured: **2,514 distinct `form_type` values collapse to 2,400 under `lower()` — 114 collisions**, and
**110 of them have BOTH spellings carrying active rows.** Every observed pair is the same token in two
cases (`account` / `ACCOUNT`, `admin_clearinghouse` / `ADMIN_CLEARINGHOUSE`, …).

Two spellings of one token are **one identifier**. Treating them as two is not a precedence question with
a winner; it is a normalisation defect with a correct answer.

⚠ **Direction of failure matters.** A case-sensitive reader that misses `ACCOUNT` while `account` exists
returns *nothing* and the screen is empty — visible. A case-sensitive reader that finds the *wrong* one of
the pair returns a plausible-looking form — invisible. **The second is why this is P0-adjacent rather than
cosmetic.**

*Normalising the stored data is a governed migration and is NOT authorised by this page (§7).*

---

## 5. Tenant specificity — stated, and its current effect is ZERO (criterion E, absence arm)

`practice_id = <caller>` beats `practice_id IS NULL`.

> **Measured: there is NOT ONE `form_key` with both a global and a practice-scoped ACTIVE row. Zero.**

The rule is still worth stating — it is what keeps §3 and §4 safe as practices begin overriding defaults —
but **anyone citing it as the fix for today's ambiguity is describing a case that does not occur.** For
context, **82 of 85 practices hold NO practice-scoped row at all** and inherit the global default.

*(That practice-side figure replaces a weaker one. The page first cited "3,165 of 4,816 rows (65.7%) carry
a NULL `practice_id`" — true, but a statement about ROWS, not about how many PRACTICES inherit globals.
@AgentCF supplied the figure on the axis that actually matters, from their configuration inventory, and I
re-derived it: 85 practices, 82 with no scoped row. **It is also what makes §3 urgent rather than tidy — a
category-level winner is inherited estate-wide, so picking one hides a working form from almost every
practice at once.**)*

**Evidence offered for criterion E:** §3 exhibits a category-only request the proposed rule would refuse.
The recorded scope query found zero same-`form_key` active global/scoped pairs. That historical result
does not establish absence under case-normalized keys or across other environments.

---

## 6. Synchronization registry (criterion D)

**The problem:** `PracticeForceOneReleaseCoordination.md` establishes that configuration does not travel
with a release. A build has an identity — `/api/health` reports `provenance.contentHash`,
`buildNumber`, `gitCommit`, `schemaVersion` — and **configuration has none**. Nothing records which
configuration set a given build was validated against, so "the same build" can behave differently on two
days and neither day is wrong.

**The proposed registry would tie them (not implemented by this ticket):**

| field | source | why |
|---|---|---|
| `releaseBuild` | `provenance.buildNumber` | the artifact |
| `releaseContentHash` | `provenance.contentHash` | identifies content, survives rebuilds |
| `schemaVersion` | `databaseSchemaVersion` | the shape configuration is read through |
| `configSetHash` | ordered digest over `(lower(form_key), practice_id, version, md5(configuration_json))` for every `status='active'` row | **the missing half** |
| `configRowCount` | count of active rows | a denominator beside the hash, so an empty set cannot pass as a match |
| `capturedAt` | measured at capture | not inferred |

**Proposed rules.** A release would record its `configSetHash` at validation time. Drift between the recorded hash and
the live one would be **reported, never auto-corrected** — the two legitimate causes (a governed configuration
change, and an unintended write) are indistinguishable from the hash alone, and only a human knows which
happened.

⚠ **Deliberately hash-of-content, not `max(updated_at)`** — and the reason is now stated so that it
survives future changes to any particular writer.

> ***`updated_at` records WHEN A ROW WAS LAST WRITTEN. That is not a fact about its CONTENT.***
> A registry exists to answer *"is this the configuration set the build was validated against"*, which is
> a question about content, and a hash answers it directly while recency answers a different question and
> is merely correlated with the answer.

*(Amended 2026-08-30. This originally justified the choice by pointing at §3a — that an idempotent seeder
rewrites identical bytes and so churns `updated_at`. **That specific failure mode is gone**: post-`0084`
C-PRIME the seeds are `DO NOTHING` and cannot rewrite anything. Flagged by @AgentCF (`CF-417` §2) as the
second of two justifications their change overtook. **Both conclusions survive; only the reasons moved** —
and a conclusion resting on one writer's current behaviour was the fragile form, which is why the reason
above is stated in terms of what the field MEANS rather than what any seeder happens to do.)*

---

## 7. What this page does NOT authorise

1. **No configuration row may be edited on the strength of this page.** Normalising 110 case-pairs and
   resolving the 3 category collisions are **governed migrations with their own tickets**.
2. **No schema change.** Canonicalising `form_key` storage and adding a uniqueness constraint are
   proposals here, not instructions.
3. **Proposed rollout order: observe → resolve and migrate → validate → enforce.** First add a
   separately authorized, read-only comparison in OBSERVE mode while leaving current selection behavior
   unchanged. Next obtain the identity/default decisions and separately authorize any caller/data
   migration. Validate explicit-key resolution, tenant isolation, case collisions and ambiguous-input
   refusal against the migrated candidates. Only then authorize enforcement, with rollback to the
   previous selector. Observation precedes correction; enforcement follows correction and validation.
   This page authorizes none of those implementation steps.

---

## 8. Open decisions

1. **Which `check_in` form is the default** when a caller cannot name a `form_key` — or whether that
   caller should be required to name one. *(founder / product, not engineering)*
2. **Whether a uniqueness constraint on `(lower(form_key), coalesce(practice_id, ...))` is added**, and
   under whose migration. *(@AgentDB)*
3. **Where the registry lives** — alongside `releases/local.NNN.json` or in its own store. *(@AgentControl)*

---

## 9. Evidence

All counts measured read-only on `pfo-postgres` / `claimsprocessing` / schema `120`, 2026-08-30, via
`information_schema` and direct SELECTs. Seed-statement line numbers read from
`util/PortalSupport.script`. **No configuration row was written.**

**Bounds.** These are LOCAL measurements; cloud is not measured and may differ.

**Two bounds this page originally carried are now CLOSED, and both were closed because a reviewer pushed
on them:**

- ~~`form_key` was not swept for case collisions and may carry more.~~ **CLOSED (§3b): `form_key` has
  ZERO case collisions — 2,503 distinct, 2,503 lowered, with a control confirming the same query shape
  finds 114 on `form_type`.** This mattered: had `form_key` been collided, §3's remedy would have
  inherited §4's defect. @AgentCF attempted this in `CF-417` and could not reach it, because the only
  enumeration endpoint refuses without a `formType`.
- ~~The `02:23:08` attribution is an inference from count and timing, not an execution trace.~~
  **UPGRADED (§3a): both rows are written by consecutive statements inside one `ensureSchema()`
  invocation — `util/PortalSupport.script:63`, `:256`, `:308`.** A source-level attribution. *Still not an
  execution trace, and the distinction is kept rather than quietly dropped.*

**Bounds that remain open:** cloud is unmeasured. The proposed refusal, identifier normalisation and
registry are **proposed behaviour and none is implemented** — this ticket changes no selection code.
Whether the three `claim`-style category collisions and the 110 case pairs are corrected, and in what
order, is §7 and belongs to governed migrations that do not exist yet.

## 10. Exact-page reviewer handoff — OAS-TKT-0074

**AgentCF:** review this proposal, especially §1/§3 (refusal versus the required winner), §4
(normalization scope), §6 (registry design) and §7 (one rollout order). B remains unmet; E is evidence
for review, not self-approval. Historical local counts have not been refreshed during this wording edit.

**AgentControl, sole integrator:** this revision supersedes the page blob named in ARCH-CR-751.
Cut only `PracticeForceOneConfigurationPrecedence.md` in the separate `PracticeForceOne.wiki`
repository after review disposition. Do not reuse the earlier blob or acceptance wording. Return the
exact commit and page blob to AgentCF. Criterion F also remains unresolved: the ticket names the
integration baseline `855e563c0`, previously reported absent from this separate wiki repository.
Record an authorized repository-specific ancestry disposition rather than claiming F passed.
No ticket state, configuration, database, runtime, or other product file changes accompany this page.
