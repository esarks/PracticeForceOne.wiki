# PracticeForceOne MR2 Source-Of-Truth Worksheet

Review date: 2026-06-23
Last updated: 2026-06-23

> Status note (2026-06-23): MR2 is DELIVERED / historical. So is MR3-MR6 (MR6 delivered 2026-06-22). MR7 is the current active backlog (see [PracticeForceOneMR7Table.md](PracticeForceOneMR7Table.md)). This worksheet remains the reference migration source-of-truth matrix for any future legacy-conversion customer; the "MR2 first action" / "Immediate Agent1 Next Actions" entries below are a retrospective record of the original planning intent, not open work.

## How To Use This Worksheet

Before any import, archive, workflow build, or cutover decision, each row needs a current data source, PracticeForceOne target owner, posture, and open questions.

Allowed current-owner values:

- Legacy EHR or export source
- Billing-company, clearinghouse, payer, or other non-EHR operational source where applicable
- Billing company
- Paper/manual
- Staff memory
- External vendor
- Unknown

Allowed MR2 target-owner values:

- PracticeForceOne active workflow
- PracticeForceOne archive/document
- PracticeForceOne native RCM
- Optional legacy archive/import source
- Approved non-EHR external service
- Manual during pilot
- Deferred

Allowed migration posture values:

- Migrate active
- Import preview first
- Archive only
- Approved non-EHR service or defer
- Defer native eRx unless approved
- Manual pilot
- Defer
- Needs discovery


## Pilot Assumptions

These assumptions guide MR2 implementation while no real clinic is available. Mark and Angelie validation is useful for future conversion planning, but it is not a blocker for seeded standalone MR2 buildout.

- A legacy EHR or export source may be the familiar day-to-day EHR surface for a future conversion customer.
- Billing-company, clearinghouse, payer, or other non-EHR operational sources may be approved external services, but not EHR dependencies.
- Legacy systems may provide historical exports or archive records only.
- PracticeForceOne MR2 should begin as the operating command center for a seeded standalone demo/pilot workflow, not as an immediate rip-and-replace for every backend function at a real clinic.
- Hospital-system depth is not an MR2 parity target.
- Mock payer, clearinghouse, eligibility, ERA/payment, denial, authorization, and A/R services are valid MR2 proof infrastructure until real external integrations are approved.


## Source-Of-Truth Matrix

