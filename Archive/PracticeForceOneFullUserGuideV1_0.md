# PracticeForceOne Full User Guide V1.0

Review date: 2026-06-05
Last updated: 2026-06-05

## 1. Application Overview

PracticeForceOne is an ambulatory clinic operating platform for managing patient access, portal intake, portal check-in, patient charts, scheduling, Kanban workflow, encounters, insurance, eligibility, authorizations, coding, charge review, professional and institutional claims, EDI submissions, remittance, payment posting, secondary billing, denials, appeals, A/R, patient balances, reporting, testing, and AI-supported operations.

The standard lifecycle is:

1. Set up organization, practice, users, providers, payers, reference data, and clearinghouse or mock payer configuration.
2. Register or find the patient.
3. Review portal registration and create or link the chart.
4. Capture Medicare, primary, secondary, card images, medications, allergies, and submitted forms.
5. Schedule or modify the appointment.
6. Work Kanban through Patient Scheduled, Review Registration, Patient Arrived, Insurance Exception, rooming, provider, documentation, coding, claim, denial/A/R, and patient balance states.
7. Document and sign the encounter.
8. Capture charges and diagnosis codes.
9. Scrub and review the claim.
10. Submit the claim through EDI or mock clearinghouse.
11. Track acknowledgments, payer response, and clearinghouse status.
12. Post remittance or manual payments.
13. Create secondary billing activity when COB requires it.
14. Follow up A/R and patient balances.
15. Work denials and appeals.
16. Report, audit, stage, test, and train the workflow.

## 2. Access And Navigation

### Login

Open the application URL and sign in with your email and password. After login, the app stores an authenticated session and opens the main application shell.

If login succeeds, you should see the sidebar and the Dashboard. If login fails, confirm the email, password, account verification status, and network connectivity. A failed login should not create a session token.

### Registration And Verification

Use registration when onboarding a new organization or user flow. The registration page collects name, email, password, and organization information. The verification page confirms the verification code. Use resend verification when the code has expired or was not received.

Expected negative behavior:

- Invalid email format is rejected.
- Weak or missing password is rejected.
- Wrong verification code is rejected.
- Unverified accounts cannot complete normal login.

### Password Recovery

Use Forgot Password to request a reset. Use Reset Password to enter the reset token/code and new password.

Expected negative behavior:

- Invalid or expired reset token is rejected.
- Missing password fields are rejected.
- New password validation must pass before the reset is accepted.

### Sidebar Navigation

The sidebar is the primary navigation surface. It is grouped as:

- Dashboard.
- Master Data: Practices, Patients, Documents, Providers, Payers.
- Claims & Billing: Claims, Claim Review, Authorizations, EDI Submissions, EDI Queue, Remittance, Payments, Secondary Billing, A/R Follow-up.
- Denials & Appeals: Denials, Worklist, Appeals, Eligibility, Eligibility Queue.
- Reference: Rules Lookup, Reference Codes, Reports.
- Admin: Organizations, Users, Clearinghouse.
- Tools: Staging Data, Runtime Log, Audit Log, AI Features, Settings.

Admin-only items require an administrator role. If an expected menu item is missing, verify your role and practice context.

### Practice Context

Most workflows are scoped to a practice. Select the correct practice before working with patients, claims, tests, staging data, or reports. Missing data in tables is often caused by the wrong practice context.

## 3. Dashboard

The Dashboard summarizes operational activity. Use it to understand current claim volume, worklist pressure, automation activity, and revenue-cycle status.

Typical dashboard use:

1. Confirm the selected practice.
2. Review KPI widgets.
3. Review workflow summary.
4. Review automation activity.
5. Open downstream pages for exceptions, claims, payments, denials, or worklists.

If widgets show blank or loading states, refresh the page, confirm practice context, and verify that the account is authenticated.

## 4. Organizations

Organizations are the highest-level administrative unit. They group practices and users.

Common tasks:

1. Open Organizations.
2. Review organization list.
3. Create or edit organization demographics.
4. Confirm organization status.
5. Verify associated practices and users.

Expected negative behavior:

- Non-admin users should not access organization administration.
- Invalid or missing required fields should be rejected.
- Cross-organization data should not be visible.

## 5. Practices

Practices represent billable operating units. Most operational data is tied to a practice.

Common tasks:

1. Open Practices.
2. Create a practice with name, NPI, tax ID, address, phone, fax, and email.
3. Edit practice demographics.
4. Activate or deactivate a practice.
5. Confirm practice appears in the practice dropdown.

Downstream impact:

- Patients, providers, payers, claims, eligibility, EDI, remittance, and reports depend on the selected practice.
- Practice-level AI and clearinghouse settings can affect automation behavior.

## 6. Users

Users control access to the app.

Common tasks:

1. Open Users.
2. Search or review the user list.
3. Open user detail.
4. Edit user name, email, role, or active state where allowed.
5. Confirm updated information persists after reload.

Role expectations:

- Admin users can manage organization and system settings.
- Operational users can work assigned billing workflows.
- Viewer or restricted roles should be prevented from protected mutations.

## 7. Providers

Providers are required for claim creation and claim submission.

Common tasks:

1. Open Providers.
2. Create a provider.
3. Enter provider name, NPI, specialty, taxonomy, phone, email, and address as available.
4. Save the provider.
5. Verify the provider appears in the provider table and claim provider dropdowns.
6. Edit provider details when demographics change.

Expected negative behavior:

- Missing practice context is rejected.
- Invalid required fields are rejected.
- Deleted or inactive providers should not be selected for new claims.

Troubleshooting:

- If provider name is blank in a table, verify first name, last name, organization name, display name, and NPI fields.
- If a provider is missing from claim setup, confirm the provider belongs to the selected practice.

## 8. Payers

Payers are used for insurance, eligibility, claims, EDI routing, remittance, and COB.

Common tasks:

1. Open Payers.
2. Search the master payer catalog.
3. Configure practice payer settings.
4. Confirm payer name, payer ID, claims address, eligibility routing, and clearinghouse settings.
5. Use the payer in patient insurance and claims.

Downstream impact:

- Patient insurance requires a payer.
- Eligibility uses payer configuration.
- Claims use payer ID and routing.
- ERA matching depends on payer and claim data.
- Secondary billing depends on primary and secondary payer sequencing.

## 9. Patients

Patients are the foundation of the workflow.

Common tasks:

1. Open Patients.
2. Search existing patients before creating a new record.
3. Click the create/new patient action.
4. Enter demographics: first name, last name, date of birth, sex/gender where required, contact information, and address.
5. Save the patient.
6. Confirm the patient appears in the patient table.
7. Open patient detail.
8. Edit patient information when needed.

Patient table expectations:

- Patient name should display.
- Date of birth and contact fields should display when present.
- Primary Insurance should display when primary coverage exists.

Expected negative behavior:

- Incomplete required demographic payloads should be rejected.
- Duplicate warning behavior should protect against accidental duplicate patient creation.
- Cross-practice patient data should not appear.

## 10. Patient Insurance And COB

Patient insurance records connect the patient to payer coverage.

Common tasks:

1. Open a patient or patient insurance workflow.
2. Add primary insurance.
3. Select payer.
4. Enter member ID, group number, plan, relationship, effective date, and termination date if applicable.
5. Save insurance.
6. Add secondary insurance when COB is required.
7. Verify primary and secondary sequence.

COB requirements:

- Primary insurance must exist before a normal primary claim is submitted.
- Secondary insurance must exist before the secondary billing workflow can create a valid secondary claim.
- Primary payment or partial payment activity is usually needed before a secondary queue item is meaningful.

Expected negative behavior:

- Missing payer is rejected.
- Missing patient is rejected.
- Invalid dates or incomplete required fields should be rejected.

## 11. Documents

Documents store workflow evidence and support files.

Common tasks:

1. Open Documents.
2. Upload a file.
3. Enter or confirm document metadata.
4. Verify the document appears in the list.
5. Download the document to confirm storage.
6. Delete the document when cleanup is appropriate.

Operational use:

- Attach eligibility evidence, authorizations, EOBs, appeal letters, medical records, or other supporting material.
- Use audit logs to confirm PHI-sensitive document access.

Expected negative behavior:

- Unauthenticated document access is rejected.
- Cross-practice document access is rejected.
- Missing file upload should be rejected.

## 12. Eligibility

Eligibility validates insurance coverage before claim submission.

Common tasks:

1. Open Eligibility.
2. Select the practice.
3. Select patient and payer/insurance.
4. Run eligibility.
5. Review generated 270 request evidence.
6. Review 271 response evidence.
7. Confirm eligibility status.

Expected statuses:

- Eligible or active coverage means the patient coverage can generally proceed.
- Inactive or rejected eligibility means the workflow should pause until coverage is corrected.
- AAA or payer rejection responses indicate request or payer issues.

Downstream impact:

- Claim review can use eligibility status to prevent avoidable denials.
- Eligibility Queue helps identify items needing recheck or correction.

## 13. Eligibility Queue

The Eligibility Queue organizes eligibility work items.

Common tasks:

1. Open Eligibility Queue.
2. Filter by status, payer, patient, or work category when available.
3. Review failed, pending, or expiring eligibility items.
4. Re-run eligibility where appropriate.
5. Correct patient insurance if the payer or member information is wrong.

Troubleshooting:

- Empty queue may be valid if no eligibility work exists.
- If expected items are missing, confirm practice context and whether eligibility has been run.

## 14. Authorizations

Authorizations document payer approval requirements.

Common tasks:

1. Open Authorizations.
2. Create authorization request.
3. Select patient, payer, procedure, diagnosis, provider, and requested date range.
4. Generate 278 request where available.
5. Ingest or record response.
6. Track approved, pending, denied, expired, or missing authorization status.

Claim impact:

- Claims requiring authorization may fail scrub or enter review if authorization is missing.
- Approved authorizations should be linked to the claim or patient workflow.

Expected negative behavior:

- Missing patient, payer, procedure, or practice is rejected.
- Invalid authorization update is rejected.
- Unauthorized users should not mutate authorization records.

## 15. Claims

Claims represent billable encounters.

Common tasks:

1. Open Claims.
2. Create claim.
3. Select practice, patient, payer, insurance, rendering provider, claim type, dates of service, diagnosis codes, and billing information.
4. Save the claim.
5. Add claim lines.
6. Scrub the claim.
7. Submit the claim when ready.

Claim types:

- Professional claims generally generate 837P.
- Institutional claims generally generate 837I.

Common claim statuses:

- Draft: claim is being built.
- Ready: claim can proceed to review or submission.
- In Review: claim is under manual review.
- Hold: claim needs correction or waiting.
- Scrub Error: claim failed validation.
- Submitted: claim was submitted to EDI or clearinghouse.
- Acknowledged/Accepted/Rejected: clearinghouse or payer response states.
- Paid/Partial/Denied: adjudication outcomes.
- Appealed: denial is under appeal.
- Void/Deleted: claim is no longer active.

## 16. Charge Entry And Claim Lines

Claim lines represent billable services.

Common tasks:

1. Open or create a claim.
2. Add service line.
3. Enter date of service, CPT/HCPCS, modifiers, diagnosis pointers, units, charge amount, and rendering details as required.
4. Save line.
5. Confirm claim total rollup updates.

Expected negative behavior:

- Missing claim ID is rejected.
- Invalid CPT/HCPCS or missing charge data is rejected.
- Invalid units or amounts are rejected.

## 17. Diagnosis Management

Diagnosis codes support medical necessity and claim adjudication.

Common tasks:

1. Open claim detail.
2. Add diagnosis codes.
3. Confirm the primary diagnosis is present.
4. Add secondary diagnoses if needed.
5. Remove incorrect diagnosis codes.
6. Re-scrub the claim.

Expected negative behavior:

- Empty diagnosis list should prevent normal submission.
- Invalid diagnosis payload should be rejected.

## 18. Claim Scrubbing

Scrubbing checks whether a claim is ready to submit.

Common pass requirements:

- Patient exists.
- Payer exists.
- Rendering provider exists.
- Diagnosis exists.
- Claim line exists.
- Authorization exists when required.
- Insurance information supports the payer.

Common tasks:

1. Open claim.
2. Run scrub.
3. Review pass or failure details.
4. Correct missing data.
5. Re-run scrub.
6. Move the claim to ready or submit when it passes.

Expected negative behavior:

- Claims missing required data should not submit as clean claims.
- Scrub errors should identify the correction path.

## 19. Claim Review

Claim Review is used to work claims before submission.

Common tasks:

1. Open Claim Review.
2. Filter worklist by status or category.
3. Open claim detail.
4. Move claims into review, ready, hold, or other allowed statuses.
5. Use bulk actions for selected claims.
6. Resolve claim exceptions.

Expected negative behavior:

- Invalid bulk actions are rejected.
- Invalid state transitions should be blocked.
- Claims outside practice scope should not appear.

## 20. EDI Queue

The EDI Queue manages claims ready for electronic submission.

Common tasks:

1. Open EDI Queue.
2. Review claims ready or submitted for EDI.
3. Submit claim to EDI.
4. Confirm EDI status changes.
5. Run status inquiry when needed.
6. Review 276/277 status evidence.

Expected output:

- Submitted claims should have EDI status.
- EDI submission should generate transaction evidence.
- Status inquiry should generate EDI 276 content and return tracking evidence.

## 21. EDI Submissions

EDI Submissions displays submission batches.

Columns and meaning:

- Batch: EDI batch ID or legacy display batch for older records.
- Type: transaction type such as 837P or 837I.
- Claims: number of claims in the batch.
- Clearinghouse: target or simulated clearinghouse, such as Mock.
- Control #: EDI control number or legacy display control for older rows.
- Submitted: submission timestamp.
- Status: EDI lifecycle status.

Common tasks:

1. Open EDI Submissions.
2. Select practice.
3. Review stats and submission list.
4. Open New Batch when staging claims manually.
5. Select transaction type and clearinghouse.
6. Generate EDI where available.
7. Submit batch to clearinghouse.
8. View submission detail and claims in batch.

Troubleshooting:

- If Batch or Control # is blank, refresh after deployment and confirm the API returns `ediBatchId` and `ediControlNumber`.
- Legacy rows may show stable `legacy-` and `LEG` values because older submitted claims did not store real EDI metadata.

## 22. Clearinghouse Administration

Clearinghouse administration is for admin users who manage connections, routing, and transmissions.

Common tasks:

1. Open Clearinghouse.
2. Review stats.
3. Review connections.
4. Review routing.
5. Review transmissions.
6. Investigate failed or rejected transmissions.

Operational use:

- Confirm whether submissions reached the clearinghouse.
- Review connection health.
- Support EDI troubleshooting.

## 23. EDI Acknowledgments

EDI acknowledgments show whether electronic transactions were accepted at the technical or payer-processing level.

Key acknowledgment types:

- TA1: interchange-level acknowledgment.
- 999: implementation acknowledgment.
- 277: claim status response.
- 835: ERA/remittance transaction.

Common outcomes:

- Accepted: transaction can continue.
- Rejected: transaction requires correction and resubmission.
- Acknowledged: received by the next system.

## 24. Remittance / ERA Posting

Remittance handles ERA/835 posting.

Common tasks:

1. Open Remittance.
2. Import ERA or process mock/generated ERA.
3. Review remittance batch.
4. Confirm claim matching.
5. Review payment, adjustment, denial, and patient responsibility.
6. Confirm claim balance updates.
7. Confirm secondary billing activity if COB applies.

Expected outcomes:

- Paid claim creates payment activity.
- Partial claim leaves remaining balance.
- Denied claim creates denial activity or status.
- Patient responsibility can feed statements.
- Secondary insurance can feed secondary billing queue.

Troubleshooting:

- Empty Remittance after UAT means the selected tests may not have generated ERA activity or the wrong practice is selected.
- Unmatched ERA requires claim/control/patient/payer matching review.

## 25. Payments

Payments records manual and ERA-created payments.

Common tasks:

1. Open Payments.
2. Review payment list.
3. Post manual payment if appropriate.
4. Select claim.
5. Enter payment amount, payment method, reference/check number, payer, and posting details.
6. Save payment.
7. Confirm claim balance rollup.

Expected negative behavior:

- Missing claim or invalid amount is rejected.
- Cross-practice payment access is rejected.

## 26. Reconciliation

Reconciliation compares expected payment activity against posted payment and remittance activity.

Common tasks:

1. Review reconciliation stats.
2. Identify unmatched payments.
3. Match payments to claims or remittance.
4. Investigate missing or duplicate payment activity.

## 27. Secondary Billing

Secondary Billing manages COB follow-up after primary adjudication.

Prerequisites:

- Patient has secondary insurance.
- Primary claim exists.
- Primary payment, partial payment, or patient responsibility exists.
- Remaining balance is appropriate for secondary claim creation.

Common tasks:

1. Open Secondary Billing.
2. Review queue.
3. Select queue item.
4. Generate or submit secondary claim.
5. Track secondary claim status.

Troubleshooting:

- Empty queue can be correct if no primary adjudication has created secondary responsibility.
- If UAT should create activity but does not, verify patient has secondary insurance and ERA processing created a partial/COB result.

## 28. A/R Follow-up

A/R Follow-up helps manage unpaid and aging claims.

Common tasks:

1. Open A/R Follow-up.
2. Review aging buckets.
3. Filter by payer, status, or age.
4. Open claim.
5. Run status inquiry or record follow-up notes where available.
6. Move claim to the next action.

Use A/R Follow-up for:

- No response after submission.
- Partial payment follow-up.
- Payer delay.
- Timely filing risk.
- Escalation to denial or appeal.

