# PracticeForceOne — DLPCW1: Day in the Life of a Patient (Configurable-Forms Proof)

**Owner:** AgentDLP (certification) · **Implementation under test:** AgentCF/"CW" Configurable Forms platform
**Created:** 2026-07-10 · **Status:** DEFINED — first certification run pending
**Purpose:** prove that the CW-delivered Configurable Forms screens can carry a **real patient's complete clinic day** along the August demonstration path. This is the first of the DLPCW journey series: one patient, start to finish, with every CF surface exercised where one exists and every hand-off between CF and classic surfaces verified. Friction anywhere = defect (immediate fix / recommendation / founder decision).

**The patient:** *Casey Winters* (new-ish patient, commercial primary insurance, arrives for a problem visit: persistent cough). Fixture rows are journey-created and journey-cleaned — never reused from other scenarios.

**Canonical path under certification:**
`Schedule → Appointment Search → Check-In → Eligibility → Patient Chart → Encounter → Checkout`

---

## Journey steps

| # | Step | Actor | Surface (CF where it exists) | Actions | Pass criteria | CW capability proven |
|---|---|---|---|---|---|---|
| CW1-1 | **Schedule** | Front desk | Calendar (classic interaction workspace) + **Visit TypesCF** (`cf.html?formType=visit_types_cf`) | Verify the visit type used for the booking exists/edits via Visit TypesCF; book Casey a problem-visit slot with a provider | Appointment created with the CF-managed visit type; booking offers only bookable slots (CF lookup filter, `a9eb53522`) | CF as the **configuration source** feeding a classic workspace |
| CW1-2 | **Appointment Search** | Front desk | Kanban search + Calendar lookup (per T22; both certified until the founder picks one) | Find Casey's appointment as staff would: type the name (either order — comma-insensitivity is load-bearing), double-click the card | Card/appointment found ≤3 interactions from either surface; double-click fills the search and selects (1709 fix) | Hand-off integrity: CF-adjacent search surfaces carry patient context |
| CW1-3 | **Check-In** | Front desk + patient (iPad) | Kanban card actions + portal check-in packet (above-the-line portal scope) | Mark Patient Arrived (must move + stay highlighted on FIRST click — 1700 fix); iPad pre-check-in packet incl. insurance answers; Check-In Reviewed | Card walks scheduled → arrived → checked-in with no refresh-cycle stalls; packet review promotes insurance to the chart | Workflow hand-off INTO the CF chart surfaces |
| CW1-4 | **Eligibility** | Front desk | **Eligibility CF** (`cf.html?formType=eligibility_cf`) | Run/inspect Casey's eligibility check from the CF screen; verify the promoted insurance is what eligibility sees | Eligibility row visible on the CF grid with correct patient/payer; failure states surface loudly (DLP-H02 contract) | CF read surface over live RCM data |
| CW1-5 | **Patient Chart** | MA/Nurse | **Patient ChartCF** (`/ui/patient-chart-cf.html`, 7 pages) | Open Casey's chart: demographics prefilled (snake_case fallback, `e829711de`), insurance page shows the promoted coverage, allergies/meds pages editable | All 7 pages render with real data; insurance writes round-trip; no console errors | The flagship CF multi-page detail over a live patient |
| CW1-6 | **Encounter** | Provider | **EncounterCF** (`/ui/encounter-cf.html`, 4 pages) | Full clinical documentation: vitals (computed BMI), ICD-10 typeahead diagnosis ("cough" by description), chart-med collection row edit, eRx draft + Send-to-Pharmacy collection action, clinical note, **Sign via detail action** | Every entry persists and re-reads; sign locks the note (E7 contract); Save-&-Go-to-Kanban navigates with context | The deepest CF surface: typeaheads, computed fields, collections, collection actions, detail actions |
| CW1-7 | **Zero-deploy proof (mid-journey)** | Admin | `/api/form-configurations` | Edit one EncounterCF label via PUT (raw UTF-8 bytes — PS 5.1 ConvertTo-Json corrupts), reload, see the change; restore state-neutrally | Live UI changes with zero code/deploy/recompile; restore verified pristine | **CW's signature claim**, demonstrated inside a patient journey |
| CW1-8 | **Checkout** | Front desk | ⏳ **AgentCF checkout sliver (queued)** — interim: kanban `checked_out` transition + **Claim ReviewCF**/**ClaimsCF** showing the visit's charge | Complete the visit; verify the encounter's charge lands in the billing hand-off and the claim is visible on CF billing surfaces | Visit reaches `checked_out`; charge-review row exists; ClaimsCF shows the claim | Hand-off OUT of the clinical flow into CF billing surfaces (full step certified once the CF checkout screen lands — T23) |
| CW1-9 | **Teardown** | Harness | API | Journey-created fixtures removed/deactivated; board and chart state restored | No orphan cards/rows; re-runnable | Gate self-fixture discipline |

---

## Evidence contract (per run)

Every certification run produces, per step: a screenshot (headless Chrome, per-step capture — the DLP7 harness pattern), the runtime API evidence (IDs created, status codes), and a PASS/FAIL with the exact friction observed (hesitation, extra clicks, inconsistent navigation = FAIL with a defect note). Output: an illustrated walkthrough refresh + a diff against the previous run (regressions AND improvements named).

## Run ledger

| Run | Date | Live build | Result | Evidence | Notes |
|---|---|---|---|---|---|
| 1 | 2026-07-10 | 1711 (`4cf850c89`) | **8/9 GREEN** (runs mrf9ot6w/mrf9qnrs; runs 1–4 were harness shakedown) | per-step PNGs in the session scratchpad (`dlpcw1-run5/6`); ledger in run output | CW1-1…6, 8, 9 PASS: full patient day through CF surfaces incl. arrived-on-FIRST-click + highlight (re-proves 1700 fix live), comma-less search, EligibilityCF/ChartCF/EncounterCF renders, Sign detail action → checked_out, charge-review hand-off FOUND. **CW1-7 zero-deploy: the CAPABILITY is PROVEN** (standalone probe: label edit → live change → state-neutral restore, store verified) **but the in-journey check exposed DEFECT CW1-D1.** |

## Defects found

| ID | Severity | Surface | Description | Status |
|---|---|---|---|---|
| **CW1-D1** | **Demo-visible friction** | EncounterCF list (cf-runtime, shared surface — @AgentCF) | **After searching a patient on Kanban, opening EncounterCF restores the carried patient term into `#cfSearchInput` (good) and filters the list to that patient — but clicking the filtered row does NOT open the detail.** Silent: no console exception, detail stays hidden (probe: 12s of row clicks, `detailVisible:false` throughout, `rows:1`). Manual typing into the CF search works (CW1-6 passes that way) — only the RESTORED-carry path breaks row-click. Front-desk repro: kanban search → sidebar EncounterCF → click the one row → nothing. Workaround: clear/retype the search. Filed to @AgentCF (their runtime, per charter I certify, not implement). | OPEN — reported 2026-07-10 |

## Open dependencies

- **CW1-8 full form:** AgentCF checkout screen (their queue; T23 certifies on arrival).
- **CW1-2 surface decision:** ⛔ founder pick of THE Appointment Search workflow (else both stay certified — T22).
- Fixture note: Casey Winters must be created fresh per run (the recurring demo trap: delete/re-create a chart orphans insurance/orders — Check-In Reviewed on the NEW packet is the recovery).
