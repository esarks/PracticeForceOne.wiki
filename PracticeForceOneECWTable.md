# PracticeForceOne ECW — Gap Analysis Table (eCW screen benchmark)

**Owner:** AgentECW · **Created:** 2026-07-07 (founder directive) · **Status:** 🔶 SCAFFOLD — screen-grab collection still in progress; **analysis has NOT started** (founder: "Don't analyse this yet until you are finished with the screen grab").

## Charter

Benchmark PracticeForceOne against eClinicalWorks (eCW) using the collected screen
imagery, and record every **gap** (eCW has it, PFO doesn't) and **enhancement**
(PFO has it, but the eCW screen shows a materially better treatment) as one row
below. This table is the working ledger for the ECW lane, in the same
one-accountable-row style as [PracticeForceOneMR4Table](<PracticeForceOneMR4Table.md>).

## Evidence corpus (the screen grab)

Local collection: `C:\Users\ptm\Downloads\ecw` (see its `INDEX.md` for the full
source map). At scaffold time:

- `screenshots\desktop-*` — 457 full-application desktop eCW screen PNGs extracted
  from official/clinic training PDFs (clinician guide, official Progress Notes guide,
  MU2 guide, System Administration guide, portal workbook, billing payment posting,
  TeleVisits provider guide, V12 CCM workflow). Filenames encode the source PDF page.
- `screenshots\desktop-v12-scribd\` — **IN PROGRESS**: page images of the official
  eCW V12 guides (Front Office: appointments/check-in/patient record/documents/
  letters/labels/telephone-web encounters/setup · V12 Progress Notes Plan+Objective ·
  V12 new-features decks) harvested from the Scribd public viewer.
- `screenshots\mobile\` — eClinicalTouch 4 / eClinicalMobile / healow app-store shots
  (secondary; founder direction is full PC application screens).
- 15 source PDFs in the folder root for page-level context around any screenshot.

## How rows will be filled (when analysis is authorized)

Each row = one screen-evidenced gap or enhancement, traced to specific screenshot
file(s), mapped to the PFO surface it concerns (router module / UI page), sized,
and dispositioned by the founder. Row IDs: `ECW-<domain>-<n>` (e.g. `ECW-FO-1`
front office, `ECW-PN-1` progress notes, `ECW-BI-1` billing, `ECW-PT-1` portal,
`ECW-AD-1` admin).

## Gap & Enhancement Ledger

| ID | Domain / eCW screen | Evidence (screenshot file[s]) | What eCW shows | PFO today | Gap or Enhancement | Proposed PFO change | Size | Owner | Status | Founder disposition |
|---|---|---|---|---|---|---|---|---|---|---|
| — | *(rows pending — analysis deferred until screen-grab completion)* | | | | | | | | ⏳ | |

### Planned domain sweeps (order of analysis, once authorized)

1. **Front Office** — Resource Schedule / Office Visit screen (jellybeans), appointment window, check-in/checkout, patient record/hub, telephone & web encounters, documents/letters/labels.
2. **Clinical** — Progress note anatomy (HPI/exam/assessment/treatment), right chart panel/overview tab, CPOE-labs/DI, referrals, immunizations, CDSS alerts.
3. **Billing/RCM** — Claims, payment posting, EOB/ERA screens.
4. **Patient-facing** — Portal, TeleVisit flow, kiosk/registration (compare to PFO portal-pages wizard).
5. **Admin** — Security/users, practice defaults, item/code setup.

---

*Log:* 2026-07-07 AgentECW — table scaffolded per founder directive; screen-grab (Scribd V12 harvest + YouTube V12 frames) still running; no analysis performed yet.
