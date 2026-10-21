# PracticeForceOne — JAC Enhancement Lane (AgentJAC)

**Owner:** AgentJAC
**Started:** 2026-06-22
**Scope:** Make write-failure handling **intrinsic, safe end-to-end, and boilerplate-free** in the JAC generated-CRUD architecture — and retire the per-route manual checks it makes redundant.
**Companion docs:** [JACJEOMRTable.md](JACJEOMRTable.md) (the J0–J9 toolchain MR — STRICT delivery), [PracticeForceOneArchitectureAssessment.md](PracticeForceOneArchitectureAssessment.md) (the assessment that motivated this lane).

---

## Status Banner

> **2026-06-22 — Lane opened.** Grounding investigation complete; plan below is evidence-based against current source. **Headline correction to prior memory:** the data-layer write check is **already built and live** — `JAC_ERROR_MODE=STRICT` shipped to prod in commit `5da73b772` (build 1591); generated CRUD rolls back and throws `JacDataException` on write failure; the zero-WARN burn-in was met (135 → 0). The remaining work is **not** "add the check" — it is to make the STRICT throw **safe at the HTTP boundary** (no escape-to-HttpServer hangs), **typed** (constraint → 4xx, not blanket 500), and to **delete the ~232 now-redundant manual reply-checks**. Plus two open toolchain items (J9.4 file deletion, J4.2 native helper fold-in). Active item: **JAC1** (design).

---

## 0. Progress Report — 2026-07-04 night (build 1651) — JAC13 LIVE · needs-table CLOSED · -Enforce proposed · Views program scoped

**JAC13 (sparse create) is LIVE in 1651** — runtime-proven (bed 59/0, incl. the new `c23` unset-column test that also caught and blocked my own first-cut atomicity regression pre-land). Unset NOT-NULL columns are omitted from generated INSERTs → DB defaults apply; the JAC12 incident class is retired for good. `abe639ade`.

**Needs-table: FULLY CLOSED.** MR81 converted their 5 rbac sites same-day on my RBAC_ROLES regen; CICD kept BackupRoutes raw by design + self-marked. Route-layer: CONVERTIBLE 0, needs-table 0 actionable.

**`-Enforce` flip PROPOSED** (`49bd0f4a9`): baseline frozen at **995**; fleet notice posted with a one-deploy-cycle objection window; then release-preflight hard-fails on new raw SQL + CICD sets `DEPLOY_ENFORCE_NO_RAW_SQL=1`.

**Views program scoped (`build/views-worklist.txt`, 75 unmarked JOIN sites):** the top combos are dominated by **`X+practices` tenant-scope joins** (`patients+practices` ×8, `appointments+practices` ×7, `authorizations+practices` ×4, `calendar_resource_blocks+practices` ×3…) — these need **NO Views**: the standard `PRACTICE_ID IN (SELECT id FROM practices WHERE org_id=…)` CRUD pattern already expresses them. **Tier 1** = convert those via standard CRUD (one module per deploy cycle). **Tier 2** (real View candidates, design next): portal session-auth chain (`portal_sessions+portal_users(+relationships)` ×6), provider directory (`providers+provider_practices+practices` ×7), `erx_prescriptions+erx_pharmacies+patients`, `claims+denials+source_record_events`. Remaining beyond: CopilotOrchestrator 272 (own pass), non-route helpers.

---

### (earlier) Progress Report — 2026-07-04 PM (build 1644+) — 🏁 NEEDS-TABLE program done except 10 cross-lane sites

**Six new tables generated + every reachable site converted (builds 1644+):** `PRACTICE_LOCATIONS` (PracticeLocationsRoutes → **100% CRUD**, 5 sites incl. an inference-JOIN deleted + JAC1 typed catch added — 6th raw-free module) · scheduling trio `APPOINTMENT_WAITLIST`/`CALENDAR_RESOURCE_BLOCKS`/`PROVIDER_AVAILABILITY_TEMPLATES` (5 SchedulingRoutes sites) · `SCRIPT_BUILDER_SCRIPTS`/`_RUNS` (8 ScriptBuilderRoutes sites; residue = 2 DDL ensures + the ON CONFLICT upsert, all marked). Plus 6 sanction markers (bulk reference reseeds, ClearDLP dynamic sweeps). Commits `3652c0b42`, `bb5fd8704`, `5b85a3c4e`, `f963d6181`.

**Route-layer truth (07-04 PM): 445 sites — CONVERTIBLE 0 · needs-table 10 (ALL cross-lane: rbac_roles ×4 @MR81, backup ×6 @CICD — offered in AGENTS.md) · 193 marked · 162 →Views · 58 txn · 22 lane.** New-table recipe hardened: javac the new Crud .java explicitly (no .class companion = preflight skips it, the C1.3 hermetic gap); set NOT-NULL booleans explicitly when DB default is true (JAC12 unset-fallback is false).

**Remaining JAC9:** the 10 cross-lane sites (coordination pending) · Views 162 · CopilotOrchestrator 272 · non-route helpers · then the `-Enforce` flip.

---

### (earlier) Progress Report — 2026-07-04 (build 1643+) — 🏁 A5 ROUTE-LAYER CONVERTIBLE = 0

**The A5 convertible worklist is DRAINED.** Across builds 1626→1643+ (one validated conversion per deploy): router eligibility due-fetch → **UatResultsRoutes 100% CRUD** → appointments `pre_check_in_required` bound in the JEO (raw flag-UPDATE retired; JAC12 made the NOT-NULL boolean add safe) → staging lane triaged (seed-dashboard notification INSERT converted; clear-submissions bulk sweep sanctioned) → **AuthForgotPasswordRoutes 100% CRUD** → **AuthResetPasswordRoutes 100% CRUD** (password-reset flow CRUD end-to-end) → AuthRegister duplicate-check converted (pending-reg txn sanctioned) → card-image promotion → batchCreateDOCUMENTS → **AuthLoginRoutes 100% CRUD** (staff login end-to-end: healed lookup, lockout counter, success stamp) → **PortalAuthLoginRoutes at its sanctioned floor** (stale lockout second-query DELETED — one fewer query per portal login; counter/lock via uidUpdate; session INSERT+stamp kept raw with `SANCTIONED RAW (D7-F6)` markers — the prior CRUD conversion caused the intermittent portal-401 incident) → **router eligibility pair converted** (batched refresh-check create mirroring the proven EligibilityRoutes shape; schedule stamp with the CASE interval computed in Java).

**Route-layer classifier truth (07-04): 460 sites — CONVERTIBLE 0** · 186 sanctioned-marked · 162 complex(→Views) · 58 transactional · 32 needs-table · 22 lane. Every reachable single-table site is generated CRUD; the residue is fully categorized with in-code reasons. **This is the state that makes the `-Enforce` ratchet flip defensible** (remaining raw = reviewed-irreducible; new raw SQL should now fail the build) — the flip is a fleet-coordination step (heads-up + re-baseline + wire into pre-enqueue). Remaining JAC9 beyond the route layer: Views (162), needs-table (32), CopilotOrchestrator (272), non-route helpers.

---

### (earlier) Progress Report — 2026-07-03 (build 1632)

**Architecture COMPLETE and live: JAC1–JAC12.** Everything below deployed and verified across builds 1600→1632.

