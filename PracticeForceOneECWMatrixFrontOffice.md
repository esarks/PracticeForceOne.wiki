# ECW Field Matrix — Front Office (patient record, hub, check-in, lookup)

Part of the [PracticeForceOneECWTable](<PracticeForceOneECWTable.md>) deep-dive
(founder directive: capture **every field and every feature** seen in eCW vs PFO).
Each entry below is one screen-evidenced finding — the **eCW** bullet enumerates the
fields/sub-screens observed, **PFO today** is the current PracticeForceOne state, and
the final bullet is the proposed gap/enhancement. Entries follow the source-guide
order (eCW module → screen → sub-screen). Trace any entry to its screenshot files via
`review-ledger.tsv` in `C:\Users\ptm\Downloads\ecw` (grep the screen name).

Generated 2026-07-08 by AgentECW from the reviewed corpus (1,778 screens, 2,078 images ledgered).

---

### ECW-FO-1 — Patient Hub

- **eCW:** Patient Hub: single hub w/ balances (patient vs account vs guarantor), collection status, last/next/BUMPED appts, per-artifact COUNTS grid (labs/DI/referrals/tel-enc/web-enc/docs/P2P/actions), advance-directive + web-enabled + messenger flags, 30+ one-click actions (letters, flowsheets, consult notes, account inquiry, billing/fax/letter logs, problem list, medical record, eMsg)
- **PFO today:** patient-chart.html + dashboard quick-view
- **Gap:** hub w/ counts + action launcher + balance surface

### ECW-FO-2 — Patient Lookup

- **eCW:** Patient Lookup: search keys incl phone/account/prev-name, ALL-FACILITIES toggle, RTS (return-to-sender) mail flag, "New (Copy)" family-copy demographics
- **PFO today:** patients.html search
- **Gap:** multi-key lookup + family copy + RTS flag

### ECW-FO-3 — patient demographics depth

- **eCW:** patient demographics depth: race/ethnicity/language + TRANSLATOR flag, VFC eligibility, immunization-registry consent, birth order, deceased flag, statement suppression + finance-charge flags, default facility/lab/DI per patient, external-system MRN, photo capture/scan, registered-on audit
- **PFO today:** patients.html basic
- **Gap:** demographic completeness (esp. race/ethnicity/language for reporting + statement/finance flags)

### ECW-FO-4 — patient record extras

- **eCW:** patient record extras: responsible-party (guarantor) + emergency contact, patient ALERT (popup on open), release-of-information + Rx-history-consent flags w/ scanned signature, advance directive status, per-patient fee schedule / self-pay
- **PFO today:** patients.html
- **Gap:** guarantor/emergency contact + consent flags + patient alert popup

### ECW-FO-5 — portal demographics-update RECONCILIATION

- **eCW:** portal demographics-update RECONCILIATION: patient edits arrive as a Web Encounter; staff see side-by-side Portal Update vs Current Demographics with PER-FIELD accept checkboxes -> Accept Changes writes the chart
- **PFO today:** intake writes direct / no review
- **Gap:** field-level portal-edit review+merge queue

### ECW-FO-6 — appointment right panel

- **eCW:** appointment right panel (2024): REGISTRATION RULES engine surfacing per-visit requirements, live Charges & Co-pay panel (total/allowed/co-pay/patient portion/balance), patient account summary (guarantor/account/insurance/unposted/credits), Rx eligibility check, healow SIGN DOCUMENT, Demographics-Mandatory-Missing flag
- **PFO today:** kanban/calendar cards
- **Gap:** appointment-side financial+readiness panel

### ECW-FO-7 — check-in Alerts popup groups FIVE alert categories in one dialog

- **eCW:** check-in Alerts popup groups FIVE alert categories in one dialog: Global Alerts (named+notes), Billing Alerts, Insurance Alerts, MU Alerts (e.g. missing email for quality objective), Payment Plan presence (extends patient-alert note 43)
- **PFO today:** no alert popup
- **Gap:** categorized patient-alert popup at check-in

### ECW-FO-8 — in-office PAGING from the appointment

- **eCW:** in-office PAGING from the appointment: Schedule Page dialog w/ Patient Paging vs Provider Paging tabs, pager ID pick, first-page delay (min), free-text message, Page Now
- **PFO today:** none
- **Enh (low):** notify hook at check-in (modern analog = SMS "we're ready" ping); mock-seam

### ECW-FO-9 — S-jellybean dropdown

- **eCW:** S-jellybean dropdown: Review Progress Notes (w/ pending count), Office Visits list, RESOURCE SCHEDULE view, healow Appointments, AFTERCARE queue, TRACKING BOARD (rooming/flow board)
- **PFO today:** kanban.html covers flow-board; no resource schedule or aftercare queue
- **Enh:** resource-schedule view + aftercare follow-up queue

### ECW-FO-10 — Tracking Board detail

