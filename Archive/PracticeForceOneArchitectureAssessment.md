# PracticeForceOne — Architecture Assessment

**Date:** 2026-06-22 (baseline) · **Re-graded:** 2026-06-27 (post-MR7 hardening + MR8 in flight) · truth-pass 2026-06-23
**Subject:** PracticeForceOne / ClaimsProcessing (`claimsprocessing-api`) — a JAC monolith RCM/EHR platform on Google Cloud Run
**Perspective:** A senior developer newly assigned to own and maintain this application
**Method:** Evidence-based audit across five dimensions (structure, JAC compliance, maintainability, production readiness, sustainability), grounded in file/line evidence, counts, git history, and the deploy pipeline. Read-only; nothing was changed to produce this report.

---

# 🔄 Re-Grade — 2026-06-27 (post-MR7 hardening · MR8 in flight)

*This re-grade refreshes the five dimension grades against HEAD as of 2026-06-27 (**live build 1603**, `3.1.448+build.1603.3ad4f8f03`, `db:"healthy"` — the DB probe the original recommended is now live; provenance shows `gitDirty:true`). It folds in the MR7 hardening that has shipped since the 2026-06-22 baseline and the MR8 competitive-gap program now executing (AgentMR81 + AgentMR82). Evidence comes from two fresh code-measurement passes (numbers cited inline) plus live `/api/health`. The detailed 2026-06-22 write-ups are retained below as **Appendix A**.*

## Updated Scorecard

| # | Dimension | 06-22 | **06-27** | Move | One-line verdict |
|---|-----------|:-----:|:---------:|:----:|------------------|
| 1 | **Structure & Modularity** | C+ | **C+** | → | Committed tree cleaned (`.authbak` gone; `.bak`/`.new`/`node_modules` now gitignored), but 1.55 GB dead build trees, the hand-maintained router, the 22.5K-line god-file, and the copy-paste front-end all remain |
| 2 | **JAC Compliance** | B− | **B** | ↑ | Honesty is now *structural*: STRICT roll-back+sanitize at the `JacHttp` write choke point, unchecked writes 73%→**46.5%** behind a locked ratchet, `RequestAuth` on 145 modules |
| 3 | **Maintainability** | C+ | **B−** | ↑ | The tribal-knowledge landmines are now a committed ops runbook; STRICT makes write-failures loud; onboarding guide current — but fail-loud build + single entry point still open |
| 4 | **Production Readiness** | C+ | **B−** | ↑ | CORS allowlist (91% migrated), central SQL-leak sanitization, live DB health probe, and the **staging/prod env-split** all shipped; RBAC still default-OFF and every external integration is still mocked |
| 5 | **Sustainability** | C− | **C** | ↑ | Ops runbook + honesty-at-toolchain + ratchet culture + two museum JARs dropped; the single-author bespoke compiler, Xerces/mysql-5.1, and 1.55 GB dead trees keep it the weakest axis |
| | **OVERALL** | **C+** | **B−** | ↑ | Materially hardened — Phase-0 safety is largely closed; remaining risk = RBAC completion, the bus-factor toolchain, and the **mocked→real integration gap** (now the MR8 program) |

## What moved the needle since 2026-06-22 (MR7 shipped)

Verified against the current tree:

- **Data honesty is now intrinsic, not aspirational.** The `JacHttp` write choke point (STRICT) rolls back a failed write and throws a **sanitized** `JacDataException` ("no SQL text, no bound values"); `errorFilter()` translates it to a typed JSON response. Unchecked generated-CRUD writes dropped from **232/319 (73%)** to **159/342 (46.5%)** behind a *locked baseline* ratchet (`bin/check-write-reply-ratchet.ps1` + `write-reply-baseline.json`). → closes most of risk #2.
- **CORS locked down.** Hardcoded `Access-Control-Allow-Origin: "*"` literals fell from **~106 → 9**; `util/CorsHelper` + `ALLOWED_ORIGINS` allowlist is the path (env-driven, behavior-preserving fallback). → closes risk #3.
- **SQL-leak sanitization is now central**, not per-site — the prior "durable fix" recommendation. Sanitization lives at the `JacHttp` choke point; `JsonHelper.error` is used by **173** modules. → closes risk #2's leak tail.
- **`/api/health` probes the DB for real** (`SELECT 1`, 5 s timeout, typed `db` field) — confirmed live (`db:"healthy"`). → risk #5 (old) **resolved**.
- **Staging/prod env-split is live (M7-10).** `StagingRoutes` now 403s every destructive staging endpoint unless `JAC_ENV` is dev/staging; `PORTAL_TEST_MODE` is default-OFF and domain-scoped. This was the **named prerequisite for MR8 Wave 1** (real billing/payment credentials) — now satisfied.
- **Audit durability improved** — an `AsyncAuditQueue` (background worker + backoff retry) now buffers audit writes; side-writes carry an explicit `reply-unchecked: best-effort` marker. (Full per-write `getError()` checking on audit itself is still pending — see below.)
- **Bus-factor #1 risk partially mitigated** — the operational landmines were promoted from agent-memory into a committed ops runbook (M7-71); the onboarding guide and README/DocumentationIndex were de-staled (M7-60/M7-80).
- **Tree hygiene** — the 5.2 MB `ClaimsProcessingRouter.script.authbak` orphan is gone; `*.bak`/`*.new`/`node_modules` are now gitignored (0 committed, was 345/318); Axis 1.x and Oracle ojdbc14 were removed from the classpath.

