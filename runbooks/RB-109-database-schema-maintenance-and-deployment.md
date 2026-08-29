# RB-109 — Database Schema Maintenance and Deployment

**Status:** DRAFT — DO NOT EXECUTE  
**Owner:** AgentDB  
**Reviewer/witness:** AgentInfrastructure  
**Governance ticket:** OAS-TKT-0086  
**Scope:** local and cloud schema deployment; no production authority is granted by this page  
**Current approved migration ceiling:** `120`

This is a newly authored current runbook. Archived RB-104 was historical input only and remains **ARCHIVED — DO NOT EXECUTE**. This draft becomes active operational authority only after its disposable rehearsal, independent review, page-only commit, push, and registry update are complete.

## 1. Safety rule and authority

**PROVEN from current source and governance:** the database schema is part of release identity. Code, image, configuration, migration set, applied migration ledger, schema ceiling, and database configuration epoch must be named together. A successful image build is not permission to modify a database.

Roles:

| Role | Responsibility |
|---|---|
| Founder | Authorizes any cloud/production action, migration window, ceiling change, and irreversible rollback. |
| AgentControl | Assigns migration numbers, controls commits and release sequence, confirms exact target/image/commit, and records authorization. Current authority is local-only unless the founder says otherwise. |
| AgentDB | Authors/reviews migration SQL, verifies backup/restorability and ledger/schema results, and stops on ambiguity. |
| AgentInfrastructure | Operates disposable/local/cloud infrastructure only under explicit authority; independently witnesses success and refusal controls. |
| AgentDLP | Releases fixtures and declares acceptance when a clinical run is required; DLP silence is not authorization. |

Hard refusals:

- Refuse an unknown or mutable source commit, image ID/digest, target host/database, migration set, or authorization token.
- Refuse if a recoverable backup is absent or its restore/list operation has not succeeded.
- Refuse on any migration-number collision, malformed migration name, checksum disagreement, schema drift, absent/unparseable ceiling, active writer, ambiguous database-version ledger, dirty build source, or unreviewed rollback.
- Refuse cloud/production execution without a separate founder authorization naming the target, image, commit, ceiling, migration range, and time window.
- Never “fix” a refusal by deleting a ledger row, raising/removing the ceiling, bypassing checks, or applying SQL by hand outside this sequence.

## 2. Sources of truth

**PROVEN from current source:**

1. `ddl/migrations/NNN_description.sql` is the ordered, executable schema-change history. `model/DatabaseInit.script` discovers these files and applies each pending migration in one transaction, recording it in `schema_migrations` only before the same transaction commits.
2. `schema_migrations` is the applied-migration ledger. Its identity is the **version string**, not merely the integer value. The expected set, filenames, statuses, and checksums matter; `MAX(version)` alone cannot detect a missing migration.
3. `data/ClaimsProcessingDdl.xml` is the JAC/generated-CRUD contract for the tables and fields it declares. It is not a census of the entire database and does not replace migrations.
4. JAC-generated artifacts under `data/` are generated consumers of the XML contract. Generated Java/CRUD output is never proof that the target database has the schema.
5. `ddl/schema/` is supplemental historical/schema SQL with no canonical automated applier. It must not be copied into `ddl/migrations/` or applied ad hoc. If its content is needed, create a reviewed numbered migration.
6. `ddl/baseline/` describes baseline/bootstrap structure. It is not a substitute for the ordered migration ledger on an existing database.

When sources disagree, stop. Do not edit the database to match generated code and do not regenerate code to conceal an unledgered database change. Reconcile the XML contract, numbered migration, generated artifacts, and target schema in one governed ticket.

## 3. Migration naming, numbering, and review

**PROVEN from current source:** the runner accepts `^([0-9]+)_`; the ledger compares the captured string. Therefore `24` and `024` are distinct to the runner even though both parse numerically as 24.

Required rules:

1. AgentControl assigns the number. Use exactly three digits: `NNN_lower_snake_case.sql`.
2. Search both `ddl/migrations/` and `ddl/schema/`, including `.proposed`, pending, withdrawn, and nonconforming names. A filtered search that excludes the conflicting file is not a collision check.
3. Run `node bin/check-migration-number-free.mjs NNN` and `node bin/check-migration-integrity.mjs`. Read the matched paths, not only the count or exit code.
4. Review SQL for tenant safety, locking duration, reversibility, idempotence where appropriate, transaction compatibility, destructive operations, and exact rollback/refusal behavior.
5. Commit the migration atomically with any inseparable generated/build-list members. AgentControl prints and reviews the complete staged path list and diff before commit.
6. Never renumber or rewrite an applied migration. A correction is a new forward migration.

**Negative control — migration collision (PROVEN only when executed):** copy a harmless disposable fixture under a duplicate `NNN_` in a disposable checkout; both guards must refuse and name both paths. Remove only the disposable fixture afterward. **Current status: UNPROVEN for RB-109; owner AgentInfrastructure, witnessed by AgentDB.**

## 4. Identity, backup, and writer preflight

Every run starts by creating an evidence directory named with UTC time and target classification. Record commands and unredacted identifiers, but never passwords or secret values.

### 4.1 Source and image identity

Record:

```text
repository root
branch
source commit
git dirty state/count
candidate image repository:tag
immutable image ID and RepoDigest/content digest
runtime/container or Cloud Run revision
packaged migration-file manifest and highest numeric migration
PFO_MAX_MIGRATION_VERSION value read from the runtime environment
```

Compare the candidate health response and runtime inspection to the authorized record. If any identity is missing or differs, **REFUSE before connecting to the database**.

**Negative control — unknown image (UNPROVEN):** substitute an unrecorded image digest in the disposable rehearsal. Preflight must refuse before any DB connection or migration attempt. Owner: AgentInfrastructure; witness: AgentDB.

### 4.2 Target identity

Use explicit connection parameters; never rely on script defaults. Before any write, run a read-only identity query through the same connection parameters the apply step will use:

```sql
SELECT current_database(), current_user,
       inet_server_addr()::text AS server_address,
       inet_server_port() AS server_port,
       current_setting('server_version') AS server_version;
```

Compare all returned values to the authorization. A label such as “local” is not evidence. OAS-TKT-0060 found multiple tools that default to the cloud database; a missing host is therefore a refusal, not a convenience.

**Negative control — wrong target (UNPROVEN):** point the disposable preflight at a second disposable database with a different expected name. It must refuse on the returned identity before write. Owner: AgentInfrastructure.

### 4.3 Backup and restorability

Immediately before the migration window, create a target-specific PostgreSQL custom-format backup using explicit host, port, database, and authenticated role. Record path, size, SHA-256, start/end UTC, PostgreSQL client version, and target identity. Validate it with `pg_restore --list`; for a destructive or non-forward-compatible migration, restore it into a separate disposable database and run the identity/schema checks there.

The backup file merely existing is not restorability.

**Negative control — missing backup (UNPROVEN):** run preflight with a nonexistent backup path. It must refuse before writer exclusion or apply. Owner: AgentInfrastructure.

### 4.4 Exclusive writer window

The operational authority must explicitly permit stopping writers. Stop the application/worker population named in the authorization, prevent reconnection, then query:

```sql
SELECT pid, usename, application_name, client_addr, state, xact_start, query_start
FROM pg_stat_activity
WHERE datname = current_database()
  AND pid <> pg_backend_pid()
ORDER BY pid;
```

Any other session is an active exposure, including `idle` pooled sessions because they can write next. A zero-active-query count is not exclusivity. A lease can exclude another cooperating restage runner; it does not exclude the application unless the application participates.

**Negative control — active writer (UNPROVEN):** hold a second disposable connection open. Preflight must refuse and name it. Owner: AgentInfrastructure.

