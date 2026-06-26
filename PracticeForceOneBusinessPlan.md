# PracticeForceOne Business Plan

Review date: 2026-06-23
Last updated: 2026-06-23

## Executive Summary

The proposed business is a specialized medical billing, claims processing, and revenue-cycle management (RCM) practice serving independent physician groups, behavioral health practices, outpatient specialists, small clinics, and other providers that need reliable claim submission, denial reduction, payment posting, and A/R follow-up without building a full internal billing department.

The practice will operate as a HIPAA business associate for covered healthcare providers. HHS explicitly lists claims processing, billing, benefit management, practice management, and related data processing as business associate functions, so the business must run under signed Business Associate Agreements (BAAs), enforce HIPAA privacy and security controls, and treat all patient and insurance data as protected health information (PHI).

The core service promise:

- Convert provider encounter documentation into clean professional or institutional claims.
- Verify patient insurance and payer rules before submission.
- Submit claims electronically through HIPAA-standard transactions, usually ASC X12 837.
- Track acknowledgments, denials, remittances, and A/R until claims are paid, appealed, written off, or transferred to patient responsibility.
- Use PracticeForceOne as the operating system for multi-practice claim intake, eligibility, scrub, EDI, ERA posting, denial work, appeals, and reporting.

The initial positioning should be "high-touch, technology-enabled billing for small and midsize practices" rather than a generic clearinghouse. A clearinghouse transmits and normalizes EDI. This business should own the operational work: charge intake, coding review support, eligibility, claim correction, denial management, payment posting, monthly reporting, and client financial accountability.


## Key Industry Answers

### Do claims processing firms maintain a patient database with patient insurance

Yes, normally they do, but with important boundaries.

A billing or claims-processing firm usually maintains, or has controlled access to, a working patient database containing the minimum data necessary to perform billing. That commonly includes:

- Patient demographics: name, DOB, address, phone, gender, account number, MRN.
- Subscriber information: subscriber name, member ID, group number, relationship to patient.
- Insurance policies: payer, plan type, priority order, effective dates, termination dates, eligibility status, copay, deductible, coinsurance, secondary coverage, workers' comp or accident indicators.
- Provider and practice context: billing provider, rendering provider, NPI, taxonomy, location, place of service.
- Claim history: dates of service, procedure codes, diagnosis codes, modifiers, charges, status, denials, payments, adjustments, patient balance.

The billing company usually does not "own" the patient relationship. The provider remains the clinical and business source of truth, and the billing company maintains a billing copy, synchronized feed, or direct access to the provider's practice management / EHR system. For HIPAA and contract reasons, the database should be purpose-limited to payment and operations work, access-controlled by client/practice, auditable, encrypted, and governed by a BAA.

In a mature operation, the database is not just a static patient list. It is a billing ledger around each patient: coverage snapshots, eligibility checks, claim submissions, payer responses, ERAs/EOBs, follow-up notes, appeal letters, documents, audit trail, and reporting snapshots.

### How does the practice receive or build claims

There are several common claim intake models. A startup should support more than one because small practices vary widely in their technology maturity.

1. Direct system access: The billing staff logs into the client's EHR/practice-management system and works charges there, or exports from it into PracticeForceOne.
2. Interface feed: The client sends scheduled encounter, charge, demographic, and insurance files through API, SFTP, CSV, HL7, FHIR, or vendor-specific export.
3. Clearinghouse or payer feedback feed: 837 files, 999/277CA acknowledgments, 835 ERAs, and status transactions flow through a clearinghouse.
4. Manual charge entry: The client sends encounter forms, superbills, operative notes, charge tickets, hospital face sheets, or spreadsheets, and the billing company builds the claim.
5. Hybrid workflow: The provider's staff enters demographics and charges, while the billing company scrubs, corrects, submits, posts, and follows up.

The "claim" is assembled from multiple sources:

- Patient demographics and subscriber data.
- Patient insurance and coordination-of-benefits order.
- Provider, location, NPI, taxonomy, and payer enrollment data.
- Encounter date, place of service, diagnoses, procedures, modifiers, units, charges.
- Authorization, referral, accident, workers' compensation, or attachment data.
- Payer-specific billing rules and medical-necessity requirements.

The electronic output is usually an ASC X12 837 transaction: 837P for professional claims, 837I for institutional claims, or 837D for dental. Paper claims still exist, with CMS-1500 for professional claims and UB-04/CMS-1450 for institutional claims, but the normal commercial operating model is electronic submission.

### Is it usually through a coding sheet, like an encounter form

Often, yes, especially in smaller or less integrated practices. The terms vary: encounter form, superbill, charge ticket, fee ticket, routing slip, procedure sheet, or coding sheet.

