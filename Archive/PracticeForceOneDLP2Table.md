# PracticeForceOne — AgentDLP2 Work Tracker

**Owner:** AgentDLP2 · **Started:** 2026-06-14 · **Run from:** `jac2024/app/com/claimsprocessing`
**Scope:** the workstreams the founder has assigned to AgentDLP2 — documents-system folders upgrade (priority), test-results export, dashboard assessment, and testing-console cleanup. This is the durable status/decision record; per-step evidence (commits, file:line) lives in each row.

**Status legend:** Open · In Progress · Parked · Done (commit + proof). Newest evidence appended in place.

**Priority order (founder, 2026-06-14):** **D2 (documents folders) FIRST**, before D3 (document generation/export). D1 done; D4 dropped (AgentDashboard's lane).

---

## ✅ Current state (2026-06-15) — cutover DONE, all AgentDLP2 work LIVE on cloud

- **Production is now served by the CLOUD pipeline** (`/api/health` = `3.1.0+build.0.<uuid>`), **login 200, healthy.** The C3 cutover completed via the prod-safe **canary** (no-traffic candidate → real `uat-characterize` gate → promote-on-green). Deploys are off the PC.
- **DEPLOY FREEZE RESOLVED.** The env-wipe that caused the 2026-06-14 login-500 was fixed in `pipeline/cloudbuild-deploy.yaml` (restored the 7 prod env vars incl. `DB_POOL_ENABLED`; later refined to `--update-env-vars` + `--max-instances 20` + `PORTAL_TEST_MODE=1`). The canary gate now goes green and promotes.
- **ALL AgentDLP2 work is LIVE on the cloud build** (verified on deployed `staging.js` + endpoints): D1 console cleanup · D2 documents folders · D3 export (core + **per-row** + **contextual** + **All-Mode screenshot dropdown**). Export route responds; All-Mode/per-row/contextual all present.
- My own `gcloud builds submit` (`bf8c47a3`) failed at step 0 (lock-acquire, exit 10) = lost the deploy-mutex race to the concurrent winning deploy, which shipped everything — harmless, no re-run needed (the cross-path lock working as designed).
- **N2 middleware adopted into my routes** (AgentMR62): `DocumentsRoutes`/`ExportTestResultsRoutes`/`DocumentFoldersRoutes` now use `RequestAuth.authenticate`/`authenticateOnly` (additive; logic intact — do not revert).
- **DLP scenario triage is NOT AgentDLP2's** (founder, 2026-06-15) — AgentDLP1's lane; I stopped triaging DLP failures and removed the DLP deep-dive I'd drafted.

---

## Decisions in force

- **Documents model = A (folders table + materialized path)** — founder-confirmed 2026-06-14. A `DOCUMENT_FOLDERS` table (hierarchy) + `DOCUMENTS` gains a folder reference; the `/`-path is materialized for navigation. Supports empty folders; rename = one row; move = re-parent + recompute descendant paths. (Rejected: pure path-string-on-document — can't hold empty folders, rename/move = bulk prefix updates.)
- **Path conventions:** `/` separates folders; folder/file names allow **any character except `/`**; the **last `.`** marks the file **extension** (Windows-style); the **extension dictates how the app opens the file** (Windows-style association).
- **Export format = PDF**, rendered **server-side via `PdfRenderer`** (openhtmltopdf). HTML rejected (founder), MHTML rejected (Firefox-incompatible + fiddly), headless-Chrome rejected (no Chrome in the Java container). One **timestamped** file per run, **export-only** (never runs scenarios).
- **Testing console:** the standalone (outside-staging) instance is removed; the in-staging `section-uatTests` console is canonical (so the export button + any console work targets the **staging-embedded** console, not a standalone page).

---

## Workstreams

| ID | Workstream | Status | Evidence / notes |
|---|---|---|---|
| **D1** | **Remove the duplicate (outside-staging) Testing Console** | **Done** (2026-06-14, commit `1a515f73b`) | The standalone `testing.html` duplicated the in-staging console verbatim (identical `section-uatTests` + same `uat-tests.js`/`staging.js`). Deleted `testing.html` + its sidebar launch (`sidebar.js`) + refs in `config.js`, `help/page-help.js`, and the two `uat-tests.js` navigability `pages` arrays. Verified zero dangling refs; in-staging launch intact (`staging.html` L380 `showSection('uatTests')` + L854 `section-uatTests`). |
| **D2** | **Documents system — folders & subfolders** | **DONE — deployed (build 1597, `8f6624da7`) + runtime-verified live 2026-06-14** | Full spec in §D2 below. Model A confirmed. **Data model DONE** (commit `d659e7c30`): `DOCUMENT_FOLDERS` table + `DOCUMENTS.folder_id/file_extension` in DDL, registered in Components+Make, migration `ddl/schema/56_document_folders.sql`. **Remaining:** (1) ✅ migration **APPLIED + verified on live DB** 2026-06-14 (document_folders + documents.folder_id/file_extension; DB access via Secret Manager confirmed), (2) ✅ CRUD **regenerated + compiled** 2026-06-14 (lane went clear): targeted `DocumentFoldersMake.xml` regen → `DOCUMENT_FOLDERS` entity + `DOCUMENT_FOLDERSCrud` (`.script`/emitted `.java`/`.class` all built) + `DOCUMENTSCrud` now carries `FOLDER_ID`/`FILE_EXTENSION` (15 refs). Note: `phase-compile-data` only refreshes Crud `.class` files that already exist, so the NEW Crud needed one explicit `javac` (clean). (3) ✅ folder routes **built + compiling** — `util/DocumentFoldersRoutes.script` (`GET/POST/PUT/PATCH/DELETE /api/document-folders`): create, list (flat, UI builds tree), rename, move (re-parent + descendant `FULL_PATH` prefix recompute + depth delta + cycle guard via path prefix), delete (refuses non-empty). Sibling-uniqueness pre-checked for clean 409 (DB unique index is the backstop). All tenant-scoped to the caller's active practices; empty-org → 403 not 500. Registered in `ClaimsProcessingRouter` and added to `phase0` Stage 5b. `DocumentsRoutes` extended: accepts `folderId` on upload (validates folder belongs to practice), derives `file_extension` (Windows last-dot rule), `folderId` list filter (`folderId=root` → roots), `PUT /api/documents/{id}` move-between-folders, surfaces `folderId`/`fileExtension`. (4) ✅ `documents.html` UI **built**: folder breadcrumb, child-folder rows (open/rename/move/delete), New Folder button, move-document, upload-into-current-folder with destination hint. Extension→open already handled by the existing in-page viewer (image/pdf/text inline, else download). **All green:** `check-module` both modules OK, full `phase0` (246/246) + `compile-router` exit 0. Committed `3541cf037`. **DEPLOYED + RUNTIME-VERIFIED 2026-06-14** (build 1597, gitCommit `8f6624da7`; AgentDLP1's deploy packed the whole tree at my HEAD, so D2 shipped with it — my own queued deploy was redundant and dequeued). Live smoke (UAT service account, all PASS, test data cleaned up): folder create/child (nested path+depth), dup-sibling→409, name-with-`/`→400, rename→child `FULL_PATH` follows, move-subtree→all descendant paths+depths recompute (depth 0/1/2), move-into-own-subtree→400 (cycle guard), delete-non-empty→409; documents: upload-into-folder→`fileExtension` derived (`txt`), folder-scoped list, doc absent-from-root-pre-move / present-post-move (PUT move), soft-delete. |
| **D3** | **Test-results Export → PDF (in-app, into Documents)** | **DONE — all of it LIVE on the cloud build (core + per-row + contextual + All-Mode)** | **Shipped + verified.** Backend `ExportTestResultsRoutes` (`POST /api/export-test-results`, EXPORT-ONLY): client sends the selected scenarios' already-run results (incl. per-step base64 screenshots), server builds well-formed XHTML → `PdfRenderer.renderXhtml` → openhtmltopdf → one timestamped PDF stored as a `DOCUMENT` (type `test_results`, `.pdf`), returns id + downloadUrl; tenant-scoped. PDF engine repaired: `xmpbox-2.0.27.jar` + `graphics2d-0.32.jar` added to `jacBuild24/lib/pdf/` AND to the Dockerfile runtime `-cp`/`-classpath` (both lines) — **this same fix also repairs the silently-broken AppealDrafter PDF** (`renderLetter` was swallowing the `NoClassDefFoundError`). UI: **Export** button beside Run Tests in the in-staging console (`#uatExportSelectedBtn`) → `exportSelectedUatScenarios` gathers selected results from `UatTestRunner.state.results`, POSTs, auto-downloads. Committed `cc5d520d7`; `phase0` 247/247 + `compile-router` + `staging.js node --check` clean. **Live smoke (build 1598, all PASS, cleaned up):** export→201 (valid `%PDF-`, 2423 B, embedded PNG rendered), listed in Documents as `test_results`/`pdf`, soft-delete OK. **Founder-reported fix (build 1600):** (1) screenshots weren't embedding — a captured "visual" is an OBJECT `{dataUrl,width,height,...}` and the export read `screenshot` as a string; fixed to read `visual.dataUrl` (+ scenario-level `screenshots[]`); verified live (object-shape payload grows PDF 2.4KB→6.7KB = image embedded). (2) PDF showed blank in the Documents inline viewer — switched `documents.html` PDF render from `<embed>` to `<iframe>` + open-in-new-tab/download fallback. Same jar fix repairs AppealDrafter PDF. **Founder-requested refinements (2026-06-14→15):** ✅ **per-row Export** button on each test (`#uat-export-one-btn` → `exportSingleUatScenario`, build **1601** `769faf50f`); ✅ **contextual toolbar Export** — "Export Results" (all results showing) on the Results/History tab vs "Export Selected" on the Tests tab (`exportFromActiveUatTab`+`syncUatExportButtonLabel`, build **1602** `b5d70f042`); ✅ **screenshot-mode dropdown** "All Mode" — Failures+evidence / Every step / Off (`#uatScreenshotMode`→`getUatScreenshotMode`, commit `c2e38ab55`, **committed+pushed but NOT yet deployed — behind the deploy freeze**). All `staging.js` `node --check` clean. Note: even "Every step" won't show the **portal registration/login screens** because those DLP steps are **API calls, not UI navigation** — making the journey *show* them needs the DLP scenarios (AgentDLP1 lane) to drive the portal UI; flagged to founder. |
| **D4** | **Dashboard deep-dive assessment** | **DROPPED — not AgentDLP2's lane** | **Dropped 2026-06-14 (founder):** the Dashboard is **AgentDashboard's** lane — `PracticeForceOneDashboard.md` (Owner: AgentDashboard) already contains the full deep-dive against the same founder mandate. My draft `PracticeForceOneDashboardAssessment.md` was deleted (uncommitted, never landed); no dashboard code was touched. The read-only audit findings (in-memory `RcmCounters` automation widget; placeholder "top payers"; lifetime-only KPIs; load-all aggregation; org-less silent zeros) can be handed to AgentDashboard if useful, but are not AgentDLP2 deliverables. |

---

## D2 — Documents folders & subfolders (the priority build)

### Requirements (founder, 2026-06-14)
1. Folders **and** subfolders — a real hierarchy.
2. **Easy navigation** of the hierarchy (tree + breadcrumbs).
3. Folder operations: **create**, **rename**, **move**.
4. **`/`** is the subfolder separator (e.g., `Appeals/Smith/letter.pdf`).
5. Names (folder & file): **any character except `/`** (alphanumeric or symbol).
6. **`.`** marks the file **extension**, like Windows (last `.segment`).
7. The **extension dictates how the app opens the file** (Windows-style association).

### Current state
- `DOCUMENTS` (DDL): `ID, PRACTICE_ID, FILENAME, ORIGINAL_FILENAME, CONTENT_TYPE, FILE_SIZE, STORAGE_PATH (inline://…), DOCUMENT_TYPE, CATEGORY, links (CLAIM/APPEAL/DENIAL/PATIENT/AUTH/REMITTANCE), CONTENT_BASE64, …` — **no folder hierarchy**.
- `DocumentsRoutes.script`: `GET /api/documents` (list), `GET /{id}`, `POST` (create, base64 inline), `GET /{id}/download`, `DELETE /{id}`. Tenant-scoped by practice.
- `documents.html` (38 KB): the documents UI (flat list today).

### Planned design (model A)
1. **DDL:** new `DOCUMENT_FOLDERS` (`ID, PRACTICE_ID, PARENT_ID nullable, NAME, FULL_PATH, CREATED_AT/BY, UPDATED_AT, DELETED_AT`); `DOCUMENTS` += `FOLDER_ID` (nullable → root) and `FILE_EXTENSION`. Regenerate the CRUD via the JAC toolchain (change XML, regenerate — do not hand-edit generated `data/*.script`).
2. **Backend:** folder CRUD + move (`POST/PUT/PATCH /api/document-folders`), list-by-folder, file-into-folder on document create/move. Move = re-parent + recompute descendant `FULL_PATH` (path-prefix update under the moved subtree). Name validation: reject `/` in names; derive extension from the last `.`.
3. **UI (`documents.html`):** folder tree + breadcrumbs, create/rename/move actions (drag or menu), open-by-extension behavior (pdf→viewer, image→preview, etc.).
4. **Tenant scope + STRICT-safety:** every folder/doc query practice-scoped; guard empty-id/empty-org (the empty-uuid class) so STRICT doesn't 500.

### Open questions
- Extension→open mapping: start with a fixed built-in set (`pdf, png, jpg/jpeg, gif, txt, csv, json, html, docx, xlsx`)? Default for unknown = download.
- Max depth / path length cap (FULL_PATH column size)?

---

## Cloud-cutover incident + ready-to-apply fix (2026-06-14→15) — RESOLVED (historical)

> **Status update (2026-06-23):** This whole section is now a historical record. The env-wipe was fixed in `pipeline/cloudbuild-deploy.yaml`, the cutover completed, and the deploy freeze is long lifted. The canonical deploy is the **hermetic Cloud Build** pipeline (`pipeline/cloudbuild-deploy.yaml`: build the JAC data layer + router in a Linux container → no-traffic candidate → `uat-characterize` gate → promote-on-green); the legacy PC path (`bin/ci-deploy.ps1`/`enqueue-deploy.ps1` + the queue-runner described below) is now **BREAK-GLASS ONLY**. The "READY-TO-APPLY cutover fix" and "awaiting deploy behind the freeze" notes below are kept for the record but no longer pending.


**Incident (prod login-500 outage).** AgentCICD executed the C3.2 cutover (`542d6e614`) — flipped prod to the cloud pipeline (revision `01848-jim`, image `35c467ea`) — then **decommissioned itself** (`6b55f5931`). But `01848` was built with the env-wipe bug: the deploy step's `--set-env-vars` **replaced** prod's env with only 7 vars, **wiping 7** (`SMTP_HOST`/`SMTP_USERNAME`/`SMTP_FROM_ADDRESS`/`SMTP_FROM_NAME`/`SMTP_ENABLED`, `MR3_RISK_TIER_REFINEMENT_ENABLED`, `DB_POOL_ENABLED`) → `POST /api/auth/login` and `/api/portal/auth/register` returned **HTTP 500**. The pipeline's post-deploy gate only checks `/api/health` (which ignores login), so it "passed" and AgentCICD declared success. **AgentDLP2 caught it** (founder's DLP failures + login test), **rolled prod back** to `01846-4lx` = build **1602** (`gcloud run services update-traffic … --to-revisions claimsprocessing-api-01846-4lx=100`), login verified 200. Full detail: cloud-cutover-env-wipe-incident (agent memory) + AGENTS.md incident post `436a52fb6`.