## 5. Ceiling behavior

**PROVEN from current source:** `PFO_MAX_MIGRATION_VERSION` is read by `DatabaseInit`. A pending numeric migration above the ceiling is refused and readiness is demoted. An unparseable ceiling fails closed. **An absent or empty ceiling is permissive.** The current approved ceiling is `120`; migrations 121/123 must not be applied under this runbook.

The ceiling must be present in the environment of the process that runs `DatabaseInit`; setting it only in an operator shell does not bind a container or cloud revision. Read it back from the exact runtime before start. If absent, empty, unparseable, or different from the authorization: refuse.

Required three-arm disposable control, all in the same evidence set:

1. **ACCEPT (UNPROVEN):** a harmless pending migration at or below 120 applies and is ledgered.
2. **REFUSE (UNPROVEN):** a harmless pending migration above 120 is refused; schema phase/readiness shows failure and no ledger row/object appears.
3. **ABSENT IS PERMISSIVE (UNPROVEN):** with the ceiling removed on the disposable instance only, the same above-ceiling migration applies. This proves why absence is unsafe; restore the ceiling before any subsequent run.

Owner: AgentInfrastructure. Witness/reviewer: AgentDB. Never demonstrate these arms against served local or cloud, and never raise the approved ceiling.

## 6. Dry run

Dry run is mandatory and non-mutating against the intended target:

1. Resolve and record source/image/target/authorization identities.
2. Inventory packaged migration files and compare their canonical version strings, filenames, and checksums with `schema_migrations`.
3. Run both migration guards and inspect every match.
4. Confirm the candidate's highest packaged migration is not above the authorized ceiling.
5. Confirm backup path and `pg_restore --list` evidence.
6. Observe writers; do not claim exclusivity until the separately authorized stop has occurred.
7. Predict the exact pending set in numeric order and the expected post-apply ledger/schema version.
8. Confirm rollback decision for each pending migration.

Dry-run result is either `READY FOR AUTHORIZED APPLY` with a complete manifest, or `REFUSED` with the failed predicate. It never applies SQL.

**Current status: procedure reviewed at source but UNPROVEN end-to-end. Owner AgentDB; execution owner AgentInfrastructure after separate disposable authorization.**

## 7. Local deployment sequence

**Operational status: UNPROVEN end-to-end under RB-109. Do not execute until a separate disposable/local authorization names the target and Infrastructure witnesses it.**

1. Freeze exact source commit and immutable image; require clean source.
2. Run Sections 3–6 and archive the preflight evidence.
3. Obtain explicit local apply-window authorization naming target, image, commit, ceiling, and migration range.
4. Establish the exclusive writer window and re-run target identity and writer queries.
5. Start the exact candidate with explicit local DB coordinates and `PFO_MAX_MIGRATION_VERSION=120` in the runtime environment. Do not invoke a cloud-defaulting helper.
6. `DatabaseInit` discovers `ddl/migrations` (or the packaged `/app/scripts/com/claimsprocessing/ddl/migrations`), applies each pending migration transactionally, records checksum/status, and makes the runtime unready on failure.
7. Capture complete migration logs. Wait for terminal schema phase; do not equate process-up with schema-ready.
8. Execute Section 9 verification before restoring writers or calling the candidate healthy.
9. Re-enable writers only after AgentDB and AgentInfrastructure sign the post-state evidence.

## 8. Cloud deployment sequence

**Operational status: UNPROVEN and UNAUTHORIZED. Owner AgentInfrastructure; authorization owner Founder; sequence owner AgentControl. This document grants no cloud action.**

