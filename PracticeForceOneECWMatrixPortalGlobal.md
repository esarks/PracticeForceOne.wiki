# ECW Field Matrix — Portal & Global chrome (activation, proxy, PHR, app-wide behaviors)

Part of the [PracticeForceOneECWTable](<PracticeForceOneECWTable.md>) deep-dive
(founder directive: capture **every field and every feature** seen in eCW vs PFO).
Each entry below is one screen-evidenced finding — the **eCW** bullet enumerates the
fields/sub-screens observed, **PFO today** is the current PracticeForceOne state, and
the final bullet is the proposed gap/enhancement. Entries follow the source-guide
order (eCW module → screen → sub-screen). Trace any entry to its screenshot files via
`review-ledger.tsv` in `C:\Users\ptm\Downloads\ecw` (grep the screen name).

Generated 2026-07-08 by AgentECW from the reviewed corpus (1,778 screens, 2,078 images ledgered).

---

### ECW-GL-1 — chrome on every screen

- **eCW:** chrome on every screen: top menubar (File Patient Schedule EMR Billing Reports Fax ePayment Tools...) + JELLYBEAN queue counters (P E S O D R T L M w/ live counts) + left module icon rail (Claims/Payments/ERA/Claim Status/Refunds/Accounts Lookup/Batches)
- **PFO today:** page-by-page nav, no persistent global queue counters
- **Gap:** global work-queue jellybean bar + consistent module rail

### ECW-PT-1 — portal

- **eCW:** portal: statements (current/past) + referrals + PHR request/view/share + visit summaries + ask-doctor Qs + intake forms
- **PFO today:** portal: appointments/check-in/intake/follow-up
- **Gap:** portal statements + results/records release + messaging center

### ECW-PT-2 — portal ACTIVATION flow

- **eCW:** portal ACTIVATION flow: emailed invite -> intended-recipient HIPAA attestation -> identity challenge (DOB OR phone, one-of) -> credential+security-question setup -> T&C consent gate; recovery = forgot password / forgot USERNAME / RESEND ACTIVATION
- **PFO today:** portal register/confirm-email + forgot-password only
- **Gap:** staff-initiated invite w/ identity-challenge activation + T&C consent capture + resend-activation recovery

### ECW-PT-3 — portal home

- **eCW:** portal home: card dashboard (Appointments/Messages/Medical Records/Rx/Labs/Statements w/ counts) + nav incl Refill Request, Referral Request, Ask Doctor, Circle of Care, Education, TRACKERS; LINKED FAMILY ACCOUNTS (Add Family Member proxy access)
- **PFO today:** portal: page list, no dashboard
- **Gap:** portal dashboard cards + refill/referral request flows + proxy/family linking

### ECW-PT-4 — PHR render

- **eCW:** PHR render: patient-requested, DATE-RANGED consolidated health record page (C-CDA style) — patient details, race/ethnicity/language, CARE TEAM list, problems w/ ICD-10 + SNOMED + status, allergies, encounters w/ dx, immunizations w/ route/status, social history incl questionnaire answers (CRAFFT)
- **PFO today:** no record release view
- **Gap:** patient-facing consolidated record view/download (info-blocking compliance)

### ECW-PT-5 — Portal Settings admin console

- **eCW:** Portal Settings admin console: staff-side portal config tabs (Message/E-mail Message/Appointment/Labs/Form(Ques&Imm)/Menu/Consent Form/Welcome Message/New Pt Registration) incl per-field Display + Mandatory checkboxes for the portal registration form; portal-submitted registrations reviewed via New Patient Registration Information dialog w/ one-click Import New Patient Info
- **PFO today:** portal pages hard-coded, intake writes direct
- **Gap:** portal content/field configuration console + staff review-import queue for new-patient registrations (pairs w/ note 66 field-level reconciliation)

### ECW-GL-2 — Favorites

- **eCW:** Favorites: any menu item can be starred into a per-user FAVORITES band at the top of the nav; Practice flyout also lists provider quick-links (jump straight to a provider schedule)
- **PFO today:** fixed nav for all users
- **Enh:** per-user favorites/pinning (belongs to the per-user preferences engine gap)

### ECW-GL-3 — pessimistic RECORD LOCKING

- **eCW:** pessimistic RECORD LOCKING: opening a section another user is editing pops "This section is currently locked for access by \<user>" and blocks entry (seen on Patient Information)
- **PFO today:** last-write-wins
- **Gap:** concurrent-edit locking (or at least conflict detection) on patient demographics + shared entities

### ECW-PT-6 — Patient Communication Settings depth

- **eCW:** Patient Communication Settings depth (extends web-enable note 62): VOICE reminders + TEXT reminders each independently enabled w/ LANGUAGE (English/Spanish), preferred phone line, and preferred TIME-OF-DAY; h2h enrollment status; per-type reminder checklist (appointments, lab results, health maintenance, Rx confirmation, general) + "patient OPTS OUT of all practice communication" master switch + SEND MESSAGE NOW + communications Log; PATIENT REGISTRY SETTINGS dialog = registry-enabled w/ date, INACTIVE PATIENT (EMR-wide deactivation), EXCLUDE FROM REGISTRY SEARCH, and PROGRAMS membership list
- **PFO today:** no per-channel comm prefs or program membership
- **Gap:** communication preference engine + patient program/registry flags

