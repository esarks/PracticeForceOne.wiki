# PracticeForceOne — Claim Submission & Mock Processing (Pay / Deny / Partial)

How a claim travels from the Kanban through submission to an insurance payment, and **exactly what the user does to mock the payer's response** (pay, deny, or partial pay) in staging.

_Last verified against code: 2026-06-20. Citations are `file:line`._

---

## 0. The lifecycle at a glance

```
Encounter signed
   │  (charge-review handoff)
   ▼
[Ready For Coding] ──code──► [Ready To Claim] ──create claim──► [Claim Needs Scrub]
                                                                       │ review/scrub
                                                                       ▼
                                                                 [Ready To Submit] ──submit 837──► [Payer Response Needed]
                                                                                                         │
                                          ┌──────────────────────────────────────────────┬─────────────┘
                                          ▼ (mock 835 = paid)        ▼ (mock 835 = partial) ▼ (mock 835 = denied)
                                   [Patient Balance]          [A/R Follow-Up] +        [Denial / Appeal]
                                                              [Patient Balance]              │ work denial
                                                                                             ▼
                                                                                          appeal
```

**Two things to understand up front:**

1. **Moving a claim through the Kanban (code → claim → scrub → submit) is done with the card buttons** — normal user actions.
2. **The payer's response (pay/deny/partial) is _mock data you inject_.** There is no real clearinghouse. You provide a mock **835/ERA** (remittance) and the app posts it against the claim. This is the part most people miss — the claim won't get paid on its own; **you act as the payer.**

---

## 1. Get the claim onto the board and through to submission (Kanban)

The Kanban lanes and their card actions (`ui/public/kanban.js:51-75` lanes; `:1226-1257` claim lane logic):

| Column (lane) | Claim status that lands here | Card button | What it does |
|---|---|---|---|
| **Ready For Coding** | signed encounter, no charge yet | **Open charge review / Code charges** | Opens the encounter/charge-review to code |
| **Ready To Claim** | charge review `approved`, no claim | **Create claim** | `POST /api/charge-review/{id}/approve` → creates the claim (`ChargeReviewRoutes.script:315-457`). New claim starts `draft` |
| **Claim Needs Scrub** | claim `draft` / `review` / `scrub_error` | **Review claim** | Opens the claim; scrub runs as `GET /api/claim-scrub-preview?practiceId={p}&claimId={c}` (`ClaimScrubPreviewRoutes.script`) — server-authoritative verdict (errors/warnings/risk). **You review & advance it.** |
| **Ready To Submit** | claim `ready` / `approved` / `pending` | **Submit claim** | Submits the 837 (see §2). Claim → `submitted` |
| **Payer Response Needed** | `submitted` / `rejected` / `accepted` | **Review payer response** | Waiting on the payer (you inject the mock response, §4) |
| **A/R Follow-Up** | outstanding claim balance | **Work A/R follow-up** | Opens A/R worklist (partial-pay / aging) |
| **Denial / Appeal Needed** | `denied` with an open denial | **Work denial** | Opens the denial → draft/submit appeal (§5) |
| **Patient Balance Needed** | `paid`/`partial`/`secondary` with patient responsibility > 0 | **Review patient balance** | Statement / patient payment |

> **One card per claim.** The board shows a claim in exactly one of these lanes, picking the most-actionable: `denial > A/R > patient balance > payer response > needs scrub > ready to submit` (`kanban.js:1226-1257`).

**Scrub is authoritative but not auto-advancing.** The scrub returns a verdict; a human moves the claim forward. (Optional autopilot `CLAIM_AUTOPILOT_ENABLED` — default **OFF**, not set in prod — auto-advances *clean* claims `draft → ready` so they skip the manual sit, but **never auto-submits**. `ChargeReviewRoutes.script:434-452`.)

---

## 2. Submit the claim (837)

Two equivalent submit paths exist:

- **Per-claim:** `POST /api/claims/{claimId}/submit` — used by the staging automation (`staging.js:2227`).
- **Batch (EDI):** `POST /api/edi` with `{ "claimIds": ["{id}", ...] }` → returns `{ batchId, controlNumber, submittedCount }` (`EdiRoutes.script:871-918`). Used by the DLP (`uat-tests.js:3729`).

Either way the claim moves to **`submitted`** and the card lands in **Payer Response Needed**. An 837 batch (X12 005010X222) is generated server-side.

---

## 3. (Optional) Mock the clearinghouse acknowledgements — TA1 / 999 / 277

These simulate the clearinghouse confirming receipt and the payer's interim status. **They are API-only — there is no Kanban/staging button for them.** They are exercised by the DLP journey (`uat-tests.js:3743-3757`) and are optional for a basic pay/deny flow.

| Step | Endpoint | Body | Effect |
|---|---|---|---|
| **TA1** (interchange ack) | `POST /api/edi/ta1` | raw X12 TA1 string | records ack code (`EdiRoutes.script:460-546`) |
| **999** (functional ack, clean) | `POST /api/edi/999` | X12 999 with `IK5*A~AK9*A...` | accepted |
| **999** (rejected) | `POST /api/edi/999` | X12 999 with `IK3.../IK5*R~AK9*R...` | creates a `CLAIM_EXCEPTIONS` record (`EdiRoutes.script:335-451`) |
| **277** (status response) | `POST /api/edi/277` | X12 277 with an `STC` segment | advances claim status: `A1:0`=in process, `A2:0`=approved, `CO:50`=**denied** (`EdiRoutes.script:103-204`) |

If you skip these, you can go straight from submit (§2) to the remittance (§4).

---

## 4. Mock the payer payment — the 835 / ERA (PAY · DENY · PARTIAL)

This is the key step: **you provide the remittance the payer "sends back."** It posts via:

```
POST /api/era
{
  "practiceId": "{practiceId}",
  "payerId":    "{payerId or any string}",
  "fileName":   "mock-era.835",
  "eraContent": "<X12 835 string>",   // <-- this is what controls pay/deny/partial
  "totalAmount":"{paid amount}"
}
```
(`EraRoutes.script`; posted by staging at `staging.js:2238/2268/2299` and by the DLP at `uat-tests.js:3772`.)

The **`CLP` segment status code** in `eraContent` decides the outcome:

| Outcome | `CLP` status | Key segments | Result |
|---|---|---|---|
| **Full pay** | `1` | `CLP*{claim}*1*{billed}*{paid=billed}*0*MC~` | claim → `paid`, balance 0 |
| **Partial pay** | `2` | `CLP*{claim}*2*{billed}*{paid<billed}*{patientResp}*MC~CAS*CO*45*{adj}~` | claim → `partial`, patient responsibility + A/R balance |
| **Denial** | `4` | `CLP*{claim}*4*{billed}*0.00*0.00*MC~CAS*CO*{carc=50}*{billed}~` | claim → `denied`, a `DENIALS` row auto-created with the CARC code |

### There are TWO ways to do this:

### Path A — Staging-driven (recommended; UI, bulk) — the `expected_outcome` mechanism

Every staged claim carries an **`expected_outcome`** field: **Accept / Deny / Partial Pay / Reject** (editable dropdown in the staging Claim editor, `staging.js:3616-3619`; or set in seed JSON).

When you **seed claims**, the **Post-Seed Automation** runs automatically (`staging.js:1612 → postSeedAutomation()` at `:2100`). For each claim it:
1. submits it (`POST /api/claims/{id}/submit`), then
2. posts the matching mock 835 (`POST /api/era`) built from `expected_outcome`:
   - `accept` → **pay** 835 (`staging.js:2238`)
   - `deny` → **denial** 835, CARC `expected_carc` (default 50) (`staging.js:2268`)
   - `partial_pay` → **partial** 835 (50% pay) (`staging.js:2299`)
   - `reject` → 999 rejection (clearinghouse exception)

