# PracticeForceOne — ReCenter Medical & Oasis Services, Rooms & Membership Ingestion Architecture

**Document ID**: `PracticeForceOneReCenterServices.md`  
**Date**: October 23, 2026  
**Source Artifacts Analyzed**:
1. `ReCenter Medical & Oasis Service and membership Packages .xlsx` (18-Sheet Master Service, Room, Membership, Partner & Financial Model Workbook — Last Modified `2026-10-23`)
2. `Recenter Medical LLC_Chart of Accounts.xlsx` (ReCenter Medical LLC General Ledger Account Hierarchy — `2026-10-19`)
3. `ReCenter Core 15 Supplements (1).docx` & `products-ReCenterOasis*.csv` (Retail & Supplement SKU Catalogs)

**Target PracticeForceOne (PF1) Entities (`practices` table)**:
- **ReCenter Oasis, Yukon OK** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`) — *Medical Spa & Aesthetics (Cash-Pay Pilot Priority)*
- **ReCenter Medical, Yukon OK** (`abdfaad9-deb5-463d-a9f9-b9ac6e0e1078`) — *Primary Care, Wellness, Infusions, HRT & Diagnostics*

> [!IMPORTANT]
> **Founder Governance Alignment (`AGENTS.md` — 2026-10-19)**:  
> All immediate production engineering execution remains **100% focused on the ReCenter Oasis Cash-Pay Pilot (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)**. However, because the workbook defines **shared physical treatment rooms (Rooms 1–12 + Dedicated Emsella)**, **shared Oasis/Medical cross-entity services**, and **hybrid memberships (e.g., ReCenter Circle × Kalidy Kia + Circle Muse Aesthetics)**, PF1's single-database multi-practice architecture (`org_id` + `practice_id` + Master EMPI) is uniquely designed to ingest the Oasis catalog immediately while staging the Medical catalog and cross-entity entitlements cleanly behind practice-grain isolation.

---

## 1. Executive Summary: What Is in the Workbook & How PF1 Uses It

The `ReCenter Medical & Oasis Service and membership Packages .xlsx` workbook contains **18 structured worksheets** spanning five operational domains. Below is how each domain maps directly into PracticeForceOne's existing PostgreSQL tables, Custom Form (`CF`) runtime (`cf-runtime.js`), Kanban workflow engine (`kanban.html`), Point-of-Sale / Checkout (`pos-order-cf.html`, `checkout-cf.html`), and 7-Dimensional GAAP General Ledger (`accounting-console.html`):

| Workbook Domain | Source Sheets (18 Total) | Target PF1 Database Tables & `engine_configs` | Live PF1 UI & Operational Surfaces |
| :--- | :--- | :--- | :--- |
| **1. Physical Facility & Room Topology** | `Relaunch Room Plan` (12 rooms + Dedicated Emsella; 64 service-to-room mappings; Privacy tiers `Standard`, `High`, `Highest`) | `locations_cf_ecwdepth`, `resource_cf_default`, `engine_configs` (`config_type='operations'`, `kanban_card`, `scheduling`), `inventory_location` | **Kanban Room Assignment** (`/ui/kanban.html`), **Room-Aware Scheduling Modal**, **Discreet Public Signage Mode** (hiding sensitive service names on waiting-room displays for `Highest` privacy rooms) |
| **2. Master Service & Retail Catalog (64 Services)** | `All Services` (64), `Oasis Services` (27), `Medical Services` (37), `Oasis One Page`, `Medical One Page`, `Medical Half Page Menu`, `Infusions Half Page`, `Wellness + Medical Menu` | `clinical_service`, `clinical_service_price`, `clinical_service_consent_requirement`, `clinical_service_photo_requirement`, `clinical_service_treatment_area`, `appointment_types`, `inventory_product` | **Patient Chart Scheduling** (`+ Create Appointment`), **Encounter CF** (`/ui/encounter-cf.html`), **POS Order Entry CF** (`/ui/pos-order-cf.html`), **Checkout CF** (`/ui/checkout-cf.html`), **Patient Portal Service Menus** |
| **3. Oasis Memberships, Wallets & Pathways** | `Oasis Membership Plan` (8 programs + 27-service fit matrix), `Oasis Membership Playbooks`, `Oasis Glow Club One Page`, `Brow Maintenance Club`, `The Crown Collection` | `patient_payment_plans`, `payment_plan_installments`, `patient_account_transactions`, `engine_configs` (`aesthetic_blueprint`, `service_classification`), ASC 606 Contract Liabilities | **Checkout & POS Membership Benefit Auto-Apply**, **Patient Chart Membership Badge & Wallet Ledger**, **90-Day Progress Imaging & Pre-Booking Prompts** |
| **4. Medical Concierge & Corporate Partner Memberships** | `Medical Membership Packages` (`Access Essential`, `Care Plus`, `Concierge Premier`), `Kalidy Kia Memberships` (`Circle One`, `Circle Black`, `Circle Elite`, `Circle Muse Aesthetics`, `Metabolic Weight Management`) | `patient_access_group_members`, `patient_care_plans`, `engine_configs` (`lifecycle_rules`, `workflow`, `screening_rule`), SLA timers on `portal_messages` & `appointments` | **NP/PA First-Line ➔ MD Escalation Routing**, **Telehealth Weekly/Annual Cap Counters**, **Tox Unit Bank (`10 units/mo` + `$8/unit` overage)**, **Partner Eligibility Verification** |
| **5. Financial Ramp, Room-Hour Economics & GAAP GL** | `Medical Revenue Model` (`$1.24M` Yr 1 ramp), `Medical Income Plan` (90-day roadmap & weekly scorecard), plus `Recenter Medical LLC_Chart of Accounts.xlsx` | `acct_chart_of_accounts`, `acct_posting_rules`, `acct_gl_period_balances`, `acct_bank_accounts` (`MidFirst`, `Prism`, `Square`), `engine_configs` (`dashboard`) | **Executive Dashboard KPI Scorecards** (Contribution per Room-Hour, Break-Even Tracker `$81,431/mo`, Show/Conversion Rates) & **GAAP Accounting Console** (`/ui/accounting-console.html`) |

---

## 2. End-to-End Ingestion & Operational Architecture in PF1

```mermaid
flowchart TB
    subgraph Source["Source Workbook (18 Sheets) + CoA"]
        S1["Relaunch Room Plan\n(13 Rooms + Privacy Tiers)"]
        S2["Oasis (27) & Medical (37)\nService Catalogs + Menus"]
        S3["Oasis Memberships\n(Glow, Brow, Crown, Wallet, Replenish)"]
        S4["Medical & Kalidy Kia Memberships\n(Access/Care/Premier + Circle/Muse)"]
        S5["Revenue Model ($1.24M)\n+ ReCenter LLC Chart of Accounts"]
    end

    subgraph Ingestion["PF1 Deterministic Ingestion Pipeline"]
        I1["Room & Resource Seeder\n(engine_configs: operations / scheduling)"]
        I2["Catalog & Appointment Seeder\n(clinical_service + appointment_types + inventory_product)"]
        I3["Membership & Entitlement Engine\n(patient_payment_plans + patient_account_transactions)"]
        I4["Clinical Guardrail & Routing Rules\n(screening_rule + cdie_rules + SLA timers)"]
        I5["GAAP GL & Dashboard KPI Seeder\n(acct_chart_of_accounts + acct_posting_rules)"]
    end

    subgraph Runtime["Live PF1 Runtime Surfaces"]
        R1["Portal Intake & Booking\n(portal_intake_cf / portal_scheduling_cf)"]
        R2["16-Lane Live Kanban\n(Room Assignment + Privacy Masking + Blocker Quarantine)"]
        R3["Encounter CF\n(Consent/Photo Gate + Vial/Lot Drawdown + Rx Fax/Wet-Sign)"]
        R4["Checkout CF & POS Order Entry\n(Member Credit/Unit Bank Redemption + Square Terminal)"]
        R5["7-Dim GAAP General Ledger & Executive Scorecard\n(ASC 606 Deferred Revenue + Contribution / Room-Hour)"]
    end

    S1 --> I1 --> R2
    S2 --> I2 --> R1 & R3 & R4
    S3 --> I3 --> R4 & R5
    S4 --> I4 --> R1 & R2 & R3
    S5 --> I5 --> R5
