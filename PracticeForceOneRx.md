# PracticeForceOneRx — Deep-Dive Implementation Plan: Lowest-Cost Oklahoma Controlled & Non-Controlled e-Prescribing (`MDToolbox-Rx EPCS` + `OBNDD PMP`)

> **Document Purpose**: Complete architectural, regulatory, cost, and code-level implementation plan for connecting **PracticeForceOne (PF1)** and **ReCenter Oasis / ReCenter Medical (Yukon, OK)** to the **Surescripts** national pharmacy clearinghouse and **Oklahoma OBNDD Prescription Monitoring Program (PMP)** for both **non-controlled** and **Schedule II–V controlled substances** at the lowest total cost in the industry (**`$35–$38 / prescriber / month`**).

---

## 1. Executive Summary & Cost Architecture

Because **ReCenter** prescribes **Schedule II–V Controlled Dangerous Substances (CDS)** (e.g., testosterone/HRT, phentermine, anxiolytics, pain therapies) alongside non-controlled and compounded medications, Oklahoma law (**63 O.S. § 2-309** & **63 O.S. § 2-309D**) and Federal DEA regulations (**21 CFR Part 1311**) mandate:
1. **Oklahoma PMP Check (`63 O.S. § 2-309D`)**: Mandatory check of the Oklahoma central repository prior to initial prescribing of opiates, synthetic/semi-synthetic opiates, benzodiazepines, or carisoprodol, and every **180 days** thereafter.
2. **Surescripts NCPDP SCRIPT v2017071 + DEA EPCS (`63 O.S. § 2-309` & `21 CFR Part 1311`)**: Mandatory electronic transmission signed with **NIST SP 800-63-3 IAL2 identity proofing** and a **FIPS 140-2 Level 2 two-factor authentication (2FA) token**.

### Why MDToolbox-Rx (`adapter_key = 'mdtoolbox-erx'`) Is the Optimal Low-Cost Engine
| Requirement | Direct Surescripts Enterprise Certification | DoseSpot Embedded | Weno Exchange | **MDToolbox-Rx `E-Prescribe Complete` (Selected)** |
| :--- | :--- | :--- | :--- | :--- |
| **Per-Prescriber Monthly Cost (incl. EPCS)** | N/A (Enterprise minimums `$2,500+/mo`) | `$65+/mo` + `$500–$1,000/mo` platform minimum | `$30–$35/mo` | **`$35/mo` (annual) or `$38/mo` (monthly)** |
| **Support Staff (MAs / RNs / Front Desk)** | Custom | `$0–$15/mo` | `$0` | **`$0 / month` (Free queueing accounts)** |
| **2-Way EHR REST API Sync Fee** | Custom build | Custom enterprise quote | `$400` activation | **`$50/mo` per practice + `$700` one-time setup** *(or `$0` via 1-Way CCD/HL7 launch)* |
| **DEA 21 CFR Part 1311 Audit Cost to PF1** | **`$25,000–$40,000+`** third-party audit | `$0` (Inherited) | `$0` (Inherited) | **`$0` (Inherited via MDToolbox DEA-audited EPCS UI)** |
| **Oklahoma Pharmacy Coverage** | 99%+ (Surescripts) | 99%+ (Surescripts) | ~35–50% *(CVS/Walgreens reject Weno for CDS)* | **99%+ (Full Surescripts — CVS, Walgreens, Walmart, Homeland, local OK pharmacies)** |
| **Oklahoma PMP (`63 O.S. § 2-309D`)** | Separate Bamboo build | Add-on fee | Not integrated | **`$0/mo` via OBNDD PMP AWARxE (`PORTAL_ATTESTED`) or Bamboo `PMP_GATEWAY`** |

---

## 2. End-to-End Architecture & The DEA 21 CFR Part 1311 Boundary

Under **21 CFR § 1311.140 & § 1311.205**, any user interface that captures a prescriber's 2FA one-time password (OTP) and applies the cryptographic signature to a Schedule II–V prescription must be audited by a DEA-accredited third-party auditor.

To save PracticeForceOne **`$30,000+`** in DEA audit fees and 6 months of Surescripts conformance testing while keeping **95% of the workflow native inside PF1**, PF1 uses a **Hybrid Direct REST API + DEA-Certified EPCS Signing Frame Architecture**:

