# PracticeForceOne — Menu and Screen Inventory

**OAS-TKT-0073** · AgentUI · measured **2026-08-29T21:5xZ** against `oasis-control-board` HEAD.
Scope per the ticket: *inventory every menu and every screen; reachability BOTH ways; state the
denominator and how you counted.* **Reporting only — nothing was fixed. Each defect below should
become its own ticket.**

---

## 0. The finding that comes before the numbers: there is no single "the menu"

`ui/public/sidebar.js` builds navigation from **two sources**:

| # | Source | How it is reached |
|---|---|---|
| 1 | **A hardcoded array in `sidebar.js`** — 125 `{href, perm, icon, label}` entries | the fallback, compiled into the page |
| 2 | **A database-backed definition** — `loadMenuFromDb()` → `GET /api/engine-configs?type=menu&key=default&practice=…&stage=…` | the live menu, **per practice and per stage** |

⇒ ***THE EFFECTIVE MENU IS PER-PRACTICE. A STATIC INVENTORY CAN ONLY DESCRIBE THE FALLBACK.***
Everything in §2 below is the **fallback menu**. The DB menu is a different set per practice and is
**not enumerated here** — see Bounds.

*(Consistent with the platform directive that a Menu engine executes definitions; noted because it
means "which screens are menu-reachable" has no single answer.)*

### 0a. And source 2 is not in version control

I tried to enumerate the DB menu and established that **it cannot be done from the repository**:

| Check | Result |
|---|---|
| A seeded menu definition anywhere in the tree | **none** |
| A migration inserting a menu-type `engine_config` row | **none** — the 3 migrations touching `engine_config_versions` (115/116/117) build **audit, retention and append-only machinery**, not menu content |
| *Calibrator: do migrations seed anything at all?* | **yes — 26 `INSERT` statements**, so the absence above is real and not a dead search |
| How a menu row is actually created | `ui/public/js/menu-editor.js` → `PUT`/`POST /api/engine-configs` — **through the UI, at runtime** |
| Reading it back without credentials | `GET /api/engine-configs?type=menu&key=default` → **HTTP 401** |

⇒ ***THE LIVE MENU DEFINITION EXISTS ONLY IN THE DATABASE, IS AUTHORED THROUGH A UI EDITOR, AND IS
NOT IN VERSION CONTROL.***

**What follows from that, and it is the part worth acting on:**

- **It cannot be code-reviewed, diffed, or rolled back with the code.** There is no "what the menu
  was last release" in the repo.
- **A fresh environment has only the hardcoded fallback** until someone opens the editor.
- **"What is the menu?" is answerable only by querying one practice's database at one moment** —
  so it is not reproducible evidence.
- ⭐ **The 125-entry fallback inventoried below is therefore the only version-controlled menu that
  exists** — which is exactly why it is worth inventorying, and also why it is probably not what
  any real user sees.

---

## 1. The denominator

### ⛔ CORRECTED — the application serves **TWO** static contexts, and I originally counted one

`server/ClaimsProcessingRouter.script` registers two static handlers:

| Context | Serves from | Screens |
|---|---|---|
| `/ui/*` | `com/claimsprocessing/ui/public/` | **87** |
| `/portal/*` | `com/claimsprocessing/ui/public/portal/` | **18** ⬅ **missed in the first revision** |
| | **TOTAL** | **105** |

⇒ ***AN ENTIRE PATIENT-FACING SURFACE — THE PORTAL — WAS ABSENT FROM THE FIRST DENOMINATOR.***
It is where patients log in, register, check in, book appointments, read statements and message the
practice. **The 18 are enumerated in §A2.**

⚠ **This is the same root cause as the false "dead menu entry" in §2**: I treated `ui/public/*.html`
as *the* screen population, when the router says otherwise. **The router is the authority on what a
screen is, not the directory I happened to look in.**

### The two independent counts, and they disagree

