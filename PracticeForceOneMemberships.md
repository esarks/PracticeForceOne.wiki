# PracticeForceOne (PF1) — Complete Deep Dive: Patient Memberships, Entitlement Wallet, Credit Card Vault & Dual-Track Monthly Statements (`Membership Cyclical` + `Regular Clinical A/R`)

> **Canonical Wiki Reference:** `PracticeForceOneMemberships.md`  
> **Document ID:** `PF1-WIKI-MEMBERSHIPS-2026`  
> **Last Updated:** October 31, 2026  
> **Target Entities:**  
> - **ReCenter Oasis (Cash-Pay Aesthetics, Head Spa, Brow & Recovery):** `bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`  
> - **ReCenter Medical (Concierge Primary Care, HRT, Metabolic & Regenerative Medicine):** `abdfaad9-deb5-463d-a9f9-b9ac6e0e1078`  
> - **Parent Organization (ReCenter Medical LLC):** `f4ca488c-e60e-46ef-b94f-225f05e12b59`  
> **Companion Wiki References:** [`PracticeForceOneMembershipServicesAndPackages.md`](PracticeForceOneMembershipServicesAndPackages.md), [`PracticeForceOneReCenterServices.md`](PracticeForceOneReCenterServices.md), [`PracticeForceOneAccounting.md`](PracticeForceOneAccounting.md)

---

## 1. Executive Summary & Unified Architecture

Hybrid cash-pay aesthetic/wellness clinics (**ReCenter Oasis**) and medical/concierge practices (**ReCenter Medical**) require two distinct—yet tightly unified—financial and clinical engines:
1. **Recurring Membership & Entitlement Wallet Engine (`patient_memberships`):** Bills patients automatically on their chosen **Preferred Billing Day of the Month (`1st–28th`)**, posts collections to **ASC 606 Deferred Revenue Liability (`GL 2310–2340`)**, refreshes monthly/quarterly/banked entitlements, dispatches **7-day expiring credit reminders** and **3-day upcoming autopay notices**, and issues **Cyclical Membership Statements (`MEM-STM-*`)**.
2. **Regular Clinical Accounts Receivable (A/R) Engine (`claims` + `patient_statements`):** Tracks post-insurance patient responsibility (copays, deductibles, coinsurance) and fee-for-service self-pay balances across **5 aging buckets (`Current 0–30d`, `31–60d`, `61–90d`, `91–120d`, `120+d`)**, issues **Standard Monthly A/R Statements (`STM-*`)**, and settles open balances via the same **Tokenized Credit Card Vault (`patient_payment_method`)**.

### 1.1 End-to-End System Topology

