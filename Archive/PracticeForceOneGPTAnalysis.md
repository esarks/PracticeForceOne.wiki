# PracticeForceOne Independent Architecture Assessment

Created: 2026-06-05

## Context Reviewed

This assessment uses the broader PracticeForceOne wiki context, not only the MR3 and Dashboard proposals.

Most relevant documents reviewed:

- `PracticeForceOne.md`
- `PracticeForceOneFullFeatures.md`
- `PracticeForceOneWorkflow.md`
- `PracticeForceOneWorkflowInventory.md`
- `PracticeForceOneKanban.md`
- `PracticeForceOneDashboard.md`
- `PracticeForceOneMR3.md`
- `PracticeForceOneMR3Plan.md`
- `PracticeForceOneAI.md`
- `PracticeForceOneLegal.md`
- `PracticeForceOneFounderRoadmap.md`

The common thread across the wiki is clear: PracticeForceOne is no longer just an RCM application, and it is not only becoming a conventional EHR. It is being shaped into a standalone ambulatory operating platform that runs the daily patient-to-payment workflow.

## Executive Assessment

The strongest strategic direction for PracticeForceOne is to become the **operational control plane for an independent medical practice**.

That means the product's center of gravity should not be "more screens" or "more EHR features." The center of gravity should be the workflow layer that knows:

- what work exists
- where it came from
- who owns it
- what state it is in
- what is blocking it
- what changed
- what needs action next
- what safely can be automated

The MR3 plan has the right visible features: Autopilot, Quick Schedule, automated Kanban, notifications, risk rails, denial scoring, reports, and deeper clinical maturity. But those features become much more powerful if they are consumers of one shared operational event platform.

My revised assessment: **the Dashboard/Event Platform proposal should be elevated into a core MR3 foundation, but it should be implemented narrowly and rigorously.**

The broad idea is right. The danger is overbuilding it or treating a generic event table as if it automatically creates defensibility.

## What PracticeForceOne Already Is

The full wiki describes a coherent operating model:

```text
portal registration
-> portal review
-> patient chart
-> scheduling
-> Kanban day board
-> arrival/check-in
-> rooming/intake
-> encounter
-> signature
-> charge review
-> claim
-> payer response
-> payment, denial, A/R, or patient balance
```

The modules are not the product by themselves. The workflow is the product.

Current pillars already documented in the wiki include:

- Portal registration and check-in.
- Portal Users review.
- Patient Chart.
- Calendar and provider availability.
- Source-record Kanban.
- Encounter documentation.
- Charge Review.
- Claims, EDI/mock clearinghouse, payments, denials, A/R, and patient balance.
- Clinical follow-up and care-plan-lite.
- Staging, UAT evidence, audit, help, training, and administration.

That is why the event layer matters. A product this broad cannot stay dependable if every surface invents its own state, counters, and workflow memory.

## The Strategic Opportunity

The opportunity is not "build another dashboard."

The opportunity is to create a **trusted operational memory** of the practice.

Examples:

- A patient submitted registration.
- Staff reviewed it.
- A chart was created or linked.
- An appointment was scheduled.
- The patient arrived.
- Insurance was verified.
- Intake was completed.
- The encounter was signed.
- Charge Review approved coding.
- The claim was submitted.
- The payer responded.
- A denial was received.
- An appeal was drafted.
- A payment was posted.
- The Kanban card moved.
- An Autopilot plan was proposed.
- A human accepted, edited, rejected, or reversed it.

That memory is what lets PracticeForceOne answer operational questions without a project:

- What happened?
- Why is this card here?
- What changed since yesterday?
- What work is stuck?
- What is aging?
- Who owns the next action?
- Which step causes denials?
- Which actions actually close work?
- Which automation is safe?

This is the difference between an application with features and a platform with operating intelligence.

## The Current Gap

Build #1250 shipped `source_record_events`. That is valuable. It proves the team has started building event infrastructure.

But the current foundation is narrower than the full Dashboard/Event Platform proposal.

`source_record_events` is a workflow-event foundation.

The Dashboard proposal points toward a universal operational event journal.

