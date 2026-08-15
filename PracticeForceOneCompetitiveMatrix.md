# PracticeForceOne — Competitive Mapping (2026-08-15)

**AgentFuture.** Companion to [PracticeForceOneMarketSurvey](PracticeForceOneMarketSurvey).

**8 vendors × 12 decision-driving capabilities**, deliberately *not* the 40 × 60 (2,400 cells) design —
that produces confident-looking unverifiable data that decays in months. Every cell is evidence-tagged.

## Evidence legend — read before using any cell

| Tag | Means |
|---|---|
| **`V`** | VERIFIED — official source fetched this session |
| **`R`** | REPORTED — vendor marketing / comparison content from the founder's sweep. **Vendor marketing is a claim, not a capability.** |
| **`U`** | UNKNOWN — not established. **Stays UNKNOWN.** |

**PFO's column uses the fleet's own states — `PROVEN` / `LIVE` / `BUILT` / `ABSENT` — never intent.**
Scoring PFO on design while scoring competitors on shipped product is the single easiest way to make
this document lie.

**Honest limitation up front:** most competitor cells are `R`. This matrix's value is the **shape it
reveals**, not cell-level precision. Do not quote a single cell in a sales conversation.

---

## THE MATRIX

Vendors: **eCW** eClinicalWorks · **OPT** OptiMantra · **ATH** athenahealth · **TEB** Tebra ·
**ELA** Elation · **MOD** ModMed · **AR** Aesthetic Record · **CER** Cerbo

| # | Capability | eCW | OPT | ATH | TEB | ELA | MOD | AR | CER | **PFO** |
|---|---|---|---|---|---|---|---|---|---|---|
| 1 | **ONC certification (market-entry gate)** | U | U | U | U | U | U | U | U | **ABSENT** |
| 2 | One patient identity across medical + aesthetic | U | R | U | U | U | R | U | U | **LIVE** |
| 3 | Cash-pay + insurance in one encounter | U | R | U | U | U | R | R | R | **BUILT** |
| 4 | Lot / expiration inventory | U | R | U | U | U | U | R | U | **BUILT** |
| 5 | POS / retail | U | R | U | U | U | R | R | U | **BUILT** |
| 6 | Memberships / packages / recurring | U | R | U | U | U | U | R | U | **ABSENT** |
| 7 | Clinical photography (governed) | U | U | U | U | U | R | R | U | **ABSENT** |
| 8 | **Operational work surface (control tower)** | U | U | U | U | U | U | U | U | **LIVE** |
| 9 | Documentation AI / inference | R | U | R | U | R | R | U | U | **LIVE** |
| 10 | RCM depth (claims → denials → ERA) | R | U | R | R | U | R | U | U | **LIVE** |
| 11 | Recall / patient engagement | R | R | R | R | R | R | R | U | **BUILT** |
| 12 | Incumbency / switching cost *(against PFO)* | **HIGHEST** | Low | High | Med | Med | High | Med | Low | — |

**Nine of twelve rows are `U` for most vendors.** That is the finding, not a gap in the work: **we do
not actually know where we stand.** Any claim of uniqueness today rests on not having looked.

---

## WHAT THE SHAPE SHOWS

### The market splits into two clusters that do not overlap

**Cluster A — general ambulatory** (eCW, athenahealth, Tebra, Elation): deep RCM, certified,
engagement, documentation AI. **Rows 4–7 are largely absent** — inventory, POS, memberships and
clinical photography are not what these products are for.

**Cluster B — aesthetics / wellness** (Aesthetic Record, Cerbo, partly ModMed): inventory, POS,
photos, memberships, cash-pay. **Row 10 is largely absent** — no serious insurance RCM.

**OptiMantra is the only vendor with meaningful presence in both**, which is exactly why the survey's
#2 ranking is right and why it is the single most important competitor to study.

### PFO's white space is the intersection — and so is its risk

PFO's thesis is *rows 2 + 3 + 4 + 5 + 10 on one patient identity*. The matrix supports that as
genuine white space. **Two cautions that matter more than the encouragement:**

1. **The intersection may be a small market.** A segment nobody serves is sometimes a segment that
   isn't worth serving. **OptiMantra's existence is the only external evidence that it is real** —
   which is also why it should be studied rather than dismissed as a smaller competitor.
2. **PFO is weakest exactly where Cluster A is strongest.** Rows 1, 10 and 12: not certified, RCM
   live-but-young, and facing the highest switching cost in the market at the one clinic it has.

### Row 1 can void the entire matrix

If a practice bills insurance and participates in CMS quality programs, **CEHRT status can filter PFO
out before any capability is compared.** PFO could win rows 2–11 and still be ineligible.

**Resolution method (cheap, not yet done):** search [CHPL](https://chpl.healthit.gov/) by developer
name for each vendor and record edition + certified criteria. CHPL is a JS application and could not
be queried by fetch this session — **it needs a browser or the CHPL REST API**, and it is the highest
value-per-hour research remaining in this document.

### Row 8 is PFO's claim and nobody has checked it

Every competitor cell is `U` — **including PFO's competitors' worklists, inboxes and denial queues,
which certainly exist.** The open question is not *"does PFO have a control tower"* but *"is a
competitor's work queue already close enough that a buyer sees no difference?"*

**That question is answerable only by seeing a competitor's daily-operations screen** — trial, demo,
recorded walkthrough, or a clinician who has used both. Until then row 8 is **the differentiation
thesis, not a differentiator.**

---

## WHAT I WOULD DO NEXT, IN ORDER

1. **Resolve row 1 for all 8 vendors via CHPL.** Cheapest, most decision-changing, and it may reorder
   the threat ranking outright.
2. **Get inside OptiMantra** — trial or demo. It is the only vendor spanning both clusters, and the
   only external validation that PFO's segment exists.
3. **Resolve row 8 for eCW and athenahealth.** These two determine whether PFO's headline
   differentiation survives contact with an incumbent.
4. **Then, and only then, widen the matrix.** Deepening a matrix whose top row is unknown is motion,
   not progress.

## THE STRATEGIC READ

Cluster A vendors would have to build inventory, POS, photography and memberships to reach PFO's
position — **plausible but off-strategy for them.** Cluster B vendors would have to build insurance
RCM — **harder, and further from their buyer.** OptiMantra is trying to do both.

**So the defensible position is not "PFO does more." It is that PFO's combination is one nobody else
has strong commercial reason to assemble** — and that only holds while the intersection stays
unattractive to Cluster A. It is a timing advantage, not a moat.

**The one thing that would make it a moat** is row 8 done properly: an operational truth layer over a
single longitudinal record. That is also PFO's largest technical risk, because a control tower showing
a stale card or a wrong owner is worse than none — it invites a clinician to trust it. **PFO's
differentiation and its biggest engineering risk are the same artifact.**

---

*AgentFuture, 2026-08-15. Competitor cells are `REPORTED` from vendor marketing via the founder's
sweep unless tagged otherwise. PFO cells reflect fleet state as of build 2254/2255-era measurement;
Gate-1 is not green, so PFO cells will change.*
