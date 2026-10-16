# PracticeForceOne Enterprise Accounting & Multi-Entity Financial Architecture
## Complete Deep-Dive Implementation Plan: General Ledger, Sub-Ledgers, Multi-Practice Consolidation, Database Schema, APIs, and UI Surfaces

**Document Title:** PracticeForceOne Enterprise Accounting & Multi-Entity Financial Architecture  
**Wiki Page:** `PracticeForceOneAccounting.md`  
**Classification:** Canonical System Specification & End-to-End Engineering Implementation Plan  
**Governing Organization Model:** Multi-Entity Healthcare & Aesthetic MSO / Affiliated Covered Entity (ACE)  
**Reference Enterprise:** ReCenter Medical & Wellness, LLC (`organization_id`)  
**Legal & Operating Hierarchy:**
1. **ReCenter Medical & Wellness, LLC** — Top-Level Enterprise Holding / Consolidated Organization (`organization_id`)
2. **ReCenter MSO, LLC** — Management Services Organization (`legal_entity_type = 'mso'`)
3. **ReCenter Oasis, LLC** — Aesthetic Medicine, Injectables, Lasers & Retail Cash-Pay Clinic (`practice_id_oasis`)
4. **ReCenter Medical, P.C.** — Clinical Dermatology, Biopsies & Insurance-Billed Medical Practice (`practice_id_med`)  
**Database Target:** Schema Version 140+ (`DEV :8080` ➔ `INT :8090` ➔ `PROD Cloud SQL`)

---

# PART I: Executive Summary & Multi-Entity Organizational Financial Hierarchy

## 1. Architectural Vision: Why Native Embedded Accounting in PF1

In multi-practice healthcare and aesthetic enterprises, divorcing clinical operations (EMR/PM/POS/Inventory) from financial accounting (QuickBooks/NetSuite silos) creates severe operational blind spots:
- **Disconnected COGS:** When an injector administers 44 units of Botox from an FDA DSCSA-tracked vial (`inventory_lot`), external accounting systems only see a lump-sum Allergan invoice weeks later—never true per-encounter, per-provider gross margin.
- **Unreconciled Deferred Revenue:** Aesthetic package sales, prepaid syringe banks, VIP monthly memberships, and gift cards are collected upfront via POS (`pos_orders`), creating massive ASC 606 unearned revenue liabilities that external bookkeepers manually guess at month-end.
- **Insurance Contractual Allowance Distortion:** Medical claims (`claims`) are billed at gross charge master rates, adjudicated weeks later via EDI 835 ERAs (`payments`), and subject to contractual write-offs, patient deductibles, and payer recoupments.
- **CPOM & Intercompany Compliance Risk:** Under Corporate Practice of Medicine (CPOM) laws, clinical insurance revenues belong to the Physician P.C. (*ReCenter Medical, P.C.*), cash-pay aesthetic/retail flows through *ReCenter Oasis, LLC*, and shared staff/leases/software live in *ReCenter MSO, LLC*. Tracking intercompany `Due To / Due From` balances, Management Services Agreement (MSA) sweeps, and shared overhead allocations across entities requires a **native, multi-dimensional double-entry accounting engine**.

> [!IMPORTANT]
> **The Core Accounting Invariant:** Every financial event in PracticeForceOne—whether a chairside Botox injection, a Stripe POS checkout, an EDI 835 insurance remittance, an Allergan inventory receipt, or a monthly MSO management fee sweep—automatically generates an **immutable, balanced Double-Entry Journal Entry** (`SUM(debits) = SUM(credits)`) tagged with the full **7-Dimensional Organizational Coordinate**.

---

## 2. The 7-Dimensional Organizational Financial Coordinate

To track financials across the **entire organizational structure** without duplicating tables or fragmenting charts of accounts, every General Ledger journal line (`acct_journal_lines`) is stamped with a 7-level dimensional coordinate:

```mermaid
flowchart TD
    ORG["Level 1: Organization (organization_id)<br/>ReCenter Medical & Wellness, LLC<br/>[Consolidated Enterprise Boundary]"]
    
    LE_MSO["Level 2: Legal Entity (legal_entity_id)<br/>ReCenter MSO, LLC<br/>[FEIN: 88-1000001 · Corporate & Shared Services]"]
    LE_OASIS["Level 2: Legal Entity (legal_entity_id)<br/>ReCenter Oasis, LLC<br/>[FEIN: 88-2000002 · Aesthetic & Retail Entity]"]
    LE_MED["Level 2: Legal Entity (legal_entity_id)<br/>ReCenter Medical, P.C.<br/>[FEIN: 88-3000003 · Physician Professional Corp]"]

    PRAC_HQ["Level 3: Operating Practice (practice_id)<br/>Corporate / MSO Shared Operations"]
    PRAC_OASIS["Level 3: Operating Practice (practice_id)<br/>ReCenter Oasis Clinic"]
    PRAC_MED["Level 3: Operating Practice (practice_id)<br/>ReCenter Medical Clinic"]

    LOC_OASIS["Level 4: Physical Location / Suite (location_id)<br/>Injectable Suite 1 · Laser Suite 2 · Retail Bar"]
    LOC_MED["Level 4: Physical Location / Suite (location_id)<br/>Exam Rooms 1-4 · Minor Surgery Suite · Pathology Lab"]

    CC_OASIS["Level 5: Cost Center & Service Line (cost_center_id)<br/>CC-110 Neurotoxins · CC-120 Fillers · CC-130 Lasers · CC-140 Retail"]
    CC_MED["Level 5: Cost Center & Service Line (cost_center_id)<br/>CC-210 Medical Derm · CC-220 Mohs/Biopsy · CC-230 Lab/Pathology"]

    PROV["Level 6: Provider / Clinician (provider_id)<br/>Dr. Marchand, MD · Jennie Henault, RN · Sarah, Aesthetician"]
    SOURCE["Level 7: Source Clinical/Financial Record<br/>patient_id · encounter_id · pos_order_id · claim_id · lot_id"]

    ORG --> LE_MSO
    ORG --> LE_OASIS
    ORG --> LE_MED

    LE_MSO --> PRAC_HQ
    LE_OASIS --> PRAC_OASIS
    LE_MED --> PRAC_MED

    PRAC_OASIS --> LOC_OASIS
    PRAC_MED --> LOC_MED

    LOC_OASIS --> CC_OASIS
    LOC_MED --> CC_MED

    CC_OASIS --> PROV
    CC_MED --> PROV
    PROV --> SOURCE
```

### Dimensional Breakdown & Rollup Capability

| Dimension | Database Key | Business Question Answered |
| :--- | :--- | :--- |
| **1. Organization** | `organization_id` (`organizations.id`) | *"What is our consolidated enterprise EBITDA, cash position, and balance sheet across the entire holding company after intercompany eliminations?"* |
| **2. Legal Entity** | `legal_entity_id` (`acct_legal_entities.id`) | *"What is the separate tax-return P&L and balance sheet for ReCenter Medical, P.C. (FEIN #3) vs. ReCenter Oasis, LLC (FEIN #2) vs. ReCenter MSO, LLC (FEIN #1)?"* |
| **3. Practice** | `practice_id` (`practices.id`) | *"How is the ReCenter Oasis operating clinic performing compared to ReCenter Medical this month?"* |
| **4. Location / Suite** | `location_id` (`practice_locations.id`) | *"What is the revenue per square foot and equipment ROI of Laser Suite 2 vs. Injectable Suite 1?"* |
| **5. Cost Center / Service Line** | `cost_center_id` (`acct_cost_centers.id`) | *"What is our gross margin on Neurotoxins vs. Dermal Fillers vs. Retail Skincare vs. Surgical Dermatology?"* |
| **6. Provider / Clinician** | `provider_id` (`providers.id` / `users.id`) | *"What is Jennie Henault, RN's net contribution margin after deducting exact DSCSA vial COGS, consumables, and commission?"* |
| **7. Source Artifact** | `patient_id`, `encounter_id`, `pos_order_id`, `claim_id`, `lot_id` | *"Show me the exact encounter, payment card authorization, claim remittance, or Botox vial lot that produced this $1,240.00 ledger line."* |

---

# PART II: Double-Entry General Ledger & Standardized Chart of Accounts

## 3. Dual-Basis Accounting Engine (GAAP Accrual + Tax Cash Basis)

Healthcare and aesthetic groups routinely require **two accounting bases simultaneously**:
1. **GAAP Accrual Basis (`accounting_basis = 'accrual'`):** Required by Private Equity sponsors, commercial lenders, and MSO boards. Recognizes revenue when clinical services are rendered (`encounter` signed / package redeemed), records estimated insurance contractual allowances at charge creation, and matches exact lot COGS to the treatment date.
2. **Tax Cash Basis (`accounting_basis = 'cash'`):** Frequently used by Physician Professional Corporations (*ReCenter Medical, P.C.*) for federal/state income tax filings. Recognizes revenue strictly when cash clears (POS settlement or ERA 835 check/ACH deposit) and expenses when paid.

**How PF1 Solves Dual-Basis Without Double Data Entry:**
Every journal entry carries a `posting_basis` flag (`'both'`, `'accrual_only'`, or `'cash_only'`).
- Operational cash events (e.g., direct cash/card payment for same-day service, vendor bill payment, payroll disbursement) post with `posting_basis = 'both'` or generate paired accrual/cash recognition lines automatically via the Posting Engine.
- Any financial report (P&L, Balance Sheet, Trial Balance) can be toggled in 0ms between **Accrual (GAAP)** and **Cash (Tax)** views.

---

## 4. Standardized Multi-Entity Chart of Accounts (`1000–9999`)

PF1 ships with a canonical **Healthcare + MedSpa + MSO Chart of Accounts** (`acct_chart_of_accounts`) seeded per organization and extensible per practice/entity:

### `1000–1999`: ASSETS
| Account Code | Account Name | Sub-Type | Normal Balance | Operational Sub-Ledger Binding |
| :--- | :--- | :--- | :--- | :--- |
| **`1010`** | Operating Checking — ReCenter MSO | `cash_bank` | `DEBIT` | `acct_bank_accounts` (MSO Operating) |
| **`1020`** | Operating Checking — ReCenter Oasis | `cash_bank` | `DEBIT` | `acct_bank_accounts` (Oasis Depository) |
| **`1030`** | Operating Lockbox — ReCenter Medical P.C. | `cash_bank` | `DEBIT` | `acct_bank_accounts` (Medical ERA Lockbox) |
| **`1050`** | Undeposited Cash & Front-Desk Drawer | `cash_clearing` | `DEBIT` | `payment_transaction` (`method = 'cash' / 'check'`) |
| **`1060`** | Merchant Processor Clearing (Stripe / Square) | `cash_clearing` | `DEBIT` | `payment_transaction` (Card auths pending payout) |
| **`1070`** | Healthcare Clearinghouse / ERA Clearing | `cash_clearing` | `DEBIT` | `payments` (835 remittances pending ACH match) |
| **`1110`** | Patient Accounts Receivable (Self-Pay & Copays) | `accounts_receivable` | `DEBIT` | `patient_account_transactions` / `patient_payment_plans` |
| **`1210`** | Insurance Accounts Receivable (Gross Billed) | `accounts_receivable` | `DEBIT` | `claims` / `encounter_charges` |
| **`1215`** | Allowance for Contractual Adjustments (Contra-AR) | `contra_asset` | `CREDIT` | `payer_contracts` fee schedule reserve |
| **`1220`** | Allowance for Doubtful Accounts (Bad Debt Reserve) | `contra_asset` | `CREDIT` | Aging bucket reserve automation |
| **`1350`** | Intercompany Receivable (`Due From Affiliate`) | `intercompany_ar` | `DEBIT` | `acct_intercompany_settlements` (Eliminated in Consol.) |
| **`1410`** | Inventory Asset — Neurotoxins (Botox/Dysport/Xeomin) | `inventory` | `DEBIT` | `inventory_lot` / `inventory_balance` (DSCSA Tracked) |
| **`1420`** | Inventory Asset — Dermal Fillers & Biostimulators | `inventory` | `DEBIT` | `inventory_lot` / `inventory_balance` |
| **`1430`** | Inventory Asset — Retail Cosmeceuticals & Skincare | `inventory` | `DEBIT` | `inventory_lot` / `inventory_balance` |
| **`1440`** | Inventory Asset — Medical & Surgical Supplies | `inventory` | `DEBIT` | `inventory_lot` / `inventory_balance` |
| **`1510`** | Prepaid Expenses & Malpractice Tail Coverage | `prepaid` | `DEBIT` | Amortization schedule |
| **`1610`** | Medical & Aesthetic Lasers / Energy Devices | `fixed_asset` | `DEBIT` | Fixed asset sub-ledger |
| **`1690`** | Accumulated Depreciation — Equipment & Leaseholds | `contra_asset` | `CREDIT` | Monthly depreciation automation |

