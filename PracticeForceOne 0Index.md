# PracticeForceOne Wiki Index

Review date: 2026-07-24
Last updated: 2026-07-24

This index lists the markdown pages in the ArchitectsCompanion wiki with direct wiki links, extracted descriptions, and the best available last-updated date. PracticeForceOne pages are listed first because they are the active product documentation set under deep-dive review.

> NOTE (2026-07-24 truth-pass): **MR2-MR7 are all DELIVERED** (MR7 closed 2026-07-07, CI/CD absorbed into MR7 lane). Active lanes: **MR8** (platform security + governance), **MR9** (ECW Front Office/Portal parity), **MR10** (Architecture Upgrade Program, paper-only pre-August). **FOUNDER DIRECTIVE 2026-07-19:** PracticeForceOne is a **configurable healthcare app platform** — not screens, not an EHR. Definitions + generic runtime engines assemble applications; the Definition Repository is the single source of truth. Platform architecture is codified in [PracticeForceOnePlatformArchitecture](PracticeForceOnePlatformArchitecture) (NORTH STAR — read before designing anything). Live build: **1943** (Gate 251/251 GREEN; CF-14 AUGUST DEMO PATH PASSES). August 2026 demo path (Schedule→Check-In→Eligibility→Chart→Encounter→Checkout) verified end-to-end. The MR2-era itemized table below (rows dated 2026-06-05) is PARTIAL; ~70 pages created since 2026-06-23 are catalogued in the expanded "Newer PracticeForceOne Pages" section below.

Date source priority: explicit `Review date`, `Last updated`, or `Date` line from the document, then the latest Git commit date for that file. Untracked files use the current review date.

## PracticeForceOne Pages

