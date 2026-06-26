# PracticeForceOne AI Prompts

Review date: 2026-06-23
Last updated: 2026-06-05

## 1. Unsigned Encounter Billing Risk

```text
Review today's unsigned encounters and show patient, provider, encounter date, reason likely to delay billing, missing items, risk level, and next action.

Expected response:
- Routes to the unsigned encounter billing-risk tool.
- Shows a readable table when multiple encounters exist.
- Includes high/medium risk levels, missing signed note/diagnosis/charge items, and a specific next action for each row.

Sample result:

| Risk | Patient | Provider | Encounter Date | Risk Reason | Missing Items | Next Action |
| --- | --- | --- | --- | --- | --- | --- |
| High | Maria Lopez | Dr. Patel | 2026-05-20 | Encounter is checked in but has no signed note, diagnosis, or charge | Signed note, diagnosis, charge | Provider signs note; coder adds ICD-10 and CPT |
| Medium | James Carter | Dr. Nguyen | 2026-05-20 | Signed note exists but no charge has been created | Charge | Biller opens charge review and adds CPT |

## 2. Charge Review Readiness

```text
Which signed encounters are ready for charge review, and which ones still need diagnosis or procedure work before a claim can be created

Expected response:
- Separates ready-for-review encounters from blocked encounters.
- Calls out missing ICD-10 codes, missing CPT/charge lines, unsigned notes, or returned charge-review items.
- Recommends the next owner: provider, coder, or biller.

Sample result:

| Status | Patient | Encounter | Blocker | Owner | Next Action |
| --- | --- | --- | --- | --- | --- |
| Ready | Lena Brooks | Office visit | None | Biller | Review charge lines and approve draft claim |
| Blocked | Omar Reed | Follow-up visit | Missing ICD-10 diagnosis | Coder | Add primary diagnosis before charge approval |
| Blocked | Grace Kim | Annual visit | Note not signed | Provider | Sign encounter note |

## 3. Patient Chart Risk Summary

```text
Summarize this patient's chart for billing and clinical risk: active problems, allergies, medications, recent vitals, recent encounters, and anything that could affect coding or claim submission.

Expected response:
- Uses chart-summary data when available.
- Groups output by clinical data, billing/coding risk, and recommended next actions.
- Avoids inventing absent problems, medications, allergies, or vitals.

Sample result:

| Section | Result |
| --- | --- |
| Active Problems | Essential hypertension; Type 2 diabetes |
| Allergies | Penicillin, reaction: rash |
| Medications | Lisinopril 10mg daily |
| Recent Vitals | BP 148/92, HR 76, BMI 31.2 |
| Billing/Coding Risk | Hypertension and diabetes may support diagnosis linkage if documented in assessment/plan |
| Next Action | Confirm assessment and plan mention active chronic conditions before claim coding |

## 4. Denial Worklist Prioritization

```text
Prioritize my denial worklist by financial impact and deadline risk. Show payer, claim, denial reason, amount, appeal deadline, and the recommended first action.

Expected response:
- Sorts or groups by urgency and dollar impact.
- Highlights timely-filing or appeal-deadline risk.
- Suggests concrete actions such as gather documentation, correct coding, verify coverage, or draft appeal.

Sample result:

| Priority | Payer | Claim | Amount | Denial Reason | Deadline Risk | First Action |
|---|---|---|---:|---|---|---|
| 1 | Aetna | CLM-10482 | $1,240.00 | Authorization missing | High | Verify auth record and attach supporting documentation |
| --- | --- | --- | --- | --- | --- | --- |
| 2 | Medicare | CLM-10391 | $685.00 | Medical necessity | Medium | Pull signed note and diagnosis support; draft appeal outline |

## 5. Appeal Draft Support

```text
Draft an appeal outline for denied claims that have medical necessity or authorization-related denials. Include evidence needed, payer-specific risk, and what the biller should verify before sending.

Expected response:
- Produces an outline, not an automatically sent appeal.
- Lists evidence gaps and payer-specific concerns.
- Clearly marks the output as requiring human review before submission.

Sample result:

```text
Appeal Outline - Human Review Required

Claim: CLM-10391
Payer: Medicare
Denial: Medical necessity

Evidence to attach:
- Signed encounter note
- Diagnosis supporting procedure
- Prior treatment history

Argument:
- The service was clinically indicated based on the documented assessment and plan.
- Diagnosis I10 supports evaluation and management when linked to documented findings.

Before sending:
- Confirm payer appeal deadline
- Confirm provider signature
- Confirm no PHI is missing from attachments

## 6. Claim Scrub Explanation

```text
Explain why this claim failed scrub and give me the exact correction steps. Include missing fields, invalid codes, coverage issues, and whether the claim should be held or corrected now.

Expected response:
- Explains each scrub failure in plain language.
- Identifies whether the issue belongs to patient demographics, insurance, provider, diagnosis, procedure, authorization, or claim line data.
- Gives clear correction steps and hold/release guidance.

Sample result:

| Scrub Issue | Area | Why It Matters | Correction | Hold? |
| --- | --- | --- | --- | --- |
| Missing diagnosis | Claim diagnosis | Claim cannot support billed CPT | Add primary ICD-10 code | Yes |
| Terminated coverage | Insurance | Payer may reject for inactive plan | Verify active coverage or update payer | Yes |
| NPI missing | Provider | 837 submission requires rendering provider NPI | Update provider profile | Yes |

## 7. Eligibility And Coverage Follow-Up

```text
Find patients scheduled today whose eligibility or insurance looks risky. Show the appointment time, patient, payer, coverage issue, and what front desk staff should do before check-in.