## Per-dimension delta (current evidence + what still holds the grade down)

**1 · Structure & Modularity — C+ (steady).** *Better:* committed tree is cleaner (authbak gone; regen byproducts + node_modules gitignored). *Unchanged / still blocking B:* `jacBuild8` (427 MB) + `jacBuild13` (371 MB) + `jacBuild23` (755 MB) = **~1.55 GB dead trees still checked in**, and `jacBuild24` still bundles **3 JDKs**; the router is still hand-maintained (**2,565 lines**, +42); `CopilotOrchestrator.script` is still **22,475 lines**; the front-end is still **44 files** each defining their own `fetch` with **no shared `api.js`**. The structural backlog (M7-77 generate-the-router, M7-78 evict dead trees, god-file split, shared FE) is the path to B.

**2 · JAC Compliance — B (↑ from B−).** *Better:* the honesty problem is now handled at a structural choke point (not just an env var); `RequestAuth` unifies auth/tenancy on **145** modules (was per-endpoint paste-drift); a `JAC-ApprovedRawSQL.md` + `// raw-sql-exception:` convention exists. *Still blocking B+/A:* raw-SQL drift is still **126/243 modules (51.9%)** / ~2,297 `prepareStatement` sites, and only **5** sites carry the exception marker (convention exists, adoption is early); unchecked writes are still **46.5%**. Driving the marker adoption + the unchecked count toward zero (the active JAC9 program + ratchet) earns A.

**3 · Maintainability — B− (↑ from C+).** *Better:* the #1 newcomer hazard — *silence* — is partly retired: STRICT now fails write errors loud, and the operational landmines are a committed runbook instead of tribal knowledge. *Still blocking B/B+:* the **fail-loud build** (silent skip / BOM / exit-0) and a **single `build.ps1` entry point** are not yet done; the copy-paste front-end and the generation-indirection tax remain.

**4 · Production Readiness — B− (↑ from C+).** *Better:* four Phase-0 items shipped — CORS allowlist, central error sanitization, live DB health probe, and the env-split that gates staging tools out of prod; the deploy pipeline remains the strongest part of the system. *Still blocking B/B+:* **RBAC is still default-OFF and only 41/243 modules (16.9%) enforce a permission check** (authn universal, authz partial); audit writes aren't yet fully reply-checked; and — the big one for a billing platform — **every external integration is still [MOCK]** (no live clearinghouse / eRx / labs / payments), so the revenue path is not yet *real*, and scale is unproven (single clinic). These are exactly the MR8 targets.

**5 · Sustainability — C (↑ from C−).** *Better:* the bus-factor #1 risk is partially mitigated (runbook); honesty is retired at the toolchain; ratchet culture matured (write-reply baseline locked + B7 test ratchet); Axis + ojdbc14 dropped. *Still blocking B:* the bespoke compiler is still **single-author (43/43 commits, one author)** with **no design doc** and golden-fixtures-only testing; **Xerces 2.9.0 + mysql-connector 5.1.7** are still vendored; **1.55 GB dead trees** still present; JDK-past-24 still unplanned.

## MR8 and the grade trajectory

MR8 is the **competitive gap-closure program** ([MR8 Table](<PracticeForceOneMR8Table.md>), derived from the [ECW deep dive](<PracticeForceOneECWDeepDive.md>)), now executing under AgentMR81 + AgentMR82. It is mostly a **maturation** effort — almost every pick already has a built seam — and it maps directly onto the two dimensions still sitting at B−/C:

| MR8 wave | Targets which assessment gap | Lifts dimension |
|---|---|---|
| **W1 Revenue Activation** (M8-1/2/3/4 real clearinghouse + eligibility + ERA, then live AI denial loop) | Closes the **mocked→real integration gap** — turns the RCM engine into real recovered revenue | **Prod Readiness 4** |
| **W2 Customer Proof** (M8-10 multi-provider at volume, M8-11 = M7-14 load hardening) | Retires the **unproven-at-scale / single-clinic** risk | **Prod Readiness 4 · Structure 1 (load patterns)** |
| **W3 Buyer Checklist** (M8-20 ONC cert path, **M8-21 RBAC-on**, M8-22 field encryption, **M8-23 durable audit** = M7-72, M8-24 USCDI) | Closes **RBAC default-OFF**, **audit reply-check tail**, encryption, certification | **Prod Readiness 4** |
| **W4 Clinical & Engagement** (eRx/labs/imaging, reminders, self-scheduling; M8-54 drug-safety seam already shipped flag-OFF) | Feature breadth — minor architecture impact | — |

**Important for grading honesty:** most of MR8 is **in-progress or gated** (vendor contracts for W1, founder sign-offs for M8-21/M8-22, a drill window for M8-12). So MR8 raises the **trajectory**, not yet the **grades** — the grades above reflect what is *shipped and verifiable today*. When W1 lands (real billing) and W3's M8-21/M8-23 land (RBAC-on + durable audit), **Production Readiness should reach B+/A−** and **Overall B/B+**; closing the toolchain design-doc + dead-tree eviction + JAR purge would lift **Sustainability to B** and **Structure to B−/B**.

