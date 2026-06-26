# RB-205 — Rollback / Pin Previous Revision

**Covers:** getting off a bad build fast by routing traffic back to a known-good Cloud Run revision. ⚠️ **Status: 🔴 never performed** — the mechanics are standard but unrehearsed; the CICD MR (C3.3) will formalize the full break-glass story.

## Trigger
- A deployed build is serving and is bad: post-deploy gate RED, app errors, a regression confirmed live.

## Preconditions & access
- gcloud Cloud Run admin (us-central1). A known-good prior revision must exist (it does — Cloud Run keeps revision history).

## Steps
1. **Identify the last-good revision:**
   ```
   gcloud run revisions list --service claimsprocessing-api --region us-central1 --limit 10 --format="table(name, creationTimestamp, status.conditions[0].status)"
   ```
   Cross-check against BUILD-STATUS.md / RB-204 provenance to know which build number was last green.
2. **Pin 100% traffic to it** (instant, no rebuild):
   ```
   gcloud run services update-traffic claimsprocessing-api --region us-central1 --to-revisions <GOOD_REV>=100
   ```
3. **Verify:** `/api/health` shows the GOOD build number; the regression is gone.
4. **Fix forward:** the bad code is still in the tree/at HEAD — fix it, then deploy normally (RB-201). Pinning is a tourniquet, not a cure; don't leave traffic pinned to an old revision indefinitely (it diverges from HEAD).
5. **Communicate:** AGENTS.md — note the rollback, which build was pinned, and that HEAD now contains un-deployed (broken) code so no one deploys HEAD until it's fixed.

## Verification
- Health shows the good build; the regression scenario passes again; team is told HEAD is ahead of prod.

## Rollback / abort (of the rollback)
- `update-traffic` back to `<NEW_REV>=100` or to latest. Fully reversible — that's why it's the safe emergency move.

## Escalation
- No good revision exists / the cause is data or DB (not the build) → rollback won't help; go to the relevant data/DB book (RB-101/106/107) instead.
- Post-CICD-cutover, if Cloud Build itself is down and you can't even pin → RB-206 break-glass (C3.3 deliverable).

## Last rehearsed
**NEVER.** P0 for the launch bar — a product with no rehearsed rollback has no safe deploy.
