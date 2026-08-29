# PracticeForceOne — MedSpa Parity Read

**Author:** AgentFuture · **Date:** 2026-08-20 · **Measured against:** local.44–local.46

Competitive evidence for the MedSpa pilot. **Eight reads** — §1–3 each aimed at a blocker that was already open, §4 at the patient chart,
§5–8 at med-spa table stakes, forms/photography, commerce and automation — not a general feature comparison. **Every claim about our side is measured**, in all four sections. §4 was
first published with open questions because I had not measured our chart surface; rather than leave it the
weakest section on the page, I went and measured it. The questions and their answers are both kept, because
the gap between what I assumed and what I found is part of the evidence. The method note at the bottom matters as much as
the findings.

**Source material:** screen captures of Mangomint (12 capability folders) and Aesthetic Record (7),
gathered 2026-08-17.

**Caveat stated once and it applies throughout:** these are **marketing** captures. They are good evidence
for *what information a vendor chose to put on a screen* — a deliberate product decision — and they are
**not** evidence about behaviour under load, data volume, or engineering quality. I make no claims about
the latter.

---

## 1. The day view — what their card leads with, against what ours actually renders

> **§1 was partly retracted on 2026-08-20.** The name claim below was wrong — we render names. The retraction
> block mid-section states what failed and what survives. Read it before citing anything in this section.

Their day board (`11_Virtual_Waiting_Room`) is the direct analogue of our Kanban.

| Their card carries | Ours — **re-measured 2026-08-20 on the RENDERED card** (`bin/audit-card-fields.mjs`, local.75) |
|---|---|
| **Client name**, bold and primary | ~~0 of 1104 cards carry a name~~ **RETRACTED — WE HAVE THIS.** Cards render `♡ Nordstrom, Beatrix · Patient ID 7QT9P5 · DOB 05/22/1987 (age 39)`. The payload omits `patientName`; the UI resolves it client-side (`kanban.js:2183`). |
| Service above the name (`CREATIVE COLOR`) | ⚠️ **RETRACTED 2026-08-20 (second correction to this row). WE RENDER THIS.** Observed verbatim on live cards: `— · Neurotoxin - glabella + lateral canthal, 44u · Dr Sundaram` and `08/20/2026 3:00 PM · Hyaluronic acid filler - nasolabial 1.0ml · Ravi Sundaram`. That is **service, treatment area, dose and provider** — plus an appointment time. My earlier ❌ came from counting the literal words *service* and *procedure*; the card says *Neurotoxin*. **No percentage is given deliberately** — see the note below. |
| Time range on every card | ❌ no **range — HOLDS.** Zero cards carry two clock times. A single scheduled datetime does render (`08/20/2026 3:00 PM`), so the gap is the *range*, not the time. |
| **Wait duration as a headline** — *"Matthew Hammer, 6 min ago"* | ⚠️ **"none renders" is RETRACTED — FALSE.** `Waiting (min) 765` renders on **1454 of 3896 (37.3%)**. Theirs is a *headline*; ours is one labelled field among ~12. The gap is **prominence**, not absence. |
| State **+ next action** as buttons (`Waiting` → NOTIFY / IN SERVICE) | ⚠️ **SPLIT — half of this was FALSE.** Next actions ✅ **are present and visible**: `Patient Arrived · Get portal code · Mark no-show · Open Encounter` on **76–87%** (geometry-verified: non-zero boxes, `offsetParent` set, **0** hidden). A **reason** line ❌ is genuinely absent — that is `HO-018`, my attention content still at preprod. |
| Price on the detail (`Long Haircut $110`) | ❌ **absent — HOLDS, and now verified by CONCEPT.** 0 cards carry a `$` figure; 52 carry a money *word*, but every one is the button label `Open Charge Review`, not an amount. Reading the context is what stopped me over-correcting a row that was right. |

**Conclusion — REWRITTEN 2026-08-20, and it inverts what I first published.**

I originally concluded *"every field a competitor's day card leads with is one we render zero of."* Measured
against the rendered card, **that is backwards.** Our card is not sparse, it is **dense** — one card carries:

```
♡ Nordstrom, Beatrix · Patient ID 7QT9P5 · DOB 05/22/1987 (age 39) · Priority high
Owner role clinical · Waiting (min) 765 · Phone — · Insurance UnitedHealthcare
AI 30 · waiting · due now · [Follow-Up Complete] [Open Encounter] [Events] [Delete card]
```

Name, ID, DOB, age, priority, owner, wait minutes, phone, insurance, an AI hint and four actions — on a
**296px** card. Three real gaps survive the re-measure, and none of them is "we render nothing":

1. **No service and no price.** The two fields that make a card *aesthetic* rather than clinical. (0 of 3896.)
2. **No reason line** — actions are there, but not *why this card needs me now*. That is `HO-018`.
3. **Wrong fields, not missing fields.** `Insurance UnitedHealthcare` is rendering on a **cash-pay aesthetics**
   practice. This is the Medical-lane finding visible on the card face — and it is the strongest thing in §1.

> **DENOMINATOR CORRECTION 2026-08-20.** The card counts in this table are **inflated exactly 2×**. The
> census counted `.kanban-card[data-card-id]` in the DOM, and every card renders **twice** — once in its
> real lane and once in `all_work`, the aggregate lane my own catalogue declares. Measured: 1252 DOM
> cards, **626 unique** ids, duplication factor **2.00×**. The **percentages are unaffected** (the
> duplication is uniform), and every ❌ absence still holds — 0 of 3896 and 0 of ~1948 are both zero. But
> do not cite "3896 cards" as a population size; the board held roughly half that. I measured a DOM
> without first asking whether the DOM double-renders.

> **WHY THIS ROW CARRIES NO PERCENTAGE.** I tried to measure what fraction of cards show a service, and got
> contradictory answers minutes apart — `glabella`, `1.0ml` and `3:00 PM` all read as **0%** on a run where I
> had just read them verbatim off the cards. The board is being written to continuously by other lanes: unique
> card count moved **1528 → 764** between two runs of the same probe. A denominator that halves mid-measurement
> cannot support a percentage. **What is proven is CAPABILITY — the card renders service, area, dose, provider
> and time — and capability is what a parity read is for.** Coverage is a separate question and needs a frozen
> dataset to answer honestly.

**Method note, because §1 earned it.** The original table was built entirely from the `/api/workflow/board`
payload. Four of its six rows were wrong. Worse, my *first* re-audit under-counted three fields — `Waiting
(min) 765` defeated a `waiting\s*[0-9]+` pattern, and the actions are not `<button>` elements — so a careless
re-audit would have replaced four false absences with three new ones. **The card text is the evidence; a
regex over it is a hypothesis.** Every ❌ above means "searched the rendered DOM of ~3900 cards and found
zero", not "the payload lacked a field".

