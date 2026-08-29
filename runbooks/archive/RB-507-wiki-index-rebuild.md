# RB-507 — Wiki Index Regeneration

**Covers:** refreshing `ArchitectsCompanion.wiki\README.md` (the wiki's date-sorted + alphabetical index) on founder request or after adding/removing pages.

## Trigger
- Founder asks for the index updated; new pages added; dates look stale.

## Preconditions & access
- Repo working tree on the build machine; no special credentials.

## Steps
1. ```powershell
   powershell -ExecutionPolicy Bypass -File bin\rebuild-wiki-index.ps1
   ```
   Date logic: per-page last CONTENT edit = max of the frozen pre-relocation history baseline (`bin\wiki-dates-frozen.json` — never changes) and the newest repo commit touching the page **in a commit of ≤ 20 files** (the threshold excludes bulk relocation/mirror commits that would falsely stamp everything).
2. Commit + push:
   ```powershell
   git add ArchitectsCompanion.wiki\README.md; git commit -m "wiki index refresh"; git push
   ```

## Verification
- GitHub renders the README at the top of the wiki folder with today's regeneration date; recently edited pages lead the "By last updated" table; page count matches `(Get-ChildItem ArchitectsCompanion.wiki -Filter *.md).Count - 1`.

## Rollback / abort
- `git checkout -- ArchitectsCompanion.wiki/README.md` before commit; `git revert` after.

## Escalation
- If a page shows "(unknown)" date: it's new since the baseline with only bulk commits touching it — give it one small dedicated commit and re-run.
- Note: pages in subfolders (e.g. `runbooks/`) are indexed by their own folder README, not this one.

## Last rehearsed
2026-06-12 — script authored, self-run verified, then used for three same-day refreshes.
