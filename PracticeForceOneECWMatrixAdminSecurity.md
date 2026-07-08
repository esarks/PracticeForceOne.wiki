# ECW Field Matrix — Admin & Security (practice defaults, per-user settings, PSAC, audit)

Part of the [PracticeForceOneECWTable](<PracticeForceOneECWTable.md>) deep-dive
(founder directive: capture **every field and every feature** seen in eCW vs PFO).
Each entry below is one screen-evidenced finding — the **eCW** bullet enumerates the
fields/sub-screens observed, **PFO today** is the current PracticeForceOne state, and
the final bullet is the proposed gap/enhancement. Entries follow the source-guide
order (eCW module → screen → sub-screen). Trace any entry to its screenshot files via
`review-ledger.tsv` in `C:\Users\ptm\Downloads\ecw` (grep the screen name).

Generated 2026-07-08 by AgentECW from the reviewed corpus (1,778 screens, 2,078 images ledgered).

---

### ECW-AD-1 — config depth

- **eCW:** config depth: vitals dictionary (custom vitals, mandatory/display, carry-forward rules, auto-calc flags, growth-chart sources, CPT association), language/ISO + labs/DI/procedures MAPPING wizards
- **PFO today:** settings.html
- **Gap:** clinical-dictionary admin surfaces

### ECW-SEC-1 — PSAC

- **eCW:** PSAC: sensitive-chart access groups (hide patients from lookup for unauthorized users, BREAK-THE-GLASS override w/ audit, scope by facility/provider/visit-type, confidential-note marking) + Rx security delegation (which staff transmit under provider)
- **PFO today:** RBAC roles only
- **Gap:** patient-level confidentiality + break-the-glass + delegation

### ECW-AD-2 — reference entities

- **eCW:** reference entities: attorneys, employers, case managers, GUARANTORS, referring physicians, insurance groups, facility groups, zip codes, MERGE PATIENT utility, interface dashboard
- **PFO today:** payers/practices/providers
- **Gap:** guarantor + referring-physician + employer/attorney entities, patient merge tool

### ECW-AD-3 — immunization ops

- **eCW:** immunization ops: vaccine LOT NUMBER inventory, imm form setup/designer, series default setup, STATE REGISTRY export w/ status + history
- **PFO today:** —
- **Gap (mock-seam):** registry export surface

### ECW-AD-4 — Measure Configuration

- **eCW:** Measure Configuration: quality measures individually enable/disable with visible numerator/denominator clinical definitions per measure
- **PFO today:** rules.html generic
- **Enh:** measure library admin surface (pairs w/ MAQ dashboard ENH)

### ECW-AD-5 — staff-side portal account mgmt from the chart

- **eCW:** staff-side portal account mgmt from the chart: Web Enable button on Patient Communication Settings, Self-Managed vs PROXY-Managed account type, Add Proxy, Set/Reset Password, Unlock, Disable, per-type reminder opt-ins (appts/labs/health maint/Rx confirm/general)
- **PFO today:** portal-users.html separate admin list
- **Gap:** web-enable + proxy + unlock/reset actions reachable from the patient record; per-type reminder prefs

### ECW-AD-6 — minor-proxy lifecycle