In a traditional workflow, the provider marks CPT/HCPCS codes, ICD-10 diagnosis codes, modifiers, units, place of service, and notes on a superbill or encounter form. Billing staff then converts that into a claim. In a modern EHR workflow, the same information may be captured electronically at visit close and passed into charge review.

However, the encounter form is only one input. A clean claim also requires correct insurance, subscriber relationship, prior authorization, referral data, NPI/taxonomy, place of service, diagnosis pointers, payer-specific rules, timely filing data, and sometimes attachments. A good billing firm should treat the encounter form as charge source material, not as a finished claim.

For this business, the recommended intake hierarchy is:

1. Structured electronic charge feed where available.
2. EHR/practice-management export where API is not available.
3. Standardized digital encounter form / superbill for small practices.
4. Manual paper or PDF intake only as a transition path, priced higher due to labor and error risk.


## Market Opportunity

### Target Customers

The best initial customers are practices that have enough claim volume to feel revenue-cycle pain but not enough scale to run a sophisticated in-house billing operation.

Primary segments:

- Independent primary care groups with 1-10 providers.
- Behavioral health and therapy practices.
- Specialty practices with recurring payer rules, such as cardiology, orthopedics, dermatology, radiology, physical therapy, pain management, and allergy.
- New practices launching from paper, spreadsheets, or a weak billing vendor.
- Practices with high denial rates, high A/R, or staff turnover.
- Small billing services that need a stronger operating platform and may later become channel partners.

Initial focus should be professional claims (837P / CMS-1500 equivalent), not hospital institutional billing. Professional billing has a lower operational barrier, a larger base of small practices, and is a better fit for a startup. Institutional billing can be a phase-two service after the team has deeper UB-04/837I expertise.

### Customer Pain

Common pain points:

- Incomplete patient insurance records.
- Eligibility not checked before the visit.
- Claims rejected for missing or inconsistent patient, provider, or payer data.
- Coding gaps, missing modifiers, missing diagnosis pointers, and prior authorization misses.
- Denials worked late or not worked at all.
- ERAs posted manually or inconsistently.
- Poor visibility into claims in flight.
- No reliable monthly report on collections, denial rate, A/R aging, or payer performance.
- Billing staff turnover causing knowledge loss.
- Existing vendors paid a percentage but not accountable for process quality.

### Differentiation

The business should differentiate on operating rigor, not just lower price.

Differentiators:

- Claim scrub before submission.
- Eligibility and insurance maintenance as a core workflow.
- Denial prevention analytics by payer, provider, code, and location.
- Same-day or next-day charge entry SLA.
- Transparent A/R worklists and monthly reporting.
- Clear client-facing evidence: what was submitted, when, what payer response came back, what action was taken.
- PracticeForceOne AI-assisted denial reasoner and appeal drafting, with human review before submission.
- Multi-practice data isolation and reporting.


## Services

### Core Launch Services

1. Patient and insurance setup

 - Import or enter patient demographics.
 - Capture primary, secondary, and tertiary insurance.
 - Maintain subscriber IDs, group numbers, relationship codes, plan types, effective dates, termination dates, and insurance priority.
 - Run eligibility checks before claim submission where connected.
 - Flag stale, inactive, or inconsistent coverage.

2. Charge capture and claim creation

 - Receive encounter forms, superbills, charge files, EHR exports, or direct system queues.
 - Confirm provider, location, date of service, place of service, diagnoses, CPT/HCPCS, modifiers, units, and charges.
 - Create claims in PracticeForceOne or client PM system.
 - Route missing or ambiguous coding documentation back to the client.

3. Claim scrub and submission

 - Validate required fields.
 - Check eligibility, coverage dates, missing diagnoses, missing CPT, future DOS, provider data, prior authorization, MUE/NCCI-style issues, and payer-specific rules.
 - Submit clean claims through clearinghouse or payer portal.
 - Track acknowledgments and rejections.

4. Payment posting

 - Import 835 ERAs where available.
 - Post payments, contractual adjustments, deductibles, copay, coinsurance, and patient responsibility.
 - Reconcile batch totals against EFT/check amounts.
 - Handle paper EOBs during transition.

5. Denial management

 - Classify denials by payer, reason, CARC/RARC, provider, code, and root cause.
 - Correct and resubmit claims when appropriate.
 - Draft appeals for recoverable denials.
 - Track appeal deadlines and outcomes.

6. A/R follow-up

 - Work unpaid claims by aging bucket and payer.
 - Run status checks.
 - Escalate stalled claims.
 - Identify timely filing risk.
 - Recommend write-offs only under client-approved policy.

7. Client reporting

 - Monthly close package.
 - Charges, payments, adjustments, net collection rate, denial rate, first-pass acceptance, days in A/R, A/R aging, payer mix, top denial reasons, appeal recovery, and unresolved client tasks.

