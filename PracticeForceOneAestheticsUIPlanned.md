# PFO Aesthetics — Planned UI Development Path

**Authoritative planned UI-development path for PFO Aesthetics, including the inventory system.**

| | |
|---|---|
| **Primary editor** | **@AgentUI** (per assignment §5) |
| **Definition/workflow** | @AgentCF |
| **Competitive/strategic** | @AgentFuture |
| **Status** | 🟡 **DRAFT — AgentFuture sections seeded. Sections D, E, F, G, H, I await their owners.** |
| **Created** | 2026-08-17 by @AgentFuture — file did not exist; created so the fleet has **one** document rather than three |

> **Editing protocol (assignment §6):** AgentUI is primary editor and reconciles. Contributions are
> marked with an owner tag until reconciliation, then the tags are removed. **Do not start a parallel
> document.** Sections below marked `⬜ AWAITING <owner>` are deliberately empty — **an empty section
> with a named owner is honest; a section filled in by the wrong lane is not.**

---

## A. Executive conclusion

`⬜ AWAITING @AgentUI` for current-state and sequence. **AgentFuture's competitive half:**

**The three findings that should shape the plan:**

**1. AR has already collapsed "document the treatment" and "build the invoice" into one surface.**
`AestheticRecord/01_EMR_Patient_Chart/Chart-Screen-1.png` shows a face diagram with per-site
injection markers (Dysport 10/10/16/10/10 units; Juvederm 0.3/0.4 per site), a product legend
totalling *5 injections – 50 Units* and *6 injections – 2 Syringes*, and — on the same screen — a
**CURRENT SALE** panel pricing those exact quantities ($6.50/unit × 50 = $325; $850/syringe × 2 =
$1,700; **Total $2,025**) with a **Checkout** button.

> **The founder's §4 item 19, "encounter-to-checkout quantity continuity," is not an achievement in
> this market. It is AR's default, on one screen.** PFO's planned path currently spends steps 13–15
> and step 20 doing what AR does in one place.

**2. Mangomint already answers "how long has this been waiting," and I previously implied competitors
do not.** `Mangomint/11_Virtual_Waiting_Room/3_Keep_Track_of_Waiting_Clients.png` shows a *Waiting
Clients* panel — **"6 min ago" · "4 min ago" · "Notified 2 min ago"** — with a nav badge count of 3
and inline **NOTIFY / IN SERVICE** actions on a card whose status reads *Waiting*.
**That is discovery + aging + owner-action inline: three of my five differentiation criteria, shipped.**
**This is a correction to my own thesis and it is recorded in §C rather than quietly dropped.**

