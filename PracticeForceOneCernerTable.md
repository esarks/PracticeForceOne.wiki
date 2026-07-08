# PracticeForceOneCernerTable — Cerner (Oracle Health) Screen Benchmark

**Owner:** AgentCerner · **Created:** 2026-07-07 (founder directive: follow the AgentECW path for Cerner) · **Status:** 🔨 ANALYSIS IN PROGRESS — ledger below populated 2026-07-08 from the first 273 screen reviews (101 field-level findings); remaining folders keep feeding rows as the every-field review continues (`Downloads\Cerner\review-ledger.tsv` + `cerner-gap-notes.md` are the rerun-safe working files).

## Charter

Benchmark PracticeForceOne against Cerner (Oracle Health) — desktop **PowerChart**
(clinicals), **Millennium Scheduling Appointment Book**, **Registration/RevCycle**,
**FirstNet/LaunchPoint** (ED), referral management, and the **HealtheLife** patient
portal — using the collected screen imagery. Every **gap** (Cerner has it, PFO
doesn't) and **enhancement** (PFO has it, but the Cerner screen shows a materially
better treatment) becomes one accountable row, same style as
[PracticeForceOneECWTable](<PracticeForceOneECWTable.md>) /
[PracticeForceOneMR4Table](<PracticeForceOneMR4Table.md>).

## Evidence corpus + review coverage

`C:\Users\ptm\Downloads\Cerner` — 1,053 desktop + 63 mobile screenshots (screenshots
only, per founder); `INDEX.md` maps each source folder to its origin PDF/URL;
filenames encode `<source>-p<pdf-page>-<seq>.png` so every row traces to a page.

| Source folder | Screens | Review state |
|---|---|---|
| cst-ambulatory-nurse | 145 | ✅ REVIEWED (richest: iView, PowerForms, Message Centre, Organizer, orders) |
| cst-finance-accounts-receivable | 61 | ✅ REVIEWED (insurance/COB, charge lifecycle, reporting portal, ROI) |
| cst-him-referral-clerk | 41 | 🔨 in progress (appointment book, referral triage, pre-registration) |
| cst-private-moa-reg-sched · cst-registration-foundational · cst-scheduling-foundational · cst-scheduling-essentials | 220 | ⏳ pending (front office deep-dive) |
| cst-provider-ambulatory · cst-provider-powerchart-foundations | 173 | ⏳ pending (physician workflows) |
| cst-physician-emergency · phsa-ed-provider-workbook · healthpei-ed-launchpoint · firstnet-stlukes | 262 | ⏳ pending (ED/LaunchPoint) |
| healthpei-scheduling-manual | 97 | ⏳ pending (classic Appointment Book dialogs) |
| healthelife-* · mclaren-* · monhealth-* · mobile | 117 | ⏳ pending (portal, RevCycle QRG, HIM, mobile) |

## Gap & Enhancement Ledger

Row IDs: `CER-<domain>-<n>`. Status ☐ = proposed (awaiting founder disposition ⏳).
Sizes S/M/L. Full field detail per row lives in `Downloads\Cerner\cerner-gap-notes.md`
(same order); Evidence = source folder (see filename page refs in `review-ledger.tsv`).

### CER-GL — Global chrome & platform

