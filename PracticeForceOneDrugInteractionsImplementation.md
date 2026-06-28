# PracticeForceOne — Drug-Interaction Screening (M8-54) Implementation

**Status:** ✅ built & live (flag-OFF) · **Owner:** AgentMR81 · **Updated:** 2026-06-28 · **Code:** `util/DrugInteractionService.script` + `util/ErxRoutes.script` · **Commit:** `64e66f286`

---

## ⚠️ READ THIS FIRST — it is NOT a clinical drug database

The screening today runs on a **small, hand-coded "starter" ruleset** — about **16 drug classes and 9 well-known interaction pairs** that I wrote from common pharmacology knowledge. **It is not sourced from First Databank, Medi-Span, RxNorm, or any licensed clinical database.** Every alert it produces is tagged `"source":"builtin-ruleset"` so it's never mistaken for a vetted source.

**What that means:**
- It will catch a handful of classic, high-signal problems (e.g. prescribing a drug a patient is allergic to; nitrate + Viagra; SSRI + MAOI; warfarin + NSAID).
- It will **miss the vast majority of real interactions** (no dose logic, no drug-disease, no pregnancy/renal, a tiny drug vocabulary, simple name matching).
- **Do not represent this to a practice as drug-interaction checking.** Treat it as a **demo/seam** until a licensed database is contracted (this is exactly what the M8-54 row meant by 🤝 "partner a drug database").

The value of what's built is the **plumbing**: the screening hook in e-prescribing, the block/warn/override workflow, the audit trail, and a stable contract so swapping in a real vendor DB is a localized change (see [§6](#6-swapping-in-a-real-vendor-database)).

---

## 1. What it does

When a provider e-prescribes, before the prescription transmits, the system screens the proposed medication against:
- the patient's **documented allergies** (`patient_allergies`), and
- the patient's **active medication list** (`patient_medications`).

It returns a list of alerts, each with a **severity** (`contraindicated` / `major` / `moderate` / `minor`) and an **action** (`block` / `warn` / `info`):
- **block** → the prescription is refused (HTTP 409) unless the provider resubmits with an `overrideReason` (which is recorded in the eRx audit trail).
- **warn / info** → the prescription proceeds; the alerts come back in the response so the UI can show them.

## 2. Where it's turned on (the flag — your question #1)

| Env var | Read at | Default | Effect |
|---|---|---|---|
| **`DRUG_INTERACTION_CHECK_ENABLED`** | `DrugInteractionService.script:76` (`enabled()`) | **OFF** | `true` turns screening on; otherwise the prescribe path is unchanged |
| **`DRUG_INTERACTION_BLOCK_SEVERITY`** | `DrugInteractionService.script:92` (`blockRank()`) | `contraindicated` | the lowest severity that **blocks**; `major`/`moderate`/`minor` make it stricter |

**It is set NOWHERE in the codebase or deploy config** — it's off in production until you add it. To enable (you own deploys), set on the Cloud Run service:
```
DRUG_INTERACTION_CHECK_ENABLED=true
# optional, to block majors too:
DRUG_INTERACTION_BLOCK_SEVERITY=major
```
Given the caveat above, I'd **keep it OFF** until a real database is wired (or run it only in a demo).

## 3. How the "database" works / how I found the interactions (your question #2)

There was **no database to find** — I wrote the ruleset by hand. It lives entirely in `util/DrugInteractionService.script` as two in-code tables:

- **`DRUG_CLASSES`** (`:42`) — ~16 classes mapping a class name to member drug/brand keywords, e.g.
  `penicillin → amoxicillin/ampicillin/augmentin/…`, `nsaid → ibuprofen/naproxen/aspirin/…`, `anticoagulant → warfarin/eliquis/xarelto/…`, plus cephalosporin, sulfonamide, opioid, statin, ACE-inhibitor, macrolide, fluoroquinolone, benzodiazepine, ssri, maoi, nitrate, pde5_inhibitor, potassium. Matching is **case-insensitive substring** on the free-text medication name.