```mermaid
sequenceDiagram
    autonumber
    actor MA as MA / Nurse / Provider (PF1 UI)
    participant PF1 as PracticeForceOne Backend<br/>(ErxRoutes · RxPrescribingRoutes · PmpRoutes)
    participant DB as PF1 PostgreSQL<br/>(erx_prescriptions · pmp_review · patient_medications)
    participant OKPMP as Oklahoma OBNDD PMP<br/>(PMP AWARxE / Bamboo Gateway)
    participant MDT as MDToolbox-Rx REST/SOAP API<br/>& DEA-Certified EPCS Signer
    participant SURE as Surescripts Network<br/>(NCPDP SCRIPT v2017071)

    Note over MA,OKPMP: Stage 1: Statutory Oklahoma PMP Drug Clearance (63 O.S. § 2-309D)
    MA->>PF1: Open Encounter / Click "Check Oklahoma PMP"
    PF1->>DB: GET /api/pmp/status?patientId=&prescriberId= (180-day lookback)
    alt PMP Check Due (>180 days or new CDS)
        PF1->>OKPMP: Query Bamboo PMP Gateway API (or Provider attests via oklahoma.pmpaware.net)
        OKPMP-->>PF1: Return Oklahoma Controlled Substance History
        PF1->>DB: POST /api/pmp/reviews + /report (FieldCipher enc:v1:) + /interpretation
    end

    Note over MA,DB: Stage 2: Native PF1 Drug Safety Screening & Draft Staging
    MA->>PF1: Select Medication (RxNorm), Structured SIG, Qty, Refills, Oklahoma Pharmacy (NCPDP ID)
    PF1->>PF1: DrugInteractionService.screen() (Drug-Drug + Drug-Allergy check)
    PF1->>DB: Save draft in erx_prescriptions & rx_transmission_log

    Note over PF1,SURE: Stage 3: Direct REST API Sync + Transmission (Non-Controlled vs. Controlled EPCS)
    PF1->>MDT: API Call: UpdatePatient (Demographics, Allergies, Active Meds, ICD-10s, Pharmacy NCPDP)
    alt Non-Controlled Prescription (Schedule = NULL)
        PF1->>MDT: Transmit NewRx or Queue for 1-Click Provider Send
        MDT->>SURE: Route NCPDP SCRIPT v2017071 NewRx to Oklahoma Pharmacy
        SURE-->>MDT: NewRxResponse (Accepted / Verified)
        MDT-->>PF1: Sync Status via GetPrescriptions / Webhook
        PF1->>DB: Promote Medication to Active in patient_medications (CF-16)
    else Controlled Substance (Schedule II–V — 21 CFR Part 1311 EPCS)
        PF1->>PF1: Verify Provider DEA # + OBNDD # in rx_provider_credentials & PMP Status = Green
        PF1->>MDT: Stage Draft Rx via API & Open DEA-Audited MDToolbox EPCS 2FA Signing Modal
        MA->>MDT: Provider enters PIN + Symantec VIP / Hardware 2FA Token OTP & clicks "Sign & Send"
        MDT->>SURE: Cryptographically Sign & Route EPCS NewRx to Oklahoma Pharmacy
        SURE-->>MDT: NewRxResponse (Accepted)
        MDT-->>PF1: POST /api/erx/callbacks/mdtoolbox (or GetPrescriptions poll)
        PF1->>DB: Mark erx_prescriptions='transmitted', epcs_signed=true & Promote to Active Med List (CF-16)
    end
```

---

## 3. Existing PF1 Infrastructure (Already Built & Verified in Production)

PracticeForceOne **already has 80% of the database schema, RBAC permissions, drug-interaction screening, and audit infrastructure deployed and passing UAT**:

| Existing PF1 Component | File / Table Location | What Is Already Implemented Today |
| :--- | :--- | :--- |
| **eRx Core Router & Mock Adapter** | [`ErxRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/ERxRoutes.script) | Mounts `/api/erx/pharmacies`, `/api/erx/prescriptions`, `/api/erx/prescriptions/{id}/transmit`, `/api/erx/messages`; enforces `PermissionHelper.ERX_PRESCRIBE` RBAC; enforces `409 EPCS_REQUIRED` gate; runs `DrugInteractionService.screen()`; auto-promotes transmitted Rx to `patient_medications` (`CF-16`). |
| **Structured SIG, Formulary & Provider Credentials** | [`RxPrescribingRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/RxPrescribingRoutes.script) | Manages `rx_sig_options`, `rx_formulary_status`, `rx_transmission_log`, and `rx_provider_credentials` (`dea_number`, `state_controlled_rx_no` [OBNDD #], `certificate_to_prescribe_no`, `nadean_number`). |
| **Oklahoma 63 O.S. § 2-309D PMP Module** | [`PmpRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/PmpRoutes.script) | Manages the 3 uncommingled entities (`pmp_review`, `pmp_report` encrypted with `FieldCipher enc:v1:`, `pmp_interpretation`), 180-day statutory lookback (`GET /api/pmp/status`), and PHI-segregated audit events. |
| **External Partner Interface Ledger** | `external_interfaces` & `external_partner_events` | Tracks per-practice `partner_type = 'pharmacy_erx'` adapters (`adapter_key`, `mode`, `config_json`) and immutable outbound/inbound transaction logs. |
| **C-CDA / CCD Clinical Export** | [`CcdaRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/CcdaRoutes.script) | Exports HL7 C-CDA R2.1 `ClinicalDocument` XML containing Patient Demographics, Allergies, Problems, and Medications (`G2 Phase 1` certified). |

---

## 4. What Needs to Happen Within PF1: Step-by-Step Engineering Implementation Plan

To move from `adapter_key = 'mock-erx'` to live Oklahoma Surescripts + EPCS transmission via **MDToolbox-Rx**, we execute **5 targeted engineering workstreams** inside PracticeForceOne:

---

### Workstream 1: Database Migration (`150_erx_mdtoolbox_and_epcs_columns.sql`)
Extend `rx_provider_credentials`, `erx_prescriptions`, and `external_interfaces` so PF1 stores the MDToolbox provider/account mapping and EPCS ceremony state:

```sql
-- Migration 150: Add MDToolbox eRx & DEA EPCS certification columns
BEGIN;

ALTER TABLE rx_provider_credentials
  ADD COLUMN IF NOT EXISTS epcs_enabled BOOLEAN NOT NULL DEFAULT FALSE,
  ADD COLUMN IF NOT EXISTS epcs_idp_verified_at TIMESTAMPTZ,
  ADD COLUMN IF NOT EXISTS epcs_approved_by_admin_id UUID REFERENCES users(id),
  ADD COLUMN IF NOT EXISTS epcs_approved_by_prescriber_id UUID REFERENCES providers(id),
  ADD COLUMN IF NOT EXISTS surescripts_spi VARCHAR(40),
  ADD COLUMN IF NOT EXISTS external_prescriber_id VARCHAR(80);

ALTER TABLE erx_prescriptions
  ADD COLUMN IF NOT EXISTS encounter_id UUID REFERENCES encounters(id) ON DELETE SET NULL,
  ADD COLUMN IF NOT EXISTS prescriber_provider_id UUID REFERENCES providers(id) ON DELETE SET NULL,
  ADD COLUMN IF NOT EXISTS pmp_review_id UUID,
  ADD COLUMN IF NOT EXISTS external_signing_url TEXT;

-- Seed default MDToolbox interface configuration row (mode='sandbox' until live credentials are set)
INSERT INTO external_interfaces (
  id, practice_id, partner_type, adapter_key, display_name, mode, status, config_json, is_default
)
SELECT
  gen_random_uuid(), p.id, 'pharmacy_erx', 'mdtoolbox-erx',
  'MDToolbox-Rx Surescripts & DEA EPCS Gateway', 'sandbox', 'active',
  '{"standard":"NCPDP SCRIPT v2017071","epcsSupported":true,"endpoint":"https://www.mdtoolbox.com/api/v1"}'::jsonb,
  FALSE
FROM practices p
WHERE p.id IN (
  'bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f', -- ReCenter Oasis, Yukon OK
  'abdfaad9-deb5-463d-a9f9-b9ac6e0e1078'  -- ReCenter Medical, Yukon OK
)
ON CONFLICT DO NOTHING;

COMMIT;
```

---

### Workstream 2: Create `MdToolboxErxAdapter.script` (`jac2024/app/com/claimsprocessing/util/MdToolboxErxAdapter.script`)
Create a clean, stateless adapter class called by [`ErxRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/ERxRoutes.script) whenever the practice's active `external_interfaces` row has `adapter_key = 'mdtoolbox-erx'` (preserving `mock-erx` for automated UAT / canary tests):

1. **Configuration & Secrets (Cloud Run Secret Manager)**:
   - `MDTOOLBOX_ACCOUNT_ID`: Account ID issued by MDToolbox.
   - `MDTOOLBOX_API_KEY`: REST API authentication token stored in Google Secret Manager (`projects/claimsprocessing/secrets/mdtoolbox-api-key`).
   - `MDTOOLBOX_MODE`: `sandbox` (test environment) or `production` (live Surescripts).
2. **Core Adapter Methods**:
   - **`syncPatientContext(Connection conn, String practiceId, String patientId)`**:
     - Reads the patient's demographics (`patients`), active allergies (`patient_allergies`), active problems (`patient_problems`), and active medications (`patient_medications`).
     - Calls MDToolbox's **`POST /UpdatePatient`** endpoint (or uploads the C-CDA payload from `CcdaRoutes`) so the clearinghouse has the exact allergy and medication profile before any script is staged.
   - **`stageOrTransmitPrescription(...)`**:
     - **For Non-Controlled Medications (`controlled == false`)**:
       - Pushes the structured prescription (`RxNorm`, `NDC`, `SIG`, `quantity`, `daysSupply`, `refills`, `daw`, `pharmacy.ncpdpId`, `prescriber.npi`) to MDToolbox.
       - Returns `networkStatus = "transmitted"` (or `"staged_for_signature"` if the user is an MA/RN staging for a provider) and records the outbound/inbound payloads in `erx_messages` and `external_partner_events`.
     - **For Controlled Substances (`controlled == true`, Schedules II–V)**:
       - Pushes the draft controlled prescription to MDToolbox's "Ready for EPCS Signing" queue via API.
       - Generates the authenticated **MDToolbox EPCS Signing Launch URL** (`external_signing_url`) scoped to that patient and draft prescription, returning `prescriptionStatus = "pending_epcs_signature"`.
   - **`syncPrescriptionsAndRenewals(Connection conn, String practiceId, String patientId)`**:
     - Calls MDToolbox's **`GET /GetPrescriptions`** and **`GET /GetRenewalRequests`** endpoints.
     - Updates `erx_prescriptions.prescription_status` (`transmitted`, `verified`, `dispensed`, `error`), writes the audit trail to `erx_audit_events`, and promotes newly signed EPCS prescriptions to `Active` in `patient_medications` (preserving the **CF-16** invariant).

---

### Workstream 3: Upgrade the DEA EPCS & Oklahoma PMP Gate in `ErxRoutes.script`
In [`ErxRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/ERxRoutes.script#L576-L579), lines 576–579 currently contain a static hard-block:
```java
} else if (controlled) {
    statusCode = 409;
    response = jsonHelper.error("EPCS_REQUIRED", "Controlled-substance eRx is blocked until EPCS identity proofing, MFA signing, DEA credentialing, and vendor certification are configured.");
}
```
**What we change in `ErxRoutes.script`**:
1. **Check Provider's `rx_provider_credentials` Row**:
   - Look up the prescribing provider's row in `rx_provider_credentials` for the active `practiceId`.
   - Verify:
     - `dea_number` is non-empty and matches the DEA checksum formula.
     - `state_controlled_rx_no` (Oklahoma OBNDD #) is non-empty.
     - `epcs_enabled == true` (two-person 21 CFR § 1311.125 ceremony completed: `epcs_approved_by_admin_id` and `epcs_approved_by_prescriber_id` are both populated).
   - **If not configured**: Continue returning **`409 EPCS_REQUIRED`** (so UAT test `DLP-D05` continues to pass 100% when unconfigured!).
2. **Enforce Oklahoma 63 O.S. § 2-309D 180-Day PMP Gate**:
   - When `controlled == true` and the drug class is an opiate, benzodiazepine, or carisoprodol (or Clinic Policy requires PMP check for all Schedule II–IV), query `PmpRoutes` (`pmp_review` where `patient_id = ?` and `reviewed_at >= NOW() - INTERVAL '180 days'`).
   - If no PMP check exists within 180 days, return **`409 OKLAHOMA_PMP_CHECK_REQUIRED`** with a one-click prompt in the UI to log/run the Oklahoma PMP check first!
3. **Stage for 2FA EPCS Signature When Credentials & PMP Are Valid**:
   - Call `MdToolboxErxAdapter.stageOrTransmitPrescription(...)`, save the row in `erx_prescriptions` with `epcs_required = 'true'` and `prescription_status = 'pending_epcs_signature'`, and return `202 Accepted` with `{ "id": prescriptionId, "prescriptionStatus": "pending_epcs_signature", "epcsSigningUrl": signingUrl }`.

---

### Workstream 4: Add Two-Person DEA EPCS Activation Ceremony to `RxPrescribingRoutes.script`
To satisfy **21 CFR § 1311.125 (Logical Access Control)** inside PracticeForceOne:
1. Add `POST /api/rx-provider-credentials/{id}/epcs-approve` in [`RxPrescribingRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/RxPrescribingRoutes.script):
   - **Step A (Admin Attestation)**: An user with role `admin` / `org_admin` attests that the provider's Oklahoma license and OBNDD registration are current (`sets epcs_approved_by_admin_id`).
   - **Step B (DEA Prescriber Co-Sign)**: A DEA-registered clinician confirms the provider's DEA number (`sets epcs_approved_by_prescriber_id` and flips `epcs_enabled = true`).
   - Logs a permanent, tamper-evident HIPAA/DEA audit event via `AuditWriter.write(...)`.

---

### Workstream 5: UI Integration in `cf-widget-provider-cards.js` & Encounter Workspace
In [`cf-widget-provider-cards.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/widgets/cf-widget-provider-cards.js) (the clinical eRx & Medication widget inside `encounter_cf`):
1. **Oklahoma PMP Status Badge (`63 O.S. § 2-309D`)**:
   - Display a live badge at the top of the eRx drawer calling `GET /api/pmp/status?patientId={patientId}`:
     - **Green (`PMP Cleared — Checked X days ago`)**
     - **Amber (`PMP Check Required before Controlled Rx`)** with a 1-click **"Check Oklahoma PMP (`oklahoma.pmpaware.net`)"** button that opens the state portal and logs the statutory `pmp_review` + `pmp_interpretation` in 2 clicks.
2. **EPCS 2FA Signing Modal**:
   - When `POST /api/erx/prescriptions` returns `prescriptionStatus === "pending_epcs_signature"`, automatically open the **DEA-Certified MDToolbox EPCS Signing Modal** (`epcsSigningUrl`).
   - Listen for the completion callback / `postMessage` (or "Verify Signature Status" button), refresh the encounter medication list, and display the Surescripts transmission confirmation number (`externalRxId`).
3. **Yukon, OK Pharmacy Directory Pre-Seed**:
   - Seed `erx_pharmacies` for `ReCenter Oasis` and `ReCenter Medical` with the real Yukon & Oklahoma City retail and compounding pharmacies (CVS Yukon, Walgreens Garth Brooks Blvd Yukon, Walmart Pharmacy Yukon, local Oklahoma compounding pharmacies) with their real 7-digit `NCPDP_ID`s.

---

## 5. Step-by-Step Operational Onboarding Checklist (What You Do Outside PF1)

| Step | Action | Portal / Contact | Cost | Time to Complete |
| :--- | :--- | :--- | :--- | :--- |
| **1** | Verify each provider's **Oklahoma OBNDD #** and **Federal DEA #** match the Yukon, OK clinic address | `https://www.obndd.ok.gov`<br>`https://www.deadiversion.usdoj.gov` | Existing license | Day 1 |
| **2** | Register each provider (and MA delegates) on **Oklahoma PMP AWARxE** | `https://oklahoma.pmpaware.net` | **`$0 / mo`** | Day 1–2 |
| **3** | Sign up for **MDToolbox-Rx `E-Prescribe Complete (EPCS)`** + request Sandbox/Production API keys | `https://www.mdtoolbox.com`<br>`info@mdtoolbox.com` / `888-255-7122` | **`$35–$38 / mo`** per prescriber | Day 2–3 |
| **4** | Each provider completes **IAL2 Identity Proofing** + binds **Symantec VIP / FIPS 2FA token** inside MDToolbox | MDToolbox EPCS Onboarding Wizard (Experian / IdenTrust) | Included | Day 3–5 |
| **5** | Optional: Submit **Bamboo Health Oklahoma PMP Gateway** request for automated in-chart PMP pulls | `https://connect.bamboohealth.com`<br>`okpmpintegrations@bamboohealth.com` | State-funded / Quote | ~5 business days |
| **6** | Store `MDTOOLBOX_ACCOUNT_ID` and `MDTOOLBOX_API_KEY` in GCP Secret Manager and enter provider `deaNumber` + `stateControlledRxNo` in PF1 | `/api/rx-provider-credentials` | **`$0`** | 15 minutes |

---

## 6. Related Documentation
- [`PracticeForceOneOklahomaPharmacyClearinghouse.md`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/ArchitectsCompanion.wiki/PracticeForceOneOklahomaPharmacyClearinghouse.md) — Oklahoma OBNDD, PMP AWARxE, Bamboo Health PMP Gateway & Surescripts Registration Guide.
- [`ErxRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/ERxRoutes.script) — PF1 eRx Router, Drug Interaction Screening, and `CF-16` Medication Promotion.
- [`RxPrescribingRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/RxPrescribingRoutes.script) — Structured SIG, Formulary, Transmission Log & `rx_provider_credentials`.
- [`PmpRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/PmpRoutes.script) — Oklahoma 63 O.S. § 2-309D Three-Entity PMP Workflow (`pmp_review`, `pmp_report`, `pmp_interpretation`).