## Updated cross-cutting risk table (2026-06-27)

| # | Risk | 06-22 | **Now** | Status |
|---|------|:-----:|:-------:|--------|
| 1 | Bus factor of one + bespoke toolchain | Critical | **High** | ↓ Mitigated by the committed ops runbook; toolchain design-doc + 2nd-operator drill still open (MR8 M8-13) |
| 2 | Data-honesty tail (unchecked writes, SQL leaks) | High | **Medium** | ↓ STRICT choke point live, leaks centrally sanitized, unchecked 73%→46.5% behind a ratchet; tail remains |
| 3 | Wildcard CORS on token-auth PHI | High | **Low** | ✅ ~106→9 literals; `CorsHelper` + `ALLOWED_ORIGINS` allowlist |
| 4 | Silently-droppable audit trail | High | **Medium** | ↓ `AsyncAuditQueue` durability added; audit writes not yet fully reply-checked (MR8 M8-23 / MR7 M7-72) |
| 5 | Partial RBAC (authn ≠ authz) | Medium | **Medium-High** | → Still default-OFF, 16.9% of modules gated; **the top remaining prod-readiness gap** (MR8 M8-21) |
| 6 | **Mocked external integrations** (no real revenue path) | *(implicit)* | **High** | ⬆ Surfaced explicitly: billing/eRx/labs/payments all [MOCK]; **MR8 Wave 1** is the fix |
| 7 | Unproven at scale (single clinic) | *(implicit)* | **High** | ⬆ MR8 Wave 2 (M8-10) is the fix |
| 8 | JAR museum + JDK-24 pin + 1.55 GB dead trees | Medium | **Medium** | → Axis/ojdbc14 dropped; Xerces/mysql-5.1 + dead trees + 3 JDKs remain |
| 9 | Blind `/api/health` | Medium | **Resolved** | ✅ DB probe live |
| 10 | Silent build failures (skip/BOM/exit-0) | Medium | **Medium** | → STRICT made *write* failures loud; *build* fail-loud still open |

## Verdict (2026-06-27)

The platform has moved from **"C+ — conditionally production-ready while its author is present"** to **"B− — materially hardened, with the dangerous Phase-0 defects largely closed."** The data layer no longer lies, PHI no longer leaks through CORS or error bodies, health is observable, and destructive staging tools can no longer run in prod. The operational knowledge that lived in one head is now in the repo.

What keeps it at B− rather than B is now a *shorter, sharper* list: **finish RBAC**, **make the revenue path real** (the mocked→live integration gap), **prove it at scale**, and **de-risk the single-author toolchain** — and those four are precisely what MR8 (Waves 1–3) is built to close. This remains a codebase on a clearly upward trajectory; the next re-grade should be run when MR8 Wave 1 (real billing) and the M8-21/M8-23 security items land.

---

# Appendix A — Baseline Assessment (2026-06-22)

*The detailed evidence and per-dimension write-ups below are the original 2026-06-22 audit, retained as the evidence companion. The 2026-06-27 re-grade above supersedes the grades; the dated inline updates within these sections remain accurate.*

> ## ✅ Moved to MR7 (2026-06-22)
> The **actionable items** in this assessment have been folded into the live backlog: the net-new items as **[MR7 Table](<PracticeForceOneMR7Table.md>) §7, rows M7-70…M7-82**, and the rest cross-referenced into existing MR7 rows (M7-2 / M7-11 / M7-13 / M7-17 / M7-64 / …). This document is **retained as the evidence + grading companion** (scorecard, per-dimension write-ups, verdict); to-do tracking now lives in MR7.

## 1. Executive Summary

PracticeForceOne is a **single-service JAC monolith**: ~630K lines of `.script` across 500 files, of which **~82% is machine-generated** data-access code and ~18% is hand-written routing/AI/server logic, fronted by a 40-file plain-JavaScript UI and shipped through a genuinely well-engineered Cloud Build canary pipeline. The backend *design* is sound and surprisingly disciplined — endpoints are centralized, tenant isolation is consistent, naming is coherent, and the 175 route modules are ~85–90% uniform, so learning one teaches the rest.

The weaknesses are not in the design but in **everything around it**: a bespoke single-maintainer code-generation toolchain the whole app compiles through, a museum of decade-old JARs still on the classpath, a large backlog of *honesty* debt (writes that have historically returned `200 OK` while losing data), a copy-paste front-end with no shared layer, ~1.5 GB of dead legacy build trees, security-posture gaps inappropriate for a HIPAA system (wildcard CORS, partial RBAC), and a **bus factor of effectively one human** with critical operational knowledge living in agent-memory notes rather than durable runbooks.

**The encouraging trend:** the most dangerous defect — a data layer that silently swallowed SQL failures — has been systematically addressed at the toolchain level (the `jac2026.1` / JACJEO release), `JAC_ERROR_MODE=STRICT` is set in the deploy environment, and the deploy pipeline is the strongest part of the whole system. This is a codebase actively being hardened, not one rotting.

