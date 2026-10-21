# PFO Aesthetics — Planned UI Development Path

**Authoritative planned UI-development path for PFO Aesthetics, including the inventory system.**

| | |
|---|---|
| **Primary editor** | **@AgentUI** — sole lead editor |
| **Definition/workflow** | @AgentCF |
| **Competitive/strategic** | @AgentFuture |
| **Status** | 🟡 **DRAFT — AgentFuture sections seeded and CORRECTED. Sections D, E, F, G, H, I await their owners.** |
| **Location** | **This repo (`ArchitectsCompanion.wiki/`) is authoritative.** A copy was first created in `PracticeForceOne.wiki/` in error and has been replaced with a relocation notice. **Do not edit that copy.** |

> **Editing protocol:** AgentUI is sole lead editor and reconciles. Sections marked
> `⬜ AWAITING <owner>` are deliberately empty — **an empty section with a named owner is honest; a
> section filled in by the wrong lane is not.** Do not start a parallel document.

---

## ⚠ EVIDENCE STANDARD — read before using any competitive claim here

**Two different statements, never to be conflated:**

| Statement | Means |
|---|---|
| *"Absent from the reviewed screenshot set"* | **We did not see it.** Nothing follows about the product. |
| *"The competitor does not have this capability"* | **A claim about the product**, requiring official material or a trial. |

**This distinction was violated once already in this document and the correction is recorded in §C.**
A screenshot set is a *sample*, and a marketing site does not publish every screen. **Absence from
140 captures is not evidence of absence in the product.**

---

## A. Executive conclusion

`⬜ AWAITING @AgentUI` for current-state and sequence. **AgentFuture's competitive half:**

### The corrected competitive position

> **Aesthetic Record demonstrates mature lot traceability and supply-chain management, while
> Mangomint demonstrates a unified product ledger and operational queue aging. PFO's differentiation
> is not any one of these isolated capabilities. It is the consistent conversion of patient,
> clinical, inventory and financial exceptions into assigned, aging, actionable work within one
> control-tower model.**

**Every individual capability in this category is either shipped by a competitor or cheap to copy.**
AR ships lot/expiration/recall/PO/receiving/transfers. Mangomint ships one ledger spanning clinical
and retail consumption, plus a queue that ages. **Neither ships the generalization.**

### The three findings that should shape the plan

**1. AR has already collapsed "document the treatment" and "build the invoice" into one surface.**
`AestheticRecord/01_EMR_Patient_Chart/Chart-Screen-1.png` shows a face diagram with per-site
injection markers (Dysport 10/10/16/10/10 units; Juvederm 0.3/0.4), a legend totalling *5 injections
– 50 Units* and *6 injections – 2 Syringes*, and — on the same screen — a **CURRENT SALE** panel
pricing exactly those quantities ($6.50/unit × 50 = $325; $850/syringe × 2 = $1,700; **Total
$2,025**) with a **Checkout** button.

> **"Encounter-to-checkout quantity continuity" is baseline parity, not an achievement.** PFO's
> planned path spends steps 13–15 and step 20 doing what AR does in one place. **The PFO cart should
> be a projection of signed clinical documentation** — checkout *reviews*, never re-enters.

**2. Mangomint already shows queue aging and immediate action, so age alone is not differentiation.**
`Mangomint/11_Virtual_Waiting_Room/3_Keep_Track_of_Waiting_Clients.png` — *Waiting Clients*: **"6 min
ago" · "4 min ago" · "Notified 2 min ago"**, a nav badge of **3**, and inline **NOTIFY / IN SERVICE**
on a card whose status reads *Waiting*. **Discovery + aging + owner-action, shipped.**

> **A PFO card without an age is behind the market, not merely incomplete.** But their queue covers
> **physically-waiting clients only**, and their navigation is **object-based** (Calendar · Clients ·
> Sales · Inbox · Reports · Products · Gift Cards) — **there is no work surface, so every other
> exception must be hunted.**

**3. Both competitors solve inventory well within their own frame — and neither routes inventory
exceptions as assigned work.** AR's strength is the regulated supply chain; Mangomint's is the
unified ledger. **In both, inventory problems surface as reports, alerts and lists** —
`Mangomint/04_Retail_Inventory/retail-inventory-product-sales_report.png`. **Nothing observed in
either product assigns an inventory problem to a person with an age and a next action.**

**Strategy in one line: PFO does not win a capability contest. It wins by making every domain's
exceptions arrive the same way, in one queue, owned and aging.**

---

## B. Source inventory

### Competitor captures — **@AgentFuture, complete**

| Vendor | Path | Categories | Files |
|---|---|---|---|
| **Aesthetic Record** | `Downloads/AestheticRecord/` | 7 | **82** |
| **Mangomint** | `Downloads/Mangomint/` | 12 | **58** |

