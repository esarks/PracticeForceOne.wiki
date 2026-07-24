# PracticeForceOne MR4 Post-Assessment — Architecture Deep Dive

**Date:** 2026-06-12 (rev 4) · **Author:** Agent1 (architecture lead) · **Build assessed:** 1580 (`d1f4348d6`, live) · **Purpose:** founder-commissioned, brutally honest assessment of whether the architecture is sound as a commercial, maintainable product; whether it adheres to the established guardrails (especially the JAC architecture); graded across dimensions. Feeds MR5 planning.

**Framing (rev 4, incorporating founder review):** PracticeForceOne is **mid-build. Nothing is in production, there are no customers, and no customer data exists.** Three rules govern this revision, all by founder direction: (1) grades measure **execution quality judged fairly for a build phase**, with remaining launch work expressed as **gap size** rather than failing letter grades; (2) **all remaining MR4-scoped work is assumed to complete as planned** — the A5 raw-SQL conversion burn-down, A0.4 fingerprint retirement, the in-tree fixes awaiting deploy (RESOURCE_ID audit sites, clinical reply-check guards, the three flag-gated validations + their flag-ON scenarios), the assigned hardening hand-offs (staging wipe-vector, E2 scenario hygiene), the RBAC matrix flip, and the B6 alert policies; (3) **the JAC/JEO MR ([JACJEOMRTable](<JACJEOMRTable.md>), the tasking form of [JACJEOFix](<JACJEOFix.md>)) is assumed complete and fully adopted by PracticeForceOne** — generator golden/behavioral CI (J0), the `JacDataException`/`JacErrorPolicy` runtime and `ServiceJeo` contract (J1–J2), throwing writes *and* reads with rollback-on-failure (J3), the dirty-update fold-in retiring the injector (J4.2), where-param binding available (J4.3), the versioned `jac2026.1` release (J5), and PFO running STRICT with per-domain forced-failure scenarios green and the patch scripts deleted (J9). **Grades therefore describe the expected state at MR4 exit + JAC/JEO-MR completion; the recommendations are the remaining MR5 scope.** Under these assumptions **no [STRUCTURAL] item remains** — the write-layer contract, this report's one compounding fault in earlier revisions, is resolved at the source. Evidence citations reflect build 1580 (the audit basis).

**Method:** three independent read-only code audits (architecture/data-layer, security/tenancy, testing/CI-CD/ops) over the full codebase (481 .script files, 164 route modules, 204 data/ definitions, bin/ toolchain), plus `bin/mr4-architecture-metrics.ps1`, `bin/classify-raw-sql.ps1`, the ratchet baselines, ISSUES.md/AGENTS.md/BUILD-STATUS.md incident history, and live-system facts from this session (including a dev/UAT users-table wipe I personally recovered from mid-assessment).

---

## Executive Summary

**Overall execution grade at MR4 exit + JAC/JEO-MR completion: A- (process A-, code A-). Remaining MR5 launch gap: ~6–8 focused weeks, dominated by the environment split.** This document grades the project for what it is — a system under active construction with nothing in production, no customers, and no customer data — assumes the remaining MR4 scope *and* the JAC/JEO MR ([JACJEOMRTable](<JACJEOMRTable.md>)) complete as planned, and sizes the launch-readiness work separately instead of letter-grading the absence of things a build phase correctly defers. The write-layer error contract — this report's one structural fault in earlier revisions — is resolved under those assumptions: generated writes and reads throw on SQL failure (STRICT mode), the post-generation injector is retired, the generator has its own CI, and per-domain forced-failure scenarios prove it permanently. What remains for MR5 is the ordinary launch checklist, led by the production/staging environment split.

MR4 achieved real things. The 6,000-line monolith router became 2,179 lines + 164 domain modules. A 141-scenario behavioral gate now fronts every deploy. Ratchets (raw SQL 980→979, inline DDL frozen at 325, static-fingerprint tests 96→54) make architectural drift mechanically harder. RBAC is enforced in production. Tenant isolation is genuinely good — 13/13 security scenarios green, org-scoping idioms everywhere.

The honest answer to "is this a sound commercial product *today*?" is **not yet — which is expected mid-build.** Under this revision's assumptions, the gap sorts cleanly:

1. **RESOLVED (by the JAC/JEO MR) — the generated CRUD layer's silent-failure contract.** Historically: writes swallowed SQL exceptions into the reply and returned normally (~56% of write sites never checked), producing real shipped-build incidents during MR4 (claims soft-delete returning 200 while persisting nothing; patient soft-delete claiming success; audit events silently lost), mitigated by per-call-site guards plus a three-layer post-generation patch script. **At JAC/JEO-MR completion this entire class is unrepresentable:** generated writes *and* reads throw `JacDataException` on failure after rollback (`JacErrorPolicy` STRICT), best-effort sites opt out visibly, the injector and its recompile script are deleted, the generator has golden + behavioral CI, and one forced-constraint-violation scenario per domain guards it forever ([JACJEOMRTable](<JACJEOMRTable.md>) J0–J9, Definition of Done).
2. **[PHASE] There is one environment serving as build target, staging, and UAT playground simultaneously.** For a pre-launch build phase this is a defensible simplification — one env is cheaper, faster, and there is no customer data at risk. It is graded because it's already exacting a *velocity* cost (the `users` table was wiped to one row three times in two days by a still-unattributed direct-SQL path, each time freezing the deploy gate until hand-recovery; UAT fixture accumulation false-failed a gate this week) and because the split must land **before first customer**, not after. Same for backups: nothing irreplaceable exists yet, but `eligibility_schedules`/`scheduled_reports` were lost permanently this MR — at launch that class of event must be a restore, not a loss. **This is now the dominant MR5 item.**
3. **REDUCED (by the JAC/JEO MR) — the JAC toolchain dependency.** The single-organization concern shrinks materially once J0/J5 land: generator sources under CI with golden-output tests, a versioned release line (`jac2026.x`) with release notes, the correctness patches folded into the generator proper. What remains is the *knowledge* bus-factor (the dialect handbook, a second maintainer) — tracked in [PracticeForceOneOpenSource](<PracticeForceOneOpenSource.md>) Part 2, ordinary succession work rather than a structural fault.

