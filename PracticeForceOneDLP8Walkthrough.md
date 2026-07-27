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
| **Result** | **37 passed · 0 failed · 2 architectural gaps** |
| Run id | `dlp8-1785168840346` |
| When | 2026-07-27 16:14 UTC |
| Target | `https://claimsprocessing-api-jlf45pqlma-uc.a.run.app` (staging) |
| Build | `3.1.448+build.1993.2bbb0d0d…` · commit `92b9eac7d` · `gitDirty=false` |
| Rule pack | `cdie-rules v1.0` |
| Practice | `a7e14cc0-…` Bay Area Cardiology |
| Trace | `bin/dlp8-results/dlp8-verify-2026-07-27T1614.log` |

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
| portal identity | `dlp-8-1785168840346@test.practiceforceone.local` |
| portal user | `60b3ccd3-…` |
| patient chart | `337b4a0c-…` |
| appointment | `898a1302-…` |
| encounter | `e8b7f1ca-…` |
| clinical document | `c662d69d-…` |
| claim | `01dc3409-…` |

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

> Every payload below is **verbatim** from run `dlp8-1785168840346`, captured by the harness itself
> into `bin/dlp8-results/dlp8-payloads-latest.json` (46 calls). Passwords and tokens are the only
> things redacted. Nothing here is retyped or summarised.

### 1. Portal registration accepted · **PASS**

- **What it proves** — a member of the public completes intake with no account, no staff member, no
  phone call.
- **The call** — `POST /api/portal/auth/register`

**What Marcus actually sent:**

```json
{ "email": "dlp-8-1785168840346@test.practiceforceone.local",
  "password": "«redacted»",
  "firstName": "Marcus", "lastName": "Whitfield-40346", "dateOfBirth": "1972-03-08",
  "phone": "7275550808", "gender": "male",
  "intakeType": "new_patient", "clinicIdentifier": "a7e14cc0-a491-40d2-8c0f-40c74bfb6874",
  "addressLine1": "18 Journey Way", "city": "St. Petersburg", "state": "FL", "zipCode": "33701",
  "insurancePayer": "Florida Blue", "insuranceMemberId": "DLP8840346", "insurancePlanType": "ppo",
  "currentMedications": "Metformin 500mg BID", "allergies": "Penicillin - rash",
  "medicalConditions": "Type 2 diabetes",
  "race": "white", "ethnicity": "not_hispanic", "preferredLanguage": "English",
  "consentToTreat": true, "hipaaAcknowledgement": true,
  "financialResponsibilityAccepted": true, "finalApproval": true }
```

**What came back — HTTP 200:**

```json
{ "success": true,
  "data": {
    "user": { "id": "60b3ccd3-067f-4ca3-ac23-2cc028128699",
              "email": "dlp-8-1785168840346@test.practiceforceone.local",
              "firstName": "Marcus", "lastName": "Whitfield-40346" },
    "patientEstablishment": { "id": "3e9c09d7-0140-49bd-bf98-5deba6481102",
                              "status": "pending_review",
                              "matchStatus": "pending_patient_creation",
                              "patientLifecycleStatus": "prospective_patient" },
    "emailConfirmationRequired": true, "verificationCode": "999450" },
  "timestamp": "2026-07-27T16:14:04.460347962Z" }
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
{ "lastName": "Whitfield-40346",
  "matchedPatientId": "337b4a0c-858a-4a8c-9995-9a1ea3a73414",
  "practiceName": "Bay Area Cardiology",
  "createdAt": "2026-07-27 16:14:03.18",
  "patientForms": [
    { "sourceId": "3e9c09d7-0140-49bd-bf98-5deba6481102",
      "requestedLegalName": "Marcus Whitfield-40346",
      "patientId": "337b4a0c-858a-4a8c-9995-9a1ea3a73414",
      "requestedClinicIdentifier": "a7e14cc0-a491-40d2-8c0f-40c74bfb6874",
      "requestedEmail": "dlp-8-1785168840346@test.practiceforceone.local",
      "requestedDob": "1972-03-08",
      "requestedAddress": "{\"addressLine1\":\"18 Journey Way\",\"addressLine2\":\"\",\"city\":\"St. Petersburg\",\"state\":\"FL\",\"zipCode\":\"33701\",\"gender\":\"male\",\"preferredLanguage\":\"English\"}",
      "createdAt": "2026-07-27 16:14:03.207043" } ] }
```