### Scorecard

| # | Dimension | Grade | One-line verdict |
|---|-----------|:-----:|------------------|
| 1 | **Structure & Modularity** | **C+** | Sound modular spine; buried under ~1.5 GB dead weight, a god-file, and an ungroomed tree |
| 2 | **JAC Compliance** | **B−** | Faithful to the rules that matter; held back by raw-SQL drift and the (now-mitigated) honesty problem |
| 3 | **Maintainability** | **C+** | Strong conventions and a real on-ramp; sabotaged by *silent* failure modes and tribal knowledge |
| 4 | **Production Readiness** | **C+** | Excellent deploy safety + connection resilience; gaps in CORS, RBAC, audit reliability, observability |
| 5 | **Sustainability** | **C−** | A one-maintainer bespoke compiler + JAR museum + bus-factor-of-one is the structural risk |
| | **OVERALL** | **C+** | Conditionally production-ready for a controlled customer base; not yet safe for a fresh team to inherit |

### The five things to fix first (cross-cutting)

1. **Finish the data-honesty work** — flip STRICT cleanly after a zero-WARN burn-in, then drive the 232 unchecked write call-sites down and remove the remaining routes that leak raw SQL into responses. *(Correctness + HIPAA.)*
2. **Lock down CORS** — replace `Access-Control-Allow-Origin: *` (in ~104 files) with an origin allowlist on token-authenticated PHI endpoints.
3. **Make the audit trail reliable** — the HIPAA audit writes are wrapped in empty `catch{}` over non-throwing CRUD and can silently drop entries.
4. **Make `/api/health` actually probe the DB** — at audit time it returned `healthy` hardcoded and was blind to the exact connection death it was built to survive. *(Done 2026-06-23: MR7 M7-73, live build 2048.)*
5. **De-risk the bus factor** — promote the operational landmines out of agent-memory into committed runbooks, and write a JAC-toolchain design doc.

---

## 2. Dimension 1 — Structure & Modularity — **C+**

### What's good
- **Clean, enforced layering.** Endpoints live in `server/`, table access flows through generated `data/` CRUD, and the generated-vs-handwritten boundary is crisp and verifiable: **all 210 `data/*.script` carry a "Generated by Architect's Companion" banner; zero `util/` files do.**
- **Successful decomposition.** The "A2 router split" moved logic into **175 single-responsibility `util/<Domain>Routes.script` modules**, each exposing a uniform `register(server, contextPath, jsonHelper, jwtHelper, apiLogger, iScript)` the router calls.
- **Coherent naming triad.** `ClaimsRoutes.script` ↔ `CLAIMSCrud.script` ↔ `claims.js` ↔ `/api/...` — grep-by-name reliably lands you in the right file.

### What's wrong (evidence)
- **The router is a merge hotspot.** `server/ClaimsProcessingRouter.script` is **2,523 lines** of sequential `register()`/`println` pairs — every new endpoint edits this one file. The tell at audit time: a **5.2 MB orphan `ClaimsProcessingRouter.script.authbak`** left mid-edit beside the 184 KB live file. *(Update 2026-06-23: that `.authbak` orphan has since been deleted — M7-77, commit 2057fc914.)*
- **A god-file.** `ai/copilot/CopilotOrchestrator.script` is **22,475 lines / 1.5 MB** — an order of magnitude larger than anything else, with little commensurate test coverage.
- **~1.5 GB of dead weight.** Legacy toolchains `jacBuild8` (427 MB), `jacBuild13` (371 MB), `jacBuild23` (755 MB) are all checked in; only `jacBuild24` is active (and it bundles **three** JDKs).
- **Ungroomed tree.** **345 `.bak` + 318 `.new`** regen byproducts committed under `data/`; a **5.8 MB `node_modules/`** committed inside app source.
- **No shared front-end layer.** 28 of 40 UI files independently define their own fetch/auth; cache-busting is hand-bumped `?v=` tokens (the documented "overlay cache-bust gap").

### Path to A
1. **Generate the router, don't hand-maintain it.** Replace the 2,523-line manual dispatch list with a generated registration table (the module list already exists in `phase0.ps1`), eliminating the #1 merge hotspot. *(The `.authbak` orphan has already been deleted — M7-77.)*
2. **Evict dead weight from the repo.** Remove `jacBuild8/13/23` (archive to cold storage), gitignore `data/*.bak`/`*.new` and `node_modules/`, and collapse `jacBuild24`'s three bundled JDKs to one. This alone shrinks the working tree by >2 GB.
3. **Break up the two god-files.** Decompose `CopilotOrchestrator.script` into cohesive units; split the 7–8K-line UI files (`practice-ehr.js`, `kanban.js`) along feature seams.
4. **Introduce one shared front-end module** (`ui/public/js/api.js`) for fetch/auth/token/401-handling and migrate all 40 pages to it.
5. **Add a structure lint** to CI that fails on new committed `.bak/.new`, new `node_modules`, or a UI file exceeding a LOC ceiling.

---

## 3. Dimension 2 — JAC Compliance — **B−**

*Audited against the six Architecture Rules + the MR4-CRUD-WRITE-UNCHECKED-REPLY honesty rule in `CLAUDE.md`.*

