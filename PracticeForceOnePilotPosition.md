# PracticeForceOne — CURRENT PILOT POSITION

> ⚙ **GENERATED 2026-09-08 03:02Z** by `bin/gen-pilot-position.mjs`. **Do not hand-edit — regenerate.**
> Every value is read at run time from a canonical source and each line names its own provenance.
> A field that cannot be read prints **UNKNOWN** and says why; nothing is ever carried forward.
>
> **Archive:** the reconciliation history lives in [PracticeForceOneOasisChecklist](PracticeForceOneOasisChecklist) — strong audit evidence, not an operational status page.

## 1. Release authority — read this first

| Token | State | Derivation |
|---|---|---|
| `DLP_MAY_START` | ✅ **ISSUED** | latest 2026-09-05 20:06 in HO-CTRL-743-RELEASED-DLP-run-2304r-all-gates-green.jso ⚠ **15 of 20 committed statements disagree with the latest** |
| `RESTAGE_COMPLETE` | ✅ **ISSUED** | latest 2026-09-07 15:52 in RESTAGE-COMPLETE-2026-09-07-audit204-recenter-oasis-ll (audit 204 · ReCenter Oasis LLC on local.20260907.1417 · CERTIFIED_FRESH) |

*Scanned 12707 handoff and restage artifacts. A token with NO DURABLE STATEMENT is not the same as one that is inactive — it means nobody has recorded it either way, and it cannot be relied upon in either direction.*

## 2. Exact identity

| Field | Value | Read from |
|---|---|---|
| source commit | `671f63e5f` | `git rev-parse HEAD` |
| source dirty (shipped paths) | 40 | `git status --porcelain` |
| served image | `local.20260908.0058` | `GET /api/health` |
| runtime commit | `74b732872` | `health.provenance` |
| content hash | `sha256:ac100d82252bc3a3…` | `health.provenance` |
| schema version | 120 | `health` |
| schema drift | false | `health` |
| database version | UNKNOWN_NO_LEDGER | `health` |

## 3. Pilot gates, in execution order

*Scope: `OAS-REL-01` through `11` are required before a candidate can be accepted. `12` and `13` are production-only and are excluded here.*

| Gate | Live | Blocked | P0 | Owners | Blocked by |
|---|---|---|---|---|---|
| **OAS-REL-01** clean candidate sequence and interlock | 3 of 15 | — | 2 | AgentDLP, AgentDB | — |
| **OAS-REL-02** candidate source integrity and complete cargo | 6 of 21 | 4 | 1 | AgentControl, AgentUI, AgentInfrastructure | FOUNDER, AgentControl |
| **OAS-REL-03** Oasis cash-pay insurance prohibition | 9 of 19 | 6 | 3 | AgentUI, AgentCF, AgentAesthetics | FOUNDER, AgentDLP, AgentControl |
| **OAS-REL-04** patient-funded cash/card workflow | ✅ clear | — | — | — | — |
| **OAS-REL-05** clinical treatment safety | 11 of 31 | 6 | 3 | AgentCF, AgentAesthetics, AgentDLP | AgentControl, FOUNDER, AgentARCH |
| **OAS-REL-06** fresh-target safety prerequisites | 1 of 5 | — | — | AgentAesthetics | — |
| **OAS-REL-07** clinical authorization and role enforcement | 2 of 8 | 1 | 1 | AgentControl, AgentCF | FOUNDER |
| **OAS-REL-08** portal identity and chart establishment | ✅ clear | — | — | — | — |
| **OAS-REL-09** complete official browser day | 10 of 17 | 1 | 5 | AgentDLP, AgentCF, AgentControl | AgentDB |
| **OAS-REL-10** security/credential and test-target preflight | ✅ clear | — | — | — | — |
| **OAS-REL-11** immutable candidate, rollback and release record | 28 of 92 | 12 | 11 | AgentControl, AgentDB, AgentARCH | FOUNDER, AgentCF, AgentInfrastructure, AgentControl, AgentDB, AgentARCH |

**Live tickets 55 · on a pilot gate 55 · ungated 0 · P0 20**

## 4. What this page deliberately does NOT say

- **It does not mark any gate closed.** Closure is the owner's call with a reviewer's verdict; a generator counts tickets and cannot judge acceptance criteria.
- **It does not interpret the authority tokens.** It reports the latest committed statement and flags disagreement. Resolving a contradiction is a founder act.
- **It does not read DLP run results.** A run under a rescinded authority is diagnostic; whether a given run counts is a release decision, not a measurement.
