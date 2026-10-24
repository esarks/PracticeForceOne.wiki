# PracticeForceOne — Membership Services, Relaunch Rooms & Packages Architecture

> **Canonical Reference**: `PracticeForceOneMembershipServicesAndPackages.md`  
> **Revision Date**: October 23, 2026  
> **Target Entities**:  
> - **ReCenter Oasis (Cash-Pay Aesthetics & Wellness)**: `bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`  
> - **ReCenter Medical (Concierge Primary Care, HRT, Metabolic & Regenerative Medicine)**: `abdfaad9-deb5-463d-a9f9-b9ac6e0e1078`  
> - **Parent Organization (ReCenter Medical LLC)**: `f4ca488c-e60e-46ef-b94f-225f05e12b59`  
> **Pull Requests**: [`PR-1118`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/.prs/PR-1118.md), [`PR-1122`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/.prs/PR-1122.md)

---

## 1. What This System Is: Business Need, Core Use Cases & How Users Accomplish It

### 1.1 Business Purpose & The Problem It Solves
Modern hybrid clinics like **ReCenter Oasis** (cash-pay luxury aesthetics, brow/lash artistry, Japanese head spa, hair restoration, and IV/recovery lounge) and **ReCenter Medical** (concierge primary care, metabolic weight management, hormone optimization, sexual health, and regenerative medicine) cannot operate effectively on traditional insurance-only EHRs or standalone med-spa point-of-sale tools:
- **Traditional EHRs** understand CPT codes and insurance claims, but have no concept of **monthly recurring memberships (`$59`–`$499/mo`)**, **non-rollover monthly service credits**, **neurotoxin unit banking (`10u/mo` + `$8/unit` member overage)**, **8-week clinical brow lamination lockouts**, **corporate partner subsidies (`ReCenter Circle × Kalidy Kia`)**, or **discreet hospitality room signage**.
- **Standalone Spa POS Apps** cannot link membership entitlements to **clinical encounters, lot-tracked injectables/hormone pellets, lab prerequisites, provider prescribing (`GLP-1` / `HRT`), itemized patient statements, or GAAP / ASC 606 Deferred Revenue accounting**.

The **PracticeForceOne Services, Relaunch Rooms, Membership Packages & Cyclical Billing Hub** (`/ui/recenter-services.html` and its companion Custom Forms) solves five core business needs in a single platform:
1. **Recurring Membership Revenue & Automated Cyclical Patient Statements**: Turns episodic visits into predictable monthly recurring revenue (`MRR`) across **26 membership tiers** (`9` program families), automatically generating itemized monthly patient statements (`MEM-STM-*`) and multi-stage retention/autopay reminders.
2. **Real-Time Entitlement & Clinical Cadence Enforcement**: Tracks each member's live balances—monthly expiring credits, quarterly treatment/retail credits (`$75` / `$50`), banked neurotoxin units (`Circle Muse`), annual primary-care/telehealth visit counters, and 8-week safety lockouts (`Brow Luxe`)—without manual spreadsheets.
3. **Discreet Hospitality Signage Paired with Clinical Room Routing**: Maps all **64 services** (`27` Oasis + `37` Medical) to **13 physical rooms** (`Room 1`–`Room 12` + `Dedicated` Pelvic Wellness Suite), displaying luxury guest-facing suite names (`Suite 9 — Private Care Suite`, `Suite 7 — Medical Wellness`) to patients while routing staff by internal clinical function (`Hormone + Sexual Health`, `Primary Care + Weight Loss`).
4. **Margin-Protected Clinical & Commercial Guardrails**: Enforces structural margin protections—such as separating medical supervision (`$249/mo` *Medical Access*) from drug cost (`$399/mo` *All-Inclusive*) in GLP-1 weight management, and preventing high-cost biologics (*Exosomes*, *PRP*, *Alma TED*) from being given away as unlimited base perks.
5. **Automated GAAP / ASC 606 Deferred Revenue Accounting**: Automatically posts monthly membership collections into **Unearned / Deferred Revenue Liability (`2310`–`2340`)** and recognizes earned revenue (`4000`–`4080`) across the **103-account ReCenter Medical LLC Chart of Accounts** when services are delivered or non-rollover credits expire.

---

### 1.2 Core Business Use Cases (`UC-MEM-01` – `UC-MEM-08`)

| Use Case ID | Business Scenario | How PracticeForceOne Executes It |
| :--- | :--- | :--- |
| **`UC-MEM-01`** | **Front-Desk or Post-Consult Membership Enrollment** | Staff selects the patient and desired tier (e.g., *Glow Signature `$199/mo`*, *Circle Muse `$119/mo`*, or *Kalidy Circle Plus `$149/mo`*) in **Tab 3** of the Hub and clicks **`+ Enroll & Issue Cycle #1 Statement`**. PF1 immediately activates the entitlement ledger, posts `DR 1060 / CR 2310..2340`, creates statement `MEM-STM-*-C01`, and schedules the cycle's automated reminders. |
| **`UC-MEM-02`** | **Monthly Cyclical Billing & Statement Generation** | On renewal day (or via **`Run Next Monthly Billing & Statement Cycle`** in **Tab 4**), PF1 drafts the monthly fee, expires any unused prior-month non-rollover credit (`expiredPriorCredits = 1`), refreshes the new month's credit (`1`), increments `Circle Muse` by `+10u` (or quarterly credits on cycles `1, 4, 7, 10`), and issues a new itemized `MEM-STM-*` statement into **Patient Statements CF**. |
| **`UC-MEM-03`** | **"Use-It-Or-Lose-It" Expiring Credit Retention** | Seven days before cycle end (**Day 23**), PF1 queues an **`EXPIRING_BENEFIT_7D`** notification reminding the member that their monthly facial, brow, head-spa, or wellness credit does not roll over and prompting them to book `Room 1`, `Room 5`, or `Room 12`. |
| **`UC-MEM-04`** | **Circle Muse Neurotoxin Unit Banking & `$8/u` Overage Checkout** | A *Circle Muse (`$119/mo`)* member accrues `10u/month` into `tox_units_banked`. When receiving `44u` of Botox/Dysport in `Room 12`, the injector/concierge uses the **Circle Muse Calculator (Tab 5)** or clicks **`Redeem 10u Tox` (Tab 3)**: `30u` banked units are applied at `$0`, and the remaining `14u` overage is billed at the locked **`$8.00/unit` member rate (`$112.00`)** instead of `$10.00/unit` retail (`$440.00`). |
| **`UC-MEM-05`** | **Brow Luxe 8-Week Lamination Clinical Safety Lockout** | When a *Brow Luxe (`$89/mo`)* member receives a Brow Lamination in `Room 12`, staff clicks **`Record 8-Wk Lamination`**. PF1 sets `lamination_next_eligible_date = Today + 56 days`, routing the intermediate month's visit to the *Brow Shaping + Tint + Peptide Mask* maintenance ritual to protect brow hair integrity. |
| **`UC-MEM-06`** | **Discreet Room Scheduling & Printable Guest Menus** | When booking sensitive services (*Female/Male Hormone Pellets*, *P-Shot*, *O-Shot*, *GAINSWave* in `Room 9`, or *Emsella* in `Dedicated`), PF1 displays **`Private Care Suite`** / **`Pelvic Wellness Suite`** (`Highest` privacy) on patient-facing screens while showing clinical prep instructions to staff. Staff can also print clean Oasis or Medical menus via **`Print Menu / Report`**. |
| **`UC-MEM-07`** | **Two-Track GLP-1 Metabolic Weight Management** | Clinicians enroll weight-loss patients into either **Track 1 — Medical Access (`$249/mo`)** (consults, titration, body composition, B12/Lipo-Mino boost; medication billed separately) or **Track 2 — All-Inclusive (`$399/mo`)** (includes starter/maintenance GLP-1 protocol when clinically eligible, with dose-tier surcharges for higher doses). |
| **`UC-MEM-08`** | **Kalidy Kia Corporate Partner & Household Add-On Billing** | Staff enrolls Kalidy Kia employees/customers into *ReCenter Circle × Kalidy Kia* tiers (`$79 / $149 / $239` or `Circle One/Black/Elite $99 / $199 / $299`) with optional adult household add-ons (`$69 / $179 / $279`) and partner affiliation code (`KALIDY-KIA`), tracking partner deferred liability (`2330`) and subsidy income (`4080`). |

---

### 1.3 Step-by-Step User Guide: How Each Role Uses the System

#### A. Front Desk / Guest Concierge
1. **Open the Hub**: In the left sidebar, click **Revenue ➔ Services & Memberships Hub** (or **Admin ➔ Services & Memberships Hub**).
2. **Lookup Rooms & Print Guest Menus**:
   - Click **Tab 1 (`Relaunch Rooms & Signage`)** to verify which suite sign corresponds to a patient's appointment.
   - Click **Tab 2 (`Services & Printable Menus`)**, filter by **ReCenter Oasis** or **ReCenter Medical** (or a specific category like *Advanced Facials* or *IV Therapy*), and click **`Print Menu / Report`** in the top-right to hand a printed menu to a guest.