So to mock pay/deny/partial **for a set of claims**: set each claim's **Expected Outcome**, then **Seed** (Staging → Claims → Seed). The automation produces the payer responses, and the Kanban cards land in the right lanes.

> Staging sections involved (left menu of `/ui/staging.html`): **Mock Payers** + **Adjudication Rules** (configure the synthetic payers), **Claims** (set `expected_outcome`), and the seed action that fires the automation. The **Mock Clearinghouse** section shows the resulting TA1/999/277/835 traffic (read-only view).

### Path B — Per-claim, manual (API) — for a claim you created by hand

The Post-Seed Automation only runs over **seeded** claims. For a claim you created manually and pushed through the Kanban (e.g., the one sitting in *Claim Needs Scrub*), there is **no "make the payer respond" button** — you post the ERA yourself. Submit it (§2), then `POST /api/era` with one of these (replace `{CLAIM_NUMBER}` and a unique `{TRN}`):

**Full pay** (billed 200, paid 200):
```
ISA*00*          *00*          *ZZ*PAYER          *ZZ*RECEIVER       *260613*1200*^*00501*000000001*0*P*:~GS*HP*PAYER*RECEIVER*20260613*1200*1*X*005010X221A1~ST*835*0001~BPR*I*200.00*C*CHK************20260613~TRN*1*{TRN}*1999999999~N1*PR*MOCK PAYER~CLP*{CLAIM_NUMBER}*1*200.00*200.00*0.00*MC*PAYERREF1~SVC*HC:99213*200.00*200.00**1~DTM*472*20260613~CAS*PR*1*0.00~SE*11*0001~GE*1*1~IEA*1*000000001~
```

**Partial pay** (billed 200, paid 150, patient owes 50):
```
…CLP*{CLAIM_NUMBER}*2*200.00*150.00*50.00*MC*PAYERREF1~SVC*HC:99213*200.00*150.00**1~CAS*PR*1*50.00~…
```
(use `dlp835(claimNumber, trn, '200.00','150.00','50.00')`, `uat-tests.js:3371`)

**Denial** (CARC CO-50):
```
ISA*00*          *00*          *ZZ*PAYER          *ZZ*RECEIVER       *260613*1200*^*00501*000000001*0*P*:~GS*HP*PAYER*RECEIVER*20260613*1200*1*X*005010X221A1~ST*835*0001~BPR*I*0.00*C*CHK************20260613~TRN*1*{TRN}*1999999999~N1*PR*MOCK PAYER~CLP*{CLAIM_NUMBER}*4*200.00*0.00*0.00*MC*PAYERREF1~CAS*CO*50*200.00~SE*9*0001~GE*1*1~IEA*1*000000001~
```
(use `dlp835Denied(claimNumber, trn)`, `uat-tests.js:3375`)

> **Idempotency:** the `TRN` (EFT trace number) must be **unique** per post. Re-posting the same `TRN` returns **HTTP 409** and creates no duplicate batch (`uat-tests.js:3785` DLP-G01). Use a new TRN each time.

---

## 5. After the ERA posts — where the card goes, and finishing the money

When `/api/era` posts (`EraRoutes.script`), it: creates a remittance batch, updates the claim status, sets `TOTAL_PAID` / `PATIENT_RESPONSIBILITY` / `BALANCE`, and (on denial) auto-creates a `DENIALS` row. The Kanban then re-lanes the card:

| ERA outcome | Claim status | Card moves to | Finish-the-money action |
|---|---|---|---|
| **Paid in full** | `paid` | **Patient Balance** *(only if patient responsibility > 0; otherwise the card clears)* | `POST /api/patient-payments` (`patientId, claimId, amount`), then `POST /api/statements/batch` if billing the patient |
| **Partial** | `partial` | **A/R Follow-Up** and/or **Patient Balance** | work the A/R remainder; collect patient responsibility |
| **Denied** | `denied` | **Denial / Appeal Needed** | work the denial → appeal (§6) |

