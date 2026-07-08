# ECW Field Matrix — Documents & Letters (folders, fax lifecycle, letter engine)

Part of the [PracticeForceOneECWTable](<PracticeForceOneECWTable.md>) deep-dive
(founder directive: capture **every field and every feature** seen in eCW vs PFO).
Each entry below is one screen-evidenced finding — the **eCW** bullet enumerates the
fields/sub-screens observed, **PFO today** is the current PracticeForceOne state, and
the final bullet is the proposed gap/enhancement. Entries follow the source-guide
order (eCW module → screen → sub-screen). Trace any entry to its screenshot files via
`review-ledger.tsv` in `C:\Users\ptm\Downloads\ecw` (grep the screen name).

Generated 2026-07-08 by AgentECW from the reviewed corpus (1,778 screens, 2,078 images ledgered).

---

### ECW-DOC-1 — Patient Documents

- **eCW:** Patient Documents: per-patient FOLDER TREE w/ 20+ standard categories (progress notes, labs/EKG/paps, imaging, hospital reports, eligibility docs, Rx refill requests, controlled-substance info, specialty forms, portal box, dental/ophthalmology/social work), scanner integration (duplex/DPI/ADF), OCR, fax inbox routing, multi-doc, description + scanned-by/date audit
- **PFO today:** documents.html flat
- **Gap:** category folder tree + scan/fax/OCR pipeline + per-category forms

### ECW-DOC-2 — document metadata + actions

- **eCW:** document metadata + actions (extends note 14): per-doc Reviewed / Reviewed Doc&Lab / HIGH PRIORITY flags, tag, scanned-by, EXPIRY date (drives expiring-document alerts) + service date, attach-to-referral association; context menu incl Send To, Fax, Move to Category, MOVE TO ANOTHER PATIENT (misfile fix), Association Deletion; plus outbound FAX COMPOSER w/ rich-text cover page, provider-picker to/cc, scheduled send, signature stamp
- **PFO today:** documents.html flat upload list
- **Gap:** document review flags + expiry + misfile-move + outbound fax/send composer (transport mocked)

### ECW-DOC-3 — Review Documents work queue

- **eCW:** Review Documents work queue (extends notes 14/122): practice-wide inbound-document review console w/ Outstanding/Reviewed/All/All-Outstanding count tabs, filters by ASSIGNED-TO provider + scanned-by + facility, bulk actions (View Document / View Worksheet / Delete / REASSIGN TO / mark High Priority), named saved-filter templates
- **PFO today:** no document review workflow
- **Gap:** scanned/inbound document triage queue w/ provider assignment + reassign (front-office daily driver)

### ECW-DOC-4 — document-to-order association + metadata templates

- **eCW:** document-to-order association + metadata templates (extends doc notes): a reviewed document can be ASSOCIATED to a reviewed ORDER (toast confirm; warning if saved unassociated), docs tied to a progress note are move-locked w/ explanatory tooltip, TAG catalog w/ favorites, DOCUMENT DETAIL TEMPLATES (Copy/Merge named metadata templates per category e.g. Lab Docs, Pre Auth Template), AUTO-ASSIGN button routes the doc to the right owner
- **PFO today:** none of this metadata workflow
- **Gap:** order-linked results filing + metadata templates + auto-assignment

### ECW-DOC-5 — document power-tools

- **eCW:** document power-tools (extends doc notes): cross-folder Document SEARCH (name, folder, facility, scanned-by, scan/service/expiry date ranges, tags w/ exact-match + EXCLUDE-tags), DELETED-document recycle view w/ RESTORE DOCUMENT, COMPARE DOCUMENT side-by-side, IMPORT SIGNATURE (stamp provider signature onto a form in the viewer), TAG GROUPS admin (specialty-scoped tag sets driving a tree filter) + personal tag TEMPLATES (private/public, favorite)
- **PFO today:** documents.html has none
- **Gap:** doc search + soft-delete/restore + signature stamping + tag taxonomy

### ECW-DOC-6 — Fax Inbox lifecycle

- **eCW:** Fax Inbox lifecycle (extends note 14): inbox rows w/ sender fax number + CSID search, ADD TO PATIENT routing dialog (patient, ASSIGNED-TO owner, target folder, rename/describe, mark reviewed/high-priority, auto-remove from inbox), Deleted Faxes view w/ AGING-days counter + per-fax Restore + logs, scheduled permanent-purge confirm for aged soft-deletes
- **PFO today:** none
- **Gap:** inbound-fax triage inbox (mock transport) w/ soft-delete lifecycle

### ECW-DOC-7 — fax OUTBOUND lifecycle