3. **Enroll a Patient in a Membership**:
   - Click **Tab 3 (`Membership Packages & Enrollment`)**.
   - In the **Live Patient Membership Enrollment** bar at the top, select the **Patient**, select the **Membership Tier** (any of the 26 tiers), enter an optional **Partner Code** (e.g., `KALIDY-KIA`), and click **`+ Enroll & Issue Cycle #1 Statement`**.
   - The patient immediately appears in the **Active Patient Memberships & Entitlement Ledger**, KPI Cards 4–6 update with live MRR and collected revenue, and Cycle `#1` statement `MEM-STM-*` is generated.

#### B. Aesthetician / Nurse / Clinical Provider
1. **Verify Active Member Benefits & Clinical Guardrails**:
   - In **Tab 2 (`Services`)** or **Tab 3 (`Membership Packages`)**, review the service's **Clinical & Commercial Guardrail** (e.g., retinoid pause before waxing, lab requirement before high-dose Vitamin D or HRT pellets, Fitzpatrick check before IPL/LHR).
2. **Redeem Neurotoxin Units or Record 8-Week Brow Lamination**:
   - For **Circle Muse (`$119/mo`)** injectable visits in `Room 12`: Open **Tab 5** to calculate exact banked vs. `$8/unit` overage charges in the **Interactive Circle Muse Checkout Calculator**, and click **`Redeem 10u Tox`** next to the patient in **Tab 3** to deduct banked units.
   - For **Brow Luxe (`$89/mo`)** visits in `Room 12`: Click **`Record 8-Wk Lamination`** next to the patient in **Tab 3** to lock brow lamination for 56 days and schedule the `LAMINATION_CADENCE_READY` alert.

#### C. Billing Specialist / Practice Manager
1. **Run Monthly Cyclical Billing & Statements**:
   - Open **Tab 4 (`Cyclical Statements & Reminders Engine`)**.
   - Click **`Run Next Monthly Billing & Statement Cycle`** (or click **`+ Next Statement Cycle`** on a single member in Tab 3).
   - Review the newly created `MEM-STM-*` row in the **Cyclical Membership Statements & ASC 606 Deferred Revenue Ledger**, verifying the billed amount, refreshed credits, expired non-rollover credits, and GL posting (`DR 1060 / CR 2310..2340`).
2. **Manage Patient Statements & Dispatch Reminders**:
   - Click **`Open Patient Statements CF`** (`/ui/cf.html?formType=statements_cf`) to view or print the patient's formal statement in the main Statements workbench.
   - In the **Automated Patient Reminder Queue** at the bottom of **Tab 4**, review scheduled `STATEMENT_READY`, `EXPIRING_BENEFIT_7D` (*7-Day Use-It-Or-Lose-It*), and `UPCOMING_AUTOPAY_3D` notifications, or click **`Send Reminder Now`** to dispatch immediately via Patient Portal + Email/SMS.

#### D. Practice Owner / CFO / Controller
1. **Monitor Live MRR & Collected Cash**:
   - Review the top KPI ribbon on `/ui/recenter-services.html` for real-time **Active Member Enrollments**, **Active Monthly Recurring Rev (Live MRR)**, and **Billed & Collected Revenue** (`$0.00` until live enrollments occur—never polluted by synthetic data).
2. **Inspect the 103-Account Chart of Accounts & ASC 606 Postings**:
   - Click **Tab 6 (`LLC Chart of Accounts & Workbook Pro-Forma`)** to review all **103 active GL accounts** (`1000`–`9020`, including `2310`–`2340` Deferred Membership Revenue and `4070`–`4080` Recognized Membership/Partner Revenue), or click **Revenue ➔ Enterprise Accounting** (`/ui/accounting-console.html`) in the left sidebar for full Trial Balance and P&L reporting.

---

### 1.4 Where to Access in the PracticeForceOne Left Sidebar

| Sidebar Zone | Menu Item Label | Route / URL | Purpose |
| :--- | :--- | :--- | :--- |
| **Revenue** | **Services & Memberships Hub** | `/ui/recenter-services.html` | 6-tab operational command center (with full left sidebar navigation) for all 13 Relaunch Rooms, 64 Services & Printable Menus, 26 Membership Packages, Live Member Enrollment, Cyclical Statements (`MEM-STM-*`), Automated Reminders, Circle Muse Tox Bank Calculator, and 103-account LLC Chart of Accounts. |
| **Revenue** | **Membership Packages** | `/ui/cf.html?formType=membership_plans_cf` | Custom Form (`CF`) to search, create, or edit the 26 membership tiers, monthly fees, household add-ons, Tox Bank rules, quarterly credits, and SLAs. |
| **Revenue** | **Statements** | `/ui/cf.html?formType=statements_cf&label=Statements%20CF&seed=%2Fui%2Fform-configs%2Fstatements-default.json` | Patient Statements CF where monthly cyclical membership statements (`MEM-STM-*`) and entitlement ledgers are tracked alongside standard visit statements. |
| **Revenue** | **Deferred Revenue & Packages** | `/ui/cf.html?formType=acct_deferred_rev_cf` | ASC 606 Deferred Membership Liability (`2310`–`2340`) & Earned Revenue Recognition (`4070`, `4080`) workbench. |
| **Revenue** | **Enterprise Accounting** | `/ui/accounting-console.html` | Full 103-account ReCenter Medical LLC General Ledger, Trial Balance, and Income Statement / Balance Sheet console. |
| **Admin** | **Services & Memberships Hub** | `/ui/recenter-services.html` | Direct administrative shortcut to the 6-tab Command Center. |
| **Admin** | **Services** | `/ui/cf.html?formType=clinical_services_cf&label=Services%20CF&seed=%2Fui%2Fform-configs%2Fclinical-services-default.json` | Custom Form (`CF`) for all 64 Oasis & Medical services, room assignments (`Room 1`–`Room 12`, `Dedicated`), guest-facing signage, pricing basis, cadence, and clinical guardrails. |
| **Admin** | **Membership Packages** | `/ui/cf.html?formType=membership_plans_cf` | Custom Form (`CF`) for managing membership tier definitions. |
| **Scheduling** | **Resource** | `/ui/cf.html?formType=resource_cf&label=Resource%20CF&seed=%2Fui%2Fform-configs%2Fresource-default.json` | Custom Form (`CF`) for the **13 Relaunch Rooms + Discreet Signage Plan** (`Room 1`–`Room 12` + `Dedicated` Pelvic Wellness Suite). |

### 1.5 Deep-Dive Walkthrough of the Services & Memberships Hub (`/ui/recenter-services.html`)

The **Services & Memberships Hub** (`/ui/recenter-services.html`, accessible from **Revenue ➔ Services & Memberships Hub** or **Admin ➔ Services & Memberships Hub**) renders inside the standard PracticeForceOne application shell with the persistent **left-hand navigation sidebar** (`#sidebar`) and includes:

1. **Top Hero Banner & Quick-Launch CF Bar**:
   - **Rooms CF** (`/ui/cf.html?formType=resource_cf&label=Resource%20CF&seed=%2Fui%2Fform-configs%2Fresource-default.json`): Opens the Custom Form editor for the 13 Relaunch Rooms and guest-facing signage.
   - **Services CF** (`/ui/cf.html?formType=clinical_services_cf&label=Services%20CF&seed=%2Fui%2Fform-configs%2Fclinical-services-default.json`): Opens the Custom Form editor for the 64 clinical and aesthetic services.
   - **Memberships CF** (`/ui/cf.html?formType=membership_plans_cf&label=Membership%20Packages%20CF`): Opens the Custom Form editor for the 26 membership tiers.
   - **Patient Statements CF** (`/ui/cf.html?formType=statements_cf&label=Statements%20CF&seed=%2Fui%2Fform-configs%2Fstatements-default.json`): Opens the Patient Statements CF workbench.
   - **Print Menu / Report**: Formats whichever tab is currently active into a clean, print-ready guest menu or executive report.

2. **Six Live Operational KPI Cards (Zero Synthetic Financial Actuals)**:
   - **Card 1 — `Relaunch Rooms` (`13`)**: `12` Multipurpose rooms (`Room 1`–`Room 12`) + `1` Dedicated Emsella Suite (`Pelvic Wellness Suite`).
   - **Card 2 — `Oasis + Medical Services` (`64`)**: `27` ReCenter Oasis Cash-Pay services + `37` ReCenter Medical clinical/wellness services.
   - **Card 3 — `Membership Packages` (`26`)**: Active tiers across *Glow Club*, *Brow Club*, *Crown Collection*, *Oasis Wallets*, *Medical Concierge*, *Specialty Pathways*, *ReCenter Circle × Kalidy Kia*, *Circle Muse*, and *Metabolic Weight Management*.
   - **Card 4 — `Active Member Enrollments`**: Live count of enrolled patients in `patient_memberships` (`0` until real patients are enrolled) plus live statement and reminder counts.
   - **Card 5 — `Active Monthly Recurring Rev` (`$0.00` Live MRR)**: Dynamically sums the monthly recurring fee of all `ACTIVE` rows in `patient_memberships` (`$0.00` with `0` enrolled members — never displays fake or synthetic revenue).
   - **Card 6 — `Billed & Collected Revenue` (`$0.00` Live Collected)**: Dynamically sums real settled cyclical membership statements in `membership_billing_cycles` (`$0.00` until real billing cycles are executed).