| Domain | Current owner | MR2 target owner | Migration posture | Agent owner | Open questions | MR2 first action |
| --- | --- | --- | --- | --- | --- | --- |
| Patient demographics | Unknown legacy/manual source | PracticeForceOne active workflow | Import preview first | Agent1 | Which system has the cleanest legal name, DOB, phone, email, address, sex/gender, identifiers? | Build patient import field map and duplicate-check rules |
| Patient identifiers | Unknown | PracticeForceOne active workflow plus archive links | Import preview first | Agent1 | Are legacy patient ids both available in export? | Preserve external ids for reconciliation |
| Duplicate patient history | Unknown/manual | PracticeForceOne active workflow | Needs discovery | Agent1 | Are duplicate charts known today? | Add duplicate review column to patient import preview |
| Active patient status | Unknown | PracticeForceOne active workflow | Import preview first | Agent1 | Which patients are active enough for pilot? | Define active-patient inclusion rule |
| Insurance: Medicare choice | Unknown/manual | PracticeForceOne active workflow | Import preview first | Agent1 | Is Medicare captured distinctly today or inferred from payer? | Map Medicare doesn't apply, Part A, Part B, A & B, Advantage, Medigap |
| Insurance: primary | Unknown legacy/manual source | PracticeForceOne active workflow | Import preview first | Agent1 | Which system has payer/member/subscriber/group/effective dates? | Build primary insurance import preview |
| Insurance: secondary | Unknown legacy/manual source | PracticeForceOne active workflow | Import preview first | Agent1 | Is secondary coverage reliably stored? | Build secondary insurance import preview |
| COB order | Unknown/manual likely | PracticeForceOne active workflow | Needs discovery | Agent1 / Agent3 | What COB rules must PracticeForceOne own for billing? | Define COB ownership before claim creation |
| Future appointments | Unknown legacy/manual source | PracticeForceOne active workflow | Import preview first | Agent1 | Which system owns future schedule? | Build future appointment import preview |
| Historical appointments | Unknown | PracticeForceOne archive/document reference | Archive only | Agent1 | How much history is useful? | Decide archive vs active import |
| Provider roster | Unknown | PracticeForceOne active workflow | Import preview first | Agent1 | Which system has NPI, specialty, location, schedule assignment? | Build provider import field map |
| Provider availability | Manual or legacy source likely | PracticeForceOne active workflow | Manual pilot then migrate | Agent1 | Are templates exportable or manually configured? | Define pilot provider schedule manually first |
| Appointment types | Unknown | PracticeForceOne active workflow | Needs discovery | Agent1 | Does current system use visit types/durations? | Map pilot appointment types and durations |
| Patient portal identities | Legacy source likely | PracticeForceOne active workflow | Re-invite or relink | Agent1 / Agent3 | Can portal users be exported or must patients be re-invited? | Define portal user transition policy |
| Historical portal registrations needing repair | PracticeForceOne build-specific records | PracticeForceOne active workflow plus repair audit | Repair preview first | Agent3 | Which portal users were created before build 1195 and still lack promoted insurance or correct Kanban state? | Use MR2 historical portal repair mode before pilot validation |
| New patient intake forms | Legacy/manual | PracticeForceOne active workflow | Build native MR2 workflow | Agent1 | Which forms are used today? | Map required intake forms into Dynamic Forms |
| Pre-check-in forms | Legacy/manual | PracticeForceOne active workflow | Build native MR2 workflow | Agent1 | What is collected before visit today? | Confirm MR2 check-in form requirements |
| Submitted portal packets | Legacy source likely | PracticeForceOne archive/document plus active workflow | Archive only for history; active native for new | Agent1 | Are prior packets needed in active chart? | Import historical packets as documents if needed |
| Medications active list | Legacy source likely | PracticeForceOne active workflow | Import preview first | Agent1 | Are meds exported as structured rows? | Build medication import/reconciliation map |
| Medication source/reconciliation | Unknown | PracticeForceOne active workflow | Needs discovery | Agent1 | Can current system distinguish patient-reported vs provider-reviewed? | Add source/status model to MR2 med reconciliation |
| E-prescribing history | Legacy source | External eRx service or deferred native workflow | Defer native eRx unless approved | Agent1 / Agent3 | Which system performs eRx and refill workflow? | Defer native eRx unless explicitly approved; document external-service boundary |
| Allergies | Legacy source likely | PracticeForceOne active workflow | Import preview first | Agent1 | Are reactions/severity exported? | Build allergy import/reconciliation map |
| Problems/active diagnoses | Legacy source likely | PracticeForceOne active workflow | Import preview first | Agent1 | Are active problems distinct from historical diagnoses? | Build active problem import map |
| Encounter notes | Legacy source likely | PracticeForceOne archive/document plus selected active workflow | Archive only initially | Agent1 | Are notes structured, PDF, C-CDA, or TSV text? | Preserve history as documents/archive; pilot new encounters natively |
| Encounter templates | Legacy source | PracticeForceOne active workflow | Manual pilot | Agent1 | Which templates are needed for pilot visit types? | Define pilot templates |
| Documents/scans | Legacy source | PracticeForceOne archive/document | Archive only | Agent1 / Agent3 | Are documents exportable with patient ids and dates? | Define document import/archive policy |
| Lab orders | Legacy source/external | PracticeForceOne lightweight tracking; external service only if approved | Lightweight tracking first; external transaction integration only if approved | Agent2 / Agent3 | Which process sends lab orders today? | Track only order follow-up in MR2 unless integration exists |
| Lab results | Legacy source/external | PracticeForceOne lightweight follow-up plus archive | Lightweight tracking first; external transaction integration only if approved | Agent2 / Agent3 | Which process receives results today? | Define result follow-up card model |
| Imaging orders/results | Legacy source/external | PracticeForceOne lightweight tracking plus archive | Lightweight tracking first; external transaction integration only if approved | Agent2 / Agent3 | Are imaging reports scanned, interfaced, or manual? | Define imaging follow-up workflow |
| Referrals | Legacy/manual | PracticeForceOne workflow card | Manual pilot | Agent2 | How are referrals tracked today? | Add referral follow-up to lightweight order/result model |
| Outpatient procedure readiness | Manual likely | PracticeForceOne active workflow | Build native MR2 workflow | Agent2 | Which procedures matter first? | Define procedure readiness card fields |
| Clinical follow-up tasks | Manual/staff memory | PracticeForceOne active workflow | Build native MR2 workflow | Agent2 | What follow-up work is currently invisible? | Define care-plan-lite task types |
| Claims | Legacy/billing-company export may exist | PracticeForceOne active workflow | Build native target; import history only | Agent3 | Which claim functions are day-one scope versus deferred? | Define claim lifecycle and clearinghouse boundary without another EHR dependency |
| Claim status | Clearinghouse/payer/manual status | PracticeForceOne active workflow | Build native target; import history only | Agent3 | Which status source is available first? | Define claim status source ids, refresh cadence, and reconciliation proof |
| Payments/ERA | ERA/payment source or legacy export may exist | PracticeForceOne active workflow | Build native target or explicitly defer | Agent3 | Which ERA/payment path is first? | Define payment/ERA source ids and posting-owner proof |
| Denials | Payer/clearinghouse/billing-company export may exist | PracticeForceOne active workflow | Build native target; import history only | Agent3 | Where are denials worked on day one? | Build denial work with CARC/RARC/source id evidence |
| A/R follow-up | PracticeForceOne claim/payment data plus optional import | PracticeForceOne active workflow | Build native target | Agent3 | Which aging buckets and follow-up rules are required? | Define A/R aging bucket reconciliation and stale-work rules |
| Clearinghouse setup | Clearinghouse vendor | PracticeForceOne admin/configuration | Build native target when submission is in scope | Agent3 | Which clearinghouse path is first? | Treat unknown clearinghouse owner as hard stop for production submission |
| Patient statements | PracticeForceOne balances plus optional delivery vendor | PracticeForceOne active workflow | Build native target or explicitly defer | Agent3 | Which statement workflow is day-one scope? | Decide statement source and balance owner before dashboard claims |
| Audit/history | Legacy source | Archive/import reference | Archive only | Agent3 | What audit evidence must remain accessible? | Document retention model |
| Reports | Legacy source/manual | PracticeForceOne owner dashboard plus optional imported/archive reports | Build owner dashboard | Agent1 / Agent3 | Which current reports are relied on? | Map report needs to MR2 dashboard |