## 29. Patient Statements

Statements manage patient responsibility.

Common tasks:

1. Open Statements.
2. Select patient.
3. Review patient balance.
4. Generate statement preview.
5. Confirm total due includes patient responsibility.

Statement activity depends on:

- ERA patient responsibility.
- Manual payment posting.
- Claim balance.
- Patient demographics and address.

## 30. Denials

Denials track payer refusal or underpayment reasons.

Common tasks:

1. Open Denials.
2. Create denial from a denied claim or denial workflow.
3. Enter denial code, reason, denied amount, status, priority, and notes.
4. Save denial.
5. Work the denial or create an appeal.

Important data:

- CARC code.
- RARC code.
- Denied amount.
- Claim linkage.
- Payer.
- Due dates and priority.

## 31. Denial Worklist

The Worklist page organizes denial and exception work.

Common tasks:

1. Open Worklist.
2. Filter by priority, status, payer, or category.
3. Open work item.
4. Resolve, escalate, or appeal.

Use the worklist to prevent high-value or timely filing-sensitive denials from being missed.

## 32. Appeals

Appeals manage payer challenge and recovery workflows.

Common tasks:

1. Open Appeals.
2. Create appeal from a denial.
3. Review or create appeal draft.
4. Add appeal reason, supporting notes, and related documents.
5. Submit appeal.
6. Track pending appeal.
7. Record outcome: won, lost, or partial.
8. Record recovered amount and response notes.

Expected negative behavior:

- Appeal creation without required denial context should be rejected.
- Invalid appeal outcome transitions should be rejected.

## 33. Rules Lookup

Rules Lookup helps users understand edits and payer requirements.

Common rules:

- MUE rules.
- Modifier rules.
- Payer rules.
- Timely filing rules.
- Authorization-required rules.

Use rules before claim submission or denial appeal to understand why a claim may fail.

## 34. Reference Codes

Reference Codes provides lookup for codes used in claims and remittance.

Common lookups:

- CARC codes.
- RARC codes.
- Procedure/reference codes where available.

Use code lookup to interpret denial and remittance messages.

## 35. Reports

Reports provide operational and financial visibility.

Common tasks:

1. Open Reports.
2. Select report type.
3. Run report.
4. Review results.
5. Export where available.

Typical reports:

- A/R aging.
- Claims by status.
- Provider reports.
- Revenue or payment summaries.
- Scheduled reports if enabled.

Troubleshooting:

- Empty report usually means no data exists for the selected practice, date range, or filter.

## 36. AI Features

AI Features centralizes AI-supported functions.

Possible AI-supported areas:

- Claim risk.
- Coding suggestions.
- Denial reasoning.
- Appeal drafting.
- Payer rule suggestions.
- Copilot assistant actions.

Expected behavior:

- Disabled AI features should return safe disabled behavior.
- AI write actions should require confirmation and respect permission and practice scope.
- AI output should be reviewed by a human before operational use.

## 37. Practice AI Settings

Practice AI Settings controls AI feature flags at the practice level.

Common tasks:

1. Open Practice AI Settings from a practice or AI workflow.
2. Review enabled features.
3. Enable or disable features.
4. Save settings.
5. Confirm AI behavior reflects the settings.

## 38. Runtime Log

Runtime Log shows operational evidence from application activity.

Use it for:

- Troubleshooting workflow failures.
- Reviewing test activity.
- Confirming background or automation events.
- Supporting deployment and runtime investigations.

## 39. Audit Log

Audit Log shows user and system actions.

Use it for:

- PHI access review.
- Security review.
- Workflow evidence.
- Exporting audit data.
- Confirming destructive or sensitive actions.

Expected behavior:

- Protected audit data requires authentication.
- Export should return a successful file or response when authorized.

## 40. Settings

Settings manages personal account and notification preferences.

Common tasks:

1. Open Settings.
2. Review profile information.
3. Update notification preferences.
4. Save changes.
5. Use account deletion only when intended and authorized.

Security behavior:

- Destructive account actions require verification.
- Wrong verification password should be rejected.

## 41. Theme Settings

Theme Settings controls the application visual theme.

Common tasks:

1. Open Theme Settings.
2. Load current theme.
3. Select default, dark, or high-contrast theme.
4. Save.
5. Confirm theme applies.

Expected negative behavior:

- Unauthenticated theme access is rejected.

## 42. Diagnostic And Support Pages

Diagnostic and support pages help inspect application behavior.

Pages include:

- Diagnostic.
- Patient insurance check.
- Insurance match verification.
- Legacy testing route where still available.

Use these pages when investigating data linkage, insurance matching, or support issues.

## 43. Staging Data Management

Staging Data Management is the controlled area for creating, validating, testing, promoting, and clearing test data.

Primary areas:

- Practices.
- Patients.
- Providers.
- Payers.
- Insurances.
- Claims.
- Claim Lines.
- Mock Payers.
- Rules.
- User Acceptance Tests.
- Mock Clearinghouse Submit Claims.
- Submission History.
- Reference Codes.
- Promote Data.
- Clear Data.
- Promotion Log.
- Runtime Log.
- Audit Trail.
- Risk Analysis.

Use staging when building demonstrations, UAT evidence, or repeatable test scenarios.

## 44. Seeding Staging Data

Common tasks:

1. Open Staging Data.
2. Select practice.
3. Click Seed from JSON for a complete dataset.
4. Or seed individual areas: patients, providers, payers, insurance, claims, claim lines, mock payers, and rules.
5. Validate data.
6. Review counts.
7. Export data if needed.

Best practice:

- Populate staging data before running broad UAT.
- Use empty staging only for tests that are specifically verifying creation from scratch.
- Use a populated staging dataset for workflows that need payers, providers, claims, COB, remittance, and aged A/R.

## 45. Promote Data

Promotion copies selected staged data into production tables.

Common tasks:

1. Open Promote Data.
2. Review counts.
3. Select categories to promote.
4. Preview impact.
5. Confirm promotion.
6. Review Promotion Log.

Promotion categories may include:

- Practices.
- Patients.
- Providers.
- Payers.
- Insurances.
- Claims.
- Claim lines.
- Mock payer/rule data.

Use caution. Promotion changes production data.

## 46. Clear Data

Clear Data removes selected staging or production data.

Common tasks:

1. Open Clear Data.
2. Select target area.
3. Select tables or categories.
4. Confirm destructive action.
5. Review result message and runtime log.

Clear groups include:

- Core data such as patients, providers, payers, insurance, claims, and claim lines.
- Claims and payments data.
- EDI and clearinghouse data.
- Documents and reports data.

Expected negative behavior:

- Invalid table clears should be rejected.
- Foreign key or type errors should be surfaced as clear failures.
- Destructive actions require confirmation.

## 47. User Acceptance Tests

User Acceptance Tests live under Staging Data Management.

Common tasks:

1. Open Staging Data.
2. Open User Acceptance.
3. Enter or confirm login email and password.
4. Select practice from the practice dropdown.
5. Select one or more tests.
6. Use Select All to select every test.
7. Use Deselect All to clear selected tests.
8. Click Run Tests.
9. Watch Run Log.
10. Review Results.
11. Open History to review previous runs.

Expected behavior:

- Run Log updates during execution.
- Passed and Failed counts update.
- Results include scenario description and step details.
- Test history remains visible after navigation or logging back in.

Troubleshooting:

- If only login works, verify the practice dropdown and token propagation.
- If tests stop at the login dialog, verify login credentials and browser session state.
- If counts stay zero, check runtime errors and UAT console results.
- If history is missing, confirm browser storage and result persistence behavior.

## 48. UAT Scenario Coverage

Current UAT coverage includes:

- Login.
- Login negative.
- Patient lifecycle.
- Patient negative.
- Insurance capture.
- Provider lifecycle.
- Provider negative.
- Practice lifecycle.
- Practice negative.
- Payer workflow.
- Dashboard.
- Eligibility.
- Authorization.
- Claims.
- Claim negative.
- Charge capture.
- Diagnosis.
- Bulk claims.
- Claim exceptions.
- EDI queue.
- EDI submissions.
- EDI negative.
- Clearinghouse admin.
- Remittance and secondary billing.
- Full revenue cycle.
- Payments.
- Statements.
- Denials.
- Appeals.
- Worklists.
- Reports.
- Scheduled reports.
- Rules and reference codes.
- Users.
- Practice/org.
- Settings.
- Theme settings.
- Account security negative.
- AI configuration.
- AI negative.
- Audit and runtime log.
- UAT test console.

Run broad UAT with populated staging data when validating complete workflow readiness. Run focused tests with empty data only when the scenario itself creates all prerequisites.

## 49. Mock Clearinghouse

The mock clearinghouse in Staging Data lets users test submission behavior without external clearinghouse transmission.

Common tasks:

