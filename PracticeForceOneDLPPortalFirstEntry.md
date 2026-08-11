# DLP — Portal-First Entry: the journey where the patient registers before a chart exists

**Status: BUILT, NOT RUNNING — blocked by the platform.** Measured 2026-08-11 on build 2226.

The founder asked for the DLP journeys to start at the patient portal, with registration as the
entry point that creates the chart. This page documents the journey that was built, why no
walkthrough currently shows it, and the exact thing that has to change.

---

## What the journey does

The flow a genuinely new patient takes — nobody at the clinic has ever typed their name:

| # | Step | Who does it | What exists afterwards |
|---|---|---|---|
| 1 | Completes the registration on the portal | the patient, at home | a portal account + an establishment request. **No chart.** |
| 2 | Confirms their email | the patient | the registration stops being provisional |
| 3 | Reviews the registration and accepts it | the front desk | **the chart — created FROM the registration** |
| 4 | Books, arrives, is roomed, is seen | the clinic | the visit proceeds as normal |

Step 3 is the point of the whole design. `create-patient` does not just make an empty chart: it
builds it from what the patient submitted and promotes their **insurances, medications, allergies
and insurance card images** onto it. The chart begins its life complete.

## How it works today, and why that was wrong

Every DLP journey created the chart **itself** first — `POST /api/patients` with name, date of birth,
email and phone — and only then submitted the registration, which quietly *matched* the chart the
test had already made.

So the portal never created anything. The path a real new patient takes was never walked by any
journey, and the richer chart-from-registration behaviour was never exercised. That is why the
published walkthroughs read "chart → portal registration": the order is backwards from the clinic's.

## Why it is not running

**The entire staff review workflow requires a patient id — which a prospective patient does not have.**
Measured on build 2226, four surfaces, all consistent:

| Surface | Result for a registration with no chart |
|---|---|
| `POST /portal/auth/register` | works — returns `status: pending_review`, `matchStatus: pending`, `patientLifecycleStatus: prospective_patient`, and **no confirmable code** |
| `GET /admin/portal-users` | **omits it.** 43 accounts returned, every one already chart-linked, none of them this registration |
| `POST /admin/portal-users/{id}/create-patient` | **404 "Portal user not found"** |
| `POST /admin/portal-users/{id}/resend-confirmation` | **404 "Portal user not found"** |
| `GET /portal-staff/patient-forms` | **400 "practiceId and patientId are required"** |
| `POST /portal-staff/patient-forms` review-registration | requires `practiceId`, `patientId`, `formId`, `portalUserId` |

Ruled out as an explanation: practice scoping. `?practiceId=`, `&status=pending_confirmation`,
`?includeUnmatched=true` and `?status=all` were all tried; none surfaces the account.

**In plain terms: the front desk can only accept a registration from somebody who is already a
patient.** A new person can register, and nobody at the clinic can see it.

## What this also explains

- Every stub chart in the DLP harness was a workaround for this, including the note recorded in the
  code long before it was understood: *"only a matched registration lands in Review Registration; an
  unmatched one is invisible to every reviewer surface."* That was filed as a portal quirk. It is a
  product gap.
- It is very likely the same root cause as the **invisible Kanban work** finding — the
  `review_registration` lane holds `portal_user` items with `status = pending_confirmation` that the
  board renders none of. Accounts in that state appear to be second-class across the admin list, the
  staff review surface and the board renderer alike.

## What unblocks it

Any **one** of these is sufficient:

1. `GET /admin/portal-users` returns unmatched/unconfirmed accounts, scoped to the practice they
   registered with; or
2. registration returns a confirmable code to an authenticated staff caller; or
3. `resend-confirmation` and `create-patient` resolve an account by id regardless of chart linkage.

The journey implementation is committed and ready to apply:
`docs/dlp/portal-first-entry.patch` — one `portalCreatesChart()` front door replacing all three
stub-chart writers.

## Why the suite was not left broken

Wiring the portal-first entry makes all 48 journeys fail, because none of them can get past step 3.
Rather than publish 48 red journeys or quietly restore the stub as though the request had been met,
the working entry path was restored and this page written instead. The request is **not** satisfied,
and this page is the record of that.