## Import Preview Requirements

Every import preview should show:

- source system
- source file or feed name
- source record id
- proposed PracticeForceOne target record
- match confidence
- duplicate warnings
- required-field gaps
- inactive or historical flag
- import action: create, update, link, archive, skip
- reason for skip or warning
- user who approved import
- timestamp

No import should write directly to production during MR2 startup. Import preview and staging proof come first.


## Seeded Pilot Provider / Location Placeholder

Real pilot provider/location is not yet confirmed. MR2 implementation should therefore use a seeded standalone provider/location/date range until a clinic is available.

Decision needed:

- seeded pilot clinic/location
- seeded pilot provider
- seeded pilot appointment types
- seeded pilot date range
- whether a future real pilot runs standalone in PracticeForceOne with optional legacy read-only reference

Until confirmed, build planning should assume one seeded provider, one seeded location, selected visit types, mock payer/clearinghouse services, and staging-first import/proof.


## Immediate Agent1 Next Actions

1. Convert this worksheet into implementation tickets for seeded standalone MR2, with PracticeForceOne as the active workflow owner unless explicitly deferred.
2. Define the seeded pilot provider/location/date range and appointment types.
3. Confirm which future legacy source export files may be available, but do not block seeded implementation on those exports.
4. Draft import-preview column requirements for patient, insurance, appointment, medication, allergy, problem, document, claim, denial, and A/R.
5. Update [PracticeForceOneMajorRelease2.md](PracticeForceOneMajorRelease2.md) with any blockers found from this worksheet.

---

## Review Epilog -- 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as a reference doc (migration source-of-truth matrix / planning worksheet); content is largely evergreen and remains valid as the legacy-conversion field map for a future customer.
- Verified the sibling links resolve: [PracticeForceOneMajorRelease2.md](PracticeForceOneMajorRelease2.md) and the "build 1195" historical-portal-repair reference (consistent with PracticeForceOneMR2ImportPreviewSpec.md). No [[wikilinks]] present; existing relative links left as-is.
- Corrected: refreshed the stale Review date / Last updated header from 2026-06-05 to 2026-06-23, and added a status note clarifying MR2 (and MR3-MR6) are delivered/historical while MR7 is the active backlog -- so the "first action" rows read as a retrospective record, not open work.
- No flags: no platform-truth or delivered-vs-planned factual errors in the body (the matrix never asserts infra/deploy mechanics, so nothing contradicted the Cloud Run / hermetic Cloud Build ground truth).
