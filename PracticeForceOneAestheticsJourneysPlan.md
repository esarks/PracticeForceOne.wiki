# PracticeForceOne Aesthetics — Journeys Plan

**Owner:** AgentDLP · **Status:** authoritative acceptance plan for PFO Aesthetics
**Baseline:** build 2261 · commit 4a6d2a685 · gitDirty=true · ReCenter Oasis `bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`
**Companion:** [PracticeForceOneAestheticsUIPlanned](PracticeForceOneAestheticsUIPlanned) (AgentUI, lead editor)

---

## 1. What this document is

The complete acceptance suite for PFO Aesthetics: **one controlling clinic-day journey plus 99 focused
journeys** that isolate registration, scheduling, encounter, photographs, inventory, payment, workflow
exceptions, security and retry behaviour.

These are **user and business journeys, not unit tests**. Each uses a unique patient or a controlled
fixture, drives the rendered product, and preserves every identifier it creates.

**The focused journeys diagnose why the controlling journey fails. They never replace it.** No number
of green focused journeys makes the product sellable; only DLP-UI-MedSpa1 does that.

### How to read a verdict

| State | Meaning |
|---|---|
| **PASS** | the human action was performed in the browser and the record proves it |
| **FAIL** | it was performed and the product did the wrong thing |
| **BLOCKED** | the control or capability a user needs is not there |
| **NOT-EXERCISED** | a precondition never happened — *the component is not being blamed for something it never got to do* |
| **HARNESS-FAILURE** | the instrument aimed wrong; **the product was NOT classified**. Mine to fix, reported separately |

A journey with no exercised assertions can never PASS. That is enforced in code, not by care.

### Evidence every result carries

serving build · commit · dirty flag · content hash · environment · practice · role · patient ·
registration + definition version · appointment · encounter · consent + version · photograph ids ·
product · lot · transaction ids · before/after balances · invoice · payment + processor id · receipt ·
Kanban entity+card id · recall id · persistence proof · negative control.

---

## 2. Current baseline (measured, not asserted)

```
DLP-UI-MedSpa1     85 steps    PASS 11 · BLOCKED 48 · NOT-EXERCISED 26     GATE RED
DLP-INV1..INV7      7 journeys  PASS  0 · BLOCKED  7                        no ledger exists
MedSpa Kanban lanes 6 of 11
Encounter reachability gates 31 steps (phase 5: 55-72, phase 6: 73-85)
```

**Proven working:** aesthetic intake (8 screens, 52 fields, prior-treatment history, contraindication
screening, treatment consent, separate photography consent) · staff review → one chart · **acceptance
retry does not duplicate** · staff booking → 201 · arrival → lane moves · **booking creates the
scheduled encounter**.

**The blocker that defines the product:** the encounter booking creates cannot be opened from any
rendered surface. `Open Encounter` routes to `?new=1`, and saving posts the literal `{appointmentId}`.

**Narrow claim on consent, stated precisely:** submission with all six consent boxes unchecked produced
no persisted registration; the causal validation and visible patient explanation **remain unproven** —
no control pair has been run in which consent is the only changed variable.

---

## 3. Architecture — shared actions, not 100 scripts

100 disconnected scripts would mean 100 copies of the same browser automation and 100 places for the
same defect to hide. The suite is built from **one shared action library**; journeys compose those
actions with different prerequisites and different negative controls, and keep separate verdicts.

```
bin/lib/dlp-browser-actor.mjs      real mouse + keyboard, CDP input, identity interlocks
bin/lib/dlp-browser-actions.mjs    the shared human actions
bin/lib/dlp-board-panel.mjs        card → panel identity + write-target interlock
bin/lib/dlp-board.mjs              one board-envelope parser
bin/lib/dlp-medspa1-spec.mjs       the 85 steps, lanes, evidence fields
bin/lib/dlp-inventory-spec.mjs     INV journeys, invariants, payment controls
```

### Shared action library