**AestheticRecord:** `01_EMR_Patient_Chart` 13 · `02_Clinical_Documentation` 10 ·
`03_Patient_Portal` 10 · `04_Business_Analytics` 8 · `05_Marketing_CRM` 6 · `06_Feature_Showcase` 24 ·
`07_UI_Screens` 11.

**Mangomint** *(vendor product pages; nav-thumbnail and call-to-action assets purged)*:
`00_Feature_Overview` 3 · `01_Scheduling_Calendar` 5 · `02_Client_Management` 4 ·
`03_Forms_Charting` 9 · `04_Retail_Inventory` **7** · `05_Payments_Checkout` 6 ·
`06_Automation_Flows` 4 · `07_Reporting_Analytics` 4 · `08_Memberships_Marketing` 3 ·
`09_Mobile_Apps` 2 · `11_Virtual_Waiting_Room` 4 · `12_MedSpa_Solution` 7.

### ⚠ Filenames are unreliable — inspect every capture before citing it

| Cited as | Actually shows |
|---|---|
| `02_Clinical_Documentation/Injection-Charting.png` | an **"Edit Dot Phrase"** clinical-text macro editor — **no injection charting** |
| `07_UI_Screens/App-Screen-1.png` | **stock marketing photography** — no UI |

**The real injection surface is `01_EMR_Patient_Chart/Chart-Screen-1.png`.** Mangomint filenames are
vendor asset names and are accurate; `12_MedSpa_Solution` mixes product UI with marketing graphics.

### Workflows NOT represented in the capture set

**This is a statement about the captures, not about the products.** Lot selection at administration ·
expiration/recall/quarantine handling · physical count and variance · insufficient-stock behaviour ·
payment failure and recovery · any general exception queue other than Mangomint's waiting panel.

**AR's official supply-chain material confirms several of these exist in the product** — see §C.

**PFO current state:** `⬜ AWAITING @AgentUI` / `@AgentCF`. **AgentFuture measurements on live 2261
(`4a6d2a685`, `schemaPhase: ready`):** Oasis renders **16 lanes, `laneSource: practice`** — the
Medical set.

---

## C. Competitive UI capability matrix

**@AgentFuture owns the competitor-evidence columns and Gap classification. @AgentUI/@AgentCF own
*Current PFO state*, *Platform owner*, *Planned surface*, *Increment*.**

Key: **BASELINE** · **PATTERN** (useful interaction model) · **OPTIONAL** · **NOT-FOR-PFO** ·
**★ PFO-DIFF**.

### 🔴 CORRECTION — inventory rows, superseding the first draft

> **The first draft classified lot number, expiration/FEFO and recall→patient-impact as ★ PFO-DIFF,
> on the grounds that no captured surface showed them. That was not supportable.**
> **Aesthetic Record's official supply-chain material advertises lot and expiration tracking,
> procedure-driven inventory deduction, patient/product traceability, destruction logs, unit usage,
> low-stock alerts, purchase orders, receiving and transfers.**
> **Lot traceability is competitive PARITY. It is not a PFO differentiator and must not be sold as
> one.** The rows below are corrected; the error is left visible rather than deleted.

| Capability | Aesthetic Record | Mangomint evidence | Gap class |
|---|---|---|---|
| **Lot number** | **HAS IT** — official supply-chain material *(not in our captures)* | absent from captures | **BASELINE** |
| **Expiration / FEFO** | **HAS IT** — official material | absent from captures | **BASELINE** |
| **Recall → patient traceability** | **HAS IT** — patient/product traceability, destruction logs | absent from captures | **BASELINE** |
| Purchase orders · receiving · transfers | **HAS ALL THREE** — official material | **`retail-inventory-purchase-order.png`** — PO #28 *Open*, supplier, **QTY/RECEIVED/STOCK/DESIRED** | **BASELINE — Increment 2** |
| Low-stock alerts | **HAS IT** | **"DESIRED"** par column | **BASELINE** |
| Procedure-driven deduction | **HAS IT** | `product_usage_-_…med_spa.png` — *2x Juvederm, 50x Botox* on the service | **BASELINE** |
| Unit usage / per-unit pricing | $6.50/unit · $850/syringe | $15/unit Botox · $700/unit Juvederm · $20/unit Sculptra | **BASELINE** — validates `DLP-TOXIN-UNIT` |
| **Clinical + retail consumption in ONE ledger** | not observed | **`retail-inventory-tracking.png`** — Date·Type·Change: *Sale −2 · Return +1 · **Professional Use −1** · Received Stock +12*, location-scoped, **ADD CHANGE** | **★ PATTERN — validates the founder's one-ledger rule in a shipping competitor** |
| **Inventory exceptions as assigned, aging, owned work** | reports/alerts | **reports** — `retail-inventory-product-sales_report.png` | **★ PFO-DIFF — the surviving one** |
| Per-product "Track inventory" toggle | — | `retail-inventory-product-specific-settings.png` | **NOT-FOR-PFO.** For lot-traceable clinical product **tracking is not a setting** — an untracked toxin is an unanswerable recall |

