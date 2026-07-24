# PracticeForceOne MR2 Pilot Scope Worksheet

Review date: 2026-06-05
Last updated: 2026-06-05

## Core Rule

MR2 should start with a controlled synthetic pilot, not a real-clinic cutover.

The pilot scope must be narrow enough to prove daily operational value using seeded practice data, mock payer/clearinghouse services, and browser/API UAT evidence. Real clinic participation is not required for MR2 completion.


## Pilot Identity

| Field | Planned value | Confirmation needed |
| --- | --- | --- |
| Pilot practice | Seeded MR2 Demo Practice | Confirm display name used in staging seed data |
| Pilot location | Seeded primary location | Confirm timezone and room/resource set |
| Pilot providers | One or two seeded providers | Confirm seeded provider names and specialties |
| Pilot specialties | Ambulatory primary-care/cardiology style workflows | Confirm visit templates represented in staging |
| Pilot start date | Synthetic date range | Confirm rolling date seed strategy |
| Pilot duration | Five-week seeded operating horizon | Confirm staging reset and repeatability |
| Historical source files | Optional only | Use generated/import-preview sample files when no real files exist |
| Runtime EHR dependency | None | PracticeForceOne owns MR2 pilot workflow |
| Billing owner during pilot | PracticeForceOne with mock payer stack | Confirm day-one native RCM scope and mock service boundaries |


## Day-One Pilot Boundaries

Recommended first pilot boundaries:

- One seeded practice.
- One seeded location.
- One or two seeded providers.
- Future schedule generated directly in PracticeForceOne for a limited date range.
- Active seeded patients needed for the provider schedule.
- New patient portal registration and staff review.
- Insurance capture and promotion for primary, secondary, and Medicare choice.
- Kanban day-board visibility from scheduling through provider-ready.
- Encounter documentation for selected visit templates only.
- Billing/RCM visibility through PracticeForceOne-owned mock payer, mock clearinghouse, mock ERA/payment, mock denial, and manual-review workflows.

Out of scope until explicitly approved:

- Full historical chart migration from a real clinic.
- Full production claims cutover.
- Full eRx buildout.
- Full lab/imaging interface buildout.
- Multi-location rollout.
- Multi-specialty procedure module replacement.
- Enterprise hospital workflow parity.


## Provider Scope

| Provider | Role | Include in pilot? | Calendar source | Encounter templates needed | Billing implications |
| --- | --- | --- | --- | --- | --- |
| Seeded Provider 1 | Provider | Yes | PracticeForceOne staging seed/template | New patient and follow-up | Mock claim/coding/denial/payment proof |
| Seeded Provider 2 | Provider | Optional | PracticeForceOne staging seed/template | Follow-up/procedure consult if needed | Mock RCM variation proof |
| Other provider | TBD | No until approved | TBD | TBD | TBD |

Provider-scope questions:

- Which seeded provider is the first scheduling test
- Which seeded provider has the least complex template needs
- Which seeded provider has the most representative mock insurance/billing workflow
- Which seeded provider schedule should be generated first
- Which mock billing scenarios prove native PracticeForceOne behavior without external production dependencies


## Location Scope

| Location | Include in pilot? | Scheduling impact | Billing impact | Notes |
| --- | --- | --- | --- | --- |
| Seeded clinic location | Yes | Provider availability, rooms, appointment types | Place of service, mock payer rules | Confirm address, timezone, and location id |
| Other location | No until approved | Avoid cross-location calendar drift | Avoid payer/location confusion | Add only after first-location proof |

Location-scope questions:

- Which seeded location name, timezone, rooms, and place-of-service values should be used
- Do seeded providers rotate between locations in MR2, or is one location enough
- Which mock payer/location rules should be represented
- Do generated archive/import samples need location ids for preview testing


## Appointment-Type Scope

| Appointment type | Include day one? | Required workflow | Portal/check-in needs | Notes |
| --- | --- | --- | --- | --- |
| New patient visit | Yes | Portal registration, insurance review, scheduling, arrival, check-in, rooming, provider encounter | Full questionnaire, primary/secondary insurance, Medicare choice | High-value pilot workflow |
| Established patient follow-up | Yes | Scheduling, check-in, medication/allergy review, provider encounter | Shorter questionnaire | Good daily-volume proof |
| Procedure consult | Maybe | Scheduling, referral/authorization, procedure readiness | Insurance and prior auth prompts | Include only if current clinic need |
| Outpatient procedure | Later | Procedure readiness, orders, nursing/procedure plan, billing readiness | Consent and prep instructions | MR2 planning only unless approved |
| Lab-only/imaging-only | Later | Order/result tracking | Limited check-in | Not day-one unless common |


## Patient Scope

Day-one patient import should prioritize:

- Patients with future appointments in the pilot date range.
- Patients with active insurance needed for those appointments.
- Patients with active medications, allergies, and problems needed for safe encounter review.
- New portal registrants who need staff review and chart creation.

Day-one patient import should not attempt:

- Every inactive historical patient.
- Every historical encounter note.
- Every scanned document unless needed for active care.
- Every closed claim or payment unless needed for A/R or denial continuity.


## Data Range Scope

Recommended MR2 pilot data ranges:

| Data domain | Recommended pilot range | Reason |
| --- | --- | --- |
| Future appointments | 2 to 6 weeks | Enough schedule proof without broad cutover risk |
| Active patients | Patients with future appointments plus recent active patients | Keeps duplicate review manageable |
| Medications/allergies/problems | Active/current only | Safety-critical for encounter pilot |
| Documents | Generated clinically relevant or linked archive samples | Avoid heavy historical migration first |
| Claims/denials/A/R | Seeded open and active mock work | Proves RCM visibility without real payer integration |
| Historical encounters | Archive/link first | Avoid pretending imported history is newly authored documentation |


## Cutover Decision Gates

Do not expand the pilot until these are true:

- Source-of-truth worksheet is reviewed for the pilot domains.
- Import preview produces duplicate/match warnings before writes.
- Portal registration can create/link charts without duplicates.
- Calendar and Kanban agree on appointment identity.
- New scheduling does not imply arrival or provider-ready state.
- Check-in and rooming states are distinct.
- Encounter templates are adequate for selected visit types.
- Insurance promotion is visible in Patient Chart.
- RCM day-one ownership or explicit deferral is labeled for every RCM-related work item.
- UAT evidence exists for the pilot workflow.


## Open Decisions

- Which seeded practice/location/provider combination is the first pilot
- Is the first pilot focused on new patients, established follow-ups, or both
- Which appointment types are safe for day one
- Does PracticeForceOne generate the future schedule, or does staging seed it from a sample import file
- Which native RCM functions use mock services in the first pilot, and which are explicitly deferred
- Which generated historical records are needed immediately versus archive-only
- What is the first expansion criterion after the pilot succeeds

---

## Review Epilog -- 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: CURRENT.

- Verified this is a forward-looking MR2 pilot-scope planning worksheet (Planned values, Confirmation needed, Open Decisions); it carries no build numbers, deploy paths, platform claims, or [[wikilinks]] that could drift.
- The synthetic-pilot / mock-payer-stack / native-RCM / no-runtime-EHR-dependency framing remains consistent with current truth; no factual corrections were required.
- Context note for readers: MR2 is now historical/delivered (as are MR3-MR6; MR7 is the active backlog). This worksheet should be read as a retrospective planning record, not an open pilot. The original 2026-06-05 review/last-updated dates were left intact since the planning content was not re-authored.