```

---

## 3. Deep-Dive 1: Physical Facility, 13-Room Topology & Privacy Masking (`Relaunch Room Plan`)

Sheet 1 (`Relaunch Room Plan`) establishes a **12-room multipurpose layout plus 1 dedicated Emsella room (13 rooms total)** across ReCenter Oasis and ReCenter Medical, with explicit **Public Signage**, **Internal Function**, **Entity Ownership**, and **Privacy Levels** (`Standard`, `High`, `Highest`).

### 3.1 Complete 13-Room Matrix & PF1 Ingestion Mapping

| Room ID | Public Sign (Guest-Facing) | Internal Function (Staff-Facing) | Mapped Services | Privacy Tier | Entity Scope | PF1 Room / Kanban / Inventory Ingestion Behavior |
| :--- | :--- | :--- | :---: | :---: | :--- | :--- |
| **Room 1** | *Advanced Technology* | XERF, Aura + ULTRA | 3 (`XERF`, `Aura`, `ULTRA`) | `High` | `Oasis / Medical` | Dedicated device resource lock in `scheduling` so two Room 1 device treatments cannot double-book. Requires pre-treatment photo capture (`Aura`). |
| **Room 2** | *Skin + Scalp Analysis* | Alma TED + Skin/Scalp Analyzer | 2 (`Alma TED`, `Skin & Scalp Analyzer`) | `High` | `Oasis / Medical` | Linked to **Crown Collection** and **Glow Reserve** 90-day/6-month progress imaging protocols (`clinical_service_photo_requirement`). |
| **Room 3** | *IV + Injection Wellness* | IV Therapy + Wellness Injections | 19 (10 Infusions + 9 Wellness Injections) | `High` | `Medical` | Supports **multi-chair concurrent scheduling** (IV chair capacity) + sub-location inventory (`inventory_location` = `Room 3 IV & Injection Sub-Vault`) for lot/vial drawdown. |
| **Room 4** | *Hair + Scalp Wellness* | Hair Restoration | 1 (`PRP Hair Restoration`) | `High` | `Oasis / Medical` | Requires PRP kit consumable drawdown + procedure consent (`procedure_consent_default`) + baseline scalp photos. |
| **Room 5** | *Skin Health* | Facials + Microneedling | 6 (`Dermaplaning`, `HydraFacial`, `Signature Facial`, `Targeted Facial Add-Ons`, `SkinPen Microneedling`, `Vampire Facial – PRP`) | `Standard` | `Oasis / Medical` | Core room for **Oasis Glow Club** monthly visits. Tracks room-hour utilization against the `≤85%` membership capacity guardrail. |
| **Room 6** | *Wellness Boutique* | Supplements + Intimate Wellness Retail | 4 (`Revision Skincare`, `Supplements`, `Between the Sheets`, `Other Intimate Wellness`) | `High` | `Oasis / Medical` | Mapped to **POS Order Entry CF** (`/ui/pos-order-cf.html`) and private retail consultation workflow; deducts physical retail inventory from `inventory_balance`. |
| **Room 7** | *Weight Management* | Medical Weight Management | 2 (`Semaglutide`, `Tirzepatide` + Oral pathway) | `Highest` | `Medical` | Triggers **Metabolic Weight Management** CF module in `encounter-cf.html` (monthly weight, waist, tolerability, 90-day body composition, GLP-1/GIP dosing & Rx fax). |
| **Room 8** | *Member Services* | Membership + Med Access | 2 (`Membership Enrollment`, `ReCenter Med Access`) | `High` | `Medical` | Concierge enrollment desk; launches **Membership Enrollment Agreement CF**, autopay card-on-file capture, and books initial 60-day health-planning or 3-visit prebook series. |
| **Room 9** | *Hormone + Sexual Wellness* | HRT + Sexual Health | 4+ (`Female/Male Hormone Pellets`, `HRT Consult`, `Sexual Health Consult`, `P-Shot`, `O-Shot`, `GAINSWave`) | `Highest` | `Medical` | **Discreet Privacy Masking (`Highest`)**: Kanban board displays only *"Room 9 — Private Consult"* on shared monitors; full pellet lot/dosage insertion log and consent required in Encounter CF. |
| **Room 10** | *Complete Medical Care* | Functional, Primary + Urgent Care | 3 (`Functional Medicine`, `Family / Primary Medicine`, `Urgent Care Services`) | `Highest` | `Medical` | Supports both cash-pay/concierge membership visits (`Access Essential`, `Care Plus`, `Concierge Premier`, `Circle`) and standard primary/urgent medical encounters. |
| **Room 11** | *Diagnostic Consultation* | Allergy, Genetics + Specialized Labs | 6 (`AllerCare Testing`, `AllerCare Drops`, `Pharmacogenetic Testing`, `Specialized UTI Lab`, `Specialized STI Lab`, `Cardiac Screening`) | `Highest` | `Medical` | Specimen collection & diagnostic order workflow (`diagnostic_orders`, `lab-results-order-cf-v1`). Note: `Cardiac Screening` ingested with `active = false` (`Coming soon`). |
| **Room 12** | *Aesthetic Studio* | Injectables, Brows, Lashes + Waxing | 11 (`Botox`, `Daxxify`, `Dermal Fillers`, `Brow Lamination`, `Brow Tint & Wax`, `Brow Wax`, `Lash Extensions`, `Lash Lift`, `Lash Lift & Tint`, `Face Wax`, `Lip / Chin Wax`) | `High` | `Oasis / Medical` | High-turn aesthetic room. Neurotoxins (`Botox`, `Daxxify`) and `Dermal Fillers` enforce per-unit / per-syringe lot drawdown, anatomical site mapping, and `Circle Muse` unit-bank redemption. |
| **Dedicated** | *Core Wellness* | Emsella Pelvic Wellness | 1 (`Emsella`) | `Highest` | `Medical` | Dedicated 30-minute electromagnetic pelvic floor chair resource; tracks 6-session prepaid package balances (`$250/session` modeled). |

### 3.2 How PF1 Uses the Room & Privacy Metadata
1. **Kanban Room Pill & Capacity Routing (`kanban.html`)**:
   - When an appointment is created for any of the 64 services, PF1 automatically suggests the default room from `Relaunch Room Plan` (e.g., `HydraFacial` ➔ `Room 5 (Skin Health)`; `Botox` ➔ `Room 12 (Aesthetic Studio)`; `Glow Drip` ➔ `Room 3 (IV + Injection Wellness)`).
2. **Guest-Facing vs. Internal Signage (`public_sign` vs. `internal_function`)**:
   - Patient portal appointment confirmations, SMS/email reminders, and check-in screens display the **Public Sign** (e.g., *"Room 9 — Hormone + Sexual Wellness"* or *"Room 6 — Wellness Boutique"*), while provider workstations display the **Internal Function** and specific procedure.
3. **`Highest` Privacy Tier Guardrail**:
   - Services in Rooms 7, 9, 10, 11, and Dedicated Emsella carry `privacy_level = 'HIGHEST'`, automatically suppressing sensitive procedure names (`Specialized STI Lab`, `P-Shot`, `O-Shot`, `Between the Sheets Products`) on Hallway/Front-Desk Kanban views and printing discreet line-item descriptions on walkout receipts when requested.

---

## 4. Deep-Dive 2: Master 64-Service Catalog Ingestion (`All Services`, `Oasis Services`, `Medical Services`)

Currently, `pfo-postgres` has 14 `clinical_service` rows seeded for `ReCenter Oasis` (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`) and 7 for `ReCenter Medical` (`abdfaad9-deb5-463d-a9f9-b9ac6e0e1078`). The workbook defines **64 canonical services** (**27 Oasis** + **37 Medical**, with 22 shared `Oasis / Medical` cross-entity services on the `Relaunch Room Plan`).

### 4.1 ReCenter Oasis Catalog (27 Services — Practice `bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)

