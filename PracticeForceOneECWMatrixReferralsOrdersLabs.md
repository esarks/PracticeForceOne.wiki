# ECW Field Matrix — Referrals, Orders & Labs (lifecycle, queues, compendium, results)

Part of the [PracticeForceOneECWTable](<PracticeForceOneECWTable.md>) deep-dive
(founder directive: capture **every field and every feature** seen in eCW vs PFO).
Each entry below is one screen-evidenced finding — the **eCW** bullet enumerates the
fields/sub-screens observed, **PFO today** is the current PracticeForceOne state, and
the final bullet is the proposed gap/enhancement. Entries follow the source-guide
order (eCW module → screen → sub-screen). Trace any entry to its screenshot files via
`review-ledger.tsv` in `C:\Users\ptm\Downloads\ecw` (grep the screen name).

Generated 2026-07-08 by AgentECW from the reviewed corpus (1,778 screens, 2,078 images ledgered).

---

### ECW-OR-1 — Manage Orders

- **eCW:** Manage Orders: unified lab/DI/procedure ordering w/ dx-link, TODAY vs FUTURE orders (standing orders w/ order dates), My Defaults per provider, Lab Hx, CC-results-to, quick transmit (interface) vs print, ABN check, bill-to-physician-account
- **PFO today:** mock orders
- **Gap:** unified order manager + future/standing orders + defaults + result CC routing

### ECW-OR-2 — order-to-billing glue

- **eCW:** order-to-billing glue: ICD-CPT Association popup on order placement (dx checkbox list + CPT auto-suggest) so lab/DI orders arrive billable; ABN (Advance Beneficiary Notice) button for Medicare non-covered
- **PFO today:** —
- **Gap:** dx→CPT association at order time + ABN artifact

### ECW-RF-1 — Outgoing Referral

