# PracticeForceOne — MR6 Architecture, Stability & Completeness Deep-Dive Audit

**Date:** 2026-06-19 · **Auditor:** AgentMR6 · **Method:** 5 parallel read-only codebase sweeps + reconciliation against verified deploy/runtime facts · **Subject:** prod build ~1733 (`com/claimsprocessing`, JAC monolith). Companion to [PracticeForceOneMR6Table](<PracticeForceOneMR6Table.md>) §R.

> **Bottom line.** As a **working product on synthetic data**, this is an impressive, comprehensive, *functioning* clinical-ops + RCM platform — ~154–171 domain route modules, 197/197 gate scenarios green, a real hermetic canary pipeline. As a **launchable product for a paying clinic with real PHI**, it is **not complete**: every external integration (payer/clearinghouse/eRx/payments/texting) is mocked, there is no real prod/staging separation, schema isn't migration-versioned, and the data-write layer doesn't consistently verify its own writes. **Overall architecture grade: C− (solid staging-grade build; not yet production-grade).**

---

## R.1 — Architecture-quality scorecard

A = excellent · B = good · C = adequate/mixed · D = poor · F = failing. Grades are *my* synthesis across the sweeps, reconciled against verified facts.

| # | Characteristic | Grade | Basis |
|---|---|:---:|---|
| 1 | Architectural consistency (JAC adherence) | **C+** | Rules 1/4/5/6 hold firmly (router-only endpoints, no `api/services/repositories` layers, generated CRUD not hand-edited, `DriverManager` isolated to `DbConnectionFactory`). Rule 3 is the drag: **hundreds of raw-SQL sites remain** beyond the sanctioned exceptions (A5 conversion in-flight). |
| 2 | Modularity & separation of concerns | **B−** | Excellent 154–171-module router decomposition + a deep `util/` helper library. Dragged by outliers: `CopilotOrchestrator` (~22.5k lines, one giant method) and emerging raw-SQL "god" routes. |
| 3 | Data integrity & correctness | **D+** | The honesty-layer rule is widely unmet: only ~30% of generated writes are reply-checked; ~55 audit/history writes sit in empty `catch{}`; **no multi-write transactions** (orphan risk); connection-poisoning (25P02) only locally patched. The biggest weakness. |
| 4 | Security | **C+** | Strong primitives (PBKDF2, HS256 JWT, staff lockout live, parameterized auth paths). Held back by **CORS `*` on ~100+ routes**, **portal login has no lockout enforcement** (brute-forceable), and `SecurityFilter`'s SQLi/XSS body validation is essentially **unwired** (1 call-site). RBAC *is* enforced in prod (flag set) but the code default is OFF (fragile). |
| 5 | Multi-tenant isolation | **C+** | Staff axis scopes `org_id`/`practice_id` well on reads. Portal axis (`PORTAL_USERS` has no `org_id` by design) and **write-path** isolation across all 171 routes were not exhaustively verifiable — a cross-tenant write leak can't be ruled out. |
| 6 | Reliability & resilience | **C** | Sophisticated `DbConnectionFactory` self-heal (rollback-on-checkout, 25P02 healing) — but a shared connection can be re-poisoned faster than the 30s heartbeat (a 16-min outage occurred), and ~129 routes leak raw exception text / stack traces into responses. |
| 7 | Testability & test/gate coverage | **C** | Real strength: a 197-scenario characterization gate gating every deploy. But ~99% of `tests/ui/*.mjs` are **source-fingerprinting**, not behavior; **no unit tests**; **no coverage measurement**; credentialed runtime UAT isn't in the gate. |
| 8 | Build / deploy / CI reproducibility | **B** | Genuinely good: **hermetic** in-container build, safe canary (`--no-traffic --tag cand` → real gate → promote), provenance in `/api/health`, artifacts git-ignored. Knocked from B+ by **`JAC_ENV=staging` running in prod** (see Critical #1). |
| 9 | Observability & operability | **B−** | Structured JSONL metrics → Cloud Logging, per-request tracing, audit writes, redaction. Gaps: no in-memory pool/error gauges, connection-heal is invisible to monitoring, file logs ephemeral. |
| 10 | Scalability & performance | **C** | Scaling caps + pooling exist, but **load-all-rows-then-aggregate-in-Java** dashboards, an **N+1 A/R follow-up job**, and **no pagination/LIMIT** on list endpoints are real memory/throughput risks at clinic scale. Pool 5/instance × 20 instances = 100 peak vs a small Cloud SQL cap. |
| 11 | Maintainability & code quality | **B−** | Consistent naming, ~31% comment density, exemplary issue tracking. Dragged by the unchecked-write debt, dead code (e.g. a half-converted `_q` AUDIT_LOG JEO), and the 22.5k-line orchestrator. |
| 12 | Completeness (real vs mock; launch-readiness) | **D** | All external integrations are **mock/stub**: 837/835/270-271/278 EDI, eRx/EPCS, e-fax/Direct, real payments, texting. No prod env split; schema via inline DDL (migrations folder not wired); backups postponed. Demo-complete, not clinic-complete. |
| — | **Overall** | **C−** | A comprehensive, working, **staging-grade** system with strong build/test scaffolding, held back by data-write integrity, production-safety, and real-integration gaps. |

---

## R.2 — "Is it a complete app?"

**Two honest answers, because it depends on the bar:**

- **As a working product / pilot demo on synthetic data — YES.** Every major domain is wired (claims lifecycle, denials/appeals, eligibility, scheduling, chart/encounter, charge review, RCM, patient portal, FHIR read, autopilots, admin, security). It runs, it's deployed, and 197/197 gate scenarios pass on each deploy. Operationally low-risk today (no real patients, no live PHI).

- **As a launchable product for a paying clinic with real PHI — NO.** The specific reasons:
  1. **No real external connectivity.** Claims submission (837), ERA (835), eligibility (270/271), prior-auth (278), e-prescribing, e-fax/Direct, patient payments, and texting are **all mock/staged**. A clinic literally cannot bill, prescribe, or collect.
  2. **No production environment.** Prod runs `JAC_ENV=staging`, which leaves **destructive staging tools** (`/api/staging/clear-tables`) and mock routes **live in production** — this already wiped the org-2 deploy-gate fixture once.
  3. **Schema isn't versioned.** Tables evolve via inline `ALTER … ADD COLUMN IF NOT EXISTS` at runtime; the `ddl/migrations/` folder isn't wired into boot/deploy. No reversible, audited schema state.
  4. **Data-write integrity gaps.** ~70% of generated writes aren't reply-checked and multi-write flows have no transactions, so partial failures can silently orphan records while returning 2xx.
  5. **Resilience/DR gaps.** Cloud SQL backups postponed, single region, no rehearsed restore; a poisoned shared connection can cause minutes-long auth outages.
  6. **Security exposure.** CORS `*` on PHI endpoints; the patient portal login is brute-forceable (no lockout enforcement — *the N1 work-in-progress*).

These are **known and largely tracked** (MR6 backlog already carries env split (L1), backups (L2), migrations (O1), security (N1/N3), and the vendor integrations (M6-5…M6-8)). The audit's value is confirming they are the *real* gate to launch, and adding the data-write-integrity and prod-safety items that weren't yet first-class MR6 rows.

---

## R.3 — Findings by severity

### CRITICAL
1. **Prod runs `JAC_ENV=staging` → destructive staging tools live against the prod DB.** `StagingRoutes` guards on `JAC_ENV in {dev,staging}`, which is *true in prod*, so `POST /api/staging/clear-tables` executes there (already deleted the org-2 gate fixture pre-hotfix). *Fix:* separate "feature env" from "DB target"; require a distinct `ALLOW_DESTRUCTIVE_STAGING_OPS` flag; gate mock/staging routes out of the prod binary (MR6 L1).
2. **Unchecked generated-CRUD writes + no multi-write transactions (honesty-layer rule largely unmet).** ~30% of writes reply-checked; ~55 audit/history writes in empty `catch{}`; registration-style flows do 6+ dependent writes with only the primary checked → orphaned records on partial failure, returning 2xx. *Fix:* enforce the `getError()/getSeverity()` check on every primary write; transaction-wrap multi-write sequences (ties to M6-J1 transaction-aware CRUD).
3. **Raw exception text / stack traces leak into responses (~129 routes).** `e.printStackTrace()` + `error("…", e.getMessage())` can echo raw SQL/schema/PHI hints. *Fix:* a global error handler that logs full detail server-side and returns sanitized generic 5xx.

### HIGH
4. **CORS `Access-Control-Allow-Origin: *` on ~100+ routes**, including PHI endpoints — cross-origin exfiltration surface. *Fix:* a shared `setCors()` with an origin allowlist (MR6 N3 — **needs the founder's allowed-origins list**).
5. **Patient portal login has no lockout enforcement** — counter increments but `LOCKED_UNTIL` is never checked → brute-forceable. *(This is exactly the N1 portal item; the schema foundation is already committed.)*
6. **Scale/perf anti-patterns:** dashboard trend/top-payer endpoints load *all* claims and aggregate in Java (no `GROUP BY`/`SUM`); the A/R follow-up job iterates aged claims and updates each individually (N+1); list endpoints lack pagination/LIMIT. Memory + pool-saturation risk at real volume. *Fix:* push aggregates to SQL (ties to M6-J3 scalar aggregates), add pagination, bulk-update.
7. **All external integrations are mock** (payer/clearinghouse/eRx/payments/texting) — the single biggest launch blocker (MR6 M6-5…M6-8, vendor-gated).
8. **`SecurityFilter` injection validation is unwired** (`validateRequest`/`validateBody` ≈ 1 call-site) — the SQLi/XSS/path-traversal detection it implements is not actually applied to requests. *Fix:* wire it into a central request hook. (Note: parameterized queries + `''`-escaping are the real first line and are broadly present; this is defense-in-depth that's advertised-but-off.)

### MEDIUM
9. **RBAC code default is OFF**, enforced in prod only because the deploy env sets `RBAC_ENFORCEMENT_ENABLED=true`. Given the recent env-wipe incident, a dropped flag silently disables RBAC. *Fix:* flip the default to ON with an explicit kill-switch; finalize the permission matrix (still "starter").
10. **Security headers (`SecurityFilter.addSecurityHeaders`) applied at ~12 sites + `ResponseBuilder`, not universally.** *Fix:* universal wiring (MR6 N3).
11. **~668 `setWhereClause(...)` string-built filters** rely on manual `''`-escaping rather than bound params — correct where disciplined, but a large surface for one slip. *Fix:* the N3 `addWhereParam` ratchet.
12. **MFA enforcement optional / default-OFF** on staff; not implemented for portal.

### LOW / TECH-DEBT
13. Dead code (half-converted `_q` AUDIT_LOG JEO); 22.5k-line `CopilotOrchestrator` refactor candidate; ephemeral file logging; manual cache-busting ritual.

### PROCESS RISK (not a code defect)
14. **142 uncommitted generated-data files** in the shared working tree (an in-flight `$*where` regen, not in prod) — should be committed or reverted; until then, clean single-table regens (e.g. the N1 portal `LOCKED_UNTIL` finish) are unsafe.

---

## Method notes & caveats
- Five independent read-only sweeps (architecture/modularity, data integrity, security/tenancy, reliability/CI/observability/scale, completeness/tests). Raw counts differed between sweeps because of different grep scopes (e.g., raw-SQL site counts ranged 451–2400 depending on whether sanctioned/mock/test/copilot sites were included); the **conclusions are cross-corroborated**, the exact counts are indicative, not exact.
- Reconciled two over-statements against verified facts: RBAC **is** enforced in prod (deploy env flag), not "off"; `addSecurityHeaders` is wired at ~12 sites, not "zero" — but request-body injection *validation* genuinely is ~unused.
- No code was modified during the audit.

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: CURRENT.

- This is a point-in-time architecture audit (snapshot of prod build ~1733, dated 2026-06-19). Its findings, grades, and counts are a dated retrospective record and are preserved as-is on purpose -- rewriting them to today's state would falsify the historical record. Verified the document still reads correctly as a 2026-06-19 snapshot; markdown links are already relative (`[PracticeForceOneMR6Table](<PracticeForceOneMR6Table.md>)`), no `[[wikilinks]]` to convert, no fabricated build numbers.
- Verified the audit's findings were correctly captured and carried forward: MR6 DELIVERED 2026-06-22 (live build ~1953); the R.4 deficiency backlog (M6-R1...R20) is now tracked in the active MR7 backlog as M7-10...M7-22, and the §R companion cross-reference is intact.
- Status note (not corrected in-body, since this is a snapshot): several findings have since moved -- N3 security headers shipped (universal preamble wiring + 3 portal logins, MR6 build 1953; HIGH #8 / MEDIUM #10 partly closed); M7-13 closed named raw-SQL/exception-text client-leak sites (CRITICAL #3) and M7-2 CORS allowlist is deploying live-safe (HIGH #4); JAC9 raw-SQL->generated-CRUD elimination is in flight (raw-SQL drag in characteristic #1, ~987 sites remaining). The data-integrity criticals (#2 unchecked writes, no multi-write transactions) remain open in MR7 (M7-11/M7-12) and are still the top launch gate. Live prod build is now ~2048 (MR7 M7-73 /api/health DB probe).