| # | Service Code (PF1) | Service Name | Workbook Category | Duration | Room | Pricing Basis | Membership Fit (`Oasis Membership Plan`) | PF1 Clinical & Inventory Rules |
| :-: | :--- | :--- | :--- | :---: | :---: | :---: | :--- | :--- |
| 1 | `OASIS-DERMAPLANE` | **Dermaplaning** | Advanced Facials & Skin Treatments | 30–45 min (`45`) | Room 5 | `PER_SESSION` | `Strong` (Every 4–6 wks) | Contraindication check (active acne/isotretinoin) |
| 2 | `OASIS-HYDRAFACIAL` | **HydraFacial** | Advanced Facials & Skin Treatments | 30–60 min (`45`) | Room 5 | `PER_SESSION` | `Strong` (Core / Monthly Credit) | Base level vs. paid booster add-ons |
| 3 | `OASIS-SIG-FACIAL` | **Signature Facial** | Advanced Facials & Skin Treatments | 60 min (`60`) | Room 5 | `PER_SESSION` | `Strong` (Glow Club Core) | 1 included/mo in Glow Club (`$129/$169/$239`) |
| 4 | `OASIS-FACIAL-ADDON` | **Targeted Facial Add-Ons** | Advanced Facials & Skin Treatments | 15–30 min (`20`) | Room 5 | `PER_ADDON` | `Strong` (Glow Reserve/Privé) | Hydration, brightening, resurfacing enhancements |
| 5 | `OASIS-XERF` | **XERF** | Advanced Technology | 30–60 min (`45`) | Room 1 | `PER_SESSION` | `Series` (Annual plan / 15% off Muse) | RF skin tightening consent + baseline photo |
| 6 | `OASIS-AURA` | **Aura** | Advanced Technology | Consult (`30`) | Room 1 | `PER_SESSION` | `Series` (Banked credit / Muse baseline) | 3D Aura Reality imaging capture into Patient Chart |
| 7 | `OASIS-ULTRA` | **ULTRA** | Advanced Technology | Consult (`45`) | Room 1 | `PER_SESSION` | `Series` (Banked credit / 15% off Muse) | Laser resurfacing parameters + photo + consent |
| 8 | `OASIS-ALMA-TED` | **Alma TED** | Hair & Scalp Wellness | Consult (`45`) | Room 2 | `PER_SESSION` | `Strong` (TED Pathway / Crown Revival) | Non-invasive ultrasound scalp parameters |
| 9 | `OASIS-SCALP-ANALYZER` | **Skin & Scalp Analyzer** | Hair & Scalp Wellness | Consult (`30`) | Room 2 | `PER_SESSION` | `Strong` (Enrollment + Qtrly Check) | Standardized 90-day progress photo comparison |
| 10 | `OASIS-PRP-HAIR` | **PRP Hair Restoration** | Hair & Scalp Wellness | 60 min (`60`) | Room 4 | `PER_SESSION` | `Series` (Crown Evolve / Regenerative) | Centrifuge/PRP kit lot tracking + consent |
| 11 | `OASIS-BROW-LAM` | **Brow Lamination** | Brows | 45–60 min (`45`) | Room 12 | `PER_SESSION` | `Strong` (Every 6–8 wks / Brow Club) | Patch test & skin sensitivity check; 8-wk cadence lock |
| 12 | `OASIS-BROW-TINT-WAX` | **Brow Tint & Wax** | Brows | 20–30 min (`30`) | Room 12 | `PER_SESSION` | `Strong` (Monthly choice) | Records preferred shape & tint formula in CF |
| 13 | `OASIS-BROW-WAX` | **Brow Wax** | Brows | 15–20 min (`20`) | Room 12 | `PER_SESSION` | `Strong` (Brow Classic `$75/mo`) | 1 credit/cycle; expires monthly |
| 14 | `OASIS-RETAIL-REVISION` | **Revision Skincare Products** | Clinical Skincare & Wellness Products | Retail (`15`) | Room 6 | `RETAIL_SKU` | `Subscription` (Oasis Replenish / 10–15% off) | Linked to `products-ReCenterOasis*.csv` SKUs in POS |
| 15 | `OASIS-RETAIL-SUPP` | **Supplements** | Clinical Skincare & Wellness Products | Retail (`15`) | Room 6 | `RETAIL_SKU` | `Subscription` (Core 15 Supplements) | Linked to `ReCenter Core 15 Supplements.docx` |
| 16 | `OASIS-RETAIL-BTS` | **Between the Sheets Products** | Clinical Skincare & Wellness Products | Retail (`15`) | Room 6 | `RETAIL_SKU` | `Subscription` (Private Replenish) | Discreet POS receipt description option |
| 17 | `OASIS-RETAIL-INTIMATE` | **Other Intimate Wellness Products** | Clinical Skincare & Wellness Products | Retail (`15`) | Room 6 | `RETAIL_SKU` | `Subscription` (Private Replenish) | Private consultation required before POS sale |
| 18 | `OASIS-BOTOX` | **Botox** | Injectables & Wrinkle Relaxers | 15–30 min (`30`) | Room 12 | `PER_UNIT` | `Credit` (Wallet / Circle Muse 10u/mo) | DSCSA Vial Lot #, Expiration, Injection Site Map, Units |
| 19 | `OASIS-DAXXIFY` | **Daxxify** | Injectables & Wrinkle Relaxers | 15–30 min (`30`) | Room 12 | `PER_UNIT` | `Credit` (Wallet / Member Pricing) | Peptide-formulated toxin Lot #, Site Map, Units |
| 20 | `OASIS-FILLER-SYR` | **Dermal Fillers** | Injectables & Wrinkle Relaxers | 30–60 min (`45`) | Room 12 | `PER_SYRINGE` | `Credit` (Banked Credit) | Lidocaine/hyaluronate screening rule + Syringe Lot # |
| 21 | `OASIS-LASH-EXT` | **Lash Extensions** | Lashes | 90–120 min (`105`) | Room 12 | `PER_SESSION` | `Strong` (Monthly Dollar Credit) | Dollar-credit cap protects 90–120 min labor margin |
| 22 | `OASIS-LASH-LIFT` | **Lash Lift** | Lashes | 45–60 min (`60`) | Room 12 | `PER_SESSION` | `Strong` (Every 6–8 wks) | Semi-permanent curl protocol + consent |
| 23 | `OASIS-LASH-LIFT-TINT` | **Lash Lift & Tint** | Lashes | 60 min (`60`) | Room 12 | `PER_SESSION` | `Strong` (Every 6–8 wks) | Combined lift + tint protocol |
| 24 | `OASIS-SKINPEN` | **SkinPen Microneedling** | Regenerative Skin Treatments | 60–90 min (`75`) | Room 5 | `PER_SESSION` | `Series` (Skin Renewal Plan) | Single-use sterile cartridge lot # + post-care instructions |
| 25 | `OASIS-VAMPIRE-PRP` | **Vampire Facial – PRP** | Regenerative Skin Treatments | 60–90 min (`75`) | Room 5 | `PER_SESSION` | `Series` (Face & Neck or Neck Only) | Blood draw + PRP spin protocol + microneedling consent |
| 26 | `OASIS-WAX-FACE` | **Face Wax** | Waxing | 20–30 min (`25`) | Room 12 | `PER_SESSION` | `Strong` (Every 3–5 wks) | Retinoid/isotretinoin deferral check (`AES-ISOTRETINOIN-DEFER`) |
| 27 | `OASIS-WAX-LIP-CHIN` | **Lip / Chin Wax** | Waxing | 10–15 min (`15`) | Room 12 | `PER_SESSION` | `Strong` (Included in Brow Signature) | Defines upper-lip and/or chin area |

---

### 4.2 ReCenter Medical Catalog (37 Services — Practice `abdfaad9-deb5-463d-a9f9-b9ac6e0e1078`)