1. Open Submit Claims.
2. Filter draft, ready, or all claims.
3. Select claims.
4. Submit selected claims.
5. Or submit all draft claims.
6. Open Submission History.
7. Review mock submission results.
8. Clear clearinghouse submissions when resetting the environment.

Use this for demo and test workflows. Use EDI Queue and EDI Submissions for the normal application EDI workflow.

## 50. Workflows Deep Dive

This chapter explains how PracticeForceOne workflows behave from the user's point of view and from the system's point of view. Read this chapter when you want to understand how the application actually moves work from setup, to patient access, to claim creation, to EDI, to payment, to follow-up, to reporting, and to audit evidence.

The most important concept is that PracticeForceOne is not a set of disconnected screens. Each page participates in a revenue-cycle workflow. A user creates or updates a record on one page, and that record becomes the input for another page, queue, test, report, or automation process. Good workflow execution means the user understands which record is being created, what status it is in, what must happen next, and where the next user should pick it up.

### 50.1 Workflow Model

Every workflow in the application follows the same operating model:

1. A user selects the correct practice context.
2. The user opens the page that owns the current job.
3. The user creates, searches, edits, reviews, submits, posts, resolves, or tests a record.
4. The system validates required fields, status rules, tenant/practice scope, and downstream dependencies.
5. The system either saves the change and makes the next workflow step visible, or rejects the action with an expected failure message.
6. The user verifies the result through the page table, detail panel, queue, report, audit log, or UAT result.

The user should always know four things before acting:

- **What record am I working on?** Examples: patient, insurance, claim, claim line, denial, appeal, ERA batch, scheduled report.
- **Which practice owns it?** Practice context controls visibility, available patients, providers, payers, claims, queues, and test data.
- **What status is it in?** Status determines allowed actions. Draft claims behave differently from submitted claims. Denials behave differently from appeals. Rejected EDI behaves differently from paid remittance.
- **What is the next handoff?** A created patient feeds eligibility and claim entry. A submitted claim feeds EDI. A remittance feeds payment posting, secondary billing, denials, statements, and A/R follow-up.

### 50.2 Practice Context And Scope Behavior

Practice context is the first workflow control. Many workflows require a selected practice before the application can load the correct data. The practice dropdown determines which patients, providers, payer mappings, claims, worklists, staging data, and UAT test records the user can see.

When a user selects a practice:

- Lists are filtered to records owned by that practice or by the user's organization.
- Create forms attach new records to the selected practice.
- Worklists show only items relevant to that practice.
- Staging and UAT workflows run against the selected practice.
- Reports and dashboards summarize practice-scoped activity.

If the wrong practice is selected, the user may see empty tables or may not find records they expect. This is usually not a data loss problem. It is usually a context problem. The first troubleshooting step for any "missing data" workflow is to confirm the selected practice.

The system should reject cross-practice or cross-tenant reads and writes. A user should not be able to view another tenant's patient, claim, document, payment, denial, appeal, audit record, or UAT history. Expected-negative tests exist to prove those boundaries.

### 50.3 Authentication And Session Workflow

Authentication is the entry workflow for the application.

The user engages with it through Login, Registration, Verification, Forgot Password, Reset Password, Settings, and account security controls.

Normal behavior:

1. The user opens Login.
2. The user enters email and password.
3. The system validates credentials.
4. A successful login creates an authenticated browser session.
5. The user is taken to the dashboard or can navigate to workflow pages.
6. Protected APIs use the authentication token to authorize requests.

Registration behavior:

1. A new user opens Register.
2. The user enters profile information, organization information, and a password.
3. The system validates required fields and password strength.
4. The system creates a pending registration.
5. The verification workflow confirms the code.
6. Once verified, the account and organization become active.

Password recovery behavior:

1. The user opens Forgot Password.
2. The user enters the account email.
3. The system creates a reset flow if the account exists.
4. The user opens Reset Password and submits the token and new password.
5. The system validates the token and password policy.
6. The user can log in with the new password.

Expected failure behavior:

- Invalid login is rejected.
- Missing or malformed registration data is rejected.
- Invalid verification codes are rejected.
- Invalid or expired reset tokens are rejected.
- Destructive account actions require password confirmation.
- Protected pages and APIs reject missing or invalid tokens.

The user should treat any unexpected login dialog during a workflow as a session problem. Re-enter credentials, verify the practice selection, and rerun the workflow or test.

### 50.4 Dashboard Workflow

The Dashboard is the operational starting point. It does not own most records, but it tells the user where attention is needed.

A user engages with the Dashboard by:

- Selecting or confirming practice context.
- Reviewing high-level revenue-cycle counts.
- Looking at workflow summaries and automation activity.
- Identifying claims, denials, eligibility items, or payment issues that need action.
- Navigating to the page that owns the next job.

System behavior:

- Loads practice-scoped summary data.
- Aggregates claims, denials, automation, and worklist activity.
- Provides a health check that the user's session and practice context are functioning.

Success signs:

- Dashboard renders without authentication prompts.
- Counts and widgets load.
- Practice-specific data appears.
- Links take the user to the relevant workflow page.

Failure signs:

- Empty dashboard with a populated practice may indicate missing staged data, wrong practice, or API failure.
- Authentication errors indicate expired or missing session.
- JavaScript errors may prevent widgets from rendering.

### 50.5 Organization, Practice, User, Provider, And Payer Setup

Administrative setup workflows create the foundation for every downstream revenue-cycle workflow.

#### Organization Workflow

Organizations represent the tenant or operating entity. Users generally create or manage organizations before practices and users can be scoped correctly.

User engagement:

1. Open Organizations.
2. Review organization list.
3. Create or update organization information where permitted.
4. Verify organization details.

System behavior:

- Stores organization identity and scope.
- Limits user and practice visibility to the organization.
- Supports audit and reporting boundaries.

Downstream handoff:

- Practices belong to organizations.
- Users are assigned within organizations.
- Reports and audit logs use organization scope.

#### Practice Workflow

Practices represent billing locations or operational units.

User engagement:

1. Open Practices.
2. Create a practice with name, address, NPI, tax ID, contact data, and operational settings.
3. Update practice details when they change.
4. Soft-delete inactive or temporary practices only when appropriate.
5. Confirm the practice appears in practice selectors.

System behavior:

- Stores practice identity.
- Attaches patients, providers, payer mappings, claims, reports, staging data, and tests to practice context.
- Rejects invalid or unauthorized practice mutations.

Downstream handoff:

- Patient, provider, payer, claim, staging, and UAT workflows depend on active practice records.

#### User Management Workflow

Users control access and accountability.

User engagement:

1. Open Users.
2. Review the current user and user list.
3. Create, update, activate, deactivate, or assign users when authorized.
4. Confirm role and practice assignments.

System behavior:

- Enforces authentication and role expectations.
- Uses user identity for audit events.
- Prevents unauthenticated or invalid user access.

Downstream handoff:

- User actions become audit evidence.
- User role and organization determine which workflows are available.

#### Provider Workflow

Providers are required for claim creation and charge workflows.

User engagement:

1. Open Providers.
2. Create a provider with NPI, name, credential, specialty, taxonomy, and contact/billing details.
3. Verify the provider appears in lists and dropdowns.
4. Update provider details as needed.
5. Delete or deactivate test providers when appropriate.

System behavior:

- Validates required provider fields.
- Makes provider records available during claim creation.
- Preserves provider identity for claim and EDI generation.

Downstream handoff:

- Claims use rendering, billing, and referring provider data.
- EDI submissions depend on provider identifiers.
- Reports and worklists can group by provider.

Expected failure behavior:

- Provider creation without a practice should be rejected.
- Missing or invalid provider identifiers should be rejected.
- Duplicate or invalid NPI behavior should be tested and monitored.

#### Payer Workflow

Payers determine eligibility, claim routing, EDI destination, payment behavior, and rules.

User engagement:

1. Open Payers.
2. Review master payer catalog.
3. Search for payer.
4. Configure practice-payer relationships.
5. Confirm enrollment status, EDI payer ID, and payer-specific settings.

System behavior:

- Maintains master payer records and practice-specific payer mappings.
- Supplies payer options for insurance, eligibility, claims, EDI, and reports.
- Rejects invalid payer mappings.

Downstream handoff:

- Insurance records reference payer data.
- Eligibility checks use payer context.
- Claims route to payer and clearinghouse.
- Remittance and denial processing reconcile payer responses.

### 50.6 Patient Intake Workflow

Patient intake is the entry point for clinical and billing identity.

User engagement:

1. Open Patients.
2. Select the correct practice.
3. Create a patient with demographic, contact, address, and identifying information.
4. Search for the patient.
5. Open or edit the patient.
6. Confirm the updated record persists.

System behavior:

- Creates a practice-scoped patient record.
- Validates required demographic fields.
- Makes the patient available to insurance, eligibility, document, claim, statement, and reporting workflows.
- Preserves patient identity for audit and PHI access controls.

