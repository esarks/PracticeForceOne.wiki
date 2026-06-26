# RB-402 — Unattributed Data-Modification Investigation

**Covers:** data changed/deleted with no obvious actor — the wipe pattern (`users` table → 1 row, three times; `eligibility_schedules`/`scheduled_reports` lost). The forensic method, generalized from those incidents.

## Trigger
- A table is unexpectedly empty/short; a gate fails on missing data; "who deleted X?"

## Preconditions & access
- RB-103 DB access; Cloud Logging access.

## Steps
1. **Bound the window.** Find the last-known-good and first-known-bad times:
   ```sql
   -- audit_log brackets: last legitimate activity, then the failure onset
   SELECT event_time, event_type, user_id FROM audit_log
   WHERE event_time > now() - interval '24 hours'
   ORDER BY event_time DESC LIMIT 100;
   ```
   For accounts: the `login_success` → `login_failed "User not found"` boundary times the wipe (this is how all three users-wipes were timed).
2. **Was it an audited API path or direct SQL?** If the destructive action has NO per-row audit entries in the window, it bypassed the API → direct SQL (psql/script with the db secret) or a non-audited endpoint. The three wipes were all unaudited → direct/bulk paths.
3. **Identify the candidate vector.** Known destructive surfaces: `util/StagingRoutes.script` clear-tables / staff-clear (`DELETE FROM users ...`), any reset/reseed script, the new ClearDLP (S0 — identity-scoped, should be safe). Grep for `DELETE FROM <table>` and `TRUNCATE` across `util/` + `bin/`.
4. **Roll-call.** Post to AGENTS.md naming the window + table + the candidate vectors, asking which agent ran a reset/clear/seed in that window. (All three wipes were resolved/scoped this way — and twice the answer narrowed the cause.)
5. **Check the generated-delete class** (the 2026-06-11 finding): generated `delete<T>` once emitted an UNFILTERED full-table DELETE when the whereClause was dropped — `MR4-GENERATED-DELETE-UNFILTERED`. If the wiped table has a generated Crud and a handler calls `delete<T>`, inspect that call site.
6. **Recover** per the data class: accounts → RB-102; fixtures → reseed scripts (RB-108); irreplaceable rows → RB-101 restore (if backups exist — currently postponed, so prevention matters more).

## Verification
- The window is bounded, the vector named (or the roll-call closed), recovery done, and a prevention item filed (e.g. the StagingRoutes `confirmUsers` guard, still unowned).

## Rollback / abort
- Investigation is read-only. Recovery follows the relevant restore book.

## Escalation
- If PHI tables (patients/encounters/documents) were touched, this is a HIPAA-grade event → RB-401 (security incident response) + counsel/breach-clock consideration, not just a reseed.

## Last rehearsed
2026-06-10 + 2026-06-12 (×2) — the users-table wipes, timed and scoped by this exact method. *Status: 🟡 proven, formalized 2026-06-13. Standing prevention gap: StagingRoutes destructive-endpoint hardening (`confirmUsers`) remains unowned.*
