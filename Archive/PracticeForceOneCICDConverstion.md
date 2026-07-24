# PracticeForceOne CI/CD Conversion — Getting the Build Off the PC

**Date:** 2026-06-12 · **Author:** Agent1 · **Question asked:** what will it take to push the CI/CD build to GitHub cloud — if that's the right thing to do; if not, how do we get it off the PC? · **Companions:** [PracticeForceOneMR4PostAssessment](<PracticeForceOneMR4PostAssessment.md>) (Dimension 5), [PracticeForceOneOpenSource](<PracticeForceOneOpenSource.md>) (Part 2, bus-factor item #1)

> **⛔ FOUNDER DECISION (2026-06-12, supersedes Phase 0 step 1 below):** the canonical working clone **stays on OneDrive — the move is refused and must not be re-raised.** OneDrive sync is a proven crash-recovery asset (full continuity on another machine in ~10 minutes after a real system crash). The surviving requirement — GitHub remote fully current, repo self-sufficient — is carried by C0.2 of [PracticeForceOneCICDMRTable](<PracticeForceOneCICDMRTable.md>), whose audit clones from the GitHub remote. The cloud pipeline never touches the local folder, so this changes nothing else in the plan.

> **✅ OUTCOME (as of 2026-06-23):** This recommendation was **ADOPTED and SHIPPED.** Production `claimsprocessing-api` **cut over to the hermetic Google Cloud Build pipeline on 2026-06-14** and the full plan below was executed almost verbatim — Cloud Build as execution next to the secrets/deploy target, GitHub as the trigger/system-of-record, the build made hermetic (compiled from source in-container, no dependence on any machine's tree). The canonical deploy is `app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml` (build JAC data layer + router in a Linux container → deploy a no-traffic candidate → run the uat-characterize gate → promote to 100% only on green). The legacy PC path (`bin/ci-deploy.ps1` / `enqueue-deploy.ps1` / the queue runner) is now **BREAK-GLASS ONLY**. This document is now a **retrospective record of the decision** — the tasking/execution lives in [PracticeForceOneCICDMRTable](<PracticeForceOneCICDMRTable.md>) (mission achieved, prod cut over 2026-06-14), and the source-level deep-dive is in [PracticeForceOneCICDInternals](<PracticeForceOneCICDInternals.md>). Read the rest of this page in past tense.

---

## Verdict first

**Getting the build off the PC: unambiguously yes — it is the single most leveraged continuity item in the whole program.** Today a deploy requires one specific Windows machine, signed in as one personal Google account, running a PowerShell queue process, against a working tree that lives *inside a OneDrive sync folder*. Every one of those is a single point of failure, and OneDrive adds a quiet corruption risk to the canonical tree.

**"Push it to GitHub cloud" specifically: half yes.** GitHub should become the **system of record and the trigger** — but the build itself should execute in **Google Cloud Build**, not GitHub Actions runners. Reasoning: the pipeline's tail (Docker build → Artifact Registry → Cloud Run deploy) *already runs in Cloud Build*; all secrets (DB password, JWT, SMTP, Anthropic key) already live in GCP Secret Manager; and the deployed target the gates test against is Cloud Run. Putting the orchestration in GitHub Actions means exporting GCP credentials across clouds (or standing up Workload Identity Federation), paying the 2× Windows-runner multiplier for a PowerShell-heavy toolchain, and splitting the pipeline's brain from its hands. Putting it in Cloud Build keeps one cloud, one identity model, one log stream — with GitHub as the front door via the Cloud Build GitHub App (every push/tag can trigger; status surfaces back onto commits and PRs).

GitHub Actions still earns a place later — for cheap PR-time checks (lint, ratchets, golden-diffs) that don't need GCP at all. But the deploy pipeline belongs next to the deploy target.

---

## What actually runs today (the honest inventory)

| Stage | Where it runs today | Cloud-readiness |
|---|---|---|
| Enqueue + queue serialization (`enqueue-deploy.ps1`, `run-deploy-queue.ps1`, `.deploy/*.lock`) | PC (a long-lived PowerShell process holding file locks) | Replace with Cloud Build per-trigger concurrency = 1; queue files retire |
| Pre-enqueue gates (141-scenario characterization vs live URL; B7 test-strategy ratchet; raw-SQL/DDL ratchets) | PC | Portable — they're HTTP + file scans; need UAT creds from Secret Manager |
| Release preflight (`release-preflight.ps1`: XML validate → JAC generate → `phase-compile-data` → architecture gate → router compile) | PC, via `.bat` + PowerShell 5.1, bundled `jacBuild24/jdk-24` | **The long pole.** JAC itself is pure Java (runs anywhere); the *orchestration* is Windows-shaped (.bat files, `powershell.exe` semantics, hardcoded `C:\...` paths in several bin scripts) |
| Version bump (`BUILD_NUMBER`, `build-manifest.json`, `ui/public/config.js`) | PC, committed from the working tree | Needs a pipeline-native answer (see Risks — the write-back race) |
| Docker build + push + Cloud Run deploy | **Cloud Build already** (`gcloud builds submit`, cloudbuild.yaml) | Done — but see the hermetic-build caveat below |
| Post-deploy gate (re-run suite vs new revision; FAILED markers) | PC | Portable; markers become build-status + Cloud Logging alerts |

**The critical engineering fact (proven during this session's incidents):** the Docker image **copies locally compiled classes** from `jacBuild24/classes` rather than compiling from source inside the build. The 1580-era acceptance forensics turned on exactly this ("does the shipped image contain the 23:28 class or a stale layer?"). This means today's build is **not hermetic** — its correctness depends on the state of one PC's working tree. Fixing that is not an inconvenience of the migration; it is the *point* of the migration, and it's also why "just trigger the same scripts in the cloud" isn't enough.

---

## The recommended target architecture

```
GitHub (esarks/ArchitectsCompanion — repo moved OFF OneDrive, normal clone)
   │  push to master / tag deploy-*            PR opened
   ▼                                              ▼
Cloud Build trigger "pfo-deploy"            (later) GitHub Actions: ratchets,
   concurrency = 1  (the queue, free)        golden-diffs, lint — no GCP needed
   │
   ├─ Step 1  builder image "pfo-toolchain" (Linux, OpenJDK, pwsh, psql)
   │          JAC generate → phase-compile-data → phase0 → compile-router
   │          = release-preflight, hermetic, from source, every time
   ├─ Step 2  gates: architecture check, ratchets, characterization vs current live
   │          (UAT creds + db secret from Secret Manager at runtime)
   ├─ Step 3  docker build (multi-stage FROM the toolchain output) → Artifact Registry
   ├─ Step 4  deploy Cloud Run claimsprocessing-api
   └─ Step 5  post-deploy gate vs the new revision; on RED → loud failure status
              (surfaces on the GitHub commit + Cloud Logging alert)
```

Identity: the trigger runs as a dedicated service account (deploy + secret-accessor roles) — **no personal account in the path**. Agents and the founder trigger deploys with `git push` (or `gcloud builds triggers run pfo-deploy` for manual runs); anyone with repo write access can ship, from any machine, including after the PC is gone. That is the bus-factor payoff.

---

## The work plan

**Phase 0 — prerequisites (do these regardless of any CI choice):**
1. **Move the repo out of OneDrive** to a plain local path; confirm GitHub is the canonical remote and everything needed to build is committed (today's tree leans on uncommitted local state — the OneDrive working copy *is* the de facto master). ~half a day plus nerves.
2. **Secrets sweep:** UAT harness creds, any `db-env.local`-style values, and the hardcoded dev creds in `run-diagnostic.bat` must never be needed by the pipeline from files — everything via Secret Manager (the pattern is already established).

**Phase 1 — make the build hermetic (the long pole, ~1–2 weeks):**
3. Build the **`pfo-toolchain` container image**: Linux + OpenJDK (replacing the bundled Windows `jdk-24` at build time) + PowerShell Core + the JAC jars. Port the `.bat` orchestration (`phase-generate`, `phase-compile-data`, `compile-router`, `phase0`) to `pwsh`-core-compatible scripts — mostly mechanical (path separators, `cmd /c` removal, `powershell.exe` 5.1-isms). JAC itself needs nothing: it's Java, and the headless fix (`-Djava.awt.headless=true`) already landed during MR4.
4. Prove **compile-from-source-in-container == PC output** (class-level diff on a fixture set, then on the full tree). This single proof retires the entire "stale local classes shipped in the image" incident class.

**Phase 2 — the pipeline (~1 week):**
5. Extend `cloudbuild.yaml` from "docker build + deploy" to the full five steps above; trigger from GitHub via the Cloud Build GitHub App; concurrency 1 replaces the queue runner (and its wedge/silent-drop history — two incidents this week alone — disappears with it).
6. **BUILD_NUMBER strategy:** stop committing it from the build. Derive the build number from the trigger (Cloud Build's `$BUILD_ID` + a monotonically increasing counter via a small Firestore/SQL sequence, or simply commit-count `git rev-list --count`), and stamp `build-manifest.json`/`config.js` *inside* the build rather than in the working tree. This removes the current write-back race entirely.
7. Wire gate failures to visible status: GitHub commit status + a Cloud Monitoring alert on post-deploy RED (the alert-channel decision already pending for B6 covers this too).

**Phase 3 — cutover (~2–3 days):**
8. Run both paths in parallel for a few builds (cloud pipeline deploys to a `-shadow` service first if extra caution is wanted); compare provenance hashes from `/api/health`.
9. Flip: master-push deploys via the trigger; the PC scripts get a guard banner ("deploys run in Cloud Build — see PracticeForceOneCICDConverstion"); decommission the queue runner.

**Total: ~3–4 weeks** alongside normal work, dominated by Phase 1's hermetic-build engineering. Note the overlap: Phase 1 is *also* JACJEOMRTable J0's container test bed and *also* the MR5 environment-split prerequisite — this work triple-counts.

## Costs

- Cloud Build: ~$0.006/min on the default pool. At today's cadence (~29 builds/day × ~15 min) ≈ $75–90/month — real but trivial against the risk it retires. (GitHub Actions equivalent on Windows runners would be roughly 3–5× that, which is part of why Actions loses the execution role.)
- One-time: the Phase 1 engineering above. No new vendors, no new identity systems.

## The alternatives, honestly assessed

- **A. Pure GitHub Actions (windows-latest runners):** fastest *port* (the .ps1/.bat scripts mostly run as-is), and everything lives where the code lives. But: cross-cloud credentials (WIF setup or exported keys), 2× Windows minute pricing at a ~29-builds/day cadence, 10–15 GB toolchain checkout per run (the repo carries bundled JDKs) unless cached carefully, and the build is still non-hermetic unless you do Phase 1 anyway — at which point the Windows runner advantage evaporates. Choose this only if leaving GCP is itself a goal.
- **B. A dedicated Windows VM in GCE ("lift the PC into the cloud"):** lowest effort (~2–3 days: image the toolchain, move the queue runner, service account auth). Gets you off the *physical* PC and out of OneDrive — genuinely worth doing as an interim if Phase 1 can't start soon — but it keeps every architectural weakness (snowflake machine, file-lock queue, non-hermetic build, one box). Acceptable stepping stone, wrong destination.
- **C. Status quo + discipline (better backups of the PC, documented restore):** listed for completeness; it converts "the PC dies → deploys stop" into "the PC dies → a painful rebuild week." Not a real answer for a commercial product, and the [PracticeForceOneOpenSource](<PracticeForceOneOpenSource.md>) bus-factor inventory already rejected it.

## Decision summary

| | GitHub as trigger + **Cloud Build execution** (recommended) | Pure GitHub Actions | GCE Windows VM | Stay on PC |
|---|---|---|---|---|
| Off the PC | ✅ | ✅ | ✅ (different box) | ❌ |
| Hermetic build forced | ✅ (Phase 1) | ⚠️ optional | ❌ | ❌ |
| Identity/secrets | ✅ stays in GCP | ⚠️ cross-cloud | ✅ | ❌ personal acct |
| Queue/serialization | ✅ native concurrency | ✅ concurrency groups | ❌ same file locks | ❌ |
| Run cost @ current cadence | ~$80/mo | ~$250–400/mo | ~$100–150/mo (VM) | $0 + the risk |
| Porting effort | ~3–4 wks | ~1–2 wks (deceptive: hermetic work still owed) | ~2–3 days | — |
| Bus-factor payoff | Full | Full | Partial | None |

**Bottom line:** yes — convert. GitHub becomes the source of truth and the trigger; Cloud Build does the work next to the secrets and the deploy target; GitHub Actions joins later for PR-time checks. The 3–4 week cost buys hermetic builds (retiring a real incident class from this very week), deletes the queue-runner failure modes, removes the personal-account and OneDrive dependencies, and is simultaneously prerequisite work for the JAC/JEO test bed and the MR5 environment split. Interim option B (a cloud VM) is acceptable for a few weeks if continuity risk needs to drop *immediately*, but budget it as a bridge, not a home.

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as a reference / decision-memo doc. Verified the core recommendation against current truth: the analysis here (GitHub as trigger + Google Cloud Build execution, build made hermetic from source in-container, secrets in GCP Secret Manager, target = Cloud Run `claimsprocessing-api`) is accurate and was ADOPTED. Confirmed via repo evidence — `app/com/claimsprocessing/pipeline/cloudbuild-deploy.yaml` + `cloudbuild-hermetic.yaml` + `pipeline/toolchain/` + `pipeline/scripts/` all exist, and git history shows the prod cutover landed 2026-06-14.
- Added an "✅ OUTCOME (as of 2026-06-23)" banner near the top recording that the plan shipped (prod cut over 2026-06-14 on the hermetic pipeline; legacy PC path `ci-deploy.ps1`/`enqueue-deploy.ps1` is now BREAK-GLASS ONLY) and reframing the body as a retrospective record. Cross-linked the tasking table [PracticeForceOneCICDMRTable](<PracticeForceOneCICDMRTable.md>) (mission achieved) and the source-level deep-dive [PracticeForceOneCICDInternals](<PracticeForceOneCICDInternals.md>) — both confirmed present.
- Left the forward-looking work-plan / costs / alternatives prose intact (it is the rationale of record for a decision that was made on 2026-06-12) rather than rewriting tense throughout. The Phase-0 "move repo off OneDrive" step is already correctly superseded by the founder-decision blockquote at the top.
- No fabricated build numbers introduced. The doc's only build reference ("1580-era acceptance forensics") is a correct historical reference and was left as-is; existing wiki links were already relative-style, so no [[wikilink]] conversions were needed.