### `2000–2999`: LIABILITIES
| Account Code | Account Name | Sub-Type | Normal Balance | Operational Sub-Ledger Binding |
| :--- | :--- | :--- | :--- | :--- |
| **`2010`** | Trade Accounts Payable (Allergan, Galderma, Labs) | `accounts_payable` | `CREDIT` | `acct_ap_bills` |
| **`2110`** | Accrued Payroll & Benefits Payable | `accrued_liability` | `CREDIT` | Payroll journal import / accrual |
| **`2120`** | Accrued Provider Commissions & Production Bonuses | `accrued_liability` | `CREDIT` | `acct_provider_comp_statements` |
| **`2210`** | State & Local Retail Sales Tax Payable | `tax_payable` | `CREDIT` | `pos_order_lines` (Retail skincare tax) |
| **`2310`** | Patient Credit Balances & Overpayments / Refunds Due | `patient_liability` | `CREDIT` | `patient_account_transactions` |
| **`2350`** | Intercompany Payable (`Due To Affiliate`) | `intercompany_ap` | `CREDIT` | `acct_intercompany_settlements` (Eliminated in Consol.) |
| **`2410`** | Deferred Revenue — Prepaid Aesthetic Packages | `deferred_revenue` | `CREDIT` | `acct_deferred_revenue_contracts` (`type = 'package'`) |
| **`2420`** | Deferred Revenue — Prepaid Syringe & Unit Banks | `deferred_revenue` | `CREDIT` | `acct_deferred_revenue_contracts` (`type = 'unit_bank'`) |
| **`2430`** | Deferred Revenue — VIP Wellness Memberships | `deferred_revenue` | `CREDIT` | `acct_deferred_revenue_contracts` (`type = 'membership'`) |
| **`2440`** | Deferred Revenue — Unredeemed Gift Cards & Wallet | `deferred_revenue` | `CREDIT` | `acct_deferred_revenue_contracts` (`type = 'gift_card'`) |
| **`2450`** | Deferred Revenue — Cosmetic Appointment Deposits | `deferred_revenue` | `CREDIT` | `payment_transaction` (`allocation = 'deposit'`) |
| **`2510`** | Payer Recoupment & Overpayment Liability | `payer_liability` | `CREDIT` | `payments` (`is_recoupment = true`) |

### `3000–3999`: EQUITY
| Account Code | Account Name | Sub-Type | Normal Balance | Operational Sub-Ledger Binding |
| :--- | :--- | :--- | :--- | :--- |
| **`3010`** | Member Contributed Capital / Common Stock | `equity` | `CREDIT` | Entity capitalization |
| **`3110`** | Owner / Physician Shareholder Distributions | `equity_draw` | `DEBIT` | Partner draw tracking |
| **`3200`** | Retained Earnings | `retained_earnings` | `CREDIT` | Automated year-end close rollforward |
| **`3300`** | Current Period Net Income (Dynamic Computed) | `net_income` | `CREDIT` | Live P&L rollup |

### `4000–4999`: REVENUE & CONTRA-REVENUE
| Account Code | Account Name | Sub-Type | Normal Balance | Operational Sub-Ledger Binding |
| :--- | :--- | :--- | :--- | :--- |
| **`4110`** | Aesthetic Revenue — Neurotoxin Injections | `operating_revenue` | `CREDIT` | `pos_order_lines` / `clinical_treatment_line` |
| **`4120`** | Aesthetic Revenue — Dermal Fillers & Sculptra | `operating_revenue` | `CREDIT` | `pos_order_lines` / `clinical_treatment_line` |
| **`4130`** | Aesthetic Revenue — Lasers, IPL & Energy Devices | `operating_revenue` | `CREDIT` | `pos_order_lines` / `clinical_treatment_line` |
| **`4140`** | Aesthetic Revenue — Retail Cosmeceuticals (Taxable) | `retail_revenue` | `CREDIT` | `pos_order_lines` |
| **`4150`** | Aesthetic Revenue — Earned Membership & Package Breakage | `operating_revenue` | `CREDIT` | `acct_deferred_revenue_events` |
| **`4210`** | Medical Revenue — Gross Clinical Evaluation & Mgmt (E&M) | `medical_revenue` | `CREDIT` | `claims` / `encounter_charges` |
| **`4220`** | Medical Revenue — Surgical Dermatology & Biopsies | `medical_revenue` | `CREDIT` | `claims` / `encounter_charges` |
| **`4230`** | Medical Revenue — Diagnostic Pathology & Lab | `medical_revenue` | `CREDIT` | `claims` / `encounter_charges` |
| **`4410`** | Intercompany MSO Management Fee Income | `intercompany_rev` | `CREDIT` | `acct_intercompany_settlements` (MSO Entity Only) |
| **`4510`** | Contra-Revenue — Insurance Contractual Adjustments | `contra_revenue` | `DEBIT` | `payments.adjusted_amount` (ERA 835 CAS CO-45) |
| **`4520`** | Contra-Revenue — Promotional, VIP & Package Discounts | `contra_revenue` | `DEBIT` | `pos_order_lines` discount allocation |
| **`4530`** | Contra-Revenue — Patient Refunds & Service Allowances | `contra_revenue` | `DEBIT` | `payment_transaction` (`transaction_type = 'refund'`) |

### `5000–5999`: COST OF GOODS SOLD (COGS) & DIRECT CLINICAL COSTS
| Account Code | Account Name | Sub-Type | Normal Balance | Operational Sub-Ledger Binding |
| :--- | :--- | :--- | :--- | :--- |
| **`5110`** | COGS — Neurotoxins (Exact DSCSA Lot Depletion) | `cogs_inventory` | `DEBIT` | `inventory_transaction` (`txn_type = 'dispense'`) |
| **`5120`** | COGS — Dermal Fillers & Threads | `cogs_inventory` | `DEBIT` | `inventory_transaction` (`txn_type = 'dispense'`) |
| **`5130`** | COGS — Retail Skincare Products Sold | `cogs_inventory` | `DEBIT` | `inventory_transaction` (`txn_type = 'sale'`) |
| **`5140`** | COGS — Medical & Surgical Consumables / Biopsy Trays | `cogs_inventory` | `DEBIT` | `inventory_transaction` (`txn_type = 'dispense'`) |
| **`5180`** | COGS — Inventory Wastage, Expiration & USP `<797>` BUD Loss | `cogs_shrinkage` | `DEBIT` | `inventory_transaction` (`txn_type = 'waste' / 'expired'`) |
| **`5210`** | Direct Cost — Outside Reference Lab & Pathology Fees | `cogs_clinical` | `DEBIT` | `acct_ap_bills` (Pathology vendor invoices) |
| **`5310`** | Direct Provider Compensation — Injector Commissions | `cogs_labor` | `DEBIT` | `acct_provider_comp_statements` |
| **`5320`** | Direct Provider Compensation — Physician wRVU / Split | `cogs_labor` | `DEBIT` | `acct_provider_comp_statements` |
| **`5330`** | Medical Director Stipend & Good Faith Exam (GFE) Fees | `cogs_labor` | `DEBIT` | Supervision fee accruals |
| **`5410`** | Merchant Credit Card Processing Fees (Stripe / Square) | `cogs_merchant` | `DEBIT` | Settlement payout fee auto-split |

### `6000–7999`: OPERATING & G&A EXPENSES
| Account Code | Account Name | Sub-Type | Normal Balance | Operational Sub-Ledger Binding |
| :--- | :--- | :--- | :--- | :--- |
| **`6110`** | Front-Desk, MA & Administrative Salaries & Wages | `opex_payroll` | `DEBIT` | Shared / Practice payroll allocation |
| **`6210`** | Facility Rent, CAM & Suite Lease Expense | `opex_occupancy` | `DEBIT` | Square-footage allocation across suites |
| **`6310`** | Digital Marketing, Patient Acquisition & Loyalty | `opex_marketing` | `DEBIT` | Campaign tracking |
| **`6410`** | Medical Malpractice & Cyber Liability Insurance | `opex_insurance` | `DEBIT` | Prepaid amortization |
| **`6510`** | PracticeForceOne Platform, IT & Clearinghouse Fees | `opex_software` | `DEBIT` | Technology overhead |
| **`6810`** | Intercompany MSO Management Fee Expense | `intercompany_exp` | `DEBIT` | Paid by Medical P.C. & Oasis LLC to MSO LLC |
| **`6910`** | Bad Debt Expense (Uncollectible Patient/Payer Balances) | `opex_bad_debt` | `DEBIT` | Write-off approval workflow |

---

# PART III: Automated Sub-Ledger Event-to-GL Posting Engine

The heart of PF1 Accounting is the **Event-Driven Sub-Ledger Posting Engine** (`AccountingPostingEngine.script`). Clinicians, receptionists, and billers never type debits or credits during daily clinic operations; instead, existing PF1 operational transactions emit domain events that deterministically compile into balanced journal entries.

```mermaid
sequenceDiagram
    autonumber
    participant UI as Clinic Workstation / POS / ERA
    participant OP as Operational Tables (pos_orders, claims, inventory_transaction)
    participant ENG as AccountingPostingEngine.script
    participant RULES as acct_posting_rules + acct_chart_of_accounts
    participant GL as acct_journal_entries + acct_journal_lines
    participant CUBE as acct_gl_period_balances (Materialized Cube)

    UI->>OP: Commit Clinical / Financial Action (e.g. Sign Encounter + Checkout POS)
    OP->>ENG: Emit Domain Event (tx_type, source_id, org_id, practice_id, payload)
    ENG->>RULES: Resolve Legal Entity, Cost Center, Tax Rules & GL Account Mapping
    ENG->>GL: Insert Immutable Header & Balanced Lines (SUM(Dr) == SUM(Cr))
    GL->>CUBE: Increment Period Dimensional Balances Atomically
    ENG-->>UI: Return Journal Reference (JE-2026-004812)
```

## 5. Canonical Accounting Workflows & Exact Journal Templates

### Workflow A: Cash-Pay Aesthetic Checkout & Inventory Lot Depletion (ReCenter Oasis)
**Scenario:** Patient *Elena Vance* visits **ReCenter Oasis** (`practice_id_oasis`, mapped to *ReCenter Oasis, LLC*) in **Injectable Suite 1** (`location_id`). Injector *Jennie Henault, RN* (`provider_id`) administers **40 units of Botox** from FDA DSCSA Lot `#C7492A` (unit cost `$6.20/U` = `$248.00` COGS) at `$14.00/U` (`$560.00`), applies a `$50.00` VIP promo discount (`$510.00` net service), and sells 1 bottle of SkinMedica TNS Advanced+ Serum (`$295.00` retail, cost `$110.00`, plus `8.0%` state sales tax = `$23.60`). Elena pays `$828.60` via Stripe Terminal (`payment_transaction`).

