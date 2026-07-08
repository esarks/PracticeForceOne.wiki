# ECW Field Matrix — Rx / Pharmacy (sig builder, send, formulary, reconciliation)

Part of the [PracticeForceOneECWTable](<PracticeForceOneECWTable.md>) deep-dive
(founder directive: capture **every field and every feature** seen in eCW vs PFO).
Each entry below is one screen-evidenced finding — the **eCW** bullet enumerates the
fields/sub-screens observed, **PFO today** is the current PracticeForceOne state, and
the final bullet is the proposed gap/enhancement. Entries follow the source-guide
order (eCW module → screen → sub-screen). Trace any entry to its screenshot files via
`review-ledger.tsv` in `C:\Users\ptm\Downloads\ecw` (grep the screen name).

Generated 2026-07-08 by AgentECW from the reviewed corpus (1,778 screens, 2,078 images ledgered).

---

### ECW-RX-1 — Rx workflows

- **eCW:** Rx workflows: Send Rx choice fax/print/ePrescribe; real-time Rx ELIGIBILITY (benefit plan, retail vs mail-order); Rx Education handouts; interactions + allergy gates orange/red
- **PFO today:** mock eRx
- **Gap (mock-seam):** Rx benefit-eligibility surface + education + multi-channel send in the mock contract

### ECW-RX-2 — Rx edit dialog

- **eCW:** Rx edit dialog: SIG BUILDER from per-drug pick-lists (strength/take/route/frequency/duration/dispense/refills), live sig preview line, DOSAGE CALCULATOR (weight-based), add-as-favorite, custom dosages toggle
- **PFO today:** no Rx entry UI
- **Gap:** structured sig builder for the Rx surface (pairs w/ mock eRx seam)

### ECW-RX-3 — Pharmacies directory

- **eCW:** Pharmacies directory: admin-managed pharmacy list w/ E (electronic/eRx-capable) and M (mail-order) flags per pharmacy, lookup by name/city, address/suite/tel/fax, New/Update/Delete
- **PFO today:** pharmacies.html exists
- **Enh:** add eRx-capable + mail-order flags and city lookup to pharmacy records (pairs w/ mock eRx seam)

### ECW-RX-4 — RX EDIT sig builder

- **eCW:** RX EDIT sig builder (extends Rx-workflows note 34, mock-seam): per-drug columns w/ pick-lists for TAKE / ROUTE / FREQUENCY / DURATION / DISPENSE / REFILL COUNTS + TAPER schedule button, Additional Instructions + PRN + D.A.W. (dispense-as-written), DIAGNOSIS ASSOCIATION dropdown, pharmacy pick + SPLIT (part local/part mail-order), status Start + start/stop dates, prescriber SOURCE, ADD TO FAVORITES; dual notes = NOTES TO PHARMACIST (transmitted, no DAW/coupon info) vs internal NOTES (never sent, still renders in the progress note); combined-sig 1000-char guard; order sends per-type via Print/Fax/ePrescribe (Rx) and Print/Fax Labs/DI/Procedure w/ ORDER DETAILS + locked-order guard; order defaults popup sets BILL TO PHYSICIAN per labs/DI + CC RESULTS TO provider
- **PFO today:** mock eRx has none of the sig structure
- **Gap (mock-seam):** structured sig contract + dual-notes + split-fill

### ECW-RX-5 — COMPOUND RX + MED RECONCILIATION

- **eCW:** COMPOUND RX + MED RECONCILIATION (mock-seam): CompoundRx type w/ multi-ingredient formulas (static ingredient quantities — dispense qty LOCKED, "create a new compound to change"), compound favorite w/ full sig snapshot, DOSAGE CALCULATOR button, show-obsolete-drugs filter; MEDICATION RECONCILIATION screen = Current Medication vs PAST RX HISTORY vs EXTERNAL RX HISTORY vs UNRECONCILED PAST MEDS tabs, per-med status buttons T/N/U/D (Taking / Not-taking / Unknown / Discontinued) + stop date + notes + prescriber, MARK-ALL-AS + APPLY STATUS FROM PRIOR VISIT, compound hover shows full ingredient list; Medication Summary panel GROUPS BY medication/status
- **PFO today:** flat med list
- **Gap (mock-seam):** reconciliation statuses + external-history merge + compounds

