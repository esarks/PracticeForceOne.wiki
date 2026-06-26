# PracticeForceOne — From One-Bus Disaster to Maintainable Product, and the Open-Source Question

**Date:** 2026-06-12 · **Author:** Agent1 · **Companion to:** [PracticeForceOneMR4PostAssessment](<PracticeForceOneMR4PostAssessment.md>) (the architecture grade card; this document covers continuity, governance, and licensing)

**The questions asked:** (1) What will it take to move this project from a one-bus disaster to a maintainable product? (2) Should it become an open-source project so other clinics can use it — pros and cons — given the hard constraint that it will **never be open to public modification**: the founder plus a small trusted team always hold control?

---

## Part 1 — The Bus-Factor Inventory: what actually dies with the bus today

Honest accounting first. "Bus factor 1" here is not a metaphor about code style — there are concrete single points of failure, and several are not in the code at all:

| # | Single point of failure | Today's reality | If the bus hits |
|---|------------------------|-----------------|-----------------|
| 1 | **The JAC toolchain** | `jac2020 v2019.10.15`, licensed to Architects of Software Design, Corp. — i.e., **your own IP**. One person on earth fully understands the generator; the team patches its output with local scripts (`inject-uid-update-helper.py`) | Nobody can evolve the persistence layer; the product is frozen at its current schema behavior |
| 2 | **The build/deploy host** | Historically deploys ran from one personal Windows PC with `gcloud` authed as one personal account (ptm@esarks.com), with a PowerShell queue runner on that PC. **→ LARGELY RESOLVED (2026-06-14 cutover):** the canonical deploy is now a hermetic Cloud Build pipeline (`app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml`) that builds the JAC data layer + router from source in a Linux container, deploys a no-traffic candidate, runs the uat-characterize gate, and promotes only on green. The legacy PC path (`bin/ci-deploy.ps1` / `enqueue-deploy.ps1`) is now **break-glass only**. **Founder decision (2026-06-12): the working copy stays in PC OneDrive permanently** — mitigated by push discipline (the pipeline builds only from the repo, never the PC tree), "Always keep on this device" pinning, periodic `git fsck` | Deploys now survive the PC (anyone with repo write ships via the Cloud Build pipeline). Residual by choice: the *authoring* environment remains the PC/OneDrive; GitHub is the recovery copy |
| 3 | **Cloud accounts & domains** | One GCP project (`claimsprocessing`) under one owner identity; Network Solutions account for both domains; Firebase Hosting; Secret Manager — all keyed to the founder | Certificate renewals, DNS, billing, secrets rotation all stall; eventually the product goes dark |
| 4 | **The JAC dialect knowledge** | `.script` syntax, JAC-safe regex forms, JEO getter null-traps, the reply-Jeo error model — documented in fragments (CLAUDE.md, AGENTS.md narratives) but learned only by doing | A competent Java engineer cannot safely modify a route module for weeks-to-months |
| 5 | **Operational recovery knowledge** | Queue-runner wedge recovery, account-wipe restore (PBKDF2 INSERT recipe), conn-pool exhaustion diagnosis — all proven procedures, all recorded as *incident narratives* in AGENTS.md, none as runbooks | Each incident becomes a research project instead of a 10-minute procedure |
| 6 | **Founder-gated decisions** | Feature flags, RBAC matrix sign-off, Cloud SQL tier, alert channels — all serialize through one person | The roadmap stalls even with capable agents available |
| 7 | **The database** | One Cloud SQL instance, no operator-tested backup/restore, three unattributed data-destruction events in 48h | Data loss is permanent; there is no second copy of the *product's state* |

Note what is **not** on this list: the application code. The code is actually in decent continuity shape — it's in git, on GitHub, with extraordinary written history. The bus-factor problem is concentrated in **toolchain, infrastructure identity, and tacit knowledge**.

## Part 2 — The path to a maintainable product

Phased, ordered by what buys the most survivability per unit of work. Tier 0 of the MR4 Post-Assessment (environment split, backups, generator error-propagation, lockout+alerts) is assumed and not repeated — this is the continuity overlay on top of it.

### Phase A — Make the bus survivable (weeks, mostly configuration and writing)

