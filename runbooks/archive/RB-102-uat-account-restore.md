# RB-102 — UAT / Gate Account Restore

**Covers:** restoring `uat-harness@esarks.com` (org-A admin) and `uat-org2@test.practiceforceone.local` (org-B) after a users-table wipe. **Performed live:** 2026-06-10 and 2026-06-12.

## Trigger
- The characterization gate fails at login: `Login failed (HTTP 401) ... AUTH_FAILED` from `uat-characterize.ps1`.
- Any agent reports both UAT accounts returning 401 on a build that was previously green (data change, not code).

## Preconditions & access
- gcloud authed on the build machine (ptm@esarks.com session) — used for Secret Manager.
- psql 17 at `C:\Program Files\PostgreSQL\17\bin\psql.exe`.
- DB bootstrap: `. bin\db-env.local.ps1` (machine-local, gitignored) — provides `Invoke-PfoSql`.

## Steps

1. **Diagnose: is the row gone, or is the password wrong?** Register-probe (non-destructive *except* it creates a pending registration you must clean in step 4):
   ```bash
   curl -s -w ' [HTTP %{http_code}]' -X POST "https://claimsprocessing-api-jlf45pqlma-uc.a.run.app/api/auth/register" \
     -H "Content-Type: application/json" \
     -d '{"email":"uat-harness@esarks.com","password":"ProbeOnly#NotReal1","firstName":"Probe","lastName":"DoNotUse"}'
   ```
   - HTTP 200 "Verification code sent" → **the user row is GONE** (wipe). Continue.
   - "email exists" error → row exists, password/hash problem → different book (check FieldCipher/hash format; escalate).
2. **Assess blast radius:**
   ```powershell
   Invoke-PfoSql "SELECT COUNT(*) FROM users"          # wipe signature: 1 (founder only)
   Invoke-PfoSql "SELECT COUNT(*) FROM portal_users"    # wipe signature: 0
   Invoke-PfoSql "SELECT 'practices',COUNT(*) FROM practices UNION ALL SELECT 'patients',COUNT(*) FROM patients UNION ALL SELECT 'claims',COUNT(*) FROM claims"
   ```
   If clinical/RCM tables are ALSO empty this is a bigger incident → RB-101 (restore) + RB-402 (investigation); post 🚨 to AGENTS.md before proceeding.
3. **Generate a PBKDF2 hash for the documented password** (`UatHarness#2026`) — the app uses PBKDF2WithHmacSHA256, 16-byte salt, 65536 iterations, 256-bit, format `base64(salt):base64(hash)` (NOT bcrypt):
   ```powershell
   $salt = New-Object byte[] 16; [Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($salt)
   $pb = New-Object Security.Cryptography.Rfc2898DeriveBytes("UatHarness#2026", $salt, 65536, [Security.Cryptography.HashAlgorithmName]::SHA256)
   $hash = [Convert]::ToBase64String($salt) + ":" + [Convert]::ToBase64String($pb.GetBytes(32))
   ```
4. **Clean the probe + INSERT the harness row** (org-A taken from the founder row):
   ```sql
   DELETE FROM pending_registrations WHERE email = 'uat-harness@esarks.com';
   INSERT INTO users (id, org_id, email, password_hash, first_name, last_name, role, status, email_verified, email_verified_at, mfa_enabled, is_active, created_at, updated_at)
   SELECT gen_random_uuid(), org_id, 'uat-harness@esarks.com', '<HASH>', 'UAT', 'Harness', 'admin', 'active', true, CURRENT_TIMESTAMP, false, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
   FROM users WHERE email = 'ptm@esarks.com';
   ```
5. **Verify harness login** (expect `success:true` + JWT):
   ```bash
   curl -s -X POST .../api/auth/login -H "Content-Type: application/json" -d '{"email":"uat-harness@esarks.com","password":"UatHarness#2026"}'
   ```
6. **Re-provision org-B** (sanctioned script; creates a NEW org+user — old ids die with the wipe):
   ```powershell
   powershell -ExecutionPolicy Bypass -File bin\provision-uat-org2.ps1
   ```
   Record the new org/user ids in AGENTS.md — anything that pinned the old ids must update.

## Verification
- Both logins return JWTs; a domain characterization run (e.g. `uat-characterize.ps1 rcm`) goes green.

## Rollback / abort
- The INSERT is additive; to undo, `DELETE FROM users WHERE email='uat-harness@esarks.com'`. No other state is touched.

## Escalation
- If login still 401 after a correct INSERT: dump the row's `password_hash` format and compare to a fresh PasswordHelper output (suspect FieldCipher wrapping or hash-format drift). Post findings to AGENTS.md tagged 🚨.
- ALWAYS post the wipe itself to AGENTS.md with the time window (audit_log `login_failed` boundaries) + roll-call, per the standing investigation (RB-402).

## Last rehearsed
2026-06-12, Agent1 — live incident (third wipe). Previous: 2026-06-10, Agent1.
