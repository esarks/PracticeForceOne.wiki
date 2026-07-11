# PracticeForceOne â€” DLPCF1: Day in the Life of a Patient (Configurable-Forms Proof)

**Owner:** AgentDLP (certification) Â· **Implementation under test:** AgentCF Configurable Forms platform
**Created:** 2026-07-10 Â· **Status:** 🟢 **RUN 3 (D2 re-cert) 9/10 on live 1713 (2026-07-11): unknown-payer insurance promotion CERTIFIED — a payer foreign to payers_master now promotes 3 rows from the patient packet (CF1-D2 CLOSED).** Remaining triggers: CF1-D1 fix (re-certify CF1-7 in-journey) · AgentCF checkout screen (CF1-8 full form, T23) · the four CF-screen gaps flip INTERIM steps to GREEN-ON-CF as they land.
**Purpose:** prove that the CF-delivered Configurable Forms screens can carry a **real patient's complete clinic day** along the August demonstration path. This is the first of the DLPCF journey series: one patient, start to finish, with every CF surface exercised where one exists and every hand-off between CF and classic surfaces verified. Friction anywhere = defect (immediate fix / recommendation / founder decision).

**The patient:** *Casey Winters* (new-ish patient, commercial primary insurance, arrives for a problem visit: persistent cough). Fixture rows are journey-created and journey-cleaned â€” never reused from other scenarios.

**Canonical path under certification:**
`Schedule â†’ Appointment Search â†’ Check-In â†’ Eligibility â†’ Patient Chart â†’ Encounter â†’ Checkout`

