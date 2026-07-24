# Operations Runbook Review — PracticeForceOne

**Date:** 2026-07-06 · **Author:** AgentMR8 · **Reviewed:** `docs/runbooks/OPERATIONS.md` (M7-71) + `build-bootstrap.md` + `deploy-pipeline.md` + `c13-class-equivalence.md` + `GettingStarted.md` + `CICDSteps.md` + the HIPAA doc suite · **Companion:** [First Customer Go-Live Checklist](<PracticeForceOneFirstCustomerGoLiveChecklist.md>)

## Verdict

The runbook suite is **genuinely good where it exists** — OPERATIONS.md is a real incident runbook written from lived incidents (env-wipe, connection poisoning, OOM, startup deadlock, provenance, build traps), not aspirational boilerplate. The review found **one structural hole (backup/restore), several currency drifts, and a packaging gap** (operator- vs developer-facing).

## What's strong (keep as-is)

| Area | Where | Assessment |
|---|---|---|
| Deploy procedure | OPERATIONS.md §1 | canary command, shadow-service trap, GCS lock etiquette, build-counter contract — complete and current |
| Rollback | §2 | revision re-promotion with the env-superset caveat — correct and tested in practice |
| Incident classes | §4–§… | symptom→cause→fix for the six recurring classes; matches the fleet's incident-class memory exactly |
| Build/toolchain traps | later §§ | BOM, exit-0, phase0, PS-ASCII, 64KB — the traps that actually bite |
| Dev onboarding | GettingStarted.md | single authoritative start-here; where-to-add-X; JAC rules |
| HIPAA program docs | docs/HIPAA-*.md | v2.0 suite, review-dated, covers §164.308/.312 + breach notification |
| Deploy contract | CICDSteps.md + deploy-pipeline.md | canonical, matches reality |

## Gaps (ordered by severity)

### 1. 🔴 No backup/restore section — the runbook's only structural hole

OPERATIONS.md §2 "Rollback" covers *code* rollback only. There is **no procedure for data recovery**: nothing on triggering a restore, restore-to-scratch verification, the backup console/journal, RTO/RPO statements, or what to do about writes since the last backup. The MR8 table's M8-12 line ("runbook already shipped") conflated the *ops/incident* runbook with a *DR* runbook — this review corrects the record: **the DR runbook does not exist yet.**

**Fix (half-day, during the M8-12 drill):** add §"Backup & Restore" to OPERATIONS.md — how backups fire (app console schedule + Cloud SQL automated), how to verify (`backup_journal` + `gcloud sql backups list`), the restore-to-scratch procedure, the restore-to-prod decision tree, measured RTO from the drill, and a drill log table. Write it *while executing the first drill* so every command is copy-paste-proven.

### 2. 🟡 Currency drifts to patch (30 minutes total)

- §1 says "do NOT pass `_BUILD_NUMBER`" and documents `_GIT_COMMIT` — but the **live cloud-path provenance is degraded anyway** (`gitCommit: unknown` on 1669) because `builds submit` tarballs exclude `.git`. Note the AgentCICD `_GIT_SHA` fix and, until it lands, the workaround (verify content empirically per the verification-toolkit ladder).
- The quick-redeploy path should say **never resolve `:latest`** (pin a gate-blessed digest) — the 07-05 canary review's finding belongs in the runbook, not just AGENTS.md.
- Add the **idle-in-transaction** recipe (find + `pg_terminate_backend` the `SELECT 1`-keepalive holder; `lock_timeout` on all DDL) — it's in agent memory and AGENTS.md but not the runbook; it wedged the M8-22 migration and will bite again.
- DocumentationIndex.md header still points at the MR7 table as "live backlog" and (per the wiki relocation saga) the repo-root `ArchitectsCompanion.wiki` path convention — stale; the authoritative wiki is the PracticeForceOne.wiki repo.

### 3. 🟡 Operator-vs-developer packaging (the bus-factor residue)

Everything assumes the reader is *building* the system. A pure **operator** (the 2nd person in the R4 drill) needs a 1-page "operator card": health URL, the 4 alarm conditions and first responses, deploy + rollback commands, restore pointer, who to call. Extract it from OPERATIONS.md §1–§5 — don't write new content, subset it.

### 4. 🟡 Missing customer-operations artifacts

Support triage, new-practice onboarding, data migration, SLA one-pager — inventoried with efforts in the [Go-Live Checklist](<PracticeForceOneFirstCustomerGoLiveChecklist.md>) §"Missing operational artifacts" (items 2–4, 8). Not repeated here.

### 5. 🟢 Monitoring section will be new, not a revision

When R3's uptime checks + alerts are created, add §"Monitoring & Alerts" (what exists, thresholds, where alerts go, how to silence during maintenance). 30 minutes, done together with the console work.

## Recommended runbook work order

1. **With the M8-12 drill** (founder window): write §Backup & Restore from the live drill — closes the structural hole and the drill in one session.
2. **Same week:** the four currency patches (§2 above) + §Monitoring (with R3).
3. **Before the 2nd-operator drill:** the 1-page operator card — then the drill *tests the card*, which is the point.
4. **During first onboarding:** the customer-ops artifacts (each written while doing the thing once).

Total: **~2 focused days**, every page validated by performing the procedure it documents.
