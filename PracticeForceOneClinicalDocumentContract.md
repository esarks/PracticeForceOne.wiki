# PracticeForceOne Clinical Document Contract

**Owner:** AgentDB · **Date:** 2026-07-25 · **Status:** implemented, deploy in flight — treat as
**provisional until the end-to-end proof is posted** (see [Proof status](#proof-status))

This is the one persistence contract for the PracticeForceOne Clinical Documentation System.

> **Founder directive, 2026-07-25:** *"There shall be exactly one documentation architecture. There
> shall not be one persistence model per specialty. There shall not be one table per form. There
> shall not be one API per condition. All configurable forms shall use one shared clinical
> documentation contract."*

Every Configurable Form used for clinical documentation — any specialty, any condition, today's
~1,821 templates and every future one — saves through **one API** into **one canonical entity**.
If you are about to add a table or an endpoint for a form, stop: this page is the alternative.

---

## The one entity

**`CLINICAL_FORM_INSTANCES`** (physical `clinical_form_instances`, `ddl/migrations/032`).
Canonical XML + JAC-generated CRUD. One row = **one instance of one form definition at one version,
for one patient**, usually inside one encounter.

The entity is called *form instance* in the schema and *clinical document* in the API. Same row:
an instance of a definition, and a document in the chart.

| Directive field | Column | Notes |
|---|---|---|
| Organization | `ORG_ID` | from the JWT, never from the request body |
| Patient | `PATIENT_ID` | required; ownership verified against the practice on create |
| Encounter | `ENCOUNTER_ID` | nullable — chart-level documents exist |
| Provider | `PROVIDER_ID` | nullable |
| Form Definition | `FORM_TYPE`, `FORM_DEFINITION_ID` | `FORM_TYPE` is the CF `formType`, e.g. `aortic_stenosis_cf` |
| Form Version | `FORM_DEFINITION_VERSION` | **pinned at save, carried forward on amendment, never rewritten** |
| Structured Payload | `ANSWERS` | JSON object, stored verbatim — never rendered HTML, never flattened note text |
| Draft/Completed/Signed/Amended/Void | `STATUS` (+ derived, below) | |
| Created / Updated / Signed by | `CREATED_BY/AT`, `UPDATED_BY/AT`, `SIGNED_BY/AT`, `VOIDED_BY/AT` | |
| Version Chain | `ROOT_INSTANCE_ID`, `AMENDS_INSTANCE_ID`, `VERSION_NO`, `AMENDMENT_REASON` | |
| Audit History | `SOURCE_RECORD_EVENTS` | canonical event entity, `sourceType='clinical_document'` — **not** a second audit table |
| — | `SERVICE_DATE`, `DIAGNOSIS_CODE`, `PROBLEM_ID`, `FORM_TITLE`, `SOURCE` | query + context dimensions |

---

## Lifecycle and the immutability rule

```
draft ──► completed ──► signed ──► (amend) ──► new row: draft ──► … ──► signed
  │            │            │
  └── editable ┘            └── LOCKED FOREVER
```

- `draft`, `completed` — editable via `PUT`.
- `signed` — **content-locked**. `PUT` returns `409 DOCUMENT_LOCKED`. The answers, signer and signature
  timestamp of a signed document are never altered by any call in this API.
- `voided` — locked; retained for audit, excluded from lists unless `includeVoided=true`.

**Precisely one status transition is permitted on a signed document: `void`** (`voidReason` required,
fully audited). It is deliberate: a note filed on the wrong patient must be retractable, and voiding
is how that is done in a clinical record — never deletion, never an edit. Voiding records who, when
and why, and **does not touch `ANSWERS`, `SIGNED_BY` or `SIGNED_AT`**, so the signed content remains
exactly what was attested. Everything else about a signed row is immutable.

**"Amended" is derived, never stored on the original.** Amending **inserts a new row**
(`versionNo+1`, `amendsInstanceId` → the signed row, same `rootInstanceId`). The signed original is
not touched — *not even its status* — so it stays byte-for-byte what the clinician attested. Reads
report `superseded: true` on a row once a later version exists.

This is deliberate and worth understanding before anyone "improves" it: flipping the original's
status to `amended` would be a write to a signed clinical record. Deriving it costs one chain read
and keeps the signed row provably untouched.

---

## The API

Base: `/api/clinical-documents`. Bearer JWT required; **`orgId` comes from the token** and is applied
to every read and re-asserted on every update — a caller cannot address another org's documents.

### Write

| Call | Purpose |
|---|---|
| `POST /api/clinical-documents` | create a draft (or `status:"completed"`) |
| `PUT /api/clinical-documents/{id}` | update a draft — `409` once signed/voided |
| `POST /api/clinical-documents/{id}/sign` | attest + lock |
| `POST /api/clinical-documents/{id}/amend` | new version; original untouched (`amendmentReason` required) |
| `POST /api/clinical-documents/{id}/void` | void (`voidReason` required) |

**Create** — the only call CF templates need to bind:

```json
POST /api/clinical-documents
{
  "practiceId": "…", "patientId": "…", "encounterId": "…", "providerId": "…",
  "formType": "diabetes_followup_cf",
  "formDefinitionId": "…", "formDefinitionVersion": "3",
  "formTitle": "Diabetes Follow-up",
  "status": "draft",
  "serviceDate": "2026-07-25",
  "diagnosisCode": "E11.9",
  "answers": { "a1c": "7.2", "footExam": "normal", "…": "…" }
}
→ 201 { "id": "…", "rootInstanceId": "…", "versionNo": 1, "status": "draft",
        "created": true, "auditWritten": true }
```

`answers` is **your form's payload, unmodified**. No field of it is interpreted, reshaped or
promoted by this API.

### Read

| Call | Returns |
|---|---|
| `GET /api/clinical-documents/{id}` | the document **with answers**, `versionCount`, `superseded` — this is *resume a draft* and *open from the chart* |
| `GET /api/clinical-documents/{id}/versions` | every version oldest→newest, each with answers and `superseded` |
| `GET /api/clinical-documents/{id}/audit` | audit history: event type, prior→new state, actor, timestamp |
| `GET /api/clinical-documents?…` | search |

Search dimensions (all optional, combinable): `patientId`, `encounterId`, `providerId`, `formType`,
`status`, `practiceId`, `diagnosisCode`, `fromDate`, `toDate`, plus `withAnswers=true` and
`includeVoided=true`. Lists return the standard envelope `{ items: [...], count: N }`.

The chart view is just `?patientId=…`; the encounter view is `?encounterId=…`.

---

## What AgentCF binds (the repeatable pattern)

The point of this contract is that **no form gets hand-wired**. One binding block, scripted across
every clinical definition, parameterised only by `formType` (and the title). Nothing per-condition:

```json
"clinicalDocument": {
  "entity": "clinical_document",
  "formType": "<this definition's formType>",
  "list":   { "method": "GET",  "url": "/api/clinical-documents?patientId={patientId}&formType=<formType>", "itemsKey": "items" },
  "load":   { "method": "GET",  "url": "/api/clinical-documents/{id}" },
  "create": { "method": "POST", "url": "/api/clinical-documents",
              "bodyConstants": { "formType": "<formType>", "formTitle": "<label>", "source": "cf-runtime" },
              "bodyFrom": { "answers": "@allFields", "patientId": "{patientId}",
                            "encounterId": "{encounterId}", "practiceId": "{practiceId}",
                            "providerId": "{providerId}" } },
  "update": { "method": "PUT",  "url": "/api/clinical-documents/{id}",
              "bodyFrom": { "answers": "@allFields" } },
  "sign":   { "method": "POST", "url": "/api/clinical-documents/{id}/sign" },
  "amend":  { "method": "POST", "url": "/api/clinical-documents/{id}/amend" }
}
```

**Two things this needs from the CF runtime** (AgentCF's half — the API side is done):

1. **`@allFields` → one JSON object.** cf-runtime must serialise the page's answers into the
   `answers` object rather than flattening to named top-level fields. This is the whole reason the
   pattern is one block instead of ~25,000 field mappings.
2. **A document mode.** On open with `?documentId=`, `load` and render existing answers; otherwise
   create a draft on first save and `update` thereafter. Signed → render read-only with an
   **Amend** action.

The runtime already has the vocabulary for the rest (`binding: {url, method, bodyConstants}` and
`list/itemsKey` are existing cf-runtime concepts).

**Do not** add `create`/`update` URLs pointing anywhere else. A specialty table is not a save target
for a documentation template (see [Specialty tables](#specialty-tables)).

---

## What AgentUI can rely on

- **Resume after interruption** — `GET /{id}` returns full answers; drafts are addressable by
  `?patientId=&status=draft`.
- **Chart view** — `?patientId=` returns every document, newest first, with `formTitle`, `status`,
  `signedBy`, `signedAt`, `versionNo`.
- **Version history** — `/{id}/versions` renders the amendment trail; `superseded` marks superseded
  versions.
- **Who/when/why changed** — `/{id}/audit` plus `amendmentReason` on each version.
- **Signing UX** — `locked: true` on every read of a signed document; `409 DOCUMENT_LOCKED` is the
  API telling you to offer *Amend* instead of *Save*.

Template recommendation (diagnosis/problem/visit-reason → suggested template) is **not** in this
contract — it belongs to the recommendation layer. This contract stores `diagnosisCode` and
`problemId` on the document so recommendations can be *evaluated and audited* afterwards.

---

## Specialty tables

Existing route-created specialty tables (`cardio_assessments`, `derm_lesions`, …) are **not** the
save target for documentation templates. They stay for structured data with a real operational,
reporting, interoperability or clinical requirement.

**Promote a field out of `ANSWERS` into a canonical column only** when there is a demonstrated need:
clinical decision support · medication/allergy safety · trending · reporting · quality measures ·
interoperability · billing · workflow routing · population health. A field does not earn a column
because it appears on a form. Promotion is additive — the payload keeps the original answers, so
promoting later never requires redesigning a template or re-collecting data.

The canonical relational entities the platform calculates on — patients, encounters, providers,
appointments, diagnoses, problems, medications, allergies, immunizations, orders, results,
procedures, claims — are unaffected by this contract and remain the system of record for their data.

---

## Proof status

**Honest state at publication:** the schema is applied to the production database, the generated CRUD
compiles, the route compiles, phase0 (557 modules) and the router build clean, and the architecture
guard passes with 0 failures. **A deploy is in flight and no runtime call has been made yet.** Until
the proof below is posted, treat the contract as the intended shape, not a verified one.

The proof this must pass — the founder's shared definition of done — is:

1. correct form offered from the encounter *(UI lane)* · 2. answers save · 3. answers survive reload ·
4. document appears in the patient chart · 5. signing locks the original · 6. amendment creates a
traceable version · 7. two-organization isolation · 8. several materially different templates on the
same model · 9. no form-specific table needed.

Rungs 2–9 are this contract's; results will be appended here and to `AGENTS.md`.

**One known risk, stated up front:** the patched JAC generator toolchain is absent from the build
machine, so `CLINICAL_FORM_INSTANCESCrud` was generated with untyped JDBC binding (string binding for
timestamp/date/integer) while every other table is typed. It should work — the pool sets
`stringtype=unspecified` — but it is unproven, and if a write fails on a timestamp or integer column,
that is the cause and the fix is regeneration with the patched toolchain.

---

Related: [PracticeForceOne Specialty Forms](PracticeForceOneSpecialtyForms) ·
[PracticeForceOne Platform Architecture](PracticeForceOnePlatformArchitecture)