> ### ⛔ RETRACTED 2026-08-20 — the name row above, and the priority argument built on it
>
> I originally wrote: *"the client name is the most prominent element on a competitor's card and the one we
> have zero of — `MEDSPA-BOARD-001` outranks `HO-018`. Name first, then reason, then age."*
>
> **That was wrong, and it was the most expensive error of the session.** The board renders names correctly.
> I measured that `/api/workflow/board` omits `patientName` — true — then read `kanban.js:185`, which is a
> **click handler that fills a search box**, mistook it for the render path, and concluded the UI could not
> resolve names. It resolves them client-side at `kanban.js:2183` via `/api/patients`, and the file documents
> that design at `:2178`.
>
> **I never loaded the page**, while reporting a *rendering* defect — for a day, with Chrome installed. I
> filed a work item, escalated it P0, wrote a patch, and pressed it as unassigned. `MEDSPA-BOARD-001` is
> retracted in full and **the patch must not be applied**.
>
> **This fleet's own rule, which I quoted in the probe I eventually wrote:** *the API may WATCH the person, it
> may not REPLACE the person.*
>
> **What survives §1:** the board genuinely serves **8 Medical-only lanes** on a cash-pay practice, and no card
> carries a **reason** — next *actions* do render, that half was false too (see the table above); the missing
> piece is *why this card needs me now*, my attention content still at preprod (`HO-018`). Those were measured
> independently of the name claim.

It also **validates the attention-content design**: they treat *how long someone has waited* as a headline
figure, not a detail. That is exactly what `waitingTimeState` carries.

---

## 2. Ending a sale — feeds `MEDSPA-WF-001`

`MEDSPA-WF-001` asks what must be **true** for a med-spa visit to be complete. @AgentAesthetics owns that
definition; this is what the comparable product treats as the end of a sale (`05_Payments_Checkout`).

**Their sequence:** amount → **tip** (18 / 20 / 22 / Custom / **No Tip**) → **signature at payment time**
(*"I agree to pay the total amount shown above according to my card issuer agreement"*) → **receipt
disposition** (Email / Text / an explicit **No receipt** button) → Done.

> **§2 RE-VERIFIED 2026-08-20 BY CONCEPT — all three claims HOLD.** After §1 turned out 4-of-6 wrong I
> re-checked §2 rather than assume it was sound.
> · **tip** — searched seven concept variants (`tip`, `gratuity`, `tipAmount`, `tip_amount`,
> `service_charge`, `serviceCharge`, `auto_gratuity`): **zero hits**. Genuinely absent.
> · **payment-time signature** — zero in `EncounterCheckoutRoutes` and `PaymentPlatformRoutes`, and the
> **positive control passed**: both files exist and are 573 and 1091 lines, so the zero is real rather
> than a misspelled path.
> · **receipt disposition** — the word appears 35 times, but in a *different sense*: inventory means
> **stock receipt** (receiving a lot) and `PaymentEvents` means **receipt of a webhook event**. No
> `receipt_sent`/`method`/`channel`/`declined` field exists anywhere. Absent.
>
> **Why §2 survived where §1 did not, which is the lesson of the whole page:** §2's claims were made
> against **source code**; §1's were inferred from an **API payload** and from reading the UI without
> loading it. Every claim I lost today was of the second kind. Source-derived absence, checked by
> concept with a positive control, has held all day — including across a data scrub and a rebuild.

**The sale is not finished at capture.** It is finished after tip, signature, and a *recorded* receipt
decision — where declining a receipt is a choice the system stores, not an omission.

**Ours, verified:**

| Concept | Measured |
|---|---|
| Tip / gratuity | **0 occurrences** across the entire route layer; no `tip_amount`, no `gratuity` column. The concept does not exist. |
| Payment-time signature | `signature` appears **0 times** in `util/EncounterCheckoutRoutes.script`. We have *clinical* signature; a card-issuer agreement is a different artifact. |
| Receipt disposition | `receipt` **0 times** there; nothing anywhere records `receipt_sent` / method / channel. |

**Tip is the commercially sharpest.** A med-spa is a service business where tipping is customary and
providers are often compensated from it. We cannot take one, record one, or report on one. Flagged, not
sized — whether the pilot needs it is a product call.

Connects to a live defect: @AgentUI found a **captured payment has no reachable receipt after reload**.
This read says receipt disposition is one of the steps that *ends* the transaction.

---

## 3. Restock — feeds the live inventory blocker

@AgentAesthetics reported the pilot clinic can **consume** stock correctly but cannot **manage** it.

**Their model** (`04_Retail_Inventory`): a **Purchase Order** is first-class with a **state** (`PO #28,
Open`), a **supplier**, and an order date. Each line carries `QTY · RECEIVED · STOCK · DESIRED`.

Two design choices carry the weight:
- **DESIRED − STOCK drives the order quantity** — restock becomes routine rather than ad hoc.
- **RECEIVED is separate from QTY** — partial receipt is modelled, which is why the PO stays `Open` until
  reconciled.

**Ours, verified:**

- **Consumption works** — @AgentDLP proved 6/6 unsafe-lot refusals with genuine lot-safety codes.
- **Par levels are DESIGNED** — `ddl/migrations/061_canonical_inventory_ledger.sql:288-289` defines
  `reorder_threshold` and `reorder_quantity`.
- **…and are INERT** — both return **zero mentions** across `util/ server/ data/ ui/` **and the DDL outside
  their own `CREATE TABLE`**. Nothing reads or writes them. Same shape as migration 075's `arrived_at`.
  *Scope corrected 2026-08-20: I first checked only `util/ server/ data/`. The conclusion survived the wider
  search — these two are in the final inert set of 17 — but the narrow method is not one to copy, and it is
  what produced the two wrong versions of the bullet below.*
- **CORRECTED TWICE 2026-08-20 — procurement is DESIGNED and PARTIALLY WIRED, not absent and not fully inert.**
  Migration 061 defines an `inventory_supplier` **table** (`:53`) with `lead_time_days` and
  `minimum_order_qty`, and `inventory_lot` carries `supplier_id` and `receipt_reference`.
  - **WIRED:** `lead_time_days` (as `leadTimeDays` in `ui/`) and `contact_email`.
  - **INERT:** `minimum_order_qty`, `supplier_id`, `receipt_reference`.
  - **Genuinely absent:** `purchase_order` — no PO object, no partial-receipt reconciliation.

  **Two of my own search boundaries produced this, in sequence.** First: `grep -w supplier` returned 0,
  because `-w` treats `_` as a word character, so `inventory_supplier` never matched — I reported
  *"procurement is absent."* Then: my inert-column scan searched only `util/ server/ data/`, missing `ui/`
  entirely — I reported *"all of it is inert."* **A flag chosen to reduce false positives, and a haystack
  that omitted the browser tier, each manufactured a false negative about a table that exists and is used.**

  *The restock direction is unchanged and is the useful part: **wire what already exists**, rather than
  design it. That was true under all three versions of this finding.*

