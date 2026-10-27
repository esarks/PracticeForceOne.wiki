# Welcome to the ArchitectsCompanion Wiki!

This wiki contains comprehensive architectural, clinical, operational, and development documentation for **PracticeForceOne™ (PFO)** and the **JAC (Java Architects Companion / JAC-NEWGEN)** platform.

---

## 🧭 Navigation & Starting Points

* **[PracticeForceOneCodeReview](PracticeForceOneCodeReview)** — **Mandatory Pull Request (PR) & Runtime Change Control Gate (`2026-10-19`)**  
  Standing Founder governance requiring all agents to submit True Git PRs (`scripts/pfo-pr.ps1`) and pass independent code review (`CR-01`–`CR-05`) before any change enters a running version (`DEV :8080`, `INT :8090`, or `PROD`).
* **[PracticeForceOne-0Index](PracticeForceOne-0Index)** — **Master Wiki Index & Page Catalog**  
  Canonical index of all 393 root pages and 146 archived pages, reconciled against `git ls-tree HEAD`. Includes page size, last commit dates, family grouping, and the live pruning queue.
* **[PracticeForceOnePilotPosition](PracticeForceOnePilotPosition)** — **Pilot Current State & Position**  
  Current operational position of the PracticeForceOne pilot, measured gates, and multi-lane delivery status.
* **📘 [CLAUDE.md](CLAUDE.md)** — **JAC & PracticeForceOne Quick Reference**  
  Core architecture, components, script syntax, XML/JSON integration features, and development essentials.
* **🚀 [NEWGEN.md](NEWGEN.md)** — **JAC-NEWGEN: Next-Generation Platform Vision** (200+ pages)  
  Complete architectural analysis, 4GL declarative paradigm, embedded Web server, agent framework, JIT compilation engine design, observability, and cloud-native deployment.
* **🗺️ [Roadmap.md](Roadmap.md)** — **JAC-NEWGEN Implementation Roadmap**  
  12-month phased transformation plan covering Foundation, Developer Experience, 4GL Features, and Enterprise Production readiness.

---

## 🏥 Clinical Systems, Forms & Intelligent Documentation (CDIE)

### 📋 [PracticeForceOneAllForms](PracticeForceOneAllForms)
**All Forms CF — Catalog Architecture & Clinical Utilization Guide**
* Master catalog architecture spanning **2,110 Configurable Forms (CF)** across 5 operational spheres:
  * **Clinical Specialties** (~1,550 forms across 30+ medical specialties)
  * **Encounter & Visit Notes** (~120 forms: SOAP, intake, pre-check-in, ROS, exams)
  * **Aesthetics & Cash-Pay** (~140 forms: cosmetic consultation, Botox/filler logs, phototherapy)
  * **Revenue Cycle (RCM) & Billing** (~180 forms: fee schedules, claims, denials, payments)
  * **Practice Administration & Reference** (~120 forms: RBAC, credentials, audit logs)
* Details the four clinical access vectors: Master CF Launcher (`/ui/cf.html?formType=cf_launcher`), In-Encounter CDIE Action Center, Longitudinal Patient Chart, and Specialty Worklists.

### 🩺 [PracticeForceOneEncounterTest](PracticeForceOneEncounterTest)
**Encounter Work & Clinical Intelligence Testing Guide**
* Step-by-step clinical walkthrough taking encounters from "Not Assessed" (0%) to "Ready to Sign" (100%).
* Complete verification of Clinical Documentation Intelligence (CDIE) rules engine, photo persistence, 3D anatomical dose mapping diagram, inline document cards, and persistent 9-button clinical toolbar.

### 📝 [PracticeForceOneEncounterTestRegistration](PracticeForceOneEncounterTestRegistration)
**Patient Portal 7-Step Registration & Intake Wizard**
* Comprehensive guide to the self-pay aesthetic intake wizard in the patient portal (`/ui/portal/`).
* Covers demographics, emergency contacts, aesthetic treatment history, polypharmacy safety screening, Good Faith Exam (GFE) requirements, and statutory electronic consents.