| # | Service Code (PF1) | Service Name | Workbook Category | Duration / Visit | Room | Modeled Avg Price (`Revenue Model`) | PF1 Clinical & Encounter Workflow |
| :-: | :--- | :--- | :--- | :---: | :---: | :---: | :--- |
| **IV Infusions (10)** | | | | | **Room 3** | **`$199` avg** | **IV Therapy Flowsheet CF (Vitals, Site, Lot, Rate)** |
| 1 | `MED-IV-GLOW` | **Glow Drip** | Infusions | 45–60 min (`60`) | Room 3 | `$199` | Vit C, Glutathione, B-Complex, Biotin drawdown |
| 2 | `MED-IV-GLUTATHIONE` | **Glutathione Infusion** | Infusions | 20–45 min (`30`) | Room 3 | Tiered by dose | Dose selector: `Boost Add-On`, `Low`, `Mid`, `High`, `Max` |
| 3 | `MED-IV-HANGOVER` | **Hangover Relief** | Infusions | 30–45 min (`45`) | Room 3 | `$199` | Rehydration + recovery blend |
| 4 | `MED-IV-HYDRATION` | **Hydration Therapy** | Infusions | 30–45 min (`45`) | Room 3 | Tiered (`500mL`/`1L`) | Bag volume selector (`500 mL` or `1,000 mL` NS/LR) |
| 5 | `MED-IV-IRON` | **Iron Infusion** | Infusions | 1–3 hours (`120`) | Room 3 | Medical / Specialty | Requires ferritin/iron lab verification & extended vitals |
| 6 | `MED-IV-JESUS-SHOT` | **Jesus Shot** | Infusions | Per session (`30`) | Room 3 | Per session | High-potency anti-inflammatory protocol + consent |
| 7 | `MED-IV-MIGRAINE` | **Migraine Relief** | Infusions | 30–45 min (`45`) | Room 3 | `$199` + add-ons | Includes Zofran + Toradol lot tracking; pre/post pain score |
| 8 | `MED-IV-OZONE` | **Ozone Therapy** | Infusions | Per session (`45`) | Room 3 | Per session | Ozone IV protocol & informed consent |
| 9 | `MED-IV-PREPARTY` | **Pre-Party Drip** | Infusions | 30–45 min (`45`) | Room 3 | `$199` | Energizing + protective IV blend |
| 10 | `MED-IV-VITC` | **Vitamin C Infusion** | Infusions | 30–60 min (`45`) | Room 3 | Tiered (`10g`/`20g`) | Dose selector (`10,000 mg` vs. `20,000 mg`); G6PD screen rule |
| **Wellness Injections (9)** | | | | | **Room 3** | **`$45` avg** | **IM/SubQ Injection Log CF (Deltoid/Gluteal, Lot, Exp)** |
| 11 | `MED-INJ-DEX` | **Dexamethasone** | Wellness Injections | Per visit (`15`) | Room 3 | `$45` | Corticosteroid IM log + blood glucose warning |
| 12 | `MED-INJ-HRT-SKINNY` | **HRT / Skinny Injection** | Wellness Injections | Per visit (`15`) | Room 3 | `$45` | Combined hormone + lipotropic injection |
| 13 | `MED-INJ-HRT` | **HRT Injection** | Wellness Injections | Per visit (`15`) | Room 3 | `$45` | Testosterone/Estradiol cypionate lot + DEA tracking if C-III |
| 14 | `MED-INJ-SKINNY` | **Skinny Shot** | Wellness Injections | Per visit (`15`) | Room 3 | `$45` | MIC + B12 lipotropic blend |
| 15 | `MED-INJ-TORADOL` | **Toradol** | Wellness Injections | Per visit (`15`) | Room 3 | `$45` | Ketorolac IM; NSAID allergy & renal/bleeding screen |
| 16 | `MED-INJ-B12` | **Vitamin B12** | Wellness Injections | Per visit (`15`) | Room 3 | `$45` | Methylcobalamin / Cyanocobalamin 1 mL IM |
| 17 | `MED-INJ-VITD-100K` | **Vitamin D 100K** | Wellness Injections | Per visit (`15`) | Room 3 | `$45` | High-dose 100,000 IU IM; checks baseline 25-OH Vit D |
| 18 | `MED-INJ-VITD-50K` | **Vitamin D 50K** | Wellness Injections | Per visit (`15`) | Room 3 | `$45` | Standard-dose 50,000 IU IM |
| 19 | `MED-INJ-ZOFRAN` | **Zofran** | Wellness Injections | Per visit (`15`) | Room 3 | `$45` | Ondansetron IM/IV anti-nausea |
| **Hormone & Sexual Health (8)** | | | | | **Room 9 / Ded.** | **`$425` / `$250`** | **Highest Privacy + Pellet Insertion / PRP / Device CF** |
| 20 | `MED-HRT-PELLET-F` | **Female Hormone Pellets** | Hormone & Sexual Health | Procedure (`45`) | Room 9 | `$425` avg | Pellet lot #, mg dose, insertion site, trochar sterile log |
| 21 | `MED-HRT-PELLET-M` | **Male Hormone Pellets** | Hormone & Sexual Health | Procedure (`45`) | Room 9 | `$425` avg | Testosterone pellet lot # (DEA C-III inventory log) |
| 22 | `MED-HRT-CONSULT` | **HRT Consultation** | Hormone & Sexual Health | Consult (`45`) | Room 9 | `$425` / Member | Symptom scale + baseline hormone panel order set |
| 23 | `MED-SEX-CONSULT` | **Sexual Health Consultation** | Hormone & Sexual Health | Consult (`45`) | Room 9 | `$425` / Member | Confidential assessment + pathway plan |
| 24 | `MED-EMSELLA` | **Emsella** | Hormone & Sexual Health | 30 min (`30`) | Dedicated | `$250`/session | 6-session package tracker (`$1,500` series); pacemaker screen |
| 25 | `MED-PSHOT` | **P-Shot** | Hormone & Sexual Health | Procedure (`60`) | Room 9 | `$650`+ | Male PRP procedure consent + PRP kit lot drawdown |
| 26 | `MED-OSHOT` | **O-Shot** | Hormone & Sexual Health | Procedure (`60`) | Room 9 | `$650`+ | Female PRP procedure consent + PRP kit lot drawdown |
| 27 | `MED-GAINSWAVE` | **GAINSWave** | Hormone & Sexual Health | Series (`30`) | Room 9 | Series price | Acoustic-wave pulse count, intensity, and session counter |
| **Weight Management (3)** | | | | | **Room 7** | **`$349`/active mo** | **12-Week Metabolic Pathway + Rx Fax (`UC-RX-07`)** |
| 28 | `MED-WT-SEMA` | **Semaglutide** | Weight Management | Ongoing weekly (`20`) | Room 7 | `$349`/mo pathway | Weekly dose titration, weight/waist trend, GI side-effect log |
| 29 | `MED-WT-TIRZ` | **Tirzepatide** | Weight Management | Ongoing weekly (`20`) | Room 7 | `$349`/mo pathway | Weekly GLP-1/GIP titration + 90-day body composition review |
| 30 | `MED-WT-ORAL` | **Oral Weight-Management Medications** | Weight Management | Ongoing (`20`) | Room 7 | `$199`/mo + Rx | Prescribing via 456 Greater OKC Pharmacy Fax / Wet-Sign |
| **Membership & Medical Access (2)** | | | | | **Room 8** | **`$99–$299`/mo** | **Concierge Membership Agreement & Entitlement Setup** |
| 31 | `MED-MEM-ENROLL` | **Membership Enrollment** | Membership & Medical Access | Consult (`30`) | Room 8 | `$0` (Enrollment) | Selects tier, signs agreement, stores card on file, books Visit 1 |
| 32 | `MED-MEM-ACCESS` | **ReCenter Med Access** | Membership & Medical Access | Ongoing (`15`) | Room 8 | `$149`/mo anchor | Care navigation, referral tracking, annual benefit counters |
| **Comprehensive Medical Care (3)** | | | | | **Room 10** | **`$175` avg** | **Primary, Functional & Same-Day Urgent Encounters** |
| 33 | `MED-CARE-FUNC` | **Functional Medicine** | Comprehensive Medical Care | Consult (`60`) | Room 10 | `$175` / Member | Root-cause intake + quarterly follow-up care roadmap |
| 34 | `MED-CARE-PRIMARY` | **Family / Primary Medicine** | Comprehensive Medical Care | By appt (`30`) | Room 10 | `$175` / Included | Decrements annual primary-care visit allowance (`Care Plus`/`Premier`) |
| 35 | `MED-CARE-URGENT` | **Urgent Care Services** | Comprehensive Medical Care | Same day (`20`) | Room 10 | `$175` / `$49` Mem | Same-day acute visit or telehealth urgent care allowance |
| **Advanced Diagnostics & Prevention (6)** | | | | | **Room 11** | **`$275` avg** | **Diagnostic Order Sets + Specimen Collection + Interpretation** |
| 36 | `MED-DX-ALLERCARE-TEST` | **AllerCare Allergy Testing** | Advanced Diagnostics & Prevention | Consult (`45`) | Room 11 | `$275` avg | Environmental sensitivity panel + results consult |
| 37 | `MED-DX-ALLERCARE-DROPS` | **AllerCare Allergy Drops** | Advanced Diagnostics & Prevention | Ongoing (`15`) | Room 11 | Monthly maintenance | Personalized sublingual immunotherapy refill + quarterly review |
| 38 | `MED-DX-PGX` | **Pharmacogenetic Testing** | Advanced Diagnostics & Prevention | Consult (`30`) | Room 11 | `$275` avg | Swab collection + permanent PGx alert flag in Patient Chart |
| 39 | `MED-DX-UTI` | **Specialized UTI Lab** | Advanced Diagnostics & Prevention | Lab (`15`) | Room 11 | `$275` avg | PCR/targeted urinary pathogen + sensitivity order |
| 40 | `MED-DX-STI` | **Specialized STI Lab** | Advanced Diagnostics & Prevention | Lab (`15`) | Room 11 | `$275` avg | Confidential STI panel with `Highest` privacy lock |
| 41 | `MED-DX-CARDIAC` | **Cardiac Screening** | Advanced Diagnostics & Prevention | *Coming soon* | Room 11 | *Inactive* | **Guardrail (`R135`)**: Ingested with `active = false` until launch |
| **Hair, Scalp & Regenerative Skin (3) + Peptide Therapy (1)** | | | | | **Rooms 2, 4, 5, 9** | **`$650` avg** | **Cross-Entity Regenerative & Peptide Protocols** |
| 42 | `MED-REGEN-PRP-HAIR` | **PRP Hair Restoration** | Hair, Scalp & Regenerative Skin | 60 min (`60`) | Room 4 | `$650` | Cross-mapped with `OASIS-PRP-HAIR` |
| 43 | `MED-REGEN-ALMA-TED` | **Alma TED** | Hair, Scalp & Regenerative Skin | Consult/series (`45`) | Room 2 | Series | Cross-mapped with `OASIS-ALMA-TED` |
| 44 | `MED-REGEN-SKINPEN-PRP` | **SkinPen + PRP** | Hair, Scalp & Regenerative Skin | 60–90 min (`75`) | Room 5 | `$650` | Combined microneedling + PRP (`Vampire Facial`) |
| 45 | `MED-PEPTIDE-CONSULT` | **Peptide Therapy Consultation** | Peptide Therapy | Consult (`30`) | Room 9 | Consult / Circle | Clinical eligibility, consent, compounding Rx, monitoring |

---

## 5. Deep-Dive 3: Membership, Package & Wallet Engine Architecture

A central insight of the workbook is that ReCenter does **not** use one single membership pattern—it uses **five distinct commercial entitlement patterns**, all of which must be represented deterministically in PF1's Checkout, POS, Scheduling, and General Ledger engines:

### 5.1 The 5 Entitlement Patterns in the Workbook

| Pattern Code | Entitlement Pattern | Workbook Examples | Expiration / Rollover Rule | PF1 Accounting & Checkout Treatment |
| :--- | :--- | :--- | :--- | :--- |
| **`PAT-1`** | **Monthly Use-It-or-Lose-It Service Inclusion** | • **Oasis Glow Club** (`$129/$169/$239`: 1 Signature Facial/mo)<br>• **Brow Maintenance Club** (`$75/$135/$225`: 1 Brow set/mo)<br>• **Circle Muse** (1 HydraFacial + 1 Brow Wax & Tint/mo) | **Expires at the end of each monthly billing cycle** (`no rollover`, `no cash value`). Concierge receives an automated **7-day pre-expiration alert** (`R025`) to book unused members. | Monthly charge posts to **ASC 606 Deferred Membership Revenue** upon billing; recognized as earned `Service Income` either when the monthly facial/brow visit is completed at `$0.00` checkout or upon cycle expiration (breakage). |
| **`PAT-2`** | **Multi-Week Cadence Inclusion (Non-Monthly)** | • **Brow Complete** & **Circle Muse**: Brow Lamination included **every 8 weeks**<br>• **Crown / Glow Reserve / Muse**: Skin & Scalp Analyzer / Aura progress review **every 90 days or 6 months** | Cannot be accelerated or redeemed more frequently than the clinical cadence (`every 56 days` for Lamination; `every 90/180 days` for imaging). | PF1 tracks `last_redeemed_at` per benefit code on the patient's membership ledger and unlocks the `$0.00` benefit button in `checkout-cf.html` only when `CURRENT_DATE >= last_redeemed_at + interval`. |
| **`PAT-3`** | **Banked Dollar Credit Wallet (Capped Rollover)** | • **Glow Flex** (`60-day` rollover cap)<br>• **HydraFacial Club** (`60-day` cap)<br>• **Oasis Aesthetic Wallet**, **Hair Continuity**, **Diagnostic Wallet** (`6-month` rollover cap)<br>• **Oasis Glow Privé** (`$75` quarterly treatment credit + `$50` quarterly skincare credit; expires quarterly) | Credits accrue monthly/quarterly into the patient's wallet (`patient_account_transactions`) with an explicit `expires_at` timestamp (`+60 days`, `+90 days`, or `+6 months`). Delinquent accounts forfeit promotional perks (`R018`). | Remains a **Contract Liability (Deferred Wallet Credit)** on the balance sheet until tendered at Checkout/POS against an eligible service or retail SKU. |
| **`PAT-4`** | **Banked Neurotoxin Unit Wallet + Tiered Overage Rate** | • **Circle Muse — Aesthetics Membership** (`$99/$79/$49/mo`): **10 banked tox units credited each month** + **additional eligible units at `$8.00/unit`** (`R096`) | Unused units bank according to signed membership terms; clinical eligibility required; no discount stacking. | When `OASIS-BOTOX` executes in `encounter-cf.html` (e.g., `40 units`), Checkout CF automatically deducts available banked units (e.g., `10 units @ $0`) and prices the remaining `30 units @ $8.00/unit = $240.00`. |
| **`PAT-5`** | **Annual / Weekly Visit Allowance + Member Co-Pay Rate + Percentage Discount** | • **Medical Memberships** (`Access Essential` `$99`, `Care Plus` `$149`, `Concierge Premier` `$249`)<br>• **Kalidy Kia Circle** (`Circle One` `$89`, `Circle Black` `$189`, `Circle Elite` `$299`) | Annual visit allowances (`1`, `3`, or `5` PCP visits/yr; `4` or `8` urgent telehealth/yr; or `1/wk`, `2/wk` in Circle) reset on the 12-month anniversary (`R116`). Member discount (`10%` or `15%`) applies to eligible non-promotional items (`no-stacking rule`). | PF1's fee-schedule resolver checks active membership tier: decrements annual/weekly visit counter, or applies `$49` urgent telehealth member rate (`Access Essential`), or applies `10%/15%` line-item discount on eligible labs, cash-and-carry meds, and retail skincare. |