### Optional Add-on Services

- Provider credentialing and payer enrollment.
- Prior authorization support.
- Patient statements and patient collections coordination.
- Coding audit and documentation feedback.
- Fee schedule loading and underpayment review.
- Legacy A/R cleanup.
- Practice startup billing setup.
- Payer contract performance reporting.

### Services to Avoid at Launch

Avoid taking on work that creates high compliance or operational risk before the team is staffed for it:

- Clinical coding without certified coding review or clear provider sign-off.
- Aggressive collections outside documented client policy.
- Institutional hospital billing.
- Complex Medicare cost reporting.
- Legal appeals or compliance opinions.
- Any guarantee of payment or "zero denials."


## Operating Model

### Standard Workflow

1. Onboard client

 - Execute MSA, BAA, fee schedule, service-level exhibit, and data access authorization.
 - Collect provider roster, NPIs, tax IDs, locations, payer IDs, clearinghouse credentials, fee schedules, current A/R, and EHR/PM access.
 - Configure practice in PracticeForceOne.
 - Import patients, insurances, payers, providers, and starting claim balances.

2. Receive encounter / charge data

 - Daily charge file, EHR queue, encounter form, or superbill.
 - Intake team verifies completeness.
 - Missing documentation becomes a client task, not an informal email thread.

3. Build claim

 - Pull patient, insurance, provider, diagnosis, procedure, charge, and authorization data into claim header and lines.
 - Run pre-submission validation.

4. Submit clean claim

 - Batch claims by payer/clearinghouse.
 - Generate 837P or applicable transaction.
 - Track TA1, 999, and 277CA acknowledgments where available.

5. Work exceptions

 - Rejections return to claim review.
 - Denials create denial tasks.
 - Missing information routes to client queue.
 - Inactive coverage routes to eligibility queue.

6. Post payment

 - Import 835 ERA or enter EOB.
 - Post payment and adjustments.
 - Move remaining amount to secondary, patient responsibility, denial, or follow-up queue.

7. Report and improve

 - Monthly client review.
 - Root-cause denial analysis.
 - Rule updates by payer.
 - Client training for documentation and front-desk insurance capture.

### Roles

Launch team:

- Founder / General Manager: sales, client relationships, operations design, vendor contracts.
- Billing Operations Lead: day-to-day queue ownership, payer escalation, QA.
- Claims Specialist: charge entry, claim scrub, submission, rejections, A/R.
- Payment Posting Specialist: ERA/EOB posting, reconciliation, patient responsibility routing.
- Denial Specialist: denial classification, correction, appeals, root-cause tracking.
- Compliance / Security Owner: HIPAA policies, access reviews, incident response, vendor BAAs. Initially this may be a founder responsibility with outside legal/compliance support.

As volume grows:

- Certified coder or coding auditor.
- Credentialing specialist.
- Client success manager.
- Data analyst / reporting specialist.
- Interface engineer or implementation specialist.

### Productivity Benchmarks

These should be validated against actual client mix:

- Charge entry / claim build: 80-150 encounters per biller per day for structured feeds; 30-80 for manual superbill/PDF intake.
- Payment posting: 150-400 claims per day with ERA auto-posting; far lower for paper EOBs.
- A/R follow-up: 40-80 meaningful claim touches per specialist per day.
- Denial work: 20-50 denials per specialist per day, depending on complexity.

PracticeForceOne should be used to measure actual throughput by queue, employee, payer, and client.


## Data Model and Patient Insurance Operations

### Minimum Required Patient Billing Record

The practice should maintain the following data for each active patient when billing is in scope:

- Patient identity: legal name, DOB, sex/gender as required by payer, address, phone, MRN/account number.
- Guarantor and subscriber relationships.
- Insurance priority: primary, secondary, tertiary, self-pay.
- Payer and plan: payer name, payer ID, plan type, network indicators if available.
- Policy details: member ID, group number, relationship code, effective date, termination date, employer if relevant.
- Eligibility result: last checked date, active/inactive, copay, deductible, deductible met, coinsurance, out-of-pocket, plan notes.
- Coordination of benefits: other insurance indicators, Medicare secondary payer flags, accident/workers' comp indicators.
- Documentation: insurance card images when contractually permitted, EOBs, authorizations, referrals, ABNs, medical records needed for appeals.

### Data Ownership

Recommended contract position:

- The client owns its patient and claim data.
- The billing company is a business associate and processor/custodian.
- The billing company may maintain operational copies and derived workflow data necessary to provide services.
- Data must be returned or destroyed at termination according to the BAA and retention policy, except where retention is legally required.

### Data Quality Rules

Data quality should be treated as a revenue function:

- No claim submission without patient, provider, payer, DOS, diagnosis, procedure, charge, and insurance priority.
- No submission on inactive or terminated coverage unless client specifically approves a documented exception.
- Eligibility older than 30 days should be considered stale for routine outpatient billing.
- Subscriber relationship must match payer rules.
- Primary/secondary ordering must be explicit before COB claims.
- Patient insurance changes should preserve history, not overwrite the old policy record silently.


## Claim Intake Models

### Model A: EHR / Practice Management Queue

The billing company receives access to the client's system and works claims directly from pending-charge queues.

Pros:

- Less data duplication.
- Faster launch when the client system is decent.
- Provider documentation is nearby.

Cons:

- Multiple client logins.
- Inconsistent workflows across EHRs.
- Harder to centralize analytics unless exported into PracticeForceOne.

Best use:

- Early clients where speed matters and interfaces are not yet built.

### Model B: Structured Export into PracticeForceOne

The client exports daily charges, patients, insurance, providers, and payments into PracticeForceOne.

Pros:

- Standardized workflow.
- Strong reporting.
- Better automation and scrub.

Cons:

- Requires implementation effort.
- Export mapping must be monitored.

Best use:

- Recurring clients with enough volume to justify setup.

### Model C: Encounter Form / Superbill Intake

Provider or clinic staff sends a completed encounter form, coding sheet, or superbill.

Pros:

- Simple for small practices.
- Works without deep integration.
- Easy transition from paper billing.

Cons:

- Manual data entry.
- Higher error risk.
- More client follow-up for missing information.
- Slower close cycle.

Best use:

- Small practices, early-stage clients, or specialties where charge sheets are already embedded in workflow.

Recommended operating rule:

- Accept superbills at launch, but require a standardized template and price manual intake higher.
- Move clients toward electronic charge feeds within 90-180 days.

### Model D: Hybrid Client-Created Claims

The client creates draft claims in its PM/EHR, and the billing company performs scrub, submission, posting, denial management, and A/R.

Pros:

- Client keeps front-end workflow.
- Billing firm focuses on higher-value exception work.

Cons:

- Front-end errors are still client-driven.
- Requires clear responsibility boundaries.

Best use:

- Practices with competent front-desk and charge-entry staff but weak denial/A/R management.


## Technology Stack

### Core Platform

PracticeForceOne should be the internal system of record for:

- Organizations, practices, users, roles.
- Patients and patient insurance.
- Providers, payers, practice payers, clearinghouse config.
- Claims and claim lines.
- Eligibility checks.
- Authorizations.
- Scrub results.
- EDI batches and acknowledgments.
- Payments, remittances, denials, appeals.
- Worklists, notes, documents, audit logs, and reports.

### Required Integrations

Launch integrations:

- Clearinghouse for 837 submission, 999/277CA acknowledgment, 835 ERA retrieval, and 270/271 eligibility.
- Secure file exchange for client imports and exports.
- EHR/PM exports via CSV or vendor API for priority clients.
- Secure document storage.
- Email notification for operational alerts, without PHI in subject lines or unsafe message bodies.

Future integrations:

- FHIR APIs where supported.
- Direct payer APIs for eligibility/status where clearinghouse coverage is weak.
- E-prescribing or clinical documentation systems only if the business expands upstream.

### EDI Standards

The platform and operations should support the practical transaction set used in professional billing:

- 270/271 eligibility and benefit verification.
- 276/277 claim status inquiry and response.
- 837P professional claims.
- 837I institutional claims in later phase if offered.
- 835 claim payment / remittance advice.
- 999 functional acknowledgments.
- TA1 interchange acknowledgments where used.

CMS notes that professional electronic claims must comply with the ASC X12 837 Professional implementation guide, and the adopted HIPAA transaction standards include 837 for health claims, 270/271 for eligibility, and 835 for claim payment/remittance.


## Compliance, Legal, and Risk Management

### HIPAA Position

The business will be a HIPAA business associate for provider clients because it creates, receives, maintains, or transmits PHI while performing claims processing, billing, payment, and related administrative services.

Required controls:

- Signed BAA with every covered-entity client before PHI access.
- BAAs with subcontractors that touch PHI, including cloud hosting, clearinghouse, document storage, support vendors, and analytics vendors.
- Role-based access control by organization/practice.
- Minimum necessary access.
- MFA for staff.
- Encryption in transit and at rest.
- Audit logs for PHI access and all claim mutations.
- Formal incident response plan and breach notification process.
- Workforce HIPAA training at hire and annually.
- Sanction policy for improper access.
- Device, remote-work, password, and termination-access procedures.

### Coding and Fraud Risk

The billing company should not independently "upcode" or change clinical meaning. The provider is responsible for clinical documentation and code selection. The billing company may:

- Translate provider-documented services into claim format.
- Flag missing documentation.
- Suggest coding review.
- Correct clerical errors.
- Request provider confirmation before changing codes, modifiers, diagnosis order, or units when clinical judgment is involved.

Contract language should state:

- Provider is responsible for medical necessity and documentation.
- Billing company is responsible for accurate processing based on information supplied.
- Code changes requiring clinical judgment need provider approval.
- Audit findings and payer recoupments caused by client documentation errors are client responsibility.

### Financial Controls

Recommended controls:

- Client funds should flow to provider-controlled bank accounts, not the billing company's account.
- Billing company invoices fees separately.
- Staff should not be able to change provider bank information without dual approval.
- Payment posting should reconcile to ERA/EFT/check totals.
- Write-offs require client-approved policy and audit trail.
- Refunds and credit balances need explicit client workflow.

### Insurance

Recommended business coverage:

- Professional liability / errors and omissions.
- Cyber liability.
- General liability.
- Employment practices liability as staff grows.
- Crime/fidelity bond if staff handles payment workflows or sensitive financial instructions.


## Revenue Model

### Pricing Options

1. Percentage of collections

 Typical market approach for full-service billing. Aligns revenue with collections, but can create disputes over scope, collections attribution, and legacy A/R.

 Suggested range: 4%-8% of net collections depending on specialty, volume, complexity, and included services.

2. Per-claim or per-encounter fee

 Cleaner for claims-processing-only work. Works well when the business does not control all downstream collections.

 Suggested range:

 - Structured electronic intake: $3-$7 per claim.
 - Manual superbill/PDF intake: $6-$15 per claim.
 - Denial appeal: fixed fee or hourly add-on.

3. Monthly retainer plus per-claim

 Best for startup stability. Covers account management and reporting while scaling with volume.

 Example:

 - Starter: $750/month plus $5.00/claim.
 - Growth: $1,500/month plus $3.75/claim.
 - Full RCM: 4%-6% collections with minimum monthly fee.

4. A/R cleanup project

 One-time or contingency-based project for old receivables.

 Suggested:

 - Setup fee plus hourly.
 - Or 10%-20% of recovered aged receivables, depending on age and quality.

### Recommended Launch Pricing

Use a hybrid model:

- Full-service billing: 5%-7% of net collections, with a minimum monthly fee.
- Claims-processing-only: monthly platform/operations fee plus per-claim fee.
- Manual encounter form intake surcharge.
- Separate implementation fee for data import, payer setup, and workflow configuration.
- Separate fee for credentialing, prior auth, coding audit, and legacy A/R cleanup.

Minimum monthly fees matter. Very small clients can consume disproportionate support time.

### Unit Economics Example

Example client:

- 3 providers.
- 1,200 claims/month.
- $180 average charge.
- $115 average allowed/collected per claim.
- Monthly collections: $138,000.
- Billing fee at 6%: $8,280/month.

Estimated labor:

- 0.35 FTE claims specialist.
- 0.15 FTE payment posting.
- 0.20 FTE denial/A/R.
- 0.10 FTE client management.

If loaded labor averages $5,500/FTE/month, direct labor cost is roughly $4,400/month. With software, clearinghouse, overhead, and management allocation, the account can be profitable if claim intake is structured and denial volume is controlled. Manual paper/PDF workflows can erase margin quickly, which is why implementation quality and data automation are central to the business model.


## Sales and Marketing Plan

### Positioning

Primary message:

"A billing operations partner that turns encounters into clean claims, tracks every payer response, and gives practices clear monthly visibility into collections, denials, and A/R."

Avoid generic claims like "we maximize revenue." Use measurable operational promises:

- Charges entered within one business day of receipt.
- Claim rejections worked within one business day.
- Denials triaged within two business days of ERA/EOB receipt.
- Monthly denial root-cause report.
- A/R over 60 days worked weekly.

### Lead Sources

- Local medical practices.
- Specialty associations.
- Practice startup consultants.
- Healthcare CPAs and bookkeepers.
- EHR implementation consultants.
- Credentialing firms.
- Former in-house billing managers.
- LinkedIn outreach to practice administrators.
- Webinars on denial prevention and A/R cleanup.

### Sales Process

1. Discovery

 - Specialty, provider count, monthly claims, payer mix, current denial rate, days in A/R, current billing process, systems, pain points.

2. Data review

 - Request de-identified or BAA-covered sample reports: A/R aging, denial report, charges/payments, payer mix, clearinghouse rejection report.

3. Findings call

 - Identify root causes and quantify opportunity.

4. Proposal

 - Scope, fee model, SLAs, implementation timeline, client responsibilities.