```mermaid
flowchart TB
    subgraph Portal["1. Patient Portal (Self-Service)"]
        P1["/portal/memberships.html\n• 26-Tier Self-Service Signup\n• Preferred Billing Day (1st–28th)\n• 6-Meter Entitlement Wallet\n• Encrypted Card-on-File Vault"]
        P2["/portal/statements.html\n• Unified Statement Inbox\n• Track A: Membership Cyclical (MEM-STM-*)\n• Track B: Regular Clinical A/R (STM-*)\n• 1-Click Card-on-File Pay"]
    end

    subgraph EHR["2. Clinician & Front-Desk EHR"]
        C1["Patient Chart (/ui/patient-chart.html)\n• Top Context Badge ('💳 Memberships')\n• '💳 Memberships & Statements' Tab\n• Live Active Membership Wallet Card\n• Inline Billing Day (1st–28th) Selector"]
        C2["Services & Memberships Hub (/ui/recenter-services.html)\n• Walk-In Enrollment + Billing Day (1–28)\n• Redeem 10u Tox & 8-Wk Lamination Lock\n• Cyclical Statement & Reminder Queue"]
        C3["Statements & Checkout CF\n• /ui/cf.html?formType=statements_cf\n• /ui/cf.html?formType=checkout_cf\n• A/R Batch Generation & Aging"]
    end

    subgraph Engine["3. Backend Automation & PCI Vault"]
        E1["Tokenized Card Vault (patient_payment_method)\n• Gateway Iframe Tokenization (tok_sq_*)\n• Zero Raw PAN/CVV (PCI_VIOLATION Guard)\n• 5 Granular Consent Flags"]
        E2["Daemon Scheduler (15m) + Webhooks\n(ServiceCatalogRoutes & PortalMeRoutes)\n• calc_next_membership_billing_date(1..28)\n• Auto-Cycle Execution & 7d/3d Reminders"]
        E3["Regular A/R Statement Engine\n(StatementsRoutes & PaymentPlatformRoutes)\n• 30/60/90/120+ Claim Balance Aging\n• Multi-Channel Portal/Email/SMS Delivery"]
    end

    subgraph DB["4. PostgreSQL & 103-Account LLC General Ledger"]
        D1[("patient_memberships\nmembership_billing_cycles\nmembership_reminders")]
        D2[("patient_statements\n• MEMBERSHIP_CYCLICAL\n• STANDARD (A/R Aging)")]
        D3[("ReCenter Medical LLC COA\n• DR 1060 Square Clearing\n• CR 2310–2340 Deferred Liability\n• DR 1100 Patient A/R\n• CR 4010–4300 Earned Revenue")]
    end

    P1 --> E1
    P1 --> E2
    P2 --> D2
    C1 --> E2
    C1 --> E3
    C2 --> E2
    C3 --> E3
    E1 --> D1
    E2 --> D1
    E2 --> D2
    E2 --> D3
    E3 --> D2
    E3 --> D3
```

---

## 2. Pillar 1: Managing Patient Memberships & Where They Live in the Patient Chart

### 2.1 The 9 Program Families & 26 Membership Tiers (`recenter_membership_plans`)
PracticeForceOne supports 26 structured membership tiers across 9 program families:

| Program Family | Practice Scope | Tiers & Monthly Fees | Core Entitlement Pattern | Deferred GL Account |
| :--- | :--- | :--- | :--- | :---: |
| **1. Oasis Glow Club** | ReCenter Oasis | Glow Essential (`$139`), Glow Signature (`$199`), Glow Reserve (`$299`) | `1` non-rollover monthly facial/peel credit + `10%–15%` member savings | `2310` |
| **2. Circle Muse Aesthetics** | ReCenter Oasis | Circle Muse Tox Bank (`$119/mo`) | **`+10u/mo` banked neurotoxin units** (rollover while active) + **`$8.00/u` overage lock** + `10%` retail discount | `2340` |
| **3. Brow Maintenance Club** | ReCenter Oasis | Brow Essential (`$59`), Brow Signature / Luxe (`$89`) | `1` monthly brow ritual credit + **8-week clinical brow lamination cadence guardrail** | `2310` |
| **4. The Crown Collection** | ReCenter Oasis | Crown Ritual (`$149`), Crown Luxury (`$229`), Crown Restoration (`$349`) | `1` monthly Japanese Head Spa / scalp restoration ritual credit + LED therapy | `2310` |
| **5. ReCenter Circle × Kalidy Kia** | Oasis + Medical | Kalidy Circle (`$79`–`$239`) & Circle One / Black / Elite (`$99` / `$199` / `$299` + `$69–$279` Adult Household Add-On) | Monthly service credit + **quarterly treatment credit (`$50–$150`)** + **quarterly retail credit (`$25–$75`)** | `2330` |
| **6. Oasis Membership Wallet** | ReCenter Oasis | Beauty Bank `$99`, Aesthetic Wallet `$149`, VIP Reserve Wallet `$199` | Dollar-for-dollar banked treatment credit wallet + `10%–15%` member discount | `2310` |
| **7. ReCenter Medical Concierge** | ReCenter Medical | Essential Care (`$99`), Complete Concierge (`$179`), Executive Longevity (`$249`) | Annual preventive/wellness visits + urgent telehealth access + priority scheduling SLA | `2320` |
| **8. Metabolic Weight Management** | ReCenter Medical | GLP-1 Medical Access (`$249/mo`), GLP-1 All-Inclusive (`$399/mo`) | Monthly provider titration consult, body composition scan, B12/Lipo-Mino boost (+ starter/maint GLP-1 on Track 2) | `2320` |
| **9. Medical Specialty Pathways** | ReCenter Medical | HRT Optimization (`$169`), Sexual Wellness (`$199`), Hair/Regenerative (`$299`), Gut/Functional (`$149`), IV Wellness (`$119`) | Monthly protocol monitoring, lab review, or IV drip credit in discreet private suites | `2320` |