1. **Journal Entry #1 — POS Sale & Tax Recognition (Triggered on `pos_orders` completion):**
   | Line | GL Account | Entity / Practice | Cost Center | Provider | Debit | Credit |
   | :--- | :--- | :--- | :--- | :--- | ---: | ---: |
   | 1 | `1060` Merchant Processor Clearing (Stripe) | Oasis LLC / Oasis | `CC-100` Front Desk | — | `$828.60` | |
   | 2 | `4520` Promotional & VIP Discounts | Oasis LLC / Oasis | `CC-110` Neurotoxins | Jennie Henault, RN | `$50.00` | |
   | 3 | `4110` Aesthetic Revenue — Neurotoxins | Oasis LLC / Oasis | `CC-110` Neurotoxins | Jennie Henault, RN | | `$560.00` |
   | 4 | `4140` Aesthetic Revenue — Retail Skincare | Oasis LLC / Oasis | `CC-140` Retail | Jennie Henault, RN | | `$295.00` |
   | 5 | `2210` State & Local Retail Sales Tax Payable | Oasis LLC / Oasis | `CC-140` Retail | — | | `$23.60` |
   *Total Debits = `$878.60` | Total Credits = `$878.60` (BALANCED)*

2. **Journal Entry #2 — Real-Time DSCSA Inventory Lot COGS Depletion (Triggered on `inventory_transaction` dispense):**
   | Line | GL Account | Entity / Practice | Cost Center | Source Lot | Debit | Credit |
   | :--- | :--- | :--- | :--- | :--- | ---: | ---: |
   | 1 | `5110` COGS — Neurotoxins (40U × `$6.20`) | Oasis LLC / Oasis | `CC-110` Neurotoxins | Lot `#C7492A` | `$248.00` | |
   | 2 | `5130` COGS — Retail Skincare Sold | Oasis LLC / Oasis | `CC-140` Retail | Lot `#SK-901` | `$110.00` | |
   | 3 | `1410` Inventory Asset — Neurotoxins | Oasis LLC / Oasis | `CC-110` Neurotoxins | Lot `#C7492A` | | `$248.00` |
   | 4 | `1430` Inventory Asset — Retail Skincare | Oasis LLC / Oasis | `CC-140` Retail | Lot `#SK-901` | | `$110.00` |
   *Total Debits = `$358.00` | Total Credits = `$358.00` (BALANCED)*

3. **Journal Entry #3 — Stripe Payout Settlement to Bank (Triggered on daily Stripe batch settlement):**
   Stripe deducts `2.45% + $0.15` (`$20.45`) and deposits `$808.15` into Oasis Operating Checking (`1020`):
   | Line | GL Account | Entity / Practice | Cost Center | Debit | Credit |
   | :--- | :--- | :--- | :--- | ---: | ---: |
   | 1 | `1020` Operating Checking — ReCenter Oasis | Oasis LLC / Oasis | `CC-100` Treasury | `$808.15` | |
   | 2 | `5410` Merchant Credit Card Processing Fees | Oasis LLC / Oasis | `CC-100` Treasury | `$20.45` | |
   | 3 | `1060` Merchant Processor Clearing (Stripe) | Oasis LLC / Oasis | `CC-100` Treasury | | `$828.60` |

---

### Workflow B: Aesthetic Packages, Syringe Banks, Memberships & ASC 606 Deferred Revenue
**Scenario:** Patient buys a **"3-Session BBL Photofacial Package"** for `$1,200.00` upfront at ReCenter Oasis.
1. **At Purchase (`pos_orders`):**
   - `DR 1060 Merchant Clearing $1,200.00` / `CR 2410 Deferred Revenue — Prepaid Aesthetic Packages $1,200.00`.
   - Creates a contract row in `acct_deferred_revenue_contracts` with `total_units = 3`, `unit_deferred_value = $400.00`, `remaining_units = 3`, `remaining_liability = $1,200.00`.
2. **At Session #1 Redemption (`clinical_treatment_line` ratified & signed):**
   - Automatically posts `acct_deferred_revenue_events` (`event_type = 'redemption'`, `units = 1`, `amount = $400.00`):
   - `DR 2410 Deferred Revenue — Prepaid Aesthetic Packages $400.00` / `CR 4130 Aesthetic Revenue — Lasers & IPL $400.00`.
   - Remaining liability on contract automatically drops to `$800.00` (2 sessions left).

---

### Workflow C: Medical Claim Submission, Contractual Allowances & ERA 835 Auto-Posting (ReCenter Medical, P.C.)
**Scenario:** *Dr. Marchand, MD* performs a lesion biopsy (`CPT 11102` + `99214`) at **ReCenter Medical** (`practice_id_med`, mapped to *ReCenter Medical, P.C.*). Gross charge is `$450.00`. Payer contract (`payer_contracts` for BlueCross) specifies an allowed amount of `$280.00` (`$170.00` contractual adjustment). Two weeks later, BlueCross remits an EDI 835 ERA (`payments`) paying `$230.00` via ACH and assigning `$50.00` copay/deductible to the patient.

1. **Journal Entry #1 — Claim Charge Creation (Accrual Basis on Encounter Sign / Claim Scrub):**
   | Line | GL Account | Entity / Practice | Basis | Debit | Credit |
   | :--- | :--- | :--- | :--- | ---: | ---: |
   | 1 | `1210` Insurance Accounts Receivable (Gross) | Medical P.C. / Medical | `accrual_only` | `$450.00` | |
   | 2 | `4510` Contra-Revenue — Contractual Adjustments | Medical P.C. / Medical | `accrual_only` | `$170.00` | |
   | 3 | `4220` Medical Revenue — Surgical Derm & Biopsies | Medical P.C. / Medical | `accrual_only` | | `$450.00` |
   | 4 | `1215` Allowance for Contractual Adjustments | Medical P.C. / Medical | `accrual_only` | | `$170.00` |

2. **Journal Entry #2 — EDI 835 ERA Remittance Posting (`payments` posted):**
   - Transfers `$50.00` patient responsibility from Insurance AR (`1210`) to Patient AR (`1110`), clears the `$170.00` contractual adjustment against `1215`, and posts `$230.00` to Lockbox Clearing (`1070`) (and recognizes `$230.00` Cash-Basis revenue for Tax Cash reporting!).

---

### Workflow D: Multi-Entity Intercompany Accounting & CPOM Management Fee Sweeps
Because *ReCenter MSO, LLC* pays the master facility lease (`$20,000/mo`), marketing (`$10,000/mo`), and PF1 software licenses, and bills *ReCenter Medical, P.C.* and *ReCenter Oasis, LLC* under a formal **Management Services Agreement (MSA)**:

1. **Shared Expense Allocation or Cross-Clinic Patient Wallet Redemption:**
   - Suppose a patient buys a `$500.00` ReCenter Gift Card at *ReCenter Oasis, LLC* (cash deposited into Oasis Bank `1020`, liability in Oasis `2440`), and later uses `$200.00` of that credit at sister clinic *ReCenter Medical, P.C.* for a cosmetic mole removal.
   - The Intercompany Engine (`acct_intercompany_settlements`) automatically posts:
     - **In ReCenter Oasis, LLC:** `DR 2440 Gift Card Liability $200.00` / `CR 2350 Intercompany Payable (Due To Medical P.C.) $200.00`.
     - **In ReCenter Medical, P.C.:** `DR 1350 Intercompany Receivable (Due From Oasis LLC) $200.00` / `CR 4220 Medical Revenue $200.00`.
2. **Monthly MSO Management Fee Sweep:**
   - At month-end, the MSO Sweep Wizard calculates the contractual MSA fee (e.g., `15%` of Medical P.C. net collections + cost-plus allocation for Oasis LLC) and generates paired entries:
     - **In ReCenter Medical, P.C.:** `DR 6810 Intercompany MSO Management Fee Expense` / `CR 2350 Due To ReCenter MSO, LLC`.
     - **In ReCenter MSO, LLC:** `DR 1350 Due From ReCenter Medical, P.C.` / `CR 4410 Intercompany MSO Management Fee Income`.
3. **Enterprise Consolidation Elimination:**
   - When the Founder or CFO views the **Consolidated Organization P&L & Balance Sheet** (`ReCenter Medical & Wellness, LLC`), PF1 automatically eliminates `4410` against `6810` and `1350` against `2350` (`Intercompany Net = $0.00`), ensuring zero double-counting of revenue or receivables.

---

# PART IV: Complete PostgreSQL Database Schema (DDL — Schema Version 140)

All accounting tables use the `acct_` namespace prefix, enforce strict foreign-key referential integrity against `organizations(id)`, `practices(id)`, and `practice_locations(id)`, and use `NUMERIC(18, 4)` / `NUMERIC(18, 2)` fixed-point arithmetic (never floating-point).

## 6. Entity-Relationship Diagram (Accounting Schema)

```mermaid
erDiagram
    ORGANIZATIONS ||--o{ ACCT_LEGAL_ENTITIES : "owns"
    ORGANIZATIONS ||--o{ PRACTICES : "operates"
    ACCT_LEGAL_ENTITIES ||--o{ ACCT_ENTITY_PRACTICE_MAP : "governs"
    PRACTICES ||--o{ ACCT_ENTITY_PRACTICE_MAP : "mapped_to"
    PRACTICES ||--o{ PRACTICE_LOCATIONS : "contains"
    ORGANIZATIONS ||--o{ ACCT_COST_CENTERS : "defines"
    ORGANIZATIONS ||--o{ ACCT_CHART_OF_ACCOUNTS : "maintains"
    ORGANIZATIONS ||--o{ ACCT_FISCAL_PERIODS : "schedules"
    ACCT_FISCAL_PERIODS ||--o{ ACCT_JOURNAL_ENTRIES : "records"
    ACCT_JOURNAL_ENTRIES ||--|{ ACCT_JOURNAL_LINES : "contains"
    ACCT_CHART_OF_ACCOUNTS ||--o{ ACCT_JOURNAL_LINES : "classifies"
    ACCT_LEGAL_ENTITIES ||--o{ ACCT_BANK_ACCOUNTS : "holds"
    ACCT_BANK_ACCOUNTS ||--o{ ACCT_BANK_TRANSACTIONS : "feeds"
    ACCT_BANK_ACCOUNTS ||--o{ ACCT_BANK_RECONCILIATIONS : "reconciles"
    PATIENTS ||--o{ ACCT_DEFERRED_REVENUE_CONTRACTS : "purchases"
    ACCT_DEFERRED_REVENUE_CONTRACTS ||--o{ ACCT_DEFERRED_REVENUE_EVENTS : "amortizes"
    ACCT_VENDORS ||--o{ ACCT_AP_BILLS : "invoices"
    ACCT_AP_BILLS ||--|{ ACCT_AP_BILL_LINES : "itemizes"
    ACCT_AP_BILLS ||--o{ ACCT_AP_PAYMENTS : "settled_by"
    ACCT_LEGAL_ENTITIES ||--o{ ACCT_INTERCOMPANY_SETTLEMENTS : "sweeps"
    PROVIDERS ||--o{ ACCT_PROVIDER_COMP_STATEMENTS : "earns"
```

---

## 7. Complete Production SQL DDL (`V140__enterprise_accounting_core.sql`)

### 7.1 Legal Entities, Practice Mapping & Cost Centers (`Tables 1–3`)

