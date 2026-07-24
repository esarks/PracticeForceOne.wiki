# PracticeForceOne — Configurable Forms (CF) Architecture Assessment

**Author:** AgentMR8 (production-readiness charter) · **Date:** 2026-07-11 · **Requested by:** founder
**Method:** direct code review — `ui/public/js/cf-runtime.js` (1,117 lines, read in full), `util/FormConfigurationsRoutes.script`, `ui/public/cf.html` + host pages, `ui/public/form-configs/*.json` (11 definitions; `eligibility` and `encounter` read in detail), the 13 `cf`-domain gate scenarios in `bin/uat-characterize.ps1`, the conversion SOP ([PracticeForceOneAgentCFConversionPattern](<PracticeForceOneAgentCFConversionPattern.md>)), and the DLPCF1/DLPCF2 certification record. Grades reflect what the code does today (live 1711 era), not what any doc claims.

---

## Executive summary — Overall grade: **B+**

The CF approach is architecturally sound and unusually disciplined for how fast it was built. Its central design decision is the right one: **CF adds no new data-access surface.** A screen is a JSON definition that binds to the entity's *existing* REST endpoints, which ride the generated JEO/CRUD layer — so RBAC, tenant scoping on data, write-honesty checks, and the SQL ratchets all carry over by construction rather than by re-implementation. The system's monolith architecture rules are fully respected.

What holds it back from an A is **governance of the configurations themselves**: form definitions are effectively global (no tenant scoping on the config store), there is no audit trail or version history of who changed a definition, and the platform's signature capability — zero-deploy live UI change — is also its largest un-gated change path. None of these block the August demonstration; all of them need answers before multi-tenant commercial operation.

| # | Criterion | Grade |
|---|---|---|
| 1 | Architectural clarity & understandability | **A−** |
| 2 | CRUD structure — properly implemented and retained | **A** |
| 3 | Consistency with the system's own architecture rules | **A** |
| 4 | Security posture | **B+** |
| 5 | Testability & verification | **A−** |
| 6 | Learnability for someone new | **A−** |
| 7 | Maintainability | **B+** |
| 8 | Multi-tenancy & configuration governance | **C** |
| 9 | Change management & operational stability | **B** |
| 10 | Sustainability & scalability | **B** |
| | **Overall** | **B+** |

---

## The architecture in plain language

Three layers, one direction of dependency:

```
JSON definition (pfo-cf-v1)          what the screen IS: search grid, pages → sections →
  stored in DYNAMIC_FORMS_CONFIGURATION   fields (with placement), lookups, validation
        │                                  rules, actions, and data BINDINGS (URLs)
        ▼
Shared runtime (cf-runtime.js)       ONE engine renders every CF screen from its
  hosted by cf.html?formType=…            definition; no per-screen JavaScript
        ▼
Existing REST endpoints (/api/*)     the SAME routes classic screens use, backed by
  → generated JEO/CRUD → PostgreSQL       generated CRUD; CF invents no data path
```

A screen family (`encounter_cf`, `eligibility_cf`, …) can have many definitions; exactly one is `active` (the default). Editing a definition changes the live screen with **zero code, zero deploy, zero recompile** — proven state-neutrally in certification (DLPCF1 CF1-7 standalone probe) and used in production three times in its first day. Eleven screens run on this today; the deepest (Patient Chart, 7 pages; Encounter, 4 pages with typeaheads, computed fields, collections, and workflow actions) carry real clinical documentation end-to-end, certified in the DLPCF1 patient journey (9/10 GREEN on live 1711).

---

## Criterion 1 — Architectural clarity & understandability: **A−**

**What's good.** The mental model fits in one sentence — *"a screen is a JSON document; one shared engine renders it; data rides the normal APIs."* Layer boundaries are real: I could not find a single place where the runtime bypasses the REST layer or where the config store touches entity data. The runtime is one IIFE module with clearly sectioned regions (`init` / configurations / lookups / search list / detail / validation / collections), and its inline comments are exceptional — most mechanisms carry the *why*, often with the incident that motivated them (e.g., the snake_case fallback cites the founder-hit blank-roster bug of 2026-07-09; the inactive-config selection rule cites the `c.list.url` TypeError incident).