5. Pilot or phased migration

 - Start with one provider, one payer group, or one specialty/location if risk is high.

6. Full transition

 - Freeze old workflow date, define go-live date, run daily close huddles for first 30 days.

### Proof Points to Build

- Clean claim rate.
- First-pass acceptance rate.
- Denial rate by payer.
- Days in A/R trend.
- A/R over 90 days reduction.
- Appeal recovery dollars.
- Average lag from DOS to claim submission.
- Average lag from ERA denial to first action.


## Implementation Plan

### Phase 0: Formation and Compliance Setup

Timeline: 2-4 weeks.

Tasks:

- Form legal entity.
- Obtain EIN, bank account, accounting system.
- Purchase insurance.
- Draft MSA, BAA, statement of work, fee schedule, data return/destruction policy.
- Build HIPAA policy set and workforce training.
- Select clearinghouse.
- Configure secure email, password manager, MFA, endpoint controls.
- Configure PracticeForceOne production environment.

### Phase 1: First Client Pilot

Timeline: 4-8 weeks.

Target:

- One cooperative practice.
- 1-3 providers.
- Professional claims.
- Structured or semi-structured intake.

Tasks:

- Import provider, payer, patient, and insurance master data.
- Configure payer IDs, clearinghouse routing, eligibility.
- Map encounter intake.
- Run parallel billing for a short period if needed.
- Submit first claims.
- Post first remittances.
- Produce first weekly report.

Success criteria:

- Claims submitted successfully.
- Acknowledgments tracked.
- Payments posted.
- Denials routed to worklist.
- Client can see status and monthly metrics.

### Phase 2: Repeatable Operations

Timeline: months 2-6.

Tasks:

- Standardize onboarding checklist.
- Standardize encounter form/superbill template.
- Build specialty-specific scrub rules.
- Create daily work queues and QA sampling.
- Create monthly close package.
- Add second and third client.
- Document payer-specific quirks.

Success criteria:

- 3-5 clients live.
- No client dependent on undocumented workflow.
- PracticeForceOne dashboards match financial reports.
- Staff can cover for each other using worklists and notes.

### Phase 3: Scale

Timeline: months 6-18.

Tasks:

- Hire dedicated denial and payment posting roles.
- Add certified coding review.
- Add interface automation for high-volume clients.
- Add client portal reporting.
- Build referral partner channel.
- Expand into prior auth, credentialing, underpayment review, and A/R cleanup.

Success criteria:

- 10+ clients.
- Positive gross margin by account.
- Documented SOPs by queue.
- Measurable improvement in denial rate and A/R for mature clients.


## Standard Operating Procedures

### Daily Checklist

- Import new charges / encounters.
- Work missing information queue.
- Run eligibility for new or stale coverage.
- Build and scrub claims.
- Submit ready claims.
- Check clearinghouse acknowledgments.
- Work front-end rejections.
- Import and post ERAs.
- Triage new denials.
- Work priority A/R.
- Log client questions and blockers.

### Weekly Checklist

- Review A/R aging.
- Review denial trends.
- Review unposted payments.
- Review claims pending more than 7 days.
- Review client missing-info backlog.
- Sample QA for charge entry and payment posting.
- Update payer rule notes.

### Monthly Checklist

- Close month by client.
- Reconcile charges, payments, adjustments, refunds, and balances.
- Deliver reporting package.
- Review KPI trends with client.
- Identify top three root-cause fixes.
- Update client action plan.


## KPIs

Operational KPIs:

- Days from DOS to charge receipt.
- Days from charge receipt to claim submission.
- Clean claim rate.
- First-pass acceptance rate.
- Clearinghouse rejection rate.
- Payer denial rate.
- Denial appeal rate.
- Appeal win rate.
- Days in A/R.
- Percent A/R over 90 days.
- Payment posting lag.
- Denial touch lag.
- Claims per specialist per day.
- Client missing-info turnaround.

Financial KPIs:

- Monthly recurring revenue.
- Revenue by client.
- Gross margin by client.
- Labor cost per claim.
- Revenue per claim.
- Revenue per FTE.
- Client acquisition cost.
- Client churn.
- Implementation cost per client.

Quality KPIs:

- QA error rate.
- Rework rate.
- Compliance incidents.
- Unauthorized access incidents.
- Client escalations.
- Payer recoupment caused by billing error.


## Financial Plan

### Startup Costs

Estimated initial range:

- Legal formation, contracts, compliance review: $5,000-$20,000.
- Insurance: $3,000-$12,000/year.
- Clearinghouse setup and deposits: $500-$5,000.
- Software, hosting, security tooling: $1,000-$5,000/month depending on platform state.
- Hardware and secure workstations: $1,500-$3,000 per employee.
- Marketing website, collateral, CRM: $2,000-$10,000.
- Initial training and certification: $1,000-$5,000.
- Working capital: 3-6 months of payroll and overhead.