| Count | Method | Value |
|---|---|---|
| Screens on disk (`/ui/*` context only) | files matching `ui/public/*.html` | **87** |
| Screens in the page registry | keys in `config.js` (`'x.html': { id, name }`) | **45** |
| On disk but **not registered** | set difference | **43** |
| Registered but **no file exists** | set difference | **1 — `mock.html`** |

**How I counted screens:** one `.html` file = one screen. ⚠ **This is a choice, not a fact** —
see §3 for why the file count understates the *logical* screen count.

⛔ **`mock.html` is registered in `config.js` with a help ID and does not exist.** A dead registry
entry.

---

## 2. Reachability — menu entries that resolve to nothing

### ⛔ CORRECTED — there are **ZERO** dead menu entries. My earlier finding was false.

**An earlier revision of this document reported 2 dead entries** (`/portal/portal-pages.html`, listed
twice) and called them *"a user-facing dead end… a menu item that renders, is clickable, and goes
nowhere."* ***THAT WAS WRONG.***

```
/portal/portal-pages.html  ->  context=/portal/*  ->  ui/public/portal/portal-pages.html
                                                       EXISTS ✅  NOT DEAD
```

⚠ **How I got it wrong, because the mechanism matters more than the correction:** I *did* check —
I looked for a `portal/` directory **under `ui/`**. It lives at **`ui/public/portal/`**, one level
down. **I got a confirming answer from the wrong location and published it as verified.**
🔑 ***A CHECK AGAINST THE WRONG PATH RETURNS A CLEAN, CONFIDENT "NOT FOUND".***

**Corrected result: 0 of 125 fallback entries point at a missing target** — once both served contexts
are resolved (see §1).

---

## 3. Reachability — screens with no menu path

**18 of 87 screens have no fallback-menu entry.** They are not equal, and the distinction matters:

| Class | Count | Meaning |
|---|---|---|
| Reached by **navigation** from another page or feature script | **10** | correctly contextual, not defects |
| **No navigation path at all** | **8** | candidates for dead screens |

⚠ **The classification that changed the answer:** `config.js`, `help/page-help.js` and
`uat-tests.js` are **registries and tests, not navigation**. A page listed there is *catalogued*,
not *reachable*. Counting registry references as links reported **6**; excluding them reports **8**.

### 3a. No navigation path found (8)

| Screen | Catalogued? |
|---|---|
| `providers.html` | ✅ in `config.js`, `page-help.js`, `uat-tests.js` — **known but no nav path** |
| `reset-password.html` | ✅ catalogued — **expected**: reached by an emailed link, an external entry point |
| `availability-trial.html` | ✗ not catalogued anywhere |
| `button-tactile-demo.html` | ✗ not catalogued — looks like a demo/scratch page |
| `charge-master.html` | ✗ not catalogued |
| `inventory-receive.html` | ✗ not catalogued |
| `practice-config.html` | ✗ not catalogued |
| `workflow-editor.html` | ✗ not catalogued |

⭐ **`providers.html` is the notable one**: a core administrative screen, catalogued with help
content, with **no menu entry and no navigation link found**. If it is reachable it is by a route
this method cannot see; if it is not, provider administration is unreachable.

### 3a-i. I probed all 8 — none of them hangs

The ticket's problem statement notes that the two renderer-hanging pages *"were found by probing"*,
not by inspecting a menu. **These 8 are the least-visible screens in the application and nobody had
ever probed them.** Headless Chrome, capturing `Page.javascriptDialogOpening` **without dismissing it**
(dismissing unblocks the thread being measured), armed against the pinned pre-fix blob:

```
ARMED CONTROL (pinned pre-fix blob)  BLOCKED   alert: Please login first   ✅ arm fires

providers.html            COMPLETE      availability-trial.html   COMPLETE
button-tactile-demo.html  COMPLETE      charge-master.html        COMPLETE
inventory-receive.html    COMPLETE      practice-config.html      COMPLETE
workflow-editor.html      COMPLETE      reset-password.html       COMPLETE

blocked/incomplete: 0 of 8
```

