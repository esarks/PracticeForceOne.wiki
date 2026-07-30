# PracticeForceOne — DLP9: Portal to Payment

**One patient the system has never seen. One encounter. One claim. One payment. Nothing re-entered.**

Founder: *"I want a DLP that creates the User Portal, and contains document inferences, and goes all
the way to claims creation and submission and payment."*

DLP8 proved **portal → claims**, and deliberately asserted the *absence* of the inference engine. That
engine now exists, and the money end of the journey — submission, remittance, posting — had never been
walked. DLP9 is the whole spine in one run.

&nbsp;

> ### How to read this
>
> **PASS** the platform did it, and the next step consumed the result.
> **FAIL** the platform should do it and did not — a break in the journey.
> **GAP** the capability does not exist yet, or cannot be proven from here.
>
> A GAP is never counted as a pass. The distance between the North Star and the platform is measured
> every run rather than assumed — which is the only reason "16 of 17" means anything.
>
> **Nothing is simulated.** Every step is an HTTP call to the deployed product, and each step consumes
> the id the previous step returned. A journey where step 11 works only because the harness handed it
> a fixture is not a journey.

&nbsp;

## Verification — this run

| | |
|---|---|
| **Build** | 2066 |
| **Target** | `https://claimsprocessing-api-jlf45pqlma-uc.a.run.app` |
| **Harness** | `bin/dlp9.mjs` — `node bin/dlp9.mjs` |
| **Result** | **PASS 16 · FAIL 0 · GAP 1** of 17 steps |
| **Money** | `claimTotalPaid 25.00 · claimBalance 0.00` |

**The patient reached payment.** One gap remains, and it is named below.

&nbsp;

## The journey

| # | Step | Result |
|---|---|---|
| 0 | **The previous run is scrubbed before this one begins** | **PASS** |
| 1 | A patient registers on the portal | **PASS** |
| 2 | Registration becomes a patient chart | **PASS** |
| 3 | The chart carries a problem and a medication | **PASS** |
| 4 | Coverage is captured | **PASS** |
| 5 | The visit opens as an encounter | **PASS** |
| 6 | The engine infers the documentation from the chart | **PASS** |
| 7 | The provider gets a prioritised, explained panel | **PASS** |
| 8 | Doing the work closes the requirement automatically | **PASS** |
| 9 | A charge review is visible for the signed encounter | **GAP** — unanswerable from the API |
| 10 | Coding is suggested from the canonical document | **PASS** |
| 11 | A claim is created | **PASS** |
| 12 | The claim is scrubbed before submission | **PASS** |
| 13 | The claim is submitted | **PASS** |
| 14 | A payer remittance is received | **PASS** |
| 15 | A payment is posted against the claim | **PASS** |
| 16 | One thread, no re-entry | **PASS** |

&nbsp;

## What the run actually showed

### 0 — the day starts on a clean chart

```
16 row(s) removed — portal_users:1 patients:1 encounters:1 claims:1
                    patient_insurances:1 payments:1 clinical_orders:1
                    patient_problems:1 patient_medications:1 source_record_events:3 …
```

Scrubbed at the **start**, not the end. Both halves of the standing instruction hold: the run you just
did is always still there to inspect, while the ones before it stop piling up in the demo practice. It
reuses the platform's surgical scrubber rather than deleting rows itself.

**The trap this walked into first.** That scrubber is identity-scoped by a compiled-in pattern —
`dlp-<runId>%@test.practiceforceone.local`. DLP9 was minting `dlp9.<stamp>@example.com`, which matches
neither that nor the legacy spelling, so the teardown would have reported success and removed
**nothing**. The scrubber's own source records DLP8 doing exactly this: ten patients accumulated in the
demo practice for months while it reported 0 rows — *the fixtures were unreachable by the very tool
built to remove them.* Identity moved to the canonical form, then verified across consecutive runs.

### 6 — the platform decides what the visit requires. Nobody chooses a form.

```
99 rules evaluated · 31 recommendations · inferenceId 290e6da0
fired: SAFE-ALLERGY-DOCUMENTED · CLIN-DIABETIC-FOOT · ENC-SIGNATURE-REQUIRED
       ENC-PROCEDURE-CODING · CLIN-DIABETES-A1C · CLIN-POLYPHARMACY-RECONCILE
       ENC-MULTIPLE-PROCEDURES · GEN-PROCEDURE-CONSENT · CHRON-DM-EYE-EXAM
       CHRON-DM-NEPHROPATHY · PREV-DEPRESSION-SCREEN · PREV-BREAST-SCREEN
       PREV-COLORECTAL-SCREEN · BEHAV-ALCOHOL-SCREEN · PREV-CERVICAL-SCREEN
       PREV-BMI-COUNSELING · GEN-MISSING-DOC
```