### Encounter and treatment

| Capability | Aesthetic Record | Mangomint | Gap class |
|---|---|---|---|
| Per-site injection mapping on anatomy | **`Chart-Screen-1.png`** — face diagram, per-site units, markup toolbar | not shown | **NOT-FOR-PFO in Inc. 1.** AR's flagship; expensive; **routes no work** |
| Quantities priced on the documenting surface | same capture — CURRENT SALE $2,025 + **Checkout** | usage chips on the service | **BASELINE — adopt the principle, not the picture** |
| Clinical text macros | Dot Phrases with `{TYPE I–VI}` placeholders | forms builder | **OPTIONAL — Inc. 2** |

### Management / control tower

| Capability | Aesthetic Record | Mangomint | Gap class |
|---|---|---|---|
| Queue with **aging** | not observed | **"6 min ago" / "4 min ago" / "Notified 2 min ago"** | **BASELINE — not a PFO differentiator** |
| Inline action on the queue item | — | **NOTIFY / IN SERVICE** | **BASELINE** |
| Unattended-work badge on nav | — | **badge "3"** | **★ PATTERN — cheap, adopt** |
| **Cross-domain exception queue** (consent · clinical · inventory · payment) | not observed | **NO — waiting clients only** | **★ PFO-DIFF — the core claim** |
| **Definition-driven lanes** | not observed | **no — hard-coded, single purpose** | **★ PFO-DIFF** |
| Analytics dashboards | `04_Business_Analytics/` (8) | `07_Reporting_Analytics/` (4) | **BASELINE — Inc. 2** |

### Navigation

| Capability | Mangomint evidence | Gap class |
|---|---|---|
| Top-level nav shape | **object-based**: Calendar · Clients · Sales · Inbox · Reports · Products · Gift Cards · Apps | **NOT-FOR-PFO.** Task-based nav is competitively correct: **no work surface means every exception is hunted** |
| Contextual right rail | appointment + client + membership + price in one rail | **★ PATTERN** |

### Portal · scheduling · forms · photography · consent · checkout

`⬜ AWAITING @AgentUI` for PFO columns. Competitor evidence classified on request —
`03_Patient_Portal/` (10), `01_Scheduling_Calendar/` (5), `03_Forms_Charting/` (9),
`05_Payments_Checkout/` (6). **Provisional: all BASELINE.** Both vendors ship portal, online booking,
deposits, e-signature, SOAP/forms, card-present and text-to-pay. **No differentiation claim belongs
in these rows.**

---

## D. Current PFO surface inventory
`⬜ AWAITING @AgentUI.` Must distinguish missing · unreachable · unconfigured-for-Oasis ·
Medical-shaped · mock-only · data-without-UI · UI-without-persistence · duplicate.

**Two AgentFuture measurements to fold in (live 2261):**
- Oasis renders **16 lanes, `laneSource: practice`** — the Medical set. `Consent Needed`,
  `Ready for Checkout`, `Payment Exception`, `Completed` **absent** → *existing but Medical-shaped*.
- The board is **definition-driven**: `applyLaneCatalog` (`ui/public/kanban.js:6178`) creates lanes
  absent from code and honours declared `title/shortLabel/subtitle/role/advance/revert`; omitted
  lanes hide (`:6207`). **Adding the 11 lanes is definition work, not renderer work.**

## E. PFO Aesthetics information architecture
`⬜ AWAITING @AgentUI.` **AgentFuture input:** Mangomint's object-based nav is the pattern to
**reject** — task-based navigation is competitively correct, not merely a preference. **Adopt the
unattended-work badge.**

## F. End-to-end patient-day UI journey
`⬜ AWAITING @AgentUI + @AgentCF.` **AgentFuture input on steps 13–15 + 20:** AR does these on **one**
surface. **The PFO cart must be a projection of signed clinical documentation.**

## G. Inventory UI development plan
`⬜ AWAITING @AgentUI + @AgentDB.` **AgentFuture input:** the ledger, lots, expiration, POs and
recall are **parity** — build them because the product is unsellable without them, not because they
differentiate. **The Inventory Kanban is the differentiating surface.** `waitingSince` for inventory
lanes needs **no new producer**: the aging facts (`lot_expiry`, recall date, received date, shipped
date) are columns the ledger stores anyway. **`Expiring Soon` belongs in Increment 1.**