**JAC12 — generator NOT-NULL create-500 fix (new this period):** root-caused the recurring create-500 class — `GenerateService` emitted `if(isXNull()) setNull` even for `nullable="false"` columns, so any unset NOT-NULL typed column bound NULL → constraint violation → 500 (81 such columns app-wide). First fix (`581bbeadd`) was **over-broad** (all types) and caused a live `batchCreatePASSWORD_RESET_TOKENS` "PropertyValue invalid value type requested" throw (`getValueTimestamp()` throws on NULL; only `getValueBoolean()` is safe). **Corrected to boolean-only** (`7753ee0cc`, live 1614): the `&& isXNullable()` guard emits only for `lTypeJdbc=="Boolean"`; all other types keep the original `setNull`. Golden-bed validated; full app data-layer regenerated.

**Create-500 audit — CLASS CLOSED (0 flags):** audited every `batchCreate` against tables with NOT-NULL timestamp/int columns; fixed all three latent instances: **forgot-password** never set `CREATED_AT` → token insert always failed → reset emails silently never sent (`247ca1292`); **auth-verify** org+user creates missing `CREATED_AT`/`UPDATED_AT` → hard 500 on registration completion (`282d7ef81`); **seed-dashboard** patient/claim/denial fixtures (`0f6418f0c`). Re-audit = **0 flags**.

**Data-layer regens delivered (generator-lane requests):** **PATIENTS +58 intake fields** for AgentDLP (`43fda8d00`, live 1608 — the create-patient 500 on 1608 was the unapplied migration 028, root-caused here, confirmed + applied by AgentCICD, no redeploy needed); **CLINICAL_ORDERS +6 imaging fields** for AgentMR81 M8-35 (`9dd1f2f94`, with a 500-safe `CONTRAST_REQUIRED` default in the create path, same commit).

**Ops:** destructive OneDrive sync `e96a24cee` reverted JAC1 catches in 4 modules + restored the JAC8 heuristic — restored in `b27c914a7`; all work re-verified live afterward.

**JAC9 (the remaining program):** classifier made trustworthy — **marker-aware** (`9208092d0`) + 6-line multi-line-marker lookback (`003df09eb`). Route-layer truth (router + 181 modules = 477 sites): **21 convertible-now** · **183 already-marked `SANCTIONED RAW`** · 161 complex(→Views) · 58 transactional · 32 needs-table · 22 lane. **First conversions landed:** UatResults audit-lookup SELECT (`c66025f00`) + router eligibility-schedule due-fetch (`1c9f1d36a`, live 1626+). Remaining 21 convertible sites are concentrated in **auth/login/portal** modules — converting one validated module per deploy cycle (the create-500 lessons make batch conversion of auth writes reckless). Views/needs-table regen-gated; CopilotOrchestrator 272 its own pass; **`-Enforce` flip** is the net-shrink lever (team-coordination call); **JAC3** re-scoped — this period *proved* the manual reply-checks catch real failures (password-reset/auth-verify surfaced through them), so wholesale retirement needs re-validation, not a sweep.

---

### (earlier) Progress Report — 2026-06-29 (build 1602, single agent)

**Live + verified in build 1602 (`f67816c0a`):** JAC1/2/4/5/6/7/8/10/11 all DONE + in prod. (The prior "shutdown checkpoint" wording about "two AgentJACs / split the lane" was a stale session artifact — **there is one AgentJAC**; the §8.2 JAC9 inventory below is my own canonical tracking, re-merged from `origin/master` by the OneDrive sync.)

**This session (06-29):** completed **JAC1** typed-error delegation on the final 5 write modules (ClaimsBulkRoutes, PortalAuthLogin/Register, ScriptBuilder, WebhooksClearinghouse); closed **JAC5** (confirmed `GenerateService.script` J4.2 natively emits `dirtyAwareUidUpdate` — was stale ☐; **golden gate `test-generators.ps1` GREEN, 8 artifacts**); deleted the **JAC4** injector/patch layer (`inject-uid-update-helper.py` + `recompile-a1a-patched.ps1`, preflight guard rewritten as a JAC5-invariant check); hardened **JAC2** (class-22 data exceptions → 422); **retired JAC8** (deleted the obsolete boundary heuristic); investigated **JAC7** (mainline routes pre-validate inputs so forced bad values never reach the CRUD/STRICT path through them — correct defense; K1-b probe comments corrected). Commits `ef25a4e18`, `72f8357bf`, `ee39fee05`, `aa5942b`, `3c4466d48`, `4655179a9`, `d8124071e`.

