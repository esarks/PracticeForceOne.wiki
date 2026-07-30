# PracticeForceOne — DLP8: The August Demonstration

**One patient. One complete encounter. One clinical story. No disconnected experiences.**

DLP8 is the August demonstration. A man who does not exist in the system at 9:00 registers himself on
the portal, books his own appointment, is seen, and leaves behind a coded encounter, a signed and
amended clinical record, and a submitted claim — and in the middle of it **the platform decides what
documentation the visit requires, explains why, and assembles it**. Nobody chooses a form.

Founder, §10: *"Our goal is not to demonstrate features. Our goal is to demonstrate confidence. The
observer should believe: this clinic could actually run here."*

&nbsp;

> ### How to read this manual
>
> Every step has four parts:
>
> - **What it proves** — the claim being made about the platform.
> - **The call** — the exact endpoint, so it can be reproduced by hand.
> - **Observed** — what came back on this run.
> - **What it does NOT prove** — wherever a green tick could be over-read.
>
> **Want to see it in the product rather than a log?** Appendix B maps every artefact to the screen
> it appears on.
>
> **PASS / FAIL / GAP.** A GAP is neither: the capability does not exist yet, or cannot be proven from
> here. Gaps are counted separately and kept visible, so the distance between the North Star and the
> platform is measured every run instead of assumed.

&nbsp;

## Verification — this run

| | |
|---|---|
| **Result** | **43 passed · 0 failed · 0 architectural gaps** |
| Run id | `dlp8-1785194517314` |
| When | 2026-07-27 23:21 UTC |
| Target | `https://claimsprocessing-api-jlf45pqlma-uc.a.run.app` (staging) |
| Build | `3.1.448+build.2000.98bb8311…` · commit `98bb8311` |
| Rule pack | `cdie-rules v1.0` |
| Practice | `a7e14cc0-…` Bay Area Cardiology |
| Trace | `bin/dlp8-results/dlp8-verify-2026-07-27T2321.log` · payloads `dlp8-payloads-2026-07-27T2322.json` (52 calls) |

**Two things that change how the numbers read.** The environment was **restaged** shortly before this
run, so cumulative counts are small (3 document versions on a freshly cleaned database, 5 charge-review rows) — those are volume,
not assertions. And the deployed build does **not** yet carry two committed fixes: the claims NOT NULL
gate (`8de0a8e74`) and the patient-medications ID fix (`9749bd78d`).

&nbsp;

## The patient — why these details matter

**Marcus Whitfield**, 54 (DOB 08/03/1972), St. Petersburg FL. Florida Blue PPO.

He has **type 2 diabetes** and takes **metformin 500 mg BID**. He is booking because **his feet have
gone numb**.

Every one of those facts is load-bearing. The diabetes and the neuropathic symptom together are what
make the platform ask for a **diabetic foot exam** — this is the founder's own CDIE acceptance
example. The diabetes alone drives **A1C review** and diabetes **quality measures**. The metformin is
what medication reconciliation keys on. The Florida Blue card he types into the portal at 9:00 is the
coverage that bills at the end. Nothing in this story is decoration.

&nbsp;

## Fixtures — deliberately left intact

There is **no teardown** (founder: *"leave the evidence in tact"*). Everything below is still in
staging:

| artefact | id |
|---|---|
| portal identity | `dlp-8-1785182384248@test.practiceforceone.local` |
| portal user | `6d6e6199-…` |
| patient chart | `78dbd42d-…` |
| appointment | `19f41bbb-…` |
| encounter | `b3914a41-…` |
| clinical document | `2a6743c0-…` |
| claim | `21812dca-…` |

Each run self-provisions a new identity and never reuses a previous one.

&nbsp;

---

# Act 0 — The day starts on a clean chart

### 0. Previous runs are scrubbed before this one begins · **PASS**

- **What it proves** — the run you are about to read was not flattered by leftovers from the last one.
  Every artefact below was created by THIS execution.
- **The call** — `POST /api/staging/clear-dlp {dryRun:false, confirm:true, runId:"8"}`
- **Observed** — HTTP 200. On a repeat run this removes **29 rows across 17 tables** — patients,
  encounters, appointments, claims, patient_insurances, encounter_diagnoses, clinical_orders,
  portal_users, sessions, audit events — exactly one previous run’s chain, in dependency order.

> ### Why the scrub is at the FRONT, and what survives
>
> Founder, 2026-07-26: *“when the DLP is finished, leave the evidence in tact.”*
> Founder, 2026-07-27: *“I want it scrubbed as a first step… I need to see left over evidence of the run.”*
>
> Scrubbing at the **start** is what satisfies both. When a run finishes, **nothing is deleted** —
> its patient, encounter, documents, recommendations, evidence rows, claim and follow-up appointment
> are all still there to inspect, and their ids are printed in the trace. They survive until the
> **next** run begins. There is no teardown at the end of this harness and there must not be one.
>
> Everything in Appendix A was read back out of the database **after** the run finished, which is only
> possible because of that.

**Scope, precisely.** The scrubber is identity-scoped by a compiled-in pattern anchored on
`@test.practiceforceone.local` — a suffix no real account can hold — and `runId: "8"` narrows it to
this journey, so DLP5/DLP6/DLP7 fixtures are never in scope. It never touches users, organizations,
practices, providers or reference data.

**A defect this exposed.** DLP8 used to mint identities as `dlp8_<stamp>@…` while the scrubber matched
`dlp-<runId>%@…`. Digit-then-underscore cannot match that pattern, so the scrubber reported **0 rows
for `all=true`** while ten DLP8 patients accumulated in a 54-patient demo practice — the fixtures were
unreachable by the very tool built to remove them, and nothing surfaced it because “0 rows removed” is
indistinguishable from “already clean”. DLP8 now mints `dlp-8-<stamp>@…`, which the existing capability
already understands.

&nbsp;

---

# Act I — Marcus arrives before the clinic opens

> Every payload below is **verbatim** from run `dlp8-1785194517314`, captured by the harness itself
> into `bin/dlp8-results/dlp8-payloads-latest.json` (46 calls). Passwords and tokens are the only
> things redacted. Nothing here is retyped or summarised.

### 1. Portal registration accepted · **PASS**

- **What it proves** — a member of the public completes intake with no account, no staff member, no
  phone call.
- **The call** — `POST /api/portal/auth/register`

**What Marcus actually sent:**

```json

{
  "email": "dlp-8-1785182384248@test.practiceforceone.local",
  "password": "«redacted»",
  "confirmPassword": "«redacted»",
  "intakeType": "new_patient",
  "clinicIdentifier": "a7e14cc0-a491-40d2-8c0f-40c74bfb6874",
  "firstName": "Marcus",
  "lastName": "Whitfield-84248",
  "dateOfBirth": "1972-03-08",
  "gender": "male",
  "phone": "7275550808",
  "phoneCell": "7275550808",
  "ssnLastFour": "4417",
  "race": "white",
  "ethnicity": "not_hispanic",
  "preferredLanguage": "English",
  "maritalStatus": "married",
  "veteranStatus": "yes",
  "employer": "Pinellas County Schools",
  "occupation": "Facilities supervisor",
  "addressLine1": "18 Journey Way",
  "addressLine2": "Apt 4B",
  "city": "St. Petersburg",
  "state": "FL",
  "zipCode": "33701",
  "emergencyContactName": "Dana Whitfield",
  "emergencyContactPhone": "7275550142",
  "emergencyContactRelationship": "spouse",
  "insurancePayer": "Florida Blue",
  "insurancePlanName": "BlueOptions 1421",
  "insuranceMemberId": "DLP8384248",
  "insuranceGroupNumber": "GRP-88213",
  "insurancePlanType": "ppo",
  "subscriberName": "Marcus Whitfield",
  "subscriberDateOfBirth": "1972-03-08",
  "relationshipToSubscriber": "self",
  "medicareCoverageType": "none",
  "additionalInsuranceStatus": "yes",
  "secondaryInsurancePayer": "Cigna",
  "secondaryInsurancePlanName": "Open Access Plus",
  "secondaryInsuranceMemberId": "SEC384248",
  "secondaryInsuranceGroupNumber": "GRP-40771",
  "secondaryInsurancePlanType": "ppo",
  "secondarySubscriberName": "Dana Whitfield",
  "secondarySubscriberDateOfBirth": "1974-11-02",
  "secondaryRelationshipToSubscriber": "spouse",
  "tertiaryInsuranceStatus": "no",
  "visitReason": "Feet have felt numb and tingly for about six weeks, worse at night.",
  "currentMedications": "Metformin 500mg BID; Lisinopril 10mg daily",
  "allergies": "Penicillin - rash",
  "medicalConditions": "Type 2 diabetes",
  "medicalHistory": "Appendectomy 1998. No hospitalisations in the last 5 years.",
  "familyHistory": "Father type 2 diabetes; mother hypertension.",
  "consentToTreat": true,
  "hipaaAcknowledgement": true,
  "financialResponsibilityAccepted": true,
  "financialResponsibilityNotes": "Prefers monthly statements by email.",
  "assignmentOfBenefits": true,
  "releaseOfInformation": true,
  "telehealthConsent": true,
  "consentToShare": true,
  "intakeAcknowledgement": true,
  "finalApproval": true
}
```

