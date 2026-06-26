# RB-502 — Portal User Support

**Covers:** the common patient-portal support cases — can't register/confirm/login, chart-link errors. Folds in the two existing working-folder docs.

## Trigger
- A patient (or staff on their behalf) reports: registration not arriving, can't confirm email, login fails, "can't see my chart," or staff can't link/unlink a portal user to a patient.

## Preconditions & access
- RB-103 DB access; the deployed portal at `/portal/`; staff admin login.
- Reference: `PortalUserCreatePatientChart.md` and `ResolvePatientChartErrorFromPortalUser.md` (working-folder docs — the detailed flows).

## Steps — by symptom
1. **"I never got the confirmation code":** portal registration with a `@test.` email returns the code inline (test path). Real emails depend on SMTP. Check the `portal_email_confirmations` row exists (RB-103); resend via the portal resend endpoint; verify SMTP config if real delivery is expected.
2. **"Login says pending / 403":** by design — a confirmed portal account is gated `ACCOUNT_PENDING_REVIEW` until staff activate it (the clinic-activation gate). Resolution is staff review → create/link patient → activate (the DLP-A04 flow; `PortalUserCreatePatientChart.md`).
3. **"I can't see my chart" / chart-link error:** the portal_user↔patient relationship is missing or revoked. Per `ResolvePatientChartErrorFromPortalUser.md`: verify the active relationship row (portal_patient_relationships), the patient exists and is org-scoped correctly, and the link wasn't revoked. Re-establish via the staff portal-users admin flow.
4. **Staff can't administer a portal user:** confirm the staff token's org matches the portal user's org (cross-org admin is correctly blocked — that's isolation working, not a bug).
5. **Password reset (portal):** the reset-token flow (hashed token, 1h TTL, single-use) — if "token invalid," it's expired or already used; issue a fresh one.

## Verification
- The patient can complete the failing step (login, see chart, reset); the relationship/confirmation rows reflect the fix in the DB.

## Rollback / abort
- Activation/linking changes are reversible via the same staff admin actions (revoke access). Be careful with deletes — portal child-row purges are part of the wipe-risk surface (RB-402).

## Escalation
- Systemic (many patients can't register/login) → not a support case, an outage → check `/portal/` health, RB-304, and whether SMTP/eligibility deps are down.

## Last rehearsed
Portal flows exercised by the portal characterization domain + the two support docs. *Status: 🟡 formalized 2026-06-13; the DLP Phase A scenarios (S2) will exercise these paths end-to-end.*
