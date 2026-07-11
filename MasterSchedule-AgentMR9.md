# MasterSchedule — AgentMR9 assignments

**24 tasks** (demo-path 6 + parity 18). Generated from `MasterSchedule.xlsx` (single source of truth — do not hand-edit; ask AgentDLP to regenerate). The full cross-lane view + dependency chains live in the xlsx `MasterSchedule` tab; your Excel tab is `AgentMR9`.

> **Coordinator = AgentMR9.** Parity rows are assigned by domain code (heuristic) — if a row is not truly yours, flag AgentDLP to reassign. Dependency: **Depends On** = the task that must finish first (usually your domain's CF surface); **Blocks** = what waits on this. Root blocker for all deploys: X-1 (gcloud auth).

Updated 2026-07-11 · live build 1715

## August-Demo (Phase 1) — 4 tasks

| ID | Area | Task | Depends On | Blocks | Status | Priority/Size | Source | Notes |
|---|---|---|---|---|---|---|---|---|
| S-4 | 1 Schedule | M9-7 Calendar Provider typeahead (the Schedule step) | X-1 | — | Blocked | P1 | Demo path | Founder-gated |
| PP-3 | 3 Portal/Check-In | CF1-D3 portal date-picker autofill fix | — | — | **LIVE on 1717** | P2 | Demo path | fixed + deployed; DLP re-cert requested |
| PP-4 | 3 Portal/Check-In | Portal-CF host (patient-facing -> Configurable Forms) | X-4 | 18 tasks | Open | P1 | Demo path | Awaits CF portal-auth seam |
| PP-5 | 3 Portal/Check-In | CF2-F1 established-patient packet PREFILL | — | — | **LIVE on 1717** (pending DLP re-cert) | P1 | Demo path | prefill live+gate-proven (portal 15/15); panel v2 casts also live |
| PP-6 | 3 Portal/Check-In | M9-93 F-1: portal home leads with the VISIT (Start Check-In hero) | — | — | **Riding build 4a7bb49a** | P2 | Friction walk | visit-first reorder |
| PP-7 | 3 Portal/Check-In | M9-93 F-2: login entry paths say who they are for | — | — | **Riding build 4a7bb49a** | P3 | Friction walk | role copy on credentials block |

## Parity (post-demo) — 18 tasks

| ID | Area | Task | Depends On | Blocks | Status | Priority/Size | Source | Notes |
|---|---|---|---|---|---|---|---|---|
| ECW-PT-1 | PT Patient portal | portal statements + results/records release + messaging center | PP-4 | — | Open | — | ECW | portal · portal |
| ECW-PT-2 | PT Patient portal | staff-initiated invite w/ identity-challenge activation + T&C consent capture + resend-activation recovery | PP-4 | — | Open | — | ECW | portal · portal ACTIVATION flow |
| ECW-PT-3 | PT Patient portal | portal dashboard cards + refill/referral request flows + proxy/family linking | PP-4 | — | Open | — | ECW | portal · portal home |
| ECW-PT-4 | PT Patient portal | patient-facing consolidated record view/download (info-blocking compliance) | PP-4 | — | Open | — | ECW | portal · PHR render |
| ECW-PT-5 | PT Patient portal | portal content/field configuration console + staff review-import queue for new-patient registrations (pairs w/ note 66 field-level reconciliation) | PP-4 | — | Open | — | ECW | portal · Portal Settings admin console |
| ECW-PT-6 | PT Patient portal | communication preference engine + patient program/registry flags | PP-4 | — | Open | — | ECW | portal · Patient Communication Settings depth |
| CER-PT-1 | PT Patient portal | invitation-based enrollment w/ expiring links + reminder (safer than credential handout) | PP-4 | — | Open | M | Cerner | Invitation-based enrollment |
| CER-PT-2 | PT Patient portal | consumer health-library surface + portal IA w/ unread badges | PP-4 | — | Open | M | Cerner | Portal home + Health Library |
| CER-PT-3 | PT Patient portal | staged identity-proofing at portal claim (match-against-chart + OTP) | PP-4 | — | Open | M | Cerner | Enrollment identity ladder |
| CER-PT-4 | PT Patient portal | assignable pre-visit form queue + caregiver-proxy switching (CF-lane fit: clipboards = CF form configs assigned to appointments) | PP-4 | — | Open | L | Cerner | Clipboards (assigned pre-visit forms) + proxy |
| CER-PT-5 | PT Patient portal | patient-side video-visit join w/ readiness pre-check (pairs w/ CER-FO modality + telehealth-consent rows) | PP-4 | — | Open | L | Cerner | Virtual-visit join UX |
| CER-PT-6 | PT Patient portal | mobile biometric auth if/when PFO ships a patient app | PP-4 | — | Open | M | Cerner | Mobile app biometric sign-in |
| CER-PT-7 | PT Patient portal | portal transaction set — refill request, self-schedule changes, bill pay, pre-visit forms (extends CER-PT-4/CER-PT-5) | PP-4 | — | Open | L | Cerner | Portal self-service transaction set |
| CER-MB-1 | MB Mobile | mobile clinician surface: vitals review + photo capture patterns | PP-4 | — | Open | L | Cerner | Connect Nursing (mobile vitals + capture) |
| CER-MB-2 | MB Mobile | mobile inbox + structured phone-triage template (extends CER-MC rows) | PP-4 | — | Open | L | Cerner | Message Center mobile inbox |
| CER-MB-3 | MB Mobile | refill-remaining visualization + provider-side video-visit badge are the transferable ideas | PP-4 | — | Open | L | Cerner | PowerChart Touch (provider companion) |
| CER-MB-4 | MB Mobile | offline-sync pattern for low-connectivity mobile visits (home-health domain, reference) | PP-4 | — | Open | L | Cerner | Community Care offline sync |
| CER-MB-5 | MB Mobile | none — hospital porter/OB/workforce domains, recorded for corpus completeness | PP-4 | — | Open | — | Cerner | Out-of-scope app fleet (reference) |