Those are related, but not the same.

The risk is that MR3 Wave 1 proceeds with several event consumers before the shared event model is fully defined:

- Kanban automation
- notifications
- dashboard widgets
- Autopilot Command Deck
- denial scoring
- no-lost-work monitoring
- RCM reports

If those consumers read from different event-like sources, the platform will drift before it matures.

## The Decision I Would Make

Add this MR3 foundation item:

```text
F0.0 Universal operational event platform
```

This should sit above F0.1. It does not discard `source_record_events`; it either absorbs it, bridges it, or evolves it into the broader model.

Minimum first version:

- `system_events`
- monotonic `event_seq`
- `event_time`
- `org_id`
- `practice_id`
- `actor_user_id`
- `actor_role`
- `event_type`
- `event_category`
- `source_type`
- `source_id`
- optional `patient_id`
- `correlation_id`
- `success`
- `severity`
- PHI-safe `summary`
- scrubbed `metadata`
- shared `emitEvent(...)`
- event taxonomy registry

This should be written into the MR3 coordination plan, not left only in the Dashboard document.

## The Part I Would Push Back On

I would not start by auto-emitting every generated CRUD create/update/delete as a first-class operational event.

The Dashboard proposal's "everything is an event" principle is directionally useful, but dangerous if implemented literally too early.

Every table write is not equally meaningful. Some writes are internal mechanics. Some are retries. Some are partial saves. Some are technical noise. If all of that is mixed into the same stream as `claim.submitted` or `encounter.signed`, the system will drown its own signal.

Start with business events. Add CRUD events later as lower-tier telemetry.

## Event Tiers

### Tier 1: Business Events

These are product events. They drive the visible workflow.

Examples:

- `portal.registration.submitted`
- `portal.registration.reviewed`
- `portal.checkin.submitted`
- `chart.created`
- `chart.reviewed`
- `appointment.created`
- `patient.arrived`
- `insurance.verified`
- `intake.completed`
- `encounter.signed`
- `charge.approved`
- `claim.submitted`
- `denial.received`
- `payment.posted`
- `kanban.card.promoted`
- `notification.created`
- `autopilot.plan.created`
- `autopilot.executed`

These should be stable, governed, tenant-scoped, and tested.

### Tier 2: Compliance And Security Events

These matter, but they are not the same as business events.

Examples:

- `auth.login`
- `auth.failed`
- `phi.accessed`
- `break_glass.used`
- `user.role_changed`
- `mfa.enrolled`

The HIPAA audit log should remain compliance-grade. Do not casually replace `audit_log` with dashboard events. If useful, mirror selected audit events into `system_events`, but keep the compliance boundary explicit.

### Tier 3: Data-Change Events

These are useful for reconstruction and troubleshooting, but they are noisy.

Examples:

- `patient.updated`
- `insurance.updated`
- `claim_line.updated`
- `rule.updated`

These should start as record-level events. Field-level tracking should wait for a specific use case and a retention policy.

## How This Applies Across The Product

### Portal And Portal Users

Portal work is currently evidence-driven. The event model should preserve that distinction.

Important events:

- `portal.registration.submitted`
- `portal.registration.reviewed`
- `portal.checkin.submitted`
- `portal.checkin.reviewed`
- `portal.evidence.promoted`
- `chart.created`
- `chart.linked`

These events let the system prove that patient-submitted data stayed evidence until staff acted on it.

### Patient Chart

Patient Chart is the long-lived clinical and operational workspace.

Important events:

- `chart.reviewed`
- `insurance.added`
- `insurance.verified`
- `medication.entered`
- `medication.reconciled`
- `clinical_task.created`
- `clinical_task.completed`

These events let the chart support operational questions, not just display data.

### Calendar And Scheduling

The wiki is explicit that scheduling does not imply arrival, and arrival does not imply rooming.

Important events:

- `appointment.created`
- `appointment.updated`
- `appointment.cancelled`
- `appointment.rescheduled`
- `patient.arrived`
- `waitlist.offer_sent`
- `waitlist.filled`

The event platform should enforce those boundaries rather than blur them.

### Kanban