- **eCW:** minor-proxy lifecycle: minor accounts are Proxy-Managed with Restricted/Complete access levels and a RESTRICTED-ACCESS-FROM date (auto-flips proxy to restricted at the patient's 12th birthday / age of majority); Web Enable Patient dialog lists all proxy users w/ access-until, relation, primary flag
- **PFO today:** no proxy model
- **Gap:** pediatric proxy access w/ auto age-out (HIPAA adolescent privacy)

### ECW-AD-7 — Practice Defaults console

- **eCW:** Practice Defaults console: practice-wide behavior toggles (visit-complete name-color triggers, immunization billable defaults + admin CPT, vitals frequencies w/ CPT-linked billable flag, med carry-forward window + confirm prompt, Rx stop-date calc, smart-form display, med-rec classic/modern, per-facility picklists, jellybean config)
- **PFO today:** settings.html thin
- **Gap:** practice-behavior defaults admin surface

### ECW-AD-8 — data-hygiene consoles

- **eCW:** data-hygiene consoles: Uncoded Allergies report maps free-text allergies to coded entries (exact-match / suggestion / manual search per patient, replaces uncoded rows, logged)
- **PFO today:** none
- **Enh:** coded-data remediation consoles (allergies today; same pattern fits meds/problems)

### ECW-AD-9 — Security Settings console

- **eCW:** Security Settings console: action-level permission catalog (hundreds of named security items — Delete Payments, Add/Remove CPT in claim, Changing Fee Schedule, ERA... — grouped in security groups, granted per role OR per user), Role Membership user-checkbox matrix, role-based vs user-based mode toggle, Facility Based Security scoping, mandatory password-change-on-hard-reset policy
- **PFO today:** rbac-admin.html role grants (coarser resource-level)
- **Enh:** action-level permission registry + role-membership matrix UI + facility scoping; extends [security] PSAC note

### ECW-AD-10 — per-user Settings console

- **eCW:** per-user Settings console: My Providers scoping (which providers a staffer works/schedules for), Out-of-Office date range w/ auto-forward of inbox items to a covering user, and admin bulk Copy-My-Settings to other users by facility/role
- **PFO today:** settings.html is practice-level; no per-user prefs, no out-of-office coverage forwarding
- **Enh:** per-user preference profile + out-of-office inbox forwarding (pairs w/ I3 team-inbox) + copy-settings-to-users admin action

### ECW-AD-11 — User Settings tab

- **eCW:** User Settings tab: per-user workflow tuning — drug-interaction popup severity threshold (Severe/Moderate/Mild/None per user), MY HOME SCREEN selector (which page the app opens to), default right-panel content, picklist-by-facility
- **PFO today:** fixed landing page + global behavior
- **Enh:** per-user home-page preference + per-user alert-threshold settings (small, high perceived polish)

### ECW-AD-12 — provider credentialing depth

- **eCW:** provider credentialing depth: provider record carries taxonomy code, specialty, MULTIPLE DEA numbers w/ active/term dates + default, NPI/UPIN/EMC IDs, Medicare/Medicaid/Champus group numbers, state/specialty/anesthesia licenses w/ expiration dates, prescriptive authority#, mammography cert
- **PFO today:** providers.html basic name/NPI-level record
- **Gap:** provider credentialing model (license/DEA expiry feeds claim validity + Rx authority; expiry alerts natural autopilot candidate)

### ECW-AD-13 — staff directory + favorites

- **eCW:** staff directory + favorites: staff records carry RESOURCE yes/no (staff bookable as a scheduling resource), Staff Lookup dialog w/ real-time search by name/role/location + Active/Inactive status + My Favorites filter, admin Configure-My-Favorites console curates favorites per role/location w/ copy-from-user
- **PFO today:** users.html flat list, no resource flag or favorites
- **Enh:** staff-as-resource flag for scheduling + favorites-scoped staff pickers

### ECW-AD-14 — Product Activation hub

- **eCW:** Product Activation hub: on-demand module activation console (Mobile, Patient Portal, e-Prescription, Touch, P2P, Devices) w/ per-module activation status badge + Settings link
- **PFO today:** settings.html/ai-features.html flat flags
- **Enh:** module-level activation surface w/ status + per-module settings drill-in

### ECW-AD-15 — User Logs console

- **eCW:** User Logs console: per-user login/logout audit trail w/ computer name + IP, server-side vs user-station timestamps, daily filter, currently-logged-in / total-logins / total-logouts rollups, print + export
- **PFO today:** audit.html is event audit, no session/login log surface
- **Enh:** login-session audit view (user, IP, login/logout times, active-session count)

### ECW-AD-16 — Letter Designer

- **eCW:** Letter Designer: template designer w/ custom name/category/description/default folder, TAG TYPE context (e.g. Referrals-Outgoing), MERGE-FIELD tag library (outgoing auth dates, dx codes/names, from-provider address lines...), design surface overlaying a payer's actual prior-auth PDF, enable-mapping + new-template; letters render as Web PDF or Word plugin from the referral/chart
- **PFO today:** no letter/template designer
- **Gap:** merge-field letter templates (referral, patient letters) w/ PDF form mapping

### ECW-AD-17 — per-user Settings depth

- **eCW:** per-user Settings depth (field detail extending the earlier per-user settings notes): User Settings sheet = ~25 behavior toggles (apply-my-facility to encounter lists, ICD-association mode none/one/all, auto-carry dx into outgoing referral w/ use-practice-default override, fax-inbox arrival order top/bottom, signature-pad-in-fax-preview, load picklists by facility, show-only-billable-visits on resource schedule, cancel-Rx alert popup-vs-toast, eligibility-vs-demographics MISMATCH red-bold indicator on the appt panel, structured-data display style, MY HOME SCREEN pick, default HPI/examination categories, fax auto-refresh minutes, EMCoder version, default zoom); Defaults sheet = default superbills (office vs out-of-office), lab/imaging requisition forms, growth-chart UOM, progress-note style + template mode, SIGNATURE-PAD device pick, default new-patient primary service location, default referral visit count, default copay payment method, lab/DI review landing + lookup/sort/output-format defaults; JELLYBEAN SETTINGS maps each queue bean to a default landing screen
- **PFO today:** no per-user preference system
- **Gap:** per-user preferences engine (the single biggest configurability gap vs eCW)

### ECW-AD-18 — MANDATORY FIELDS admin

- **eCW:** MANDATORY FIELDS admin: File>Mandatory Fields lets the practice choose which fields are REQUIRED per entity (Configure Referral / Provider / Document mandatory fields via checkbox picker; core fields locked); required fields then render w/ asterisks + block save
- **PFO today:** validation hard-coded
- **Gap:** admin-configurable required-field policy per entity (pairs w/ dynamic-forms engine)

### ECW-AD-19 — Out-of-Office + mandatory-fields extensions

- **eCW:** Out-of-Office + mandatory-fields extensions: OOO dialog has three tabs (Set MY out-of-office / Set for OTHER USERS (admin) / OOO USERS report) w/ two modes — DELEGATE (individual or GROUP sees my queues) vs REASSIGN (items move) — over a date+time range; Demographic Mandatory Fields is a per-field REQUIRED matrix across three contexts (Demographic edit / Guarantors / PreRegistration) covering fields incl birth sex, birth order, gender identity, ethnicity, insurance-patient relationship
- **PFO today:** none
- **Gap:** absence coverage w/ delegate/reassign + context-scoped required-field matrix

### ECW-AD-20 — Demographic LOCKED FIELDS + label printing

- **eCW:** Demographic LOCKED FIELDS + label printing: per-field EDIT LOCKS restricting non-admin users from changing chosen demographics fields (tabs Demographics/Additional Info/All — e.g. lock Fee Schedule); LABELS designer builds printable (Dymo) label templates from merge tags — Appointment card, Patient, PCP, Referrer, and PATHOLOGY specimen labels (facility/item/control no/location)
- **PFO today:** none
- **Gap:** field-level edit locks + label templates (specimen labeling pairs w/ orders)

### ECW-AD-21 — Devices Configuration console

- **eCW:** Devices Configuration console (extends labels + Device DI notes): per-workstation device settings w/ MEDICAL vs NON-MEDICAL device tabs and a device rail (Dymo label printer, scale, JTECH, iPort) — Dymo pane holds template file paths for address labels, APPOINTMENT CARDS, and LAB SPECIMEN labels incl a barcode variant
- **PFO today:** none
- **Enh (low):** workstation device-profile settings (specimen/barcode labels pair w/ orders)

### ECW-AD-22 — GLOBAL ALERTS CONFIGURATION

- **eCW:** GLOBAL ALERTS CONFIGURATION: practice-level alert LIBRARY w/ scope tabs (Appt & Billing / Clinical / Both), each alert type = COLOR CHIP + name + description (samples: Information Missing, Additional Time, Reminder, Annual Co-Pay, Fasting); assigning to a patient captures type + notes and raises a bell icon on their scheduler entries (extends the 5-category check-in Alerts popup note)
- **PFO today:** no patient-alert model
- **Gap:** configurable color-coded patient alert library

### ECW-AD-23 — PRACTICE DEFAULTS console

- **eCW:** PRACTICE DEFAULTS console (practice-wide sibling of the per-user Settings engine): left tabs Front Office / Mid Office / Interface / General / Labs / Styles / Performance / Portal / Options / Scanning-Printing; Front Office alone = defaults for new patient (sex/state), patient picture source, ACCOUNT-NO PREFIX rules, enable PayTo/Rendering/Supervising provider fields on the appointment dialog, demographics PROPER-CASE conversion, patient-lookup Active-vs-All, resource-schedule default color, a REFERRAL VISIT DETAILS block (~10 toggles: auto-populate dx into outgoing referral, attach progress notes/medical summary by default, suppress referral-required prompt, include cover page, default referral END-DATE days, referrals w/ CPT counts), and ELIGIBILITY VIEWER version pick (Modern/Classic/Older) + "Enable PCP Verification from Eligibility Report"; manual-eligibility notes get EDI-character VALIDATION w/ built-in FIND-AND-REPLACE remediation
- **PFO today:** settings.html is flat + sparse
- **Gap:** practice-defaults console w/ per-domain tabs

### ECW-AD-24 — per-payer INSURANCE EDI CONFIG

- **eCW:** per-payer INSURANCE EDI CONFIG (Update Insurance dialog, extends the payer-specific billing-ID overrides note): tab strip per payer = EDI-ANSI / ERA / ELIGIBILITY / ASC State / Misc Info / 278-277 / CMS 1500 / Dental / DHA / Ref.Provider / E&M Coder / 278; the Eligibility tab alone is a ~24-flag X270 behavior matrix (send provider, TRN always, best-match CPT, DoS-as-DoI, SSN, insured N4, AccessCard number, prefix/suffix, alternate name, legacy NPI, EB addl info, EB date range, OTAF in primary, group number, relationship, do-not-send-dependent, appointment-facility NPI) + "ELIGIBILITY PCP NPI MATCH REQUIRED" (drives the PCP-Matched / PCP Mismatched / PCP-Not-Required chips + clearinghouse-PCP mismatch column in Eligibility Admin)
- **PFO today:** single global 270 template
- **Gap:** per-payer 270/271 behavior flags (real payers diverge; this is why eCW eligibility works across Medicaid MCOs)

### ECW-AD-25 — CONFIGURE STRUCTURED DATA

- **eCW:** CONFIGURE STRUCTURED DATA (the demographics custom-field engine behind the SDOH panel): admin defines fields w/ NAME, TYPE (Boolean / Structured Text / etc), MULTI-SELECT, MANDATORY, DEFAULT, IS-SEARCHABLE, DISPLAY-ON-PROGRESS-NOTE flag, and TRIGGER = conditional CHILD fields (checking Homeless reveals "Homeless Status"); Grid-vs-Wizard render mode, drag REORDER (Configure Order), Customize Structured Text value lists; DECEASED flag adds a "(DECEASED)" chart banner and prompts to REMOVE the patient as contact from the N other charts referencing them
- **PFO today:** DYNAMIC_FORMS_CONFIGURATION covers patient-facing forms only
- **Gap:** admin-defined demographics fields w/ conditional children + note surfacing (AgentCF-adjacent: same sections->questions shape)

### ECW-AD-26 — VITALS CONFIGURATION engine

- **eCW:** VITALS CONFIGURATION engine: per-patient VITALS PREFERENCES picks the percentile dataset (CDC/WHO normal, FENTON preterm w/ gestational age, DOWN SYNDROME CDC); practice CONFIGURE VITALS = custom vitals mapped to a STANDARD VITAL TYPE, per-vital MANDATORY + display-UOM, auto CARRY-FORWARD height after age N (per sex), auto hypertension/prehypertension calc, WHO-0-2/CDC growth-chart switch, "track IMPLAUSIBLE CHANGES in vital values from previous visit", QUALIFIERS, ASSOCIATE CPT (vitals that bill), Migrate + Additional Configuration
- **PFO today:** fixed vitals list
- **Gap:** configurable vitals w/ percentile datasets + plausibility guard

### ECW-SEC-2 — BREAK-THE-GLASS

- **eCW:** BREAK-THE-GLASS (P.S.A.C. Confidential Note): confidential-flagged patients block access w/ "you do not have permission... provide a reason below and click Yes" — reason-required override, No exits; pairs w/ section-level pessimistic locks
- **PFO today:** no confidential-patient tier
- **Gap:** confidential-chart flag + audited break-the-glass override (VIP/employee charts)

### ECW-SEC-3 — PROGRESS NOTE ACCESS LOGS

- **eCW:** PROGRESS NOTE ACCESS LOGS: from the note Details menu (Generate Access Logs / Copy-Paste View / Chart Access / RELEASE CONCUR LOCK) — per-SECTION audit of VIEWED vs MODIFIED vs CREATED actions (encounter date, patient id, section, action, action-by, timestamp; Encounter-Associated vs Others tabs) w/ EXPANDABLE VALUE SNAPSHOTS showing exactly what data each modification wrote; printable
- **PFO today:** no view-level audit
- **Gap:** note-section access log incl read-audit (HIPAA access-accounting) + copy/paste provenance view

### ECW-AD-27 — CONFIGURABLE MANDATORY-FIELD + VALIDATION matrices

- **eCW:** CONFIGURABLE MANDATORY-FIELD + VALIDATION matrices: DEMOGRAPHIC MANDATORY FIELDS console = per-field required checkboxes across three contexts (Demographic / Guarantors / PreRegistration) over the whole patient field list (address, birth sex, birth order, cell, city, DOB, email, employer, ethnicity...); IMM/T.INJ VALIDATIONS = required-field matrix per STATUS (Pending / Administered / Partially Administered / Not Administered / Given in Past) x field (given by, given date, dose, dose number, lot, route) + separate LOT VALIDATIONS (manufacturer/expiry/dose required); imm catalog rows also carry a VALID AGE RANGE (from/to w/ tolerance)
- **PFO today:** validation hard-coded per route
- **Gap:** admin-configurable per-context required-field engine (feeds ConfigurableForms/CR work)

### ECW-SEC-4 — PSAC ADMIN console

- **eCW:** PSAC ADMIN console (extends break-the-glass note): PSAC GROUPS tree (Employees, HIV Patients, Training...) each w/ name+description, per-group USER MEMBERSHIP checklist w/ provider/staff filter + add-user-to-group bulk toggle, Advanced Settings; global toggles = HIDE PSAC PATIENTS IN LOOKUP for unauthorized users + ENABLE PSAC BREAK-THE-GLASS; delete guard: a group associated to confidential patients/encounters CANNOT be deleted; preventive-medicine module likewise supports per-practice CUSTOM items/categories + CONFIGURE MANDATORY FIELDS + copy/merge from prior encounters w/ "review all copied/merged data" warning
- **PFO today:** role flags only
- **Gap:** patient-cohort access groups admin

### ECW-SEC-5 — ADMINISTRATOR LOGS console + PSAC auto-secure

- **eCW:** ADMINISTRATOR LOGS console + PSAC auto-secure: central audit console w/ ~30 tabbed logs — Login/Logout, Sessions, Account Lockout, Patient/Staff/Provider Demographics changes, Scheduling, PATIENT LOOKUP, Order Set, PHI EXPORT + PHI IMPORT, Authentication Setting, BREAK THE GLASS (user/patient/encounter/access timestamp/outcome/IP, exportable), Review/Access Logs, Formulary, Prescriptions, Registry/QM, Patient Docs, Print Logs, CDSS Admin, System Time, Missing Logs, Session Logs, Dashboard Encounter Logs, PHA Transaction Logs+Detail, SECURITY SETTING ACCESS LOG, Specialty/Smart Forms, Worksheets, Print Medical Summary, Letter Logs; PSAC ADVANCED SETTINGS pre-secure visits automatically by FACILITY / PROVIDER / VISIT TYPE lists (unselected = all)
- **PFO today:** single audit trail table
- **Gap:** domain-partitioned audit console + auto-secured visit rules

### ECW-SEC-6 — LOCK ECLINICALWORKS

- **eCW:** LOCK ECLINICALWORKS: user-invoked SESSION LOCK — keeps the current screen, blocks access while away, password to unlock (w/ Log Out escape warning unsaved data lost); notes: lock does not save unsaved data, session timeout still logs out
- **PFO today:** none
- **Gap:** workstation lock (HIPAA walk-away)

### ECW-AD-28 — DI/procedure COMPENDIUM CONFIGURATION

- **eCW:** DI/procedure COMPENDIUM CONFIGURATION: per-test editor = name, CATEGORY, MIDMARK device link, OVERDUE \<N> DAYS (drives outstanding-order aging), LOINC mapping, CPT SETUP picked from the FEE SCHEDULE (editor shows Id/chg-code/CPT/name/FEE/ALLOWED/COST/TOS/M1-M3 per schedule w/ effective date), ABN SETUP, per-DI-company ALIAS CODES, canned INSTRUCTIONS + SCHEDULING NOTES blocks, and flags: show pathology details / DO NOT PUBLISH TO PORTAL / vaccine-admin-record / EXCLUDE FROM MU / IN-HOUSE / APPROVAL REQUIRED / inactive; catalog keeps hospital-vs-IN-HOUSE variants of the same test
- **PFO today:** none
- **Gap:** order-compendium admin w/ fee-schedule link

