# Practice EHR Capability Research

Review date: 2026-06-05
Last updated: 2026-06-05

## Research Protocol

Use this page as the common Practice EHR knowledge base.

Rules:

1. Prefer official Practice EHR, ONC/CHPL, certification, developer, and support materials.
2. Date-stamp major findings when they depend on current product/certification state.
3. Separate observed Practice EHR capabilities from PracticeForceOne implementation decisions.
4. Add sources next to each capability cluster.
5. Do not copy large source text. Summarize and link.
6. When a capability is unclear, mark it as `Needs verification`.
7. Every research entry must produce at least one of: build implication, UAT implication, compliance implication, or open decision.

## Agent Expertise Contract

The user has asked Agent1 and Agent2 to become experts in Practice EHR and its capabilities. This document is the shared study ledger.

| Agent | Current expertise obligation | Output expected |
| --- | --- | --- |
| Agent1 | Keep the plan coordinated so all agents work from one capability ledger | Ownership rows, progress dashboard, decision queue, parity coverage, deploy order |
| Agent2 | Convert assigned Practice EHR capability research into PracticeForceOne schema/API/UI/UAT implementation details | Build implications, technical gaps, mock-first integration contracts, implementation slices |
| Future agents | Read this page before touching Practice EHR work | Slice handoff that cites capability family, sources, and affected PracticeForceOne workflow |

Minimum expertise bar before starting a Practice EHR slice:

1. Name the Practice EHR capability family being replaced.
2. Identify whether the source is official, certification/developer, review/market, or inferred.
3. Map the capability to existing PracticeForceOne strengths and gaps.
4. Define the replacement behavior in testable terms.
5. Identify any FHIR, USCDI, C-CDA, ONC, audit, PHI, or vendor implication.

## High-Level Product Understanding

Practice EHR is an ambulatory, cloud EHR and practice-management platform aimed at independent and smaller medical practices. Its public product surface includes:

| Capability cluster | What Practice EHR appears to offer | PracticeForceOne Clinical implication |
| --- | --- | --- |
| Cloud EHR | Web-based EHR, automatic updates, chart access from devices | PracticeForceOne Clinical should stay browser-first and low-administration |
| Charting | Patient charts, encounter notes, customizable templates, structured clinical data | Build chart summary, note templates, longitudinal lists, signed-note controls |
| E-prescribing | ePrescribe, EPCS path, medication workflow | Buy/integrate eRx and drug knowledgebase; do not build network internally |
| Labs/imaging | Orders, result receipt, structured results, abnormal flags, order/result list | Build orders/results module plus interface partner strategy |
| Patient engagement | Patient portal/PHR, online booking/check-in, forms, education, record access | Build portal, intake, messaging, result/document release, payments |
| Billing/practice management | Billing services, payer enrollment, claims scrubbing, statements, payment posting, AR, denial management | PracticeForceOne already has a major advantage; connect chart events directly to RCM |
| Reporting | Quality, clinical, and practice-management reporting | Add EHR operational reports around current RCM reports |
| Interoperability | FHIR APIs, developer center, labs/imaging/billing APIs, EHI export resources | Build FHIR/C-CDA/export and API strategy from the start |
| Certification | ONC-certified Practice EHR 3.7 with listed criteria and extra software | Maintain ONC gap matrix and evidence binder as a major workstream |
| Support/training | Support via phone/chat/tickets, knowledge base, one-on-one training | Commercial hardening needs support tooling and implementation playbooks |

## Current Official-Source Findings

Last reviewed: 2026-05-20 by Agent1.