### 🔄 [PracticeForceOneBusinessProcessFlowchart](PracticeForceOneBusinessProcessFlowchart)
**Master Business Process Flowchart & Clinical Training Guide**
* 6-swimlane Mermaid business process flowchart mapping the complete aesthetic patient lifecycle.
* Safety gate precedence rules, 18-rule CDIE training matrix, staff troubleshooting quick-card, and RACI handoff matrix.

---

## 🧪 User Acceptance & Discrete Lifecycle Proof (DLP) Journeys

### 📊 [PracticeForceOneDlpIndex](PracticeForceOneDlpIndex)
**Master Index: 36 Discrete Lifecycle Proof (DLP) Journeys (ReCenter Oasis LLC)**
* Official test execution scorecard (100% pass rate across local and cloud environments).
* Domain breakdown across 6 aesthetic specialties:
  1. Facial Aesthetics & Neuromodulators (`DLP-OAS-01` to `06`)
  2. Dermal Fillers & Facial Volumization (`DLP-OAS-07` to `12`)
  3. Biostimulators & Regenerative Aesthetics (`DLP-OAS-13` to `18`)
  4. Energy-Based Devices & Medical Skin Resurfacing (`DLP-OAS-19` to `24`)
  5. MedSpa Metabolic Wellness, GLP-1 & IV Therapy (`DLP-OAS-25` to `30`)
  6. Aesthetic Safety Gates, Refusals & Emergency Protocols (`DLP-OAS-31` to `36`)

### 📑 [PracticeForceOneUatDlpCatalog](PracticeForceOneUatDlpCatalog)
**PracticeForceOne — Staging Data / Tests / User Acceptance DLP Journey Catalog**
* Complete catalog of 36 discrete lifecycle proof test journeys in `staging.html#uatTests`.
* Every test spans from Patient Portal self-registration through clinical intake, CDIE evaluation, POS Payment, and compliance audit.
* 100% Cash-Pay / POS Financing / Memberships invariant (**Zero Insurance Claims**).

### 🎮 [PracticeForceOneInAppDLPJourneyStudio](PracticeForceOneInAppDLPJourneyStudio)
**In-App Interactive DLP Journey Studio (`/ui/dlp-journeys.html`)**
* Direct browser-based execution of clinical, operational, and financial test journeys.
* Interactive step runner with live API execution, direct screen links, and real-time invariant assertions.

### 📚 Day-in-the-Life Walkthrough Library
* **[PracticeForceOneDLPWalkthroughs](PracticeForceOneDLPWalkthroughs)** — **Master Walkthrough Index**: Directory of all end-to-end clinical day walkthroughs across medical and aesthetic practices.
* **[PracticeForceOneDLP-OAS-01Walkthrough](PracticeForceOneDLP-OAS-01Walkthrough)** — Full-Face Staged Restoration 3-visit longitudinal care arc (Botox → Voluma XC → Kysse).
* **[PracticeForceOneDLP1DeepDiveWalkthrough](PracticeForceOneDLP1DeepDiveWalkthrough)** — Wednesday clinical demonstration at ReCenter Medical (CHF/AFib on warfarin, ~28 CDIE actions, signature refusal safety controls).
* **[PracticeForceOneDLP1ADeepDiveWalkthrough](PracticeForceOneDLP1ADeepDiveWalkthrough)** — Full portal registration to human review gate.
* **[PracticeForceOneDLP2DeepDiveWalkthrough](PracticeForceOneDLP2DeepDiveWalkthrough)** — Demonstration at ReCenter Oasis (first neurotoxin treatment, Good Faith Exam, product-lot tracking).
* **[PracticeForceOneDLP2ADeepDiveWalkthrough](PracticeForceOneDLP2ADeepDiveWalkthrough)** — Aesthetics portal registration to human review gate.
* **[PracticeForceOneDLP66Script](PracticeForceOneDLP66Script)** — **DLP Scenario 66 Master Training Specification**: Elena Vance aesthetic forms multi-form clinical lifecycle (Revision 10/11/2026, Paper Consent Blocker `REG-SCR-19`, 36U Botox + 1.0 mL Restylane Kysse, Square Terminal POS settlement).
* **[PracticeForceOneDLP-SCR-66DeepDiveWalkthrough](PracticeForceOneDLP-SCR-66DeepDiveWalkthrough)** — Elena Vance deep dive walkthrough (Aesthetic Forms in Encounter & Paper Treatment Consent Clearance).
* **[PracticeForceOneAestheticsDLP66Walkthrough](PracticeForceOneAestheticsDLP66Walkthrough)** — Aesthetics DLP 66 multi-form encounter clinical walkthrough.