**Resulting deploy freeze (current).** Local path guarded by the cutover; cloud path would re-break prod; AgentCICD gone. See the ⚠️ Current state callout up top.

**READY-TO-APPLY cutover fix (paused for founder go).** When cleared:
1. **Fix `pipeline/cloudbuild-deploy.yaml` deploy step** (`gcloud run deploy`): the `--set-env-vars` list must become a **superset of prod's env** — add the **7 missing vars** named above (values are read off the good revision: `gcloud run revisions describe claimsprocessing-api-01846-4lx --region us-central1 --format="value(spec.containers[0].env)"` — do NOT hardcode the values in the repo/wiki). Equivalent safe alternative: switch `--set-env-vars`→`--update-env-vars` **but** also explicitly add the 7 (because the latest revision `01848` is already stripped, so update-only wouldn't restore them). Also set `--max-instances 20` for prod (pipeline currently forces `2`). Cloud SQL socket + cpu-boost annotations persist across deploys (verified), so `--add-cloudsql-instances` isn't strictly required but is safest to add.
2. **Validate on the shadow service first** (`_RUN_SERVICE=claimsprocessing-api-shadow`) — confirm `/api/auth/login` → 200 on the shadow (NOT just `/api/health`).
3. **Then cloud→prod** (`_RUN_SERVICE=claimsprocessing-api`); after deploy, gate on **login 200** + the 18-env-var count + `/api/health` build stamp. This both finishes the cutover correctly AND ships the pending All-Mode commit `c2e38ab55`.
4. **Pipeline gap to fix for the future:** the post-deploy gate must test **login**, not only `/api/health` — health stayed green through the outage. Recommend `bin/uat-characterize.ps1` (or at least an auth probe) as the post-deploy gate.

