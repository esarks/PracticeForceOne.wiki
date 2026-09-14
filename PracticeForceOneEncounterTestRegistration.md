# Patient Portal Registration Guide (`PracticeForceOneEncounterTestRegistration.md`)
## Step-by-Step Portal Intake Guide Accompanying `PracticeForceOneEncounterTest.md`

> **Document ID:** WIKI-PORTAL-REGISTRATION-ENCOUNTER-TEST  
> **Target Wiki:** `PracticeForceOne.wiki`  
> **Companion Document:** [`PracticeForceOneEncounterTest.md`](file:///C:/Users/ptm/OneDrive/Documents/GitHub/PracticeForceOne.wiki/PracticeForceOneEncounterTest.md)  
> **Controlling Standard:** OAS-TKT-0197 / Pilot Standards STD-01 & STD-06 / PORTAL-UI-001  
> **Target Practice:** ReCenter Oasis LLC (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`)  
> **Runtime Environment:** Local Parity (`http://localhost:8080/portal/`) or Cloud Staging (`https://practiceforceone.net/portal/`)  
> **Target Persona:** Self-Registering Patient (e.g., Paul Marshall) / Triage Staff Demonstrator

---

## Executive Summary & Workflow Synergy

In PracticeForceOne, clinical documentation does not begin inside the examination room — it begins when the patient completes their online intake in the **Patient Portal**.

This guide is the exact companion to **[`PracticeForceOneEncounterTest.md`](file:///C:/Users/ptm/OneDrive/Documents/GitHub/PracticeForceOne.wiki/PracticeForceOneEncounterTest.md)**. It provides a screen-by-screen, field-by-field manual detailing how to register a cosmetic patient through the portal's native 7-step intake wizard. 

Every demographic attribute, medical reconciliation, clinical allergy, and treatment consent submitted during this portal intake maps directly to the **Clinical Documentation Intelligence Engine (CDIE)** rules and clinical scenarios exercised in `PracticeForceOneEncounterTest.md`:

```mermaid
flowchart LR
    A["<b>1. Portal Intake</b><br/>Patient completes 7-step wizard at /portal/"] --> B["<b>2. Front Desk Triage</b><br/>Staff reviews card in review_registration"]
    B --> C["<b>3. Chart Minting</b><br/>Patient UUID generated (e.g. Paul Marshall)"]
    C --> D["<b>4. Encounter Spawned</b><br/>Chief Complaint & History pre-load"]
    D --> E["<b>5. Encounter Test</b><br/>CDIE awakens from 'Not Assessed' to '100% Ready to Sign'"]
```

---

## 1. System Architecture & Portal Invariants

1. **Practice-Specific Intake Configuration:**  
   ReCenter Oasis LLC is a **cash-pay aesthetic practice**. Unlike the standard medical portal (which contains 2 multi-carrier insurance verification pages), Oasis serves `oasis-portal-intake-default.json`. The two insurance pages are eliminated and replaced with a dedicated **Self-Pay & Payment Authorization** page. Asking cosmetic patients for member IDs and insurance cards creates false expectations of coverage; self-pay practices eliminate insurance intake entirely.
2. **Field Parity & Zero Data Drop:**  
   Every field entered by the patient in the portal maps to a persistent field in the database (`portal_intake_packets`, `patients`, and `encounters.form_data`). Nothing is dropped between the portal form and the clinical chart.
3. **Pre-Authorization of CDIE Rules:**  
   Information entered during registration pre-resolves or properly triggers the 18 CDIE safety rules (such as ptosis baseline alerts, anticoagulant bruising warnings, herpes antiviral prophylaxis, and baseline photography authorization).

---

## 2. Pre-Requisites & Environment Setup

* **Web Browser:** Modern Chromium-based browser (Google Chrome, Microsoft Edge, Brave) with JavaScript enabled.
* **Portal URL:** 
  * Local Development/Parity: `http://localhost:8080/portal/`
  * Staging/Production: `https://practiceforceone.net/portal/`
* **Test Patient Persona:**
  * **Full Legal Name:** Paul Marshall
  * **Date of Birth:** `1982-05-14` (Age: 44)
  * **Email:** `paul.marshall.test@example.com`
  * **Phone:** `(555) 234-8901`
  * **Chief Complaint:** *"Botox for forehead wrinkles and glabellar frown lines"*
  * **Allergies:** Sulfa drugs (Trimethoprim-Sulfamethoxazole)
  * **Current Medications:** Lisinopril 10mg PO daily, Aspirin 81mg daily

---

## 3. Step-by-Step Portal Registration Walkthrough

### Step 0: Portal Gateway & Clinic Selection
1. Open your browser and navigate to the portal landing page:
   ```text
   http://localhost:8080/portal/
   ```
2. Locate the **Clinic Selection** dropdown (`#clinicIdentifier`).
3. Select **ReCenter Oasis LLC** from the dropdown menu.
4. Click the primary action button:
   ```text
   [ Start New Patient Intake ]
   ```
5. The 7-step wizard will initialize and display **Step 1 of 7: Your Information**.

---

### Step 1: Your Information (`identity`)

This screen establishes the patient's legal identity, creates their encrypted portal credentials, and binds the reason for their visit.

#### A. Section: "About You"
* **Clinic:** Pre-selected as `ReCenter Oasis LLC` (Required).
* **Legal First Name:** `Paul` (Required).
* **Legal Last Name:** `Marshall` (Required).
* **Date of Birth:** `1982-05-14` (Required).
* **Gender:** Select `Male` from the dropdown.
* **Best Phone Number:** `555-234-8901`.

#### B. Section: "Create Your Portal Login"
* **Email:** `paul.marshall.test@example.com` (Required).
* **Create Password:** `OasisPass#2026` (Required).
* **Confirm Password:** `OasisPass#2026` (Required).

#### C. Section: "Your Visit"
* **Which treatment are you coming in for?:** Select `Botox Cosmetic (Neurotoxin)` (Required).
* **Today's Appointment:** `Upper Facial Line Rejuvenation (Forehead & Glabella)`.
* **Identity Attestation:** Check `[x] This is me` (Required).

> **Navigation Action:** Click **[Next]** (or **[Send Form]**) at the bottom right to advance to Step 2.

---

### Step 2: Contact Details (`contact`)

Provides legal residential address and emergency contact information.

#### A. Section: "Your Address"
* **Street Address:** `100 Central Avenue`
* **Apt / Suite:** `Suite 4B`
* **City:** `Saint Petersburg`
* **State:** Select `FL` (Florida)
* **ZIP Code:** `33701`

#### B. Section: "Emergency Contact"
* **Contact Name:** `Sarah Marshall`
* **Contact Phone:** `555-234-8999`
* **Relationship:** Select `Spouse`

> **Navigation Action:** Click **[Next]** to advance to Step 3.

---

### Step 3: Payment & Self-Pay Authorization (`payment`)

> [!IMPORTANT]
> **Aesthetic Practice Invariant:** ReCenter Oasis LLC is strictly fee-for-service cash-pay. This page explicitly replaces insurance collection with formal financial responsibility disclosure, satisfying legal truth-in-billing requirements.

#### Section: "Self-Pay & Payment Authorization"
* **Self-Pay Acknowledgment:** Check `[x] I understand cosmetic treatment is not covered by insurance and is my responsibility` (Required).
* **Payment Authorization:** Check `[x] Payment method authorized for treatment`.
* **Membership / Package #:** Leave blank (or enter `OASIS-VIP-MEMBER` if testing member discounts).
* **Promotion Code:** Leave blank (or enter `FIRST-BOTOX-50`).
* **Quote Acknowledgment:** Check `[x] I have received and accept a price quote`.

> **Navigation Action:** Click **[Next]** to advance to Step 4.

---

### Step 4: Treatment History (`treatment_history`)

Captures prior aesthetic treatments to determine safe re-treatment intervals, previous adverse events, and anatomical contraindications.

#### Section: "Previous Cosmetic Treatments" (Every field in exact screen order)

1. **Have you had Botox, Dysport, Xeomin or similar?**
   * **Action:** Check `[x]` (Checked / Yes).
2. **Approximate date of last treatment:**
   * **Action:** Enter `03/15/2026` *(or select March 15, 2026 from the date picker)*.
   * *Clinical Note:* This is exactly 6 months prior, which safely satisfies and clears the 12-week minimum interval required by CDIE rule `AES-NEUROTOXIN-INTERVAL`.
3. **Which product, if you know:**
   * **Action:** Type: `Botox Cosmetic (Allergan)`
4. **Any problems or unwanted effects?:**
   * **Action:** Type: `None. Good aesthetic result without brow drop.`
5. **Have you had dermal fillers?:**
   * **Action:** Leave unchecked `[ ]` (Unchecked / No).
6. **Approximate date of last filler:**
   * **Action:** **Leave blank** (`mm/dd/yyyy` — do not enter a date).
7. **Which areas were treated:**
   * **Action:** **Leave blank** *(do not type anything)*.
8. **Have you had laser, IPL, RF or microneedling?:**
   * **Action:** Leave unchecked `[ ]` (Unchecked / No).
9. **Any cosmetic surgery?:**
   * **Action:** Leave unchecked `[ ]` (Unchecked / No).
10. **Have you EVER had permanent or semi-permanent filler?:**
    * **Action:** Leave unchecked `[ ]` (Unchecked / No).
    * *Critical Safety Invariant:* Permanent silicone or PMMA filler creates a permanent contraindication for certain subsequent injectables and vascular zones. Leaving this unchecked verifies the patient has no permanent foreign filler bodies.

#### Bottom Controls & Navigation Buttons (Step 4 of 7)
* **`[ Return to Home ]`**: Do not click (will exit the intake wizard).
* **`[ ← Back ]`**: Do not click (returns to Payment).
* **`[ Send Form ]`**: **DO NOT CLICK.** This is an early submit control. Clicking "Send Form" here will prematurely submit an incomplete intake before you enter safety screening, goals, and consents!
* **`[ Next → ]`**: **CLICK THIS BUTTON** to proceed to **Step 5 of 7 (Safety Screening)**.

---

### Step 5: Safety Screening & Polypharmacy (`safety`)

Directly populates the patient's clinical safety profile and triggers real-time CDIE rules on Encounter Work Tab 4.

#### Section: "Before We Treat"
* **Are you pregnant?:** Select `No` (Required). *(Satisfies contraindication check `AES-INTENT-PREGNANCY-CHECK`)*.
* **Are you breastfeeding?:** Select `No` (Required).
* **Isotretinoin (Accutane) in last 12 months?:** Leave unchecked `[ ]`.
* **Neuromuscular Conditions (Myasthenia Gravis / ALS)?:** Select `No` (Required).
* **Active Injection Site Infection / Rash?:** Select `No` (Required).
* **Blood Thinners or Daily Aspirin:** Check `[x] Do you take blood thinners or aspirin?` *(Triggers bruising risk advisory `AES-INJECTABLE-ANTICOAGULANT-BRUISING`)*.
* **History of Keloid Scarring?:** Leave unchecked `[ ]`.
* **History of Cold Sores (Herpes Simplex)?:** Check `[x] History of cold sores?` *(Triggers perioral antiviral prophylaxis rule `AES-PERIORAL-HERPES-PROPHYLAXIS`)*.
* **Recent Dental Work (Past 2 Weeks)?:** Leave unchecked `[ ]`.

#### Clinical Allergies & Medications Tables:
* **Allergies Table (`allergyRows`):**
  * Click **[+ Add Allergy]**.
  * **Allergen:** `Sulfa (Trimethoprim-Sulfamethoxazole)`
  * **Reaction:** `Hives, generalized rash`
  * **Severity:** `Moderate`
  * *(Satisfies safety blocker `SAFE-ALLERGY-DOCUMENTED` upon MA verification)*.
* **Current Medications Table (`currentMedicationRows`):**
  * Click **[+ Add Medication]**.
  * Medication 1: `Lisinopril 10mg oral tablet` — Frequency: `Once daily in morning` (Indication: Hypertension).
  * Medication 2: `Aspirin 81mg oral tablet` — Frequency: `Once daily` (Cardioprotective).

#### Bottom Controls & Navigation Buttons (Step 5 of 7)
* Click **`[ Next → ]`** to proceed to **Step 6 of 7 (Your Goals)**.
* *(Note: Do NOT click `[ Send Form ]` yet, as goals and consents remain to be completed).*

---

### Step 6: Patient Goals & Expectations (`goals`)

Captures the patient's chief complaint in their own words.

#### Section: "What You Would Like To Achieve"
* **What bothers you most? (Primary Concern):**  
  ```text
  Botox for forehead wrinkles and glabellar frown lines between eyebrows.
  ```
  *(Required — This string directly populates the Chief Complaint that activates the CDIE rules in Scenario 1 of `PracticeForceOneEncounterTest.md`)*.
* **What would a good result look like to you? (Desired Outcome):**  
  ```text
  Natural softening of forehead furrows and '11' lines without a stiff or frozen appearance.
  ```
* **Event Date / Timeline:** Enter a date 3 weeks out (e.g., `2026-10-05` — Family Wedding).
* **Budget Discussion:** Check `[x] Would you like to discuss packages or payment options?`.

#### Bottom Controls & Navigation Buttons (Step 6 of 7)
* Click **`[ Next → ]`** to proceed to **Step 7 of 7 (Consents & Authorizations)**.
* *(Note: Do NOT click `[ Send Form ]` yet; step 7 contains the statutory legal consents).*

---

### Step 7: Consents & Authorizations (`consents`)

Executes statutory electronic consent forms and sets the marketing privacy tier.

#### A. Section: "Treatment Consent"
* Check `[x] I consent to the cosmetic treatment discussed` (Required).
* Check `[x] I understand the risks, including bruising, swelling, asymmetry and — with filler — rare vascular injury` (Required).
* Check `[x] I understand results vary and no specific outcome is guaranteed` (Required).

#### B. Section: "Photography Authorization"
* Check `[x] I authorize clinical photographs as part of my record` (Required).  
  *(Enables the before/after photographic capture tested in Scenario 8 of `PracticeForceOneEncounterTest.md`)*.

#### C. Section: "Media Use — Separate & Optional"
* **How may your images be used?:** Select **`CHART_ONLY`** (Required).  
  *(Strict privacy tier: authorizes clinical documentation but legally prohibits public or marketing distribution)*.
* **Images may show my face:** Leave unchecked `[ ]`.
* **Digital Signature:** Draw or sign name in the signature canvas (`Paul Marshall`).

#### D. Section: "Privacy (HIPAA)"
* Check `[x] I have received the Notice of Privacy Practices` (Required).

> **Final Submission Action:** Click **`[Save & Finish]`** (or **`[Finish]`**) at the bottom of the screen.

---

### Step 8: Submission Confirmation & Verification

Upon clicking Finish, the portal runtime submits the intake packet to `POST /api/portal/auth/register`.

**Expected On-Screen Confirmation:**
> *"Your registration was submitted. The practice will review your information and reach out to confirm your account."*

**Under-the-Hood System Verifications:**
1. A new user row is created in `portal_users` with status `ACCOUNT_PENDING_REVIEW`.
2. A full JSON intake packet is archived in `portal_intake_packets`.
3. A triage task card is placed into the **Front Desk Kanban** board under the `registration_review` lane.

---

## 4. Front Desk Bridge: From Registration to Encounter Test

To begin the clinical test scenarios documented in **`PracticeForceOneEncounterTest.md`**, clinic staff perform the following 30-second triage handoff:

1. **Log in as Clinic Staff:**
   * Navigate to `http://localhost:8080/ui/kanban.html` (or `/ui/portal-users-cf.html`).
2. **Open Registration Review:**
   * Locate the incoming card for **Paul Marshall** in the `Review Registration` column.
   * Click the card to open the intake review drawer.
3. **Mint Official Patient Chart:**
   * Click **[Accept & Create Patient Chart]**.
   * The system checks for duplicate demographics, generates a permanent Patient UUID (`5b8db007-c323-470a-b7ad-2e023a7ec104`), copies address/emergency contact data, and activates the portal account.
4. **Schedule & Spawn Encounter:**
   * Select service: **Botox Cosmetic (34 Units)**.
   * Provider: **Colette Marchand, NP** (Supervising MD: **Elliot Nazari, MD**).
   * Click **[Create Encounter & Open Chart]**.
5. **Begin Clinical Testing:**
   * The browser opens `http://localhost:8080/ui/encounter-cf.html`.
   * You are now ready to execute **Scenario 1 through Scenario 12** in [`PracticeForceOneEncounterTest.md`](file:///C:/Users/ptm/OneDrive/Documents/GitHub/PracticeForceOne.wiki/PracticeForceOneEncounterTest.md).

---

## 5. Field Parity & CDIE Rule Traceability Matrix

This table proves how each portal registration entry activates and controls the clinical intelligence engine in `PracticeForceOneEncounterTest.md`:

| Portal Intake Field | Registered Test Value | Destination in EHR Chart | CDIE Rule Activated in Encounter Work |
| :--- | :--- | :--- | :--- |
| `primaryConcern` | *"Botox for forehead wrinkles..."* | Tab 1: Chief Complaint | Awakens CDIE from "Not Assessed" -> "In Progress" |
| `selectedService` | `Botox Cosmetic (Neurotoxin)` | Tab 1: Reason for Visit | Triggers `AES-GFE-MISSING` & `AES-INTENT-CONSENT` |
| `lastNeurotoxinDate`| `2026-03-15` (6 mos ago) | Tab 4: Prior Treatment Record | Clears `AES-NEUROTOXIN-INTERVAL` (>= 12 weeks) |
| `bloodThinners` | Checked (`true`) | Tab 5: Medication History | Triggers `AES-INJECTABLE-ANTICOAGULANT-BRUISING` |
| `coldSoreHistory` | Checked (`true`) | Tab 5: Problem List | Triggers `AES-PERIORAL-HERPES-PROPHYLAXIS` |
| `allergyRows` | `Sulfa (Bactrim / TMP-SMX)` | Tab 5: Allergy Reconciliation | Satisfies `SAFE-ALLERGY-DOCUMENTED` upon review |
| `photographyConsent`| Checked (`true`) | Tab 7: Consents & Documents | Authorizes Before Photos (`AES-INTENT-BASELINE-RECORD`) |
| `consentTier` | `CHART_ONLY` | Tab 7: Media Release | Restricts publication; unblocks clinical charting |
| `selfPayAcknowledged`| Checked (`true`) | Tab 4: Financial Authorization | Enforces Zero 837P Insurance Claims Invariant |

---

## 6. Automated Portal Registration Script (Headless E2E)

For automated end-to-end regression testing, you can execute this complete portal registration workflow headlessly using the platform's Chrome DevTools Protocol runner:

```bash
# Execute the portal registration driver from the repository root:
node bin/lib/portal-ui.mjs --selftest
```

Or target ReCenter Oasis LLC directly via Node:

```javascript
import { registerThroughPortalUI } from './bin/lib/portal-ui.mjs';

const result = await registerThroughPortalUI({
  base: 'http://localhost:8080',
  clinicName: 'ReCenter Oasis LLC',
  patient: {
    first: 'Paul',
    last: 'Marshall',
    dob: '1982-05-14',
    email: 'paul.marshall.test@example.com',
    pw: 'OasisPass#2026',
    phone: '555-234-8901',
    story: {
      primaryConcern: 'Botox for forehead wrinkles and glabellar frown lines between eyebrows.',
      allergies: 'Sulfa (TMP-SMX)',
      currentMedications: 'Lisinopril 10mg daily, Aspirin 81mg daily'
    }
  },
  shots: true
});

console.log('Portal Registration Status:', result.ok ? 'SUCCESS' : 'FAILED', result.reason);
```

---

> **Wiki Documentation Standard:** Synchronized with `PracticeForceOneEncounterTest.md`  
> **Source Repository:** `PracticeForceOne.wiki`  
> **Author:** AgentDLP & AgentAesthetics (Clinical Parity & Journey Verification)