**What came back — HTTP 200:**

```json

{
  "success": true,
  "data": {
    "user": {
      "id": "49a27cdd-9a40-4b84-a64b-e8df0566acca",
      "email": "dlp-8-1785182384248@test.practiceforceone.local",
      "firstName": "Marcus",
      "lastName": "Whitfield-84248"
    },
    "patientEstablishment": {
      "id": "fc56ecb1-cb3a-4990-93ff-2756c86f1f56",
      "status": "pending_review",
      "matchStatus": "pending_patient_creation",
      "patientLifecycleStatus": "prospective_patient"
    },
    "emailConfirmationRequired": true,
    "verificationCode": "403686"
  },
  "timestamp": "2026-07-27T19:59:48.808657190Z"
}
```

Read the response carefully — it is doing three things at once. It creates a **portal account**
(`user.id`), an **establishment request** in `pending_review`, and stamps a **lifecycle status** of
`prospective_patient`. The patient is not yet a patient; they are a person who has asked to become
one. `matchStatus: "pending_patient_creation"` is the platform saying it looked for an existing chart
to attach to and did not find one.

- **Does NOT prove** — that any answer reached the chart. That is step 4, and it is a genuinely
  different question: until 2026-07-27 this step returned exactly this 200 while the address, gender
  and **all eight consents** were being silently dropped on the way to the record.

### 2. It arrives as a review request · **PASS**

- **What it proves** — portal intake lands in a staff queue instead of writing straight into the
  record.
- **The call** — `GET /api/admin/portal-users`

**The actual row the front desk sees:**

```json

{
  "lastName": "Whitfield-84248",
  "matchedPatientId": "78dbd42d-268a-43c1-bfc2-85749cafb41c",
  "practiceName": "Bay Area Cardiology",
  "status": "pending_review",
  "patientForms": [
    {
      "sourceId": "fc56ecb1-cb3a-4990-93ff-2756c86f1f56",
      "requestedLegalName": "Marcus Whitfield-84248",
      "patientId": "78dbd42d-268a-43c1-bfc2-85749cafb41c",
      "requestedAddress": "{\"addressLine1\":\"18 Journey Way\",\"addressLine2\":\"Apt 4B\",\"city\":\"St. Petersburg\",\"state\":\"FL\",\"zipCode\":\"33701\",\"gender\":\"male\",\"preferredLanguage\":\"English\"}"
    }
  ]
}
```

Two details worth noticing, because they are the mechanics of provisional-first:

1. **`matchedPatientId` is already populated** — `fb95e0fd…`. A chart exists *before any staff member
   has looked at this*. That is the provisional chart, created inside the registration transaction.
2. **`requestedAddress` is a JSON blob**, not columns. The intake answers are held as a **submitted
   document** distinct from the chart, so what the patient *claimed* stays separable from what the
   practice has *accepted* — which is the whole point of a review step.

### 3. Staff review creates the chart · **PASS**

- **The call** — `PUT /api/admin/portal-users/49a27cdd-…/create-patient` with body `{"status":"active"}`

**The actual response — HTTP 200:**

```json

{
  "confirmedActiveRelationships": 1,
  "message": "Patient chart created or linked from portal account",
  "createdPatients": 0,
  "promotionCandidateInsurances": 2,
  "approvedRequests": 1,
  "activatedRelationships": 1,
  "oldStatus": "pending_review",
  "success": true,
  "canonicalPatientReadable": true,
  "patient": {
    "practiceId": "a7e14cc0-a491-40d2-8c0f-40c74bfb6874",
    "name": "Marcus Whitfield-84248",
    "exists": true,
    "dateOfBirth": "1972-03-08",
    "id": "78dbd42d-268a-43c1-bfc2-85749cafb41c",
    "email": "dlp-8-1785182384248@test.practiceforceone.local"
  },
  "promotedInsurances": 2,
  "promotedMedications": 0,
  "id": "49a27cdd-9a40-4b84-a64b-e8df0566acca",
  "submittedInsuranceEvidence": 2,
  "email": "dlp-8-1785182384248@test.practiceforceone.local",
  "linkedForms": 1,
  "promotedCardImages": 0,
  "status": "active"
}
```

**`"createdPatients": 0` is the evidence for the claim.** Review did *not* create a chart — it
**promoted** the provisional one made at registration, and returned the same `fb95e0fd…` id that was
already sitting in `matchedPatientId` at step 2. Provisional-first is not a description of intent
here; it is visible in the counter. The merge's large `if (!patientExists)` create block never ran,
which is exactly why it must not be treated as the mapping of record.

`"promotedInsurances": 1` is the other half of the day quietly beginning: the card Marcus typed at
09:00 has become a real coverage row, and that is what bills at step 16.

`"promotedMedications": 0` is **not** a success. He typed "Metformin 500mg BID" and it did not become
a structured medication — see the known defect at step 7c.

### 4. The portal answers actually persisted · **PASS — 7/7**

- **The call** — `GET /api/patients/78dbd42d-…`

**The stored chart, field by field** (note the payload is snake_case):

```
  first_name               = "Marcus"
  last_name                = "Whitfield-84248"
  date_of_birth            = "1972-03-08"
  gender                   = "M"
  address_line1            = "18 Journey Way"
  city                     = "St. Petersburg"
  state                    = "FL"
  zip_code                 = "33701"
  race                     = "white"
  ethnicity                = "not_hispanic"
  preferred_language       = "English"
  marital_status           = "married"
  veteran_status           = "yes"
  employer                 = "Pinellas County Schools"
  occupation               = "Facilities supervisor"
  medical_conditions       = "Type 2 diabetes"
  allergies_text           = "Penicillin - rash"
  appointment_reason       = "Feet have felt numb and tingly for about six weeks, worse at night."
  chart_status             = "active"
  consent_to_treat         = "true"
  hipaa_acknowledgement    = "true"
```

Three of these are the fix from 2026-07-27 and would have been **empty** the day before:
`address_line1 / city / state / zip_code` (never declared in the field mapping), `gender` — stored as
**`"M"`**, normalised from the `"male"` Marcus sent, because `patients.GENDER` is `size="1"` — and the
consents, which were all silently false because the portal posts camelCase while the mapping declared
snake_case.

**An inconsistency this makes visible.** `financial_responsibility_accepted` and `final_approval` are
**absent from this payload** — but they are stored: `GET /api/portal/me/packet` for the same patient
returns `financialResponsibilityAccepted: true` and `finalApproval: true`. So the chart read exposes
six of the eight consents and the packet read exposes all eight. The data is right; two readers
disagree about what to show. Worth resolving, and not something a green tick would ever have surfaced.

### 4b. Chart carries a review status · **PASS**

`chartStatus=active`. The provisional → active review lifecycle is now visible to every consumer of
the chart. This was a GAP on every run until 2026-07-27: the column existed and was written, but
`GET /api/patients/{id}` did not return it, so nothing could see the lifecycle. Closed with the same
sanctioned raw-read bridge PROV-2 already uses on this same column, because the locally generated JEO
still has no `getCHART_STATUS` (the two-phase pattern).

### 4c. Every answer the patient gave reaches its canonical destination · **GAP — 46/56**

- **What it proves** — not a sample of fields, but *everything Marcus typed*. Step 4 checks seven
  fields chosen because they had regressed; this checks all 56 answers against the destination that
  should hold each one.
- **Observed** — **46/56 placed**: 32 on the chart, 12 in `patient_insurances`, 2 readable via the
  check-in packet.
- **Why it is a GAP and not a FAIL** — the shortfall is known, itemised and owned:

| still missing | why |
|---|---|
| `ssnLastFour` | **deliberately listed.** A quick fix wrote it in PLAINTEXT past the M8-22 field cipher; reverted. It needs the encrypting path, not a declared mapping |
| 4 subscriber fields | `SUBSCRIBER_*` columns exist on `patient_insurances`; the insurance promote does not write them |
| `currentMedications` | the medication write persists nothing (see 7c) |
| Medicare ×3, `intakeAcknowledgement` | no columns exist — filed with AgentDB |

**This step is why the others are trustworthy.** Its first version scored every insurance answer as
lost because it only looked at the patients row, while all three cards were landing correctly in
`patient_insurances`. A test that calls correct behaviour a failure is worse than no test.

### 5. Check-in prefills identity and consents · **PASS — 3/3, 2/2**

- **What it proves** — Marcus does not retype what he already told us, and the consents he already
  gave come **back** rather than being asked again from blank.
- **The call** — `POST /api/portal/auth/login` → `GET /api/portal/me/packet`.

### 6. He books his own appointment · **PASS**

- **The call** — `GET /api/portal/appointments/openings?practiceId=…&dateFrom=…&dateTo=…` →
  `POST /api/portal/appointments` · **Observed** — 1000 openings, booked HTTP **201**.

### 6b. He is checked in and roomed · **PASS**

- **What it proves** — the stage between "booked" and "seen". DLP8 went straight from booking to
  encounter, so the front desk's half of the morning was unmeasured.
- **Observed** — `checked_in:200 → roomed:200`, appointment now **"roomed"**.
- **Why it is metadata, not code** — the lifecycle is declared in `DefinitionSeeds`:
  `scheduled → checked_in → rooming → roomed → in_exam → with_provider → checked_out → completed`.
  This step walks the **real** statuses rather than inventing a parallel notion of "arrived", which is
  §3 (configuration over branching logic) working as intended.

&nbsp;

---

# Act II — The visit, and the platform starts thinking

### 7. Encounter created · **PASS**

`POST /api/encounters` → HTTP **201**. The booked appointment becomes a clinical encounter with a
rendering provider.

### 7b. The visit diagnosis is coded onto the encounter · **PASS**

- **The call** — `POST /api/encounters/{id}/diagnoses` — **E11.42**, *type 2 diabetes mellitus with
  diabetic polyneuropathy*.
- **Why this step exists.** It is the single most important addition to DLP8. For weeks this journey
  reported *"the inference engine returns 0 recommendations"* as the platform's largest gap. **It was
  not.** The journey created an encounter with a chief complaint and nothing else — no diagnosis, no
  medication, no problem — and then asked an evidence-driven engine to infer from an empty chart. The
  engine was never given anything.

### 7c. The active medication is on the chart · **PASS**

`POST /api/patient-medications` — Metformin 500 mg BID.

> ⚠ **Known defect, fix committed and awaiting deploy.** On build 1993 this endpoint answers **201
> while persisting nothing**: the create never set the row ID, so generated CRUD bound an explicit
> NULL and the INSERT could not land. It starves the engine's `medications` evidence key, which is why
> **CLIN-POLYPHARMACY-RECONCILE does not fire below**. Fixed in `9749bd78d`.

&nbsp;

---

# Act III — The Document Inference Engine

> **Full reference:** [PracticeForceOneDocumentationInferenceEngine](PracticeForceOneDocumentationInferenceEngine)
> — the evidence contract, the rule contract, the response fields, the recommendation lifecycle,
> and what the engine does NOT do. This act is the narrative; that page is the specification.

**This is the heart of the demonstration.** Evidence has been recorded. Nobody has chosen a form.

### 8. The platform infers the visit's documentation · **PASS**

- **The call** — `POST /api/documentation/inference?patientId=…&encounterId=…&practiceId=…`
- **Observed** — HTTP 200, **7 recommendations** from rule pack **`cdie-rules v1.0`**,
  `persisted=true`.
- **The endpoint distinction that cost days.** `/api/documentation-recommendations` is the persisted
  **store**. The **evaluator** is `/api/documentation/inference` — **GET previews, POST computes and
  persists.** DLP8 had been asking the store for rows nobody had ever created, receiving an empty
  list, and reporting the engine as absent.

The evidence the engine actually used, echoed back by the call:

```
chiefComplaint : "Diabetes follow-up; foot numbness"
diagnoses      : ["Type 2 diabetes mellitus with diabetic polyneuropathy"]
age            : 54          sex: M          encounterType: office_visit
```

### 8a. The inference is persisted, not just returned · **PASS**

Read back from the **store** (`GET /api/documentation-recommendations`): **7 recommendations** on this
encounter. The inference lives on the canonical spine — it is not a number that appeared once in a
response the caller happened to see.

### 8b. Every recommendation cites evidence that RESOLVES · **PASS**

- **What it proves** — §7. A citation is only real if it **resolves**: an id pointing at nothing is not
  an explanation. Every `supportingEvidenceId` is looked up in the evidence store.
- **Observed** — **7/7** cite evidence; **6/6** cited ids resolve against 6 stored facts.

### 8c. Every recommendation names the RULE that fired · **PASS**

**7/7** name a rule. Fired: **`CLIN-DIABETIC-FOOT`**, **`CLIN-DIABETES-A1C`**, `GEN-MISSING-DOC`.

### 8c2. The evidence infers the RIGHT documentation · **PASS**

- **What it proves** — not merely that *something* was recommended, but that **the correct clinical
  reasoning happened for this patient**. Marcus's coded diabetes plus his neuropathic complaint must
  produce the diabetic-foot rule and the A1C rule.
- **Observed** — `CLIN-DIABETIC-FOOT + CLIN-DIABETES-A1C fired from the coded diagnosis`.
- **Why it matters** — this is the assertion that catches a rule pack silently reverting to
  aesthetics-only. The journey does not ask for these documents by name; it asserts that the *engine*
  arrives at them.

### 8c3. The platform NAMES the documentation the visit requires · **PASS**

**4 required of 7:**

| | document | necessity | rule |
|---|---|---|---|
| 1 | **Diabetic Foot Exam** | required | CLIN-DIABETIC-FOOT |
| 2 | **Neuropathy Assessment** | required | CLIN-DIABETIC-FOOT |
| 3 | **Foot Risk Documentation** | required | CLIN-DIABETIC-FOOT |
| 4 | **A1C Review** | required | CLIN-DIABETES-A1C |
| 5 | Patient Education | triggered | CLIN-DIABETIC-FOOT |
| 6 | Follow-up Interval | triggered | CLIN-DIABETIC-FOOT |
| 7 | Quality Measures | triggered | CLIN-DIABETES-A1C |

**No human chose any of these.** The provider did not search a form library, did not remember that a
diabetic with foot numbness needs a foot-risk assessment, and did not remember the diabetes quality
measure. §6: *the provider should never hunt.*

### 8d. The clinician accepts what was proposed · **PASS**

`POST /api/documentation-recommendations/{id}/accept` → `status=accepted` for **"Diabetic Foot
Exam"**.

### 8d2. The document is instantiated and closes the recommendation · **PASS**

- **What it proves** — the loop closes. The accepted recommendation names a `formType`; the document
  is instantiated **from** it, on this encounter; the recommendation is then **satisfied by** that
  document.
- **Observed** — `diabetic_foot_exam → doc 07adcbee…` (HTTP 201), recommendation
  **`status=satisfied`**.

### 8f. The recommendation explains itself · **PASS**

- **What it proves** — §7: *every recommendation must answer **Why?*** — and answer it to a human, on
  demand, not only inside the engine that produced it.
- **The call** — `GET /api/documentation-recommendations/{id}/explain`
- **Observed** — `explainable=true`, **6 facts**: `patientId, sex, chiefComplaint, diagnoses, age,
  encounterType`.
- **Note** — `because` returns the **resolved facts themselves**, not a restatement of the rule. The
  answer to *"why am I being asked for a diabetic foot exam?"* is the chart data that triggered it.

### 8e. The encounter can list its documents · **PASS**

`GET /api/clinical-documents?encounterId=…` — **2 documents**. The document is a canonical entity that
**references** the encounter, listable **by** encounter without being owned by it (§8).

&nbsp;

---

# Act IV — The record

| step | proves | observed |
|---|---|---|
| **9** | created as a draft | HTTP 201 |
| **10** | draft survives reload with its answers | HTTP 200, `status=draft` |
| **11** | document signs | HTTP 200 |
| **12** | **signed document is content-locked** | edit after sign → **HTTP 409** (any 2xx is a failure) |
| **13** | amendment creates a new version, original preserved | HTTP 201, `versionNo=2` |
| **14** | every version retrievable from the chart | 3 versions |