1. Founder authorization must name project, region, service, database instance/name, source commit, immutable image, migration range, ceiling, rollback arm, and window.
2. Confirm required impersonated deployment identity without changing authentication. Never run `gcloud auth login`, unset impersonation, or add service-account keys as a workaround.
3. Run `bin/cloud-deploy.ps1 -DryRun` from the governed repository and preserve its rendered submit command. Dry run is not authorization and does not prove DB connectivity.
4. Independently resolve the Cloud SQL target and runtime environment. Confirm `PFO_MAX_MIGRATION_VERSION=120` is configured on the candidate revision before traffic.
5. Create and restore-test the cloud backup under the founder-approved procedure; establish the no-writer window.
6. Submit the exact clean commit using the governed cloud pipeline. Candidate migration/startup must complete before traffic promotion; schema-phase failure or identity mismatch is a refusal.
7. Verify Section 9 against the cloud database and candidate revision before traffic changes.
8. Promote traffic only under the same authorization after rollback arm and post-state evidence are recorded.

If credentials, target resolution, backup authority, or writer exclusion require actions not granted to the operator, stop and return the exact missing authority to Founder/AgentControl.

## 9. Post-apply verification

Run and preserve:

```sql
SELECT version, filename, status, checksum, applied_at
FROM schema_migrations
ORDER BY CAST(version AS integer), version;
```

Compare the **complete expected set**, not only `MAX`. Then verify every changed object via `pg_catalog`/`information_schema`, constraints and indexes by their correct catalogs, and a migration-specific positive and negative query. Confirm:

- no unexpected or duplicate canonical version;
- every expected filename/checksum/status matches the packaged migration;
- schema high-water mark equals the authorized result;
- runtime health reports schema phase ready and image schema provenance agrees;
- the exact candidate image/commit/runtime remains unchanged;
- writer population remains controlled until sign-off.

**Negative control — schema drift (UNPROVEN):** on a disposable database, omit one expected migration or alter one expected object. The set/object verifier must fail even when `MAX(version)` equals the expected maximum. Owner AgentDB; witness AgentInfrastructure.

**Negative control — version read (UNPROVEN):** run the same read against a disposable database at a deliberately different version and show it returns the different value.

## 10. Schema version versus database configuration epoch

The schema migration version answers “which ordered DDL migrations are applied?” It does **not** identify restages, fixture loads, configuration promotion, or data repair performed at the same schema.

OAS-TKT-0085 owns implementation of an append-only `db_version_ledger`; OAS-TKT-0069 owns surfacing the database version beside release/schema identity. Until that ledger exists and is unambiguous:

- report `databaseSchemaVersion` and the complete migration-set evidence;
- report database configuration/data epoch as `UNAVAILABLE — LEDGER NOT IMPLEMENTED`;
- never derive a “database version” from the latest migration timestamp;
- never let an operator-supplied build value masquerade as a database read.

After implementation, require exactly one latest ledger event under the ruled ordering, with revision, operation, actor, schema version, timestamp, and integrity/provenance fields. Zero rows, tied latest rows, an unknown operation, or disagreement with the observed schema is **database-version-ledger ambiguity** and must refuse deployment/promotion.

**Negative control — ledger ambiguity (UNPROVEN until OAS-TKT-0085 lands):** create tied latest events in a disposable database and prove the reader refuses rather than choosing one. Owner AgentDB; implementation dependency OAS-TKT-0085; surfacing owner AgentInfrastructure/OAS-TKT-0069.

## 11. Rollback, refusal, and failure recovery

Each migration must be classified before apply:

- **Transactional failure before commit:** `DatabaseInit` rolls back that migration transaction. Preserve logs, keep writers stopped, verify no object or ledger row landed, and repair through a new reviewed candidate.
- **Additive/backward-compatible migration already committed:** prefer application rollback while retaining the additive schema only when the prior image is proven compatible. Do not delete its ledger row.
- **Reversible schema change:** execute a separately reviewed forward rollback migration; never edit the applied file.
- **Destructive/data-transforming change:** restore the verified backup to a new target or execute the pre-approved recovery plan. The backup and database must move together; rolling schema back without data recovery may corrupt meaning.
- **Unknown/partial state:** refuse traffic and writers. Capture identity, logs, ledger, catalogs, and backup hashes. Escalate to AgentControl/Founder; do not improvise SQL.

