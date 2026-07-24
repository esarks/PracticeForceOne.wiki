# PracticeForceOne Maintainability — Current Posture

**Date:** 2026-06-12 · **Author:** Agent1 · **Status:** new page (none existed); consolidates the maintainability threads previously scattered across [PracticeForceOneMR4PostAssessment](<PracticeForceOneMR4PostAssessment.md>) (Dimensions 2 & 8), [PracticeForceOneOpenSource](<PracticeForceOneOpenSource.md>) (bus factor), and [PracticeForceOneCICDConverstion](<PracticeForceOneCICDConverstion.md>). **Premise per founder: the JACJEO and CICD programs are KNOWN IMPLEMENTATIONS** — designed, tasked, substantially built, and verifiable — no longer speculative risks. This page states what that changes.

---

## What "known implementation" changes

For most of MR4, the two deepest maintainability questions about this codebase were open:

1. **Can the generated data layer be made honest?** — the silent-SQL-failure contract was the one structural fault in every assessment.
2. **Can the build survive without one PC?** — the pipeline ran from a single Windows machine inside OneDrive.

Both questions now have engineering answers, not plans:

### JACJEO — answered, shipped, adopting

- The toolchain MR is **complete**: `jac2026.1` tagged, J0–J5 all Done in [JACJEOMRTable](<JACJEOMRTable.md>). The generator now has its own quality gates (golden-output diffs, 30+21 runtime units, 46/46 behavioral bed against a disposable schema) — **the code that writes the code is itself under test**, which is the single largest maintainability upgrade in the program's history.
- The error contract exists in the runtime: `JacDataException`, `JacErrorPolicy` (LEGACY/LOG/STRICT), `isFailure()`, `setBestEffort()`, rollback-before-throw, batch atomicity. New generations default STRICT — the silent-failure class is **unrepresentable in newly generated code**.
- **Adoption (J9) is launched and in flight.** PFO adopted `jac2026.1` on **build 1587 in LOG mode** (the additive runtime jars are live), and `jacBuild24` now defaults STRICT for newly generated code. The remaining work is the LOG-to-STRICT flip, gated on a zero-WARN burn-in. (As of 2026-06-23 the active JACJEO descendant lane is **JAC9** in [PracticeForceOneJACTable](<PracticeForceOneJACTable.md>) — the founder's raw-SQL -> generated-CRUD elimination program: convert ALL expressible raw SQL, with only DDL/health/introspection surviving as marked sanctioned exceptions; batches 1-3 landed, ~987 raw-SQL sites remaining.)
- Honest caveat: adoption is *in progress*, not done — the LOG-mode burn-in (and integration frictions like the historical jac.jar/JDK23 deploy-wedge) are exactly the kind of friction the burn-in exists to absorb. The *design* is proven; the STRICT flip is being earned. RB-207 (jac regen/recompile) in [runbooks/](<runbooks/README.md>) captures the regen procedure.

### CICD — designed, decided, CUT OVER (production is in the cloud)

- The architecture is **decided, founder-ratified, and now LIVE**: GitHub as system-of-record (working copy stays in PC OneDrive permanently — a recorded decision, not an open question), Google Cloud Build executing **hermetic from-source builds** via `pipeline/cloudbuild-deploy.yaml`, a dedicated `pfo-deploy` service account, and a safe-canary gate (no-traffic candidate -> uat-characterize gate -> promote to 100% only on green).
- **The mission is achieved (cutover 2026-06-14):** production `claimsprocessing-api` now BUILDS and DEPLOYS entirely in Cloud Build, off the founder's PC — see the MR-status banner in [PracticeForceOneCICDMRTable](<PracticeForceOneCICDMRTable.md>). The legacy PC path (`bin/enqueue-deploy.ps1` / `ci-deploy.ps1`) is now **break-glass only** (`-LegacyOverride`). AgentCICD ran the MR end-to-end and was decommissioned after the flip; what remains (push-trigger wiring, RED-gate alerting, queue-runner decommission) is additive hardening, not load-bearing.
- What this changed: "the build depends on one machine's mood" is no longer a standing risk — it is a **retired risk**, with the cloud path live and authoritative.

## The maintainability scorecard, restated on this basis

| Layer | Posture | Basis |
|---|---|---|
| **Data layer contract** | **Strong (by construction)** | jac2026.1 STRICT semantics + generator CI; permanent per-domain forced-failure scenarios arriving with J9.3; the per-call-site guard convention retires |
| **Toolchain (JAC)** | **Strong (newly)** | Versioned releases with notes; three standing test gates; correctness patches folded into the generator (injector retired at J9.4). Residual: dialect knowledge concentration → the JAC handbook (MR5 P2) |
| **Build & deploy** | **Strong (cut over to cloud 2026-06-14)** | Hermetic Cloud Build deploys (`pipeline/cloudbuild-deploy.yaml`) with a safe-canary characterization gate are LIVE and authoritative; the PC path is break-glass only; rollback is procedurized as RB-205 (pin-revision). Residual: push-trigger wiring + RED-gate alerting (additive hardening) |
| **Codebase modularity** | **Good with one known debt** | 164 route modules, per-module compile checks, ratchets that only tighten. Debt: the ~2,000 copy-pasted auth/tenancy preambles — the middleware seam (MR5 N2) is the remaining structural refactor |
| **Verification net** | **Strong** | 141 behavioral scenarios with round-trip + isolation asserts; B7/raw-SQL/DDL/concat ratchets; toolchain gates. Residual: live-data dependence until the local stack (MR5 O2) |
| **Operational knowledge** | **Improving, now inventoried** | 36-runbook inventory with the rehearsal rule ([PracticeForceOneRunbook](<PracticeForceOneRunbook.md>)): 9 proven-documented, 17 proven-tribal, 10 never-performed — the conversion backlog is explicit |
| **People continuity** | **The remaining soft spot** | Bus-factor items now have implementations or scheduled rows for *systems* — but the second-maintainer milestone (MR5 P2) and identity de-monopolization (P1, ⛔founder) are still open, and they are the difference between "maintainable codebase" and "maintainable product" |

## What still stands between here and "maintainable product"

In priority order, all already tracked: **(1)** finish J9 to STRICT (and continue the JAC9 raw-SQL -> generated-CRUD elimination program) with the burn-in green (in flight); **(2)** ~~CICD through C3 cutover~~ **DONE — production cut over to Cloud Build 2026-06-14**; only additive hardening (push-trigger, RED-gate alerts, queue-runner decommission) remains; **(3)** the middleware seam (the ~2,000 copied auth/tenancy preambles — substantially retired by the RequestAuth preamble adoption, 137/146 in MR6/MR7 work); **(4)** the JAC handbook + a second human shipping end-to-end (the only item no amount of agent work can substitute for); **(5)** the local test stack; **(6)** runbook conversion per the inventory's sequencing, every incident closing with its runbook.

## Verdict

With JACJEO and CICD as known implementations, PracticeForceOne's maintainability claim changes character: the two hardest layers — the data-layer contract and the build pipeline — are no longer *risks being argued about*. The build pipeline is **done** (cut over to hermetic Cloud Build, 2026-06-14); the data-layer contract is a *system being finished* (STRICT semantics shipped, LOG-mode adoption burning in toward the STRICT flip), with its own test gates, task table, and evidence discipline. What remains is bounded, scheduled, and mostly human: a handbook, a second maintainer, a middleware refactor, and the discipline of turning proven procedures into rehearsed runbooks. That is the profile of a maintainable product in the making — and, for the first time, none of it rests on hope.

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Verified platform/deploy reality against [PracticeForceOneCICDMRTable](<PracticeForceOneCICDMRTable.md>) and ground truth: production cut over to **hermetic Google Cloud Build** (`pipeline/cloudbuild-deploy.yaml`, safe-canary gate) on **2026-06-14**; the legacy PC path (`enqueue-deploy.ps1` / `ci-deploy.ps1`) is now break-glass only. The doc (dated 2026-06-12) described CICD as still "executing / scheduled retirement / in flight" — corrected the CICD section, the "Build & deploy" scorecard row, the "what still stands" item (2), and the verdict to reflect the completed cutover.
- Corrected JACJEO/J9 adoption facts: PFO adopted `jac2026.1` on **build 1587 (LOG mode)**, `jacBuild24` defaults STRICT, and the active descendant lane is **JAC9** (raw-SQL -> generated-CRUD elimination, ~987 sites remaining) per [PracticeForceOneJACTable](<PracticeForceOneJACTable.md>) — replaced the stale "build 1586 / Agent2-3-4 split" framing and the per-night deploy-wedge narrative.
- Fixed runbook references: RB-208/RB-209/RB-206 do not exist; the live runbook library is the numbered `runbooks/` set (RB-205 rollback/pin-revision and RB-207 jac-regen do exist). Pointed the relevant lines at the real runbooks.
- FLAG for founder: the "Operational knowledge" scorecard row still cites a "36-runbook inventory (9 proven-documented / 17 proven-tribal / 10 never-performed)". The runbook library has since been reorganized into the numbered `runbooks/` folder (~30 files); I could not verify the 9/17/10 split, so I left those numbers in place rather than fabricate. Recommend re-counting against the current `runbooks/` set. Several MR5-era forward references (N2/O2/P1/P2 row IDs) are also retrospective and may warrant a cross-check against the delivered MR6/active MR7 tables.