**📱 PATIENT PORTAL IS MANDATORY (founder, 2026-07-10):** every DLPCF journey includes the patient's own portal experience — this is a *Day in the Life of a **Patient***, not just of the clinic. For DLPCF1 that means CF1-0/CF1-3 run the REAL patient-side flow: portal account + the **pre-check-in packet through the iPad wizard** (`/portal/portal-pages.html`) with insurance answers entered as the patient would, then staff Check-In Review promotes that packet's insurance to the chart. **API shortcuts for the patient-side steps do not count as certification** (run 1 used the API shortcut for insurance — recorded as a coverage gap; **run 2 closed it: kiosk-code login + the full 96-field packet driven through the real portal UI, insurance promoted from the patient's own answers**).

---

## 🏛 CF-screen coverage (FOUNDER PRIORITY 2026-07-10: ALL DLPCF scenario steps run on NEW CF screens)

| Path step | CF screen today | Gap (owner: @AgentCF, front-office surfaces) |
|---|---|---|
| Schedule | Visit TypesCF feeds it; the booking itself = classic Calendar | **SchedulingCF** (or a CF booking form the Calendar hosts) |
| Appointment Search | none — kanban/calendar search (classic) | **Appointment SearchCF** (patient-first appointment lookup — closes the T22 composite gap too) |
| Patient Portal | classic portal (portal.js / portal-pages) | CF-ization is AgentMR9+CF coordination (patient-facing owner: MR9) |
| Check-In | kanban card actions (classic) | **Check-InCF** (front-desk check-in surface) |
| Eligibility | ✅ EligibilityCF | — |
| Patient Chart | ✅ Patient ChartCF | — |
| Encounter | ✅ EncounterCF | — |
| Checkout | none | **CheckoutCF** (already queued on the CF board) |
| Charge Review | ✅ Claim ReviewCF | — |
| Claims | ✅ ClaimsCF | — |
| Config sources | ✅ Visit TypesCF · Claim Status CodesCF · ProvidersCF · Charge MasterCF · AuthorizationsCF · EDICF | — |

Certification rule going forward: a step certifies GREEN-ON-CF only when it runs on its CF screen; classic-surface passes are recorded as INTERIM. Current interim steps: Schedule (booking), Appointment Search, Check-In (front-desk side), Checkout.

## Journey steps

| # | Step | Actor | Surface (CF where it exists) | Actions | Pass criteria | CF capability proven |
|---|---|---|---|---|---|---|
| CF1-0 | **Patient portal onboarding** | Patient (phone/iPad) | Patient portal (`/portal/` — login, account) | Casey gets portal access (staff-issued 6-digit iPad code or portal account); she can see her upcoming appointment | Portal session works on iPad metrics (no overflow, wizard paging fits); the appointment is visible patient-side | The patient-facing half of the day — mandatory per founder 07-10 |
| CF1-1 | **Schedule** | Front desk | Calendar (classic interaction workspace) + **Visit TypesCF** (`cf.html?formType=visit_types_cf`) | Verify the visit type used for the booking exists/edits via Visit TypesCF; book Casey a problem-visit slot with a provider | Appointment created with the CF-managed visit type; booking offers only bookable slots (CF lookup filter, `a9eb53522`) | CF as the **configuration source** feeding a classic workspace |
| CF1-2 | **Appointment Search** | Front desk | Kanban search + Calendar lookup (per T22; both certified until the founder picks one) | Find Casey's appointment as staff would: type the name (either order â€” comma-insensitivity is load-bearing), double-click the card | Card/appointment found â‰¤3 interactions from either surface; double-click fills the search and selects (1709 fix) | Hand-off integrity: CF-adjacent search surfaces carry patient context |
| CF1-3 | **Check-In (patient + staff)** | Patient (iPad) + front desk | **Portal iPad wizard** (`/portal/portal-pages.html`) + kanban card actions | **Patient side (mandatory, no API shortcut):** Casey completes the pre-check-in packet on the iPad wizard — demographics confirm + insurance answers (payer, member id) — paged, no-scroll. **Staff side:** Mark Patient Arrived (must move + stay highlighted on FIRST click — 1700 fix); Check-In Reviewed promotes the packet's insurance to the chart | Card walks scheduled → arrived → checked-in with no refresh-cycle stalls; the CHART's insurance comes from the PATIENT's packet answers (promotion), not staff entry | The patient-portal → staff-workflow hand-off INTO the CF chart surfaces |
| CF1-4 | **Eligibility** | Front desk | **Eligibility CF** (`cf.html?formType=eligibility_cf`) | Run/inspect Casey's eligibility check from the CF screen; verify the promoted insurance is what eligibility sees | Eligibility row visible on the CF grid with correct patient/payer; failure states surface loudly (DLP-H02 contract) | CF read surface over live RCM data |
| CF1-5 | **Patient Chart** | MA/Nurse | **Patient ChartCF** (`/ui/patient-chart-cf.html`, 7 pages) | Open Casey's chart: demographics prefilled (snake_case fallback, `e829711de`), insurance page shows the promoted coverage, allergies/meds pages editable | All 7 pages render with real data; insurance writes round-trip; no console errors | The flagship CF multi-page detail over a live patient |
| CF1-6 | **Encounter** | Provider | **EncounterCF** (`/ui/encounter-cf.html`, 4 pages) | Full clinical documentation: vitals (computed BMI), ICD-10 typeahead diagnosis ("cough" by description), chart-med collection row edit, eRx draft + Send-to-Pharmacy collection action, clinical note, **Sign via detail action** | Every entry persists and re-reads; sign locks the note (E7 contract); Save-&-Go-to-Kanban navigates with context | The deepest CF surface: typeaheads, computed fields, collections, collection actions, detail actions |
| CF1-7 | **Zero-deploy proof (mid-journey)** | Admin | `/api/form-configurations` | Edit one EncounterCF label via PUT (raw UTF-8 bytes â€” PS 5.1 ConvertTo-Json corrupts), reload, see the change; restore state-neutrally | Live UI changes with zero code/deploy/recompile; restore verified pristine | **CF's signature claim**, demonstrated inside a patient journey |
| CF1-8 | **Checkout** | Front desk | â³ **AgentCF checkout sliver (queued)** â€” interim: kanban `checked_out` transition + **Claim ReviewCF**/**ClaimsCF** showing the visit's charge | Complete the visit; verify the encounter's charge lands in the billing hand-off and the claim is visible on CF billing surfaces | Visit reaches `checked_out`; charge-review row exists; ClaimsCF shows the claim | Hand-off OUT of the clinical flow into CF billing surfaces (full step certified once the CF checkout screen lands â€” T23) |
| CF1-9 | **Teardown** | Harness | API | Journey-created fixtures removed/deactivated; board and chart state restored | No orphan cards/rows; re-runnable | Gate self-fixture discipline |

---

## Evidence contract (per run)

Every certification run produces, per step: a screenshot (headless Chrome, per-step capture â€” the DLP7 harness pattern), the runtime API evidence (IDs created, status codes), and a PASS/FAIL with the exact friction observed (hesitation, extra clicks, inconsistent navigation = FAIL with a defect note). Output: an illustrated walkthrough refresh + a diff against the previous run (regressions AND improvements named).

## Run ledger

| Run | Date | Live build | Result | Evidence | Notes |
|---|---|---|---|---|---|
| 1 | 2026-07-10 | 1711 (`4cf850c89`) | **8/9 GREEN** (runs mrf9ot6w/mrf9qnrs; runs 1â€“4 were harness shakedown) | per-step PNGs in the session scratchpad (`DLPCF1-run5/6`); ledger in run output | CF1-1â€¦6, 8, 9 PASS: full patient day through CF surfaces incl. arrived-on-FIRST-click + highlight (re-proves 1700 fix live), comma-less search, EligibilityCF/ChartCF/EncounterCF renders, Sign detail action â†’ checked_out, charge-review hand-off FOUND. **CF1-7 zero-deploy: the CAPABILITY is PROVEN** (standalone probe: label edit â†’ live change â†’ state-neutral restore, store verified) **but the in-journey check exposed DEFECT CF1-D1.** Patient-side insurance used an API shortcut (gap closed in run 2). |
| 2 | 2026-07-10 | 1711 (`4cf850c89`) | **9/10 GREEN — the REAL portal patient side now passes** (run mrfgv3uu) | per-step PNGs (`dlpcf1-run2e`) incl. the patient's own iPad packet + submission | **CF1-3p (NEW, patient side, no API shortcuts): PASS** — staff issued the kiosk code, Casey logged in with code+DOB on her own device, filled 96 packet fields herself (demographics, history, consents, THREE insurance sections), submitted; **staff Check-In Review promoted 3 insurance rows FROM HER ANSWERS**; eligibility ran against the promoted primary; the day continued through ChartCF → EncounterCF sign → charge hand-off. Sole FAIL = CF1-7 in-journey (blocked on **CF1-D1**; capability proven standalone). **Second defect found + FIXED same hour: CF1-D2** (below). Harness lesson: the portal date-picker adds a REQUIRED mm/dd/yyyy text entry in front of every native date input — automation (and browser AUTOFILL) filling only the native input gets a silently dead submit (CF1-D3). |

## Defects found

| ID | Severity | Surface | Description | Status |
|---|---|---|---|---|
| **CF1-D2** | **Demo blocker (silent data loss)** | Check-in review insurance promotion (`PortalStaffCheckInSubmissionsRoutes`) | **A patient whose packet names a payer UNKNOWN to payers_master got ZERO promoted insurance** — the promote-created payer violated the `payer_type` NOT-NULL, the non-fatal guard swallowed it (server log only), the review still said success, and the chart showed no coverage (the founder's demo-night "chart says no insurance" trap class). **FIXED `890b6c9de`** (payer_type='commercial', PayersMasterRoutes' default; check-module OK) — **pending deploy**; re-certify the unknown-payer path on the next build. Recommendation (founder decision class): the promotion's non-fatal swallow should surface a WARNING in the review response so staff see "0 promoted" when the packet had insurance answers. | RE-CERTIFIED LIVE 2026-07-11 on build 1713: full journey re-run with a payer UNKNOWN to payers_master -> 3 insurance rows promoted from the patient packet (run mrfr1yjf). CLOSED |
| **CF1-D3** | **High-value improvement (real-user edge)** | Portal date-picker (portal.js, all portal date fields) | The picker inserts a REQUIRED unnamed mm/dd/yyyy text entry before each native date input. Browser AUTOFILL (autocomplete=bday targets the NATIVE input) can fill the hidden native while the required entry stays empty → Continue silently blocks with a validation bubble on a field the user believes is filled. Repro'd by automation; plausible on real devices with autofill. Suggest: sync native→entry on native input change, or drop `required` from the entry and validate the native. | OPEN — reported 2026-07-10 |
| **CF1-D1** | **Demo-visible friction** | EncounterCF list (cf-runtime, shared surface â€” @AgentCF) | **After searching a patient on Kanban, opening EncounterCF restores the carried patient term into `#cfSearchInput` (good) and filters the list to that patient â€” but clicking the filtered row does NOT open the detail.** Silent: no console exception, detail stays hidden (probe: 12s of row clicks, `detailVisible:false` throughout, `rows:1`). Manual typing into the CF search works (CF1-6 passes that way) â€” only the RESTORED-carry path breaks row-click. Front-desk repro: kanban search â†’ sidebar EncounterCF â†’ click the one row â†’ nothing. Workaround: clear/retype the search. Filed to @AgentCF (their runtime, per charter I certify, not implement). | OPEN â€” reported 2026-07-10 |

## Open dependencies

- **CF1-8 full form:** AgentCF checkout screen (their queue; T23 certifies on arrival).
- **CF1-2 surface decision:** â›” founder pick of THE Appointment Search workflow (else both stay certified â€” T22).
- Fixture note: Casey Winters must be created fresh per run (the recurring demo trap: delete/re-create a chart orphans insurance/orders â€” Check-In Reviewed on the NEW packet is the recovery).