| Wiki Page | Description | Last Updated |
| --- | --- | --- |
| [PracticeForceOne](PracticeForceOne) | Current product documentation hub for the standalone PracticeForceOne patient-to-payment platform (active release MR7; MR2-MR6 delivered) | 2026-06-05 |
| [PracticeForceOneAgentCoordination](PracticeForceOneAgentCoordination) | Agent coordination guide for ownership, sequencing, handoffs, deploy boundaries, and JAC-safe development rules | 2026-06-05 |
| [PracticeForceOneAI](PracticeForceOneAI) | AI architecture and governance guide for coding, denials, appeals, charge optimization, recommendations, controls, and auditability | 2026-06-05 |
| [PracticeForceOneAIPrompts](PracticeForceOneAIPrompts) | Prompt library and prompt design notes for AI-assisted coding, claims, denials, appeals, and billing workflows | 2026-06-05 |
| [PracticeForceOneBrochure](PracticeForceOneBrochure) | Customer-facing brochure for the current PracticeForceOne platform: portal, chart, calendar, Kanban, encounter, coding, RCM, staging, and operations | 2026-06-05 |
| [PracticeForceOneBusinessAnalysis](PracticeForceOneBusinessAnalysis) | Current business analysis for PracticeForceOne as an ambulatory clinical operations and revenue command center through MR2 | 2026-06-05 |
| [PracticeForceOneBusinessOpportunity](PracticeForceOneBusinessOpportunity) | Founder and market opportunity document for PracticeForceOne clinic operations and billing services strategy | 2026-06-05 |
| [PracticeForceOneBusinessPlan](PracticeForceOneBusinessPlan) | Business plan covering market, product, services, operating model, pricing, revenue, and go-to-market strategy | 2026-06-05 |
| [PracticeForceOneCalendar](PracticeForceOneCalendar) | Current Calendar and provider-availability guide for scheduling, openings, appointment modification, state-safe workflow, and Kanban handoff | 2026-06-05 |
| [PracticeForceOneCommercialDbSchema](PracticeForceOneCommercialDbSchema) | Commercial-grade database schema guide for patient, payer, claim, billing, and operational data | 2026-06-05 |
| [PracticeForceOneComparisonDeepDivetoWaystar](PracticeForceOneComparisonDeepDivetoWaystar) | Comparison deep dive against Waystar for product strategy, workflow ownership, RCM infrastructure, and sales positioning | 2026-06-05 |
| [PracticeForceOneCompetitorComparison](PracticeForceOneCompetitorComparison) | Competitive comparison against healthcare operations, EHR, RCM, clearinghouse, and claims platforms | 2026-06-05 |
| [PracticeForceOneDbSchema](PracticeForceOneDbSchema) | Database schema reference for application tables, fields, relationships, generated data objects, and operational storage | 2026-06-05 |
| [PracticeForceOneEDI](PracticeForceOneEDI) | EDI implementation guide for claims submission, acknowledgments, eligibility, remittance, and transaction handling | 2026-06-05 |
| [PracticeForceOneECWPracticeFusion](PracticeForceOneECWPracticeFusion) | Deep-dive comparison of PracticeForceOne, eClinicalWorks, and Practice Fusion for ambulatory workflow, EHR, RCM, and clinic-operations positioning | 2026-06-05 |
| [PracticeForceOneEHR](PracticeForceOneEHR) | Current PracticeForceOne clinical platform scope covering portal, chart, Calendar, Kanban, encounter, charge review, RCM handoff, and post-MR2 clinical depth | 2026-06-05 |
| [PracticeForceOneEpicCernerComparison](PracticeForceOneEpicCernerComparison) | Comparison and conversion-context document for evaluating PracticeForceOne against familiar EHR workflows and enterprise EHR depth | 2026-06-05 |
| [PracticeForceOneExecutiveSales](PracticeForceOneExecutiveSales) | Executive sales brief for explaining PracticeForceOne to enterprise sales, cybersecurity, and healthcare operations stakeholders | 2026-06-05 |
| [PracticeForceOneFounderRoadmap](PracticeForceOneFounderRoadmap) | Current founder roadmap focused on MR2 runtime proof, workflow hardening, customer readiness, sales narrative, and disciplined clinical expansion | 2026-06-05 |
| [PracticeForceOneFullFeatures](PracticeForceOneFullFeatures) | Full current feature catalog for all PracticeForceOne functionality delivered up to and including MR2 | 2026-06-05 |
| [PracticeForceOneFullUserGuide](PracticeForceOneFullUserGuide) | Current full user guide for staff operation across portal review, chart, calendar, Kanban, encounter, Charge Review, RCM, staging, and admin | 2026-06-05 |
| [PracticeForceOneFullUserGuideV1_0](PracticeForceOneFullUserGuideV1_0) | Long-form v1.0 user guide and operating manual reference for PracticeForceOne workflows and administration | 2026-06-05 |
| [PracticeForceOneGCP](PracticeForceOneGCP) | Google Cloud environment guide for Cloud Run, Cloud SQL, infrastructure, deployment, and operations | 2026-06-05 |
| [PracticeForceOneHL7](PracticeForceOneHL7) | HL7/FHIR implementation guide for interoperability, prior authorization, clinical exchange, and external data connectivity | 2026-06-05 |
| [PracticeForceOneHowToSchedule](PracticeForceOneHowToSchedule) | How-to guide for state-safe scheduling, provider availability, appointment modification, and Kanban return focus | 2026-06-05 |
| [PracticeForceOneHowToScheduling](PracticeForceOneHowToScheduling) | Redirect/stub page pointing users to the maintained scheduling how-to guide | 2026-06-05 |
| [PracticeForceOneKanban](PracticeForceOneKanban) | Current Kanban operating-board guide covering source-record cards, lanes, right-pane actions, state rules, owner views, and evidence | 2026-06-05 |
| [PracticeForceOneLinkedIn](PracticeForceOneLinkedIn) | LinkedIn article series package focused on the PracticeForceOne AI-agent development story and market narrative | 2026-06-05 |
| [PracticeForceOneLinkedIn2](PracticeForceOneLinkedIn2) | Second LinkedIn article series package focused on practical AI-agent implementation lessons | 2026-06-05 |
| [PracticeForceOneLinkedIn2-Announcement](PracticeForceOneLinkedIn2-Announcement) | LinkedIn announcement introducing the second AI-agent implementation article series | 2026-06-05 |
| [PracticeForceOneLinkedIn2-Article-1](PracticeForceOneLinkedIn2-Article-1) | LinkedIn article on practical AI-agent implementation lessons | 2026-06-05 |
| [PracticeForceOneLinkedIn2-Article-2](PracticeForceOneLinkedIn2-Article-2) | LinkedIn article on practical AI-agent implementation lessons | 2026-06-05 |
| [PracticeForceOneLinkedIn2-Article-3](PracticeForceOneLinkedIn2-Article-3) | LinkedIn article on practical AI-agent implementation lessons | 2026-06-05 |
| [PracticeForceOneLinkedIn2-Article-4](PracticeForceOneLinkedIn2-Article-4) | LinkedIn article on practical AI-agent implementation lessons | 2026-06-05 |
| [PracticeForceOneLinkedIn2-Article-5](PracticeForceOneLinkedIn2-Article-5) | LinkedIn article on practical AI-agent implementation lessons | 2026-06-05 |
| [PracticeForceOneLinkedIn2-Article-6](PracticeForceOneLinkedIn2-Article-6) | LinkedIn article on practical AI-agent implementation lessons | 2026-06-05 |
| [PracticeForceOneLinkedIn2-Article-7](PracticeForceOneLinkedIn2-Article-7) | LinkedIn article on practical AI-agent implementation lessons | 2026-06-05 |
| [PracticeForceOneLinkedIn2-Article-8](PracticeForceOneLinkedIn2-Article-8) | LinkedIn article on practical AI-agent implementation lessons | 2026-06-05 |
| [PracticeForceOneLinkedIn2-Article-9](PracticeForceOneLinkedIn2-Article-9) | LinkedIn article on practical AI-agent implementation lessons | 2026-06-05 |
| [PracticeForceOneLinkedIn-Article-1](PracticeForceOneLinkedIn-Article-1) | LinkedIn article on the PracticeForceOne AI-agent build story | 2026-06-05 |
| [PracticeForceOneLinkedIn-Article-2](PracticeForceOneLinkedIn-Article-2) | LinkedIn article on the PracticeForceOne AI-agent build story | 2026-06-05 |
| [PracticeForceOneLinkedIn-Article-3](PracticeForceOneLinkedIn-Article-3) | LinkedIn article on the PracticeForceOne AI-agent build story | 2026-06-05 |
| [PracticeForceOneLinkedIn-Article-4](PracticeForceOneLinkedIn-Article-4) | LinkedIn article on the PracticeForceOne AI-agent build story | 2026-06-05 |
| [PracticeForceOneLinkedIn-Article-5](PracticeForceOneLinkedIn-Article-5) | LinkedIn article on the PracticeForceOne AI-agent build story | 2026-06-05 |
| [PracticeForceOneLinkedIn-Article-6](PracticeForceOneLinkedIn-Article-6) | LinkedIn article on the PracticeForceOne AI-agent build story | 2026-06-05 |
| [PracticeForceOneLinkedIn-Article-7](PracticeForceOneLinkedIn-Article-7) | LinkedIn article on the PracticeForceOne AI-agent build story | 2026-06-05 |
| [PracticeForceOneLinkedIn-Article-8](PracticeForceOneLinkedIn-Article-8) | LinkedIn article on the PracticeForceOne AI-agent build story | 2026-06-05 |
| [PracticeForceOneLinkedIn-Article-Intro](PracticeForceOneLinkedIn-Article-Intro) | Introductory LinkedIn article for the PracticeForceOne AI-agent build story | 2026-06-05 |
| [PracticeForceOneLogging](PracticeForceOneLogging) | Logging and observability assessment for auditability, diagnostics, runtime support, and operational logging | 2026-06-05 |
| [PracticeForceOneMajorRelease2](PracticeForceOneMajorRelease2) | Current MR2 standalone ambulatory platform roadmap and release-state summary | 2026-06-05 |
| [PracticeForceOneMicroservices](PracticeForceOneMicroservices) | Future microservices architecture and decomposition strategy for a distributed implementation | 2026-06-05 |
| [PracticeForceOneMocks](PracticeForceOneMocks) | Mock services and test scenario plan for development, UAT, payer simulation, and demonstration workflows | 2026-06-05 |
| [PracticeForceOneMRMR2CompleteReleaseContents](PracticeForceOneMRMR2CompleteReleaseContents) | Canonical inventory for all PracticeForceOne functionality delivered up to and including MR2 | 2026-06-05 |
| [PracticeForceOneMR2DayBoardLaneContract](PracticeForceOneMR2DayBoardLaneContract) | MR2 Kanban lane contract defining source records, eligibility, right-pane actions, and invalid transitions | 2026-06-05 |
| [PracticeForceOneMR2ImplementationBacklog](PracticeForceOneMR2ImplementationBacklog) | MR2 implementation backlog aligned to complete platform scope, evidence gates, and remaining credentialed runtime UAT | 2026-06-05 |
| [PracticeForceOneMR2ImportPreviewSpec](PracticeForceOneMR2ImportPreviewSpec) | Import preview specification for batch traceability, duplicate handling, review actions, and promotion safety | 2026-06-05 |
| [PracticeForceOneMR2LegacyArchiveChecklist](PracticeForceOneMR2LegacyArchiveChecklist) | Legacy archive and import checklist for historical data review, preservation, and controlled migration | 2026-06-05 |
| [PracticeForceOneMR2PilotScopeWorksheet](PracticeForceOneMR2PilotScopeWorksheet) | Seeded pilot scope worksheet for practice, location, provider, appointment, patient, and data boundaries | 2026-06-05 |
| [PracticeForceOneMR2SourceOfTruthWorksheet](PracticeForceOneMR2SourceOfTruthWorksheet) | Source-of-truth worksheet mapping each workflow/data domain to PracticeForceOne ownership, import posture, and open questions | 2026-06-05 |
| [PracticeForceOneMR2StagingImportSafetyPlan](PracticeForceOneMR2StagingImportSafetyPlan) | Staging and import safety plan for preview, promote, clear/reset, rollback, audit, and evidence guardrails | 2026-06-05 |
| [PracticeForceOneMR2StandaloneRCMChecklist](PracticeForceOneMR2StandaloneRCMChecklist) | Standalone RCM checklist for claims, clearinghouse, payments, denials, A/R, eligibility, authorization, and patient balance | 2026-06-05 |
| [PracticeForceOneMR2StandaloneSolutionPlan](PracticeForceOneMR2StandaloneSolutionPlan) | Standalone solution plan for PracticeForceOne ownership of portal, chart, calendar, encounter, RCM, staging, audit, and UAT | 2026-06-05 |
| [PracticeForceOneMR2UATEvidenceMatrix](PracticeForceOneMR2UATEvidenceMatrix) | MR2 UAT evidence matrix covering scenarios, validators, negative proof, runtime evidence, help, and deploy proof | 2026-06-05 |
| [PracticeForceOneNginx](PracticeForceOneNginx) | Nginx/UI service implementation notes for serving static frontend assets separately from the backend | 2026-06-05 |
| [PracticeForceOneOnePager](PracticeForceOneOnePager) | Executive one-page summary of the current PracticeForceOne platform, audience value, modules, differentiators, and release boundary | 2026-06-05 |
| [PracticeForceOneOpenSearch](PracticeForceOneOpenSearch) | OpenSearch integration design for search, indexing, log analysis, and operational discovery | 2026-06-05 |
| [PracticeForceOneOrganizations](PracticeForceOneOrganizations) | Organization management guide for top-level tenancy, practice relationships, users, scoping, and administration | 2026-06-05 |
| [PracticeForceOnePortal](PracticeForceOnePortal) | Current Patient Portal guide for registration, check-in, Dynamic Forms, Medicare/insurance, medication entry, card evidence, and staff review routing | 2026-06-05 |
| [PracticeForceOnePracticeEHR](PracticeForceOnePracticeEHR) | Current PracticeForceOne Clinical deep dive for portal, chart, Calendar, Kanban, encounter, charge review, RCM handoff, clinical boundaries, and runtime proof | 2026-06-05 |
| [PracticeForceOnePracticeEHRBuildPlan](PracticeForceOnePracticeEHRBuildPlan) | Current clinical build plan for PracticeForceOne functionality delivered through MR2, including portal, Kanban, chart, encounter, charge review, and evidence boundaries | 2026-06-05 |
| [PracticeForceOnePracticeEHRCapabilities](PracticeForceOnePracticeEHRCapabilities) | Current PracticeForceOne clinical capability reference covering patient access, scheduling, Kanban, chart, encounter, clinical follow-up, and RCM handoff | 2026-06-05 |
| [PracticeForceOnePracticeEHRCapabilityResearch](PracticeForceOnePracticeEHRCapabilityResearch) | Research notes on Practice EHR expectations, market capabilities, and clinical/administrative feature depth | 2026-06-05 |
| [PracticeForceOnePracticeEHRClinicalDataDepth](PracticeForceOnePracticeEHRClinicalDataDepth) | Current and planned clinical data depth for portal evidence, insurance, medications, allergies, encounters, clinical tasks, vitals, problems, notes, and interoperability | 2026-06-05 |
| [PracticeForceOnePracticeEHRCodebaseMap](PracticeForceOnePracticeEHRCodebaseMap) | Codebase map for PracticeForceOne clinical UI surfaces, router/API areas, staging seeds, validators, and JAC-safe edit rules | 2026-06-05 |
| [PracticeForceOnePracticeEHRFeatureImplementationChecklist](PracticeForceOnePracticeEHRFeatureImplementationChecklist) | Current implementation checklist for PracticeForceOne portal, calendar, Kanban, chart, encounter, charge review, clinical follow-up, and post-MR2 boundaries | 2026-06-05 |
| [PracticeForceOnePracticeEHRPartnerEventLog](PracticeForceOnePracticeEHRPartnerEventLog) | Partner event log design for payer, clearinghouse, portal, evidence, charge, clinical follow-up, payment, and integration-event traceability | 2026-06-05 |
| [PracticeForceOnePracticeEHRUATSeedInventory](PracticeForceOnePracticeEHRUATSeedInventory) | Current staging and UAT seed inventory for portal, insurance evidence, medication search, scheduling, Kanban, chart, encounter, charge review, clinical follow-up, and RCM proof | 2026-06-05 |
| [PracticeForceOneProviderResponse](PracticeForceOneProviderResponse) | Concise provider-facing response explaining PracticeForceOne, the clinic visit opportunity, and the business-development rationale | 2026-06-05 |
| [PracticeForceOneROICalculator](PracticeForceOneROICalculator) | ROI calculator concept and assumptions for financial value, productivity, denial reduction, and revenue impact | 2026-06-05 |
| [PracticeForceOneTraining](PracticeForceOneTraining) | Role-based training hub for front desk, clinical, provider, coder, biller, manager, and administrator workflows | 2026-06-05 |
| [PracticeForceOneUXOverhaul](PracticeForceOneUXOverhaul) | UX overhaul plan for navigation, usability, workflow surfaces, Kanban, Calendar, Patient Chart, Encounter, and Charge Review | 2026-06-05 |
| [PracticeForceOneWikiDeepDiveReviewTracker](PracticeForceOneWikiDeepDiveReviewTracker) | Tracker for PracticeForceOne wiki deep-dive review status, document groups, review priority, and remaining substantive passes | 2026-06-05 |
| [PracticeForceOneWorkflow](PracticeForceOneWorkflow) | Current day-in-the-life workflow narrative for the PracticeForceOne operating day through MR2 | 2026-06-05 |
| [PracticeForceOneWorkflowDescription](PracticeForceOneWorkflowDescription) | Current end-to-end workflow description from portal registration through review, scheduling, check-in, Kanban, chart, encounter, charge review, claim lifecycle, and billing closure | 2026-06-05 |
| [PracticeForceOneWorkflowInventory](PracticeForceOneWorkflowInventory) | Current workflow inventory for PracticeForceOne workflow families, source-record rules, Kanban states, and MR2 evidence coverage | 2026-06-05 |
| [PracticeForceOneWorkflowUATCoverage](PracticeForceOneWorkflowUATCoverage) | Current UAT coverage matrix mapping portal, Kanban, chart, encounter, charge review, RCM, clinical follow-up, and onboarding workflows to static evidence and runtime proof | 2026-06-05 |
| [PracticeForceOneWorkflowUATCoverageProof](PracticeForceOneWorkflowUATCoverageProof) | Current proof posture for MR2 static evidence, RCM UAT coverage, and remaining credentialed browser/API runtime workflows | 2026-06-05 |
| [PracticeForceOneWorkflowUserGuide](PracticeForceOneWorkflowUserGuide) | Current patient-to-payment workflow guide from portal intake through scheduling, encounter, coding, claim, denial, A/R, and patient balance | 2026-06-05 |
| [PracticeForceOne 0Index](PracticeForceOne-0Index) | Index of PracticeForceOne wiki pages with current descriptions and review dates | 2026-06-23 |

