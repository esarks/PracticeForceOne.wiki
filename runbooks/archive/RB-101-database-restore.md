# RB-101 — Database Restore (full + point-in-time)

**Covers:** recovering Cloud SQL data after destruction/corruption. ⚠️ **Status: 🔴 NOT YET REHEARSED — and operator-controlled backups are currently POSTPONED for cost (MR5 L2).** This runbook is the *design*; it is not safe to assume it works until L2 lands and a rehearsal (step Verify) succeeds. Until then, prevention (RB-402, ClearDLP, StagingRoutes hardening) is the real defense.

## Trigger
- Irrecoverable data loss/corruption that reseeding (RB-108) and account-restore (RB-102) cannot fix.

## Preconditions & access
- gcloud with Cloud SQL Admin on project `claimsprocessing`.
- **The hard dependency:** an actual backup must exist. GCP Cloud SQL provides automated daily backups by default unless disabled — verify: `gcloud sql backups list --instance=claimsprocessing-db --project=claimsprocessing`. PITR requires binary logging / `point_in_time_recovery` enabled on the instance (an L2 deliverable — confirm it's on; if off, only daily snapshots exist).

## Steps
1. **STOP writes first** to avoid restoring over a moving target: divert traffic (RB-205 to a maintenance/no-write state) or scale the service to 0 if a true restore is underway.
2. **Pick the recovery point:**
   ```
   gcloud sql backups list --instance=claimsprocessing-db --project=claimsprocessing
   ```
   Choose the latest backup BEFORE the corruption window (use RB-402 to know the window).
3. **Restore.** Two modes:
   - **In-place from a backup** (overwrites the instance — destructive to anything after the backup):
     `gcloud sql backups restore <BACKUP_ID> --restore-instance=claimsprocessing-db`
   - **PITR to a NEW instance** (safer — restores to a timestamp on a clone, then you cut over):
     `gcloud sql instances clone claimsprocessing-db claimsprocessing-db-restore --point-in-time '<RFC3339 ts>'`
4. **Verify the restored data** on the clone (RB-103 against the clone host): the lost rows are back, counts sane, no obvious corruption.
5. **Cut over:** point the app at the restored instance (update `DB_HOST` secret/env + redeploy) OR promote the clone. Re-point, redeploy, verify `/api/health` + a login + a read of the recovered data.
6. **Reconcile the gap:** anything written between the restore point and now is lost — identify and re-apply from other sources if possible (audit_log, EDI files, etc.).

## Verification
- Recovered rows present; app serves against the restored instance; a characterization smoke passes. **The rehearsal (doing all of the above to a scratch instance with a seeded marker row and confirming it returns) is what flips this runbook from 🔴 to Done.**

## Rollback / abort
- Restoring to a NEW instance (mode b) is the safe default precisely because it's non-destructive to the original until you cut over. In-place restore (mode a) has no undo — prefer clone+cutover.

## Escalation
- No backup exists / backups were disabled → data is unrecoverable; this is the catastrophic case L2 exists to prevent. Escalate to founder immediately; document the loss.

## Last rehearsed
**NEVER.** Blocked on L2 (backups postponed for cost). This is the highest-priority 🔴 runbook for the launch bar.