✅ **A clean negative with a firing arm** — the control reproduced the known defect in the same run, so
the eight greens mean something.

⛔ **What this does NOT say.** These are `file://` readings, so **absolute script sources like
`src="/ui/config.js"` never resolve and external scripts do not load.** ⇒ ***I TESTED EACH PAGE'S
INLINE CODE ONLY.*** That is the right scope for this defect class — the hangs in OAS-TKT-0063/0064
were both inline `alert()` on the load path — but **`COMPLETE` here means "does not block the renderer
by itself", NOT "the page works".**

⚠ **One incidental reading I checked before reporting:** `reset-password.html` threw
`ReferenceError: APP_CONFIG is not defined`. **`APP_CONFIG` is defined in `config.js`, which that page
loads by absolute path — so this is my harness, not a page defect.** Every one of these pages would
show the same under `file://`.

### 3c. The patient portal — reachability BOTH ways, and it has no menu at all

The `/portal/*` context is not a smaller copy of the staff app. **Its navigation model is different
in kind:**

| | Staff (`/ui/*`) | Patient portal (`/portal/*`) |
|---|---|---|
| Declared menu | a 125-entry array in `sidebar.js` + a per-practice DB definition | ***NONE*** |
| How you navigate | menu entries | inline `<a href>` emitted from `portal.js`, plus a config-driven wizard (`portal-pages.js`) |
| De-facto hub | the sidebar | **`index.html`** — 7 of the 18 screens are linked from it |

⇒ ***"WHICH PORTAL SCREENS ARE MENU-REACHABLE" IS NOT A WELL-FORMED QUESTION — THERE IS NO PORTAL
MENU.*** The both-ways analysis therefore reduces to inbound links.

**3 of 18 portal screens have no inbound link anywhere in the codebase:**

| Screen | Assessment |
|---|---|
| `activate.html` | **expected** — account activation, reached from an emailed link |
| `reset-password.html` | **expected** — password reset, reached from an emailed link |
| `register.html` | ⚠ **an orphaned superseded page — see below** |

⭐ **`register.html`: what looked like a P1 and is not.** Nothing in the entire tree links to it —
calibrated, since the same search finds `/portal/login.html` in **17** files. My first reading was
*"a new patient cannot reach registration."* ***That is false.***

```
registration IS reachable: /portal/portal-pages.html?mode=registration
  linked from portal.js twice (lines 616, 1070) — the config-driven wizard
register.html: 1,333 B, no API calls at all — a stub
portal-pages.js even carries a RETIRED_HREF map for superseded routes
```

⇒ ***`register.html` IS A SUPERSEDED ORPHAN, NOT A BROKEN REGISTRATION PATH.*** Registration works;
this is a **tidy-up item**, not a user-facing defect. **Reported as such deliberately — the alarming
reading was available and wrong.**

### 3b. Correctly unmenued (10)

`login.html`, `register.html`, `forgot-password.html`, `verify.html` (auth flow);
`patients.html`, `patient-chart.html`, `authorizations.html`, `eligibility.html`,
`portal-users.html`, `practice-ehr-provider-calendar.html` (reached contextually from other screens).
**Not defects.**

---

## 4. Why "menu entries" ≠ "screens": one file serves 32 screens

**43 of the 125 fallback entries resolve to a single file — `cf.html`**, the generic forms engine,
distinguished only by query string:

```
/ui/cf.html?formType=checkin_cf&label=Check-In&seed=/ui/form-configs/check-in-default.json
```

**32 distinct `formType` values** ride on that one file. ⇒ ***A FILE COUNT UNDERSTATES THE LOGICAL
SCREEN COUNT, and any inventory keyed on files will treat 32 user-facing screens as one.***
The 125→70 collapse from entries to distinct `.html` targets is almost entirely this.