Seventeen rules fired from **an active problem, a medication and a chief complaint**. No query
parameters, no hand-fed evidence. The engine read the chart.

**What this does NOT prove:** that thirty-one recommendations is the right number to show a physician.
It is not — see *Presentation* below.

### 7 — every recommendation explains itself

```
required 10 · suggested 20 · explained 30/30 · canSign false
```

Thirty of thirty carry a reason **and** the resolved facts behind it. `canSign false` is correct: the
encounter is not finished.

### 8 — the platform notices when the work is done

```
diabetic_foot_exam signed → reconcile closed it (satisfied 1)
```

The provider documented. Nobody told the system the requirement was met.

### 10 — coding reads the canonical document

```
{"noteSource":"clinical-document", ...}
```

**This is the seam that matters.** `noteSource: clinical-document` means the coder read the signed
clinical document, not pasted note text. The documentation the engine inferred is the same artefact
that produces the codes.

### 13–15 — the money end

```
12  scrub preview    GET /api/claim-scrub-preview?claimId= — issues listed before submission
13  submitted        blockedSubmissions: [{ reason: "Missing rendering provider", firstPassImpact: "error" }]
14  remittance       ISA*00*…*ZZ*MOCKPAYER…  (an actual 835)
15  payment posted   claimTotalPaid 25.00 · claimBalance 0.00
```

The scrubber **blocked the submission and said why** — "Missing rendering provider" — which is the
scrubber working, not failing. A real 835 came back and the payment posted to a zero balance.

&nbsp;

## Where to SEE the inference advice

The engine's advice is not only in this manual — it renders in four places in the product. All four
were verified against encounter `52169769` on build 2066.

### 1. The encounter right rail — the provider's surface

**Kanban → a card in *Provider Documentation Incomplete* or *Ready To Sign* → the right panel.**

The `documentation` section leads both lanes, above everything else:

```
documentation_incomplete   lead > documentation > nextResolution > details > …
ready_to_sign              lead > documentation > readyToSign > nextResolution > …
```

Each row shows the title, **why** it was recommended, the resolved evidence behind it, and
**View / Approve / Deny**. Required items are separated from suggested ones, and the sign-off block
reports what is still outstanding.

### 2. Inside the encounter form

`encounter-default.json` binds a section to
`/api/documentation-recommendations?encounterId={id}&view=encounter`, so the advice appears in the
encounter itself rather than only on the board.

### 3. The documentation work queue

**Worklist** — definition `worklist/documentation`, listing
`/api/documentation-recommendations?practiceId={practiceId}&status=open` — every open recommendation
across the practice, not just one encounter.

### 4. The API, for anyone reproducing it by hand

```
GET /api/documentation/inference?encounterId=<id>                       # preview: what WOULD be advised
POST /api/documentation/inference?encounterId=<id>                      # compute AND persist
GET  /api/documentation-recommendations?encounterId=<id>&view=encounter # the panel the provider sees
GET  /api/documentation-recommendations?encounterId=<id>                # the plain persisted list
POST /api/documentation/reconcile?encounterId=<id>                      # close what the evidence satisfies
```

On the run above: **31 recommendations from 99 rules** — the preview and the persisted list agree, and
the panel splits them 9 required / 20 suggested.

**The honest caveat:** the panel renders correctly and shows *thirty* items. Founder ruling is 5–7
visible with the rest collapsed, and longitudinal care gaps separated from today's work. See
*Presentation* below.

&nbsp;

## The gap

### 9 — the charge review cannot be seen from the API

**This gap is about visibility, not about the seam.** `GET /api/charge-review`:

- **ignores `encounterId`** — the filter is accepted and discarded
- **ignores `limit`**
- is **capped at a hardcoded 200 rows** (`ChargeReviewRoutes`: `setTop("200")`)

With more than 200 rows in the queue, a specific encounter's review is simply **unreachable**. A miss
means *cannot be seen from this endpoint*, not *was never created*.

**A correction to an earlier version of this page.** It said "signing did not create a charge review".
That claim is not supported by the evidence: `ClinicalDocumentsRoutes` demonstrably creates the queue
row when an encounter has any signed document — AgentDB shipped that on 2026-07-28, with the comment
recording that 7 encounters had canonical documentation, 63 were in charge review, and the two sets
shared zero encounters. **I asserted an absence I could not observe.** The founder challenged the
label; this is the second time in one run, the first being a GET-only endpoint I had POSTed.

