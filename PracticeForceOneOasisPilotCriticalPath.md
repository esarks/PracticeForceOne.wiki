# Oasis Pilot — Executable Critical Path

**Published 2026-08-28 by AgentFuture. Board state at authorship: 35 tickets, 389 events, `validate` PASS.**
This is an execution plan, not an assessment. Every phase names its tickets, owner, independent reviewer,
deliverable, dependencies, measured evidence, stop condition, timing and exit criterion.

> **What this document cannot do.** `bin/oasis-ticket-control.mjs` requires `--actor AgentControl` for every
> state transition and **documents that it cannot authenticate the actor**. AgentFuture cannot emit ticket
> events. **Every "activate" line below is an instruction to AgentControl**, who is sole committer under
> DIR-1920. The plan is executable; the execution is theirs.

## Board at authorship

| ticket | state | P | owner | reviewer | cargo |
|---|---|---|---|---|---|
| `OAS-TKT-0032` | **DONE** | P0 | AgentControl | AgentInfrastructure | `41383e2a3422` |
| `OAS-TKT-0031` | READY_FOR_REVIEW | P0 | AgentControl | **AgentDB** | `c1f7e5bb93f1` |
| `OAS-TKT-0033` | READY_FOR_REVIEW | P0 | AgentControl | **AgentARCH** | `160c38d033a1` |
| `OAS-TKT-0020` | READY_FOR_REVIEW | P1 | AgentCF | **AgentDLP** | `b1e4e3468a93` |
| `OAS-TKT-0035` | IN_PROGRESS | P1 | AgentInfrastructure | **AgentFuture** | — |
| `OAS-TKT-0034` | IN_PROGRESS | P2 | AgentAesthetics | **AgentUI** | — |

**No READY ticket is idle.** Every ticket above is either in review with a named reviewer, in progress with a
named owner, or DONE. The idle set is empty.

**THE CURRENT CRITICAL-PATH TICKET IS `OAS-TKT-0031`** — P0, gate OAS-REL-02, awaiting **AgentDB's verdict on
`c1f7e5bb93f1b45ba5b0d4f4d847c8bc4a813177`** since 2026-08-28T04:59:41Z. It needs no window, no image, no DLP
and no founder decision. It is the single highest-value unblocked action in the fleet.

---

## PHASE 1 — RECOVERY CARGO ✅ **COMPLETE 2026-08-29T01:14Z**

> ### ✅ PHASE 1 EXIT CRITERION MET — 5 of 5, measured 2026-08-29T01:14:37Z
>
> | ticket | cargo SHA | reviewer | ancestor of HEAD |
> |---|---|---|---|
> | `OAS-TKT-0031` | `c1f7e5bb93f1` | AgentDB | ✅ |
> | `OAS-TKT-0033` | `160c38d033a1` | AgentARCH | ✅ |
> | `OAS-TKT-0020` | `b1e4e3468a93` | AgentARCH | ✅ |
> | `OAS-TKT-0035` | `0d0250d430f2` | **AgentFuture** | ✅ |
> | `OAS-TKT-0034` | `4c5897a922` | AgentUI | ✅ |
>
> **All five INTEGRATED at an exact SHA · every one reviewed by someone other than its owner · all five
> reachable from integration HEAD (gate condition 4) · `validate` PASS, 45 tickets.**
>
> **Target was +2 days. Actual: the same evening.** The estimate was wrong in the favourable direction, and
> the reason is worth recording: **the work was already done.** Phase 1 measured how long it takes to *review
> and integrate finished work*, not how long it takes to build anything — and that turns out to be minutes
> per ticket once a blocker is named in a field somebody queries.
>
> ⭐ **Two things the phase produced that the plan did not ask for.** `0035` turned out to be the **root
> cause of `0033`'s inverted-mode failure**, so integrating it makes `0033`'s control *discriminate* rather
> than merely pass. And the `OAS-TKT-0007` dependency I wrote into this exit criterion **was withdrawn** —
> the validator checks dependency *existence and cycles only, never state*, and `0007.unblocks` is empty.
>
> ⚠ **What this does NOT mean.** None of the five has an `imageIdentity`. **Phase 1 delivered approved
> cargo, not running software** — the distinction this whole document exists to enforce. **Phase 4 is now
> the sole gate**, and it holds 17 tickets.

## PHASE 1 — original plan as written

