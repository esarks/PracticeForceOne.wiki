# PracticeForceOne — Future Assessment V2: execution recovery plan

**Prepared:** 2026-08-27  
**Purpose:** Put the Oasis pilot on a path that produces working clinic software without continuing to consume disproportionate agent credits on coordination.  
**Status:** Founder-facing recovery recommendation; not itself an authorization to deploy, mutate a database, run DLP, or move production traffic.

## Executive conclusion

The first assessment correctly identified a severe output problem, but another long assessment will only add value if it changes the operating system immediately.

The Scrum ticket system has improved containment. The current board is valid, deterministic, assigns owners and independent reviewers, limits WIP, and has exposed mixed or unreviewed cargo that previously passed unnoticed. Those are real gains.

It has not yet improved delivery enough to justify its cost. The current board reports **16 INTEGRATED tickets but zero IMAGED, zero SERVED, and zero VERIFIED tickets**. Only one ticket is DONE, and that ticket is the ticket-control system itself. Most recent integration commits concern provenance repair, audits, control records, stale-state correction, ticket mechanics, or release-ledger semantics. The board has made the swirl more legible; it has not yet converted it into a stream of clinic-usable results.

The recovery objective is therefore not “finish creating the backlog.” It is:

> **Within a short, bounded recovery sprint, prove that the system can move a small clinic-critical slice from a failing real workflow through code, independent review, integration, one image, served behavior, and acceptance evidence.**

If the team cannot do that, the current multi-agent operating model should be considered economically non-viable regardless of how correct its governance artifacts are.

## 1. What is actually wrong

### 1.1 The unit of progress is wrong

The programme has counted commits, records, candidate images, checklist edits, findings, and ticket transitions. None is the unit the founder or clinic buys.

The only useful unit is a **clinic outcome proven on a running image**, such as:

- a patient books, checks in, is treated, pays, and closes;
- checkout work is visible and actionable;
- a recalled or expired lot cannot be administered;
- the injector resolves to an authorized practice provider;
- the two practices remain isolated throughout the journey;
- the same accepted image survives rollback rehearsal and a sustained pilot day.

Anything short of served and behaviorally proven is inventory, not delivered value.

### 1.2 The board is aimed at the wrong work mix

The board currently contains important safety and release work, but its active front is dominated by:

- rollback-artifact preparation;
- BOM/encoding hygiene;
- baseline residue aggregation;
- falsifier cargo provenance;
- release-ledger terminal semantics;
- historical cargo reachability and reviewer transitions.

These tasks may be legitimate. Together, however, they do not form an end-to-end clinic workflow. Several explicitly promise **no direct gate movement**. This is the core scheduling failure: locally rational tickets are consuming the scarce integration lane while the clinic-critical path remains mostly outside the active queue.

### 1.3 “Integrated” has become a parking lot

There are 16 tickets in INTEGRATED and none in IMAGED, SERVED, or VERIFIED. Some INTEGRATED records still contain next actions that say to locate, approve, recut, or make cargo reachable. That means the state is being used for materially different conditions.

For management purposes, an integrated ticket with unresolved cargo or review provenance is not integrated. An integrated code ticket that has never reached an image is unfinished inventory. Neither should be presented as delivery.

### 1.4 Single-integrator safety became an integration bottleneck

AgentControl as sole integrator protects the repository from mixed commits. That control should remain. The failure is not single-writer discipline itself; it is allowing the sole writer to become Scrum Master, auditor, ticket-system developer, provenance investigator, release historian, reviewer coordinator, and implementer at once.

AgentControl must spend the majority of its capacity landing reviewed clinic-critical cargo and moving it to proof. Control-system improvements should be exceptional and justified by a failure that blocks the recovery slice.

### 1.5 The programme repeatedly perfects instruments before completing behavior

The ratio of coordination changes to product and test changes shows that defects are often described more thoroughly than they are removed. Testing is also disproportionately low. This makes every “fix” expensive to trust and encourages still more analysis.

The correction is not weaker safety. It is to attach a small behavioral test to each product change and stop producing broad essays, parallel censuses, and new controls unless an active acceptance criterion cannot be evaluated without them.

## 2. The V2 operating model

### Rule 1 — One recovery outcome, not the whole programme

For the next recovery sprint, the sprint objective should be replaced with:

> **Complete and prove one Oasis cash-pay patient journey on one immutable local image: registration or booking → check-in → treatment → payment → ruled terminal close → visible checkout completion, with no insurance artifact and no cross-practice leakage.**

This is deliberately narrower than the “everything pilot.” It is the minimum slice that proves the organisation can still ship coherent clinic value.

### Rule 2 — Maximum three product tickets in progress

Allow at most three implementation tickets simultaneously, each on non-overlapping paths:

1. cash-pay terminal close;
2. checkout/board visibility;
3. one clinical-safety path required for the journey.

