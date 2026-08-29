# RB-105 — UAT Data Hygiene Sweep

**Covers:** diagnosing and clearing gate failures caused by accumulated UAT fixture data (not code). **Performed live:** 2026-06-12 — the E2 escalation scenario failed after 289 unacknowledged synthetic critical results crossed the route's `limit=100`.

## Trigger
- A characterization scenario goes deterministically RED on a build where it was previously green, with **no code change in its path** (verify via `/api/health` provenance + git log first — see RB-204).
- Symptom shape: a scenario that *seeds data every run* stops finding its fresh record ("not escalated", "absent from list", "limit reached").

## Preconditions & access
- `. bin\db-env.local.ps1` for DB access.
- Confirm with AGENTS.md that no one is mid-fix on the same scenario (avoid stepping on an active lane).

## Steps

1. **Confirm it's data, not code:** same build was green earlier + the scenario re-fails identically on retry (deterministic) + provenance commit unchanged.
2. **Find the accumulation.** Identify the table the scenario seeds, then count per-practice backlog. Worked example (E2 escalation):
   ```sql
   SELECT practice_id, COUNT(*) FROM clinical_order_results
   WHERE acknowledged_at IS NULL AND severity IN ('abnormal','critical')
   GROUP BY practice_id ORDER BY 2 DESC LIMIT 5;
   ```
   Compare the count against any `limit`/`top` in the route the scenario exercises (here: candidates sorted oldest-first, `limit=100` → fresh row falls off at backlog > 100).
3. **Clean conservatively — UAT practice only, pre-today only, soft-state change preferred** (acknowledge/complete rather than DELETE):
   ```sql
   UPDATE clinical_order_results
   SET acknowledged_at = CURRENT_TIMESTAMP,
       acknowledged_by = (SELECT id FROM users WHERE email='uat-harness@esarks.com')
   WHERE practice_id = '<UAT practice id>'
     AND acknowledged_at IS NULL AND severity IN ('abnormal','critical')
     AND created_at < CURRENT_DATE;
   ```
   Rules: scope by the UAT practice id; never touch shared/system tables; never DELETE when a status flip achieves the same; keep today's rows (running scenarios may need them).
4. **Verify the residual count** is comfortably under the route limit, then **re-run the failing domain** of the suite.
5. **File the durable fix:** post to AGENTS.md assigning the scenario's owner (harness seat) to make it **self-cleaning** (acknowledge/close its seed at scenario end, or raise the route limit param) — otherwise this recurs in ~(limit) more gate runs. The 06-12 instance was assigned to Agent4 this way.

## Verification
- Failing scenario green twice consecutively; full domain green; no other scenario regressed by the cleanup (run the whole domain, not just the one).

## Rollback / abort
- Status-flip cleanups are reversible by the inverse UPDATE filtered on the timestamp you set (`acknowledged_at = <your run time>` → set back to NULL). DELETEs are not — which is why step 3 forbids them.

## Escalation
- If counts look wrong across *multiple* practices or shared tables, stop — that's possible real-data damage → RB-402 (unattributed-modification investigation) + AGENTS.md 🚨.

## Last rehearsed
2026-06-12, Agent1 — live (E2 backlog: 264 acknowledged, gate unblocked).