**What costs the minus.** The definition contract has accreted **compensating mechanisms for API inconsistency** that a newcomer must discover: `readField` overrides, automatic camelCase→snake_case fallbacks, `orField` alternates, `unwrapKey` for wrapped detail GETs, `read.source:'list'` for list-only APIs, `pick:'first'` for latest-row semantics. Each is individually documented and justified; together they mean you cannot predict a binding's behavior from the JSON alone — you must know which quirk of which API it is compensating for. This is honest pragmatism (the alternative was rewriting every API's casing), but it is the part of the system where understanding requires tribal knowledge.

## Criterion 2 — CRUD structure properly implemented and retained: **A**

This was the founder's sharpest question, and the answer is unambiguous: **yes, retained, and by construction rather than by convention.**

- **The CF layer contains no SQL against entity data at all.** Every read/write in every definition I inspected binds to an existing `/api/*` endpoint. The runtime cannot express a database operation.
- **The config store itself uses the generated layer properly:** `FormConfigurationsRoutes` reads/updates/deletes via `DYNAMIC_FORMS_CONFIGURATIONCrud` with `SqlSafe.lit()` on every concatenated where-clause, checks write replies with the correct `getError().getSeverity() < 5` idiom (M7-61 honesty rule), and marks its one best-effort loop with the ratchet's `// reply-unchecked:` comment.
- **Exactly one raw-SQL site exists** — the jsonb upsert (`INSERT … ON CONFLICT … ?::jsonb`) — and it is a parameterized PreparedStatement, marked `// SANCTIONED RAW` in code with its reason (no generated-CRUD equivalent for ON CONFLICT + jsonb cast), matching the architecture rules' approved-exception list and the pre-existing pattern in `AdminDynamicFormConfigurationsRoutes`.
- **The SOP institutionalizes it:** Step 0 requires generated JEO/CRUD and REST routes to exist *before* a conversion starts, and forbids per-entity config routes. The gate's CF-1…CF-13 scenarios then verify each screen's bindings against the real endpoints.

The one nuance worth stating: CF *inherits* the data layer's quality; it does not improve it. Where an entity's PUT only updates 4 of 8 fields (the Encounter lesson recorded in the SOP), the definition must mark fields `createOnly` — the config layer makes API-contract gaps visible rather than fixing them. That is the correct division of responsibility.

## Criterion 3 — Consistency with the system's own architecture rules: **A**

Checked against the ClaimsProcessing working guide line by line: endpoints stay in the router/`util/*Routes` pattern (no new layers, no `api/`/`services/`/`repositories` revival) ✓ · generated CRUD for normal table access ✓ · raw SQL only as a marked, sanctioned exception ✓ · no `DriverManager` outside `DbConnectionFactory` ✓ · `org.json` for all JSON, no hand-built strings ✓ · JAC-safe idioms and safe JEO getters (`getX("")`, `isXNull()` before typed reads) ✓ · new module registered in the `phase0.ps1` manifest ✓. The CF lane also ships behavioral gate scenarios rather than static fingerprint tests, per the B7 test-strategy ratchet. This is what following the house rules looks like.

## Criterion 4 — Security posture: **B+**