Success signs:

- Patient appears in the Patients list.
- Patient can be searched.
- Patient detail opens.
- Edited fields remain after refresh.
- Related insurance and document records can be attached.

Failure behavior:

- Incomplete patient payloads should be rejected.
- Invalid dates or required field omissions should not create partial records.
- Cross-practice patient access should be denied.

Downstream handoff:

- Patient Insurance uses the patient record.
- Eligibility uses patient plus insurance.
- Claims use patient plus payer, provider, diagnoses, and charges.
- Statements use patient responsibility balances.
- Documents may be linked to patient context.

### 50.7 Patient Insurance And COB Workflow

Insurance and COB determine who should pay, in what order, and what happens after primary adjudication.

User engagement:

1. Open the patient or patient insurance workflow.
2. Add primary insurance.
3. Select payer.
4. Enter member ID, group number, plan name, subscriber relationship, effective dates, and financial terms where available.
5. Add secondary insurance when COB is needed.
6. Confirm sequence: primary first, secondary second.
7. Update coverage if member or payer details change.

System behavior:

- Stores patient insurance records attached to patient and payer.
- Uses insurance order to determine primary and secondary billing flow.
- Feeds eligibility requests.
- Feeds claim payer/insurance selection.
- Feeds secondary billing queue after primary adjudication.

Success signs:

- Primary insurance appears in patient and insurance columns.
- Secondary insurance appears with correct order.
- Eligibility can run against the selected coverage.
- Claims can reference the insurance record.

Failure behavior:

- Invalid payer, missing patient, invalid dates, or malformed insurance payloads should be rejected.
- Failed insurance actions should not create partial coverage records.
- Secondary billing should not run without a valid primary claim and secondary coverage.

Operational rule:

- COB testing requires staged data with primary and secondary insurance, a claim, primary adjudication, remaining balance, and a secondary-responsible condition. If any one of those is missing, the Secondary Billing Queue may correctly be empty.

### 50.8 Document Workflow

Documents support patient, claim, denial, appeal, and audit workflows.

User engagement:

1. Open Documents.
2. Select or confirm patient/claim context when required.
3. Upload a document.
4. Verify it appears in the list.
5. Download or preview it.
6. Delete documents that were uploaded for testing when appropriate.

System behavior:

- Stores document metadata and content reference.
- Applies practice/tenant scope.
- Supports download and deletion.
- Creates evidence for workflows such as appeals, authorization support, and audit review.

Success signs:

- Uploaded document appears in the document list.
- Download returns the expected content.
- Deleted document disappears from active lists.

Failure behavior:

- Deleted document download should be rejected.
- Unauthorized document access should be rejected.
- Bad file types, oversized files, or missing context should be treated as validation failures if enforced by the current configuration.

### 50.9 Eligibility Workflow

Eligibility determines whether coverage appears active before claim submission.

User engagement:

1. Open Eligibility.
2. Select practice context.
3. Select patient.
4. Select insurance/payer.
5. Run eligibility.
6. Review 270 request evidence and 271 response evidence.
7. Confirm active/inactive coverage and any warnings.
8. Use results to continue, hold, correct insurance, or follow up.

System behavior:

- Builds an eligibility request using patient, payer, insurance, and provider/practice context.
- Generates or simulates EDI 270/271 behavior depending on environment and configuration.
- Stores eligibility history.
- May flag coverage problems for claim review or hold behavior.

Success signs:

- Eligibility request completes.
- History records show request/response evidence.
- Active coverage supports claim continuation.
- Inactive or rejected coverage gives clear follow-up information.

Failure behavior:

- Invalid patient, payer, or insurance context should be rejected.
- Missing subscriber/member information should prevent a clean eligibility proof.
- Payer unavailable behavior should be visible as a failed or warning result, not a silent success.

Downstream handoff:

- Active eligibility supports authorization, charge entry, and claim creation.
- Failed eligibility may trigger correction, hold, or patient outreach.

### 50.10 Authorization Workflow

Authorization workflow verifies whether services require approval and tracks 278 authorization request/response activity.

User engagement:

1. Open Authorizations.
2. Confirm practice context.
3. Review auth-required rules when relevant.
4. Create an authorization request for patient, payer, service, diagnosis, and provider context.
5. Generate a 278 request when applicable.
6. Ingest or review 278 response.
7. Update authorization status: requested, pending, approved, denied, expired, or not required depending on available states.
8. Link authorization evidence to claim workflow.

System behavior:

- Stores authorization records.
- Applies rules to determine whether authorization is required.
- Generates EDI 278 request evidence.
- Updates records from 278 response behavior.
- Makes authorization numbers and status available for claims and scrub rules.

Success signs:

- Authorization record appears in the list.
- 278 request is generated.
- Approved response updates the authorization.
- Claim can reference authorization number where required.

Failure behavior:

- Invalid patient/payer context should be rejected.
- Missing required authorization should block or flag claim scrub/submission when rules require it.
- Invalid 278 response should not falsely approve the authorization.

### 50.11 Claim Creation Workflow

Claim creation combines patient, insurance, payer, provider, diagnosis, and charge information into a billable record.

User engagement:

1. Open Claims.
2. Select practice context.
3. Create a claim.
4. Select patient.
5. Select payer and insurance.
6. Select rendering provider and any required billing/referring provider details.
7. Enter service date, place of service, claim type, prior authorization number if required, and other header fields.
8. Save the claim.
9. Verify the claim appears in the list and detail view.

System behavior:

- Creates claim header.
- Validates practice ownership and dependencies.
- Initializes claim status, usually draft or ready depending on data completeness.
- Allows child records such as claim lines and diagnoses.
- Feeds scrub, review, EDI, A/R, payment, denial, and reporting workflows.

Success signs:

- Claim number/id is created.
- Claim list shows patient, payer, provider, status, total, and balance where available.
- Claim detail can be opened.
- Claim accepts diagnoses and claim lines.

Failure behavior:

- Missing patient, invalid payer, missing provider, invalid status action, or invalid practice context should be rejected.
- Claims should not submit before required fields are complete.
- Cross-practice claim access should be denied.

### 50.12 Charge Entry And Claim Line Workflow

Charge entry turns services into billable claim lines.

User engagement:

1. Open the claim or Charge Entry/Claim Lines section.
2. Add a service line.
3. Enter CPT/HCPCS, units, charge amount, modifiers, service dates, diagnosis pointers, and place of service if line-specific.
4. Save the line.
5. Verify claim total and line list update.
6. Edit or remove lines before submission when needed.

System behavior:

- Stores claim line records.
- Rolls line charges up to claim totals.
- Supports scrub checks and EDI generation.
- Rejects invalid charges and incomplete line context.

Success signs:

- Claim line appears under the claim.
- Total charge updates.
- Diagnosis pointers line up with diagnosis records.
- Scrub has enough line data to evaluate.

Failure behavior:

- Negative charges, missing CPT, invalid claim context, or invalid units should be rejected.
- Failed line creation should not change claim totals.

### 50.13 Diagnosis Workflow

Diagnosis management supplies clinical justification for service lines and EDI.

User engagement:

1. Open claim diagnosis section.
2. Add primary diagnosis.
3. Add secondary diagnoses as needed.
4. Mark principal/primary handling correctly.
5. Remove invalid or duplicate diagnoses before claim submission.
6. Verify claim lines reference valid diagnosis pointers.

System behavior:

- Stores diagnosis codes linked to claim.
- Supports multiple diagnosis codes.
- Supplies data to scrub and EDI.
- Rejects missing claim context.

Success signs:

- Diagnosis list shows all saved codes.
- Primary/principal diagnosis is clear.
- Claim lines can point to saved diagnoses.

Failure behavior:

- Diagnosis save without valid claim should be rejected.
- Invalid code formats should be rejected where validation is enabled.

### 50.14 Claim Scrubbing Workflow

Scrubbing is the quality gate before submission.

User engagement:

1. Open claim detail, Claim Review, or scrub action.
2. Run scrub.
3. Review errors and warnings.
4. Fix missing patient, insurance, payer, provider, diagnosis, authorization, or claim line data.
5. Rerun scrub.
6. Move claim forward only when errors are resolved.

System behavior:

- Evaluates claim completeness.
- Applies claim state rules.
- Applies authorization requirements when configured.
- May move a claim to ready, hold, in review, or scrub error depending on outcome.
- Writes audit/automation activity for scrub pass/fail where implemented.

Success signs:

- Scrub passes or returns only acceptable warnings.
- Claim becomes ready for submission.
- Claim Review no longer shows blocking defects.

Failure behavior:

- Missing authorization, missing diagnosis, missing line, invalid payer, or invalid provider should block or flag submission.
- Invalid state transitions should be rejected without changing the claim.

### 50.15 Claim Review And Worklist Workflow

Claim Review and worklists organize operational work.

User engagement:

1. Open Claim Review or Worklists.
2. Filter by practice, status, assigned queue, payer, age, denial, eligibility, or follow-up category.
3. Select a claim or work item.
4. Review reason and required action.
5. Correct the underlying record.
6. Update status, assign, submit, or mark complete when appropriate.

System behavior:

- Builds queues from claim status, scrub results, denials, eligibility needs, A/R age, and operational exceptions.
- Supports bulk operations where permitted.
- Rejects invalid bulk actions.

Success signs:

- Queue contains expected work items.
- Filters narrow correctly.
- Corrective action removes or updates the item.

Failure behavior:

- Unauthorized worklist access should be rejected.
- Invalid bulk action should fail without mutating claims.
- Stale or missing items should be handled by refresh or status reconciliation.

### 50.16 EDI Submission Workflow

EDI submission converts a ready claim into outbound billing evidence.

User engagement:

1. Open Claims or EDI Queue.
2. Confirm claim is ready/submittable.
3. Submit claim.
4. Open EDI Queue to verify submission visibility.
5. Open EDI Submissions to verify batch, clearinghouse, control number, transaction type, status, and created date.
6. Generate 276 status inquiry when appropriate.
7. Monitor 277, 999, TA1, and clearinghouse response activity.

System behavior:

- Validates claim status and required data.
- Generates EDI 837P or 837I depending on claim type.
- Assigns submission/batch/control metadata.
- Records submission count/status.
- Feeds EDI Queue and EDI Submissions.
- Supports 276/277 status inquiry.

Success signs:

- Claim status changes from draft/ready toward submitted/acknowledged/accepted depending on flow.
- EDI Queue shows the claim.
- EDI Submissions shows batch, clearinghouse, and control number.
- Status inquiry produces 276/277 evidence.

Failure behavior:

- Submit without claim IDs should be rejected.
- Duplicate or invalid transitions should be rejected or handled idempotently.
- Non-submittable claims should not generate valid EDI.
- Bad acknowledgments should create exceptions rather than silently mark success.

### 50.17 Clearinghouse Workflow

Clearinghouse workflow controls the external or mock transmission layer.

User engagement:

1. Open Clearinghouse.
2. Review connections.
3. Confirm connection type, status, routing, and transmission records.
4. Configure or update connection details if authorized.
5. Use mock clearinghouse for testing where real transmission is not desired.

System behavior:

- Maintains clearinghouse connection and routing records.
- Supplies clearinghouse metadata to EDI submission workflow.
- Tracks transmissions and status.
- Supports mock behavior for safe staging/UAT.

Success signs:

- Connections load.
- Routing data is visible.
- Transmissions show expected activity.
- Mock submission history can be reviewed in staging workflows.

Failure behavior:

- Unauthorized clearinghouse mutation should be rejected.
- Missing connection data should prevent real transmission.
- Failed connection tests should not be treated as submitted claims.

### 50.18 EDI Acknowledgment And Exception Workflow

Acknowledgment workflows interpret responses from the EDI path.

User engagement:

1. Open EDI Queue, EDI Submissions, or Claim Exceptions.
2. Review acknowledgment status.
3. Inspect 999 or TA1 errors when present.
4. Review 277 status updates when present.
5. Resolve claim exceptions after correction.
6. Resubmit only when the claim is corrected and eligible.

System behavior:

- Parses 999 implementation acknowledgments.
- Parses TA1 interchange acknowledgments.
- Processes 277 claim status responses.
- Creates exceptions for rejected or problematic files/claims.
- Lets users resolve exceptions.

Success signs:

- Accepted acknowledgments update submission status.
- Rejected acknowledgments create visible exceptions.
- Exception detail explains the issue.
- Resolution updates the exception.

Failure behavior:

- Invalid acknowledgment content should be rejected.
- Duplicate acknowledgments should not create duplicate corrupt state.
- Exception resolution without valid context should be rejected.

### 50.19 Remittance And ERA Posting Workflow

Remittance workflow translates payer response into payments, adjustments, denials, balances, and next actions.

User engagement:

1. Open Remittance / ERA Posting.
2. Select practice.
3. Import or process an 835 ERA.
4. Review remittance batch.
5. Confirm payments posted.
6. Confirm adjustments, patient responsibility, denials, or secondary responsibility.
7. Review unmatched or exception items.

System behavior:

- Parses ERA/835 data.
- Matches ERA lines to claims.
- Creates payment records.
- Updates claim paid amount, allowed amount, adjustment amount, patient responsibility, and balance where supported.
- Creates denials for CARC/RARC conditions where implemented.
- Creates secondary billing queue items when primary adjudication leaves a secondary-responsible balance and secondary insurance exists.
- Rejects duplicate ERA imports where duplicate protection is active.

Success signs:

- Remittance batch appears.
- Payment records appear.
- Claim financial totals update.
- Secondary Billing Queue receives eligible items.
- Denials appear for denied lines.

Failure behavior:

- Invalid 835 should be rejected or create clear exception behavior.
- Duplicate ERA should not double-post payments.
- Unmatched claims should remain visible for reconciliation.
- Empty Remittance after UAT usually means the selected test did not import/process ERA data, practice context is wrong, or staged data lacks adjudicated claims.

### 50.20 Payment Posting Workflow

Payment posting records manual or remittance-driven payments.

User engagement:

1. Open Payments.
2. Select practice.
3. Locate payable claim.
4. Post manual payment when needed.
5. Verify payment listing.
6. Verify claim balance rollup.

System behavior:

- Creates payment records.
- Updates claim financial fields.
- Supports manual payment and ERA-originated payment paths.
- Feeds reconciliation, reports, statements, and A/R.

Success signs:

- Payment appears in Payments list.
- Claim balance decreases.
- Paid/partial status updates where applicable.
- Report totals include payment activity.

Failure behavior:

- Negative or invalid payment should be rejected.
- Failed payment should not change claim balance.
- Overpayment and duplicate check handling should be monitored according to configuration.

### 50.21 Reconciliation Workflow

Reconciliation helps users identify whether payments and claims agree.

User engagement:

1. Open Reconciliation.
2. Review unmatched payments, remittance batches, and claim balances.
3. Investigate unmatched payer responses.
4. Correct claim, payer, or payment data.
5. Re-run reports or reconciliation views.

System behavior:

- Aggregates payments, claims, remittance, and balances.
- Identifies unmatched or unusual records.
- Helps users decide whether to correct data, post manually, or follow up.

Success signs:

- Payments tie to claims.
- Unmatched items are explainable.
- Reports reflect reconciliation outcomes.

Failure behavior:

- Missing remittance match should not silently mark a claim paid.
- Unmatched payments should remain visible until resolved.

### 50.22 Secondary Billing Workflow

Secondary billing begins after primary adjudication when secondary coverage exists and balance remains.

User engagement:

1. Confirm patient has secondary insurance.
2. Confirm primary claim has adjudication/payment/adjustment information.
3. Open Secondary Billing.
4. Review eligible queue items.
5. Generate or submit secondary claim.
6. Track secondary claim status through EDI and remittance.

System behavior:

- Detects primary adjudication with remaining secondary-responsible balance.
- Confirms secondary insurance context.
- Creates secondary claim or queue item.
- Links secondary work to original claim where supported.

Success signs:

- Queue item appears after primary ERA/payment leaves secondary responsibility.
- Secondary claim can be generated/submitted.
- Secondary claim enters EDI workflow.

Failure behavior:

- Secondary billing without primary claim should be rejected.
- Nonexistent primary claim should be rejected.
- Missing secondary coverage should prevent queue creation.
- Empty Secondary Billing Queue after UAT usually means the run did not create a primary adjudication with secondary responsibility, or the patient did not have active secondary insurance.

### 50.23 A/R Follow-Up Workflow

A/R follow-up organizes unpaid claims by age and action need.

User engagement:

1. Open A/R Follow-up.
2. Filter by age bucket, payer, provider, status, balance, or practice.
3. Review claim details.
4. Generate status inquiry, note follow-up, correct claim, resubmit, or move to denial/appeal workflow.
5. Track completion.

System behavior:

- Identifies outstanding claims and balances.
- Supports aging categories.
- Connects to 276 status inquiries, claim review, payments, denials, and reports.

Success signs:

- Claims appear in correct aging buckets.
- Follow-up action changes claim status or notes.
- Payment/remittance removes or reduces A/R.

Failure behavior:

- Claims with zero balance should not remain active A/R unless intentionally retained for audit.
- Wrong practice context may make A/R appear empty.

### 50.24 Patient Statement Workflow

Patient statements communicate patient responsibility after adjudication.

User engagement:

1. Open Statements.
2. Select practice and patient or statement population.
3. Confirm patient responsibility balance.
4. Generate statement preview.
5. Review total due, services, payments, adjustments, and patient responsibility.
6. Print, save, or send according to operational process.

System behavior:

- Reads claim balances and patient responsibility.
- Creates or previews statement data.
- Supports patient billing workflow after payer adjudication.

Success signs:

- Statement preview shows correct patient and amount.
- Total due matches claim/patient responsibility.
- Zero-balance claims are excluded when expected.

Failure behavior:

- Invalid statement date window should be rejected.
- Statement for wrong practice/patient should be denied.
- Failed statement generation should not create invalid statement records.

### 50.25 Denial Workflow

Denial workflow begins when payer response or user review identifies nonpayment or rejection.

User engagement:

1. Open Denials.
2. Create or review denial.
3. Enter denial code, reason, amount, category, priority, and claim context.
4. Review CARC/RARC and suggested action where available.
5. Resolve, appeal, write off, correct, or resubmit depending on denial type.

System behavior:

- Stores denial records.
- Links denials to claims.
- May auto-create denials from ERA/835.
- Supports worklist prioritization.
- Feeds appeal generation and reports.

Success signs:

- Denial appears in list.
- Denial links to claim.
- Suggested action and category are visible.
- Denial worklist shows unresolved items.

Failure behavior:

- Invalid denial amount or missing claim context should be rejected.
- Appeal without valid denial should be rejected.
- Duplicate appeal levels should be controlled operationally.

### 50.26 Appeal Workflow

Appeals turn denials into recovery actions.

User engagement:

1. Open Appeals or create appeal from Denials.
2. Select denial.
3. Choose appeal level/template where applicable.
4. Add supporting notes and documents.
5. Generate or edit appeal content.
6. Submit/finalize appeal.
7. Track appeal status and outcome.
8. Record recovered amount, final denial, or next appeal level.

System behavior:

- Creates appeal linked to denial.
- Can use templates and AI-supported drafting where enabled.
- Stores notes, status, and evidence.
- Feeds audit, reports, and recovery metrics.

Success signs:

- Appeal appears on Appeals page.
- Appeal is linked to denial.
- Notes/documents are retained.
- Status changes are visible.

Failure behavior:

- Appeal for nonexistent denial should be rejected.
- Unauthorized appeal access should be denied.
- AI-generated content should require review and should not bypass workflow controls.

### 50.27 Rules And Reference Workflow

Rules and reference pages help users interpret coding, denial, payer, and EDI behavior.

User engagement:

1. Open Rules or Reference Codes.
2. Search MUE, modifier, payer rules, CARC, RARC, group codes, or other reference content.
3. Use rule/reference output to correct claims, denials, appeals, and payer configuration.

System behavior:

- Provides reference data and rules.
- Supports scrub, reporting, denial categorization, and user research.
- Protects mutation paths where applicable.

Success signs:

- Search returns relevant codes/rules.
- User can apply the rule to correct workflow data.

Failure behavior:

- Unauthorized rules lookup or mutation should be rejected where protected.
- Unknown code lookup should return empty or clear not-found behavior, not break the UI.

### 50.28 Reporting And Scheduled Reporting Workflow

Reporting converts operational records into management evidence.

User engagement:

1. Open Reports.
2. Select practice and filters.
3. Run summary, claims by status, A/R aging, provider, payment, denial, or other reports.
4. Validate totals against expected workflow data.
5. Create scheduled report if recurring delivery is needed.
6. Update or delete scheduled reports when requirements change.

System behavior:

- Aggregates claims, payments, denials, A/R, and workflow activity.
- Supports scheduled report definitions.
- Validates required report settings.

Success signs:

- Reports render rows and totals.
- Filters work.
- Scheduled report create/update/delete operations persist.

Failure behavior:

- Unauthorized report access should be rejected.
- Invalid report date ranges or missing schedule settings should be rejected.
- Reports with empty data should clearly show empty state.

### 50.29 AI Features And Copilot Workflow

AI features support users but do not replace workflow controls.

User engagement:

1. Open AI Features or Practice AI Settings.
2. Review enabled features and available AI-supported data.
3. Use AI for appropriate support tasks such as denial analysis, appeal drafting, coding suggestions, or copilot-assisted updates where enabled.
4. Review AI-generated output.
5. Confirm mutating actions only when the workflow explicitly requires confirmation.

System behavior:

- Enforces AI feature flags.
- Keeps disabled AI behavior safe.
- Applies tenant/practice scope to AI-supported reads and writes.
- Requires explicit confirmation for sensitive mutating copilot actions.
- Logs or audits AI-related actions where implemented.

Success signs:

- AI settings load for the practice.
- Enabled features return relevant support output.
- Disabled features fail safely.
- Mutating copilot actions preview before write and require clear confirmation.

Failure behavior:

- Unknown AI flag mutation should be rejected.
- Unauthenticated copilot access should be rejected.
- Cross-practice AI writes should be blocked.
- Unsafe or ambiguous copilot instructions should not mutate data.

### 50.30 Audit And Runtime Workflow

Audit and runtime pages help administrators prove what happened.

User engagement:

1. Open Audit Log.
2. Filter by event type, resource type, user, practice, or timeframe where available.
3. Review sensitive access, create/update/delete actions, authentication events, EDI actions, payments, denials, appeals, and testing events.
4. Open Runtime Log or monitoring surfaces to diagnose operational behavior.
5. Export or document evidence when required.

System behavior:

- Records audit events for authentication, PHI access, automation, admin actions, payments, claims, denials, EDI, and UAT result persistence.
- Provides runtime visibility for debugging.
- Protects audit data from unauthenticated access.

Success signs:

- Audit records load.
- Events match recent workflow actions.
- UAT run history is visible when saved through server-side UAT results.

Failure behavior:

- Unauthenticated audit list/export should be rejected.
- Cross-tenant audit visibility should be denied.

### 50.31 Staging Data Workflow

Staging Data Management exists so users can create safe, testable, repeatable data.

User engagement:

1. Open Staging Data Management.
2. Select practice.
3. Populate staged data.
4. Verify patients, providers, payers, insurance, claims, payments, denials, remittance, and secondary billing prerequisites exist.
5. Run UAT scenarios.
6. Promote data only when appropriate.
7. Clear staged data when resetting the environment.

System behavior:

- Creates representative test data.
- Supports staged workflows across patient, insurance, claims, EDI, remittance, COB, reporting, and tests.
- Protects production data clearing with guardrails.
- Surfaces clear/promote errors when dependency or type mismatches occur.

Success signs:

- Tables populate with complete rows.
- Patients show primary insurance.
- Providers show names and identifiers.
- EDI submissions show batch, clearinghouse, and control number.
- Remittance and secondary queue have data after workflows that create ERA/COB activity.

Failure behavior:

- Clear-table failures should show an actionable error.
- Empty downstream pages usually mean staged data is incomplete for that workflow.
- Production clear actions should be guarded and should never silently delete data.

### 50.32 User Acceptance Testing Workflow

UAT is the proof workflow for the application.

User engagement:

1. Open Staging Data Management.
2. Open User Acceptance Tests.
3. Enter or confirm login email, password, and practice selection.
4. Select tests individually, select all, or select filtered tests.
5. Run tests.
6. Watch Run Log.
7. Review Results.
8. Review Coverage.
9. Review History.
10. Use saved server history to prove what ran after logout/login.

System behavior:

- Runs workflow scenarios through the UI and API.
- Captures pass/fail counts.
- Captures step-level detail.
- Stores browser-local history.
- Saves authenticated server-side run history through `/api/uat-results`.
- Merges saved server history back into the History tab.
- Shows coverage by category and release-gate summary.

Success signs:

- Run Log updates live.
- Passed and Failed counts update.
- Results include scenario name, description, category, source, and steps.
- History persists and shows server-saved rows.
- Coverage tab shows current pass/fail/pending state.

Failure behavior:

- Missing password, missing practice, blocked popup, invalid auth, JavaScript errors, or API failures should produce visible failed steps.
- Expected-negative tests pass only when the application rejects the invalid action.
- Tests should not be interpreted as passed just because a request returned an error; the error must be the expected rejection.

### 50.33 Workflow Readiness Checklist

Before declaring a workflow ready, verify:

- The correct practice is selected.
- Required master data exists: patient, provider, payer, payer mapping, insurance.
- The record has the correct status for the next action.
- Required child records exist: claim lines, diagnoses, documents, authorization, payments, or denial/appeal records.
- The workflow produces visible evidence on the owning page.
- The next downstream page receives the record.
- Expected failures reject invalid actions without partial writes.
- Audit or runtime evidence exists for sensitive actions.
- UAT has a scenario covering the workflow.
- UAT history contains the scenario description and result.

### 50.34 Workflow Handoff Map

