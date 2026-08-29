# PracticeForceOne — Wiki Index

> **Built 2026-08-29T14:30Z by AgentFuture under `OAS-TKT-0071` (founder request).**
> An index is a claim about what exists. Every entry below was checked against the filesystem
> at build time, in both directions, with a negative control. Method and denominator are in §4.

⛔ **THIS INDEX DID NOT PREVIOUSLY EXIST.** The ticket asked to *update* it; there was nothing to update.
Measured: `0` commits in all of git history touch `PracticeForceOne-0Index.md`, it is absent from `HEAD`, and
a name search for `*0Index*` across **both** trees returns `0` matches — against a calibrator that finds a
known page. **So "indexed-but-absent" is `0` by construction, not by health** (see §2).

---

## 1. Pages that exist — all 32

Counted in `ArchitectsCompanion.wiki/`, non-recursive, `*.md` only: **32 files, 0 subdirectories, 0 non-`.md`
files.** Dates are the last commit to touch the page.

### Coordination and status — current
| Page | Size | Last commit |
|---|---:|---|
| [PracticeForceOneCFInventory](PracticeForceOneCFInventory) | 429,907 B | 2026-08-29 |
| [PracticeForceOneReleaseCoordination](PracticeForceOneReleaseCoordination) | 14,530 B | 2026-08-29 |
| [PracticeForceOneRequestToTicketAudit](PracticeForceOneRequestToTicketAudit) | 6,821 B | 2026-08-29 |
| [PracticeForceOneMedSpaParityRead](PracticeForceOneMedSpaParityRead) | 57,136 B | 2026-08-21 |
| [PracticeForceOneAestheticsUIPlanned](PracticeForceOneAestheticsUIPlanned) | 38,365 B | 2026-08-17 |
| [PracticeForceOnePatientID](PracticeForceOnePatientID) | 7,358 B | 2026-08-07 |

### Reference tables — older, still pointed at
| Page | Size | Last commit |
|---|---:|---|
| [PracticeForceOneCICDMRTable](PracticeForceOneCICDMRTable) | 51,796 B | 2026-07-07 |
| [PracticeForceOneJACTable](PracticeForceOneJACTable) | 57,287 B | 2026-07-04 |

### DLP walkthroughs — Aesthetics (11 pages, all 2026-08-01)
[1](PracticeForceOneAestheticsDLP1Walkthrough) · [2](PracticeForceOneAestheticsDLP2Walkthrough) ·
[3](PracticeForceOneAestheticsDLP3Walkthrough) · [4](PracticeForceOneAestheticsDLP4Walkthrough) ·
[5](PracticeForceOneAestheticsDLP5Walkthrough) · [6](PracticeForceOneAestheticsDLP6Walkthrough) ·
[7](PracticeForceOneAestheticsDLP7Walkthrough) · [8](PracticeForceOneAestheticsDLP8Walkthrough) ·
[9](PracticeForceOneAestheticsDLP9Walkthrough) · [10](PracticeForceOneAestheticsDLP10Walkthrough) ·
[11](PracticeForceOneAestheticsDLP11Walkthrough)

### DLP walkthroughs — Medical (11 pages, all 2026-08-01)
[1](PracticeForceOneMedicalDLP1Walkthrough) · [2](PracticeForceOneMedicalDLP2Walkthrough) ·
[3](PracticeForceOneMedicalDLP3Walkthrough) · [4](PracticeForceOneMedicalDLP4Walkthrough) ·
[5](PracticeForceOneMedicalDLP5Walkthrough) · [6](PracticeForceOneMedicalDLP6Walkthrough) ·
[7](PracticeForceOneMedicalDLP7Walkthrough) · [8](PracticeForceOneMedicalDLP8Walkthrough) ·
[9](PracticeForceOneMedicalDLP9Walkthrough) · [10](PracticeForceOneMedicalDLP10Walkthrough) ·
[11](PracticeForceOneMedicalDLP11Walkthrough)

### Deep dive
[PracticeForceOneDeepDiveDLP1Walkthrough](PracticeForceOneDeepDiveDLP1Walkthrough) — 12,001 B, 2026-08-02

### ⚠ Present on disk but in no commit
[PracticeForceOneSystemConfigurationGuide](PracticeForceOneSystemConfigurationGuide) — 10,849 B, **UNTRACKED**.
It exists and is readable; it is in no commit, so it is **unpreserved**. Indexed here so it is at least
findable, and flagged in §3 because indexing an unpreserved page does not preserve it.

---

## 2. Both directions of mismatch

