# PracticeForceOne Patient ID

**Founder directive 2026-08-07.** The Patient ID is PracticeForceOne's short, speakable,
de-identified patient reference: **six characters of Crockford Base32**, established at the
patient's **first contact** with the platform — chart registration or portal account creation —
and used for patient referencing throughout the system.

Examples: `7KQ4MX` · `D9R2TW` · `M8XP6H` · `9SE8VA`

Implemented 2026-08-07 by AgentDB: `ddl/schema/59_patient_number.sql` (live),
`util/PatientRef.script` (resolver), DDL XML `PATIENTS.PATIENT_NUMBER`.

---

## Why it exists

A UUID cannot be spoken over the phone, written on a sticky note, or typed into a search box.
The Patient ID can. It lets staff communicate about a patient without using name, date of birth,
or any embedded PII: "the labs for 7KQ4MX are back."

**An honest boundary:** because the code resolves to a chart, it is *pseudonymized*, not
de-identified in the HIPAA sense — an MRN-class identifier is still PHI when it travels with
clinical context. It is far safer than a name or DOB in a message (it embeds nothing), but it
should not be treated as freely publishable.

## Format

- **Six characters, fixed** (founder-settled; no configurable length).
- **Crockford Base32 alphabet**: `0123456789ABCDEFGHJKMNPQRSTVWXYZ` — the letters I, L, O, U
  are never issued, so `0/O` and `1/I/L` confusion cannot happen. On input, the platform
  normalizes anyway (uppercase; O→0, I→1, L→1), so a code read aloud survives transcription.
- **Random, never sequential** — sequential numbering leaks practice volume and makes adjacent
  chart guessing trivial.
- 32⁶ ≈ **1.07 billion** possible codes: collisions stay negligible at any realistic scale.

## Identity model

**One namespace, two holders.** Patient charts (`patients.patient_number`) and portal accounts
(`portal_users.patient_number`) draw codes from a single issuance authority,
**`patient_number_registry`** — its primary key is the hard guarantee of cross-table uniqueness
AND never-reuse (registry rows are never deleted; a retired code can never point a hallway
conversation at the wrong person later).

**Established at first contact, at the database.** `BEFORE INSERT` triggers on both tables
assign the code, so *every* creation path — staff registration, portal self-registration,
seeds, staging loaders — establishes a Patient ID with zero per-site code. (Application code
never generates codes; generated CRUD omits the column and the trigger fills it.)

**Portal assignment = identity convergence.** When a portal account is assigned to a chart
(`portal_patient_relationships`, `relationship_type='self'`), the two identities converge to
ONE code — **the earlier-established side wins**:

- *Portal-first* (the founder's flow): the account registered before the chart existed → the
  chart **adopts the portal's ID**. A patient who signed up online keeps the same Patient ID
  from first touch through their chart.
- *Chart-first*: the chart predates the account → its ID has already been communicated (on
  paperwork, in messages), so the **account adopts the chart's ID** instead of re-numbering
  the chart.

Caregiver/dependent (non-self) relationships never adopt — one caregiver's ID cannot become
three children's chart IDs. A patient with **two charts at two practices** (e.g. Medical +
Aesthetics, which never share data) keeps a distinct Patient ID per chart; their portal account
converges with one of them. This is measured live: 51 of 52 existing self-assignments
converged; the one holdout is exactly this two-practice case.

## What is live (2026-08-07)

| Piece | State |
|---|---|
| `patients.patient_number` + unique index + `NOT NULL` | LIVE — 211/211 charts backfilled |
| `portal_users.patient_number` + unique index | LIVE — 764/764 accounts backfilled |
| `patient_number_registry` (issuance + never-reuse) | LIVE — 975 codes registered |
| Assignment triggers (chart, portal) + convergence trigger | LIVE |
| `PATIENTS.PATIENT_NUMBER` in the canonical DDL XML | Committed; the next cloud build regenerates the JEO/CRUD |
| `util/PatientRef` resolver (either-form patient references) | Committed |
| Patients API responses carry `patientNumber` | Committed (list, detail, chart bundle) |
| Payments APIs accept a Patient ID as `patientId` | Committed (checkout, balance, card-on-file) |
| Portal registration precise chart claim: Patient ID + DOB | Committed (skips fuzzy name matching; DOB stays required so a mistyped code cannot land on a stranger's chart) |

## Using it

**APIs.** Anywhere the payments platform takes a `patientId`, either form works — the chart
UUID or the six-character Patient ID. Fleet adoption recipe (2 lines in any route):

```java
patientId = com.claimsprocessing.util.PatientRef.resolve(conn, patientId);   // code -> uuid; uuid passes through
if (patientId == null) { /* 404: no patient matches that Patient ID */ }
```

Response enrichment: `com.claimsprocessing.util.PatientRef.numberOfPooled(patientUuid)`
(after the next CRUD regeneration, `getPATIENT_NUMBER("")` on the PATIENTS JEO is preferred).

**Display.** The user-facing label is **"Patient ID"**. UI surfaces (chart header, kanban
cards, schedules, POS, receipts, portal) should show the Patient ID wherever a patient is
referenced and stop showing raw UUIDs. Lookups by Patient ID should confirm name + DOB on
screen before navigating (spoken codes get transposed).

**Relationship to MRN.** `patients.mrn` remains the per-practice *legacy/import* record number
(201 of 211 live charts carry one). The Patient ID is the platform's own identifier: global,
collision-proof, format-guaranteed. They coexist; new workflows use the Patient ID.

## Direction of travel (founder directive)

The Patient ID is to become the reference for patient access **throughout the entire system**,
including foreign-key access, with the UUID remaining on the patient record itself. The staged
program (tracked in `AGENTS.md`):

1. ✅ Identity layer: issuance, registry, backfill, convergence (this page).
2. ✅ Reference layer begins: resolver + payments acceptance + API exposure + portal claim.
3. UI display swap (AgentUI) — every patient-facing surface shows Patient ID.
4. Remaining APIs accept either form at the boundary (per-lane, the 2-line recipe).
5. FK conversion, per-domain, behind characterization coverage: new referencing columns adopt
   the Patient ID; existing `patient_id` UUID columns convert domain by domain with
   ARCH-supervised migrations (hundreds of tables; the registry's global uniqueness makes the
   conversion well-defined).

## Invariants (testable)

1. Every patient chart has exactly one Patient ID; it never changes except by portal-adoption
   at assignment, and never after it has been posted against (financial/clinical references).
2. No two charts, no two portal accounts, and no chart/account pair (except a converged
   self-assignment) share a code; nothing ever reuses a registered code.
3. Codes contain no PII and no sequence information.
4. A Patient ID accepted anywhere a `patientId` is accepted resolves to the same rows the UUID
   resolves to — one patient, two spellings.