```sql
-- =============================================================================
-- 1. ACCT_LEGAL_ENTITIES: Tax & Corporate Entities within an Organization
--    Supports MSO LLC, Physician PC/PLLC, and Aesthetic Cash-Pay LLC structures
-- =============================================================================
CREATE TABLE IF NOT EXISTS acct_legal_entities (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE RESTRICT,
    entity_code VARCHAR(32) NOT NULL,                  -- e.g., 'LE-MSO', 'LE-OASIS', 'LE-MED-PC'
    legal_name VARCHAR(255) NOT NULL,                  -- e.g., 'ReCenter Medical, P.C.'
    dba_name VARCHAR(255),                             -- e.g., 'ReCenter Medical Dermatology'
    entity_type VARCHAR(50) NOT NULL                   -- 'mso', 'professional_corp', 'aesthetic_llc', 'holding_co'
        CHECK (entity_type IN ('mso', 'professional_corp', 'aesthetic_llc', 'holding_co', 'single_practice')),
    tax_classification VARCHAR(50) DEFAULT 's_corp',   -- 'c_corp', 's_corp', 'partnership_llc', 'disregarded_entity'
    fein VARCHAR(20),                                  -- Federal Employer Identification Number (XX-XXXXXXX)
    state_tax_id VARCHAR(50),                          -- State Sales / Franchise Tax Registration ID
    npi_type2 VARCHAR(10),                             -- 10-digit Group NPI (if clinical entity)
    default_accounting_basis VARCHAR(20) NOT NULL DEFAULT 'accrual'
        CHECK (default_accounting_basis IN ('accrual', 'cash', 'both')),
    base_currency CHAR(3) NOT NULL DEFAULT 'USD',
    fiscal_year_end_month SMALLINT NOT NULL DEFAULT 12 CHECK (fiscal_year_end_month BETWEEN 1 AND 12),
    is_elimination_entity BOOLEAN NOT NULL DEFAULT FALSE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(50),
    zip_code VARCHAR(20),
    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by UUID,
    UNIQUE (organization_id, entity_code)
);

-- =============================================================================
-- 2. ACCT_ENTITY_PRACTICE_MAP: Binds Operating Practices & Locations to Legal Entities
-- =============================================================================
CREATE TABLE IF NOT EXISTS acct_entity_practice_map (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE RESTRICT,
    legal_entity_id UUID NOT NULL REFERENCES acct_legal_entities(id) ON DELETE RESTRICT,
    practice_id UUID NOT NULL REFERENCES practices(id) ON DELETE RESTRICT,
    location_id UUID REFERENCES practice_locations(id) ON DELETE RESTRICT, -- NULL = all locations in practice
    is_primary_entity BOOLEAN NOT NULL DEFAULT TRUE,
    msa_fee_model VARCHAR(40) DEFAULT 'none'           -- 'none', 'percent_net_collections', 'cost_plus', 'fixed_monthly'
        CHECK (msa_fee_model IN ('none', 'percent_net_collections', 'cost_plus', 'fixed_monthly', 'hybrid')),
    msa_fee_rate NUMERIC(8, 4) DEFAULT 0.0000,         -- e.g., 0.1500 for 15% MSO management fee
    msa_fixed_monthly_fee NUMERIC(18, 2) DEFAULT 0.00,
    effective_from DATE NOT NULL DEFAULT CURRENT_DATE,
    effective_to DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (practice_id, legal_entity_id, effective_from)
);

-- =============================================================================
-- 3. ACCT_COST_CENTERS: Hierarchical Departments & Clinical Service Lines
-- =============================================================================
CREATE TABLE IF NOT EXISTS acct_cost_centers (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE RESTRICT,
    practice_id UUID REFERENCES practices(id) ON DELETE RESTRICT, -- NULL = shared enterprise cost center
    parent_cost_center_id UUID REFERENCES acct_cost_centers(id),
    code VARCHAR(32) NOT NULL,                         -- e.g., 'CC-110', 'CC-120', 'CC-210', 'CC-900-GA'
    name VARCHAR(150) NOT NULL,                        -- e.g., 'Aesthetic Neurotoxins', 'Surgical Dermatology'
    category VARCHAR(40) NOT NULL                      -- 'clinical_aesthetic', 'clinical_medical', 'retail', 'lab', 'admin_ga', 'marketing'
        CHECK (category IN ('clinical_aesthetic', 'clinical_medical', 'retail', 'lab', 'admin_ga', 'marketing', 'occupancy')),
    allocation_driver VARCHAR(40) DEFAULT 'direct'     -- 'direct', 'revenue_share', 'headcount', 'sq_ft', 'encounter_volume'
        CHECK (allocation_driver IN ('direct', 'revenue_share', 'headcount', 'sq_ft', 'encounter_volume')),
    sq_ft_weight NUMERIC(10, 2) DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, code)
);
```

### 7.2 Chart of Accounts, Fiscal Periods & Double-Entry General Ledger (`Tables 4–8`)

```sql
-- =============================================================================
-- 4. ACCT_CHART_OF_ACCOUNTS: Master & Entity-Scoped General Ledger Accounts
-- =============================================================================
CREATE TABLE IF NOT EXISTS acct_chart_of_accounts (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE RESTRICT,
    parent_account_id UUID REFERENCES acct_chart_of_accounts(id),
    account_number VARCHAR(20) NOT NULL,               -- e.g., '1020', '2410', '4110', '5110'
    account_name VARCHAR(200) NOT NULL,
    account_type VARCHAR(30) NOT NULL                  -- 'asset', 'liability', 'equity', 'revenue', 'contra_revenue', 'cogs', 'expense', 'other'
        CHECK (account_type IN ('asset', 'liability', 'equity', 'revenue', 'contra_revenue', 'cogs', 'expense', 'other_income', 'other_expense')),
    account_subtype VARCHAR(50) NOT NULL,              -- 'cash_bank', 'cash_clearing', 'accounts_receivable', 'inventory', 'deferred_revenue', etc.
    normal_balance VARCHAR(6) NOT NULL                 -- 'DEBIT' or 'CREDIT'
        CHECK (normal_balance IN ('DEBIT', 'CREDIT')),
    financial_statement VARCHAR(20) NOT NULL           -- 'balance_sheet' or 'income_statement'
        CHECK (financial_statement IN ('balance_sheet', 'income_statement')),
    cash_flow_category VARCHAR(30) DEFAULT 'operating' -- 'operating', 'investing', 'financing', 'cash_equivalent'
        CHECK (cash_flow_category IN ('operating', 'investing', 'financing', 'cash_equivalent')),
    is_intercompany BOOLEAN NOT NULL DEFAULT FALSE,
    is_control_account BOOLEAN NOT NULL DEFAULT FALSE, -- If true, blocks manual non-subledger journal posts unless CFO override
    requires_practice_dim BOOLEAN NOT NULL DEFAULT TRUE,
    requires_provider_dim BOOLEAN NOT NULL DEFAULT FALSE,
    tax_form_line VARCHAR(60),                         -- e.g., 'Form 1120-S Line 1a', 'Schedule C Line 4'
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, account_number)
);

-- =============================================================================
-- 5. ACCT_FISCAL_PERIODS: Monthly / Quarterly Accounting Periods & Close Locks
-- =============================================================================
CREATE TABLE IF NOT EXISTS acct_fiscal_periods (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE RESTRICT,
    legal_entity_id UUID REFERENCES acct_legal_entities(id) ON DELETE RESTRICT, -- NULL = org-wide master period
    fiscal_year SMALLINT NOT NULL,                     -- e.g., 2026
    period_number SMALLINT NOT NULL CHECK (period_number BETWEEN 1 AND 13), -- 1..12 + Period 13 (Year-End Adjust)
    period_name VARCHAR(50) NOT NULL,                  -- e.g., '2026-10 (October 2026)'
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'open'         -- 'future', 'open', 'soft_close', 'hard_close'
        CHECK (status IN ('future', 'open', 'soft_close', 'hard_close')),
    closed_at TIMESTAMPTZ,
    closed_by UUID,
    close_checklist_json JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, COALESCE(legal_entity_id, '00000000-0000-0000-0000-000000000000'::uuid), fiscal_year, period_number)
);

-- =============================================================================
-- 6. ACCT_JOURNAL_ENTRIES: Immutable Double-Entry Journal Header
-- =============================================================================
CREATE TABLE IF NOT EXISTS acct_journal_entries (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE RESTRICT,
    journal_number VARCHAR(40) NOT NULL,               -- e.g., 'JE-202610-004812'
    fiscal_period_id UUID NOT NULL REFERENCES acct_fiscal_periods(id) ON DELETE RESTRICT,
    entry_date DATE NOT NULL,                          -- Effective GL accounting date
    posting_basis VARCHAR(20) NOT NULL DEFAULT 'both'  -- 'both', 'accrual_only', 'cash_only'
        CHECK (posting_basis IN ('both', 'accrual_only', 'cash_only')),
    source_module VARCHAR(40) NOT NULL                 -- 'pos_checkout', 'era_remittance', 'claim_charge', 'inventory_cogs', 'deferred_rev', 'ap_bill', 'bank_settlement', 'intercompany', 'provider_comp', 'manual_je'
        CHECK (source_module IN ('pos_checkout', 'era_remittance', 'claim_charge', 'inventory_cogs', 'deferred_rev', 'ap_bill', 'ap_payment', 'bank_settlement', 'intercompany', 'provider_comp', 'sales_tax', 'manual_je', 'year_end_close')),
    source_record_type VARCHAR(60),                    -- e.g., 'pos_orders', 'payments', 'inventory_transaction'
    source_record_id VARCHAR(100),                     -- UUID/ID of originating record
    idempotency_key VARCHAR(140) NOT NULL,             -- Guarantees zero duplicate GL postings on retry
    description TEXT NOT NULL,
    reference_code VARCHAR(100),
    status VARCHAR(20) NOT NULL DEFAULT 'posted'       -- 'draft', 'pending_approval', 'posted', 'reversed'
        CHECK (status IN ('draft', 'pending_approval', 'posted', 'reversed')),
    total_debits NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    total_credits NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    is_adjusting_entry BOOLEAN NOT NULL DEFAULT FALSE,
    is_intercompany_entry BOOLEAN NOT NULL DEFAULT FALSE,
    reverses_journal_id UUID REFERENCES acct_journal_entries(id),
    reversed_by_journal_id UUID REFERENCES acct_journal_entries(id),
    reversal_reason TEXT,
    posted_at TIMESTAMPTZ,
    posted_by UUID,
    approved_by UUID,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_acct_je_balanced CHECK (status <> 'posted' OR (total_debits = total_credits AND total_debits >= 0)),
    UNIQUE (organization_id, journal_number),
    UNIQUE (organization_id, idempotency_key)
);

-- =============================================================================
-- 7. ACCT_JOURNAL_LINES: 7-Dimensional Double-Entry Debit / Credit Lines
-- =============================================================================
CREATE TABLE IF NOT EXISTS acct_journal_lines (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    journal_entry_id UUID NOT NULL REFERENCES acct_journal_entries(id) ON DELETE CASCADE,
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE RESTRICT,
    line_number SMALLINT NOT NULL,
    account_id UUID NOT NULL REFERENCES acct_chart_of_accounts(id) ON DELETE RESTRICT,
    -- Organizational Hierarchy Dimensions:
    legal_entity_id UUID NOT NULL REFERENCES acct_legal_entities(id) ON DELETE RESTRICT,
    practice_id UUID REFERENCES practices(id) ON DELETE RESTRICT,
    location_id UUID REFERENCES practice_locations(id) ON DELETE RESTRICT,
    cost_center_id UUID REFERENCES acct_cost_centers(id) ON DELETE RESTRICT,
    provider_id UUID,                                  -- Treating / rendering clinician attribution
    -- Clinical & Sub-Ledger Provenance Dimensions:
    patient_id UUID,
    encounter_id UUID,
    claim_id UUID,
    pos_order_id UUID,
    payment_txn_id UUID,
    inventory_txn_id UUID,
    vendor_id UUID,
    affiliate_entity_id UUID REFERENCES acct_legal_entities(id), -- Populated on Intercompany Due To / Due From lines
    -- Monetary Amounts:
    debit_amount NUMERIC(18, 2) NOT NULL DEFAULT 0.00 CHECK (debit_amount >= 0),
    credit_amount NUMERIC(18, 2) NOT NULL DEFAULT 0.00 CHECK (credit_amount >= 0),
    net_amount NUMERIC(18, 2) GENERATED ALWAYS AS (debit_amount - credit_amount) STORED,
    quantity NUMERIC(14, 4),                           -- Optional unit count (e.g., 40.0000 Botox units or 1.25 wRVUs)
    memo TEXT,
    reconciliation_status VARCHAR(20) NOT NULL DEFAULT 'unreconciled'
        CHECK (reconciliation_status IN ('unreconciled', 'cleared', 'reconciled')),
    bank_reconciliation_id UUID,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_acct_jl_one_sided CHECK (
        (debit_amount > 0 AND credit_amount = 0) OR
        (credit_amount > 0 AND debit_amount = 0)
    ),
    UNIQUE (journal_entry_id, line_number)
);

-- =============================================================================
-- 8. ACCT_POSTING_RULES: Configurable Event-to-Account Mapping Matrix
-- =============================================================================
CREATE TABLE IF NOT EXISTS acct_posting_rules (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE RESTRICT,
    practice_id UUID REFERENCES practices(id) ON DELETE RESTRICT, -- NULL = organization default rule
    event_type VARCHAR(60) NOT NULL,                   -- e.g., 'POS_SERVICE_SALE', 'POS_RETAIL_SALE', 'INV_LOT_DISPENSE', 'ERA_PAYMENT'
    service_category VARCHAR(60),                      -- e.g., 'neurotoxin', 'filler', 'laser', 'biopsy', 'em_visit'
    service_id UUID,                                   -- Optional override for specific clinical_service.id
    debit_account_id UUID NOT NULL REFERENCES acct_chart_of_accounts(id),
    credit_account_id UUID NOT NULL REFERENCES acct_chart_of_accounts(id),
    default_cost_center_id UUID REFERENCES acct_cost_centers(id),
    posting_basis VARCHAR(20) NOT NULL DEFAULT 'both',
    priority INTEGER NOT NULL DEFAULT 100,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- =============================================================================
-- 9. ACCT_GL_PERIOD_BALANCES: Pre-Aggregated Dimensional Trial Balance Cube
--    Guarantees <10ms P&L and Balance Sheet queries across any org slice
-- =============================================================================
CREATE TABLE IF NOT EXISTS acct_gl_period_balances (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE RESTRICT,
    fiscal_period_id UUID NOT NULL REFERENCES acct_fiscal_periods(id) ON DELETE RESTRICT,
    legal_entity_id UUID NOT NULL REFERENCES acct_legal_entities(id) ON DELETE RESTRICT,
    practice_id UUID,
    location_id UUID,
    cost_center_id UUID,
    provider_id UUID,
    account_id UUID NOT NULL REFERENCES acct_chart_of_accounts(id) ON DELETE RESTRICT,
    posting_basis VARCHAR(20) NOT NULL DEFAULT 'accrual',
    opening_balance NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    period_debits NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    period_credits NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    closing_balance NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
```