Kanban is the daily command center, but it must not become a separate truth.

Important events:

- `kanban.card.created`
- `kanban.card.promoted`
- `kanban.card.blocked`
- `kanban.card.unblocked`
- `kanban.card.assigned`
- `kanban.review.recorded`

A user should be able to ask why a card is in a lane and get an event-backed answer.

### Encounter And Charge Review

This is the clinical-to-billing bridge. It is one of the most important areas to instrument.

Important events:

- `encounter.created`
- `rooming.started`
- `intake.completed`
- `encounter.ready_to_sign`
- `encounter.signed`
- `encounter.undo_signed`
- `charge_review.created`
- `charge.approved`
- `claim.created`

This is how PracticeForceOne proves no signed visit silently loses charge work.

### Claims, Payments, Denials, And A/R

The RCM docs are already deep. The problem to solve is consistency: reports, AI, Kanban, and dashboard counts should agree.

Important events:

- `claim.scrubbed`
- `claim.submitted`
- `edi.837.transmitted`
- `edi.999.received`
- `edi.277ca.received`
- `edi.835.received`
- `payment.posted`
- `denial.received`
- `appeal.drafted`
- `appeal.submitted`
- `ar.followup.created`
- `patient_balance.created`

These are the events that create revenue-cycle intelligence.

### AI And Autopilot

The AI wiki is correctly cautious: AI helps, but it should not replace human judgment in billing or clinical decisions.

The event platform should make AI accountable.

Important events:

- `ai.denial_score.generated`
- `ai.appeal.generated`
- `ai.coding.suggested`
- `autopilot.plan.created`
- `autopilot.confirmed`
- `autopilot.executed`
- `autopilot.reverted`
- `human.override.recorded`

The value is not just that AI runs. The value is knowing whether the human accepted it, changed it, or rejected it.

### Legal, Audit, And Security

The Legal document changes the architecture bar. PracticeForceOne is a Business Associate when real PHI is involved. That means the event platform must be PHI-light and permission-aware from the start.

Recommended boundary:

- `audit_log` remains compliance-grade.
- `system_events` is the operational event stream.
- selected audit events may be mirrored into `system_events`.
- event drill-down into PHI emits an audit event.
- event summaries must be scrubbed and not treated as free text.

### Staging, Demo, And UAT

Staging and UAT should not be afterthoughts.

Seeded demo data should produce seeded/backfilled events so the dashboard has realistic history. UAT should verify not only screen behavior, but also critical event emission and tenant scope.

That gives demos a believable operating history instead of an empty dashboard.

## Competitive Assessment

The fear that a competitor could build something similar is realistic.

A competitor can copy:

- a dashboard
- a Kanban board
- a scheduling shortcut
- an AI appeal generator
- an RCM report
- a patient portal flow

The harder thing to copy is a working operating model that has accumulated real workflow memory across patient access, clinical work, billing, denial resolution, and staff behavior.

But that moat does not exist yet.

Right now, PracticeForceOne has a strong product direction and the beginning of the architecture. The durable advantage comes only after:

- users rely on the board daily
- event names are stable
- counts are trusted
- source-record traceability is exact
- workflows do not create duplicate or invalid states
- AI suggestions are grounded in real outcomes
- automations prove they do not skip safety steps
- operational history accumulates over time

The moat is not "we have events."

The moat is:

> PracticeForceOne knows how this practice runs, where work gets stuck, what fixes it, and how to safely move it forward.

That takes execution and real use.

## Founder Roadmap Alignment

The Founder Roadmap says the priority is to prove the full patient-to-payment workflow in a real ambulatory operating day, then sell workflow control and revenue impact.

The event platform directly supports that priority.

It should answer:

- Did portal submission create the right clinic work?
- Did staff review the evidence?
- Did the chart get created or linked?
- Did the appointment enter the correct lane?
- Did arrival happen without implying rooming?
- Did intake complete before provider work?
- Did signature create coding work?
- Did charge review create claim work?
- Did payer response create the right follow-up?
- Did the denial get routed?
- Did payment or appeal close the loop?

If the event platform cannot answer those questions, it is not worth building yet.

