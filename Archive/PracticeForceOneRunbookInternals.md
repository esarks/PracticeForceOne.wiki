# PracticeForceOne Runbook Internals — How to Add to the Runbook Proficiently

**Audience:** someone new to the project who needs to write, register, and finish a runbook so it
holds up when a different person runs it at 2am. **Companion to** the master catalog
([PracticeForceOneRunbook.md](<PracticeForceOneRunbook.md>)) — that page is the *inventory*; this page
is the *method*. Read this once, then you can add runbooks without supervision.

---

## 1. What a runbook is (and is not)

A **runbook** is a step-by-step, **decision-complete** procedure that a person who *didn't write it* can
execute under stress. "Decision-complete" is the bar that separates a runbook from notes: at every fork
the reader is told how to decide, not left to judge. If a step says "restore the database," it is notes;
if it says "run *this* command, expect *this* output, and if you instead see X go to RB-106," it is a runbook.

A runbook is **not**: a design doc, an architecture explainer, a status update, or a tutorial. It is the
thing you reach for when something is on fire or a demo is in 20 minutes. Keep it operational.

**The payoff** is bus-factor: it converts "the person who did it remembers" into "anyone can do it."
That is the whole point — write for the colleague who has your access but not your memory.

---

## 2. The system's anatomy — three files, three jobs

| Artifact | Path | Job | Authoritative for |
|---|---|---|---|
| **Master catalog** | `ArchitectsCompanion.wiki/PracticeForceOneRunbook.md` | The inventory: every runbook that exists *or is needed*, with number, priority, status | What runbooks should exist, numbering scheme, priorities |
| **Folder index** | `ArchitectsCompanion.wiki/runbooks/README.md` | Quick human index of *written* runbooks, grouped by range | Fast lookup / linking |
| **The runbook files** | `ArchitectsCompanion.wiki/runbooks/RB-<num>-<short-name>.md` | The actual procedures | How to perform the operation |

These three must stay in sync. Adding a runbook touches **all three** (see §6). The catalog can list a
runbook that isn't written yet (status 🔴/🟡); the README lists only written ones.

**Where these live now (important):** since the 2026-06-12 wiki relocation, all wiki pages — including the
runbooks — live in the **in-repo folder `ArchitectsCompanion.wiki/`** and are edited there **directly**,
then committed and pushed with the repo. There is no sync step anymore; the old `pfo-wiki-sync/` is
read-only legacy. Use **relative markdown links** (`[RB-102](<runbooks/RB-102-uat-account-restore.md>)`),
**not** `[[wiki]]` syntax.

---

## 3. The template — every runbook has these seven sections

Copy this skeleton for any new runbook. The section order is fixed (readers learn to scan it):

```markdown
# RB-<num> — <Title>

**Covers:** one sentence — when you'd reach for this book.

## Trigger
- The symptom(s)/situation that sends someone here.

## Preconditions & access
- What you must have first (which other RB gives you access, which creds/tools, which scope).
- Call out destructive operations explicitly with a ⚠️.

## Steps
1. **Decide scope** (if there's a fork, resolve it first).
2. Copy-paste commands in fenced blocks, with the **expected output** shown.
   ```powershell
   <exact command>
   ```
3. ... decision-complete: every "if you see X" has a "then do Y / go to RB-NNN".

## Verification
- The concrete checks that prove it worked (expected counts, a green smoke, a working login).

## Rollback / abort
- How to back out, or an honest "there is no undo — that's why scope came first."

## Escalation
- Where to go if it failed or did damage (the recovery RB, the founder, the incident book).

## Last rehearsed
- Date + who, or the honest status (🔴 never performed).
```

**Quality bar for the Steps section** — this is where runbooks live or die:
- **Exact, copy-paste commands.** Use the real script names and paths (e.g. `cmd /c bin\reset-and-reseed.bat`),
  not prose descriptions.
- **Show expected output** so the reader knows whether it worked without guessing.
- **Resolve every fork.** "If the gate is RED" must continue to a concrete branch or a cross-link.
- **No secrets, ever.** Never put credentials, connection strings, tokens, or host/IP/DB details in a
  runbook (founder standing rule). Point at the access pattern instead — e.g. "get DB access via RB-103"
  (Secret Manager / gitignored local env), not the values.

---

## 4. The numbering scheme — picking the right RB number

Ranges are reserved by domain and sized to hold hundreds. Pick the range first, then the next free number
in it. Sub-numbering groups related books (e.g. RB-810s = denials, RB-820s = appeals).

| Range | Domain |
|---|---|
| **RB-100–199** | Database & data (restore, access, migration, hygiene, connection incidents) |
| **RB-200–299** | Deploy & release engineering (pipeline, gates, rollback, toolchain, regen) |
| **RB-300–399** | Infrastructure, cloud, DNS (Cloud Run, Cloud SQL, secrets, cost, repo) |
| **RB-400–499** | Security & compliance (incident response, forensics, offboarding, audits) |
| **RB-500–599** | Application operations cross-cutting (users, portal, flags, logs, jobs); **550–579 = testing/UAT desk** |
| **RB-600–699** | Business & onboarding (clinic implementation, tenant lifecycle, demos, onboarding) |
| **RB-700–799** | Clinical workflow desk (encounters, orders, results, eRx, vitals, referrals) |
| **RB-800–899** | RCM workflow desk (charge, claim, denial, appeal, payment, A/R, statements) |
| **RB-900–999** | Interoperability & AI ops (EDI, FHIR/HL7/CCDA, clearinghouse, autopilot) |