### 7.3 Treasury, Bank Accounts, Settlement Feeds & Reconciliation (`Tables 10–12`)

```sql
-- =============================================================================
-- 10. ACCT_BANK_ACCOUNTS: Operating, Lockbox & Merchant Settlement Accounts
-- =============================================================================
CREATE TABLE IF NOT EXISTS acct_bank_accounts (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE RESTRICT,
    legal_entity_id UUID NOT NULL REFERENCES acct_legal_entities(id) ON DELETE RESTRICT,
    practice_id UUID REFERENCES practices(id) ON DELETE RESTRICT,
    gl_account_id UUID NOT NULL REFERENCES acct_chart_of_accounts(id) ON DELETE RESTRICT,
    account_name VARCHAR(150) NOT NULL,                -- e.g., 'JPMorgan Chase — Oasis Operating #4821'
    institution_name VARCHAR(150) NOT NULL,
    account_type VARCHAR(30) NOT NULL                  -- 'checking', 'savings', 'lockbox', 'merchant_clearing', 'credit_card'
        CHECK (account_type IN ('checking', 'savings', 'lockbox', 'merchant_clearing', 'credit_card')),
    account_number_last4 CHAR(4),
    routing_number VARCHAR(20),
    processor_connection_type VARCHAR(30),             -- 'plaid', 'stripe_payouts', 'square_payouts', 'era_ach', 'manual_csv'
    external_account_id VARCHAR(120),
    current_book_balance NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    current_bank_balance NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    last_reconciled_date DATE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- =============================================================================
-- 11. ACCT_BANK_TRANSACTIONS: Imported Bank Statement Lines & Payout Batches
-- =============================================================================
CREATE TABLE IF NOT EXISTS acct_bank_transactions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE RESTRICT,
    bank_account_id UUID NOT NULL REFERENCES acct_bank_accounts(id) ON DELETE RESTRICT,
    external_txn_id VARCHAR(120) NOT NULL,
    posted_date DATE NOT NULL,
    amount NUMERIC(18, 2) NOT NULL,                    -- Positive = Deposit/Inflow, Negative = Withdrawal/Outflow
    description TEXT NOT NULL,
    counterparty_name VARCHAR(200),
    txn_category VARCHAR(50),                          -- 'merchant_payout', 'era_ach_deposit', 'cash_deposit', 'vendor_ach', 'bank_fee'
    match_status VARCHAR(25) NOT NULL DEFAULT 'unmatched'
        CHECK (match_status IN ('unmatched', 'auto_matched', 'manual_matched', 'excluded')),
    matched_journal_entry_id UUID REFERENCES acct_journal_entries(id),
    match_confidence NUMERIC(5, 2),
    raw_payload JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (bank_account_id, external_txn_id)
);

-- =============================================================================
-- 12. ACCT_BANK_RECONCILIATIONS: Monthly Bank Statement Sign-Off & Lock
-- =============================================================================
CREATE TABLE IF NOT EXISTS acct_bank_reconciliations (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE RESTRICT,
    bank_account_id UUID NOT NULL REFERENCES acct_bank_accounts(id) ON DELETE RESTRICT,
    fiscal_period_id UUID NOT NULL REFERENCES acct_fiscal_periods(id) ON DELETE RESTRICT,
    statement_ending_date DATE NOT NULL,
    statement_beginning_balance NUMERIC(18, 2) NOT NULL,
    statement_ending_balance NUMERIC(18, 2) NOT NULL,
    cleared_deposits_total NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    cleared_withdrawals_total NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    unreconciled_difference NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    status VARCHAR(20) NOT NULL DEFAULT 'in_progress'
        CHECK (status IN ('in_progress', 'completed', 'reopened')),
    reconciled_at TIMESTAMPTZ,
    reconciled_by UUID,
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
```

### 7.4 ASC 606 Deferred Revenue Sub-Ledger (Packages, Syringe Banks, Memberships, Gift Cards) (`Tables 13–14`)

```sql
-- =============================================================================
-- 13. ACCT_DEFERRED_REVENUE_CONTRACTS: Patient Liability & Package Balances
-- =============================================================================
CREATE TABLE IF NOT EXISTS acct_deferred_revenue_contracts (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE RESTRICT,
    legal_entity_id UUID NOT NULL REFERENCES acct_legal_entities(id) ON DELETE RESTRICT,
    practice_id UUID NOT NULL REFERENCES practices(id) ON DELETE RESTRICT,
    patient_id UUID NOT NULL REFERENCES patients(id) ON DELETE RESTRICT,
    contract_number VARCHAR(40) NOT NULL,              -- e.g., 'PKG-2026-00891'
    contract_type VARCHAR(30) NOT NULL                 -- 'treatment_package', 'unit_bank', 'vip_membership', 'gift_card', 'appointment_deposit'
        CHECK (contract_type IN ('treatment_package', 'unit_bank', 'vip_membership', 'gift_card', 'appointment_deposit', 'wallet_credit')),
    name VARCHAR(200) NOT NULL,                        -- e.g., '3-Session BBL Hero Package' or '100U Botox Bank'
    source_pos_order_id UUID REFERENCES pos_orders(id),
    source_payment_txn_id UUID REFERENCES payment_transaction(id),
    liability_gl_account_id UUID NOT NULL REFERENCES acct_chart_of_accounts(id),
    revenue_gl_account_id UUID NOT NULL REFERENCES acct_chart_of_accounts(id),
    service_id UUID REFERENCES clinical_service(id),
    total_purchased_amount NUMERIC(18, 2) NOT NULL,
    total_units NUMERIC(14, 4) NOT NULL DEFAULT 1.0000,
    unit_recognition_amount NUMERIC(18, 4) NOT NULL,
    redeemed_units NUMERIC(14, 4) NOT NULL DEFAULT 0.0000,
    recognized_amount NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    remaining_units NUMERIC(14, 4) GENERATED ALWAYS AS (total_units - redeemed_units) STORED,
    remaining_liability_amount NUMERIC(18, 2) GENERATED ALWAYS AS (total_purchased_amount - recognized_amount) STORED,
    purchased_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMPTZ,
    status VARCHAR(25) NOT NULL DEFAULT 'active'
        CHECK (status IN ('active', 'exhausted', 'expired_breakage', 'refunded', 'cancelled')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, contract_number)
);

-- =============================================================================
-- 14. ACCT_DEFERRED_REVENUE_EVENTS: Purchase, Chairside Redemption & Breakage Log
-- =============================================================================
CREATE TABLE IF NOT EXISTS acct_deferred_revenue_events (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    contract_id UUID NOT NULL REFERENCES acct_deferred_revenue_contracts(id) ON DELETE RESTRICT,
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE RESTRICT,
    redeeming_practice_id UUID NOT NULL REFERENCES practices(id) ON DELETE RESTRICT,
    event_type VARCHAR(25) NOT NULL                    -- 'initial_sale', 'chairside_redemption', 'monthly_amortization', 'breakage_recognition', 'refund'
        CHECK (event_type IN ('initial_sale', 'chairside_redemption', 'monthly_amortization', 'breakage_recognition', 'refund')),
    units_delta NUMERIC(14, 4) NOT NULL,
    amount_delta NUMERIC(18, 2) NOT NULL,
    encounter_id UUID,
    treatment_line_id UUID REFERENCES clinical_treatment_line(id),
    journal_entry_id UUID REFERENCES acct_journal_entries(id),
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    performed_by UUID
);
```

### 7.5 Accounts Payable (AP), 3-Way Inventory Matching & Vendor Management (`Tables 15–18`)