---

### 5.2 Complete Membership Catalog to Seed into PF1

#### A. ReCenter Oasis Consumer Memberships (`ReCenter Oasis` — `bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)

| Program Family | Tier Name | Monthly Fee | Initial Term | Core Monthly / Periodic Inclusions | Member Retail & Service Perks |
| :--- | :--- | :---: | :---: | :--- | :--- |
| **Oasis Glow Club** (`Oasis Glow Club One Page`) | **Oasis Glow** | **`$129/mo`** *(Save $70)* | 3 Months | • `1x` Personalized Signature Facial / month (expires monthly) | • Preferred member booking<br>• **10% off** eligible skincare, devices & supplements |
| **Oasis Glow Club** | **Oasis Glow Reserve** | **`$169/mo`** | 3 Months | • `1x` Personalized Signature Facial / month<br>• `1x` Targeted Facial Enhancement / month<br>• `1x` Quarterly Skin Progress Review | • Preferred member booking<br>• **10% off** eligible skincare, devices & supplements |
| **Oasis Glow Club** | **Oasis Glow Privé** | **`$239/mo`** | 3 Months | • `1x` Personalized Signature Facial / month<br>• `1x` Targeted Facial Enhancement / month<br>• **`$75` Quarterly Credit** toward eligible premium skin treatment<br>• **`$50` Quarterly Credit** toward eligible skincare/devices/supplements | • Preferred member booking<br>• **15% off** additional eligible skincare, devices & supplements *(quarterly credits do not roll over past quarter)* |
| **Brow Maintenance Club** (`Brow Maintenance Club`) | **Brow Classic** | **`$75/mo`** | 3 Months | • `1x` Professional Brow Wax / month (expires monthly) | • Preferred recurring appointment (prebook 3 visits)<br>• Member pricing on lip/chin wax & Cynosure brow/lash<br>• **10% off** eligible brow products |
| **Brow Maintenance Club** | **Brow Signature** | **`$135/mo`** | 3 Months | • `1x` Brow Lamination / month<br>• `1x` Brow Tint + `1x` Brow Wax / month<br>• `1x` Chin Wax + `1x` Upper-Lip Wax / month | • **10% off** other eligible brow, lash & Cynosure treatments and products |
| **Brow Maintenance Club** | **Brow Couture** | **`$225/mo`** | 3 Months | • `1x` Brow Wax + `1x` Brow Tint + `1x` Brow Lamination / month<br>• **`1x` KeraFactor Brow Serum** / billing cycle | • **10% off** other eligible treatments and products |
| **The Crown Collection** (`The Crown Collection`) | **Crown Insight** *(Protect + Prepare)* | *Consult / 6-Mo Plan* | 6 Months | • Skin + Scalp Analyzer baseline + scheduled 90-day progress check<br>• Personal & family-history review + preventive scalp-care plan | • Eligible supplement & home-care guidance |
| **The Crown Collection** | **Crown Revival** *(Restore + Retain)* | *Consult / 6-Mo Series* | 6 Months | • Skin + Scalp Analyzer baseline + progress imaging<br>• **Defined Alma TED treatment series** (fixed session count) | • PRP with SkinPen considered when appropriate |
| **The Crown Collection** | **Crown Evolve** *(Reclaim + Renew)* | *Consult / 6–12 Mo Series* | 6–12 Months | • Comprehensive scalp analysis + progress imaging<br>• **Defined PRP with SkinPen series** + recommended **Alma TED** sessions | • Ongoing maintenance strategy |
| **Additional Oasis Programs** (`Oasis Membership Plan`) | **HydraFacial Club**, **Lash Club**, **Skin Renewal Plan**, **Oasis Aesthetic Wallet**, **Oasis Replenish** | *Configured per SKU/Credit* | 3–12 Months | • Monthly HydraFacial or 60-day credit (`HydraFacial Club`)<br>• Monthly dollar credit for lashes (`Lash Club`)<br>• 6-mo rolling VIP wallet (`Oasis Aesthetic Wallet`)<br>• Auto-replenishment for Revision/Supplements/BTS (`Oasis Replenish`) | • Protects provider labor & consumable margins on high-cost injectables, lasers, and 2-hour lash extensions |

---

#### B. ReCenter Medical Memberships (`ReCenter Medical` — `abdfaad9-deb5-463d-a9f9-b9ac6e0e1078`)

| Program Family | Tier Name | Monthly Fee (Household Add-On) | Launch Mix (`140` Target) | Annual Primary Care & Preventive Visits | Telehealth Urgent Care & Messaging SLA |
| :--- | :--- | :---: | :---: | :--- | :--- |
| **Medical Concierge** (`Medical Membership Packages`) | **Access Essential** | **`$99/mo`** (`+$79/adult`) | 35% (`49` members = `$4,851/mo`) | • `1x` Annual Preventive Health-Planning Visit (book within 60 days)<br>• Additional PCP visits at published member rate | • **$49/visit** member rate for urgent telehealth<br>• Routine scheduling: **≤ 2 business days**<br>• Portal messaging SLA: **2 business days** |
| **Medical Concierge** | **Care Plus** *(Recommended Anchor)* | **`$149/mo`** (`+$129/adult`) | 45% (`63` members = `$9,387/mo`) | • `1x` Annual Comprehensive Health-Planning Visit<br>• **`2x` Additional Primary-Care Visits / year** (3 total/yr) | • **Up to `4x` Urgent Telehealth Visits / year included**<br>• Routine scheduling: **Same/next business day**<br>• Portal messaging SLA: **1 business day** |
| **Medical Concierge** | **Concierge Premier** | **`$249/mo`** (`+$219/adult`) | 20% (`28` members = `$6,972/mo`) | • `1x` Annual Comprehensive Health-Planning Visit<br>• **`4x` Additional Primary-Care Visits / year** (5 total/yr)<br>• **Quarterly proactive care-team check-in** | • **Up to `8x` Urgent Telehealth Visits / year included**<br>• Routine scheduling: **Priority same day**<br>• Portal messaging SLA: **Same business day** |
| **Specialty Medical Pathways** (`Oasis Membership Playbooks` R078–R137) | **Functional Medicine** (`Foundations`, `Continuity`, `Family`)<br>**Diagnostics + Prevention** (`Access`, `Wallet`, `PGx Insight`, `Confidential UTI/STI`)<br>**AllerCare Allergy** (`Discovery`, `Maintenance`, `Complete`, `Family`) | *Defined Plan / 3–12 Mo Payments* | Phase 1: `Allergy Complete` & `Functional Foundations` | • Structured longitudinal care (Initial intake + 4 quarterly reviews/yr)<br>• AllerCare testing + monthly sublingual drop refills + quarterly monitoring | • Explicitly separates membership/access fee from outside labs, medications, supplements, and urgent care |

---

#### C. ReCenter Circle × Kalidy Kia Partner Ecosystem (`Kalidy Kia Memberships`)

The workbook details a complete B2B2C corporate/partner membership program (**ReCenter Circle × Kalidy Kia**) with **three primary medical/vitality tiers** (`100-member` illustrative mix = `$17,100/mo` / `$205,200/yr`) plus **two high-margin partner add-on memberships** (`$6,595/mo` / `$79,140/yr`):

