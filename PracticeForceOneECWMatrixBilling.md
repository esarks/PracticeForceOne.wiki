# ECW Field Matrix — Billing / RCM (claims, posting, eligibility, cases, guarantors)

Part of the [PracticeForceOneECWTable](<PracticeForceOneECWTable.md>) deep-dive
(founder directive: capture **every field and every feature** seen in eCW vs PFO).
Each entry below is one screen-evidenced finding — the **eCW** bullet enumerates the
fields/sub-screens observed, **PFO today** is the current PracticeForceOne state, and
the final bullet is the proposed gap/enhancement. Entries follow the source-guide
order (eCW module → screen → sub-screen). Trace any entry to its screenshot files via
`review-ledger.tsv` in `C:\Users\ptm\Downloads\ecw` (grep the screen name).

Generated 2026-07-08 by AgentECW from the reviewed corpus (1,778 screens, 2,078 images ledgered).

---

### ECW-BI-1 — Payments workspace

- **eCW:** Payments workspace: filter bar (payment-from/check#/payment-id/facility/patient/insurance/status/date-range), payment BATCHES, "Fast Pt Payment (F5)" quick entry, page total + posted vs unposted amounts
- **PFO today:** payments.html exists (ERA auto-post)
- **Gap:** batch-based manual posting UX + posted/unposted reconciliation totals + fast patient-payment entry

### ECW-BI-2 — Claim window

- **eCW:** Claim window: 3-provider hierarchy (Billing/Rendering/Supervising), claim-status lifecycle dropdown (Ready to Submit Electronic/Paper/etc), tabs = ICD&CPT \| Insurances&Payments (multi-payer Bill-To w/ subscriber+rel) \| Additional Info, bottom tabs Summary\|Errors\|Claim Logs\|Suppressed Errors, patient-portion vs total (charges/payments/balance), Print HCFA (02-12), per-line adjustments, jump to Prog Notes
- **PFO today:** claims.html + claim-review.html
- **Gap:** multi-payer bill-to on one claim, supervising/rendering split, claim error+log tabs in-window, HCFA print, patient-portion rollup

### ECW-BI-3 — Payment Advisory

- **eCW:** Payment Advisory (manual EOB posting): check amount vs posted amount vs remaining balance live recon; add claims to check; per-claim grid billed/allowed/deduct/coins/copay/paid/adjustment/withhold; keyboard flow Go(F3) Post CPT(F4) Save(F5) View ERA(F6); batch Lock
- **PFO today:** remittance.html (ERA auto-post)
- **Gap:** manual check/EOB posting workspace w/ live check-balance reconciliation + CPT-level posting

### ECW-BI-4 — CPT-level Payment Posting

- **eCW:** CPT-level Payment Posting: per-CPT line posting (billed/allowed/deduct/coins/copay/paid/adj/balance + action code) validated against FEE SCHEDULE; bill-to cascade routing per line (Bill Primary/Secondary/Tertiary/Patient w/ F-keys) driving next-responsible-party; claim-status auto-update; financial adjustments w/ reason codes; Auto Post(F2)/Save&Next(F3); live current-vs-new balance
- **PFO today:** remittance auto-post only
- **Gap:** line-level manual posting + fee-schedule variance + responsibility cascade

### ECW-BI-5 — payment posting modes

- **eCW:** payment posting modes: Patient-based \| Insurance-based \| Guarantor-based tabs; guarantor concept exists
- **PFO today:** no guarantor model visible
- **Gap:** guarantor (responsible party) entity + posting by guarantor

### ECW-BI-6 — payment batch controls

- **eCW:** payment batch controls: batches w/ Lock Payment(s) (posting lock for audit), payment types (check/etc), EOB date tracking, notes w/ TimeStamp
- **PFO today:** —
- **Gap:** payment batch lifecycle + lock

### ECW-BI-7 — in-note Billing screen

- **eCW:** in-note Billing screen: E&M CODER assist + Medicare Edits (CCI) check at point of care; CPT grid w/ per-line ICD1-4 pointer mapping; FOLLOW-UP quick-interval buttons writing to scheduling; Disposition & Communication; confidential note
- **PFO today:** practice-ehr-charge-review after the fact
- **Gap:** E&M coding assist + claim edits in encounter + follow-up capture→scheduling link

### ECW-BI-8 — per-patient paper-statement OPT-OUT from demographics Options menu

- **eCW:** per-patient paper-statement OPT-OUT from demographics Options menu (pairs w/ portal e-statements)
- **PFO today:** statements.html batch only
- **Enh:** statement delivery preference per patient

### ECW-BI-9 — paper-claim printing

- **eCW:** paper-claim printing: HCFA-1500 (CMS-1500) and state paper form printing built into workstation settings
- **PFO today:** EDI 837 electronic only, no paper CMS-1500 render
- **Enh:** printable CMS-1500 PDF from claim (payers w/o EDI + patient/legal requests); low priority

### ECW-BI-10 — result-based billing + charge automation defaults

- **eCW:** result-based billing + charge automation defaults: Labs tab enables auto-charge when a result posts (CPT+dx associated to result), lab-result CC-list copies to internal providers; Styles tab enforces controlled-Rx fax bans per CSA schedule I-V
- **PFO today:** charges are manual/encounter-driven
- **Enh:** result-triggered charge hook (pairs w/ immunization billable auto-charge note) + controlled-substance transmission policy config

### ECW-BI-11 — payer-specific provider billing overrides

- **eCW:** payer-specific provider billing overrides: Provider Billing Data for Insurance dialog (per-provider per-payer legacy IDs: HCFA box 24J, 33 PIN#, 33 GRP#, EMC Provider Id BA0-2, Commercial # BA0-15, Provider Number CA0-28, tax-ID/site-ID/billing-address override, copy-to-all-providers) + "by Payer ID/Facility/Service Dates" variant (numbers scoped to payer+facility with effective service-date ranges, override individual/group IDs at claim creation) + Group NPI Rule screen (rule maps a group NPI to provider/facility/insurance sets w/ effective dates)
- **PFO today:** payers.html + providers.html have no per-payer provider-number overrides or group-NPI rules; 837 uses flat provider identifiers
- **Gap:** payer/facility-scoped provider billing-ID override model feeding claim generation

### ECW-BI-12 — Guarantor Information dialog

- **eCW:** Guarantor Information dialog (field detail for the guarantor entity in note 42): Type (person/company), Last/Company Name, guarantor Account No., DOB, SSN, phone, e-mail, gender; Address tab = mailing vs street address w/ address VALIDATE; Employment tab = linked employer + work phone/ext + OK-to-leave-message-at-work consent; Other tab; guarantor lookup searches by Name/SSN/DOB/Account No/Phone w/ View Account
- **PFO today:** no guarantor entity
- **Gap:** full guarantor model w/ these fields + guarantor account view

### ECW-BI-13 — Guarantor Account Balances view

- **eCW:** Guarantor Account Balances view (extends guarantor model note): balance triple (Total Account / Guarantor-Patient / Unposted Payments), side-by-side Insurance vs Guarantor AGING buckets (0-30/31-60/61-90/90+), "Responsible For" patient grid w/ per-patient acct/pt balances + View Pt Account, last-payment id/date/amount, Statements launch from guarantor
- **PFO today:** no guarantor A/R
- **Gap:** guarantor-level A/R + statement generation

### ECW-BI-14 — televisit claim detail

- **eCW:** televisit claim detail (extends televisit billing): claim auto-carries POS 02 (telehealth place of service) alongside the GT modifier; claim window itself shows billing/rendering/supervisor providers, copay + pt-uncovered amt, fee-schedule selector, ready-to-submit F6 / HCFA F7 / electronic F8 hotkeys
- **PFO today:** claims.html flat claim fields
- **Gap:** POS auto-derivation from visit type

### ECW-BI-15 — Visit Type Charge Configuration

- **eCW:** Visit Type Charge Configuration: per-visit-type patient-billing rules — Bill To Patient flag (claim generates as SELF PAY w/ no insurance), flat CHARGE amount, PAY LATER option, per-row edit/delete w/ last-updated-by audit stamp; guarded by practice-default "Enable configure provider charge for visit types"; changes apply to newly created appointments only
- **PFO today:** no per-visit-type self-pay pricing
- **Gap:** visit-type price list (televisit/concierge/no-show flat fees) feeding claim generation

### ECW-BI-16 — per-appointment CLAIM PROVIDER override popup

- **eCW:** per-appointment CLAIM PROVIDER override popup: Supervisor / Pay-To / Rendering provider each independently overridable for the visit (w/ copy icon + Clear Settings) — feeds claim loops directly (billing/rendering/supervising)
- **PFO today:** claim provider = appointment provider, no per-visit override
- **Gap:** supervisor+pay-to+rendering triple on the visit (incident-to and supervised-NP billing depends on it)

### ECW-BI-17 — CASES module

- **eCW:** CASES module (beyond the case-manager reference entity): Open Cases binds an appointment/claim to a named CASE — Case Details window (Status Open/Closed, Patient, Case Provider, CASE TYPE, Case Label) + admin-managed CASE TYPES lookup (code+name grid w/ add/edit/delete; samples: WPI workplace injury, MVA motor-vehicle accident, CHM chemical exposure); case dropdown on every booking
- **PFO today:** none
- **Gap:** billing cases (workers-comp/MVA/liability episodes grouping visits + claims under one case w/ its own responsible party)

### ECW-BI-18 — structured BILLING NOTES

- **eCW:** structured BILLING NOTES: "S" button beside Billing Notes opens a Name/Value/Notes template grid (Default For All, Clear All, Custom rows) so billing notes are structured key-values, not free text
- **PFO today:** free-text notes only
- **Enh:** structured billing-note templates

### ECW-BI-19 — Patient Charge Details window

- **eCW:** Patient Charge Details window (enriches the appointment financial-panel note): Charges & Co-Pay detail = encounter date w/ CLAIM jump, total charges, ALLOWED FEE, co-pay, patient portion, patient total + MULTIPLE CO-PAY split rows (PC / SC / Other each w/ amount); OVERRIDE APPOINTMENT FEE SCHEDULE dropdown (per-visit fee-schedule swap; blank = default) + FollowUp Visit; Patient Account Summary (account balance + Details, patient balance + GUARANTOR BALANCE, unposted payments) and a CO-PAY collect button; deleting a search-built series warns "N appointment(s) associated — delete each separately"
- **PFO today:** co-pay single field, no fee-schedule override or PC/SC split
- **Gap:** visit-level charge/copay detail + per-visit fee-schedule override

### ECW-BI-20 — REMAINING DEDUCTIBLES on the appointment financial panel

- **eCW:** REMAINING DEDUCTIBLES on the appointment financial panel: Charges & Co-pay Details shows MAX REMAINING DEDUCTIBLE(S) w/ drill-in popup listing remaining deductible AMOUNT PER X12 SERVICE CATEGORY (e.g. Gynecological 650.00, Family Planning 840.00) w/ as-of date and Family/Individual scope — parsed from the 270/271 response; copay edits raise a "Pt Portion/Copay has been changed!" banner; FAMILY BOOKING enforces the "Allow appointment overbooking" security attribute (block dialog names the attribute + lists conflicting times) and warns on close-with-unbooked-members
- **PFO today:** 271 responses stored but deductible-by-category not surfaced at booking
- **Gap:** deductible surfacing at point of scheduling (collections win; extends the 270/271 copay auto-update note)

### ECW-BI-21 — 271 BENEFIT BROWSER on Patient Charge Details

- **eCW:** 271 BENEFIT BROWSER on Patient Charge Details: right pane tabs CO-PAYMENTS / DEDUCTIBLE / CO-INSURANCE over the parsed eligibility response — rows = benefit, service description, in-network Y/N, coverage type, benefit amount, time period ("Remaining"), plus detail rows (plan date range, "DEDUCTIBLE APPLIES ONLY TO CERTAIN INPATIENT ADMISSIONS", "REFERRAL IS REQUIRED — must be to a specific contracting physician/group") w/ filters (mapped category, network type, coverage type, keyword) and VIEW FULL RESPONSE
- **PFO today:** raw 271 only
- **Gap:** structured benefit browser over stored 271s

### ECW-BI-22 — SLIDING FEE SCHEDULE module

- **eCW:** SLIDING FEE SCHEDULE module (FQHC/safety-net): security-keyed ("Allow access to Sliding Fee Schedule in Patient Demographics" / "...to expire...") income-details form — guarantor + spouse employment (hourly rate x hours/week x52, or bi-weekly x26 auto-totals), OTHER INCOMES checklist (alimony, child support, social security, ADC, disability, pension, retirement, welfare, 2nd job, other w/ monthly amounts), gross income + FAMILY SIZE -> CALCULATE derives POVERTY LEVEL % and assigns a SLIDING SCALE TYPE (A-D) + fee schedule w/ MEDICAL/DENTAL/COPAY responsibility %s and a validity date range; proof-of-income doc checkboxes (income docs, unemployment, picture ID, address); HOUSEHOLD MEMBERS grid; Assign / EXPIRE / HISTORY lifecycle
- **PFO today:** none
- **Gap:** sliding-fee discount engine (mandatory for FQHC market; pairs w/ visit-type charge config + self-pay pricing)

### ECW-BI-23 — ELIGIBILITY ADMIN + Report Summary

- **eCW:** ELIGIBILITY ADMIN + Report Summary (enriches PFO eligibility-queue): admin console filters providers/facility/APPOINTMENT DATE RANGE/payer group/insurance/P-S-T level/eligibility status/TRANSMISSION status w/ batch SUBMIT + Print Report (columns incl appt provider, PCP, CLEARINGHOUSE PCP, svc date, policy, status, eligible, trans date); Eligibility Report Summary = structured left panel (payer name+TIN+phone+URL, eligibility provider NPI, insured/subscriber block w/ member id/group/plan dates, DEPENDENT block w/ relationship, REJECT REASON + FOLLOW-UP ACTION codes, other-payer-present warning, TRACE info w/ payer trace #) + right benefit grid GROUPED BY CATEGORY (Cancer, Diagnostic & Lab, Emergency/Urgent, Hospital In/Outpatient, Medical - General, Vision) w/ Co-Payments/Deductible/Co-Insurance/COVERAGE INFO tabs; INFO button opens the full demographics quick-editor in place
- **PFO today:** eligibility queue exists but no batch submit, no structured report summary, no dependent/trace/reject-code surfacing
- **Gap:** batch eligibility runs + structured 271 report

### ECW-BI-24 — MANUAL eligibility VERIFICATION

- **eCW:** MANUAL eligibility VERIFICATION (fallback when the payer has no electronic 270 route): Eligibility Check Status Report shows the failed transaction w/ remediation text and offers RESUBMIT / ReSubmitAll / Print / raw 270-DATA-FORMAT view / VERIFY MANUALLY; the manual form is per-insurance-tab (Primary/Secondary/Tertiary) — Eligibility Status radio (Eligible/Ineligible), required ELIGIBILITY NOTES (e.g. phone-verified), SEARCH FOR PCP + "PCP BELONGS TO THE PRACTICE" Y/N against a PCP MATCH REQUIRED payer flag (drives the eligible-but-PCP-mismatched scheduler icon)
- **PFO today:** no manual-verification path or PCP-match model
- **Gap:** manual verify + PCP-match tracking (Medicaid MCO workflows)

### ECW-BI-25 — ELIGIBILITY DEMOGRAPHICS COMPARISON

- **eCW:** ELIGIBILITY DEMOGRAPHICS COMPARISON: after a 271, a side-by-side reconcile dialog shows Eligibility Data (as-of date) vs EHR Data per field (name, subscriber no, address, city/state/zip, DOB, gender) w/ per-field ACCEPT arrows to copy the payer value into the chart + "verify with the patient before changing" warning
- **PFO today:** none
- **Gap:** payer-vs-chart demographics reconcile (kills claim rejections from name/DOB mismatches)

### ECW-BI-26 — Patient-Insurance Detail

- **eCW:** Patient-Insurance Detail (field map per coverage row): payer lookup shows payor-id + MEDIGAP id; level checkboxes PRIMARY/SECONDARY/TERTIARY + TERMINATED; SOURCE OF PAYMENT code, INSURANCE CLASS FOR REPORTS, COVERAGE DATES from/to, Insurance Billing Info; SUBSCRIBER tab = sub no, insured name (self/other), group no + group name, MEDICAID ID NO, co-pay as $ OR %, relationship code, SUPPLEMENTAL INSURANCE INDICATOR, PATIENT + INSURED ALTERNATE NAMES (claim-name overrides), insurance-card image slots A/B; plus Additional Information / BENEFITS / Notes tabs and per-patient "Defaults Bill To Physician Account" (lab company / DI company billing routing: self-pay/never/etc)
- **PFO today:** payer + member id only
- **Gap:** coverage field parity (COB, Medigap, alternate claim names)

### ECW-BI-27 — Case Details FULL FIELDS

- **eCW:** Case Details FULL FIELDS (extends the cases-module note): case id, external case no, guarantor + ATTORNEY links, ICD-codes-from-associated-progress-notes grid, View Case Visits + Case Additional Info + Scan + Logs; case INSURANCE block (case manager, phone/fax, PRE-AUTH NUMBER, bill-to-patient flag, case-scoped insurance grid); CLAIM DATA block (DATE OF INJURY, accident AUTO/NON-AUTO/NO + accident STATE + time, referral, CAUSE OF ACCIDENT, EMPLOYMENT-RELATED Y/N); COURT block (court name, location, case name/no, court date); HCFA BOX 16 unable-to-work date range + BOX 18 hospitalization dates
- **PFO today:** none
- **Gap:** injury-case claim data (these fields feed CMS-1500 boxes 10/14/16/18 directly)

### ECW-BI-28 — case WORKERS-COMP extras

- **eCW:** case WORKERS-COMP extras (completes Case Details): CASE VISITS grid (every encounter billed under the case: date, visit, reason, dx); CASE ADDITIONAL INFO = injury-location address + "where injury occurred" + "describe injury/illness" and the DISABILITY DATE LADDER (date disability began, employer notified, expected disability end, MODIFIED DUTY begin/end, RETURN TO FULL DUTY) + per-case STRUCTURED DATA custom fields (name, type, multi-select, trigger, mandatory, default); case edits have their own field-level CASE MANAGER LOGS; patient pharmacies come from a LOCAL PHARMACY DATABASE lookup (NCPDPID, e-prescribe/controlled/mail-order flags, NewRx/RefillRx service levels) w/ an at-least-one-pharmacy mandatory rule option
- **PFO today:** none
- **Gap:** WC disability tracking + case visit rollup

### ECW-BI-29 — dx-driven CPT automation

- **eCW:** dx-driven CPT automation (enriches Billing-window note): adding an ICD prompts "ASSOCIATED CPT CODES — following CPTs are associated with this ICD, select automatically?" (per-code checkbox, e.g. V00.01XA -> LSM01 DSRIP lifestyle-modification), auto-inserting program/care-management charges; SELECT E&M picker = category tree (Behavioral Screening, BP Codes, COA, Diabetes Codes, DSRIP, Health Screening BP/BMI, House Call, Translation Services, E/M new-vs-est + health maintenance, Counseling, Smoking Cessation, Preventive, Consultations, MODIFIERS...) w/ SHOW FEE toggle + M1-M3 modifier columns
- **PFO today:** manual CPT entry
- **Gap:** ICD->CPT rule engine

### ECW-BI-30 — PQRS/MIPS QUALITY MEASURES capture at billing

- **eCW:** PQRS/MIPS QUALITY MEASURES capture at billing: popup lists applicable measures per visit (110 influenza imm, 128 BMI screening+follow-up, 130 current-med documentation, 182 functional outcome, 226 tobacco screening/cessation, 236 controlling high BP, 317 BP screening) w/ per-measure MEASURED checkbox feeding quality reporting
- **PFO today:** none
- **Gap:** quality-measure attestation at charge time

### ECW-BI-31 — CLAIM STATUS CODE workflow engine

- **eCW:** CLAIM STATUS CODE workflow engine (RCM): practice-defined CLAIM STATUS CODES beyond transport states — table of code / description / ASSIGNED-TO STAFF (setting a status routes the claim to that biller's queue) / exclude-from-statements / function, e.g. 46PA Paid Audit, 47CR Crossover, 55NT NTTC Patient, 58WR Write-Off Non-HMO, 64NE NEEDS APPEAL, 65FO FOLLOW UP, 66NE NEEDS EOB, 68PR PROVIDER QUERY, 69ME Medicare Deductible + system states (Code Correct Error, Ready-to-Submit, Submitted, CLEARINGHOUSE ACCEPTED/REJECTED, Insurance Accepted, Print HCFA, 277 Accepted/Rejected/Pending/Finalized, Paid in Full, Partial Payment, Patient Responsibility/Credit); NEW-code dialog = status name, assigned-to, SHORTCUT KEY, skip-auto-error-check, exclude-from-patient-statement; CLAIMS console filters incl COLLECTION CYCLE, statement-count >=, show-not-in-collection, exclude-collection patients, locked/unlocked/finance-charge/voided/statement-hold/zero-charge toggles
- **PFO today:** claim status = enum
- **Gap:** status-driven work routing (maps to PFO claims Kanban)