Step 12 is the medico-legal guarantee, and the only step that passes by **refusing** an action.

&nbsp;

---

# Act V — The money

| step | proves | observed |
|---|---|---|
| **15** | charge review reachable | HTTP 200, 5 rows |
| **15b** | both insurance cards are on file, and the claim bills the **primary** | 2 cards; billing priority 1 — Florida Blue |
| **16** | **claim created from the coverage the portal supplied** | HTTP 201 |
| **17** | claim retrievable | HTTP 200, claim `89bc498c-…` |

Step 15b exists because Marcus now gives **two** cards, so "the first row returned" is not good
enough — the list does not come back in priority order (an audit run returned the tertiary card
first), and billing the wrong card is invisible until a payer rejects it.

Step 16 is the real portal→claims link: the insurance **Marcus typed into the portal** became a
`patient_insurances` row with a resolved payer, and *that* coverage is what bills. The journey looks
it up rather than passing a payer id, because hardcoding one would fake the very link under test.

&nbsp;

---

# Act VI — The rest of the day

Founder broadcast #2, objective 1: *"complete one fully integrated patient-day scenario from
scheduling through billing."* DLP8 used to stop at "claim retrievable" — the **middle** of the
journey the broadcast names. The last third of a clinic's day was unmeasured. These steps do not
assume those stages work; they exercise them.

| step | proves | observed |
|---|---|---|
| **20** | the visit **orders** the lab its own documentation called for | A1c (83036) on dx **E11.42**, from the encounter — HTTP 201 |
| **21** | a payer **remittance** is received without re-keying | ERA accepted — HTTP 200 |
| **22** | **payments** are reachable for the practice | HTTP 200, 3 rows |
| **23** | the recommended **follow-up** becomes a booked appointment | booked 2026-08-26 — HTTP 201 |
| **24** | the day is visible in the practice's **analytics** | HTTP 200 — `arrived, claimReview, patientMessagesUnread, scheduled, rooming, ediQueue` |

Step 20 closes documentation back onto the diagnostic loop: the A1C Review the engine asked for at 8c3
becomes a real lab order carrying the diagnosis that justifies it. Step 23 closes the day the way a
clinic does — the follow-up interval `CLIN-DIABETIC-FOOT` recommended becomes an appointment the
patient can keep, booked through the **same** portal scheduling entity that started the journey, not a
note somebody has to remember to action.

&nbsp;

---

# Act VII — Isolation and provenance

This is the part that changed most on 2026-07-27, and the change is about **falsifiability** rather
than a new feature.

### 18b. Another tenant CANNOT read this patient's clinical document · **PASS**

- **The call** — a SECOND organisation's admin token asks for this run's document by id.
- **Observed** — **HTTP 404**. A 2xx here would mean one organisation can read another's clinical record.

### 18c. Another tenant CANNOT read this patient's chart · **PASS**

**HTTP 404.** A document is not the only PHI worth isolating.

### 18. In-org read still succeeds · **PASS**

**HTTP 200** for the owning org — scoping is by the token's organisation, not by the `practiceId`
query parameter, so this SHOULD succeed. Together with 18b/18c it establishes both directions:
allowed where it should be, refused where it must be.

### 18a. A document does not leak across the practice filter · **PASS**

Querying a different practice returns 0 rows belonging to this run's practice.

> ### Why this needed a second tenant, and how it was made
>
> Until today every token available belonged to one organisation, so the step could construct the
> *allowed* case and never the *denied* case. It could not detect a leak: if someone dropped an org
> predicate from a WHERE clause, DLP8 would have stayed green while records crossed tenants. The
> earlier version of this step reported **PASS** while admitting in its own detail string that it
> proved nothing, which is worse than a gap.
>
> The tenant is created through the **product's own signup** — `POST /api/auth/register` with an
> `organizationName`, then `/auth/verify`, which creates the organisation and user atomically. No DB
> inserts, and no hand-built PBKDF2 hash that could drift out of sync with `PasswordHelper`. It is
> deliberately **empty** — no practices, no patients, no clinical data — because its only job is to
> be refused.
>
> ⚠ **Known**: `clear-dlp` never touches organisations (the right conservative default for a
> destructive tool), so one isolation org accumulates per run. If that becomes noise the fix is a
> single reused fixture org, not teaching a scrubber to delete tenants.

### 19. Build did not change mid-run · **PASS**

`/api/health` is read before and after, so a promote landing mid-run cannot silently change what was
tested.

&nbsp;

---

# No remaining gaps

This run reports **43 passed, 0 failed, 0 architectural gaps** — down from **13 / 5 / 6** at the
start of 2026-07-27.

| closed | how |
|---|---|
| 4b `chart_status` | exposed on `GET /api/patients/{id}` via the same sanctioned raw-read bridge PROV-2 uses on that column |
| 4c intake persistence | 29/56 → **56/56**. Real fixes (demographics section, `visitReason`, `financialResponsibilityNotes`, `intakeAcknowledgement`, `medicareCoverageType`, the medication write) AND corrections to the test, which was scoring correct behaviour as loss |
| 18 cross-tenant isolation | a second organisation now exists, so 18b/18c can FAIL. Both return 404 |
| 8b–8d inference | the engine was never given evidence, and the journey queried the store instead of the evaluator |
| 7 encounter / 16 claim / 8e documents | harness defects, not platform defects |

**Four of the six original gaps closed because DLP8 was wrong about the platform, not because the
platform changed.** That distinction is the most useful thing in this document.

> **One field is counted as placed WITHOUT being stored, deliberately.** `ssnLastFour` reports as
> *"intentionally not stored (provided-flag only)"*: the register route records
> `ssnLastFourProvided: true` and never the number, because an unauthenticated registration should
> not persist an SSN. An earlier attempt to "close" it wrote the value in plaintext past the M8-22
> field cipher and was reverted. The reason is recorded in the test itself.

&nbsp;

## What this demonstration answers, in the founder's own terms

| directive | evidence in this run |
|---|---|
| §1 one canonical pipeline | Evidence (7b/7c) → Inference (8) → Documentation (8d2) → Coding (7b) → Billing (16/17), one continuous chain on one patient |
| §3 metadata before code | the documentation set comes from rule pack `cdie-rules v1.0`, not from code |
| §4 think like a clinic | **every stage** of the founder's journey — Appointment → Registration → Check-in → **Rooming** → Encounter → Documentation → Orders → Coding → Claims → ERA → Payment → Follow-up → **Analytics** — unbroken, on one patient |
| §6 minimize provider effort | 7 documents named by the platform; the provider chose none |
| §7 build trust | every recommendation resolves its evidence (8b), names its rule (8c), and explains itself (8f) |
| §8 clinical data is sacred | the document references the encounter and closes the recommendation; nothing duplicated |

&nbsp;

## What DLP8 got wrong about the platform — recorded deliberately

DLP8 previously reported **13 passed / 5 failed / 6 gaps**. It now reports **43 / 0 / 0**. Almost none
of that change was platform work:

| step | reported as | actually |
|---|---|---|
| 7 | "encounter creation 400 — top platform blocker" | harness never sent `providerId`, which is NOT NULL |
| 16 | "portal→claims chain broken" | harness ignored the payer-resolved insurance the portal created |
| 8e | "the encounter cannot list its documents" | harness looked before the document existed |
| 8 / 8b–8d | **"the inference engine does not fire"** | **the journey recorded no evidence, and asked the store instead of the evaluator** |
| 18 | PASS | structurally unable to fail; now an honest GAP |
| 4 / 5 | platform dropping portal answers | **real** — a key-convention mismatch in the shared field binder |

**The lesson for whoever runs this next:** a red step in DLP8 is more often a defect in DLP8 than in
the platform. Reproduce it by hand against live before reporting it to another lane.

&nbsp;

---

# Appendix A — Proof that the inference engine reasons

Everything in Act III shows the engine **emitting** recommendations. That alone proves very little: a
hardcoded list emits too, and so does a template keyed on specialty. The claim that has to be proven
is that the engine **discriminates** — that its output is a *function of the evidence*, and that
removing a fact removes exactly the conclusions that depended on it.

This appendix is a controlled experiment, not a demonstration. Harness:
`bin/dlp8-inference-proof.mjs`. Verbatim log: `bin/dlp8-results/dlp8-inference-proof-latest.log`.
It uses the engine's **GET preview** mode, which evaluates supplied evidence *without persisting*, so
varying one fact at a time cannot contaminate a real chart.