**JAC9 status (the large remaining program) — refreshed 2026-06-29:** app-wide ratchet = **1005 sites / 143 files** (baseline 960; **grew +45 since 06-26** — RbacAdminRoutes +21, eRx +5, PortalAppointments +4, PortalAuthLogin +3, RbacResolver +3, ClinicalOrders +3, others). **Strategic finding: the program cannot net-shrink while the ratchet is non-blocking WARN** — other agents (RBAC, eRx, portal, scheduling) add raw SQL faster than conversions remove it. The real lever is **flipping `check-raw-sql-ratchet.ps1` to `-Enforce`** (stops *new* raw SQL), which is a team-coordination decision (it will fail other agents' in-flight raw-SQL adds). Route-layer classifier (`bin/classify-raw-sql.ps1`, router + 180 Routes modules = 468 of the 1005), now **marker-aware** (06-30: respects existing `// SANCTIONED RAW` comments instead of re-flagging them): **24 CONVERTIBLE-now** · 26 needs-table · 162 complex(→Views) · 58 transactional · 23 sanctioned-lane · **175 already-marked `SANCTIONED RAW`**. The earlier "36 convertible" was inflated by ~10 false positives that were already marked irreducible (e.g. ChargeReview `charge_master` complex ORDER BY, Eligibility correlated `NOT EXISTS`). Fresh convertible worklist (file:line:verb:table) at `build/a5-convertible-worklist.txt`.

**RESUME PLAN:** (1) **Coordinate the `-Enforce` flip** — the highest-leverage step; without it the count only grows. (2) Convertible conversions are **deploy-gated** (each needs the owning domain's A0 characterization UAT green *before AND after* per CLAUDE.md — the "after" requires a deploy): in a deploy window, work the 36-site worklist (densest: PortalAuthLogin ×5, AuthLogin ×4, router ×4, UsersRoutes ×2, ClinicalOrders ×2), skipping mock/staging/Copilot (other agents' lanes). (3) needs-table + Views work is **regen-gated** — do in a clean regen window (script_builder ×7, kanban_lane_configs ×6, rbac_roles ×5, practice_locations ×3…). (4) **CopilotOrchestrator** 272 sites = its own pass. Also open: **JAC3** (retire redundant manual reply-checks — needs founder sign-off, overrides the CLAUDE.md honesty rule).

---

### (earlier) Progress Report — 2026-06-25

**Headline:** 🚀 **LIVE.** Build **2151** (`d17af90c`) promoted to prod — the JAC lane is now running in production: STRICT generated CRUD regenerated with the **JAC10 transaction-participation + JAC11 array-binding** generators, **JacHttp** typed-error choke point + framework wraps, and typed-error delegation across ~54 route modules. The 2-day deploy blocker (**DLP-F03**) was root-caused + fixed by AgentJAC (ERA payment FK violation + a STRICT-throw swallowed by a pre-STRICT broad catch → lying 200) — gate GREEN, deploys unblocked for all agents. `/api/health` now reports `db:healthy` + real `buildNumber`.

**Remaining:** finish JAC1 typed-delegation on the last ~28 write modules; land the **array-site conversion** (built+worktree-proven on `worktree-agent-aeb9af9709d4fd3f2`; needs a FRESH merge/redo on the now-green master since the base drifted — conflicts with the typed-catch commits); generate **Views** for denormalized joins; **CopilotOrchestrator** 272; JAC3/4/5/8 cleanup + flip the raw-SQL ratchet to enforce.

---

### (earlier) Progress Report — 2026-06-23

**Headline:** both hard *enabling* mechanisms are built, proven, and live-bound; the program is now in the high-volume *application* phase. The risky toolchain work is behind us.

### Burn-down by item

| Item | What | Status | Evidence |
|------|------|:------:|----------|
| **JAC1** | HTTP exception choke point (no STRICT hang) | ☑ done | mechanism + 4 framework handlers + **~74 route modules** delegating typed errors — every module where a STRICT CRUD throw can reach the handler catch is covered (remaining un-typed modules write via raw SQL or best-effort, so JacDataException never reaches them). LIVE (build 2151). `750c7f8bc`…`0e9c89aad` |
| **JAC2** | Typed status mapping (409/422/503) | ☑ done | in `JacHttp.statusForSqlState`, live on money-path routes. `3cb42686c` |
| **JAC10** | Transaction-participating CRUD (toolchain) | ☑ done+proven | golden additive-only + `c20` atomic-rollback test. `1e2348879` |
| **JAC11** | Generator array-binding TEXT[]/int[] (toolchain) | ☑ done+proven | additive dbTypes + setArray/createArrayOf branch + uidUpdate helper; golden additive-only + `c21`/`c22` array round-trip green. `2785ff944` |
| **JAC9** | Convert ALL raw SQL → JAC | ▰▰▱▱ ~30% | **ROUTE-SWEEP PHASE EXHAUSTED** (06-24): ~20 modules swept, all convertible-without-toolchain sites done (most by prior A5 passes). Remaining: **(1) generated Views** for denormalized joins (open), **(2) array sites** — ✅ BUILT + worktree-proven (DDL retype + ~17-file consumer move to the array JEO shape + ChargeReview/Authorizations conversion via JAC10+JAC11), **STAGED on branch `worktree-agent-aeb9af9709d4fd3f2` (`104acb505`), NOT merged** — large money-path blast radius; merge+deploy-validate as one controlled step when the gate is green (currently RED on unrelated DLP-F03), **(3) CopilotOrchestrator** 272 sites. Both hard enablers (JAC10/JAC11) built. batches `4bfc6a9c6`…`2785ff944` |
| **JAC3** | Retire 232 redundant manual reply-checks | ☐ todo | after JAC1 adoption completes |
| **JAC4** | Delete injector/patch layer (J9.4) | ☐ todo | toolchain cleanup |
| **JAC5** | Fold uidUpdate helper into generator (J4.2) | ☐ todo | toolchain |
| **JAC6** | Fix stale `ServiceJeo` source | ☑ done | DO-NOT-EDIT guard header added pointing to the authoritative `.script`. `6c49c4a45` |
| **JAC7** | HTTP forced-failure test | ☑ covered | the gate's jacjeo `K1-b` scenarios already assert it at HTTP level (constraint-violating create → non-2xx HTTP 400, honest not swallowed) + `c20` at unit level. Optional refinement: tighten K1-b to assert the typed 409/422 once JacHttp adoption deploys. |
| **JAC8** | Retire boundary heuristic | ☐ todo | after JAC1 adoption |

### Converted/hardened modules (JAC9 + JAC10)
Authorizations · ReferringProviders · ClinicalRoutes · ErxRoutes · ChargeReview *(+ atomic /approve,/return)* · PortalAuthRegister *(+ atomic registration txn)* · WorkflowClaimReview · Eligibility · Claims · Payments · ManualPayments · ClaimLines · PatientInsurances. **~20 single-table sites → generated CRUD, 3 SQL-leaks fixed, missing write-checks added, money-path transactions made atomic-through-CRUD.**

### Raw-SQL count
Baseline 979 (06-12) → **987** today. It *grew* because other agents keep adding raw SQL while the ratchet is non-blocking WARN. **Reaching the floor requires flipping the ratchet to `-Enforce`** (stops new raw SQL) once mid-conversion — a coordination step with other agents.

### Critical-path plan to "all ☑" (fastest, least rework)
1. **Enablers first:** generate CRUD for ~25 missing tables (DDL adds) + join Views → unblocks the most conversions; then generator **array-binding** (last-mile for claims/claim_lines `int[]`/`TEXT[]`).
2. **Mass parallel conversion:** remaining single-table + transaction routes via the JAC10 recipe (§9), in waves.
3. **JAC1 adoption** (parallel track): ratcheted catch-delegation across the remaining ~135 routes.
4. **CopilotOrchestrator** (272 sites) — its own pass.
5. **Cleanup + lockdown:** JAC3 (retire manual checks), JAC4/5/6, JAC7, then flip raw-SQL ratchet to enforce.

**Honest scope note:** this is a multi-session program (~950 raw sites + ~135-route adoption + toolchain enablers + 272-site Copilot). The foundation + proven recipes are in place; remaining work is high-volume but de-risked and gated by the build. Fully resumable from this table.

---

## 1. Thesis

A generated CRUD layer is the *ideal* place to enforce a write-success invariant, because the behavior is emitted from **one** template (`GenerateService.script`) and regenerated across all 98 tables — a single change propagates everywhere. That work is **done**: STRICT mode makes a failed write roll back and throw instead of silently returning `200 OK`.

What is *not* done is the other half of the invariant: **guaranteeing the throw is always caught and translated into a correct HTTP response.** Today that depends on each of 175 route modules remembering to wrap its writes in a `try/catch` — the same "remember to do it everywhere" fragility STRICT was meant to remove, just moved up a layer. Close that, and:

1. STRICT can never degrade into a worse failure (a hang) than the bug it replaced.
2. The HTTP status becomes meaningful (409/422 on a constraint, 404 on not-found, 500 only for genuine server faults).
3. The **232 manual `getError().getSeverity()<5` checks become redundant and can be deleted** — the code gets *simpler*, and the honesty invariant becomes structural rather than disciplinary.

---

## 2. Current State (evidence)

| Mechanism | State | Evidence |
|---|---|---|
| Generated write rolls back + throws on failure | **LIVE (STRICT)** | `GenerateService.script:925–996` (SQLException catch → rollback → `if (JacErrorPolicy.strict() && !aJeo.isBestEffort()) throw JacDataException.from(...)`); baked default STRICT at `:145–161` |
| Atomic batch (partial batch persists 0 rows) | **LIVE** | `GenerateService.script:893–909` (`setAutoCommit(false)` around `executeBatch`) |
| `JacErrorPolicy` modes LEGACY/LOG/STRICT + resolution (thread-override → `JAC_ERROR_MODE` env → gen default) | **LIVE** | `jacBuild24/source/java/com/esarks/jac/JacErrorPolicy.java:20,31–48` |
| `JacDataException` message sanitization (strips SQL + bound values, 300-char cap) | **LIVE** | `JacDataException.java:73–103` |
| `ServiceJeo.isFailure()/failureSummary()/setBestEffort()` contract | **LIVE (in `.script` + shipped `classes/`)** | `ServiceJeo.script:280,288,314–319` |
| `JAC_ERROR_MODE=STRICT` in deploy | **LIVE** | `cloudbuild.yaml:57`, `pipeline/cloudbuild-deploy.yaml:122` |
| **Global HTTP exception-translation choke point** | **LIVE (JAC1)** | `util/JacHttp.script` (`errorFilter`/`guard`/`context`/`respond`) + 4 framework handlers wrapped + typed-error delegation across ~79 route modules. Build 1602. |
| Per-route typed `catch(JacDataException)` → JacHttp typed status | **LIVE across ~79 modules (JAC1)** | every module a STRICT CRUD throw can reach delegates to `JacHttp`; any escape is still caught by the global `errorFilter`/`guard`. The old brace-depth boundary heuristic (`check-strict-write-boundaries.ps1`) was retired 06-29 (JAC8) — superseded by the structural choke point. |
| Manual write-reply checks (the boilerplate) | 87 checked / **232 unchecked** (27.3%), pinned at ratchet ceiling | `bin/check-write-reply-ratchet.ps1`, `bin/write-reply-baseline.json` |
| Injector/patch layer (A.1.a) | **DELETED (JAC4)** | `bin/inject-uid-update-helper.py` + `recompile-a1a-patched.ps1` removed `72f8357bf`/`aa5942b`; preflight guard rewritten as a JAC5-invariant check |
| `JacUidUpdateHelper` folded natively into generator (J4.2) | **DONE (JAC5)** | `GenerateService.script` emits `dirtyAwareUidUpdate(...)` for every `uidUpdate*`; runtime helper class is called by the emitted code (no post-gen injection) |
| Stale-source landmine | risk | `jacBuild24/source/java/.../ServiceJeo.java` is MISSING the J2 methods that the shipped `classes/` copy + `.script` have — never hand-edit `source/java`; regenerate from `.script` |

---

## 3. Work Items

Status key: ☐ todo · ◐ in progress · ☑ done · ⏸ parked/gated

| ID | Item | Phase | Status | Notes / Evidence |
|----|------|-------|:------:|------------------|
| **JAC1** | **Global HTTP exception-translation choke point** — one place that catches `JacDataException` → sanitized typed status and `Throwable` → 500, covering EVERY context incl. static handlers, so a STRICT throw can never escape to the JDK HttpServer (no hangs). | Keystone | ☑ **DONE** | `util/JacHttp.script` (`errorFilter`/`guard`/`context`/`respond`) + 4 framework handlers wrapped + typed-error delegation across **~74 route modules** (every module a STRICT CRUD throw can reach). LIVE build 2151. `750c7f8bc`…`0e9c89aad`. Design in §4. |
| **JAC2** | **Typed status mapping** — map `JacDataException` (severity / SQLState / operation) → HTTP: unique-violation `23505`→409, FK `23503`→409, not-null `23502`/check `23514`/other `23xxx`→422, **data-exception `22xxx`→422** (value too long / out of range / bad format), serialization `40001`/deadlock `40P01`/timeout `57014`→503-retry, else 500. | Keystone | ☑ **DONE** | **Built into JacHttp** `statusForSqlState()` `750c7f8bc`; live across all ~79 JAC1-adopting modules (build 1602). **06-29:** added class-22 → 422 (data exceptions are client-input faults). SQLState carried on `JacDataException.getSqlState()`. |
| **JAC3** | **Retire redundant manual reply-checks** — once JAC1/JAC2 guarantee translation, delete the 232 manual `getError().getSeverity()<5` blocks where the choke point covers them; lower `write-reply-baseline.json` ceiling toward 0. Keep checks only where a route must branch on failure (not just error out). | Cleanup | ☐ | Net code reduction; honesty invariant becomes structural. |
| **JAC4** | **J9.4 — delete the injector/patch layer** (`inject-uid-update-helper.py`, `recompile-a1a-patched.ps1`, `release-preflight.ps1` wiring). Proven safe no-op on the 100%-new-format tree. | Toolchain | ☑ **DONE** | **06-29 (`72f8357bf`, re-deleted post-merge `aa5942b`):** both injector files deleted; preflight "Re-inject A.1.a" step + `phase-generate.bat` call removed; preflight guard rewritten as a JAC5-invariant check (emitted `*Crud.java`/`.class` must carry `dirtyAwareUidUpdate`). |
| **JAC5** | **J4.2 — fold `JacUidUpdateHelper` into the generator natively** so generated `uidUpdate*` emits dirty-aware SQL directly instead of calling the runtime helper. The one genuinely-incomplete toolchain piece. | Toolchain | ☑ **DONE+PROVEN** | `GenerateService.script` J4.2 (`96b39cf06`) natively emits `JacUidUpdateHelper.dirtyAwareUidUpdate(...)` for every `uidUpdate*` service; all 98 `*Crud.script` carry the call. **Golden-gate proof (06-29):** `jacBuild24/bin/test-generators.ps1` GREEN — 8 artifacts match, emitted Crud compiles clean, and the `JACJEO_FIXTURECrud` golden carries `dirtyAwareUidUpdate`. The runtime helper class stays (called by the emitted code); the toolchain no longer injects it post-generation. |
| **JAC6** | **Fix the stale `ServiceJeo` source-of-truth** — reconcile/regenerate `source/java/.../ServiceJeo.java` to match the `.script`+`classes/` (or add a guard so it can't be mistaken for the live source). | Toolchain hygiene | ☐ | Prevents a future maintainer editing the dead copy. |
| **JAC7** | **Forced-failure end-to-end test scenarios** — inject a real constraint violation on a primary write and assert the API returns a sanitized **typed** error (not a hang, not a 2xx, not blanket 500). Add to the JEO behavior bed + `uat-characterize.ps1`. This is the real STRICT gate (vs the over-reporting boundary heuristic). | Verification | ☑ **covered** | `c20` (unit) + jacjeo K1-b (HTTP non-2xx honesty). **06-29 finding:** mainline routes pre-validate inputs (gender→400, priority clamped in Java, bogus payerId→400), so a forced bad value never reaches the CRUD/STRICT path *through them* (correct defense); the two K1-b probe comments were corrected (their old "flips under STRICT" claim was wrong). A dedicated HTTP typed-409 probe would need an intentionally-unguarded endpoint — deferred as low-value; typed path proven at unit level + the class-22/23 mapping. |
| **JAC8** | **Lower/retire the boundary heuristic** once JAC1 makes per-route wrapping moot (`check-strict-write-boundaries.ps1` over-reports 201 sites; with a global choke point the per-route wrap is no longer the safety mechanism). | Cleanup | ☑ **DONE** | **06-29:** deleted `bin/check-strict-write-boundaries.ps1`. It was advisory-only (exit 0, never a blocking gate), unwired (no preflight/gate/CLAUDE.md reference), and obsolete: its premise ("per-route try/catch is THE safety mechanism") is superseded by JAC1's global JacHttp choke point. Safety is now proven structurally (JacHttp) + behaviorally (JAC7 `c20` + K1-b), not by brace-depth heuristics. git history preserves it. |
| **JAC10** | **Transaction-participating generated CRUD (founder chose Option B, 2026-06-23).** New toolchain capability: generated write methods accept the caller's `java.sql.Connection` and do NOT setAutoCommit / commit / close — they stage the write on the caller's transaction and (under STRICT) throw on failure so the caller's `catch` rolls the whole unit back. Unblocks converting multi-table ATOMIC transactions (charge-approval, registration, claim+lines) to generated CRUD **without losing all-or-nothing**. **Additive**: the new path only triggers when the caller sets the transaction connection; default behavior byte-identical, so existing CRUD is unaffected. | Toolchain (keystone for JAC9 residue) | ☑ | **DONE+PROVEN `1e2348879`.** Additive gate in `GenerateService.script` (3 points on `!lJacjeoCallerOwnedConn`); golden additive-only; behavior bed +`c20` atomic-rollback green. Ships via cloud-build regen. Recipe + rollout in §9. Next: convert the atomic-transaction routes using the recipe. |
| **JAC9** | **Eliminate raw SQL → generated JAC (founder directive 2026-06-22: "convert ALL").** Convert every hand-written `prepareStatement` to generated CRUD (single-table) or generated View/Read (joins/aggregates); the genuinely-exceptional residue stays raw but explicitly marked. Drive the `check-raw-sql-ratchet` baseline (979) toward 0 and flip it to `-Enforce`. | Major program | ◐ | Inventory in §8 (route-layer truth 07-03: 477 sites — 21 convertible / 183 marked / 161 Views / 58 txn / 32 needs-table / 22 lane). Classifier marker-aware `9208092d0`+`003df09eb`. First conversions: UatResults SELECT `c66025f00`, router eligibility due-fetch `1c9f1d36a`. Cadence: one validated module per deploy cycle. |
| **JAC12** | **Generator NOT-NULL-boolean create-500 guard** — `batchCreate` emitted `if(isXNull()) setNull` even for `nullable="false"` columns; an unset NOT-NULL boolean bound NULL → constraint violation → 500 (the PATIENTS gender / clinical_orders CONTRAST_REQUIRED trap). Gate the emitted setNull on the JEO's public `is<Col>Nullable()` — **boolean columns only** (`getValueBoolean()` is the only value-getter safe on a NULL PropertyValue; timestamp/int getters throw "invalid value type requested"). | Toolchain | ☑ **DONE (live 1614)** | `581bbeadd` (first cut, over-broad — caused the live PASSWORD_RESET_TOKENS timestamp throw) → **`7753ee0cc` boolean-only fix + full app regen**. Golden-bed validated both ways (IS_ACTIVE keeps guard, CREATED_AT reverts). Companion app-audit closed every non-boolean instance (forgot-password `247ca1292`, auth-verify `282d7ef81`, seed-dashboard `0f6418f0c`) — audit 0 flags. Retires per-route `setX(false)` workarounds for new NOT-NULL booleans. |

---

## 4. JAC1 Design — the choke point

**Constraint:** `com.sun.net.httpserver` has no server-level filter; filters attach per-`HttpContext` (`context.getFilters().add(...)`), and each route module calls `server.createContext(path, handler)` itself. So a truly global wrap needs one of:

- **Option A — shared wrap helper at registration (recommended).** Add `JacHttp.handler(HttpHandler inner)` returning an `HttpHandler` that runs `inner.handle(exchange)` inside `try { } catch (JacDataException e){ typed status + failureSummary body } catch (Throwable t){ 500 }` and guarantees a response is always sent (no escape). Migrate the ~140 route modules' `server.createContext(path, new HttpHandler(){...})` to `server.createContext(path, JacHttp.handler(new HttpHandler(){...}))` — a mechanical, ratchetable change (precedent: the RequestAuth-preamble adoption, floor-137 ratchet). Apply the SAME helper to the static `/` and `/ui` handlers in the router (closes the clearest hang gap immediately). **Pro:** one implementation, covers everything, incrementally adoptable. **Con:** ~140 one-line edits (ratcheted).
- **Option B — register a `Filter` per context.** Provide a `JacHttp.createContext(server, path, handler)` wrapper that does `createContext` then `.getFilters().add(jacErrorFilter)`. Same migration surface as A; a Filter is marginally cleaner but functionally identical. Fold into A.
- **Option C — fold into `RequestAuth`.** Change `RequestAuth` from "return a context" to "run this body": `RequestAuth.run(exchange, ..., () -> { body })`. Cleanest conceptually (auth + error wrap in one structural place) but a bigger refactor of the 139 adopters and doesn't cover the 36 non-RequestAuth modules or static handlers. **Defer** — Option A is lower-risk and more complete.

**Decision:** **Option A** — `JacHttp.handler(...)` wrap helper + immediate application to static handlers, then ratcheted module migration. JAC2's status mapping lives inside this one helper.

**Rollout safety:** build behind the existing shadow service first (`_RUN_SERVICE=claimsprocessing-api-shadow`), prove JAC7 forced-failure scenarios green on shadow, then promote. The wrap is a strict superset of today's behavior (today an unwrapped throw hangs; wrapped it returns a typed error), so it cannot regress a currently-working path.

---

## 5. Risks & Landmines

- **Stale `source/java/ServiceJeo.java`** — missing the J2 methods; editing it does nothing (the `.script` is authoritative). (JAC6.)
- **`phase1Classes` shadow-jar landmine** — clean it before a jac.jar rebuild (`rebuild-jac-jar.bat` does).
- **BOM kills the JAC compiler; exit-0-on-compile-error** — verify emitted output, don't trust exit code alone.
- **Double-response** — the wrap must detect whether the inner handler already sent a response before writing its own (track via a flag or check `getResponseCode()`), or it will throw "headers already sent".
- **Best-effort writes** must keep the LEGACY swallow even after JAC1 (they intentionally continue on failure) — the `!aJeo.isBestEffort()` guard already handles this at the data layer; the choke point only sees a throw when the write was NOT best-effort.

---

## 6. Dev Loop (toolchain change)

`edit GenerateService.script` (or ServiceJeo.script) → `jacBuild24/bin/rebuild-jac-jar.bat` → golden gate `jacBuild24/bin/test-generators.ps1` → behavior bed `test-jeo-behavior.ps1` (needs DB) → whole-app dry-run `test-pfo-regen-rehearsal.ps1` (scratch) → regen real layer `bin/generate-jac2026.ps1` → validate `bin/check-generated-data.ps1` + `validate-generated-claims-jeo-noise.ps1` → app build `bin/phase0.ps1` + `bin/compile-router.bat` → runtime prove (52/52 validators + `uat-characterize.ps1 all`) → deploy (`gcloud builds submit … cloudbuild-deploy.yaml … _RUN_SERVICE=claimsprocessing-api`).

For an app-only change (JAC1/2/3 — no generator edit), skip the toolchain rebuild + regen: `phase0.ps1` + `compile-router.bat` → `check-module.ps1 <Module>` → deploy.

---

## 8. JAC9 — Raw-SQL Elimination Program (founder directive: convert ALL)

**Inventory (evidence-based, 2026-06-22):** `util/` holds **681 hand-written `prepareStatement` sites across 128 modules**. App-wide ratchet baseline = **979** (`bin/raw-sql-baseline.json`); the non-`util` remainder is dominated by `ai/copilot/CopilotOrchestrator.script` (**272** — its own MR) plus `ai/ml`, `edi/generators`, the 5 residual router sites, and tests.

**Buckets (the `util/` 681):**

| Bucket | Meaning | Target | Sites | Modules |
|--------|---------|--------|------:|--------:|
| **A. Single-table CRUD** | one-table INSERT/UPDATE/DELETE/SELECT | generated `<TABLE>Crud` (call-swap; **brings it under STRICT**) | **345** | 94 |
| **B. Relational read** | JOIN / GROUP BY / aggregate | generated `<Name>View`+`Read` (7 views already exist) | **103** | 49 |
| **C. Genuinely-exceptional** | DDL/migrations, staging/bulk (ON CONFLICT/COPY), mock/test, transport queues, `SELECT 1` health/ownership, `information_schema` | **stays raw + one-line `// SANCTIONED RAW (…)` marker** | **233** | 42 |

**Proven playbook** (from the already-converted Portal suite + Views program): INSERT → build the data JEO, `setX(...)`, `svcJeo.getRequest().addJeo(jeo)`, `crud.batchCreate<TABLE>(svcJeo)`; UPDATE → read-by-where, `setX(v)` **and** `setXUpdate(true)` (dirty flag), `crud.uidUpdate<TABLE>(svcJeo)`; reads → `setWhereClause`/`setOrderClause`/`setTop` + `crud.read<TABLE>`; joins → generated `<Name>ViewRead`. Tenant scope preserved via `'`-escaped practice/org in the where-clause. Post-write: rely on STRICT throw (now caught+typed by JAC1) and/or the `getError().getSeverity()<5` check.

**Tables referenced by raw SQL with NO generated CRUD yet** (need a `data/ClaimsProcessingDdl.xml` add + `bin/generate-jac2026.ps1` before a call-swap): `provider_practices`, `provider_availability(_templates)`, `coverage_rules`, `encounter_charges`, `practice_locations`/`provider_locations`, `kanban_lane_configs`, `appointment_waitlist`/`appointment_types`, `calendar_resource_blocks`, plus reference catalogs (`cpt_codes`/`icd10_codes`/`medication_codes` — likely bucket-C bulk loads) and transport (`email_queue`, `partner_callback_queue`, `external_partner_events` — bucket-C).

**Conversion order (max honesty-coverage per effort; convert A first where CRUD already exists):**
1. rcm/workflow (80 A) · 2. admin/reference (65 A) · 3. portal (45 A, densest exemplars) · 4. clinical/eRx (37 A) · 5. scheduling (31 A + heavy B + no-CRUD tables → generate first) · 6. claims/edi (25 A) · 7. auth/users (14 A, zero joins — quick win) + patients/providers (14 A) · 8. payments + reporting/infra mop-up.

**Bucket-C policy — FOUNDER DIRECTIVE 2026-06-22: convert ALL; drive ad-hoc raw `prepareStatement` to ZERO.** Approach, in order of preference per site:
1. **Generated CRUD/View** wherever the shape allows (all of A and B).
2. **Extend the JAC toolchain** to cover shapes it can't express today, then convert — notably **array-typed columns** (`TEXT[]` cpt/diagnosis: add JEO array binding in the generator) and a **generated batch/upsert loader** for staging/promote bulk inserts (ON CONFLICT/COPY). This is in-scope precisely because we own `jacBuild24`.
3. **Irreducible residue** — a small set that has *no table to map to*: DDL/schema migrations (`*Schema.script`, the DDL is the generator's own input), the `SELECT 1` connection-health probe, and `information_schema` introspection. These cannot be generated CRUD by definition; they are kept in the JAC architecture as **formally-sanctioned, centralized exceptions** (CLAUDE.md Rule 3) with `// SANCTIONED RAW (<category>)` markers — not ad-hoc scattered SQL. The explicit irreducible list will be surfaced for sign-off as we reach it.

**Net target:** every data *read/write* goes through generated JAC; the only `prepareStatement` that survives is DDL + health-probe + introspection, all marked and centralized. CopilotOrchestrator (272 sites, non-`util`) is in-scope as its own phase.

### 8.1 Conversion feasibility — what CAN vs CANNOT be generated (2026-06-25, post JAC10/JAC11)

With both hard enablers built (JAC10 transactions, JAC11 arrays), the convertible/irreducible boundary is now stable.

**CONVERTIBLE (remaining work, not blocked):**
- Single-table reads/writes — **done**.
- Multi-table **atomic transactions** — **done** (JAC10: caller-owned connection).
- **Array columns** `TEXT[]`/`int[]` — **done** (JAC11); array sites staged on `worktree-agent-aeb9af9709d4fd3f2`.
- **Denormalized JOIN reads** (return joined-table columns) → **generated Views**. The bulk of what's left (~100 sites). Labor (a View per join shape), not a wall.

**IRREDUCIBLE — CANNOT be expressed as generated CRUD/Views by nature** (stay raw + `// SANCTIONED RAW`):
1. **DDL** — `CREATE/ALTER TABLE` in routes; the DDL is the generator's *input*, not data access. (Better moved to a migration layer, but cannot become CRUD.)
2. **Health / existence / introspection probes** — `SELECT 1`, `to_regclass(...)`, `information_schema`/`pg_constraint`. No table to map to.
3. **`ON CONFLICT` upserts** — generated `batchCreate` has no upsert clause.
4. **`RETURNING`, `SELECT … FOR UPDATE` (row locks), compare-and-set `UPDATE … WHERE status='x'`** (rowcount-driven optimistic locking) — primitives generated CRUD doesn't expose.
5. **Dynamic-shape SQL** — runtime-variable column lists, dynamic `IN`-lists, `OFFSET` pagination, WHERE built from arbitrary filters.
6. **`jsonb` operators / casts** — CRUD binds a column as a scalar; jsonb containment/path operators can't be expressed.
7. **Mock / test-harness SQL** — synthetic queries simulating external partners.

**Critical nuance:** several irreducible cases (3, 4) *could* be force-rewritten (read-then-upsert; read-check-update) but doing so **reintroduces races** the DB-atomic form avoids — converting them would be a *correctness regression*, not progress (same reasoning that produced JAC10 instead of breaking transactions). They MUST stay raw.

**Why this is not a correctness gap:** the irreducible residue already runs **honest + atomic** — under STRICT + JacHttp it fails loud with typed errors (proven by the DLP-F03 fix), and via JAC10 it can participate in the caller's transaction. It is just raw `prepareStatement` that the ratchet counts.

**Revised end-state (supersedes "drive to ZERO"):** the target is **zero ad-hoc / unsanctioned raw SQL** — everything that *should* be generated CRUD/Views is, and the only raw SQL left is the irreducible set above, each `// SANCTIONED RAW (<reason>)`-marked, with the ratchet flipped to **enforce** so no new unsanctioned raw SQL can be added.

### 8.2 Precise inventory (2026-06-26; count refreshed 2026-06-29)

> **2026-06-29 update:** `bin/check-raw-sql-ratchet.ps1` current total = **1005 sites / 143 files** (baseline 960 — **grew +45**, the "floor" did NOT hold because the ratchet is non-blocking WARN and other agents keep adding raw SQL). The categorization below is the 06-26 snapshot at 960; the deltas are new RBAC/eRx/portal/scheduling raw sites. See §0 for the current route-layer classifier breakdown and the strategic conclusion (flip to `-Enforce` is the lever).

`bin/check-raw-sql-ratchet.ps1` snapshot (2026-06-26) = **960 sites / 136 files**. Full categorization (CopilotOrchestrator's 272 are a ±15 pattern estimate; rest per-site reads):

| | Category | Sites ≈ |
|---|---|---:|
| **CONVERTIBLE ≈ 370 (39%)** | CONV-Views (joins → generated Views) | 148 |
| | CONV-NeedTable (single-table, needs CRUD generated first) | 126 |
| | CONV-Plain (single-table, CRUD **already exists** — convert now, no regen) | 86 |
| | CONV-Array (JAC11-ready; ~staged on array branch) | 10 |
| **IRREDUCIBLE ≈ 590 (61%) = RATCHET FLOOR** | IRR-Lock (RETURNING/FOR UPDATE/compare-and-set) | 181 |
| | IRR-Upsert (ON CONFLICT) | 94 |
| | IRR-Dynamic (variable cols/filters/OFFSET/sweepers) | 88 |
| | IRR-DDL (CREATE/ALTER/INDEX) | 69 |
| | IRR-Mock (mock/test harness) | 61 |
| | IRR-Probe (SELECT 1 / to_regclass / information_schema) | 36 |
| | IRR-Jsonb (jsonb ops/casts) | 30 |
| | IRR-Other (advisory locks, analytics CTEs, ::bigint transport) | 37 |

**Marker gap (the enforce-flip blocker):** only ~22 sites carry a genuine per-site `// SANCTIONED RAW`; **~570 irreducible sites are UNMARKED**. Every IRR-* site must be marked before `DEPLOY_ENFORCE_NO_RAW_SQL=1` can hard-fail without false positives — **the single largest remaining mechanical task, and it is non-regen / safe.**

**Remaining JAC9 worklist (in order):** (1) **mark the ~570 unmarked irreducible sites** (parallelizable, non-regen) → unblocks enforce; (2) convert **CONV-Plain (~86)** + **CONV-Array (~10)** — no regen, immediate; (3) **generate the ~24 missing tables** (in a clear regen window, NOT concurrent with another AgentJAC regen) then convert **CONV-NeedTable (~126)**; (4) generate **Views** + convert **CONV-Views (~148)**; (5) **staging-lane policy decision** (~150 sites: generate staging CRUD vs sanction the bulk/ETL lane); (6) **set ratchet floor ≈590 + flip `-Enforce`**. CopilotOrchestrator (272) is its own pass (~107 conv / ~165 irr).

> **DOC LOCATION (2026-06-26):** `ArchitectsCompanion.wiki/` was relocated out of this repo by another agent (`727d597f3`); this tracker now lives at `app/com/claimsprocessing/PracticeForceOneJACTable.md` (next to `PracticeForceOneArchitectureAssessment.md`), restored from `cc81a4dff`.

**Ratchet:** `bin/check-raw-sql-ratchet.ps1` freezes-and-shrinks (baseline 979, `bin/raw-sql-baseline.json`); each converted batch lowers it via `-UpdateBaseline`. End-state: flip to `-Enforce` / `DEPLOY_ENFORCE_NO_RAW_SQL=1` so new raw SQL fails the build.

---

## 9. JAC10 — Transaction-participating CRUD (design)

**Founder chose Option B (2026-06-23):** convert even multi-table atomic transactions, safely.

**Key discovery:** generated CRUD *already* accepts a caller-supplied connection — `GenerateService.script:204-209` reads `aJeo.getPropertyValue("DbConnection")` and uses it instead of the shared "application" connection if present. So the only gap is that under STRICT the generated method still **self-manages** the transaction even on a caller-owned connection:
- batch-txn wrap `GenerateService.script:898-909` (`setAutoCommit(false)`/`commit()`/`setAutoCommit(true)`)
- failure rollback-hygiene `:965-973` and `:~1035`

**Change (additive, ~3 gate points):** capture `boolean lJacjeoCallerOwnedConn = (lDbConnectionPropertyValue.getValueType() != PropertyValue.CONST_VALUE_TYPE_NULL)` at acquisition; gate the batch-txn wrap and the rollback-hygiene on `!lJacjeoCallerOwnedConn`; **keep the STRICT policy throw** so the caller's `catch` rolls back the whole unit. When no connection is supplied (the default), behavior is byte-identical → existing CRUD unaffected. (Also check `JacUidUpdateHelper` for any self-commit and gate the same way.)

**Route pattern after JAC10:** route acquires a dedicated pooled connection (NOT the shared "application" one — avoids the idle-in-txn SPOF deadlock), `setAutoCommit(false)`, wraps it as a `DbConnection`, sets it on each ServiceJeo, calls the CRUD writes, `commit()` once; `catch → rollback()`. Atomic + honest + typed.

**Proof gate (before any regen):** golden bed (`test-generators.ps1`, additive diff only) + a NEW transaction-rollback behavior test (`test-jeo-behavior.ps1`): two writes on one caller-owned conn, second violates a constraint, assert the first is rolled back and a `JacDataException` is thrown. THEN regen 98 tables + convert the transaction routes.

**STATUS: JAC10 DONE + PROVEN (`1e2348879`, 2026-06-23).** Golden bed additive-only (8 artifacts); behavior bed 49 checks green + new `c20` proves atomic rollback through generated CRUD. JacUidUpdateHelper needed no change. **Rollout mechanism:** the cloud build's `generate` step (`pipeline/scripts/generate-hermetic.ps1` → `RunMakeAll.jrun`) regenerates `data/` from the committed generator at build time, so the deployed CRUD gains JAC10 on the next deploy — **no local `data/` regen needed** (avoids clobbering other agents' `data/` WIP); converted routes + regenerated CRUD ship in one build. **Dev-loop gotcha:** the generator runs from `jacBuild24/classes/` not `source/`, so a `.script` edit needs `RecompileGenerateService.bat` (or the full regen) to take effect locally — committed the recompiled class + rebuilt `jac.jar`.

**JAC10 route-conversion recipe** (for the atomic-transaction routes, JAC9 bucket-C transactions):
```java
DbConnection txn = new DbConnection("rcmTxn");          // DEDICATED name, NOT "application"
txn.setStereotype("postgresql"); txn.setDbTypes("postgresql");
txn.setConnection(pooledConn);                          // a pooled java.sql.Connection from DbConnectionFactory
txn.getConnection().setAutoCommit(false);
PropertyValue pv = new PropertyValue((Object) txn);
try {
  svcA.setPropertyValue("DbConnection", pv); crudA.batchCreateA(svcA);   // STAGES, no commit
  svcB.setPropertyValue("DbConnection", pv); crudB.uidUpdateB(svcB);     // throws under STRICT on failure
  txn.getConnection().commit();
} catch (Exception e) { try { txn.getConnection().rollback(); } catch (...){} /* sanitized 4xx/5xx */ }
finally { try { txn.getConnection().setAutoCommit(true); pooledConn.close(); } catch (...){} }
```
Routes compile against current CRUD (the connection is passed via `setPropertyValue`, not a new method signature); the atomic staging behaviour activates once the JAC10-regenerated CRUD is deployed (same build).

---

## 7. Changelog

| Date | Entry |
|------|-------|
| 2026-06-22 | Lane opened (AgentJAC). Grounding investigation complete. Confirmed STRICT already live (build 1591, `5da73b772`); reframed scope to the HTTP choke point + boilerplate retirement + two open toolchain items. JAC1 design = Option A (`JacHttp.handler` wrap helper). |
| 2026-06-22 | **JAC1/JAC2 mechanism landed** `750c7f8bc`: `util/JacHttp.script` built (filter/guard/context/respond + `statusForSqlState` typed mapping + double-send guard), compiles standalone, wired into phase0 Stage 1. Additive only (no caller yet → zero behavior change). |
| 2026-06-22 | **JAC9 opened (founder directive: convert ALL raw SQL to JAC).** Full inventory: 681 `util/` raw sites / 128 modules (979 app-wide). Triaged A=345 single-table (→CRUD, the honesty prize), B=103 relational (→Views), C=233 exceptional (→marked, needs founder ack). Phased order + proven playbook recorded in §8. **Starting** Phase-1/quick-win module conversions. |
| 2026-06-23 | **MILESTONE — both keystone mechanisms built+proven; transaction pattern validated end-to-end.** (1) **JAC1/JAC2** `JacHttp` HTTP exception choke point (`750c7f8bc`). (2) **JAC10** transaction-participating CRUD shipped+proven (`1e2348879`, golden additive-only + `c20` atomic-rollback test). (3) **End-to-end proof** (`94cdfe7b4`): portal registration's multi-table atomic transaction converted to mixed generated-CRUD-on-caller-conn + raw, atomicity intact, compiles. **The hard/risky toolchain work is DONE.** Remaining is high-volume *application*: (a) convert the rest of the atomic-transaction routes via the JAC10 recipe (charge-approval, undo-sign, staging, etc.), (b) generate CRUD for ~25 missing tables (DDL adds) + Views for joins, (c) toolchain array-binding for TEXT[]/int[] columns, (d) JAC1 adoption across ~140 routes + framework handlers (ratcheted), (e) JAC3 retire 232 manual checks, (f) JAC4/5/6 (injector delete / native uidUpdate fold-in / ServiceJeo source fix), (g) JAC7 HTTP forced-failure scenario, (h) CopilotOrchestrator 272 sites. **This is a multi-session program; the foundation + patterns are in place and resumable from this table.** A live build (`380cb936`) is regenerating `data/` with JAC10 + validating the committed conversions via the gate. |
| 2026-06-23 | **JAC9 batches 1-3 done (8 modules): Authorizations, ReferringProviders, ClinicalRoutes, ErxRoutes, ChargeReview, PortalAuthRegister, WorkflowClaimReview, Eligibility.** Converted ~17 single-table sites to generated CRUD + fixed 3 raw-SQL leaks + added missing write-checks; classified+marked the residue `// SANCTIONED RAW`. **Key finding:** the cheap single-table call-swaps are largely EXHAUSTED (prior A5 passes + these batches); the remaining raw SQL is dominated by (1) **multi-statement atomic transactions** — converting breaks all-or-nothing since generated CRUD commits on its own connection (this SQL is *correctly* raw), (2) **joins/aggregates** → need generated Views, (3) **~25 tables with no generated CRUD** (encounter_charges, coverage_rules, external_interfaces, kanban_lane_configs, provider_availability, …) → need DDL+generate, (4) **array columns** (TEXT[]/int[]) → need generator array-binding, (5) **DDL / health-probe / bulk** → irreducible. **Count: 987 (ratchet WARN, baseline 979) — it GREW because other agents keep adding raw SQL while the ratchet is non-blocking.** To actually reach the floor, the ratchet must flip to `-Enforce` (coordination across agents) AND the toolchain pieces (Views/array/missing-table generation) must be built. Awaiting founder decision on scope/approach for the hard residue. |
| 2026-06-23 | **Founder directive: "it all needs to get done" — resumed JAC9 fan-out.** Re-classified live worklist via `bin/classify-raw-sql.ps1`: **41 CONVERTIBLE now** (single-table, generated CRUD exists), 34 NEEDS-TABLE, 244 COMPLEX (→Views), 102 TRANSACTIONAL (→JAC10 recipe), 31 sanctioned-lane. Confirmed the per-module compile-gate (`bin/check-module.ps1`) runs green in-session. **Batch 4 landed (`61681d348`): ScriptBuilderRoutes — 5 raw `audit_log` INSERTs → `AUDIT_LOGCrud.batchCreateAUDIT_LOG`** (16→11 raw in-module), compile-gated, ratchet tightened **979→972**. Remaining CONVERTIBLE worklist (36) is the next serial batches: Auth*/Portal sessions (users/portal_users/portal_sessions/portal_email_confirmations), Uat/WorkflowReviewGatesAttest audit_log reads, Mock/Staging claims, Eligibility/Router eligibility, Partner erx. **Note:** compile-gate writes to a shared `temp_chk/` dir, so conversions are done SERIALLY (no parallel compile fan-out in this tree); commit fast per batch (shared-tree `git add -A` sweeps). |
| 2026-06-23 | **Batch 5 (`591448aaf`): StagingRoutes clear-dlp `audit_log` insert -> AUDIT_LOGCrud** (compile-gated, ratchet 972->971). **Key re-finding that refines the worklist: the classifier's "41 CONVERTIBLE" over-counts.** Empirically, the only *clean call-swap* shape is the `audit_log` INSERT (that schema is `batchCreate`-safe; proven in prod), and those are now essentially exhausted (ScriptBuilder x5 + StagingRoutes x1 this session). The remaining ~35 "convertible" entries are NOT trivial swaps: (a) **INSERTs blocked by the NOT-NULL-default-column landmine** ([[jac-jeo-unset-fields-bind-null]]) - e.g. `notification_deliveries` (created_at/updated_at NOT NULL now() defaults; documented raw-by-necessity in-code) and `erx_audit_events` (default id/created_at) - these 500 under `batchCreate` and need a **generator sparse-insert / DB-default-aware fix** before they can convert; (b) **reads/updates** (users/sessions/eligibility/claims/appointments) - need the `readX`+iterate / read-then-`uidUpdate`-with-dirty-flags idiom and **behavioral verification via the deploy `uat-characterize` gate** (can't run locally); (c) **transactional/auth contexts** - JAC10 recipe + extra care. **Net: the genuinely-cheap raw-SQL removal is done; the rest is gated on (1) a generator default-column fix, (2) the Views program, (3) JAC10 route conversions, (4) the shadow-deploy->uat-characterize->promote loop for auth/money, (5) Copilot 272.** Documented multi-session; resumable from this table. Ratchet at 971. |
| 2026-06-23 | **Batches 6-9 (serial, each compile-gated + fast-committed): 11 raw sites removed total this session (979 -> 962).** `WorkflowReviewGatesAttest` actor-existence `SELECT 1 users` -> `readUSERS` (`772b6a1b0`); `KanbanCardOverrides` practice-ownership `SELECT 1 practices` -> `readPRACTICES` (`df18f687a`); `AdminSeedAuthSlaScenarios` resolve-patient/payer SELECTs -> `readPATIENTS`/`readPRACTICE_PAYERS` w/ `setTop("1")` (`ffd74277e`); `StagingSeedDashboard` claims NOT-NULL-ref SELECT -> `readCLAIMS` w/ `isNull` guard for nullable `rendering_provider_id` (`af6353d00`); plus ScriptBuilder x5 + StagingRoutes x1 audit_log inserts (earlier rows). **Idioms now established + proven in-session:** existence-check (`readX` + `size()>0`), pick-one (`setWhereClause` + `setTop("1")` + first JEO), nullable-field read (`isFIELDNull()` guard), audit insert (`batchCreate`). **STRONG EMPIRICAL FINDING: the classifier's "41 CONVERTIBLE" over-counts badly** - on per-site inspection many are NOT clean swaps and were correctly skipped: `ChargeReview L174` (already author-marked SANCTIONED - ORDER BY computed-boolean w/ bound param); `MockServices L319/329/340` (column-to-column SET `total_paid=total_charge`, `LEAST`/`GREATEST` fns, subquery WHERE); `AdminPortalUsers documents` (caller-owned-conn batch txn -> JAC10); `notification_deliveries`/`erx_audit_events` inserts (NOT-NULL default-column landmine -> needs generator sparse-insert); most `SELECT 1` hits are EXISTS/JOIN subqueries (-> Views). **NET: the genuinely-clean residue is nearly exhausted; remaining convertibles are auth/portal (sensitive, need deploy-gate), data reads w/ field-mapping (doable, verify via deploy-gate), or actually-sanctioned/complex/transactional. Per-site inspection is mandatory - do NOT trust the classifier's CONVERTIBLE count as a work-list of clean swaps.** Ratchet 962. |

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: CURRENT.

- Verified against repo evidence: commit `5da73b772` (J9.3 STRICT flip) and `750c7f8bc` (JAC1/JAC2 JacHttp mechanism) both exist in git log; `util/JacHttp.script` is present; raw-SQL ratchet baseline = 979 (`bin/raw-sql-baseline.json`, total 979) and the latest live count of 987 matches the most recent AgentJAC commit (`d6573d6c3`); JAC9 batches 1-3 (8 named modules) confirmed in git history. No stale build numbers (doc never stamps the local generated counter as live).
- No corrections needed: links already use relative `[Page](Page.md)` form (no `[[wikilinks]]`); deploy guidance in section 6 already uses the hermetic Cloud Build path (`cloudbuild-deploy.yaml ... _RUN_SERVICE=claimsprocessing-api`); MR/platform references are consistent with current truth (MR6 delivered, MR7 active; STRICT default).
- Flag: the "build 1591" attribution for the STRICT flip is a historical/when-shipped reference and could not be independently re-confirmed (commit `5da73b772` is verified; the exact build number is not). Left as-is; non-load-bearing for current state.