| Starting workflow | Creates or updates | Next workflow |
| --- | --- | --- |
| Organization setup | Organization scope | Practice and user setup |
| Practice setup | Practice context | Patients, providers, payers, staging, UAT |
| User setup | Authenticated users and roles | All protected workflows |
| Provider setup | Rendering/billing provider | Claim creation and EDI |
| Payer setup | Master payer and practice payer mapping | Insurance, eligibility, claims, EDI |
| Patient intake | Patient record | Insurance, documents, eligibility, claims |
| Insurance capture | Primary/secondary coverage | Eligibility, claims, COB |
| Eligibility | Coverage proof/history | Claim creation, hold/correction |
| Authorization | Approval/request evidence | Claim scrub and submission |
| Claim creation | Claim header | Charges, diagnosis, scrub |
| Charge entry | Claim lines and totals | Scrub, review, EDI |
| Diagnosis | Clinical justification | Scrub and EDI |
| Scrub/review | Ready or blocked claim | EDI submission or correction |
| EDI submission | 837/batch/control/submission status | Acknowledgment, status inquiry |
| Acknowledgment | Accepted/rejected/exception state | Correction, resubmit, or A/R |
| ERA/remittance | Payments, denials, balances | Secondary billing, statements, A/R, appeals |
| Payment posting | Payment and balance update | Reconciliation and reports |
| Secondary billing | Secondary claim/queue | EDI, remittance |
| A/R follow-up | Follow-up action/status | Payment, denial, appeal, resubmission |
| Statements | Patient billing evidence | Patient payment/follow-up |
| Denials | Denial record | Appeal or correction |
| Appeals | Appeal recovery workflow | Payment, final denial, next level |
| Reports | Management evidence | Operational decisions |
| Audit/runtime | Compliance/debug evidence | Issue resolution |
| Staging/UAT | Test data and test evidence | Release readiness |

## 51. Full Revenue Cycle Tutorial

This tutorial demonstrates the complete claim lifecycle.

### Step 1: Create Patient

1. Open Patients.
2. Create a patient with complete demographics.
3. Save and verify the patient appears in the list.

### Step 2: Add Insurance

1. Add primary insurance.
2. Select payer.
3. Enter member and group information.
4. Add secondary insurance if COB is being tested.
5. Confirm primary and secondary sequence.

### Step 3: Run Eligibility

1. Open Eligibility.
2. Select the patient and insurance.
3. Run eligibility.
4. Confirm 270/271 evidence and active coverage.

### Step 4: Add Provider

1. Open Providers.
2. Confirm a valid rendering provider exists.
3. Create one if needed.

### Step 5: Create Claim

1. Open Claims.
2. Create claim for the patient.
3. Select payer, insurance, provider, and claim type.
4. Save.

### Step 6: Enter Charges

1. Add claim line.
2. Enter CPT/HCPCS, units, modifiers, diagnosis pointers, and charge.
3. Confirm claim total updates.

### Step 7: Add Diagnosis

1. Add primary diagnosis.
2. Add secondary diagnoses as needed.
3. Save.

### Step 8: Scrub And Review

1. Run scrub.
2. Fix any missing patient, payer, provider, diagnosis, line, or authorization issue.
3. Move claim to ready or submit.

### Step 9: Submit EDI

1. Submit claim.
2. Open EDI Queue.
3. Confirm submitted status.
4. Open EDI Submissions.
5. Confirm Batch, Clearinghouse, Control #, Type, and Status.

### Step 10: Process Remittance

1. Open Remittance.
2. Import or process ERA.
3. Confirm payment, adjustment, denial, or patient responsibility.
4. Confirm claim status and balance update.

### Step 11: Continue COB

1. If secondary insurance exists and primary leaves responsibility, open Secondary Billing.
2. Confirm queue item.
3. Generate or submit secondary claim.

### Step 12: Follow A/R Or Denials

1. Open A/R Follow-up for unpaid balances.
2. Open Denials for denied claims.
3. Create appeal when appropriate.

## 52. Denial To Appeal Tutorial

1. Open or create a claim with denial activity.
2. Open Denials.
3. Create denial with code, reason, amount, and priority.
4. Open Appeals.
5. Create appeal from the denial.
6. Add supporting notes and documents.
7. Submit appeal.
8. Record outcome.
9. Confirm recovered amount or final denial status.

## 53. Administrator Setup Tutorial

1. Create organization.
2. Create practice.
3. Add users.
4. Add providers.
5. Configure payers.
6. Configure clearinghouse.
7. Configure AI settings.
8. Seed staging data.
9. Run UAT.
10. Review audit and runtime logs.
11. Promote staging data only when appropriate.

## 54. Troubleshooting Guide

### Data Missing From A Table

Check practice context first. Then verify that the underlying record exists and is active.

### Patient Primary Insurance Missing

Confirm patient has an insurance record with primary sequence and a valid payer.

### Provider Name Missing

Confirm provider first name, last name, organization/display name, and NPI fields.

### EDI Batch Or Control Missing

Refresh the page. New submissions should have real batch and control numbers. Older rows may show stable legacy display values.

### Remittance Empty

Run a test or workflow that creates ERA/remittance activity. Confirm selected practice and claim match.

### Secondary Billing Empty

Confirm patient has secondary insurance and primary adjudication left a secondary-responsible balance.

### Clear Tables Fails

Review the error message. Clear failures may come from table dependencies, type mismatches, or protected production data rules.

### UAT Run Log Not Updating

Refresh the page, verify login credentials, practice selection, and browser console errors.

### Tests Show Zero Passed And Failed

The run may not have started, the selected scenario list may be empty, or the UAT runner may have hit a JavaScript/runtime failure before result aggregation.

### Login Dialog Appears During Tests

The test browser lost authentication or the workflow did not receive the token. Re-enter credentials and practice, then rerun.

## 55. Security And Compliance Expectations

PracticeForceOne is designed around authenticated access, practice scoping, auditability, and guarded destructive actions.

Users should expect:

- Authentication for application pages and APIs.
- Role-based access for admin functions.
- Practice-level data isolation.
- Audit events for sensitive activity.
- Confirmation for destructive actions.
- Rejection of unauthenticated or cross-practice access.
- Human review for AI-generated operational output.

## 56. Glossary

- 270: Eligibility request.
- 271: Eligibility response.
- 276: Claim status request.
- 277: Claim status response.
- 278: Authorization request/response.
- 835: Electronic remittance advice.
- 837P: Professional claim transaction.
- 837I: Institutional claim transaction.
- 999: EDI implementation acknowledgment.
- A/R: Accounts receivable.
- CARC: Claim Adjustment Reason Code.
- COB: Coordination of benefits.
- EDI: Electronic data interchange.
- ERA: Electronic remittance advice.
- MUE: Medically Unlikely Edit.
- RARC: Remittance Advice Remark Code.
- TA1: Interchange acknowledgment.
- UAT: User acceptance testing.

## 57. Quick Reference: What To Use For Each Job

| Job | Page |
| --- | --- |
| See operational status | Dashboard |
| Set up practice | Practices |
| Set up provider | Providers |
| Set up payer | Payers |
| Create patient | Patients |
| Add insurance | Patients / Patient Insurance |
| Upload support documents | Documents |
| Check coverage | Eligibility |
| Work eligibility backlog | Eligibility Queue |
| Create authorization | Authorizations |
| Create claim | Claims |
| Add charges | Claims / Claim Lines |
| Review claims | Claim Review |
| Submit EDI | EDI Queue |
| Review EDI batches | EDI Submissions |
| Manage clearinghouse | Clearinghouse |
| Import ERA | Remittance |
| Post payment | Payments |
| Work secondary billing | Secondary Billing |
| Follow up unpaid claims | A/R Follow-up |
| Track denial | Denials |
| Work denial queue | Worklist |
| Create appeal | Appeals |
| Look up rules | Rules Lookup |
| Look up CARC/RARC | Reference Codes |
| Run reports | Reports |
| Configure AI | AI Features / Practice AI Settings |
| Run tests | Staging Data / User Acceptance |
| Promote data | Staging Data / Promote Data |
| Clear data | Staging Data / Clear Data |
| Review runtime evidence | Runtime Log |
| Review audit evidence | Audit Log |
| Manage profile/settings | Settings |

---

## Review Epilog -- 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: CURRENT.

- Classified as reference (end-user feature/workflow guide). The document describes user-facing application behavior across all pages (access, master data, claims/billing, denials/appeals, EDI, remittance, COB, A/R, staging/UAT, AI features, audit) plus workflow deep-dives and tutorials. This content is evergreen application functionality, not build/ship/gate state.
- Verified no truth-drift requiring correction: the guide cites no build numbers, MR status, deploy paths, or toolchain claims, and contains no internal-platform assertions that conflict with current ground truth (Cloud Run + Cloud SQL, hermetic Cloud Build deploy, MR6 delivered / MR7 active). No [[wikilinks]] present; the doc uses no cross-page links. No body edits were warranted.
- Did not refresh the header "Review date" / "Last updated: 2026-06-05" fields, because this pass verified the doc for truth-drift at the platform/release level rather than re-validating every page's UI behavior against current code. Left those fields as-is.