## Newer PracticeForceOne Pages (not yet itemized)

These PracticeForceOne pages were created/changed after the MR2-era index was generated. Updated 2026-07-24 to add ~70 pages created through MR8/MR9/MR10 + the platform architecture directive. "Confirmed 2026-06-23" or "Confirmed 2026-07-24" means the file exists as of that truth-pass date; open each page for its own internal status. **MR2-MR7 all delivered; MR8/MR9/MR10 are active.**

| Wiki Page | Description | Last Updated |
| --- | --- | --- |
| [PracticeForceOneMR3](PracticeForceOneMR3) | MR3 release page (delivered) | Confirmed 2026-06-23 |
| [PracticeForceOneMR3Plan](PracticeForceOneMR3Plan) | MR3 plan (delivered) | Confirmed 2026-06-23 |
| [PracticeForceOneMR3Table](PracticeForceOneMR3Table) | MR3 backlog/status table (delivered) | Confirmed 2026-06-23 |
| [PracticeForceOneMR4Backlog](PracticeForceOneMR4Backlog) | MR4 backlog (delivered) | Confirmed 2026-06-23 |
| [PracticeForceOneMR4Table](PracticeForceOneMR4Table) | MR4 backlog/status table (delivered) | Confirmed 2026-06-23 |
| [PracticeForceOneMR4PostAssessment](PracticeForceOneMR4PostAssessment) | MR4 post-delivery assessment | Confirmed 2026-06-23 |
| [PracticeForceOneMR5Table](PracticeForceOneMR5Table) | MR5 backlog/status table (delivered; DLP framework) | Confirmed 2026-06-23 |
| [PracticeForceOneMR5ScenariosInventory](PracticeForceOneMR5ScenariosInventory) | MR5 scenarios inventory | Confirmed 2026-06-23 |
| [PracticeForceOneMR6Table](PracticeForceOneMR6Table) | MR6 backlog/status table (DELIVERED 2026-06-22) | Confirmed 2026-06-23 |
| [PracticeForceOneMR6ArchitectureAudit](PracticeForceOneMR6ArchitectureAudit) | MR6 section-R architecture audit | Confirmed 2026-06-23 |
| [PracticeForceOneMR7Table](PracticeForceOneMR7Table) | MR7 backlog/status table (DELIVERED 2026-07-07; CI/CD absorbed into MR7 lane) | Confirmed 2026-07-24 |
| [PracticeForceOneJACTable](PracticeForceOneJACTable) | AgentJAC lane: JAC write-check + raw-SQL-to-CRUD (JAC9) program | Confirmed 2026-06-23 |
| [PracticeForceOneCICDMRTable](PracticeForceOneCICDMRTable) | AgentCICD lane backlog/status table (RETIRED 2026-07-07; CI/CD now = AgentMR7 lane) | Confirmed 2026-07-24 |
| [PracticeForceOneDashboardTable](PracticeForceOneDashboardTable) | Dashboard punch-list / invariant gate status | Confirmed 2026-06-23 |
| [PracticeForceOneDLP](PracticeForceOneDLP) | Day-in-the-Life (DLP) journeys overview | Confirmed 2026-06-23 |
| [PracticeForceOneDLP2Table](PracticeForceOneDLP2Table) | DLP lane backlog/status table | Confirmed 2026-06-23 |
| [PracticeForceOneDLPStepByStep](PracticeForceOneDLPStepByStep) | DLP journey step-by-step guide | Confirmed 2026-06-23 |
| [PracticeForceOneDLPInternals](PracticeForceOneDLPInternals) | DLP harness internals | Confirmed 2026-06-23 |
| [PracticeForceOneDLPExport](PracticeForceOneDLPExport) | DLP export | Confirmed 2026-06-23 |
| [PracticeForceOneMiscTable](PracticeForceOneMiscTable) | Miscellaneous cross-lane backlog table | Confirmed 2026-06-23 |
| [PracticeForceOneCICDConverstion](PracticeForceOneCICDConverstion) | CICD conversion notes | Confirmed 2026-06-23 |
| [PracticeForceOneFullCrosswalk](PracticeForceOneFullCrosswalk) | Full feature/crosswalk reference | Confirmed 2026-06-23 |
| [PracticeForceOneTaxonomy](PracticeForceOneTaxonomy) | Taxonomy reference | Confirmed 2026-06-23 |
| [PracticeForceOneLegal](PracticeForceOneLegal) | Legal notes | Confirmed 2026-06-23 |
| [PracticeForceOneOpenSource](PracticeForceOneOpenSource) | Open-source notes | Confirmed 2026-06-23 |
| [PracticeForceOnePriorEHRM](PracticeForceOnePriorEHRM) | Prior EHR/EHRM context | Confirmed 2026-06-23 |
| [PracticeForceOneClaudeAnalysis](PracticeForceOneClaudeAnalysis) | Claude analysis notes | Confirmed 2026-06-23 |
| [PracticeForceOneGPTAnalysis](PracticeForceOneGPTAnalysis) | GPT analysis notes | Confirmed 2026-06-23 |

### Pages Added Since 2026-06-23 (MR8/MR9/MR10 + Platform Directive era)

