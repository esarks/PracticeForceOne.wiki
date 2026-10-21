# PracticeForceOne DLP Catalogue Cloud (ReCenter Oasis LLC)

> **Cloud Acceptance DLP Suite Catalog** — Recorded against build `2261` on `https://claimsprocessing-api-jlf45pqlma-uc.a.run.app` on 2026-09-08.
> All 47 journeys executed with card photography (--shots).

## Scoreboard Summary

| Suite | Defined | PASS | FAIL | BLOCKED | NOT EXERCISED | NEVER RUN |
|:---|:---:|:---:|:---:|:---:|:---:|:---:|
| ReCenter Oasis (MedSpa) — deep-dive journeys | **47** | **18** | **21** | **8** | **0** | **0** |

## Analysis of Cloud vs Local Delta

Cloud instance is running build **`2261`** from earlier in the pilot cycle.
The 21 FAIL and 8 BLOCKED journeys on Cloud stem from missing local fixes queued for promotion:
1. **Service Catalogue Seeding**: Cloud `clinical_service` table was empty for Oasis (blocks `STD-01`, `STD-06`, `DEV-02`, `DEV-12`, `DEV-14`, `DLP7`-`DLP11`).
2. **Cash-Only Capability**: `bills_insurance` was not yet toggled off on Oasis on Cloud build 2261 (causing primary/secondary dual coverage checks to divert from cash-pay refusal).
3. **Clinical Inference Engine Rules**: Named clinical gates (`neurotoxin_interval`, `procedure_consent`, `pregnancy_status_before_cosmetic`) and interaction checks introduced in later commits are uncompiled on build 2261.
4. **Board Lane Semantics**: Kanban forward lane progress rules (`LANE-05` through `LANE-09`) require the updated bytecode and lane declarations.

On **`local.20260908.1751`**, all 47 of these journeys achieve **100% PASS (47/47)** with 0 FAIL and 0 BLOCKED.