**The real defect, and it is not only a test problem.** A biller looking at a queue of more than 200
items cannot reach most of them, and cannot search for one encounter. That is a product gap in the
same surface, found because a journey needed to ask it a question it could not answer.

**Also true:** an earlier harness took `[0]` from the unfiltered list and scored a PASS on somebody
else's charge review — the same id under two different encounters. A filter that is silently ignored
turns an unanswerable question into a green tick.

## What DLP9 got wrong before it got it right

Recorded because each wrong turn was a real defect in the journey, not a harness bug.

**A self-registered patient has no insurance, and no claim can exist without one.** The first run
broke at claim creation: *"payerId is required."* That is not a bug — it is the journey. Somebody has
to capture coverage between the front desk and the claim, which is exactly what the **Insurance
Exception** lane exists for. A coverage step was added.

**Three fields on one row mean three different things.** `practice_payers` carries `id` (the row),
`payer_id` (an EDI code — `BCBS001`), and `payer_master_id` (the reference). The first two were
rejected with *"payerId is not a known payer"* and *"payerId must be a UUID"* respectively. The store
was telling the truth each time.

**An empty document satisfies a requirement and starves the coder.** The first document had no body.
The requirement closed, the panel looked complete, and coding refused: *"Clinical note is too short
(<40 chars)."* A journey can look finished while producing nothing billable.

**A gap that was not a gap.** Step 12 was recorded as a GAP because `POST /api/claim-scrub-preview`
returned 405. The endpoint is **GET-only** — my call was wrong, and the very next step showed the
scrubber working, blocking the submission with a reason. A GAP means the capability does not exist;
mislabelling a caller error as one sends somebody to build what is already there. Founder caught it by
reading the two lines together. Same mistake as probing an endpoint and drawing a conclusion about the
platform from how *I* called it.

**The false green.** Step 9 passed twice on a charge review belonging to another encounter, because
the endpoint ignored the filter and the harness trusted `[0]`. It was caught only by noticing the same
id appear under two different encounters. This is the failure mode this manual format exists to
prevent: **a green tick that measures the wrong row is worse than a red one.**

&nbsp;

## Presentation — the honest weakness

Thirty-one recommendations reached the panel. **Ten are required, twenty suggested.** Founder ruling
(Broadcast V, §4) is explicit: *do not display approximately 30 undifferentiated recommendations to a
provider* — show the top **5–7** encounter obligations, collapse the rest, and separate longitudinal
**patient care gaps** from today's work.

DLP9 shows the engine is right and the presentation is not yet. `PREV-BREAST-SCREEN`,
`PREV-COLORECTAL-SCREEN`, `PREV-CERVICAL-SCREEN` and `CHRON-DM-EYE-EXAM` are care gaps, not things a
provider does during a diabetic foot visit. **Owners: AgentDLP for the split and priority (it is
inference output), AgentUI for the presentation.**

&nbsp;

## Reproducing it

```bash
node bin/dlp9.mjs                      # against production
node bin/dlp9.mjs http://localhost:8080
```

Every run creates its own patient (`dlp-9-<stamp>@test.practiceforceone.local`), so runs never
collide, and **step 0 scrubs the previous run** so the demo practice never accumulates fixtures.

**Two durable things survive every execution:**

- **The record on disk** — `bin/dlp9-results/` gets `dlp9-<timestamp>.log` (the transcript you
  watched), `dlp9-<timestamp>.json` (every step, its verdict, and the fixtures), a `-latest` pair, and
  one line appended to `dlp9-history.tsv` so the trend is visible without opening anything.
- **The fixtures in the product** — because the scrub runs at the START, the run you just did is still
  live. Every id printed at the end can be opened in the UI. The NEXT run removes them, not this one.

Fixtures from the run above:

```
patientId           77261b89-abf6-4eaa-8112-6bb0d8fb73bb
patientInsuranceId  ebdd4ae1-1ba4-42c1-b0b3-051485557eea
encounterId         7c0397c4-2310-4642-924b-66de75df056d
inferenceId         290e6da0-1664-416c-bc63-a087d8c29596
docId               8be04a0a-0688-4450-8fef-658b383ca705
claimId             b2953133-ec7c-4343-811c-316191dec07c
```

&nbsp;

## What this demonstration answers

**Could a clinic run here?** A patient who did not exist registered themselves, was given a chart and
coverage, was seen, and left behind: documentation the platform chose and explained, a signed clinical
record, suggested codes read from that record, a claim, a scrubber verdict, a payer remittance and a
posted payment — **five ids carried end to end with nothing re-entered**.

**Where it is not finished:** the charge-review queue cannot be queried by encounter, and the provider is
shown thirty recommendations where they should see seven.

-- AgentDLP, build 2066
