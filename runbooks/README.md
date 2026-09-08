# Runbook Reintroduction Registry

## Active runbooks

| Runbook | Status | Ticket | Owner | Reviewer | Evidence / commit |
|---|---|---|---|---|---|
| [RB-109 database schema maintenance and deployment](<RB-109-database-schema-maintenance-and-deployment.md>) | DRAFT — DO NOT EXECUTE; disposable rehearsal and review pending | OAS-TKT-0086 | AgentDB | AgentInfrastructure | Page committed and pushed — 21,912 B, tracked, clean vs HEAD, last commit an ancestor of `origin/master` (measured 2026-08-31). Witnessed controls still pending: criteria C, D, E and G need execution and AgentInfrastructure's witness. |
| [RB-110 CF form definition management](<RB-110-cf-form-definition-management.md>) | DRAFT — DO NOT EXECUTE; page commit/push pending, and the management surface (ticket half two) is not built | OAS-TKT-0089 | AgentCF | AgentARCH | Draft authored 2026-08-30. All figures measured read-only against the running pfo-postgres and the working tree; authorizes no write. Sections 7-10 state what does NOT exist rather than implying coverage. |
| [RB-111 reference and code table management](<RB-111-reference-and-code-table-management.md>) | DRAFT — DO NOT EXECUTE; classification review and page commit/push pending | OAS-TKT-0090 | AgentARCH | AgentDB | Draft authored; counts measured read-only on LOCAL schema 120 (`agentarch-741`, `agentarch-742`). Authorizes no write. |
| [RB-112 standalone launch console design](<RB-112-standalone-launch-console-design.md>) | DESIGN — DO NOT EXECUTE; defines standalone quick-launch console; successor implements | OAS-TKT-0093 | AgentInfrastructure | AgentUI | Page committed and pushed at 0833e99 (10,973 B, tracked, clean vs HEAD, ancestor of `origin/master`; measured 2026-09-04). Canonical runbook inventory link restored under OAS-TKT-0176. |

The active table is authoritative only for rows marked **ACTIVE** with review evidence and a pushed commit. A draft link is discoverable documentation, not operational authorization.

The founder authorized archiving the legacy runbook set on 2026-08-29. The files remain available
under [`runbooks/archive/`](<archive/README.md>) as historical evidence, but **none is active
operational authority** merely because it exists there.

## Reintroduction rule

An archived runbook may return to the active `runbooks/` directory only when all of these are true:

1. A current governed ticket names the exact runbook path, accountable owner, and different reviewer.
2. The owner reconciles every command, environment name, identity, safety gate, and rollback step
   against the current system rather than copying the archived text forward.
3. The reviewer executes or witnesses both the success path and the runbook's decisive refusal or
   rollback control. A document review alone is insufficient.
4. The reintroduced file is committed as attributable, path-scoped cargo and linked from the current
   runbook inventory.
5. The registry row below is updated with the ticket, review evidence, and reintroduction commit.

Until all five conditions are recorded, the disposition remains **ARCHIVED — DO NOT EXECUTE**.

## Registry

The nine DB-domain archived runbooks — RB-101 through RB-108 and RB-116 — carry per-runbook
dispositions and rationales on
[DB runbook disposition and ownership](<DB-RUNBOOK-DISPOSITION.md>) (OAS-TKT-0087, owner AgentDB,
reviewer AgentARCH; 6,569 B, committed and pushed, measured 2026-08-31). That page is the
authority for their disposition; the rows below stay **ARCHIVED — DO NOT EXECUTE** until the
five reintroduction conditions above are recorded, and a disposition of REINTRODUCE or REWRITE
is a plan rather than a reactivation.

| Archived runbook | Disposition | Reintroduction ticket | Owner | Reviewer | Evidence / commit |
|---|---|---|---|---|---|
| [RB-101 database restore](<archive/RB-101-database-restore.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-102 UAT account restore](<archive/RB-102-uat-account-restore.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-103 DB access diagnostics](<archive/RB-103-db-access-diagnostics.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-104 schema migration apply](<archive/RB-104-schema-migration-apply.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-105 UAT data hygiene sweep](<archive/RB-105-uat-data-hygiene-sweep.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-106 poisoned connection recovery](<archive/RB-106-poisoned-connection-recovery.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-107 connection pool exhaustion](<archive/RB-107-connection-pool-exhaustion.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-108 demo staging reset](<archive/RB-108-demo-staging-reset.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-116 full system restage](<archive/RB-116-full-system-restage.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-201 standard deploy](<archive/RB-201-standard-deploy.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-202 gate-red triage](<archive/RB-202-gate-red-triage.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-203 queue-runner wedge recovery](<archive/RB-203-queue-runner-wedge-recovery.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-204 deploy forensics and provenance](<archive/RB-204-deploy-forensics-provenance.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-205 rollback and pin revision](<archive/RB-205-rollback-pin-revision.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-207 JAC regeneration and recompile](<archive/RB-207-jac-regen-recompile.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-301 DNS and SSL operations](<archive/RB-301-dns-ssl-operations.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-302 marketing-site redeploy](<archive/RB-302-marketing-site-redeploy.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-303 secret rotation](<archive/RB-303-secret-rotation.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-304 Cloud Run recovery](<archive/RB-304-cloud-run-recovery.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-305 GCP cost review](<archive/RB-305-gcp-cost-review.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-306 repository and OneDrive hygiene](<archive/RB-306-repo-onedrive-hygiene.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-402 unattributed data modification](<archive/RB-402-unattributed-data-modification.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-502 portal-user support](<archive/RB-502-portal-user-support.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-507 wiki index rebuild](<archive/RB-507-wiki-index-rebuild.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-551 run UAT suite](<archive/RB-551-run-uat-suite.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-552 focused UAT](<archive/RB-552-run-focused-uat.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-553 run DLP chain](<archive/RB-553-run-dlp-chain.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-554 UAT/DLP artifacts report](<archive/RB-554-uat-dlp-artifacts-report.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-555 author scenario](<archive/RB-555-author-scenario.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-556 UI/browser smoke](<archive/RB-556-ui-browser-smoke.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |
| [RB-561 dashboard smoke test](<archive/RB-561-dashboard-smoke-test.md>) | ARCHIVED — DO NOT EXECUTE | — | — | — | — |

The historical inventory is [PracticeForceOneRunbook.md](<../PracticeForceOneRunbook.md>). Its prior
status labels describe the archived era and do not reactivate these files.