3. **Six Interactive Workspace Tabs**:
   - **Tab 1 — `1. Relaunch Rooms & Signage (13)`**:
     - Interactive card grid of all 13 rooms showing `Room Code`, `Guest-Facing Public Sign`, `Internal Staff Function`, `Privacy Level` badge (`Highest`, `High`, `Standard`), `Assigned Service Count`, `Primary Use`, and `Room Setup Note`.
     - Instant search and privacy-tier filter (`Highest Privacy`, `High Privacy`, `Standard Privacy`).
   - **Tab 2 — `2. Services & Printable Menus (64)`**:
     - Filterable catalog across **ReCenter Oasis (`bf0d53ab-...`)** and **ReCenter Medical (`abdfaad9-...`)**, filterable by Workbook Subcategory (*Advanced Facials*, *Brow & Lash Bar*, *Head Spa*, *Hair Restoration*, *Aesthetic Injectables*, *IV Therapy*, *Hormone & Sexual Health*, *Primary Care & Weight Loss*, *Functional Medicine*, *Diagnostics & Lab*).
     - Displays `Service Name & Description`, `Category`, `Duration`, `Assigned Room & Public Sign`, `Privacy Tier`, `Price / Basis`, `Membership Fit & Cadence`, and `Clinical & Commercial Guardrail`.
   - **Tab 3 — `3. Membership Packages & Enrollment (26)`**:
     - **Live Patient Membership Enrollment Bar**: Select any real patient from the practice roster, choose any of the 26 membership tiers, optionally attach a partner code (e.g., `KALIDY-KIA`), and click **`+ Enroll & Issue Cycle #1 Statement`**.
     - **Active Patient Memberships & Entitlement Ledger**: Real-time table showing each member's `Monthly Fee`, `Next Billing Date`, `Monthly Service Credits Remaining`, `Circle Muse Tox Bank Units`, `Quarterly Treatment/Retail Credits`, `8-Week Brow Lamination Eligibility Date`, and 1-click action buttons (**`Redeem 10u Tox`**, **`Record 8-Wk Lamination`**, **`+ Next Statement Cycle`**).
     - **26-Tier Catalog Cards**: Filterable by Program Family (*Glow Club*, *Brow Club*, *Crown Collection*, *Oasis Wallets*, *Medical Concierge*, *Specialty Pathways*, *ReCenter Circle × Kalidy Kia*, *Circle Muse*, *Metabolic Weight Mgmt*).
   - **Tab 4 — `4. Cyclical Statements & Reminders Engine`**:
     - **`Run Next Monthly Billing & Statement Cycle` Button**: Executes the cyclical billing engine across active memberships (or a single member), expiring unused non-rollover monthly credits, granting new monthly/quarterly credits, accruing `+10u` Circle Muse Tox Bank units, posting ASC 606 Deferred Revenue (`DR 1060 / CR 2310..2340`), and issuing an itemized `MEM-STM-*` statement into `patient_statements`.
     - **Cyclical Membership Statements Ledger**: Displays `Statement #`, `Patient`, `Membership Tier`, `Cycle #`, `Billing Period`, `Billed / Autopay Status`, `Credits Granted / Refreshed`, `Prior Credits Expired (Non-Rollover)`, and `ASC 606 GL Posting`.
     - **Automated Membership Reminders Queue**: Displays scheduled and delivered notifications (`STATEMENT_READY`, `EXPIRING_BENEFIT_7D`, `UPCOMING_AUTOPAY_3D`, `LAMINATION_CADENCE_READY`) with 1-click **`Send Reminder Now`** dispatch.
   - **Tab 5 — `5. Kalidy Kia × Circle Muse & Weight Mgmt`**:
     - Side-by-side operational guide for the **ReCenter Circle × Kalidy Kia Partner Program** (`$79 / $149 / $239` & `$99 / $199 / $299`), the **Interactive Circle Muse Checkout Calculator** (`10u/mo` Tox Bank + `$8.00/unit` member overage calculator), and the **Metabolic Weight Management Two-Track GLP-1 Architecture** (`Track 1 Medical Access $249/mo` vs. `Track 2 All-Inclusive $399/mo`).
   - **Tab 6 — `6. LLC Chart of Accounts & Workbook Pro-Forma`**:
     - Complete **103-account ReCenter Medical LLC Chart of Accounts** (`acct_chart_of_accounts`) including the 6 ASC 606 Deferred Membership Revenue (`2310`–`2340`) and Recognized Membership/Partner Revenue (`4070`, `4080`) accounts, alongside the workbook's 9-line 12-month pro-forma reference table.

---

## 2. Relaunch Room + Discreet Signage Plan (`13` Rooms — `practice_resources`)

### 2.1 Core Architectural Rule: Dual-Label Privacy Architecture
- **Guest-Facing Signage (`public_sign`)**: Patient Portal self-scheduling, lobby displays, check-in tablets, and printed itineraries **only** display the luxury guest-facing sign (e.g., *Suite 9 — Private Care Suite* or *Suite 7 — Medical Wellness*), never exposing sensitive clinical conditions in hallways or shared lounges.
- **Internal Clinical Function (`internal_function`)**: Providers, nurses, and schedulers see both the Room Code and the internal clinical function on the Kanban Board, Provider Calendar, and Encounter Drawer.

### 2.2 Complete 13-Room Directory

| Room Code | Guest-Facing Public Sign (`public_sign`) | Internal Staff Function (`internal_function`) | Assigned Services | Privacy Tier | Entity Scope | Primary Clinical / Aesthetic Use & Setup Notes |
| :---: | :--- | :--- | :---: | :---: | :---: | :--- |
| **`Room 1`** | **Head Spa Suite** | Head Spa + Express Scalp | `4` | `Standard` | `Oasis` | Japanese Head Spa, Scalp Detox, Hair Repair Ritual, LED Scalp Therapy. Dedicated shampoo/water basin & wet relaxation suite. |
| **`Room 2`** | **Hair Restoration** | Hair Restoration + Scalp Analyzer | `4` | `High` | `Oasis / Medical` | Skin + Scalp Analyzer, Alma TED Hair Restoration, PRP Hair Restoration, Exosome Scalp Therapy. Consult screen + analyzer camera + TED device. |
| **`Room 3`** | **Infusion Lounge** | IV Therapy + Injections | `12` | `Standard` | `Oasis / Medical` | NAD+, Myers Cocktail, Immunity, Hydration, Recovery, Beauty Drip + B12, Lipo-Mino, Glutathione, Vitamin D (High/50K), Zofran. Multi-recliner lounge. |
| **`Room 4`** | **Recovery Studio** | Mind + Body Recovery | `3` | `Standard` | `Oasis / Medical` | ExoMind Brain Wellness, Red Light Therapy, Lymphatic Compression Therapy. Calm acoustic lighting + lounger + compression boots. |
| **`Room 5`** | **Skin Health** | Facials + Microneedling | `8` | `Standard` | `Oasis / Medical` | HydraFacial, Dermaplane, VI Peel, BioRePeel, SkinPen Microneedling, SkinPen + PRP, Exosome Facial Boost, Skin Wave Facial. Core facial treatment bed + prep counter. |
| **`Room 6`** | **Laser Suite** | Laser + Skin Tightening | `6` | `High` | `Oasis / Medical` | Laser Hair Removal, IPL Photofacial, ClearLift, Erbium Resurfacing, RF Skin Tightening, Scar Revision. Laser safety eyewear, cooling & smoke evacuation. |
| **`Room 7`** | **Medical Wellness** | Primary Care + Weight Loss | `6` | `High` | `Medical` | Primary Care Visit, Executive Physical, Acute/Sick Visit, GLP-1 Weight Loss Consult, Monthly Weight Loss Follow-Up, Body Composition + Metabolic Check. Exam table + body composition scale. |
| **`Room 8`** | **Wellness Consult** | Functional Med + Telehealth | `8` | `High` | `Medical` | Functional Medicine Consult, Cardiometabolic Risk, Thyroid + Adrenal, Gut Health, Longevity Lab Review, Peptide Consult, Telehealth Follow-Up, Chronic Care Mgmt. Desk/camera setup for virtual & consult care. |
| **`Room 9`** | **Private Care Suite** | Hormone + Sexual Health | `7` | `Highest` | `Medical` | Female Hormone Pellets, Male Hormone Pellets, HRT Consultation, Sexual Health Consultation, P-Shot, O-Shot, GAINSWave. Acoustic privacy + sterile procedure tray setup. |
| **`Room 10`** | **Diagnostic Lab** | Phlebotomy + Diagnostics | `4` | `Standard` | `Medical` | Blood Draw + Wellness Panels, Hormone Lab Panel, Micronutrient Testing, Genetic + Longevity Testing. Draw chair, centrifuge, specimen refrigerator & barcode printer. |
| **`Room 11`** | **Body Studio** | Body Contouring + Toning | `1` | `High` | `Oasis` | Body Contouring + Muscle Toning (coming soon). 360° photography & body contouring device bay. |
| **`Room 12`** | **Aesthetic Studio** | Injectables + Brow/Lash | `8` | `High` | `Oasis` | Brow Wax, Brow Tint, Brow Lamination, Lash Lift + Tint, Neurotoxin (`$10/u` or `$8/u` Circle Muse), Dermal Fillers, Lip Flip + Facial Balancing, Kybella. Precision lighting + aesthetic injector chair. |
| **`Dedicated`** | **Pelvic Wellness Suite** | Emsella Chair Room | `1` | `Highest` | `Medical` | Emsella non-invasive pelvic floor electromagnetic therapy (`30 min` fully clothed). Single-purpose private room. |