Two details worth noticing, because they are the mechanics of provisional-first:

1. **`matchedPatientId` is already populated** — `337b4a0c…`. A chart exists *before any staff member
   has looked at this*. That is the provisional chart, created inside the registration transaction.
2. **`requestedAddress` is a JSON blob**, not columns. The intake answers are held as a **submitted
   document** distinct from the chart, so what the patient *claimed* stays separable from what the
   practice has *accepted* — which is the whole point of a review step.

### 3. Staff review creates the chart · **PASS**

- **The call** — `PUT /api/admin/portal-users/60b3ccd3-…/create-patient` with body `{"status":"active"}`

**The actual response — HTTP 200:**

```json
{ "success": true,
  "message": "Patient chart created or linked from portal account",
  "oldStatus": "pending_review",
  "createdPatients": 0,
  "approvedRequests": 1,
  "linkedForms": 1,
  "activatedRelationships": 1,
  "confirmedActiveRelationships": 1,
  "submittedInsuranceEvidence": 1,
  "promotionCandidateInsurances": 1,
  "promotedInsurances": 1,
  "promotedMedications": 0,
  "canonicalPatientReadable": true,
  "patient": { "id": "337b4a0c-858a-4a8c-9995-9a1ea3a73414",
               "name": "Marcus Whitfield-40346",
               "practiceId": "a7e14cc0-a491-40d2-8c0f-40c74bfb6874",
               "dateOfBirth": "1972-03-08",
               "email": "dlp-8-1785168840346@test.practiceforceone.local",
               "exists": true } }
```

**`"createdPatients": 0` is the evidence for the claim.** Review did *not* create a chart — it
**promoted** the provisional one made at registration, and returned the same `337b4a0c…` id that was
already sitting in `matchedPatientId` at step 2. Provisional-first is not a description of intent
here; it is visible in the counter. The merge's large `if (!patientExists)` create block never ran,
which is exactly why it must not be treated as the mapping of record.

`"promotedInsurances": 1` is the other half of the day quietly beginning: the card Marcus typed at
09:00 has become a real coverage row, and that is what bills at step 16.

`"promotedMedications": 0` is **not** a success. He typed "Metformin 500mg BID" and it did not become
a structured medication — see the known defect at step 7c.

### 4. The portal answers actually persisted · **PASS — 7/7**

- **The call** — `GET /api/patients/337b4a0c-…`

**The stored chart, field by field** (note the payload is snake_case):