Patient-balance close-out: record the patient payment (`POST /api/patient-payments`) and the balance clears.

---

## 6. Denial → appeal

From **Denial / Appeal Needed**, click **Work denial** → the denial worklist. Create an appeal with:

```
POST /api/appeals
{ "denialId":"{id}", "claimId":"{id}", "appealReason":"…", "status":"draft" | "submitted", "appealType":"written", "letterContent":"…" }
```
(`AppealsRoutes.script:153-357`). `status:"draft"` saves it for editing; `status:"submitted"` marks the denial `appealed` and queues the appeal packet (recorded in the audit log as a mock external transaction). The claim stays `denied` until the appeal is resolved.

---

## 7. Quick reference — endpoints

| Stage | Method | Path | Key fields |
|---|---|---|---|
| Charge → claim | POST | `/api/charge-review/{id}/approve` | (empty) |
| Scrub verdict | GET | `/api/claim-scrub-preview?practiceId&claimId` | — |
| Submit (per-claim) | POST | `/api/claims/{id}/submit` | — |
| Submit (batch 837) | POST | `/api/edi` | `claimIds[]` |
| Ack TA1 | POST | `/api/edi/ta1` | raw X12 |
| Ack 999 | POST | `/api/edi/999` | raw X12 |
| Status 277 | POST | `/api/edi/277` | raw X12 (STC) |
| **Mock payment 835** | POST | `/api/era` | `practiceId, eraContent, fileName, totalAmount` |
| Patient payment | POST | `/api/patient-payments` | `patientId, claimId, amount` |
| Statements | POST | `/api/statements/batch` | `fromDate, toDate, minimumBalance` |
| Appeal | POST | `/api/appeals` | `denialId, status, appealReason` |

---

## 8. TL;DR — "I have a claim in Claim Needs Scrub, how do I get it paid?"

1. **Review claim** (scrub) → advance it → card → **Ready To Submit**.
2. **Submit claim** → card → **Payer Response Needed**.
3. **Act as the payer:** `POST /api/era` with the **full-pay 835** template from §4-Path B (unique `TRN`).
4. Card → **Patient Balance** (if any patient responsibility); record `POST /api/patient-payments` to close it.

For **deny** or **partial**, use the denial / partial 835 template in step 3 instead — the card routes to **Denial / Appeal** or **A/R Follow-Up** accordingly.

For **batches** of claims, prefer **Path A**: set each claim's **Expected Outcome** (Accept/Deny/Partial/Reject) and **Seed** — the Post-Seed Automation submits and posts the matching 835s for you.

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: CURRENT.

- Verified against the live codebase: every cited route file exists under jac2024/app/com/claimsprocessing/util/ (EraRoutes, EdiRoutes, ChargeReviewRoutes, AppealsRoutes, ClaimScrubPreviewRoutes); the /api/era, /api/edi, /api/appeals, /api/patient-payments, /api/statements/batch, and /api/claim-scrub-preview endpoints are all real; the CLP-status -> pay/deny/partial mapping, the CLAIM_AUTOPILOT_ENABLED env gate (default OFF, auto-advances clean claims but never auto-submits, ChargeReviewRoutes.script:~447-457), the staging postSeedAutomation() / expected_outcome mechanism (staging.js), and the dlp835/dlp835Denied helpers (uat-tests.js) all match current code.
- No build numbers, MR-status claims, deploy-path references, platform claims, or [[wikilinks]] in this doc, so nothing of that class needed correction; the doc is a code-accurate how-to and remains so.
- Minor non-blocking observation (no edit made, citations are findable by symbol name): some line-number citations have drifted in long-lived JS files -- e.g. postSeedAutomation is now ~staging.js:2166 (doc says :2100), the seed-automation call is ~:1678 (doc says :1612), and dlp835/dlp835Denied are now ~uat-tests.js:3392/3396 (doc says :3371/:3375). Symbol names, endpoints, and behavior are all still correct.
