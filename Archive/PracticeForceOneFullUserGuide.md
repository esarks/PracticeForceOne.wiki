# PracticeForceOne Full User Guide

Review date: 2026-06-23
Last updated: 2026-06-23

Status: Current full user guide. Live production build is ~`build.2048` (confirm via `GET /api/health`, which returns the running `version`+`build.<number>.<commit>` and a provenance block). The workflow surfaces and rules below remain current. Release line: MR6 DELIVERED 2026-06-22; MR7 is the active backlog.

Related documents:

- [PracticeForceOneTraining.md](PracticeForceOneTraining.md)
- [PracticeForceOneWorkflowUserGuide.md](PracticeForceOneWorkflowUserGuide.md)
- [PracticeForceOneFullFeatures.md](PracticeForceOneFullFeatures.md)
- [PracticeForceOneMRMR2CompleteReleaseContents.md](PracticeForceOneMRMR2CompleteReleaseContents.md)

## Purpose

This guide explains how staff use PracticeForceOne to run the clinic workflow from first patient contact through final payment. It is organized by real user work: front desk, clinical staff, providers, coders, billers, managers, and administrators.

PracticeForceOne is a standalone ambulatory clinic operating platform. It is not a billing-only application and it is not a runtime wrapper around another EHR.

## Core Navigation

The product is organized around these work surfaces:

| Surface | Owns |
| --- | --- |
| Portal | Patient registration, patient check-in, forms, medications, allergies, Medicare, insurance, card evidence |
| Portal Users | Staff review of portal users, registrations, submitted forms, check-ins, establishment requests, and chart linking |
| Patient Chart | Demographics, insurance, Medicare, evidence, medications, allergies, problems, documents, encounters, forms, follow-up |
| Calendar | Provider availability, openings, appointment creation, appointment modification |
| Kanban | Daily source-record work board and owner visibility |
| Encounter | Rooming, provider documentation, ready-to-sign, signing, correction, coding handoff |
| Charge Review | ICD/CPT/HCPCS search, coding review, NCCI, MUE, charge optimization, ready-to-claim |
| Claims/RCM | Claim review, scrub, submit, payer response, payments/ERA, denials, appeals, A/R, patient balances |
| Staging/UAT | Seeded data, reference-code promote, import preview, clear/reset, evidence |
| Admin | Organizations, practices, users, providers, payers, settings, logs, audit, security |

## Login And Practice Context

1. Sign in with staff credentials.
2. Confirm the correct organization and practice context.
3. Use role-appropriate navigation.
4. Remember that patient portal credentials are separate from staff credentials.
5. Expect session controls, idle timeout, role-aware access, and tenant/practice isolation.

If data appears missing, first confirm the active practice context.

## Portal Registration

Patients can register through the patient portal.

Staff should expect registration evidence to include:

- Clinic selection.
- Patient identity and demographics.
- Contact information.
- Birth date.
- Email confirmation state.
- Responsible-party/guardian details where applicable.
- Reason for visit or appointment preference.
- Medicare ID and card image where supplied.
- Primary and secondary insurance.
- Insurance card images.
- Medications.
- Allergies.
- Dynamic Forms answers.

Registration creates staff review work. It should not silently create an authoritative chart without clinic review.

## Portal Users Review

Use Portal Users to review:

- Pending portal registrations.
- Active portal users.
- Establishment requests.
- Submitted registration forms.
- Submitted check-in packets.
- Insurance and Medicare evidence.
- Medication evidence.
- Card images and file metadata.
- Chart creation/linking status.

Standard workflow:

1. Open Portal Users.
2. Select the registration or submitted packet.
3. Review identity, insurance, card images, medications, allergies, and forms.
4. Create a new chart or link an existing chart.
5. Save reviewed state.
6. Return to Patient Chart or Kanban as needed.

## Patient Chart

Patient Chart is the patient record workspace.

Use it to review and manage:

- Demographics and contacts.
- Medicare, primary insurance, and secondary insurance.
- Card image evidence.
- Portal Insurance Evidence.
- Portal forms and check-in packets.
- Medications and reconciliation state.
- Allergies and problems.
- Documents.
- Encounters.
- Clinical follow-up and care-plan-lite tasks.

Important chart rules:

- Portal evidence remains evidence until reviewed.
- Portal Insurance Evidence should not appear multiple times for one packet.
- Add/Edit Insurance Save should persist, close the dialog, and update the chart.
- Medications can be modified after entry.
- Go to Kanban should return to the correct patient/card context.

## Medicare And Insurance

Medicare copy must say:

> Your 11-character MBI - printed on your card.

Use Medicare fills Primary Insurance from Medicare:

| Primary Insurance field | Expected value |
| --- | --- |
| Insurance company | Medicare |
| Plan | Original Medicare |
| Plan type | Medicare |
| Member ID | Medicare ID |
| Subscriber name | Patient name |
| Subscriber DOB | Patient date of birth |

When the payer is not in the dropdown, choose Other and enter the payer manually. Portal-submitted unknown payers can be promoted to payer master data when staff accepts them.

## Medications

Medication entry appears in portal, Patient Chart, Encounter, and related intake workflows.

Search rules:

- Search by code, medication name, synonym, or description where present.
- Match terms that appear anywhere in the searchable text.
- Use all-token matching for multi-word search.
- Show multiple matches when multiple medications match.
- Do not force first-match-only behavior.

Add Medication remains disabled until medication information is entered. Entered medications can be edited after entry.

Medication source/status boundaries include:

- portal-reported
- legacy-imported
- staff-entered
- encounter-reviewed
- needs review
- reconciled
- inactive
- discontinued

