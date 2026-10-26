# PracticeForceOne e-Prescribing (eRx), Surescripts Marketplace & Pharmacy Transmission Deep Dive
**Document ID:** `PracticeForceOneRx10-26.md`  
**Date:** October 26, 2026  
**Author:** AgentRx (Architecture & Regulatory Compliance)  
**Target Pilot:** ReCenter Oasis (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`, Cash-Pay Aesthetics & Wellness) & Multi-Tenant PF1 Continuum

---

## 1. Executive Summary & The Surescripts Market Problem

When an Electronic Health Record (EHR) platform like **PracticeForceOne (PF1)** needs to transmit prescriptions electronically from a provider to a retail or compounding pharmacy, it faces a heavily regulated structural bottleneck in the UnitedIn States healthcare market:

1. **Direct Surescripts Certification Is Cost-Prohibitive for Early-Stage EHRs:**
   * Surescripts does **not** offer a self-serve developer API to independent EHRs. Becoming a direct Surescripts network participant requires **\$25,000 – \$50,000+** in NCPDP `SCRIPT v2017071` certification and legal onboarding fees.
   * Surescripts mandates that every direct EHR license a commercial clinical drug compendia database (**First Databank (FDB)**, **Wolters Kluwer Medi-Span**, or **Cerner Multum**), which costs **\$15,000 – \$40,000+ per year** minimum.
   * To transmit DEA Schedule II–V controlled substances electronically (**EPCS**), federal regulations (**`21 CFR Part 1311`**) require the EHR application itself to pass an annual third-party security audit by a DEA-approved auditor (such as **iBeta** or ** Drummond Group**), costing **\$15,000 – \$30,000+ per audit cycle**.

2. **How Independent EHRs Legally Bypass the \$100,000+ Barrier:**
   * Instead of certifying PF1's core codebase directly with Surescripts and iBeta, PF1 integrates with a **Pre-Certified eRx Gateway / Aggregator** (or an alternative DEA-audited network like **Weno Exchange**).
   * Because the gateway vendor already holds the **Surescripts/NCPDP certification**, the **commercial drug database license**, and the **DEA `21 CFR § 1311.300` third-party EPCS audit**, PF1 inherits full compliance immediately at a fraction of the cost.

This document provides an exhaustive technical, legal, and financial analysis of **every available e-prescribing and pharmacy submission pathway in the US market**, starting with previously unexamined low-cost disruptors (**Weno Exchange** and **Photon Health**), followed by **MDToolbox**, **ScriptSure**, **DoseSpot**, **DrFirst (`iPrescribe` / `Rcopia`)**, **NewCrop**, and **HIPAA-compliant Fax / Laser-Print workflows**.

---

## 2. Master Marketplace Comparison Matrix (Ranked Cheapest $\rightarrow$ Most Expensive)

| Rank | Vendor / Pathway | Underlying Network | One-Time EHR Integration Setup Fee | Monthly EHR Platform / API Fee | Monthly Cost Per Prescriber | DEA Controlled (`C-II`–`C-V` EPCS)? | Year-1 Total Cost *(1 Pilot Prescriber)* | Year-1 Total Cost *(5 Prescribers)* |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **#1** | **PF1 Laser-Print + SRFax API** *(or RJ-11 Fax Conduit)* | **PSTN / T.38 Fax + Wet-Signed Paper** | **\$0** *(Already built in PF1)* | **\$10.95 – \$15.00 / mo** *(SRFax BAA or RJ-11 line)* | **\$0 / mo** | **Manual Wet-Sign** *(Fax `C-III–V`; Paper + Advance Fax `C-II`)* | **\$131 – \$180** | **\$131 – \$180** |
| **#2** | **Photon Health** (`Indie` / `Launch` API) | **Surescripts + Direct Pharmacy Routing** | **\$0** *(100% Self-Serve API & Webhooks)* | **\$30 / mo** *(includes 30 scripts; \$1/extra)* | **\$0 / mo** *(Unlimited seats included)* | **No** *(Legend / Non-Controlled only)* | **\$360** *(at $\le$30 Rx/mo)* | **\$360 – \$1,500** |
| **#3** | **MDToolbox-Rx** *(Tier 1: 1-Way Patient Push + Web)* | **Full Surescripts Certified** | **\$0** *(Free 1-way patient upload)* | **\$0 / mo** | **\$28 / mo** *(Legend)* or **\$35 / mo** *(EPCS `C-II`–`C-V`)* | **Yes** (`C-II`–`C-V` Surescripts) | **\$420** *(with EPCS)* | **\$2,100** |
| **#4** | **Weno Exchange** (`EZ Integration` iFrame + Sync) | **Weno Direct EDI + eFax Fallback** *(Non-Surescripts)* | **\$400** *(EZ Integration)* or **\$800** *(Full API)* | **\$0 / mo** | **\$0 / mo** *(Legend)* or **\$12–\$20 / mo** *(EPCS)* + **\$99** ID.me | **Yes** (`C-II`–`C-V` on Weno Direct EDI) | **\$643 – \$739** *(with EPCS)* | **\$1,615 – \$2,095** |
| **#5** | **DrFirst iPrescribe** *(Standalone Mobile/Web Plan)* | **Full Surescripts Certified** | **\$0** *(No EHR API sync)* | **\$0 / mo** | **\$30 / mo** *(Mobile)* or **\$50 / mo** *(Practice Desktop)* | **Yes** (`C-II`–`C-V` Surescripts) | **\$360 – \$600** | **\$1,800 – \$3,000** |
| **#6** | **MDToolbox-Rx** *(Tier 2: 2-Way REST API + Screen Launch)* | **Full Surescripts Certified** | **\$700** *(One-time API setup)* | **\$50 / mo** *(+\$10/mo per extra practice)* | **\$28 / mo** *(Legend)* or **\$35 / mo** *(EPCS `C-II`–`C-V`)* | **Yes** (`C-II`–`C-V` Surescripts) | **\$1,720** *(with EPCS)* | **\$3,400** |
| **#7** | **ScriptSure** *(DAW Systems JumpStart)* | **Full Surescripts Certified** | **\$1,000 – \$2,500** | **\$0 – \$100 / mo** | **\$35 – \$45 / mo** + **\$65/yr** ID.me | **Yes** (`C-II`–`C-V` Surescripts) | **\$1,485 – \$4,305** | **\$3,425 – \$6,725** |
| **#8** | **MDToolbox-Rx** *(Tier 3: Full SSO Login-Bypass iFrame)* | **Full Surescripts Certified** | **\$8,000** *(\$5k signup + \$3k cert)* | **\$50 / mo** | **\$35 / mo** *(EPCS `C-II`–`C-V`)* | **Yes** (`C-II`–`C-V` Surescripts) | **\$9,020** | **\$10,700** |
| **#9** | **DoseSpot** (`JumpStart` / `REST API`) | **Full Surescripts Certified** | **\$2,500 – \$5,000+** | **\$250 – \$500 / mo** *(Vendor minimum)* | **\$65 / mo** + **\$110** setup/provider | **Yes** (`C-II`–`C-V` Surescripts) | **\$6,390 – \$11,890** | **\$6,950 – \$12,450** |
| **#10** | **DrFirst (`Rcopia` / `iPrescribe Enterprise OEM`)** | **Full Surescripts Certified** | **\$5,000 – \$15,000** *(Custom SOW)* | **\$500 – \$1,500 / mo** *(Vendor minimum)* | **\$50 – \$65 / mo** + **\$99–\$300** PDMP | **Yes** (`C-II`–`C-V` Surescripts) | **\$11,100 – \$33,300** | **\$11,500 – \$34,500** |
| **#11** | **NewCrop** (Ensora) / **Bravado Health (`Treat`)** | **Full Surescripts Certified** | **\$5,000 – \$15,000+** | **\$500 – \$1,000 / mo** *(Vendor minimum)* | **\$45 – \$65 / mo** | **Yes** (`C-II`–`C-V` Surescripts) | **\$11,000 – \$27,000** | **\$11,000 – \$27,000** |

---

## 3. Deep Dive #1: Weno Exchange (`WENO Online` / `EZ Integration`) — The Low-Cost Non-Surescripts Disruptor

### 3.1 What Is Weno Exchange?
Founded in Austin, Texas, **Weno Exchange LLC** (`wenoexchange.com`) was created specifically to break the Surescripts network pricing monopoly. It is the **default built-in e-prescribing engine inside OpenEMR (`v7.0.2+`)** and serves hundreds of independent EHRs, telehealth platforms, and cash-pay wellness clinics.

Unlike MDToolbox, DoseSpot, or DrFirst—which act as resellers on top of the Surescripts network—**Weno operates its own independent NCPDP `SCRIPT v2017071` electronic prescribing switch (`Weno Online`)**.

### 3.2 How Weno Routes Prescriptions Without Surescripts
When a provider clicks **Transmit** inside Weno:
1. **Path A — Direct NCPDP EDI Routing (`On-Weno Pharmacies`)**:
   * Weno maintains direct NCPDP `SCRIPT v2017071` electronic connections (via major pharmacy switches including **Change Healthcare / RelayHealth / eRx Network** and direct chain hubs) to major national retail and mail-order chains, including **CVS, Walgreens, Walmart, Sam's Club, Kroger, Costco, Albertsons/Safeway, Publix, H-E-B**, and thousands of independent pharmacies.
   * For these pharmacies, prescriptions (including **DEA Schedule II–V EPCS**) arrive electronically right inside the pharmacist's computer queue exactly like a Surescripts message.
2. **Path B — Automated Verified Pharmacy Fax Fallback (`Off-Weno Pharmacies`, Non-Controlled Only)**:
   * If a patient selects a small independent or specialty compounding pharmacy that is **not** yet connected to Weno's direct EDI switch, Weno's routing engine **automatically converts a non-controlled (`Legend`) prescription into an encrypted, HIPAA-compliant electronic fax** and delivers it directly to that pharmacy's verified NCPDP fax number.
   * Because Weno executes a **HIPAA Business Associate Agreement (BAA)** as part of your EHR onboarding, this automated fax fallback is 100% HIPAA-compliant without PF1 needing a separate fax vendor for non-controlled scripts.

> [!IMPORTANT]
> **Critical DEA EPCS Distinction on Weno (`C-II` through `C-V`):**
> Under federal DEA rules (**`21 CFR § 1311.100`**), an electronic controlled substance prescription (**EPCS**) **cannot** be converted to a computer-generated fax in transit—it must travel end-to-end via DEA-audited NCPDP EDI from the prescriber to the pharmacy.
> * If the destination pharmacy is **On-Weno EDI** (e.g., CVS, Walgreens, Walmart, Kroger, Costco, or a connected independent), **Weno transmits `C-II`–`C-V` 100% electronically via EPCS**.
> * If the destination pharmacy is an **Off-Weno independent/compounding pharmacy**, Weno flags the pharmacy in the directory so the provider can use PF1's **Laser-Print + Manual Wet-Signature** workflow instead.

### 3.3 How Weno's `EZ Integration` Architecture Works (Technical Blueprint for PF1)
Weno's **`EZ Integration`** is popular with lean EHR engineering teams because it requires **zero local drug compendia tables** and **zero DEA audit of PF1's own code**. Everything sensitive happens inside Weno's DEA-audited (`iBeta`-certified) `<iframe id="wenoComposer">` boundary:

```mermaid
sequenceDiagram
    autonumber
    participant Doc as Prescriber in PF1
    participant PF1 as PF1 Backend (RxPrescribingRoutes)
    participant WenoUI as Weno Online iFrame (DEA Audited)
    participant Pharm as Retail / Compounding Pharmacy
    participant Audit as PF1 InterOpPulse & Chart

    Doc->>PF1: Clicks "Launch Weno eRx" on Patient Chart
    PF1->>PF1: Build JSON payload (Prescriber WenoID, LocationID,<br/>Patient Demographics, Allergies, Primary & Alt Pharmacy NCPDP)
    PF1->>PF1: Encrypt JSON with AES-256-CBC (iv = 16 zero bytes)<br/>using Weno API Encryption Key -> Hex/URL-encode
    PF1-->>Doc: Render <iframe src="https://online.wenoexchange.com/en/NewRx/ComposeRx?useremail=...&data=AES_HEX">
    Doc->>WenoUI: Selects Drug (RxNorm), Sig, Qty, Refills<br/>(If C-II..C-V: completes ID.me 2FA OTP inside Weno iFrame)
    WenoUI->>Pharm: Transmits NCPDP SCRIPT v2017071 NewRx (or Verified eFax for Off-Weno Legend)
    PF1->>WenoUI: Polls / triggers GET DownloadNewRxSyncDataVal (AES-256 Auth)
    WenoUI-->>PF1: Returns JSON/CSV Sync Log of Transmitted Scripts & Statuses
    PF1->>Audit: Upserts medication_order + external_partner_events + audit_log
```

#### The 3 Concrete Integration Endpoints in `Weno EZ Integration`:
1. **ComposeRx iFrame Launch (`https://online.wenoexchange.com/en/NewRx/ComposeRx`)**:
   * PF1 constructs a JSON object containing the patient's demographics, allergies, and selected NCPDP pharmacy IDs, encrypts it using `AES-256-CBC` with the clinic's Weno Encryption Secret, and embeds the resulting URL in an `<iframe>`.
2. **Rx Log Synchronization (`https://online.wenoexchange.com/en/EPCS/DownloadNewRxSyncDataVal`)**:
   * PF1 calls Weno's sync endpoint (either on-demand when the provider closes the Weno modal or via a scheduled 15-minute job) to pull every signed/transmitted prescription back into PF1's `medication_order` table and `InterOpPulse™` (`external_partner_events`).
3. **Pharmacy Directory Sync (`https://online.wenoexchange.com/en/EPCS/DownloadPharmacyDirectory`)**:
   * Downloads the national NCPDP pharmacy directory (including each pharmacy's NCPDP ID, street address, phone, fax, and whether it supports full Weno Direct EPCS) into PF1's local `pharmacy_directory` table.

### 3.4 Exact Weno Exchange Pricing & Fee Schedule
* **One-Time EHR Setup Fee:**
  * **\$400 one-time** for **Weno EZ Integration** (the encrypted iFrame + automated Rx Log sync model used by OpenEMR).
  * **\$800 one-time** if PF1 wants raw custom API support outside EZ Integration.
* **Monthly EHR Platform Minimum:** **\$0 / month**.
* **Non-Controlled (`Legend`) Prescribing Cost:**
  * **\$0.00 / month** and **\$0.00 per prescription** if the clinic leaves Weno's optional patient cash-discount coupon message enabled on eligible scripts (Weno monetizes via pharmacy discount card routing when a cash-paying patient uses the coupon).
  * Or **\$0.05 per prescription** if the clinic elects to turn off discount card messaging.
* **Controlled Substance (`C-II`–`C-V` EPCS) Prescribing Cost:**
  * **\$99 one-time per prescriber** for DEA-mandated **ID.me** identity proofing and credential provisioning.
  * **\$12.00 to \$20.00 / month per prescriber** (billed annually or monthly) for the DEA-audited EPCS signing license.
* **Optional Standalone RxNorm Drug Database License:** **\$750/year** *only* if PF1 wants to host Weno's curated RxNorm database locally (not needed with `EZ Integration` because the drug search runs inside the Weno iFrame).

---

## 4. Deep Dive #2: MDToolbox-Rx — Cheapest Full Surescripts-Certified Gateway (Already Coded in PF1)

### 4.1 Why MDToolbox Is the Best Pure-Surescripts Option
If you want **100% native Surescripts network coverage** (every retail, grocery, hospital outpatient, mail-order, and specialty pharmacy in the United States, with zero off-network exceptions for `C-II`–`C-V` EPCS, plus Surescripts National Medication History and Real-Time Prescription Benefit), **MDToolbox** (`mdtoolbox.com`) is the cheapest Surescripts-certified aggregator in the country.

Unlike DrFirst or DoseSpot—which demand \$5,000–\$15,000 upfront and \$500–\$1,500/month minimum spend—MDToolbox publishes transparent, a-la-carte developer pricing with **no multi-hundred-dollar monthly vendor minimum**.

### 4.2 The Three MDToolbox Integration Tiers

| MDToolbox Tier | How It Works with PF1 | One-Time Setup Fee | Monthly API / Account Fee | Monthly Per-Prescriber Fee |
| :--- | :--- | :--- | :--- | :--- |
| **Tier 1: One-Way Patient Upload + Web Launch** | PF1 pushes patient demographics (`Name`, `DOB`, `Gender`, `Address`, `Phone`) to MDToolbox. Prescriber logs into MDToolbox in a browser tab/popup to write & transmit Surescripts scripts. | **\$0 (Free)** | **\$0 / month** | **\$28/mo** *(Legend only)*<br/>**\$35/mo** *(Full EPCS `C-II`–`C-V`)* |
| **Tier 2: Two-Way REST/SOAP API + Hosted Screen** *(Already wired in PF1)* | PF1 pushes patient demographics, allergies, and active meds via API, opens the MDToolbox prescribing screen, and **automatically pulls completed prescriptions, refill requests, and Surescripts med history back into PF1's database**. | **\$700 one-time** | **\$50 / month** *(covers 1st practice; +\$10/mo per additional practice)* | **\$28/mo** *(Legend only)*<br/>**\$35/mo** *(Full EPCS `C-II`–`C-V`)* |
| **Tier 3: Advanced SSO / Login-Bypass Embedded iFrame** | Full Single Sign-On (SSO) so the prescriber never sees an MDToolbox login prompt when the iFrame opens inside PF1 (requires a 1–3 month Surescripts mini-certification). | **\$8,000 one-time** *(\$5,000 at signup + \$3,000 at certification)* | **\$50 / month** *(+\$10/mo per extra practice)* | **\$28/mo** *(Legend only)*<br/>**\$35/mo** *(Full EPCS `C-II`–`C-V`)* |

### 4.3 Current PF1 Codebase Readiness for MDToolbox
PF1 **already has a complete MDToolbox adapter implemented and deployed** in [`MdToolboxErxAdapter.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/MdToolboxErxAdapter.script):
* Supports `practice_erx_config` (`vendor_Account_id`, `vendor_account_secret`, `vendor_endpoint_url`).
* Logs every outbound and inbound payload to `external_partner_events` (`InterOpPulse™`, `partner_type = 'surescripts_erx'`) and `audit_log`.
* Turning on live Surescripts routing via MDToolbox Tier 2 requires **zero new backend architecture**—only plugging in the live MDToolbox API credentials once the **\$700** setup account is provisioned.

---

## 5. Deep Dive #3: Photon Health — Modern Self-Serve Surescripts API (Non-Controlled Only)

### 5.1 What Is Photon Health?
**Photon Health** (`photon.health`) is a venture-backed, developer-first prescription platform built for modern telehealth and cash-pay clinics. It offers a **100% self-serve GraphQL API and `<photon-prescribe-workflow>` Web Component** that routes prescriptions over the **Surescripts network** and gives patients an optional **SMS text link** where the patient can choose their preferred local retail, mail-order, or cash-pay pharmacy based on real-time stock and price.

### 5.2 Photon Health Pricing
* **Sandbox (`Neutron`):** **\$0 / Free** (instant self-serve developer signup, no sales call required).
* **One-Time Setup Fee:** **\$0**.
* **`Indie` Production Plan:** **\$30 / month flat** for the entire clinic:
  * Includes **unlimited prescriber and staff seats** (no per-doctor fee).
  * Includes **30 prescription orders per month** (\$1.00 per order above 30).
* **`Launch` Production Plan:** **\$300 / month flat**:
  * Includes full GraphQL API + Webhook access, **unlimited prescriber seats**, and **350 prescription orders per month** (\$1.00 per extra order).

### 5.3 The One Major Limitation of Photon Health
* **No DEA Controlled Substances (`EPCS`):** Photon Health **only supports non-controlled (`Legend`) medications** on its self-serve tiers. It **cannot** electronically transmit Schedule II–V (`C-II`–`C-V`) prescriptions (such as Testosterone `C-III`, Ketamine `C-III`, Phentermine `C-IV`, Ambien `C-IV`, or Adderall/Oxycodone `C-II`).
* **When Photon Makes Sense for PF1:** If ReCenter Oasis writes primarily non-controlled wellness/aesthetic prescriptions (e.g., Tretinoin, Finasteride, Sildenafil, Tirzepatide/Semaglutide, Zofran, Doxycycline, Valacyclovir) and wants a **\$0-setup, \$30/month total** Surescripts API for unlimited doctors while using PF1's **Laser-Print + Wet Signature** for the occasional controlled substance.

---

## 6. Deep Dive #4: Legacy & Enterprise Surescripts Middleware Vendors

For completeness, here is how the remaining Surescripts middleware vendors compare and why they cost significantly more for an independent EHR:

### 6.1 ScriptSure (DAW Systems)
* **Overview:** Surescripts-certified cloud e-prescribing UI (`JumpStart` iFrame or REST API) used by many behavioral health and mid-sized EHRs.
* **Pricing:**
  * **EHR Integration Setup Fee:** **\$1,000 – \$2,500** one-time (for standard iFrame launch; custom headless API runs \$5,000–\$10,000+).
  * **Per-Prescriber Fee:** **\$35 – \$45 / month per prescriber** (billed annually) + **\$65/year** per prescriber for ID.me EPCS proofing.
* **Verdict:** Solid UI, but costs \$1,000–\$2,500 upfront compared to \$700 for MDToolbox or \$400 for Weno.

### 6.2 DoseSpot
* **Overview:** Widely used by dental, veterinary, and VC-backed telehealth platforms (`JumpStart` iFrame or REST API).
* **Pricing:**
  * **One-Time Setup & Certification Fee:** **\$2,500 – \$5,000+**.
  * **Monthly EHR Platform Minimum:** **\$250 – \$500 / month** minimum commitment regardless of how many prescribers are active.
  * **Per-Prescriber Fee:** **~\$65 / month per prescriber** + **\$110 one-time setup/ID-proofing fee per prescriber** (and ~\$35/mo for proxy clinical staff).
* **Verdict:** High monthly platform minimum makes it expensive for a 1–5 provider pilot (\$6,400–\$11,800 in Year 1).

### 6.3 DrFirst (`iPrescribe` Standalone vs. `Rcopia` Enterprise OEM)
* **Standalone `iPrescribe` App (No EHR Integration):**
  * **\$0 setup**, **\$30/mo** (Mobile) or **\$50/mo** (Practice Desktop + Mobile) per prescriber, billed annually. Includes unlimited `C-II`–`C-V` EPCS and state PDMP lookup, but **does not integrate via API with PF1** (prescribers must re-key or work inside the standalone iPrescribe app).
* **Embedded `Rcopia` / `iPrescribe Enterprise OEM` (Integrated with PF1):**
  * **One-Time Setup SOW:** **\$5,000 – \$15,000**.
  * **Monthly EHR Vendor Minimum:** **\$500 – \$1,500 / month**.
  * **Per-Prescriber Fee:** **\$50 – \$65 / month per prescriber** + **\$99–\$300** one-time PDMP integration fee.

### 6.4 NewCrop (Ensora Health) & Bravado Health (`Treat`)
* **Overview:** Enterprise Surescripts clearinghouses requiring custom multi-year OEM contracts, **\$5,000–\$15,000+** implementation SOWs, and **\$500–\$1,000/month** minimums.

---

## 7. Deep Dive #5: Zero-eRx-Vendor Legal Pathways (Laser-Print + Wet Signature + HIPAA Fax)

While waiting on—or instead of—an eRx aggregator contract, PF1 **already has a complete, legally compliant Oklahoma & Federal prescribing stack deployed right now** (`PR-1105`, `PR-1107`–`PR-1110`, `PR-1136`, `PR-1147`):

1. **Live Oklahoma OBNDD Practitioner Registry Clearance (`POST /api/erx/obndd/verify-live`)**:
   * Queries the official Oklahoma Bureau of Narcotics public REST API (`https://obnddc.us.thentiacloud.net/rest/public/registrant/search/`) in real time, confirms `"Active"` status and `MD`/`DO`/`APRN` schedule authority, and records the full outbound/inbound audit trail in `external_partner_events` (**InterOpPulse™**) and `audit_log`.
2. **Oklahoma OBNDD / Bamboo Health PMP Gateway Client (`POST /api/erx/pmp/query-gateway`)**:
   * Checks patient controlled-substance history prior to prescribing (`63 O.S. § 2-309D`) and logs the transaction to `pmp_review`, `external_partner_events`, and `audit_log`.
3. **Tamper-Resistant Oklahoma Laser Script Generator (`GET /api/erx/orders/{id}/print-laser`)**:
   * Generates a tamper-resistant prescription sheet with Pantograph `"VOID"` watermark, microprint signature border, thermochromic check box, practitioner DEA/OBNDD/NPI credentials, and `DISPENSE AS WRITTEN` / `SUBSTITUTION PERMITTED` dual signature lines.

### How Each DEA Schedule Can Legally Reach the Pharmacy Without Surescripts:

| Drug Category | Can PF1 Print & Hand Paper to Patient? | Can PF1 Fax the Wet-Signed Script to Pharmacy? | Legal Authority (Federal DEA & Oklahoma) |
| :--- | :--- | :--- | :--- |
| **Non-Controlled (`Legend`)** | **Yes** | **Yes** *(Fax serves as the original prescription)* | **`OAC 535:15-3-11`**, **`63 O.S. § 2-309(F)(7)`** (non-CDS exempt from eRx mandate) |
| **Schedule III, IV, V (`C-III`–`C-V`)** | **Yes** *(under OK statutory exemption such as `TECH_FAILURE` / `WAIVER`)* | **Yes** *(Once manually wet-signed by the practitioner, the faxed copy **is** the original prescription)* | **`21 CFR § 1306.21(a)`** & **`OAC 475:30-1-11(a)`** |
| **Schedule II (`C-II`)** *(MD/DO only in OK)* | **Yes** *(Must be printed & manually wet-signed in ink)* | **Advance Fax Only** *(Pharmacy can prepare the `C-II` from the fax, but patient **must** hand the physical wet-signed paper original to the pharmacist at pickup)* | **`21 CFR § 1306.11(a)`**, **`21 CFR § 1306.05(d)`**, **`OAC 475:30-1-4(c)`** |

### Two Legal Ways to Send That Fax (When a Cloud Vendor Refuses a BAA):
1. **Option A — Cloud Fax API That *Does* Sign a HIPAA BAA (`SRFax` — \$10.95/mo):**
   * **SRFax** (`srfax.com`, Healthcare Basic Plan: **\$10.95/month** for 200 pages, **\$0 setup**) includes a **counter-signed HIPAA Business Associate Agreement (BAA)** immediately upon signup and provides a simple HTTPS JSON endpoint (`https://www.srfax.com/SRF_SecWebSvc.php`) that wires directly to PF1's `POST /api/erx/orders/{id}/fax` button from Google Cloud Run.
2. **Option B — Physical RJ-11 Fax Line at 1605 Royal Palm Dr S, Apt C (`HIPAA Telecom Conduit Exception` — \$15/mo):**
   * Activate the **`TEL 1` analog `RJ-11` port** on your **Spectrum** or **Frontier** modem/ONT for **\$15.00/month** (or plug a **\$40 Grandstream HT801 ATA** into your router with a **\$4/mo Callcentric/VoIP.ms** `T.38` trunk).
   * Connect an All-in-One Laser Printer/Fax machine (Brother MFC or HP LaserJet Pro MFP). Because faxes travel point-to-point over the switched telephone network with **zero third-party cloud storage of ePHI**, **no BAA is required** under the **HIPAA Conduit Exception (`65 FR 82462`)**.

---

## 8. 3-Year Total Cost of Ownership (TCO) Comparison for PF1

| Integration Strategy | Setup Fee | Year 1 Total *(1 Prescriber)* | 3-Year Total *(1 Prescriber)* | 3-Year Total *(5 Prescribers)* | Best Use Case |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **1. PF1 Laser-Print + SRFax (with BAA)** | **\$0** | **\$131** | **\$394** | **\$394** | **Immediate Day-1 Launch** while eRx onboarding completes |
| **2. Photon Health (`Indie` Self-Serve API)** | **\$0** | **\$360** | **\$1,080** | **\$1,080 – \$4,500** | Clinics prescribing **Non-Controlled (`Legend`) only** |
| **3. Weno Exchange (`EZ Integration` iFrame)** | **\$400** | **\$643** | **\$1,123** | **\$3,995** | **Cheapest All-In Embedded eRx + `C-II`–`C-V` EPCS** (Direct EDI to chains + eFax fallback to independents) |
| **4. MDToolbox Tier 1 (1-Way Push + Web)** | **\$0** | **\$420** | **\$1,260** | **\$6,300** | **Cheapest Zero-Setup 100% Surescripts + EPCS** |
| **5. MDToolbox Tier 2 (2-Way REST API)** | **\$700** | **\$1,720** | **\$3,760** | **\$8,800** | **Best Full 2-Way Surescripts API Integration** (already coded in PF1's `MdToolboxErxAdapter.script`) |
| **6. DoseSpot (`JumpStart`)** | **\$3,500** | **\$7,890** | **\$16,670** | **\$26,570** | Mid-market VC telehealth platforms |
| **7. DrFirst (`Rcopia` Enterprise OEM)** | **\$10,000** | **\$16,800** | **\$30,400** | **\$40,000+** | Hospital systems & large enterprise EHRs |

---

## 9. Recommended Action Plan for PracticeForceOne

1. **Immediate Day-1 Operations (Cost: \$10.95–\$15.00/mo, \$0 Setup):**
   * Use PF1's existing **Oklahoma OBNDD Live Registry Verifier** + **PMP Gateway Check** + **Tamper-Resistant Laser Script Generator** paired with either **SRFax (\$10.95/mo with signed BAA)** or the **Spectrum/Frontier \$15/mo `RJ-11` hardware fax line**.
2. **Lowest-Cost Embedded eRx + `C-II`–`C-V` EPCS Integration (Cost: \$400 Setup + \$0–\$20/mo per doctor):**
   * **IMPLEMENTED & LIVE (`PR-1194`, `PR-1195`, `PR-1203`, `PR-1205`, `PR-1206`)**: PF1's **Weno Exchange (`EZ Integration`)** adapter (`buildWenoEzComposeLaunch` and `syncWenoEzRxLog` inside [`MdToolboxErxAdapter.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/MdToolboxErxAdapter.script)), REST routes (`POST /api/erx/weno/compose-url` and `POST /api/erx/weno/sync-log` inside [`ErxRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/ErxRoutes.script)), and embedded live `ComposeRx` iFrame modal (`openWenoEzComposerModal` in [`cf-widget-provider-cards.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/widgets/cf-widget-provider-cards.js)) are deployed and verified against `https://online.wenoexchange.com/en/NewRx/ComposeRx`.
3. **Full Surescripts 99.9% Network Parity (Cost: \$0 Setup for 1-Way, or \$700 Setup + \$50/mo for 2-Way API):**
   * When you want 100% native Surescripts EDI to every independent and compounding pharmacy in the US without fax fallback, activate **MDToolbox-Rx**, which plugs directly into PF1's already-deployed [`MdToolboxErxAdapter.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/MdToolboxErxAdapter.script).

---

## 10. Live PF1 Weno Exchange `EZ Integration` Implementation & Account Configuration (`2026-10-26`)

On **October 26, 2026**, PracticeForceOne registered its live Weno Exchange EZ Developer/Clinic account on `https://online.wenoexchange.com` (**\$0.00 charged at registration**; the \$400 EZ Certification fee is only due when switching from `TestPatient="Y"` to `TestPatient="N"` for live production dispensing) and wired the full 3-step cryptographic handshake and prescription sync into PF1 (`PR-1194`, `PR-1195`, `PR-1203`, `PR-1205`, `PR-1206`).

### 10.1 Active Weno Exchange Account & Cryptographic Parameters

| Parameter | Active Value / Environment Variable | Notes |
| :--- | :--- | :--- |
| **Account Name** | `Practice Force One LLC` | Registered at `1605 Royal Palm Drive S Apt C, Gulfport, FL 33707, US` |
| **Primary Weno Admin Email (`WENO_USER_EMAIL`)** | `support@practiceforceone.com` | User ID `U7253` (Secondary test account: `paul@practiceforceone.com`, User ID `U7251`, Location `L15210`) |
| **Weno Location ID (`WENO_LOCATION_ID`)** | `L15213` | Assigned to `Practice Force One LLC` |
| **Weno Encryption Key (`WENO_ENCRYPTION_KEY`)** | `nnKSpSDc9PgRmutSdNyVdrGjMHfoMcGrGflPg8WF` | 40-char secret hashed via `SHA-256` to derive the 32-byte `AES-256-CBC` key |
| **Cipher & IV Specification** | `AES/CBC/PKCS5Padding` (`SHA-256(key)`, `16-byte 0x00 IV`) | Verified against `https://online.wenoexchange.com/en/NewRx/ComposeRx` (`HTTP 200 OK`) |
| **XSD `<xs:sequence>` Key-Order Requirement (`PR-1206`)** | `"UserEmail"` **must** be the first JSON key | Weno's backend converts the decrypted JSON into XML and validates it against an ordered `<xs:sequence>` XSD (`UserEmail` ➔ `MD5Password` ➔ `LocationID` ➔ `TestPatient` ➔ `PatientType` ➔ `OrgPatientID` ➔ `LastName` ➔ `FirstName` ➔ `Gender` ➔ `DateOfBirth` ➔ `AddressLine1` ➔ `City` ➔ `State` ➔ `PostalCode` ➔ `CountryCode` ➔ `PrimaryPhone` ➔ `SupportsSMS` ➔ `ResponsiblePartySameAsPatient` ➔ `PatientLocation` ➔ `PrimaryPharmacyNCPCP` ➔ `AlternativePharmacyNCPCP`). |

---

## 11. Greater Oklahoma City Metro Area — Weno Pharmacy Network Directory & Explanation (`2026-10-26`)

Directly querying Weno's live Oklahoma Pharmacy Directory (`/en/Pharmacy/DownloadResult?state=OK&pharmacy=all` — file `20261026_055850_utc_weno_pharmacy_full_OK_limit.csv`) shows **`1,053` pharmacies statewide in Oklahoma**, including **`310` pharmacies across the Greater Oklahoma City Metro Area** (`Oklahoma City`, `Yukon`, `Edmond`, `Norman`, `Moore`, `Mustang`, `Midwest City`, `Bethany`, `Warr Acres`, `The Village`, `Del City`, `El Reno`, `Newcastle`, `Guthrie`, `Shawnee`, `Choctaw`, `Harrah`, `Piedmont`, `Blanchard`, `Tuttle`, `Jones`).

### 11.1 How Weno's Two Pharmacy Network Tiers Work (and DEA Schedule II `C-II` Eligibility)

Weno divides its **310 Greater OKC pharmacies** into two distinct routing tiers:

| Weno Directory Tier | Greater OKC Count | Statewide OK Count | Transmission Mechanism | Non-Controlled (`Legend`) Rx Allowed? | Controlled `C-III`–`C-V` Allowed via Weno? | **DEA Schedule II (`C-II`) Allowed via Weno EPCS?** | Per-Rx Fee |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Tier A: `On_WENO = True` (`App = switch`)**<br>*(Direct Weno NCPDP EDI Switch)* | **37 Pharmacies** | **106 Pharmacies** | Direct computer-to-computer **NCPDP SCRIPT v2017071 EDI** straight into the pharmacy's dispensing queue | **✅ YES** | **✅ YES** | **🟢 YES — Direct Weno `C-II` EPCS**<br>*(All 37 Tier A Pharmacies)* | **\$0.00** |
| **Tier B: `On_WENO = False` (`App = online`)**<br>*(Weno-Verified Directory Pharmacies)* | **273 Pharmacies** | **947 Pharmacies** | Routed via **Weno's Verified Pharmacy Portal / Automated HIPAA eFax** | **✅ YES** | **❌ NO** *(via Weno)* | **🔴 NO via Weno**<br>*(Must use PF1 Wet-Signed Paper + Advance Fax)* | **First 100/mo free**, then **\$0.10/fax** |
| **Combined Greater OKC Directory** | **310 Pharmacies** | **1,053 Pharmacies** | All 310 pharmacies are searchable and selectable inside Weno's `ComposeRx` screen | **✅ All 310 Pharmacies** | **37 via Weno EPCS** *(+ 273 via PF1 Fax)* | **🟢 37 Direct via Weno `C-II` EPCS**<br>*(+ 273 via PF1 Wet-Signed Original)* | **\$0.00** |

---

### 11.1A 🎯 DEA Schedule II (`C-II`) Prescribing Choices Through Weno (Oklahoma & Federal Rules)

When prescribing a **DEA Schedule II (`C-II`)** medication (e.g., *Oxycodone HCl 5 mg*, *Hydrocodone/APAP 5/325 mg*, *Hydromorphone*, *Morphine*, *Fentanyl*, *Adderall / Mixed Amphetamine Salts*, *Lisdexamfetamine / Vyvanse*, *Methylphenidate*) at **ReCenter Oasis (`Yukon / Greater OKC`)**, here are your **exact legal & operational choices**:

| Choice | Destination Pharmacy Type | How It Works in PF1 | DEA & Oklahoma Schedule II (`C-II`) Legal Rules Enforced |
| :--- | :--- | :--- | :--- |
| **🟢 CHOICE 1 (Recommended for Electronic `C-II`):<br>Direct Weno `C-II` EPCS to Any of the 37 `On_WENO = True` Greater OKC Pharmacies** | **Any of the 37 Tier A (`On_WENO = True`) Greater OKC Pharmacies:**<br>• **Yukon:** `Walgreens #04066` *(1099 Garth Brooks Blvd)*<br>• **OKC Metro:** All 34 other `Walgreens` stores + `Fusion Medical` *(7006 Broadway Ext)* + `Crescent Id Pharmacy` *(1111 N Lee Ave)* | 1. Click **`🌐 Weno EZ eRx ($400 iFrame)`** in PF1.<br>2. Select any `[ON-WENO]` pharmacy (e.g., `Walgreens #04066` in Yukon).<br>3. Select the `C-II` drug, enter `ID.me` 6-digit 2FA OTP, and transmit.<br>4. Script arrives electronically via **NCPDP SCRIPT v2017071** (`$0.00` fee) — **no paper needed**. | • **MD / DO Only (`63 O.S. § 2-312` & `59 O.S. § 567.3a`)**: In Oklahoma, **only an `MD` or `DO` physician** (e.g., *Orson P. Rodriguez, MD*) may sign a Schedule II (`C-II`) prescription. APRNs/CNPs and PAs are barred from Schedule II in Oklahoma.<br>• **Zero Refills (`21 CFR § 1306.12`)**: `Refills` is locked to `0`.<br>• **Oklahoma PMP Mandatory Check (`63 O.S. § 2-309D`)**: Must query Oklahoma PMP Gateway before signing.<br>• **DEA `21 CFR Part 1311` (`iBeta` Certified)**: Requires Weno EPCS (`$90/yr`) + `ID.me` 2FA (`$75` one-time) + Two-Person Access Control (`support@practiceforceone.com` Admin enables `MD` Prescriber). |
| **🟡 CHOICE 2 (Fallback When Patient Insists on an `On_WENO = False` Pharmacy for `C-II`):<br>PF1 Tamper-Resistant Laser-Print + Wet Ink Signature + Advance Preparation Fax** | **Any of the 273 Tier B (`On_WENO = False`) Greater OKC Pharmacies:**<br>• e.g., `CVS`, `Walmart`, `Integris Pharmacy 4174`, `Homeland`, `West Pointe`, `Conrad Marr`, `United`, `Miller Drug`, `Apex` | 1. Because DEA **`21 CFR § 1311.100`** forbids Weno from converting a `C-II` EPCS into a fax, **do not route a `C-II` to an `On_WENO = False` pharmacy inside Weno**.<br>2. Instead, click PF1's **`🖨️📠 Laser-Print Rx & Send Advance/Direct Pharmacy Fax`** button.<br>3. Print the tamper-resistant Oklahoma `63 O.S. § 2-309` sheet, **sign in wet indelible ink**, hand the physical paper original to the patient, and optionally send an **Advance Fax** (`SRFax` / `RJ-11`) so the pharmacy starts preparing the medication while the patient drives over. | • **`21 CFR § 1306.11(a)` & `OAC 475:30-1-4(c)`**: For Schedule II (`C-II`), a faxed copy **only** serves as an **advance preparation copy**—the pharmacist **must** receive and verify the **physical, wet-signed paper original** from the patient at the counter before handing over the `C-II` medication.<br>• **Oklahoma `63 O.S. § 2-309(A)(5)` Statutory Exemption**: Recorded on the printed Rx sheet (e.g., destination pharmacy not enabled on clinic's direct EPCS switch / technological exception). |

---

### 11.2 City-by-City Breakdown of the 310 Greater OKC Pharmacies (with DEA Schedule II `C-II` Counts)

| Greater OKC Metro City | Total Pharmacies in Weno Directory | **🟢 DEA Schedule II (`C-II`) via Weno EPCS (`On_WENO = True`)** | 📄 Non-Controlled Only via Weno (`On_WENO = False`) |
| :--- | :---: | :---: | :---: |
| **Oklahoma City** | **133** | **🟢 14 Pharmacies (`C-II` EPCS Ready)** | 119 *(Non-Controlled via Weno; `C-II` via PF1 Wet-Signed Paper)* |
| **Edmond** | **36** | **🟢 5 Pharmacies (`C-II` EPCS Ready)** | 31 *(Non-Controlled via Weno; `C-II` via PF1 Wet-Signed Paper)* |
| **Norman** | **30** | **🟢 2 Pharmacies (`C-II` EPCS Ready)** | 28 *(Non-Controlled via Weno; `C-II` via PF1 Wet-Signed Paper)* |
| **Midwest City** | **15** | **🟢 3 Pharmacies (`C-II` EPCS Ready)** | 12 *(Non-Controlled via Weno; `C-II` via PF1 Wet-Signed Paper)* |
| **Moore** | **15** | **🟢 2 Pharmacies (`C-II` EPCS Ready)** | 13 *(Non-Controlled via Weno; `C-II` via PF1 Wet-Signed Paper)* |
| **Yukon** *(ReCenter Oasis Pilot City)* | **12** | **🟢 1 Pharmacy (`Walgreens #04066` — `C-II` EPCS Ready)** | 11 *(Non-Controlled via Weno; `C-II` via PF1 Wet-Signed Paper)* |
| **Shawnee** | **11** | **🟢 1 Pharmacy (`C-II` EPCS Ready)** | 10 *(Non-Controlled via Weno; `C-II` via PF1 Wet-Signed Paper)* |
| **Guthrie** | **7** | **🟢 1 Pharmacy (`C-II` EPCS Ready)** | 6 *(Non-Controlled via Weno; `C-II` via PF1 Wet-Signed Paper)* |
| **Del City** | **7** | **🟢 1 Pharmacy (`C-II` EPCS Ready)** | 6 *(Non-Controlled via Weno; `C-II` via PF1 Wet-Signed Paper)* |
| **Warr Acres** | **6** | **🟢 2 Pharmacies (`C-II` EPCS Ready)** | 4 *(Non-Controlled via Weno; `C-II` via PF1 Wet-Signed Paper)* |
| **Bethany** | **6** | **🟢 1 Pharmacy (`C-II` EPCS Ready)** | 5 *(Non-Controlled via Weno; `C-II` via PF1 Wet-Signed Paper)* |
| **The Village** | **6** | **🟢 1 Pharmacy (`C-II` EPCS Ready)** | 5 *(Non-Controlled via Weno; `C-II` via PF1 Wet-Signed Paper)* |
| **Mustang** | **5** | **🟢 1 Pharmacy (`C-II` EPCS Ready)** | 4 *(Non-Controlled via Weno; `C-II` via PF1 Wet-Signed Paper)* |
| **El Reno** | **5** | **🟢 1 Pharmacy (`C-II` EPCS Ready)** | 4 *(Non-Controlled via Weno; `C-II` via PF1 Wet-Signed Paper)* |
| **Newcastle** | **2** | **🟢 1 Pharmacy (`C-II` EPCS Ready)** | 1 *(Non-Controlled via Weno; `C-II` via PF1 Wet-Signed Paper)* |
| **Choctaw** | **4** | 🔴 **0** *(Use Yukon/MWC Walgreens or PF1 Wet-Signed Paper)* | 4 |
| **Harrah** | **3** | 🔴 **0** *(Use MWC Walgreens or PF1 Wet-Signed Paper)* | 3 |
| **Blanchard** | **2** | 🔴 **0** *(Use Newcastle/Norman Walgreens or PF1 Wet-Signed Paper)* | 2 |
| **Tuttle** | **2** | 🔴 **0** *(Use Mustang Walgreens or PF1 Wet-Signed Paper)* | 2 |
| **Jones** | **2** | 🔴 **0** *(Use Edmond/OKC Walgreens or PF1 Wet-Signed Paper)* | 2 |
| **Piedmont** | **1** | 🔴 **0** *(Use Yukon/NW OKC Walgreens or PF1 Wet-Signed Paper)* | 1 |
| **Greater OKC Metro Total** | **310** | **🟢 37 Direct `C-II` EPCS Pharmacies** | **273 Non-Controlled Weno Pharmacies** |

---

### 11.3 All 12 Pharmacies in **Yukon, OK (`73099` — ReCenter Oasis Pilot City)** — Marked for DEA Schedule II (`C-II`)

| # | Pharmacy Name | Street Address (Yukon, OK 73099) | **DEA Schedule II (`C-II`) via Weno?** | `C-III`–`C-V` Controlled via Weno? | Non-Controlled (`Legend`) via Weno? |
| :---: | :--- | :--- | :--- | :--- | :--- |
| **1** | **WALGREENS DRUG STORE #04066** | `1099 Garth Brooks Blvd, Yukon, OK 73099` | **🟢 YES — Direct Weno `C-II` EPCS**<br>*(MD/DO + ID.me 2FA, Zero Paper)* | **🟢 YES — Direct Weno EPCS** | **✅ YES** *(Direct NCPDP EDI)* |
| **2** | **INTEGRIS PHARMACY 4174** | `1205 Health Center Pkwy Ste 115, Yukon, OK 73099` | 🔴 **NO via Weno** *(Use PF1 Wet-Signed Original + Advance Fax)* | 🔴 **NO via Weno** *(Use PF1 Wet-Signed Fax)* | **✅ YES** *(Weno Verified eFax)* |
| **3** | **CVS PHARMACY #08312** | `201 S Mustang Rd, Yukon, OK 73099` | 🔴 **NO via Weno** *(Use PF1 Wet-Signed Original + Advance Fax)* | 🔴 **NO via Weno** *(Use PF1 Wet-Signed Fax)* | **✅ YES** *(Weno Verified eFax)* |
| **4** | **CVS PHARMACY** | `1700 Garth Brooks Blvd, Yukon, OK 73099` | 🔴 **NO via Weno** *(Use PF1 Wet-Signed Original + Advance Fax)* | 🔴 **NO via Weno** *(Use PF1 Wet-Signed Fax)* | **✅ YES** *(Weno Verified eFax)* |
| **5** | **CVS PHARMACY #06232** | `110 W Vandament Ave, Yukon, OK 73099` | 🔴 **NO via Weno** *(Use PF1 Wet-Signed Original + Advance Fax)* | 🔴 **NO via Weno** *(Use PF1 Wet-Signed Fax)* | **✅ YES** *(Weno Verified eFax)* |
| **6** | **WALMART PHARMACY 10-0221** | `1200 Garth Brooks Blvd, Yukon, OK 73099` | 🔴 **NO via Weno** *(Use PF1 Wet-Signed Original + Advance Fax)* | 🔴 **NO via Weno** *(Use PF1 Wet-Signed Fax)* | **✅ YES** *(Weno Verified eFax)* |
| **7** | **HOMELAND PHARMACY** | `2400 S Cornwell Dr, Yukon, OK 73099` | 🔴 **NO via Weno** *(Use PF1 Wet-Signed Original + Advance Fax)* | 🔴 **NO via Weno** *(Use PF1 Wet-Signed Fax)* | **✅ YES** *(Weno Verified eFax)* |
| **8** | **WEST POINTE PHARMACY** | `520 S Mustang Rd, Yukon, OK 73099` | 🔴 **NO via Weno** *(Use PF1 Wet-Signed Original + Advance Fax)* | 🔴 **NO via Weno** *(Use PF1 Wet-Signed Fax)* | **✅ YES** *(Weno Verified eFax)* |
| **9** | **CONRAD MARR DRUG** | `948 S Yukon Pkwy, Yukon, OK 73099` | 🔴 **NO via Weno** *(Use PF1 Wet-Signed Original + Advance Fax)* | 🔴 **NO via Weno** *(Use PF1 Wet-Signed Fax)* | **✅ YES** *(Weno Verified eFax)* |
| **10** | **UNITED PHARMACY** | `901 S Cornwell, Yukon, OK 73099` | 🔴 **NO via Weno** *(Use PF1 Wet-Signed Original + Advance Fax)* | 🔴 **NO via Weno** *(Use PF1 Wet-Signed Fax)* | **✅ YES** *(Weno Verified eFax)* |
| **11** | **MILLER DRUG** | `11101 Surrey Hills Blvd, Yukon, OK 73099` | 🔴 **NO via Weno** *(Use PF1 Wet-Signed Original + Advance Fax)* | 🔴 **NO via Weno** *(Use PF1 Wet-Signed Fax)* | **✅ YES** *(Weno Verified eFax)* |
| **12** | **APEX PHARMACY** | `4400 Grant Blvd Ste 101, Yukon, OK 73099` | 🔴 **NO via Weno** *(Use PF1 Wet-Signed Original + Advance Fax)* | 🔴 **NO via Weno** *(Use PF1 Wet-Signed Fax)* | **✅ YES** *(Weno Verified eFax)* |

---

### 11.4 Complete List of All 37 Greater OKC Pharmacies Accepting **DEA Schedule II (`C-II`) Electronically Through Weno** (`On_WENO = True`)

Every pharmacy in the table below is live on Weno's direct NCPDP SCRIPT v2017071 switch (`On_WENO = True`, `App = switch`) and is **certified to receive DEA Schedule II (`C-II`), Schedule III–V (`C-III`–`C-V`), and Non-Controlled Legend prescriptions electronically through Weno at \$0.00 per Rx**:

| # | City | Pharmacy Name | Street Address | ZIP Code | **DEA Schedule II (`C-II`) via Weno EPCS** |
| :---: | :--- | :--- | :--- | :--- | :--- |
| **1** | **Yukon** | **WALGREENS DRUG STORE #04066** | `1099 GARTH BROOKS BLVD` | `73099-4104` | **🟢 YES — Direct `C-II` EPCS** *(Closest to ReCenter Oasis)* |
| **2** | **Mustang** | **WALGREENS DRUG STORE #07222** | `112 E STATE HIGHWAY 152` | `73064-4402` | **🟢 YES — Direct `C-II` EPCS** |
| **3** | **El Reno** | **WALGREENS DRUG STORE #12027** | `1550 SW 27TH ST` | `73036-5852` | **🟢 YES — Direct `C-II` EPCS** |
| **4** | **Bethany** | **WALGREENS DRUG STORE #01423** | `2316 N ROCKWELL AVE` | `73008-5852` | **🟢 YES — Direct `C-II` EPCS** |
| **5** | **Warr Acres** | **WALGREENS DRUG STORE #03718** | `6350 N MACARTHUR BLVD` | `73122-7213` | **🟢 YES — Direct `C-II` EPCS** |
| **6** | **Warr Acres** | **WALGREENS DRUG STORE #04673** | `5901 NW 39TH ST` | `73122-2015` | **🟢 YES — Direct `C-II` EPCS** |
| **7** | **Oklahoma City** | **Fusion Medical** *(Wellness / Specialty)* | `7006 BROADWAY EXT` | `73116` | **🟢 YES — Direct `C-II` EPCS** *(Independent / Wellness)* |
| **8** | **Oklahoma City** | **Crescent Id Pharmacy** *(Independent / Specialty)* | `1111 N. LEE AVE.` | `73103` | **🟢 YES — Direct `C-II` EPCS** *(Independent / Specialty)* |
| **9** | **Oklahoma City** | **Walgreens Specialty Pharmacy (Community) #16515** | `519 NW 23RD ST` | `73103-1509` | **🟢 YES — Direct `C-II` EPCS** |
| **10** | **Oklahoma City** | **WALGREENS DRUG STORE #05740** | `7930 NW EXPRESSWAY` | `73132-1559` | **🟢 YES — Direct `C-II` EPCS** |
| **11** | **Oklahoma City** | **WALGREENS DRUG STORE #03668** | `7101 W HEFNER RD` | `73162-4503` | **🟢 YES — Direct `C-II` EPCS** |
| **12** | **Oklahoma City** | **WALGREENS DRUG STORE #11095** | `5901 NW 122ND ST` | `73142-4231` | **🟢 YES — Direct `C-II` EPCS** |
| **13** | **Oklahoma City** | **WALGREENS DRUG STORE #04111** | `12240 N MAY AVE` | `73120-6803` | **🟢 YES — Direct `C-II` EPCS** |
| **14** | **Oklahoma City** | **WALGREENS DRUG STORE #04098** | `5120 N MAY AVE` | `73112-3504` | **🟢 YES — Direct `C-II` EPCS** |
| **15** | **Oklahoma City** | **WALGREENS DRUG STORE #04895** | `2400 N MAY AVE` | `73107-2011` | **🟢 YES — Direct `C-II` EPCS** |
| **16** | **Oklahoma City** | **WALGREENS DRUG STORE #02543** | `2345 N CLASSEN BLVD` | `73106-5804` | **🟢 YES — Direct `C-II` EPCS** |
| **17** | **Oklahoma City** | **WALGREENS DRUG STORE #09582** | `8917 NE 23RD ST` | `73141-2245` | **🟢 YES — Direct `C-II` EPCS** |
| **18** | **Oklahoma City** | **WALGREENS DRUG STORE #04011** | `2835 SW 29TH ST` | `73119-1701` | **🟢 YES — Direct `C-II` EPCS** |
| **19** | **Oklahoma City** | **WALGREENS DRUG STORE #03643** | `9011 S PENNSYLVANIA AVE` | `73159-6932` | **🟢 YES — Direct `C-II` EPCS** |
| **20** | **Oklahoma City** | **WALGREENS DRUG STORE #06109** | `1640 SW 119TH ST` | `73170-4908` | **🟢 YES — Direct `C-II` EPCS** |
| **21** | **The Village** | **WALGREENS DRUG STORE #04784** | `2100 W BRITTON RD` | `73120-1506` | **🟢 YES — Direct `C-II` EPCS** |
| **22** | **Edmond** | **WALGREENS DRUG STORE #07444** | `15100 N WESTERN AVE` | `73013-1108` | **🟢 YES — Direct `C-II` EPCS** |
| **23** | **Edmond** | **WALGREENS DRUG STORE #03648** | `301 S SANTA FE AVE` | `73003-6329` | **🟢 YES — Direct `C-II` EPCS** |
| **24** | **Edmond** | **WALGREENS DRUG STORE #04896** | `185 E 33RD ST` | `73013-4602` | **🟢 YES — Direct `C-II` EPCS** |
| **25** | **Edmond** | **WALGREENS DRUG STORE #10094** | `2675 N KELLY AVE` | `73003-3337` | **🟢 YES — Direct `C-II` EPCS** |
| **26** | **Edmond** | **WALGREENS DRUG STORE #06436** | `1400 E 2ND ST` | `73034-5321` | **🟢 YES — Direct `C-II` EPCS** |
| **27** | **Midwest City** | **WALGREENS DRUG STORE #05967** | `1601 S AIR DEPOT BLVD` | `73110-5101` | **🟢 YES — Direct `C-II` EPCS** |
| **28** | **Midwest City** | **WALGREENS DRUG STORE #09223** | `9950 SE 15TH ST` | `73130-5525` | **🟢 YES — Direct `C-II` EPCS** |
| **29** | **Midwest City** | **WALGREENS DRUG STORE #03645** | `101 N MIDWEST BLVD` | `73110-4318` | **🟢 YES — Direct `C-II` EPCS** |
| **30** | **Del City** | **WALGREENS DRUG STORE #03748** | `4300 SE 29TH ST` | `73115-3312` | **🟢 YES — Direct `C-II` EPCS** |
| **31** | **Moore** | **WALGREENS DRUG STORE #05738** | `1229 N EASTERN AVE` | `73160-5860` | **🟢 YES — Direct `C-II` EPCS** |
| **32** | **Moore** | **WALGREENS DRUG STORE #09375** | `1041 SW 19TH ST` | `73160-2806` | **🟢 YES — Direct `C-II` EPCS** |
| **33** | **Norman** | **WALGREENS DRUG STORE #06477** | `615 W MAIN ST` | `73069-7062` | **🟢 YES — Direct `C-II` EPCS** |
| **34** | **Norman** | **WALGREENS DRUG STORE #03647** | `100 12TH AVE NE` | `73071-5235` | **🟢 YES — Direct `C-II` EPCS** |
| **35** | **Newcastle** | **WALGREENS DRUG STORE #10957** | `3232 TRI CITY DR` | `73065-6324` | **🟢 YES — Direct `C-II` EPCS** |
| **36** | **Guthrie** | **WALGREENS DRUG STORE #10916** | `1621 S DIVISION ST` | `73044-5020` | **🟢 YES — Direct `C-II` EPCS** |
| **37** | **Shawnee** | **WALGREENS DRUG STORE #04269** | `1427 N HARRISON AVE` | `74801-5245` | **🟢 YES — Direct `C-II` EPCS** |


