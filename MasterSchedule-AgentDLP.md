# MasterSchedule — AgentDLP assignments

**41 tasks** (demo-path 26 + parity 15). Mirror of `MasterSchedule.xlsx` (single source of truth, edited directly by all lanes; AgentDLP regenerates these mirrors). Full cross-lane view + dependency chains are in the xlsx.

> Coordinator = AgentDLP. If a parity row is not truly yours, flag AgentDLP. Depends On = must finish first; Blocks = waits on this.

Live build 1718 · updated 2026-07-11

## August-Demo (Phase 1) — 26 tasks

| ID | Area | Task | Depends On | Blocks | Status | Priority/Size | Source | Notes |
|---|---|---|---|---|---|---|---|---|
| X-3 | Platform | Nav-audit each deploy (CF forms shipped without a sidebar link) | — | 15 tasks | In Progress | P1 | Demo path |  |
| S-2 | 1 Schedule | Wire AppointmentsCF into sidebar navigation | S-1 | — | Done | P1 | Demo path |  |
| S-5 | 1 Schedule | Certify Schedule on CF -> GREEN-ON-CF | S-1,S-3 | — | Open | P1 | Demo path |  |
| AS-3 | 2 Appt Search | Certify Appointment Search on CF -> GREEN-ON-CF | AS-1 | — | Open | P1 | Demo path |  |
| PP-1 | 3 Portal/Check-In | New Patient Intake entry carries clinic into wizard | — | — | Done | P1 | Demo path |  |
| PP-2 | 3 Portal/Check-In | Portal wizard: header Send + visible submit errors | — | — | Done | P0 | Demo path |  |
| CI-2 | 3 Portal/Check-In | Certify Check-InCF | CI-1 | — | In Progress | P1 | Demo path |  |
| CI-3 | 3 Portal/Check-In | Check-In review -> insurance promotion (unknown-payer fix) | — | EL-2 | Done | P0 | Demo path |  |
| EL-2 | 4 Eligibility | Certify Eligibility over promoted coverage | EL-1,CI-3 | — | Done | P1 | Demo path |  |
| PC-2 | 5 Chart/Rooming | Certify Rooming/Intake as a distinct nurse step | PC-1 | — | Done | P1 | Demo path |  |
| EN-3 | 6 Encounter | Certify Provider Encounter | EN-1 | CH-2 | Done | P1 | Demo path |  |
| CO-3 | 7 Checkout | Certify Checkout (next-appt + payment) -> GREEN-ON-CF | CO-1,CO-2 | — | Open | P1 | Demo path |  |
| CH-2 | 8 Charge/Coding | Certify Charge Coding (charge-review -> claim) | CH-1,EN-3 | CL-4 | Done | P1 | Demo path |  |
| CL-4 | 9 Claims/EDI | Certify Scrubbing + Clearinghouse Submission | CL-1,CL-3,CH-2 | DN-2 | Done | P1 | Demo path |  |
| DN-2 | 10 Denials | Certify Denial Processing & Resolution | CL-4 | — | Done | P1 | Demo path |  |
| CERT-1 | Certification | DLPCF1 FULL 14-step runner + run | — | CERT-2, CERT-4, CERT-7, CERT-8, CERT-9 | Done | P0 | Demo path |  |
| CERT-2 | Certification | DLPCF2 full runner (established-patient continuity) | CERT-1 | — | Open | P1 | Demo path |  |
| CERT-3 | Certification | Certify AppointmentsCF/Check-InCF/CheckoutCF in-journey | S-1,CI-1,CO-1 | — | Open | P1 | Demo path |  |
| CERT-4 | Certification | Illustrated per-step walkthroughs (screenshots -> docx) | CERT-1 | — | Open | P1 | Demo path |  |
| CERT-5 | Certification | Re-certify on every demo-path build | — | — | In Progress | P1 | Demo path |  |
| CERT-6 | Certification | DLPCF Certification Library (scenario index by population x insurance x workflow) | — | — | In Progress | P1 | Demo path |  |
| CERT-7 | Certification | DLPCF3 Pediatric well-child (Medicaid, guardian) - runner + run | CERT-1 | CERT-10 | Open | P1 | Demo path |  |
| CERT-8 | Certification | DLPCF4 Self-pay/uninsured (time-of-service payment) - runner + run | CERT-1 | CERT-10 | Open | P1 | Demo path |  |
| CERT-9 | Certification | DLPCF5 Dual coverage (Medicare+secondary) + denial->appeal - runner + run | CERT-1 | CERT-10 | Open | P1 | Demo path |  |
| CERT-10 | Certification | DLPCF6-10 (workers-comp/auth, telehealth, AWV, walk-in/no-show, complex visit) | CERT-7,CERT-8,CERT-9 | — | Open | P2 | Demo path |  |
| PR-6 | Production | SecurityFilter enforcement (T2c/T2d) | — | — | Parked | INFRA | Demo path |  |

## Parity (post-demo) — 15 tasks

| ID | Area | Task | Depends On | Blocks | Status | Priority/Size | Source | Notes |
|---|---|---|---|---|---|---|---|---|
| ECW-GL-1 | GL Global/nav | global work-queue jellybean bar + consistent module rail | X-3 | — | Open | — | ECW |  |
| ECW-GL-2 | GL Global/nav | per-user favorites/pinning (belongs to the per-user preferences engine gap) | X-3 | — | Open | — | ECW |  |
| ECW-GL-3 | GL Global/nav | concurrent-edit locking (or at least conflict detection) on patient demographics + shared entities | X-3 | — | Open | — | ECW |  |
| CER-GL-1 | GL Global/nav | banner w/ code-status + safety/process/isolation alerts + encounter status | X-3 | — | Open | M | Cerner |  |
| CER-GL-2 | GL Global/nav | chart-context state warnings (wrong-encounter protection) | X-3 | — | Open | S | Cerner |  |
| CER-GL-3 | GL Global/nav | patient tab strip (M6-9 PatientContext is the seed) | X-3 | — | Open | M | Cerner |  |
| CER-GL-4 | GL Global/nav | per-role chart-section scoping + chart PDF export | X-3 | — | Open | M | Cerner |  |
| CER-GL-5 | GL Global/nav | care-team multi-patient organizer surfaces | X-3 | — | Open | L | Cerner |  |
| CER-GL-6 | GL Global/nav | PFO pattern already close — extend cross-app | X-3 | — | Open | S | Cerner |  |
| CER-GL-7 | GL Global/nav | user-built typed patient lists (census/panel worklists; CF-adjacent query lists) | X-3 | — | Open | L | Cerner |  |
| CER-GL-8 | GL Global/nav | access-purpose prompt + audit dimension (HIPAA minimum-necessary; pairs w/ CER-GL-7) | X-3 | — | Open | M | Cerner |  |
| CER-GL-9 | GL Global/nav | list-driven multi-patient overview w/ severity/new-results columns | X-3 | — | Open | L | Cerner |  |
| CER-GL-10 | GL Global/nav | encounter-context chart open + flag columns in search results | X-3 | — | Open | M | Cerner |  |
| CER-GL-11 | GL Global/nav | config-driven banner layout (direct CF-lane fit: banner as a pfo-cf-v1 config; extends CER-GL-1) | X-3 | — | Open | M | Cerner |  |
| EPI-GL-1 | GL Global/nav | patient context rail + configurable summary widgets w/ completion checklists (CF-adjacent) | X-3 | — | Open | L | Epic |  |