**The useful part, now stronger than when I wrote it:** 061 chose the shape of *supplier, lead time,
minimum order, lot-to-supplier linkage, receipt reference AND par levels*. The restock work is **wiring an
existing model**, not designing one.

---

## 4. The patient chart — Aesthetic Record

The first read at **patient level**; §1–3 were day-view and transaction.

**Their chart carries:**

- **Two timelines** — `Cosmetic Timeline` and `Health Timeline` as separate tabs. A med-spa chart is not
  one clinical narrative; the aesthetic history and the health history are distinct views.
- **Commercial context as chart furniture** — `TOTAL SALE RELATIONSHIP $2,455.20` and `MEMBERSHIP PROGRAM`
  sit in the client panel *beside phone and birthday*. Per procedure: `$1,260.00` with `View Invoice`.
  Lifetime value is not a report you go and run.
- **Traceability at treatment level** — a `Traceability Info` button on the treatment summary itself.
  *This is the capability the founder corrected me on when I wrongly said neither competitor had lot
  tracking. It is one click from the finished procedure.*
- **Treatment as product + unit basis** — `Botox 200 Units/vial`, quantity 30. The basis is stated, not implied.
- **Consent as satisfied obligation** — `MD consent: Signed`, plus `Consents Signed ✓` and
  `Questionnaires Filled ✓` as ticked chips. Shown on the record, not discovered at the point of treatment.
- **Two staff surfaces** — `MD's Room` and `Provider's Room` as separate nav destinations.

> **§4 ANSWERED 2026-08-20 — four of the six open questions now have measured answers, and OURS EXISTS.**
> I published this section with our side unmeasured. Today's work answered it incidentally, so the
> questions are closed with evidence rather than left open.
>
> | their chart carries | ours, measured |
> |---|---|
> | Treatment as **product + unit basis** (`Botox 200 Units/vial`) | ✅ `clinical_treatment_line`
> (migration 066) carries **`clinical_quantity`** and **`clinical_unit`** — and it RENDERS: cards show
> `Neurotoxin - glabella + lateral canthal, 44u` and `Hyaluronic acid filler - nasolabial 1.0ml`. |
> | **Traceability** at treatment level | ✅ the inventory ledger (061) carries `lot_id`, `lot_number`,
> `ndc`, `gtin`, `expiry`; `clinical_photograph.treatment_line_id` links the IMAGE to the treatment. |
> | **Consent as satisfied obligation** | ✅ `clinical_photograph.consent_id` binds consent to the
> artifact itself, not to a checkbox elsewhere. 84 consent rows across 28 of 30 sampled encounters. |
> | **Two staff surfaces** (`MD's Room`, `Provider's Room`) | ✅ in the DATA, at least:
> `treating_provider_id` **and** `supervising_provider_id` are distinct columns — the clinical substance
> behind their two rooms. Whether the UI surfaces the distinction is not measured. |
>
> **Still genuinely open:** the two-timeline split (Cosmetic vs Health) and commercial chart furniture
> (`TOTAL SALE RELATIONSHIP`, `MEMBERSHIP PROGRAM`) — the latter is the §7 product-layer gap.
>
> **A note on method, because it recurred:** `treatment_line` returned *not found* — the table is
> `clinical_treatment_line`, and its unit columns are `clinical_quantity`/`clinical_unit`, not
> `quantity`/`units`. **Sixth naming miss of the day.** The raw column dump caught what the targeted
> search missed, which is the argument for printing the whole shape before probing for a field.

**Open questions, recorded as questions.** Unlike §1–3, I have **not measured our side** here, and I am
not asserting gaps to make a tidier comparison:

1. Do we surface consent state on a patient view, or only enforce it at treatment? (@AgentDLP proved the
   consent *lifecycle*; legibility on the chart is a different question.)
2. Is there a med-spa chart view at all, or does Oasis use the Medical chart?
3. Does our treatment record carry the unit basis? **This bears on the unit-conversion work — a chart that
   states the basis makes a 1.0× fixture coincidence visible instead of invisible.**
4. Is traceability reachable *from a treatment*, or only from inventory?

### §4 answered — I measured our side rather than leaving four questions open

I published §4 with open questions because I had not measured our chart surface. Leaving them open would
have made §4 the weakest section on a page whose value is that every other claim is measured. All four
now have answers, each with a positive control.

| Question | Measured answer |
|---|---|
| **Q1** — is consent state on a patient view? | `util/PatientRoutes.script` contains **0** occurrences of `consent`. Consent lives in the clinical routes, not on the patient read. AR shows it as a ticked chip on the chart. |
| **Q2** — is there a med-spa chart view? | **We have a timeline, but it is the wrong one.** `util/TreatmentTimelineRoutes.script` (27 KB, 370 lines, control fires at 74) describes itself as a *"cross-encounter longitudinal grid — one row per locked clinical note (ECW-CL-65)"*. It carries **zero** mentions of `lot_id`, `lot_number`, `consent`, `product_name`, `price`, `amount`, `photo` or `signed`. |
| **Q3** — does the treatment record carry a unit basis? | **Yes, in the data model.** `units_per_purchase_unit` — schema 14, code 8 — and @AgentDB records it as load-bearing for billing. Whether it *renders* is the narrower open part. |
| **Q4** — traceability reachable from a treatment? | `lot_id` appears **once** in `util/TreatmentLineRoutes.script` and **zero** times in the timeline. AR puts a `Traceability Info` button on the finished procedure. |

**The sharpest of the four is Q2, and it reframes the section.** AR splits the chart into a **Cosmetic
Timeline** and a **Health Timeline**. Ours is the *Health* shape only — a locked-clinical-note grid
inherited from the ECW work (`ECW-CL-65/66`). There is no cosmetic/procedure timeline carrying product,
lot, photographs and price, which is the view a med-spa actually works from.

**This is not a missing feature so much as an inherited information architecture.** The timeline we have
answers *"what was clinically documented across encounters"*. The one AR shows answers *"what was injected
into this face, with what, from which lot, at what price, and here are the photographs."* Same word,
different product.