---

## 3. Complete 64-Service Catalog (`clinical_service`)

### 3.1 ReCenter Oasis Services (`27` Aesthetic, Brow, Scalp & Recovery Services)

| Service Code | Service Name | Workbook Subcategory | Duration | Default Room | Guest-Facing Sign | Privacy | Membership Fit & Use | Suggested Cadence | Clinical & Commercial Guardrail |
| :--- | :--- | :--- | :---: | :---: | :--- | :---: | :--- | :--- | :--- |
| `OASIS-HEAD-SPA` | **Japanese Head Spa** | Head Spa & Scalp Rituals | `60 min` | `Room 1` | Head Spa Suite | `Standard` | **Strong** — Core monthly ritual (`Crown Balance`) | Monthly | Keep hair restoration procedures separate |
| `OASIS-SCALP-DETOX` | **Scalp Detox + Exfoliation** | Head Spa & Scalp Rituals | `45 min` | `Room 1` | Head Spa Suite | `Standard` | **Strong** — Monthly choice or upgrade | Monthly | Avoid medical hair growth claims |
| `OASIS-HAIR-MASK` | **Deep Conditioning Hair Repair Ritual** | Head Spa & Scalp Rituals | `45 min` | `Room 1` | Head Spa Suite | `Standard` | **Strong** — Monthly choice or add-on | Monthly | Pair with head spa or blowout |
| `OASIS-LED-SCALP` | **LED Scalp Therapy Add-On** | Head Spa & Scalp Rituals | `20 min` | `Room 1` | Head Spa Suite | `Standard` | **Strong** — Perk or add-on credit | Every 2–4 wks | Best bundled with scalp services |
| `OASIS-SCALP-ANALYZER` | **Skin + Scalp Analyzer Assessment** | Hair Restoration & Scalp | `30 min` | `Room 2` | Hair Restoration | `High` | **Strong** — Baseline + 90-day recheck | Quarterly | Use to convert into facial or hair plans |
| `OASIS-ALMA-TED` | **Alma TED Hair Restoration** | Hair Restoration & Scalp | `45 min` | `Room 2` | Hair Restoration | `High` | **Series** — 3- or 5-session package (`Crown Revival`) | Every 4 weeks | Do not include unlimited TED in base memberships |
| `OASIS-HYDRAFACIAL` | **HydraFacial** | Advanced Facials & Skin | `30–60 min` | `Room 5` | Skin Health | `Standard` | **Strong** — Core monthly inclusion (`Glow Signature`) | Every 4–6 wks | Define treatment level and booster limits |
| `OASIS-DERMAPLANE` | **Dermaplane Facial** | Advanced Facials & Skin | `45 min` | `Room 5` | Skin Health | `Standard` | **Strong** — Core monthly facial (`Glow Essential`) | Every 4 weeks | Screen for active acne or irritation |
| `OASIS-VI-PEEL` | **VI Peel** | Advanced Facials & Skin | `30–45 min` | `Room 5` | Skin Health | `Standard` | **Strong** — Seasonal/quarterly upgrade (`Glow Privé`) | Every 6–12 wks | Contraindication screening + post-peel kit |
| `OASIS-BIOREPEEL` | **BioRePeel** | Advanced Facials & Skin | `30–45 min` | `Room 5` | Skin Health | `Standard` | **Strong** — Monthly/bi-monthly upgrade (`Glow Signature`) | Every 4–6 wks | Define single-area vs. multi-area pricing |
| `OASIS-SKINPEN` | **SkinPen Microneedling** | Advanced Facials & Skin | `60 min` | `Room 5` | Skin Health | `Standard` | **Series** — 3-pack or `Glow Privé` rotation | Every 4–6 wks | Requires topical numbing time and aftercare |
| `OASIS-SKINPEN-PRP` | **SkinPen with PRP** | Advanced Facials & Skin | `60–75 min` | `Room 5` | Skin Health | `Standard` | **Series** — Premium upgrade (`Glow Privé`) | Every 4–6 wks | Requires phlebotomy draw & centrifuge prep |
| `OASIS-EXOSOME-BOOST` | **Exosome Facial Boost** | Advanced Facials & Skin | `Add-on` | `Room 5` | Skin Health | `Standard` | **Credit** — High-margin add-on with member discount | Per procedure | Do not bundle free due to biologic cost |
| `OASIS-SKIN-WAVE` | **Skin Wave Facial** | Advanced Facials & Skin | `45 min` | `Room 5` | Skin Health | `Standard` | **Strong** — Core monthly facial (`Glow Essential`) | Every 4 weeks | Standard skin health screening |
| `OASIS-BROW-WAX` | **Brow Shaping + Wax** | Brow & Lash Bar | `20 min` | `Room 12` | Aesthetic Studio | `High` | **Strong** — Core monthly service (`Brow Ritual`) | Every 3–4 wks | Retinoid/exfoliant pause check (5–7 days) |
| `OASIS-BROW-TINT` | **Brow Tint / Stain** | Brow & Lash Bar | `20 min` | `Room 12` | Aesthetic Studio | `High` | **Strong** — Bundle with Brow Wax (`Brow Ritual`) | Every 3–4 wks | Patch test for dye sensitivity when needed |
| `OASIS-BROW-LAM` | **Brow Lamination** | Brow & Lash Bar | `45 min` | `Room 12` | Aesthetic Studio | `High` | **Strong** — Every-8-week service (`Brow Luxe`) | **Every 6–8 wks** | **Do not perform monthly; protect brow hair integrity** |
| `OASIS-LASH-LIFT` | **Lash Lift + Tint** | Brow & Lash Bar | `45–60 min` | `Room 12` | Aesthetic Studio | `High` | **Strong** — Bi-monthly option or member upgrade | Every 6–8 wks | Avoid contact lenses/water for 24h post-service |
| `OASIS-NEUROTOXIN` | **Neurotoxin (Botox / Dysport)** | Aesthetic Injectables | `30 min` | `Room 12` | Aesthetic Studio | `High` | **Banked** — `Circle Muse` (`10u/mo` + `$8/u`) | Every 90–120d | Medical exam & lot/unit charting required |
| `OASIS-FILLER` | **Dermal Fillers** | Aesthetic Injectables | `45–60 min` | `Room 12` | Aesthetic Studio | `High` | **Credit** — Wallet credit or `10%–15%` member discount | 6–12 months | Provider assessment & syringe lot charting |
| `OASIS-LIP-FLIP` | **Lip Flip + Facial Balancing** | Aesthetic Injectables | `30–45 min` | `Room 12` | Aesthetic Studio | `High` | **Credit** — Member pricing or `Circle Muse` units | Every 8–12 wks | Set clear unit/syringe limits in menu |
| `OASIS-KYBELLA` | **Kybella** | Aesthetic Injectables | `45 min` | `Room 12` | Aesthetic Studio | `High` | **Series** — 2–4 treatment package | Every 6–8 wks | Set realistic swelling & multi-session expectations |
| `OASIS-LHR` | **Laser Hair Removal** | Laser & Energy Devices | `15–60 min` | `Room 6` | Laser Suite | `High` | **Series** — 6-session package by body area | Every 4–6 wks | Fitzpatrick typing & sun exposure check |
| `OASIS-IPL` | **IPL Photofacial** | Laser & Energy Devices | `30–45 min` | `Room 6` | Laser Suite | `High` | **Series** — 3-session series or `Glow Privé` | Every 4 weeks | Avoid tanned skin and photosensitizing meds |
| `OASIS-CLEARLIFT` | **ClearLift Laser Rejuvenation** | Laser & Energy Devices | `30–45 min` | `Room 6` | Laser Suite | `High` | **Strong** — Monthly/quarterly skin tightening | Every 4 weeks | Non-ablative laser safety eyewear required |
| `OASIS-RED-LIGHT` | **Red Light Therapy** | Recovery Lounge | `20 min` | `Room 4` | Recovery Studio | `Standard` | **Strong** — High-perceived-value low-COGS perk | Weekly/Monthly | Screen for photosensitivity |
| `OASIS-BODY-CONTOUR` | **Body Contouring + Muscle Toning** | Body Studio | `30–45 min` | `Room 11` | Body Studio | `High` | **Coming Soon** — Launch as series once device live | Series | Hold public promotion until Room 11 device live |

