# RB-556 — Run the UI / Browser Smoke

**Covers:** the browser-level smoke that drives real Chrome via CDP (no Playwright/Puppeteer dependency) — the harness the DLP screenshot pass (RB-560) extends.

## Trigger
- Verify the UI loads/renders after a change; confirm authenticated pages work; the basis for screenshot capture.

## Preconditions & access
- Chrome installed (`CHROME_PATH` env or default `C:\Program Files\Google\Chrome\Application\chrome.exe`).
- Node.js. UAT creds (the smoke logs in).

## Steps
1. **Run the smoke** against the live target:
   ```powershell
   powershell -File bin\run-ui-smoke.ps1 https://claimsprocessing-api-jlf45pqlma-uc.a.run.app
   ```
   or directly: `node tests\ui\browser-smoke.mjs <baseUrl>`.
2. **Scope to specific pages:** `UI_SMOKE_PAGES="/ui/dashboard.html,/ui/claims.html"` (comma/space-separated) to check just those.
3. **How it works** (relevant for extending it): launches headless Chrome, opens a CDP websocket (`createCdp`), `navigateAndWait` per page, `Runtime.evaluate` to assert expected text is present. Dependency-free — raw DevTools protocol.
4. **Read results:** per-page pass/fail (page loaded + expected text found). A fail = the page errored, didn't render, or auth failed.

## Verification
- Each targeted page loads and shows its expected marker text; exit 0.

## Rollback / abort
- Read-only navigation; Ctrl-C safe. It launches/closes its own Chrome instance.

## Escalation
- All pages fail to load → app/auth down (RB-304/RB-102), not a UI bug. CDP can't connect → Chrome path wrong or Chrome not installed.
- **Extension point (RB-560 / MR5 S1):** add `Page.captureScreenshot` after `navigateAndWait` and feed `screens-manifest.txt` from a DLP run to produce the operations-manual PNGs — this harness is the proven base for it.

## Last rehearsed
Browser-smoke used through MR4 UI work; CDP mechanics confirmed 2026-06-13 (inspected for the screenshot-pass design).