---

## 📋 Workflow, Kanban & Command Surfaces

### 🗂️ [PracticeForceOneReCenterKanban](PracticeForceOneReCenterKanban)
**ReCenter Kanban — Why These Lanes**
* Clinical and operational rationale for every lane in ReCenter Medical LLC (23 lanes) and ReCenter Oasis LLC (16 lanes).
* Explains why seven claims/billing lanes are deliberately absent from the cash-pay aesthetic board.
* Practice-scoped lane catalog resolution and multi-tenant isolation.

### 🎴 [PracticeForceOneKanban](PracticeForceOneKanban)
**Kanban Card & Right-Panel Catalog**
* Exhaustive specification of the 16 card/panel fields and 21 action buttons available across all board types.
* Per-item implementation status measured against live server projection and client runtime code.

### 📐 [PracticeForceOneGenericKanbanPlan](PracticeForceOneGenericKanbanPlan)
**Generic Workflow / Kanban Framework Plan**
* Architecture for clinic-defined, zero-code, zero-deploy Kanban workflows (referrals, prior authorizations, supplement orders, recall).
* Built on top of `engine_configs` workflow definitions without introducing a second engine.

### 📈 [PracticeForceOneDashboard](PracticeForceOneDashboard)
**Configurable Event Dashboard & Command Surface**
* Event-sourced command surface with per-user widget configuration, baselines, and resettable counters.
* Immutable audit event stream capturing EDI transactions, Kanban movements, registrations, and database mutations.

---

## ⚙️ Configuration, Menus, Enterprise Governance & Accounting (PFO CF System)

