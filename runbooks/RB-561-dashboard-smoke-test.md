# RB-561 — Run the Dashboard Smoke Test

**Covers:** a fast (~5 min) smoke of the event dashboard (`/ui/dashboard.html`) — every table-backed tile populates, tenant scope holds, the provenance badges render, and the **Denials tile deep-links to the open-denials worklist** (navigation check). Tile/number reference and the trust tiers live in [PracticeForceOneDashboardOperatorGuide.md](<../PracticeForceOneDashboardOperatorGuide.md>); this runbook is the executable check.

## Trigger
- After a **data reseed** (RB-108 / RB-116) — confirm the dashboard reflects fresh data.
- After a **dashboard deploy** (new `dashboard.html` or a `Dashboard*Routes` change).
- Before a **demo**, or when validating the Denials tile → worklist deep-link.

## Preconditions & access
- A logged-in user (`/ui/login.html`) with a **practice that has seeded denials + claims** (run post-reseed so the tiles have data and the Denials tile has open denials to link to).
- Target base URL (prod default `https://claimsprocessing-api-jlf45pqlma-uc.a.run.app`); note the build from `GET /api/health` → `provenance.buildNumber`.
- ℹ The Denials tile now just **navigates** to `/ui/worklist.html` — this smoke is **read-only** (no denial-status writes). *(The in-place drawer with real Appeal/Won/Write-off writes was removed 2026-06-16, commit `84bb7a85a`.)* If you want to exercise the actual Appeal/Won/Write-off writes, do that on the worklist against **seeded/disposable** denials (right after a reseed), never against real customer denials.
- Optional page-load layer: RB-556 (`bin\run-ui-smoke.ps1`) with `UI_SMOKE_PAGES="/ui/dashboard.html"`.

## Steps
1. **Page loads.** Open `/ui/dashboard.html`, log in if prompted, select the seeded practice. (Or: `UI_SMOKE_PAGES="/ui/dashboard.html" powershell -File bin\run-ui-smoke.ps1 <baseUrl>`.)
2. **Populate check.** Every 🟢 table-backed tile shows sensible, non-zero numbers matching the seed: **Denials, Revenue Cycle, A/R, KPIs, Risk Rails, Denial Risk Tiers, Top Denial Reasons, Intake, Unread, Deadlines, Events/Feed.** Spot-check the Denials count against the seeded denial set.
3. **Tenant check.** Switch the practice selector to another practice → numbers change; switch back → they restore. (Proves scope; the Automation tile is org-wide by design — skip it here.)
4. **Provenance badge check.** Each tile header shows its tier badge (🟢 Live / 🟡 Computed / 🟠 Volatile / 🔵 Preview); hover one for the tooltip. (Spot-check, not exhaustive.)
5. **Denials deep-link (the core navigation test).** On the **Denials** tile, note the **"Denied"** count, then click **"Open denials worklist"** (the tile's deep-link):
   - The browser navigates to **`/ui/worklist.html`** showing **open denials** for the selected practice.
   - Spot-check that the worklist's open-denial set is consistent with the tile's count (the tile and the worklist read the same `DENIALS` source).
   - This is a **navigation check**, not a closed-loop — the tile no longer mutates denial status. (Working a denial — Appeal/Won/Write-off — happens on the worklist; that's exercised by DLP-H01 / RB-810, not this smoke.)
6. **Skip the non-trustworthy tiers** (don't smoke their exact values — see operator guide §4): **Automation** (volatile, per-instance, resets on deploy), and the **preview stubs** Autopilot / RCM Autopilot / Payer Rule Learning.

## Verification
- All 🟢 table-backed tiles populate with seed-consistent numbers; tenant switch behaves; provenance badges render.
- The **Denials tile deep-links to `/ui/worklist.html`** showing open denials for the selected practice; the worklist's open-denial set is consistent with the tile count.
- No uncaught console errors on load or on the deep-link navigation.

## Rollback / abort
- This smoke is **read-only** end-to-end — the Denials tile only navigates (no denial-status writes since the drawer's removal 2026-06-16). Nothing to roll back. Ctrl-C the browser-smoke safely.

## Escalation
- **All tiles zero** after a known-good seed → data or auth, not a dashboard bug (RB-103 DB access, RB-108 reseed, RB-102 account).
- **Denials tile doesn't navigate / lands on a blank or wrong page** → capture the URL + console; check the tile's link target and that `/ui/worklist.html` loads directly.
- **Page won't load / blank** → app/Cloud Run health (RB-304); CDP can't connect (browser-smoke path) → Chrome path/install.
- **A composite tile (No-Lost-Work / Source Coverage / Action Items) shows an odd number, corrects on reload** → expected partial-load (operator guide §4 🟡), not a defect.

## Last rehearsed
🔴 Not yet rehearsed. The Denials in-place drawer shipped 2026-06-14 (build 1599→1600) and was **removed 2026-06-16** (commit `84bb7a85a`) in favor of a deep-link to `/ui/worklist.html`; this runbook now smokes that navigation. First execution by someone other than the author flips this to Done.