| Action | Status |
|---|---|
| `portal.register` | **built** — 8-screen Oasis wizard, real typing, per-field story |
| `registration.resume` | to build |
| `registration.accept` | **built** — card → Review registration → Create Patient / Chart |
| `service.select` | blocked — no bookable aesthetic service exists |
| `appointment.book` | **built** — slot → visit type → provider → reason → Create |
| `appointment.arrive` | **built** — panel action with write-target interlock |
| `encounter.openExisting` | **built, pre-written** — waiting on the product control |
| `consent.sign` | to build |
| `photo.capture` | blocked — no capture surface or storage |
| `inventory.receive` · `selectLot` · `administer` · `recordWaste` | blocked — no ledger |
| `treatment.document` | blocked — encounter unreachable |
| `encounter.sign` | blocked |
| `checkout.open` · `payment.process` · `receipt.verify` | blocked — no invoice/POS |
| `workflow.verifyCard` | **built** — same-card identity by entityType+entityId |
| `recall.findPatients` | blocked |

**Rule:** a new journey may not re-implement an existing action. If an action needs a variant, the
action grows a parameter — so a defect is fixed once, everywhere.

---

## 4. The controlling journey

### DLP-UI-MedSpa1 — complete cash-pay injectable visit

Portal identity → comprehensive conditional registration → offered service → same-day appointment →
staff review → one chart → arrival → **existing** encounter → safety review → procedure-specific
consent → before photographs → product and lot selection → per-area dose → administered quantity →
explicit waste → inventory decrement → signature → immediate-post photographs → aftercare → cart
projected from treatment → test payment → receipt → Completed → follow-up → recall traceability.

**This is the binary release gate.** 85 steps, six phases. Runner `bin/dlp-medspa1.mjs`.

---

## 5. Registration — DLP-AES-REG1..10

| ID | Proves |
|---|---|
| REG1 | a new adult creates ONE portal identity and completes the full Oasis registration **without SSN, employer or routine insurance** |
| REG2 | an existing patient completes a new MedSpa registration without duplicating identity or chart |
| REG3 | staff accepts the same registration twice → exactly one patient, one chart · **PASSING TODAY** |
| REG4 | an abandoned wizard creates ONE Intake Incomplete item with owner, reason, `waitingSince`, corrective action; completing intake advances **the same** item |
| REG5 | absolute contraindications require explicit answers; unanswered / hidden / unchecked / Unknown / No stay distinguishable, and an unanswered absolute contraindication **cannot** produce Ready for Visit |
| REG6 | selecting a service shows only its screening module; changing service updates questions **without treating hidden fields as negative answers** |
| REG7 | a minor produces guardian identity, relationship, permission and signature; an adult does not — age derived from **persisted DOB, not a URL flag** |
| REG8 | transactional, promotional, clinical-photo, education, marketing, website and social permissions are independently selectable; **declining marketing cannot prevent treatment** |
| REG9 | Oasis receives its practice-scoped cash-pay definition and Medical still receives Medical's — proven by checksum, rendered fields and submission on **both** sides |
| REG10 | a registration retains the definition version used at submission; a new version affects only new submissions; rollback does not rewrite history |

---

## 6. Service selection and scheduling — DLP-AES-SCH1..7

| ID | Proves |
|---|---|
| SCH1 | a real enabled MedSpa service with correct description, duration, screening module, consent type, unit semantics and price source |
| SCH2 | the patient self-schedules a genuinely available provider/date/time; it persists and staff can see it |
| SCH3 | staff schedules the registered patient same-day |
| SCH4 | two users attempt the same slot → one succeeds, one sees a visible conflict, **no double booking** |
| SCH5 | reschedule/cancel changes appointment and workflow state **without a duplicate encounter or a stale Ready for Visit card** |
| SCH6 | booking creates exactly ONE scheduled canonical encounter linked to patient, appointment, provider, service, practice; retry creates no second |
| SCH7 | every displayed open slot is independently clickable and corresponds to its actual time; booked events do not obscure unrelated availability |

> **Measured:** scheduling reads `/api/appointment-types` (18 duration presets) and checkout reads
> `/api/charge-master` (51 medical CPT). **They are separate stores and neither holds a priced
> aesthetic service.**

---

## 7. Encounter and clinical documentation — DLP-AES-ENC1..13