* 💰 **[PracticeForceOneAccounting](PracticeForceOneAccounting)** — **Enterprise Accounting & Multi-Entity Financial Architecture Deep Dive**: Complete implementation specification for PF1's native double-entry General Ledger (GL), 7-dimensional organizational hierarchy (`Organization ➔ Legal Entity ➔ Practice ➔ Location ➔ Cost Center ➔ Provider ➔ Source Record`), GAAP Accrual + Tax Cash dual-basis accounting, ASC 606 deferred revenue sub-ledger (packages, unit banks, memberships, gift cards), 3-way DSCSA inventory lot COGS matching, intercompany MSO management fee sweeps, 22 `acct_*` database tables (Schema V140), REST APIs, and 7 financial UI surfaces.
* 🏢 **[PracticeForceOneOrganizations](PracticeForceOneOrganizations)** — **Organizations & Multi-Practice Enterprise Architecture**: Consolidated governance, HIPAA Affiliated Covered Entity (ACE) model, MSO/CPOM legal structure (*ReCenter MSO, LLC*, *ReCenter Oasis, LLC*, *ReCenter Medical, P.C.*), unified Enterprise EMPI vs. isolated clinic scheduling/Kanban/chart/billing, database rollout, and global header clinic switcher.
* 📧 **[AccountingEmail](AccountingEmail)** — **Owner Executive Briefing (Accounting Arm)**: Executive summary briefing for ownership on the PF1 Enterprise Accounting & Multi-Entity Financial Engine.
* 🌳 **[PracticeForceOneConfigurationTrees](PracticeForceOneConfigurationTrees)** — **4-Layer Configuration Trees, Feature-Pack Mixins & Tree Variants Guide**: Complete architectural & operator guide explaining how Base Configuration Trees (`OasisBaseline@1.0.0`, `@pfo/tree-medical-primary@1.0.0`), Cross-Tree Feature-Pack Mixins, Thin Practice Deltas (`practice_config_deltas`), and Materialized Effective Configs (`effective_engine_configs`) work, plus step-by-step instructions for creating and publishing new tree variants via the UI, REST API, or SQL.
* 🏛️ **[Architecture10132026](Architecture10132026)** — **Master Platform & Configuration Tree Architecture Specification (Oct 2026)**: End-to-end architecture specification including Sections 6.4–6.8 on the Versioned Hierarchical Configuration Tree, Declarative Clinical Scales (`GAP-2`), Visual Policy & `JSONLogic` Rules Builder (`GAP-3`), and Minimal JSON-Patch Diffing (`GAP-4`).
* **[PracticeForceOnePracticeConfiguration](PracticeForceOnePracticeConfiguration)** — Per-practice configuration console (`Practice Config & Blueprints` `/ui/cf-editor.html?mode=policy` and `Practice Configuration CF`).
* **[PracticeForceOneCFInventory](PracticeForceOneCFInventory)** — Complete inventory of every configurable form, field schema, and active database configuration.
* **[PracticeForceOneSystemConfigurationGuide](PracticeForceOneSystemConfigurationGuide)** — What is configurable, where definitions reside, how runtime resolution occurs, and administrative governance.
* **[PracticeForceOneConfigurationPromotion](PracticeForceOneConfigurationPromotion)** & **[PracticeForceOneConfigurationPromotionErrata](PracticeForceOneConfigurationPromotionErrata)** — Safe promotion channel for moving configurations from development/staging to production.
* **[PracticeForceOneConfigurationPrecedence](PracticeForceOneConfigurationPrecedence)** — Rule-based resolution determining precedence when multiple configuration sources overlap.
* **[PracticeForceOneMenuScreenInventory](PracticeForceOneMenuScreenInventory)** — Catalog of every sidebar menu, workspace screen, and navigation route.
* **[PracticeForceOneAdminMenuSpec](PracticeForceOneAdminMenuSpec)** — Specification for System Administration, Developer Tools, and Release Control interfaces.
* **[PracticeForceOneReleaseCoordination](PracticeForceOneReleaseCoordination)** — Synchronizing compiled bytecode, database DDL migrations, and dynamic JSON configurations across releases.
* **[PracticeForceOnePatientID](PracticeForceOnePatientID)** — Architectural standard enforcing unified patient identification across all clinical, billing, and portal views.

---

## 🚀 Pilot Readiness, Blockers & Go-Live Governance

* **[PracticeForceOnePilotPosition](PracticeForceOnePilotPosition)** — Authoritative current state of the pilot readiness scorecard.
* **[PracticeForceOnePilotBlockers20260905](PracticeForceOnePilotBlockers20260905)** — Comprehensive blocker register and gate criteria required for clinical go-live.
* **[PracticeForceOneOasisChecklist](PracticeForceOneOasisChecklist)** — 11-gate assessment audit verifying clinical safety, cash-pay journeys, and tenant boundaries.
* **[PracticeForceOneMasterToDo](PracticeForceOneMasterToDo)** — Evergreen master task list tracking operational deliverables toward pilot launch.

---

## 🔧 Technical Documentation & JAC Platform Foundations

### ⚙️ [AllPhases.md](AllPhases.md)
**JAC Build System Documentation**
* Two-phase bootstrap and self-compilation architecture in `allphases.bat`.
* Phase 1: Java bootstrap compilation → `jac.jar`. Phase 2: JAC self-compiles script components → `mic.jar`.
* Build pipeline performance, dependency trees, and modernized toolchain comparison.

