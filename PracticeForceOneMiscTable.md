# PracticeForceOne Misc — Task Table (MiscTable)

**Owner:** AgentMisc. Running log of ad-hoc fixes/features requested by the founder during live testing. Newest work tracked here; edit rows in place.

**Status legend:** Open · In&nbsp;Progress · Blocked · Done (commit + live build proof).

## Latest batch (2026-06-21)

| # | Item | Status | Commit |
|---|---|---|---|
| M26 | Persist insurance **card images** to the patient chart (Create Patient Chart promotes captured card images into Documents `content_base64`, `document_type='insurance_card'`; viewable/downloadable on chart) | 🚧 deploying `b9e3ue27z` | `6cc8348e5` |
| M27 | Fix empty **Organization screen** (organizations.js only read `data.data.organization`; API returns `{success,data:<org>}`) | 🚧 deploying `b9e3ue27z` | `6cc8348e5` |
| M28 | **Drop Regular Check-In** — one check-in only (Full); choice hidden; `selectedCheckInMode()` → 'full' | 📦 next | `9bfad4395` |
| M29 | **Financial Questions "Same as Patient"** button (copies patient name → Guarantor + Responsible party) | 📦 next | `9bfad4395` |
| M30 | **Fully populated Charge Master** seeded on clear+promote-for-staging (charge_master is currently EMPTY; cols: practice_id, cpt_code, modifier, description, default_charge_amount, default_units, active, effective_date) | ⏳ Open (data-seed pass) | — |
| M31 | **Patient demographics/chart must house EVERY intake-form answer** (promote all registration/check-in answers to the chart, not just buried in form_data_json) | ⏳ Open (data-flow pass) | — |
| M17 | Staff insurance: capture+persist card images on the staff entry too (complements M26) | ⏳ Open | — |
| M23 | Portal `/clinics` scoped to one org (stop cross-org registrations) + prune AutoTest/Demo orgs | ⏳ Open (your call) | — |

**Deploy command (live):** `cd jac2024; gcloud builds submit --config app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml --region=us-central1 --substitutions=_RUN_SERVICE=claimsprocessing-api .` — verify via `/api/health` `version` (build id) + endpoint checks.

---

## 2026-06-20 session

### ✅ Done — live in production

| # | Item | Files | Commit | Live build |
|---|---|---|---|---|
| M1 | Portal: selected clinic now comes over to the app (was dropped for new prospective patients — practice_id used the empty matched-practice instead of the chosen clinic) | `util/PortalAuthRegisterRoutes.script` | `983cc27a9` | `e1fcd102` |
| M2 | Portal: "Create Patient Chart" auto-resolves the clinic when the org has exactly one active practice | `util/AdminPortalUsersRoutes.script` | `193ee259e` | `e1fcd102` |
| M3 | Edit Portal User: **Clinic dropdown** in the edit form + inline "Change clinic" on the registration; backend `set-clinic` action writes the exact practice_id (org-validated) | `ui/portal-users.{js,html}`, `util/AdminPortalUsersRoutes.script` | `983cc27a9`, `71ef0669c` | `8b993dcc` |
| M4 | **Portal forms parity** — Registration is a superset of Full Check-In; shared sections (Address[structured], Demographics, Insurance[Medicare/Primary/Secondary/Tertiary grouped, Plan G], Emergency contact, Consent incl. guarantor + final-approval, Allergies, Medical conditions, Surgical/Family/Social history, PCP/Referring) consistent across Registration + Regular + Full Check-In; new fields persist to `form_data_json` | `ui/portal/portal.js`, `ui/portal/new-patient-intake.html`, `util/PortalAuthRegisterRoutes.script` | `e1793c5ca` | `791ee87b` |
| M5 | Kanban: "Patient Arrived" clears the Review Registration card (match on appointmentId, not just patientId) | `ui/kanban.js` | `7a944acc0` | `66a24d4f` |
| M6 | Kanban: approving the registration form clears the Review Registration card (no longer requires a linked chart) | `ui/kanban.js` | `3e0088fa6` | `66a24d4f` |
| M7 | Kanban: search focus prefers the patient-name match over a clinic-name match in the subtitle | `ui/kanban.js` | `af3dc5477` | `66a24d4f` |

### ✅ Done — live in production (build `54675554`, 2026-06-21 00:09 UTC; `/api/kanban-configs` now 401 = registered)

