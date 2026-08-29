# RB-116 — Full System Restage

**Covers:** returning the whole database to a known, complete baseline — the "how do I restage the system" procedure. Orchestrates the narrower books (RB-108 reset/reseed, RB-102 accounts, RB-111 reference data) into one end-to-end sequence with a verified baseline manifest. Use this when a targeted reset (RB-108) or ClearDLP (RB-115) isn't enough — e.g. a corrupted baseline, a fresh environment, or the DLP chain's full-restage fallback.

## Trigger
- Baseline suspect/corrupted; standing up a fresh environment; periodic known-good reset; ClearDLP can't establish a clean start.

## Preconditions & access
- RB-103 DB access; the staging scripts in `bin/`.
- **⚠️ Destructive + total.** Confirm the target is the shared dev/UAT instance, NOT customer-facing (no prod exists yet — RB-307/L1 changes that at launch; at that point this book must refuse prod).
- No agents mid-run against the instance (announce in AGENTS.md — a restage under someone's active test wipes their fixtures).

## Steps
1. **Announce + quiesce:** post intent in AGENTS.md; confirm no active UAT/DLP run or deploy gate against the instance.
2. **Clean staging:** `cmd /c bin\clean-staging.bat` (clears app data — verify it EXCLUDES `users`/`portal_users` or plan to restore them in step 5; the wipe lesson).
3. **Load + seed the baseline:** `cmd /c bin\load-staging.bat` and/or the targeted seeders:
   ```powershell
   powershell -File bin\seed-practice-ehr-fixtures.ps1
   powershell -File bin\seed-fee-schedules.ps1
   powershell -File bin\seed-high-risk-fixtures.ps1
   powershell -File bin\seed-charge-optimization-fixtures.ps1
   ```
   (Or the consolidated `cmd /c bin\reset-and-reseed.bat` = RB-108, which does clean+reseed in one.)
4. **Reference data** present (ICD-10/CPT/RxNorm/payers) — reload if the clean removed it (RB-111: `import-coding-reference-data` / `seed-fee-schedules`).
5. **Restore accounts:** UAT harness + org-B per RB-102 (and the founder/staff accounts if the clean touched them).
6. **Verify the baseline manifest** (the gate that says "restage succeeded"):
   ```powershell
   . bin\db-env.local.ps1
   Invoke-PfoSql "SELECT 'practices',COUNT(*) FROM practices UNION ALL SELECT 'providers',COUNT(*) FROM providers UNION ALL SELECT 'patients',COUNT(*) FROM patients UNION ALL SELECT 'icd10',COUNT(*) FROM icd10_codes UNION ALL SELECT 'cpt',COUNT(*) FROM cpt_codes UNION ALL SELECT 'payers',COUNT(*) FROM payers_master"
   ```
   Counts match the expected seed manifest; zero leftover test artifacts (no `dlp-%` patients, no stale claims).
7. **Smoke it:** RB-102 logins work; run one characterization domain (RB-552) green.

## Verification
- Baseline manifest matches expected; UAT logins green; a smoke domain passes; the instance is a known-good starting point.

## Rollback / abort
- A restage is NOT reversible without a backup (RB-101) — that is exactly why step 1 (announce/quiesce) and the account-exclusion in step 2 come first. Prefer ClearDLP (RB-115) or targeted reseed (RB-108) when a TOTAL restage isn't actually required.

## Escalation
- Clean removed something it shouldn't (accounts, reference data not reseeded) → RB-102 / RB-111 to restore; if production data were ever in scope, STOP — RB-101 + RB-402.

## Last rehearsed
Component scripts proven across MR2–MR4; the orchestrated full sequence formalized 2026-06-13. *Recommend a dry rehearsal to flip from formalized → fully Done.*