### 🚀 [Jrun.md](Jrun.md)
**JAC Runtime System: .jrun Execution**
* Windows file-association launcher and execution flow (`jrundirect.bat` → `Job.bat` → `Java`).
* JIT on-demand script compilation, comprehensive classpath configuration (Jetty 12, PostgreSQL, HAPI FHIR), and profiling.

### 🐛 [How-to-Debug-VC.md](How-to-Debug-VC.md)
**Debugging JAC Applications with Visual Studio Code**
* Remote attach debugging setup (JDWP port 8000) for stepping through generated Java code.
* Breakpoint strategies, logpoints, exception intercepts, and runtime source mapping.

### 🎓 [Demo.md](Demo.md)
**JAC Demonstrations & Examples**
* 13 major demonstration suites: basic syntax, JSON parsing, RETE rule engine, report generation, and multi-agent coordination.

### 🏗️ [ARM-JAC-MIC.md](ARM-JAC-MIC.md)
**Three-Layer Architecture Explained**
* Layer 1: JAC Engine (Core compiler & runtime).
* Layer 2: ARM Templates (Architects Resource Model code generation templates).
* Layer 3: MIC Framework (Model-Interface-Controller enterprise application components).

### 🛠️ Templates & Runtime Configuration
* **[jac2024-conf.md](jac2024-conf.md)** — Build templates in `conf/` (`jac.make`, `mic.make`, import scripts, class structures).
* **[jac2024-config.md](jac2024-config.md)** — Runtime configuration in `config/` (`Properties.xml`, connection pooling, type mappings).
* **[Database-Setup.md](Database-Setup.md)** — PostgreSQL 17 installation, schema provisioning, credentials, and connection pools.
* **[JSON-Implementation.md](JSON-Implementation.md)** & **[JSON-Roadmap.md](JSON-Roadmap.md)** — Native JSON parsing, schema validation, and XML/JSON bi-directional converters.

---

## 💼 Strategic Analysis, Business Case & Legal

* **[PracticeForceOnePracticeNow](PracticeForceOnePracticeNow)** — **PracticeForceOne vs. Practice Now (PatientNow / EnvisionNow / RxPhoto) Deep Dive, Pricing & Marketing Evaluation**: 14-domain architectural, clinical, financial, pricing/3-year TCO (`$22.8K` vs. `$88.1K`), and sales positioning comparison contrasting PatientNow's 3-codebase PE roll-up against PF1's single-schema continuum.
* **[PracticeForceOneCommercialStrategyCurrent](PracticeForceOneCommercialStrategyCurrent)** — **Canonical Commercial Strategy & Evidence Ledger**: Multi-practice validation model across ReCenter Oasis and ReCenter Medical.
* **[BusinessCase.md](BusinessCase.md)** — **Financial & Market Justification**: $40B+ TAM, 3,033% 5-year ROI, 18-36 month payback period, and 97% infrastructure cost savings.
* **🎯 [CompetitiveAnalysis.md](CompetitiveAnalysis.md)** — **Market Landscape**: Competitive positioning against OutSystems, Mendix, Microsoft Power Apps, and Oracle APEX.
* **⚖️ [PracticeForceOneLegal](PracticeForceOneLegal)** — **Legal, Regulatory & Go-Live Path**: HIPAA compliance, Business Associate Agreements (BAAs), Clearinghouse EDI (837/835), eRx/EPCS certification, and SOC 2 / HITRUST roadmap.
* **🏛️ [PracticeForceOneArchAsses7-26-2026](PracticeForceOneArchAsses7-26-2026)** — Full architecture assessment, guardrail run analysis, and purity scoring.

---

## 🎯 Quick Start Guides

