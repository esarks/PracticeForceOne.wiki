# RB-104 — Schema Migration Apply & Verify

**Covers:** applying a `ddl/migrations/*.sql` (or `ddl/schema/*.sql`) change to the live Cloud SQL database, by hand, until O1 pipelines it.

## Trigger
- A new migration file must reach the live DB (a column/table/view the generated layer or a feature now needs).
- A deploy failed because the running schema lacks something the code expects.

## Preconditions & access
- psql installed (path varies — `C:\Program Files\PostgreSQL\18\bin\psql.exe` per `apply-migration-24.ps1`; 17 also present).
- DB password for the **`postgres`** superuser (migrations often need DDL rights beyond the app `claimsprocessing` user). Pull from Secret Manager — confirm which secret holds the postgres-superuser password vs the app `db-password`; if only the app user is available, the migration must be DDL the app user can run.
- The migration must be **idempotent** (guards: `IF NOT EXISTS`, `CREATE OR REPLACE`, `ADD COLUMN IF NOT EXISTS`) — it may be re-applied.

## Steps

1. **Read the migration** and confirm idempotence + that it's `ON_ERROR_STOP`-safe.
2. **Dry-check against a scratch first if risky:** apply to a `CREATE SCHEMA mig_test` clone of the affected tables, or wrap in `BEGIN; ... ROLLBACK;` to see it parse/run without committing.
3. **Apply** (the proven one-liner shape from `apply-migration-24.ps1`):
   ```powershell
   $env:PGPASSWORD = (gcloud secrets versions access latest --secret <postgres-pwd-secret> --project claimsprocessing).Trim()
   & "C:\Program Files\PostgreSQL\18\bin\psql.exe" -h 34.57.207.175 -U postgres -d claimsprocessing -v ON_ERROR_STOP=1 -f ddl\migrations\<NNN>_<name>.sql
   ```
   `ON_ERROR_STOP=1` aborts on the first error instead of limping through a half-applied migration.
4. **Verify the change landed:** query the new column/table/view directly (`\d <table>` / `SELECT ... LIMIT 1` / `information_schema.columns`).
5. **For Views:** the JEO/Read regenerates offline but the DB view itself ships through a migration (the MR4 Views program lesson) — confirm both the migration AND the regenerated ViewRead are in place.
6. **Record it** — note the applied migration number + date in BUILD-STATUS.md / the migration ledger so the next operator knows the live schema state (there is no `schema_migrations` tracking table until O1).

## Verification
- The schema object exists with the expected shape; a dependent deploy now passes its compile/runtime check.

## Rollback / abort
- DDL is not transactional across statements in all cases — write a reverse migration (`DROP COLUMN`, `DROP VIEW`) rather than assuming rollback. For an additive column, leaving it is usually safe (the old code ignores it).

## Escalation
- `permission denied` → wrong DB user (need postgres superuser, not the app user).
- A migration applied partially (no `ON_ERROR_STOP`) → inspect with `\d`, hand-complete or hand-revert; never re-run a non-idempotent migration blind.

## Last rehearsed
Many times across MR4 (migrations 015–021 for the Views program, migration 24 pending_registrations) — operator-applied; the runbook formalizes the proven `apply-migration-*.ps1` pattern. *Status: 🟡 proven, formalized 2026-06-13.*