### Monthly Operating Costs at Launch

Example lean launch:

- Founder draw: variable.
- 1 billing operations lead: $5,000-$7,500 loaded/month.
- 1 claims/payment specialist: $4,000-$6,000 loaded/month.
- Software/security/hosting: $1,500-$5,000/month.
- Clearinghouse and transaction fees: variable by volume.
- Insurance accrual: $300-$1,000/month.
- Marketing and sales: $1,000-$5,000/month.
- Accounting/legal/compliance: $500-$2,500/month.

### Revenue Ramp Example

Conservative 12-month target:

| Month | Clients | Monthly Claims | Revenue Assumption | Monthly Revenue |
|---|---:|---:|---|---:|
| 1-2 | 0-1 | 0-500 | pilot / setup | $0-$3,000 |
| --- | --- | --- | --- | --- |
| 3 | 1 | 1,000 | full service | $5,000-$8,000 |
| 6 | 3 | 3,500 | mixed clients | $18,000-$30,000 |
| 9 | 5 | 7,500 | mixed clients | $40,000-$65,000 |
| 12 | 8 | 12,000 | mixed clients | $70,000-$110,000 |

Break-even depends on staffing discipline. With two full-time operators and founder sales involvement, the business should aim for $25,000-$40,000 monthly recurring revenue before adding additional overhead. Add staff when queue SLA and quality metrics show sustained need, not just because sales pipeline looks promising.


## Client Contract Structure

Recommended documents:

- Master Services Agreement.
- Business Associate Agreement.
- Statement of Work.
- Fee Schedule.
- Service Level Agreement.
- Data Processing / Access Exhibit.
- Client Responsibility Checklist.
- Termination and Transition Plan.

Important contract points:

- Client must provide complete and accurate demographic, insurance, clinical, and charge data.
- Provider retains responsibility for clinical documentation, medical necessity, and code selection where clinical judgment is required.
- Billing company may process, scrub, submit, post, and follow up claims based on supplied information.
- Billing company may request clarification and hold claims when documentation is incomplete.
- Client approves write-off policies, appeal thresholds, refund rules, and patient billing policy.
- Fees are due regardless of payer payment delay unless pricing is explicitly collections-based.
- Client authorizes access to EHR/PM, clearinghouse, payer portals, and bank/EFT reports as needed.
- Termination includes data return, transition assistance, final invoice, and PHI destruction/retention terms.


## Risk Register

| Risk | Impact | Mitigation |
| --- | --- | --- |
| Poor client front-desk insurance capture | High denials, rework | Eligibility queue, standardized intake, client training, data-quality KPIs |
| Manual superbill errors | Claim rejections, underbilling | Standard template, QA sampling, higher pricing, migrate to electronic feed |
| Coding ambiguity | Compliance exposure | Provider sign-off, certified coder review, audit trail |
| HIPAA incident | Legal, reputational, financial damage | MFA, least privilege, training, audit logs, incident response, BAAs |
| Clearinghouse outage | Submission delay | Status monitoring, alternate payer portals for critical claims |
| Staff turnover | Knowledge loss | SOPs, PracticeForceOne notes, payer rule library, cross-training |
| Client underperformance blamed on billing | Churn | Baseline reports, client responsibility checklist, monthly root-cause review |
| Old A/R absorbs team capacity | Margin erosion | Separate project scope and fee; do not bundle unlimited cleanup into base service |
| Percentage pricing disputed | Revenue leakage | Define net collections, excluded payments, legacy A/R, refunds, reversals |
| Payer recoupment or audit | Financial risk | Documentation preservation, provider attestation, clear responsibility clauses |


## PracticeForceOne Product Fit

PracticeForceOne should support the business in four ways:

1. Multi-client operating control

 - Separate organizations/practices.
 - Role-based access.
 - Worklists by queue and client.
 - Audit and business events.

2. Data quality and denial prevention

 - Patient insurance priority.
 - Eligibility checks.
 - Pre-submission scrub.
 - Payer rules.
 - Authorization and medical necessity warnings.

3. End-to-end claim lifecycle

 - Claim creation.
 - EDI batch generation.
 - Acknowledgment tracking.
 - ERA posting.
 - Denial creation.
 - Appeals and A/R.

4. Client transparency

 - Dashboards.
 - Monthly reports.
 - A/R aging.
 - Denial root causes.
 - Work performed evidence.

Product gaps to prioritize for a real practice:

- Standardized onboarding wizard.
- Client-facing missing-information queue.
- Configurable superbill / charge intake forms.
- Import mapping for common EHR exports.
- Clearinghouse production connectors.
- BAA/subcontractor evidence package.
- User access review report.
- Data return/export workflow for terminated clients.
- Account-level profitability report.