### 3.2 ReCenter Medical Services (`37` Clinical, IV, Hormone, Weight & Regenerative Services)

| Service Code | Service Name | Workbook Subcategory | Duration | Default Room | Guest-Facing Sign | Privacy | Membership Fit & Use | Suggested Cadence | Clinical & Commercial Guardrail |
| :--- | :--- | :--- | :---: | :---: | :--- | :---: | :--- | :--- | :--- |
| `MED-PRP-HAIR` | **PRP Hair Restoration** | Hair Restoration & Scalp | `60 min` | `Room 2` | Hair Restoration | `High` | **Series** — 3–4 session medical hair plan (`Crown Regenerative`) | Every 4–6 wks | Requires blood draw, consent & platelet check |
| `MED-EXO-SCALP` | **Exosome Scalp Therapy** | Hair Restoration & Scalp | `45 min` | `Room 2` | Hair Restoration | `High` | **Series** — Premium regenerative hair upgrade | Per protocol | High product cost; never include in base tier |
| `MED-IV-NAD` | **NAD+ IV Infusion** | IV Therapy & Infusions | `90–180m` | `Room 3` | Infusion Lounge | `Standard` | **Series** — 4-infusion loading series (`Brain + Body`) | Per protocol | Reserves chair 2–3 hrs; screen CV/renal history |
| `MED-IV-MYERS` | **Myers Cocktail IV** | IV Therapy & Infusions | `45 min` | `Room 3` | Infusion Lounge | `Standard` | **Strong** — Monthly IV membership credit | Monthly | Baseline vitals & fluid/electrolyte screening |
| `MED-IV-IMMUNITY` | **Immunity Boost IV** | IV Therapy & Infusions | `45 min` | `Room 3` | Infusion Lounge | `Standard` | **Strong** — Monthly IV credit or seasonal add-on | Monthly / PRN | Baseline vitals & allergy check |
| `MED-IV-HYDRATION` | **Hydration + Electrolyte IV** | IV Therapy & Infusions | `30–45 min` | `Room 3` | Infusion Lounge | `Standard` | **Strong** — Entry IV option or athletic recovery | Monthly / PRN | Screen for CHF/renal fluid restrictions |
| `MED-IV-RECOVERY` | **Athletic Recovery + Amino IV** | IV Therapy & Infusions | `45 min` | `Room 3` | Infusion Lounge | `Standard` | **Strong** — Monthly IV option (`Brain + Body`) | Monthly | Baseline vitals & amino acid check |
| `MED-IV-BEAUTY` | **Glow / Beauty Drip** | IV Therapy & Infusions | `45 min` | `Room 3` | Infusion Lounge | `Standard` | **Strong** — Cross-over Oasis + Medical IV perk | Monthly | Pair with facial or glutathione push |
| `MED-INJ-B12` | **B12 Energy Injection** | Wellness Injections | `10 min` | `Room 3` | Infusion Lounge | `Standard` | **Strong** — Easy monthly perk across memberships | Weekly/Monthly | Quick IM nurse visit; low COGS |
| `MED-INJ-LIPOMINO` | **Lipo-Mino / MIC Fat Burner Shot** | Wellness Injections | `10 min` | `Room 3` | Infusion Lounge | `Standard` | **Strong** — Include in weight loss & wellness plans | Weekly | Screen for sulfa/methionine sensitivities |
| `MED-INJ-GLUT` | **Glutathione Antioxidant Push / Shot** | Wellness Injections | `10–15 min` | `Room 3` | Infusion Lounge | `Standard` | **Strong** — Monthly wellness booster or IV add-on | Weekly/Monthly | Screen for sulfite sensitivity/asthma |
| `MED-INJ-VITD-HIGH` | **Vitamin D High-Dose Injection** | Wellness Injections | `15 min` | `Room 3` | Infusion Lounge | `Standard` | **Pathway** — High-dose repletion | Per lab protocol | **Require recent 25-OH Vitamin D lab level** |
| `MED-INJ-VITD-50K` | **Vitamin D 50K** | Wellness Injections | `15 min` | `Room 3` | Infusion Lounge | `Standard` | **Pathway** — Maintenance Vitamin D injection | Monthly/Qtrly | Verify lab baseline before repeat dosing |
| `MED-INJ-ZOFRAN` | **Zofran** | Wellness Injections | `15 min` | `Room 3` | Infusion Lounge | `Standard` | **Pathway** — Acute nausea or GLP-1 support | PRN | Provider order & QT/serotonin check |
| `MED-EXOMIND` | **ExoMind Brain Wellness Session** | Mind + Body Recovery | `30 min` | `Room 4` | Recovery Studio | `Standard` | **Series** — 6-session cognitive & stress series | Weekly / Series | Screen for implanted electronic/metal devices |
| `MED-LYMPHATIC` | **Lymphatic Compression Therapy** | Mind + Body Recovery | `30 min` | `Room 4` | Recovery Studio | `Standard` | **Strong** — Recovery lounge perk (`Brain + Body`) | Weekly/Monthly | Screen for acute DVT or decompensated CHF |
| `MED-ERBIUM` | **Erbium Skin Resurfacing** | Laser & Energy Devices | `45–60 min` | `Room 6` | Laser Suite | `High` | **Series** — High-value corrective package | Seasonal | Requires downtime counseling & antiviral prophy |
| `MED-RF-TIGHT` | **RF Skin Tightening** | Laser & Energy Devices | `45 min` | `Room 6` | Laser Suite | `High` | **Series** — 3–6 session tightening package | Every 3–4 wks | Screen for pacemakers/metal implants |
| `MED-SCAR-REV` | **Acne Scar + Texture Revision** | Laser & Energy Devices | `45–60 min` | `Room 6` | Laser Suite | `High` | **Series** — Multi-session corrective plan | Every 4–6 wks | Combine laser/SkinPen per provider plan |
| `MED-PCP-VISIT` | **Primary Care + Preventive Visit** | Primary Care & Weight | `30–45 min` | `Room 7` | Medical Wellness | `High` | **Included** — Core Concierge & Kalidy Circle benefit | 2–6x / year | Distinguish self-pay membership vs. insurance |
| `MED-EXEC-PHYS` | **Executive Wellness Physical** | Primary Care & Weight | `60–90 min` | `Room 7` | Medical Wellness | `High` | **Included** — Annual flagship assessment | Annual | Coordinate Room 10 labs prior to visit |
| `MED-ACUTE-VISIT` | **Same-Week Acute / Sick Visit** | Primary Care & Weight | `20–30 min` | `Room 7` | Medical Wellness | `High` | **Included** — Priority access for Concierge/Circle | As needed | Scope acute office visit vs. ER triage |
| `MED-GLP1-INIT` | **Medical Weight Loss Initial Consult (GLP-1)** | Primary Care & Weight | `45 min` | `Room 7` | Medical Wellness | `High` | **Subscription** — Entry to `$249` / `$399` GLP-1 plans | Initial | Baseline CMP/A1c/thyroid/lipase labs required |
| `MED-GLP1-FOLLOW` | **Monthly Weight Loss Follow-Up + Titration** | Primary Care & Weight | `20–30 min` | `Room 7` | Medical Wellness | `High` | **Subscription** — Core monthly visit in GLP-1 plans | Monthly | Track weight, lean mass, side effects & dose |
| `MED-BODY-COMP` | **Body Composition + Metabolic Check** | Primary Care & Weight | `20 min` | `Room 7` | Medical Wellness | `High` | **Strong** — Baseline & 30/90-day check | Monthly/Qtrly | Standardize scale hydration conditions |
| `MED-FUNC-CONSULT` | **Functional Medicine Root-Cause Consult** | Functional Med & Telehealth | `60 min` | `Room 8` | Wellness Consult | `High` | **Included** — Included in `Circle Elite` / `Executive` | Initial + F/U | Specialty outside labs billed separately |
| `MED-CARDIO-RISK` | **Cardiometabolic Risk Optimization** | Functional Med & Telehealth | `45 min` | `Room 8` | Wellness Consult | `High` | **Pathway** — Longevity & executive care | Quarterly | Pair with ApoB/Lp(a)/insulin lab panel |
| `MED-THYROID-ADR` | **Thyroid + Adrenal Optimization** | Functional Med & Telehealth | `45 min` | `Room 8` | Wellness Consult | `High` | **Pathway** — Hormone & functional medicine | Quarterly | Require full thyroid panel before prescribing |
| `MED-GUT-HEALTH` | **Gut Health + Inflammation Program** | Functional Med & Telehealth | `45 min` | `Room 8` | Wellness Consult | `High` | **Pathway** — Functional medicine pathway | Per protocol | Stool/food-sensitivity kits billed separately |
| `MED-LONGEVITY-LAB` | **Longevity + Biomarker Review** | Functional Med & Telehealth | `45 min` | `Room 8` | Wellness Consult | `High` | **Included** — Semi-annual/annual review in top tiers | Semi-annual | Link to Room 10 diagnostic draw |
| `MED-PEPTIDE` | **Peptide + Cellular Optimization Consult** | Functional Med & Telehealth | `30–45 min` | `Room 8` | Wellness Consult | `High` | **Pathway** — Add-on medical pathway | Per protocol | Compounded medications billed separately |
| `MED-TELEHEALTH` | **Telehealth Follow-Up Visit** | Functional Med & Telehealth | `15–30 min` | `Room 8` | Wellness Consult | `High` | **Included** — Included urgent/follow-up virtual access | Per tier | Verify patient is physically in Oklahoma |
| `MED-CCM` | **Chronic Care Management Check-In** | Functional Med & Telehealth | `20 min` | `Room 8` | Wellness Consult | `High` | **Included** — Ongoing care team touchpoint | Monthly/Qtrly | Document time & care plan goals |
| `MED-HRT-PELLET-F` | **Female Hormone Pellets** | Hormone & Sexual Health | `45 min` | `Room 9` | Private Care Suite | `Highest` | **Pathway** — `Hormone & Vitality ($249/mo)` | Every 3–4 mos | Hormone labs, consent & pellet lot tracking |
| `MED-HRT-PELLET-M` | **Male Hormone Pellets** | Hormone & Sexual Health | `45 min` | `Room 9` | Private Care Suite | `Highest` | **Pathway** — `Hormone & Vitality ($249/mo)` | Every 5–6 mos | PSA, hematocrit, T labs & DEA pellet log |
| `MED-HRT-CONSULT` | **HRT Consultation** | Hormone & Sexual Health | `45 min` | `Room 9` | Private Care Suite | `Highest` | **Included** — `Hormone Pathway` / `Circle Black` | Initial + F/U | Labs and pellet/Rx products billed per tier |
| `MED-SEX-CONSULT` | **Sexual Health Consultation** | Hormone & Sexual Health | `45 min` | `Room 9` | Private Care Suite | `Highest` | **Pathway** — Private gateway to Emsella/PRP/Wave | Consult | Highest privacy protocol (`Suite 9`) |
| `MED-EMSELLA` | **Emsella** | Hormone & Sexual Health | `30 min` | `Dedicated` | Pelvic Wellness Suite | `Highest` | **Series** — 6-session pelvic floor series (`$179/mo`) | 2x/wk × 3 wks | Screen for metal implants/pacemakers |
| `MED-PSHOT` | **P-Shot** | Hormone & Sexual Health | `60 min` | `Room 9` | Private Care Suite | `Highest` | **Series** — High-value regenerative procedure | Per protocol | Blood draw, centrifuge & private consent |
| `MED-OSHOT` | **O-Shot** | Hormone & Sexual Health | `60 min` | `Room 9` | Private Care Suite | `Highest` | **Series** — High-value regenerative procedure | Per protocol | Blood draw, centrifuge & private consent |
| `MED-GAINSWAVE` | **GAINSWave Acoustic Wave Therapy** | Hormone & Sexual Health | `30 min` | `Room 9` | Private Care Suite | `Highest` | **Series** — 6- or 12-session series (`$179/mo`) | Series | Define exact session count in package |
| `MED-LAB-WELLNESS` | **Comprehensive Wellness Blood Panel** | Diagnostics & Lab | `15–20 min` | `Room 10` | Diagnostic Lab | `Standard` | **Included** — Annual/semi-annual baseline panel | Annual / Semi | Fasting instructions & lab requisition |
| `MED-LAB-HORMONE` | **Hormone + Thyroid Lab Panel** | Diagnostics & Lab | `15 min` | `Room 10` | Diagnostic Lab | `Standard` | **Pathway** — Included in `Hormone & Vitality` | Every 3–6 mos | Coordinate timing with pellet/HRT cycle |
| `MED-LAB-MICRO` | **Micronutrient + Inflammation Testing** | Diagnostics & Lab | `15 min` | `Room 10` | Diagnostic Lab | `Standard` | **Credit** — Member lab discount (`10%–15%`) | Per protocol | Specialty send-out lab handling |
| `MED-LAB-GENETIC` | **Genetic + Longevity Testing** | Diagnostics & Lab | `15 min` | `Room 10` | Diagnostic Lab | `Standard` | **Credit** — Member discount + Room 8 review | One-time / Yr | Pair with `MED-LONGEVITY-LAB` consult |