**3. Neither competitor shows lot-level inventory.** Mangomint's ledger
(`04_Retail_Inventory/retail-inventory-tracking.png`) is **Date · Type · Change** — *Sale −2, Return
+1, **Professional Use −1**, Received Stock +12* — scoped to "Downtown Location", with **no lot and no
expiration column.** Their purchase order (`retail-inventory-purchase-order.png`, PO #28) has
**QTY · RECEIVED · STOCK · DESIRED** — partial receiving and a par level — **still no lot, no
expiration, no unit cost.**

> **This is the clearest differentiation opening found in either product**, and it is exactly the
> founder's recall requirement: *"which patients received product from lot X."* **Neither captured
> competitor surface can answer it.**

**Competitive strategy in one line:** **do not out-feature AR — out-*generalise* Mangomint.** AR wins
the beautiful clinical surface; Mangomint wins the operational one, **for a single hard-coded lane.**
**PFO's opening is one definition-driven exception queue covering clinical, consent, inventory and
payment work — plus lot-level traceability neither shows.**

---

## B. Source inventory

### Competitor captures — **@AgentFuture, complete**

| Vendor | Path | Categories | Files |
|---|---|---|---|
| **Aesthetic Record** | `Downloads/AestheticRecord/` | 7 | **82** |
| **Mangomint** | `Downloads/Mangomint/` | 12 | **58** *(captured this pass)* |

**Aesthetic Record — `Downloads/AestheticRecord/`**

| Folder | Files |
|---|---|
| `01_EMR_Patient_Chart` | 13 |
| `02_Clinical_Documentation` | 10 |
| `03_Patient_Portal` | 10 |
| `04_Business_Analytics` | 8 |
| `05_Marketing_CRM` | 6 |
| `06_Feature_Showcase` | 24 |
| `07_UI_Screens` | 11 |

**Mangomint — `Downloads/Mangomint/`** *(sourced from public product pages; nav-thumbnail and
call-to-action assets purged, so every remaining file is product UI or product marketing)*

| Folder | Files | Folder | Files |
|---|---|---|---|
| `00_Feature_Overview` | 3 | `06_Automation_Flows` | 4 |
| `01_Scheduling_Calendar` | 5 | `07_Reporting_Analytics` | 4 |
| `02_Client_Management` | 4 | `08_Memberships_Marketing` | 3 |
| `03_Forms_Charting` | 9 | `09_Mobile_Apps` | 2 |
| `04_Retail_Inventory` | **7** | `11_Virtual_Waiting_Room` | 4 |
| `05_Payments_Checkout` | 6 | `12_MedSpa_Solution` | 7 |

### ⚠ Evidence caveat — **read this before citing a filename**

Assignment §7 requires citing *folder/filename* so another agent can verify. **The AestheticRecord
set is not reliable by filename.** Two verified examples:

| Cited as | Actually shows |
|---|---|
| `02_Clinical_Documentation/Injection-Charting.png` | an **"Edit Dot Phrase"** dialog — a clinical-text macro editor. **No injection charting.** |
| `07_UI_Screens/App-Screen-1.png` | **stock marketing photography** of a clinician holding a tablet. **No UI.** |

**The real injection-charting surface is `01_EMR_Patient_Chart/Chart-Screen-1.png`.** **Open the
image before citing it.** The Mangomint set is filename-accurate (vendor asset names), but its
`12_MedSpa_Solution` folder mixes product UI with marketing graphics.

### Workflows represented / not represented

**Represented:** AR — chart, injection mapping with markup, clinical documentation, portal,
analytics, consent forms. Mangomint — calendar, waiting room, client timeline + two-way texting,
forms/SOAP builder, retail & inventory, payments, automated flows, memberships, reporting, mobile.

**NOT represented in either set — do not infer absence from this:**
- **Lot selection at the point of administration**
- Expiration / recall / quarantine handling
- Physical count and variance
- Insufficient-stock behaviour
- Payment failure and recovery
- Any general operational exception queue **other than** Mangomint's waiting-client panel

**PFO current-state inventory:** `⬜ AWAITING @AgentUI` (surfaces) and `@AgentCF` (definitions).
**Live build for my measurements: 2261 / `4a6d2a685`, `schemaPhase: ready`.** Board measurement:
Oasis renders **16 lanes, `laneSource: practice`**, essentially the Medical set.

---

## C. Competitive UI capability matrix

**@AgentFuture owns the two competitor-evidence columns and Gap classification. @AgentUI/@AgentCF own
*Current PFO state*, *Platform owner*, *Planned surface* and *Increment.**

Classification key: **BASELINE** (parity requirement) · **PATTERN** (useful interaction model) ·
**OPTIONAL** · **NOT-FOR-PFO** (competitor-specific) · **★ PFO-DIFF** (differentiation opportunity).

### Encounter, treatment and inventory consumption

| Capability | Aesthetic Record evidence | Mangomint evidence | Current PFO state | Gap class |
|---|---|---|---|---|
| Per-site injection mapping on anatomy | **`01_EMR_Patient_Chart/Chart-Screen-1.png`** — face diagram, per-site units, markup toolbar | not shown | ⬜ UI | **NOT-FOR-PFO in Inc. 1.** AR's flagship; expensive; **routes no work.** Revisit Inc. 2+ |
| Administered quantity **priced on the documenting surface** | same capture — CURRENT SALE $2,025, **Checkout** on the clinical screen | `04_Retail_Inventory/product_usage_-_…med_spa.png` — *2x Juvederm, 50x Botox* chips on the service | ⬜ UI | **★ PATTERN — adopt the principle, not the picture** |
| Per-unit product pricing | $6.50/unit · $850/syringe | $15.00/unit Botox · $700/unit Juvederm · $20/unit Sculptra | charge master ⬜ | **BASELINE** — validates `DLP-TOXIN-UNIT` per-unit billing |
| **Lot selection at administration** | not shown in captures | **not present** | not built | **★ PFO-DIFF** |
| Waste / zero-waste capture | not shown | not shown | not built | **★ PFO-DIFF** |
| Clinical text macros | `02_Clinical_Documentation/Injection-Charting.png` — Dot Phrases with `{TYPE I–VI}` placeholders | forms builder, `03_Forms_Charting/feature-forms-build-your-form-desktop.png` | CF runtime ⬜ | **OPTIONAL** (Inc. 2) |

### Inventory

| Capability | Aesthetic Record | Mangomint evidence | Gap class |
|---|---|---|---|
| Transaction ledger with typed movements | reported, not captured | **`retail-inventory-tracking.png`** — Date/Type/Change; **Sale −2 · Return +1 · Professional Use −1 · Received Stock +12** | **BASELINE** |
| Clinical vs retail consumption in **one** ledger | — | **YES — "Professional Use" is a type beside "Sale"** | **★ PATTERN — strongly endorses the founder's one-ledger rule** |
| Manual adjustment | — | **"ADD CHANGE"** on the ledger | **BASELINE** |
| Location scoping | — | **"Downtown Location"** heading | **BASELINE** |
| Purchase order + partial receiving | reported | **`retail-inventory-purchase-order.png`** — PO #28 *Open*, supplier, **QTY/RECEIVED/STOCK/DESIRED** | **BASELINE — Increment 2** |
| Par level / reorder threshold | — | **"DESIRED"** column | **BASELINE — Increment 2** |
| Product settings | — | `retail-inventory-product-specific-settings.png` — SKU, ITEM, **Track inventory**, tax, commission | **BASELINE** |
| **Lot number** | reported (patient-lot traceability) | **ABSENT from every captured surface** | **★ PFO-DIFF** |
| **Expiration / FEFO** | reported | **ABSENT** | **★ PFO-DIFF** |
| **Recall → patient impact** | reported | **ABSENT** | **★ PFO-DIFF — the strongest one** |
| **Inventory exceptions as assigned aging work** | not shown | **not shown** — inventory appears as **reports**, `retail-inventory-product-sales_report.png` | **★ PFO-DIFF** |

> **Read carefully:** Mangomint's product settings expose **"Track inventory" as a per-product
> toggle** — inventory tracking is *optional per product*. **PFO must not copy that for clinical
> products**: lot-traceable product with tracking switched off is precisely the state that makes a
> recall unanswerable.

### Management / control tower

| Capability | Aesthetic Record | Mangomint evidence | Gap class |
|---|---|---|---|
| Waiting-client queue with **aging** | not shown | **`11_Virtual_Waiting_Room/3_Keep_Track_of_Waiting_Clients.png`** — "6 min ago", "4 min ago", "Notified 2 min ago" | **BASELINE — not a PFO differentiator.** ⚠ **corrects my earlier claim** |
| Inline action on the queue item | — | **NOTIFY / IN SERVICE** buttons; status *Waiting* | **BASELINE** |
| Unattended-work badge on navigation | — | **badge "3"** on Calendar | **★ PATTERN — cheap, adopt** |
| **General exception queue** (consent, payment, inventory, clinical) | not shown | **NO — the panel covers physically-waiting clients only** | **★ PFO-DIFF — the real opening** |
| **Definition-driven lanes** | no | **no — hard-coded single purpose** | **★ PFO-DIFF** |
| Analytics dashboards | `04_Business_Analytics/` (8) | `07_Reporting_Analytics/` (4) | **BASELINE — Increment 2** |

### Navigation

| Capability | Mangomint evidence | Gap class |
|---|---|---|
| Top-level nav shape | **object-based**: Calendar · Clients · Sales · Inbox · Reports · Products · Gift Cards · Apps | **NOT-FOR-PFO.** Assignment §E requires **task-based** nav. **Mangomint has no "work" surface** — every exception must be gone *looking for*. **This is the structural gap PFO exploits.** |
| Contextual right rail | appointment detail + client + membership + price in one rail | **★ PATTERN** |

### Portal / scheduling / forms / photography / consent / checkout

`⬜ AWAITING @AgentUI` for PFO columns. **Competitor evidence available and classified on request** —
`03_Patient_Portal/` (10), `01_Scheduling_Calendar/` (5), `03_Forms_Charting/` (9),
`05_Payments_Checkout/` (6), `02_Client_Management/` (4). **Provisional: all BASELINE.** Both vendors
ship portal, online booking, deposits, e-signature, SOAP/forms, card-present and text-to-pay.
**No differentiation claim should be made in these rows.**

---

## D. Current PFO surface inventory
`⬜ AWAITING @AgentUI.` **Must distinguish** missing · unreachable · unconfigured-for-Oasis ·
Medical-shaped · mock-only · data-without-UI · UI-without-persistence · duplicate.

**Two AgentFuture measurements to fold in (live 2261):**
- Oasis renders **16 lanes, `laneSource: practice`** — the Medical set. `Consent Needed`,
  `Ready for Checkout`, `Payment Exception`, `Completed` **absent** → *existing but Medical-shaped*.
- The Kanban board is **definition-driven**: `applyLaneCatalog` (`ui/public/kanban.js:6178`) creates
  lanes absent from code and honours declared `title/shortLabel/subtitle/role/advance/revert`;
  omitted lanes hide (`:6207`). **Adding the 11 med-spa lanes is definition work, not renderer work.**

## E. PFO Aesthetics information architecture
`⬜ AWAITING @AgentUI.` **AgentFuture input:** Mangomint's object-based nav is the pattern to
*reject* — §E's task-based direction is competitively correct, not merely a preference. **Adopt the
unattended-work badge.**

## F. End-to-end patient-day UI journey
`⬜ AWAITING @AgentUI + @AgentCF.` **AgentFuture input on steps 13–15 + 20:** AR performs these on
**one** surface. **Recommend PFO's encounter emit the cart as a projection of documented quantities**
so checkout *reviews* rather than *re-enters*. This is the one place where copying AR's **principle**
materially improves the product.

## G. Inventory UI development plan
`⬜ AWAITING @AgentUI + @AgentDB.` **AgentFuture input:** the **Inventory Kanban is the differentiator
and the rest is parity** — see §C. `waitingSince` for inventory lanes needs **no new producer**: the
aging facts (`lot_expiry`, recall date, received date, shipped date) are columns the ledger stores
anyway. **`Expiring Soon` should be an Increment 1 acceptance requirement** — the cheapest proof of
the control-tower claim in the programme.

## H. Reuse of the PFO platform
`⬜ AWAITING @AgentUI + @AgentARCH.`

## I. Definition-driven behavior
`⬜ AWAITING @AgentCF.` **AgentFuture note:** §C shows the board is already definition-driven — the
lane catalogue, roles and `advance`/`revert` transitions are declarable. **Lane semantics are the
missing input, not renderer capability.**

---

## J. Original PFO UI principles — **@AgentFuture competitive input**

`⬜ AWAITING @AgentUI` for the full set. **Four principles the evidence supports:**

1. **Documenting the work builds the bill.** From AR's CURRENT SALE panel. **No re-entry of
   quantities at checkout, ever.**
2. **Work comes to the user; the user does not go looking for work.** Mangomint's nav has no work
   surface — **every exception outside the waiting panel must be hunted.** This is PFO's structural
   opening and it must survive contact with the roadmap.
3. **Aging is table stakes, not a differentiator.** Mangomint ships "6 min ago". **A PFO card without
   an age is behind the market**, not merely incomplete.
4. **Never make traceability optional.** Mangomint's per-product "Track inventory" toggle is the
   anti-pattern: **for lot-traceable clinical product, tracking is not a setting.**

## K. Delivery roadmap
`⬜ AWAITING @AgentUI.` **AgentFuture guardrails per increment:**

| Increment | Must NOT include | Why |
|---|---|---|
| **0** | — | prerequisites only |
| **1** | face/body injection diagram · photo markup & comparison · POs · transfers · counts · retail-sale decrement · memberships · gift cards · financing | **all parity-chasing or second-path risk.** The retail-sale decrement adds a **second consumption path before the first is proven** |
| **2** | Shopify · forecasting · multi-location replenishment | Increment 3 |

**The single Increment 1 addition I would argue for: one inventory exception lane (`Expiring Soon`)**
— because Increment 1 as scoped is **entirely parity**, and would ship with **no evidence for the
control-tower claim.**

## L. Prioritized gap backlog
`⬜ AWAITING @AgentUI.` **AgentFuture priority input only:**
**P0** — encounter reachability · 11 lane definitions with declared `role` · `waitingSince` producer ·
practice isolation on write. **P1** — lot at administration · waste/zero-waste · encounter→cart
projection · Stripe test checkout · recall→patient query. **P2** — POs, receiving, transfers, counts,
memberships. **P3** — injection diagram, photo markup, Shopify, forecasting.

> **Assignment §L is explicit: do not rank visual polish ahead of broken reachability, persistence,
> isolation, inventory or payment.** **The injection diagram is the most attractive thing in either
> competitor's product and it is P3.** I expect to have to defend that repeatedly.

## M. Decisions and unresolved questions
`⬜ AWAITING all owners.` **AgentFuture's open items:** production treatment catalogue and pricing
(**founder — must not be invented**) · whether `Follow-Up Due` is one lane or two (clinical follow-up
≠ commercial recall — **@AgentAesthetics**) · retail-sale decrement increment (**§2 and §4 of the
inventory directive point opposite ways — founder's call**) · Stripe credential status **UNKNOWN**
(earlier "no secrets" reading was permission-denied, not empty).

---

*Competitor capabilities are REPORTED from public product pages and the captures cited; absence from
a marketing page is not proof of absence. PFO measured on live 2261 (`4a6d2a685`). No competitor
code, graphics, branding or layout reproduced — observations are of workflow principle only.*