| Tier / Add-On | Monthly Price | Primary & Urgent Telehealth Access | Vitality (HRT/Peptide), House Calls & Aesthetics Discounts |
| :--- | :---: | :--- | :--- |
| **Circle One** | **`$89/mo`** (`+$69` adult) | • Annual health-planning visit<br>• Unlimited scheduled PCP visits (fair-use)<br>• **Up to 1 urgent telehealth visit/week** (52/yr)<br>• 2-business-day messaging SLA | • Preferred member rate on Peptide/HRT consults<br>• **10% off** eligible ReCenter labs, Kalidy group packages & cash-and-carry meds |
| **Circle Black** | **`$189/mo`** (`+$99` adult) | • Annual comprehensive health-planning visit<br>• Unlimited scheduled PCP visits<br>• **Up to 2 urgent telehealth visits/week** (104/yr)<br>• Same/next-day scheduling & 1-day messaging SLA | • **Unlimited HRT & Peptide consultations** + **10% off** eligible HRT/peptide services<br>• **Up to 1 house call/week** for eligible injectable administration<br>• Quarterly wellness check-in<br>• **10% off** eligible aesthetics, skincare, labs & cash-and-carry meds |
| **Circle Elite** | **`$299/mo`** (`+$279` adult) | • Annual comprehensive health-planning visit<br>• Unlimited scheduled PCP & urgent telehealth<br>• **Same-day access** & **same-day messaging SLA** | • `2x/year` Peptide/HRT consultations + **Functional-medicine diagnostic evaluation included**<br>• **1 house call/week** for eligible injections **or IV services**<br>• Quarterly proactive care review<br>• **15% off** eligible aesthetics & skincare + **10% off** labs & cash-and-carry meds |
| **Add-On 1: Circle Muse — Aesthetics** | • Circle One: **`$99/mo`**<br>• Circle Black: **`$79/mo`**<br>• Circle Elite: **`$49/mo`** | • Skin Analyzer + Aura Reality baseline & every 6 mos<br>• Priority reserved member booking blocks | • **`1x` HydraFacial / month** + **`1x` Brow Wax & Tint / month**<br>• **`1x` Brow Lamination every 8 weeks**<br>• **`10 banked tox units / month`** + **`$8/unit`** additional units<br>• **15% off** eligible `XERF` and `ULTRA` services |
| **Add-On 2: Metabolic Weight Management** | • Circle One: **`$199/mo`**<br>• Circle Black: **`$169/mo`**<br>• Circle Elite: **`$129/mo`** | • Clinical intake + **`1x` monthly provider follow-up**<br>• Monthly weight, waist, tolerability & nutrition review<br>• Baseline & **90-day body-composition review** | • GLP-1/GIP (`Semaglutide`/`Tirzepatide`) or oral pathway evaluation *(medications billed separately)*<br>• **10% off** eligible ReCenter monitoring labs |

---

## 6. Deep-Dive 4: Clinical, Operational & Legal Guardrails Built Into PF1

The workbook explicitly codifies **8 Clinical + Commercial Guardrails** (`Kalidy Kia Memberships` R069–R077 & `Medical Membership Packages` R047–R053). Here is how each guardrail is enforced automatically inside PF1:

1. **Guardrail 1 — "Membership Is Not Insurance" Disclosure (`portal_consents_cf_oasis_id`)**:
   - At enrollment in Room 8 or via the Patient Portal, PF1 renders the mandatory **Membership Non-Insurance & Financial Responsibility Agreement**, requiring electronic signature before activating any membership tier.
2. **Guardrail 2 — Clinical Eligibility Gates Before Prescribing or Procedure (`screening_rule` & `cdie_rules`)**:
   - No membership or package automatically authorizes `Botox`, `Daxxify`, `Fillers`, `Semaglutide`, `Tirzepatide`, `Hormone Pellets`, `Peptides`, `XERF`, `ULTRA`, or `PRP`. PF1's Kanban and Encounter CF enforce clinical screening (`AES-PREGNANCY-SCREEN`, `AES-ISOTRETINOIN-DEFER`, `AES-ALLERGY-LIDOCAINE-HYALURONATE`, baseline labs for HRT/Iron/Vit D) and provider sign-off before dispensation.
3. **Guardrail 3 — Strict Separation of Direct-Cost Pass-Through Items (`pos_order_entry_cf_oasis` & `checkout-cf.html`)**:
   - In PF1's catalog schema, every item carries an `is_discount_eligible` and `is_direct_cost_passthrough` boolean. Outside reference labs, compounded medications, GLP-1 vials, hormone pellets, specialty supplies, and controlled substances are flagged `is_direct_cost_passthrough = true` so percentage tier discounts (`10%`/`15%`) and promotional stacking never erode direct clinical COGS.
4. **Guardrail 4 — Emergency 911 Redirection Banner on Portal Messaging & Telehealth (`portal_messages_cf_oasis_id`)**:
   - Every portal message compose screen and telehealth booking modal displays the persistent clinical banner: *"Portal messaging and routine telehealth are not for medical emergencies. For chest pain, shortness of breath, or urgent emergencies, call 911 or go to the nearest emergency department."*
5. **Guardrail 5 — No-Stacking & Discount Cap Enforcement in Checkout CF**:
   - PF1's pricing engine enforces `allow_promo_stacking = false` on membership discounts (`10%`/`15%`) and `$8/unit` Circle Muse neurotoxin rates so staff cannot accidentally combine a membership discount with a seasonal promo code (`promotionCode`).
6. **Guardrail 6 — Team-Based NP/PA First-Line Routing with MD Escalation (`provider_team_members` & `workflow`)**:
   - For the 4-provider model (`1 MD + 1 PA + 2 NPs`), PF1's scheduling engine routes routine `Access Essential`, `Care Plus`, and `Circle` visits to the available **NP or PA** first, while complex `Concierge Premier`, hormone pellet complications, or multi-condition escalations route to the **MD**.
7. **Guardrail 7 — Partner Eligibility & Household Member Verification (`Kalidy Kia`)**:
   - When enrolling a patient into `Circle One`, `Circle Black`, or `Circle Elite`, PF1 requires a verified `partner_affiliation_code` (`KALIDY-EMP`, `KALIDY-VIP`, `KALIDY-HH`) and links household add-on adults (`$69/$99/$279`) solely for consolidated billing while maintaining **100% separate HIPAA charts, consents, and visit counters** (`R084`, `R120`).
8. **Guardrail 8 — Capacity Cap & Weekly Scorecard Circuit Breaker (`≤ 85%` Reserved Capacity)**:
   - PF1's Scheduling & Operations Dashboard tracks booked membership slots against total room/provider capacity and flags an alert when membership utilization exceeds `85%` of reserved blocks or when portal message response times dip below the `≥90%` tier SLA target (`2-day`, `1-day`, or `same-day`).

---

## 7. Deep-Dive 5: Financial Model, Weekly Scorecard & GAAP General Ledger Mapping

### 7.1 Mapping Workbook Revenue Lines to `Recenter Medical LLC_Chart of Accounts.xlsx`

Combining `Medical Revenue Model` (Sheet 7), `Oasis Membership Plan` (Sheet 9), and `Recenter Medical LLC_Chart of Accounts.xlsx` allows PF1's **7-Dimensional GAAP General Ledger** (`acct_chart_of_accounts` & `acct_posting_rules`) to automate every journal entry across **MidFirst Bank**, **Prism Bank**, and **Square**:

| Workbook Service / Revenue Stream | Year 1 Modeled Revenue (`Medical Revenue Model`) | Variable Cost % (Modeled COGS) | ReCenter LLC Chart of Accounts Mapping (`acct_chart_of_accounts`) | PF1 Automated Posting Rule (`acct_posting_rules`) |
| :--- | :---: | :---: | :--- | :--- |
| **1. Membership & Medical Access** (`$149` avg × `140` active M12) | `$160,920` | `10%` | • Asset: `Cash:Square` / `Member Receivable`<br>• Liability: `Deferred Membership Revenue (ASC 606)`<br>• Income: `Services:Membership & Med Access` | On monthly autopay draft: **DR** `Cash:Square`, **CR** `Deferred Membership Revenue`. On visit delivery/month-end: **DR** `Deferred Membership Revenue`, **CR** `Services` (Dim: `Practice=Medical`, `Room=Room 8`). |
| **2. Weight Management** (`$349` avg × `80` active M12) | `$209,400` | `45%` | • Income: `Cash Pay:Weight Management`<br>• COGS: `Cost of Goods Sold:Medicines` | Splits care pathway fee (`Services`) from medication dispensation (`Product Sales` / `COGS:Medicines`, Dim: `Room=Room 7`). |
| **3. IV Infusions** (`$199` avg × `900` annual visits) | `$179,100` | `30%` | • Income: `Cash Pay:IV Infusions`<br>• COGS: `Cost of Goods Sold:Medicines` & `Supplies` | Vial/bag lot drawdown in Room 3 automatically posts **DR** `COGS:Medicines`, **CR** `Inventory Asset`. |
| **4. Wellness Injections** (`$45` avg × `2,160` annual visits) | `$97,200` | `25%` | • Income: `Cash Pay:Wellness Injections`<br>• COGS: `Cost of Goods Sold:Medicines` | Per-visit injection checkout in Room 3 posts revenue + exact single-dose IM lot cost. |
| **5. Hormone & Sexual Health** (`$425` avg × `282` visits/procs) | `$119,850` | `30%` | • Income: `Cash Pay:Hormone & Sexual Health`<br>• COGS: `Cost of Goods Sold:Medicines` (Pellets/PRP kits) | Tracks Room 9 pellet & PRP procedure contribution margin. |
| **6. Comprehensive Medical Care** (`$175` avg × `930` visits) | `$162,750` | `35%` | • Income: `Cash Pay` or `Insurance Income`<br>• A/R: `Accounts Receivable:Patients` / `Insurance` | Supports both self-pay (`$175`) and insured claims in Room 10. |
| **7. Diagnostics & Prevention** (`$275` avg × `360` tests) | `$99,000` | `35%` | • Income: `Services:Diagnostics`<br>• Expense: `Lab Fees` (`R070` in LLC CoA) | Matches collected diagnostic fees against reference `Lab Fees` in Room 11. |
| **8. Pelvic Wellness — Emsella** (`$250` × `480` sessions) | `$120,000` | `15%` | • Liability: `Deferred Package Revenue` (6-pack)<br>• Income: `Cash Pay:Emsella` | Recognizes `$250` per completed 30-min chair session (`85%` contribution margin). |
| **9. Regenerative Treatments** (`$650` × `144` procedures) | `$93,600` | `25%` | • Income: `Cash Pay:Regenerative`<br>• COGS: `Cost of Goods Sold:Supplies` (SkinPen/PRP/TED) | Tracks high-ticket series across Rooms 2, 4, and 5. |
| **TOTAL RECENTER MEDICAL MODEL** | **`$1,241,820`** | **`$884,500.50` Contrib.** (`71.2%`) | • Fixed Costs: `$58,000/mo` (`$38k` Clinical Payroll, `$8k` Marketing, `$12k` Occupancy/Admin/Software)<br>• **Break-Even**: **`$81,430.77/mo`** (**Month 5**) | PF1's **Executive Dashboard** & **Accounting Console** track actual daily revenue against the `$81,431/mo` break-even line and `$188,500.50` annual operating income target. |