| Wiki Page | Description | Last Updated |
| --- | --- | --- |
| [PracticeForceOneClinicalDocumentContract](PracticeForceOneClinicalDocumentContract) | **THE ONE persistence contract for clinical documentation** — canonical document model, lifecycle/immutability rule, the encounter note, composable modules, DOMAIN separation, payload query, and the single binding block CF stamps across the catalog. LIVE + PROVEN (76/76 + 36/36, build 1974) | 2026-07-26 |
| [PracticeForceOneClinicalEvidenceContract](PracticeForceOneClinicalEvidenceContract) | Clinical Documentation Intelligence Engine persistence: evidence → rule evaluation → inference → recommendation, with explainability as columns (every recommendation cites its evidence). Schema live; API pending | 2026-07-26 |
| [PracticeForceOneSpecialtyForms](PracticeForceOneSpecialtyForms) | What the ~2,000 specialty forms are, why they exist, and the measured data-domain analysis behind the documentation programme (carries a 2026-07-26 status update) | 2026-07-26 |
| [PracticeForceOneSpecialtyTableClassification](PracticeForceOneSpecialtyTableClassification) | All 587 route-creatable tables classified A/B/C/D against production (229 never created, 286 empty, 72 hold data) + migration recommendation | 2026-07-26 |
| [PracticeForceOnePlatformArchitecture](PracticeForceOnePlatformArchitecture) | **NORTH STAR** — configurable healthcare app platform architecture (FOUNDER DIRECTIVE 2026-07-19); 3 layers: Runtime Engines + Healthcare Domain Services + Definitions; Unified Persistence Contract; read before designing anything | Confirmed 2026-07-24 |
| [PracticeForceOnePlatformArchitectureGuide](PracticeForceOnePlatformArchitectureGuide) | Component-by-component platform architecture narrative guide (companion to PlatformArchitecture.md) | Confirmed 2026-07-24 |
| [PracticeForceOneMR8Table](PracticeForceOneMR8Table) | MR8 commercial readiness + Platform Security (PHASE-II: Security Engine, RBAC, governance, auditing, package promotion) | Confirmed 2026-07-24 |
| [PracticeForceOneMR9Table](PracticeForceOneMR9Table) | MR9 backlog/status table — ECW Portal + FrontOffice parity; joint MR7+MR8 backlog | Confirmed 2026-07-24 |
| [PracticeForceOneMR9Roadmap](PracticeForceOneMR9Roadmap) | MR9 roadmap — ECW Portal and Front Office parity depth | Confirmed 2026-07-24 |
| [PracticeForceOneMR10Table](PracticeForceOneMR10Table) | MR10 Architecture Upgrade Program table (paper-only pre-August 2026; 10-item architecture review) | Confirmed 2026-07-24 |
| [PracticeForceOneAugustDemoCertification](PracticeForceOneAugustDemoCertification) | August 2026 demo path certification and evidence record (Schedule→Check-In→Eligibility→Chart→Encounter→Checkout; CF-14 gate 251/251 GREEN) | Confirmed 2026-07-24 |
| [PracticeForceOneClinicDayDemoScript](PracticeForceOneClinicDayDemoScript) | Step-by-step clinic day demo script for the August 2026 demonstration | Confirmed 2026-07-24 |
| [PracticeForceOneDemoScripts](PracticeForceOneDemoScripts) | Demo scripts collection for PracticeForceOne workflow demonstrations | Confirmed 2026-07-24 |
| [PracticeForceOneCFTable](PracticeForceOneCFTable) | Configurable Forms catalog status table (AgentCF lane; 540+ CF definitions, pfo-cf-v1 contract) | Confirmed 2026-07-24 |
| [PracticeForceOneCFGovernanceDesign](PracticeForceOneCFGovernanceDesign) | Configurable Forms governance design — pfo-cf-v1 contract, nav metadata stamp, field type registry | Confirmed 2026-07-24 |
| [PracticeForceOneCFConversionTable](PracticeForceOneCFConversionTable) | CF catalog conversion tracking table (ECW→CF parity progress) | Confirmed 2026-07-24 |
| [PracticeForceOneCFtoECWCrosswalk](PracticeForceOneCFtoECWCrosswalk) | CF form-to-ECW feature crosswalk | Confirmed 2026-07-24 |
| [PracticeForceOneAgentCFConversionPattern](PracticeForceOneAgentCFConversionPattern) | AgentCF lane: ECW-to-CF conversion patterns and zero-deploy PUT batch approach | Confirmed 2026-07-24 |
| [PracticeForceOneAgentCFDemoScript](PracticeForceOneAgentCFDemoScript) | AgentCF lane: demo script for CF-based clinical workflows | Confirmed 2026-07-24 |
| [PracticeForceOneWorkflowEngine](PracticeForceOneWorkflowEngine) | Workflow engine documentation — generic runtime executing workflow definitions | Confirmed 2026-07-24 |
| [PracticeForceOneWorkflowEditor](PracticeForceOneWorkflowEditor) | Workflow editor guide for authoring and editing workflow definitions | Confirmed 2026-07-24 |
| [PracticeForceOneDashboard](PracticeForceOneDashboard) | Dashboard feature documentation and widget reference | Confirmed 2026-07-24 |
| [PracticeForceOneDashboardAssessment](PracticeForceOneDashboardAssessment) | Dashboard assessment and capability evaluation | Confirmed 2026-07-24 |
| [PracticeForceOneDashboardOperatorGuide](PracticeForceOneDashboardOperatorGuide) | Dashboard operator guide for staff — Cockpit C1/C4/D4.1 modules | Confirmed 2026-07-24 |
| [PracticeForceOneKanbanEditor](PracticeForceOneKanbanEditor) | Kanban lane editor guide (CF-based definition authoring for Kanban lanes) | Confirmed 2026-07-24 |
| [PracticeForceOneKanbanJourneyVerification](PracticeForceOneKanbanJourneyVerification) | Kanban journey verification — evidence that Kanban state machine is correct | Confirmed 2026-07-24 |
| [PracticeForceOneKanbanLaneReference](PracticeForceOneKanbanLaneReference) | Kanban lane reference guide — lane names, source records, transitions | Confirmed 2026-07-24 |
| [PracticeForceOneMenuKey](PracticeForceOneMenuKey) | Menu/navigation key — dynamic CF-launcher nav metadata, group/icon/perm mapping | Confirmed 2026-07-24 |
| [PracticeForceOneRBACMatrix](PracticeForceOneRBACMatrix) | RBAC matrix — role-based access control matrix (LIVE build 1534+, SecurityFilter ON) | Confirmed 2026-07-24 |
| [PracticeForceOneDeploymentModelDecision](PracticeForceOneDeploymentModelDecision) | Deployment model decision — dual-lane contract (cloud hermetic lane + founder local lane; item 7 pending) | Confirmed 2026-07-24 |
| [PracticeForceOneCICDInternals](PracticeForceOneCICDInternals) | CICD internals — hermetic safe-canary cloud deploy, GCS build counter, deploy lock, dual-lane contract | Confirmed 2026-07-24 |
| [PracticeForceOnePracticeConfiguration](PracticeForceOnePracticeConfiguration) | Practice configuration guide — per-practice definition scoping, org-level scope, future per-practice migration | Confirmed 2026-07-24 |
| [PracticeForceOneFounderActionChecklists](PracticeForceOneFounderActionChecklists) | Founder action items A1-A7 — unblocking decisions and ⛔founder items | Confirmed 2026-07-24 |
| [PracticeForceOneFirstCustomerGoLiveChecklist](PracticeForceOneFirstCustomerGoLiveChecklist) | First customer go-live readiness checklist | Confirmed 2026-07-24 |
| [PracticeForceOneONCCertificationReadiness](PracticeForceOneONCCertificationReadiness) | ONC certification readiness assessment | Confirmed 2026-07-24 |
| [PracticeForceOneProductionConfidenceAttestation](PracticeForceOneProductionConfidenceAttestation) | Production confidence attestation record | Confirmed 2026-07-24 |
| [PracticeForceOneProductionRiskRegister](PracticeForceOneProductionRiskRegister) | Production risk register — active risks, mitigations, owners | Confirmed 2026-07-24 |
| [PracticeForceOneSupportProceduresKit](PracticeForceOneSupportProceduresKit) | Support procedures kit — issue triage, escalation, runbooks for staff support | Confirmed 2026-07-24 |
| [PracticeForceOneValueProposition](PracticeForceOneValueProposition) | Value proposition document — platform differentiation, workflow control, revenue impact | Confirmed 2026-07-24 |
| [PracticeForceOneCompetitiveLandscape](PracticeForceOneCompetitiveLandscape) | Competitive landscape analysis — positioning vs EHR/RCM/clearinghouse/claims platforms | Confirmed 2026-07-24 |
| [PracticeForceOneRevenueActivationPlan](PracticeForceOneRevenueActivationPlan) | Revenue activation plan — go-to-market, first customer, pilot conversion | Confirmed 2026-07-24 |
| [PracticeForceOneVendorActivationPlaybook](PracticeForceOneVendorActivationPlaybook) | Vendor activation playbook — payer, clearinghouse, EDI partner onboarding | Confirmed 2026-07-24 |
| [PracticeForceOneECWTable](PracticeForceOneECWTable) | ECW parity tracking table (AgentECW lane; all ECW parity findings) | Confirmed 2026-07-24 |
| [PracticeForceOneECWDeepDive](PracticeForceOneECWDeepDive) | ECW deep dive analysis — feature-by-feature eClinicalWorks comparison | Confirmed 2026-07-24 |
| [PracticeForceOneECWRollup](PracticeForceOneECWRollup) | ECW parity rollup summary — aggregate parity status by domain | Confirmed 2026-07-24 |
| [PracticeForceOneECWMatrixScheduling](PracticeForceOneECWMatrixScheduling) | ECW parity matrix: Scheduling domain | Confirmed 2026-07-24 |
| [PracticeForceOneECWMatrixFrontOffice](PracticeForceOneECWMatrixFrontOffice) | ECW parity matrix: Front Office domain | Confirmed 2026-07-24 |
| [PracticeForceOneECWMatrixClinical](PracticeForceOneECWMatrixClinical) | ECW parity matrix: Clinical domain | Confirmed 2026-07-24 |
| [PracticeForceOneECWMatrixBilling](PracticeForceOneECWMatrixBilling) | ECW parity matrix: Billing domain | Confirmed 2026-07-24 |
| [PracticeForceOneECWMatrixAdminSecurity](PracticeForceOneECWMatrixAdminSecurity) | ECW parity matrix: Admin + Security domain | Confirmed 2026-07-24 |
| [PracticeForceOneECWMatrixDocumentsLetters](PracticeForceOneECWMatrixDocumentsLetters) | ECW parity matrix: Documents + Letters domain | Confirmed 2026-07-24 |
| [PracticeForceOneECWMatrixOperationsOutreach](PracticeForceOneECWMatrixOperationsOutreach) | ECW parity matrix: Operations + Outreach domain | Confirmed 2026-07-24 |
| [PracticeForceOneECWMatrixPortalGlobal](PracticeForceOneECWMatrixPortalGlobal) | ECW parity matrix: Portal + Global domain | Confirmed 2026-07-24 |
| [PracticeForceOneECWMatrixReferralsOrdersLabs](PracticeForceOneECWMatrixReferralsOrdersLabs) | ECW parity matrix: Referrals, Orders, Labs domain | Confirmed 2026-07-24 |
| [PracticeForceOneECWMatrixRx](PracticeForceOneECWMatrixRx) | ECW parity matrix: Rx (prescriptions) domain | Confirmed 2026-07-24 |
| [PracticeForceOneCernerTable](PracticeForceOneCernerTable) | AgentCerner lane: 184 CER-* rows, Cerner feature parity review (COMPLETE 2026-07-08; 1,116 screens reviewed) | Confirmed 2026-07-24 |
| [PracticeForceOneEpicTable](PracticeForceOneEpicTable) | AgentEpic lane: 711 Epic screenshots, EPI-* rows, every-field review in progress | Confirmed 2026-07-24 |
| [PracticeForceOnePFO2Cerner](PracticeForceOnePFO2Cerner) | PFO to Cerner migration/comparison — positioning vs Cerner Millennium | Confirmed 2026-07-24 |
| [PracticeForceOneDLPTable](PracticeForceOneDLPTable) | DLP lane backlog/status table (AgentDLP; ECW-GL global-chrome assignment) | Confirmed 2026-07-24 |
| [PracticeForceOneDLP5Walkthrough](PracticeForceOneDLP5Walkthrough) | DLP journey 5 walkthrough | Confirmed 2026-07-24 |
| [PracticeForceOneDLP6Walkthrough](PracticeForceOneDLP6Walkthrough) | DLP journey 6 walkthrough | Confirmed 2026-07-24 |
| [PracticeForceOneDLP7Walkthrough](PracticeForceOneDLP7Walkthrough) | DLP journey 7 walkthrough | Confirmed 2026-07-24 |
| [PracticeForceOneDLPCF1](PracticeForceOneDLPCF1) | DLP CF integration journey 1 | Confirmed 2026-07-24 |
| [PracticeForceOneDLPCF1DetailedNarrative](PracticeForceOneDLPCF1DetailedNarrative) | DLP CF journey 1 detailed narrative | Confirmed 2026-07-24 |
| [PracticeForceOneDLPCF2](PracticeForceOneDLPCF2) | DLP CF journey 2 | Confirmed 2026-07-24 |
| [PracticeForceOneDLPCF3](PracticeForceOneDLPCF3) | DLP CF journey 3 | Confirmed 2026-07-24 |
| [PracticeForceOneDLPCF11Description](PracticeForceOneDLPCF11Description) | DLP CF journey 11 description | Confirmed 2026-07-24 |
| [PracticeForceOneDLPCF11Walkthrough](PracticeForceOneDLPCF11Walkthrough) | DLP CF journey 11 walkthrough | Confirmed 2026-07-24 |
| [PracticeForceOneDLPCF12Description](PracticeForceOneDLPCF12Description) | DLP CF journey 12 description | Confirmed 2026-07-24 |
| [PracticeForceOneDLPCF12Walkthrough](PracticeForceOneDLPCF12Walkthrough) | DLP CF journey 12 walkthrough | Confirmed 2026-07-24 |
| [PracticeForceOneDLPCF13Description](PracticeForceOneDLPCF13Description) | DLP CF journey 13 description | Confirmed 2026-07-24 |
| [PracticeForceOneDLPCF13Walkthrough](PracticeForceOneDLPCF13Walkthrough) | DLP CF journey 13 walkthrough | Confirmed 2026-07-24 |
| [PracticeForceOneDLPCFLibrary](PracticeForceOneDLPCFLibrary) | DLP CF library — reusable CF patterns for DLP journeys | Confirmed 2026-07-24 |
| [PracticeForceOneCRTable](PracticeForceOneCRTable) | CR lane tracking table | Confirmed 2026-07-24 |

In addition, an in-repo operational runbook library exists under `ArchitectsCompanion.wiki/runbooks/` (RB-1xx data/DB, RB-2xx deploy, RB-3xx infra/DNS/secrets/cost, RB-4xx forensics, RB-5xx UAT/DLP/dashboard/wiki) -- see [runbooks/README](runbooks/README). These are not itemized individually here.

## Other Root Wiki Pages