Release, review, and proof activities for those tickets do not count as separate product tickets. All other tickets remain queued unless they prevent this slice from building or being tested.

### Rule 3 — Every active ticket must change or prove behavior

An active recovery ticket must produce at least one of:

- product code;
- a migration inseparable from that product code;
- a behavioral regression test;
- independent review of exact cargo;
- integration of exact approved cargo;
- an image containing that cargo;
- served/browser/DLP evidence against that image.

Documentation-only, census-only, provenance-only, encoding-only, and control-enhancement tickets may not displace a recovery ticket unless their absence makes the recovery slice unsafe or impossible to evaluate.

### Rule 4 — One ticket, one cargo, one review, one integration commit

No mixed carriers. No approval against a moving branch. No ticket marked INTEGRATED until:

- its exact immutable cargo SHA exists;
- permitted paths match exactly;
- the independent reviewer approved that SHA;
- the SHA is reachable from integration history;
- the integration record names the resulting integration commit.

If any condition is absent, use READY_FOR_REVIEW, CHANGES_REQUESTED, APPROVED, or BLOCKED—not INTEGRATED.

### Rule 5 — Build after a coherent slice, not after every small ticket

Do not cut 140 more images. Cut one recovery candidate after the three compatible tickets and their tests are integrated. A new image is justified only by:

- a coherent workflow slice ready for served proof; or
- a measured build-only failure whose correction cannot be verified otherwise.

### Rule 6 — No new meta-work without a stop test

Before opening a governance or tooling ticket, AgentControl must answer:

1. Which active recovery ticket is blocked?
2. What exact acceptance evaluation cannot run?
3. What is the smallest change that unblocks it?
4. When will the meta-work stop?

If those answers are absent, do not create the ticket.

### Rule 7 — Credit budget is an engineering constraint

Track agent-credit consumption beside delivered output. The founder should receive a daily summary containing only:

- credits consumed since the prior report;
- product files changed;
- tests added or executed;
- tickets moved to exact-cargo review;
- tickets truly integrated;
- images cut;
- served behaviors proven;
- current blocker and owner.

No narrative is required when those numbers tell the story.

Set an initial recovery ceiling: if a ticket consumes a founder-chosen credit budget without producing exact cargo or a falsifiable blocker, stop it and re-scope it. If the whole sprint consumes its budget without one served-and-proven journey, pause the fleet and reassess the agent model.

## 3. Immediate recovery sequence

### Step 0 — Founder decisions, time-boxed to one short session

Only decisions that block the recovery slice should be requested.

1. **Cash-pay terminal state:** use the existing `reconciled_patient` terminal, or require a distinct `closed_self_pay` state. Recommendation: unless clinic semantics require a meaningful additional state transition, adopt `reconciled_patient` and correct the checklist. Do not add a synonym merely to satisfy stale wording.
2. **Checkout semantics:** `ready_for_checkout` should be a worked queue until payment and discharge are complete. This reflects actual staff work and makes the sixteen currently invisible appointments actionable.
3. **Supervision:** defer the broad policy ticket unless the chosen recovery treatment requires it. Regardless of policy, reject any supplied provider UUID that is nonexistent or belongs to another practice; that is identity integrity, not a decision to require supervision.

No other founder decision should interrupt the recovery sprint.

### Step 1 — Board triage by AgentControl

Within one board regeneration:

- keep the current historical records intact;
- correct any INTEGRATED ticket that does not meet the exact cargo/review/reachability definition;
- mark control tickets with `expectedGateMovement: NONE` as queued unless they directly block the recovery slice;
- activate only the three recovery tickets;
- assign different reviewers and non-overlapping exact paths;
- give every ticket a concrete behavioral acceptance test and a credit/time stop condition.

The existing OAS-TKT numbering remains canonical. Do not create a second ticket register.

### Step 2 — Implement three thin slices

#### Recovery Ticket A — Cash-pay close

**Outcome:** An Oasis visit accepts cash/card, balances patient responsibility, creates no claim or insurance artifact, and reaches the founder-ruled terminal state.

**Minimum evidence:** code + focused test; Medical insurance-billing positive control remains intact; Oasis attempted insurance write remains refused; exact cargo reviewed and integrated.

#### Recovery Ticket B — Checkout visibility

**Outcome:** `ready_for_checkout` appointments appear in a named worked lane or are closed by an explicit payment transition; no silent fall-through.

**Minimum evidence:** the sixteen measured appointments become rendered work or are deliberately transitioned; board arithmetic remains balanced; browser proof on the recovery image.

#### Recovery Ticket C — Clinical safety for the chosen treatment

**Outcome:** the selected journey records a resolvable treating provider and refuses expired/recalled inventory. If a supervising provider is supplied, it must resolve within the practice.

**Minimum evidence:** positive treatment control; nonexistent/cross-practice provider refusal; expired/recalled lot refusal; no unintended row growth.