---

## 8. Phased Implementation & Ingestion Roadmap (Aligned with Founder Priority)

To respect the **Founder Priority Directive (100% focus on ReCenter Oasis Cash-Pay Pilot today)** while preparing the full ReCenter ecosystem:

### Phase 1 — Immediate ReCenter Oasis Ingestion (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)
1. **Complete the 27-Service ReCenter Oasis Catalog (`clinical_service` & `appointment_types`)**:
   - Add the missing Oasis services from `Oasis Services` (`Dermaplaning`, `Signature Facial`, `Targeted Facial Add-Ons`, `Aura`, `ULTRA`, `Alma TED`, `Skin & Scalp Analyzer`, `Brow Tint & Wax`, `Brow Wax`, `Daxxify`, `Lash Extensions`, `Lash Lift`, `Lash Lift & Tint`, `SkinPen Microneedling`, `Vampire Facial – PRP`, `Face Wax`, `Lip / Chin Wax`, and the 4 retail product categories) alongside existing `Botox`, `Dermal Fillers`, `HydraFacial`, `Brow Lamination`, `PRP`, and `XERF`.
2. **Ingest the Oasis Room Assignments (`Relaunch Room Plan` — Rooms 1, 2, 4, 5, 6, 12)**:
   - Configure default room assignments and durations on each Oasis service so scheduling and Kanban cards display the exact room (`Room 1 Advanced Technology`, `Room 2 Skin + Scalp Analysis`, `Room 4 Hair + Scalp Wellness`, `Room 5 Skin Health`, `Room 6 Wellness Boutique`, `Room 12 Aesthetic Studio`).
3. **Activate the Flagship Oasis Memberships in POS & Checkout (`Oasis Glow Club`, `Brow Maintenance Club`, `Crown Collection`, `Circle Muse`)**:
   - Seed the 3 **Oasis Glow Club** tiers (`$129`, `$169`, `$239`), 3 **Brow Maintenance Club** tiers (`$75`, `$135`, `$225`), **The Crown Collection** pathways, and **Circle Muse** (`$99/$79/$49` with `10 banked tox units/mo` + `$8/unit` overage) so front-desk staff can enroll guests and redeem monthly facials, brow services, quarterly credits, and banked neurotoxin units at Checkout.
4. **Link ReCenter LLC Chart of Accounts (`Recenter Medical LLC_Chart of Accounts.xlsx`)**:
   - Map `Cash:MidFirst Bank`, `Cash:Prism Bank`, `Cash:Square`, `Cash Pay`, `Product Sales`, `Services`, `Member Receivable`, `COGS:Medicines`, and `COGS:Supplies` in `acct_chart_of_accounts` soMark's financial reports reconcile 1:1 with QuickBooks/bank statements.

### Phase 2 — ReCenter Medical & Kalidy Kia Partner Activation (`abdfaad9-deb5-463d-a9f9-b9ac6e0e1078` — Upon Founder Sign-Off)
1. **Ingest the 37 ReCenter Medical Services & Rooms 3, 7, 8, 9, 10, 11 + Dedicated Emsella**:
   - Seed the 10 IV Infusions (`Glow Drip`, `Glutathione`, `Hangover`, `Hydration`, `Iron`, `Jesus Shot`, `Migraine`, `Ozone`, `Pre-Party`, `Vitamin C`), 9 Wellness Injections (`Dexamethasone`, `HRT/Skinny`, `Toradol`, `B12`, `Vit D 50K/100K`, `Zofran`), 8 Hormone/Sexual Health procedures (`Pellets`, `Emsella`, `P-Shot`, `O-Shot`, `GAINSWave`), 3 Weight Management pathways (`Semaglutide`, `Tirzepatide`, `Oral`), and 5 active Diagnostics (`AllerCare Testing/Drops`, `PGx`, `Specialized UTI/STI`, keeping `Cardiac Screening` inactive as `Coming soon`).
2. **Enable Medical Concierge (`$99/$149/$249`) & Kalidy Kia (`$89/$189/$299`) Entitlement Counters**:
   - Activate annual/weekly visit counters, `$49` urgent telehealth co-pay rules, NP/PA-to-MD escalation routing, and portal messaging SLA timers (`2-day`, `1-day`, `same-day`).
3. **Turn On Executive Scorecard Telemetry (`Medical Income Plan`)**:
   - Surface **Contribution per Room-Hour**, **Break-Even Progress (`$81,431/mo`)**, **7-Day Unused Membership Benefit Alerts**, and **85% Capacity Guardrails** directly on the ReCenter Executive Dashboard.

---

## 9. Deep-Dive 6: Cyclical Patient Statement Process & Automated Membership Reminders Engine

Yes — every ReCenter Oasis, ReCenter Medical, and Kalidy Kia membership tier is wired directly into PracticeForceOne's **Cyclical Patient Statement Process (`patient_statements`)**, **Billing Cycle Ledger (`membership_billing_cycles`)**, and **Automated Patient Reminder Queue (`membership_reminders`)**.

### 9.1 End-to-End Cyclical Billing & Statement Lifecycle

```mermaid
flowchart LR
    A["1. Enrollment / Monthly Cycle Trigger\n(POST /api/patient-memberships or\nPOST /api/membership-billing)"] --> B["2. Entitlement Rollover & Expiration Engine\n• PAT-1: Expire unused prior-month credit (no rollover)\n• PAT-4 (Circle Muse): Bank +10u neurotoxin\n• PAT-3 (Glow Privé): Refresh quarterly $75/$50 credits"]
    B --> C["3. ASC 606 GAAP Journal & Cycle Ledger\n(membership_billing_cycles)\n• DR 1060 Cash / Square Clearing\n• CR 2310–2340 Deferred Revenue\n• CR 4070/4080 Recognized on Redemption"]
    C --> D["4. Itemized Patient Statement Generated\n(patient_statements: MEM-STM-*)\n• Statement Type: MEMBERSHIP_CYCLICAL\n• Embedded entitlement_summary JSONB\n• Visible in /ui/billing-statements-cf.html"]
    D --> E["5. Automated Multi-Stage Reminder Queue\n(membership_reminders)\n• Day 0: STATEMENT_READY (Portal + Email/SMS)\n• Day 23 (-7d): EXPIRING_BENEFIT_7D ('Use-It-Or-Lose-It')\n• Day 27 (-3d): UPCOMING_AUTOPAY_3D\n• 8-Wk Cadence: LAMINATION_CADENCE_READY"]
```

### 9.2 What Appears on Every Monthly Patient Membership Statement (`patient_statements`)

Each monthly cycle generates an official `patient_statements` row (`statement_type = 'MEMBERSHIP_CYCLICAL'`, `statement_number = 'MEM-STM-<MEMBER>-C0<N>'`) that surfaces both in **Billing Statements CF (`/ui/cf.html?formType=statements_cf`)** and in the **ReCenter Services & Memberships Hub (`/ui/recenter-services.html` — Tab 4)**:
1. **Financial Charge & Autopay Settlement**:
   - `total_charges` / `total_payments` (`$59`–`$399/mo` + any `$69`–`$279` household adult add-on or `$8/unit` Circle Muse tox overage).
   - `billing_cycle_label`: e.g., `Cycle #2 — Glow Signature ($199.00/mo)` or `Cycle #3 — Circle Muse ($119.00/mo)`.
2. **Embedded Entitlement Ledger Snapshot (`entitlement_summary` JSONB)**:
   - `monthlyServiceCreditsRemaining`: Active monthly facial/brow/scalp/wellness service credits (`1` refreshed at cycle start).
   - `expiredPriorCredits`: Explicit audit line showing whether the prior month's credit was redeemed (`0 expired`) or expired under the workbook's **non-rollover policy** (`1 unused prior-cycle credit expired`).
   - `toxUnitsBanked`: Cumulative banked neurotoxin units for **Circle Muse Aesthetics (`+10u/mo`)** plus the member's locked **`$8.00/unit` overage rate**.
   - `treatmentCreditBalance` & `retailCreditBalance`: Active quarterly credits (e.g., `$75` premium treatment credit + `$50` skincare/supplement credit for `Glow Privé`).
   - `glDebitAccount` (`1060` Cash/Square) & `glCreditAccount` (`2310` Oasis Memberships, `2320` Medical Concierge, `2330` Kalidy Circle, `2340` Circle Muse Tox Bank).

### 9.3 Automated Reminder Cadence (`membership_reminders`)