| Wiki Page | Description | Last Updated |
| --- | --- | --- |
| [AllowanceAlley](AllowanceAlley) | All six JAC generator examples now include **AllowanceAlley** examples - a complete family allowance and chore management system. This unified domain model demonstrates how all generators work together acros... | 2025-10-30 |
| [AllowanceAlleyTestOrchestration](AllowanceAlleyTestOrchestration) | ``` BLOCKER: allPhases build must complete before any testing | 2025-11-11 |
| [AllPhases](AllPhases) | `allphases.bat` is the **master build script** for the JAC (Java Architects Companion) compiler system. It orchestrates a complete rebuild of the JAC platform from source code, producing two critical JAR fil... | 2025-10-21 |
| [ApplicationFundamentals](ApplicationFundamentals) | A comprehensive guide for building new applications using the JAC (Java Architects Companion) framework, based on the AllowanceAlley reference implementation. 1. [Initial Planning](#1-initial-planning) | 2025-12-15 |
| [ARM-JAC-MIC](ARM-JAC-MIC) | The JAC ecosystem is built on a three-layer architecture, where each layer provides specific functionality and builds upon the layer below it: ``` | 2025-10-20 |
| [awarchitecture](awarchitecture) | AllowanceAlley is a **full-stack family management application** built on the JAC (Java Architects Companion) framework. This document details the complete architecture from iOS client to cloud database | 2026-01-03 |
| [awoverview](awoverview) | **AllowanceAlley** is a modern family allowance and chore management platform that teaches children financial responsibility through real-world experience. Parents assign chores, children complete them with... | 2026-01-03 |
| [Block-Diagram](Block-Diagram) | Architecture block diagram reference | 2025-10-22 |
| [build-system](build-system) | The JAC (Java Architects Companion) build system is a sophisticated compilation framework that transforms mixed-syntax script files (`.script`) into standard Java classes through a multi-stage process involv... | 2025-10-23 |
| [build-system-directory-reference](build-system-directory-reference) | **Supplement to:** [build-system](build-system) **Document Version:** 1.0 | 2025-10-23 |
| [build-system-directory-reference-EsarksDell](build-system-directory-reference-EsarksDell) | **Supplement to:** [build-system](build-system) **Document Version:** 1.0 | 2025-11-26 |
| [build-system-EsarksDell](build-system-EsarksDell) | The JAC (Java Architects Companion) build system is a sophisticated compilation framework that transforms mixed-syntax script files (`.script`) into standard Java classes through a multi-stage process involv... | 2025-11-26 |
| [BusinessCase](BusinessCase) | **Document Version:** 1.0 **Date:** 2025-01-19 | 2025-10-19 |
| [CLAUDE](CLAUDE) | JAC transforms custom script files (`.script`) containing mixed Java code, XML, and special JAC syntax into standard Java classes that are compiled and executed dynamically. This system bridges XML configura... | 2025-10-22 |
| [CompetitiveAnalysis](CompetitiveAnalysis) | **Document Version:** 1.0 **Date:** 2025-01-19 | 2025-10-19 |
| [Database-Setup](Database-Setup) | JAC provides **built-in database connectivity** through a connection pooling system that automatically configures database access for your applications. This guide walks through setting up, configuring, and... | 2025-10-21 |
| [DeleteClassOnError](DeleteClassOnError) | **CRITICAL ISSUE:** JAC currently exhibits dangerous behavior when script compilation fails. If a `.script` file is modified and recompilation fails, the old `.class` file from the previous successful compil... | 2025-10-28 |
| [Demo](Demo) | **Location:** `C:\Users\ptm\OneDrive\Documents\GitHub\ArchitectsCompanion\jac2024\app\paul` This directory contains comprehensive demonstrations of JAC (Java Architects Companion) features, showcasing variou... | 2025-10-20 |
| [DockerStart](DockerStart) | Deploy AllowanceAlley using Docker containers with simple batch scripts. Navigate to the docker folder and run the scripts: | 2025-12-06 |
| [GenerateController](GenerateController) | **Primary Use Case**: You have a database table and need an executable report showing that data - GenerateController automatically creates the orchestration code that fetches data and renders it. **Specific... | 2025-11-01 |
| [GenerateDdl](GenerateDdl) | GenerateDdl is a JAC generator that creates Data Definition Language (DDL) scripts for relational databases. It generates CREATE TABLE, CREATE VIEW, and related database schema statements from XML definition... | 2025-11-10 |
| [GenerateDtable](GenerateDtable) | GenerateDtable generates decision table implementations from declarative XML definitions. Decision tables are a business rules engine pattern that separates complex conditional logic into a structured, tabul... | 2025-11-10 |
| [GenerateFrame](GenerateFrame) | GenerateFrame generates web-based user interface forms from declarative XML definitions. It creates JSP-style forms with various control types (text, select, date, multirow grids), automatic data binding to... | 2025-11-10 |
| [GenerateJeo](GenerateJeo) | GenerateJeo creates Java Entity Object (JEO) classes from XML definitions. These lightweight data transfer objects represent database records with typed fields, getter/setter methods, and utility functions f... | 2025-11-10 |
| [GenerateReport](GenerateReport) | GenerateReport reads XML report definitions and generates: | 2025-10-31 |
| [GenerateReportControlUseCase](GenerateReportControlUseCase) | **GenerateController** automatically creates orchestration code that bridges CRUD services to Report rendering, enabling complete end-to-end report execution from database to HTML output. **Primary Use Case*... | 2025-11-01 |
| [GenerateReportExampleOutline](GenerateReportExampleOutline) | ChoreAssignments.script is a **generated report script** created by GenerateReport.script from an XML definition. It demonstrates the output of the legacy report generation system, producing HTML and XML rep... | 2025-11-11 |
| [GenerateReportOutline](GenerateReportOutline) | GenerateReport.script is the legacy report generator for JAC. It creates report rendering scripts from XML definitions, generating code that transforms JEO (Java Entity Object) collections into HTML and XML... | 2025-11-11 |
| [GenerateReportPro](GenerateReportPro) | **Document Version:** 1.1 **Date:** 2025-11-04 (Updated with Fix 4) | 2025-11-05 |
| [GenerateReportPro-Design](GenerateReportPro-Design) | GenerateReportPro is an enhanced report generation framework for the JAC (Java Architects Companion) system. It extends the capabilities of the original GenerateReport generator with enterprise-grade feature... | 2025-10-27 |
| [GenerateReportProMigration](GenerateReportProMigration) | This document provides a comprehensive step-by-step plan to migrate GenerateReportPro.script from its current broken state to a working implementation based on the proven GenerateReport.script codebase. The... | 2025-11-11 |
| [GenerateReportProOutline](GenerateReportProOutline) | GenerateReportPro.script is the modern Map-based report generator for JAC. It creates report rendering scripts from XML definitions, generating code that transforms `ArrayList<Map<String,Object>>` collection... | 2025-11-20 |
| [GenerateService](GenerateService) | GenerateService generates database CRUD (Create, Read, Update, Delete) service layer classes with declarative SQL configuration. It creates methods that execute SQL queries and automatically map ResultSets t... | 2025-11-10 |
 | [Home](Home) | This wiki contains comprehensive documentation for JAC (Java Architects Companion) and the JAC-NEWGEN modernization initiative. **JAC Overview & Quick Reference** | 2026-06-05 |