---

## 4. Complete 26-Tier Membership & Package Catalog (`recenter_membership_plans`)

All 26 membership tiers from Sheets 8–18 of the master workbook are stored in `recenter_membership_plans` across **9 Program Families**:

### 4.1 Family 1 — The Oasis Glow Club (Facial & Skin Memberships — Sheet 8)
- **`OASIS-GLOW-ESSENTIAL` — Glow Essential (`$129/month`, 3-mo term, `Room 5`)**:
  - `1` monthly core facial treatment (*Skin Wave Facial*, *Dermaplane Facial*, or *Express Custom Glow Facial*) + `1` monthly enhancement (*LED light therapy*, *lip/eye perk*, or *brow wax*) + annual *Skin + Scalp Analyzer* check + `10%` off skincare, chemical peels, microneedling, and laser packages.
- **`OASIS-GLOW-SIGNATURE` — Glow Signature (`$199/month`, 3-mo term, `Room 5`)**:
  - `1` monthly advanced skin service (*Signature HydraFacial*, *BioRePeel*, or *Dermaplane + Peel Glow Facial*) + `1` monthly recovery/beauty perk (*Red Light Therapy*, *B12 injection*, or *Brow Shape + Tint*) + semi-annual *Skin + Scalp Analyzer* review + `10%` off injectables, laser services, retail skincare & IV add-ons.
- **`OASIS-GLOW-PRIVE` — Glow Privé (`$279/month`, 6-mo term, `Room 5` & `Room 6`)**:
  - `1` monthly corrective service (*Deluxe HydraFacial*, *VI Peel*, *BioRePeel*, *ClearLift*, or *IPL Photofacial*) OR **`$75` quarterly credit** toward *SkinPen Microneedling* / *SkinPen with PRP* / *Erbium* + **`$50` quarterly skincare/supplement credit** + `1` monthly *Red Light* or *Lymphatic Compression* session + **`15%` off** aesthetic injectables, laser packages, and regenerative upgrades.

### 4.2 Family 2 — The Oasis Brow Club (Brow & Lash Rituals — Sheet 9)
- **`OASIS-BROW-RITUAL` — Brow Ritual (`$59/month`, 3-mo term, `Room 12`)**:
  - `1` *Brow Shaping + Wax* every month + `1` *Brow Tint / Stain* every month + complimentary brow conditioning finish + `10%` off lash services, facials, and brow retail products.
- **`OASIS-BROW-LUXE` — Brow Luxe (`$89/month`, 3-mo term, `Room 12`)**:
  - **Every-8-Week Cadence Engine (`PAT-2_MULTI_WEEK_CADENCE`)**:
    - **Odd Cycle**: *Brow Lamination + Brow Shaping + Tint* (`lamination_next_eligible_date = service_date + 56 days`).
    - **Alternate Cycle (Maintenance Month)**: *Brow Shaping + Tint + Peptide Conditioning Mask* OR *Under-Eye Refresh Perk* + `$20` off *Lash Lift + Tint* + `10%` off Oasis facials and retail.

### 4.3 Family 3 — The Crown Collection (Head Spa & Hair Restoration — Sheet 10)
- **`OASIS-CROWN-BALANCE` — Crown Balance (`$99/month`, 3-mo term, `Room 1`)**:
  - `1` monthly *Japanese Head Spa*, *Scalp Detox + Exfoliation*, or *Deep Conditioning Hair Repair Ritual* + `1` monthly *LED Scalp Therapy Add-On* + annual *Skin + Scalp Analyzer* check + `10%` off hair/scalp retail products and wellness injections.
- **`OASIS-CROWN-REVIVAL` — Crown Revival — TED Pathway (`$299/month`, 6-mo term, `Room 2`)**:
  - Baseline *Skin + Scalp Analyzer* + standardized 90-day progress imaging + defined *Alma TED* treatment series (`3-` or `5-session` protocol) + personalized scalp home-care plan + member upgrade pricing on *PRP with SkinPen*.
- **`OASIS-CROWN-REGEN` — Crown Regenerative — PRP / Exosome Pathway (`$499/month`, 6-mo term, `Room 2`)**:
  - Medical hair-loss evaluation + targeted lab recommendations + defined *PRP Hair Restoration* series or *Exosome Scalp* protocol + monthly *Head Spa* or *LED Scalp* maintenance between procedure visits + 90-day progress reviews + `15%` off supportive supplements and red-light/recovery sessions.

### 4.4 Family 4 — Oasis Membership Wallets (Flexible Dollar-Credit Tiers — Sheet 11)
- **`OASIS-WALLET-REFRESH` (`$99/mo`)**, **`OASIS-WALLET-RADIANCE` (`$149/mo`)**, **`OASIS-WALLET-LUXE` (`$199/mo`)**, and **`OASIS-WALLET-PREMIER` (`$299/mo`)**:
  - 100% of the monthly fee converts into a treatment credit wallet (`PAT-3_CAPPED_WALLET`) usable toward facials, brow/lash, head spa, laser, or injectables, paired with `5%`–`15%` retail and upgrade savings and a 90-day credit rollover cap (`3× monthly fee`).

