# PracticeForceOne MR8 Table — Critical Competitive Gap-Closure Plan

**Opened:** 2026-06-26 · **Status:** PLANNING (a menu to choose from; nothing in-flight yet) · **Owner:** **AgentMR8** (proposed) · **Source:** [PracticeForceOneECWDeepDive](<PracticeForceOneECWDeepDive.md>) · **Companion:** [MR7 — ACTIVE](<PracticeForceOneMR7Table.md>) (security/quality hardening).

> **How to use this page (founder).** This is a **pick-list**. Each enhancement is written in plain English — *what you (and your practices) actually get* — with a checkbox to mark the ones you want, a rough size, and what's needed to start it. Skip the engineering detail unless you want it; the "What it takes" line is the short version. Mark **☑** the rows you want and I'll pull them into an active build plan.
>
> **The big idea:** PracticeForceOne wins by being the **money-recovering, click-saving billing-and-workflow brain** — not by copying everything eClinicalWorks does. So the list is ordered by *what makes that real first*. The first three items (M8-1/2/3) unlock the most value for the least work, because the smart-billing engine is **already built** — it's just running on pretend data until you connect one billing network.

**Selection key:** ☐ = not chosen · ☑ = I want this · 💰 = directly makes/recovers money · ⭐ = signature differentiator · 🧱 = table-stakes (needed to be taken seriously) · 🤝 = better to partner/buy than build · ⏸ = recommend defer.
**Size:** S = days · M = weeks · L = months · XL = major program.

> ## 📌 MR8 status log (newest first)
> **2026-06-26 — MR8 OPENED as a founder pick-list (from the ECW deep dive).** Founder: *"plan how we fill the most critical gaps"* + *"make each enhancement easy to understand from a user's perspective so I can choose."* Every row is benefit-first with a checkbox. Nothing started — awaiting selections.

---

## How to read the priority

Think of it as four questions, in order:

1. **Can we recover real money yet?** → Connect one billing network (§1). *Biggest payoff, smallest effort.*
2. **Can we prove it works at a real busy practice?** → One multi-doctor site at volume (§2).
3. **Will buyers’ checklists let them say yes?** → Certification + security toggles (§3).
4. **What stops us losing deals on missing basics?** → e-prescribing, labs, patient reminders (§4–§5). *Plus a “don’t-build-this-yet” list (§6) so we stay focused.*

**My recommended first 3 (highest value, lowest effort):** **M8-1**, **M8-2**, **M8-3** — connect one billing clearinghouse. This single vendor contract turns the whole AI billing engine from a demo into live recovered revenue.

---

## §1 — Turn on real billing (the money-maker) 💰⭐

*Today the smart-billing engine (catches denials, writes appeals, scores risk, learns payer rules) is **fully built but practicing on fake data**. Connect one billing network and it starts working on real claims. This is the highest-value, lowest-effort part of the whole plan.*