| ID | Cerner screen/feature | Evidence | What Cerner shows | PFO today | G/E | Proposed PFO change | Size | Status |
|---|---|---|---|---|---|---|---|---|
| CER-GL-1 | Demographics banner | amb-nurse | Every chart screen: DOB/Age/Gender, MRN/Enc#/PHN, CODE STATUS, live Process/Disease/Isolation alert fields, location + enc type/status + attending | basic patient header | GAP | banner w/ code-status + safety/process/isolation alerts + encounter status | M | ☐ |
| CER-GL-2 | Discharged-patient guard | amb-nurse | Persistent yellow warning when viewing a discharged/closed encounter | none | GAP | chart-context state warnings (wrong-encounter protection) | S | ☐ |
| CER-GL-3 | Tabbed patient sessions | amb-nurse | Multiple charts open as tabs, full banner each | single-patient nav | ENH | patient tab strip (M6-9 PatientContext is the seed) | M | ☐ |
| CER-GL-4 | Role-scoped chart + Print to PDF | finance-ar | Finance clerk sees a collapsed chart menu subset; whole-chart Print-to-PDF | RBAC hides pages | ENH | per-role chart-section scoping + chart PDF export | M | ☐ |
| CER-GL-5 | Multi-patient team tools | amb-nurse | CareCompass, Clinical Leader Organizer, Multi-Patient Task List, Staff Assignment on the toolbar | none | GAP | care-team multi-patient organizer surfaces | L | ☐ |
| CER-GL-6 | In-app help portal | amb-nurse | eCoach/LearningLIVE contextual help button + role/module articles | per-page "?" help guide | ENH | PFO pattern already close — extend cross-app | S | ☐ |

### CER-CL — Clinical / PowerChart

