# PracticeForceOne® Mandatory Pull Request (PR) & Runtime Change Control (`PracticeForceOneCodeReview.md`)

> **Effective Date**: October 19, 2026  
> **Authority**: Founder Standing Governance Directive (`AGENTS.md` Section 1)  
> **Baseline Tag**: `baseline-2026-10-19-pr-gate` on `oasis-control-board`  
> **Scope**: **ALL AI Agents (`AgentCF`, `AgentPortal`, `AgentDB`, `AgentQA`, `AgentMarketing`, Lead Architect, and all subagents)** operating across `DEV (:8080)`, `INT (:8090)`, and `PROD (practiceforceone.net)`.

---

## 1. Executive Mandate

**NO changes are permitted to enter the base branch (`oasis-control-board`) or any running version of PracticeForceOne (`pfo-app` `:8080`, `pfo-app-int` `:8090`, `pfo-postgres`, or `PROD`) without first creating a True Git Pull Request (`pr/PR-XXXX-*`) and passing an Independent Code Review Gate.**

Direct, unreviewed runtime mutations — including raw `docker cp`, unreviewed `docker compose up/restart`, ad-hoc `psql` / `docker exec pfo-postgres` mutations, or unreviewed `restage-practices.ps1` runs — are **strictly prohibited**.

---

## 2. Why This Gate Exists (Root-Cause Prevention)

Multi-agent regressions occur when agents:
1. Modify shared core files (`cf-runtime.js`, `pfo-scheduling.js`, `sidebar.js`, `kanban.js`, `portal.html`, `login.html`) directly on the shared working branch and immediately `docker cp` into `pfo-app` without diff inspection.
2. Clobber another agent's working code or leave broken `.class` / `.java` build artifacts in the shared tree.
3. Introduce hardcoded placeholders or synthetic user data (e.g., `100 Main St`, `(555) 234-5678`, `Aesthetic Consultation` default overrides) instead of preserving real user selections and data.
4. Claim a bug is "fixed" without an independent reviewer verifying the unified diff against the live container.

---

## 3. Architecture of the True Git Pull Request Workflow (`scripts/pfo-pr.ps1`)

```mermaid
flowchart LR
    A["1. Edit & Create True Git PR<br/>(pfo-pr.ps1 create -> branch pr/PR-XXXX)"] --> B["2. Automated CI Pre-Checks<br/>(node --check / javac / Invariant Scan)"]
    B --> C["3. Independent PR Review<br/>(pfo-pr.ps1 show & approve<br/>Author != Reviewer enforced)"]
    C --> D["4. Git Merge (--no-ff) & Container Deploy<br/>(pfo-pr.ps1 merge + .review-backups/PR-XXXX)"]
    D --> E["5. Post-Merge Smoke Proof<br/>(< 10s Targeted DOM/API Check)"]
```

### Stage 1: Create a True Git PR Branch (`scripts/pfo-pr.ps1 create`)
- Agents make their targeted edit on disk and immediately package it into a **True Git Pull Request Branch (`pr/PR-XXXX-<slug>`)** using `scripts/pfo-pr.ps1 create`:
  ```powershell
  powershell -ExecutionPolicy Bypass -File scripts/pfo-pr.ps1 create `
    -Author "AgentCF" `
    -Title "Fix Gap Score Slot modal Appointment Type carry-through" `
    -Description "Carry selected Appointment Type from toolbar/book state into openGapScoreBookingModal" `
    -Files @("jac2024/app/com/claimsprocessing/ui/public/js/pfo-scheduling.js")
  ```
- **What `pfo-pr.ps1 create` automatically does**:
  1. Runs `node --check` syntax validation on all `.js` files.
  2. Scans for prohibited synthetic data (`100 Main St`, `(555) 234-5678`).
  3. Extracts the currently running file from `pfo-app` (`:8080`) and computes the exact unified diff against the live container.
  4. Checks out a new Git branch `pr/PR-XXXX-<slug>`, commits the staged file(s), pushes the branch to `origin`, generates the GitHub PR comparison link (`https://github.com/esarks/ArchitectsCompanion/compare/oasis-control-board...pr/PR-XXXX-<slug>?expand=1`), and checks `oasis-control-board` back out so unreviewed code **never** pollutes the base branch or running container.

### Stage 2: Independent Code Review Checklist (`CR-01` through `CR-05`)
An independent Reviewer (`LeadArchitect`, `qa-reviewer` subagent, or Founder) inspects the PR via:
```powershell
powershell -ExecutionPolicy Bypass -File scripts/pfo-pr.ps1 show -PrId PR-1001
```
**Self-Approval Prohibition**: `pfo-pr.ps1 approve` enforces `Author != Reviewer` in code. An agent **cannot** approve its own PR.