| Pick | # | Enhancement | What you get (plain English) | Size · What it takes |
|:--:|---|---|---|---|
| ☐ | **M8-1** | **Connect a billing clearinghouse (send real claims)** 💰 | Your claims actually go out the door to insurers electronically, and you see their acknowledgements come back on the board — instead of the current pretend submission. | **M** · pick + sign one clearinghouse (Availity / Optum / Waystar / Office Ally). *(Do the M7-10 "keep test tools out of production" step first.)* |
| ☐ | **M8-2** | **Real-time insurance eligibility checks** 💰 | When you schedule or check in a patient, the system instantly confirms their coverage is active and shows copay/deductible — so you stop billing dead coverage and surprising patients. | **S–M** · rides on M8-1's connection. |
| ☐ | **M8-3** | **Automatic payment posting from insurers (ERA)** 💰 | When an insurer pays, the money and adjustments post to the right claims automatically, and any denials drop straight into the work queue — no manual keying. | **M** · rides on M8-1's connection. |
| ☐ | **M8-4** | **Switch on the AI denial-recovery loop (live)** 💰⭐ | A denied claim automatically gets an AI-written explanation of *why*, a drafted appeal letter ready to send, and a risk score — every action logged so you can trust it. **This is the feature that sells the product.** | **S** · just needs M8-1/2/3 live + AI toggles on (already built). |
| ☐ | **M8-5** | **Take real patient payments (card / ACH)** 💰 | Patients can actually pay their balance online and at the desk; it posts to their account immediately. (Today it's simulated.) | **M** · pick + sign a payment processor (e.g. Stripe). |
| ☐ | **M8-6** | **Send real patient statements** | Outstanding balances go out as real e-statements / printed statements with a pay link, instead of living only in a report. | **M** · needs a statement/mail vendor (+ M8-5 for the pay link). |

---

## §2 — Prove it at a real, busy practice 🧱

*"It only runs at one small clinic" is the #1 reason a serious buyer hesitates. This section is about putting it in front of real volume and making sure it stays fast and safe.*

| Pick | # | Enhancement | What you get (plain English) | Size · What it takes |
|:--:|---|---|---|---|
| ☐ | **M8-10** | **Go live at one multi-provider practice at volume** 🧱 | A real reference customer: several providers, a full month of real claims and visits, with proof that nothing broke. This is what makes the sales story credible. | **L** · a willing practice + your time onboarding. |
| ☐ | **M8-11** | **Make it stay fast under load** | Dashboards and work queues keep loading instantly even with thousands of claims/patients (fixes spots that currently load everything at once). | **M** · best done under M8-10's real data. (= MR7 M7-14.) |
| ☐ | **M8-12** | **Backup + practiced "restore from disaster" drill** 🧱 | Confidence that if something goes wrong, you can get the data back — proven by an actual rehearsal, not just a setting. | **S** · pick a window to run the drill. (= MR7 M7-31.) |
| ☐ | **M8-13** | **Reduce "only the founder can run it" risk** | Written runbooks + toolchain docs so a second person can deploy and recover the system without you. Protects the business's value. | **M** · ongoing. (= MR7 M7-70/71.) |

---

## §3 — Clear the buyer's checklist (certification & security) 🧱

*Some buyers (especially anyone in insurance/quality programs) won't even look without these. Several are just toggles that are built but turned off.*

| Pick | # | Enhancement | What you get (plain English) | Size · What it takes |
|:--:|---|---|---|---|
| ☐ | **M8-20** | **Government EHR certification (ONC/Cures) path** 🧱 | The official certification badge that lets practices use PFO for insurance/quality programs and satisfies procurement. First step = a costed plan + the first requirement closed. | **XL** · your decision on cost/timeline + which customer segment demands it. |
| ☐ | **M8-21** | **Turn on role-based permissions in production** 🧱 | Staff only see/do what their role allows (biller vs front-desk vs provider). The framework's built — this switches it on with a safety net. | **S–M** · you sign off the permission matrix. (= MR7 M7-17.) |
| ☐ | **M8-22** | **Extra encryption of the most sensitive data** | Stronger at-rest protection of the most sensitive patient fields — useful for security reviews and BAAs. | **M** · a design decision on scope. |
| ☐ | **M8-23** | **Bulletproof audit trail (never drops a record)** 🧱 | Every access to patient data is recorded reliably and can't be quietly lost — what HIPAA audits expect. | **M** · builds on the M8-21 work. (= MR7 M7-72.) |
| ☐ | **M8-24** | **Standards-based records export (USCDI / C-CDA / FHIR)** | Patients and other systems can get a clean, standard copy of the record — required for certification and interoperability. | **M** · scoped by M8-20. |

---

## §4 — Clinical basics every practice expects 🧱

*If a practice uses PFO as their main system, these are table-stakes. Like §1, they're built as ready-to-connect seams — connecting them is integration, not a rebuild.*

| Pick | # | Enhancement | What you get (plain English) | Size · What it takes |
|:--:|---|---|---|---|
| ☐ | **M8-30** | **Real e-prescribing (send Rx to pharmacies)** 🧱 | Providers send prescriptions electronically to real pharmacies through the national network (Surescripts), instead of the current simulation. | **L** · Surescripts certification + contract. |
| ☐ | **M8-31** | **E-prescribe controlled substances (EPCS)** | Legally send controlled-substance prescriptions electronically (needs identity-proofing + DEA-compliant security). | **M** · after M8-30 + certification. |
| ☐ | **M8-32** | **Controlled-substance database check (PDMP)** | Before prescribing a controlled drug, the provider sees the state's prescription history — a safety/compliance must in many states. | **M** · after M8-30 + state access. |
| ☐ | **M8-33** | **Prescription refill handling** | Pharmacy refill requests come in, the provider approves, and it's sent back — a normal daily workflow that's not built yet. | **M** · after M8-30. |
| ☐ | **M8-34** | **Real lab orders & results** 🧱 | Order labs to LabCorp/Quest and get structured results back onto the chart automatically (today it's simulated). | **M–L** · a lab interface contract. |
| ☐ | **M8-35** | **Imaging/radiology orders** | Order X-rays/MRIs and receive the report back on the chart. | **M** · after the lab pattern (M8-34). |

---

## §5 — Keep patients engaged (compete with healow) 🧱🤝

*eClinicalWorks' patient app is a big selling point. We don't need to match all of it — just the pieces that **fill the schedule and cut no-shows**, which compound our workflow edge. Video and a phone app are better to buy/partner than build.*

| Pick | # | Enhancement | What you get (plain English) | Size · What it takes |
|:--:|---|---|---|---|
| ☐ | **M8-40** | **Appointment reminders (text / email / voice)** 💰 | Automatic reminders cut no-shows (each no-show is lost revenue) and let patients confirm or reschedule with a tap. High return for low effort. | **S–M** · a messaging vendor (Twilio/SendGrid). |
| ☐ | **M8-41** | **Patients book their own appointments online** 💰 | Patients self-schedule into real open slots; the booking lands on your workflow board automatically — fewer phone calls, fuller schedule. | **M** · you set the booking rules/guardrails. |
| ☐ | **M8-42** | **Secure two-way messaging with patients** | Patients and staff message securely through the portal, and each message becomes a tracked task so nothing gets dropped. | **M** · builds on the reliable-audit work (M8-23). |
| ☐ | **M8-43** | **Release lab results to the patient portal** | Providers release results to patients online (instead of phone tag), on the provider's terms. | **M** · after real labs (M8-34). |
| ☐ | **M8-44** | **Telehealth video visits** 🤝 | Launch a video visit right from the appointment. **Recommend partnering** a video provider (Zoom/Twilio/Doxy) rather than building. | **M** · your build-vs-partner call. |
| ☐ | **M8-45** | **Patient phone app** 🤝⏸ | A native iOS/Android app. **Recommend defer** — a phone-friendly web version covers most of it far cheaper. | **L** · strategy decision first. |

---

## §6 — Recommend NOT building yet (so we stay focused) ⏸

*These are real gaps, but chasing them now trades our winning edge for a losing race against a 25-year incumbent. Listed so the choice is **deliberate, not forgotten.** Default recommendation: skip for now.*

| Pick | # | Enhancement | What you get (plain English) | Recommendation |
|:--:|---|---|---|---|
| ☐ | **M8-50** | **AI ambient scribe (auto-writes the visit note)** | Listens to the visit and drafts the note (eCW's big "Sunoh.ai" feature). | 🤝 **Partner**, don't build — our edge is billing-AI, not note-AI. Revisit after §1. |
| ☐ | **M8-51** | **Population health / quality reporting (MIPS/HEDIS)** | Tracks care gaps and quality measures across patient populations. | ⏸ **Defer** — matters for value-based-care buyers, who aren't our first target. |
| ☐ | **M8-52** | **Hospital/regional record sharing (HIE)** | Pulls/pushes records to Carequality/CommonWell networks. | ⏸ **Defer** to after certification (M8-20). |
| ☐ | **M8-53** | **Deep specialty content (order sets, growth charts, etc.)** | Specialty-specific clinical templates and tools. | ⏸ **Build per customer** — only what the first real specialty client needs. |
| ☐ | **M8-54** | **Drug-interaction safety alerts (server-side)** | Automatic drug-drug / drug-allergy warnings from a licensed drug database. | 🤝 **Partner a drug database** when e-prescribing (M8-30) goes live. |
| ☐ | **M8-55** | **Custom report builder / scheduled BI** | Let users build their own custom reports and dashboards. | ⏸ **Defer** — current dashboards cover the wedge. |

---

## At-a-glance: my recommended starting picks

If you want a fast, high-ROI path, choose these and we'll sequence them:

1. ☐ **M8-1 + M8-2 + M8-3** — connect one billing network *(turns the AI billing engine into real money)*
2. ☐ **M8-4** — switch on live AI denial-recovery *(the feature that sells)*
3. ☐ **M8-10** — prove it at one busy multi-doctor practice
4. ☐ **M8-21** — turn on role permissions *(quick, clears a security checkbox)*
5. ☐ **M8-40** — appointment reminders *(quick, cuts no-shows = money)*
6. ☐ **M8-30** — real e-prescribing *(table-stakes for clinical use)*
7. ☐ **M8-20** — start the certification plan *(long, so start early)*

> **One caution before §1 goes live:** do the MR7 "separate test tools from the real system" step (M7-10) first — we don't want real billing/payment credentials in a system that still carries test/reset tools. It's a small prerequisite, not a blocker.

---

*Mark the rows you want (☑) and tell me — I'll convert your picks into an active, sequenced build plan with owners and deploy steps. Derived from [PracticeForceOneECWDeepDive](<PracticeForceOneECWDeepDive.md>); hardening dependencies live in [MR7](<PracticeForceOneMR7Table.md>).*