| [How-to-Debug](How-to-Debug) | JAC applications can be debugged using **JDWP (Java Debug Wire Protocol)**, which allows VS Code to attach to a running Java process and provide full debugging capabilities including: **Key Concept:** JAC co... | 2025-10-21 |
| [How-to-Debug-VC](How-to-Debug-VC) | JAC (Java Architects Companion) applications can be debugged using Visual Studio Code's Java debugging capabilities. This guide walks through the complete setup and debugging process. ### Key Concept: Debugg... | 2025-10-21 |
| [HowToWriteScript](HowToWriteScript) | **Document Version:** 1.0 **Date:** 2025-10-27 | 2025-10-27 |
| [JAC_Generators_DeepDive_Analysis](JAC_Generators_DeepDive_Analysis) | **Analysis Date**: November 10, 2025 **System**: AllowanceAlley Family Chore Management Example | 2025-11-11 |
| [jac2020jrun](jac2020jrun) | **Version:** 1.0 **Date:** 2025-10-20 | 2025-10-21 |
| [jac2024-conf](jac2024-conf) | The **`conf/` folder** contains compile-time templates that control how JAC transforms `.script` files into standard Java classes. These templates define the structure, imports, and base classes for generate... | 2025-10-21 |
| [jac2024-config](jac2024-config) | The **`config/` folder** contains runtime configuration that controls how JAC applications behave when running. This includes database connections, type mappings, and reusable SQL queries. **Key Concept:** T... | 2025-10-21 |
| [JacBuild24-Specializations](JacBuild24-Specializations) | The JAC Build System provides **six specialized code generators** that transform XML specifications into executable Java code. These generators work together to create complete enterprise applications with m... | 2025-10-23 |
| [JacBuild24-Specializations-EsarksDell](JacBuild24-Specializations-EsarksDell) | The JAC Build System provides **six specialized code generators** that transform XML specifications into executable Java code. These generators work together to create complete enterprise applications with m... | 2025-11-26 |
| [Jetty-Docker-Kubernetes](Jetty-Docker-Kubernetes) | This guide demonstrates how to containerize JAC applications using **Jetty 12.1.2** as the embedded HTTP server and deploy them to **Kubernetes** for production-grade, cloud-native operation. ### Why Jetty +... | 2025-10-22 |
| [JettyTestGuide](JettyTestGuide) | **Purpose:** Validate the Jetty 12.1.2 migration is working correctly at runtime **Status:** Ready to Run | 2025-10-20 |
| [Jrun](Jrun) | `jrundirect.bat` is the **Windows file association launcher** for JAC applications. When a user double-clicks a `.jrun` file (JAC Runtime file), Windows invokes `jrundirect.bat`, which orchestrates the entir... | 2025-10-21 |
| [JSON-Implementation](JSON-Implementation) | ### Goal Enable JAC scripts to parse, navigate, and generate JSON with the same ease as XML, using familiar property navigation syntax | 2025-10-20 |
| [JSON-Roadmap](JSON-Roadmap) | ### Goals Transform JAC to support JSON with the same ease as XML: | 2025-10-28 |
| [MakeAll](MakeAll) | `MakeAll.script` is the central build orchestration system in JAC (Java Architects Companion). It provides component-based, dependency-aware build automation for generating SQL DDL, Java Entity Objects (JEOs... | 2025-10-25 |
| [MarketSlick](MarketSlick) | **Architects Companion** (JAC) is a sophisticated Java-based rapid application development framework that transforms how enterprise applications are built. By combining powerful XML-driven code generation wi... | 2025-12-07 |
| [MIC-Examples](MIC-Examples) | This document catalogs **50+ production MIC (Model-Interface-Controller) components** from the **HQSOnline Healthcare Record Management (HRM)** system. These components demonstrate enterprise-grade JAC/MIC a... | 2025-10-22 |
| [MigrateUtil](MigrateUtil) | This document outlines the plan to migrate utility classes from the AllowanceAlley application (`com.allowancealley.util.*`) to the JAC framework (`com.esarks.jac.*`) for reuse across future JAC applications... | 2025-12-06 |
| [MigrationToGoogleCloud](MigrationToGoogleCloud) | **Purpose:** Step-by-step guide to deploy the AllowanceAlley Docker application to Google Cloud Platform (GCP). **Prerequisites:** | 2025-12-06 |
| [MockUpScreens](MockUpScreens) | **Version:** 1.0 **Date:** 2025-01-20 | 2025-11-20 |
| [MockUpScreens-EsarksDell](MockUpScreens-EsarksDell) | **Version:** 1.0 **Date:** 2025-01-20 | 2025-11-26 |
| [NEWGEN](NEWGEN) | **Comprehensive Architectural Analysis & Modernization Strategy** **Document Version:** 1.0 | 2025-10-19 |
| [ReverseMerge](ReverseMerge) | When you invoke a JAC script and see the dialog: ``` | 2025-10-28 |
| [Roadmap](Roadmap) | **Version:** 1.2 **Date:** 2025-10-20 (Build System Fully Operational) | 2025-10-21 |
| [Schema](Schema) | This document analyzes the XML schema system in JAC (Java Architect's Companion), documenting how schemas are defined, loaded, and used throughout the codebase to validate and parse XML files | 2025-10-30 |
| [ScriptWriter](ScriptWriter) | ScriptWriter is the core template transformation engine in JAC (Java Architects Companion) that converts `.script` files containing mixed Java code, XML, and JAC-specific syntax into standard Java source fil... | 2025-10-30 |
| [TransitionToStateless](TransitionToStateless) | **Purpose:** Step-by-step guide to transform AllowanceAlley from a session-based web application to a truly stateless REST API suitable for Docker/Kubernetes deployment. **Guiding Principle:** Each phase res... | 2025-12-06 |
| [VCIDE](VCIDE) | This guide explains how to set up Visual Studio Code (VS Code) as an IDE for JAC (Java Architects Companion) development, including debugging capabilities | 2025-10-20 |

## Nested Pages

| Wiki Page | Description | Last Updated |
| --- | --- | --- |
| [ClaimsProcessingWorkflowDescription](ArchitectsCompanion.wiki/ClaimsProcessingWorkflowDescription) | Archived ClaimsProcessing workflow description retained for historical reference; current PracticeForceOne workflow documentation is in the PracticeForceOne pages above | 2026-05-19 |

## Archive Pages

| Wiki Page | Description | Last Updated |
| --- | --- | --- |
| [AllowanceAlley - Copy](archive/AllowanceAlley%20-%20Copy) | All six JAC generator examples now include **AllowanceAlley** examples - a complete family allowance and chore management system. This unified domain model demonstrates how all generators work together acros... | 2026-04-18 |
| [AllowanceAlleyTestOrchestration - Copy](archive/AllowanceAlleyTestOrchestration%20-%20Copy) | ``` BLOCKER: allPhases build must complete before any testing | 2026-04-18 |
| [AllPhases - Copy](archive/AllPhases%20-%20Copy) | `allphases.bat` is the **master build script** for the JAC (Java Architects Companion) compiler system. It orchestrates a complete rebuild of the JAC platform from source code, producing two critical JAR fil... | 2026-04-18 |
| [ARM-JAC-MIC - Copy](archive/ARM-JAC-MIC%20-%20Copy) | The JAC ecosystem is built on a three-layer architecture, where each layer provides specific functionality and builds upon the layer below it: ``` | 2026-04-18 |
| [Block-Diagram - Copy](archive/Block-Diagram%20-%20Copy) | Archived architecture block diagram reference | 2026-04-18 |
| [BuildExamplesPlan - Copy](archive/BuildExamplesPlan%20-%20Copy) | ### Goals ### Target Audience | 2026-04-18 |
| [BuildExamplesPlan](archive/BuildExamplesPlan) | ### Goals ### Target Audience | 2026-04-18 |
| [build-system - Copy](archive/build-system%20-%20Copy) | The JAC (Java Architects Companion) build system is a sophisticated compilation framework that transforms mixed-syntax script files (`.script`) into standard Java classes through a multi-stage process involv... | 2026-04-18 |
| [build-system-directory-reference - Copy](archive/build-system-directory-reference%20-%20Copy) | **Supplement to:** [build-system](build-system) **Document Version:** 1.0 | 2026-04-18 |
| [BusinessCase - Copy](archive/BusinessCase%20-%20Copy) | **Document Version:** 1.0 **Date:** 2025-01-19 | 2026-04-18 |
| [ClaimsProcessingBuildPlan](archive/ClaimsProcessingBuildPlan) | 1. [Executive Summary](#1-executive-summary) 2. [Project Structure](#2-project-structure) | 2026-04-18 |
| [ClaimsProcessingBuildPlanComprehensive](archive/ClaimsProcessingBuildPlanComprehensive) | **Project**: ClaimsProcessing - AI-Powered Medical Billing Platform **Status**: v1.0.10 Production Ready | 2026-04-18 |
| [ClaimsProcessingBuildStatus](archive/ClaimsProcessingBuildStatus) | **Generated:** January 11, 2026 **Verification Method:** Automated codebase analysis against ClaimsProcessingBuildPlan.md | 2026-04-18 |
| [ClaimsProcessingCICD](archive/ClaimsProcessingCICD) | ClaimsProcessing is built using JAC (Java Architects Companion), a dynamic compilation framework. The build process involves: 1. **Phase 0**: Pre-compile pure Java scripts (utilities, repositories, services,... | 2026-04-18 |
| [ClaimsProcessingGap](archive/ClaimsProcessingGap) | This document identifies gaps between the [ClaimsProcessingBuildPlan](ClaimsProcessingBuildPlan) and the current implementation state. All items listed must be addressed before the application can be c... | 2026-04-18 |
| [ClaimsProcessingMockRun](archive/ClaimsProcessingMockRun) | **Status: IMPLEMENTED** - All test data populated and validated (January 2026) This guide provides complete UI-based instructions for testing the ClaimsProcessing mock clearinghouse system. All testing is pe... | 2026-04-18 |
| [ClaimsProcessingMocksInstructions](archive/ClaimsProcessingMocksInstructions) | ClaimsProcessing provides two complementary testing interfaces: ### Key Concepts | 2026-04-18 |
| [ClaimsProcessingMocksScenarios](archive/ClaimsProcessingMocksScenarios) | This document defines comprehensive test scenarios for the ClaimsProcessing mock clearinghouse system. It establishes test data across all database tables to enable full end-to-end testing of claim submissio... | 2026-04-18 |
| [ClaimsProcessingQA01102026](archive/ClaimsProcessingQA01102026) | > **STATUS: HISTORICAL** - This report documents the initial audit findings. All issues identified here have been **RESOLVED**. See [ClaimsProcessingQA01102026c](ClaimsProcessingQA01102026c) for the fi... | 2026-04-18 |
| [ClaimsProcessingQA01102026c](archive/ClaimsProcessingQA01102026c) | > **STATUS: CURRENT** - This is the definitive compliance report. For the original audit findings, see [ClaimsProcessingQA01102026](ClaimsProcessingQA01102026). **Date:** January 10, 2026 (Final - Post... | 2026-04-18 |
| [ClaimsProcessingRefactor](archive/ClaimsProcessingRefactor) | **Date:** January 6, 2026 **Previous Effort:** Created 67 new modular files but FAILED to fix core violations | 2026-04-18 |
| [ClaimsProcessingStartUp](archive/ClaimsProcessingStartUp) | This document contains everything needed to continue development on the ClaimsProcessing medical billing application. **ClaimsProcessing** is a medical billing and claims management system built using the JA... | 2026-04-18 |
| [ClaimsProcessingSubmission](archive/ClaimsProcessingSubmission) | This document provides complete documentation on how claims are processed in the ClaimsProcessing production system, from creation through resolution. 1. [Claim Lifecycle Overview](#claim-lifecycle-overview) | 2026-04-18 |
| [ClaimsProcessingUIOverhaul](archive/ClaimsProcessingUIOverhaul) | This document outlines a comprehensive UI refactoring initiative to establish a consistent, modern design system across the ClaimsProcessing platform while enabling organization-level customization through a... | 2026-04-18 |
| [ClaimsProcessingWindowsMigration](archive/ClaimsProcessingWindowsMigration) | This document outlines the steps needed when migrating the ClaimsProcessing development environment to Windows, where JAC compilation works correctly | 2026-04-18 |
| [ClaimsProcessingWorkflowPlan](archive/ClaimsProcessingWorkflowPlan) | This document outlines the implementation plan to achieve **full end-to-end healthcare claims processing workflow** as defined in ClaimsProcessingWorkflow.md. Based on comprehensive codebase analysis, the pl... | 2026-04-18 |
| [CLAUDE - Copy](archive/CLAUDE%20-%20Copy) | JAC transforms custom script files (`.script`) containing mixed Java code, XML, and special JAC syntax into standard Java classes that are compiled and executed dynamically. This system bridges XML configura... | 2026-04-18 |
| [CompetitiveAnalysis - Copy](archive/CompetitiveAnalysis%20-%20Copy) | **Document Version:** 1.0 **Date:** 2025-01-19 | 2026-04-18 |
| [Database-Setup - Copy](archive/Database-Setup%20-%20Copy) | JAC provides **built-in database connectivity** through a connection pooling system that automatically configures database access for your applications. This guide walks through setting up, configuring, and... | 2026-04-18 |
| [DeleteClassOnError - Copy](archive/DeleteClassOnError%20-%20Copy) | **CRITICAL ISSUE:** JAC currently exhibits dangerous behavior when script compilation fails. If a `.script` file is modified and recompilation fails, the old `.class` file from the previous successful compil... | 2026-04-18 |
| [Demo - Copy](archive/Demo%20-%20Copy) | **Location:** `C:\Users\ptm\OneDrive\Documents\GitHub\ArchitectsCompanion\jac2024\app\paul` This directory contains comprehensive demonstrations of JAC (Java Architects Companion) features, showcasing variou... | 2026-04-18 |
| [GenerateController - Copy](archive/GenerateController%20-%20Copy) | **Primary Use Case**: You have a database table and need an executable report showing that data - GenerateController automatically creates the orchestration code that fetches data and renders it. **Specific... | 2026-04-18 |
| [GenerateDdl - Copy](archive/GenerateDdl%20-%20Copy) | GenerateDdl is a JAC generator that creates Data Definition Language (DDL) scripts for relational databases. It generates CREATE TABLE, CREATE VIEW, and related database schema statements from XML definition... | 2026-04-18 |
| [GenerateDtable - Copy](archive/GenerateDtable%20-%20Copy) | GenerateDtable generates decision table implementations from declarative XML definitions. Decision tables are a business rules engine pattern that separates complex conditional logic into a structured, tabul... | 2026-04-18 |
| [GenerateFrame - Copy](archive/GenerateFrame%20-%20Copy) | GenerateFrame generates web-based user interface forms from declarative XML definitions. It creates JSP-style forms with various control types (text, select, date, multirow grids), automatic data binding to... | 2026-04-18 |
| [GenerateJeo - Copy](archive/GenerateJeo%20-%20Copy) | GenerateJeo creates Java Entity Object (JEO) classes from XML definitions. These lightweight data transfer objects represent database records with typed fields, getter/setter methods, and utility functions f... | 2026-04-18 |
| [GenerateReport - Copy](archive/GenerateReport%20-%20Copy) | GenerateReport reads XML report definitions and generates: | 2026-04-18 |
| [GenerateReportControlUseCase - Copy](archive/GenerateReportControlUseCase%20-%20Copy) | **GenerateController** automatically creates orchestration code that bridges CRUD services to Report rendering, enabling complete end-to-end report execution from database to HTML output. **Primary Use Case*... | 2026-04-18 |
| [GenerateReportExampleOutline - Copy](archive/GenerateReportExampleOutline%20-%20Copy) | ChoreAssignments.script is a **generated report script** created by GenerateReport.script from an XML definition. It demonstrates the output of the legacy report generation system, producing HTML and XML rep... | 2026-04-18 |
| [GenerateReportOutline - Copy](archive/GenerateReportOutline%20-%20Copy) | GenerateReport.script is the legacy report generator for JAC. It creates report rendering scripts from XML definitions, generating code that transforms JEO (Java Entity Object) collections into HTML and XML... | 2026-04-18 |
| [GenerateReportPro - Copy](archive/GenerateReportPro%20-%20Copy) | **Document Version:** 1.1 **Date:** 2025-11-04 (Updated with Fix 4) | 2026-04-18 |
| [GenerateReportPro-Design - Copy](archive/GenerateReportPro-Design%20-%20Copy) | GenerateReportPro is an enhanced report generation framework for the JAC (Java Architects Companion) system. It extends the capabilities of the original GenerateReport generator with enterprise-grade feature... | 2026-04-18 |
| [GenerateReportProMigration - Copy](archive/GenerateReportProMigration%20-%20Copy) | This document provides a comprehensive step-by-step plan to migrate GenerateReportPro.script from its current broken state to a working implementation based on the proven GenerateReport.script codebase. The... | 2026-04-18 |
| [GenerateReportProOutline - Copy](archive/GenerateReportProOutline%20-%20Copy) | GenerateReportPro.script is the modern Map-based report generator for JAC. It creates report rendering scripts from XML definitions, generating code that transforms `ArrayList<Map<String,Object>>` collection... | 2026-04-18 |
| [generateReportProPlan - Copy](archive/generateReportProPlan%20-%20Copy) | GenerateReportPro is an enhanced report generation framework for the JAC (Java Architects Companion) system that extends the capabilities of the existing GenerateReport tool. It provides enterprise-grade rep... | 2026-04-18 |
| [generateReportProPlan](archive/generateReportProPlan) | GenerateReportPro is an enhanced report generation framework for the JAC (Java Architects Companion) system that extends the capabilities of the existing GenerateReport tool. It provides enterprise-grade rep... | 2026-04-18 |
| [GenerateService - Copy](archive/GenerateService%20-%20Copy) | GenerateService generates database CRUD (Create, Read, Update, Delete) service layer classes with declarative SQL configuration. It creates methods that execute SQL queries and automatically map ResultSets t... | 2026-04-18 |
| [Home - Copy](archive/Home%20-%20Copy) | This wiki contains comprehensive documentation for JAC (Java Architects Companion) and the JAC-NEWGEN modernization initiative. **JAC Overview & Quick Reference** | 2026-04-18 |
| [How-to-Debug - Copy](archive/How-to-Debug%20-%20Copy) | JAC applications can be debugged using **JDWP (Java Debug Wire Protocol)**, which allows VS Code to attach to a running Java process and provide full debugging capabilities including: **Key Concept:** JAC co... | 2026-04-18 |
| [How-to-Debug-VC - Copy](archive/How-to-Debug-VC%20-%20Copy) | JAC (Java Architects Companion) applications can be debugged using Visual Studio Code's Java debugging capabilities. This guide walks through the complete setup and debugging process. ### Key Concept: Debugg... | 2026-04-18 |
| [HowToWriteScript - Copy](archive/HowToWriteScript%20-%20Copy) | **Document Version:** 1.0 **Date:** 2025-10-27 | 2026-04-18 |
| [iOSPhoto](archive/iOSPhoto) | When a child completes a chore with a photo, the iOS app needs to: 1. Upload the photo to get a URL | 2026-04-18 |
| [iOSPhoto2](archive/iOSPhoto2) | This document provides complete details for implementing photo uploads in the iOS AllowanceAlley app. Photos are stored in Google Cloud Storage and referenced by URL in chore completions | 2026-04-18 |
| [iosphoto3](archive/iosphoto3) | This document describes how the iOS app handles photo uploads for chore completion and what behavior is expected from the web app's `/complete-chore-form` page | 2026-04-18 |
| [iosphoto4](archive/iosphoto4) | The iOS app successfully uploads photos and injects all necessary data into the web form, but the web form's JavaScript validation still shows "photo required" error because it only checks the file input, no... | 2026-04-18 |
| [iOSSupport](archive/iOSSupport) | **Document Version:** 1.0 **Created:** December 6, 2025 | 2026-04-18 |
| [iOSSupport2](archive/iOSSupport2) | **Created:** December 6, 2025 **Purpose:** Document backend changes needed for effective date support in the iOS app | 2026-04-18 |
| [iOSSupport3](archive/iOSSupport3) | **Created:** December 6, 2025 **Priority:** HIGH - iOS app cannot pre-populate effective date on login screen | 2026-04-18 |
| [iOSSupport4](archive/iOSSupport4) | **Created:** December 6, 2025 **Priority:** HIGH - Child chores not showing in iOS app | 2026-04-18 |
| [iOSSupport5](archive/iOSSupport5) | The Settings page (`/settings`) works in the browser but fails to load in the iOS app. The page "blinks" but then redirects back to the dashboard. The backend was updated to fetch `familyName` and `email` fr... | 2026-04-18 |
| [iOSSupportIssues](archive/iOSSupportIssues) | **Created:** December 6, 2025 **Purpose:** Document issues found when testing iOS API endpoints against allowancealley.com | 2026-04-18 |
| [JAC_Generators_DeepDive_Analysis - Copy](archive/JAC_Generators_DeepDive_Analysis%20-%20Copy) | **Analysis Date**: November 10, 2025 **System**: AllowanceAlley Family Chore Management Example | 2026-04-18 |
| [jac2020jrun - Copy](archive/jac2020jrun%20-%20Copy) | **Version:** 1.0 **Date:** 2025-10-20 | 2026-04-18 |
| [jac2024-conf - Copy](archive/jac2024-conf%20-%20Copy) | The **`conf/` folder** contains compile-time templates that control how JAC transforms `.script` files into standard Java classes. These templates define the structure, imports, and base classes for generate... | 2026-04-18 |
| [jac2024-config - Copy](archive/jac2024-config%20-%20Copy) | The **`config/` folder** contains runtime configuration that controls how JAC applications behave when running. This includes database connections, type mappings, and reusable SQL queries. **Key Concept:** T... | 2026-04-18 |
| [jac2024jrun-fix-plan - Copy](archive/jac2024jrun-fix-plan%20-%20Copy) | **Version:** 1.0 **Date:** 2025-10-20 | 2026-04-18 |
| [jac2024jrun-fix-plan](archive/jac2024jrun-fix-plan) | **Version:** 1.0 **Date:** 2025-10-20 | 2026-04-18 |
| [JacBuild24-Specializations - Copy](archive/JacBuild24-Specializations%20-%20Copy) | The JAC Build System provides **six specialized code generators** that transform XML specifications into executable Java code. These generators work together to create complete enterprise applications with m... | 2026-04-18 |
| [Jetty-Docker-Kubernetes - Copy](archive/Jetty-Docker-Kubernetes%20-%20Copy) | This guide demonstrates how to containerize JAC applications using **Jetty 12.1.2** as the embedded HTTP server and deploy them to **Kubernetes** for production-grade, cloud-native operation. ### Why Jetty +... | 2026-04-18 |
| [JettyMigrationReport - Copy](archive/JettyMigrationReport%20-%20Copy) | **Date:** 2025-10-20 **Migration Status:** PASS **COMPLETE AND SUCCESSFUL!** | 2026-04-18 |
| [JettyMigrationReport](archive/JettyMigrationReport) | **Date:** 2025-10-20 **Migration Status:** PASS **COMPLETE AND SUCCESSFUL!** | 2026-04-18 |
| [JettyPlan - Copy](archive/JettyPlan%20-%20Copy) | This document outlines the plan to upgrade JAC's embedded web server from **Mortbay Jetty (circa 2019)** to **Eclipse Jetty 12.1.2 (2025)** - the latest stable release. **Original Version:** Mortbay Jetty ~6... | 2026-04-18 |
| [JettyPlan](archive/JettyPlan) | This document outlines the plan to upgrade JAC's embedded web server from **Mortbay Jetty (circa 2019)** to **Eclipse Jetty 12.1.2 (2025)** - the latest stable release. **Original Version:** Mortbay Jetty ~6... | 2026-04-18 |
| [JettyTestGuide - Copy](archive/JettyTestGuide%20-%20Copy) | **Purpose:** Validate the Jetty 12.1.2 migration is working correctly at runtime **Status:** Ready to Run | 2026-04-18 |
| [Jrun - Copy](archive/Jrun%20-%20Copy) | `jrundirect.bat` is the **Windows file association launcher** for JAC applications. When a user double-clicks a `.jrun` file (JAC Runtime file), Windows invokes `jrundirect.bat`, which orchestrates the entir... | 2026-04-18 |
| [json-alternative-startup - Copy](archive/json-alternative-startup%20-%20Copy) | This document outlines a proposed enhancement to JAC (Java Architects Companion) to support JSON configuration files as an alternative to the XML files that currently accompany every `.script` file | 2026-04-18 |
| [json-alternative-startup](archive/json-alternative-startup) | This document outlines a proposed enhancement to JAC (Java Architects Companion) to support JSON configuration files as an alternative to the XML files that currently accompany every `.script` file | 2026-04-18 |
| [JSON-Implementation - Copy](archive/JSON-Implementation%20-%20Copy) | ### Goal Enable JAC scripts to parse, navigate, and generate JSON with the same ease as XML, using familiar property navigation syntax | 2026-04-18 |
| [JSON-Roadmap - Copy](archive/JSON-Roadmap%20-%20Copy) | ### Goals Transform JAC to support JSON with the same ease as XML: | 2026-04-18 |
| [MakeAll - Copy](archive/MakeAll%20-%20Copy) | `MakeAll.script` is the central build orchestration system in JAC (Java Architects Companion). It provides component-based, dependency-aware build automation for generating SQL DDL, Java Entity Objects (JEOs... | 2026-04-18 |
| [MIC-Examples - Copy](archive/MIC-Examples%20-%20Copy) | This document catalogs **50+ production MIC (Model-Interface-Controller) components** from the **HQSOnline Healthcare Record Management (HRM)** system. These components demonstrate enterprise-grade JAC/MIC a... | 2026-04-18 |
| [MockUpScreens - Copy](archive/MockUpScreens%20-%20Copy) | **Version:** 1.0 **Date:** 2025-01-20 | 2026-04-18 |
| [NEWGEN - Copy](archive/NEWGEN%20-%20Copy) | **Comprehensive Architectural Analysis & Modernization Strategy** **Document Version:** 1.0 | 2026-04-18 |
| [password-recovery](archive/password-recovery) | Since the iOS app is a WebView wrapper around allowancealley.com, password recovery and password change must be implemented on the **web/backend side**. The iOS app will automatically support these features... | 2026-04-18 |
| [ReleaseNotes-2025-10-20 - Copy](archive/ReleaseNotes-2025-10-20%20-%20Copy) | **Release Type:** Bug Fix / Maintenance **Status:** PASS Production Ready | 2026-04-18 |
| [ReleaseNotes-2025-10-20](archive/ReleaseNotes-2025-10-20) | **Release Type:** Bug Fix / Maintenance **Status:** PASS Production Ready | 2026-04-18 |
| [ReverseMerge - Copy](archive/ReverseMerge%20-%20Copy) | When you invoke a JAC script and see the dialog: ``` | 2026-04-18 |
| [Roadmap - Copy](archive/Roadmap%20-%20Copy) | **Version:** 1.2 **Date:** 2025-10-20 (Build System Fully Operational) | 2026-04-18 |
| [Schema - Copy](archive/Schema%20-%20Copy) | This document analyzes the XML schema system in JAC (Java Architect's Companion), documenting how schemas are defined, loaded, and used throughout the codebase to validate and parse XML files | 2026-04-18 |
| [ScriptWriter - Copy](archive/ScriptWriter%20-%20Copy) | ScriptWriter is the core template transformation engine in JAC (Java Architects Companion) that converts `.script` files containing mixed Java code, XML, and JAC-specific syntax into standard Java source fil... | 2026-04-18 |
| [VCIDE - Copy](archive/VCIDE%20-%20Copy) | This guide explains how to set up Visual Studio Code (VS Code) as an IDE for JAC (Java Architects Companion) development, including debugging capabilities | 2026-04-18 |
| [XMLUsageJsonConversionReport - Copy](archive/XMLUsageJsonConversionReport%20-%20Copy) | **Report Date:** 2025-10-27 (Updated) **JAC Version:** JAC2024 v20241111a | 2026-04-18 |
| [XMLUsageJsonConversionReport](archive/XMLUsageJsonConversionReport) | **Report Date:** 2025-10-27 (Updated) **JAC Version:** JAC2024 v20241111a | 2026-04-18 |

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as a reference doc (a wiki page index/map). Verified against the live `ArchitectsCompanion.wiki/` tree: the itemized PracticeForceOne table was generated in the MR2 era (every row dated 2026-06-05) and is now materially partial -- the entire MR3-MR7 release set plus the active agent-lane pages (DLP, CICD, Dashboard, JAC, Misc tables) and the in-repo runbooks/ library were missing.
- Corrected drift in place: refreshed the Review date / Last updated to 2026-06-23; added a truth-pass NOTE at the top clarifying that 2026-06-05 row dates reflect index-generation time (not current page state), that MR2-MR6 are delivered (MR6 DELIVERED 2026-06-22) and MR7 is the active backlog, and that "through MR2" wording denotes the generation-time release boundary; re-worded the PracticeForceOne hub row to "active release MR7; MR2-MR6 delivered"; added a new "Newer PracticeForceOne Pages (not yet itemized)" section listing the MR3-MR7 / DLP / CICD / Dashboard / JAC / Misc pages confirmed present today (with proper [Page](Page) relative links) plus a pointer to the runbooks/ library. Did not fabricate per-page dates -- new rows are marked "Confirmed 2026-06-23" (existence verified, body not individually re-reviewed).
- Flagged for the founder: this index is an auto-generated artifact whose per-row links use the bare GitHub-wiki form `[Page](Page)` rather than the current convention `[Page](Page)`, and ~30+ newer pages are only summarized in the new appended section rather than fully itemized. A clean rebuild via runbook RB-507 (wiki-index-rebuild) would regenerate the full table with correct links and live dates; that bulk rewrite was left to the rebuild tool rather than hand-editing ~150 existing rows in this surgical pass.

## Review Epilog — 2026-07-24

Reviewed 2026-07-24 as part of a full PracticeForceOne wiki deep-dive truth-pass. Status: UPDATED.

- Platform status updated: MR2-MR7 all DELIVERED. MR7 closed 2026-07-07 (AgentCICD retired, CI/CD absorbed into AgentMR7 lane). Active lanes: MR8 (platform security + governance, PHASE-II charter), MR9 (ECW Portal + FrontOffice parity), MR10 (Architecture Upgrade Program, paper-only pre-August). Live build: 1943, Gate 251/251 GREEN, CF-14 AUGUST DEMO PATH PASSES.
- FOUNDER DIRECTIVE 2026-07-19 incorporated: Updated NOTE at top to state that PracticeForceOne is a **configurable healthcare app platform** (not screens/EHR). Platform architecture north star is [PracticeForceOnePlatformArchitecture](PracticeForceOnePlatformArchitecture).
- Updated MR7Table row to "DELIVERED 2026-07-07" and CICDMRTable row to "RETIRED 2026-07-07".
- Added ~70 pages to the "Pages Added Since 2026-06-23" sub-section: all MR8/MR9/MR10 tables, platform architecture docs, CF catalog docs, dashboard/kanban/workflow editor docs, ECW matrix domain docs (10 matrices), Cerner/Epic parity tables, DLP CF journeys (CF1-CF3, CF11-CF13 + walkthroughs), production/compliance docs (RBAC matrix, ONC certification, confidence attestation, risk register), demo/sales docs (August demo certification, clinic day script, value proposition, revenue activation plan, vendor playbook), and infra docs (deployment model decision, CICD internals, support procedures kit).
- The MR2-era itemized table (150+ rows, all dated 2026-06-05) remains as the historical baseline; individual page body reviews were conducted separately for the 89 non-archived PracticeForceOne*.md files in this same pass.

---

## Canonical inventory supplement — 2026-08-29

This supplement merges the useful inventory and pruning work from `OAS-TKT-0071` into the existing
canonical index. It does not replace or rewrite the historical index above. The canonical population
at measurement time was **526 Markdown pages recursively**: **381 top-level pages** plus pages in three
subdirectories. The previous 32-page draft was measured in a different wiki repository and is not a
canonical completeness result.

### System and configuration pages — complete filename-token inventory

Denominator: every canonical Markdown filename containing `system`, `configuration`, or `config`,
case-insensitive, searched recursively. **8 of 8 are linked below.** This deliberately stated predicate
makes the completeness claim reproducible without implying that unrelated architecture or workflow
pages are configuration pages.

| Page | Scope |
| --- | --- |
| [build-system-directory-reference-EsarksDell](build-system-directory-reference-EsarksDell) | Alternate build-system directory reference |
| [build-system-directory-reference](build-system-directory-reference) | Build-system directory reference |
| [build-system-EsarksDell](build-system-EsarksDell) | Alternate build-system guide |
| [build-system](build-system) | Build-system guide |
| [jac2024-config](jac2024-config) | JAC runtime configuration reference |
| [PracticeForceOneClinicalDocumentationSystem](PracticeForceOneClinicalDocumentationSystem) | Clinical documentation system |
| [PracticeForceOnePracticeConfiguration](PracticeForceOnePracticeConfiguration) | Practice configuration |
| [RB-116 full-system-restage](runbooks/RB-116-full-system-restage) | Full-system restage runbook |

### Reconciliation findings

A recursive link reconciliation of the pre-supplement index found **352 unique internal page targets**,
**211 indexed targets absent from the canonical filesystem**, and **384 present Markdown pages not
reachable through those targets** (excluding this index page). These figures describe the historical
index's current drift; they are not deletion instructions. The check was calibrated with a deliberately
broken target, which correctly failed, and `PracticeForceOneOasisChecklist.md`, which correctly resolved.

Two pages named by the original wrong-repository draft — `PracticeForceOneCFInventory.md` and
`PracticeForceOneReleaseCoordination.md` — were **absent from the canonical wiki** at measurement time.
They are not presented here as existing pages. Moving or recreating them requires a separate,
source-preserving decision.

### Pruning queue — candidates only

Nothing is deleted or archived by this queue.

| Candidate | Reason and required check before action |
| --- | --- |
| The 211 historical index targets that no longer resolve | Remove or redirect only after checking rename/history; an absent target is not proof that its content should be forgotten. |
| `*-EsarksDell` alternate pages with a corresponding base page | Compare content and provenance before selecting a canonical version; filenames alone do not prove duplication. |
| Retired release and lane tables, including the CICD table | The owning programme may be closed while the page remains useful evidence; prefer archival classification over deletion. |
| Legacy DLP walkthrough families | **Preserve current edits.** Seventeen walkthrough pages were dirty during this update and were not modified or staged. Review their pending content before any archival decision. |