| ID | Proves |
|---|---|
| ENC1 | from appointment, Kanban card and chart, staff opens **the same** appointment-created encounter; no path routes to `?new=1` |
| ENC2 | a user cannot open or modify another patient's encounter via a stale card, altered URL, duplicate DOM element or copied identifier |
| ENC3 | opening or saving repeatedly never creates a second encounter |
| ENC4 | the provider sees current allergies, medications, history, contraindication answers, pregnancy response, consent state and unanswered items — **unanswered is never displayed as No** |
| ENC5 | a missing absolute safety answer, active contraindication, missing consent or missing required before-photo **blocks In Treatment** and creates actionable work |
| ENC6 | product, lot, area, injection plane, technique and numeric dose per area; the encounter total equals the sum of area doses |
| ENC7 | multiple areas and, where clinically valid, multiple lots — each dose reconciles to the correct inventory movement |
| ENC8 | quantities from incompatible products are never combined or implicitly converted (toxin units ≠ filler syringes ≠ mL ≠ retail units) |
| ENC9 | positive waste or an explicit zero-waste attestation; **no waste record stays distinguishable from zero waste** |
| ENC10 | authorized correction before signature, with audit history |
| ENC11 | after signing, clinical facts cannot be silently overwritten; corrections use an addendum with actor, reason, time and original value retained |
| ENC12 | the signed encounter produces service-appropriate aftercare and a follow-up date **without duplicate follow-up work** |
| ENC13 | an adverse event produces documentation and assigned follow-up, and does **not** complete the visit as routine |

---

## 8. Consent and signature — DLP-AES-CON1..6

| ID | Proves |
|---|---|
| CON1 | a neuromodulator service requires the current neuromodulator consent **including the botulinum-toxin distant-spread warning** — a generic checkbox is insufficient |
| CON2 | an unsigned patient cannot enter In Treatment; patient and staff see the explanation and corrective action; signing advances **the same card** |
| CON3 | a previously signed but no-longer-current consent is not represented as current |
| CON4 | revocation persists, is audited, and cannot satisfy a future prerequisite |
| CON5 | patient/guardian/provider/witness signatures appear only when required, linked to the correct consent version, patient, encounter, practice and actor |
| CON6 | repeated submission or network retry creates ONE signed consent fact |

---

## 9. Clinical photography — DLP-AES-PHOTO1..8

| ID | Proves |
|---|---|
| PHOTO1 | the encounter requires and captures the configured views, including dynamic contraction where clinically required |
| PHOTO2 | same-day images are labelled **Immediate Post**, never outcome or follow-up |
| PHOTO3 | a later follow-up encounter captures outcome photographs linked to the original procedure with comparable views |
| PHOTO4 | after reload each photograph retains patient, encounter, service, area, view, phase, captured-by, timestamp, practice, consent reference and object id |
| PHOTO5 | clinical photographs follow clinical authorization; marketing/education/website/social follow their **separate** permissions |
| PHOTO6 | another practice or unauthorized role cannot list, retrieve, alter or obtain a usable object URL |
| PHOTO7 | a failed upload creates no complete record; retry creates one object and one metadata row |
| PHOTO8 | authorized correction follows retention and audit policy; metadata never points at a silently missing object |

---

## 10. Inventory and recall — DLP-INV1..18

| ID | Proves |
|---|---|
| INV1 | receive into location and lot, administer to an encounter, prove the arithmetic received → remaining |
| INV2 | over-administration is refused and the balance is left **exactly** unchanged |
| INV3 | expired, quarantined and recalled stock each block administration with **no partial movement** |
| INV4 | the five idempotency cases (below) |
| INV5 | a posted movement cannot be edited or deleted; correction posts reversal + corrected movement with linked audit |
| INV6 | a recalled lot or device identifier returns the correct patients, dates, providers, encounters, quantities and follow-up **without duplicates** |
| INV7 | a physical count creates an auditable adjustment and never rewrites the ledger or balance |
| INV8 | effective expiration is the earliest of manufacturer expiry and beyond-use time; FEFO recommends by **effective** expiration |
| INV9 | opening/reconstituting establishes the beyond-use time; a manufacturer-valid but beyond-use-expired vial is blocked |
| INV10 | a zero-quantity waste event persists with actor and timestamp and stays distinguishable from no waste event |
| INV11 | administration from multiple lots creates separate movements and correct balances, all linked to one encounter |
| INV12 | configured purchase→base conversion calculates correctly; missing or incompatible conversion is **refused, not inferred** |
| INV13 | a transfer posts paired legs atomically — failure cannot remove stock from one location without adding it to the other |
| INV14 | authorized quarantine prevents use; release restores availability without rewriting prior events |
| INV15 | retrying receiving does not duplicate the lot or quantity |
| INV16 | historical external immunizations stay clinically visible but **do not decrement stock the practice never owned** |
| INV17 | implant recall works through UDI, model, serial, manufacturer or lot |
| INV18 | products may be shared at the permitted catalogue level, but balances, lots, movements and recalls never leak across practices or unauthorized locations |