| Finding | Why it matters for PracticeForceOne Clinical | Source |
| --- | --- | --- |
| Practice EHR markets EHR, billing services, billing software, ePrescribe, value-add options, patient engagement, and independent-practice support as connected product areas | The replacement cannot be only an encounter-note editor; it must support the whole outpatient operations loop | https://www.PracticeEHR.com/fhir/ |
| Practice EHR publicly lists pricing at $199/month per provider with an annual commitment | Cost/value positioning should be tracked as part of the replacement strategy for small practices | https://www.PracticeEHR.com/fhir/ |
| Practice EHR publishes FHIR API specs with SMART standalone launch, EHR launch, and system/bulk-data app patterns | PracticeForceOne needs SMART/FHIR launch flows and bulk export in the interoperability roadmap | https://www.PracticeEHR.com/fhir/api-specifications/ |
| The published FHIR resource set covers clinical chart, orders/results, medications, coverage, identity, documents/C-CDA, provenance, and organization/provider data | PracticeForceOne schema/API backlog should map to that resource set so we do not build a local-only EHR | https://www.PracticeEHR.com/fhir/api-specifications/ |
| Practice EHR advertises a developer ecosystem with 600+ companies, labs API usage by 300+ independent hospitals/health system labs, and imaging API connectivity | The PracticeForceOne build should assume partner APIs and event logs from the beginning, with deterministic mocks before production vendors | https://www.PracticeEHR.com/practice-ehr-apis/ |
| Practice EHR FHIR materials tie certified EHR obligations to the 21st Century Cures Act API requirement | ONC/FHIR evidence needs to be kept current during the build, not reconstructed late | https://www.PracticeEHR.com/blog/fhir-integration-guide/ |
| Practice EHR USCDI capture material maps allergies/reactions to patient chart, assessment/plan to SOAP note, and availability through C-CDA/API | Clinical tables, note sections, and export behavior need field-level USCDI mapping | https://www.PracticeEHR.com/assets/misc/practice-ehr-USCDI.pdf |

## FHIR Resource Parity Seed

Practice EHR's published FHIR specification lists these resource families. Use this as the first pass for the PracticeForceOne Clinical FHIR/USCDI gap matrix.

| FHIR resource family | Practice EHR implication | PracticeForceOne build implication |
| --- | --- | --- |
| Patient, RelatedPerson | Patient identity, contacts, responsible parties | Extend patient/portal identity and relationship handling |
| Practitioner, Organization, Location | Provider, practice, facility, and organization graph | Reuse providers/practices/organizations; add clinical location depth where needed |
| Encounter | Visit lifecycle and clinical context | Harden appointment-to-encounter, status history, signed encounter workflow |
| Condition | Problem list and diagnosis context | Add longitudinal problem list separate from claim diagnoses |
| AllergyIntolerance | Allergy chart data | Add allergies table/API/UI and review workflow |
| MedicationRequest, MedicationDispense | Prescribing and medication activity | Add medication list/reconciliation; integrate eRx vendor later |
| Observation | Vitals, labs, clinical observations | Add vitals/flowsheets and observation-compatible result model |
| DiagnosticReport, Specimen, ServiceRequest | Orders/results and lab/imaging workflow | Build orders/results inbox and partner adapters |
| DocumentReference/C-CDA | Chart documents and continuity of care export | Add document metadata, C-CDA/EHI export plan |
| Procedure | Procedures performed/ordered | Add procedure documentation and claim charge linkage |
| Coverage | Insurance coverage | Reuse patient_insurances and FHIR coverage work |
| CarePlan, CareTeam, Goal | Care management and plans | Later R2/R4 clinical depth; keep schema extensible |
| Provenance | Audit and source attribution | Map clinical writes, AI suggestions, imports, and partner events to audit/provenance |

## Capability Deep Dive

### 1. Ambulatory EHR and Charting

Observed capabilities:

- Cloud EHR positioned for independent practices.
- Patient chart and encounter charting workflow.
- Customizable charting templates.
- Template notes and shortcuts.
- Specialty-oriented EHR pages, such as internal medicine.
- Flowsheets and structured clinical tracking are referenced in product materials.
- Ability to share chart information with other providers is referenced.

Capabilities PracticeForceOne Clinical needs:

| Capability | Build expectation |
| --- | --- |
| Patient chart summary | Demographics, insurance, alerts, problems, allergies, meds, vitals, documents, encounters, RCM timeline |
| Encounter documentation | SOAP/H&P/procedure/phone notes, drafts, signing, amendments |
| Templates | Specialty templates, macros, snippets, smart fields |
| Clinical lists | Problems, allergies, meds, immunizations, histories, vitals |
| Clinical timeline | Encounters, orders, results, prescriptions, claims, denials, payments |
| Secure sharing | C-CDA/FHIR/document sharing path |