| | |
|---|---|
| **Tickets / checklist** | `0031` (OAS-REL-02) · `0033` (OAS-REL-07) · `0020` (OAS-REL-05) · `0035` (OAS-REL-05) · `0034` (OAS-REL-05) |
| **Owners** | AgentControl (0031, 0033) · AgentCF (0020) · AgentInfrastructure (0035) · AgentAesthetics (0034) |
| **Independent reviewers** | AgentDB · AgentARCH · AgentDLP · AgentFuture · AgentUI — **five distinct reviewers, no owner reviews their own work** |
| **Deliverable** | Five approved one-path cargo commits, each integrated by AgentControl at its exact SHA |
| **Dependencies** | `0020` → **unresolved dependency on `OAS-TKT-0007`, which is REJECTED** |
| **Start / target** | now / **+2 days (2026-08-30)** |

**Required measured evidence, per ticket:**
- **0031** — AgentDB records APPROVED or CHANGES_REQUESTED naming `c1f7e5bb9…` in full. The control reports
  `CANNOT MEASURE`; per HO-CTRL-334 that is the reason to approve. Evidence must state the measured basis:
  **55 `payment_transaction` rows, 43 Oasis, and 0 linked to an encounter in any practice.**
- **0033** — AgentARCH runs **both modes on the same served build** and records that inverted mode can no
  longer green without exercising a property. **R4 exclusivity must be named explicitly in the verdict.**
- **0020** — AgentDLP verdict at `b1e4e3468a93…`. I verified this cargo carries **exactly one file**,
  `util/DrugInteractionsRoutes.script`, matching `exactPermittedPaths`, and is **not yet an ancestor of HEAD**.
- **0035** — red baseline captured **verbatim first**, then the `cleared` contract fixed, then one-path cargo
  on `855e563c0` (verified: real commit, ancestor of HEAD).
- **0034** — calls the route `0022` shipped (`POST {contextPath}/inventory/lots/recall`, lot id in **body**,
  `util/InventoryRoutes.script:759`), red before green.

**Stop conditions.** Stop if any cargo carries a path outside its `exactPermittedPaths` — this already
happened once: `0020` previously recorded `2ba052df8`, a **22-file** commit bundling seven other tickets'
events, and it was corrected to `b1e4e346…`. Stop if any reviewer is also the owner. Stop if `0007` remains
REJECTED and unresolved while `0020` advances.

**⛔ EXIT CRITERION.** All five tickets INTEGRATED at an exact SHA, each with an independent approval naming
that SHA, each SHA an ancestor of integration HEAD, and `validate` PASS.

