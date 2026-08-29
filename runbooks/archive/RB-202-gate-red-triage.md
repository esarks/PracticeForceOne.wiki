# RB-202 — Deploy-Gate RED Triage

**Covers:** the decision tree when the characterization gate goes RED (pre-enqueue or post-deploy). On 2026-06-12 alone, all four branches of this tree fired on real incidents — this book is that day, generalized.

## Trigger
- `enqueue-deploy.ps1` refuses with `[gate] RED ... deploy NOT queued`.
- The post-deploy gate writes a `post-deploy-gate-FAILED-*.json` marker.
- Any suite run reports `N/M passed; K failed`.

## Preconditions & access
- Repo at HEAD (`git pull` FIRST — branch 2 below is common enough that this is step zero).
- RB-103 (DB access) and RB-204 (provenance) available as sub-procedures.

## Steps — the decision tree

**0. Pull HEAD and re-read the failure line.** Identify: which scenario, which assertion, deterministic or flake (the suite auto-retries once — `RETRY-FAIL` = deterministic).

**1. Is it AUTH? (`Login failed (HTTP 401)`)**
→ The gate can't even start: UAT accounts are broken → **RB-102** (account restore). Signature: both org-A harness and org-B fail. After restore, re-run.

**2. Is the scenario itself stale? (the false-RED class)**
→ Check whether the failing scenario's file changed recently: `git log --oneline -3 -- bin/uat-characterize.ps1`. If a teammate fixed/changed the scenario after your checkout, your run used the OLD assertion against NEW behavior (or vice versa). The 06-12 lesson, verbatim: *a stale scenario file produces a false RED that mimics a code regression — confirm HEAD before re-running the gate during an active fix.* Pull, re-run, done.

**3. Does the live build actually contain the code you think? (the provenance branch)**
→ **RB-204**: read `/api/health` provenance, confirm the expected commit is an ancestor, confirm traffic serves the new revision. If the fix never shipped (queue wedge → **RB-203**; build failed → read the deploy-FAILED marker/transcript), fix the delivery, not the code.

**4. Is it data, not code? (the accumulation/fixture branch)**
→ Same build was green earlier today + nothing in the scenario's code path changed → suspect fixture state: **RB-105** (hygiene sweep). Signature: scenarios that seed-and-count, limits crossed, "fresh record absent."

**5. Only now: treat it as a real regression.**
→ Reproduce the scenario's calls manually (each scenario's detail string tells you its endpoints). Identify the breaking commit (`git log` over the route module). Post to AGENTS.md naming scenario + commit + owner lane. Do NOT `-SkipGate` except for the documented emergency form (a fix-deploy for the very thing the gate is catching), and say so in the enqueue reason.

## Verification
- The gate runs green twice consecutively (once = could be timing luck; the suite has known warm-up flakes right after deploy — re-run after ~45s before celebrating or panicking).

## Rollback / abort
- Triage is read-only until a branch book takes over; each branch book carries its own rollback.

## Escalation
- Two different scenarios RED in unrelated domains simultaneously → suspect platform-level causes first (DB conn state → RB-106/107 signatures; instance recycling; wipes).
- A money-math or tenant-isolation scenario RED is **always** treated as real until proven otherwise — never the data-artifact assumption first.

## Last rehearsed
2026-06-12 — branches 1 (account wipe), 2 (stale med-reconcile scenario), 3 (1580 acceptance forensics), 4 (E2 backlog) all fired live.