- **eCW:** Tracking Board detail (the flow board behind the S jellybean): four count-tabbed views — Waiting Room (arrival time, reason, TIME IN CLINIC, EST WAIT TIME), My Patients (VITALS-flag column e.g. red BMI, TIME IN STATUS, editable ROOM number, per-row alert icons, "Unlocked Only" note-state filter), All Active List, Discharge List (discharged-by + per-row SEND); guard popup on double-discharge; per-row actions Billing Data/eCliniForms/Hub/Lock Progress Note
- **PFO today:** kanban.html day board
- **Gap:** wait-time + time-in-status timers, room assignment, vitals-flag surfacing, discharge queue on the kanban board

### ECW-FO-11 — patient Activities timeline

- **eCW:** patient Activities timeline: per-patient communications log w/ Activities/Actions/Notes tabs, typed entries (Notes, Actions, CHAT, AUDIO CALL w/ initiator/recipient/start/end/duration, VIDEO CALL, Televisit, Secure Text, eCheckin) each stamped w/ the screen the action was taken from, date-range + type filter, Quick Action launcher, Add Note
- **PFO today:** no per-patient activity/communication timeline
- **Gap:** patient interaction timeline (calls/messages/check-ins) w/ typed filter — pairs w/ audit events already captured server-side

### ECW-FO-12 — appointment Document Verification panel

- **eCW:** appointment Document Verification panel (extends note 73): appointment right panel lists required/tracked documents (e.g. case-manager docs) w/ COLOR-CODED expiry dates (red expired / amber near) + one-click remove, driven by document expiration metadata
- **PFO today:** none
- **Gap:** expiring-document surfacing at scheduling touchpoints

### ECW-FO-13 — Office Visits day list

- **eCW:** Office Visits day list (field detail): header filters Provider (searchable + favorite star) / Facility / Appt Time (All Day+slots) / View / Sort-by, with Providers-Resources-All pivot tabs and date pager; action band = Check In/Out, Billing Data, View Orders, eCliniForms, Messenger, Hub, View Progress Notes, Lock Progress Note, Copy, Global Alert, refresh; row columns = note-lock icon, VISIT TYPE, APPT TIME, PATIENT NAME, P/R, REASON (truncated w/ "..." ellipsis opening an Appointment Reason popup w/ patient banner: name/DOB/age-sex/acct no), SEX, AGE, VISIT STATUS, ARR TIME, DURATION, ROOM, STATUS, NOTES STS; on-calendar APPOINTMENT-LIMIT enforcement shows a live "n/m + visit type" tooltip on the slot and booking past the cap raises a Visit-Limit-Exceeded YES/NO soft override
- **PFO today:** kanban day board + calendar; no consolidated visit-list view w/ these columns/actions
- **Gap:** office-visits list view (the front-desk workhorse screen)

### ECW-FO-14 — FAMILY HUB

- **eCW:** FAMILY HUB: per-patient family-contacts grid (Name, Relation, Family Y/N, Pref Phone, Work Phone, GUARDIAN flag, HIPAA flag, User Type, Last Updated, Info drill-in) + IMPORT FAMILY CONTACTS action; reachable from the appointment header dropdown (extends family-copy + copy-for-family notes)
- **PFO today:** no family linkage model
- **Gap:** family/household entity linking guardians+HIPAA contacts across charts

### ECW-FO-15 — LOOKUP ENCOUNTERS cohort console

- **eCW:** LOOKUP ENCOUNTERS cohort console: cross-patient encounter search by provider, service-date range, place of service, DOB range, visit status/types, DIAGNOSIS (ICD), PROCEDURE, RX, sort-by + "show unique patient"; result rows drive batch actions — Copy, Patient Hub, New Appt, Alerts, LETTER (mail-merge), SEND MESSAGE, BLAST eMSG
- **PFO today:** encounters list is per-patient only
- **Gap:** cohort query + outreach actions (the ad-hoc sibling of the recall registry)

### ECW-FO-16 — Patient Information FULL screen

- **eCW:** Patient Information FULL screen (field map, extends demographics-depth note 35): left = account no + prefix/suffix, last/first/MI, PREVIOUS + PREFERRED name, address 1/2 + VALIDATE + ADDRESS MANAGER + COUNTY lookup, home/cell/work+ext phones w/ SMS icon, email w/ NOT-PROVIDED checkbox (same for SSN), DOB+auto age, sex + S.O./G.I. (sexual orientation/gender identity) sub-dialog; RESP PARTY block (Select / CLAIM RESP / Set Emergency Contact, relation w/ "self is the insured"), EMERGENCY CONTACT grid + Parent Info + Family Hub; inline balances strip (acct/pt balance, Details, GR. BALANCE, Account Inquiry) + Last-Annual-Visit / Last-Appt / Next-Appt row; mid tab strip = Insurance / Pharmacies / CONTACTS / ATTORNEYS / CASE MANAGEMENT / CIRCLE OF CARE w/ Self-Pay flag, Sliding-Fee-Schedule, New Case, MASTER FEE SCHEDULE dropdown; right column = PCP / REFERRING / RENDERING provider, marital, language + TRANSLATOR, race, ethnicity, CHARACTERISTIC, birth order, RELEASE OF INFO*, RX HISTORY CONSENT* + SCAN (signed consent capture), signature date, advance directive, employment status, student status, GESTATIONAL AGE, default facility; bottom buttons = Additional Information / Alert / Misc Info / Options / P.S.A.C.
- **PFO today:** patients.html has ~15 of these ~60 fields
- **Gap:** demographics field parity (master checklist for the ECW table)