## What To Build First

Do not build the whole Dashboard vision first.

The first event-platform slice should prove four things:

1. Business events can be emitted consistently.
2. Events are tenant-scoped and PHI-safe.
3. Counts can be trusted.
4. At least two real consumers use the same stream.

Recommended first consumers:

- Dashboard counters.
- Kanban automation.
- Notifications.
- Autopilot plan previews.

If those consumers read different event sources, the architecture is already drifting.

## Recommended First Event Registry

Start with a small high-value set:

```text
portal.registration.submitted
portal.registration.reviewed
portal.checkin.submitted
portal.checkin.reviewed
chart.created
chart.linked
appointment.created
appointment.cancelled
patient.arrived
insurance.verified
intake.completed
encounter.created
encounter.signed
claim.created
claim.scrubbed
claim.submitted
edi.837.transmitted
edi.835.received
denial.received
payment.posted
kanban.card.created
kanban.card.promoted
kanban.card.blocked
notification.created
notification.read
autopilot.plan.created
autopilot.executed
```

This is enough to prove the architecture without drowning in CRUD noise.

## Documentation Changes I Would Make

To align the full wiki, I would update the planning docs in this order:

1. Add `F0.0 Universal operational event platform` to `PracticeForceOneMR3Plan.md`.
2. Update `PracticeForceOneDashboard.md` so Dashboard is clearly a consumer of `system_events`, not the owner of the event architecture.
3. Add a dedicated `PracticeForceOneEventPlatform.md` with schema, taxonomy, tiering, PHI policy, and first event registry.
4. Link that event-platform doc from `PracticeForceOneKanban.md`, `PracticeForceOneWorkflowInventory.md`, `PracticeForceOneAI.md`, and `PracticeForceOneMR3Plan.md`.
5. Update `PracticeForceOneWorkflowInventory.md` with the first critical event types for each workflow family.
6. Update `PracticeForceOneAI.md` to specify that AI and Autopilot learning events require human-review audit trails and PHI-safe governance.
7. Update `PracticeForceOneLegal.md` only after counsel confirms the audit/event relationship.

The goal is to prevent each document from inventing a slightly different event model.

## Final Judgment

The full PracticeForceOne wiki strengthens the case for the event platform.

PracticeForceOne is already broad enough that it needs a shared operational memory. Without that, MR3 will become a collection of powerful but disconnected features. With it, MR3 can become a coherent operating layer.

The truthful path is:

- promote `system_events` into MR3 foundation
- start with Tier 1 business events
- preserve `audit_log` for compliance
- avoid broad CRUD event capture until the business stream is trusted
- make Dashboard, Kanban, Notifications, and Autopilot consume the same stream
- validate counts, tenant scope, PHI safety, and source-record traceability aggressively

If PracticeForceOne does this well, it has a credible path to becoming more than an EHR or RCM tool. It can become the operating layer of the independent practice.

If it does this poorly, it will have an event table, a configurable dashboard, some impressive demos, and no durable advantage.

That is the real fork in the road.

---

## Review Epilog -- 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: CURRENT.

- Verified this is a point-in-time independent architecture assessment (Created 2026-06-05). It is narrative/recommendation content and is intentionally preserved as written -- no prose edits made.
- Verified against current truth that several of its recommendations have since been adopted: `system_events` is now built (no longer just a Dashboard proposal), Dashboard "Appendix A" is COMPLETE with the invariant deploy-gate GREEN (tile counts == kanban card counts, live build ~2015), and the platform runs on Google Cloud Run + Cloud SQL (us-central1), deployed via hermetic Cloud Build. Both `source_record_events` and `system_events` confirmed present in jac2024/app/com/claimsprocessing.
- Context note for the reader: MR3 is historical/delivered; MR6 was DELIVERED 2026-06-22 and MR7 is the active backlog. The "build #1250" reference is historical and reflects the as-of-2026-06-05 state; live prod build is now ~2048. A known open caveat from this assessment still holds: dashboard automation widgets are served from per-instance, deploy-resetting in-memory counters (persist-to-system_events is the fix path).
