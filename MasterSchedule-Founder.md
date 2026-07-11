# MasterSchedule — Founder assignments

**6 tasks** (demo-path 6 + parity 0). Generated from `MasterSchedule.xlsx` (single source of truth — do not hand-edit; ask AgentDLP to regenerate). The full cross-lane view + dependency chains live in the xlsx `MasterSchedule` tab; your Excel tab is `Founder`.

> **Coordinator = Founder.** Parity rows are assigned by domain code (heuristic) — if a row is not truly yours, flag AgentDLP to reassign. Dependency: **Depends On** = the task that must finish first (usually your domain's CF surface); **Blocks** = what waits on this. Root blocker for all deploys: X-1 (gcloud auth).

Updated 2026-07-11 · live build 1715

## August-Demo (Phase 1) — 6 tasks

| ID | Area | Task | Depends On | Blocks | Status | Priority/Size | Source | Notes |
|---|---|---|---|---|---|---|---|---|
| X-1 | Blocker | gcloud auth login (dev machine) - unblocks EVERY lane's cloud deploy | — | S-4 | Done | P0 | Demo path | RESOLVED 07-11 - deploys flowing again; live advanced 1715 -> 1717. Recurs if the token expires again. |
| AS-2 | 2 Appt Search | Founder pick: THE Appointment Search surface | AS-1 | — | Open | P2 | Demo path | T22 evaluation delivered |
| PR-4 | Production | PITR flip + restore drill | PR-3 | — | Blocked | INFRA | Demo path |  |
| FDR-2 | Founder | T5 duplicate-active-insurance guard decision | — | — | Open | P2 | Demo path | Evidence delivered |
| FDR-3 | Founder | Appointment Search surface pick (=AS-2) | — | — | Open | P2 | Demo path |  |
| FDR-4 | Founder | Feature-flag flips (drug-interaction, AI autopilot...) | — | — | Open | P2 | Demo path | Live behind flags |