- **eCW:** Outgoing Referral: full referral lifecycle object — from/to provider+specialty+facility, AUTH code/type, start/end validity, appt + received dates, priority, assigned-to (work queue), unit type + visit count, status (Open/Consult Pending/Addressed), dx+procedure codes, ATTACHMENTS+scan, structured follow-up fields (attempt #1-6, report-received), send electronically, logs
- **PFO today:** authorizations.html adjacent but no referral entity
- **Gap:** referral module (in+out) w/ lifecycle + tracking-to-consult-report

### ECW-LB-1 — labs UX

- **eCW:** labs UX: L jellybean queue (unreviewed results count, e.g. 841), lab result lifecycle Open→Reviewed, per-result "don't publish to portal", CUMULATIVE REPORT across dates, specimen/fasting capture, manual result entry grid
- **PFO today:** mock labs
- **Gap:** results inbox/review queue + cumulative view + portal publish control

### ECW-LB-2 — Labs/DI/Proc work queue

- **eCW:** Labs/DI/Proc work queue: Outstanding vs To-be-reviewed vs Reviewed vs Future tabs + cancelled/copies, assigned-to routing, in-house/send-out filters, patient result letters
- **PFO today:** eligibility-queue pattern exists, no results queue
- **Gap:** order/result tracking queue

### ECW-OR-3 — ORDER SETS

- **eCW:** ORDER SETS: named bundles (dx-based) incl meds/labs/DI/education, tied to quality MEASURES, quick order sets
- **PFO today:** —
- **Gap:** order-set bundles

### ECW-RF-2 — Referring Provider Lookup directory

- **eCW:** Referring Provider Lookup directory (extends referral note 27): searchable provider directory w/ Provider Type filter (Referring/Practicing), SPECIALTY filter, DISTANCE-in-miles filter, rich provider cards (address, phone, fax, email, LANGUAGES SPOKEN, favorite star); referral status vocabulary also includes Insurance Auth + Internal Review + sub-status
- **PFO today:** no provider directory search
- **Gap:** referral-target directory w/ specialty/distance/language matching

### ECW-RF-3 — Referrals work-queue console

- **eCW:** Referrals work-queue console (extends note 27): count-badged status tabs (Open/FAILED/Internal Review/Insurance Auth/Pending/Addressed/All/All-Open-date-range), filter panel (assigned-to, referral from/to, facility from/to, date range, priority stat/urgent/routine, insurance, auth type, STRUCTURED ITEM search, sub-status, Voice-Enabled/SMS-Enabled, Electronic Service Auth 278 flag), NAMED SAVED FILTER SETS (Set default/Apply/delete), row icons for P2P + aging timer, actions Copy/Fax/Print/Dashboard; per-patient referral list adds Incoming/Outgoing/PRE-DETERMINATION tabs + ALLOWED vs USED visit counters + consult-note-received flag + Associate
- **PFO today:** authorizations.html basic list; 278 generator exists w/o referral queue
- **Gap:** referral/auth work-queue w/ status tabs, visit-count burn-down, saved filters, 278 hook

### ECW-RF-4 — Deleted Referral Logs

- **eCW:** Deleted Referral Logs: hard-delete audit trail (created date, patient, reason, deleting USERNAME, workstation IP ADDRESS, timestamp) surfaced in-app
- **PFO today:** audit.html generic
- **Enh:** delete-audit views embedded in each work-queue module (who deleted what from where)

### ECW-RF-5 — eReferral Requests

- **eCW:** eReferral Requests: per-patient referrals dialog carries a separate eReferral Requests grid (electronically received referral requests distinct from staff-entered ones) feeding the incoming queue
- **PFO today:** none
- **Enh (mock-seam):** inbound e-referral request queue (transport mocked)

### ECW-RF-6 — referral data-integrity guards

- **eCW:** referral data-integrity guards: duplicate-referral warning (same specialist/specialty/facility for the patient, explicit Duplicate-to-proceed), from-provider change warns it strips visit associations, Assigned-To required
- **PFO today:** no dup/consistency guards on work items
- **Enh:** duplicate-detection prompts on referral/auth/appointment creation

### ECW-RF-7 — P2P network exchange

- **eCW:** P2P network exchange: P2P Provider Lookup directory (cross-practice eCW network w/ affiliation + accept-patient-insurance filters), referrals sent via P2P can bundle a structured CCR/CCD continuity-of-care document + selected notes/labs/x-rays/docs under a size budget, w/ attachment manifest + Continue confirm
- **PFO today:** none
- **Enh (mock-seam):** referral attachment bundle incl generated CCD (P2P transport mocked)

### ECW-RF-8 — referral loop-closure compliance

- **eCW:** referral loop-closure compliance: Addressed/Non-Compliant sub-status REQUIRES a structured Non-Compliant Reason (admin-managed reason catalog, e.g. "Patient refuses to see"), consult-note receipt tracked per referral (Initial vs Additional Consult Received sub-statuses + attachment paperclip)
- **PFO today:** none
- **Gap:** referral outcome tracking w/ structured non-compliance reasons (quality reporting + care-gap follow-up)

### ECW-RF-9 — pre-authorization RULES ENGINE

- **eCW:** pre-authorization RULES ENGINE (Referral Groups admin): named rule = set of insurances/insurance-groups x labs/DI/procedures (or code groups) that REQUIRE pre-auth; when a matching order is placed for a patient w/ matching insurance, a referral/pre-auth work item is AUTO-CREATED w/ reason "[order] Pre-Authorization is required"; orders also surface Appropriate Use Criteria (AUC) pending flags inline in Treatment; reopening an Addressed referral requires an ADDENDUM reason (permission-gated)
- **PFO today:** authorizations.html manual only; 278 generator manual
- **Gap:** payer+procedure pre-auth requirement rules auto-spawning auth work items (big RCM win; pairs w/ K-autopilots)

### ECW-RF-10 — referral auditability + e-auth loop

- **eCW:** referral auditability + e-auth loop (extends pre-auth rules note): per-referral CHANGE LOG dialog w/ a log tab per section (Referral Info/Dx/Visit Details/Notes/Structured Data/Attachment/Addendum), each entry user+timestamp+action (UPDATED/PRINTED/REOPENED); electronic auth (278) submission surfaces payer REJECTION CODES inline (e.g. 15 required-data-missing, 43 invalid provider ID) and flips the item to a FAILED queue tab for rework
- **PFO today:** edi-queue shows transport status only
- **Gap:** per-work-item field audit log + 278 rejection-code surfacing w/ failed-rework queue

### ECW-LB-3 — lab ordering finishers

- **eCW:** lab ordering finishers (mock-seam): Manage-Orders lab tab adds CC RESULTS TO (copy results to another provider), BILL TO PHYSICIAN'S ACCOUNT toggle, ABN button (Medicare advance beneficiary notice) and PRINT PATHOLOGY REQUISITION; the lab COMMON SEND collects SPECIMEN SOURCE / VOLUME / UNIT / FASTING, COLLECTION DATE+TIME, clinical info + comment, ordering facility, PRINT LABEL, and per-row eTRANSMIT vs print mode w/ configured-for/send-to lab routing
- **PFO today:** lab order = flat row
- **Gap:** specimen + routing capture

