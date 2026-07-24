# PracticeForceOne Patient Portal

Review date: 2026-06-23
Last updated: 2026-06-23 (release-state header truth-pass; the portal feature/behavior body below was NOT re-verified line-by-line in this pass)

Status: Patient Portal feature/behavior guide. This catalog snapshots the MR2 portal baseline; MR3-MR6 have since shipped (MR6 DELIVERED 2026-06-22) and MR7 is the active backlog. The portal behaviors described here remain the canonical contract.

Related documents:

- [PracticeForceOneFullFeatures.md](PracticeForceOneFullFeatures.md)
- [PracticeForceOneTraining.md](PracticeForceOneTraining.md)
- [PracticeForceOneWorkflowUserGuide.md](PracticeForceOneWorkflowUserGuide.md)

## Purpose

The Patient Portal is the patient-facing PracticeForceOne surface. It is separate from the staff application. It has its own login, its own patient-safe user experience, and carefully scoped portal APIs.

The portal collects patient-submitted information and routes it into staff review. It must not expose staff navigation, internal Kanban, staging tools, admin screens, billing worklists, AI tools, or internal app shell behavior.

## Portal Scope

Current portal capabilities include:

- Patient registration.
- Clinic selection.
- Email confirmation.
- Portal login.
- Appointment-specific check-in.
- Kiosk/iPad code workflow.
- Dynamic Forms rendering.
- Demographics capture.
- Contact capture.
- Medicare capture.
- Primary insurance capture.
- Secondary insurance capture.
- Insurance/card image evidence.
- Medication entry.
- Allergy entry.
- Visit reason and symptom/update capture.
- Consent/contact confirmation.
- Patient-safe help.
- Submitted packet routing to staff review.

## New Patient Registration

New patient registration is a staff-reviewed workflow.

Expected registration flow:

1. Patient opens New Patient Intake.
2. Patient selects the clinic/practice.
3. Patient enters legal name, birth date, email, phone, password, and matching details where available.
4. Patient enters demographics and contact information.
5. Patient enters Medicare, primary insurance, secondary insurance, and card evidence.
6. Patient enters medications and allergies.
7. Patient answers Dynamic Forms registration questions.
8. Portal creates a Portal User, registration evidence, establishment request, and submitted Dynamic Forms document.
9. Portal does not silently create an authoritative Patient Chart.
10. Staff reviews the registration from Portal Users.
11. Staff creates a new Patient Chart or links an existing chart.

Email confirmation proves email control. It does not bypass clinic review.

## Portal Check-In

Portal check-in is appointment-specific where possible.

Current check-in flow:

1. Patient logs in or uses an appointment/kiosk code.
2. Patient confirms identity.
3. Patient reviews or enters visit reason and symptoms.
4. Patient reviews Medicare, primary insurance, and secondary insurance.
5. Patient uploads or confirms card images where needed.
6. Patient enters medication updates.
7. Patient enters allergy updates.
8. Patient answers Dynamic Forms check-in questions.
9. Patient submits the packet.
10. PracticeForceOne routes the packet to staff review without creating duplicate active Kanban cards.

## Medicare And Insurance

Patient-facing Medicare copy must say:

> Your 11-character MBI - printed on your card.

Portal insurance capture supports:

- Medicare ID.
- Medicare card image.
- Primary payer.
- Primary member ID.
- Primary group.
- Primary subscriber information.
- Secondary payer.
- Secondary member ID.
- Secondary group.
- Secondary subscriber information.
- Card image evidence.

Portal-submitted payer values are evidence until staff review. Staff can map unknown payers through the Other/payer creation workflow.

## Medication Entry

Patient-facing medication instructions must say:

> Search for one medicine, enter dosage and frequency, then add it to your list by clicking Add medication. Add medication will not be enabled until you enter the Medication information.

Medication behavior:

- Search supports code, name, synonym, and description where available.
- Search uses contains and all-token matching.
- Multiple matches should be shown when multiple medications match.
- Add Medication remains disabled until medication information is entered.
- Patients enter dosage and frequency.
- Medication rows remain patient-submitted evidence until reviewed.
- Staff can promote medication rows into Patient Chart medication history with duplicate protection.

## Dynamic Forms

Dynamic Forms are the canonical form model for portal submissions.

Dynamic Forms support:

- New Patient Intake.
- Pre-Appointment Check-In.
- Consent/contact confirmation.
- Specialty or screening questions where configured.
- Submitted form evidence in Portal Users.
- Submitted form evidence in Patient Chart.
- Encounter import after staff/provider review.

Submitted forms are immutable evidence. Staff review or import actions create downstream clinical or operational use.

## Staff Review

Portal submissions flow to staff through:

- Portal Users.
- Patient Chart.
- Kanban.
- Encounter, when imported into documentation.

Staff should be able to see:

- Patient identity.
- Clinic/practice.
- Email confirmation state.
- Registration status.
- Establishment request.
- Medicare details.
- Primary insurance.
- Secondary insurance.
- Card image evidence.
- Medication rows.
- Allergy rows.
- Dynamic Forms answers.
- Chart link/create status.

## Kanban Rules

Portal work interacts with Kanban through source records.

Rules:

- Registration creates Review Registration work.
- Check-in creates review work tied to the appointment/patient source record.
- Check-in submission should not create duplicate active cards.
- Review Registration can show Patient Arrived only when appointment-linked.
- A registration without appointment context should guide staff to Modify Appointment or schedule/link first.
- Portal evidence should remain visible until reviewed.

## Patient Chart Rules

Patient Chart should show portal evidence after chart creation or linking:

- Portal forms.
- Portal check-ins.
- Medicare evidence.
- Primary/secondary insurance evidence.
- Card images.
- Medication evidence.
- Allergies and other submitted intake data.

Portal Insurance Evidence should not duplicate the same packet multiple times.

## Security And Access Rules

- Patient credentials are separate from staff credentials.
- Portal tokens must not grant staff API access.
- Staff tokens must not be treated as patient portal sessions.
- Patients should see only their own allowed data and authorized dependent data.
- The portal should not expose staging, admin, staff Kanban, billing worklists, or internal tools.
- Submitted files/images need size, type, and storage controls.
- Portal actions must be auditable.

## Evidence Boundary

Current non-credentialed evidence covers portal registration, chart/insurance workflow, card image evidence, medication entry, check-in review, duplicate-card prevention, and staff review routing. Credentialed browser/API UAT still requires `UAT_PASSWORD`.

---

## Review Epilog -- 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as a reference doc (patient-portal feature/behavior guide; largely evergreen). The described portal contract (registration, check-in, Dynamic Forms, evidence boundary, security/access rules, Kanban/Patient-Chart rules) was not contradicted by current ground truth and remains the canonical portal behavior.
- Corrected the stale header: refreshed Review date / Last updated from 2026-06-05 to 2026-06-23, and reframed the "delivered up to and including MR2" status line to note the doc snapshots the MR2 portal baseline while MR3-MR6 have shipped (MR6 DELIVERED 2026-06-22) and MR7 is the active backlog. Body left as the MR2-baseline contract (not re-verified line-by-line this pass).
- Related-document links already use relative [Page](Page.md) form (no [[wikilinks]] to fix). `UAT_PASSWORD` credentialed-UAT note left as-is (still accurate).
- FLAG for founder: the portal self-registration deploy gate is currently RED 196/197 due to TEST-DATA drift (the fixed uat-portal-fixed account drifted to DB status active), NOT a code regression; live prod is safe. Not reflected in this behavior doc, but worth noting given this doc covers portal self-registration.
