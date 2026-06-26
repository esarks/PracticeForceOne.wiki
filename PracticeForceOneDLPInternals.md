# PracticeForceOne — UAT Scenario & DLP Journey Internals

**Audience:** a developer who needs to read, modify, add, or debug the in-app UAT
test scenarios and the "Day in the Life of a Patient" (DLP) journeys.
**Last updated:** 2026-06-23

This is the low-level map. Every file/line reference is relative to
`jac2024/app/com/claimsprocessing/`. Line numbers drift as the files change — search
by the symbol name (given in `code font`) if a line number is stale.

---

## 1. The two surfaces

There are **two independent implementations** of the same journeys. Keep them in sync.

| Surface | File | Runs in | Purpose |
|---|---|---|---|
| **In-app Testing Console** | `ui/public/uat-tests.js` + `ui/public/staging.js` + `ui/public/staging.html` | the **browser** (the staff app) | Founder/QA run journeys by hand against the live deploy, with on-screen evidence + screenshots. |
| **Gate journey (source of truth)** | `bin/uat-characterize.ps1` | **PowerShell** (CI/CD pre-flight + cloud gate) | Blocks deploys. The in-app DLP **mirrors** this; when they disagree, the PowerShell one wins. |

> The console is a *static JS file served from the API container* — there is no build
> step for it. Editing `uat-tests.js`/`staging.js` only needs a UI deploy (the overlay
> path), **not** a Java/JAC rebuild. See [Deploying changes](#10-deploying-a-change).

---

## 2. Scenario catalog & the DLP chain

### `window.UAT_SCENARIOS`
The flat catalog the console renders. Every runnable scenario (login, patient, claim,
DLP, DLP2, DLP3 …) ends up here. Built near the bottom of `uat-tests.js`; the DLP entries
are pushed from `DLP_CHAIN` (`DLP_CHAIN.forEach((e) => window.UAT_SCENARIOS.push({...}))`).

### `DLP_CHAIN`  (`uat-tests.js` ~line 3384)
An **ordered array** of scenario objects — the canonical "Day in the Life" sequence:

```
A00 chain start (ClearDLP + seed ledger)
A01 self-registration   A02 email confirm   A03 staff review surface
A04 review→create chart  A05 …   A06 new-patient intake (meds land in chart)
B01 insurance   B02 eligibility   B03 appointment booking   B04 reschedule
B05 pre-check-in (after scheduling)        ← pre-visit, before "arrived"
C01 check-in → encounter …   (visit day / front desk)
G… teardown / ClearDLP
```

- **Run order = array order.** Inserting a scenario object between two others makes it
  run in that position. No separate ordering table.
- `dlpScenarioIds()` (`uat-tests.js` ~17084) returns `DLP_CHAIN.map(e => e.id)`. Anything
  in the array is automatically runnable and selectable — you don't register it anywhere else.
- There are **three parallel chains**: `DLP_CHAIN`, `DLP2_CHAIN`, `DLP3_CHAIN`, each with
  its own ledger (`state.dlp`, `state.dlp2`, `state.dlp3`) and id prefix
  (`uat-dlp-`, `uat-dlp2-`, `uat-dlp3-`).

### A scenario object

```js
{ id: 'uat-dlp-a02',
  name: 'DLP-A02 email confirmation; login still gated 403 ACCOUNT_PENDING_REVIEW',
  fn: async (ctx) => {
     const L = ctx.L; if (!L.verificationCode) throw new Error('run DLP-A01 first');
     const cf = await ctx.api('POST', '/api/portal/auth/confirm-email', { email: L.email, code: L.verificationCode });
     if (cf.status !== 200) throw new Error('confirm-email HTTP ' + cf.status + ...);
     const login = await ctx.api('POST', '/api/portal/auth/login', { email: L.email, password: L.password });
     if (login.status !== 403) throw new Error('post-confirm login expected 403, got ' + login.status);
     ctx.step('Email confirmation', 'passed', `confirmed; login gated 403`);
  } }
```

- `id` — unique, prefix decides which chain (`uat-dlp-…`).
- `name` — shown in the console list **and saved with the run result** (see the
  [history gotcha](#9-the-server-history-trap)).
- `fn(ctx)` — async. **Throw** to fail the scenario; the runner catches it and records
  `status: 'failed'`. Return `{ status: 'skipped' }` (or push a skipped step) to skip.

### Two side maps (optional but keep them in step)
- **Descriptions** map (`uat-tests.js` ~line 4012): `'uat-dlp-a02': 'human description…'`.
- **Evidence-screen** map (`uat-tests.js` ~line 3914): `'uat-dlp-a02': { screen: '/ui/…', label: '…' }`
  — drives the controlled-window screenshot.

A scenario with no entry in these maps still runs; it just has no description / evidence screen.

---

## 3. How a run executes

Entry point: `window.UatTestRunner` (`uat-tests.js` ~line 2263, an IIFE returning
`{ run, cancel, state, prepareTestWindow, … }`).

`run(selectedIds, credentials)` (~line 16577):

1. Resets `state.results = []`, `state.cancelRequested = false`, `state.running = true`.
2. Dispatches **`uat-run-start`**.
3. Loops `for (const id of selectedIds)`:
   - If `state.cancelRequested` → dispatch **`uat-cancelled`** and `break`.
   - **Dispatch by id prefix** (~16618): `uat-dlp3-` → `runDlp3Scenario(id)`,
     `uat-dlp2-` → `runDlp2Scenario(id)`, `uat-dlp-` → `runDlpScenario(id)`,
     else the specific single-scenario runners (`runLoginScenario`, `runClaimScenario`, …).
   - On throw, caught (~17043) → pushes `{ status:'failed', steps:[…], error }`.
   - `await flushVisualCaptures()` then dispatch **`uat-scenario-complete`** with
     `{ scenarioId, result, results: state.results.slice(), completed, total }` (~17056).
4. After the loop: `state.running = false`, dispatch **`uat-complete`** (`detail = state.results`).

`cancel()` (~17080): sets `state.cancelRequested = true` and aborts `state.cancelController`.

### `runDlpScenario(catalogId, credentials)`  (~line 3988)
Runs **one** DLP scenario:
1. `const entry = DLP_CHAIN.find(e => e.id === catalogId)`.
2. Builds the **ctx** (~3998):
   ```js
   const ctx = { L: state.dlp.ledger, practiceId,
                 step: (n,s,d) => steps.push(stepResult(catalogId,n,s,d)),
                 api: dlpFetch, raw: dlpRaw };
   ```
3. Halt-on-break guard: if `state.dlp.broken` and the scenario isn't `alwaysRun`, it pushes a
   `skipped` step ("SKIPPED-UPSTREAM …") and returns `{ status:'skipped' }` — so one broken
   upstream step doesn't cascade into a wall of red failures downstream.
4. `await entry.fn(ctx)`, collects `steps`, opens the evidence screen
   (`dlpXOpenEvidenceScreen`), returns the scenario result.

---

## 4. The ctx object (what a scenario `fn` gets)

| Member | What it is |
|---|---|
| `ctx.L` | the **ledger** — `state.dlp.ledger`, shared mutable state across the chain (see §5). |
| `ctx.practiceId` | the staging-selected practice (tenant scope for every call). |
| `ctx.api(method, path, body, token?)` | non-throwing fetch → `dlpFetch` (see §6). |
| `ctx.raw(path, rawText, token?)` | raw-body POST (EDI X12 etc.) → `dlpRaw`. |
| `ctx.step(name, status, detail)` | record a step row in the result (`'passed'`/`'failed'`/`'skipped'`). |

---

## 5. The ledger (`ctx.L` = `state.dlp.ledger`)

A plain object that carries data **between scenarios in the same chain**. This is what
makes the journey a chain rather than independent tests.

```js
state.dlp = { ledger: {}, broken: false };   // uat-tests.js ~3239
function dlpResetLocal() { state.dlp = { ledger: {}, broken: false }; }
```

**It is in-memory only.** It is **NOT** persisted — a **page reload wipes it.** So after
reloading the console you must re-run from A00 (or at least through the step that set the
field you need). This is the #1 source of "no patientId in ledger (Phase A must run)".

### Ledger lifecycle (who sets what)

| Field | Set by | Notes |
|---|---|---|
| `runId` | A00 | `'inapp-' + random`; uniquifies the test identities. |
| `email` | A00 | `dlp-${runId}@test.practiceforceone.local` — a `@test.` address so register returns the code inline. |
| `practiceId`, `providerId` | A00 | tenant + resolved provider. |
| `password` | A01 | `'DayeInThe#2026'`. |
| `intakeMed` | A01 | `'DLP-INTAKE-MED-' + runId`. |
| `portalUserId`, `verificationCode` | A01 | from `POST /api/portal/auth/register` (inline code for `@test.`). |
| `patientId` | **A04** | from `…/create-patient`. **B-phase needs this** — B01 fails without it. |
| `appointmentId` | B03 | the booked appointment; B05 pre-check-in + C01 check-in depend on it. |

---

## 6. `dlpFetch` / `dlpRaw` (the network layer)

`dlpFetch(method, path, body, token)` (`uat-tests.js` ~line 3244) — a **non-throwing**
fetch (the normal `apiJson` helper throws on non-2xx; the DLP must assert expected 4xx/403,
so it can't throw).

Returns: `{ ok, status, data, raw }`
- `status` — HTTP status, or **`0`** if the request never completed (network drop / timeout).
- `data` — parsed JSON if possible, else the raw text.
- `raw` — the raw response text (and, on failure, a `network-failed (try N/3): <error>` string).

Behaviour:
- **Retries** up to 3× on a transient network drop, with backoff.
- **45-second hard timeout** per attempt (a local `AbortController` + `setTimeout`), so a
  hung endpoint can't freeze the run forever.
- **Cancellation** is honoured via the `state.cancelRequested` flag checked before each
  attempt — *not* by linking the per-fetch controller to `state.cancelController`. (Linking
  them caused spurious `AbortError: signal is aborted without reason` aborts when
  `cancelController` was left in an aborted state by a prior cancel / the Reset Runner button.
  The fetch's only aborter is now its 45 s timeout.)

`HTTP 0` from a scenario almost always means the **server**, not the runner — e.g. a hung
endpoint. (A real example we hit: portal auth hung for 40 s because a `portal_users`
`ALTER TABLE` migration was lock-blocked. Test the endpoint with `curl` before blaming the
browser.)

`dlpRaw` (~3288) is the same machinery for raw `application/edi-x12` bodies.

---

## 7. The console (`staging.js` / `staging.html`)

The console is the operator surface that drives `UatTestRunner` and renders results.

- **Scenario list + per-scenario status**: `renderUatScenarios()` (~5433) reads
  `uatScenarioStatus` — a `Map<scenarioId, status>` (~4798), populated from run results.
- **Real-time Passed / Failed / Skipped counts**: `updateUatCounts(results)` (~5573) updates
  `#uatPassedCount` / `#uatFailedCount` / `#uatSkippedCount`. It's driven by a listener
  (guarded once via `window.__uatLiveCountsWired`, ~5039) on **`uat-scenario-complete`** and
  **`uat-complete`**. Because those events fire **per completed scenario**, the counters only
  advance as scenarios finish — if a scenario hangs, the counts "freeze" on it.
- **Run controls** (`staging.html` ~line 883): Run Tests, Cancel, Reset Runner, **Clear All Runs**.
  - *Reset Runner* clears `state.running`/`state.cancelRequested` but **not** `state.cancelController`.
  - *Clear All Runs* wipes local history + in-memory results + `uatScenarioStatus`, sets a
    `localStorage` suppress flag so server history can't repopulate the screen, and resets to default.
- **Controlled window / evidence**: scenarios open a popup ("controlled browser") to a
  `/ui/…` page and capture a screenshot. Popup blocked → the evidence step is skipped, not failed.

---

## 8. Reset / ClearDLP

The chain self-cleans so a re-run starts from a known slate.

- **A00** and the **DLP-RESET** scenario call `POST /api/staging/clear-dlp` (handler in
  `util/StagingRoutes.script`), which sweeps all `dlp-%@test.practiceforceone.local`
  identities and their related rows (portal_users, establishment requests, patients,
  appointments, etc.). `all: true` clears every DLP identity; a `runId` scopes it.
- Because ClearDLP is identity-scoped to the `dlp-` prefix, it does **not** touch the
  `uat-org2@…` gate org or non-DLP data.

---

## 9. The server-history trap (read this)

Run results are **persisted server-side** and reloaded on every page open — this is the
single most confusing behaviour in the system.

- On run completion, `saveUatRunHistoryServer()` (~5759) does `POST /api/uat-results`.
- On page load, `loadServerUatHistory()` (~5740) does `GET /api/uat-results?limit=25`,
  merges the runs, and renders them — **even in a fresh incognito window**.
- The rendered scenario name comes from **`result.name` first** (`result.name || scenario.name`,
  ~5980), so an old run shows its *old captured name/status* regardless of the current code.

**Consequence:** a stale PASS/FAIL (e.g. an old `confirm-email AbortError`) keeps appearing
after cache clears, logout, and incognito — because it's coming from the server, not the
browser. Clearing the browser does nothing; you must clear the server history.

- Storage: `audit_log` rows with `event_type = 'uat_run_saved'`, `resource_type = 'uat_run'`,
  scoped by `org_id` (`util/UatResultsRoutes.script`).
- The endpoint implements **GET and POST only — there is no DELETE handler** (a follow-up).
  (The N2 auth preamble's CORS allowlist string lists `GET, POST, DELETE, OPTIONS`, but the
  method dispatch handles only GET/POST and falls through to **405** for DELETE — so there is
  still no working server-side delete.)
  Until one ships, "Clear All Runs" suppresses the reload client-side; a true server wipe is a
  scoped `DELETE FROM audit_log WHERE event_type='uat_run_saved' AND resource_type='uat_run'
  AND org_id=…`.

---

## 10. Deploying a change

UAT/DLP edits are **pure static JS/HTML** (`ui/public/*`). They do **not** need the Java/JAC
data-layer build. The fast path:

1. Edit `uat-tests.js` / `staging.js` / `staging.html`; `node --check` each JS file.
2. `bin/bust-cache.ps1` to refresh the `?v=` tokens (else browsers serve cached JS).
3. Commit.
4. Build a **UI-overlay image**: `FROM <current healthy api image>` + `COPY ui/public
   /app/scripts/com/claimsprocessing/ui/public` → `gcloud builds submit … --tag …`.
5. `gcloud run deploy claimsprocessing-api --image <tag>` (image-only — **never**
   `--set-env-vars`, which wipes prod env) → `update-traffic --to-latest`.

> The API serves `/ui/*` from inside the container (`server/ClaimsProcessingRouter.script`
> looks in `/app/scripts/com/claimsprocessing/ui/public/` first), which is why a new image is
> required and why the overlay's `COPY` target is that path.

---

## 11. Recipe: add or modify a DLP scenario

To **insert** a new step (e.g. a pre-check-in between B and C):

1. Add a scenario object `{ id:'uat-dlp-b05', name:'…', fn: async (ctx) => {…} }` to
   `DLP_CHAIN` **at the position it should run** (array order = run order).
2. In `fn`, read what you need from `ctx.L`, call `ctx.api(...)`, assert with `throw`, and
   record outcome with `ctx.step(...)`. Persist anything later steps need back into `ctx.L`.
3. Guard dependencies explicitly: `if (!ctx.L.appointmentId) throw new Error('run DLP-B03 first')`.
4. Add a Descriptions entry (~4012) and an Evidence-screen entry (~3914) if you want a
   description / screenshot.
5. Mirror the change in `bin/uat-characterize.ps1` (source of truth) if it's a gate-relevant step.
6. `node --check`, bust-cache, deploy (§10).

To **reorder/relabel**: move the object in the array / change `name`; update the two side maps.

---

## 12. Gotchas / lessons learned

- **Ledger resets on reload** → re-run from A00; "no patientId in ledger" is this.
- **Server history masks live results** → old PASS/FAIL survives cache/incognito; clear the
  server side (§9), not the browser.
- **Static-file cache is sticky** → after a JS change, browsers can keep an old long-expiry
  cached copy. Bust-cache + (one-time) clear browsing data, or load `…/staging.html?fresh=N`
  with a never-seen query.
- **`HTTP 0` ≈ server hang, not the browser** → reproduce with `curl`/`Invoke-PfoSql`; check
  `pg_stat_activity` for lock-blocked queries before touching client code.
- **Counts freeze = the run is stuck on a slow scenario**, not a broken counter.
- **Keep the two surfaces in sync** — the PowerShell `uat-characterize.ps1` is authoritative.

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as reference (technical internals map of the UAT/DLP console + gate journey). Re-verified the structural claims against the repo: all referenced files exist (`ui/public/uat-tests.js`, `staging.js`, `staging.html`, `bin/uat-characterize.ps1`, `util/StagingRoutes.script`, `util/UatResultsRoutes.script`); the three parallel chains (`DLP_CHAIN`/`DLP2_CHAIN`/`DLP3_CHAIN`, prefixes `uat-dlp-`/`uat-dlp2-`/`uat-dlp3-`) are present; `clear-dlp` sweeps `dlp-%@test.practiceforceone.local`; the deploy section (UI-overlay image, never `--set-env-vars`) matches current truth.
- Refreshed the "Last updated" header to 2026-06-23. Clarified the §9 DELETE note: `UatResultsRoutes.script` now advertises `GET, POST, DELETE, OPTIONS` in the N2 auth/CORS allowlist string, but the method dispatch still handles only GET/POST and returns 405 for DELETE — so the doc's substantive claim (no working server-side delete) remains true; added that nuance in place.
- No build numbers are stamped in this doc, so none needed correcting. No [[wikilinks]] present (uses in-doc anchors only).