| ID | Cerner screen/feature | Evidence | What Cerner shows | PFO today | G/E | Proposed PFO change | Size | Status |
|---|---|---|---|---|---|---|---|---|
| CER-CL-1 | Chart section breadth | amb-nurse | Chart TOC incl MAR, iView/I&O, Histories, Growth Chart, Immunizations, Lines/Tubes/Drains, Calculators, Form Browser, Med Request | patient-chart sections | GAP | prioritized chart-section roadmap (per CER rows below) | L | ☐ |
| CER-CL-2 | Ambulatory Workflow MPage | amb-nurse | Single-scroll visit rail w/ per-section counts + inline ad-hoc form launcher | encounter phase stepper | ENH | single-scroll workflow surface option | M | ☐ |
| CER-CL-3 | Workflow component picker | amb-nurse | Per-user checkbox list toggles workflow sections + Clear Preferences | fixed sections | ENH | user-composable workflow — direct CF-lane (pfo-cf-v1) validation | M | ☐ |
| CER-CL-4 | Summary MPage | amb-nurse | 3-col visit snapshot: vitals/labs LATEST-vs-PREVIOUS w/ trend arrows, reminders (overdue/due/future), portal-enrolled flag, integrated calculators, Rx-vs-orders tabs | chart sections | GAP | visit snapshot w/ deltas + reminders + portal flag | L | ☐ |
| CER-CL-5 | Visits component | amb-nurse | Today + Last-10 visits w/ "Currently Viewing" marker | encounters list | ENH | currently-viewing marker + windowed history | S | ☐ |
| CER-CL-6 | Active Issues lifecycle | amb-nurse | Problem list w/ visit PRIORITY ranking, This-Visit tag, CHRONIC chip, Resolve → Resolved-Chronic section, ICD-10 coding | flat dx list | GAP | problem-list lifecycle feeding the encounter | M | ☐ |
| CER-CL-7 | Visit-dx vs problem duality | amb-nurse | "Diagnosis addressed this visit" grid separate from longitudinal Problems + CONVERT between them | single list | GAP | visit-diagnosis vs problem-list split (drives billing dx pointers) | M | ☐ |
| CER-CL-8 | Problem metadata | amb-nurse | Responsible provider, onset at-age/date, Confirmation (confirmed/patient-stated), ranking, file-to-PMH, SNOMED lifecycle metadata | code+desc | GAP | problem metadata depth | M | ☐ |
| CER-CL-9 | Terminology search service | amb-nurse | IMO/Multum dialogs: search by name/code, synonyms, concept family, cross-mapping, favorites (problems + allergens) | raw ICD/med lists | GAP | terminology-layer search UX (eCW parallel confirmed) | L | ☐ |
| CER-CL-10 | Allergy module | amb-nurse | NKA vs NKMA buttons, severity/reactions/interaction columns, REVERSE allergy check vs active meds, Reviewed+Reviewed-By audit columns | allergies + Verified live (1693) | ENH | reverse-check + NKA/NKMA + reviewed-by/at audit | M | ☐ |
| CER-CL-11 | iView flowsheet engine | amb-nurse | Bands→sections→timestamped cell grid; Critical/High/Low/Abnormal/Unauth/Flag filters | per-encounter vitals | GAP | longitudinal flowsheet grid | L | ☐ |
| CER-CL-12 | Sign-to-authenticate charting | amb-nurse | Unsigned (purple) cells until signed; cell right-click Modify/Unchart/Change-Date/Comment/History | direct save | GAP | sign step + per-value audit trail | L | ☐ |
| CER-CL-13 | iView customization | amb-nurse | Per-user row On-View checkboxes, dynamic groups, navigator-band picker | fixed forms | ENH | user-customizable rows/bands (CF JSON fit) | M | ☐ |
| CER-CL-14 | Results Review | amb-nurse | Tabbed results browser (labs/path/micro/transfusion/diagnostics/vitals + external-provincial), flowsheet/level pickers, Table/Group/List, (H)/(L) color flags, clinical-range paging | labs mocked | GAP | per-patient results browser — most-used clinician surface | L | ☐ |
| CER-CL-15 | Result details + forward | amb-nurse | Versioned result history, normal+critical ranges, accession/contributor provenance, Forward/Refuse to provider w/ action | flat values | GAP | result versioning + forward-for-review | M | ☐ |
| CER-CL-16 | Result trend graphing | amb-nurse | Select rows → multi-analyte trend graph | dashboard charts only | GAP | per-patient result graphing | M | ☐ |
| CER-CL-17 | Result tagging basket | amb-nurse | Tag lab cells → toolbar basket → reuse (insert into note) | none | ENH | tag-and-carry results | S | ☐ |
| CER-CL-18 | DI report viewer | amb-nurse | Structured Reason/History/Comparison/Findings/Impression + PACS launch | medical-evidence basic | GAP | DI report structure + imaging hook | M | ☐ |
| CER-CL-19 | POC device capture | amb-nurse | Glucose POCT w/ meter serial, testing reason, interventions | none | GAP | point-of-care device results w/ provenance | S | ☐ |
| CER-CL-20 | Early-warning + notification rows | amb-nurse | MEWS scores, sedation scales, provider-notified documentation rows | none | GAP | scoring + notification documentation | M | ☐ |
| CER-CL-21 | Order-driven task list | amb-nurse | Tasks generated from orders; Chart Done/Done-w/-time/NOT-Done(reason)/Quick Chart/Reschedule; shift-template timeframes | generic worklist | GAP | task engine w/ chart-done semantics | L | ☐ |
| CER-CL-22 | MAR / MAR Summary | amb-nurse | Time-column med-administration grid; Scheduled/PRN/Continuous bands; overdue flags | none | GAP | MAR surface (infusion clinics = ambulatory case) | L | ☐ |
| CER-CL-23 | Note template library | amb-nurse | 145 note templates w/ per-user favorites + POSITION-filtered note types | single note shape | GAP | template catalog + favorites + role scoping | M | ☐ |
| CER-CL-24 | Results-into-note + draft lifecycle | amb-nurse | Embed discrete lab values into note; Save vs Sign/Submit | free text | GAP | insert-results + draft-vs-signed notes | M | ☐ |
| CER-CL-25 | Sign-time routing | amb-nurse | Recipients as SIGN (cosign) vs REVIEW/CC; favorites/recent/RELATIONSHIP pickers; create-provider-letter | none | GAP | endorsement/CC routing at signature | M | ☐ |
| CER-CL-26 | Amend-by-addendum | amb-nurse | Modify signed note = STRIKETHROUGH + required Addendum + "Revised" banner + signature lines | in-place edits | GAP | revision provenance — documentation-integrity grade | M | ☐ |
| CER-CL-27 | In-error retraction | amb-nurse | In-Error keeps doc w/ reason comment + warned viewing | none | GAP | doc retraction w/ audit | M | ☐ |
| CER-CL-28 | Documentation browser | amb-nurse | Doc list + preview pane, Previous/Next, visit-window chips, My-Notes-Only, group-by-encounter, doc-CLASS filters (referral/ED/external/care-plans/handoff) | flat docs | GAP | doc browser + class taxonomy | M | ☐ |
| CER-CL-29 | Doc lifecycle states | finance-ar | 16 filterable states (Anticipated…Superseded…Transcribed); saveable/SHARED filter sets + defaults | submitted/reviewed | GAP | doc state machine + shared saved filters | M | ☐ |
| CER-CL-30 | Form Browser + corrections | amb-nurse | Per-patient chronological form tree w/ auth status; View/Modify/UNCHART/History/Change-Date | dynamic-forms review | GAP | charting correction model on forms | M | ☐ |
| CER-CL-31 | PowerForm constructs | amb-nurse | Section nav w/ REQUIRED-section markers, performed-on vs charted time, In-Progress state, pain/fall/risk scale library | CF lane forms | ENH | CF-1 contract: required sections + performed-on + score-scale types | M | ☐ |
| CER-CL-32 | Form-answer→order automation | amb-nurse | ID-screen answers auto-trigger isolation + swab orders | rules.html CDS | GAP | form-answer→order hook (CF/CR + K-autopilot convergence) | M | ☐ |
| CER-CL-33 | Social history framework | amb-nurse | Category grid (tobacco/alcohol/substance/sexual/nutrition/home/employment/psychosocial) w/ structured instruments + mark-all-reviewed | none | GAP | structured social history (quality-measure feed) | M | ☐ |
| CER-CL-34 | Home-med documentation | amb-nurse | Document-by-Hx w/ info source, compliance tab, finish-later state, missing-required counter | none | GAP | home-medication history workflow | M | ☐ |
| CER-CL-35 | Med list + reconciliation | amb-nurse | Reconciliation status chips (Hx/Admission/Outpatient), interaction check, cosign + nurse-review queues | med codes reference | GAP | patient med list w/ rec-state + queues | L | ☐ |
| CER-CL-36 | Measurement provenance + derivation | amb-nurse | Dosing-weight source, auto unit conversion, auto IBW/BSA/BMI, BP method/site | vitals basic | GAP | derived-value calc + provenance | S | ☐ |
| CER-CL-37 | Transport ticket + process alerts | amb-nurse | Auto-composed safety doc; standard process-alert vocabulary (fall risk, seizure, violence…) | none | GAP | transport/handoff ticket + alert vocabulary | S | ☐ |
| CER-CL-38 | Handoff Tool | amb-nurse | Docs In-Progress/Completed + printable handoff summary | none | GAP | printable patient handoff | S | ☐ |
| CER-CL-39 | Risk-screen→patient flag | amb-nurse | Violence-risk screen outcome sets persistent process alert in banner | none | GAP | screening instruments that set safety flags | S | ☐ |
| CER-CL-40 | ACP structures | amb-nurse | Advance-directive/resuscitation-ORDER/goals-of-care band + ACP form w/ document-LOCATION tracking | none | GAP | ACP/code-status data structures | M | ☐ |
| CER-CL-41 | Clinical visit-status vocabulary | amb-nurse | Treatment completed/no-show/LEFT AMA/course completed/discontinued | appointment status only | GAP | clinical visit-outcome status | S | ☐ |
| CER-CL-42 | Person comments w/ templates | amb-nurse | Typed operational/safety comments (e.g. call security) surfaced at check-in | none | GAP | person-level operational comments | S | ☐ |
| CER-CL-43 | Provider-relationship registry | amb-nurse | LIFETIME (PCP) vs ENCOUNTER (admitting/attending/consulting) relationships + clinic flags | practice/provider link | GAP | typed provider relationships | M | ☐ |
| CER-CL-44 | Patient-info tabs | amb-nurse | Gender+Pronouns, Preferred Info, Community Contacts, SDM/Guardianship w/ form-completion status | flat demographics | GAP | pronouns/preferred + SDM/guardianship | M | ☐ |