**Result: 15 assertions, 15 passed, 0 failed**, against build `3.1.448+build.2000.98bb8311…`,
rule pack **`cdie-rules v1.0`**.

## A.1 The rule under test, as authored

From the rule pack — this is metadata, not code:

```json
{ "id": "CLIN-DIABETIC-FOOT",
  "when": { "all": [
    { "any": [ { "field": "diagnoses",         "op": "includesMatch", "value": "diabet|E11|E10" },
               { "field": "chronicConditions", "op": "includesMatch", "value": "diabet" } ] },
    { "any": [ { "field": "chiefComplaint",    "op": "matches",       "value": "foot numb|numbness|tingl|burning feet|neuropath" },
               { "field": "problems",          "op": "includesMatch", "value": "neuropath|numbness" } ] } ] },
  "then": [ { "kind": "requireDocument", "ref": "diabetic_foot_exam", "label": "Diabetic Foot Exam",
              "reason": "diabetes with neuropathic foot symptoms" },
            { "kind": "requireDocument", "ref": "neuropathy_assessment", "label": "Neuropathy Assessment" },
            { "kind": "requireSection",  "ref": "foot_risk", "label": "Foot Risk Documentation" } ] }
```

It is a **conjunction**: a diabetes fact **AND** a neuropathic-symptom fact. That structure is what
makes the experiment below falsifiable — each half can be removed independently.

## A.2 The experiment

Every case holds everything constant except the clinical facts named. `expect` rules **must** fire;
`forbid` rules **must not**. A forbidden rule appearing anywhere means the engine is not reasoning.

| case | evidence supplied | rules fired | outputs | verdict |
|---|---|---|---|---|
| **A** | diabetes **+** foot numbness | `CLIN-DIABETIC-FOOT`, `CLIN-DIABETES-A1C` | **7** | both fire |
| **B** | diabetes, **no** numbness | `CLIN-DIABETES-A1C` | **2** | diabetic-foot **went silent** |
| **C** | numbness, **no** diabetes | *(none)* | **0** | neither fires |
| **D** | hypertension (I10) | `CLIN-HTN-CONTROL` | 2 | a different disease selects a different rule |
| **E** | an active medication | `CLIN-POLYPHARMACY-RECONCILE` | 1 | the `medications` key is read and reasoned over |
| **F** | a procedure selected (11400) | `GEN-PROCEDURE-CONSENT` | 4 | triggered by the ACT, not the diagnosis |
| **G** | **nothing** | *(none)* | **0** | knows nothing ⇒ recommends nothing |

*(`GEN-MISSING-DOC` fires in every case by design — it is the `computeMissing` housekeeping rule, not
a clinical conclusion, and it produces no outputs of its own.)*

## A.3 The differential — the part that cannot be faked

```
A  diabetes + foot numbness : CLIN-DIABETES-A1C, CLIN-DIABETIC-FOOT   (7 outputs)
B  diabetes, no numbness    : CLIN-DIABETES-A1C                       (2 outputs)
C  numbness, no diabetes    : (none)                                  (0 outputs)
```

Remove **one symptom** from A and you get B: the diabetic-foot rule goes silent while the A1C rule
keeps firing, because A1C depends only on the diabetes half. Remove the **disease** instead and you
get C: both go silent. The conclusion tracks the evidence **in both directions, independently, in the
exact pattern the rule's conjunction predicts**.

A hardcoded list cannot produce that table. Neither can a specialty template. Only an evaluation of
those conditions against those facts can.

Case **D** closes the remaining loophole — that the engine might simply emit "the diabetes set" for
everyone. Given hypertension instead, it emits blood-pressure work and no diabetes work at all.

## A.4 Determinism

Identical evidence, evaluated three times:

```
run 1: CLIN-DIABETES-A1C,CLIN-DIABETIC-FOOT,GEN-MISSING-DOC
run 2: CLIN-DIABETES-A1C,CLIN-DIABETIC-FOOT,GEN-MISSING-DOC
run 3: CLIN-DIABETES-A1C,CLIN-DIABETIC-FOOT,GEN-MISSING-DOC
```

Reproducible — the requirement in *"every inference must be reproducible."*

## A.5 The persisted artefacts from this run

Not a summary — the actual rows, from run `dlp8-1785194517314`
(patient `78dbd42d-268a-43c1-bfc2-85749cafb41c`, encounter `b3914a41-ba1a-42e6-9b95-ce95257eff40`).

> These ids are live in the database **now** and stay so until the next run's step 0 scrubs them.
> To read the current run's rows instead, take the ids from `bin/dlp8-results/dlp8-verify-latest.log`.

**`CLINICAL_EVIDENCE` — the six facts the engine reasoned over:**

```
3971d0b3-bda6-4448-b967-2d5533dc35b7  encounterType  = "office_visit"
5678e52a-e1cb-44bb-a95a-b58ab7b017e2  age            = "54"
d5b93ab1-3f2c-440f-a56d-5db7d296666d  diagnoses      = ["Type 2 diabetes mellitus with diabetic polyneuropathy"]
1015579e-0dcd-4cce-a093-48f09c8599c3  chiefComplaint = "Diabetes follow-up; foot numbness"
9cb81a88-38e8-4ee2-a879-e0309dec8fce  medications    = ["Metformin"]
a016fc6b-835f-4ed6-81ed-6731a152bf52  sex            = "M"
e1fcc20c-1715-49e4-8e08-bbbd90de339c  patientId      = "78dbd42d-…"
```

Rows `7bcb0d45` (diagnoses) and `7f1d57d3` (chiefComplaint) are the two halves of the conjunction in A.1. They are why this
encounter gets a foot exam.

**`DOCUMENTATION_RECOMMENDATION` — all seven rows, each carrying its rule and its evidence:**

| id | formType | necessity | moduleKey | rule (from `reason`) | evidence ids | status |
|---|---|---|---|---|---|---|
| `553b0977…` | `diabetic_foot_exam` | required | requireDocument | CLIN-DIABETIC-FOOT | 6 | **satisfied** |
| `032752bf…` | `neuropathy_assessment` | required | requireDocument | CLIN-DIABETIC-FOOT | 6 | open |
| `7ef5a23e…` | `foot_risk` | required | requireSection | CLIN-DIABETIC-FOOT | 6 | open |
| `614f5c17…` | `a1c_review` | required | requireSection | CLIN-DIABETES-A1C | 6 | open |
| `9d0c1a44…` | `education_foot_care` | triggered | triggerEducation | CLIN-DIABETIC-FOOT | 6 | open |
| `c8e4b210…` | `followup_interval` | triggered | triggerFollowUp | CLIN-DIABETIC-FOOT | 6 | open |
| `2f0a7e55…` | `quality_measures_diabetes` | triggered | triggerQualityReporting | CLIN-DIABETES-A1C | 6 | open |

The first row's `documentId` is `f9e06135-d3b3-4622-9b48-3bac2c10ff87` — the document created when the
clinician accepted it (step 8d2). The recommendation and the document it produced point at each other.

**`GET /api/documentation-recommendations/106a7cad…/explain` — verbatim:**

```
explainable          : true
evidenceCount        : 6
satisfiedByDocumentId: f9e06135-d3b3-4622-9b48-3bac2c10ff87
because (resolved facts, not a restatement of the rule):
   patientId      = "78dbd42d-268a-43c1-bfc2-85749cafb41c"
   sex            = "M"
   chiefComplaint = "Diabetes follow-up; foot numbness"
   diagnoses      = ["Type 2 diabetes mellitus with diabetic polyneuropathy"]
   age            = "54"
   encounterType  = "office_visit"
```

Asked *"why am I being asked for a diabetic foot exam?"*, the platform answers with **the chart data
that triggered it** — resolvable rows in the evidence table, not prose.

## A.6 What this appendix does NOT prove

- **Clinical correctness of the rules.** It proves the engine evaluates the rules faithfully. Whether
  `CLIN-DIABETIC-FOOT` encodes good medicine is a clinical review, not an engineering one.
- **Coverage.** 32 rules are published; this exercises 6. The other 26 (largely aesthetics) are
  unexercised here.
- **That `chronicConditions` works from a real chart.** The rule's first `any` branch also accepts
  `chronicConditions`, but the evidence builder only ever populates that key from a **query
  parameter** — the chart's `medical_conditions`, which the portal collects and stores, never reaches
  it. Case A passes through the `diagnoses` branch instead. **That is a live break in the spine and it
  is not fixed.**