## Calendar And Scheduling

Use Calendar to:

- View provider availability.
- View full-day 15-minute slots.
- View provider openings.
- Create Appointment.
- Save Appointment Changes.
- Modify appointment context from Kanban.
- Return to the correct Kanban date and lane.

Scheduling rules:

- Scheduling does not mark the patient arrived.
- Appointment modification does not bypass Patient Arrived.
- Save Appointment Changes preserves workflow state unless a staff action changes it.
- Review Registration cards without appointment context should guide staff to Modify Appointment or create/link the appointment relationship.

## Kanban

Kanban is the daily command center. It shows source-record work rather than manually moved task cards.

Use Kanban to work:

- Patient Needs Appointment.
- Patient Scheduled.
- Needs Pre-Check-In.
- Review Registration.
- Patient Arrived.
- Insurance Exception.
- Ready For Rooming.
- Rooming / Intake In Progress.
- Ready For Provider.
- Provider Encounter In Progress.
- Clinical Follow-Up.
- Provider Documentation Incomplete.
- Ready To Sign Encounter.
- Ready For Coding.
- Ready To Claim.
- Ready To Submit.
- Payer Response.
- Denial / Appeal Needed.
- A/R Follow-Up.
- Patient Balance Needed.

Right-pane actions include review registration, modify appointment, patient arrived, verify insurance, check in, send to room, open encounter, sign, open Charge Review, work claim/denial/A/R, complete/cancel clinical task, and remove this card where permitted.

Kanban rules:

- Portal check-in submission should not create duplicate active cards.
- Review Registration can show Patient Arrived only when linked to an appointment.
- Ready To Sign Encounter includes Open Encounter.
- Invalid duplicate states should be prevented.
- Right pane wording should say remove this card.

## Encounter

Use Encounter to:

- Review patient and appointment context.
- Import reviewed portal form content.
- Document rooming/intake and provider notes.
- Save draft work.
- Mark ready to sign.
- Sign.
- Undo-sign or correct/supersede when appropriate.
- Hand signed work to coding.

Encounter save should protect patient context. If patient context is missing, the error should be clear and the workflow should not silently lose the appointment/patient link.

## Clinical Follow-Up

Clinical Follow-Up supports care-plan-lite, order follow-up, result review, procedure readiness, and outpatient blockers.

Use Patient Chart to create follow-up tasks with:

- Task type.
- Category.
- Due date.
- Assignee or provider.
- Patient.
- Practice.
- Encounter context where available.

Kanban shows active Clinical Follow-Up cards. Completed or canceled tasks should drop out of active work.

## Charge Review

Use Charge Review after encounter documentation is signed or ready for coding.

Current capabilities:

- ICD lookup.
- CPT/HCPCS lookup by code.
- CPT/HCPCS lookup by description.
- Contains/all-token matching.
- Multiple result display.
- NCCI checks.
- MUE checks.
- Charge optimization.
- Ready-to-claim workflow.

Searching for office should find office-visit codes when the reference table is populated, even if the description does not start with office.

## Claims And RCM

Billing work includes:

- Claim draft/review.
- Scrub.
- Ready To Submit.
- Mock clearinghouse submission.
- Payer response.
- Payment/ERA review.
- Secondary billing context.
- Denials.
- Appeals.
- A/R follow-up.
- Patient balance.

The platform uses mock payer and clearinghouse infrastructure for proof until production payer connectivity is approved (a vendor/founder-gated MR7 item).

## Staging, UAT, And Evidence

Use Staging and UAT tools for:

- Seeded demo practice data.
- Reference-code seed/promote.
- CPT/HCPCS population.
- Import preview.
- Promote selected data.
- Clear/reset.
- Runtime logs.
- Audit evidence.
- Release evidence.
- Browser/API UAT where credentials are available.

Credentialed runtime UAT requires `UAT_PASSWORD`.

## Admin And Operations

Administrators manage:

- Organizations.
- Practices.
- Users.
- Providers.
- Payers.
- Practice payer setup.
- Settings.
- Clearinghouse setup.
- Reference data.
- Runtime logs.
- Audit logs.
- Staging controls.

Tenant and practice isolation are safety rules. They are not only UI filters.

## Current Release Boundary

The documented standalone clinic workflow (originally proven in the MR2 release) is complete and live. MR6 (wave-1 security + UX pillar + section-R architecture audit) was DELIVERED 2026-06-22; MR7 is the active backlog (security finish, architecture remediation, and the launch/integration items below). Credentialed runtime proof still requires credentials.

Production payer connectivity, real-clinic import/cutover, full enterprise CPOE, e-prescribing, lab/imaging interfaces, surgical scheduling parity, hospital workflow parity, and broad external EHR integration remain outside the current runtime dependency model unless approved later (these are vendor- or founder-gated MR7 rows).

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Verified the workflow content (surfaces, kanban lanes, Medicare/insurance, encounter, charge review, RCM, admin) against current truth; it remains accurate and current.
- Corrected the stale header stamp: replaced "build `3.1.448+build.1245.b035090b56`, deployed 2026-06-05" with the current ~build.2048 live reference plus the `GET /api/health` source-of-truth note; refreshed Review/Last-updated to 2026-06-23.
- Reframed MR2-as-current language: noted MR6 DELIVERED 2026-06-22 / MR7 active; softened the "MR2 uses mock payer..." and "Current Release Boundary" wording to reflect the platform's current release line while preserving substance.
- Flag for founder: live build ~2048 is the verified ceiling from ground truth (M7-73 /api/health probe), not a value confirmed against this doc's own provenance; if a precise live build string is needed, read it from `GET /api/health`.