| Role | Recommended First Steps |
| :--- | :--- |
| **Clinicians & Clinic Staff** | 1. Review [PracticeForceOneBusinessProcessFlowchart](PracticeForceOneBusinessProcessFlowchart) (10 min)<br/>2. Read [PracticeForceOneEncounterTestRegistration](PracticeForceOneEncounterTestRegistration) (15 min)<br/>3. Explore [PracticeForceOneEncounterTest](PracticeForceOneEncounterTest) for encounter documentation (20 min) |
| **New JAC Developers** | 1. Read [CLAUDE.md](CLAUDE.md) for quick orientation (15 min)<br/>2. Walk through [Demo.md](Demo.md) HelloWorld and examples (30 min)<br/>3. Study [ARM-JAC-MIC.md](ARM-JAC-MIC.md) three-layer architecture (30 min)<br/>4. Set up PostgreSQL with [Database-Setup.md](Database-Setup.md) (20 min) |
| **Enterprise Architects** | 1. Deep dive into [NEWGEN.md](NEWGEN.md) (1-2 hours)<br/>2. Review [Roadmap.md](Roadmap.md) implementation milestones (30 min)<br/>3. Study [PracticeForceOneAllForms](PracticeForceOneAllForms) and [PracticeForceOneGenericKanbanPlan](PracticeForceOneGenericKanbanPlan) (45 min) |
| **Business & Executive Leads** | 1. Review [BusinessCase.md](BusinessCase.md) Executive Summary (5 min)<br/>2. Study [CompetitiveAnalysis.md](CompetitiveAnalysis.md) market positioning (10 min)<br/>3. Review [PracticeForceOnePilotPosition](PracticeForceOnePilotPosition) (10 min) |

---

## 🏆 Platform Vision, Business Value & Goals

### Transforming Enterprise RAD with JAC-NEWGEN:
* ✅ **10x Faster Iteration** — Instant JIT compilation eliminates traditional multi-minute packaging cycles.
* ✅ **Zero Vendor Lock-In** — Emits standard, production-ready Java output without runtime license penalties.
* ✅ **Enterprise Observability** — Built-in structured audit trails, OpenTelemetry hooks, and system metric endpoints.
* ✅ **Model-Driven Agility** — Unified declarative schemas for forms, workflows, database DDL, and REST APIs.

### Financial Summary:

| Metric | Projection |
| :--- | :--- |
| **Target Addressable Market (TAM)** | $40B+ (19% CAGR) |
| **Initial Platform Investment** | $800K Year 1 |
| **Projected 5-Year Net ROI** | 3,033% (NPV $15M - $45M) |
| **Infrastructure Savings vs OutSystems** | 97% savings ($1M+ over 3 years) |

---

## ⚡ Recent Platform Milestones

### September 2026
* 🎉 **36 Oasis MedSpa DLP Lifecycle Suite Launched** — Full end-to-end verification catalog across 6 aesthetic domains with 100% Cash-Pay POS zero-claims invariant (`PracticeForceOneDlpIndex`, `PracticeForceOneUatDlpCatalog`).
* 📖 **36 Dedicated DLP-OAS Walkthrough Pages** — Published comprehensive step-by-step guides for all 36 journeys (`PracticeForceOneDLP-OAS-01Walkthrough` through `36Walkthrough`).
* 🩺 **2,110 Forms CF Catalog Documented** — Complete clinical architecture guide published for the Configurable Forms repository and encounter attachment vectors (`PracticeForceOneAllForms`).
* 🎮 **Interactive DLP Journey Studio** — Browser-based step-by-step journey execution console deployed (`PracticeForceOneInAppDLPJourneyStudio`).
* 🏥 **Clinical Documentation Intelligence (CDIE) & Portal Intake Guides** — Published encounter testing guides and portal registration workflows (`PracticeForceOneEncounterTest`, `PracticeForceOneEncounterTestRegistration`).
* 📊 **Modernized Master Wiki Index** — Rebuilt authoritative index reconciling 393 root pages and 146 archived pages (`PracticeForceOne-0Index`).

### August 2026
* 🛡️ **Pilot Blocker Governance & Oasis Checklist** — Formalized 11 pilot readiness gates and active blocker tracking (`PracticeForceOnePilotBlockers20260905`, `PracticeForceOneOasisChecklist`).
* 🗂️ **Kanban & System Configuration Baselines** — Established ReCenter Medical and Oasis lane specifications and promotion rules (`PracticeForceOneReCenterKanban`, `PracticeForceOneCFInventory`).