### 2.2 Where Memberships & Statements Are Stored and Displayed in the Patient Chart
When a clinician or front-desk user opens a patient's chart (`/ui/patient-chart.html`), the patient's membership, entitlement wallet, billing day of the month, and statements are surfaced in **three synchronized locations**:

1. **Top Patient Context Strip Badge (`contextPanels`):**
   - Renders `💳 Memberships` at the top of the Patient Chart across every tab (`GET /api/patient-memberships?patientId={patientId}`), showing active tier and status at a glance.
   - **Cross-Practice Organization Visibility:** When `patientId` is supplied, [`ServiceCatalogRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/ServiceCatalogRoutes.script#L1271-L1333) queries across all sister practices within the same `org_id` (`WHERE pm.org_id = ?::uuid AND (pm.practice_id = ?::uuid OR pm.patient_id = ?::uuid) AND pm.patient_id = ?::uuid`). A patient enrolled in *ReCenter Oasis* has their membership wallet visible even when a provider opens their chart under *ReCenter Medical*.
2. **Dedicated `💳 Memberships & Statements` Tab (`pageId = "membershipsAndStatements"`):**
   - **Component A — Live Active Membership Wallet Card (`#cfPatientMembershipWalletHero` in [`cf-runtime.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/cf-runtime.js#L9274-L9412)):**
     - Mirrors the Patient Portal's teal membership hero card directly inside the chart.
     - Displays the active tier (`Brow Signature`, `Oasis Glow Reserve`, `Circle Muse`), monthly fee (`$89.00 / mo`), **inline `Monthly Billing Day (1st–28th)` selector with instant `Save Billing Day` button**, `Next Renewal Date`, `Payment Method on File`, and all **6 live Entitlement Wallet meters**.
   - **Component B — Active Memberships & Entitlement Wallet Grid (`patientMembershipsList`):**
     - Displays `tierName`, `programFamily`, `status`, `monthlyFee`, `billingDayLabel` (`1st of each month` .. `28th of each month`), `nextBillingDate`, `monthlyServiceCreditsRemaining`, `toxUnitsBanked`, `treatmentCreditBalance`, `retailCreditBalance`, `discountPct`, `laminationNextEligibleDate`, and `autopayMethod`.
   - **Component C — Cyclical Membership & Clinical A/R Statements Grid (`patientMembershipStatementsList`):**
     - Bound to `GET /api/statements?patientId={patientId}`. Displays both `MEMBERSHIP_CYCLICAL` statements (`MEM-STM-D38E2512-C01`) and `STANDARD` clinical A/R statements (`STM-20261031-0001`).
3. **`✨ Aesthetic Profile` Tab (`pageId = "aesthetic_profile"`):**
   - Also mounts the live `#cfPatientMembershipWalletHero` card at the top of the Aesthetic Profile tab alongside `membershipTier`, `membershipStatus`, `membershipStartDate`, and `packageCreditsSummary`.

---

## 3. Pillar 2: The 6-Meter Entitlement Wallet & Clinical Guardrail Rules

Each active membership row in `patient_memberships` maintains six live entitlement meters with deterministic rollover, expiration, and clinical safety rules:

| Meter # | Wallet Meter Label | Database Column (`patient_memberships`) | Accrual & Rollover Rule | Redemption & Guardrail Behavior |
| :---: | :--- | :--- | :--- | :--- |
| **1** | **Monthly Service Credit** | `monthly_service_credits_remaining` (`INTEGER`, default `1`) | **Strict Non-Rollover ("Use-It-Or-Lose-It"):** Resets to `1` on each monthly billing cycle. If `monthly_service_credits_remaining > 0` when the cycle turns over, the prior credit expires (`expiredPriorCredits = 1`) and is recorded on the new statement. | Seven days before `next_billing_date`, an automated **`EXPIRING_BENEFIT_7D`** reminder is queued to prompt the patient to book their included room/service before cycle end. |
| **2** | **Circle Muse Tox Bank** | `tox_units_banked` (`NUMERIC(10,2)`) + `tox_overage_rate` (`$8.00`) | **Continuous Rollover While Active:** Increments by `+10u` every paid monthly cycle on `CIRCLE-MUSE-TOX`. Banked units never expire while `status = 'ACTIVE'` (60-day grace window to redeem if cancelled). | When redeeming neurotoxin (`PUT /api/patient-memberships` with `action: "REDEEM_TOX"`), banked units are deducted first at `$0.00`; any additional units are billed at the locked **`$8.00/unit` member overage rate**. |
| **3** | **Treatment Credits** | `treatment_credit_balance` (`NUMERIC(10,2)`) | **Quarterly Aesthetic Wallet:** Granted on corporate/wallet tiers (`$50`–`$150/qtr`) on cycles `1, 4, 7, 10`. Rolls over while active. | Applied as a dollar credit toward facials, chemical peels, energy devices, or IV therapy upgrades at checkout. |
| **4** | **Skincare Retail Credit** | `retail_credit_balance` (`NUMERIC(10,2)`) | **Quarterly Retail Wallet:** Granted on corporate/wallet tiers (`$25`–`$75/qtr`) on cycles `1, 4, 7, 10`. | Applied toward medical-grade retail skincare purchases at checkout. |
| **5** | **Member Savings** | `discount_pct` (`NUMERIC(5,2)`) | **Continuous Active Benefit:** `10%` to `15%` discount while `status = 'ACTIVE'`. | Automatically applied to non-included services and retail items at checkout. |
| **6** | **Brow Lamination Cadence** | `lamination_next_eligible_date` (`DATE`) | **8-Week Clinical Safety Guardrail:** Prevents chemical over-processing of brow hair follicles. | Recording a lamination (`PUT /api/patient-memberships` with `action: "RECORD_LAMINATION"`) deducts `1` monthly service credit and sets `lamination_next_eligible_date = CURRENT_DATE + INTERVAL '8 weeks'`. During the 8-week lockout, the member's monthly credit routes to a **Keratin Brow Rehab, Shape & Tint** ritual. |

---

## 4. Pillar 3: The Tokenized Credit Card & Autopay Vault (`patient_payment_method`)

### 4.1 Zero-PAN Tokenization & `PCI_VIOLATION` Enforcement
PracticeForceOne enforces strict PCI-DSS scope reduction so raw Primary Account Numbers (PAN) and CVV codes never touch clinic application tables or logs:

1. **Client-Side Hosted Gateway Iframe (`#enrollGatewayIframe` & `#walletGatewayIframe`):**
   - In [`portal/memberships.html`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/portal/memberships.html#L305-L424), card number, expiration, and CVV are entered inside a sandboxed payment iframe that returns a processor token (`paymentTokenId`, e.g., `tok_sq_...`), `cardBrand`, `cardLast4`, `cardExpMonth`, and `cardExpYear`.
2. **Server-Side `PCI_VIOLATION` Guardrail ([`PortalMeRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/PortalMeRoutes.script#L3025-L3040)):**
   - Every write route (`POST /api/portal/me/memberships/enroll`, `POST /api/portal/me/memberships/autopay`, `POST /api/payment-methods`) rejects any payload containing `cardNumber`, `pan`, or `cvv` with `HTTP 400 PCI_VIOLATION`.
3. **Vault Schema (`patient_payment_method` + `sync_patient_payment_method_tokens` trigger):**
   - Stores `id`, `org_id`, `practice_id`, `patient_id`, `processor` (`SQUARE` / `STRIPE`), `mode` (`LIVE` / `SANDBOX`), `payment_gateway_customer_id`, `payment_token_id`, `card_brand`, `card_last4`, `card_exp_month`, `card_exp_year`, `cardholder_name`, `billing_zip`, `is_default`, and `status` (`active`).

### 4.2 Five Granular Card-on-File Authorization Flags
Each vaulted card in `patient_payment_method` records timestamped electronic signature consent (`consent_status = 'signed'`, `consent_timestamp = NOW()`) across five specific charge categories verified by [`PaymentPlatformRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/PaymentPlatformRoutes.script#L86-L105):
- `consent_recurring`: Recurring monthly membership subscription charges on `billing_day_of_month`.
- `consent_balances`: Post-insurance / regular A/R statement balance settlement.
- `consent_copays`: Point-of-service copays at check-in/checkout.
- `consent_deductibles`: Deductible responsibility charges.
- `consent_self_pay`: Cash-pay aesthetic packages, neurotoxin overages (`$8/u`), and retail purchases.

### 4.3 Card Decline, 7-Day Dunning Grace Period & Automatic Recovery
When a recurring monthly charge fails (`invoice.payment_failed` webhook in [`PortalMeRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/PortalMeRoutes.script#L3380-L3420)):
1. `patient_memberships.dunning_status` transitions from `'CURRENT'` to `'GRACE_PERIOD'`.
2. A failed cycle entry (`autopay_status = 'FAILED_RETRY_PENDING'`) is logged in `membership_billing_cycles`.
3. An urgent **`DUNNING_PAYMENT_FAILED`** alert is inserted into `membership_reminders` and surfaced at the top of `/portal/memberships.html` (`⚠ Grace Period — Payment Retry Pending`).
4. When the patient updates their card in `/portal/memberships.html` (or `invoice.payment_succeeded` fires), `dunning_status` resets to `'CURRENT'`, preserving all banked `Circle Muse` neurotoxin units without interruption.

---

## 5. Pillar 4: Preferred Billing Day (`1st–28th`), Automated Scheduler & Dual-Track Monthly Statements

### 5.1 Preferred Monthly Billing Day (`1st–28th`) & Anti-Double-Billing Math
Patients and staff can select any **Preferred Monthly Billing Day from the `1st` through the `28th` of each month** (`billing_day_of_month INTEGER NOT NULL DEFAULT 1 CHECK (billing_day_of_month BETWEEN 1 AND 28)`):
- **Why `1–28`:** Restricting recurring billing days to `1..28` guarantees that the exact calendar day exists in all 12 months (including February), preventing month-end date drift.
- **PostgreSQL Function `calc_next_membership_billing_date(p_base_date DATE, p_billing_day INT, p_min_days INT DEFAULT 15)`:**
  - Created in [`V662__membership_billing_day_scheduler_and_chart_sync.sql`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/db/migrations/V662__membership_billing_day_scheduler_and_chart_sync.sql#L29-L61).
  - Computes the next occurrence of `p_billing_day` (`1..28`). If the next occurrence is fewer than `p_min_days` (`15` days on initial enrollment) after `p_base_date`, it automatically advances to `p_billing_day` of the **following month** so a newly enrolled member is never double-billed within two weeks of signup.
  - When an existing member changes their preferred billing day via the Portal (`📅 Save Billing Day`) or Patient Chart (`Save Billing Day`), `next_billing_date` is recalculated with `p_min_days = 5` and all pending `SCHEDULED` reminders (`EXPIRING_BENEFIT_7D` at `-7 days` and `UPCOMING_AUTOPAY_3D` at `-3 days`) are automatically shifted to match the new billing date.

### 5.2 Automated Background Scheduler vs. Human Invocation
**No human intervention is required to run monthly billing cycles or send reminders.** PracticeForceOne runs a three-layer execution model:

1. **Automated Daemon Scheduler (`pfo-membership-billing-scheduler` in [`ServiceCatalogRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/ServiceCatalogRoutes.script#L152-L384)):**
   - Starts automatically as a background `ScheduledExecutorService` daemon thread (running every **15 minutes** across all active organizations, plus on-read auto-sweep during `/api/patient-memberships` and `/api/membership-billing` requests).
   - **Step 1 (Due Reminders):** Finds all `membership_reminders` where `status = 'SCHEDULED' AND scheduled_for <= CURRENT_DATE`, dispatches them (`status = 'SENT'`, `sent_at = NOW()`), and updates the linked `patient_statements.reminder_stage`.
   - **Step 2 (Due Billing Cycles):** Finds all `patient_memberships` where `status = 'ACTIVE' AND next_billing_date <= CURRENT_DATE`, charges the card on file, expires prior non-rollover service credits, refreshes `monthly_service_credits_remaining = 1`, adds monthly banked tox units (`+10u`), advances `next_billing_date = calc_next_membership_billing_date(CURRENT_DATE, billing_day_of_month, 15)`, creates the new `patient_statements` record (`MEM-STM-...-C0{N}`), creates the `membership_billing_cycles` ledger record, and queues the next cycle's `STATEMENT_READY`, `EXPIRING_BENEFIT_7D` (`-7 days`), and `UPCOMING_AUTOPAY_3D` (`-3 days`) reminders.
2. **Real-Time Processor Webhook Listener (`POST /api/portal/me/memberships/webhook`):**
   - Processes asynchronous Square / Stripe subscription renewal events (`invoice.payment_succeeded` and `invoice.payment_failed`) with idempotency protection (`last_webhook_event_id`).
3. **Staff Manual Override Controls (`/ui/recenter-services.html`):**
   - Staff retain one-click manual buttons (`+ Next Statement Cycle`, `Run Next Monthly Billing & Statement Cycle`, and `Send Reminder Now`) for walk-in overrides, early renewals, or UAT testing.

### 5.3 Side-by-Side Comparison: Membership Cyclical Statements vs. Regular Clinical A/R Statements

Both statement tracks are stored in `patient_statements` so patients have a single unified statement center (`/portal/statements.html`) and staff have a single unified workbench (`/ui/cf.html?formType=statements_cf` and the Patient Chart's `💳 Memberships & Statements` tab):

| Feature / Rule | Track A: Membership Cyclical Statements (`statement_type = 'MEMBERSHIP_CYCLICAL'`) | Track B: Regular Clinical A/R Statements (`statement_type = 'STANDARD'`) |
| :--- | :--- | :--- |
| **Primary Handler** | [`ServiceCatalogRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/ServiceCatalogRoutes.script) & [`PortalMeRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/PortalMeRoutes.script) | [`StatementsRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/StatementsRoutes.script) & [`PaymentPlatformRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/PaymentPlatformRoutes.script) |
| **Statement Numbering** | `MEM-STM-{MEM_UUID_8}-C0{CYCLE}` (e.g., `MEM-STM-D38E2512-C01`) | `STM-{YYYYMMDD}-{SEQ}` (e.g., `STM-20261031-0042`) |
| **Billing Cadence** | Recurring monthly on the patient's chosen `billing_day_of_month` (`1st–28th`) | Monthly practice batch run (`POST /api/statements/generate`) or on-demand post-adjudication |
| **Charge & Payment Math** | `total_charges = monthly_fee`, `total_payments = monthly_fee`, `total_due = 0.00` (settled automatically via Card on File unless in dunning) | `total_due = SUM(claim_charges - insurance_paid - adjustments - patient_paid)` across open encounters |
| **Aging Buckets** | `aging_current = $0.00` (or `monthly_fee` if autopay declined) | Full 5-bucket aging calculated by `CURRENT_DATE - service_date`:<br>• `aging_current` (`0–30 days`)<br>• `aging_30` (`31–60 days`)<br>• `aging_60` (`61–90 days`)<br>• `aging_90` (`91–120 days`)<br>• `aging_120_plus` (`120+ days`) |
| **Statement Metadata** | `membership_id`, `billing_cycle_label`, `entitlement_summary` (JSONB of granted/expired credits, tox units, GL accounts), `reminder_stage`, `next_reminder_at` | Linked claim/service line itemization, insurance adjudication summary, and patient responsibility balance |
| **ASC 606 / GAAP GL Accounting** | **At Monthly Autopay Draft:**<br>`DR 1060` Cash — Square Clearing<br>`CR 2310` Deferred Rev — Oasis (`2320` Medical / `2330` Kalidy / `2340` Circle Muse Tox)<br>**At Service Redemption or Credit Expiration:**<br>`DR 2310–2340` Deferred Liability $\rightarrow$ `CR 4070–4300` Earned Revenue | **At Encounter / Claim Finalization:**<br>`DR 1100` Patient Accounts Receivable<br>`CR 4010` Earned Fee-for-Service Revenue<br>**At Patient Statement Payment:**<br>`DR 1060` Cash — Square Clearing $\rightarrow$ `CR 1100` Patient A/R |

---

## 6. Complete Implementation Steps & Code Reference

### Step 1: Database Schema & Migration (`V657` $\rightarrow$ `V658` $\rightarrow$ `V661` $\rightarrow$ `V662`)
1. **Membership Catalog, Enrollments & COA (`V657__recenter_services_memberships_and_coa.sql`):**
   - Creates `recenter_membership_plans` (26 tiers), `patient_memberships` (wallet balances & cadence dates), `recenter_revenue_model`, and the 103-account `acct_chart_of_accounts`.
2. **Cyclical Statements & Reminders (`V658__membership_cyclical_statements_and_reminders.sql`):**
   - Adds `membership_id`, `statement_type`, `billing_cycle_label`, `entitlement_summary`, `reminder_stage`, and `next_reminder_at` to `patient_statements`.
   - Creates `membership_billing_cycles` and `membership_reminders`.
3. **PCI Tokenization & Webhooks (`V661__portal_membership_pci_tokenization_and_webhooks.sql`):**
   - Adds `payment_gateway_customer_id`, `payment_token_id`, `processor_subscription_id`, `card_brand`, `card_last4`, `card_exp_month`, `card_exp_year`, `dunning_status`, `last_webhook_event_id`, and `sync_patient_payment_method_tokens` trigger.
4. **Preferred Billing Day (`1–28`) & Patient Chart Sync (`V662__membership_billing_day_scheduler_and_chart_sync.sql`):**
   - Adds `billing_day_of_month INTEGER NOT NULL DEFAULT 1 CHECK (billing_day_of_month BETWEEN 1 AND 28)` to `patient_memberships`.
   - Creates `calc_next_membership_billing_date(p_base_date DATE, p_billing_day INT, p_min_days INT DEFAULT 15) RETURNS DATE`.
   - Injects the `💳 Memberships & Statements` page (`membershipsAndStatements`) and `💳 Memberships` `contextPanels` badge into all `patient_chart_cf%` rows in `engine_configs` and `effective_engine_configs`.

### Step 2: Backend API Endpoints (`PortalMeRoutes.script`, `ServiceCatalogRoutes.script`, `StatementsRoutes.script`)
- **Patient Portal Endpoints (`PortalMeRoutes.script`):**
  - `GET /api/portal/me/memberships` — Returns active memberships (with `billingDayOfMonth` and `billingDayLabel`), saved cards, 26 available tiers, billing cycles, and reminders across all practices for the authenticated patient.
  - `POST /api/portal/me/memberships/enroll` — Enforces `PCI_VIOLATION` check, vaults tokenized card in `patient_payment_method`, inserts `patient_memberships` with `billing_day_of_month` and `next_billing_date = calc_next_membership_billing_date(CURRENT_DATE, ?, 15)`, creates Cycle #1 `patient_statements` (`MEM-STM-...-C01`) and `membership_billing_cycles`, and schedules `STATEMENT_READY` (Day 0), `EXPIRING_BENEFIT_7D` (`-7 days`), and `UPCOMING_AUTOPAY_3D` (`-3 days`).
  - `POST /api/portal/me/memberships/autopay` — Vaults a new card and/or updates `billingDayOfMonth` (`1–28`), recalculating `next_billing_date` and shifting pending `SCHEDULED` reminders.
  - `POST /api/portal/me/memberships/webhook` — Handles `invoice.payment_succeeded` and `invoice.payment_failed`.
  - `POST /api/portal/me/memberships/cancel` — Cancels active membership and stops future billing.
- **Staff & Automated Scheduler Endpoints (`ServiceCatalogRoutes.script`):**
  - `ensureMembershipSchedulerStarted()` — Runs `runDueMembershipCyclesAndReminders(conn, orgId)` every 15 minutes via daemon `ScheduledExecutorService`.
  - `GET / POST / PUT /api/patient-memberships` — Lists memberships (with cross-practice patient chart support when `?patientId={id}` is passed), enrolls walk-in patients with `billingDayOfMonth`, and executes `REDEEM_TOX`, `RECORD_LAMINATION`, and `UPDATE_BILLING_DAY`.
  - `GET / POST /api/membership-billing` — Returns cycle and reminder ledgers and supports `RUN_DUE_CYCLES_AND_REMINDERS`, `RUN_BILLING_CYCLE`, and `SEND_REMINDER`.
- **Regular A/R Statement Endpoints (`StatementsRoutes.script`):**
  - `GET /api/statements` — Returns both `MEMBERSHIP_CYCLICAL` and `STANDARD` A/R statements with 30/60/90/120+ aging buckets.
  - `GET /api/statements/preview` & `POST /api/statements/generate` — Calculates open claim balances and generates single or batch A/R statements.
  - `POST /api/statements/{id}/send` — Dispatches statements via `PORTAL_EMAIL_SMS`.

### Step 3: Frontend Portal, Staff Hub & Patient Chart Runtime
1. **Patient Portal (`jac2024/app/com/claimsprocessing/ui/public/portal/memberships.html` & `portal/statements.html`):**
   - Renders the teal Active Membership Hero Card (`Billed {billingDayLabel} • Next Renewal: {nextBillingDate}`), the 6 Entitlement Wallet meters, `#enrollBillingDaySelect` (`1st–28th`) in the Signup Modal, `#modalBillingDaySelect` + `📅 Save Billing Day` in the Payment Modal, and the Cyclical Statement History table.
2. **Staff Services & Memberships Hub (`jac2024/app/com/claimsprocessing/ui/public/recenter-services.html`):**
   - Includes `4. Billing Day (1st–28th)` (`#enrollBillingDay`) in the enrollment bar and displays `Billed: {billingDayLabel}` in the Active Patient Membership Ledgers table.
3. **Patient Chart Config & Runtime (`form-configs/patient-chart-default.json` & `js/cf-runtime.js`):**
   - Mounts `renderPatientChartMembershipWalletCard(pageId)` at the top of `membershipsAndStatements` and `aesthetic_profile`, providing clinicians and receptionists with the full 6-meter Entitlement Wallet card and inline `Monthly Billing Day (1st–28th)` editor right inside the Patient Chart.
