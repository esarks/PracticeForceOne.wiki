# PracticeForceOne Partner Event Log Design

Review date: 2026-06-05
Last updated: 2026-06-05

## Purpose

This page defines the partner event log pattern for PracticeForceOne workflows that depend on external systems. The design applies to payer, clearinghouse, pharmacy, lab, imaging, portal, messaging, payment, interoperability, and registry-style integrations.

## Why It Matters

PracticeForceOne must be able to answer:

1. What was sent.
2. What was received.
3. Which patient, claim, appointment, encounter, or task was affected.
4. Whether the event succeeded, failed, retried, or needs human review.
5. Which user or system initiated the event.
6. Whether PHI was handled safely.

## Current MR2 Use

| Workflow | Event-log need |
| --- | --- |
| Portal registration/check-in | Track submitted packets, image evidence, and clinic review state |
| Insurance evidence | Track card uploads, preview/recall, and evidence acceptance |
| Eligibility | Track request, response, coverage status, and financial snapshot |
| Authorization | Track request, response, approval/denial, expiration, and units |
| Claim submission | Track EDI file, acknowledgments, status, and failures |
| ERA/payment | Track remittance import, payment posting, and adjustments |
| Denials/appeals | Track reasoner, appeal draft, human approval, and submission |
| Charge review | Track coding suggestions, charge approval, return, and claim handoff |
| Clinical follow-up | Track task creation, resolution, and cancellation |

## Event Record Shape

| Field | Purpose |
| --- | --- |
| `id` | Event identifier |
| `organization_id` | Tenant scope |
| `practice_id` | Practice scope |
| `partner_type` | Payer, clearinghouse, portal, payment, lab, imaging, pharmacy, messaging, interoperability, registry, or internal |
| `workflow_type` | Eligibility, authorization, claim, remittance, portal evidence, charge review, clinical task, etc. |
| `resource_type` | Patient, insurance, appointment, encounter, claim, denial, payment, document, task |
| `resource_id` | Internal resource id |
| `direction` | Outbound, inbound, callback, internal |
| `status` | Pending, sent, received, succeeded, failed, retried, reviewed |
| `correlation_id` | External or generated trace id |
| `summary` | PHI-safe event summary |
| `payload_ref` | Secure reference to raw payload when retained |
| `created_by` | User/system actor |
| `created_at` | Event timestamp |

## Safety Rules

1. Do not put raw PHI into summary fields.
2. Store raw payloads only when needed and under access controls.
3. Audit all reads of retained PHI-bearing payloads.
4. Make retries explicit and traceable.
5. Keep partner failures visible to the operational workflow.
6. Do not allow partner callback data to overwrite chart data without review when the workflow requires human acceptance.

## MR2 Priority

The highest priority event-log coverage is:

1. Portal evidence upload and recall.
2. Insurance verification and edit/save.
3. Check-in submission and Kanban card update.
4. Encounter sign and charge-review handoff.
5. Charge approval and claim creation.
6. Eligibility, authorization, claim, payment, denial, and statement lifecycle events.

## Implementation Status

This design shipped as part of the MR2/MR3 partner-platform work (MR2 is now delivered/historical). The pattern lives in the database as `external_partner_events` (with companion tables `external_interfaces`, `mock_partner_scenarios`, `external_identifiers`, and `partner_callback_queue`) -- see `ddl/schema/52_practice_ehr_partner_events.sql`. The shipped column set is a superset of the "Event Record Shape" table below (it adds `interface_id`, `adapter_key`, `event_type`, `scenario_key`, `idempotency_key`, `parent_event_id`, request/response summaries, `error_code`/`error_message`, `payload_hash`, `contains_phi`, `requested_at`/`completed_at`). Treat the shape table here as the original design intent; the DDL is authoritative for current field names.

## Related Documents

- [PracticeForceOneWorkflowDescription](<PracticeForceOneWorkflowDescription.md>)
- [PracticeForceOnePracticeEHRCodebaseMap](<PracticeForceOnePracticeEHRCodebaseMap.md>)
- [PracticeForceOneMR2UATEvidenceMatrix](<PracticeForceOneMR2UATEvidenceMatrix.md>)

---

## Review Epilog -- 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as a reference / design-spec doc. Verified the design actually shipped: the pattern is implemented as `external_partner_events` plus companion tables in `ddl/schema/52_practice_ehr_partner_events.sql`, with route/schema code under `util/PracticeEhrPartnerEventSchema.script` and `util/PartnerPlatformRoutes.script`. The three Related-Documents targets all exist in the wiki folder.
- Corrected the three Related-Documents links from bare-name form to relative-markdown form `[Page](<Page.md>)`; added an "Implementation Status" note recording that MR2 is delivered/historical and that the live table shape is a superset of the design table here (DDL is authoritative).
- Left the "Review date" / "Last updated" 2026-06-05 header fields and the original "Event Record Shape" / "MR2 Use / Priority" sections in place as the historical design intent (not re-verified line-by-line); the new Implementation Status note points to the authoritative DDL. No build numbers were asserted in this doc, so none were stamped.