| Reminder Code | Trigger Timing | Target Tiers | Patient Message & Operational Purpose |
| :--- | :--- | :--- | :--- |
| **`STATEMENT_READY`** | **Day 0** (Upon Enrollment / Monthly Renewal) | All 26 Membership Tiers | Delivers the itemized `MEM-STM-*` cyclical statement receipt and active entitlement summary via Patient Portal + Email/SMS. |
| **`EXPIRING_BENEFIT_7D`** | **7 Days Before Cycle End** (Day 23) | `Glow Club`, `Brow Club`, `Crown Collection`, `ReCenter Circle` | **"Use-It-Or-Lose-It" Retention Alert**: Reminds the patient that their included monthly facial/brow/scalp/wellness credit does **not** roll over and invites 1-click room booking (`Room 8`, `Room 10`, `Room 12`). |
| **`UPCOMING_AUTOPAY_3D`** | **3 Days Before Cycle Renewal** (Day 27) | All Monthly Autopay Tiers (`$49`–`$399/mo`) | Pre-billing transparency notice before Square / Card-on-File draft, reducing chargebacks and failed-card surprises. |
| **`LAMINATION_CADENCE_READY`** | **8 Weeks After Last Brow Lamination** | `Brow Luxe ($89/mo)` & `Circle` Brow Perks | Notifies the member when their 8-week clinical brow hair safety lockout (`lamination_next_eligible_date`) has cleared so they can book `Room 12`. |
| **`TOX_BANK_MILESTONE`** | **When Banked Units Reach `20u` / `30u` / `40u`** | `Circle Muse ($119/mo)` | Alerts the patient of their accumulated neurotoxin bank (`10u/mo`) and `$8/unit` member rate for `Room 12 — Aesthetic Studio`. |
| **`PAST_DUE_DUNNING`** | **Day +3 / Day +14 After Failed Card** | Any Past-Due Member | Places entitlement redemption on hold (`PAST_DUE`) and sends a secure portal payment-update link. |

---

## 10. Live PF1 Database Schema, API Endpoints, Custom Forms (`CF`) & UI Surfaces

All database tables, columns, seeded catalogs, Custom Forms (`CF`), and backend API endpoints supporting the 18-sheet ReCenter workbook and LLC Chart of Accounts are implemented in migration [`db/migrations/20261023_recenter_services_rooms_memberships.sql`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/db/migrations/20261023_recenter_services_rooms_memberships.sql):

### 10.1 Database Schema Additions & Seeded Volumes

| Table / View | New Columns / Structure | Seeded Rows (`Oasis` + `Medical`) |
| :--- | :--- | :--- |
| **`practice_resources`** & **`practice_locations`** | Added `room_code`, `public_sign`, `internal_function`, `service_count`, `privacy_level`, `primary_use`, `setup_note`, `entity_scope` | **13 Relaunch Rooms** per practice (`Room 1`–`Room 12` + `Dedicated` Pelvic Wellness Suite) |
| **`clinical_service`** & **`clinical_service_price`** | Added `description`, `subcategory`, `duration_label`, `default_room`, `public_sign`, `internal_function`, `privacy_level`, `entity_scope`, `membership_fit`, `membership_use`, `suggested_cadence`, `clinical_guardrail` | **27 Oasis Services** (`bf0d53ab-...`) + **45 Medical & Shared Services** (`abdfaad9-...`) + effective-dated prices & `appointment_types` |
| **`recenter_membership_plans`** | Full 26-column tier definition (`plan_code`, `program_family`, `tier_name`, `monthly_fee`, `household_addon_fee`, `commitment_months`, `entitlement_pattern`, `tox_units_monthly`, `tox_overage_rate`, `quarterly_treatment_credit`, `quarterly_retail_credit`, `annual_pcp_visits`, `annual_urgent_telehealth`, `scheduling_sla`, `messaging_sla`, `default_room`, `operating_guardrails`, `terms_notice`) | **26 Membership Tiers** across all 9 program families (`Glow Club`, `Brow Club`, `Crown Collection`, `Wallets`, `Medical Concierge`, `Specialty Pathways`, `Kalidy Circle`, `Circle Muse`, `Metabolic Weight Mgmt`) |
| **`patient_memberships`** | Live patient enrollment & entitlement ledger (`monthly_service_credits_remaining`, `lamination_next_eligible_date`, `tox_units_banked`, `tox_overage_rate`, `treatment_credit_balance`, `retail_credit_balance`, `discount_pct`, `annual_pcp_visits_remaining`, `urgent_telehealth_remaining`, `partner_affiliation_code`) | Dynamic per-patient enrollment ledger |
| **`patient_statements`** | Extended with `membership_id`, `statement_type` (`MEMBERSHIP_CYCLICAL`), `billing_cycle_label`, `entitlement_summary` (`JSONB`), `reminder_stage`, `next_reminder_at` | Automatically populated on enrollment and each monthly billing cycle |
| **`membership_billing_cycles`** | Cycle-by-cycle audit ledger linking `patient_memberships` ➔ `patient_statements` with `credits_granted_summary`, `expired_credits_summary`, `gl_debit_account` (`1060`), and `gl_credit_account` (`2310`–`2340`) | Tracks Cycle `#1 .. #N` per member |
| **`membership_reminders`** | Automated reminder queue (`STATEMENT_READY`, `EXPIRING_BENEFIT_7D`, `UPCOMING_AUTOPAY_3D`, `LAMINATION_CADENCE_READY`, `TOX_BANK_MILESTONE`, `PAST_DUE_DUNNING`) | Tracks scheduled & delivered Portal/Email/SMS notifications |
| **`recenter_revenue_model`** & **`acct_chart_of_accounts`** | 9-line 12-Month Revenue Ramp (`$1,241,820` Revenue / `$999,839` Contribution / `$249,839` Net Operating Income) + **103 LLC GAAP / ASC 606 GL Accounts** (including `2310`–`2340` Deferred Membership Revenue & `4070`–`4080` Recognized Membership/Kalidy Revenue) | **9 Revenue Model Lines** + **103 Active GL Accounts** |

### 10.2 Backend API Endpoints & UI Surfaces

- **Backend API Routes**:
  - `GET / POST / PUT / DELETE /api/resources` ([`PracticeResourcesRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/PracticeResourcesRoutes.script)): Serves and updates all 13 Relaunch Rooms with guest-facing signage and privacy tiers.
  - `GET / POST / PUT / DELETE /api/services` ([`ServiceCatalogRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/ServiceCatalogRoutes.script)): Serves and updates all 64 Oasis & Medical services with room mapping, membership fit, cadence, and clinical guardrails.
  - `GET / POST / PUT / DELETE /api/membership-plans`: Full CRUD over `recenter_membership_plans`.
  - `GET / POST / PUT /api/patient-memberships`: Enrolls patients (automatically generating Cycle #1 `patient_statements` + `membership_billing_cycles` + 3 `membership_reminders`), redeems Circle Muse tox units (`REDEEM_TOX`), and records 8-week Brow Lamination lockouts (`RECORD_LAMINATION`).
  - `GET / POST /api/membership-billing`: Runs monthly cyclical billing & statement batches (`RUN_BILLING_CYCLE`) and dispatches patient reminders (`SEND_REMINDER`).
  - `GET /api/recenter-revenue-model`: Returns the 9-line 12-month revenue ramp, monthly schedule JSON, and 103-account ReCenter Medical LLC Chart of Accounts.
- **UI Surfaces & Custom Forms (`CF`)**:
  - **Command Center Hub**: `/ui/recenter-services.html` (6 interactive tabs: *Relaunch Rooms*, *64 Services & Printable Menus*, *26 Membership Packages & Live Enrollment*, *Cyclical Statements & Reminders Engine*, *Kalidy Kia × Circle Muse & Weight Management*, and *12-Month Revenue Model & LLC Chart of Accounts*).
  - **Custom Forms (`CF`)**:
    - `/ui/cf.html?formType=resource_cf` (`Relaunch Room + Signage Plan CF`)
    - `/ui/cf.html?formType=clinical_services_cf` (`Services & Room Catalog CF`)
    - `/ui/cf.html?formType=membership_plans_cf` (`ReCenter Membership Packages CF`)
    - `/ui/cf.html?formType=statements_cf` (`Patient Statements CF`)

### 10.3 Pull Request Governance (`PR-1118`) & Verified Environment Parity (`DEV :8080` ➔ `INT :8090`)

- **Pull Request**: [`PR-1118`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/.prs/PR-1118.md) (*ReCenter Services, 13 Rooms, 26 Memberships & Cyclical Statements Engine*)
  - **Branch**: `pr/PR-1118-recenter-services-13-rooms-26-me`
  - **Static & Architectural Ratchets**: 100% PASS (`check-request-path-ddl.mjs`, `check-audit-practice-id.mjs`, `check-body-practice-writes.mjs`, `check-authorization-parity.mjs`, `check-raw-sql.mjs`, and `jdk-24` compilation).
  - **Environment Promotion & Parity Matrix**:
    - **DEV (`http://127.0.0.1:8080` / `claimsprocessing`)**: `DEPLOYED` & verified (`13` Relaunch Rooms, `37` active Oasis services, `58` active Medical/Shared services, `26` active Membership Plans across all 9 program families, `9` Revenue Model lines totaling `$1,241,820` Annual Revenue / `$999,839` Contribution, `103` active LLC GAAP/ASC 606 GL Accounts, `/ui/recenter-services.html` `HTTP 200`).
    - **INT (`http://127.0.0.1:8090` / `claimsprocessing_int`)**: `PROMOTED` via `scripts/pfo-pr.ps1 promote -Target int` with 100% identical row counts (`13 | 37 | 58 | 26 | 9 | 103`) and `/ui/recenter-services.html` `HTTP 200`.