None of this diminishes the process maturity — the incident records, the ratchets, the gate discipline, and the multi-agent coordination in AGENTS.md are better than most funded startups. The machine that *builds* the product is grade A-, and with the JAC/JEO MR complete, the data layer it builds on finally matches it. The remaining distance to the commercial bar is a well-understood launch-readiness checklist, led by the environment split. MR5 is the right place to close it, and this document is the work list.

---

## Grade Card

| # | Dimension | Execution (at MR4 exit) | MR5 launch gap | One-line verdict |
|---|-----------|:-----:|:-----:|------------------|
| 1 | Guardrail adherence (JAC architecture rules) | **A-** | Small | All 6 rules effectively pass once the A5 convertible burn-down completes; ratchets keep them passed |
| 2 | Data-layer integrity & generator | **A-** | Small | Resolved by the JAC/JEO MR ([JACJEOMRTable](<JACJEOMRTable.md>)): writes + reads throw on SQL failure (STRICT), rollback-on-failure, injector retired, generator golden/behavioral CI, forced-failure scenarios per domain. Residual: opportunistic where-clause concat burn-down via the J4.3 ratchet |
| 3 | Security & multi-tenancy | **B+** | Moderate | Tenancy and crypto strong; RBAC matrix flips within MR4. Lockout, CORS, and middleware-enforced coverage are MR5 |
| 4 | Testing & verification | **A-** | Moderate | Fingerprint retirement + flag-ON validation scenarios land in MR4; forced-failure scenarios + the JAC generator test bed land with the JAC/JEO MR; local/offline app-test capability is MR5 |
| 5 | CI/CD & release engineering | **B** | Moderate | Gated pipeline at ~29 builds/day with queue hardening shipped; rollback + migrations-in-pipeline are MR5 |
| 6 | Environments & data management | **B** | **Large** | Wipe-vector hardening lands in MR4; the env split + tested backup/restore are the dominant MR5 launch items |
| 7 | Observability & auditability | **B+** | Small | Logs/metrics/provenance shipped; alert policies + the audit-persistence probe close within MR4 scope |
| 8 | Modularity & code maintainability | **C+** | Moderate | Router split is a real achievement; the copy-paste idioms and missing middleware seam are not MR4 scope — genuine MR5 work |
| 9 | Operational robustness & scalability | **B-** | Moderate | Deliberately pilot-sized (f1-micro, 2×512Mi); incidents handled well; tier-up + pool flip + load test before customers |
| 10 | Documentation & onboarding | **B** | Moderate | Agent-facing docs superb; human onboarding/runbooks/API reference are MR5 |
| 11 | Commercial readiness | — | **Large, bounded** | Not graded — a mid-build product is not supposed to be commercially ready. This row is the launch checklist, enumerated in the recommendations |
| | **Overall** | **A-** | **≈ 6–8 focused weeks** | At MR4 exit + JAC/JEO-MR completion: process A-, code A-. The MR5 gap is dominated by the environment split + launch checklist |

How to read this: **Execution** grades the expected state at MR4 exit *plus* JAC/JEO-MR completion (per founder direction, both are assumed to complete), judged fairly for a build phase — deliberate deferrals are not penalized. **MR5 launch gap** sizes the remaining work to the commercial bar (Small ≈ days · Moderate ≈ weeks · Large ≈ a dominant MR5 work item). Nothing in this table grades the product as if it were operating in production — it is not. **Under the stated assumptions, no [STRUCTURAL] (compounding) item remains** — every remaining gap is ordinary, schedulable launch work.

---

## 1. Guardrail Adherence — the six JAC architecture rules — execution **B+**, launch gap **Small**

