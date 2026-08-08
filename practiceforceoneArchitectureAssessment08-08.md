# PracticeForceOne Architecture Assessment — 2026-08-08

**AgentARCH.** Requested by the founder post-visit: review the codebase against the established
architecture rules (CLAUDE.md Architecture Rules, the platform North Star, the sanctioned
raw-SQL register, the governance directive, ADR-009, and the rulings register), grade it, and
list every place the architecture was not followed. Every figure below was **measured this
morning by running the codified instruments** — not asserted from memory. Prior assessment:
[PracticeForceOneArchAsses7-26-2026](PracticeForceOneArchAsses7-26-2026).

**Context of record:** live build 2209 (`7117811b`), healthy; all guardrail instruments run
against working tree at `5a83e50a6`.

---

## OVERALL GRADE: B

The structural spine is excellent and *proven by instruments that run on every deploy*: zero
forbidden layers, zero non-JAC SQL access paths, 100% write-reply honesty, full generated-data
coverage, and a router that is pure registration (468 modules; the only inline contexts are
static serving and `/health`). What pulls the grade down is not structure but **security posture
breadth** (188 of 196 static route modules still authenticate nothing — the single dominant
exception in the platform) and **raw-SQL containment** (3,057 sites, most excused by real
generator gaps, but with 106 immediately-convertible sites idle and the marker convention at
~9% adoption).

| Dimension | Grade | One-line evidence |
|---|---|---|
| Structural purity (layers / router / CRUD spine) | **A** | `check-jac-architecture`: 0 failures, 0 warnings; forbidden layers absent; 468 registrations, 4 sanctioned infra contexts |
| Write honesty (reply-checked CRUD) | **A** | `check-write-reply-ratchet`: 383 writes, 311 checked + 72 acknowledged, **0 unchecked (100%)** |
| Generated-data integrity | **A** | `check-generated-data`: PASS — every canonical XML table has generated scripts |
| Governance instruments & registries | **A-** | Static-ratchets run IN the cloud lane (verified in build logs); router↔module registry bidirectional; drift register + rulings current. Where-clause ratchet still WARN-only |
| Auditability | **A-** | Enterprise Patient Audit live + 21/21 proven; DB-enforced immutability; honest §27 coverage registry. Spread beyond the slice not started |
| Tenant isolation | **B** | Core surfaces org-scoped; ledger fixed; but unauth modules also trust caller `practiceId`, and 7 newly-gated modules await `ownsPractice` |
| SQL-injection hygiene (M7-3 where-clause) | **B+** | Ratchet WARN: review-class concat sites grew **153 → 155** (+2, this week) |
| Raw-SQL containment (Unified Persistence Contract) | **C+** | 3,057 raw sites; 85% excused by measured generator gaps; **106 convertible-now sites idle**; SANCTIONED-RAW markers on only 265 sites |
| Route security (deny-by-default directive) | **D** | **188 of 196 static `register(server)` modules have zero authentication.** RouteGuard exists, is proven live, and is adopted by 8 |

---

## EXCEPTIONS — where the architecture was not followed

Ordered by severity. Each names the rule, the measured evidence, and the owner.

### E1 — 188 unauthenticated route modules (rule: deny-by-default routes; governance directive 2026-07-31) — SEVERITY: HIGH
Measured this morning: 196 modules register static handlers (`register(HttpServer server)`);
**8 authenticate** (the patient-ledger fix + the seven PHI routes ARCH closed 08-07:
rx-refills, telehealth, telemedicine, radiology-results, patient-documents,
medication-reconciliation, clinical-pharmacy — all control-pair-proven 401 on live 2209);
**188 do not**. Auth in this codebase is per-route and unauthenticated *by omission* — these
are mostly specialty modules, and the 2026-07-31 live probe proved the class is reachable, not
theoretical. The fix is mechanical and proven (`RouteGuard.require`, two lines per handler,
fail-closed, single process-wide validator). What is missing is a systematic sweep + a ratchet
that FAILS on any new `register(server)` module without a guard. **Owner: ARCH (sweep program +
ratchet); every lane for its own modules.**

### E2 — Where-clause concat sites grew 153 → 155 (rule: M7-3 — SqlSafe.lit()/inline escape on every interpolated setWhereClause) — SEVERITY: MEDIUM
`check-where-clause-ratchet`: +1 in `ClinicalRoutes`, +1 in `WorkflowBoardRoutes`, both landed
this week. Non-blocking because the ratchet is WARN-only. **Recommendation: flip
`DEPLOY_ENFORCE_WHERE_CLAUSE=1` after converting the two new sites** — a ratchet that only
warns is how 153 baseline sites accumulated. **Owner: the two committing lanes for the sites;
ARCH for the enforce flip (founder ack requested).**

### E3 — 106 convertible raw-SQL sites idle (rule: generated CRUD for normal table access; A5 program) — SEVERITY: MEDIUM
`classify-raw-sql`: of 3,057 `prepareStatement` sites, 106 are **convertible today** (generated
table exists, simple statement): `practices` ×36, `dynamic_forms_configuration` ×11,
`patients` ×10, `clinical_orders` ×5… The A5 conversion program has not moved since ~07-26.
Not drift — stall. **Owner: per-domain lanes under the A0 characterization gate.**