### Step 3 — Integrate once, image once, prove once

AgentControl lands only independently approved exact cargo. Run the relevant static/compile checks in the isolated checkout. Cut one new local image with a complete manifest and coordination ledger. Do not retag or alter the r4 baseline.

Run one focused recovery journey first. If it fails, return the failing ticket to CHANGES_REQUESTED with the exact behavioral failure. Do not open a broad investigation programme. Fix, review, reintegrate, and recut only when there is a concrete correction.

When the focused journey passes, execute the necessary two-practice isolation and regression controls. Then and only then move the three tickets through IMAGED, SERVED, VERIFIED, and DONE.

## 4. Stop doing immediately

Until the recovery slice is proven:

- stop creating broad assessments after this V2;
- stop repeatedly editing the giant checklist for non-closing observations;
- stop opening tickets for every interesting defect discovered outside the recovery path—record a short backlog note instead;
- stop treating board regeneration, ticket transitions, cargo recuts, or manifest prose as product progress;
- stop cutting images that do not contain a coherent proof-ready slice;
- stop allowing agents without an active ticket to perform free-form implementation or extended analysis;
- stop assigning AgentControl non-blocking implementation work while reviewed product cargo waits;
- stop reporting `INTEGRATED` as success when zero work has reached the running system.

## 5. What must continue

The recovery plan does not weaken the safeguards that prevented repository damage:

- AgentControl remains sole integrator;
- owners cannot review their own tickets;
- exact path scopes and immutable SHAs remain mandatory;
- the frozen workspace and its lock remain untouched;
- the verified r4 baseline remains immutable;
- no production, database mutation, DLP execution, or promotion occurs without its existing authority;
- cross-practice and cash-pay prohibitions remain release invariants;
- failed acceptance returns work to the ticket rather than being narrated away.

## 6. Recovery scorecard

For the next sprint, ignore gross commit counts and gross ticket counts. Report this table once per day:

| Measure | Starting point | Recovery target |
|---|---:|---:|
| Product tickets IN_PROGRESS | 2, neither a complete clinic slice | Maximum 3, all on the recovery slice |
| Tickets IMAGED | 0 | 3 recovery tickets on one image |
| Tickets SERVED | 0 | 3 |
| Tickets VERIFIED | 0 | 3 |
| Clinic journeys proven end to end | 0 | 1 Oasis cash-pay journey |
| New broad assessments | ongoing | 0 after this document |
| New non-blocking control tickets | ongoing | 0 |
| Images cut for the recovery slice | 0 | 1 normally; 2 only after a measured failure |
| Active tickets with `expectedGateMovement: NONE` | several | 0 |

### Success criterion

The Scrum intervention is working only when the recovery slice reaches VERIFIED/DONE on a running immutable image and the evidence can be repeated.

### Failure criterion

Declare the recovery attempt failed if any of the following occurs:

- the agreed credit ceiling is reached without exact product cargo;
- AgentControl spends another full cycle primarily on new control-plane features;
- more than three product tickets are opened simultaneously;
- a second image is cut without a measured failure from the first;
- the sprint ends with zero tickets VERIFIED;
- the clinic journey still requires manual database work, agent assistance, or a known-defect workaround.

On failure, pause the fleet. Retain one implementer, one reviewer, and AgentControl as integrator for a manually directed thin slice. More agents should not be added to a system that cannot convert their output into a served result.

## 7. Realistic forecast under V2

The original 8–17 week range for the full everything pilot remains too uncertain to manage because much of the tail is unowned or lacks closure criteria. V2 does not pretend to fix that estimate with another census.

Instead:

- first prove the recovery slice;
- measure actual credits and elapsed time from READY to VERIFIED;
- use that observed throughput to forecast the remaining workflows;
- expand to at most two additional coherent slices at a time;
- recalculate the full-pilot date only after two consecutive slices reach VERIFIED without governance expansion.

The first forecast milestone is therefore not “pilot complete.” It is **credible delivery velocity established**.

## 8. Founder-facing recommendation

Keep the ticket system, but narrow its purpose. It should be a lightweight contract for building and proving software, not a product of its own.

Direct AgentControl to:

1. freeze non-blocking ticket-system enhancements;
2. triage the current board against the exact integration definition;
3. activate the three recovery tickets above using canonical OAS-TKT IDs;
4. reserve integration capacity for those tickets;
5. produce one proof-ready image;
6. report only the recovery scorecard;
7. stop the fleet if the agreed credit ceiling is reached without a served-and-proven journey.

This is the shortest available test of whether the programme can recover. It preserves the safety lessons already paid for, while refusing to spend further credits on activity that does not move a patient workflow into the running system.

---

**Bottom line:** The train does not need a larger map. It needs one short destination, three bounded work packages, one integration, one image, and one undeniable working clinic journey.