| Check # | Review Criterion | Pass Condition |
| :--- | :--- | :--- |
| **CR-01** | **Minimal Blast Radius** | Diff touches *only* the lines required for the requested fix; no unrelated formatting or collateral edits. |
| **CR-02** | **No Clobbered Sibling Changes** | Unified diff against the live container copy (`/app/ui/public/...`) confirms no recent work from other agents is overwritten. |
| **CR-03** | **No Hardcoded Fallbacks / Fake Data** | Dynamic user selections (e.g., Appointment Type, Practice ID, Patient ID) are preserved; zero synthetic user data. |
| **CR-04** | **Oasis Pilot Focus Alignment** | Change supports the **ReCenter Oasis Pilot** (`bf0d53ab-23d1-4330-96d1-0d16bdbd7b2f`) without breaking cash-pay intake, scheduling, charting, or POS flows. |
| **CR-05** | **Rollback Readiness** | Prior live version is snapshotted in `.review-backups/PR-XXXX/` before the container is updated. |

### Stage 3: Approve or Reject the PR (`pfo-pr.ps1 approve` / `reject`)
```powershell
# Approve PR after verifying CR-01..CR-05
powershell -ExecutionPolicy Bypass -File scripts/pfo-pr.ps1 approve `
  -PrId PR-1001 `
  -Reviewer "LeadArchitect" `
  -Notes "Verified CR-01..CR-05; clean carry-through of Appointment Type ID and duration."

# Or Reject PR if any issue is found
powershell -ExecutionPolicy Bypass -File scripts/pfo-pr.ps1 reject `
  -PrId PR-1001 `
  -Reviewer "LeadArchitect" `
  -Notes "Rejected: overwrites toolbar selector fallback."
```

### Stage 4: Merge PR (`--no-ff`) & Deploy to Running Container (`pfo-pr.ps1 merge`)
Only when `status == APPROVED` will `pfo-pr.ps1 merge` allow the change into the base branch and running container:
```powershell
powershell -ExecutionPolicy Bypass -File scripts/pfo-pr.ps1 merge -PrId PR-1001
```
- **What `pfo-pr.ps1 merge` does**:
  1. Verifies `status == APPROVED`.
  2. Merges `pr/PR-XXXX-<slug>` into `oasis-control-board` using `git merge --no-ff` with `[Reviewed-by: <Reviewer>]` in the commit message and pushes to `origin`.
  3. Snapshots the live container's prior files into `.review-backups/PR-XXXX/` for 1-second rollback.
  4. Copies the merged files into `pfo-app` (`:8080`).
  5. Logs an immutable entry in `.review-backups/review-audit.log`.

### Instant 1-Second Rollback (`pfo-pr.ps1 rollback`)
If any post-merge smoke check or Founder test reveals an issue:
```powershell
powershell -ExecutionPolicy Bypass -File scripts/pfo-pr.ps1 rollback -PrId PR-1001
```

---

## 4. Protected Core Files (High Blast-Radius Registry)

Edits to any of the following files require a line-by-line diff comparison against the live container copy before PR approval:

1. **[`jac2024/app/com/claimsprocessing/ui/public/js/cf-runtime.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/cf-runtime.js)** — Core CF form rendering, dirty-state guard, Save/Cancel bar, and field hydration.
2. **[`jac2024/app/com/claimsprocessing/ui/public/js/pfo-scheduling.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/js/pfo-scheduling.js)** — Calendar, Gap Score slot engine, and `openGapScoreBookingModal`.
3. **[`jac2024/app/com/claimsprocessing/ui/public/sidebar.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/sidebar.js)** & **[`kanban.js`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/kanban.js)** — Canonical navigation (`Today`, `EHR`, `System`, `Deprecated`), `F2` Master Navigation, and Kanban board cards.
4. **[`jac2024/app/com/claimsprocessing/ui/public/login.html`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/login.html)** & **[`portal.html`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/portal.html)** — Staff & Patient Portal login, practice filtering, and 7-page Oasis intake.
5. **[`jac2024/app/com/claimsprocessing/ui/public/form-configs/oasis-portal-intake-default.json`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/ui/public/form-configs/oasis-portal-intake-default.json)** — ReCenter Oasis 7-page self-pay portal intake schema.

---

## 5. Database & Config Change Review Rules

Any change to PostgreSQL (`pfo-postgres` `claimsprocessing` / `claimsprocessing_int`) — including `engine_configs`, `dynamic_forms_configuration`, or schema migrations — must follow:
1. **Numbered Migration File in PR**: Place SQL changes in a forward-only migration (`db/migrations/*.sql`) submitted via `pfo-pr.ps1 create`.
2. **Pre-Change Row Snapshot**: Export the current row(s) to `.review-backups/` before running `UPDATE` / `INSERT`.
3. **Preserve `portal_users` & Real Registrations**: Never run `TRUNCATE` or destructive re-seeds on `portal_users`, `patients`, or `appointments` for real user accounts (`ptm@esarks.com` / `Paul Marshall`).