1. **Detach the pipeline from the personal PC. → LARGELY DONE (2026-06-14 cutover).** CI/CD now runs as a hermetic Cloud Build pipeline (`cloudbuild-deploy.yaml`): the build, no-traffic candidate deploy, uat-characterize gate, and promote-on-green become a cloud pipeline anyone authorized can trigger; the legacy PC queue-runner path is now break-glass only. *(Amended per founder decision 2026-06-12: the repo does NOT leave OneDrive — the working copy stays on the founder's PC permanently; the pipeline's hermetic build guarantees nothing from the PC tree leaks into a deploy.)*
2. **Break the identity monopoly.** GCP: a second Owner (or better, group-based IAM with at least two humans); billing contacts plural; domain registrar account with shared escrow of credentials; Secret Manager access for the maintainer team. A sealed "continuity envelope" (registrar, GCP, GitHub org, JAC license) held by a second person you trust.
3. **Runbooks.** Extract the five proven recovery procedures from AGENTS.md narratives into `docs/runbooks/` (deploy-queue wedge, account restore, conn-exhaustion, migration apply, cert/DNS). This is days of writing — the content already exists.
4. **Tested backups.** Automated daily Cloud SQL backups + one *rehearsed* restore. Bus factor for data is currently zero copies of proven recoverability.

### Phase B — Make the knowledge transferable (1–2 months, overlaps Phase A)

5. **The JAC handbook.** One document that teaches a Java engineer the dialect: script structure, the generation pipeline, JEO/CRUD call patterns, the reply-error model, the known traps. Plus: **bring the JAC generator sources into version control alongside the app** (they are your IP — there is no licensing obstacle, only packaging work), with the patch scripts retired into the generator itself.
6. **A second human maintainer.** Everything above makes this *possible*; nothing makes it *real* until one person who is not the founder has shipped a change end-to-end (module edit → gate → deploy → post-deploy validation) without founder involvement. Hire or contract for exactly this milestone.
7. **Onboarding path.** README that actually onboards: prerequisites, local stack (once it exists), how to run the gate, how to deploy, where the docs live. Target: a new engineer ships a trivial route change in week one.

### Phase C — Make the product self-supporting (the MR5 quarter)

8. Execute MR4 Post-Assessment Tiers 0–1 (environment split, backups, generator fix, middleware, migrations-in-pipeline, local test stack). Every one of those reduces the *need* for heroics, which is the other half of bus-factor: a system that doesn't have incidents doesn't need the one person who can handle incidents.

**Reality check on cost:** Phases A+B are mostly not engineering — they are configuration, writing, and one hire/contract. The total is on the order of one focused quarter alongside MR5 Tier 0. The single most leveraged item is #1 (pipeline off the PC); the single most important is #6 (a second human who has actually done it).

---

## Part 3 — The Open-Source Question

### First, untangle two things that are commonly conflated

- **License** (what others may legally do with the code) and **governance** (who may change *your* copy) are independent. Your constraint — "never open to public modification, founder + small team hold control" — is a **governance** choice, and it is fully compatible with open source. The canonical precedent is **SQLite**: public-domain code, used everywhere, and the project **accepts no outside contributions at all**. "Open source" obligates you to let people *use, read, and fork* the code — it never obligates you to merge anyone's pull request, run a community, or take feature requests.
- So the real decision is not "open vs. closed governance" (you've decided: closed, and that's a respected model). The decision is **what usage rights to grant strangers**, which splits into three workable postures:

| Posture | License examples | What a clinic can do | What a competitor can do |
|---|---|---|---|
| **A. Stay private** | n/a | Nothing without a contract with you | Nothing |
| **B. Source-available, non-compete** | FSL (Functional Source License), BSL 1.1, Elastic License 2.0 | Read, self-host, use internally, audit | **Cannot** offer it as a competing service; FSL/BSL auto-convert to true open source after 2–4 years |
| **C. True open source, copyleft** | AGPL-3.0 | Everything in B, plus redistribute | **Can** host it for clinics commercially — but must publish all their modifications (AGPL closes the SaaS loophole) |

Permissive licenses (MIT/Apache) are not on the table for you — they would let a Waystar-class competitor absorb the work silently — so I exclude them.

### Pros of opening the source (B or C)