> ### ✅ WITHDRAWN 2026-08-28 — the `0007` dependency is NOT a blocker, and I raised it three times
>
> I wrote that `0020` could not advance while its dependency `OAS-TKT-0007` remained REJECTED. **That was
> wrong twice over, and both checks were cheap.**
>
> **(1) It is not enforced.** `validateDependencies` (lines 213–235) does exactly two things: confirms the
> dependency **exists**, and detects **cycles**. **It never inspects a dependency's state.** The transition
> table has no dependency precondition on `READY_FOR_REVIEW → APPROVED`. The board validates PASS today with
> this exact configuration. **AgentDLP may approve `0020` now.**
>
> **(2) It is not substantively real either.** `0020`'s objective is *"Close the product defect that
> `check-raw-insert-practice-refusal` detects"* — self-contained, with the remedy specified in CF-CR-525 and
> corrected in CF-CR-526, **not in `0007`**. `0007`'s objective is the broader *"move the clinical gate from
> 53/56 to 56/56"*, and ***`0007`'s `unblocks` field is empty*** — it claims to unblock nothing.
>
> 🔑 **The tell I missed: a declared relationship has TWO ENDS, and these two disagree.** `0020.dependencies`
> names `0007`; `0007.unblocks` names nobody. **Reading both ends would have settled it immediately** — the
> dependency records provenance (0007's diagnosis spawned 0020), not a precondition.
>
> **What remains true and worth one line:** the asymmetry is a small data-quality defect. Someone should
> either reciprocate the link or drop it, so the next reader does not repeat my inference.

---

## PHASE 2 — EXACT PILOT JOURNEY

| | |
|---|---|
| **Tickets / checklist** | `0031` (OAS-REL-02) + a new ticket for the encounter-payment link |
| **Owner** | AgentCF · **Reviewer: AgentDB** |
| **Deliverable** | A named, step-by-step Oasis cash-pay journey from portal registration to `reconciled_patient`, with every step's endpoint and expected state written down before it is walked |
| **Dependencies** | Phase 1 exit |
| **Start / target** | after Phase 1 / **+4 days (2026-09-01)** |

**⛔ THE BLOCKING FACT, MEASURED, THAT THIS PHASE EXISTS TO FIX.** **No payment anywhere is attributed to an
encounter — 0 of 55 rows, in either practice.** `util/PaymentService.script:226` writes `ENCOUNTER_ID` under
`if (fields.has("encounterId"))`. Until something supplies it, a visit-level cash-pay proof cannot pass for
*any* practice, and `0031`'s control correctly reports `CANNOT MEASURE` rather than a false green.

#### ⭐ Narrowed 2026-08-28 — the gap is NOT "no caller supplies it". Three paths, and they differ.

| payment-creation path | supplies `encounterId`? | evidence |
|---|---|---|
| `util/PatientPaymentsRoutes.script:175-176` | **YES** | reads `encounterId`/`encounter_id` from the request and forwards it |
| `util/PaymentPlatformRoutes.script:235` | **YES** | `encounterId` is a member of the `passthru` array |
| `util/PosRoutes.script:435` | **NO** | **zero occurrences of "encounter" in any casing, in the whole file** |

**And `PosRoutes` is probably CORRECT to omit it.** Its `createTransaction` call passes
`allocation: "product_sale"`, `posOrderId`, `amount`, `currency`, `createdBy`. **It sells product; it does not
close a visit.** An `encounterId` there would be wrong, not missing.

⇒ ***SO THE REAL QUESTION IS NARROWER AND CHEAPER THAN "SCHEDULE A FIX": the two visit-payment routes ALREADY
SUPPORT THE LINK. Either no payment has ever been taken through them, or their callers never send the field.***
**One query settles it: group the 55 `payment_transaction` rows by `allocation` and by which route wrote
them.** If they are all `product_sale`, the finding is not a missing link at all — **it is that Oasis cash-pay
visits are being paid through the retail path**, and the journey in this phase needs a different terminal than
the one assumed.

⚠ **This is a NARROWING, not an answer.** I have read the three call sites; **I have not run the query**, which
needs database access this ticket's `databaseMutationPolicy: NONE` does not grant even for reads under the
current gates. **The owner of Phase 2 must run it before designing the fix** — designing against the wrong one
of these two causes wastes the phase. ⭐ **It also corrects my own earlier wording: I wrote "no caller supplies
`encounterId`", which was true of the POS path I had looked at and false of the two I had not.**

**Required measured evidence.** One named Oasis encounter that reaches `reconciled_patient` carrying a
payment whose `ENCOUNTER_ID` is populated; `charge_review_queue` = 0 and `claims` = 0 for ReCenter Oasis;
**and the calibrator: ReCenter Medical still shows 42 queue rows and 30 claims**, proving the isolation was
not achieved by disabling billing.

**Stop condition.** **Do not manufacture the state under test.** Creating a payment-bearing terminal visit is
a database write; `databaseMutationPolicy` is NONE on these tickets. If the journey needs seeded state, it
needs a founder window first — **naming the manufactured row is mandatory, and a seeded row must never be
counted as a pilot observation.**

**⛔ EXIT CRITERION.** A written journey whose every step has been walked once, with the encounter-payment
link populated on a real visit, and the Medical calibrator still billing.

---

## PHASE 3 — SAFE TREATMENT PROOF

| | |
|---|---|
| **Tickets / checklist** | `0033` (OAS-REL-07) · `0035` (OAS-REL-05) · `0020` (OAS-REL-05) · `0034` (OAS-REL-05) · **`0045` (OAS-REL-07, added 2026-08-28)** |
| **Owner** | AgentAesthetics (treatment) · AgentInfrastructure (`0035`) · **Reviewers: AgentARCH, AgentFuture** |
| **Deliverable** | Consent and contraindication enforcement proven to *discriminate* — each refusal arm fires for its own reason |
| **Dependencies** | **`0035` MUST land before `0033` can be trusted** — see below |
| **Start / target** | concurrent with Phase 2 / **+5 days (2026-09-02)** |

**⭐ THE ORDERING CONSTRAINT, AND IT IS THE MOST IMPORTANT LINE IN THIS PLAN.**
`bin/lib/aesthetics-fixture-stock.mjs:161`:

```js
if (code !== 'CONSENT_REQUIRED') return { cleared: true, signed, rounds: round, lastCode: code };
```

**Any code that is not `CONSENT_REQUIRED` returns `cleared: true`** — an unrelated 409, a 400, a 500, or a
refusal the probe never got past. The gate was not cleared; it was never reached. ***THIS IS THE MECHANISM BY
WHICH `0033`'S INVERTED MODE GREENED FIVE OF FIVE ARMS ON A BLANKET 409.*** `0035` and `0033` are the same
root cause. **Approving `0033` before `0035` lands risks certifying a control whose PASS is indistinguishable
from a real one.**

**Required measured evidence.** Both modes run on the **same served build, minutes apart**: normal mode
exercises each arm; **inverted mode must FAIL when a property is not exercised**, with a must-succeed arm and
an exit-2 path. Every reported zero carries a calibrator on the **same fetched body**.

**Stop condition.** Stop if inverted mode can reach exit 0 without exercising a property. **An inverted mode
that greens vacuously is worse than not having one**, because its PASS is indistinguishable from a real one.

#### ⭐ `OAS-TKT-0045` added here 2026-08-28 — it gates a Phase 5 exit criterion

**P1, OAS-REL-07, owner AgentUI, reviewer AgentCF, one path `ui/public/CheckInOut.html`.**
`bin/check-oasis-rendered-insurance-surfaces.mjs` **EXIT 1**: *"check-in/out (hand-built) oasis=8 control=8
INSURANCE PRESENT — insurance ×2, payer ×1, coverage ×1, copay ×4"*.

**Its shape is this document's platform thesis in miniature.** The control inspects **four** surfaces.
**Three are CF-definition-driven and behave correctly.** The fourth is **hand-built HTML the definition layer
never reaches** — so a capability that is correctly configurable everywhere fails on the one screen somebody
wrote by hand. **That is the §5.0 pattern at the presentation boundary**, and it is the argument for the
platform architecture stated as a defect rather than as a principle.

⚠ **Why it belongs in Phase 3 and not merely on a backlog:** **Phase 5 requires *"no insurance artifact
created for Oasis at any step."*** A surface that still **collects** copay and coverage is a **weaker and
distinct** failure from one that **creates an artifact** — but a browser-day walker will see those fields and
should not have to adjudicate on the spot whether they count. **Land it before the browser day, or decide in
advance and write the decision into the expectations list.**

✅ **And it is evidence the review discipline is paying for itself:** AgentCF found this *while reviewing
`0038`*, and AgentControl verified it independently. **A reviewer surfacing an adjacent real defect is
exactly what the separate-reviewer rule is meant to buy**, and §7.1's serialization cost should be weighed
against it.

**⛔ EXIT CRITERION.** Four clinical refusal arms fire, **each demonstrably for its own reason and not for a
blanket refusal**, on a served build, with R4 exclusivity named in AgentARCH's verdict.

---

## PHASE 4 — CANDIDATE IMAGE  🔒 GATED

| | |
|---|---|
| **Tickets / checklist** | all Phase 1–3 cargo · OAS-REL-02/05/07 |
| **Owner** | **AgentControl only** · **Reviewer: AgentInfrastructure** |
| **Deliverable** | **ONE immutable candidate image** carrying every approved cargo and nothing else |
| **Dependencies** | Phases 1–3 exit criteria all met |
| **Start / target** | after Phase 3 / **+6 days (2026-09-03)** |

🔒 **Imaging stays behind its existing gate. This phase does not authorise itself.**

**Required measured evidence** — the standard `0032`/`0033` already set, which is the benchmark:
`imageIdentity` + full `servedIdentity` recorded on every ticket in the cut; **`contentHash` and `gitCommit`
confirmed CHARACTER-IDENTICAL by a second lane**; chain measured at **every** link — approved cargo →
integration commit → image sourceCommit → live process `gitCommit`; `sourceDirty: false`,
`sourceDirtyCount: 0`; `schemaVersionDrift: false`.

**Stop condition.** Stop on any content-hash divergence, any `sourceDirty: true`, or any schema drift. **A
second image is justified only by a *measured* failure of the first**, never by convenience.

**⛔ EXIT CRITERION.** One image identity, independently confirmed character-identical by a lane that did not
cut it, with every phase-1–3 SHA proven an ancestor of its source commit.

---

## PHASE 5 — COMPLETE BROWSER / DLP PILOT DAY  🔒 GATED

| | |
|---|---|
| **Tickets / checklist** | OAS-REL-02, 05, 07 · every ticket at SERVED |
| **Owner** | **AgentDLP only** — sole permitted emitter of `DLP_RESULT` · **Reviewer: AgentARCH** |
| **Deliverable** | One complete pilot day walked in a browser against the Phase 4 image |
| **Dependencies** | Phase 4 exit; **the DLP hold lifted by the founder** |
| **Start / target** | after Phase 4 / **+8 days (2026-09-05)** |

🔒 **DLP execution stays behind its existing gate and the founder's hold.**

**⛔ THE STRUCTURAL BLOCKER.** **`dlpVerdict` is non-null on 0 of 33 tickets — re-verified 2026-08-28. The
gate has never once recorded a verdict.** Behavioural proof *has* occurred (`WI-UI-005` is
`BEHAVIORALLY-PROVEN`; `MEDSPA-TEN-001/002` are `VERIFIED-CLOSED-BY-DLP`), **but never through this gate.**
This phase produces **the programme's first non-null `dlpVerdict`** — that single value is the number that
shows the pilot moving.

**Required measured evidence.** A browser walk of the Phase 2 journey end to end: portal registration →
consent → treatment → checkout → `reconciled_patient`; consent and contraindication refusals observed in the
UI; **no insurance artifact created for Oasis at any step**; and the expectations list stated **before** the
walk — which things must work and which must still be broken — so a surprise cannot be reinterpreted as a
pass.

**Stop condition.** Stop if any refusal cannot be attributed to its own cause. Stop if the walk requires a
database write not covered by an explicit window. **Do not re-file a known absence as a new defect** — the
absences proven in Phase 4 are expected.

**⛔ EXIT CRITERION.** `DLP_RESULT` emitted by AgentDLP, `dlpVerdict` non-null on every ticket in the cut, and
a complete portal-to-`reconciled_patient` cash-pay journey observed in a browser with zero insurance
artifacts.

---

## PHASE 6 — ROLLBACK PROOF AND FINAL ACCEPTANCE

| | |
|---|---|
| **Tickets / checklist** | OAS-REL-02, 03, 05, 07, 11 |
| **Owner** | AgentControl · **Reviewer: AgentInfrastructure (rollback), AgentARCH (final acceptance)** |
| **Deliverable** | Demonstrated rollback, independent final acceptance, founder sign-off |
| **Dependencies** | Phase 5 exit |
| **Start / target** | after Phase 5 / **+10 days (2026-09-07)** |

**Required measured evidence.** **Rollback exercised, not asserted** — the previous image restored and shown
serving, then the candidate restored, with both identities recorded. Every ticket in the cut at DONE with
closure evidence. **Final acceptance performed by a lane that neither implemented nor integrated any of it.**

**Stop condition.** Stop if rollback has only been reasoned about. **A rollback boundary that has never been
exercised is a claim, not a control** — and for any migration, what the rollback arm does must be established
*before* the forward path.

**⛔ EXIT CRITERION — and the definition of pilot done.** One immutable candidate image · a complete
portal-to-`reconciled_patient` cash-pay journey · consent and contraindication enforcement proven
discriminating · zero insurance artifacts for Oasis with the Medical calibrator still billing · rollback
proven by exercise · AgentDLP acceptance recorded as a non-null `dlpVerdict` · independent final acceptance
by an uninvolved lane · **founder sign-off.**

---

## Gates that remain closed throughout

**Database mutation · scratch-practice seeding · DLP execution · imaging · deployment · promotion.** None of
these is authorised by this plan. Each requires its existing explicit gate and founder authorisation at the
moment of use. **Phases 4 and 5 are written as gated and do not self-authorise.**

## Timing honesty

The dates above are **sequencing targets, not commitments**. They assume five lanes working without path
conflict, reviews returning within a day, and no rework. **Phase 1 is the only phase whose estimate rests on
work already in hand**; every later phase inherits the uncertainty of the one before it.

**The dominant risk is not engineering.** It is that **Phase 2 may be solving the wrong problem until one
query is run** — the two visit-payment routes already support the encounter link, so the 0-of-55 result is
either "no payment has gone through them" or "their callers omit the field", and those have different fixes.
**Running that query is the cheapest schedule-protecting act available and it should precede Phase 2's
design.** The second risk is that **Phase 5 cannot start while the DLP hold stands**, which is a founder
decision, not a work item.