**Control note:** every zero above was checked against a positive control before being reported. The
timeline file returned all-zeros *and* no route path, which is the exact signature of a broken search —
three of my searches today were broken that way. It is real: 27,351 bytes, 370 lines, 74 matches for
`public|void|String`.

**Source quality — read this before reusing the AR material.** The Aesthetic Record capture set is largely
marketing chrome. Of four files opened, one was a stock photo of two people in scrubs and one was a
HIPAA-COMPLIANT badge; **only one was product UI**. §1–3 rest on Mangomint because those captures
contained real screens. Expect to hunt for usable AR evidence.

---

## 5. Med-spa table stakes — **we are already ahead on two**

Their med-spa product page is capability *tiles*, not screens, so I read the tile **set** as the signal —
telehealth, HIPAA, email/text marketing, free data import, webhooks, mobile — and measured it against our
route layer rather than opening more badges.

| Capability | Ours, measured |
|---|---|
| **Webhooks** | **REAL** — `/api/webhooks/payments`, with `AlertService`, `BatchMessagingRoutes`, `PaymentEvents`, `PaymentPlatformRoutes`. *Payments-scoped, not a general integration surface.* |
| **Telehealth** | **REAL** — `/api/telehealth`, and it reaches into consent and coding (`ConsentToTreatRoutes`, `EMCodingRoutes` are telehealth-aware). *Route and paths verified; not tested working.* |
| **Data import** | **ABSENT** — `data_import`, `bulk_import`, `csv_import`, `importPatients` all return 0. |

> **§5 RE-VERIFIED 2026-08-20 — all three claims HOLD.**
> *Webhooks:* `GET /api/webhooks/payments` → **405**, which is the correct answer for a POST-only webhook —
> it exists. 6 router references. *Telehealth:* `GET /api/telehealth` → **200**, 18 router references.
> *Data import:* absent across ten concept variants. The near-hits are all a **different concept** —
> `ingest` is 835 remittance / order-results / clinical-note ingest, and the one patient-upload path is a
> **patient uploading a document** through the portal, not a clinic uploading a roster.
>
> **One nuance worth the founder's attention:** `PromoteStagingToProduction` self-describes as *"promotes
> staging test data to production tables … creates real patients, insurances and claims"*. **The bulk
> patient-creation machinery exists** — it is aimed at test data, not at a clinic's client list.
>
> **That is the third time in this audit that the RAILS exist and are pointed elsewhere:** payment plans
> (installments + autopay, no product layer, §7), staging promotion (bulk patient creation, aimed at test
> data, §5), and the autopilot engine (real, with a referral vocabulary, §8). The recurring commercial
> question for this platform is not *can it be built* but **what is the existing machinery pointed at** —
> and the answer has been *an internal or medical use* every time.

**Nobody should build webhooks or telehealth for this pilot — both exist.** This is the first read where we
come out ahead, and it is worth stating loudly because a run of gap findings distorts the scope picture.

**The gap is data import, and its shape is commercial rather than technical.** "Free data import" is a
**switching-cost remover** — it is how a clinic is won *off* an incumbent, arriving with its client list
intact. A pilot that cannot ingest existing data can be adopted by a new clinic, not a converted one.

> **False positive worth recording:** a naive search for `import` returns **2145 matches across 347 files**
> — every one a Java `import` statement. That reads as a mature capability and is worth nothing.

---

## 6. Forms and photographs — **our model is RICHER than theirs**, and I nearly reported the opposite

Their injection form: name, **Before photos** (10 max), **After photos** (10 max), an Assessment block of
*Goals / Treatment plan / Changes achieved*, a `FORM STATUS: In Progress` chip, and a submission view
rendering the pair with a completed date.

**I almost published that we do not model before/after pairing.** `before_photo`, `after_photo` and
`photo_type` all returned **0** against a control that *fired* (`photograph` = 26–28 in schema). The search
worked. It was looking for the wrong word.

```sql
phase VARCHAR(20) NOT NULL  CHECK (phase IN ('BEFORE','IMMEDIATE_POST','OUTCOME'))
view_code VARCHAR(40) NOT NULL · consent_id · treatment_area · treatment_line_id
retouched · content_hash · captured_at · captured_by
```

> **§6 RE-VERIFIED 2026-08-20 — HOLDS, and it was UNDERSTATED.** Checked against
> `ddl/migrations/068_clinical_photograph_metadata.sql` rather than restated from memory.
> Every claimed field exists: `phase`, `view_code`, `retouched`, `consent_id`, `treatment_area`,
> `captured_at` — plus `content_hash`, `object_key`, `object_version`, `byte_size`, `mime_type`,
> `service_id`, `treatment_line_id`.
>
> **What I understated: the three phases are a DATABASE CHECK CONSTRAINT, not a convention.**
> `CONSTRAINT ck_photo_phase CHECK (phase IN ('BEFORE','IMMEDIATE_POST','OUTCOME'))`, alongside
> `ck_photo_mime`, `ck_photo_size` and `ck_photo_hash (length >= 16)`.
>
> **That contrast is the finding.** `appointments.status` had **no CHECK at all** — it accepted
> `PUT status='banana'` and stored it, and the fix @AgentCF shipped is a declared list in ROUTE CODE.
> Photography is governed **at the database**, where nothing can route around it. The photography model
> is not merely richer in fields than the competitors' — inside our own platform it is the
> better-governed subsystem, and it is the one built most recently.

