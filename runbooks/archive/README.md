# Archived Runbooks

> **ARCHIVED 2026-08-29 BY FOUNDER DIRECTION — DO NOT EXECUTE.** These files are retained as
> historical evidence. The active reintroduction policy and per-file registry are in
> [`runbooks/README.md`](<../README.md>). A file returns to operational use only through that
> governed process.

Historical runbooks for PracticeForceOne and its platform. The prior master inventory is [PracticeForceOneRunbook.md](<../../PracticeForceOneRunbook.md>) at the wiki root.

Naming convention: `RB-<number>-<short-name>.md` (e.g., `RB-101-db-restore.md`). Each runbook follows the template defined in the inventory. A runbook is not Done until a person who didn't write it has executed it once (the rehearsal rule).

## Written runbooks (31)

Historical catalog + numbering scheme + the 🔴/🟡/future list: [PracticeForceOneRunbook.md](<../../PracticeForceOneRunbook.md>).

**100s — Database & data:** [RB-101](<RB-101-database-restore.md>) restore (🔴 not rehearsed) · [RB-102](<RB-102-uat-account-restore.md>) account restore (rehearsed ×2) · [RB-103](<RB-103-db-access-diagnostics.md>) DB access · [RB-104](<RB-104-schema-migration-apply.md>) migration apply · [RB-105](<RB-105-uat-data-hygiene-sweep.md>) data hygiene · [RB-106](<RB-106-poisoned-connection-recovery.md>) 25P02 recovery · [RB-107](<RB-107-connection-pool-exhaustion.md>) pool exhaustion · [RB-108](<RB-108-demo-staging-reset.md>) reset/reseed

**200s — Deploy & release:** [RB-201](<RB-201-standard-deploy.md>) standard deploy · [RB-202](<RB-202-gate-red-triage.md>) gate-RED triage · [RB-203](<RB-203-queue-runner-wedge-recovery.md>) queue wedge · [RB-204](<RB-204-deploy-forensics-provenance.md>) provenance forensics · [RB-205](<RB-205-rollback-pin-revision.md>) rollback (🔴) · [RB-207](<RB-207-jac-regen-recompile.md>) JAC regen/recompile

**300s — Infrastructure:** [RB-301](<RB-301-dns-ssl-operations.md>) DNS/SSL · [RB-302](<RB-302-marketing-site-redeploy.md>) marketing redeploy · [RB-303](<RB-303-secret-rotation.md>) secret rotation (🔴) · [RB-304](<RB-304-cloud-run-recovery.md>) Cloud Run recovery · [RB-305](<RB-305-gcp-cost-review.md>) cost review · [RB-306](<RB-306-repo-onedrive-hygiene.md>) repo/OneDrive hygiene

**400s — Security:** [RB-402](<RB-402-unattributed-data-modification.md>) data-modification investigation (rehearsed ×3)

**500s — App ops:** [RB-502](<RB-502-portal-user-support.md>) portal support · [RB-507](<RB-507-wiki-index-rebuild.md>) wiki index

**550s — Testing & UAT execution (the tester's desk):** [RB-551](<RB-551-run-uat-suite.md>) run the suite · [RB-552](<RB-552-run-focused-uat.md>) focused domain/scenario · [RB-553](<RB-553-run-dlp-chain.md>) run the DLP chain · [RB-554](<RB-554-uat-dlp-artifacts-report.md>) read/report artifacts · [RB-555](<RB-555-author-scenario.md>) author a scenario · [RB-556](<RB-556-ui-browser-smoke.md>) UI/browser smoke · [RB-561](<RB-561-dashboard-smoke-test.md>) dashboard smoke (🔴)

**Restage:** [RB-116](<RB-116-full-system-restage.md>) full system restage (orchestrates RB-108/102/111)

*🔴 = written but not yet rehearsed (the rehearsal flips it to fully Done).*