Expected response:
- Focuses on same-day appointment workflow.
- Flags missing insurance, inactive coverage, stale eligibility, mismatched subscriber details, or authorization risk.
- Provides front-desk action steps.

Sample result:

| Time | Patient | Payer | Coverage Issue | Front Desk Action |
| --- | --- | --- | --- | --- |
| 9:00 AM | Maria Lopez | UnitedHealthcare | Eligibility not checked today | Run eligibility before check-in |
| 10:20 AM | Noah Smith | Blue Cross | Subscriber DOB mismatch | Confirm subscriber demographics with patient |
| 1:00 PM | Emma Davis | Aetna | Authorization may be required | Check auth status before provider sees patient |

## 8. A/R Follow-Up Plan

```text
Build an A/R follow-up plan for unpaid claims over 30 days. Group by payer, aging bucket, dollar amount, latest status, and recommended follow-up action.

Expected response:
- Groups claims by payer and aging bucket.
- Highlights high-value or old claims first.
- Recommends actions such as status inquiry, payer call, corrected claim, appeal, or patient statement review.

Sample result:

| Payer | Aging | Claims | Amount | Latest Status | Follow-Up |
|---|---:|---:|---:|---|---|
| Aetna | 61-90 | 4 | $3,420.00 | Submitted, no 277 response | Send claim status inquiry and call payer |
| --- | --- | --- | --- | --- | --- |
| Medicare | 31-60 | 7 | $2,185.00 | Acknowledged | Check adjudication status |
| Self Pay | 90+ | 3 | $640.00 | Statement sent | Review patient payment plan |

## 9. PracticeForceOne Clinical Gap Check

```text
Compare current PracticeForceOne Clinical progress against the build plan. What is already runtime-verified, what still needs browser UAT, and what should Agent1 or Agent2 do next

Expected response:
- References the current build-plan state when available.
- Distinguishes runtime PASS from browser-UAT coverage.
- Calls out remaining work such as workflow hardening, note-version browser scenarios, or known catalog gaps.

Sample result:

| Area | Runtime Status | Browser UAT Status | Next Owner | Next Action |
| --- | --- | --- | --- | --- |
| Visit-to-claim | PASS 20/20 | Scenario built | Agent2 | Keep in regression suite |
| Clinical vitals/chart/lists | PASS | Browser scenarios built for vitals/problems/allergies/meds | Agent2 | Execute browser UAT when `UAT_PASSWORD` is available |
| Note versions/amendments | PASS 9/9 | Not yet added | Agent2 | Add note-versioning and amendment browser scenarios |
| Workflow hardening | pending | Not started | Agent1 | Build cancel/no-show/eligibility/return endpoints |

## 10. End-To-End Visit-To-Claim Audit

```text
Audit a visit-to-claim path from appointment through draft claim. Show each step, whether it is complete, the linked ids if available, and any blockers before submission.

Expected response:
- Follows the chain: appointment, check-in, encounter, note, diagnosis, sign, charge review, charge lines, claim creation, claim status.
- Shows blockers and missing links.
- Provides an operational next action rather than a generic summary.

Sample result:

| Step | Status | Evidence | Blocker |
| --- | --- | --- | --- |
| Appointment | Complete | Appointment APT-10042 scheduled | None |
| Check-in | Complete | Encounter ENC-8842 created | None |
| Note | Complete | Signed note exists | None |
| Diagnosis | Missing | No ICD-10 found | Add diagnosis |
| Charge Review | Blocked | Queue item exists | Missing diagnosis before approval |
| Claim | Not created | No claim id linked | Approve charge review after diagnosis |

Recommended next action: coder adds primary diagnosis, then biller reviews charges and approves draft claim.

---

## Review Epilog -- 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: CURRENT.

- Classified as reference: this is an evergreen catalog of practice-copilot prompts with expected routing behavior and sample-result tables; it carries no build numbers, MR status, deploy-path, or platform claims that could drift.
- Verified the referenced AI/copilot capability still exists in the codebase (jac2024/app/com/claimsprocessing/util/CopilotChatRoutes.script and AdminAiFlagsRoutes.script), so the prompts map to live tooling; the billing-risk / charge-review / chart-summary / denial / appeal / scrub / eligibility / A-R / visit-to-claim intents remain valid.
- No body edits were warranted; refreshed the Review date header to 2026-06-23 and left the original "Last updated: 2026-06-05" since the prompt body content itself was not changed. No [[wikilinks]] or retired-tooling references present.
- Note for the founder: pre-existing markdown code-fence blocks in this doc are not consistently closed (e.g. the opening ```text in several sections has no closing fence before the sample tables). Left as-is per surgical-edit scope -- this is a cosmetic rendering nit, not a truth issue.
