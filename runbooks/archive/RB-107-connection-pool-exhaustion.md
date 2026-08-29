# RB-107 — Connection-Pool Exhaustion Response

**Covers:** Cloud SQL connection slots exhausted → logins and writes 500 app-wide. Lived through twice on 2026-06-10 (INCIDENT-2026-06-10-CONN-POOL), including a boot-catch-22. Mitigated (synchronized factory + boot-resilient init); manual response here.

## Trigger
- App-wide 500s; Cloud SQL `num_backends` at or near the instance cap (db-f1-micro has a low limit).
- Spike pattern: backends jump (e.g. 2 → 22) in ~a minute under concurrent load.

## Preconditions & access
- RB-103 DB access; gcloud.

## Steps
1. **Confirm it's exhaustion, not poison (RB-106) or auth (RB-102):**
   ```sql
   SELECT count(*), state FROM pg_stat_activity WHERE datname='claimsprocessing' GROUP BY state;
   SELECT count(*) FROM pg_stat_activity;   -- vs the instance max_connections
   ```
   Many `idle`/`idle in transaction` backends = leak; near `max_connections` = exhaustion.
2. **Free slots fast** — terminate idle backends (NOT active ones):
   ```sql
   SELECT pg_terminate_backend(pid) FROM pg_stat_activity
   WHERE datname='claimsprocessing' AND state IN ('idle','idle in transaction')
     AND pid <> pg_backend_pid() AND state_change < now() - interval '5 minutes';
   ```
3. **Recycle the leaking instances** — redeploy current revision / force new instances so the app rebuilds its connections cleanly.
4. **The boot-catch-22 escape** (the nasty 2026-06-10 case): if leaking instances hold every slot, the FIX revision can't boot (needs a slot for DB init) → it never serves → you can't deploy out. Escape: the boot-resilient JAC init (shipped `3a862c0b`) now logs + retries on a 10s daemon thread instead of hard-throwing, so a new revision boots, passes health, and old leaky instances die freeing slots. If on an old build without it: manually `pg_terminate_backend` enough idle slots to let the new revision boot.
5. **Confirm the mitigations are on:** `DbConnectionFactory.getConnection()` is `synchronized` (kills the thundering-herd reconnect leak); consider flipping `DB_POOL_ENABLED=true` (shipped dark, MR4) for real pooling — zero-cost, founder-nod per MR5 L4.

## Verification
- `num_backends` back to baseline; logins/writes succeed; no reconnect storm in logs.

## Rollback / abort
- Terminating idle backends is safe; if active queries get killed, requests retry. Recycling is non-destructive.

## Escalation
- Recurs under normal (non-load-test) traffic → the instance is undersized; tier-up is MR5 L4 (founder-gated). AGENTS.md + the Cloud SQL tier proposal.

## Last rehearsed
2026-06-10 (twice, lived; fixes shipped build 1495/1496). *Status: 🟢 mitigated; manual path formalized 2026-06-13.*