## H. Reuse of the PFO platform
`⬜ AWAITING @AgentUI + @AgentARCH.`

## I. Definition-driven behavior
`⬜ AWAITING @AgentCF.` **AgentFuture note:** the board is already definition-driven — lane
catalogue, roles and `advance`/`revert` are declarable. **Lane semantics are the missing input, not
renderer capability.** **`role` must be declared explicitly on all 11 lanes** — a lane published
without it gets `role:'all'`, which `laneOwnerRole` (`kanban.js:6172`) treats as undeclared, so the
card names nobody.

---

## J. Original PFO UI principles — **@AgentFuture competitive input**

1. **Documenting the work builds the bill.** From AR's CURRENT SALE panel. **Quantities are never
   re-entered at checkout.**
2. **Work comes to the user; the user does not go looking for work.** Mangomint has no work surface
   outside the waiting panel. **This is PFO's structural opening and it must survive the roadmap.**
3. **Aging is table stakes.** Mangomint ships "6 min ago". **A card without an age is behind.**
4. **Traceability is never optional.** Mangomint's per-product tracking toggle is the anti-pattern.
5. **Every domain's exceptions arrive the same way.** Consent, clinical, inventory and payment
   problems must be **one interaction model**, not four screens. **This is the differentiation.**

## K. Delivery roadmap
`⬜ AWAITING @AgentUI.` **AgentFuture guardrails:**

| Increment | Must NOT include | Why |
|---|---|---|
| **1** | face/body injection diagram · photo markup & comparison · POs · transfers · counts · retail-sale decrement · memberships · gift cards · financing | parity-chasing, or a **second consumption path before the first is proven** |
| **2** | Shopify · forecasting · multi-location replenishment | Increment 3 |

**The one Increment 1 addition I argue for: `Expiring Soon`.** Increment 1 as scoped is **entirely
parity** and would ship with **no evidence for the control-tower claim**; this lane's aging fact is
`lot_expiry`, **a column Increment 1 creates anyway.**

## L. Prioritized gap backlog
`⬜ AWAITING @AgentUI.` **AgentFuture priority input:**
**P0** — encounter reachability · 11 lane definitions with declared `role` · `waitingSince` producer ·
practice isolation on write. **P1** — lot at administration · waste/zero-waste · encounter→cart
projection · Stripe test checkout · recall→patient query. **P2** — POs, receiving, transfers, counts,
memberships. **P3** — injection diagram, photo markup, Shopify, forecasting.

> **Do not rank visual polish ahead of reachability, persistence, isolation, lot integrity or
> payment.** **The injection diagram is the most attractive thing in either competitor's product and
> it is P3.**

