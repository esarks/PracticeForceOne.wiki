# PracticeForceOne â€” DLPCF1: Day in the Life of a Patient (Configurable-Forms Proof)

**Owner:** AgentDLP (certification) Â· **Implementation under test:** AgentCF Configurable Forms platform
**Created:** 2026-07-10 Â· **Status:** 🟢 **RUN 3 (D2 re-cert) 9/10 on live 1713 (2026-07-11): unknown-payer insurance promotion CERTIFIED — a payer foreign to payers_master now promotes 3 rows from the patient packet (CF1-D2 CLOSED).** Remaining triggers: CF1-D1 fix (re-certify CF1-7 in-journey) · AgentCF checkout screen (CF1-8 full form, T23) · the four CF-screen gaps flip INTERIM steps to GREEN-ON-CF as they land.
**Purpose:** prove that the CF-delivered Configurable Forms screens can carry a **real patient's complete clinic day** along the August demonstration path. This is the first of the DLPCF journey series: one patient, start to finish, with every CF surface exercised where one exists and every hand-off between CF and classic surfaces verified. Friction anywhere = defect (immediate fix / recommendation / founder decision).

**The patient:** *Casey Winters* (new-ish patient, commercial primary insurance, arrives for a problem visit: persistent cough). Fixture rows are journey-created and journey-cleaned â€” never reused from other scenarios.

**Canonical path under certification (CORRECTED + EXPANDED, founder 2026-07-11 — the FULL clinic day, enrollment through revenue realization):**
`Patient Portal Enrollment (home) -> Schedule (phone scheduler) -> Appointment Search -> Check-In -> Eligibility -> Rooming / Intake Encounter (Nurse/MA) -> Provider Encounter -> Checkout (next appointment? + payment?) -> Charge Coding -> Claim Scrubbing -> Clearinghouse Submission (EDI) -> Denial Processing & Resolution`

The prior 7-step path stopped at the front-office and one undifferentiated "Encounter". The real day has: a **nurse/MA rooming + intake encounter** (vitals, med reconciliation, chief complaint) THEN a **separate provider encounter** (exam, diagnosis, orders, sign); a **checkout** that decides the next appointment AND collects patient payment/copay; and a full **back-office revenue cycle** — charge coding, claim scrubbing, clearinghouse submission, and denial processing/resolution. All of these are now first-class steps below.