### E4 — SANCTIONED-RAW marker adoption ~9% (rule: every sanctioned raw site carries a category marker) — SEVERITY: MEDIUM
265 sites carry `// SANCTIONED RAW`; the classifier separately excuses ~2,600 by static
analysis (1,309 COMPLEX awaiting View emission, 1,292 NEEDS-TABLE, 63 transactional). The
convention says the *site* declares its category; today the classifier infers what the code
should state. Consequence: the rule is unauditable at the file level. **Owner: fleet-wide,
opportunistic (mark on touch); ARCH tracks the count each assessment.**

### E5 — The generator gap IS the majority of raw SQL (rule: Unified Persistence Contract) — SEVERITY: MEDIUM (roadmap, not misbehavior)
1,309 sites need JOIN/aggregate emission the generator does not have (`jac2026.2` J3 View
emission); 1,292 reference tables absent from the generated layer (top: `telehealth_sessions`,
`patient_check_ins`, `clinical_notes`, `waitlist_entries`, `portal_message_threads`…). 85% of
raw SQL exists because the platform cannot yet express the query — the honest statement is
that the persistence contract is aspirational for these classes until the generator grows.
**Owner: AgentJAC/AgentDB (generator roadmap); ARCH keeps this list the roadmap's input.**

### E6 — Newly-gated modules still trust caller-supplied practiceId (rule: tenant scope on every read/write) — SEVERITY: MEDIUM
The seven 08-07-gated PHI modules authenticate but scope by the caller's `practiceId`
parameter. RouteGuard's own doc names this the second half (`ownsPractice`). Authenticated
org members could read across practices within reachable data. **Owner: ARCH (queued, next
after this assessment).** The same flaw exists across most of the 188 E1 modules.

### E7 — Payments SANDBOX/LIVE preconditions open (rule: payments directive §§8/12/34 + PCI review 08-08) — SEVERITY: MEDIUM (gate, not defect)
The mock-phase implementation PASSED PCI architecture review (no PAN/CVV columns anywhere,
DB-enforced idempotency, one-transaction exactly-once posting, fail-closed webhook). Four
conditions gate real money: `PAYMENTS_WEBHOOK_SECRET` in both env lists + signed-payload
verification; `WebhooksClearinghouseRoutes` fail-OPEN fix (claimed by CF); RbacRouteMap rows
`/pos` + `/patient-ledger` (claimed by CF); standing SAQ-A scope ruling (no card-entry
screens, ever). **Owner: CF (2 items), platform env (1), ARCH (standing ruling).**

### E8 — Audit coverage beyond the §32 slice not started (rule: audit directive §27 — coverage is proven, never assumed) — SEVERITY: LOW-MEDIUM (honest, registered)
Registration/scheduling/encounters/problems/vitals are wired and live-proven (21/21).
Insurance, medications, allergies, documents, portal (actor=PATIENT), inference
(actor=AGENT), payments-financial are NOT STARTED and say so in the registry. Not drift —
the registry doing its job. **Owner: AgentInfrastructure (mission owner) delegating lanes.**

### E9 — Static-handler modules bypass request observability — SEVERITY: LOW
The 196 static modules also skip `ApiLogger`/`logCtx`, so their requests are invisible to the
api_request_log stream that instrumented modules feed. Fold into the E1 sweep (RouteGuard
could grow an optional logging arm). **Owner: ARCH with the E1 program.**

---

## What is BETTER than the last assessment (7-26)

- **Write honesty reached 100%** (was the M7-61 finding class; now 0 unchecked with a hard
  baseline ceiling).
- **Static ratchets now run inside the cloud lane** (the 07-28 "every ungated ratchet drifted"
  hazard is structurally closed — verified as Step #8 in yesterday's build logs).
- **Auditability went from method-level pings to field-level evidence** with DB-enforced
  immutability, reversal with conflict protection, and a live 21/21 behavioral proof.
- **Router discipline held under pressure**: 461 → 468 modules with zero new inline endpoints
  through the highest-traffic deploy day on record (five lanes, ~10 builds).
- **Route-auth cohort finally has a proven closure template** (8 modules armed, control-pair
  evidence) after sitting as a P0 since 07-31.

## Recommendations (in order)

1. **E1 sweep as a program**: batch-apply RouteGuard to the 188 (mechanical, ~2 lines each,
   the template is proven), THEN add the ratchet: new `register(server)` module without
   `RouteGuard.require` = hard fail. This single program moves the overall grade to A-.
2. **Flip the where-clause ratchet to enforce** after converting the two new sites (E2).
3. **Restart A5 with the 106-list** (E3), practices ×36 first.
4. Generator roadmap commitment for View emission + top NEEDS-TABLE adoptions (E5) — this is
   what makes the Unified Persistence Contract true rather than aspirational.
5. Hold the payments SANDBOX gate (E7) — no real-money adapter until all four conditions clear.

*Instruments run for this assessment: `check-jac-architecture.ps1` · `check-generated-data.ps1`
· `check-write-reply-ratchet.ps1` · `check-where-clause-ratchet.ps1` · `classify-raw-sql.ps1` ·
route-auth census (grep over `register(HttpServer server)` vs auth references) · router context
census. Reproduce any number by re-running them.*
