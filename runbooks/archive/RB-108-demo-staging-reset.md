# RB-108 — Demo / Staging Data Reset & Reseed

**Covers:** returning the database to a known seeded baseline — before a demo, after destructive testing, or as the DLP chain's full-restage fallback (when ClearDLP/RB isn't enough).

## Trigger
- Need a clean, predictable dataset; staging accumulated junk; a demo needs a known patient set.

## Preconditions & access
- RB-103 DB access; the seed scripts in `bin/`.
- **⚠️ This is a destructive operation.** Confirm the target is the shared dev/UAT instance and NOT anything customer-facing (there is no prod yet — but RB-307 changes that at launch).

## ⚠️ What the full reset actually clears (verified against code 2026-06-20)
`reset-and-reseed.bat` runs `util/CleanDb.script`, whose `tablesToTruncate` list ends with
`users`, `practices`, `organizations` and executes `TRUNCATE TABLE <t> CASCADE` on each —
**with no `WHERE` clause and no preserved-account guard.** Consequences:
- **All staff/user accounts are deleted, including `ptm@esarks.com`.** There is *no* exception for ptm.
- **All portal accounts (`portal_users`) are deleted** via CASCADE from the truncated roots.
- Practices and organizations are removed too — the entire tenant tree is rebuilt by the reseed.

So after a full reset, **every login is gone** and RB-102 re-provisioning is mandatory, not optional.
(If a future requirement is to spare `ptm@esarks.com` across a reset, CleanDb would need an
explicit guard — e.g. delete-with-`WHERE email <> 'ptm@esarks.com'` instead of `TRUNCATE` on
`users` — which it does **not** have today. Do not assume ptm survives.)

## Steps
1. **Decide scope.** Full restage (everything) vs targeted reseed (one fixture set). For the DLP chain prefer **ClearDLP** (identity-scoped, S0) — full restage is the fallback only. Prefer a targeted reseed whenever possible precisely because the full clear takes *all* accounts (see warning above).
2. **Account loss is expected on a full clear.** The full path WILL delete `users` and `portal_users` (including `ptm@esarks.com`) via `TRUNCATE ... CASCADE`. Do not rely on any account surviving — plan to re-provision via RB-102 (step 4). A targeted reseed (step 3, seeders only) leaves accounts intact.
3. **Run the reset/reseed:**
   ```powershell
   cmd /c bin\reset-and-reseed.bat        # full clear + reseed (Windows)
   ```
   or targeted seeders:
   ```powershell
   powershell -File bin\seed-practice-ehr-fixtures.ps1
   powershell -File bin\seed-high-risk-fixtures.ps1
   powershell -File bin\seed-fee-schedules.ps1
   powershell -File bin\seed-charge-optimization-fixtures.ps1
   ```
4. **Re-provision ALL accounts** (mandatory after a full clear — every account was truncated, ptm included): RB-102 (uat-harness + org-B), plus any portal logins needed for the demo.
5. **Verify the baseline manifest:** expected counts of reference data (ICD/CPT/meds/payers), org/practice/providers, and zero leftover test artifacts.

## Verification
- Seeded counts match the expected manifest; UAT login works; a smoke characterization domain runs green.

## Rollback / abort
- A reset is not reversible without a backup — that's why scope (step 1) and account protection (step 2) come first. There is no undo; choose targeted reseed over full clear when possible.

## Escalation
- If the reset wiped something it shouldn't (the recurring risk) → RB-402 + RB-102/RB-101 recovery.

## Last rehearsed
Seed scripts used throughout MR2–MR4; `validate-mr2-demo-reset-procedure.ps1` documents the demo-reset path. *Status: 🟡 scripts proven, procedure formalized 2026-06-13.*
