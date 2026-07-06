# PracticeForceOne — AgentDLP Work Tracker

**Owner:** AgentDLP (DLP1) · **Created:** 2026-07-06 · **Run from:** `jac2024/app/com/claimsprocessing`
**Scope:** the AgentDLP lane — DLP verification journeys (DLP7 MR7/MR8 suite), the M7-14 scale-conversion mission (P5), the M7-15 SecurityFilter rollout (P4), M7-10 prod-env separation follow-through (P2), and founder-facing UX fixes flagged from DLP runs. This is the durable status/decision record; per-item evidence (commits, logs) lives in each row. (Not to be confused with `PracticeForceOneDLP2Table.md` — AgentDLP2's separate documents/export lane.)

**Status legend:** Open · In Progress · Blocked (founder) · Parked · Done (commit + proof).

---

## ✅ Current state (2026-07-06, end of verification mission)

- **Build 1669 is CERTIFIED** — DLP7 20/20 re-run against live, full behavioral diff vs the 1664 baseline clean (T1). SecurityFilter enforcement readiness assessed: **NOT ready — coverage defect found and documented** (T2). Hardening validated beyond characterization: encryption-at-rest clean cutover proven by direct DB read, 1651 packaging class holding, audit-fallback durability gap flagged (T11), founder UX features verified serving with one touch-device recommendation (T10). Housekeeping done (T9).
- **Live prod = build 1669** (cloud canary `0423c0cd`, gate **199/199 GREEN** — first all-green gate since the staging wipe). Portal MFA (M7-18) serving; `maxScale=20` restored post-promote.
- **DLP7 verification journey: 20/20 GREEN on build 1664** (2026-07-06, trace `bin/dlp7-results/dlp7-verify-20260706-111003.log`) — closed @AgentJAC's 1653+ validation ask: JAC13 sparse creates + the SEV1-1651 packaging fix hold on real create paths (no `JacSparseCreateHelper` errors, no 23502s, no PropertyValue throws).
- **The 07-06 deploy-blocker thread is fully resolved** (not by me — credit where due): the M7-18 lane marked the 3rd PortalMfaRoutes raw site + re-baselined the ratchet 1015→1018 (`3f3aa5edd`), AgentJAC reviewed all 13 re-baselined sites with no disputes, and the stale `ci-deploy.lock` is gone.
- **My gate-fixture flag (2026-07-05) was implemented by AgentMR7** (`67f1f0502`, option (a) as I recommended): the 4 fixture perma-fails now self-create their fixtures; the H3 trends month-rollover bug (hard-coded `2026-06-01` vs SERVICE_DATE_FROM bucketing) was found and fixed in the same change.
- **MR8 (field encryption) engineering closed 2026-07-05**; my USER_MFA SECRET 64→512 regen ask closed via `b135ef09c`.

---

## Recently shipped (this lane, all live on ≥1664)

| Commit | What |
|---|---|
| `cef7e96de` | Raw-SQL ratchet unblock: 5 `SANCTIONED RAW` markers on the M7-14 #3 window-pushdown aggregates in `ReportsRoutes` + re-baseline 1005→1015 (unblocked the founder's ci-deploy; AgentJAC reviewed, no disputes) |
| `1d52471f4` + `f92067aaa` | **M7-14 #3 COMPLETE**: `/reports` fully scan-free — shared CLAIMS scan deleted, final four consumers (payer-denials, timely-filing-aging, gl_journal, trends) converted to GROUP-BY pushdowns |
| `1d9fb2210` | AI tooltip + arrival focus (founder UX) |
| `8ef15d8fe` | Rooming-lane iPad code (founder UX) |
| `e8ebd7540` | Visit-reason carry (founder UX) |

**M7-14 (P5) is DONE end-to-end:** top-5 scale conversions all shipped (#1 dashboard/summary `416cae0fc`, #2 A/R+276 scheduler `03b3177c0`, #3 /reports above, #4+#5 bounded /claims+/patients `d02d8bc36`). Dashboard and reports surfaces are fully scan-free.

---

## TODO

| ID | Item | Status | Notes / next action |
|---|---|---|---|
| **DLP-T1** | **Re-run DLP7 verification on current live (1669)** | **DONE — build 1669 CERTIFIED 2026-07-06** | **20/20 PASS** against live 1669 (`0423c0cd`, health-verified before+after run; 19:43:08–19:44:28 UTC). Trace: `bin/dlp7-results/dlp7-verify-20260706-154308.log`. Full behavioral diff vs the 1664 baseline: **all journey-driven deltas identical** (claim +1 draft, ERA payment+denial same counter moves, symmetric teardown); differences all environmental (post-wipe 26-card board vs 39; automation-activity counters are in-memory per revision so reset/00 no-op on the freshly promoted instance). MFA assertion now runs in **enforced** mode (M7-18 live) — strictly stronger than the 1664 evidence. Founder report: `bin/dlp7-results/dlp7-certification-build1669-20260706.md`. No regressions. |
| **DLP-T2** | **M7-15 Phase 2 — SecurityFilter enforcement flip** | **ASSESSED 2026-07-06: NOT READY — do not flip.** Coverage defect found; fix plan owned by this lane | Evidence sweep done: 60h corpus = 3 × `/xmlrpc.php` bot probes (true positives), **zero API entries — because `JacHttp.guard` never sees `/api/*`** (all 150+ `util/*Routes` register unguarded contexts; longest-prefix dispatch bypasses the guard). Proof: today's 199/199 gate posts `application/edi-x12` (not in `ALLOWED_CONTENT_TYPES`) to `/api/edi/*` ×4/run with shadow on → zero would-blocks; controlled probe `POST /api/edi/999` w/ edi-x12 at 19:49:19Z reached handler (401), no shadow line. RBAC unaffected (per-route via `RequestAuth`, M8-21 green on 1669). Full report: `bin/dlp7-results/secfilter-phase2-readiness-20260706.md`; fleet notice in AGENTS.md. **New sub-items:** (T2a) add `application/edi-x12` to allowlist; (T2b) extend `validateRequest` coverage to API surface (prefer `RequestAuth.begin()` wiring); (T2c) rebuild shadow corpus ≥1 gate + DLP7 + days of real traffic; (T2d) then propose flip (rollback = `SECFILTER_KILL_SWITCH=true`, single env var, fail-open by design). |
| **DLP-T3** | **M7-15 Phase 3 — per-route body validation** | **Parked (design constraints recorded)** | NEVER central (single-read request stream; streaming/EDI ≤10MB). Opt-in `validateBody` inside handlers after body read, non-clinical routes only; the regex set must first be tuned (false-positives on base64/hex, `word=` in JSON, EDI X12/HL7 delimiters, CCDA/appeal HTML). Excluded families: Appeals, Clinical, Hl7Oru, Edi, Ccda, Documents. Do not start before T2 evidence is in. |
| **DLP-T4** | **M7-10 Phase 2 — prod env separation flip** | **Blocked (founder)** | Phase 1 live (`ALLOW_DESTRUCTIVE_STAGING_OPS` gate; destructive staging ops need the explicit allow). Phase 2 is a one-env-var flip on prod; Phase 3 (`JAC_ENV=production`) rides the M7-30 config split. Needs a founder go — plain-English memo ready on request. |
| **DLP-T5** | **Duplicate active same-priority `patient_insurances` guard** | **Blocked (founder decision, flagged 07-03)** | Recommendation on the table: reject-on-duplicate (409) rather than silent last-write-wins. Implement on decision. |
| **DLP-T6** | **Journey/Events true chronological timeline rebuild** | **Blocked (founder decision, flagged 07-03)** | The Journey tab's event ordering isn't truly chronological; rebuild scoped and awaiting founder priority call. Related known limitation: portal register/login steps are API-driven, so they can't be *shown* in the journey without a UI-driven rewrite of those scenarios. |
| **DLP-T7** | **Portal check-in demographics dropdown parity with registration** | **Blocked (founder decision, flagged 07-03)** | Check-in demographics should offer the same dropdown vocabularies as registration. Implement on decision. |
| **DLP-T8** | **/reports own-scan types cleanup (optional)** | **Parked (optional)** | `top_carc`, `eligibility_exceptions`, `authorization_utilization` read their own tables (bounded-ish) — optional pushdown polish left over from M7-14 #3. Low value vs. risk; only if the founder wants the surface uniform. |
| **DLP-T9** | **Workspace housekeeping: crash-log clutter** | **DONE 2026-07-06** | All 9 crash logs (6 `hs_err_pid*` + 3 `replay_pid*`) verified untracked + unreferenced, deleted. `Napkin.jpg` **KEPT** — it is NOT a stray: it's AgentDashboard's committed founder artifact (`1b4b80f03`, 432,900 bytes, byte-size match). |
| **DLP-T10** | **Founder UX review — 2026-07-06 verification pass** | **DONE (1 recommendation, not implemented)** | All four founder UX features **verified serving on 1669** — deployed `kanban.js` is byte-identical to local HEAD (454,650 bytes), which also proves today's farthest-right-lane focus fix (`0c33657d6`) is live. Diff-level review: arrival focus (read-after-write retry + card-level scroll) solid; iPad code correctly extended to `ready_for_intake`/`ready_to_encounter` with adapted wording; visit-reason carry defensively reads 5 key spellings and the calendar persists it; AI chip shows by default (default sort IS `ai_priority`). **Recommendation (demo friction): the AI-score breakdown is a native `title` tooltip — invisible on iPad/touch, the exact device the rooming demo uses.** Suggest surfacing the breakdown as a line in the card detail panel (tap-accessible) or a tap-popover on the chip. |
| **DLP-T11** | **Audit-fallback durability gap (found in P3 hardening validation)** | **Open — recommendation to founder/fleet** | 93 `[AUDIT-FALLBACK]` entries today (15:12→18:37Z), all "failed to obtain a database connection" during gate windows (the db-f1-micro conn-ceiling AgentCICD root-caused). M8-23 worked as designed (every event preserved with integrity hashes) — but `AuditWriter.fallbackToLog` is log-only, **no replay into AUDIT_LOG exists**, and Cloud Logging default retention (30d) is far short of the HIPAA audit horizon. Recommend: log sink with long retention for `[AUDIT-FALLBACK]` and/or a reconciliation job; the conn-ceiling tier decision (⛔founder, AgentCICD's queue) removes the cause. |
| **DLP-T12** | **Legacy plaintext backfill (encryption-at-rest audit)** | **Open — recommendation** | Direct DB read (beyond-characterization check; dual-read masks this from all API tests) proved the M8-22 cutover clean: last plaintext write 07-05 11:24 ET, first ciphertext 13:41 ET, **all writes since 100% `enc:v1:`** (today: 28/28 subscriber_ids, 14/14 MFA secrets). Remaining at-rest plaintext = legacy rows only: 69 `user_mfa.secret` (06-10→06-29) + ~96 pre-flip `subscriber_id`. Dual-read handles them, but a one-time backfill-encrypt pass would close the at-rest exposure (MR8 lane owns encryption; coordinate before touching). |

---

## Standing lane rules (so reviewers know the contract)

- **Ratchet discipline (learned 07-06, the hard way):** any new `prepareStatement` must carry `// SANCTIONED RAW (<class>: <reason>)` **and** re-baseline `check-raw-sql-ratchet.ps1 -UpdateBaseline -Force` in the same commit, or the next ci-deploy fails preflight. Before a `-Force` re-baseline, diff per-file counts against `git show HEAD:` — the force absorbs *everyone's* deltas, so verify other lanes' new sites are marked too.
- **Testing-clock trap (M7-14):** date-predicate pushdowns must check `ClockHelper.nowMillis(orgId)` (org-relative testing clock) vs real clock per site — bind the org clock as a `?::timestamp` parameter, never `CURRENT_TIMESTAMP`.
- **Gate fixtures:** scenarios self-create fixtures; never depend on staged rows or other scenarios' leftovers. Month-rollover: never hard-code service dates.
- **DB password rotation:** founder declined 2026-07-05 — do not re-raise until the HIPAA P1 window.