Primary sources:

- Practice EHR medical charting: https://www.PracticeEHR.com/emr-medical-charting/
- Practice EHR medical management: https://www.PracticeEHR.com/practice-management/medical-management/
- Practice EHR templates article: https://www.PracticeEHR.com/blog/save-time-templates/
- Practice EHR internal medicine page: https://www.PracticeEHR.com/ehr/internal-medicine/

### 2. Scheduling, Check-In, and Front Desk

Observed capabilities:

- Practice-management material references communication, online check-in, intake, eligibility checks, and practice workflows.
- Billing/service material references patient online booking/check-in through the patient portal context.
- Appointment-related capabilities are a core expectation for a Practice EHR replacement even when public pages describe them at a high level.

Capabilities PracticeForceOne Clinical needs:

| Capability | Build expectation |
| --- | --- |
| Calendar | Day/week/provider views, appointment cards, status colors |
| Appointment types | Duration, default forms, color, location, telehealth flag |
| Availability | Provider schedule, blocks, holidays, resource scheduling |
| Status lifecycle | Scheduled, confirmed, checked-in, roomed, in-progress, checked-out, no-show, cancelled |
| Check-in | Eligibility, balances, forms, patient updates, encounter open/create |
| Reminders | SMS/email/voice with consent and opt-out |
| Waitlist | Fill cancellations and requested windows |

Primary sources:

- Practice EHR practice management: https://www.PracticeEHR.com/practice-management/
- Practice EHR billing services: https://www.PracticeEHR.com/practice-management/medical-billing-services/
- Practice EHR patient engagement: https://www.PracticeEHR.com/patient-engagement/

### 3. Patient Engagement and Portal

Observed capabilities:

- Practice EHR materials describe Patient Fusion / personal health record / portal access.
- Patients or authorized representatives can access shared records.
- Product materials mention online booking and checking in from home.
- Materials reference education, care decisions, forms, and patient access.
- ONC certification materials list Veradigm FollowMyHealth as additional required software for the 2024-certified product.

Capabilities PracticeForceOne Clinical needs:

| Capability | Build expectation |
| --- | --- |
| Portal identity | Invitation, registration, identity verification, authorized representatives |
| Forms | Intake, consent, history, specialty forms |
| Appointments | Request/book/check-in/cancel/reschedule workflow |
| Messages | Patient/staff secure messaging with routing |
| Records | Documents, result release, visit summaries |
| Payments | Statements and payment workflow linked to PracticeForceOne |
| Audit | Every access/release/message/payment event logged |

Primary sources:

- Practice EHR patient engagement: https://www.PracticeEHR.com/patient-engagement/
- Practice EHR billing services page, patient portal section: https://www.PracticeEHR.com/practice-management/medical-billing-services/
- Practice EHR ONC certified EHR page: https://www.PracticeEHR.com/onc-certified-ehr/

### 4. E-Prescribing and Medication Workflows

Observed capabilities:

- Practice EHR publicly markets ePrescribe.
- Product pages mention ePrescribe and EPCS in EHR/billing context.
- Internal medicine and template pages mention frequent prescription lists and template-driven ordering.
- Certification materials list MedAllies as additional software for current certified product.

Capabilities PracticeForceOne Clinical needs:

| Capability | Build expectation |
| --- | --- |
| Pharmacy search | Preferred and one-time pharmacy |
| Prescription compose | Medication, dose, sig, quantity, refills, DAW/substitution |
| Refill requests | Incoming refill queue and approve/deny/change actions |
| Medication history | Vendor medication history and reconciliation |
| Drug checks | Allergy, interaction, duplicate therapy, dose range |
| EPCS | Identity proofing, two-factor signing, audit |

Build/buy view:

- Buy/integrate the prescribing network.
- License drug data.
- Build local UX, audit, medication-list reconciliation, and integration adapter.

Primary sources:

- Practice EHR e-prescribing: https://www.PracticeEHR.com/e-prescribing/
- Practice EHR billing/EHR services page: https://www.PracticeEHR.com/practice-management/medical-billing-services/
- Practice EHR ONC certified EHR page: https://www.PracticeEHR.com/onc-certified-ehr/

### 5. Labs, Imaging, Orders, and Results

Observed capabilities:

- Practice EHR markets lab and imaging ordering/results.
- Materials describe access to many lab and imaging centers.
- Orders can be completed from the EHR and common panels saved as templates.
- Structured results can be received in chart with abnormal flags.
- Result sharing through patient portal is referenced.
- Developer center mentions Labs API and Imaging API.

Capabilities PracticeForceOne Clinical needs:

| Capability | Build expectation |
| --- | --- |
| Order composer | Lab/imaging order creation from encounter |
| Order templates | Common panels and provider favorites |
| Interface queue | Track outbound orders and inbound results |
| Structured results | Observations, reference ranges, abnormal flags |
| Result inbox | Provider review/signoff queue |
| Patient release | Portal release with audit and patient notification |
| Referral/share | Share orders/results/docs with outside providers |

Build/buy view:

- Build order/result domain and review UI.
- Use interface partner or limited pilot integrations first.
- Use document fallback for non-integrated facilities.

Primary sources:

- Practice EHR lab and imaging integration: https://www.PracticeEHR.com/lab-imaging-integration/
- Practice EHR developer center: https://www.PracticeEHR.com/developer-center/
- Practice EHR billing/EHR services page: https://www.PracticeEHR.com/practice-management/medical-billing-services/

### 6. Billing, Practice Management, and RCM

Observed capabilities:

- Practice EHR offers billing services around its EHR.
- Billing materials mention payer enrollment dashboard, payer compliance tools, claims scrubbing, same-day submission, statements, patient call center, payment posting, AR follow-up, refunds/credits, denial management, and financial reporting.
- Practice management page references billing, reporting, messaging, eligibility checks, document management, referrals, prescribing, lab/imaging, intake, and online check-in.

PracticeForceOne advantage:

PracticeForceOne already has strong RCM primitives. The replacement product should not merely match Practice EHR billing services. It should integrate the chart directly into:

- eligibility
- authorization
- charge capture
- coding assistance
- claim scrub
- denial prevention
- EDI submission
- ERA posting
- denial/appeal workflow
- patient statements/payments
- AR follow-up
- reporting

Capabilities PracticeForceOne Clinical needs:

| Capability | Build expectation |
| --- | --- |
| Encounter-to-charge | Signed encounter creates review item |
| Coding | Human-approved AI code suggestions |
| Claim creation | Approved charges create claims and claim lines |
| Traceability | Claim line -> charge -> note -> diagnosis -> provider |
| Denial prevention | Missing docs/auth/eligibility/rules before submission |
| Timeline | Claim/denial/payment status visible in chart |

Primary sources:

- Practice EHR medical billing services: https://www.PracticeEHR.com/practice-management/medical-billing-services/
- Practice EHR practice management: https://www.PracticeEHR.com/practice-management/
- Practice EHR billing services info page: https://info.PracticeEHR.com/practice-ehr-billing-services

### 7. Reporting and Analytics

Observed capabilities:

- Product materials mention quality, clinical, and practice-management reporting.
- Billing materials emphasize financial reporting and billing transparency.

Capabilities PracticeForceOne Clinical needs:

| Report family | Examples |
| --- | --- |
| Clinical operations | Unsigned notes, open encounters, result review, refill queue |
| Front desk | Today's schedule, check-in status, no-shows, eligibility gaps |
| Provider productivity | Visits, notes signed, charge lag, coding returns |
| RCM | First-pass acceptance, denials, AR, payer performance, charge lag |
| Quality | eCQM measures, care gaps, immunization/preventive care tracking |
| Portal | Invite adoption, form completion, portal payments |

Primary sources:

- Practice EHR medical billing services: https://www.PracticeEHR.com/practice-management/medical-billing-services/
- Practice EHR practice management: https://www.PracticeEHR.com/practice-management/

### 8. Interoperability, APIs, and Developer Ecosystem

Observed capabilities:

- Developer center describes FHIR APIs.
- Developer center references Labs API, Imaging API, and Billing API.
- ONC pages link to FHIR APIs, certified EHR API fees, and EHI export documentation.
- USCDI capture documentation exists.

Capabilities PracticeForceOne Clinical needs:

| Capability | Build expectation |
| --- | --- |
| FHIR APIs | Patient, Coverage, Encounter, Condition, AllergyIntolerance, Medication, Observation, DiagnosticReport, DocumentReference, Claim/EOB where applicable |
| SMART-on-FHIR | App registration, OAuth, launch contexts |
| C-CDA | Export and staged import |
| EHI export | Patient/practice export documentation and tooling |
| Partner APIs | Labs, imaging, billing/RCM, portal, callbacks |
| API governance | Versioning, scopes, audit, rate limits |

Primary sources:

- Practice EHR developer center: https://www.PracticeEHR.com/developer-center/
- Practice EHR FHIR guide page: https://www.PracticeEHR.com/fhir/
- Practice EHR USCDI capture document: https://www.PracticeEHR.com/assets/misc/practice-ehr-USCDI.pdf
- Practice EHR ONC certified EHR page: https://www.PracticeEHR.com/onc-certified-ehr/

### 9. ONC Certification and Compliance

Observed capabilities:

- Practice EHR 3.7 is listed as ONC certified.
- Current public ONC page lists date certified as August 26, 2024 and CHPL Certification ID `15.04.04.2924.Prac.37.01.1.240826`.
- Certification page lists additional required software: Updox, Veradigm FollowMyHealth, MedAllies.
- Certificate materials list tested certification criteria and eCQMs.

Capabilities PracticeForceOne Clinical needs:

| Capability | Build expectation |
| --- | --- |
| ONC gap matrix | Criteria, implementation, evidence, owner, status |
| Audit/security | HIPAA and ONC audit expectations |
| FHIR/patient access | Certified API path |
| C-CDA/EHI export | Export and interoperability |
| eCQM capture | Measure data model and reporting |
| Consent/release | Result/document sharing controls |
| Vendor dependencies | eRx, portal, secure messaging/communications, certification dependencies |

Primary sources:

- Practice EHR ONC certified EHR: https://www.PracticeEHR.com/onc-certified-ehr/
- Practice EHR 2024 compliance certificate PDF: https://www.PracticeEHR.com/assets/misc/Compliance_Certificate_practice_ehr_EHR_3.7_010626.pdf
- Practice EHR older/alternate certificate PDF: https://www.PracticeEHR.com/assets/misc/Compliance-Certificate-practice-ehr-EHR-3.7-052124.pdf

## Capability Inventory Checklist

Use this as the build knowledge checklist. Each row should eventually have a PracticeForceOne design, schema/API/UI mapping, and UAT coverage.

| Area | Capability | Research status | PracticeForceOne mapping |
| --- | --- | --- | --- |
| Scheduling | Calendar and appointment lifecycle | Initial official research | `appointments`, UI calendar, router APIs |
| Scheduling | Reminders | Initial official research | Needs reminder queue/vendor |
| Scheduling | Online booking/check-in | Initial official research | Portal + appointment workflow |
| Intake | Forms and patient updates | Initial official research | Needs forms module |
| Portal | Record access/download/share | Initial official research | Portal + FHIR/C-CDA/EHI |
| Portal | Secure messages | Initial official research | Needs messaging module |
| Portal | Statements/payments | Initial official research | Reuse PracticeForceOne statements/payments |
| Chart | Encounter charting | Initial official research | `encounters`, `encounter_notes` |
| Chart | Templates/macros | Initial official research | Needs clinical templates |
| Chart | Flowsheets/vitals | Initial official research | Needs vitals/flowsheets |
| Chart | Problems/allergies/meds | Initial official research | Needs longitudinal chart tables |
| eRx | Prescribing | Initial official research | Vendor integration |
| eRx | EPCS | Initial official research | Vendor + compliance workstream |
| eRx | Medication history/refills | Initial official research | Vendor integration + local med reconciliation |
| Orders/results | Lab orders/results | Initial official research | Orders/results module + interface partner |
| Orders/results | Imaging orders/results | Initial official research | Orders/results module + imaging adapter |
| Orders/results | Abnormal flags/result inbox | Initial official research | Result review tasks |
| Billing | Claim scrub/submission | Initial official research | Existing PracticeForceOne |
| Billing | Payment posting/AR/denials | Initial official research | Existing PracticeForceOne |
| Billing | Patient statements | Initial official research | Existing PracticeForceOne + portal |
| Reporting | Quality/clinical/practice reports | Initial official research | Extend reporting |
| Interop | FHIR APIs | Initial official research | FHIR roadmap |
| Interop | C-CDA/EHI export | Initial official research | Interop roadmap |
| Compliance | ONC certification | Initial official research | ONC gap matrix |
| Support | Help center/training/support | Initial official research | Commercial hardening |