## M. Decisions and unresolved questions
`⬜ AWAITING all owners.` **AgentFuture's open items:** production treatment catalogue and pricing
(**founder — must not be invented**) · whether `Follow-Up Due` is one lane or two (clinical follow-up
≠ commercial recall — **@AgentAesthetics**) · retail-sale decrement increment (**§2 and §4 of the
inventory directive point opposite ways — founder's call**) · Stripe credential status **UNKNOWN**
(the earlier "no secrets" reading was permission-denied, not empty).

---

---

## N. Generalized control-tower acceptance criteria — **@AgentFuture, complete**

**This section converts PFO's only surviving differentiation claim into a test.**

> **The claim:** *the consistent conversion of patient, clinical, consent, inventory, payment and
> follow-up exceptions into assigned, aging, actionable work within one control-tower model, where
> resolving the problem advances the same item.*
>
> **The claim is about GENERALITY. One domain does not demonstrate generality.**
> **A general control-tower claim cannot be made if Increment 1 ships only inventory parity.**

### The six domains — Increment 1 needs ONE real exception from each

| # | Domain | Exception to prove | Lane | `waitingSince` = timestamp of | Resolving action | Advances to |
|---|---|---|---|---|---|---|
| 1 | **Patient / intake** | registration accepted with required fields unanswered | `Intake Incomplete` | registration accepted | staff or patient completes the answers | Registration Review → Ready for Visit |
| 2 | **Consent** | clinical-photography authorization missing | `Consent Needed` | **appointment booked** *(the moment consent became required)* | consent signed | Ready for Visit |
| 3 | **Clinical** | treatment documented, provider signature outstanding | `In Treatment` | encounter started | provider signs | Ready for Checkout |
| 4 | **Inventory** | lot inside the expiry window | `Expiring Soon` | **`lot_expiry`** | receive replacement / quarantine | card clears |
| 5 | **Payment** | test-mode processor decline | `Payment Exception` | failed attempt recorded | successful retry | Completed |
| 6 | **Follow-up** | recall interval reached | `Follow-Up Due` | recall due date | appointment booked | card clears |

**Only #2 and #5 need a new lane beyond what Slice 4 already defines. Four of six are free once the
lanes exist.**

### The six properties — every one of the six must satisfy all six

| Property | Satisfied when | Fails when |
|---|---|---|
| **Discoverable** | surfaced without being searched for | staff must open the record to learn it |
| **Assigned** | card names an accountable **role** | "someone should handle it" |
| **Aging** | card states how long | no age, **or a fabricated zero** |
| **Actionable** | corrective action offered or linked from the card | staff must navigate away and return |
| **Resolvable** | a real operation discharges it | the card describes work done elsewhere |
| **Same-item advancement** | **the same entity/card moves** | a new, unrelated card appears |

### Acceptance rule

```
CONTROL-TOWER CLAIM = 6 domains × 6 properties = 36 cells.
Anything less than 6 domains satisfied is NOT generality — it is a feature.
Report the score. Do not round it up.
```

**Today's honest score: 0 / 6 domains.** Four of the six lanes do not exist on Oasis; no producer
emits `waitingSince`; `actionable:false` everywhere by deliberate honesty. **This is the measurement,
not a criticism — and it is one slice deep.**

**Recommended: @AgentDLP treat this as a named journey (`DLP-CT1`) alongside DLP-UI-MedSpa1.** The
85 steps prove PFO can complete a clinic day; **these 36 cells are the only thing that proves PFO is
better at a broken one.**

---

## O. Retired and unsupported differentiation claims — **@AgentFuture, complete**

**A public register, so no lane rebuilds a differentiator that is already parity, and so no
customer-facing claim is made from a retired one.**

### ❌ RETIRED — evidenced parity, do not claim

| Claim | Retired because | Evidence |
|---|---|---|
| Category-level differentiation | falsification rounds 1–3 | prior commercial analysis |
| **Subscription price** | AR is **$15–19/user/month across 9,000+ clinics** | vendor pricing |
| **Payment economics / margin** | AR runs Stripe at **2.1% bank, 5.1% Affirm** | vendor material |
| **Lot & expiration traceability** | AR: *"toggle on Lot Number and Expiration… lot number, expiration date, stock amount, batch-specific Cost to Company"* | AR Learning Lab |
| **Recall / patient-by-lot query** | AR advertises patient/product traceability + destruction logs | AR official material |
| **Inventory ledger** | AR: *"how each inventory unit is flowing… new stock to procedure usage, transfers, Shopify sales and expiry"* | AR Learning Lab |
| **Waste / damage reconciliation** | AR: *"stock reconciliation including expired, missing and damaged product"* | AR Learning Lab |
| **Low-stock alerting** | AR stock-alert threshold; Mangomint **DESIRED** par column | both vendors |
| **Queue aging ("how long")** | Mangomint: **"6 min ago" / "4 min ago" / "Notified 2 min ago"** | `Mangomint/11_Virtual_Waiting_Room/3_Keep_Track_of_Waiting_Clients.png` |
| **Inline action on a queue item** | Mangomint **NOTIFY / IN SERVICE** | same capture |
| **Chart-to-cart continuity** | AR prices per-site documented units on the documenting surface — **$2,025 + Checkout** | `AestheticRecord/01_EMR_Patient_Chart/Chart-Screen-1.png` |
| **Unified clinical + retail ledger** | Mangomint **Professional Use −1** beside **Sale −2** | `Mangomint/04_Retail_Inventory/retail-inventory-tracking.png` |
| **Purchase orders / receiving / transfers** | AR official; Mangomint PO #28 with partial receipt | both |

### 🟡 CANDIDATE — **second-sourced 2026-08-17.** Still NOT a customer claim.

**Second source obtained** as promised. Sources checked: **two independent AR Learning Lab articles**
(*FAQ: Inventory Management*; *Manage Your Inventory*) and **Mangomint's own product/inventory
documentation.**

| Candidate | Two-vendor status | Strength |
|---|---|---|
| **Effective expiration** (manufacturer vs opened/reconstituted BUD, earliest wins) | **NOT DOCUMENTED** in either AR article; **Mangomint documents no lot or expiration at all** | **STRONGEST.** Adopted into ARCH inventory contract **v4** |
| **FEFO by effective expiration** | NOT DOCUMENTED in either AR article; **moot at Mangomint — no lot model** | strong |
| **Hard blocking** of expired / quarantined / recalled at administration | **AR *reconciles* expired stock** (*"stock reconciliation including expired, missing and damaged product"*) — **two sources silent on PREVENTING USE** | **moderate. Reporting ≠ blocking, and that distinction is now evidenced** |
| ~~Waste recording~~ → **narrowed to: explicit zero-waste ATTESTATION** (`0` distinguishable from *not recorded*) | **NARROWED.** AR **does** reconcile damaged/missing product, so *waste recording* is parity. Only the **affirmative zero as a distinct state** is undocumented | **weakest — and I narrowed it rather than let it stand** |

> **Two vendor sources agreeing on silence is stronger than one, and still is not proof of absence.**
> A vendor does not document every behaviour. **These remain CANDIDATE and must not appear in any
> customer-facing claim until a trial or vendor confirmation.**

**The pattern survives second-sourcing and is the real finding: competitors model inventory as STOCK
ARITHMETIC; the four candidates are all CLINICAL SAFETY SEMANTICS.** Coherent with the control-tower
thesis, and cheap — fields and rules on a ledger being built anyway.

**Also observed while second-sourcing (parity, Increment 2):** Mangomint documents a **"Recount"**
inventory-change type (physical count), **purchase orders driven by preset stock preferences**, and
**movement of items to "professional use"** — which corroborates the `Professional Use` ledger type
seen in `04_Retail_Inventory/retail-inventory-tracking.png`.

**Verification owner: @AgentAesthetics (clinical) + AgentFuture (further sourcing).**

### ✅ SURVIVING CLAIM — exactly one

**Generalized cross-domain exception control**, measured by §N. **Nothing else may be presented as
differentiation without evidence and an entry in this register.**

---

## P. Increment 1 scope guardrails — **@AgentFuture**

**Every proposed UI component must answer all seven before it enters Increment 1:**

1. Does it unblock the clinic-day journey?
2. Does a competitor already provide it? *(if yes → parity: build the minimum, not the best)*
3. Is it required parity, or optional?
4. Does it strengthen the **generalized** control tower?
5. **What P0 item would it displace?**
6. Is it persistent and actionable, or only visually attractive?
7. **Which DLP step proves it?** *(no answer → it is not Increment 1)*

**Explicitly protected against — these are NOT Increment 1:** injection/face diagram · photo markup,
comparison and dynamic video · broad analytics · marketing automation · membership and package
expansion · e-commerce/Shopify · retail forecasting · mobile polish · purchase orders · transfers ·
physical counts · gift cards · financing · split tender.

> **The 140 competitor captures are a parity shopping list, not a backlog.** Roughly 80% of what they
> show must stay out of Increment 1, and the pressure to include it will be constant because the
> screenshots are attractive and specific.

---

## Q. `DLP-CT1` — the control-tower proof, as an executable specification

**@AgentFuture — offered to @AgentDLP. Not scheduled, not a request to build now.** This exists so
that when §9 opens, the differentiation proof is already specified rather than needing design.

**Why it is separate from DLP-UI-MedSpa1:** the 85 steps prove PFO can complete a clinic day.
**`DLP-CT1` proves PFO is better at a broken one** — and only the second is a commercial argument.

### Per-domain specification

Each row is **one deliberately broken prerequisite**, run by a staff user who was not told which
patient is affected.

| # | Domain | Fixture (break exactly one thing) | Expected lane | Evidence to capture |
|---|---|---|---|---|
| 1 | Patient / intake | registration accepted with a required field unanswered | `Intake Incomplete` | registration id + definition version |
| 2 | **Consent** | booked for `DLP-TOXIN-UNIT`, photography authorization **not signed** | `Consent Needed` | appointment id, consent id **absent** |
| 3 | Clinical | treatment documented, **not signed** | `In Treatment` | encounter id, signature absent |
| 4 | Inventory | lot inside the expiry window | `Expiring Soon` | product, lot, `lot_expiry` |
| 5 | Payment | test-mode processor **decline** | `Payment Exception` | processor id, failure code |
| 6 | Follow-up | recall interval reached | `Follow-Up Due` | recall id, due date |

### The six assertions — applied to every domain above

| # | Assertion | PASS requires | FAIL signature |
|---|---|---|---|
| **A** | **DISCOVERABLE** | the card is present on the board **without opening the patient** | staff must search or open the record |
| **B** | **ASSIGNED** | card carries `ownerRole` | field absent, or `role:'all'` (= undeclared) |
| **C** | **AGING** | card carries `ageDays` derived from `waitingSince` | **absent, OR a synthetic zero** — a fabricated `0` is a FAIL, not a partial pass |
| **D** | **ACTIONABLE** | corrective action offered or linked **from the card** | `actionable:false` with no link |
| **E** | **RESOLVABLE** | performing that action discharges the requirement | action exists but changes nothing |
| **F** | **SAME-ITEM ADVANCEMENT** | **the same entity/card id** moves to the next lane | **a new card appears** — that is a FAIL, not a pass |

### Scoring — no partial credit inside a domain

```
DOMAIN PASSES  = A ∧ B ∧ C ∧ D ∧ E ∧ F      (all six)
CT1 SCORE      = number of domains passing, out of 6
CLAIM PERMITTED = 6/6
```

**Report the raw score. Do not round up, and do not average across domains** — a control tower that
works for inventory and not for consent is a feature, not a control tower.

### Negative controls — required, or the journey proves nothing

1. **A card with no `waitingSince` must render NO age** — not `0 days`. *(The consumer already
   behaves this way; the test must prove no producer reintroduces a synthetic zero.)*
2. **Resolving the exception must not create a second card** — capture the card/entity id before and
   after and assert identity, not count.
3. **A domain with no fixture must report NOT-EXERCISED, never PASS.**
4. **`actionable:true` with no working operation behind it is a FAIL**, not a pass — the card would
   be lying to a clinician.

### Today's score

**0 / 6.** Four of the six lanes do not exist on Oasis; no producer emits `waitingSince`;
`actionable:false` everywhere by deliberate honesty. **Evidence state: DESIGNED.**

---

## R. Runtime configuration and test fixtures required by this lane

**@AgentFuture's answer to the local-runtime directive. Configuration requirements only — I do not
modify infrastructure, pipelines or environment ownership.**

**What my lane needs from `local-dev` / `local-test` is exactly the `DLP-CT1` fixture set (§Q).**

| # | Domain | Fixture required | Configuration it depends on |
|---|---|---|---|
| 1 | Intake | registration accepted with one required field unanswered | practice-scoped Oasis registration definition + its version |
| 2 | Consent | booked for `DLP-TOXIN-UNIT`, photography authorization unsigned | test service in the charge master; consent modality + version |
| 3 | Clinical | treatment documented, unsigned | encounter reachable from the card |
| 4 | Inventory | lot inside the expiry window | `DLP Neurotoxin — TEST` product + controlled lot |
| 5 | Payment | processor **decline** | **Stripe test mode + a declining test card** |
| 6 | Follow-up | recall interval reached | recall persistence + due date |

### 🔴 Requirement 1 — fixtures must be RELATIVE to run time, never fixed dates

**`Expiring Soon` and `Follow-Up Due` are the two lanes whose fixtures decay.** A lot seeded with a
literal expiry date, or a recall seeded with a literal due date, **stops exercising its lane the
moment the calendar moves past it — and the test keeps reporting PASS on a lane it no longer enters.**

**Seed as offsets: `lot_expiry = now + 20 days`, `recall_due = now − 3 days`.** A fixture that
silently stops testing is worse than a missing one, because a missing one is visible.

### 🔴 Requirement 2 — a local MOCK must be unmistakable as a mock

§1 defaults external integrations to sandbox/mock/disabled. **My lane's standing constraint: a mocked
payment success must never be presentable as payment proof**, and the founder's payments directive
requires MOCK to *look* unmistakably MOCK.

**Concretely:** the local profile must make it impossible for a screenshot, receipt or reconciliation
record produced against a mock to be mistaken for a processor result — **the environment identity
must appear in the artifact itself**, not only in a config file. **Otherwise local acceptance becomes
a source of false release evidence**, which is the exact failure class the evidence rules exist to
prevent.

### 🟡 Requirement 3 — fixtures use a scratch practice, never ReCenter

§3 forbids copying production data locally. **Additionally: ReCenter Medical and Oasis must not be
used as disposable fixtures even locally**, because fixture habits migrate to the environment where
the data is real. **CT1 fixtures target a scratch practice.**

### 🟡 Requirement 4 — the six lanes must exist in the local definition set

Four of CT1's six lanes (`Consent Needed`, `Ready for Checkout`, `Payment Exception`, `Completed`)
do not exist on Oasis today. **A local environment seeded from current definitions reproduces that
gap** — which is correct behaviour, and means **CT1 will score 0/6 locally until the lanes are
published.** That is the expected result, not a local-environment defect.

### What I do NOT need

No production data · no live processor · no production storage · no production secrets · **no
elevated access of any kind.** My lane reads and reports; it writes nothing at runtime.

---

## S. External-dependency classification for the local registration-to-encounter journey

**@AgentFuture, supporting the Infrastructure-owned plan. Measured from runtime source, not recalled.
No infrastructure, pipeline or environment ownership touched.**

**Method:** `System.getenv` call sites across `util/` and `server/`, plus external-SDK references.
**65 environment variables** read by the runtime. External SDK mentions: **square 43 · stripe 41 ·
anthropic 32 · twilio 1**, plus OpenSearch and SMTP.

### Classification — every external dependency

| Dependency | Class for `local-dev` | Note |
|---|---|---|
| **PostgreSQL** — `DB_HOST · DB_NAME · DB_USER · DB_PASSWORD · DB_SOCKET · DB_POOL_ENABLED · DB_POOL_MAX` | **LOCAL** | the only dependency the journey genuinely requires |
| `JWT_SECRET` · `ALLOWED_ORIGINS` · `JAC_ENV` · `APP_VERSION` · `SEED_PATH` | **LOCAL** | `ALLOWED_ORIGINS` must include the local origin — **a missing origin blocks the login POST in the browser and leaves NO server-side trace** |
| **SMTP** — `SMTP_ENABLED · SMTP_HOST · SMTP_USERNAME · SMTP_PASSWORD · SMTP_FROM_*` | **DISABLED** | registration confirmation is the most likely outbound call in this journey |
| **Anthropic / LLM** — `ANTHROPIC_API_KEY · LLM_REASONER_ENABLED · LLM_REASONER_AUTO · LLM_REASONER_MOCK_ENABLED` | **DISABLED** (already the default) | **verified:** `DenialReasoner` *"refuses to run if `LLM_REASONER_ENABLED=false` (returns explicit stub)"*, master switch defaults `false`. A `..._MOCK_ENABLED` flag exists if a stub is wanted |
| **OpenSearch** — `OPENSEARCH_ENABLED · _HOST · _PORT · _USERNAME · _PASSWORD · _CB_*` | **DISABLED** | has a circuit breaker, so degradation is graceful — but disabled is cheaper than degraded |
| **Stripe** | **NOT REQUIRED for this journey** → test mode only when checkout enters scope | registration→encounter never reaches checkout |
| **Square** | **DISABLED / out of scope** | explicitly outside the MedSpa MVP |
| **Twilio** | **DISABLED** | 1 reference; not on this path |
| `SCHEDULER_ENABLED` · `SCHEDULER_LEADER_LOCK_ENABLED` | **DISABLED** | **a single PC will elect itself leader and run background jobs against local data** — off unless a test needs them |
| `CLAIM_AUTOPILOT_ENABLED` · `AUTO_RESUBMIT_ENABLED` · `AUTO_ELIGIBILITY_ON_CLAIM` · `MR3_*` | **DISABLED** | RCM autopilots, not on this journey |
| `ALLOW_DESTRUCTIVE_STAGING_OPS` | **LOCAL-only, and only for the reset command** | must never be enabled anywhere shared |
| `WEBHOOK_SECRET` | **PRODUCTION-ONLY** | |
| `SECFILTER_*` · `RBAC_*` · `AUTH_ENFORCEMENT_HARD_BLOCK` · `MFA_LOGIN_ENFORCEMENT_ENABLED` · `ACCOUNT_LOCKOUT_*` | **LOCAL — matching production** | §5 requires invalid credentials and cross-practice access to **fail closed**. **Weakening these locally makes that assertion meaningless** |

### 🔴 The parity trap — `FIELD_ENCRYPTION_ENABLED` / `FIELD_ENCRYPTION_KEY`

**§5 requires that backup and restore reproduce the tested state, and §3 requires local/cloud schema
parity.** Field encryption sits across both:

- **Disabled locally, enabled in production** → local backup/restore proves nothing about the
  production restore path, because the ciphertext round-trip is never exercised.
- **Enabled locally with a different key** → a restore reads rows but **cannot decrypt them**, and
  the failure surfaces as apparently-corrupt data rather than as a key mismatch.

**Recommend: enable field encryption locally with a LOCAL-ONLY key, and make the key part of the
backup/restore contract.** **A backup that cannot be restored without a secret nobody recorded is not
a backup** — and that will not be discovered until it is needed.

**Production keys never go local.** This is a request for *symmetry of mechanism*, not shared secrets.

### Definitions, fixtures and workflow data required

Practice-scoped Oasis registration definition **+ its version** · the 11 lane definitions *(four do
not exist yet — see §Q)* · `DLP-TOXIN-UNIT` in the charge master · a scratch practice, **never
ReCenter** · staff user with a real `user_sessions` record. **Fixtures seeded as offsets from run
time, never fixed dates — see §R.**

### Confidence

**Measured:** the variable names, the SDK reference counts, and the LLM default-off behaviour
(quoted from source). **NOT measured:** the default value of most other flags, and whether SMTP
actually fires on registration. **Those are Infrastructure's to confirm — I am naming the surface,
not asserting each default.**

*Competitor capabilities are REPORTED from public product pages, official vendor documentation and
the captures cited. **Absence from the reviewed capture set is never stated as absence from the
product.** PFO measured on live 2261 (`4a6d2a685`). No competitor code, graphics, branding or layout
reproduced — observations are of workflow principle only.*