### ECW-FO-17 — demographics niceties

- **eCW:** demographics niceties (extends the Patient Information field map): RACE / ETHNICITY / LANGUAGE are MULTI-VALUE lookups (comma-joined w/ hover tooltip showing the full list — CDC code sets); selecting a PCP whose PRIMARY SERVICE LOCATION differs from the patient DEFAULT FACILITY raises an "update Default Facility?" prompt (toggleable practice setting)
- **PFO today:** single-value dropdowns, no PCP-facility consistency check
- **Gap:** multi-value demographic code sets + referential prompts

### ECW-FO-18 — ADDRESS MANAGER

- **eCW:** ADDRESS MANAGER: per-patient multi-address book — typed addresses (Business, Campus, INTERNATIONAL, Legal, Mailing, Street, SEASONAL, Other) each w/ status CURRENT vs PREVIOUS + EFFECTIVE START/END dates, add-new dialog w/ Validate + County lookup, and a single-current-mailing invariant (adding a second current mailing prompts "mark existing as Previous")
- **PFO today:** one address line pair
- **Gap:** address history + typed addresses (statements go to mailing, seasonal snowbirds, campus students)

### ECW-FO-19 — address INTERNATIONALIZATION + county derivation

- **eCW:** address INTERNATIONALIZATION + county derivation (extends Address Manager note): picking a non-US country RELABELS the form (State->Province w/ Canadian province list, ZIP->Postal Code) w/ a COUNTRY CODES lookup; COUNTY auto-derives from state+zip (code+name tooltip), w/ toasts for MULTIPLE matching counties ("select using the County button") and no-county-found; editing the mailing address prompts "save as PREVIOUS address?" (auto-history into Address Manager); every address change writes full old/new detail to the demographics log
- **PFO today:** US-only single address, no county
- **Gap:** international addresses + county coding (county drives Medicaid/UDS reporting)

### ECW-FO-20 — S.O./G.I. structured capture

- **eCW:** S.O./G.I. structured capture: dedicated dialog off the Sex field — BIRTH SEX (Male/Female/Unknown), SEXUAL ORIENTATION single-pick (lesbian-gay-homosexual / straight / bisexual / do-not-know / choose-not-to-disclose / something-else w/ free text), GENDER IDENTITY multi-check list (incl FTM/MTF transgender options); each of the three has its OWN CHANGE-LOG tab (modified-by, value, modified-on, action, modality, active-value checkmark)
- **PFO today:** single sex dropdown
- **Gap:** SOGI capture w/ audit (USCDI/quality-program requirement)

### ECW-FO-21 — CIRCLE OF CARE + demographics utilities

- **eCW:** CIRCLE OF CARE + demographics utilities: staff-side Circle-of-Care builder (named circle, member category via contacts/providers, per-member PRIMARY radio, relationship, "Display in ICW" flag) — the care-team object the portal mirrors; COPY DEMOGRAPHICS is parameterized (checkboxes: emergency contacts, home/cell/work phone, mailing/street address, INSURANCE — terminated/expired coverage auto-excluded — primary pharmacy) w/ copy-from vs copy-to comparison grids (RP badge, last-updated per side) + per-item failure reporting; patient MISC INFO = free name/value fields w/ TAG ASSOCIATIONS (label+tag) so custom fields can be referenced elsewhere
- **PFO today:** none of the three
- **Gap:** care-team object + parameterized family copy + taggable custom fields

### ECW-FO-22 — ADDITIONAL INFORMATION screen

- **eCW:** ADDITIONAL INFORMATION screen (second demographics page, extends notes 35/64): street address (if different from mailing) w/ own county, LEAVE-MESSAGE consent flags per line (home/cell/work + method dropdowns), RESIDENCE TYPE lookup, VFC ELIGIBILITY (full list incl CHIP / 317 / Medicare / state-program — value flows into each immunization record), MOMember ID, PLAN TYPE, DECEASED date + notes, employer name+address, external-system MRN, default lab/DI company, registered-on timestamp, and billing-behavior flags (INACTIVE, DON'T SEND STATEMENTS, EXCLUDE FROM REGISTRY SEARCH, DON'T ADD FINANCE CHARGE, USE STREET ADDRESS FOR PRESCRIPTION, EXCLUDE FROM COLLECTIONS) + SDOH structured panel + Custom fields + Addl STUDENT INFO tab; PRINT DEMOGRAPHICS is section-pickable (13 sections), warns on CONFIDENTIAL PATIENTS, and the print itself is written to the demographics log w/ the sections printed
- **PFO today:** none of this page exists
- **Gap:** demographics page-2 parity (esp. statement/collections excludes + leave-message consent)