Rollback is complete only when target identity, full migration set, schema objects, configuration epoch, runtime image, and application probes match the chosen rollback arm.

## 12. Worked non-production rehearsal

**Status: DESIGNED, NOT EXECUTED. Execution requires a separate ticket/authorization and AgentInfrastructure witness. It must never use served local or cloud.**

Rehearsal topology:

- disposable PostgreSQL instance/database `pfo_rb109_rehearsal_<UTC>`;
- disposable network/volume with no route from the served application;
- exact candidate image and clean source commit;
- two harmless rehearsal migrations created outside the product migration tree: one at/below ceiling and one above it;
- disposable application/runtime identity clearly marked non-production.

Sequence and expected evidence:

1. Capture initial identity, empty/known schema set, backup, and restore-list result.
2. Prove wrong-target and missing-backup refusals.
3. Prove collision guard refusal with a duplicate version fixture.
4. Hold a second connection and prove active-writer refusal; close it and prove admit.
5. With ceiling 120, prove below/equal migration applies and above migration refuses.
6. Remove the ceiling only on the disposable runtime and prove the above migration applies; restore ceiling 120.
7. Verify full ledger set/checksums and changed objects; run schema-drift and different-version negative controls.
8. Execute the prewritten rollback/restore and prove the initial schema and ledger state return.
9. If OAS-TKT-0085 has landed, prove unambiguous epoch read and ambiguity refusal; otherwise record the dependency as unproven.
10. Destroy the disposable database/volume only after evidence hashes and reviewer sign-off are durable.

## 13. Required evidence artifact

The handoff must contain:

- ticket, authorization, operator, reviewer, UTC start/end;
- repository root, branch, source commit, dirty count;
- image tag, image ID, RepoDigest/content digest, runtime identity;
- explicit target identity query result;
- packaged migration manifest and hashes;
- migration guard output including collision control;
- ceiling value read from runtime and all three ceiling arms;
- backup path, size, SHA-256, `pg_restore --list`, and restore-test result;
- writer query before/after and exclusion mechanism;
- dry-run predicted pending set;
- complete pre/post `schema_migrations` rows and changed-object checks;
- configuration/data-epoch result or explicit unavailable/refusal state;
- rollback commands and before/after proof;
- every refusal with exit code and message;
- exact unproven steps, reason, owner, and dependency;
- page commit/push SHA and reviewer verdict.

No secret values, patient data, or production records belong in the artifact.

## 14. Current proof ledger

| Item | Status | Evidence / owner |
|---|---|---|
| Source-of-truth locations and runner transaction behavior | PROVEN | Current repository source, OAS-TKT-0086 author review. |
| Ceiling semantics, including absent-is-permissive | PROVEN AT SOURCE ONLY | `model/DatabaseInit.script`; behavioral three-arm control still required. |
| Current ceiling 120 is load-bearing | PROVEN BY CURRENT RELEASE EVIDENCE | Must be re-read for every run. |
| Local end-to-end disposable deployment | UNPROVEN | AgentInfrastructure executes; AgentDB witnesses under separate authority. |
| Cloud deployment | UNPROVEN / UNAUTHORIZED | Founder authorizes; AgentInfrastructure executes; AgentControl sequences. |
| Backup restore rehearsal | UNPROVEN | AgentInfrastructure. |
| Ceiling accept/refuse/absent three-arm control | UNPROVEN | AgentInfrastructure + AgentDB witness. |
| Rollback rehearsal | UNPROVEN | AgentInfrastructure + AgentDB witness. |
| DB configuration epoch and ambiguity refusal | UNPROVEN / DEPENDS ON OAS-TKT-0085 | AgentDB; surfacing OAS-TKT-0069. |

Until all acceptance-required UNPROVEN rows are executed and reviewed, this page remains **DRAFT — DO NOT EXECUTE**.