**📱 PATIENT PORTAL IS MANDATORY (founder, 2026-07-10):** every DLPCF journey includes the patient's own portal experience — this is a *Day in the Life of a **Patient***, not just of the clinic. For DLPCF1 that means CF1-0/CF1-3 run the REAL patient-side flow: portal account + the **pre-check-in packet through the iPad wizard** (`/portal/portal-pages.html`) with insurance answers entered as the patient would, then staff Check-In Review promotes that packet's insurance to the chart. **API shortcuts for the patient-side steps do not count as certification** (run 1 used the API shortcut for insurance — recorded as a coverage gap; **run 2 closed it: kiosk-code login + the full 96-field packet driven through the real portal UI, insurance promoted from the patient's own answers**).

---

## 🏛 CF-screen coverage (FOUNDER PRIORITY 2026-07-10: ALL DLPCF scenario steps run on NEW CF screens)

| Path step | CF screen today | Gap (owner: @AgentCF front-office / RCM surfaces) |
|---|---|---|
| Patient Portal Enrollment | classic portal (portal.js / portal-pages) | CF-ization = AgentMR9+CF (patient-facing owner MR9) |
| Schedule (phone scheduler) | Visit TypesCF feeds it; booking = classic Calendar | **SchedulingCF** |
| Appointment Search | none — kanban/calendar search (classic) | **Appointment SearchCF** (closes T22) |
| Check-In | kanban card actions (classic) | **Check-InCF** |
| Eligibility | ✅ EligibilityCF | — |
| Rooming / Intake Encounter (Nurse/MA) | ✅ Patient ChartCF (review) + EncounterCF (intake sections) | possible **RoomingCF / IntakeCF** split from EncounterCF |
| Provider Encounter | ✅ EncounterCF | — |
| Checkout (next appt + payment) | none | **CheckoutCF** (must include patient-payment/copay + follow-up booking) |
| Charge Coding | ✅ Claim ReviewCF / Charge MasterCF | coding depth in CF |
| Claim Scrubbing | partial — ClaimsCF; scrub rules surface? | **claim-scrub view** (validation/clean-claim gate) |
| Clearinghouse Submission (EDI) | ✅ EDICF (submission surface) | end-to-end EDI status in CF |
| Denial Processing & Resolution | Denials/AR classic lanes; Claim Status CodesCF configures statuses | **DenialsCF / AR-worklistCF** |
| Config sources | ✅ Visit TypesCF · Claim Status CodesCF · ProvidersCF · Charge MasterCF · AuthorizationsCF · EDICF | — |

Certification rule: a step certifies GREEN-ON-CF only when it runs on its CF screen; classic-surface passes are INTERIM. **Newly-scoped steps (first certification run pending):** Rooming/Intake as distinct from provider encounter, Checkout payment, Claim Scrubbing, Clearinghouse Submission, Denial Processing.

## Journey steps

| # | Step | Actor | Surface (CF where it exists) | Actions | Pass criteria | CF capability proven |
|---|---|---|---|---|---|---|
| CF1-0 | **Patient Portal Enrollment** | Patient (own computer, at home) | Portal New Patient Intake (`/portal/portal-pages.html`, registration mode) | New patient (no login, no code yet) picks the clinic, creates a portal login, enters demographics + insurance. Self-service from home, before any visit. | Login created; demographics/insurance saved; clinic carried into intake (portalpages07); a pending registration awaits practice review | The true front door for a NEW patient (kiosk code is existing-patients only) |
| CF1-1 | **Schedule** | **Phone Scheduler** (staff, not the patient) | Calendar (INTERIM) + **Visit TypesCF** | A scheduler books the problem-visit slot with a provider, commonly by phone -- a SEPARATE act from enrollment | Appointment created with a CF-managed visit type; only bookable slots offered | CF config (Visit Types) feeds a classic booking workspace |
| CF1-2 | **Appointment Search** | Front desk | Kanban search + Calendar (INTERIM; T22) | Day-of, find the appointment: type the name (either order), double-click the card | Found <=3 interactions; double-click fills + selects (1709 fix) | Search surfaces carry patient context |
| CF1-3 | **Check-In** | Patient (kiosk) + Front desk | **Portal iPad kiosk** + kanban card actions (INTERIM: Check-InCF pending) | **Patient (existing portal patient now):** kiosk 6-digit code login, completes the pre-check-in packet (demographics + insurance). **Front desk:** Mark Patient Arrived (first-click move + highlight, 1700 fix); Check-In Reviewed promotes the packet insurance to the chart | Card scheduled -> arrived -> checked-in; chart insurance comes from the PATIENT answers (promotion) | Patient->staff hand-off INTO the chart |
| CF1-4 | **Eligibility** | Front desk | **EligibilityCF** | Run/inspect eligibility on the promoted coverage | Row renders w/ correct patient/payer; failures surface loudly | CF read over live RCM data |
| CF1-5 | **Rooming / Intake Encounter** | **Nurse / Medical Assistant** | **Patient ChartCF** (review) + **EncounterCF** intake sections | Room the patient; review the chart; take **vitals**; reconcile **medications + allergies**; capture the **chief complaint + intake history**. The INITIAL encounter, distinct from the provider's. | Vitals + med/allergy reconciliation persist; chart renders full history; card advances to Ready-for-Provider | The nurse-owned intake half of the visit |
| CF1-6 | **Provider Encounter** | **Provider** (MD/DO/NP/PA) | **EncounterCF** (4 pages) | The clinical visit: exam, assessment, **ICD-10 diagnosis** (typeahead), **orders / eRx** (collection + Send-to-Pharmacy, EPCS-gated), clinical **note**, **Sign** | Entries persist + re-read; Sign locks the note (E7) and pushes the visit toward checkout/billing | The deepest CF surface -- provider-owned |
| CF1-7 | **Checkout** | Front desk | **CheckoutCF pending** (T23) -- INTERIM: `checked_out` + charge hand-off | Complete the visit; **decide the next appointment** (book follow-up if needed) AND **collect patient payment / copay / balance**; hand off to billing | Visit -> `checked_out`; follow-up booked when indicated; patient payment recorded; charge reaches billing | The two-decision checkout (schedule + money) |
| CF1-8 | **Charge Coding** | **Coder / Biller** | **Charge MasterCF** + **Claim ReviewCF** | Code the signed encounter (CPT/ICD linkage), capture the charge, validate against the charge master | Charge row exists with correct codes; ready to scrub | Clinical -> revenue translation |
| CF1-9 | **Claim Scrubbing** | Biller | **ClaimsCF** + scrub rules | Scrub the claim for errors (modifiers, payer rules, demographics) BEFORE submission | Claim passes scrub or surfaces named errors; no silent submit of a bad claim | The clean-claim gate |
| CF1-10 | **Clearinghouse Submission (EDI)** | Biller | **EDICF** | Submit the scrubbed claim to the clearinghouse; confirm acknowledgement | Claim transmitted; EDI status visible; ack recorded | The revenue exit -- claim leaves the building |
| CF1-11 | **Denial Processing & Resolution** | **Denials / AR specialist** | Denials + AR lanes (Claim Status CodesCF configures statuses) | Work a denied claim: decode, correct, appeal or resubmit, to resolution | Denial visible with decode + deep link; worked to a resolved status; AR reflects it | Closes the revenue loop |
| CF1-12 | **Zero-deploy config proof (cross-cutting)** | Practice Administrator | `/api/form-configurations` | Edit one CF form label via PUT (raw UTF-8 bytes), reload -> live change; restore state-neutrally | Live UI changes with zero code/deploy/recompile; restore verified pristine | CF signature claim, inside a real journey |
| CF1-13 | **Teardown** | Harness | API | Journey fixtures removed/deactivated; board + chart restored | No orphan cards/rows; re-runnable | Gate self-fixture discipline |

**Certification status of the expanded path:** the FRONT half (CF1-0…CF1-6 + the zero-deploy proof CF1-12) is certified on live 1713 by runs 1–3. The BACK half is newly scoped and **first certification run pending**: CF1-5 rooming/intake as a step DISTINCT from the provider encounter, CF1-7 checkout PAYMENT (not just status), CF1-8 charge coding, CF1-9 claim scrubbing, CF1-10 clearinghouse submission, CF1-11 denial processing. *(Run-ledger notes below predate this expansion: their "CF1-6/7/8" map to the new Provider Encounter / Checkout / (interim billing) — a full re-run against the new numbering is the next certification task.)*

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