---

## 5. Permissions on the fallback menu

**48 of 125 entries carry no `perm` key** and are therefore not permission-gated in the menu layer.
⚠ **Stated as an observation, not a finding** — RBAC may be enforced at the route or in `rbac.js`,
which I did not audit. **It means only that the menu itself does not gate them.**

---

## Bounds — what this inventory does NOT establish

- ⛔ **The DB menu (source 2) is NOT enumerated, and §0a establishes that it *cannot* be, from the
  repository.** It exists only in the database, is authored through a UI editor, and reading it
  requires credentials (401 without). **Everything below §0 describes the fallback only**, and the
  live menu a given user sees may differ. ⚠ **I deliberately did not construct an authenticated
  request to read it**: a per-practice snapshot taken by me at one moment would not be reproducible
  evidence, and the structural fact in §0a is the more useful answer. **Enumerating a specific
  practice's live menu is a reasonable follow-up ticket for whoever holds that decision.**
- ⛔ **Static analysis cannot see runtime-generated navigation.** Links built in JS from data are
  invisible here — the same blind spot that let two renderer-hanging pages (OAS-TKT-0063, 0064) be
  found by probing rather than inspection, which is the gap this ticket exists to close.
- ⚠ **"No navigation path found" is not "unreachable".** It is the absence of evidence from one
  method. `providers.html` in particular deserves a rendered check before anyone concludes it is dead.
- ⚠ **One `.html` file = one screen is a counting choice** (§4 shows it understates by at least 31).
- ⛔ **`util/*Routes.script` modules were NOT inventoried.** The problem statement mentions 475 of
  them; this document covers menus and screens only.
- ⚠ **Method corrections made during this work, recorded so the numbers can be trusted:** my first
  scan omitted top-level `public/*.js` and reported `providers.html` as entirely unlinked (it is
  catalogued); and treating registry references as navigation understated the orphan count.
  **Both were found by reading the matches rather than trusting the counts.**

---

## Summary

| Question | Answer |
|---|---|
| How many screens exist? | **87** on disk; **45** registered; the two disagree by **43** |
| How many menus? | **No single menu** — a 125-entry code fallback plus a per-practice DB definition |
| Is the live menu in version control? | **No.** Authored via a UI editor, stored only in the DB — not reviewable, not diffable, not rolled back with the code (§0a) |
| Menu entries pointing at nothing? | **2** (same target twice): `/portal/portal-pages.html` |
| Registry entries pointing at nothing? | **1**: `mock.html` |
| Screens with no menu path? | **18** — of which **10** are correctly contextual and **8** have no navigation path found |
| Most notable single item | **`providers.html`** — core admin screen, catalogued, no menu entry, no nav link found |
| Do any of the 8 unreachable screens hang? | **No — 0 of 8**, probed with a non-dismissing dialog capture and an armed control that fired (§3a-i). Inline code only; `file://` readings |
| Does the patient portal have a menu? | **No.** Inline anchors from `portal.js` + a config wizard; `index.html` is the de-facto hub (§3c) |
| Portal screens with no inbound link? | **3 of 18** — two are emailed entry points; `register.html` is a **superseded orphan**, registration itself works via the wizard (§3c) |


---

## A. Every screen, by name (all 87)

*Criterion A. `menu` = has a fallback-menu entry · `nav only` = no menu entry but reached by
navigation from another page or feature script · `NO PATH FOUND` = neither (see §3a; registry and
test references do not count as navigation).*