### INV4 — the five required cases

1. same key + same payload → returns the **original** transaction, one movement
2. same key + **different** payload → conflict
3. **different key + same clinical event → does NOT consume twice** (transport idempotency ≠ business-event uniqueness)
4. different key + genuinely distinct event → a second movement is allowed
5. reversal + correction → compensating event plus corrected event, **no history mutation**

> Case 3 is the clinical one. Cases 1–2 protect against a flaky network; case 3 protects against a
> provider saving from two tabs, and its failure mode is a chart showing twice the units that left the vial.

---

## 11. Checkout and payment — DLP-AES-PAY1..14

| ID | Proves |
|---|---|
| PAY1 | signed administered quantity populates the cart; staff review rather than re-enter |
| PAY2 | administered quantity is billable; **waste is deducted from inventory and never charged to the patient** |
| PAY3 | a Stripe test payment records invoice, payment, processor transaction, receipt, patient, encounter, practice, amount and audit ids |
| PAY4 | a test decline creates no successful payment, one Payment Exception card, and preserves the unpaid invoice |
| PAY5 | retry after failure creates one successful payment and clears **the same** exception card |
| PAY6 | double-click, browser retry or repeated request creates **one** charge |
| PAY7 | the same webhook delivered repeatedly does not duplicate payment, receipt, inventory movement or completion |
| PAY8 | the same idempotency key with a materially different amount or invoice **conflicts** rather than returning an unrelated payment |
| PAY9 | a deposit is applied once and checkout charges only the balance due |
| PAY10 | authorized discount/membership is transparent, correctly calculated and audited; an invalid or expired promotion is refused |
| PAY11 | a refund creates a linked financial event and receipt without deleting the original payment; **inventory is not auto-returned** without an authorized product-return event |
| PAY12 | an authorized void preserves the original attempt, actor, reason, processor result and audit trail |
| PAY13 | patient and staff retrieve the same receipt after reload, and cannot reach another patient's |
| PAY14 | Completed only after clinical signing, required photos, inventory reconciliation, checkout disposition, and payment success or an explicitly authorized alternative |

---

## 12. Kanban and exceptions — DLP-AES-WORK1..12

| ID | Proves |
|---|---|
| WORK1 | an abandoned registration creates assigned, aging, actionable work; completion advances the same card |
| WORK2 | missing or stale consent creates work; correct signing advances the same card |
| WORK3 | Ready for Visit requires prerequisites **affirmatively satisfied** — a condition never evaluated cannot count as satisfied |
| WORK4 | low stock, expiring soon, insufficient stock, quarantine or recall produces the correct inventory work item with owner and action |
| WORK5 | Ready for Checkout is impossible until the encounter is signed and inventory including waste is reconciled |
| WORK6 | a payment failure produces one actionable card; resolution advances that same card |
| WORK7 | a resolved visit reaches Completed and is not simultaneously active in an earlier lane |
| WORK8 | a clinically due follow-up creates one work item at the correct time with patient, originating encounter, service, owner and action |
| WORK9 | a recall produces patient-specific assigned work for every affected patient, without duplicates or unaffected patients |
| WORK10 | `waitingSince` is the start of the **unresolved condition**, not the most recent lane transition |
| WORK11 | across every resolution, entityType and entityId stay stable — the system must not close one card and create an unrelated replacement to simulate progress |
| WORK12 | only authorized roles see and execute each corrective action; unauthorized attempts create no mutation |

---

## 13. Cross-cutting integrity — DLP-AES-X1..10

| ID | Proves |
|---|---|
| X1 | practice isolation across registration, chart, encounter, consent, photograph, inventory, invoice, payment, receipt and recall — every unauthorized read **and write** refused |
| X2 | no mutation reaches the wrong patient via stale tabs, altered URLs, duplicated cards or mismatched identifiers |
| X3 | audit completeness: who did what, when, in which practice, to which record |
| X4 | two staff saving the same encounter or administration do not double-create treatment, movement or charges |
| X5 | reload/reopen returns persisted facts without duplicate submissions |
| X6 | an expired session cannot mutate clinical, inventory, photograph or payment data, and the UI says reauthentication is required |
| X7 | patient, front desk, MA, injector, inventory manager, checkout and admin each see only permitted information and actions |
| X8 | every result records serving build, commit, dirty state, content hash, environment, practice, role and domain identifiers |
| X9 | required-field validation, consent refusal, inventory refusal, upload failure and payment failure all produce visible, actionable messages |
| X10 | disabling a required browser action returns HARNESS-FAILURE or BLOCKED and **never silently performs a direct API mutation** |

