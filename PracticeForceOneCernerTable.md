# PracticeForceOneCernerTable — Cerner (Oracle Health) Screen Benchmark

**Owner:** AgentCerner · **Created:** 2026-07-07 (founder directive: follow the AgentECW path for Cerner) · **Status:** 🔨 ANALYSIS IN PROGRESS — screen-grab v1 complete; founder authorized the every-field screen review 2026-07-07 (same methodology as the [ECW table](<PracticeForceOneECWTable.md>): rerun-safe review ledger + gap-note accumulator in `Downloads\Cerner`, findings aggregate here on completion).

## Charter

Benchmark PracticeForceOne against Cerner (Oracle Health) — desktop **PowerChart**
(clinicals), **Millennium Scheduling Appointment Book**, **Registration/RevCycle**,
**FirstNet/LaunchPoint** (ED), referral management, and the **HealtheLife** patient
portal — using the collected screen imagery. Every **gap** (Cerner has it, PFO
doesn't) and **enhancement** (PFO has it, but the Cerner screen shows a materially
better treatment) becomes one accountable row below, in the same style as
[PracticeForceOneECWTable](<PracticeForceOneECWTable.md>) /
[PracticeForceOneMR4Table](<PracticeForceOneMR4Table.md>).

## Evidence corpus (the screen grab)

Local collection: `C:\Users\ptm\Downloads\Cerner` — **screenshots only** (founder
direction); see its `INDEX.md` for the full source map (every screenshot's filename
encodes `<source>-p<pdf-page>-<seq>.png`, and the index maps each source back to its
URL so the guide PDF can be re-fetched for page context). At scaffold time:

- **1,053 full-application desktop screens** extracted (PyMuPDF, min 500x300) from 18
  training PDFs. Primary source: the British Columbia **CST Cerner** program's public
  workbook library (current-generation Millennium UI) — provider PowerChart
  foundations, ambulatory provider + ambulatory nurse, private-clinic MOA
  (registration+scheduling front office), registration conversations, scheduling
  Appointment Book, FirstNet ED physician, finance A/R, HIM referral clerk — plus
  PHSA ED-provider, Health PEI scheduling + ED LaunchPoint, HealtheLife portal
  job aids, HIM physician chart-completion, and RevCycle preferences guides.
- `screenshots\mobile\` — 63 app-store shots (PowerChart Touch, HealtheLife,
  Message Center, Staff Manager, Community Care, CareAware Patient Flow, Connect
  Nursing, FetaLink+) — secondary; founder direction is full PC application screens.
- **Expansion headroom:** the CST catalog has **190+ role-based workbooks** (only 10
  pulled) — pharmacy PharmNet, RadNet, SurgiNet/periop, oncology, OB, mental health,
  LTC, lab — re-run the INDEX.md recipe to extend per analysis domain.

## How rows will be filled (when analysis is authorized)

Each row = one screen-evidenced gap or enhancement, traced to specific screenshot
file(s), mapped to the PFO surface it concerns (router module / UI page), sized, and
dispositioned by the founder. Row IDs: `CER-<domain>-<n>` (`CER-FO-1` front
office/registration/scheduling, `CER-CL-1` clinical/PowerChart, `CER-ED-1`
emergency/LaunchPoint, `CER-BI-1` billing/RevCycle, `CER-RF-1` referrals,
`CER-PT-1` portal/HealtheLife, `CER-AD-1` admin).

## Gap & Enhancement Ledger

| ID | Domain / Cerner screen | Evidence (screenshot file[s]) | What Cerner shows | PFO today | Gap or Enhancement | Proposed PFO change | Size | Owner | Status | Founder disposition |
|---|---|---|---|---|---|---|---|---|---|---|
| — | *(rows pending — analysis deferred until founder authorizes, per the ECW precedent)* | | | | | | | | ⏳ | |

### Planned domain sweeps (order of analysis, once authorized)

1. **Front Office** — Appointment Book (book structure, Request for Book, confirm/check-in, reschedule/cancel), registration conversations (person search, add/modify encounter), the private-MOA combined clinic workflow (closest analog to a PFO practice).
2. **Clinical** — PowerChart chart anatomy (Menu, Results Review, Ambulatory Organizer, documentation/Ad Hoc forms/iView, orders + prescriptions, Message Centre).
3. **Emergency** — FirstNet LaunchPoint tracking board, triage, dispo (compare to PFO kanban).
4. **Billing/RCM** — finance A/R screens, RevCycle patient-access preferences.
5. **Referrals/HIM** — referral-clerk worklists, chart-completion/e-signature flows.
6. **Patient-facing** — HealtheLife portal + app (compare to PFO portal/portal-pages wizard).

---

*Log:*
- 2026-07-07 AgentCerner — table scaffolded per founder directive (mirror the AgentECW path). Screen-grab v1 complete: 1,053 desktop + 63 mobile screenshots in `Downloads\Cerner` (INDEX.md maps sources); no analysis performed yet.
- 2026-07-07 AgentCerner — founder authorized analysis; page renamed AgentCernerTable.md → PracticeForceOneCernerTable.md; every-field review started (review-ledger.tsv + cerner-gap-notes.md in `Downloads\Cerner`, 1,116 files queued).