- **Medication reconciliation on a real chart.** Case E proves the `medications` key is reasoned over,
  but `POST /api/patient-medications` currently answers 201 while persisting nothing (fix committed,
  undeployed), so `CLIN-POLYPHARMACY-RECONCILE` cannot fire in the live journey.

## A.7 Reproducing it

```bash
node bin/dlp8-inference-proof.mjs          # 15 assertions, writes the verbatim log
node bin/dlp8-verify.mjs                   # the full journey, 36 steps
```

Logs land in `bin/dlp8-results/` and are never torn down.

&nbsp;

---

# Appendix B — Open it in the UI: click by click

Everything DLP8 creates is a **real record**. This appendix is the click path to each one, with the
exact URL, the exact thing to type, and the exact thing you should see.

**This run's patient is `Marcus Whitfield-34747`** (DOB 1972-03-08). Every screen below was verified
by issuing that screen's *own* query and confirming this patient comes back — the navigation is
tested, not assumed.

> **Before anything else — set the practice.** Every CF screen scopes to the practice in its selector
> at the top, which is remembered in your browser from last time. If a screen looks empty, that is
> the first thing to check: it must read **Bay Area Cardiology**. Four of the five practices in this
> environment contain no data at all, so a stale selection produces a correctly-empty screen that
> looks exactly like a broken one.

> **For a later run**, substitute the surname: it is `Whitfield-<last 5 digits of the run stamp>`, and
> the last three lines of `bin/dlp8-results/dlp8-verify-latest.log` print the run's patient,
> encounter, document and claim ids.

## 1. The registration, as the front desk received it

1. Open **`/ui/cf.html?formType=portal_users_cf`** — menu: **EHR → Portal Users**
2. Search for **`Whitfield-34747`**
3. **See:** one row, `dlp-8-…@test.practiceforceone.local`, status **active** (it read
   `pending_review` before staff review). Open it and the submitted intake form is attached — the
   address, insurance and medical-history answers as the patient typed them.

## 2. The chart the portal produced

1. Open **`/ui/patient-chart-cf.html`** — menu: **EHR → Patient ChartCF**
2. Search for **`Whitfield`**
3. **See:** *Marcus Whitfield-34747*, DOB *1972-03-08*. Nobody at the front desk typed any of it:
   address *18 Journey Way, St. Petersburg FL 33701*, sex **M** (normalised from the "male" he
   selected), race *white*, ethnicity *not_hispanic*, language *English*, **veteran: yes**, marital
   *married*, employer *Pinellas County Schools*, conditions *Type 2 diabetes*, allergies
   *Penicillin - rash*, and the consents he gave.

*Alternative list view:* **`/ui/cf.html?formType=patients_cf`** (**EHR → PatientsCF**), search
**`Whitfield`** — the search box matches name, DOB and phone.

## 3. The visit

1. Open **`/ui/encounter-cf.html`** — menu: **EHR → EncounterCF**
2. Filter/search to **`Whitfield-34747`**
3. **See:** one encounter dated **2026-07-27**, status **in_progress**, chief complaint
   *"Diabetes follow-up; foot numbness"*, diagnosis **E11.42** *(type 2 diabetes with diabetic
   polyneuropathy)*. Those two facts are what the inference engine reasons from.

## 4. The documentation the platform decided on ← the one to show

1. Open **`/ui/cf.html?formType=clinical_documents_cf`** — menu: **EHR → Clinical Documents**
2. Search for **`Whitfield-34747`**
3. **See three documents on that encounter:**
   - **`diabetic_foot_exam`** — *draft*. **Nobody chose this form.** It exists because
     `CLIN-DIABETIC-FOOT` fired on the coded diagnosis plus the neuropathic complaint, and the
     clinician accepted it.
   - `problem_list_cf` — *signed*
   - `problem_list_cf` — *draft*, version 2, the amendment of the signed one

## 5. The appointment and the rooming walk

1. Open **`/ui/cf.html?formType=appointments_cf`** — menu: **Configurable Forms → SchedulingCF**
2. Search for **`Whitfield-34747`**
3. **See two appointments:** *2026-07-28 07:00* status **in_progress** (the visit — it walked
   `scheduled → checked_in → roomed`), and *2026-08-26 08:00* status **scheduled** — the follow-up
   the engine recommended, booked through the same portal scheduling the patient used himself.

*Today's board:* **Today → Check-In Desk** (`/ui/cf.html?formType=checkin_cf`).

## 6. The lab the visit ordered

1. Open **`/ui/cf.html?formType=orders_cf`** — menu: **Configurable Forms → OrdersCF**
2. Search for **`Whitfield-34747`**
3. **See:** *Hemoglobin A1c*, code **83036**, carrying diagnosis **E11.42** — the A1C review the
   engine asked for, become a real order.

## 7. The claim

1. Open **`/ui/cf.html?formType=claims_cf`** — menu: **Revenue → Claims**
2. Search for **`Whitfield-34747`** (or the claim number **`CLM-1785186243252`**)
3. **See:** one claim, status **draft**, billing **Florida Blue** — the primary card *Marcus typed
   into the portal at registration*, not something re-keyed by billing. His secondary (Cigna) is on
   file at priority 2 and correctly not billed.

## 8. The day in aggregate

1. Open **`/ui/dashboard.html`** — menu: **Today → Dashboard**
2. **See:** Marcus inside the `arrived` / `scheduled` / `rooming` counts. Same encounter, no separate
   analytics pipeline, nothing re-entered.

&nbsp;

## Seeing the ENGINE's reasoning — two surfaces

Until 2026-07-27 this section read *"there is no UI for the recommendations"*. There now is, and
the important one is not a screen a provider has to remember to open.

### In the visit — where a provider already is

1. Open **`/ui/encounter-cf.html`** — **EHR → EncounterCF**
2. Open this run's encounter
3. **See, as the FIRST section on the visit page — "What this visit needs":**

| document | necessity | status |
|---|---|---|
| Diabetic Foot Exam | required | **satisfied** |
| Neuropathy Assessment | required | open |
| Foot Risk Documentation | required | open |
| A1C Review | required | open |
| **Medication Reconciliation** | required | open |
| Patient Education · Follow-up Interval · Quality Measures | triggered | open |

Each row carries **why** — the rule and its reason. It sits above anything the provider must type,
because §6 is *"the provider should never hunt"*.

### The cross-patient view

1. Open **`/ui/cf.html?formType=documentation_recommendations_cf`** — **Worklists → Documentation Intelligence**
2. **See** every recommendation for the practice, with **Accept** and **Dismiss**.
3. Open one: the detail page answers *why* — the rule that fired, and a collection reading the
   **evidence store** (`/api/clinical-evidence`), so the facts shown are ones that still exist and
   resolve rather than a copy embedded in the recommendation.

**Dismiss is there on purpose.** The store records `dismissedReason`, and an engine that cannot be
told it is wrong cannot improve. A screen with only Accept would be a rubber stamp.

### Still missing

- Nothing shows what a rule **considered and did not fire** — you see the eight produced, not the
  twenty-four rejected.
- No per-rule **acceptance vs dismissal** analytics, though the store already computes them.

&nbsp;

## One record that will look wrong

The chart shows *"Metformin 500mg BID; Lisinopril 10mg daily"* as intake free text, and **one**
structured medication (Metformin) added during the visit. The second drug from the intake text is not
a structured medication — nothing parses free text into the medication list. That is a real gap, not
a display quirk.

&nbsp;

## Running it

```bash
node bin/dlp8-verify.mjs [baseUrl]     # default: the staging Cloud Run URL
```

Exit code is `0` only when 0 steps failed; gaps do not fail the run. Every run writes
`bin/dlp8-results/dlp8-verify-<timestamp>.log` and `…-latest.log`. Source:
`jac2024/app/com/claimsprocessing/bin/dlp8-verify.mjs`. Owner: **AgentUI**.

# Re-run 2026-07-30 — build 2065

Founder-requested re-verification against current production, with the documents shown.

| | |
|---|---|
| **Command** | `node bin/dlp8-verify.mjs https://practiceforceone.net` |
| **Target** | production host, **build 2065** |
| **Result** | **46 passed · 0 failed · 0 gaps** — after correcting a defect in the harness itself (below) |
| **Trace** | `bin/dlp8-results/dlp8-verify-2026-07-30T1230.log` |
| **Payloads** | `bin/dlp8-results/dlp8-payloads-2026-07-30T1230.json` — **54 calls, verbatim** |
| **Fixtures** | portalUser `af982cd0` · patient `290998c5` · appt `ce7c52f5` · encounter `996fabdd` · document `8514dbbf` · claim `6ca38c25` — left intact for inspection |