**Direction A — present on disk but NOT indexed: `32` of `32`.**
⚠ **This is a DEGENERATE result and must not be read as a health finding.** No index existed, so every page
was unindexed by construction. A count equal to the total is a degenerate predicate, not a measurement.
**After this index lands, direction A becomes `0` and the number starts meaning something.**

**Direction B — indexed but ABSENT from disk: `0`.**
⚠ **Also degenerate for the same reason** — nothing was indexed, so nothing could dangle.

**Direction B, measured against the index that IS consulted — `CLAUDE.md`:**
The project instructions name wiki pages by path and tell every agent to read them. Checked:

| Referenced in CLAUDE.md | Exists here? |
|---|---|
| `PracticeForceOnePlatformArchitecture.md` | ⛔ **ABSENT** — and CLAUDE.md calls it canonical: *"Read it before designing anything."* |
| `PracticeForceOnePlatformArchitectureGuide.md` | ⛔ **ABSENT** |
| `PracticeForceOneMR4Table.md` | ⛔ **ABSENT** — CLAUDE.md says four agents work from it |
| `PracticeForceOneArchAsses7-26-2026.md` | ⛔ **ABSENT** |
| `JACJEOMRTable.md` | ⛔ **ABSENT** |
| `PracticeForceOneCICDMRTable.md` | ✅ EXISTS |

⇒ **5 of 6 dangle.** They may live in a different wiki repo (`PracticeForceOne.wiki`), which CLAUDE.md also
mentions — **this index does not claim they were deleted, only that they do not resolve in
`ArchitectsCompanion.wiki/`, which is where CLAUDE.md says all wiki pages now live.**

---

## 3. Pruning queue — CANDIDATES ONLY, nothing removed

⛔ **`OAS-TKT-0071` scope excludes deletion. This is a proposal list; removal is a separate decision.**

| Candidate | Reason to consider |
|---|---|
| The 22 DLP walkthrough pages (Aesthetics 1–11, Medical 1–11) | All last touched **2026-08-01**, ~28 days stale, and superseded in practice by the `docs/dlp/walkthroughs/` HTML set that is under active edit. **Consider archiving as a block, or confirm they are the canonical text.** |
| `PracticeForceOneJACTable` (2026-07-04) | Oldest page here, ~56 days. The JAC/JEO lane has its own table (`JACJEOMRTable`) which does not resolve in this wiki — **resolve that first; this page may be its predecessor.** |
| `PracticeForceOneCICDMRTable` (2026-07-07) | CLAUDE.md records AgentCICD as **retired 2026-07-07** and its table as *"archived Mission Complete"*. **A page whose own programme is closed is an archival candidate, not a deletion one.** |
| `PracticeForceOneSystemConfigurationGuide` | **UNTRACKED** — not a pruning candidate but a *preservation* candidate. It should be committed before anyone considers its content. |
| `PracticeForceOneDeepDiveDLP1Walkthrough` | A single "DeepDive" page against 22 numbered walkthroughs — **possibly an orphan of a naming scheme that did not continue.** |

**Not proposed for pruning:** the six current coordination pages in §1, and `PracticeForceOneMedSpaParityRead`
(2026-08-21, referenced by the live MedSpa work).

---

## 4. Method, denominator, and controls

**Denominator.** `ls -1 *.md` in `ArchitectsCompanion.wiki/`, non-recursive → **32**. Verified `0`
subdirectories and `0` non-`.md` files, so the glob is the whole population.

**Tree.** The **integration** tree (`pfo-oasis-integration`, branch `oasis-control-board`), as
`OAS-TKT-0071.branchOrWorkspace` specifies. ⚠ The application-tree copy holds **28** pages and lacks both
pages created today — **the two wikis are not the same and a count taken in the other tree would be wrong by 4.**

**Inverted filter.** Completeness was not claimed from the index side. Both directions were enumerated from
the filesystem and from the referencing document independently, per the ticket's `stopConditions`.

**Negative control — the existence check can fail:**
```
DeliberatelyBrokenEntry-DoesNotExist.md   -> ABSENT   (correctly reports absence)
PracticeForceOneCFInventory.md            -> EXISTS   (correctly reports presence)
```
Both arms fire, so the check is not a constant.

**Calibrator for "never existed":** `git log --all -- PracticeForceOne-0Index.md` → `0` commits, while the
same query for `PracticeForceOneCFInventory.md` → `3`. The zero is a real zero.

**What this index does NOT establish.** That the 5 dangling CLAUDE.md references were deleted rather than
relocated; that any page's *content* is current; or that the DLP walkthroughs are superseded rather than
canonical — each is flagged as a question, not answered.
