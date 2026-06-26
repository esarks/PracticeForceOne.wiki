# RB-103 — Direct Database Access for Diagnostics

**Covers:** how any agent or maintainer gets safe psql access to the live ClaimsProcessing database, and the rules of engagement while connected.

## Trigger
- Any diagnostic need: counts, incident forensics, data-hygiene checks (RB-105), account restore (RB-102).

## Preconditions & access
- gcloud authed on the machine (the secret is fetched per-session — never stored).
- psql client installed (`C:\Program Files\PostgreSQL\17\bin\psql.exe`).
- The machine-local bootstrap exists: `bin\db-env.local.ps1` (gitignored via `*.local.ps1`). **If missing**, recreate from the `pfo-db-access-recipe` agent memory or ask the founder — it is ~20 lines: connection vars + `PGPASSWORD` from `gcloud secrets versions access latest --secret db-password --project claimsprocessing` + an `Invoke-PfoSql` helper.

## Steps
1. `. bin\db-env.local.ps1` (dot-source; prints the loaded target + rules banner).
2. Query: `Invoke-PfoSql "SELECT COUNT(*) FROM users"` — or use psql directly with the loaded `$env:PGPASSWORD`.
3. For JDBC tooling: same host/db/user; driver at `jacBuild24/lib/postgresql/postgresql-42.7.4.jar`.

## Rules of engagement (this is the live build/UAT database)
- **Read freely. Write only rows/schemas you own** (fixtures you created, `jacjeo_test_<agent>` scratch schemas — drop them after).
- **NEVER DELETE/TRUNCATE shared tables** — `users`/`portal_users` especially (three wipe incidents stand as the warning). Prefer status-flip updates over deletes (RB-105 rule).
- No credentials or connection details in any doc/commit/wiki — the bootstrap file pattern exists precisely for this (founder rule, 2026-06-12).
- Destructive generator/test runs go to a scratch schema or a local container, never `public`.

## Verification
- `Invoke-PfoSql "SELECT 1"` returns 1.

## Rollback / abort
- Close the shell; `PGPASSWORD` dies with the session. Drop any scratch schema you created.

## Escalation
- Auth failure: confirm gcloud account (`gcloud auth list`) and that the `db-password` secret is readable; check Secret Manager version history for a rotation you missed (→ RB-303 when written).

## Last rehearsed
2026-06-12 — in continuous use (account restore, hygiene sweep, wipe forensics).
