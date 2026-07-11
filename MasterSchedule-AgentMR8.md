# MasterSchedule — AgentMR8 assignments

**15 tasks** (demo-path 5 + parity 10). Generated from `MasterSchedule.xlsx` (single source of truth — do not hand-edit; ask AgentDLP to regenerate). The full cross-lane view + dependency chains live in the xlsx `MasterSchedule` tab; your Excel tab is `AgentMR8`.

> **Coordinator = AgentMR8.** Parity rows are assigned by domain code (heuristic) — if a row is not truly yours, flag AgentDLP to reassign. Dependency: **Depends On** = the task that must finish first (usually your domain's CF surface); **Blocks** = what waits on this. Root blocker for all deploys: X-1 (gcloud auth).

Updated 2026-07-11 · live build 1715

## August-Demo (Phase 1) — 5 tasks

| ID | Area | Task | Depends On | Blocks | Status | Priority/Size | Source | Notes |
|---|---|---|---|---|---|---|---|---|
| X-2 | Platform | Deploy pipeline stability (pool + lock reclaim) | — | — | Done | INFRA | Demo path | Live 1714, gate 213/213 |
| PR-1 | Production | Audit-fallback log sink (R15) | — | — | Done | INFRA | Demo path |  |
| PR-2 | Production | Uptime alerting (R3) | — | — | Done | INFRA | Demo path |  |
| PR-3 | Production | Automated daily backups (R1) | — | PR-4 | In Progress | INFRA | Demo path | PITR+drill pending PR-4 |
| PR-5 | Production | Security/HIPAA/audit hardening (ongoing, stability-first) | — | 10 tasks | In Progress | INFRA | Demo path |  |

## Parity (post-demo) — 10 tasks

| ID | Area | Task | Depends On | Blocks | Status | Priority/Size | Source | Notes |
|---|---|---|---|---|---|---|---|---|
| ECW-SEC-1 | SEC Security | patient-level confidentiality + break-the-glass + delegation | PR-5 | — | Open | — | ECW | security · PSAC |
| ECW-AU-1 | AU Audit | note-distribution automation (natural PFO autopilot candidate) | PR-5 | — | Open | — | ECW | automation · AUTOSEND Progress Notes |
| ECW-OUT-1 | OUT Interop | recall/outreach registry — top-tier Major Release item (revenue + quality; pairs w/ K-autopilots + letter templates) | PR-5 | — | Open | — | ECW | outreach · PATIENT RECALL registry |
| ECW-OUT-2 | OUT Interop | pediatric WCV due/past-due surfacing at the point of contact (feeds the recall registry item) | PR-5 | — | Open | — | ECW | outreach · WELL-CHILD VISIT tracker on the Hub Appointments card |
| ECW-SEC-2 | SEC Security | confidential-chart flag + audited break-the-glass override (VIP/employee charts) | PR-5 | — | Open | — | ECW | security · BREAK-THE-GLASS |
| ECW-SEC-3 | SEC Security | note-section access log incl read-audit (HIPAA access-accounting) + copy/paste provenance view | PR-5 | — | Open | — | ECW | security · PROGRESS NOTE ACCESS LOGS |
| ECW-SEC-4 | SEC Security | patient-cohort access groups admin | PR-5 | — | Open | — | ECW | security · PSAC ADMIN console |
| ECW-SEC-5 | SEC Security | domain-partitioned audit console + auto-secured visit rules | PR-5 | — | Open | — | ECW | security · ADMINISTRATOR LOGS console + PSAC auto-secure |
| ECW-OUT-3 | OUT Interop | portal-message queue + recorded voice outreach | PR-5 | — | Open | — | ECW | outreach · WEB ENCOUNTERS + CALL-ME-NOW voice messaging |
| ECW-SEC-6 | SEC Security | workstation lock (HIPAA walk-away) | PR-5 | — | Open | — | ECW | security · LOCK ECLINICALWORKS |
