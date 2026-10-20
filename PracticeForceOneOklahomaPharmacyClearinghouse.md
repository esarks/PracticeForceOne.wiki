# PracticeForceOne — Oklahoma Pharmacy Clearinghouse, OBNDD PMP & Surescripts EPCS Registration Deep Dive

> **Scope**: Complete regulatory, operational, and technical onboarding guide for registering **ReCenter Medical LLC** (`ReCenter Medical, Yukon OK` and `ReCenter Oasis, Yukon OK`) with the **Oklahoma Bureau of Narcotics and Dangerous Drugs Control (OBNDD)**, **Oklahoma PMP AWARxE / Bamboo Health PMP Gateway** (state controlled-substance clearance), and **Surescripts / DEA EPCS** (electronic pharmacy routing & drug benefit clearinghouse), and wiring those credentials into **PracticeForceOne**.

---

## 1. Executive Summary: The Two Clearinghouses in Oklahoma

In Oklahoma, "pharmacy clearinghouse and drug clearance" encompasses **two legally distinct networks** that operate together at the point of care:

| Clearinghouse Layer | Governing Authority & Platform | Statutory Mandate (Oklahoma) | Purpose in PracticeForceOne |
| :--- | :--- | :--- | :--- |
| **1. State Controlled-Substance Clearance (PDMP / PMP)** | **OBNDD** via **PMP AWARxE** & **Bamboo Health PMP Gateway** | **63 O.S. § 2-309D** | Queries the state central repository prior to prescribing opiates, synthetic/semi-synthetic opiates, benzodiazepines, or carisoprodol (and every **180 days** thereafter) to clear the patient for controlled therapy. |
| **2. Electronic Prescription Routing & Benefit Clearinghouse** | **Surescripts** (`NCPDP SCRIPT v2017071` + `RxBenefit`) & **Federal DEA (`EPCS`)** | **63 O.S. § 2-309** & **21 CFR Part 1311** | Checks real-time patient medication history (`RxHistory`), formulary/copay coverage (`RxBenefit`), and transmits signed electronic prescriptions (including 2FA-signed Schedule II–V controlled substances) to Oklahoma retail and compounding pharmacies. |

```mermaid
flowchart LR
    subgraph PFO["PracticeForceOne EHR (ReCenter Medical / ReCenter Oasis)"]
        ENC["Clinical Encounter Workspace\n(encounter_cf)"]
        PMP_MOD["PmpRoutes (/api/pmp/*)\npmp_review · pmp_report · pmp_interpretation"]
        ERX_MOD["ErxRoutes & RxPrescribingRoutes\n(/api/erx/* · /api/rx-provider-credentials)"]
    end

    subgraph OK_STATE["1. Oklahoma State Drug Clearance (63 O.S. § 2-309D)"]
        OBNDD["OBNDD Registration\n(State Controlled Rx #)"]
        AWARXE["Oklahoma PMP AWARxE Portal\n(oklahoma.pmpaware.net)"]
        BAMBOO["Bamboo Health PMP Gateway\n(Customer Connect API)"]
    end

    subgraph NAT_NET["2. National Pharmacy Clearinghouse (63 O.S. § 2-309 / 21 CFR 1311)"]
        DEA["Federal DEA & EPCS\n(IAL2 ID Proofing + FIPS 140-2 2FA)"]
        SURESCRIPTS["Surescripts Network\n(NCPDP SCRIPT v2017071 · RxBenefit)"]
        PHARM["Oklahoma Retail & Compounding Pharmacies\n(NCPDP ID Directory)"]
    end

    ENC --> PMP_MOD
    ENC --> ERX_MOD
    OBNDD --> AWARXE
    AWARXE --> BAMBOO
    PMP_MOD <-->|"PORTAL_ATTESTED (v1) or\nPMP_GATEWAY (Bamboo API)"| BAMBOO
    DEA --> SURESCRIPTS
    ERX_MOD <-->|"SPI / NCPDP SCRIPT"| SURESCRIPTS
    SURESCRIPTS --> PHARM
```

---

## 2. Phase 1: Prerequisite Provider & Facility Licensing (Oklahoma & Federal)

Before registering with the Oklahoma PMP clearinghouse or Surescripts, each prescribing provider (MD, DO, APRN-CNP, PA) and facility location in Yukon, OK must hold the following credentials in exact sequence:

> [!IMPORTANT]
> **Oklahoma Sequencing Rule**: In Oklahoma, a prescriber **must obtain their state OBNDD registration first** (or concurrently) before the Federal DEA will activate an Oklahoma-address DEA registration.

### Step 1.1 — Verify NPI Type 1 (Individual) & NPI Type 2 (Organization)
1. **Organization NPI (Type 2)**: Ensure **ReCenter Medical LLC** has its Type 2 NPI registered in NPPES (`https://nppes.cms.hhs.gov`) with the Yukon, OK physical practice address.
2. **Individual Prescriber NPIs (Type 1)**: Each prescribing clinician must have an active Type 1 NPI updated with the Yukon, OK practice location.

### Step 1.2 — Active Oklahoma State Professional License & Mid-Level Prescriptive Authority
- **Physicians (MD / DO)**: Active license with the **Oklahoma State Board of Medical Licensure and Supervision (OSBMLS)** or **Oklahoma State Board of Osteopathic Examiners (OSBOE)**.
- **Nurse Practitioners (APRN-CNP) / Physician Assistants (PA)**:
  - Active license with the **Oklahoma Board of Nursing** or **OSBMLS** **plus** an active **Certificate of Recognition for Prescriptive Authority** (`certificateToPrescribeNo`) and a filed supervising/collaborating physician agreement on record with the Board.

### Step 1.3 — Register with the Oklahoma Bureau of Narcotics (OBNDD)
Every practitioner who prescribes, dispenses, or administers controlled dangerous substances (Schedules II–V) in Oklahoma must register annually with **OBNDD**:
1. **Portal**: Go to the **OBNDD Registration Portal** at **`https://www.obndd.ok.gov`** (select *Registrations*).
2. **Application**:
   - Select **Practitioner Registration** (MD/DO/APRN/PA) or **Clinic/Facility Registration** if stocking/dispensing controlled substances on-site.
   - Provide your Oklahoma professional license number, physical practice address in Yukon, OK (**never** a P.O. Box), and supervising physician information (for APRN/PA).
3. **Output Credential**: Once approved, OBNDD issues your **Oklahoma OBNDD Registration Number** (stored in PracticeForceOne as `stateControlledRxNo`).

### Step 1.4 — Obtain Federal DEA Registration (Schedules II–V)
1. **Portal**: Go to the **DOJ DEA Diversion Control Division** at **`https://www.deadiversion.usdoj.gov`** (Form **DEA-224** for new applications, or Address Change if transferring an existing DEA license to the Yukon, OK clinic).
2. **Requirements**:
   - Enter your Oklahoma professional license number and your **OBNDD Registration Number**.
   - Ensure the registered physical address matches the Yukon, OK clinic address on your OBNDD registration.
3. **Output Credential**: Your 9-character **Federal DEA Number** (2 letters + 7 digits, stored in PracticeForceOne as `deaNumber`).

---

## 3. Phase 2: Registering with the Oklahoma PMP Clearinghouse (OBNDD & Bamboo Health)

Oklahoma's **Prescription Monitoring Program (PMP)** is operated by **OBNDD** on the **Bamboo Health PMP AWARxE** platform.

Under **63 O.S. § 2-309D**:
- Prescribers **must** check the Oklahoma PMP central repository prior to prescribing **opiates, synthetic opiates, semi-synthetic opiates, benzodiazepines, or carisoprodol**, and at least once every **180 days** prior to authorizing refills.
- Prescribers **must** note in the patient's medical file that the central repository was checked (`pmp_review`), and **may** retain an encrypted copy of the report (`pmp_report`).

You register at two levels: **(A) Individual Provider PMP AWARxE Portal Access** (immediate) and **(B) EHR Automated Integration via Bamboo Health PMP Gateway**.

---

### Step 2A — Individual Prescriber & Delegate Registration on Oklahoma PMP AWARxE (Immediate)
Every prescribing clinician at ReCenter must first have an active individual account on the state PMP AWARxE portal:

1. **Navigate to the Oklahoma PMP AWARxE Portal**:
   - URL: **`https://oklahoma.pmpaware.net`**
2. **Create an Account**:
   - Click **"Create an Account"** on the login screen.
   - Enter your work email address and set a strong password.