### 4.5 Family 5 — ReCenter Medical Concierge Tiers (Sheet 12)
- **`MED-CONCIERGE-ESSENTIAL` — Essential Access (`$99/month`, `$79` household add-on, `Room 7` & `Room 8`)**:
  - Annual comprehensive wellness exam + core lab review + `2` scheduled primary-care/wellness follow-up visits/year + `1` monthly *B12* or *Vitamin D* injection + `10%` off IV therapy, diagnostics, and Oasis cash-pay services.
- **`MED-CONCIERGE-PREMIER` — Premier Access (`$149/month`, `$119` household add-on, `Room 7` & `Room 8`)**:
  - Comprehensive annual wellness & longevity review + semi-annual biomarker check + `4` primary-care/functional follow-up visits/year + `2` telehealth urgent check-ins/year + `1` monthly wellness perk (*Myers/Hydration IV*, *Red Light + Compression*, or *2 Wellness Shots*) + `10%` off hormone, weight-loss, peptide, and Oasis services.
- **`MED-CONCIERGE-EXECUTIVE` — Executive Longevity (`$249/month`, `$199` household add-on, `Room 7`, `Room 8` & `Room 10`)**:
  - *Executive Physical* + semi-annual longevity & cardiometabolic review + `6` scheduled medical/functional visits/year + priority same-week scheduling + `1` monthly premium wellness credit (*Standard IV Infusion*, *ExoMind Session*, *Skin + Scalp Analyzer*, or *Signature HydraFacial*) + `15%` off regenerative procedures, hormone pellets, NAD+ series, and aesthetics.

### 4.6 Family 6 — ReCenter Medical Specialty Pathways (Sheet 12)
- **`MED-PATH-WEIGHT` — Metabolic Weight Loss Pathway (`$199/month`, 3-mo term, `Room 7`)**:
  - Initial medical evaluation + body composition baseline + `1` monthly provider follow-up + dose titration management + `1` monthly *Body Composition Check* + `2` *Lipo-Mino* or *B12* injections/month (medications/labs billed separately or via Two-Track GLP-1).
- **`MED-PATH-HORMONE` — Hormone & Vitality Pathway (`$249/month`, 6-mo term, `Room 9`)**:
  - HRT consultation, scheduled hormone follow-ups, routine hormone lab review cadence, and structured credit toward *Female/Male Hormone Pellet* insertions (`Room 9 — Private Care Suite`) + `10%` off Sexual Health procedures (*Emsella*, *P-Shot*, *O-Shot*, *GAINSWave*).
- **`MED-PATH-SEXUAL` — Intimate & Pelvic Wellness Series (`$179/month`, 6-mo term, `Room 9` & `Dedicated`)**:
  - Private consultation (`Suite 9`) + defined 6-session *Emsella* (`Pelvic Wellness Suite`) or *GAINSWave* series with member pricing on *O-Shot* / *P-Shot* and 90-day outcomes review.
- **`MED-PATH-RECOVERY` — Brain + Body Recovery Club (`$299/month`, 3-mo term, `Room 3` & `Room 4`)**:
  - `2` *ExoMind* sessions/month + `2` *Red Light* or *Lymphatic Compression* sessions/month + `1` *Recovery* or *Myers IV* per month + preferred pricing on *NAD+ IV* loading series.

### 4.7 Family 7 — ReCenter Circle × Kalidy Kia Partner Program (Sheets 14 & 15)
- **Kalidy Kia Partner Tiers (Sheet 14)**:
  - **`KALIDY-ESSENTIAL` (`$79/mo`)**: `2` primary-care/wellness visits/yr + `1` monthly wellness perk + `10%` off Oasis facials, brows & infusions.
  - **`KALIDY-PLUS` (`$149/mo`)**: `4` primary-care visits/yr + `2` urgent telehealth visits + `1` monthly Oasis Signature service + `12%` off injectables & lasers.
  - **`KALIDY-PREMIER` (`$239/mo`)**: `6` primary-care visits/yr + `4` urgent telehealth visits + `1` monthly premium service + `1` quarterly elevated treatment + `15%` off across both entities.
- **ReCenter Circle Unified Flagship Tiers (Sheet 15)**:
  - **`KALIDY-CIRCLE-ONE` — Circle One (`$99/mo`, `$69` adult add-on)**: Annual preventive visit + `2` PCP visits/yr + `4` urgent telehealth visits/yr (`72h` routine / `1-business-day` messaging SLA) + `1` monthly wellness boost + `10%` off Oasis & Kalidy packages.
  - **`KALIDY-CIRCLE-BLACK` — Circle Black (`$199/mo`, `$179` adult add-on)**: Annual wellness visit + `6` PCP visits/yr + `12` urgent telehealth visits/yr (`24–48h` routine / `same-day` messaging SLA) + `1` monthly injection + `1` quarterly IV + `1` HRT/Peptide consult/yr + `12%` off aesthetics.
  - **`KALIDY-CIRCLE-ELITE` — Circle Elite (`$299/mo`, `$279` adult add-on)**: Annual comprehensive health planning + **unlimited** scheduled PCP & urgent telehealth visits (`same-day` priority SLA) + `1` weekly house call for eligible IV/injections + functional medicine evaluation + `2` HRT/Peptide consults/yr + `15%` off aesthetics.

### 4.8 Family 8 — Circle Muse Aesthetics (`$119/mo` Tox Unit Bank — Sheet 16)
- **`OASIS-CIRCLE-MUSE` (`$119/month`, 3-mo term, `Room 12 — Aesthetic Studio`)**:
  - **Entitlement Pattern `PAT-4_TOX_UNIT_BANK`**:
    - Accrues **`+10` banked neurotoxin units per month** (`tox_units_banked`) while active.
    - Locks in the **`$8.00/unit` Member Overage Rate** (`tox_overage_rate = 8.00`) on any additional units administered at treatment (vs. `$10.00/unit` standard retail).
    - **Interactive Checkout Formula (`REDEEM_TOX`)**:
      $$\text{Used Banked Units} = \min(\text{Total Units Administered},\ \text{Banked Units})$$
      $$\text{Overage Units} = \max(0,\ \text{Total Units Administered} - \text{Used Banked Units})$$
      $$\text{Amount Due at Checkout} = \text{Overage Units} \times \$8.00$$
      *(Example: Patient with `30u` banked receives `44u` in Room 12 ➔ redeems `30u` from bank + pays `14u × $8 = $112.00` at checkout vs. `$440.00` retail — saving `$328.00`.)*

### 4.9 Family 9 — Metabolic Weight Management Two-Track GLP-1 Architecture (Sheet 18)
- **`MED-WEIGHT-ACCESS` — Track 1: Medical Access (`$249/month`, `Room 7` / `Room 3`)**:
  - Separates medical supervision from medication cost: includes monthly provider consult/titration visit, body-composition & metabolic tracking, Rx management, and `1` monthly *B12* or *Lipo-Mino* boost. Medication and labs billed separately.
- **`MED-WEIGHT-INCLUSIVE` — Track 2: All-Inclusive (`$399/month`, `Room 7` / `Room 3`)**:
  - Includes everything in Medical Access **plus** standard starter/maintenance GLP-1 protocol when clinically eligible (higher dose tiers require a transparent dose-tier surcharge so clinic margins never erode).

---

## 5. Cyclical Membership Billing, Patient Statements (`patient_statements`) & Automated Reminder Engine

### 5.1 End-to-End Cyclical Billing & Statement Lifecycle

```mermaid
flowchart LR
    A["1. Member Enrollment or Monthly Autopay\nPOST /api/patient-memberships\nor POST /api/membership-billing"] --> B["2. Entitlement Ledger Refresh\n(patient_memberships)\n• Expire unused prior monthly credit\n• Grant +1 new monthly credit\n• Circle Muse: +10u Tox Bank\n• Glow Privé Qtr: +$75 Tx / +$50 Retail"]
    B --> C["3. ASC 606 Double-Entry GL Posting\n(membership_billing_cycles)\n• DR 1060 Cash / Square Clearing\n• CR 2310..2340 Deferred Revenue\n• On Redemption/Breakage -> CR 4070/4080"]
    C --> D["4. Official Patient Statement Created\n(patient_statements)\n• statement_number: MEM-STM-*\n• statement_type: MEMBERSHIP_CYCLICAL\n• entitlement_summary JSONB"]
    D --> E["5. Automated Multi-Stage Reminders\n(membership_reminders)\n• Day 0: STATEMENT_READY\n• Day 23 (-7d): EXPIRING_BENEFIT_7D\n• Day 27 (-3d): UPCOMING_AUTOPAY_3D\n• 8-Wk: LAMINATION_CADENCE_READY"]
```