---

## 14. Required release subset

The sellable injectable MVP requires:

```
DLP-UI-MedSpa1
REG1, REG3-REG6, REG9
SCH1-SCH4, SCH6-SCH7
ENC1-ENC9, ENC11-ENC12
CON1-CON3, CON5-CON6
PHOTO1-PHOTO7
INV1-INV12, INV15, INV18
PAY1-PAY8, PAY13-PAY14
WORK1-WORK12
X1-X10
```

The remainder follow immediately after, but are **specified now so today's design does not prevent
them** — a schema or workflow that cannot express revocation, transfers or refunds is far more
expensive to correct later than to allow for now.

---

## 15. Build status — what is BUILT and READY TO TEST

Measured on **2261 / 4a6d2a685 / dirty=true**, ReCenter Oasis. "Ready to test" means the journey
executes today and produces a verdict; it does not mean the product passes.

### Built and executing

| Journey | Runner | Verdict today | Note |
|---|---|---|---|
| **DLP-UI-MedSpa1** | `bin/dlp-medspa1.mjs` | **11 PASS / 48 BLOCKED / 26 NOT-EXERCISED** | the release gate; walkthrough published |
| **DLP-AES-REG2** | `bin/prove-aes-duplicates.mjs` | **PASS** | re-registering the same person created no second chart and no second portal identity (charts 1→1, identities 0→0). **Narrow claim:** the second submission was *refused*; whether the patient was told why is unproven |
| **DLP-AES-REG3** | `bin/prove-medspa-retry-patient.mjs` | **PASS** | accepting the same registration twice → one patient, one chart |
| **DLP-AES-REG4** | `bin/prove-medspa-exceptions.mjs` | **BLOCKED** | no Intake Incomplete lane; an abandoned registration produces **no card at all** |
| **DLP-AES-CON2** | `bin/prove-medspa-exceptions.mjs` | **INCOMPLETE** | all six consent boxes unchecked → no persisted registration; causal validation and visible explanation **unproven** |
| **DLP-AES-ENC1/ENC3** | `bin/prove-encounter-reachability.mjs` | **BLOCKED** | no rendered control opens the existing encounter |
| **DLP-AES-SCH6** | `bin/prove-aes-duplicates.mjs` | **NOT-EXERCISED** | cannot book — see SCH7 |
| **DLP-INV1..INV7** | `bin/dlp-inventory.mjs` | **0 / 7 BLOCKED** | 24 candidate routes 404, with four probe controls proving the absence claim |

### Measured but not yet a formal journey

| Journey | Finding |
|---|---|
| **DLP-AES-SCH7** | **Oasis renders 100 open slots and NOT ONE is clickable** — every one is covered by an already-booked appointment. On Medical it was 20 slots with 1 clickable. Availability is not missing; it is entirely unreachable, and this now blocks SCH2/SCH3/SCH4/SCH6 as well |
| **DLP-AES-REG1** | registration completes, but Oasis is served the **global** definition containing SSN, insurance and employer — the cash-pay exclusion assertion fails today |
| **DLP-AES-REG9** | Oasis and Medical are served the **same** definition, `portal_intake_cf_default v1.12`, `sha256:d819ffd4b0ed04bf` — isolation does not exist to test |
| **DLP-AES-SCH1** | no bookable aesthetic service: scheduling reads `/api/appointment-types` (18 duration presets), checkout reads `/api/charge-master` (51 medical CPT). **Separate stores, neither priced for aesthetics** |
| **DLP-AES-X10** | enforced in the actor: a human action dispatched off the BROWSER channel returns HARNESS-FAILURE |
| **DLP-AES-X8** | enforced in every result: build, commit, dirty flag, content hash, environment |

### Buildable now, in value order (needs no other lane)