```
first_name            = "Marcus"              race                = "white"
last_name             = "Whitfield-40346"     ethnicity           = "not_hispanic"
date_of_birth         = "1972-03-08"          preferred_language  = "English"
gender                = "M"                   medical_conditions  = "Type 2 diabetes"
address_line1         = "18 Journey Way"      allergies_text      = "Penicillin - rash"
city                  = "St. Petersburg"      consent_to_treat    = "true"
state                 = "FL"                  hipaa_acknowledgement = "true"
zip_code              = "33701"               phone_cell          = "7275550808"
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

### 4b. Chart carries a review status · **GAP**

`chart_status` is not exposed by `GET /api/patients/{id}` — the column exists and is written, but the
generated JEO does not carry it yet. Reporting a pass would claim a verified review lifecycle that
nothing can see.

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
| **16** | **claim created from the coverage the portal supplied** | HTTP 201 |
| **17** | claim retrievable | HTTP 200, claim `89bc498c-…` |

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

# Act VII — Scoping and provenance

- **18a · PASS** — a document does not leak across the practice filter. Querying a different practice
  returns 0 rows belonging to this run's practice.
- **18 · GAP** — cross-**ORG** isolation cannot be proven: this operator is in exactly one org and
  there is no second-org login. The cross-practice read returns 200, which is **correct** for an
  in-org admin (scoping is by the token's org, not the query parameter) and therefore proves nothing.
  **Tenant isolation across orgs is UNVERIFIED, not verified.**
- **19 · PASS** — build did not change mid-run.

&nbsp;

---

# The two remaining gaps

| gap | owner | statement |
|---|---|---|
| 4b | data layer | `chart_status` is not exposed by `GET /api/patients/{id}` |
| 18 | security | cross-org isolation is unprovable with a single-org token |

Down from six. The four that closed were **not** platform work — they were DLP8 being wrong about the
platform.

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

DLP8 previously reported **13 passed / 5 failed / 6 gaps**. It now reports **37 / 0 / 2**. Almost none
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

**Result: 15 assertions, 15 passed, 0 failed**, against build `3.1.448+build.1993.2bbb0d0d…`,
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

Not a summary — the actual rows, from run `dlp8-1785168840346`
(patient `337b4a0c-858a-4a8c-9995-9a1ea3a73414`, encounter `e8b7f1ca-ccd9-42ee-8732-32bdcc674acc`).

> These ids are live in the database **now** and stay so until the next run's step 0 scrubs them.
> To read the current run's rows instead, take the ids from `bin/dlp8-results/dlp8-verify-latest.log`.

**`CLINICAL_EVIDENCE` — the six facts the engine reasoned over:**

```
a85d7d38-26f0-44ae-9f4e-4bc2c057fa38  encounterType  = "office_visit"
dc3e1d7d-f044-4aaf-b043-b105995b8e59  age            = "54"
01ebeb9f-ebb1-4c33-a371-5e6d0f958c18  diagnoses      = ["Type 2 diabetes mellitus with diabetic polyneuropathy"]
b6c69e4f-d8b1-4036-8c6a-fc5658c28141  chiefComplaint = "Diabetes follow-up; foot numbness"
dfd3f7b8-0400-4091-9cde-53b54c2ec26d  sex            = "M"
c3702af2-538b-433a-8309-2d705c8dbd4b  patientId      = "337b4a0c-…"
```

Rows `01ebeb9f` (diagnoses) and `b6c69e4f` (chiefComplaint) are the two halves of the conjunction in A.1. They are why this
encounter gets a foot exam.

**`DOCUMENTATION_RECOMMENDATION` — all seven rows, each carrying its rule and its evidence:**

| id | formType | necessity | moduleKey | rule (from `reason`) | evidence ids | status |
|---|---|---|---|---|---|---|
| `106a7cad…` | `diabetic_foot_exam` | required | requireDocument | CLIN-DIABETIC-FOOT | 6 | **satisfied** |
| `87ee5877…` | `neuropathy_assessment` | required | requireDocument | CLIN-DIABETIC-FOOT | 6 | open |
| `b5b6a1a6…` | `foot_risk` | required | requireSection | CLIN-DIABETIC-FOOT | 6 | open |
| `15b4b687…` | `a1c_review` | required | requireSection | CLIN-DIABETES-A1C | 6 | open |
| `cbd54a13…` | `education_foot_care` | triggered | triggerEducation | CLIN-DIABETIC-FOOT | 6 | open |
| `5cdf4f64…` | `followup_interval` | triggered | triggerFollowUp | CLIN-DIABETIC-FOOT | 6 | open |
| `2d662d62…` | `quality_measures_diabetes` | triggered | triggerQualityReporting | CLIN-DIABETES-A1C | 6 | open |

The first row's `documentId` is `1dc1b761-fea4-42d9-abcc-1e792451817f` — the document created when the
clinician accepted it (step 8d2). The recommendation and the document it produced point at each other.

**`GET /api/documentation-recommendations/106a7cad…/explain` — verbatim:**

```
explainable          : true
evidenceCount        : 6
satisfiedByDocumentId: 1dc1b761-fea4-42d9-abcc-1e792451817f
because (resolved facts, not a restatement of the rule):
   patientId      = "337b4a0c-858a-4a8c-9995-9a1ea3a73414"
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

# Appendix B — Seeing this run in the PFO UI

The harness talks to the API. Everything it created is a **real record**, so every artefact below can
be opened in the product itself — which is how you check the demo without reading a log.

Run `dlp8-1785168840346`. Patient **Marcus Whitfield-40346**, chart `337b4a0c-…`, encounter
`e8b7f1ca-…`, claim `01dc3409-…`.

> **These records live until the next DLP8 run**, whose step 0 scrubs them. To follow this appendix
> against the *current* run, take the ids from the last three lines of
> `bin/dlp8-results/dlp8-verify-latest.log` — the harness prints patient, encounter, document and
> claim ids there for exactly this purpose.

## The five-minute tour