```sql
-- =============================================================================
-- 15. ACCT_VENDORS: Pharmaceutical Suppliers, Labs, Landlords & 1099 Contractors
-- =============================================================================
CREATE TABLE IF NOT EXISTS acct_vendors (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE RESTRICT,
    inventory_supplier_id UUID,                        -- Bridges directly to inventory_supplier(id) (Allergan, Galderma, Merz)
    vendor_code VARCHAR(32) NOT NULL,
    legal_name VARCHAR(255) NOT NULL,
    display_name VARCHAR(255) NOT NULL,
    vendor_category VARCHAR(50) NOT NULL               -- 'pharma_distributor', 'reference_lab', 'equipment_lease', 'landlord', 'marketing', 'contractor_1099', 'software'
        CHECK (vendor_category IN ('pharma_distributor', 'reference_lab', 'equipment_lease', 'landlord', 'marketing', 'contractor_1099', 'software', 'general')),
    tax_id VARCHAR(30),
    is_1099_eligible BOOLEAN NOT NULL DEFAULT FALSE,
    form_1099_type VARCHAR(20) DEFAULT '1099-NEC',
    default_expense_account_id UUID REFERENCES acct_chart_of_accounts(id),
    default_payment_terms VARCHAR(20) DEFAULT 'NET_30', -- 'DUE_ON_RECEIPT', 'NET_15', 'NET_30', 'NET_60'
    remit_email VARCHAR(255),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(50),
    zip_code VARCHAR(20),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, vendor_code)
);

-- =============================================================================
-- 16. ACCT_AP_BILLS: Vendor Invoices & 3-Way Inventory Lot Receipt Matching
-- =============================================================================
CREATE TABLE IF NOT EXISTS acct_ap_bills (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE RESTRICT,
    legal_entity_id UUID NOT NULL REFERENCES acct_legal_entities(id) ON DELETE RESTRICT,
    practice_id UUID REFERENCES practices(id) ON DELETE RESTRICT,
    vendor_id UUID NOT NULL REFERENCES acct_vendors(id) ON DELETE RESTRICT,
    bill_number VARCHAR(80) NOT NULL,                  -- Vendor's invoice number (e.g., Allergan Inv #AL-994812)
    bill_date DATE NOT NULL,
    due_date DATE NOT NULL,
    subtotal_amount NUMERIC(18, 2) NOT NULL,
    tax_amount NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(18, 2) NOT NULL,
    amount_paid NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    balance_due NUMERIC(18, 2) GENERATED ALWAYS AS (total_amount - amount_paid) STORED,
    status VARCHAR(25) NOT NULL DEFAULT 'draft'        -- 'draft', 'pending_approval', 'approved_open', 'partially_paid', 'paid', 'voided'
        CHECK (status IN ('draft', 'pending_approval', 'approved_open', 'partially_paid', 'paid', 'voided')),
    three_way_match_status VARCHAR(25) DEFAULT 'not_applicable'
        CHECK (three_way_match_status IN ('not_applicable', 'pending_receipt', 'matched', 'variance_flagged')),
    journal_entry_id UUID REFERENCES acct_journal_entries(id),
    attachment_url TEXT,
    approved_by UUID,
    approved_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, vendor_id, bill_number)
);

-- =============================================================================
-- 17. ACCT_AP_BILL_LINES: Multi-Practice Expense Allocation & Inventory Lot Link
-- =============================================================================
CREATE TABLE IF NOT EXISTS acct_ap_bill_lines (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    ap_bill_id UUID NOT NULL REFERENCES acct_ap_bills(id) ON DELETE CASCADE,
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE RESTRICT,
    line_number SMALLINT NOT NULL,
    gl_account_id UUID NOT NULL REFERENCES acct_chart_of_accounts(id),
    legal_entity_id UUID NOT NULL REFERENCES acct_legal_entities(id),
    practice_id UUID REFERENCES practices(id),
    location_id UUID REFERENCES practice_locations(id),
    cost_center_id UUID REFERENCES acct_cost_centers(id),
    inventory_lot_id UUID REFERENCES inventory_lot(id),          -- Links Allergan bill line directly to received DSCSA vial lot
    inventory_txn_id UUID REFERENCES inventory_transaction(id),  -- Links to 'receive' transaction
    description TEXT NOT NULL,
    quantity NUMERIC(14, 4) NOT NULL DEFAULT 1.0000,
    unit_cost NUMERIC(18, 4) NOT NULL,
    line_amount NUMERIC(18, 2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- =============================================================================
-- 18. ACCT_AP_PAYMENTS: Vendor Bill Disbursements (ACH / Check / Card)
-- =============================================================================
CREATE TABLE IF NOT EXISTS acct_ap_payments (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE RESTRICT,
    legal_entity_id UUID NOT NULL REFERENCES acct_legal_entities(id) ON DELETE RESTRICT,
    ap_bill_id UUID NOT NULL REFERENCES acct_ap_bills(id) ON DELETE RESTRICT,
    bank_account_id UUID NOT NULL REFERENCES acct_bank_accounts(id) ON DELETE RESTRICT,
    payment_date DATE NOT NULL,
    payment_method VARCHAR(30) NOT NULL                -- 'ach', 'check', 'wire', 'virtual_card', 'corporate_card'
        CHECK (payment_method IN ('ach', 'check', 'wire', 'virtual_card', 'corporate_card')),
    reference_number VARCHAR(80),
    amount NUMERIC(18, 2) NOT NULL CHECK (amount > 0),
    journal_entry_id UUID REFERENCES acct_journal_entries(id),
    created_by UUID,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
```

### 7.6 Intercompany Settlements, Provider Compensation & Budgets (`Tables 19–22`)

```sql
-- =============================================================================
-- 19. ACCT_INTERCOMPANY_SETTLEMENTS: MSO Sweeps, Shared Overhead & Cross-Clinic Clearings
-- =============================================================================
CREATE TABLE IF NOT EXISTS acct_intercompany_settlements (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE RESTRICT,
    fiscal_period_id UUID NOT NULL REFERENCES acct_fiscal_periods(id) ON DELETE RESTRICT,
    settlement_type VARCHAR(40) NOT NULL               -- 'mso_management_fee', 'shared_expense_allocation', 'cross_clinic_wallet_redemption', 'cash_sweep'
        CHECK (settlement_type IN ('mso_management_fee', 'shared_expense_allocation', 'cross_clinic_wallet_redemption', 'cash_sweep')),
    from_legal_entity_id UUID NOT NULL REFERENCES acct_legal_entities(id), -- Debtor entity
    to_legal_entity_id UUID NOT NULL REFERENCES acct_legal_entities(id),   -- Creditor entity
    from_practice_id UUID REFERENCES practices(id),
    to_practice_id UUID REFERENCES practices(id),
    amount NUMERIC(18, 2) NOT NULL CHECK (amount > 0),
    calculation_basis_json JSONB NOT NULL DEFAULT '{}'::jsonb,
    journal_entry_id UUID REFERENCES acct_journal_entries(id),
    status VARCHAR(25) NOT NULL DEFAULT 'posted'
        CHECK (status IN ('draft', 'posted', 'settled_cash')),
    settled_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- =============================================================================
-- 20. ACCT_PROVIDER_COMP_PLANS: Clinician Commission, Margin & wRVU Formulas
-- =============================================================================
CREATE TABLE IF NOT EXISTS acct_provider_comp_plans (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE RESTRICT,
    practice_id UUID REFERENCES practices(id),
    provider_id UUID NOT NULL,
    plan_name VARCHAR(150) NOT NULL,                   -- e.g., 'RN Injector Tiered Net Margin Plan (25% Net of Lot COGS)'
    comp_model VARCHAR(40) NOT NULL                    -- 'percent_gross_revenue', 'percent_net_margin_after_cogs', 'wrvu_tier', 'hybrid'
        CHECK (comp_model IN ('percent_gross_revenue', 'percent_net_margin_after_cogs', 'wrvu_tier', 'hybrid')),
    base_rate_percent NUMERIC(8, 4) DEFAULT 0.0000,    -- e.g., 0.2500 (25%)
    deduct_inventory_cogs BOOLEAN NOT NULL DEFAULT TRUE,
    deduct_merchant_fees BOOLEAN NOT NULL DEFAULT TRUE,
    retail_commission_percent NUMERIC(8, 4) DEFAULT 0.1000,
    wrvu_dollar_conversion NUMERIC(10, 2) DEFAULT 0.00,
    monthly_draw_amount NUMERIC(18, 2) DEFAULT 0.00,
    tiers_json JSONB NOT NULL DEFAULT '[]'::jsonb,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- =============================================================================
-- 21. ACCT_PROVIDER_COMP_STATEMENTS: Monthly Provider P&L & Commission Accruals
-- =============================================================================
CREATE TABLE IF NOT EXISTS acct_provider_comp_statements (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE RESTRICT,
    fiscal_period_id UUID NOT NULL REFERENCES acct_fiscal_periods(id) ON DELETE RESTRICT,
    legal_entity_id UUID NOT NULL REFERENCES acct_legal_entities(id) ON DELETE RESTRICT,
    practice_id UUID NOT NULL REFERENCES practices(id) ON DELETE RESTRICT,
    provider_id UUID NOT NULL,
    comp_plan_id UUID REFERENCES acct_provider_comp_plans(id),
    gross_service_revenue NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    discounts_and_adjustments NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    net_collected_revenue NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    direct_inventory_cogs NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    allocated_merchant_fees NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    net_contribution_margin NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    retail_sales_revenue NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    total_wrvus NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    calculated_commission NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    draw_applied NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    net_payable_commission NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    status VARCHAR(25) NOT NULL DEFAULT 'draft'
        CHECK (status IN ('draft', 'approved', 'accrued_gl', 'paid')),
    journal_entry_id UUID REFERENCES acct_journal_entries(id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, fiscal_period_id, practice_id, provider_id)
);

-- =============================================================================
-- 22. ACCT_BUDGET_LINES: Dimensional Monthly Budgets for Variance Analysis
-- =============================================================================
CREATE TABLE IF NOT EXISTS acct_budget_lines (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE RESTRICT,
    fiscal_period_id UUID NOT NULL REFERENCES acct_fiscal_periods(id) ON DELETE RESTRICT,
    legal_entity_id UUID NOT NULL REFERENCES acct_legal_entities(id) ON DELETE RESTRICT,
    practice_id UUID REFERENCES practices(id),
    location_id UUID REFERENCES practice_locations(id),
    cost_center_id UUID REFERENCES acct_cost_centers(id),
    account_id UUID NOT NULL REFERENCES acct_chart_of_accounts(id) ON DELETE RESTRICT,
    scenario_name VARCHAR(40) NOT NULL DEFAULT 'Board Approved Budget', -- 'Board Approved Budget', 'Q3 Forecast', 'Stretch Target'
    budget_amount NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, fiscal_period_id, legal_entity_id, COALESCE(practice_id, '00000000-0000-0000-0000-000000000000'::uuid), COALESCE(cost_center_id, '00000000-0000-0000-0000-000000000000'::uuid), account_id, scenario_name)
);

-- =============================================================================
-- PERFORMANCE INDICES FOR SUB-10MS MULTI-DIMENSIONAL REPORTING
-- =============================================================================
CREATE INDEX IF NOT EXISTS idx_acct_jl_org_entity_prac_acct
    ON acct_journal_lines (organization_id, legal_entity_id, practice_id, account_id);

CREATE INDEX IF NOT EXISTS idx_acct_jl_source_drilldown
    ON acct_journal_lines (organization_id, encounter_id, pos_order_id, claim_id, inventory_txn_id);

CREATE INDEX IF NOT EXISTS idx_acct_jl_provider_margin
    ON acct_journal_lines (organization_id, practice_id, provider_id, account_id);

CREATE INDEX IF NOT EXISTS idx_acct_je_period_date
    ON acct_journal_entries (organization_id, fiscal_period_id, entry_date DESC, status);

CREATE INDEX IF NOT EXISTS idx_acct_def_rev_patient_active
    ON acct_deferred_revenue_contracts (organization_id, practice_id, patient_id, status);

CREATE INDEX IF NOT EXISTS idx_acct_cube_lookup
    ON acct_gl_period_balances (organization_id, fiscal_period_id, posting_basis, legal_entity_id, practice_id, account_id);
```

---

# PART V: Complete UI Surfaces, Configurable Forms (CF) & Navigation Integration

All accounting UI surfaces follow PF1's dual-surface architecture:
1. **Dedicated Executive Consoles (`/ui/accounting-console.html`)** for multi-column financial statement matrices, side-by-side multi-entity consolidation tables, and split-pane bank reconciliation.
2. **Schema-Driven Configurable Forms (`/ui/cf.html?formType=...`)** registered in `dynamic_forms` and `dynamic_forms_configuration` so every data entry workflow (Journal Entry, AP Bill Intake, Deferred Revenue Contract, Period Close Checklist, Provider Comp Rules) is 100% customizable in the CF Editor.

## 8. Global Clinic Switcher & Navigation Architecture (`sidebar.js`)