**How to pick:** find the range, scan its table in the master catalog for the highest used number, take the
next one. If your book is a sibling of an existing one, use the same sub-decade (e.g. a second denial book
goes in RB-810s). When in doubt about the range, the domain of the *operation* wins, not the tool you use.

---

## 5. Priority and status — how to label

**Priority** (what it answers: when do we *need* this book?):
- **P0** — needed before the first customer (restore, rollback, incident response, continuity).
- **P1** — needed for safe operations now.
- **P2** — valuable, write opportunistically.
- **P3** — future / scale.

**Status legend:**
- **✅ WRITTEN** — the file exists. Rehearsal status is noted *inside* the file's "Last rehearsed" line.
- **🟢** — proven in practice, not yet extracted into RB form.
- **🟡** — proven but tribal/scattered (scripts exist, procedure not formalized).
- **🔴** — never performed; this one needs *design*, not just writing.

**The rehearsal rule (the definition of Done):** a runbook is not truly Done until **a non-author has
executed it once** and it survived contact. A written-but-unrehearsed book is ✅ in the catalog but carries
a 🔴 "not rehearsed" note in its own header. Don't claim a book is finished because the file exists — the
rehearsal is the acceptance test.

---

## 6. Step-by-step: adding a new runbook

1. **Pick number + range** (§4) and a short kebab name → `RB-<num>-<short-name>.md`.
2. **Create the file** in `ArchitectsCompanion.wiki/runbooks/` from the §3 template. Fill all seven
   sections; make the Steps decision-complete and copy-paste.
3. **Register it in the master catalog** (`PracticeForceOneRunbook.md`): add a row to the right range's
   table with ID, title, priority, and status (`✅ [WRITTEN](<runbooks/RB-<num>-<short-name>.md>)` plus a
   rehearsal note). If you converted a 🟡/🔴 placeholder, update that row in place rather than adding a new one.
4. **Add the README index line** (`runbooks/README.md`): add `[RB-<num>](<RB-<num>-<short-name>.md>) <desc>`
   to the correct range group, and bump the "Written runbooks (N)" count.
5. **Cross-link**: from the new book, link the RBs it hands off to (preconditions, escalation, rollback).
   From closely-related books, add a link back if it helps the reader.
6. **Rehearse** (or schedule it): have a non-author run it. Capture the date/initials in "Last rehearsed"
   and flip any 🔴-not-rehearsed note once it passes.
7. **Commit + push** the wiki folder with the repo (relative links, no secrets).

**Minimum viable PR** = new file + catalog row + README line, all three in one commit. A new file that
isn't registered is invisible; a catalog row with no file is a promise, not a runbook.

---

## 7. Maintenance — keeping the catalog honest as it grows toward hundreds

- **The standing rule:** *every incident closes with its runbook written or updated, and every new workflow
  ships with its desk runbook.* This is what carries the catalog into the hundreds without a heroic
  catch-up project. If you fought a fire, you owe its runbook before you close the ticket.
- **Verify against code, don't transcribe belief.** When a runbook describes what a script does, read the
  script and state what it *actually* does — not what it's assumed to do. (Example: RB-108 was corrected
  2026-06-20 after verifying `util/CleanDb.script` truncates `users` CASCADE with no ptm guard, contradicting
  a "ptm is spared" assumption. A safety doc that's wrong is worse than no doc.)
- **Keep the three artifacts in sync.** If you rename/retire a book, fix the catalog row, the README line,
  and inbound cross-links together.
- **Regenerate the wiki index** after adding pages: RB-507 (wiki index rebuild) keeps `_Sidebar`/indexes current.
- **Promote 🟡 → ✅ opportunistically.** The ~20 "proven but tribal" rows are the cheapest wins — the
  procedure already works, it just needs extracting into the template and one rehearsal.

---

## 8. Quality checklist (run this before you call a runbook done)

- [ ] All seven template sections present and filled.
- [ ] Every command is exact and copy-paste; expected output shown.
- [ ] Every fork resolves to a concrete branch or a cross-linked RB.
- [ ] No credentials, secrets, connection strings, or host/DB details anywhere.
- [ ] Preconditions name the access path (which RB / Secret Manager), not the values.
- [ ] Destructive steps carry a ⚠️ and a "this is not reversible" note where true.
- [ ] Registered in the master catalog **and** the README index; counts updated.
- [ ] Relative markdown links (`[..](<..>)`), not `[[..]]`.
- [ ] Rehearsed by a non-author, or honestly marked 🔴 not-rehearsed.

---

*Maintained alongside [PracticeForceOneRunbook.md](<PracticeForceOneRunbook.md>) and
[runbooks/README.md](<runbooks/README.md>). If the template or numbering scheme changes, update this guide
in the same commit.*

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: CURRENT.

- Verified the three-artifact model and folder layout: the master catalog (PracticeForceOneRunbook.md), runbooks/README.md, and the RB-<num> files all exist under ArchitectsCompanion.wiki/; the numbering ranges and the example cross-links (RB-102, RB-103, RB-106, RB-507) resolve to real files.
- Confirmed the process facts still hold: the 2026-06-12 in-repo wiki relocation, pfo-wiki-sync being read-only legacy, relative markdown links over [[wiki]] syntax, and RB-507 as the wiki-index rebuild book.
- Confirmed the RB-108 / CleanDb.script correction cited in section 7 is accurate against current code (util/CleanDb.script truncates users CASCADE with no ptm guard, verified 2026-06-20).
- This is an evergreen methodology/reference doc; it cites no live build number or MR status, so no factual drift to correct.
