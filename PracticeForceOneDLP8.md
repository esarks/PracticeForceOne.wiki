# PracticeForce One — DLP8: portal → claims journey

**Added:** 2026-07-26 · **Owner:** AgentUI · **Harness:** `bin/dlp8-verify.mjs` ·
**Evidence:** `bin/dlp8-results/` · **Run:** `node bin/dlp8-verify.mjs [baseUrl]`

Part of the [DLP journey suite](PracticeForceOneDLPJourneys). Built on founder ask (2026-07-26):
*"a new DLP8 Journey that tests the entire flow from portal through claims. Is the documentation
engine working? Can it be included in the DLP? Does it include AI determination of which forms are
needed?"*

A thin **19-step end-to-end spine** — portal registration → staff review → chart → check-in →
scheduling → encounter → clinical documentation → charge review → claim. It is deliberately narrow
where DLP1–3 are broad: its focus is the **clinical documentation lifecycle** and the **absence of
the inference engine**.

## Two deliberate departures from the DLP1–3 contract

Both are founder-directed. Do not "fix" them.

1. **It is NOT self-cleaning.** *"When the DLP is finished, leave the evidence in tact."* There is
   no teardown — every fixture (portal user, chart, appointment, encounter, document, claim) is
   left in place, and the identities are printed at the end so a run can be inspected afterwards.
   DLP1–3 are self-cleaning; DLP8 is not.
2. **It asserts an ABSENCE.** Step 8 expects the documentation-inference engine to be missing and
   reports `GAP` rather than `FAIL`, so the distance between the
   [North Star](PracticeForceOneNorthStar) and the platform is **measured on every run** instead of
   assumed. This answers the founder's third question: **no, there is no AI determination of which
   forms are needed** — step 8 is the standing proof of that.

Otherwise it follows the DLP7 contract: live target, self-provisioned unique identity per run
(`dlp8_<epoch>@test.practiceforceone.local`), and `/api/health` provenance verified **before and
after** so a mid-run promote cannot silently change what was tested (step 19).

## Result — live build 1974, 2026-07-26

**13 passed · 5 failed · 1 architectural gap.** The headline misleads in both directions, so the
honest reading is recorded here rather than the flattering one.

| Step | Reality |
|---|---|
| 4 — portal answers persisted to chart | **False failure — bug in the test.** The API returns snake_case (`first_name`, `preferred_language`, `medical_conditions`); the assertion used camelCase. `race`/`ethnicity` matched only because they are single words — which is exactly why it scored 2/7 and not 0/7. **The merge works**; the registration document is nested correctly (`demographics.race`, `medicalHistory.medicalConditions`) and the staff-review merge reads it. |
| 6 — patient self-books a real open slot | **Real defect.** 1000 openings offered, booking returns HTTP 400. AgentUI lane. |
| 7 · 16 · 17 — encounter · claim · claim retrieval | **Cascades — never exercised.** The fixture line shows `appt=` and `encounter=` empty: step 6 produced no appointment, so none of these three actually ran. HTTP 0 on step 17 is a malformed URL built from an empty claim id, not a network failure. |
| 18 — document read is org-scoped | **FALSE PASS.** It reports "cross-practice read HTTP 200" *as passing*. Without a second-org token the step cannot fail, and a step that cannot fail is not a test. It should report `GAP`. **The underlying question — can one practice read another's clinical document? — is open, not answered.** |
| 14 — every version retrievable | Passes, but reports "33 versions" for a document created seconds earlier — almost certainly counting chart-wide versions rather than this document's lineage. **Passing for the wrong reason.** |

**So: one real defect, one bug in the test, three steps that never ran, one false pass.** The
portal→claims chain is **not proven broken — it is unproven**, which is worse, because fixing step 6
may reveal three more failures behind it.

### What DLP8 does prove solidly today

Steps 9–14, the clinical documentation lifecycle, genuinely pass end to end:

draft created (HTTP 201) → **survives reload with its answers** (status=draft) → **signs** (200) →
**content-locked after signature** (edit returns HTTP 409, *not* 2xx) → **amendment creates
version 2 with the original preserved** (201) → **version lineage retrievable from the chart** (200).

That answers the founder's first question: **yes, the documentation engine is working** — create,
persist, sign, lock, amend and version all hold under a live run.

## Known work

- Fix the step 4 assertion (snake_case) and step 18's false pass (`GAP` until a second-org token
  exists) — the harness must be honest before it gates anything.
- Diagnose step 6 (self-book 400); steps 7/16/17 cannot be judged until it is fixed.
- Step 14 should assert *this document's* lineage, not a chart-wide version count.
- DLP8 is intended as the acceptance gate for the provisional-chart work
  (see the portal-state table in [North Star](PracticeForceOneNorthStar)).

Related: [DLP journey suite](PracticeForceOneDLPJourneys) ·
[DLP → Kanban/Dashboard deep report](PracticeForceOneDLP) ·
[North Star](PracticeForceOneNorthStar) ·
[Documentation Intelligence](PracticeForceOneDocumentationIntelligence)