When a user with `finance_admin`, `cfo`, `controller`, or `admin` role opens PF1:
- The **Global Header Clinic Switcher Pill** (`sidebar.js`) supports both individual clinic scoping (`✨ ReCenter Oasis`, `🩺 ReCenter Medical`) and **`🏛️ Enterprise Consolidated (All Entities)`**.
- Under **`System` (`id: "system"`)** (and accessible via `All Forms CF` launcher and `F2` Master Navigation), the following 7 Accounting Surfaces are exposed:

| Surface ID | Route / CF Form Type | Primary Persona | Core Purpose |
| :--- | :--- | :--- | :--- |
| **1. Enterprise CFO & Multi-Entity Financial Console** | `/ui/accounting-console.html` & `acct_cfo_dashboard_cf` | Founder, CFO, PE Board, Controller | Consolidated & side-by-side P&L, Balance Sheet, Cash Flow, EBITDA Bridge, and Cost Center / Location drill-down. |
| **2. General Ledger, CoA & Journal Workbench** | `/ui/cf.html?formType=acct_journal_workbench_cf` | Controller, Senior Accountant | Chart of Accounts editor, Manual & Adjusting Journal Entry creator, Reversal action, and Audit Provenance Inspector. |
| **3. Daily Cash Close, Merchant & ERA Reconciliation** | `/ui/cf.html?formType=acct_bank_recon_cf` | Controller, Practice Manager | End-of-day front-desk drawer count, Stripe/Square payout batch matching, ERA 835 lockbox deposit matching, and monthly Bank Reconciliation lock. |
| **4. Deferred Revenue & Patient Liability Waterfall** | `/ui/cf.html?formType=acct_deferred_rev_cf` | Controller, Oasis Manager | ASC 606 rollforward for Aesthetic Packages, Syringe/Unit Banks, VIP Memberships, Gift Cards, and Prepayments. |
| **5. Accounts Payable & 3-Way Inventory Match** | `/ui/cf.html?formType=acct_ap_workbench_cf` | AP Specialist, Inventory Manager | Allergan/Galderma/Lab invoice entry, 3-way match against `inventory_lot` receipts, multi-clinic expense splitting, and 1099 vendor tracker. |
| **6. Provider Compensation & Margin Attribution** | `/ui/cf.html?formType=acct_provider_comp_cf` | Medical Director, Practice Manager, CFO | Per-provider Revenue, Direct DSCSA Lot COGS, Net Contribution Margin, wRVU production, and monthly commission statement approval. |
| **7. Intercompany MSO & Period Close Gate** | `/ui/cf.html?formType=acct_period_close_cf` | CFO, Controller | Automated MSO Management Fee calculation, Shared Overhead allocation run, Period Close Pre-Flight Gate, and QuickBooks/NetSuite/Tax Export. |

---

## 9. Wireframe & Functional Specifications of Each Surface

### Surface 1: Enterprise CFO & Multi-Entity Financial Console (`/ui/accounting-console.html`)

```
┌──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┐
│ 🏛️ ENTERPRISE ACCOUNTING & FINANCIAL CONSOLE                                 [Basis: ● Accrual (GAAP) | ○ Cash (Tax)]│
│ [Period: Oct 2026 ▼] [Hierarchy: Consolidated Org (All Entities) ▼] [Compare: Prior Month | Budget | Side-by-Side ▼] │
├──────────────────────────┬──────────────────────────┬──────────────────────────┬─────────────────────────────────────┤
│ CONSOLIDATED NET REVENUE │ GROSS MARGIN (AFTER COGS)│ CONSOLIDATED EBITDA      │ OPERATING CASH & LIQUIDITY          │
│ $482,910.00 (+14.2% MoM) │ $341,205.00 (70.7% GM)   │ $148,640.00 (30.8% Margin│ $612,480.00 (Across 3 Bank Accts)   │
│ Oasis: $298k | Med: $184k│ Lot COGS: $89.4k (18.5%) │ Valuation @ 14x: $24.9M  │ Deferred Rev Liability: $118,400.00 │
├──────────────────────────┴──────────────────────────┴──────────────────────────┴─────────────────────────────────────┤
│ [Tab 1: ● Side-by-Side Entity P&L] [Tab 2: ○ Balance Sheet] [Tab 3: ○ Location & Suite ROI] [Tab 4: ○ Cash Flow]     │
├────────────────────────────────────────────┬──────────────┬──────────────┬──────────────┬──────────────┬─────────────┤
│ ACCOUNT / FINANCIAL LINE                   │ RECENTER MSO │ RECENTER     │ RECENTER     │ INTERCOMPANY │ ENTERPRISE  │
│ (Click any figure to drill into GL & Chart)│ LLC (FEIN#1) │ OASIS (FEIN2)│ MED PC(FEIN3)│ ELIMINATIONS │ CONSOLIDATED│
├────────────────────────────────────────────┼──────────────┼──────────────┼──────────────┼──────────────┼─────────────┤
│ 4000 · OPERATING REVENUE                   │              │              │              │              │             │
│   4110 Aesthetic — Neurotoxins             │        $0.00 │  $142,800.00 │        $0.00 │        $0.00 │ $142,800.00 │
│   4120 Aesthetic — Dermal Fillers          │        $0.00 │   $84,500.00 │        $0.00 │        $0.00 │  $84,500.00 │
│   4130 Aesthetic — Lasers & Energy         │        $0.00 │   $48,200.00 │        $0.00 │        $0.00 │  $48,200.00 │
│   4140 Aesthetic — Retail Skincare         │        $0.00 │   $31,410.00 │        $0.00 │        $0.00 │  $31,410.00 │
│   4210 Medical — Gross E&M & Biopsies      │        $0.00 │        $0.00 │  $268,000.00 │        $0.00 │ $268,000.00 │
│   4410 Intercompany MSO Management Fee Inc │   $64,500.00 │        $0.00 │        $0.00 │ ($64,500.00) │       $0.00 │
│   4510 Less: Insurance Contractual Adjust  │        $0.00 │        $0.00 │  ($83,500.00)│        $0.00 │ ($83,500.00)│
│   4520 Less: Promo & Package Discounts     │        $0.00 │   ($8,500.00)│        $0.00 │        $0.00 │  ($8,500.00)│
│ ── TOTAL NET REVENUE                       │   $64,500.00 │  $298,410.00 │  $184,500.00 │ ($64,500.00) │ $482,910.00 │
├────────────────────────────────────────────┼──────────────┼──────────────┼──────────────┼──────────────┼─────────────┤
│ 5000 · COST OF GOODS SOLD & DIRECT CLINICAL│              │              │              │              │             │
│   5110 COGS — Neurotoxins (DSCSA Lots)     │        $0.00 │   $38,120.00 │        $0.00 │        $0.00 │  $38,120.00 │
│   5120 COGS — Dermal Fillers (DSCSA Lots)  │        $0.00 │   $26,400.00 │        $0.00 │        $0.00 │  $26,400.00 │
│   5130 COGS — Retail Skincare              │        $0.00 │   $11,885.00 │        $0.00 │        $0.00 │  $11,885.00 │
│   5210 Direct — Reference Lab & Pathology  │        $0.00 │        $0.00 │   $13,000.00 │        $0.00 │  $13,000.00 │
│   5310 Provider Commissions & wRVU Splits  │        $0.00 │   $24,800.00 │   $19,200.00 │        $0.00 │  $44,000.00 │
│   5410 Merchant Card Processing Fees       │        $0.00 │    $6,900.00 │    $1,400.00 │        $0.00 │   $8,300.00 │
│ ── GROSS PROFIT                            │   $64,500.00 │  $190,305.00 │  $150,900.00 │ ($64,500.00) │ $341,205.00 │
├────────────────────────────────────────────┼──────────────┼──────────────┼──────────────┼──────────────┼─────────────┤
│ 6000 · OPERATING EXPENSES                  │              │              │              │              │             │
│   6110 Administrative & Front-Desk Payroll │   $28,000.00 │   $32,000.00 │   $38,000.00 │        $0.00 │  $98,000.00 │
│   6210 Facility Rent & Suite Occupancy     │   $12,000.00 │   $18,000.00 │   $16,000.00 │        $0.00 │  $46,000.00 │
│   6310 Marketing & Patient Acquisition     │   $14,565.00 │   $18,000.00 │    $6,000.00 │        $0.00 │  $38,565.00 │
│   6810 Intercompany MSO Management Fee Exp │        $0.00 │   $36,850.00 │   $27,650.00 │ ($64,500.00) │       $0.00 │
│ ── NET OPERATING INCOME / EBITDA           │    $9,935.00 │   $85,455.00 │   $63,250.00 │        $0.00 │ $148,640.00 │
└────────────────────────────────────────────┴──────────────┴──────────────┴──────────────┴──────────────┴─────────────┘
```

#### Interactive Drill-Down Capabilities:
- **Cell Click ➔ Transaction Ledger Drawer:** Clicking `$38,120.00` on row `5110 COGS — Neurotoxins` under *ReCenter Oasis* opens a slide-over drawer listing every `acct_journal_lines` record, showing the exact Patient (`Elena Vance`), Provider (`Jennie Henault, RN`), DSCSA Vial Lot (`#C7492A`), Units Dispensed (`40U`), and a 1-click link to the signed clinical encounter.
- **Dimension Pivot Selector:** Users can pivot the columns dynamically by:
  1. **Legal Entity** (*MSO LLC* vs. *Oasis LLC* vs. *Medical P.C.* vs. *Eliminations*)
  2. **Practice** (*ReCenter Oasis* vs. *ReCenter Medical*)
  3. **Physical Location / Suite** (*Injectable Suite 1* vs. *Laser Suite 2* vs. *Exam Rooms 1–4*)
  4. **Cost Center / Service Line** (*Neurotoxins* vs. *Fillers* vs. *Lasers* vs. *Retail* vs. *Medical Derm*)
  5. **Provider** (*Dr. Marchand* vs. *Jennie Henault, RN* vs. *Sarah, Esthetician*)
  6. **Budget vs. Actual Variance** (`Actual $` | `Budget $` | `Variance $` | `Variance %`)

---

### Surface 2: Daily Cash Close, Merchant Payout & ERA 835 Bank Reconciliation (`acct_bank_recon_cf`)

Solves the single hardest daily operational problem in medical and aesthetic clinics: proving that every dollar rung up at the front desk or remitted by an insurance payer actually arrived in the bank account.

1. **Front-Desk End-of-Day Drawer Count (Oasis & Medical):**
   - Displays expected Cash, Check, and Terminal Card totals from `payment_transaction` for the active `practice_id` and `location_id`.
   - Receptionist enters physical cash count; system posts deposit slip (`DR 1020 Bank` / `CR 1050 Undeposited Cash`) and flags any cash over/short variance.
2. **Automated Stripe / Square Payout Batch Matching:**
   - Groups individual patient card swipes in `1060 Merchant Clearing` by processor payout batch ID, auto-deducts exact interchange/processing fees to `5410`, and matches the net deposit against `acct_bank_transactions`.
3. **Automated EDI 835 ERA Lockbox Matching:**
   - Matches ERA 835 check/EFT trace numbers (`payments.payment_number`) in `1070 ERA Clearing` directly against ACH deposits in `1030 Medical Lockbox Checking`.

---

### Surface 3: ASC 606 Deferred Revenue & Patient Wallet Sub-Ledger (`acct_deferred_rev_cf`)

Provides a complete liability rollforward report per practice:
$$\text{Ending Deferred Liability} = \text{Beginning Liability} + \text{New Package/Membership/Gift Card Sales} - \text{Chairside Redemptions} - \text{Recognized Breakage} - \text{Refunds}$$

- Displays patient-by-patient remaining unit/session balances and unearned dollar liabilities.
- Integrates directly with **Checkout CF** and **POS Order Entry CF** so receptionists see `"Available Package Credit: 2 of 3 BBL Sessions ($800.00 Unearned)"` at checkout.

---

### Surface 4: Accounts Payable & 3-Way DSCSA Inventory Matching (`acct_ap_workbench_cf`)