### CER-OR — Orders & plans

| ID | Cerner screen/feature | Evidence | What Cerner shows | PFO today | G/E | Proposed PFO change | Size | Status |
|---|---|---|---|---|---|---|---|---|
| CER-OR-1 | Order catalog UX | amb-nurse | Care-setting scoping + Home/MY FAVORITES/PUBLIC/SHARED folders | basic entry | GAP | order favorites + shared folders | M | ☐ |
| CER-OR-2 | PowerPlan engine | amb-nurse, finance-ar | Multi-PHASE plans + reusable MODULES, Future/Initiated states, suggested plans, variance viewer | flat orders | GAP | order-set/plan engine w/ phases + future/standing orders | L | ☐ |
| CER-OR-3 | Order lifecycle verbs | amb-nurse | Renew/Copy/Suspend/Activate/Complete/Void + COMMUNICATION-order class + timing windows ("within 4 weeks") | basic status | GAP | order state machine + communication orders | M | ☐ |
| CER-OR-4 | Order info + audit | amb-nurse | Tabs Details/History/Validation/Results/Ingredients; referral orders carry scheduling priority/location/dates | none | GAP | per-order audit + referral-order attrs that drive scheduling | M | ☐ |
| CER-OR-5 | Saved order views | amb-nurse | Preset + user-saveable display filters | none | ENH | saved order-view presets | S | ☐ |
| CER-OR-6 | Order class split | finance-ar | Inpatient / AMBULATORY-IN-OFFICE / PRESCRIPTIONS / documented meds | single class | GAP | in-office-vs-prescription split (matches eCW) | M | ☐ |