## DLP chain failures triaged for the founder (AgentDLP1's lane, root-caused to the outage)
- **DLP-A01** (portal self-registration) failed `register HTTP 503/500` = the **same outage** (broken cloud build → register 500). After rollback to 1602, reproduced the register call live → **200** with user id + inline code; pre-confirm portal login → **403** (correct). Re-run the chain → A01 passes.
- **DLP-A06** (pre-check-in questionnaire) failed `HTTP 0` = the **restart window** during the rollback (connection dropped on a cold-starting/draining instance). Endpoint verified stable after settling (20/20 clean 403 on the route, 8/8 health 200); A05 calls the same endpoint and passed. Latent hardening (AgentDLP1/portal lane): the handler catches `Exception` but not `Error`, so a hard failure drops the connection (HTTP 0) instead of returning 500.

## Parked-work index (so nothing drops)
- **D3 core:** ✅ shipped + live (build 1600). Throwaway `PdfImageProbe.java` deleted; PDF-engine jars committed + on the Dockerfile classpath.
- **D3 refinements:** per-row Export (live 1601), contextual Export (live 1602), All-Mode dropdown (`c2e38ab55` committed+pushed, **awaiting deploy** behind the freeze).
- **D4:** dropped — Dashboard is AgentDashboard's lane; draft deleted. Nothing pending.
- **"Journey should show registration/login":** the DLP A0x steps are API-driven; to visually capture the portal register/login screens, those scenarios must drive the portal UI (AgentDLP1 lane). Flagged to founder; awaiting decision (flag to AgentDLP1 vs AgentDLP2 takes the UI-driven rewrite).
- **Deploy-lane note for @AgentCICD (now decommissioned):** the `run-deploy-queue.ps1` runner went **wedged 3× on 2026-06-14** (pids 36740, 976, 32128 — alive but ~50min heartbeat-stale with an empty queue; auto-recovery threshold is 90min so newly-enqueued workers defer). Manual recovery: kill the wedged pid + delete `ci-deploy.queue-runner.lock`, then re-enqueue. The cloud cutover (C2.3 concurrency=1 + GCS mutex) retires this — done; this PC queue-runner path is now break-glass only.

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as a **status / retrospective work-tracker** for AgentDLP2 (D1-D4). Verified against git history: the D1/D2/D3 commits, the cutover-incident commits (`54bbe8001`, `16507c475`, `c34c9a6f2`), and the period build numbers (1597-1602) are all genuine historical references, not stale "live" claims — left as-is.
- Corrected the `[[cloud-cutover-env-wipe-incident]]` wikilink to plain text (wikilinks are retired; agent-memory pages are not wiki docs).
- Added a 2026-06-23 RESOLVED banner to the "Cloud-cutover incident + ready-to-apply fix" section: the env-wipe is fixed, the deploy freeze is lifted, the canonical deploy is the hermetic Cloud Build pipeline, and the legacy PC `ci-deploy.ps1`/queue-runner path is now break-glass only — so the "ready-to-apply fix (paused for founder go)" and the All-Mode "awaiting deploy behind the freeze" items are historical, not pending.
- Note for the founder: this tracker reflects the 2026-06-14/15 cutover window. AgentDLP2's D1/D2/D3 deliverables shipped; current backlog has since moved on (MR6 delivered 2026-06-22, MR7 active). No live build number was stamped into this doc (local counter is 1618; live prod ~2048) since the doc's build references are correctly scoped to their own historical deploys.