### ECW-RX-6 — FORMULARY + PRICE transparency at prescribing

- **eCW:** FORMULARY + PRICE transparency at prescribing (mock-seam): the Add-New-Rx dosage grid shows per-strength FORMULARY SMILEYS (red=not covered, orange/yellow=covered on formulary, GREEN=preferred; ?=unknown — legend tooltip), AWP $ column per strength, drug-level $/DAY, and a GENERIC EQUIVALENT suggestion w/ its $/day; allergy-block overrides REQUIRE a CODED OVERRIDE REASON, and interaction rows support per-row SEVERITY ADJUST (major/moderate/minor w/ reset + Logs) + notes/timestamp/action
- **PFO today:** no formulary/pricing signal
- **Gap (mock-seam):** coverage + cost surfaces in the ordering grid (medication-adherence lever)

### ECW-RX-7 — MEDICATION SUMMARY actions

- **eCW:** MEDICATION SUMMARY actions (enriches manage-orders notes): per-visit medication bands pivot by DATE / MEDICATION / PROVIDER / ASSESSMENT + TIMELINE Gantt view (per-med bars, zoom 1m-All, status glyphs, exclude-by-T/NT/D/U); band-level PERFORM ACTIONS = CONTINUE ALL / REFILL ALL / Refill-All-30-days / 90-days, per-med chips C(ontinue)/R(efill)/30/90/S(top); user settings map the 30/90 chips to default refill counts + SHOW FORMULARY STATUS toggle; weight-banded biologics list as per-kg entries (Zolgensma 3.6-4.0kg...); meds w/o valid NDC warn at save ("pharmacy may not dispense... will drop to fax — choose an equivalent")
- **PFO today:** no refill workflow
- **Gap (mock-seam):** one-click continue/refill actions + med timeline

### ECW-RX-8 — top-bar E

- **eCW:** top-bar E (Rx events) jellybean expands to a per-status submenu with live counts — Refill Rx, Change Rx, Cancel Rx, Error/Failed Rx, Fill Notification — each row jumps to that Rx work queue
- **PFO today:** no Rx-transaction event counters
- **Gap:** Rx event jellybean w/ per-status counts (refill requests, change requests, cancel acks, transmission errors, fill notifications) as mock-seam over the eRx transport

### ECW-RX-9 — SEND RX transmission window

- **eCW:** SEND RX transmission window (mock-seam, extends note 34): tabs Patient Orders / For Patients; per-Rx row = MODE picker (eRx/Print/Fax), STATUS (Attention Required), controlled-substance C column, full sig line, send-time D.A.W. checkbox, per-Rx pharmacy pick, Notes+Identifiers (SP, DEA#, FILL MESSAGE TYPE); sections split NEW RX vs EXISTING-AND-REFILL each w/ SUPERVISING PROVIDER, Send To default pharmacy + set-as-primary, PROVIDER DEA# picker + SEND NADEAN, CERTIFICATE TO PRESCRIBE No., STATE CONTROLLED RX No., REQUESTED FILL MESSAGE TYPES, ASSIGN FUTURE REQUESTS FROM PHARMACY TO + Apply-to-Rx(0/4), 210-char Notes to Pharmacist, interaction-severity review banner, Send (0 out of 6) counter, patient Height/Weight display for peds dosing; SEND TO picker spans PHARMACIES / Facilities / Providers / Attorneys / Employers / Case Managers / Labs-DI, w/ LOCAL PHARMACY DATABASE (~70k rows: NCPDPID, E/C/M capability cols, service levels NewRx/RefillRx..., addr/phone/fax) + CLOUD PHARMACY DATABASE (Surescripts source, filters E-Prescribing/Fax Only/Mail Order, BULK IMPORT + Import-to-local + LINK/UNLINK) and a controlled-substance config pointer (state-specific controlled drugs menu)
- **PFO today:** mock eRx single send
- **Gap (mock-seam):** transmission-mode + credential fields + dual pharmacy directory in the mock contract