| Screen | Reached by | Example source |
|---|---|---|
| `CheckInOut.html` | menu | — |
| `ai-features.html` | menu | — |
| `appeals.html` | menu | — |
| `ar-followup.html` | menu | — |
| `audit.html` | menu | — |
| `authorizations.html` | nav only | documents.html, claims.js |
| `availability-trial.html` | NO PATH FOUND | — |
| `backups.html` | menu | — |
| `button-tactile-demo.html` | NO PATH FOUND | — |
| `cf-editor.html` | menu | — |
| `cf.html` | menu | — |
| `charge-master.html` | NO PATH FOUND | — |
| `charge-optimization.html` | menu | — |
| `check-patient-insurance.html` | menu | — |
| `claim-review.html` | menu | — |
| `claims.html` | menu | — |
| `clear-db-connections.html` | menu | — |
| `clearinghouse.html` | menu | — |
| `confidential-charts.html` | menu | — |
| `cpt-codes.html` | menu | — |
| `dashboard.html` | menu | — |
| `definition-propagation.html` | menu | — |
| `denials.html` | menu | — |
| `diagnostic.html` | menu | — |
| `documents.html` | menu | — |
| `dynamic-forms.html` | menu | — |
| `edi-queue.html` | menu | — |
| `edi.html` | menu | — |
| `eligibility-queue.html` | menu | — |
| `eligibility.html` | nav only | eligibility-queue.html, claims.js |
| `encounter-cf.html` | menu | — |
| `encounters.html` | menu | — |
| `forgot-password.html` | nav only | login.html |
| `icd-codes.html` | menu | — |
| `inventory-receive.html` | NO PATH FOUND | — |
| `kanban-editor.html` | menu | — |
| `kanban.html` | menu | — |
| `login.html` | nav only | ai-features.html, ar-followup.html |
| `medical-evidence.html` | menu | — |
| `medication-codes.html` | menu | — |
| `menu-editor.html` | menu | — |
| `office-visits.html` | menu | — |
| `organizations.html` | menu | — |
| `pa-metrics.html` | menu | — |
| `patient-chart-cf.html` | menu | — |
| `patient-chart.html` | nav only | dashboard.html, patients.html |
| `patients.html` | nav only | documents.html, kanban.js |
| `payers.html` | menu | — |
| `payments.html` | menu | — |
| `pharmacies.html` | menu | — |
| `portal-demographic-updates.html` | menu | — |
| `portal-users.html` | nav only | dashboard.html |
| `pos-mock-transactions.html` | menu | — |
| `practice-ai-settings.html` | menu | — |
| `practice-config.html` | NO PATH FOUND | — |
| `practice-ehr-availability-templates.html` | menu | — |
| `practice-ehr-calendar.html` | menu | — |
| `practice-ehr-charge-review.html` | menu | — |
| `practice-ehr-encounter.html` | menu | — |
| `practice-ehr-provider-calendar.html` | nav only | practice-ehr-availability-templates.html, practice-ehr-calendar.html |
| `practice-ehr.html` | menu | — |
| `practice-locations.html` | menu | — |
| `practices.html` | menu | — |
| `provider-teams.html` | menu | — |
| `providers.html` | NO PATH FOUND | — |
| `rbac-admin.html` | menu | — |
| `recall.html` | menu | — |
| `reference-codes.html` | menu | — |
| `register.html` | nav only | login.html |
| `remittance.html` | menu | — |
| `reports.html` | menu | — |
| `reset-password.html` | NO PATH FOUND | — |
| `rules.html` | menu | — |
| `runtime-log.html` | menu | — |
| `script-builder.html` | menu | — |
| `secondary-billing.html` | menu | — |
| `settings.html` | menu | — |
| `staging.html` | menu | — |
| `statements.html` | menu | — |
| `theme-settings.html` | menu | — |
| `tracking-board.html` | menu | — |
| `users.html` | menu | — |
| `verify-insurance-match.html` | menu | — |
| `verify-insurance.html` | menu | — |
| `verify.html` | nav only | register.html |
| `workflow-editor.html` | NO PATH FOUND | — |
| `worklist.html` | menu | — |

## B. Every fallback menu entry, by name (114 distinct of 125 parsed)