| # | Item | Files | Commit |
|---|---|---|---|
| M8 | **Router-compile root-cause fix** — repo's `lib/cloudsql/postgres-socket-factory…jar` is a corrupt ~570B stub; javac aborted on it and the old pipeline silently shipped the STALE router (why new routes 404'd). Skip implausibly-small/corrupt jars from the compile classpath (factory only referenced as a JDBC-URL string, unused on direct-host DB). Also hardened `compile-router-hermetic.ps1` to fail loud on compile errors. **Verified: router recompiled, new route registered.** | `pipeline/scripts/compile-router-hermetic.ps1` | `b7fc8e3c4`, `9addc4353` |
| M9 | **Kanban Configure** — shared, named, owner-controlled lane-visibility presets (`/api/kanban-configs`). Was Blocked by the stale-router bug (M8); now LIVE (401 registered). | `util/KanbanLaneConfigsRoutes.script`, `server/ClaimsProcessingRouter.script`, `bin/phase0.ps1`, `ui/kanban.{js,html}` | `5f933fc84` |
| M10 | Kanban **right-pane redesign** — consistent, care-focused: Patient (name/phone/address/insurance) → Next Resolution → Why-it's-here → Move-card-back → Scheduling → [collapsed] technical; mostly consistent with per-lane exceptions | `ui/kanban.{js,html}` | `47adbf683` |
| M11 | Staff **Add Insurance** rebuilt as portal-style all-in-one entry (Medicare/Primary/Secondary/Tertiary, Plan G, Use-Medicare-as-Primary, guidance); saves one PATIENT_INSURANCES row per priority | `ui/patients.{js,html}` | `c80f7093b` |
| M12 | Calendar **Apply Template Range** now shows green success (held before nav) + red error on failure (try/catch) | `ui/practice-ehr.js` | `c80f7093b` |
| M13 | Kanban: no highlighted card when there is no active patient search | `ui/kanban.js` | `b7fc8e3c4` |

### ✅ Done — live (build `981c4fa3`, 2026-06-21 00:49 UTC)

| # | Item | Files | Commit |
|---|---|---|---|
| M14 | Kanban "not today" banner uses LOCAL date (was UTC → false-fired on today after ~7pm) | `ui/kanban.js` | `431367e72` |
| M15 | EHR landing page: highlighted "Find a patient" search (dropdown → jump to chart, carries PatientContext) | `ui/practice-ehr.html` | `1c8ff0af5` |

### ✅ Done — live (build `87808a7c`)

| # | Item | Files | Commit |
|---|---|---|---|
| M16 | Denial/Appeal: resolution panel (CARC decode, deadline, RCM one-tap, resolve/write-off) now renders at the BOTTOM of the detail pane for denial lanes | `ui/kanban.js` | `47adbf683`/batch |
| M19 | Kanban search excludes the clinic/practice name (searching "marshall" no longer surfaces a patient whose clinic is "Marshall Family Medicine") | `ui/kanban.js` | `06d9bc70f` |

### ✅ Done — live (build `644d2fd4`)

| # | Item | Files | Commit |
|---|---|---|---|
| M20 | "Schedule Patient" action on the Review Registration card/pane (patient registered before booking) — opens calendar scheduling pre-filled; becomes "Modify Appointment" once booked | `ui/kanban.js` | `357653975` |
| M21 | Create Patient Chart: when the registration has no clinic (older/UAT records, multi-practice org), staff are prompted to pick a clinic and it retries (backend accepts validated `practiceId`) | `util/AdminPortalUsersRoutes.script`, `ui/portal-users.js` | `deeb1b2d8` |
| M22 | Calendar + Kanban default to LOCAL today (were adopting the server's UTC systemDate → bumped to 6/21 in the evening); only honor a server date when the testing-date override is enabled | `ui/practice-ehr.js`, `ui/kanban.js` | `9a574c87f` |

### ✅ Done — live (build `622d48af`)

| # | Item | Files | Commit |
|---|---|---|---|
| M24 | Full Check-In gets a dedicated Visit Reason section (Main reason + Symptoms) like Regular Check-In; removed the duplicate admission-section reason; bumped portal token to `portal-1301` (also force-refreshes the structured check-in address that was being served from browser cache) | `ui/portal/portal.js` + 8 portal HTML | `503c3ef7d` |
| M25 | "Schedule appointment" action on EVERY lane's detail pane (Scheduling section, pre-filled with the card's patient); fixed `isoDateFromLocalDate` UTC off-by-one | `ui/kanban.js`, `ui/practice-ehr.js` | `b124dcc8c` |