- **eCW:** fax OUTBOUND lifecycle (completes the fax-inbox note): D-jellybean dropdown exposes Fax Inbox (web + plug-in, each w/ PARTIAL-fax sub-queue), FAX OUTBOX (per-fax status Logged->Pending->Sending->Completed/FAILED w/ color chips, status-description text, retry via Update/Send, Fax Server console link, Unaddressed filter), FAILED FAXES queue, Add-Page-to-Patient split for multi-page faxes
- **PFO today:** none
- **Gap:** outbound-fax queue w/ retry + failure triage (mock transport)

### ECW-DOC-8 — fax compliance + failure notification

- **eCW:** fax compliance + failure notification (extends fax notes): optional SUPERIMPOSE PATIENT IDENTIFIERS stamps patient name+DOB on every outbound fax page (w/ review-for-obscured-data warning); failed faxes auto-generate an in-app MESSAGE to the sender (fax number, recipient, date) with reply/new-action follow-up
- **PFO today:** no in-app notification plumbing for failed sends
- **Enh:** failure-notice messages into a staff inbox (pairs w/ I3 team-inbox concept)

### ECW-DOC-9 — digital fax ROUTING RULES + doc portal publish

- **eCW:** digital fax ROUTING RULES + doc portal publish (closes the documents guide): Digital Fax Inbox Routing rule table (receiver provider/staff + receiver fax number + assigned fax number + sender name/fax + leave-copy flag + send TSID/CSID + target Patient Document Category + enable toggle, w/ section-locked-for-editing concurrency guard); Document Details carries a "Review & Publish To Portal" flag; printing a doc prompts Add / Do-NOT-Add patient identifiers
- **PFO today:** none
- **Gap:** rule-based inbound-document routing + per-doc portal publish flag

### ECW-DOC-10 — per-category document EXPIRATION policy

- **eCW:** per-category document EXPIRATION policy (extends doc-expiry note): Document Management admin defines categories + Configure Expiration Document grid (category, parent category, EXPIRE IN MONTHS) driving automatic expiry on filed docs
- **PFO today:** none
- **Gap:** category-level doc-expiry policy feeding the appointment Document Verification panel

### ECW-LT-1 — Letter Templates console

- **eCW:** Letter Templates console (extends Letter Designer note): categorized practice template LIBRARY (Form/* — consult request, DOT physical, employee injury, payment plan, physician's order, pre-op eval, psychiatric referral, student inhaler auth...) w/ per-template favorites + edit, MS WORD viewer toggle, Letter Designer + Update Template buttons, generated letter saves into a chosen Patient Documents folder
- **PFO today:** none
- **Gap:** letter template library w/ chart filing

### ECW-LT-2 — letter EXECUTION surfaces

- **eCW:** letter EXECUTION surfaces (extends letter-library note): per-patient Letters launcher from the Hub and from the SCHEDULE right-click menu (QuickLetter-PDF / QuickLetter-Word / Letters-Web / Letters-Plug-in), letter picker shows the practice library incl a guarantor DUNNING SERIES (First/Second/Final guarantor, No-Insurance, Outstanding Balance, Insufficient Funds), missed-appointment, flu-shot + immunization-due reminders, tests-due; recall cohorts EXPORT to TXT/CSV; every outreach lands in per-patient COMMUNICATION LOGS w/ modality tabs (Email/Portal/Voice/Text-SMS/h2h) + status; schedule context menu also prints ENCOUNTER FORM (3 modes) + appointment card
- **PFO today:** statements only, no letters engine or communication log
- **Gap:** patient-letter execution + dunning series + communication log

### ECW-LT-3 — letter lifecycle

- **eCW:** letter lifecycle (completes letters set): generated letters open in DRAFT MODE w/ annotation toolbar, save into a chosen chart folder w/ rename + ASSIGN-TO routing (drops into the assignee's Review Documents queue; editable-field letters must be completed from the outstanding queue), print/fax from the same dialog, and every letter carries a LETTER LOG (created-as-draft/viewed/printed w/ user+timestamp)
- **PFO today:** none
- **Gap:** letter draft->assign->finalize workflow w/ audit

### ECW-DOC-11 — CONSULT NOTES generator

- **eCW:** CONSULT NOTES generator (mock-seam fax): from a note, build a CONSULT REPORT (specialist->referrer) or CONSULT REQUEST (PCP->specialist, + PREOP CONSULTATION variant) — pick NOTE SECTIONS to include (CC/HPI/meds/history/allergies/hospitalization/treatment...), note style, INCLUDE COVER LETTER auto-drafts a personalized referral letter ("Thank you for evaluating \<patient>... enclosing the note") w/ provider signature, editable in the fax preview + schedulable send; note PRINT menu fans out per module (Print Rx / Orders / Labs / DI / Procedures / Visit Summary / Rx+Orders+Summary / Consult Notes via HTML or Letters / Vision Rx)
- **PFO today:** none
- **Gap:** consult-letter generation from note content