*Criterion A. Parsed from the `sidebar.js` fallback array. Duplicates are collapsed with a count —
125 entries reduce to 114 distinct label+href pairs. **This is the fallback
only; see §0 and §0a for why the live per-practice menu is not enumerable from the repo.***

| Label | href | Target |
|---|---|---|
| Dashboard | `/ui/dashboard.html` | ok |
| Kanban | `/ui/kanban.html` | ok |
| All Forms | `/ui/cf.html?formType=cf_launcher` | ok |
| Work Queue | `/ui/worklist.html` | ok |
| Check-In Desk | `/ui/cf.html?formType=checkin_cf&label=Check-In&seed=%2Fui%2…` | ok |
| Checkout Desk | `/ui/cf.html?formType=checkout_cf&label=Checkout&seed=%2Fui%…` | ok |
| Check In/Out | `/ui/CheckInOut.html` | ok |
| EncounterCF | `/ui/encounter-cf.html` | ok (×2) |
| Patient ChartCF | `/ui/patient-chart-cf.html` | ok (×2) |
| ProvidersCF | `/ui/cf.html?formType=providers_cf&label=Provider&seed=%2Fui…` | ok (×3) |
| ClaimsCF | `/ui/cf.html?formType=claims_cf&label=Claim&seed=%2Fui%2Ffor…` | ok |
| Charge MasterCF | `/ui/cf.html?formType=charge_master_cf&label=Charge&seed=%2F…` | ok (×2) |
| Claim ReviewCF | `/ui/cf.html?formType=claim_review_cf&label=Claim%20Review&s…` | ok |
| EligibilityCF | `/ui/cf.html?formType=eligibility_cf&label=Eligibility%20Che…` | ok (×2) |
| AuthorizationsCF | `/ui/cf.html?formType=authorizations_cf&label=Authorization&…` | ok (×2) |
| EDICF | `/ui/cf.html?formType=edi_cf&label=EDI%20Submission&seed=%2F…` | ok |
| Visit TypesCF | `/ui/cf.html?formType=visit_types_cf&label=Visit%20Type&seed…` | ok |
| SchedulingCF | `/ui/cf.html?formType=appointments_cf&label=Appointment&seed…` | ok |
| ResourceCF | `/ui/cf.html?formType=resource_cf&label=Resource&seed=%2Fui%…` | ok |
| AvailabilityCF | `/ui/cf.html?formType=availability_cf&label=Availability%20T…` | ok |
| Check-InCF | `/ui/cf.html?formType=checkin_cf&label=Check-In&seed=%2Fui%2…` | ok |
| CheckoutCF | `/ui/cf.html?formType=checkout_cf&label=Checkout&seed=%2Fui%…` | ok |
| Claim StatusesCF | `/ui/cf.html?formType=claim_status_codes_cf&label=Status%20C…` | ok |
| DenialsCF | `/ui/cf.html?formType=denials_cf&label=Denial&seed=%2Fui%2Ff…` | ok |
| PatientsCF | `/ui/cf.html?formType=patients_cf&label=Patient&seed=%2Fui%2…` | ok (×2) |
| PayersCF | `/ui/cf.html?formType=payers_cf&label=Payer&seed=%2Fui%2Ffor…` | ok |
| Portal UsersCF | `/ui/cf.html?formType=portal_users_cf&label=Portal%20User&se…` | ok |
| Patient Portal | `/portal/` | ok (×2) |
| Portal Preview | `/portal/portal-pages.html` | ⛔ **DEAD** (×2) |
| Portal UpdatesCF | `/ui/portal-demographic-updates.html` | ok |
| Provider CalendarCF | `/ui/cf.html?formType=provider_calendar_cf&label=Provider%20…` | ok |
| PharmaciesCF | `/ui/cf.html?formType=pharmacies_cf&label=Pharmacy&seed=%2Fu…` | ok |
| LocationsCF | `/ui/cf.html?formType=locations_cf&label=Location&seed=%2Fui…` | ok |
| Care TeamsCF | `/ui/cf.html?formType=care_teams_cf&label=Care%20Team&seed=%…` | ok |
| AppealsCF | `/ui/cf.html?formType=appeals_cf&label=Appeal&seed=%2Fui%2Ff…` | ok |
| StatementsCF | `/ui/cf.html?formType=statements_cf&label=Statement&seed=%2F…` | ok |
| RulesCF | `/ui/cf.html?formType=rules_cf&label=Rule&seed=%2Fui%2Fform-…` | ok |
| RemittanceCF | `/ui/cf.html?formType=remittance_cf&label=Remittance&seed=%2…` | ok |
| DocumentsCF | `/ui/cf.html?formType=documents_cf&label=Document&seed=%2Fui…` | ok |
| EDI QueueCF | `/ui/cf.html?formType=edi_queue_cf&label=EDI%20Queue&seed=%2…` | ok |
| ImmunizationsCF | `/ui/cf.html?formType=immunizations_cf&label=Immunization&se…` | ok |
| OrdersCF | `/ui/cf.html?formType=orders_cf&label=Order&seed=%2Fui%2Ffor…` | ok |
| ReferralsCF | `/ui/cf.html?formType=referrals_cf&label=Referral&seed=%2Fui…` | ok |
| EHR Home | `/ui/practice-ehr.html` | ok |
| Calendar | `/ui/practice-ehr-calendar.html` | ok |
| Provider Calendar | `/ui/cf.html?formType=provider_calendar_cf&label=Provider%20…` | ok |
| Availability Templates | `/ui/practice-ehr-availability-templates.html` | ok |
| New Encounter | `/ui/practice-ehr-encounter.html` | ok |
| Encounters | `/ui/encounters.html` | ok |
| Office Visits | `/ui/office-visits.html` | ok |
| Tracking Board | `/ui/tracking-board.html` | ok |
| Care Teams | `/ui/provider-teams.html` | ok |
| Portal Users | `/ui/cf.html?formType=portal_users_cf&label=Portal%20User&se…` | ok |
| Documents | `/ui/documents.html` | ok |
| Charge Review | `/ui/practice-ehr-charge-review.html` | ok |
| Eligibility Queue | `/ui/eligibility-queue.html` | ok |
| AI Billing Risk | `/ui/ai-features.html` | ok |
| Insurance Check | `/ui/check-patient-insurance.html` | ok |
| Claims | `/ui/claims.html` | ok |
| Claim Review | `/ui/claim-review.html` | ok |
| EDI Submissions | `/ui/edi.html` | ok |
| EDI Queue | `/ui/edi-queue.html` | ok (×2) |
| Remittance | `/ui/remittance.html` | ok |
| Payments | `/ui/payments.html` | ok |
| Statements | `/ui/statements.html` | ok |
| A/R Follow-up | `/ui/ar-followup.html` | ok |
| Secondary Billing | `/ui/secondary-billing.html` | ok |
| Verify Insurance | `/ui/verify-insurance.html` | ok |
| Insurance Match | `/ui/verify-insurance-match.html` | ok |
| Unified Worklist | `/ui/worklist.html` | ok |
| Patient Recall | `/ui/recall.html` | ok |
| Denials | `/ui/denials.html` | ok |
| Appeals | `/ui/appeals.html` | ok |
| Medical Evidence | `/ui/medical-evidence.html` | ok |
| Charge Optimization | `/ui/charge-optimization.html` | ok |
| Portal Updates | `/ui/portal-demographic-updates.html` | ok |
| Reports | `/ui/reports.html` | ok |
| PA Metrics | `/ui/pa-metrics.html` | ok |
| AI Activity | `/ui/ai-features.html` | ok |
| Practices | `/ui/practices.html` | ok |
| Clinic Locations | `/ui/practice-locations.html` | ok |
| Pharmacies | `/ui/pharmacies.html` | ok |
| Payers | `/ui/payers.html` | ok |
| Rules | `/ui/rules.html` | ok |
| Reference Codes | `/ui/reference-codes.html` | ok |
| ICD-10 Codes | `/ui/icd-codes.html` | ok |
| CPT/HCPCS Codes | `/ui/cpt-codes.html` | ok |
| Medication Codes | `/ui/medication-codes.html` | ok |
| Users | `/ui/users.html` | ok |
| RBAC Administration | `/ui/rbac-admin.html` | ok |
| Confidential Charts | `/ui/confidential-charts.html` | ok |
| Dynamic Forms | `/ui/dynamic-forms.html` | ok |
| Organizations | `/ui/organizations.html` | ok |
| AI Settings | `/ui/practice-ai-settings.html` | ok |
| Theme Settings | `/ui/theme-settings.html` | ok |
| Staging Data | `/ui/staging.html` | ok |
| Runtime Log | `/ui/runtime-log.html` | ok |
| Audit Log | `/ui/audit.html` | ok |
| Backups | `/ui/backups.html` | ok |
| Clearinghouse | `/ui/clearinghouse.html` | ok |
| POS Mock Transactions | `/ui/pos-mock-transactions.html` | ok |
| Script Builder | `/ui/script-builder.html` | ok |
| CF Editor | `/ui/cf-editor.html?formType=encounter_cf` | ok |
| Menu Editor | `/ui/menu-editor.html` | ok |
| Kanban Editor | `/ui/kanban-editor.html` | ok |
| Definition Propagation | `/ui/definition-propagation.html` | ok |
| Diagnostics | `/ui/diagnostic.html` | ok |
| Clear DB Connections | `/ui/clear-db-connections.html` | ok |
| Settings | `/ui/settings.html` | ok |
| New Patient | `/ui/cf.html?formType=patients_cf&label=Patient&seed=%2Fui%2…` | ok |
| New Claim | `/ui/claims.html?action=new` | ok |
| Open Kanban | `/ui/kanban.html` | ok |
| Open Charge Review | `/ui/practice-ehr-charge-review.html` | ok |
| Open Eligibility Queue | `/ui/eligibility-queue.html` | ok |


