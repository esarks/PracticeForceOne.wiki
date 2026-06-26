# RB-305 — GCP Cost Review & Controls

**Covers:** the periodic spend check and the levers, given the founder's hard constraint that expensive items (backups, scaling) are deferred.

## Trigger
- Monthly review; a budget alert; founder asks "what are we spending?"; before approving any cost-bearing change.

## Preconditions & access
- gcloud billing access; `bin/gcp-cost-controls.ps1`; docs/GcpCostControl.md.

## Steps
1. **Run the cost-controls script** for the current picture: `powershell -File bin\gcp-cost-controls.ps1`.
2. **Know the cost shape** (so a spike is legible): the active footprint is essentially Cloud Build minutes (~$80/mo at ~29 builds/day) + the db-f1-micro instance + Cloud Run (min 0, so near-zero idle) + Artifact Registry storage + minimal Cloud Logging. Anything materially above that is investigate-worthy.
3. **Top spenders to check:** Cloud Build (build frequency × ~15min × pool rate), Cloud SQL (the instance is the fixed floor), Artifact Registry (old image accumulation — prune untagged), Cloud Logging (volume), egress.
4. **Levers that are SAFE/free:** prune old Artifact Registry images (untagged/superseded — but never delete the running digest); set log retention; min-instances stays 0.
5. **Levers that are FOUNDER-GATED (cost):** Cloud SQL tier-up (L4), backups/PITR (L2), raising Cloud Run caps (L4), a dedicated environment (L1). Do NOT enact these without explicit founder approval — they're parked by decision.

## Verification
- Spend explained against the expected shape; any anomaly traced to a specific service; no gated lever enacted without approval.

## Rollback / abort
- Read-mostly. Image pruning is the only mutating action — never prune the currently-served digest (cross-check RB-204 provenance / the running revision's image).

## Escalation
- Unexplained spend spike → identify the service, check for a runaway (e.g. a build loop, a log flood, an orphaned instance) and stop it; AGENTS.md if it implicates an agent's automation.

## Last rehearsed
Script exists from MR4; *Status: 🟡 formalized 2026-06-13.*