3. **Select Role**:
   - Under **Healthcare Professional**, select your exact role (e.g., *Physician (MD/DO)*, *Nurse Practitioner / Clinical Nurse Specialist*, or *Physician Assistant*).
   - *(Note: Licensed clinical support staff such as RNs/MAs can register as **Prescriber Delegates** once the supervising prescriber's account is active; the prescriber then approves and links the delegate inside their AWARxE profile).*
4. **Enter Identifiers**:
   - **DEA Number** (Federal 9-character DEA #)
   - **NPI Number** (10-digit Type 1 NPI)
   - **State Professional License Number**
   - **Oklahoma OBNDD Number** (`stateControlledRxNo`)
   - **Last 4 of SSN** & **Date of Birth** (for automated state registry verification)
5. **Approval & Immediate Use in PracticeForceOne (`PORTAL_ATTESTED` Mode)**:
   - OBNDD / Bamboo Health validates your active license and activates your account.
   - **Immediate Workflow**: As soon as your `oklahoma.pmpaware.net` account is active, you can use PracticeForceOne's native **Portal-Attested PMP Workflow** (`source: "PORTAL_ATTESTED"` in [`PmpRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/PmpRoutes.script#L32-L39)) to log your statutory 63 O.S. § 2-309D review, clinical interpretation, and optional encrypted report attachment directly in the patient chart without waiting for API provisioning.

---

### Step 2B — EHR Automated Integration via Bamboo Health PMP Gateway
To enable one-click, in-workflow PMP drug clearance directly inside PracticeForceOne (`source: "PMP_GATEWAY"`), register the organization through **Bamboo Health Customer Connect**:

1. **Review the OBNDD Integration Welcome Packet**:
   - Obtain the *Oklahoma PMP Integration Welcome Packet* from the OBNDD website (`https://www.obndd.ok.gov`) or Bamboo Health.
2. **Create a Bamboo Health Customer Connect Account**:
   - Go to **`https://connect.bamboohealth.com`**
   - Click **"Create an Account"** in the top-right corner using your organization administrator email (e.g., `ReCenter Medical LLC`).
3. **Submit the Oklahoma PMP Integration Request**:
   - Select **Oklahoma** as the state and choose **PMP Gateway Integration**.
   - Enter your Organization Legal Name (**ReCenter Medical LLC**), Primary Facility Address (**Yukon, OK**), Organization Type (*Outpatient Clinic / Ambulatory Practice*), and list of prescribing providers (Name, NPI, DEA #, Oklahoma License #, OBNDD #).
   - Specify your EHR vendor integration path:
     - **Direct PMP Gateway API (`PracticeForceOne`)** or **Partner eRx Aggregator** (if routing through DoseSpot / MDToolbox / DrFirst).
4. **Electronically Sign the EULA**:
   - Inside Customer Connect, review and e-sign the **End User License Agreement (EULA)** and Oklahoma Terms & Conditions.
5. **OBNDD State Approval & Credential Issuance (~5 Business Days)**:
   - Bamboo Health routes your signed EULA to **OBNDD** for state sign-off.
   - Within ~5 business days, Bamboo Health's integration team contacts you with your **PMP Gateway API Credentials** (Account ID, Web Services Username/Password, Facility ID, and mTLS/SSL certificate details).

#### Oklahoma OBNDD & Bamboo Health Contacts
| Contact Channel | Details |
| :--- | :--- |
| **Oklahoma PMP AWARxE Portal** | `https://oklahoma.pmpaware.net` |
| **Bamboo Health Customer Connect** | `https://connect.bamboohealth.com` |
| **Oklahoma PMP EHR Integration Email** | `okpmpintegrations@bamboohealth.com` |
| **OBNDD PMP Administration Email** | `pmpadmin@obn.ok.gov` |
| **Bamboo Health 24/7 Technical Support** | `1-855-965-4767` |
| **OBNDD Main Office (Oklahoma City)** | `1-800-522-8031` / `https://www.obndd.ok.gov` |

---

## 4. Phase 3: Registering with Surescripts & DEA EPCS (Pharmacy Routing & Drug Benefit Clearinghouse)

Under **63 O.S. § 2-309**, Oklahoma requires electronic prescribing for controlled substances (with narrow statutory exemptions). Transmitting prescriptions to pharmacies and querying real-time drug benefits (`RxBenefit` / `RxHistory`) runs over the **Surescripts** clearinghouse network (`NCPDP SCRIPT v2017071`).

### Choosing Your Surescripts Connection Path
You have two architectural paths to connect PracticeForceOne to Surescripts:

1. **Path A — Certified eRx Clearinghouse Partner Gateway (Recommended for Fastest Go-Live: 1–2 Weeks)**:
   - Contract with a pre-certified Surescripts + DEA EPCS aggregator such as **DoseSpot** (`https://dosespot.com`), **MDToolbox-Rx** (`https://www.mdtoolbox.com`), or **DrFirst Rcopia** (`https://drfirst.com`).
   - **Why Recommended**: Direct Surescripts enterprise certification takes 4–6 months of NCPDP SCRIPT v2017071 conformance testing and a dedicated DEA 21 CFR Part 1311 third-party audit. A partner gateway provides pre-certified Surescripts pipes, DEA EPCS 2FA, First Databank / Medi-Span drug interaction & allergy databases, and Bamboo Health PMP Gateway connectivity under a single REST/FHIR API and BAA.
2. **Path B — Direct Surescripts Network Certification**:
   - Apply directly at **`https://surescripts.com/connect`** to certify PracticeForceOne against NCPDP SCRIPT v2017071 (`NewRx`, `RxRenewal`, `CancelRx`, `RxChange`, `RxFill`), Surescripts Real-Time Prescription Benefit (`RTPB`), and Medication History.

### Step 3.1 — Provider Identity Proofing (NIST SP 800-63-3 IAL2)
Whether using Path A or Path B, federal DEA EPCS regulations (**21 CFR § 1311.105**) require every prescriber to complete identity proofing once:
1. Each provider completes **IAL2 identity verification** (via **ID.me** or **Experian** integrated into the eRx onboarding portal) using a government photo ID and mobile/financial verification.
2. The provider binds a **FIPS 140-2 Level 2 two-factor authentication (2FA) credential** (hard token or approved mobile TOTP authenticator app such as Duo / ID.me Authenticator).

### Step 3.2 — DEA EPCS Logical Access Control (Two-Person Sign-Off)
Under **21 CFR § 1311.125**, granting a provider permission to sign Schedule II–V controlled substances electronically requires a **two-person ceremony**:
1. **Person 1 (Clinic Administrator)**: Verifies that the practitioner's Oklahoma license and OBNDD registration are active and enters their NPI and DEA number in the admin console.
2. **Person 2 (DEA-Registered Prescriber)**: Reviews the provider's DEA registration and approves EPCS activation using their own 2FA token.

### Step 3.3 — Surescripts Provider Identifier (`SPI`) & Pharmacy Directory Activation
1. Once identity proofing is complete, Surescripts assigns each clinician a **Surescripts Provider Identifier (`SPI`)** bound to:
   - **ReCenter Medical, Yukon OK** (`abdfaad9-deb5-463d-a9f9-b9ac6e0e1078`)
   - **ReCenter Oasis, Yukon OK** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)
2. Local Oklahoma retail and compounding pharmacies are indexed by their 7-digit **NCPDP Provider ID** (`pharmacy_ncpdpid` in `rx_transmission_log` and `erx_pharmacies`).

---

## 5. Phase 4: Configuring Credentials & Capabilities Inside PracticeForceOne

Once your OBNDD, DEA, PMP, and Surescripts credentials are issued, configure them in **PracticeForceOne** using the built-in APIs and database tables.

### 4.1 — Register Provider DEA, OBNDD & Prescriptive Credentials (`/api/rx-provider-credentials`)
Implemented in [`RxPrescribingRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/RxPrescribingRoutes.script#L98-L111), the `rx_provider_credentials` table stores each provider's prescribing identifiers per practice:

| Field / Column | Oklahoma Credential Mapped | Example |
| :--- | :--- | :--- |
| `providerId` | PracticeForceOne Provider UUID | `...` |
| `practiceId` | Practice UUID (`ReCenter Medical` or `ReCenter Oasis`) | `abdfaad9-deb5-463d-a9f9-b9ac6e0e1078` |
| `deaNumber` | Federal 9-Character DEA Registration # | `BM1234567` |
| `stateControlledRxNo` | **Oklahoma OBNDD Registration #** | `OK-OBN-98765` |
| `certificateToPrescribeNo` | Oklahoma APRN/PA Prescriptive Authority Recognition # | `APRN-RX-4421` |
| `nadeanNumber` | DATA-Waiver / NADEAN # (if applicable) | `XM1234567` |

**API Call to Upsert Provider Credentials**:
```http
POST /api/rx-provider-credentials
Authorization: Bearer <admin-or-provider-jwt>
Content-Type: application/json

{
  "providerId": "<provider-uuid>",
  "practiceId": "abdfaad9-deb5-463d-a9f9-b9ac6e0e1078",
  "deaNumber": "BM1234567",
  "stateControlledRxNo": "OK-OBN-98765",
  "certificateToPrescribeNo": ""
}
```

### 4.2 — Practice Capability Flags in `engine_configs`
PracticeForceOne controls eRx and PDMP/PMP surfaces per practice via `engine_configs` (`config_type = 'capability'`):
- **`capability / pdmp`**: Controls the Oklahoma PMP review & statutory 180-day status check banner.
- **`capability / pharmacy_erx`**: Controls the electronic prescribing, formulary check, and pharmacy transmission drawer.
- *(Note: Both `pdmp` and `pharmacy_erx` are already set to `"state": "enabled"` for **ReCenter Medical, Yukon OK** `abdfaad9-deb5-463d-a9f9-b9ac6e0e1078` across `DEV`, `INT`, and `PROD`).*

### 4.3 — How PracticeForceOne Enforces Oklahoma 63 O.S. § 2-309D & DEA EPCS Invariants

1. **Three-Entity Uncommingled PMP Architecture ([`PmpRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/PmpRoutes.script#L18-L31))**:
   - **`pmp_review`** (`POST /api/pmp/reviews`): The statutory chart note required by **63 O.S. § 2-309D** recording that the Oklahoma PMP was checked (`source = 'PORTAL_ATTESTED'` or `'PMP_GATEWAY'`, `jurisdiction = 'OK'`).
   - **`pmp_report`** (`POST /api/pmp/reviews/{id}/report`): Optional retained copy of the PMP report, encrypted at rest using `FieldCipher` (`enc:v1:`) and segregated from general `ChangeAudit` snapshots so raw controlled-substance history never leaks into general audit logs.
   - **`pmp_interpretation`** (`POST /api/pmp/reviews/{id}/interpretation`): The clinician's independent clinical judgment (e.g., *Consistent with treatment plan*, *Discussed with patient*, *Referral to pain management*).
   - **180-Day Statutory Lookback Check (`GET /api/pmp/status?patientId=&prescriberId=`)**: Automatically computes whether a valid PMP check exists within the last **180 days** for the five Oklahoma statutory classes (`opiate`, `synthetic_opiate`, `semi_synthetic_opiate`, `benzodiazepine`, `carisoprodol`).

2. **Mandatory DEA EPCS Gate ([`ErxRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/ErxRoutes.script))**:
   - Any attempt to transmit a Schedule II–V controlled substance without an active `deaNumber` and EPCS certification is hard-blocked with **`HTTP 409 EPCS_REQUIRED`** (verified on every build by UAT gate `DLP-D05`).
   - All prescribing writes require the `erx.prescribe` RBAC permission (`front_desk` and non-clinical roles are denied with `403 FORBIDDEN`).

---

## 6. Quick-Start Founder Checklist for ReCenter (Yukon, OK)

- [ ] **Step 1 (OBNDD)**: Verify each ReCenter provider has an active **Oklahoma OBNDD Registration Number** at `https://www.obndd.ok.gov` tied to the Yukon, OK clinic address.
- [ ] **Step 2 (DEA)**: Verify each provider's **Federal DEA Number** is active for the Yukon, OK address at `https://www.deadiversion.usdoj.gov`.
- [ ] **Step 3 (Oklahoma PMP AWARxE)**: Register each provider (and any MA/RN delegates) on **`https://oklahoma.pmpaware.net`** — enables immediate **63 O.S. § 2-309D** compliance in PracticeForceOne via `PORTAL_ATTESTED` mode.
- [ ] **Step 4 (Bamboo Health PMP Gateway)**: Create an organization account at **`https://connect.bamboohealth.com`**, submit the **Oklahoma PMP Gateway Integration Request** for **ReCenter Medical LLC**, and e-sign the EULA (`okpmpintegrations@bamboohealth.com`).
- [ ] **Step 5 (Surescripts / EPCS)**: Complete provider **IAL2 identity proofing + 2FA token binding** and the two-person EPCS access sign-off, then enter `deaNumber` and `stateControlledRxNo` via `/api/rx-provider-credentials`.