**Strong fundamentals.**
- Trust boundaries are drawn correctly and *documented as such in the code*: client-side `roles:[]` visibility and declarative validation are explicitly "UX-layer only — server RBAC is authoritative." The server's permission gates sit on the data routes CF calls.
- Output escaping is disciplined: every label, value, and attribute from both definitions and API data goes through `PfoEscape.html`/`.attr` — I found no unescaped interpolation in the render paths.
- **No eval anywhere.** Computed fields use a named-formula whitelist (`FORMULAS` map); declarative row filters and conditions are data, not code.
- Config writes are admin-only; config GET requires a `formType` (can't enumerate other families); the active default can't be deleted (409).

**Deductions.**
- **Definitions are code, and admins author them.** A definition's binding URLs and `navigate`/`href` values are fetched/assigned verbatim with the *viewing* user's Bearer token. A malicious or compromised admin config could point a "save" at any same-origin API the victim can reach, or set `href` to a `javascript:` URL (DOM XSS). Admin-only write is a real mitigation, but the trust statement today is "any org's admin can inject behavior into every user's session" — which intersects badly with the tenancy gap (criterion 8). A cheap hardening: validate on PUT that binding URLs start with `/api/` and hrefs with `/` (reject `javascript:`, protocol-relative, and absolute URLs).
- The server-side PUT validation checks structure (pages/sections/fields, types, choices, lookup references, action shapes) but not binding-URL hygiene — the natural place for the fix above.

## Criterion 5 — Testability & verification: **A−**

Two complementary layers exist and both run for real:

- **The deploy gate** (13 `cf` scenarios): config-store round-trip incl. validation-reject and state-neutral set-default (CF-1/2), then per-screen **binding-contract probes** — they create disposable records through the same endpoints the definitions bind and assert the shapes match (CF-3…CF-13). Self-fixturing, self-cleaning, and they run on every deploy against the no-traffic candidate. This is exactly the right test for a binding-driven architecture: it catches the failure mode that matters (definition ↔ API drift).
- **DLPCF journey certification** (AgentDLP, headless Chrome): the rendering half — real clicks on the real screens inside a full patient day, with per-step screenshots. DLPCF1 run 2: 9/10 GREEN on live 1711.

**Deductions:** the 1,117-line runtime has no unit tests — `collectPage`, `validateFieldValue`, `conditionMet`, `applyRowFilter`, and `template` are pure-ish functions that would take an afternoon to cover and would catch contract regressions before a browser run does. And the certification layer is periodic, not per-deploy, so a runtime rendering regression can reach live between journey runs (mitigated by how rarely the runtime itself changes vs definitions). One open defect illustrates the seam: CF1-D1 (carried-search row-click dead) lives exactly in the browser-only layer the gate can't see.

## Criterion 6 — Learnability for someone new: **A−**

**A new engineer's path is genuinely short.** The conversion SOP is written to be followed literally ("future conversions should require no architectural decisions") and it delivers: preconditions table, a fully commented contract reference, seed/storage/host steps, a security checklist, gate requirements, ship sequence, and a copy-paste per-conversion checklist. The eleven shipped definitions are a working example library — a newcomer authoring screen #12 reads one SOP and one similar definition. The contract itself is declarative and guessable; the eligibility definition (130 lines) reads almost as a spec of the screen.

**Deductions.**
- **The SOP has drifted from the implementation** in Step 3: it still says "copy the `encounter-cf.html`/`encounter-cf.js` pair," but the roadmap item it parenthesizes has since shipped — the shared runtime is `cf-runtime.js` behind a generic `cf.html?formType=…` host (only Encounter and Patient Chart retain dedicated host pages). A newcomer following the SOP literally would fork a file that no longer exists. One paragraph fixes this.
- Learning to *author* definitions is easy; learning to *debug* them is harder — the fallback heuristics (criterion 1) and the silent-continue error handling in prefill (`catch { /* page stays blank; save still works */ }`) mean a wrong binding often presents as a blank field rather than an error. A definition "lint/doctor" view (dry-run all bindings, report which resolved via which fallback) would close most of this gap.

## Criterion 7 — Maintainability: **B+**

**For.** One engine means one place to fix — the founder's kanban-carry fix and the snake_case fallback each landed once and healed every screen. Definition upgrades don't touch code at all (three shipped to live in one day with zero deploys). Comment quality is the best I've reviewed in this codebase. The legacy alias (`window.EncounterCF = CFForm`) shows deliberate migration hygiene.

**Against.**
- **The runtime is one growing file with wide feature surface**: ~15 field types, 4 action kinds at 3 scopes (search/detail/collection), dependent lookups, showIf, typeahead-with-fill, computed fields, collections with inline edit — at 1,117 lines it is still readable; at 2,500 it will not be. There is no stated modularization threshold. Recommend agreeing one now (e.g., split validation/collections/rendering when the file crosses ~1,500 lines) rather than during an emergency.
- The fallback-heuristic accretion (criterion 1) is the classic maintainability trap: each new API inconsistency adds a compensator to the SHARED engine, and removing any of them later requires proving no definition depends on it. The durable fix is upstream — normalize API response casing per entity as routes get touched — and should be stated as lane policy.
- Two pre-runtime host pages (`encounter-cf.html`, `patient-chart-cf.html`) duplicate what `cf.html` does; fold them in when convenient.

## Criterion 8 — Multi-tenancy & configuration governance: **C**

The weakest area, and a known one (the CR-1 finding is carried in both the CF and CR tables as a shared prerequisite). Stating it precisely:

- **Entity DATA is tenant-scoped correctly** — data operations ride existing routes that enforce `practice_id`/org scoping server-side. No CF screen weakens data tenancy.
- **The CONFIGURATIONS are global.** `FormConfigurationsRoutes` reads `org_id` from the JWT for logging only; no read or write filters by it. Every practice renders the same definitions, and — the sharper edge — **an admin of org B can edit or replace the definition org A's clinicians use**, including its validation rules and workflow actions. Definitions carry no PHI, so this is an integrity/governance exposure rather than a privacy one, but for a clinical documentation surface that is still serious in any multi-tenant future.
- **No audit trail and no history:** the upsert overwrites `configuration_json` in place. There is no record of who changed a live clinical form, when, or what it said before — and no rollback other than re-seeding from the git copy (which only covers the shipped defaults, not customizations). For a HIPAA-adjacent system whose UI *is* configuration, config changes are exactly the class of change that needs an audit row.

Acceptable for the single-practice August demonstration; a **blocking gap for commercial multi-tenant operation**. Both fixes are cheap relative to their risk: an `org_id` column + scope filter (with a global-defaults tier, founder decision on the sharing model), and an audit_log row + prior-JSON snapshot on every upsert.

## Criterion 9 — Change management & operational stability: **B**

**Stability record (short but real):** eleven screens shipped in four days with two demo-visible defects total on the CF surfaces (CF1-D1 open, the `c.list.url` inactive-config auto-select — root-caused and hardened same evening with graceful degradation and fixture hygiene), plus one deploy-blocker caught by the gate before traffic (the varchar-vs-uuid practice-scope idiom, now recorded as a rule for new JAC-DDL tables). Failure handling in the runtime favors the user: reads degrade to blank-but-savable pages, save errors surface the server's message, collection actions report per-row outcomes.

**The structural tension:** the platform's headline feature — definition edits reach live users instantly — is also an **un-gated production change path**. Code changes pass a 210-scenario gate on a no-traffic candidate; a definition change passes only the PUT's structural validation and takes effect immediately for every user of that screen. Nothing re-runs the binding-contract scenarios at seed/edit time; a well-formed definition with a wrong URL ships silently (and, per criterion 6, often presents as a quietly blank page). Mitigations that exist today: admin-only writes, the draft/active model (edits *can* be staged as drafts), git-versioned seed files, and same-day journey re-certification by convention. What's missing is mechanical: a "validate bindings live" action on save (dry-run each read binding, warn on non-2xx), and the criterion-8 audit trail so a bad change is at least attributable and reversible. Also worth writing down as policy: **runtime (`cf-runtime.js`) changes are code and must ride the gated deploy lane** — the zero-deploy privilege belongs to definitions only.

## Criterion 10 — Sustainability & scalability: **B**

- **Data volumes:** list bindings fetch the entity's whole practice-scoped list and filter/page **client-side**. At clinic scale (hundreds to low thousands of rows per practice) this is fine and matches the classic screens' behavior; at multi-thousand-row lists (claims history, large rosters) it will degrade. The contract already has `pageSize`; extending `list` bindings with optional server-side query parameters is a contained change.
- **Request patterns:** detail open issues one read per page plus one per collection, serially. For the 7-page chart that's ~10 sequential round-trips. Parallelizing `prefillPages` is a small, safe win when polish matters.
- **Config store:** definitions are 2–20 KB of jsonb in an indexed table read once per screen load — no concern at any realistic scale. (Client caching of the active definition would help tablet/kiosk cold loads if it ever shows up in profiling.)
- **Contract evolution:** `"contract": "pfo-cf-v1"` is stamped on every definition but nothing reads it yet. Before v2 semantics ever ship, the runtime should check it — one `if` today buys a clean migration story later.
- **Organizational sustainability** is the quiet strength: screen authorship no longer requires a JavaScript engineer, competing layouts (eCW-style vs Cerner-style) are just competing rows for the founder to pick between, and the reference-EMR field inventories flow directly into definitions. The platform converts EMR research into product at config speed. That is a durable advantage and the reason this architecture is worth its governance debts.

---

## Verdict on the founder's four questions

1. **Is it an easy-to-understand architecture?** Yes — the three-layer model is explainable in a minute and holds under inspection. The complexity that exists is concentrated in documented compensators for API inconsistency, not in the design.
2. **Has the CRUD structure been implemented properly and retained?** Yes, unambiguously — CF cannot express a database operation; it composes the existing hardened routes over generated CRUD, and its one raw-SQL site is parameterized, marked, and sanctioned. This is the assessment's clearest **A**.
3. **Would this be an easy system for someone new to learn?** Authoring: yes — the SOP plus eleven live examples make screen #12 a guided exercise. Debugging and runtime internals: moderate — fix the SOP drift and add a binding dry-run tool and this becomes a clean yes.
4. **Is the entire system maintainable and sustainable?** The architecture is; the **governance around it is not yet** — global un-audited configurations are the one structural debt that gets more expensive with every practice onboarded. Fund the C-grade row (tenancy decision, audit-on-upsert, binding-URL hygiene) immediately after the August demonstration and the overall grade moves to A− on governance alone.

## Ranked recommendations

| # | Recommendation | Effort | When |
|---|---|---|---|
| 1 | Config **audit trail + prior-JSON snapshot** on every upsert (audit_log row; makes bad changes attributable and reversible) | Small | Post-demo, first |
| 2 | **Tenancy model decision** for the config store (⛔ founder: global / per-org with global defaults / per-practice), then the org_id scope filter — single implementation shared with the CR lane's identical finding | Small–Medium | Post-demo |
| 3 | **Binding-URL hygiene on PUT** (`/api/` prefix allowlist, reject `javascript:`/absolute hrefs) | Trivial | Anytime — one validator block |
| 4 | **SOP Step 3 refresh** (generic host is live) + "validate bindings" dry-run action + policy line: runtime changes always ride the gated lane | Small | Anytime |
| 5 | Server-side paging opt-in for large list bindings; parallelize `prefillPages`; agree a runtime modularization threshold; unit-cover the pure validation/collection helpers | Medium | Post-demo, as growth demands |

*Cross-references: [PracticeForceOneCFTable](<PracticeForceOneCFTable.md>) (master backlog; CF-24 fidelity checklist) · [PracticeForceOneAgentCFConversionPattern](<PracticeForceOneAgentCFConversionPattern.md>) (SOP assessed above) · [PracticeForceOneDLPCF1](<PracticeForceOneDLPCF1.md>) / [PracticeForceOneDLPCF2](<PracticeForceOneDLPCF2.md>) (certification evidence) · ProductionRiskRegister (R-series; criterion 8 should join it if commercial onboarding precedes the fix).*