### Historical JAC Modernization
* ✅ **XML to JSON Converter Engine** — 344 XML models migrated to canonical JSON across core generators.
* ✅ **Jetty 12 & Jakarta EE 10 Integration** — Full runtime modernization with native Jakarta servlet interfaces.
* ✅ **VS Code Remote Attach Debugging** — JDWP integration and step-by-step debugging guides (`How-to-Debug-VC.md`).

---

## 📖 Document Quick Reference Matrix

| Document | Purpose | Scope / Length | Target Audience |
| :--- | :--- | :--- | :--- |
| **[PracticeForceOne-0Index](PracticeForceOne-0Index)** | Complete Wiki Index & Page Census | 55 KB | All Users & Contributors |
| **[PracticeForceOneAllForms](PracticeForceOneAllForms)** | 2,110 Configurable Forms Catalog & Usage | 15 KB | Clinicians, Admins, Developers |
| **[PracticeForceOneDlpIndex](PracticeForceOneDlpIndex)** | 36 Oasis MedSpa DLP Journeys Index | 18 KB | QA, Clinical Staff, Leadership |
| **[PracticeForceOneUatDlpCatalog](PracticeForceOneUatDlpCatalog)** | Comprehensive DLP Test Journey Catalog | 22 KB | QA Engineers, Product Owners |
| **[PracticeForceOneEncounterTest](PracticeForceOneEncounterTest)** | Encounter CDIE Testing & Documentation Guide | 18 KB | Clinicians, Providers, QA |
| **[PracticeForceOneEncounterTestRegistration](PracticeForceOneEncounterTestRegistration)** | Patient Portal 7-Step Intake Guide | 16 KB | Front Desk, Portal Staff, QA |
| **[PracticeForceOneBusinessProcessFlowchart](PracticeForceOneBusinessProcessFlowchart)** | 6-Swimlane Process Map & CDIE Matrix | 22 KB | Clinical Operations, Trainers |
| **[PracticeForceOneReCenterKanban](PracticeForceOneReCenterKanban)** | Multi-Tenant Kanban Lane Architecture | 12 KB | Operations, Product Managers |
| **[CLAUDE.md](CLAUDE.md)** | Developer Quick Reference & JAC Cheatsheet | 5 pages | Developers, Engineers |
| **[NEWGEN.md](NEWGEN.md)** | Next-Generation Architecture Blueprint | 200+ pages | Architects, Technical Leads |
| **[Roadmap.md](Roadmap.md)** | 12-Month Technical Implementation Plan | 54 pages | Engineering Managers, Leads |
| **[AllPhases.md](AllPhases.md)** | Two-Phase Build System Deep-Dive | 35 pages | Build & Systems Engineers |
| **[Jrun.md](Jrun.md)** | Runtime System & JIT Execution Engine | 42 pages | System Admins, Developers |
| **[How-to-Debug-VC.md](How-to-Debug-VC.md)** | Visual Studio Code Debugging Guide | 30 pages | Developers, Debuggers |
| **[Demo.md](Demo.md)** | Demonstration Suites & Code Examples | 48 pages | Developers, Learners |
| **[ARM-JAC-MIC.md](ARM-JAC-MIC.md)** | Three-Layer Enterprise Architecture | 38 pages | Enterprise Architects |
| **[BusinessCase.md](BusinessCase.md)** | Financial Justification & ROI Model | 60 pages | Executives, Investors |
| **[CompetitiveAnalysis.md](CompetitiveAnalysis.md)** | Market Landscape vs Low-Code Competitors | 45 pages | Business Strategists |
| **[PracticeForceOneLegal](PracticeForceOneLegal)** | Regulatory, HIPAA & EDI Compliance Path | 35 pages | Compliance Officers, Counsel |