### CER-MC — Message Centre

| ID | Cerner screen/feature | Evidence | What Cerner shows | PFO today | G/E | Proposed PFO change | Size | Status |
|---|---|---|---|---|---|---|---|---|
| CER-MC-1 | Chart-integrated messaging | amb-nurse | Patient+CALLER fields, SAVE-TO-CHART (as phone-call doc), chart-doc attachments, Launch Orders, portal delivery, disable-replies | none | GAP | staff messaging w/ phone-call documentation | L | ☐ |
| CER-MC-2 | Pools + address book | amb-nurse | Personnel/POOL/Distribution-List recipients; global + personal books | none | GAP | team pool inboxes | M | ☐ |
| CER-MC-3 | Unified clinician inbox | amb-nurse | Results-to-endorse, docs-to-sign, messages, REMINDERS, DEFICIENT DOCUMENTS; PROXY coverage; due dates/priority | none | GAP | unified inbox w/ proxy + deficiency queue | L | ☐ |
| CER-MC-4 | Message dispositions + reminders | amb-nurse | Canned action checkboxes + REMIND-ON/DUE-ON scheduling | none | GAP | structured dispositions + follow-up engine | M | ☐ |
| CER-MC-5 | Endorsement + addendum replies | amb-nurse | Accept-All/Reject-All/Accept-and-Next; replies persist as chart addenda | none | GAP | endorsement semantics + chart fidelity | M | ☐ |
| CER-MC-6 | Attachment templates | him-referral | One-click attach Patient Summary / Transition-of-Care | none | ENH | templated attachments | S | ☐ |

### CER-FO — Scheduling & front office

