# RB-207 — JAC Regen + Recompile (App Data Layer)

**Covers:** regenerating and recompiling the generated data layer after a schema/XML change or a toolchain upgrade — and the traps that make "it compiled locally but failed at runtime."

## Trigger
- A `data/*.script` schema change, a new table (`…Crud.xml` + MakeAll), or adopting a new `jac.jar`/generator.

## Preconditions & access
- `jacBuild24/jdk-24` present; Codex JDK23 + patched JAC at `~/.codex/memories/...` for the router step.
- Quiescent tree (these steps write into `jac2024/classes/...`).

## Steps (the order is load-bearing — this is the lesson of the A.1.a incident)

1. **Generate** (MakeAll → emits `data/<T>.script` processors + XML):
   ```powershell
   cmd /c bin\phase-generate.bat
   ```
2. **Compile the data layer — DO NOT SKIP** (`phase-compile-data` RUNS each processor to emit the typed runtime JEO `extends com.esarks.jac.Jeo` with working `uidRead/uidUpdate` + dirty flags into `jacBuild24\classes`). Skipping this is the classic failure: `compile-router` then resolves the *processor* not the runtime JEO → "cannot find symbol uidUpdateX / X cannot be converted to Jeo":
   ```powershell
   cmd /c bin\phase-compile-data.bat
   ```
3. **Overlay copy** — `bin\compile-generated-data-overlay.ps1` copies freshly built Cruds into `jacBuild24\classes\...\data` (the container runtime path, Dockerfile L52). Without it a new table compiles but fails at runtime.
4. **phase0** (support scripts) then **compile-router**:
   ```powershell
   powershell -File bin\phase0.ps1
   cmd /c bin\compile-router.bat
   ```
5. **Verify runtime JEO shape** for a changed table (proves step 2 ran):
   ```powershell
   & "$JacHome\jdk-24\bin\javap.exe" -cp jac2024\classes "com.claimsprocessing.data.<T>" | Select-String "extends"
   ```
   Must show `extends ... Jeo` (a processor shows `extends ScriptHelper`).
6. **Module compile-check** before deploy: `powershell -File bin\check-module.ps1 <Module>` and `bin\check-generated-data.ps1`.

## Verification
- `compile-router` SUCCESS; the changed table's `.class` in `jacBuild24\classes` is fresh (timestamp); `phase0` count green.

## Rollback / abort
- Regen is idempotent from the XML; to back out, revert the XML/`data/*.script` change and re-run. Never hand-edit generated `data/*.script` to fix behavior (architecture rule 5) — change the XML.

## Escalation
- Headless hang (MakeAll never returns in pwsh): the `JOptionPane` dialog — confirm `-Djava.awt.headless=true` is in `jacBuild24/bin/Job.bat` (the root-cause-7 fix). **NOTE 2026-06-13:** AgentCICD found the headless flag in *compile-router.bat* broke the router compile and reverted it there — headless belongs in Job.bat (the generator), not the router compile.
- Post-jac2026.1: regenerating directly now defaults to STRICT errorMode — set `<errorMode>legacy</errorMode>` or `JAC_ERROR_MODE=LEGACY` if a STRICT throw surprises you mid-regen.

## Last rehearsed
2026-06-12 continuously (A4/A5 conversion); J9.1 95-table regen rehearsal green 2026-06-13 (JACJEO `test-pfo-regen-rehearsal.ps1`).