### What's good
- **Rule 1 (endpoints centralized): clean.** All **175** registrations sit inside the single `HttpServer` block (`ClaimsProcessingRouter.script:384–1806`); the only other contexts are 5 framework handlers.
- **Rule 6 (tenant scope): strong.** `org_id` is sourced from the **validated JWT** (`RequestContext`), never the client. Reads and writes use ownership subqueries (e.g. `ClaimsRoutes` `PRACTICE_ID IN (SELECT id FROM practices WHERE org_id = '<orgId>')` with an `AND 1=0` fallback for unauthorized practices). **`setWhereClause` escaping is flawless across 694 call sites.**
- **Rule 5 (no hand-edited generated files): clean.** Changes arrive fleet-wide via regeneration (verified in git: full Crud/Read regen commits touching all 98 uniformly).

### What's wrong (evidence)
- **Raw-SQL drift (Rules 2/3).** **128 of ~175 route modules use raw `prepareStatement`**; the program's own MR4 table records **~1,191 raw-SQL sites** with strict "fully migrated" effectively **0** outside the Portal group. Sampling shows *most* surviving raw SQL is legitimately exceptional (analytics/transport/staging/mock), but the "generated CRUD for normal table access" target is aspirational, not actual — and the convention to mark exceptions with a `// raw-sql-exception:` comment is followed by **0 of 128** modules, so a reviewer can't distinguish sanctioned from shortcut. *(Update 2026-06-23: this is now an active program — AgentJAC's JAC9 raw-SQL elimination, founder directive "convert ALL expressible raw SQL to JAC; only DDL/health/introspection survive as marked sanctioned exceptions." Batches 1-3 have landed; remaining raw-SQL count is ~987, and residual sites are being classified + marked.)*
- **The honesty problem (was severe, now mitigated).** Generated `batchCreate*`/`uidUpdate*` historically swallowed `SQLException` and returned `2xx`. The ratchet baseline quantifies the exposure: **232 of 319 write call-sites (73%) still unchecked.** The burn-in proved the impact was real — it surfaced clinical notifications dropped for *weeks*, 5 audit writers persisting nothing, all green under tests because the swallow hid them. **This has been materially fixed**: all 98 CRUDs regenerated with a policy-gated throw + rollback, and `JAC_ERROR_MODE=STRICT` set live — failures now fail loud at the data layer.

### Path to A
1. **Complete the A5 conversion** of plain single-table CRUD still on raw SQL (e.g. `UsersRoutes`, `PatientRoutes` problem/allergy SELECTs, `AuthorizationsRoutes` single-row reads) to generated classes; leave only genuinely-exceptional raw SQL.
2. **Enforce the exception marker.** Require every surviving raw-SQL site to carry `// raw-sql-exception: <category>` and add a CI check that fails on an unmarked `prepareStatement`. This turns a paper rule into a mechanical one.
3. **Drive the unchecked-write count to ~0.** Lower the `check-write-reply-ratchet` baseline incrementally; fix `AuthorizationsRoutes` (the consistent outlier with zero reply-checks and hand-built error JSON).
4. **Complete J9.3 (clean STRICT flip after zero-WARN burn-in) and J9.4 (retire the injector patch layer)** — the two open tasks that close the honesty story at the toolchain level.

---

## 4. Dimension 3 — Maintainability & Onboarding — **C+**

*From the standpoint of a senior dev new to the app.*

### What's good
- **A real on-ramp exists.** `GettingStarted.md` (current, 2026-06-22) gives a 60-second mental model, build/run/test commands, a "where do I add X" table, the five JAC rules, and a worked example. `README.md` points to it.
- **Conventions are strong.** Sampling 7 route modules showed identical structure, error handling, CORS/auth idiom, and response-writer — **learning one teaches ~85–90% of the other 174.** Naming is coherent and discoverable.

### What's wrong (evidence)
- **Failure is *silent* — the newcomer's biggest hazard.** A build can **exit 0 while skipping files** (Windows ~32K command-line truncation in `phase0.ps1`), a **BOM kills the compiler**, a write can **return 200 while losing data**, and a forgotten **dirty-flag** (`setXUpdate(true)`) silently drops a field. These are failure modes a Java/Spring dev has no instinct for.
- **The build is a maze, not a button.** `bin/` holds **~250 scripts**; the one true sequence (`check-jac-architecture → phase0 → compile-router`, plus the regen path) is discoverable only via the doc. The primary `compile-router.bat` path points at one person's machine-local JDK/patched-jar (a vendored fallback exists but isn't the default), and the deepest onboarding link (a "build-bootstrap runbook") **dead-ends — the file doesn't exist.**
- **Doc rot.** Three docs report three different "current" build numbers (README #807, CLAUDE ~1552, BUILD-STATUS 1601); `DocumentationIndex.md` is stamped 2026-05-15 and points at a backlog that has since moved to the wiki. ~79 top-level `.md` files, many dated one-offs.
- **The generation indirection tax.** Maintainers edit `.script` that becomes `.java` they never see, must respect a marker-based merge model (`//$Section=...$Preserve=`), and must not touch multi-thousand-line generated CRUDs.
- **Copy-paste front-end.** `fetch(` appears **552** times, `localStorage.getItem('token')` **193** times across 40 files; any cross-cutting change is a 40-file edit.

### Path to A
1. **Make failures loud.** Fail the build non-zero on a skipped module, a BOM, or a compile error (the silent-success traps are the single biggest newcomer risk). This is the highest-leverage maintainability fix in the whole report.
2. **One build entry point.** Provide a single `build.ps1` (and `run`, `test`) that runs the correct phase sequence, uses the vendored toolchain by default, and prints the next step on failure. Demote the 250 `bin/` scripts behind it.
3. **Fix the docs to a single source of truth.** Delete/merge the stale build numbers (point everything at `GET /api/health`), write the missing build-bootstrap runbook, and archive the dated one-off `.md` files.
4. **Add the shared front-end API module** (same action as Structure #4) — removes the largest copy-paste burden.
5. **Write the missing architecture doc** (this document) and keep it current — the team itself flagged its absence.

---

## 5. Dimension 4 — Production Readiness & Operations — **C+**

### What's good — and it's genuinely good
- **Deploy safety is the strongest part of the system.** `pipeline/cloudbuild-deploy.yaml` is a real canary: lock → generate → compile → **deploy `--no-traffic --tag cand`** → **full characterization gate against the no-traffic URL** → **promote `update-traffic`** → release lock. A RED gate fails *before any traffic shift*. The env-wipe incident is fixed (`--update-env-vars`, never `--set-env-vars`); the shadow trap is structurally defused (`_RUN_SERVICE` defaults to `-shadow`); a heartbeated GCS lock serializes deploys.
- **The headline SPOF is well-mitigated.** `DbConnectionFactory` now does in-place reconnect, 25P02 transaction-heal, and *synchronized* reconnection (preventing the socket-leak storm), driven by a **5s daemon heartbeat** — a verifiable fix for the login-500 class.
- **Solid security primitives.** HS256 JWT with fail-fast on a missing/short secret; a `SecurityFilter` setting X-Frame-Options/nosniff/CSP/HSTS/`Cache-Control: no-store`; secrets fully externalized to Secret Manager; STRICT error mode set in deploy env.

### What's wrong (evidence)
- **CORS wildcard on PHI (HIGH) — being closed (M7-2).** At audit time `Access-Control-Allow-Origin: *` was hardcoded in **~104 route files**; because auth is a Bearer token (not a cookie), any web origin could `fetch()` PHI with an obtained token. *(Update 2026-06-23: MR7 M7-2 centralized CORS behind `util/CorsHelper` and enabled an `ALLOWED_ORIGINS` allowlist in the deploy env — commits d808f667a / b7b92bf99; deploying and live-safe. The current deploy gate is RED 196/197 only on portal self-registration TEST-DATA drift, not CORS or any code regression.)*
- **RBAC is partial (HIGH).** The prod flag is ON, but only **~57 sites across 37 of ~140 route files** actually call a permission check — authentication is universal, fine-grained authorization is not. Two divergent permission-string matrices (`claims:read` vs `claims.view`) are a latent correctness risk.
- **`/api/health` was blind — now fixed (M7-73).** At audit time it returned `status:"healthy"` **hardcoded — it did not probe the DB** — so the endpoint built to survive connection death couldn't reveal it. *(Update 2026-06-23: MR7 M7-73 wired the DB probe into `/api/health`; it is LIVE+VERIFIED in prod build 2048 with the db field live — commit 7bd9b1ce7.)*
- **The audit trail can silently drop entries.** **69 `batchCreateAUDIT_LOG` sites** are each wrapped in empty `catch(Exception){}` over non-throwing CRUD, and none check the reply error — a direct HIPAA §164.312(b) concern. IDs use `System.nanoTime()` (collidable); the async OpenSearch path is dead code.
- **Residual SQL leaks — closed at named sites (M7-13).** At audit time several routes still concatenated raw `getError().getText()` (which embeds the failing INSERT/UPDATE + bound values) into responses (`ManualPaymentsRoutes:126`, `ClaimLinesRoutes:211`, `PatientInsurancesRoutes:290`, ...). *(Update 2026-06-23: MR7 M7-13 closed all raw `getText()` client leaks across the named worst-offender sites — 9 sites, commits 4862a35c0 / d694046b6 / fb7db7287; remaining `getText()` uses audited safe. Central `JsonHelper.error` sanitization is still the durable fix so no future route can leak.)*
- **`PORTAL_TEST_MODE=1` is live in prod** (returns verification codes inline for test addresses) — domain-scoped, but test plumbing that should be off.

### Path to A
1. **CORS allowlist** — route all responses through one `addCorsHeaders(ALLOWED_ORIGINS)` helper; delete the 104 wildcard literals.
2. **Make the audit trail reliable** — have audit writes throw/retry on failure (or write to a durable queue), check the reply error, and use a collision-free ID + tamper-evident chaining. Verify every PHI endpoint actually logs.
3. **Wire `/api/health` to `HealthCheckService`** so it probes the DB (and surfaces the heartbeat state).
4. **Universalize error sanitization** — make `JsonHelper.error` strip SQL/bound-values centrally so no route can leak; remove the remaining raw `getText()` concatenations.
5. **Finish RBAC** — enforce a permission check on every state-changing and PHI-read route; unify the permission-string matrix. Turn off `PORTAL_TEST_MODE` in prod.
6. **Add error aggregation + request-ID correlation** (Cloud Error Reporting + `request_id` in the stdout line and a response header) and a post-promote smoke with auto-rollback.

---

## 6. Dimension 5 — Sustainability, Tech Debt & Quality — **C−**

### What's good
- **The honesty defect is being retired methodically.** `jac2026.1` (JACJEO) converted "the data layer lies about SQL failures" from open to mostly-fixed, shipped behind a golden-output gate; LOG burn-in already caught **5 previously-silent production bug classes**.
- **The test culture fights fingerprint theater.** `uat-characterize.ps1` (~143 scenarios) genuinely exercises the RCM money path (claims/ERA/denials/payments/eligibility/scrubbing); the **B7 ratchet** *fails the build if string-match verifier files grow*, forcing behavioral coverage; the write-reply ratchet ratchets data-honesty. This is unusually mature.

### What's wrong (evidence)
- **A bespoke single-maintainer compiler underpins everything.** `Script.java` (1,659) / `ScriptWriter.java` (1,102) / `Merge.java` (904) — the whole 630K-LOC app compiles through it. `jacBuild24/source` has **39 commits in its entire history, one author**, and was effectively frozen except the 2026-06-12 JACJEO burst. Documented quirks: the 64KB emitter ceiling (CLAIMS), BOM sensitivity, exit-0-on-error, regen fragility. Pinned to bundled JDK 24 — **moving past JDK 24 is an unscheduled, expert-only project** (the Xerces `AbstractMethodError` episode is a preview).
- **A JAR museum on the classpath.** Modern core (Jetty 12.1.2, Postgres 42.7.4, JDK 24) wrapped in **Xerces 2.9.0 (2007, known-broken), Axis 1.x SOAP (~2006, CVE-laden), Oracle ojdbc14 (~2004), mysql-connector 5.1.7 (2008)** — vendored as directories, invisible to any dependency scanner.
- **~1:1 firefighting-to-feature ratio** in recent git history, with repeated "fix-the-fix", regen-breakage, and two off-master `build.0` prod reverts.
- **Bus factor of effectively one.** All recent commits are authored by the founder; multiple AI agents commit under that single identity. Critical operational knowledge (BOM traps, connection self-heal, env-wipe incident, shadow default) lives in **harness-bound agent-memory notes**, not team-readable runbooks.
- **Quality drag:** ~1.5 GB dead build trees, 663 committed `.bak/.new`, the 22K-line orchestrator.

### Path to A
1. **De-risk the toolchain.** Write a `ScriptWriter`/`Merge` design doc (the emitter state machine, the marker model, the known limits); add unit tests + a golden-output regression suite around the generator; land the J6.5 64KB-ceiling fix so no future wide table can break the build.
2. **Plan the JDK-past-24 path** explicitly (validate the emitter + emitted code on the next LTS) rather than waiting for it to break.
3. **Purge the JAR museum.** Remove Xerces/Axis/ojdbc14/mysql-5.1 from the classpath (the app already avoids them by discipline); adopt a dependency manifest so currency is scannable.
4. **Add coverage instrumentation** (line/branch on the hand-written `util/`/`ai/`/`server/` surface) and build the missing harnesses: 837 submission + 835/ERA ingestion against simulated payer responses, and behavioral coverage for the AI/copilot surface.
5. **Raise the bus factor.** Promote the agent-memory operational notes into committed runbooks; document the deploy/rollback and incident playbooks in-repo; ensure a second human can run a deploy unaided.
6. **Clean the tree** (same actions as Structure #2) — dead trees, regen artifacts, the god-file.

---

## 7. Top Cross-Cutting Risks (ranked)

| # | Risk | Severity | Why it matters | Primary fix |
|---|------|:--------:|----------------|-------------|
| 1 | Bus factor of one + bespoke toolchain | **Critical** | A fresh team could not safely inherit this today | Toolchain design doc + runbooks + 2nd-operator drill |
| 2 | Data-honesty tail (232 unchecked writes, SQL leaks) | **High** | Silent data loss / PHI in error bodies | Finish STRICT burn-in, drive unchecked → 0, central sanitization |
| 3 | Wildcard CORS on token-auth PHI | **High** | Cross-origin PHI exfiltration with a stolen token | Origin allowlist |
| 4 | Silently-droppable audit trail | **High** | HIPAA §164.312(b) audit integrity | Throwing/queued audit writes + reply checks |
| 5 | Blind `/api/health` *(RESOLVED 2026-06-23, M7-73, build 2048)* | ~~Medium~~ | Can't diagnose the connection death it survives | ~~Wire `HealthCheckService`~~ Done — DB probe live |
| 6 | Partial RBAC | **Medium** | Authn ≠ authz; under-gated routes | Permission check on every PHI/state route |
| 7 | Silent build failures | **Medium** | Newcomer ships broken artifacts unknowingly | Fail-loud build |
| 8 | JAR museum + JDK-24 pin | **Medium** | Latent runtime traps + scan red flags | Purge old jars, plan JDK upgrade |

---

## 8. Prioritized Remediation Roadmap

**Phase 0 — Safety & compliance (do first; mostly finishable, not rewrites)**
- Lock down CORS to an allowlist (Dim 4 #1)
- Make the audit trail reliable (Dim 4 #2)
- Central error sanitization + remove raw-SQL leak routes (Dim 4 #4)
- ~~Wire `/api/health` to probe the DB (Dim 4 #3)~~ DONE 2026-06-23 (M7-73, live build 2048)
- Turn off `PORTAL_TEST_MODE` in prod
- Finish J9.3 clean STRICT flip + drive unchecked writes down (Dim 2 #3, Dim 5 honesty)

**Phase 1 — Maintainability & newcomer safety**
- Fail-loud build + single `build.ps1` entry point (Dim 3 #1–2)
- Shared front-end API module (Dim 1 #4 / Dim 3 #4)
- Doc single-source-of-truth + bootstrap runbook (Dim 3 #3)
- Promote agent-memory landmines into committed runbooks (Dim 5 #5)

**Phase 2 — Structure & sustainability**
- Generate the router; delete `.authbak` (Dim 1 #1)
- Evict dead build trees, gitignore regen artifacts/`node_modules` (Dim 1 #2)
- Purge the JAR museum + dependency manifest (Dim 5 #3)
- Finish A5 raw-SQL conversion + enforce exception markers (Dim 2 #1–2)
- Toolchain design doc + generator tests + J6.5 ceiling fix (Dim 5 #1)

**Phase 3 — Depth & longevity**
- Break up the god-files (Dim 1 #3)
- Finish RBAC + unify permission matrix (Dim 4 #5)
- Coverage instrumentation + payer-integration harnesses (Dim 5 #4)
- Error aggregation + request-ID correlation + post-promote auto-rollback (Dim 4 #6)
- Plan the JDK-past-24 upgrade (Dim 5 #2)

---

## 9. Verdict for an Inheriting Senior Developer

You are inheriting a **well-conceived, generation-driven monolith executed in a repo that has never been groomed.** The backend bones are good and the deploy pipeline is better than most teams ever build. You will be productive in a **day** for reading and small route edits, a **week** to safely add a table/endpoint without tripping a silent-failure trap, and a **month** before you can confidently touch the JAC toolchain, the regen flow, or a cloud deploy — because that knowledge is fragmented across a sprawling wiki, append-only logs, and off-repo memory.

What will frustrate you is **silence**: builds that exit 0 while skipping files, writes that return 200 while losing data, a BOM that kills compilation with no clear error. The single highest-leverage thing the team can do for the next maintainer is to **make every one of those failures loud** — and to write down, in the repo, the landmines that currently live only in one operator's head.

This is a **C+ system on a clearly upward trajectory.** None of the Phase 0/1 items are architectural rewrites; they are finishable hardening tasks. Done in order, they take the platform from "safe for a controlled customer base while its author is present" to "safe for a fresh team to own and scale."

---

*Assessment compiled from five parallel evidence-gathering passes (structure/metrics, JAC compliance, maintainability/onboarding, production readiness/ops, sustainability/tech-debt). Grades reflect the state as audited at HEAD 2026-06-22 (local build counter then ~1609; the live prod build at that time was higher — `GET /api/health` is the source of truth, not the local counter). As of the 2026-06-23 truth-pass the live prod build is ~2048 and several Phase 0 items have shipped (see the dated inline updates: M7-73 health probe, M7-13 SQL-leak closure, M7-2 CORS allowlist, M7-77 `.authbak` delete). Re-run after the remaining Phase 0/1 items to re-grade.*

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Verified the platform/architecture framing against current truth: still a single-service JAC monolith on Google Cloud Run + Cloud SQL Postgres, hermetic Cloud Build canary deploy, STRICT honesty work in flight. The audit's evidence and grading remain valid as a point-in-time (HEAD 2026-06-22) record; this remains the evidence/grading companion to MR7.
- Corrected drift where Phase-0 items have since shipped under MR7 (verified by git log + repo): `/api/health` DB probe now LIVE (M7-73, build 2048); raw `getText()` SQL-leak closure landed at named sites (M7-13); CORS centralized behind `util/CorsHelper` + `ALLOWED_ORIGINS` allowlist enabled and deploying live-safe (M7-2); the 5.2 MB `ClaimsProcessingRouter.script.authbak` orphan deleted (M7-77, confirmed gone on disk); JAC9 raw-SQL elimination program noted active with ~987 remaining.
- Clarified the stale build-number footer: the ~1609 figure is the LOCAL build counter (now 1618 in build-manifest.json, generatedAt 2026-06-23), NOT the live prod build (~2048). Pointed the doc at `GET /api/health` as the source of truth and refreshed the date header to note the 2026-06-23 review.
- Flag for founder: the deploy gate is currently RED 196/197 due to portal self-registration TEST-DATA drift (fixed `uat-portal-fixed` account drifted to DB status active), not a code regression — live prod is safe; noted inline. No grades were re-scored (the audit explicitly says re-run to re-grade); a fresh full re-grade pass is warranted once the remaining Phase 0 items close.