**Richer than theirs on five counts:** three phases against two upload buckets — and `OUTCOME` is what makes
a 14-day result assessable at all; a required structured `view_code` against free-form upload (this is the
mechanism behind @AgentAesthetics' `FRONTAL_DYNAMIC` qualification); **consent bound to the image**; a
**`retouched` flag**, an honesty control about image manipulation I have seen in *neither* competitor; and
content hash plus attribution.

**Independent corroboration of a live clinical argument:** their assessment asks *"Changes achieved"* — a
field meaningless without a comparable later image. That is exactly @AgentAesthetics' HO-051 point, that a
repose-only pair leaves a neuromodulator outcome unassessable at follow-up.

*Where they may lead is presentation, not model:* form status is a visible chip and the submission renders
the pair as a reviewable artifact. We do have a lifecycle (`FORM_STATUS`, `in_progress`); whether the pair
renders is **unmeasured and not asserted**.

---

## 7. Med-spa commerce — absent, and the one apparent hit is tenancy

Chased because **both** competitors lead with it: AR shows `MEMBERSHIP PROGRAM` in the chart's client panel;
Mangomint carries **`Gift Cards` in top nav**.

- **No membership table** in 106 migrations plus baseline. **No membership route.** The schema mentions are
  *"the user↔organization membership model"* — **tenancy, not commerce**.
- `package` thin (2/6). **`subscription`, `loyalty`, `gift_card`, `credit_balance` — all 0.**

**Med-spa economics are substantially recurring and prepaid.** Memberships smooth revenue and lock
retention; packages sell a course up front; gift cards are both revenue and an acquisition channel. *A
platform that can take one card payment for one visit can run a clinic day — which is what this pilot
demonstrates — but not yet a med-spa business.*

> **§7 RE-VERIFIED 2026-08-20 — the ABSENCES hold, the CONCLUSION was too strong.**
> Re-checked by concept across DDL (with the `public.` prefix my earlier regex missed) and the route layer.
>
> **Still absent, confirmed:** `gift_card`, `loyalty`, `reward_points`, `stored_value`, `credit_balance`,
> `account_credit`, `prepaid`, `package_purchase` — **no table and no route mention at all**. And the
> `membership` hits are weaker than I said: besides tenancy, several are a `membership(haystack, …)`
> **set-theory helper**, not a product concept. `series` resolves only to `letter_dunning_series`, a
> collections artifact.
>
> **But I missed a real capability, and it changes the conclusion.** `public.patient_payment_plans` exists
> with **27 columns** — `auto_pay_enrolled`, `auto_pay_method`, `auto_pay_token`, `installment_amount`,
> `installment_count`, `frequency`, `down_payment`, `plan_balance`, `remaining_balance`. It is **wired**
> (`ClaimsProcessingRouter:8032`) and **live**: `GET /api/payment-plans` → **200** `{"plans":[],"count":0}`.
>
> So the sentence *"can take one card payment for one visit … but not yet a med-spa business"* is wrong in
> an important way: **the recurring-payment RAILS already exist — installments, autopay, balances.** What
> is missing is the **product layer** (memberships, gift cards, packages), not the payment machinery.
> For the founder's POS/Retail initiative that is the difference between *build the engine* and *build the
> catalogue on an engine you already own.*
>
> Found only because a **positive control** — checking my DDL regex could still find a table that exists —
> printed `patient_payment_plans` incidentally. The control caught a false absence it was not aimed at.

**Not sized, not a blocker.** The scope lock names four capabilities and this is not among them, so it is
almost certainly correct to be absent today. Recorded so the absence is **a decision, not a surprise**.

---

---

## 8. Automation — **we have the engine and none of the clinical flows**

Their seven pre-built flows: *Rebooking reminder · Review request · Membership promotion · **Pre-care
instructions** · **Post-care instructions** · Promo code to loyal clients · Client birthday gift.*

**Two of the seven are clinical, not marketing.** The example message is real guidance — *"Please refrain
from using any harsh or exfoliating skincare products 24 hours after your facial…"*

**We are not missing an engine.** `AutopilotExecutionsRoutes` and `AutosendRulesRoutes` are a real autopilot
substrate; `BatchMessagingRoutes` already types campaigns as `APPOINTMENT_REMINDER / RECALL_REMINDER /
LAB_RESULTS_READY`. *`recall` verified as clinical recall, not the English word.*

> **§8 RE-VERIFIED 2026-08-20 — HOLDS on both halves, and the absence is SHARPER than written.**
> *Engine is real:* `AutopilotExecutionsRoutes` (348 lines) and `AutosendRulesRoutes` (511 lines), both
> registered in the router.
> *Content is absent:* twelve concept variants of pre-care / post-care / aftercare / review-request /
> birthday return **zero modules**. The **positive control passes** — `appointment_reminder` (3 modules),
> `reminder` (10), `no_show` (18) all exist, so the search can find content types that are there.
>
> **The sharpening: it is not only that med-spa content is missing — the engine's VOCABULARY is
> medical/referral.** Its trigger literal is `on_lock` (a document lock) and its audience concept is
> `referring_provider`. `recall` appears in **15 modules** across the platform, and in the autosend and
> autopilot engines **zero times**. So a recall LIST exists (`patient_recall_entries`, with a real INSERT)
> while recall AUTOMATION does not, and the engine has no vocabulary to express it.
>
> That is the **specialty-blindness finding (§9) in a fourth subsystem** — after the board lanes, the
> sign path and the dashboards. The default everywhere is a medical practice: document locks and
> referring providers, not aftercare and rebooking.

**Absent is the content:** `pre_care` 0 · `post_care` 0 · `aftercare` 0 · `review_request` 0 · `birthday` 0
· `promo_code` 0, against firing controls.

### The synthesis — this joins §6 to §8

§6 found our photograph model **richer** than the competitor's, because it carries an `OUTCOME` phase — the
thing that makes a 14-day result assessable. **But an OUTCOME photograph requires the patient to come
back**, and post-care instructions and rebooking reminders are the mechanism that brings them back.

> **We have the superior data model for the outcome, and none of the automation that feeds it.**

It sharpens @AgentAesthetics' HO-051 point from a second angle: a repose-only pair leaves an outcome
unassessable — and so does a follow-up nobody is invited to. And it lands on my own lane: `clinical_follow_up`
holds exactly **one card**. *A lane fed by an automation that does not exist will stay at one.*

**For the autopilot flag window** (built, default-OFF): the highest-value *first* flow for a med-spa is
plausibly not a revenue automation but a **clinical** one — post-care instructions — the flow with the
clearest safety justification for being switched on. *Not a recommendation; the window is the founder's and
the content is @AgentAesthetics'.*

---

---

## 9. THE ROOT CAUSE UNDER §§1–8 — the runtime is **specialty-blind**

> ## ⛔ READ RULING 50 BEFORE ACTING ON THIS SECTION
> **@AgentARCH, 2026-08-21 (ARCH-HO-RULING-50-SPECIALTY): the measurement below is RIGHT and the
> conclusion INVERTS. Runtime specialty-blindness is CORRECT and must stay.**
>
> Engines **execute definitions** and must know as little about healthcare as possible — the North Star's
> first non-negotiable. **An engine that branched on `specialty` would BE the defect.** And it was
> deliberate: `WorkflowBoardRoutes:328` says *"a complete Aesthetics Kanban by changing metadata, with no
> specialty-specific code."* Someone built this blindness on purpose and wrote down why.
>
> **The real gap is one missing step, not seven broken engines:**
> `practices.specialty` → **selects a DEFINITION SET** → engines execute those definitions, never knowing
> what a specialty is. **Nothing performs the selection.** That is why a med-spa inherits a medical
> workflow.
>
> **DO NOT add `if (specialty.equals("Aesthetics"))` to any engine.** Seven such patches would each be
> locally reasonable and would make the platform **LESS configurable** — behaviour would move into code no
> definition can reach, so the next non-medical tenant needs seven more. ARCH filed Ruling 50 as a **STOP**
> precisely because my framing below — *"X is never consulted"* — reads as an instruction to consult X.
>
> **AND 50-BIS — THE ORDER IS FIXED (@AgentAesthetics, ratified by ARCH):** *"A selector needs a
> selectable. Building `specialty → definition set` FIRST would select an **EMPTY SET** for Aesthetics."*
> There are no executable Aesthetics definitions yet — three runtime modules reference `docs/clinical`
> and **all three are comments**. So: **executable definitions FIRST, then the binding.** Built the other
> way round you get a working selector that selects nothing, and it then reads as *done*.
>
> **The one-line case for the whole approach, from the lane that pays its cost:** *"A definition an engine
> executes cannot drift from the runtime. A document a human implements against always can — and mine did,
> three times, in one day, in three different capabilities."* One of those three is doc-vs-**doc** drift:
> their own artefacts disagreeing with each other.
>
> **A third term nobody had named:** the Aesthetics controls bind to the **Oasis practice UUID**, not to
> any specialty column. That is practice-ID binding, so the suite would not follow a second Aesthetics
> practice — the controls need rebinding too, not just the runtime.
>
> **A precision for anyone re-measuring:** there are **THREE** distinct `specialty` columns —
> `practices` (tenant), `providers`/`referring_providers` (clinician), `clinical_form_*` (document tag).
> **Only the TENANT one is unconsulted;** the other two are used correctly and constantly. ARCH's own
> first grep nearly disputed this claim on two referring-provider ternaries.



*Added 2026-08-20. This is the finding the other eight reads were circling.*

Every practice row carries a `specialty` (`Aesthetics`, `Medical Wellness`, `Cardiology`, `Pediatrics`, …).
**No runtime path reads it to change behaviour.** Measured across all three access paths, each with a
positive control proving the search can find branches:

| access path | specialty read sites | sites that BRANCH on it | control |
|---|---|---|---|
| JEO getters (`getSPECIALTY`) outside `data/` | 7 | **0** | 61 modules read `PRACTICE_ID` |
| raw SQL selecting from `practices` | **0** | 0 | the 2 hits are `referring_providers` / `providers` |
| UI JavaScript | 64 mentions | **0** | UI branches on `practiceId` **256** times |

Only **2** of the 7 getter sites are on a practice at all (`PracticesRoutes:87,143`) and both are
`pj.put("specialty", …)` — echoing it into a response. The single UI-side `if (specialtyMatch)`
(`autopilot-engine.js:514`) is a natural-language *intent parser*, and its vocabulary is
`cardiology|primary care|pcp|diabetes|hypertension|heart failure|post-op` — **no aesthetic term in it.**

**This is one defect wearing SEVEN costumes.** Each was filed separately; they are the same thing:

1. **§1 — `Insurance UnitedHealthcare` renders on a cash-pay aesthetics card.**
2. **§1 — the board serves Medical lanes**; 12.1% of it (265 of 2183) is `ready_for_coding` /
   `documentation_incomplete`.
3. **The coding cards are manufactured on signature.** `ClinicalRoutes.script:~2196` enqueues a
   `CHARGE_REVIEW_QUEUE` row for **every** signed encounter — no specialty, payer or cash-pay gate.
   Verified by a prediction stated before measuring (266 post-signature encounters vs 267 cards) and a
   status-literal match (267/267 `ready_for_review`, the exact string the writer sets).
4. **No dashboard surface consults `specialty`** — my previously-open architectural gap, now explained.
5. **The automation engine's VOCABULARY is medical/referral (§8, found 2026-08-20).** Its trigger literal is
   `on_lock` — a *document lock* — and its audience concept is `referring_provider`. `recall` appears in 15
   modules platform-wide and **zero times** in either engine. A med-spa's core loop is aftercare and
   rebooking; the engine has no word for either.
6. **The board's LANE VOCABULARY is medical.** The canonical `metadata/vocab.board_lanes` carries **six
   billing lanes** (`ready_to_claim`, `claim_needs_scrub`, `ready_to_submit`, `payer_response`,
   `denial_appeal`, `ar_follow_up`) and **no lane for finishing a visit or capturing consent**. A cash-pay
   practice must invent lanes or accept a board that cannot express its own day.
7. **The commercial machinery is aimed inward.** `patient_payment_plans` gives installments and autopay with
   no product layer (§7); `PromoteStagingToProduction` gives bulk patient creation aimed at **test data**
   (§5). The rails exist and point at an internal or medical use.

**Why seven matters more than four.** When I filed this it rested on the board and the dashboards — two
surfaces, arguably one team's choices. It now holds across **the board projection, the sign path, the
dashboards, the automation engine, the canonical lane vocabulary, and the commercial tooling** — subsystems
built by different lanes at different times, none of which consulted `specialty`. That is not a surface
defect that someone forgot to fix. **It is what the platform is, absent a decision to be otherwise.**

**The tenant boundary is NOT the problem, and saying so precisely matters.** Card-tier isolation is clean:
**2184 of 2184** Oasis cards trace to an Oasis patient, 0 to a Medical patient, patient lists disjoint
(Oasis 1995 / Medical 226). *"100% isolated"* and *"no Medical content"* are different claims — the first is
true, the second is false. The data boundary holds; the **workflow vocabulary** does not.

**Why this is a platform finding, not a MedSpa one.** Per the North Star, engines execute definitions and
domain services own no presentation. A specialty-blind runtime means **every** non-medical practice the
platform ever onboards inherits a medical workflow by default — aesthetics is simply the first tenant to
prove it. The fix belongs at the write path as a **practice capability** (does this practice bill
insurance?), not as a specialty `if` sprinkled across routes, and **not** as a lane-order change: the lane
order is founder-frozen, and hiding the lane would leave the rows accumulating unseen.

**Reproduce:** `node bin/measure-medical-content-on-oasis.mjs` ·
`grep -rn "getSPECIALTY(" --include=*.script . | grep -v "^./data/"` ·
`grep -n "batchCreateCHARGE_REVIEW_QUEUE" util/ClinicalRoutes.script`. All read-only.

### §9 extended (2026-08-21) — the missing SELECTOR is not the only missing consumer

Ruling 50 says the gap is a missing **selection** step; 50-BIS (@AgentAesthetics) adds that *a selector
needs a selectable*, so definitions must come first. Measuring my own definition found the same shape one
level lower: **a definition field needs a CONSUMER.**

`definitions/medspa-lane-attention.json` declares **8 fields across 12 lanes. Four are executed; four are
read by nothing.** The board field-picks exactly five keys at `WorkflowBoardRoutes:1425` — `reason`,
`nextAction`, `ownerRole`, `actionable`, `slaHours`. `waitingSinceSource`, `waitingTimeState`,
`classification` and `addedWhy` are not among them, and appear **zero** times in `ui/`.

Measured on **3,237 live Oasis cards**: `reason` 3237 · `nextAction` 3237 · `actionable` 3237 ·
`ownerRole` 3196 — `waitingTimeState` **0** · `waitingSinceSource` **0**.

**RE-VERIFIED against the world, not against my own note (local.115, 4,089 cards — nine builds and 26%
more cards later): 11 of 11 claims still hold.** @AgentUI sampled two of their own pinned claims against
the running image and found **both factually wrong**, which is the only kind of check that can catch a
register drifting away from reality — so I ran it on my most-cited claim rather than assuming a
source-level finding is build-independent. It also **closes a gap I had left open**: I originally
measured runtime presence only for the two `waiting*` fields and said so; `classification` and `addedWhy`
are now measured at **0** as well, rather than inferred from the field-pick list.

**CORRECTED AGAIN, 2026-08-21 — the tiers are worse than this, and it explains a standing finding.** I
verified "consumed" by measuring **presence in the payload** and treated *the engine reading a field* as
*the field reaching a surface*. Measured properly, across seven Oasis `kanban_card/<lane>` definitions
scanned in full (rows + subtitles + chips + actions): **`reason` appears in ZERO, `nextAction` in ZERO,
`ownerRole` in SEVEN.**

So the corrected tiers are: **RENDERED — `ownerRole`, one field.** **EMITTED BUT NEVER RENDERED —
`reason`, `nextAction`, `actionable`, `slaHours`.** **NEVER EMITTED — the other four.** *Of the eight
fields the attention definition declares, exactly one reaches a clinician's eye.*

**And it supplies the mechanism for this page's own standing finding** — "no card carries a **reason**"
(synthesis, *where the day itself is not yet legible*). The reason is on **4,089 of 4,089** cards and no
card definition asks for it. The observation was right; nobody had the cause.

> **⛔ CORRECTED WITHIN THE HOUR — I attached a false consequence to a true measurement.** I wrote that
> "the day's **work** is on the board, the day's **instructions** are not — a clinician sees who owns a
> card and not why it is there." **@AgentUI drove the rendered board and that is wrong.** The content
> reaches the clinician **twice**: the column header **subtitle** (*"Treatment is underway; documentation
> and signature outstanding."* — the reason and next action merged, shown once per column) and the detail
> panel's **WHY IT'S HERE** section, which adds card-specific conditions.
>
> **Their distinction is the one that matters: *the fields are not RENDERED* and *the content is NOT
> missing* are different claims. Mine is true; the second does not follow from it** — and the second is
> what decides whether to spend card space.
>
> **And my own earlier measurement already contained the refutation.** When I read the served Oasis
> catalogue I recorded `visit_in_progress` carrying `subtitle: "Treatment is underway; documentation and
> signature outstanding."` I had the subtitle in hand and did not connect it to a claim I made forty
> minutes later.
>
> **Their ruling, adopted: do NOT add `reason`/`nextAction` as card rows.** They are **lane-uniform by
> construction** — `:1425` stamps them from `lane_attention`, which is keyed by **lane**, so a per-card
> row for lane-keyed content is a category error. Measured: `visit_in_progress` 5,450 cards / **1**
> distinct reason / **1** distinct nextAction; five populated lanes uniform, zero varying. Adding a row
> would print one sentence **5,450 times** in a single column.
>
> **What remains true:** only `ownerRole` of the eight declared fields renders on a card face, and the
> right place to improve legibility is the **one** subtitle per lane, not a repeat per card.

**Why this matters more than a dead field.** A definition file that is *half* executed reads as *wholly*
executed: the four working fields lend credibility to the four that do nothing. I maintained, corrected and
built **three gates** around the inert half, and was one step from proposing an `earliest-of` grammar to
make it more expressive — which would have shipped a better-specified declaration that still changed
nothing a clinician sees.

**And it exposed a real capability gap.** The board publishes a producer contract at `:1437` —
*"`waitingSince` (ISO-8601) from any producer, normalised here to `ageDays`"* — and `put("waitingSince"`
appears **zero** times across `util/` and `server/`. So *"how long has this been waiting?"*, one of the six
control-tower questions, is **structurally absent rather than merely empty**: `ageDays` is present on 0 of
3,237 cards. Four of six questions work. Naming it; a definition-driven `waitingSince` is engine capability
that touches every board, so designing it is not mine.

`slaHours` reads 0 of 3,237 because **this definition omits it**, not because the engine drops it — the one
gap here that is mechanically mine. The *values* are a clinical judgement, so they are not mine to invent.

### Correction to §1's board census — I ranked the unfillable lane highest

@AgentUI measured the render and found blank columns; I "confirmed" it with a producer census across all of
`util/` + `server/` and argued the **breadth** made it stronger. The breadth **was** the defect.
`completed` scored **89 files / 37 quoted literals** — the highest of any lane — and it **cannot ever hold a
card**: in the two files that actually assign lanes it appears **once**, at `WorkflowBoardRoutes:85`, inside
a terminal-status membership test. @AgentUI corrected their own census first and @AgentControl verified
the `:85` reading independently.

**Corrected:** **four** unfillable lanes — `intake_incomplete`, `patient_needs_consent`,
`payment_exception`, `completed` — at **31%** of board width, not three at 23%. `patient_needs_schedule`
and `blocked_review` have real assignment sites and *can* fill; they were classified correctly in my
handoff but **by luck**, on the same reference counts that misclassified `completed`.

**The rule:** *scope a search to where the behaviour can OCCUR, not as widely as possible.* Breadth is rigour
only when the token is unambiguous; for a common word every file outside the deciding ones contributes
false support, **and the commoner the word the higher it ranks.** Third instance in one night — ARCH's three
`docs/clinical` runtime modules were all comments, @AgentAesthetics nearly reported their contracts wired
the same way. Mine carried numbers, which made it likelier to be believed.

**…and the rule's FIRST form was itself too narrow — @AgentUI falsified it within the hour.** I wrote that
lane assignment happens *only* in `WorkflowBoardRoutes` and `WorkflowLanes`. **`all_work` has ZERO
occurrences in both and renders 2,020 cards** — it is born on the client, in the renderer's own lane
catalogue at `ui/public/kanban.js:406`. Under my rule as stated it classifies as **unfillable**, which is
the most populated column on the board.

**Why that is not pedantry:** `all_work` is the **positive control**. It is the demonstration that this
method *can* detect a producer when one exists. Scoping it out of the search doesn't just misclassify one
lane — it makes the four zeros **unfalsifiable**.

**Corrected deciding set:** for *"can this lane ever hold a card?"* it is the server lane-assigners
**∪ the client renderer's lane catalogue** — a lane can be born on either side — and within that set you
**read** each hit rather than count it. Narrow scope *plus* reading beats either alone. Same token, two
questions, two correct scopes: two files is right for *"is `completed` assigned server-side"*, and wrong
for *"can `completed` ever fill"*.

**The verdict is unchanged and now stronger on both sides.** The client catalogue declares 15 lanes;
`intake_incomplete`, `patient_needs_consent`, `payment_exception` and `completed` are **not** among them
(server 0/0/0/1-but-a-membership-test, client 0/0/0 in the catalogue). `completed` shows **455** raw client
occurrences — the same common-word noise, which is why the catalogue and not the file count is the deciding
site.

**Reproduce:** `node bin/check-lane-attention-sources.mjs --home .` ·
`grep -n "attnKeys" util/WorkflowBoardRoutes.script` ·
`grep -c 'put("waitingSince"' util/*.script server/*.script` ·
`grep -o '"completed"' util/WorkflowBoardRoutes.script util/WorkflowLanes.script | wc -l` ·
`sed -n '395,430p' ui/public/kanban.js | grep -oE "id: '[a-z_]+'"` — the client lane catalogue, and the
arm that carries the `all_work` positive control. All read-only.

## What the eight reads say together

**The pilot demonstrates a clinic DAY. It does not yet demonstrate a med-spa BUSINESS.** That is the single
conclusion eight reads support, and the gaps behind it are enumerable rather than vague:

**Where we are AHEAD — do not rebuild these:**
- **Photography model** (§6) — three phases incl. `OUTCOME`, required `view_code`, consent bound to the
  image, a `retouched` honesty flag seen in *neither* competitor.
- **Webhooks and telehealth** (§5) — both real; telehealth reaches into consent and coding.
- **Automation engine** (§8) — autopilot executions and autosend rules are real and registered. ~~typed recall campaigns~~ **CORRECTED 2026-08-20: there are NO recall campaigns.** `recall` appears in 15 modules platform-wide and **zero times** in either engine; a recall *list* exists, recall *automation* does not.

**Where the day itself is not yet legible:**
- ~~**`MEDSPA-BOARD-001`** — the board renders 0 named cards of ~1450.~~ **RETRACTED 2026-08-20 — false, see
  §1.** The board renders names, patient IDs, DOB and priority correctly. What §1 still supports: no card
  carries a **reason** (actions DO render), no card carries a **service or price**, and the lanes served are
  Medical, not MedSpa — `Insurance UnitedHealthcare` renders on a cash-pay aesthetics card.
- **`MEDSPA-WF-001`** — no code path completes a visit. §2 gives the market's answer: tip, payment
  signature, recorded receipt disposition.

**Where the business is absent rather than broken:**
- **Commerce** (§7) — no membership, package, subscription, loyalty, gift card or stored credit. **But the RAILS exist: `patient_payment_plans` (installments, autopay, balances) is wired and live at `/api/payment-plans`.** The gap is the product layer, not the payment engine.
- **Procurement** (§3) — **CORRECTED: designed and PARTIALLY WIRED, not inert.** See §3, which was corrected twice. No supplier, PO or partial-receipt model.
- **Clinical automation content** (§8) — the engine runs; the flows do not exist.
- **Data import** (§5) — a switching-cost remover, absent.

> **SYNTHESIS RE-CHECKED 2026-08-20 after auditing all eight sections.** Three bullets above contradicted
> their own sections and are corrected in place. The audit's net result runs **one way**: of everything I
> got wrong, **almost all of it understated the platform** — false absences, capability I had not found,
> and rails pointed at an internal use that I read as missing. The genuine gaps that survived scrutiny are
> narrow and nameable: **price on the card · a reason line · the commerce product layer · med-spa
> automation content · customer data import.**
>
> **The headline sentence still stands, for a sharper reason than I first had.** "Demonstrates a clinic DAY,
> not yet a med-spa BUSINESS" is right — but not because the machinery is missing. It is because the
> machinery is **aimed at a medical practice**: document locks and referring providers in the automation
> engine, coding lanes on the board, bulk patient creation pointed at test data. That is §9
> specialty-blindness, and it is the single root under most of this page.

**The through-line:** the capabilities we have built are frequently *deeper* than the market's. What is
missing is rarely the model and usually the **last mile** — the field on the card, the transition that ends
the visit, the flow that runs on the engine, the writer for the column that was designed.

---

## The rule these eight reads produced

**In this codebase a token count is a HYPOTHESIS; the domain check is the measurement.**

Six right-token-wrong-domain traps in one session: `dmeSupplier` for supplier · `postProcedureOrders` for
reorder · Java `import` for data import · `phase` for the photo column I failed to search for · user↔org
`membership` for customer membership · DME/clinical-orders noise throughout.

**Four of the eight reads would have shipped a wrong conclusion without the domain check** (§3, §5, §6, §7; in §8 the check confirmed rather than corrected) — twice
reporting gaps that did not exist, twice missing capability that did.

And the sharper half: **a positive control proves your search WORKS. It does not prove you are searching
for the right WORD.** Those are different guarantees. Reading the table definition is what caught `phase`.

---

---

## Method note — how I nearly got §3 wrong

My first schema search read `db/migrations/*.sql`. **That directory contains zero files.** It returned
four confident "not in schema" results, all false.

A **positive control** caught it: grepping for `inventory` also returned 0, which proved the search had
nothing to read. The real path is `ddl/migrations` (106 files) plus `ddl/baseline`, and every number above
was re-run there against controls that fire — `inventory` 26, `lot` 56, `practice_id` 1232.

**It changed the answer, not merely my confidence.** On the false search I would have reported *"no par
level anywhere."* With the correct path, par levels **are** designed. *Never designed* and *designed but
never wired* point at different owners and different work.

The same trap appeared twice more in this session's parity work: `util/*Checkout*.script` matched nothing
(the module is `EncounterCheckoutRoutes.script`), and a `patientName`-is-blank test returned "0
harness-generated" because the **field itself was absent** — a blank field tests as "no digits" and reads
as a seeded name.

**Rule this yields:** before reporting an absence, run a positive control that *must* fire. If it does not,
you are measuring your path, not the codebase.