## Recommended Launch Niche

The strongest initial niche is professional billing for small specialty practices with repeatable codes and measurable denial patterns.

Best first specialties:

- Behavioral health: high volume, simpler procedures, eligibility and authorization matter.
- Physical therapy: recurring visits, authorization/visit limits, high eligibility value.
- Dermatology: procedure/modifier rules, moderate complexity.
- Primary care: broad need, but payer mix and coding breadth can be messy.
- Orthopedics outpatient: higher dollar claims and auth needs, but coding complexity requires stronger expertise.

Avoid as first niche:

- Hospital inpatient.
- Ambulatory surgery center institutional billing.
- Complex DME.
- Lab billing at scale.
- High-volume emergency medicine.
- Multi-state Medicaid-heavy billing without local expertise.


## 90-Day Launch Plan

### Days 1-15

- Finalize business entity, insurance, MSA, BAA, SOW.
- Select clearinghouse path.
- Configure secure tools and PracticeForceOne environment.
- Build standard operating checklists.
- Define first niche and ideal customer profile.
- Create sales one-pager and discovery questionnaire.

### Days 16-30

- Recruit pilot client.
- Complete data security and workflow walkthrough.
- Gather provider/payer/patient/insurance sample data.
- Configure practice, providers, payer IDs, users, roles.
- Test claim creation and eligibility flow with non-production data.

### Days 31-60

- Go live with pilot client.
- Process first daily charges.
- Submit first claims.
- Track acknowledgments.
- Post first ERA/EOB.
- Work first rejection/denial.
- Hold daily internal review.

### Days 61-90

- Produce first full monthly report.
- Quantify baseline KPIs.
- Fix workflow gaps.
- Convert pilot to long-term contract or case study.
- Start onboarding second client using improved checklist.
- Build payer rule library from real exceptions.


## Practical Answer: What a Claim-Building Workflow Looks Like

A normal professional-claim workflow from an encounter form looks like this:

1. Patient checks in.
2. Front desk verifies insurance card and updates demographics.
3. Eligibility is checked through 270/271 or payer portal.
4. Provider documents visit.
5. Provider or coder selects diagnoses, procedures, modifiers, units, and place of service on an electronic charge screen, superbill, or encounter form.
6. Billing staff reviews the charge for completeness.
7. Billing staff links the charge to the correct patient insurance and provider.
8. Claim scrub checks required fields, coverage, coding edits, authorization, and payer rules.
9. Clean claim is submitted as 837P through a clearinghouse.
10. Clearinghouse/payer acknowledgments are tracked.
11. Payment comes back as 835 ERA or paper EOB.
12. Payment is posted; any denial or patient balance is routed to the correct queue.

So, yes: a coding sheet / encounter form / superbill is a common starting point, but claims processing firms normally enrich it with patient insurance, eligibility, payer, provider, authorization, and claim-history data before submission.


## Source Notes

- HHS HIPAA Business Associates guidance: https://www.hhs.gov/hipaa/for-professionals/privacy/guidance/business-associates/index.html
- HHS Covered Entities and Business Associates: https://www.hhs.gov/hipaa/for-professionals/covered-entities/index.html
- CMS Professional Paper Claim Form / electronic professional claim submission: https://www.cms.gov/medicare/coding-billing/electronic-billing/professional-paper-claim-form
- CMS Electronic Billing and EDI Transactions: https://www.cms.gov/medicare/coding-billing/electronic-billing
- CMS Adopted Standards and Operating Rules for HIPAA transactions: https://www.cms.gov/Regulations-and-Guidance/Administrative-Simplification/HIPAA-ACA/AdoptedStandardsandOperatingRules
- CMS Administrative Simplification overview: https://www.cms.gov/medicare/regulations-guidance/administrative-simplification

---

## Review Epilog -- 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: CURRENT.

- Classified as a marketing/narrative business plan: the content (RCM market, HIPAA/BAA posture, EDI/X12 transaction set, service catalog, pricing, 90-day launch plan, KPIs) is evergreen and industry-grounded, with no build/ship/gate/MR state to drift.
- Verified there are no stale platform, deploy-path, build-number, MR-status, or tooling claims to correct: the doc references PracticeForceOne only as the operating system of record and never asserts a hosting platform (no Cloud Run/GKE/legacy ci-deploy/pfo-wiki-sync claims), cites no live build number, and contains no [[wikilinks]]. External CMS/HHS HIPAA standards references remain accurate.
- Refreshed the "Review date" / "Last updated" header fields from 2026-06-05 to 2026-06-23 after re-verification; no body prose was changed.