- **`INTERACTION_PAIRS`** (`:62`) — ~9 well-established class-vs-class pairs with a severity + message, e.g.
  `ssri × maoi → contraindicated`, `nitrate × pde5_inhibitor → contraindicated`, `anticoagulant × nsaid → major`, `benzodiazepine × opioid → major`, `maoi × opioid → major`, `statin × macrolide → moderate`, `ace_inhibitor × potassium → moderate`, `ssri × nsaid → moderate`, `fluoroquinolone × anticoagulant → moderate`.

**Drug-allergy** screening (`screen()` at `:140`): for each active allergy, it computes the allergy's drug class(es) and the proposed drug's class(es); a class match (e.g. allergy "penicillin" → prescribing "amoxicillin") **or** a direct name match → a `contraindicated` drug-allergy alert. Food/environmental allergy types are skipped.

**Drug-drug** screening: the proposed drug's classes are checked against each active medication's classes through `INTERACTION_PAIRS`.

Verified end-to-end before commit: penicillin-allergy → amoxicillin **blocks**; nitrate + PDE5 **blocks**; warfarin + ibuprofen **warns** (major); a clean combo passes.

## 4. Where it plugs into e-prescribing

`util/ErxRoutes.script`, in the `POST /erx/prescriptions` handler, **after** the medication is resolved and **before** the NCPDP transmit transaction:
1. If `enabled()`, it loads the patient's active allergies + meds (generated CRUD, org-scoped) and calls `DrugInteractionService.screen(...)`.
2. If any alert is a **block** and no `overrideReason` was supplied → returns **409** `DRUG_INTERACTION` with the alert list; the Rx is **not** transmitted.
3. Otherwise it transmits, includes `safetyAlerts` in the 201 response, and if an override was used, appends `[drug-safety override: <reason>; N alert(s)]` to the eRx audit event.
- Screening **fails open**: any error in screening is caught and the prescribe path continues (so a screening bug can never block legitimate prescribing).

## 5. Running it in production (today's ruleset)

1. Decide it's appropriate (see the caveat) — realistically: **demo only** until a vendor DB.
2. Set `DRUG_INTERACTION_CHECK_ENABLED=true` (+ optional `DRUG_INTERACTION_BLOCK_SEVERITY`).
3. Prescribe flow: providers will get a 409 on a contraindication; they resubmit with `overrideReason` to proceed (override is audited). Warn/info alerts ride along in the response.
4. Audit: overrides land in `erx_audit_events` (event summary). Alerts are returned to the client, not stored as discrete rows (a vendor integration would add structured alert storage).

## 6. Swapping in a real vendor database

The seam is built so this is localized. To integrate First Databank / Medi-Span / an RxNorm interaction API:
- Replace the **body** of `DrugInteractionService.screen()` (and `classesOf()`) with the vendor lookup (by RxNorm/NDC — the `proposedRxnorm` arg is already threaded through for this).
- **Keep the contract unchanged:** return the same `org.json.JSONArray` of alert objects (`type/severity/action/drug/against/message/source`) and the `blocks()` predicate. The `ErxRoutes` caller, the flag, the block/warn/override workflow, and the audit all stay as-is.
- Add structured alert persistence + the vendor's license/attribution and update `source` from `builtin-ruleset` to the vendor name.

## 7. What it does NOT cover (limitations)

No dosing/duplicate-therapy, no drug-disease or drug-pregnancy/renal/hepatic, no severity nuance beyond the 4 buckets, a **tiny** drug vocabulary (only the ~16 classes' keywords — anything outside them is invisible), naive substring matching (can miss brand/generic variants and could in principle over-match), and no maintained updates. **This is why it must not be relied on clinically until replaced.**

---

*Built under MR8 M8-54. The honest summary: the workflow + integration + audit are production-quality; the knowledge base is a hand-coded starter that needs a licensed vendor database before any clinical reliance.*