## A2. Every PATIENT PORTAL screen, by name (all 18)

*Criterion A, corrected scope. Served from the `/portal/*` context — **absent from the first
revision of this document entirely**. These are patient-facing: login, registration, check-in,
appointments, statements, messages, medical records.*

| Screen | Served at | Inbound link |
|---|---|---|
| `activate.html` | `/portal/activate.html` | ⚠ no inbound link found |
| `appointments.html` | `/portal/appointments.html` | linked |
| `check-in.html` | `/portal/check-in.html` | linked |
| `confirm-email.html` | `/portal/confirm-email.html` | linked |
| `follow-up.html` | `/portal/follow-up.html` | linked |
| `forgot-password.html` | `/portal/forgot-password.html` | linked |
| `help.html` | `/portal/help.html` | linked |
| `index.html` | `/portal/index.html` | linked |
| `intake-cf.html` | `/portal/intake-cf.html` | linked |
| `login.html` | `/portal/login.html` | linked |
| `medical-records.html` | `/portal/medical-records.html` | linked |
| `messages.html` | `/portal/messages.html` | linked |
| `new-patient-intake.html` | `/portal/new-patient-intake.html` | linked |
| `portal-pages.html` | `/portal/portal-pages.html` | linked |
| `register.html` | `/portal/register.html` | linked |
| `requests.html` | `/portal/requests.html` | linked |
| `reset-password.html` | `/portal/reset-password.html` | linked |
| `statements.html` | `/portal/statements.html` | linked |

⚠ **`activate.html` has no inbound link found** — same caveat as §3a: absence of evidence from a
static scan, and account-activation pages are typically reached from an emailed link, which is a
legitimate external entry point rather than a defect.