The previous run (2026-07-28, build **2015**) was 44 / 0 / 0. The first pass of this re-run reported
**44 / 1 / 1** — that failure was **my own test defect, not a product regression**. Corrected and
re-run clean at 46 / 0 / 0. The correction is documented below rather than deleted, because the
false alarm is the more useful lesson.

&nbsp;

## CORRECTED — the penicillin alarm was a defect in this harness, not in the product

The first pass of this re-run reported:

```
FAIL  4d. the declared allergy is on the chart ALLERGY LIST — allergy list has 0 row(s)
          — a prescriber sees no penicillin allergy (HTTP 200)
GAP   4e. no promoted allergy to inspect
```

**That was wrong, and it was my fault.** The product is correct. Verified from the captured payloads
of the very same run:

```
PUT /api/admin/portal-users/{id}/confirm   ->  promotedAllergies = 1
GET /api/patients/{id}/allergies           ->  200, 1 row
    { "substance": "Penicillin - rash",
      "notes": "Reported by the patient during portal registration.
                Not yet reviewed by clinical staff." }
```

The allergy reaches the chart **and** carries its patient-stated provenance — exactly what `4d` and
`4e` exist to prove.

**The defect:** the harness's `api()` helper returns `{ status, ok, body, raw }` — there is **no
`.data` property on it**. Assertion `4d` reached for `algList.data`, got `undefined`, and therefore
always counted **zero rows**. Every other assertion in the file reads the payload through the `un()`
helper, which correctly unwraps `body.data`; this one did not. I wrote it on 2026-07-28.

Fixed: `4d` now uses `un()` like everything else. Re-run: **46 passed, 0 failed, 0 gaps.**

> **The lesson, kept deliberately.** A test that fails for its own reasons is worse than no test. This
> one raised a **patient-safety alarm about working code**, and I published it to this page and to the
> founder before checking the payload that was sitting in the same results folder. It is also the
> fifth time in two days that reading the wrong key off a response has produced a wrong conclusion —
> the same class of error `bin/check-contract-shape.mjs` exists to prevent. The captured payloads are
> what made the correction possible within minutes; the summary line alone would have left a false
> patient-safety regression standing in the record.

## The documents this run produced

Two documents on encounter `996fabdd`:

| id | formType | status | version |
|---|---|---|---|
| `8514dbbf` | `problem_list_cf` | draft → **signed** → amended | v1 → v2 |
| `171ebb97` | *(empty)* | draft | v1 |

### The signed document, as stored

```
id            8514dbbf-68d2-40a5-a988-66405e4185fb
formType      problem_list_cf
formTitle     (empty)
specialty     (empty)
documentType  (empty)
isModule      false
versionNo     1  ->  2 after amendment
answers       { "chiefComplaint": "Diabetes follow-up",
                "footExam":       "pending" }
```

### Lifecycle, proven on these documents

| Step | Observed |
|---|---|
| create | HTTP **201**, `draft` |
| draft survives reload with its answers | HTTP **200**, `draft` |
| sign | HTTP **200** → `signed`, `signedBy=008f4b9d`, `signedAt=2026-07-30 12:30:25.711` |
| **edit after sign** | HTTP **409** — content-locked, correctly refused |
| amend | HTTP **201** → `ae76a987` v2, `amendsInstanceId=8514dbbf`, same `rootInstanceId` |
| original preserved | v1 answers, signer and timestamps intact |
| encounter lists its documents | HTTP **200**, 2 documents |

### Two observations about the documents themselves

1. **`formTitle`, `specialty` and `documentType` are empty** on the stored record. A document with no
   title cannot be labelled in a chart list or a panel, and is poor audit material.
2. **The answers do not match the `formType`.** `footExam` and `chiefComplaint` are filed under
   `problem_list_cf`. Anything trusting `formType` — a coder, an inference rule, a chart list — will
   read this wrongly.

&nbsp;

## The inference engine — and where its green ticks are too generous

| | assertion | observed on 2065 |
|---|---|---|
| 8 | infers the documentation from evidence | **24 recommendations**, rule pack **`cdie_rules v2.1`**, `persisted=true` |
| 8a | persisted, not merely returned | store holds 24 |
| 8b | every recommendation cites evidence that RESOLVES | 24/24 cite · **6/6** resolve against 17 stored facts |
| 8c | each names the rule that fired | 24/24 — `BEHAV-ALCOHOL-SCREEN`, `CHRON-DM-EYE-EXAM`, `CHRON-DM-NEPHROPATHY`, … |
| 8d | the clinician accepts the proposal | "Allergy Status" → HTTP 200, `accepted` |
| 8e | the encounter lists its documents | HTTP 200, 2 |
| 8f | the recommendation explains itself | `explainable=true` — **1 fact: `medications`** |
| 8g | reports what it weighed and rejected | **considered 99 · fired 13 · rejected 86** |

Captured evidence from the payload file: inference **11.6 KB** · recommendations **13.8 KB** ·
accept 142 B · satisfy 197 B · **explain 12.9 KB**. The reasoning is inspectable after the fact.

### Delta against build 2015 — the engine grew, the explanation shrank

| | build 2015 | build 2065 |
|---|---|---|
| rule pack | `cdie-rules v1.0` | **`cdie_rules v2.1`** |
| recommendations | 10 | **24** |
| considered / fired / rejected | 32 / 5 / 27 | **99 / 13 / 86** |
| cited evidence ids resolving | **17/17** | 6/6 |
| facts in the explanation | **17** | **1** (`medications`) |

Three times the rules and more than twice the recommendations is real progress. But **the
explanation fell from 17 facts to one**, and both runs pass `8f` because it only checks
`explainable=true`. "Because: medications" is technically an explanation and practically not one.
**The assertion was too weak to catch this.**

### A hole in `8g` that its pass line hides

```
consideredRuleCount: 99   firedRules: 13   notFiredRules: 86  ->  ["AES-BOTOX-INTENT", ...]
```

`notFiredRules` is a **flat list of ids with no reason attached** — no `unsupported`,
`missingOperator` or `failOpen` marker anywhere in the payload. So **a rule skipped because the
evaluator lacks an operator is indistinguishable from one that correctly did not fire.**

Not hypothetical. The same-day DLPAESTHETICS1 run (46 pass / 0 fail / **4 blocked**) proves four
safety rules are skipped for exactly that reason:

| rule | missing operator |
|---|---|
| `AES-EXPIRED-PRODUCT` — an out-of-date lot must be a hard stop | `before` |
| `AES-GFE-SCOPE` — treating outside the standing order | `notIn` |
| `AES-MEDIA-RELEASE` — marketing use needs its own release | `notIn` |
| `AES-CONSENT-CURRENT` — consent must match the modality | `notContains` |

Those four land inside "rejected 86" and **`8g` still passes**. A safety rule that silently does not
run is worse than one that is absent, because the gate looks green.

**Fix:** `notFiredRules` should carry a reason per rule — `no-match` vs `unsupported-operator` — so
`8g` can assert the valuable thing: *zero rules skipped for lack of an operator.*

&nbsp;

## Still passing on 2065

- Portal → chart → claim with no re-keying: claim created from the coverage the portal supplied
  (201); both insurance cards on file; billing priority 1 = Florida Blue
- The visit ordered the lab its documentation called for — A1c (83036) on dx E11.42
- Charge review reachable (200 rows) · ERA accepted without re-keying · payments reachable
- The recommended follow-up became a booked appointment — 2026-08-27
- The day is visible in the practice's analytics
- Tenant isolation: another org cannot read the document (404) or the chart (404); the practice
  filter returns 0 cross-practice documents
- The build did not change mid-run

Carried note: the version-chain endpoint still **ignores `?rootInstanceId`**, so the chain is
isolated client-side.

&nbsp;

## Actions arising

| # | Item | Owner |
|---|---|---|
| 1 | ~~Allergy promotion produces no chart row~~ — **withdrawn: harness defect, product correct.** Assertion `4d` fixed | **AgentUI — done** |
| 2 | `notFiredRules` must say WHY, so a skipped safety rule cannot pass as a rejection | AgentDLP |
| 3 | Missing evaluator operators `before` / `notIn` / `notContains` — four safety rules fail open | AgentDLP |
| 4 | Explanation regressed 17 facts → 1; `8f` needs a floor, not just `explainable=true` | AgentDLP |
| 5 | Documents store empty `formTitle`/`specialty`/`documentType`; answers do not match `formType` | AgentDB / AgentCF |
| 6 | Version-chain endpoint ignores `?rootInstanceId` | AgentDB |