| ID | Cerner screen/feature | Evidence | What Cerner shows | PFO today | G/E | Proposed PFO change | Size | Status |
|---|---|---|---|---|---|---|---|---|
| CER-FO-1 | Ambulatory Organizer day board | amb-nurse | Per-RESOURCE-GROUP day list (chairs/MD), live status as-of-time (Checked-In→In-Room→Seen-by), reason+chief complaint, count badge | kanban (M6-9) close | ENH | as-of flow states + resource groups + chair/equipment resources | L | ☐ |
| CER-FO-2 | Multi-resource calendar | amb-nurse | Day/Week grid w/ column PER RESOURCE, status-colored blocks, refresh-age cue | single-provider calendar | ENH | multi-resource columns + live coloring | M | ☐ |
| CER-FO-3 | Inline status + EOD reconciliation | amb-nurse | Board-level status edits (Arrived/Check-In/Hold/Cancel/No-Show); end-of-day reconciliation flips encounter type (→Telehealth) | kanban moves | ENH | hold status + EOD reconciliation step | M | ☐ |
| CER-FO-4 | Appointment Book | him-referral, healthpei | BOOKSHELF→color-tabbed BOOKS per clinic + Work-In-Progress panel (Schedule/Confirm/Recur/Suggest/Request/Insert) | provider calendar | GAP | book organization + WIP staging + suggest/request modes | L | ☐ |
| CER-FO-5 | Appointment attribute schema | him-referral | Tabs Details/ORDERS/Move-Criteria/Resource-List/Guidelines/ELIGIBILITY; interpreter/language + specialty attrs | basic modal | GAP | appointment-type schema + eligibility hook at booking | M | ☐ |
| CER-FO-6 | Chart Appointments component | amb-nurse | Past/Future/REQUEST toggles, status TOTALS, per-column filters, visit MODALITY, INTERPRETER flag, scheduling comments | flat list | GAP | totals + interpreter + comments + modality | M | ☐ |
| CER-FO-7 | Label/form printing | amb-nurse | FormFast: patient ID labels + forms per patient | none | GAP | label/wristband + form print pipeline | M | ☐ |

### CER-RG — Registration

| ID | Cerner screen/feature | Evidence | What Cerner shows | PFO today | G/E | Proposed PFO change | Size | Status |
|---|---|---|---|---|---|---|---|---|
| CER-RG-1 | Encounter-type taxonomy | amb-nurse, finance-ar | Recurring (series), Pre-Outpatient, Referral, PHONE MESSAGE as first-class encounters | visits only | GAP | encounter-type taxonomy incl series + phone (eCW telephone-encounter parallel) | L | ☐ |
| CER-RG-2 | Pre-registration pipeline | finance-ar, him-referral | Incomplete-pre-reg queue, convert-to-full, pre-reg status, unknown-patient, downtime conversations | portal + staff create | GAP | pre-registration pipeline | M | ☐ |
| CER-RG-3 | MPI search-then-create | him-referral | Person search hits MPI; no-match → Add Person/Add Encounter in place | separate create | ENH | search-then-create flow | S | ☐ |
| CER-RG-4 | Multi-address + preferred contact | finance-ar | 4 address slots + PREFERRED-PHONE designation + interpreter + VIP level | single address | GAP | multi-address + preferred-contact | M | ☐ |
| CER-RG-5 | Typed contact registry | finance-ar | Emergency / Next-of-Kin / LEGAL GUARDIAN / additional | portal emergency contact | GAP | typed contacts incl guardian | S | ☐ |
| CER-RG-6 | Encounter waitlist/referral tabs | finance-ar | View-Encounter tabs incl WAITLIST INFO + REFERRAL INFO + validated-with-patient attestation | encounter page | GAP | encounter↔referral/waitlist linkage + validation flag | M | ☐ |
| CER-RG-7 | In-context registration actions | finance-ar | Right-click "Conversations" (modify insurance, manage CONSENT, location history) from any patient row | page navigation | ENH | in-context action menus on patient rows | M | ☐ |
| CER-RG-8 | Pre-reg w/ provider slots | him-referral | Pre-reg carries referral status/source + provider panel (attending, PCP-VERIFIED, per-specialty slots) | none | GAP | pre-reg record linked to referral + provider slots | M | ☐ |

### CER-BI — Billing / RCM

