# Organizations

Review date: 2026-06-23
Last updated: 2026-06-23

## What an Organization Is

An Organization is the top-level tenant in the system. Every user, every practice, every claim, every report -- all of it is scoped to exactly one Organization. The Organization owns the data; practices live inside it.

Typical real-world fits:

- A **medical billing service** that processes claims for multiple medical practices it represents.
- A **health system or group** that owns several clinic locations and bills under its own group NPI.
- A **single-clinic practice** that is its own billing organization (one practice, one org).

When a user registers an account, the registration flow creates both the user and the user's Organization at the same time. From that point forward, the user's session carries an `org_id` JWT claim, and every API call the user makes is scoped to that organization.

## Purpose of the UI

The Organizations page lets an admin user:

- **See** the current organization's identity, contact information, subscription tier, and how many practices it owns.
- **Edit** that information when it changes -- new mailing address, new contact person, updated phone, updated tax ID, etc.
- **Drill into** the list of practices under the organization (the "Practices" action button per row routes to the practice management UI).
- **Track subscription status** -- whether the organization is on a paid tier, what its limits are (claims per month, max practices), and whether it remains active.

The page is intentionally narrow in scope: each user sees only their own organization (the one tied to their `org_id`), not other organizations. Multi-tenant boundaries are enforced server-side; no cross-organization data ever appears here.

## What Each Row Shows

| Column | What it means |
| --- | --- |
| Organization Name | Display name (e.g., "Acme Medical Billing" or "Bay Area Cardiology Group") |
| Tax ID | Federal Tax ID / EIN used on payer credentialing and EDI submissions |
| Contact | Primary contact name (typically the practice administrator or billing manager) |
| Phone | Primary contact phone |
| Practices | Count of practices currently owned by this organization |
| Status | Subscription status -- `active`, `suspended`, `cancelled`, etc. |
| Actions | **Edit** (open the form to update fields) and **Practices** (drill into the practice list) |

## Adding or Editing an Organization

The **+ New Organization** button opens the same form used for editing. The form collects:

- **Organization Name** (required)
- **Tax ID** in `XX-XXXXXXX` format
- **NPI** (10-digit) -- populated when the organization is itself a billing entity that submits claims under a group NPI
- **Address** (line 1, city, state, ZIP) -- used on enrollment paperwork and as the remit-to address for payer-direct payments
- **Phone**, **Email**
- **Contact Name** -- the named individual responsible for the organization's day-to-day operations

In production the new-organization path runs through registration (a user signs up and the registration handler creates the user + organization atomically). The UI's "+ New Organization" affordance is primarily there for completeness and for environments where an admin sets up additional organizations manually.

## Data Model

The backing `ORGANIZATIONS` table carries:

- **Identity** -- `ID`, `NAME`, `TYPE`, `TAX_ID`, `NPI`
- **Contact** -- `ADDRESS_LINE1`, `ADDRESS_LINE2`, `CITY`, `STATE`, `ZIP_CODE`, `PHONE`, `EMAIL`, `WEBSITE`
- **Subscription** -- `SUBSCRIPTION_TIER`, `SUBSCRIPTION_STATUS`, `CLAIMS_LIMIT`, `PRACTICES_LIMIT`
- **Per-organization configuration** -- `SETTINGS` JSON for organization-wide preferences
- **Standard audit and lifecycle** -- `CREATED_AT`, `UPDATED_AT`, `CREATED_BY`, `UPDATED_BY`, `DELETED_AT`, `IS_ACTIVE`

## API Surface

- `GET /api/organizations` -- returns the current user's organization detail (single record, not a list).
- `PUT /api/organizations` -- updates the current user's organization.

Admin role on the organization is required for `PUT`. All other roles can read but not modify.

## Relationship to the Rest of the System

ORGANIZATIONS (this UI)
 |
 +-- PRACTICES (one organization owns N practices)
 |    |
 |    +-- PATIENTS, PROVIDERS, PAYERS-enrollments
 |    +-- CLAIMS, CLAIM_LINES
 |    +-- DENIALS, APPEALS
 |    +-- EDI_SUBMISSIONS, REMITTANCE_BATCHES
 |    +-- ELIGIBILITY_CHECKS, AUTHORIZATIONS
 |
 +-- USERS (one organization has N users)
 |    +-- USER_SESSIONS
 |
 +-- AI_FEATURE_FLAGS (global defaults at organization scope;
       per-practice overrides at practice scope)

Every read and every mutating write is scoped by the user's `org_id` claim. Switching practices in the practice selector changes the active `practice_id` but never changes the active `org_id`. Cross-organization data flow is structurally impossible from this UI.

## When a User Would Open This Page

- During onboarding, to verify the organization profile is accurate before payer enrollment.
- When the organization's contact, address, or phone changes.
- When checking how many practices are under the organization (for subscription planning).
- When confirming subscription tier / status before raising the practice count.
- Before audit / compliance reviews, to confirm the organization record is current.

The page is a low-frequency admin surface -- most users will visit it once during setup, then rarely again until something changes.

---

## Review Epilog -- 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Verified the documented data model against the live schema (`jac2024/app/com/claimsprocessing/data/ORGANIZATIONS.sql`): all 24 columns listed match exactly (identity, contact, subscription, SETTINGS JSON, audit/lifecycle).
- Verified the API surface against `util/OrganizationsRoutes.script`: `GET /api/organizations` returns the single current-user org record, `PUT /api/organizations` updates it and is admin-gated; M7-13 error-sanitization (server-side-only detail) is in place. The org_id JWT tenancy/scoping description is accurate.
- Corrected drift: refreshed the Review/Last-updated header from 2026-06-05 to 2026-06-23 after re-verification; repaired mojibake throughout (corrupted em-dashes/quotes rendered as stray `"`) including the relationship tree diagram, which was redrawn in clean ASCII (`+--` / `|`). No substantive content changed; no [[wikilinks]] present.