1. **It is the cheapest bus-factor insurance that exists.** Whatever happens to you, the company, or the GCP project, every clinic and contributor-of-record has a complete copy, legally usable. For *healthcare* customers this matters doubly: a clinic betting its revenue cycle on a small vendor will ask "what happens if you disappear?" — "you have the source and the legal right to run it" is the strongest possible answer, far stronger than code escrow.
2. **Trust and auditability sell in healthcare.** Clinics' security reviewers, consultants, and IT staff can read the tenancy code, the audit logging, the PHI handling. For a product whose differentiation includes "you're not locked into Epic/Waystar economics," inspectable source *is* the brand promise made literal.
3. **Free security review.** This codebase has the classic small-team blind spots (the unescaped where-clause sites, the CORS `*`, the lockout gap from the assessment). Eyes find these. Note the honest converse in cons #3.
4. **Recruiting and succession.** The "small trusted team who hold control" has to come from somewhere. An open repo is how solo-founder projects attract the two or three serious people who become that team — they can evaluate the work before either side commits. Closed-source hiring for a proprietary JAC dialect is a much harder sell.
5. **Adoption flywheel without support obligation.** Self-hosting clinics cost you nothing contractually (no BAA with you — they host, their infrastructure, their BAA with their cloud). Some fraction convert into paying customers for your hosted version, support, or certification help — the standard open-core revenue path, which your posture (control retained) keeps fully open.
6. **It forces the hygiene you need anyway.** Publishing requires scrubbing secrets, separating config from code, writing the onboarding docs — i.e., Phase A/B above. The deadline pressure of "we're publishing" is genuinely useful.

### Cons of opening the source