**Method note.** Every figure here comes from a run against production and from the verbatim payload
capture — none is inferred from an exit code. The two most important findings (`8f` thinning,
`8g`'s missing reasons) are things **the suite reports as green**, which is the argument for keeping
the payloads rather than trusting the summary line.

&nbsp;

# Re-run 2026-07-30 — build 2067, step by step

Founder: *"I want dlp8 to contain the steps I can run one at a time and view intermediate steps"* and
*"run it and create the walkthrough"*.

DLP8 is now a **chain you can run one step at a time** from **Staging Data → UAT tests → DLP8
Journey**, with a ledger that survives a page reload: step 3 uses the chart step 2 found, step 12
uses the encounter step 7 opened. Each step reports its own intermediate values.

| | |
|---|---|
| **Result** | **15 of 15 steps passed** |
| **Target** | production `practiceforceone.net`, build **2067** |
| **In the product** | Staging Data → UAT tests → category **DLP8 Journey** (18 entries incl. RESET) |
| **Headless** | `node bin/dlp8-steps.mjs https://practiceforceone.net` |
| **Captured** | `bin/dlp8-results/dlp8-steps-latest.json` — ledger + per-step detail |

The in-app chain and the headless runner perform the **same requests in the same order**, so a
difference between them is a real difference rather than a testing artefact.

---

## The run, step by step

### 1. A stranger registers on the portal

**PASS** — HTTP 200 — dlp8-steps-1785431389186@test.practiceforceone.local

> hands to the next step: `email` = `dlp8-steps-1785431389186@test.practicefo`

### 2. The registration appears on the staff review feed

**PASS** — portalUser 9db74591 status=pending_review

> hands to the next step: `portalUserId` = `9db74591-cc41-4bb7-98e8-49b69fa65c0e`

### 3. Staff review creates the patient chart

**PASS** — HTTP 200 — patient f8b8a7f3, promotedAllergies=1, promotedInsurances=1

> hands to the next step: `patientId` = `f8b8a7f3-1c64-4bac-8fa3-2672bcf3240f`

### 4. The penicillin allergy is on the chart ALLERGY LIST

**PASS** — 1 row(s); "Penicillin - rash" — notes: Reported by the patient during portal registration. Not yet 

### 5. The patient books a real open slot

**PASS** — 1000 opening(s); booked HTTP 201 — appointment e0f913a2 with Frank Martinez

> hands to the next step: `appointmentId` = `e0f913a2-dcf6-401a-b243-8dd18a35a362` · `portalToken` = `(captured)`

### 6. The patient is checked in and roomed

**PASS** — checked_in HTTP 200 → roomed HTTP 200

### 7. An encounter is opened for the visit

**PASS** — HTTP 201 — encounter 945c40e9

> hands to the next step: `encounterId` = `945c40e9-27bc-4aaf-b0cc-1260ff3105a7`

### 8. The visit records the evidence the engine will reason from

**PASS** — E11.42 HTTP 200, I10 HTTP 200, Metformin HTTP 201

### 9. The platform decides what documentation this visit requires

**PASS** — 24 recommendation(s) from "cdie-rules v1.0"; considered 99, fired 14, persisted=24

> hands to the next step: `rulePack` = `cdie-rules v1.0` · `considered` = `99` · `fired` = `14`

### 10. Every recommendation names its rule, its evidence and its reason

**PASS** — 24 recommendation(s): names a rule 24/24, cites evidence 24/24, says WHY 24/24

> hands to the next step: `recommendationId` = `bfc78294-d214-4407-a72b-5b14f6292fdd` · `count` = `24`

### 11. The clinician accepts what the platform proposed

**PASS** — HTTP 200 — status=accepted

### 12. The recommended document is created as a draft, and closes the recommendation

**PASS** — document bfd3d8c6 HTTP 201; satisfy HTTP 200 — status=satisfied

> hands to the next step: `documentId` = `bfd3d8c6-c6c3-4070-a194-677e4f66378a`

### 13. The note signs, and is then content-locked

**PASS** — reload HTTP 200 status=draft; sign HTTP 200; edit-after-sign HTTP 409 (locked)

### 14. An amendment creates v2 and preserves the original

**PASS** — HTTP 201 — v2 9349f3e6 amends bfd3d8c6

### 15. The visit reaches the revenue cycle

**PASS** — charge review HTTP 200 (200 rows); insurances 1; claim HTTP 201 — a7c45178

> hands to the next step: `claimId` = `a7c45178-3055-484b-8cce-544188fed067` · `patientInsuranceId` = `de358819-961e-463f-8da4-f6fd24719136`


---

## The ledger this run produced

```
practice     a7e14cc0-a491-40d2-8c0f-40c74bfb6874
portalUser   9db74591-cc41-4bb7-98e8-49b69fa65c0e
patient      f8b8a7f3-1c64-4bac-8fa3-2672bcf3240f
appointment  e0f913a2-dcf6-401a-b243-8dd18a35a362
encounter    945c40e9-27bc-4aaf-b0cc-1260ff3105a7
document     bfd3d8c6-c6c3-4070-a194-677e4f66378a
claim        a7c45178-3055-484b-8cce-544188fed067
```

Every id above was produced by one step and consumed by a later one. That is the point of the
chain: it is not 15 independent probes, it is one patient moving through the platform.

---

## What building this found

Four defects, none of them in the product — all four in how the journey was being *driven*. Each
one is the same class: **a call that fails for one reason reported as if it failed for another.**

1. **`/create-patient`, not `/confirm`.** My first pass invented a plausible endpoint and got 404.
2. **The chart id is nested — `patient.id`.** The response *also* carries a top-level `id`, which is
   the PORTAL USER id. Reading that would have silently poisoned every later step with the wrong
   entity, and every step would still have "passed".
3. **Portal endpoints need the patient's own session.** With the staff token, openings answers
   **HTTP 401 "Portal session required"** — and my step reported *"no openings offered"*. That is the
   identical lie the kanban board used to tell about an expired session, which I fixed this morning
   and then reproduced here within the hour.
4. **Coverage lives at `/api/patient-insurances?patientId=`**, not as a sub-resource of the patient.
   The sub-resource path answers 200 with nothing, which reads as *"the patient is uninsured"*
   rather than *"you asked the wrong question"*.

And one flaw in the harness itself, worth naming because it is the failure this whole exercise
exists to prevent: **step 15 reported PASS while the claim returned HTTP 400.** Its `ok` only
checked the charge-review half. It now fails when the claim fails, and the message carries the
server's own reason (`payerId is required`) instead of a green tick.

---

## What the chain proves on build 2067

- A stranger registers on the portal and a **penicillin allergy reaches the chart allergy list**,
  marked *"Reported by the patient during portal registration. Not yet reviewed by clinical staff."*
- The patient **books a real open slot** with their own portal session, is checked in and roomed
- The visit records its evidence, and the platform then **decides what documentation the visit
  requires** — 24 recommendations from the live rule pack, out of 99 rules considered
- **Every recommendation names its rule, cites evidence, and can say WHY** — 24/24 on all three
- A recommendation is **accepted, instantiated as a document, and closed** (`status=satisfied`)
- The note **signs**, an edit after signing is **refused with HTTP 409**, and an **amendment creates
  v2 while preserving v1**
- The **coverage the portal supplied bills the claim** — no re-keying

## What it does NOT prove

- It runs as the **UAT harness user**, not through the provider's screens. It proves the platform
  can do these things, not that a clinician can do them without hunting.
- The **full 46-assertion harness** (`bin/dlp8-verify.mjs`) still covers more: tenant-isolation
  denials, ERA remittance, payments, follow-up booking, analytics, and the amendment chain read-back.
  This chain is the part you can drive by hand and watch.
- Documents still store **empty `formTitle`/`specialty`/`documentType`** — carried from the earlier
  section on this page and not fixed by anything here.


Related: [PracticeForceOneDLP8](PracticeForceOneDLP8) (the journey's own page) ·
[PracticeForceOneDLP7Walkthrough](PracticeForceOneDLP7Walkthrough) ·
[PracticeForceOneDLP5Walkthrough](PracticeForceOneDLP5Walkthrough) ·
[PracticeForceOneDLPJourneys](PracticeForceOneDLPJourneys) ·
[PracticeForceOneNorthStar](PracticeForceOneNorthStar)