### 🔎 Diagnosed (no code change yet)

| # | Item | Finding |
|---|---|---|
| M23 | "Search Marshall returns nothing" / "wrong default user" | NOT a search bug. Duplicate same-named clinics across 3 test orgs (Test Clinic `bd94920c`, Sunshine Family Medicine `1378bb38`, Demo Billing Service `38fcb6bc`). Marshall's portal registration (ptm@esarks.com) resolved into **Bay Area Cardiology in "Test Clinic" (bd94920c)**; the staff session is in a different org, so it's correctly org-filtered out. Fix options: scope the portal `/clinics` dropdown to one org so registrations can't land cross-org, and/or consolidate the duplicate test orgs. **Awaiting founder go.** |

### ⏳ Open

| # | Item | Notes |
|---|---|---|
| M16 | Denial/Appeal: position lane-specific content at the BOTTOM of the detail pane | Fine-tune once M10 redesign is visible live |
| M17 | Staff insurance: persist standalone Medicare-coverage fields + card-image names | Needs a PATIENT_INSURANCES column (schema change) — currently Medicare folds into the Primary policy; card images have no staff upload pipeline |
| M18 | Repo infra: `postgres-socket-factory-1.15.2-jar-with-dependencies.jar` is corrupt in the repo (skipped at compile by M8) | Restore the real jar if a Cloud SQL **socket** connection is ever used; flagged for CI/CD owner |

## Batch 2026-06-21 (cont.)

| # | Item | Status | Commit |
|---|---|---|---|
| M32 | Calendar Apply Template Range honors selected date (no week-snap, all weeks/providers) + grid Left/Right arrows | deploying `b7j9ivftf` | `503581e75` |
| M33 | Charge-review Approve surfaces success/failure (was silent "Charges saved"; card stuck in ready_for_coding) | committed, deploy next | `40e2ca298` |
| M34 | Encounter "Current Medicines" can't add — route OK, 51k codes present; the Add-to-list step needs pinpointing | ⏳ Open | — |
| M35 | Arrival flow: Scheduled(today)→Patient Arrived→Pre-Check-In (verify insurance)→Check-In; roles via Kanban Configure (founder-approved) | ⏳ Open (build) | — |
| M36 | Charge Master one-time BACKFILL for current practice (seed only fills future promotes; current practice empty) | ⏳ after M30 deploy | — |

| M36 | Charge Master BACKFILL — DONE: inserted 42 codes into all 5 active Test Clinic practices (210 rows, idempotent) | ✅ done | (SQL backfill) |
| M30/M32 | live build `2dafe01d`; M28/M29 also live there | ✅ live | — |
| M33/M37 | deploying `b1i8i94sh` | 🚧 | `40e2ca298`,`09b56c2c5` |

| M33/M37 | LIVE build `873084a5` (approve-charges error surfacing; encounter loads by selected appointment) | ✅ live | — |

### Open / next (builds, in priority order)
- M35 Arrival flow (Scheduled→Arrived→Pre-Check-In/verify insurance→Check-In; roles via Kanban Configure) — founder-approved
- M34 Encounter Current-Medicines "Add" not working (search route OK, 51k codes; the add-to-list step)
- M31 Patient chart houses EVERY intake-form answer
- M23 Portal /clinics scoped to one org (unlocks Review Registration) + prune AutoTest/Demo orgs
- M17 Staff-entry card-image capture (complements M26)