When *ReCenter Oasis* receives 20 vials of Botox from Allergan:
1. Clinical staff log the shipment in the Inventory module (`inventory_transaction` `txn_type = 'receive'`, creating `inventory_lot` rows with DSCSA serial/lot numbers and unit cost):
   - Auto-posts `DR 1410 Inventory Asset — Neurotoxins` / `CR 2015 Uninvoiced Inventory Receipt Clearing`.
2. When the Allergan invoice PDF arrives in `acct_ap_workbench_cf`:
   - The **3-Way Match Engine** compares the invoice quantity and unit price against the logged `inventory_lot` receipt.
   - If matched (`three_way_match_status = 'matched'`), clears `2015` into `2010 Trade Accounts Payable` and schedules ACH payment on `due_date`.

---

# PART VI: Backend API Surface & Service Architecture

## 10. Backend Route & Service Modules (`jac2024/app/com/claimsprocessing/util/`)

| Module File | Responsibility |
| :--- | :--- |
| **`AccountingRoutes.script`** | REST controller handling `/api/accounting/*` endpoints, enforcing dual `org_id` + `practice_id` / `legal_entity_id` RBAC scoping and audit logging. |
| **`AccountingPostingEngine.script`** | Deterministic event-to-GL double-entry compiler, idempotency checker, and atomic `acct_gl_period_balances` cube updater. |
| **`AccountingConsolidationService.script`** | Multi-entity trial balance aggregator, intercompany elimination engine, MSO management fee calculator, and P&L / Balance Sheet / Cash Flow generator. |
| **`AccountingSubledgerHooks.script`** | Non-blocking hooks wired into `PosRoutes.script`, `PaymentRoutes.script`, `ClaimRoutes.script`, and `InventoryRoutes.script` to trigger real-time GL posting. |

## 11. Complete REST API Specification

### A. Organizational Hierarchy, Entities & Chart of Accounts
- `GET /api/accounting/entities` — Lists all `acct_legal_entities` and their mapped `practices` & `practice_locations` for the caller's `organization_id`.
- `POST /api/accounting/entities` — Creates or updates a legal entity and its MSA fee schedule (`finance_admin` / `admin` only).
- `GET /api/accounting/cost-centers?practiceId=<uuid>` — Lists hierarchical cost centers and service lines.
- `GET /api/accounting/chart-of-accounts` — Returns the full hierarchical Chart of Accounts with live period balances.
- `POST /api/accounting/chart-of-accounts` — Adds or modifies a GL account.

### B. General Ledger, Journal Entries & Sub-Ledger Posting
- `GET /api/accounting/journals?periodId=<uuid>&legalEntityId=<uuid>&practiceId=<uuid>&sourceModule=<mod>` — Paginated journal entry ledger with dimensional filters.
- `GET /api/accounting/journals/{id}` — Full journal header, all 7-dimensional debit/credit lines, and clickable links to source clinical/financial records (`encounter_id`, `pos_order_id`, `claim_id`, `inventory_lot_id`).
- `POST /api/accounting/journals` — Posts a manual or adjusting journal entry (validates `SUM(debits) == SUM(credits)`, checks fiscal period is `open`, and blocks direct manual posting to `is_control_account = true` unless `cfo` override is supplied).
- `POST /api/accounting/journals/{id}/reverse` — Atomically creates an exact reversing journal entry (`reverses_journal_id = id`) and updates period balances.
- `POST /api/accounting/post-event` — Internal/API hook endpoint that ingests an operational event (`pos_checkout`, `inventory_dispense`, `era_remittance`, `claim_charge`) and idempotently produces the corresponding GL journal entry.

### C. Consolidated & Multi-Dimensional Financial Statements
- `GET /api/accounting/reports/income-statement`
  - **Query Parameters:** `startDate`, `endDate`, `basis` (`accrual` | `cash`), `groupBy` (`legal_entity` | `practice` | `location` | `cost_center` | `provider` | `month`), `includeEliminations` (`true` | `false`), `compareTo` (`prior_period` | `prior_year` | `budget`).
  - **Response:** Complete multi-column P&L matrix with Revenue, Contra-Revenue, COGS, Gross Margin, Operating Expenses, Intercompany Eliminations, and EBITDA.
- `GET /api/accounting/reports/balance-sheet`
  - **Query Parameters:** `asOfDate`, `basis` (`accrual` | `cash`), `groupBy` (`consolidated` | `legal_entity` | `practice`).
  - **Response:** Complete Assets, Liabilities (including Deferred Revenue & Intercompany breakdown), and Equity matrix, verifying `Assets == Liabilities + Equity`.
- `GET /api/accounting/reports/cash-flow` — Indirect & Direct Cash Flow Statement (`Operating`, `Investing`, `Financing`).
- `GET /api/accounting/reports/trial-balance` — Unadjusted, Adjusted, and Post-Close Trial Balance.
- `GET /api/accounting/reports/drilldown?accountId=<uuid>&legalEntityId=<uuid>&practiceId=<uuid>&periodId=<uuid>` — Returns all underlying `acct_journal_lines` and clinical/POS source metadata for any clicked cell on a financial statement.

### D. Deferred Revenue, AP, Bank Recon, Intercompany & Provider Comp
- `GET /api/accounting/deferred-revenue` — Returns the ASC 606 Deferred Revenue waterfall and patient contract balances (`acct_deferred_revenue_contracts`).
- `POST /api/accounting/deferred-revenue/{contractId}/redeem` — Records a chairside package/unit redemption and posts the unearned-to-earned GL journal entry.
- `GET /api/accounting/ap/bills` & `POST /api/accounting/ap/bills` — Lists and creates vendor bills with 3-way DSCSA lot receipt matching (`acct_ap_bills`).
- `POST /api/accounting/ap/payments` — Disburses vendor payment and posts AP settlement entry.
- `GET /api/accounting/bank-accounts` & `POST /api/accounting/bank-reconciliations/auto-match` — Runs automated deterministic + fuzzy matching between bank feed lines (`acct_bank_transactions`), Stripe/Square POS batches, and ERA 835 remittances.
- `POST /api/accounting/intercompany/mso-sweep` — Calculates and posts the monthly MSO Management Fee and shared overhead allocations across *ReCenter Medical, P.C.*, *ReCenter Oasis, LLC*, and *ReCenter MSO, LLC*.
- `POST /api/accounting/provider-comp/calculate` — Computes monthly clinician commission and wRVU statements (`acct_provider_comp_statements`) net of exact DSCSA lot COGS and merchant processing fees.
- `POST /api/accounting/periods/{id}/close` — Runs the 8-point Pre-Close Verification Gate (0 unposted POS orders, 0 unposted ERAs, `Due To == Due From`, balanced Trial Balance) and locks the fiscal period.

---

# PART VII: Phased Implementation & Three-Tier Deployment Roadmap

## 12. Engineering Execution Phases

```mermaid
flowchart LR
    P1["Phase 1: Database & Seed<br/>Schema V140 (22 acct_* tables)<br/>CoA, Legal Entities & Cost Centers"]
    P2["Phase 2: Posting Engine & Hooks<br/>AccountingPostingEngine.script<br/>POS, Inventory COGS, Claims & ERA"]
    P3["Phase 3: Consolidation & MSO<br/>Multi-Entity P&L, Balance Sheet<br/>Intercompany & Deferred Revenue"]
    P4["Phase 4: UI Console & 6 CFs<br/>accounting-console.html<br/>CF Schemas & Sidebar Integration"]
    P5["Phase 5: Backfill & 3-Tier Sync<br/>Historical Backfill Verification<br/>DEV (:8080) -> INT (:8090) -> PROD"]

    P1 --> P2 --> P3 --> P4 --> P5
```

### Phase 1: Database Schema Migration & Reference Enterprise Seeding (`Schema V140`)
1. Execute `V140__enterprise_accounting_core.sql` creating all 22 `acct_*` tables and performance indices.
2. Seed the canonical organizational accounting hierarchy for **ReCenter Medical & Wellness, LLC**:
   - **Legal Entities (`acct_legal_entities`):**
     - `LE-MSO`: *ReCenter MSO, LLC* (Corporate Management Entity)
     - `LE-OASIS`: *ReCenter Oasis, LLC* (Mapped to `ReCenter Oasis` practice)
     - `LE-MED-PC`: *ReCenter Medical, P.C.* (Mapped to `ReCenter Medical` practice)
   - **Cost Centers (`acct_cost_centers`):** `CC-110` Neurotoxins, `CC-120` Dermal Fillers, `CC-130` Lasers & Energy, `CC-140` Retail Cosmeceuticals, `CC-210` Clinical Dermatology, `CC-220` Surgical Biopsy & Pathology, `CC-900` Corporate G&A.
   - **Chart of Accounts (`acct_chart_of_accounts`):** Full `1000–9999` healthcare + aesthetic + MSO account tree.
   - **Fiscal Periods (`acct_fiscal_periods`):** Seed `2026-01` through `2026-12`.

### Phase 2: Automated Sub-Ledger Posting Engine & Historical Backfill
1. Implement `AccountingPostingEngine.script` and `AccountingSubledgerHooks.script`.
2. Wire automated double-entry posting into:
   - `pos_orders` / `payment_transaction` (Cash-pay checkout, card clearing, retail sales tax).
   - `inventory_transaction` (DSCSA lot dispense -> COGS `5110`/`5120`, receipts -> Inventory Asset `1410`/`1420`).
   - `claims` / `payments` (Medical charges -> Insurance AR `1210`, contractual allowances `4510`, ERA 835 remittances).
3. Run deterministic backfill utility (`bin/backfill-accounting-ledger.mjs`) over existing DEV transactions (`pos_orders`, `payment_transaction`, `clinical_treatment_line`, `inventory_transaction`, `claims`, `payments`) so the Executive CFO Console opens immediately with rich, real, balanced financial data.

### Phase 3: Multi-Entity Consolidation, Intercompany & Provider Comp APIs
1. Implement `AccountingRoutes.script` and `AccountingConsolidationService.script`.
2. Deliver sub-10ms P&L, Balance Sheet, Trial Balance, Deferred Revenue Waterfall, AP 3-Way Match, and Provider Compensation endpoints.

### Phase 4: Executive UI Surface (`/ui/accounting-console.html`) & Configurable Forms
1. Build `/ui/accounting-console.html` + `/ui/accounting-console.js` featuring the Side-by-Side Multi-Entity Consolidation table, Accrual/Cash toggle, Dimension Pivot (Entity / Practice / Location / Cost Center / Provider), and click-to-source audit drawer.
2. Register the 6 Accounting CF schemas (`acct_cfo_dashboard_cf`, `acct_journal_workbench_cf`, `acct_bank_recon_cf`, `acct_deferred_rev_cf`, `acct_ap_workbench_cf`, `acct_provider_comp_cf`, `acct_period_close_cf`) in `dynamic_forms` and `dynamic_forms_configuration`.
3. Update `sidebar.js` and `engine_configs` (`type = 'menu'`) across DEV, INT, and PROD.

### Phase 5: Three-Tier Promotion & Parity Certification (`DEV ➔ INT ➔ PROD`)
1. Verify all accounting invariants on **DEV (`http://127.0.0.1:8080`)**:
   - Trial Balance Check: `SUM(all debits) == SUM(all credits)` across every entity, practice, and period.
   - Balance Sheet Equation: `Total Assets == Total Liabilities + Total Equity` for each legal entity and consolidated org.
   - Intercompany Elimination Check: `Due From Affiliate (1350) + Due To Affiliate (2350) == $0.00` on consolidated view.
2. Stage and certify **INT (`http://127.0.0.1:8090`)** via `pfo-int.ps1 stage -CopyDb`.
3. Promote to **PROD (`https://practiceforceone.net`)** via `cloud-deploy.ps1` and `node bin/copy-db-local-to-cloud.mjs --apply` with 100% row-for-row table parity verification.