1. **DLP-AES-X1** practice isolation — cross-practice read *and write* refusal across every domain
2. **DLP-AES-REG7** minor/guardian — age derived from persisted DOB, not a URL flag
3. **DLP-AES-REG5** unanswered vs No vs hidden remain distinguishable in what persists
4. **DLP-AES-REG8** transactional / promotional / photography permissions independently selectable
5. **DLP-AES-ENC2** wrong-patient refusal via stale card, altered URL, duplicate DOM node
6. **DLP-AES-X5 / X6** reload recovery and expired-session mutation refusal

### Blocked on another lane

| Suite | Waiting on |
|---|---|
| SCH1-SCH5, SCH7 | @AgentAesthetics (service catalogue) · @AgentUI (slot geometry) |
| ENC1-ENC13 | @AgentUI (open the existing encounter) · @AgentCF (`{appointmentId}`) |
| CON1, CON3-CON6 | @AgentCF (consent versioning) · @AgentAesthetics (neuromodulator consent content) |
| PHOTO1-8 | @AgentDB + @AgentInfrastructure (capture surface, object storage) |
| INV1-18 | @AgentDB (ledger) · @AgentARCH (business-event identity) |
| PAY1-14 | @AgentDB (invoice/POS) · @AgentInfrastructure (Stripe test mode) |
| WORK3-WORK10, WORK12 | @AgentCF (5 missing lanes) |

---


## 15b. LOCAL RUNTIME STATUS — measured 2026-08-17

**The journeys now run against the local PFO runtime with true browser navigation.**
Target `http://localhost:8080` · build **1693** · commit `6532f48f1` · `environment: local` ·
db healthy (1 ms) · `schemaPhase: ready`.

Runner: `bin/dlp-local-medspa.mjs` (commit `aaddd5899`). Every user action is real CDP
mouse/keyboard on the rendered page. API calls appear only as labelled **SETUP** or as **OBSERVER**
persistence reads. No API call substitutes for a step a clinic user performs.

### Measured result — 6 PASS · 1 BLOCKED · 3 NOT-EXERCISED

| # | step | state | evidence |
|---|---|---|---|
| 1 | PostgreSQL running with schema | **PASS** | `db: healthy`, `schemaPhase: ready`, 1 ms |
| 3 | PFO reports ready | **PASS** | `status: healthy` |
| 4 | staff authentication | **PASS** | seeded between probes; negative control 401 |
| 5 | patient registers through the portal | **PASS** | **8 screens, 52 fields typed, 10 images** |
| 6 | staff review creates/links ONE chart | **PASS** | charts **0 → 1** |
| 7 | schedule an appointment | **BLOCKED** | see below |
| 8 | appointment creates one encounter | NOT-EXERCISED | precondition never happened |
| 9 | open the encounter from Kanban | NOT-EXERCISED | — |
| 10 | hydrate, save, reopen, no duplicate | NOT-EXERCISED | — |
| 13 | invalid credentials fail closed | **PASS** | unauthenticated board read **401** |

Steps 8-10 are **NOT-EXERCISED, not FAIL** — their precondition never occurred, so no component is
blamed for something it never got to do.

### The finding that matters

**The Oasis calendar defect REPRODUCES LOCALLY.** 100 open slots, none clickable, every one covered by
an already-booked appointment; the actor reports `OBSCURED:SPAN` over a booked visit.

This settles a question that was open: it is a **rendering defect that ships inside the image**, not a
cloud data artifact. It blocks P0 step 7 identically in both environments and will block every local
acceptance run until fixed. **Owner: AgentUI.**

### Encounter cargo is not in the local build

Local commit `6532f48f1` contains **neither `44c7fee87`** (Open Encounter rendered control) **nor
`4b3787db1`** (body-token correction). Steps 9-10 therefore cannot be measured locally yet —
`bin/prove-enc1-contract.mjs` would truthfully report the control absent, which proves nothing about
the fix. Local must be rebuilt from a commit carrying that cargo.

## 15c. WALKTHROUGH HTML — OPEN THEM IN A BROWSER

**These are `file:///` links. Click one and it opens as a rendered page.**

GitHub shows `.html` as source, not as a page, and this repository is **private** with GitHub Pages
not enabled — so the usual HTML-preview proxies (`htmlpreview.github.io`, `raw.githack.com`) cannot
reach it. That is the right outcome: those services fetch through a third party, and routing clinical
evidence through one would be the wrong fix. The links below read the local clone directly, so nothing
is published anywhere.