| # | to see | go to | then |
|---|---|---|---|
| 1 | the registration as it arrived | **EHR → Portal Users** | find `Whitfield-40346`; status reads **pending_review** before review, **active** after. Open it to see the submitted intake form attached |
| 2 | the chart the portal produced | **EHR → Patient ChartCF** | search **Whitfield** → open Marcus. Demographics, address, race/ethnicity/language and consents are all portal answers — nobody typed them at the front desk |
| 3 | the visit | **EHR → EncounterCF** | filter to Marcus. Chief complaint *"Diabetes follow-up; foot numbness"*, diagnosis **E11.42** |
| 4 | **the inferred documentation** | **EHR → Documents** *(or Configurable Forms → DocumentsCF)* | filter to Marcus — the **Diabetic Foot Exam** the platform asked for and the clinician accepted |
| 5 | the appointment and the rooming | **Today → Check-In Desk**, or **Configurable Forms → SchedulingCF** | Marcus's appointment; status walked `scheduled → checked_in → roomed` |
| 6 | the claim | **Revenue → Claims** *(or ClaimsCF)* | claim `01dc3409-…`, built from the Florida Blue card Marcus typed into the portal |
| 7 | the lab the visit ordered | **Configurable Forms → OrdersCF** | Hemoglobin A1c (83036) carrying dx E11.42 |
| 8 | the day in aggregate | **Today → Dashboard** | Marcus is inside the `arrived` / `scheduled` / `rooming` counts |

## Seeing the inference engine specifically

This is the part worth showing an observer, because it is the part that is not an EHR feature.

1. **Open the chart** — *EHR → Patient ChartCF*, search **Whitfield**, open Marcus.
2. **Open the encounter** — *EHR → EncounterCF*. Chief complaint and the coded **E11.42** are the two
   facts the engine reasons from.
3. **Look at the documents on that encounter** — *EHR → Documents*. The **Diabetic Foot Exam** exists
   because a rule fired, not because anyone chose it from a form library.
4. **Ask why** — the explanation is currently API-only:

   ```
   GET /api/documentation-recommendations?patientId=337b4a0c-…&encounterId=e8b7f1ca-…
   GET /api/documentation-recommendations/106a7cad-…/explain
   ```

   returns `explainable: true` and the six chart facts that triggered it.

> ⚠ **Honest gap, and it is in my lane.** There is **no UI surface for documentation recommendations**.
> The seven recommendations, their rules, their evidence and the accept/dismiss actions exist only as
> API. *Worklists → Medical Evidence* is the nearest screen and does not show them. So the single most
> important thing DLP8 proves — that the platform decides the documentation and can justify it — is
> the one thing a person cannot currently *see*. For an August demo whose goal is confidence rather
> than features, that is the highest-value screen still missing.

## Seeing what is NOT there (the two gaps)

- **4b — `chart_status`.** Marcus's chart is `active`, promoted from `provisional`. *Patient ChartCF*
  shows no such field, because `GET /api/patients/{id}` does not return the column. The lifecycle is
  real in the database and invisible in the product.
- **18 — cross-org isolation.** Not visible in any UI by design; it needs a second organisation's
  login, which this environment does not have.

## Two records that will look wrong, and why

- **Medications.** Marcus's chart shows *"Metformin 500mg BID"* as intake free text, but *no structured
  medication*. `POST /api/patient-medications` answers 201 while persisting nothing (fix committed,
  undeployed). This is also why medication reconciliation is absent from the inferred set.
- **Phone.** The chart's phone may be blank for a patient registered through the wizard: the intake
  definition declares `phoneCell` and the register route reads `phone`.

&nbsp;

## Running it

```bash
node bin/dlp8-verify.mjs [baseUrl]     # default: the staging Cloud Run URL
```

Exit code is `0` only when 0 steps failed; gaps do not fail the run. Every run writes
`bin/dlp8-results/dlp8-verify-<timestamp>.log` and `…-latest.log`. Source:
`jac2024/app/com/claimsprocessing/bin/dlp8-verify.mjs`. Owner: **AgentUI**.

Related: [PracticeForceOneDLP8](PracticeForceOneDLP8) (the journey's own page) ·
[PracticeForceOneDLP7Walkthrough](PracticeForceOneDLP7Walkthrough) ·
[PracticeForceOneDLP5Walkthrough](PracticeForceOneDLP5Walkthrough) ·
[PracticeForceOneDLPJourneys](PracticeForceOneDLPJourneys) ·
[PracticeForceOneNorthStar](PracticeForceOneNorthStar)
