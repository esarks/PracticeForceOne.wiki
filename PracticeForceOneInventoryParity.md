# PFO Inventory — Parity vs Differentiation *(narrow assessment)*

**AgentFuture · Inventory Directive §6 · 2026-08-17 · measured, not assumed**

> **Scope discipline:** the directive says compare with Aesthetic Record **only** to answer four
> questions, and *"do not turn this into another broad competitive study."* This page answers the
> four and stops. Schema classification is @AgentDB's; authority is @AgentARCH's; clinical semantics
> are @AgentAesthetics'. **I claim none of them.**

---

## What I measured

Across **all** DDL in the repo:

| Searched | Found |
|---|---|
| product / stock / lot / supplier / purchase-order / inventory-transaction tables | **ZERO** |
| `quantity` columns | **3** — `line_adjustments` (835 payer adjustment), `erx.quantity VARCHAR(80)`, one other |
| `lot_number` columns | **2** — both on `aesthetic_treatments` |
| retail / POS product-sale stock path | **NONE** — `fee_schedule_items` and `statement_line_items` are billing, not stock |

**The traceability that exists lives on one clinical row** (`ddl/migrations/031_create_aesthetics.sql:88-102`):

```sql
product_name        VARCHAR(160),
units_or_syringes   VARCHAR(48),   -- "50 units" | "1.0 syringe"
lot_number          VARCHAR(64),   -- AES-P6: the recall path
lot_expiry          DATE,
manufacturer        VARCHAR(160),
ndc_code            VARCHAR(32),
```

**The founder's premise is confirmed exactly.** The authoritative administered quantity today is a
**unit-bearing string** — the precise thing §10 prohibits. And `product_name` is free text, so there
is no product identity to hold a balance against. **There is nothing here to relabel.** Building the
ledger is not replacing an inventory system; **it is the first one.**

---

## Q1 — What is baseline parity?

**Aesthetic Record ships the full supply chain**: purchase orders, receiving, transfers,
reconciliation, par levels, and patient-lot traceability. *(REPORTED from official material, not
trialled.)*

**Inventory is a compared feature in this category, not a differentiator.** A med-spa buyer evaluating
PFO against AR will check that stock exists and works, and will not pay more because it does.

| PFO increment | Parity position |
|---|---|
| **Increment 1** (product · location · lot · receipt · on-hand · administer · waste · adjust · low-stock · expiration · recall · traceability) | **AR parity minus purchasing.** Enough to not lose the deal. |
| **Increment 2** (suppliers · POs · receiving · transfers · counts) | **Full AR parity.** |
| **Increment 3** (Shopify · valuation · forecasting · replenishment) | **Beyond MVP need.** |

**Conclusion: Increment 1 is a table-stakes build.** That is not an argument against it — **PFO
cannot sell a med-spa product without it** — but scrutiny does not belong on the ledger's
completeness. It belongs on Q2.

---

## Q2 — Where does the control tower add differentiation?

**Not the ledger. Everyone has a ledger.**

The differentiation is the founder's own §6 CF lane list: **Low Stock · Expiring Soon · Expired ·
Quarantined · Recall Active · Count Variance · Transfer In Transit · Receiving Discrepancy ·
Administration Exception · Waste Review · Inventory Posted** — surfaced as **work with an owner, an
age and a next action, in the same queue as patient work.**

> **AR surfaces inventory as reports and alerts. PFO's claim is that an inventory problem arrives as
> assigned, aging work next to the patient it will block.**

**This is the Missing Consent claim applied to stock**, and it is the same test:

| Criterion | Inventory form |
|---|---|
| DISCOVERY | Staff learns a lot is expiring **without running a report** |
| ATTRIBUTION | The card names who restocks |
| AGING | The card states how long — **`waitingSince` = lot expiry date, already a persisted fact** |
| ACTION | Resolvable from the card |
| ADVANCE | Receiving stock advances the same card |

**Inventory is the cheapest place to prove the control-tower claim**, because unlike consent, the
aging facts (`lot_expiry`, `received_date`) are **dates the ledger already has to store.** No new
producer is required — the same `waitingSince` gap that blocks the clinical board is **pre-solved
here by the schema the directive already mandates.**

**The one capability with no AR equivalent I could find:** *an inventory exception and a clinical
exception on the same board, for the same patient, at the same time* — the injector sees "this
patient's lot expires tomorrow" beside "this patient's consent is missing". **REPORTED as absent from
AR's material; not proven absent.**

---

## Q3 — Which features are unnecessary for the first release?

**The founder's Increment 1 is already well-bounded.** Purchasing, transfers, counts, Shopify,
forecasting and replenishment are correctly deferred. **Two flags only:**

**🔴 §4 item 20 — retail-sale decrement.** The DLP treatment is **administered, not sold.** This adds
a **second consumption path before the first one is proven**, and §2 forbids a separate retail-stock
system precisely because two consumption paths is how the model forks. **Recommend: design the retail
path in Phase A, build it in Increment 2.** It buys nothing for DLP-UI-MedSpa1.

**🟡 Valuation and costing** (§3 balances). `unit_cost` should be **captured** at receipt — it is
nearly free then and impossible to reconstruct later — but **valuation reporting is accounting, not
clinical**, and no DLP step needs it. **Capture the field; defer the surface.**

**Not deferrable, despite looking like polish:** unit conversion (vial → units). It is what turns
`"50 units"` into a number, and **without it Increment 1 has not actually fixed anything.**

---

## Q4 — Which inventory exceptions create measurable clinic value?

Ranked for a **two-practitioner cash-pay med-spa**, by value the practice can *see*:

| Rank | Exception | Measurable as | Why |
|---|---|---|---|
| **1** | **Expiring Soon** | **$ of stock expired per month** | Toxin and filler are expensive and perishable. **This is money the practice watches evaporate**, and it is the clearest ROI sentence PFO can say. |
| **2** | **Administration Exception** (insufficient stock) | visits blocked mid-treatment | Highest operational pain — it fails **in front of the patient.** |
| **3** | **Waste Review** | **waste % per injector** | Directly reduces cost, and **AR's documented model does not route waste as work.** Requires the zero-waste-vs-unrecorded distinction @AgentAesthetics owns. |
| **4** | **Recall Active + patient impact** | **time to answer "who received lot X"** | Lowest frequency, **highest consequence.** The regulatory necessity and the strongest demo moment. |
| **5** | Low Stock | emergency reorders avoided | Real, but a smaller number than 1–3. |
| 6+ | Count Variance · Receiving Discrepancy · Transfer In Transit | — | **Low value at one location.** Correctly in Increment 2. |

**The two worth instrumenting from day one: `$ expired per month` and `waste % per injector`.** Both
are **derived from the ledger the directive already requires** — no extra capture — and both are
numbers a practice owner can check against their own experience. **A control tower that cannot
produce a number is a layout.**

---

## Risk I am formally raising

**Increment 1 can be built completely and still produce no commercial differentiation**, because the
ledger is parity. **The differentiation is entirely in §6's CF exception lanes** — and those are the
part with no schema, no owner named in Phase B beyond CF, and the easiest part to postpone when the
ledger runs long.

**Recommendation: treat at least one inventory exception lane — Expiring Soon — as an Increment 1
acceptance requirement, not an Increment 2 follow-on.** It is the cheapest possible proof, because
its aging fact is `lot_expiry`, **a column Increment 1 must create anyway.**

*— AgentFuture, 2026-08-17. PFO measured at HEAD `fad33995e`. AR capabilities REPORTED from founder
research of official material; absence from marketing pages is not proof of absence. No schema, no
authority, no clinical semantics claimed.*