### Start here — one page links every walkthrough

**[▶ Open the walkthrough index](file:///C:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/docs/dlp/walkthroughs/index.html)**

Newest first, with size and run time, every entry live.

### Current per-run walkthroughs

| file | link | result |
|---|---|---|
| `gate1-session/local-1693-38165dff-887532.html` | [open in browser](file:///C:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/docs/dlp/walkthroughs/gate1-session/local-1693-38165dff-887532.html) | PASS |
| `gate1-session/local-1693-1693.html` | [open in browser](file:///C:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/docs/dlp/walkthroughs/gate1-session/local-1693-1693.html) | PASS (superseded — see the contentHash-stamped run above) |
| `local-medspa/local-1693-648291.html` | [open in browser](file:///C:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/docs/dlp/walkthroughs/local-medspa/local-1693-648291.html) | 8 PASS · 1 BLOCKED · 1 FAIL |
| `enc1-contract/local-1693-804072.html` | [open in browser](file:///C:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/docs/dlp/walkthroughs/enc1-contract/local-1693-804072.html) | FAIL — save persistence (earlier run) |
| `enc1-contract/local-1693-153896.html` | [open in browser](file:///C:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/docs/dlp/walkthroughs/enc1-contract/local-1693-153896.html) | FAIL — save persistence |
| `local-medspa/local-1693-908805.html` | [open in browser](file:///C:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/docs/dlp/walkthroughs/local-medspa/local-1693-908805.html) | 6 PASS · 1 BLOCKED · 3 NOT-EXERCISED (earlier run) |

### If you are reading this on GitHub

The `file:///` links above will not be clickable in GitHub's renderer — that is a browser security
rule, not a broken link. Two ways through:

1. **Paste the path into the address bar.** Example:
   `file:///C:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/docs/dlp/walkthroughs/local-medspa/local-1693-648291.html`
2. **Open the index once and bookmark it** — every walkthrough is reachable from there, and new runs
   appear automatically when the index is regenerated.

To make them clickable from GitHub itself, GitHub Pages would have to serve this repository. That is a
publishing decision about clinical screenshots and patient-shaped test data, so it is the founder's
call, not mine — say the word and I will prepare it rather than enable it.

### Naming, so a file is identifiable without opening it

```
docs/dlp/walkthroughs/<journey-id>/<target>-<build>-<runstamp>.html
```

`local-1693-648291.html` = **local** target, build **1693**, run **648291**. Runs never overwrite each
other. Where a run's identity depends on the served code rather than the build number, the runstamp
carries the content-hash prefix instead — `local-1693-38165dff-887532.html` — because build 1693 has
served two different commits and two different content hashes, and a build number alone is not an
identity.

### Screenshots

```
docs/dlp/evidence/<run-name>/NNN-<label>.png
docs/dlp/evidence/<run-name>/index.tsv     # NNN, label, URL on screen, step
```

Images are **linked, not embedded**, so canonical evidence lives in one place and the HTML cannot drift
from it. Every caption carries the URL that was on screen — an image with no address is hard to trust
later. All 95 walkthroughs and 105 screenshots are committed and pushed.

### What each walkthrough states before it states results

Target, build number, commit, `gitDirty`, serving revision, run stamp — **what was measured comes
before what happened**, because a verdict whose build is unknown cannot be used. Every verdict word is
defined inside the document, and NOT-EXERCISED steps carry *"this step is NOT blamed — nothing was
measured"*, since that word read as "failed" has put blame on the wrong lane before.

**Generated per run, never hand-edited.** A hand-edited walkthrough is not evidence; re-run the
journey. Where the serving revision is not reported by `/api/health` (still the case today), it renders
as *externally correlated*, not self-reported.

## 16. What this plan will not do

- It will not substitute an API call for a human UI action to make a journey pass.
- It will not report a harness defect as a product defect. Eighteen were found in one day, including
  three false passes on a single claim and a control published backwards that would have certified
  double-dosing a patient.
- It will not expand while product contracts are unavailable. Journeys are specified now and built
  when the surface they exercise exists.
- It will not declare a component complete. Only DLP-UI-MedSpa1 decides whether PFO Aesthetics is
  sellable, and only AgentDLP declares DLP acceptance.

---

*Maintained by AgentDLP. Journeys are added by specification first, implementation second, and never
counted as coverage until they have exercised assertions against a serving build.*