### 2026-06-21 batch (AgentMisc)
| # | Item | Status | Commit |
|---|---|---|---|
| M40 | Edit-patient secondary/tertiary "use payer name" buttons | ✅ live `7cc320f4` | `f75b4caa1` |
| M42 | Kanban refocus/refresh moved card after any board-changing action | ✅ live `7cc320f4` | `f75b4caa1` |
| M43 | Portal check-in address renders structured block like Registration | ✅ live `7cc320f4` | `f75b4caa1` |
| M44 | Financial "Same as Patient" — broaden name sources + feedback (was silent no-op) | ✅ live `7cc320f4` | `b5e9be5a4` |
| M45 | Patient Chart "Submitted Forms" grid (all portal forms forever, date + Open) | ✅ live `7cc320f4` | `08e038671` |
| M46 | Patient Chart "Kanban" button sets default/focused patient | ✅ live `7cc320f4` | `08e038671` |
| M47 | Active Kanban template name shown under the heading | ✅ live `2187` | `9a332ec54` |
| M48 | Encounter "Order Medications (eRx)" section (RxNorm search → /api/erx) | ✅ live `2187` | `5a46cecaa` |
| M49 | Encounter resume from Kanban: GET /api/encounters?appointmentId get-or-create (no new blank encounter; provider defaulted) | ✅ live `2187` | `4bfc6a9c6` |
| M50 | Charge Review lookup pulls from Charge Master (coding-search LEFT JOIN charge_master, auto-fills fee) | ✅ live `2187` | `4bfc6a9c6` |
| M51 | "Scrub Claim" button on claim detail → /api/claim-scrub-preview (errors/warnings inline) | ✅ live `2187` | `4bfc6a9c6` |
| M52 | Claim Submit no-op fixed (Submit now shows for approved/pending; status→submitted moves card) | ✅ live `2187` | `4bfc6a9c6` |
| M53 | Calendar move-vs-new: prompt New / Modify / Cancel (Modify updates, no new INSERT) | ✅ live `2187` | `9a332ec54` |
| M54 | Cancel appointment asks reason → status=cancelled + reason logged to patient chart (source_record_events) | ✅ live `2187` | `9a332ec54` |
| M55 | Kanban appointment Cancel (was absent → no-op): prompts reason → PUT cancel → refresh/refocus | ✅ live `2187` | `9a332ec54` |
| M56 | Calendar right pane lists selected patient's appointments (Modify/Cancel each) | ✅ live `2187` | `9a332ec54` |
| M57 | Calendar "Open Encounter" → "Open Kanban" (focused on patient) | ✅ live `2187` | `9a332ec54` |
| M58 | Kanban Configure: Select All / Clear All buttons | ✅ live `2187` | `9a332ec54` |
| M59 | Kanban Configure: include the "All Work" lane (was excluded) | ✅ live `2187` | `9a332ec54` |

### 2026-06-26 batch (AgentMisc)
| # | Item | Status | Commit |
|---|---|---|---|
| M60 | Portal Users list — per-patient visual separation (each user renders as two stacked rows; added `pu-block` classes, heavy top divider, left accent bar, zebra banding so a new patient is obvious when scrolling) | ✅ live `1589` (`618fa3ec4`); verified `/ui/portal-users.html` 200 w/ pu-block/accent/zebra markers | `1000a54ff` |

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: CURRENT.

- Classified as a status doc: an append-only AgentMisc ledger of ad-hoc founder-requested fixes, each row carrying a commit + (for live items) a live-build proof. Spot-verified the referenced commits against `git log` (e.g. M32 `503581e75`, M33 `40e2ca298`, M37 `09b56c2c5`, M44 `b5e9be5a4`, M45/M46 `08e038671`, M48 `5a46cecaa`, M49-M52 `4bfc6a9c6`, M53-M59 `9a332ec54`) — all present and described accurately.
- Deploy command line already matches the canonical hermetic Cloud Build path (`app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml`, `_RUN_SERVICE=claimsprocessing-api`, verify via `/api/health`); no stale `ci-deploy.ps1`/`enqueue-deploy.ps1` break-glass path is presented as current. No `[[wikilinks]]`, no fabricated build numbers, no wrong platform claims. Left the retrospective ledger rows unchanged (they are point-in-time records and must not be back-dated).
- ~~FLAG (no action taken): the newest batch (M47-M59) is still marked "deploying b0yi27et0"...~~ **RESOLVED 2026-06-26:** all three backing commits (`9a332ec54`, `5a46cecaa`, `4bfc6a9c6`) confirmed ancestors of the live build via `git merge-base --is-ancestor`; live `/api/health` reports build **2187** (gitCommit `3e6fd00228`, gitDirty=false). M47-M59 rows stamped `✅ live 2187`. This log predates the 2026-06-22 MR6 delivery / MR7-active milestone, which is expected for a dated ledger and tracked authoritatively in PracticeForceOneMR7Table.md.