| Rule | Verdict | Evidence |
|------|---------|----------|
| 1. Endpoints only in the router (now: router + registered modules) | **PASS** | 164 modules registered through `ClaimsProcessingRouter.register()`; no rogue listeners found |
| 2. Generated JEO/CRUD for normal table access | **PASS** | 95 Crud classes + 8 view-reads; consistently instantiated; A5 conversion ongoing |
| 3. Raw `PreparedStatement` only for approved exceptions | **PARTIAL** | 456 live `prepareStatement` sites: 119 transactional (sanctioned), 241 complex/joins (View candidates), 31 sanctioned-lane, 26 needs-table, **39 convertible-now** (honest count after this week's classifier fix; was overstated at 50). Ratchet enforced and shrinking (980→979 baseline tightened 2026-06-12) |
| 4. No api/services/repositories/entities/gateway layers | **PASS** | Only in `docs/archive/`; active tree clean |
| 5. Never hand-edit generated `data/*.script` | **PASS, with an asterisk** | No hand-edits found; but the A.1.a injector *systematically* patches all 95 generated Crud files post-generation — rule-compliant in letter, and the asterisk belongs to dimension 2 |
| 6. Tenant scope on every read/write | **PASS** | 2,036 org/practice-scoping patterns; 9/10 sampled modules properly scoped; cross-tenant write attempts verified blocked by 13/13 security scenarios. One finding: `PortalClinicsRoutes` leaks org/clinic directory metadata to anonymous callers (by design for portal onboarding, but unreviewed) |

The ratchet system deserves explicit credit: raw-SQL counts, inline-DDL counts, and legacy-test counts are all baselined, machine-checked at enqueue time, and only allowed to go down. This is how you keep guardrails real under multi-agent velocity, and it has worked — the deploy gate has repeatedly refused architecture regressions.

**Why not A:** 325 inline DDL statements still execute from request-handler paths (179 in the router alone — `PracticeEhrBridgeSchema.ensure(conn)` runs schema-creation checks inside request handling), and rule 3's "approved exceptions" list has drifted into a catch-all: 105 of 164 modules contain at least one raw `PreparedStatement`. The guardrails held; the exception lanes got wide.

## 2. Data-layer integrity & generator risk — execution **A-** (post JAC/JEO MR), launch gap **Small**

**This dimension is RESOLVED under rev 4's assumptions** — the JAC/JEO MR ([JACJEOMRTable](<JACJEOMRTable.md>), designed from the verified anatomy in [JACJEOFix](<JACJEOFix.md>)) fixes the contract at the generator and PracticeForceOne inherits it by regeneration. The findings below are retained as the *historical record* that motivated the MR — they were real shipped-build incidents during MR4, not theory:

- **Lying-success writes.** `batchCreate*`/`uidUpdate*` catch SQLExceptions internally, attach them to the reply Jeo, and return normally. The caller must know to check `getError()` with the right severity predicate (`getErrorSize()` is the *wrong* check — a trap individually documented in CLAUDE.md). Audit count: **66 route files do CRUD writes; only 29 contain any `getError(` check (~56% of write sites unguarded)**. Consequences already realized on shipped MR4 builds: CLAIMS soft-delete returned 200 and persisted nothing (A.1.a incident); patient soft-delete answered "Patient deleted successfully" with a swallowable error; 8 audit-write sites silently dropped audit events for months (`MR4-AUDIT-RESOURCE-ID-UUID-SILENT-FAIL`, all fixed in-tree 2026-06-12).
- **The sparse-uidUpdate incident class.** JAC's generated uidUpdate bound *every* column; a sparse JEO meant NULL-overwrites or NOT-NULL violations → swallowed → silent no-op. This shipped, was green in tests that didn't re-read after write, and took a 7-root-cause forensic chain to fix — culminating in `JacUidUpdateHelper.dirtyAwareUidUpdate` injected into all 95 generated classes by `bin/inject-uid-update-helper.py`, with `bin/recompile-a1a-patched.ps1` re-compiling the patched emissions, wired into release-preflight. It works (140/140 green on 1580). It is also a three-layer patch (script→java→class) sitting between the generator and write correctness: if injection silently fails for one table, that table's writes silently regress — which *actually happened* (the PATIENT_MEDICATIONS scare during 1580 acceptance, ultimately a test bug, but the hours of forensics were spent precisely because nobody could trust the layer).
- **String-built where clauses.** 669 `setWhereClause` concatenation sites; 453 use the `'→''` escaping idiom, 216 don't. Most unescaped sites concatenate server-generated values (timestamps, literals) — but at least one concatenates request parameters unescaped (`AuthorizationsRoutes`: `PAYER_ID = '" + payerIdParam + "'`). This is a SQL-injection surface that survives only because of value provenance, not because of any systematic defense.
- **The toolchain itself.** `jac2020 v2019.10.15`, single licensor (license.xml through 2100), bundled JDKs (13/23/24), generator hangs in headless mode fixed by the team (`-Djava.awt.headless=true` in Job.bat). The team now effectively *maintains a fork by patch-script*. Bus factor on the entire persistence layer ≈ 1 organization, arguably 1 person.

**How each is resolved by the JAC/JEO MR:** lying-success writes → throwing writes with rollback (J3.1–J3.3) + the `isFailure()` contract replacing the severity-magic (J2.1, J3.4); silent-failure reads → same template, so failed reads stop impersonating "not found" (J3.2); the sparse-uidUpdate class → dirty-flag emission folded into the generator natively, injector and recompile script deleted (J4.2, J9.4); the next generator regression → caught by golden + behavioral CI before any app consumes it (J0); string-built where clauses → `addWhereParam` binding API shipped (J4.3), with the app-side concat burn-down (669 sites, ratcheted) as the dimension's only **residual** — Small, opportunistic, and mechanically enforced. Permanent proof: one forced-constraint-violation characterization scenario per domain (J9.3) — the defect class cannot silently return.

## 3. Security & multi-tenancy — execution **B+**, launch gap **Moderate**

**Strong:** PBKDF2WithHmacSHA256 65536/256 with constant-time compare; JWT secret env-required (min 32 chars, boot-validated), 8h TTL; MFA/TOTP lifecycle live with recovery codes; password-reset tokens hashed, 1h TTL, single-use (reuse bug found and fixed); RBAC enforcement ON in production since 1534; PHI access flagged in audit_log (100+ sites), document access logged with IP/UA; tenant isolation verified by hard cross-org scenarios; secrets in Secret Manager.

**Weak — in commercial order of severity:**
1. **No account lockout** — `failed_login_count`/`locked_until` columns exist, are written, and are never enforced; a validator (`validate-login-no-lockout.ps1`) *pins this as intended*. Internet-facing healthcare login with unlimited password attempts is a finding any security review will write in bold.
2. **RBAC coverage is thin:** 36/164 modules call `checkPermission` (~22%). The rest rely on "authenticated + role in JWT." The flag-ON enforcement protects the 31 endpoints gated so far, not the other ~130.
3. **CORS `Access-Control-Allow-Origin: *`** on all endpoints, including authenticated ones.
4. **Per-module auth copy-paste, no middleware:** every module re-implements Bearer parsing, org resolution, and scoping. The 2,036 scoping idioms are evidence of consistency *and* of 2,036 places to get it wrong; there is no single choke-point to verify.
5. Residue: hardcoded dev creds in `run-diagnostic.bat`; a hardcoded fallback DB IP in router boot; anonymous org-directory exposure in PortalClinics.

## 4. Testing & verification — execution **A-**, launch gap **Moderate**

The behavioral suite is the best thing MR4 built. 141 scenarios across 9 domains; assertions are persistence round-trips (create → fresh re-read), cross-tenant denial checks, and dedup probes explicitly designed to catch silent-no-op writes — the exact defect class this codebase produces. The B7 ratchet blocks new string-match fingerprint tests (54 remain, down from 96, each retirement tightening the baseline). The gate runs before enqueue *and* after deploy.

**Honest limits:**
- **Everything tests against the live deployed URL.** No local server, no offline mode, no unit tests (the "tests" in `compile-tests.ps1` are live workflow drivers). Consequence: gate health is hostage to live data state — proven twice *today* (gate frozen by the users wipe; then a false RED from 289 accumulated unacknowledged UAT results crossing a query limit).
- **Characterization pins known-bad behavior as green.** Until this week, "BP 9999 accepted" and "end-before-start appointment accepted" were *passing* tests. The suite measures "unchanged," not "correct." (Both holes are now implemented flag-gated and await graduation.)
- No load/perf testing, no chaos testing of the conn-pool failure modes that have already occurred.

## 5. CI/CD & release engineering — execution **B**, launch gap **Moderate**

One canonical command, no flags, preflight (generate → compile → architecture gate → router compile) → version → Cloud Build → Cloud Run, with gates on both sides and a serialized deploy queue. ~29 builds/day sustained across four agents — the pipeline is real and heavily exercised.

**Gaps:** no rollback automation (manual `gcloud run update-traffic` knowledge, undocumented); no blue/green or canary (post-deploy gate RED *does not block* — it writes a marker while the bad build serves); the queue runner has wedged holding the lock (4 CPU-hours busy-loop) and previously dropped entries silently (markers added 06-11); schema migrations are applied *by hand, outside the pipeline*, with no applied-migrations tracking — a missed migration surfaces as a runtime failure.

## 6. Environments & data management — execution **B**, launch gap **Large**

The largest launch gap on the card — and, to be unambiguous this time: **none of it is criticism of running one shared environment today.** This is a pre-production build environment; risk here is expected and accepted. One Cloud Run service and one database is the *correct* build-phase configuration — cheaper, faster, and nothing irreplaceable is at stake. The wipes and gate flakes this week cost velocity, not product: dev/UAT fixture accounts, recovered in minutes, no customer data because none exists. The one genuinely avoidable build-phase cost — the unattributed staging wipe-vector that froze the team's own deploy gate — is assumed hardened by MR4 exit (assigned hand-off).

What this dimension records is therefore purely the **launch checklist**, all ordinary and bounded MR5 work:

- A production service + database separate from the build/UAT environment, with destructive/staging endpoints absent from the production binary (env-gated at registration).
- Tested backup/restore: automated backups exist at the GCP layer; a rehearsed restore + runbook is pre-launch work, not a present failure.
- Data-hygiene conventions so UAT fixtures never share tables with launch data — this week's synthetic-results gate flake is the harmless build-phase preview of why this matters later.

At launch, "where is prod, who can touch it, what happens when data is lost" needs a crisp answer. Mid-build, the honest answer — "there is no prod yet, by design" — is perfectly sound.

## 7. Observability & auditability — execution **B+**, launch gap **Small**

Per-request structured JSON with request IDs, duration, org/user attribution, and PHI redaction; log-based metrics (`pfo_api_requests/_errors/_latency_ms`) provisioned; client-side error telemetry with server re-scrubbing; `/api/health` carries build provenance (contentHash, commit, dirty flag) — that last one is quietly excellent and repeatedly proved its worth during incident forensics.

**Remaining (closes within MR4 scope per the framing):** alert policies (metrics exist; the notification-channel decision unblocks them) and the audit-persistence probe confirming the 8 fixed silent-audit sites. Carrying to MR5: ephemeral file logs lost on instance recycle (Cloud Logging covers the gap in practice).

## 8. Modularity & code maintainability — execution **C+**, launch gap **Moderate**

The A2 router split is the largest single maintainability win of MR4: 2,179-line router, 164 modules averaging 333 lines, 10 largest 942–1,650 lines, each module compile-checkable in isolation (`bin/check-module.ps1`). Genuine, completed, enforced.

What lives *inside* the modules is the problem: 54,489 lines of handler code built by copy-paste-then-modify. The auth preamble appears ~2,000 times; audit-log construction ~900 times as single 115+-character lines; the timestamp-parse triple-fallback chain is pasted wherever dates enter; there is no shared request-context object, no middleware, no helper layer beyond five util classes (which phase0 didn't even compile — they needed a recovery script). The JAC `.script` format means no IDE refactoring, limited static analysis, and contributors must learn a proprietary dialect (JAC-safe regex forms, getter null-traps, `<![...]!>` syntax). Onboarding a conventional Java engineer onto this codebase is a months-long proposition, and that is a maintainability cost a commercial product pays forever.

## 9. Operational robustness & scalability — execution **B-**, launch gap **Moderate**

Current footprint: `db-f1-micro` Postgres, Cloud Run max 2 instances × 512Mi, shared JDBC connection per instance (pool exists, default OFF). Documented incidents: thundering-herd reconnect leak exhausting all DB slots (app-wide 500s, plus a boot catch-22 where the *fix* couldn't deploy because the leak held every slot — resolved by boot-resilient retry); a single un-rolled-back transaction abort poisoning the shared connection for all subsequent requests. Both fixed well. But the fixes harden a fundamentally serial architecture: this system as configured serves a pilot clinic, not a customer base. The Cloud SQL tier proposal already exists and is founder-gated.

## 10. Documentation & process — execution **B**, launch gap **Moderate**

For agents: exceptional. AGENTS.md (800KB of timestamped incident-grade handoffs), ISSUES.md with root causes and acceptance criteria, BUILD-STATUS.md per-build proof, ratchet baselines as executable documentation. The multi-agent coordination protocol — hot-file rules, lane ownership, roll-calls after incidents — works and is visible working.

For humans who weren't here: weak. No onboarding guide, no ops runbooks (recovery procedures live as narrative inside AGENTS.md entries), no API reference (the 141 scenarios *are* the de-facto API contract), 75 root-level .md files where current and historical mix. The knowledge is all written down — but as a journal, not a manual.

## 11. Commercial readiness — launch checklist (not graded), gap **Large but bounded**

This dimension is *definitionally* a phase measurement — a mid-build product is not supposed to be commercially ready. Read it as the diligence checklist a buyer/partner/security review will run at launch time. They will see: HIPAA technical-controls documentation, PHI audit flags, document access logs, RBAC on, MFA shipped — all genuinely good. They will then ask about: environment separation, DR/backup, alerting, account lockout, and the proprietary 2019 code generator only this team can operate. The product's *feature* surface (RCM + EHR + portal + EDI + AI copilots) is broad and demo-able today; the platform checklist is what stands between a demo and a contract, and every item on it is in the MR5 recommendations below.

---

## MR5 Recommendations (priority order)

**Tier 0 — disqualifier removal (do before any new features):**
1. **Split environments.** Separate prod and staging Cloud Run services *and* databases. Prod build excludes/refuses staging, mock, debug, and internal-seed routes (env-gate at registration, not inside handlers). UAT runs against staging only. This single change addresses dimensions 6, 11, and most of 3's residual risk.
2. **Backups + restore runbook.** Automated daily backups with verified restore, PITR enabled, and a written recovery procedure tested once. The next unattributed wipe should be a non-event.
3. **Kill the lying-success class at the source — ✅ COVERED by the JAC/JEO MR** ([JACJEOMRTable](<JACJEOMRTable.md>) J0–J9, assumed complete in this revision). Retained here for traceability; the historical engineering plan is preserved in the MR5 Hardening section below with its H→J mapping.
4. **Account lockout + alert policies.** Both are days of work; both are first-page findings in any security review. Provision the three proposed alert policies (error rate, p95, client-error spike) — the metrics already exist.

**Tier 1 — structural debt that compounds:**
5. **One auth/tenancy middleware.** A single request-context preamble (token → user → org → practice scope → permission check) invoked by module registration, replacing ~2,000 pasted blocks. Do it incrementally per module; ratchet adoption. This also makes RBAC coverage (currently 22%) a property of the framework instead of per-endpoint diligence.
6. **Migrations into the pipeline.** `schema_migrations` tracking table; `ci-deploy` applies pending migrations (or refuses to deploy code ahead of schema). Burn down the 325 inline DDL statements to migrations as modules are touched; the ratchet already prevents growth.
7. **Graduate the pinned validation holes.** The three flag-gated validations (vitals ranges, sign-gate, appointment temporal) plus future ones: founder flips flags, Agent4 hardens scenarios from "pins current" to asserts. Make "characterization scenario" a temporary state with an expiry, not a destination.
8. **Local/offline test capability.** A dockerized local stack (app + Postgres + seed) so the gate isn't hostage to shared live data, and unit-test seams for the helpers (PasswordHelper, JwtHelper, parsing utilities). Today's two gate freezes were both live-data artifacts, not code.

**Tier 2 — strategic:**
9. **Make an explicit JAC decision.** Either (a) own it: bring the generator sources under this repo's CI, write generator tests, document the dialect, and treat JAC as in-house infrastructure; or (b) plan an exit ramp: the generated-CRUD interface is now narrow enough (95 classes, known call patterns) that a JDBC/jOOQ-style replacement behind the same class names is feasible domain-by-domain. What is not viable commercially is the current middle state — depending on a 2019 single-vendor black box patched by local scripts.
10. **Scale the data tier.** Approve the existing Cloud SQL tier proposal, flip `DB_POOL_ENABLED` on (it shipped dark), raise instance caps, then load-test to find the next bottleneck before a customer does.
11. **Finish A5 honestly.** 39 convertible raw-SQL sites remain (post-classifier-fix); 26 more unlock by adding tables; 241 complex sites should become generated Views per the existing pipeline. Target: raw SQL only in the sanctioned lanes, enforced by a ratchet that reaches zero-convertible.
12. **Ops runbooks + API reference.** Extract the recovery procedures already proven in AGENTS.md (queue-runner wedge, account restore, conn-pool exhaustion, migration apply) into `docs/runbooks/`; generate an endpoint inventory from the router registrations as a first API reference.

---

## MR5 Hardening — Data-Layer Remediation Plan (Dimension 2) — ✅ ABSORBED INTO THE JAC/JEO MR

This section's program (H1–H6, drafted rev 3) was formalized into the agent tasking table [JACJEOMRTable](<JACJEOMRTable.md>) and is **assumed complete** in this revision. Mapping for traceability: **H1** (throwing writes) → J3.2 + J3.3 · **H2** (explicit failure contract) → J2.1/J2.2 + J3.4 · **H3** (interim guard ratchet) → obsoleted by J3.2; the site classification survives as the J9.2 best-effort sweep · **H4** (parameterized where clauses) → J4.3 (+ the app-side burn-down remains the dimension's Small residual) · **H5** (generator test bed) → J0.1/J0.2 · **H6** (transaction contract) → J3.1/J3.3. The original text is retained below as design rationale:

**H1. Make generated writes fail loudly (the core fix).** Modify `GenerateJeo.script` so every emitted `batchCreate*` / `uidUpdate*` / `uidDelete*` checks its own reply after execution and **throws** (`JacWriteException`, carrying the sanitized `ERROR:` line only — never the raw SQL + bound values) when the reply carries a severity-<5 error. Roll out behind a single env switch (`JAC_WRITES_THROW`, ON in the build environment for a burn-in week of gate runs, then remove the switch). Best-effort writes — audit logging is the legitimate case — already sit in `try/catch (Exception)` blocks and are unaffected by design. *Effort: 1–2 weeks including full regen + 141-scenario verification. This single change converts all ~37 currently-unguarded write sites from "silently lies" to "returns 500" without touching any of them.*

**H2. Replace the severity-magic with an explicit contract.** The correct guard today is `getError() != null && getError().getSeverity() < 5` — with `getErrorSize()` as a documented trap. Generator emits `reply.isFailure()` / `reply.failureMessage()`; the 29 hand-written guards migrate mechanically; the trap dies permanently. *Effort: days, mechanical.*

**H3. Interim guard ratchet (only until H1 ships; skip if H1 goes first).** A shared `JacWriteGuard.assertOk(svcJeo, label)` helper plus `bin/check-crud-write-guard.ps1` baselining today's unguarded write sites and blocking new ones at enqueue — the proven raw-SQL-ratchet pattern applied to write guards. *Effort: 2–3 days.*

**H4. Parameterized where clauses.** 669 string-concatenated `setWhereClause` sites; 216 without escaping; at least one concatenates a request parameter (`AuthorizationsRoutes` payer/CPT params — fix that one immediately, it is hours). Then: add bind-parameter support to the generated request (`setWhereParam`) or a `Where.eq("ID", id)` builder that escapes centrally, ratchet raw concatenation so it only shrinks. *Effort: 1 week for the builder + immediate fix; burn-down opportunistic.*

**H5. A generator test bed.** The A.1.a defect survived because the generator's output is verified only by the live application. Add generator-level CI: generate a fixture table → compile → run against a disposable local Postgres, asserting (a) sparse update touches only dirty columns, (b) a forced constraint violation surfaces as a failure (post-H1: throws), (c) multi-row batchCreate is atomic. *Effort: ~1 week. This is the item that catches the next A.1.a before it ships instead of after.*

**H6. Define the transaction contract.** Document and enforce autocommit/transaction semantics for generated writes on the shared/pooled connection (the `25P02 transaction aborted` incident class): generated multi-row writes atomic per call, rollback on failure, connection returned clean. *Effort: days of specification + targeted fixes.*

**Acceptance criteria to declare Dimension 2 commercial-grade:** these are now the JAC/JEO MR's Definition of Done ([JACJEOMRTable](<JACJEOMRTable.md>)) — LEGACY byte-equivalence proven, STRICT throwing live with the burn-in switch removed, forced-SQL-failure scenarios per domain green, injector/patch scripts deleted, generator CI green on the `jac2026.1` tag, AuthorizationsRoutes concat fixed and the where-clause ratchet active.

---

## Closing judgment

The question asked was whether the architecture is sound as a commercial and maintainable product — for a system that is mid-build with nothing yet in production. Split the answer:

- **As an engineering system under construction** — the gates, ratchets, incident discipline, behavioral suite, and module structure — this is sound and unusually well-run, and MR4 demonstrably improved it. Grade A- machine.
- **Measured against the commercial bar** — with the JAC/JEO MR complete, the formerly-structural persistence fault is resolved at the source and proven by permanent forced-failure scenarios. What remains — environment separation, tested backups, lockout, the middleware seam, runbooks, scale-up — is ordinary launch-readiness work that a build phase correctly defers, listed here so MR5 can schedule it deliberately rather than discover it at launch.

The gap is closeable in roughly 6–8 focused weeks of mostly non-feature work, and the hardest part is already behind: the team root-caused a silent generator defect through seven layers, then turned that experience into a toolchain fix every future application inherits. The guardrails held through MR4; the data layer is honest by construction; the launch checklist is now explicit and short.

*Evidence base: bin/mr4-architecture-metrics.ps1 (2026-06-12), bin/classify-raw-sql.ps1 post-fix buckets, raw-sql-baseline.json (979), inline-ddl-baseline.json (325), .test-strategy-baseline.txt (54), three read-only code audits 2026-06-12, ISSUES.md, AGENTS.md incident entries 2026-06-10 → 06-12, BUILD-STATUS.md build 1580 acceptance record.*

---

## Appendix — Recommended MR5 Progression

**Status note (rev 4):** Stages 0–6 below were formalized into the agent tasking table [JACJEOMRTable](<JACJEOMRTable.md>) (pillars J0–J5 + adoption pillar J9) and are **assumed complete** under this revision's framing — they are retained here as the design rationale and component map. **MR5 proper therefore begins at "Then the rest of MR5" below**, which is now the operative work list.

A staged order of work, with the centerpiece spelled out at the JAC-component level: **fixing the lying data layer by fixing JAC itself**, not by patching around it in the application. Each stage is independently shippable and verifiable through the existing gate; no stage requires a big-bang cutover.

### The JAC components involved

| Component | Location | Role in the defect |
|---|---|---|
| `GenerateJeo.script` | `jacBuild24/source/scripts/com/esarks/jac/generators/` | Emits every `data/<TABLE>.script` JEO and `<TABLE>Crud.script`; its write-method template is where errors get caught, stored on the reply, and *not* surfaced |
| Generated `*Crud` classes (95) | `data/*Crud.script` → emitted `.java`/`.class` | Carry the swallow-and-return behavior at every `batchCreate*`/`uidUpdate*`/`uidDelete*` call site |
| `ServiceJeo` / reply `Jeo` | JAC runtime (`com.esarks.arm.model.jeo`, `com.esarks.jac`, packaged via `jac.jar` — rebuilt by `bin/create-jac23-jar.ps1`) | Holds the error envelope; today exposes only `getError()`/severity, with `getErrorSize()` as a documented trap |
| `inject-uid-update-helper.py` + `recompile-a1a-patched.ps1` | `bin/`, wired into `release-preflight.ps1` | The MR4 stopgap: patches dirty-flag-aware uidUpdate into generated output *after* generation — three layers (script → .java → .class) |
| Crud where-clause path | `setWhereClause(...)` string concatenation in the JAC request | The secondary defect: 669 concatenation sites, escaping by convention not by mechanism |

### Stage 0 — Put JAC under the same engineering discipline as the app *(prerequisite, ~2–3 days)*

The generator sources already live in this repo; what's missing is a feedback loop. Add a **golden-output harness**: a fixture table XML → run `GenerateJeo` → diff the emitted `.java` against a checked-in golden copy. Every generator edit from here on produces a reviewable diff of *what the generator now emits* instead of being verified only by the live application. This is small, and it is the reason every later stage is safe.

### Stage 1 — Finish Option A: fold the A.1.a injection into `GenerateJeo.script` *(~1 week)*

Move the dirty-flag-aware dynamic-SQL uidUpdate (today injected as `JacUidUpdateHelper.dirtyAwareUidUpdate`) into the generator's own uidUpdate emission template, and make `JacUidUpdateHelper` a first-class JAC runtime class inside `jac.jar` (or emit it as a generated sibling, but runtime-jar is cleaner — one copy, versioned with JAC). **Acceptance:** regenerate all 95 Cruds; byte-diff emitted `.java` against the injector's output (golden harness from Stage 0 makes this mechanical); the existing 52/52 JEO-pattern validator and the full characterization gate stay green; **then delete `inject-uid-update-helper.py` and `recompile-a1a-patched.ps1` from `release-preflight.ps1`.** The three-layer patch is gone; the generator's output is correct at the source.

### Stage 2 — Give the reply an honest contract in the JAC runtime *(~2–3 days)*

Add to `ServiceJeo` (runtime change only — no regeneration needed): `isFailure()` (encapsulating today's `getError() != null && getSeverity() < 5` magic), `failureMessage()` (returns the sanitized `ERROR:` line only — never the raw SQL with bound values), and `throwOnFailure(String label)`. Rebuild `jac.jar`. This kills the `getErrorSize()` trap and gives both the generator (Stage 3) and any hand-written caller one correct, named thing to call.

### Stage 3 — Emit writes that fail loudly *(~1 week including burn-in)*

Change `GenerateJeo.script`'s write-method template so the tail of every emitted `batchCreate*`/`uidUpdate*`/`uidDelete*` is effectively `if (JacWriteGuard.shouldThrow() && svcJeo.isFailure()) throw new JacWriteException(table, op, svcJeo.failureMessage())`, where `shouldThrow()` reads the `JAC_WRITES_THROW` env once. `JacWriteException` extends RuntimeException and lives in the runtime jar. **Rollout:** flag ON in the build environment for a burn-in week of gate runs (best-effort audit writes are unaffected — they already sit in `try/catch (Exception)` by design); then default ON; then remove the flag and the conditional from the template. **This one template change converts every unguarded write site in the application — current and future — from "silently lies" to "returns 500", without touching a single route module.** The existing module-level `try/catch` + `SERVER_ERROR` handlers do the rest.

### Stage 4 — Caller cleanup + ratchet to zero *(~2–3 days, opportunistic thereafter)*

Migrate the 29 hand-written guards to `throwOnFailure()`/`isFailure()` as modules are touched; retire redundant guards where Stage 3 now covers them. A one-shot static check confirms no module still calls the deprecated severity idiom; wire it into the enqueue gate like the existing ratchets.

### Stage 5 — Parameterized where clauses in the JAC request *(~1 week, burn-down thereafter)*

Add bind-parameter support to the JAC request (`setWhereClause("ID = ? AND PRACTICE_ID = ?")` + `addWhereParam(id)` + `addWhereParam(practiceId)`), with the Crud emission binding through `PreparedStatement` instead of interpolating. Fix the one known user-input concatenation (`AuthorizationsRoutes`) immediately — that is hours, not part of the week. Ratchet raw concatenation (669 sites today) so it only shrinks; convert opportunistically on module touches.

### Stage 6 — Generator CI: the test bed that catches the next A.1.a *(~1 week)*

Extend the Stage 0 harness from golden-diff to behavioral: in CI, generate the fixture table → compile → run against a disposable local Postgres, asserting (a) sparse update touches only dirty columns, (b) a forced constraint violation **throws** (post-Stage 3), (c) multi-row `batchCreate` atomicity and clean-connection return (the `25P02` class). The A.1.a defect shipped because the generator's output was verified only by the deployed application; after this stage, a generator regression fails CI before it reaches a build.

### Then the rest of MR5, in order

1. **Environment split + tested backups** (the Large gap from Dimension 6) — prod service + DB separate from build/UAT, staging/debug routes env-gated out of the prod binary, rehearsed restore.
2. **Auth/tenancy middleware** (Dimension 8's seam) — one request-context preamble replacing the ~2,000 pasted blocks; RBAC coverage becomes structural.
3. **Migrations in the pipeline** + inline-DDL burn-down.
4. **Account lockout, CORS tightening, alert channels** (if not already closed in MR4).
5. **Cloud SQL tier-up + pool flip + load test**, runbooks, onboarding docs — the launch checklist's remainder.

**Why this order:** Stages 0–3 remove the only defect class that *compounds* — every module written before the write layer is honest is a module that may need re-verification after. Six to eight focused weeks of JAC work buys a data layer that can be trusted by construction, retires the riskiest tooling in the repo (the post-generation patcher), and leaves behind a generator with its own CI — at which point JAC stops being the assessment's biggest liability and becomes what it was always meant to be: the thing that makes this codebase *more* maintainable than hand-written CRUD, not less.

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: CURRENT (historical retrospective — body intentionally left intact).

This document is a point-in-time architecture deep-dive, explicitly anchored to rev 4 / 2026-06-12 / build 1580 (`d1f4348d6`), grading the expected state at "MR4 exit + JAC/JEO-MR completion" under stated founder-directed assumptions. Its grades, evidence citations, ratchet baselines, and MR5 recommendations are a retrospective record and were NOT rewritten — doing so would falsify the historical basis. The notes below situate it against current truth (2026-06-23) without altering the assessment.

- Verified: the doc's platform facts still hold — Cloud Run + Cloud SQL (db-f1-micro), max 2 x 512Mi, shared JDBC connection per instance, secrets in Secret Manager. No [[wikilinks]] present (already uses relative `[Page](<Page.md>)` links); all referenced sibling docs (JACJEOMRTable, JACJEOFix, PracticeForceOneOpenSource) exist.
- Since this assessment: MR5 and MR6 have DELIVERED (MR6 2026-06-22, wave-1 security + UX pillar + section-R audit, live build ~1953); MR7 is now the ACTIVE backlog ([PracticeForceOneMR7Table](<PracticeForceOneMR7Table.md>)). The MR5 recommendations here have largely been scheduled/closed across MR5-MR7.
- JAC/JEO MR status update: J0-J5 shipped as tag `jac2026.1`; J9 PFO adoption went LIVE on build 1587 in LOG mode (not yet STRICT). The STRICT flip (J9.3) is gated on a zero-WARN burn-in (converging 40 -> 18 WARNs as of build 1588). So the doc's framing assumption "JAC/JEO MR assumed complete and PFO running STRICT" is NOT yet fully realized in prod — adoption is in LOG mode; treat the Dimension-2 "RESOLVED" grade as the planned end-state, not today's live state. AgentJAC's current lane ([PracticeForceOneJACTable](<PracticeForceOneJACTable.md>)) continues the raw-SQL -> generated-CRUD elimination (JAC9).
- Deploy-path note: the MR5 recommendation referencing `ci-deploy` applying migrations reflects the 2026-06-12 pipeline. Since the 2026-06-14 cutover the canonical path is hermetic Cloud Build (`pipeline/cloudbuild-deploy.yaml`); the PC `ci-deploy.ps1` path is now BREAK-GLASS ONLY. Left in place as the historical recommendation it was.
- Flagged for founder: none requiring action — this is a closed retrospective. If a living architecture-grade is wanted for the current build (~2048), it should be a fresh assessment rather than an edit to this MR4 record.