## Research Backlog

| Research task | Owner | Status | Notes |
| --- | --- | --- | --- |
| Map Practice EHR support articles by workflow | Unassigned | Not started | Charting, scheduling, eRx, labs, portal, billing |
| Build ONC criteria matrix from Practice EHR certificate | Unassigned | Not started | Map each criterion to PracticeForceOne Clinical capability |
| Review Practice EHR FHIR developer guide details | Unassigned | Not started | Identify resource set, auth model, limitations |
| Review USCDI capture PDF | Unassigned | Not started | Map USCDI fields to schema backlog |
| Research Patient Fusion / FollowMyHealth overlap | Unassigned | Not started | Portal strategy and vendor dependency |
| Research eRx vendor dependency details | Unassigned | Not started | MedAllies/Surescripts path, EPCS obligations |
| Research lab/imaging API expectations | Unassigned | Not started | Partner integration strategy |
| Research billing service workflow in detail | Unassigned | Not started | Compare to PracticeForceOne RCM |
| Identify competitor gaps/users complain about | Unassigned | Not started | Use carefully; label non-official sources |

## Sources

- Practice EHR medical billing services: https://www.PracticeEHR.com/practice-management/medical-billing-services/
- Practice EHR ONC certified EHR: https://www.PracticeEHR.com/onc-certified-ehr/
- Practice EHR developer center: https://www.PracticeEHR.com/developer-center/
- Practice EHR practice management: https://www.PracticeEHR.com/practice-management/
- Practice EHR templates article: https://www.PracticeEHR.com/blog/save-time-templates/
- Practice EHR FHIR developer guide page: https://www.PracticeEHR.com/fhir/
- Practice EHR internal medicine page: https://www.PracticeEHR.com/ehr/internal-medicine/
- Practice EHR medical charting: https://www.PracticeEHR.com/emr-medical-charting/
- Practice EHR billing services info page: https://info.PracticeEHR.com/practice-ehr-billing-services
- Practice EHR USCDI capture PDF: https://www.PracticeEHR.com/assets/misc/practice-ehr-USCDI.pdf
- Practice EHR 2024 compliance certificate PDF: https://www.PracticeEHR.com/assets/misc/Compliance_Certificate_practice_ehr_EHR_3.7_010626.pdf

---

## Review Epilog -- 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: CURRENT.

- Classified as reference (external-product capability research / parity ledger for Practice EHR; content is largely evergreen and describes a third-party EHR, not PracticeForceOne build/ship/gate state).
- Verified no drift against current PracticeForceOne ground truth: the doc carries no build numbers, no MR status, no deploy-path or platform-architecture claims about PracticeForceOne, and no [[wikilinks]] -- so nothing here is contradicted by the live state (live prod build ~2048, MR6 delivered, MR7 active, hermetic Cloud Build / Cloud Run + Cloud SQL).
- Left the research "Review date" / "Last reviewed" fields (2026-06-05 / 2026-05-20) unchanged: those record when the EXTERNAL Practice EHR product/certification material was last checked, and I did not re-verify the vendor's public sources in this pass.
- Flag for founder: source URLs and the Research Backlog (all rows still "Unassigned / Not started") were not re-confirmed; if this research is meant to be live work, backlog owners and a fresh vendor re-check are still outstanding.