### 5.2 What Every Cyclical Membership Statement (`MEM-STM-*`) Contains
Each enrollment or monthly billing run inserts a `membership_billing_cycles` record and an official `patient_statements` row (`statement_type = 'MEMBERSHIP_CYCLICAL'`) containing:
1. **Statement Header & Financial Totals**:
   - `statement_number`: `MEM-STM-<MEMBER>-C0<N>`
   - `billing_cycle_label`: e.g., `Cycle #2 — Glow Signature ($199.00/mo)`
   - `total_charges`, `total_payments`, `patient_balance`, and `status` (`paid` on autopay settlement or `open`/`past_due` on card failure).
2. **Embedded Entitlement Summary (`entitlement_summary` JSONB)**:
   - `monthlyServiceCreditsRemaining`: Active monthly credit balance (`1` refreshed at cycle start).
   - `expiredPriorCredits`: Explicit non-rollover audit trail (`0` if redeemed prior month; `1` if unused prior-cycle credit expired).
   - `toxUnitsBanked` & `toxOverageRate`: Cumulative neurotoxin bank (`+10u/mo`) and `$8.00/unit` member rate for `Circle Muse`.
   - `treatmentCreditBalance` & `retailCreditBalance`: Quarterly `$75` treatment and `$50` skincare credits for `Glow Privé`.
   - `glDebitAccount` (`1060`) & `glCreditAccount` (`2310`–`2340`).

### 5.3 Automated Multi-Stage Reminder Rules (`membership_reminders`)

| Reminder Type | Trigger Cadence | Target Tiers | Operational Purpose |
| :--- | :--- | :--- | :--- |
| **`STATEMENT_READY`** | **Day 0** (Cycle Start) | All 26 Membership Tiers | Delivers the itemized `MEM-STM-*` cyclical statement receipt and active benefit summary via Patient Portal + Email/SMS. |
| **`EXPIRING_BENEFIT_7D`** | **Day 23** (7 Days Before Cycle End) | `Glow Club`, `Brow Club`, `Crown Collection`, `ReCenter Circle` | **"Use-It-Or-Lose-It" Retention Alert**: Notifies the patient that their monthly credit expires at cycle end and prompts room booking (`Room 1`, `Room 5`, `Room 12`). |
| **`UPCOMING_AUTOPAY_3D`** | **Day 27** (3 Days Before Renewal) | All Monthly Autopay Tiers (`$59`–`$499/mo`) | Pre-billing transparency notice before Square / Card-on-File draft. |
| **`LAMINATION_CADENCE_READY`** | **Day 56** (8 Weeks Post-Lamination) | `Brow Luxe ($89/mo)` & `Circle` Brow Perks | Alerts the patient when their 8-week brow hair safety lockout (`lamination_next_eligible_date`) has cleared. |
| **`TOX_BANK_MILESTONE`** | **At `20u` / `30u` / `40u` Banked** | `Circle Muse ($119/mo)` | Reminds the member of their accumulated neurotoxin bank (`10u/mo`) and `$8/unit` member rate for `Room 12`. |
| **`PAST_DUE_DUNNING`** | **Day +3 / Day +14 After Failed Draft** | Any Past-Due Member | Places entitlement redemption on hold (`PAST_DUE`) and sends a secure portal payment-update link. |

---

## 6. GAAP / ASC 606 Accounting & ReCenter Medical LLC Chart of Accounts (`103` Accounts)

All 97 accounts from [`Recenter Medical LLC_Chart of Accounts.xlsx`](file:///C:/Users/ptm/Downloads/Recenter%20Medical%20LLC_Chart%20of%20Accounts.xlsx) plus **6 ASC 606 Deferred Membership Revenue & Partner Subsidy sub-accounts** (`103` total active accounts) are seeded in `acct_chart_of_accounts` for `org_id = f4ca488c-e60e-46ef-b94f-225f05e12b59`:

| Account # | Account Name | Type | Subtype | Normal Balance | Financial Statement | ASC 606 Role in Membership & Service Billing |
| :---: | :--- | :---: | :--- | :---: | :--- | :--- |
| **`1060`** | **Undeposited Funds / Square Clearing** | `asset` | Cash & Cash Equivalents | `DEBIT` | Balance Sheet | Debited when monthly membership autopay or checkout payment is captured. |
| **`2300`** | **Unearned / Deferred Revenue (Control)** | `liability` | Other Current Liabilities | `CREDIT` | Balance Sheet | Parent control liability for prepaid packages and unredeemed credits. |
| **`2310`** | **Deferred Revenue: Oasis Memberships & Wallets** | `liability` | Other Current Liabilities | `CREDIT` | Balance Sheet | Credited upon monthly draft for `Glow Club`, `Brow Club`, `Crown Collection`, and `Oasis Wallets`. |
| **`2320`** | **Deferred Revenue: Medical Concierge & Pathways** | `liability` | Other Current Liabilities | `CREDIT` | Balance Sheet | Credited upon monthly draft for `Medical Concierge ($99/$149/$249)` and `Specialty Pathways`. |
| **`2330`** | **Deferred Revenue: ReCenter Circle & Kalidy Kia** | `liability` | Other Current Liabilities | `CREDIT` | Balance Sheet | Credited upon monthly draft for `ReCenter Circle × Kalidy Kia` tiers. |
| **`2340`** | **Deferred Revenue: Circle Muse Tox Unit Bank** | `liability` | Other Current Liabilities | `CREDIT` | Balance Sheet | Credited `$119.00/mo` (`10u` banked neurotoxin); relieved into `4020`/`4070` when units are injected in `Room 12`. |
| **`4000`–`4060`** | **Medical, Preventive, Aesthetic, IV, Weight & Retail Revenue** | `revenue` | Service/Fee Income | `CREDIT` | Income Statement | Credited when clinical/aesthetic procedures and retail products are delivered. |
| **`4070`** | **Membership & Subscription Revenue Recognized** | `revenue` | Service/Fee Income | `CREDIT` | Income Statement | Credited when monthly membership credits are redeemed at checkout or recognized at cycle-end expiration (breakage). |
| **`4080`** | **Kalidy Kia Corporate Partner Subsidy Income** | `revenue` | Service/Fee Income | `CREDIT` | Income Statement | Credited for corporate partner co-funding settlements under `ReCenter Circle × Kalidy Kia`. |
| **`5000`–`5070`** | **COGS: Injectables, Biologics, IV Supplies, Labs & Merchant Fees** | `expense` | Cost of Services (COGS) | `DEBIT` | Income Statement | Tracks lot-level inventory drawdown (neurotoxin units, syringes, pellets, IV bags, exosomes) at encounter sign-off. |

---

## 7. Database Tables & Backend API Reference

### 7.1 Database Tables (`db/migrations/20261023_recenter_services_rooms_memberships.sql`)
- **`practice_resources`**: Extended with `room_code`, `public_sign`, `internal_function`, `service_count`, `privacy_level`, `primary_use`, `setup_note`, `entity_scope` (`13` Relaunch Rooms per practice).
- **`clinical_service` & `clinical_service_price`**: Extended with `description`, `subcategory`, `duration_label`, `default_room`, `public_sign`, `internal_function`, `privacy_level`, `entity_scope`, `membership_fit`, `membership_use`, `suggested_cadence`, `clinical_guardrail` (`37` active Oasis services / `58` active Medical & Shared services).
- **`recenter_membership_plans`**: Stores all `26` membership tiers and entitlement rules across the 9 program families.
- **`patient_memberships`**: Per-patient active membership & entitlement ledger (`0` synthetic rows; populated only by real patient enrollments).
- **`membership_billing_cycles`**: Cycle-by-cycle billing & ASC 606 GL audit table linking `patient_memberships` ➔ `patient_statements`.
- **`membership_reminders`**: Multi-stage automated reminder queue (`STATEMENT_READY`, `EXPIRING_BENEFIT_7D`, `UPCOMING_AUTOPAY_3D`, `LAMINATION_CADENCE_READY`, `TOX_BANK_MILESTONE`, `PAST_DUE_DUNNING`).
- **`patient_statements`**: Extended with `membership_id`, `statement_type` (`MEMBERSHIP_CYCLICAL`), `billing_cycle_label`, `entitlement_summary` (`JSONB`), `reminder_stage`, `next_reminder_at`.

### 7.2 REST API Endpoints ([`PracticeResourcesRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/PracticeResourcesRoutes.script) & [`ServiceCatalogRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/ServiceCatalogRoutes.script))
- `GET / POST / PUT / DELETE /api/resources` — Relaunch Rooms & Signage CRUD.
- `GET / POST / PUT / DELETE /api/services` — 64-Service Catalog CRUD.
- `GET / POST / PUT / DELETE /api/membership-plans` — 26-Tier Membership Catalog CRUD.
- `GET / POST / PUT /api/patient-memberships` — Patient Membership Enrollment, `REDEEM_TOX` checkout redemption, and `RECORD_LAMINATION` 8-week cadence lockout.
- `GET / POST /api/membership-billing` — Monthly Cyclical Statement Batch Runner (`RUN_BILLING_CYCLE`) and Reminder Dispatcher (`SEND_REMINDER`).
- `GET /api/recenter-revenue-model` — Returns the 103-account ReCenter Medical LLC Chart of Accounts and workbook financial reference model.