1. **The competitor question — real but smaller than feared.** Under FSL/BSL (posture B), commercial competition with the code is flatly prohibited for the license window; under AGPL (posture C) a competitor *can* host it but must publish their modifications, and the operational reality (the codebase needs JAC fluency, the docs, the gate infrastructure) makes a drive-by commercial fork unattractive. The bigger truth: your moat was never going to be source secrecy — it's the operational knowledge, the certification path, and velocity.
2. **One-way door.** You can re-license *future* versions, but code published under B or C stays available forever. If a future acquirer wants exclusive IP, published history complicates (not kills — BSL/FSL companies get acquired routinely) the story.
3. **Publishing exposes today's weaknesses to attackers too.** The assessment's findings (no lockout, unescaped clauses, the staging endpoints) would be readable by anyone — and PFO instances are internet-facing healthcare targets. **This is the strongest argument for sequencing: harden first, publish second.**
4. **The repository's history cannot ship as-is.** The git history and working docs contain infrastructure IPs, internal incident detail, UAT credentials in scripts, agent operational logs (AGENTS.md), and at least one hardcoded dev credential. Publishing means a **fresh-cut public repo** (squashed initial commit, secrets externalized, internal docs separated) — a real but bounded effort, and worth doing for hygiene regardless.
5. **Expectation management costs.** Even with closed governance, public users file issues, report bugs, and email. SQLite handles this with a forum and a firm contribution policy; you'd need the same one page of policy and the discipline to ignore what you choose to ignore. It is a real, small, permanent tax.
6. **Open source confers zero regulatory standing.** Clinics using an EHR for billing/incentive programs care about ONC certification, payer enrollment, clearinghouse agreements. Publishing code does not advance any of that, and self-hosted clinics may *assume* more readiness than exists. The docs must be blunt about what PFO is and is not certified for.
7. **JAC has to come along.** The product does not build without jacBuild24. Since JAC is your IP this is solvable by decision rather than negotiation — but it *is* a decision: either JAC publishes under the same posture (making "Architects Companion" itself a visible project), or you publish generated-output-plus-app and keep the generator private (workable — the generated `data/*.script` files are in-repo — but weakens pro #1 since forks couldn't regenerate the data layer). Recommend the former; it also forces the Phase B generator work.

### Recommendation

**Yes in direction, not yet in timing, and posture B (FSL) over C.**

1. **Now → +1 quarter:** Execute Phase A/B continuity work and MR5 Tier 0 hardening. Do not publish a codebase whose assessment-documented weaknesses are unfixed and whose pipeline runs off one PC. During this window: register the **PracticeForceOne trademark** (you keep the name regardless of license — this is what actually prevents confusing competitor forks), and cut the clean public-repo skeleton (secrets out, fresh history) even if it stays private.
2. **Then publish under FSL-1.1** (Functional Source License: source-available, internal/self-host use free, commercial competition prohibited, **auto-converts to Apache-2.0 after 2 years**). This gives clinics the read/audit/self-host/survivability benefits, gives you an absolute legal answer to commercial forks during the window when you're small, and — via the automatic conversion — makes the long-term open-source commitment credible without trusting your future self. If you later want stronger ideological open-source standing, AGPL is the move; FSL → AGPL is an easy later step, the reverse is impossible for shipped code.
3. **Governance: SQLite model, stated openly.** A one-page `GOVERNANCE.md`: "PracticeForceOne is maintained exclusively by Architects of Software Design and its designated maintainers. We do not accept external code contributions. Bug reports and security disclosures are welcome at <channel>." This is your stated constraint, it is a proven model, and saying it up front costs nothing and prevents every painful pull-request conversation later.
4. **Publish JAC with it** under the same license. It converts your largest diligence liability ("a 2019 black-box generator") into a visible, documented project — and it is the single act that most reduces bus-factor #1.

---

## Part 4 — Monetization: how you make money under this posture

The FSL/source-available recommendation is not charity — it is a business structure. The license's core economic property: **clinics may use and self-host free; nobody but you may offer PracticeForceOne commercially.** That reserved right — commercial hosting and services — is the product. Scenarios below, roughly in order of fit for a founder + small team; they compose rather than exclude each other.

### Scenario A — Hosted SaaS ("you run nothing, we run everything") — *the backbone*

Clinics that can self-host are rare; the license makes them your marketing, not your loss. Everyone else pays for the hosted edition: you operate it (GCP), they subscribe.

- **Pricing anchors from the market you're in:** practice-management/EHR+RCM software runs **$300–$700 per provider per month** (Tebra, AdvancedMD class); athenahealth-style pricing is a **% of collections** instead. A 3-provider clinic at $400/provider = $14.4k/yr per clinic; 50 such clinics ≈ **$720k ARR** on infrastructure that costs you a few hundred dollars a month per tenant at this scale.
- **What it requires:** exactly the MR5 launch checklist (environment split, backups, alerting) — the monetization plan and the hardening plan are the same plan.
- **Fit:** strongest. Recurring, margin-rich, and the open repo converts evaluators into subscribers ("we tried it self-hosted, we'd rather pay you to run it").

### Scenario B — Support & maintenance subscriptions for self-hosters — *the Red Hat play, sized honestly*

Self-hosting clinics (or the IT consultancies serving them) buy an annual subscription: priority fixes, upgrade assistance, security advisories, a support SLA. Anchor: **$5k–$25k/yr per organization** depending on size. Low volume but near-zero marginal cost, and it converts the freeloader objection into a funnel. Don't build the business on it — self-hosters in this niche will number in the dozens, not thousands — but never leave it unpriced.

### Scenario C — Implementation, migration & enrollment services — *the wedge*

Every clinic that adopts *any* PM/EHR pays for onboarding: data migration from the incumbent, payer enrollment, clearinghouse setup, EDI testing, staff training. Typical market rates: **$5k–$50k per implementation**. This is high-touch and doesn't scale with a small team — but it is immediate cash at exactly the moment a clinic commits, it funds the early years, and every engagement hardens the product. Productize it over time (migration tooling, self-serve enrollment flows) so it converts from services revenue into SaaS margin.

### Scenario D — Full-service billing: become the RCM company — *highest revenue per client, different business*

Use PracticeForceOne as the internal platform of a billing service: clinics hand you their revenue cycle, you charge the industry-standard **4–9% of collections**. A single 3-provider primary-care clinic collecting $1.5M/yr at 6% = **$90k/yr from one client** — an order of magnitude more than its SaaS subscription. The catch: you're hiring billers and certified coders; it's an operations business with software margins only on the tooling. **Realistic version for a small team:** run 2–5 anchor clients as the flagship proof ("our own billers run on this"), let it fund development, and treat scale-out as a decision for later — or as the thing a partner/acquirer buys.

### Scenario E — White-label / platform licensing to billing companies and MSOs — *the multiplier*

Independent billing companies (thousands of them, mostly on rented Kareo/CollaborateMD seats) and management-services organizations license PracticeForceOne as the platform under their own brand: per-seat or per-provider pricing, or revenue share. They bring the clinics and the operations staff; you bring the platform. This is how a two-person product company serves 500 clinics without hiring 50 people. FSL is what makes it work: they *cannot* take the code and run it themselves commercially — the license forces the partnership. Anchor: **$100–$250/provider/month wholesale**, their margin on top.

### Scenario F — AI features as metered, hosted-only add-ons — *natural open-core line*

The AI surface (denial reasoner, appeal drafter, coding assistant, biller copilot) already requires external model APIs and your keys — it is *operationally* hosted-only regardless of license. Price it as usage-metered add-ons on any tier (including self-hosters, who call your AI endpoint): per-appeal-drafted, per-claim-scored, or a flat AI seat fee (**$50–$150/provider/month** is where competitors are landing). This is the cleanest open-core boundary because it follows a real cost line rather than an artificial feature wall — nobody resents paying for something that visibly consumes a frontier model.

### Scenario G — Dual licensing / commercial exceptions — *opportunistic*

Under FSL, anyone wanting rights the license withholds (a competitor wanting to host it, a vendor wanting to embed it, an acquirer wanting exclusivity on a component) must buy a commercial license from you. Not a pipeline you can forecast — but a door only the IP holder can open, occasionally worth real money (this is also where JAC itself could be licensed as a development platform, a small but nonzero adjacent market).

### Scenario H — Transaction-line margins — *later, at volume*

Clearinghouse fees, patient-statement mailing, payment processing, eligibility checks — the per-transaction plumbing of RCM all has resale margin (fractions of a cent to tens of cents per transaction, but on *every* claim of *every* tenant). Negligible at 10 clinics, meaningful at 200, and the standard way mature PM platforms quietly double their per-customer revenue. Build the metering now (you already audit-log everything); negotiate reseller terms when volume justifies it.

### A trap to name and avoid

**Do not monetize data.** Aggregated "benchmarking insights" from tenant PHI is the obvious-looking healthcare revenue stream and it is a reputational and regulatory minefield for a small company — one consent mistake undoes everything the open, auditable posture bought you. If ever pursued, it's an opt-in product years away, not a plan.

### The composite that fits you

**Year one:** C funds the build (every early clinic pays for implementation), A is the product (hosted SaaS at per-provider pricing), F starts metering from day one, B is priced but passive. **Year two+:** D as a small flagship operation if the appetite exists, E as the scale lever — one good billing-company partnership outsells a year of clinic-by-clinic sales. G and H accumulate opportunistically. Under this composite, the open repo is not the thing you sell — it is the top of the funnel, the trust signal, and the reason a clinic's consultant recommends you over a closed incumbent; the money is in *operating* the product (A, D), *multiplying* it (E), and the *metered intelligence* inside it (F) — all rights the FSL reserves exclusively to you.

---

**Net judgment:** the open-source question and the bus-factor question are the same question. Every step that makes the project survivable without you (pipeline off the PC, JAC documented and versioned, runbooks, second maintainer, clean repo) is also a prerequisite for publishing — and publishing, in turn, is the strongest finishing move for survivability, because it puts the product's continued existence beyond any single account, machine, company, or person. Sequence: harden → continuity → publish FSL → grow the small team from the people the published project attracts.

*Companion grading and the technical work program: [PracticeForceOneMR4PostAssessment](<PracticeForceOneMR4PostAssessment.md>). Bus-factor inventory items reference live findings as of build 1580, 2026-06-12.*

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classification: marketing / strategy narrative (open-source posture, governance, monetization, bus-factor analysis) — content is largely evergreen; prose, tone, and recommendations left intact.
- Corrected the one stale delivered-vs-planned fact: the "detach the pipeline from the personal PC" work (bus-factor item #2 and Phase A item #1) was described as "BEING FIXED IN MR5 / IN PROGRESS / started 2026-06-12." That shipped at the 2026-06-14 cutover — the canonical deploy is now the hermetic Cloud Build pipeline (app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml), and the legacy PC queue-runner path (bin/ci-deploy.ps1 / enqueue-deploy.ps1) is now break-glass only. Reworded both spots to reflect the delivered state while preserving the founder OneDrive decision.
- Left the dated header (Date: 2026-06-12) and the footer "as of build 1580, 2026-06-12" stamp unchanged: they are legitimate historical as-of markers for a dated narrative, not live-state claims.
- Note (no edit needed): Phase A/B recommendations (runbooks into docs/runbooks/, JAC into version control, second maintainer) remain valid strategy framing even though some adjacent work (RB-201..204 runbooks, M7-71 OPERATIONS.md) has since landed; these are aspirational program items, not status assertions, so left as written.