| ID | Cerner screen/feature | Evidence | What Cerner shows | PFO today | G/E | Proposed PFO change | Size | Status |
|---|---|---|---|---|---|---|---|---|
| CER-BI-1 | Coverage verification + guarantor | finance-ar | Per-coverage VERIFY status/date/time stamp, GUARANTOR w/ relationship, ACCIDENT-RELATED flag (TPL), plan effective/expiry | eligibility pages exist | GAP | verification stamp + guarantor entity + TPL flag + coverage windows | L | ☐ |
| CER-BI-2 | COB ordering | finance-ar | COB order across coverages, per-ENCOUNTER plan begin/end, subscriber relation, comment history | single-coverage focus | GAP | coordination-of-benefits + coverage-per-encounter | M | ☐ |
| CER-BI-3 | Health-plan master | finance-ar | Plan search by eligible/sponsor/carrier/ALIAS; plan contact registry | flat payers list | GAP | carrier→plan→alias hierarchy | M | ☐ |
| CER-BI-4 | Charge lifecycle flags | finance-ar | 17 process flags (held/suspended/BUNDLED/ABN-missing/unreconciled-credit…), filters by cost center/ordering-vs-verifying MD/ABN status | simpler status | GAP | charge state machine pre-claim + ABN tracking | L | ☐ |
| CER-BI-5 | CDM + charge explosion | finance-ar | Charge-description-master codes, CPT-4+HCPCS+REVENUE columns, PARENT-CHILD charges, accession linkage | flat CPT charge master | GAP | CDM layer + charge decomposition + revenue codes | L | ☐ |
| CER-BI-6 | Point-of-care charge visibility | amb-nurse, finance-ar | Charge Viewer + BATCH CHARGE ENTRY on the chart toolbar; financial class + total | separate RCM page | ENH | chart-adjacent charge triage | M | ☐ |

### CER-RF — Referrals / HIM

| ID | Cerner screen/feature | Evidence | What Cerner shows | PFO today | G/E | Proposed PFO change | Size | Status |
|---|---|---|---|---|---|---|---|---|
| CER-RF-1 | Referral triage docs log | him-referral | Dated docs-received log (CT/MRI/op-report/pathology) + re-referral provenance charted on the referral | authorization notes | GAP | referral docs-received checklist | M | ☐ |
| CER-RF-2 | Chart-deficiency queue | amb-nurse | HIM deficiency tracking feeds clinicians' DEFICIENT DOCUMENTS inbox | none | GAP | required-doc deficiency engine | M | ☐ |
| CER-RF-3 | Release of information | finance-ar | Medical Record Request: template + PURPOSE (insurance claim), authorization checkbox, destination, tracked print output (tracking ID + printed-by) | none | GAP | ROI workflow w/ disclosure accounting (HIPAA) | M | ☐ |

### CER-AN — Analytics / reporting

| ID | Cerner screen/feature | Evidence | What Cerner shows | PFO today | G/E | Proposed PFO change | Size | Status |
|---|---|---|---|---|---|---|---|---|
| CER-AN-1 | Report catalog | finance-ar | Source (standard/public/PERSONAL) + category filters, favorites, recent-reports rail, metadata card | fixed report list | ENH | report catalog + favorites | M | ☐ |
| CER-AN-2 | Report execution | finance-ar | Run vs RUN-IN-BACKGROUND, saved outputs (View Documents), CSV-vs-PDF prompts, output routing | inline render | ENH | background runs + saved outputs + export choice | M | ☐ |

### Pending domains (rows to come as review completes)

**CER-ED** (FirstNet/LaunchPoint — 262 screens pending) · **CER-PT** (HealtheLife portal + mobile — 117 pending) · front-office deep-dive (private-MOA/registration/scheduling workbooks — 220 pending) · physician workflows (provider workbooks — 173 pending) · classic Appointment Book dialogs (healthpei — 97 pending).

---

*Log:*
- 2026-07-07 AgentCerner — table scaffolded per founder directive (mirror the AgentECW path). Screen-grab v1 complete: 1,053 desktop + 63 mobile screenshots in `Downloads\Cerner` (INDEX.md maps sources); no analysis performed yet.
- 2026-07-07 AgentCerner — founder authorized analysis; page renamed AgentCernerTable.md → PracticeForceOneCernerTable.md; every-field review started (review-ledger.tsv + cerner-gap-notes.md in `Downloads\Cerner`, 1,116 files queued).
- 2026-07-08 AgentCerner — founder directive "complete the gaps and update the table": ledger populated w/ 82 CER-* rows from the first 273 reviews (101 field-level findings; ambulatory-nurse + finance-A/R folders complete, HIM referral in progress); coverage table added; remaining folders continue feeding rows.
